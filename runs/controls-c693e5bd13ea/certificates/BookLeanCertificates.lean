import Lean

namespace BookLeanCertificates

theorem q_daa973dc537317ce : ∃ v_open : Bool, ∃ v_specific : Bool, (¬ (((v_open = true) ∧ (v_specific = true)) ↔ (v_specific = true))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_daa973dc537317ce

theorem q_1a51ec6b9eeae769 : ¬ (∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int)))) := by decide
#print axioms q_1a51ec6b9eeae769

theorem q_1a51ec6b9eeae769_delete_0 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_b.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_1a51ec6b9eeae769_delete_0

theorem q_1a51ec6b9eeae769_delete_1 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_1a51ec6b9eeae769_delete_1

theorem q_1a51ec6b9eeae769_delete_2 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (2 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_1a51ec6b9eeae769_delete_2

theorem q_a68ad11780ade2c2 : ∃ v_e : Bool, ∃ v_p : Bool, ∃ v_q : Bool, (((((v_p = true) ∧ (¬ (v_e = true))) → (v_q = true)) ∧ (v_p = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms q_a68ad11780ade2c2

theorem q_2444888da24bb0c3 : ∃ v_t : Bool, (True ∧ (¬ (v_t = true))) := by
  exact ⟨false, by decide⟩
#print axioms q_2444888da24bb0c3

theorem q_e4aa5c7a954444c9 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_e4aa5c7a954444c9

theorem q_ae38cc86d32e3220 : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) → (v_q = true)) ∧ (v_p = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms q_ae38cc86d32e3220

theorem q_ae38cc86d32e3220_feasible : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ (v_p = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms q_ae38cc86d32e3220_feasible

theorem q_2fb96ce823c84ac6 : ∃ v_q : Bool, (True ∧ (¬ (v_q = true))) := by
  exact ⟨false, by decide⟩
#print axioms q_2fb96ce823c84ac6

theorem q_de0144f45badba94 : ∃ v_open : Bool, ∃ v_specific : Bool, (((v_open = true) ∧ (v_specific = true)) ∧ (v_specific = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms q_de0144f45badba94

theorem q_f4a917a084686e1d : ∃ v_e : Bool, ∃ v_t : Bool, ((((v_t = true) → (v_e = true)) ∧ (v_e = true)) ∧ (¬ (v_t = true))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_f4a917a084686e1d

theorem q_81f13bafbe481435 : ∃ v_q : Bool, (True ∧ (¬ (v_q = true))) := by
  exact ⟨false, by decide⟩
#print axioms q_81f13bafbe481435

theorem q_06cccc4fd458c2a2 : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ (v_p = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms q_06cccc4fd458c2a2

theorem q_73b9833378381998 : ∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) → (v_q = true))) ∧ (¬ (v_q = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms q_73b9833378381998

theorem q_a33543ceccd052f3 : ∃ v_a : Bool, ∃ v_b : Bool, (True ∧ (¬ ((v_a = true) ∧ (v_b = true)))) := by
  exact ⟨false, false, by decide⟩
#print axioms q_a33543ceccd052f3

theorem q_3dd9a3883bc89048 : ∃ v_e : Bool, ∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) ∧ (¬ (v_e = true))) → (v_q = true)) ∧ (v_p = true)) := by
  exact ⟨false, true, true, by decide⟩
#print axioms q_3dd9a3883bc89048

theorem q_d5326c1d35dab0a6 : ∃ v_a : Bool, ∃ v_b : Bool, ((((v_a = true) ∨ (v_b = true))) ∧ (¬ ((v_a = true) ∧ (v_b = true)))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_d5326c1d35dab0a6

theorem q_f85bb7274a173339 : ∃ v_q : Bool, (True ∧ (¬ (v_q = true))) := by
  exact ⟨false, by decide⟩
#print axioms q_f85bb7274a173339

theorem q_a3e2eeeea92e9039 : ∃ v_e : Bool, ∃ v_t : Bool, (((v_t = true) → (v_e = true)) ∧ (v_e = true)) := by
  exact ⟨true, false, by decide⟩
#print axioms q_a3e2eeeea92e9039

theorem q_1250ba209cb6efc9 : ∃ v_e : Bool, ∃ v_p : Bool, ∃ v_q : Bool, (((((v_p = true) ∧ (¬ (v_e = true))) → (v_q = true))) ∧ (¬ (v_q = true))) := by
  exact ⟨false, false, false, by decide⟩
#print axioms q_1250ba209cb6efc9

theorem q_324d3415da383e30 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_324d3415da383e30

theorem q_08f072104c24ca5b : ∃ v_p : Bool, ∃ v_q : Bool, ((((v_p = true) → (v_q = true))) ∧ (¬ (v_q = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms q_08f072104c24ca5b

theorem q_4c61ed7cb4d00cf3 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_4c61ed7cb4d00cf3

theorem q_0b5bb7546d2fd136 : ∃ v_e : Bool, ∃ v_t : Bool, (((v_e = true)) ∧ (¬ (v_t = true))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_0b5bb7546d2fd136

theorem q_8380d06cd2c5f6f1 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (2 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_8380d06cd2c5f6f1

theorem q_949f6b77a34e174d : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_949f6b77a34e174d

theorem q_c14186cd65162af0 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_a.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ (((v_b.val : Int) + (0 : Int)) ≥ (1 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_c14186cd65162af0

theorem q_cc673d3176590310 : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_cc673d3176590310

theorem q_b5a3e7f663b851fc : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_b.val : Int) + (0 : Int)) ≥ (2 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_b5a3e7f663b851fc

theorem q_7f50dd241145e2a7 : ∃ v_e : Bool, ∃ v_t : Bool, ((((v_t = true) → (v_e = true))) ∧ (¬ (v_t = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms q_7f50dd241145e2a7

theorem q_ed7b2de0901ebd34 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ((((v_b.val : Int) + (0 : Int)) ≥ (1 : Int)) ∧ ((((v_a.val : Int) + (0 : Int)) + ((v_b.val : Int) + (0 : Int))) ≤ (3 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_ed7b2de0901ebd34

end BookLeanCertificates
