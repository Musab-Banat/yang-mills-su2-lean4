# 4D `SU(2)` Lattice Yang–Mills Audit & Lean 4.36.0 Suite (`yang-mills-su2-lean4`)

> **Mandatory Honesty Declaration / بوابة الصدق (حرفيًا):** **لم أثبت المسألة.**
> The Clay Millennium Problem — existence of quantum Yang–Mills theory on ℝ⁴ with a strictly positive continuum mass gap Δ > 0 (Jaffe–Witten 2000) — remains **OPEN**. Nothing in this repository constructs the continuum limit (`a → 0, β → ∞`) or proves a continuum mass gap.

---

## Live Status (`exp/yang-mills`, `R162`, verified 2027-01-01)

- **Lean `4.36.0` Pure-Core Suite (`runs/yang-mills/lean/*.lean`):** **`33/33` files PASS** (`CI #103` green on `1bac272`, re-verified locally on Lean `4.36.0`).
  - **`237` public theorems/lemmas** matched **1:1** against `#print axioms` (strict multiset equality, zero duplicates, strictly within `{propext, Classical.choice, Quot.sound}`).
  - **`47` private helper lemmas** scanned under comment-stripped Layer-1 banned-token checks (`0` `sorry`, `admit`, `sorryAx`, `native_decide`, `bv_decide`, `ofReduceBool`, `trustCompiler`, `axiom`, `unsafe`, `partial`, `implemented_by`, `_native.`).
- **Claims Ledger (`runs/yang-mills/research_claims.json`):** **`83` tracked claims** at `R162`:
  - `A`: `25` formally proved finite/algebraic/discrete statements
  - `B`: `5` conditional bridges (assuming lattice/continuum hypotheses not yet constructed)
  - `C`: `21` finite computational certificates
  - `D`: `1` numerical/empirical evidence
  - `E`: `1` open Clay Millennium target
  - `F`: `30` refuted / insufficient / invalid-scaling guards (explicitly documented dead ends)
- **Integrity Gate (`runs/yang-mills/pre_push_audit.py`):**
  - Enforces non-empty files (`≥ 10` bytes), fail-closed `MANIFEST.sha256` completeness & strict 64-hex SHA-256 verification against all files present in `runs/yang-mills/` (rebuilt on 2027-01-01 after pruning `216` phantom entries and fixing `20` drifted digests), Layer-1 static scan, and optional `--run-lean` 1:1 axiom verification.

## Key Verified Results (Finite Lattice / Strong Coupling Only)

- **Osterwalder–Seiler (1978) reflection positivity** for `SU(2)` Wilson action on finite Euclidean lattices (`β > 0`).
- **Kotecký–Preiss (1986) strong-coupling cluster expansion** at fixed lattice spacing `a = 1` (e.g. `β = 0.0025`, `μ_cert = 0.76259`, `Δ_lat(0.0025) ≥ 3.05036 > 0`), with no continuum extension.
- **Exact `SU(2)` single-plaquette bounds (`R161–R162`):** `d_TV`, Pinsker, Bretagnolle–Huber, and exact Hellinger closed form `H²(β) = 1 - Z₁(β/2)/√Z₁(β)` with two-sided Le Cam sandwich.
- **Detailed logs:** See [`runs/yang-mills/LEMMAS_VERIFIED.md`](runs/yang-mills/LEMMAS_VERIFIED.md) and [`runs/yang-mills/research_claims.json`](runs/yang-mills/research_claims.json).

## Local Verification

```bash
python3 runs/yang-mills/pre_push_audit.py --run-lean --lean-bin lean
```

---

## Authorship & AI Assistance Disclosure

- **Author:** Mus'ab Banat (Independent Researcher, ORCID: [0000-0001-9132-3849](https://orcid.org/0000-0001-9132-3849)).
- **AI Assistance Disclosure:** This repository and its accompanying documentation were developed by the sole human author with documented assistance from AI coding and mathematical-research assistants (*Google Antigravity* and *Google Gemini*) for code/script drafting, Lean 4 proof-tactic exploration, verification automation, and manuscript preparation. All mathematical claims, scope boundaries, limitations, and formal kernel audits are explicitly separated and independently reviewed.
