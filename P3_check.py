"""Exact identities and rational certificates for the P3 argument."""
from fractions import Fraction as F
from math import factorial, isqrt
from collections import Counter


def factor(n):
    f = Counter()
    for p in range(2, isqrt(n) + 1):
        while n % p == 0:
            f[p] += 1
            n //= p
    if n > 1:
        f[n] += 1
    return f


def check_crossing():
    checked = 0
    for n in range(6, 12001):
        f = factor(n)
        u = {1: 1}
        for p in f:
            u.update({p*d: -w for d, w in u.items()})
        for D in {2, 3, 7, max(2, isqrt(n)-1), isqrt(n)}:
            if D*D >= n:
                continue
            target = sum(w for d, w in u.items() if d <= D) if sum(f.values()) > 1 else 0
            for q, k in f.items():
                for j in range(1, k+1):
                    v = sum(w for d, w in u.items() if d <= D < q*d and d % q
                            and n % (q**j*d) == 0 and q**(j-1)*d*(n//(q**j*d)) >= D)
                    assert v == target, (n, D, q, j)
                    checked += 1
    print('Verified prime-power instances of (8)', checked)


def log_upper(x):
    # 2 atanh(t). The omitted coefficients are bounded by the first omitted one.
    t = (x-1)/(x+1)
    assert 0 <= t <= F(1, 3)
    return 2*(sum(t**(2*j+1)/(2*j+1) for j in range(7)) + t**15/(15*(1-t*t)))


def triple_upper(a, steps=4096):
    # Round each ordinate upwards before addition. Monotonicity is proved in P3.md.
    unit = 10**10
    total = 0
    for lo, hi, increasing in ((a, F(1, 4), True), (F(1, 4), F(1, 3), False)):
        step = (hi-lo)/steps
        ticks = 0
        for i in range(steps):
            s = lo + (i+int(increasing))*step
            value = 2*log_upper(1/(1-2*s) if increasing else (1-2*s)/s)/(s*(1-s))
            ticks += -((-value.numerator*unit)//value.denominator)
        total += step*ticks/unit
    return total


def check_constants():
    for t, claimed in ((154, 4), (155, 18), (160, 77), (175, 202), (200, 362)):
        a = F(t, 1000)
        i3 = triple_upper(a)
        v5 = (1-5*a)**4/(480*a**4*(1-4*a))
        c = 1-i3-3*v5
        assert c > F(claimed, 1000), (t, c)
        print('a =', a, 'upper I3', float(i3), 'upper V5', float(v5), 'margin >', F(claimed, 1000))


def check_selection():
    # The exponent arithmetic is in units of .001. Check all possible
    # previous product exponents and possible descending next primes.
    trials = 0
    for threshold, upper, steps in [(10, 200, 1), (160, 320, 2), (100, 200, 3)]:
        for previous in range(threshold):
            for current in range(1, 200):
                if previous and current > previous:
                    continue
                block = previous + current
                if block < threshold:
                    continue
                assert threshold <= block < upper
                trials += 1
        if steps >= 2:
            assert 502 - upper*(steps-1) >= threshold
    # Exact bounds for the change of cutoff and for (30).
    assert sum(F(45, 100)**k / factorial(k)
               for k in range(4)) > F(156, 100)
    assert F(145,100) < 3*F(488,1000)
    assert 1-F(63791,100000)-3*9*F(12,1000) > F(3808,100000)
    print('Verified exponent grid and bounds for (30)', trials)


def check_power_cutoff():
    y, u = F(4178,10000), F(82,1000)
    assert 1-3*log_upper((1-y)/y) > F(456,100000)
    assert 2*u < y and y+u < F(4999,10000)
    assert 1-u-2*y == F(824,10000) > u
    print('Verified (34) margin and stopping thresholds')
    y, u, theta = F(396,1000), F(103,1000), F(599,1000)
    assert 1-(2/theta-1)*log_upper((1-y)/y) > F(126,10000)
    assert 2*u < y and y+u < F(4999,10000)
    assert 1-u-2*y == F(105,1000) > u
    print('Verified (38) margin and stopping thresholds')


def check_projection():
    count = 0
    for n in range(2, 9001):
        f = factor(n)
        divs = {1: 1}
        for p in f:
            divs.update({p*d: -w for d,w in divs.items()})
        for y in (3, 5, 7, 11, 23):
            for D in (2, 9, isqrt(n), 101):
                val = 0
                for m, w in divs.items():
                    b = m
                    for p in f:
                        if p < y and m % p == 0:
                            b //= p
                    if b <= D:
                        val += w
                assert val == (min(f) >= y)*sum(w for d,w in divs.items() if d <= D)
                count += 1
    print('Verified instances of (27)', count)


def check_sieve_loss():
    n = 4096
    unit = 10**12
    rho = [unit]*(n+1)
    omega = [unit]*(n+1)
    total = n*unit
    for j in range(n+1,4*n+1):
        rho.append((total+j-1)//j)
        total += rho[-1]-rho[j-n]
    total = n*unit
    for j in range(n+1,5*n+1):
        if j>2*n:
            total += omega[j-n-1]+(unit+n-1)//n
        omega.append((total+j-1)//j)
    r, w = F(rho[-1],unit), F(omega[-1],unit)
    assert r < F(5,1000) and w < F(562,1000)
    hi = log_upper(F(2))
    lo = 2*sum(F(1,3)**(2*j+1)/(2*j+1) for j in range(7))
    bound = 10*(1-lo)*w*(3*hi-1)+2*(1+hi)*r*(3*hi+1)
    assert bound < F(1914,1000)
    assert F(38,1000)*17 < (1-hi**2)*F(14,11)
    # log(50) = 6 log(2) - log(32/25).
    assert F(1,2)+F(2,3)*F(22,7)**2+2*(1+6*hi-2*F(7,57)) < 17
    print('Upper bounds for rho(4), omega(5), sieve loss',float(r),float(w),float(bound))


def check_model_mass():
    n, unit = 65536, 2**48
    step = unit//n
    lo, hi = [unit]*(n+1), [unit]*(n+1)
    smin, smax = n*unit, n*unit
    for j in range(n+1, 10*n+1):
        if j > 2*n:
            smin += lo[j-n-1]-step
            smax += hi[j-n-1]+step
        lo.append(smin//j)
        hi.append((smax+j-1)//j)
    lower = F(min(lo[9*n:])-step,unit)
    upper = F(max(hi[9*n:])+step,unit)
    assert lower > F(5614,10000) and upper < F(5615,10000)
    assert F(lo[5*n],unit) > F(5614,10000)
    assert F(hi[5*n],unit) < F(5615,10000)
    cl = 2*sum(F(1,3)**(2*j+1)/(2*j+1) for j in range(7))
    ch = log_upper(F(2))
    mass = (1-ch)*(1+cl-10*upper+30*cl*lower)
    assert mass>F(2378,1000)
    assert F(805,1000)*mass>F(1914,1000)
    print('Buchstab range for u >= 9, lower reference',float(lower),float(upper),float(mass))


def check_buchstab_split():
    # The two-stage split in (45) for arbitrary ordered cutoffs.
    # Retain repeated least primes here via P^-(h) >= r.
    checked = 0
    for n in range(2,12001):
        fs = factor(n)
        for z,y in ((5,23),(7,53),(11,101)):
            # Integer comparison t^5 >= z^5/q avoids rounding z_q.
            rhs = int(min(fs)>=z)
            for q in fs:
                if z<=q<y:
                    rhs -= int(min(fs)**5*q>=z**5)
                    rhs += sum(1 for r in fs if r<q and r**5*q>=z**5
                               and all(p>=r or p==q for p in fs))
            assert rhs == int(min(fs)>=y), (n,z,y,rhs)
            checked += 1
    print('Verified Buchstab splits with moving cutoff', checked)


def check_rows():
    c = F(694,1000)
    err = (1+c)/(1-c)*F(5,1000)/5
    lo, hi = F(5614,10000), F(5615,10000)
    assert (lo-err)/hi>F(989,1000)
    assert (hi+err)/lo<F(1011,1000)
    bounds = []
    for k in range(1,10):
        h = sum(F(1,j) for j in range(1,k+1))
        s = max(F(33,1000), (F(k,2)-1)/(5*k-1))
        bounds.append(h/s)
    assert max(bounds)==F(154,3) < 52
    variance = F(184,1000)**2*(F(23789,10000)/F(307,1000))/52
    assert variance>F(5,1000)
    assert max(sum(F(1,j) for j in range(1,k+1))**2/k for k in range(1,10))==F(9,8)
    norm = F(9,8)*F(5615,10000)*(105+240*log_upper(F(2)))
    assert norm < F(171412,1000)
    down = ((F(23789,10000)-F(1914,1000))/F(307,1000))**2/F(171412,1000)
    assert down>F(1337,100000)
    # sqrt(.01337) > .11562; subtract .0005 in norm.
    assert F(11562,100000)**2<F(1337,100000)
    assert F(11512,100000)**2>F(1325,100000)
    print('Row coefficient upper bound and downward variance lower bound',float(norm),float(down))
    print('Mean bounds, maximum row weight limit, variance margin',
          float((lo-err)/hi),float((hi+err)/lo),max(bounds),float(variance))


def log_interval(x):
    assert x >= 1
    m = 0
    while x > 2:
        m += 1
        x /= 2
    def lower(v):
        t=(v-1)/(v+1)
        return 2*sum(t**(2*j+1)/(2*j+1) for j in range(7))
    return m*lower(F(2))+lower(x), m*log_upper(F(2))+log_upper(x)


def check_positive_count():
    n = 65536
    unit = 2**48
    rho = [unit]*(n+1)
    total = n*unit
    for j in range(n+1,6*n+1):
        rho.append((total+j-1)//j)
        total += rho[-1]-rho[j-n]
    r6 = F(rho[-1],unit)
    assert r6 < F(2,100000)
    lo, hi = log_interval(F(2))
    mlo = F(23789,10000)/(1-lo)
    mhi = 1+hi+F(5615,10000)*(30*hi-10)
    assert mhi < F(78,10)
    q1 = 10*F(5615,10000)*(3*hi-1)
    err = F(1,100)*(1+3*hi)
    for n, goal in ((490,275),(495,367),(499,439)):
        b = F(n,1000)
        elo, ehi = log_interval((1-b)/b)
        g = 1-hi + 2*elo
        i = 2*log_interval(F(12))[1]+4*log_interval(b/(1-2*b))[1]
        loss = r6*(i+2)
        bound = g*(mlo-q1)-8*ehi-(1+hi)*err-2*mhi*loss
        print("Positive-pair margin for",float(b),float(bound))
        assert bound > F(goal,1000)


def check_row_projection():
    b = F(499,1000)
    clo, chi = log_interval(F(2))
    elo, ehi = log_interval((1-b)/b)
    i = 2*log_interval(F(12))[1]+4*log_interval(b/(1-2*b))[1]
    err = F(2,100000)*(i+2)
    assert err < F(59,100000)
    K = 1-clo+2*ehi+2*err
    lo = (1+elo)*F(5604,5615)
    hi = (chi-elo)*F(5625,5614)
    v = F(5615,10000)*(F(967,1000)-F(2,3))/F(33,1000)
    ub = v*(K**2*(1-lo/4)+(2*K+4)*hi)
    lb = F(439,1000)**2/F(171412,1000)
    assert ub < F(1674,100) and lb > F(112,100000)
    print('Positive row projection tolerance, upper and required gap',float(err),float(ub),float(lb))


def check_second_projection():
    # Exact changes of sign in (60). Use integer seventh powers for moving cutoffs.
    configurations = 0
    classes = [0,0,0,0]
    for n in range(3, 30001, 2):
        fs=factor(n)
        if max(fs.values())>1:
            continue
        small = min(fs)
        for D in (29,125,1297,50000):
            for y in (7,11,17):
                if y**7 <= D or (small>=y and len(fs)>=3):
                    continue
                for b in (y+1, 2*y, 3*y):
                    # Include only the regime where every composite has least factor < b
                    # or both factors >= b, and n itself exceeds b.
                    if n<=b:
                        continue
                    V = Q = 0
                    for p in fs:
                        if p**7<D or p>=b:
                            continue
                        w = 1+(p>=y)
                        if small**7*p>=D:
                            Q+=w
                        for r in fs:
                            if r**7*p<D or r>=p:
                                continue
                            if all(q>r for q in fs if q!=r and q!=p):
                                V+=w
                    Q -= int(small**7>=D)
                    P = int(len(fs)==1)
                    H = int(len(fs)==2 and small>=y)
                    E = int(len(fs)==2 and small>=b)
                    assert V-Q==P-H+2*E,(n,D,y,b,V,Q,P,H,E)
                    classes[0 if P else 1 if E else 2 if H else 3]+=1
                    configurations+=1
    assert min(classes)>0
    print('Second projection exact cases by class',configurations,classes)
    for K in (F(1,4),F(1,3),F(2,5)):
        for i in range(257):
            for j in range(257-i):
                u, v = F(i,64), F(j,64)
                assert max(0,K-u+v)**2 <= K*K*(1-u/4)+(2*K+4)*v


def check_mixed_error():
    b = F(499,1000)
    n,unit = 65536, 2**55
    r=[unit]*(n+1)
    total=n*unit
    for j in range(n+1,10*n+1):
        r.append((total+j-1)//j)
        total += r[-1]-r[j-n]
    i = 2*log_interval(F(20))[1]+4*log_interval(b/(1-2*b))[1]
    assert 11*F(5615,10000)*(i-2)<162
    eps = F(r[-1],unit)*(i+2)
    assert eps < F(85,10**11)
    one = F(512,100)*eps*(162+4+eps)
    two = F(512,100)*eps*(324+eps)
    assert one<F(8,10**7) and two<F(15,10**7)
    lo, hi = log_interval(F(2))
    elo, ehi = log_interval((1-b)/b)
    mlo = F(23789,10000)/(1-lo)
    q1 = 10*F(5615,10000)*(3*hi-1)
    err = F(1,100)*(1+3*hi)
    g = 1-hi+2*elo
    gap = g*(mlo-q1)-8*ehi-(1+hi)*err-F(78,10)*eps
    v = F(448,1000)**2/F(171412,1000)
    assert gap>F(448,1000) and v>F(117,100000)
    print('Two mixed costs, positive margin, quadratic threshold',
          float(one),float(two),float(gap),float(v))


def check_unbalanced():
    a=F(333,2000)
    d=F(1,10**7)
    t=F(50003,100000)
    fouvry=(2*t-F(5,1000),3*a+t,F(3,2)*(a+t),F(6,5)*a+F(8,5)*t)
    assert max(fouvry) < 1-F(1,10000)
    assert F(53,105)-F(1,1000)>t
    print('Largest exponent in C.3',float(max(fouvry)))
    i3=triple_upper(a)
    v5=(1-5*a)**4/(480*a**4*(1-4*a))
    strip=sum((2**k-2)*(1-k*a)**(k-2)/(a**k*factorial(k)*factorial(k-2))
              for k in range(2,7))*d
    top=F(11,25)
    steps=4096
    scale=10**10
    ticks=0
    dz=(top-2*a)/steps
    for j in range(steps):
        left=2*a+j*dz
        upper=15*(top-left)/left*log_upper((left+dz-a)/a)
        ticks+=-((-upper.numerator*scale)//upper.denominator)
    # Buchstab bound on u>=2 from the maximum on [2,3].
    assert 1+log_upper(F(100,57)) < F(57,100)*(1+F(100,57))
    corr=dz*ticks*F(57,100)/a/scale
    single=F(57,100)/a*log_interval(F(49,100)/a)[1]/500
    ref=1-i3-v5/3-strip-corr-single
    margin=F(4,500)*(log_interval((F(1,2)-a)/a)[0]-log_upper(F(51,49)))-4*log_upper((F(1,2)+d)/(F(1,2)-d))
    print('Triple, rank 5 loss, boundary, pair and single costs',
          *[float(v) for v in (i3,v5/3,strip,corr,single)])
    print('Reference lower, signed margin',float(ref),float(margin))
    assert ref>F(5019,10**6) and margin>F(5235,10**6)
    Jneg = 1-F(5019,10**6)+log_upper((F(1,2)+d)/(F(1,2)-d))
    assert Jneg<F(994982,10**6) and 4*Jneg<F(398,100)
    # New signed comparison, using Wu at the limit of the admissible levels.
    b=F(27,1000)
    assert 16*(1-b+7*b)<40
    z=(1-5*a)/a
    v5p=v5*(1-z*z/(3*(1+z+F(2,5)*z*z)))
    v5m=F(5,3)*v5*((F(2,3)-4*a)/(1-5*a))**4
    assert v5p<F(5495,10**6) and v5m<F(3,10**12)
    u=F(7,2)
    s=F(4,7)/a
    assert 3<s<4
    rl=u*log_interval(s-1)[0]
    ru=u*(1+(s-3)**2/4)
    assert rl>F(31105,10000) and ru<F(36633,10000)
    ref=1-i3-v5m-strip-b*F(57,100)/a
    margin=b*rl-u*(v5p+strip)
    loss=u*(i3+v5m+strip)+b*ru
    print('Rank five plus and minus, rough lower and upper',
          *[float(v) for v in (v5p,v5m,rl,ru)])
    print('Modified reference lower, signed margin, separate loss',
          float(ref),float(margin),float(loss))
    assert ref>F(6515,10**5) and margin>F(6468,10**5) and loss<F(30474,10**4)


def check_triple_deletion():
    a,b,c,d,e,f=map(lambda v:F(v,10),range(1,7))
    r=F(3,20)
    cap=F(9,50)
    lo,hi=log_interval(F(3,2))
    i,j=log_interval(F(4,3))
    k,l=log_interval(F(8,3))
    h0,h1=lo+5*i-l,hi+5*j-k

    def enclose(small, ceiling, n=2048):
        # Exact log bounds for each endpoint of the two variable-length slices.
        scale=10**11
        def logs(z):
            x=max(small,a+z)
            return log_interval(b*(f+z-x)/(x*(d+z))),log_interval((d-z)/b)
        def floor(y):
            return y.numerator//y.denominator
        lower=upper=0
        left=F(0)
        ((_,u1),(_,u2))=logs(left)
        for i in range(1,n+1):
            right=a*i/n
            ((v1,w1),(v2,w2))=logs(right)
            low=v1/((d-left)*(f+left))+v2/((d+right)*(f-right))
            high=u1/((d-right)*(f+right))+u2/((d+left)*(f-left))
            lower+=floor(scale*low*min(5*left,ceiling))
            upper-=(floor(-scale*high*min(5*right,ceiling)))
            left,u1,u2=right,w1,w2
        return a*lower/n/scale,a*upper/n/scale

    d0,d1=enclose(a,F(1))
    e0,e1=enclose(r,cap)
    rplus=F(7,2)*(1+(F(4,7)/r-3)**2/4)
    reference=(1+h0-d1)*(1-h1-e1)
    loss=(1-cap)*F(7,2)*(d1-e0)+cap*rplus*d1
    print('Semiprime, triple, restricted triple masses',
          *[float(v) for v in (h0,h1,d0,d1,e0,e1)])
    print('Joint sieve loss, reference lower, discrepancy margin',
          float(loss),float(reference),float(reference-loss))
    assert F(86304,100000)<h0<h1<F(86305,100000)
    assert F(8014,100000)<d0<d1<F(8031,100000)
    assert F(4925,100000)<e0<e1<F(4933,100000)
    assert loss<F(148,1000) and reference>F(1562,10000)
    assert (1+h1-d0)*(1-h0-e0)<F(1565,10000)
    assert reference-loss>F(824,100000)
    # (194): exact integral majorants on the two signed four-prime regions.
    u,s=F(5,8),F(7,10)
    minimum=(1-u)*(u/3)**3
    for vertex in ((s/3,s/3,s/3),(u/3,u/3,s-2*u/3),
                   ((2*u-s)/3,(2*s-u)/3,(2*s-u)/3)):
        assert sum(vertex)==s
        assert (1-s)*vertex[0]*vertex[1]*vertex[2]>=minimum
    plus=10*(s-u)**4/(72*minimum)
    minus=10*a**4/(288*b*b*c*c)
    removed=F(7,2)*plus+F(37,10)*minus
    assert plus==F(1296,10**6) and minus<F(965,10**6)
    assert 0<1-h1-e1<1-h0-e0<F(9,100)
    assert (1-cap)*F(7,2)+cap*rplus+F(9,100)<F(37,10)
    assert removed<F(8106,10**6) and reference-loss-removed>F(135,10**6)
    print('Four-factor deletion, remaining discrepancy',
          float(removed),float(reference-loss-removed))
    # Both signs of the additional rank-four term in (230).
    from math import prod
    z0=F(0)
    for first,mark in [((14,14,14,18),0),((10,15,15,20),F(1,6))]:
        vertices=[first,(12,12,18,18),(12,15,15,18),(12,12,12,24)]
        for pt in vertices:
            assert sum(pt)==60 and list(pt)==sorted(pt)
            assert 3*pt[0]+2*pt[1]>=60
        inv=[F(60**4,prod(vtx)) for vtx in vertices]
        # Actual three-coordinate volumes of both ordered simplices.
        u,v,w=[tuple(c-t for c,t in zip(pt[:3],first[:3]))
               for pt in vertices[1:]]
        det=sum(u[i]*(v[(i+1)%3]*w[(i+2)%3]-v[(i+2)%3]*w[(i+1)%3])
                for i in range(3))
        assert F(abs(det),6*60**3)==F(1,36000)
        z0+=((1+mark)*sum(inv)+mark*inv[0]+inv[-1])/(20*36000)
    assert z0<F(4345,10**6)
    cap=F(1,5)
    cut=F(4,25)
    neg_lower=10*(a**4-(a-cap/5)**4)/(288*F(1,4)**4)
    e_new,e_up=enclose(cut,cap)
    def linear_sieve_upper(x):
        v=max(F(0),F(4,7)/x-3)
        return F(7,2)*(1+v**2/4-v**3/6+5*v**4/48-v**5/15+2*v**6/45)
    r0=linear_sieve_upper(cut)
    n=256
    ramp=cap*r0+(1-cap)*sum(linear_sieve_upper(cut+(cap+(1-cap)*i/n)/25)
                              for i in range(n))/n
    assert r0<F(3707,1000) and ramp<F(3563,1000)
    k_hi=h1+z0
    t_hi=d1+minus
    e_lo=e_new+neg_lower
    assert e_up+minus<1-k_hi and 1+k_hi<ramp-cap*r0
    rem=(1+k_hi-t_hi)*(1-k_hi-e_lo)-ramp*(t_hi-e_lo)-cap*r0*e_lo
    print('Two-sided deletion, ramp, signed margin',
          *[float(v) for v in (z0,neg_lower,e_new,e_up,k_hi,t_hi,e_lo,r0,ramp,rem)])
    assert rem>F(3569,10**7)
    # Coefficients of the polynomial derivative times the denominator 2+x.
    poly=[0,0,F(1,4),-F(1,6),F(5,48),-F(1,15),F(2,45)]
    deriv=[i*poly[i] for i in range(1,len(poly))]
    assert [2*h+k for h,k in zip(deriv+[0],[0]+deriv)]==[
        0,1,-F(1,2),F(1,3),-F(1,4),F(1,5),F(4,15)]
    assert F(7,2)*(h1+d1+e1)<F(34747,10000)
    assert F(95,100)*F(1561,10000)>F(1481,10000)
    # Exact balanced-triple deficit on both pieces and unbalanced cancellation.
    unit=600
    cases=0
    def c5(i):
        return max(0,min(unit,5*i-unit))
    for i in range(1,unit//3+1):
        for j in range(i,(unit-i)//2+1):
            k=unit-i-j
            if k==unit//2:
                continue
            triple=(i,j,k)
            weight=unit-sum(unit-c5(t) for t in triple if 2*t<unit)
            if 2*k>unit:
                weight+=unit-c5(i)-c5(j)
                assert weight==0
            else:
                z=k-max(2*unit//5,3*unit//5-i)
                assert weight==-5*max(z,0)
                if weight:
                    assert unit//10<i<3*unit//10
            cases+=1
    print('Ordered triple cells checked',cases)


def check_residue_split():
    u,v,k,sigma=F(1,4),F(1,3),F(1,30),F(1,240)
    assert (1-u)/2-(v+k+sigma)==F(1,240)
    assert (1-v)/2-(u+k+sigma)==F(11,240)
    assert 1-u-v-k==F(23,60) and 1-u-2*v-k==F(1,20)
    total=0
    for q,r,ell in [(7,11,13),(19,17,23),(13,23,17)]:
        for sign in (2,-2):
            h0=(-sign*pow(q,-1,r))%r
            k0=(q*h0+sign)//r
            excluded=[]
            for j in range(ell):
                h,k=h0+r*j,k0+q*j
                assert q*h+sign==r*k
                if (h*k)%ell==0:
                    excluded.append(j)
                for p in (2,3,5):
                    roots=[i for i in range(p) if
                           (h+r*ell*i)*(k+q*ell*i)%p==0]
                    assert len(roots)==(1 if p==2 else 2)
                    total+=1
            assert len(excluded)==2
    print('Auxiliary progression local checks',total)


def check_short_lists():
    # Parseval in (103), grouping the nonzero frequencies by reduced denominator.
    def mu(n):
        f=factor(n)
        return 0 if any(i>1 for i in f.values()) else (-1)**len(f)
    for m in range(2,28):
        w=[(j*j+3*m*j+5)%17-8 for j in range(33)]
        numerator=m*sum(sum(w[i::m])**2 for i in range(m))-sum(w)**2
        # The integral Ramanujan sum replaces roots of unity exactly.
        ram=[sum(k*mu(d//k) for d in range(2,m+1) if m%d==0
                 for k in range(1,d+1) if d%k==0 and t%k==0)
             for t in range(len(w))]
        assert numerator==sum(x*y*ram[abs(i-j)] for i,x in enumerate(w)
                              for j,y in enumerate(w))
    tested=0
    for q,r,ell in [(7,11,13),(19,17,23),(13,23,17)]:
        for sign in (-2,2):
            h0=(-sign*pow(q,-1,r))%r
            k0=(q*h0+sign)//r
            for j in range(ell):
                for m in (17,31,35):
                    for t in (-3,-2,-1,0,1,2,3):
                        i=5*m+1
                        h=h0+r*(j+ell*i)
                        k=k0+q*(j+ell*(i+m*t))
                        assert r*k-q*h==sign+q*r*ell*m*t
                        tested+=1
    print('Exact Parseval and cross-difference tests',26,tested)


def check_prime_displacements():
    from math import gcd,prod
    checked=0
    for d in range(1,181):
        primes=factor(d)
        if any(k!=1 for k in primes.values()):
            continue
        allowed=[a for a in range(d) if gcd((6*a+5)*(6*a+7),d)==1]
        size=prod(p if p<=3 else p-2 for p in primes)
        assert len(allowed)==size
        local=prod(F(0) if p<=3 else -F(2,(p-1)*(p-2)) for p in primes)
        ram=[prod((p-1 if t%p==0 else -1) for p in primes) for t in range(d)]
        for a in allowed:
            total=sum(ram[(a-b)%d] for b in allowed)
            assert F((-1)**len(primes)*total,size*prod(p-1 for p in primes))==local
            checked+=1
    # Integer weights on prime differences test the orientation and factor two.
    N=65
    w=[(i*i+2*i+4)%9 for i in range(N)]
    f=[(i**2+1)%7-4 for i in range(N)]
    g=[(i**3+3)%13-6 for i in range(N)]
    left=right=0
    for i in range(N):
        for j in range(N):
            p=abs(i-j)
            if p<2 or sum(factor(p).values())!=1:
                continue
            a=w[i]*w[j]*(2*p+1)
            left+=a*(f[i]-f[j])*(g[i]-g[j])
            right+=a*(f[j]*g[j]-f[i]*g[j])
    assert left==2*right and left!=0
    assert F(7,3000)-F(1,10000)>F(22,10000)
    print('Allowed residue tests and prime-difference symmetry',checked,left)


def check_determinant_differences():
    from math import gcd,prod
    def phi(n):
        return prod((p-1)*p**(v-1) for p,v in factor(n).items())
    def mob(n):
        f=factor(n)
        return 0 if any(k>1 for k in f.values()) else (-1)**len(f)
    # Check the coefficient in (118) including denominators that divide d.
    fourier=0
    for d in range(1,25):
        for h in range(1,70):
            s=h//gcd(d,h)
            lifts=sum(F(mob(j),d*phi(j))
                      for j in range(1,35) if (d*j)%h==0 and gcd(d*j//h,j)==1)
            assert lifts==(F(mob(s),d*phi(s)) if s<=34 else 0)
            fourier+=1
    for p in (2,3,5,7,11,13,17,19):
        for power in range(1,8):
            # All valuations at least power give the same coefficient 1.
            moment=sum(F(p-1,p**(i+1))*F(mob(p**(power-i)),phi(p**(power-i)))
                       for i in range(power))+F(1,p**power)
            assert moment==0
    determinants=roots=0
    for m,q,a,c in [(11,13,6,12),(13,17,12,6),(17,23,6,6)]:
        for p,l in [(7,19),(11,29),(17,41)]:
            if p==m:continue
            for s in (-2,2):
                t=a*p
                qp=q+m*t
                for i in range(1,100):
                    y=(-s*pow(q,-1,m))%m+m*i
                    yp=y+m*c*l
                    n=(q*y+s)//m
                    u=n+t*y
                    v=n+c*l*q
                    z=n+t*y+c*l*q+m*t*c*l
                    assert m*n==q*y+s and m*u==qp*y+s
                    assert m*v==q*yp+s and m*z==qp*yp+s
                    assert n*z-u*v==s*a*c*p*l
                    assert qp*n-q*u==s*t
                    assert q*z-qp*n==c*l*q*qp-s*t
                    assert qp*v-q*u==c*l*q*qp+s*t
                    determinants+=1
                for r in range(2,150):
                    if sum(factor(r).values())!=1 or (m*q*qp)%r==0:continue
                    nu=1 if r==2 else 2 if t%r==0 else 3
                    ordinary=sum(y*(q*y+s)*(qp*y+s)%r!=0 for y in range(r))
                    shifted=sum((m*n-s)*(qp*n-s*t)%r!=0 for n in range(1,r))
                    assert ordinary==shifted==r-nu
                    assert F(shifted,r-1)*F(r,r-1)==F(ordinary,r)*F(r,r-1)**2
                    roots+=1
    print('Lifted Fourier coefficients, determinant identities, local tests',
          fourier,determinants,roots)


def check_gram_and_blocks():
    from itertools import product
    def transpose(x):
        return list(zip(*x))
    def gram(x,y):
        return [[sum(a*b for a,b in zip(s,t)) for t in y] for s in x]
    def dot(x,y):
        return sum(a*b for s,t in zip(x,y) for a,b in zip(s,t))
    def square(x):
        return dot(x,x)
    def plus(*items):
        return [[sum(cols) for cols in zip(*rows)] for rows in zip(*items)]
    checked=0
    for seed in range(1,161):
        h,k=2+seed%4,2+seed%3
        b=[[((i+3)*(j+1)*seed)%9-4 for j in range(k)] for i in range(h)]
        c=[[(seed+i+2*j)%3 for j in range(k)] for i in range(h)]
        a=plus(b,c)
        bb,cc,bc=gram(b,b),gram(c,c),gram(b,c)
        assert gram(a,a)==plus(bb,cc,bc,transpose(bc))
        assert dot(bb,cc)==square(gram(transpose(b),transpose(c)))
        assert square(plus(bb,cc))>=square(bb)+square(cc)
        assert square(bb)==sum(b[i][j]*b[r][j]*b[i][s]*b[r][s]
                               for i,r in product(range(h),repeat=2)
                               for j,s in product(range(k),repeat=2))
        checked+=1
    patterns=Counter()
    for block in range(2,8):
        v=[(j*j+7*j+block)%11-5 for j in range(23)]
        starts=range(1-block,len(v))
        f=lambda i: v[i] if 0<=i<len(v) else 0
        assert sum(sum(f(u+i) for i in range(block))**2 for u in starts)==sum(
            x*y*max(block-abs(i-j),0) for i,x in enumerate(v) for j,y in enumerate(v))
        k=[[((i-j)**2%7-2 if i!=j else 0) for j in range(block)] for i in range(block)]
        weights=[1+(i*i+block)%3 for i in range(block)]
        a=[[x*w for w,x in zip(weights,row)] for row in k]
        a2=gram(a,transpose(a))
        total=0
        for i,j,r,s in product(range(block),repeat=4):
            val=a[i][j]*a[j][r]*a[r][s]*a[s][i]
            if val:
                assert len({i,j,r,s})==4-(i==r)-(j==s)
                patterns[len({i,j,r,s})]+=1
            total+=val
        assert total==dot(a2,transpose(a2)) and total>=0
    # Ratios after dividing the repeated-position terms by (J mu)^4.
    assert 2-3<=-F(1,8) and 3-2*3<=-F(1,8)
    assert 4*F(3,5)<3 and 2*F(9,16)-1==F(1,8)
    print('Gram identities, nonzero fourth-moment patterns',checked,dict(patterns))


def check_root_collisions():
    from itertools import combinations
    tested=0
    for m,y,s in [(11,13,2),(13,19,-2),(17,23,2),(23,29,-2)]:
        q=-s*pow(y,-1,m)%m
        n=(q*y+s)//m
        for p in range(5,200):
            if sum(factor(p).values())!=1 or m*y%p==0:
                continue
            def roots(i):
                return {(-q*pow(m,-1,p)-i)%p,(-n*pow(y,-1,p)-i)%p}
            for i,j in combinations(range(12),2):
                t=j-i
                assert len(roots(i))==2
                assert bool(roots(i)&roots(j))==(t*(m*y*t-s)*(m*y*t+s)%p==0)
                tested+=1
    print('Short-window collision conditions',tested)


def check_prime_frequency_transfer():
    from math import pi
    from cmath import exp
    # The overlap factor in (140) and (142), including the prime dual test.
    matches=dual=0
    for j,p in [(13,59),(21,89),(28,127),(44,179)]:
        phase=[exp(2j*pi*t/p) for t in range(p)]
        for seed in range(1,5):
            values=[((i*i+5*i+seed)%9)-4 for i in range(j+8)]
            windows=[values[max(0,u):min(len(values),u+j)] for u in range(1-j,len(values))]
            coeff=[]
            for k in range(p):
                z=sum(abs(sum(x*phase[(k*i)%p] for i,x in enumerate(w)))**2
                      for w in windows)
                coeff.append(z/(j*p))
            raw=[]
            for t in range(j):
                raw.append(F(j-t,j)*sum(x*y for x,y in zip(values,values[t:])))
                z=sum(x*phase[(k*t)%p] for k,x in enumerate(coeff))
                assert abs(z-float(raw[-1]))<1e-8
                matches+=1
            a=6
            signs={u:(-1)**i*(i+1) for i,u in enumerate((2,3,5,7)) if a*u<j}
            kernel=[sum(c*(phase[k*a*u%p]+phase[-k*a*u%p])/2
                        for u,c in signs.items()) for k in range(p)]
            assert abs(sum(x*y for x,y in zip(coeff,kernel))-
                       float(sum(c*raw[a*u] for u,c in signs.items())))<1e-8
            dual+=1
    # Upper exponents from thresholding the cubic restriction bound in (144).
    assert 3*F(1,4)<F(3,2)
    assert F(1,4)/4==F(1,16) and F(1,12)/3==F(1,36)
    print('Sliding Fourier identities and even prime kernels',matches,dual)


def check_local_spectrum():
    from math import prod
    # Taking all classes of the prime grid for the reference in (142).
    tested=0
    for m in (5,7,11,13):
        f=[(i*i+2*i+3)%11 for i in range(200)]
        for t in range(13):
            grid=sum(sum(x*y for x,y in zip(f[c::m],f[c+m*t::m])) for c in range(m))
            assert grid==sum(x*y for x,y in zip(f,f[m*t:]))
            tested+=1
    # The positive combination of translates (155), including its zero value.
    primes=(5,7,11,13,17,19)
    count=0
    for stop in range(1,len(primes)+1):
        r=primes[:stop]
        constant=F(9,2)*prod(F(p**2*(p-3),(p-1)**3) for p in r)
        coefficients={1:F(1)}
        for p in r:
            coefficients.update({p*d:x/(p-3) for d,x in coefficients.items()})
        for t in range(-180,181):
            exact=prod(F(p**2*(p-(1 if p==2 else 2 if t%p==0 else 3)),
                         (p-1)**3) for p in (2,3)+r)
            assert constant*sum(x for d,x in coefficients.items() if t%(3*d)==0)==exact
            count+=1
    print('Reference class sums and local Fourier multipliers',tested,count)


def check_full_variance():
    from math import gcd
    checks=0
    # The unit-class permutation used with every divisor in (162).
    for m in (5,7,11):
        for d in range(1,27,2):
            modulus=m*d
            units={n for n in range(modulus) if gcd(n,modulus)==1}
            for s in (-2,2):
                classes={(-s*pow(y,-1,modulus))%modulus for y in units}
                assert classes==units
                for y in units:
                    q=(-s*pow(y,-1,modulus))%modulus
                    assert (q*y+s)%m==0 and ((q*y+s)//m)%d==0
                    checks+=1
    print('Unit-class tests on full rows',checks)


def check_shared_multiplier():
    from itertools import combinations
    # The first-moment and variance margins in (169)–(176).
    r=F(1,factorial(9))
    eps=2*r/(5-r)
    h=F(4611,1000)
    err=2*h*F(5616,1000)*eps
    assert err<F(58,10**6)
    assert F(70425,10**6)-err>F(7035,10**5)
    v1=F(7035,10**5)**2/h
    v2=F(7030,10**5)**2/h
    assert v1>F(1073,10**6) and v2>F(107,10**5)
    assert F(6,1000)/6<F(105,10**5)
    # Ordered squarefree exponent lists. Units in the next loop are 1/1000.
    tests=removed=surviving=0
    coords=(2,15,35,65,81,99,100,107,120,147,165,199,245,290,330)
    for x in (100,151,230,279,301,332,370,402,470,499):
        bound=min(2*x,995-x)
        assert 2*bound+4<=2*(1000-x)-6
        for rank in range(1,7):
            for labels in combinations(coords,rank):
                if sum(labels)>1000:continue
                chosen=[q for q in labels if 100<=q and 2*q<bound]
                least_mark=int(labels[0] in chosen)
                raw=excess=0
                for q in chosen:
                    small=[l for l in labels if l<q and 2*(q+2*l)<=bound]
                    for r,t in combinations(small,2):
                        assert 2*(q+r+t)<=bound
                    u=len(small)
                    weight=1-u+u*(u-1)//2
                    assert weight>=0 and (weight==0)==(u in (1,2))
                    raw+=weight
                    if q==labels[0]:
                        assert weight==1
                        continue
                    if not weight:
                        removed+=1
                        continue
                    if u:
                        assert u>=3 and q+sum(small[:3])<450
                    else:
                        assert all(2*(q+2*l)>bound for l in labels if l<q)
                    excess+=weight
                    surviving+=1
                assert raw-least_mark==excess
                tests+=1
    print('First-moment loss and variance margins',float(err),float(v1),float(v2))
    print('Integer label tests, removed and surviving marks',tests,removed,surviving)


def check_half_power_transfer():
    from math import gcd
    v=F(995,1000)
    d=F(1,100000)
    t=F(166,1000)
    assert F(1,2)-d-v/3>t
    assert (F(1,2)-d-t)/2>t
    assert (1-2*t)/3>t
    assert F(3515,100000)**2/F(4611,1000)>F(267,10**6)
    assert F(15,10000)/6<F(26,100000)
    # Joint admissible classes, and the local change when a prime divides the gap.
    cases=0
    for r in (3,5,7,11,13,17,19,23):
        for p in range(1,r):
            for q in range(1,r):
                for e in (-2,2):
                    allowed=sum(gcd((p*x+e)*(q*x+e),r)==1 for x in range(1,r))
                    ratio=F(allowed*(r-1),(r-2)**2)
                    assert ratio==(1+F(1,r-2) if p==q else 1-F(1,(r-2)**2))
                    cases+=1
    def partitions(total,low=1):
        if total==0:
            yield ()
        for x in range(low,total+1):
            if total==x or total>2*x:
                for other in partitions(total-x,x+1):
                    yield (x,)+other
    # Distinct exponents in multiples of 1/72. A full subset sum must vanish.
    unit=72
    tested=plus=minus=0
    for factors in partitions(unit):
        poly={0:1}
        for i,q in enumerate(factors):
            if 10*q>=unit and 3000*q<995*unit:
                h=sum(weight for a,weight in poly.items() if 2*(a+q)<unit)
                if i==0:
                    assert h==1
                elif h:
                    assert 2*sum(factors[:i+1])>=unit
                    assert 2*factors[-1]<=unit
                    groups=[0,0,0]
                    for x in reversed(factors):
                        groups[groups.index(min(groups))]+=x
                    assert min(groups)>t*unit and max(groups)<=unit//2
                    plus+=h>0
                    minus+=h<0
                tested+=1
            new=Counter(poly)
            for a,weight in poly.items():
                new[a+q]-=weight
            poly=new
    assert plus and minus
    print('Joint class tests, half-power labels and surviving signs',cases,tested,plus,minus)


def check_conditional_marks():
    from itertools import combinations_with_replacement
    from math import gcd
    # The signs and envelopes in (195), including both possible pair patterns.
    unit=240
    count=0
    for a,b,c in combinations_with_replacement(range(42,unit//2),3):
        d=unit-a-b-c
        if d<c or 2*a+b<5*unit//8:continue
        labels=(a,b,c,d)
        marks=[max(0,min(unit,5*t-unit)) for t in labels]
        pairs=[(i,j) for i in range(4) for j in range(i+1,4)]
        if any(2*(labels[i]+labels[j])==unit for i,j in pairs):continue
        z=sum(marks)-sum(marks[i]+marks[j] for i,j in pairs
                         if 2*(labels[i]+labels[j])<unit)
        assert z==(-2*marks[0] if 2*(a+d)<unit else 2*marks[3]-sum(marks))
        assert z>=-10*max(0,min(a-unit//5,3*unit//10-d))
        assert z<=10*max(0,d-3*unit//10)
        count+=1
    # Exponent budgets for the large sieve and the true progression lengths.
    x,q,d=F(1,3),F(5,24),F(45,100)
    assert 1-x-2*q==F(1,4)
    assert 1-x-3*q==F(1,24)>F(1,100)
    assert 1-x-F(5,8)==F(1,24)
    assert 2*d<F(91,100) and d+2*q<F(91,100)
    # For the stronger two-sided selection, include the new upper envelope
    # and the exact negative part even where the star-shaped case occurs.
    balanced=0
    for a,b,c in combinations_with_replacement(range(unit//7,unit//2+1),3):
        d=unit-a-b-c
        if d<c or 3*a+2*b<unit:continue
        if any(2*(a+t)==unit for t in (b,c,d)):continue
        marks=[max(0,min(unit,5*t-unit)) for t in (a,b,c,d)]
        z=-2*marks[0] if 2*(a+d)<unit else 2*marks[-1]-sum(marks)
        assert max(0,-z)==max(0,min(10*a-2*unit,3*unit-10*d))
        assert max(0,z)<=max(0,min(unit,25*a-4*unit))
        assert max(0,z)==(0 if 2*(a+d)<unit else
                          max(0,10*d-3*unit) if 5*a>=unit else 10*d+5*a-4*unit)
        balanced+=1
    print('Two-sided deletion shapes',balanced)
    # Centering identities (201) and (215) on finite contingency tables.
    tables=0
    for n in range(1,15):
        for left in range(n+1):
            for right in range(n+1):
                for both in range(max(0,left+right-n),min(left,right)+1):
                    c1,c2=F(n+left,2*n+1),F(right,2*n+3)
                    lhs=both-c1*right-c2*left+c1*c2*n
                    rhs=both-F(left*right,n)+(left-c1*n)*(F(right,n)-c2)
                    assert lhs==rhs
                    tables+=1
    residue_tests=0
    for w,d0,p,l in [(15,11*13,19,17),(21,11,13,19),(35,17*19,23,13)]:
        for e in (2,-2):
            z=2*w*d0
            m0=(-e*pow(p,-1,d0))%d0
            seen=set()
            for pp in range(p+1,p+3*l+1):
                if gcd(pp,l)>1:continue
                cls=((-e*pow(pp,-1,l)-m0)*pow(z,-1,l))%l
                m=m0+z*cls
                assert (m*p+e)%d0==0 and (m*pp+e)%l==0
                assert (cls in seen)==(pp>p+l)
                seen.add(cls)
                residue_tests+=1
    print('Discarded four-factor shapes, covariance tables, moving residues',
          count,tables,residue_tests)


def check_rough_cofactors():
    from math import gcd
    from itertools import product
    x,q,d,z=F(1,3),F(5,24),F(45,100),F(1,24)
    assert F(5,8)+z+x==1 and q+z==F(1,4)
    assert d+2*(q+z)==F(95,100)<F(96,100)
    assert 2*(d+F(2,1000))==F(904,1000)<F(96,100)
    # Rebuild the entire reduced-frequency expression without floating point.
    # Includes repeated factors in the imposed modulus and either displacement.
    def ramanujan(s,t):
        value=1
        for p,a in factor(s).items():
            value*=p**a*(t%p**a==0)-p**(a-1)*(t%p**(a-1)==0)
        return value
    residues=0
    for h in [9,25,35,45,49,63,75,121,135]:
        ds=[s for s in range(1,h+1) if h%s==0]
        for e in (2,-2):
            step=2*13*17*19
            m0=(-e*pow(23,-1,17*19))%(17*19)
            for pp in (29,31,37,41):
                cls=lambda s: ((-e*pow(pp,-1,s)-m0)*pow(step,-1,s))%s
                for i in range(-h,h+1):
                    m=m0+step*i
                    u=(23*m+e)//(17*19)
                    assert 23*m+e==17*19*u
                    assert sum(ramanujan(s,i-cls(s)) for s in ds)==h*((pp*m+e)%h==0)
                    if (pp*m+e)%h==0:
                        v=(pp*m+e)//h
                        assert pp*17*19*u-23*h*v==e*(pp-23)
                    residues+=1
    # The order of recombination in (227), allowing zero populations.
    counts=0
    for rows in product(range(4),repeat=6):
        left=[int(k==3) for k in rows]
        rough=[int(k>=2) for k in rows]
        right=[int(k%2==1) for k in rows]
        c=F(sum(left),len(rows))
        cr=F(sum(left),sum(rough)) if sum(rough) else F(0)
        avg=F(sum(right),len(rows))
        orig=sum(cr*sum(rough[i]*right[i] for i in range(j,6,3))
                 -c*sum(right[i] for i in range(j,6,3)) for j in range(3))
        assert orig==sum((right[i]-avg)*(cr*rough[i]-c) for i in range(6))
        counts+=1
    # Restoring the exact low-denominator coefficient after s divides j.
    primes=(5,7,11,13,17,19)
    mu={1:1}
    beta=F(1)
    for p in primes:
        mu.update({n*p:-v for n,v in mu.items()})
        beta*=F(p-1,p)
    for s in mu:
        phi=s
        for p in primes:
            if s%p==0:phi=phi//p*(p-1)
        assert sum(F(v,n) for n,v in mu.items() if n%s==0)==beta*F(mu[s],phi)
    print('Composite residues, centered recombinations, sieve coefficients',
          residues,counts,len(mu))


def check_two_rates():
    from itertools import product
    from math import gcd
    # The exact cancellation of the mixed prime counts in (231).
    terms=0
    for a,b in product(product(range(2),repeat=4),repeat=2):
        p,h,d,e=a
        q,k,t,y=b
        lhs=(p+h-d)*(q-k-y)+(q+k-t)*(p-h-e)
        rhs=2*p*q-2*h*k-p*(t+y)-q*(d+e)+(d-e)*(k+y)+(t-y)*(h+e)+2*e*y
        assert lhs==rhs
        terms+=1
    # Vertices of 0<=a<=b, 3a+2b<=1 and a+3b<=1 in (236).
    vertices=[(0,0),(0,F(1,3)),(F(1,7),F(2,7)),(F(1,5),F(1,5))]
    for q,t in vertices:
        d=q+t
        assert d<=F(3,7) and 2*d+q<=1 and d+2*q<=F(4,5)
        assert d+q<=F(3,5)
        assert F(1,3)+d+q+F(1,15)<=1
        assert d+2*(q+F(1,15))<=F(14,15)
        assert F(1,3)+d<=F(16,21)
    # Verify both congruences in (241) including the fixed W-class, and
    # the distinct roots for the third exclusion in (243).
    congruences=roots=0
    for w,ell,p,d,e in product((3,5),(7,11),(13,17),(19,19*23),(-2,2)):
        mod=p*w*ell
        for b in range(1,w):
            if gcd(b*(p*b+e),w)!=1:continue
            hits=0
            for u in range(mod):
                x=d*u-e
                lhs=x%p==0 and (x//p)%ell==0 and (x//p)%w==b
                rhs=u%p==(e*pow(d,-1,p))%p and (d*u-e)%ell==0 and x%w==p*b%w
                assert lhs==rhs
                hits+=int(lhs)
                congruences+=1
            assert hits==1
            for a in (1,2,6,10):
                if a%w==0:continue
                for sign in (-1,1):
                    n=sum((r*(p+sign*a*r)*(b*(p+sign*a*r)+e))%w==0
                          for r in range(w))
                    assert n==3
                    roots+=1
    print('Signed products, single-rate congruences, three-root counts',terms,
          congruences,roots)


if __name__ == '__main__':
    check_crossing()
    check_constants()
    check_selection()
    check_projection()
    check_power_cutoff()
    check_sieve_loss()
    check_buchstab_split()
    check_model_mass()
    check_rows()
    check_positive_count()
    check_row_projection()
    check_second_projection()
    check_mixed_error()
    check_unbalanced()
    check_triple_deletion()
    check_residue_split()
    check_short_lists()
    check_prime_displacements()
    check_determinant_differences()
    check_gram_and_blocks()
    check_root_collisions()
    check_prime_frequency_transfer()
    check_local_spectrum()
    check_full_variance()
    check_shared_multiplier()
    check_half_power_transfer()
    check_conditional_marks()
    check_rough_cofactors()
    check_two_rates()
