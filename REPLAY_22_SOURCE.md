# Erdős 509: one-command replay of the 2.2 paper

Run from the repository root at the pinned revision:

```sh
python3 replay.py
```

Requires Python 3, Git, Elan or the Lean 4.33.1 executables on PATH, network access for a first-time dependency fetch, and sufficient time and memory to build about 1,500 article modules. `leanchecker` ships with the pinned Lean toolchain. Do not run Python with `-O`. Existing Mathlib caches are optional. The entry point refuses success unless **both** the independent witness check and the Lean checks finish. A partial pass is visible in the output but not returned as a successful replay. This command is for a local machine or an ordinary CI runner, not CertXiv's Python sandbox.

| Gate | Always executed | Scope |
| --- | --- | --- |
| Python | `audit_witnesses.py` checks `PROPOSITION15_LEAVES.json.gz` independently, without importing the original certificate generator. | 35,205 nodes, 17,603 exact rational witnesses, depth 20; rejections 0/8/36/17,559. Conditional on the manuscript's analytic enclosure formulas and reduction, not verification of the entire paper. |
| Lean | `lake build`, run `Erdos509Replay.lean` for the exact seven axiom rows, and run `leanchecker --fresh Erdos509Replay`. | Five theorem endpoints and both forms of Proposition 15. Only the standard axioms are permitted. No prebuilt project objects are required. |

Source base: [GitHub commit a2c9763](https://github.com/kmcooke22/Erdos-509/tree/a2c9763e26bd4895e65d84712f1e86c4c38863da), the same immutable proof-source revision named by the [CertXiv v6 record](https://certxiv.org/api/v1/papers/certxiv:2612.00118v6). The Lean proof sources, independent Python auditor and witness data are unchanged from that commit. Packaging additions are this file, the unified driver, source index and manifest; the old TOML remains as historical repository material; the active configuration is lakefile.lean. Mathlib and its transitive dependencies are pinned in [the checked-in Lake manifest](lean-theorem-2/lake-manifest.json). The existing Lake setup downloads a separately distributed isoperimetry dependency at its immutable commit and applies the existing compatibility patch; the runner must permit that pinned dependency fetch if the source is not already present. A local pass is not evidence that a hosted runner permits it.

The corresponding plain-text `PROPOSITION15_LEAVES.tsv` and metadata JSON are included for inspection; the independent auditor reads the canonical gzip JSON witness bytes.

## Claim and source inspection

The five theorem endpoints and exact scalar interface are listed in [the six-claim index](lemniscate_22_claim_mappings_v5.json). See the [source map](SOURCE_MAP_22_V7.md) for the actual definitions, clock joins and last-merger assembly. This repository contains the directly browsable source and evidence; no replay step unpacks a ZIP. The v6 manuscript metadata and its earlier independent hosted Python run are not evidence that this unified command, or a hosted Lean job, passed.

For CertXiv's native lanes, use `audit_witnesses.py` as the Python entry with `lean-theorem-2` as the separate Lean project. The supplied installer and unified driver should not be substituted into the read-only Python sandbox.
