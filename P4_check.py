"""Exact coefficient and low-rank checks for P4.md. No prime-pair data."""
from fractions import Fraction as Q
from itertools import product
from math import comb, gcd


def log_bounds(x, terms=10):
    assert x >= 1
    t = (x-1)/(x+1)
    lo = sum(2*t**(2*j+1)/(2*j+1) for j in range(terms))
    return lo, lo + 2*t**(2*terms+1)/((2*terms+1)*(1-t*t))


def coefficients():
    theta, a = Q(571, 1000), Q(27, 100)
    assert 2*a < theta < Q(4, 7)
    lo = 2/theta * log_bounds(theta/a-1)[0]
    cost = (1-3*a)**2 / (3*a*a*(1-2*a))
    assert lo > Q(3803, 10000) and cost < Q(359, 1000)
    assert lo - cost > Q(2, 100)
    a = Q(1, 5)
    lo = 2/theta * log_bounds(theta/a-1, 5)[0]
    cost = 4*(1-4*a)**3 / (144*a**3*(1-3*a))
    assert lo > Q(2164, 1000) and cost == Q(5, 72)
    assert lo - cost > Q(2094, 1000)
    s, A = 1-3*a, a*a*(1-2*a)
    m3 = s*s/(12*A) * (1-27*(s*s/20+s**3/60))
    assert m3 < Q(420, 1000) and 2*log_bounds(Q(2))[1] < Q(1387, 1000)
    assert lo-cost-m3-2*log_bounds(Q(2))[1] > Q(28, 100)
    assert 2*Q(28, 100)**2 > Q(15, 100)
    base = Q(2164, 1000) - cost
    assert base-Q(23, 20)*Q(1807, 1000) > Q(16, 1000)
    assert base-Q(1807, 1000) > Q(287, 1000)
    l2 = log_bounds(Q(2))[0]
    hi = lambda x: log_bounds(x, 18)[1]
    assert 3*(hi(Q(8, 5))+hi(Q(3))*hi(Q(6, 5)))/(4*l2) < Q(727, 1000)
    assert (Q(287, 1000)*Q(7, 11))**2/Q(727, 1000) > Q(458, 10000)
    print('Checked rational margins in (6), (13), (17), (19), (24), (28) and (34)–(36)')


def mu(b):
    return 0 if max(b) > 1 else (-1)**sum(b)


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))


def below(a, b):
    return all(x <= y for x, y in zip(a, b))


def partitions(n, k):
    if n == 0:
        yield ()
    for x in range(1, min(n, k)+1):
        for tail in partitions(n-x, x):
            yield (x,) + tail


def test_signs():
    # Exponent vectors model divisors, including repeated prime factors.
    checked = [0]*5
    for rank in range(1, 5):
        for m in partitions(rank, rank):
            divs = list(product(*(range(x+1) for x in m)))
            pairs = [(d, sub(m, d)) for d in divs if d < sub(m, d)]
            if len(pairs)*2 != len(divs):
                continue  # a square has a divisor in the strip
            # Away from the strip exactly one of each pair is short.
            for pick in product((0, 1), repeat=len(pairs)):
                short = {p[i] for p, i in zip(pairs, pick)}
                if any(e not in short and below(e, d) for d in short for e in divs):
                    continue
                for small in product((0, 1), repeat=len(m)):
                    s = tuple(b*x for b, x in zip(small, m))
                    if sum(s) == rank:
                        continue  # four primes below the fifth root cannot suffice
                    if any(d not in short and below(d, s) and sum(d) <= 2 for d in divs):
                        continue
                    marks = [d for d in short if sum(d) and not any(
                        x and y for x, y in zip(d, small))]
                    J = sum(mu(sub(e, t)) for e in short for t in marks if below(t, e))
                    F = sum(mu(e) for e in short)
                    Fb = sum(mu(e) for e in short if below(e, s))
                    H = int(rank in (2, 3) and not sum(s))
                    assert J == Fb-F, (m, short, s)
                    C, V = F-(rank == 1), H-J
                    if rank <= 2:
                        assert C == V == 0
                    else:
                        assert C <= 0 and V <= 0
                    checked[rank] += 1
    assert all(checked[1:])
    print('Divisor patterns checked by rank', checked[1:])


def selberg_checks(limit=36):
    # Compute mu independently via the divisor recurrence.
    mob = [0, 1]
    for n in range(2, limit+1):
        mob.append(-sum(mob[d] for d in range(1, n) if n % d == 0))
    phi = [sum(gcd(m, n) == 1 for m in range(1, n+1)) for n in range(limit+1)]
    for D in range(1, limit+1):
        divs = range(1, D+1)
        B = sum(Q(mob[n]**2, phi[n]) for n in divs)
        y = {n: Q(mob[n], phi[n])/B for n in divs}
        lam = {d: d*sum(mob[m//d]*y[m] for m in range(d, D+1, d)) for d in divs}
        assert lam[1] == 1
        for k in divs:
            assert abs(lam[k]) <= Q(k, phi[k])
            assert sum(lam[d]/d for d in range(k, D+1, k)) == y[k]
        assert sum(lam[d]*lam[e]*gcd(d,e)/(d*e) for d in divs for e in divs) == 1/B
        # Principal density on the odd rows of (69), including the shift by 2.
        odds = [d for d in divs if d % 2 and mob[d]]
        a = sum(lam[d]*lam[e]*phi[gcd(d,e)]/(phi[d]*phi[e]) for d in odds for e in odds)
        b = Q(0)
        for k in odds:
            reciprocal = 1
            for p in odds:
                if p > 1 and k % p == 0 and phi[p] == p-1:
                    reciprocal *= p-2
            b += reciprocal*sum(lam[d]/phi[d] for d in odds if d % k == 0)**2
        assert a == b
    print('Checked exact Selberg coefficients through level', limit)


def product_sieve_checks(limit=41):
    """Check the product model, including the primes omitted by a row of (49)."""
    prime_list = [p for p in range(3, limit+1, 2)
                  if all(p % d for d in range(3, p, 2))]
    g = {1: Q(1)}
    h = {1: Q(1)}
    mu_d = {1: 1}
    for p in prime_list:
        for d in list(g):
            if d*p <= limit:
                g[d*p] = g[d]/(p-1)
                h[d*p] = h[d]/(p-2)
                mu_d[d*p] = -mu_d[d]
    checks = 0
    for Y in range(1, limit+1):
        ds = [d for d in g if d <= Y]
        G = sum(h[d] for d in ds)
        y = {d: mu_d[d]*h[d]/G for d in ds}
        nu = {d: sum(mu_d[m//d]*y[m] for m in ds if m % d == 0)/g[d] for d in ds}
        assert nu[1] == 1
        assert all(abs(nu[d]) <= h[d]/g[d] for d in ds)
        for k in ds:
            assert sum(nu[d]*g[d] for d in ds if d % k == 0) == y[k]
        weights = {}
        for d in ds:
            for e in ds:
                k = gcd(d, e)
                l = d*e//k
                weights[l] = weights.get(l, 0) + nu[d]*nu[e]*g[d]*g[e]/g[k]
        assert sum(weights.values()) == 1/G == sum(y[k]**2/h[k] for k in ds)
        for m in range(1, 256, 2):
            conditional = sum(v for l, v in weights.items() if gcd(l, m) == 1)
            probability = Q(1)
            for p in prime_list:
                if p <= Y and m % p == 0:
                    probability *= 1-g[p]
            assert 0 <= probability*conditional <= 1/G
            checks += 1
    print('Checked (50) and conditional upper bounds for', checks, 'level/row combinations')


def variable_level_check():
    # Lower bounds for each denominator separately on mesh cells of (53).
    # 1008000 is divisible by 7, 9, 8 and 1000.
    N, scale = 1008000, 10**15
    total = 0
    for i in range(N//7, 49*N//100):
        # K = 2*N*kappa at the right endpoint. T/U bounds theta below.
        K = min(28*N//100, 499*N//1000-i-1)
        if i < N//3:
            T, U = 3, 5
        elif i < 3*N//8:
            T, U = 2*N+3*i, 5*N
        elif i < 4*N//9:
            T, U = N-i-1, N
        else:
            T, U = 2*N+3*i, 6*N
        den = i*i*K*T
        total += (4*N*N*U*scale+den-1)//den
    return Q(total, scale)


def inverse_phase_check():
    count = 0
    for s, u, v in product(range(1, 10, 2), repeat=3):
        common = gcd(u, v)
        a, b = u//common, v//common
        modulus = s*common*a*b
        for h, j in product(range(-4, 5), repeat=2):
            k = h*b-j*a
            if not k:
                continue
            assert gcd(k, modulus) <= gcd(k, s)*common*gcd(h, a)*gcd(j, b)
            for r in range(1, 11):
                if gcd(r, modulus) != 1:
                    continue
                left = 2*h*b*pow(r,-1,s*u)-2*j*a*pow(r,-1,s*v)
                assert (left-2*k*pow(r,-1,modulus)) % modulus == 0
                count += 1
    print('Checked the combined phase and gcd in (59) at', count, 'inputs')


def row_replacement_check():
    ref, upper = Q(23789,10000), Q(1914,1000)
    t0 = (1-upper/ref)**2*ref/(52*Q(307,1000))
    t1 = ((ref-upper)/Q(307,1000))**2/Q(171412,1000)
    for x,y,error in [(t0,Q(56,10000),Q(5,10000)),(t1,Q(1325,100000),Q(5,10000))]:
        assert x-y-error**2 > 0 and (x-y-error**2)**2 > 4*y*error**2
    h = Q(0)
    for k in range(1,10):
        h += Q(1,k)
        assert h*h <= Q(9,8)*k
        assert h/max(Q(33,1000),Q(k-2,2*(5*k-1))) < 52
    assert 2*Q(1,128) < Q(33,1000)
    assert Q(1,3)+Q(2,100) < Q(499,1000)
    assert Q(4+6+4,1000) < Q(33,2000)
    assert Q(2,3)-Q(2,5) == Q(4,15)
    assert Q(2,3)-Q(1,3)-Q(1,5) == Q(2,15)
    assert Q(30,100)+Q(1,4) < 1
    for U,V in product(range(25), repeat=2):
        maximum = max(U-V,0)**2
        b = Q(max(0,U-V),U) if U else Q(0)
        value = lambda z: (2*z-z*z)*U*U-2*z*U*V
        assert 0 <= b <= 1 and value(b) == maximum
        assert all(value(Q(i,8)) <= maximum for i in range(9))
    print('Checked (69), margins (73)–(79) and 625 scalar sign tests')


def rank_correction_check():
    # General proof in (82) uses monotonicity on each incidence edge.
    # Check the exact multiplicities of the two layers and progression slack.
    checks = 0
    for j in range(33):
        k = 4*j+4
        assert Q(2**(k+1)-2, 2**(k+4)) < Q(1,8)
        if k >= 8:
            l = (k+1)//6
            assert 2*Q(l,k+1) <= Q(1,3)
            assert Q(l,k+1)+Q(1,3) <= Q(1,2)
        for rank in range(3, k, 2):
            for order in range(2*j+2, rank+1, 2):
                assert order*comb(rank,order) == (rank-order+1)*comb(rank,order-1)
                assert rank-order+1 <= order
                checks += 1
    print('Checked (80)–(82) incidence multiplicities and exponents:', checks)


def rough_bound():
    # Upper rectangles for B(t)=t*omega(t), from t=2 to t=7.
    n, unit = 10000, 10**9
    b = [unit]*(2*n+1)
    for i in range(2*n, 7*n):
        b.append(b[i]+(b[i-n+1]+i-n-1)//(i-n))
    ceiling = Q(39304, 10000)
    assert Q(b[-1], unit) < ceiling
    theta = Q(571, 1000)
    lower = 2/theta*log_bounds(7*theta-1, 16)[0]
    assert lower > Q(38445, 10000) > Q(131, 100)*(ceiling-1)
    assert lower-ceiling+1 > Q(914, 1000)
    c = Q(568, 1000)
    assert log_bounds(1/c, 16)[1] < c
    denom = 3*(c*log_bounds(Q(7,3),16)[1]+log_bounds(Q(4,3))[1])/(4*log_bounds(Q(2))[0])
    assert denom < Q(833, 1000)
    # The whole integer tail beyond the finite prime product is a lower bound.
    bound = 2000
    singular = Q(2*(bound-1), bound)
    for p in range(3, bound+1, 2):
        if all(p % d for d in range(3, p, 2)):
            singular *= 1-Q(1, (p-1)**2)
    assert singular > Q(1319, 1000)
    assert (Q(914, 1000)*Q(1319, 2000))**2/Q(833, 1000) > Q(436,1000)
    assert Q(38445, 10000)-(ceiling-1)-3*log_bounds(Q(51,49))[1] > Q(794,1000)
    assert (Q(794,1000)*Q(1319,2000))**2/Q(833,1000) > Q(3291,10000)
    # In (42), adding a prime to the modulus multiplies
    # the unrestricted local density by p/(p-1).
    for p in range(3, 1000, 2):
        assert Q(p-1,p-2)/(1+Q(1,p*(p-2))) == Q(p,p-1)
    print('Upper bound for 7*omega(7)', b[-1], '/', unit, 'and checked (37)–(39)')
    print('Checked the (41) margin and the local density identity in (42)')


def main_constant():
    # Exact interval arithmetic for the closed-form reference in (43).
    def log_interval(x):
        p = 0
        while x >= 2:
            x /= 2
            p += 1
        while x < 1:
            x *= 2
            p -= 1
        a, b = log_bounds(x, 25)
        l, h = log_bounds(Q(2), 25)
        return a+min(p*l, p*h), b+max(p*l, p*h)

    unit, N = 10**18, 50000
    lo = hi = 2*unit
    primes = bytearray([1])*(N+1)
    for p in range(2, N+1):
        if not primes[p]:
            continue
        for j in range(p*p, N+1, p):
            primes[j] = 0
        if p != 2:
            d = (p-1)**2
            lo = lo*(d-1)//d
            hi = (hi*(d-1)+d-1)//d
    smin, smax = Q(lo*(N-1), N*unit), Q(hi, unit)
    c, b, a = Q(499,1000), Q(49,100), Q(219,1000)
    j0 = (7-1/a)/Q(14,100) + 2*(1/a-1/b)/c
    u, v = log_interval(b*(c-a)/(a*(c-b)))
    l, h = log_interval(Q(2))
    low = smin**2*(3/h-4)*(j0+2*u/c**2)
    high = smax**2*(3/l-4)*(j0+2*v/c**2)
    assert Q(352216,10000) < low < high < Q(352231,10000)
    assert 4*high < Q(1408924,10000)
    cap = smax**2*(3/l-4)*variable_level_check()
    assert cap < Q(11928,100)
    print('Upper enclosures for (48) and (53):', float(4*high), float(cap))
    assert low+Q(3291,10000) > Q(3555,100)
    third = (49-1/a**2)/Q(28,100) + 2*(1/a-1/b)/c**2 + (1/a**2-1/b**2)/c
    assert 4*smax**2*(3/l-4)*(third+2*v/c**3) < Q(50915,100)
    print('Verified 35.2216 < C < 35.2231, the 35.55 threshold and upper bound 509.15')


def signed_row_check(n=32000, scale=10**15):
    # Monotone grids for u omega(u), and the upper integral for rho(u).
    lo, hi = [scale]*(2*n+1), [scale]*(2*n+1)
    for i in range(2*n, 18*n+1):
        lo.append(lo[i]+lo[i-n]//(i-n+1))
        hi.append(hi[i]+(hi[i+1-n]+i-n-1)//(i-n))
    rho, acc = [scale]*(n+1), scale*n
    for i in range(n+1, 10*n+1):
        rho.append((acc+i-1)//i)
        acc += rho[i]-rho[i-n]

    def box(x, y=None):
        if y is None:
            y = x
        i, j = int(x*n), int(y*n)+1
        lower = min((lo[p]*n)//(p+1) for p in range(i, j))
        upper = max((hi[p+1]*n+p-1)//p for p in range(i, j))
        return Q(lower,scale), Q(upper,scale)

    def tests(theta, a, b, s):
        w = lambda t:(theta-t)/s
        assert 0 < w(b) < w(a) < a < b < Q(1,3) and b*2 < theta
        c, C = log_bounds(Q(2), 25)
        B, BW = box(1/a)
        om0, _ = box(theta/a)
        _, om1 = box(s)
        _, om2 = box((1-b)/b, (1-a)/b)
        mbl, mbh = box((1-a)/w(a), (1-b)/w(b))
        r0, r1 = Q(rho[int((theta/a-1)*n)],scale), Q(rho[int((s-1)*n)],scale)
        I, Iu = log_bounds(b*(theta-a)/(a*(theta-b)),40)
        I, Iu = I/theta, Iu/theta
        _, zh = box(1/b)
        Jhi = om2*log_bounds(b/a,40)[1]/b
        total = -B/a - 1 - c + 2*zh/b + Jhi + s*Iu*mbh/2
        lower = (1+c)+(om0-BW)/a + s*(I*mbl-Iu*om1)/2 - (1+C)/(1-C)*(r0/theta+r1*Iu/2)
        energy = (2*a*lower**2)/total
        print('theta,a,b,s', *(float(x) for x in (theta,a,b,s)), 'total, signal, ratio, energy', *(float(x) for x in (total,lower,lower/total,energy)))
        if b == Q(1,4):
            assert box((1-b)/a,(1-a)/a)[0] >= Q(5614,10000)
            assert om2 <= Q(565,1000) and mbh <= Q(5615,10000)
            assert box(Q(2,3)/b,(1-b)/b)[1] <= Q(568,1000)
            assert 9*a > 1-a and 1-3*b >= b
            m = Q(8,81)
            assert all(Q(j,(1+j)**2) >= m for j in range(1,9))
            ell = log_bounds(b/a,40)[0]
            pen = (m*(Q(5614,10000)/a-Q(565,1000)/b)
                   +(Q(1,4)-m)*ell/(2*b)+(Q(2,9)-m)*ell**2/(4*b))
            E = 1/a-1/b
            early = Q(5615,10000)*s*(Iu+E)/(4*theta)-E*pen
            late = (1/b-3)*(Q(568,1000)/(4*b)
                   + Q(3,4)*(1+log_bounds(2-3*b,16)[1])/(1-b))
            pos = late + E*Q(565,1000)/(4*b)
            assert box((1-b)/b, (1-a)/b)[0] >= Q(56,100)
            neg = early - E*Q(56,100)/(4*b)
            assert pos < Q(4862,1000) and neg < Q(163,100)
            assert Q(15538,10000)**2 > Q(3735,10000)*(early+late)
            print('Early, late, positive, negative, energy lower', *(float(u) for u in
                (early,late,pos,neg,Q(15538,10000)**2/(early+late))))
            assert early+late < Q(6463,1000)
            assert Q(15538,10000)**2 > Q(3735,10000)*Q(6463,1000)
        return lower, total
    p, m = tests(Q(571,1000),Q(106,1000),Q(1,4),Q(22,5))
    assert p > Q(15538,10000) and m < Q(20969,10000)
    assert p > Q(15539,10000) and m < Q(20968,10000)
    assert Q(15538,10000)**2*Q(212,1000)/Q(20969,10000) > Q(244,1000)
    assert p > Q(74,100)*m
    assert Q(15538,10000)-Q(74,100)*Q(20969,10000) > Q(2,1000)
    p, m = tests(Q(1,2),Q(93,1000),Q(22,100),Q(22,5))
    assert p > Q(15328,10000) and m < Q(26231,10000)
    assert p > Q(584,1000)*m and p*p*Q(186,1000)/m > Q(166,1000)

    assert box(Q(2),Q(5))[1]<Q(568,1000)
    # The two signs on common short intervals.
    def common():
        a, b, theta, k = Q(114,1000), Q(285,1000), Q(571,1000), Q(22,5)
        c, C = log_bounds(Q(2),25)
        inc = (1+C)/(1-C)
        assert b*2 < theta and (theta-a)/k < a
        for x0,x1,theta0 in ((a,b,theta),(b,Q(1,3),Q(1,2))):
            x,y = box((1-x0)*k/(theta0-x0), (1-x1)*k/(theta0-x1))
            assert x > Q(5614,10000) and y < Q(5615,10000)
        x,y = box(Q(2,3)/a, (1-a)/a)
        assert y < Q(5615,10000)
        r0 = Q(rho[int((theta/a-1)*n)],scale)
        r1 = Q(rho[int((k-1)*n)],scale)
        wx, wy = box(k)
        high = (wy+inc*r1/k)/Q(5614,10000)
        low = (wx-inc*r1/k)/Q(5615,10000)
        assert high < Q(1046,1000) and low > Q(954,1000)
        Cl, Cu = box(1/a)
        Cl, Cu = Cl/a-1-C, Cu/a-1-c
        raw = box(theta/a)[0]/a - inc*r0/theta
        signal = raw-high*Cu
        # Maximum of (1+log(2-3t))/(1-t) on [a,1/3].
        assert log_bounds(2-3*a,20)[1] < 1/(2-3*a)
        g = (1+log_bounds(2-3*a,20)[1])/(1-a)
        H = g*log_bounds(1/(3*a),50)[1]
        Gmin = Q(5614,10000)*k/(theta-a)
        Gmax = Q(5615,10000)*k*6
        V = Q(5615,10000)*k*(log_bounds(b*(theta-a)/(a*(theta-b)),40)[1]/theta
                     +2*log_bounds((1-2*b)/b,40)[1])
        va = Q(5615,10000)/a
        umax = (g+va)/(2*Gmin)
        vmin = Q(3,2)/Gmax
        tv = -Cl/3+2*V/9+H/3+g*H/(8*Gmin)
        Hlow = 3*(1-umax)/(Q(3,2)+va)
        spread = (Cu+H)/2-Cl**2/V
        assert raw>Q(48785,10000) and Cu<Q(32321,10000)
        assert signal>Q(14985,10000) and V<Q(8025,1000) and H<Q(1824,1000)
        assert tv<Q(1386,1000) and signal**2/spread>Q(183,100)
        assert Q(14985,10000)>Q(1386,1000)*Q(108,100)
        assert umax<Q(613,1000) and vmin>Q(101,1000) and Hlow>Q(18,100)
        assert Q(954,1000)+Q(108,100)*Q(18,100)>Q(114,100)
        assert Q(1046,1000)-Q(108,100)*Q(101,1000)<Q(94,100)
        z, end = Q(1,10), Q(999,2000)
        epslo, epshi = log_bounds((1-end)/end, 12)
        qmax = (wy+r1/k)/Q(5614,10000)
        eps_sieve = 4*Q(rho[4*n],scale)
        diff = (1-C)*Q(108,100)-eps_sieve-2*epshi*Q(101,100)/Q(18,100)
        mass = box(1/z)[1]/z-1+C-2*epslo
        assert qmax < Q(101,100)
        print('Least prime contrast, total, fraction',float(diff),float(mass),float(diff/mass))
        assert diff>Q(289,1000) and mass<Q(5305,1000)
        assert Q(289,1000)>Q(54,1000)*Q(5305,1000)
        assert 1-2*end>0 and Q(2,3)-end>Q(1,6)
        # Conditional survival after presieving the quotient below X^((1/2-u)/7).
        I = 2*log_bounds((1-2*z)/z,80)[1] + 4*(9*log_bounds(Q(2),25)[1])
        eps7 = Q(rho[6*n],scale)
        norm = 7*box(Q(7))[1]*I
        # Bound the second logarithm by log(512).
        assert end/(1-2*end) < 2**9
        assert I<Q(29113,1000) and norm<Q(11442,100)
        assert eps7<Q(20,10**6) and 2*eps7*I<Q(12,10000)
        assert diff-2*eps7*I>Q(2878,10000)
        assert Q(2878,10000)>Q(25,10000)*Q(11442,100)
        assert Q(2878,10000)>Q(19,10**5)*Q(11442,100)+Q(5,100)*Q(5305,1000)
        assert eps7/(7*box(Q(7))[0]) < Q(6,10**6)
        assert Q(1,2)-end==Q(1,2000)
        assert Q(1,2)-z<7*z
        assert Q(1,3)/(Q(1,2)-Q(1,3)) == 2
        ws, ws_hi = box(Q(7))
        assert (1-z)*7/(Q(1,2)-z) > 7
        # omega beyond 8 lies between its extremal values on [7,8].
        reverse_lo, reverse_hi = box(Q(7), Q(8))
        margin=Q(6,10**6)
        fx1=(ws/reverse_hi)*(1-margin)/(1+margin)
        fx2=(ws_hi/reverse_lo)*(1+margin)/(1-margin)
        assert Q(99994,100000)<fx1<=fx2<Q(100006,100000)
        assert Q(2878,10000)**2 > Q(156,10000)*Q(5305,1000)*Q(100006,100000)**2
        assert Q(5,100)/Q(100006,100000)>Q(498,10000)
        print('Reverse screening',float(fx1),float(fx2))
        Ka = box(theta/a)
        La, Ua = Ka[0]/a-r0/theta, Ka[1]/a+r0/theta
        shift_upper = (1-c)*Ka[1]/a + (1+C)*r0/theta
        marginal = eps_sieve + 2*eps7*I
        C_low = (1-C)*signal - marginal*tv + 2*epshi*(La-2/theta-Q(101,100)*Cu)
        C_high = shift_upper-(1-C)*low*Cl + marginal*tv + 2*epshi*(Ua-Q(99,100)*Cl)
        assert (wx-r1/k)/Q(5615,10000) > Q(99,100)
        assert La-2/theta-Q(101,100)*Cu < 0 < Ua-Q(99,100)*Cl
        assert C_low > Q(42369,100000) and C_high < Q(61471,100000)
        assert C_high+2*C/theta < Q(3043,1000)
        print('Global lower and upper, total upper',float(C_low),float(C_high),float(C_high+2*C/theta))
        print('I, mass after presieving, error, remaining contrast',
              float(I),float(norm),float(2*eps7*I),float(diff-2*eps7*I))
        print('Mean bounds, raw, C, covariance, V, H, TV, contrast, max u, min v, ratio, variance',
               *(float(x) for x in (low,high,raw,Cu,signal,V,H,tv,signal/tv,umax,vmin,Hlow,signal**2/spread)))
    common()

    def prime_steps():
        level,z,f=Q(571,1000),Q(144,1000),Q(495,1000)
        eps=Q(1,1400)
        assert (Q(1,2)-f)/7==eps and (Q(1,2)-z)/7<z
        assert z*7>1 and Q(1,3)<f<Q(1,2) and 2*f<Q(991,1000)
        assert level<Q(4,7) and 1<level/f<3
        assert z>Q(1675,10000)*(1-z)
        assert Q(8325,10000)<Q(833,1000) and Q(833,1000)*Q(12,5)<2
        # Separate the two uses of the sieve. The error at z does not
        # multiply the full marked count.
        e0,e1=log_bounds((1-f)/f,20)
        zl,zh=box(1/z)
        zl,zh=zl/z,zh/z
        wl,wh=box(level/z)
        err=max(wh/z-zl,zh-wl/z)+Q(rho[int(n*(level/z-1))],scale)/level
        x=f*(Q(1,2)-z)/(z*(Q(1,2)-f))
        assert 2**7<x<2**8
        I0,I1=[2*(7*b+t) for b,t in zip(log_bounds(Q(2),24),log_bounds(x/2**7,24))]
        ml,mh=box(Q(7))
        e=Q(rho[6*n],scale)
        Al,Au=(7*ml-e)*I0,(7*mh+e)*I1
        Sm=2*e*I1*(Au+2*(1+e1))
        big=err*(zh+2*(1+e1))+Sm
        margin=(1+e0)**2-4*e1/level-big
        upper=(1+e1)**2+big
        gmlo,gmhi=Al-zh+1+e0,Au-zl+1+e1
        print('Single-prime comparison: error z, marked error, total, gain, upper loss, label mean and mass',
             *(float(y) for y in (err,Sm,big,margin,upper,gmlo,gmhi,gmlo**2,gmhi**2)))
        assert margin>Q(33488,100000) and upper<Q(160581,100000)
        assert err<Q(9191,100000) and Sm<Q(1958,100000) and big<Q(56541,100000)
        assert gmlo>Q(40354,1000) and gmhi<Q(40357,1000)
        assert gmhi**2/1999999<Q(82,100000)
        errY=err*(zh+2*(1+e1))
        gain=(1+e0)**2-4*e1/level-errY
        maxloss=(1+e1)**2+errY
        m0,m1=zl-1-e1,zh-1-e0
        assert Q(82884,10000)<m0**2 and m1**2<Q(82892,10000)
        assert gain>Q(35446,100000) and maxloss<Q(15863,10000)
        assert 1-Q(15863,82884)>Q(8086,10000)
        assert 1-Q(3544,82892)<Q(95725,100000)<Q(9573,10000)
        assert gain/m1**2>Q(427,10000) and gain-Q(4,1000)>Q(35,100)
        print('Least only: margin, lower loss, masses, relative loss',
              *(float(y) for y in (gain,maxloss,m0,m1,m0**2,m1**2,gain/m1**2)))
    prime_steps()
    joint_check(box,rho,n,scale)


def joint_check(box,rho,n,scale):
    z,f,d=Q(1,10),Q(499,1000),Q(571,1000)
    def up(x): return Q(-(-x*10**12//1),10**12)
    def dn(x): return Q(x*10**12//1,10**12)
    a2,b2=log_bounds(Q(2),18)
    def lg(x):
        k=0
        while x>2:
            x/=2
            k+=1
        lo,hi=log_bounds(x,16)
        return dn(lo+k*a2), up(hi+k*b2)
    def lost(w,N=2000):
        # If x >= y and x+2y >= w, the lower exponent exceeds (w-f)/2.
        assert (w-f)/2>=Q(1,5)
        # Here the ordinary density for a least prime is
        # omega((1-x)/x)/x^2, decreasing throughout this range.
        def density(x):
            u=(1-x)/x
            if u<=2: return up(1/(x*(1-x)))
            return up(max(Q(568,1000)/x**2 if u>3 else 0,
                          (1+lg(u-1)[1])/(x*(1-x))))
        x0=(w-f)/2
        stepx=(f-x0)/N
        vals=[density(x0+i*stepx)*stepx for i in range(N)]
        running=[Q(0)]
        for r in vals: running.append(running[-1]+r)
        cost=0
        for i,v in enumerate(vals):
            l=int((w-(x0+(i+1)*stepx)-2*x0)/(2*stepx))
            if l<=i: cost+=2*v*(running[i+1]-running[l])
        return cost
    yl,yh=box(1/z)
    Y0,Y1=yl/z,yh/z
    om0,om1=box(d/z)
    err=max(om1/z-Y0,Y1-om0/z)+Q(rho[int((d/z-1)*n)],scale)/d
    l,h=lg((1-f)/f)
    delta=(1+l)**2-4*h/d-err*(Y1+2*(1+h))
    vol=Y1-1-l
    w=Q(995,1000)
    loss=lost(w)
    deficit=delta-loss
    assert box(Q(3),Q(4))[1]<Q(568,1000)
    assert d<Q(4,7) and Q(1,3)<f<Q(1,2)
    assert Q(1,2)-f==Q(1,1000) and f<w
    assert Q(1,5)<(w-f)/2 and w/3<Q(1,3)
    assert Y1<Q(5616,1000) and vol<Q(4611,1000)
    assert err<Q(156,100000) and delta>Q(96817,100000)
    assert loss<Q(82732,100000) and deficit>Q(14085,100000)
    one=Q(14085,100000)**2/(4*Q(4611,1000))
    assert one>Q(10755,10**7)
    I=2*lg(f*(Q(1,2)-z)/(z*(Q(1,2)-f)))[1]
    level_error=4*Q(rho[9*n],scale)*I*Y1**2
    assert I<Q(1521,100) and level_error<Q(21,10**7)
    assert one-level_error>Q(1073,10**6)
    rho9=Q(rho[9*n],scale)
    lo,hi=box(Q(10))
    assert 2*rho9/(10*lo-rho9)<Q(1,10**9)
    assert (10*hi+rho9)*I*Y1**2<2700
    assert 2700*(Q(2,10**9)+Q(1,10**18))<Q(6,10**6)
    print('Cropped first moment and opposite pair test',
          *(float(x) for x in (vol,delta,loss,deficit,one,level_error,one-level_error)))


def clipped_sieve_check(n=640):
    # Both multiplier cutoffs and first divisor cap in (121).
    b, c = Q(28,100), Q(36,100)
    cap, level = Q(499,1000), Q(4999,10000)
    w, theta = Q(439,1000), Q(571,1000)
    l, t = w-b, 1-2*b
    assert 4*b > 1 and b+2*c == 1 and t < cap < level < Q(1,2)
    assert 4*l > level and 1-w>2*b and b+cap<1
    assert 1-2*b >= c and theta < Q(4,7)
    assert 1-2*b == Q(44,100) and 1-w-2*b==Q(1,1000)
    # Round the analytic enclosure endpoints to a common rational denominator.
    def up(x): return Q(-(-x*10**12//1),10**12)
    def dn(x): return Q(x*10**12//1,10**12)
    def lu(x):
        k=0
        while x>2:
            x/=2
            k+=1
        return up(k*log2[1]+log_bounds(x,14)[1])
    def ld(x):
        k=0
        while x>2:
            x/=2
            k+=1
        return dn(k*log2[0]+log_bounds(x,14)[0])
    log2=log_bounds(Q(2),16)
    def integral(y,mark):
        h=(y-b)/n
        def fun(x): return up((mark+lu((1-x-b)/b))/(x*(1-x)))
        return up(h*sum(fun(b+i*h) for i in range(n)))
    K=integral(t,0)/3
    T=integral(c,1)
    ehi,elo=lu((1-cap)/cap),ld((1-cap)/cap)
    A=1+elo-2*K
    gain=A**2-T**2-4*ehi/theta
    assert A>0
    # Integrate max(1/(r-x),k)/x from a to d.
    def row(a,d,r,k,log):
        v=max(a,min(d,r-1/k))
        return k*log(v/a)+log(d*(r-v)/(v*(r-d)))/r
    h=(b-l)/n
    G,Y=[],[]
    for i in range(n):
        x=l+i*h
        y=x+h
        G.append(up(h*row(x,min(cap,1-2*x),1-y,Q(568,1000)/x,lu)/x))
        Y.append(dn(h*row(b,c,1-x,Q(1,2)/y,ld)/y))
    Gcut=Tcut=sg=st=0
    for i in range(n):
        sg+=G[n-1-i]
        Gcut+=sg*G[i]
        Tcut+=st*Y[i]
        st+=Y[n-1-i]
    loss=Gcut-Tcut
    # Tail of the unrestricted even lists (P1 (62)-(65)).
    assert lu(cap/(level-cap))<7
    qmax=1+ehi+2*lu(cap/(level-cap))/level
    tail=Q(6,5)*(Q(3)/cap)*Q(70,9)*Q(4,7)**30
    cost=2*qmax*tail
    assert A>Q(8864,10000) and T<Q(5011,10000)
    assert K<Q(588,10000) and gain>Q(5066,10000)
    assert Gcut<Q(5104,10000) and Tcut>Q(473,10000)
    assert level/62<Q(1,40)
    assert qmax<Q(26281,1000) and cost<Q(16,100000)
    assert gain-cost-loss>Q(435,10000)
    # Lower bound including the actual cost of the discarded pairs.
    def lower_integral(y,mark):
        h=(y-b)/n
        def fun(x): return dn((mark+ld((1-x-b)/b))/(x*(1-x)))
        return dn(h*sum(fun(b+i*h) for i in range(1,n+1)))
    Klo=lower_integral(t,0)/3
    Tlo=lower_integral(c,1)
    Ahi=1+ehi-2*Klo
    U=lu(c*(1-b)/(b*(1-c)))
    second=0
    gl,yu=[],[]
    for i in range(n):
        x=l+i*h
        y=x+h
        # Two distinct selected primes alongside the least one.
        a0=max(x,1-y-cap)
        a1=min(cap,1-2*x)
        trip=lu(a1*(1-y-a0)/(a0*(1-y-a1)))/(x*(1-y))
        more=2*lu(max(Q(1),(1-2*x)/(2*x)))**2/x**2
        w0=w-y
        sg=2*lu(b*(theta-w0)/(w0*(theta-b)))/theta
        second+=up((G[i]+h*(trip+more))*sg)
        gl.append(dn(h*row(y,min(cap,1-2*y),1-x,Q(1,2)/y,ld)/y))
        yu.append(up(h*row(b,c,1-y,Q(568,1000)/x,lu)/x))
    good=gs=ys=0
    for i in range(n):
        ys+=yu[n-1-i]
        good+=gl[i]*gs-yu[i]*ys
        gs+=gl[n-1-i]
    rawcost=2*(U+5*K)/theta+Ahi**2-Tlo**2
    capbig=2/level*(1+lu(cap/(level-cap)))
    totalcost=rawcost+second+2*tail*capbig-good
    Bmin=(A+2/level*ld(cap/(level-cap))-tail)**2 - (2/level*lu(c*(level-b)/(b*(level-c)))-Tlo)**2-loss
    Bmax=(Ahi+2/level*lu(cap/(level-cap)))**2 - (2/level*ld(c*(level-b)/(b*(level-c)))-T-tail)**2-good
    assert rawcost<Q(2858,1000) and second<Q(330555,100000)
    assert good>Q(40589,100000) and 2*tail*capbig<Q(17,100000)
    assert Bmin>Q(67870,100)>0 and Bmax<Q(67879,100)
    assert totalcost<Q(5758,1000) and 1-totalcost/Bmin>Q(9915,10000)
    assert 2/level*ld(c*(level-b)/(b*(level-c)))-T-tail>0
    assert Q(1)<(theta-b)/b and (theta-l)/l<Q(3)
    assert (1-2*l)/l < 5
    assert gain-cost-loss>Q(4355,100000)
    print('Uncut loss, truncated second moment, independent removed, tail, full loss, lower ratio and B bounds',
          *(float(v) for v in (rawcost,second,good,2*tail*capbig,totalcost,1-totalcost/Bmin,Bmin,Bmax)))
    print('A lower, T upper, K upper, gain, Gcut, Tcut, loss, max, tail cost, margin',
          *(float(v) for v in (A,T,K,gain,Gcut,Tcut,loss,qmax,cost,gain-cost-loss)))


def oriented_list_checks():
    # All subsets of a list of distinct labels. Treat the last as least, as
    # in P1's check, but retain the two different first-label restrictions.
    labels = (5071,4991,4987,4371,3611,3600,3281,2800,2753,2053,
              1587,847,411,170,53,13)
    m=len(labels)
    full,marked,fail,sub = ([0]*(1<<m) for _ in range(4))
    for mask in range(1<<m):
        row=[x for i,x in enumerate(labels) if mask>>i&1]
        if row and (row[0]>=4990 or (len(row)>1 and row[1]>=2800)):
            continue
        tag=int(bool(row) and 2800<=row[0]<3600)
        stop=next((j for j in range(2,len(row)+1,2)
                   if sum(row[:j-1])+3*row[j-1]>4999), None)
        if stop is None:
            full[mask]=(-1)**len(row)
            marked[mask]=full[mask]*tag
        elif stop==len(row):
            fail[mask],sub[mask]=1,tag
    for i in range(m):
        for mask in range(1<<m):
            if mask>>i&1:
                low=mask^(1<<i)
                full[mask]+=full[low]
                marked[mask]+=marked[low]
                if mask>>(i+1):
                    fail[mask]+=fail[low]
                    sub[mask]+=sub[low]
    for mask in range(1<<m):
        row=[x for i,x in enumerate(labels) if mask>>i&1]
        rough=int(all(x>=2800 for x in row))
        assert full[mask]+fail[mask]==rough*(1-sum(x<4990 for x in row))
        assert marked[mask]+sub[mask]==-rough*sum(2800<=x<3600 for x in row)
        assert 0<=sub[mask]<=fail[mask]
    # Columns are A, T, J0, 1_prime, 1_E, 1_rough.
    rows=[(1,0,0,1,0,1),(1,0,0,0,1,1),(0,0,0,0,0,1),
          (0,1,Q(1,2),0,0,1),(-2,2,Q(5,2),0,0,1),
          (-2,3,Q(5,2),0,0,1),(0,0,0,0,0,0)]
    for (a,t,j,p,e,r),(b,u,k,q,f,s) in product(rows,repeat=2):
        diff=a*b-t*u-p*q
        assert -j*s-r*k <= diff <= e*(q+f)+f*(p+e)
    # Exact kernel identity in (139), including endpoints of each block.
    for r in [3,5,7,11,17,29,41]:
        for H in [1,2,3,9,19]:
            hits=sorted(r*i-j for i in range(1,H+1) for j in range(r))
            assert hits==list(range(1,r*H+1))
    assert Q(55,100)+Q(439,1000)<1
    assert (1-Q(28,100))/2-Q(28,100)>=Q(8,100)
    print('Checked both list expansions on',1<<m,'subsets,',len(rows)**2,
          'ordered terminal cases and 35 translation kernels')


def translated_count_checks():
    # Check the orientation, step size and marking exclusion in (136).
    indices=0
    for q,r in [(7,3),(11,5),(17,7),(23,11)]:
        for e in [-2,2]:
            offset=next(m for m in range(1,2*r,2) if (q*m+e)%r==0)
            start=(q*offset+e)//r
            assert start%2
            def values(m):
                return (m % 5,(m+1) % 3) if m%2 and 3<m<500 else (0,0)
            def compatible(m,j):
                a,b=values(m)
                c,d=values(j)
                return (a+b)*(c+d)-b*d
            for k in range(-12,13):
                actual=sum(compatible((r*j-e)//q+2*r*k,j)
                           for j in range(1,500,2) if (r*j-e)%q==0)
                rows=sum(compatible(offset+2*r*(n+k),start+2*q*n)
                         for n in range(-100,101))
                direct=sum(compatible((r*j-e+2*q*r*k)//q,j)
                           for j in range(1,500,2) if (r*j-e+2*q*r*k)%q==0)
                assert actual==rows==direct
                indices+=1
    # The sparse-step kernel also allows rough composite steps.
    for K in (2,3,7,11):
        for l in (13,17*19,23*23):
            assert all(l%j for j in range(2,K+1))
            assert sorted(l*i-j for i in range(1,K+1) for j in range(l))==list(range(1,l*K+1))
    assert Q(54,100)+Q(439,1000)<1 and 12//2>5
    print('Checked translated counts on',indices,'oriented inputs and 12 sparse-step kernels')


def prefix_and_local_checks():
    d,f,b=Q(4999,10000),Q(499,1000),Q(28,100)
    assert d/4>Q(14,100)*(1-d/4)
    assert 2*d+Q(1,10000)<1
    assert Q(861,1000)*Q(30,13)<2
    assert Q(53,100)*(2*Q(99,100)-1)>Q(1,2)
    assert Q(861,1000)*Q(228,100)<2
    assert (40-12*Q(30,13))**2<160
    assert 1+Q(1,100)-Q(11,10)*Q(99,100)+Q(4,100)*Q(1,100)<0
    assert 6-16//2<0 and Q(88,100)-Q(20,100)>Q(1,2)
    # Compare the appended-prime description to independent full-list tests.
    from itertools import combinations
    labels=[4989,4421,3611,3599,2900,2800,2737,2311,
            1709,1349,951,826,413,142,47,21,3]
    prefixes=eligible=0
    for j in range(1,10,2):
        for a in combinations(labels,j):
            if a[0]>=4990 or j>1 and a[1]>=2800:
                continue
            if any(sum(a[:i-1])+3*a[i-1]>4999 for i in range(2,j+1,2)):
                continue
            u=sum(a)
            for p in labels:
                direct=p<a[-1] and (j>1 or p<2800) and u+3*p>4999
                byprefix=4*u>4999 and u<4999 and (4999-u)<3*p and p<min(2800,a[-1])
                assert direct==byprefix
                prefixes+=1
                eligible+=direct
    assert eligible>0
    # Nonleast mark, including repetitions. Compare to S-Y+Z using the
    # integer inequality 7*x(minimum)+x(mark)>=5000.
    from itertools import combinations_with_replacement
    options=[7,8,50,200,510,900,1439,1440,1980,2440,2711,
             3198,3988,4801,4949,4950,5001,6101,8888,10000]
    checked=0
    for j in range(1,7):
        for parts in combinations_with_replacement(options,j):
            if not 10000<=sum(parts)<=10100:
                continue
            m=parts[0]
            marks={p for p in parts if 1440<=p<4950}
            S=sum(p+7*m>=5000 for p in marks)
            G=sum(p+7*m>=5000 and p>m for p in marks)
            assert G==S-(m>=1440)+(m>=4950)
            checked+=1
    assert checked>100
    # Exact finite local sums in (173)-(174).
    from math import prod
    ps=(2,3,5,7)
    def ram(q,x): return prod(p-1 if x%p==0 else -1 for p in ps if not q%p)
    pairs=0
    for modulus in [1,2,3,5,6,7,10,14,15,21,30,35,42]:
        units=[x for x in range(modulus) if gcd(x,modulus)==1]
        phi=len(units)
        for e in (-2,2):
            for h in range(-9,10):
                lhs=sum(ram(modulus,e-2*h*u*v) for u in units for v in units)
                assert lhs==phi*ram(modulus,e)*ram(modulus,2*h)
                for y in units:
                    assert sum(ram(modulus,x-e+2*h*y) for x in units)==ram(modulus,1)*ram(modulus,e-2*h*y)
                pairs+=1
    for W in (2,6,10,14,30,210):
        phi=sum(gcd(i,W)==1 for i in range(W))
        compatible=sum(gcd(i*(i-2),W)==1 for i in range(W))
        assert Q(W*compatible,phi**2)==2*prod(1-Q(1,(p-1)**2) for p in ps[1:] if W%p==0)
    print('Prefix tests, eligible completions, repeated-mark tests, local averages',
          prefixes,eligible,checked,pairs)


def close_prime_blocks_check():
    # Check the powers in the new level bound and in the block normalization.
    w=Q(995,1000)
    assert (1-w)/2-Q(1,1000)>Q(1,1000)
    assert Q(1)-2*w/3>Q(1,3)
    assert 5+Q(3,10)<12/2 and 13<24
    assert Q(104,10**5)-Q(6,10**6)>Q(103,10**5)
    # The row bound increases by at most a constant endpoint factor in the blocks.
    tested=0
    for t0 in range(100,500):
        t=Q(t0,1000)
        for j in range(7):
            dx=Q(j,100000)
            x=t+dx
            if x>Q(499,1000): continue
            assert min(t,(w-t)/2)<=min(x,(w-x)/2+Q(6,100000))
            assert (Q(1,2)-x)/10<=(Q(1,2)-t)/10
            tested+=1
    # All possible block occupancies up to four blocks of five positions each.
    # Check the ordered-pair diagonal and its subtraction after Cauchy.
    cases=0
    for K in range(1,6):
        for n in range(1,5):
            for h in product(range(K+1),repeat=n):
                assert sum(r*(r-1) for r in h)==sum(r*r for r in h)-sum(h)
                assert n*sum(r*(r-1) for r in h)>=sum(h)**2-n*sum(h)
                cases+=1
    # Check the two progression equations, separation and determinant in (185).
    from math import prod
    pairs=0
    for p,p1 in [(101,107),(107,113),(131,137)]:
        for q,q1 in product((11,13,17,19),repeat=2):
            if q==q1: continue
            for e in (-2,2):
                m0=(-e*pow(p,-1,q))%q
                m0+=((-e*pow(p1,-1,q1)-m0)*pow(q,-1,q1)%q1)*q
                for shift in (1,7,17):
                    m=m0+shift*q*q1
                    assert (p*m+e)%q==(p1*m+e)%q1==0
                    n,n1=(p*m+e)//q,(p1*m+e)//q1
                    assert p1*q*n-p*q1*n1==e*(p1-p)
                    assert (e*(p1-p))%gcd(q*n,q1*n1)==0
                    pairs+=1
    # Nonleast mark identity, with repeated labels allowed.
    from itertools import combinations_with_replacement as lists
    marked=0
    for seq_len in range(2,7):
        for factors in lists((3,7,11,13,17,19,29,31,37),seq_len):
            for end in (13,20,31):
                aa=7
                S=int(min(factors)>=5)*sum(aa<=p<end for p in set(factors))
                V=int(min(factors)>=5)*sum(aa<=p<end and p>min(factors) for p in set(factors))
                assert S-V==int(aa<=min(factors)<end)
                marked+=1
    # Verify expansion by reduced denominator using exact Ramanujan sums.
    # Every coefficient and both signs enter before regrouping.
    def ram(s,k):
        return prod(p-1 if k%p==0 else -1 for p in (3,5,7,11,13) if s%p==0)
    moduli={3:1,5:-1,7:2,15:-3,21:1,35:2,105:-1,11*13:2,3*11*13:-1}
    kernel={}
    for d,c in moduli.items():
        for s in range(1,d+1):
            if d%s==0: kernel[s]=kernel.get(s,Q(0))+Q(c,d)
    nr=0
    for p in (17,19,23):
        for e in (-2,2):
            for m in range(1,124):
                lhs=sum(c for d,c in moduli.items() if (p*m+e)%d==0)
                rhs=sum(coef*ram(s,m+e*pow(p,-1,s)) for s,coef in kernel.items())
                assert lhs==rhs
                nr+=1
    print('Close prime cutoffs, block moments, determinants, mark identities, reduced kernels',
          tested,cases,pairs,marked,nr)


def block_squares_check():
    from itertools import combinations_with_replacement, combinations
    from math import lcm,prod
    a,b,w=Q(1,10),Q(499,1000),Q(995,1000)
    for x in [a,b,w/3]:
        lam=(1-x)/2-Q(1,1000)
        cap=min(x,(w-x)/2)
        assert lam>=Q(2495,10000)
        assert lam-cap>=Q(15,10000)
        assert 2*lam+Q(5,10000)==1-x-Q(15,10000)
        assert 1-(lam+a)/2<=Q(82525,100000)
        assert lam+cap<=Q(1,2)+w/6-Q(1,1000)
        assert 1-lam<=Q(7505,10000)
    # Exponents in ten-thousandths, with distinct indices representing
    # distinct primes. Sum within a small strip to include threshold ties.
    grid=(3,17,41,169,401,733,999,1000,1150,1475,1722,2080,
          2399,2481,2627,2817,3100,3300,3316,3510,3999,4020,5010,6200)
    counts=[0,0,0,0]
    for k in range(2,7):
        for ns in combinations(grid,k):
            if sum(ns)<10000 or sum(ns)>10004: continue
            divs=[(sum(ns[i] for i in op),(-1)**len(op),op)
                  for j in range(k+1) for op in combinations(range(k),j)]
            for x in (1200,2100,2850,3300,4120,4840,4990):
                lam=(10000-x)//2-10
                cap=min(x,(9950-x)//2)
                usable=lambda i:1000<=ns[i]<cap
                B=int(usable(0))
                S=V=0
                for j,q in enumerate(ns):
                    if not usable(j):continue
                    ds=[(h,mu) for h,mu,op in divs if (not op or op[-1]<j)
                        and 2*h<=lam-q]
                    weight=sum(mu for h,mu in ds)**2
                    S+=weight
                    if j:
                        V+=weight
                        if weight:
                            assert 2*sum(ns[:j])>lam-q and k>=3
                            counts[2]+=1
                assert S-V==B
                terms=[(h,mu,op) for h,mu,op in divs if op and usable(op[-1])]
                short=-sum(mu for h,mu,op in terms if h<=lam)
                long=sum(mu for h,mu,op in terms if h>lam)
                crossing=sum(mu for h,mu,op in terms if op[0]==0 and h-ns[0]<=lam<h)
                assert short-long==B and long==crossing
                if long:
                    assert k>=3 and ns[-1]<=10004-lam
                    counts[3]+=1
                counts[0]+=1
                counts[1]+=B
    # Actual divisors to test square expansion, including nonsquarefree n.
    actual=0
    primes=(3,5,7,11,13,17,19,23)
    for q in primes[3:]:
        for N in (1,5,16,42,99):
            ds=[(prod(d),(-1)**j) for j in range(5)
                for d in combinations([p for p in primes if p<q],j)
                if prod(d)<=N]
            coeff={}
            for (i,u),(j,v) in product(ds,repeat=2):
                r=q*lcm(i,j)
                assert r<=q*N*N
                coeff[r]=coeff.get(r,0)+u*v
            for d,c in coeff.items():
                assert abs(c)<=3**(sum(d%p==0 for p in primes)-1)
            for tri in combinations_with_replacement(primes,3):
                m=q*prod(tri)
                assert sum(u for i,u in ds if m%i==0)**2==sum(c for r,c in coeff.items() if m%r==0)
                actual+=1
    # Check the covariance algebra in (199) and (214), including signed columns.
    gram=0
    def inner(x,y): return sum(i*j for i,j in zip(x,y))-Q(sum(x)*sum(y),len(x))
    for rows in product(range(-1,3),repeat=6):
        s,t=rows[:3],rows[3:]
        v=tuple(int(i>0) for i in s)
        u=tuple(int(i<0) for i in t)
        sv=tuple(i-j for i,j in zip(s,v))
        tu=tuple(i-j for i,j in zip(t,u))
        assert inner(sv,tu)==inner(s,t)-inner(s,u)-inner(v,t)+inner(v,u)
        assert inner(s,t)**2<=inner(s,s)*inner(t,t)
        gram+=1
    print('Block square tests: label tuples, least marks, nonzero square terms, signed crossings',
          counts,'divisor and covariance checks',actual,gram)


def short_difference_reciprocity():
    # All exponent comparisons in (219)-(224) are affine on the given range.
    for x in (Q(1,10), Q(117,1000),Q(147,1000),Q(19,100)):
        lam=(4-6*x)/7-Q(15,10000)
        assert lam-(1-x)/2>Q(207,100000)
        assert lam+x<Q(598,1000)
        assert 1-lam<Q(593,1000)
        assert 1-(lam+Q(1,10))/2<Q(747,1000)
        assert 2*lam+x-1+Q(5,10000)<Q(7,100)
        assert Q(84,100000)+(7*lam+6*x-4)/4==Q(-1785,10**6)
        assert lam>2*x and lam<1-x
        if x<=Q(147,1000): assert lam>=3*x
        if x<=Q(117,1000): assert lam>=4*x
    assert Q(6,10000)+Q(2,100000)+(Q(7,100)-Q(1,10))/2<Q(-1,100)
    # Compare the CRT residue in (222) with all three rational phases.
    n=0
    for a,b in ((41,47),(47,41),(71,83),(89,101)):
        for d,t in product((5,7,11,13,17,19,23,35,55,77),repeat=2):
            for k in (1,2,3,6,10,14):
                if gcd(d,t)>1 or gcd(d*t,k)>1: continue
                for r in range(k):
                    for e in (-2,2):
                        y=r
                        for p,l,s in ((a,d,k),(b,t,k*d)):
                            y+=s*((-e*pow(p,-1,l)-y)*pow(s,-1,l)%l)
                        f=Q(r*pow(d*t,-1,k)+e*pow(a*d*t,-1,k),k)
                        f-=Q(e,a*k*d*t)
                        f+=Q(e*(b-a)*pow(b*k*d,-1,a*t),a*t)
                        assert (f-Q(y,k*d*t)).denominator==1
                        assert (a*y+e)%d==(b*y+e)%t==(y-r)%k==0
                        n+=1
    g=0
    for a,b in ((41,47),(47,41)):
        for s in (1,5,7,35):
            for r,rp in product((11,13,17,19),repeat=2):
                for j,jp in product((-3,-1,1,2,3),repeat=2):
                    front=2*(b-a)
                    f=a*s*r*rp
                    for d in (23,29,31):
                        left=Q(front*j*pow(b*6*d,-1,a*r*s),a*r*s)
                        right=Q(front*jp*pow(b*6*d,-1,a*rp*s),a*rp*s)
                        both=Q(front*(j*rp-jp*r)*pow(b*6*d,-1,f),f)
                        assert (left-right-both).denominator==1
                        assert (j*rp==jp*r)==(r==rp and j==jp)
                        g+=1
    print('Short-difference reciprocal phases and completed phases:',n,g)


def three_period_check():
    from itertools import product
    w=Q(995,1000)
    d0=Q(1,10**5)
    for x in (Q(19,100),Q(28,100),w/3,Q(34,100),Q(839,2000),Q(49,100),Q(995,2000),Q(499,1000)):
        c=(1-x)/2
        k=min(x,(w-x)/2)
        b=min(Q(8,100),c-k,Q(1,2)-x)
        delta=b/40
        assert Q(1,1000)<=b<=Q(8,100)
        assert delta>=Q(25,10**6)
        gap=Q(95,100)*b
        assert max(c-b,c+delta-Q(1,10))+gap<c-delta-d0
        assert x/2+gap<c-delta-d0 and gap<x/2
        assert Q(64,10**7)+2*delta-gap/16<=-Q(2975,10**9)
        assert Q(64,10**7)+2*delta<Q(1,20)
        assert c+delta+k<Q(666,1000)
        assert c+delta>=Q(250525,10**6)
        assert (c+delta-k)/2>Q(12,10**4)
    # Combine coincident poles first. Check the four Laurent
    # coefficients, including when all three nonzero steps agree.
    tested=collisions=0
    for p in [11,13,17,19,23]:
        for shifts in product(range(1,p), repeat=3):
            coeff={0:1}
            for h in shifts:
                nxt={}
                for j,c in coeff.items():
                    y=(j+h)%p
                    nxt[y]=nxt.get(y,0)+c
                    nxt[j]=nxt.get(j,0)-c
                coeff=nxt
            assert any(c%p for c in coeff.values())
            for k in range(3):
                assert sum(c*j**k for j,c in coeff.items())%p==0
            assert (sum(c*j**3 for j,c in coeff.items())-6*shifts[0]*shifts[1]*shifts[2])%p==0
            tested+=1
            collisions+=(len(coeff)<8)
    print('Three periods: Laurent coefficient tests and repeated shifts',tested,collisions)


def averaged_multiplier_check():
    from math import lcm
    for x in (Q(34,100),Q(499,1000)):
        lam=(4-3*x)/9-Q(4,10000)
        assert lam>Q(2777,10000)
        assert lam+(Q(995,1000)-x)/2<Q(666,1000)
        assert lam-(1-x)/2>Q(71,100000)
        assert lam<x
        assert Q(64,100000)+(9*lam+3*x-4)/4==Q(-26,100000)
        assert Q(64,100000)+7*lam/4+x-1<-Q(14,1000)
    cases=0
    # Both the residue formula and the phase after squaring, including
    # shared factors between the two copies of the column divisor.
    for d,t,u in product([17,19,23],[5,7,11,35,55,77],[5,7,11,35,55,77]):
        if t==u: continue
        F=lcm(t,u)
        g=gcd(t,u)
        assert gcd(F,(u-t)//g)<=g
        for alpha,h in [(83,6),(83,-6),(97,12),(101,-12),(103,4)]:
            beta=alpha+h
            if gcd(alpha,d)>1 or gcd(beta,F)>1: continue
            for k in [1,2,3,6]:
                for e in (-2,2):
                    r=1
                    x=r
                    for p,l,s in ((alpha,d,k),(beta,t,k*d)):
                        x+=s*((-e*pow(p,-1,l)-x)*pow(s,-1,l)%l)
                    ph=Q(r*pow(d*t,-1,k),k)-e*(Q(pow(alpha*k*t,-1,d),d)
                            +Q(pow(beta*k*d,-1,t),t))
                    assert (ph-Q(x,k*d*t)).denominator==1
                    for j in (1,3,5,7,-11):
                        diff=Q(pow(beta*k*d,-1,t),t)-Q(pow(beta*k*d,-1,u),u)
                        rhs=Q(((u-t)//g)*pow(beta*k*d,-1,F),F)
                        assert (e*j*(diff-rhs)).denominator==1
                        assert gcd(F,j*(u-t)//g)<=g*gcd(t,j)*gcd(u,j)
                        cases+=1
    print('Moving multiplier and shared-factor phase checks:',cases)


def split_multiplier_check(n=2000):
    a=Q(16,100)
    b=Q(4955,10000)
    ell=1-b
    level=Q(5046,10000)
    assert ell+Q(5,100000)<level
    assert a<Q(101,630)-Q(1,10000)
    assert level<Q(53,105)-Q(1,10000)
    assert 7*a>1 and 2*b<a+1 and Q(1,2)-a>Q(339,1000)
    # Upper rectangles on the balanced triple integral. The logarithm
    # increases up to .5-a and decreases thereafter.
    def num(x):
        y=max(a,Q(1,2)-x)
        return log_bounds((1-x-y)/y,18)[1]
    total=0
    for l,r in ((a,Q(1,2)-a),(Q(1,2)-a,Q(1,2))):
        h=(r-l)/n
        for j in range(n):
            x=l+j*h
            v=h*num(x+h if l==a else x)/(3*x*(1-x))
            total+=-(-v*10**12//1)
    tri=Q(total,10**12)
    five=(1-5*a)**4/(120*24*a**4*(1-4*a))
    c=log_bounds((1-b)/b,16)[0]
    rough=1-2*tri-2*five
    gain=rough*(1+c)-2*(6*five+log_bounds((1-b)/b,16)[1])/Q(571,1000)
    print('Short prime support: triple, rank five, lower mean, gain',
          *(float(t) for t in (tri,five,rough,gain)))
    assert tri<Q(440075,10**6) and five<Q(2355,10**6)
    assert rough>Q(11514,100000) and gain>Q(467,100000)
    assert Q(571,1000)<Q(4,7) and 1<Q(571,1000)/b<3
    assert Q(1,2)-Q(1,100000)-a>Q(339,1000)
    assert 1-2*b>Q(89,10000)
    assert Q(1,3)+2*Q(1,4)/3==Q(1,2)


def measured_slot_check():
    from itertools import combinations
    from math import prod
    threshold=Q(4955,10000)
    assert Q(1,2)-threshold>Q(4,1000)
    assert 2*Q(419,1000)+Q(5,10000)<1-Q(16,100)
    assert 1-Q(16,100)-Q(1,3)>Q(506,1000)
    # Check both divisor identities, including the strict cutoff in (240).
    primes=(2,3,5,7,11,13,17,19)
    signed=paired=0
    for k in range(1,len(primes)+1):
        for row in combinations(primes,k):
            n=prod(row)
            ds=[(prod(z),(-1)**i,max(z,default=1)) for i in range(k+1)
                for z in combinations(row,i)]
            for limit in [3,5,11,13,19,23]:
                short=sum(w for d,w,y in ds if y<limit and d*limit<=n)
                long=sum(w for d,w,y in ds if y<limit and d*limit>n)
                assert short+long==int(min(row)>=limit)
                if max(row)>=limit: assert long==0
                signed+=1
            p=row[0]
            for D in (2,3,5,11,29,101,105,210):
                c=sum(w for d,w,y in ds if d<=D)
                v=sum(w for d,w,y in ds if d%p and d<=D<d*p)
                assert c==v
                paired+=1
    # All ways that five slots can pairwise intersect in the exceptional
    # large-pair set. Only the pairwise-intersecting cases are possible.
    edges=list(combinations(range(5),2))
    for bits in range(1<<len(edges)):
        selected=[set(e) for i,e in enumerate(edges) if bits>>i&1]
        if all(a&b for a,b in combinations(selected,2)):
            assert len(selected)<=4 and -2<=6-2*len(selected)<=6
    # Empty, singleton, and overlapping divisibility classes outside hits.
    tables=0
    for data in product(range(8),repeat=4):
        masks=[u&3 for u in data]
        hits=[int(u>=4 and m in (1,2)) for u,m in zip(data,masks)]
        wt=[Q(0)]*4
        for bit in (1,2):
            group=[i for i,m in enumerate(masks) if m&bit]
            if not group: continue
            z=Q(sum(hits[i] for i in group),len(group))
            for i in group: wt[i]+=z
        assert sum(wt)==sum(hits)
        other=[int((u+2)%5<2) for u in data]
        lhs=sum((hits[i]-wt[i])*other[i] for i in range(4))
        rhs=0
        for bit in (1,2):
            group=[i for i,m in enumerate(masks) if m&bit]
            if not group:continue
            rhs+=sum(hits[i]*other[i] for i in group)-Q(
                sum(hits[i] for i in group)*sum(other[i] for i in group),len(group))
        assert lhs==rhs
        tables+=1
    print('Short/complementary divisors, paired cutoff, centered slot tables:',signed,paired,tables)


def both_least_primes_check():
    # Verify the exponent ranges for (255)-(264), including the product option.
    assert Q(16,100)+Q(1,3)+Q(1,1000)<Q(495,1000)
    assert Q(16,100)+Q(339,1000)+Q(2,10000)<Q(4995,10000)<Q(1,2)
    assert Q(1,2)-Q(16,100)-Q(1,3)>Q(6,1000)
    assert 1-Q(16,100)-2*Q(339,1000)>Q(16,100)
    # Count integer representatives in the two equivalent parameterizations.
    labels=[11,13,17,19,23,11*13,17*19]
    checks=roots=0
    for p,p1 in [(29,31),(31,29),(31,37),(41,43)]:
        for q,qp in product(labels,repeat=2):
            if gcd(q,qp)>1: continue
            for e in (-2,2):
                for W in (3,15):
                    for r in range(1,W):
                        if gcd(r*(p*r+e)*(p1*r+e),W)>1: continue
                        # Start on the class modulo W and impose both divisors.
                        m=r
                        step=W
                        for prime,div in ((p,q),(p1,qp)):
                            m+=step*((-prime*m-e)*pow(prime*step,-1,div)%div)
                            step*=div
                        for i in range(3):
                            u=m+i*step
                            y=(p*u+e)//q
                            z=(p1*u+e)//qp
                            assert p1*q*y-p*qp*z==e*(p1-p)
                            assert (q*y-e)%p==0 and (q*y-(p*r+e))%W==0
                            assert (q*y-e*(p1-p)*pow(p1,-1,qp))%qp==0
                            assert ((q*y-e)//p-r)%W==0
                            checks+=1
                            for l in (3,5,7):
                                if W%l==0: continue
                                t=e*(p1-p)*pow(p1,-1,l)%l
                                assert (u%l==0)==((q*y-e)%l==0)
                                assert (z%l==0)==((q*y-t)%l==0)
                                assert len({0,e%l,t})==(2 if (p1-p)%l==0 else 3)
                                roots+=1
    print('Joint-label determinant and small root tests:',checks,roots)


if __name__ == '__main__':
    coefficients()
    test_signs()
    selberg_checks()
    product_sieve_checks()
    inverse_phase_check()
    row_replacement_check()
    rank_correction_check()
    rough_bound()
    main_constant()
    signed_row_check()
    clipped_sieve_check()
    oriented_list_checks()
    translated_count_checks()
    prefix_and_local_checks()
    close_prime_blocks_check()
    block_squares_check()
    short_difference_reciprocity()
    three_period_check()
    averaged_multiplier_check()
    split_multiplier_check()
    measured_slot_check()
    both_least_primes_check()
