"""Held-out Boyd–Vandenberghe source registration and declared finite models."""

import json
from pathlib import Path


AUTHOR = "Stephen Boyd and Lieven Vandenberghe"
SECTION = "§4.2.3"
URL = "https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf"
PAGES = {
    139: ("BV.4.2.3.p139", 153, "0f490f1a0e95a257306b3dfd"),
    140: ("BV.4.2.3.p140", 154, "5f32503c176e6ca59aefc67b"),
}
FULL_SHA = "40d976c83c18cce1900eff8c41bd5ad408c102b813af39d05ff85678ccf8d76e"
P139_EQ420 = "printed p.139, §4.2.3, equation (4.20)"
P139_EQ421 = "printed p.139, §4.2.3, equation (4.21) and first proof paragraph"
P139_FIG = "printed p.139, §4.2.3 paragraph after (4.21), Figure 4.2"
P140_NEC = "printed p.140, §4.2.3, first three paragraphs and line-segment proof"
P140_EQ422 = "printed p.140, §4.2.3, Unconstrained problems, equation (4.22)"
P140_EXAMPLE = "printed p.140, §4.2.3, Example 4.5, first paragraph and its stationary equation"


def concept(key, label, page, span, meaning):
    return dict(id=key, label=label, definitions=[dict(source_id=PAGES[page][0], source_span=span, meaning=meaning)])


def interpretation(key, description, assumptions, omissions):
    return dict(id=key, description=description, assumptions=assumptions, omissions=omissions)


def claim(number, page, span, paraphrase, concepts, premises, conclusion, dependencies, interpretations, status="eligible"):
    return dict(
        claim_id=f"BV.OPT.{number:02d}", source_id=PAGES[page][0], source_span=span, author=AUTHOR,
        paraphrase=paraphrase, claim_type="conditional", concepts=concepts, explicit_premises=premises,
        implicit_premise_candidates=[], conclusion=conclusion, quantifiers=["∀ candidates in the stated domain"],
        scope=f"differentiable convex optimization, {SECTION}", time_context="atemporal",
        modality="mathematical", interpretations=interpretations,
        dependencies=[f"BV.OPT.{index:02d}" for index in dependencies],
        lean_declaration="", formalization_status=status,
    )


CLAIMS = [
    claim(1, 139, P139_EQ420, "A differentiable convex objective dominates its first-order affine support at a domain point.",
          ["objective", "direction"], ["Convex objective on its domain", "Differentiability at x"], "f(y) ≥ f(x) + ∇f(x)ᵀ(y−x).", [],
          [interpretation("scalar_support", "Use integer objective values fx, fy and the directional linear term d.",
                          ["Examine one candidate pair; f values and d have bounded integral representatives."],
                          ["The convexity-to-support theorem is assumed in this finite abstraction."])]),
    claim(2, 139, P139_EQ421, "For a feasible candidate, nonnegative objective derivative toward every feasible point suffices for optimality.",
          ["objective", "direction", "optimality", "feasible"], ["Candidate and comparison points feasible", "Every feasible direction difference has nonnegative inner product", "First-order support inequality"],
          "The candidate objective value is no larger than any feasible comparison value.", [1],
          [interpretation("pair_sufficiency", "Take one arbitrary feasible pair and check the inequality for that pair.",
                          ["The pair is already in X."], ["A finite set of scalar values replaces an arbitrary Euclidean function."])]),
    claim(3, 140, P140_NEC, "At an optimum in a convex feasible set, no feasible point gives a negative linear directional term.",
          ["direction", "optimality", "feasible"], ["X is convex", "Objective differentiable along the line segment", "Candidate is optimal"],
          "With a negative directional derivative, nearby feasible points on the segment improve the objective.", [],
          [interpretation("segment_proof", "Keep the real segment and derivative proof as an unfrozen formalization task.",
                          [], ["The finite DSL lacks a derivative operator and arbitrarily small positive t."])], status="deferred"),
    claim(4, 140, P140_EQ422, "For the unconstrained differentiable convex problem, optimality and zero gradient are equivalent.",
          ["objective", "direction", "optimality", "open_domain"], ["Objective differentiable and convex", "No added constraints", "The comparison direction remains within the open objective domain locally"],
          "A feasible x minimizes the objective exactly when ∇f(x)=0.", [2, 3],
          [interpretation("scalar_quadratic", "Use x=0 in f(y)=p·y²/2+q·y and one comparison y=1. Convexity, p≥0, can be included or deliberately deleted in the search.",
                          ["p and q are bounded integers; q=0 represents stationarity at x=0."],
                          ["This proves a finite algebraic projection, not the continuous necessity theorem."])]),
    claim(5, 139, P139_FIG, "A constrained optimum may have a nonzero gradient and a supporting hyperplane to X.",
          ["direction", "feasible", "optimality", "open_domain"], ["Convex feasible set", "Feasible candidate passes the directional condition"],
          "At a boundary point of X, nonzero gradient is compatible with optimality.", [2],
          [interpretation("boundary_grid", "Use the convex 1-D objective f(t)=(t+1)² on the nonnegative half-line, formally checking integer test points t∈{0,1,2} with candidate x=0 and derivative 2.",
                          ["Parameter y ranges over {0,1,2}; candidate is 0. No differentiability claim is taken from a finite set by itself."],
                          ["The positive certificate is finite. The model formula derives from the stated ambient real polynomial."])]),
    claim(6, 140, P140_EXAMPLE, "A positive-definite quadratic objective admits a unique minimizer described by its linear stationarity equation.",
          ["objective", "direction", "optimality"], ["P is positive definite", "Objective is unconstrained quadratic"],
          "The unique minimizer solves Px+q=0.", [4],
          [interpretation("positive_definite", "Retain the matrix statement as a deferred general target.",
                          [], ["The test does not reconstruct the unrestricted matrix proof."])], status="deferred"),
]

CLAIM_BY_ID = {item["claim_id"]: item for item in CLAIMS}


def group(key, number, label, role, expression, scope):
    claim_id = f"BV.OPT.{number:02d}"
    return dict(id=key, claim_id=claim_id, interpretation=label, role=role, expr=expression,
                scope=scope, chapter=SECTION, concepts=CLAIM_BY_ID[claim_id]["concepts"])


def model(variables, scope, parts):
    return dict(variables=variables, groups=[group(*part, scope) for part in parts])


CORPUS = dict(
    id="holdout", title="Convex Optimization", author=AUTHOR,
    edition="Cambridge University Press (2004); Stanford author-hosted edition PDF",
    language="en", translation="English original",
    rights="Author-hosted read access. Neither the PDF nor the extracted passages are archived in deliverable ZIP files.",
    sources=[
        dict(id=source_id, url=f"{URL}#page={physical}", sha256=FULL_SHA, chapter=SECTION,
             locator=f"Printed p.{printed}, PDF page {physical} (1-based), subset block {block}")
        for printed, (source_id, physical, block) in PAGES.items()
    ],
    coverage=dict(total_chapters=1, read_chapters=1, scanned_fraction=1.0,
                  basis="One held-out excerpt only: §4.2.3 on printed pp.139–140, PDF physical pages 153–154."),
    concepts=[
        concept("objective", "Convex differentiable objective", 139, P139_EQ420, "Real-valued convex objective and its affine first-order lower bound."),
        concept("direction", "Directional first-order term", 139, P139_EQ421, "Dot product of ∇f(x) and y−x."),
        concept("optimality", "Feasible global minimizer", 139, P139_EQ421, "A point of X whose value is less than or equal to all values on X."),
        concept("feasible", "Feasible set", 139, P139_EQ421, "Points satisfying the inequality and equality constraints together with the domain condition."),
        concept("open_domain", "Ambient open objective domain", 140, P140_EQ422, "Local negative-gradient moves remain in the domain in the unconstrained derivation."),
    ],
    claims=CLAIMS,
    models={
        "pair": model({"fx": [-2, 2], "fy": [-2, 2], "d": [-2, 2]},
                      "One feasible pair under first-order support", [
                          ("support", 1, "scalar_support", "premise", "fy >= fx + d"),
                          ("direction_nonnegative", 2, "pair_sufficiency", "premise", "d >= 0"),
                          ("optimal_pair", 2, "pair_sufficiency", "target", "fy >= fx"),
                      ]),
        "stationarity": model({"p": [-2, 2], "q": [-2, 2]},
                              "One comparison in a differentiable scalar quadratic", [
                                  ("convex_quadratic", 4, "scalar_quadratic", "premise", "p >= 0"),
                                  ("zero_gradient", 4, "scalar_quadratic", "premise", "q == 0"),
                                  ("weakening_probe", 4, "scalar_quadratic", "target", "implies(q == 0, p + 2*q >= 0)"),
                              ]),
        "boundary": model({"y": [0, 2], "grad": [0, 2]},
                          "Boundary point of a constrained convex scalar quadratic", [
                              ("gradient_at_boundary", 5, "boundary_grid", "premise", "grad == 2"),
                              ("direction_feasible", 5, "boundary_grid", "premise", "grad * y >= 0"),
                              ("pair_value_order", 2, "pair_sufficiency", "target", "(y+1)*(y+1) >= 1"),
                              ("leakage_unconstrained", 5, "boundary_grid", "target", "implies((y+1)*(y+1) >= 1, grad == 0)"),
                          ]),
    },
)

if __name__ == "__main__":
    Path(__file__).with_name("corpus.json").write_text(json.dumps(CORPUS, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
