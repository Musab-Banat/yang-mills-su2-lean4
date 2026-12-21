/-
  YangMillsTargets.lean
  Target toolchain: Lean 4.36.0 (core only; zero sorry/native_decide/bv_decide).
  Honesty note: Helper lemmas over Int only; does NOT prove 4D continuum Yang-Mills.
-/
namespace YangMillsTargets

def sqInt (z : Int) : Int := z * z

theorem sqInt_nonneg (z : Int) : 0 ≤ sqInt z := by
  unfold sqInt
  exact Int.mul_self_nonneg z

def weightedSumSq : List (Int × Int) → Int
  | [] => 0
  | (w, v) :: rest => w * sqInt v + weightedSumSq rest

theorem weightedSumSq_nonneg (xs : List (Int × Int))
    (hw : ∀ p ∈ xs, 0 ≤ p.1) : 0 ≤ weightedSumSq xs := by
  induction xs with
  | nil =>
      simp [weightedSumSq]
  | cons hd tl ih =>
      simp only [weightedSumSq]
      have h1 : 0 ≤ hd.1 := hw hd (List.mem_cons_self ..)
      have h2 : 0 ≤ sqInt hd.2 := sqInt_nonneg hd.2
      have h3 : 0 ≤ hd.1 * sqInt hd.2 := Int.mul_nonneg h1 h2
      have h4 : 0 ≤ weightedSumSq tl :=
        ih (fun p hp => hw p (List.mem_cons_of_mem hd hp))
      exact Int.add_nonneg h3 h4

theorem kp_domination_step (S A M : Int) (hSA : S ≤ A) (hM : 0 ≤ M) :
    M * S ≤ M * A :=
  Int.mul_le_mul_of_nonneg_left hSA hM

end YangMillsTargets
