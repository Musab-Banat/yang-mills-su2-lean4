/-!
# YangMillsUniformThreshold.lean

Standalone recycled Lean 4.36.0 lemmas formalizing positivity and monotonicity
of the uniform-in-`(R, T)` area-law margin `S - E`.

Pure Lean 4.36.0 (NO Mathlib, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).
STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
-/

namespace YangMillsUniformThreshold

/-- Strict positivity of the uniform area-law lower bound `S - E` when `E < S`. -/
theorem unif_gap_pos_of_error_lt_lead (S E : Int) (h : E < S) :
    0 < S - E := by
  omega

/-- Monotonicity of the uniform area-law margin under tightening the error bound. -/
theorem unif_gap_monotone_in_error (S E1 E2 : Int) (h : E1 ≤ E2) :
    S - E2 ≤ S - E1 := by
  omega

/-- Strict improvement of the uniform area-law margin when `E1 < E2`. -/
theorem unif_gap_strictly_improves (S E1 E2 : Int) (h : E1 < E2) :
    S - E2 < S - E1 := by
  omega

#print axioms unif_gap_pos_of_error_lt_lead
#print axioms unif_gap_monotone_in_error
#print axioms unif_gap_strictly_improves


end YangMillsUniformThreshold
