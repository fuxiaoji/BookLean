import Lean

namespace BookLeanCertificates

theorem q_41b16b033278bbc0 : ∃ v_d : Fin 5, ∃ v_fx : Fin 5, ∃ v_fy : Fin 5, ((((v_d.val : Int) + (-2 : Int)) ≥ (0 : Int)) ∧ (((v_fy.val : Int) + (-2 : Int)) ≥ (((v_fx.val : Int) + (-2 : Int)) + ((v_d.val : Int) + (-2 : Int))))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_41b16b033278bbc0

theorem q_5f28a740319d9c0b : ¬ (∃ v_d : Fin 5, ∃ v_fx : Fin 5, ∃ v_fy : Fin 5, (((((v_d.val : Int) + (-2 : Int)) ≥ (0 : Int)) ∧ (((v_fy.val : Int) + (-2 : Int)) ≥ (((v_fx.val : Int) + (-2 : Int)) + ((v_d.val : Int) + (-2 : Int))))) ∧ (¬ (((v_fy.val : Int) + (-2 : Int)) ≥ ((v_fx.val : Int) + (-2 : Int)))))) := by decide
#print axioms q_5f28a740319d9c0b

theorem q_5f28a740319d9c0b_feasible : ∃ v_d : Fin 5, ∃ v_fx : Fin 5, ∃ v_fy : Fin 5, ((((v_d.val : Int) + (-2 : Int)) ≥ (0 : Int)) ∧ (((v_fy.val : Int) + (-2 : Int)) ≥ (((v_fx.val : Int) + (-2 : Int)) + ((v_d.val : Int) + (-2 : Int))))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_5f28a740319d9c0b_feasible

theorem q_2da6847efee1845b : ¬ (∃ v_y : Fin 3, (True ∧ (¬ (((((v_y.val : Int) + (0 : Int)) + (1 : Int)) * (((v_y.val : Int) + (0 : Int)) + (1 : Int))) ≥ (1 : Int))))) := by decide
#print axioms q_2da6847efee1845b

theorem q_2da6847efee1845b_feasible : True := by decide
#print axioms q_2da6847efee1845b_feasible

theorem q_4e8d9eaa47b751ff : ∃ v_grad : Fin 3, ∃ v_y : Fin 3, (((((v_grad.val : Int) + (0 : Int)) * ((v_y.val : Int) + (0 : Int))) ≥ (0 : Int)) ∧ (((v_grad.val : Int) + (0 : Int)) = (2 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_4e8d9eaa47b751ff

theorem q_3671076ad997fade : ∃ v_grad : Fin 3, ∃ v_y : Fin 3, (((((v_grad.val : Int) + (0 : Int)) = (2 : Int))) ∧ (¬ ((((((v_y.val : Int) + (0 : Int)) + (1 : Int)) * (((v_y.val : Int) + (0 : Int)) + (1 : Int))) ≥ (1 : Int)) → (((v_grad.val : Int) + (0 : Int)) = (0 : Int))))) := by
  exact ⟨⟨2, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_3671076ad997fade

theorem q_40f8d87a9786f82d : ∃ v_fx : Fin 5, ∃ v_fy : Fin 5, (True ∧ (¬ (((v_fy.val : Int) + (-2 : Int)) ≥ ((v_fx.val : Int) + (-2 : Int))))) := by
  exact ⟨⟨2, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_40f8d87a9786f82d

theorem q_e7db99018260e206 : ∃ v_p : Fin 5, ∃ v_q : Fin 5, ((((v_p.val : Int) + (-2 : Int)) ≥ (0 : Int)) ∧ (((v_q.val : Int) + (-2 : Int)) = (0 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_e7db99018260e206

theorem q_b0a50efc4152925c : ∃ v_p : Fin 5, ∃ v_q : Fin 5, (((((v_q.val : Int) + (-2 : Int)) = (0 : Int))) ∧ (¬ ((((v_q.val : Int) + (-2 : Int)) = (0 : Int)) → ((((v_p.val : Int) + (-2 : Int)) + ((2 : Int) * ((v_q.val : Int) + (-2 : Int)))) ≥ (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_b0a50efc4152925c

theorem q_9add6012a16594ac : ∃ v_p : Fin 5, ∃ v_q : Fin 5, (True ∧ (¬ ((((v_q.val : Int) + (-2 : Int)) = (0 : Int)) → ((((v_p.val : Int) + (-2 : Int)) + ((2 : Int) * ((v_q.val : Int) + (-2 : Int)))) ≥ (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_9add6012a16594ac

theorem q_0cade28c844f97f0 : ∃ v_d : Fin 5, ∃ v_fx : Fin 5, ∃ v_fy : Fin 5, (((((v_fy.val : Int) + (-2 : Int)) ≥ (((v_fx.val : Int) + (-2 : Int)) + ((v_d.val : Int) + (-2 : Int))))) ∧ (¬ (((v_fy.val : Int) + (-2 : Int)) ≥ ((v_fx.val : Int) + (-2 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨2, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_0cade28c844f97f0

theorem q_814103fd95954357 : ∃ v_grad : Fin 3, ∃ v_y : Fin 3, (True ∧ (¬ ((((((v_y.val : Int) + (0 : Int)) + (1 : Int)) * (((v_y.val : Int) + (0 : Int)) + (1 : Int))) ≥ (1 : Int)) → (((v_grad.val : Int) + (0 : Int)) = (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_814103fd95954357

theorem q_97558348b5e6f320 : ∃ v_grad : Fin 3, ∃ v_y : Fin 3, ((((((v_grad.val : Int) + (0 : Int)) * ((v_y.val : Int) + (0 : Int))) ≥ (0 : Int))) ∧ (¬ ((((((v_y.val : Int) + (0 : Int)) + (1 : Int)) * (((v_y.val : Int) + (0 : Int)) + (1 : Int))) ≥ (1 : Int)) → (((v_grad.val : Int) + (0 : Int)) = (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_97558348b5e6f320

theorem q_cbb790cbc15aee4a : ¬ (∃ v_p : Fin 5, ∃ v_q : Fin 5, (((((v_p.val : Int) + (-2 : Int)) ≥ (0 : Int))) ∧ (¬ ((((v_q.val : Int) + (-2 : Int)) = (0 : Int)) → ((((v_p.val : Int) + (-2 : Int)) + ((2 : Int) * ((v_q.val : Int) + (-2 : Int)))) ≥ (0 : Int)))))) := by decide
#print axioms q_cbb790cbc15aee4a

theorem q_cbb790cbc15aee4a_feasible : ∃ v_p : Fin 5, ∃ v_q : Fin 5, ((((v_p.val : Int) + (-2 : Int)) ≥ (0 : Int)) ∧ (((v_q.val : Int) + (-2 : Int)) = (0 : Int))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_cbb790cbc15aee4a_feasible

theorem q_9ca9764bcd5c47a4 : ∃ v_d : Fin 5, ∃ v_fx : Fin 5, ∃ v_fy : Fin 5, (((((v_d.val : Int) + (-2 : Int)) ≥ (0 : Int))) ∧ (¬ (((v_fy.val : Int) + (-2 : Int)) ≥ ((v_fx.val : Int) + (-2 : Int))))) := by
  exact ⟨⟨2, by decide⟩, ⟨2, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_9ca9764bcd5c47a4

theorem q_826e357a4c61c4dc : ¬ (∃ v_grad : Fin 3, ∃ v_y : Fin 3, (((((v_grad.val : Int) + (0 : Int)) = (2 : Int))) ∧ (¬ (((((v_y.val : Int) + (0 : Int)) + (1 : Int)) * (((v_y.val : Int) + (0 : Int)) + (1 : Int))) ≥ (1 : Int))))) := by decide
#print axioms q_826e357a4c61c4dc

theorem q_826e357a4c61c4dc_feasible : ∃ v_grad : Fin 3, ((((v_grad.val : Int) + (0 : Int)) = (2 : Int))) := by
  exact ⟨⟨2, by decide⟩, by decide⟩
#print axioms q_826e357a4c61c4dc_feasible

theorem q_ec0ecfe29807411a : ¬ (∃ v_grad : Fin 3, ∃ v_y : Fin 3, ((((((v_grad.val : Int) + (0 : Int)) * ((v_y.val : Int) + (0 : Int))) ≥ (0 : Int))) ∧ (¬ (((((v_y.val : Int) + (0 : Int)) + (1 : Int)) * (((v_y.val : Int) + (0 : Int)) + (1 : Int))) ≥ (1 : Int))))) := by decide
#print axioms q_ec0ecfe29807411a

theorem q_ec0ecfe29807411a_feasible : ∃ v_grad : Fin 3, ∃ v_y : Fin 3, (((((v_grad.val : Int) + (0 : Int)) * ((v_y.val : Int) + (0 : Int))) ≥ (0 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_ec0ecfe29807411a_feasible

end BookLeanCertificates
