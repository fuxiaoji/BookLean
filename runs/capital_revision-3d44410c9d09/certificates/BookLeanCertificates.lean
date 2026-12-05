import Lean

namespace BookLeanCertificates

theorem q_b4a64c1c39531edf : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (¬ ((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ↔ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_b4a64c1c39531edf

theorem q_88ab8a95ebaf6e36 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_88ab8a95ebaf6e36

theorem q_23ab8c97e5e90f27 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_23ab8c97e5e90f27

theorem q_652142f0512e8812 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (True ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_652142f0512e8812

theorem q_045397c88598f87e : ¬ (∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ (((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int))))))) := by decide
#print axioms q_045397c88598f87e

theorem q_045397c88598f87e_feasible : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ (((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_045397c88598f87e_feasible

theorem q_b97c721b401ce77b : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ (((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_b97c721b401ce77b

theorem q_2dd6cf27d492c904 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ (((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int)))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2dd6cf27d492c904

theorem q_8b1cdf48df2cf215 : ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, (True ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_8b1cdf48df2cf215

theorem q_0f945a0cf15ab1ff : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_0f945a0cf15ab1ff

theorem q_d7ca180374739c1e : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_d7ca180374739c1e

theorem q_2f7b625b4ac42432 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2f7b625b4ac42432

theorem q_6ddaf8c38a7c2dd9 : ¬ (∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int))))))) := by decide
#print axioms q_6ddaf8c38a7c2dd9

theorem q_6ddaf8c38a7c2dd9_feasible : ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_6ddaf8c38a7c2dd9_feasible

theorem q_60bdd576793c9625 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_60bdd576793c9625

theorem q_7cc29ca638b24144 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int)))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_7cc29ca638b24144

theorem q_a0303b22b467d22f : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_a0303b22b467d22f

theorem q_47e2e957e7b7d9cd : ∃ v_advanced : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_47e2e957e7b7d9cd

theorem q_20177249bd161dc2 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int))))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_20177249bd161dc2

theorem q_8fd1f622d8573233 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_8fd1f622d8573233

theorem q_9840fc79fae2cb95 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_9840fc79fae2cb95

theorem q_9b5c2437c6da8536 : ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_9b5c2437c6da8536

theorem q_7b21ebe32a9687f8 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, (((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) ∧ (¬ (((v_cost_reference.val : Int) + (1 : Int)) = ((v_denominator_reference.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_7b21ebe32a9687f8

end BookLeanCertificates
