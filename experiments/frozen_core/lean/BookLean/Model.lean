import Lean

namespace BookLean

def Relation (α β : Type) := α → β → Prop
def Collection (α : Type) := α → Prop

structure TransitionSystem (State : Type) where
  initial : Collection State
  step : BookLean.Relation State State

def ValidTrace {State : Type} (system : TransitionSystem State) (trace : Nat → State) : Prop :=
  system.initial (trace 0) ∧ ∀ t, system.step (trace t) (trace (t + 1))

def Always {State : Type} (predicate : Collection State) (trace : Nat → State) : Prop :=
  ∀ t, predicate (trace t)

def Eventually {State : Type} (predicate : Collection State) (trace : Nat → State) : Prop :=
  ∃ t, predicate (trace t)

def Necessary {World : Type} (access : BookLean.Relation World World)
    (predicate : Collection World) (world : World) : Prop :=
  ∀ next, access world next → predicate next

def Maximizes {Choice Score : Type} [LE Score]
    (feasible : Collection Choice) (score : Choice → Score) (choice : Choice) : Prop :=
  feasible choice ∧ ∀ other, feasible other → score other ≤ score choice

structure FiniteDistribution (n : Nat) where
  mass : Fin n → Rat
  nonnegative : ∀ i, 0 ≤ mass i
  normalized : ((List.finRange n).map mass).foldl (· + ·) 0 = 1

end BookLean
