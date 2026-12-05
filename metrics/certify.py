"""Check core minimality, concrete repairs and smaller repairs in Lean."""
from itertools import combinations
import subprocess

from atlas.build.lean_export import ROOT, lean_tool, read, write
from .run import finite_oracle
from logic import conjunction, parse
from verify_certificates import theorem


def main():
    data = read(ROOT / "atlas/graph_export/metrics.json")
    program, records = [], []
    for book, row in data.items():
        for index, item in enumerate(row["scopes"]):
            prefix = f"{book}_{index}"
            variables = item["domain"]
            expressions = {g["id"]: g["expr"] for g in item["units"]}
            oracle = finite_oracle(variables, expressions)
            compiled = {k: parse(v, variables) for k, v in expressions.items()}

            def check(suffix, ids, target):
                statement = conjunction([compiled[k] for k in ids])
                status, witness = oracle(ids)
                if status != target:
                    raise ValueError(f"{prefix}: unexpected semantic outcome for {suffix}")
                name = prefix + "_" + suffix
                program.append(theorem(name, statement, variables, witness))
                records.append({"name": name, "book": book, "scope": item["scope"], "case": item["case"],
                                "constraint_ids": list(ids), "outcome": target, "witness": witness})

            for i, core in enumerate(item["mus"]):
                check(f"core_{i}", core, "unsat")
                for j, remove in enumerate(core):
                    check(f"core_{i}_minimal_{j}", [k for k in core if k != remove], "sat")
            repair = item["minimum_repair"]
            if repair["optimal"]:
                check("repair", [k for k in compiled if k not in repair["repair"]], "sat")
                for n in range(repair["lower"]):
                    for j, deletion in enumerate(combinations(compiled, n)):
                        check(f"repair_lower_{n}_{j}", [k for k in compiled if k not in deletion], "unsat")
    path = ROOT / "lean/BookLean/Metrics/AtlasCertificates.lean"
    path.write_text("import Lean\n\nnamespace BookLean.AtlasCertificates\n"
                    + "".join(program) + "\nend BookLean.AtlasCertificates\n", encoding="utf-8")
    run = subprocess.run([lean_tool(), str(path)], capture_output=True, encoding="utf-8", errors="replace", timeout=240)
    (ROOT / "reports/V2/metrics-certificates.log").write_text(run.stdout + run.stderr, encoding="utf-8")
    run.check_returncode()
    if "sorryAx" in run.stdout:
        raise ValueError("Invalid certification")
    write(ROOT / "atlas/graph_export/metrics-certificates.json", records)
    print(len(records), "Lean-checked finite outcomes")


if __name__ == "__main__":
    main()
