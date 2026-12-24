"""Paper 25. Finite identities and numerical enclosures only.
Run with python3 -B. Nothing is written. Finite examples use toy thresholds.
These checks do not establish asymptotic claims or the twin prime conjecture.
"""

def sieve_constants():
    from math import isqrt
    from fractions import Fraction as Q
    n=9000;S=0
    for j in range(n//9,499*n//1000):
     B=Q(56147*11*n*n,200000*min(j*(n//2-j),(j+1)*(n//2-j-1)))
     m=Q(4*n*n,7*j*j) if 3*j<n else Q(n*n,j*(n-j))
     y=min(B/2,m);v=10**12*y*(B-y);S+=isqrt((v.numerator-1)//v.denominator)+1
    print("J",S,S/(n*10**6))
    N=100000;T=10**12;U=[0]*(9*N+1);V=U.copy()
    A=4*N*T;B=0
    for i in range(N,9*N+1):
     if i>2*N:
      A+=V[i-N-1]+V[i-N];B+=U[i-N-1]+U[i-N]
     U[i]=A//(2*i);V[i]=B//(2*i)
     if i in [450000,550000,900000]:print(i,U[i],V[i])
    for C in [5000,8192,10000]:
     print(5.0209-.016004-4.0492*1.00047-9.05*(1.01+1.00047/C-2*.99953+1)**.5)

def sharing_integral():
    from math import isqrt
    from fractions import Fraction as R
    n=900;S=10**9
    def low(x):return isqrt(x.numerator*S*S//x.denominator)
    A={};B={};H={}
    for i in range(n//9,4*n//9):
     x=R(i,n);y=R(i+1,n)
     if i<n//3:
      l=R(1,2)*(1-2*y)/(11*y*R(56147,100000));u=R(4,7)*(1-2*x)/(11*x*R(56145,100000))
     else:
      l=(1-2*y)/(11*(1-y)*R(56147,100000));u=(1-2*x)/(11*(1-x)*R(56145,100000))
     A[i]=low((1-u)/u);B[i]=low(l/(1-l));H[i]=low(1/min(u*(1-u),l*(1-l)))+1
    m=0;k=0
    for i in range(n//9,n//3):
     for j in range(i+1,(n-i-3)//2+1):
      z=n-i-j
      r=z-2
      l=j+1
      m+=n*(r+2*max(0,r-2*l))*(A[i]+B[j])**2//(r*(H[i]+H[j])*(i+1)*(j+1)*(n-i-j))
      k+=1
    print(m,k,m/S)

def row_bound():
    from math import isqrt
    from fractions import Fraction as R
    n=9000;S=10**7;lo=0;hi=0
    for i in range(n//9,499*n//1000):
     x=R(i,n);y=R(i+1,n)
     l=R(56145*11,200000)/max(x*(R(1,2)-x),y*(R(1,2)-y))
     u=R(56147*11,200000)/min(x*(R(1,2)-x),y*(R(1,2)-y))
     m=R(1,2*y*y) if 3*i<n else 1/(y*(1-y))
     M=R(4,7*x*x) if 3*i<n else 1/(x*(1-x))
     z=min(M,u/2)
     h=isqrt(int(S**2*z*(u-z)))+1
     g=isqrt(int(S**2*min(m*(l-m),M*(l-M))))
     lo+=g
     hi+=(4*h*n+i-1)//i
    print(lo,hi,lo/(S*n),hi/(S*n),1.00047*hi/lo)

def refined_row_bound():
    from math import isqrt
    from fractions import Fraction as R
    n=9000;S=10**7;lo=0;hi=0
    for i in range(n//9,499*n//1000):
     x=R(i,n);y=R(i+1,n)
     l=R(56145*11,200000)/max(x*(R(1,2)-x),y*(R(1,2)-y))
     u=R(56147*11,200000)/min(x*(R(1,2)-x),y*(R(1,2)-y))
     m=R(1,2*y*y) if 3*i<n else 1/(y*(1-y))
     M=R(4,7*x*x) if 3*i<n else 1/(x*(1-x))
     z=min(M,u/2)
     h=isqrt(int(S**2*z*(u-z)))+1
     g=isqrt(int(S**2*min(m*(l-m),M*(l-M))))
     lo+=g
     a=R(3,5) if 3*i<n else min(1-y,(2+3*x)/5)
     hi+=(2*h*a.denominator+a.numerator-1)//a.numerator
    print(lo,hi,lo/(S*n),hi/(S*n),1.00047*hi/lo)

def allocation_and_windows():
    from math import isqrt,log
    from fractions import Fraction as F
    X=2**18
    div=list(range(X+3))
    for i in range(2,isqrt(X+2)+1):
     if div[i]==i:
      for j in range(i*i,X+3,i):
       if div[j]==j:div[j]=i
    def prime(n):return n>=2 and div[n]==n
    def fac(n):
     while n>1:
      p=div[n];yield p;n//=p
    tot=gain=triples=0
    for n in range(X//2+1,X+1,2):
     P=list(fac(n))
     if len(P)!=len(set(P)) or len(P)<2:continue
     I=[q for q in P if q**9>=X and q*q<X and min(P)**11*q*q>X]
     if not I:continue
     a={q:F(2*q%17+1,21) for q in I}
     w={q:F(q%19+2,33) for q in I}
     x={q:int(q==P[0])-a[q] for q in I}
     k=sum(x.values())/sum(w.values());y={q:k*w[q] for q in I}
     assert sum(x.values())==sum(y.values())
     assert len(set((-1)**len(list(fac(n//q))) for q in I))==1
     g=sum((x[q]**2-y[q]**2)/w[q] for q in I)
     assert g==sum((x[q]-y[q])**2/w[q] for q in I) and g>=0
     if P[0] in I and P[1] in I:
      u,v=P[:2];assert g>= (x[u]/w[u]-x[v]/w[v])**2/(1/w[u]+1/w[v]);triples+=1
     gain+=g>0;tot+=1
    print("Allocation examples, strict gains, two-factor bounds",tot,gain,triples)
    tests=0
    for r in [601,609,793,991,1009]:
     for h in [-2,2]:
      a=X//(2*r)+1;b=X//r
      V=[q for q in range(a,b+1) if prime(q) and prime(q*r+h)]
      for H in [3,14,41,123]:
       obs=0
       for k in range(H):
        s=[(q-k)//H for q in V]
        obs+=sum(s.count(z)*(s.count(z)-1) for z in set(s))
       assert obs==sum(max(0,H-abs(q-p)) for q in V for p in V if q!=p)
       tests+=1
    print("Short window identities",tests)

def insertion_chain():
    from math import isqrt,log,prod,sqrt
    from fractions import Fraction as Q
    import itertools
    X=2310
    W=6; upper=X*9000+2
    P=bytearray(b'\x01')*(upper+1);P[:2]=b'\x00\x00'
    for i in range(2,isqrt(upper)+1):
     if P[i]:P[i*i::i]=b'\0'*((upper-i*i)//i+1)
    def factors(t):
     k=2
     while k*k<=t:
      while t%k==0:
       yield k;t//=k
      k+=1
     if t>1:yield t
    rows={}
    for n in range(X//2+1,X+1):
     for p in set(factors(n)):
      r=n//p
      if r>1 and p>=5 and r%2 and min(factors(r))>=5:
       rows.setdefault(r,[]).append(p)
    def stats(a,h):
     orig=0;other=0
     for r,qs in rows.items():
      for q in qs:
       assert a*r*q+h<=upper
       assert (a*r*q+h-r*q-h)%W==0
       assert (len(list(factors(a*r*q)))-len(list(factors(r*q))))%2==0
       if min(factors(r))*r>X: orig+=P[a*r*q+h]
       else:other+=P[a*r*q+h]
     prime=sum(P[n]*P[a*n+h] for n in range(X//2+1,X+1))
     return orig,other,prime
    M=0
    for h in (2,-2):
     for u,p in [(5,11),(7,13)]:
      for v,q in [(11,5),(13,7)]:
       if len(set([u,v,p,q]))<4:continue
       a=[1,u*p,u*p*v*q]
       assert all(j%W==1 for j in a)
       f=[stats(j,h) for j in a]
       for ((D,E,T),(d,e,t)) in zip(f,f[1:]):
        G=D-d;H=e-E
        assert G-H==D+E-d-e
        assert G==t-T+(D+T)-(d+t)
       assert sum(x[2]-y[2] for y,x in zip(f,f[1:]))==f[-1][2]-f[0][2]
       M+=1
    print("toy chains",M,"rows",len(rows))
    assert Q(955696,10**6)*2-Q(47,10**5)*Q(46108,1000)>Q(188972,100000)
    assert Q(188972,100000)-Q(46108,1000)*Q(409,10000)>Q(38,10000)
    assert (Q(95379,10**5)-Q(42,10000))**2>Q(9045,1000)*Q(7876,1000)*Q(1125,10000)**2
    assert Q(50209,10000)-Q(16004,10**6)-Q(1,1000)-9*Q(565097,10**6)+Q(9,10)>Q(818,1000)
    assert Q(818,1000)-Q(94,10**5)*Q(46108,1000)>Q(774,1000)
    assert (Q(818,1000)-Q(15,100)*Q(40492,10000))/4>Q(52,1000)
    assert (Q(774,1000)-Q(46108,100000))/4>Q(78,1000)
    assert Q(54,1000)/17>Q(3,1000)
    assert Q(48,1000)/4>Q(1,100)
    print("rational thresholds pass")

def neighbor_selection():
    from math import isqrt,log,prod
    from random import Random
    from fractions import Fraction as Q
    rng=Random(91)
    N=2**16
    limit=2*N+4
    spf=list(range(limit+1))
    for p in range(2,isqrt(limit)+1):
     if spf[p]==p:
      for n in range(p*p,limit+1,p):spf[n]=min(p,spf[n])
    def fs(n):
     while n>1:
      yield spf[n];n//=spf[n]
    def sign(n):return (-1)**len(list(fs(n)))
    def P(n):return n>1 and n==spf[n]
    def A(n):
     fac=list(fs(n));assert len(set(fac))==len(fac)
     div=[(1,1)]
     for p in fac:div+=[(d*p,-s) for d,s in div]
     return sum(s*max(0,log(n)/2-log(d)) for d,s in div)
    def rows(y,z):
     R=lambda n:spf[n]>y
     f=lambda n:sign(n)*R(n)
     G=lambda n:n%2 and n%3!=0 and all(p<=z or p>y for p in fs(n))
     def scale(n,mod):
      if not R(n):return 0
      return 1+f(n-2)+f(n+2)-mod*sign(n)*(1-G(n-2)-G(n+2))
     Pairs=E=O=signedchecks=evenweight=0
     T=AA=AP=PA=S0=Se=0
     for n in range(N+1,2*N-1):
      if not (R(n) and R(n+2)):continue
      Pairs+=1;E+=sign(n)==sign(n+2)==1;O+=sign(n)==sign(n+2)==-1
      evenweight+=(sign(n)==1)*scale(n,0)+(sign(n+2)==1)*scale(n+2,0)
      if len(set(fs(n)))<len(list(fs(n))) or len(set(fs(n+2)))<len(list(fs(n+2))):continue
      a=A(n);b=A(n+2);p=log(n)*P(n);q=log(n+2)*P(n+2)
      assert abs((1-sign(n))*a-p)<1e-9
      assert abs((1-sign(n+2))*b-q)<1e-9
      T+=p*q;AA+=a*b;AP+=a*q;PA+=p*b
      S0+=(scale(n,0)+scale(n+2,0))*a*b
      Se+=((sign(n)==1)*scale(n,0)+(sign(n+2)==1)*scale(n+2,0))*a*b
      signedchecks+=1
     assert 4*E==evenweight
     assert abs(S0-(4*AA-AP-PA))<1e-6
     assert abs(Se-(4*AA-2*AP-2*PA+T))<1e-6
     print("cutoffs",y,z,"rough pairs",Pairs,"even pairs",E,"odd pairs",O,"squarefree checks",signedchecks)
     for mod in [0,1]:
      B=set();even=0
      for n in range(N+1,2*N):
       b=scale(n,mod)
       assert b in (0,1,2)
       if b:assert not P(n-2) and not P(n+2)
       if mod and b and sign(n)==1: assert G(n-2) or G(n+2)
      for j in range(N//6+1,2*N//6):
       a,b=6*j-1,6*j+1
       toss=rng.randrange(5)
       if toss<scale(a,mod):B.add(a)
       elif toss<scale(a,mod)+scale(b,mod):B.add(b)
      assert all(n+2 not in B and not P(n-2) and not P(n+2) for n in B)
      print("  sampled with weights /5",mod,len(B),sum(sign(n)==1 for n in B))
    for y,z in [(13,5),(37,11),(113,29)]: rows(y,z)

def fixed_power_bounds():
    from fractions import Fraction as Q
    from math import factorial, comb
    from itertools import product
    def lowlog(x):
     t=(x-1)/(x+1)
     return 2*sum(t**i/i for i in range(1,40,2))
    v=Q(437,1000);c=Q(1,16);g=Q(21,100)
    x=[Q(3,4)+Q(i,80) for i in range(11)]
    A=Q(5493,10000)*lowlog(x[0]/v)/(2*c)
    B=sum(lowlog((1-x[i+1])/c-1)/((1-x[i])*x[i+1]) for i in range(10))/80
    U=(1-2*v-c)**2/(4*v*v*c)
    D=(v-c)*Q(56147,100000)/(2*c)
    print("weighted integral and pair upper",float(A),float(B),float(U),float(A+B-U),float(D))
    assert A>Q('2.37359') and B>Q('.44111') and U<Q('.08446') and A+B-U>Q('2.73024') and D<Q('1.68217')
    val=(v-c)*(2*g*Q('3.4916')+(1-2*g)*Q('2.73024')-g*Q('1.68217'))
    assert val>Q('1.0099')
    print("net coefficient lower",val,float(val))
    for i in range(565):
     for j in (0,564):
      assert (Q(i+j,1000)-2*g*Q(i*j,1000000))<=1
    for k in range(1,5):
     for j in range(k,9):
      count=sum(max(a.count(i) for i in range(4))>=k for a in product(range(4),repeat=j-1) for a in [a+(0,)])
      def multinomial(c):
       m=factorial(j)
       for i in c:m//=factorial(i)
       return m
      pred=4**j-sum(multinomial(c) for c in product(range(k),repeat=4) if sum(c)==j)
      assert count*4==pred
    print("all 26 fixed-last color tests passed")
    print("limit fraction lower",float(lowlog(Q(16,15))))

def marked_multiplicity():
    from fractions import Fraction as Q
    from itertools import combinations
    from math import isqrt
    T=200000;spf=list(range(T+1))
    for i in range(2,isqrt(T)+1):
     if spf[i]==i:
      for j in range(i*i,T+1,i):
       if spf[j]==j:spf[j]=i
    def fac(m):
     while m>1:
      yield spf[m];m//=spf[m]
    n0=0;ns=0
    for m in range(1,T+1,2):
     if m%3==0:continue
     ps=list(fac(m))
     bands=[[p for p in set(ps) if 2**j<=p<2**(j+1)] for j in range(2,18)]
     for gap in (1,2,4):
      grids=[list(range(i,len(bands),gap)) for i in range(gap)]
      for k in (1,2):
       ok=next(([i for i in g if bands[i]][:k] for g in grids if sum(bool(bands[i]) for i in g)>=k),None)
       if not ok:continue
       n0+=1
       mult=Q(1)
       for i in ok:mult*=sum((Q(1,len(bands[i])+int(ps.count(p)>1)) for p in bands[i]),Q(0))
       assert 0<mult<=1
       if len(set(ps))==len(ps):
        assert mult==1
        ns+=1
    print('finite weights',n0,ns)

def three_prime_transfer():
    from math import log,isqrt,prod
    from fractions import Fraction as Q
    from collections import defaultdict
    # Finite checks use small substituted thresholds, not asymptotic estimates.
    def factors(n):
        p=2
        while p*p<=n:
            while n%p==0:
                yield p;n//=p
            p+=1
        if n>1:yield n
    def mu(n):
        fs=list(factors(n))
        return (-1)**len(fs) if len(set(fs))==len(fs) else 0
    def divs(n):
        return [d for d in range(1,isqrt(n)+1) if n%d==0]+[n//d for d in range(1,isqrt(n)+1) if n%d==0 and d*d!=n]
    def L(n):
        s=set(factors(n))
        return log(next(iter(s))) if len(s)==1 else 0
    count=0
    for U in [3,7,13]:
     for v in range(U+1,800):
        ds=divs(v)
        a=sum(mu(d)*log(v//d) for d in ds if d<=U)
        b=sum(mu(d)*L(l) for d in ds if d<=U for l in divs(v//d) if l<=U)
        c=sum(mu(d)*L(l) for d in ds if d>U for l in divs(v//d) if l>U)
        assert abs(a-b+c-L(v))<1e-10
        count+=1
    print('Vaughan identities',count)
    v=Q(18,20)
    lower=2*sum(v**i/i for i in range(1,400,2))
    assert lower**2/2>Q('4.334') and lower**2*Q('0.475')/2>Q('2.05')
    print('reciprocal mass coefficients',float(lower**2/2),float(lower**2*Q('0.475')/2))
    assert Q('.039')+Q('.4')+Q('.01')<Q('.45')
    total=0
    for d in (1,2,3,5,7,15,35):
     for e in (1,5,7,35):
        if set(factors(d))&set(factors(e)):continue
        p=11
        for h in [-2,2]:
         for a in range(d):
            if any(a%q==0 for q in factors(d)):continue
            n=lambda m: m%d==a and (m+h)%e==0
            ref=[m for m in range(d*e) if n(m)]
            ext=[m for m in range(d*e*p) if n(m) and (m+h)%p==0]
            assert len(ref)==len(ext)==1
            assert all(ext[0]%q!=0 for q in factors(d*e*p))
            total+=1
    print('CRT correction classes',total)


def separated_cutoffs():
    from math import prod,log,isqrt
    from fractions import Fraction as Q
    from itertools import combinations
    def subsets(p):
        return [(prod(v),(-1)**i) for i in range(len(p)+1) for v in combinations(p,i)]
    ps=(3,5,7,11,13,17,19,23)
    trials=0
    for n,_ in subsets(ps):
        fs=[p for p in ps if n%p==0]
        ds=subsets(fs)
        for limit in (9,60,130,500,2000):
            for z in (7,13,23):
                small=subsets([p for p in fs if p<=z])
                exact=int(len(small)==1)
                approx=sum(mu for d,mu in small if d<=limit)
                stop=sum(limit<d*z and d<=limit for d,mu in small)
                assert abs(exact-approx)<=stop
                trials+=1
        for cutoff in (8,20,50,100,300):
            for r,_ in ds:
                other=subsets([p for p in fs if r%p])
                s=sum(mu for d,mu in ds if d<=cutoff)
                af=sum(mu*sum(m for j,m in other if d*j<=cutoff) for d,mu in ds if r%d==0)
                assert s==af
            for upper in (cutoff+3,cutoff*2,cutoff*4):
                e=sum(mu for d,mu in ds if d<=upper)
                if s*e<0:assert abs(s-e)>=2
                assert 4*max(0,-s*e)<=(s-e)**2
                assert 4*max(0,s*e)<=(s+e)**2
        for prime in fs:
            other=n//prime
            if 1<other<=50 and prime>100:assert sum(mu for d,mu in ds if d<=55)==0
    print("Stopped expansions",trials,"and divisor identities passed")
    def enclosure(x):
        v=(x-1)/(x+1)
        low=2*sum(v**i/i for i in range(1,160,2))
        err=2*abs(v)**161/(161*(1-v*v))
        return low-err,low+err
    for a,b in [('0.3733','-0.000108'), ('4.312','-0.00071'), ('4.3119','-0.00063')]:
        t=Q(a)
        assert t*(1+enclosure(2/t)[1])-1<Q(b)
    floor=(Q('0.56121')/Q('0.175')-1)*4*enclosure(Q(13,7))[0]-4
    assert floor>Q('1.46')
    print('Exponent inequalities passed, lower coefficient',float(floor))
    assert Q('.170')-Q('.044')-Q('.125')==Q('.001')
    assert Q('.125')+2*Q('.175')==Q('.475')


if __name__ == "__main__":
    for test in (sieve_constants, sharing_integral, row_bound, refined_row_bound, allocation_and_windows, insertion_chain, neighbor_selection, fixed_power_bounds, marked_multiplicity, three_prime_transfer, separated_cutoffs):
        print("\n" + test.__name__)
        test()
