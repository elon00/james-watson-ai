import LeanVerify.Invariants
namespace LeanVerify
theorem james_watson_ai_curve_price_nonzero (supply : Nat) :
    james_watson_aiCurvePrice supply > 0 := by
  unfold james_watson_aiCurvePrice james_watson_aiInitialPrice
  omega

theorem james_watson_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : james_watson_aiDisburse st caller amt = none := by
  simp [james_watson_aiDisburse, hAuth]

theorem james_watson_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : james_watson_aiDisburse st caller amt = none := by
  unfold james_watson_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
