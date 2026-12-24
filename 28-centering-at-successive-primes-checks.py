# For Python 3.9 or later. Finite checks for Paper 28.
from fractions import Fraction as Q
from collections import Counter, defaultdict
from itertools import combinations
from math import isqrt, gcd, prod
def toy(X,Y,B,Bp,K,U,R):
    assert B*B<X and Bp**3>2*X and Y<Bp<B
    fac=[[] for _ in range(X)]
    rem=list(range(X+1,2*X+1))
    for p in range(2,isqrt(2*X)+1):
        for i in range((-(X+1))%p,X,p):
            if rem[i]%p:continue
            while rem[i]%p==0:
                rem[i]//=p;fac[i].append(p)
    for i,r in enumerate(rem):
        if r>1:fac[i].append(r)
        assert prod(fac[i])==i+X+1
    def admissible(ff):return ff[0]>Y and len(ff)==len(set(ff))
    def label(ff):
        if len(ff)==1:return 0
        if ff[0]>Bp:return -1
        a=1
        for p in ff[:K]:
            if a*p>B:break
            a*=p
        return a
    def divs(ff):
        return [prod(s) for k in range(min(len(ff),K)+1) for s in combinations(ff,k) if prod(s)<=B]
    rows=defaultdict(list)
    table={}
    for i,ff in enumerate(fac):
        if not admissible(ff):continue
        a=label(ff)
        rows[a].append(i)
        table[i]=divs(ff)
    dd={d:[] for d in range(1,B+1)}
    for p in range(2,B+1):
        if not dd[p]:
            for d in range(p,B+1,p):dd[d].append(p)
    ds=[d for d in range(2,B+1) if prod(dd[d])==d and dd[d][0]>Y and len(dd[d])<=K]
    assert all(d in rows for d in ds if dd[d][0]<=Bp)
    assert all(0 in rows and -1 in rows for _ in (0,))
    s1=sum(fac[i][0]<=B for i in rows[-1])
    assert s1
    order=sorted([a for a in rows if a>1],key=lambda a:(len(dd[a]),-a))
    holds={}
    corr={}
    removed=0
    active=0
    for a in order:
        j=len(dd[a]);t=dd[a][-1]
        holds[a]=lambda v,a=a,t=t,j=j:dd[v][0]>t and (j==K or a*dd[v][0]>B)
        cnt=Counter(d for i in rows[a] for d in table[i])
        assert cnt[a]==len(rows[a])
        for i in rows[a]:
            residual=[p for p in fac[i] if a%p]
            assert residual and residual[0]>t and (j==K or a*residual[0]>B)
        for d in cnt:
            if d==1:continue
            assert len(dd[d])<=j
            if d!=a and len(dd[d])==j:
                assert d>a and dd[d][-1]>t
        vs=[v for v in ds if holds[a](v) and cnt[v]]
        chosen={v for v in vs if t<=U and (j==K or U*a>=B) and a*v<=R}
        assert j==K or not chosen
        removed+=len(chosen)
        active+=len(vs)
        corr[a]=(cnt,vs,chosen)
    def lift(f):
        lam={1:Q(f[0])}
        for d in ds:
            if dd[d][0]>Bp:lam[d]=(f[-1]-f[0])*Q(len(rows[-1]),s1)
        for a in order:
            cnt,vs,chosen=corr[a]
            lam[a]=f[a]-sum((lam[d]*Q(n,len(rows[a])) for d,n in cnt.items() if d!=a),Q(0))
        assert set(lam)==set(ds)|{1}
        return lam
    prime={a:int(a==0) for a in rows}
    alt={a:(a%3)-1 for a in rows}
    ca=lift(prime);cb=lift(alt);cc=lift({a:prime[a]+alt[a] for a in rows})
    assert all(cc[d]==ca[d]+cb[d] for d in ca)
    def verify(f,lam):
        changed=0; nonzero=0
        for a,inds in rows.items():
            residual=[f[a]-sum((lam[d] for d in table[i]),Q(0)) for i in inds]
            assert sum(residual)==0
            nonzero+=sum(t!=0 for t in residual)
            if a==0:assert not any(residual)
            if a<1:continue
            cnt,vs,chosen=corr[a]
            coeff={v:sum((lam[d*v] for d in divs(dd[a]) if d*v in lam),Q(0)) for v in vs}
            def alternative(keep):
                center=sum((coeff[v]*cnt[v] for v in keep),Q(0))/len(inds)
                return [center-sum((coeff[v] for v in table[i] if v in keep),Q(0)) for i in inds]
            via=alternative(set(vs))
            assert via==residual
            shortened=alternative(set(vs)-chosen)
            assert sum(shortened)==0
            changed+=sum(x!=y for x,y in zip(residual,shortened))
        return nonzero,changed
    p=verify(prime,ca)
    q=verify(alt,cb)
    print("toy",X,Y,B,Bp,K,len(table),len(order),active,removed,p,q)
for K in (1,2,3,4):
    toy(65536,1,235,65,K,13,220)
for K in (1,2,3):
    toy(32768,2,171,49,K,19,165)

def boundary_toy():
    X=2**20;B=1000;Bp=700;maxa=7
    assert B**2<X and (B//maxa)**3>2*X and Bp**3>2*X
    A=bytearray([1])*(2*X+2)
    A[0]=A[1]=0
    for p in range(2,isqrt(2*X+1)+1):
        if A[p]:A[p*p::p]=bytes(len(A[p*p::p]))
    def num(a):
        return A.count(1,X//a+1,2*X//a+1)
    s=s1=0
    for p in range(Bp+1,isqrt(2*X)+1):
        if A[p]:
            n=A.count(1,max(p,X//p)+1,2*X//p+1)
            s+=n
            if p<=B:s1+=n
    assert s1 and s>s1
    lam={1:Q(1)}
    mu={1:1}
    labels=[2,3,5,6,7]
    def divisors(a):return [d for d in range(1,a+1) if a%d==0]
    def H(a):return sum((lam[d] for d in divisors(a)),Q(0))
    for a in labels:
        mu[a]=-sum(mu[d] for d in divisors(a) if d!=a)
    for q in range(B//maxa+1,B+1):
        if A[q]:lam[q]=-Q(1) if q<=Bp else -Q(s,s1)
    sample=0;strip=0;pairs=0
    for a in labels:
        primes=[p for p in range(B//a+1,2*X//B+1) if A[p]]
        # Count the class in (67) by sieving the residual interval directly.
        limit=2*X//a
        marked=bytearray([1])*(limit+1)
        for p in range(2,B//a+1):
            if A[p]:marked[p::p]=bytes(len(marked[p::p]))
        for p in primes:
            if p*p<=limit:marked[p*p]=0
        Na=marked.count(1,X//a+1,limit+1)
        counts=Counter();ns=0
        for i,p in enumerate(primes):
            if p*p>limit:break
            for q in primes[i+1:]:
                if p*q>limit:break
                if p*q>X//a:
                    ns+=1
                    if p<=B:counts[p]+=1
                    if q<=B:counts[q]+=1
        assert Na==num(a)+ns
        for q in primes:
            if q>B:break
            for b in divisors(a):
                if b*q>B:continue
                # q>cube root means the entire class at bq has a single prime cofactor.
                assert (q**3>2*X) and num(b*q)>0
                if b>1:
                    lam[b*q]=-H(b)-sum(lam[j*q] for j in divisors(b) if j<b)
                    assert H(b*q)==0
                assert lam[b*q]==-lam[b]+mu[b]*H(q)
                sample+=1
        def J(v):
            return sum((lam[d]-mu[d]*H(v) for d in divisors(a) if d*v<=B),Q(0))
        target=sum((J(q)*n for q,n in counts.items()),Q(0))/Na
        lam[a]=target-sum(lam[d] for d in divisors(a) if d<a)
        assert H(a)==target
        direct=Na*H(a)
        p=next(z for z in labels if a%z==0)
        for q,n in counts.items():
            direct+=sum(lam[d*q] for d in divisors(a) if d*q<=B)*n
            for d in divisors(a//p):
                if d*p*q<=B:
                    assert lam[d]+lam[d*p]==sum(mu[d//c]*H(c*p) for c in divisors(d))
                    pairs+=1
                elif d*q<=B:
                    assert d*p*q>B
                    strip+=1
        assert direct==0
        print('class',a,Na,ns,float(target))
    assert pairs>0 and strip>0
    print('replacement,paired,boundary',sample,pairs,strip)
boundary_toy()
def extended_rows():
    X=2**20
    P=bytearray([1])*(2*X+1)
    P[:2]=bytes(2)
    for q in range(2,isqrt(2*X)+1):
        if P[q]:P[q*q::q]=bytes(len(P[q*q::q]))
    primes=[q for q in range(136,2*X//(2*136)+1) if P[q]]
    n_in=n_out=eq=0
    for a in (2,3,5,6,7):
        ds=[d for d in range(1,a+1) if a%d==0]
        vals={d:Q((-1)**d*(d+4),d+1) for d in ds}
        H=sum(vals.values())
        for B in (950,970,978,990,1000):
            assert B*B<X and 135*a<=B
            J={q:sum(vals[d] for d in ds if q*d<=B) for q in primes}
            for i,p in enumerate(primes):
                if a*p*p>2*X:break
                for q in primes[i+1:]:
                    if a*p*q>2*X:break
                    if a*p*q<=X:continue
                    value=-H+J[p]+J[q]
                    if p*a<=B:
                        assert q>B and value==0
                        n_out+=1
                        eq+=p*a==B
                    else:
                        assert value== -H+sum(vals[d] for d in ds for r in (p,q) if d*r<=B)
                        n_in+=1
    assert n_in*n_out*eq
    print("active,outside,equality",n_in,n_out,eq)
extended_rows()
def check_analytic():
    from decimal import Decimal as D,localcontext
    from random import Random
    rng=Random(20261223)
    with localcontext() as ctx:
        ctx.prec=48
        tchecks=faces=0
        err=D("1e-40")
        for j in range(1,8):
            for b in (D(".49"),D(".495"),D(".5")):
                for trial in range(6):
                    ts=[D(rng.randrange(1,300)) for i in range(j)]
                    if trial%2==0:ts[0]=0
                    ts=[v*D(".15")/max(sum(ts),D(1)) for v in ts]
                    def subs(m):
                        d=m
                        while d:
                            yield d
                            d=(d-1)&m
                        yield 0
                    masks=range(1<<j)
                    sign=[(-1)**bin(m).count('1') for m in masks]
                    x=[sum((v for i,v in enumerate(ts) if (m>>i)&1),D(0)) for m in masks]
                    A=[1-(b-v).ln() for v in x];C=[-(1-b-v).ln() for v in x]
                    diag=[v-C[0] for v in A]
                    K=[];u=[]
                    def g(z):return (z*66/((1-z)*34)).ln()
                    scale=g(D(".5"))/g(b)
                    for m in masks:
                        K.append(sum(sign[m^d]*C[d] for d in subs(m)))
                        if m:assert K[m]>=-err
                        u.append((sign[m]*diag[0]*scale+sum(K[d]*u[m^d] for d in subs(m) if d))/diag[m])
                        orig=sum(u[d]*(A[d]-C[m^d]) for d in subs(m))
                        assert abs(orig-(0 if m else diag[0]*scale))<err
                        assert abs(sum(K[d] for d in subs(m))-C[m])<err
                        assert D(".47")*scale<sign[m]*u[m]<=scale+err
                        if trial%2==0 and (m&1):
                            assert abs(u[m]+u[m^1])<err
                            faces+=1
                        tchecks+=1
        print("analytic,zero faces",tchecks,faces)
check_analytic()
def rank_midpoints():
    from math import log,comb,fsum
    from array import array
    end=2**21
    fac=array('I',[0])*(end+1)
    for p in range(2,isqrt(end)+1):
        if not fac[p]:
            for n in range(p*p,end+1,p):
                if not fac[n]:fac[n]=p
    for X in (2**12,2**16,2**20):
        def row(n):
            if not fac[n]:return (-1,0.)
            v=n;ps=[]
            while v>1:
                p=fac[v] or v
                v//=p
                if v%p==0:return (0,0.)
                ps.append(p)
            k=len(ps);L=log(n)
            divs=[1]
            for p in ps:
                divs.extend([-p*d for d in divs])
            val=fsum((1 if d>0 else -1)*(1-2*log(abs(d))/L) for d in divs if d*d<n)
            if k%2:
                assert abs(val)<2e-13
                return (0,0.)
            if k==2:assert abs(val-2*log(ps[0])/L)<2e-13
            if k==4:assert abs(val+4*max(0,min(log(ps[0])/L,.5-log(ps[-1])/L)))<2e-13
            return (k,val)
        pending=[None,None];coef=defaultdict(list);mass=Counter();tw=0;pos=neg=0
        for n in range(X+1,2*X+1):
            j,f=row(n)
            t=pending[n%2]
            pending[n%2]=(j,f)
            if t is None:continue
            h,g=t
            if j==h==-1:tw+=1
            if min(j,h)<2:continue
            k=(j+h-4)//2
            coef[k].append(f*g);mass[k]+=1
            pos+=f*g>1e-12
            neg+=f*g< -1e-12
        z=1.320323631693739*X/log(X)**2
        coeff=[fsum(coef[k]) for k in range(max(coef)+1)]
        assert coeff[0]>=0 and coeff[1]<=0
        print("rank",X,tw,sum(mass.values()),pos,neg,[round(c/z,6) for c in coeff],round(sum(coeff)/z,6))
        for m in range(5):
            left=fsum(coeff[k]*sum(comb(k,i) for i in range(m+1))*2**(-k) for k in range(len(coeff)))
            vals=coeff[:];right=0
            for i in range(m+1):
                right+=fsum(v*.5**(k+i) for k,v in enumerate(vals))
                vals=[v*k/(i+1) for k,v in enumerate(vals) if k]
            assert abs(left-right)<1e-9
    R=Q(28,25);tests=0
    for theta in (Q(0),Q(1,8),Q(1,2),Q(3,4),Q(9,10)):
        for k in range(81):
            w=Q(0)
            for m in range(k+1):
                w+=comb(k,m)*theta**(k-m)*(1-theta)**m
                assert 0<=1-w<=R**k*((1-theta)/(R-theta))**(m+1)
                tests+=1
    assert Q(28,25)<Q(9,8) and (Q(3,2)-Q(6,100))**2>2
    assert (Q(3,2)-Q(25,1000))**2>2*Q(104,100)**2
    assert 2*sum(Q(3,28)**(2*i+1)/(2*i+1) for i in range(2))>Q(212,1000)
    assert Q(2,51)>Q(39,1000)
    print("Taylor bounds",tests)
rank_midpoints()
def cot_bound():
    # atan(1/n) enclosed by adjacent partial sums
    def at(n,k):
        return sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(k))
    assert 16*at(5,9)-4*at(239,4)<Q(355,113)
    from math import factorial
    N=4096;scale=10**10
    acc=0
    for i in range(1,N+1):
        x=Q(i*355,N*226)
        a=[x**(2*j)/factorial(2*j+1) for j in range(12)]
        top=sum(a[:-1])+2*a[-1]
        bot=sum(a[::2])-sum(a[1::2])
        assert bot>0
        u=scale*(top/bot)**2
        acc+=(u.numerator+u.denominator-1)//u.denominator
    bound=Q(acc,N*scale)
    assert bound<Q(1983,1000)
    assert Q(504,1000)*bound<1 and Q(254,1000)*bound**2<1
    print('upper',float(bound),acc)
cot_bound()
def six_bound():
    from math import comb,factorial as fact
    M=48
    row=[1]+[0]*M
    D=10**48
    def up(a,b):return (a+b-1)//b
    def ceilq(r):return up(r.numerator*D,r.denominator)
    weights=[(D,0)]
    for k in range(1,6):
        row=[sum(row[i]*fact(l-i) for i in range(l+1)) for l in range(M+1)]
        def moment(j):
            return sum(Q(row[l],fact(k+l-1)*(k+l+j)*(k+l+j+1)) for l in range(M))+Q(row[M],fact(k+M-1)*(k+M+j))
        weights.append((ceilq(moment(0)-moment(1)),ceilq(moment(1))))
    def lowlog(a,b):
        z=D*(a-b)//(a+b)
        assert 0<=z<=D//3
        w=z
        res=0
        for l in range(52):
            res+=2*(w//(2*l+1))
            w=w*z*z//(D*D)
        return res
    # 2 atanh(1/3)=log 2
    ln2=sum(Q(2,3**(2*l+1)*(2*l+1)) for l in range(56))
    lo=int(ln2*D)
    hi=lo+2
    assert ln2+Q(3,3**113)<Q(hi,D)
    N=16384
    ge=sum(D//i for i in range(1,N+1))-14*hi-up(D,2*N)
    assert ge>57721566*D//10**8
    def value(k,j):
        # y = (1+j/N0)*2^k
        a,b=(N0+j)<<max(0,k),N0<<max(0,-k)
        loglo=lowlog(N0+j,N0)+k*(lo if k>=0 else hi)
        loexp=hiexp=D
        lowterm=hiterm=D
        ei=-ge-loglo
        for l in range(1,112):
            lowterm=lowterm*a//(l*b)
            hiterm=up(hiterm*a,l*b)
            loexp+=lowterm
            hiexp+=hiterm
            ei+=up(hiterm,l) if l%2 else -(lowterm//l)
        hiexp+=hiterm
        assert ei>0
        V=up(hiexp*ei,D)
        iy=up(D*D,loexp)
        iy0=D*D//hiexp
        factor=up((D-iy0)*b,a)
        for k in range(6):
            w0,w1=weights[k]
            val=up(factor*iy**2*(w0*iy+w1*D)*V**(5-k),D**(9-k))
            yield val
    assert Q(1,2**44)*sum(Q(fact(5)*18**(5-i),fact(5-i)*2**(i+1)) for i in range(6))/30<Q(1,10**8)
    N0=512
    total=[0]*6
    for k in range(-22,4):
        for j in range(N0):
            # multiply by (right^2-left^2)/2
            diff=(2*(N0+j)+1)<<(2*k+44)
            for i,z in enumerate(value(k,j)):
                total[i]+=z*diff
    upper=[Q(comb(5,i)*z,30*D*2*N0**2*2**44) for i,z in enumerate(total)]
    print('rank six upper', [float(v) for v in upper],float(sum(upper)))
    assert sum(upper)+Q(2,10**8)<Q(117,1000)
six_bound()
def check_sign_geometry():
    from math import isqrt
    from random import Random
    from itertools import combinations_with_replacement
    def mid(t):
        vals=[1]+[0]*sum(t)
        for h in t:
            for i in range(len(vals)-1,h-1,-1):vals[i]-=vals[i-h]
        return sum(max(0,sum(t)-2*i)*v for i,v in enumerate(vals))
    def exact_mid(t):
        subs=[(0,1)]
        for h in t:subs.extend([(x+h,-v) for x,v in subs])
        return sum(max(0,sum(t)-2*i)*v for i,v in subs)
    case=Counter()
    for t in combinations_with_replacement(range(1,16),6):
        s=sum(t)
        g=mid(t)
        y=s-2*t[-1]
        assert max(0,-g)==2*max(0,y-sum(max(0,y-2*i) for i in t[:-1]))
        if g<0:assert s<3*t[-1] and 2*t[-1]<s
        case[(g>0)-(g<0)]+=1
    print('six lists',case)
    rng=Random(26028)
    checks=0
    for j in range(2,11):
        for i in range(100):
            t=sorted(rng.choices(range(1,100),k=j))
            s=sum(t);a=t[0];J=max(j,6)
            coeff={0:1}
            for x in t:
                for y,v in list(coeff.items()):
                    coeff[y+x]=coeff.get(y+x,0)-v
            scale=10**55
            lower=upper=0
            for y,v in coeff.items():
                if not v or y==0:continue
                rad=isqrt((scale**2*y)//s)
                w=-v*max(0,49*s-100*y)**J
                lower+=min(w*rad,w*(rad+1))
                upper+=max(w*rad,w*(rad+1))
            # Q>=sqrt(a/s)g(a/s)/(2 sqrt(pi log(2J))). Check a weaker rational lower bound.
            assert lower>=0
            if j>=3:
                assert 10*lower>=(isqrt(scale**2*a//s)+1)*max(0,49*s-100*a)**J
                assert lower*(8**(J+1))*s>=abs(exact_mid(t))*scale*(49*s)**J
            checks+=1
    print('sign tests',checks)
    def low(a,b,count=12):
        z=Q(a-b,a+b)
        return 2*sum(z**(2*i+1)/(2*i+1) for i in range(count))
    bound=low(14,9)*low(2,1)*2*low(29,18)*100/47
    assert bound>Q(60,100)
    assert low(21,20)>Q(48,1000)
    assert Q(3,2)**2>2*Q(21,20)**2
    assert 2<(Q(3,2)-Q(8,100))**2
    def less_log(x,numer,denom):
        t=Q(numer,denom)
        from math import factorial
        assert sum(t**i/factorial(i) for i in range(40))>x
    less_log(40,37,10);less_log(32,347,100)
    assert Q(24,100)+Q(347,4000)-Q(3,8)<-Q(48,1000)
    print('positive family lower',float(bound))
check_sign_geometry()
def band_test():
    from itertools import product,combinations
    from math import factorial
    from random import Random
    rng=Random(15039)
    # Synthetic distinct labels, two per band, with nontrivial integer multipliers.
    success=empty=multi=last=0
    for test in range(1000):
        k=1+test%4
        bands=[list(range(2*i,2*i+rng.randrange(3))) for i in range(20)]
        lists=[list(range(r,20,4)) for r in range(4)]
        def total(i):return len(bands[i])
        counts=[sum(total(i)>0 for i in g) for g in lists]
        I=next((i for i,c in enumerate(counts) if c>=k),None)
        values=[rng.choice([-3,-1,1,2]) for i in range(40)]
        primes={p for b in bands for p in b}
        target=prod(values[p] for p in primes) if I is not None else 0
        multiplicity=Q(0);rhs=Q(0);choices=0
        for r,g in enumerate(lists):
            for T in combinations(g,k):
                for a in product(*(bands[i] for i in T)):
                    v=primes-set(a)
                    occup=[sum(p in v for p in b) for b in bands]
                    if any(sum(occup[i]>0 for i in earlier)>=k for earlier in lists[:r]):continue
                    if any(occup[i] for i in g if i<max(T) and i not in T):continue
                    rho=Q(1,prod(1+occup[i] for i in T))
                    rhs+=rho*prod(values[p] for p in v)*prod(values[p] for p in a)
                    multiplicity+=rho
                    choices+=1
                    assert I==r and T==tuple(i for i in g if bands[i])[:k]
        assert multiplicity==int(I is not None) and target==rhs
        success+=int(I is not None)
        empty+=int(I is None)
        last+=int(I==3)
        multi+=int(choices>1)
    assert min(success,empty,multi,last)>0
    print('selected,miss,multiple,last',success,empty,multi,last)
    # exp(11.5)<120000 from exp(1)<2.72 and exp(1/2)<1.65
    assert sum(Q(1,factorial(i)) for i in range(10))+Q(2,factorial(10))<Q(272,100)
    assert Q(272,100)**11*Q(165,100)<120000
    assert Q(24,1000)*Q(21,2)>Q(25,100)
band_test()
from collections import Counter
def test_mask_and_law():
    from itertools import product
    from random import Random
    from math import prod
    from fractions import Fraction as Q
    rng=Random(2612256)
    pp=(2,3,5,7,11,13,17,19)
    n=len(pp);m=1<<n
    def idx(i):return [j for j in range(n) if i>>j&1]
    phi=[prod(pp[j]-1 for j in idx(i))for i in range(m)]
    den=[prod(pp[j] for j in idx(i))for i in range(m)]
    def subsets(i):
        a=i
        while True:
            yield a
            if not a:return
            a=(a-1)&i
    subs=[list(subsets(i)) for i in range(m)]
    for trial in range(12):
        a=[0 if i&7 else rng.randint(-10,10) for i in range(m)]
        b=[sum((-1)**(bin(i^j).count('1'))*a[j] for j in subs[i]) for i in range(m)]
        c=[0 if i&7 else rng.randint(-3,3) for i in range(m)]
        combo=[0]*m
        for i in range(m):
            if b[i]:
                for j in range(m):
                    if c[j]:combo[i|j]+=b[i]*c[j]
        for i in range(m):
            assert sum(b[j] for j in subs[i])==a[i]
            assert sum(combo[j] for j in subs[i])==a[i]*sum(c[j] for j in subs[i])
            assert b[i]==(-1)**(bin(i&7).count('1'))*b[i&~7]
        ratio=prod(Q(p,p-1) for p in pp[:3])*prod(Q(p-2,p-1) for p in pp[1:3])
        ordinary=sum(Q(b[i],den[i]) for i in range(m))
        assert sum(Q(b[i],phi[i&7]*den[i&~7]) for i in range(m) if not i&1)==ratio*ordinary
        assert ordinary==prod(Q(p-1,p) for p in pp)*sum(Q(a[i],phi[i]) for i in range(m))
    print('mask cases',m*12)
    X=65536
    def fac(t):
        factors=[];mu=1;q=2
        while q*q<=t:
            if not t%q:
                factors.append(q);mu=-mu;t//=q
                while not t%q:
                    mu=0;t//=q
            q+=1
        if t>1:factors.append(t);mu=-mu
        return factors,mu
    data=[fac(i) for i in range(X+1,2*X+1)]
    for lo,hi in [(3,53),(5,97),(7,151)]:
        B=[(p,mu) for p,mu in data if p[0]>2]
        high=sum(mu**2 for p,mu in B if p[0]>hi)
        med=sum(mu**2 for p,mu in B if lo<p[0]<=hi)
        c=Q(high,med)
        assert 0<c<1
        freq=Counter();mix=Counter()
        for p,mu in B:
            s=Q(mu)*(1 if p[0]>hi else -c if p[0]>lo else 0)
            assert -1<=s<=1
            if len(p)==1 and mu==-1:assert s==-1
            freq[s]+=1
            mix[tuple(q for q in p if q<=lo)]+=s*mu
        assert all(not x for x in mix.values())
        for lam in [-1,Q(-1,2),0,Q(1,2),1]:
            a=sum(f*g*(1+lam*s*t) for s,f in freq.items() for t,g in freq.items())
            assert a==len(B)**2+lam*sum(f*s for s,f in freq.items())**2
            assert all(1+lam*s*t>=0 for s,t in product(freq,repeat=2))
            if lam==-1:assert (1+lam*(-1)*(-1))==0
        print('paired',lo,hi,c,len(B),len(mix))
test_mask_and_law()
def check_new_exponent():
    from decimal import Decimal as D,localcontext
    from fractions import Fraction
    from random import Random
    from math import factorial
    rng=Random(261228)
    with localcontext() as ctx:
        ctx.prec=58
        tests=negative=0
        for j in range(2,11):
            for i in range(50):
                J=max(6,j);l=D(40*J)
                alpha=1-1/l;b=D(".5")-1/l
                terms=sorted(rng.choices(range(1,111),k=j))
                total=sum(terms)
                coeff={0:1}
                for h in terms:
                    for x,v in list(coeff.items()):
                        coeff[x+h]=coeff.get(x+h,0)-v
                signed=sum(v*max(0,total-2*x) for x,v in coeff.items())
                q=sum(-v*(D(x)/total)**alpha*(1-D(x)/(total*b))**J for x,v in coeff.items() if x and x<total*b and v)
                assert q>=0
                if j>=3:assert q*2**J*l**3>=2*abs(signed)/D(total)
                negative+=signed<0
                tests+=1
        print("modified tests",tests,negative)
    for J in range(4,121):
        l=40*J;b=Fraction(1,2)-Fraction(1,l)
        d=Fraction(l+1,l)/b
        assert max(2**j/(1-d/j)**J for j in range(4,J+1))<64*2**J
    print("endpoint checks",sum(J-3 for J in range(4,121)))
    assert 2*Fraction(1,41)*Fraction(24,1000)>Fraction(11,10000)
check_new_exponent()
def signed_rows():
    from fractions import Fraction as Q
    from itertools import permutations,product
    from math import factorial
    from random import Random
    rng=Random(170018)
    total=0
    for n in range(2,8):
        for u in range(5):
            x=[rng.randrange(-7,8) for _ in range(n)]
            y=[rng.randrange(-7,8) for _ in range(n)]
            s=[1 if rng.randrange(2) else -1 for _ in x]
            t=[1 if rng.randrange(2) else -1 for _ in y]
            ds=[sum(a*b for a,b in zip(x,v)) for v in permutations(y)]
            mean=Q(sum(x)*sum(y),n)
            assert sum(ds)==mean*factorial(n)
            def ss(seq):return sum(a*a for a in seq)-Q(sum(seq)**2,n)
            assert Q(sum(d*d for d in ds),factorial(n))-mean**2==ss(x)*ss(y)/(n-1)
            # Hold the two sign lists fixed and move only values on positive signs.
            a=[i for i in range(n) if s[i]>0]
            b=[i for i in range(n) if t[i]>0]
            if not a or not b:continue
            common=set(a)&set(b)
            assert 4*len(common)==n+sum(s)+sum(t)+sum(i*j for i,j in zip(s,t))
            value=Q(len(common)*sum(x[i] for i in a)*sum(y[i] for i in b),len(a)*len(b))
            # Cyclic rotations already have uniform one-position marginals.
            observed=sum(sum(x[a[(a.index(i)+p)%len(a)]]*y[b[(b.index(i)+q)%len(b)]] for i in common) for p in range(len(a)) for q in range(len(b)))
            assert observed==value*len(a)*len(b)
            total+=1
    repaired=0
    for n in range(1,9):
        for a,b,t in product(range(n+1),repeat=3):
            if a+b>n or t>min(a,b):continue
            first=[1]*a+[0]*(n-a)
            second=[1]*t+[0]*(a-t)+[1]*(b-t)+[0]*(n-a-b+t)
            for i in range(t):
                k=n-1-i
                assert not first[k] and not second[k]
                second[k],second[i]=second[i],second[k]
            assert sum(second)==b and not any(x*y for x,y in zip(first,second))
            repaired+=1
    print('variance, fixed signs, repairs',30,total,repaired)
signed_rows()
def verify_two_cutoffs():
    from array import array
    from math import log,fsum,isqrt,factorial
    from fractions import Fraction as Q
    from itertools import permutations
    from random import Random
    rng=Random(2819)
    for size in range(2,8):
        for _ in range(8):
            a=[rng.randrange(-4,8) if 2*i<size else 0 for i in range(size)]
            b=[rng.randrange(-4,8) if 2*i+1<size else 0 for i in range(size)]
            rng.shuffle(b)
            m=Q(sum(a)*sum(b),size)
            vals=[sum(i*j for i,j in zip(a,v)) for v in permutations(b)]
            assert sum(vals)==m*factorial(size)
            x={i for i in range(size) if a[i]}
            y={i for i in range(size) if b[i]}
            z=b[:]
            for i,j in zip(sorted(x&y),sorted(set(range(size))-(x|y))):
                z[i],z[j]=z[j],z[i]
            assert sorted(z)==sorted(b) and all(i*j==0 for i,j in zip(a,z))
            assert sum((Q(i)-Q(sum(a),size))*(Q(j)-Q(sum(b),size)) for i,j in zip(a,b))==sum(i*j for i,j in zip(a,b))-m
    for u in range(3,120):
        v=Q(u,2)
        for i in range(41):
            t=Q(i,8)
            assert (v*v-2*v+t)*t-(v-2+t)**2==(v-2)**2*(t-1)
    print("permutation and determinant cases",48,117*41)
    end=2**22
    small=array('I',[0])*(end+1)
    for p in range(2,isqrt(end)+1):
        if not small[p]:
            for n in range(p*p,end+1,p):
                if not small[n]:small[n]=p
    for e in (14,17,19,21):
        X=2**e
        def row(n):
            if not small[n]:return (True,-1,n,0.)
            if small[n]<=3:return (False,0,0,0.)
            ps=[];v=n
            while v>1:
                p=small[v] or v
                ps.append(p);v//=p
                if v%p==0:return (False,0,0,0.)
            if len(ps)%2:return (False,-1,ps[0],0.)
            if ps[0]<=47:return (False,1,ps[0],0.)
            div=[1]
            for p in ps:div.extend([-p*d for d in div])
            F=fsum((1 if d>0 else -1)*(1-2*log(abs(d))/log(n)) for d in div if d*d<n)
            return (False,1,ps[0],0. if abs(F)<1e-12 else F)
        left=row(X+1);u=[];v=[];a=[];b=[];T=0
        for n in range(X+1,2*X-1,2):
            right=row(n+2)
            T+=int(left[0] and right[0])
            if left[1]==right[1]==1:
                u.append(left[3]);v.append(right[3])
            if not left[0] and not right[0] and min(left[2],right[2])>47:
                a.append(left[3]);b.append(right[3])
            left=right
        assert len(a)>0 and len(u)>0
        w=fsum(i*j for i,j in zip(u,v))
        assert abs(w-fsum(i*j for i,j in zip(a,b)))<1e-9
        ids={i for i,j in enumerate(u) if j};jds={i for i,j in enumerate(v) if j}
        free=set(range(len(u)))-(ids|jds)
        print("capacity",e,len(free),len(ids&jds));assert len(free)>=len(ids&jds)
        alt=v[:]
        for i,j in zip(sorted(ids&jds),sorted(free)):alt[i],alt[j]=alt[j],alt[i]
        assert sorted(alt)==sorted(v) and all(not i*j for i,j in zip(u,alt))
        print("cutoffs",e,T,len(u),len(a),len(ids&jds),round(w,5),round(fsum(u)*fsum(v)/len(u),5),round(fsum(a)*fsum(b)/len(a),5))
verify_two_cutoffs()
def verify_endpoint_weights():
    from fractions import Fraction as Fr
    from math import factorial as fac,comb,prod
    from itertools import combinations_with_replacement as cwr
    from random import Random
    def diff(t,m,H):
        p={0:1}
        for a in t:
            for i,v in list(p.items()):p[i+a]=p.get(i+a,0)-v
        return sum(v*max(0,H-i)**m for i,v in p.items())
    cases=zero=0
    for length in range(2,9):
        for t in cwr(range(1,8),length):
            u=tuple(2*a for a in t);s=sum(t)
            for m in range(max(1,length-2),length+1):
                for h in (s,s-1):
                    d=diff(u,m,h)
                    assert 0<=d<=h**m
                    if length==m+2 and h==s:
                        assert d==0
                        zero+=1
                    if length<=m:
                        den=h**m
                        p=[max(0,h-v)**m for v in u]
                        assert d>=den-sum(p)
                        assert d*(den+sum(p))<=den**2
                    cases+=1
    for m in range(1,61):
        l=m+1;H=10*l
        t=[2]*l+[H-l,H-l]
        c=sum((-1)**i*comb(l,i)*max(l-2*i,0)**m for i in range(l+1))
        assert c>0 and diff(t,m,H)==-2*c
    print('degree lists, equalities, witnesses',cases,zero,60)
    # Integrate (452) exactly. On the lower triangle the monomial t^i
    # on [0,h] has integral h^(i+2)/((i+1)(i+2)) and (t+u)^i
    # has integral h^(i+2)/(i+2). On the upper triangle use reflection.
    h=Fr(1,2)
    rng=Random(251226)
    for n in range(1,21):
        for _ in range(40):
            f=[0]+[rng.randint(-20,20) for _ in range(n)]
            f[0]=-sum(f[i]*h**i for i in range(1,n+1))
            p=-f[1];g=[0]+[(i+1)*f[i+1] for i in range(1,n)]
            lower=sum(v*h**(i+2)*(Fr(2,(i+1)*(i+2))-Fr(1,i+2)) for i,v in enumerate(g))
            gr=[sum(g[j]*comb(j,i)*h**(j-i)*(-1)**i for j in range(i,n)) for i in range(n)]
            higher=sum(2*v*h**(i+2)/((i+1)*(i+2)) for i,v in enumerate(gr))
            higher+=sum(v*h**(i+2)/(i+2) for i,v in enumerate(g))-p*h*h
            assert (lower+higher)/h**2==p-4*f[0]
    for i in range(1,101):
        for j in range(1,101):
            u,v=2*i-4,2*j-4
            assert 4*i*j-2*i-2*j==8+u+v+u*j+i*v
    print("boundary integrals, offsets",800,10000)
verify_endpoint_weights()
def finite_kernel_rows():
    from math import log,fsum,isqrt
    from array import array
    limit=2**22
    fac=array('I',[0])*(limit+1)
    for p in range(2,isqrt(limit)+1):
        if not fac[p]:
            for x in range(p*p,limit+1,p):
                if not fac[x]:fac[x]=p
    for e in [13,16,19,21]:
        X=2**e;L=log(X);U=.40*L
        nprime=0;total=[];extra=0
        pairs=[]
        prev=None
        def row(n):
            nonlocal nprime,extra
            if not fac[n]:
                nprime+=1
                return None
            if fac[n]<=3:return None
            ps=[];v=n
            while v>1:
                p=fac[v] or v;v//=p
                if not v%p:return None
                ps.append(p)
            ds=[1]
            for p in ps:ds.extend([-p*d for d in ds])
            def weight(s):
                return fsum((1 if d>0 else -1)*s(log(abs(d))) for d in ds)
            z=weight(lambda t:max(0.,1-t/U)**4)
            if len(ps)<=6:
                assert -1e-12<=z<=1+1e-12
                if len(ps)>4:extra+=1
                total.append(z)
            else:z=0
            return z
        for n in range(X+1,2*X,2):
            here=row(n)
            if here is not None and prev is not None:
                pairs.append(here*prev)
            prev=here
        Z=1.320323631693739*X/L**2
        M=fsum(total)
        rx=fsum(pairs)*X/1.320323631693739/M**2
        floor=1-(nprime/M)**2
        print('positive',e,nprime,len(total),extra,len(pairs),round(rx,7),round(floor,7))
finite_kernel_rows()
def certify_boundary():
    from fractions import Fraction as Q
    from math import factorial as fact,comb
    class I:
        def __init__(self,a,b=None):
            if isinstance(a,I):self.a,self.b=a.a,a.b
            else:self.a,self.b=Q(a),Q(a if b is None else b)
            assert self.a<=self.b
        def __neg__(self):return I(-self.b,-self.a)
        def __add__(self,z):
            v=I(z);return I(self.a+v.a,self.b+v.b)
        __radd__=__add__
        def __sub__(self,z):return self+-I(z)
        def __rsub__(self,z):return -self+z
        def __mul__(self,z):
            v=I(z);w=[x*y for x in (self.a,self.b) for y in (v.a,v.b)]
            return I(min(w),max(w))
        __rmul__=__mul__
        def __truediv__(self,z):
            v=I(z);assert v.a*v.b>0
            return self*I(1/v.b,1/v.a)
        def __pow__(self,n):
            return I(1) if n==0 else self*(self**(n-1))
        def inside(self,lo,hi):
            assert Q(lo)<self.a<=self.b<Q(hi)
            return (float(self.a),float(self.b))
    def ein(x,n):return sum((-1)**(i+1)*x**i/(i*fact(i)) for i in range(1,n+1))
    def expneg(x,n):return sum((-x)**i/fact(i) for i in range(n+1))
    lo=Q("0.841747772786025");hi=Q("0.841747772786026")
    lower=sum(Q(2,3**(2*i+1)*(2*i+1)) for i in range(22))
    assert ein(lo,25)<lower<lower+Q(3,3**45)<ein(hi,24)
    x=I(lo,hi)
    e=I(expneg(hi,25),expneg(lo,24))
    u=[0]+[(-1)**n*fact(n-1)*(1-e*sum(x**i/fact(i) for i in range(n))) for n in range(1,5)]
    p=[I(Q(1,2))]
    for n in range(4):
        p.append(sum(comb(n,i-1)*u[i]*p[n-i+1] for i in range(1,n+2)))
    p1=p[1]/x;p2=p[2]/x**2
    c=-p[1]-p[2]/2;d=p[2]+5*p[3]/6+p[4]/8
    cp=2*p1*c+e*(2*e-x)/4
    shift=-c/p1
    C=4*(d+cp*shift+shift**2*p2/2)
    print("slope",p1.inside("-0.3380130","-0.3380129"),"shift",shift.inside("0.4496793","0.4496794"))
    print("C",C.inside("0.1933231","0.1933232"),"zero",(-C/(4*p1)).inside(".14298",".14301"))
    print("baseline",(1-(4*c-1)**2).inside("0.84632","0.84634"))
    for j,want in enumerate([(1,0,0),(0,-1,0),(0,-1,2),(0,0,5),(0,0,3),(0,0,0)]):
        poly=[1,0,0];ans=[0]*3
        for r in range(j+1):
            if r:poly=[poly[0],poly[1]-r*poly[0],poly[2]-r*poly[1]]
            for i in range(3):ans[i]+=(-1)**(j-r)*comb(j,r)*poly[i]
        assert tuple(ans)==want
certify_boundary()
def verify_mark_lists():
    from random import Random
    from math import prod
    from fractions import Fraction as Q
    from itertools import product
    rng=Random(26030)
    checks=dropped=0
    for trial in range(480):
        k=rng.randint(2,8);U=73
        j=rng.randint(1,7);m=rng.randrange(j+1)
        ticks=[rng.randrange(1,10) for _ in range(m)]+[rng.randrange(10,86) for _ in range(j-m)]
        def subs(i):
            v=i
            while v:
                yield v
                v=(v-1)&i
            yield 0
        mu=lambda i:(-1)**bin(i).count('1')
        B=(1<<m)-1
        full=(1<<j)-1
        size=[sum(ticks[v] for v in range(j) if (1<<v)&i) for i in range(full+1)]
        w=[max(0,U-t)**k for t in size]
        V=sum(mu(i)*w[i] for i in subs(full))
        exact=[0]*(B+1);truncated=exact[:]
        for q in subs(full):
            b=q&B;c=q^b
            for r in subs(b):
                u=mu(b^r)*mu(c)*sum(mu(e)*w[e|c] for e in subs(r))
                exact[r]+=u
                if size[q]<=U:truncated[r]+=u
        assert exact==[0]*B+[V]
        err=sum(abs(x-y) for x,y in zip(exact,truncated))
        assert err<=4**j*min(U,9*m)**k
        checks+=len(exact);dropped+=int(err>0)
    print('marked expansions',checks,dropped)
    for m in range(2,7):
        weights=[rng.randint(1,17) for _ in range(m)];sm=sum(weights)
        for d in (Q(-1,2)*Q(weights[0],sm)**2,Q(0),Q(1,10)):
            P=[Q(v,sm) for v in weights]
            r=[(v+d*int(i==0))/(1+d) for i,v in enumerate(P)]
            joint=[[(a*b+d*int(i==j==0))/(1+d) for j,b in enumerate(P)] for i,a in enumerate(P)]
            C=[[joint[i][j]-r[i]*r[j] for j in range(m)] for i in range(m)]
            for i,j in product(range(m),repeat=2):
                assert C[i][j]==d*(int(i==0)-P[i])*(int(j==0)-P[j])/(1+d)**2
            val=max(sum(abs(sum(a*b for a,b in zip(row,sign))) for row in C) for sign in product([-1,1],repeat=m))
            assert val==4*abs(d)*(1-P[0])**2/(1+d)**2
    print("covariance models",15)
verify_mark_lists()
def verify_bit_rows():
    from array import array
    from math import log,fsum,isqrt
    end=2**22
    fac=array('I',[0])*(end+1)
    for q in range(2,isqrt(end)+1):
        if not fac[q]:
            for v in range(q*q,end+1,q):
                if not fac[v]:fac[v]=q
    for e in (14,17,19,21):
        X=2**e;U=.49*log(X);k=3
        scale=k/U
        a=.8417477727860252+.4496793385687768/k
        a2=a+1/(4*k*k)
        def row(n):
            if not fac[n] or fac[n]<=2:return None
            v=n;ps=[]
            while v>1:
                q=fac[v] or v
                ps.append(q);v//=q
                if not v%q or len(ps)>k:return None
            ds=[1]
            for q in ps:ds.extend([-q*d for d in ds])
            w=fsum((1 if d>0 else -1)*max(0,1-log(abs(d))/U)**k for d in ds)
            assert -1e-12<=w<=1+1e-12
            return (w,scale*log(ps[0]))
        prev=None
        accum=[[],[],[],[],[],[]]
        count=0
        for n in range(X+1,2*X,2):
            curr=row(n)
            if prev and curr:
                count+=1
                x=prev[1];y=curr[1];val=prev[0]*curr[0]
                accum[int((x>a)!=(y>a))].append(val)
                accum[2+int((x>a2)!=(y>a2))].append(val)
                if (a<x<=a2)!=(a<y<=a2):
                    accum[4+int((y if a<x<=a2 else x)>a2)].append(val)
            prev=curr
        s,d,ss,dd,l,r=map(fsum,accum)
        assert abs(ss-dd-s+d-2*(l-r))<1e-8
        print("bit rows",e,count,[round(v,5) for v in (s,d,ss,dd,l,r)])
verify_bit_rows()
def check_nested():
    from fractions import Fraction as F
    N=40000;D=10**17
    def up(a,b):return -((-a)//b)
    pts=set(range(4,40))
    def e(sign):
        lo=[D]*(N+1);hi=lo[:]
        out={}
        err=up(D,2*N**3)
        for j in range(2,20):
            low=[lo[-1]];high=[hi[-1]]
            for i in range(N):
                t=(j-1)*N+i
                den=2*t*(t+1)
                a=(lo[i]*(t+1)+lo[i+1]*t)//den-err
                b=up(hi[i]*(t+1)+hi[i+1]*t,den)+err
                low.append(max(0,low[-1]+(a if sign>0 else -b)))
                high.append(high[-1]+(b if sign>0 else -a))
            lo,hi=low,high
            for u in (2*j,2*j+1):
                if u in pts:out[u]=(F(lo[(u%2)*N//2],D),F(hi[(u%2)*N//2],D))
        return out
    B=e(1);Dk=e(-1)
    def rect(t,l):
        h=2*t-l
        def band(n):
            return (B[n][0]-Dk[n][1])*2*t/n,(B[n][1]+Dk[n][1])*2*t/n
        L,U=band(l);l0,u0=band(h)
        e=(U-L)/2;f=(u0-l0)/2
        error=4*e*f+e**2
        rlo=l0**2-max((U-l0)**2,(L-l0)**2)-error
        rhi=u0**2+error
        lo=rlo-4*(B[t][1]+Dk[t][1]);hi=rhi-4*(B[t][0]-Dk[t][1])
        print('bounds',t,'l,u',float(L),float(U),'high',float(l0),float(u0),'e,f',float(e),float(f),'rough',float(rlo),float(rhi),'prime',float(2*(B[t][0]-Dk[t][1])),float(2*(B[t][1]+Dk[t][1])),'composite',float(lo),float(hi))
        return lo,hi
    a,b=rect(14,11);c,d=rect(19,15)
    print(float(2*a-d),float(2*b-c),float(a/d),float(b/c))
    assert F("46.06543")<a<b<F("46.06564")
    assert F("92.465006")<c<d<F("92.465008")
    assert 2*a-d>F("-.33415") and 2*b-c<F("-.33374")
    assert a/d>F(".4981931") and b/c<F(".4981954")
    assert c-2*b>F(1,3)
    assert 2*a-d>F("-.334147") and 2*b-c<F("-.33374001")
    assert a/d>F(".49819311") and b/c<F(".49819532")
    r=F(".498196")
    assert (r*c-b)/(1-r)>F(".00012")
    for i,lim in [(11,".001370120"),(14,".000019652"),(15,".000004253"),(17,".000000175")]:
        assert Dk[i][1]<F(lim)
    for n in [11,14,15,17,19,23]:
        print(n,*[float(v) for v in B[n]],float(Dk[n][1]))
    def single(r,s):
        m,M=B[2*r]
        lo=(m-1)*2*(B[s][0]-Dk[s][1])-2*(B[r][1]+Dk[r][1])
        hi=(M-1)*2*(B[s][1]+Dk[s][1])-2*(B[r][0]-Dk[r][1])
        return lo,hi
    lo,hi=single(7,10);l,h=single(11,11)
    print('short',float(lo),float(hi),float(l),float(h),float(2*hi-l))
    assert 2*hi-l< -F(".1437")
    assert hi<F("12.8154480") and l>F("25.7746003")
    m,n=single(14,19)
    assert F("65.3247734")<m<n<F("65.3248527")
    E0=a+c-2*n; E1=b+d-2*m
    assert F("7.88073")<E0<E1<F("7.88110")
    D0=a*c-n*n; D1=b*d-m*m
    assert F("-1.00195")<D0/E0<D1/E1<F("-.99819")
    assert a*c>n*n*F(".9981496")
    t=F(".001")
    assert (b+t)*(d+t)<(m+t)**2*F(12477,12500)
    assert F(".0044")<-D1/(n*(d-m))<-D0/(m*(c-n))<F(".0045")
    print('margins',float(m),float(n),float(D0/E0),float(D1/E1))
check_nested()
def check_blocks():
    from itertools import product
    from math import prod
    primes=[3,5,7,11,13,17]
    n=len(primes)
    P=[prod(primes[i] for i in range(n) if m>>i&1) for m in range(2**n)]
    def sub(m):
        i=m
        while True:
            yield i
            if not i:return
            i=(i-1)&m
    def pop(i):return bin(i).count('1')
    count=0
    for D in [2,11,17,23,50,143,231,519,1001,14287,900000]:
        for hits in product([0,1,2],repeat=n):
            m=sum(1<<i for i,x in enumerate(hits) if x)
            bound=2*sum(2**pop(q) for q in sub(m) if D<17*P[q] and P[q]<=D)
            for lower in [0,2,4]:
                low=(1<<lower)-1
                exacterr=0
                for b in sub(m&~low):
                    got=sum((-1)**pop(d) for d in sub(m^b) if P[b]*P[d]<=D)
                    exacterr+=abs(got-int(b==m))
                assert exacterr<=bound
                count+=1
    print('block cases',count)
    tested=0
    for z,w,i,j,u,v in product(range(2),range(2),range(4),range(4),range(4),range(4)):
        # twice a midpoint and twice a radius, upper=z+i, lower=z-j
        A=2*z+i-j; B=2*w+u-v
        assert A*(w-v)-(i+j)*(u+v)<=A*w<=A*(w+u)+(i+j)*(u+v)
        assert abs(4*z*w-2*A*w-2*B*z+A*B)<=(i+j)*(u+v)
        tested+=1
    print('signed brackets',tested)
check_blocks()
def compare_raw():
    from math import isqrt
    end=2**24
    p=bytearray([1])*(end+1)
    p[0]=p[1]=0
    for i in range(2,isqrt(end)+1):
        if p[i]:p[i*i::i]=bytes(len(p[i*i::i]))
    for e in [21,23]:
        X=2**e
        assert 2**19<=X<3**19 and 2**14<=X<5**14
        f=3 if 3**14<=X else 1
        tbl=[0]*4
        lo=hi=T=all_rows=lp=rp=0
        for n in range(X+1,2*X-1,2):
            all_rows+=1
            a=p[n];b=p[n+2]
            T+=a*b;lp+=a;rp+=b
            if a or b:continue
            lo+=1
            if f==1 or n%3==2:hi+=1
            x=(n%3==0 and f==3)
            y=((n+2)%3==0 and f==3)
            tbl[x*2+y]+=1
        assert lo==all_rows-lp-rp+T==sum(tbl)
        assert hi==tbl[0]
        assert tbl[-1]==0
        print("fixed dyad",e,hi,lo,T,tbl)
compare_raw()
def verify_energy():
    from fractions import Fraction as F
    from math import factorial as fac,comb,prod
    from itertools import combinations
    from random import Random
    def odddf(j):return prod(range(1,2*j,2))
    r2=F(512,30625)
    assert r2<F(1,56) and F(3,2)*r2<F(1,16)
    # spherical mean of 8^8 times product of the eight entries on radius R*t
    pol=[F((-1)**j*comb(8,2*j)*odddf(j)*8**j,prod(range(7,7+2*j,2)))*r2**j for j in range(5)]
    assert pol[1]==-32*r2
    def mul(a,b):
        c=[F(0)]*(len(a)+len(b)-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):
                c[i+j]+=u*v
        return c
    z=[F(0)]+[-v for v in pol[1:]]
    term=[F(1)];sum0=F(0)
    for j in range(11):
        sum0+=sum(a*F(504,(2*i+7)*(2*i+8)*(2*i+9)) for i,a in enumerate(term))
        term=mul(term,z)
    def atan(x,m):
        return sum(F((-1)**j,(2*j+1)*x**(2*j+1)) for j in range(m))
    lower=F('3.14159265')
    assert 16*atan(5,10)-4*atan(239,5)>lower
    R7=4*F(16,175)**7 # R^7 / sqrt(8)
    base=F(8**8,fac(8))*R7*16*lower**3/15*F(16,252)
    assert base*sum0>F('.00025418')
    print('rank eight',float(base),float(base*sum0))
    def loglow(x):return 2*sum(((x-1)/(x+1))**(2*i+1)/F(2*i+1) for i in range(80))
    def loghi(x):
        z=(x-1)/(x+1)
        return loglow(x)+2*z**161/((1-z*z)*161)
    def expupper(x):
        return sum(x**i/fac(i) for i in range(31))+2*x**31/fac(31)
    assert 16*atan(5,9)-4*atan(239,4)<F(22,7)
    d=F("1.414214")
    assert d*d>2
    assert (d*loghi(F(5))+(loghi(F(17))+F(22,7)**2/6)*d/2)/2<F("2.73")
    aa=F('2.14')
    assert aa**2>loghi(F(2))*2*F(22,7)**2/3
    assert expupper(aa)/(2*3)<F("1.5")
    w=(F(3,2)-d)*loglow(F(2))
    assert F(7,24)/lower<F('.305')**2
    assert F('.305')*expupper(F('2.73'))/(2*(w-w*w/2))<41
    assert F('.00025418')-2*F('0.00000004')*45>F('.00025')
    rng=Random(651)
    checked=0
    for _ in range(2000):
        a=[rng.randint(-25,25) for i in range(7)]
        a.append(-sum(a))
        if sum(i*i for i in a)>r2*1000**2:continue
        x=[125+i for i in a]
        def sums(j):return [sum(v) for v in combinations(x,j)]
        F0=sum((-1)**j*sum(max(0,1000-2*v) for v in sums(j)) for j in range(9))
        assert F0==-5000+sum(abs(v-500) for v in sums(4))-2*sum(max(0,2*v-1000) for v in sums(3))
        checked+=1
    print('rank eight checks',checked)
verify_energy()
