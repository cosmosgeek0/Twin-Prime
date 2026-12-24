from itertools import combinations
from fractions import Fraction as Q
from math import prod,log,sqrt,pi,exp,factorial
def subsets(f):
 for j in range(len(f)+1):
  yield from combinations(f,j)
def legal(d,D):
 return all(prod(d[:i])*p**3<D for i,p in enumerate(d) if i%2==0)
def upper(f,D,z):
 if f[-1]<=z:return 0
 return sum((-1)**len(d) for d in subsets(f) if legal(d,D))
pr=[53,47,43,41,37,31,29,23,19,17,13,11,7,5,3]
cases=hits=0
for d in subsets(pr[:9]+pr[-3:]):
 if not d:continue
 for D in (5**3,7**3,10**4,31**3,10**6,10**9):
  u=upper(d,D,2)
  assert u>=0
  if len(d)>1 or d[0]**3>=D:
   assert u==sum(1 for f in subsets(d[:-1]) if not len(f)%2 and legal(f,D) and prod(f)*d[-1]**3>=D)
  assert u-upper(d,D,4)==u*(d[-1]<=4)
  if u and d[-1]<=4:
   hits+=1
   if D>4**6:assert len(d)>1+2*log(log(D)/(6*log(2)))/log(3)
  cases+=1
print(cases,hits)
u0,u1=Q(266,1000),Q(270,1000)
l,h=Q(996,1000),Q(1004,1000)
w0,w1=Q(495,1000),Q(505,1000)
vmin,vmax=l-u1-h*w1,h-u0-l*w0
assert Q(218,1000)<vmin<vmax<Q(246,1000)
assert vmin*Q(5,2)/w1>Q(107,100)
assert vmin>u1*w1 and u0>vmax and 3*u1<l
assert (u1-u0)/u1*(h-l)*w0/vmax>Q(2,10000)
print(float(vmin),float(vmax))
m=Q(10,3)
assert (m-1)**2/(m*(m-2))==Q(49,40)
assert (m-1)**2*Q(5,6)-m*(m-2)==Q(5,54)
for i in range(1,101):
 a=Q(i,100); d=m-1-a
 M=[[0,a,d+1],[a,a*a,a*d],[d+1,a*d,d*d-1]]
 assert min(map(min,M))>=0 and list(map(sum,M))==[m,m*a,m*d]
 assert sum(map(sum,M))-2*m==m*(m-2)
 for j in range(1,6):
  b=d*j/6
  assert (d+1)*b/d+a*b+(d*d-1)*b/d==m*b
def I(x):
 return sum((-1)**(j-1)*x**(2*j)/(factorial(2*j)*2*j) for j in range(1,32))
x=2*pi/3
V=2*(I(2*x)-I(x))
c=50/pi*exp(-2*I(x)-V)/x**2*sqrt(2*pi*V/(3*sqrt(3)/x))
assert abs(c-.1178829344264)<1e-12
print('100 tables, 500 splits, V and c',V,c)
from math import isqrt
from fractions import Fraction as Q
def toy(X,D,Z):
 assert D*D<X//2 and D**3>X and Z<D
 mob=[1]*(X+1); rank=[0]*(X+1); least=[X+1]*(X+1)
 for p in range(2,X+1):
  if least[p]!=X+1:continue
  for j in range(p,X+1,p):
   least[j]=min(p,least[j]);mob[j]*=-1;rank[j]+=1
  for j in range(p*p,X+1,p*p):mob[j]=0
 S=[0]*(X+1)
 for d in range(1,D+1):
  if mob[d]:
   for j in range(d,X+1,d):S[j]+=mob[d]
 def terms(n):
  good=bool(mob[n] and least[n]>Z)
  P=int(rank[n]==1 and mob[n]!=0)
  E=int(rank[n]==2 and mob[n]!=0 and least[n]>D)
  C=int(mob[n]!=0 and rank[n] in (2,3) and least[n]**6>X)
  K=-S[n] if good and rank[n]>=3 else 0
  V=S[n] if good else 0
  assert K==P+E-V
  if rank[n]==3:assert K>=0
  return (P,E,C,K,V)
 F=[terms(n) for n in range(X//2+1,X+1)]
 for step in [1,-1]:
  f=F[::step]
  counts=[sum(t[q]*u[2] for t,u in zip(f,f[2:])) for q in range(5)]
  p,e,c,k,v=counts
  assert k==p+e-v
  print('toy',X,2*step,counts)
toy(2**16,151,3)
toy(2**18,307,5)
m=Q('2.8978');n=Q('5.23351')
assert Q('3.149954')-Q(10,3)*Q('.07564')>m
assert Q('3.545952')*Q('2.29313')-Q('3.149954')+Q(10,3)*Q('.07564')<n
assert 11*m-6*n==Q('.47474')>17*Q('.0279')
assert (1+log(501/499))*2.29313<2.30231
r=2/499
assert pi*pi/6-2*r*(1+log(1/r))-r**2/3>1.592
print('checked (128) to (150) numerical margins')

from math import log, isqrt
n=100000;V=10**14
lo=[V]*(7*n+1);hi=lo[:]
vals=[]
for j in range(1,7):
 a=b=0; ll=[0]*(7*n+1); hh=ll[:]
 for i in range(j*n,7*n):
  a+=lo[i-n]//(i+1);b+=(hi[i+1-n]+i-1)//i
  ll[i+1]=a;hh[i+1]=b
 lo,hi=ll,hh
 vals.append((a,b))
print(vals)
print([sum(row[:3]) for row in zip(*vals)],[sum(row[3:]) for row in zip(*vals)])
from fractions import Fraction as F
ss=F(2); m=1
for p in range(3,2001,2):
 if all(p%r for r in range(3,isqrt(p)+1,2)):
  ss*=F(p*(p-2),(p-1)**2);m+=1
  if ss<F(1321,1000):print(p,m,float(ss));break

assert ss<F(1321,1000) and p==283
assert sum(x for x,_ in vals[:3])>346435*10**9 and sum(y for _,y in vals[:3])<346439*10**9 and sum(y for _,y in vals[3:])<2731*10**9
# Directed upper sum for the log integral. Scale all terms by S, rounding up throughout.
S=10**15
def up(a,b):
 return (a+b-1)//b
def upper_log(a,b):
 # a/b in [1,2]
 assert b<=a<=2*b
 t=up(S*(a-b),a+b); t2=up(t*t,S); h=t; val=0
 for i in range(13):
  val+=up(2*h,2*i+1)
  h=up(h*t2,S)
 return val+up(2*h*S,27*(S-t2))
v=4*S+4*sum(up(upper_log(n+j+1,n),2*n+j) for j in range(n))
assert v*100000<458890*S
print("directed U8 ceiling",v,"/",S)
log3lo=sum(2*F(1,2)**(2*i+1)/(2*i+1) for i in range(20))
assert F("4.589")*F("3.46439")-4*log3lo+4*F(".02731")<F("11.61288")
assert F("1.28")*F("3.46435")**2/F("1.321")>F("11.62922")
assert F("4.5051")*F("3.46439")-F("4.4734")+F(10,3)*F(".02731")<F("11.22506")
assert F("1.25")*F("3.46435")**2/F("1.321")>F("11.35666")
assert F("11.61288")/F("3.46435")**2<F(".968")
assert F("11.22506")/F("3.46435")**2<F(".936")
assert 4*F('2.29313')-F('3.149954')+F(10,3)*F('.07564')+F('3.545952')*F('.174662')<F('6.894043')
assert F('.965')*F('3.11810')*F('2.29311')-F('6.89405')>F('.0058')
assert F('.97')*(F('3.11810')-F('31.5')/2048)*F('2.29311')-F('6.89405')>F('.0073')


import numpy as np
from math import isqrt
def primes(bound):
 f=np.ones(bound+1,dtype=bool); f[:2]=False
 for j in range(2,isqrt(bound)+1):
  if f[j]: f[j*j::j]=False
 return list(map(int,np.flatnonzero(f)))
def indicators(X,cap=2**20):
 allp=primes(isqrt(X))
 for y in range(X//2+1,X+1,cap):
  m=min(cap,X+1-y); co=np.arange(y,y+m,dtype=np.uint32)
  rank=np.zeros(m,dtype=np.uint8)
  keep=np.ones(m,dtype=bool)
  for p in allp:
   start=(-y)%p
   if p**8<=X:keep[start::p]=False;continue
   keep[(-y)%(p*p)::p*p]=False
   rank[start::p]+=1
   co[start::p]//=p
  rank+=co>1
  yield np.where(keep,rank,0)
def pairs(X):
 freq=np.zeros(8,dtype=np.int64); T=np.zeros((8,8),dtype=np.int64)
 tail=np.array([],dtype=np.uint8)
 for arr in indicators(X):
  freq+=np.bincount(arr,minlength=8)
  w=np.concatenate((tail,arr))
  T+=np.bincount(w[:-2]*8+w[2:],minlength=64).reshape((8,8))
  tail=w[-2:]
 n=int(freq[2:5].sum()); nn=int(T[2:5,2:5].sum()); tt=int(T[1,1]); H=X//2
 assert nn-tt==T[2:5,1:].sum()-T[1:,1].sum()+T[5:,1].sum()-T[2:5,5:].sum()
 assert T.sum()==H-2 and freq.sum()==H
 print(X,n,nn,tt,round(nn*H/n**2,6),int(25*H*nn>=32*n*n),int(4*H*nn>=5*n*n))
def independent(n,X):
 ps=0
 for p in range(2,isqrt(n)+1):
  if n%p==0:
   if p**8<=X or n%(p*p)==0:return 0
   ps+=1;n//=p
 return ps+int(n>1)
for k in (12,16):
 X=2**k
 a=np.concatenate(list(indicators(X,379)))
 assert all(t==independent(j+X//2+1,X) for j,t in enumerate(a))
for k in range(16,27):
 pairs(2**k)


import numpy as np,cmath,math
# Numerical test of (191) on the continuous simplex via the delay equation.
def calc(z,u,D=1000):
 n=round(u*D)
 B=np.ones(n+1,dtype=complex)
 for j in range(D,n,D):
  k=min(j+D,n)
  idx=np.arange(j,k)
  B[j+1:k+1]=B[j]+np.cumsum(z*(B[idx-D]+B[idx-D+1])/(2*idx+1))
 return B
for z in [.5,-.75,.35+.8j,1.25]:
 for t in [.25,.499,.7]:
  errors=[]
  for u in (100,500):
   D=1000;J=round(t*u*D)
   p=calc(-z,u,D);q=calc(z,u,D)
   x=np.arange(J+1)/(D*u)
   F=z*q[D*u-np.arange(J+1)-D]/(1-x)
   value=F[0]+np.sum((p[1:J+1]-p[:J])*(F[:-1]+F[1:])/2)
   expected=cmath.exp(math.log((1-t)/t)*z)*cmath.sin(math.pi*z)/math.pi
   errors.append(abs(value-expected))
  print(z,t,*errors)
  assert errors[1]<.04 and errors[1]<errors[0]
s=math.log(501/499)
a=[-((s+1j*math.pi)**j).imag/(math.pi*math.factorial(j)) for j in range(3,45)]
print(a[:3],sum(a[0::2]),sum(a[1::2]))
assert abs(sum(a[::2])-1)<1e-10 and abs(sum(a[1::2])-s)<1e-10
import numpy as np
from fractions import Fraction as Q
def up(x,y):return (x+y-1)//y
def loglo(z):
 t=(z-1)/(z+1)
 return 2*sum(t**(2*i+1)/Q(2*i+1) for i in range(20))
def tests():
 n=4096;M=1000*n;S=10**8; L=10**12
 a,b,c=125*n,157*n,286*n
 def wx(x,y,upper):
  num=S*(c-y);den=4*c-M+x
  return up(num,den) if upper else num//den
 def cells(l,r):
  grid=np.arange(n,dtype=np.int64)*((r-l)//n)+l
  return grid,grid+(r-l)//n
 t,T=cells(a,b)
 first=np.array([int(2*M*L*loglo(Q(M//2-int(y)-a,a))/(M//2-int(x))) for x,y in zip(t,T)])
 J=np.zeros(n,dtype=np.int64);I=J.copy()
 for start in range(0,n,32):
  k=slice(start,start+32);x=t[k,None];X=T[k,None]
  for r,s in [(a,b),(b,c)]:
   y,Y=cells(r,s)
   G=wx(x,y,True)
   if r==a:G+=up(np.maximum(0,S-wx(X,Y,False)-wx(Y,X,False)),2)
   J[k]+=up(G*(Y-y),y).sum(axis=1)
   I[k]+=up(2*G*(Y-y)*M,y*(M//2-X-Y)).sum(axis=1)
 H=first-(L//S)*I
 h0=4*loglo(Q(3))-Q(4589,1000)*Q(int(J.max()),S)
 hmin=Q(int(H.min()),L)
 integral=Q(int((H*(T-t)//T).sum()),L)
 print(int(H.min()),int((H*(T-t)//T).sum()),int(J.max()),float(h0))
 assert hmin>Q(64,1000) and integral>Q(115,1000) and h0>Q(310,100)
tests()
def cover():
 n=2048;M=n*1400;S=10**6;L=10**12;ans=[0,0,0]
 bounds=[175,280,400,469]
 for i in range(3):
  for j in range(3):
   h,k=bounds[i+1]-bounds[i],bounds[j+1]-bounds[j]
   y=bounds[j]*n+np.arange(n,dtype=np.int64)*k
   for chunk in range(0,n,32):
    x=(bounds[i]*n+np.arange(chunk,chunk+32,dtype=np.int64)*h)[:,None]
    u=x+y
    val=[700,[840,770,700][max(i,j)]]
    val.append(700 if min(i,j)>0 else val[1])
    for a,q in enumerate(val):
     rat=up(S*np.maximum(0,644*n-u),np.maximum(1,q*n-u))
     ans[a]+=int(up(5*(L//S)*rat*h*k,3*x*y).sum())
 print(ans)
 assert ans[0]<636*10**9 and ans[1]<4268*10**8 and ans[2]<435*10**9
 assert Q('0.4268')+Q('0.000285')/Q('0.0273')*(Q('0.435')-Q('0.4268'))<Q('0.427')
cover()
from math import log
N=100000;V=10**14
a=[V]*(11*N+1); values=[]
for j in range(1,12):
 lo=[0]*(11*N+1)
 hi=[0]*(11*N+1)
 if j==1: b=a
 m=n=0
 for i in range(j*N,11*N):
  m+=a[i-N]//(i+1)
  n+=(b[i+1-N]+i-1)//i
  lo[i+1]=m;hi[i+1]=n
 values.append(([lo[r*N] for r in (4,5,9,11)],[hi[r*N] for r in (4,5,9,11)]))
 a,b=lo,hi
for idx,d in [(0,10),(1,12)]:
 bl=[V]+[x[0][idx+2] for x in values];bu=[V]+[x[1][idx+2] for x in values]
 yl=[V]+[x[0][idx] for x in values];yu=[V]+[x[1][idx] for x in values]
 p,q=bl[1]+bl[3],bu[1]+bu[3]
 ll=4*sum(yl[1::2]);uu=4*sum(yu[::2])
 print(d, p,q,sum(bl)-p,sum(bu)-q,ll,uu)
 print((p*ll-(sum(bu)-q)*uu)/V**2,(q*uu-(sum(bl)-p)*ll)/V**2)
 lo1=Q((sum(bl)-p)*ll-q*uu,V**2)
 hi1=Q((sum(bu)-q)*uu-p*ll,V**2)
 assert (Q('.0297')<lo1<hi1<Q('.1406')) if d==10 else (Q('.3723')<lo1<hi1<Q('.3827'))
for l,u,v,w,lower,upper,rl,rh in [
 (4*loglo(Q(3)),Q('4.58890'),4,Q('.115'),Q('10.5096'),Q('11.60939'),Q('.87565'),Q('.96732')),
 (Q('4.4734'),Q('4.5051'),Q(10,3),Q('.713'),Q('10.8692'),Q('11.20559'),Q('.90561'),Q('.93367'))]:
 assert l*Q('3.46435')-u*Q('1.02731')>lower
 assert u*Q('3.46439')-l+(v-w)*Q('.02731')<upper
 assert lower/Q('3.46439')**2>rl and upper/Q('3.46435')**2<rh
print("Directed tests passed")
import numpy as np
from math import isqrt
def primes(bound):
 f=np.ones(bound+1,dtype=bool); f[:2]=False
 for j in range(2,isqrt(bound)+1):
  if f[j]: f[j*j::j]=False
 return list(map(int,np.flatnonzero(f)))
def indicators(X,d,cap=2**20):
 allp=primes(isqrt(X))
 for y in range(X//2+1,X+1,cap):
  m=min(cap,X+1-y); co=np.arange(y,y+m,dtype=np.uint32)
  rank=np.zeros(m,dtype=np.uint8)
  keep=np.ones(m,dtype=bool)
  for p in allp:
   start=(-y)%p
   if p**d<=X:keep[start::p]=False;continue
   keep[(-y)%(p*p)::p*p]=False
   rank[start::p]+=1
   co[start::p]//=p
  rank+=co>1
  yield np.where(keep,rank,0)
def chk(X,d):
 matrix=np.zeros((d,d),dtype=np.int64)
 prev=np.empty(0,dtype=np.uint8)
 for z in indicators(X,d):
  r=np.concatenate([prev,z])
  matrix+=np.bincount(d*r[:-2]+r[2:],minlength=d*d).reshape((d,d))
  prev=r[-2:]
 groups=[[],[1],[2,4],[3]+list(range(5,d))]
 tab=np.array([[int(matrix[g,:][:,f].sum()) for f in groups[1:]] for g in groups[1:]])
 P,A,J=0,1,2
 pos=int(tab[A,A]);neg=int(tab[J,J]+tab[P,J]+tab[J,P])
 t=tab[0,0]
 assert pos-neg-t==tab[A,:].sum()-tab[:,[0,2]].sum()
 print(X,d,pos,neg,t)
for j in (18,20,22,24,26):
 for d in [10,12]:chk(2**j,d)
import random
rng=random.Random(26078)
def test_mark():
 count=0; selected=0
 for j in range(2,8):
  for case in range(2000):
   scale=10**6
   cuts=sorted(rng.sample(range(1,scale-125001*j),j-1))
   e=[125001+b-a for a,b in zip([0]+cuts,cuts+[scale-125001*j])]
   assert sum(e)==scale
   def g(x,y):
    z=Q(max(0,286000-y),144000+x)
    if y<=157000:z+=max(Q(0),1-z-Q(286000-x,144000+y))/2
    return z
   s=sum(max(0,1-sum(g(x,y) for i,y in enumerate(e) if i!=k)) for k,x in enumerate(e) if x<=157000)
   assert 0<=s<=int(j<=4)
   if s>0:selected+=1
   if j>=5:assert sum(max(0,460000-x-y) for i,x in enumerate(e) for y in e[:i])>=600000
   count+=1
 print("mark identities",count,selected)
test_mark()
from math import isqrt, prod, gcd, log
from itertools import combinations
from collections import Counter
from fractions import Fraction as Rat
from random import Random
def primes26(m):
 f=list(range(m+1))
 for i in range(2,isqrt(m)+1):
  if f[i]==i:
   for j in range(i*i,m+1,i):
    if f[j]==j:f[j]=i
 return f
def fac26(n,F):
 while n>1:
  yield F[n];n//=F[n]
def div26(n,F):
 d=[1]
 for p,k in Counter(fac26(n,F)).items():
  d=[x*p**j for x in d for j in range(k+1)]
 return d
def markedtests():
 M=2**17;f=primes26(M)
 def mu(n):
  g=list(fac26(n,f))
  return 0 if len(g)>len(set(g)) else (-1)**len(g)
 def Lp(n):
  g=set(fac26(n,f)); return next(iter(g)) if len(g)==1 else 1
 # Verify signed identity on each prime-log coefficient.
 hit=0
 for n in range(3,2501):
  dd=div26(n,f)
  for u,v in [(4,3),(11,2),(9,13),(15,1)]:
   if n<=v:continue
   terms=Counter()
   for d in dd:
    if d<=u:
     for p in fac26(n//d,f):terms[p]+=mu(d)
     for l in dd:
      if l<=v and n%(d*l)==0 and Lp(l)>1:terms[Lp(l)]-=mu(d)
    elif n//d>v:
     for l in dd:
      if l>v and n%(d*l)==0 and Lp(l)>1:terms[Lp(l)]+=mu(d)
   assert all(terms[p]==int(p==Lp(n)) for p in fac26(n,f))
   hit+=1
 print("Vaughan coefficient checks",hit)
 # Direct factorization versus shifted progression enumeration, toy band.
 def split(n):
  ps=list(fac26(n,f))
  if len(set(ps))!=len(ps) or min(ps)<5 or max(ps)<=13:return None
  low=[p for p in ps if p<=13]
  return prod(low),len(low),len(ps)-len(low),n//prod(low)
 cases={m:split(m) for m in range(M//2+1,M+1)}
 for shift in (-2,2):
  direct,progression=Counter(),Counter()
  for n in cases:
   if cases[n] and cases.get(n+shift):
    a,r,i,h=cases[n]; c,s,j,k=cases[n+shift]
    direct[r,s,i,j]+=1
  for r in range(5):
   for marks in combinations([5,7,11,13],r):
    a=prod(marks)
    for s in range(5):
     for labels in combinations([5,7,11,13],s):
      c=prod(labels)
      if gcd(a,c)>1:continue
      bottom=M//(2*a)+1; top=M//a
      for h in range(bottom+((-shift*pow(a,-1,c)-bottom)%c),top+1,c):
       k=(a*h+shift)//c
       if c*k not in cases or min(h,k)<=1: continue
       hps=list(fac26(h,f));kps=list(fac26(k,f))
       if min(hps+kps)<=13 or len(set(hps))<len(hps) or len(set(kps))<len(kps):continue
       progression[r,s,len(hps),len(kps)]+=1
  assert direct==progression
  print("shift",shift,"tuples",sum(direct.values()),"cells",len(direct),"both marked",sum(v for (r,s,i,j),v in direct.items() if r*s))
 rng=Random(2631);ct=Counter()
 for j in range(1,12):
  for _ in range(1000):
   v=sorted([0]+[rng.randrange(12000-1000*j) for i in range(j-1)]+[12000-1000*j])
   ts=sorted(1000+b-a for a,b in zip(v,v[1:]))
   if sum(ts[:-1])<=2160:ct["long"]+=1;continue
   if j==2 and ts[0]>5760:ct["strip"]+=1;continue
   if j==2:k=ts[0]
   elif any(2040<=p<=5880 for p in ts[:-1]):
    k=next(p for p in ts[:-1] if 2040<=p<=5880)
   else:
    k=0
    for p in ts[:-1]:
     k+=p
     if k>=2040:break
   assert 2040<=k<=5880
   ct["grouped"]+=1
 print(ct)
 assert Rat('3.34073006902243')**2-Rat('3.39678517687229')**2+1>Rat('.6223')
markedtests()
from fractions import Fraction as Fr
from math import comb, gcd,isqrt
from itertools import product
from random import Random
def power_check():
 rng=Random(26139)
 # Exact 1/180-scaled exponents. Group without rounding.
 for N in range(1,21):
  for _ in range(500):
   rest=180;slots=[]
   for j in range(N):
    y=rng.randrange(min(25,rest)+1)
    slots.append(y);rest-=y
   bins=[0,0]
   for v in sorted(slots,reverse=True):bins[bins.index(min(bins))]+=v
   assert max(bins)<=100
 assert Fr(39,50)-Fr(7,9)==Fr(1,450)
 # Order-ten identity as integer coefficients at prime logarithms.
 X=4096;M=2*X;f=list(range(M+1))
 for k in range(2,isqrt(M)+1):
  if f[k]==k:
   for i in range(k*k,M+1,k):f[i]=min(f[i],k)
 def conv(u,v):
  out=[0]*(M+1)
  for i in range(1,M+1):
   if u[i]:
    for j in range(1,M//i+1):out[i*j]+=u[i]*v[j]
  return out
 mu=[0]*(M+1);mu[1]=1
 for i in range(2,M+1):
  if i**10>M:break
  if i//f[i]%f[i]:mu[i]=-mu[i//f[i]]
 logtest=[0]*(M+1);trans=[0]*(M+1)
 for i in range(2,M+1):
  logtest[i]=logtest[i//f[i]]+f[i];j=i
  while j%f[i]==0:j//=f[i]
  if j==1:trans[i]=f[i]
 cur=conv(mu,logtest); step=conv(mu,[1]*(M+1));res=[0]*(M+1)
 for j in range(1,11):
  for i in range(M+1):res[i]+=(-1)**(j+1)*comb(10,j)*cur[i]
  cur=conv(cur,step)
 assert res==trans
 print("HB test, completely additive prime weights 1..",M)
 # Exact moments and sign choices.
 for k in range(4):
  m=7
  coeff=[(rng.randint(-100,100) if 0<i.bit_count()<=k else 0) for i in range(1<<m)]
  values=[sum(x*(-1)**((i&j).bit_count()) for i,x in enumerate(coeff)) for j in range(1<<m)]
  assert sum(values)==0 and sum(x<=0 for x in values)*4*9**k>=len(values)
  assert sum(x**4 for x in values)*len(values)<=9**k*sum(x*x for x in values)**2
 for k in [1,2,3,4]:
  m=3*k; masks=[i for i in range(1<<m) if all(((i>>(j*k))%2**k).bit_count()%2 for j in range(3))]
  assert min(i.bit_count() for i in masks)>=3
  for j in range(1,1<<m):
   if j.bit_count()<k: assert sum((-1)**((i&j).bit_count()) for i in masks)==0
 print("sign projections and fourth moments checked")
def integer_check():
 for e in (12,16,18,20):
  x=2**e
  primes=bytearray([1])*(x+1);primes[:2]=b'\x00\x00'
  for i in range(2,isqrt(x)+1):
   if primes[i]:primes[i*i:x+1:i]=bytes((x-i*i)//i+1)
  for c in [5,12]:
   band=[];rec=Fr(0)
   for p in range(3,x):
    if p**9>x*x and primes[p]:
     band.append(p);rec+=Fr(1,p-1)
     if rec>=Fr(1,c):break
   assert rec-Fr(1,p-1)<Fr(1,c)<=rec
   def G(n):return 1-c*sum(n%p==0 for p in band)
   vals=[0]*5
   for n in range((11*x)//20,(19*x)//20+1):
    w=max(0,16*x*x-25*(4*n-3*x)**2)**44
    g,g2=G(n),G(n+2);p,p2=primes[n],primes[n+2]
    vals[0]+=w*g*g2; vals[1]+=w*g*p2; vals[2]+=w*p*g2; vals[3]+=w*p*p2
    if not p and not p2:vals[4]+=w*g*g2
   assert vals[4]==vals[3]+vals[0]-vals[1]-vals[2]
   print(e,c,band[0],band[-1],max(abs(1-c*i) for i in range(5)),round(vals[4]/(16*x*x)**44,5),round(vals[3]/(16*x*x)**44,5))
power_check()
integer_check()
from fractions import Fraction as R
from math import isqrt
def cal26():
 for e in (12,16,18,20,22):
  x=2**e
  ps=bytearray([1])*(x+1);ps[:2]=b'\x00\x00'
  for i in range(2,isqrt(x)+1):
   if ps[i]:ps[i*i:x+1:i]=bytes((x-i*i)//i+1)
  lo=next(p for p in range(3,x) if ps[p] and p**9>x*x)
  bands=[]
  for j in range(2):
   b=[]
   for p in range(lo,x):
    if ps[p]:
     b.append(p)
     if sum(R(1,a-1) for a in b)>=R(1,10):break
   lo=b[-1]+1; bands.append(b)
  w=[sum(R(1,p-1) for p in b) for b in bands]
  assert not set(bands[0])&set(bands[1])
  M=[b.numerator for b in w];T=[b.denominator for b in w]
  vals=[0]*5; seg=[0]*8
  for n in range((11*x)//20,(19*x)//20+1):
   z=max(0,16*x*x-25*(4*n-3*x)**2)**44
   j1=sum(n%a==0 for a in bands[0]); j2=sum((n+2)%a==0 for a in bands[1])
   pr,qr=ps[n],ps[n+2]
   seg[0]+=z*qr;seg[1]+=z*pr;seg[2]+=z*j1*qr;seg[3]+=z*j2*pr
   if not pr and not qr:
    seg[4]+=z;seg[5]+=z*j1;seg[6]+=z*j2;seg[7]+=z*j1*j2
   g=M[0]-T[0]*sum(n%a==0 for a in bands[0])
   h=M[1]-T[1]*sum((n+2)%a==0 for a in bands[1])
   p,q=M[0]*ps[n],M[1]*ps[n+2]
   vals[0]+=z*g*h;vals[1]+=z*p*h;vals[2]+=z*q*g;vals[3]+=z*p*q
   if p==q==0:vals[4]+=z*g*h
  assert vals[4]==vals[0]-vals[1]-vals[2]+vals[3]
  s=1/sum(R(1,p) for p in bands[0])
  assert seg[3]>0
  t=(seg[0]+seg[1]-s*seg[2])/seg[3]
  scale=(16*x*x)**44
  C=(seg[4]-s*seg[5]-t*seg[6]+s*t*seg[7])/scale
  Tw=R(vals[3],scale*M[0]*M[1])
  assert s*seg[2]+t*seg[3]==seg[0]+seg[1]
  err=abs(C-Tw)
  print(e,float(s),float(t),float(C),float(Tw),float(err),float(err*x**10))
  from math import factorial
  constant=R(4,5)*R(44,43)*R(1,9)*factorial(44)*R(250,157)**44
  bound=constant*(1+abs(s)*sum(p**43 for p in bands[0]))*(1+abs(t)*sum(p**43 for p in bands[1]))/x**43
  assert err<=bound and bound<R(1,10)
  print("rational upper bound",float(bound))
cal26()
def check_cells26():
 from fractions import Fraction as F
 from math import factorial,comb,isqrt
 a=F(1,12)
 f=[a**j/factorial(j) for j in range(5)]
 mass=[sum((-1)**(k-j)*comb(k,j)*f[k] for k in range(j,5)) for j in range(5)]
 assert sum(mass)==1 and min(mass)>0 and sum(j*u for j,u in enumerate(mass))==a
 assert F('.0763')<a-a*a<a-a*a/3<F('.0811')
 assert F('.00057')<a*a/12<a*a/2<F('.00348')
 assert F('.9184')<1-a+a*a/4<1-a+a*a/2<F('.9202')
 for j in range(5):
  second=comb(j,2)
  assert 1-j+F(1,2)*second<=int(j==0)<=1-j+second
  E=comb(j,3)-comb(j,4)
  assert 1-j+second==[1,0,0,1,3][j]
  assert E==int(j==3)+3*int(j==4)
  assert E<=min(F(1,3)*second+int(j==4),F(1,2)*second)
 e=f[3]-f[4];b=1-a+f[2];p=mass[0]
 assert b==F(265,288) and p==b-e
 lo=p*p-e*e;hi=lo+f[2]*(e/3+f[4]/2)
 assert -F(9,10**9)<lo-p*p<hi-p*p<F(104,10**9)
 assert F('1.6929635')<2*lo<2*hi<F('1.6929638')
 print("classical signs enclosure",float(2*lo),float(2*hi))
 for exp in (12,16,18):
  x=2**exp
  prime=bytearray([1])*(x+1);prime[0:2]=bytes(2)
  for r in range(2,isqrt(x)+1):
   if prime[r]: prime[r*r::r]=bytes((x-r*r)//r+1)
  for c in (5,12):
   hits=[0]*(x+1);rec=F(0)
   for r in range(3,x):
    if prime[r] and r**9>x*x:
     for n in range(r,x+1,r):hits[n]+=1
     rec+=F(1,r-1)
     if rec>=F(1,c):break
   for shift in (-2,2):
    mat=[[0]*5 for _ in range(5)]
    PM=[0]*5;GM=[0]*5
    tw=pair=main=0
    for n in range(x//2+3,x-1):
     i,j=hits[n],hits[n+shift];p1,p2=prime[n],prime[n+shift]
     PM[j]+=p1;GM[j]+=1-c*i
     if not(p1 or p2):
      mat[i][j]+=1
      pair+=(1-c*i)*(1-c*j)
      main+=(1-i+comb(i,2))*(1-j+comb(j,2))
     tw+=p1*p2
    cols=[sum((c*i-1)*mat[i][j] for i in range(5)) for j in range(5)]
    assert all(cols[j]==PM[j]-GM[j]-int(j==0)*(tw-sum(prime[n+shift]*(1-c*hits[n]) for n in range(x//2+3,x-1))) for j in range(5))
    assert pair==sum((c*j-1)*cols[j] for j in range(5))
    weights=[1,0,0,1,3]
    assert main==sum(weights[i]*weights[j]*mat[i][j] for i in range(5) for j in range(5))
 print("verified twelve matrices at both orientations")
check_cells26()