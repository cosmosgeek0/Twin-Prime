"""Check Paper 33 by elimination and independently by descending labels.
Python 3.10+, standard library. These finite checks do not verify a limit.
"""
from math import isqrt
from collections import Counter
def trial(X):
    y=1
    while (y+5)**3<=X*X: y+=6
    assert (y-1)**3<=X**2<(y+5)**3 and y*y>6*X+1
    top=6*X+1
    spf=list(range(top+1))
    for q in range(isqrt(top),1,-1):spf[q*q::q]=[q]*((top-q*q)//q+1)
    ps=[p for p in range(5,y+1) if spf[p]==p]
    def factors(a):
        b=Counter()
        while a>1:
            p=spf[a]
            b[p]+=1
            a//=p
        return b
    def add(x,z,mul):
        for k,c in z.items():
            x[k]=(x.get(k,0)+c*mul)%3
            if not x[k]: del x[k]
    def mate(p):
        return p+(2 if p%6==5 else -2)
    def reduce3(row,pivots):
        while row:
            v=max(row)
            if v not in pivots:break
            add(row,pivots[v],-row[v])
        return row
    H={}
    for p in ps[::-1]:
        row={p:1}
        add(row,factors(mate(p)),-1)
        row=reduce3(row,H)
        if row:
            v=max(row)
            H[v]={q:row[q]*row[v]%3 for q in row}
    V={}
    for p in ps:
        u=mate(p)
        if spf[u]==u:V[p]={min(p,u):1}
        else:
            assert u<=y and max(factors(u))<p
            V[p]={}
            for q,c in factors(u).items():add(V[p],V[q],c)
    pairs=sum(1 for p in ps if p%6==5 and spf[p+2]==p+2)
    assert len(ps)-len(H)==pairs
    both=hits=c0=0
    for m in range(isqrt(isqrt(X**3))+1,X+1):
        a,b=6*m-1,6*m+1
        row={}
        add(row,factors(b),1); add(row,factors(a),-1)
        represented=not reduce3(row,H)
        smooth=all(max(factors(t))<=y for t in (a,b))
        if smooth:
            both+=1
            assert spf[a]<a and spf[b]<b
            delta={}
            for number,sign in [(b,1),(a,-1)]:
                for q,c in factors(number).items():add(delta,V[q],c*sign)
            assert represented==(not delta)
        else:assert not represented
        hits+=represented
        c0+=1
    stats=(X,y,len(H),pairs,c0,both,hits)
    print('X,y,rank,nullity,interval,smooth,cube hits',X,y,len(H),pairs,c0,both,hits)
    return stats

for expected in ((1024,97,16,7,843,37,1), (4096,253,36,16,3584,298,12),
                 (16384,643,87,28,14936,1648,30), (65536,1621,204,51,61440,8346,123)):
    result=trial(expected[0])
    assert result==expected
