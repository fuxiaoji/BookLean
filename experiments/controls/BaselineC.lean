import Lean

namespace BookLeanCertificates

theorem q_compatible : ¬ (∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int)))) := by decide
#print axioms q_compatible

theorem q_compatible_feasible : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by decide
#print axioms q_compatible_feasible

theorem q_correct : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) → (v_q = true)) ∧ (v_p = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms q_correct

theorem q_correct_feasible : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ (v_p = true)) := by decide
#print axioms q_correct_feasible

theorem q_crosschapter : ¬ (∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int)))) := by decide
#print axioms q_crosschapter

theorem q_crosschapter_feasible : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by decide
#print axioms q_crosschapter_feasible

theorem q_definition : ¬ (∃ v_open : Bool, ∃ v_specific : Bool, (¬ (((v_open = true) ∧ (v_specific = true)) ↔ (v_specific = true)))) := by decide
#print axioms q_definition

theorem q_direction : ¬ (∃ v_e : Bool, ∃ v_t : Bool, ((((v_t = true) → (v_e = true)) ∧ (v_e = true)) ∧ (¬ (v_t = true)))) := by decide
#print axioms q_direction

theorem q_direction_feasible : ∃ v_e : Bool, ∃ v_t : Bool, (((v_t = true) → (v_e = true)) ∧ (v_e = true)) := by decide
#print axioms q_direction_feasible

theorem q_exception : ¬ (∃ v_e : Bool, ∃ v_p : Bool, ∃ v_q : Bool, (((((v_p = true) ∧ (¬ (v_e = true))) → (v_q = true)) ∧ (v_p = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms q_exception

theorem q_exception_feasible : ∃ v_e : Bool, ∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) ∧ (¬ (v_e = true))) → (v_q = true)) ∧ (v_p = true)) := by decide
#print axioms q_exception_feasible

theorem q_missing : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) → (v_q = true))) ∧ (¬ (v_q = true)))) := by decide
#print axioms q_missing

theorem q_missing_feasible : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true))) := by decide
#print axioms q_missing_feasible

theorem q_quantifier : ¬ (∃ v_a : Bool, ∃ v_b : Bool, ((((v_a = true) ∨ (v_b = true))) ∧ (¬ ((v_a = true) ∧ (v_b = true))))) := by decide
#print axioms q_quantifier

theorem q_quantifier_feasible : ∃ v_a : Bool, ∃ v_b : Bool, (((v_a = true) ∨ (v_b = true))) := by decide
#print axioms q_quantifier_feasible

end BookLeanCertificates
