"""Exact finite tests for Paper 34, using only the Python standard library.
The tests do not verify a limiting probability or an analytic error bound.
"""
from collections import Counter
from math import gcd, isqrt, prod

LIMIT = 350000
N = LIMIT + 2
spf = list(range(N + 1))
for q in range(isqrt(N), 1, -1):
    spf[q*q::q] = [q] * ((N - q*q)//q + 1)


def factor(n):
    while n > 1:
        yield spf[n]
        n //= spf[n]


def mate(p):
    return p + 2 if p % 6 == 5 else p - 2


def prime(n):
    return n >= 2 and spf[n] == n


def label(n):
    c = Counter()
    for q in factor(n):
        c.update(labels[q])
    return c


def depth_count(v):
    return sum(v.values())


labels = {}
records = []
lower = set()
regular = 0
for p in range(5, LIMIT + 1):
    if not prime(p):
        continue
    t = mate(p)
    if prime(t):
        labels[p] = Counter({min(t,p): 1})
        lower.add(min(t,p))
    else:
        assert all(q < p for q in factor(t))
        labels[p] = label(t)
        assert prod(q + 1 for q in factor(t)) > p + 1
        regular += 1
    v = labels[p]
    h = depth_count(v)
    # Compare ratios (41) by integer exponentiation.
    setting_record = not records or p+1 > (records[-1]+1)**h
    assert setting_record == prime(t)
    if setting_record:
        assert h == 1
        records.append(p)
    # Direct upper and lower potentials incl. all prime powers.
    assert prod(q for q in v.elements()) * 2 <= p * 2**h
    assert p+1 <= prod(q+3 for q in v.elements())
    assert p <= prod(q+2 for q in v.elements())
assert (regular,len(records),records[-1]) == (23133,6842,349933)

# Check (38) via the two endpoints of every admissible pair.
# For prime endpoints the other endpoint must have the same label.
pairs = same = 0
for m in range(1,(LIMIT-1)//6+1):
    a,b = 6*m-1,6*m+1
    pairs += 1
    if label(a) == label(b):
        same += 1
    else:
        assert not prime(a) and not prime(b)

# Check the finite minimization in (39) in two ways. A test a is
# equivalent to the vector inequality V(a) <= j V(p).
def cost(v,w):
    if any(w[r] == 0 for r in v):
        return None
    return max((c+w[r]-1)//w[r] for r,c in v.items())


def measure(p,cutoff=LIMIT):
    def restrict(v):
        return Counter({r:c for r,c in v.items() if r<=cutoff})
    w = restrict(labels[p])
    candidates = [restrict(label(a)) for a in range(2,p+1) if gcd(a,6)==1]
    required = Counter()
    for v in candidates:
        required |= v
    j = cost(required,w) if required else 1
    if j is None:
        assert any(set(v) - set(w) for v in candidates)
    else:
        for i in range(1,j+1):
            ok = all(all(2*c <= 2*i*w[r] for r,c in v.items())
                     for v in candidates)
            assert ok == (i == j)
        for r in lower:
            if r<=cutoff and r <= p:
                power,h = r,1
                while power*r <= p:
                    power *= r
                    h += 1
                assert j*w[r] >= h and r**(2*h) >= p
    return j


test_primes = [p for p in labels if p<=1000]
values = [measure(p) for p in test_primes]
assert values[:3] == [1,1,None]
assert (pairs,same)==(58333,26999)
assert len(values)==166 and sum(j is not None for j in values)==2
for r in (5,11,17):
    partial = [measure(p,r) for p in test_primes]
    assert any(j and j>1 for j in partial)
    print("through root, finite exponents, largest finite",r,
          sum(j is not None for j in partial),max(j for j in partial if j))
print("primes, strict records, last record",len(labels),len(records),records[-1])
print("neighboring pairs, equal labels",pairs,same)
print("divisibility tests, finite exponents",len(values),sum(j is not None for j in values))
