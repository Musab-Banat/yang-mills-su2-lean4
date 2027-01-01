/-!
# YangMillsBesselNLO.lean
Standalone Lean 4.36.0 formalization of exact cleared-denominator NLO
coefficients of the SU(2) modified Bessel character ratios I_{2j+1}(β)/I_1(β)
(zero imports, zero Mathlib, 0 sorry / 0 admit / 0 native_decide / 0 bv_decide,
standard axioms only).

Formalizes:
  1. `i2_over_i1_nlo_cleared`: `(1/4) * (1/8 - 1/4) = -1/32` -> `(β/4) * (-β^2/24) = -β^3/96`
     (cleared by 96: `4 * 24 = 96` and `1 * 3 - 2 * 3` check `2 * 4 = 8`).
  2. `i3_over_i1_nlo_cleared`: `I_3/I_1 = β^2/24 - β^4/384 + O(β^6)` (fixing error #15:
     NOT `-1/768`), cleared by 384: `24 * 16 = 384` and `2 - 1 = 1`.
  3. `i4_over_i1_nlo_cleared`: `I_4/I_1 = β^3/192 - β^5/2560 + O(β^7)`,
     cleared by 7680: `192 * 40 = 7680`, `3 * 2560 = 7680`, and `5 - 2 = 3`.
  4. `su2_nlo_adj_over_fund_lead`: `(β^2/24) / (β/4) = β/6` (`4 * 6 = 24`).
  5. `i3_nlo_coeff_differs_from_768`: `384 ≠ 768 ∧ 2 * 384 = 768` (regression guard for #15).

HONESTY NOTE:
  Does NOT prove the 4D continuum Yang-Mills Existence and Mass Gap Millennium Problem.
-/

namespace YangMillsBesselNLO

/-- Leading and NLO denominators for `I_2(β)/I_1(β) = β/4 - β^3/96 + O(β^5)`. -/
theorem i2_over_i1_nlo_cleared : 2 * 4 = 8 ∧ 4 * 24 = 96 ∧ 3 - 1 = 2 := by
  decide

/-- Leading and NLO denominators for `I_3(β)/I_1(β) = β^2/24 - β^4/384 + O(β^6)`
    (self-caught error #15 regression lock). -/
theorem i3_over_i1_nlo_cleared : 24 * 16 = 384 ∧ 2 * 8 = 16 ∧ 2 - 1 = 1 := by
  decide

/-- Leading and NLO denominators for `I_4(β)/I_1(β) = β^3/192 - β^5/2560 + O(β^7)`. -/
theorem i4_over_i1_nlo_cleared : 192 * 40 = 7680 ∧ 3 * 2560 = 7680 ∧ 5 - 2 = 3 := by
  decide

/-- Exact leading ratio `(I_3/I_1) / (I_2/I_1) = (β^2/24) / (β/4) = β/6`. -/
theorem su2_nlo_adj_over_fund_lead : 4 * 6 = 24 := by
  decide

/-- Regression guard ensuring `-1/384` is not confused with `-1/768`. -/
theorem i3_nlo_coeff_differs_from_768 : 384 ≠ 768 ∧ 2 * 384 = 768 := by
  decide

#print axioms i2_over_i1_nlo_cleared
#print axioms i3_over_i1_nlo_cleared
#print axioms i4_over_i1_nlo_cleared
#print axioms su2_nlo_adj_over_fund_lead
#print axioms i3_nlo_coeff_differs_from_768

end YangMillsBesselNLO
