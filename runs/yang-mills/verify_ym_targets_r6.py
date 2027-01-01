#!/usr/bin/env python3
"""
R6 Verification Step for 4D SU(2) Lattice Yang-Mills Targets (runs/yang-mills/):
  1. Direct comparison of Kotecky-Preiss (1986) vs Fernandez-Procacci (2007)
     convergence criteria for the 4D SU(2) strong-coupling polymer gas
     (fixed lattice spacing a = 1, K = 20, n_min = 6), using the EXACT
     non-asymptotic Lagrange-inversion tree counting bound from R5 AND the
     rigorous analytic Bessel tail bound from R2.
  2. Exact closed-form calculus optimization of the weight parameter alpha > 0:
       - KP (1986): maximize  alpha * exp(-n_min * alpha)
         => alpha*_KP = 1 / n_min = 1/6 = 0.166667
       - FP (2007): maximize  (exp(alpha) - 1) * exp(-n_min * alpha)
         => alpha*_FP = ln(n_min / (n_min - 1)) = ln(6/5) = 0.182322
     (Because for link-sharing incompatibility, the product over plaquettes
      p in gamma of (1 + pinned_sum(p)) <= exp(alpha * |gamma|) holds as soon
      as pinned_sum(p) <= exp(alpha) - 1, strictly weakening KP's <= alpha.)
  3. Re-certify beta_FP > beta_KP (at fixed a = 1) and the rigorous strong-coupling
     mass gap lower bound Delta_lat(beta) >= 4 * mu_cert at beta = 0.0025 and
     beta = 0.0050.

HONESTY NOTE:
  Does NOT prove the 4D continuum Yang-Mills Existence and Mass Gap Millennium Problem.
  All bounds hold at fixed lattice spacing a = 1 in the strong-coupling regime.
"""
import json, math, platform
from pathlib import Path
from scipy import special


def rho_su2_rigorous_upper(beta: float, two_j_max: int = 20) -> tuple[float, float]:
    i0 = float(special.iv(0, beta))
    i1 = float(special.iv(1, beta))
    partial = sum((d ** 2) * float(special.iv(d, beta)) / i1 for d in range(2, two_j_max + 2))
    D = two_j_max + 2
    r_step = (beta / 2.0) * ((D + 1) / (D ** 2))
    assert r_step < 1.0
    tail = (i0 / i1) * (D ** 2) * ((beta / 2.0) ** D / math.factorial(D)) / (1.0 - r_step)
    return partial + tail, tail


def solve_radius_and_gap(criterion: str, K: int = 20, n_min: int = 6, beta_eval_list=(0.0025, 0.0050)) -> dict:
    c_K = ((K - 1) ** (K - 1)) / ((K - 2) ** (K - 2))
    pref_K = ((K - 1) / (K - 2)) ** K

    if criterion == "KP":
        alpha_star = 1.0 / n_min
        budget = lambda a: a
    elif criterion == "FP":
        alpha_star = math.log(n_min / (n_min - 1))
        budget = lambda a: math.exp(a) - 1.0
    else:
        raise ValueError(criterion)

    def lhs(beta: float, alpha: float, mu: float = 0.0) -> float:
        r, _ = rho_su2_rigorous_upper(beta)
        q = c_K * r * math.exp(alpha + mu)
        if q >= 1.0:
            return float("inf")
        return (K + 1) * (pref_K / c_K) * (q ** n_min) / (1.0 - q)

    # Certified convergence radius beta_crit (mu = 0)
    lo, hi = 1e-6, 0.05
    for _ in range(80):
        mid = 0.5 * (lo + hi)
        if lhs(mid, alpha_star, 0.0) <= budget(alpha_star):
            lo = mid
        else:
            hi = mid
    beta_crit = lo

    # Certified decay rates mu_cert at beta_eval_list
    gaps = {}
    for b in beta_eval_list:
        if b >= beta_crit:
            gaps[str(b)] = {"certified": False, "mu": 0.0, "gap_4mu": 0.0}
            continue
        lo_m, hi_m = 0.0, 10.0
        for _ in range(80):
            mid = 0.5 * (lo_m + hi_m)
            if lhs(b, alpha_star, mid) <= budget(alpha_star):
                lo_m = mid
            else:
                hi_m = mid
        gaps[str(b)] = {
            "certified": True,
            "mu": lo_m,
            "gap_4mu": 4.0 * lo_m,
        }

    return {
        "criterion": criterion,
        "exact_alpha_star": alpha_star,
        "rhs_budget_at_alpha_star": budget(alpha_star),
        "effective_budget_factor": budget(alpha_star) * math.exp(-n_min * alpha_star),
        "certified_beta_crit": beta_crit,
        "gaps_at_beta": gaps,
    }


def main():
    out_dir = Path(__file__).resolve().parent
    kp = solve_radius_and_gap("KP")
    fp = solve_radius_and_gap("FP")

    # Verify strict algebraic FP > KP gain
    budget_gain = fp["effective_budget_factor"] / kp["effective_budget_factor"]
    beta_gain = fp["certified_beta_crit"] / kp["certified_beta_crit"]

    res = {
        "audit_round": "R6",
        "run_id": "ym-su2-20261221-r6",
        "honesty_gate_verbatim": "لم أثبت المسألة",
        "environment": {
            "python": platform.python_version(),
            "scipy": __import__("scipy").__version__,
            "lean4_installed_in_sandbox": False,
        },
        "kp_1986_exact_alpha": kp,
        "fp_2007_exact_alpha": fp,
        "comparison_fp_vs_kp": {
            "budget_gain_ratio": budget_gain,
            "beta_crit_gain_ratio": beta_gain,
            "fp_strictly_improves_kp": bool(beta_gain > 1.0 and budget_gain > 1.0),
        },
        "passed": bool(beta_gain > 1.0 and fp["gaps_at_beta"]["0.005"]["certified"]),
    }
    (out_dir / "verification_results_r6.json").write_text(
        json.dumps(res, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    print(json.dumps(res, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
