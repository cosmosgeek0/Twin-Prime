"""Finite cross-check. Build the binary theta series directly without Hecke formulas."""
from math import isqrt
import sys

bound = int(sys.argv[1]) if len(sys.argv) > 1 else 2048
N = bound**2
odds = list(range(1, bound, 2))
F = sum(1 << (j*j) for j in odds)

def multiply(f, scale):
    out = 0
    for j in odds:
        shift = scale*j*j
        if shift >= N:
            break
        out ^= f << shift
    return out & ((1 << N) - 1)

def packed(f):
    return f.to_bytes((N+7)//8, 'little')

def bit(table, n):
    return (table[n//8] >> (n % 8)) & 1

f3 = multiply(F, 2)
a = packed(f3)
c = packed(multiply(f3, 4))

def factors(n):
    out = []
    for p in range(2, isqrt(n)+1):
        if n % p:
            continue
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        out.append((p,e))
    if n > 1:
        out.append((n,1))
    return out

def prime(n):
    return factors(n)==[(n,1)]

def squarefree(n):
    return all(e==1 for p,e in factors(n))

checked = genuine = raw = rows = 0
for m in range(4,bound+1,8):
    n = m*m-1
    b1 = b2 = 0
    for d in range(1,m,2):
        if n % (d*d):
            continue
        x = n//(d*d)
        v = sum(bit(a,(4*u*(m-u)-1)//(d*d)) for u in range(1,m//2,2)
                if (m-2*u)%d==0) % 2
        assert bit(c,x)==v, (m,d,'sum')
        rows += 1
        if squarefree(d):
            b1 ^= v
            if n % (d**4)==0:
                b2 ^= bit(c,n//(d**4))
    pair = prime(m-1) and prime(m+1)
    assert b1*b2==pair,(m,b1,b2)
    assert b1==all(len(factors(h))==1 for h in (m-1,m+1)),(m,'powers')
    checked += 1
    raw += bit(c,n)
    genuine += pair

print('centers',checked,'dilated rows',rows,'raw successes',raw,'twins',genuine)

# Check (6) exactly in the multiplicative group of positive rationals.
from fractions import Fraction
from math import gcd
from itertools import product

def legendre(x,p):
    v = pow(x,(p-1)//2,p)
    return -1 if v==p-1 else v

runs = 0
for ell in [3,5,7,13,19]:
    for v in range(3, 4*bound, 2):
        if legendre(v,ell)!=-1:
            continue
        lhs = Fraction(v)
        for d in range(2, isqrt(v)+1):
            if v%d==0:
                lhs *= Fraction(v,d*d)**legendre(d,ell)
        f = factors(v)
        inert = [(q,e) for q,e in f if legendre(q,ell)==-1 and e%2]
        rhs = 1
        if len(inert)==1:
            q,e = inert[0]
            t = (e+1)//2
            for r,j in f:
                if legendre(r,ell)==1:
                    t *= j+1
            rhs = q**t
        assert lhs==rhs and (rhs==v)==prime(v), (v,ell,lhs,rhs)
        runs += 1
print('exact divisor identities',runs)

runs = 0
for d,e,M,b,k in product(range(3,42,2),range(3,42,2),[3,6,15,42],[0,1,4,9],[-7,-1,1,5]):
    if gcd(d,e)!=1 or gcd(M,d*e)!=1:
        continue
    t = next(u for u in range(e*M) if (d*u+2)%e==0 and (d*u-b)%M==0)
    left = Fraction(k*t,e*M)
    right = Fraction(-2*k*pow(M*d,-1,e),e)+Fraction(k*b*pow(e*d,-1,M),M)
    assert (left-right).denominator==1
    runs += 1
print('CRT phases',runs)

# Check the cubic formula as an integer identity with unequal positive
# integer labels in place of the prime logarithms. This also tests subset ties.
runs = 0
for k in range(1,10):
    for lengths in (list(range(1,k+1)),[1]*k,[1 << j for j in range(k)]):
        L = sum(lengths)
        subsums = [0]
        for h in lengths:
            subsums += [x+h for x in subsums]
        for mask in range(1,1 << k):
            inert = [j for j in range(k) if mask >> j & 1]
            if len(inert)%2==0:
                continue
            lhs = sum((-1)**bin(mask & idx).count('1') * (L-2*s)**3
                      for idx,s in enumerate(subsums) if 2*s < L)
            rhs = 0
            if len(inert)==1:
                q = lengths[inert[0]]
                rhs = q**3 + 3*q*(sum(h*h for h in lengths)-q*q)
            elif len(inert)==3:
                a,b,c = [lengths[j] for j in inert]
                rhs = 6*a*b*c
            assert lhs==(1 << (k-1))*rhs
            runs += 1
print('cubic identities', runs)

# Verify both parities in (23), computing the complementary-divisor
# sum directly and with the sign fixed by the number of inert primes.
runs = 0
for k in range(1,10):
    for lengths in (list(range(1,k+1)), [1]*k, [1 << j for j in range(k)]):
        L = sum(lengths)
        subsums = [0]
        for h in lengths:
            subsums += [x+h for x in subsums]
        for mask in range(1 << k):
            inert = [j for j in range(k) if mask >> j & 1]
            j = 1 if len(inert)%2 else 2
            lhs = sum((-1)**bin(mask & idx).count('1') * (L-2*s)**j
                      for idx,s in enumerate(subsums) if 2*s < L)
            rhs = 0
            if len(inert)==0:
                rhs = sum(x*x for x in lengths)
            elif len(inert)==1:
                rhs = lengths[inert[0]]
            elif len(inert)==2:
                rhs = 2*lengths[inert[0]]*lengths[inert[1]]
            assert lhs==(1 << (k-1))*rhs
            runs += 1
print('opposite parity identities',runs)

# Local algebra underlying the power-saving application (29).
runs = 0
for e in range(1,221):
    if gcd(e,6)>1 or not squarefree(e):
        continue
    for d in range(1,203):
        if gcd(d,6)>1:
            continue
        h = 1
        for p,j in factors(d):
            if e%p==0:
                h *= p**j
        q = d//h
        k = e*h//gcd(e,h)
        assert gcd(q,6*k)==1 and q*k==d*e//gcd(d,e)
        def phi(a):
            b = a
            for p,unused in factors(a):
                b = (b//p)*(p-1)
            return b
        lhs = Fraction(legendre(d,3)*phi(e),phi(q*k))
        rhs = Fraction(legendre(d,3),d)
        for p,j in factors(d):
            rhs *= p if e%p==0 else Fraction(p,p-1)
        assert lhs==rhs
        runs+=1
for p in range(5,500):
    if not prime(p):
        continue
    x=legendre(p,3)
    B=1+Fraction(p*x,(p-1)*(p-x))
    g=(Fraction(1,p-1)+B-1)/B
    assert 0<g<1 and B*(1-g)==1-Fraction(1,p-1)
print('progression checks',runs)

# Test the two composite weights and the inclusions behind (30) and (35)
# using formal positive prime lengths rather than floating-point logarithms.
def length(v):
    return sum(q*q*e for q,e in factors(v))

def rho(v):
    return sum(legendre(d,3) for d in range(1,v+1) if v%d==0)

runs = active = 0
for n in range(5,8*bound,6):
    if not squarefree(n) or not squarefree(n+2):
        continue
    L = length(n)
    U = length(n+2)
    a = sum(legendre(d,3)*(L-2*length(d)) for d in range(1,isqrt(n)+1) if n%d==0)
    b = sum(legendre(d,3) for d in range(1,isqrt(n+2)+1) if (n+2)%d==0)
    total = 0
    for q,_ in factors(n):
        x = n//q
        if q%3!=2 or x==1 or any(p%3!=1 for p,_ in factors(x)):
            continue
        for r,_ in factors(n+2):
            y = (n+2)//r
            if r%3!=1 or y==1 or any(p%3!=1 for p,_ in factors(y)):
                continue
            total += q*q*r*r*rho(x)*rho(y)
    assert total == (a-L*int(prime(n)))*(b-int(prime(n+2)))*U
    active += int(total>0)
    runs+=1
print('joint product checks',runs,'nonzero',active)

# Count the squarefree local classes of (37) using test variables 1, 2, 3
# in place of p^{-s},p^{-t}, including the prime progression on both sides.
runs = 0
for p in range(5,110):
    if not prime(p):
        continue
    for y,z in [(1,1),(2,1),(1,3)]:
        chi = legendre(p,3)
        free = 0
        left_prime = 0
        right_prime = 0
        for i in range(p*p):
            j = (i+2)%(p*p)
            left = 0 if i==0 else 1+chi*y*int(i%p==0)
            right = 0 if j==0 else 1+chi*z*int(j%p==0)
            free += left*right
            left_prime += right*int(i%p!=0)
            right_prime += left*int(j%p!=0)
        assert free == p*p-2+(p-1)*chi*(y+z)
        assert left_prime == p*(p-1)-1+chi*z*(p-1)
        assert right_prime == p*(p-1)-1+chi*y*(p-1)
        runs+=1
print('local squarefree product checks',runs)

# Directly compare the two folded short-divisor formulas after filtering
# the cofactors. Test integer prime lengths as in the previous checks.
from functools import lru_cache
from math import prod, lcm

@lru_cache(None)
def support(n):
    return tuple(p for p,_ in factors(n))

@lru_cache(None)
def divs(n):
    d = [1]
    for p in support(n):
        d += [i*p for i in d]
    return tuple(d)

def chi(n):
    return 1 if n%3==1 else -1

def weight_rho(n):
    return prod(1+chi(p) for p in support(n))

def truncated(n,y):
    return sum((-1)**len(support(d)) for d in divs(n) if d<=y)

def filt(n,y,partner):
    if partner:
        return truncated(n,isqrt(y))**2
    return truncated(n,y)

def alpha(n,y,partner):
    if n>y:
        return 0
    if not partner:
        return weight_rho(n)*(-1)**len(support(n))
    opts = [d for d in divs(n) if d<=isqrt(y)]
    return weight_rho(n)*sum((-1)**(len(support(i))+len(support(j)))
                              for i in opts for j in opts if lcm(i,j)==n)

@lru_cache(None)
def formal_A(n):
    return sum(chi(d)*length(n//d) for d in divs(n))

def filtered_fold(n,y,partner):
    result=0
    for c in divs(n):
        v=n//c
        beta=-sum(p*p*alpha(c//p,y,partner) for p in support(c) if p<=y)
        result+=alpha(c,y,partner)*formal_A(v)+beta*weight_rho(v)
    return result

runs=pos=neg=0
for y in (7,13,19,31,49):
    for n in range(5,18*bound,6):
        if n<=y*y or not squarefree(n) or not squarefree(n+2):
            continue
        pair=1
        for v,partner in ((n,False),(n+2,True)):
            wanted=sum(q*q*weight_rho(v//q)*filt(v//q,y,partner)
                        for q in support(v) if q>y)
            got=filtered_fold(v,y,partner)
            assert got==wanted,(n,y,partner,got,wanted)
            pair*=got-int(prime(v))*v*v
            runs+=1
        if pair<0:
            assert len([q for q in support(n) if q%3==1 and q<=y])>=2
            neg+=1
        pos+=int(pair>0)
print('filtered identities',runs,'nonzero composite products',pos,neg)
runs=0
for p in range(5,110):
    if not prime(p): continue
    ip=Fraction(1,p)
    k=ip-ip*ip
    for z in (-2,-1,0,1,2):
        f=1-2*ip*ip+k*chi(p)*(1+z)
        m=1-Fraction(1,p*(p-1))+ip*chi(p)*z
        assert f-(1+chi(p))*k==(1-ip)*m
        if z==1:
            assert m-(1+chi(p))*ip==1-Fraction(1,p-1)
        runs+=1
print('Euler cancellations',runs)

# Check convolution (46) and the sign restrictions with exact prime labels.
def short_label(n,y):
    return sum(p*p for p in support(n) if p>y)

def mask(n,y):
    return truncated(n,y)

def folded_pair(n,y):
    # P*R*S and P*S*S via P*tau on smaller arguments, not via P on primes.
    r=s=rs=ss=0
    def coeffs(d):
        return ((-1)**len(support(d)) if d<=y else 0,
                sum((-1)**(len(support(i))+len(support(j))) for i in divs(d)
                    for j in divs(d) if i<=y and j<=y and lcm(i,j)==d))
    for d in divs(n):
        x,y0=coeffs(d)
        h=n//d
        partial=length(h)-sum(p*p for p in support(h) if p<=y)
        r+=x*partial
        s+=y0*partial
        for e in divs(h):
            m=h//e
            z=coeffs(e)[1]
            term=length(m)*len(divs(m))
            term-=2*sum(p*p*len(divs(m//p)) for p in support(m) if p<=y)
            assert term%2==0
            rs+=x*z*(term//2)
            ss+=y0*z*(term//2)
    return r+s-rs,2*s-ss

tests = symmetrized = neg = 0
primes = [p for p in range(5,46) if prime(p)]
from itertools import combinations
for y in (6,8,12,18,24):
    for k in range(1,7):
        for subset in combinations(primes,k):
            n=prod(subset)
            if n<=y: continue
            a=b=0
            for p in subset:
                if p<=y: continue
                for u in divs(n//p):
                    v=n//(p*u)
                    if min(u,v)<=y: continue
                    x,z=mask(u,y),mask(v,y)
                    assert x*z*(x+z)%2==0
                    sym=x*z*(x+z)//2
                    if sym<0:
                        assert k>=5
                        for arg in [u,v]:
                            pp=[q for q in support(arg) if q<=y]
                            assert len(pp)>=2 and prod(pp)>y
                        if k==5:
                            assert sym==-1 and p*y**4>n
                        neg+=1
                    a+=p*p*sym
                    b+=p*p*x*x*z*z
                    symmetrized+=1
            if (k<=4 or subset[0]==5 and subset[1]==7):
                f,g=folded_pair(n,y)
                prime_weight=n*n if k==1 else 0
                assert (a,b)==(prime_weight-f,prime_weight-g)
                tests+=1
print('two-fold divisor products',tests,'ordered sign checks',symmetrized,'negative',neg)

# Sign comparison of (52)-(53). The endpoints use products of distinct
# primes. Testing a single endpoint is enough for the pointwise identity.
tests = supported = 0
for y in (6,8,12,18,24):
    for k in range(1,7):
        for subset in combinations(primes,k):
            n=prod(subset)
            if n<=y: continue
            b=c=delta=0
            for p in subset:
                if p<=y: continue
                for u in divs(n//p):
                    v=n//(p*u)
                    if min(u,v)<=y: continue
                    x,t=mask(u,y),mask(v,y)
                    hu,eu=x*(x+1)//2,x*(x-1)//2
                    hv,ev=t*(t+1)//2,t*(t-1)//2
                    assert min(hu,eu,hv,ev)>=0
                    b+=p*p*hu*hv
                    c+=p*p*eu*ev
                    delta+=p*p*x*t*t
            assert b-c==delta
            if c:
                assert k>=5 and len([p for p in subset if p<=y])>=4
                supported+=1
            tests+=1
print('nonnegative difference checks',tests,'supported second weight',supported)

# Formula (55) and the divisor interpretation. Use prime labels p^2.
runs=0
for y in (6,8,12,18,24):
    for k in range(1,7):
        for subset in combinations(primes,k):
            n = prod(subset)
            if n<=y: continue
            def h(v):
                x=mask(v,y)
                return x*(x+1)//2
            def e(v):
                x=mask(v,y)
                return x*(x-1)//2
            m = prod(p for p in subset if p<=y)
            big = [p for p in subset if p>y]
            if not big: continue
            h0 = sum(h(t)*h(m//t) for t in divs(m))
            e0 = sum(e(t)*e(m//t) for t in divs(m))
            ell = sum(p*p for p in big)
            b0=ell*((1 << (len(big)-1))*h0-2*h(m))+n*n*(k==1)
            c0=ell*(1 << (len(big)-1))*e0
            def direct(fun):
                return sum(p*p*fun(u)*fun(n//p//u)
                           for p in big for u in divs(n//p)
                           if u>y and n//p//u>y)
            assert direct(h)==b0 and direct(e)==c0
            if m==1:
                assert c0==0 and b0==ell*max(0,2**(k-1)-2)
            runs+=1
print('small-prime decompositions',runs)

V=D=Q=twin=Fraction(1)
for s in range(5,250):
    if not prime(s):continue
    V*=1-Fraction(1,s)
    D*=1-Fraction(2,s)
    Q*=1-Fraction(1,s-1)
    twin*=1-Fraction(1,(s-1)**2)
    assert D==Q*V and D==V**2*twin
    for t,u in ((1,3),(4,-3),(-7,-4)):
        assert D/6*t*u+Q/2*(t+u)==D/6*(t+3/V)*(u+3/V)-3*twin/2
print('local normalization and both signs verified through 249')

# The unrestricted test (59) uses strict divisor pairs, including even v.
# Check the finite decomposition and the leading-density gcd calculation.
def strict_pairs(v):
    return sum(1 for d in range(1,isqrt(v-1)+1) if v%d==0)

def prime_square(v):
    t=isqrt(v)
    return t*t==v and prime(t)

for v in range(4,4*bound+3):
    t=strict_pairs(v)
    assert max(0,t-2)==t-2+int(prime(v))+int(prime_square(v))
    if t>2: assert sum(a for _,a in factors(v))>=3
for d in range(1,100):
    for e in range(1,100):
        count=sum((v+2)%e==0 for v in range(0,lcm(d,e),d))
        assert count==int(2%gcd(d,e)==0)
print('integer pairs checked through',4*bound+2,'joint residue counts',99**2)

# Purely finite portions of (61)-(70) at exact prime cutoffs.
single=joint=0
for y,d in [(2,11),(5,13),(7,19),(11,23),(17,37)]:
    for n in range(d*d+2,min(d**3-2,4*bound),2):
        assert n%2==1
        vals=[]
        for v in (n,n+2):
            ps=support(v)
            marks=[p for p in ps if y<p<=d]
            F=int(min(ps)>y)*(len(marks)-1)
            A=int(min(ps)>d)
            G=int(min(ps)>y)*max(len(marks)-1,0)
            assert G==F+A
            if y==2:
                assert G==sum(1 for q in marks if min(ps)<q)
            if not squarefree(v):continue
            cnt=Fraction(0)
            for q in marks:
                for r in marks:
                    if q==r:continue
                    h=v//(q*r)
                    if min(support(h))>y:
                        cnt+=Fraction(1,2+sum(y<p<=d for p in support(h)))
            assert G==cnt
            vals.append((G,F,A))
            single+=1
        if len(vals)==2:
            (g,f,a),(gp,fp,ap)=vals
            assert g*gp==f*fp+f*ap+a*fp+a*ap
            joint+=1
assert 1-Fraction(12,499)>Fraction(9759,10000)
assert 1-Fraction(12,499)-Fraction(5,1000)>Fraction(97,100)
print('ordered representation checks',single,'joint decompositions',joint,'strict margin OK')

# Moving cutoffs in the positive six-variable comparison.
def loginterval(x):
    n=20
    t=(x-1)/(x+1)
    assert 0<=t<=Fraction(1,2)
    low=2*sum(t**(2*j+1)/(2*j+1) for j in range(n))
    return low,low+2*t**(2*n+1)/((2*n+1)*(1-t*t))

def sieve_margin():
    # B(u)=u omega(u) is increasing, B'(u)=B(u-1)/(u-1).
    grid=100000
    unit=10**15
    lo=[unit]*(2*grid+1)
    hi=lo.copy()
    for i in range(2*grid,7*grid):
        lo.append(lo[-1]+lo[i-grid]//(i-grid+1))
        hi.append(hi[-1]+(hi[i+1-grid]+i-grid-1)//(i-grid))
    mlo,mhi=Fraction(lo[-1],unit),Fraction(hi[-1],unit)
    # t rho(t) = integral from t-1 to t of rho, left rectangles.
    r=[unit]*(grid+1)
    total=grid*unit
    for i in range(grid+1,6*grid+1):
        r.append((total+i-1)//i)
        total+=r[-1]-r[i-grid]
    e=Fraction(r[-1],unit)
    log2=loginterval(Fraction(2))
    log9by8=loginterval(Fraction(9,8))
    Ilo,Ihi=(2*(7*a+b) for a,b in zip(log2,log9by8))
    hlo,hhi=loginterval(Fraction(13,12))
    xhi=mhi*(Ihi-2)
    xlo=mlo*(Ilo-2)
    free_cost=(2*mhi*e+e*e)*(Ihi+2)**2+8*Ihi*e*e
    mixed_cost=2*(1+hhi)*e*(Ihi+2)
    ceiling=xhi*xhi+2*xhi*(1+hhi)+8*hhi+free_cost+mixed_cost
    natural=(xlo+1+hlo-e*(Ihi+2))**2
    gap=1-6*hhi+hlo*hlo-free_cost-mixed_cost
    floor=xlo*xlo-(2*mhi*e+3*e*e)*(Ihi+2)**2+2*(1+hlo)*(xlo-e*(Ihi+2))
    assert floor>Fraction(1041092,1000)
    assert ceiling<Fraction(10417921,10000) and natural>Fraction(10422661,10000)
    assert gap>Fraction(503,1000)
    print('joint lower endpoint',float(floor))
    print('sieve bounds',float(mlo),float(mhi),float(e),'upper threshold',float(ceiling),
          'reference lower',float(natural),'guaranteed relative-to-model gap',float(gap))
sieve_margin()

# Verify the moving-cutoff identity by enumerating the actual factors.
def moving_test():
    checked=joint=0
    for x in (500,1000,2500,9000,15000):
        values={}
        for n in range(x+1,2*x+3):
            ps=support(n)
            if not squarefree(n):continue
            z0=int(ps[0]**14>x)
            top=int(ps[0]**25>x**12)
            chosen=[p for p in ps if p**14>x and p**25<=x**12]
            b1=sum((ps[0]**7*q)**2>x for q in chosen)
            result=0
            for q in chosen:
                for r in ps:
                    if r>=q or (r**7*q)**2<=x: continue
                    h=n//(q*r)
                    if h==1 or support(h)[0]>r:result+=1
            assert b1-z0+top==result
            values[n]=(result,b1-z0,top)
            checked+=1
        for n in range(x+1,2*x+1):
            if n not in values or n+2 not in values:continue
            g,f,a=values[n]
            gp,fp,ap=values[n+2]
            assert g*gp==f*fp+f*ap+a*fp+a*ap
            joint+=1
    print('moving-cutoff inputs and expansions',checked,joint)
moving_test()

# The linear sieve at ratio 4 and the ordinary rough count at 7.
def four_factors():
    from fractions import Fraction as F
    n,unit=200000,10**16
    lo=[unit]*(2*n+1);hi=lo.copy()
    for i in range(2*n,7*n):
        lo.append(lo[-1]+lo[i-n]//(i-n+1))
        hi.append(hi[-1]+(hi[i+1-n]+i-n-1)//(i-n))
    mlo,mhi=F(lo[7*n],unit)-1,F(hi[7*n],unit)-1
    lower=F(7,2)*loginterval(F(3))[0]
    upper=F(7,2)*F(hi[4*n],unit)-lower
    ceiling=mhi*upper-lower
    floor=mlo*lower-upper
    assert upper<F(40153,10000) and lower>F(384514,100000)
    assert ceiling<F(79206,10000) and floor>F(72517,10000)
    assert mlo*mlo>F(85861,10000) and ceiling/(mlo*mlo)<F(9225,10000)
    print('rough composite bounds',float(mlo),float(mhi),'sieve',float(lower),float(upper))
    print('four-factor floor and ceiling',float(floor),float(ceiling),
          'independent reference lower',float(mlo*mlo),'ratio',float(ceiling/(mlo*mlo)))
four_factors()

def marked_rough_pairs():
    # We use additive integer labels to test the exact split of a
    # squarefree product. No numerical prime-count asymptotic is assumed.
    count=0
    for X in (301,1603,6397,15523):
        rough=lambda n: min(support(n))**7>X
        for n in range(X+1,2*X+1):
            a=n+2
            e=lambda v: int(rough(v) and not prime(v))
            P=lambda v: int(prime(v))
            assert e(n)*e(a)==e(n)*rough(a)-P(a)*rough(n)+P(a)*P(n)
            if not (squarefree(n) and squarefree(a)): continue
            def mark(v):
                return sum(p*p for p in support(v) if p**7>X and v//p>1 and rough(v//p))
            assert mark(n)*mark(a)==e(n)*e(a)*length(n)*length(a)
            count+=1
    print('four-factor weighted identities',count)
marked_rough_pairs()

# Lower mass left after omitting the simultaneous large least primes.
def trim_mass():
    from fractions import Fraction as F
    unit=10**12
    def upper_log(a):
        assert 1<=a<=2
        z=(a-1)/(a+1)
        return 2*sum(z**(2*j+1)/(2*j+1) for j in range(9))+2*z**19/(19*(1-z*z))
    for top,cut in [(495,750),(490,800)]:
        n=10000
        b=F(top,1000);s=F(cut,1000)
        dt=(2*b-s)/n
        cells=[]
        for j in range(n):
            x=s-b+j*dt
            m=F(1)
            if 3*x<1:
                m+=upper_log((1-2*x)/x)
            wt=m/(x*(1-x))
            cells.append((unit*wt.numerator+wt.denominator-1)//wt.denominator)
        # Upper rectangles meeting x+y>s have i+j >= n-1.
        cum=tot=0
        for a,c in zip(cells,reversed(cells)):
            cum+=c
            tot+=a*cum
        omitted=tot*dt**2/unit**2
        L=F(29302093,10**7)-upper_log((1-b)/b)
        lower=L*L-omitted
        assert s-b>F(1,4) and 2*b>s and b<F(1,2)
        if top==495:
            assert lower>F(79386,10000)
        else:
            assert lower>F(80784,10000)
        e=F(2,100000)/F(393,100)
        assert lower*(1-4*e-e*e)>F(79206,10000)+(F(17,1000) if top==495 else F(157,1000))
        print('beta, sum, tail, minimum, deficit',top,cut,float(omitted),float(lower),float(lower-F(79206,10000)))
trim_mass()

def sharpened_progressions():
    from fractions import Fraction as F
    n=200000
    unit=10**16
    lo=[unit]*(2*n+1);hi=lo.copy()
    for i in range(2*n,7*n):
        lo.append(lo[-1]+lo[i-n]//(i-n+1))
        hi.append(hi[-1]+(hi[i-n+1]+i-n-1)//(i-n))
    r0,r1=F(lo[-1],unit),F(hi[-1],unit)
    low=F(7,2)*loginterval(F(3))[0]
    high=F(7,2)*F(hi[4*n],unit)-low
    floor=r0*r0-(high-r0)**2-2*high
    ceiling=r1*r1+(high-r0)*(r1-low)-2*low
    assert floor>F(74087,10000) and ceiling<F(77637,10000)
    assert (F(80782,10000)-ceiling)**2/F(80782,10000)>F(122,10000)
    assert (F(79384,10000)-ceiling)**2/F(79384,10000)>F(38,10000)
    assert 1-F(77637,10000)/(F(98,100)*F(80782,10000))>F(19,1000)
    assert (F(80782,10000)-F(79206,10000))**2/F(80782,10000)>F(307,100000)
    assert F(99,100)*F(991,1000)*F(80782,10000)>F(79206,10000)
    print('sharpened rough bounds',float(floor),float(ceiling))
    # The excluded region is twice the portion where x<=y and 2x+y>c.
    # Here b=.4999, c=.9999, (c-b)/2=.25 exactly.
    b,c=F(4999,10000),F(9999,10000)
    m=20000
    h=(b-F(1,4))/m
    heights=[]
    for j in range(m):
        t=F(1,4)+h*j
        top=F(1)
        if 3*t<1:top+=loginterval((1-2*t)/t)[1]
        a=top/(t*(1-t))
        heights.append((unit*a.numerator+a.denominator-1)//a.denominator)
    prefix=[0]
    for w in heights:prefix.append(prefix[-1]+w)
    total=0
    for j,w in enumerate(heights):
        # i>=j. The two upper ends give the strict condition 2x+y>c.
        start=max(j,(c-F(3,4))//h-2*j-2)
        total+=w*(prefix[-1]-prefix[min(m,start)])
    lost=2*total*h*h/unit**2
    ref=(r0-1-loginterval((1-b)/b)[1])**2-lost
    rho=F(2,100000)/F(393,100)
    assert lost<F(812655,10**6) and ref>F(77711,10000)
    assert ref*(1-4*rho-rho*rho)-F(77637,10000)>F(7,1000)
    assert ref*((1-rho)/(1+rho))**2>F(77708,10000)
    print('excluded reference upper',float(lost),'lower mass',float(ref),
          'margin',float(ref*(1-4*rho-rho*rho)-ceiling))
sharpened_progressions()

# Local identities used to remove small rational frequencies in (94).
def test_ramanujan_model():
    from fractions import Fraction as F
    from math import gcd,lcm
    from functools import lru_cache
    def mu(d):
        a=factors(d)
        return 0 if any(e>1 for _,e in a) else (-1)**len(a)
    def phi(d):
        return sum(gcd(x,d)==1 for x in range(d))
    @lru_cache(None)
    def c(d,n):
        return sum(j*mu(d//j) for j in range(1,d+1) if d%j==0 and n%j==0)
    counts=0
    for q,r in [(29,31),(41,37),(43,53),(59,31),(73,79)]:
        h0=(-2*pow(q,-1,r))%r
        k0=(q*h0+2)//r
        for d in range(1,26):
            for e in range(1,26):
                period=lcm(d,e)
                lhs=sum(c(d,(h0+r*j)%d)*c(e,(k0+q*j)%e) for j in range(period))
                assert lhs==(period*c(d,2) if d==e else 0)
                counts+=1
    for D in range(1,26):
        for d in range(1,D+1):
            for a in range(d):
                lhs=sum(F(mu(e)*c(e,a),phi(e)) for e in range(1,D+1) if d%e==0)
                assert lhs==F(d*int(gcd(a,d)==1),phi(d))
                counts+=1
    assert c(2,2)==1
    for p in range(3,100,2):
        if prime(p): assert c(p,2)==-1
    print('Ramanujan row and class checks',counts)
test_ramanujan_model()
# Structural checks for (99)--(109). No asymptotic inequality is inferred here.
def transfer_checks():
    from fractions import Fraction as F
    from collections import Counter
    from itertools import product
    from math import factorial
    ps = [11, 13, 17, 19]
    rs = [p for p in range(41, 81) if prime(p)]
    tuples = 0
    for k in range(1, 5):
        rational = Counter()
        modular = {r: Counter() for r in rs}
        for tpl in product(ps, repeat=k):
            rat = sum(F(1, q) for q in tpl)
            rational[rat] += 1
            for r in rs:
                key = sum(pow(q, -1, r) for q in tpl) % r
                assert key == rat.numerator * pow(rat.denominator,-1,r) % r
                modular[r][key] += 1
            tuples += 1
        assert max(rational.values()) <= factorial(k)
        diagonal = sum(x*x for x in rational.values())
        observed = sum(sum(x*x for x in row.values()) for row in modular.values())
        # Count distinct prime witnesses to off-diagonal equalities directly.
        predicted = len(rs)*diagonal
        for x, a in rational.items():
            for y, b in rational.items():
                if x != y:
                    predicted += a*b*sum((x-y).numerator%r == 0 for r in rs)
        assert observed == predicted
    H = 20*40*40
    grids = 0
    for seed in range(20):
        bins = {}
        rows = {}
        for r in rs:
            phase = (F(seed % 3, 11) if seed % 2 else F(r % 3, 5)) + F(r*seed % 11, 20*H)
            if seed >= 10:
                phase += F(r*r*seed % 131,131)
            row = {(H*((phase+F(j,r)) % 1))//1 for j in range(r)}
            assert len(row) == r
            rows[r] = row
            for i in row:
                bins.setdefault(i,set()).add(r)
        for r in rs:
            for s in rs:
                if s != r: assert len(rows[r]&rows[s]) <= 1
        remaining = Counter()
        W = []
        for row in rows.values():
            deleted = max(row,key=lambda i:len(bins[i]))
            remaining.update(row-{deleted})
            degree = [len(bins[i]) for i in row]
            W.append(sum(degree)-max(degree))
            assert W[-1]**2 <= sum(degree)**2-sum(d*d for d in degree)
        assert sum(w*w for w in W) <= sum(map(len,rows.values()))**2
        assert sum(d*d for d in remaining.values()) <= sum(W)
        grids += 1
    assert 100000-16667-2*33200 == 16933
    assert 100000-16667-33200 == 50133
    print("Reciprocal tuples and translated grid systems checked",tuples,grids)
transfer_checks()

# Fourier multiplier in (115). Integrate the three uniform windows explicitly.
def translated_band_checks():
    from math import log1p,pi,sin
    from cmath import exp
    def multiplier(v,t):
        x=pi*t/6
        z=sin(x)/x if x else 1.0
        return exp(1j*(v*t+3*x))*z**3
    count=0
    for h in range(-598,603,6):
        for V in (1,3,57):
            assert abs(multiplier(V,h-2)-int(h==2)) < 1e-32
            Y=10**9
            for n in (Y+1,Y+7003,Y+99991):
                # Y and n are chosen so n is in class 5 mod 6.
                assert n%6==5 and (n+h)%6==1
                u=Y*log1p(h/n)-2
                result=multiplier(V,u)
                if h==2:
                    assert abs(result-1)<3*(V+2)*.000101
                else:
                    assert abs(result)*(1+abs(h))**3 < .08
                count+=1
    # Check the sign convention by comparing the expanded band integral with
    # direct quadrature for two short polynomials on the permitted classes.
    Y=10**6
    av=[(Y+1+6*j,(j%3)-1) for j in range(12)]
    bv=[(n+2, -a+(n%7==1)) for n,a in av]
    V=2.5
    exact=sum(a*b*multiplier(V,Y*log1p((m-n)/n)-2)
        for n,a in av for m,b in bv)
    paired=sum(a*b for (n,a),(m,b) in zip(av,bv))
    assert paired<0 and abs(exact-paired)<.005
    # Density of the sum of three independent U[0,1] variates.
    steps=1000
    total=0j
    for j in range(3*steps):
        u=(j+.5)/steps
        t=V+pi*u/3
        d=(u*u-3*max(0,u-1)**2+3*max(0,u-2)**2)/2
        A=sum(a*exp(1j*Y*t*log1p((n-Y)/Y)) for n,a in av)
        B=sum(b*exp(1j*Y*t*log1p((m-Y)/Y)) for m,b in bv)
        total+=d/steps*exp(-2j*t)*A.conjugate()*B
    assert abs(total-exact)<1e-8
    print("Translated band multipliers", count, "quadrature error", abs(total-exact))
translated_band_checks()
# Small finite-field character orthogonality, sign of the ratio and cutoff.
def test_character_ratios():
    import cmath
    from math import pi, log
    cases=0
    for p in (41, 43, 47, 53):
        D=p-1
        root=next(g for g in range(2,p) if len({pow(g,i,p) for i in range(D)})==D)
        disc={pow(root,i,p):i for i in range(D)}
        roots=[cmath.exp(2j*pi*i/D) for i in range(D)]
        def chrval(k,n):
            return roots[(k*disc[n%p])%D] if n%p else 0j
        J=[[sum(chrval(i,x)*chrval(j,x+2).conjugate() for x in range(p))
            for j in range(D)] for i in range(D)]
        for i in range(D):
            for j in range(D):
                expected=(p-2)**2 if i==j==0 else (1 if not i or not j or i==j else p)
                assert abs(abs(J[i][j])**2-expected)<1e-9
                cases+=1
        for n,m in ((11,13),(7,19),(22,22),(5,6),(2,3),(13,11)):
            a,b=([chrval(i,u) for i in range(D)] for u in (n,m))
            for k in range(D):
                val=sum(J[i][(i+k)%D]*a[i].conjugate()*b[(i+k)%D]
                           for i in range(D))/D
                assert abs(val-chrval(k,(m-n)*pow(2,-1,p)))<1e-10
                cases+=1
        X=4096
        for n in range(X+1,2*X+1):
            for step in (-1,0,1):
                m=n+2+p*step
                if X+2<m<=2*X+2:
                    u=abs((X/p)*log(m/n))
                    assert u<=.05 if not step else u>.2
                    cases+=1
    print("Jacobi, ratio and cutoff identities",cases)
test_character_ratios()
# Exact Selberg model in (133)--(135) and both orientations of (136).
def paired_sieve_checks():
    from fractions import Fraction as Fr
    from math import gcd, lcm, prod, pi
    import cmath
    from functools import lru_cache
    @lru_cache(None)
    def phi(x):
        return prod((p-1)*p**(e-1) for p,e in factors(x))
    counts = 0
    for Z in (3, 5, 7, 11, 13, 15, 21, 32, 63, 100):
        D = [d for d in range(1,Z+1,2) if squarefree(d)]
        mu = {d:(-1)**len(factors(d)) for d in D}
        k = {d:prod(p-2 for p,_ in factors(d)) for d in D}
        G = sum(Fr(1,k[d]) for d in D)
        lam = {d:mu[d]*Fr(phi(d),k[d])*sum(Fr(1,k[l]) for l in D
                    if d*l<=Z and gcd(l,d)==1)/G for d in D}
        assert lam[1]==1 and max(map(abs,lam.values()))<=1
        for l in D:
            assert sum(lam[d]/phi(d) for d in D if d%l==0)==Fr(mu[l],k[l])/G
            counts+=1
        assert sum(lam[d]*lam[e]/phi(lcm(d,e)) for d in D for e in D)==1/G
        if Z<=15:
            period=prod(p for p in D if prime(p))
            def L(n):return sum(lam[d] for d in D if n%d==0)
            vals=[L(n)**2 for n in range(period)]
            joint=sum(v*vals[(n+2)%period] for n,v in enumerate(vals))/period
            target=prod(Fr((p-1)**2,p*(p-2)) for p in D if prime(p))/G**2
            assert joint <= target
            counts+=1
    for p in (53,59,71):
        D=p-1
        root=next(g for g in range(2,p) if len({pow(g,i,p) for i in range(D)})==D)
        disc={pow(root,i,p):i for i in range(D)}
        roots=[cmath.exp(2j*pi*j/D) for j in range(D)]
        def char(j,x):return roots[(disc[x%p]*j)%D] if x%p else 0j
        for orient in (2,-2):
            A={i: (i%5)-2 for i in range(193,217)}
            B={i+orient: (i%3)-1 for i in A}
            U=[sum(a*char(j,n) for n,a in A.items()) for j in range(D)]
            V=[sum(b*char(j,m) for m,b in B.items()) for j in range(D)]
            lhs=sum(U[j].conjugate()*V[k]*sum(char(j,x)*char(k,x+orient).conjugate()
                for x in range(p)) for j in range(D) for k in range(D))/D**2
            rhs=sum(A[i]*B[i+orient] for i in A if i%p and (i+orient)%p)
            assert abs(lhs-rhs)<1e-9
            counts+=1
    print("Paired sieve and finite translation checks",counts)
paired_sieve_checks()
# Bonferroni factors, full periods for the four translated sites and the
# sharp frequency integral by discrete geometric summation vs. quadrature.
def local_arc_checks():
    from math import comb, prod, sin, pi
    import cmath
    from fractions import Fraction as Fr
    def block(k,r):
        return sum((-1)**i*comb(r,i) for i in range(k+1))
    checked=0
    for r in range(50):
        for k in range(2,24,2):
            assert block(k,r)==(1 if r==0 else (0 if r<=k else comb(r-1,k)))
            checked+=1
    primes=(5,7,11,13)
    period=prod(primes)
    masks=[(d,(-1)**i) for d in range(1,period+1) if period%d==0
           for i in [sum(d%p==0 for p in primes)] if i<=2]
    P=[block(2,sum(v%p==0 for p in primes)) for v in range(period)]
    assert all(P[n]==sum(s for d,s in masks if n%d==0) for n in range(period))
    for h in (0,6,12,18,30,42,60):
        actual=sum(prod(P[(n+i)%period] for i in (0,2,h,h+2)) for n in range(period))
        V=prod(Fr(p-len({0,2%p,h%p,(h+2)%p}),p) for p in primes)
        assert Fr(actual,period)>=V
        expected=Fr(0)
        # Enumerate counts of prime hits on the four positions separately.
        dist={(0,0,0,0):1}
        for p in primes:
            next_dist={}
            for t,c in dist.items():
                for n in range(p):
                    key=tuple(j+int((n+i)%p==0) for j,i in zip(t,(0,2,h,h+2)))
                    next_dist[key]=next_dist.get(key,0)+c
            dist=next_dist
        expected=sum(c*prod(block(2,j) for j in t) for t,c in dist.items())
        assert actual==expected
        checked+=1
    # Exact Fourier expansion of the integral on a short arc.
    A={5:1,17:-2,41:2,65:-1}
    B={5:-2,23:1,41:-1,71:1}
    assert sum(a*B.get(n,0) for n,a in A.items())==-4
    delta=.013
    for center in (.0,.31,.499,.999):
        def phase(t):return cmath.exp(2j*pi*t)
        def sinc(t):return sin(pi*t)/(pi*t) if t else 1.
        true=sum(a*b*phase(center*(m-n))*sinc(delta*(m-n))
                 for n,a in A.items() for m,b in B.items())
        steps=20000
        avg=0j
        for j in range(steps):
            t=center+delta*((j+.5)/steps-.5)
            avg+=sum(a*phase(-n*t) for n,a in A.items())*sum(
                b*phase(m*t) for m,b in B.items())/steps
        assert abs(avg-true)<1e-7
        checked+=1
    print("Nonnegative weights, four-site counts and arc integrals",checked)
local_arc_checks()
def weighted_marker_bounds(n=8000):
    # Scaled outward sums on the least-label cells. All exponents in the
    # parameters below lie on the mesh except the divisor cutoff .4999.
    from fractions import Fraction as F
    assert n%1000==0
    S=10**14
    b=n*285//1000
    c=n-2*b
    W=c-b
    start=n*125//1000
    def up(a,b): return -(-a//b)
    def ulog(a,b): # upper bound for log(a/b) by the atanh series
        t=F(a-b,a+b)
        assert 0<=t<1
        z=2*(t+t**3/3+t**5/(5*(1-t*t)))
        return up(S*z.numerator,z.denominator)
    log3=[ulog(1000+j,1000) for j in range(1001)]
    mk=mt=klo=tlo=eweight=mark_upper=0
    mass_marks=[]
    for i in range(b,c):
        l=ulog(n-i-b,b)
        mk+=up(l*n,3*i*(n-i))
        mt+=up((S+l)*(c-i)*n,W*i*(n-i))
        # lower rectangle. log(a/b) >= 2(t+t^3/3), t=(a-b)/(a+b)
        a=n-i-1-b
        r=F(a-b,a+b)
        base=2*r+2*r**3/3
        ell=S*base.numerator//base.denominator
        klo+=ell*n//(3*(i+1)*(n-i-1))
        tlo+=(S+ell)*(c-i-1)*n//(W*(i+1)*(n-i-1))
        eweight+=up(S*(c-i)*n,W*i*(n-i))
        # Distribution level .49999 on the other member of two marked pairs.
        mass_marks.append((up(S*(c-i)*n,W*i*(n-i)),
                         up(2*S*(c-i)*n*100000,W*i*(49999*n-100000*(i+1)))))
        mark_upper+=mass_marks[-1][1]
    h=ulog(50001,49999)
    assert S-2*mk>0
    # Uniform lower expression uses 1-2K, omitting h in its favor.
    gain=(S-2*mk)**2-mt**2-up(801*h*S,100)
    print("K and T upper",float(F(mk,S)),float(F(mt,S)), "gain lower",float(F(gain,S**2)))
    G=[0]*(n+1)
    Y=[0]*(n+1)
    for i in range(start,b):
        gi=yi=0
        for j in range(i,min(n//2,n-2*i)):
            m=n-i-j-2
            # u_min=m/(i+1), u_max=(m+2)/i.
            top=max(up(S*(i+1),m),568*S//1000)
            if m>=2*(i+1) and m+2<=3*i:
                top=min(top,up((S+log3[up(1000*(m+2-2*i),i)])*(i+1),m))
            wm=c-j if b<=j<c else 0
            r=n*W
            if (i+j+2)*10000<=4999*n:
                r-=(i+j)*(W-wm)
            gi+=up(top*r,i*i*j*W)
            if wm>0 and j>=i+1 and 2*i+j+3<=n:
                low=max(S//2,S*i//(m+2))
                yi+=low*(wm-1)*n//(W*(i+1)**2*(j+1))
        G[i]=gi
        Y[i]=yi
    for i in range(b-1,start-1,-1):
        G[i]+=G[i+1]
        Y[i]+=Y[i+1]
    # The loss from the two boundaries and the upper sieve.
    ref_hi=(S+h-2*klo)**2-tlo*tlo
    err_hi=up(1601*S*mk,100)+eweight*mark_upper
    assert gain*10000>6357*S*S and ref_hi*100<64*S*S
    assert err_hi*100<167*S*S and (err_hi+ref_hi)*100<231*S*S
    print('reference upper, directed mixed costs, total',*[float(F(m,S**2)) for m in (ref_hi,err_hi,ref_hi+err_hi)])
    suffix=directional=0
    for mass,upper in reversed(mass_marks):
        directional+=upper*(2*suffix+mass)
        suffix+=mass
    assert directional*1000<806*S*S
    assert 1000*(directional+up(1601*S*mk,100)+ref_hi)<2215*S*S
    print('smaller-label upper',float(F(directional,S*S)))
    margins=iter([19,65,150,270,365,405])
    for v,e in [(425,990),(430,980),(439,980),(460,980),(470,995),(490,995)]:
        D=v*n//1000
        E=e*n//1000
        assert min(D-b,E-3*b)>=start
        lost=0
        for i in range(start,b):
            # Include equality and every rectangle touching a cut.
            j=max(start,min(D-i-2,E-3*i-4,(E-i-4+2)//3))
            lost+=(G[i]-G[i+1])*G[j]-(Y[i]-Y[i+1])*Y[j]
        assert (gain-lost)*1000>next(margins)*S*S
        print("D E removed upper margin lower",v,e,float(F(lost,S**2)),float(F(gain-lost,S**2)))
weighted_marker_bounds(8000)
def simple_row_bounds():
    from fractions import Fraction as F
    from math import factorial
    D=F(4999999,10000000)
    a=F(499999,1000000)
    z=D/17
    assert (D-a)/16>F(1,20*10**6)
    assert D+F(2,10**10)<F(1,2)
    assert z>F(1,35)
    ratio=16*a/(D-a)
    assert ratio<2**24 and F(24)*loginterval(F(2))[1]<40*D
    err=2*(F(40,factorial(15))+1/(D*factorial(16)))*700
    h=loginterval((1-a)/a)[1]
    assert err<F(1,10**7)
    assert err+(1+h)**2<F(1000009,1000000)
    assert 4*h/D-2*loginterval((1-a)/a)[0]+err<F(25,10**6)
    print("Sieve error, central strip",float(err),float(h))
    # upper integral for one marked slot and triple mass
    n=10**5
    bounds=iter([(12067,990740),(10687,997910),(10239,999480),(10046,999920),(10012,999960)])
    for a0,r in [(28500,37740),(30000,36450),(31000,35540),(32000,34620),(32500,34150)]:
        u=10**14
        lo=hi=mark=0
        for k in range(a0,n-2*a0):
            t=F(n-k-2*a0,n-k)
            l=2*(t+t**3/3+t**5/(5*(1-t*t)))
            hi+=-(-l.numerator*u*n//(3*k*(n-k)*l.denominator))
            t=F(n-k-1-2*a0,n-k-1)
            l=2*(t+t**3/3)
            lo+=l.numerator*u*n//(3*(k+1)*(n-k-1)*l.denominator)
            if k<r:
                mark+=-(-2*(r-k)*u*n//((3*r-n)*k*(49999-k-1)))
        klo,khi,j=F(lo,u),F(hi,u),F(mark,u)
        loss=F(1000009,1000000)+4*khi*j-4*klo**2
        gain=F(999975,1000000)-4*khi**2
        ub,lb=next(bounds)
        assert loss<F(ub,10000) and gain>F(lb,10**6)
        print("rectangle",a0,float(klo),float(khi),float(j),float(loss),float(gain))
simple_row_bounds()

def simple_triangle_bounds():
    n=6000
    u=10**14
    def ceil(a,b):return -(-a//b)
    g=[0]*(n+1)
    for i in range(n//10,n//3):
        for j in range(i,min(n-2*i,n//2)):
            num=n-i-j-2
            top=max(ceil(u*(i+1),num),568*u//1000)
            g[i]+=ceil(top*n,i*i*j)
    for i in range(n//3-1,n//10-1,-1):
        g[i]+=g[i+1]
    bounds=iter((12,210,370,500,604,689,725,752,758,813,858,922,961,983,994,998))
    for d in (440,450,460,470,480,490,495,499,500,510,520,540,560,580,600,620):
        cutoff=d*n//1000
        loss=sum((g[i]-g[i+1])*g[max(n//10,cutoff-i-2)] for i in range(n//10,n//3))
        assert 999975*u**2-10**6*loss>1000*next(bounds)*u**2
        print("sum of labels",d,"loss",loss/u**2,"margin",.999975-loss/u**2)
simple_triangle_bounds()

# Algebra behind (142), (146), (152), and the rectangle in (156).
# Positive integer slots summing to N stand for the logarithms of distinct
# prime factors.  Equal sizes are not taken to be repeated primes.
def check_marked_slots():
    from fractions import Fraction as F
    N=42
    def partitions(n,start):
        if n==0:
            yield ()
        for x in range(start,n+1):
            for tail in partitions(n-x,x):
                yield (x,)+tail
    a=F(49999,100000)
    b=F(285,1000)
    c=1-2*b
    D=F(4999999,10000000)
    stop=F(499999,1000000)
    z=D/17
    marks={i:((c-F(i,N))/(c-b) if b<=F(i,N)<c else 0)
           for i in range(1,N+1)}
    count=rectangles=0
    for labels in partitions(N,1):
        selected=[i for i in labels if i<a*N]
        T=sum(marks[i] for i in selected)
        # Summing over indices counts all distinct slots even at equal sizes.
        pairs=sum(F(i+j,N)*(1-marks[i])*(1-marks[j])
                  for k,i in enumerate(selected) for j in selected[k+1:] if i+j<a*N)
        C=(1-len(selected))*int(labels[0]>=b*N)
        G=(len(selected)-1-pairs)*int(labels[0]<b*N)
        J=T*int(labels[0]<b*N)
        assert 0<=J<=G
        assert G-C==len(selected)-1-pairs
        assert J+T*int(labels[0]>=b*N)==T
        if len(labels)<=2:assert G==0
        if len(labels)==3 and labels[0]>=b*N:assert T==2 and C==-2
        # For the strict order test order slots of the same size by index.
        S=sum(1 for i in labels if z*N<=i<stop*N and i+16*labels[0]>=D*N)
        F0=sum(1 for j,i in enumerate(labels)
               if j and z*N<=i<stop*N and i+16*labels[0]>=D*N)
        assert F0==S-int(labels[0]>=z*N)+int(labels[0]>=stop*N)
        if len(labels)<=2:assert F0==0
        if labels[0]>=b*N:
            assert F0==2*int(len(labels)==3)
            rectangles+=1
        count+=1
    print("Slot partitions, including the upper rectangle",count,rectangles)
check_marked_slots()

# Convolution inverse on rough inputs, parity convention, reciprocal
# differences, and exact bounds used for (159)--(166).
def check_hb_determinants():
    from fractions import Fraction as F
    from math import comb, gcd
    def conv(a,b):
        r=[0]*len(a)
        for i in range(1,len(a)):
            if not a[i]:continue
            for j in range(1,(len(a)-1)//i+1):
                r[i*j]+=a[i]*b[j]
        return r
    hbt=0
    for k,cap in ((3,16),(5,5),(20,2)):
        n=min(8192,cap**k)
        for z in (2,3,5,7):
            rough=[1]*(n+1);rough[0]=0
            mob=[1]*(n+1);mob[0]=0
            for p in range(2,n+1):
                if not prime(p):continue
                for j in range(p,n+1,p):
                    if p<z:rough[j]=0
                    mob[j]*=-1
                for j in range(p*p,n+1,p*p):mob[j]=0
            f=[a*b for a,b in zip(mob,rough)]
            f0=[v*int(i<=cap) for i,v in enumerate(f)]
            unit=conv(f0,rough)
            summand=f0
            accum=[0]*(n+1)
            for j in range(1,k+1):
                coef=(-1)**(j-1)*comb(k,j)
                accum=[x+coef*y for x,y in zip(accum,summand)]
                summand=conv(unit,summand)
            assert f==accum
            hbt+=n
    parity=recip=0
    for d in range(1,42,2):
        for e in range(1,42,2):
            for v in range(1,160):
                lhs=v%2 and v%d==0 and (v+2)%e==0
                rhs=(gcd(d,e)==1)*((v%d==0)-(v%(2*d)==0))*((v+2)%e==0)
                assert lhs==rhs
                parity+=1
    for p in (7,11,25):
        for q in (5,13,17):
            for a,c in ((2,4),(6,10),(1,1),(3,9),(3,2)):
                for b,d in ((1,1),(5,5),(7,11),(7,14),(11,11)):
                    if gcd(p*a*c,q*b*d)!=1:continue
                    for j in range(1,12):
                        for k in range(1,12):
                            M=q*b*d
                            lhs=d*j*pow(p*a,-1,q*b)-b*k*pow(p*c,-1,q*d)
                            rhs=(j*c*d-k*a*b)*pow(p*a*c,-1,M)
                            assert (lhs-rhs)%M==0
                            recip+=1
    # u=1/7-eta, r<=2/7, t<=u+eta/100: each expression is
    # bounded using the separately most adverse admissible endpoint.
    for eta in (F(1,350),F(1,1000000),F(1,10)):
        u=F(1,7)-eta
        t=u+eta/100
        assert 2*(u+eta/4)<F(2,7) and 4*F(2,7)>1+u
        r=F(2,7);m=(1+u)/2
        assert max(t-(u+eta/4),F(3,2)*t+r/2-F(1,2),
                   t+r-m, t+F(3,2)*r-(1+u)/2,t+(r-m)/2)<-eta/5
    r=F(13,28);w=r;t=F(1,7)
    assert 2*r-1==-F(1,14)
    assert -F(1,2)+t+(w+F(1,7))/2==-F(3,56)
    assert 2*t+r-1==-F(1,4)
    print('Rough convolution, odd shift and reciprocal checks',hbt,parity,recip)
check_hb_determinants()
def ordered_rough_corrections():
    from fractions import Fraction as F
    from math import comb
    I=F(1,10000)
    rows = ((1500,2810,1505,1300,1250,3075,3490,4480,9950,486),
            (1550,2780,1555,1220,1200,3215,3440,4610,9510,4798),
            (1600,2755,1605,1145,1140,3340,3390,4720,7680,23185))
    half=F(1,2)
    for U,g,t,s,alpha,b,l,h,c,cost in rows:
        U,g,t,s,alpha,b,l,h,c=(i*I for i in (U,g,t,s,alpha,b,l,h,c))
        # Split exponents with orientation m>=n.
        assert t-I>U and 3*U+g+I<1
        assert (U-1)/2+3*(g+I)/2+F(7,64)*max(0,1+U-4*(g+I))<0
        assert 1<20*alpha and alpha<s<t<g<b<l<h
        assert s+t<g and t<2*s and 2*alpha>t and 2*alpha<g
        assert 3*t<half and min(5*g/2,2*g+s,3*g)>half+U
        assert half+U-min(g,2*s)<half
        r=max(3*t,t+(half+U)/2)
        assert 2*r<1 and 2*U+r<1 and U+(r+t)/2<half
        # Conditions for the exact lifting, including the extra 11,04 pair.
        assert 1+U-4*g<alpha and t-s<alpha
        assert half+U-2*g<s and 1+U-l-2*g<g
        assert 1+U-3*g<b and l<half-t and 1+U-5*g/2<h
        assert max(2*b,4*t,b+2*t,h+t)<=F(668,1000)
        assert b<3*alpha and h<5*alpha
        assert 1-b-2*t>b and 2*g>half
        assert (F(499,1000)-g)/2<alpha and 2*t<F(499,1000)
        A=F(568,1000)*(b-g)/alpha
        B=F(568,1000)*(h-l)/alpha
        M=loginterval(t/s)[1]
        J=(2*t-g)**2/(2*s*s)
        P=A*A+J**2
        terms=(6*(2*(1-2*g)/(F(499,1000)-2*t))*J*P,
               max(P,3*A*J)**2,4*B*M*J**2)
        assert sum(terms)<F(cost,100000)<1-c
        print("Ordered correction",float(U), *(float(v) for v in terms),
              "margin",float(1-sum(terms)))
    # For each allocation of k free slots the number of ways of assigning
    # a fixed tiny part to the other factors is a convolution count.
    def inv_factors(power,powers):
        return (-1)**sum(powers)*prod(comb(power,e) for e in powers)
    from math import prod
    verified=0
    for i,j in [(2,0),(1,2),(0,4),(1,1)]:
        k=i+j
        for values in [(),(1,),(1,1),(2,),(1,2),(3,),(2,2),(1,1,1),(3,4),(5,)]:
            def coeff(jj,e):
                if jj==k+1:return (-1)**e*comb(jj,e)
                return sum((-1)**a*comb(jj,a)*comb(jj-k-2+e-a,e-a)
                           for a in range(min(e,jj)+1))
            actual=sum((-1)**(jj-1)*comb(20,jj)*comb(jj-1,k)*comb(k,i)*
                       prod(coeff(jj,e) for e in values) for jj in range(k+1,21))
            assert actual==(-1)**k*comb(k,i)*inv_factors(k+1,values)
            verified+=1
    print("Ordered-slot convolution identities",verified)
ordered_rough_corrections()

# Extension of P1_check.py, projection_fifth. Each leaf supplies both
# lower and upper sum labels. Keep them paired when counting exclusions.
def complement_cost(N,U,g,c,step,max_cost):
    from math import comb
    b=N//2+c
    low=N//2-c
    a=g-c
    unit=10**19
    assert 2*g+5*a>=b and 3*g>b
    assert 2*(b-g-2*a)<min(3*g,4*low-2*c)
    assert g>c and 2*c<N//2
    assert 6000*(c-U)>N
    # The spectral inequality (P1 (167)) with fixed spare width .00010
    from fractions import Fraction as Fr
    rho=Fr(g,N)+Fr(1,10000)
    u=Fr(U,N)
    assert 3*u+rho<1
    assert (u-1)/2+3*rho/2+Fr(7,64)*max(0,1-2*u-2*rho)<0
    assert 2*g+5*a>=b
    for k in range(5,(b-g)//a+1):
        assert 4*comb(k-1,4)+2*k-2-comb(k,2)>=0
    def up(x,y):return (x+y-1)//y
    def possible(x,y,z):
        return right[x]+right[y]>g or (right[x]+right[z]>low and 2*right[z]>2*low-c)
    def no(x,y,z): return x+y<g and (x+z<low or 2*z<2*low-c)
    bins=list(range(a,c,step));right={x:min(c,x+step) for x in bins}
    from collections import defaultdict
    tables=[defaultdict(int) for _ in range(4)]
    counts=[0]*20
    def visit(pos,rep,wt,t,r,wins,labels):
        k=len(labels)
        counts[k]+=1
        h=0
        if k>=3:
            h=sum(possible(labels[0],x,y) for j,y in enumerate(labels[1:])
                  for x in labels[1:j+1])
        if k>=5:
            for i,z in enumerate(labels[4:],4):
                for j,y in enumerate(labels[3:i],3):
                    for p,x in enumerate(labels[2:j],2):
                        if no(x,y,z):h+=p-1
        if h:tables[0][t,r]+=h*wt
        if k>=2 and t+g<b:
            q2=2*k-2-comb(k,2)+wins
            assert 4*h+q2>=0
            if h:tables[1][t,r]+=h*wt
            if 4*h+q2:tables[2][t,r]+=up((4*h+q2)*wt,4)
            if 2*g+t<b:
                assert q2>=0
                if q2:tables[3][t,r]+=up(q2*wt,2)
        for j in range(pos,len(bins)):
            x=bins[j]
            if t+x>=b:break
            if any(x+y>=c and right[x]+right[y]<=g for y in labels):continue
            if k>=2 and any(x+y+z>=c and right[x]+right[y]+right[z]<=g for i,y in enumerate(labels) for z in labels[:i]):continue
            if k>=3 and 4*a<g and any(x+y+z+w>=c and right[x]+right[y]+right[z]+right[w]<=g for i,y in enumerate(labels) for o,z in enumerate(labels[:i]) for w in labels[:o]):continue
            mult=rep+1 if j==pos else 1
            more=sum(right[x]+right[y]>g for y in labels)
            visit(j,mult,up(wt*(right[x]-x),x*mult),t+x,r+right[x],wins+more,labels+[x])
    visit(0,0,unit,0,0,0,[])
    lowmass=[0]*(N+1)
    highmass=lowmass.copy()
    def add(t,r,v):
        lowmass[t]+=v
        highmass[r]+=v
    for (t,r),wt in tables[0].items():add(t,r,wt)
    for x in range(g,b):
        add(x,x+1,up(unit*(1+(x>=low)),2*x))
        for y in range(x,b-x):
            den=(4 if x==y else 2)*x*y
            add(x+y,x+y+2,up(unit*((x>=low)+(y>=low)),den))
            if x>=low:continue
            for (t,r),wt in tables[3].items():
                if x+y+t<b:add(x+y+t,x+y+r+2,up(wt*((x<low)+(y<low)),den))
        for (t,r),wt in tables[2 if x<low else 1].items():
            if x+t<b:add(x+t,x+1+r,up(wt,x))
    def F(mass,t):
        pref=[0]
        for v in mass:pref.append(pref[-1]+v)
        return sum(v*pref[min(max(0,t-i+1),N+1)] for i,v in enumerate(mass) if v)
    old=F(lowmass,N+c)
    bound=old+F(lowmass,N+c-g)-F(highmass,N-1)
    print('params',U,g,c,step,'counts',sum(counts), 'cost',old/unit**2,bound/unit**2, 'margin',1-bound/unit**2,flush=True)
    assert bound*10**6<max_cost*unit**2
    return bound,unit
for row in [(2000,400,521,401,5,858810),(2000,412,518,413,5,977632),
            (4000,832,1036,833,7,992323)]:
    complement_cost(*row)
def variable_frequency_checks():
    from fractions import Fraction as F
    from math import gcd
    from collections import Counter
    # Count every version of the collision, including repeatedly represented
    # products. The height can be many times the number of frequencies.
    tests=0
    for A,B in [(1,4),(3,2),(4,4),(5,3)]:
        for S in ((1,2,3,4),(1,16,81,256),(5,10,15,20),(210,330,420,510)):
            seen=Counter()
            for x in range(A,2*A):
                for y in range(B,2*B):
                    for xx in range(A,2*A):
                        for yy in range(B,2*B):
                            U=x*y; V=xx*yy
                            c=Counter(j*V-k*U for j in S for k in S)
                            direct=sum(v*v for v in c.values())
                            bydiv=len(S)**2
                            for i in S:
                                for j in S:
                                    if i==j or (i-j)*V%U:continue
                                    d=(i-j)*V//U
                                    bydiv+=sum(k-d in S for k in S)
                            assert direct==bydiv
                            seen[U,V]+=1
                            tests+=1
    # Exact endpoint checks for the scalar powers, with a factor of 1/20
    # of the slack allowed for the upper truncation in height.
    count=0
    theta=F(7,64)
    for delta in (F(1,10000),F(1,10**6)):
        for i in range(50,101):
            for k in range(50,i+1):
                m=F(i,100); n=F(k,100); w=m+n
                if w<F(114,100):continue
                for sparse in (False,True):
                    t=F(1,12)-delta if sparse else w/8-delta
                    h=w-1+delta/20 if sparse else t
                    lo=F(1,12) if sparse else w/8-delta/2
                    hi=(min(w/4,F(1,3)) if sparse else w/4)+delta/8
                    assert hi>2*lo
                    assert max(t-lo, t+(h+hi)/2-n,
                               t+max(0,h-hi)/2+3*hi/2-w/2+
                               theta*max(0,2*n-4*hi))<-delta/4
                    if sparse:
                        assert max(F(1,4)-n,F(1,6)-m/2,m/2+F(1,6)-1+delta/20,
                                   -m/4+(n-1)/2+F(1,8)+delta/2,
                                   m-1-n/2+F(1,6)+delta/20)<0
                        if n>=F(2,3):
                            assert 2*t+n*F(3,4)-m<0
                    else:
                        assert 4*hi>w
                        assert max(n+3*w/8-w,-m+n/2+w/4-3*delta/2,
                                   3*w/8-3*n/2,3*w/8-2*n,
                                   -m/2+w/4-3*delta/2)<0
                        v0=w-2*n-2*(w/8-delta+delta/8)
                        v=max(0,v0)
                        if v<=lo:
                            assert 2*lo-v+t-n <= -delta
                    count+=1
    print("Sparse collision tests, frequency exponent regimes",tests,count)
variable_frequency_checks()
def double_completion_checks():
    from fractions import Fraction as F
    from math import gcd,pi
    from cmath import exp
    tested=0
    for E in (2,3,5,7,9,11,12,15,16,21,25,27,35,45,49,63,72):
        E1=1
        for p,k in factors(E):
            if k==1:E1*=p
        E2=E//E1
        residues=[x for x in range(E) if gcd(x,E)==1]
        root=[exp((2j*pi*t)/E) for t in range(E)]
        for frequency in (1,2,3,6,E,E+1):
            for v,w in ((0,0),(1,0),(0,1),(1,1),(2,5),(3,7)):
                def S(q,a,b,c):
                    return sum(exp((2j*pi/q)*((a*pow(x*y,-1,q)+b*x+c*y)%q))
                               for x in range(q) if gcd(x,q)==1
                               for y in range(q) if gcd(y,q)==1)
                lhs=sum(root[(frequency*pow(x*y,-1,E)+v*x+w*y)%E]
                        for x in residues for y in residues)
                rhs=1
                for p,k in factors(E):
                    q=p**k
                    r=pow(E//q,-1,q)
                    rhs*=S(q,frequency*r,v*r,w*r)
                assert abs(lhs-rhs)<1e-7
                div2=1
                for p,k in factors(E2):div2*=k+1
                const=3**len(factors(E1))*div2
                assert abs(lhs)**2<=const**2*E**2*gcd(E1,frequency)**2*E2*gcd(E2,frequency)+1e-6
                tested+=1
    d=F(1,10000);eps=d/25
    theta=F(7,64);t=F(1,10)-d
    regimes=0
    for m in (F(i,200) for i in range(100,201)):
        for n in (F(i,200) for i in range(100,int(200*m)+1)):
            w=m+n
            if w<F(114,100):continue
            h=w-1+eps
            def ex(r):
                return max(t-r,t+h/2+r/2-n,
                  t+max(0,h-r)/2+3*r/2-w/2+theta*max(0,2*n-4*r))
            assert max(ex(F(1,10)),ex(F(3,10)))<-d/2
            if n>=F(3,5):
                if n<=F(4,5):assert ex(n/2)<-d/2
                else:assert 2*t+3*n/4-m<-d
            assert max(F(3,10)-n,F(2,10)-m/2,
                       m/2+F(2,10)-1+eps,-m/4+(n-1)/2+F(15,100)+eps/2,
                       m-1-n+F(2,10)+eps)<0
            if m>=F(9,10):
                if n>=F(7,10):
                    assert n-F(1,10)>=m/2+t+d/2
                else:
                    r1=min(F(34,100),F(8,10)+n-m)
                    assert ex(r1)<-d/2
                    if 3*r1<=m:
                        assert 2*r1>=n+t+d/2 and m-2*r1<n
            regimes+=1
    print("Double completion and 1/10 exponent checks",tested,regimes)
double_completion_checks()

def check_convolution_logarithm():
    from fractions import Fraction as F
    from functools import lru_cache
    @lru_cache(None)
    def divs(n):
        tiny=[d for d in range(1,isqrt(n)+1) if n%d==0]
        return tuple(tiny+[n//d for d in reversed(tiny) if d*d!=n])
    @lru_cache(None)
    def mu(d):
        fac=factors(d)
        return 0 if any(e>1 for p,e in fac) else (-1)**len(fac)
    @lru_cache(None)
    def mu2(n):
        return sum(mu(d)*mu(n//d) for d in divs(n))
    @lru_cache(None)
    def ordered(n):
        if n==1:return ((),)
        return tuple((a,)+z for a in divs(n) if a>1 for z in ordered(n//a))
    def direct(n,y):
        return sum(F((-1)**(len(l)-1),len(l)) for l in ordered(n) if max(l)<=y)
    def weighted(n,y):
        return sum(mu(d)+F(1,2)*sum(mu2(d//b) for b in divs(d) if b>y)
                for d in divs(n) if d*y<n)
    def jump(n,a):
        return weighted(n,a-1)-weighted(n,a)
    single=pairs=0
    for n in range(3,2600,2):
        fac=factors(n)
        log_full=F(1,fac[0][1]) if len(fac)==1 else 0
        assert direct(n,n)==log_full
        for y in range(2,61):
            if y**3<=n:continue
            assert direct(n,y)+weighted(n,y)==log_full
            single+=1
    for n in range(101,700,2):
        for y,q in ((35,350),(40,700),(50,910),(59,1400)):
            assert (q/y-1)**3>n+2
            raw=sum(F((-1)**(len(l)+len(r)),len(l)*len(r))
                for l in ordered(n) for r in ordered(n+2)
                if max(l)<=y and max(r)<=y and max(l)*max(r)<=q)
            gone=sum(jump(n,a)*jump(n+2,b)
                for a in divs(n) for b in divs(n+2)
                if a<=y and b<=y and a*b>q)
            assert direct(n,y)*direct(n+2,y)-gone==raw
            pairs+=1
    assert 2*(F(1,7)+F(325,1000))-1+(F(65,100)-F(2,7)-F(34,100))+F(1,100)<0
    assert -F(34,100)+(F(2,7)+F(325,1000))/2<0
    assert F(1,7)+F(325,1000)-F(68,100)<0
    print("Ordered factorizations, paired jumps",single,pairs)
check_convolution_logarithm()

def check_paired_parity_projection():
    from fractions import Fraction as F
    from functools import lru_cache
    @lru_cache(None)
    def mu(n):
        f=factors(n)
        return (-1)**len(f) if all(e==1 for p,e in f) else 0
    @lru_cache(None)
    def length(n):
        return sum(e*(p+11) for p,e in factors(n))
    @lru_cache(None)
    def divisors(n):
        ds=[d for d in range(1,isqrt(n)+1) if n%d==0]
        return ds+[n//d for d in ds[::-1] if d*d!=n]
    # Use a scaled, completely additive label in place of log n.
    rows=pairs=above=0
    for x,H,Q in ((401,16,109),(1891,34,550),(12003,93,2751)):
        def w(d):
            return length(d)*max(0,min(H,2*H-2*d))
        def A(n):
            return -sum(mu(d)*w(d) for d in divisors(n))
        for n in range(x|1,2*x+3,2):
            if not mu(n):continue
            p=H*length(n)*(len(factors(n))==1)
            def g(d):
                return H*length(n//d)+w(d)-w(n//d)
            assert all(g(d)==H*length(n) for d in divisors(n) if 2*d<=H)
            assert all(g(d)==0 for d in divisors(n) if d*H>=6*x)
            G=sum(mu(d)*g(d) for d in divisors(n))
            a=A(n)
            assert G==p-a+mu(n)*a
            assert p-G==a*(1-mu(n))
            assert 2*a+G-p==a*(1+mu(n))
            rows+=1
            r=n+2
            if n<=x or n>2*x or not mu(r):continue
            for s in (-1,1):
                for t in (-1,1):
                    full=(1+s*mu(n))*a*(1+t*mu(r))*A(r)
                    removed=left=0
                    for h in divisors(n):
                        if w(h)==0:continue
                        for k in divisors(r):
                            if w(k)==0:continue
                            if h*k<=Q:
                                if (s,t)==(mu(n),mu(r)):
                                    left+=4*mu(h)*mu(k)*w(h)*w(k)
                            else:
                                for d,c in ((h,1),(n//h,s)):
                                    for e,f in ((k,1),(r//k,t)):
                                        assert Q<H*min(d,e) and d*e*Q<n*r
                                        removed+=c*f*mu(d)*mu(e)*w(h)*w(k)
                                        above+=1
                    assert full-left==removed
                    pairs+=1
    for twin in (0,1,3,15):
        for main in (1,7):
            matrix=[[twin,main,0],[main,main,0],[0,0,0]]
            forms={-1:[1,0,-1],1:[-1,2,1]}
            for s,v in forms.items():
                for t,u in forms.items():
                    assert sum(v[i]*matrix[i][j]*u[j] for i in range(3) for j in range(3))==(twin if s==t else 2*main-twin)
    for p in [n for n in range(3,193) if len(factors(n))==1 and mu(n)]:
        joint=F(sum(a!=0 and (a+2)%p!=0 for a in range(p)),p)
        fixed=F(sum((a+2)%p!=0 for a in range(1,p)),p-1)
        assert joint/F(p-1,p)**2==fixed/F(p-1,p)==1-F(1,(p-1)**2)
    print("Parity identities, signed pairs and omitted products",rows,pairs,above)
check_paired_parity_projection()

