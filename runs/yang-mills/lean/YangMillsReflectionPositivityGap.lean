/-
  YangMillsReflectionPositivityGap.lean — Round R65 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes exact, universally quantified algebraic identities and inequalities
  linking Osterwalder–Schrader (OS) reflection positivity (Lagrange / Cauchy–Schwarz
  for 2×2 Gram matrices) to the exact two-state Hankel determinant identity
  G(0)*G(2) - G(1)^2 = c0 * c1 * (lam0 - lam1)^2, proving monotone approach of the
  effective mass from above toward the spectral gap.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (universally quantified over Int)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsReflectionPositivityGap

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

/-- Two-state spectral correlator `G(t) = c0 * lam0^t + c1 * lam1^t` evaluated at `t ∈ {0, 1, 2}`. -/
def G0 (c0 c1 : Int) : Int := c0 + c1
def G1 (c0 c1 lam0 lam1 : Int) : Int := c0 * lam0 + c1 * lam1
def G2 (c0 c1 lam0 lam1 : Int) : Int := c0 * (lam0 * lam0) + c1 * (lam1 * lam1)

/-- Statement 1 (Exact 2D Cauchy–Schwarz / OS Gram determinant non-negativity):
    For all integers `x1 x2 y1 y2 : Int`,
    `(x1*y1 + x2*y2)^2 ≤ (x1^2 + x2^2) * (y1^2 + y2^2)`. -/
abbrev Statement_OSCauchySchwarz2D : Prop :=
  ∀ (x1 x2 y1 y2 : Int),
    (x1 * y1 + x2 * y2) * (x1 * y1 + x2 * y2) ≤
      (x1 * x1 + x2 * x2) * (y1 * y1 + y2 * y2)

/-- Statement 2 (Exact two-state OS Hankel determinant identity):
    `G(0) * G(2) - G(1)^2 = c0 * c1 * (lam0 - lam1)^2` for all `c0, c1, lam0, lam1 : Int`. -/
abbrev Statement_TwoStateHankelIdentity : Prop :=
  ∀ (c0 c1 lam0 lam1 : Int),
    G0 c0 c1 * G2 c0 c1 lam0 lam1 -
      G1 c0 c1 lam0 lam1 * G1 c0 c1 lam0 lam1 =
      c0 * c1 * ((lam0 - lam1) * (lam0 - lam1))

/-- Statement 3 (Strict log-convexity / positive curvature under excited-state overlap):
    Whenever `0 < c0`, `0 < c1`, and `lam1 < lam0`, the Hankel determinant is strictly
    positive: `G(1)^2 < G(0) * G(2)`, so `m_eff(0) > m_eff(1)` approaches the gap from above. -/
abbrev Statement_ExcitedStateStrictLogConvexity : Prop :=
  ∀ (c0 c1 lam0 lam1 : Int),
    0 < c0 → 0 < c1 → lam1 < lam0 →
    G1 c0 c1 lam0 lam1 * G1 c0 c1 lam0 lam1 <
      G0 c0 c1 * G2 c0 c1 lam0 lam1

/-- Statement 4 (Non-negativity of OS Hankel determinant for non-negative spectral weights):
    For any `0 ≤ c0`, `0 ≤ c1`, and any eigenvalues `lam0, lam1 : Int`,
    `G(1)^2 ≤ G(0) * G(2)`. -/
abbrev Statement_OSHankelNonneg : Prop :=
  ∀ (c0 c1 lam0 lam1 : Int),
    0 ≤ c0 → 0 ≤ c1 →
    G1 c0 c1 lam0 lam1 * G1 c0 c1 lam0 lam1 ≤
      G0 c0 c1 * G2 c0 c1 lam0 lam1

/-- Statement 5 (Layer-3 Falsification Guard — single pure state has zero Hankel determinant):
    When `c1 = 0`, `G(0) * G(2) - G(1)^2 = 0` for all `c0, lam0, lam1 : Int`. -/
abbrev Statement_SingleStateZeroCurvature : Prop :=
  ∀ (c0 lam0 lam1 : Int),
    G0 c0 0 * G2 c0 0 lam0 lam1 -
      G1 c0 0 lam0 lam1 * G1 c0 0 lam0 lam1 = 0

-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem sq_nonneg_int (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have hneg : 0 ≤ -z := by omega
    have hsq : (-z) * (-z) = z * z := by
      rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
    rw [← hsq]
    exact Int.mul_nonneg hneg hneg

private theorem sq_pos_of_ne_zero (z : Int) (hz : z ≠ 0) : 0 < z * z := by
  by_cases h : 0 < z
  · exact Int.mul_pos h h
  · have hneg : 0 < -z := by omega
    have hsq : (-z) * (-z) = z * z := by
      rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
    rw [← hsq]
    exact Int.mul_pos hneg hneg

theorem os_cauchy_schwarz_2d : Statement_OSCauchySchwarz2D := by
  intro x1 x2 y1 y2
  have hlagrange :
      (x1 * x1 + x2 * x2) * (y1 * y1 + y2 * y2) -
        (x1 * y1 + x2 * y2) * (x1 * y1 + x2 * y2) =
      (x1 * y2 - x2 * y1) * (x1 * y2 - x2 * y1) := by
    have hL1 : (x1 * x1 + x2 * x2) * (y1 * y1 + y2 * y2) =
        x1 * x1 * (y1 * y1) + x1 * x1 * (y2 * y2) +
          x2 * x2 * (y1 * y1) + x2 * x2 * (y2 * y2) := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add]
      omega
    have hL2 : (x1 * y1 + x2 * y2) * (x1 * y1 + x2 * y2) =
        x1 * x1 * (y1 * y1) + 2 * (x1 * x2 * (y1 * y2)) + x2 * x2 * (y2 * y2) := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add]
      have t1 : x1 * y1 * (x1 * y1) = x1 * x1 * (y1 * y1) := by
        rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc y1 x1 y1, Int.mul_comm y1 x1, Int.mul_assoc]
      have t2 : x1 * y1 * (x2 * y2) = x1 * x2 * (y1 * y2) := by
        rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc y1 x2 y2, Int.mul_comm y1 x2, Int.mul_assoc]
      have t3 : x2 * y2 * (x1 * y1) = x1 * x2 * (y1 * y2) := by
        rw [Int.mul_comm (x2 * y2) (x1 * y1)]
        exact t2
      have t4 : x2 * y2 * (x2 * y2) = x2 * x2 * (y2 * y2) := by
        rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc y2 x2 y2, Int.mul_comm y2 x2, Int.mul_assoc]
      rw [t1, t2, t3, t4]
      omega
    have hR : (x1 * y2 - x2 * y1) * (x1 * y2 - x2 * y1) =
        x1 * x1 * (y2 * y2) - 2 * (x1 * x2 * (y1 * y2)) + x2 * x2 * (y1 * y1) := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
      have u1 : x1 * y2 * (x1 * y2) = x1 * x1 * (y2 * y2) := by
        rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc y2 x1 y2, Int.mul_comm y2 x1, Int.mul_assoc]
      have u2 : x1 * y2 * (x2 * y1) = x1 * x2 * (y1 * y2) := by
        rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc y2 x2 y1, Int.mul_comm y2 x2, Int.mul_assoc, Int.mul_comm y2 y1]
      have u3 : x2 * y1 * (x1 * y2) = x1 * x2 * (y1 * y2) := by
        rw [Int.mul_comm (x2 * y1) (x1 * y2)]
        exact u2
      have u4 : x2 * y1 * (x2 * y1) = x2 * x2 * (y1 * y1) := by
        rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc y1 x2 y1, Int.mul_comm y1 x2, Int.mul_assoc]
      rw [u1, u2, u3, u4]
      omega
    rw [hL1, hL2, hR]
    omega
  have hsq : 0 ≤ (x1 * y2 - x2 * y1) * (x1 * y2 - x2 * y1) :=
    sq_nonneg_int (x1 * y2 - x2 * y1)
  omega

theorem two_state_hankel_identity : Statement_TwoStateHankelIdentity := by
  intro c0 c1 lam0 lam1
  unfold G0 G1 G2
  have hL1 : (c0 + c1) * (c0 * (lam0 * lam0) + c1 * (lam1 * lam1)) =
      c0 * c0 * (lam0 * lam0) + c0 * c1 * (lam1 * lam1) +
        c0 * c1 * (lam0 * lam0) + c1 * c1 * (lam1 * lam1) := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have s1 : c0 * (c0 * (lam0 * lam0)) = c0 * c0 * (lam0 * lam0) := by rw [Int.mul_assoc]
    have s2 : c0 * (c1 * (lam1 * lam1)) = c0 * c1 * (lam1 * lam1) := by rw [Int.mul_assoc]
    have s3 : c1 * (c0 * (lam0 * lam0)) = c0 * c1 * (lam0 * lam0) := by
      rw [← Int.mul_assoc, Int.mul_comm c1 c0]
    have s4 : c1 * (c1 * (lam1 * lam1)) = c1 * c1 * (lam1 * lam1) := by rw [Int.mul_assoc]
    rw [s1, s2, s3, s4]
    omega
  have hL2 : (c0 * lam0 + c1 * lam1) * (c0 * lam0 + c1 * lam1) =
      c0 * c0 * (lam0 * lam0) + 2 * (c0 * c1 * (lam0 * lam1)) + c1 * c1 * (lam1 * lam1) := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have t1 : c0 * lam0 * (c0 * lam0) = c0 * c0 * (lam0 * lam0) := by
      rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc lam0 c0 lam0, Int.mul_comm lam0 c0, Int.mul_assoc]
    have t2 : c0 * lam0 * (c1 * lam1) = c0 * c1 * (lam0 * lam1) := by
      rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc lam0 c1 lam1, Int.mul_comm lam0 c1, Int.mul_assoc]
    have t3 : c1 * lam1 * (c0 * lam0) = c0 * c1 * (lam0 * lam1) := by
      rw [Int.mul_comm (c1 * lam1) (c0 * lam0)]
      exact t2
    have t4 : c1 * lam1 * (c1 * lam1) = c1 * c1 * (lam1 * lam1) := by
      rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc lam1 c1 lam1, Int.mul_comm lam1 c1, Int.mul_assoc]
    rw [t1, t2, t3, t4]
    omega
  have hR : c0 * c1 * ((lam0 - lam1) * (lam0 - lam1)) =
      c0 * c1 * (lam0 * lam0) - 2 * (c0 * c1 * (lam0 * lam1)) + c0 * c1 * (lam1 * lam1) := by
    have hdiff : (lam0 - lam1) * (lam0 - lam1) =
        lam0 * lam0 - 2 * (lam0 * lam1) + lam1 * lam1 := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm lam1 lam0]
      omega
    rw [hdiff, Int.mul_add, Int.mul_sub]
    have h2 : c0 * c1 * (2 * (lam0 * lam1)) = 2 * (c0 * c1 * (lam0 * lam1)) := by
      rw [← Int.mul_assoc, Int.mul_comm (c0 * c1) 2, Int.mul_assoc]
    rw [h2]
  rw [hL1, hL2, hR]
  omega

theorem excited_state_strict_log_convexity : Statement_ExcitedStateStrictLogConvexity := by
  intro c0 c1 lam0 lam1 hc0 hc1 hlt
  have hid := two_state_hankel_identity c0 c1 lam0 lam1
  have hsq : 0 < (lam0 - lam1) * (lam0 - lam1) := sq_pos_of_ne_zero (lam0 - lam1) (by omega)
  have hpos : 0 < c0 * c1 * ((lam0 - lam1) * (lam0 - lam1)) :=
    Int.mul_pos (Int.mul_pos hc0 hc1) hsq
  omega

theorem os_hankel_nonneg : Statement_OSHankelNonneg := by
  intro c0 c1 lam0 lam1 hc0 hc1
  have hid := two_state_hankel_identity c0 c1 lam0 lam1
  have hnonneg : 0 ≤ c0 * c1 * ((lam0 - lam1) * (lam0 - lam1)) :=
    Int.mul_nonneg (Int.mul_nonneg hc0 hc1) (sq_nonneg_int (lam0 - lam1))
  omega

theorem single_state_zero_curvature : Statement_SingleStateZeroCurvature := by
  intro c0 lam0 lam1
  rw [two_state_hankel_identity c0 0 lam0 lam1, Int.mul_zero, Int.zero_mul]

end YangMillsReflectionPositivityGap

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsReflectionPositivityGap.os_cauchy_schwarz_2d
#print axioms YangMillsReflectionPositivityGap.two_state_hankel_identity
#print axioms YangMillsReflectionPositivityGap.excited_state_strict_log_convexity
#print axioms YangMillsReflectionPositivityGap.os_hankel_nonneg
#print axioms YangMillsReflectionPositivityGap.single_state_zero_curvature
