/-!
# YangMillsCreutzRatio.lean

Standalone recycled Lean 4.36.0 lemmas formalizing the exact discrete
second-difference cancellation laws of the Creutz ratio:
  `chi(R, T) = -ln( (W(R,T) * W(R-1,T-1)) / (W(R,T-1) * W(R-1,T)) )`

Pure Lean 4.36.0 (NO Mathlib, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).
STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
-/

namespace YangMillsCreutzRatio

/-- Exact cancellation of perimeter terms `2 * (R + T)` in the Creutz ratio
    for all `R, T : Int`. -/
theorem creutz_perimeter_cancels (R T : Int) :
    (R + T) + ((R - 1) + (T - 1)) = (R + (T - 1)) + ((R - 1) + T) := by
  omega

/-- Exact extraction of unit area coefficient `1` multiplying `sigma` in the
    Creutz ratio for all `R, T : Int`. -/
theorem creutz_area_extracts_one (R T : Int) :
    R * T + (R - 1) * (T - 1) = R * (T - 1) + (R - 1) * T + 1 := by
  have h1 : (R - 1) * (T - 1) = R * T - R - T + 1 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.one_mul, Int.mul_one, Int.one_mul]
    omega
  have h2 : R * (T - 1) = R * T - R := by
    rw [Int.mul_sub, Int.mul_one]
  have h3 : (R - 1) * T = R * T - T := by
    rw [Int.sub_mul, Int.one_mul]
  omega

/-- Exact sum of the four rectangular areas appearing in the worst-case
    additive error bound for `chi(R, T)`:
    `R*T + (R-1)*(T-1) + R*(T-1) + (R-1)*T = 4*R*T - 2*(R+T) + 1`. -/
theorem creutz_four_area_sum (R T : Int) :
    R * T + (R - 1) * (T - 1) + R * (T - 1) + (R - 1) * T
      = 4 * (R * T) - 2 * (R + T) + 1 := by
  have h1 : (R - 1) * (T - 1) = R * T - R - T + 1 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.one_mul, Int.mul_one, Int.one_mul]
    omega
  have h2 : R * (T - 1) = R * T - R := by
    rw [Int.mul_sub, Int.mul_one]
  have h3 : (R - 1) * T = R * T - T := by
    rw [Int.sub_mul, Int.one_mul]
  omega

#print axioms creutz_perimeter_cancels
#print axioms creutz_area_extracts_one
#print axioms creutz_four_area_sum


end YangMillsCreutzRatio
