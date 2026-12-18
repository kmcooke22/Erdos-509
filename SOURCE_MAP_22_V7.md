# Exact theorem and dependency sources

All declarations below are in namespace `Lemniscate22` unless otherwise stated.

| Manuscript claim | Endpoint | Direct source |
|---|---|---|
| 1(a), attained finite closed-disc cover, positive-degree monic complex polynomial | `theorem1a_exact_product` | [LemniscateTheoremOne.lean](lean-theorem-2/LemniscateTheoremOne.lean) |
| 1(b), covering infimum for compact planar set scaled by capacity | `theorem1b_exact_product` | [LemniscateCompactTransfer.lean](lean-theorem-2/LemniscateCompactTransfer.lean) |
| 1(c), strict product upper bound 12/5 | `theorem1c_exact_product_lt_24` | [LemniscateTheoremOne.lean](lean-theorem-2/LemniscateTheoremOne.lean) |
| Proposition 15 for explicitly defined angular clock | `proposition15_angular` | [Proposition15Final.lean](lean-theorem-2/Proposition15Final.lean) |
| Proposition 15 consumed by last-merger proof | `proposition15_verified` | [LemniscateTheoremTwo.lean](lean-theorem-2/LemniscateTheoremTwo.lean), [scalar interface](lean-theorem-2/TheoremTwoScalarInterface.lean) |
| 2(a), attained finite cover at cost 11/5 | `theorem2a_exact_22` | [endpoint](lean-theorem-2/LemniscateTheoremTwo.lean), [statement](lean-theorem-2/LemniscateStatement.lean) |
| 2(b), compact-set covering infimum at cost 11/5 times capacity | `theorem2b_exact_22` | [LemniscateTheoremTwo.lean](lean-theorem-2/LemniscateTheoremTwo.lean) |

* [Capacity foundations](lean-theorem-2/PaperLib/Analysis/Complex/LogarithmicCapacity/Basic.lean), [conditional merger assembly](lean-theorem-2/LemniscateTheoremTwoConditional.lean), [actual last merger](lean-theorem-2/TheoremTwoMergerStep.lean).
* [Actual normalized perimeter clock agrees with angular clock](lean-theorem-2/LensActualClockBridge.lean), [normalized area lower bound](lean-theorem-2/LensClockGeneralLower.lean), [inverse branch](lean-theorem-2/LensClockInverse.lean), [defined envelope](lean-theorem-2/DefinedLensClock.lean), [saturation cutoff](lean-theorem-2/ClockSaturation.lean).
* [Squared B scaling](lean-theorem-2/MergerScalarMinimum.lean), [bridge into certified rectangle](lean-theorem-2/Proposition15Bridge.lean), [leaf inequalities](lean-theorem-2/ArithmeticLeaf.lean), [rectangle coverage](lean-theorem-2/RectangleReplay.lean).
