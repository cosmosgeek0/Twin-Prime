"""Small exact tests for prime-neighbor transfer. No numerical spectral assumptions."""
from fractions import Fraction as F
from collections import defaultdict,Counter
from math import gcd,prod

def signed(n):
    assert gcd(n,6)==1
    return n if n%6==1 else -n

def exponents(l,m):
    # Geometric exponent law folded at the multiplicative order.
    a=signed(l)%m
    order=1
    while pow(a,order,m)!=1%m:
        order+=1
    law=defaultdict(F)
    for j in range(order):
        law[pow(a,j,m)]+=(1-F(1,l))*F(1,l**j)/(1-F(1,l**order))
    assert sum(law.values())==1
    return law

def law(d,Q,P):
    # The scheduled modulus d fixes the support of the multiplier inside Q.
    m=Q//d
    w={1%m:F(1)}
    for l in P:
        if m%l==0: continue
        zn=exponents(l,m)
        new=defaultdict(F)
        for a,r in w.items():
            for b,t in zn.items():new[a*b%m]+=r*t
        w=new
    return w

def run(primes,P,depth):
    Q=prod(primes)
    Z=prod([F(p,p-1) for p in P if Q%p])
    units=[x for x in range(Q) if gcd(x,Q)==1]
    cache={}
    M={}
    for b in units:
        d=gcd(b-2,Q)
        M[b]=defaultdict(F)
        if any(d%q==0 and q not in P for q in primes):continue
        m=Q//d
        if d not in cache:cache[d]=law(d,Q,P)
        phi=prod(q-1 for q in primes if d%q==0)
        for t,prob in cache[d].items():
            choices=[a for a in units if (2-signed(d)*t*a-b)%Q==0]
            assert len(choices)==phi
            for a in choices:M[b][a]+=prob/phi
        if d==1:M[b][(2-b)%Q]-=1/Z
        assert min(M[b].values())>=0 and sum(M[b].values())==1-(1/Z if d==1 else 0)
    tested=0
    for b0 in units:
        dp={(b0,()):F(1)}
        # Extra check of the reset law. After the first visit, a repeat
        # of l constrains the preceding reset at l to a unique residue.
        for j in range(depth):
            nxt=defaultdict(F)
            for (b,ds),pr in dp.items():
                path=ds+(gcd(2-b,Q),)
                for a,r in M[b].items():
                    if r:nxt[a,path]+=pr*r
            dp=nxt
            schedules=defaultdict(F)
            for (a,path),pr in dp.items():schedules[path]+=pr
            for path,pr in schedules.items():
                count=Counter(l for d in path for l in primes if d%l==0)
                cap=prod(F(1,(l-1)**(n-1)) for l,n in count.items())
                assert pr<=cap
                tested+=1
    print('modulus, support, states, depth, schedules',Q,P,len(units),depth,tested)
for s in [([5,7],[5,7],6),([5,7],[5,11],5),([5,7,11],[5,7],2),([5,7],[5,7,13],3)]:
    run(*s)

def weighted_rows(ps,H):
    Q=prod(ps)
    states=[b for b in range(Q) if gcd(b,Q)==1]
    rows=0
    for b in states:
        d=gcd(2-b,Q)
        phi=prod(l-1 for l in ps if d%l==0)
        # Multipliers are supported on ps here.  Sum by exponents in d.
        # Check the lift count explicitly for the smallest possible multiplier.
        assert sum((2-signed(d)*a-b)%Q==0 for a in states)==phi
        direct=F(phi)*prod(H[l]/l/(1-H[l]/l) for l in ps if d%l==0)-int(d==1)
        formula=prod(H[l]*(l-1)/(l-H[l]) for l in ps if d%l==0)-int(d==1)
        assert direct==formula and 0<=formula<=1
        rows+=1
    return rows

assert weighted_rows([5,7,11],{5:F(1),7:F(2,3),11:F(0)})==240

def translation(ps):
    w=ps[-1]
    Q=prod(ps)
    count=0
    for b in range(Q):
        if gcd(b,Q)!=1 or (b-2)%w==0:continue
        d=gcd(2-b,Q)
        for l in ps[:-1]:
            if d%l:continue
            g=signed(l)%w
            if g==1:continue
            for exponent,target in ((1,g),(w-2,pow(g,-1,w))):
                k=l**exponent*(d//l)**(w-1)
                assert signed(k)%w==target and gcd(k,Q)==d
                # For primes dividing d choose a=2.  The remaining
                # coordinates are uniquely prescribed by the congruence.
                a=next(a for a in range(2,Q+2,d) if (2-signed(k)*a-b)%Q==0)
                assert gcd(a,Q)==1 and (a-2)%l==0
                assert a%w==(2-b)*pow(target,-1,w)%w
                count+=1
            y=(2-b)*pow(g,-1,w)%w
            assert ((2-y)*g)%w==(b+2*(g-1))%w
    return count
ntrans=sum(translation(ps) for ps in ((5,7,11),(5,7,11,13)))
assert ntrans==2908
print('weighted rows',240,'prescribed transitions',ntrans)

def split(n):
    d=5
    assert n>1 and gcd(n,6)==1
    while d*d<=n:
        while n%d==0:
            yield d
            n//=d
        d+=2
    if n>1:yield n

def descend(n,t):
    leaves=Counter()
    visits=0
    stack=list(split(n))
    while stack:
        p=stack.pop()
        visits+=int(p==t)
        b=p-2*(1 if p%6==1 else -1)
        children=list(split(b))
        if len(children)==1:leaves[min(p,b)]+=1
        else:stack.extend(children)
    return leaves,visits

assert list(split(863))==[863] and list(split(851))==[23,37]
assert descend(863,23)==(Counter({5:4}),0)
assert descend(851,23)==(Counter({5:4}),1)
print("equal terminal labels and unequal visits at 23 verified")
