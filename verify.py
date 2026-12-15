#!/usr/bin/env python3
"""Proposition 15 exact replay and complete archived leaf verification."""
import gzip
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
import certificate_22 as c

ROOT = (c.Q(9, 100), c.Q(7, 10), c.Q(1, 100), c.Q(1, 2))
EXPECTED = [0, 8, 36, 17559]

def require(p, message):
    if not p:
        raise ValueError(message)

def verify(path):
    require(__debug__, "Run without -O; the exact enclosure module uses assertions.")
    with gzip.open(path, "rt", encoding="ascii") as inp:
        trace = json.load(inp)
    meta = {"sqrt3_baseline_upper": str(c.b0), "log7half_upper": str(c.log7half),
            "clock_upper": str(c.T_hi), "nodes": 35205, "rejections": EXPECTED}
    require(all(trace.get(k) == v for k, v in meta.items()), "Trace metadata mismatch")
    rows = trace["rows"]
    require(len(rows) == sum(EXPECTED), "Wrong number of supplied leaf rows")
    stack = [(*ROOT, 0)]
    total, index, furthest = 0, 0, 0
    categories = [0] * 4
    while stack:
        t0, t1, m0, m1, depth = stack.pop()
        total += 1
        furthest = max(depth, furthest)
        witness = c.discard(t0, t1, m0, m1)
        if witness:
            kind, *bounds = witness
            expected = [str(q) for q in (t0, t1, m0, m1)] + [kind] + [str(q) for q in bounds]
            require(index < len(rows) and rows[index] == expected, f"Box/witness mismatch at leaf {index+1}")
            index += 1
            categories[kind] += 1
            continue
        require(depth < 60 and total < 35205, "Unresolved rectangle")
        if c.Q(4, 5) * (t1-t0) > m1-m0:
            mid = (t0+t1)/2
            stack.extend([(mid,t1,m0,m1,depth+1), (t0,mid,m0,m1,depth+1)])
        else:
            mid = (m0+m1)/2
            stack.extend([(t0,t1,mid,m1,depth+1), (t0,t1,m0,mid,depth+1)])
    require(total == 35205 == 2*index-1 and index == len(rows)
            and categories == EXPECTED and furthest == 20, "Incomplete subdivision")
    print(f"PASS: B = 11/5; checked complete rectangle, {total} nodes, {index} exact leaf rows")
    print(f"Rejected by height/width/area/radius: {categories}; unresolved: 0")
    print(f"Certified rational clock upper bound: {c.T_hi}")

if __name__ == "__main__":
    try:
        verify(Path(__file__).with_name("PROPOSITION15_LEAVES.json.gz"))
    except (ValueError, OSError, KeyError, TypeError) as e:
        sys.exit(f"FAIL: {e}")
