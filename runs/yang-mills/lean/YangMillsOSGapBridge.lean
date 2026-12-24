/-
  YangMillsOSGapBridge.lean — Round R61 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes exact, universally quantified algebraic bridge lemmas connecting
  Osterwalder–Schrader (OS) Euclidean clustering decay, transfer-matrix spectral
  gap positivity, and the uniform-in-lattice-spacing (a → 0) persistence condition
  required for a genuine continuum mass gap Δ > 0.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (universally quantified over Int / Nat)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsOSGapBridge

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

/-- Non-negative integer power `b ^ n` over `Int`, avoiding external imports. -/
def powInt (b : Int) : Nat → Int
  | 0 => 1
  | n + 1 => powInt b n * b

/-- Statement 1 (Transfer-matrix spectral gap from decay ratio):
    If `lam1 * r_den ≤ lam0 * r_num` with `0 < r_num < r_den` and `0 < lam0`,
    then the spectral gap deficit satisfies `(r_den - r_num) * lam0 ≤ (lam0 - lam1) * r_den`
    and is strictly positive. -/
abbrev Statement_TransferGapFromDecayRatio : Prop :=
  ∀ (lam0 lam1 r_num r_den : Int),
    0 < lam0 → 0 < r_num → r_num < r_den →
    lam1 * r_den ≤ lam0 * r_num →
    (r_den - r_num) * lam0 ≤ (lam0 - lam1) * r_den ∧ 0 < (lam0 - lam1) * r_den

/-- Statement 2 (Monotonicity of Euclidean clustering upper bound under `t → t + 1`):
    In cleared-denominator form for contraction ratio `0 ≤ q < den`, the upper
    bound `C * q^t / den^t` is non-increasing as Euclidean time `t` advances. -/
abbrev Statement_OSClusteringMonotone : Prop :=
  ∀ (num_C q den : Int) (t : Nat),
    0 ≤ num_C → 0 ≤ q → q ≤ den →
    num_C * powInt q (t + 1) ≤ num_C * powInt q t * den

/-- Statement 3 (Uniform-in-`a` continuum gap persistence):
    Given inverse lattice spacing `a_inv = 1/a > 0`, lattice gap numerator `m_lat`,
    target continuum gap `Delta0 > 0`, and renormalization factor `Z_num / Z_den ≥ 1`,
    the uniform bound `Delta0 ≤ a_inv * m_lat` implies strict continuum positivity. -/
abbrev Statement_ContinuumGapUniformInA : Prop :=
  ∀ (a_inv m_lat Delta0 Z_num Z_den : Int),
    0 < a_inv → 0 < Delta0 → 0 < Z_den → Z_den ≤ Z_num →
    Delta0 ≤ a_inv * m_lat →
    Delta0 * Z_den ≤ a_inv * m_lat * Z_num ∧ 0 < a_inv * m_lat * Z_num

/-- Statement 4 (Strict spectral separation prevents eigenvalue degeneracy for all `k ≥ 1`):
    If `0 < lam1`, `0 < g`, and `lam1 + g ≤ lam0`, then `lam1^k < lam0^k` for every `k ≥ 1`. -/
abbrev Statement_StrictPowerSeparation : Prop :=
  ∀ (lam0 lam1 g : Int) (k : Nat),
    0 < lam1 → 0 < g → lam1 + g ≤ lam0 → 1 ≤ k →
    powInt lam1 k < powInt lam0 k

/-- Statement 5 (Layer-3 Falsification Guard — fixed-`a` gap is insufficient):
    If the lattice gap scales as `a^2` (i.e., `m_lat_num = 1`, `m_lat_den = a_inv^2`),
    then `a_inv * m_lat_num < Delta0 * m_lat_den` whenever `1 < Delta0 * a_inv`,
    showing that a vanishing-too-fast lattice gap fails the continuum target `Delta0`. -/
abbrev Statement_QuadDecayFailsContinuum : Prop :=
  ∀ (a_inv Delta0 : Int),
    0 < a_inv → 1 < Delta0 * a_inv →
    a_inv * 1 < Delta0 * (a_inv * a_inv)
/-- Statement 6 (Volume-uniform transfer-matrix gap lower bound across all box sizes `L : Nat`):
    Reusing `transfer_gap_from_decay_ratio` directly without duplicating `powInt` or `G`.
    If for every box volume `L : Nat`, `0 < lam0_min ≤ lam0 L` and
    `lam1 L * r_den ≤ lam0 L * r_num` with `0 < r_num < r_den`, then the spectral gap
    deficit is uniformly bounded below by `(r_den - r_num) * lam0_min > 0` for all `L`. -/
abbrev Statement_OSGapVolumeUniform : Prop :=
  ∀ (lam0 lam1 : Nat → Int) (lam0_min r_num r_den : Int),
    0 < lam0_min → 0 < r_num → r_num < r_den →
    (∀ L : Nat, lam0_min ≤ lam0 L) →
    (∀ L : Nat, lam1 L * r_den ≤ lam0 L * r_num) →
    ∀ L : Nat,
      (r_den - r_num) * lam0_min ≤ (lam0 L - lam1 L) * r_den ∧
      0 < (r_den - r_num) * lam0_min

-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem powInt_nonneg (b : Int) (hb : 0 ≤ b) : ∀ n : Nat, 0 ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_nonneg (powInt_nonneg b hb n) hb

private theorem powInt_pos (b : Int) (hb : 0 < b) : ∀ n : Nat, 0 < powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_pos (powInt_pos b hb n) hb

theorem transfer_gap_from_decay_ratio : Statement_TransferGapFromDecayRatio := by
  intro lam0 lam1 r_num r_den hlam0 _hnum hr hle
  have hsub1 : (r_den - r_num) * lam0 = lam0 * r_den - lam0 * r_num := by
    rw [Int.sub_mul, Int.mul_comm r_den lam0, Int.mul_comm r_num lam0]
  have hsub2 : (lam0 - lam1) * r_den = lam0 * r_den - lam1 * r_den := by
    rw [Int.sub_mul]
  have hpos_diff : 0 < (r_den - r_num) * lam0 :=
    Int.mul_pos (by omega) hlam0
  constructor
  · omega
  · omega

theorem os_clustering_monotone_in_time : Statement_OSClusteringMonotone := by
  intro num_C q den t hC hq hqden
  have hpow : 0 ≤ powInt q t := powInt_nonneg q hq t
  have hprod : 0 ≤ num_C * powInt q t := Int.mul_nonneg hC hpow
  have hstep : num_C * powInt q (t + 1) = (num_C * powInt q t) * q := by
    simp [powInt, Int.mul_assoc]
  rw [hstep]
  exact Int.mul_le_mul_of_nonneg_left hqden hprod

theorem continuum_gap_uniform_in_a : Statement_ContinuumGapUniformInA := by
  intro a_inv m_lat Delta0 Z_num Z_den _ha hD hZden hZle hunif
  have h1 : Delta0 * Z_den ≤ (a_inv * m_lat) * Z_den :=
    Int.mul_le_mul_of_nonneg_right hunif (by omega)
  have h2 : (a_inv * m_lat) * Z_den ≤ (a_inv * m_lat) * Z_num :=
    Int.mul_le_mul_of_nonneg_left hZle (by omega)
  have hpos : 0 < Delta0 * Z_den := Int.mul_pos hD hZden
  constructor
  · omega
  · omega

theorem strict_power_separation : Statement_StrictPowerSeparation := by
  intro lam0 lam1 g k hlam1 hg hle hk
  have hlt : lam1 < lam0 := by omega
  have hlam0 : 0 < lam0 := by omega
  induction k with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero =>
      simp [powInt]
      exact hlt
    | succ m =>
      have hih : powInt lam1 (m + 1) < powInt lam0 (m + 1) := ih (by omega)
      have hpos1 : 0 < powInt lam1 (m + 1) := powInt_pos lam1 hlam1 (m + 1)
      have hstep1 : powInt lam1 (m + 1) * lam1 < powInt lam1 (m + 1) * lam0 :=
        Int.mul_lt_mul_of_pos_left hlt hpos1
      have hstep2 : powInt lam1 (m + 1) * lam0 < powInt lam0 (m + 1) * lam0 :=
        Int.mul_lt_mul_of_pos_right hih hlam0
      exact Int.lt_trans hstep1 hstep2

theorem quad_decay_fails_continuum : Statement_QuadDecayFailsContinuum := by
  intro a_inv Delta0 ha hgt
  have h1 : a_inv * 1 < a_inv * (Delta0 * a_inv) :=
    Int.mul_lt_mul_of_pos_left hgt ha
  have hcomm : a_inv * (Delta0 * a_inv) = Delta0 * (a_inv * a_inv) := by
    rw [← Int.mul_assoc, Int.mul_comm a_inv Delta0, Int.mul_assoc]
  rw [hcomm] at h1
  exact h1
theorem os_gap_volume_uniform : Statement_OSGapVolumeUniform := by
  intro lam0 lam1 lam0_min r_num r_den hmin hnum hr hlow hratio L
  have hlam0_pos : 0 < lam0 L := Int.lt_of_lt_of_le hmin (hlow L)
  have ⟨hgap, _⟩ := transfer_gap_from_decay_ratio (lam0 L) (lam1 L) r_num r_den hlam0_pos hnum hr (hratio L)
  have hdiff_pos : 0 < r_den - r_num := by omega
  have hmono : (r_den - r_num) * lam0_min ≤ (r_den - r_num) * lam0 L :=
    Int.mul_le_mul_of_nonneg_left (hlow L) (by omega)
  exact ⟨Int.le_trans hmono hgap, Int.mul_pos hdiff_pos hmin⟩

end YangMillsOSGapBridge

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsOSGapBridge.transfer_gap_from_decay_ratio
#print axioms YangMillsOSGapBridge.os_clustering_monotone_in_time
#print axioms YangMillsOSGapBridge.continuum_gap_uniform_in_a
#print axioms YangMillsOSGapBridge.strict_power_separation
#print axioms YangMillsOSGapBridge.quad_decay_fails_continuum
#print axioms YangMillsOSGapBridge.os_gap_volume_uniform
