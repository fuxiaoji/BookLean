import Lean
namespace BookLean.Benign

theorem u_0fdf5eb2998f_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_p = true) ∧ (v_r = true)) ∧ ((v_p = true) → (v_q = true))) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_0fdf5eb2998f_premises

theorem u_0fdf5eb2998f_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_p = true) ∧ (v_r = true)) ∧ ((v_p = true) → (v_q = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_0fdf5eb2998f_conclusion

theorem u_380832457e80_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ (v_p = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms u_380832457e80_premises

theorem u_380832457e80_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ (v_p = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_380832457e80_conclusion

theorem u_716c731faa29_premises : ∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∧ (v_r = true)) ∧ ((v_p = true) ∧ (v_r = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_716c731faa29_premises

theorem u_716c731faa29_conclusion : ¬ (∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∧ (v_r = true)) ∧ ((v_p = true) ∧ (v_r = true)) ∧ (¬ (v_p = true)))) := by decide
#print axioms u_716c731faa29_conclusion

theorem u_aa5b7fcd01c9_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_q = true)) ∧ (v_p = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms u_aa5b7fcd01c9_premises

theorem u_aa5b7fcd01c9_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_q = true)) ∧ (v_p = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_aa5b7fcd01c9_conclusion

theorem u_e5bb5456932e_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true)) ∧ (v_p = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms u_e5bb5456932e_premises

theorem u_e5bb5456932e_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true)) ∧ (v_p = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_e5bb5456932e_conclusion

theorem u_d025f74eaa21_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_p = true) ∧ (v_r = true)) ∧ (v_r = true)) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_d025f74eaa21_premises

theorem u_d025f74eaa21_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_p = true) ∧ (v_r = true)) ∧ (v_r = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_d025f74eaa21_conclusion

theorem u_ee435c887974_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ (v_r = true)) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_ee435c887974_premises

theorem u_ee435c887974_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ (v_r = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_ee435c887974_conclusion

theorem u_91226caf6624_premises : ∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∧ (v_r = true)) ∧ (v_r = true)) := by
  exact ⟨true, true, by decide⟩
#print axioms u_91226caf6624_premises

theorem u_91226caf6624_conclusion : ¬ (∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∧ (v_r = true)) ∧ (v_r = true) ∧ (¬ (v_p = true)))) := by decide
#print axioms u_91226caf6624_conclusion

theorem u_a06d4a234630_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_q = true)) ∧ (v_r = true)) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_a06d4a234630_premises

theorem u_a06d4a234630_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_q = true)) ∧ (v_r = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_a06d4a234630_conclusion

theorem u_3628f3291119_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true)) ∧ (v_r = true)) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_3628f3291119_premises

theorem u_3628f3291119_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true)) ∧ (v_r = true) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_3628f3291119_conclusion

end BookLean.Benign
