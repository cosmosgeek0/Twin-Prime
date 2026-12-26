"""Finite checks for Paper 32. Python standard library only."""
from math import gcd, isqrt, lcm
from fractions import Fraction as F

X=64000
R=109  # Any finite cutoff strictly below sqrt(X) for the identities.
M=2*X
size=max(M,60**2*R)
spf=list(range(size+1))
for p in range(isqrt(size),1,-1):
    spf[p*p::p]=[p]*((size-p*p)//p+1)
mu=[1]*(size+1)
omega=[0]*(size+1)
phi=[1]*(size+1)
for i in range(2,size+1):
    p=spf[i]
    a=i//p
    mu[i]=0 if a%p==0 else -mu[a]
    omega[i]=omega[a]+1
    phi[i]=phi[a]*(p if a%p==0 else p-1)

A=[0]*(size+1)
for d in range(1,R+1):
    for m in range(d,M+1,d):
        A[m]+=mu[d]

eligible=primes=balanced=positive=negative=0
for m in range(X+1,M-1,2):
    # X even, m odd. Check all products whether or not the row is admissible.
    if mu[m]==0: continue
    n=m
    factors=[]
    while n>1:
        factors.append(spf[n])
        n//=spf[n]
    if len(factors)==1:
        assert A[m]==1
        primes+=1
    else:
        if factors[-1]*R>M:
            assert A[m]==0
        if len(factors)==2:
            assert A[m]==int(factors[0]>R)
            balanced+=A[m]
    b=-A[m] if len(factors)>=3 and factors[-1]*R<=M else 0
    assert int(len(factors)==1)-b+int(len(factors)==2 and factors[0]>R)==A[m]
    positive+=b>0
    negative+=b<0
    eligible+=1

for j in range(1,60,2):
    if not mu[j]: continue
    left=sum(F(mu[d],phi[lcm(d,j*j)]) for d in range(1,R+1,2)
             if mu[d])
    right=sum(F(mu[a]*mu[b],phi[j*j]*phi[b])
              for a in range(1,j+1) if j%a==0
              for b in range(1,R//a+1) if gcd(b,2*j)==1)
    assert left==right
assert min(eligible,primes,balanced,positive,negative)>0
print('squarefree inputs, primes, balanced, positive, negative',eligible,primes,balanced,positive,negative)
print('Principal coefficient and support identities passed.')
