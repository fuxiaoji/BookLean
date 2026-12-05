"""Use two matched plain-text model protocols on a stratified test subset."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import json
import os
import re
import subprocess
import time

from atlas.build.lean_export import ROOT, read, write
from .logicbench import DOSES, OUT, frozen_samples, rates

MODEL = os.environ.get("BOOKLEAN_BASELINE_MODEL")
DEST = OUT / "evaluation"
INSTRUCTIONS = {
    "subjective_reader": "Read each whole document and give your overall judgment of its logical soundness.",
    "argument_reader": "Inspect each section by identifying its premises and conclusion. Check satisfiability and logical entailment. Aggregate your section-level judgments into a document verdict.",
}


def sample_text():
    texts = list(frozen_samples())
    chosen = []
    for i, dose in enumerate([*DOSES, "paraphrase"]):
        source = [x for x in texts if x["split"] == "test" and
                  (x["id"].endswith("_paraphrase") if dose == "paraphrase"
                   else x["dose"] == dose and not x["id"].endswith("_paraphrase"))]
        chosen.extend([source[(2*i+1)%len(source)], source[(2*i+5)%len(source)]])
    # Remove IDs, perturbation labels and ordering cues from the model input.
    chosen.sort(key=lambda row: tuple(reversed(row["id"])))
    labels = {f"d{i:02d}": row["id"] for i,row in enumerate(chosen, 1)}
    return labels, "\n\n".join(f"Document d{i:02d}\n" + "\n".join(
        f"{j}. {unit['text']}" for j, unit in enumerate(row["units"], 1))
        for i,row in enumerate(chosen, 1))


def request(item, text):
    key, method = item
    prompt = (method + " Do not use tools. Each numbered section describes its own situation. "
              "A document is defective if any of its sections asserts an invalid consequence or inconsistent premises. "
              "Output a JSON object only, mapping each document identifier to an object with "
              '\"defective\" (boolean) and \"confidence\" (a number from 0 to 1 expressing the probability of a defect).\n\n' + text)
    work = ROOT / ".local/blind_reader"
    work.mkdir(parents=True, exist_ok=True)
    args = ["codex", "exec", "--ephemeral", "--ignore-user-config", "--skip-git-repo-check", "--sandbox",
            "read-only", "--color", "never", "--json", *(["-m", MODEL] if MODEL else []), "-"]
    started = time.monotonic()
    try:
        run = subprocess.run(args, input=prompt.encode("utf-8"), cwd=work, capture_output=True, timeout=240)
    except (OSError, subprocess.TimeoutExpired) as exc:
        return {"status": "unavailable", "error": str(exc)}
    (DEST / f"{key}.jsonl").write_bytes(run.stdout)
    (DEST / f"{key}.stderr.log").write_bytes(run.stderr)
    events = []
    for row in run.stdout.decode("utf-8", errors="replace").splitlines():
        try:
            events.append(json.loads(row))
        except json.JSONDecodeError:
            pass
    replies = [e["item"]["text"] for e in events if e.get("type") == "item.completed"
               and e.get("item", {}).get("type") == "agent_message"]
    usage = [e.get("usage") for e in events if e.get("type") == "turn.completed"]
    if run.returncode or not replies:
        return {"status": "unavailable", "exit": run.returncode, "usage": usage}
    try:
        raw = re.sub(r"^\s*```(?:json)?|\s*```\s*$", "", replies[-1]).strip()
        answer = json.loads(raw)
    except (ValueError, IndexError) as exc:
        return {"status": "invalid_output", "error": str(exc), "usage": usage}
    return {"status": "completed", "predictions": answer,
            "seconds": round(time.monotonic() - started, 3), "usage": usage,
            "prompt_bytes": len(prompt.encode("utf-8"))}


def main():
    from sklearn.metrics import average_precision_score, roc_auc_score
    from scipy.stats import spearmanr
    labels, text = sample_text()
    (DEST / "reader-input.txt").write_text(text, encoding="utf-8")
    write(DEST / "reader-key.json", labels)
    with ThreadPoolExecutor(max_workers=2) as pool:
        results = dict(zip(INSTRUCTIONS, pool.map(lambda item: request(item, text), INSTRUCTIONS.items())))
    by_id = {row["id"]: row for row in read(DEST / "results.json")["rows"]}
    truth = [by_id[labels[k]]["dose"] > 0 for k in labels]
    doses = [by_id[labels[k]]["dose"] for k in labels]

    def compare(predictions, scores):
        return {**rates(truth, predictions), "auroc": roc_auc_score(truth, scores),
                "auprc_average_precision": average_precision_score(truth, scores),
                "spearman": float(spearmanr(doses, scores).statistic) if len(set(scores)) > 1 else None}

    for raw in results.values():
        if raw["status"] != "completed":
            continue
        predictions = raw["predictions"]
        if set(predictions) != set(labels) or any(type(v.get("defective")) is not bool or
                                                 not 0 <= v.get("confidence", -1) <= 1 for v in predictions.values()):
            raw["status"] = "invalid_output"
            continue
        raw["scores"] = compare([predictions[k]["defective"] for k in labels],
                                [predictions[k]["confidence"] for k in labels])
    for method in ("one_formalization", "v1_counterexample", "v2_nonvacuous"):
        sums = [sum(u[method] for u in by_id[labels[k]]["results"]) for k in labels]
        results[method] = {"status": "completed", "scores": compare([n>0 for n in sums], sums)}
    report = {"model": MODEL or "Codex CLI built-in ChatGPT default", "sample_size": len(labels), "results": results}
    write(DEST / "reader-comparison.json", report)
    print(json.dumps({key: data.get("scores", data["status"]) for key,data in results.items()}))


if __name__ == "__main__":
    main()
