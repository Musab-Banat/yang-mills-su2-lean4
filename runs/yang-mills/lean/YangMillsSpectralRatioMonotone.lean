/-
  YangMillsSpectralRatioMonotone.lean — Round R70 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It proves exact all-time upper and lower spectral ratio bounds for ANY finite
  non-negative transfer-matrix spectrum `xs : List (Int × Int)`:
      l_min * G(t) ≤ G(t + 1) ≤ l_max * G(t)   for all t : Nat,
  which is the exact cleared-denominator form of the physical sandwich inequality
  m_eff(t) ∈ [m_0, m_max] where m_0 = -ln(l_max) is the lowest-lying spectral gap.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (structural induction on `List (Int × Int)`)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsSpectralRatioMonotone

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

def powInt (b : Int) : Nat → Int
  | 0 => 1
  | n + 1 => powInt b n * b

def G (t : Nat) : List (Int × Int) → Int
  | [] => 0
  | (c, l) :: rest => c * powInt l t + G t rest

abbrev allInBounds (l_min l_max : Int) (xs : List (Int × Int)) : Prop :=
  ∀ p, p ∈ xs → 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ l_min ≤ p.2 ∧ p.2 ≤ l_max

/-- Statement 1 (All-time upper ratio bound by largest eigenvalue `l_max`):
    `G(t + 1) ≤ l_max * G(t)` for every `t : Nat` (i.e. `m_0 ≤ m_eff(t)`). -/
abbrev Statement_CorrelatorUpperByLMax : Prop :=
  ∀ (t : Nat) (l_min l_max : Int) (xs : List (Int × Int)),
    allInBounds l_min l_max xs →
    G (t + 1) xs ≤ l_max * G t xs

/-- Statement 2 (All-time lower ratio bound by smallest eigenvalue `l_min`):
    `l_min * G(t) ≤ G(t + 1)` for every `t : Nat` (i.e. `m_eff(t) ≤ m_max`). -/
abbrev Statement_CorrelatorLowerByLMin : Prop :=
  ∀ (t : Nat) (l_min l_max : Int) (xs : List (Int × Int)),
    allInBounds l_min l_max xs →
    l_min * G t xs ≤ G (t + 1) xs

/-- Statement 3 (Exact two-sided spectral sandwich at every Euclidean time `t : Nat`). -/
abbrev Statement_AllTimeSpectralSandwich : Prop :=
  ∀ (t : Nat) (l_min l_max : Int) (xs : List (Int × Int)),
    allInBounds l_min l_max xs →
    l_min * G t xs ≤ G (t + 1) xs ∧ G (t + 1) xs ≤ l_max * G t xs

/-- Statement 4 (Multi-step geometric decay upper bound):
    For any `k : Nat`, `G (t + k) xs ≤ powInt l_max k * G t xs` whenever `0 ≤ l_max`. -/
abbrev Statement_MultiStepGeometricDecay : Prop :=
  ∀ (t k : Nat) (l_min l_max : Int) (xs : List (Int × Int)),
    0 ≤ l_max → allInBounds l_min l_max xs →
    G (t + k) xs ≤ powInt l_max k * G t xs

/-- Statement 5 (Layer-3 Falsification Guard — eigenvalue above `l_max` breaks the bound):
    If `l_max < l_bad`, then for the unit-weight single state `[(1, l_bad)]` at `t = 0`,
    `l_max * G 0 [(1, l_bad)] < G 1 [(1, l_bad)]`. -/
abbrev Statement_OutOfBoundBreaksUpper : Prop :=
  ∀ (l_max l_bad : Int),
    l_max < l_bad →
    l_max * G 0 [(1, l_bad)] < G 1 [(1, l_bad)]

-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem powInt_nonneg (b : Int) (hb : 0 ≤ b) : ∀ n : Nat, 0 ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_nonneg (powInt_nonneg b hb n) hb

private theorem allInBounds_tail (l_min l_max : Int) (p : Int × Int) (rest : List (Int × Int))
    (h : allInBounds l_min l_max (p :: rest)) : allInBounds l_min l_max rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

theorem correlator_upper_by_lmax : Statement_CorrelatorUpperByLMax := by
  intro t l_min l_max xs hb
  induction xs with
  | nil =>
    unfold G
    rw [Int.mul_zero]
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨c, l⟩
    have ⟨hc, hl, _, hle⟩ := hb (c, l) (List.mem_cons_self ..)
    have hrest := allInBounds_tail l_min l_max (c, l) rest hb
    have hih := ih hrest
    have hterm_nn : 0 ≤ c * powInt l t := Int.mul_nonneg hc (powInt_nonneg l hl t)
    have hhead : c * powInt l (t + 1) ≤ l_max * (c * powInt l t) := by
      change c * (powInt l t * l) ≤ l_max * (c * powInt l t)
      rw [← Int.mul_assoc, Int.mul_comm l_max (c * powInt l t)]
      exact Int.mul_le_mul_of_nonneg_left hle hterm_nn
    change c * powInt l (t + 1) + G (t + 1) rest ≤ l_max * (c * powInt l t + G t rest)
    rw [Int.mul_add]
    omega

theorem correlator_lower_by_lmin : Statement_CorrelatorLowerByLMin := by
  intro t l_min l_max xs hb
  induction xs with
  | nil =>
    unfold G
    rw [Int.mul_zero]
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨c, l⟩
    have ⟨hc, hl, hge, _⟩ := hb (c, l) (List.mem_cons_self ..)
    have hrest := allInBounds_tail l_min l_max (c, l) rest hb
    have hih := ih hrest
    have hterm_nn : 0 ≤ c * powInt l t := Int.mul_nonneg hc (powInt_nonneg l hl t)
    have hhead : l_min * (c * powInt l t) ≤ c * powInt l (t + 1) := by
      change l_min * (c * powInt l t) ≤ c * (powInt l t * l)
      rw [← Int.mul_assoc, Int.mul_comm l_min (c * powInt l t)]
      exact Int.mul_le_mul_of_nonneg_left hge hterm_nn
    change l_min * (c * powInt l t + G t rest) ≤ c * powInt l (t + 1) + G (t + 1) rest
    rw [Int.mul_add]
    omega

theorem all_time_spectral_sandwich : Statement_AllTimeSpectralSandwich := by
  intro t l_min l_max xs hb
  exact ⟨correlator_lower_by_lmin t l_min l_max xs hb,
         correlator_upper_by_lmax t l_min l_max xs hb⟩

theorem multi_step_geometric_decay : Statement_MultiStepGeometricDecay := by
  intro t k l_min l_max xs hmax hb
  induction k with
  | zero =>
    change G t xs ≤ 1 * G t xs
    rw [Int.one_mul]
    exact Int.le_refl (G t xs)
  | succ m ih =>
    have hstep : G (t + m + 1) xs ≤ l_max * G (t + m) xs :=
      correlator_upper_by_lmax (t + m) l_min l_max xs hb
    have hscale : l_max * G (t + m) xs ≤ l_max * (powInt l_max m * G t xs) :=
      Int.mul_le_mul_of_nonneg_left ih hmax
    have hrew : l_max * (powInt l_max m * G t xs) = powInt l_max (m + 1) * G t xs := by
      change l_max * (powInt l_max m * G t xs) = (powInt l_max m * l_max) * G t xs
      rw [← Int.mul_assoc, Int.mul_comm l_max (powInt l_max m)]
    rw [hrew] at hscale
    exact Int.le_trans hstep hscale

theorem out_of_bound_breaks_upper : Statement_OutOfBoundBreaksUpper := by
  intro l_max l_bad hlt
  change l_max * (1 * 1 + 0) < 1 * (1 * l_bad) + 0
  omega

end YangMillsSpectralRatioMonotone

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsSpectralRatioMonotone.correlator_upper_by_lmax
#print axioms YangMillsSpectralRatioMonotone.correlator_lower_by_lmin
#print axioms YangMillsSpectralRatioMonotone.all_time_spectral_sandwich
#print axioms YangMillsSpectralRatioMonotone.multi_step_geometric_decay
#print axioms YangMillsSpectralRatioMonotone.out_of_bound_breaks_upper
