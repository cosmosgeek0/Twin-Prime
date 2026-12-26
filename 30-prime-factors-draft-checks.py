"""Finite arithmetic checks for Paper 30. Requires Python 3.12 and NumPy."""

def check_fifths():
    from math import gcd, isqrt
    from fractions import Fraction as F
    from collections import Counter
    count=0
    for q in range(2,201):
        if gcd(q,6)!=1:continue
        classes=[i for i in range(q) if gcd((6*i+5)*(6*i+7),q)==1]
        for h in range(1,q):
            if gcd(h,q)!=1:continue
            points=sorted(i*h%q for i in classes)
            gap=max(b-a for a,b in zip(points,points[1:]+[points[0]+q]))
            assert (2*gap>q)==(q==5 and h in (2,3))
            count+=1
    print('semicircle checks',count)
    def add(u,v):return (u[0]+v[0],u[1]+v[1])
    def mul(u,v):return (u[0]*v[0]+5*u[1]*v[1],u[0]*v[1]+u[1]*v[0])
    def inv(u):
        d=u[0]**2-5*u[1]**2
        assert d
        return (F(u[0],d),F(-u[1],d))
    def sign(t):
        a,b=t
        if a*b>=0:return (a+b>0)-(a+b<0)
        return (1 if a>0 else -1)*(1 if a*a>5*b*b else -1)
    weights=[(-1,-1),(-1,1),(-1,1),(-1,-1),(4,0)]
    def prime(n):return int(n>=2 and all(n%p for p in range(2,isqrt(n)+1)))
    def mu(n):
        s=1
        for p in range(2,n+1):
            if n%p==0:
                n//=p
                if n%p==0:return 0
                s=-s
        return s
    def trial(X,length,cut):
        starts=range(X+(5-X)%6,X+length-1,6)
        def G(n):return sum(mu(d) for d in range(1,cut+1) if n%d==0)
        E=K=(0,0)
        for n in starts:
            m=n+2
            E=add(E,mul(weights[n%5],(G(n)*G(m)-prime(n)*G(m)-G(n)*prime(m),0)))
            k=(n%5==0)*(G(m)-prime(m))+(m%5==0)*(G(n)-prime(n))
            K=add(K,mul(weights[n%5],(k,0)))
        if K==(0,0):return 'singular'
        lam=mul((-E[0],-E[1]),inv(K))
        def W(n):return add((G(n)-prime(n),0),lam if n%5==0 else (0,0))
        lhs=(0,0)
        for n in starts:
            lhs=add(lhs,mul(weights[n%5],mul(W(n),W(n+2))))
        twins=[n for n in starts if prime(n) and prime(n+2)]
        rhs=(0,0)
        for n in twins:rhs=add(rhs,weights[n%5])
        assert lhs==rhs
        t=len(twins)
        assert sign(add(lhs,(t,-t)))>=0 and sign(add((4*t,0),(-lhs[0],-lhs[1])))>=0
        assert (sign(lhs)>0)==bool(t)
        return ('positive' if t else 'zero',sign(K))
    assert count==6186
    cases=Counter(trial(X,64,7) for X in range(400,1300))
    assert cases=={('positive',-1):577,'singular':206,('zero',-1):117}
    print('short inputs',cases)
    dyads=Counter(trial(2**i,2**i,max(n for n in range(1,100) if n**5<=2**i)) for i in range(8,17))
    assert dyads=={('positive',-1):9}
    print('dyads',dyads)
check_fifths()

def test_band():
    import numpy as np
    from math import isqrt
    for j in [22]:
        X=2**j;N=2*X
        p=np.ones(N+1,dtype=bool);p[:2]=False
        for h in range(2,isqrt(N)+1):
            if p[h]:p[h*h::h]=False
        for D in [512]:
            mu=np.ones(D+1,dtype=np.int8)
            m=np.zeros(N+1,dtype=bool)
            for i in range(2,D+1):
                if p[i]:
                    mu[i::i]*=-1
                    mu[i*i::i*i]=0
                    if i*i>D and i**10<=D**9:m[i::i]=True
            g=np.zeros(N+1,dtype=np.int16)
            for i in range(1,D+1):
                if mu[i]:g[i::i]+=mu[i]
            small=[j for j in range(2,D+1) if p[j]]
            vals=[]
            for b in [11,17,29]:
                n=np.arange(X+(b-X)%30,N-1,30)
                z=n[m[n]&m[n+2]]
                for x in np.concatenate((z,z+2)):
                    u=int(x);ds=[(1,1)]
                    for l in small:
                        if u%l==0:ds.extend([(d*l,-w) for d,w in ds if d*l<=D])
                    assert sum(w for d,w in ds)==int(g[x])
                a=g[z].astype('int64');c=g[z+2].astype('int64')
                vals.append([int(np.maximum(a*t,0)@np.maximum(c*u,0)) for t in [1,-1] for u in [1,-1]])
            assert vals==[[2,146,172,7782],[1,166,165,7805],[1,185,189,7847]]
            print(j,D,vals)
test_band()
def check_profile():
    from fractions import Fraction as F
    from itertools import combinations
    from math import prod
    cnt=0
    for i in range(2,7):
        for a in combinations([7,11,13,17,19,23,29,31],i):
            s=prod(a);ds=[(1,1)]
            for p in a:ds.extend([(d*p,-w) for d,w in ds])
            assert prod(s//d for d,w in ds if w==1)==prod(s//d for d,w in ds if w==-1)
            for u in [s+1,2*s+1]:
                for t,w in ds:
                    # Formal disjoint slots with lengths u and v.
                    v=3*u;D=t*u*v
                    assert sum(j*int(d<=D) for d,j in ds)-sum(j*int(d*u<=D) for d,j in ds)-sum(j*int(d*v<=D) for d,j in ds)+sum(j*int(d*u*v<=D) for d,j in ds)==sum(j for d,j in ds if d<=t)
                    cnt+=1
    for k in range(3,1001):
        rho=F(1,10*k*k)
        assert F(1,k)-3*rho>rho and F(1,k)+3*(k-1)*rho<F(1,2)
    print('step identities',cnt)
check_profile()
def test_projection30():
    from fractions import Fraction as F
    from itertools import product
    from math import prod
    from collections import defaultdict
    from functools import lru_cache
    pp=[7,11,13,17,19]
    # A finite local model on just these five primes.
    def parts(ps):
        return [tuple(t for j,t in enumerate(ps) if mask>>j&1) for mask in range(2**len(ps))]
    ss=parts(pp)
    def phi(s):return prod(p-1 for p in s)
    def mu(s):return (-1)**len(s)
    def bw(a,b):return F(prod(t-2 for t in pp if t not in a and t not in b),prod(pp))
    data=[(a,b,bw(a,b)) for a in ss for b in ss if not set(a)&set(b)]
    assert len(data)==243 and sum(p for a,b,p in data)==1
    trials=0
    for D in (19,77,192,511,1547,2911):
        w={a:sum(mu(d) for d in parts(a) if prod(d)<=D) for a in ss}
        coeff={s:mu(s)*F(1,prod(s))*sum(F(mu(t),prod(t)) for t in ss if not set(t)&set(s) and prod(s)*prod(t)<=D) for s in ss}
        for a in ss:
            assert sum(v*prod((p-1 if p in a else -1) for p in s) for s,v in coeff.items())==w[a]
        for h in range(len(pp)+1):
            seen=set(pp[:h])
            for other in (False,True):
                cell=defaultdict(lambda:[0,0])
                for a,b,p in data:
                    key=(tuple(sorted(seen.intersection(a))),b if other else ())
                    cell[key][0]+=p
                    cell[key][1]+=p*w[a]
                exact=sum(d*d/q for q,d in cell.values())
                expected=sum(v*v*phi(s)*F(1,phi(set(s)-seen)**2) for s,v in coeff.items() if other or set(s)<=seen)
                assert exact==expected
                trials+=1
    print('conditional squares',trials)
test_projection30()
def check_increment30():
    import numpy as np
    from collections import defaultdict
    from fractions import Fraction as F
    N=2**19
    prime=np.ones(N+1,dtype=bool);prime[:2]=False
    for j in range(2,1+int(N**.5)):
        if prime[j]:prime[j*j::j]=False
    tests=0; counts=[]
    for D in [37,113]:
        rad=np.ones(N+1,dtype='int64')
        for p in range(2,D+1):
            if prime[p]:rad[p::p]*=p
        for y in [7,19,D]:
            short=np.ones(N+1,dtype='int64')
            for p in range(2,y+1):
                if prime[p]:short[p::p]*=p
            for orient in [0,2]:
                for X in [2**14,2**16,2**18]:
                    for cls in [11,17,29]:
                        n=np.arange(X+(cls-X)%30,2*X-1,30)
                        n=n[n>X]
                        s=n+orient;t=n+2-orient
                        cells=defaultdict(lambda:[0,0,0,0])
                        for a,b,c,d in zip(short[s],rad[t],prime[s],prime[t]):
                            x=cells[a,b];x[0]+=1;x[1]+=int(c);x[2]+=int(d);x[3]+=int(c and d)
                        loss=0
                        for q,j,k,h in cells.values():
                            loss-=F(j*j,q)
                            if k:loss+=F(h*h,k)
                            if q>k:loss+=F((j-h)**2,q-k)
                        M,A,B,T=cells[1,1]
                        assert 0<B<M
                        assert loss==F((M*T-A*B)**2,M*B*(M-B))
                        assert T==int(np.count_nonzero(prime[s]&prime[t]))
                        if X==2**18 and D==113 and y==19 and not orient: counts.append((cls,M,A,B,T))
                        tests+=1
    print('integer partitions',tests,counts)
check_increment30()
def verify_large_cutoffs():
    from fractions import Fraction as F
    from math import isqrt
    def logbounds(x):
        w=(x-1)/(x+1)
        assert 0<=w<1
        lo=sum(2*w**(2*j+1)/(2*j+1) for j in range(36))
        return lo,lo+2*w**73/(73*(1-w*w))
    c=F(104,1000);a=1-c;z=F(414,1000);h=z/4;r=F(1,16)
    d,f=logbounds(4*z)
    B=2*h*(1+f)
    K=a*a-B
    g0=a/2-F(1,16)-2*h
    assert 3*g0>K and g0>r*r and a>F(1,4)+4*h
    J=(F(1,4)-c)**2+F(1,32)+a/2-F(3,32)-2*h*(1+d)*logbounds(F(2))[0]+h*f*f
    loss=4*(2*a*r+(r*r-a*a)*logbounds((a+r)/(a-r))[0])
    print('K, cost, loss and certified lower ratios',*[float(v) for v in (K,J,loss,1-J/K,(K-J-loss)/(K-r*r))])
    assert K>F(49140415,10**8) and J<F(21729469,10**8) and loss<F(145464,10**8)
    assert 1-J/K>F(5578086,10**7) and (K-J-loss)/(K-r*r)>F(5592943,10**7)
    assert 1-3*logbounds(F(9,8))[1]>F(6466,10000)
    assert 1-3*logbounds(F(4,3))[1]>F(1369,10000)
    import math
    b=float(B);A=float(a);H=float(h);Z=float(z)
    def g(t):return 2*A*t-t*t-b+2*H*max(math.log(Z/t),0)
    grid=[i/1000 for i in range(250,501)]
    for t in grid:
        assert g(t)>=float(g0)-1.e-13
        assert (A-t)**2+g(t)>=float(K)-1.e-13
        for u in grid:
            assert (A-t-u)**2+g(t)+g(u)>=float(K)-1.e-13
    assert (A-.27-.39)**2+sum(max(2*A*t-j*t*t-b/j for j in [1,2,3]) for t in (.27,.39))<float(K)
    assert all(b/6<t*t<b/2 for t in (.27,.39))
    print('two-factor grid',len(grid)**2)
verify_large_cutoffs()
def check_large_rows():
    import numpy as np
    from math import log,isqrt
    N=2**20
    primes=np.ones(N+1,dtype=bool);primes[:2]=False
    lo=np.zeros(N+1,dtype=int)
    hi=np.zeros(N+1,dtype=int)
    for q in range(2,N+1):
        if primes[q]:
            primes[q*q::q]=False
            hi[q::q]=q
    for q in range(37,1,-1):
        if primes[q]:lo[q::q]=q
    X=N//2;D=37;z=128
    counts=[];assert 58**8<=D**9<59**8
    for b in (11,17,29):
        n=np.arange(X+(b-X)%30,N-1,30)
        for o in [0,2]:
            m=n+o
            m=m[(lo[m]==0)&primes[n+2-o]]
            Q=hi[m];k=m//Q
            sel=(Q>z)&(k>1)
            tiny=(k<=58)&sel
            assert primes[k[tiny]].all()
            assert ((Q>z)&(hi[k]>z)&(hi[k//np.maximum(hi[k],1)]>z)).sum()==0
            total=0.;dups=0.
            for v in m:
                a=int(v);p=int(hi[a]);ds=[]
                while a>1:
                    j=int(hi[a]);ds.append(j);a//=j
                assert ds==sorted(ds,reverse=True)
                total+=log(v)-sum(log(j) for j in ds if j<=z)
                dups+=sum(log(j) for j in ds[1:] if j>z)
            diff=total-dups-sum(np.log(Q[sel]))-sum(np.log(m[primes[m]]))
            assert abs(diff)<1.e-6
            counts.append((b,o,len(m),int((Q>isqrt(N)).sum()),int(sel.sum()),int(tiny.sum()),int(primes[m].sum()),int((hi[k]>z).sum())))
    assert [tuple(int(x) for x in t) for t in counts]==[(11,0,2578,2428,1310,170,1256,731),(11,2,2520,2345,1249,160,1256,703),(17,0,2562,2394,1271,148,1274,712),(17,2,2554,2401,1267,155,1274,709),(29,0,2530,2369,1265,143,1255,684),(29,2,2549,2394,1283,156,1255,714)]
    print('proper cofactor rows',counts)
check_large_rows()
def fixed30(vnum,bnum,mode,n=40000):
    # v and the mark boundary, in units of the least exponent, specified in fortieths.
    import numpy as np
    u=10**12
    assert n%80==0
    V=vnum*n//40;B=bnum*n//40;s=V//2
    assert V<=11*n and 4*B+n>=V and n<B<s-n
    i=np.arange(V,dtype=np.int64)
    def prim(bounds):
        a,b=bounds
        assert np.max(b)<50*u
        l=np.where(i>=n,a//(i+1),0)
        h=np.where(i>=n,(b+i-1)//np.maximum(i,1),0)
        return (np.r_[0,np.cumsum(l)],np.r_[0,np.cumsum(h)])
    def window(p,lo,hi):
        a,b=p
        # arguments lo and hi are integral offsets. Integrate between x-hi and x-lo.
        return (np.maximum(0,a[np.maximum(i-lo,0)]-b[np.maximum(i+1-hi,0)]),
                np.maximum(0,b[np.maximum(i+1-lo,0)]-a[np.maximum(i-hi,0)]))
    def prefix(p,step):
        a,b=p
        return a[np.maximum(i-step,0)],b[np.maximum(i+1-step,0)]
    def plus(a,b):
        return a[0]+b[0],a[1]+b[1]
    base=np.full(V,2*u,dtype=np.int64)
    H=(base,base)
    for j in range(3):
        P=prim(H)
        K=prefix(P,n)
        H=plus((base,base),prefix(prim(K),n))
    R=int(2*prim(H)[0][s-n])
    t=np.arange(n,B,dtype=np.int64)
    hh=H[1][s-t-1]
    I=int(((hh+t-1)//t+(hh+s-t-2)//(s-t-1)).sum())
    A=(i>=B)*u;C=((i>=n)&(i<B))*u
    x=(A,A);y=(C,C)
    M=[]
    for r in [2,3,4]:
        px=prim(x);py=prim(y)
        L0,U0=int(px[0][V-B]),int(px[1][V-B])
        L1=int(px[0][V-n]-px[1][V-B]+py[0][V-B])
        U1=int(px[1][V-n]-px[0][V-B]+py[1][V-B])
        M.append([L0,U0,L1,U1])
        if r<4:x,y=prefix(px,B),plus(window(px,n,B),prefix(py,B))
    M2,M3,M4=M
    ref2=2*M2[1]+M2[3]+(2*M3[1] if mode==0 else 0)+M3[3]
    loss2=4*(2*M4[1]+M4[3])+(8*M3[1] if mode else 0)
    gap2=2*R-2*I-ref2-loss2
    print(vnum,bnum,n,'R,I,ref,cost,gain',R/u,I/u,ref2/(2*u),loss2/(2*u),gap2/(2*u))
    print(np.array(M)/u)
    if n==40000:
        bounds=[(5833148,2670107,2496980,195658,470405),(6173261,3723541,2101271,293464,54985)][mode]
        assert R>=bounds[0]*10**6 and I<=bounds[1]*10**6
        assert ref2<=2*bounds[2]*10**6 and loss2<=2*bounds[3]*10**6
        assert gap2>2*bounds[4]*10**6
    return R,I,ref2,loss2,gap2
fixed30(416,94,0)
fixed30(440,121,1)
def check_fixedrows30():
    import numpy as np
    from math import isqrt,comb
    Y=2**22;X=Y//2
    P=np.ones(Y+1,dtype=bool);P[:2]=False
    for i in range(2,isqrt(Y)+1):
        if P[i]:P[i*i::i]=False
    rad=np.zeros(Y+1,dtype=np.int32)
    for t in np.flatnonzero(P):
        if t*t>Y:break
        rad[t::t]=t
    def factors(x):
        f=[]
        while x>1:
            p=int(rad[x]) or x
            f.append(p);x//=p
        return sorted(f)
    for mode,(v,b) in enumerate([(416,94),(440,121)]):
        M=0;out=[]
        primes=[int(p) for p in np.flatnonzero(P[:isqrt(Y)+1]) if p>5 and int(p)**v>Y**40]
        allk=set(primes)
        for i,j in enumerate(primes):
            for p in primes[i+1:]:
                if j*p*p>=Y:break
                marks=int(j**v<=Y**b)+int(p**v<=Y**b)
                if marks<2 and (not mode or marks==1):allk.add(j*p)
        print('all candidates',len(allk))
        for cls in [11,17,29]:
            n=np.arange(X+1+(cls-X-1)%30,Y-1,30)
            for o in [0,2]:
                m=n+o;other=n+2-o
                z=m[P[other]]
                base=debits=twin=discard=proper=0
                kk=set()
                for val in z:
                    ds=factors(int(val))
                    if ds[0]**v<=Y**40 or len(ds)!=len(set(ds)):continue
                    base+=1
                    i=sum(j**v<=Y**b for j in ds);debits+=i
                    j=len(ds)
                    w=max(0,2-i)
                    if j==1:twin+=1;continue
                    if j>=5:assert not w
                    if j==4 or (j==3 and mode and i==0):discard+=w;continue
                    if not w:continue
                    k=int(val)//ds[-1]
                    kk.add(k)
                    proper+=w
                via=0
                assert kk<=allk
                from collections import Counter
                subj=Counter()
                for k in allk:
                    ds=factors(k)
                    start=max(ds[-1]+1,(X+o)//k+1)
                    stop=(Y-2+o)//k
                    u=pow(k,-1,30)*(cls+o)%30
                    q=np.arange(start+(u-start)%30,stop+1,30)
                    assert len(ds)<=2
                    i=sum(j**v<=Y**b for j in ds)
                    if mode and len(ds)==2:assert i==1
                    c=int(np.count_nonzero(P[q]&P[k*q+2-2*o]))
                    via+=(2-i)*c
                    if not mode and 37<ds[0]<=256:subj[ds[0]]+=c
                if not mode:
                    direct=Counter()
                    for value in z:
                        d0=factors(int(value))
                        for p in set(d0):
                            if 37<p<=256:
                                ds=d0.copy();ds.remove(p)
                                if ds[0]<=37:continue
                                if len(ds)==1 or (len(ds)==2 and ds[1]>ds[0]>p):direct[p]+=1
                    assert direct==subj
                assert via==proper and 2*twin+proper+discard>=2*base-debits
                M+=len(kk)
                out.append((cls,o,base,twin,proper,discard))
        assert [r[4] for r in out]==[[16018,15918,15905,16110,16106,16001],[13563,13451,13414,13666,13658,13566]][mode]
        print('cofactors',mode,M,out)
    for w in range(1,80):
        for j in range(w):
            assert 1+sum(2**i*comb(w,i) for i in range(j+1))<=2*3**(j+1)*comb(w,j+1)
check_fixedrows30()
def verify_row_constants():
    from fractions import Fraction as F
    def upper(x):
        w=(x-1)/(x+1); assert 0<=w<1
        return sum(2*w**(2*i+1)/(2*i+1) for i in range(36))+2*w**73/(73*(1-w*w))
    b=F(47,208);a=F(5,52);g=F(4704,10000)
    assert (1+upper((1-2*b)/b))/(1-b)<F(245,100)
    assert (1+upper((1-a-b)/b))/(2*(1-b))<F(14,10)
    M=upper(b/a)/2+upper(1/(2*b))
    assert M<F(12215,10000)
    assert g*g/M>F(1811,10000)
    assert (g-F(2497,10000))/F(29,10)>F(761,10000)
verify_row_constants()

def cycle_bounds():
    from fractions import Fraction as F
    import numpy as np
    n=200000; q=10**11
    N=n*138//25
    j=np.arange(1,N+1,dtype=np.int64)
    upper=np.full(N+1,q,dtype=np.int64)
    lower=upper.copy()
    for _ in range(5):
        upper[n+1:]=q+np.cumsum((upper[1:N+1-n]+j[n:]-2)//(j[n:]-1))
        lower[n+1:]=q+np.cumsum(lower[:N-n]//j[n:])
    m=F(int(upper[-1])-q,q)
    m0=F(int(lower[-1])-q,q)
    g=F(4*163,25*7)-1
    t=(g-1)/(g+1)
    h=7*sum(t**(2*k+1)/(2*k+1) for k in range(40))
    print([float(x) for x in (m0,m,h,h/m,(h/m)**2,(h/m)**4, (h-F(7,2))/m)])
    assert m0>F(266070,100000) and m<F(266073,100000)
    assert h>F(350955680,10**8) and h/m>F(131902,100000)
    assert (h/m)**2>F(17398,10000) and (h/m)**4>F(30269,10000)
cycle_bounds()
def cyclelocal30():
    import itertools, math
    import numpy as np
    from fractions import Fraction as F
    gamma=F(1)
    for r in [7,11,13,17,19,23,29,31,37,41,43,47]:
        for h in (-2,2):
            B=np.array([[int((i*j+h)%r!=0) for j in range(1,r)] for i in range(1,r)],dtype=np.int64)
            H=B@B.T
            assert int((H*H).sum())==(r-2)**4+(r-2)
            assert np.array_equal((H@B)[B==1],np.full(int(B.sum()),(r-2)**2-(r-2)+1))
        gamma*=1+F(1,(r-2)**3)
    assert gamma*F(30269,10**4)>F(30599,10**4)
    print("residues through 47",float(gamma))
    for m in range(1<<12):
        a=np.array([m>>i&1 for i in range(12)]).reshape((3,4))
        e=int(a.sum());c=a@a.T;np.fill_diagonal(c,0)
        r=int((c*(c-1)).sum())
        assert e<=4+3*2+math.sqrt(12)*r**.25+1e-10
        assert r==4*sum(int(a[i,j]*a[k,j]*a[i,l]*a[k,l]) for i,k in itertools.combinations(range(3),2) for j,l in itertools.combinations(range(4),2))
    print("finite zero-one matrices",4096)
cyclelocal30()
def counts30f(j):
    import numpy as np
    from math import ceil,log,isqrt,gcd
    from collections import defaultdict
    Y=2**j;X=Y//2;L=log(X);H=ceil(L*L*log(L));K=ceil(L**3*log(L))
    lo=np.arange(Y+1,dtype=np.int32)
    for p in range(isqrt(Y),1,-1):lo[p*p::p]=p
    # Decreasing order makes the least prime prevail.
    prime=(lo==np.arange(Y+1));prime[:2]=False
    for h in [2,-2]:
        rows={}
        E=N=0
        for p in range(2,isqrt(Y)+1):
            if p**163<=Y**25 or not prime[p]:continue
            a=np.arange(max(X,X-h)//p+1,min(Y,Y-h)//p+1,dtype=np.int64)
            a=a[(lo[a]>p)&np.isin((p*a+h)%30,[1,7,11,13,17,19,23,29])]
            N+=len(a);a=a[prime[p*a+h]]
            E+=len(a)
            rows[p]=set(map(int,a))
        m=np.arange(max(X,X-h)+1,min(Y,Y-h)+1)
        d=lo[m]
        test=(prime[m+h]&(d*d.astype('int64')<=m)&(lo[m//d]>d)&(d>Y**(25/163)))
        assert int(test.sum())==E
        Z=0;raw=ok=0;first=None
        for p,r in rows.items():
            for n in r:
                for t in range(n+30,n+H,30):
                    if t in r:Z+=2*(H-t+n)
            for q in range(p+30,p+H,30):
                if q not in rows:continue
                both=r&rows[q]
                for n in both:
                    for t in both:
                        if 0<t-n<K and (t-n)%30==0:
                            raw+=1
                            assert (p*n)*(q*t)==(p*t)*(q*n)
                            if gcd(n,t)==1:
                                ok+=1
                                assert (gcd(p*n,p*t),gcd(q*n,q*t),gcd(p*n,q*n),gcd(p*t,q*t))==(p,q,n,t)
                                if first is None:first=(p,q,n,t,p*n+h,p*t+h,q*n+h,q*t+h)
        assert (H,K)==(568,8260)
        assert (N,E,Z,raw,ok)=={2:(122619,30120,39999988,6005,6004),-2:(122589,30193,40107432,5862,5860)}[h]
        print(j,h,H,K,N,E,Z,raw,ok,first)
counts30f(22)
def verify_compression30():
    import numpy as np
    rng=np.random.default_rng(3584)
    def sch(M,t):return (np.linalg.svd(M,compute_uv=False)**t).sum()**(1/t)
    def phi(a,d):
        return sch(a[:,None]**.5*F*d[None,:]**.5,4/3)
    total=0
    for r in [7,11]:
        units=np.arange(1,r);t=r-1
        B=((units[:,None]*units[None,:]+2)%r!=0)*1.
        F=B@B.T@B
        F/=F[B==1][0]
        assert abs(sch(F,4/3)/t-(1+1/(r-2)**3)**(-.25))<1e-10
        for _ in range(100):
            aa=rng.integers(0,6,(3,t))
            dd=rng.integers(0,6,(3,t))
            avg=sum(phi(a,d)**(4/3) for a in aa for d in dd)/9
            assert avg<=phi(aa.mean(axis=0),dd.mean(axis=0))**(4/3)+1e-9
            for a,d in zip(aa,dd):
                eta=.8/t
                A=int(a.sum());D=int(d.sum())
                assert A and D
                u=np.repeat(np.arange(t),a);v=np.repeat(np.arange(t),d)
                U=np.eye(t)[u]/np.sqrt(np.maximum(1,a))
                V=np.eye(t)[v]/np.sqrt(np.maximum(1,d))
                X=(rng.random((A,D))<.63)*B[u[:,None],v[None,:]]
                Y=X*(a[u]>=eta*A)[:,None]
                C=U.T@Y@V
                e=X.sum();cc=X@X.T
                np.fill_diagonal(cc,0)
                R=(cc*(cc-1)).sum()
                assert abs((C*(a[:,None]**.5*F*d[None,:]**.5)).sum()-Y.sum())<1e-8
                assert Y.sum()<=sch(C,4)*phi(a,d)+1e-8
                assert sch(C,4)<=R**.25+A**.5+(e/(eta*A))**.5+1e-8
                total+=1
    print('compressed cells',total)
verify_compression30()

def checkcenter30(n=320000):
    from fractions import Fraction as F
    import numpy as np
    q=10**13; z=10**7
    def bounds(T,sign):
        L=np.full(n*T+1,q,dtype=np.int64);U=L.copy()
        j=np.arange(n+1,n*T+1,dtype=np.int64)
        for _ in range(T-1):
            if sign>0:
                U[n+1:]=q+np.cumsum((U[1:-n]+j-2)//(j-1))
                L[n+1:]=q+np.cumsum(L[:-n-1]//j)
            else:
                newhi=np.cumsum((U[:-n-1]+j-2)//(j-1))
                newlo=np.cumsum(L[1:-n]//j)
                L[n+1:]=np.maximum(0,q-newhi);U[n+1:]=q-newlo
        return L,U
    b,c=bounds(11,1); r,s=bounds(5,-1)
    M=F(int(c[-1])-q,q)
    d=2*F(int(b[5*n])-int(s[5*n]),q)-M
    # t starts at 2, upper endpoint = 12
    j=np.arange(n*10,dtype=np.int64)
    a=(b[:-n-1]//(q//z))*n//(j+n+1)
    assert int(a.min())>0 and int(a.max())<=z
    acc=np.r_[0,np.cumsum(r[1:]//(q//z))]
    v=acc[j//2]//n
    w=(a*a//z)*v//z
    J=M-F(int(w.sum()),n*z)
    print('M upper',float(M),'gain lower',float(d),'J upper',float(J),'ratio lower',float(d*d/J))
    assert M<F(5737523,10**6) and d>F(9992715,10**7)
    assert J<F(1232722,10**6) and d*d/J>F(81003,10**5)
    return M,d,J
checkcenter30()
def test_center_finite30():
    import math,numpy as np
    from fractions import Fraction as F
    from math import gcd,prod,lcm
    from functools import lru_cache
    from collections import Counter
    @lru_cache(None)
    def ps(d):return [j for j in (2,3,5,7,11,13,17,19,23,29,31) if d%j==0]
    def mu(d):return (-1)**len(ps(d))
    def phi(d):return prod(j-1 for j in ps(d))
    def c(d,n):return prod(j-1 if n%j==0 else -1 for j in ps(d))
    ds=[j for j in range(1,32) if prod(ps(j))==j]
    cnt=0
    for h in (-2,2):
        for a,b in [(37,41),(43,73),(47,89),(61,67)]:
            for d in ds:
                assert sum(c(d,b*x+h) for x in range(d) if gcd(a*x+h,d)==1)==mu(d)*c(d,h*(b-a))
                assert sum(c(d,x) for x in range(d) if gcd(a*x+h,d)==1)==mu(d)*c(d,h)
                for j in ds:
                    m=lcm(d,j)
                    assert sum(c(d,a*x+h)*c(j,b*x+h) for x in range(m))==m*(d==j)*c(d,h*(b-a))
                    cnt+=1
    print('local identities',cnt,16*len(ds))
    X=2**16;Y=2*X
    primes=np.ones(Y+1,dtype=bool);primes[:2]=False
    for j in range(2,math.isqrt(Y)+1):
        if primes[j]:primes[j*j::j]=False
    pp=[int(p) for p in np.flatnonzero(primes[:192]) if p>37]
    n=np.arange(1,Y//pp[0]+1)
    for h in (2,-2):
        Z=[];valid=[];test=[]
        for p in pp:
            a=p*n+h
            good=(p*n>X)&(p*n<=Y)&(a>X)&(a<=Y)
            M=np.zeros(len(n)); vals=a[good]
            model=sum(mu(d)/phi(d)*prod(np.where(vals%q==0,q-1,-1) for q in ps(d)) for d in ds)
            M[good]=np.log(vals)*primes[vals]-model
            Z.append(M);valid.append(good);test.append(int(sum(primes[vals])))
        Z=np.array(Z);T=Z@Z.T
        for mode in range(4):
            k=9
            if mode==0:offs=list(range(k))
            if mode==1:offs=list(range(0,4*k,4))
            if mode==2:offs=[i*i-1 for i in range(1,k+1)]
            if mode==3:offs=list(range(3*k))
            mat=np.zeros((len(pp),max(pp)+max(offs)+1))
            for i,p in enumerate(pp):
                if mode<3:w=np.ones(k)/k
                else:
                    w=np.array([-1 if (i+t)%3==0 else 2 for t in offs])/(3*k)
                mat[i,[p-j+max(offs) for j in offs]]=w
            S=mat@mat.T
            assert np.allclose(mat.sum(1),1) and max(S.diagonal())<=1/k+1e-12
            allval=np.sum((mat.T@Z)**2)
            diag=sum(S.diagonal()*T.diagonal())
            mixed=sum(S[i,j]*T[i,j] for i in range(len(pp)) for j in range(len(pp)) if i!=j)
            assert abs(allval-mixed-diag)<1e-7
            if mode<3:
                counts=Counter(j-i for i in offs for j in offs)
                assert all(abs(S[i,j]-counts[b-a]/k**2)<1e-12 for i,a in enumerate(pp) for j,b in enumerate(pp))
            print('trial',h,mode,len(pp),sum(test),round(allval,4),round(diag,4),round(mixed,4))
test_center_finite30()
def swapcheck30(D=48000,n=320000):
    from fractions import Fraction as F
    import numpy as np
    q=10**13; z=2*10**6
    def bounds(T,sign):
        L=np.full(n*T+1,q,dtype=np.int64);U=L.copy()
        j=np.arange(n+1,n*T+1,dtype=np.int64)
        for _ in range(T-1):
            if sign>0:
                U[n+1:]=q+np.cumsum((U[1:-n]+j-2)//(j-1))
                L[n+1:]=q+np.cumsum(L[:-n-1]//j)
            else:
                newhi=np.cumsum((U[:-n-1]+j-2)//(j-1))
                newlo=np.cumsum(L[1:-n]//j)
                L[n+1:]=np.maximum(0,q-newhi);U[n+1:]=q-newlo
        return L,U
    b,c=bounds(11,1); r,s=bounds(5,-1)
    il=np.r_[0,np.cumsum(r[1:]//(q//z))]//n
    ih=np.r_[0,np.cumsum((s[:-1]+q//z-1)//(q//z))]
    ih=(ih+n-1)//n
    bl=b//(q//z);bh=(c+q//z-1)//(q//z)
    def up(x,y):return (x+y-1)//y
    # integer endpoints l/D,h/D
    def omega_bounds(l,h):
        return bl[n*(D-2*h)//h]*l//(D-l),up(bh[up(n*(D-2*l),l)]*h,D-h)
    def profile(l,h):
        v,w=omega_bounds(l,h)
        return v*il[n*(D-2*h)//(2*h)]//z,up(w*ih[up(n*(D-2*l),2*l)],z)
    ptotal=ctotal=0;cells=0
    for x in range(D//12,D//3):
        y=np.arange(x+1,(D-x-3)//2+1,dtype=np.int64)
        if len(y)==0:continue
        l=D-x-y-2;h=l+2
        assert (l>=y+1).all()
        den=(x+1)*(y+1)*h
        f=z-profile(x,x+1)[1]
        a1,b1=omega_bounds(y,y+1)
        w=ih[up(n*np.maximum(D-2*x-2*y,0),2*y)]
        v=il[n*np.maximum(D-2*(x+1)-2*(y+1),0)//(2*(y+1))]
        lo=il[n*(D-2*(y+1))//(2*(y+1))]
        hi=ih[up(n*(D-2*y),2*y)]
        # magnitudes of negative score in second slot
        a2=a1*np.maximum(0,lo-w)//z
        b2=up(b1*(hi-v),z)
        # B(w/y-1) lower
        mass=bl[n*(l-y-1)//(y+1)]
        a3=np.maximum(f+a2,0)
        assert a3.max(initial=0)<3*z
        ptotal+=int((((a3*a3*D)//(2*den))*mass//z).sum())
        keep=h<=D//2
        if keep.any():
            rr=profile(l[keep],h[keep])[0]
            neg=z-profile(x,x+1)[0]-a2[keep]+2*profile(l[keep],h[keep])[1]
            t=np.maximum(np.maximum(f-b2[keep]+2*rr,0),-neg)
            assert t.max()<4*z
            ctotal+=int(((t*t*D)//(6*den[keep])).sum())
        cells+=len(y)
    print(D,cells,ptotal/z**2,ctotal/z**2,(ptotal+ctotal)/z**2)
    D=1200
    extra=0;cnt=0
    for x in range(D//12,D//4):
        y,t=np.triu_indices((D-2*x)//2-x-1,1)
        y+=x+1;t+=x+1
        ok=x+y+2*t+4<=D
        y=y[ok];t=t[ok]
        if len(y)==0:continue
        assert (x<y).all() and (y<t).all()
        def ii(i,j,l,h):
            return il[n*np.maximum(D-2*(j+h),0)//(2*j)],ih[up(n*np.maximum(D-2*(i+l),0),2*i)]
        def om(i):return omega_bounds(i,i+1)
        f0,f1=profile(x,x+1)
        a,b0=profile(y,y+1);b,c=ii(y,y+1,x,x+1);o,p=om(y)
        g0=a-up(c*p,z);g1=b0-b*o//z
        l,h=ii(t,t+1,0,0)
        for e in [x,y]:
            A,B=ii(t,t+1,e,e+1);l=l-B;h=h-A
        A,B=ii(t,t+1,x+y,x+y+2);l=l+A;h=h+B
        o,p=om(t)
        lo=np.minimum(o*l,p*l)//z
        hi=up(np.maximum(o*h,p*h),z)
        mag=np.maximum(0,np.maximum(z-f1-g1+2*lo,-(z-f0-g0+2*hi)))
        assert mag.max()<5*z
        den=(x+1)*(y+1)*(t+1)*(D-x-y-t)
        rest=bl[n*(D-x-y-t-3-(t+1))//(t+1)]
        val=((mag*mag*D//(6*den))*rest)//z
        extra+=int(val.sum());cnt+=len(t)
    print('third role',cnt,extra/z**2)
    assert cells==107988000 and cnt==3502422
    assert ptotal*10**6>227170*z*z and ctotal*10**6>12015*z*z and extra*10**6>10768*z*z
    assert F(ptotal+ctotal+extra,z*z)>F(24994,10**5)
    assert F(9992715,10**7)**2/(F(1232722,10**6)-F(24994,10**5))>F(1016,1000)
swapcheck30()
def check_roles30():
    from fractions import Fraction as F
    from math import prod,gcd
    import numpy as np
    for p in [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47]:
        for h in [-2,2]:
            def c(x):return p-1 if x%p==0 else -1
            for n in range(p):
                assert sum(c(j*n+h) for j in range(1,p))==c(n)*c(h)
            assert sum((F(1)-F(c(n)*c(h),(p-1)**2))**2 for n in range(p))==p*(1+F(1,(p-1)**3))
    X=2**18;Y=2*X
    spf=np.arange(Y+1,dtype=int)
    for j in range(int(Y**.5),1,-1):
        spf[j*j::j]=j
    hits=[0,0];qcount=[0,0];cases=0
    shifted=[0,0]
    for m in range(X+1,Y+1):
        a=m;ps=[]
        while a>1:
            p=int(spf[a])
            if p**12<=X:break
            ps.append(p);a//=p
        if a!=1 or len(ps)<3 or len(set(ps))!=len(ps):continue
        elig=[p for p in ps[:3] if p*p<X]
        if len(elig)<2:continue
        cases+=1
        for j,h in enumerate([2,-2]):
            if not X<m+h<=Y or spf[m+h]!=m+h:continue
            hits[j]+=1;qcount[j]+=len(elig)
            w=[p*p for p in elig];s=sum(w)
            assert sum(len(w)*v-s for v in w)==0
            assert all(X<p*(m//p)<=Y for p in elig)
            shifted[j]+=len(elig)==3
    assert (cases,hits,qcount,shifted)==(41880,[7502,7561],[18296,18394],[3292,3272])
    print('eligible products',cases,'prime translates',hits,'role counts',qcount,'three roles',shifted)
check_roles30()
def rank30(n=40000):
    # v and the mark boundary, in units of the least exponent, specified in fortieths.
    import numpy as np
    u=10**12
    assert n%80==0
    V=35*n//4; B=35*n//16; s=5*n
    assert V<=11*n and 4*B+n>=V and n<B<s-n
    i=np.arange(V,dtype=np.int64)
    def prim(bounds):
        a,b=bounds
        assert np.max(b)<50*u
        l=np.where(i>=n,a//(i+1),0)
        h=np.where(i>=n,(b+i-1)//np.maximum(i,1),0)
        return (np.r_[0,np.cumsum(l)],np.r_[0,np.cumsum(h)])
    def window(p,lo,hi):
        a,b=p
        # arguments lo and hi are integral offsets. Integrate between x-hi and x-lo.
        return (np.maximum(0,a[np.maximum(i-lo,0)]-b[np.maximum(i+1-hi,0)]),
                np.maximum(0,b[np.maximum(i+1-lo,0)]-a[np.maximum(i-hi,0)]))
    def prefix(p,step):
        a,b=p
        return a[np.maximum(i-step,0)],b[np.maximum(i+1-step,0)]
    def plus(a,b):
        return a[0]+b[0],a[1]+b[1]
    base=np.full(V,2*u,dtype=np.int64)
    H=(base,base)
    for j in range(3):
        P=prim(H)
        K=prefix(P,n)
        H=plus((base,base),prefix(prim(K),n))
    from fractions import Fraction as F
    Rl=F(7*int(prim(H)[0][s-n]),4*u)
    Rh=F(7*(2*u+int(prim(K)[1][s-n])),4*u)
    t=np.arange(n,B,dtype=np.int64)
    hi=H[1][s-t-1];lo=K[0][s-t-1]
    Ih=F(7*int(((hi+t-1)//t+(hi+s-t-2)//(s-t-1)).sum()),8*u)
    Il=F(7*int((lo//(t+1)+lo//(s-t)).sum()),8*u)
    A=(i>=B)*u;C=((i>=n)&(i<B))*u
    x=[(A,A),(C,C)]
    zero=(np.zeros(V,dtype='int64'),np.zeros(V,dtype='int64'))
    mx=[F(0),F(0)];mn=mx.copy();neg=F(0);loss=F(0)
    for j in range(2,9):
        p=[prim(z) for z in x]
        arr=[]
        for k in range(j+1):
            l0=h0=l1=h1=0
            if k<j:l0,h0=(int(y[V-B]) for y in p[k])
            if k>0:
                l,h=p[k-1]
                l1=max(0,int(l[V-n]-h[V-B]));h1=int(h[V-n]-l[V-B])
            if j in [2,3] and k<=1:
                mx[j-2]+=F((2-k)*(h0+h1),2*u)
                mn[j-2]+=F((2-k)*(l0+l1),2*u)
            if j==4 and k<=1:loss+=F((2-k)*(h0+h1),2*u)
            if k>=3:neg+=F((k-2)*(h0+h1),2*u)
            if j<8:arr.append(plus(prefix(p[k],B) if k<j else zero,window(p[k-1],n,B) if k>0 else zero))
        x=arr
    m=sum(mx)
    assert Rl>F(49040947,10**7) and Rh<F(49213569,10**7)
    assert Il>F(17580244,10**7) and Ih<F(20904433,10**7)
    assert loss<F(105498,10**7) and neg<F(1349161,10**7)
    assert sum(mn)>F(211427,10**5) and m<F(2114325,10**6)
    for C in [4,F(10,3)]:
        low=Rl-Ih-C*loss
        upper=Rh-Il+C*neg
        if C==4:
            assert low>F(277145,10**5) and upper<F(3703,1000)
            assert low**2/m>F(36328,10000) and low**2/m**2>F(17181,10000)
        else:
            assert low>F(277848,10**5) and upper<F(3613053,10**6)
            assert low**2/m>F(36512,10000)
        print('rank bounds',*[float(z) for z in (Rl,Rh,Il,Ih,*mn,*mx,loss,neg,m,low,upper,low/m,low**2/m,low**2/m**2,low**2/m-m)])
rank30()
def cap_check_30i(D=120000):
    import numpy as np
    from fractions import Fraction as F
    q=10**9
    i=np.arange(D//12,D//2,dtype=np.int64)
    base=np.minimum(D-i-1,np.maximum(3*D//5,(2*D+3*i)//5))
    may=(4*D+5*i)//12
    li=np.minimum((D+3*i)//4,(32*D+68*i)//107)
    for k,z in enumerate([base,np.maximum(base,may),np.maximum(np.maximum(base,may),li)]):
        c=(2*D*q+z-1)//z
        assert c.max()<5*q
        S=int(((c+i-1)//i).sum())
        # weighted integral bound c/t divide by log6
        l=2*sum(F(5,7)**(2*j+1)/(2*j+1) for j in range(45))
        value=F(S,q)/l
        sel=i>=D*2//5
        # (c-10/3)+ times c /(t(1−t))
        w=np.maximum(c[sel]-10*q//3,0)
        term=(c[sel]*w+q-1)//q
        a=i[sel];b=D-1-a
        S=int(((term+a-1)//a+(term+b-1)//b).sum())
        if k:
            assert value<F([0,3359,3333][k],1000)
            assert F(S,q)<F([0,39722,8463][k],10**5)
            assert F(S,q)+F(10,3)*F(3613053,10**6)<F([0,12441,12129][k],1000)
        print('cap',k,float(value),S/q)
cap_check_30i()
def check_pair_rows_30i(j=22):
    import numpy as np, math
    X=1<<j;Y=X*2
    least=np.arange(Y+1,dtype=np.int32)
    for i in range(math.isqrt(Y),1,-1):
        if least[i]==i:least[i*i::i]=i
    ps=np.flatnonzero(least==np.arange(Y+1));ps=ps[2:]
    b=math.isqrt(math.isqrt(Y))
    lo=1
    while (lo+1)**35<=Y**4:lo+=1
    hi=X//lo
    xs=np.arange(math.isqrt(Y)+1,hi+1,dtype=np.int64)
    xs=xs[(least[xs]>b)&(least[xs].astype(np.int64)*xs>Y)]
    tab=np.zeros((2,4),dtype=np.int64)
    rows={};pairs=0;dcount=0
    for val in xs:
        n=int(val)
        if n**35*Y**4>X**35:continue
        q=int(least[n]);r=n//q
        if r!=1 and (q>=r or least[r]!=r):continue
        idx=int(r>1)
        weight=1 if X**4<=Y*n**4 else 2
        a,bx=np.searchsorted(ps,[(X+2)//n,Y//n],side='right')
        cand=ps[a:bx]
        mult=[int(p) for p in cand if least[p*n-2]==p*n-2]
        rows[n]=(mult,weight)
        m=len(mult);tab[idx]+=np.array([1,m,m*(m-1),weight*m*(m-1)])
        z=[math.log(p)*math.log(p*n-2) for p in mult]
        direct=math.fsum(u*v for i,u in enumerate(z) for k,v in enumerate(z) if i!=k)
        sq=math.fsum(z)**2-math.fsum(x*x for x in z)
        assert abs(direct-sq)<1e-6
        pairs+=weight*direct/(X/n)/(math.log(X/n)/math.log(X))
    assert tab.tolist()==[[54498,37467,98546,192656],[33919,12240,3120,3736]]
    trials=0
    for n in [k for k,(m,w) in rows.items() if len(m)>=2][:64]:
        a=rows[n][0];v=np.array([math.log(p)*math.log(n*p-2) for p in a])
        for q in [7,11,13,17]:
            f=np.bincount(np.array(a)%q,weights=v,minlength=q)
            F=np.fft.fft(f)
            got=(q*np.fft.ifft(abs(F)**2)).real
            got[0]-=q*(v@v)
            raw=np.zeros(q)
            for i,p in enumerate(a):
                for j1,r in enumerate(a):
                    if i!=j1:raw[(r-p)%q]+=q*v[i]*v[j1]
            assert np.allclose(raw,got,atol=1.e-6,rtol=1.e-11)
            trials+=q
    print('residue checks',trials)
    assert trials==64*48
    edges=0
    for p in ps:
        p=int(p)
        if p*p>=Y:break
        if p<=lo:continue
        for n in range((X+2)//p+1,Y//p+1):
            if n in rows and least[n*p-2]==n*p-2:
                assert p in rows[n][0]
                edges+=1
    assert edges==tab[:,1].sum()
    print('two-rank trial',j,tab.tolist(),pairs)
check_pair_rows_30i()
