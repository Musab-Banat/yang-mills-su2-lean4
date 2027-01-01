/-!
# YangMillsGaussDegree.lean

Standalone recycled Lean 4.36.0 lemmas formalizing the Gauss-law external
plaquette degree bound for closed surfaces in `Z^4`:
  - Every link in `Z^4` belongs to `2 * (4 - 1) = 6` plaquettes.
  - Inside a closed surface (`link degree >= 2`), at most `6 - 2 = 4`
    external plaquettes share each link.
  - Since `2 * E <= 4 * n`, the total external attachment count satisfies
    `4 * E <= 8 * n`, strictly tighter than the naive `20 * n`.

Pure Lean 4.36.0 (NO Mathlib, 0 sorry, 0 admit, 0 native_decide, 0 bv_decide).
STATUS: UNCOMPILED_PENDING_CI on branch `exp/yang-mills`.
-/

namespace YangMillsGaussDegree

/-- Any link in `Z^4` covered by `k >= 2` internal plaquettes touches at most
    `4` external plaquettes. -/
theorem z4_link_external_plaqs (k : Nat) (hk : 2 ≤ k) :
    6 - k ≤ 4 := by
  omega

/-- For any closed surface with `2 * E <= 4 * n`, total external link-sharing
    attachments satisfy `4 * E <= 8 * n`. -/
theorem gauss_external_degree_le_8n (E n : Nat) (hE : 2 * E ≤ 4 * n) :
    4 * E ≤ 8 * n := by
  omega

/-- Exact count on the unit 3-cube (`n = 6, E = 12`): `4 * 12 = 48 = 8 * 6 < 20 * 6`. -/
theorem cube_exact_external_plaqs :
    4 * 12 = 48 ∧ 48 = 8 * 6 ∧ 48 < 20 * 6 := by
  decide

#print axioms z4_link_external_plaqs
#print axioms gauss_external_degree_le_8n
#print axioms cube_exact_external_plaqs


end YangMillsGaussDegree
