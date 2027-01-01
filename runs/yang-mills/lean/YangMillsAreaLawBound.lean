/-
  YangMillsAreaLawBound.lean — Round R63 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It formalizes exact, universally quantified algebraic bridge lemmas for the
  Wilson loop area law (confinement), geometric dominance of area over perimeter,
  and exact Creutz-ratio extraction of string tension σ (invariant under arbitrary
  constant and perimeter renormalization terms).

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (universally quantified over Int / Nat)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsAreaLawBound

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

/-- Non-negative integer power `b ^ n` over `Int`, avoiding external imports. -/
def powInt (b : Int) : Nat → Int
  | 0 => 1
  | n + 1 => powInt b n * b

/-- Log-Wilson loop linear model with constant renormalization `c0`, perimeter
    coefficient `p`, and string tension `sigma`. -/
def logWilson (c0 p sigma R T : Int) : Int :=
  -c0 - p * (2 * (R + T)) - sigma * (R * T)

/-- Statement 1 (Area strictly dominates perimeter for `R, T ≥ 5`):
    For all integers `R, T : Int` with `5 ≤ R` and `5 ≤ T`, `2 * (R + T) < R * T`. -/
abbrev Statement_AreaDominatesPerimeter : Prop :=
  ∀ (R T : Int), 5 ≤ R → 5 ≤ T → 2 * (R + T) < R * T

/-- Statement 2 (Monotonicity of area-law upper bound under `R → R + 1` or `T → T + 1`):
    In cleared-denominator form for `0 ≤ num_C`, `0 ≤ q ≤ den`, adding `dA : Nat`
    units of area satisfies `num_C * powInt q (A + dA) ≤ num_C * powInt q A * powInt den dA`. -/
abbrev Statement_AreaLawMonotone : Prop :=
  ∀ (num_C q den : Int) (A dA : Nat),
    0 ≤ num_C → 0 ≤ q → q ≤ den →
    num_C * powInt q (A + dA) ≤ num_C * powInt q A * powInt den dA

/-- Statement 3 (Exact Creutz-ratio extraction of `-sigma`, independent of `c0` and `p`):
    For any `c0, p, sigma, R, T : Int`,
    `logWilson c0 p sigma R T + logWilson c0 p sigma (R - 1) (T - 1)
     - logWilson c0 p sigma R (T - 1) - logWilson c0 p sigma (R - 1) T = -sigma`. -/
abbrev Statement_CreutzExtractsNegSigma : Prop :=
  ∀ (c0 p sigma R T : Int),
    logWilson c0 p sigma R T + logWilson c0 p sigma (R - 1) (T - 1)
      - logWilson c0 p sigma R (T - 1) - logWilson c0 p sigma (R - 1) T = -sigma

/-- Statement 4 (Strict positivity of extracted string tension under positive `sigma`):
    For any `c0, p, sigma, R, T : Int` with `0 < sigma`, the negated Creutz ratio
    is strictly positive and equals `sigma`. -/
abbrev Statement_PositiveSigmaSurvivesRenorm : Prop :=
  ∀ (c0 p sigma R T : Int),
    0 < sigma →
    0 < -(logWilson c0 p sigma R T + logWilson c0 p sigma (R - 1) (T - 1)
      - logWilson c0 p sigma R (T - 1) - logWilson c0 p sigma (R - 1) T)

/-- Statement 5 (Layer-3 Falsification Guard — perimeter-only law yields zero Creutz ratio):
    When `sigma = 0`, any perimeter term `-p * 2 * (R + T)` cancels identically
    across all `c0, p, R, T : Int`, proving a perimeter law cannot mimic confinement. -/
abbrev Statement_PerimeterOnlyZeroCreutz : Prop :=
  ∀ (c0 p R T : Int),
    logWilson c0 p 0 R T + logWilson c0 p 0 (R - 1) (T - 1)
      - logWilson c0 p 0 R (T - 1) - logWilson c0 p 0 (R - 1) T = 0
/-- Statement 6 (Volume-uniform string-tension lower bound via Creutz ratios across all `L : Nat`):
    Reusing `logWilson` and `creutz_extracts_neg_sigma` directly without duplicating definitions.
    If for every box volume `L : Nat`, `c0 L, p L` vary arbitrarily with `L` while
    `0 < sigma_min ≤ sigma L`, then the negated Creutz ratio is uniformly bounded below by
    `sigma_min > 0` for every box volume `L` and loop `(R, T)`. -/
abbrev Statement_CreutzVolumeUniformTension : Prop :=
  ∀ (c0 p sigma : Nat → Int) (sigma_min R T : Int),
    0 < sigma_min →
    (∀ L : Nat, sigma_min ≤ sigma L) →
    ∀ L : Nat,
      sigma_min ≤ -(logWilson (c0 L) (p L) (sigma L) R T
        + logWilson (c0 L) (p L) (sigma L) (R - 1) (T - 1)
        - logWilson (c0 L) (p L) (sigma L) R (T - 1)
        - logWilson (c0 L) (p L) (sigma L) (R - 1) T) ∧
      0 < sigma_min


-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem powInt_nonneg (b : Int) (hb : 0 ≤ b) : ∀ n : Nat, 0 ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_nonneg (powInt_nonneg b hb n) hb

private theorem powInt_le_powInt (q den : Int) (hq : 0 ≤ q) (hle : q ≤ den) :
    ∀ n : Nat, powInt q n ≤ powInt den n
  | 0 => by simp [powInt]
  | n + 1 => by
    have ih : powInt q n ≤ powInt den n := powInt_le_powInt q den hq hle n
    have hqn : 0 ≤ powInt q n := powInt_nonneg q hq n
    have hden : 0 ≤ den := by omega
    have h1 : powInt q n * q ≤ powInt q n * den := Int.mul_le_mul_of_nonneg_left hle hqn
    have h2 : powInt q n * den ≤ powInt den n * den := Int.mul_le_mul_of_nonneg_right ih hden
    exact Int.le_trans h1 h2

private theorem powInt_add (b : Int) (m : Nat) :
    ∀ n : Nat, powInt b (m + n) = powInt b m * powInt b n
  | 0 => by
    change powInt b m = powInt b m * 1
    rw [Int.mul_one]
  | n + 1 => by
    change powInt b (m + n) * b = powInt b m * (powInt b n * b)
    rw [powInt_add b m n, Int.mul_assoc]

theorem area_dominates_perimeter : Statement_AreaDominatesPerimeter := by
  intro R T hR hT
  have h1 : 0 ≤ (R - 2) * (T - 2) := Int.mul_nonneg (by omega) (by omega)
  have hexp : (R - 2) * (T - 2) = R * T - 2 * R - 2 * T + 4 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    omega
  have hgt : 4 < (R - 2) * (T - 2) := by
    have hge : 3 * 3 ≤ (R - 2) * (T - 2) :=
      Int.le_trans (Int.mul_le_mul_of_nonneg_right (by omega : (3 : Int) ≤ R - 2) (by decide : (0 : Int) ≤ 3))
        (Int.mul_le_mul_of_nonneg_left (by omega : (3 : Int) ≤ T - 2) (by omega))
    omega
  omega

theorem area_law_monotone : Statement_AreaLawMonotone := by
  intro num_C q den A dA hC hq hle
  have hadd : powInt q (A + dA) = powInt q A * powInt q dA := powInt_add q A dA
  have hpow_le : powInt q dA ≤ powInt den dA := powInt_le_powInt q den hq hle dA
  have hpref : 0 ≤ num_C * powInt q A := Int.mul_nonneg hC (powInt_nonneg q hq A)
  rw [hadd, ← Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_left hpow_le hpref

theorem creutz_extracts_neg_sigma : Statement_CreutzExtractsNegSigma := by
  intro c0 p sigma R T
  unfold logWilson
  have ha1 : (R - 1) * (T - 1) = R * T - R - T + 1 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    omega
  have ha2 : R * (T - 1) = R * T - R := by
    rw [Int.mul_sub, Int.mul_one]
  have ha3 : (R - 1) * T = R * T - T := by
    rw [Int.sub_mul, Int.one_mul]
  rw [ha1, ha2, ha3]
  have hm1 : sigma * (R * T - R - T + 1) = sigma * (R * T) - sigma * R - sigma * T + sigma := by
    rw [Int.mul_add, Int.mul_sub, Int.mul_sub, Int.mul_one]
  have hm2 : sigma * (R * T - R) = sigma * (R * T) - sigma * R := by
    rw [Int.mul_sub]
  have hm3 : sigma * (R * T - T) = sigma * (R * T) - sigma * T := by
    rw [Int.mul_sub]
  rw [hm1, hm2, hm3]
  have hp1 : p * (2 * (R + T)) = 2 * (p * R) + 2 * (p * T) := by
    rw [Int.mul_add, Int.mul_add]
    have h2r : p * (2 * R) = 2 * (p * R) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h2t : p * (2 * T) = 2 * (p * T) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    rw [h2r, h2t]
  have hp2 : p * (2 * (R - 1 + (T - 1))) = 2 * (p * R) + 2 * (p * T) - 4 * p := by
    have hinner : 2 * (R - 1 + (T - 1)) = 2 * R + 2 * T - 4 := by omega
    rw [hinner, Int.mul_sub, Int.mul_add]
    have h2r : p * (2 * R) = 2 * (p * R) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h2t : p * (2 * T) = 2 * (p * T) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h4 : p * 4 = 4 * p := Int.mul_comm p 4
    rw [h2r, h2t, h4]
  have hp3 : p * (2 * (R + (T - 1))) = 2 * (p * R) + 2 * (p * T) - 2 * p := by
    have hinner : 2 * (R + (T - 1)) = 2 * R + 2 * T - 2 := by omega
    rw [hinner, Int.mul_sub, Int.mul_add]
    have h2r : p * (2 * R) = 2 * (p * R) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h2t : p * (2 * T) = 2 * (p * T) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h2 : p * 2 = 2 * p := Int.mul_comm p 2
    rw [h2r, h2t, h2]
  have hp4 : p * (2 * (R - 1 + T)) = 2 * (p * R) + 2 * (p * T) - 2 * p := by
    have hinner : 2 * (R - 1 + T) = 2 * R + 2 * T - 2 := by omega
    rw [hinner, Int.mul_sub, Int.mul_add]
    have h2r : p * (2 * R) = 2 * (p * R) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h2t : p * (2 * T) = 2 * (p * T) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
    have h2 : p * 2 = 2 * p := Int.mul_comm p 2
    rw [h2r, h2t, h2]
  rw [hp1, hp2, hp3, hp4]
  omega

theorem positive_sigma_survives_renorm : Statement_PositiveSigmaSurvivesRenorm := by
  intro c0 p sigma R T hsig
  rw [creutz_extracts_neg_sigma c0 p sigma R T]
  omega

theorem perimeter_only_zero_creutz : Statement_PerimeterOnlyZeroCreutz := by
  intro c0 p R T
  rw [creutz_extracts_neg_sigma c0 p 0 R T]
  omega

theorem creutz_volume_uniform_tension : Statement_CreutzVolumeUniformTension := by
  intro c0 p sigma sigma_min R T hpos hlow L
  rw [creutz_extracts_neg_sigma (c0 L) (p L) (sigma L) R T]
  have hL := hlow L
  exact ⟨by omega, hpos⟩


end YangMillsAreaLawBound

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsAreaLawBound.area_dominates_perimeter
#print axioms YangMillsAreaLawBound.area_law_monotone
#print axioms YangMillsAreaLawBound.creutz_extracts_neg_sigma
#print axioms YangMillsAreaLawBound.positive_sigma_survives_renorm
#print axioms YangMillsAreaLawBound.perimeter_only_zero_creutz
#print axioms YangMillsAreaLawBound.creutz_volume_uniform_tension
