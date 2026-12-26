"""Arithmetic and numerical checks for Paper 31. Python 3.12 and NumPy."""
def check_gap_selection():
    import numpy as np
    from math import isqrt
    X = 2**21
    Y = 2*X
    spf = np.arange(Y+1,dtype=np.int32)
    for p in range(isqrt(Y),1,-1): spf[p*p::p]=p
    primes = np.flatnonzero(spf==np.arange(Y+1))[2:]
    gap_counts = [0,0,0]
    row_count=[0,0]
    tables={}
    z=isqrt(isqrt(Y))
    for p in primes:
        p=int(p)
        if p*p>=Y:break
        for n in range((X+2)//p+1,Y//p+1):
            if spf[n*p-2]!=n*p-2:continue
            j=int(spf[n]);k=n//j
            if j<=z or n*j<=Y or n**35*Y**4>X**35:continue
            if k!=1 and (k==j or spf[k]!=k):continue
            tables.setdefault(n,[]).append(p)
    for n,A in tables.items():
        for q in (11,13,17):
            if n%q==0:continue
            lookup={p:1 for p in A}
            direct=[0]*q
            for p in A:
                for r in A:
                    if r==p or abs(r-p)>=3*q:continue
                    assert (r-p)%6==0
                    direct[(n*(r-p))%q]+=3*q-abs(r-p)
            assert direct[0]==0
            gap_counts[(11,13,17).index(q)]+=sum(direct)
            for c in range(1,q):
                j=(pow(6*n,-1,q)*c)%q
                if 2*j>q:j-=q
                d=6*j
                assert abs(d)<3*q and (n*d-c)%q==0
                assert direct[c]==sum(3*q-abs(d) for p in A if p+d in lookup)
                row_count[0]+=1
                if direct[c]:row_count[1]+=1
    assert row_count==[687572,32564] and gap_counts==[172536,239268,394908]
    print("single gap checks",row_count,gap_counts)
def check_crt():
    import numpy as np
    from math import prod
    rng=np.random.default_rng(2790)
    H=5;primes=[11,13,17,19];U=prod(primes)
    d=np.arange(-12*H+1,12*H)
    x=np.arange(U)
    tests=0
    for h in range(4):
        f=[]
        for q in primes:
            c=int(rng.integers(1,q));psi=rng.uniform(-1,1,len(d));psi[d==0]=0
            vals=(((np.arange(q)[:,None]*d[None,:]-c)%q==0)*q-1)@psi/H
            assert abs(vals.mean()+sum(psi[d%q==0])/H)<1e-11
            f.append(vals[x%q]-vals.mean())
        coef=rng.standard_normal(len(primes))
        v=np.array(f)*coef[:,None]
        E=np.mean(v**2,axis=1)
        m4=np.mean(np.sum(v,axis=0)**4)
        assert abs(m4-sum(np.mean(v**4,axis=1))-3*(sum(E)**2-sum(E**2)))<1e-9
        tests+=1
    print("complete periods",tests,U)
check_gap_selection()
check_crt()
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
    # Additional linear cost for the small multiplier band.
    nlow=0
    qcost=0
    for j in range(n,15*n//8):
        den=6*V+4*j
        gup=((3*V-14*j)*u+den-1)//den
        glo=(3*V-14*j-14)*u//(den+4)
        nlow+=glo//(j+1)
        term=int(K[0][s-j-1])
        qcost+=gup*(term//(j+1)+term//(s-j))
    assert F(nlow,u)>F(7388,100000)
    assert F(7*qcost,8*u**2)<F(1737,10000)
    print('lower strip',float(F(nlow,u)),float(F(7*qcost,8*u**2)))
    A=(i>=B)*u;C=((i>=n)&(i<B))*u
    x=[(A,A),(C,C)]
    zero=(np.zeros(V,dtype='int64'),np.zeros(V,dtype='int64'))
    mx=[F(0),F(0)];mn=mx.copy();neg=F(0);loss=F(0);extra=F(0)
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
            if k>=5:extra+=F(k*(k-1)-6*k+12,12)*F(h0+h1,u)
            if j<8:arr.append(plus(prefix(p[k],B) if k<j else zero,window(p[k-1],n,B) if k>0 else zero))
        x=arr
    assert extra<F(13615,10**7)
    print('excess correction bound',float(extra))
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


def joint_saved():
    import numpy as np
    from fractions import Fraction as F
    n=40000;V=35*n//4;B=35*n//16;u=10**12
    j=np.arange(n+1,6*n+1,dtype=np.int64)
    lo=hi=np.full(6*n+1,u,dtype=np.int64)
    for _ in range(5):
        l0,h0=lo,hi
        lo=np.r_[np.full(n+1,u),u+np.cumsum(l0[:-n-1]//j)]
        hi=np.r_[np.full(n+1,u),u+np.cumsum((h0[1:-n]+j-2)//(j-1))]
    assert int(hi[4*n])<2807294*(u//10**6)
    joints=[0,0,0]
    for i in range(2*n,33*n//10):
        w=(i-2*n)*u//i if i<B+n else (2*B-i-1)*u//(i+1)
        loglo=2*sum(w**k//(k*u**(k-1)) for k in (1,3,5,7,9,11))
        H=(2*V*u+5*n-i-2)//(5*n-i-1)
        J=V*(int(lo[V-i-1-n])-int(hi[((V-i)*n+B-1)//B-n]))//(V-i)
        for m,(num,den) in enumerate(((4,1),(10,3),(7,2))):
            if (m==1 and i>=3*n) or (m==2 and i>=31*n//10):continue
            d=num*J//den-H
            assert d>=0
            joints[m]+=d*loglo//((i+1)*u)
    for m,(num,den) in enumerate(((4,1),(10,3),(7,2))):
        if m==2:
            assert F(joints[m],3*u)>F(914,10000)
            print("paired saving at 7/2",float(F(joints[m],3*u)))
            continue
        gain=F(joints[m],6*u)-F(num,den)*F(13615,10**7)
        assert gain>F([851949,293294][m],10**7)
        print('joint gain',float(gain))
joint_saved()

def check_weighted_sieve():
    from fractions import Fraction as R

    # Upper bound for log(x), x >= 1, via the odd power series.
    def up(x):
        assert x >= 1
        if x > 2:
            return up(x/2) + up(R(2))
        w = (x-1)/(x+1)
        return 2*(sum(w**k/k for k in range(1,26,2))
                  + w**27/(27*(1-w*w)))

    integral = sum(up(1+R(i,2000))/(4000+i) for i in range(1,2001))
    assert integral < R(1474,10000)
    assert R(891,1000)*(1+integral) < R(1023,1000)
    assert R(3564,7000)*R(307,360000) < R(435,10**6)
    a,b,theta,k = map(R,('.006','.097','.0998','4.54'))
    points = (a,theta-8*a,theta-6*a,b)
    I = []
    for x,y,c in zip(points,points[1:],map(R,('1.023','1.188'))):
        I.append(2*c*c*(up(y/x)-(y-x)/b))
    x,y=points[2:]
    I.append(2*(R('7.128')*a)**2*(
        up(y*(theta-x)/(x*(theta-y)))/theta**2
        + (1/theta-1/b)*(1/(theta-y)-1/(theta-x))))
    assert all(x<c for x,c in zip(I,map(R,('3.524','.240','.744'))))
    assert R('.998')-R('4.508')*(1+R(1,10**12))/k > R('.005')
    assert R(69,70)/b+k<15 and R(69,35)/b+k<25
    h,lo,hi,z,level=map(R,('.1659','.166','.1661','.1669','.33385'))
    assert h<lo<hi<z and hi+level<R('.5') and level>2*z
    assert 5*z>1-lo and 1-hi>5*h and 1+(1-lo)/h<R('6.028')
    assert R('6.028')/R('.97')+k<11 and 2*R('6.028')/R('.97')+k<17
    print('charge bounds',*(float(x) for x in I))

check_weighted_sieve()

def check_centering_and_examples():
    from fractions import Fraction as R
    from math import isqrt,prod

    for ell in (5,7,11,13,17):
        rho=R(1,ell-1)
        for u in range(ell):
            for sign in (-1,1):
                values=[R((n*u+sign)%ell==0)-rho if n*u else R(0)
                        for n in range(ell)]
                assert values[0]==sum(values)==sum(values[1:])==0
    def prime(z):
        return z==2 or (z>2 and z%2 and all(z%i for i in range(3,isqrt(z)+1,2)))

    X,H,p,q=922360163421,96,97,193
    assert H**10000<=X**1659<(H+1)**10000
    assert X**1660<p**10000<=X**1661 and 2*H<q<=4*H
    assert prime(q) and prime(p)
    for n,d,near,minus,plus in (
        (9512420497,12,(13,),(7,139,193,491,619),(57074522983,)),
        (9510909169,84,(5,17),(193,2069731529),(399458185099,))):
        r=p+d
        assert prime(n) and n**10000>X**1669 and n>r and prime(r)
        assert X<n*p-2<n*r-2<2*X and prime(n*p-2) and prime(n*r-2)
        assert d%4==0 and d<=H and n*d%q==2 and prime(d-1)
        assert [j for j in range(-q//2+1,q//2+1) if 3*n*j%q==1]==[d//6]
        assert all(prime(x) for x in near+minus+plus)
        assert prod(near)==d+1 and len(near)<=2 and min(near)**20>H
        assert prod(minus)==n*d//2-1 and prod(plus)==n*d//2+1
        assert min(minus+plus)**500000>X**4977
        assert max(len(minus),len(plus))<=10 and len(minus+plus)<=16
        print('example',n,d,n*p-2,n*r-2,minus,plus)

check_centering_and_examples()

def check_bilinear_constants():
    from fractions import Fraction as R
    def loglo(x):
        w=(x-1)/(x+1)
        return 2*sum(w**k/k for k in range(1,48,2))
    v,B=R(35,4),R(35,16)
    t=loglo(B)
    # The expression grows with t here: t >= .78 and 3(B-1)/(v-1) < .46.
    assert t>R('.78') and v*t**2/(2*(v-1-2*(B-1)/t))>R('.568')
    for i in range(3,9):
        assert R(7,2)*(1-R(i,2))+R(i,2)*R(49,226)+R(i*(i-1),6)<=0
    assert R(9,8)-3*loglo(R(4,3))<R('.261954')
    k=R(7,2)
    upper=k*(R('4.9213569')-R('1.7580244')+k*R('.1349161'))
    upper+=R('.261954')+R('.1737')-k/2*R('.568')*R('.07388')-R('.0914')
    assert upper<R('12.996')
    a,b,u,h=map(R,('.16591','.16592','.166821','.1659'))
    D=R(4,7)-b
    assert h<a<b<u and 5*u>1-a and 2*u<D<4*u
    assert 1+(1-a)/h<R('6.028') and 1-b>5*h
    assert 2/D*loglo(D/u-1)>R('1.76683')
    assert loglo(R(4))>R('1.386294')
    assert k*(R('2.807294')-1-R('1.386294'))/(1-b)<R('1.76662')
    print('quotient rank margin',float(2/D*loglo(D/u-1)-k*(R('2.807294')-1-R('1.386294'))/(1-b)))
    print('bilinear upper',float(upper))

check_bilinear_constants()
