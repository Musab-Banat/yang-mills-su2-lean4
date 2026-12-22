/-!
# YangMillsGramRP.lean
Standalone Lean 4.36.0 formalization of non-diagonal Osterwalder-Schrader
reflection-positivity Gram-matrix certificates (2x2 and 3x3 with strictly
non-zero off-diagonal entries), directly addressing Red-Team Obstruction #2
(never test diagonal matrices only for reflection positivity).
Zero imports, zero Mathlib, 0 sorry / 0 admit / 0 native_decide / 0 bv_decide,
standard axioms only.

HONESTY NOTE:
  Does NOT prove the 4D continuum Yang-Mills Existence and Mass Gap Millennium Problem.
-/

namespace YangMillsGramRP

private theorem sq_nonneg_int (z : Int) : 0 ≤ z * z := by
  if h : 0 ≤ z then
    exact Int.mul_nonneg h h
  else
    have hneg : 0 ≤ -z := by omega
    have hmul : 0 ≤ (-z) * (-z) := Int.mul_nonneg hneg hneg
    rw [Int.neg_mul_neg] at hmul
    exact hmul

/-- Exact sum-of-squares factorization for the non-diagonal 2x2 Gram matrix `[[2, 1], [1, 2]]`. -/
theorem gram2x2_factorized_identity (x y : Int) :
    2 * (x * x) + 2 * (x * y) + 2 * (y * y) = (x + y) * (x + y) + x * x + y * y := by
  rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm y x]
  omega

/-- Reflection positivity (PSD) of the non-diagonal 2x2 Gram matrix `[[2, 1], [1, 2]]`. -/
theorem gram2x2_nondiag_psd (x y : Int) :
    0 ≤ 2 * (x * x) + 2 * (x * y) + 2 * (y * y) := by
  rw [gram2x2_factorized_identity]
  have h1 : 0 ≤ (x + y) * (x + y) := sq_nonneg_int (x + y)
  have h2 : 0 ≤ x * x := sq_nonneg_int x
  have h3 : 0 ≤ y * y := sq_nonneg_int y
  omega

/-- Exact expanded form for the non-diagonal 3x3 Gram matrix `[[2, 1, 1], [1, 2, 1], [1, 1, 2]]`. -/
theorem gram3x3_expanded_eq (x y z : Int) :
    (x + y) * (x + y) + (y + z) * (y + z) + (x + z) * (x + z) =
      2 * (x * x + y * y + z * z) + 2 * (x * y + y * z + x * z) := by
  have hxy : (x + y) * (x + y) = x * x + 2 * (x * y) + y * y := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm y x]
    omega
  have hyz : (y + z) * (y + z) = y * y + 2 * (y * z) + z * z := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm z y]
    omega
  have hxz : (x + z) * (x + z) = x * x + 2 * (x * z) + z * z := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm z x]
    omega
  rw [hxy, hyz, hxz]
  omega

/-- Reflection positivity (PSD) of the non-diagonal 3x3 Gram matrix `[[2, 1, 1], [1, 2, 1], [1, 1, 2]]`. -/
theorem gram3x3_nondiag_psd (x y z : Int) :
    0 ≤ 2 * (x * x + y * y + z * z) + 2 * (x * y + y * z + x * z) := by
  rw [← gram3x3_expanded_eq]
  have h1 : 0 ≤ (x + y) * (x + y) := sq_nonneg_int (x + y)
  have h2 : 0 ≤ (y + z) * (y + z) := sq_nonneg_int (y + z)
  have h3 : 0 ≤ (x + z) * (x + z) := sq_nonneg_int (x + z)
  omega

/-- Self-adversarial counterexample: non-diagonal `[[1, 2], [2, 1]]` violates RP at `(1, -1)`. -/
theorem gram2x2_indef_counterexample :
    (1 * (1 * 1) + 4 * (1 * (-1)) + 1 * ((-1) * (-1)) : Int) = -2 ∧ (-2 : Int) < 0 := by
  decide

#print axioms gram2x2_factorized_identity
#print axioms gram2x2_nondiag_psd
#print axioms gram3x3_expanded_eq
#print axioms gram3x3_nondiag_psd
#print axioms gram2x2_indef_counterexample

end YangMillsGramRP
