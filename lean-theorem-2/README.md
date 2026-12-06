# Lean verification of Theorem 2 (private checkpoint)

This package checks parts 2(a) and 2(b) of Kevin Cooke's *Covering Polynomial Lemniscates by Discs of Total Radius at Most 2.2*. The result is not a proof of the conjectural bound 2. Theorem 2(a) is an actual finite closed-disk cover of each positive-degree monic complex polynomial's unit lemniscate with total radii at most 11/5. Theorem 2(b) bounds the disk-cover infimum of a compact planar set by 11/5 times its logarithmic capacity.

Main declarations: `Lemniscate22.theorem2a_exact_22` and `Lemniscate22.theorem2b_exact_22` in `LemniscateTheoremTwo.lean`. The last-merger geometry and the exact Proposition 15 replay are linked in this file. See `verification/` for the kernel axiom receipts. Only propext, Classical.choice, and Quot.sound appear for the final declarations.

## Rebuild

From the unpacked directory, with Elan, Python 3, and network access:

```sh
lake update
lake exe cache get
python3 rebuild_isoperimetry_dependency.py
lake env python3 build_modules.py LemniscateTheoremTwo
```

The certificate contains many independent Lean files, so a clean replay can take substantial time. The external isoperimetric dependency is fetched from its pinned release and is not redistributed here. Vendored files preserve attribution and license notices.
