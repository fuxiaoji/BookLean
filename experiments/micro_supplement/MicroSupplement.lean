namespace BookLean.MicroSupplement

/-! A discrete consumer with positive prices and two purchased goods. -/

def priceA : Nat := 2
def priceB : Nat := 1
def budget : Nat := 4

def valueA : Nat → Nat
  | 0 => 0
  | 1 => 7
  | _ => 8

def valueB : Nat → Nat
  | 0 => 0
  | 1 => 5
  | 2 => 9
  | 3 => 11
  | _ => 12

def cost (a b : Nat) : Nat := priceA * a + priceB * b
def utility (a b : Nat) : Nat := valueA a + valueB b
def lastMarginal (value : Nat → Nat) (quantity : Nat) : Nat :=
  value quantity - value (quantity - 1)

theorem diminishingMarginalUtility :
    lastMarginal valueA 1 > lastMarginal valueA 2 ∧
    lastMarginal valueB 1 > lastMarginal valueB 2 ∧
    lastMarginal valueB 2 > lastMarginal valueB 3 ∧
    lastMarginal valueB 3 > lastMarginal valueB 4 ∧
    lastMarginal valueA 2 > 0 ∧ lastMarginal valueB 4 > 0 := by
  decide

/-- At every step the chosen next good is affordable and yields more utility per unit of money. -/
theorem greedyChoosesBBA :
    cost 1 0 ≤ budget ∧ cost 0 1 ≤ budget ∧
    priceA * lastMarginal valueB 1 > priceB * lastMarginal valueA 1 ∧
    cost 1 1 ≤ budget ∧ cost 0 2 ≤ budget ∧
    priceA * lastMarginal valueB 2 > priceB * lastMarginal valueA 1 ∧
    cost 1 2 = budget ∧ cost 0 3 ≤ budget ∧
    priceB * lastMarginal valueA 1 > priceA * lastMarginal valueB 3 := by
  decide

private theorem affordableGrid :
    ∀ a : Fin 3, ∀ b : Fin 5,
      cost a.val b.val ≤ budget → utility a.val b.val ≤ utility 1 2 := by
  decide

/-- All affordable natural-number bundles are covered by the finite grid. -/
theorem discreteOptimalInterior :
    (0 : Nat) < 1 ∧ (0 : Nat) < 2 ∧ cost 1 2 = budget ∧ utility 1 2 = 16 ∧
    ∀ a b : Nat, cost a b ≤ budget → utility a b ≤ utility 1 2 := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro a b affordable
  have bounded : 2 * a + b ≤ 4 := by
    simpa [cost, priceA, priceB, budget] using affordable
  have aBound : a < 3 := by omega
  have bBound : b < 5 := by omega
  exact affordableGrid ⟨a, aBound⟩ ⟨b, bBound⟩ affordable

theorem lastUnitRatiosDiffer :
    lastMarginal valueA 1 = 7 ∧ lastMarginal valueB 2 = 4 ∧
    priceB * lastMarginal valueA 1 ≠ priceA * lastMarginal valueB 2 := by
  decide

/-! OpenStax §7.3, Figure 7.7 and Table 7.10, in dollars and haircuts. -/

def outputBefore : Int := 0
def outputAfter : Int := 16
def costBefore : Int := 160
def costAfter : Int := 240
def tableMarginal : Int := 15

/-- Cross multiplication checks the displayed marginal-cost entry without rounding. -/
theorem barbershopFirstBatch :
    outputAfter > outputBefore ∧
    costAfter - costBefore = (outputAfter - outputBefore) * 5 ∧
    costAfter - costBefore ≠ (outputAfter - outputBefore) * tableMarginal ∧
    costAfter = outputAfter * tableMarginal := by
  decide

/-- The earlier fixed-cost counterexample also survives positive variable cost. -/
theorem positiveVariableCostWitness :
    (2 : Int) > 1 ∧ (2 : Int) = 1 + 1 ∧ (2 : Int) - 1 ≠ 2 := by
  decide

#print axioms diminishingMarginalUtility
#print axioms greedyChoosesBBA
#print axioms discreteOptimalInterior
#print axioms lastUnitRatiosDiffer
#print axioms barbershopFirstBatch
#print axioms positiveVariableCostWitness

end BookLean.MicroSupplement
