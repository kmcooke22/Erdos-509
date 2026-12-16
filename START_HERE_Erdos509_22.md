# Erdős 509: evidence for the bound 2.2

**Start with the [CertXiv replay record](https://certxiv.org/api/v1/jobs/job-a01ff90f6952).** Job `job-a01ff90f6952` actually ran `verify.py` in the hosted read-only, offline Python sandbox at [commit `71b8cfbfbb`](https://github.com/kmcooke22/Erdos-509/commit/71b8cfbfbb36ef9842241a05cad1909b36318c6b). It exited 0. This is the evidence for **TCB-2 on the [V3 paper](https://certxiv.org/abs/certxiv:2612.00118v3)**, not a hosted Lean pass.

```text
PASS: B = 11/5; checked complete rectangle, 35205 nodes, 17603 exact leaf rows
Rejected by height/width/area/radius: [0, 8, 36, 17559]; unresolved: 0
Certified rational clock upper bound: 875316672772849/1000000000000000
```

## Reproduce Proposition 15, not just its counts

Run `python3 -B verify.py` from that checkout, or extract the [standalone archive](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/Erdos509_22_Exact_Replay.zip) and run the same command from its top directory. No external package, network, or write is needed. Do not use `-O`.

- [verify.py](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/verify.py) reconstructs the full tree from one closed root rectangle and compares **every coordinate, category and rational enclosure** in each computed leaf with the [complete gzip trace](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/PROPOSITION15_LEAVES.json.gz). Missing, extra, reordered or edited rows fail the check.
- [certificate_22.py](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/certificate_22.py) is the exact independent implementation: rational enclosures, midpoint rule, and strict discard tests. [The original author script](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/certificate_22_author.py) is a separate provenance artifact and is not what this hosted job ran.
- For clock time `u >= T_hi`, select the outward-rounded lower exponential, without comparing it with an angular sample. For `u < T_hi`, use the last sample whose upper clock value is at most `u`. Equality takes the exponential branch.
- For an example witness, leaf 1 has box `['9/100', '349/3200', '1/100', '81/3200']`, radius-rejection code `3`, and final area lower bound `71540299429383/200000000000000`. The supplied trace has all 17,603 such rows, not just this example.

## Match the paper to the formal statements

The separate Lean proof has a different tree of 24,047 terminal rectangles. [Exact declaration excerpts and archived local axiom receipts](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/REVIEWER_PACKET_22.md) are included for inspection. They are not a new clean hosted result. The sandbox checked Python and read the Lean files as text. A separate hosted kernel build was still pending when this note was prepared.

| Manuscript claim | Exact Lean declaration and source |
|---|---|
| theorem-1a | [`Lemniscate22.theorem1a_exact_product`](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateTheoremOne.lean) |
| theorem-1b | [`Lemniscate22.theorem1b_exact_product`](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateCompactTransfer.lean) |
| theorem-1c | [`Lemniscate22.theorem1c_exact_product_lt_24`](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateTheoremOne.lean) |
| proposition-15 | [`Lemniscate22.proposition15_verified`](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateTheoremTwo.lean) |
| theorem-2a | [`Lemniscate22.theorem2a_exact_22`](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateTheoremTwo.lean) |
| theorem-2b | [`Lemniscate22.theorem2b_exact_22`](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateTheoremTwo.lean) |

- [Formal cover predicate and theorem type](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/LemniscateStatement.lean): positive-degree monic input, finite closed discs, nonnegative radii, and sum of radii at most 11/5.
- [Scalar interface](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/TheoremTwoScalarInterface.lean), [domain reduction](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/Proposition15Bridge.lean), [discard soundness](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/ArithmeticLeaf.lean), [tree coverage](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/RectangleReplay.lean), and [final comparison](https://github.com/kmcooke22/Erdos-509/blob/71b8cfbfbb36ef9842241a05cad1909b36318c6b/lean-theorem-2/Proposition15Final.lean).
- At the pinned GitHub commit, `certxiv.json` selects only `lean-theorem-2`. That folder contains the active `lakefile.lean` and a legacy TOML. In the extracted archive the old TOML is renamed to a text record. The aggregate target is `Erdos509Replay`; Lake and the existing adapter require the pinned Mathlib and external isoperimetry sources. The offline Python check does not depend on those downloads.

This evidence does not prove the conjectured sharp bound 2. The separate 2.172 materials are not part of this replay.

Archive SHA-256: `73f3e7a229c1e2ced90bad38e6c42d049bd203edba33f99208ce7ad4424ebf5a`.
