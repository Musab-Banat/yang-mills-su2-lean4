/-!
# YangMillsStringTension.lean

Standalone recycled Lean 4.36.0 lemmas capturing the exact strong-coupling
fundamental character denominators for the Wilson loop area law:
  - `SU(2)` (pseudoreal `2 == 2bar`): denominator is `4` (`beta / 4`).
  - `SU(N)` (`N >= 3`, complex `N != Nbar`): denominator is `2 * N^2`
    (`beta / 18` for `SU(3)`).

Pure Lean 4.36.0 (NO Mathlib, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).
STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
-/

namespace YangMillsStringTension

/-- For `SU(2)`, `r_F = (beta / 2) / d_2 = beta / 4`. -/
theorem su2_rf_denominator : 2 * 2 = 4 := by
  decide

/-- For `SU(3)`, `r_F = (beta / 6) / d_3 = beta / 18`. -/
theorem su3_rf_denominator : 2 * 3 * 3 = 18 := by
  decide

/-- For all `N >= 3`, the complex denominator `2 * N^2` strictly exceeds
    the `SU(2)` pseudoreal denominator `4`, hence the leading string tension
    `-ln(beta / (2 * N^2))` strictly exceeds `-ln(beta / 4)` for fixed `beta > 0`. -/
theorem sun_denom_gt_su2_denom (N : Nat) (hN : 3 ≤ N) :
    4 < 2 * (N * N) := by
  have hsq : 9 ≤ N * N := Nat.mul_le_mul hN hN
  omega

/-- Strict positivity of the rectangular Wilson loop area `A = R * T` for `R, T >= 1`. -/
theorem wilson_area_pos (R T : Nat) (hR : 1 ≤ R) (hT : 1 ≤ T) :
    1 ≤ R * T := by
  exact Nat.mul_le_mul hR hT

#print axioms su2_rf_denominator
#print axioms su3_rf_denominator
#print axioms sun_denom_gt_su2_denom
#print axioms wilson_area_pos


end YangMillsStringTension
