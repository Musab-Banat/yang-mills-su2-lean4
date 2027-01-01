/-
  YangMillsPolymerDecayBound.lean — Round R73 (2026-12-24) — 31st Lean File
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes the finite-volume algebraic Kotecký–Preiss (KP) polymer pinning and
  exponential clustering bound: when every polymer `p = (w, d, e)` connecting two
  separated observables carries a distance-decay weight `d ≥ D ≥ 0` and an entropy
  factor `e ≥ 1`, the bare correlation sum is strictly suppressed by `D`:
    D * (∑ w_i) ≤ ∑ w_i * d_i ≤ ∑ w_i * d_i * e_i.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (structural induction on `List (Int × Int × Int)`)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsPolymerDecayBound

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

/-- Bare sum of polymer activity bounds `∑ w_i`. -/
def bareSum : List (Int × Int × Int) → Int
  | [] => 0
  | (w, _, _) :: rest => w + bareSum rest

/-- Distance-weighted polymer sum `∑ w_i * d_i`. -/
def decaySum : List (Int × Int × Int) → Int
  | [] => 0
  | (w, d, _) :: rest => w * d + decaySum rest

/-- Full Kotecký–Preiss distance-and-entropy weighted sum `∑ w_i * d_i * e_i`. -/
def weightedKPSum : List (Int × Int × Int) → Int
  | [] => 0
  | (w, d, e) :: rest => w * d * e + weightedKPSum rest

/-- Valid pinned polymer list with minimum distance weight `D`:
    `w_i ≥ 0`, `d_i ≥ D`, and `e_i ≥ 1` (`exp(a(γ_i)) ≥ 1`). -/
abbrev validDecayPolymers (D : Int) (ps : List (Int × Int × Int)) : Prop :=
  ∀ p, p ∈ ps → 0 ≤ p.1 ∧ D ≤ p.2.1 ∧ 1 ≤ p.2.2

/-- Statement 1 (Non-negativity of the distance-and-entropy weighted KP sum). -/
abbrev Statement_DecayKPSumNonneg : Prop :=
  ∀ (D : Int) (ps : List (Int × Int × Int)),
    0 ≤ D → validDecayPolymers D ps → 0 ≤ weightedKPSum ps

/-- Statement 2 (Two-step KP pinning dominance):
    `D * bareSum ps ≤ decaySum ps ∧ decaySum ps ≤ weightedKPSum ps`. -/
abbrev Statement_PinnedSumLeKPSum : Prop :=
  ∀ (D : Int) (ps : List (Int × Int × Int)),
    0 ≤ D → validDecayPolymers D ps →
    D * bareSum ps ≤ decaySum ps ∧ decaySum ps ≤ weightedKPSum ps

/-- Statement 3 (Exact additivity over concatenated polymer neighborhoods). -/
abbrev Statement_WeightedKPAppend : Prop :=
  ∀ (ps qs : List (Int × Int × Int)),
    weightedKPSum (ps ++ qs) = weightedKPSum ps + weightedKPSum qs

/-- Statement 4 (Strict correlation clustering threshold):
    If `weightedKPSum ps ≤ B` and `B < D * ε`, then `bareSum ps < ε`. -/
abbrev Statement_CorrelationClusteringBound : Prop :=
  ∀ (D B eps : Int) (ps : List (Int × Int × Int)),
    0 < D → validDecayPolymers D ps →
    weightedKPSum ps ≤ B → B < D * eps →
    bareSum ps < eps

/-- Statement 5 (Layer-3 Falsification Guard — zero mass gap / zero separation breaks decay):
    When `D = 0`, for any target `eps ≥ 0` and budget `B ≥ 0`, the single polymer
    `[(eps + 1, 1, 1)]` satisfies `0 * bareSum ps ≤ B` yet violates `bareSum ps ≤ eps`. -/
abbrev Statement_ZeroGapBreaksDecayGuard : Prop :=
  ∀ (B eps : Int), 0 ≤ B → 0 ≤ eps →
    0 * bareSum [(eps + 1, 1, 1)] ≤ B ∧ eps < bareSum [(eps + 1, 1, 1)]

-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem validDecayPolymers_tail (D : Int) (p : Int × Int × Int)
    (rest : List (Int × Int × Int)) (h : validDecayPolymers D (p :: rest)) :
    validDecayPolymers D rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

theorem decay_kp_sum_nonneg : Statement_DecayKPSumNonneg := by
  intro D ps hD0 hv
  induction ps with
  | nil =>
    unfold weightedKPSum
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨w, d, e⟩
    have ⟨hw, hd, he⟩ := hv (w, d, e) (List.mem_cons_self ..)
    dsimp only at hw hd he

    have hrest := validDecayPolymers_tail D (w, d, e) rest hv
    have hwd : 0 ≤ w * d := Int.mul_nonneg hw (by omega)
    have hhead : 0 ≤ w * d * e := Int.mul_nonneg hwd (by omega)
    have htail : 0 ≤ weightedKPSum rest := ih hrest
    change 0 ≤ w * d * e + weightedKPSum rest
    omega

theorem pinned_sum_le_kp_sum : Statement_PinnedSumLeKPSum := by
  intro D ps hD0 hv
  induction ps with
  | nil =>
    unfold bareSum decaySum weightedKPSum
    constructor
    · rw [Int.mul_zero]
      exact Int.le_refl 0
    · exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨w, d, e⟩
    have ⟨hw, hd, he⟩ := hv (w, d, e) (List.mem_cons_self ..)
    dsimp only at hw hd he
    have hrest := validDecayPolymers_tail D (w, d, e) rest hv
    have ⟨ih1, ih2⟩ := ih hrest
    have hdw : D * w ≤ w * d := by
      have h1 : D * w ≤ d * w := Int.mul_le_mul_of_nonneg_right hd hw
      rw [Int.mul_comm d w] at h1
      exact h1
    have hwd_nn : 0 ≤ w * d := Int.mul_nonneg hw (by omega)
    have hwde : w * d ≤ w * d * e := by
      have h1 : (w * d) * 1 ≤ (w * d) * e := Int.mul_le_mul_of_nonneg_left he hwd_nn
      rw [Int.mul_one] at h1
      exact h1
    constructor
    · change D * (w + bareSum rest) ≤ w * d + decaySum rest
      rw [Int.mul_add]
      omega
    · change w * d + decaySum rest ≤ w * d * e + weightedKPSum rest
      omega

theorem weighted_kp_append : Statement_WeightedKPAppend := by
  intro ps qs
  induction ps with
  | nil =>
    change weightedKPSum qs = 0 + weightedKPSum qs
    omega
  | cons p rest ih =>
    rcases p with ⟨w, d, e⟩
    change w * d * e + weightedKPSum (rest ++ qs) =
      (w * d * e + weightedKPSum rest) + weightedKPSum qs
    rw [ih]
    omega

theorem correlation_clustering_bound : Statement_CorrelationClusteringBound := by
  intro D B eps ps hDpos hv hB hlt
  have ⟨h1, h2⟩ := pinned_sum_le_kp_sum D ps (by omega) hv
  have hchain : D * bareSum ps < D * eps := by omega
  have hnot : ¬ (eps ≤ bareSum ps) := by
    intro hle
    have hmul : D * eps ≤ D * bareSum ps := Int.mul_le_mul_of_nonneg_left hle (by omega)
    omega
  omega

theorem zero_gap_breaks_decay_guard : Statement_ZeroGapBreaksDecayGuard := by
  intro B eps hB heps
  constructor
  · change 0 * ((eps + 1) + 0) ≤ B
    rw [Int.zero_mul]
    exact hB
  · change eps < (eps + 1) + 0
    omega

end YangMillsPolymerDecayBound

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsPolymerDecayBound.decay_kp_sum_nonneg
#print axioms YangMillsPolymerDecayBound.pinned_sum_le_kp_sum
#print axioms YangMillsPolymerDecayBound.weighted_kp_append
#print axioms YangMillsPolymerDecayBound.correlation_clustering_bound
#print axioms YangMillsPolymerDecayBound.zero_gap_breaks_decay_guard
