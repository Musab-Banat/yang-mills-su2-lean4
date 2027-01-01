#!/usr/bin/env python3
"""Pre-push integrity audit for Musab-Banat/yang-mills-su2-lean4 (runs/yang-mills/).

Checks:
  1. No empty/placeholder files (< 10 bytes) accidentally staged inside runs/yang-mills/.
  2. Fail-closed MANIFEST.sha256 completeness & strict 64-hex SHA-256 verification
     against all files present in runs/yang-mills/ (use --write-manifest to rebuild).
  3. Comment-stripped Layer-1 banned-token check on all lean/*.lean files.
  4. Optional --run-lean runs Lean 4.36.0 with strict 1:1 multiset #print axioms
     audit matching .github/workflows/yang-mills-ci.yml.
"""
from __future__ import annotations

import argparse
import hashlib
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

DIR = Path(__file__).resolve().parent
MANIFEST = DIR / "MANIFEST.sha256"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
BANNED_RE = re.compile(
    r"\b(sorry|admit|sorryAx|native_decide|bv_decide|ofReduceBool|trustCompiler|axiom|unsafe|partial|implemented_by)\b|_native\."
)


def strip_comments(src: str) -> str:
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        if depth == 0 and src[i : i + 2] == "--":
            j = src.find("\n", i)
            if j == -1:
                break
            i = j
        elif src[i : i + 2] == "/-":
            depth += 1
            i += 2
        elif depth > 0 and src[i : i + 2] == "-/":
            depth -= 1
            i += 2
        elif depth == 0:
            out.append(src[i])
            i += 1
        else:
            if src[i] == "\n":
                out.append("\n")
            i += 1
    return "".join(out)


def list_files() -> list[str]:
    return sorted(
        p.relative_to(DIR).as_posix()
        for p in DIR.rglob("*")
        if p.is_file() and "__pycache__" not in p.parts and p.name != "MANIFEST.sha256"
    )


def check_non_empty(rels: list[str]) -> None:
    tiny = [r for r in rels if (DIR / r).stat().st_size < 10]
    if tiny:
        sys.exit(f"FAIL: empty/tiny (<10B) placeholder file(s) found: {tiny}")
    print(f"[OK] Non-empty check: {len(rels)}/{len(rels)} files >= 10 bytes.")


def check_manifest(rels: list[str], write: bool) -> None:
    if write:
        lines = [f"{hashlib.sha256((DIR / r).read_bytes()).hexdigest()}  {r}" for r in rels]
        MANIFEST.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"[OK] Wrote MANIFEST.sha256 ({len(lines)} entries).")
        return
    if not MANIFEST.is_file():
        sys.exit(f"FAIL: missing {MANIFEST}")
    entries: dict[str, str] = {}
    for idx, ln in enumerate(MANIFEST.read_text(encoding="utf-8").splitlines(), 1):
        m = re.fullmatch(r"([0-9a-f]{64})  ([^ ]+)", ln)
        if not m:
            sys.exit(f"FAIL: malformed line {idx} in MANIFEST.sha256: {ln!r}")
        entries[m.group(2)] = m.group(1)
    unlisted = sorted(set(rels) - set(entries))
    missing = sorted(set(entries) - set(rels))
    if unlisted or missing:
        sys.exit(
            f"FAIL: MANIFEST.sha256 completeness mismatch: "
            f"unlisted={len(unlisted)} ({unlisted[:5]}), missing={len(missing)} ({missing[:5]})"
        )
    for r in rels:
        got = hashlib.sha256((DIR / r).read_bytes()).hexdigest()
        if got != entries[r]:
            sys.exit(f"FAIL: SHA256 mismatch on {r}: got {got}, expected {entries[r]}")
    print(f"[OK] MANIFEST.sha256: {len(rels)}/{len(rels)} files match strictly (0 unlisted, 0 missing).")


def check_lean(run_lean: bool, lean_bin: str) -> None:
    lean_files = sorted((DIR / "lean").glob("*.lean"))
    decl_pat = re.compile(
        r"^\s*(?:@\[[^\]]+\]\s*)*((?:(?:private|protected|noncomputable)\s+)*)(?:theorem|lemma)\s+([A-Za-z_][A-Za-z0-9_']*)",
        re.M,
    )
    total_pub = 0
    total_priv = 0
    for lf in lean_files:
        clean = strip_comments(lf.read_text(encoding="utf-8"))
        scan_clean = re.sub(r"#print\s+axioms\b", "", clean)
        hit = BANNED_RE.search(scan_clean)
        if hit:
            sys.exit(f"FAIL: banned token {hit.group(0)!r} in {lf.relative_to(DIR)}")
        if not run_lean:
            continue
        p = subprocess.run([lean_bin, str(lf)], capture_output=True, text=True)
        out = (p.stdout or "") + (p.stderr or "")
        if p.returncode != 0:
            sys.exit(f"FAIL: lean failed on {lf.name} (rc={p.returncode}):\n{out[-2000:]}")
        pub, priv = [], []
        for mods, tname in decl_pat.findall(clean):
            (priv if "private" in mods.split() else pub).append(tname)
        norm, buf, in_br = [], "", False
        for raw in out.splitlines():
            s = raw.strip()
            if not in_br:
                if "depends on axioms:" in s and "[" in s and "]" not in s:
                    buf, in_br = s, True
                elif s.startswith("'") and s.endswith("'") and "depends on axioms" not in s:
                    buf = s
                elif buf and ("depends on axioms:" in s or "does not depend on any axioms" in s):
                    comb = buf + " " + s
                    buf = ""
                    if "depends on axioms:" in comb and "[" in comb and "]" not in comb:
                        buf, in_br = comb, True
                    else:
                        norm.append(comb)
                else:
                    if buf:
                        norm.append(buf)
                        buf = ""
                    norm.append(s)
            else:
                buf += " " + s
                if "]" in s:
                    norm.append(buf)
                    buf, in_br = "", False
        if buf:
            norm.append(buf)
        printed_full = []
        for line in norm:
            m = re.search(r"'([^']+)'\s+depends on axioms:\s*\[([^\]]*)\]", line)
            if m:
                printed_full.append(m.group(1))
                bad = {a.strip() for a in m.group(2).split(",") if a.strip()} - ALLOWED
                if bad:
                    sys.exit(f"FAIL: non-whitelist axioms in {m.group(1)}: {sorted(bad)}")
            else:
                m0 = re.search(r"'([^']+)'\s+does not depend on any axioms", line)
                if m0:
                    printed_full.append(m0.group(1))
        if not printed_full:
            sys.exit(f"FAIL: missing #print axioms output in {lf.name}")
        dups = [k for k, v in Counter(printed_full).items() if v > 1]
        if dups:
            sys.exit(f"FAIL: duplicate #print axioms in {lf.name}: {dups}")
        missing = list((Counter(pub) - Counter([fn.rsplit(".", 1)[-1] for fn in printed_full])).elements())
        if missing:
            sys.exit(f"FAIL: 1:1 #print axioms mismatch in {lf.name}; missing={missing}")
        total_pub += len(pub)
        total_priv += len(priv)
    if run_lean:
        print(f"[OK] Lean 4.36.0 1:1 audit: {len(lean_files)}/{len(lean_files)} PASS ({total_pub} public, {total_priv} private).")
    else:
        print(f"[OK] Layer-1 static scan: {len(lean_files)}/{len(lean_files)} Lean files clean.")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--write-manifest", action="store_true", help="Regenerate MANIFEST.sha256")
    ap.add_argument("--run-lean", action="store_true", help="Compile all lean/*.lean files with 1:1 axiom check")
    ap.add_argument("--lean-bin", default="lean", help="Path to Lean 4.36.0 binary")
    args = ap.parse_args()

    rels = list_files()
    check_non_empty(rels)
    check_manifest(rels, args.write_manifest)
    check_lean(args.run_lean, args.lean_bin)
    print("PRE_PUSH_AUDIT PASS (yang-mills-su2-lean4).")


if __name__ == "__main__":
    main()
