# Evidence for the 2.2 bound

This companion covers the 2.2 manuscript, not the conjectural bound 2 or the separate 2.172 computation.

## Proposition 15: exact rational replay

Run `python3 certificate_22.py --json proposition15_leaves.json` using Python 3's standard library. The runnable script reconstructs the manuscript's deterministic subdivision, rather than claiming to be an archived copy of the first script. It reproduces 35,205 processed boxes and 17,603 discarded leaves: 8 by width, 36 by the area bound, and 17,559 by the radius bound. The complete rational leaf trace is [compressed here](PROPOSITION15_LEAVES.json.gz); the [short receipt](PROPOSITION15_PYTHON.txt) also records the upper clock endpoint.

In each box the area lower bound is B² times the minimum of the lower-coefficient quadratic on the relaxed width interval, rounded down. The last radius test is performed by squaring only after verifying that the gap is positive. The explicit rational upper endpoint for the clock is 875316672772849 / 10^15. The Python calculation and Lean certificate are separate replays, with different subdivisions.

## Lean statements and prior kernel receipts

| Paper result | Lean declaration | Source |
| --- | --- | --- |
| Theorem 1(a) | `Lemniscate22.theorem1a_exact_product` | [LemniscateTheoremOne.lean](lean-theorem-1/LemniscateTheoremOne.lean) |
| Theorem 1(b) | `Lemniscate22.theorem1b_exact_product` | [LemniscateCompactTransfer.lean](lean-theorem-1/LemniscateCompactTransfer.lean) |
| Theorem 1(c) | `Lemniscate22.theorem1c_exact_product_lt_24` | [LemniscateTheoremOne.lean](lean-theorem-1/LemniscateTheoremOne.lean) |
| Proposition 15, analytic bridge | `Lemniscate22.proposition15_angular` | [Proposition15Final.lean](lean-theorem-2/Proposition15Final.lean), [Proposition15Bridge.lean](lean-theorem-2/Proposition15Bridge.lean) |
| Proposition 15, manuscript form | `Lemniscate22.proposition15_verified` | [LemniscateTheoremTwo.lean](lean-theorem-2/LemniscateTheoremTwo.lean) |
| Theorem 2(a) | `Lemniscate22.theorem2a_exact_22` | [LemniscateTheoremTwo.lean](lean-theorem-2/LemniscateTheoremTwo.lean) |
| Theorem 2(b) | `Lemniscate22.theorem2b_exact_22` | [LemniscateTheoremTwo.lean](lean-theorem-2/LemniscateTheoremTwo.lean) |

The checked clock cutoff is in [ClockSaturation.lean](lean-theorem-2/ClockSaturation.lean). The [local kernel receipts](LEAN_AXIOM_RECEIPTS.txt) report only the standard Lean axioms for these endpoints. They do not claim a CertXiv-hosted pass. The separately fetched isoperimetric dependency is documented in the Lean projects' readmes.
