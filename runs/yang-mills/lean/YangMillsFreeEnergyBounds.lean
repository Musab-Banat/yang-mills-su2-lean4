/-!
# YangMillsFreeEnergyBounds.lean
Standalone Lean 4.36.0 verification (zero imports, zero Mathlib,
0 sorry / 0 admit / 0 native_decide / 0 bv_decide, standard axioms only).

Formalizes exact cleared-denominator integer identities behind the verified
R27–R29 strong-coupling SU(2) free-energy, plaquette variance, and universal
two-loop asymptotic-freedom exponent:
  1. ln c_0(beta) = beta^2 / 8 - beta^4 / 384 + ...
     (self-caught R28 error #13: 1/192 - (1/2)*(1/64) = -1/384, NOT -1/192).
  2. Leading variance positivity: 1/4 - beta^2 / 32 > 0 for 0 <= beta = n/10 <= 2.8.
  3. Universal two-loop exponent: beta_1 / (2 * beta_0^2) = 51 / 121.
  4. Single-plaquette derivative check: d/db (-beta^4/384) = -beta^3/96,
     d/db (-beta^3/96) = -beta^2/32.

HONESTY NOTE:
  Does NOT prove the 4D continuum Yang-Mills Existence and Mass Gap Millennium Problem.
-/

namespace YangMillsFreeEnergyBounds

/-- Exact cleared-denominator identity for the O(beta^4) free-energy coefficient:
    1/192 - 1/128 = -1/384  <=>  384 * (128 - 192) = -(192 * 128). -/
theorem su2_f_coeff_4_exact : (384 : Int) * (128 - 192) = -(192 * 128) := by
  decide

/-- First derivative check on O(beta^4) -> O(beta^3): 4 / 384 = 1 / 96. -/
theorem su2_u_coeff_3_from_f : (4 : Nat) * 96 = 384 := by
  decide

/-- Second derivative check on O(beta^3) -> O(beta^2): 3 / 96 = 1 / 32. -/
theorem su2_var_coeff_2_from_u : (3 : Nat) * 32 = 96 := by
  decide

/-- Leading variance 1/4 - (n/10)^2 / 32 > 0 <=> 800 > n^2, holds for all n <= 28. -/
theorem su2_var_leading_positive (n : Nat) (hn : n ≤ 28) : n * n < 800 := by
  have h1 : n * n ≤ 28 * 28 := Nat.mul_le_mul hn hn
  have h2 : 28 * 28 < 800 := by decide
  exact Nat.lt_of_le_of_lt h1 h2

/-- Universal two-loop asymptotic-freedom exponent beta_1 / (2 * beta_0^2) = 51 / 121.
    Cleared denominator from (34/3) / (2 * (11/3)^2) = 51 / 121. -/
theorem su2_two_loop_exponent_exact : (34 : Nat) * 9 * 121 = 2 * 3 * 121 * 51 := by
  decide

#print axioms su2_f_coeff_4_exact
#print axioms su2_u_coeff_3_from_f
#print axioms su2_var_coeff_2_from_u
#print axioms su2_var_leading_positive
#print axioms su2_two_loop_exponent_exact

end YangMillsFreeEnergyBounds
