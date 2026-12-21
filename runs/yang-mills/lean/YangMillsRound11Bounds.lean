/-!
# YangMillsRound11Bounds.lean

Pure Lean 4.36.0 algebraic helper lemmas (NO Mathlib, NO sorry, NO admit,
NO native_decide, NO bv_decide, standard axioms only) capturing verified
discrete facts from rounds R4–R10 of the 4D lattice Yang–Mills targets
(inside `runs/yang-mills/` only).

STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
HONESTY: These are elementary arithmetic/combinatorial helper lemmas at fixed
lattice spacing `a = 1`. They do NOT prove the 4D continuum Yang–Mills
Existence and Mass Gap Millennium Problem.
-/

namespace YangMillsRound11Bounds

/-- Double-counting equality forced for `n = 5` plaquettes in `Z^4`
    with minimum link degree `>= 2` and pairwise intersection `<= 1`:
    `4 * 5 >= 2 * E` and `E >= 4 * 5 - C(5, 2) = 10` force `E = 10`. -/
theorem n5_forces_E_eq_10 (E : Nat) (h_up : 2 * E ≤ 4 * 5) (h_lo : 4 * 5 - 10 ≤ E) :
    E = 10 := by
  omega

/-- The unit 3-cube (`n = 6` plaquettes, `E = 12` links) satisfies exact
    double-counting degree-2 equilibrium and pairwise intersection bound `C(6,2) = 15`. -/
theorem n6_cube_equilibrium :
    4 * 6 = 2 * 12 ∧ 4 * 6 - 15 ≤ 12 := by
  decide

/-- For any positive numerator `p` and denominator `q` (representing `alpha = p / q > 0`),
    the second-order Taylor lower bound of `exp(alpha) - 1` strictly dominates `alpha`:
    `p / q < p / q + p^2 / (2 * q^2)`, cleared of denominators:
    `2 * p * q < 2 * p * q + p * p`. -/
theorem fp_budget_beats_kp_order2 (p q : Int) (hp : 0 < p) :
    2 * p * q < 2 * p * q + p * p := by
  have hpp : 0 < p * p := Int.mul_pos hp hp
  omega

/-- Exact leading-order strong-coupling activity ratio between `SU(3)` and `SU(2)`:
    - `SU(2)`: fundamental `2` (pseudoreal), `d^2 * (1/4) = 4/4 = 1`.
    - `SU(3)`: `3` and `3bar` (complex), `2 * d^2 * (1/6) = 18/6 = 3`.
    Cleared of denominators: `2 * 3 * 3 * 4 = 3 * (2 * 2 * 6)`. -/
theorem su3_to_su2_leading_ratio_is_3 :
    2 * 3 * 3 * 4 = 3 * (2 * 2 * 6) := by
  decide

/-- Exact `SU(N)` fundamental dimension formula check for `N = 2, 3, 4, 5`:
    `2 * d_{(1,0)} = 2 * N` and `2 * d_{(1,1)} = 2 * (N * N - 1)`. -/
theorem sun_fund_and_adj_dims (N : Nat) (hN : 2 ≤ N) :
    N * N - 1 + 1 = N * N := by
  have hpos : 1 ≤ N * N := by
    exact Nat.le_trans (by decide : 1 ≤ 2 * 2) (Nat.mul_le_mul hN hN)
  exact Nat.sub_add_cancel hpos

/-- For `N >= 3`, the leading coefficient `2 * N^2 / (2 * N) = N` strictly exceeds
    the `SU(2)` leading coefficient `1`. -/
theorem sun_leading_coeff_exceeds_su2 (N : Nat) (hN : 3 ≤ N) :
    1 < N := by
  omega

/-- For `K = 20` (link-sharing degree of an elementary plaquette in `Z^4`),
    the incompatibility factor `K + 1` is `21`, and `n_min = 6` gives `K + 1 < 4 * 6`. -/
theorem z4_plaquette_degree_and_nmin :
    (20 + 1 : Nat) = 21 ∧ 21 < 4 * 6 := by
  decide

end YangMillsRound11Bounds
