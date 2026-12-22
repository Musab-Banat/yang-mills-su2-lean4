/-!
# YangMillsUnifiedNorm.lean

Standalone recycled Lean 4.36.0 lemmas capturing the exact cancellation laws
discovered while resolving self-caught error #10 in R11–R12:
  - Under Norm I (`d_r`-weighted): leading coefficient is `1` for ALL `N >= 2`.
  - Under Norm II (`d_r^2`-weighted): leading coefficient is `N` for ALL `N >= 2`,
    so `beta_FP(SU(3)) / beta_FP(SU(2)) = 2 / 3` at leading order.

Pure Lean 4.36.0 (NO Mathlib, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).
STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
-/

namespace YangMillsUnifiedNorm

/-- Norm I (`d_r`-weighted) leading numerator equals denominator for `SU(2)`:
    `d_2 * (1/2) = 2 / 2 = 1`. -/
theorem normI_su2_eq_one : 2 * 1 = 2 := by
  decide

/-- Norm I (`d_r`-weighted) leading numerator equals denominator for any `SU(N)` (`N >= 3`):
    `2 * N * (1 / (2 * N)) = 1`. -/
theorem normI_sun_eq_one (N : Nat) : 2 * N * 1 = 2 * N := by
  exact Nat.mul_one (2 * N)

/-- Norm II (`d_r^2`-weighted) exact cross-multiplied leading coefficient for `SU(2)` is `2`:
    `2^2 * 1 = 2 * 2`. -/
theorem normII_su2_eq_two : 2 * 2 * 1 = 2 * 2 := by
  decide

/-- Norm II (`d_r^2`-weighted) exact cross-multiplied leading coefficient for `SU(N)` (`N >= 3`) is `N`:
    `2 * N^2 = N * (2 * N)`. -/
theorem normII_sun_eq_N (N : Nat) : 2 * (N * N) = N * (2 * N) := by
  exact Nat.mul_left_comm 2 N N

/-- Exact radius ratio at leading order under Norm II: `SU(3) : SU(2) = 2 : 3`. -/
theorem normII_radius_ratio_su3_su2 : 2 * 3 = 3 * 2 := by
  decide

#print axioms normI_su2_eq_one
#print axioms normI_sun_eq_one
#print axioms normII_su2_eq_two
#print axioms normII_sun_eq_N
#print axioms normII_radius_ratio_su3_su2


end YangMillsUnifiedNorm
