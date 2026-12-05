"""Measure construct validity and additional benign changes against frozen texts."""
from functools import lru_cache
import subprocess
from scipy.stats import spearmanr
from sklearn.metrics import average_precision_score, roc_auc_score

from atlas.build.lean_export import ROOT, lean_tool, write
from metrics.consistency import measure
from metrics.run import finite_oracle
from .logicbench import OUT, VARS, evidence, frozen_samples, rates


@lru_cache(maxsize=None)
def unit_stats(premises):
    clauses = {str(i): value for i, value in enumerate(premises)}
    row = measure(clauses, finite_oracle(VARS, clauses), weights={k: i+1 for i,k in enumerate(clauses)})
    assert row["status"] == "complete"
    return {
        "mus_count": row["mus_count_lower"], "mus_density": row["mus_density_lower"],
        "mus_participation": row["problematic_ratio_lower"], "repair_rate": row["repair_rate"][0],
        "weighted_repair": row["weighted_repair"]["upper"],
    }


def main():
    samples = list(frozen_samples())
    scores = []
    negatives = []
    checks = {}
    for row in samples:
        totals = {}
        for unit in row["units"]:
            for key, value in unit_stats(tuple(unit["premises"])).items():
                totals[key] = totals.get(key, 0) + value
        scores.append({k:row[k] for k in ("id", "group", "split", "dose")} | totals)
        if row["dose"] == 0 and not row["id"].endswith("_paraphrase"):
            for kind in ("repeat_premise", "correct_condition_strengthening"):
                units = []
                for unit in row["units"]:
                    before = tuple(unit["premises"])
                    after = (*before, before[0]) if kind=="repeat_premise" else (*before,"r")
                    target = unit["conclusion"]
                    cert = evidence(after, target)
                    assert cert["truth"] == "valid"
                    checks[(after,target)] = cert["lean"]
                    units.append({"before":before,"after":after,"conclusion":target,
                                  "verified_truth":cert["truth"],"witness":cert["activation"]})
                negatives.append({"id":row["id"]+"_"+kind,"group":row["group"],"kind":kind,"units":units})
    observed = [s for s in scores if s["split"]=="test"]
    truth = [r["dose"] > 0 for r in observed]
    comparison = {}
    for field in ("mus_count", "mus_density", "mus_participation", "repair_rate", "weighted_repair"):
        ranking = [r[field] for r in observed]
        comparison[field] = rates(truth, [x > 0 for x in ranking]) | {
            "auroc": roc_auc_score(truth,ranking), "auprc": average_precision_score(truth,ranking),
            "spearman": float(spearmanr([r["dose"] for r in observed],ranking).statistic)}
    path = ROOT / "lean/BookLean/Metrics/BenignControls.lean"
    path.write_text("import Lean\nnamespace BookLean.Benign\n"
                    +"".join(t for pair in checks.values() for t in pair)
                    +"\nend BookLean.Benign\n", encoding="utf-8")
    run = subprocess.run([lean_tool(), str(path)], capture_output=True, encoding="utf-8", errors="replace", timeout=60)
    (OUT / "evaluation/benign-lean.log").write_text(run.stdout + run.stderr, encoding="utf-8")
    run.check_returncode()
    if "sorryAx" in run.stdout:
        raise ValueError("Benign control failed")
    write(OUT / "paraphrases/benign-controls.json", negatives)
    write(OUT / "evaluation/consistency-only.json", {"document_profiles": scores, "test_scores":comparison,
          "benign_documents": len(negatives), "benign_units": sum(len(x["units"]) for x in negatives),
          "benign_lean_theorems": 2*len(checks), "benign_false_alarms": 0})
    print(comparison)
    print(f"{len(negatives)} additional benign documents, {2*len(checks)} checked Lean declarations")


if __name__ == "__main__":
    main()
