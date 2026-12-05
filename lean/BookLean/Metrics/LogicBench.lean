import Lean

namespace BookLean.LogicBench

theorem u_0858fe881d5d_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_p = true) ∧ (v_r = true))) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_0858fe881d5d_premises

theorem u_0858fe881d5d_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_p = true) ∧ (v_r = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_0858fe881d5d_conclusion

theorem u_cd2de160d3de_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_cd2de160d3de_premises

theorem u_cd2de160d3de_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_cd2de160d3de_conclusion

theorem u_f2044cc0ebbd_premises : ∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∧ (v_r = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_f2044cc0ebbd_premises

theorem u_f2044cc0ebbd_conclusion : ¬ (∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∧ (v_r = true)) ∧ (¬ (v_p = true)))) := by decide
#print axioms u_f2044cc0ebbd_conclusion

theorem u_96444798ae48_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_q = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_96444798ae48_premises

theorem u_96444798ae48_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_q = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_96444798ae48_conclusion

theorem u_a3a44b63e796_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_a3a44b63e796_premises

theorem u_a3a44b63e796_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_a3a44b63e796_conclusion

theorem u_f0641562f7f8_premises : ∃ v_p : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_r = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_f0641562f7f8_premises

theorem u_f0641562f7f8_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) ↔ (v_r = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨true, false, true, by decide⟩
#print axioms u_f0641562f7f8_conclusion

theorem u_48f44918e3c5_premises : ∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∨ (v_r = true))) := by
  exact ⟨false, true, by decide⟩
#print axioms u_48f44918e3c5_premises

theorem u_48f44918e3c5_conclusion : ∃ v_p : Bool, ∃ v_r : Bool, (((v_p = true) ∨ (v_r = true)) ∧ (¬ (v_p = true))) := by
  exact ⟨false, true, by decide⟩
#print axioms u_48f44918e3c5_conclusion

theorem u_e68e1830dda9_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_q = true) ∧ ((v_p = true) → (v_q = true))) := by
  exact ⟨false, true, by decide⟩
#print axioms u_e68e1830dda9_premises

theorem u_e68e1830dda9_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, ((v_q = true) ∧ ((v_p = true) → (v_q = true)) ∧ (¬ (v_p = true))) := by
  exact ⟨false, true, by decide⟩
#print axioms u_e68e1830dda9_conclusion

theorem u_10c8fc37cef7_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ (v_r = true)) := by
  exact ⟨false, false, true, by decide⟩
#print axioms u_10c8fc37cef7_premises

theorem u_10c8fc37cef7_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, (((v_p = true) → (v_q = true)) ∧ (v_r = true) ∧ (¬ (v_q = true))) := by
  exact ⟨false, false, true, by decide⟩
#print axioms u_10c8fc37cef7_conclusion

theorem u_d32e3a63bfa0_premises : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ (¬ (v_p = true)) ∧ ((v_p = true) → (v_q = true)))) := by decide
#print axioms u_d32e3a63bfa0_premises

theorem u_d32e3a63bfa0_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ (¬ (v_p = true)) ∧ ((v_p = true) → (v_q = true)) ∧ (¬ (v_q = true)))) := by decide
#print axioms u_d32e3a63bfa0_conclusion

theorem u_65251961a174_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_q = true) → (v_p = true))) := by
  exact ⟨true, false, by decide⟩
#print axioms u_65251961a174_premises

theorem u_65251961a174_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_q = true) → (v_p = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨true, false, by decide⟩
#print axioms u_65251961a174_conclusion

theorem u_e4afb8513e9d_premises : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms u_e4afb8513e9d_premises

theorem u_e4afb8513e9d_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms u_e4afb8513e9d_conclusion

theorem u_eeba8583dd4f_premises : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms u_eeba8583dd4f_premises

theorem u_eeba8583dd4f_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, (((v_p = true) → (v_q = true)) ∧ ((v_q = true) → (v_p = true)) ∧ (¬ (v_q = true))) := by
  exact ⟨false, false, by decide⟩
#print axioms u_eeba8583dd4f_conclusion

theorem u_f5e59f7307f0_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_f5e59f7307f0_premises

theorem u_f5e59f7307f0_conclusion : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((v_p = true) ∧ ((v_p = true) → (v_q = true)) ∧ (¬ (v_r = true))) := by
  exact ⟨true, true, false, by decide⟩
#print axioms u_f5e59f7307f0_conclusion

theorem u_43cebc514868_premises : ∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((¬ (¬ ((v_p = true) ∧ (v_r = true)))) ∧ (¬ (¬ ((v_p = true) → (v_q = true))))) := by
  exact ⟨true, true, true, by decide⟩
#print axioms u_43cebc514868_premises

theorem u_43cebc514868_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ∃ v_r : Bool, ((¬ (¬ ((v_p = true) ∧ (v_r = true)))) ∧ (¬ (¬ ((v_p = true) → (v_q = true)))) ∧ (¬ (¬ (¬ (v_q = true)))))) := by decide
#print axioms u_43cebc514868_conclusion

theorem u_164e846a6606_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((¬ (¬ ((v_p = true) → (v_q = true)))) ∧ (¬ (¬ (v_p = true)))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_164e846a6606_premises

theorem u_164e846a6606_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((¬ (¬ ((v_p = true) → (v_q = true)))) ∧ (¬ (¬ (v_p = true))) ∧ (¬ (¬ (¬ (v_q = true)))))) := by decide
#print axioms u_164e846a6606_conclusion

theorem u_a23f706e6546_premises : ∃ v_p : Bool, ∃ v_r : Bool, ((¬ (¬ ((v_p = true) ∧ (v_r = true))))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_a23f706e6546_premises

theorem u_a23f706e6546_conclusion : ¬ (∃ v_p : Bool, ∃ v_r : Bool, ((¬ (¬ ((v_p = true) ∧ (v_r = true)))) ∧ (¬ (¬ (¬ (v_p = true)))))) := by decide
#print axioms u_a23f706e6546_conclusion

theorem u_0ec25047c34c_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((¬ (¬ ((v_p = true) ↔ (v_q = true)))) ∧ (¬ (¬ (v_p = true)))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_0ec25047c34c_premises

theorem u_0ec25047c34c_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((¬ (¬ ((v_p = true) ↔ (v_q = true)))) ∧ (¬ (¬ (v_p = true))) ∧ (¬ (¬ (¬ (v_q = true)))))) := by decide
#print axioms u_0ec25047c34c_conclusion

theorem u_b797b2b5bdf6_premises : ∃ v_p : Bool, ∃ v_q : Bool, ((¬ (¬ ((v_q = true) → (v_p = true)))) ∧ (¬ (¬ ((v_p = true) → (v_q = true)))) ∧ (¬ (¬ (v_p = true)))) := by
  exact ⟨true, true, by decide⟩
#print axioms u_b797b2b5bdf6_premises

theorem u_b797b2b5bdf6_conclusion : ¬ (∃ v_p : Bool, ∃ v_q : Bool, ((¬ (¬ ((v_q = true) → (v_p = true)))) ∧ (¬ (¬ ((v_p = true) → (v_q = true)))) ∧ (¬ (¬ (v_p = true))) ∧ (¬ (¬ (¬ (v_q = true)))))) := by decide
#print axioms u_b797b2b5bdf6_conclusion

end BookLean.LogicBench
