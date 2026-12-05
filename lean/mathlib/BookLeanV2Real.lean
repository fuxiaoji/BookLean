import Mathlib.Data.Real.Basic

namespace BookLean.Atlas.RealModels

noncomputable def normalizedRepair (removed total : ℝ) := removed / total
noncomputable def normalizedCompatible (removed total : ℝ) := (total - removed) / total

theorem maximumCompatibleComplementsMinimumRepair (removed total : ℝ) (h : total ≠ 0) :
    normalizedCompatible removed total = 1 - normalizedRepair removed total := by
  unfold normalizedCompatible normalizedRepair
  rw [sub_div, div_self h]

theorem fixedQuantityDeficit (q price ac : ℝ) (positive : 0 < q) (lowerPrice : price < ac) :
    q * (price - ac) < 0 :=
  mul_neg_of_pos_of_neg positive (sub_neg.mpr lowerPrice)

noncomputable def coreShareTotal : List ℝ → ℝ
  | [] => 0
  | size :: tail => size * (1 / size) + coreShareTotal tail

theorem equalShareCoreMass (sizes : List ℝ) (positive : ∀ size ∈ sizes, 0 < size) :
    coreShareTotal sizes = (sizes.length : ℝ) := by
  induction sizes with
  | nil => simp [coreShareTotal]
  | cons n rest ih =>
    have hn : n ≠ 0 := ne_of_gt (positive n (by simp))
    have hrest : ∀ x ∈ rest, 0 < x := fun x hx => positive x (by simp [hx])
    have share : n * (1 / n) = (1 : ℝ) := by rw [mul_one_div, div_self hn]
    simp only [coreShareTotal, List.length_cons, Nat.cast_succ]
    rw [share, ih hrest, add_comm]

#print axioms maximumCompatibleComplementsMinimumRepair
#print axioms fixedQuantityDeficit
#print axioms equalShareCoreMass

end BookLean.Atlas.RealModels
