#!/usr/bin/env python3
"""Fail unless the independent exact witness audit AND full Lean audit pass."""
import os
import re
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
LEAN = ROOT / "lean-theorem-2"
EXPECTED = set("theorem1a_exact_product theorem1b_exact_product theorem1c_exact_product_lt_24 theorem2a_exact_22 theorem2b_exact_22 proposition15_angular proposition15_verified".split())
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def run(args, cwd, capture=False):
    print("+", " ".join(args), flush=True)
    result = subprocess.run(args, cwd=cwd, check=True, text=True,
                            stdout=subprocess.PIPE if capture else None,
                            stderr=subprocess.STDOUT if capture else None)
    if capture:
        print(result.stdout, end="", flush=True)
    return result.stdout

def main():
    os.environ.setdefault("LEAN_NUM_THREADS", "2")
    run([sys.executable, "-I", "audit_witnesses.py"], ROOT)
    version = run(["lake", "env", "lean", "--version"], LEAN, True)
    if "version 4.33.1," not in version:
        raise ValueError("This package requires Lean 4.33.1.")
    run(["lake", "build"], LEAN)
    report = run(["lake", "env", "lean", "Erdos509Replay.lean"], LEAN, True)
    rows = re.findall(r"'Lemniscate22\.(\w+)' depends on axioms: \[([^\]]*)\]", report)
    if len(rows) != len(EXPECTED) or {key for key, _ in rows} != EXPECTED:
        raise ValueError("Missing or duplicated endpoint axiom results.")
    for key, axioms in rows:
        actual = {x.strip() for x in axioms.split(",") if x.strip()}
        if not actual <= ALLOWED:
            raise ValueError(f"Unexpected axioms for {key}: {sorted(actual - ALLOWED)}")
    run(["lake", "env", "leanchecker", "--fresh", "Erdos509Replay"], LEAN)
    print("PASS: independent Proposition 15 witness audit AND all seven Lean endpoint checks.", flush=True)

if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as exc:
        if exc.stdout:
            print(exc.stdout, file=sys.stderr, end="")
        sys.exit(f"FAIL: {exc}")
    except (OSError, ValueError) as exc:
        sys.exit(f"FAIL: {exc}")
