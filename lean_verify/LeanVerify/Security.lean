import LeanVerify.Invariants
namespace LeanVerify
theorem walter_brattain_ai_curve_price_nonzero (supply : Nat) :
    walter_brattain_aiCurvePrice supply > 0 := by
  unfold walter_brattain_aiCurvePrice walter_brattain_aiInitialPrice
  omega

theorem walter_brattain_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : walter_brattain_aiDisburse st caller amt = none := by
  simp [walter_brattain_aiDisburse, hAuth]

theorem walter_brattain_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : walter_brattain_aiDisburse st caller amt = none := by
  unfold walter_brattain_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
