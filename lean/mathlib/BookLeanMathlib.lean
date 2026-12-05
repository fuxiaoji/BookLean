import Mathlib.Data.Real.Basic

noncomputable section

namespace BookLean

structure RealFiniteDistribution (n : Nat) where
  mass : Fin n → ℝ
  nonnegative : ∀ i, 0 ≤ mass i
  normalized : (List.finRange n).foldl (fun sum i => sum + mass i) 0 = 1

def ExpectedFinite {n : Nat} (distribution : RealFiniteDistribution n) (value : Fin n → ℝ) : ℝ :=
  (List.finRange n).foldl (fun sum i => sum + distribution.mass i * value i) 0

def IsRealMaximizer {α : Type} (feasible : Set α) (score : α → ℝ) (x : α) : Prop :=
  x ∈ feasible ∧ ∀ y ∈ feasible, score y ≤ score x

end BookLean
