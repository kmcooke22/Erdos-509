# Lean verification of Theorem 1

Companion to Kevin Cooke's *Covering Polynomial Lemniscates by Discs of Total Radius at Most 2.2*.

| Part | Lean declaration | Source |
| --- | --- | --- |
| 1(a) | `Lemniscate22.theorem1a_exact_product` | `LemniscateTheoremOne.lean` |
| 1(b) | `Lemniscate22.theorem1b_exact_product` | `LemniscateCompactTransfer.lean` |
| 1(c) | `Lemniscate22.theorem1c_exact_product_lt_24` | `LemniscateTheoremOne.lean` |

The first result covers the unit lemniscate of a positive-degree monic complex
polynomial by finitely many closed disks with total radii bounded by the exact
infinite-product constant. The compact-set result bounds the disk-cover infimum
by that constant times logarithmic capacity. The last result verifies that the
constant is strictly less than 2.4. The three declarations depend only on
`propext`, `Classical.choice`, and `Quot.sound`; the kernel receipts are in
`verification/`. This archive does not verify Theorem 2 or Erdős problem 509.

## Rebuilding

With Elan, Python 3, and network access, run from this directory:

```sh
lake update
lake exe cache get
python3 rebuild_isoperimetry_dependency.py
lake env python3 build_modules.py LemniscateTheoremOne LemniscateCompactTransfer
```

The pinned isoperimetric dependency is fetched at build time and is not
redistributed in this archive. The script applies one compatibility patch to it.
Lean is pinned to v4.33.1 and Mathlib to the revision in `lakefile.toml`.

Vendored Apache-2.0 code and adaptations retain their source attribution and
license notices. Sources include JordanPick (b3c9b7cf7358bf81a077d78ad67e6e8247869ddd),
MovingSofa (4d5569131940815f47a9ccf3e90a4c5043c56127), Kim Morrison's isoperimetric
formalization (919aa52aca02625e4525d67d688940261ab5d459), and Google DeepMind's
PaperLib (642cfe616ff9cac7357068d0bb3f4043ef4a7be6).
