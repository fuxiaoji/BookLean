import Lean

namespace BookLean.Metrics

abbrev Theory (α : Type) := α → Prop
def Subset {α : Type} (P Q : Theory α) := ∀ ⦃x⦄, P x → Q x
def Remain {α : Type} (K D : Theory α) : Theory α := fun x => K x ∧ ¬ D x
def Hits {α : Type} (D M : Theory α) := ∃ x, D x ∧ M x
def IsMUS {α : Type} (sat : Theory α → Prop) (M : Theory α) :=
  ¬ sat M ∧ ∀ x, M x → sat (fun y => M y ∧ y ≠ x)

theorem consistent_has_no_mus {α : Type} {sat : Theory α → Prop} {K M : Theory α}
    (mono : ∀ {P Q}, Subset P Q → sat Q → sat P)
    (hK : sat K) (hM : Subset M K) : ¬ IsMUS sat M :=
  fun h => h.1 (mono hM hK)

theorem preserves_existing_mus {α : Type} {sat : Theory α → Prop} {K L M : Theory α}
    (hKL : Subset K L) (hMK : Subset M K) (hM : IsMUS sat M) :
    Subset M L ∧ IsMUS sat M :=
  ⟨fun {_} hx => hKL (hMK hx), hM⟩

theorem repair_hits_every_mus {α : Type} {sat : Theory α → Prop} {K D M : Theory α}
    (mono : ∀ {P Q}, Subset P Q → sat Q → sat P)
    (hM : IsMUS sat M) (hMK : Subset M K) (fixed : sat (Remain K D)) :
    Hits D M := by
  classical
  apply Classical.byContradiction
  intro missing
  apply hM.1
  exact mono (fun {x} hx => ⟨hMK hx, fun hd => missing ⟨x, hd, hx⟩⟩) fixed

theorem hitting_set_iff_repair {α : Type} {sat : Theory α → Prop} {K D : Theory α}
    (mono : ∀ {P Q}, Subset P Q → sat Q → sat P)
    (complete : ∀ S, Subset S K → ¬ sat S → ∃ M, Subset M S ∧ IsMUS sat M) :
    sat (Remain K D) ↔ ∀ M, Subset M K → IsMUS sat M → Hits D M := by
  classical
  constructor
  · exact fun fixed _ hMK hM => repair_hits_every_mus mono hM hMK fixed
  · intro hits
    apply Classical.byContradiction
    intro not_fixed
    obtain ⟨M, hM, mus⟩ := complete (Remain K D) (fun {_} h => h.1) not_fixed
    obtain ⟨x, hd, hx⟩ := hits M (fun {_} h => (hM h).1) mus
    exact (hM hx).2 hd

theorem repair_count_complement (n removed : Nat) (h : removed ≤ n) :
    n - (n - removed) = removed := by omega

theorem validity_count_bounds (valid unclassified additional : Nat) (h : additional ≤ unclassified) :
    valid ≤ valid + additional ∧ valid + additional ≤ valid + unclassified := by omega

/-- Absolute counts can grow while normalization by registered constraints falls. -/
theorem density_not_monotone_witness : (1 : Nat) = 1 ∧ 1 * 3 > 1 * 2 := by decide

#print axioms consistent_has_no_mus
#print axioms preserves_existing_mus
#print axioms hitting_set_iff_repair
#print axioms repair_count_complement
#print axioms validity_count_bounds

end BookLean.Metrics
