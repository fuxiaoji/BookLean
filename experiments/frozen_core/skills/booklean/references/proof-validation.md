# Lean validation

The bounded compiler emits an existential witness or the negation of an explicit finite-domain existential. The variables use `Bool` and offset `Fin n` values. The verifier uses Lean kernel reduction via `decide` or a checked arithmetic tactic. It checks feasible antecedents for proved implications, and replays each candidate deletion witness for minimized conflicts.

Read each theorem statement against the frozen data. The verifier records the exact Lean version, every `#print axioms`, the Lake result and optionally a fresh `leanchecker` replay. Allowed dependencies are `propext`, `Classical.choice`, and `Quot.sound`. No `native_decide`, `sorry`, `admit`, custom axioms or skipped kernel checking. Manual Lean files require separate reviewed statements and the same axiom policy. For untrusted binaries or untrusted Lean metaprograms, use a separate environment and the official comparator or an external kernel.
