#set document(title:"Cancellation on composite pairs at distance two",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 46 #h(1fr) #counter(page).display()]
])
#set text(font:"Times New Roman",size:13pt,lang:"en",fill:rgb("#142231"))
#show math.equation: set text(font:"STIX Two Math",size:13pt)
#set par(justify:true,leading:.80em,spacing:1.04em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1em,below:.82em,sticky:true)[#text(size:15pt,weight:"bold",fill:rgb("#152c44"))[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.72em,below:.72em)
#let eq(n,body)=block(width:100%,above:.93em,below:.93em,breakable:false)[#grid(columns:(24pt,1fr,24pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10.5pt)[(#n)])]
#let endproof=h(1fr)+box(stroke:.65pt,width:5.8pt,height:5.8pt,baseline:0pt)
#let ll=math.op("≪")
#let gg=math.op("≫")
#let Sg=math.frak("S")
#let ph=math.phi.alt
#let PP=math.bb("P")
#let ind=math.upright("1")
#let eps=math.epsilon
#let calH=math.cal("H")
#let calB=math.cal("B")
#let calI=math.cal("I")
#let calY=math.cal("Y")
#let calD=math.cal("D")
#let calQ=math.cal("Q")
#let calA=math.cal("A")
#let calE=math.cal("E")
#let calJ=math.cal("J")
#let href(url,words)=text(fill:rgb("#195275"))[#link(url)[#words]]
#align(center)[#text(size:18.4pt,weight:"bold")[Cancellation on composite pairs at distance two]
#v(.32em)
#text(size:10.6pt,fill:rgb("#455c6c"))[Twin Prime Project   ·   Research draft   ·   29 December 2026]]

#let sim=math.op("∼")
#let ZZ=math.bb("Z")
#let EE=math.bb("E")
#let Prob=math.bb("P")
#let calN=math.cal("N")
#let calM=math.cal("M")
#let rad=math.op("rad")
#let limi=math.op("lim inf",limits:true)

#let calT=math.cal("T")
#let calS=math.cal("S")
#let calF=math.cal("F")
#let calP=math.cal("P")
#let calV=math.cal("V")
#let av=math.op("av")
#let lcm=math.op("lcm")
#let gcdop=math.op("gcd")
#let om=math.omega
#let sm=math.op("∼")
#let sq=math.op("sq")

#let calR=math.cal("R")
#let calL=math.cal("L")
#let Eul=math.upright("e")
#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* We isolate two classes of squarefree composites on which the signed divisor weight of [1] equals $+1$ and $-1$, respectively. Each of the four ordered pairs of signs occurs at distance two more often than the scale $X/(log X)^2$ by a factor tending to infinity. We remove all pairs meeting either class from the signed sum with an error of smaller order than that scale. The comparison survives choosing a separate interval for the largest prime at each fixed cofactor. We also prove a cancellation estimate with a specified divisor of the shifted product and independent weights on both factors. This removes a larger region from the signed correlation to arbitrary logarithmic precision.]]

= The question at distance two
Let $X$ tend to infinity. Set $L=log X$, $ell=log L$ and
#eq(1)[$ b=1/2-ell^(-2), quad D=X^b, quad u=L/ell^12, quad z=exp(u). $]
Write $P$ for the prime indicator, $P^-$ and $P^+$ for the least and largest prime factors, with $P^-(1)=infinity$ and $P^+(1)=1$. Put
#eq(2)[$ F(x)=ind_(P^-(x)>z) sum_(d divides x,d<=D) mu(d),
 quad W(x)=-mu^2(x)(1-P(x))F(x). $]
This is the weight $W_2$ of [1, (71)–(73)]. All integers in the correlations lie in $(X,2X]$. Define
#eq(3)[$ J(A,B)=sum_(X<n<=2X-2) A(n)B(n+2), quad T(X)=J(P,P), $]
#eq(4)[$ Sg=2 product_(p>2)(1-1/(p-1)^2), quad Z=Sg X/L^2 . $]
The product is over primes. By [1, Theorem 5], for each fixed $H>0$,
#eq(5)[$ J(W,W)=T(X)+O_H(X L^(-H)). $]

The selection in [5] concerns a divisor cutoff at the midpoint. Here the cutoff is below the midpoint. We first isolate signs by excluding competing divisors. We then remove a larger region, including competing divisors, by a different argument. The resulting comparison at shift two is (84) on page 24.
#pagebreak()
== Main result
*Theorem 1.* There are two explicitly specified sets of integers with indicators $A_+,A_-$, given in Section 2. For $i,j in {+1,-1}$ one has $W=i$ on the support of $A_i$. There is a common number
#eq(6)[$ c_X=ell^(2log 3-2+o(1)) arrow.r infinity $]
such that, with $eta=2^(2 floor(log ell)) ell^(-4)$,
#eq(7)[$ sum_(X<x<=2X) A_i(x)=c_X X/L (1+O(eta)), $]
#eq(8)[$ J(P,A_i), J(A_i,P)=c_X Z (1+O(eta)), $]
#eq(9)[$ J(A_i,A_j)=c_X^2 Z (1+O(eta)). $]
Here and below a formula listing two expressions on the left holds for each. Delete both classes by setting
#eq(10)[$ B=A_+-A_-, quad W^*=W-B . $]
Then
#eq(11)[$ J(W^*,W^*)=T(X)+O(eta c_X^2 Z)
               =T(X)+o(Z/ell^2) . $]

This deletion removes every pair in which either entry belongs to the classes. The four counts in (9) alone concern only the intersection. Equation (8) and a comparison with a prime are needed for pairs with just one selected entry. In fact
#eq(12)[$ J(A_i,W^*), J(W^*,A_i)=c_X Z+O(eta c_X^2 Z). $]
Thus the signed contributions from pairs with exactly one selected position have opposite signs for the two classes, even after all pairs with both positions selected have been removed.

A positive lower bound $J(W^*,W^*)>=Z/ell^2$ on unbounded scales would give infinitely many twin primes. The estimates here identify the part of the original correlation that such a proof may omit.
#pagebreak()
= The two classes
Set
#eq(13)[$ v=L/ell^8, quad Y=exp(v), quad k=2 floor(log ell),
 quad M=exp(L/(100k ell^2)). $]
Let $calT_+$ consist of the squarefree products of exactly $k$ primes in $(Y^Eul,M]$. Let $calT_-$ consist of a member of $calT_+$ times one prime in $(Y,Y^Eul]$. Here $Eul=exp(1)$. For all large $X$,
#eq(14)[$ z^2<Y, quad t<=exp(L/(90ell^2)) quad (t in calT_+ union calT_-). $]

For $i=+1,-1$, let $V_i(x)$ count representations
#eq(15)[$ x=r p t m, quad z<r<=z^2, quad t in calT_i, quad
 D/r<p t<=D, quad P^-(m)>Y, $]
where $r,p$ are primes. For such a representation $r$ is the unique prime through $Y$, occurs once, and $p$ lies in $(X^(0.49),X^(0.5))$. The prime $p$ is determined by $p t$ as its largest factor. We have $V_i(x)<=tau(x)^3$, where $tau$ is the divisor function.

Require $x$ squarefree and require the divisor $p t$ to be the *only* divisor of $x/r$ in $(D/r,D]$. Let $A_i$ indicate that (15) has a representation satisfying both requirements. It is then unique, and the two classes are disjoint. Pairing the divisors in (2) according to whether they contain $r$ gives
#eq(16)[$ W(x)=-sum_(d divides x/r,D/r<d<=D) mu(d)=-mu(p t)=i $]
on the stated support. Set $E_i=V_i-A_i>=0$. We will estimate the excess representations before using the identity (16).
#pagebreak()
== Reciprocal mass
Write $b_t=b-(log t)/L$ and define
#eq(17)[$ c_X=exp(-gamma) u/v sum_(t in calT_+) 1/(t b_t) , $]
where $gamma$ is Euler's constant. Let $V(Y)=product_(p<=Y)(1-1/p)$. For either sign,
#eq(18)[$ V(Y) sum_(r,p,t) 1/(r p t)=c_X/L (1+O(ell^(-8))) , $]
where the sum takes the prime and product ranges in (15).

In fact, for fixed $r,t$ the prime number theorem gives
#eq(19)[$ sum_(D/(r t)<p<=D/t) 1/p=(log r)/(b_t L)(1+O(ell^(-12))) . $]
Use $log r<=2u$ and the classical prime number theorem remainder. Also $sum_(z<r<=z^2)(log r)/r=u+O(1)$. The reciprocal sum on the extra prime of $calT_-$ equals $1+O(1/v)$ and it changes $b_t$ by $O(ell^(-8))$. Mertens' product formula with relative error $O(1/v)$ gives (18).

For the size in (6), write
#eq(20)[$ H_0=sum_(Y^Eul<p<=M) 1/p
 =6log ell-log(100k)-1+O(1/v) . $]
The reciprocal sum over $calT_+$ equals $(1+o(1))H_0^k/(k!)$. Indeed, in the ordered expansion the relative cost of a repeated prime is at most $binom(k,2) sum_(p>Y) p^(-2)/H_0^2$. Since $b_t$ is bounded away from zero, Stirling's formula gives
#eq(21)[$ log c_X=-4log ell + k (1+log (H_0/k))+o(log ell)
 =(2log 3-2+o(1))log ell . $]
The product of $k$ primes is essential for this growth. With $t=1$ alone, the multiplier in (17) would have order $ell^(-4)$.

#pagebreak()
= Progressions with a selected cofactor
For $s=plus.minus 2$ let $I_s$ consist of the integers $x$ for which both $x$ and $x+s$ belong to $(X,2X]$. Use
$ J_s(C,B)=sum_(x in I_s) C(x) B(x+s) . $
The two choices give the two orientations in (3).

We use real weights $C$ on $I_s$ of the following type. Write $x=h q$, with $q=P^+(x)$ prime. Require
#eq(22)[$ X^0.49<h,q<X^0.51, quad P^-(x)>z . $]
For each $h$ the weight as a function of $q$ must be a sum of interval indicators with sum of absolute coefficients at most $L^a tau(h)^a$ for some fixed $a$. All intervals may depend on $h$. The interval representation is on primes $q$, with zero weight outside the required support. We restrict the $q$ sum to primes. We will also allow the separate weight $C=P$.

*Lemma 2.* Put $Q_0=sqrt(X)exp(-L/(3ell^2))$. For every fixed $a_0,H>0$ and all of these weights,
#eq(23)[$ sum_(d<=Q_0,d " odd") tau(d)^(a_0)
 abs(sum_(x in I_s,d divides x+s) C(x) - 1/ph(d) sum_(x in I_s) C(x))
 ll_H X L^(-H) . $]
Constants may also depend on the fixed divisor exponents.

*Proof.* It is enough to prove this without $tau(d)^(a_0)$. In fact, by Cauchy it suffices to bound the sum with twice this exponent and the absolute errors by $X L^(O(1))$. This follows by the divisor moments at $x$ and $x+s$ for the progression counts, and the reciprocal divisor moments for the main terms. The prime case is therefore the ordinary Bombieri–Vinogradov theorem [2].
#pagebreak()
== Proof for products
The correction for removing nonunits in the main term of (23) is at most
#eq(24)[$ L^(O(1)) sum_x abs(C(x)) sum_(p divides x,p>z) 1/p
 ll X L^(O(1))/z . $]
On dyads $h sm M_1$, $q sm M_2$ with $M_1 M_2 asymp X$, expand the discrepancy with the coprime mean using nonprincipal characters of primitive conductor $r$, writing $d=r t$. Work first without the divisor multiplier. For $1<r<=L^J$ use Siegel–Walfisz on each prime interval at fixed $h$. Removing primes dividing $t$ costs $O(L)$ per interval. The interval coefficient bound, the divisor moments in $h$ and the $O(L^(2J))$ characters cost fixed logarithmic powers, as does the sum of $1/ph(t)$.

For $r sm R$ above this range, enlarge the conductor sum to the whole dyad after taking absolute values of the character sums, retaining primitive characters there. Separate the endpoints for $q$ by Perron inversion at half-integers with real part $1/L$ and height $X^5$, as in [1, (97)]. The integral costs $O(L)$ and the error per interval and product is $O(X^(-4))$. The bounded twists from the endpoints are absorbed in the coefficient on $h$. Its squared norm is $O(M_1 L^(O(1)))$ uniformly, even after summing the endpoint coefficients at each $h$ before Cauchy. Coprimality to $t$ can be kept in the two separate factors.

Use $ph(r t)>=ph(r)ph(t)$. The multiplicative large sieve [2] and Cauchy bound the sum at fixed $t$ and conductor dyad by
#eq(25)[$ ll (L^(O(1)))/(R ph(t))
 sqrt((M_1+R^2)(M_2+R^2)M_1 M_2) . $]
After division by $X$, the factors besides logarithms and $1/ph(t)$ are bounded by a constant times $1/R+X^(-0.24)+R/sqrt(X)$. Since $R<=Q_0$, taking $J$ sufficiently large in terms of the requested saving proves (23) after summation. #endproof
#pagebreak()
== Admissible weights and their two comparisons
The functions $V_i,A_i,E_i$ satisfy the hypotheses of Lemma 2. Indeed $p$ in (15) is at least $X^(1/2-O(1/ell^2))$, so the largest prime has this lower bound. Also $m<=X^(1/2+O(1/ell^2))$. Thus (22) holds. For fixed $h$ the least prime $r$ is known, $t$ divides $h$ and either $p=q$ or $p$ divides $h$. The changes in the condition on $p t$ are interval endpoints. The exclusion of repeated prime factors removes at most $tau(h)$ points. In checking uniqueness, every moving comparison has the form
#eq(26)[$ D/r<q d_0<=D, quad d_0 divides h/r . $]
All conditions on the remaining small primes are fixed since $q>Y$. This gives an absolute divisor-power bound on the number of intervals, independently of $k$. One can in addition select any interval of $q$ and any sign independently for each $h$.

*Lemma 3.* With the weights of Lemma 2, for every $H>0$,
#eq(27)[$ J_s(C,W)=J_s(C,P)+O_H(X L^(-H)), $]
#eq(28)[$ J_s(C,V_i)=a_i sum_(x in I_s) C(x)+O_H(X L^(-H)), $]
where
#eq(29)[$ a_i=Sg c_X/L (1+O(ell^(-8))) . $]

*Proof.* Outside nonsquarefree inputs rough through $z$, one has $W=P-F$. The exceptions are $O(X/z)$ in number and are negligible by Cauchy and fixed divisor moments. In (2) one can first restrict the divisors to $P^-(d)>z$. To apply (23) to $F$, exclude primes through $z$ by inclusion and exclusion up to order $floor(ell^2)$. The missed inputs number at most $O(X(C_0 ell)^(floor(ell^2)+1)/(floor(ell^2)+1)!)$ by counting multiples, where $C_0$ is absolute. This again saves arbitrary logarithms after divisor moments.
#pagebreak()
The combined moduli are at most $D z^(floor(ell^2)+1)<Q_0$. Even moduli give zero because $C$ is supported on odd integers. The remaining multiplier in (23) contains
#eq(30)[$ sum_(d<=D,P^-(d)>z) mu(d)/ph(d) ll_H L^(-H) $]
by [1, (79)–(80)] and $d/ph(d)=1+O(L/z)$ on this range. The reciprocal small-prime sum costs only a power of $L$. This proves (27).

For $V_i$, sieve $m$ in (15) through $Y$, again through order $floor(ell^2)$. The modulus is now $r p t e$, where $e$ is a squarefree product of primes through $Y$. A factor $r$ may also occur in $e$. Use the literal product, since $e$ must divide the quotient $m$. Its size is bounded by
#eq(31)[$ D z^2 Y^(floor(ell^2)+1)<Q_0 . $]
A given modulus has at most a fixed divisor power of representations by $r,p,t,e$. The same factorial estimate as above holds for the integer remainder, since an omitted input has more than $floor(ell^2)$ distinct small prime divisors. For the reciprocal remainder use $ph(r p t e)>=ph(r p t)ph(e)$ and the factorial bound with $1/(p'-1)$ at odd primes $p'<=Y$.

Restoring the Euler product, the exact main coefficient is
#eq(32)[$ a_i=sum_(r,p,t) 1/ph(r p t) (1-1/r)
 product_(2<p'<=Y,p'!=r)(1-1/(p'-1)) . $]
At $r$ the reciprocal totient ratio is $1/r$. All primes in $r p t$ exceed $z$, so the total relative correction from replacing $ph(r p t)$ by $r p t$ and reinstating the ordinary odd-prime factor at $r$ is $O(L/z)$. The product over all the odd primes through $Y$ is $Sg V(Y)(1+O(1/Y))$. Use (18) to obtain (29). #endproof

#pagebreak()
= Controlling the other divisors
We now prove
#eq(33)[$ sum_(X<x<=2X) E_i(x) ll eta c_X X/L, quad
 J_s(E_i,P) ll eta c_X Z . $]
First discard nonsquarefree $x$ in (15). Such integers have a square divisor $p'^2$ with $p'>z$. Their total weight is negligible by Cauchy and the divisor moments. All the divisibilities in the following argument can thus be read on squarefree integers.

Fix $r,p,t$ in (15). Suppose there is a second divisor $d$ of $p t m$ in $(D/r,D]$. If it contains $p$, write $d=p t_0 j$ with $t_0 divides t$, $j divides m$. Necessarily $j>1$, since any proper divisor of $t$ is smaller than $t/Y$ and $Y>r$. Consequently
#eq(34)[$ t/(r t_0)<j<=r t/t_0, quad j divides m, quad j>1 . $]
If $d$ omits $p$, write $t m/d=t_0 j$ with $t_0 divides t$ and $j divides m$. Put $E=X/D^2=exp(2L/ell^2)$. Since $t_0 j=x/(r p d)$, the ranges of $p t$ and $d$ give
#eq(35)[$ (E t)/(r t_0)<=j<= (2E r t)/t_0, quad j divides m . $]
Here too $j>1$, since $E>r$. In either case $P^-(j)>Y$.

Each interval has endpoint ratio at most $2r^2$. For any such interval $calI$ we have
#eq(36)[$ sum_(j in calI,j>1,P^-(j)>Y) 1/j ll u/v . $]
Indeed only $j>Y$ contribute, and on each dyad above $Y$ the upper sieve bounds the rough count by a constant times the dyad length divided by $v$. One can sieve through the smaller of $Y$ and the fourth root of the dyad length. There are $O(u)$ dyads.
#pagebreak()
== The two upper sieves
For each $j$ write $x=N a$ with $N=r p t j$. Equations (14), (34) and (35) give $N<=X^(1/2+O(1/ell^2))$. Thus $a$ ranges over an interval of length comparable to $X/N>=X^0.48$. The two upper bounds we need are
#eq(37)[$ sum_(a,P^-(a)>Y) 1 ll X/(N v), quad
 sum_(a,P^-(a)>Y) P(N a+s) ll X/(N v L) . $]
In each sum keep $X<N a<=2X$. For the second, apply the upper-bound sieve [3] to $a$ through $Y$ and $N a+s$ through $X^(1/20)$. At odd primes not dividing $N$ the forbidden classes are distinct when both tests apply. At primes dividing $N$ the second condition is automatic. Since all factors of $N$ exceed $z$, the resulting correction is $1+O(L/z)$. Two contributes a bounded factor. One may take sieve level $X^(1/4)$, with the total rounding cost $O(X^(1/4)L^(O(1)))$. The first bound follows from the same sieve with just one form.

Sum (37) using (36). The number of choices for $t_0$ is at most $2^(k+1)$, so the loss relative to the unrestricted main scale is
#eq(38)[$ O(2^(k+1) u/v)=O(eta) . $]
Using (18) gives (33).

For the count of representations before imposing uniqueness, ordinary counting on $m$ with the truncation in (31) yields
#eq(39)[$ sum_(X<x<=2X) V_i(x)=X V(Y) sum_(r,p,t) 1/(r p t)
 + O_H(X L^(-H)). $]
Indeed the rounding costs at most a divisor power summed through $Q_0$. The small-divisor remainder is estimated as in Lemma 3. Equations (18), (33) and (39) prove (7). Take $C=P$ in (28), use the prime number theorem with relative error $O(1/L)$, and subtract the second estimate in (33) in the appropriate orientation. This proves (8).
#pagebreak()
= Removing all pairs meeting a class
The collision estimate at two positions can be obtained by a cofactor comparison on the side containing the collision. In particular it is unnecessary to count a simultaneous congruence with three imposed divisors by rounding.

Since $0<=A_i<=V_i$ and $E_i$ is allowed in Lemma 3, reversing the orientation gives
#eq(40)[$ 0<=J_s(A_i,E_j)<=J_(-s)(E_j,V_i)
 ll eta c_X^2 Z . $]
Use (28) with $C=A_i$ and subtract (40). The result is
#eq(41)[$ J_s(A_i,A_j)=c_X^2 Z (1+O(eta)) . $]
This proves (9). By (27) and (8),
#eq(42)[$ J_s(A_i,W)=c_X Z+O(eta c_X Z) . $]
It follows that $J_s(B,W)=O(eta c_X Z)$ and $J_s(A_i,B)=O(eta c_X^2 Z)$. Equations (10) and (42) give (12). On expanding (10) at both positions, (5) gives (11), since
#eq(43)[$ eta c_X^2=ell^(2log 2+4log 3-8+o(1))=o(ell^(-2)) . $]
This finishes the proof of Theorem 1. #endproof

In particular it would be misleading to infer a positive total from either of the same-sign cases in (9), even on the original integers. One has
#eq(44)[$ J(abs(B),abs(B))=(4+o(1))c_X^2 Z, quad
 abs(J(B,B)) ll eta c_X^2 Z . $]
The two classes alone give more than the scale $Z$ in absolute value. The mixed terms in (42) explain why deleting both whole classes is permissible.
#pagebreak()
== A conditional form
Given $i,s$ and $h$, take the primes $q$ with $q=P^+(h q)$, $h q in I_s$, $A_i(h q)=1$. For an interval $I$ let $N_h(I)$ count these primes in $I$, and write
#eq(45)[$ Sigma_h(C;I)=sum_(q in I)^* C(h q+s) , $]
where the star imposes the three restrictions above. The interval may vary with $h$.

*Corollary 4.* For either class $j$ and any fixed $H>0$,
#eq(46)[$ sum_h sup_I abs(Sigma_h(W-P;I)) ll_H X L^(-H) , $]
#eq(47)[$ sum_h sup_I abs(Sigma_h(A_j;I)-a_j N_h(I)) ll eta c_X^2 Z , $]
#eq(48)[$ sum_h sup_I abs(Sigma_h(W^*-P;I)) ll eta c_X^2 Z . $]

*Proof.* Choose an interval for each $h$ attaining the supremum, and multiply its indicator by the sign of the sum at that $h$. Only finitely many selections of primes are possible at a fixed $X$. By (26) the resulting coefficient at $h q$ multiplied by $A_i(h q)$ is admissible for (27) and (28). This proves (46) and the corresponding estimate with $V_j$ in (47) to arbitrary logarithmic precision. The additional cost for $A_j$ is at most $J_s(A_i,E_j)$ by nonnegativity, giving (47) by (40). Finally $a_+-a_-=O(c_X ell^(-8)/L)$ by (29). Subtract the two estimates (47), use (7), and apply (46) to obtain (48). #endproof

In (48) the variable $q$ is still averaged. For a single value of $h$ the displayed total error can exceed the entire count. In particular this result cannot be used to recover a twin by putting $h=1$.

#pagebreak()
= Cancellation with a specified divisor
We return to the full $W$. Suppose a divisor of one endpoint is specified and the other is written as a product. We allow both vertex weights to depend on the divisor. This permits absolute values before summing over the divisors.

Write $n sm N$ for $N<n<=2N$ and similarly for $m sm M_0$. Suppose $N M_0 asymp X$ and $N<=M_0$. Write
#eq(49)[$ theta=(log N)/L, quad A=X^alpha, quad
 0<alpha<=theta-1/(10ell^2) . $]
Use the $D,b,z$ of (1). We consider either of the ranges
#eq(50)[$ alpha+b<=1/2-1/(10ell^2), $]
#eq(51)[$ theta<=theta_0 quad "for a fixed" theta_0<1/106 . $]

*Theorem 5.* For $s=plus.minus 2$, under (49) and either (50) or (51), there is a $c>0$ such that
#eq(52)[$ sum_(1<a<=A) sup_(xi,chi)
 abs(sum_(n sm N,m sm M_0,a divides n m+s) xi(n)chi(m)W(n m+s))
 ll X exp(-c ell^10). $]
The supremum is over complex functions of modulus at most one. The proof permits the cutoff $X<n m+s<=2X$ as an additional restriction. In applying (2) on a whole box we use the same parameters throughout, extending the formula to arguments comparable to $X$.

In (51) the product $a D$ may exceed $sqrt(X)$ by a fixed power. The proof in this range retains the frequency as a third variable in the estimate of Bettin and Chandee [4]. Unlike the average in [1, (11)], this application fixes the first modulus before Cauchy's inequality.
#pagebreak()
== Separating the specified divisor
Put $x=n m+s$. Restrict both vertices to odd integers since $x$ must be odd. Only $P^-(a)>z$ and squarefree $a$ matter. A prime $x$ cannot contribute. Thus use $-F$ in place of $W$, discarding squareful rough $x$ at total cost $O(X L^(O(1))/sqrt(z))$. This follows from Cauchy and the divisor moments at $x$ and $x-s$, allowing also the number of divisors $a$. Keep only rough $d$ in the sum defining $F$. Sieve the odd primes through $z$ by Bonferroni at order $m_0=floor(ell^10/50)$, with small divisor $e$. The factorial argument of Lemma 3 saves $exp(-c ell^10)$ even after all fixed divisor moments.

For fixed squarefree $a$ with $P^-(a)>z$, write $d=f j$ with $f divides a$, $(j,a)=1$. The sign separates and $j<=D/f$. With $q=a e$, the centered comparison on an individual term is
#eq(53)[$ ind_(q j divides x)-1/j ind_(q divides x). $]
Its subtracted term has total negligible contribution because, uniformly in $a,f$,
#eq(54)[$ sum_(j<=D/f,P^-(j)>z,(j,a)=1) mu(j)/j ll exp(-c ell^10). $]
Indeed $D/f>X^(2/5)$ in both ranges. In the convolution proof of [1, (79)–(80)] add the prime factors of $a$ to the smooth support. At the Rankin exponent $1/log z$ their Euler factors have product $1+o(1)$ since they exceed $z$ and there are $O(L)$ of them. This proves (54). The count of $q divides x$ is $O(X/q)$ since
#eq(55)[$ q<=A exp(L/(50ell^2))<=N exp(-0.08 L/ell^2) . $]
Sum the absolute reciprocal factors over $a,e$ and the choices $f divides a$ at cost $L^(O(1))$.

For (53) insert $(n,j)=1$ in the second indicator. The first already requires it. For each $n$ the reciprocal sum on the discarded $j$ is $O(L^2/z)$, by exposing a prime divisor of $n$ above $z$. This gives the requisite error after summing $m$ and using (55).
#pagebreak()
== The large sieve in range (50)
For fixed $a,f$ keep the sums over $e,j$ together. For $(n,q j)=1$ expand the congruence by additive characters in $m$, collecting each frequency by its reduced denominator $r$. The denominators dividing $q$ give exactly the subtracted term of (53). All remaining denominators satisfy
#eq(56)[$ r<=sqrt(X) exp(-0.08 L/ell^2), quad
 g=(r,a), quad r/g>z . $]
Indeed $r$ must contain a factor of $j$, whose primes are coprime to $a e$.

On a dyad $r sm R$ with the indicated $g$ fixed, the sum of absolute coefficient weights at each $r$ is bounded by
#eq(57)[$ sum_(e,j,r divides a e j) 1/(a e j) ll L g/(a r) . $]
The product $e j$ determines the two factors and is a multiple of $r/g$. For fixed $e,j$, the squared norm over the numerators modulo $r$ of the sum over $n$ with its inverse phase is $O(N(N+R))$ by orthogonality, as inversion permutes the units and $s$ is invertible. The triangle inequality, (57) and the $O(R/g)$ denominators give squared coefficient mass
#eq(58)[$ ll L^2 g/(a^2 R) N(N+R) . $]
Two distinct reduced fractions with denominator divisible by $g$ are separated modulo one by at least $g/(4R^2)$. The numerator of their difference, even after subtracting an integer, is divisible by $g$. The additive large sieve [2] in $m$ and Cauchy therefore bound this dyad by
#eq(59)[$ ll (X L)/a sqrt(g/R+g/N+R/M_0+R^2/X) . $]
Every term in the radical gives the saving by (49) and (56). Summing over dyads, $g,f divides a$ and $a$ costs fixed logarithmic powers after the factor $1/a$. This proves (52) in the first range.

#pagebreak()
= A fixed modulus in range (51)
Fix $a,e,f$ and put $j sm R$, allowing a clipped dyad. Denote its coefficient by $rho_j$, which has modulus at most one and vanishes unless $P^-(j)>z$. For convenience put $a_0=-s$. We seek a saving $exp(-c ell^10)$ relative to $X/q$ in the sum of (53) with both vertex weights and the coefficients $rho_j$.

Apply Cauchy in $m$. In the new nonnegative square majorize the interval by $Psi(m/M_0)$, where $Psi$ is nonnegative and Schwartz, at least one on $[1,2]$, with compactly supported Fourier transform. Use the construction of [1, Section 2]. The factor outside the square in the squared bound is $O(M_0)$. It suffices to save the stated exponential, with a possibly different constant, relative to $M_0 N^2/q^2$ in
#eq(60)[$ sum_(m in ZZ) Psi(m/M_0) abs(sum_(n sm N,j sm R,(n,q j)=1)
 xi(n)rho_j (ind_(q j divides n m-a_0)-1/j ind_(q divides n m-a_0)))^2 . $]

For equal $n$ in the two copies, keep $q divides n m-a_0$. On $abs(m)<=X^3$ the number of eligible $j$ dividing $n m-a_0$ is at most $exp(O(ell^12))$ since their primes exceed $z$. The argument is nonzero because $n>2$. The tail is negligible by rapid decay. Thus the diagonal costs at most
#eq(61)[$ ll exp(O(ell^12)) N M_0/q , $]
which suffices by (55).

For distinct $n_1,n_2$ one must have $q divides n_1-n_2$. Put $g=(j_1,j_2)$ and $j_i=g d_i$. The two full congruences are compatible precisely when $q g divides n_1-n_2$. Their simultaneous modulus is $D_0=q g d_1 d_2$.
#pagebreak()
== Frequencies after Poisson summation
The three terms involving at least one short congruence have moduli at most $2q R$, smaller than $M_0$ by a fixed power under (51). In these terms Poisson summation retains only frequency zero. In the four terms together the zero frequency is
#eq(62)[$ (M_0 hat(Psi)(0))/(q j_1 j_2)
 (g ind_(q g divides n_1-n_2)-1) $]
for the pairs already satisfying $q divides n_1-n_2$. It vanishes for $g=1$. For $g>1$ there are $O(N^2/(q g))$ distinct pairs in the first term and $O(N^2/q)$ in the second. The sum of $1/(j_1 j_2)$ on pairs sharing a prime is $O(1/z)$ by exposing that prime on the dyads. This gives the required saving.

Write $e(t)=exp(2pi i t)$ in phases and $e_d(t)=e(t/d)$. At nonzero frequencies $h$ the terms from the two full congruences are
#eq(63)[$ M_0/D_0 hat(Psi)(h M_0/D_0) e_(D_0)(h m_*) ,
 quad 0<abs(h) ll H_0:=(q R^2)/(g M_0) , $]
where $m_*$ is their common solution. We need only $H_0 gg 1$. Fix $n_1,n_2,g$, put $B_0=(n_1,n_2)$ and write
#eq(64)[$ n_1=B_0 x, quad n_2=B_0 y, quad x-y=q g f_0 . $]
Here $f_0$ is a nonzero integer because $(B_0,q g)=1$. Split $B_0=B_1 B_2$ by putting into $B_1$ all prime powers in $B_0$ supported on primes dividing $x$. The two integers
#eq(65)[$ U=B_1 x d_2, quad V_1=B_2 y d_1 $]
are coprime by $(x,y)=(d_1,d_2)=1$ and $(n_i,j_i)=1$.
#pagebreak()
== Using all frequencies together
The exact inverse formula [1, (23)] gives
#eq(66)[$ e_(D_0)(h m_*)=e((a_0 h)/(n_1 D_0))
 e_U(a_0 h f_0 overline(V_1)) $]
$ times e_(B_1)(-a_0 h overline(q g d_2 V_1))
 e_(B_2)(-a_0 h overline(q g d_1 U)) . $
The inverses are taken in their displayed moduli and a factor of modulus one is one. The argument of the first exponential is $O(1/(N M_0))$. Its removal costs $O(N^2 R^2/(q N M_0))$ in total since each pair of $j$'s determines $g$ and $M_0/D_0$ absorbs the number of frequencies. This is negligible compared with $M_0 N^2/q^2$.

Fix residues of $d_1,d_2$ modulo $B_0$ coprime to $B_0$. The last two phases in (66) are now weights on $h$. The restrictions $(n_i,d_i)=1$ can be kept separately, and $(U,V_1)=1$ imposes the remaining mutual coprimality. In (63), after removing $1/H_0$, the smooth part separates in $h/H_0,g d_1/R,g d_2/R$ at bounded absolute Fourier cost. This follows by smooth extension on the compact ranges and integration by parts, as for [1, (24)].

Use Bettin and Chandee [4, Theorem 1] on dyads of $U,V_1,abs(h)$ of respective sizes $U_1,U_2,H_1$. Besides the three coefficient norms and $X^(o(1))$, their bound is
#eq(67)[$ (1+(abs(a_0 f_0)H_1)/(U_1 U_2))^(1/2)
 ((H_1 U_1 U_2)^(7/20)(U_1+U_2)^(1/4) $]
$ + (H_1 U_1 U_2)^(3/8)(H_1 U_1+H_1 U_2)^(1/8)) . $
The leading factor is bounded. Indeed $U_1 U_2 asymp N^2 R^2/(B_0 g^2)$ and $abs(f_0) ll N/(B_0 q g)$, so the ratio is $O(1/X)$.
#pagebreak()
== Summing the fixed parameters
Each $d_i$ gives just one value of its long variable in (65). Summing its coefficient norm over the $B_0$ residue classes costs $O(sqrt(B_0 R/g))$ by Cauchy. The frequency norm is $O(sqrt(H_1))$. Use $U_i ll N R/g$, $H_1 ll H_0$, and the smooth factor $1/H_0$. Sum the dyads in (67) by geometric series. At fixed $n_1,n_2,g$ this gives
#eq(68)[$ ll X^(o(1)) (B_0 R)/g
 ((N R/g)^(19/20) H_0^(-3/20)+(N R/g)^(7/8)) . $]

For fixed $B_0$ there are $O(N^2/(q B_0^2))$ distinct pairs, since $x-y$ is a nonzero multiple of $q$. For each pair $g$ divides $(n_1-n_2)/q$ and has $X^(o(1))$ choices. Substitute $H_0$ in (68), discard saving powers of $g$, and sum reciprocally on $B_0$. Relative to $M_0 N^2/q^2$ the result is
#eq(69)[$ ll X^(o(1)) ((q^(17/20)N^(36/20)R^(33/20))/X^(17/20)
 + (q N^(15/8) R^(15/8))/X) . $]
Since $q<=N$ and $R<=sqrt(X)$, the exponent of the first term is at most $(53theta-1/2)/20$. The second exponent is at most $(23theta-1/2)/8$. Both are strictly negative with fixed slack under (51). This completes the estimate for (60).

Here $X^(o(1))$ in the use of [4] allows arbitrarily small fixed power losses, chosen below the slack just obtained. After taking square roots, sum $1/q$ over $a,e$ and the choices $f divides a$ at logarithmic cost. The optional product restriction in (52) is an interval in $m$ for each $n$. Fourier expansion on a cyclic group of order $ceil(10X)$ separates the variables with $O(L)$ loss by the geometric sum bound. This proves Theorem 5. #endproof

#pagebreak()
= Removing pairs according to the factors on both sides
Let $C(x)$ be the largest divisor of $x$ supported on primes at most $X^(1/200)$. Use $H(y)$ for the part of $y$ supported on primes through $Y_0=X^(1/ell)$. In the rest of the paper write $B_0$ for a fixed positive error exponent. Consider the directed selection
#eq(70)[$ C(x)>X^(1/500), quad H(y)>1, quad y=x+s, quad x in I_s . $]
For squarefree selected $x$, multiply its primes in increasing order up to and including the first one taking the product above $X^(1/500)$. Denote that product by $n(x)$ and put $m(x)=x/n(x)$.

*Theorem 6.* Uniformly in the two shifts,
#eq(71)[$ sum_(h>1) sup_(xi,chi)
 abs(sum_(x in I_s,C(x)>X^(1/500),H(x+s)=h)
 xi(n(x))chi(m(x)) W(x) W(x+s))
 ll_(B_0) X L^(-B_0) . $]
In this display the three conditions below the inner sum are simultaneous. Only squarefree $x$ contribute. Both functions in the supremum are bounded in modulus by one and can be chosen independently for each $h$.

In particular, with $s=2$, define
#eq(72)[$ calR(X)=sum_(X<x<=2X-2, C(x)<=X^(1/500) " or " H(x+2)=1)
 W(x)W(x+2) . $]
Then for every fixed $B_0>0$,
#eq(73)[$ calR(X)=T(X)+O_(B_0)(X L^(-B_0)) . $]
The surviving condition is a union, counted once. Equation (73) follows from (5) and (71). The direction in (70) is fixed. Section 8.4 adds a disjoint part of the reverse direction.
#pagebreak()
== Proof of Theorem 6
The product decomposition $x=n m$ is unique under the conditions
#eq(74)[$ X^0.002<n<=X^0.007, quad P^+(n)<=X^0.005, quad
 n/P^+(n)<=X^0.002, quad P^+(n)<P^-(m) . $]
Require $n,m$ squarefree and $P^-(n)>z$ as well. The two ranges $x in I_s$ and (74) can be partitioned into $O(L)$ dyadic boxes with clipping at endpoints, with scales as in Theorem 5. The last prime dividing $n$ is the first one at which the cutoff is crossed.

First discard $h>X^0.0004$. Whenever $W(y)!=0$ all primes counted by $H(y)$ exceed $z$. Put $t=(log ell)/(2log Y_0)$. By counting multiples of squarefree $h$ and using Rankin's inequality, the number of discarded $y$ is at most
#eq(75)[$ 2X exp(-0.0004 L t) product_(z<p<=Y_0)(1+p^(-1+t))
 ll X exp(-c ell log ell) . $]
Indeed $p^t<=sqrt(ell)$ and $sum_(z<p<=Y_0) 1/p ll log ell$. The loss from the two divisor weights is harmless by Cauchy and the fourth moments. This also works when the choices in (71) depend on $h$.

For retained $h$ use only squarefree products of primes in $(z,Y_0]$ and impose $h divides y$. Test that $y/h$ has no prime in $(z,Y_0]$ by Bonferroni through order $j_0=floor(0.0004ell)$. A term indexed by the product $e$ of the chosen primes gives the mark
#eq(76)[$ a=h e, quad 1<a<=X^0.0008 . $]
We omit primes of $h$ in the exclusion since $W(y)$ already enforces squarefreeness. The error is supported on integers divisible by at least $j_0+1$ distinct primes in this range. The same factorial argument as in Lemma 3 bounds their number by $O(X exp(-c ell log ell))$. The multiplicities of $h,e$ and the input weights cost only fixed divisor powers.
#pagebreak()
== Separating the first weight
For a given $a$ there are at most $tau(a)$ choices of $h$. We can restrict to
#eq(77)[$ tau(a),tau(n),tau(m)<=exp(ell^2) . $]
Indeed $a divides y$, $n,m divides x$. The terms removed after the expansion are bounded in aggregate by fixed divisor powers at $x,y$. On the discarded set multiply this bound by $(tau(x)+tau(y)) exp(-ell^2)$ and use the divisor moments.

The order test $P^+(n)<P^-(m)$ has a separated expansion with coefficient norm $O(L)$. Use the discrete Fourier series of the sign interval for the difference of the two integers on a cyclic group of order $ceil(10X)$. The restriction on the product $x$ is treated by the interval argument following (69). The other conditions of (74) and squarefreeness of the separate factors are already separated. On their common support
#eq(78)[$ W(n m)=-sum_(d divides n,f divides m,d f<=D) mu(d)mu(f) , $]
since both factors exceed one. To separate $d f<=D$ put $D'=floor(D)+1/2$ and use the integer comparison
#eq(79)[$ floor(X^3 log d)+floor(X^3 log f)<=floor(X^3 log D') . $]
This is exact for large $X$, since the distance of the integer $d f$ from $D'$ is at least $1/2$ and $d f<=2X$. The same argument holds on the enclosing boxes, where $d f ll X$. Fourier expansion on a cyclic group of order $ceil(100 X^3 L)$ costs $O(L)$ in absolute coefficient sum. The resulting separate divisor sums have modulus at most $tau(n)$ and $tau(m)$.

In (52) we can now take $alpha=0.0008$ and $theta_0=0.008$. The dyadic endpoints change the exponents of the bounds for $n$ by $O(1/L)$, leaving ample room in (49). All multiplicities, separated norms and dyads together cost at most $exp(O(ell^2))$ by (77), absorbed by (52). Including the errors from (75)–(77) proves (71). #endproof
#pagebreak()
== The selected pairs have both signs in abundance
*Proposition 7.* For each $i,j in {+1,-1}$, at least a constant times $c_X^2 Z$ pairs with $A_i(x)A_j(x+s)=1$ meet (70). In particular (71) removes both signs in quantities exceeding every fixed multiple of $Z$ for all sufficiently large $X$.

*Proof.* Impose one further restriction on $x$ from (15). Require its remaining cofactor $m$ there to have some prime divisor in
#eq(80)[$ (X^0.003,X^0.004] . $]
For large $X$ these primes exceed $M$ and are smaller than $p$. The condition is equivalent to the presence of such a prime in $x$. Let $A_i'$ denote the restricted indicator. It satisfies Lemma 2, since the additional prime must divide $h$ in (22).

To bound its mass from below, count representations before uniqueness with a prime in (80) distinguished. Apply the proof of (39) to the remaining variable after extracting this extra prime. The rounding error is still negligible, the largest modulus now being at most $Q_0 X^0.004$. The main term in (39) is multiplied by a reciprocal prime sum tending to $log(4/3)$. Each representation is counted at most $334$ times, and (33) costs a vanishing proportion. Consequently $sum_x A_i'(x) gg c_X X/L$.

By (28) we have $J_s(A_i',V_j) gg c_X^2 Z$, and (40) covers the cost of replacing $V_j$ by $A_j$. The prime in (80) ensures the first condition of (70). The prime $r$ at the other entry ensures the second, since $z^2<Y_0$. This proves the proposition. #endproof

Theorem 6 excludes the contribution of the full region (70) at arbitrary logarithmic precision. Proposition 7 shows that this cannot be explained by a shortage of one sign there. The proof relies on separate weights after specifying the divisor and retains the exact shift throughout.

#pagebreak()
== A smaller remaining set
The cutoff $1/500$ in (70) can tend slowly to zero. Put
#eq(81)[$ beta=min(1/500,1/sqrt(log ell)), quad T_0=X^beta . $]
Replace $X^(1/500)$ by $T_0$ in the selection and in the rule for $n(x)$. In the proof use $X^(beta/5)$ in (75), $floor(beta ell/5)$ for the truncation order in (76), and $alpha=2beta/5$ in (52). The two tails now save $exp(-c beta ell log ell)$, still smaller than every fixed power of $1/L$. We have $theta>=beta-O(1/L)$ and $theta<=0.007+O(1/L)$, so both (49) and (51) apply. This proves (71) with the new selection.

There is also a disjoint reverse deletion. Keep $x$ as the smaller integer and put $y=x+2$. Remove the following two regions,
#eq(82)[$ C(x)>T_0, quad H(y)>1 , $]
#eq(83)[$ C(y)>T_0, quad H(x)>1, quad H(y)=1 . $]
For (83) use the reversed version of (71). The extra condition $H(y)=1$ splits into the two tests $H(n(y))=1$ and $H(m(y))=1$. The regions are disjoint by their conditions on $H(y)$. Thus with $calL$ the complement of their union in the pair interval,
#eq(84)[$ sum_((x,y) in calL) W(x)W(y)=T(X)+O_(B_0)(X L^(-B_0)). $]
The classes in Proposition 7 with condition (80) on the smaller entry are still removed.

Every remaining pair has either $H(x)=H(y)=1$ or at least one entry whose part through $X^(1/200)$ is at most $X^beta$. In the second case that entry is a product of a factor at most $X^beta$ and at most 200 larger primes, for large $X$. This is a description of a containing set. Equation (84) uses the exact complement in (82)–(83).
#pagebreak()
= The remaining signed comparison
Let $Q_+(X)$ be the sum of $abs(W(x)W(y))$ on the remaining pairs with like nonzero signs and $Q_-(X)$ the same sum on pairs with opposite signs. In particular, all inputs contributing to either quantity are squarefree composites. Both signs refer to the exact divisor sum in (2). Equation (84) says
#eq(85)[$ Q_+(X)-Q_-(X)=T(X)+O_(B_0)(X L^(-B_0)) . $]
If there is a last twin pair then for every fixed $B_0>0$ this difference is $O_(B_0)(X L^(-B_0))$ for all large $X$. It would therefore suffice to obtain, for one fixed $B_1>0$ and arbitrarily large $X$,
#eq(86)[$ Q_+(X)-Q_-(X)>=X L^(-B_1) . $]
Take $B_0>B_1$ in (85). This would give a lower bound for $T(X)$ along that sequence, stronger than the infinitude sought. No estimate here establishes (86).

A limitation of the method can be seen in (53). The short divisor argument uses a specified $a>1$. This makes the corresponding input composite before any averaging and allows the replacement by $-F$. For $a=1$ the missed term is exactly the prime indicator, and its correlation cannot be discarded. Nor does (71) estimate the case $H(y)=1$ by itself.

#v(.3em)
#heading(numbering:none)[References]
#set text(size:10.8pt)
\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/45746d37b2b5172e77cf493ff44d7c4a0a0216b9/45-composite-completions.pdf","Composite completions of prime grids"). Working paper 45 (2026), Sections 2–3 and 9–10.

\[2\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015). See also #href("https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/","Notes 2") for Siegel–Walfisz and the prime number theorem.

\[3\] K. Ford. #href("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes (2023), upper-bound sieves.

\[4\] S. Bettin and V. Chandee. #href("https://arxiv.org/pdf/1502.00769#page=2","Trilinear forms with Kloosterman fractions"). Theorem 1.

\[5\] Twin Prime Project. Signs of midpoint divisor sums at distance two. Working paper 13 (2026), Sections 1 and 8.

#v(.4em)
#text(fill:rgb("#496075"),size:9.7pt)[This research draft was prepared with OpenAI Codex. It has not received independent peer review.]
