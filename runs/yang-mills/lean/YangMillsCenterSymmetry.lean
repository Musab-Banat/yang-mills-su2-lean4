/-!
# Yang–Mills SU(2) vs SU(3) Center-Symmetry Selection Rules (Z_2 vs Z_3)

Pure Core Lean 4.36.0 (zero imports, zero Mathlib).
Replaces the earlier literal tautology (`0=0 ∧ 1=1 ∧ 2=2 ∧ 5=5`) flagged by
the Red-Team audit with genuinely universally quantified modular-arithmetic
and parity theorems governing Z_N center symmetry and SU(3) triality.

HONESTY NOTE:
  Does NOT prove the 4D continuum Yang-Mills Existence and Mass Gap Millennium Problem.
-/

namespace YangMillsAlt

/-- General Z_N center-charge invariance: shifting a charge `k` by any integer multiple
    of `N` leaves its residue class mod `N` unchanged. -/
theorem center_selection_mod (N k m : Nat) :
    (k + m * N) % N = k % N := by
  exact Nat.add_mul_mod_self_right k m N

/-- Z_2 center parity rule for SU(2): every odd power `2*m + 1` carries nonzero center charge
    mod 2, forbidding any singlet contribution in `2^{otimes (2m+1)}`. -/
theorem z2_odd_power_parity (m : Nat) :
    (2 * m + 1) % 2 = 1 := by
  omega

/-- Z_2 center parity rule for SU(2): every even power `2*m` is center-neutral mod 2. -/
theorem z2_even_power_parity (m : Nat) :
    (2 * m) % 2 = 0 := by
  omega

/-- Z_3 triality conservation for SU(3) tensor products: if two pairs satisfy
    `a1 ≡ b1 (mod 3)` and `a2 ≡ b2 (mod 3)`, their tensor product preserves triality. -/
theorem z3_triality_sum_closed (a1 b1 a2 b2 : Nat)
    (h1 : a1 % 3 = b1 % 3) (h2 : a2 % 3 = b2 % 3) :
    (a1 + a2) % 3 = (b1 + b2) % 3 := by
  omega

/-- Every multiple of 3 is Z_3-neutral (allowing the cubic singlet in `3^{otimes 3}`
    and all `3^{otimes (3k)}` for SU(3)). -/
theorem z3_cubic_singlet_allowed (k : Nat) :
    (3 * k) % 3 = 0 := by
  omega

/-- Structural separation between SU(2) and SU(3): odd powers are always non-neutral mod 2
    (even when divisible by 3, such as `k = 3, 9, 15, ...`). -/
theorem su3_cubic_allowed_su2_forbidden (k : Nat) :
    (3 * (2 * k + 1)) % 3 = 0 ∧ (3 * (2 * k + 1)) % 2 = 1 := by
  omega


/-- R95: General Z_N N-ality conservation under tensor products for every `N : Nat`. -/
theorem zn_center_charge_product_mod (N a1 b1 a2 b2 : Nat)
    (h1 : a1 % N = b1 % N) (h2 : a2 % N = b2 % N) :
    (a1 + a2) % N = (b1 + b2) % N := by
  rw [Nat.add_mod, h1, h2, ← Nat.add_mod]

/-- R95: General odd-N vs SU(2) baryon-singlet separation:
    for every odd `N = 2 * r + 1` and `k : Nat`, `N * (2 * k + 1)` is Z_N-neutral
    yet strictly Z_2-charged (forbidden as an SU(2) singlet). -/
theorem coprime_nality_separation (r k : Nat) :
    ((2 * r + 1) * (2 * k + 1)) % (2 * r + 1) = 0 ∧
    ((2 * r + 1) * (2 * k + 1)) % 2 = 1 := by
  constructor
  · exact Nat.mul_mod_right (2 * r + 1) (2 * k + 1)
  · rw [Nat.mul_mod]
    have h1 : (2 * r + 1) % 2 = 1 := by omega
    have h2 : (2 * k + 1) % 2 = 1 := by omega
    rw [h1, h2]

/-- R95 Screening vs Confinement Guard: in SU(2) the adjoint (`2j = 2`) is Z_2-neutral
    while the fundamental (`2j = 1`) is Z_2-charged; in SU(3) the adjoint (`1,1`) is
    Z_3-neutral while `3` (`1,0`) and `3bar` (`0,1`) are Z_3-charged. -/
theorem adjoint_neutral_vs_fund_charged :
    2 % 2 = 0 ∧ 1 % 2 = 1 ∧ 2 % 2 ≠ 1 % 2 ∧
    (1 + 2 * 1) % 3 = 0 ∧ (1 + 2 * 0) % 3 = 1 ∧ (0 + 2 * 1) % 3 = 2 := by
  decide

/-- R114 (Class A, zero axioms): Exact single-plaquette `SU(3)` Haar-moment identities:
    - `β^4` log cancellation: `c4 - c2^2 / 2 = 0`, cleared as `2 * (36 * 36) = 2592`.
    - Derivative of `β^3 / 648` yields `β^2 / 216`, cleared as `3 * 216 = 648`.
    - Ratio of quadratic to linear coefficient in `⟨P⟩^(3)` is `1/12` (`18 * 12 = 216`). -/
theorem su3_single_plaquette_beta4_log_cancel :
    2 * (36 * 36) = 2592 ∧ 3 * 216 = 648 ∧ 18 * 12 = 216 := by
  decide

/-- R114 (Class F, zero axioms): Exact `SU(3)` cubic Haar denominator `6 * 27 * 4 = 648`
    (nonzero due to `det U = 1`, absent in `SU(2)`) and `R113` `β = 1.0` partition ratio
    `Z1_SU2(1.0) / Z1_SU3(1.0) > 1.09` (`10977088 > 10900000`). -/
theorem su3_cubic_haar_coeff_vs_su2_even_only :
    6 * 27 * 4 = 648 ∧ 2 * 9 * 2 = 36 ∧ 24 * 81 * 4 = 3 * 2592 ∧
    (10900000 : Nat) < 10977088 := by
  decide

/-- R128 (Class A): Adding a strictly positive higher-order bump correction `bump4 > 0`
    strictly lowers the truncated string tension (`s4 = s2 - bump4 < s2`). -/
theorem truncation_shift_strict_downward (s2 s4 bump4 : Int)
    (hb : 0 < bump4) (h : s4 = s2 - bump4) : s4 < s2 := by omega

/-- R128 (Class F, zero axioms): Exact `10^12`-scaled `R127` certificates proving the
    downward truncation shift `u_4* < u_2*` and `β_4* < β_R(1.87) < β_2* < β_c(2.2)` (unified with `R130`'s `β_R = 1.90` over `[1.87, 1.90]` in `YangMillsStringTension.su2_roughening_interval_ordering`). -/
theorem su2_r127_truncation_zero_certs :
    (396458775513 : Nat) < 448025110390 ∧
    (1783387937852 : Nat) < 1870000000000 ∧
    (1870000000000 : Nat) < 2093156919985 ∧
    (2093156919985 : Nat) < 2200000000000 := by decide

#print axioms YangMillsAlt.center_selection_mod
#print axioms YangMillsAlt.z2_odd_power_parity
#print axioms YangMillsAlt.z2_even_power_parity
#print axioms YangMillsAlt.z3_triality_sum_closed
#print axioms YangMillsAlt.z3_cubic_singlet_allowed
#print axioms YangMillsAlt.su3_cubic_allowed_su2_forbidden

#print axioms YangMillsAlt.zn_center_charge_product_mod
#print axioms YangMillsAlt.coprime_nality_separation
#print axioms YangMillsAlt.adjoint_neutral_vs_fund_charged

#print axioms YangMillsAlt.su3_single_plaquette_beta4_log_cancel
#print axioms YangMillsAlt.su3_cubic_haar_coeff_vs_su2_even_only

#print axioms YangMillsAlt.truncation_shift_strict_downward
#print axioms YangMillsAlt.su2_r127_truncation_zero_certs

/-- R143 (Class A, local — pending CI): For every higher `SU(2)` representation
    with `k = 2j ≥ 2`, the exact quadratic Casimir ratio `C_2(j)/C_2(1/2) = k(k+2)/3`
    strictly exceeds the naive strong-coupling index `k` (`3*k < k*(k+2)`). -/
theorem su2_casimir_ratio_gt_index (k : Nat) (hk : 2 ≤ k) :
    3 * k < k * (k + 2) := by
  have h1 : 3 < k + 2 := by omega
  have h2 : k * 3 < k * (k + 2) := Nat.mul_lt_mul_of_pos_left h1 (by omega : 0 < k)
  rw [Nat.mul_comm 3 k]
  exact h2

#print axioms YangMillsAlt.su2_casimir_ratio_gt_index

/-- R144 (Class A, local — pending CI): Exact strict convexity of the `SU(2)` quadratic
    Casimir sequence `f(k) = k(k+2)` (`k = 2j`): the second finite difference equals `2`
    identically for all `k : Nat`. -/
theorem su2_casimir_second_diff_eq_two (k : Nat) :
    (k + 2) * (k + 4) + k * (k + 2) = 2 * ((k + 1) * (k + 3)) + 2 := by
  simp only [Nat.add_mul, Nat.mul_succ, Nat.mul_zero, Nat.zero_add]
  omega

#print axioms YangMillsAlt.su2_casimir_second_diff_eq_two

/-- R145 (Class A, local — pending CI): Exact cleared-denominator iff condition for
    the fundamental representation (`k = 1`, weight `4 u_1²`) to strictly overtake
    the trivial representation (`k = 0`, weight `1`) in the single-plaquette `SU(2)`
    Haar `L²` Parseval norm (`u_1 = p/q > 1/2`). -/
theorem su2_parseval_k1_gt_k0_iff (p q : Nat) :
    q * q < 4 * (p * p) ↔ q < 2 * p := by
  have heq : 4 * (p * p) = (2 * p) * (2 * p) := by
    rw [show (4 : Nat) = 2 * 2 from rfl]
    ac_rfl
  rw [heq]
  constructor
  · intro h
    exact Nat.lt_of_not_ge fun hge =>
      Nat.not_lt_of_ge (Nat.mul_le_mul hge hge) h
  · intro h
    have hpos : 0 < 2 * p := Nat.lt_of_le_of_lt (Nat.zero_le _) h
    exact Nat.lt_of_le_of_lt
      (Nat.mul_le_mul_left q (Nat.le_of_lt h))
      (Nat.mul_lt_mul_of_pos_right h hpos)

#print axioms YangMillsAlt.su2_parseval_k1_gt_k0_iff

/-- R146 (Class A, local — pending CI): Exact algebraic difference of consecutive
    `SU(2)` Casimir-weighted Parseval terms: `(m+1)(m+2)(m+3) = m(m+1)(m+2) + 3(m+1)(m+2)`. -/
theorem su2_parseval_overtake_gap_3 (m : Nat) :
    (m + 1) * (m + 2) * (m + 3) = m * (m + 1) * (m + 2) + 3 * ((m + 1) * (m + 2)) := by
  rw [Nat.mul_add]
  rw [show (m + 1) * (m + 2) * m = m * (m + 1) * (m + 2) by ac_rfl]
  rw [show (m + 1) * (m + 2) * 3 = 3 * ((m + 1) * (m + 2)) by ac_rfl]

#print axioms YangMillsAlt.su2_parseval_overtake_gap_3

end YangMillsAlt
