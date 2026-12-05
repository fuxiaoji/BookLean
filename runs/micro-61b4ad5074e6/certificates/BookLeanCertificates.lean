import Lean

namespace BookLeanCertificates

theorem q_166a3c1acb168ee5 : ∃ v_chosen_a : Bool, ∃ v_u_a : Fin 4, ∃ v_u_a2 : Fin 4, ∃ v_u_b : Fin 4, ∃ v_u_b2 : Fin 4, ((((v_chosen_a = true) → (((v_u_a.val : Int) + (1 : Int)) ≥ ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b.val : Int) + (1 : Int)) ≥ ((v_u_a.val : Int) + (1 : Int))))) ∧ ((((v_u_a.val : Int) + (1 : Int)) > ((v_u_a2.val : Int) + (1 : Int))) ∧ (((v_u_b.val : Int) + (1 : Int)) > ((v_u_b2.val : Int) + (1 : Int))))) := by
  exact ⟨false, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_166a3c1acb168ee5

theorem q_a6869906b88ed0bc : ∃ v_chosen_a : Bool, ∃ v_u_a : Fin 4, ∃ v_u_a2 : Fin 4, ∃ v_u_b : Fin 4, ∃ v_u_b2 : Fin 4, (((((v_chosen_a = true) → (((v_u_a.val : Int) + (1 : Int)) ≥ ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b.val : Int) + (1 : Int)) ≥ ((v_u_a.val : Int) + (1 : Int))))) ∧ ((((v_u_a.val : Int) + (1 : Int)) > ((v_u_a2.val : Int) + (1 : Int))) ∧ (((v_u_b.val : Int) + (1 : Int)) > ((v_u_b2.val : Int) + (1 : Int))))) ∧ (¬ (((v_chosen_a = true) → (((v_u_a2.val : Int) + (1 : Int)) = ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b2.val : Int) + (1 : Int)) = ((v_u_a.val : Int) + (1 : Int))))))) := by
  exact ⟨false, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_a6869906b88ed0bc

theorem q_ae384af9c01547e0 : ∃ v_c0 : Fin 5, ∃ v_c1 : Fin 9, (True ∧ (¬ ((((v_c1.val : Int) + (0 : Int)) - ((v_c0.val : Int) + (0 : Int))) = ((v_c1.val : Int) + (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_ae384af9c01547e0

theorem q_332d22d039957152 : ∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, (((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int))) ∧ (((v_external_cost.val : Int) + (0 : Int)) > (0 : Int))) ∧ (¬ (((v_p.val : Int) + (1 : Int)) = (((v_mc.val : Int) + (1 : Int)) + ((v_external_cost.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_332d22d039957152

theorem q_ffaad22ece2b33df : ∃ v_c0 : Fin 5, ∃ v_c1 : Fin 9, ∃ v_variable_cost : Fin 5, ((((v_c1.val : Int) + (0 : Int)) ≥ ((v_c0.val : Int) + (0 : Int))) ∧ (((v_c1.val : Int) + (0 : Int)) = (((v_c0.val : Int) + (0 : Int)) + ((v_variable_cost.val : Int) + (0 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_ffaad22ece2b33df

theorem q_7c68cdf11df156e5 : ∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, (((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int)))) ∧ (¬ (((v_p.val : Int) + (1 : Int)) = (((v_mc.val : Int) + (1 : Int)) + ((v_external_cost.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_7c68cdf11df156e5

theorem q_3ba0dd765219b1f7 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ∃ v_c : Fin 5, ∃ v_d : Fin 5, (True ∧ (¬ (((((v_a.val : Int) + (1 : Int)) * ((v_d.val : Int) + (1 : Int))) < (((v_c.val : Int) + (1 : Int)) * ((v_b.val : Int) + (1 : Int)))) ∧ ((((v_b.val : Int) + (1 : Int)) * ((v_c.val : Int) + (1 : Int))) < (((v_d.val : Int) + (1 : Int)) * ((v_a.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_3ba0dd765219b1f7

theorem q_68170093f02d3ac1 : ¬ (∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, (((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int))) ∧ (((v_external_cost.val : Int) + (0 : Int)) > (0 : Int))) ∧ (¬ ((((v_external_cost.val : Int) + (0 : Int)) = (0 : Int)) → (((v_p.val : Int) + (1 : Int)) = (((v_mc.val : Int) + (1 : Int)) + ((v_external_cost.val : Int) + (0 : Int)))))))) := by decide
#print axioms q_68170093f02d3ac1

theorem q_68170093f02d3ac1_feasible : ∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, ((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int))) ∧ (((v_external_cost.val : Int) + (0 : Int)) > (0 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_68170093f02d3ac1_feasible

theorem q_59240d1d45d5ef90 : ∃ v_ceiling : Fin 3, ∃ v_d0 : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 4, ((((v_d0.val : Int) + (1 : Int)) = ((v_s0.val : Int) + (1 : Int))) ∧ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → ((((v_d1.val : Int) + (1 : Int)) > ((v_d0.val : Int) + (1 : Int))) ∧ (((v_s1.val : Int) + (0 : Int)) ≤ ((v_s0.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_59240d1d45d5ef90

theorem q_23c990ddd24c48a3 : ∃ v_c0 : Fin 5, ∃ v_c1 : Fin 9, ∃ v_variable_cost : Fin 5, (((((v_c1.val : Int) + (0 : Int)) ≥ ((v_c0.val : Int) + (0 : Int))) ∧ (((v_c1.val : Int) + (0 : Int)) = (((v_c0.val : Int) + (0 : Int)) + ((v_variable_cost.val : Int) + (0 : Int))))) ∧ (¬ ((((v_c1.val : Int) + (0 : Int)) - ((v_c0.val : Int) + (0 : Int))) = ((v_c1.val : Int) + (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_23c990ddd24c48a3

theorem q_69f126bdf320b994 : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (True ∧ (¬ (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_69f126bdf320b994

theorem q_919048c70d598f7f : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, ((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int))) ∧ (((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_919048c70d598f7f

theorem q_78ef554597d6875b : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int))) ∧ (((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) ∧ (¬ (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_78ef554597d6875b

theorem q_e689a205f79ffd57 : ∃ v_chosen_a : Bool, ∃ v_u_a : Fin 4, ∃ v_u_a2 : Fin 4, ∃ v_u_b : Fin 4, ∃ v_u_b2 : Fin 4, (True ∧ (¬ (((v_chosen_a = true) → (((v_u_a2.val : Int) + (1 : Int)) = ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b2.val : Int) + (1 : Int)) = ((v_u_a.val : Int) + (1 : Int))))))) := by
  exact ⟨false, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_e689a205f79ffd57

theorem q_7ad4fb9578d78e49 : ¬ (∃ v_ceiling : Fin 3, ∃ v_d0 : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 4, (((((v_d0.val : Int) + (1 : Int)) = ((v_s0.val : Int) + (1 : Int))) ∧ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → ((((v_d1.val : Int) + (1 : Int)) > ((v_d0.val : Int) + (1 : Int))) ∧ (((v_s1.val : Int) + (0 : Int)) ≤ ((v_s0.val : Int) + (1 : Int)))))) ∧ (¬ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → (((v_d1.val : Int) + (1 : Int)) > ((v_s1.val : Int) + (0 : Int))))))) := by decide
#print axioms q_7ad4fb9578d78e49

theorem q_7ad4fb9578d78e49_feasible : ∃ v_ceiling : Fin 3, ∃ v_d0 : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 4, ((((v_d0.val : Int) + (1 : Int)) = ((v_s0.val : Int) + (1 : Int))) ∧ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → ((((v_d1.val : Int) + (1 : Int)) > ((v_d0.val : Int) + (1 : Int))) ∧ (((v_s1.val : Int) + (0 : Int)) ≤ ((v_s0.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_7ad4fb9578d78e49_feasible

theorem q_65f4579ab2f0fde1 : ∃ v_ceiling : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s1 : Fin 4, (True ∧ (¬ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → (((v_d1.val : Int) + (1 : Int)) > ((v_s1.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_65f4579ab2f0fde1

theorem q_f7dc9b5e5456ee90 : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ∃ v_c : Fin 5, ∃ v_d : Fin 5, ((((((v_a.val : Int) + (1 : Int)) < ((v_c.val : Int) + (1 : Int))) ∧ (((v_b.val : Int) + (1 : Int)) < ((v_d.val : Int) + (1 : Int))))) ∧ (¬ (((((v_a.val : Int) + (1 : Int)) * ((v_d.val : Int) + (1 : Int))) < (((v_c.val : Int) + (1 : Int)) * ((v_b.val : Int) + (1 : Int)))) ∧ ((((v_b.val : Int) + (1 : Int)) * ((v_c.val : Int) + (1 : Int))) < (((v_d.val : Int) + (1 : Int)) * ((v_a.val : Int) + (1 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_f7dc9b5e5456ee90

theorem q_7ef7e59f3ca4cafa : ∃ v_price_first : Fin 5, ∃ v_price_next : Fin 5, ∃ v_quantity : Fin 4, (True ∧ (¬ (((((v_price_next.val : Int) + (1 : Int)) * (((v_quantity.val : Int) + (1 : Int)) + (1 : Int))) - (((v_price_first.val : Int) + (1 : Int)) * ((v_quantity.val : Int) + (1 : Int)))) < ((v_price_next.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_7ef7e59f3ca4cafa

theorem q_cd9455b30ae135ad : ¬ (∃ v_price_first : Fin 5, ∃ v_price_next : Fin 5, ∃ v_quantity : Fin 4, (((((v_price_next.val : Int) + (1 : Int)) < ((v_price_first.val : Int) + (1 : Int)))) ∧ (¬ (((((v_price_next.val : Int) + (1 : Int)) * (((v_quantity.val : Int) + (1 : Int)) + (1 : Int))) - (((v_price_first.val : Int) + (1 : Int)) * ((v_quantity.val : Int) + (1 : Int)))) < ((v_price_next.val : Int) + (1 : Int)))))) := by decide
#print axioms q_cd9455b30ae135ad

theorem q_cd9455b30ae135ad_feasible : ∃ v_price_first : Fin 5, ∃ v_price_next : Fin 5, ((((v_price_next.val : Int) + (1 : Int)) < ((v_price_first.val : Int) + (1 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_cd9455b30ae135ad_feasible

theorem q_a88cce37139bc2ad : ∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, (True ∧ (¬ (((v_p.val : Int) + (1 : Int)) = (((v_mc.val : Int) + (1 : Int)) + ((v_external_cost.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_a88cce37139bc2ad

theorem q_da551004f2ea44cb : ∃ v_chosen_a : Bool, ∃ v_u_a : Fin 4, ∃ v_u_a2 : Fin 4, ∃ v_u_b : Fin 4, ∃ v_u_b2 : Fin 4, (((((v_chosen_a = true) → (((v_u_a.val : Int) + (1 : Int)) ≥ ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b.val : Int) + (1 : Int)) ≥ ((v_u_a.val : Int) + (1 : Int)))))) ∧ (¬ (((v_chosen_a = true) → (((v_u_a2.val : Int) + (1 : Int)) = ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b2.val : Int) + (1 : Int)) = ((v_u_a.val : Int) + (1 : Int))))))) := by
  exact ⟨false, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_da551004f2ea44cb

theorem q_c1c80e08679f92c4 : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (True ∧ (¬ ((((v_q2.val : Int) + (1 : Int)) < ((v_q1.val : Int) + (1 : Int))) → (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_c1c80e08679f92c4

theorem q_fe2213e049162391 : ¬ (∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, (((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int)))) ∧ (¬ ((((v_external_cost.val : Int) + (0 : Int)) = (0 : Int)) → (((v_p.val : Int) + (1 : Int)) = (((v_mc.val : Int) + (1 : Int)) + ((v_external_cost.val : Int) + (0 : Int)))))))) := by decide
#print axioms q_fe2213e049162391

theorem q_fe2213e049162391_feasible : ∃ v_mc : Fin 5, ∃ v_p : Fin 5, ((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_fe2213e049162391_feasible

theorem q_263684bdae8921f0 : ∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, (True ∧ (¬ ((((v_external_cost.val : Int) + (0 : Int)) = (0 : Int)) → (((v_p.val : Int) + (1 : Int)) = (((v_mc.val : Int) + (1 : Int)) + ((v_external_cost.val : Int) + (0 : Int))))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_263684bdae8921f0

theorem q_5263bc70968539f0 : ∃ v_c0 : Fin 5, ∃ v_c1 : Fin 9, ∃ v_variable_cost : Fin 5, (((((v_c1.val : Int) + (0 : Int)) = (((v_c0.val : Int) + (0 : Int)) + ((v_variable_cost.val : Int) + (0 : Int))))) ∧ (¬ ((((v_c1.val : Int) + (0 : Int)) - ((v_c0.val : Int) + (0 : Int))) = ((v_c1.val : Int) + (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_5263bc70968539f0

theorem q_7feb6caea512bd4a : ¬ (∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int))) ∧ (((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) ∧ (¬ ((((v_q2.val : Int) + (1 : Int)) < ((v_q1.val : Int) + (1 : Int))) → (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))))) := by decide
#print axioms q_7feb6caea512bd4a

theorem q_7feb6caea512bd4a_feasible : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, ((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int))) ∧ (((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_7feb6caea512bd4a_feasible

theorem q_3e8380a66de021c1 : ∃ v_ceiling : Fin 3, ∃ v_d0 : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 4, ((((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → ((((v_d1.val : Int) + (1 : Int)) > ((v_d0.val : Int) + (1 : Int))) ∧ (((v_s1.val : Int) + (0 : Int)) ≤ ((v_s0.val : Int) + (1 : Int)))))) ∧ (¬ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → (((v_d1.val : Int) + (1 : Int)) > ((v_s1.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, by decide⟩
#print axioms q_3e8380a66de021c1

theorem q_2740bf21116a6972 : ∃ v_chosen_a : Bool, ∃ v_u_a : Fin 4, ∃ v_u_a2 : Fin 4, ∃ v_u_b : Fin 4, ∃ v_u_b2 : Fin 4, ((((((v_u_a.val : Int) + (1 : Int)) > ((v_u_a2.val : Int) + (1 : Int))) ∧ (((v_u_b.val : Int) + (1 : Int)) > ((v_u_b2.val : Int) + (1 : Int))))) ∧ (¬ (((v_chosen_a = true) → (((v_u_a2.val : Int) + (1 : Int)) = ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b2.val : Int) + (1 : Int)) = ((v_u_a.val : Int) + (1 : Int))))))) := by
  exact ⟨false, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_2740bf21116a6972

theorem q_730e5595debf0d87 : ∃ v_c0 : Fin 5, ∃ v_c1 : Fin 9, (((((v_c1.val : Int) + (0 : Int)) ≥ ((v_c0.val : Int) + (0 : Int)))) ∧ (¬ ((((v_c1.val : Int) + (0 : Int)) - ((v_c0.val : Int) + (0 : Int))) = ((v_c1.val : Int) + (0 : Int))))) := by
  exact ⟨⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_730e5595debf0d87

theorem q_a794585e4dfa3e08 : ¬ (∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (((((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) ∧ (¬ ((((v_q2.val : Int) + (1 : Int)) < ((v_q1.val : Int) + (1 : Int))) → (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))))) := by decide
#print axioms q_a794585e4dfa3e08

theorem q_a794585e4dfa3e08_feasible : ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, ((((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_a794585e4dfa3e08_feasible

theorem q_9b6edd713f7072e6 : ∃ v_ceiling : Fin 3, ∃ v_d0 : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 4, (((((v_d0.val : Int) + (1 : Int)) = ((v_s0.val : Int) + (1 : Int)))) ∧ (¬ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → (((v_d1.val : Int) + (1 : Int)) > ((v_s1.val : Int) + (0 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms q_9b6edd713f7072e6

theorem q_ba6065536b2746d1 : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (((((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) ∧ (¬ (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_ba6065536b2746d1

theorem q_194fefca3f6dbfa1 : ¬ (∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int)))) ∧ (¬ ((((v_q2.val : Int) + (1 : Int)) < ((v_q1.val : Int) + (1 : Int))) → (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))))) := by decide
#print axioms q_194fefca3f6dbfa1

theorem q_194fefca3f6dbfa1_feasible : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_194fefca3f6dbfa1_feasible

theorem q_50e5c3baca62aeae : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, (((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int)))) ∧ (¬ (((((v_q2.val : Int) + (1 : Int)) - ((v_q1.val : Int) + (1 : Int))) * (((v_p2.val : Int) + (2 : Int)) - ((v_p1.val : Int) + (1 : Int)))) < (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_50e5c3baca62aeae

end BookLeanCertificates
