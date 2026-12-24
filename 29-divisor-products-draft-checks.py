from fractions import Fraction as Q
from math import factorial as fac,prod
def verify_volume():
    scale=10**16
    total=count=0
    step=25
    sub=4
    for A in range(50010,51100,109):
        B=A+109; d=57000-B
        for z in range(3710,d-step+1,step):
            for y in range(z+step,d+z-step+1,step):
                L=2*max(y+step,B-28500-y-z)
                U=min(2*(d+y+z),A-y-z-2*step)
                if U<=L:continue
                count+=1
                for i in range(sub):
                    t=2*sub*L+(2*i+1)*(U-L)
                    a=4*sub*(B-y-z)-t
                    assert a>0 and t>0
                    total+=scale*109*step**2*(U-L)*8*sub//((z+step)*(y+step)*t*a)
    print(total,count,total/scale)
    return Q(total,scale)
M=verify_volume()
def log_up(y):
    z=(y-1)/(y+1)
    return 2*sum(z**(2*i+1)/(2*i+1) for i in range(60))+2*z**121/((1-z*z)*121)
a=Q(371,10000);r=Q(109,10000);b=Q(285,1000);c=a+r;d=Q(5001,10000)-b-2*c
one=sum(log_up(x/(x-r)) for x in (b,d,c,c))
two=6*r*Q(28,100)/a
three=4*r*Q(28,100)/a*log_up(b/a)/3
assert log_up(Q(25,7))<Q(32,25)
print(float(one),float(two),float(three))
assert one<Q('.651') and two<Q('.494') and three<Q('.224')
assert 1+one+two+three<Q('2.37')
print("norm gain",float(4*Q('.026')*M/Q('2.37')))
from fractions import Fraction as Q
from math import factorial as fac,prod
def verify_extra(step=100):
    scale=10**16
    total=count=0

    sub=2
    for A in range(50010,51100,109):
        B=A+109; d=57000-B
        for z in range(3710,d-step+1,step):
            for x in range(z+step,d+z-step+1,step):
                for y in range(x+step,min(14400,d+z+x-step)+1,step):
                    L=2*max(y+step,B-28500-y-z-x)
                    U=min(2*(d+y+z+x),A-y-z-x-3*step)
                    if U<=L:continue
                    count+=1
                    for i in range(sub):
                        t=2*sub*L+(2*i+1)*(U-L)
                        a=4*sub*(B-y-z-x)-t
                        assert a>0 and t>0
                        total+=scale*109*step**3*(U-L)*8*sub//((z+step)*(x+step)*(y+step)*t*a)
    print(total,count,total/scale)
    return Q(total,scale)

M5=verify_extra(100)
assert M==Q(102796050918470,10**16) and M>Q(".01027")
assert M5==Q(58180482935261,10**16) and M5>Q(".00581")
d=Q('.5001')-b-3*c
e1=sum(log_up(x/(x-r)) for x in (b,d,c,c,c))
e2=10*r*Q('.28')/a
e3=10*r*Q('.28')/a*log_up(b/a)/3
e4=5*r*Q('.28')/a*log_up(b/a)**2/12
print("five losses",*[float(t) for t in (e1,e2,e3,e4)])
assert all(x<Q(y) for x,y in zip((e1,e2,e3,e4),['.979','.823','.560','.143']))
assert log_up(b/a)<Q("2.05")
gap=sum((4*x-N*x*x/Q('.026'))*m for x,N,m in
        [(Q('.022'),Q('2.37'),Q('.01027')),(Q('.015'),Q('3.51'),Q('.00581'))])
assert gap>Q('.0006227')
assert gap-Q(8,10**8)*1000>Q('.00054')
u=Q('.026')/Q('.489')-Q('.026')/Q('.4999')
assert u<Q('.035')**2 and 1/Q('.052')**2<370
assert 2*Q('2.05')**3/6<Q('2.88') and 2*Q('2.05')**4/24<Q('1.48')
assert 45+370*(1+750*Q('.035'))*(Q('.022')*Q('2.88')+Q('.015')*Q('1.48'))<1000
def expup(t):
    return sum(t**j/fac(j) for j in range(40))+2*t**40/fac(40)
assert log_up(Q(2))<Q('.7') and Q('1.414214')**2>2
assert (Q('1.414214')*Q('1.7')+Q('8.4')*Q('1.414214')/2)/2<Q('4.18')
x=(Q('1.5')-Q('1.414214'))*Q('.69')
assert 2*sum(Q(1,3**(2*j+1)*(2*j+1)) for j in range(4))>Q('.69')
assert 2*Q('.31')*expup(Q('4.18'))/(x-x*x/2)<750
assert Q(7,24)/Q('3.1')<Q('.31')**2
print("gain",float(gap))

def partition_tests():
    from itertools import combinations
    from random import Random
    rng=Random(251229)
    hits={4:0,5:0}
    boxes=0
    # Unit is one hundred-thousandth. Sample proper ordered lists in the region.
    for j in (4,5):
        while hits[j]<1000:
            x=sorted(rng.sample(range(3711,21501),j-1),reverse=True)
            y=rng.randint(50011,51099)-sum(x)
            if y<=3710 or y in x:continue
            x=sorted(x+[y],reverse=True)
            if any(sum(x[:k])+2*t>=57000 for k,t in enumerate(x)):continue
            T=sum(x)
            assert T>50000 and T-min(x)+2600<50000
            sums=[(0,1)]
            for t in x:sums.extend([(a+t,-b) for a,b in sums])
            assert sum(2*b for a,b in sums if a<50000)==2*(-1)**(j+1)
            assert all(t>2600 for t in x)
            if hits[j]<20:
                p=[0]
                for t in x+[2600]:p.extend([a+t for a in p])
                q=sorted(p)
                # Split capacity first bin in [m,m+1), rounded downward at the left.
                assert q[0]==0 and q[-1]<57100
                assert max(b-a for a,b in zip(q,q[1:]))<=57100-q[-1]
                boxes+=1
            hits[j]+=1
    print("marked derivatives, partitions",hits,boxes)
partition_tests()
def test_centered():
    from fractions import Fraction as F
    from math import gcd,lcm,factorial
    from itertools import combinations
    z=F('.0041')
    k=z+F('.511')
    assert (3+33*k)/20==F('.999915')<1 and 15*k/8==F('.9658125')<1
    gain=sum((4*b-c*b*b)*z*m for b,c,m in [(F('.844'),F('2.37'),F('.01027')),(F('.570'),F('3.51'),F('.00581'))])
    assert gain>F('.0000982131')
    print('centered gain',float(gain))
    def R(x,t):
        z=[(0,1)]
        for v in x:z.extend([(u+v,-s) for u,s in z])
        return sum(s*max(0,t-u) for u,s in z)
    assert R([125]*8,537)==-1205
    count=0
    for j in range(1,9):
        for t in combinations(range(1,13),j-1):
            x=[v-u for u,v in zip((0,)+t,t+(13,))]
            for h in (1,4,6,7,9,12):
                assert R(x,h)-(-1)**j*R(x,13-h)==13*int(j==1)
                count+=1
    eps=F(1,10**12)
    assert F(20000,factorial(3999))<eps*F(1,160000)**10
    assert 20*F(1,10**9)+8*F(1,10**9)+3*eps*11<4*F(1,10**8)
    print('reflection',count)
    def mob(n):
        s=1
        for p in range(2,n+1):
            if n%p==0:
                n//=p
                if n%p==0:return 0
                s=-s
        return s
    # Identity (74) holds for any profile. Choose an integral linear ramp in d.
    for T in range(2,42):
        lhs=sum(F(mob(d)*mob(e)*(T-d)*(T-e),lcm(d,e)) for d in range(1,T+1) for e in range(1,T+1))
        rhs=0
        for k in range(1,T+1):
            phi=sum(gcd(i,k)==1 for i in range(1,k+1))
            v=sum(F(mob(t)*(T-k*t),t) for t in range(1,T//k+1) if gcd(k,t)==1)
            v2=sum(F(mob(t)*(T-k*a*t),a*t) for a in range(1,T//k+1) if k**6%a==0 for t in range(1,T//(k*a)+1))
            assert v==v2
            rhs+=F(mob(k)**2*phi,k*k)*v*v
        assert lhs==rhs
    # Complete-period compatibility and both orientations.
    for m in range(1,61):
        for n in range(1,61):
            L=lcm(m,n)
            for h in [-2,2]:
                assert sum((u+h)%n==0 for u in range(0,L,m))==int(2%gcd(m,n)==0)
    print('40 quadratic divisor sums, 7200 full-period checks')
    # Synthetic profiles in place of logarithms for an exact check of the centering algebra.
    for X in [128,256,512,1024]:
        I=range(X+1,2*X+1)
        P={n:int(all(n%d for d in range(2,n))) for n in I}
        def W(t):
            return {n:sum(F(mob(d)*(t-d),t-1) for d in range(1,t) if n%d==0) for n in I}
        B,D,G=W(11),W(3),W(7)
        J={n:(D[n]-B[n])/5 for n in I}
        Y={n:B[n]-P[n]+F((n%35==0),7)*D[n] for n in I}
        E={n:G[n]-B[n] for n in I}
        def center(T):
            c=sum(T.values())/sum(J.values())
            return {n:T[n]-c*J[n] for n in I}
        A,E=center(Y),center(E)
        def pair(U,V):return sum(U[n]*V[n+2] for n in range(X+1,2*X-1))
        for s in [F(-1),F(-1,4),F(0),F(2,5),F(1)]:
            H={n:A[n]+s*E[n] for n in I}
            V={n:H[n]+P[n] for n in I}
            assert sum(H.values())==0 and all(not P[n] or H[n]==0 for n in I)
            assert pair(H,H)==pair(V,V)-pair(V,P)-pair(P,V)+pair(P,P)
    print("20 finite centered expansions")
test_centered()
def check_model():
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
    assert F('10.667730176')<B[38][0]<=B[38][1]<F('10.667730200')
    assert 0<=Dk[38][0]<=Dk[38][1]<F('.000000008')
    print("model at 19",*[float(x) for x in B[38]],float(Dk[38][1]))
check_model()
def check_wedge():
    from functools import lru_cache
    from itertools import combinations_with_replacement as cwr
    @lru_cache(None)
    def partitions(n,low=1):
        if n==0:return [()]
        return [(p,)+q for p in range(low,n+1) for q in partitions(n-p,p)]
    @lru_cache(None)
    def bits(x):
        mask=1
        for t in x:mask|=mask<<t
        return mask
    def combined(x,y):
        mask=bits(x)
        for t in y:mask|=mask<<t
        return mask
    def succeeds(x,y,N):
        u,v=sum(x),sum(y)
        a=u+v-N
        lo=a+1;hi=(N-a-1)//3
        if (combined(x,y)>>lo)&((1<<(hi-lo+1))-1):
            assert 3*u+v+hi<3*N
            return 1
        p,q=max(x),max(y)
        if 100*min(p,q)<=9*N:return 0
        r=u-p;s=v-q;R=r+s
        return 2 if 2*a+s<2*v and 32*(R-N+max(R,a))+7*max(0,2*v-2*r-3*s)<0 else 0
    # Exhaust all integer partitions on four grids, including lengths above fifteen.
    expected={('1111','1111'),('1111','112'),('1111','22'),('1111','13'),('112','112'),('112','22'),('22','22')}
    boundary=0
    for g in [1,2,3,4]:
        found=set()
        for x,y in cwr(partitions(4*g),2):
            boundary+=1
            if not succeeds(x,y,7*g):
                assert all(t%g==0 for t in x+y)
                found.add(tuple(sorted(''.join(str(t//g) for t in z) for z in [x,y])))
        assert found==expected,(found,expected)
    print('balanced partition pairs',boundary)
    counts=[0,0,0]; grids=0
    for N in range(14,35):
        for a in range(1,N//6+1):
            if 100*a<=13*N:continue
            for v in range(max(49*N//100+1,3*a+1),(N+a)//2+1):
                u=N+a-v
                if u<=4*a:continue
                grids+=1
                for x in partitions(u):
                    for y in partitions(v):
                        flag=succeeds(x,y,N)
                        assert flag,(N,a,x,y)
                        counts[flag]+=1
    print('wedge grids, selections, smooth pairs',grids,counts[1:])
    assert grids and counts[1] and counts[2]
    # Signs in (136), the support implication (140), and the eliminated outer strip.
    n=10000;tested=0
    for delta in [1,4,9]:
        for x in range(0,n//2+delta+1,10):
            for y in range(x,n//2+delta+1,10):
                B,A=sorted([abs(x-n//2),abs(y-n//2)])
                D=3*A+4*B
                if D<n//2 and 7*(A+B)>=n:
                    u,v=n//2+A,n//2+B
                    assert min(u-4*(A+B),v-3*(A+B))>0
                if 7*(x+y)>=6*n+21*delta:assert D<=n//2-2*delta
                if D>n//2-2*delta:
                    assert D==7*n//2-3*x-4*y+8*max(0,y-n//2)
                    assert 3*x+4*y<3*n+10*delta
                tested+=1
    print('support checks',tested)
check_wedge()

def check_double():
    from math import gcd
    from collections import Counter
    from functools import lru_cache
    from fractions import Fraction as F
    @lru_cache(None)
    def units(m):
        return [(u,pow(u,-1,m)) for u in range(m) if gcd(u,m)==1]
    def loc(m,t,h):
        return Counter((t*b+h*i)%m for b,i in units(m))
    tested=0
    for m in [15,21,35,45,63,75,105,135,165,225,315]:
        l=1
        for p in [3,5,7,11]:
            t=m;f=1
            while t%p==0:t//=p;f*=p
            if f>=p*p:l*=f
        r=m//l
        for q in [1,2,7,11]:
            if gcd(m,q)>1:continue
            for h in [-15,-7,-3,1,3,5,7,9,11,15]:
                for t in [-9,-5,-3,-2,0,1,3,5,7,15]:
                    g=gcd(r,h,t);d=r//g
                    for delta in [-2,2]:
                        v=delta*h*pow(q,-1,m)
                        original=loc(m,t,v)
                        # Exact histogram of the phase numerator after splitting by CRT.
                        a=loc(l,t*pow(r,-1,l),v*pow(r,-1,l))
                        b=loc(d,1,t*v*pow(l*g,-1,d)**2)
                        z=Counter()
                        for i,f in a.items():
                            for j,k in b.items():z[(i*r+j*l*g)%m]+=f*k*len(units(g))
                        assert original==z
                        tested+=1
    maps=0
    for p in [3,5,7,11,13,17,19]:
        for a in range(1,p):
            for b in range(1,p):
                for w in range(p):
                    fs={(a,0),(b,0),(a,a*w%p),(b,b*w%p)}
                    assert (len(fs)==4)==(w!=0 and a!=b)
                    maps+=1
    for d in (3,5,7):
        for N in (51,60,79):
            H=5
            V=lambda n: (n*n+n+2)%17-8 if 1<=n<=N else 0
            total=sum(sum(V(n+d*i) for i in range(1,H+1))**2 for n in range(1-d*H,N+1))
            assert total==H*sum(V(n)**2 for n in range(1,N+1))+2*sum((H-h)*sum(V(n)*V(n+h*d) for n in range(1,N+1)) for h in range(1,H))
    assert (F(2)+2+F(7,4))/2==F(23,8)
    assert 4+F(23,8)==F(55,8)<7
    print("phase histograms",tested,"local map tests",maps,"shifted interval identities",9)
check_double()

def check_lengths():
    from math import gcd
    from collections import Counter
    from functools import lru_cache
    from fractions import Fraction as F
    @lru_cache(None)
    def units(m):return [(b,pow(b,-1,m)) for b in range(m) if gcd(b,m)==1]
    def hist(m,t,h):
        return Counter((t*b+h*i)%m for b,i in units(m))
    checks=0; shared=0; mixed=0
    for m in [1,3,5,7,9,15,21,25,27,35,45,49,63,75,81,99,105,125,135,175,225,315]:
        for t in [-35,-9,-2,0,3,5,7,11,15,27,45,75]:
            for h in [-21,-10,-3,0,1,5,9,12,15,25,35,45,63]:
                for c in [-2,1,2,7]:
                    if gcd(c,m)!=1:continue
                    g=gcd(m,t,h);M=m//g
                    a=hist(m,t,h*c)
                    b=hist(M,1,(t//g)*(h//g)*c)
                    assert len(units(m))%len(units(M))==0
                    f=len(units(m))//len(units(M))
                    assert f<=g and a==Counter({g*k:f*v for k,v in b.items()})
                    checks+=1;shared+=gcd(g,M)>1
                    mixed+=min(gcd(t//g,M),gcd(h//g,M))>1
    print('full prime powers, noncoprime reduction, mixed local units',checks,shared,mixed)
    # All equations below are integer scaled with lengths in units 1/N.
    N=1000;tested=0;points=0
    for a in range(131,150):
        for u in range((N+a+1)//2,4*a+1):
            v=N+a-u
            if v<=490 or 3*v>=2*(N-a) or 35*u+24*a>=24*N:continue
            points+=1
            assert 247*a<37*N and 2*u>=N+a and u<600
            assert 3*u+a<2*N and 3*a<450
            for s in range(0,a+1,5):
                n0=2*u+s-N
                for d in range(0,min(a,u-v+s)+1,5):
                    for z in [0,10,60,u]:
                        # Scale w, b1 and j by 4,4,8 respectively.
                        w=max(0,u-4*z-4*d)
                        b=4*(u-d)-w
                        n1=n0-2*d
                        j=8*n1-b-4*z
                        assert n1>=0 and 4*n1<b
                        assert j>=8*n0-3*u-16*d-8*z
                        start=16*(3*u+2*s-z-3*d)
                        if d>=50:assert start<32*N
                        else:
                            assert 3*w<4*(u-d)
                            assert start-16*s<32*N
                            assert start-j<=35*u+24*s+8*N-32*d-8*z<32*N
                        tested+=1
    assert points>0
    print('unequal grids and frequency losses',points,tested)
    hits=0;added=0
    for x in range(3000,5002,2):
        for y in range(x,5002,2):
            A,B=sorted((abs(5000-x),abs(5000-y)),reverse=True)
            old=3*A+4*B
            new=min(13*old,max(13*(2*A+5*B),59*A+24*B))
            if new>13*4998:
                assert 3*x+4*y<30010
                assert 2*x+5*y<30012 or 59*x+24*y<350074
            if new<13*5000 and old>=5000:added+=1
            hits+=1
    x,y=4190,4350
    assert 3*x+4*y<30000 and 2*x+5*y>30012 and 59*x+24*y>350074
    print('support grid and new interior',hits,added)
check_lengths()

def check_bands():
    from fractions import Fraction as F
    from itertools import product
    def W(v):return max(F(1,66)-12*v/11,min(v/2,F(1,8)-3*v/4))
    bands=[(F(0),F('.160'),F('.0046'),F(1,210)),(F('.040'),F('.140'),F('.019'),F('.020')),(F('.090'),F('.106'),F('.044'),F('.045'))]
    for a,b,y,mn in bands:
        assert min(W(v) for v in [a,b,F(1,105),F(1,10)] if a<=v<=b)==mn>y
    assert 7*F('.456')>F('3.01')
    assert (F('3.01')-4*F('.4954'))/3<F('.344')<3*F('.16')
    # Disjoint bands indexed from the narrowest target strip to the widest.
    marks=0
    for counts in product(range(9),repeat=3):
        for d in [F(0),F('.0046'),F('.009'),F('.019'),F('.023'),F('.044'),F('.050')]:
            total=sum(F(1,counts[i]) for i in range(3) for j in range(counts[i]) if not any(counts[i+1:]) and d<=bands[i][2])
            assert total==int(any(n and d<=bands[i][2] for i,n in enumerate(counts)))
            marks+=1
    def divisors(n):
        t=n;ds=[(1,1)]
        for j in range(2,n+1):
            if j*j>t:break
            if t%j==0:
                t//=j
                if t%j==0:return []
                ds.extend([(m*j,-s) for m,s in ds])
        if t>1:ds.extend([(m*t,-s) for m,s in ds])
        return ds
    table=[divisors(n) for n in range(5003)]
    matches=0
    for n in range(101,5001,2):
        src=table[n]
        if not src:continue
        for h in [-2,2]:
            tr=table[n+h]
            if not tr:continue
            for p,s in src:
                if not(3<=p<=47 and len(table[p])==2):continue
                def w(k,j):return ((k+3)*(j+7))%113
                lhs=sum(u*v*w(k,j) for k,u in src for j,v in tr)
                rhs=sum(u*v*(w(k,(n+h)//e)-w(k*p,(n+h)//e)) for k,u in table[n//p] for e,v in tr)
                assert lhs*dict(tr)[n+h]==rhs
                matches+=1
    print('band multiplicities and complementary divisor identities',marks,matches)
check_bands()

def check_transport():
    from fractions import Fraction as Q
    from itertools import combinations
    from math import gcd, lcm,prod
    primes=[3,5,7,11,13,17]
    tests=0
    for b in range(1<<len(primes)):
        ps=[p for i,p in enumerate(primes) if b>>i&1]
        for D in [1,7,21,57,211]:
            divs={prod(t):t for j in range(len(ps)+1) for t in combinations(ps,j) if prod(t)<=D}
            h={d:Q(2**len(t),d) for d,t in divs.items()}
            k={d:prod(Q(2,p-2) for p in t) for d,t in divs.items()}
            G=sum(k.values())
            la={d:(-1)**len(t)*sum(k[v] for v in divs if v%d==0)/G/h[d] for d,t in divs.items()}
            assert la[1]==1 and all(abs(la[d])<=3**len(t) for d,t in divs.items())
            assert sum(la[d]*la[e]*h[d]*h[e]/h[gcd(d,e)] for d in divs for e in divs)==1/G
            tests+=1
    print("Selberg forms",tests)
    periods=0
    for p,q,r in [(3,5,7),(5,7,11),(11,3,1)]:
        for d,e in [(1,1),(13,1),(13,13),(13,17)]:
            m=p*q*r*lcm(d,e)
            for R in [2,4,8]:
                res=[n for n in range(m) if n%p==0 and (n+2)%q==0 and n*(n+2)%(r*lcm(d,e))==0]
                for b in range(1,R,2):
                    assert sum((x+j*m)%R==b for x in res for j in range(R))==len(res)==2**sum(r*lcm(d,e)%t==0 for t in primes)
                    periods+=1
    print("complete marked residue calculations",periods)
    for k in range(501):
        for j in range(k,501):
            if 3*k+4*j>=3010:continue
            assert 3*(k+2*j)<4000+12
    # Finite rational profiles at small cutoffs. A common majorant independent of the parameter
    # is used to test (242)-(243), not the asymptotic assertions.
    def prime(n):
        return n>=2 and all(n%i for i in range(2,1+int(n**.5)))
    def mu(d):
        s=1
        for i in range(2,d+1):
            if d%i==0:
                s*=-1;d//=i
                if d%i==0:return 0
        return s
    def run(X):
        I=range(X+1,2*X-1,2)
        ids=range(X+1,2*X+1,2)
        ds=list(range(1,26,2))
        P={n:int(prime(n)) for n in ids}
        f={d:mu(d)*Q(max(0,min(16,25-d)),16) for d in ds}
        r={d:-Q((d-1)*(25-d),100)*mu(d) for d in ds}
        def form(w):
            return {n:sum(w[d] for d in ds if n%d==0) for n in ids}
        G,J=form(f),form(r)
        def pair(u,v):return sum(u[n]*v[n+2] for n in I)
        def crt(w):
            return sum(w[d]*f[e]*sum(n%d==0 and (n+2)%e==0 for n in I) for d in ds for e in ds)
        def mixed(w):return sum(w[d]*sum(P[n+2] for n in I if n%d==0) for d in ds)
        E=crt(f)-mixed(f)-sum(f[d]*sum(P[n] for n in I if (n+2)%d==0) for d in ds)
        K=crt(r)-mixed(r)
        assert K and K==pair(J,G)-pair(J,P)
        B={n:(abs(G[n]-P[n])+abs(J[n]))*abs(G[n+2]-P[n+2]) for n in I}
        for R in [2,4,8,16]:
            for b in range(1,R,2):
                Bsub=(R//2)*sum(B[n] for n in I if n%R==b)
                s=-(E+sum(B.values())-Bsub)/K
                U=[(G[n]+s*J[n]-P[n])*(G[n+2]-P[n+2])+B[n] for n in I]
                assert sum(U)-Bsub==pair(P,P)
                if abs(s)<=1:assert min(U)>=0
    for X in [128,256,512,1024,2048,4096]:run(X)
    print("exact centering comparisons",90)
check_transport()

def check_progressions():
    from fractions import Fraction as F
    from math import gcd,isqrt,prod
    import numpy as np
    c=F(125000,22489);s=F('.99995');a=F('.38');b=F('.12')
    assert 1/c==F(1,8)-b*b+4*a*a*b
    assert s*a+F(2,10**6)<F('.379984') and s/2+F(4,10**6)<F('.49998')
    assert s*b+F(2,10**6)<b
    assert c+(1/s**2-1)*(c+2*b*(2*a*c)**2)<F('5.5593')
    assert F('.75')*prod(1-F(2,p*p) for p in [3,5,7,11,13,17])<F('.497')
    assert F('1.19')**2>F('5.58')/4 and F('5.8')**2>6*F('5.56')
    assert F('5.56')/(F('5.56')+F('2.4')**2)<F('.492')
    for m in (17,91,173,257):
        v=[(j*j%17)-8 for j in range(m)]
        for Q in (1,3,7,13,19):
            lhs=sum(sum(v[b0::q])**2 for q in range(Q+1,2*Q+1) for b0 in range(q))
            switched=sum(v[n]*sum(v[n+k*(Q+1):n+2*k*Q+1:k]) for n in range(m) for k in range(1,(m-1)//Q+1))
            assert lhs==Q*sum(x*x for x in v)+2*switched
    print("20 switched quadratic sums, constants checked")
    def logs(x):
        w=F(x-1,x+1)
        lo=2*sum(w**(2*j+1)/(2*j+1) for j in range(22))
        return lo,lo+2*w**45/(45*(1-w*w))
    ll,lh=logs(F(2))
    P=2**22
    prime=np.ones(P+1,dtype=bool)
    prime[:2]=False
    for i in range(2,isqrt(P)+1):
        if prime[i]:prime[i*i::i]=False
    scale=10**20
    lo=hi=2*scale
    for prime0 in np.flatnonzero(prime)[1:]:
        p=int(prime0);d=(p-1)**2
        lo=lo*(d-1)//d
        hi=(hi*(d-1)+d-1)//d
    slo=F(lo,scale)*(1-F(1,P-1));shi=F(hi,scale)
    D=10**9
    def floor0(z):return z.numerator//z.denominator
    def tail(x,y):
        x=max(F(0),x);y=max(F(0),y)
        if x>=a or y>=a:return F(0)
        def pos(v):return max(F(0),v)
        return c*((pos(F(1,2)-x-y)**2-pos(b-x)**2-pos(b-y)**2)/2+2*a*(pos(b-x)*(a-y)+pos(b-y)*(a-x)))
    assert tail(F(0),F(0))==1
    for k,Q in [(12,3),(15,18),(18,105),(20,341),(21,618)]:
        X=2**k; N=Q*(3*Q+1)//2
        assert Q==floor0(X/(16*(k*ll)**2))==floor0(X/(16*(k*lh)**2))
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        thlo=isqrt(floor0(Hlo*F(144,25)*D**2));thhi=isqrt(floor0(Hhi*F(144,25)*D**2))+1
        # 2**21 raised to .38 is less than 256.
        M=256
        mu=[1]*(M+1)
        for i in range(2,M+1):
            if prime[i]:
                for j in range(i,M+1,i):mu[j]*=-1
                for j in range(i*i,M+1,i*i):mu[j]=0
        ds={}
        for d in range(1,M+1,2):
            if mu[d]==0:continue
            p=d.bit_length()-1
            l,h=logs(F(d,2**p))
            ds[d]=((p+l/lh)/k,(p+h/ll)/k)
        starts=np.arange(X+(5-X)%6,2*X-1,6,dtype=np.int64)
        length=len(starts)
        u=np.zeros((2,length),dtype=np.int64)
        g=np.zeros_like(u);g2=np.zeros_like(u)
        terms=0
        for d,(dx,Dx) in ds.items():
            if dx>=a:continue
            for e,(ey,Ey) in ds.items():
                if dx+ey>=F(1,2):break
                if gcd(d,e)>1:continue
                lower=tail((Dx-F(1,10**6))/s,(Ey-F(1,10**6))/s)
                upper=tail((dx-F(2,10**6))/s,(ey-F(2,10**6))/s)
                assert 0<=lower<=upper<=1
                if upper==0:continue
                w=mu[d]*mu[e]
                vals=sorted([w*lower*D,w*upper*D])
                coeff=np.array([floor0(vals[0]),-floor0(-vals[1])],dtype=np.int64)[:,None]
                terms+=1
                root=d*((-2*pow(d,-1,e))%e)
                div=gcd(6,d*e)
                if (root-int(starts[0]))%div==0:
                    step=d*e//div
                    start=((root-int(starts[0]))//div*pow(6//div,-1,step))%step
                    u[:,start::step]+=coeff
                if e==1:
                    for off,arr in [(0,g),(2,g2)]:
                        z=int(starts[0])+off
                        div=gcd(6,d)
                        if z%div:continue
                        step=d//div
                        start=(-z//div*pow(6//div,-1,step))%step
                        arr[:,start::step]+=coeff
        assert 6*length*(D+1)*terms<2**63
        # Direct subset sum on the first starts, using an interior point.
        for ii,n0 in enumerate(starts[:48]):
            n=int(n0);d0=0
            for d in ds:
                if n%d: continue
                for e in ds:
                    if (n+2)%e:continue
                    dx,Dx=ds[d];ey,Ey=ds[e]
                    # A single interior choice in the enclosure.
                    z1=tail(((dx+Dx)/2-F(3,2*10**6))/s,((ey+Ey)/2-F(3,2*10**6))/s)
                    d0+=mu[d]*mu[e]*z1
            assert int(u[0,ii])<=d0*D<=int(u[1,ii])
        for d in range(1,M+1):
            factors=[z for z in range(2,d+1) if prime[z] and d%z==0]
            assert mu[d]==(0 if any(d%(z*z)==0 for z in factors) else (-1)**len(factors))
        left=prime[starts];right=prime[starts+2]
        # Sum v by its definition with separate one-site primalities.
        v=u-g[::-1]*right-g2[::-1]*left
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        comp=u*(~left&~right)
        total=clo=chi=rlo=rhi=0
        for q in range(Q+1,2*Q+1):
            # Consecutive classes differ only by a cyclic permutation.
            sums=np.pad(comp,((0,0),(0,-length%q))).reshape(2,-1,q).sum(axis=1)
            total+=q
            clo+=int(np.count_nonzero(sums[0]>=-floor0(-err[1])+thhi))
            chi+=int(np.count_nonzero(sums[1]>=floor0(err[0])+thlo))
            rlo+=int(np.count_nonzero(sums[0]>=thhi))
            rhi+=int(np.count_nonzero(sums[1]>=thlo))
        assert total==N and 2*clo>N
        twins=int((left&right).sum())
        assert err[0]<=F(Q*(int(comp[1].sum())-D*twins),N)
        assert err[1]>=F(Q*(int(comp[0].sum())-D*twins),N)
        expected={12:(15,9,9,70),15:(495,269,269,355),18:(16590,9107,9110,2071),20:(174592,96274,96294,6965),21:(573195,314582,314635,12495)}
        assert (N,clo,chi,twins)==expected[k]
        if k==21:
            assert F(526,100)<F(int(comp[0].sum()),D*twins)<=F(int(comp[1].sum()),D*twins)<F(527,100)
        print(k,Q,N,rlo,rhi,clo,chi,twins,float(err[0]/D),float(err[1]/D))
check_progressions()

def check_long_rows():
    from fractions import Fraction as F
    from math import gcd,isqrt,prod
    import numpy as np
    c=F(125000,22489);s=F('.99995');a=F('.38');b=F('.12')
    assert 1/c==F(1,8)-b*b+4*a*a*b
    assert s*a+F(2,10**6)<F('.379984') and s/2+F(4,10**6)<F('.49998')
    assert s*b+F(2,10**6)<b
    assert c+(1/s**2-1)*(c+2*b*(2*a*c)**2)<F('5.5593')
    assert F('.75')*prod(1-F(2,p*p) for p in [3,5,7,11,13,17])<F('.497')
    assert F('1.19')**2>F('5.58')/4 and F('5.8')**2>6*F('5.56')
    assert F('5.56')/(F('5.56')+F('2.4')**2)<F('.492')
    for m in (17,91,173,257):
        v=[(j*j%17)-8 for j in range(m)]
        for Q in (1,3,7,13,19):
            lhs=sum(sum(v[b0::q])**2 for q in range(Q+1,2*Q+1) for b0 in range(q))
            switched=sum(v[n]*sum(v[n+k*(Q+1):n+2*k*Q+1:k]) for n in range(m) for k in range(1,(m-1)//Q+1))
            assert lhs==Q*sum(x*x for x in v)+2*switched
    print("20 switched quadratic sums, constants checked")
    def logs(x):
        w=F(x-1,x+1)
        lo=2*sum(w**(2*j+1)/(2*j+1) for j in range(22))
        return lo,lo+2*w**45/(45*(1-w*w))
    ll,lh=logs(F(2))
    P=2**25
    prime=np.ones(P+1,dtype=bool)
    prime[:2]=False
    for i in range(2,isqrt(P)+1):
        if prime[i]:prime[i*i::i]=False
    scale=10**20
    lo=hi=2*scale
    for prime0 in np.flatnonzero(prime[:2**22+1])[1:]:
        p=int(prime0);d=(p-1)**2
        lo=lo*(d-1)//d
        hi=(hi*(d-1)+d-1)//d
    slo=F(lo,scale)*(1-F(1,2**22-1));shi=F(hi,scale)
    D=10**7
    def floor0(z):return z.numerator//z.denominator
    def tail(x,y):
        x=max(F(0),x);y=max(F(0),y)
        if x>=a or y>=a:return F(0)
        def pos(v):return max(F(0),v)
        return c*((pos(F(1,2)-x-y)**2-pos(b-x)**2-pos(b-y)**2)/2+2*a*(pos(b-x)*(a-y)+pos(b-y)*(a-x)))
    assert tail(F(0),F(0))==1
    for k in [22,23,24]:
        Q=floor0(2**k/(16*(k*ll)**2))
        X=2**k; N=Q*(3*Q+1)//2
        assert Q==floor0(X/(16*(k*ll)**2))==floor0(X/(16*(k*lh)**2))
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        thlo=isqrt(floor0(Hlo*F(144,25)*D**2));thhi=isqrt(floor0(Hhi*F(144,25)*D**2))+1
        # 2**24 raised to .38 is below 560.
        M=560
        mu=[1]*(M+1)
        for i in range(2,M+1):
            if prime[i]:
                for j in range(i,M+1,i):mu[j]*=-1
                for j in range(i*i,M+1,i*i):mu[j]=0
        ds={}
        for d in range(1,M+1,2):
            if mu[d]==0:continue
            p=d.bit_length()-1
            l,h=logs(F(d,2**p))
            ds[d]=((p+l/lh)/k,(p+h/ll)/k)
        starts=np.arange(X+(5-X)%6,2*X-1,6,dtype=np.int64)
        length=len(starts)
        u=np.zeros((2,length),dtype=np.int64)
        g=np.zeros_like(u);g2=np.zeros_like(u)
        terms=0
        for d,(dx,Dx) in ds.items():
            if dx>=a:continue
            for e,(ey,Ey) in ds.items():
                if dx+ey>=F(1,2):break
                if gcd(d,e)>1:continue
                lower=tail((Dx-F(1,10**6))/s,(Ey-F(1,10**6))/s)
                upper=tail((dx-F(2,10**6))/s,(ey-F(2,10**6))/s)
                assert 0<=lower<=upper<=1
                if upper==0:continue
                w=mu[d]*mu[e]
                vals=sorted([w*lower*D,w*upper*D])
                coeff=np.array([floor0(vals[0]),-floor0(-vals[1])],dtype=np.int64)[:,None]
                terms+=1
                root=d*((-2*pow(d,-1,e))%e)
                div=gcd(6,d*e)
                if (root-int(starts[0]))%div==0:
                    step=d*e//div
                    start=((root-int(starts[0]))//div*pow(6//div,-1,step))%step
                    u[:,start::step]+=coeff
                if e==1:
                    for off,arr in [(0,g),(2,g2)]:
                        z=int(starts[0])+off
                        div=gcd(6,d)
                        if z%div:continue
                        step=d//div
                        start=(-z//div*pow(6//div,-1,step))%step
                        arr[:,start::step]+=coeff
        assert 6*length*(D+1)*terms<2**63
        # Direct subset sum on the first starts, using an interior point.
        for ii,n0 in enumerate(starts[:48]):
            n=int(n0);d0=0
            for d in ds:
                if n%d: continue
                for e in ds:
                    if (n+2)%e:continue
                    dx,Dx=ds[d];ey,Ey=ds[e]
                    # A single interior choice in the enclosure.
                    z1=tail(((dx+Dx)/2-F(3,2*10**6))/s,((ey+Ey)/2-F(3,2*10**6))/s)
                    d0+=mu[d]*mu[e]*z1
            assert int(u[0,ii])<=d0*D<=int(u[1,ii])
        for d in range(1,M+1):
            factors=[z for z in range(2,d+1) if prime[z] and d%z==0]
            assert mu[d]==(0 if any(d%(z*z)==0 for z in factors) else (-1)**len(factors))
        left=prime[starts];right=prime[starts+2]
        # Sum v by its definition with separate one-site primalities.
        v=u-g[::-1]*right-g2[::-1]*left
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        comp=u*(~left&~right)
        total=clo=chi=rlo=rhi=0
        for q in range(Q+1,2*Q+1):
            # Consecutive classes differ only by a cyclic permutation.
            end=length-length%q
            sums=comp[:,:end].reshape(2,-1,q).sum(axis=1)
            sums[:,:length%q]+=comp[:,end:]
            total+=q
            clo+=int(np.count_nonzero(sums[0]>=-floor0(-err[1])+thhi))
            chi+=int(np.count_nonzero(sums[1]>=floor0(err[0])+thlo))
            rlo+=int(np.count_nonzero(sums[0]>=thhi))
            rhi+=int(np.count_nonzero(sums[1]>=thlo))
        assert total==N
        twins=int((left&right).sum())
        assert err[0]<=F(Q*(int(comp[1].sum())-D*twins),N)
        assert err[1]>=F(Q*(int(comp[0].sum())-D*twins),N)
        print(k,Q,N,rlo,rhi,clo,chi,twins,float(err[0]/D),float(err[1]/D),flush=True)
        assert (Q,N,clo,chi,twins)=={22:(1127,1905757,1043414,1043666,22643),23:(2062,6378797,3507065,3508073,41608),24:(3789,21536676,11869606,11873576,76371)}[k]
        Q=floor0(X/(k*ll)**3)
        assert Q==floor0(X/(k*lh)**3)
        N=Q*(3*Q+1)//2
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        counts=[0]*10
        rough=np.ones(2*Q+1,dtype=bool)
        for pp in np.flatnonzero(prime[:X//Q+1]):rough[pp::pp]=False
        lb=-floor0(-err[1]-D*Hhi);ub=floor0(err[0]+D*Hlo)
        el,eh=[int(v[j].sum()) for j in (0,1)]
        for q in range(Q+1,2*Q+1):
            end=length-length%q
            sums=comp[:,:end].reshape(2,-1,q).sum(axis=1)
            sums[:,:length%q]+=comp[:,end:]
            vals=[q,int(np.count_nonzero(sums[0]>=lb)),int(np.count_nonzero(sums[1]>=ub))]
            low=-floor0(-F(eh,q)-D*Hhi);high=floor0(F(el,q)+D*Hlo)
            vals.extend([int(np.count_nonzero(sums[0]>=low)),int(np.count_nonzero(sums[1]>=high))])
            for j0,val in enumerate(vals):
                counts[j0]+=val
                if rough[q]:counts[5+j0]+=val
        assert counts=={
            22:[2096277,945255,945541,1101538,1102206,0,0,0,0,0],
            23:[6428385,2946322,2947216,3448018,3450254,45131,22,22,7520,7538],
            24:[19919926,9226210,9229360,10812303,10820818,1815784,482643,483088,632337,633682]}[k]
        assert counts[0]==N and min(counts[1],counts[3])*Hlo>6*N
        if counts[5]:assert max(counts[7],counts[9])*Hhi<6*counts[5]
        lower={22:4468,23:4275,24:4097}[k]
        assert F(lower,10000)<6/Hhi<=6/Hlo<F(lower+1,10000)
        assert Q=={22:1182,23:2070,24:3644}[k]
        assert (not counts[5])==(X>2*Q*Q)
        assert all(prime[q] for q in range(Q+1,2*Q+1) if rough[q])
        print('growth',k,Q,float(Hlo),float(Hhi),float(6/Hlo),counts,flush=True)
        del v,g,g2,u,comp,left,right,starts
check_long_rows()

def check_frequency_sampling():
    from fractions import Fraction as F
    from math import gcd
    from itertools import product
    assert 6*F('.97')**2>F('5.58')
    assert 2*F('.02')*F(3,2)==F('.06')
    tests=0
    for X in (9,13,24,49):
        v=[(j**3+7*j+2)%11-5 for j in range(X)]
        for q in range(2,X+5):
            # Compare the Fourier coefficient in (308) to direct centering.
            rhs=sum(sum(v[b::q])**2 for b in range(q))-F(sum(v)**2,q)
            def moment(U):
                return sum(v[i]*v[j]*(int((i-j)%q==0)-F(1,q))*(1-F(abs(i-j),U)) for i in range(X) for j in range(X))
            assert 2*moment(2*X)-moment(X)==rhs
            tests+=1
    from math import comb
    n=0
    for x in product(range(9),repeat=4):
        def block(i):return sum((-1)**j*comb(x[i],j) for j in range(2*i+3))
        a=[block(i) for i in range(4)]
        from math import prod
        hi=prod(a)
        lo=hi-sum(comb(x[i],2*i+3)*prod(a[j] for j in range(4) if i!=j) for i in range(4))
        assert lo<=int(not any(x))<=hi
        n+=1
    print("kernel and sieve checks",tests,n)
check_frequency_sampling()

def matched_rows():
    from fractions import Fraction as F
    from math import gcd,isqrt,prod
    import numpy as np
    c=F(125000,22489);s=F('.99995');a=F('.38');b=F('.12')
    assert 1/c==F(1,8)-b*b+4*a*a*b
    assert s*a+F(2,10**6)<F('.379984') and s/2+F(4,10**6)<F('.49998')
    assert s*b+F(2,10**6)<b
    assert c+(1/s**2-1)*(c+2*b*(2*a*c)**2)<F('5.5593')
    assert F('.75')*prod(1-F(2,p*p) for p in [3,5,7,11,13,17])<F('.497')
    assert F('1.19')**2>F('5.58')/4 and F('5.8')**2>6*F('5.56')
    assert F('5.56')/(F('5.56')+F('2.4')**2)<F('.492')
    for m in (17,91,173,257):
        v=[(j*j%17)-8 for j in range(m)]
        for Q in (1,3,7,13,19):
            lhs=sum(sum(v[b0::q])**2 for q in range(Q+1,2*Q+1) for b0 in range(q))
            switched=sum(v[n]*sum(v[n+k*(Q+1):n+2*k*Q+1:k]) for n in range(m) for k in range(1,(m-1)//Q+1))
            assert lhs==Q*sum(x*x for x in v)+2*switched
    print("20 switched quadratic sums, constants checked")
    def logs(x):
        w=F(x-1,x+1)
        lo=2*sum(w**(2*j+1)/(2*j+1) for j in range(22))
        return lo,lo+2*w**45/(45*(1-w*w))
    ll,lh=logs(F(2))
    P=2**25
    prime=np.ones(P+1,dtype=bool)
    prime[:2]=False
    for i in range(2,isqrt(P)+1):
        if prime[i]:prime[i*i::i]=False
    scale=10**20
    lo=hi=2*scale
    for prime0 in np.flatnonzero(prime[:2**22+1])[1:]:
        p=int(prime0);d=(p-1)**2
        lo=lo*(d-1)//d
        hi=(hi*(d-1)+d-1)//d
    slo=F(lo,scale)*(1-F(1,2**22-1));shi=F(hi,scale)
    D=10**7
    def floor0(z):return z.numerator//z.denominator
    def tail(x,y):
        x=max(F(0),x);y=max(F(0),y)
        if x>=a or y>=a:return F(0)
        def pos(v):return max(F(0),v)
        return c*((pos(F(1,2)-x-y)**2-pos(b-x)**2-pos(b-y)**2)/2+2*a*(pos(b-x)*(a-y)+pos(b-y)*(a-x)))
    assert tail(F(0),F(0))==1
    for k in [22,23,24]:
        Q=floor0(2**k/(16*(k*ll)**2))
        X=2**k; N=Q*(3*Q+1)//2
        assert Q==floor0(X/(16*(k*ll)**2))==floor0(X/(16*(k*lh)**2))
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        thlo=isqrt(floor0(Hlo*F(144,25)*D**2));thhi=isqrt(floor0(Hhi*F(144,25)*D**2))+1
        # 2**24 raised to .38 is below 560.
        M=560
        mu=[1]*(M+1)
        for i in range(2,M+1):
            if prime[i]:
                for j in range(i,M+1,i):mu[j]*=-1
                for j in range(i*i,M+1,i*i):mu[j]=0
        ds={}
        for d in range(1,M+1,2):
            if mu[d]==0:continue
            p=d.bit_length()-1
            l,h=logs(F(d,2**p))
            ds[d]=((p+l/lh)/k,(p+h/ll)/k)
        starts=np.arange(X+(5-X)%6,2*X-1,6,dtype=np.int64)
        length=len(starts)
        u=np.zeros((2,length),dtype=np.int64)
        g=np.zeros_like(u);g2=np.zeros_like(u)
        terms=0
        for d,(dx,Dx) in ds.items():
            if dx>=a:continue
            for e,(ey,Ey) in ds.items():
                if dx+ey>=F(1,2):break
                if gcd(d,e)>1:continue
                lower=tail((Dx-F(1,10**6))/s,(Ey-F(1,10**6))/s)
                upper=tail((dx-F(2,10**6))/s,(ey-F(2,10**6))/s)
                assert 0<=lower<=upper<=1
                if upper==0:continue
                w=mu[d]*mu[e]
                vals=sorted([w*lower*D,w*upper*D])
                coeff=np.array([floor0(vals[0]),-floor0(-vals[1])],dtype=np.int64)[:,None]
                terms+=1
                root=d*((-2*pow(d,-1,e))%e)
                div=gcd(6,d*e)
                if (root-int(starts[0]))%div==0:
                    step=d*e//div
                    start=((root-int(starts[0]))//div*pow(6//div,-1,step))%step
                    u[:,start::step]+=coeff
                if e==1:
                    for off,arr in [(0,g),(2,g2)]:
                        z=int(starts[0])+off
                        div=gcd(6,d)
                        if z%div:continue
                        step=d//div
                        start=(-z//div*pow(6//div,-1,step))%step
                        arr[:,start::step]+=coeff
        assert 6*length*(D+1)*terms<2**63
        # Direct subset sum on the first starts, using an interior point.
        for ii,n0 in enumerate(starts[:48]):
            n=int(n0);d0=0
            for d in ds:
                if n%d: continue
                for e in ds:
                    if (n+2)%e:continue
                    dx,Dx=ds[d];ey,Ey=ds[e]
                    # A single interior choice in the enclosure.
                    z1=tail(((dx+Dx)/2-F(3,2*10**6))/s,((ey+Ey)/2-F(3,2*10**6))/s)
                    d0+=mu[d]*mu[e]*z1
            assert int(u[0,ii])<=d0*D<=int(u[1,ii])
        for d in range(1,M+1):
            factors=[z for z in range(2,d+1) if prime[z] and d%z==0]
            assert mu[d]==(0 if any(d%(z*z)==0 for z in factors) else (-1)**len(factors))
        left=prime[starts];right=prime[starts+2]
        # Sum v by its definition with separate one-site primalities.
        v=u-g[::-1]*right-g2[::-1]*left
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        comp=u*(~left&~right)
        Q=floor0(X/(k*ll)**3)
        assert Q==floor0(X/(k*lh)**3)
        N=Q*(3*Q+1)//2
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        counts=[0]*10
        rough=np.ones(2*Q+1,dtype=bool)
        for pp in np.flatnonzero(prime[:X//Q+1]):rough[pp::pp]=False
        lb=-floor0(-err[1]-D*Hhi);ub=floor0(err[0]+D*Hlo)
        el,eh=[int(v[j].sum()) for j in (0,1)]
        def rows(q):
            end=length-length%q
            sums=comp[:,:end].reshape(2,-1,q).sum(axis=1)
            sums[:,:length%q]+=comp[:,end:]
            return sums
        cap=isqrt(floor0(Hlo**3))
        assert cap==isqrt(floor0(Hhi**3))
        low=[None]+[rows(q) for q in range(1,cap+1)]
        zlo=floor0(Hlo*N*D/Q);zhi=-floor0(-Hhi*N*D/Q)
        stats=np.zeros((4,5),dtype=np.int64)
        allq={}
        maxlow=[0]+[int(abs(x).max()) for x in low[1:]]
        for q in range(Q+1,2*Q+1):
            z=rows(q)
            lim=int(abs(z).max())*q+max(abs(eh),abs(el))
            assert lim<2**63
            raw=z*q
            raw[0]-=eh;raw[1]-=el
            a1=int(np.count_nonzero(raw[0]>=zhi));a2=int(np.count_nonzero(raw[1]>=zlo))
            cf={}
            for d in range(2,cap+1):
                if q%d:continue
                for i in range(1,d+1):
                    if d%i==0:cf[i]=cf.get(i,0)+i*mu[d//i]
            assert lim+sum(abs(a)*maxlow[i] for i,a in cf.items())<2**63
            vals=raw.copy()
            for i,u0 in cf.items():
                if u0:
                    wt=u0*(low[i] if u0<0 else low[i][::-1])
                    vals.reshape(2,-1,i)[:]-=wt[:,None,:]
            b1=int(np.count_nonzero(vals[0]>=zhi));b2=int(np.count_nonzero(vals[1]>=zlo))
            level=np.array([q,a1,a2,b1,b2],dtype=np.int64)
            allq[q]=level
            stats[0]+=level
            if rough[q]:stats[1]+=level
        for q in allq:
            if rough[q] and q-2>Q and q+2<=2*Q and (q-2)*Q>X and not rough[q-2] and not rough[q+2]:
                stats[2]+=allq[q]
                for zq in (q-2,q+2):
                    stats[3]+=allq[zq]
        assert stats[0,0]==N
        assert (stats[0,3]*Hlo>=6*N)==(k>22)
        assert (stats[0,4]*Hhi>=6*N)==(k>22)
        if k>22:assert stats[1,3]*Hlo>=6*int(stats[1,0])
        assert F(6)*F('.982')**2>F(28,27)*F('5.578')
        assert cap=={22:49,23:52,24:56}[k]
        expected={
        22:[[2096277,1135787,1136545,921459,924782]]+[[0]*5]*3,
        23:[[6428385,3558491,3560993,2864605,2876528],[45131,20106,20133,20106,20133],[24552,10842,10856,10842,10856],[49104,29127,29145,22107,22178]],
        24:[[19919926,11161625,11171334,8854513,8902207],[1815784,805260,806829,805260,806829],[1283692,569310,570416,569310,570416],[2567384,1516458,1517363,1148737,1154766]]}
        assert stats.tolist()==expected[k]
        print("filter",k,Q,cap,stats.tolist(),flush=True)
        del v,g,g2,u,comp,left,right,starts
matched_rows()

def check_constant_removal(wide):
    from fractions import Fraction as F
    from math import gcd,isqrt,prod
    import numpy as np
    if wide:
        s=F('.99995');a=F('.42');b=F('.08');h0=F('.68');W=F('.57')
        area=W**2/2-(W-a)**2
        c=1/(area+2*h0*a*b);d0=F('3.65')
        M0=c*(a+h0*(a+b))
        E=c*c*(area+4*h0*a*b+2*h0*h0*b*(a+b))
        assert s*a+F(2,10**6)<a and s*W+F(4,10**6)<W and s*b+F(2,10**6)<b
        assert E/s**2-4*d0*b*M0+2*d0*d0*b<F('5.137')
        assert 1-2*(1-b*d0)**2<0 and F(28,27)*F('5.137')<F('5.328')<6*F('.943')**2
        assert a+W<F(1) and 7*W/2<2 and 3*(a+W)<3
    else:
        c=F(125000,22489);s=F('.99995');a=F('.38');b=F('.12');h0=2*a;W=F(1,2)
    def logs(x):
        w=F(x-1,x+1)
        lo=2*sum(w**(2*j+1)/(2*j+1) for j in range(22))
        return lo,lo+2*w**45/(45*(1-w*w))
    ll,lh=logs(F(2))
    P=2**25
    prime=np.ones(P+1,dtype=bool)
    prime[:2]=False
    for i in range(2,isqrt(P)+1):
        if prime[i]:prime[i*i::i]=False
    scale=10**20
    lo=hi=2*scale
    for prime0 in np.flatnonzero(prime[:2**22+1])[1:]:
        p=int(prime0);d=(p-1)**2
        lo=lo*(d-1)//d
        hi=(hi*(d-1)+d-1)//d
    slo=F(lo,scale)*(1-F(1,2**22-1));shi=F(hi,scale)
    D=10**7
    def floor0(z):return z.numerator//z.denominator
    def tail(x,y):
        x=max(F(0),x);y=max(F(0),y)
        if x>=a or y>=a:return F(0)
        def pos(v):return max(F(0),v)
        return c*((pos(W-x-y)**2-pos(W-a-x)**2-pos(W-a-y)**2)/2+h0*(pos(b-x)*(a-y)+pos(b-y)*(a-x)))
    assert tail(F(0),F(0))==1
    for k in [22,23,24]:
        Q=floor0(2**k/(16*(k*ll)**2))
        X=2**k; N=Q*(3*Q+1)//2
        assert Q==floor0(X/(16*(k*ll)**2))==floor0(X/(16*(k*lh)**2))
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        thlo=isqrt(floor0(Hlo*F(144,25)*D**2));thhi=isqrt(floor0(Hhi*F(144,25)*D**2))+1
        # 2**24 raised to .42 is below 1100.
        M=1100
        mu=[1]*(M+1)
        for i in range(2,M+1):
            if prime[i]:
                for j in range(i,M+1,i):mu[j]*=-1
                for j in range(i*i,M+1,i*i):mu[j]=0
        ds={}
        for d in range(1,M+1,2):
            if mu[d]==0:continue
            p=d.bit_length()-1
            l,h=logs(F(d,2**p))
            ds[d]=((p+l/lh)/k,(p+h/ll)/k)
        starts=np.arange(X+(5-X)%6,2*X-1,6,dtype=np.int64)
        length=len(starts)
        u=np.zeros((2,length),dtype=np.int64)
        g=np.zeros_like(u);g2=np.zeros_like(u)
        terms=0
        for d,(dx,Dx) in ds.items():
            if dx>=a:continue
            for e,(ey,Ey) in ds.items():
                if dx+ey>=W:break
                if gcd(d,e)>1:continue
                lower=tail((Dx-F(1,10**6))/s,(Ey-F(1,10**6))/s)
                upper=tail((dx-F(2,10**6))/s,(ey-F(2,10**6))/s)
                assert 0<=lower<=upper<=1
                if upper==0:continue
                w=mu[d]*mu[e]
                vals=sorted([w*lower*D,w*upper*D])
                coeff=np.array([floor0(vals[0]),-floor0(-vals[1])],dtype=np.int64)[:,None]
                terms+=1
                root=d*((-2*pow(d,-1,e))%e)
                div=gcd(6,d*e)
                if (root-int(starts[0]))%div==0:
                    step=d*e//div
                    start=((root-int(starts[0]))//div*pow(6//div,-1,step))%step
                    u[:,start::step]+=coeff
                if e==1:
                    for off,arr in [(0,g),(2,g2)]:
                        z=int(starts[0])+off
                        div=gcd(6,d)
                        if z%div:continue
                        step=d//div
                        start=(-z//div*pow(6//div,-1,step))%step
                        arr[:,start::step]+=coeff
        assert 6*length*(D+1)*terms<2**63
        # Direct subset sum on the first starts, using an interior point.
        for ii,n0 in enumerate(starts[:48]):
            n=int(n0);d0=0
            for d in ds:
                if n%d: continue
                for e in ds:
                    if (n+2)%e:continue
                    dx,Dx=ds[d];ey,Ey=ds[e]
                    # A single interior choice in the enclosure.
                    z1=tail(((dx+Dx)/2-F(3,2*10**6))/s,((ey+Ey)/2-F(3,2*10**6))/s)
                    d0+=mu[d]*mu[e]*z1
            assert int(u[0,ii])<=d0*D<=int(u[1,ii])
        for d in range(1,M+1):
            factors=[z for z in range(2,d+1) if prime[z] and d%z==0]
            assert mu[d]==(0 if any(d%(z*z)==0 for z in factors) else (-1)**len(factors))
        left=prime[starts];right=prime[starts+2]
        # Sum v by its definition with separate one-site primalities.
        v=u-g[::-1]*right-g2[::-1]*left
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        comp=u*(~left&~right)
        Q=floor0(X/(k*ll)**3)
        assert Q==floor0(X/(k*lh)**3)
        N=Q*(3*Q+1)//2
        Hlo=2*X*slo/((k*lh)**2*(3*Q+1));Hhi=2*X*shi/((k*ll)**2*(3*Q+1))
        err=[F(int(v[j].sum())*Q,N) for j in (0,1)]
        counts=[0]*10
        rough=np.ones(2*Q+1,dtype=bool)
        for pp in np.flatnonzero(prime[:X//Q+1]):rough[pp::pp]=False
        lb=-floor0(-err[1]-D*Hhi);ub=floor0(err[0]+D*Hlo)
        el,eh=[int(v[j].sum()) for j in (0,1)]
        def rows(q):
            end=length-length%q
            sums=comp[:,:end].reshape(2,-1,q).sum(axis=1)
            sums[:,:length%q]+=comp[:,end:]
            return sums
        cap=isqrt(floor0(Hlo**3))
        assert cap==isqrt(floor0(Hhi**3))
        low=[None]+[rows(q) for q in range(1,cap+1)]
        zlo=floor0(Hlo*N*D/Q);zhi=-floor0(-Hhi*N*D/Q)
        stats=np.zeros((4,5),dtype=np.int64)
        allq={}
        maxlow=[0]+[int(abs(x).max()) for x in low[1:]]
        sumtw=int((left&right).sum())
        sums=[0]*6
        ssum=[int(comp[j].sum()) for j in [0,1]]
        assert ssum[1]>=0
        masks=np.zeros((2,20001),dtype=np.int64)
        for q in range(Q+1,2*Q+1):
            z=rows(q)
            lim=int(abs(z).max())*q+max(abs(eh),abs(el))
            assert lim<2**63
            raw=z*q
            raw[0]-=eh;raw[1]-=el
            a1=int(np.count_nonzero(raw[0]>=zhi));a2=int(np.count_nonzero(raw[1]>=zlo))
            cf={}
            for d in range(2,cap+1):
                if q%d:continue
                for i in range(1,d+1):
                    if d%i==0:cf[i]=cf.get(i,0)+i*mu[d//i]
            assert lim+sum(abs(a)*maxlow[i] for i,a in cf.items())<2**63
            vals=raw.copy()
            for i,u0 in cf.items():
                if u0:
                    wt=u0*(low[i] if u0<0 else low[i][::-1])
                    vals.reshape(2,-1,i)[:]-=wt[:,None,:]
            b1=int(np.count_nonzero(vals[0]>=zhi));b2=int(np.count_nonzero(vals[1]>=zlo))
            # Calculate the remainder without using v or the observed twin count.
            cf[1]=cf.get(1,0)+1
            assert q*int(abs(z).max())+sum(abs(a)*maxlow[i] for i,a in cf.items())<2**63
            R=q*z
            for i,u0 in cf.items():
                if u0:R.reshape(2,-1,i)[:]-=u0*(low[i] if u0<0 else low[i][::-1])[:,None,:]
            assert q*int(abs(R).max()) < 2**63 and R[0].sum()<=0<=R[1].sum()
            lt=int(np.count_nonzero(R[0]>=zhi));ut=int(np.count_nonzero(R[1]>=zlo))
            sums[0]+=lt;sums[1]+=ut
            if rough[q]:sums[2]+=lt;sums[3]+=ut
            assert np.all(vals[1]-R[0]>=sumtw*D) and np.all(vals[0]-R[1]<=sumtw*D)
            for i,den in [(0,zhi),(1,zlo)]:
                # Use only nonnegative levels here.
                assert int(abs(R[i]).max())*10000<2**63
                masks[i]+=np.bincount(np.clip((10000*R[i])//den,0,20000),minlength=20001)
            level=np.array([q,a1,a2,b1,b2],dtype=np.int64)
            allq[q]=level
            stats[0]+=level
            if rough[q]:stats[1]+=level
        for q in allq:
            if rough[q] and q-2>Q and q+2<=2*Q and (q-2)*Q>X and not rough[q-2] and not rough[q+2]:
                stats[2]+=allq[q]
                for zq in (q-2,q+2):
                    stats[3]+=allq[zq]
        assert stats[0,0]==N
        lims=[]
        cutofflo=-floor0(-6*N/Hhi)
        cutoffhi=-floor0(-6*N/Hlo)
        for i,rnk in [(0,cutoffhi),(1,cutofflo)]:
            j=20000-int(np.searchsorted(np.cumsum(masks[i,::-1]),rnk))
            assert 0<j<20000
            lims.append((j,F(j+i,10000)))
        if wide:
            assert (tuple(stats[0,3:]),tuple(stats[1,3:]),tuple(sums[:2]),tuple(j for j,r in lims))=={
                22:((905668,909527),(0,0),(5106,5122),(392,400)),
                23:((2817406,2831389),(19737,19772),(14880,14955),(529,538)),
                24:((8703177,8755572),(792468,794243),(44140,44540),(650,661))}[k]
        else:
            assert (tuple(sums[:2]),tuple(j for j,r in lims))=={
                22:((11257,11283),(438,446)),
                23:((30212,30336),(592,601)),
                24:((84016,84457),(727,739))}[k]
        assert int(stats[0,4 if k==22 else 3])<cutofflo if k==22 else int(stats[0,3])>=cutoffhi
        if k!=22:assert int(stats[1,3])*Hlo>=6*int(stats[1,0])
        print('no-mean',k,sums,cutofflo,cutoffhi,lims, [float(t[1]) for t in lims],flush=True)
        del v,g,g2,u,comp,left,right,starts,masks,R
check_constant_removal(False)
check_constant_removal(True)

def cross_tests():
    import numpy as np
    from math import isqrt
    from fractions import Fraction as F
    bound=2**63
    def run(X,Q,U,V,span=None):
        M=2*X+1
        p=np.ones(M,dtype=bool);p[:2]=0
        for i in range(2,isqrt(M-1)+1):
            if p[i]:p[i*i::i]=0
        mu=[1]*(V+1)
        for i in range(2,V+1):
            if p[i]:
                for j in range(i,V+1,i):mu[j]*=-1
                for j in range(i*i,V+1,i*i):mu[j]=0
        def G(y):
            z=np.zeros(M,dtype=np.int16)
            for i in range(1,y+1):
                if mu[i]:z[i::i]+=mu[i]
            return z
        I=slice(X+(5-X)%6,X+(span or X)-1,6);J=slice(I.start+2,I.stop+2,6)
        f=G(U);g=G(V)
        a,b,c,d=[w[s].astype('int64') for w in [f,g] for s in [I,J]]
        l,r=p[I].astype('int64'),p[J].astype('int64')
        del p,f,g
        s=(a-l)*(b-r);t=(c-l)*(d-r);s1=(c-a)*(b-r)
        v=a*b-l*b-a*r;w=c*d-l*d-c*r
        A=a*c;B=b*d;D=(c-a)*c
        e0=int((A*B-l*B-A*r).sum());e1=int((D*(B-r)).sum())
        diag=Q*(3*Q-1)//2
        def uv(x,y):
            if len(x)==0:return 0
            assert len(x)*int(abs(x).max())*int(abs(y).max())<bound
            return int(x@y)
        def two(x,y):
            n=len(x);total=-Q*int(x.sum())*int(y.sum())
            for q in range(Q+1,2*Q+1):
                def fold(z):
                    e=n-n%q
                    f=z[:e].reshape(-1,q).sum(axis=0)
                    f[:n%q]+=z[e:]
                    return f
                total+=q*uv(fold(x),fold(y))
            return total
        def off(x,y):return two(x,y)-diag*uv(x,y)
        b0=diag*e0+off(v,w);b1=diag*e1+off(s1,w)
        left=two(s,t);slope=two(s1,t)
        h0=diag*e0+off(s,w)+off(v,t)-off(v,w)
        h1=diag*e1+off(s1,t)
        # Only now use the true paired indicators as an independent check.
        z=l*r;T=int(z.sum());true=two(z,z)
        assert uv(s,t)==T+e0 and uv(s1,t)==e1
        assert left-b0==true+off(v+w,z)
        assert slope-b1==off(s1,z)
        # Compare with the direct twin variance.
        assert left-h0==true and slope==h1
        if h1:assert left-F(h0,h1)*slope==true
        if (Q+1)*(Q+2)>T:assert (true>0)==(T>0)
        if not b1:return T,0,0,0
        scale=-F(b0,b1);answer=left+scale*slope
        assert answer==true+off(v+w,z)+scale*off(s1,z)
        if T==0:assert answer==0
        return T,b1,scale,answer
    for k in [12,15,18,20,21,22]:
        X=2**k
        q={12:7,15:29,18:134,20:393,21:648,22:1182}[k]
        U=max(i for i in range(1,100) if i**10<=X);V=max(i for i in range(1,100) if i**5<=X)
        T,b1,scale,y=run(X,q,U,V)
        assert b1>0 and (y>0)==(k!=12) and T=={12:70,15:355,18:2071,20:6965,21:12495,22:22643}[k]
        print('actual',k,U,V,q,T,b1,float(scale),float(y/(q*(3*q-1)//2)),flush=True)
    from collections import Counter
    cnt=Counter()
    for X in range(400,1300):
        T,b1,scale,y=run(X,4,3,7,64)
        cnt[(T>0,b1!=0,(y>0)-(y<0))]+=1
    print(cnt)
    assert cnt=={(True,True,1):262,(True,False,0):207,(True,True,0):206,(False,False,0):156,(True,True,-1):48,(False,True,0):21}
cross_tests()

def primitive_checks():
    import numpy as np
    from math import isqrt
    from fractions import Fraction as F
    bound=2**63
    def run(X,Q,U,V,span=None):
        M=2*X+1
        p=np.ones(M,dtype=bool);p[:2]=0
        for i in range(2,isqrt(M-1)+1):
            if p[i]:p[i*i::i]=0
        mu=[1]*(V+1)
        for i in range(2,V+1):
            if p[i]:
                for j in range(i,V+1,i):mu[j]*=-1
                for j in range(i*i,V+1,i*i):mu[j]=0
        def G(y):
            z=np.zeros(M,dtype=np.int16)
            for i in range(1,y+1):
                if mu[i]:z[i::i]+=mu[i]
            return z
        I=slice(X+(5-X)%6,X+(span or X)-1,6);J=slice(I.start+2,I.stop+2,6)
        f=G(U);g=G(V)
        a,b,c,d=[w[s].astype('int64') for w in [f,g] for s in [I,J]]
        l,r=p[I].astype('int64'),p[J].astype('int64')
        del p,f,g
        s=(a-l)*(b-r);t=(c-l)*(d-r);s1=(c-a)*(b-r)
        v=a*b-l*b-a*r;w=c*d-l*d-c*r
        A=a*c;B=b*d;D=(c-a)*c
        e0=int((A*B-l*B-A*r).sum());e1=int((D*(B-r)).sum())
        Dmax=2*Q
        mu=[1]*(Dmax+1);phi=list(range(Dmax+1))
        for i in range(2,Dmax+1):
            if phi[i]==i:
                for j in range(i,Dmax+1,i):
                    phi[j]-=phi[j]//i
                    mu[j]*=-1
                for j in range(i*i,Dmax+1,i*i):mu[j]=0
        diag=sum(phi[Q+1:])
        weights=[]
        for j in range(1,Dmax+1):
            v0=sum(mu[Q//j+1:Dmax//j+1])*j
            if v0:weights.append((j,v0))
        assert sum(x for _,x in weights)==diag
        def uv(x,y):
            if len(x)==0:return 0
            assert len(x)*int(abs(x).max())*int(abs(y).max())<bound
            return int(x@y)
        def two(x,y):
            n=len(x);total=0
            for q,W in weights:
                def fold(a):
                    e=n-n%q
                    f=a[:e].reshape(-1,q).sum(axis=0)
                    f[:n%q]+=a[e:]
                    return f
                total+=W*uv(fold(x),fold(y))
            return total
        def off(x,y):return two(x,y)-diag*uv(x,y)
        b0=diag*e0+off(v,w);b1=diag*e1+off(s1,w)
        left=two(s,t);slope=two(s1,t)
        h0=diag*e0+off(s,w)+off(v,t)-off(v,w)
        h1=diag*e1+off(s1,t)
        # Only now use the true paired indicators as an independent check.
        z=l*r;T=int(z.sum());true=two(z,z)
        assert uv(s,t)==T+e0 and uv(s1,t)==e1
        assert left-b0==true+off(v+w,z)
        assert slope-b1==off(s1,z)
        # Compare with the direct twin variance.
        assert left-h0==true and slope==h1
        if h1:assert left-F(h0,h1)*slope==true
        if diag>=len(z):assert (true>0)==(T>0)
        if not b1:return T,0,0,0,diag,true
        scale=-F(b0,b1);answer=left+scale*slope
        assert answer==true+off(v+w,z)+scale*off(s1,z)
        if T==0:assert answer==0
        return T,b1,scale,answer,diag,true
    for k in [12,15,18,20,21,22]:
        X=2**k
        q={12:7,15:29,18:134,20:393,21:648,22:1182}[k]
        U=max(i for i in range(1,100) if i**10<=X);V=max(i for i in range(1,100) if i**5<=X)
        T,b1,scale,y,diag,true=run(X,q,U,V)
        assert (diag,true,(y>0)-(y<0))=={12:(46,3340,1),15:(758,259656,-1),18:(16366,28462270,1),20:(140748,798795494,1),21:(382842,3879813098,1),22:(1274412,23526427674,1)}[k]
        print('actual',k,U,V,q,T,b1,float(scale),diag,true,float(F(true,diag*T)),float(y/diag),flush=True)
    from collections import Counter
    cnt=Counter()
    for X in range(400,1300):
        T,b1,scale,y,diag,true=run(X,6,3,7,64)
        cnt[(T>0,b1!=0,(y>0)-(y<0))]+=1
    print(cnt)
    assert cnt=={(True,True,1):258,(True,True,0):203,(True,False,0):165,(False,False,0):150,(True,True,-1):97,(False,True,0):27}
primitive_checks()
def kernel_sanity():
    from fractions import Fraction as F
    from math import gcd
    def mu(d):
        sign=1
        for p in range(2,d+1):
            if d%p==0:
                d//=p
                if d%p==0:return 0
                sign*=-1
        return sign
    tests=0;tails=0
    for Q in (4,17,33,76):
        for J in (1,2,3,6,8,13):
            for r in range(1,2*Q+1):
                c=sum(mu(l)*((2*Q)//(r*l)-Q//(r*l)) for l in range(J+1,2*Q//r+1))
                assert c==sum(sum(mu(l) for l in range(1,m+1) if m%l==0 and l>J) for m in range(Q//r+1,2*Q//r+1))
                assert abs(c)*r<=10*Q and (not c or r*J<=2*Q)
                tails+=1
        for p in range(Q+1,2*Q+1):
            if any(p%d==0 for d in range(2,p)):continue
            for mask in range(128):
                a=[(mask>>i)&1 for i in range(7)]
                t=sum(a)
                counts=[sum(a[b::p]) for b in range(p)]
                val=p*sum(v*v for v in counts)-t*t
                assert val%p==(-t*t)%p
                assert val==sum(a[i]*a[j]*(p*int((i-j)%p==0)-1) for i in range(7) for j in range(7))
                tests+=1
    print("tail multiplicities and prime congruences",tails,tests)
kernel_sanity()

def test_local_spectrum():
    from itertools import product
    from math import gcd,prod
    from collections import Counter
    checks=0
    for pp in [(5,),(7,),(11,),(5,7),(5,11),(7,11),(5,7,11)]:
        q=prod(pp)
        res=[i for i in range(q) if gcd((6*i+5)*(6*i+7),q)==1]
        assert len(res)==prod(p-2 for p in pp)
        # Independent determination of the Fourier kernel from complete residue counts.
        mu={1:1}
        for p in pp:mu.update({d*p:-z for d,z in list(mu.items())})
        c=[sum(d*mu[q//d] for d in mu if k%d==0) for k in range(q)]
        for a,b in product(res,repeat=2):
            assert c[(a-b)%q]==prod(p*int((a-b)%p==0)-1 for p in pp)
            checks+=1
        one=[1]*len(res)
        vec=[]
        for p in pp:
            pair=sorted(set(a%p for a in res))[:2]
            vec.append([int(a%p==pair[0])-int(a%p==pair[1]) for a in res])
        full=[prod(a) for a in zip(*vec)]
        for x,bound in [(one,2**len(pp)),(full,q)]:
            assert any(x)
            assert [sum(c[(a-b)%q]*x[i] for i,b in enumerate(res)) for a in res]==[bound*v for v in x]
    print('squarefree kernel entries and extremal vectors',checks,14)
test_local_spectrum()
