from fractions import Fraction as F
from math import gcd, isqrt
from itertools import combinations, product
from random import Random
def log_bounds(v):
    v=F(v)
    t=(v-1)/(v+1)
    assert 0<=t<1
    a=2*sum(t**(2*j+1)/(2*j+1) for j in range(40))
    return a,a+2*t**81/(81*(1-t*t))
assert F(1,5)<log_bounds(F(27201,22220))[0]<log_bounds(F(27201,22220))[1]<F('0.20227')
for p,c in [(F(17,14),6),(F(272,1000)*F(9,2),5),(F(242,1000)*F(9,2),12)]:assert log_bounds(p)[0]>F(1,c)
assert 2*log_bounds(F(27201*8280,22220*3299))[1]/F('.305')<F('7.361')
assert F('.978')*F('14.972')-F('7.361')>F('7.28')
assert F('14.972')**2*(2*F('.978')*F('1.022')-F('1.022')**2*(1+2*F('.20227')))>119
assert F('15.995')**2*(2*F('.997')*F('1.003')-F('1.003')**2-2*F('.20227')*F('1.009')**2)>148
assert F('15.997')*2*F('1.022')/F('.452')<73
assert F('.997')*F('15.995')-2*F('.20227')*F('1.022')*F('15.997')>F('9.3')
# Directed fixed-point enclosures for (91)-(94)
N=10000
B=10**14
up=lambda a,b:(a+b-1)//b
def logs(i):
    lo=B*i//(2*N+i); hi=up(B*i,2*N+i)
    x,y=lo,hi
    a=b=0
    for k in range(1,81,2):
        a+=2*x//k; b+=up(2*y,k)
        x=x*lo*lo//(B*B);y=up(y*hi*hi,B*B)
    return a,b+up(2*y*B*B,81*(B*B-hi*hi))
elow=F('1.78107');ehigh=F('1.78108')
assert 1/ehigh/F('.0351')>F('15.995') and 1/elow/F('.0351')<F('15.997')
al=ah=fl=fh=0
prev=0
for i in range(2*N):
    x,y=logs(i+1)
    if i<N:fl+=al//(3*N+i+1)
    al+=prev//(2*N+i+1)
    ah+=up(y,2*N+i);prev=x
    if i<N:fh+=up(ah,3*N+i)
    if i+1 in [N,3*N//2,2*N]:
        l,h={N:('1.021','1.022'),3*N//2:('1.006','1.007'),2*N:('1.001','1.002')}[i+1]
        s=3+F(i+1,N)
        assert F(l)<2*elow*(1+F(al,B))/s<2*ehigh*(1+F(ah,B))/s<F(h)
assert F('.998')<2*elow*(log_bounds(4)[0]+F(fl,B))/5<2*ehigh*(log_bounds(4)[1]+F(fh,B))/5<F('.999')
print("Directed constants passed")
rng=Random(271227)
for rep in range(12000):
    v=rng.randrange(0,351)/100
    a=sorted([rng.uniform(0,max(.1,v/2)) for j in range(rng.randint(1,20))],reverse=True)
    a=[x/max(1,sum(a)) for x in a]
    m=[0,0]
    for x in a:m[m.index(min(m))]+=x
    assert max(m)<=min(max(.6,v),max(5/9,2/7+v))+1e-9
print("12000 length checks")
count=0
for n in range(1,51):
    for x in range(n+1):
        for y in range(n+1-x):
            for k in range(min(x,y)+1):
                first=set(range(x))
                second=set(range(k))|set(range(x,x+y-k))
                assert len(first&second)==k and len(second)==y and all(t<n for t in second)
                count+=1
print(count,"feasible assignments")
def prime(a):
    return a>1 and all(a%k for k in range(2,isqrt(a)+1))
# Exact CRT counts in one joint period, incl. composite m
for m,band in [(6,[7,11,13]),(10,[11,13,17]),(12,[13,17,19]),(15,[17,19,23])]:
    a,b,c=band
    for u in range(m):
        if gcd(u*(u+2),m)>1:continue
        for j in (1,2):
            def v(i):
                w=sum(i%p==0 for p in band)
                return 1-6*w if j==1 else 1-w+w*(w-1)//2
            coeff={1:1,**{p:(-6 if j==1 else -1) for p in band}}
            if j==2:coeff.update({p*q:1 for p,q in combinations(band,2)})
            lhs=sum(v(i)*v(i+2) for i in range(u,u+m*a*b*c,m))
            rhs=sum(k*l*(a*b*c//(d*e)) for d,k in coeff.items() for e,l in coeff.items() if gcd(d,e)==1)
            assert lhs==rhs
print("Complete CRT periods passed")
def reserves(lo):
    rows=range(lo,lo+30000,6)
    a=[n for n in rows if n%5==1 and all(n*(n+2)%p for p in [7,11,13,17,19])]
    return sum(not prime(n) and not prime(n+2) for n in a),sum(prime(n) and prime(n+2) for n in a)
assert reserves(10001)==(69,137)
print("Small-scale countercheck:",reserves(10001),"larger:",reserves(10000001))
rows=list(range(10000001,10030001,6))
assert all(i%6==5 for i in rows)
first=[int(prime(i)) for i in rows];orig=[int(prime(i+2)) for i in rows]
bands=[[7,11],[13,17,19]]
eligible=[i for i,n in enumerate(rows) if all(n*(n+2)%p for band in bands for p in band)]
moved=orig[:]
for r in range(5):
    cell=[i for i in eligible if rows[i]%5==r]
    hits=[i for i in cell if first[i] and orig[i]]
    reserve=[i for i in cell if not first[i] and not orig[i]]
    assert len(reserve)>=len(hits)
    for i,h in zip(hits,reserve):moved[i]=0;moved[h]=1
assert sum(moved)==sum(orig) and not any(a*b for a,b in zip(first,moved))
def weight(n,j):
    x=sum(n%p==0 for p in bands[j-1])
    return 1-6*x if j==1 else 1-x+x*(x-1)//2
for j in (1,2):
    b=0 if j==1 else 61
    for m in [6,30]:
        for u in range(5,m,6):
            inds=[i for i,n in enumerate(rows) if n%m==u]
            def score(v,i):
                n=rows[i]
                return 72*((weight(n,j)-first[i])*(weight(n+2,j)-v[i])-first[i]*v[i])+b*(first[i]+v[i])
            delta=[score(moved,i)-score(orig,i) for i in inds]
            assert sum(delta)==0
            assert all(d==(b-72)*(moved[i]-orig[i]) for i,d in zip(inds,delta))
print("Exact displacement on",len(rows),"rows,",sum(a*b for a,b in zip(first,orig)),"removed overlaps")
# Test the normalized complementary divisor identity by exact exponents.
from math import prod,log,pi,sin,ceil
def factors(m):
    f=[]
    n=m
    d=2
    while d*d<=n:
        if n%d==0:
            n//=d
            if n%d==0: return None
            f.append(d)
        d+=1
    if n>1:f.append(n)
    return f
def poly(m,f):
    s=0
    a=[0]*len(f)
    for i in range(len(f)+1):
        for inds in combinations(range(len(f)),i):
            d=prod(f[j] for j in inds)
            if d*d>=m:continue
            s+=(-1)**i
            for j in inds:a[j]-=2*(-1)**i
    return [s+x for x in a]
def evaluate(m,f):
    a=poly(m,f)
    if len(f)%2==0: assert all(t%2==0 for t in a)
    elif len(f)==1:assert a==[1]
    else:assert a==[0]*len(f)
    return sum(t*log(p) for t,p in zip(a,f))/log(m)
cases=0
for m in range(2,65537):
    f=factors(m)
    if f:
        evaluate(m,f)
        cases+=1
print("Exact coefficient vectors",cases)
def K(m,f,N):
    if len(f)==1:return 1.
    if len(f)==3:return 0.
    assert len(f)==2
    u=log(f[1]/f[0])/log(m)
    assert abs(1-u-evaluate(m,f))<1e-12
    return (sin(N*pi*u/2)/N/sin(pi*u/2))**2
for X in [2**j for j in range(9,17)]:
    z=X**.26
    T=0
    dd=0
    r=0
    mixed=0
    J=0.
    D=0.
    N=2*ceil(X**.49/2)
    for n in range(X+1,2*X+1):
        f=factors(n);g=factors(n+2)
        if not f or not g or min(f[0],g[0])<=z:continue
        r+=1
        if max(len(f),len(g))==1:T+=1
        coeff=-(((-1)**len(f))+((-1)**len(g)))//2
        w=K(n,f,N)*K(n+2,g,N)
        J+=coeff*w
        if len(f)==len(g)==2:
            s,t=(sum(f)//2,(f[1]-f[0])//2)
            v,u=(sum(g)//2,(g[1]-g[0])//2)
            assert 0!=(v-s)*(v+s)==u*u-t*t+2
            assert max(log(f[1]/f[0])/log(n),log(g[1]/g[0])/log(n+2))>X**(-.25)/(4*log(X))
            D+=w
            dd+=1
        if sorted([len(f),len(g)])==[1,2]:
            mixed+=1
            assert coeff==0
    assert abs(T-J-D)<1.e-9
    print("dyad",X,"rows",r,"T",T,"mixed",mixed,"double",dd,"D",D)
# Directed logarithms by reducing to [1,2] and using log_bounds above.
def log_pos(n):
    k=n.bit_length()-1
    return tuple(k*e+f for e,f in zip(log_bounds(2),log_bounds(F(n,2**k))))
def h_bounds(n,f,g):
    a,b=log_pos(f[0]);c,d=log_pos(n)
    e,h=log_pos(g[0]);u,v=log_pos(n+2)
    return a/d+e/v,b/c+h/u
assert 17**50<65536**13<18**50
support=[]
for n in range(75419,75588):
    f=factors(n);g=factors(n+2)
    if not f or not g or min(f[0],g[0])<=17: continue
    if len(f)==len(g)==2:support.append((n,h_bounds(n,f,g)))
    elif len(f)==len(g)==1:support.append((n,None))
    else:assert len(f)%2!=len(g)%2 or {len(f),len(g)}<={1,3}
assert [n for n,h in support]==[75419,75539,75587] and support[1][1]==None
h1,h2=support[0][1],support[2][1]
assert F('.82483636')<h1[0]<h1[1]<F('.82483637')
assert F('.93206255')<h2[0]<h2[1]<F('.93206256')
def interval_moment(j):return tuple(sum(h[i]**(j+1)*(2*h[i]-1) for h in [h1,h2])-1 for i in (0,1))
s,t,u=[interval_moment(j) for j in range(3)]
assert F('.34129')<s[0]<s[1]<F('.34130')
assert F('.19270')<t[0]<t[1]<F('.19271')
assert F('.06428')<u[0]<u[1]<F('.06429')
assert F('-.01520')<s[0]*u[0]-t[1]**2<s[1]*u[1]-t[0]**2<F('-.01519')
print('Directed local minor passed')

# Local sieve identities, four factor coordinates, and the positive determinant.
from math import gcd
for l in range(3,88,2):
    if not prime(l):continue
    assert sum((r*s*(r*s-2))%l==0 for r in range(l) for s in range(l))==3*l-2
    for d in range(1,l):
        bad=sum(((2*i*j-1)*(2*(i+d)*j-1)*(2*i*(j+d)-1)*(2*(i+d)*(j+d)-1))%l==0 for i in range(l) for j in range(l))
        assert 4*(l-1)-4<=bad<=4*(l-1)
print("Local densities verified on odd primes through 87")
assert 25**50<262144**13<26**50
data=[]
for n in range(326267,326508):
    f=factors(n);g=factors(n+2)
    if not f or not g or min(f[0],g[0])<=25:continue
    if len(f)==len(g)==2:data.append((n,h_bounds(n,f,g)))
    elif len(f)==len(g)==1:data.append((n,None))
    else:assert len(f)%2!=len(g)%2 or {len(f),len(g)}<={1,3}
assert [n for n,h in data]==[326267,326297,326327,326351,326411,326507]
assert [n for n,h in data if h is None]==[326351]
assert 2*log_pos(26)[0]/log_pos(326509)[1]>F('.5132')
# Round outwards after enclosing the logarithms.
def coarse(a):
    v=10**14
    return (F((a[0]*v).__floor__(),v),F((a[1]*v).__ceil__(),v))
pos=[coarse(h) for n,h in data if h]
def moment(j):return tuple(sum(h[i]**(j+1)*(2*h[i]-1) for h in pos)-1 for i in (0,1))
x,y,z=map(moment,[0,1,2])
D=(x[0]*z[0]-y[1]**2,x[1]*z[1]-y[0]**2)
b=(y[0]/x[1],y[1]/x[0])
G=lambda t:t*(2*t-1)
base=(x[0]/G(b[1]),x[1]/G(b[0]))
C=lambda a,t,u:8/((2*a-1)*(2*t-1)**2)-1/(a*u*u)
lo=base[0]+C(1,b[1],b[0])*D[0]/x[1]
hi=base[1]+C(F('.5132'),b[0],b[1])*D[1]/x[0]
for name,t in zip(['H0','H1','H2','det','b','base','integer interval'],[x,y,z,D,b,base,(lo,hi)]):print(name,list(map(float,t)))
assert lo>F('3.13') and hi<F('3.48')
cases=0
for n in range(262145,524289,6):
    f=factors(n);g=factors(n+2)
    if not f or not g or len(f)!=2 or len(g)!=2 or min(f[0],g[0])<26:continue
    p,q=f;r,s=g
    i,j,d=(r-p)//2,(s-p)//2,(p+q-r-s)//2
    assert d%2==1 and 2*i*j-1==p*d
    assert [2*x*y-1 for x,y in [(i,j),(i+d,j),(i,j+d),(i+d,j+d)]]==[d*p,d*s,d*r,d*q]
    cases+=1
print(cases,'factor coordinate checks')
from decimal import Decimal as Dec, localcontext
def taylor(t,m):
    term=Dec(1)
    for j in range(m,0,-1):
        term=1+term*t/j
    return term
def midpoint(u,f):
    return sum((Dec(p).ln()*v for p,v in zip(f,poly(u,f))),Dec(0))/2
def normdist(t):return abs(t-t.to_integral_value())
with localcontext() as ctxt:
    ctxt.prec=78
    for X,first,last in [(512,513,1024),(1024,1025,2048),(4096,4097,8192),(65536,75419,75587),(262144,326267,326507),(262144,326267,326350)]:
        z=X**.26
        m=ceil(24*log(X));J=(X-1).bit_length()
        w=[Dec(0)]*(J+1);rr=w.copy();T=0
        for n in range(first,last+1):
            f=factors(n);g=factors(n+2)
            if not f or not g or min(f[0],g[0])<=z:continue
            twice=(-1)**len(f)+(-1)**len(g)
            x=midpoint(n,f);y=midpoint(n+2,g)
            a=twice*(taylor(3*x+3*y,m)+taylor(x+y,m)-taylor(3*x+y,m)-taylor(x+3*y,m))
            s=Dec(n+1)
            rem=Dec(0)
            if len(f)==len(g)==1:
                T+=1
                rem=(1-2/s)/(2*(s-1/(2*s)+(s*s-1).sqrt()))
                assert 1/(8*s)<rem<1/(2*s)
            for j in range(J+1):
                w[j]+=((n+1)>>j)*a
                rr[j]+=((n+1)>>j)*rem
        assert max(normdist(u-v) for u,v in zip(w,rr))<Dec('1e-43')
        err=max(normdist(t-Dec(T)/(4*2**j)) for j,t in enumerate(w))
        assert err<Dec(1)/16
        assert (max(map(normdist,w))>Dec(1)/8)==bool(T)
        for sign in [-1,1]:
            r=0
            for j,t in enumerate(w):
                quarter=round(4*(t+Dec(sign)/16-Dec(r)/(4*2**j)))
                r+=(quarter%2)*2**j
            assert r==T
        print('Recovery',X,first,last,T,'max error',float(err),'max distance',float(max(map(normdist,w))))
# Check the convolution and the coefficient extraction on all small integers.
from collections import Counter
from cmath import exp as cexp
def ff(n):
    d=2
    while d*d<=n:
        while n%d==0:
            yield d;n//=d
        d+=1
    if n>1: yield n
def mob(n):
    f=list(ff(n))
    return (-1)**len(f) if len(set(f))==len(f) else 0
def divs(n):
    out=[1]
    for p,a in Counter(ff(n)).items():out=[b*p**j for b in out for j in range(a+1)]
    return out
def g(n,mode):
    return (mob(n) if mode else mob(n)**2)*int(min(ff(n),default=11)>5)
def w0(t):
    if t<=1:return 1.
    if t>=1.25:return 0.
    return 5.-4*t
rep=0
for m in range(1,8193):
    dlist=divs(m)
    assert sum(mob(m//k) for k in dlist if max(ff(k),default=1)<=5)==g(m,1)
    fc=Counter(ff(m))
    assert abs(sum(mob(m//k)*log(k) for k in dlist)-(log(next(iter(fc))) if len(fc)==1 else 0))<1e-11
    s=(1-3j)/4
    assert abs(sum(mob(m//k)*cexp(-s*log(k)) for k in dlist)-prod(cexp(-(a-1)*s*log(p))*(cexp(-s*log(p))-1) for p,a in fc.items()))<1e-11
    def BW(u):return sum(mob(m//k)*log(k)*w0(log(k)/u) for k in dlist)
    U=7
    assert abs(sum(sum(mob(m//k)*log(k)*(w0(log(k)*2**j/U)-w0(log(k)*2**(j+1)/U)) for k in dlist) for j in range(4))-(BW(U)-BW(U/16)))<1e-10
    if any(a>=2 and p>5 for p,a in fc.items()):rep+=1
    for mode in [0,1]:
        const,lin=1,0
        for p,a in fc.items():
            c=g(p**a,mode);l=(p%4-2)*g(p**(a-1),mode) if p>5 else 0
            const,lin=const*c,const*l+lin*c
        assert lin==sum((p%4-2)*g(m//p,mode) for p in fc if p>5)
print('8192 inputs, repeated test prime',rep)
# Disjoint interlaced grids with three bands each. Counts 0,1,2 in each band.
N=0;marked=0;several=0
for a in product(range(3),repeat=12):
    occupied=[[j for j in range(i,12,4) if a[j]] for i in range(4)]
    use=[i for i in range(4) if len(occupied[i])>=2]
    J=2
    total=F(0)
    for i in range(4):
        if any(j<i for j in use):continue
        for T in combinations(occupied[i],J):
            if any(j<T[-1] and j not in T for j in occupied[i]): continue
            total+=prod(a[j] for j in T)*F(1,prod(1+(a[j]-1) for j in T))
    assert total==int(bool(use))
    N+=1;marked+=bool(use);several+=len(use)>1
print("grid cases",N,marked,several)
from array import array
from fractions import Fraction as Fr
def check_enclosures(N=140000):
    B=10**15
    assert N%14==0
    a,b,c,d=(array('q',[B])*(18*N+1) for _ in range(4))
    def up(x,y):return (x+y-1)//y
    for i in range(2*N,18*N):
        j=i-N
        a[i+1]=a[i]+a[j]//(j+1)
        b[i+1]=b[i]+up(b[j+1],j)
        c[i+1]=max(0,c[i]-up(d[j],j))
        d[i+1]=d[i]-c[j+1]//(j+1)
        assert a[i+1]<=b[i+1] and c[i+1]<=d[i+1]
    lo=lambda r:Fr(a[int(r*N)],B)
    hi=lambda r:Fr(b[int(r*N)],B)
    mn=lambda r:Fr(c[int(r*N)],B)
    mx=lambda r:Fr(d[int(r*N)],B)
    for r in [5,9,10,18,Fr(40,7),Fr(72,7)]:
        print(r,*[round(float(fn(r)),10)for fn in [lo,hi,mn,mx]])
    m=4*hi(5)-2*lo(9)
    r=4*mx(5)+2*mx(9)
    h=2*hi(10)-lo(18)-1
    assert 2*lo(10)-hi(18)-1>0 and 4*lo(5)-2*hi(9)>0
    p=Fr(7,4)*(2*lo(Fr(40,7))-hi(Fr(72,7))-2*mx(Fr(40,7))-mx(Fr(72,7)))
    cost=p-h*m-(hi(18)-1)*r
    ordinary=cost-p+(4*lo(5)-2*hi(9)-r)
    total=2*hi(9)*(hi(18)-2)+2*hi(18)*mx(9)
    print('Lower margin, ordinary, total, T ratio',*[float(x) for x in [cost,ordinary,total,(103*cost-total)/104]])
    assert cost>Fr('0.80282') and ordinary>Fr('0.78578') and total<Fr('81.92489')
    assert (103*Fr('0.8027')-Fr('81.926'))/104>Fr('.007')
    assert (105*Fr('0.7856')-Fr('81.926'))/106>Fr('.004')
    def bounds(i):
        return (N*a[i]//(i+1),up(N*b[i+1],i),N*c[i+1]//(i+1),up(N*d[i],i))
    for u in (8,10):
        s=4*u*N//7
        v=u*N//4
        # Lower bound by the integral from v to s/2, upper by the same integral plus two terms
        first=last=0
        for i in range(N,v):
            wl,wh,nl,nh=bounds(i);rl,rh,ml,mh=bounds(s-i-1)
            first+=wl*ml
            last+=wh*mh
        small=big=0
        for i in range(v,s//2):
            wl,wh,nl,nh=bounds(i);rl,rh,ml,mh=bounds(s-i-1)
            small+=wl*ml+nl*rl
            big+=wh*mh+nh*rh
        lower_interval=(Fr(u*small,N*B*B),Fr(u*big,N*B*B))
        # U = lower + 2u(nu(s) + integral_1^v omega(t)nu(s-t)dt)
        upper_interval=(lower_interval[0]+2*u*(Fr(c[s]*N,s*B)+Fr(first,N*B*B)),lower_interval[1]+2*u*(Fr(d[s]*N,s*B)+Fr(last,N*B*B)))
        print(u,[float(x) for x in lower_interval],[float(x) for x in upper_interval])
        ll,lh,ul,uh=map(Fr,('0.84247','0.84249','1.89547','1.89556') if u==8 else ('0.56216','0.56219','0.90302','0.90313'))
        assert ll<lower_interval[0]<=lower_interval[1]<lh and ul<upper_interval[0]<=upper_interval[1]<uh
check_enclosures()

from math import isqrt,prod
from itertools import combinations
def identified_rows(X,n):
    start=X+1
    left=list(range(start,start+n+2))
    fac=[[] for _ in left]
    for j in range(2,isqrt(left[-1])+1):
        for i in range((-start)%j,len(left),j):
            while left[i]%j==0:
                left[i]//=j
                fac[i].append(j)
    for a,b in zip(fac,left):
        if b>1:a.append(b)
    assert all(prod(f)==start+i for i,f in enumerate(fac))
    def labels(f):
        p=int(len(f)==1)
        r10=int(f[0]**10>X)
        r18=int(f[0]**18>X)
        return p,r10,r18,2*r10-r18,2*r10-r18-p,r18-p
    data=list(map(labels,fac))
    S=D=T=sd=dd=0
    for i in range(n):
        a,b=fac[i],fac[i+2]
        if len(a)>1 and len(b)>1 and min(a[0],b[0])**18>X:
            if (a[0]**10>X)==(b[0]**10>X): S+=1
            else:D+=1
        T+=len(a)==len(b)==1
        x,y=data[i],data[i+2]
        sd+=x[4]*y[3]-x[3]*y[0]
        dd+=x[5]*y[2]-x[2]*y[0]
    assert sd+T==S-D and dd+T==S+D
    print("class check",X,n,S,D,T)
    for u in (8,10):
        direct=M=0
        for i in range(n):
            if len(fac[i])!=1 or fac[i+2][0]**u<=X:continue
            primes=list(set(fac[i+2]))
            direct+=sum((-1)**r for r in range(len(primes)+1) for c in combinations(primes,r) if prod(c)**4<=X)
            if len(fac[i+2])>1:
                hits=[p for p in primes if p**4<=X]
                e=sum((p*q)**4<=X for p,q in combinations(hits,2))
                assert u==10 or not e
                M+=1-len(hits)+e
        assert T+M==direct
        print("quarter",u,M,direct)
for X in (2**16,2**20,10**10,2**36):
    identified_rows(X,65536)
def checkpacking():
    import random
    rng=random.Random(1979)
    checked=0
    for i in range(16000):
        capacity=1000
        slots=[]
        last=500
        parity=i%2
        for j in range(1,rng.randint(2,22)):
            lim=min(last,(capacity-sum(slots))//(3 if j%2==parity else 1))
            if lim<1:break
            last=rng.randint(1,lim)
            slots.append(last)
        if not slots:continue
        t=rng.randrange(1001)
        space=[t,1000-t]
        for j in slots:
            k=space.index(max(space))
            assert space[k]>=j
            space[k]-=j
        checked+=1
    print("packing",checked)
checkpacking()

from array import array
from fractions import Fraction as Fr
def check_labels(N=140000):
    B=10**15
    assert N%14==0
    a,b,c,d=(array('q',[B])*(18*N+1) for _ in range(4))
    def up(x,y):return (x+y-1)//y
    for i in range(2*N,18*N):
        j=i-N
        a[i+1]=a[i]+a[j]//(j+1)
        b[i+1]=b[i]+up(b[j+1],j)
        c[i+1]=max(0,c[i]-up(d[j],j))
        d[i+1]=d[i]-c[j+1]//(j+1)
        assert a[i+1]<=b[i+1] and c[i+1]<=d[i+1]
    lo=lambda r:Fr(a[int(r*N)],B)
    hi=lambda r:Fr(b[int(r*N)],B)
    mn=lambda r:Fr(c[int(r*N)],B)
    mx=lambda r:Fr(d[int(r*N)],B)

    u=Fr(13109,500)
    def m(t,l=Fr(1,2)):
        return lo(t*l)/l,hi(t*l)/l,mx(t*l)/l
    def g(u,v):
        return (4*lo(Fr(v,2))-2*hi(u/2)-4*mx(Fr(v,2))-2*mx(u/2),
        4*hi(Fr(v,2))-2*lo(u/2)+4*mx(Fr(v,2))+2*mx(u/2))
    gl,gh=g(u,14)
    gl1,gh1=g(Fr(18),10)
    k=Fr(4,7)
    print('g',*[float(x) for x in (gl1,gh1,gl,gh)])
    assert gl1>Fr('1.10308') and gh1<Fr('1.14256') and gl>Fr('1.00031') and gh<Fr('1.00073')
    for h in [Fr(1,10),Fr(133,1000),Fr(132,1000),Fr(1,5),Fr(9,40)]:
        y=int(k/h*N);z=-int(-1/h*N//1)
        # to use ceil apply (num+den-1)//den
        z=(N*h.denominator+h.numerator-1)//h.numerator
        f=Fr(a[y]-d[y],B)/k
        if h==Fr(132,1000):assert f-(hi(Fr(z,N))-1)*gh1>Fr('.4948')
        if h==Fr(1,10):assert f-(hi(Fr(z,N))-1)*gh>Fr('.99525')
        if h==Fr(1,5):assert f-(hi(Fr(z,N))-1)*gh1>Fr('.1017')
        if h==Fr(9,40):assert f-(hi(Fr(z,N))-1)*gh>Fr('.01385')
        print("h",float(h),float(f),float(f-(hi(Fr(z,N))-1)*gh1),float(f-(hi(Fr(z,N))-1)*gh))
    a0=lo(10)-1; a1=hi(10)-1
    b0=lo(18)-hi(10); b1=hi(18)-lo(10)
    l10,h10,e10=m(10);l18,h18,e18=m(18)
    p10,q10,t10=m(10,k);p18,q18,t18=m(18,k)
    print('AA,AB,BB ',*[float(x) for x in (a0*(l10-e10)-q10-t10,a1*(h10+e10)-p10+t10,b0*(l10-e10)-q18-t18+p10-t10,b1*(h10+e10)-p18+t18+q10+t10,b0*(l18-e18-h10-e10),b1*(h18+e18-l10+e10))])
    assert a0*(l10-e10)-q10-t10>Fr('20.247') and a1*(h10+e10)-p10+t10<Fr('20.342')
    assert b0*(l10-e10)-q18-t18+p10-t10>Fr('20.681') and b1*(h10+e10)-p18+t18+q10+t10<Fr('20.774')
    assert b0*(l18-e18-h10-e10)>Fr('20.130') and b1*(h18+e18-l10+e10)<Fr('20.221')
    print('4 rank mass, t=.2 and .225 crude',(5-4)**3/36,(40/9-4)**3/36)
    G=126000
    # M(t)=b_+(1/t−1)/(1−t); U(t)=b_+ + b_- at (4/7)/t−1 over (4/7−t)
    def ceilI(c,d):return (c+d-1)//d
    for x0,x1,low,threshold in [(G//18,132*G//1000,gl1,0),(132*G//1000,G//2,gl1,Fr(54,10)),(G//10,G//2,gl,Fr(54,10))]:
        R=10**10
        bad=0;inf=10*R
        for i in range(x0,x1):
            # lower vs upper for M
            left=N*(G-i-1)//(i+1)
            right=ceilI(N*(G-i),i)
            wmin=R*a[left]*G//(B*(G-i))
            wmax=ceilI(R*b[right]*G,B*(G-i-1))
            lim=4*wmax
            if i+1<=2*G//7:
                J=N*(4*G-7*(i+1))//(7*(i+1))
                H=ceilI(N*(4*G-7*i),7*i)
                lim=min(lim,ceilI(R*(b[H]+d[J])*7*G, B*(4*G-7*(i+1))))
            loss=lim-int(low*wmin)
            inf=min(inf,-loss)
            bad+=ceilI(max(0,loss-int(threshold*R)),i)
        if x0==G//18:assert inf>394000000
        elif x0==G//10:assert bad<495100000
        else:assert bad<204800000
        print('extreme',x0,x1,inf/R,bad/R)
check_labels()
from array import array
from fractions import Fraction as Fr
def rankbound27(N=140000):
    B=10**15
    assert N%14==0
    a,b,c,d=(array('q',[B])*(18*N+1) for _ in range(4))
    def up(x,y):return (x+y-1)//y
    for i in range(2*N,18*N):
        j=i-N
        a[i+1]=a[i]+a[j]//(j+1)
        b[i+1]=b[i]+up(b[j+1],j)
        c[i+1]=max(0,c[i]-up(d[j],j))
        d[i+1]=d[i]-c[j+1]//(j+1)
        assert a[i+1]<=b[i+1] and c[i+1]<=d[i+1]
    lo=lambda r:Fr(a[int(r*N)],B)
    hi=lambda r:Fr(b[int(r*N)],B)
    mn=lambda r:Fr(c[int(r*N)],B)
    mx=lambda r:Fr(d[int(r*N)],B)

    vals=[Fr(6),Fr(329,20),Fr(9),Fr(25,2),Fr(49,5),Fr(312,25)]
    ranks={x:[] for x in vals}
    P,Q=array('q',[B])*(16*N+1),array('q',[B])*(16*N+1)
    for j in range(1,5):
        R,S=array('q',[0])*(16*N+1),array('q',[0])*(16*N+1)
        for i in range(N,16*N):
            R[i+1]=R[i]+P[i-N]//(i+1)
            S[i+1]=S[i]+up(Q[i+1-N],i)
        for x in vals:
            i=int((x-1)*N)
            ranks[x].append((Fr(R[i],B),Fr(S[i],B)))
        P,Q=R,S
    def w(t):
        return tuple(sum(r[i] for r in ranks[t]) for i in range(2))
    def lv(t):return 2*(lo(t/2)-mx(t/2))
    def uv(t):return 2*(hi(t/2)+mx(t/2))
    def tail(t):return hi(t)-1-w(t)[0]
    v=Fr(24,7)
    Hp=Fr(7,4)*(hi(v)+mx(v))
    Hm=Fr(7,4)*(lo(v)-mx(v))
    ha,hb=[sum(j[i] for j in ranks[6][:2]) for i in range(2)]
    miss=hi(6)-1-ha
    print("origin",float(ha),float(hb),float(miss),float(Hm-4*miss))
    for u,v,c0 in [(Fr(329,20),Fr(9),1),(Fr(25,2),Fr(49,5),3),(Fr(312,25),Fr(49,5),3)]:
        g=(1+c0)*uv(v)-c0*lv(u)
        cost=hi(u)-lo(v)-w(u)[0]+w(v)[1]
        low=Hm-4*miss-hb*g-4*c0*cost
        Umin=ha*lv(v)-Hp-4*tail(v)
        Vmin=ha*(lv(u)-uv(v))-4*cost
        Vmax=hb*(uv(u)-lv(v))
        ratio=w(v)[0]/(w(u)[1]-w(v)[0])
        proof={Fr(329,20):('0.05288','7.877','8.912','9.666','1.0045'),Fr(25,2):('0.11420','8.937','3.319','3.507','3.029'),Fr(312,25):('0.04126','8.937','3.294','3.481','3.0514')}
        dg,umin,vmin,vmax,rmin=map(Fr,proof[u])
        assert g>0 and low>dg and Umin>umin and Vmin>vmin and Vmax<vmax and ratio>rmin
        def signed(x,top):
            return tuple(sum(p[i] if j%2==0 else -p[1-i] for j,p in enumerate(ranks[x][:top])) for i in (0,1))
        hs=signed(6,2);ss=signed(v,4);rr=signed(u,4)
        assert 0<hs[0]<=hs[1] and 0<rr[0]<=rr[1]<ss[0]
        altU=(ha*w(v)[0]-hs[1]*ss[1],hb*w(v)[1]-hs[0]*ss[0])
        altV=(ha*(w(u)[0]-w(v)[1])+hs[0]*(ss[0]-rr[1]),hb*(w(u)[1]-w(v)[0])+hs[1]*(ss[1]-rr[0]))
        print('opposite',float(u),*[float(p) for p in altU+altV],float(altU[1]-c0*altV[0]))
        assert altU[1]-c0*altV[0]<-Fr(4,5)
        print("bounds",float(u),float(v),*[float(x) for x in (g,cost,low,Umin,Vmin,Vmax,Umin/Vmax,ratio)])
rankbound27()
from math import isqrt,prod
from fractions import Fraction as Fr
from collections import defaultdict
def verify_window27(X,n):
    start=X-1
    left=list(range(start,start+n+4))
    fac=[[] for _ in left]
    for j in range(2,isqrt(left[-1])+1):
        for i in range((-start)%j,len(left),j):
            while left[i]%j==0:
                left[i]//=j
                fac[i].append(j)
    for a,b in zip(fac,left):
        if b>1:a.append(b)
    assert all(prod(f)==start+i for i,f in enumerate(fac))
    idx=range(2,n+2)
    def rough(t):
        r=Fr(str(t))
        lo=0;hi=1
        while hi**r.numerator<=X**r.denominator:hi*=2
        while hi-lo>1:
            m=(lo+hi)//2
            if m**r.numerator<=X**r.denominator:lo=m
            else:hi=m
        return [int(f[0]>lo) for f in fac]
    P=[int(len(f)==1) for f in fac]
    F=lambda t,k:[int(2<=len(b)<=k and len(set(b))==len(b) and i) for b,i in zip(fac,rough(t))]
    H=F(6,3)
    R=rough(10);Q=rough(18)
    A=[a-b for a,b in zip(R,P)]
    B=[a-b for a,b in zip(Q,R)]
    RA=rough(Fr(200,27));RT=rough(Fr(100,11))
    R14=rough(14);R26=rough(Fr(26219,1000))
    KK=[2*a-b for a,b in zip(R14,R26)]
    CC=[a-b for a,b in zip(KK,P)]
    marks=[sum(p**200>X**27 and p**40<=X**9 for p in set(f)) for f in fac]
    WW=[2*(a-p)-j*t for a,p,j,t in zip(RA,P,marks,RT)]
    JM=[j*t for j,t in zip(marks,RT)]
    assert all(abs(w)==2*(a-p)-2*j*a+j*t+2*max(0,j-2)*a for w,a,p,j,t in zip(WW,RA,P,marks,RT))
    results=[]
    for h in [-2,2]:
        pp=sum(P[i]*P[i+h] for i in idx)
        def J(x,y):return sum(x[i]*y[i+h] for i in idx)
        assert J(WW,P)+2*pp==2*J(RA,P)-J(JM,P)
        assert J(WW,CC)==J(WW,KK)-J(WW,P)
        assert J(A,A)==J(A,R)-J(R,P)+pp
        assert J(B,A)==J(B,R)-J(Q,P)+J(R,P)
        assert J(B,B)==J(B,Q)-J(B,R)
        for r,s in [(18,10),(26.218,14)]:
            Rr,Rs=rough(r),rough(s)
            K=[2*z-y for y,z in zip(Rr,Rs)]
            C=[u-v for u,v in zip(K,P)]
            for t in [10,5,Fr(40,9)]:
                W=rough(t)
                M=[u-v for u,v in zip(W,P)]
                table=defaultdict(int)
                for i in idx:
                    if M[i]:table[fac[i][0]]+=C[i+h]
                assert sum(table.values())==J(M,K)-J(W,P)+pp
        for r,s,cf in [(16.45,9,1),(12.5,9.8,3),(12.48,9.8,3)]:
            Ur,Us=F(r,5),F(s,5)
            Rr,Rs=rough(r),rough(s)
            U=J(H,Us);V=J(H,Ur)-U
            M=[(1+cf)*x-cf*y for x,y in zip(Rs,Rr)]
            Ds=[x-y-z for x,y,z in zip(Rs,P,Us)]
            Dx=[x-y-z+w for x,y,z,w in zip(Rr,Rs,Ur,Us)]
            assert min(Dx)>=0 and min(Ds)>=0
            assert U-cf*V==J(H,M)-J(H,P)-J(H,Ds)+cf*J(H,Dx)
            results.append((h,U,V,J(H,Ds),J(H,Dx)))
    print('Ranks',X,results)
for scale in (2**16,2**20,10**10,10**13):
    verify_window27(scale,65536)

from array import array
from fractions import Fraction as Fr
def modeltest(N=140000):
    B=10**15
    assert N%14==0
    a,b,c,d=(array('q',[B])*(18*N+1) for _ in range(4))
    def up(x,y):return (x+y-1)//y
    for i in range(2*N,18*N):
        j=i-N
        a[i+1]=a[i]+a[j]//(j+1)
        b[i+1]=b[i]+up(b[j+1],j)
        c[i+1]=max(0,c[i]-up(d[j],j))
        d[i+1]=d[i]-c[j+1]//(j+1)
        assert a[i+1]<=b[i+1] and c[i+1]<=d[i+1]
    lo=lambda r:Fr(a[int(r*N)],B)
    hi=lambda r:Fr(b[int(r*N)],B)
    mn=lambda r:Fr(c[int(r*N)],B)
    mx=lambda r:Fr(d[int(r*N)],B)

    G=126000;R=10**10
    mass=0
    for i in range(G//10,G//2):
        mlo=R*a[N*(G-i-1)//(i+1)]*G//(B*(G-i))
        mhi=up(R*b[up(N*(G-i),i)]*G,B*(G-i-1))
        dif=32*mlo//100
        if i<2*G//7:
            left=N*(4*G-7*(i+1))//(7*(i+1))
            right=up(N*(4*G-7*i),7*i)
            new=(a[left]+c[right])*R*7*G//(B*(4*G-7*i))-mhi
            dif=min(dif,max(0,new))
        mass+=dif//(i+1)
    assert mass>10007800000
    print('mass lower',mass/R)
    # z in [2,10] with mesh 1/10000
    G=10000
    k=10*B
    for i in range(2*G,10*G):
        beta=b[up((i+1)*N,G)]
        l=(a[4*i*N//(7*G)]-d[4*i*N//(7*G)])*7//4
        upmin=2*(a[i*N//(2*G)]+c[up((i+1)*N,2*G)])
        k=min(k,upmin-beta-up(32*(beta-l),100))
    assert k>921*B//100000
    print('coefficient lower',k/B)
modeltest()
from array import array
from fractions import Fraction as Fr
def mark_stat(N=140000):
    B=10**15
    assert N%14==0
    a,b,c,d=(array('q',[B])*(18*N+1) for _ in range(4))
    def up(x,y):return (x+y-1)//y
    for i in range(2*N,18*N):
        j=i-N
        a[i+1]=a[i]+a[j]//(j+1)
        b[i+1]=b[i]+up(b[j+1],j)
        c[i+1]=max(0,c[i]-up(d[j],j))
        d[i+1]=d[i]-c[j+1]//(j+1)
        assert a[i+1]<=b[i+1] and c[i+1]<=d[i+1]
    lo=lambda r:Fr(a[int(r*N)],B)
    hi=lambda r:Fr(b[int(r*N)],B)
    mn=lambda r:Fr(c[int(r*N)],B)
    mx=lambda r:Fr(d[int(r*N)],B)

    from math import log
    def abc(t):
        i=int(t*N)
        return Fr(a[i],B),Fr(b[up(t.numerator*N,t.denominator)],B),Fr(d[i],B)
    alpha=Fr(135,1000);beta=Fr(225,1000);tau=Fr(11,100);lam=Fr(4,7)
    A=abc(1/alpha)[1]-1
    lp,_,hn=abc(lam/alpha); L=(lp-hn)/lam
    D=140000
    def integral(top,z,upper=False):
        ss=0;tt=0
        aa=int(top*D)
        for i in range(int(alpha*D),int(beta*D)):
            # integrate b+((top-t)/z)/(top-t)*dt/t 
            j=(aa-i-1)*N*z.denominator//(D*z.numerator)
            k=up((aa-i)*N*z.denominator,D*z.numerator)
            ss+=a[j]*D//((aa-i)*(i+1))
            tt+=up((b[k]+(d[j] if upper else 0))*D,(aa-i-1)*i)
        return Fr(ss,B),Fr(tt,B)
    ga=integral(1,alpha)[0];gt=integral(1,tau)[0]
    upper=integral(lam,tau,True)[1]
    e=Fr(57,100)/alpha*Fr(511,1000)**3/6
    DL=2*(L-A)-upper+gt
    mass=2*A-2*ga+integral(1,tau)[1]+2*e
    assert A<Fr('3.15898') and L>Fr('4.10774') and ga>Fr('2.12443')
    assert gt>Fr('2.60725') and integral(1,tau)[1]<Fr('2.60743')
    assert upper<Fr('2.76489') and e<Fr('.0939')
    assert DL>Fr('1.7398') and mass<Fr('4.8644') and DL-Fr('.357')*mass>Fr('.0032')
    assert Fr('1.7398')-Fr('.00025')*Fr('4.8644')>Fr('1.7385')
    gl=4*lo(7)-2*hi(Fr(26219,2000))-4*mx(7)-2*mx(Fr(26219,2000))
    gh=4*hi(7)-2*lo(Fr(26219,2000))+4*mx(7)+2*mx(Fr(26219,2000))
    assert gl>Fr('.99975') and gh<Fr('1.00017')
    print('mark',*[float(i) for i in [A,L,ga,gt,integral(1,tau)[1],upper,e,DL,mass,DL/mass,DL-Fr(357,1000)*mass]])
mark_stat()
# Exact triangular centering, using toy limits in place of asymptotic limits.
from fractions import Fraction as Rat
from collections import Counter,defaultdict
from itertools import permutations
def verify_training(X,Y,B):
    assert B**2<X and B**3>2*X
    left=list(range(X+1,2*X+1))
    lists=[[] for n in left]
    for d in range(2,B+1):
        for i in range((-(X+1))%d,X,d):
            if left[i]%d==0:
                lists[i].append(d)
                while left[i]%d==0:left[i]//=d
    labels=sorted({p for row in lists for p in row if p>Y})
    L=[[p for p in row if p>Y] if not row or row[0]>Y else [] for row in lists]
    freq=Counter(v[0] for v in L if v)
    g={}
    for p in reversed(labels):
        assert freq[p]>0
        extra=Counter(q for v in L if v and v[0]==p for q in v[1:])
        g[p]=1-sum((g[q]*n for q,n in extra.items()),Rat())/freq[p]
        if p**3>2*X:assert g[p]==1
    D=[sum((g[p] for p in v),Rat())-bool(v) for v in L]
    G=[int(not v)-a for a,v in zip(D,lists)]
    R=[int(not v) for v in lists]
    assert sum(G)==sum(R)
    for p in labels:
        assert sum(a for a,v in zip(D,L) if v and v[0]==p)==0
    assert all(not a or (v and v[0]**3<=2*X) for a,v in zip(D,L))
    def br(a,b):return sum(u*v for u,v in zip(a[:-2],b[2:]))
    raw=br(D,D)
    assert raw==br(R,R)-br(R,G)-br(G,R)+br(G,G)
    classes=defaultdict(list)
    for i in range(X-2):
        for p in lists[i]:
            if p<=Y or p**3>2*X:continue
            for q in lists[i+2]:
                if q<=Y or q**3>2*X:continue
                assert q!=p
                classes[p,q].append((D[i] if L[i] and L[i][0]==p else Rat(),D[i+2] if L[i+2] and L[i+2][0]==q else Rat()))
    score=Rat();correction=Rat();var=Rat()
    for v in classes.values():
        a,b=zip(*v);n=len(a)
        aa=sum(a)/n;bb=sum(b)/n
        u=[i-aa for i in a];w=[i-bb for i in b]
        score+=sum(i*j for i,j in zip(u,w))
        correction+=n*aa*bb
        if n>1:var+=sum(i*i for i in u)*sum(i*i for i in w)/(n-1)
    assert raw==score+correction and var>0
    print("least-prime check",X,Y,B,len(labels),len(classes),sum(bool(x) for x in D),float(raw),float(score),float(var))
for pars in [(4096,3,53),(16384,5,101),(65536,7,211)]:
    verify_training(*pars)
for n in range(2,8):
    a=[n*i*i-sum(j*j for j in range(n)) for i in range(n)]
    b=[n*((i+1)%3)-sum((j+1)%3 for j in range(n)) for i in range(n)]
    values=[sum(x*y for x,y in zip(a,c)) for c in permutations(b)]
    assert not sum(values) and (n-1)*sum(t*t for t in values)==len(values)*sum(t*t for t in a)*sum(t*t for t in b)
print("Permutation means and variances verified")
from array import array
import numpy as np
from fractions import Fraction as Fr
def tailcert(cut,N=30000,M=50000):
    scale=10**12
    # monotone majorant b_+ through 9
    b=array('q',[scale])*(10*M+1)
    for i in range(2*M,10*M):
        b[i+1]=b[i]+(b[i-M+1]+i-M-1)//(i-M)
    assert b[-1]<6*scale and 6*scale*N+N**3<2**63
    b=np.asarray(b)
    # upper masses for x>=.44-1/3, scaled by 10^12
    assert N%300==0
    low=cut*N//100-N//3
    F=[]
    for i in range(low,N//3+1):
        j=np.arange(i,min(N//2,N-2*i)+1,dtype=np.int64)
        t=((N-i-j)*M+i-1)//i
        den=(N-i-j-2)*i*j
        assert den.min()>0 and t.max()<=10*M
        total=int(((b[t]*N+den-1)//den).sum())
        assert total<scale
        F.append(total)
    suffix=[0]
    for v in reversed(F):suffix.append(suffix[-1]+v)
    total=sum(v*suffix[min(len(F),max(0,len(F)-(cut*N//100-1-(low+k)-low)))] for k,v in enumerate(F))
    print("tail bound",cut,N,M,sum(F)/scale,total/scale**2)
    assert total*1000<({44:952,50:235}[cut])*scale**2
tailcert(44)
tailcert(50)
def dickmancheck():
    N=20000
    scale=10**20
    v=[scale]*(N+1)
    acc=scale*N
    for i in range(N+1,7*N+1):
        z=(acc+i-1)//i
        acc+=z-v[i-N]
        v.append(z)
    print(v[6*N]/scale,v[7*N]/scale)
    assert v[6*N]*50000<scale and v[7*N]*10**6<scale
dickmancheck()
def singularcheck():
    M=131072
    sieve=bytearray([1])*(M+1)
    S=10**20
    r=(4*S+2)//3
    rlo=4*S//3
    for p in range(2,M+1):
        if not sieve[p]:continue
        for n in range(2*p,M+1,p):sieve[n]=0
        if p>2:
            d=(p-1)**2
            r-=r//d
            rlo-=(rlo+d-1)//d
    assert r*100000<88022*S
    assert rlo*10000*(M-2)>8802*S*(M-1)
    print('upper product',r/S)
singularcheck()

from fractions import Fraction as Rat
from math import log, isqrt
def interval_log(r):
    t=(r-1)/(r+1)
    assert 0<=t<=Rat(1,3)
    lo=2*sum(t**(2*i+1)/(2*i+1) for i in range(24))
    return lo,lo+2*t**49/(49*(1-t*t))
def scaled_log(r):
    j=0
    while r>=2:r/=2;j+=1
    return tuple(t+j*v for t,v in zip(interval_log(r),interval_log(Rat(2))))
for k,b0,d0,I0,m0,rho0,tail,goal in [(8,499,'.00401','130.54','65.392','.000001','.952','.02104'),(7,490,'.04001','79.571','37.905','.00002','.235','.1466')]:
    b=Rat(b0,1000);d,I,m,r,loss,margin=map(Rat,[d0,I0,m0,rho0,tail,goal])
    dl,dh=scaled_log((1-b)/b)
    il,ih=[2*k*s for s in scaled_log((k-1)*b/(Rat(1,2)-b))]
    assert dh<d and ih<I
    assert 1+d+Rat('.562')*I-Rat('.561')*2*k<m
    E=(1+d+m)*(2*k+I)*2*r/k
    gain=1-6*d+d*d-E-loss
    if k==7:
        gain-=(1-Rat('.88')/Rat('.88022'))*m*m
        assert E<Rat('.021') and il>Rat('79.57') and 1+dl+Rat('.561')*il-Rat('.562')*2*k>Rat('37.81')
        assert 8*(3*Rat('.2945')+Rat(1,18))<Rat('7.513')
        assert Rat('.8802')*(1-((1+d)**2+Rat('.021')+Rat('7.513'))/Rat('37.81')**2)>Rat('.8748')
    assert gain>margin
    print('cutoff',k,float(ih),float(E),float(gain))

from fractions import Fraction as Rat
from math import isqrt
from collections import defaultdict
def rowtest(X,n):
    start=X+1
    left=list(range(start,start+n))
    factors=[[] for _ in left]
    for p in range(2,isqrt(X+n)+1):
        for i in range((-start)%p,n,p):
            if left[i]%p:continue
            factors[i].append(p)
            while left[i]%p==0:left[i]//=p
    for i,m in enumerate(left):
        if m>1:factors[i].append(m)
    def dot(a,b):
        return sum(x*y for x,y in zip(a[:-2],b[2:]))
    for k,b,c in [(8,499,44),(7,490,50)]:
        def root(deg,expo):
            Z=X**expo
            lo,hi=1,X+1
            while hi-lo>1:
                m=(lo+hi)//2
                if m**deg<=Z:lo=m
                else:hi=m
            assert lo**deg<=Z<hi**deg
            return lo
        bcut=root(1000,b);ccut=root(100,c)
        D=[];G=[];RB=[];labels=[];byprime=defaultdict(list)
        for i,F in enumerate(factors):
            r=F[0];labels.append(r)
            for v in F:
                if v>3 and v**3<=2*X:byprime[v].append(i)
            def band(v):return v**(2*k)>X and v<=bcut
            cnt=sum(v>r and band(v) and v*v*r**(2*k)>X for v in F) if r>3 else 0
            R=int(r>bcut and r>3)
            g=int(r**(2*k)>X and r>3)-sum(band(v) and v*v*r**(2*k)>X and r>3 for v in F)
            assert cnt==R-g
            if cnt:assert r**3<=2*X
            D.append(cnt);G.append(g);RB.append(R)
        assert dot(D,D)==dot(RB,RB)-dot(G,RB)-dot(D,G)
        def keep(p,q):return p!=q and p*q<=ccut
        exact=sum(D[i]*D[i+2] for i in range(n-2) if D[i] and D[i+2] and keep(labels[i],labels[i+2]))
        direct=defaultdict(lambda:[0,0,0,0])
        for i in range(n-2):
            if (start+i)%6!=5:continue
            for p in factors[i]:
                if p<=3 or p**3>2*X:continue
                for q in factors[i+2]:
                    if q<=3 or q**3>2*X or not keep(p,q):continue
                    a=D[i] if labels[i]==p else 0
                    v=D[i+2] if labels[i+2]==q else 0
                    z=direct[p,q];z[0]+=1;z[1]+=a;z[2]+=v;z[3]+=a*v
        bycrt={}
        for p in byprime:
            for q in byprime:
                if not keep(p,q):continue
                step=6*p*q
                t=(p*((5*pow(p,-1,6))%6))
                t+=6*p*(((-2-t)*pow(6*p,-1,q))%q)
                J=A=B=N=0
                for i in range((t-start)%step,n-2,step):
                    a=D[i]*(labels[i]==p);v=D[i+2]*(labels[i+2]==q)
                    A+=a;B+=v;J+=a*v;N+=1
                if N:bycrt[p,q]=[N,A,B,J]
        assert bycrt==direct
        assert sum(v[-1] for v in direct.values())==exact
        pred=sum(Rat(a*b0,l) for l,a,b0,j in direct.values())
        print('row',X,k,len(direct),dot(D,D),exact,float(pred))
for X in [2**26,2**30,2**34]:rowtest(X,65536)

from fractions import Fraction as Rat
from array import array
import numpy as np
from fractions import Fraction as Fr
def tailcert(cut,N=30000,M=50000):
    scale=10**12
    # monotone majorant b_+ through 9
    b=array('q',[scale])*(10*M+1)
    for i in range(2*M,10*M):
        b[i+1]=b[i]+b[i-M]//(i-M+1)
    assert b[-1]<6*scale and 6*scale*N+N**3<2**63
    b=np.asarray(b)
    # upper masses for x>=.44-1/3, scaled by 10^12
    assert N%300==0
    low=cut*N//100-N//3
    F=[]
    for i in range(low,N//3+1):
        j=np.arange(i+1,min(49*N//100,N-2*i-2),dtype=np.int64)
        if not len(j):F.append(0);continue
        t=((N-i-j-2)*M)//(i+1)
        den=(N-i-j)*(i+1)*(j+1)
        assert den.min()>0 and t.max()<=10*M
        total=int(((b[t]*N)//den).sum())
        assert total<scale
        F.append(total)
    suffix=[0]
    for v in reversed(F):suffix.append(suffix[-1]+v)
    total=sum(v*suffix[min(len(F),max(0,len(F)-(cut*N//100-(low+k)-low)))] for k,v in enumerate(F))
    print("tail bound",cut,N,M,sum(F)/scale,total/scale**2)
    assert total*10**6>227609*scale**2
tailcert(50)

from array import array
import numpy as np
from fractions import Fraction as Fr
def tailcert(cut,N=30000,M=50000):
    scale=10**12
    # monotone majorant b_+ through 9
    b=array('q',[scale])*(10*M+1)
    for i in range(2*M,10*M):
        b[i+1]=b[i]+(b[i-M+1]+i-M-1)//(i-M)
    assert b[-1]<6*scale and 6*scale*N+N**3<2**63
    b=np.asarray(b)
    # upper masses for x>=.44-1/3, scaled by 10^12
    assert N%300==0
    low=cut*N//100-N//3
    F=[]
    for i in range(low,N//3+1):
        j=np.arange(i,min(49*N//100,N-2*i)+1,dtype=np.int64)
        t=((N-i-j)*M+i-1)//i
        den=(N-i-j-2)*i*j
        assert den.min()>0 and t.max()<=10*M
        total=int(((b[t]*N+den-1)//den).sum())
        assert total<scale
        F.append(total)
    suffix=[0]
    for v in reversed(F):suffix.append(suffix[-1]+v)
    total=sum(v*suffix[min(len(F),max(0,len(F)-(cut*N//100-1-(low+k)-low)))] for k,v in enumerate(F))
    print("tail bound",cut,N,M,sum(F)/scale,total/scale**2)
    assert total*10**6<228497*scale**2
tailcert(50)

from fractions import Fraction as Fr
def deletion27(n=120000):
    assert n%600==0
    B=10**14
    def up(v,w):return (v+w-1)//w
    # Upper interval integrals for each possible lower endpoint, on grid 1/n
    simple=[0]; strong=[0]; broad=[0]
    k=445*n//1000
    for j in range(n//6,k):
        # t=j/n to (j+1)/n
        simple.append(simple[-1]+up(4*n*B,j*(n//2-j-1)))
        broad.append(broad[-1]+up(4*n*B*(k-j),j*(n//2-j-1)*(3*k-n)))
        if j<n//3:
            if j<18*n//100 or j>=4*n//15:level=6*n//10
            elif j<n//4:level=(n+j)//2
            else:level=n-(3*(j+1)+1)//2
            strong.append(strong[-1]+up(4*n*B,j*(level-j-1)))
    loss=[0]*3
    for i in range(n//4,n//3):
        # log r by a power series upper bound with t<=1/3
        t=Fr(n-3*i,n-i)
        ub=2*(sum(t**(2*k+1)/(2*k+1) for k in range(14))+t**29/(29*(1-t*t)))
        H=up(2*n*B*ub.numerator,i*(n-i)*ub.denominator)
        left=n//2-i-1-n//6
        right=i+1-n//6
        s=simple[right]-simple[left];a=broad[-1]-broad[left];b=strong[right]-strong[left]
        loss[0]+=2*H*s
        loss[1]+=2*H*min(s,a)
        loss[2]+=2*H*b
    assert all(z*100000<k*B**2 for z,k in zip(loss,[207982,197395,143990]))
    print("upper costs",[z/B**2 for z in loss])
deletion27()
def dickmancheck():
    N=20000
    scale=10**20
    v=[scale]*(N+1)
    acc=scale*N
    for i in range(N+1,9*N+1):
        z=(acc+i-1)//i
        acc+=z-v[i-N]
        v.append(z)
    print(v[6*N]/scale,v[7*N]/scale)
    print('rho9',v[9*N]/scale)
    assert v[9*N]*10**8<scale
    assert v[6*N]*50000<scale and v[7*N]*10**6<scale
dickmancheck()

def singularcheck():
    M=1000000
    sieve=bytearray([1])*(M+1)
    S=10**20
    r=(4*S+2)//3
    rlo=4*S//3
    for p in range(2,M+1):
        if not sieve[p]:continue
        for n in range(2*p,M+1,p):sieve[n]=0
        if p>2:
            d=(p-1)**2
            r-=r//d
            rlo-=(rlo+d-1)//d
    assert r*1000000<880216*S
    assert rlo*1000000*(M-2)>880214*S*(M-1)
    print('upper product',r/S)
singularcheck()

def sharpen27(N=20000):
    B=10**20
    a,b=[B]*(2*N+1),[B]*(2*N+1)
    up=lambda x,y:(x+y-1)//y
    err=up(B,N**3)
    for i in range(2*N,10*N):
        j=i-N
        a.append(a[-1]+(a[j]//j+a[j+1]//(j+1))//2-err)
        b.append(b[-1]+up(up(b[j],j)+up(b[j+1],j+1),2)+err)
    for t in (7,10):
        print('W bounds',t,a[t*N]/(t*B),b[t*N]/(t*B))
        assert 56145947*t*B<10**8*a[t*N] and 10**8*b[t*N]<56145949*t*B
    d=Rat('0.04001');m=Rat('37.905');km=Rat('.880216')
    error=(1+d+m)*(14+Rat('79.571'))*(Rat('0.000020')/7+Rat('.00000002')+Rat('.00000001'))
    print(float(error))
    assert error<Rat('.0106')
    gain=1-6*d+d*d-Rat('.2285')-Rat('.0106')-(1-Rat('.8799')/km)*m*m
    print('refined gain',float(gain))
    for C,r0 in [('1.974','.878459'),('1.440','.878788')]:
        assert Rat('.880214')*(1-((1+d)**2+Rat('.021')+Rat(C)-Rat('.2275'))/(Rat('37.81')**2-Rat('.235')))>Rat(r0)
    assert gain>Rat('.0066')
    assert -((1+d)**2)+(1-Rat('.88')/Rat('.880214'))*Rat('37.81')**2+Rat('.88')/Rat('.880214')*Rat('.2275')-Rat('.021')>Rat('-.528')
    assert -(Rat('1.04')**2)+(1-Rat('.88')/km)*m*m+Rat('.88')/km*Rat('.235')+Rat('.021')<Rat('-.466')
sharpen27()

from random import Random
def verify_packing():
    # Exponent units of 1/600000; equality endpoints are omitted.
    rng=Random(270047)
    counts=[0]*4
    for it in range(20000):
        x=rng.randrange(150100,199900)
        t=rng.randrange(300001-x,x)
        j=0 if t<108000 else 1 if t<=150000 else 2 if t<=160000 else 3
        counts[j]+=1
        level=[360000,(600000+t)//2,600000-(3*t+1)//2,360000][j]
        cap=level-t-100
        s=[];last=cap
        for k in range(rng.randrange(1,16)):
            hi=min(last,(cap-sum(s))//(3 if k%2==0 else 2))
            if hi<1:break
            last=hi if it%4==0 else rng.randint(1,hi)
            s.append(last)
        first=second=third=0
        if j in (1,2):second=t
        else:
            first=t
            if j==0 and s:first+=s.pop(0)
            while s and second<120000:second+=s.pop(0)
        assert first<x and second<=160000
        if s:
            assert 2*level-second<=600000 and 2*level+3*second<=1200000
            room=[x-1-first,max(0,level-second-x-1)]
            assert min(room)>=0
            for y in s:
                i=room.index(max(room))
                assert room[i]>=y
                room[i]-=y
                if i:third+=y
                else:first+=y
        assert first<x and 2*x+second+2*third<600000 and 2*x+5*second+2*third<1200000
    print('allocations',counts)
verify_packing()
# Independently integrate (543) using monotone sums on either side of 1/4.
for k,b in [(8,0.499),(7,0.49)]:
    a=.5/k
    edges=np.linspace(a,b,200001)
    mid=(edges[:-1]+edges[1:])/2
    f=lambda t:k/(t*(.5-t))
    approx=np.sum(f(mid))*(b-a)/len(mid)
    true=2*k*log((k-1)*b/(.5-b))
    assert abs(approx-true)<1.e-5
    print("direct midpoint vs closed",approx,true)