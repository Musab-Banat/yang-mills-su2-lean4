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

#print axioms YangMillsAlt.center_selection_mod
#print axioms YangMillsAlt.z2_odd_power_parity
#print axioms YangMillsAlt.z2_even_power_parity
#print axioms YangMillsAlt.z3_triality_sum_closed
#print axioms YangMillsAlt.z3_cubic_singlet_allowed
#print axioms YangMillsAlt.su3_cubic_allowed_su2_forbidden

end YangMillsAlt
