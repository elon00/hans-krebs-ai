import LeanVerify.Invariants
namespace LeanVerify
theorem hans_krebs_ai_curve_price_nonzero (supply : Nat) :
    hans_krebs_aiCurvePrice supply > 0 := by
  unfold hans_krebs_aiCurvePrice hans_krebs_aiInitialPrice
  omega

theorem hans_krebs_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hans_krebs_aiDisburse st caller amt = none := by
  simp [hans_krebs_aiDisburse, hAuth]

theorem hans_krebs_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hans_krebs_aiDisburse st caller amt = none := by
  unfold hans_krebs_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
