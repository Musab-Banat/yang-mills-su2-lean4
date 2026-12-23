/-!
# Yang–Mills Creutz Ratio Exact Perimeter & Corner Cancellation

Pure Core Lean 4.36.0 (zero imports, zero Mathlib).
Universal integer-domain proof that the rectangular Creutz ratio
  chi(I, J) = -(lnW(I, J) + lnW(I-1, J-1) - lnW(I, J-1) - lnW(I-1, J))
for an area + perimeter + corner Wilson loop log-amplitude
  lnW(R, T) = -sigma * (R * T) - 2 * mu * (R + T) + c
recovers the exact area-law string tension `sigma` independently of `mu`, `c`, `I`, and `J`,
plus an explicit counterexample showing that breaking rectangular balance fails cancellation.
-/

namespace YangMillsCreutzCancellation

/-- Log-amplitude model: area law `sigma`, perimeter law `2*mu`, corner constant `c`. -/
def lnW (sigma mu c R T : Int) : Int :=
  -sigma * (R * T) - 2 * mu * (R + T) + c

/-- Rectangular Creutz ratio on log-amplitudes. -/
def creutzRatio (sigma mu c I J : Int) : Int :=
  -(lnW sigma mu c I J + lnW sigma mu c (I - 1) (J - 1)
    - lnW sigma mu c I (J - 1) - lnW sigma mu c (I - 1) J)

/-- Pure Core bilinear identity: I*J + (I-1)*(J-1) - I*(J-1) - (I-1)*J = 1. -/
theorem rect_area_diff_eq_one (I J : Int) :
    I * J + (I - 1) * (J - 1) - I * (J - 1) - (I - 1) * J = 1 := by
  have h1 : I * J - I * (J - 1) = I := by
    rw [← Int.mul_sub]
    have hsub : J - (J - 1) = 1 := by omega
    rw [hsub, Int.mul_one]
  have h2 : (I - 1) * (J - 1) - (I - 1) * J = -(I - 1) := by
    rw [← Int.mul_sub]
    have hsub : (J - 1) - J = -1 := by omega
    rw [hsub, Int.mul_neg, Int.mul_one]
  omega

/-- Exact universal Creutz-ratio cancellation: recovers `sigma` for all `mu`, `c`, `I`, `J`. -/
theorem creutz_ratio_exact_cancellation (sigma mu c I J : Int) :
    creutzRatio sigma mu c I J = sigma := by
  unfold creutzRatio lnW
  have ha := rect_area_diff_eq_one I J
  have hperim : (I + J) + ((I - 1) + (J - 1)) - (I + (J - 1)) - ((I - 1) + J) = 0 := by
    omega
  have hp :
      2 * mu * (I + J) + 2 * mu * ((I - 1) + (J - 1))
        - 2 * mu * (I + (J - 1)) - 2 * mu * ((I - 1) + J) = 0 := by
    rw [← Int.mul_add, ← Int.mul_sub, ← Int.mul_sub, hperim, Int.mul_zero]
  have hs :
      sigma * (I * J) + sigma * ((I - 1) * (J - 1))
        - sigma * (I * (J - 1)) - sigma * ((I - 1) * J) = sigma := by
    rw [← Int.mul_add, ← Int.mul_sub, ← Int.mul_sub, ha, Int.mul_one]
  rw [Int.neg_mul, Int.neg_mul, Int.neg_mul, Int.neg_mul]
  omega

/-- Creutz ratio is strictly independent of the perimeter coefficient `mu`. -/
theorem creutz_ratio_independent_of_mu (sigma mu1 mu2 c I J : Int) :
    creutzRatio sigma mu1 c I J = creutzRatio sigma mu2 c I J := by
  rw [creutz_ratio_exact_cancellation, creutz_ratio_exact_cancellation]

/-- Creutz ratio is strictly independent of the corner/normalization constant `c`. -/
theorem creutz_ratio_independent_of_c (sigma mu c1 c2 I J : Int) :
    creutzRatio sigma mu c1 I J = creutzRatio sigma mu c2 I J := by
  rw [creutz_ratio_exact_cancellation, creutz_ratio_exact_cancellation]

/-- Adversarial counterexample: replacing `(I, J-1)` with `(I, J)` breaks cancellation
    (`sigma = 6, mu = 1, c = 0, I = 2, J = 2` yields `-8 ≠ 6`). -/
theorem creutz_bad_ratio_fails_perimeter :
    -(lnW 6 1 0 2 2 + lnW 6 1 0 1 1 - lnW 6 1 0 2 2 - lnW 6 1 0 1 2) ≠ 6 := by
  decide

#print axioms YangMillsCreutzCancellation.rect_area_diff_eq_one
#print axioms YangMillsCreutzCancellation.creutz_ratio_exact_cancellation
#print axioms YangMillsCreutzCancellation.creutz_ratio_independent_of_mu
#print axioms YangMillsCreutzCancellation.creutz_ratio_independent_of_c
#print axioms YangMillsCreutzCancellation.creutz_bad_ratio_fails_perimeter

end YangMillsCreutzCancellation
