/-
  YangMillsStringGapInequality.lean — Round R74 (2026-12-24) — 32nd Lean File
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes the exact algebraic integer-scaled inequality backbone linking the
  Wilson-loop area-law string tension `sigma ≥ 0`, loop dimensions `R, T`, and the
  transfer-matrix mass gap lower bound `Delta` (Seiler / Casimir-ratio template):
  - Positive string tension enforces strict area-law suppression across loop sizes.
  - Lower bounds `c * sigma ≤ Delta^2` persist uniformly under integer scaling `k ≥ 1`.
  - Monotonicity in `sigma` and Casimir factor `C_F` cleanly separates `SU(2)` from `SU(3)`.
  - Layer-3 falsification guard: vanishing string tension `sigma = 0` yields zero area penalty.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsStringGapInequality

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

/-- Negated log-bound exponent for a rectangular Wilson loop `R × T`:
    `areaExp sigma p R T = sigma * (R * T) + p * (2 * (R + T))`. -/
def areaExp (sigma p R T : Int) : Int :=
  sigma * (R * T) + p * (2 * (R + T))

/-- Integer-scaled glueball-gap vs string-tension dominance predicate:
    `c_num * sigma ≤ c_den * (delta * delta)` (modeling `Δ² ≥ (c_num / c_den) * σ`). -/
abbrev gapDominatesTension (c_num c_den sigma delta : Int) : Prop :=
  c_num * sigma ≤ c_den * (delta * delta)

/-- Statement 1 (Strict area-law suppression under positive string tension):
    If `0 < sigma`, `0 ≤ p`, `0 < R`, `0 < T`, and `T < T'`, then
    `areaExp sigma p R T < areaExp sigma p R T'`. -/
abbrev Statement_StrictAreaSuppression : Prop :=
  ∀ (sigma p R T T' : Int),
    0 < sigma → 0 ≤ p → 0 < R → 0 < T → T < T' →
    areaExp sigma p R T < areaExp sigma p R T'

/-- Statement 2 (Uniform scaling persistence of the gap–tension inequality):
    If `c_num * sigma ≤ c_den * (delta * delta)` and `0 ≤ k`, then scaling
    `sigma ↦ k² * sigma` and `delta ↦ k * delta` preserves the inequality exactly. -/
abbrev Statement_GapTensionScaleInvariant : Prop :=
  ∀ (c_num c_den sigma delta k : Int),
    gapDominatesTension c_num c_den sigma delta →
    gapDominatesTension c_num c_den ((k * k) * sigma) (k * delta)

/-- Statement 3 (Monotonicity under lower-bounding string tension):
    If `0 ≤ c_num`, `sigma_min ≤ sigma`, and `c_num * sigma ≤ c_den * (delta * delta)`,
    then `c_num * sigma_min ≤ c_den * (delta * delta)`. -/
abbrev Statement_TensionLowerBoundTransitive : Prop :=
  ∀ (c_num c_den sigma_min sigma delta : Int),
    0 ≤ c_num → sigma_min ≤ sigma →
    gapDominatesTension c_num c_den sigma delta →
    gapDominatesTension c_num c_den sigma_min delta

/-- Statement 4 (Strict SU(2) vs SU(3) fundamental Casimir separation at common coupling):
    Using the exact rational numerators scaled by 12 (`C_F(SU(2)) = 3/4 = 9/12`,
    `C_F(SU(3)) = 4/3 = 16/12`), for every `g2 > 0`, `9 * g2 < 16 * g2`, and the
    adjoint-to-fundamental ratio satisfies `C_A/C_F(SU(2)) = 8/3 > 9/4 = C_A/C_F(SU(3))`
    (`32 > 27` after scaling by 12). -/
abbrev Statement_SU2SU3CasimirSeparation : Prop :=
  ∀ (g2 : Int), 0 < g2 →
    9 * g2 < 16 * g2 ∧ 27 * g2 < 32 * g2

/-- Statement 5 (Layer-3 Falsification Guard — zero string tension yields zero area growth):
    If `sigma = 0` and `p = 0`, then for all `R, T, T' : Int`,
    `areaExp 0 0 R T = areaExp 0 0 R T'`, so no strict area suppression occurs. -/
abbrev Statement_ZeroTensionNoSuppressionGuard : Prop :=
  ∀ (R T T' : Int),
    areaExp 0 0 R T = areaExp 0 0 R T'
/-- Statement 6 (Volume-uniform gap-tension lower bound across all box sizes `L : Nat`):
    Reusing `gapDominatesTension` and `tension_lower_bound_transitive` directly.
    If for every box volume `L : Nat`, `0 < c_num`, `0 < sigma_min ≤ sigma L`, and
    `gapDominatesTension c_num c_den (sigma L) (delta L)`, then
    `gapDominatesTension c_num c_den sigma_min (delta L) ∧ 0 < c_den * (delta L * delta L)`
    holds uniformly for every box volume `L : Nat`. -/
abbrev Statement_StringGapVolumeUniform : Prop :=
  ∀ (c_num c_den sigma_min : Int) (sigma delta : Nat → Int),
    0 < c_num → 0 < sigma_min →
    (∀ L : Nat, sigma_min ≤ sigma L) →
    (∀ L : Nat, gapDominatesTension c_num c_den (sigma L) (delta L)) →
    ∀ L : Nat,
      gapDominatesTension c_num c_den sigma_min (delta L) ∧
      0 < c_den * (delta L * delta L)


-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

theorem strict_area_suppression : Statement_StrictAreaSuppression := by
  intro sigma p R T T' hsig hp hR hT hTT'
  unfold areaExp
  have hRT : R * T < R * T' := by
    have hdiff : 0 < R * (T' - T) := Int.mul_pos hR (by omega)
    rw [Int.mul_sub] at hdiff
    omega
  have hsRT : sigma * (R * T) < sigma * (R * T') := by
    have hdiff : 0 < sigma * (R * T' - R * T) := Int.mul_pos hsig (by omega)
    rw [Int.mul_sub] at hdiff
    omega
  have hperim : p * (2 * (R + T)) ≤ p * (2 * (R + T')) := by
    exact Int.mul_le_mul_of_nonneg_left (by omega) hp
  omega

theorem gap_tension_scale_invariant : Statement_GapTensionScaleInvariant := by
  intro c_num c_den sigma delta k h
  unfold gapDominatesTension at h ⊢
  have hk2_nn : 0 ≤ k * k := by
    by_cases hk : 0 ≤ k
    · exact Int.mul_nonneg hk hk
    · have hk' : 0 ≤ -k := by omega
      have hsq : k * k = (-k) * (-k) := by rw [Int.neg_mul_neg]
      rw [hsq]
      exact Int.mul_nonneg hk' hk'
  have hscaled : (k * k) * (c_num * sigma) ≤ (k * k) * (c_den * (delta * delta)) :=
    Int.mul_le_mul_of_nonneg_left h hk2_nn
  have hlhs : (k * k) * (c_num * sigma) = c_num * ((k * k) * sigma) := by
    rw [← Int.mul_assoc, Int.mul_comm (k * k) c_num, Int.mul_assoc]
  have hrhs : (k * k) * (c_den * (delta * delta)) = c_den * ((k * delta) * (k * delta)) := by
    have hkd : (k * delta) * (k * delta) = (k * k) * (delta * delta) := by
      rw [Int.mul_assoc, ← Int.mul_assoc delta k delta, Int.mul_comm delta k,
          Int.mul_assoc k delta delta, ← Int.mul_assoc]
    rw [hkd, ← Int.mul_assoc, Int.mul_comm (k * k) c_den, Int.mul_assoc]
  rw [hlhs, hrhs] at hscaled
  exact hscaled

theorem tension_lower_bound_transitive : Statement_TensionLowerBoundTransitive := by
  intro c_num c_den sigma_min sigma delta hc hle hgap
  unfold gapDominatesTension at hgap ⊢
  have hmul : c_num * sigma_min ≤ c_num * sigma :=
    Int.mul_le_mul_of_nonneg_left hle hc
  exact Int.le_trans hmul hgap

theorem su2_su3_casimir_separation : Statement_SU2SU3CasimirSeparation := by
  intro g2 hg2
  constructor
  · have h : 0 < 7 * g2 := Int.mul_pos (by omega) hg2
    omega
  · have h : 0 < 5 * g2 := Int.mul_pos (by omega) hg2
    omega

theorem zero_tension_no_suppression_guard : Statement_ZeroTensionNoSuppressionGuard := by
  intro R T T'
  unfold areaExp
  simp only [Int.zero_mul, Int.add_zero]
theorem string_gap_volume_uniform : Statement_StringGapVolumeUniform := by
  intro c_num c_den sigma_min sigma delta hc hsig hlow hdom L
  have htr := tension_lower_bound_transitive c_num c_den sigma_min (sigma L) (delta L)
    (by omega) (hlow L) (hdom L)
  have hpos_lhs : 0 < c_num * sigma_min := Int.mul_pos hc hsig
  unfold gapDominatesTension at htr
  exact ⟨htr, Int.lt_of_lt_of_le hpos_lhs htr⟩


end YangMillsStringGapInequality

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsStringGapInequality.strict_area_suppression
#print axioms YangMillsStringGapInequality.gap_tension_scale_invariant
#print axioms YangMillsStringGapInequality.tension_lower_bound_transitive
#print axioms YangMillsStringGapInequality.su2_su3_casimir_separation
#print axioms YangMillsStringGapInequality.zero_tension_no_suppression_guard
#print axioms YangMillsStringGapInequality.string_gap_volume_uniform
