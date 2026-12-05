import Lean

namespace BookLeanCertificates

theorem q_b4a64c1c39531edf : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, (¬ ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ↔ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_b4a64c1c39531edf

theorem q_15f34f2bf796ad45 : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, ((((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int))) ∧ ((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_15f34f2bf796ad45

theorem q_93d6e1b3c9d9eb6d : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, (((((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int))) ∧ ((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int)))))) ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_93d6e1b3c9d9eb6d

theorem q_46d29dd8eb4d4640 : ∃ v_commodities : Bool, ∃ v_division : Bool, (True ∧ (¬ ((v_division = true) → (v_commodities = true)))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_46d29dd8eb4d4640

theorem q_a24519cb2d2cb2b3 : ¬ (∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, (((((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int))) ∧ ((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int))))) ∧ (((v_length0.val : Int) + (2 : Int)) = ((v_length1.val : Int) + (2 : Int)))) ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int)))))) := by decide
#print axioms q_a24519cb2d2cb2b3

theorem q_a24519cb2d2cb2b3_feasible : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, ((((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int))) ∧ ((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int))))) ∧ (((v_length0.val : Int) + (2 : Int)) = ((v_length1.val : Int) + (2 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_a24519cb2d2cb2b3_feasible

theorem q_63f9b3737e9e707f : ∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, (((((v_na.val : Int) + (1 : Int)) < ((v_nb.val : Int) + (1 : Int))) ∧ (((v_s.val : Int) + (1 : Int)) > (0 : Int))) ∧ ((((v_s.val : Int) + (1 : Int)) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > (((v_s.val : Int) + (1 : Int)) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_63f9b3737e9e707f

theorem q_19c6ea55f3a21d91 : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) ∧ (¬ ((((v_s1.val : Int) + (1 : Int)) * (((v_c0.val : Int) + (0 : Int)) + ((v_v0.val : Int) + (1 : Int)))) < (((v_s0.val : Int) + (1 : Int)) * (((v_c1.val : Int) + (0 : Int)) + ((v_v1.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_19c6ea55f3a21d91

theorem q_1b995ad40b1a9067 : ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, (True ∧ (¬ (((v_s1.val : Int) + (1 : Int)) ≤ ((v_s0.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_1b995ad40b1a9067

theorem q_045397c88598f87e : ¬ (∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int))))))) := by decide
#print axioms q_045397c88598f87e

theorem q_045397c88598f87e_feasible : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_045397c88598f87e_feasible

theorem q_7a475bf6dce619e4 : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_7a475bf6dce619e4

theorem q_72d865001942e8cc : ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, (True ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_72d865001942e8cc

theorem q_88ab8a95ebaf6e36 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_88ab8a95ebaf6e36

theorem q_2dd6cf27d492c904 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int)))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2dd6cf27d492c904

theorem q_652142f0512e8812 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (True ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_652142f0512e8812

theorem q_72b4ed6d1f26e2df : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, (((((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int))) ∧ (((v_length0.val : Int) + (2 : Int)) = ((v_length1.val : Int) + (2 : Int)))) ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_72b4ed6d1f26e2df

theorem q_b97c721b401ce77b : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_b97c721b401ce77b

theorem q_3f0fdaed81767d68 : ∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, ((((((v_na.val : Int) + (1 : Int)) < ((v_nb.val : Int) + (1 : Int))) ∧ (((v_s.val : Int) + (1 : Int)) > (0 : Int))) ∧ ((((v_s.val : Int) + (1 : Int)) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > (((v_s.val : Int) + (1 : Int)) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))))) ∧ (¬ (((((v_s.val : Int) + (1 : Int)) * ((v_na.val : Int) + (1 : Int))) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > ((((v_s.val : Int) + (1 : Int)) * ((v_nb.val : Int) + (1 : Int))) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_3f0fdaed81767d68

theorem q_8a7299754e0cb521 : ∃ v_required_kind : Bool, (True ∧ (¬ (v_required_kind = true))) := by
  exact ⟨false, by decide⟩
#print axioms q_8a7299754e0cb521

theorem q_0f945a0cf15ab1ff : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_0f945a0cf15ab1ff

theorem q_e0f6fd75a2222fd3 : ∃ v_commodities : Bool, ∃ v_division : Bool, ∃ v_internal_only : Bool, (((v_internal_only = true) ∧ (v_division = true) ∧ (¬ (v_commodities = true))) ∧ ((v_commodities = true) → (v_division = true))) := by
  exact ⟨false, true, true, by decide⟩
#print axioms q_e0f6fd75a2222fd3

theorem q_3bc4d333a2036544 : ∃ v_commodities : Bool, ∃ v_division : Bool, ∃ v_internal_only : Bool, ((((v_internal_only = true) ∧ (v_division = true) ∧ (¬ (v_commodities = true)))) ∧ (¬ ((v_division = true) → (v_commodities = true)))) := by
  exact ⟨false, true, true, by decide⟩
#print axioms q_3bc4d333a2036544

theorem q_8b1cdf48df2cf215 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_variable : Fin 2, (True ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_8b1cdf48df2cf215

theorem q_c72cb2765ae686ce : ∃ v_cii : Fin 4, ∃ v_replacement : Fin 5, ∃ v_si : Fin 4, ∃ v_vi : Fin 3, (((((v_vi.val : Int) + (1 : Int)) + ((v_si.val : Int) + (0 : Int))) = ((v_cii.val : Int) + (1 : Int))) ∧ (((v_replacement.val : Int) + (0 : Int)) = ((v_cii.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_c72cb2765ae686ce

theorem q_b99ed34cf2544c0b : ∃ v_cii : Fin 4, ∃ v_replacement : Fin 5, ∃ v_required_kind : Bool, ∃ v_si : Fin 4, ∃ v_vi : Fin 3, ((((((v_vi.val : Int) + (1 : Int)) + ((v_si.val : Int) + (0 : Int))) = ((v_cii.val : Int) + (1 : Int))) ∧ (((v_replacement.val : Int) + (0 : Int)) = ((v_cii.val : Int) + (1 : Int)))) ∧ (¬ (v_required_kind = true))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, false, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_b99ed34cf2544c0b

theorem q_e0522c4d78b2163f : ∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, (True ∧ (¬ (((((v_s.val : Int) + (1 : Int)) * ((v_na.val : Int) + (1 : Int))) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > ((((v_s.val : Int) + (1 : Int)) * ((v_nb.val : Int) + (1 : Int))) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_e0522c4d78b2163f

theorem q_70927bd71a7f7560 : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, ((((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int))))) ∧ (((v_length0.val : Int) + (2 : Int)) = ((v_length1.val : Int) + (2 : Int)))) ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_70927bd71a7f7560

theorem q_d7ca180374739c1e : ¬ (∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by decide
#print axioms q_d7ca180374739c1e

theorem q_d7ca180374739c1e_delete_0 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_d7ca180374739c1e_delete_0

theorem q_d7ca180374739c1e_delete_1 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_d7ca180374739c1e_delete_1

theorem q_d7ca180374739c1e_delete_2 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_d7ca180374739c1e_delete_2

theorem q_68d1a0f84b8b21e5 : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, ((((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int)))))) ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_68d1a0f84b8b21e5

theorem q_088fd435778db606 : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (True ∧ (¬ ((((v_s1.val : Int) + (1 : Int)) * (((v_c0.val : Int) + (0 : Int)) + ((v_v0.val : Int) + (1 : Int)))) < (((v_s0.val : Int) + (1 : Int)) * (((v_c1.val : Int) + (0 : Int)) + ((v_v1.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_088fd435778db606

theorem q_6ddaf8c38a7c2dd9 : ¬ (∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int))))))) := by decide
#print axioms q_6ddaf8c38a7c2dd9

theorem q_6ddaf8c38a7c2dd9_feasible : ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_6ddaf8c38a7c2dd9_feasible

theorem q_60bdd576793c9625 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_60bdd576793c9625

theorem q_6873e0f402a33090 : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) ∧ (¬ (((v_s1.val : Int) + (1 : Int)) ≤ ((v_s0.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_6873e0f402a33090

theorem q_48ef87e193ee43d5 : ¬ (∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) ∧ (¬ ((((v_s1.val : Int) + (1 : Int)) * (((v_c0.val : Int) + (0 : Int)) + ((v_v0.val : Int) + (1 : Int)))) < (((v_s0.val : Int) + (1 : Int)) * (((v_c1.val : Int) + (0 : Int)) + ((v_v1.val : Int) + (1 : Int)))))))) := by decide
#print axioms q_48ef87e193ee43d5

theorem q_48ef87e193ee43d5_feasible : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_48ef87e193ee43d5_feasible

theorem q_a0303b22b467d22f : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_a0303b22b467d22f

theorem q_2f7b625b4ac42432 : ¬ (∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))))) := by decide
#print axioms q_2f7b625b4ac42432

theorem q_2f7b625b4ac42432_feasible : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2f7b625b4ac42432_feasible

theorem q_b3995f4156dcc827 : ¬ (∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) ∧ (¬ (((v_s1.val : Int) + (1 : Int)) ≤ ((v_s0.val : Int) + (1 : Int)))))) := by decide
#print axioms q_b3995f4156dcc827

theorem q_b3995f4156dcc827_feasible : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_b3995f4156dcc827_feasible

theorem q_7cc29ca638b24144 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int)))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_7cc29ca638b24144

theorem q_2cff849861c8608d : ∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, ((((((v_s.val : Int) + (1 : Int)) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > (((v_s.val : Int) + (1 : Int)) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))))) ∧ (¬ (((((v_s.val : Int) + (1 : Int)) * ((v_na.val : Int) + (1 : Int))) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > ((((v_s.val : Int) + (1 : Int)) * ((v_nb.val : Int) + (1 : Int))) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2cff849861c8608d

theorem q_c14e44f53a299dfe : ∃ v_cii : Fin 4, ∃ v_required_kind : Bool, ∃ v_si : Fin 4, ∃ v_vi : Fin 3, ((((((v_vi.val : Int) + (1 : Int)) + ((v_si.val : Int) + (0 : Int))) = ((v_cii.val : Int) + (1 : Int)))) ∧ (¬ (v_required_kind = true))) := by
  exact ⟨⟨0, by decide⟩, false, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_c14e44f53a299dfe

theorem q_4c88f8c232f88186 : ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, (((((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int)))) ∧ (¬ (((v_surplus1.val : Int) + (0 : Int)) > ((v_surplus0.val : Int) + (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_4c88f8c232f88186

theorem q_1f079f46160c0691 : ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) ∧ (¬ (((v_s1.val : Int) + (1 : Int)) ≤ ((v_s0.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_1f079f46160c0691

theorem q_47e2e957e7b7d9cd : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_47e2e957e7b7d9cd

theorem q_20177249bd161dc2 : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, ((((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int))))) ∧ (¬ ((((((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) + ((v_p1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_delta2.val : Int) + (-1 : Int))) + ((v_p2.val : Int) + (0 : Int))) = (((((v_c1.val : Int) + (0 : Int)) + ((v_s1.val : Int) + (0 : Int))) + ((v_c2.val : Int) + (0 : Int))) + ((v_s2.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_20177249bd161dc2

theorem q_8022b9a00b9a893a : ∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, ((((((v_na.val : Int) + (1 : Int)) < ((v_nb.val : Int) + (1 : Int))) ∧ (((v_s.val : Int) + (1 : Int)) > (0 : Int)))) ∧ (¬ (((((v_s.val : Int) + (1 : Int)) * ((v_na.val : Int) + (1 : Int))) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > ((((v_s.val : Int) + (1 : Int)) * ((v_nb.val : Int) + (1 : Int))) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_8022b9a00b9a893a

theorem q_c714763fceca2273 : ∃ v_cii : Fin 4, ∃ v_replacement : Fin 5, ∃ v_required_kind : Bool, (((((v_replacement.val : Int) + (0 : Int)) = ((v_cii.val : Int) + (1 : Int)))) ∧ (¬ (v_required_kind = true))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, false, by decide⟩
#print axioms q_c714763fceca2273

theorem q_3e66e8938dc83f21 : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int))))) ∧ (¬ (((v_s1.val : Int) + (1 : Int)) ≤ ((v_s0.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_3e66e8938dc83f21

theorem q_8fd1f622d8573233 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_8fd1f622d8573233

theorem q_2f7e00c820c2133f : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) ∧ (¬ ((((v_s1.val : Int) + (1 : Int)) * (((v_c0.val : Int) + (0 : Int)) + ((v_v0.val : Int) + (1 : Int)))) < (((v_s0.val : Int) + (1 : Int)) * (((v_c1.val : Int) + (0 : Int)) + ((v_v1.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2f7e00c820c2133f

theorem q_9840fc79fae2cb95 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_9840fc79fae2cb95

theorem q_1974de6900f71029 : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, ((((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int))))) ∧ (¬ ((((v_s1.val : Int) + (1 : Int)) * (((v_c0.val : Int) + (0 : Int)) + ((v_v0.val : Int) + (1 : Int)))) < (((v_s0.val : Int) + (1 : Int)) * (((v_c1.val : Int) + (0 : Int)) + ((v_v1.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_1974de6900f71029

theorem q_9b5c2437c6da8536 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, (((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_9b5c2437c6da8536

theorem q_7b21ebe32a9687f8 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_variable : Fin 2, (((((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) ∧ (¬ ((((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_7b21ebe32a9687f8

end BookLeanCertificates
