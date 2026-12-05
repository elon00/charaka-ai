import LeanVerify.Invariants
namespace LeanVerify
theorem charaka_ai_curve_price_nonzero (supply : Nat) :
    charaka_aiCurvePrice supply > 0 := by
  unfold charaka_aiCurvePrice charaka_aiInitialPrice
  omega

theorem charaka_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : charaka_aiDisburse st caller amt = none := by
  simp [charaka_aiDisburse, hAuth]

theorem charaka_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : charaka_aiDisburse st caller amt = none := by
  unfold charaka_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
