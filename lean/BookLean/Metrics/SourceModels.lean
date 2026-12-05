import Lean

namespace BookLean.Atlas.Models

namespace Capital

def costBasis (consumed varCap : Int) := consumed + varCap
def profitBasis (advanced varCap : Int) := advanced + varCap

theorem basisDifference (consumed advanced varCap : Int) :
    profitBasis advanced varCap - costBasis consumed varCap = advanced - consumed := by
  unfold profitBasis costBasis
  omega

theorem distinctBases (consumed advanced varCap : Int) (h : advanced > consumed) :
    profitBasis advanced varCap > costBasis consumed varCap := by
  have delta := basisDifference consumed advanced varCap
  omega

theorem originalBindingIncompatible (consumed advanced varCap reference : Int)
    (strict : advanced > consumed) (cost : reference = costBasis consumed varCap)
    (denominator : reference = profitBasis advanced varCap) : False := by
  have order := distinctBases consumed advanced varCap strict
  omega

theorem repairedBindingWitness : ∃ (consumed advanced varCap : Int),
    advanced > consumed ∧ costBasis consumed varCap = 1 ∧ profitBasis advanced varCap = 2 :=
  ⟨0, 1, 1, by decide⟩

def annualSurplus (rounds : Nat) (surplus : Int) := (List.replicate rounds surplus).sum
def annualRate (rounds : Nat) (surplus capital : Int) : Rat :=
  (annualSurplus rounds surplus : Rat) / (capital : Rat)

theorem annualSurplusFromSameRound (rounds : Nat) (surplus : Int) :
    annualSurplus rounds surplus = (rounds : Int) * surplus :=
  List.sum_replicate_int

theorem annualProfitNumerator (rounds : Nat) (surplus capital : Int) (_positive : 0 < capital) :
    annualRate rounds surplus capital = (((rounds : Int) * surplus : Int) : Rat) / (capital : Rat) := by
  unfold annualRate
  rw [annualSurplusFromSameRound]

theorem equalAnnualRates (n m : Nat) (s t capA capB : Int)
    (sameSurplus : annualSurplus n s = annualSurplus m t) (sameCapital : capA = capB) :
    annualRate n s capA = annualRate m t capB := by
  unfold annualRate
  rw [sameSurplus, sameCapital]

end Capital

namespace Mao

structure Process (Object Stage Contradiction : Type) where
  fundamental : Object → Contradiction → Prop
  present : Object → Stage → Contradiction → Prop
  primary : Object → Stage → Contradiction → Prop
  primaryPresent : ∀ obj time c, primary obj time c → present obj time c
  uniquePrimary : ∀ obj time a b, primary obj time a → primary obj time b → a = b

theorem uniqueAtStageAllowsSwitch :
    ∃ p : Process Unit Bool Bool,
      p.fundamental () false ∧
      (∀ stage, p.present () stage false) ∧ p.primary () false false ∧ p.primary () true true := by
  let p : Process Unit Bool Bool :=
    { fundamental := fun _ c => c = false
      present := fun _ _ _ => True
      primary := fun _ stage c => c = stage
      primaryPresent := fun _ _ _ _ => True.intro
      uniquePrimary := fun _ _ _ _ ha hb => ha.trans hb.symm }
  exact ⟨p, rfl, fun _ => True.intro, rfl, rfl⟩

def practiceAndReturn {State : Type} (learn act : State → State → Prop) (x z : State) :=
  ∃ middle, learn x middle ∧ act middle z

theorem twoStageFeedback {State : Type} {learn act : State → State → Prop} {x y z : State}
    (first : learn x y) (second : act y z) : practiceAndReturn learn act x z :=
  ⟨y, first, second⟩

end Mao

namespace Hayek

structure Institution (Provider Good : Type) where
  offers : Provider → Good → Prop
  accessible : Provider → Prop
  independent : Provider → Provider → Prop

def reachableExit {P G : Type} (system : Institution P G) (p : P) (good : G) :=
  ∃ q, system.offers q good ∧ system.accessible q ∧ system.independent p q

theorem monopolizedGoodBlocksExit {P G : Type} (system : Institution P G) (p : P) (good : G)
    (sole : ∀ q, system.offers q good → q = p)
    (noSelf : ¬ system.independent p p) : ¬ reachableExit system p good := by
  intro witness
  obtain ⟨q, sale, _, hd⟩ := witness
  have identity := sole q sale
  exact noSelf (identity ▸ hd)

end Hayek

namespace Micro

def marginal (cost : Nat → Int) (output : Nat) := cost (output + 1) - cost output

theorem firstMarginalEqCostIff (cost : Nat → Int) :
    marginal cost 0 = cost 1 ↔ cost 0 = 0 := by
  change cost 1 - cost 0 = cost 1 ↔ cost 0 = 0
  omega

def operatingProfitAt (units priceTimesTen averageCostTimesTen : Int) :=
  units * priceTimesTen - units * averageCostTimesTen

theorem regulatedBatchLoss : operatingProfitAt 8 35 57 = -176 := by decide
theorem regulatedBreakEven : operatingProfitAt 6 65 65 = 0 := by decide

inductive Meal | turkey | beef | lasagna
  deriving DecidableEq

def rank (household : Fin 3) (meal : Meal) : Nat :=
  match household.val, meal with
  | 0, .turkey | 1, .beef | 2, .lasagna => 0
  | 0, .beef | 1, .lasagna | 2, .turkey => 1
  | _, _ => 2

def votes (a b : Meal) := ((List.finRange 3).filter (fun voter => rank voter a < rank voter b)).length

theorem majorityCycle :
    votes .turkey .beef = 2 ∧ votes .beef .lasagna = 2 ∧ votes .lasagna .turkey = 2 := by decide

end Micro

#print axioms Capital.originalBindingIncompatible
#print axioms Mao.uniqueAtStageAllowsSwitch
#print axioms Hayek.monopolizedGoodBlocksExit
#print axioms Micro.firstMarginalEqCostIff
#print axioms Capital.annualProfitNumerator
#print axioms Capital.equalAnnualRates
#print axioms Micro.regulatedBatchLoss
#print axioms Micro.regulatedBreakEven
#print axioms Micro.majorityCycle

end BookLean.Atlas.Models
