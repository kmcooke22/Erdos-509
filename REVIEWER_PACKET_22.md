# Reviewer packet: the Erdős 509 bound 2.2

This single document puts the evidence omitted from the CertXiv v2 review dossier directly in view. The executable archive contains the full witnesses and complete Lean project; this text is an inspection aid, not a substitute for either replay.

**Offline replay:** extract the archive and run python3 -B verify.py. The verifier regenerates the entire subdivision and compares all 17,603 supplied leaf rows, including their rational bounds. An altered witness is rejected. This addresses verification of the rational comparison, not a hosted Lean result.

## Recorded fresh Python output

~~~text
PASS: B = 11/5; checked complete rectangle, 35205 nodes, 17603 exact leaf rows
Rejected by height/width/area/radius: [0, 8, 36, 17559]; unresolved: 0
Certified rational clock upper bound: 875316672772849/1000000000000000

real	0m11.272s
user	0m11.000s
sys	0m0.191s
~~~

## Machine-readable row format and rounding
# Exact replay specification

The trace is gzip-compressed JSON. Rational values are canonical integer or numerator/denominator strings. The metadata gives the upper baseline, upper artanh(3/4), rational upper clock, node count, and counts for all four discard categories. Every row is:

    [t0,t1,m0,m1,kind,c_upper,a_upper,b_upper,u_lower,v_lower,area_lower]

Start at [9/100,7/10] × [1/100,1/2]. Try height, width, area, and radius rejection in order. If none discards the whole box, split at the exact midpoint of t when (4/5)(t1−t0) > m1−m0; otherwise split at the m midpoint. Visit the lower child first. The two closed children cover the parent. The verifier rebuilds both children instead of trusting counts and consumes a trace row only when a whole box is discarded. Early height/width rows carry zero placeholders in the last three numeric columns.

- Round outward to 1/10^15. Machin's formula uses 20 and 8 arctangent terms. The atanh(1/3) and atanh(1/15) bounds use 20 and 12 terms with a geometric tail.
- Exponentials: halve to [0,1/2], sum through degree 18 with a geometric tail, and square with outward rounding. For negative arguments use the reversed reciprocal enclosure.
- Clock: angle samples j/2048 with j/2048 ≤ pi_lower/2. Upper bounds use 14 zeta terms and a geometric tail, with each zeta bounded by its first 60 terms and a midpoint integral from 60.5. At theta = pi/2 use exact ratio 1/2. Sine enclosures in the area formula use 16 terms for sin(2 theta) and 13 for sin(theta). The clock envelope uses the last certified angle sample or the exponential lower bound beyond the rational upper clock endpoint.
- Area: minimize the lower-coefficient quadratic on [1−b_upper,a_upper] by clipping the stationary point. Multiply by B² before rounding down. Reject if that result exceeds c_upper².
- Radius: bound the deficit by max(0,1−area_lower/c_upper²). Verify that the gap B/c_upper−baseline_upper is positive before squaring, then compare its square against the upper logarithmic factor times the deficit.

## The precise Lean claims and clock bridge
# Inspectable Lean evidence for the 2.2 Erdős 509 bound

This is a small source-and-receipt companion to the full Lean repository, not a standalone substitute for its dependencies or a hosted verification result. The eight files the review could not inspect are present verbatim: `LemniscateStatement`, `LemniscateTheoremOne`, `LemniscateTheoremTwo`, `LemniscateCompactTransfer`, `Proposition15Bridge`, `Proposition15Final`, `ArithmeticLeaf`, and `RectangleReplay`. Additional exact source files expose the clock interface. The source excerpt uses the same module names as the runnable project; **do not add its copies to the Lean search path**.

| Manuscript result | Exact Lean declaration (namespace `Lemniscate22`) | What it asserts |
| --- | --- | --- |
| Theorem 1(a) | [`theorem1a_exact_product`](source/LemniscateTheoremOne.lean) | Each monic complex polynomial of positive degree has an actual finite closed-disc cover of its unit lemniscate at most the stated infinite-product cost. |
| Theorem 1(b) | [`theorem1b_exact_product`](source/LemniscateCompactTransfer.lean) | For each compact planar set the disk-cover infimum is bounded by the same constant times logarithmic capacity. |
| Theorem 1(c) | [`theorem1c_exact_product_lt_24`](source/LemniscateTheoremOne.lean) | The product is strictly less than 12/5. |
| Proposition 15, scalar interface | [`proposition15_verified`](source/LemniscateTheoremTwo.lean), type [`LemniscateProp15`](source/TheoremTwoScalarInterface.lean) | For positive time and mass in (0, 1/2], the width feasibility, coarse radius, normalized area and sharp radius conditions are jointly impossible at B = 11/5. |
| Proposition 15, proof | [`proposition15_angular`](source/Proposition15Final.lean) | Applies the exact rectangle certificate to the actual angular-clock envelope, not to an abstract clock or extra numerical assumptions. |
| Theorem 2(a) | [`theorem2a_exact_22`](source/LemniscateTheoremTwo.lean), type [`Theorem2a`](source/LemniscateStatement.lean) | Finite closed-disc cover of the unit lemniscate at total radius at most 11/5 for each positive-degree monic polynomial; not merely an infimum. |
| Theorem 2(b) | [`theorem2b_exact_22`](source/LemniscateTheoremTwo.lean) | Disk-cover infimum of each compact planar set is at most 11/5 times logarithmic capacity. |

## Exact clock and scalar bridge

1. [`DefinedLensClock.lean`](source/DefinedLensClock.lean) defines saturation as `angularClock (Real.pi/2)` and `definedY` as the supremum of achieved area ratios before saturation, with the exponential tail at and beyond saturation.
2. [`LensClockInverse.lean`](source/LensClockInverse.lean) proves strict monotonicity and continuity on the angular interval and proves `definedY_of_angle`: evaluating at a clock time recovers the normalized lens area at that angle. These are the inverse-branch semantics in the paper. The explicit [saturation bound](source/ClockSaturation.lean) uses `tailUpperTime = 875316672772849 / 10^15`, defined and used in [`TailReplaySound.lean`](source/TailReplaySound.lean).
3. The same envelope supplies the hypotheses of the finite rectangle certificate through `definedY_has_lens_clock_bounds`, which is passed explicitly in [`proposition15_angular`](source/Proposition15Final.lean). [`Proposition15Bridge.lean`](source/Proposition15Bridge.lean) converts the continuous conditions to the bounded box. The check of the corner data and leaf coverage is in [`ArithmeticLeaf.lean`](source/ArithmeticLeaf.lean) and [`RectangleReplay.lean`](source/RectangleReplay.lean); the actual no-candidate conclusion is obtained from the imported checked witness tree, not from the independent Python run.
4. [`MergerScalarMinimum.lean`](source/MergerScalarMinimum.lean) encodes the factor B² in the definition of the area lower bound. The last-merger argument supplies its area and radius inequalities in [`TheoremTwoMergerStep.lean`](source/TheoremTwoMergerStep.lean) and calls [the scalar interface](source/TheoremTwoScalarInterface.lean). [`LemniscateTheoremTwo.lean`](source/LemniscateTheoremTwo.lean) discharges the scalar-certificate and sharp-distortion inputs before exporting the two theorem endpoints.

## Receipt scope and rerunning

[Archived endpoint receipts](receipts/ARCHIVED_ENDPOINT_AXIOMS.txt) and [prior local bridge receipts](receipts/LOCAL_BRIDGE_AXIOMS.txt) report standard Lean axioms only for the named statements. A cryptographic checksum establishes the identity of these files, not a fresh check of the mathematics. To rerun, use the **full project's** `lean-theorem-2` directory at a pinned revision containing the updated default target, with Lean 4.33.1 and the pinned Mathlib dependency:

```sh
lake build
lake env leanchecker --fresh Erdos509Replay
```

The second command additionally requires the leanchecker executable. The full repository documents the separately fetched pinned isoperimetry sources. The submission's hosted report should list actual compiled article modules and the checked declarations; neither a source scan nor the existence of a Lake configuration is a replay result. The 2.172 experiment and conjectural constant 2 are outside this evidence.

## Recorded prior kernel reports (not hosted)

~~~text
Recorded local Lean 4.33.1 axiom receipts for the checked v1 sources.
These are archived receipts, not the result of a CertXiv-hosted replay.

'Lemniscate22.theorem1a_exact_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lemniscate22.theorem1c_exact_product_lt_24' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lemniscate22.theorem1b_exact_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lemniscate22.proposition15_angular' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lemniscate22.proposition15_verified' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lemniscate22.theorem2a_exact_22' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lemniscate22.theorem2b_exact_22' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

## Core executable source

### verify.py

~~~python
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
~~~

### certificate_22.py

~~~python
#!/usr/bin/env python3
"""Exact rational independent replay of the v2 Proposition 15 box test.

This is a revised verifier adapted from the earlier Lean audit reconstruction,
not a byte-identical copy of the Python program referenced by v1.
Uses Python 3 standard library only; fails if any box is left undecided.
The separate Lean certificate uses a different subdivision.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial, isqrt
from bisect import bisect_right
import json
import argparse

D=10**15
def floor(x): return Q((x*D).__floor__(),D)
def ceil(x): return -floor(-x)
def atanbounds(x,n):
    s=sum(((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n)),Q(0))
    t=s+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(s,t),max(s,t)
a,b=atanbounds(Q(1,5),20); c,d=atanbounds(Q(1,239),8)
piLo,piHi=floor(16*a-4*d),ceil(16*b-4*c)
def atanhbounds(x,n):
    s=sum((x**(2*k+1)/(2*k+1) for k in range(n)),Q(0))
    return s,s+x**(2*n+1)/(2*n+1)/(1-x*x)
a,b=atanhbounds(Q(1,3),20); c,d=atanhbounds(Q(1,15),12)
log7half=ceil(3*b-c)
b0=2-Q(isqrt(3*D*D),2*D)
@lru_cache(None)
def expbounds(x):
    if x<0:
        l,h=expbounds(-x)
        return floor(1/h),ceil(1/l)
    k=0
    while x>Q(1,2):x/=2; k+=1
    z=Q(1); s=z
    for i in range(1,19):z=z*x/i; s+=z
    a,b=floor(s),ceil(s+(z*x/19)/(1-x/20))
    for _ in range(k):a,b=floor(a*a),ceil(b*b)
    return a,b
zeta=[None]+[ceil(sum((Q(1,m**(2*k)) for m in range(1,61)),Q(0))
        + Q(1,2*k-1)/Q(121,2)**(2*k-1)) for k in range(1,15)]
def clock_upper(v):
    x=v/piLo
    return ceil(sum((zeta[k]*x**(2*k-1)/(2*k-1) for k in range(1,15)),Q(0))
        +zeta[14]*x**29/29/(1-x*x))
def sinbounds(x,n):
    # For 0≤x≤π the sine Taylor terms are decreasing from the second term.
    s=sum(((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(n)),Q(0))
    t=s+(-1)**n*x**(2*n+1)/factorial(2*n+1)
    return min(s,t),max(s,t)
def area_lower(v):
    if not v:return Q(0)
    return max(Q(0),floor((2*v-sinbounds(2*v,16)[1])/(piHi*sinbounds(v,13)[1]**2)))
T_hi=ceil(sum((zeta[k]*Q(1,2)**(2*k-1)/(2*k-1) for k in range(1,15)),Q(0))
        + zeta[14]*Q(1,2)**29/29/Q(3,4))
assert T_hi<=Q(8753167,10**7), T_hi
clock=[Q(0)]; area=[Q(0)]
for j in range(1,(piLo*1024).__floor__()+1):
    th=Q(j,2048)
    clock.append(clock_upper(th));area.append(area_lower(th))
assert clock==sorted(clock)
@lru_cache(None)
def Y(u):
    if u>=T_hi:return expbounds(2*(u-T_hi))[0]
    return area[bisect_right(clock,u)-1]

B=Q(11,5)
assert 2*expbounds(Q(9,100))[1] < B
assert expbounds(Q(7,10))[0] > 2
assert 100*expbounds(Q(-891,100))[1] < Q(9,100)
def discard(t0,t1,m0,m1):
    C=expbounds(t1)[1]
    a=expbounds(-t0*(1-m1)/m1)[1]
    b=expbounds(-t0*m0/(1-m0))[1]
    l,r=1-b,a
    if 2*C<B:return (0,C,a,b,Q(0),Q(0),Q(0))
    if r<l:return (1,C,a,b,Q(0),Q(0),Q(0))
    u,v=Y(t0/m1),Y(t0/(1-m0))
    x=max(l,min(r,v/(u+v))) if u+v else l
    L=floor(B**2*(u*x*x+v*(1-x)**2))
    if L>C*C:return (2,C,a,b,u,v,L)
    deficit=max(Q(0),1-L/(C*C))
    gap=B/C-b0
    if gap>0 and log7half*deficit<gap*gap:return (3,C,a,b,u,v,L)
    return ()
def run(output=None):
    stack=[(Q(9,100),Q(7,10),Q(1,100),Q(1,2),0)]
    leaf=[0]*4; count=0; max_depth=0
    records=[]
    while stack:
        t0,t1,m0,m1,depth=stack.pop();count+=1;max_depth=max(max_depth,depth)
        w=discard(t0,t1,m0,m1)
        if w:
            leaf[w[0]]+=1; records.append([str(t0),str(t1),str(m0),str(m1),w[0],*[str(v) for v in w[1:]]]);continue
        if depth>=60:raise ValueError((t0,t1,m0,m1))
        if Q(4,5)*(t1-t0)>m1-m0:
            mid=(t0+t1)/2
            stack.extend([(mid,t1,m0,m1,depth+1),(t0,mid,m0,m1,depth+1)])
        else:
            mid=(m0+m1)/2
            stack.extend([(t0,t1,mid,m1,depth+1),(t0,t1,m0,mid,depth+1)])
    assert count==2*sum(leaf)-1 and sum(leaf)==len(records)
    print('Certificate PASS; T upper:',T_hi,'nodes:',count,'leaves:',leaf,'depth:',max_depth)
    if output:
        with open(output,'w') as f:
            json.dump({'sqrt3_baseline_upper':str(b0),'log7half_upper':str(log7half),
                       'clock_upper':str(T_hi),'nodes':count,'rejections':leaf,'rows':records},
                      f,separators=(',',':'))

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--json',help='Optional path for the complete rational leaf trace.')
    run(ap.parse_args().json)
~~~

### certificate_22_author.py

~~~python
#!/usr/bin/env python3
"""Exact rational certificate for Proposition 12 (the constant B = 11/5).

Usage:  python3 certificate_22.py

Every comparison is between rational numbers (fractions.Fraction).  All
transcendental quantities are replaced by rational lower or upper enclosures,
rounded outward to the grid 10^-15.  The script prints PASS only if every
box of the parameter rectangle is discarded by one of the tests of
Proposition 12.
"""
from fractions import Fraction as F
from math import isqrt, factorial
import sys

D = 10 ** 15                      # rounding grid


def dn(x):                         # round down to grid
    return F((x.numerator * D) // x.denominator, D)


def up(x):                         # round up to grid
    return F(-((-x.numerator * D) // x.denominator), D)


# ---------------------------------------------------------------- elementary
def exp_pos(x, lower):
    """Enclosure of e^x for rational 0 <= x <= 1 (Taylor + geometric tail)."""
    s, term = F(0), F(1)
    for k in range(25):
        s += term
        term = term * x / (k + 1)
    if lower:
        return dn(s)
    return up(s + term * 2)        # remaining tail <= 2 * next term for x <= 1


def exp_lo(x):
    if x < 0:
        return dn(1 / exp_hi(-x))
    k = 0
    while x / 2 ** k > 1:
        k += 1
    r = exp_pos(x / 2 ** k, True)
    for _ in range(k):
        r = dn(r * r)
    return r


def exp_hi(x):
    if x < 0:
        return up(1 / exp_lo(-x))
    k = 0
    while x / 2 ** k > 1:
        k += 1
    r = exp_pos(x / 2 ** k, False)
    for _ in range(k):
        r = up(r * r)
    return r


def sqrt_lo(x):
    n = x.numerator * D * D // x.denominator
    return F(isqrt(n), D)


def sqrt_hi(x):
    n = -((-x.numerator * D * D) // x.denominator)
    r = isqrt(n)
    if r * r < n:
        r += 1
    return F(r, D)


def atanh_bounds(x, terms=60):
    """artanh x = sum x^(2k+1)/(2k+1); tail <= x^(2N+1)/((2N+1)(1-x^2))."""
    s = sum(x ** (2 * k + 1) / (2 * k + 1) for k in range(terms))
    tail = x ** (2 * terms + 1) / ((2 * terms + 1) * (1 - x * x))
    return dn(s), up(s + tail)


def atan_bounds(x, terms=40):
    """Alternating series; even number of terms gives a lower bound."""
    s = sum((-1) ** k * x ** (2 * k + 1) / (2 * k + 1) for k in range(terms))
    nxt = x ** (2 * terms + 1) / (2 * terms + 1)
    return dn(s), up(s + nxt)


# pi by Machin's formula
a5, A5 = atan_bounds(F(1, 5))
a239, A239 = atan_bounds(F(1, 239))
PI_LO, PI_HI = dn(16 * a5 - 4 * A239), up(16 * A5 - 4 * a239)

# artanh(3/4) = (1/2) log 7 = 3 artanh(1/3) - artanh(1/15)
l3, L3 = atanh_bounds(F(1, 3))
l15, L15 = atanh_bounds(F(1, 15))
ATANH34_HI = up(3 * L3 - l15)
Q = F(3, 4)
SQRT_Q_LO = sqrt_lo(Q)            # sqrt(3)/2 from below

# ------------------------------------------------------------- the clock
KZ = 14                            # number of explicit zeta terms


def zeta_hi(s, M=60):
    """sum_{m<=M} m^-s plus the midpoint bound int_{M+1/2}^oo x^-s dx (convexity)."""
    h = F(2 * M + 1, 2)
    return up(sum(F(1, m ** s) for m in range(1, M + 1)) + 1 / ((s - 1) * h ** (s - 1)))


ZH = {k: zeta_hi(2 * k) for k in range(1, KZ + 2)}


def psi_hi(x):
    """Upper bound for Psi(y(theta)) where x >= theta/pi, 0 <= x <= 1/2 (eq. (4))."""
    s = sum(ZH[k] * x ** (2 * k - 1) / (2 * k - 1) for k in range(1, KZ + 1))
    tail = ZH[KZ + 1] * x ** (2 * KZ + 1) / ((2 * KZ + 1) * (1 - x * x))
    return up(s + tail)


def sin_hi(th, n=12):              # odd number of terms of the alternating series
    return up(sum((-1) ** k * th ** (2 * k + 1) / factorial(2 * k + 1) for k in range(2 * n + 1)))


def num_lo(th, n=12):              # 2th - sin 2th = sum_{k>=1} (-1)^(k+1) (2th)^(2k+1)/(2k+1)!
    z = 2 * th
    return dn(sum((-1) ** (k + 1) * z ** (2 * k + 1) / factorial(2 * k + 1) for k in range(1, 2 * n + 1)))


TSTAR_HI = psi_hi(F(1, 2))
N_TH = 2048
TABLE = []                         # (upper clock value, lower bound for y/pi)
j = 0
while F(j, N_TH) <= PI_LO / 2:
    th = F(j, N_TH)
    if j == 0:
        TABLE.append((F(0), F(0)))
    else:
        clock = psi_hi(up(th / PI_LO))
        s = sin_hi(th)
        TABLE.append((clock, dn(num_lo(th) / (s * s) / PI_HI)))
    j += 1


def Y_lo(u):
    """Lower bound for Y(u) of eq. (5)."""
    if u >= TSTAR_HI:
        return max(TABLE[-1][1], exp_lo(min(2 * (u - TSTAR_HI), F(20))))
    lo, hi = 0, len(TABLE) - 1     # largest index whose upper clock value is <= u
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if TABLE[mid][0] <= u:
            lo = mid
        else:
            hi = mid - 1
    return TABLE[lo][1]


# ------------------------------------------------------------- box tests
B = F(11, 5)
B2 = B * B


def test(t0, t1, m0, m1):
    """Return the index of a discarding test, or 0 if the box is not discarded."""
    cp = exp_hi(t1)
    if 2 * cp < B:
        return 1
    ap = exp_hi(-t0 * (1 - m1) / m1)
    bp = exp_hi(-t0 * m0 / (1 - m0))
    lo, hi = max(F(0), 1 - bp), min(F(1), ap)
    if lo > hi:
        return 1
    u, v = Y_lo(t0 / m1), Y_lo(t0 / (1 - m0))
    x = v / (u + v) if u + v > 0 else lo
    x = min(max(x, lo), hi)
    A = dn(B2 * (u * x * x + v * (1 - x) ** 2))
    c2 = up(cp * cp)
    if A > c2:
        return 2
    d = up(min(F(1), max(F(0), 1 - A / c2)))
    U = 2 - SQRT_Q_LO + sqrt_hi(d * ATANH34_HI)
    if cp * U < B:
        return 3
    return 0


def main():
    print("pi in [%s, %s]" % (float(PI_LO), float(PI_HI)))
    print("T* <= %.15f   artanh(3/4) <= %.15f" % (float(TSTAR_HI), float(ATANH34_HI)))
    assert PI_LO < PI_HI and TSTAR_HI < F(87532, 100000) and ATANH34_HI < 1
    # initial domain: 2 e^{9/100} < B and e^{7/10} > 2
    assert 2 * exp_hi(F(9, 100)) < B and exp_lo(F(7, 10)) > 2
    # small masses: e^{-(9/100)*99} < (9/100)(1/100)
    assert exp_hi(F(-891, 100)) < F(9, 10000)
    stack = [(F(9, 100), F(7, 10), F(1, 100), F(1, 2), 0)]
    tally = [0, 0, 0, 0]
    nodes = 0
    while stack:
        t0, t1, m0, m1, depth = stack.pop()
        nodes += 1
        r = test(t0, t1, m0, m1)
        if r:
            tally[r] += 1
            continue
        if depth > 40:
            print("FAIL: unresolved box", t0, t1, m0, m1)
            sys.exit(1)
        if F(4, 5) * (t1 - t0) > m1 - m0:
            tm = (t0 + t1) / 2
            stack += [(t0, tm, m0, m1, depth + 1), (tm, t1, m0, m1, depth + 1)]
        else:
            mm = (m0 + m1) / 2
            stack += [(t0, t1, m0, mm, depth + 1), (t0, t1, mm, m1, depth + 1)]
    print("discarded by height/mass feasibility: %d" % tally[1])
    print("discarded by Polya area-capacity:     %d" % tally[2])
    print("discarded by exterior radius bound:   %d" % tally[3])
    print("PASS B = 11/5: %d nodes, %d leaves, 0 unresolved" % (nodes, sum(tally)))


if __name__ == "__main__":
    main()
~~~

## Lean source omitted by the review

### LemniscateStatement.lean

~~~lean
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic

namespace Lemniscate22
open scoped BigOperators

/-- The closed unit sublevel of a complex polynomial. -/
def unitLemniscate (P : Polynomial ℂ) : Set ℂ := {z | ‖P.eval z‖ ≤ 1}

/-- Actual attainment by a finite closed-disk cover, not merely a
content infimum. -/
def CoveredAtCost (E : Set ℂ) (B : ℝ) : Prop :=
  ∃ (n : ℕ) (c : Fin n → ℂ) (r : Fin n → ℝ),
    (∀ i, 0 ≤ r i) ∧ E ⊆ ⋃ i, Metric.closedBall (c i) (r i) ∧ (∑ i, r i) ≤ B

/-- Exact target for Theorem 2(a). Positive degree is essential, since
the monic constant 1 has the entire plane as its closed unit sublevel. -/
def Theorem2a : Prop :=
  ∀ P : Polynomial ℂ, P.Monic → 0 < P.natDegree → CoveredAtCost (unitLemniscate P) (11/5)

theorem unitLemniscate_one : unitLemniscate (1 : Polynomial ℂ) = Set.univ := by
  ext z
  simp [unitLemniscate]

end Lemniscate22
#print axioms Lemniscate22.unitLemniscate_one
~~~

### LemniscateTheoremOne.lean

~~~lean
import ConvexCauchyWidth
import PolynomialFavardAssembly

namespace Lemniscate22
open scoped Polynomial

/-- Theorem 1(a): a finite cover attained at the stated infinite product. -/
theorem theorem1a_exact_product (P : ℂ[X]) (hm : P.Monic)
    (hd : 0 < P.natDegree) :
    CoveredAtCost (unitLemniscate P) (∏' m : ℕ, statedLensConstantFactor m) :=
  polynomial_cover_at_stated_constant_of_favard P hm hd
    (fun t _ hreg => polynomial_level_favard_of_cauchy convex_cauchy_width_law P hd t hreg)

/-- Theorem 1(c): strict comparison with 2.4. -/
theorem theorem1c_exact_product_lt_24 :
    (∏' m : ℕ, statedLensConstantFactor m) < (12:ℝ)/5 :=
  lens_exact_stated_product_lt_24

end Lemniscate22
#print axioms Lemniscate22.theorem1a_exact_product
#print axioms Lemniscate22.theorem1c_exact_product_lt_24
~~~

### LemniscateCompactTransfer.lean

~~~lean
import LemniscateTheoremOne
import PaperLib.Analysis.Complex.LogarithmicCapacity.Basic

namespace Lemniscate22
open Set Complex Polynomial Metric Filter
open scoped Polynomial Topology

noncomputable section

def diskCoverContent (K : Set ℂ) : ℝ :=
  sInf {r : ℝ | CoveredAtCost K r}

theorem diskCoverContent_le_of_covered {K : Set ℂ} {r : ℝ}
    (h : CoveredAtCost K r) : diskCoverContent K ≤ r := by
  change sInf {x : ℝ | CoveredAtCost K x} ≤ r
  apply csInf_le (s := {x : ℝ | CoveredAtCost K x}) _ (show r ∈ {x : ℝ | CoveredAtCost K x} from h)
  refine ⟨0,?_⟩
  rintro t ⟨n,c,ρ,hn,hcov,hsum⟩
  exact (Finset.sum_nonneg (fun i _ => hn i)).trans hsum

theorem exists_monic_uniform_lt_of_capacity_lt {K : Set ℂ}
    (hK : IsCompact K) (hne : K.Nonempty) {b : ℝ}
    (hb : Complex.logCapacity K < b) :
    ∃ P : ℂ[X], P.Monic ∧ 0 < P.natDegree ∧
      ∀ z ∈ K, ‖P.eval z‖ < b^P.natDegree := by
  have ht := Complex.tendsto_chebyshevNumber_rpow_inv hK.isBounded
  obtain ⟨j,hj⟩ := (ht.eventually (gt_mem_nhds hb)).exists
  let n := j+1
  obtain ⟨P,hm,hP,hB⟩ := Complex.exists_monic_chebyshevPolynomial hK hne n
  refine ⟨P,hm,by omega,fun z hz => (hB z hz).trans_lt ?_⟩
  rw [hP]
  have H := pow_lt_pow_left₀ hj
    (Real.rpow_nonneg (Complex.chebyshevNumber_nonneg n K) _) (show n ≠ 0 by omega)
  rw [Real.rpow_inv_natCast_pow (Complex.chebyshevNumber_nonneg n K) (show n ≠ 0 by omega)] at H
  exact H

theorem coveredAtCost_scale_of_monic_cover {M b : ℝ}
    (hB : 0 < b) (hCov : ∀ P : ℂ[X], P.Monic → 0 < P.natDegree →
      CoveredAtCost (unitLemniscate P) M)
    {P : ℂ[X]} (hP : P.Monic) (hn : 0<P.natDegree) :
    CoveredAtCost {z : ℂ | ‖P.eval z‖ ≤ b^P.natDegree} (M*b) := by
  let n := P.natDegree
  let v : ℂ := (b:ℂ)
  have hv : v ≠ 0 := Complex.ofReal_ne_zero.mpr hB.ne'
  let A : ℂ[X] := C v * X
  let Q : ℂ[X] := C (v^n)⁻¹ * P.comp A
  have hA : A.natDegree = 1 := natDegree_C_mul_X v hv
  have hQ : Q.Monic := by
    change (C (v^n)⁻¹ * P.comp A).leadingCoeff = 1
    rw [leadingCoeff_C_mul_of_isUnit (isUnit_iff_ne_zero.mpr (inv_ne_zero (pow_ne_zero _ hv))),
      leadingCoeff_comp (by rw [hA]; decide),hP.leadingCoeff,show A.leadingCoeff=v from
        leadingCoeff_C_mul_X v,one_mul,inv_mul_cancel₀ (pow_ne_zero _ hv)]
  have hQd : 0<Q.natDegree := by
    change 0<(C (v^n)⁻¹ * P.comp A).natDegree
    rw [natDegree_C_mul (inv_ne_zero (pow_ne_zero _ hv)),natDegree_comp,hA,mul_one]
    exact hn
  obtain ⟨k,c,r,hr,hSub,hSum⟩ := hCov Q hQ hQd
  refine ⟨k,(fun i => v*c i),(fun i => b*r i),(fun i => mul_nonneg hB.le (hr i)),?_,?_⟩
  · intro z hz
    have hz' : ‖P.eval z‖ ≤ b^n := hz
    have HW : (z/v) ∈ unitLemniscate Q := by
      change ‖Q.eval (z/v)‖ ≤ 1
      have E : Q.eval (z/v) = (v^n)⁻¹*P.eval z := by
        change (C (v^n)⁻¹ * P.comp (C v * X)).eval (z/v) = _
        rw [eval_mul,eval_C,eval_comp,eval_mul,eval_C,eval_X,
          ← mul_div_assoc, mul_div_cancel_left₀ z hv]
      have hvb : ‖v‖=b := Complex.norm_real _ ▸ Real.norm_of_nonneg hB.le
      rw [E,norm_mul,norm_inv,norm_pow,hvb]
      exact (mul_le_mul_of_nonneg_left hz' (inv_nonneg.mpr (pow_nonneg hB.le n))).trans_eq
        (inv_mul_cancel₀ (pow_ne_zero _ hB.ne'))
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hSub HW)
    refine mem_iUnion.mpr ⟨i,?_⟩
    have E : z-v*c i = v*(z/v-c i) := by rw [mul_sub,← mul_div_assoc,mul_div_cancel_left₀ z hv]
    rw [mem_closedBall,dist_eq_norm,E,norm_mul,show ‖v‖=b by simpa [v,Complex.norm_real] using abs_of_pos hB]
    exact mul_le_mul_of_nonneg_left (by simpa [mem_closedBall,dist_eq_norm] using hi) hB.le
  · rw [← Finset.mul_sum,mul_comm M b]
    exact mul_le_mul_of_nonneg_left hSum hB.le

theorem compact_diskCoverContent_le_capacity_of_monic_cover {M : ℝ}
    (hM : 0<M) (hCov : ∀ P : ℂ[X], P.Monic → 0 < P.natDegree →
      CoveredAtCost (unitLemniscate P) M) {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ M*Complex.logCapacity K := by
  rcases eq_empty_or_nonempty K with rfl|hne
  · rw [Complex.logCapacity_empty,mul_zero]
    exact diskCoverContent_le_of_covered ⟨0,(fun i => i.elim0),(fun i => i.elim0),
      (fun i => i.elim0),empty_subset _,by simp⟩
  apply le_of_forall_gt
  intro R hR
  let S := (M*Complex.logCapacity K+R)/2
  have hS₀ : M*Complex.logCapacity K < S := by dsimp [S]; linarith
  have hS₁ : S < R := by dsimp [S]; linarith
  let b := S/M
  have hb : Complex.logCapacity K < b := (lt_div_iff₀ hM).mpr (by simpa [mul_comm] using hS₀)
  have hbp : 0 < b := (Complex.logCapacity_nonneg _).trans_lt hb
  obtain ⟨P,hm,hn,hP⟩ := exists_monic_uniform_lt_of_capacity_lt hK hne hb
  obtain ⟨k,c,r,hr,hcov,hsum⟩ := coveredAtCost_scale_of_monic_cover hbp hCov hm hn
  have hSub : K ⊆ ⋃ i, closedBall (c i) (r i) := fun z hz =>
    hcov (show ‖P.eval z‖ ≤ b^P.natDegree from (hP z hz).le)
  have hc := diskCoverContent_le_of_covered ⟨k,c,r,hr,hSub,hsum⟩
  have E : M*b=S := by dsimp [b]; field_simp
  exact (E ▸ hc).trans_lt hS₁

/-- Theorem 1(b): all compact planar sets, with the exact product. -/
theorem theorem1b_exact_product {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ (∏' m : ℕ, statedLensConstantFactor m)*Complex.logCapacity K := by
  apply compact_diskCoverContent_le_capacity_of_monic_cover _ theorem1a_exact_product hK
  rw [← lens_exact_stated_product]
  exact Real.exp_pos _

end
end Lemniscate22
#print axioms Lemniscate22.theorem1b_exact_product
~~~

### LemniscateTheoremTwo.lean

~~~lean
import LemniscateTheoremTwoConditional
import ExteriorSharpDistortionProof
import Proposition15Final

namespace Lemniscate22
open Set

/-- The manuscript's Proposition 15 as consumed by the last-merger proof. -/
theorem proposition15_verified : LemniscateProp15 := by
  intro t m ht hm hm₂ hWidths hRadius hArea hSharp
  exact proposition15_angular ht hm hm₂ hWidths hRadius hArea hSharp

/-- Theorem 2(a), including actual finite-cover attainment at the bound. -/
theorem theorem2a_exact_22 : Theorem2a :=
  theorem2a_from_distortion_and_certificate exterior_sharp_distortion_verified proposition15_verified

/-- Theorem 2(b), the capacity-scaled bound for compact planar sets. -/
theorem theorem2b_exact_22 {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ (11/5:ℝ)*Complex.logCapacity K :=
  theorem2b_from_distortion_and_certificate
    exterior_sharp_distortion_verified proposition15_verified hK

end Lemniscate22

#print axioms Lemniscate22.proposition15_verified
#print axioms Lemniscate22.theorem2a_exact_22
#print axioms Lemniscate22.theorem2b_exact_22
~~~

### Proposition15Bridge.lean

~~~lean
import Rectangle22FinalBridge
import MergerTimeBound
import MergerScalarMinimum
namespace Lemniscate22
noncomputable section

theorem merger_candidate_from_minimum {Y : ℝ → ℝ} {t m : ℝ}
    (hs : 1<widthA t m+widthB t m)
    (h1 : (bound22:ℝ)<2*Real.exp t)
    (h2 : mergerQ22 Y t m ≤ (Real.exp t)^2)
    (h3 : (bound22:ℝ)<Real.exp t*((2-Real.sqrt (3/4))+
      Real.sqrt ((Real.log 7/2)*(1-mergerQ22 Y t m/(Real.exp t)^2)))) :
    CandidateAt (Real.exp t) (widthA t m) (widthB t m)
      (Y (t/m)) (Y (t/(1-m))) (2-Real.sqrt (3/4)) (Real.log 7/2) := by
  refine ⟨mergerMinimizer Y t m, ?_, ?_,h1,h2,h3⟩
  · exact le_max_left _ _
  · exact max_le (by linarith) (min_le_left _ _)

theorem merger_candidate_lies_in_rectangle {Y : ℝ → ℝ} {t m : ℝ}
    (t0 : 0<t) (m0 : 0<m) (mh : m≤1/2)
    (hs : 1<widthA t m+widthB t m)
    (H : CandidateAt (Real.exp t) (widthA t m) (widthB t m)
      (Y (t/m)) (Y (t/(1-m))) (2-Real.sqrt (3/4)) (Real.log 7/2)) :
    rectangle22.Contains t m := by
  obtain ⟨x,l,r,c,P⟩ := H
  have t1 := merger_time_upper t0 m0 (by linarith) hs
  have bounds := time_bounds c t1
  have ml : (1/100:ℝ)<m := by
    by_contra! h
    exact (not_lt_of_ge hs.le) (by
      have D := small_mass_impossible bounds.1.le bounds.2.le m0 h
      exact D)
  change (((9/100:ℚ):ℝ)≤t ∧ t≤((7/10:ℚ):ℝ) ∧ ((1/100:ℚ):ℝ)≤m ∧ m≤((1/2:ℚ):ℝ))
  push_cast
  exact ⟨bounds.1.le,bounds.2.le,ml.le,mh⟩

end
end Lemniscate22
#print axioms Lemniscate22.merger_candidate_from_minimum
#print axioms Lemniscate22.merger_candidate_lies_in_rectangle
~~~

### Proposition15Final.lean

~~~lean
import WitnessCertificate22Grouped
import Proposition15Bridge
import DefinedLensClock
namespace Lemniscate22
noncomputable section

/-- No time and branch-mass pair meets (5), with the normalized lens clock
written using its angular parameter. No numerical enclosure hypotheses. -/
theorem proposition15_angular {t m : ℝ} (t0 : 0<t) (m0 : 0<m) (m1 : m≤1/2)
    (hab : 1<widthA t m+widthB t m)
    (h1 : (bound22:ℝ)<2*Real.exp t)
    (h2 : mergerQ22 definedY t m≤(Real.exp t)^2)
    (h3 : (bound22:ℝ)<Real.exp t*((2-Real.sqrt (3/4))+
      Real.sqrt ((Real.log 7/2)*(1-mergerQ22 definedY t m/(Real.exp t)^2)))) : False := by
  have c := merger_candidate_from_minimum hab h1 h2 h3
  have b := merger_candidate_lies_in_rectangle t0 m0 m1 hab c
  exact rectangle22_certified_of_lens_clock definedY_has_lens_clock_bounds _ _ b c

end
end Lemniscate22
#print axioms Lemniscate22.proposition15_angular
~~~

### ArithmeticLeaf.lean

~~~lean
import BoxSoundness
import RectangleReplay
import Mathlib.Tactic

namespace Lemniscate22

structure Bounds where
  cUp : ℚ
  aUp : ℚ
  bUp : ℚ
  uLo : ℚ
  vLo : ℚ
  areaLo : ℚ
deriving DecidableEq, Repr

def bound22 : ℚ := 11/5

def ratClamp (l r x : ℚ) : ℚ := max l (min r x)

def ratArea (w : Bounds) : ℚ :=
  let x := ratClamp (1-w.bUp) w.aUp (w.vLo/(w.uLo+w.vLo))
  bound22^2*(w.uLo*x^2+w.vLo*(1-x)^2)

def areaCheck (w : Bounds) : Prop :=
  0 ≤ w.uLo ∧ 0 ≤ w.vLo ∧ 0 ≤ w.areaLo ∧ w.areaLo ≤ ratArea w

def radiusCheck (base gain : ℚ) (w : Bounds) : Prop :=
  let gap := bound22/w.cUp-base
  0 < w.cUp ∧ 0 ≤ gap ∧ gain*(1-w.areaLo/w.cUp^2) ≤ gap^2

/-- Exact checks for one claimed discard. The analytic center, area and
clock enclosure certificates are deliberately separate data. -/
def arith (base gain : ℚ) (w : Bounds) (kind : Fin 4) : Prop :=
  match kind.val with
  | 0 => 2*w.cUp ≤ bound22
  | 1 => w.aUp < 1-w.bUp
  | 2 => areaCheck w ∧ w.cUp^2 < w.areaLo
  | _ => areaCheck w ∧ radiusCheck base gain w

instance (base gain : ℚ) (w : Bounds) (kind : Fin 4) : Decidable (arith base gain w kind) := by
  unfold arith areaCheck radiusCheck
  split <;> infer_instance

def checkArithmetic (base gain : ℚ) (w : Bounds) (kind : Fin 4) : Bool :=
  decide (arith base gain w kind)

theorem ratArea_cast (w : Bounds) :
    (ratArea w : ℝ) = (bound22 : ℝ)^2 *
        branchCost (w.uLo : ℝ) (w.vLo : ℝ)
          (clamp (1-w.bUp) w.aUp ((w.vLo : ℝ)/((w.uLo : ℝ)+w.vLo))) := by
  simp [ratArea,ratClamp,clamp,branchCost,Rat.cast_max,Rat.cast_min,Rat.cast_div,Rat.cast_pow]

end Lemniscate22
#print axioms Lemniscate22.ratArea_cast
~~~

### RectangleReplay.lean

~~~lean
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic

namespace Lemniscate22

structure Rectangle where
  tLo : ℚ
  tHi : ℚ
  mLo : ℚ
  mHi : ℚ
deriving DecidableEq, Repr

def Rectangle.Contains (r : Rectangle) (t m : ℝ) : Prop :=
  (r.tLo : ℝ) ≤ t ∧ t ≤ (r.tHi : ℝ) ∧ (r.mLo : ℝ) ≤ m ∧ m ≤ (r.mHi : ℝ)

def Rectangle.midT (b : Rectangle) : ℚ := (b.tLo+b.tHi)/2
def Rectangle.midM (b : Rectangle) : ℚ := (b.mLo+b.mHi)/2
def Rectangle.leftT (b : Rectangle) : Rectangle := { b with tHi := b.midT }
def Rectangle.rightT (b : Rectangle) : Rectangle := { b with tLo := b.midT }
def Rectangle.leftM (b : Rectangle) : Rectangle := { b with mHi := b.midM }
def Rectangle.rightM (b : Rectangle) : Rectangle := { b with mLo := b.midM }

theorem Rectangle.t_split {b : Rectangle} {t m : ℝ} (h : b.Contains t m) :
    b.leftT.Contains t m ∨ b.rightT.Contains t m := by
  rcases le_total t (b.midT : ℝ) with h'|h'
  · exact Or.inl ⟨h.1,h',h.2.2.1,h.2.2.2⟩
  · exact Or.inr ⟨h',h.2.1,h.2.2.1,h.2.2.2⟩

theorem Rectangle.m_split {b : Rectangle} {t m : ℝ} (h : b.Contains t m) :
    b.leftM.Contains t m ∨ b.rightM.Contains t m := by
  rcases le_total m (b.midM : ℝ) with h'|h'
  · exact Or.inl ⟨h.1,h.2.1,h.2.2.1,h'⟩
  · exact Or.inr ⟨h.1,h.2.1,h',h.2.2.2⟩

/-- The producer may be untrusted. The checker rebuilds subrectangles itself. -/
inductive Replay (D : Type) where
  | leaf : D → Replay D
  | splitT : Replay D → Replay D → Replay D
  | splitM : Replay D → Replay D → Replay D
deriving Repr

def Replay.check {D : Type} (ok : Rectangle → D → Bool) :
    Replay D → Rectangle → Bool
  | .leaf d, b => ok b d
  | .splitT l r, b => l.check ok b.leftT && r.check ok b.rightT
  | .splitM l r, b => l.check ok b.leftM && r.check ok b.rightM

theorem Replay.sound {D : Type} (ok : Rectangle → D → Bool) (candidate : ℝ → ℝ → Prop)
    (soundLeaf : ∀ b d, ok b d = true → ∀ t m, b.Contains t m → ¬ candidate t m)
    (w : Replay D) (b : Rectangle) (h : w.check ok b = true) :
    ∀ t m, b.Contains t m → ¬ candidate t m := by
  induction w generalizing b with
  | leaf d => exact soundLeaf b d h
  | splitT l r ihl ihr =>
      have h' := Bool.and_eq_true_iff.mp h
      intro t m H
      exact (Rectangle.t_split H).elim (ihl b.leftT h'.1 t m) (ihr b.rightT h'.2 t m)
  | splitM l r ihl ihr =>
      have h' := Bool.and_eq_true_iff.mp h
      intro t m H
      exact (Rectangle.m_split H).elim (ihl b.leftM h'.1 t m) (ihr b.rightM h'.2 t m)

end Lemniscate22
#print axioms Lemniscate22.Replay.sound
~~~

### DefinedLensClock.lean

~~~lean
import LensAreaMonotone
namespace Lemniscate22
noncomputable section
open Set

def saturationTime : ℝ := angularClock (Real.pi/2)

def lensByTime (u : ℝ) : Set ℝ :=
  insert 0 {v | ∃ θ, 0≤θ ∧ θ≤Real.pi/2 ∧ angularClock θ≤u ∧ v=lensAreaRatio θ}

theorem lensByTime_nonempty (u : ℝ) : (lensByTime u).Nonempty :=
  ⟨0, mem_insert _ _⟩

theorem lensByTime_upper (u : ℝ) : ∀ v ∈ lensByTime u, v≤1 := by
  intro v hv
  rcases hv with hv | ⟨θ,h0,hπ,_,rfl⟩
  · subst v
    norm_num
  · exact lens_area_ratio_le_one h0 hπ

theorem lensByTime_bdd (u : ℝ) : BddAbove (lensByTime u) := ⟨1,lensByTime_upper u⟩

theorem lensByTime_mono {x y : ℝ} (h : x≤y) : lensByTime x ⊆ lensByTime y := by
  rintro v (hv|⟨θ,h0,hπ,ht,rfl⟩)
  · exact Or.inl hv
  · exact Or.inr ⟨θ,h0,hπ,ht.trans h,rfl⟩

def definedY (u : ℝ) : ℝ :=
  if saturationTime≤u then Real.exp (2*(u-saturationTime)) else sSup (lensByTime u)

private theorem one_le_exp_tail {u : ℝ} (h : saturationTime≤u) :
    1 ≤ Real.exp (2*(u-saturationTime)) := by
  rw [←Real.exp_zero]
  apply Real.exp_le_exp.mpr
  linarith

theorem definedY_mono : Monotone definedY := by
  intro u v huv
  unfold definedY
  split_ifs with hu hv
  · apply Real.exp_le_exp.mpr
    linarith
  · exact False.elim (hv (hu.trans huv))
  · have H : sSup (lensByTime u)≤1 := csSup_le (lensByTime_nonempty _) (lensByTime_upper _)
    exact H.trans (one_le_exp_tail (by assumption))
  · exact csSup_le (lensByTime_nonempty _) (fun z hz => le_csSup (lensByTime_bdd _) (lensByTime_mono huv hz))

theorem definedY_has_lens_clock_bounds : LensClockBounds definedY saturationTime := by
  refine ⟨definedY_mono, ?_, ?_, ?_⟩
  · intro u _
    unfold definedY
    split_ifs
    · positivity
    · exact le_csSup (lensByTime_bdd _) (mem_insert _ _)
  · intro θ h0 hπ
    unfold definedY
    split_ifs with hC
    · exact (lens_area_ratio_le_one h0.le hπ.le).trans
        (one_le_exp_tail hC)
    · exact le_csSup (lensByTime_bdd _) (Or.inr ⟨θ,h0.le,hπ.le,le_rfl,rfl⟩)
  · intro u hu
    simp [definedY,hu]

end
end Lemniscate22
#print axioms Lemniscate22.definedY_has_lens_clock_bounds
~~~

### ClockSaturation.lean

~~~lean
import DenseClockReplay0000
import TailReplaySound
namespace Lemniscate22

theorem saturation_clock_le_certificate :
    angularClock (Real.pi/2)≤(tailUpperTime:ℝ) := by
  let x : ℚ := 3141592653589794/2000000000000000
  have hm : (x,tailUpperTime) ∈ dataDenseClockReplay0000 := by decide +kernel
  have hi := soundDenseClockReplay0000 (x,tailUpperTime) hm
  have hmid : Real.pi/2≤(x:ℝ) := by
    norm_num [x]
    linarith only [cert_pi_upper]
  have hsq : (x:ℝ)^2≤5/2 := by norm_num [x]
  exact (angular_clock_mono_on (by positivity [Real.pi_pos]) hmid hsq).trans hi

end Lemniscate22
#print axioms Lemniscate22.saturation_clock_le_certificate
~~~

### LensClockInverse.lean

~~~lean
import DefinedLensClock
import ClockStrictMono
import Mathlib.MeasureTheory.Integral.DominatedConvergence
namespace Lemniscate22
noncomputable section
open Set MeasureTheory

theorem angular_half_pi_sq : (Real.pi/2)^2≤5/2 := by
  have P := Real.pi_pos
  have Q := cert_pi_upper
  nlinarith [mul_nonneg P.le (sub_nonneg.mpr Q.le)]

theorem angular_clock_strict_mono :
    StrictMonoOn angularClock (Icc 0 (Real.pi/2)) := by
  intro x hx y hy hxy
  exact angular_clock_strict_of_sq hx.1 hxy
    ((((sq_le_sq₀ hy.1 (by positivity [Real.pi_pos])).2 hy.2)).trans angular_half_pi_sq)

theorem angular_clock_continuous :
    ContinuousOn angularClock (Icc 0 (Real.pi/2)) := by
  have p : 0≤Real.pi/2 := by positivity [Real.pi_pos]
  have H := angular_integrable p angular_half_pi_sq
  have C := intervalIntegral.continuousOn_primitive_interval' H (left_mem_uIcc (a:=(0:ℝ)) (b:=Real.pi/2))
  rw [uIcc_of_le p] at C
  exact continuousOn_const.mul C

theorem definedY_of_angle {θ : ℝ} (h0 : 0≤θ) (hπ : θ≤Real.pi/2) :
    definedY (angularClock θ)=lensAreaRatio θ := by
  have m : θ ∈ Icc 0 (Real.pi/2) := ⟨h0,hπ⟩
  unfold definedY
  split_ifs with h
  · have E : θ=Real.pi/2 := by
      by_contra! n
      have p := lt_of_le_of_ne hπ n
      exact (not_lt_of_ge h)
        (angular_clock_strict_mono m (right_mem_Icc.mpr (by positivity [Real.pi_pos])) p)
    subst θ
    rw [lensAreaRatio_pi_half]
    simp [saturationTime]
  · apply le_antisymm
    · apply csSup_le (lensByTime_nonempty _)
      intro z hz
      rcases hz with hz | ⟨v,hv0,hvπ,hC,rfl⟩
      · subst z
        exact lens_area_ratio_nonnegative h0
      · have le : v≤θ := by
          by_contra! hn
          exact (not_lt_of_ge hC) (angular_clock_strict_mono m ⟨hv0,hvπ⟩ hn)
        exact lens_area_ratio_mono hv0 le hπ
    · exact le_csSup (lensByTime_bdd _) (Or.inr ⟨θ,h0,hπ,le_rfl,rfl⟩)

end
end Lemniscate22
#print axioms Lemniscate22.definedY_of_angle
~~~

## Remaining paper-level clarifications

In (F2), absolute continuity of the area is asserted on each bounded interval of levels. Positivity of each side’s equilibrium mass follows from the positive outward Green normal derivative along its analytic boundary (Hopf boundary lemma). For the connected covering corollary, fill the bounded complementary components: filling does not change logarithmic capacity or circumradius, as the exterior Green function and the circumscribed disk are unchanged. These are exposition clarifications, not additional inputs to the numerical comparison.

The bibliography registry mismatches should not be used as substitute sources: the intended references are [Bloom’s exact problem page](https://www.erdosproblems.com/509) and [the catalogue record of Pommerenke’s 1975 monograph](https://katalog.bibliothek.kit.edu/bib/575562), not the Agama or Lehto records.
