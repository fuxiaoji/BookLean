import USTax.Retirement.Found

/-! BookLean independently states the two expected model properties. -/

namespace BookLean.Retirement

open Legal.USTax.Retirement

def initial : Acct := ⟨100000, 0, 0, 0, 0, 100000, 0, 0, 0, 0, 0⟩

/-- The winning concrete path and the direct contribution control. -/
theorem concrete :
    step 250000 initial (.rothContrib 7000) = none ∧
    (run 250000 initial [.afterTax 70000, .tradContrib 7000, .rollIn 100000,
      .inPlanRoth 70000, .convert 7000]).map (fun s => (s.roth, s.taxed)) = some (77000, 0) := by
  constructor
  · decide
  · exact Found.best_works

/-- The proof applies to every action list in the model. -/
theorem ceiling (acts : List Act) (outcome : Acct)
    (allowed : run 250000 initial acts = some outcome) (noTaxedIncome : outcome.taxed = 0) :
    outcome.roth ≤ 77000 :=
  Found.best_is_optimal acts outcome allowed noTaxedIncome

end BookLean.Retirement

#print axioms Legal.USTax.Retirement.direct_blocked
#print axioms Legal.USTax.Retirement.pretax_conservation
#print axioms Legal.USTax.Retirement.no_escape
#print axioms Legal.USTax.Retirement.income_limit_void
#print axioms Legal.USTax.Retirement.roth_ceiling
#print axioms Legal.USTax.Retirement.Found.best_works
#print axioms Legal.USTax.Retirement.Found.best_is_optimal
#print axioms Legal.USTax.Retirement.Found.without_roll_in
#print axioms BookLean.Retirement.concrete
#print axioms BookLean.Retirement.ceiling
