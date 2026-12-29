"""Exact checks of P2 identities, numerical inequalities and prefix probabilities."""
from fractions import Fraction as Q
from math import gcd, factorial, comb
from itertools import combinations, permutations, combinations_with_replacement
from collections import Counter


def log_enclosure(x, terms=18):
    """Bound log(x) by the odd-power series for 2 atanh((x-1)/(x+1))."""
    assert x > 0
    t = (x-1)/(x+1)
    part = sum(2*t**(2*j+1)/(2*j+1) for j in range(terms))
    tail = 2*abs(t)**(2*terms+1)/((2*terms+1)*(1-t*t))
    return part-tail, part+tail


def bound(a, b):
    half, delta = Q(1, 2), Q(1, 10000)
    b2 = delta/(half**2 - delta**2)
    b3 = (1-3*a)**2/(6*a*a*(1-2*a))
    k_upper = 8*(b*log_enclosure(b/a)[1]+(half-b)*log_enclosure((half-b)/(half-a))[1])/(3*b-1)
    return 8*b2+k_upper*b3, 8*(b2+b3), (1-b3)**2


def verify_bounds():
    for a, b, upper in [(290,375,16419),(270,390,52904),(300,365,7542)]:
        a, b = Q(a,1000), Q(b,1000)
        sharp, crude, mean = bound(a,b)
        assert sharp < Q(upper,100000)
        if a == Q(29,100):
            assert crude < Q(64115,100000) and mean > Q(84687,100000)
            assert mean-crude > Q(205,1000)
            assert sharp+Q(5,1000) < Q(17,100)
        print(f'a={a} b={b}  upper < {upper}/100000  ({float(sharp):.12f} rounded)')
    # Exponent arithmetic in the use of Bettin and Chandee (1.2).
    loss = Q(2,1000)
    assert Q(3,20)*Q(99,100)-Q(502,4000)-loss > Q(19,1000)
    assert (Q(99,100)-Q(502,1000))/8-loss > Q(19,1000)


def verify_phase():
    cases = 0
    for d in range(1,100,2):
        for e in range(3,100,2):
            if gcd(d,e) != 1:
                continue
            inv = pow(d,-1,e)
            n = d*(2*((-inv-pow(2,-1,e)) % e)+1)
            assert n%2 == 1 and n%d == 0 and (n+2)%e == 0
            assert (Q(n,2*d*e)+Q(inv,e)-Q(1,2)).denominator == 1
            cases += 1
    print('CRT phases modulo one verified for',cases,'pairs of odd moduli')




def verify_later_bounds():
    one = Q(1)
    exponent = Q(1,40)
    # Bounds after (36). The endpoints maximize both affine costs.
    for x in [0,exponent]:
        assert -Q(25,1000)+Q(95,100)*x+Q(85,10**6) < -Q(1,1000)
        assert -Q(1,16)+x+Q(1,10000) < -Q(1,1000)
    assert log_enclosure(Q(2))[1]**2 < one-Q(5195,10000)
    assert (1-Q(694,1000)**2)*Q(14,11)>16*Q(4,100)
    mass = log_enclosure(Q(7,3))[1]+Q(1,100)/(12*Q(3,10)**2*Q(4,10))
    assert mass < Q(871,1000) and 1-mass**2>Q(24,100)
    for theta in [Q(0), Q(1,1000)]:
        beta, cutoff = Q(1,6)+theta, Q(1,6)-3*theta
        assert beta+cutoff+beta == Q(1,2)-theta
        assert 2*cutoff>beta and 1-4*beta>beta
        assert Q(1,2)-theta-Q(3,10)>beta
        assert 3*beta<Q(51,100)
    print('Checked (36), (38), (42) and (45)–(50) exponent and constant margins')


def verify_inversion():
    # Use y=13, D=23 with D^2 < X and 3X < y^3.
    # The small model checks the algebra only.
    y, D, X = 13, 23, 732
    assert D*D < X and y**3 > 2*X+2
    def factors(n):
        out = []
        d = 2
        while d*d <= n:
            while n % d == 0:
                out.append(d)
                n //= d
            d += 1
        if n>1:
            out.append(n)
        return out
    def entries(n):
        fs = factors(n)
        pairs = [(1,1,1)]
        for r in set(fs):
            pairs += [(d*r,-mu,b*(r if r>=y else 1)) for d,mu,b in pairs]
        short = sum(mu for d,mu,b in pairs if d<=D)
        full = sum(mu for d,mu,b in pairs if b<=D)
        assert full == (min(fs)>=y)*short
        assert full == int(len(fs)==1 or (len(fs)==2 and min(fs)>D))
        z = sum(mu for d,mu,b in pairs if d>D and b==1)
        fy = sum(mu for d,mu,b in pairs if d<=D and b==1)
        hy = int(len(fs)==2 and min(fs)>=y)
        assert fy+z == hy+int(len(fs)==1)
        assert z==0 or len(fs)>=3
        return full, short
    rows = {n:entries(n) for n in range(X+1,2*X+3,2)}
    print('Verified both divisor inversions on',len(rows),'odd inputs')


def verify_prefix():
    # Integer exponent units. theta=1/1200, U exponent 201/1200, Q exponent 197/1200.
    U, cut, limit = 201,197,599
    points = (13,48,63,103,183,196,197,198,200,201,253,359)
    checked = failed = 0
    for k in range(1,7):
        for sizes in combinations_with_replacement(points,k):
            total = sum(sizes)
            if total>1200 or total<=limit:
                continue
            # Equal exponents stand for distinct available primes.
            large = [i for i,r in enumerate(sizes) if r>=U]
            mids = [i for i,r in enumerate(sizes) if cut<=r<U]
            if large:
                outcomes = [sizes[i] for i in large]
            elif len(mids)>=2:
                outcomes = [sizes[i]+sizes[j] for i,j in combinations(mids,2)]
            else:
                prefix = sum(sizes[i] for i in mids)
                small = [i for i,r in enumerate(sizes) if r<cut]
                count = Counter()
                for order in permutations(small):
                    t = prefix
                    for pos,i in enumerate(order):
                        t += sizes[i]
                        if t>=U:
                            count[tuple(sorted(order[:pos+1]))] += 1
                            break
                assert sum(count.values())==factorial(len(small))
                outcomes = []
                for block,ways in count.items():
                    t=prefix+sum(sizes[i] for i in block)
                    crossings=sum(t-sizes[i]<U for i in block)
                    assert ways==crossings*factorial(len(block)-1)*factorial(len(small)-len(block))
                    outcomes.append(t)
            for t in outcomes:
                assert U<=t<2*U
                if total-t<U:
                    assert not large and len(mids)>=2 and cut<=total-t<U and total<3*U
                    failed+=1
                checked+=1
    assert failed>0
    print('Checked',checked,'prefix outcomes, including',failed,'allowed failures')



def ceildiv(x,y):
    return (x+y-1)//y


def check_support_mass():
    """Integer upper quadrature for the two triple cells and rational bounds for the rest."""
    D=100000
    a=49999
    t=21428
    y=28570
    b=a-2*t
    r=a-t
    k=D-4*t
    assert y+t<a and 3*b>t and 2*k>r
    assert 2*t<a and 2*k>t and 5*t-D<b and 4*k>a and k>b
    assert 3*t+y<D and 2*y+a>D and 4*y>D
    assert 4*t<D and 2*t>y and y>t
    scale=10**24
    step=25
    n=12
    total=[0,0]
    for u in range(b,t,step):
        U=min(t,u+step)
        for v in range(u,t,step):
            V=min(t,v+step)
            # Ordered variables u<=v<=w. Only relax conditions on boundary boxes.
            for ix in (0,1):
                if ix==0:
                    if U+V<=r:
                        continue
                    lo,hi=v,t
                else:
                    lo,hi=max(v,r-U-V),t-v
                if hi<=lo:
                    continue
                # The weight increases when u,v move up in 1/(1-u-v-w).
                # Use the lower endpoints of u,v in their separate reciprocals.
                # Convexity in w permits a trapezoidal upper sum.
                acc=0
                for j in range(n+1):
                    w=lo*n+j*(hi-lo)
                    den=w*((D-U-V)*n-w)
                    assert den>0
                    acc+=(1 if j in (0,n) else 2)*ceildiv(scale*n*n,den)
                total[ix]+=ceildiv(acc*(hi-lo)*(U-u)*(V-v)*D,2*n*u*v)
    m2=log_enclosure(Q(D-y,y))[1]
    m3t,m3l=[Q(f,scale) for f in total]
    # Fix the largest label w. The other three are each <= min(w,t-w).
    m4=0
    for w in range(b,t-b,5):
        end=min(w+5,t-b)
        v=min(end,t-w)
        high=log_enclosure(Q(v,b),7)[1]
        m4+=ceildiv(scale*(end-w)*high.numerator**3,w*high.denominator**3)
    m4*=Q(9*D,5*6*(D-2*t)*scale)
    m5=Q(6*D*(5*t-D)**4,120*24*k**5)
    masses=(m2,m3t,m3l,m4,m5)
    print('Composite mass upper bounds',tuple(round(float(c),9) for c in masses))
    print('Total upper bound',round(float(sum(masses)),9))
    bounds=[916361,52728,8253,6629,910]
    assert all(x<Q(y,10**6) for x,y in zip(masses,bounds))
    assert sum(masses)<Q(985,1000) and 1-Q(985,1000)**2>Q(297,10000)
    d_plus=Q(499995,1000000)
    bound=1/d_plus+27*(3*Q(t,D)-d_plus)**2/(12*d_plus**3)
    assert bound>Q(236731,100000)
    assert bound*(bound-2*Q(985,1000))>Q(9405,10000)
    assert Q(94,100)+Q(5,10000)<bound*(bound-2*sum(masses))
    alt=1/d_plus+27*(3*Q(216,1000)-d_plus)**2/(12*d_plus**3)
    assert alt > Q(239433,100000)
    assert alt*(alt-2*Q(998,1000)) > Q(9537,10000)
    assert 1-Q(998,1000)**2 > Q(399,100000)
    assert 5*8002 < 49999 and 3*8002+14801 < 49999 and 2*(8002+14801) < 49999
    print('Signed margin in (64) exceeds',float(alt*(alt-2*Q(998,1000))))
    print('Lower bound in (59)',float(bound),'and signed margin in (56)',float(bound*(bound-2*Q(985,1000))))



def check_triple_removal():
    # Two upper rectangular sums, each rounded up to multiples of 10^-16.
    a=Q(38,125)
    half=Q(1,2)
    n=4096
    scale=10**16
    m3=0
    d=0
    for i in range(n):
        u=a+(1-3*a)*i/n
        top=log_enclosure((1-u-a)/a,7)[1]
        h=top/(u*(1-u))
        m3+=ceildiv(h.numerator*scale,h.denominator)
        x=half-a+(2*a-half)*i/n
        y=x+(2*a-half)/n
        top=log_enclosure(a*half/((half-y)*(1-y-a)),7)[1]
        h=top/(x*(1-x))
        d+=ceildiv(h.numerator*scale,h.denominator)
    M=log_enclosure((1-a)/a)[1]+(1-3*a)*m3/(3*n*scale)
    D=(2*a-half)*d/(2*n*scale)
    atan=lambda q,k: sum(Q((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(k))
    pi_upper=16*atan(5,11)-4*atan(239,4)
    assert pi_upper < Q(355,113)
    assert D < Q(1,10) and M<Q(846,1000)
    margin=1-M*M-D*(pi_upper*pi_upper/3-D)
    print("Triple removal upper masses",float(M),float(D),"margin >",float(margin))
    assert margin>Q(97,100000)



def bin_masses(ends):
    # On the interval before 1/3, subtract the minimum's density.
    # The numerator for d is increasing, the numerator for m is decreasing.
    def density_bounds(x):
        s=1-2*x
        h=log_enclosure(s/x,9) if x<Q(1,3) else (Q(0),Q(0))
        d=log_enclosure(1/s,28)
        return (1+h[1],d[0]-h[1],d[1]-h[0])
    h=[];d=[];dl=[]
    n=256
    scale=10**16
    def up(x):
        return ceildiv(x.numerator*scale,x.denominator)
    for i,(a,b) in enumerate(zip(ends,ends[1:])):
        if b==Q(1,2):
            h.append(log_enclosure((1-a)/a)[1])
            d.append(Q(355,113)**2/6-sum(dl))
            break
        step=(b-a)/n
        vals=[density_bounds(a+j*step) for j in range(n+1)]
        sh=sd=sdl=0
        for j in range(n):
            x=a+j*step; y=x+step
            sh+=up(step*vals[j][0]/(x*(1-x)))
            sd+=up(step*vals[j+1][2]/(x*(1-x)))
            sdl-=up(-step*vals[j][1]/(y*(1-y)))
        d.append(Q(sd,scale));h.append(Q(sh,scale));dl.append(Q(sdl,scale))
    return h,d


def check_bins():
    ends=[Q(1,4),Q(29,100),Q(3,10),Q(32,100),Q(1,3),Q(35,100),Q(4,10),Q(46,100),Q(1,2)]
    h,d=bin_masses(ends)
    cuts=[8,7,6,4,3,3,2,1]
    price=0
    for i in range(8):
        for j in range(8):
            assert (j<cuts[i]) == (i<cuts[j])
            assert not (j<cuts[i] and min(i,j)>=4)
            price+=d[i]*d[j] if j<cuts[i] else h[i]*h[j]
    print('Threshold bins, upper marginal masses')
    print('H :',*[round(float(x),7) for x in h])
    print('D3:',*[round(float(x),7) for x in d])
    print('Lower bound after deleting pairs of triples',float(1-price))
    assert 1-price>Q(3143,100000)
    alt=[8,8,4,4,2,2,2,2]
    loss=sum(d[i]*d[j] if j<n else h[i]*h[j] for i,n in enumerate(alt) for j in range(8))
    assert all((j<k)==(i<alt[j]) for i,k in enumerate(alt) for j in range(8))
    print('Three-group comparison after deleting pairs of triples',float(1-loss))
    assert 1-loss>Q(11,1000)
    narrowed=[8,8,6,4,3,3,2,2]
    loss=sum(d[i]*d[j] if j<n else h[i]*h[j] for i,n in enumerate(narrowed) for j in range(8))
    assert all((j<k)==(i<narrowed[j]) for i,k in enumerate(narrowed) for j in range(8))
    print('Before the narrowed four-factor removal',float(1-loss))
    assert 1-loss>Q(213,10000)



def check_low_quadruples():
    # Upper rectangles for the ordered three smaller coordinates at fixed maximum.
    half=Q(1,2)
    total=Q(0)
    n=512
    rows=[]
    for left,right,bottom in [(Q(29,100),Q(3,10),Q(46,100)),(Q(3,10),Q(32,100),Q(2,5)),(Q(32,100),Q(1,3),Q(1,3))]:
        width=(right-left)/n
        scale=10**16
        m=0
        for i in range(1,n+1):
            w=left+i*width
            val=width*(2*w-half)**2/(12*w**2*(half-w)**2)
            m+=ceildiv(val.numerator*scale,val.denominator)
        cost=2*Q(m,scale)*log_enclosure((1-bottom)/bottom)[1]
        total+=cost
        rows.append(float(cost))
    print('Low-quadruple costs',rows,'total upper',float(total))
    assert total < Q(177,10000)



def check_large_split():
    t=19500
    D=49999
    unit=10**5
    c=D-t
    b=D-2*t
    assert 2*b>t and 6*t>unit and 5*t<unit and 2*t<D
    assert 30490+t < D and 3*c>2*t and 2*30490+t<unit
    ends=[Q(k,10**4) for k in [2500,2800,2900,2960,3000,3020,3049,3200]]
    ends+=[Q(1,3)]
    ends+=[Q(k,100) for k in [35,37,39,40,41,43,45,47,48,49,50] if k!=40]
    h,d=bin_masses(ends)
    cuts=[18,16,14,14,13,13,6,6,6,6,6,6,6,4,2,2,1,1]
    assert len(cuts)==len(h)==18
    assert all((j<k)==(i<cuts[j]) for i,k in enumerate(cuts) for j in range(18))
    assert all(i<6 or j<6 for i,k in enumerate(cuts) for j in range(k))
    before=1-sum(d[i]*d[j] if j<k else h[i]*h[j] for i,k in enumerate(cuts) for j in range(18))
    # Bound the additional marked triple by ordered cells on the first two coordinates.
    scale=10**24
    step=25
    n=12
    total=0
    for u in range(b,t,step):
        U=min(t,u+step)
        for v in range(u,t,step):
            V=min(t,v+step)
            if U+V<=c: continue
            acc=0
            for j in range(n+1):
                w=v*n+j*(t-v)
                den=w*((unit-U-V)*n-w)
                assert den>0
                acc+=(1 if j in (0,n) else 2)*ceildiv(scale*n*n,den)
            total+=ceildiv(acc*(t-v)*(U-u)*(V-v)*unit,2*n*u*v)
    m=Q(total,scale)
    cost=m*(m+2*sum(h[6:]))
    print('Larger split',t/unit,'reference margin',float(before),'triple upper',float(m),'cost',float(cost),'margin',float(before-cost))
    assert before-cost>Q(4,1000)


def rough_mass(k, degree=46, a=Q(333,2000)):
    """Integrate polynomial envelopes for 1/t on the exponent simplex."""
    width=1-k*a
    top=a+width
    r=width/top
    # Sum_{h=0}^degree (r*(1-u))^h / top, with a shared integer denominator.
    num,den=r.numerator,r.denominator
    coeff=[(-1)**i*factorial(i)*sum(comb(h,i)*num**h*den**(degree-h)
                                   for h in range(i,degree+1))
           for i in range(degree+1)]
    powers=[1]
    for _ in range(k):
        product=[0]*(len(powers)+degree)
        for i,c in enumerate(coeff):
            for j,d in enumerate(powers):
                product[i+j]+=c*d
        powers=product
    low=width**(k-1)/factorial(k)/(top*den**degree)**k * sum(
        Q(c,factorial(i+k-1)) for i,c in enumerate(powers))
    return low,low/(1-r**(degree+1))**k


def check_rough_distribution():
    a=Q(333,2000)
    q=Q(50003,100000)
    assert 6*a<1<7*a
    assert max(2*q-Q(5,1000),3*a+q,3*(a+q)/2,(6*a+8*q)/5)<1
    assert q<Q(53,105)-Q(1,1000)
    weights=[3-Q(3,2)*2**r+Q(1,3)*3**r for r in range(1,7)]
    assert weights==[1,0,0,6,36,150]
    # Each of the three complementary partitions contributes one short pair.
    assert weights[3]-2*(comb(4,2)//2)==0
    for large_pairs in range(11):
        y=weights[4]-2*(comb(5,2)-large_pairs)
        assert y==16+2*large_pairs
        assert y<=40*(Q(4,10)+Q(6,100)*large_pairs)
    assert weights[5]-2*comb(6,2)==120
    assert 120<=40*(comb(6,2)*Q(44,100)-5)+6*(comb(6,3)//2)
    bounds=[rough_mass(k) for k in range(4,7)]
    low,high=[sum(w*m[i] for w,m in zip(weights[3:],bounds)) for i in (0,1)]
    print('Rough masses, upper bounds', [float(u) for l,u in bounds])
    print('Rough composite correction in',float(low),float(high))
    assert Q(48364298,10**8)<low<high<Q(483643,10**6)
    half=Q(1,2)
    m=[Q(1),log_enclosure((1-a)/a,48)[1],rough_mass(3)[1]]+[u for l,u in bounds]
    n=4096
    step=(half-2*a)/n
    scale=10**16
    lower=0
    upper=0
    for i in range(1,n+1):
        u=a+i*step
        h=log_enclosure((half-u)*(1-u-a)/(half*a),15)[0]/(u*(1-u))
        lower+=h.numerator*scale//h.denominator
        u-=step
        h=log_enclosure((half-u)*(1-u-a)/(half*a),15)[1]/(u*(1-u))
        upper+=ceildiv(h.numerator*scale,h.denominator)
    unbalanced_lower=step*lower/scale
    balanced=2*m[2]-unbalanced_lower
    rare=10*(half-3*a)**3*(1-5*a)/(factorial(3)*factorial(5)*a**5)
    price=Q(3,100)
    mean=1-balanced+6*bounds[1][0]-2*rare-price*sum(m)
    rough_lower=4*log_enclosure((half-a)/a)[0]
    saving=price*rough_lower-24*m[4]
    print('Rough total <',float(sum(m)),'balanced triple cost <',float(balanced))
    print('Signed mean >',float(mean),'subtraction >',float(saving))
    assert sum(m)<Q(337214,100000) and balanced<Q(84245,100000)
    assert rare<Q(23,10**10) and m[4]<Q(89249,10**8)
    assert mean>Q(6174,100000) and saving>Q(6193,100000)
    unbalanced=step*upper/scale
    price=Q(883,10000)
    rare_extra=16*m[4]+2*rare+120*m[5]
    mean=1-unbalanced+16*bounds[1][0]-price*sum(m)
    saving=price*rough_lower-4*rare_extra
    print('Twice unbalanced mass <',float(unbalanced),'new excess <',float(rare_extra))
    print('New signed mean >',float(mean),'subtraction >',float(saving))
    assert mean>Q(18798,100000) and saving>Q(18823,100000)
    assert unbalanced<Q(52854,100000) and rare_extra<Q(1428,100000)
    top=Q(44,100)
    step=(top-2*a)/n
    correction=0
    for i in range(n):
        u=2*a+i*step
        h=40*(top-u)/u*log_enclosure((u+step-a)/a,12)[1]
        correction+=ceildiv(h.numerator*scale,h.denominator)
    pair_upper=step*correction/scale*Q(57,100)/a
    assert 1+log_enclosure(Q(100,57))[1]<Q(57,100)*(1+Q(100,57))
    triple_upper=4*(half-3*a)**3/(factorial(3)*factorial(4)*a**4)+rare+10*m[5]
    lower_mean=1-unbalanced+16*bounds[1][0]-pair_upper-6*triple_upper
    print('Pair cost <',float(pair_upper),'triple mass <',float(triple_upper),
          'minorant mass >',float(lower_mean))
    assert pair_upper<Q(382,1000) and triple_upper<Q(1,10**7)
    assert lower_mean>Q(104,1000)
    # Wu's fixed-class, well-factorable estimate, after taking the level limit.
    c=Q(826,10000)
    s=Q(4,7)/a
    assert 3<s<4
    u=Q(7,2)
    rl=u*log_enclosure(s-1)[0]
    ru=u*(1+(s-3)**2/4)
    assert rl>Q(31105,10000) and ru<Q(36633,10000)
    loss=u*unbalanced+c*ru
    benefit=c*rl-u*rare_extra
    mean=1-unbalanced+16*bounds[1][0]-c*sum(m)
    print('Wu version, signed mean >',float(mean),'actual subtraction between',
          float(benefit),float(loss))
    assert mean>Q(2072,10000)
    assert benefit>Q(20694,100000) and loss<Q(21525,10000)
    # The two large moduli after subtracting the short sum in (170).
    b=Q(50002,100000)
    cut=Q(49999,100000)
    assert 1-b<cut<1-Q(500002,1000000) and 4*a>1-b
    lower_mass=1+log_enclosure((1-a)/a,48)[0]+rough_mass(3)[0]+sum(x for x,y in bounds)
    mask=Q(57,100)*log_enclosure(b/(1-b))[1]/(2*a)
    ref_low=lower_mass-1+unbalanced_lower-rare_extra-mask
    first_margin=1+rl-sum(m)-unbalanced-Q(5,2)*(rare_extra+mask)
    print('Two free quotients: lower reference',float(ref_low),'margin',float(first_margin))
    assert first_margin>Q(1737,10000) and ref_low>Q(2885,1000)


def check_minimum_product():
    # Budget for deleting all pairs whose two least exponents sum above 9/20.
    cutoff=Q(9,20)
    a,b=cutoff-Q(1,3),cutoff-Q(1,5)
    half=Q(1,2)
    assert b==Q(1,4) and 9*a>1
    scale=10**15
    up=lambda x:ceildiv(x.numerator*scale,x.denominator)
    n=12000
    assert (a*n).denominator==(cutoff*n).denominator==1
    tail=[0]*(n//3+1)
    for i in range(n//3-1,int(a*n)-1,-1):
        x=Q(i,n)
        ratio=half/(half-x-Q(1,n)) if i<n//4 else (1-2*x)/x
        density=2*log_enclosure(ratio,11)[1]/(x*(1-x))
        tail[i]=tail[i+1]+up(density/n)
    removed=Q(sum((tail[i]-tail[i+1])*tail[int(cutoff*n)-i-1]
                  for i in range(int(a*n),n//4)),scale*scale)
    # Lower bound for the total number of pairs over one half at rank five.
    marks=0
    for i in range(int(3*a*n),n//2):
        x,t=Q(i,n),Q(i+1,n)
        v=27*(x-3*a)**2/(24*t**3)*2*log_enclosure((1-t-a)/a,14)[0]/(1-x)
        marks+=v.numerator*scale//(n*v.denominator)
    marks=Q(marks,scale)
    # Four such pairs must form a star with largest endpoint w.
    stars=0
    for i in range(n//3,int((1-4*a)*n)):
        x,t=Q(i,n),Q(i+1,n)
        lo=max(a,half-t)
        hi=max(a,half-x)
        assert 1-t-3*hi>0
        stars+=up((1-x-4*lo)**3/(144*n*x*lo**3*(1-t-3*hi)))
    stars=Q(stars,scale)
    m5=rough_mass(5,64,a)[1]
    m7=rough_mass(7,48,a)[1]
    pos=Q(tail[n//4],scale)+2*stars+20*m7
    neg=6*m5-2*marks+2*stars+20*m7
    price=removed+pos+Q(5,2)*neg
    print('Product <= .45: triple tail',float(Q(tail[n//4],scale)),
          'removed',float(removed),'rank five',float(m5),'rank seven',float(m7))
    print('Pair lower',float(marks),'star upper',float(stars),
          'positive',float(pos),'negative',float(neg),'deficit',float(1-price))
    assert removed<Q(21196,10**5) and tail[n//4]*10**5<29475*scale
    assert marks>Q(6248,10**5) and stars<Q(732,10**5)
    assert pos<Q(30957,10**5) and neg<Q(14749,10**5)
    assert price<Q(89023,10**5)


def check_midpoint():
    z=Q(7,10)
    b=Q(7,5)
    e=Q(51,50)
    exponents=[e*b-b*log_enclosure(b)[0], 2*z*e-1-b*log_enclosure(z)[0],
               e*(1+z)-1-Q(7,10)*log_enclosure(z)[0]]
    assert max(exponents[:2])<Q(24,25) and exponents[2]<Q(99,100)
    assert 4*log_enclosure(Q(2))[0]-2>Q(77258,100000)
    # Exponent units in exact subset checks. Distinct primes may have equal log sizes.
    checked=0
    for k in range(2,9):
        for slots in combinations_with_replacement(range(1,9),k):
            total=sum(slots)
            coeff=[1]+[0]*total
            for t in slots:
                for j in range(total,t-1,-1):
                    coeff[j]-=coeff[j-t]
            value=sum(c*max(total-2*j,0) for j,c in enumerate(coeff))
            # Twice the half-sum on the whole list and on the list without
            # its least label, both compared to half the original total.
            def sharp_twice(v):
                return 2*sum(v[:(total+1)//2])+(v[total//2] if total%2==0 else 0)
            rest=coeff.copy()
            for j in range(slots[0],total+1):
                rest[j]+=rest[j-slots[0]]
            assert sharp_twice(coeff)==(1+(-1)**(k-1))*sharp_twice(rest)
            if k%2:
                assert value==0
            elif k==2:
                assert value==2*slots[0]
            elif k==4:
                assert value==-2*max(0,min(2*slots[0],total-2*slots[-1]))
            if 2*slots[-1]>=total and k>2:
                assert value==0
            checked+=1
    print('Midpoint support exponents <',*[f'{float(x)+1e-6:.6f}' for x in exponents],
          'checked',checked,'subset profiles')


def check_shifted_moments():
    # pi > 3.14159 by the lower Machin sum and upper alternating remainder.
    atan=lambda q,k: sum(Q((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(k))
    pi_low=16*atan(5,10)-4*atan(239,5)
    assert pi_low>Q(314159,100000)
    c3=32/(3*pi_low)
    assert 2*Q(6,5)+Q(9,100)<Q(5,2)
    assert Q(102,100)*c3+Q(3,100)<Q(7,2)
    assert Q(1001,1000)**10*c3**9*6<(Q(36,10)-Q(1,1000))**10
    assert Q(1002,1000)**50 * 2**23 < Q(138,100)**50
    assert Q(12,100)*Q(21,31)>Q(8,100)
    assert Q(4,100)*Q(21,10)>Q(8,100)
    assert Q(13,10)*log_enclosure(Q(53,50))[0]>Q(75,1000)
    assert Q(106,100)**2 < Q(9,8) and Q(142,100)**2>2
    print('Weighted moment thresholds verified at 23/25, 2, 3 and 31/10')


def check_large_divisor_pair(a,inner,outer,q,n=4096,boxes=128,degree=56):
    half=Q(1,2)
    assert half<inner<outer<q< Q(505,1000)
    assert 6*a<1<7*a and 3<(Q(4,7)/a)<4
    assert q<Q(53,105)-Q(1,10000)
    assert max(2*q-Q(15,1000),3*a+q,3*(a+q)/2,(6*a+8*q)/5)<1
    assert 1-inner>2*a
    m=[rough_mass(j,degree,a)[1] for j in range(3,7)]
    r=1+log_enclosure((1-a)/a,48)[1]+sum(m)
    r_lower=1+log_enclosure((1-a)/a,48)[0]+sum(rough_mass(j,degree,a)[0] for j in range(3,7))
    assert r_lower>Q(3498,1000)
    scale=10**16
    step=(half-2*a)/n
    total=0
    for i in range(n):
        v=a+i*step
        h=log_enclosure((half-v)*(1-v-a)/(half*a),15)[1]/(v*(1-v))
        total+=ceildiv(h.numerator*scale,h.denominator)
    unbalanced=step*total/scale
    pair_mass=10*(half-3*a)**3*(1-5*a)/(factorial(3)*factorial(5)*a**5)
    y=16*m[2]+2*pair_mass+120*m[3]
    mark=Q(57,100)*log_enclosure(inner/(1-inner))[1]/(2*a)
    rl=Q(7,2)*log_enclosure(Q(4,7)/a-1)[0]
    margin=rl-r+1-unbalanced-Q(5,2)*(y+mark)
    print('Large divisors',float(a),float(inner),'mass costs R,2U,Y,M',*[float(x) for x in (r,unbalanced,y,mark)],'rough lower',float(rl),'margin',float(margin))
    assert q<Q(5046,10000) and max(2*q-Q(15,1000),3*a+q,3*(a+q)/2,(6*a+8*q)/5)<=Q(999944,10**6)
    assert r<Q(3498191,10**6) and unbalanced<Q(617994,10**6)
    assert y<Q(28401,10**6) and mark<Q(32106,10**6) and rl>Q(3290439,10**6)
    # Removing all semiprimes from the Moebius side.
    theta=Q(4,7)
    step=(Q(19,100)-a)/boxes
    lower=0
    for i in range(boxes):
        t=a+i*step
        v=t+step
        assert 3*v<theta and (theta-v)/v<3
        l=2*log_enclosure((theta-2*v)/v,12)[0]*log_enclosure(v/t,6)[0]/(theta-t)
        lower+=l.numerator*scale//l.denominator
    lower=Q(lower,scale)
    semimass=log_enclosure(Q(99,100)/Q(505,1000))[0]
    assert lower>Q(197049,10**6) and semimass>Q(673146,10**6)
    gain=lower*semimass/2
    new_margin=margin+gain-2*log_enclosure(Q(3,2))[1]*y
    print('Semiprime removal: factor',float(lower),'gain',float(gain),'new margin',float(new_margin))
    assert gain>Q(66321,10**6) and new_margin>Q(662,10000)
    assert semimass*(1-r_lower+y+mark)<-Q(163,100)
    return margin


def check_large_divisor_support():
    # Sorted exponent lists on an odd grid, so a subset cannot sum to one half.
    base=201
    def lists(total,k,low):
        if k==1:
            if total>=low:
                yield (total,)
            return
        for x in range(low,total//k+1):
            for rest in lists(total-x,k-1,x):
                yield (x,)+rest
    count=0
    for k in range(1,7):
        for t in lists(base,k,ceildiv(1605*base,10000)):
            pairs=list(combinations(t,2))
            q2=sum(2*(x+y)<base for x,y in pairs)
            marker=Q(sum(49548*base<=100000*x<=50452*base for x in t),2)
            upper=3-Q(3,2)*2**k+Q(1,3)*3**k
            h=upper-2*q2-1+marker
            y=16+2*(10-q2) if k==5 else (120 if k==6 else 0)
            marked=k>1 and 100*t[0]<19*base
            assert h<=y-Q(marked,2)
            if h:
                assert (base-t[0])*100000>50452*base
                reconstructed=[0,-1,-1-2*(2*t[-1]>base),-1,y-1,119][k-1]
                assert h==reconstructed+(marker if k>=3 else 0)
            count+=1
    # A transition of width four in 100000 units, including its endpoints.
    cases=0
    for t in range(49540,50465):
        for small in [(),(1,),(11001,),(3,103,741,1001),(2,3,4,5,6,7)]:
            slots=(t,100000-t-sum(small))+small
            k=len(slots)
            chi=lambda u: max(0,min(4,50456-u))
            b=sum((-1)**j*(100000-sum(ds))*chi(sum(ds))
                  for j in range(k+1) for ds in combinations(slots,j))
            long_sum=sum((-1)**j*(100000-sum(ds))*(4-chi(sum(ds)))
                         for j in range(k+1) for ds in combinations(slots,j))
            assert long_sum==-b
            if k==2:
                assert b==min(slots)*(4-chi(max(slots)))
            if k>=3 and max(slots)>=50456:
                assert b==0
            cases+=1
    print('Large-divisor supports checked:',count,'rough lists and',cases,'transition cases')


def verify_free_quotients():
    # (164) as an identity of coefficients of individual log primes.
    # Test non-squarefree inputs as well, including powers of a prime.
    X=30030
    factors=[[] for _ in range(2*X+1)]
    for p in range(2,2*X):
        if not factors[p]:
            for j in range(p,2*X+1,p):
                factors[j].append(p)
    weights={}
    for j in range(1,X+1,2):
        if (j**3>=X**2 and len(factors[j])>=2 and len(factors[j])%2==0 and
            j*factors[j][0]>=X and all(j%(p*p) for p in factors[j])):
            weights[j]=j%19-9
    direct={}
    alpha=Counter()
    terms=0
    for j,w in weights.items():
        for r in range(1,X//j+1,2):
            if any(r%(p*p)==0 for p in factors[r]):
                continue
            assert all(p<=factors[j][0] for p in factors[r])
            alpha[j*r]+=(-1)**len(factors[r])*w
            terms+=1
        for h in range(3,2*X//j+1,2):
            if X<j*h<2*X and len(factors[h])==1:
                direct.setdefault(j*h,Counter())[factors[h][0]]+=w
    expanded={}
    for d,weight in alpha.items():
        for u in range(3,2*X//d+1,2):
            if not X<d*u<2*X:
                continue
            for p in factors[u]:
                a=u
                while a%p==0:
                    expanded.setdefault(d*u,Counter())[p]+=weight
                    a//=p
    assert any(direct.values()) and len(expanded)>len(direct)
    for n in set(direct)|set(expanded):
        diff=expanded.get(n,Counter()).copy()
        diff.subtract(direct.get(n,Counter()))
        assert all(v==0 for v in diff.values())
    print('Ordered prime lists and log convolution:',terms,'coefficient terms,',
          len(expanded),'odd inputs')
    # Independently compare both expansions after applying a joint cut
    # on the original marked divisors. A coefficient belongs to each pair
    # (log p,log q), so no real arithmetic is needed.
    def logs(m):
        vec=Counter()
        for p in factors[m]:
            while m%p==0:
                vec[p]+=1
                m//=p
        return vec
    def transform(h):
        out=[]
        for r in range(1,h,2):
            if h%r or any(r%(p*p)==0 for p in factors[r]):
                continue
            out.append((r,(-1)**len(factors[r]),logs(h//r)))
        return out
    bound=1
    while bound**3<=8*X:
        bound+=1
    transforms={h:transform(h) for h in range(3,bound,2)}
    direct_pair=Counter()
    crt_pair=Counter()
    retained=skipped=0
    for n in range(X+1,2*X-2,2):
        left=[h for h in transforms if n%h==0 and n//h in weights]
        right=[k for k in transforms if (n+2)%k==0 and (n+2)//k in weights]
        for h in left:
            for k in right:
                i,j=n//h,(n+2)//k
                if (i*j)**2<X**3:
                    skipped+=1
                    continue
                retained+=1
                w=weights[i]*weights[j]
                if len(factors[h])==len(factors[k])==1:
                    direct_pair[factors[h][0],factors[k][0]]+=w
                for r,mu_r,c1 in transforms[h]:
                    for s,mu_s,c2 in transforms[k]:
                        d,e=i*r,j*s
                        assert d<=X and e<=X and gcd(d,e)==1
                        assert d*(h//r)+2==e*(k//s) and (d*e)**2>=X**3
                        assert (Q(n,2*d*e)+Q(pow(d,-1,e),e)-Q(1,2)).denominator==1
                        for p,u in c1.items():
                            for q,v in c2.items():
                                crt_pair[p,q]+=mu_r*mu_s*w*u*v
    assert skipped and retained and any(direct_pair.values())
    crt_pair.subtract(direct_pair)
    assert not any(crt_pair.values())
    print('Paired inversion at the 3/2 cut:',retained,'retained,',skipped,'discarded')


def verify_balance_removal():
    # (170) on exponent lists, including the two moving boundaries.
    def partitions(total,k,minimum):
        if k==1:
            if total>=minimum:
                yield (total,)
            return
        for x in range(minimum,total//k+1):
            for tail in partitions(total-x,k-1,x):
                yield (x,)+tail
    def verify(t):
        n=sum(t)
        k=len(t)
        indices=range(k)
        a,b=16650*n,50002*n
        rough=100000*t[0]>=a
        middle=sum(49998*n<=100000*x<=b for x in t)
        q2=sum(2*(x+y)<n for x,y in combinations(t,2))
        J2=0
        if rough:
            Z=3-Q(3,2)*2**k+Q(1,3)*3**k-2*q2
            J2=2*(1-Z)-middle
        # Piecewise linear g, scaled by n, to include transition values.
        T=0
        marks=[i for i,x in enumerate(t) if 100000*x>=a]
        for r,c in [(1,1),(2,3),(3,1)]:
            for chosen in combinations(marks,r):
                w=sum(t[i] for i in chosen)
                if 100000*w>=49998*n:
                    continue
                other=[t[i] for i in indices if i not in chosen]
                T+=c*sum((-1)**l*min(n,max(0,49999*n-100000*(w+sum(ds))))
                         for l in range(len(other)+1) for ds in combinations(other,l))
        if n*J2!=2*T:
            assert k>=3 and 100000*t[-1]<=b
            assert 3*sum(t[1:])>=2*n
            assert any(100000*min(sum(s),n-t[0]-sum(s))>=24999*n
                       for i in range(1,k-1) for s in combinations(t[1:],i))
    count=0
    for k in range(1,7):
        for t in partitions(43,k,1):
            verify(t)
            count+=1
    for w in range(49992,50009):
        for left in [(w,), (7,w-7), (17000,w-17000), (16660,16660,w-33320)]:
            verify(tuple(sorted(left+(100000-w,))))
            count+=1
    assert Q(75004,100000)*Q(3333,10000)<Q(24999,100000)
    assert Q(75004,100000)*Q(2,3)>Q(50002,100000)
    print('Checked short subtraction and two-factor splits on',count,'exponent lists')


def check_reciprocal_blocks():
    # Sparse collision count in (181). For coprime l,l' the multiplicity
    # is given independently by common integer steps in two differences.
    phases=energies=0
    for J in [range(19,27),(50,51,52,69,84,96),
              (1024,1088,1152,1280,1536,1792,1984)]:
        diff=Counter(x-y for x in J for y in J)
        for r in range(9,21):
            for s in range(9,21):
                g=gcd(r,s)
                l,m=r//g,s//g
                values=Counter(i*m-j*l for i in J for j in J)
                assert sum(v*v for v in values.values())==sum(
                    count*diff[h//l*m] for h,count in diff.items() if h%l==0)
                energies+=1
                for v in [7,19]:
                    q=g*l*m
                    a=23
                    inv=pow(a,-1,v*q)
                    for i,j in zip(J,reversed(J)):
                        left=Q(i*pow(a,-1,v*r),v*r)-Q(j*pow(a,-1,v*s),v*s)
                        right=Q((i*m-j*l)*inv,v*q)
                        assert (left-right).denominator==1
                        phases+=1
    # The maximum at R=sqrt(N) in the two terms from (5.35).
    theta=Q(7,64)
    assert 1-4*theta>0 and Q(3,2)-4*theta>0
    n0,r0=Q(2,3),Q(24999,100000)
    for h,m0 in [(Q(166,1000),n0),(Q(193,1000),Q(775,1000)),
                 (Q(187,1000),Q(3,4))]:
        costs=[h-r0,3*h/2-3*n0/4,h-m0/4]
        assert max(costs)<=-Q(1,2000)
    t=Q(99,1000)
    threshold=Q(4,5)
    eps=Q(1,10000)
    costs=[t-r0,2*t-threshold/4,2*t-(threshold+r0)/2,
           t+eps/2-n0/4,t+eps/2+(threshold-1)/2]
    assert max(costs)<=-Q(95,100000)
    print('Reciprocal phases:',phases,'sparse difference norms:',energies,
          'checked dyadic exponents in (178) and (183)')


def check_half_product(n=6000):
    assert n%60==0
    lo,hi,limit=n//6,n//3,3*n//10
    scale=10**12
    low,high,mark={},{},{}
    def up(x):
        return ceildiv(x.numerator*scale,x.denominator)
    def ratio(x):
        return 1/(1-2*x) if x<=Q(1,4) else (1-2*x)/x
    for i in range(lo,hi):
        x,y=Q(i,n),Q(i+1,n)
        l=2*log_enclosure(min(ratio(x),ratio(y)),11)[0]/(y*(1-y))
        u=2*log_enclosure(max(ratio(x),ratio(y)),11)[1]/(x*(1-x))
        low[i]=l.numerator*scale//l.denominator
        high[i]=up(u)
        theta=Q(4,7) if y<=Q(2,7) else Q(1,2)
        assert theta-y>0 and (theta-y)/3<x
        mark[i]=up(4/(x*(theta-y)))
    small_mass=Q(sum(low[i] for i in range(limit,hi)),n*scale)
    large_mass=Q(sum(high[i] for i in range(limit,hi)),n*scale)
    d0=d1=actual=inside=outer=0
    for i in range(lo,limit):
        for j in range(max(lo,n//2-i-1),hi):
            if i+j>=n//2:
                d0+=low[i]*low[j]
            d1+=high[i]*high[j]
            actual+=min(high[i]*mark[j],mark[i]*high[j])
            if j>=limit:
                outer+=mark[i]*high[j]
            else:
                inside+=min(high[i]*mark[j],mark[i]*high[j])
    d0,d1,actual=(Q(x,(n*scale)**2) for x in (d0,d1,actual))
    m5,M5=(6*x for x in rough_mass(5,56,Q(1,6)))
    gain=1-large_mass-Q(5,2)*M5-d1
    loss=1+Q(5,2)*large_mass+M5+actual-d0
    print('Half product: large triple mass',float(small_mass),float(large_mass),
          'five-factor mass',float(m5),float(M5))
    print('Independent deletion',float(d0),float(d1),'joint cost',float(actual),
          'deficit between',float(gain),float(loss))
    assert small_mass>Q(451,10000) and large_mass<Q(4557,100000)
    assert M5<Q(5247,10**6)
    assert d0>Q(16553,100000) and d1<Q(16730,100000)
    assert actual<Q(133678,100000)
    assert gain>Q(77402,100000) and loss<Q(229039,100000)
    if n==12000:
        assert gain>Q(77458,100000) and loss<Q(228643,100000)
    # The prime contribution and the outer part of the triangular test
    # share the same source. Bound the sum once on that source.
    inside=Q(inside,(n*scale)**2)
    outer=Q(outer,(n*scale)**2)
    rough=Q(7,2)*(1+Q(9,196))
    joint=inside+outer/2+rough*large_mass
    improved=1-small_mass+M5+joint-d0
    print('Combined charge: interior',float(inside),'outer',float(outer),
          'sum',float(joint),'upper loss',float(improved))
    assert improved<Q(2164,1000)
    # Both least labels >= .18 inside the retained triangle.
    assert n%100==0
    edge=18*n//100
    extra=Q(sum(high[x]*high[y] for x in range(edge,limit)
                for y in range(edge,min(hi,n//2-x+1))),(n*scale)**2)
    five=rough_mass(5,48,Q(18,100))[1]
    sieve=Q(7,2)*(1+(Q(4,7)/Q(18,100)-3)**2/4)
    assert 12*sieve<43
    reduced=gain-extra-43*five
    print('At .18: additional triple cost',float(extra),
          'mixed cost',float(43*five),'remaining margin',float(reduced))
    assert reduced>Q(387,1000)
    assert Q(204,1000)<Q(82,100)/4
    assert 2*Q(102,1000)<Q(82,100)/4


def check_dense_split(n=3000, mesh=15000, quiet=False):
    # h0 is the required lower end of the split, not the frequency exponent.
    h0=Q(2401,10000)
    a=1-4*h0
    cross=(Q(3,2)+4*h0)/3
    def R(t):
        return (41*max(1-t,cross)-96*h0)/34
    bottom=R(Q(1,3))
    assert a>0 and h0<Q(24999,100000)
    assert 4*h0-cross<h0
    assert Q(3,2)*Q(24,100)-Q(3,4)*Q(2,3)<0
    for t in [a,h0/2,1-cross,Q(1,3)]:
        assert bottom<=R(t)<=(1-t)/2 and 3*R(t)>1-t
        assert R(t)+t>2*h0 and 2*R(t)+2*t>1-t
    assert R(h0/2)>3*h0/2
    assert Q(500002,1000000)+h0+h0/2<1
    # The two large labels on a triple are separated by a short interval.
    # Bound the two lengths jointly over an entire rectangle using integers.
    assert n%30==0 and mesh%7500==0
    start=int(n*a)
    scale=10**16
    c=0
    for i in range(start,3*n//10):
        for j in range(max(start,(i+start-1)//2),
                       min(n//3,n//2-i+1,2*i+2-start)):
            num=(2*j+2-i-start)*(2*i+2-j-start)
            if num>0:
                c+=ceildiv(scale*num,i*(n-i)*j*(n-j))
    triples=Q(c,scale)*(Q(16,17)/bottom)**2
    small=mixed=large=0
    def up(x):
        return ceildiv(scale*x.numerator,x.denominator)
    for i in range(int(a*mesh),mesh//5):
        t,u=Q(i,mesh),Q(i+1,mesh)
        volume=min((u-a)**3,(1-5*t)**3)
        prod=max(h0**3*(1-u-3*h0),t**3*(1-4*u))
        m=volume/(144*t*prod*mesh)
        small+=up(m)
        mixed+=up(m*16*(1+(t<Q(1,6)))/(t+a))
        if 1-t>=Q(5,2)*R(u):
            large+=up(max(0,1-4*t-R(u))**3/(36*t**4*R(u)*mesh))
    small,mixed,large=[Q(x,scale) for x in (small,mixed,large)]
    assert Q(355,113)**2/6+6*(small+large)<Q(17,10)
    extra=large*(48/a+Q(204,10))
    total=triples+mixed+36*small*small+extra
    margin=Q(77402,100000)-total
    if not quiet:
        print('Dense band: triple, five small, one large',float(triples),
              float(small),float(large))
        print('Mixed and extra costs',float(mixed),float(extra),'margin',float(margin))
    assert triples<Q(16585,100000) and small<Q(2481,10**6)
    assert large<Q(757,10**8) and mixed<Q(36686,100000) and extra<Q(933,100000)
    assert margin>Q(2317,10000)
    return margin


def check_quarter_switch(n=3000,mesh=15000):
    # Rational upper sum in the two original minimum exponents.
    assert n%30==0 and mesh%300==0
    c=1+Q(25,68)**2/(3*(1-Q(25,68)**2))
    factor=(8*c/34)**2
    scale=10**16
    fnum,fden=factor.numerator,factor.denominator
    total=0
    for i in range(1,3*n//10):
        ix=i*(n-i)**2
        for j in range(max(1,i//2),min(2*i+2,n//3,n//2-i+1)):
            # 34 n times the largest possible half-length on each side.
            m=16*(min(i,j)+1)+9*(max(i,j)+1)
            u,v=m-17*i,m-17*j
            if u<0 or v<0: continue
            total+=ceildiv(fnum*n*n*u*v*scale,fden*ix*j*(n-j)**2)
    # On either omitted first strip, comparability forces both labels below 2/n.
    triples=Q(total,scale)+4*(9*c)**2/n**2
    def up(x):
        return ceildiv(scale*x.numerator,x.denominator)
    small=mixed=0
    for i in range(mesh//5):
        t,u=Q(i,mesh),Q(i+1,mesh)
        if u<=Q(1,8):
            # Use the t^3 volume to remove the apparent singularity at t=0.
            m=u*u*64/(144*mesh*(Q(1,4)-u))
        else:
            prod=max((Q(1,4)-u)/64,t**3*(1-4*u))
            volume=sum((-1)**k*comb(4,k)*max(0,(1+k)*(u if k%2==0 else t)-Q(k,4))**3
                       for k in range(5))
            m=min(u**3,(1-5*t)**3,volume)/(144*mesh*t*prod)
        small+=up(m)
        if u>=Q(9,79):
            partner=(25-93*u)/64
            assert partner>=Q(1,10)
            if u<=Q(1,8):
                l=(35-140*u)/86
                assert l>=t
                m=min(m,max(0,1-t-4*l)**3/(144*mesh*t*l**3*(1-u-3*l)))
            mixed+=up(12*max(4,2/(3*partner))*(1+(t<Q(1,6)))*m)
    small,mixed=Q(small,scale),Q(mixed,scale)
    loss=triples+36*small**2+mixed
    print('At the quarter power: triple, five, mixed',float(triples),float(small),
          float(mixed),'margin',float(Q(77402,10**5)-loss))
    assert triples<Q(20965,100000) and small<Q(5704,10**6)
    assert mixed<Q(34728,100000)
    assert Q(77402,10**5)-loss>Q(2159,10000)
    if n>=6000 and mesh>=30000:
        assert Q(77402,10**5)-loss>Q(2188,10000)


def verify_quarter_labels():
    # Integer log units. Equal labels are allowed for distinct prime slots.
    def partitions(n,k,lo):
        if k==1:
            if n>=lo:
                yield (n,)
            return
        for u in range(lo,n//k+1):
            for rest in partitions(n-u,k-1,u):
                yield (u,)+rest
    def first_crossing(slots,total):
        mask=1
        for x in slots:
            mask|=mask<<x
        for r in range(total//4+1,sum(slots)//2+1):
            if (mask>>r)&1:
                return r
    def barrier(x,y):
        return 17*total-16*min(x,y)-9*max(x,y)
    seen=fails=switches=omissions=0
    for total in (37,43,59):
        triples=list(partitions(total,3,1))
        triples=[t for t in triples if 2*t[2]<total]
        for k in (3,5,6,7,8):
            for t in partitions(total,k,1):
                if 2*t[-1]>total:
                    continue
                x=t[0]
                r=first_crossing(t[1:],total)
                assert r is not None
                for y in range(1,min(total//3,total//2-x)+1):
                    seen+=1
                    if max(x,y)==2*min(x,y):
                        continue
                    if 34*r<barrier(x,y) or 17*(total-y)<barrier(x,y):
                        continue
                    fails+=1
                    assert max(x,y)<2*min(x,y)
                    assert k==3 or (k==5 and 4*t[-1]<total)
                    if k!=5:
                        continue
                    if not any(v[0]==y and 34*v[1]>=barrier(x,y) for v in triples):
                        continue
                    z=t[2]
                    u=x+t[1]
                    assert 4*u>total and 2*u<=total-z
                    if 2*(z+y)<=total and 34*u<barrier(z,y):
                        switches+=1
                    else:
                        omissions+=1
                        assert 79*x>=9*total and 64*y>=25*total-93*x
                        assert 8*x>total or 86*t[1]>=35*total-140*x
    assert switches and omissions and fails
    print('Quarter-power shape checks:',seen,'label pairs,',fails,'initial failures,',
          switches,'mixed switches,',omissions,'mixed omissions')


if __name__ == '__main__':
    verify_bounds()
    verify_phase()
    verify_later_bounds()
    verify_inversion()
    verify_prefix()
    check_support_mass()
    check_triple_removal()
    check_bins()
    check_low_quadruples()
    check_large_split()
    check_rough_distribution()
    check_minimum_product()
    check_midpoint()
    check_shifted_moments()
    check_large_divisor_support()
    verify_free_quotients()
    verify_balance_removal()
    check_reciprocal_blocks()
    check_half_product()
    assert check_dense_split()>Q(1,5)
    check_quarter_switch()
    verify_quarter_labels()
    assert check_large_divisor_pair(Q(1605,10000),Q(50452,100000),Q(50456,100000),Q(50459,100000))>Q(2299,100000)
