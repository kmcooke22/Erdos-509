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

