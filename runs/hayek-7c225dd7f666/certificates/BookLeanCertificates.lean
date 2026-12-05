import Lean

namespace BookLeanCertificates

theorem q_65f0da1d43a4d49c : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, by decide⟩
#print axioms q_65f0da1d43a4d49c

theorem q_0d8fbf71c714e691 : ¬ (∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_0d8fbf71c714e691

theorem q_0d8fbf71c714e691_feasible : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (v_central = true)) := by
  exact ⟨true, false, false, false, true, by decide⟩
#print axioms q_0d8fbf71c714e691_feasible

theorem q_b09ef156b93f3e69 : ¬ (∃ v_fixed : Fin 4, ∃ v_shock : Fin 3, ∃ v_total : Fin 6, (True ∧ (¬ ((((v_shock.val : Int) + (1 : Int)) * ((v_total.val : Int) + (2 : Int))) > (((v_shock.val : Int) + (1 : Int)) * (((v_total.val : Int) + (2 : Int)) - ((v_fixed.val : Int) + (1 : Int)))))))) := by decide
#print axioms q_b09ef156b93f3e69

theorem q_b09ef156b93f3e69_feasible : True := by decide
#print axioms q_b09ef156b93f3e69_feasible

theorem q_072a921b5008fd80 : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true))) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨true, true, false, false, true, false, true, true, false, false, by decide⟩
#print axioms q_072a921b5008fd80

theorem q_102b16c9780522d7 : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, by decide⟩
#print axioms q_102b16c9780522d7

theorem q_1b1dba5696d27fd4 : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨false, false, true, false, false, false, by decide⟩
#print axioms q_1b1dba5696d27fd4

theorem q_bf2923d5c85e9950 : ∃ v_industry_agrees : Bool, ∃ v_outsiders_agree : Bool, (True ∧ (¬ ((v_industry_agrees = true) → (v_outsiders_agree = true)))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_bf2923d5c85e9950

theorem q_3251bd3e5bfeb112 : ∃ v_agree_ends : Bool, ∃ v_industry_agrees : Bool, ∃ v_outsiders_agree : Bool, (((v_agree_ends = true)) ∧ (¬ ((v_industry_agrees = true) → (v_outsiders_agree = true)))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms q_3251bd3e5bfeb112

theorem q_35c062850ce15d2b : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true)))) := by
  exact ⟨false, false, false, false, false, false, false, false, by decide⟩
#print axioms q_35c062850ce15d2b

theorem q_00ec90c57e8a0b9e : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true))))) := by
  exact ⟨true, true, false, false, true, by decide⟩
#print axioms q_00ec90c57e8a0b9e

theorem q_e96259fb75dffc16 : ∃ v_central : Bool, ∃ v_rule_of_law : Bool, (True ∧ (¬ ((v_central = true) → (¬ (v_rule_of_law = true))))) := by
  exact ⟨true, true, by decide⟩
#print axioms q_e96259fb75dffc16

theorem q_815c1fec6471d059 : ¬ (∃ v_fixed : Fin 4, ∃ v_shock : Fin 3, ∃ v_total : Fin 6, (((((v_total.val : Int) + (2 : Int)) > ((v_fixed.val : Int) + (1 : Int)))) ∧ (¬ ((((v_shock.val : Int) + (1 : Int)) * ((v_total.val : Int) + (2 : Int))) > (((v_shock.val : Int) + (1 : Int)) * (((v_total.val : Int) + (2 : Int)) - ((v_fixed.val : Int) + (1 : Int)))))))) := by decide
#print axioms q_815c1fec6471d059

theorem q_815c1fec6471d059_feasible : ∃ v_fixed : Fin 4, ∃ v_total : Fin 6, ((((v_total.val : Int) + (2 : Int)) > ((v_fixed.val : Int) + (1 : Int)))) := by
  exact ⟨⟨0, by decide⟩, ⟨0, by decide⟩, by decide⟩
#print axioms q_815c1fec6471d059_feasible

theorem q_59c1aa6db30958d6 : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, by decide⟩
#print axioms q_59c1aa6db30958d6

theorem q_01d6098a8a7f8ee7 : ¬ (∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_01d6098a8a7f8ee7

theorem q_01d6098a8a7f8ee7_feasible : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (v_central = true)) := by
  exact ⟨true, true, false, false, true, by decide⟩
#print axioms q_01d6098a8a7f8ee7_feasible

theorem q_c9c9a03f057f0288 : ∃ v_agree_details : Bool, ∃ v_agree_ends : Bool, (True ∧ (¬ ((v_agree_ends = true) → (v_agree_details = true)))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_c9c9a03f057f0288

theorem q_13b400123421c1bb : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true))) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨true, true, false, true, false, true, true, true, false, by decide⟩
#print axioms q_13b400123421c1bb

theorem q_6565a34636b9c3d0 : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, by decide⟩
#print axioms q_6565a34636b9c3d0

theorem q_1953ff4d393c8694 : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨false, false, false, true, false, false, false, false, by decide⟩
#print axioms q_1953ff4d393c8694

theorem q_6e952155611cbd3f : ∃ v_legal_delegation : Bool, ∃ v_rule_of_law : Bool, (True ∧ (¬ ((v_legal_delegation = true) → (v_rule_of_law = true)))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_6e952155611cbd3f

theorem q_f337570c35734fb5 : ∃ v_agree_details : Bool, ∃ v_agree_ends : Bool, ∃ v_industry_agrees : Bool, (((v_industry_agrees = true)) ∧ (¬ ((v_agree_ends = true) → (v_agree_details = true)))) := by
  exact ⟨false, true, true, by decide⟩
#print axioms q_f337570c35734fb5

theorem q_68a06d8d8fccc996 : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_market = true) → (v_reachable_supplier = true))) := by
  exact ⟨false, false, false, false, false, false, false, false, by decide⟩
#print axioms q_68a06d8d8fccc996

theorem q_20a5d2eaeedbb703 : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, ((((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨false, false, false, true, false, false, false, false, by decide⟩
#print axioms q_20a5d2eaeedbb703

theorem q_9e27aaef95c422e3 : ∃ v_central : Bool, ∃ v_exit_option : Bool, (True ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true))))) := by
  exact ⟨true, true, by decide⟩
#print axioms q_9e27aaef95c422e3

theorem q_201b9c08bd031e30 : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true))) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨true, true, false, true, false, true, true, false, false, by decide⟩
#print axioms q_201b9c08bd031e30

theorem q_6a10810788cdd229 : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, false, false, by decide⟩
#print axioms q_6a10810788cdd229

theorem q_25b21498f9a96167 : ¬ (∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_25b21498f9a96167

theorem q_25b21498f9a96167_feasible : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ (v_central = true)) := by
  exact ⟨true, false, false, false, true, by decide⟩
#print axioms q_25b21498f9a96167_feasible

theorem q_bec4ee1b900cbc80 : ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, (True ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_bec4ee1b900cbc80

theorem q_1397e713e0b40e5e : ∃ v_industry_agrees : Bool, ∃ v_outsiders_agree : Bool, (((v_industry_agrees = true)) ∧ (¬ ((v_industry_agrees = true) → (v_outsiders_agree = true)))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_1397e713e0b40e5e

theorem q_6af9266b71e47c91 : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, (((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true)))) := by
  exact ⟨false, false, false, false, false, false, by decide⟩
#print axioms q_6af9266b71e47c91

theorem q_344adc68e87a5e3c : ¬ (∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_344adc68e87a5e3c

theorem q_344adc68e87a5e3c_feasible : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (v_central = true)) := by
  exact ⟨true, false, false, true, by decide⟩
#print axioms q_344adc68e87a5e3c_feasible

theorem q_404b6d675e4e674c : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨true, true, false, false, true, true, false, false, by decide⟩
#print axioms q_404b6d675e4e674c

theorem q_6b3c21396a8a9aba : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true))) := by
  exact ⟨false, false, false, false, false, false, by decide⟩
#print axioms q_6b3c21396a8a9aba

theorem q_38b49a8e8b305a2f : ¬ (∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_38b49a8e8b305a2f

theorem q_38b49a8e8b305a2f_feasible : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (v_central = true)) := by
  exact ⟨true, false, false, false, true, by decide⟩
#print axioms q_38b49a8e8b305a2f_feasible

theorem q_e4ff2b0a5fc4c511 : ∃ v_agree_details : Bool, ∃ v_agree_ends : Bool, (((v_agree_ends = true)) ∧ (¬ ((v_agree_ends = true) → (v_agree_details = true)))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_e4ff2b0a5fc4c511

theorem q_7ed687859799e9dd : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, false, false, by decide⟩
#print axioms q_7ed687859799e9dd

theorem q_54d458d74740d366 : ¬ (∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_54d458d74740d366

theorem q_54d458d74740d366_feasible : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (v_central = true)) := by
  exact ⟨true, false, false, false, false, false, true, by decide⟩
#print axioms q_54d458d74740d366_feasible

theorem q_7b1e5be1dfbd89b2 : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_private_choice : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true))) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨true, true, false, false, true, false, true, true, false, by decide⟩
#print axioms q_7b1e5be1dfbd89b2

theorem q_906f01870af8eaf3 : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, false, false, by decide⟩
#print axioms q_906f01870af8eaf3

theorem q_68ff26b6b309ecae : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_reachable_supplier : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, ((((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true))))) := by
  exact ⟨true, true, true, false, false, false, true, by decide⟩
#print axioms q_68ff26b6b309ecae

theorem q_99be0407c6d22b3e : ¬ (∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_99be0407c6d22b3e

theorem q_99be0407c6d22b3e_feasible : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true)) ∧ (v_central = true)) := by
  exact ⟨true, true, true, false, true, false, true, by decide⟩
#print axioms q_99be0407c6d22b3e_feasible

theorem q_972d1c61b201546d : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true))) := by
  exact ⟨false, false, false, false, false, by decide⟩
#print axioms q_972d1c61b201546d

theorem q_6ee626c7648e2a4d : ¬ (∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true)))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true)))))) := by decide
#print axioms q_6ee626c7648e2a4d

theorem q_6ee626c7648e2a4d_feasible : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true))) ∧ (v_central = true)) := by
  exact ⟨false, false, true, false, false, false, false, true, by decide⟩
#print axioms q_6ee626c7648e2a4d_feasible

theorem q_a5c3d85d24f99a66 : ∃ v_adequate_resources : Bool, ∃ v_basic_floor : Bool, ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_general_rule : Bool, ∃ v_market : Bool, ∃ v_private_choice : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_central = true) → (v_unique_control = true)) ∧ ((v_reachable_supplier = true) → (v_exit_option = true)) ∧ (((v_basic_floor = true) ∧ (v_adequate_resources = true)) → ((v_general_rule = true) ∨ (v_private_choice = true))) ∧ ((v_adequate_resources = true) ∧ (v_basic_floor = true) ∧ (v_market = true))) ∧ (¬ ((v_central = true) → (¬ (v_exit_option = true))))) := by
  exact ⟨true, true, true, true, false, true, true, false, true, by decide⟩
#print axioms q_a5c3d85d24f99a66

theorem q_a051f2d0716db873 : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, (((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_reachable_supplier = true) → (v_exit_option = true))) := by
  exact ⟨false, false, false, false, false, by decide⟩
#print axioms q_a051f2d0716db873

theorem q_71a4295dd17601dc : ∃ v_central : Bool, ∃ v_exit_option : Bool, ∃ v_formal_spending : Bool, ∃ v_market : Bool, ∃ v_reachable_supplier : Bool, ∃ v_unique_control : Bool, ((((v_unique_control = true) → (¬ (v_exit_option = true))) ∧ ((v_market = true) → (v_reachable_supplier = true)) ∧ ((v_central = true) → (¬ (v_market = true))) ∧ ((v_central = true) → (v_unique_control = true))) ∧ (¬ ((v_formal_spending = true) → (v_exit_option = true)))) := by
  exact ⟨false, false, true, false, false, false, by decide⟩
#print axioms q_71a4295dd17601dc

theorem q_aa27daf131263a8e : ¬ (∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_general_rule : Bool, ∃ v_legal_delegation : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, ((((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_legal_delegation = true) ∧ (v_discretion = true))) ∧ (¬ ((v_central = true) → (¬ (v_rule_of_law = true)))))) := by decide
#print axioms q_aa27daf131263a8e

theorem q_aa27daf131263a8e_feasible : ∃ v_central : Bool, ∃ v_discretion : Bool, ∃ v_general_rule : Bool, ∃ v_legal_delegation : Bool, ∃ v_rule_of_law : Bool, ∃ v_unique_control : Bool, (((v_rule_of_law = true) → ((v_general_rule = true) ∧ (¬ (v_discretion = true)))) ∧ ((v_central = true) → (v_discretion = true)) ∧ ((v_central = true) → (v_unique_control = true)) ∧ ((v_legal_delegation = true) ∧ (v_discretion = true)) ∧ (v_central = true)) := by
  exact ⟨true, true, false, true, false, true, by decide⟩
#print axioms q_aa27daf131263a8e_feasible

end BookLeanCertificates
