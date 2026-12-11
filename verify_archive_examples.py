#!/usr/bin/env python3
"""Exact checks for selected Twin Prime archive examples. Python 3.9+, no packages.

Run python3 verify_archive_examples.py. Each function also explains its witness.
All inputs are below. No network, archived programs, files or floating point.

Source at commit 0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240 of
https://github.com/cosmosgeek0/Twin-Prime
history/twin-prime-research-history-2026-11-25.tar.xz, member
research/Saved ChatGPT Research/2026-11-19/Twin-prime-full-record.txt
SHA-256 d18ba2e2d406021bdcd1d97abbf56e6fc9c778c6c816933620a39f0b4992e7e9.
Line references use that 46,921-line file. Add 277 in the combined copy.

These examples test implications from limited observations. They estimate
neither the incidence of a shape next to a prime nor any open energy bound.
Original mathematics involved ChatGPT and Codex. OpenAI ChatGPT (GPT-6)
reconstructed and tested this code. No independent human review is claimed.
admin@cosmosgeek.org | b321014@iiit-bh.ac.in
"""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations, product
from math import isqrt, prod


def check(condition, label):
    if not condition:
        raise ArithmeticError(label)


def subsets(row):
    # Positions are distinct even when their values coincide.
    for j in range(len(row) + 1):
        yield from combinations(row, j)


def tag_differences(signed_rows):
    full, pooled = Counter(), Counter()
    for parts, signed in signed_rows:
        check(sum(parts) == 11 and min(parts) > 0, "partition")
        for tags in subsets(parts):
            if 8*sum(tags) <= 5*11:
                full[tuple(sorted(tags))] += signed
                pooled[len(tags), sum(tags)] += signed
    check(not any(pooled.values()), "selected count and total")
    return {key:v for key,v in full.items() if v}


def short_tags():
    """Section 308HH, lines 30424-30430. Smoothing at 30358, tensor at 30364.

    Each row partitions 11. Divide entries by 11 for factor shares. Split
    rows by parity of length (ambient rank) and divide each weight by 231
    within its group. For any bounded f, observe the SUM of f over indexed
    subsets whose selected shares total <= 5/8. Include the empty subset.
    The two expected sums coincide if f sees only selected count and total,
    or if it sees all selected shares on subsets of size at most two.
    This concerns first moments of these sums. Conditioning on ambient rank
    or testing the joint law of several sums is outside the specification.

    The balanced rank-two atom (5,6)/11 has probabilities 10/231 and 0.
    Three tags already separate the laws. In particular (1,1,3) and (1,2,2)
    have equal count and total but opposite discrepancies.

    To smooth, take 11 exchangeable positive leaves summing to one, with
    bounded symmetric density near the equal point and each deviation
    < 1/1000. Group them uniformly into the indicated block sizes. A selected
    total has a law depending only on its leaf count. The joint selected
    shares have a law depending only on the selected block sizes, with
    labels randomized. The cutoff never changes. Thus all equalities persist.

    For the two-site use let sigma be even law minus odd law after smoothing.
    On ranks 2-5 let rho have density 1/(r! prod x_i) in simplex coordinates.
    Block summation has full rank on each simplex (vary a leaf of each block
    against a leaf of the last). Compact bounded input thus gives bounded
    density d|sigma|/d rho, say <= K. Add t sigma x sigma to the measure
    [1-(-1)^(r+s)] rho x rho for 0<t<=2/K^2, restricting rho away from
    zero shares on a compact set containing the support. The change is
    nonnegative on like parity, costs at most 2 on unlike parity, and
    leaves any prime axes untouched. It increases balanced pair mass on
    both sites together while each stated short test is unchanged against
    any opposite-site mask. This uses only the stated family of tests.
    Compare two-site-fractional-moments.tex section 9 (overlap transforms).
    """
    rows = [
        ((1,1,1,4,4),5), ((1,1,1,8),5), ((1,1,3,3,3),8),
        ((1,1,4,5),22), ((1,1,9),14), ((1,2,2,6),24),
        ((1,2,3,5),48), ((1,2,8),96), ((1,4,6),14),
        ((1,5,5),46), ((1,10),84), ((2,2,2,2,3),16),
        ((2,2,2,5),24), ((2,3,3,3),12), ((2,3,6),20),
        ((3,3,5),12), ((4,7),2), ((5,6),10),
    ]
    check(F(6,11)+F(11,1000) < F(5,8) < F(7,11)-F(11,1000), "slack")
    ranks = Counter()
    for parts, w in rows:
        check(w > 0, "positive weight")
        ranks[len(parts)] += w
    check(ranks == {2:96, 3:202, 4:135, 5:29}, "rank weights")
    check(sum(w for p,w in rows if p == (5,6)) == 10, "balanced mass")
    diff = tag_differences((p,(-1)**len(p)*w) for p,w in rows)
    check(diff == {(1,1,3):-24, (1,2,2):24, (1,1,4):-8,
                   (1,2,3):48, (2,2,2):-40}, "full tag discrepancies")
    print("308HH   even = odd = 231, balanced probabilities 10/231 vs 0")
    print("        nonzero short tag differences times 231:", diff)

    # Lines 30420-30422. The smaller ten-row table already matches count
    # and total but fails at TWO tags. Raw integer weights are used.
    ten = [((1,3,7),9), ((1,5,5),12), ((1,10),21), ((2,2,2,2,3),5),
           ((2,2,2,5),20), ((2,2,7),21), ((2,3,3,3),9), ((2,3,6),7),
           ((3,3,5),3), ((5,6),7)]
    diff = tag_differences((p,(-1)**len(p)*w) for p,w in ten)
    check(diff == {(1,3):-9, (2,2):9, (1,5):-24, (3,3):24}, "ten rows")

    # Lines 30356-30358. This single-site signed change matches every
    # short multiset, even beyond two tags. Its odd rows have BOTH signs.
    # Tensoring it with itself creates a negative odd-odd cell where the
    # reference starts at zero. It cannot replace the 18-row construction.
    signed = [((1,2,2,2,4),1), ((1,2,2,3,3),-3), ((1,2,3,5),12),
              ((1,2,8),-9), ((1,3,7),-6), ((1,4,6),-1), ((1,5,5),-6),
              ((1,10),12), ((2,2,2,2,3),F(-3,2)), ((2,2,2,5),5),
              ((2,2,7),-6), ((2,3,3,3),2), ((2,4,5),-3), ((2,9),4),
              ((3,3,5),-3), ((3,4,4),F(3,2)), ((5,6),1)]
    # A short selection leaves at least one unselected block. At rank
    # <=5 exactly the 27 multisets of length <=4 and total <=6 are possible
    # across all partitions (complete a nonempty selection by one block).
    possible = {p for r in range(5)
                for p in combinations_with_replacement(range(1,7),r)
                if sum(p) <= 6}
    check(len(possible) == 27 and not tag_differences(signed), "17 rows")
    check(all(w >= 0 for p,w in signed if len(p)%2 == 0), "even rows")
    check(dict(signed)[5,6] == 1 and {w > 0 for p,w in signed
                                      if len(p)%2} == {False,True}, "odd rows")
    print("        10 rows fail at two tags, 17 match all with mixed odd signs")


def seven_tiles():
    """Archive subsection (CG), lines 24215-24231. A reference measure.

    A and B partition seven equal tiles into even and odd numbers of
    blocks. Weight each pair by W/2304. Let U sum (-1)^(j+1) times
    selected mass over nonempty selections of j blocks totaling <=2
    tiles. The base score is 2 U(A) U(B). Its mean stays -11/64 under
    either or both of the following additions.

    * Sum an antisymmetric function of the two selected block lists
      over pairs of nonempty selections of at most three tiles per side.
    * For selections on B totaling exactly three tiles, sum (-1)^(j+1)
      times any function of A and the selected total on B, or reverse
      sites. The function cannot also see how those three tiles split.

    S below is the matrix of unnormalized pair incidences. Symmetry
    cancels the first addition. The two zero products cancel the second
    conditionally on each opposite partition. At both sites draw independent
    copies of the same exchangeable vector of near-equal tile shares, with
    law independent of the partitions (sum one, each within 1/1000 of 1/7).
    Any selected list has a law determined by its block sizes.
    Three tiles have a common total law. Expected masses stay size/7.
    Hence the same averages hold for bounded functions of those shares.
    One and two tiles stay below 3/8, three between 3/8 and 1/2.

    Scope matters. Extend U through three tiles to V. Adding V(A)-V(B)
    to the base score cancels the negative mean (line 24231, D/2).
    No zero-cost transfer to arithmetic sums is asserted. Compare
    folded-divisor-correlation.tex lines 28-68 for actual correlations.
    """
    even = ["111112","1123","1222","16","25","34"]
    odd = ["1111111","11113","11122","124","223"]
    patterns = [(1,),(2,),(1,1),(3,),(1,2),(1,1,1)]
    W = [[0,0,0,147,147],[0,0,0,168,168],[10,14,84,189,189],
         [20,28,168,0,0],[60,84,504,0,0],[30,42,252,0,0]]
    def incidence(code):
        p = tuple(map(int,code))
        check(sum(p) == 7, "seven tiles")
        counts = Counter(t for t in subsets(p) if t and sum(t) <= 3)
        check(set(counts) <= set(patterns), "low patterns")
        return [counts[t] for t in patterns]
    E, O = [list(map(incidence, rows)) for rows in (even,odd)]
    def dot(a,b):
        return sum(x*y for x,y in zip(a,b))
    def integrate(f):
        return sum(W[i][j]*f(a,b) for i,a in enumerate(E) for j,b in enumerate(O))
    c, u, v = (0,0,0,1,-1,1), (1,2,-2,0,0,0), (1,2,-2,3,-3,3)
    check(all(len(p)%2 == 0 for p in even) and all(len(p)%2 for p in odd),
          "partition parity")
    check(integrate(lambda a,b:1) == 2304 and min(map(min,W)) >= 0, "mass")
    check(all(dot(w,[dot(b,c) for b in O]) == 0 for w in W), "WOc")
    check(all(dot(w,[dot(a,c) for a in E]) == 0 for w in zip(*W)), "W^tEc")
    S = [[integrate(lambda a,b:a[i]*b[j]) for j in range(6)] for i in range(6)]
    check(S == list(map(list,zip(*S))), "symmetry")
    base = F(integrate(lambda a,b:2*dot(a,u)*dot(b,u)),49)
    extra = F(integrate(lambda a,b:dot(a,v)-dot(b,v)),7)
    check(base == -396 and base/2304 == F(-11,64) and base+extra == 0,
          "reference means")
    print("(CG)    reference mean -11/64, with the extra D/2 term 0")


def determinant(a):
    n = len(a)
    return sum((-1)**sum(p[i] > p[j] for i,j in combinations(range(n),2))
               * prod(a[i][p[i]] for i in range(n))
               for p in permutations(range(n)))


def reflected_signs():
    """Section 308IN, lines 36771-36779 and 36834-36836.

    On shares x_i>0 of sum 1 set D h = sum_J (-1)^|J| h(sum_{i in J} x_i).
    Take h(t)=2g(t)P(1-2t), P real of degree <=4, g continuous,
    g(t)+g(1-t)=1, g=1 through 1/2-v and 0 from 1/2+v, 0<v<1/210.
    If d and rank k have the same parity, pairing complementary J removes
    the fold on the monomial of degree d. Its kth difference is zero for
    k>d. At x_i=1/k every noncentral value lies outside the transition.
    At the center g=1/2, so the code uses the actual centered value.

    The readings are D h/2 for odd k and D h for even k. Each matrix has
    a nonzero leading square minor and a strictly positive right null
    vector. A nonzero surviving coefficient vector therefore gives some
    nonzero readings, whose positive weighted sum is zero. Both signs occur
    across the listed ranks, persisting on open sets of unequal shares by
    continuity. There is no requirement of two signs at one fixed rank.
    Compare folded-divisor-correlation.tex lines 58-68 and
    two-site-fractional-moments.tex lines 580-594 (unfolded cancellation).
    """
    tests = [
        ((5,7,9,11), (0,2,4), 2, (49878500,312594765,243902988,44129305),
         F(-27160576,6251175),
         [[6,-20,70,-252], [F(-2,5),F(4,7),F(-10,9),F(28,11)],
          [F(46,125),F(-44,343),F(86,729),F(-212,1331)]]),
        ((6,8,10), (1,3), 1, (135,208,55), F(-22,9),
         [[4,-10,28], [F(-4,9),F(1,2),F(-4,5)]]),
    ]
    for ranks, degrees, scale, null, minor, expected in tests:
        columns = []
        for k in ranks:
            col = [F(0) for _ in range(5)]
            for selected in subsets(range(k)):
                j = len(selected)
                z = F(k-2*j,k)
                twice_g = 2 if z > 0 else int(z == 0)
                for d in range(5):
                    col[d] += (-1)**j * twice_g * z**d / scale
            check(all(col[d] == 0 for d in range(5) if d not in degrees),
                  "complementary parity")
            columns.append(col)
        a = [[col[d] for col in columns] for d in degrees]
        check(a == expected, "balanced matrix")
        check(determinant([r[:len(a)] for r in a]) == minor != 0, "minor")
        check(len(null) == len(ranks) and min(null) > 0 and
              all(sum(x*y for x,y in zip(r,null)) == 0 for r in a), "null")
        print("308IN   ranks", ranks, "minor", minor, "positive null", null)


def neutral_factor():
    """Checkpoints 260, 267-270, lines 13151-13160, 13379-13387,
    13423-13461 and 13469-13478. Compare truncated-divisor-weights.tex
    sections 2 and 8, which use a single truncated divisor sum.

    Let a(d)=mu(d) f(log_Y d), A=a*1, C=A*A (Dirichlet convolution).
    Put U=(A*Lambda)(n)/log n, I=(C*Lambda)(n)/log n, S=2U-I, V=U-I.
    Here Lambda is von Mangoldt. The ten distinct prime factors of n are
    the eight old factors below, q0 and a prime M>Y. The old log_Y shares
    are within 1/10000 of w_i/16 and q0's within 1/10000 of .005 (269).
    The smooth nonincreasing f equals 1 through the lower endpoint and 0
    from the upper endpoint. Every subset lies strictly on a plateau.
    Thus q0 cancels from A, and C, on multiples of q0. Only removing q0
    contributes to each Lambda convolution. The large prime doubles C
    because it may be on either side of the convolution.

    On the high profile S=U=I=8 log(q0)/log n > 0, V=0. Neither adding
    a finite multiple of V nor multiplying S by e^2/(V^2+e^2), e>0,
    suppresses this composite. The low profile detects it. No universal
    two-profile claim or shifted-prime incidence estimate follows.
    """
    old = (1,1,1,1,4,6,6,9)
    # Center logs in units of 1/10000. M's lower bound suffices.
    centers = [625*w for w in old] + [50,10000]
    for lo,hi,ac,groups in [
        (7700,8000,(8,4),[8,0,-7,1,0,1,-7,0,8]),
        (5100,5500,(-6,0),[-6,-6,6,6,0,6,6,-6,-6]),
    ]:
        a = []
        for mask in range(1024):
            ix = [i for i in range(10) if mask >> i & 1]
            center = sum(centers[i] for i in ix)
            check(center+9 < lo or center-9 > hi, "plateau margin")
            a.append((-1)**len(ix) if center < lo else 0)
        A = a.copy()
        for i in range(10):
            for m in range(1024):
                if m >> i & 1:
                    A[m] += A[m ^ (1 << i)]
        def convolution(m):
            counts = [0]*11
            s = m
            while True:
                counts[bin(s).count("1")] += A[s]*A[m ^ s]
                if s == 0:
                    return counts
                s = (s-1) & m
        check(convolution(255)[:9] == groups, "C by subset size")
        check((A[255], sum(groups)) == ac, "old A and C")
        check(A[1023] == sum(convolution(1023)) == 0, "neutrality")
        logs = [1023 ^ (1 << i) for i in range(10)]
        check([A[m] for m in logs] == [0]*8+[ac[0],0], "U coefficients")
        check([sum(convolution(m)) for m in logs] == [0]*8+[2*ac[1],0],
              "I coefficients")
        print("268-269 A,C =", ac, "V in log(q0)/log(n) units =", ac[0]-2*ac[1])
    # Below the least factor a is supported only at 1 on divisors of n.
    check(1 - 2**10//2 == -511, "270, auxiliary V below the least prime")


def divisor_descent():
    """Section 308IG, line 35391. A pointwise obstruction to demanding
    a nonunit proper divisor d of a squarefree N with d+2 prime whenever
    N+2 is prime. This says nothing about imposing extra hypotheses.
    """
    def prime(n):
        return n >= 2 and all(n % i for i in range(2,isqrt(n)+1))
    factors = (13,37,401)
    n = prod(factors)
    check(n == 192881 and all(map(prime,factors)) and prime(n+2), "primes")
    values = [prod(s)+2 for s in subsets(factors) if 0 < len(s) < 3]
    check(values == [15,39,403,483,5215,14839], "proper divisors")
    check(all(1 < p < d and d % p == 0
              for d,p in zip(values,[3,3,13,3,5,11])), "composite")
    print("308IG   N+2 =", n+2, "prime, all six proper shifts composite")


def local_bits():
    """Checkpoint 38A, lines 4888-4904. Replay the two six-position blocks
    before sifting. The asymptotic argument is in no-gap-two-progression-tests.md.
    """
    sites = range(1,13)
    live = [1,2,3,4,7,8,9,10]
    p = {i:F(1,10+i) if i in live else F(0) for i in sites}
    q = {i:F(0) for i in range(1,15)}
    for i in reversed(sites):
        q[i] = p[i]/(1-q[i+2])
    total = F(0)
    one, two = Counter(), Counter()
    for bits in product((0,1),repeat=len(live)):
        b = dict(zip(live,bits))
        w = prod(q[i] if b[i] else 1-q[i] for i in live)
        total += w
        chosen = [i for i in sites if b.get(i,0) and not b.get(i+2,0)]
        for i in chosen:
            one[i] += w
        for i,j in combinations(chosen,2):
            check(j-i != 2, "gap two")
            two[i,j] += w
    check(total == 1 and all(one[i] == p[i] for i in sites), "marginals")
    check(all(two[i,j] == (0 if j-i == 2 else p[i]*p[j])
              for i,j in combinations(sites,2)), "joint probabilities")
    print("38A     256 assignments, 12 marginals, 66 pair probabilities")


if __name__ == "__main__":
    local_bits()
    short_tags()
    seven_tiles()
    reflected_signs()
    neutral_factor()
    divisor_descent()
    print("PASS    finite identities only")
