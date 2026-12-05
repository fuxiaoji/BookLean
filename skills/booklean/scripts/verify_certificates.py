"""Render and independently replay finite-model certificates with pinned Lean."""

import argparse
import json
import os
import re
import subprocess
import time
from pathlib import Path

from common import digest, read, sha, write
from logic import activation_conditions, conjunction, lean, names, relation
from search_countermodels import query_parts

PIN = "4.29.0"
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
HEADER = "import Lean\n\nnamespace BookLeanCertificates\n"
FOOTER = "\nend BookLeanCertificates\n"


def binders(expr, variables):
    keys = sorted(names(expr))
    types = {key: "Bool" if variables[key] == "bool"
             else f"Fin {variables[key][1] - variables[key][0] + 1}" for key in keys}
    return keys, types


def theorem(name, expr, variables, assignment=None):
    keys, types = binders(expr, variables)
    bind = "".join(f"∃ v_{key} : {types[key]}, " for key in keys)
    statement = f"{bind}{lean(expr, variables)}"
    if assignment is None:
        statement = f"¬ ({statement})"
        size = 1
        for key in keys:
            size *= 2 if variables[key] == "bool" else variables[key][1] - variables[key][0] + 1
        if size <= 100000:
            proof = "by decide"
        else:
            if not keys or any(variables[key] == "bool" for key in keys):
                proof = "by decide"
            else:
                fields = ", ".join([f"v_{key}" for key in keys] + ["h"])
                proof = f"by\n  intro ⟨{fields}⟩\n  omega"
    else:
        parts = []
        for key in keys:
            value = assignment[key]
            bounds = variables[key]
            if bounds == "bool":
                if type(value) is not bool:
                    raise ValueError(f"Invalid Boolean witness for {key}")
                parts.append(str(value).lower())
            else:
                if type(value) is not int or not bounds[0] <= value <= bounds[1]:
                    raise ValueError(f"Out-of-domain witness for {key}")
                parts.append(f"⟨{value - bounds[0]}, by decide⟩")
        proof = "by decide" if not parts else "by\n  exact ⟨" + ", ".join(parts + ["by decide"]) + "⟩"
    return f"\ntheorem {name} : {statement} := {proof}\n#print axioms {name}\n"


def certificate(corpus, query, result):
    variables, parts, target = query_parts(corpus, query)
    root = query["id"]
    core = result.get("core")
    if core is not None:
        parts = [p for key, p in zip(query["premises"], parts) if key in core]
    expr = relation(query["kind"], parts, target)
    statements = {root: theorem(root, expr, variables, result.get("assignment"))}
    required = [root]
    if query["kind"] == "entailment" and result["status"] == "unsat":
        checks = result.get("activation_checks", [])
        conditions = activation_conditions(parts, target)
        if len(checks) != len(conditions) or any(check.get("status") != "sat" for check in checks):
            return {}, [], "Premises or an asserted implication antecedent lack a feasible activation"
        for i, (condition, guard) in enumerate(zip(conditions, checks)):
            name = root + ("_feasible" if len(checks) == 1 else f"_feasible_{i}")
            statements[name] = theorem(name, condition, variables, guard["assignment"])
            required.append(name)
    if core is not None:
        for i, (key, deletion) in enumerate(result["deletions"].items()):
            if deletion["status"] == "sat":
                remaining = [part for group, part in zip(core, parts) if group != key]
                name = root + f"_delete_{i}"
                statements[name] = theorem(name, conjunction(remaining), variables, deletion["assignment"])
    return statements, required, ""


def dependencies(output):
    found = {}
    for match in re.finditer(r"'(?:BookLeanCertificates\.)?(q_\w+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", output):
        name, values = match.groups()
        found[name] = {v.strip() for v in (values or "").split(",") if v.strip()}
    return found


def invoke(args, cwd, timeout):
    start = time.perf_counter()
    try:
        run = subprocess.run(args, cwd=cwd, capture_output=True, timeout=timeout, check=False)
        output = (run.stdout + run.stderr).decode("utf-8", errors="replace")
        return {"command": [str(v) for v in args], "exit": run.returncode,
                "seconds": round(time.perf_counter() - start, 3), "output": output}
    except subprocess.TimeoutExpired as error:
        output = ((error.stdout or b"") + (error.stderr or b"")).decode("utf-8", errors="replace")
        return {"command": [str(v) for v in args], "exit": None,
                "seconds": round(time.perf_counter() - start, 3), "output": output + "\nTIMEOUT"}


def check(corpus, queries, search, destination, lean_bin, lake_bin, timeout=240, replay=False):
    destination = Path(destination).resolve()
    destination.mkdir(parents=True, exist_ok=True)
    if queries["corpus_sha256"] != digest(corpus) or search["configuration"]["queries_sha256"] != digest(queries):
        raise ValueError("Input hash mismatch")
    version = invoke([lean_bin, "--version"], destination, timeout)
    if version["exit"] or not re.search(rf"\bversion {re.escape(PIN)},", version["output"]):
        raise RuntimeError(f"Required Lean {PIN}: {version['output']}")
    expected = {}
    for query in queries["queries"]:
        result = search["results"][query["id"]]
        if result["status"] in {"sat", "unsat"}:
            expected[query["id"]] = certificate(corpus, query, result)
    attempts = destination / "Attempts.lean"
    attempts.write_text(HEADER + "".join(
        code for statements, _, _ in expected.values() for code in statements.values()) + FOOTER,
        encoding="utf-8")
    checked = invoke([lean_bin, str(attempts)], destination, timeout)
    deps = dependencies(checked["output"])
    rows = {}
    accepted = {}
    for qid, (statements, required, issue) in expected.items():
        passed = {name: code for name, code in statements.items() if name in deps and deps[name] <= AXIOMS}
        okay = bool(required) and set(required) <= passed.keys()
        rows[qid] = {"verified": okay, "deletion_minimal": okay and bool(search["results"][qid].get("core"))
                     and len(passed) == 1 + len(search["results"][qid]["core"]),
                     "theorems": {name: sorted(deps[name]) for name in passed},
                     "reason": issue or ("" if okay else "Required theorem did not pass Lean and axiom checks")}
        if okay:
            accepted.update(passed)
    program = destination / "BookLeanCertificates.lean"
    program.write_text(HEADER + "".join(accepted.values()) + FOOTER, encoding="utf-8")
    (destination / "lean-toolchain").write_text(f"leanprover/lean4:v{PIN}\n", encoding="ascii")
    (destination / "lakefile.toml").write_text(
        'name = "booklean-certificates"\ndefaultTargets = ["BookLeanCertificates"]\n'
        '\n[[lean_lib]]\nname = "BookLeanCertificates"\n', encoding="ascii")
    build = invoke([lake_bin, "build"], destination, timeout)
    replay_log = None
    if replay and build["exit"] == 0:
        replay_log = invoke([lake_bin, "env", "leanchecker", "--fresh", "BookLeanCertificates"], destination, timeout)
    if build["exit"] != 0:
        for item in rows.values():
            item["verified"] = False
            item["deletion_minimal"] = False
            item["reason"] = "Lake build did not complete successfully"
    output = {"version": version, "initial": checked, "build": build, "kernel_replay": replay_log,
              "lean_sha256": sha(program.read_bytes()), "queries_sha256": digest(queries),
              "search_sha256": digest(search), "rows": rows}
    write(destination / "verification.json", output)
    return output


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus")
    parser.add_argument("queries")
    parser.add_argument("search")
    parser.add_argument("destination")
    parser.add_argument("--lean", default=os.environ.get("BOOKLEAN_LEAN", "lean"))
    parser.add_argument("--lake", default=os.environ.get("BOOKLEAN_LAKE", "lake"))
    parser.add_argument("--timeout", type=int, default=240)
    parser.add_argument("--kernel-replay", action="store_true")
    args = parser.parse_args()
    result = check(read(args.corpus), read(args.queries), read(args.search), args.destination,
                   args.lean, args.lake, args.timeout, args.kernel_replay)
    print(json.dumps({"verified": sum(item["verified"] for item in result["rows"].values()),
                      "build_exit": result["build"]["exit"]}))
    raise SystemExit(0 if result["build"]["exit"] == 0 else 1)


if __name__ == "__main__":
    main()
