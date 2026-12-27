"""Finite exact checks for Paper 38. Python 3.9 and later."""
from collections import Counter
from fractions import Fraction as Rat
from math import gcd, isqrt

limit = 200_000
spf = list(range(limit+3))
for i in range(isqrt(limit+2),1,-1):
    spf[i*i::i] = [i]*((limit+2-i*i)//i+1)


def T(n):
    assert n > 1 and gcd(n,6) == 1
    return n-2 if n%6 == 1 else n+2


def factors(n):
    while n > 1:
        q = spf[n]
        yield q
        n //= q


def terminal(p):
    return spf[T(p)] == T(p)


def F(n):
    return Counter(min(q,T(q)) for q in factors(n) if terminal(q))


V = {}
D = {}
for p in range(5,limit+1,2):
    if spf[p] != p:
        continue
    t = T(p)
    assert T(t) == p
    if terminal(p):
        V[p] = Counter([min(t,p)])
    else:
        v = Counter()
        for q in factors(t):
            assert q < p
            v.update(V[q])
        V[p] = v
        D[p] = F(t)


def vector(n):
    result = Counter()
    for t in factors(n):
        result.update(V[t])
    return result


# Every one-terminal first split in this range supplies a relation (6).
units = {}
relations = 0
for u, row in D.items():
    if sum(row.values()) != 1:
        continue
    t, = [q for q in factors(T(u)) if terminal(q)]
    r = min(t,T(t))
    b = T(u)//t
    assert not F(b)
    assert V[u] == vector(b) + Counter({r:1})
    units.setdefault(r,(u,b))
    relations += 1
assert V[37] == V[47] == Counter({5:2})
assert 37 in D and 47 in D
print("unit relations, labels represented",relations,len(units))

# Store factorizations to avoid refactoring large products.
def image(factors_list, op):
    value = Counter()
    for n in factors_list:
        value.update(op(n))
    return value


from itertools import product
from math import prod
examples = 0
for r in (5,11,17,29):
    for j, p0, q0, s0, protect in product(range(-3,4),range(3),range(3),range(3),(0,1)):
        p,q,s = [r]*p0, [r]*q0, [r]*s0
        u,b = units[r]
        adjustment = j - q0 - s0 + p0
        for _ in range(abs(adjustment)):
            p.append(b if adjustment > 0 else u)
            q.append(u if adjustment > 0 else b)
        if protect and j > 0:
            p.extend([u]*j)
            q.extend([u]*j)
        ratio = Rat(prod(p),prod(q)*prod(s))
        while ratio < Rat(6,5):
            p.append(47)
            q.append(37)
            ratio *= Rat(47,37)
        while ratio > Rat(9,5):
            p.append(37)
            q.append(47)
            ratio *= Rat(37,47)
        assert Rat(6,5) <= ratio <= Rat(9,5)
        for seq,count in ((p,p0),(q,q0),(s,s0)):
            assert image(seq,F) == Counter({r:count} if count else {})
        v = image(q,vector) + image(s,vector)
        v.subtract(image(p,vector))
        assert {t:h for t,h in v.items() if h} == ({r:j} if j else {})
        if protect:
            assert image(p,vector)[r] >= j
        examples += 1
print("coefficient checks",examples)

# Exact endpoint margins before shifts of size two.
h = Rat(1001,1000)
assert Rat(59,100) < Rat(6,10) < Rat(6,10)*h**2 < Rat(61,100)
assert Rat(17,10) < Rat(185,100)/(Rat(6,10)*Rat(18,10))
assert Rat(185,100)*h**2/(Rat(6,10)*Rat(12,10)) < Rat(26,10)
assert Rat(184,100) < Rat(185,100) < Rat(185,100)*h**4 < Rat(187,100)
assert 59*17*2 > 187*10 and 61*26 < 184*10

# Freeing another slot permutes the forbidden reduced residue classes.
trials = 0
for l in (5,7,11,13,17,19):
    for c,d,sign in product(range(l),range(l),(-1,1)):
        sizes = set()
        for factor in range(1,l):
            bad = {v for v in range(1,l) if (c*factor*v-2)%l == 0
                   or (d*factor*v-2*sign)%l == 0}
            sizes.add(len(bad))
        assert len(sizes) == 1 and max(sizes) <= 2
        trials += 1
print("local sieve checks",trials)

# Distinct integer inputs for the exact example on the last page.
X = 76_000_000
p,q,s = 140263391,5309,16127
assert all(all(n%i for i in range(2,isqrt(n)+1)) for n in (p,q,s,1657,84649))
assert T(p) == 1657*84649 and T(q) == 47*113 and T(s) == 127**2
assert all(t in D for t in (1657,84649,47,113,127))
assert not D[q] and not D[s]
assert X < p <= 2*X and p < 2*q*s <= 2*p and q < s
assert q*s == 85618243
assert 184*X < 100*p < 187*X
assert 59**2*X < 100**2*q*q < 61**2*X
assert 17**2*X < 10**2*s*s < 26**2*X
vp = V[1657] + V[84649]
assert vp == Counter({5:10})
assert V[q] == Counter({5:5}) and V[s] == Counter({5:6})
print("exact example",p,q,s,vp,V[q],V[s])

assert next(a for a in range(5,100) if gcd(a,6)==1
            and any(k>vp[r] for r,k in vector(a).items())) == 11
