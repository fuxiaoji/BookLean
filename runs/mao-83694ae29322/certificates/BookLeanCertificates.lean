import Lean

namespace BookLeanCertificates

theorem q_13a53f2aae43d2de : ∃ v_coexist : Bool, ∃ v_necessary_conditions : Bool, ∃ v_transformation : Bool, (¬ (((v_coexist = true) ∧ (v_necessary_conditions = true)) ↔ ((v_transformation = true) ∧ (v_necessary_conditions = true)))) := by
  exact ⟨false, true, true, by decide⟩
#print axioms q_13a53f2aae43d2de

theorem q_bff73751a6b89b20 : ∃ v_complete_scope : Bool, ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, (((v_minor_bad = true) ∧ (¬ (v_other_bad = true))) ∧ ((v_observed_one = true) ∧ (¬ (v_complete_scope = true)))) := by
  exact ⟨false, true, true, false, by decide⟩
#print axioms q_bff73751a6b89b20

theorem q_4cc76ba218fa192b : ∃ v_complete_scope : Bool, ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, ∃ v_system_bad : Bool, ((((v_minor_bad = true) ∧ (¬ (v_other_bad = true))) ∧ ((v_observed_one = true) ∧ (¬ (v_complete_scope = true)))) ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨false, true, true, false, false, by decide⟩
#print axioms q_4cc76ba218fa192b

theorem q_2be960128ce7a5bc : ∃ v_coexist : Bool, ∃ v_necessary_conditions : Bool, ∃ v_numerically_same : Bool, (True ∧ (¬ (((v_coexist = true) ∧ (v_necessary_conditions = true)) → (v_numerically_same = true)))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms q_2be960128ce7a5bc

theorem q_f3269d1a9a8f8411 : ∃ v_complete_scope : Bool, ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, ∃ v_system_bad : Bool, ((((v_minor_bad = true) ∧ (¬ (v_other_bad = true))) ∧ ((v_observed_one = true) ∧ (¬ (v_complete_scope = true))) ∧ ((v_system_bad = true) ↔ ((v_minor_bad = true) ∧ (v_other_bad = true)))) ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨false, true, true, false, false, by decide⟩
#print axioms q_f3269d1a9a8f8411

theorem q_633ec2fb474e9677 : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_b0 : Bool, ∃ v_b1 : Bool, (¬ (((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true))) ∧ ((v_a0 = true) ↔ (v_a1 = true))) ↔ ((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true)))))) := by
  exact ⟨false, true, true, false, by decide⟩
#print axioms q_633ec2fb474e9677

theorem q_16092358dc03c83a : ∃ v_formative_practice : Bool, ∃ v_ordinary_context : Bool, ∃ v_practice_primary : Bool, ∃ v_theory_decisive : Bool, ((v_formative_practice = true) ∧ ((¬ (v_ordinary_context = true)) ∧ (v_theory_decisive = true)) ∧ ((v_ordinary_context = true) → (v_practice_primary = true))) := by
  exact ⟨true, false, false, true, by decide⟩
#print axioms q_16092358dc03c83a

theorem q_8b8ec7f256622be3 : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_verified0 = true) ∧ (v_true0 = true)) ∧ ((v_reason0 = true) → (v_sense0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, true, true, true, false, by decide⟩
#print axioms q_8b8ec7f256622be3

theorem q_09d954bf55cc41a3 : ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_system_bad : Bool, (True ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms q_09d954bf55cc41a3

theorem q_78e1d65b37013b2f : ∃ v_adverse_path : Bool, ∃ v_extra_condition : Bool, ∃ v_possibility_a : Bool, ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, ((((v_possibility_a = true) ∧ (v_possibility_b = true)) ∧ ((v_extra_condition = true) → (¬ (v_adverse_path = true)))) ∧ (¬ ((v_predicted_a = true) → (¬ (v_possibility_b = true))))) := by
  exact ⟨false, false, true, true, true, by decide⟩
#print axioms q_78e1d65b37013b2f

theorem q_b222f0f7d52e617f : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, (((v_verified0 = true) ∧ (v_true0 = true)) ∧ ((v_reason0 = true) → (v_sense0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) := by
  exact ⟨true, true, true, true, true, true, by decide⟩
#print axioms q_b222f0f7d52e617f

theorem q_7ca18d25748c6293 : ∃ v_formative_practice : Bool, ∃ v_ordinary_context : Bool, ∃ v_theory_decisive : Bool, (((v_formative_practice = true) ∧ ((¬ (v_ordinary_context = true)) ∧ (v_theory_decisive = true))) ∧ (¬ ((v_formative_practice = true) → (¬ (v_theory_decisive = true))))) := by
  exact ⟨true, false, true, by decide⟩
#print axioms q_7ca18d25748c6293

theorem q_372f216a42478e61 : ∃ v_application0 : Bool, ∃ v_reason0 : Bool, ∃ v_verified1 : Bool, (True ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms q_372f216a42478e61

theorem q_535086e27039403c : ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, ∃ v_system_bad : Bool, ((((v_minor_bad = true) ∧ (¬ (v_other_bad = true))) ∧ ((v_system_bad = true) ↔ ((v_minor_bad = true) ∧ (v_other_bad = true)))) ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨true, true, false, false, by decide⟩
#print axioms q_535086e27039403c

theorem q_959509453696dfe3 : ∃ v_coexist : Bool, ∃ v_necessary_conditions : Bool, ∃ v_transformation : Bool, (((v_coexist = true) ∧ (v_necessary_conditions = true)) ∧ ((v_transformation = true) ∧ (v_necessary_conditions = true))) := by
  exact ⟨true, true, true, by decide⟩
#print axioms q_959509453696dfe3

theorem q_36b438d117256062 : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_b0 : Bool, ∃ v_b1 : Bool, ∃ v_fundamental0 : Bool, ∃ v_fundamental1 : Bool, ((((v_fundamental0 = true) ∧ (v_fundamental1 = true)) ∧ ((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true))))) ∧ (¬ ((v_a0 = true) ↔ (v_a1 = true)))) := by
  exact ⟨false, true, true, false, true, true, by decide⟩
#print axioms q_36b438d117256062

theorem q_7026152826309b76 : ∃ v_expected : Bool, ∃ v_validated : Bool, (True ∧ (¬ ((v_expected = true) → (v_validated = true)))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_7026152826309b76

theorem q_c5b7c9b2aa554697 : ∃ v_adverse_path : Bool, ∃ v_extra_condition : Bool, ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, ((((v_extra_condition = true) → (v_predicted_a = true)) ∧ ((v_extra_condition = true) → (¬ (v_adverse_path = true)))) ∧ (¬ ((v_predicted_a = true) → (¬ (v_possibility_b = true))))) := by
  exact ⟨false, false, true, true, by decide⟩
#print axioms q_c5b7c9b2aa554697

theorem q_a8ce2b5d31f0cb54 : ∃ v_extra_condition : Bool, ∃ v_possibility_a : Bool, ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, (((v_possibility_a = true) ∧ (v_possibility_b = true)) ∧ ((v_extra_condition = true) → (v_predicted_a = true))) := by
  exact ⟨false, true, true, false, by decide⟩
#print axioms q_a8ce2b5d31f0cb54

theorem q_6e9a66554c661ac9 : ∃ v_coexist : Bool, ∃ v_necessary_conditions : Bool, ∃ v_numerically_same : Bool, ∃ v_transformation : Bool, ((((v_transformation = true) ∧ (v_necessary_conditions = true))) ∧ (¬ (((v_coexist = true) ∧ (v_necessary_conditions = true)) → (v_numerically_same = true)))) := by
  exact ⟨true, true, false, true, by decide⟩
#print axioms q_6e9a66554c661ac9

theorem q_e5e08916e41f4721 : ∃ v_a0 : Bool, ∃ v_a1 : Bool, (True ∧ (¬ ((v_a0 = true) ↔ (v_a1 = true)))) := by
  exact ⟨false, true, by decide⟩
#print axioms q_e5e08916e41f4721

theorem q_91a3f86e7b84e7af : ∃ v_complete_scope : Bool, ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, ∃ v_system_bad : Bool, ((((v_observed_one = true) ∧ (¬ (v_complete_scope = true))) ∧ ((v_system_bad = true) ↔ ((v_minor_bad = true) ∧ (v_other_bad = true)))) ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨false, true, true, false, false, by decide⟩
#print axioms q_91a3f86e7b84e7af

theorem q_b2058f3a2cd9db88 : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_b0 : Bool, ∃ v_b1 : Bool, ∃ v_fundamental0 : Bool, ∃ v_fundamental1 : Bool, (((v_fundamental0 = true) ∧ (v_fundamental1 = true)) ∧ ((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true))))) := by
  exact ⟨false, false, true, true, true, true, by decide⟩
#print axioms q_b2058f3a2cd9db88

theorem q_300c7755481cb7b7 : ∃ v_possibility_a : Bool, ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, ((((v_possibility_a = true) ∧ (v_possibility_b = true))) ∧ (¬ ((v_predicted_a = true) → (¬ (v_possibility_b = true))))) := by
  exact ⟨true, true, true, by decide⟩
#print axioms q_300c7755481cb7b7

theorem q_f32131aa497454c8 : ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, (True ∧ (¬ ((v_predicted_a = true) → (¬ (v_possibility_b = true))))) := by
  exact ⟨true, true, by decide⟩
#print axioms q_f32131aa497454c8

theorem q_ce0d78bac057f860 : ∃ v_aspect_left_of_a : Bool, ∃ v_aspect_left_of_b : Bool, ∃ v_kind_a_principal : Bool, ∃ v_kind_b_principal : Bool, (((v_aspect_left_of_a = true) ∧ (¬ (v_aspect_left_of_b = true))) ∧ (¬ ((v_kind_a_principal = true) ↔ (v_kind_b_principal = true)))) := by
  exact ⟨true, false, false, true, by decide⟩
#print axioms q_ce0d78bac057f860

theorem q_d45f270ae3abd2b1 : ∃ v_aspect_left_of_a : Bool, ∃ v_kind_a_principal : Bool, ∃ v_kind_b_principal : Bool, (((¬ ((v_kind_a_principal = true) ↔ (v_kind_b_principal = true)))) ∧ (¬ ((v_aspect_left_of_a = true) → (v_kind_a_principal = true)))) := by
  exact ⟨true, false, true, by decide⟩
#print axioms q_d45f270ae3abd2b1

theorem q_72cc0c5701489c1b : ∃ v_aspect_left_of_a : Bool, ∃ v_kind_a_principal : Bool, (True ∧ (¬ ((v_aspect_left_of_a = true) → (v_kind_a_principal = true)))) := by
  exact ⟨true, false, by decide⟩
#print axioms q_72cc0c5701489c1b

theorem q_4d1efceec9690ca7 : ∃ v_adequate : Bool, ∃ v_expected : Bool, ∃ v_validated : Bool, (((v_validated = true) → (v_expected = true)) ∧ (v_adequate = true)) := by
  exact ⟨true, false, false, by decide⟩
#print axioms q_4d1efceec9690ca7

theorem q_4db18342ed307715 : ∃ v_adequate : Bool, ∃ v_expected : Bool, ∃ v_validated : Bool, (((v_adequate = true)) ∧ (¬ ((v_expected = true) → (v_validated = true)))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms q_4db18342ed307715

theorem q_ee721662503cd668 : ∃ v_formative_practice : Bool, ∃ v_theory_decisive : Bool, (True ∧ (¬ ((v_formative_practice = true) → (¬ (v_theory_decisive = true))))) := by
  exact ⟨true, true, by decide⟩
#print axioms q_ee721662503cd668

theorem q_16239926b14ea18e : ∃ v_ordinary_context : Bool, ∃ v_practice_primary : Bool, ∃ v_theory_decisive : Bool, (((¬ (v_ordinary_context = true)) ∧ (v_theory_decisive = true)) ∧ ((v_ordinary_context = true) → (v_practice_primary = true))) := by
  exact ⟨false, false, true, by decide⟩
#print axioms q_16239926b14ea18e

theorem q_d2a065f0ae14df0b : ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_other_bad : Bool, ∃ v_system_bad : Bool, ((((v_minor_bad = true) ∧ (¬ (v_other_bad = true)))) ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨true, true, false, false, by decide⟩
#print axioms q_d2a065f0ae14df0b

theorem q_8d9b9d09fd9205ac : ∃ v_changed : Bool, ∃ v_true1 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, (True ∧ (¬ (((v_verified0 = true) ∧ (v_changed = true)) → ((v_verified1 = true) ∧ (v_true1 = true))))) := by
  exact ⟨true, false, true, false, by decide⟩
#print axioms q_8d9b9d09fd9205ac

theorem q_7748921f6c0ffb70 : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, (((v_verified0 = true) ∧ (v_true0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) := by
  exact ⟨true, true, true, true, true, by decide⟩
#print axioms q_7748921f6c0ffb70

theorem q_723a900f82b0153b : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_verified0 = true) ∧ (v_true0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, true, true, false, by decide⟩
#print axioms q_723a900f82b0153b

theorem q_b741b8e999295099 : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_b0 : Bool, ∃ v_b1 : Bool, ∃ v_fundamental0 : Bool, ∃ v_fundamental1 : Bool, (((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true))) ∧ ((v_a0 = true) ↔ (v_a1 = true))) ∧ ((v_fundamental0 = true) ∧ (v_fundamental1 = true))) := by
  exact ⟨false, false, true, true, true, true, by decide⟩
#print axioms q_b741b8e999295099

theorem q_06fca41cfc6f085e : ∃ v_formative_practice : Bool, ∃ v_theory_decisive : Bool, (((v_formative_practice = true)) ∧ (¬ ((v_formative_practice = true) → (¬ (v_theory_decisive = true))))) := by
  exact ⟨true, true, by decide⟩
#print axioms q_06fca41cfc6f085e

theorem q_29c10904f694fc31 : ∃ v_formative_practice : Bool, ∃ v_ordinary_context : Bool, ∃ v_practice_primary : Bool, ((v_formative_practice = true) ∧ ((v_ordinary_context = true) → (v_practice_primary = true))) := by
  exact ⟨true, false, false, by decide⟩
#print axioms q_29c10904f694fc31

theorem q_37589b0f566d3939 : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_b0 : Bool, ∃ v_b1 : Bool, ((((¬ ((v_a0 = true) ↔ (v_b0 = true))) ∧ (¬ ((v_a1 = true) ↔ (v_b1 = true))))) ∧ (¬ ((v_a0 = true) ↔ (v_a1 = true)))) := by
  exact ⟨false, true, true, false, by decide⟩
#print axioms q_37589b0f566d3939

theorem q_cba0d70cdc7c12e4 : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, (((v_reason0 = true) → (v_sense0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) := by
  exact ⟨true, true, true, true, by decide⟩
#print axioms q_cba0d70cdc7c12e4

theorem q_df2c1084ea0f8242 : ∃ v_extra_condition : Bool, ∃ v_possibility_b : Bool, ∃ v_predicted_a : Bool, ((((v_extra_condition = true) → (v_predicted_a = true))) ∧ (¬ ((v_predicted_a = true) → (¬ (v_possibility_b = true))))) := by
  exact ⟨false, true, true, by decide⟩
#print axioms q_df2c1084ea0f8242

theorem q_f2f3d7f834aaf536 : ∃ v_formative_practice : Bool, ∃ v_ordinary_context : Bool, ∃ v_theory_decisive : Bool, ((v_formative_practice = true) ∧ ((¬ (v_ordinary_context = true)) ∧ (v_theory_decisive = true))) := by
  exact ⟨true, false, true, by decide⟩
#print axioms q_f2f3d7f834aaf536

theorem q_9b9be7e63dab84fd : ∃ v_complete_scope : Bool, ∃ v_minor_bad : Bool, ∃ v_observed_one : Bool, ∃ v_system_bad : Bool, ((((v_observed_one = true) ∧ (¬ (v_complete_scope = true)))) ∧ (¬ (((v_minor_bad = true) ∧ (v_observed_one = true)) → (v_system_bad = true)))) := by
  exact ⟨false, true, true, false, by decide⟩
#print axioms q_9b9be7e63dab84fd

theorem q_d2c58bc19cdeed12 : ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, (((v_verified0 = true) ∧ (v_true0 = true)) ∧ ((v_reason0 = true) → (v_sense0 = true))) := by
  exact ⟨false, false, true, true, by decide⟩
#print axioms q_d2c58bc19cdeed12

theorem q_5183ec898adc50d2 : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_verified1 : Bool, ((((v_reason0 = true) → (v_sense0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, true, false, by decide⟩
#print axioms q_5183ec898adc50d2

theorem q_49f88e61ac599583 : ∃ v_formative_practice : Bool, ∃ v_ordinary_context : Bool, ∃ v_theory_decisive : Bool, ((((¬ (v_ordinary_context = true)) ∧ (v_theory_decisive = true))) ∧ (¬ ((v_formative_practice = true) → (¬ (v_theory_decisive = true))))) := by
  exact ⟨true, false, true, by decide⟩
#print axioms q_49f88e61ac599583

theorem q_4a0e5ce64e9527cb : ∃ v_a0 : Bool, ∃ v_a1 : Bool, ∃ v_fundamental0 : Bool, ∃ v_fundamental1 : Bool, ((((v_fundamental0 = true) ∧ (v_fundamental1 = true))) ∧ (¬ ((v_a0 = true) ↔ (v_a1 = true)))) := by
  exact ⟨false, true, true, true, by decide⟩
#print axioms q_4a0e5ce64e9527cb

theorem q_93796fed3aa69fef : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true1 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_reason0 = true) → (v_sense0 = true)) ∧ ((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) ∧ (¬ (((v_verified0 = true) ∧ (v_changed = true)) → ((v_verified1 = true) ∧ (v_true1 = true))))) := by
  exact ⟨true, true, true, true, false, true, false, by decide⟩
#print axioms q_93796fed3aa69fef

theorem q_0d62b7c6d976ae56 : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_verified1 : Bool, ((((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, false, by decide⟩
#print axioms q_0d62b7c6d976ae56

theorem q_c761f2f3b51fe141 : ∃ v_application0 : Bool, ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_true1 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_reason0 = true) ∧ (v_application0 = true) ∧ (v_changed = true))) ∧ (¬ (((v_verified0 = true) ∧ (v_changed = true)) → ((v_verified1 = true) ∧ (v_true1 = true))))) := by
  exact ⟨true, true, true, false, true, false, by decide⟩
#print axioms q_c761f2f3b51fe141

theorem q_0153b38ff221a330 : ∃ v_application0 : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_verified0 = true) ∧ (v_true0 = true)) ∧ ((v_reason0 = true) → (v_sense0 = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, true, true, false, by decide⟩
#print axioms q_0153b38ff221a330

theorem q_486615dbc8b3e22c : ∃ v_application0 : Bool, ∃ v_reason0 : Bool, ∃ v_true0 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_verified0 = true) ∧ (v_true0 = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, true, false, by decide⟩
#print axioms q_486615dbc8b3e22c

theorem q_4ba69395ecaebdb0 : ∃ v_changed : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_true1 : Bool, ∃ v_verified0 : Bool, ∃ v_verified1 : Bool, ((((v_reason0 = true) → (v_sense0 = true))) ∧ (¬ (((v_verified0 = true) ∧ (v_changed = true)) → ((v_verified1 = true) ∧ (v_true1 = true))))) := by
  exact ⟨true, false, false, false, true, false, by decide⟩
#print axioms q_4ba69395ecaebdb0

theorem q_d9c683d7cc7225b8 : ∃ v_application0 : Bool, ∃ v_reason0 : Bool, ∃ v_sense0 : Bool, ∃ v_verified1 : Bool, ((((v_reason0 = true) → (v_sense0 = true))) ∧ (¬ (((v_reason0 = true) ∧ (v_application0 = true)) → (v_verified1 = true)))) := by
  exact ⟨true, true, true, false, by decide⟩
#print axioms q_d9c683d7cc7225b8

end BookLeanCertificates
