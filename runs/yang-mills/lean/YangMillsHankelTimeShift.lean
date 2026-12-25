/-
  YangMillsHankelTimeShift.lean — Round R69 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It proves that for ANY finite transfer-matrix spectrum `xs : List (Int × Int)` with
  non-negative weights `c_i ≥ 0` and non-negative eigenvalues `l_i ≥ 0`, the Euclidean
  correlator `G(t) = ∑ c_i l_i^t` is log-convex at EVERY Euclidean time `t : Nat`:
      G(t + 1)^2 ≤ G(t) * G(t + 2),
  via time-shifting the spectrum `shiftSpec t xs` and applying exact Lagrange induction.
  This is the exact discrete-time statement that the effective mass `m_eff(t)` is
  monotonically non-increasing toward the lowest eigenvalue gap for all `t ≥ 0`.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (structural induction on `List (Int × Int)` and `Nat`)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsHankelTimeShift

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

def powInt (b : Int) : Nat → Int
  | 0 => 1
  | n + 1 => powInt b n * b

def G (t : Nat) : List (Int × Int) → Int
  | [] => 0
  | (c, l) :: rest => c * powInt l t + G t rest

def quadForm (l : Int) : List (Int × Int) → Int
  | [] => 0
  | (c, li) :: rest => c * ((li - l) * (li - l)) + quadForm l rest
/-- General spectral reweighting `(c, l) ↦ (c * f l, l)` (e.g. `f l = powInt l t`). -/
def reweightSpec (f : Int → Int) : List (Int × Int) → List (Int × Int)
  | [] => []
  | (c, l) :: rest => (c * f l, l) :: reweightSpec f rest
  
def shiftSpec (t : Nat) : List (Int × Int) → List (Int × Int)
  | [] => []
  | (c, l) :: rest => (c * powInt l t, l) :: shiftSpec t rest

abbrev allWeightsNonneg (xs : List (Int × Int)) : Prop :=
  ∀ p, p ∈ xs → 0 ≤ p.1

abbrev allSpecNonneg (xs : List (Int × Int)) : Prop :=
  ∀ p, p ∈ xs → 0 ≤ p.1 ∧ 0 ≤ p.2

/-- Statement 1 (Time-shifted correlator moment equivalence at `t`, `t+1`, `t+2`):
    `G 0 (shiftSpec t xs) = G t xs`, `G 1 (shiftSpec t xs) = G (t+1) xs`,
    and `G 2 (shiftSpec t xs) = G (t+2) xs`. -/
abbrev Statement_ShiftMomentEquiv : Prop :=
  ∀ (t : Nat) (xs : List (Int × Int)),
    G 0 (shiftSpec t xs) = G t xs ∧
    G 1 (shiftSpec t xs) = G (t + 1) xs ∧
    G 2 (shiftSpec t xs) = G (t + 2) xs

/-- Statement 2 (Non-negativity of shifted weights under non-negative spectrum). -/
abbrev Statement_ShiftWeightsNonneg : Prop :=
  ∀ (t : Nat) (xs : List (Int × Int)),
    allSpecNonneg xs → allWeightsNonneg (shiftSpec t xs)
/-- Statement 2b (General non-negative spectral reweighting preserves `allSpecNonneg`):
    Reusing `allSpecNonneg` directly without duplicating `G` or `powInt`. -/
abbrev Statement_ReweightPreservesNonneg : Prop :=
  ∀ (f : Int → Int) (xs : List (Int × Int)),
    (∀ l : Int, 0 ≤ l → 0 ≤ f l) →
    allSpecNonneg xs →
    allSpecNonneg (reweightSpec f xs)
    
/-- Statement 3 (All-time OS log-convexity for arbitrary finite non-negative spectra):
    For every Euclidean time `t : Nat` and every `xs : List (Int × Int)` with `c_i ≥ 0`
    and `l_i ≥ 0`, `G (t + 1) xs * G (t + 1) xs ≤ G t xs * G (t + 2) xs`. -/
abbrev Statement_AllTimeOSLogConvexity : Prop :=
  ∀ (t : Nat) (xs : List (Int × Int)),
    allSpecNonneg xs →
    G (t + 1) xs * G (t + 1) xs ≤ G t xs * G (t + 2) xs

/-- Statement 4 (All-time monotonicity of effective-mass deficit `G(t)*G(t+2) - G(t+1)^2 ≥ 0`). -/
abbrev Statement_EffectiveMassDeficitNonneg : Prop :=
  ∀ (t : Nat) (xs : List (Int × Int)),
    allSpecNonneg xs →
    0 ≤ G t xs * G (t + 2) xs - G (t + 1) xs * G (t + 1) xs

/-- Statement 5 (Layer-3 Falsification Guard — negative eigenvalue violates shifted positivity):
    For `[(1, -1)]` at odd time `t = 1`, the shifted weight is `-1 < 0`, confirming why
    positivity of the transfer-matrix spectrum `l_i ≥ 0` is essential for all-time OS decay. -/
abbrev Statement_NegativeEigenvalueBreaksShift : Prop :=
  G 1 [(1, -1)] < 0
/-- Exact time-slice decimation `t ↦ 2*t`: squares every transfer-matrix eigenvalue. -/
def decimateSpec : List (Int × Int) → List (Int × Int)
  | [] => []
  | (c, l) :: rest => (c, l * l) :: decimateSpec rest

/-- Statement 6 (Class A — Exact decimation preserves all-time OS log-convexity):
    Under `t ↦ 2*t`, `G (2*(t+1)) xs ^ 2 ≤ G (2*t) xs * G (2*(t+2)) xs` for all `t` and
    every non-negative spectrum `xs`. -/
abbrev Statement_HankelDecimationPreservesPos : Prop :=
  ∀ (t : Nat) (xs : List (Int × Int)),
    allSpecNonneg xs →
    G (2 * (t + 1)) xs * G (2 * (t + 1)) xs ≤ G (2 * t) xs * G (2 * (t + 2)) xs

/-- Statement 7 (Class F guard — Naive subtractive RG weight breaks Reflection Positivity):
    Flipping the lowest-energy mode negative (`[(-2, 1), (1, 2)]`) yields `G 0 xs < 0`. -/
abbrev Statement_SubtractiveRGBreaksRP : Prop :=
  G 0 [(-2, 1), (1, 2)] < 0
/-- General RG time-slice decimation by arbitrary factor `k : Nat`: maps `(c, l) ↦ (c, l^k)`. -/
def decimateSpecK (k : Nat) : List (Int × Int) → List (Int × Int)
  | [] => []
  | (c, l) :: rest => (c, powInt l k) :: decimateSpecK k rest

/-- Statement 8 (Class A — Arbitrary `k`-fold time-slice decimation preserves OS log-convexity):
    For every blocking factor `k : Nat`, every Euclidean time `t : Nat`, and every
    non-negative spectrum `xs`, `G (k*(t+1)) xs ^ 2 ≤ G (k*t) xs * G (k*(t+2)) xs`. -/
abbrev Statement_HankelKDecimationPreservesPos : Prop :=
  ∀ (k t : Nat) (xs : List (Int × Int)),
    allSpecNonneg xs →
    G (k * (t + 1)) xs * G (k * (t + 1)) xs ≤ G (k * t) xs * G (k * (t + 2)) xs
    
-- ============================================================================
-- SECTION 2: PROOF IMPLEMENTATION
-- ============================================================================

private theorem powInt_nonneg (b : Int) (hb : 0 ≤ b) : ∀ n : Nat, 0 ≤ powInt b n
  | 0 => by simp [powInt]
  | n + 1 => Int.mul_nonneg (powInt_nonneg b hb n) hb

private theorem sq_nonneg_int (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have hneg : 0 ≤ -z := by omega
    have hsq : (-z) * (-z) = z * z := by
      rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
    rw [← hsq]
    exact Int.mul_nonneg hneg hneg

private theorem allWeightsNonneg_tail (p : Int × Int) (rest : List (Int × Int))
    (h : allWeightsNonneg (p :: rest)) : allWeightsNonneg rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

private theorem allSpecNonneg_tail (p : Int × Int) (rest : List (Int × Int))
    (h : allSpecNonneg (p :: rest)) : allSpecNonneg rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

private theorem quadForm_expand (l : Int) :
    ∀ (xs : List (Int × Int)),
      quadForm l xs = G 2 xs - 2 * l * G 1 xs + l * l * G 0 xs
  | [] => by
    unfold quadForm G
    omega
  | (ci, li) :: rest => by
    have ih := quadForm_expand l rest
    unfold quadForm G
    rw [ih]
    have hp0 : powInt li 0 = 1 := rfl
    have hp1 : powInt li 1 = li := by change 1 * li = li; exact Int.one_mul li
    have hp2 : powInt li 2 = li * li := by change (1 * li) * li = li * li; rw [Int.one_mul]
    rw [hp0, hp1, hp2, Int.mul_one]
    have hterm : ci * ((li - l) * (li - l)) =
        ci * (li * li) - 2 * l * (ci * li) + l * l * ci := by
      have hd : (li - l) * (li - l) = li * li - 2 * (li * l) + l * l := by
        rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm l li]
        omega
      rw [hd, Int.mul_add, Int.mul_sub]
      have hmid : ci * (2 * (li * l)) = 2 * l * (ci * li) := by
        rw [← Int.mul_assoc ci 2 (li * l), Int.mul_comm ci 2,
            Int.mul_assoc 2 ci (li * l), ← Int.mul_assoc ci li l,
            Int.mul_comm (ci * li) l, ← Int.mul_assoc 2 l (ci * li)]
      have hlast : ci * (l * l) = l * l * ci := Int.mul_comm ci (l * l)
      rw [hmid, hlast]
    have hdist1 : 2 * l * (ci * li + G 1 rest) = 2 * l * (ci * li) + 2 * l * G 1 rest :=
      Int.mul_add (2 * l) (ci * li) (G 1 rest)
    have hdist2 : l * l * (ci + G 0 rest) = l * l * ci + l * l * G 0 rest :=
      Int.mul_add (l * l) ci (G 0 rest)
    rw [hterm, hdist1, hdist2]
    omega

private theorem quadForm_nonneg (l : Int) :
    ∀ (xs : List (Int × Int)),
      allWeightsNonneg xs → 0 ≤ quadForm l xs
  | [], _ => by unfold quadForm; exact Int.le_refl 0
  | (ci, li) :: rest, hnn => by
    have hci : 0 ≤ ci := hnn (ci, li) (List.mem_cons_self ..)
    have hrest : allWeightsNonneg rest := allWeightsNonneg_tail (ci, li) rest hnn
    have hterm : 0 ≤ ci * ((li - l) * (li - l)) :=
      Int.mul_nonneg hci (sq_nonneg_int (li - l))
    have htail : 0 ≤ quadForm l rest := quadForm_nonneg l rest hrest
    unfold quadForm
    omega

private theorem hankel0_cons (c l : Int) (rest : List (Int × Int)) :
    G 0 ((c, l) :: rest) * G 2 ((c, l) :: rest) -
      G 1 ((c, l) :: rest) * G 1 ((c, l) :: rest) =
    (G 0 rest * G 2 rest - G 1 rest * G 1 rest) + c * quadForm l rest := by
  change (c * powInt l 0 + G 0 rest) * (c * powInt l 2 + G 2 rest) -
      (c * powInt l 1 + G 1 rest) * (c * powInt l 1 + G 1 rest) =
      (G 0 rest * G 2 rest - G 1 rest * G 1 rest) + c * quadForm l rest
  have hp0 : powInt l 0 = 1 := rfl
  have hp1 : powInt l 1 = l := by change 1 * l = l; exact Int.one_mul l
  have hp2 : powInt l 2 = l * l := by change (1 * l) * l = l * l; rw [Int.one_mul]
  rw [hp0, hp1, hp2, Int.mul_one, quadForm_expand l rest]
  have hL1 : (c + G 0 rest) * (c * (l * l) + G 2 rest) =
      c * c * (l * l) + c * G 2 rest + c * (l * l * G 0 rest) + G 0 rest * G 2 rest := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have s1 : c * (c * (l * l)) = c * c * (l * l) := by rw [Int.mul_assoc]
    have s2 : G 0 rest * (c * (l * l)) = c * (l * l * G 0 rest) := by
      rw [← Int.mul_assoc, Int.mul_comm (G 0 rest) c, Int.mul_assoc, Int.mul_comm (G 0 rest) (l * l)]
    rw [s1, s2]
    omega
  have hL2 : (c * l + G 1 rest) * (c * l + G 1 rest) =
      c * c * (l * l) + c * (2 * l * G 1 rest) + G 1 rest * G 1 rest := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have t1 : c * l * (c * l) = c * c * (l * l) := by
      rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc l c l, Int.mul_comm l c, Int.mul_assoc]
    have t2 : c * l * G 1 rest + G 1 rest * (c * l) = c * (2 * l * G 1 rest) := by
      rw [Int.mul_comm (G 1 rest) (c * l), Int.mul_assoc c l (G 1 rest), ← Int.mul_add]
      have hd : l * G 1 rest + l * G 1 rest = 2 * l * G 1 rest := by
        have : 2 * l = l + l := by omega
        rw [this, Int.add_mul]
      rw [hd]
    rw [t1]
    omega
  have hR : c * (G 2 rest - 2 * l * G 1 rest + l * l * G 0 rest) =
      c * G 2 rest - c * (2 * l * G 1 rest) + c * (l * l * G 0 rest) := by
    rw [Int.mul_add, Int.mul_sub]
  rw [hL1, hL2, hR]
  omega

private theorem hankel0_nonneg :
    ∀ (xs : List (Int × Int)),
      allWeightsNonneg xs → G 1 xs * G 1 xs ≤ G 0 xs * G 2 xs
  | [], _ => by unfold G; omega
  | (c, l) :: rest, hnn => by
    have hc : 0 ≤ c := hnn (c, l) (List.mem_cons_self ..)
    have hrest : allWeightsNonneg rest := allWeightsNonneg_tail (c, l) rest hnn
    have hih := hankel0_nonneg rest hrest
    have hq := quadForm_nonneg l rest hrest
    have hprod := Int.mul_nonneg hc hq
    have hdec := hankel0_cons c l rest
    omega

theorem shift_moment_equiv : Statement_ShiftMomentEquiv := by
  intro t xs
  induction xs with
  | nil =>
    unfold shiftSpec G
    exact ⟨rfl, rfl, rfl⟩
  | cons p rest ih =>
    rcases p with ⟨c, l⟩
    rcases ih with ⟨ih0, ih1, ih2⟩
    refine ⟨?_, ?_, ?_⟩
    · unfold shiftSpec G
      rw [ih0]
      change c * powInt l t * 1 + G t rest = c * powInt l t + G t rest
      rw [Int.mul_one]
    · unfold shiftSpec G
      rw [ih1]
      change c * powInt l t * (1 * l) + G (t + 1) rest = c * (powInt l t * l) + G (t + 1) rest
      rw [Int.one_mul, Int.mul_assoc]
    · unfold shiftSpec G
      rw [ih2]
      change c * powInt l t * ((1 * l) * l) + G (t + 2) rest = c * ((powInt l t * l) * l) + G (t + 2) rest
      rw [Int.one_mul, Int.mul_assoc, Int.mul_assoc]

theorem shift_weights_nonneg : Statement_ShiftWeightsNonneg := by
  intro t xs hspec
  induction xs with
  | nil =>
    intro p hp
    unfold shiftSpec at hp
    cases hp
  | cons p rest ih =>
    rcases p with ⟨c, l⟩
    have ⟨hc, hl⟩ := hspec (c, l) (List.mem_cons_self ..)
    have hrest := allSpecNonneg_tail (c, l) rest hspec
    intro q hq
    unfold shiftSpec at hq
    cases hq with
    | head => exact Int.mul_nonneg hc (powInt_nonneg l hl t)
    | tail _ hmem => exact ih hrest q hmem
theorem reweight_preserves_nonneg : Statement_ReweightPreservesNonneg := by
  intro f xs hf hspec
  induction xs with
  | nil =>
    intro p hp
    unfold reweightSpec at hp
    cases hp
  | cons p rest ih =>
    rcases p with ⟨c, l⟩
    have ⟨hc, hl⟩ := hspec (c, l) (List.mem_cons_self ..)
    dsimp only at hc hl
    have hrest := allSpecNonneg_tail (c, l) rest hspec
    intro q hq
    unfold reweightSpec at hq
    cases hq with
    | head =>
      dsimp only
      exact ⟨Int.mul_nonneg hc (hf l hl), hl⟩
    | tail _ hmem =>
      exact ih hrest q hmem
      
theorem all_time_os_log_convexity : Statement_AllTimeOSLogConvexity := by
  intro t xs hspec
  have ⟨h0, h1, h2⟩ := shift_moment_equiv t xs
  have hnn := shift_weights_nonneg t xs hspec
  have hbase := hankel0_nonneg (shiftSpec t xs) hnn
  rw [h0, h1, h2] at hbase
  exact hbase

theorem effective_mass_deficit_nonneg : Statement_EffectiveMassDeficitNonneg := by
  intro t xs hspec
  have h := all_time_os_log_convexity t xs hspec
  omega

theorem negative_eigenvalue_breaks_shift : Statement_NegativeEigenvalueBreaksShift := by
  decide
private theorem powInt_sq (l : Int) : ∀ t : Nat, powInt (l * l) t = powInt l (2 * t)
  | 0 => rfl
  | t + 1 => by
    have ih := powInt_sq l t
    have hstep : 2 * (t + 1) = 2 * t + 1 + 1 := by omega
    rw [hstep]
    change powInt (l * l) t * (l * l) = (powInt l (2 * t) * l) * l
    rw [ih, Int.mul_assoc]

private theorem decimate_moment_equiv (t : Nat) :
    ∀ (xs : List (Int × Int)), G t (decimateSpec xs) = G (2 * t) xs
  | [] => rfl
  | (c, l) :: rest => by
    unfold decimateSpec G
    rw [powInt_sq l t, decimate_moment_equiv t rest]

private theorem decimate_preserves_nonneg :
    ∀ (xs : List (Int × Int)), allSpecNonneg xs → allSpecNonneg (decimateSpec xs)
  | [], _ => by
    intro p hp
    unfold decimateSpec at hp
    cases hp
  | (c, l) :: rest, hspec => by
    have ⟨hc, _⟩ := hspec (c, l) (List.mem_cons_self ..)
    dsimp only at hc
    have hrest := allSpecNonneg_tail (c, l) rest hspec
    intro q hq
    unfold decimateSpec at hq
    cases hq with
    | head =>
      dsimp only
      exact ⟨hc, sq_nonneg_int l⟩
    | tail _ hmem =>
      exact decimate_preserves_nonneg rest hrest q hmem

theorem hankel_decimation_preserves_pos : Statement_HankelDecimationPreservesPos := by
  intro t xs hspec
  have hnn := decimate_preserves_nonneg xs hspec
  have hbase := all_time_os_log_convexity t (decimateSpec xs) hnn
  rw [decimate_moment_equiv t xs,
      decimate_moment_equiv (t + 1) xs,
      decimate_moment_equiv (t + 2) xs] at hbase
  exact hbase

theorem subtractive_rg_breaks_rp : Statement_SubtractiveRGBreaksRP := by
  decide
private theorem powInt_add (l : Int) (a : Nat) :
    ∀ b : Nat, powInt l (a + b) = powInt l a * powInt l b
  | 0 => by
    change powInt l a = powInt l a * 1
    rw [Int.mul_one]
  | b + 1 => by
    have ih := powInt_add l a b
    rw [Nat.add_succ]
    change powInt l (a + b) * l = powInt l a * (powInt l b * l)
    rw [ih, Int.mul_assoc]

private theorem powInt_mul (l : Int) (k : Nat) :
    ∀ t : Nat, powInt (powInt l k) t = powInt l (k * t)
  | 0 => rfl
  | t + 1 => by
    have ih := powInt_mul l k t
    rw [Nat.mul_succ, powInt_add l (k * t) k]
    change powInt (powInt l k) t * powInt l k = powInt l (k * t) * powInt l k
    rw [ih]

private theorem decimateK_moment_equiv (k t : Nat) :
    ∀ (xs : List (Int × Int)), G t (decimateSpecK k xs) = G (k * t) xs
  | [] => rfl
  | (c, l) :: rest => by
    unfold decimateSpecK G
    rw [powInt_mul l k t, decimateK_moment_equiv k t rest]

private theorem decimateK_preserves_nonneg (k : Nat) :
    ∀ (xs : List (Int × Int)), allSpecNonneg xs → allSpecNonneg (decimateSpecK k xs)
  | [], _ => by
    intro p hp
    unfold decimateSpecK at hp
    cases hp
  | (c, l) :: rest, hspec => by
    have ⟨hc, hl⟩ := hspec (c, l) (List.mem_cons_self ..)
    dsimp only at hc hl
    have hrest := allSpecNonneg_tail (c, l) rest hspec
    intro q hq
    unfold decimateSpecK at hq
    cases hq with
    | head =>
      dsimp only
      exact ⟨hc, powInt_nonneg l hl k⟩
    | tail _ hmem =>
      exact decimateK_preserves_nonneg k rest hrest q hmem

theorem hankel_k_decimation_preserves_pos : Statement_HankelKDecimationPreservesPos := by
  intro k t xs hspec
  have hnn := decimateK_preserves_nonneg k xs hspec
  have hbase := all_time_os_log_convexity t (decimateSpecK k xs) hnn
  rw [decimateK_moment_equiv k t xs,
      decimateK_moment_equiv k (t + 1) xs,
      decimateK_moment_equiv k (t + 2) xs] at hbase
  exact hbase
  
end YangMillsHankelTimeShift

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsHankelTimeShift.shift_moment_equiv
#print axioms YangMillsHankelTimeShift.shift_weights_nonneg
#print axioms YangMillsHankelTimeShift.reweight_preserves_nonneg
#print axioms YangMillsHankelTimeShift.all_time_os_log_convexity
#print axioms YangMillsHankelTimeShift.effective_mass_deficit_nonneg
#print axioms YangMillsHankelTimeShift.negative_eigenvalue_breaks_shift
#print axioms YangMillsHankelTimeShift.hankel_decimation_preserves_pos
#print axioms YangMillsHankelTimeShift.subtractive_rg_breaks_rp
#print axioms YangMillsHankelTimeShift.hankel_k_decimation_preserves_pos
