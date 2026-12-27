"""Exact finite checks for Paper 36, pages 1–4, 7 and 12. Python 3.10 and later.
The finite tests cannot certify an asymptotic or a limit.
"""
from bisect import bisect_left
from fractions import Fraction
from math import isqrt


def prime(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


scale = Fraction(6, 5)
assert scale**2 < 2
for r, q in [(5, 23), (29, 839)]:
    assert all(prime(i) for i in (r, r + 2, q))
    assert q % 6 == 5 and q + 2 == r*r
    # Each term 2 log(r/2) / log(6q/5) exceeds one half.
    assert Fraction(r, 2)**4 > scale*q

limit = 2**21
spf = list(range(limit + 3))
for i in range(isqrt(limit + 2), 1, -1):
    spf[i*i::i] = [i]*((limit + 2 - i*i)//i + 1)

labels = {}
primes = []
for p in range(5, limit + 1):
    if spf[p] != p:
        continue
    t = p + 2 if p % 6 == 5 else p - 2
    if spf[t] == t:
        labels[p] = (int(min(t,p) == 5), int(min(t,p) == 29))
    else:
        v = [0, 0]
        while t > 1:
            q = spf[t]
            assert q < p
            for j in range(2):
                v[j] += labels[q][j]
            t //= q
        labels[p] = tuple(v)
    a, b = labels[p]
    assert 2*5**a*29**b <= p*2**(a+b)
    if p % 6 == 1 and p % 25 == 2 and p > 27:
        primes.append(p)


def population(x):
    return primes[bisect_left(primes,x):bisect_left(primes,x*scale)]


def lower_quartile(values, i):
    return sorted(labels[p][i] for p in values)[(len(values)-1)//4]


count = strict = comparisons = failures = 0
for x in range(100000,1600000,20000):
    A = population(x)
    for i, q in enumerate((23, 839)):
        B = population(Fraction(5*x, 6*q))
        if not A or not B or q in B:
            continue
        assert 2*B[0]*q > A[-1] and B[-1]*q <= A[0]
        assert all(spf[p-2] < p-2 for p in A+B)
        size = len(A)*len(B)
        comparisons += size
        f = sum(labels[s][i]+2 > labels[p][i] for s in B for p in A)
        failures += f
        if lower_quartile(A,i) < lower_quartile(B,i)+2:
            assert 16*f >= 3*size
            strict += 1
        count += 1
assert (count,strict,comparisons) == (119,119,429151)
print("windows, windows satisfying (6), comparisons, strict failures",
      count,strict,comparisons,failures)

# Signed representatives for F = {5,29}.  Each tuple is
# (exponent, representative).  The representative is recovered
# independently from the terminal counts in the last verification.
def factors(n):
    d = 5
    while d*d <= n:
        while n % d == 0:
            yield d
            n //= d
        d += 2
    if n > 1:
        yield n


def project(n):
    a = b = 0
    for t in factors(n):
        x, y = labels[t]
        a += x
        b += y
    return a, b


reps = {}
lower = {}
upper = {}
both = 0
for p in labels:
    if p > 100000:
        break
    t = p + 2 if p % 6 == 5 else p - 2
    if spf[t] == t:
        r = min(p, t)
        lower[p], upper[p] = r-1, r+3
        d = 0
        if r not in (5, 29):
            while 3**(d+1) <= (r-2)*2**(d+1):
                d += 1
        minus, plus = ((d, 1), (d, r**3)) if d else ((0, p), (0, p))
    else:
        children = list(factors(t))
        low = high = 1
        for v in children:
            low *= lower[v]
            high *= upper[v]
        lower[p], upper[p] = low, high
        def combine(sign, special, replacement):
            d, a = 0, 1
            for v in children:
                e, b = reps[v][sign]
                d += e
                a *= b
            if p == special:
                assert d == 0
                return 1, replacement
            return d, a if d else p
        minus = combine(0, 47, 25)
        plus = combine(1, 23, 49)
    assert lower[p] <= p-1 and upper[p] >= p+1
    assert project(minus[1]) == labels[p] == project(plus[1])
    d, a = minus
    if d:
        assert a*3**d <= (min(p,t)-2)*2**d
    d, a = plus
    if d:
        assert a*2**d >= (max(p,t)+2)*3**d
    reps[p] = (minus, plus)
    both += int(bool(plus[0] and minus[0]))
assert reps[23][1] == (1,49) and reps[47][0] == (1,25)
assert len(reps) == 9590 and both > 0
print("prime inputs, inputs with both changes",len(reps),both)

# Common cofactor in the last example. Check every terminal, then (34).
from collections import Counter


def all_labels(n):
    pending = list(factors(n))
    answer = Counter()
    while pending:
        v = pending.pop()
        t = v + 2 if v % 6 == 5 else v - 2
        if prime(t):
            answer[min(v, t)] += 1
        else:
            pending.extend(factors(t))
    return answer


p, q, s = 79627, 379, 127
assert all(prime(t) and t % 6 == 1 for t in (p,q,s))
assert (p-2,q-2,s-2) == (5**3*7**2*13,29*13,5**3)
assert q > s and q*s == 48133 and p < 2*q*s <= 2*p
assert all_labels(p) == Counter({5:5,11:1})
assert all_labels(q*s) == Counter({5:3,11:1,29:1})
R2 = Fraction(7,5)
assert R2*Fraction(1001,1000) < Fraction(1402,1000)
assert Fraction(706,1402) > Fraction(1,2)
assert Fraction(708,1000)*Fraction(1402,1000) < 1
print("common 13 cancels", all_labels(p), all_labels(q*s))
