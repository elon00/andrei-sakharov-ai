import LeanVerify.Invariants
namespace LeanVerify
theorem andrei_sakharov_ai_curve_price_nonzero (supply : Nat) :
    andrei_sakharov_aiCurvePrice supply > 0 := by
  unfold andrei_sakharov_aiCurvePrice andrei_sakharov_aiInitialPrice
  omega

theorem andrei_sakharov_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : andrei_sakharov_aiDisburse st caller amt = none := by
  simp [andrei_sakharov_aiDisburse, hAuth]

theorem andrei_sakharov_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : andrei_sakharov_aiDisburse st caller amt = none := by
  unfold andrei_sakharov_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
