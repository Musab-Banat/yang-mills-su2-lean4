/-
  YangMillsTargets.lean
  Target toolchain: Lean 4.36.0 (standard library / self-contained core lemmas,
  zero `sorry`, zero extra axioms beyond standard Lean core).

  Formalizes the algebraic core of:
    (1) Finite-lattice Osterwalder-Schrader Reflection Positivity (factorized
        positive-coefficient crossing kernel preserves non-negativity).
    (2) Abstract Kotecky-Preiss inductive bound (algebraic step for polymer
        weight domination).

  HONESTY NOTE:
    These lemmas do NOT prove the 4D continuum Yang-Mills Existence and Mass Gap
    Millennium Prize Problem.
-/

namespace YangMillsTargets

/-- Integer square helper for zero-import core Lean 4.36.0. -/
def sqInt (z : Int) : Int := z * z

/-- Non-negativity of `sqInt z = z * z`. -/
theorem sqInt_nonneg (z : Int) : 0 ≤ sqInt z := by
  unfold sqInt
  if h : 0 ≤ z then
    exact Int.mul_nonneg h h
  else
    have hneg : 0 ≤ -z := by omega
    have hmul : 0 ≤ (-z) * (-z) := Int.mul_nonneg hneg hneg
    rw [Int.neg_mul_neg] at hmul
    exact hmul

/-- Weighted sum of squares representing a factorized OS crossing kernel. -/
def weightedSumSq : List (Int × Int) → Int
  | [] => 0
  | (w, v) :: rest => w * sqInt v + weightedSumSq rest

/-- Algebraic core of Osterwalder-Schrader Reflection Positivity. -/
theorem weightedSumSq_nonneg (xs : List (Int × Int))
    (hw : ∀ p ∈ xs, 0 ≤ p.1) : 0 ≤ weightedSumSq xs := by
  induction xs with
  | nil =>
      simp [weightedSumSq]
  | cons hd tl ih =>
      simp only [weightedSumSq]
      have h1 : 0 ≤ hd.1 := hw hd (by simp)
      have h2 : 0 ≤ sqInt hd.2 := sqInt_nonneg hd.2
      have h3 : 0 ≤ hd.1 * sqInt hd.2 := Int.mul_nonneg h1 h2
      have h4 : 0 ≤ weightedSumSq tl :=
        ih (fun p hp => hw p (by simp [hp]))
      omega

/-- Algebraic core of Kotecky-Preiss domination step:
    `S ≤ A → 0 ≤ M → M * S ≤ M * A`. -/
theorem kp_domination_step (S A M : Int) (hSA : S ≤ A) (hM : 0 ≤ M) :
    M * S ≤ M * A := by
  have hdiff : 0 ≤ A - S := by omega
  have hmul : 0 ≤ M * (A - S) := Int.mul_nonneg hM hdiff
  rw [Int.mul_sub] at hmul
  omega

#print axioms sqInt_nonneg
#print axioms weightedSumSq_nonneg
#print axioms kp_domination_step

end YangMillsTargets
