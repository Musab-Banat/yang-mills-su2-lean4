/-
  YangMillsClusterPolymerBound.lean — Round R72 (2026-12-24) — 30th Lean File Milestone
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes the exact finite-volume algebraic backbone of the Kotecký–Preiss (KP)
  cluster-expansion stability condition for a finite polymer list
  `ps : List (Int × Int)` of `(w_i, e_i)` pairs, where `w_i ≥ 0` bounds the polymer
  activity `|z(γ_i)|` and `e_i ≥ 1` represents the exponential entropy weight `exp(a(γ_i))`.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (structural induction on `List (Int × Int)`)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsClusterPolymerBound

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

/-- Bare polymer activity sum `∑ w_i`. -/
def weightSum : List (Int × Int) → Int
  | [] => 0
  | (w, _) :: rest => w + weightSum rest

/-- Weighted Kotecký–Preiss sum `∑ w_i * e_i`. -/
def kpSum : List (Int × Int) → Int
  | [] => 0
  | (w, e) :: rest => w * e + kpSum rest

/-- Valid polymer list: non-negative activities `w_i ≥ 0` and weights `e_i ≥ 1` (`exp(a_i) ≥ 1`). -/
abbrev validPolymers (ps : List (Int × Int)) : Prop :=
  ∀ p, p ∈ ps → 0 ≤ p.1 ∧ 1 ≤ p.2

/-- Statement 1 (Non-negativity of the KP sum for valid polymers). -/
abbrev Statement_KPSumNonneg : Prop :=
  ∀ (ps : List (Int × Int)), validPolymers ps → 0 ≤ kpSum ps

/-- Statement 2 (Bare activity sum is dominated by the KP sum):
    Because `e_i ≥ 1` and `w_i ≥ 0`, `weightSum ps ≤ kpSum ps`. -/
abbrev Statement_WeightSumLeKPSum : Prop :=
  ∀ (ps : List (Int × Int)), validPolymers ps → weightSum ps ≤ kpSum ps

/-- Statement 3 (Exact additivity of the KP sum over concatenated polymer neighborhoods). -/
abbrev Statement_KPSumAppend : Prop :=
  ∀ (ps qs : List (Int × Int)), kpSum (ps ++ qs) = kpSum ps + kpSum qs

/-- Statement 4 (KP budget stability under root pinning & combining disjoint neighborhoods):
    If `kpSum ps ≤ a1` and `kpSum qs ≤ a2`, then `kpSum (ps ++ qs) ≤ a1 + a2`,
    and adding a root polymer `(w0, e0)` with `w0 * e0 ≤ margin` satisfies
    `kpSum ((w0, e0) :: ps) ≤ a1 + margin`. -/
abbrev Statement_KPBudgetStability : Prop :=
  ∀ (w0 e0 a1 a2 margin : Int) (ps qs : List (Int × Int)),
    kpSum ps ≤ a1 → kpSum qs ≤ a2 → w0 * e0 ≤ margin →
    kpSum (ps ++ qs) ≤ a1 + a2 ∧ kpSum ((w0, e0) :: ps) ≤ a1 + margin

/-- Statement 5 (Layer-3 Falsification Guard — exceeding KP budget breaks stability):
    For any `a0 : Int`, the single polymer `[(a0 + 1, 1)]` strictly violates `kpSum ≤ a0`. -/
abbrev Statement_KPViolationGuard : Prop :=
  ∀ (a0 : Int), a0 < kpSum [(a0 + 1, 1)]
/-- Rescale every polymer activity by a uniform coupling factor `s : Int`. -/
def scalePolymers (s : Int) : List (Int × Int) → List (Int × Int)
  | [] => []
  | (w, e) :: rest => (s * w, e) :: scalePolymers s rest

/-- Statement 6 (Class A — Exact linearity of KP sum under activity rescaling). -/
abbrev Statement_KPSumScaleEq : Prop :=
  ∀ (s : Int) (ps : List (Int × Int)),
    kpSum (scalePolymers s ps) = s * kpSum ps

/-- Statement 7 (Class A — KP budget stability under strong-coupling contraction):
    For any `0 ≤ c_num ≤ c_den`, valid polymers `ps`, and `kpSum ps ≤ a0` (with `0 ≤ a0`),
    `kpSum (scalePolymers c_num ps) ≤ c_den * a0`. -/
abbrev Statement_KPRescalingPreservesBudget : Prop :=
  ∀ (c_num c_den a0 : Int) (ps : List (Int × Int)),
    0 ≤ c_num → c_num ≤ c_den → 0 ≤ a0 →
    validPolymers ps → kpSum ps ≤ a0 →
    kpSum (scalePolymers c_num ps) ≤ c_den * a0


-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem validPolymers_tail (p : Int × Int) (rest : List (Int × Int))
    (h : validPolymers (p :: rest)) : validPolymers rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

theorem kp_sum_nonneg : Statement_KPSumNonneg := by
  intro ps hv
  induction ps with
  | nil =>
    unfold kpSum
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨w, e⟩
    have ⟨hw, he⟩ := hv (w, e) (List.mem_cons_self ..)
    have hrest := validPolymers_tail (w, e) rest hv
    have hhead : 0 ≤ w * e := Int.mul_nonneg hw (by omega)
    have htail : 0 ≤ kpSum rest := ih hrest
    change 0 ≤ w * e + kpSum rest
    omega

theorem weight_sum_le_kp_sum : Statement_WeightSumLeKPSum := by
  intro ps hv
  induction ps with
  | nil =>
    unfold weightSum kpSum
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨w, e⟩
    have ⟨hw, he⟩ := hv (w, e) (List.mem_cons_self ..)
    have hrest := validPolymers_tail (w, e) rest hv
    have hhead : w ≤ w * e := by
      have h1 : w * 1 ≤ w * e := Int.mul_le_mul_of_nonneg_left he hw
      rw [Int.mul_one] at h1
      exact h1
    have htail : weightSum rest ≤ kpSum rest := ih hrest
    change w + weightSum rest ≤ w * e + kpSum rest
    omega

theorem kp_sum_append : Statement_KPSumAppend := by
  intro ps qs
  induction ps with
  | nil =>
    change kpSum qs = 0 + kpSum qs
    omega
  | cons p rest ih =>
    rcases p with ⟨w, e⟩
    change w * e + kpSum (rest ++ qs) = (w * e + kpSum rest) + kpSum qs
    rw [ih]
    omega

theorem kp_budget_stability : Statement_KPBudgetStability := by
  intro w0 e0 a1 a2 margin ps qs hps hqs hroot
  constructor
  · rw [kp_sum_append]
    omega
  · change w0 * e0 + kpSum ps ≤ a1 + margin
    omega

theorem kp_violation_guard : Statement_KPViolationGuard := by
  intro a0
  change a0 < (a0 + 1) * 1 + 0
  rw [Int.mul_one]
  omega
theorem kp_sum_scale_eq : Statement_KPSumScaleEq := by
  intro s ps
  induction ps with
  | nil =>
    change 0 = s * 0
    rw [Int.mul_zero]
  | cons p rest ih =>
    rcases p with ⟨w, e⟩
    change (s * w) * e + kpSum (scalePolymers s rest) = s * (w * e + kpSum rest)
    rw [ih, Int.mul_add, Int.mul_assoc]

theorem kp_rescaling_preserves_budget : Statement_KPRescalingPreservesBudget := by
  intro c_num c_den a0 ps hcn hle ha0 _ hkp
  rw [kp_sum_scale_eq]
  have h1 : c_num * kpSum ps ≤ c_num * a0 := Int.mul_le_mul_of_nonneg_left hkp hcn
  have h2 : c_num * a0 ≤ c_den * a0 := Int.mul_le_mul_of_nonneg_right hle ha0
  exact Int.le_trans h1 h2


end YangMillsClusterPolymerBound

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsClusterPolymerBound.kp_sum_nonneg
#print axioms YangMillsClusterPolymerBound.weight_sum_le_kp_sum
#print axioms YangMillsClusterPolymerBound.kp_sum_append
#print axioms YangMillsClusterPolymerBound.kp_budget_stability
#print axioms YangMillsClusterPolymerBound.kp_violation_guard
#print axioms YangMillsClusterPolymerBound.kp_sum_scale_eq
#print axioms YangMillsClusterPolymerBound.kp_rescaling_preserves_budget
