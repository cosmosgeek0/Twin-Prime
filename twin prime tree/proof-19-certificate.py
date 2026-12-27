"""Paper 30, equations (410), (421). Integer enclosures, Python 3, no dependencies.
All coefficient bounds are scaled by Q, except gain sums scaled by 1000*Q.
The proof uses the separated levels described in the accompanying review.
"""
from fractions import Fraction as F
Q = 10**12

def ranks(n, m, last, imax):
    # Upper sum for each entire integration interval (subtract two entries
    # of the SAME upper primitive). m/n is the lower cutoff.
    V,b = 35*n//4,35*n//16
    zero=[0]*(V+1)
    prev={}
    R={}
    for j in range(1,last+1):
        new={}
        for i in range(min(j,imax)+1):
            A,D=prev.get(i,zero),prev.get(i-1,zero)
            P=[0]*(V+1)
            for k in range(m*j,V):
                if j==1:
                    t=Q if (i==1)==(k<b) else 0
                else:
                    t=A[max(0,k+1-b)]+D[k+1-m]-D[max(0,k-b)]
                P[k+1]=P[k]+(t+k-1)//k
            R[j,i]=(Q if i==0 else 0) if j==1 else A[V-b]+D[V-m]-D[V-b]
            new[i]=P
        prev=new
    return R

def numerators(n):
    V=35*n//4
    def make(sign):
        h,k,c=[2*Q]*(V+1),[0]*(V+1),[Q]*(V+1)
        for i in range(n,V):
            c[i+1]=c[i]+(c[i-n+sign]+sign*(i-1))//(i+1-sign)
            if i>=2*n:k[i+1]=k[i]+(h[i-n+sign]+sign*(i-n-1))//(i-n+1-sign)
            if i>=3*n:h[i+1]=h[i]+(k[i-n+sign]+sign*(i-n-1))//(i-n+1-sign)
        return h,k,c
    return (*make(0),*make(1))

def gain(r):
    # Three nested cutoffs. Return K gains at each cutoff and H gain at 1.
    w=n//r
    assert n%(2*r)==0
    kgx=[0]*(2*r+1)
    kgt=[0]*(2*r+1)
    gh=0
    S0=21*n//4
    for j in range(r//2,43*r//40):
        l=j*w
        h=(j+1)*w
        for i in range(max(j+1,7*r//4-j),min(7*r//4,7*r//3-j-1)):
            s=(i+j)*w
            e=s+2*w
            b=S0-s
            c=S0-e
            a=min((V+e)//2, V-3*e//2)-e
            d=min((V+s)//2, V-3*s//2)-s
            k=V*kl[a*n//h]//d-(V*ku[(b*n+l-1)//l]+c-1)//c
            den=2*(i+1)*(j+1)
            x=max(k,0)*1000//den
            kgx[i]+=x
            kgt[j]+=x
            if j<r:
                f=V*hl[c*n//h]//b-(V*hu[(d*n+l-1)//l]+a-1)//a
                gh+=(1+(i<r))*(max(f,0)*1000//den)
    return [(sum(kgx[:m])+sum(kgt[:m])) for m in (r,83*r//80,43*r//40)],gh

n=80000
V,B=35*n//4,35*n//16
hl,kl,cl,hu,ku,cu=numerators(n)
gains,gh=gain(8000)
print("Buchstab K and H gains / 10^15",gains,gh,flush=True)
D=21*n//4
log1=[Q]*(3*n+1)
for i in range(n,3*n):
    log1[i+1]=log1[i]+Q//(i+1)
projection=F(0)
prev=0
for j,(m,b,L,d) in enumerate([(n,102,2869564,0),(83*n//80,120,2828574,40204),(43*n//40,137,2782070,79032)]):
    R=V*kl[D*n//m]//D
    I=0
    for i in range(m,B):
        a=max(D,(V+i)//2)-i-1
        e=max(D,(V+i+2)//2)-i
        I+=(V*hu[(e*n+m-1)//m]+2*i*a-1)//(2*i*a)
    missing=sum(V*log1[((V-i-1)*n)//B-n]//(2*(i+1)*(V-i)) for i in range(n,m))
    dp=F(ranks(n,m,4,1)[4,1],2)
    bound=F(R-I,Q)-F(10,3)*dp/Q+F(gains[j],1000*Q)
    print("cutoff, R, I, Dplus, missing, L",F(m,n),R,I,dp,missing,bound,flush=True)
    assert bound>=F(L,10**6) and F(missing,Q)>=F(d,10**6)
    projection+=F(2*(b-prev)*L,10**8)+F((b*b-prev*prev)*d,10**10)
    prev=b
projection-=F(137**2*2114325,10**10)
assert projection==F(39003190067,10**10)
print("lower for F+2.74 tau",projection,flush=True)

R=ranks(40000,40000,8,8)
dm=sum(F((i-2)*x,2*Q) for (j,i),x in R.items() if i>=3)
ex=sum(F((i-3)*(i-4)*x,12*Q) for (j,i),x in R.items() if i>=5 and j!=5)
print("Dminus and E",dm,ex,flush=True)
assert dm<=F(134845561168,Q) and ex<=F(759328308,Q)

def pairgain(r):
    # Positive cells only, with one half for the triangle i=j.
    # Use a constant lower level per box. The paired prefix is also eligible.
    w=n//r
    assert n%(2*r)==0
    cut=7*r//2
    Jlo=[0]*(cut+1)
    Hup=[0]*(7*r)
    for q in range(2*r,cut):
        t=V-q*w
        Jlo[q]=10*V*(cl[t-2*w-n]-cu[(t*n+B-1)//B-n])//(3*t)
    for k in range(2*r,7*r):
        h=k*(w//2)
        Hup[k]=(V*hu[h]+h-2*w-1)//(h-2*w)
    total=0
    for i in range(r,(cut-1)//2+1):
        for j in range(i,min(B//w,cut-i)):
            q=i+j
            k=max(21*r//2,35*r//4+j,min(35*r//4+q,35*r//2-3*(q+2)))-2*q
            diff=Jlo[q]-Hup[k]
            if diff<=0:continue
            f=(2 if q+1==cut else 1)*(2 if i==j else 1)
            total+=diff*1000//(6*(i+1)*(j+1)*f)
    return total

pg=pairgain(4000)
assert pg==62315286894118
ru=(V*hu[D]+D-1)//D
il=0
for i in range(n,B):
    a=max(D,(V+i)//2)-i-1
    b=max(D,(V+i+1)//2)+1-i
    il+=V*kl[a]//(2*(i+1)*b)
U=F(ru-il,Q)+F(10,3)*(dm+ex)-F(pg+gh,1000*Q)
print("R upper, I lower, pair gain / 10^15, U",ru,il,pg,U,float(U))
assert U<F(346692,100000)
assert F(10,3)*U+F(39722,100000)<F(11954,1000)
assert F(10,3)*U+F(8463,100000)<F(11642,1000)

