"""Algebra and rational bounds in P1. No prime-pair asymptotic is assumed."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, factorial, gcd, sqrt


def phase(t, sign):
    return t + sign * 1j * sqrt(t * (1 - t))


def check_phases():
    checks = 0
    for i in range(1, 16):
        for j in range(1, 17-i):
            t, s = i/17, j/17
            outcomes = []
            for e, f in product((-1, 1), repeat=2):
                x = phase(t+s, e)
                y = phase(t/(t+s), f)
                outer_tail = phase(1-t-s, e)
                inner_tail = phase(s/(t+s), f)
                outcomes.append((x*y, x*inner_tail, outer_tail))
                assert abs(1-outer_tail) <= 1
            for mask, target in enumerate((1, t, s, 0, 1-t-s, 0, 0, 0)):
                a = 0j
                for row in outcomes:
                    z = 1
                    for k, v in enumerate(row):
                        if (mask >> k) & 1:
                            z *= v
                    a += z/4
                assert abs(a-target) < 1e-13
                checks += 1
    for flag, j in product((0, 1), range(4)):
        value = 0j
        for e in (-1, 1):
            x = (-1 + e * 1j * sqrt(3))/2 if flag else 1
            y = 2*((1-j/3)*(1-e*1j*sqrt(3))/2-j/3)
            assert abs(y) <= 2 + 1e-14
            value += x*y/2
        assert abs(value - (1 if flag else 1-j)) < 1e-14
        checks += 1
    return checks


def check_prefixes(weights, cutoff):
    # Distinct labels may carry the same log size.  Addition of the integer
    # weights corresponds to multiplication before taking logarithms.
    labels = tuple(range(len(weights)))
    counts = Counter()
    for perm in permutations(labels):
        blocks, block, mass = [], set(), 0
        for p in perm:
            mass += weights[p]
            block.add(p)
            if mass >= cutoff:
                blocks.append(frozenset(block))
                block, mass = set(), 0
                if len(blocks) == 2:
                    counts[tuple(blocks)] += 1
                    break
    def last(S):
        total = sum(weights[i] for i in S)
        return sum(total - weights[i] < cutoff <= total for i in S)
    answer = {}
    for i in range(2, len(labels)-1):
        for a in combinations(labels, i):
            if not last(a):
                continue
            for j in range(2, len(labels)-i+1):
                for b in combinations(set(labels)-set(a), j):
                    if not last(b):
                        continue
                    l = len(labels)-i-j
                    answer[frozenset(a), frozenset(b)] = (
                        last(a)*last(b)*factorial(i-1)*factorial(j-1)*factorial(l)
                    )
    assert counts == Counter(answer)
    if sum(weights) >= 3*cutoff:
        assert sum(counts.values()) == factorial(len(labels))
    return len(answer)


def check_margin():
    # Upper bound for log(2911/2089) by the atanh series and geometric tail.
    t = F(2911-2089, 2911+2089)
    upper = 2*sum(t**(2*k+1)/(2*k+1) for k in range(12))
    upper += 2*t**25/(25*(1-t*t))
    assert 1-3*upper > F(456, 100000)
    assert F(3,2)+4*F(22,7)**2/3 < 15
    assert 1-3*upper-15*F(38,100000)*F(22,7)/4 > 0
    a,b = F(896,10000), F(4178,10000)
    assert a+2*b < 1 and 12*a+7*b < 4 and 20*a+19*b < 10
    assert 3*a < b and 4*(b-2*a) > 1-2*a
    assert 1-2*b == F(1644,10000)
    for j in range(13):
        assert sum((-1)**i*F(comb(j,i), (i+1)*(i+2)) for i in range(j+1)) == F(1,j+2)
    assert F(1,2)+2*F(22,7)**2/3+3+F(176,9) < 30
    assert F(1,5) - F(30*8,1000)*F(22,7)/4 > 0
    assert F(1,2)+F(22,7)**2/6+F(13,6)+3+F(112,9) < 20
    assert F(51,100) - F(20*32,1000)*F(22,7)/4 > 0
    u=F(1,3)
    logtwo = 2*sum(u**(2*j+1)/(2*j+1) for j in range(8))+2*u**17/(17*(1-u*u))
    assert 1-logtwo**2 > F(5195,10000)


def check_one_medium(weights, cutoff):
    """Integrate the threshold exactly on its unit cells, for labeled factors."""
    n = len(weights)
    labels = tuple(range(n))
    observed = Counter()
    for perm in permutations(labels):
        for level in range(cutoff,2*cutoff):
            subset, mass = set(), 0
            for p in perm:
                if mass + weights[p] > level:
                    if mass < cutoff:
                        subset.add(p)
                    break
                subset.add(p)
                mass += weights[p]
            observed[frozenset(subset)] += 1
    predicted = {}
    for j in range(2,n+1):
        for choice in combinations(labels,j):
            mass = sum(weights[i] for i in choice)
            if not cutoff <= mass < 2*cutoff:
                continue
            k=n-j
            total = (2*cutoff-mass)*factorial(n) if k==0 else 0
            last = sum(mass-weights[i]<cutoff for i in choice)
            total += last*(mass-cutoff)*factorial(j-1)*factorial(k)
            if k:
                total += sum(min(2*cutoff-mass,weights[i]) for i in set(labels)-set(choice))*factorial(j)*factorial(k-1)
            if total:
                predicted[frozenset(choice)] = total
    assert predicted==observed
    return sum(observed.values())


def log_upper(num, den):
    v=F(num-den, num+den)
    assert 0<=v<1
    return 2*sum(v**(2*k+1)/(2*k+1) for k in range(18))+2*v**37/(37*(1-v*v))


def shape_bound(T,step):
    """Upper rectangles for the factor shapes that admit no three groups."""
    S,D=100000,49999
    C=D-T
    Y=C-1
    B=D-2*T
    assert Y+T<D and 2*S>9*T and 2*(S-4*T)>T
    assert 8*T+5*T-S<4*D and 4*(S-4*T)>D and 2*T<D
    assert 3*T-S<0 and 4*(S-D-2*T)>5*T-S
    j2=log_upper(S-Y,Y)
    # Ordered triple boxes. Precompute the two harmonic sums after
    # splitting 1/(z(w-z))=(1/z + 1/(w-z))/w. Fractional box volumes
    # when indices coincide are charged in sixths.
    unit=1<<70
    xs=range(B,T,step)
    n=len(xs)
    f,g=[0],[0]
    for z in xs:
        f.append(f[-1]+1+unit//z)
    for k in range(3*n):
        d=S-3*B-3*step-k*step
        assert d>0
        g.append(g[-1]+1+unit//d)
    t=l=0
    for i,x in enumerate(xs):
        for j in range(i,n):
            y=xs[j]
            def box(start,stop):
                start=max(j,start)
                stop=min(n,stop)
                if start>=stop:
                    return 0
                def piece(m,k):
                    return f[k]-f[m]+g[i+j+k]-g[i+j+m]
                v=piece(start,stop)*(3 if i==j else 6)
                if start==j:
                    v-=(2 if i==j else 3)*piece(j,j+1)
                return 1+step**3*S*v//(6*x*y*(S-x-y-3*step))
            if x+y+2*step>C:
                t+=box(j,n)
            if 2*y<T:
                l+=box((C-x-y-3*step-B)//step+1,(T-y-B+step-1)//step)
    j4=0
    if T==21428:
        assert 3*B>T and 2*(S-4*T)>C and 7*T<3*D
        sums=[0]
        for y in range(B,T-B,10):
            sums.append(sums[-1]+1+10*unit//y)
        for x in range(B,T-B,10):
            k=(min(T-x,x+10)-B+9)//10
            j4+=(1+10*unit//x)*sums[k]**3
        q=F(j4,unit**4)*F(9*S,5*6*(S-2*T))
        extra=F(0)
    else:
        assert T==21600
        A=T-2*B
        low2=C-2*A
        low3=C-A
        assert B<A<low2<T-B<low3<T
        assert 4*B>T and 3*A<C and 4*B+2*low2>F(7*T,3)
        assert 6*A+T-3*B<D and F(7*T,3)-B<D
        assert 2*T+T-3*B<D
        assert 1-10+5*F(9,5)==0
        assert 1-21*F(1,21)==0
        assert 1-10-F(1,21)+10*F(19,21)==0
        assert 1-6+2*F(19,21)+3*F(67,63)==0
        for x in range(C//3,T-C//3):
            lo,hi=min(x,T-x-1),min(x+1,T-x)
            assert min(lo,C-2*hi)>0
            j4+=1+unit*max(0,3*hi-C)**3//(x*lo**2*(C-2*hi))
        q=F(9*S*j4,5*36*(S-2*T)*unit)
        r=log_upper(A,B)
        w=log_upper(T-B,low2)
        v=log_upper(T,low3)
        extra=F(S,Y)*(r**5/(21*120)+F(19,21)*r**3*w/6+
                       F(67,63)*r**2*w**2/4+r**4*v/24)
    five=F(6*(5*T-S)**4*S,24*120*(S-4*T)*T**4)
    terms=(j2,F(t,unit),F(l,unit),q,five,extra)
    assert sum(terms)<F(986 if T==21428 else 998,1000)
    print("Factor shape bounds",T,[round(float(t),9) for t in terms],
          "sum",round(float(sum(terms)),9))


def log_interval(x):
    v=(x-1)/(x+1)
    assert 0<=v<1
    n=192
    lo=2*sum(v**(2*i+1)/(2*i+1) for i in range(n))
    return lo,lo+2*v**(2*n+1)/((2*n+1)*(1-v*v))


def positive_margins():
    for t,a,margin in [(F(2,100),F(4599,10000),F(6,100)),
                        (F(1,100),F(4799,10000),F(52,100))]:
        h0,h1=log_interval((1-a)/a)
        assert max(7*t,a+2*t)==F(4999,10000)
        assert 1-6*h1+h0*h0 > margin
    d,a=F(49999,100000),F(48,100)
    h0,h1=log_interval((1-a)/a)
    j0,j1=log_interval(a/(d-a))
    c0,c1=1+h0+2*j0/d,1+h1+2*j1/d
    lo=c0*c0-(1+h1)**2
    hi=c1*c1-1+6*h1-h0*h0
    assert j1<4 and 2*j1/d<13
    assert c0*c0>F(19028858,100000) and c1*c1<F(19028859,100000)
    assert hi < F(18976244,100000)
    r=F(5,10**6)
    err=2*54*2*max(1,1/(49*r))*2/a*F(70,9)*F(4,7)**48
    assert d/98 < F(1,196) and (d+r)*2+F(4,10**6)<1
    assert err<F(62,10**6) and lo-err>F(189122,1000)
    print("Bounds (57), (63), (64)",float(hi),float(lo),float(err))


def check_stopping_lists():
    # A bitmask encodes the prime factors present. The subset transform
    # evaluates the signed sum over all divisors. Count first failures
    # separately by requiring absence of every label below the last one.
    weights=(4799,4243,2250,1901,1602,1224,883,729,535,381,192,63,13,6,2)
    n=len(weights)
    for d in (4999,5000,5011):
        counts=[0]*(1<<n)
        stop=[0]*(1<<n)
        for mask in range(1<<n):
            row=[v for i,v in enumerate(weights) if mask>>i & 1]
            tests=[sum(row[:j-1])+3*row[j-1]>d for j in range(2,len(row)+1,2)]
            if not any(tests):
                counts[mask]=(-1)**len(row)
            elif len(row)%2==0 and tests[-1] and not any(tests[:-1]):
                stop[mask]=1
        for i in range(n):
            for mask in range(1<<n):
                if mask>>i & 1:
                    counts[mask]+=counts[mask^(1<<i)]
                    if mask>>(i+1):
                        stop[mask]+=stop[mask^(1<<i)]
        for mask in range(1<<n):
            assert counts[mask]+stop[mask]==int(mask==0)
    print(3*(1<<n),"first-failure identities passed")


def upper_stops():
    for D,lo,ratio in [(F(4,7),F(5249812,10**6),F(84002,10**5)),
                       (F(3,5),F(444427,10**5),F(81635,10**5))]:
        t=D/3
        m=2/D-1
        tail=F(70,108)/t*F(4,7)**21
        assert m*m-1-2*(1+m)*tail>lo
        assert (m*m-1)/(m-tail)**2<ratio
    weights=(1904,1834,1490,1090,835,694,436,390,205,167,130,83,28,4)
    n=len(weights)
    for d in (5714,5715,5999):
        sums=[0]*(1<<n)
        stop=[0]*(1<<n)
        for mask in range(1<<n):
            row=[v for i,v in enumerate(weights) if mask>>i&1]
            tests=[sum(row[:j-1])+3*row[j-1]>d for j in range(1,len(row)+1,2)]
            if not any(tests):
                sums[mask]=(-1)**len(row)
            elif len(row)%2 and tests[-1] and not any(tests[:-1]):
                stop[mask]=1
        for i in range(n):
            for mask in range(1<<n):
                if mask>>i&1:
                    sums[mask]+=sums[mask^(1<<i)]
                    if mask>>(i+1):
                        stop[mask]+=stop[mask^(1<<i)]
        for mask in range(1<<n):
            assert sums[mask]==stop[mask]+int(mask==0)
    print(3*(1<<n),"odd first-failure identities and upper comparison margins passed")


def discarded_triangle():
    # Coordinates use denominator 30000. Integrate on x<=y, doubling
    # the diagonal boxes as a harmless overestimate.
    N=30000
    unit=10**18
    def height(i):
        if 4*i<N:
            return F(568,1000)*F(N,i)**2
        v=F(N*N,i*(N-i))
        if 3*i<N:
            return v*(1+log_upper(N-2*i,i))
        return v
    hist=[0]*(N//2+1)
    for i in range(N//2-1,22*N//100-1,-1):
        hist[i]=hist[i+1]+1+int(unit*height(i)/N)
    area=0
    for i in range(22*N//100,N//2):
        k=max(i,min(72*N//100-(i+1),98*N//100-2*(i+1)))
        if k<N//2:
            area+=2*(hist[i]-hist[i+1])*hist[k]
    t=F(4,21)
    low=F(5,2)-F(70,108)/t*F(4,7)**21
    strip=5*log_upper(5001,4999)
    hi=F(area,unit**2)
    assert hi<F(943,1000)
    assert low**2-hi-strip-F(21,4)>F(5,100)
    print("Discarded triangle <=", float(hi), "remaining reference mass >=",float(low**2-hi-strip))


def long_progression_margin():
    # B(u)=u*omega(u). All integrals are over base-X exponents.
    scale,b,c,h,d=100000,16667,33200,41667,49999
    assert 2*h+b>scale and 6*b>scale and 2*d<scale
    assert 1-2*F(c,scale)<F(d,scale) and b+c<scale//2
    unit=10**12
    low=[0]*scale+[unit]*(scale+1)
    high=low.copy()
    for i in range(2*scale,6*scale):
        low.append(low[-1]+low[i-scale]//(i-scale+1))
        high.append(high[-1]+(high[i-scale+1]+i-scale-1)//(i-scale))
    base=low[scale*scale//b]
    singles=0
    for i in range(b,d):
        ceiling=-(-(scale-i)*scale//b)
        singles+=1+scale*high[ceiling]//(i*(scale-i-1))
    pairs=0
    for i in range(h,d):
        # Lower the logarithm by truncating its positive atanh series.
        y=F(i-2*b,i)
        loglo=int(unit*2*sum(y**(2*j+1)/(2*j+1) for j in range(6)))
        pairs+=scale*low[(scale-i-1)*scale//b]*loglo//((i+1)*(scale-i)*unit)
    a1=F(base-singles+pairs,unit)
    h0=log_upper(scale-d,d)
    j2=F(scale*(scale-3*c)**2,12*c*c*(scale-2*c))
    margin=a1*(1-2*j2)-8*h0-32*j2
    assert a1>F(69,10000) and margin>F(54,10000)
    print("Long progressions: mass >",float(a1),"deficit >",float(margin))


def common_cofactor_margin():
    # A first label x of a balanced triple leaves the other two labels
    # between m=max(b,1/2-x) and 1-x-m.  Use the larger log endpoint.
    scale, b, c = 10000, 1700, 3200
    half = scale//2
    assert 3*b>half and 5*b<scale<6*b and 3*c<scale<4*c
    assert b+c==4900 and b+2*c==8100
    unit = 10**13
    mass = 0
    for x in range(b,half):
        if x<half-b:
            upper = log_upper(half,half-x-1)
        else:
            upper = log_upper(scale-x-b,b)
        mass += 1 + int(unit*scale*upper/(3*x*(scale-x)))
    mb = F(mass,unit)
    j3 = F(scale*(scale-3*c)**2,12*c*c*(scale-2*c))
    j5 = F(scale*(scale-5*b)**4,120*24*b**4*(scale-4*b))
    gap = (1-2*mb)*(1-2*j3)-16*j3-24*j5
    assert mb<F(411013,10**6) and gap>F(10303,10**5)
    print("Common cofactors: triple mass <",float(mb),"deficit >",float(gap))


def reciprocal_range():
    # Pascadi, arXiv:2611.34917, (4.10). Check every term in the
    # squared estimate at the vertices of the allowed exponent polygon.
    t=F(7,64)
    vertices=[(F(1,2),F(1,2)),(F(11,20),F(1,2)),
              (F(19,35),F(18,35)),(F(207,389),F(207,389))]
    for m,n in vertices:
        assert m>=n>=F(1,2) and 2*m+n<=F(8,5) and 243*m+146*n<=207
        h=m+n-1
        terms=[2*h]
        for k,b in [(h+3*n/2,2),(9*h/8+3*m/8+9*n/8,1),
                    (h+3*t*m+(F(3,2)-2*t)*n,2-7*t),
                    (9*h/8+(F(3,8)+3*t)*m+(F(9,8)-2*t)*n,1-7*t)]:
            terms.extend([k,(k+2*b*m)/(b+1),(k+b*(3*m+2*h))/(2*b+1),
                          (3*k+b*(2*m+2*n+h))/(2*b+3)])
        assert len(terms)==17 and max(terms)<=1
        assert (max(terms)<1)==(m==n==F(1,2))
    assert 2*F(5499,10000)+F(1,2)<F(8,5)
    assert 243*F(5499,10000)+146*F(1,2)<207
    assert 3*F(532,1000)<F(8,5) and 389*F(532,1000)<207
    print("Pascadi (4.10): 17 affine bounds at all four vertices verified")
    # The displaced short modulus is on the l2 side of Pouly (2.4).
    s,t=F(862,1585),F(812,1585)
    assert 2*s+t==F(8,5) and 289*s-14*t==150 and 243*s+146*t<207
    for a,b in [(F(1,2),F(1,2)),(s,t),(F(6,11),F(6,11))]:
        h,l=a+b-1,2*a-1
        assert a-b+h==l and 2*(a-b)<=l<=a/6
        assert 164*l-14*h-25*a==289*a-14*b-150<=0
    assert s>F(5438,10000) and 275*F(5454,10000)<150
    print("Pouly (2.6): rescaling and intersection of ranges verified")


def switched_divisor_bounds():
    lam=F(50005,100000)
    assert 0<lam-F(1,2)<F(1,19200)
    assert F(3,20)+F(33,20)*lam<1 and F(15,8)*lam<1
    assert lam-F(1,2)-F(1,100000)>0 and 1-lam-F(1,100000)>F(48,100)
    assert F(1,3)<1-lam<F(1,2)<lam<F(2,3)
    # Under t -> 1-t, the upper interval of selected prime exponents
    # and the lower one fill [1/3,1/2] once, preserving dt/(t*(1-t)).
    assert 1-lam==F(49995,100000)
    a,loss=F(5145,10000),F(1,10000)
    assert a<F(871,1692) and a-loss>F(514,1000)
    assert (5-8*a)/6>1-F(854,1000) and loss<F(1,100)
    # At each boundary the larger prime is selected on equality.
    for x in (F(1,3),1-lam-F(1,10**6),1-lam,1-lam+F(1,10**6),F(1,2)):
        assert sum(t<=lam and (t<1-lam or t>=F(1,2))
                   for t in {x,1-x})==1
    print("Switch (107), both mixed levels and short-quotient range verified")


def rough_logarithmic_bounds():
    # Joint estimates (124)-(132). The exponent of the smooth exclusion
    # tends to zero and has to fit inside the strict inequalities.
    loss=F(1,10000)
    a,b=F(16,100),F(5045,10000)
    assert a+loss<F(101,630) and b+loss<F(53,105)
    assert F(50005,100000)<F(1,2)+F(1,19200)
    for t in (a,F(146,1000)):
        assert 4*t>F(1,2) and 7*t>1
    for s,t in ((F(515,1000),F(515,1000)),(F(526,1000),F(1,2))):
        assert 19*s+14*t<F(16999,1000) and 8*s+7*t<F(7999,1000)
    assert 19*b+14*b<F(16999,1000) and 8*b+7*b<F(7999,1000)
    m=F(5225,10000)
    assert 19*m+14*b==F(169905,10000) and 8*m+7*b<F(7999,1000)
    for v in (F(46,1000),F(68,1000)):
        assert 2*m-v<=F(999,1000) and 7*m+5*v<=F(3999,1000)
        assert 19*m+v<=F(9999,1000)
    # All rank cases of the log identity for squarefree inputs, with
    # each log p treated as a separate indeterminate by symmetry.
    for k in range(1,7):
        assert sum((-1)**j*comb(k-1,j) for j in range(k))==int(k==1)
        assert sum(F((-1)**j*comb(k-1,j),j+1) for j in range(k))==F(1,k)
    print("Published and preprint rough-quotient bounds verified")


def two_factor_spectral_bounds():
    # Work with limiting exponents. Each strict inequality leaves
    # a fixed margin for dyad endpoints and small exclusion divisors.
    t=F(7,64)
    for u in (F(0),F(1,4)):
        for n in (F(1,2),(1+u)/2):
            b=min(2*n-3*u,(1-u)/3,(32-11*u-14*n)/82)
            assert b-u>=F(25,82)*(1-4*u)
            assert 3*u+b<=2*n and u+F(3,2)*b-(1+u)/2+t*max(0,2*n-2*b-3*u)<=0
    for u in (F(0),F(7,100)):
        for n in (F(5045,10000),F(4955,10000)+u):
            b=min(2*n-3*u,(1-u)/3,(32-11*u-14*n)/82)
            assert b>n/2+F(8,10000) and 2*(u+F(3,10000))<n/2
    assert F(13,4)*F(7,100)-F(1,4)+F(26,10000)<=-F(19,1000)
    cap=F(14,100)
    worst=-1
    for u in (F(0),cap):
        for m in ((1+u)/2,F(1,2)+u):
            n=1+u-m
            for r in (u+F(3,10000),F(2858,10000)):
                h=u+F(2,100000)
                worst=max(worst,h-r,3*h/2+r/2-n,h+r-m,
                          h+3*r/2-(1+u)/2,h+(r-m)/2)
    assert worst<=-F(28,100000)
    g=F(2855,10000)
    assert 2*(cap+F(45,100000))<g<F(2858,10000)
    assert 4*g>1+cap and F(1,2)+cap-g<F(355,1000)
    assert F(1,2)-cap-F(7,10000)>F(358,1000)
    assert F(1,2)+cap<F(641,1000)
    print("Joint split: upper bound on limiting exponents",float(worst))


def split_window_and_markers(U,g,expected):
    # All arguments and label endpoints are thousandths.
    u,theta=F(U,1000),F(7,64)
    r=F(g,1000)+F(2,10000)
    assert r>(u+F(1,1000)) and 3*u+r<1
    assert (u-1)/2+3*r/2+theta*max(0,1+u-4*r)<-F(3,10000)
    b=501+U
    lo=1000-b
    assert 3*g>b and 2*lo>g and g+lo>1000+U+1-2*g
    assert lo>g and b-g<lo+g
    # Charged cross pairs of large labels in the three rank ranges.
    unit=10**12
    cross=0
    for i in range(g,b):
        for j in range(g,b):
            two=min(i,j)>=lo and i+j+2>=999 and max(i-500,0)+max(j-500,0)<=U+1
            three=(i+j<=1000+U+1-g and
                   ((i<b-g and j>=lo) or (j<b-g and i>=lo)))
            four=i+j<=1000+U+1-2*g
            assert sum((two,three,four))<=1
            if two or three or four:
                cross+=((4 if two else 2 if three else 1)*unit)//(4*i*j)+1
    cross=F(cross,unit)
    medium=mixed=F(0)
    if g>2*(U+1):
        assert U==140
    else:
        a=g-U-1
        c=U+1
        assert 2*a+997>1000+U and 2*g+5*a>1000+U and 17*a>2000
        assert 1000-b-c>c and g>c
        # When k=4, both sites have a large label at most this endpoint.
        last=1000+U+1-4*a-g+1
        assert 1000-last-2*c>c
        A=log_upper(c,a)
        G=log_upper(b,g)
        medium=sum((k-1)*(2*A)**k/factorial(k) for k in range(2,17))
        for k in range(2,5):
            for i in range(k+1):
                h,j=max(i,k-i),min(i,k-i)
                mass=G*A**h/factorial(h)
                upper=F(2000,499-j*c)*A**j/factorial(j)
                mixed+=F(k-1,2)*mass*upper
    margin=1-cross-medium-mixed
    assert margin>F(expected,1000)
    print("Product cutoff",f"{1+U/1000:.3f}","costs",*[round(float(x),8) for x in (cross,medium,mixed)],
          "margin >",float(margin))


def positive_projection(U,g,max_cost,step=2):
    """Upper reciprocal integrals for the signed subset weights, in thousandths."""
    c=U+1
    low,b=500-c,500+c
    a=g-c
    assert 0<a<c<g<low and 2*c<500 and 3*g>b and 2*g+3*a>b
    assert F(g,1000)+F(2,10000)<F(25000-18*U,82000)
    assert U<250 and g>U+1
    # For k >= 3 the two alternating sums on selected medium labels.
    for k in range(3,b//a+1):
        assert sum((-1)**(j+1)*comb(k,j)*comb(j-1,2) for j in range(3,k+1))==1
        assert sum((-1)**j*comb(k-2,j-2) for j in range(2,k+1))==0
    unit=10**18
    def rounded(num,den):
        return (num+den-1)//den
    one=[0]*(b+1)
    pair=one.copy()
    for x in range(g,b):
        one[x]=rounded(unit*(1+(x>=low)),2*x)
        for y in range(x,b-x):
            pair[x+y]+=rounded(unit*((x>=low)+(y>=low)),(4 if x==y else 2)*x*y)
    # Group medium multisets by their sum of lower endpoints.  high and
    # half are the masses before adjoining one large prime of weight 1 or 1/2.
    medium=[0]*(b+1)
    high=medium.copy()
    half=medium.copy()
    left=list(range(a,c,step))
    width={x:min(step,c-x) for x in left}
    def visit(first,repeat,vol,total,hits,labels):
        k=len(labels)
        if k>=2:
            coeff=comb(k-1,2)
            medium[total]+=vol*coeff
            high[total]+=vol*coeff
            half[total]+=rounded(vol*(coeff+hits),2)
        for j in range(first,len(left)):
            x=left[j]
            if total+x>=b:
                break
            end=x+width[x]
            # The upper endpoints are open.  Only prune if an entire
            # pair or triple box lies in the forbidden interval.
            if any(x+y>=c and end+y+width[y]<=g for y in labels):
                continue
            if k>=2 and any(x+y+z>=c and end+y+width[y]+z+width[z]<=g
                            for pos,y in enumerate(labels) for z in labels[:pos]):
                continue
            count=repeat+1 if j==first else 1
            extra=sum(end+y+width[y]>g for y in labels)
            upper=rounded(vol*width[x],x*count)
            visit(j,count,upper,total+x,hits+extra,labels+[x])
    visit(0,0,unit,0,0,[])
    mixed=[0]*(b+1)
    for t in range(b-g):
        for x in range(g,b-t):
            mixed[t+x]+=rounded(half[t] if x<low else high[t],x)
    masses=[sum(row) for row in zip(one,pair,medium,mixed)]
    cost=sum(v*sum(masses[:1002+U-i]) for i,v in enumerate(masses))
    assert cost*10**6<max_cost*unit**2
    print("Positive projection",U,g,"cost <=",cost/unit**2,
          "margin >=",float(1-F(cost,unit**2)))
    return F(cost,unit**2)


def projection_fifth(step=4):
    # In units of 1/2000, keep individual marker counts.  No floating
    # point arithmetic enters the cost bound or its comparison with 1.
    g,c=521,401
    a,low,b=g-c,1000-c,1000+c
    assert F(g,2000)+F(2,10000)<(25-18*F(1,5))/82
    assert 2*g+3*a>b and 3*g>b and g<low and 2*c<1000
    assert min(F(3*g,2),low+a)+2*a>b-g
    assert g+8*a>=b
    # For all ranks, inversion of the constant part of q and of each
    # failing pair has support precisely on the prescribed degrees.
    for k in range(2,b//a+1):
        assert sum((-1)**j*comb(k,j)*(j-1) for j in range(2,k+1))==1
        assert sum((-1)**j*comb(k-2,j-2) for j in range(2,k+1))==int(k==2)
        if k<=4:
            assert 2*(k-1)>=comb(k,2)
    # Worst spectral exponents in the two linear pieces of (167)
    # at the upper edge and at both endpoints of the box range.
    for u in (F(0),F(1,5)):
        for n in (F(1,2),(1+u)/2):
            m=1+u-n
            for rho in (u+F(2,10000),F(g,2000)+F(2,10000)):
                h=u+F(2,100000)
                loss=F(7,64)*max(0,2*n-2*rho-3*h)
                assert max(h-rho,(3*h+rho)/2-n,h+rho-m+loss,
                           h+3*rho/2-(1+u)/2+loss)<-F(1,10000)
    for k in range(5,8):
        assert 4*comb(k-1,4)+2*k-2-comb(k,2)>=0
    unit=10**18
    def up(n,d):
        return (n+d-1)//d
    bins=list(range(a,c,step))
    right={x:min(c,x+step) for x in bins}
    def possible(x,y,z):
        return right[x]+right[y]>g or (right[x]+right[z]>low and 2*right[z]>2*low-c)
    def might_miss(x,y,z):
        return x+y<g and (x+z<low or 2*z<2*low-c)
    medium=[0]*(b+1)
    full=medium.copy()
    half=medium.copy()
    pairs=medium.copy()
    def visit(first,rep,vol,t,wins,labels):
        k=len(labels)
        coeff=0
        if k>=3:
            coeff=sum(possible(labels[0],x,y) for j,y in enumerate(labels[1:])
                      for x in labels[1:j+1])
        if k>=5:
            # The largest three give the maximum of the triple test.
            for i,z in enumerate(labels[4:],4):
                for j,y in enumerate(labels[3:i],3):
                    for n,x in enumerate(labels[2:j],2):
                        if might_miss(x,y,z):
                            coeff+=n-1
        medium[t]+=vol*coeff
        if k>=2 and t+g<b:
            losing_min=comb(k,2)-wins
            twice_chi=2*k-2-losing_min
            assert 4*coeff+twice_chi>=0
            full[t]+=vol*coeff
            half[t]+=up(vol*(4*coeff+twice_chi),4)
            if k==2:
                pairs[t]+=up(vol*twice_chi,2)
        for j in range(first,len(bins)):
            x=bins[j]
            if t+x>=b:break
            if any(x+y>=c and right[x]+right[y]<=g for y in labels):continue
            if k>=2 and any(x+y+z>=c and right[x]+right[y]+right[z]<=g
                       for i,y in enumerate(labels) for z in labels[:i]):continue
            mult=rep+1 if j==first else 1
            more=sum(right[x]+right[y]>g for y in labels)
            visit(j,mult,up(vol*(right[x]-x),x*mult),t+x,wins+more,labels+[x])
    visit(0,0,unit,0,0,[])
    one=[0]*(b+1)
    two=one.copy()
    mix=one.copy()
    for x in range(g,b):
        one[x]=up(unit*(1+(x>=low)),2*x)
        for y in range(x,b-x):
            den=(4 if x==y else 2)*x*y
            two[x+y]+=up(unit*((x>=low)+(y>=low)),den)
            for t in range(2*a,b-x-y):
                mix[t+x+y]+=up(pairs[t]*((x<low)+(y<low)),den)
        for t in range(b-x):
            mix[x+t]+=up(half[t] if x<low else full[t],x)
    mass=[sum(w) for w in zip(one,two,medium,mix)]
    cost=sum(x*sum(mass[:2001+c-i]) for i,x in enumerate(mass))
    assert cost*10**6 < {3:992405,4:993182}[step]*unit**2
    print("Fifth projection",step,"cost <=",cost/unit**2,
          "margin >=",float(1-F(cost,unit**2)))
    return F(cost,unit**2)


def marked_pair_cost():
    # Bin masses for (158). The density decreases on both sides of 1/2.
    unit=10**12
    bins=[]
    for j in range(358,641):
        correction=log_upper(1000-j,j) if j<500 else F(0)
        bins.append((j,1+int(unit*(1+correction)/j)))
    charge=F(sum(x*y for i,x in bins for j,y in bins
                 if i+j+2>=999 and max(0,i-500)+max(0,j-500)<=141),unit**2)
    triple=log_upper(3550,2855)**2/2
    sieve=4+sum(F(10,499-5*i) for i in range(1,58))
    h_lower=log_interval(F(641,358))[0]
    gain=1-charge-2*triple*(sieve-h_lower)
    assert charge<F(12718,100000) and triple<F(23735,10**6)
    assert h_lower>F(58,100) and gain>F(629,1000)
    print("Marker costs: pair <",float(charge),"triple mass <",float(triple),
          "sieve",float(sieve),"remaining margin >",float(gain))


def changed_modulus_checks():
    """Congruence and normalization identities in (184)-(197)."""
    eps=F(1,10**6)
    theta=F(7,64)
    worst=-1
    for m,k in product((F(1,2),F(615,1000)),(F(232,1000),F(234,1000))):
        for i,j,l in product((-1,1),repeat=3):
            p,q,b,h=m+i*3*eps,m-k+j*4*eps,k+l*2*eps,2*m-1+4*eps
            assert h<b and q<p
            worst=max(worst,h-b,(3*h-b)/2-q,
                      h+b-(p+q)/2+theta*max(0,2*q-2*b))
    assert worst < -F(17,10000)
    for m,r in product((F(51,100),F(624,1000)),(F(2485,10000),F(2495,10000))):
        gap=F(4,10000)
        assert 2*m-1+gap<r<min(3-4*m,(2-2*m)/3,(43-36*m)/82)-gap
    assert F(180+191+249,1000)==F(620,1000)
    assert F(629+356,1000)==F(985,1000)
    tests=both=0
    for a in range(1,18,2):
        for x in range(1,85):
            if gcd(a,x)>1: continue
            for t in range(-18,19):
                xp=x+a*t
                if not t or xp<=0: continue
                g=gcd(x,abs(t))
                w,wp,s=x//g,xp//g,t//g
                g0=g
                while gcd(g0,w)>1:
                    g0//=gcd(g0,w)
                g1=g//g0
                for j,jp in ((1,1),(3,5),(5,9),(7,3),(9,11)):
                    if gcd(x,j)>1 or gcd(xp,jp)>1:continue
                    assert gcd(j,jp)==1
                    d1,d2=wp*j,w*jp
                    assert gcd(g0*d1,g1*d2)==1
                    # Shift 1 generates the phases for both signs and shift 2
                    # by multiplying the residue; compute the simultaneous CRT.
                    v=pow(x,-1,a*j)
                    v+=a*j*((pow(xp,-1,a*jp)-v)//a*pow(j,-1,jp)%jp)
                    assert (v*x-1)%(a*j)==(v*xp-1)%(a*jp)==0
                    y,yp=(v*x-1)//(a*j),(v*xp-1)//(a*jp)
                    assert d2*yp-d1*y==s
                    assert (a*j*y+1)%g==(a*jp*yp+1)%g==0
                    lifted=(y*pow(g1*d2,-1,g0)*g1*d2
                            -s*pow(g0*d1,-1,g1*d2)*g0
                            +yp*pow(g0*d1,-1,g1)*g0*d2)
                    assert (lifted-y)%(g*d2)==0
                    if j==jp==1:
                        assert (lifted+pow(a,-1,x))%x==0
                    tests+=1
                    both+=int(min(g0,g1)>1)
    assert both
    print("Changed modulus: (186) worst exponent",float(worst),
          "and",tests,"phase identities including",both,"mixed common divisors")


def multiplier_checks():
    # Verify the phase reduction (204) on the common denominator
    # p*l*d*e, including both signs and composite exclusion moduli.
    checks=0
    for p,q in permutations((11,13,17,19),2):
        for l in (1,2,3,6,10,15,30):
            for d,e in permutations((23,29,31,37,41),2):
                for v,b in product(range(l),(-2,2)):
                    f=p*l
                    w=b-p*v
                    u=w*pow(f*e,-1,d)
                    up=(b-q*v)*pow(q*l*d,-1,e)
                    orig=f*(u*e+up*d)
                    inv=w-w*d*e*pow(d*e,-1,f)+b*(p-q)*f*d*pow(p*q*l*d,-1,e)
                    assert (orig-inv)%(f*d*e)==0
                    checks+=1
    # The centered covariance factor at each odd small prime has
    # average exactly one over pairs of units.
    for p in (3,5,7,11,13,17,19,23,29,31):
        for b in (-2,2):
            for r in range(1,p):
                total=0
                for s in range(1,p):
                    remaining=sum((r*v-b)%p!=0 and (s*v-b)%p!=0 for v in range(1,p))
                    ratio=F((p-1)*remaining,(p-2)**2)
                    assert ratio==1+F((p-1)*(r==s)-1,(p-2)**2)
                    total+=ratio
                assert total==p-1
    # Parity in (199) and (200) gives the same local mean in two ways.
    for t in range(2,270,2):
        odd=t
        while odd%2==0:
            odd//=2
        phi=lambda q: sum(gcd(n,q)==1 for n in range(1,q+1))
        assert F(t,phi(2*t))==F(odd,phi(odd))
    m,r=F(595,1000),F(23,100)
    assert 2*m-1<r<min(3-4*m,(2-2*m)/3,(43-36*m)/82)
    print("Multiplier phase checks",checks,"and parity and local densities passed")


def common_exclusion_phase():
    # (208) on the exact denominator, including noncoprime odd/even
    # exclusions. Count cross cases separately since these are allowed.
    checks=shared=cross=0
    for p,q in permutations((11,13,17,19),2):
        for l,lp in product((1,2,3,5,6,7,10,14,15,21,30,35),repeat=2):
            g=gcd(l,lp)
            if (p-q)%g:continue
            for d,dp in product((11,13,17,19,23,29,31),repeat=2):
                r,s=d*l//g,dp*lp//g
                if gcd(p*s,q*r)!=1:continue
                period=g*r*s
                for b in (-2,2):
                    phase_num=(b*(p-q)//g)*pow(q*r,-1,p*s)%(p*s)
                    num=b+g*r*phase_num
                    assert num%p==0
                    v=(num//p)%period
                    assert (p*v-b)%(g*r)==0 and (q*v-b)%(g*s)==0
                    assert (p*v-b-g*r*phase_num)%(period*p)==0
                    checks+=1
                    shared+=int(g>1)
                    cross+=int(p==dp or q==d)
    assert shared>0 and cross>0
    # Every upper bound is affine on each side of m=1/2.  Verify
    # the extremal exponents in the two alternatives after (209).
    for delta in (F(1,100000),F(1,14)):
        for m in (F(1,2),F(4,7)-delta):
            u=2*m-1
            assert 2*(u+delta/4)<F(2,7)
            for r in (u+delta/4,F(2,7)):
                assert max(u-r,(3*u+r)/2-m,u+r-m,u+3*r/2-m,
                           u+(r-m)/2)<0
            assert 2*u-m/2+delta/4<=-13*delta/4
    print("Common exclusion checks",checks,"including",shared,
          "shared exclusions and",cross,"cross cases")


def ordered_cutoff_checks():
    """Check (214), (215), (223) against ordered factorization counts."""
    from functools import lru_cache
    @lru_cache(None)
    def divisors(n):
        return tuple(k for i in range(1,int(sqrt(n))+1) if n%i==0
                     for k in ((i,) if i*i==n else (i,n//i)))
    def at(n,f,g):
        return sum(f[i]*g[n//i] for i in divisors(n))
    total=powers=0
    for y,y0,z in [(11,40,3),(16,65,5),(23,112,7)]:
        # y^3 bounds the convolution degree, y0^2 the upper-cut second term.
        N=min(y**3,y0**2)-1
        small=[p for p in range(2,z) if len(divisors(p))==2]
        rough=[int(all(n%p for p in small)) for n in range(N+1)]
        def tables(cap):
            allowed=[int(rough[i] and 1<i<=cap) for i in range(N+1)]
            counts=[[0],[1]]
            inv=[0,1]
            logs=[F(0),F(0)]
            for n in range(2,N+1):
                c=[0]*(n.bit_length())
                for j in divisors(n):
                    if allowed[j]:
                        for i,freq in enumerate(counts[n//j]):
                            c[i+1]+=freq
                counts.append(c)
                inv.append(sum((-1)**i*v for i,v in enumerate(c)))
                logs.append(sum(F((-1)**(i+1)*v,i)
                                for i,v in enumerate(c) if i and v))
            return inv,logs
        f,g=tables(N)
        mid,gm=tables(y0)
        short,gs=tables(y)
        tail=[int(y<n<=y0)*rough[n] for n in range(N+1)]
        diff=[0]+[at(n,mid,tail) for n in range(1,N+1)]
        square=[0]+[at(n,diff,diff) for n in range(1,N+1)]
        mu2=[0]+[at(n,f,f) for n in range(1,N+1)]
        for n in range(1,N+1):
            assert gs[n]==gm[n]-diff[n]-F(square[n],2)
            assert short[n]==mid[n]+at(n,mid,diff)+at(n,mid,square)
            twice=first=0
            for h in divisors(n):
                if h<=y or not rough[h]:continue
                r=n//h
                first+=2*f[r]+sum(mu2[r//t]*rough[t] for t in divisors(r) if t>y)
                if h<=y0:
                    twice+=2*f[r]+sum((1+(t>y0))*mu2[r//t]*rough[t]
                                        for t in divisors(r) if t>y)
            assert first==2*(g[n]-gs[n])
            assert twice==2*(gm[n]-gs[n])
            total+=1
            powers+=int(rough[n] and any(i>1 and n%(i*i)==0 for i in divisors(n)))
    assert powers>0
    print("Ordered cutoffs:",total,"coefficient checks including",powers,"rough repeats")
    y=F(429,1000)
    x=1-y
    u=2*x-1
    assert 3*y>1 and x<F(4,7) and 2*x<F(8,7)
    assert 1-F(1,2)-y>F(6,100)
    assert 2*(u+F(1,10000))<F(2,7)
    assert (u-1)/2+F(3,7)<0 and u+F(1,7)-x/2<0
    assert F(7,2)*x-2+F(1,10000)==-F(14,10000)
    print("Two long slots: verified fixed slack with cutoff",float(y))


if __name__ == '__main__':
    check_margin()
    positive_margins()
    check_stopping_lists()
    upper_stops()
    discarded_triangle()
    long_progression_margin()
    common_cofactor_margin()
    reciprocal_range()
    switched_divisor_bounds()
    rough_logarithmic_bounds()
    two_factor_spectral_bounds()
    marked_pair_cost()
    for args in [(140,285,700),(150,281,500),(155,278,100)]:
        split_window_and_markers(*args)
    for args in [(180,264,759430),(190,262,883386),(195,261,974672),(196,261,999667)]:
        positive_projection(*args)
    projection_fifth()
    projection_fifth(3)
    changed_modulus_checks()
    multiplier_checks()
    common_exclusion_phase()
    ordered_cutoff_checks()
    shape_bound(21428,50)
    shape_bound(21600,25)
    cases = [(2,3,5,6), (1,1,3,4,5,8), (2,4,4,7,8,8), (3,5,7,7,8,9,9),
             (1,2,3,4,5,6,7,8), (6,6,6,6,6,6,6,6)]
    pairs = sum(check_prefixes(w,10) for w in cases)
    print(check_phases(), "phase checks and", pairs, "distinct ordered prefix pairs passed")
    print(sum(check_one_medium(w,10) for w in cases), "one-medium order and threshold cases passed")
    print("Rational margin, exponent constraints and medium-prime divisor sums passed")
