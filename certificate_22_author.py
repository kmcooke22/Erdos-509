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
