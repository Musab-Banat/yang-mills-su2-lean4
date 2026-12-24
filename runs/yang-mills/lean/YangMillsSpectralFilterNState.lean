/-
  YangMillsSpectralFilterNState.lean — Round R67 (2026-12-24)
  Pure Lean 4.36.0 Core (0 imports, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).

  SCOPE & HONESTY GATE:
  «لم أثبت المسألة»
  This module does NOT prove the 4D Clay Yang–Mills existence and mass gap theorem.
  It generalizes R65 (2-state) and R66 (3-state) to an arbitrary finite spectrum
  `xs : List (Int × Int)` of `N` pairs `(c_i, lam_i)` with non-negative weights
  `c_i ≥ 0`, proving the full finite-state Osterwalder–Schrader Hankel
  log-convexity inequality `G(1)^2 ≤ G(0) * G(2)` by exact Lagrange induction.

  Layer-3 Formal Statement Review structure:
  - Section 1: Pure definitions & formal statement signatures (separated from proofs)
  - Section 2: Proof implementation (structural induction on `List (Int × Int)`)
  - Section 3: Explicit #print axioms audit (strict whitelist:
               {propext, Classical.choice, Quot.sound})
-/

namespace YangMillsSpectralFilterNState

-- ============================================================================
-- SECTION 1: CORE DEFINITIONS & LAYER-3 FORMAL STATEMENT SIGNATURES
-- ============================================================================

def G0 : List (Int × Int) → Int
  | [] => 0
  | (c, _) :: rest => c + G0 rest

def G1 : List (Int × Int) → Int
  | [] => 0
  | (c, l) :: rest => c * l + G1 rest

def G2 : List (Int × Int) → Int
  | [] => 0
  | (c, l) :: rest => c * (l * l) + G2 rest

/-- Shifted second moment `∑ c_i (l_i - l)^2`, written directly over `List (Int × Int)`. -/
def quadForm (l : Int) : List (Int × Int) → Int
  | [] => 0
  | (c, li) :: rest => c * ((li - l) * (li - l)) + quadForm l rest

/-- All spectral weights in the list are non-negative. -/
abbrev allWeightsNonneg (xs : List (Int × Int)) : Prop :=
  ∀ p, p ∈ xs → 0 ≤ p.1

/-- `2×2` Hankel determinant `G(0)*G(2) - G(1)^2`. -/
def hankel (xs : List (Int × Int)) : Int :=
  G0 xs * G2 xs - G1 xs * G1 xs

/-- Statement 1 (Non-negativity of the shifted second moment `∑ c_i (l_i - l)^2`). -/
abbrev Statement_QuadFormNonneg : Prop :=
  ∀ (l : Int) (xs : List (Int × Int)),
    allWeightsNonneg xs → 0 ≤ quadForm l xs

/-- Statement 2 (Exact Lagrange-induction step for the Hankel determinant):
    `hankel ((c, l) :: rest) = hankel rest + c * quadForm l rest`. -/
abbrev Statement_HankelConsDecomp : Prop :=
  ∀ (c l : Int) (rest : List (Int × Int)),
    hankel ((c, l) :: rest) = hankel rest + c * quadForm l rest

/-- Statement 3 (General N-state OS Hankel log-convexity inequality):
    For any finite list `xs` with non-negative spectral weights, `G1(xs)^2 ≤ G0(xs) * G2(xs)`. -/
abbrev Statement_NStateHankelNonneg : Prop :=
  ∀ (xs : List (Int × Int)),
    allWeightsNonneg xs → G1 xs * G1 xs ≤ G0 xs * G2 xs

/-- Statement 4 (Strict positive curvature whenever head overlaps a distinct excited state):
    If `0 < c`, `p ∈ rest` with `0 < p.1`, `p.2 ≠ l`, and all weights in `rest` are non-negative,
    then `0 < hankel ((c, l) :: rest)`. -/
abbrev Statement_NStateStrictLogConvexity : Prop :=
  ∀ (c l : Int) (rest : List (Int × Int)) (p : Int × Int),
    0 < c → allWeightsNonneg rest → p ∈ rest → 0 < p.1 → p.2 ≠ l →
    0 < hankel ((c, l) :: rest)

/-- Statement 5 (Layer-3 Falsification Guard — empty and singleton spectra have zero curvature). -/
abbrev Statement_EmptySingletonZeroHankel : Prop :=
  ∀ (c l : Int), hankel [] = 0 ∧ hankel [(c, l)] = 0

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

private theorem allWeightsNonneg_tail (p : Int × Int) (rest : List (Int × Int))
    (h : allWeightsNonneg (p :: rest)) : allWeightsNonneg rest := by
  intro q hq
  exact h q (List.mem_cons_of_mem p hq)

private theorem quadForm_expand (l : Int) :
    ∀ (xs : List (Int × Int)),
      quadForm l xs = G2 xs - 2 * l * G1 xs + l * l * G0 xs
  | [] => by
    unfold quadForm G0 G1 G2
    omega
  | (ci, li) :: rest => by
    have ih := quadForm_expand l rest
    unfold quadForm G0 G1 G2
    rw [ih]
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
    have hdist1 : 2 * l * (ci * li + G1 rest) = 2 * l * (ci * li) + 2 * l * G1 rest :=
      Int.mul_add (2 * l) (ci * li) (G1 rest)
    have hdist2 : l * l * (ci + G0 rest) = l * l * ci + l * l * G0 rest :=
      Int.mul_add (l * l) ci (G0 rest)
    rw [hterm, hdist1, hdist2]
    omega

theorem quadForm_nonneg : Statement_QuadFormNonneg := by
  intro l xs hnn
  induction xs with
  | nil =>
    unfold quadForm
    exact Int.le_refl 0
  | cons p rest ih =>
    rcases p with ⟨ci, li⟩
    have hci : 0 ≤ ci := hnn (ci, li) (List.mem_cons_self ..)
    have hrest : allWeightsNonneg rest := allWeightsNonneg_tail (ci, li) rest hnn
    have hterm : 0 ≤ ci * ((li - l) * (li - l)) :=
      Int.mul_nonneg hci (sq_nonneg_int (li - l))
    have htail : 0 ≤ quadForm l rest := ih hrest
    unfold quadForm
    omega

private theorem quadForm_pos_of_mem (l : Int) (p : Int × Int) :
    ∀ (xs : List (Int × Int)),
      allWeightsNonneg xs → p ∈ xs → 0 < p.1 → p.2 ≠ l →
      0 < quadForm l xs
  | [], _, hmem, _, _ => by
    cases hmem
  | (ci, li) :: rest, hnn, hmem, hp1, hp2 => by
    have hrest : allWeightsNonneg rest := allWeightsNonneg_tail (ci, li) rest hnn
    have hci : 0 ≤ ci := hnn (ci, li) (List.mem_cons_self ..)
    have hterm_nn : 0 ≤ ci * ((li - l) * (li - l)) :=
      Int.mul_nonneg hci (sq_nonneg_int (li - l))
    unfold quadForm
    cases hmem with
    | head =>
      have hterm_pos : 0 < ci * ((li - l) * (li - l)) :=
        Int.mul_pos hp1 (sq_pos_of_ne_zero (li - l) (by omega))
      have htail_nn : 0 ≤ quadForm l rest := quadForm_nonneg l rest hrest
      omega
    | tail _ htail_mem =>
      have htail_pos : 0 < quadForm l rest :=
        quadForm_pos_of_mem l p rest hrest htail_mem hp1 hp2
      omega

theorem hankel_cons_decomp : Statement_HankelConsDecomp := by
  intro c l rest
  unfold hankel
  change (c + G0 rest) * (c * (l * l) + G2 rest) -
      (c * l + G1 rest) * (c * l + G1 rest) =
      G0 rest * G2 rest - G1 rest * G1 rest + c * quadForm l rest
  rw [quadForm_expand l rest]
  have hL1 : (c + G0 rest) * (c * (l * l) + G2 rest) =
      c * c * (l * l) + c * G2 rest + c * (l * l * G0 rest) + G0 rest * G2 rest := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have s1 : c * (c * (l * l)) = c * c * (l * l) := by rw [Int.mul_assoc]
    have s2 : G0 rest * (c * (l * l)) = c * (l * l * G0 rest) := by
      rw [← Int.mul_assoc, Int.mul_comm (G0 rest) c, Int.mul_assoc, Int.mul_comm (G0 rest) (l * l)]
    rw [s1, s2]
    omega
  have hL2 : (c * l + G1 rest) * (c * l + G1 rest) =
      c * c * (l * l) + c * (2 * l * G1 rest) + G1 rest * G1 rest := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
    have t1 : c * l * (c * l) = c * c * (l * l) := by
      rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_assoc l c l, Int.mul_comm l c, Int.mul_assoc]
    have t2 : c * l * G1 rest + G1 rest * (c * l) = c * (2 * l * G1 rest) := by
      rw [Int.mul_comm (G1 rest) (c * l)]
      have hd : 2 * l * G1 rest = l * G1 rest + l * G1 rest := by
        rw [Int.mul_add]
        have : 2 * l = l + l := by omega
        rw [this, Int.add_mul]
      rw [Int.mul_assoc c l (G1 rest)]
      rw [← Int.mul_add]
      have h2 : l * G1 rest + l * G1 rest = 2 * l * G1 rest := by
        have : 2 * l = l + l := by omega
        rw [this, Int.add_mul]
      rw [h2]
    rw [t1]
    omega
  have hR : c * (G2 rest - 2 * l * G1 rest + l * l * G0 rest) =
      c * G2 rest - c * (2 * l * G1 rest) + c * (l * l * G0 rest) := by
    rw [Int.mul_add, Int.mul_sub]
  rw [hL1, hL2, hR]
  omega

theorem n_state_hankel_nonneg : Statement_NStateHankelNonneg := by
  intro xs hnn
  have hge : 0 ≤ hankel xs := by
    induction xs with
    | nil =>
      unfold hankel G0 G1 G2
      omega
    | cons p rest ih =>
      rcases p with ⟨c, l⟩
      have hc : 0 ≤ c := hnn (c, l) (List.mem_cons_self ..)
      have hrest : allWeightsNonneg rest := allWeightsNonneg_tail (c, l) rest hnn
      have hih : 0 ≤ hankel rest := ih hrest
      have hq : 0 ≤ quadForm l rest := quadForm_nonneg l rest hrest
      have hprod : 0 ≤ c * quadForm l rest := Int.mul_nonneg hc hq
      rw [hankel_cons_decomp c l rest]
      omega
  unfold hankel at hge
  omega

theorem n_state_strict_log_convexity : Statement_NStateStrictLogConvexity := by
  intro c l rest p hc hrest hmem hp1 hp2
  rw [hankel_cons_decomp c l rest]
  have hrest_ge : 0 ≤ hankel rest := by
    have h := n_state_hankel_nonneg rest hrest
    unfold hankel
    omega
  have hq_pos : 0 < quadForm l rest := quadForm_pos_of_mem l p rest hrest hmem hp1 hp2
  have hprod_pos : 0 < c * quadForm l rest := Int.mul_pos hc hq_pos
  omega

theorem empty_and_singleton_zero_hankel : Statement_EmptySingletonZeroHankel := by
  intro c l
  constructor
  · unfold hankel G0 G1 G2
    omega
  · rw [hankel_cons_decomp c l []]
    unfold hankel quadForm G0 G1 G2
    omega

end YangMillsSpectralFilterNState

-- ============================================================================
-- SECTION 3: EXPLICIT #print axioms AUDIT
-- ============================================================================
#print axioms YangMillsSpectralFilterNState.quadForm_nonneg
#print axioms YangMillsSpectralFilterNState.hankel_cons_decomp
#print axioms YangMillsSpectralFilterNState.n_state_hankel_nonneg
#print axioms YangMillsSpectralFilterNState.n_state_strict_log_convexity
#print axioms YangMillsSpectralFilterNState.empty_and_singleton_zero_hankel
