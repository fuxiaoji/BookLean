import Lean

namespace BookLean.OpenStax

/-- Unit output changes from zero to one, so marginal cost is their total-cost difference. -/
theorem firstUnitEquality_iff_zeroFixed (costZero costOne : Int) :
    costOne - costZero = costOne ↔ costZero = 0 := by
  omega

theorem firstUnitPositiveFixedWitness :
    ∃ costZero costOne : Int,
      0 < costZero ∧ costZero < costOne ∧ costOne - costZero ≠ costOne := by
  exact ⟨1, 2, by decide⟩

#print axioms firstUnitEquality_iff_zeroFixed
#print axioms firstUnitPositiveFixedWitness

end BookLean.OpenStax
