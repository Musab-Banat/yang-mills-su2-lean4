/-!
# YangMillsCreutzBulk.lean

Standalone recycled Lean 4.36.0 lemmas formalizing the discrete geometry
behind interior bulk-cluster cancellation in the Creutz ratio `chi(R, T)`.

Pure Lean 4.36.0 (NO Mathlib, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).
STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
-/

namespace YangMillsCreutzBulk

/-- Exact area of the outer L-frame `A(R, T) \ A(R - 1, T - 1)`. -/
theorem creutz_lframe_area (R T : Int) :
    R * T - (R - 1) * (T - 1) = R + T - 1 := by
  have h1 : (R - 1) * (T - 1) = R * T - R - T + 1 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.one_mul, Int.mul_one, Int.one_mul]
    omega
  omega

/-- Any common interior bulk contribution `B` cancels identically in the
    discrete second difference `(B + A1) + (B + A2) - ((B + A3) + (B + A4))`. -/
theorem creutz_bulk_cancels_interior (B A1 A2 A3 A4 : Int) :
    (B + A1) + (B + A2) - ((B + A3) + (B + A4)) = (A1 + A2) - (A3 + A4) := by
  omega

/-- Manhattan graph distance `(R - x) + (T - y)` from a plaquette `(x, T)`
    to `(R, y)` is nonnegative whenever `x <= R` and `y <= T`. -/
theorem creutz_corner_distance_nonneg (R T x y : Int) (hx : x ≤ R) (hy : y ≤ T) :
    0 ≤ (R - x) + (T - y) := by
  omega

#print axioms creutz_lframe_area
#print axioms creutz_bulk_cancels_interior
#print axioms creutz_corner_distance_nonneg


end YangMillsCreutzBulk
