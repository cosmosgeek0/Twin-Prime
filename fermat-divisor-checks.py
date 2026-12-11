from math import gcd, prod
def primes(N):return [p for p in range(2,N+1) if not any(p%i==0 for i in range(2,int(p**.5)+1))]
ps=primes(1100)
def order(p):
    x=2%p; i=1
    while x!=1:x=x*2%p;i+=1
    return i
labels=[]
for p in ps[1:]:
    k=order(p)
    h=p
    while h<=1100 and pow(2,p-1,h)==1:
        labels.append((p,h,k));h*=p
for n in range(3,1101):
    v=prod(p for p,h,k in labels if n%h==0 and (n-1)%k==0)
    assert v==gcd(n,pow(2,n-1,n)-1)
for p,h,k in labels[:18]:
 for r,j,t in labels[:18]:
    rs=[(0,h),(1,k),(-2,j),(-1,t)]
    ok=all((a-b)%gcd(m,n)==0 for a,m in rs for b,n in rs)
    assert ok==(p!=r and gcd(h,t)==1 and 3%gcd(k,j)==0 and 2%gcd(k,t)==0)
print("Single-site decomposition through 1100 and cross-term CRT checks passed.")
