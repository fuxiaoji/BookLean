import Lean

namespace BookLean.AtlasCertificates

theorem capital_0_repair : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ ((((v_c1.val : Int) + (0 : Int)) ≥ (0 : Int)) ∧ (((v_c2.val : Int) + (0 : Int)) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_0_repair

theorem capital_1_core_0 : ¬ (∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))))) := by decide
#print axioms capital_1_core_0

theorem capital_1_core_0_minimal_0 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_1_core_0_minimal_0

theorem capital_1_core_0_minimal_1 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_1_core_0_minimal_1

theorem capital_1_core_0_minimal_2 : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_1_core_0_minimal_2

theorem capital_1_repair : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_1_repair

theorem capital_1_repair_lower_0_0 : ¬ (∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int))))) := by decide
#print axioms capital_1_repair_lower_0_0

theorem capital_2_repair : ∃ v_commodities : Bool, ∃ v_division : Bool, ∃ v_internal_only : Bool, (((v_commodities = true) → (v_division = true)) ∧ ((v_internal_only = true) ∧ (v_division = true) ∧ (¬ (v_commodities = true)))) := by
  exact ⟨false, true, true, by decide⟩
#print axioms capital_2_repair

theorem capital_3_core_0 : ¬ (∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int)))))) := by decide
#print axioms capital_3_core_0

theorem capital_3_core_0_minimal_0 : ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨2, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms capital_3_core_0_minimal_0

theorem capital_3_core_0_minimal_1 : ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms capital_3_core_0_minimal_1

theorem capital_3_repair : ∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms capital_3_repair

theorem capital_3_repair_lower_0_0 : ¬ (∃ v_c0 : Fin 4, ∃ v_c1 : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_v0 : Fin 2, ∃ v_v1 : Fin 2, (((((v_c1.val : Int) + (0 : Int)) > ((v_c0.val : Int) + (0 : Int))) ∧ (((v_v1.val : Int) + (1 : Int)) = ((v_v0.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) = (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int)))) ∧ ((((v_s1.val : Int) + (1 : Int)) * ((v_v0.val : Int) + (1 : Int))) > (((v_s0.val : Int) + (1 : Int)) * ((v_v1.val : Int) + (1 : Int)))))) := by decide
#print axioms capital_3_repair_lower_0_0

theorem capital_4_repair : ∃ v_cii : Fin 4, ∃ v_replacement : Fin 5, ∃ v_required_kind : Bool, ∃ v_si : Fin 4, ∃ v_vi : Fin 3, (((((v_vi.val : Int) + (1 : Int)) + ((v_si.val : Int) + (0 : Int))) = ((v_cii.val : Int) + (1 : Int))) ∧ (((v_replacement.val : Int) + (0 : Int)) = ((v_cii.val : Int) + (1 : Int))) ∧ ((((((v_vi.val : Int) + (1 : Int)) + ((v_si.val : Int) + (0 : Int))) = ((v_cii.val : Int) + (1 : Int))) ∧ (((v_replacement.val : Int) + (0 : Int)) = ((v_cii.val : Int) + (1 : Int)))) → (v_required_kind = true))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, true, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_4_repair

theorem capital_5_core_0 : ¬ (∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, (((((v_na.val : Int) + (1 : Int)) < ((v_nb.val : Int) + (1 : Int))) ∧ (((v_s.val : Int) + (1 : Int)) > (0 : Int))) ∧ (((v_na.val : Int) + (1 : Int)) = ((v_nb.val : Int) + (1 : Int))))) := by decide
#print axioms capital_5_core_0

theorem capital_5_core_0_minimal_0 : ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ((((v_na.val : Int) + (1 : Int)) = ((v_nb.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_5_core_0_minimal_0

theorem capital_5_core_0_minimal_1 : ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, (((((v_na.val : Int) + (1 : Int)) < ((v_nb.val : Int) + (1 : Int))) ∧ (((v_s.val : Int) + (1 : Int)) > (0 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_5_core_0_minimal_1

theorem capital_5_repair : ∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, (((((v_s.val : Int) + (1 : Int)) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > (((v_s.val : Int) + (1 : Int)) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int))))) ∧ (((v_na.val : Int) + (1 : Int)) = ((v_nb.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_5_repair

theorem capital_5_repair_lower_0_0 : ¬ (∃ v_ca : Fin 4, ∃ v_cb : Fin 4, ∃ v_na : Fin 3, ∃ v_nb : Fin 3, ∃ v_s : Fin 2, ∃ v_v : Fin 2, (((((v_na.val : Int) + (1 : Int)) < ((v_nb.val : Int) + (1 : Int))) ∧ (((v_s.val : Int) + (1 : Int)) > (0 : Int))) ∧ ((((v_s.val : Int) + (1 : Int)) * (((v_cb.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int)))) > (((v_s.val : Int) + (1 : Int)) * (((v_ca.val : Int) + (0 : Int)) + ((v_v.val : Int) + (1 : Int))))) ∧ (((v_na.val : Int) + (1 : Int)) = ((v_nb.val : Int) + (1 : Int))))) := by decide
#print axioms capital_5_repair_lower_0_0

theorem capital_6_repair : ∃ v_length0 : Fin 4, ∃ v_length1 : Fin 4, ∃ v_necessary0 : Fin 4, ∃ v_necessary1 : Fin 4, ∃ v_surplus0 : Fin 5, ∃ v_surplus1 : Fin 5, (((((v_length0.val : Int) + (2 : Int)) = (((v_necessary0.val : Int) + (1 : Int)) + ((v_surplus0.val : Int) + (0 : Int)))) ∧ (((v_length1.val : Int) + (2 : Int)) = (((v_necessary1.val : Int) + (1 : Int)) + ((v_surplus1.val : Int) + (0 : Int))))) ∧ (((v_necessary1.val : Int) + (1 : Int)) < ((v_necessary0.val : Int) + (1 : Int))) ∧ (((v_length0.val : Int) + (2 : Int)) = ((v_length1.val : Int) + (2 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms capital_6_repair

theorem mao_0_repair : ∃ v_aspect_left_of_a : Bool, ∃ v_aspect_left_of_b : Bool, ∃ v_kind_a_principal : Bool, ∃ v_kind_b_principal : Bool, ((¬ ((v_kind_a_principal = true) ↔ (v_kind_b_principal = true))) ∧ ((v_aspect_left_of_a = true) ∧ (¬ (v_aspect_left_of_b = true)))) := by
  exact ⟨true, false, true, false, by decide⟩
#print axioms mao_0_repair

theorem mao_1_repair : ∃ v_adverse_path : Bool, ∃ v_extra_condition : Bool, ∃ v_possibility_a : Bool, ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, (((v_possibility_a = true) ∧ (v_possibility_b = true)) ∧ ((v_extra_condition = true) → (v_predicted_a = true)) ∧ ((v_extra_condition = true) → (¬ (v_adverse_path = true)))) := by
  exact ⟨false, false, true, true, false, by decide⟩
#print axioms mao_1_repair

theorem mao_2_repair : ∃ v_coexist : Bool, ∃ v_necessary_conditions : Bool, ∃ v_transformation : Bool, (((v_coexist = true) ∧ (v_necessary_conditions = true)) ∧ ((v_transformation = true) ∧ (v_necessary_conditions = true))) := by
  exact ⟨true, true, true, by decide⟩
#print axioms mao_2_repair

theorem mao_3_repair : ∃ v_complete_scope : Bool, ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, ∃ v_system_bad : Bool, (((v_minor_bad = true) ∧ (¬ (v_other_bad = true))) ∧ ((v_observed_one = true) ∧ (¬ (v_complete_scope = true))) ∧ ((v_system_bad = true) ↔ ((v_minor_bad = true) ∧ (v_other_bad = true)))) := by
  exact ⟨false, true, true, false, false, by decide⟩
#print axioms mao_3_repair

theorem mao_4_repair : ∃ v_formative_practice : Bool, ∃ v_ordinary_context : Bool, ∃ v_practice_primary : Bool, ∃ v_theory_decisive : Bool, ((v_formative_practice = true) ∧ ((v_ordinary_context = true) → (v_practice_primary = true)) ∧ ((¬ (v_ordinary_context = true)) ∧ (v_theory_decisive = true))) := by
  exact ⟨true, false, false, true, by decide⟩
#print axioms mao_4_repair

theorem mao_5_repair : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, (((v_reason0 = true) → (v_sense0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true)) ∧ ((v_verified0 = true) ∧ (v_true0 = true))) := by
  exact ⟨true, true, true, true, true, true, by decide⟩
#print axioms mao_5_repair

theorem mao_6_repair : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_b0 : Bool, ∃ v_b1 : Bool, ∃ v_fundamental0 : Bool, ∃ v_fundamental1 : Bool, (((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true)))) ∧ ((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true))) ∧ ((v_a0 = true) ↔ (v_a1 = true))) ∧ ((v_fundamental0 = true) ∧ (v_fundamental1 = true))) := by
  exact ⟨true, true, false, false, true, true, by decide⟩
#print axioms mao_6_repair

theorem mao_7_repair : ∃ v_adequate : Bool, ∃ v_expected : Bool, ∃ v_independent : Bool, ∃ v_validated : Bool, (((v_validated = true) → (v_expected = true)) ∧ (v_adequate = true) ∧ ((v_independent = true) ∧ (((v_expected = true) ∧ (v_adequate = true) ∧ (v_independent = true)) → (v_validated = true)))) := by
  exact ⟨true, false, true, false, by decide⟩
#print axioms mao_7_repair

theorem hayek_0_repair : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_legal_delegation : Bool, ∃ v_market : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_legal_delegation = true) ∧ (v_discretion = true)) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true)))) := by
  exact ⟨true, true, false, true, true, true, true, true, false, true, false, false, by decide⟩
#print axioms hayek_0_repair

theorem hayek_1_repair : ∃ v_agree_ends : Bool, ∃ v_industry_agrees : Bool, ((v_agree_ends = true) ∧ (v_industry_agrees = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms hayek_1_repair

theorem hayek_2_repair : ∃ v_fixed : Fin 4, ∃ v_total : Fin 6, ((((v_total.val : Int) + (2 : Int)) > ((v_fixed.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms hayek_2_repair

theorem micro_0_repair : ∃ v_a : Fin 5, ∃ v_b : Fin 5, ∃ v_c : Fin 5, ∃ v_d : Fin 5, (((((v_a.val : Int) + (1 : Int)) < ((v_c.val : Int) + (1 : Int))) ∧ (((v_b.val : Int) + (1 : Int)) < ((v_d.val : Int) + (1 : Int))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, by decide⟩
#print axioms micro_0_repair

theorem micro_1_repair : ∃ v_ceiling : Fin 3, ∃ v_d0 : Fin 3, ∃ v_d1 : Fin 4, ∃ v_eq : Fin 4, ∃ v_s0 : Fin 3, ∃ v_s1 : Fin 4, ((((v_d0.val : Int) + (1 : Int)) = ((v_s0.val : Int) + (1 : Int))) ∧ ((((v_ceiling.val : Int) + (1 : Int)) < ((v_eq.val : Int) + (1 : Int))) → ((((v_d1.val : Int) + (1 : Int)) > ((v_d0.val : Int) + (1 : Int))) ∧ (((v_s1.val : Int) + (0 : Int)) ≤ ((v_s0.val : Int) + (1 : Int)))))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms micro_1_repair

theorem micro_2_repair : ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_q1 : Fin 3, ∃ v_q2 : Fin 3, ((((v_p2.val : Int) + (2 : Int)) > ((v_p1.val : Int) + (1 : Int))) ∧ (((v_q2.val : Int) + (1 : Int)) = ((v_q1.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms micro_2_repair

theorem micro_3_repair : ∃ v_c0 : Fin 5, ∃ v_c1 : Fin 9, ∃ v_variable_cost : Fin 5, ((((v_c1.val : Int) + (0 : Int)) ≥ ((v_c0.val : Int) + (0 : Int))) ∧ (((v_c1.val : Int) + (0 : Int)) = (((v_c0.val : Int) + (0 : Int)) + ((v_variable_cost.val : Int) + (0 : Int)))) ∧ (((v_c0.val : Int) + (0 : Int)) = (0 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms micro_3_repair

theorem micro_4_repair : ∃ v_chosen_a : Bool, ∃ v_u_a : Fin 4, ∃ v_u_a2 : Fin 4, ∃ v_u_b : Fin 4, ∃ v_u_b2 : Fin 4, ((((v_chosen_a = true) → (((v_u_a.val : Int) + (1 : Int)) ≥ ((v_u_b.val : Int) + (1 : Int)))) ∧ ((¬ (v_chosen_a = true)) → (((v_u_b.val : Int) + (1 : Int)) ≥ ((v_u_a.val : Int) + (1 : Int))))) ∧ ((((v_u_a.val : Int) + (1 : Int)) > ((v_u_a2.val : Int) + (1 : Int))) ∧ (((v_u_b.val : Int) + (1 : Int)) > ((v_u_b2.val : Int) + (1 : Int))))) := by
  exact ⟨false, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms micro_4_repair

theorem micro_5_repair : ∃ v_price_first : Fin 5, ∃ v_price_next : Fin 5, ((((v_price_next.val : Int) + (1 : Int)) < ((v_price_first.val : Int) + (1 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms micro_5_repair

theorem micro_6_repair : ∃ v_external_cost : Fin 6, ∃ v_mc : Fin 5, ∃ v_p : Fin 5, ((((v_p.val : Int) + (1 : Int)) = ((v_mc.val : Int) + (1 : Int))) ∧ (((v_external_cost.val : Int) + (0 : Int)) > (0 : Int))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms micro_6_repair

theorem capital_revision_0_repair : ∃ v_c1 : Fin 3, ∃ v_c2 : Fin 3, ∃ v_delta1 : Fin 3, ∃ v_delta2 : Fin 3, ∃ v_p1 : Fin 3, ∃ v_p2 : Fin 3, ∃ v_s1 : Fin 3, ∃ v_s2 : Fin 3, (((((v_p1.val : Int) + (0 : Int)) + ((v_p2.val : Int) + (0 : Int))) = (((v_s1.val : Int) + (0 : Int)) + ((v_s2.val : Int) + (0 : Int)))) ∧ (((((v_c1.val : Int) + (0 : Int)) + ((v_delta1.val : Int) + (-1 : Int))) ≥ (0 : Int)) ∧ ((((v_c2.val : Int) + (0 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) ≥ (0 : Int))) ∧ ((((v_delta1.val : Int) + (-1 : Int)) + ((v_delta2.val : Int) + (-1 : Int))) = (0 : Int))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_revision_0_repair

theorem capital_revision_1_repair : ∃ v_advanced : Fin 4, ∃ v_consumed : Fin 4, ∃ v_cost_reference : Fin 5, ∃ v_denominator_reference : Fin 5, ∃ v_variable : Fin 2, ((((v_cost_reference.val : Int) + (1 : Int)) = (((v_consumed.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_denominator_reference.val : Int) + (1 : Int)) = (((v_advanced.val : Int) + (0 : Int)) + ((v_variable.val : Int) + (1 : Int)))) ∧ (((v_advanced.val : Int) + (0 : Int)) > ((v_consumed.val : Int) + (0 : Int)))) := by
  exact ⟨⟨1, by decide⟩, ⟨0, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms capital_revision_1_repair

end BookLean.AtlasCertificates
