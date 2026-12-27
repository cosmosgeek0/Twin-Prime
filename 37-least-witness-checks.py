"""Exact finite checks for Paper 37. Use Python 3.9 or later."""
from collections import Counter
from fractions import Fraction
from math import isqrt, prod

X = 300_000
spf = list(range(X + 3))
for t in range(isqrt(X + 2), 1, -1):
    spf[t*t::t] = [t] * ((X+2-t*t)//t + 1)

V = {1: Counter()}
first = {}
primes = []
for n in range(5, X+1, 2):
    if n % 3 == 0:
        continue
    if spf[n] < n:
        u = spf[n]
        V[n] = V[u] + V[n//u]
    else:
        primes.append(n)
        t = n+2 if n % 6 == 5 else n-2
        u = spf[t]
        if u == t:
            V[n] = Counter({min(n,t): 1})
        else:
            V[n] = V[u] + V[t//u]
    assert prod((r-1)**k for r,k in V[n].items()) <= n-1
    for r,k in V[n].items():
        m = first.setdefault(r, [1])
        if k >= len(m):
            m.extend([n] * (k-len(m)+1))

# Compare with (6) and purity. Each final index tests the first
# minimum outside the enumeration. A larger product cannot enter it.
higher = 0
for r, m in first.items():
    assert m[1] == r and V[r] == Counter({r: 1})
    for k in range(2, len(m)+1):
        b = min(m[i]*m[k-i] for i in range(1,k))
        a = b-2 if b <= X+2 and spf[b-2] == b-2 else b
        if k == len(m):
            assert a > X
        else:
            assert m[k] == a and V[a] == Counter({r:k})
            higher += 1

assert (len(V),len(primes),len(first),higher) == (100000,25995,2993,38)
print("inputs, primes, labels, higher minima",len(V),len(primes),len(first),higher)
print("costs at 5, 11, 29",first[5],first[11],first[29])

# The first missed label in increasing order gives an initial upper
# bound. All labels above it cost strictly more, even for one copy.
roots = sorted(first)
for p in primes:
    best = next(r for r in roots if not V[p][r])
    for r in roots:
        if r >= best:
            break
        m = first[r]
        k = V[p][r] + 1
        if k < len(m):
            best = min(best,m[k])
    direct = next(n for n in V if not all(k <= V[p][r] for r,k in V[n].items()))
    assert direct == best
print("first failed comparisons",len(primes))

# Test the pruning inequality retaining only five. Construct the representative by
# pruning actual subtrees, and verify the margin by integer powers.
kept = {1: 1}
outside = 0
for n in V:
    if n == 1:
        continue
    if len(V[n]) == int(5 in V[n]):
        kept[n] = n
        continue
    t = n if spf[n] < n else n+2 if n%6 == 5 else n-2
    v = spf[t]
    a = 1 if v == t else kept[v]*kept[t//v]
    kept[n] = a
    assert V[a] == +Counter({5: V[n][5]})
    lost = {r:k for r,k in V[n].items() if r != 5}
    assert 2*a*prod((2*r-1)**k for r,k in lost.items()) <= (2*n-1)*2**sum(lost.values())
    outside += 1
print("pruned inputs",outside)

# Mixed replacement in (31) and its exact logarithmic slack bound.
assert spf[449] == 449 and 449 + 2 == 11*41
assert V[449] == Counter({11:1,41:1})
assert first[11][2] == 121 and first[41][2] == 1681
assert Fraction(2,451) > Fraction(2,10**3) + Fraction(2,40**3)

# Recover the direct incidence row (33) from the original rows.
tested = 0
for p in primes:
    t = p+2 if p%6 == 5 else p-2
    if t == spf[t]:
        continue
    row = V[p].copy()
    direct = Counter()
    while t > 1:
        v = spf[t]
        u = v+2 if v%6 == 5 else v-2
        if spf[u] == u:
            direct[min(u,v)] += 1
        else:
            row.subtract(V[v])
        t //= v
    assert all(k >= 0 for k in row.values()) and +row == direct
    tested += 1
print("direct incidence rows",tested)

# The first representative for an exact vector also minimizes coverage
# by the deletion argument. Verify the asserted local inequalities.
joint = {}
for n,v in V.items():
    w = tuple(sorted(v.elements()))
    joint.setdefault(w,n)
splits = 0
for w,n in joint.items():
    if not w:
        continue
    for i,r in enumerate(w):
        a = joint[w[:i]+w[i+1:]]
        assert 2*n >= (2*r-1)*a + 1
    if len(w) == 1:
        continue
    t = n if spf[n] != n else n+2 if n%6 == 5 else n-2
    v = spf[t]
    assert v != t
    a = tuple(sorted(V[v].elements()))
    b = tuple(sorted(V[t//v].elements()))
    assert tuple(sorted(a+b)) == w
    assert n <= joint[a]*joint[b] <= n+2
    splits += 1
print("joint minima, nontrivial splittings",len(joint),splits)

# Rigorous log bounds for the two parts of the integral on page 8.
def log_bounds(n):
    u = Fraction(n-1, n+1)
    terms = 24
    lo = 2*sum(u**(2*j+1)/(2*j+1) for j in range(terms))
    return lo, lo + 2*u**(2*terms+1)/((2*terms+1)*(1-u*u))


l2 = log_bounds(2)[1]
l3 = log_bounds(3)[1]
l5 = log_bounds(5)[0]
first_part = 2*l2 - 1/(4*l2) - 2/(9*l3)
tail = 1/(4*l5)
assert first_part < Fraction(825,1000) and tail < Fraction(16,100)
print("integral upper bounds",float(first_part),float(tail))
