import LeanVerify.Invariants
namespace LeanVerify
theorem paracelsus_ai_curve_price_nonzero (supply : Nat) :
    paracelsus_aiCurvePrice supply > 0 := by
  unfold paracelsus_aiCurvePrice paracelsus_aiInitialPrice
  omega

theorem paracelsus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : paracelsus_aiDisburse st caller amt = none := by
  simp [paracelsus_aiDisburse, hAuth]

theorem paracelsus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : paracelsus_aiDisburse st caller amt = none := by
  unfold paracelsus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
