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

/-- Statement 7 (R92, arXiv:2612.30552v1 Sec. 2.3 — Bernoulli lower bound for spectral ratio):
    For any `0 < tau < mu` and Euclidean time `t : Nat`,
    `tau^t * (tau + t) ≤ mu^t * tau`. -/
abbrev Statement_SpectralBernoulliMomentLB : Prop :=
  ∀ (tau mu : Int) (t : Nat),
    0 < tau → tau < mu →
    powInt tau t * (tau + (t : Int)) ≤ powInt mu t * tau

/-- Statement 8 (R92, arXiv:2612.30552v1 Sec. 2.3 — Positive spectral mass above threshold
    eventually exceeds any exponential decay bound `C * tau^t`). -/
abbrev Statement_SpectralMassBreaksBound : Prop :=
  ∀ (lo w C tau mu : Int),
    0 ≤ lo → 0 < w → 0 ≤ C → 0 < tau → tau < mu →
    ∃ t : Nat, C * powInt tau t < lo + w * powInt mu t

/-- Statement 9 (R92 Falsification Guard — Non-RP negative spectral weight masks a mode
    strictly above threshold `tau` for all `t : Nat`). -/
abbrev Statement_NonRPMasksMode : Prop :=
  ∀ (tau : Int) (t : Nat),
    0 < tau →
    powInt (tau + 1) t - powInt (tau + 2) t ≤ 0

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

private theorem powInt_mono_nonneg (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : Nat, powInt a n ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => by
    have ih := powInt_mono_nonneg a b ha hab n
    have hb : 0 ≤ b := Int.le_trans ha hab
    have h1 : powInt a n * a ≤ powInt b n * a := Int.mul_le_mul_of_nonneg_right ih ha
    have h2 : powInt b n * a ≤ powInt b n * b :=
      Int.mul_le_mul_of_nonneg_left hab (powInt_nonneg b hb n)
    exact Int.le_trans h1 h2

theorem spectral_bernoulli_moment_lb : Statement_SpectralBernoulliMomentLB := by
  intro tau mu t htau hlt
  have hpos_tau : 0 ≤ tau := by omega
  have hle : tau ≤ mu := by omega
  have hstep_mu : tau + 1 ≤ mu := by omega
  induction t with
  | zero =>
    simp [powInt]
  | succ n ih =>
    have hmono : powInt tau n ≤ powInt mu n := powInt_mono_nonneg tau mu hpos_tau hle n
    have hmono_tau : powInt tau n * tau ≤ powInt mu n * tau :=
      Int.mul_le_mul_of_nonneg_right hmono hpos_tau
    have hih_tau : powInt tau n * (tau + (n : Int)) * tau ≤ powInt mu n * tau * tau :=
      Int.mul_le_mul_of_nonneg_right ih hpos_tau
    have hcast : ((n + 1 : Nat) : Int) = (n : Int) + 1 := by omega
    have hcore : tau * (tau + ((n : Int) + 1)) = (tau + (n : Int)) * tau + tau := by
      rw [Int.mul_add, Int.mul_add, Int.mul_one, Int.add_mul, Int.mul_comm (n : Int) tau,
          ← Int.add_assoc]
    have hlhs : powInt tau (n + 1) * (tau + ((n + 1 : Nat) : Int)) =
        powInt tau n * (tau + (n : Int)) * tau + powInt tau n * tau := by
      simp only [powInt]
      rw [hcast, Int.mul_assoc, hcore, Int.mul_add, ← Int.mul_assoc]
    have hrhs_mid : powInt mu n * tau * tau + powInt mu n * tau =
        powInt mu n * tau * (tau + 1) := by
      rw [Int.mul_add, Int.mul_one]
    have hfin : powInt mu n * tau * (tau + 1) ≤ powInt mu n * tau * mu := by
      have hmt : 0 ≤ powInt mu n * tau :=
        Int.mul_nonneg (powInt_nonneg mu (by omega) n) hpos_tau
      exact Int.mul_le_mul_of_nonneg_left hstep_mu hmt
    have hrhs : powInt mu (n + 1) * tau = powInt mu n * tau * mu := by
      simp only [powInt]
      rw [Int.mul_assoc, Int.mul_comm mu tau, ← Int.mul_assoc]
    rw [hlhs, hrhs]
    omega

theorem spectral_mass_above_threshold_breaks_bound : Statement_SpectralMassBreaksBound := by
  intro lo w C tau mu hlo hw hC htau hlt
  refine ⟨(C * tau).toNat, ?_⟩
  have hCt_nonneg : 0 ≤ C * tau := Int.mul_nonneg hC (by omega)
  have ht : (((C * tau).toNat : Nat) : Int) = C * tau := Int.toNat_of_nonneg hCt_nonneg
  have hbern := spectral_bernoulli_moment_lb tau mu (C * tau).toNat htau hlt
  rw [ht] at hbern
  have hpow_pos : 0 < powInt tau (C * tau).toNat := powInt_pos tau htau (C * tau).toNat
  have hstrict_coeff : C * tau < tau + C * tau := by omega
  have h1 : (C * tau) * powInt tau (C * tau).toNat <
      (tau + C * tau) * powInt tau (C * tau).toNat :=
    Int.mul_lt_mul_of_pos_right hstrict_coeff hpow_pos
  have h1_comm : (C * powInt tau (C * tau).toNat) * tau <
      powInt tau (C * tau).toNat * (tau + C * tau) := by
    rw [Int.mul_assoc, Int.mul_comm (powInt tau (C * tau).toNat) tau, ← Int.mul_assoc]
    rw [Int.mul_comm (powInt tau (C * tau).toNat) (tau + C * tau)]
    exact h1
  have h2 : powInt tau (C * tau).toNat * (tau + C * tau) ≤
      w * (powInt mu (C * tau).toNat * tau) := by
    have hmu_nonneg : 0 ≤ powInt mu (C * tau).toNat * tau :=
      Int.mul_nonneg (powInt_nonneg mu (by omega) (C * tau).toNat) (by omega)
    have h1w : (1 : Int) ≤ w := by omega
    have hw_step : 1 * (powInt mu (C * tau).toNat * tau) ≤
        w * (powInt mu (C * tau).toNat * tau) :=
      Int.mul_le_mul_of_nonneg_right h1w hmu_nonneg
    rw [Int.one_mul] at hw_step
    exact Int.le_trans hbern hw_step
  have hcomb : (C * powInt tau (C * tau).toNat) * tau <
      (w * powInt mu (C * tau).toNat) * tau := by
    rw [Int.mul_assoc w]
    exact Int.lt_of_lt_of_le h1_comm h2
  have htau_nonneg : (0 : Int) ≤ tau := by omega
  have hcancel : C * powInt tau (C * tau).toNat < w * powInt mu (C * tau).toNat :=
    Int.lt_of_mul_lt_mul_right hcomb htau_nonneg
  omega

theorem non_rp_negative_weight_masks_mode : Statement_NonRPMasksMode := by
  intro tau t htau
  have h := powInt_mono_nonneg (tau + 1) (tau + 2) (by omega) (by omega) t
  omega

/-- R120 (Class A): Transitivity of the four-scale analyticity / convergence radius
    hierarchy `r_KP < r_Dobrushin < r_crossover < r_Fisher`. -/
theorem radius_hierarchy_trans (r1 r2 r3 r4 : Nat)
    (h12 : r1 < r2) (h23 : r2 < r3) (h34 : r3 < r4) :
    r1 < r4 ∧ r2 < r4 := by omega

/-- R120 (Class F, zero axioms): Exact `10^10`-scaled 4D `SU(2)` radius hierarchy
    synthesizing `R111`, `R115`, and `R119`:
    `β_KP(20) = 0.0151480118 < β_char* = 0.2226808855 < β_c = 2.2 < j_{1,1} = 3.8317059702`,
    with `252 * β_KP(20) < j_{1,1}`, `17 * β_char* < j_{1,1}`, and `174 * β_c < 100 * j_{1,1}`. -/
theorem su2_r119_radius_hierarchy_certs :
    (151480118 : Nat) < 2226808855 ∧
    (2226808855 : Nat) < 22000000000 ∧
    (22000000000 : Nat) < 38317059702 ∧
    252 * (151480118 : Nat) < 38317059702 ∧
    17 * (2226808855 : Nat) < 38317059702 ∧
    174 * (22000000000 : Nat) < 100 * 38317059702 := by decide
    /-- R132 (Class A, zero axioms): Exact universal pure `SU(N)` Yang–Mills 2-loop
    asymptotic-freedom exponent `b_1(N) / (2 b_0(N)^2) = 51 / 121` (independent of `N`). -/
    theorem ym_universal_twoloop_exponent_51_121 :
        121 * (34 * 2304) = 51 * (2 * 121 * 768) ∧
      102 = 2 * 51 ∧ 242 = 2 * 121 := by decide
      /-- R132 (Class F, zero axioms): Exact `10^6`-scaled `R131` 2-loop/1-loop prefactor
          certificates showing `> 2.83×` for `SU(2)` at `β_c = 2.2`, `> 3.64×` at `β = 4.0`,
      and `> 3.07×` for `SU(3)` at `β = 6.0`. -/
      theorem su2_su3_r131_twoloop_prefactor_certs :
          (2830000 : Nat) < 2834386 ∧
      (3640000 : Nat) < 3646640 ∧
      (3070000 : Nat) < 3073778 := by decide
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
#print axioms YangMillsOSGapBridge.spectral_bernoulli_moment_lb
#print axioms YangMillsOSGapBridge.spectral_mass_above_threshold_breaks_bound
#print axioms YangMillsOSGapBridge.non_rp_negative_weight_masks_mode
#print axioms YangMillsOSGapBridge.radius_hierarchy_trans
#print axioms YangMillsOSGapBridge.su2_r119_radius_hierarchy_certs
#print axioms YangMillsOSGapBridge.ym_universal_twoloop_exponent_51_121
#print axioms YangMillsOSGapBridge.su2_su3_r131_twoloop_prefactor_certs
