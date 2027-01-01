/-
  YangMillsSpectralFilter3State.lean — Round R66 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It generalizes YangMillsReflectionPositivityGap.lean (R65) to a three-state
  spectral correlator G(t) = c0*lam0^t + c1*lam1^t + c2*lam2^t, proving the exact
  pairwise Vandermonde/Lagrange Hankel determinant identity and monotonicity of
  effective-mass curvature under adding higher excited states.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (universally quantified over Int)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsSpectralFilter3State

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

def G0 (c0 c1 c2 : Int) : Int := c0 + c1 + c2
def G1 (c0 c1 c2 l0 l1 l2 : Int) : Int := c0 * l0 + c1 * l1 + c2 * l2
def G2 (c0 c1 c2 l0 l1 l2 : Int) : Int :=
  c0 * (l0 * l0) + c1 * (l1 * l1) + c2 * (l2 * l2)

def pairTerm (ca cb la lb : Int) : Int :=
  ca * cb * ((la - lb) * (la - lb))

/-- Statement 1 (Exact 3-state OS Hankel determinant identity):
    `G(0)*G(2) - G(1)^2 = ∑_{i<j} c_i c_j (l_i - l_j)^2` for all integer weights and eigenvalues. -/
abbrev Statement_ThreeStateHankelIdentity : Prop :=
  ∀ (c0 c1 c2 l0 l1 l2 : Int),
    G0 c0 c1 c2 * G2 c0 c1 c2 l0 l1 l2 -
      G1 c0 c1 c2 l0 l1 l2 * G1 c0 c1 c2 l0 l1 l2 =
      pairTerm c0 c1 l0 l1 + pairTerm c0 c2 l0 l2 + pairTerm c1 c2 l1 l2

/-- Statement 2 (Non-negativity of 3-state OS Hankel determinant for non-negative weights). -/
abbrev Statement_ThreeStateHankelNonneg : Prop :=
  ∀ (c0 c1 c2 l0 l1 l2 : Int),
    0 ≤ c0 → 0 ≤ c1 → 0 ≤ c2 →
    G1 c0 c1 c2 l0 l1 l2 * G1 c0 c1 c2 l0 l1 l2 ≤
      G0 c0 c1 c2 * G2 c0 c1 c2 l0 l1 l2

/-- Statement 3 (Strict log-convexity whenever at least one pair has distinct eigenvalues). -/
abbrev Statement_ThreeStateStrictLogConvexity : Prop :=
  ∀ (c0 c1 c2 l0 l1 l2 : Int),
    0 < c0 → 0 < c1 → 0 ≤ c2 → l1 < l0 →
    G1 c0 c1 c2 l0 l1 l2 * G1 c0 c1 c2 l0 l1 l2 <
      G0 c0 c1 c2 * G2 c0 c1 c2 l0 l1 l2

/-- Statement 4 (Monotonicity under adding a 3rd non-negative excited state):
    The 3-state Hankel determinant always dominates the 2-state `(c0, c1)` term. -/
abbrev Statement_ThreeStateDominatesTwoState : Prop :=
  ∀ (c0 c1 c2 l0 l1 l2 : Int),
    0 ≤ c0 → 0 ≤ c1 → 0 ≤ c2 →
    pairTerm c0 c1 l0 l1 ≤
      G0 c0 c1 c2 * G2 c0 c1 c2 l0 l1 l2 -
        G1 c0 c1 c2 l0 l1 l2 * G1 c0 c1 c2 l0 l1 l2

/-- Statement 5 (Layer-3 Falsification Guard — degenerate spectrum gives zero curvature):
    When `l0 = l1 = l2 = l`, `G(0)*G(2) - G(1)^2 = 0` for all weights `c0, c1, c2`. -/
abbrev Statement_DegenerateSpectrumZeroCurvature : Prop :=
  ∀ (c0 c1 c2 l : Int),
    G0 c0 c1 c2 * G2 c0 c1 c2 l l l -
      G1 c0 c1 c2 l l l * G1 c0 c1 c2 l l l = 0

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

private theorem pairTerm_expand (ca cb la lb : Int) :
    pairTerm ca cb la lb =
      ca * cb * (la * la) + ca * cb * (lb * lb) - 2 * (ca * cb * (la * lb)) := by
  unfold pairTerm
  have hdiff : (la - lb) * (la - lb) = la * la - 2 * (la * lb) + lb * lb := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm lb la]
    omega
  rw [hdiff, Int.mul_add, Int.mul_sub]
  have h2 : ca * cb * (2 * (la * lb)) = 2 * (ca * cb * (la * lb)) := by
    rw [← Int.mul_assoc, Int.mul_comm (ca * cb) 2, Int.mul_assoc]
  rw [h2]
  omega

private theorem pairTerm_nonneg (ca cb la lb : Int) (ha : 0 ≤ ca) (hb : 0 ≤ cb) :
    0 ≤ pairTerm ca cb la lb :=
  Int.mul_nonneg (Int.mul_nonneg ha hb) (sq_nonneg_int (la - lb))

private theorem mul_pair_sq (ca cb la lb : Int) :
    ca * la * (cb * lb) = ca * cb * (la * lb) := by
  rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc la cb lb, Int.mul_comm la cb, Int.mul_assoc]

private theorem mul_pair_left (ca cb lb : Int) :
    ca * (cb * (lb * lb)) = ca * cb * (lb * lb) := by
  rw [Int.mul_assoc]

theorem three_state_hankel_identity : Statement_ThreeStateHankelIdentity := by
  intro c0 c1 c2 l0 l1 l2
  unfold G0 G1 G2
  have hA : (c0 + c1 + c2) * (c0 * (l0 * l0) + c1 * (l1 * l1) + c2 * (l2 * l2)) =
      c0 * c0 * (l0 * l0) + c1 * c1 * (l1 * l1) + c2 * c2 * (l2 * l2) +
        (c0 * c1 * (l0 * l0) + c0 * c1 * (l1 * l1)) +
        (c0 * c2 * (l0 * l0) + c0 * c2 * (l2 * l2)) +
        (c1 * c2 * (l1 * l1) + c1 * c2 * (l2 * l2)) := by
    rw [Int.add_mul, Int.add_mul,
        Int.mul_add, Int.mul_add,
        Int.mul_add, Int.mul_add,
        Int.mul_add, Int.mul_add]
    rw [mul_pair_left c0 c0 l0, mul_pair_left c0 c1 l1, mul_pair_left c0 c2 l2,
        mul_pair_left c1 c0 l0, mul_pair_left c1 c1 l1, mul_pair_left c1 c2 l2,
        mul_pair_left c2 c0 l0, mul_pair_left c2 c1 l1, mul_pair_left c2 c2 l2]
    rw [Int.mul_comm c1 c0, Int.mul_comm c2 c0, Int.mul_comm c2 c1]
    omega
  have hB : (c0 * l0 + c1 * l1 + c2 * l2) * (c0 * l0 + c1 * l1 + c2 * l2) =
      c0 * c0 * (l0 * l0) + c1 * c1 * (l1 * l1) + c2 * c2 * (l2 * l2) +
        2 * (c0 * c1 * (l0 * l1)) +
        2 * (c0 * c2 * (l0 * l2)) +
        2 * (c1 * c2 * (l1 * l2)) := by
    rw [Int.add_mul, Int.add_mul,
        Int.mul_add, Int.mul_add,
        Int.mul_add, Int.mul_add,
        Int.mul_add, Int.mul_add]
    rw [mul_pair_sq c0 c0 l0 l0, mul_pair_sq c0 c1 l0 l1, mul_pair_sq c0 c2 l0 l2,
        mul_pair_sq c1 c0 l1 l0, mul_pair_sq c1 c1 l1 l1, mul_pair_sq c1 c2 l1 l2,
        mul_pair_sq c2 c0 l2 l0, mul_pair_sq c2 c1 l2 l1, mul_pair_sq c2 c2 l2 l2]
    rw [Int.mul_comm c1 c0, Int.mul_comm l1 l0,
        Int.mul_comm c2 c0, Int.mul_comm l2 l0,
        Int.mul_comm c2 c1, Int.mul_comm l2 l1]
    omega
  rw [hA, hB,
      pairTerm_expand c0 c1 l0 l1,
      pairTerm_expand c0 c2 l0 l2,
      pairTerm_expand c1 c2 l1 l2]
  omega

theorem three_state_hankel_nonneg : Statement_ThreeStateHankelNonneg := by
  intro c0 c1 c2 l0 l1 l2 hc0 hc1 hc2
  have hid := three_state_hankel_identity c0 c1 c2 l0 l1 l2
  have h01 := pairTerm_nonneg c0 c1 l0 l1 hc0 hc1
  have h02 := pairTerm_nonneg c0 c2 l0 l2 hc0 hc2
  have h12 := pairTerm_nonneg c1 c2 l1 l2 hc1 hc2
  omega

theorem three_state_strict_log_convexity : Statement_ThreeStateStrictLogConvexity := by
  intro c0 c1 c2 l0 l1 l2 hc0 hc1 hc2 hlt
  have hid := three_state_hankel_identity c0 c1 c2 l0 l1 l2
  have hpos01 : 0 < pairTerm c0 c1 l0 l1 :=
    Int.mul_pos (Int.mul_pos hc0 hc1) (sq_pos_of_ne_zero (l0 - l1) (by omega))
  have h02 := pairTerm_nonneg c0 c2 l0 l2 (by omega) hc2
  have h12 := pairTerm_nonneg c1 c2 l1 l2 (by omega) hc2
  omega

theorem three_state_dominates_two_state : Statement_ThreeStateDominatesTwoState := by
  intro c0 c1 c2 l0 l1 l2 hc0 hc1 hc2
  have hid := three_state_hankel_identity c0 c1 c2 l0 l1 l2
  have h02 := pairTerm_nonneg c0 c2 l0 l2 hc0 hc2
  have h12 := pairTerm_nonneg c1 c2 l1 l2 hc1 hc2
  omega

theorem degenerate_spectrum_zero_curvature : Statement_DegenerateSpectrumZeroCurvature := by
  intro c0 c1 c2 l
  rw [three_state_hankel_identity c0 c1 c2 l l l]
  unfold pairTerm
  have hsub : l - l = 0 := by omega
  rw [hsub]
  simp

end YangMillsSpectralFilter3State

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsSpectralFilter3State.three_state_hankel_identity
#print axioms YangMillsSpectralFilter3State.three_state_hankel_nonneg
#print axioms YangMillsSpectralFilter3State.three_state_strict_log_convexity
#print axioms YangMillsSpectralFilter3State.three_state_dominates_two_state
#print axioms YangMillsSpectralFilter3State.degenerate_spectrum_zero_curvature
