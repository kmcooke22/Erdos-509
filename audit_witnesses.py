#!/usr/bin/env python3
"""Read-only independent replay of the stored Proposition 15 witnesses.

No import of the discovery module. This confirms numerical bounds given the
analytic enclosure formulas and Proposition 15 box rejection criteria.
"""
from bisect import bisect_right
from fractions import Fraction as F
from functools import lru_cache
import gzip
import hashlib
import json
from math import factorial
from pathlib import Path
import sys

B = F(11, 5)
ROOT = F(9, 100), F(7, 10), F(1, 100), F(1, 2)
EXPECTED = [0, 8, 36, 17559]
SCALE = 10**32
SHA = "7ed34aa1a4752d9183afdd6e31ef268440cd5ab65a1bdff4389761195bd3d68f"

def require(ok, message):
    if not ok:
        raise ValueError(message)

def ceil_div(a, b):
    return -(-a//b)

@lru_cache(None)
def positive_exp(x):
    """Outward integer fixed-point Taylor of degree 26 on [0,1/4]."""
    if x < 0:
        low, high = positive_exp(-x)
        return SCALE*SCALE//high, ceil_div(SCALE*SCALE, low)
    k = 0
    while x > F(1,4):
        x /= 2
        k += 1
    p, q = x.numerator, x.denominator
    lo = hi = termlo = termhi = SCALE
    for n in range(1, 27):
        termlo = termlo*p//(q*n)
        termhi = ceil_div(termhi*p, q*n)
        lo += termlo
        hi += termhi
    # Each successive ratio in the remaining tail is at most 1/112,
    # since x <= 1/4 and the denominator after the first tail term is >=28.
    hi += ceil_div(112*termhi*p, 111*27*q)
    for _ in range(k):
        lo, hi = lo*lo//SCALE, ceil_div(hi*hi, SCALE)
    return lo, hi

def exp_le(x, upper):
    return F(positive_exp(x)[1], SCALE) <= upper

def le_exp(lower, x):
    return lower <= F(positive_exp(x)[0], SCALE)

def alternating(partial_term, n):
    lo = sum(((-1)**k * partial_term(k) for k in range(n)), F(0))
    hi = lo + (-1)**n*partial_term(n)
    return min(lo, hi), max(lo, hi)

def atan(x,n):
    return alternating(lambda k: x**(2*k+1)/(2*k+1),n)

def sin(x,n):
    return alternating(lambda k: x**(2*k+1)/factorial(2*k+1),n)

def log7half_upper():
    # log(7)/2 = 3 atan h(1/3) - atan h(1/15).
    def atanh(x, n):
        s = sum((x**(2*k+1)/(2*k+1) for k in range(n)), F(0))
        return s, s + x**(2*n+1)/((2*n+1)*(1-x*x))
    return 3*atanh(F(1,3),28)[1]-atanh(F(1,15),19)[0]

def scalar_audit(T):
    a,b = atan(F(1,5), 26)
    c,d = atan(F(1,239), 12)
    pi_lo,pi_hi = 16*a-4*d,16*b-4*c
    # Round here for a compact denominator; this deliberately uses a
    # grid distinct from the generator's numerical enclosure precision.
    pi_lo = F((pi_lo*SCALE).__floor__(), SCALE)
    pi_hi = F((pi_hi*SCALE).__ceil__(), SCALE)
    # Convex midpoint tail from 160.5 (not the original
    # midpoint integral from 60.5); 16 rather than 14 retained zeta terms.
    coeff = []
    for k in range(1,17):
        s = sum((F(1,m**(2*k)) for m in range(1,161)),F(0))
        s += F(1,2*k-1)/F(321,2)**(2*k-1)
        coeff.append(F((s*SCALE).__ceil__(), SCALE))
    def clock(x):
        # The omitted zeta factors do not exceed zeta(32); bound the
        # omitted reciprocal odd denominators by 1/33.
        return sum((c*x**(2*k+1)/(2*k+1) for k,c in enumerate(coeff)),F(0)) + coeff[-1]*x**33/(33*(1-x*x))
    require(clock(F(1,2)) <= T, "clock upper estimate is not confirmed")
    sample_ends = (pi_lo*1024).__floor__()
    upper_times = [F(0)]
    for j in range(1,sample_ends+1):
        # theta = j/2048, and theta/pi <= theta/pi_lo.
        z = clock(F(j,2048)/pi_lo)
        upper_times.append(F((z*SCALE).__ceil__(),SCALE))
    require(all(a<=b for a,b in zip(upper_times,upper_times[1:])), "clock monotonicity")

    @lru_cache(None)
    def sample_area(j):
        if j == 0:
            return F(0)
        theta = F(j,2048)
        num = 2*theta-sin(2*theta,23)[1]
        sinlo, sinhi = sin(theta,22)
        require(0 < sinlo <= sinhi and num >= 0, "signed sample enclosure")
        den = pi_hi*sinhi**2
        return F(((num/den)*SCALE).__floor__(),SCALE)

    def y_bound(u, bound):
        if u >= T:
            return le_exp(bound, 2*(u-T))
        j = bisect_right(upper_times,u)-1
        return bound <= sample_area(j)

    return y_bound

def run(path):
    require(hashlib.sha256(path.read_bytes()).hexdigest()==SHA, "wrong archive hash")
    with gzip.open(path,"rt",encoding="ascii") as f:
        trace = json.load(f)
    beta, gamma, T = (F(trace[key]) for key in ("sqrt3_baseline_upper", "log7half_upper", "clock_upper"))
    require(0<=2-beta and 4*(2-beta)**2<=3, "sqrt(3) enclosure")
    require(0<gamma and log7half_upper()<=gamma, "log(7) enclosure")
    require(0<T<=F(8753167,10**7), "clock cutoff")
    y_bound = scalar_audit(T)
    require(F(positive_exp(F(9,100))[1],SCALE)*2 < B, "initial height cutoff")
    require(F(positive_exp(F(7,10))[0],SCALE) > 2, "terminal height cutoff")
    require(F(positive_exp(-F(891,100))[1],SCALE)*100 < F(9,100), "mass cutoff")
    rows = iter(trace["rows"])
    nodes = depthmax = i = 0
    counts = [0]*4
    maximum = len(trace["rows"])
    record = next(rows,None)
    stack = [(*ROOT,0)]
    while stack:
        t0,t1,m0,m1,depth = stack.pop()
        nodes += 1
        depthmax = max(depth,depthmax)
        require(record is not None, "not enough leaves")
        require(len(record)==11, "malformed row")
        rbox = tuple(map(F,record[:4]))
        if rbox != (t0,t1,m0,m1):
            require(depth < 20 and nodes < 2*maximum-1, "tree does not match ordered leaves")
            if 4*(t1-t0)>5*(m1-m0):
                mid = (t0+t1)/2
                stack.extend([(mid,t1,m0,m1,depth+1),(t0,mid,m0,m1,depth+1)])
            else:
                mid = (m0+m1)/2
                stack.extend([(t0,t1,mid,m1,depth+1),(t0,t1,m0,mid,depth+1)])
            continue
        C,a,b,u,v,L = map(F,record[5:])
        kind = record[4]
        i += 1
        require(type(kind) is int and 0<=kind<=3, f"unknown rejection at leaf {i}")
        require(C>0 and exp_le(t1,C)
                and exp_le(-t0*(1-m1)/m1,a) and exp_le(-t0*m0/(1-m0),b),
                f"directed exponential failure at leaf {i}")
        l,r=1-b,a
        if kind==0:
            require(2*C < B, f"height rejection at {i}")
        elif kind==1:
            require(l>r, f"width rejection at {i}")
        else:
            require(l<=r and 0<=u and 0<=v and 0<=L and y_bound(t0/m1,u)
                    and y_bound(t0/(1-m0),v),f"clock/area input failure at leaf {i}")
            # Minimize quadratic by testing both endpoints and, only if
            # within the interval, its stationary point.
            xs=[l,r]
            if u+v>0 and l*(u+v)<=v<=r*(u+v):
                xs.append(v/(u+v))
            require(all(L <= B**2*(u*x**2+v*(1-x)**2) for x in xs),
                    f"area bound at leaf {i}")
            if kind==2:
                require(L>C*C, f"area rejection at {i}")
            else:
                # Cancel positive C^2 instead of dividing by it.
                gap = B-beta*C
                require(gap>0 and gamma*max(F(0), C*C-L)<gap*gap,
                        f"radius rejection at {i}")
        counts[kind]+=1
        record=next(rows,None)
    require(record is None and i==maximum and nodes==2*i-1==trace["nodes"]
            and counts==trace["rejections"]==EXPECTED and depthmax==20, "incomplete replay")
    print(f"PASS: sha256={SHA}; {nodes} nodes, {i} leaves, depth {depthmax}")
    print(f"PASS: rejection counts {counts}; directed exp, area and clock bounds and root cutoffs")
    print("Scope: independently recomputed rational witnesses, conditional on the manuscript's analytic enclosure formulas and box reduction.")

if __name__=="__main__":
    run(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name("PROPOSITION15_LEAVES.json.gz"))
