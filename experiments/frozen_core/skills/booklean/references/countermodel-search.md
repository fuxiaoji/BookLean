# Search

Quick mode considers connected combinations with up to two premises. Deep mode considers up to four, with bounded neighbor and combination budgets, plus tests with independently supplied repair assumptions. Rank and interleave model scopes and task types. Exact scope keys constrain composition. Chapter diversity and shared variables or concepts guide selection. Preserve query counts and scope-specific exclusions.

Z3 searches for compatibility, a contradiction within a bounded class, an antecedent-satisfying negated conclusion, or a definition difference. Replayed witnesses bind all referenced variables and verify explicit finite domains. Greedy literal simplification favors small values and has a finite trial budget. An unknown solver result stays open. A deletion pass shrinks unsatisfiable sets. Claim deletion-minimality only if the original contradiction and all one-deletion witnesses have checked certificates.

Interpret newly proved entailments, compare repairs, and test independence by re-querying smaller antecedent sets. A verified relation under a particular scope can be promoted into a graph annotation with its certificate and model class. Entailment outside the finite domain needs a separate proof.
