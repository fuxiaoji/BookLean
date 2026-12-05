import Lean

namespace BookLeanCertificates

theorem q_correct : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) → (v_q = true)) ∧ (v_p = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms q_correct

theorem q_correct_feasible : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ (v_p = true)) := by decide
#print axioms q_correct_feasible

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
