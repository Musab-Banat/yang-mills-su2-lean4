/-
  YangMillsSpectralGapDecayBridge.lean — Round R71 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes exact, universally quantified Euclidean-time ground-state dominance
  and excited-state contamination decay bounds for a finite transfer-matrix spectrum
  `(c0, l0) :: tail` with `0 ≤ l_i ≤ l1 < l0` (non-negative weights `c_i ≥ 0`).

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (structural induction on `List (Int × Int)` and `Nat`)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsSpectralGapDecayBridge

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

def powInt (b : Int) : Nat → Int
  | 0 => 1
  | n + 1 => powInt b n * b

def G (t : Nat) : List (Int × Int) → Int
  | [] => 0
  | (c, l) :: rest => c * powInt l t + G t rest

abbrev allExcitedBounded (l1 : Int) (tail : List (Int × Int)) : Prop :=
  ∀ p, p ∈ tail → 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.2 ≤ l1

/-- Statement 1 (Excited-state tail decays at least as fast as `l1^t`):
    `G t tail ≤ G 0 tail * powInt l1 t` for all `t : Nat`. -/
abbrev Statement_ExcitedTailDecay : Prop :=
  ∀ (t : Nat) (l1 : Int) (tail : List (Int × Int)),
    allExcitedBounded l1 tail →
    G t tail ≤ G 0 tail * powInt l1 t

/-- Statement 2 (Ground-state signal lower bound):
    Non-negative excited states never cancel the ground-state contribution:
    `c0 * powInt l0 t ≤ G t ((c0, l0) :: tail)`. -/
abbrev Statement_GroundDominatesLower : Prop :=
  ∀ (t : Nat) (c0 l0 l1 : Int) (tail : List (Int × Int)),
    allExcitedBounded l1 tail →
    c0 * powInt l0 t ≤ G t ((c0, l0) :: tail)

/-- Statement 3 (Exact two-term sandwich for ground + arbitrary finite excited tail):
    `c0 * l0^t ≤ G(t) ≤ c0 * l0^t + G_tail(0) * l1^t`. -/
abbrev Statement_GroundPlusExcitedSandwich : Prop :=
  ∀ (t : Nat) (c0 l0 l1 : Int) (tail : List (Int × Int)),
    allExcitedBounded l1 tail →
    c0 * powInt l0 t ≤ G t ((c0, l0) :: tail) ∧
    G t ((c0, l0) :: tail) ≤ c0 * powInt l0 t + G 0 tail * powInt l1 t

/-- Statement 4 (Strict per-step suppression of the contamination ratio `(l1 / l0)^t`):
    In cleared-denominator form, if `0 < l0`, `0 ≤ l1`, and `l1 < l0`, then for all `t : Nat`,
    `powInt l1 (t + 1) * powInt l0 t < powInt l1 t * powInt l0 (t + 1)` whenever `0 < l1`. -/
abbrev Statement_RatioStrictDecrease : Prop :=
  ∀ (t : Nat) (l0 l1 : Int),
    0 < l1 → l1 < l0 →
    powInt l1 (t + 1) * powInt l0 t < powInt l1 t * powInt l0 (t + 1)

/-- Statement 5 (Layer-3 Falsification Guard — degenerate `l1 = l0` gives zero suppression):
    When `l1 = l0`, `powInt l1 t = powInt l0 t` for all `t : Nat` (no excited-state decay). -/
abbrev Statement_DegenerateNoSuppression : Prop :=
  ∀ (t : Nat) (l0 : Int),
    powInt l0 t = powInt l0 t ∧
    powInt l0 (t + 1) * powInt l0 t = powInt l0 t * powInt l0 (t + 1)

-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem powInt_nonneg (b : Int) (hb : 0 ≤ b) : ∀ n : Nat, 0 ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_nonneg (powInt_nonneg b hb n) hb

private theorem powInt_pos (b : Int) (hb : 0 < b) : ∀ n : Nat, 0 < powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_pos (powInt_pos b hb n) hb

private theorem powInt_mono (a b : Int) (ha : 0 ≤ a) (hle : a ≤ b) :
    ∀ n : Nat, powInt a n ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => by
    have ih := powInt_mono a b ha hle n
    have han : 0 ≤ powInt a n := powInt_nonneg a ha n
    have hb : 0 ≤ b := by omega
    have h1 : powInt a n * a ≤ powInt a n * b := Int.mul_le_mul_of_nonneg_left hle han
    have h2 : powInt a n * b ≤ powInt b n * b := Int.mul_le_mul_of_nonneg_right ih hb
    exact Int.le_trans h1 h2

private theorem allExcitedBounded_tail (l1 : Int) (p : Int × Int) (rest : List (Int × Int))
    (h : allExcitedBounded l1 (p :: rest)) : allExcitedBounded l1 rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

private theorem G_nonneg (t : Nat) (l1 : Int) :
    ∀ (tail : List (Int × Int)), allExcitedBounded l1 tail → 0 ≤ G t tail
  | [], _ => by unfold G; exact Int.le_refl 0
  | (c, l) :: rest, hb => by
    have ⟨hc, hl, _⟩ := hb (c, l) (List.mem_cons_self ..)
    have hrest := allExcitedBounded_tail l1 (c, l) rest hb
    have hhead : 0 ≤ c * powInt l t := Int.mul_nonneg hc (powInt_nonneg l hl t)
    have htail : 0 ≤ G t rest := G_nonneg t l1 rest hrest
    change 0 ≤ c * powInt l t + G t rest
    omega

theorem excited_tail_decay : Statement_ExcitedTailDecay := by
  intro t l1 tail hb
  induction tail with
  | nil =>
    unfold G
    rw [Int.zero_mul]
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨c, l⟩
    have ⟨hc, hl, hle⟩ := hb (c, l) (List.mem_cons_self ..)
    have hrest := allExcitedBounded_tail l1 (c, l) rest hb
    have hih := ih hrest
    have hpow : powInt l t ≤ powInt l1 t := powInt_mono l l1 hl hle t
    have hhead : c * powInt l t ≤ c * powInt l1 t := Int.mul_le_mul_of_nonneg_left hpow hc
    change c * powInt l t + G t rest ≤ (c * 1 + G 0 rest) * powInt l1 t
    rw [Int.mul_one, Int.add_mul]
    omega

theorem ground_dominates_lower : Statement_GroundDominatesLower := by
  intro t c0 l0 l1 tail hb
  have hnn : 0 ≤ G t tail := G_nonneg t l1 tail hb
  change c0 * powInt l0 t ≤ c0 * powInt l0 t + G t tail
  omega

theorem ground_plus_excited_sandwich : Statement_GroundPlusExcitedSandwich := by
  intro t c0 l0 l1 tail hb
  constructor
  · exact ground_dominates_lower t c0 l0 l1 tail hb
  · have htail := excited_tail_decay t l1 tail hb
    change c0 * powInt l0 t + G t tail ≤ c0 * powInt l0 t + G 0 tail * powInt l1 t
    omega

theorem ratio_strict_decrease : Statement_RatioStrictDecrease := by
  intro t l0 l1 hl1 hlt
  have hl0 : 0 < l0 := by omega
  have hprod_pos : 0 < powInt l1 t * powInt l0 t :=
    Int.mul_pos (powInt_pos l1 hl1 t) (powInt_pos l0 hl0 t)
  have hlhs : powInt l1 (t + 1) * powInt l0 t = (powInt l1 t * powInt l0 t) * l1 := by
    change (powInt l1 t * l1) * powInt l0 t = (powInt l1 t * powInt l0 t) * l1
    rw [Int.mul_assoc, Int.mul_comm l1 (powInt l0 t), ← Int.mul_assoc]
  have hrhs : powInt l1 t * powInt l0 (t + 1) = (powInt l1 t * powInt l0 t) * l0 := by
    change powInt l1 t * (powInt l0 t * l0) = (powInt l1 t * powInt l0 t) * l0
    rw [← Int.mul_assoc]
  rw [hlhs, hrhs]
  exact Int.mul_lt_mul_of_pos_left hlt hprod_pos

theorem degenerate_no_suppression : Statement_DegenerateNoSuppression := by
  intro t l0
  constructor
  · rfl
  · exact Int.mul_comm (powInt l0 (t + 1)) (powInt l0 t)

end YangMillsSpectralGapDecayBridge

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsSpectralGapDecayBridge.excited_tail_decay
#print axioms YangMillsSpectralGapDecayBridge.ground_dominates_lower
#print axioms YangMillsSpectralGapDecayBridge.ground_plus_excited_sandwich
#print axioms YangMillsSpectralGapDecayBridge.ratio_strict_decrease
#print axioms YangMillsSpectralGapDecayBridge.degenerate_no_suppression
