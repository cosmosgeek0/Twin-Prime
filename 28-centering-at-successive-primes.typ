#set document(title:"Centering at successive prime factors", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:24))
#set page(width:595.28pt,height:775pt,margin:(x:73pt,top:67pt,bottom:68pt))
#set text(font:"Times New Roman",size:13.2pt,lang:"en",fill:rgb("#151b26"),hyphenate:true)
#show math.equation: set text(font:"STIX Two Math",size:13.1pt)
#set par(justify:true,leading:.80em,spacing:1.14em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1.10em,below:.92em,sticky:true)[#text(size:16pt,weight:"bold")[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show heading.where(level:2): it=>block(above:1.05em,below:.75em,sticky:true)[#text(size:13pt,weight:"bold")[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.86em,below:.86em)
#let eq(n,body)=block(width:100%,above:.95em,below:.95em,breakable:false)[#grid(columns:(24pt,1fr,24pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10.5pt)[(#n)])]
#let refu(url,words)=text(fill:rgb("#1a4766"))[#link(url)[#words]]
#let fin=h(1fr)+box(stroke:.65pt,width:5.9pt,height:5.9pt,baseline:0pt)
#let ph=math.phi.alt
#let PP=math.bb("P")
#let XX=math.cal("X")
#let DD=math.cal("D")
#let FF=math.cal("F")
#let RR=math.cal("R")
#let BB=math.cal("B")
#let TT=math.cal("T")
#let SS=math.frak("S")
#let Mod=math.op("mod")
#let taghead(textbody)=text(size:11pt,weight:"bold",fill:rgb("#29364a"))[#textbody]

#let calP=math.cal("P")
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calR=math.cal("R")
#let calG=math.cal("G")
#let calH=math.cal("H")
#let calT=math.cal("T")
#let calM=math.cal("M")
#let calL=math.cal("L")
#let calV=math.cal("V")
#let calN=math.cal("N")
#let calD=math.cal("D")
#let calW=math.cal("W")
#let calU=math.cal("U")
#let ind=math.upright("1")
#let li=math.op("li")
#let lcm=math.op("lcm")
#let rad=math.op("rad")
#let gcdop=math.op("gcd")
#let varrho=math.rho.alt
#let eps=math.epsilon
#let epsa=math.epsilon
#let sm=math.op("sm")
#let Lip=math.op("Lip")
#let sgn=math.op("sgn")
#let erc=$a K^3$
#let Ex=$exp(-gamma)$
#let partr(t)=block(above:1.1em,below:.8em)[#text(size:10pt,weight:"bold",fill:rgb("#32485b"),tracking:1pt)[#t]]

#let QQ=math.cal("Q")
#let CC=math.cal("C")
#let calE=math.cal("E")
#let calJ=math.cal("J")
#let calF=math.cal("F")
#let calI=math.cal("I")
#let calS=math.cal("S")
#let calZ=math.cal("Z")
#let calX=math.cal("X")
#let EE=math.bb("E")
#let Prob=math.bb("P")
#let supp=math.op("supp")
#let atan=math.op("arctan")
#let arcs=math.op("arcsin")
#let sech=math.op("sech")
#let coth=math.op("coth")
#let conv=math.op("lcm")
#let vp=math.phi
#let eps=math.epsilon
#let smp=math.op("P")
#let arcc=math.op("arccos")
#let em=math.op("e")
#let ellc=math.cal("L")
#let ch(t)=text(weight:"bold",size:13pt)[#t]
#let bk=pagebreak

#let ll=math.op("≪")
#let gg=math.op("≫")
#let asymp=math.op("≍")
#let simt=math.op("∼")
#let vol=math.op("vol")
#let varp=math.phi.alt
#let tiny=math.cal("Y")
#let calQ=math.cal("Q")
#let calK=math.cal("K")
#let calO=math.cal("O")
#let calB=math.cal("B")
#let calJ=math.cal("J")
#let asterisk=math.ast
#let ee=math.upright("e")
#let vv=math.op("Var")
#let Cov=math.op("Cov")

#let calY=math.cal("Y")
#let calRho=math.cal("R")
#let ST=math.op("ST")
#let opA=math.op("AP")
#let cosh=math.op("cosh")
#let SP=math.op("supp")
#let omegad=math.omega
#let NN=math.bb("N")
#let ZZ=math.bb("Z")
#let Real=math.bb("R")
#let Sign=math.op("sgn")
#let limsupd=math.op("lim sup",limits:true)
#let liminfd=math.op("lim inf",limits:true)
#let dt=math.op("d")
#let tensor=$⊗$
#let vartheta=math.theta.alt
#let calC=math.cal("C")

#let op=math.op("op")
#let trc=math.op("tr")
#let HS=math.op("HS")
#let Hom=math.op("Hom")
#let supp=math.op("supp")
#let Bin=math.op("Bin")
#let Pois=math.op("Pois")
#let calP=math.cal("P")
#let calB=math.cal("B")
#let calI=math.cal("I")
#let calN=math.cal("N")
#let calY=math.cal("Y")
#let calD=math.cal("D")
#let calW=math.cal("W")
#let calU=math.cal("U")
#let calV=math.cal("V")
#let calZ=math.cal("Z")
#let calE=math.cal("E")
#let calQ=math.cal("Q")
#let calX=math.cal("X")
#let calR=math.cal("R")
#let calT=math.cal("T")
#let bbC=math.bb("C")
#let bfr=math.op("rad")
#let bon=math.op("Bon")
#let bnr=math.op("box")
#let disj=math.op("⊔")
#let disun=math.op("⊔")
#let bm=math.op("bin")
#let reg=math.op("reg")
#let logp=math.op("log")
#let sb=math.op("s")
#let sc=math.op("sc")
#let ht=math.op("ht")
#let lct=math.op("lcm")
#let ac=math.op("ac")
#let fa=math.frak("a")
#let Ord=math.op("ord")
#let Cram=math.op("Cr")
#let bbH=math.bb("H")
#let tstar=math.theta
#let normop=math.op("op")
#let qmark=math.op("q")
#let cor=math.op("cor")
#let varth=math.theta.alt
#let Unit=math.op("U")
#let upto=math.op("up")
#let one=math.upright("1")
#let av=math.op("av")
#let chh=math.op("ch")

#let calO=math.cal("O")
#let calY=math.cal("Y")
#let calP=math.cal("P")
#let calH=math.cal("H")
#let calV=math.cal("V")
#let calZ=math.cal("Z")
#let calS=math.cal("S")
#let calX=math.cal("X")
#let calB=math.cal("B")
#let calA=math.cal("A")
#let calD=math.cal("D")
#let calM=math.cal("M")
#let calU=math.cal("U")
#let calK=math.cal("K")
#let calE=math.cal("E")
#let calT=math.cal("T")
#let calR=math.cal("R")
#let norm2=math.op("norm")
#let least=math.op("lcm")
#let dc=math.op("d")
#let Sel=math.op("Sel")
#let area=math.op("area")
#let RS=math.op("RS")
#let po=math.op("P")
#let eff=math.op("eff")
#let full=math.op("full")
#let good=math.op("good")
#let odd=math.op("odd")
#let pr=math.op("prime")
#let sp=math.op("sp")
#let sh=math.op("sh")
#let res=math.op("res")
#let logq=math.op("log")
#let tht=math.theta.alt
#let pp=math.phi.alt
#let ds=math.op("d")
#let mycal(t)=text(size:11pt,weight:"bold",fill:rgb("#273c52"))[#t]
#let capeq(n,b)=block(width:100%,above:.9em,below:.9em,breakable:false)[#grid(columns:(26pt,1fr,26pt),align:(left+horizon,center+horizon,right+horizon),[],b,text(size:10.5pt)[(#n)])]
#let smallfrm(body)={show math.equation: set text(size:11.8pt);body}


#let HH=math.cal("H")
#let KK=math.cal("K")
#let WW=math.cal("W")
#let LL=math.cal("L")
#let MM=math.cal("M")
#let Zb=math.cal("Z")
#let RRb=math.bb("R")
#let row=math.op("row")
#let dup=math.op("rep")
#let diag=math.op("diag")
#let calY=math.cal("Y")
#let calB=math.cal("B")
#let NS=math.op("sq")
#let scr=math.op("sf")
#let langle=math.chevron.l
#let rangle=math.chevron.r

#let cap=math.inter
#let ssq=math.op("sf")
#let Repart=math.op("Re")

#let Cond=math.op("cond")
#let rad=math.op("rad")
#let Impr=math.op("Im")
#let re=math.op("Re")
#let im=math.op("Im")
#let xx=math.cal("X")

#let inner=math.op("I")

#let eqlocal=math.op("≐")
#align(center)[#text(size:21pt,weight:"bold")[Centering at successive prime factors]
#v(.6em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 24 December 2026]]
#v(.6em)
#block(inset:(x:11pt))[#text(size:11.4pt)[*Abstract.* We partition rough squarefree integers by an initial list of their prime factors. A triangular system gives a short divisor sum with prescribed means and logarithmically bounded coefficients at growing depths. At distance two, subtracting the divisor sum from each label function retains the original correlation minus its local reference, to any fixed logarithmic precision. For the prime label the resulting scores are supported entirely on composites and have sum zero within each class. We determine the signs on short initial products. We bound exponential moments of both ranks for the midpoint weight. We determine the sharp cost of uniform sign improvement in a class of polynomial weights. For bounded weights of growing degree we evaluate the joint law of the small prime divisors up to one exceptional cell. We give weighted and unweighted least-prime comparisons. In one test, retaining at least half of the composite pairs when raising the cutoff from the nineteenth to the fourteenth root on unbounded dyads would imply infinitely many twins.]]

= The partition

Let $X$ be a sufficiently large integer and write
#eq(1)[$ I=(X,2X], quad L=log X, quad l=log L, quad Y=exp(L/l^5), $]
#eq(2)[$ B=sqrt(X) exp(-3 L/l^3), quad B'=sqrt(X) exp(-6 L/l^3). $]
Our population $calR$ consists of the squarefree integers of $I$ with no prime divisor through $Y$. List the prime factors of a member in increasing order. We distinguish a prime label $P$ and a label $S$ for products of two primes with both greater than $B'$. These are precisely the members with least prime greater than $B'$, since $(B')^3>2X$.

On every other member retain the longest initial list with product at most $B$ and length at most $K$, where
#eq(3)[$ 1<=K<=floor(sqrt(l/(log l))). $]
The product $a$ of that list is its label. This rule always retains at least one prime outside the two special classes.
#pagebreak()
For a product label $a$ let $I_a$ denote its class, $j=omega(a)$ its length, and $p(a)$ its largest prime factor. Write $P^-$ for the least prime factor. There is an exact description
#eq(4)[$ I_a=\{a r in I:r " squarefree", P^-(r)>w_a\}, $]
#eq(5)[$ w_a=cases(max(p(a),B/a) & j<K, p(a) & j=K). $]
In fact $r$ must supply the rest of the ordered list. If another slot were available and $P^-(r)<=B/a$, the original list would not be maximal.

Our product labels are exactly the squarefree $a$ in $(1,B]$ with $P^-(a)>Y$, $P^-(a)<=B'$ and $omega(a)<=K$. To see that each occurs, take $r$ prime in $(X/a,2X/a]$. All such primes exceed $B$, so (4) holds. An integer without the squarefree or roughness condition is left outside the partition. All weights on the partition are extended by zero to those integers.

== The question addressed by centering

Let $f$ be an arbitrary real function of the labels of absolute value at most one, and $F_f$ its value on the corresponding integers. The value $f(P)=1$ with all other values zero gives the prime indicator. Values on composite labels are allowed to vary independently, including for products whose prime factors lie in the same short intervals.

We seek a function $G_f$ made out of divisibility by numbers through $B$, together with the initial sieve. On each class the mean of $G_f$ is required to equal the value of $F_f$ exactly. Put
#eq(6)[$ D_f=F_f-G_f. $]
When using just a least prime one can choose the coefficients in descending order of that prime [1, (489)]. For longer lists it is necessary to control all the substitutions of new factors which keep their length unchanged.
#pagebreak()
= Results

Write $calD$ for the squarefree integers $d<=B$ with all prime factors above $Y$ and $omega(d)<=K$, including one. Define
#eq(7)[$ G_f(n)=bold(1)_(n in calR) sum_(d in calD,d divides n) lambda_f(d). $]

*Theorem 1.* There is a choice of real coefficients, linear in $f$, for which
#eq(8)[$ sum_(n in I_a)D_f(n)=0 $]
on every class, including $P$ and $S$. Moreover, uniformly in $K$ in (3) and the choice of the label function,
#eq(9)[$ max_(d in calD) abs(lambda_f(d))+max_(n in I) abs(D_f(n)) ll L^C $]
with an absolute constant $C$. The score $D_f$ vanishes at every prime.

For functions on $I$ put
#eq(10)[$ [F,G]=sum_(n,n+2 in I) F(n) G(n+2), quad M_f=sum_(n in I) F_f(n), $]
#eq(11)[$ SS=2 product_(p>2)(1-1/(p-1)^2). $]

*Theorem 2.* For any fixed $A>0$, with two such functions $f,g$,
#eq(12)[#smallfrm[$ [D_f,D_g]=[F_f,F_g]-SS M_f M_g/X+O_A(X L^(-A)). $]]
The estimate is uniform over both label functions. The two choices of $K$ can also be different.

In particular, let $D$ be the score obtained from the prime indicator, let $pi_I$ count the primes of $I$ and let $T$ count prime pairs with both entries in $I$. We have
#eq(13)[$ [D,D]=T-SS pi_I^2/X+O_A(X L^(-A)). $]
This retains a separate class for primes even when the other input has two nearly equal prime factors. The separate calibration of the two-prime products avoids the $O(X l^4/L^3)$ loss in [1, (493)].
#pagebreak()
= Solving the triangular equations

First put $lambda_f(1)=f(P)$. Within $S$ let $S_1$ consist of the integers with least prime at most $B$. Let $s_1$ and $s$ denote the sizes of $S_1$ and $S$. Each number in $S_1$ has exactly one prime factor at most $B$. The prime number theorem and reciprocal prime summation give
#eq(14)[$ s_1 asymp s asymp X/(L l^3). $]
Indeed for the lower bound take the smaller prime in $(B',B]$. Its reciprocal mass is asymptotic to $log(log B/log B') simt 6/l^3$. The other prime ranges over the dyad divided by the first one, above $B$. For the upper bound enlarge the first range to $sqrt(2X)$. Its reciprocal mass is still $O(1/l^3)$. These estimates use the usual prime number theorem with logarithmic remainder [2].

Set
#eq(15)[$ lambda_f(p)=(f(S)-f(P))s/s_1 quad (B'<p<=B). $]
This gives (8) on $S$ and fixes coefficients of bounded size on precisely the nonunit elements of $calD$ which are not product labels. Indeed $(B')^2>B$ eventually.

Now take product labels in increasing order of length and, within each length, in decreasing order of their integer product. For each such $a$ write
#eq(16)[$ N_a=\# I_a, quad N_(a,d)=\#\{n in I_a:d divides n\}. $]
There is no divisor from $calD$ of length greater than $j=omega(a)$ on a member of $I_a$. When $j<K$ the first $j+1$ factors already have product above $B$. Among the divisors of length $j$ the least product is $a$. If a different one occurs it is strictly larger and has largest factor strictly greater than $p(a)$.
#pagebreak()
The coefficient of $lambda_f(a)$ in the class mean is one. We can therefore use the recursion
#eq(17)[#smallfrm[$ lambda_f(a)=f(a)-sum_(d in calD,d!=a) N_(a,d)/N_a lambda_f(d), $]]
where only the terms with positive $N_(a,d)$ are included. They are already determined. This proves exact centering and linearity. A bound obtained by multiplying the number of terms at every step would be much too large for (9).

== The cost for a list of new primes

For a squarefree product $v$ of primes exceeding $w_a$, $v<=B$, we claim
#eq(18)[$ N_a gg X/(a log w_a), quad N_(a,v)/N_a ll 1/v. $]
For the first assertion set $H=X/a$. If $w_a<=H^(1/3)$, apply the lower linear sieve [3] to the cofactor at level $H^(9/10)$. Its ratio is at least $2.7$. The loss to the squarefree condition is $O(H/w_a)$ by counting squares, and is negligible. If $w_a>H^(1/3)$ count prime cofactors instead, using $w_a<=B<H$ and $log w_a asymp log H$.

For the second assertion write $n=a v r'$. Since $a v<=B^2<X$, any solution has $r'>1$ and hence $r'>w_a$. Thus $X/(a v)>w_a/2$ if the count is nonzero. Sift the remaining factor through $w_a^(1/10)$ at level $w_a^(1/2)$. This gives $O(X/(a v log w_a))$ solutions, uniformly in all the parameters. Together these estimates prove (18).

For an actual divisor $d$ in (17) let $v=d/gcdop(a,d)$. The other factor of $d$ is a divisor of $a$. The condition on the row is exactly $v divides n$, and every prime of $v$ exceeds $w_a$. Thus (18) applies to the entire new part at once, regardless of the number of its factors.
#pagebreak()
== Summing chains of substitutions

Write
#eq(19)[$ H=sum_(Y<p<=B) 1/p ll log l. $]
The terms of length less than $j$ in (17) have total coefficient in absolute value at most $C_0 2^j exp(H)$ by (18). There are at most $2^j$ choices for the part dividing $a$ and the sum of $1/v$ over the possible squarefree products is at most $exp(H)$. Let $U_(j-1)$ bound all previously chosen coefficients of length below $j$, also including the fixed ones in (15) and the number one as upper bounds if needed. Thus the inhomogeneous part of the equations of length $j$ has absolute value bounded by
#eq(20)[$ (1+C_0 2^j exp(H))U_(j-1). $]

For every remaining term at the same length, $v$ contains $h>=1$ primes, and exactly $h$ old factors are omitted. For a specified new list there are at most $binom(j,h)<=j^h$ choices of the old factors to remove. The coefficient costs at most $C_0/v$, increasing $C_0$ to at least one.

Iterate the same-length equations only, stopping each term at its inhomogeneous part. The system is finite and strictly triangular. At every step all newly introduced primes exceed the largest prime in the previous list. Consequently, along an entire chain, the new primes in successive blocks form one strictly increasing list when ordered inside each block. If $m$ primes have been introduced, the number of ways to split the list into consecutive nonempty blocks is at most $2^m$. Every chain of length at least one contributes a product of absolute coefficients at most $C_0^m$ times the reciprocal product of the new primes.

Including the empty chain, the total cost multiplying (20) is therefore at most
#eq(21)[$ sum_(m>=0) (2 C_0 j H)^m/(m!)=exp(2 C_0 j H). $]
The factorial is essential here. An estimate treating the steps as unrelated prime selections would not give this bound.
#pagebreak()
Multiplication of (20)–(21) through the ranks at most $K$ gives
#eq(22)[$ log U_K ll K^2 (1+H) ll l. $]
Here one may choose $U_j$ as the maximum of $U_(j-1)$ and the actual coefficients in absolute value at rank $j$. This proves the coefficient bound in (9).

On a rough input there are at most $2l^5$ prime factors for large $X$. Thus the number of terms in (7) is at most
#eq(23)[$ sum_(j=0)^K binom(floor(2l^5),j) <= exp(O(K log l))=L^(o(1)). $]
This completes the proof of Theorem 1. #fin

= Distribution of the original label functions

For $f$ as in Theorem 1 we will use the following estimate at fixed $h=plus.minus 2$, with $Q=sqrt(X)exp(-L/l^3)$. For every $A>0$ we have
#eq(24)[#smallfrm[$ sum_(q<=Q,2 divides.not q) abs(
 sum_(n in I,n equiv h mod q) F_f(n)-M_f/ph(q))
 ll_A X L^(-A). $]]
This is a statement about the original label function $F_f$, before inserting any of the fitted coefficients. In particular the label weights may depend on the observed prime counts. We require uniformity over those weights.

For the prime class use Bombieri–Vinogradov [2]. For $S$ the argument of [1, p. 160] applies with both factors above $B'$ and $B'=X^(1/2-o(1))$. We justify the product estimate including the other classes next. The key point is that even the longest possible label leaves a large variable to which no weight depending on the detailed remaining factorization has been assigned.
#pagebreak()
== The bilinear ranges

At a product label $a$ the variable $r$ in (4) has a prescribed interval and a lower bound on its least prime. Place $a,r$ in dyads of lengths comparable to $M,N$ with $M N asymp X$. Both lengths are at least a constant times $Y$. The two coordinates of $r$ for enforcing the restrictions are $r$ itself and $P^-(r)$. Squarefreeness is always kept in the coefficient of $r$.

First consider nonprincipal characters modulo $q$ induced by primitive characters with conductor in $(R,2R]$, $R>=L^J$. Here $J$ will be fixed in terms of the requested saving. Write $q=d e$ with $e$ the conductor. For fixed $d$ include coprimality to $d$ separately in the two coefficients. For a separated pair of coefficient lists $alpha,beta$ at these lengths the contribution in absolute value is bounded, up to logarithmic factors, by
#eq(25)[#smallfrm[$ (norm(alpha)_2 norm(beta)_2)/(R ph(d))
 sqrt((R^2+M)(R^2+N)). $]]
Indeed $ph(d e)>=ph(d) ph(e)$, and Cauchy's inequality over primitive characters followed by the multiplicative large sieve [2] gives (25).

To separate the lists, use binary intervals on each of the two coordinates of $r$ in the same way as [1, p. 164]. For fixed $a$, the two interval conditions of (4) define a rectangle. A standard repeated bisection gives a disjoint partition of each interval into at most two binary intervals of each length. Thus the product is a union of $O(L^2)$ rectangles, with at most four of each pair of lengths.

For any rectangle at these two lengths use $f(a)$ on just those $a$ whose partition contains it, and the squarefree indicator on the points $r$ inside it, with the coprimality masks already mentioned. Sum (25) over the rectangles at these fixed lengths.
#pagebreak()
The sum of the squared norms on the $a$ side is $O(M)$ by the bound of four occurrences. On the $r$ side it is $O(N)$ by disjointness for the fixed lengths. Another application of Cauchy's inequality bounds the sum of the norm products by $O(sqrt(X))$. Summing over the pairs of lengths, the dyads and the reciprocal totients of $d$, we have, for an absolute $C$,
#eq(26)[#smallfrm[$ ll L^C (X/L^J + X/sqrt(Y) + Q sqrt(X)). $]]
These three terms come respectively from $sqrt(M N)$, $R(sqrt(M)+sqrt(N))$ and $R^2$ on expanding the bound. For $S$ write the smaller prime as the first variable and require that the second prime exceed it. The same argument with the prime indicator on the second list and just the interval conditions suffices.

== Small conductors

For a fixed first variable we use the following elementary consequence of Siegel–Walfisz [2]. For $Y<=w<=B$, $U>=X/B$ up to a fixed constant, $U<=3X$, and a nonprincipal primitive character $chi$ of conductor at most $L^J$,
#eq(27)[#smallfrm[$ sum_(U<r<=2U, P^-(r)>w, (r,d)=1)
 mu(r)^2 chi(r) ll_(J,H) U L^(-H) $]]
for any $H>0$ and $d<=X$. One may shorten the interval arbitrarily.

Fix the product $c$ left on removing the largest prime from $r$. The remaining prime ranges over an interval above $Y$ with upper endpoint at most $2U/c$. This uses only the order, the roughness cutoff and the interval for $r$. If $c=1$ the order restriction is empty. Otherwise the last prime must exceed the largest prime of $c$. For each $c$ there is only one such outer coefficient.
#pagebreak()
Apply Siegel–Walfisz to the last prime. At every relevant endpoint its logarithm is at least $L/l^5$. The conductor bound $L^J$ thus fits a fixed logarithmic power at that endpoint, and increasing the internal saving suffices. Removing primes dividing $d$ costs $O(L)$ per $c$. The total of these errors is $O(U L/Y)$ and the prime estimates sum with a harmonic loss. This proves (27). The prime-only case for the second slot of $S$ is immediate from the same theorem.

Apply (27) before doing the rectangle partition, directly with the interval and cutoff for each first variable. The reciprocal character cost from conductors through $L^J$ is at most
#eq(28)[$ sum_(e<=L^J) ph(e) sum_(d<=Q/e) 1/ph(d e) ll L^(J+1). $]
Summing over first variables costs a further logarithmic factor. Choose $J$ to make (26) sufficient and then $H$ to cover (28).

The principal character gives the reference restricted to inputs coprime to $q$. In passing to the full reference in (24), each $n$ in the support loses at most
#eq(29)[$ sum_(p divides n) sum_(q<=Q,p divides q) 1/ph(q)
 ll L sum_(p divides n) 1/(p-1) ll L^2/Y. $]
This proves (24), uniformly even for a selection of product labels having no regularity in their prime factors. #fin

The same estimate is not asserted here for a selection that can inspect the remaining cofactor after the prefix. Its dependence on a free prime would have to be controlled in (27). The full information allowed on the prefix and the restrictions left on the cofactor play distinct roles.
#pagebreak()
= Correlations of the fitted sums

In this section an error described as negligible is bounded by $O_A(X L^(-A))$ for every fixed $A$, uniformly in the label functions and permitted depths. When a sum is divided by $X$ the corresponding error is $O_A(L^(-A))$.

Drop the squarefree condition in (7), before removing the small primes. On the remaining rough numbers the exception of a repeated prime costs $O(X/Y)$ inputs. The resulting divisor weights are bounded by $L^C d_2(n)$, so these exceptions have negligible cost even inside the correlations, by Cauchy's inequality and fixed divisor moments.

Truncate inclusion and exclusion through $Y$ at $J_0=ceil(l^2)$ factors. Before multiplication by the divisor sum the error in absolute value is bounded by the number of subsets of $J_0+1$ small factors by the two adjacent Bonferroni bounds. Its sum over $I$ is at most
#eq(30)[#smallfrm[$ X/(J_0+1)! (sum_(p<=Y)1/p)^(J_0+1)+Y^(J_0+1). $]]
The prime reciprocal sum is $O(l)$ and $Y^(J_0+1)=X^(o(1))$, so (30) is negligible. Multiplication by fixed powers of the divisor functions at either argument is harmless. For instance the subset count is bounded by $d_2(n)$, so one may split it into two square roots and apply Cauchy's inequality with (30) on one side and fixed divisor moments on the other.

We may thus work with divisor coefficients $c_f(j)$ at
#eq(31)[#smallfrm[$ j=s d, quad P^+(s)<=Y, quad omega(s)<=J_0, quad d in calD, quad
 c_f(j)=mu(s) lambda_f(d). $]]
The two parts are uniquely determined. Every modulus in (31) satisfies
#eq(32)[$ j<=B Y^(J_0)<=sqrt(X) exp(-L/l^3)=Q. $]
#pagebreak()
== Three local products

Set
#eq(33)[$ V=product_(p<=Y)(1-1/p), quad A_f=sum_(d in calD) lambda_f(d)/d. $]
The small reciprocal sums in (31) may be completed to full products. The absolute tails even with $1/ph(s)$ in place of $1/s$ are bounded by the exponential series tail starting at degree $J_0+1$ with argument $O(l)$. This permits multiplication by any fixed power of $L$.

First, the exact means (8) imply $sum_I G_f=M_f$. Counting multiples in (31), the rounding cost is at most $O(Q L^C)$. Hence
#eq(34)[$ M_f/X=V A_f+O_A(L^(-A)). $]

Second, on a translate of a member of $calR$ only odd divisors occur. We have
#eq(35)[#smallfrm[$ sum_(j " odd") c_f(j)/ph(j)
 =product_(2<p<=Y)(1-1/(p-1)) A_f+O_A(L^(-A))
 =SS V A_f+O_A(L^(-A)). $]]
In fact $d/ph(d)=1+O(L/Y)$ on $calD$, and the singular product beyond $Y$ differs from one by $O(1/Y)$. Applying (24) to (31), also allowing the change of orientation and the two endpoints, gives
#eq(36)[$ [G_f,F_g]=SS M_f M_g/X+O_A(X L^(-A)). $]
The estimate also holds with the positions interchanged. All $c_f$ have a common bound by a fixed power of $L$, so that the saving in (24) can be increased before multiplication.

Third, for $[G_f,G_g]$ the two moduli $j,k$ impose compatible congruences precisely when their greatest common divisor divides two. There are $O(Q^2)$ pairs of moduli. Thus the total rounding loss is negligible by (32).
#pagebreak()
The common local product through $Y$ is
#eq(37)[$ 1/2 product_(2<p<=Y)(1-2/p)=SS V^2 (1+O(1/Y)). $]
For the small-factor truncations the cost of extending either sum is bounded by twice its absolute reciprocal tail times the other absolute reciprocal sum, because the common divisor is at most two. The large factors must be coprime. Removing this restriction in the main term costs at most
#eq(38)[$ ll L^(2C) sum_(p>Y) (sum_(p divides d,d<=B) 1/d)^2 ll L^(2C+2)/Y. $]
It follows from (34) and (37) that
#eq(39)[$ [G_f,G_g]=SS M_f M_g/X+O_A(X L^(-A)). $]
Substitute (36) and (39) into the expansion of $[F_f-G_f,F_g-G_g]$. This proves Theorem 2. #fin

== Uniformity over selected classes

For example, fix $f$ and let $g$ be the indicator of any label set $E$. By (36) the composite residual at the first argument satisfies
#eq(40)[#smallfrm[$ [D_f,F_g]=[F_f,F_g]-SS M_f M_g/X+O_A(X L^(-A)). $]]
For the prime label $f$, take $D=D_f$. Then for the actual set of prime translates,
#eq(41)[$ [D,P]=T-SS pi_I^2/X+O_A(X L^(-A)). $]
There is no information about single-label frequencies of prime neighbors alone that determines (41) by multiplying those frequencies by the class means. All those means are zero.
#pagebreak()
More precisely, on each class let $r_a$ be the observed fraction of its entries whose translates by two are prime, counting an out-of-range translate as zero. Then exactly
#eq(42)[$ [D,P]=sum_a sum_(n in I_a) D(n)(P(n+2)-r_a). $]
Here $P$ is extended by zero, and $a$ includes the two special labels. This equality uses no approximation or limit.

= Which further divisors still matter?

On a product class $I_a$ write $n=a r$. Define
#eq(43)[#smallfrm[$ calV_a=\{v in calD:v>1, P^-(v)>w_a\}, quad
 c_f(a,v)=sum_(b divides a,b v in calD) lambda_f(b v), $]]
#eq(44)[$ p_(a,v)=N_(a,v)/N_a. $]
Every divisor in (7) has a unique part from $a$ and a unique part from $r$. Inside a class, the terms with no divisor from $r$ are constant. Removing the class mean gives the exact identity
#eq(45)[#smallfrm[$ D_f(a r)= -sum_(v in calV_a) c_f(a,v)
 (bold(1)_(v divides r)-p_(a,v)). $]]
Thus all variation on $I_a$ is from additional prime factors. In the prime test of (13) the score on $P$ is zero and on $S$ it is given separately by (15).

Put
#eq(46)[$ U=exp(L/l^3), quad R=sqrt(X)exp(-3L/l). $]
For each product class choose any subset $E_a$ of the pairs allowed for deletion,
#eq(47)[$ E_a subset \{v in calV_a:w_a<=U, a v<=R\}. $]
In (45) omit just the indices $v in E_a$ on their respective classes. Keep both special classes unchanged. Denote the resulting score by $D_f^*$.
#pagebreak()
*Theorem 3.* For any such choices, made separately on the two sides, we have
#eq(48)[#smallfrm[$ [D_f^*,D_g^*]=[F_f,F_g]-SS M_f M_g/X+O_A(X L^(-A)). $]]
Each modified score still has zero sum on every one of its own classes. The error is uniform over the deletion sets. In particular, upon taking all the deletions in (47), each surviving index in (45) satisfies
#eq(49)[$ a v>R quad "or" quad P^-(v)>U. $]
The exact structural condition is stronger for lists stopped before the cap. In that case every $v in calV_a$ satisfies $a v>B$, because $P^-(v)>w_a>=B/a$.

*Proof.* It suffices to show that $E_f=D_f-D_f^*$ has negligible brackets at either orientation with $F_g$, $G_g$ and $E_g$ from any other choice. Write the deleted part exactly as
#eq(50)[#smallfrm[$ E_f(a r)=u_a+sum_(v in E_a) u_(a,v) bold(1)_(v divides r), $]]
where $u_(a,v)=-c_f(a,v)$ and $u_a=-sum_(v in E_a) p_(a,v)u_(a,v)$. Set the function equal to zero elsewhere. This representation is used only for classes with $E_a$ nonempty.

The coefficients $u_(a,v)$ are bounded by $2^K L^C$ by (9). For $u_a$ use (18) and $sum_(v<=B) 1/v ll L$. Thus both kinds of coefficients cost a fixed power of $L$. For bookkeeping, include the term $v=1$ in (50) with coefficient $u_a$. In all terms $a v<=R$, and $w_a<=U$. We will approximate this sum by a short divisor expression of zero main coefficient.
#pagebreak()
== Truncating the conditional mask

On a squarefree input the conditions for one term of (50) are $a v divides n$ and the absence of primes through $w_a$ in $n/a$. Since no prime of $v$ is this small and $P^-(a)>Y$, this is equivalent to
#eq(51)[#smallfrm[$ a v divides n, quad P^-(n)>Y, quad
 p divides.not n quad (Y<p<=w_a, p divides.not a). $]]
Here $p$ always denotes a prime. The last test permits exactly the already specified small factors. First extend this representation to all integers, around the common restriction $P^-(n)>Y$. The cost of repeated prime factors is negligible as on page 11. Even on these inputs the number of choices for $a,v$ is at most $d_2(n)^2$.

Truncate the last group of exclusions in (51) through $J_0$ factors and the common group through $Y$ separately at the same degree. The resulting moduli are
#eq(52)[$ s j, quad j=a v t, quad s<=Y^(J_0), quad t<=U^(J_0), $]
where $s$ has small prime factors through $Y$, and all primes dividing $j$ exceed $Y$. The range satisfies
#eq(53)[$ R U^(J_0) Y^(J_0)<=Q $]
for large $X$ by (32) and (46).

For either truncation the rowwise error is bounded by a fixed divisor power times $L^C$ times the number of choices of $J_0+1$ distinct prime factors through $U$. In fact the sum over choices of $a,v$ can be bounded first by $d_2(n)^2$, then any truncated polynomial costs at most $d_2(n)$. Apply the same argument as in (30), with $U$ in place of $Y$. We have $log log U<=l$ and $U^(J_0+1)=X^(o(1))$. The errors are negligible after multiplication by any of the weights in the required comparisons.
#pagebreak()
The coefficient of $s j$ has the form $mu(s) b_f(j)$ on the truncated range of $s$ in (31). Since each of $a,v,t$ has primes in disjoint sets for a given term, $j$ is squarefree. The representation count gives
#eq(54)[$ abs(b_f(j)) ll L^C d_3(j). $]
We use this bound even though the sets $E_a$ may have been chosen independently for each $a$. No uniform bound on the cardinalities of those sets is required.

== Evaluating the three mixed terms

The rounding error in counting multiples in (52) is negligible by (53), (54) and the ordinary first divisor moment. By the exact zero means of the deleted terms on their classes, we have
#eq(55)[$ V sum_j b_f(j)/j=O_A(L^(-A)). $]
In (55) the small reciprocal product was restored as on page 12. For $[E_f,F_g]$ use (24) with the coefficients in (54). The fixed divisor power is harmless by Cauchy's inequality as in [1, (319)], since at a modulus $q<=Q$ the discrepancy for a bounded source is trivially $O(X L^2/q)$. Use an enlarged saving exponent in (24). The contribution of the reciprocal totients vanishes to the required precision by (35) with (55).

For the other two comparisons use (37)–(39). In (38) a large common prime $p$ now costs at most $L^C/p$ per sequence since $d_3(p j)<=3d_3(j)$. The reciprocal-product extension, including the small-prime tail, therefore still has negligible error. Each resulting principal expression has the factor in (55). This proves the three estimates and hence (48), since expanding the two subtractions includes $[E_f,E_g]$ as well. #fin
#pagebreak()
= Implication for prime pairs

Let $D^*$ denote the modified score for $f=bold(1)_P$, with every eligible term of (47) deleted. The following statement permits the choice of the two depths separately on each dyad.

*Corollary 4.* For any two allowed depths let $D_1^*,D_2^*$ be the resulting scores. Put $Z_0=SS pi_I^2/X$. If there are only finitely many twin primes, for every fixed $A>0$ and every sufficiently large $X$ one has
#eq(56)[$ [D_1^*,D_2^*]=-Z_0+O_A(X L^(-A)). $]
Consequently, for any fixed $B_0>2$, a sufficient lower bound on arbitrarily large dyads is
#eq(57)[$ [D_1^*,D_2^*]>=-Z_0+X L^(-B_0). $]

*Proof.* By (48) the left side is $T-Z_0+O_A(X L^(-A))$. Under the assumption of finiteness $T=0$ eventually. Conversely choose $A>B_0$ to get $T>0$ at every sufficiently large scale in (57). #fin

For the two nonempty product classes in a pair, one can expand (57) as a weighted sum of products of centered divisibility indicators using (45) and (49). The class $S$ has to be retained as specified on page 4. No term uses a prime entry. The mean in either class, including $S$, is identically zero. Neither the zero means nor the estimate on the discarded tests gives (57).

It is also important that the residuals at different depths are not independent samples. In fact applying (48) four times gives
#eq(58)[$ [D_1^*-D_2^*,D_1^*-D_2^*]=O_A(X L^(-A)). $]
This difference cancels the very term one would want to bound from below.
#pagebreak()
== Exact finite checks

For illustration replace the cutoffs in (1)–(3) and (46) by the smaller integers in the following table. Counts and coefficients were computed by integer division and rational arithmetic. The columns give the number of product classes, the number of pairs $(a,v)$ with $N_(a,v)>0$ in (45), and the number removed in (47).
#v(6pt)
#align(center)[#table(columns:(auto,auto,auto,auto,auto),align:right,stroke:none,inset:(x:9pt,y:5pt),
table.hline(stroke:.6pt),
[Choice],[$K$],[Classes],[Pairs],[Removed],
table.hline(stroke:.45pt),
[I],[1],[18],[473],[68],
[I],[2],[89],[1,240],[20],
[I],[3],[111],[1,493],[1],
[I],[4],[112],[1,497],[0],
table.hline(stroke:.25pt),
[II],[1],[14],[267],[28],
[II],[2],[42],[485],[2],
[II],[3],[44],[494],[0],
table.hline(stroke:.6pt))]
#v(5pt)
For I take $(X,Y,B,B',U,R)=(65536,1,235,65,13,220)$ and for II take $(32768,2,171,49,19,165)$. The populations have 39,844 and 13,286 members respectively. All classes include only squarefree inputs.

At each depth we evaluated the score two ways, by the original fitted divisor sum (7) and by grouping new primes as in (45). We checked agreement entry by entry on the product classes and verified the zero means on every class before and after deletion. For a second label function with values in $\{-1,0,1\}$ we repeated these checks and verified linearity of the fitted coefficients by fitting the sum separately.

These examples check the algebra. They do not test the asymptotic bounds for the progression errors or provide an unbounded sequence in (57).
#pagebreak()
= Removing entire classes with very small first factor

An initial product influences (45) in two ways. It prescribes the factors already present and sets a lower limit for any new prime. In a useful range the latter constraint forces a new prime so large that some coefficients of the triangular system can be found exactly.

Use only the prime label function in this section. We allow the smaller but still growing range
#eq(59)[$ 2<=K<=floor((log l)^(1/3)). $]
Start with $D^*$ of Corollary 4. Set the score to zero throughout $S$ and on every product class satisfying all three conditions
#eq(60)[$ j=omega(a)<K, quad a<=X^(3/20), quad P^-(a)<=X^(1/l^4). $]
Call the result $D^dagger$. The two depths may again differ.

*Theorem 5.* For the scores at the two positions,
#eq(61)[$ [D_1^dagger,D_2^dagger]=T-Z_0+O(Z_0/l^3). $]
One may also remove arbitrary subsets of the classes in (60) at either end. On every class the modified score has sum zero. A sufficient estimate on an unbounded sequence is
#eq(62)[$ [D_1^dagger,D_2^dagger]>=-Z_0+Z_0/l^2. $]

The estimate for the discarded terms in (60) will be $O(Z_0 l^(-4+o(1)))$. The larger error in (61) comes from $S$. The bound on the whole product in (60) is used even when the least prime is very small. We do not claim that the same procedure discards all integers having a small least factor.

Write $lambda(d)$ for the coefficients of the prime label and set
#eq(63)[$ H(a)=sum_(d divides a) lambda(d), quad H(1)=1. $]
This $H$ is independent of the prime reciprocal sum in (19).
#pagebreak()
== A large last factor

Put $Q_0=(2X)^(1/3)$. If $a$ is a product label and $p(a)>Q_0$, then no row in the class can have two further factors. Its remaining factor is a single prime, necessarily above $X/a>B$. Thus (8) gives
#eq(64)[$ H(a)=0 quad (p(a)>Q_0). $]
Indeed $G_f$ takes the same value $H(a)$ everywhere on this class, including for labels reaching the cap.

If $Q_0<q<=B$ is prime and $b q in calD$ with $q$ larger than all factors of $b$, then
#eq(65)[$ lambda(b q)=-lambda(b)+mu(b) H(q). $]
For $b=1$ this is the definition. For each divisor $c>1$ of $b$, the product $c q$ is a label since $c q<=B$ and the smaller prime is at most $sqrt(B)<B'$. Hence
#eq(66)[$ sum_(d divides c) (lambda(d)+lambda(d q))=H(c q)=0. $]
Apply Möbius inversion including the term at $c=1$. In (65) one has $H(q)=0$ for $q<=B'$ and $H(q)=1-s/s_1$ otherwise. In particular $H(q)$ is bounded absolutely.

For the remainder of the local calculation we assume $j<K$ and $1<a<=X^(3/20)$, without imposing the last condition in (60). Then
#eq(67)[$ w_a=B/a>Q_0, quad (B/a)^2>B $]
for sufficiently large $X$. Hence the residual factor in (4) is prime or a product of two primes. Any nonunit new divisor through $B$ is a single prime. Such a prime has to be in $(B/a,B]$, and there is no deletion in (47).
#pagebreak()
For $B/a<q<=B$ define
#eq(68)[$ J_a(q)=sum_(d divides a,d<=B/q) (lambda(d)-mu(d)H(q)). $]
All divisors $d$ in this expression are proper, since $a q>B$. Moreover $omega(d q)<=K$. Formulas (63) and (65) give
#eq(69)[$ D^*(a r)=-H(a)+sum_(q divides r,B/a<q<=B) J_a(q). $]
Here the asterisk denotes the deletions in Theorem 3 and the original score on these classes has the same value. Taking the class mean gives
#eq(70)[$ H(a)=sum_(B/a<q<=B) (N_(a,q)/N_a) J_a(q). $]

== A gain from the smallest factor

Write $t=log(P^-(a))/L$. We claim that, with an absolute constant $C$,
#eq(71)[#smallfrm[$ abs(H(a))+sum_(B/a<q<=B) abs(J_a(q))/q <= exp(C j^2) t,
 quad abs(lambda(a))<=exp(C j^2). $]]
We give the induction with constants to indicate what can be absorbed when $K$ grows. Suppose that the coefficients at smaller lengths are bounded by $M>=1$, and the first expression in (71) at any nonunit smaller product is at most $M$ times its own least exponent. We may start with a fixed constant covering $lambda(1)$ and the bounds on $H(q)$ in (65).

Put $p=P^-(a)$. In (68) pair each $d$ dividing $a/p$ with $d p$. If both terms occur, the terms involving $H(q)$ cancel. In addition
#eq(72)[$ lambda(d)+lambda(d p)=sum_(c divides d) mu(d/c) H(c p). $]
Since $d p$ is then a proper divisor of $a$, the right side is at most $2^j M t$ in absolute value. This uses the induction applied at $c p$, whose least prime is exactly $p$.
#pagebreak()
If only the first term of a pair occurs then
#eq(73)[$ B/(d p)<q<=B/d. $]
Both endpoints are at least $B/a>X^(1/3)$. The reciprocal prime mass in this interval is $O(t)$ by Mertens' theorem with the prime number theorem remainder. Equivalently cover the interval by $O(1+log p)$ dyads and use the prime upper bound. Its summand in (68) is at most $2M$ in modulus.

The reciprocal mass on the whole interval $(B/a,B]$ is bounded absolutely. Thus the two cases, summed over the at most $2^j$ pairs, give
#eq(74)[$ sum_(B/a<q<=B) abs(J_a(q))/q ll 4^j M t. $]
Equations (70) and (18) give the same bound for $H(a)$. Finally solve (63) for $lambda(a)$ and bound the proper divisors by the induction assumption. We may enlarge $M$ at step $j$ by a factor $C_1 4^j$, for an absolute $C_1$, which proves (71). In particular
#eq(75)[$ abs(J_a(q))+abs(D^*(a r)) ll exp(C j^2) $]
in the range of (69), by counting the divisors in (68) and using (67).

== A prime at the other position

Let $E$ be $D^*$ restricted to any union of the classes in (60). We first prove
#eq(76)[$ [abs(E),P]+[P,abs(E)] ll Z_0 l^(-4+o(1)). $]
Fix $a$ and use the absolute majorant from (69). For the first term count $r$ such that $r$ is rough through $B/a$ and $a r plus.minus 2$ is prime. Sieve the two linear forms through $X^(1/40)$ at level $X^(1/2)$. The length is $X/a$, at least $X^(17/20)$.
#pagebreak()
There are two excluded classes at odd primes away from $a$, and one at two and at primes of $a$. Since $P^-(a)>Y$, the latter omissions cost a bounded factor uniformly. The upper sieve therefore gives $O(X/(a L^2))$ choices.

For the second term fix $q$ and write $r=q b$. The remaining length $X/(a q)$ is at least $X^(7/20)$. Sieve $b$ and $a q b plus.minus 2$ through $X^(1/40)$ at level $X^(1/4)$. The required roughness on $b$ extends beyond $X^(1/3)$ and the same argument gives $O(X/(a q L^2))$. Hence by (71) each class costs at most
#eq(77)[$ ll X/L^2 dot exp(C j^2) t/a. $]
The saving here came from cancellation in the coefficients before applying the absolute upper sieve.

The sum over all $a$ in (60) is bounded using
#eq(78)[#smallfrm[$ sum_a t/a <=
 (sum_(Y<p<=exp(L/l^4)) (log p)/(p L))
 product_(Y<p<=B) (1+1/p) . $]]
For the required estimate we use the sharper truncated version of this expression. Keep at most $K-1$ other primes in the expansion of the product. The second factor becomes at most
#eq(79)[$ sum_(j=0)^(K-1) H_0^j/(j!), quad H_0=sum_(Y<p<=B)1/p ll log l. $]
This costs only $l^(o(1))$ since $K log(2+H_0)=o(log l)$ in (59). Also $exp(C K^2)=l^(o(1))$, and the first factor in (78) is $O(l^(-4))$ by the prime upper bound. This proves (76). The same argument *without* the factor $t$ gives $sum_a 1/a<=l^(o(1))$ by using (79) through degree $K$.
#pagebreak()
== Both discarded positions

Let $E_1,E_2$ be the two restrictions as above. Then
#eq(80)[$ [abs(E_1),abs(E_2)] ll Z_0 l^(-4+o(1)). $]
To see this fix the two product labels $a,b$. They must be coprime since the displacement is two and all their primes are odd. Keep the majorant from (69) on the first position and only (75) on the second. First consider $n=a r$, $n+2=b s$. On these progressions $r$ and $s$ are both rough beyond the cube root. The length is of order $X/(a b)$. In the contribution with a further prime $q$ on the first side use instead $n=a q r'$, $n+2=b s$. We have $(a q,b)=1$ on any solution, and
#eq(81)[$ X/(a b q)>=X^(1/5). $]
Both $r'$ and $s$ still have the same roughness. In either case the two linear functions of the progression index have determinant of absolute value two. At an odd prime not dividing the fixed factors, the two forbidden residues are distinct. At primes dividing a fixed coefficient the other form supplies one excluded residue, with bounded total density loss as before.

Use the dimension-two upper sieve through $X^(1/80)$ at level $X^(1/8)$. With the shorter length in (81) the error is still negligible. Applying (71) on the first side gives the upper bound
#eq(82)[$ ll X/L^2 dot exp(C K^2) t_a/(a b), quad t_a=(log P^-(a))/L, $]
where $K$ can be taken as the larger depth. Now sum using (78)–(79) on the first side and the unweighted reciprocal bound on the second. This proves (80).

For the separate class $S$ write $E_S=D^* bold(1)_S$. The coefficients in (15) give an absolute constant bound on $E_S$. The size estimate (14) and a sixth-root upper sieve on its translate give $[abs(E_S),P]+[P,abs(E_S)] ll Z_0/l^3$.
#pagebreak()
In fact the same argument bounds the contribution with two $E_S$ factors, since the class $S$ is rough beyond the sixth root. For mixed contributions of $E$ and $E_S$, use the proof of (76) with the translated roughness of $S$ in place of primality. These estimates hold at both orientations.

== The signed terms with a fitted sum

We check one more distribution estimate. Each of $E$ and $E_S$ satisfies (24) in place of $F_f$, with an arbitrary fixed power saving. For $E_S$ this follows by splitting at $B$ in the product argument for the class $S$ on page 10. For $E$ we justify the claim from (69).

First consider the coefficient $-H(a)$ on the entire class. Split the residual factor $r$ into a prime or a product of two primes, each above $B/a$. When there are two primes, use the two orders with weight one half, excluding repetitions. Leave the last prime free, putting $a$ and the other prime into the first variable. In the term involving $J_a(q)$ fix $a q$ as the first variable and leave the other prime free. This slot is indeed prime. Its size is at most $2X/B$, and its factors must exceed $B/a>X^(1/3)$, so two factors would exceed this upper bound.

In all cases the first variable is at least $Y$ and the free prime exceeds $X^(1/3)$. In the first-variable product of $a$ and a further prime this prime is uniquely identified by being above $X^(1/3)$, while $a<=X^(3/20)$. The first coefficient may depend arbitrarily on the selected labels and on the prescribed prime and is bounded by $l^(o(1))$ by (75). On the last prime the conditions specify an interval, up to deleting a repetition. Repetitions cost a power saving even after summing the progression errors by the divisor bound applied to the shifted integers. The argument of (25)–(29) applies, using only a single interval decomposition on the free prime. This proves the distribution estimate.
#pagebreak()
Put $Z_i=E_i+E_S$ for each choice of depth, interpreting $E_S$ at that depth. Both terms of $Z_i$ have exactly zero ordinary sum. By the distribution estimate just proved, (35)–(36) give
#eq(83)[$ [Z_i,G_g], [G_g,Z_i] ll_A X L^(-A). $]
The same applies to the deleted short terms on page 15 in place of $G_g$, using the coefficient bound (54) and Cauchy's inequality. In this application the bound for $Z_i$ itself costs only $l^(o(1))$ in the trivial progression estimate.

For the prime label at the opposite position we have $D_g^*=P-G_g-E_g$ with $E_g$ the short deletion of page 15. The last assertions and (76) now give
#eq(84)[$ [Z_i,D_g^*], [D_g^*,Z_i] ll Z_0/l^3. $]
Since (80) and the estimates with $E_S$ also give $[Z_1,Z_2] ll Z_0/l^3$, expand both subtractions in
#eq(85)[$ [D_1^dagger,D_2^dagger]=[D_1^*-Z_1,D_2^*-Z_2]. $]
Using Theorem 3 proves Theorem 5. #fin

There are two different kinds of removal here. The first, in (47), has negligible correlation with every label function because of the small total size of its moduli. The second, in (60), can involve large divisors. Its contribution is bounded using (65) and the width of the interval (73). An estimate taking absolute values separately on the two terms of (72) would lose the factor $t$ in (77).

For the remaining test in (62), the score is centered on each class, only composites contribute, and the separate products of two primes above $B'$ have been removed. In particular (62) is a question about the actual order of the surviving factors, with no terminal class correction of unknown sign on the left.
#pagebreak()
= The signs on short products

There is more information in (70) than the majorant (71) uses. We change two cutoffs and keep all other conventions, including $Y$, unchanged. Write
#eq(86)[$ beta=0.34, quad B'=X^beta, quad B=X^b, quad
 0.49<=b<=1/2-3/l^3. $]
The class $S$ now includes all products of two primes above $X^beta$. We use the full range (3) throughout this section. Put
#eq(87)[$ x_d=(log d)/L, quad x=x_a, quad c=1-s/s_1, quad
 lambda'_d=lambda(d)-c mu(d). $]

*Theorem 6.* For the prime label and all squarefree $1<a<=X^(3/20)$ with $P^-(a)>Y$ and $j=omega(a)<K$, uniformly as $b$ tends to $1/2$,
#eq(88)[$ 0.47<mu(a)lambda(a)<=1+O(L^(-1+o(1))). $]
On the whole range (86), for every prime $p divides a$ we have
#eq(89)[$ abs(lambda(a)+lambda(a/p)) ll x_p. $]
The coefficient bounds here concern products strictly below the length cap. A list reaching the cap changes the lower limit for the remaining factor in (5).

To verify that Theorems 1–3 still apply, put
#eq(90)[$ g(z)=log(z(1-beta)/(beta(1-z))). $]
The estimate replacing (14) is
#eq(91)[#smallfrm[$ s=X/L (g(1/2)+O(1/L)), quad s_1=X/L (g(b)+O(1/L)). $]]
Indeed integrate $1/(t(1-t))$ for the smaller prime exponent $t$ from $beta$ to the respective upper limits. The endpoint error is justified on the next page.
#pagebreak()
For $s$ the primes up to $sqrt(X)$ give the full interval for the other prime. The extra smaller primes through $sqrt(2X)$ contribute $O(X/L^2)$ by two prime upper bounds. For $s_1$ no such extension is needed. On each full interval the prime number theorem gives relative error $O(1/L)$ on replacing the density by its value at the lower endpoint. Partial summation over the smaller prime gives (91).

Thus $g(b)$ stays bounded away from zero, $c<=0$ and $abs(c) ll 1/2-b+1/L$. The coefficient in (15) stays bounded. All product and sieve level bounds in the first three theorems are unchanged or improved. On $S$ the two variable lengths are still at least $X^beta$ up to absolute factors, sufficient in (26) and for the small conductor estimate. The proofs also allow distinct choices of $b$ at the two positions.

== Evaluation of the class means

In the range of Theorem 6, $B/a>=X^beta>Q_0$. All primes in (68) now have $H(q)=c$. Therefore (64)–(70) hold with the summand in (68) equal to $lambda'_d$. The proof of (71) was local to the divisors of $a$. It works unchanged up to the depth in (3), giving
#eq(92)[$ exp(C j^2) 2^j=L^(o(1)). $]

Write $D(x)=1+log((1-b)/(b-x))$. We claim
#eq(93)[$ N_a=X/(a L) (D(x)/(1-x)+O(1/L)), $]
#eq(94)[$ N_(a,q)=X/(a q L) (1/(1-x-x_q)+O(1/L)) $]
in (70). Indeed the prime cofactor contributes $1/(1-x)$ in the parentheses of (93). A product of two primes contributes the integral on the next page.
#pagebreak()
The smaller prime exponent ranges from $b-x$ to $(1-x)/2$, up to the same endpoint error as for (91) with $X/a$ as the interval length. Its integral is
#eq(95)[$ integral_(b-x)^((1-x)/2) (dt t)/(t(1-x-t)) =
  1/(1-x) log((1-b)/(b-x)). $]
In (94) the remaining factor is prime and exceeds $X/(a q)>=X/(a B)>B/a$. Excluding equality with $q$ costs at most one, absorbed in the displayed error. All prime counts here take place at fixed positive powers of $X$.

Multiply (70) by $N_a a L(1-x)/X$. In the term with $d divides a$ the range for $q$ is $(B/a,B/d]$. By (92)–(94) and partial summation we obtain
#eq(96)[#smallfrm[$ D(x) H(a)=sum_(d divides a) lambda'_d
 integral_(b-x)^(b-x_d) (1-x)/(t(1-x-t)) dt t + O(L^(-1+o(1))). $]]
The integrand and its first derivative are bounded uniformly, including when the interval is empty. The integral is
#eq(97)[$ log((b-x_d)/(1-b-x+x_d))+log((1-b)/(b-x)). $]
Because $a>1$, the sum of $lambda'_d$ over its divisors is $H(a)$. The second logarithm cancels the same term on the left.

Put $A(t)=1-log(b-t)$ and $C(t)=-log(1-b-t)$. We have proved
#eq(98)[#smallfrm[$ sum_(d divides a) lambda'_d (A(x_d)-C(x_(a/d)))=O(L^(-1+o(1))). $]]
At $a=1$ the left side instead equals $(1-c)D(0)$. Keeping this exceptional value is necessary to determine the signs.
#pagebreak()
== Inverting the divisor sums

For squarefree $v$ put
#eq(99)[$ calK(v)=sum_(d divides v) mu(v/d) C(x_d). $]
Convolve (98) with $mu$ over the divisors of $a$. The part containing $A$ gives $lambda'_a A(x)$, and the other part gives a divisor convolution with $calK$. Since $A(x)-calK(1)=D(x)$, we obtain
#eq(100)[#smallfrm[$ D(x) lambda'_a=(1-c)D(0) mu(a)
 +sum_(v divides a,v>1) calK(v) lambda'_(a/v)+O(L^(-1+o(1))). $]]
The extra divisor count is absorbed by (92). At the unit (100) is exact.

For $v>1$ this kernel is an iterated forward difference of $C$ at zero with increments $x_p$ for $p divides v$. If $h=omega(v)$ then
#eq(101)[#smallfrm[$ calK(v)=integral_(product_(p divides v)[0,x_p])
  (h-1)!/(1-b-sum_(p divides v)t_p)^h product_(p divides v) dt t_p >0. $]]
It follows by inversion of (99) that
#eq(102)[#smallfrm[$ sum_(v divides a,v>1) calK(v)=S_x=log((1-b)/(1-b-x))<=log(10/7)<0.357. $]]
Also $D(x)-D(0)=log(b/(b-x))>=S_x$. Thus (100) implies
#eq(103)[$ abs(lambda'_a)<=1-c+O(L^(-1+o(1))). $]
Indeed take the maximum positive excess above $1-c$ over all divisors. It is at most $0.357$ times itself plus the uniform error. This avoids a loss depending on the depth.
#pagebreak()
Multiplying (100) by $mu(a)$ and bounding the convolution in modulus now gives
#eq(104)[#smallfrm[$ mu(a) lambda(a)>= c+(1-c)(D(0)-S_x)/D(x)-O(L^(-1+o(1))). $]]
As $b$ tends to $1/2$ the lower bound is at least
#eq(105)[$ (1-log(10/7))/(1+log(10/7))+o(1)>0.47. $]
The upper bound of (88) follows from (103), on adding $c$.

Fix $p divides a$. Add (100) at $a$ and $a/p$. The two initial terms cancel. The kernel terms for $v divides a/p$, $v>1$, contain the sums $lambda'_(a/v)+lambda'_(a/(p v))$. The remaining terms have total kernel mass
#eq(106)[$ S_x-S_(x-x_p) ll x_p. $]
The diagonal difference $D(x)-D(x-x_p)$ is also $O(x_p)$. Use (103) and take the maximum of the absolute paired sums over the divisors of $a$ containing $p$. As in (103), the factor multiplying this maximum is at most $0.357$. Since $x_p>1/l^5$, this proves (89). #fin

In particular, pairing as in (72)–(73) now gives
#eq(107)[#smallfrm[$ abs(H(a))+sum_(B/a<q<=B) abs(J_a(q))/q ll 2^j x_(P^-(a)). $]]
Indeed paired terms cost $O(x_(P^-(a)))$ each, and on the unpaired intervals the summands are bounded by (103). Equation (70) and (18) give the estimate for $H(a)$.

There is a second use of (100). By varying the cutoff in (86) we can obtain cancellation simultaneously in many factors, including inside the interval endpoints in (73).
#pagebreak()
= Averaging the cutoff before taking absolute values

We now allow all depths in (3) and a fixed small power for the least factor. Put
#eq(108)[#smallfrm[$ l^(-1/2)<=delta<=1/200, quad l^(-5)<=eta<=3/20, quad
 I_delta=[1/2-2delta,1/2-delta]. $]]
Use (86). Average $b$ over $I_delta$ with the smooth probability density $W$ constructed below. Averages at opposite positions are taken independently.

For each $b$ form $D_b^*$ as in Corollary 4. Remove all of $S$ and any fixed selection of product labels
#eq(109)[$ 1<a<=X^(3/20), quad omega(a)<K, quad P^-(a)<=X^eta. $]
The selection of products is independent of $b$. Membership in a selected class can depend on $b$. Denote the average of the remaining score by $V$. The selections and depths may differ at the two positions.

*Theorem 7.* Uniformly in the indicated ranges, with $h=log(ee/delta)$,
#eq(110)[#smallfrm[$ [V_1,V_2]=T-Z_0+O(Z_0 (delta+eta delta^(-5) h^10)). $]]
If $S$ is retained on both sides, the $delta$ in the error may be omitted. The scores have ordinary sum zero and vanish at primes.

In particular choose $eta=delta^7$. The error is $O(delta Z_0)$. With either a sufficiently small fixed $delta$ or any permitted $delta$ tending to zero, a sufficient lower bound on arbitrarily large dyads is
#eq(111)[$ [V_1,V_2]>=-Z_0+sqrt(delta) Z_0. $]
The use of a fixed $delta$ here is existential. The argument below does not specify a numerical threshold for it.
#pagebreak()
== A fixed set on which to average

For a product $a$ as in (109) define a set independent of $b$,
#eq(112)[$ R_a=\{a r in I:r " squarefree", P^-(r)>X^beta\}. $]
There is at most one such representation among these $a$, since $a$ contains exactly the primes through $X^beta$ on the given row. The cofactor $r$ has one or two prime factors. On $R_a$ the score restricted to its class $I_a$, extended by zero, equals
#eq(113)[#smallfrm[$ -H_b(a)+sum_(q divides r) J_(a,b)(x_q), quad
 J_(a,b)(z)=sum_(d divides a) lambda'_d(b) bold(1)_(z+x_d<=b). $]]
The sum over $q$ uses primes only. Subscripts or arguments $b$ indicate which coefficients are used.

In fact $I_a subset.eq R_a$. On $I_a$ the identity is (69), including the case of an empty sum of contributing primes. Off $I_a$ in $R_a$ the least prime $q$ of $r$ satisfies $q<=B/a$. Then $J_(a,b)(x_q)=H_b(a)$, including at equality. The other prime exceeds $X/B>B$, so its term vanishes. This proves the zero extension without any error from moving endpoints.

Write $bar(H)(a)$ and $bar(J)_a(z)$ for the $W$ averages of these two coefficients, and put
#eq(114)[$ m(a)=abs(bar(H)(a))+2 sup_(z in Real) abs(bar(J)_a(z)). $]
Here the supremum is over the real line. The averaged contribution from the class is bounded by $m(a)$ on $R_a$ and is zero elsewhere. In particular a subsequent sieve will require no factor $q$ in its modulus.
#pagebreak()
== A uniformly analytic system

Index divisors of a fixed $a$ by subsets $E$ of its list of $j$ primes. For variable increments $t_i$, write $t_E=sum_(i in E) t_i$. Let $u_E$ be defined recursively by
#eq(115)[#smallfrm[$ D(t_E) u_E=(-1)^abs(E) D(0) g(1/2)/g(b)
 +sum_(F subset.eq E,F!=emptyset) calK(F) u_(E without F), $]]
where in (99) the divisors of $F$ are subsets with increments $t_i$. Thus $u_emptyset=g(1/2)/g(b)$. At the real prime increments $t_i=x_(p_i)$ the uniform estimate
#eq(116)[$ lambda'_d(b)=u_E+O(L^(-1+o(1))), quad d=product_(i in E) p_i $]
follows from (91), (100) and the maximum argument of (103).

All $u_E$ are analytic and bounded by an absolute constant throughout
#eq(117)[$ abs(b-1/2)<0.012, quad sum_i abs(t_i)<0.16. $]
Use logarithms continued from the real positive arguments. Indeed
#eq(118)[#smallfrm[$ Repart D(t_E)>=1+log(0.488/0.672)>0.67, quad
 Repart g(b)>=log((0.488 dot 0.66)/(0.512 dot 0.34))>0. $]]
By (101) on straight segments, the sum of the absolute kernels over nonempty subsets is at most
#eq(119)[$ log(0.488/(0.488-0.16))<0.40. $]
To see this, replace $1-b$ in the denominator by $0.488$ and each increment by its modulus, then use (102) in this positive system. The bounds (118)–(119) give the asserted uniform bound by induction.
#pagebreak()
If $i in E$ and $t_i=0$, every kernel containing $i$ vanishes. The inhomogeneous term of (115) reverses sign when this index is removed. Induction therefore gives
#eq(120)[$ u_E=-u_(E without \{i\}) quad (t_i=0). $]
This identity includes singleton subsets.

== Smoothness and simultaneous differences

Choose $W$ to be the density of a sum of independent uniform variables on $[0,w_n]$, translated to start at $1/2-2delta$, where
#eq(121)[$ w_n=delta/(n^2 sum_(k>=1) k^(-2)), quad n>=1. $]
The lengths sum to $delta$. Differentiating the first $m$ factors once each in the sense of distributions gives signed measures of total variation $2/w_n$. Two further factors give a continuous density, and the remaining probability convolution preserves continuity. Thus $W$ is smooth with
#eq(122)[$ norm(W^((m)))_1 <= (C_1/delta)^m (m!)^2. $]

For fixed $z$ replace each coefficient in $bar(J)_a(z)$ by $u_E$ and shift the integration variable by $t_E$. The result is
#eq(123)[#smallfrm[$ F(t,z)=sum_(E subset.eq \{1,...,j\}) integral_z^infinity
 W(y+t_E) u_E(y+t_E,t) dt y. $]]
We take $u_E$ to be evaluated only in the neighborhood where the density or a derivative can be nonzero. Replacing the lower endpoint by $-infinity$ gives the corresponding approximation for $bar(H)(a)$. Both errors are $O(L^(-1+o(1)))$ by (92) and (116). By (120) the function in (123) vanishes whenever any one of its increments is zero, even when the lower endpoint cuts through the support of the density.
#pagebreak()
On the real box $0<=t_i<=x_(p_i)$ take a mixed derivative in a set $J$ of $m$ distinct increments. We claim
#eq(124)[$ abs(partial_J F(t,z)) ll 2^j (C_2 j^2/delta)^m. $]
In the product rule, derivatives falling on the density contribute (122) after integration, with their number in place of $m$. For those falling on $u_E(y+t_E,t)$ use Cauchy's inequalities in each corresponding variable at radius $0.001/j$. The combined change in the first argument is at most $0.001$, and the sum of the increment moduli stays below $0.16$. Thus (117) applies wherever the differentiated density can be nonzero. Each such derivative costs a factor $1000 j$ in the Cauchy bound. The $2^m$ terms from the product rule and the $2^j$ subsets give (124).

Since $F$ vanishes on each coordinate face at zero, integrate the mixed derivative from zero in every coordinate of $J$. Choose precisely those indices for which $C_2 j^2 x_(p_i)/delta<1$. Setting $A_j=C_2 j^2/delta$, with $C_2>=1$, proves
#eq(125)[#smallfrm[$ m(a) ll 2^j product_(p divides a) min(1,A_j x_p)+L^(-1+o(1)). $]]
This estimate applies also when no differentiation is used.

== Summing over lists

Let $M$ be the sum of $m(a)/a$ over all eligible products through $X^(3/20)$ before imposing the least prime condition in (109), and $M_eta$ the sum after imposing it. The errors in (125) contribute $O(L^(-1+o(1)))$ in total, by the Euler product over $Y<p<=B$ and (19). We shall show
#eq(126)[$ M ll delta^(-2) h^4, quad M_eta ll eta delta^(-3) h^6. $]
#pagebreak()
By prime reciprocal summation,
#eq(127)[#smallfrm[$ sum_(Y<p<=X^(3/20)) min(1,A_j x_p)/p <= log A_j+C_3, quad
 sum_(Y<p<=X^eta) min(1,A_j x_p)/p ll A_j eta. $]]
For the first sum, split at $X^(1/A_j)$. Below this point use $sum_(p<=z) (log p)/p ll log z$, and above it use Mertens' estimate. For the second sum only the first bound is needed.

Thus with $B_j=2 log A_j+2 C_3$ the main parts in (125) cost at most constant multiples of
#eq(128)[$ sum_(j>=1) B_j^j/(j!), quad eta sum_(j>=1) A_j B_j^(j-1)/((j-1)!). $]
Here the second estimate marks one prime through $X^eta$. All remaining unordered prime lists are bounded by reciprocal powers divided by the corresponding factorials.

For $j<=C_4 h$ replace $A_j$ by $C_2 C_4^2 h^2/delta$ and $B_j$ by the corresponding upper value. Summing the exponential series gives (126) in this range. For $j>C_4 h$ take $C_4$ absolutely large so that
#eq(129)[$ ee B_j/(j-1)<=1/2. $]
This is possible since $B_j=2 log(1/delta)+4 log j+O(1)$. The two remaining tails in (128) are then $O(1)$ and $O(eta/delta)$ by the factorial lower bound and the convergence of $sum j^2 2^(-j)$. The earlier $L^(-1+o(1))$ error is absorbed because $eta>=l^(-5)$. This proves (126).

The factorial in (128) has allowed a depth that grows faster than $log l$. The cutoff of the derivative argument in (125) is decided separately for each prime in the list.
#pagebreak()
== Correlating the averages

Write $E_i$ for the average of the removed product classes on side $i$. The bound (114) and the upper sieve from pages 23–25, now with $r$ rough through $X^beta$ and no further prime fixed, give
#eq(130)[#smallfrm[$ [abs(E_i),P]+[P,abs(E_i)] ll Z_0 M_eta, quad
 [abs(E_1),abs(E_2)] ll Z_0 M_eta M. $]]
For example, in the double sum the two products from (112) are coprime at any solution. The two cofactor forms on the progression have determinant of absolute value two and length at least of order $X^(7/10)$. They contribute $O(X/(a_1 a_2 L^2))$ before weighting. The first bound in (130) remains valid with the prime indicator replaced by roughness through $X^beta$.

For fixed $b$ let $E_(S,b)$ denote the score on $S$. It has value $-c$ on $S_1$ and $-1$ on $S without S_1$. In particular
#eq(131)[#smallfrm[$ abs(E_(S,b)) ll delta bold(1)_S + bold(1)_(S without S_1). $]]
The first class has least prime exceeding $X^beta$. In the second the smaller prime lies in $(B,sqrt(2X)]$, with reciprocal mass $O(delta+1/L)$. Fix this prime, sieve the complementary prime and the other position as on page 24, then sum. The first term is treated with the larger prime range and bounded reciprocal mass. It follows that
#eq(132)[$ [abs(E_(S,b)),bold(1)_R]+[bold(1)_R,abs(E_(S,b))] ll delta Z_0, $]
where $R$ consists of the integers in $I$ rough through $X^beta$. This handles prime translates and pairs of terminal terms. The mixed terms with $E_i$ use (130) and the support in $R$.
#pagebreak()
For each fixed $b$ the contributions removed in forming $V_i$ have zero sum. The distribution estimate on page 26 applies to them uniformly, since (92) provides a bound by a fixed power of $L$ for the first coefficient, the remaining prime exceeds $X^beta$, and $B/a>=X^beta$. In particular the coefficient bound $l^(o(1))$ there may be replaced by $L^(o(1))$ by increasing the internal saving in (26) and (27).

We may therefore apply (83) and its version with the short deletion at any opposite cutoff in $I_delta$. Average these estimates independently over the two cutoffs. The average of (48) gives the original term $T-Z_0$ with arbitrarily small logarithmic error. The remaining terms in the double subtraction (85) are now bounded by (130)–(132), giving total error
#eq(133)[$ ll Z_0 (delta+M_eta (1+M))+O_A(X L^(-A)). $]
If $S$ is retained the first term inside the parentheses is absent. Inserting (126) proves (110). All scores have ordinary sum zero by linearity and vanish on primes. The implication in (111) follows since $delta^2 h^10=O(delta)$ and $delta=o(sqrt(delta))$ as $delta$ decreases to zero. #fin

== Which rows are still present?

There is a stronger support conclusion. For every selected $a$, the score $V$ vanishes on *all* of $R_a$. On a row outside $I_a$ in this set the smaller prime $q$ of $r$ has $a q<=B$, and the other prime exceeds $B$. Thus the longer label is precisely $a q$ even if it reaches the cap. Since $q>X^beta>Q_0$, (64) makes the original score zero there and $w_(a q)>U$ precludes any change in (47).

Consequently, after removing the full selection, any surviving row has a product of prime factors through $X^beta$ which exceeds $X^(3/20)$, has at least $K$ factors, or has least prime greater than $X^eta$. The empty product is excluded by the removal of $S$ and the zero score on primes.
#pagebreak()
== Checks of the divisor equations

At $X=2^20$ take $Y=1$, $B=1000$, $B'=700$ and $K=3$. We counted each cofactor interval directly by erasing multiples and repeated primes, and independently by the prime and two-prime alternatives. The last column gives (70) to five decimal places.
#v(5pt)
#align(center)[#table(columns:4,align:right,stroke:none,inset:(x:9pt,y:4pt),
table.hline(stroke:.6pt),
[$a$],[$N_a$],[Two primes in $r$],[$H(a)$],
table.hline(stroke:.45pt),
[2],[44,676],[6,041],[0.21957],
[3],[32,505],[5,970],[0.31354],
[5],[21,450],[4,887],[0.41398],
[6],[18,852],[4,810],[0.14694],
[7],[16,599],[4,464],[0.48649],
table.hline(stroke:.6pt))]
#v(4pt)
Using exact fractions we checked (65) in 646 cases, and (72) and (73) in 57 and 532 cases respectively. These counts include repeated uses in different classes.

Separately take $B'=135$ and $B$ in $950,970,978,990,1000$. For the same five products we checked the support rule in (113) with arbitrary rational coefficients and $H_b(a)$ their sum. Among 259,470 two-prime cofactor cases, 124,484 lay outside the moving class, including 144 at $a q=B$. Each extended value there was exactly zero.

Finally we evaluated (115) for lists of lengths one through seven at $b=0.49,0.495,0.5$. Substitution into the leading system (98), with its separate unit value, gave residuals below $10^(-40)$ for 4,572 subsets in 48-digit decimal arithmetic. We tested (120) in 1,143 cases. This last test concerns the analytic model. None of these finite calculations verifies the distribution estimates or (111).
#pagebreak()
= An absolute estimate with no cap on either list

We return to the linear midpoint of [1, p. 41]. This section uses a different score. It bypasses the label equations at long products by estimating an absolute sum with an exponential weight in the number of distinct prime factors. Both positions may have small factors and repeated primes.

Write $j(n)=omega(n)$, $x_n=log(n)/L$ and
#eq(134)[$ F(n)=sum_(d divides n) mu(d) (1-2 x_d/x_n)_+, quad C(n)=F(n)-P(n), $]
where $P$ is the prime indicator. Use $x_1=0$. Let $C_0$ agree with $C$ on squarefree integers and vanish elsewhere. Set
#eq(135)[$ r_* = 3/(2 sqrt(2)), quad kappa(r)=3/2-r sqrt(2). $]

*Theorem 8.* Fix $1<=r<r_*$ and $0<gamma<kappa(r)$. Then
#eq(136)[#smallfrm[$ sum_(n,n+2 in I) r^(j(n)+j(n+2)) abs(C(n) C(n+2)) ll_(r,gamma) Z_0. $]]
If either argument is required to have a prime factor through $X^eta$, for $0<eta<=1$, the bound is $O_(r,gamma)(eta^gamma Z_0)$. Also
#eq(137)[$ [C_0,C_0]=T+O_gamma(Z_0 L^(-gamma)) quad (0<gamma<kappa(1)). $]

The identity with a moving roughness cutoff and an absolute estimate were treated in [4, pp. 36–49], with the further small-factor estimate on pp. 57–58. Here (136) permits a simultaneous rank weight at both positions. We give a proof using the ordinary upper sieve on one progression at a time. We do not seek to improve the sharper signed error of [4, p. 72] for its particular cutoff.
#pagebreak()
== What can be discarded

On a squarefree composite $n$, complementing the divisors and using $sum_(d divides n) mu(d) log d=0$ gives
#eq(138)[$ (1-mu(n)) F(n)=0. $]
Indeed the full linear sum is zero, and the negative part is $-mu(n)$ times the positive-part sum with the Möbius coefficients retained. Since $C$ also vanishes on primes, (137) involves only even composite ranks.

Write $C_(J,eta)$ for $C_0$ restricted to $j(n)<=J$ and $P^-(n)>X^eta$. By (136)–(137), for $1<r<r_*$ and $0<gamma<kappa(r)$,
#eq(139)[#smallfrm[$ [C_(J,eta),C_(J,eta)]=T+O_(r,gamma)(Z_0(r^(-J)+eta^gamma+L^(-gamma))). $]]
Here the support at each position involves only a bounded number of factors when $J$ is fixed. The bound also permits $J$ to grow and $eta$ to decrease independently.

For example take $r=1.04$, $gamma=0.025$, $J=ceil(log L)$ and $eta=L^(-1/2)$. The choice $gamma<kappa(1.04)$ holds. It suffices to prove, on arbitrarily large dyads,
#eq(140)[$ [C_(J,eta),C_(J,eta)]>=Z_0 L^(-1/100). $]
Indeed $log(1.04)>0.039$ and $gamma/2=0.0125$. All three error terms in (139) are smaller in order. In particular one need not prove a positive fixed proportion in this test.

The cost of truncating ranks in (139) is independent of the least factor cutoff. We next establish the two estimates that separate these costs.
#pagebreak()
== Fourier estimates on products of small primes

Fix a compactly supported real function $f$ agreeing with $(1-2y)_+$ on $y>=-0.1$, smoothly cut off on the left. Its derivative has bounded variation, so with angular frequency $u$,
#eq(141)[$ abs(hat(f)(u)) ll (1+abs(u))^(-2). $]
For a squarefree $a$ with primes at most $2X$, set
#eq(142)[#smallfrm[$ g_a(y)=sum_(d divides a) mu(d) f(y+x_d), quad
 hat(g)_a(u)=hat(f)(u) product_(p divides a)(1-exp(i u x_p)). $]]
Use the $L^2$ norm on the whole real line. Put $D=l^2/L$ and define
#eq(143)[$ N_a=norm(g_a)_2, quad
 B_a(D)=norm(sup_(abs(v)<=D) abs(g_a(y+v)-g_a(y)))_2. $]
These quantities are local to this section. For any $1<s<r_*$ and $0<nu<kappa(s)$ we claim
#eq(144)[#smallfrm[$ sum_a s^(omega(a))/a N_a ll 1, quad
 sum_a s^(omega(a))/a B_a(D) ll L^(-nu). $]]
If the first sum is restricted by $P^-(a)<=X^eta$ it is $O(eta^nu)$. We set $P^-(1)=infinity$.

Decompose the Fourier transform into the block $abs(u)<1$ and dyadic blocks $U<=abs(u)<2U$ with $U>=1$. Denote the inverse transforms by $g_(a,U)$ and assign scale one also to the low block. For $w_p=min(1,U x_p)$, $w(a)=product_(p divides a) w_p$ and $rho=1/sqrt(2)$, apply Cauchy's inequality as follows.
#pagebreak()
With sums over all the indicated squarefree products, we have
#eq(145)[#smallfrm[$ (sum_a s^(omega(a))/a norm(g_(a,U))_2)^2
 <= (sum_a (s/rho)^(omega(a)) w(a)/a)
 (sum_a (s rho)^(omega(a))/(a w(a)) norm(g_(a,U))_2^2). $]]
Put $V=min(U,L)$. The logarithm of the first product is at most $(s/rho)log V+O(1)$ by the argument of (127). In the second sum use Plancherel and (142) inside the integral. We need
#eq(146)[#smallfrm[$ sum_(p<=2X) abs(1-exp(i u x_p))^2/(p w_p)
 <= 2 log V+O(log log(4+U/L)+1). $]]

For $U x_p<=1$ the squared numerator divided by $w_p$ is $O(U x_p)$, giving a bounded total. For the rest the constant part of $2-2cos(u x_p)$ gives $2 log V+O(1)$. To bound the oscillating sum write $T_1=abs(u)/L$. Up to
#eq(147)[$ P_0=exp(C_5 log^2(3+T_1)) $]
use the reciprocal prime sum in absolute value. Above $P_0$ replace the sum by its integral using the prime number theorem with error $O(v exp(-c sqrt(log v)))$ at argument $v$. The error after partial summation is bounded by a constant times
#eq(148)[#smallfrm[$ (1+T_1)(exp(-c sqrt(log P_0))+
 integral_(P_0)^infinity exp(-c sqrt(log v)) (dt v)/v), $]]
which is bounded for $C_5$ sufficiently large. The main integral is of $cos y/y$ with lower limit at least one by the condition $U x_p>1$. The low block follows directly by the small increment bound and the bounded mass for $x_p>1$.
#pagebreak()
For every sufficiently small fixed $epsilon>0$, (141), (145) and (146) imply
#eq(149)[#smallfrm[$ sum_a s^(omega(a))/a norm(g_(a,U))_2
 ll_epsilon U^(-3/2) V^(s sqrt(2)) (1+U/L)^epsilon. $]]
If $P^-(a)<=X^eta$ is imposed, the right side gains a factor $min(1,eta U)$. Indeed when $eta U<1$ mark one such prime in each Euler product. Its total cost in each is $O(U sum_(p<=X^eta)x_p/p)=O(eta U)$ by the small increment bounds. Summing (149) proves the first part of (144) and the version with a mark.

For the second part, any one block $G=g_(a,U)$ satisfies
#eq(150)[#smallfrm[$ norm(sup_(abs(v)<=D) abs(G(y+v)-G(y)))_2
 ll min(D U,sqrt(1+D U)) norm(G)_2. $]]
The linear bound follows by integrating $G'$ and using $norm(G')_2<=2U norm(G)_2$. For the other bound, on every interval of length $1/U$ the squared supremum is at most a constant times $U$ times the integral of $abs(G)^2$ plus $1/U$ times the integral of $abs(G')^2$. Cover the translates by $O(1+D U)$ such intervals, sum the squared bounds and integrate in $y$.

For $U<=L$ use the linear bound. The sum costs $O(l^2 L^(-kappa(s)))$. Above $L$ use the square root. By (149) the resulting tail is $O(l L^(-kappa(s)))$ by a geometric sum. Fourier inversion is absolutely convergent for each $a$, so the triangle inequality proves (144).
#pagebreak()
== Freezing a small part of each integer

Take $b=(1-D)/2$ and define the fixed-cutoff function
#eq(151)[$ G(n)=sum_(d divides n) mu(d) (1-x_d/b)_+. $]
We establish the estimates simultaneously for $F,G$ and $F-G$. First restrict both ranks $j,j'$ to at most $l^2$. The contribution of larger ranks to (136), also with either of the functions in (151) or their differences, is negligible. Indeed all these weights are $O(2^j)$ on one side. On ranks exceeding $l^2$ insert $exp(j-l^2)$ and use fixed divisor moments at both positions by Cauchy's inequality.

For one position fix $j>=1$, set $z=X^(0.01/j)$ and let $a$ be the product of all distinct prime divisors through $z$. Put
#eq(152)[$ k=omega(a), quad h=j-k, quad t=floor(h/8). $]
Let $e$ be the product of the $t$ smallest distinct prime factors above $z$. Then
#eq(153)[$ a<=X^0.01, quad e< X^0.13. $]
For $h>0$ the second bound follows by taking the first $t/h$ fraction in the increasing list of logarithms. For $h=0$ use $e=1$. Fix the corresponding data $j',a',e'$ at the other position.

For every squarefree divisor $d$ of $n$ with primes above $z$, the portion of $F(n)$ indexed by divisors with this large part is
#eq(154)[$ mu(d) x_n^(-1) g_a(x_d-(x_n-1)/2). $]
For $G(n)$ the corresponding expression is $mu(d)(1-D)^(-1)g_a(x_d+D/2)$. Both identities use only arguments above $-0.1$. It suffices to sum through $d<=sqrt(2X)$, including one.
#pagebreak()
Write $H_a(y)$ for one of the two nonnegative envelopes
#eq(155)[#smallfrm[$ abs(g_a(y))+sup_(abs(v)<=D) abs(g_a(y+v)-g_a(y)), $]]
#eq(156)[#smallfrm[$ D abs(g_a(y))+sup_(abs(v)<=D) abs(g_a(y+v)-g_a(y)). $]]
Use (155) for either $F$ or $G$ and (156) for $F-G$. By (154) each grouped contribution costs $O(H_a(x_d))$. Consequently for the chosen function $W$,
#eq(157)[#smallfrm[$ abs(W(n))^2 ll 2^h sum_(d divides n,d<=sqrt(2X),P^-(d)>z) mu(d)^2 H_a(x_d)^2. $]]

We bound the sum of (157) over the rows with both sets of data fixed. For a particular $d$ write $d=d_0 d_1$ with $d_0=gcdop(d,e)$. The moduli at the two positions are
#eq(158)[$ a e d_1, quad a' e'. $]
Their greatest common divisor divides two whenever the congruences are consistent. Their product is below $X^0.79$ for large $X$. On the common progression, sieve the two original linear forms through $z_*=min(z,z')$, omitting two and all primes in the moduli. Every counted row survives since its prime factors through $z_*$ are prescribed.

At each retained prime two distinct residues are forbidden. The dimension-two upper sieve at level $X^0.15$ gives a bound
#eq(159)[#smallfrm[$ ll (1+j+j')^C X/(L^2 a e d_1 a' e'). $]]
Indeed the progression length is at least a constant times $X^0.21$ and the ratio of the sieve logarithms is at least 15. The rounding cost is $X^(0.15+o(1))$.
#pagebreak()
The factor from the omitted primes in the density costs a polynomial in $1+j+j'$ since there are at most $j+j'$ distinct omitted divisors of the two inputs. One can restrict to $omega(d)<=h$ before using (159), and keep only those choices compatible with the fixed ranks. The reciprocal of $(log z_*)^2$ also costs only this polynomial times $L^(-2)$. The proof permits repetitions of any prime in either input.

== Sampling the squared envelope

For each $d_0 divides e$ we claim
#eq(160)[#smallfrm[$ sum_(d_1<=sqrt(2X)/d_0,P^-(d_1)>z)
 mu(d_1)^2/d_1 H_a(x_(d_0 d_1))^2
 ll (1+j)^C (norm(H_a)_2^2+exp(-L^(1/4))). $]]
For the unit term $x_(d_0)<=0.13$. On $0<=y<=0.2$ all the arguments used in (155)–(156) are in the affine part of $f$, by (153). Thus $g_a$ there is affine and the supremum of its differences is constant. The squared supremum of the envelope on this interval is bounded by a constant times its squared integral there, proving the unit estimate.

For $d_1>1$ distinguish a prime $p$ in $d_1$ and write $d_1=p m$. For fixed $m$ put $v=x_(d_0 m)$. Prime summation gives
#eq(161)[#smallfrm[$ sum_(z<p<=sqrt(2X)/(d_0 m)) H_a(v+x_p)^2/p
 ll j norm(H_a)_2^2+exp(-L^(1/4)). $]]
Indeed the density in $x_p$ is $1/x_p<=100 j$. The square of the envelope has supremum and total variation $O(4^k)$ on the bounded range, since $g_a$ has Lipschitz constant and supremum $O(2^k)$, and taking the indicated supremum preserves this Lipschitz bound up to a constant.
#pagebreak()
The prime number theorem remainder therefore suffices in (161) since $j,k<=l^2$ and $log z>=0.01 L/l^2$. Finally the sum of $1/m$ over the remaining squarefree products is at most
#eq(162)[$ product_(z<p<=2X)(1+1/p) ll j. $]
This proves (160), with no need to retain the ordering of the fresh primes.

== Summation over both ranks

There are $2^t$ choices of $d_0$. Combining (157)–(160) bounds the sum of $abs(W(n))^2$ on the fixed rows by
#eq(163)[#smallfrm[$ ll (1+j+j')^C X/(L^2 a e a' e') 2^(h+t)
 (norm(H_a)_2^2+exp(-L^(1/4))). $]]
Apply the corresponding estimate with the other side squared. Cauchy's inequality on the same rows now bounds the sum of absolute products. This is where one avoids paying for two extra divisors of size close to $sqrt(X)$ on the same progression.

After separating the polynomial in $j+j'$, the cost per side apart from $X/L^2$ shared between the two is given by summing
#eq(164)[#smallfrm[$ (1+j)^C r^j 2^((h+t)/2)/(a e)
 (norm(H_a)_2+exp(-L^(1/4)/2)). $]]
The exponential errors are negligible after summation by the rank restriction and ordinary reciprocal estimates.

For $s$ strictly between $r$ and $r_*$, (144) bounds the sum of $norm(H_a)_2/a$ at fixed $k$ by $O(s^(-k))$. The envelope (156) gains $L^(-nu)$ for any $0<nu<kappa(s)$. For (155) with a mark on $a$ we gain $eta^nu$ since a nonempty mark requires $eta>=log(2)/L$.
#pagebreak()
We can take $s>r$ so close to $r$ that $nu$ can be chosen above the desired $gamma$. Summing over $e$ costs at most $(C_6+log j)^t/(t!)$ by (152) and Mertens' estimate. Thus the unmarked series is bounded by a constant times
#eq(165)[#smallfrm[$ sum_(j>=1)(1+j)^C sum_(k+h=j)
 (r/s)^k r^h 2^((h+t)/2) (C_6+log j)^t/(t!), quad t=floor(h/8). $]]
This has an exponentially small tail. In detail write $r^h=(r/s)^h s^h$ and bound $s^h 2^((h+t)/2)$ by $C_7^(t+1)$. The exponential series over $t$ then costs a fixed polynomial in $j$ and the remaining geometric weight is $(r/s)^j$.

If a required prime through $X^eta$ does not divide $a$, then $j>0.01/eta$, so this tail also gives the desired saving. This proves the estimates for absolute products of $F$ or $G$, and hence (136) since $abs(C)<=abs(F)$. The same estimates hold if one or both factors are restricted to composite inputs. For a factor $F-G$ they give a saving $L^(-gamma)$ on that side.

In particular, putting $C_b=G-P$, both $C$ and $C_b$ vanish on primes. Expanding the difference of products yields
#eq(166)[$ [C,C]=[C_b,C_b]+O_gamma(Z_0 L^(-gamma)) $]
for every $0<gamma<kappa(1)$. The same error allows the squarefree restriction on the left. To see this, split repeated primes at $L^A$ with a sufficiently large fixed $A$.
#pagebreak()
Below the split use a mark with $eta=A l/L$ and an exponent between $gamma$ and $kappa(1)$. Above the split there are $O(X/L^A)$ rows by counting multiples of squares. Their weighted contribution is negligible to the required accuracy by Cauchy's inequality and fixed divisor moments for sufficiently large $A$.

== Evaluation at the fixed cutoff

Write $R=X^b=sqrt(X) exp(-l^2/2)$, $w(d)=mu(d)(1-log(d)/log(R))_+$. We need the two elementary estimates
#eq(167)[$ sum_(d " odd") w(d)/ph(d)=SS/(log R)+O_A(L^(-A)), $]
#eq(168)[#smallfrm[$ sum_(d,e, gcdop(d,e) divides 2) w(d)w(e)/(lcm(d,e))
 = SS/(log R)^2 + O_A(L^(-A)). $]]

For completeness, before inserting the linear cutoff the Dirichlet series in (167) has factor $1-p^(-u)/(p-1)$ at odd primes and factor one at two. Divide by $1/zeta(1+u)$. The resulting series has absolutely summable coefficients even after multiplying the coefficient at $m$ by $m^(1/8)$, since the linear terms in $1/p$ cancel. Its value at zero is $SS$.

In (168) the local factor before inserting the cutoffs is
#eq(169)[$ 1-(p^(-u)+p^(-v))/p +bold(1)_(p=2) p^(-u-v)/p. $]
Divide by $1/(zeta(1+u) zeta(1+v))$. The quotient has value $SS$ at zero and again its coefficients are absolutely summable with weight $(m n)^(1/8)$. Indeed at odd primes the first discrepancy from one after division has absolute weighted cost $O(p^(-7/4))$. The factors at two in both quotients have convergent geometric expansions.
#pagebreak()
Convolve back using, for $H>=2$,
#eq(170)[$ sum_(d<=H) mu(d)/d log(H/d)=1+O_A((log H)^(-A)). $]
This follows from the prime number theorem for the Möbius sum by partial summation and the simple zero of $1/zeta(1+u)$ at zero with derivative one. For quotient indices at most $sqrt(R)$ apply (170) with $H=R/m$ in the first variable and similarly in the other. Larger indices have negligible total cost by the weighted convergence, even with trivial logarithmic bounds on the inner sums. Division by $log R$ for each cutoff proves (167) and (168).

The Bombieri–Vinogradov theorem applies through $R$ with arbitrary fixed logarithmic savings, since $l^2/2$ exceeds each fixed multiple of $l$ eventually. A prime in $I$ is odd, so the shift in either direction uses (167). For the product of divisor sums the compatibility condition is precisely that of (168). There are $O(R^2)$ rounding errors. The two interval endpoints cost a negligible error in all comparisons. Consequently
#eq(171)[#smallfrm[$ [G,P], [P,G]= SS pi_I/(log R)+O_A(X L^(-A)), $]]
#eq(172)[$ [G,G]=SS X/(log R)^2+O_A(X L^(-A)). $]
Since $pi_I=X/L+O(X/L^2)$, expansion gives
#eq(173)[#smallfrm[$ [C_b,C_b]=T+Z_0 (b^(-2)-2 b^(-1))+O(Z_0/L)
 = T+O(Z_0 l^2/L). $]]
Inserting this into (166) and keeping the squarefree restriction gives (137), completing the proof. #fin

In this argument the two distinct ingredients are the ordinary level of distribution for a fixed linear cutoff and control of the absolute change at the actual midpoint. The latter also controls the rank tail before a signed estimate is applied.
#pagebreak()
= A sum with weights on the total rank

Retain starts $n,n+2 in I$ with both inputs squarefree composites of even rank. In this section a prime on the summation sign denotes this restriction. Define
#eq(174)[#smallfrm[$ k(n)=(j(n)+j(n+2)-4)/2, quad
 H_X(z)=1/Z_0 sum_n' F(n) F(n+2) z^(k(n)). $]]
Thus $H_X$ is a real polynomial and $k(n)$ is a nonnegative integer. Write $c_k$ for the coefficient of $z^k$.

*Corollary 9.* For every fixed $1<R<9/8$,
#eq(175)[$ sum_(k>=0) abs(c_k) R^k ll_R 1. $]
For $0<=theta<1$, let $m>=0$ be an integer and put
#eq(176)[$ w_m(k)=sum_(i=0)^min(m,k) binom(k,i)(1-theta)^i theta^(k-i). $]
Uniformly in $m,theta$, for $0<gamma<kappa(1)$,
#eq(177)[#smallfrm[$ 1/Z_0 sum_n' F(n) F(n+2) w_m(k(n)) =
 T/Z_0+O_(R,gamma)(((1-theta)/(R-theta))^(m+1)+L^(-gamma)). $]]
Use the convention $0^0=1$. The weights lie in $[0,1]$, equal one on $k<=m$, and decay exponentially in $k$ for fixed $m$ and $0<theta<1$.

*Proof.* Apply (136) with $r=sqrt(R)$. Then $R^k=r^(j(n)+j(n+2)-4)$, proving (175). Expand each power in $H_X$ around $theta$. The left side of (177) is the Taylor polynomial of order $m$ evaluated at one.
#pagebreak()
For each exponent the omitted part is bounded by
#eq(178)[#smallfrm[$ 0<=1-w_m(k)<=((1-theta)/(R-theta))^(m+1)
 sum_(i=0)^k binom(k,i)(R-theta)^i theta^(k-i). $]]
The sum is $R^k$. Apply (175) and then (137) to $H_X(1)$ to obtain (177). #fin

For an explicit test take
#eq(179)[$ theta=1/2, quad R=28/25, quad m=ceil(l/4), quad gamma=0.06. $]
Then the geometric ratio is $25/31$. Since $log(31/25)/4>0.053$, the error in (177) is $o(L^(-1/20))$. Hence it suffices to prove
#eq(180)[#smallfrm[$ sum_n' F(n) F(n+2) 2^(-k(n)) sum_(i=0)^min(m,k(n)) binom(k(n),i)
 >= Z_0 L^(-1/20) $]]
on unbounded dyads. There is no least prime restriction in (180).

== The first change of sign

For a semiprime $p q$ with $p<q$, $F(p q)=2 log(p)/log(p q)>0$. For rank four write the ordered relative prime logarithms as $t_1<t_2<t_3<t_4$, with sum one. Then
#eq(181)[$ F(n)=-4 max(0,min(t_1,1/2-t_4)). $]
Indeed if $t_4>1/2$ the other three factors give the full alternating difference of an affine function, hence zero. In the other case all singletons contribute and no triple does. The three smaller pair sums are $t_1+t_2$, $t_1+t_3$ and the smaller of $t_1+t_4$ and $t_2+t_3$. Substitution gives (181).
#pagebreak()
Consequently $c_0>=0$ and $c_1<=0$. More precisely, $c_0$ comes from two semiprimes, while $-c_1$ comes from a semiprime and a product of four primes all below the square root. The first coefficient with two different unordered pairs of ranks is $c_2$, with pairs $(2,6)$ and $(4,4)$.

For $m>=1$ the first two contributions in (177) have their full size. Even a strict comparison between $c_0$ and $-c_1$ needs to account for the remaining terms. In particular, for every $M>=1$,
#eq(182)[$ abs(sum_(k=0)^M c_k-T/Z_0) ll_(R,gamma) R^(-M-1)+L^(-gamma). $]
This follows directly from (175) and (137). It controls the cost of high ranks independently of any conjecture on semiprime pairs. The implied constant has not been evaluated.

== A necessary cancellation under finiteness

In the absence of any twin pair on the dyad the same argument gives
#eq(183)[#smallfrm[$ abs(sum_(i=0)^m H_X^((i))(1/2)/(2^i i!))
 ll_(R,gamma) (2R-1)^(-m-1)+L^(-gamma). $]]
This tests a combination of derivatives at a single interior point. All summands in each derivative can be evaluated on composites. No assumption on the independence of the two factor lists enters (183).

For the choice (179), a violation at the scale in (180) would rule out finiteness. Proving such a violation requires a signed estimate on the measured pairs. The absolute bound used in (178) controls the remainder alone.
#pagebreak()
= How large a discrepancy would finiteness force?

The absolute rank estimate permits a comparison with explicit signed integrals at each fixed rank. We use two families. In the first, one argument is prime. In the second, both are composite.

For $k>=0$ let
#eq(184)[#smallfrm[$ d_k=1/Z_0 sum_(n,n+2 in I, j(n)=2k+2) C_0(n) P(n+2). $]]
Either orientation can be chosen. Keep $c_k$ from (174). Define positive constants
#eq(185)[#smallfrm[$ a_k=1/(pi (2k+2)!) integral_0^(pi/2)
 (2u)^(2k+2)/(sin^2 u) dt u, quad b_k=sum_(i=0)^k a_i a_(k-i). $]]
The signed comparison values are $(-1)^k a_k$ for $d_k$ and $(-1)^k b_k$ for $c_k$. The latter combines all ranks of total length $2k+4$. In particular $a_0=2 log 2$ by integration by parts.

*Theorem 10.* If there are only finitely many twin primes, then there is an absolute integer $K_0$ such that on every sufficiently large dyad both of the following occur, possibly at different indices through $K_0$.
#eq(186)[$ d_i-(-1)^i a_i > 0.504 a_i quad "for some" quad 0<=i<=K_0, $]
#eq(187)[$ (-1)^k b_k-c_k > 0.254 b_k quad "for some" quad 0<=k<=K_0. $]
The first assertion holds in both orientations, with possibly different indices. The second involves exclusively even composite ranks.

These are one-sided differences divided by the magnitude of a signed reference. They are not assertions of relative errors in the unweighted counts. We derive the reference integrals and the constants before proving the theorem.
#pagebreak()
== Evaluation of the signed integrals

For an even length $j=2k+2$ and a list of positive real numbers $t_i$ of sum one write
#eq(188)[#smallfrm[$ A(t)=sum_(E subset.eq \{1,...,j\}) (-1)^abs(E)
 (1-2 sum_(i in E)t_i)_+. $]]
Use the ordered simplex $t_1<...<t_j$ with measure $dt t_1 ... dt t_(j-1)/(t_1 ... t_j)$. Its signed integral of $A$ equals $(-1)^k a_k$. This is the linear version of the rank integral calculation for a cubic in [5, pp. 30–32].

To see this, write $s=sum y_i$ on the positive orthant and take $t_i=y_i/s$. Integrating $s A(t)$ against $exp(-s) product_i (dt y_i/y_i)$ and dividing by $j!$ recovers the ordered integral, since $integral_0^infinity exp(-s) dt s=1$. The alternating sum of the full linear functions is zero for $j>=2$. Hence we can replace the positive parts by one half of the absolute values. Use
#eq(189)[$ abs(v)=2/pi integral_0^infinity (1-cos(u v))/u^2 dt u. $]
For each $u$ the alternating sum of exponentials is
#eq(190)[#smallfrm[$ sum_E (-1)^abs(E) exp(i u(s-2 sum_(m in E)y_m)) =
 product_(m=1)^j (2 i sin(u y_m)). $]]
After this combination the exchange of integrals is absolute. In fact the integral of $exp(-y) abs(sin(u y))/y$ on the positive line is $O(u)$ for $u<=1$ and $O(1+log u)$ otherwise. The $j$th power divided by $u^2$ is integrable for $j>=2$.
#pagebreak()
Since the integral of $exp(-y) sin(u y)/y$ is $arctan(u)$ by differentiation, the signed integral is
#eq(191)[$ (-1)^k/(pi j!) integral_0^infinity (2 arctan(u))^j/u^2 dt u. $]
Substitute $u=tan v$ to obtain (185). Taking two independent copies of the simplex integrals gives the convolution defining $b_k$. No distribution law for the factor lists at distance two has been assumed.

Put $B=sum_(k>=0) a_k$. Summing the cosine and hyperbolic cosine series gives
#eq(192)[$ sum_(k>=0) (-1)^k a_k =
 1/pi integral_0^(pi/2) (1-cos(2u))/(sin^2 u) dt u=1, $]
#eq(193)[$ B=2/pi integral_0^(pi/2) (sinh(u)/sin(u))^2 dt u < 1.983. $]
The latter integral is finite by continuity at zero and justifies absolute summation in both formulas.

Here are enclosure details for the inequality. The integrand ratio is increasing, since $sinh(u)/u$ increases and $sin(u)/u$ decreases. Use a right sum with $N=4096$ equal intervals, replacing each argument by $x=355 i/(226 N)$ for $1<=i<=N$, using $pi<355/113$. Put $v_j=x^(2j)/(2j+1)!$. Use
#eq(194)[$ (sinh x)/(sin x) <= (sum_(j=0)^10 v_j+2 v_11)/(sum_(j=0)^11 (-1)^j v_j). $]
The numerator tail decreases at least geometrically with ratio below one half. The denominator uses the alternating lower bound and is positive. Squaring and rounding each quotient upwards in units of $10^(-10)$ gives the upper sum $81213161871711/(4096 dot 10^10)$ for the average.
#pagebreak()
== Proof of the discrepancy bounds

The comparison with a prime at the second position follows from the same estimates as (166)–(171). Indeed $P<=abs(F)$, so (136) with $F$ in place of $C$ on both sides gives an exponential absolute bound also for the mixed sum. The change to $G$ on the first side costs $o(Z_0)$, and the repeated-prime split on page 52 applies unchanged. Thus for each $1<R<9/8$,
#eq(195)[#smallfrm[$ sum_(k>=0) abs(d_k) R^k ll_R 1, quad
 sum_(k>=0) d_k=2-T/Z_0+o(1). $]]
For the second identity the prime class was subtracted once on the first side. The complementary divisor identity (138) removes the odd composite ranks.

By (137), (175), (192) and (195) the two signed differences have the same total,
#eq(196)[#smallfrm[$ sum_i (d_i-(-1)^i a_i)=1-T/Z_0+o(1), $]]
#eq(197)[#smallfrm[$ sum_k ((-1)^k b_k-c_k)=1-T/Z_0+o(1). $]]
Under finiteness, each right side tends to one. Both tails tend to zero uniformly in sufficiently large $X$ by (175), (193) and (195). Choose a single $K_0$ so each absolute tail after $K_0$ is below $0.0002$, including both orientations. If either of (186) or (187) fails, the corresponding partial sum is at most
#eq(198)[$ 0.504 B < 0.9995 quad "or" quad 0.254 B^2 < 0.999, $]
respectively, by (193). This contradicts (196) or (197) for all sufficiently large $X$, proving Theorem 10. #fin
#pagebreak()
== Two sufficient conditions at fixed ranks

A useful formulation does not require a numerical value for $K_0$. Suppose there exists a common sequence $X_s$ tending to infinity with either
#eq(199)[#smallfrm[$ limsupd_(s->infinity) (d_i(X_s)-(-1)^i a_i)/a_i <= 0.504
 quad "for every fixed" i>=0, $]]
in one orientation, or
#eq(200)[#smallfrm[$ limsupd_(s->infinity) ((-1)^k b_k-c_k(X_s))/b_k <= 0.254
 quad "for every fixed" k>=0. $]]
Then the lower limit of $T/Z_0$ on that sequence is at least $1-0.504 B$ or $1-0.254 B^2$, respectively. To see this, truncate (196) or (197), pass to the limit superior of the finite sum, then let the truncation tend to infinity by the uniform absolute tails. The same sequence for all fixed ranks within the chosen condition is essential.

At the first two indices, condition (200) asks for
#eq(201)[#smallfrm[$ liminfd c_0 >= 0.746 (2 log 2)^2, quad
 limsupd (-c_1) <=1.254 dot 2 (2 log 2)a_1. $]]
No estimate for higher indices follows from these two inequalities. Also $b_k$ is the magnitude of a signed convolution. At high ranks a bound for unsigned counts cannot be inserted at this scale without a further cancellation argument.

One direct route to a weaker conclusion is still (180), which requires a single weighted sum with a decreasing margin. It avoids separate bounds at the scale of every $b_k$. The reference integrals in (185) evaluate the independent comparison only. The actual coefficients in (174) retain the fixed difference two.
#pagebreak()
== Numerical checks of the rank formulas

The following finite calculation uses $X=2^m$. For transparency the entries in the coefficient columns use the same divisor sums as (174) but a different normalization,
#eq(202)[$ Z^ast=1.320323631693739 X/L^2. $]
This avoids inserting observed prime counts into the normalization. Each row counts starts with both arguments in the dyad. The pairs column counts all pairs of squarefree composites of even ranks before weighting. The last column is the entire signed sum divided by $Z^ast$.

#v(5pt)
#align(center)[#table(columns:7,align:right,stroke:none,inset:(x:5pt,y:5pt),
table.hline(stroke:.6pt),
[$m$],[$T$],[Pairs],[$k=0$],[$k=1$],[$k>=2$],[Sum],
table.hline(stroke:.45pt),
[12],[70],[341],[1.05810],[$-0.11484$],[0],[0.94325],
[16],[666],[5,274],[1.24048],[$-0.28455$],[0.00589],[0.96182],
[20],[6,965],[84,491],[1.37754],[$-0.44763$],[0.02813],[0.95803],
table.hline(stroke:.6pt))]
#v(5pt)
For each input we factored by the smallest prime, rejected repeated prime factors, and formed (134) by enumerating subsets and comparing $d^2$ to the input with integer arithmetic. We checked the odd composite identity, the semiprime formula and (181) to absolute tolerance $2 dot 10^(-13)$. At $m=20$ the terms at $k=2$ and $k=3$ separately gave $0.028329$ and $-0.000200$ in these units.

For Taylor orders zero through four we compared the weights (176) at $theta=1/2$ with repeated polynomial differentiation. We also verified (178) by exact fractions in 16,605 cases with $0<=k<=80$. These tests check the formulas at finite scales. They do not bound the limiting discrepancies in (199)–(200).
#pagebreak()
= The first rank of variable sign

At total rank eight, (174) first sees a pair consisting of a semiprime and a product of six primes. We locate exactly when this gives a negative contribution. Use relative prime logarithms, ordered as
#eq(203)[$ a<=b<=c<=d<=e<=z, quad a+b+c+d+e+z=1, quad D=1/2-z. $]
Here the six letters denote real numbers. Write $F_6$ for the value of (188) on this list, and $u_-=max(0,-u)$.

*Proposition 11.* The negative part has the formula
#eq(204)[#smallfrm[$ (F_6)_-=4 (D-sum_(t in (a,b,c,d,e)) (D-t)_+)_+. $]]
In particular, negativity requires $1/3<z<1/2$. The sum counts entries with multiplicity. On the ordered simplex with measure from page 58 the integral $N_6$ of this negative part satisfies
#eq(205)[$ N_6<0.117. $]

*Proof of the sign formula.* Complementation among the first five entries gives
#eq(206)[$ F_6=-4 sum_(E subset.eq \{1,...,5\}) (-1)^abs(E) (D-t_E)_+, $]
where $t_E$ is the sum over $E$. Indeed for terms omitting $z$ replace $(1/2-t_E)_+$ by $(t_E-1/2)_+$ since the full affine difference is zero. Complementing then reverses the sign, and the terms containing $z$ give a second copy with that same sign.

If $D<=0$ both sides of (204) vanish. If $0<D<=a+b$ no term of length at least two contributes in (206), giving (204). When $D>=a+b$ the first two subtractions on the right of (204) already force zero. We verify that $F_6>=0$ there.
#pagebreak()
Group the original sum by subsets of $(c,d,e,z)$, retaining the two smallest increments as a double difference. For a subset of sum $s$, put $v=1/2-s$. Its factor apart from twice its sign is
#eq(207)[#smallfrm[$ v_+-(v-a)_+-(v-b)_++(v-a-b)_+
 =max(0,min(v,a,a+b-v)). $]]
When $D>=a+b$ every singleton in the residual list has $v>=a+b$. Its complementary triple has $v<=0$. Thus all odd terms vanish and the remaining terms are nonnegative. This proves (204). If the right side is positive, $D>0$ and
#eq(208)[$ D>sum_(t in (a,b,c,d,e))(D-t)_+ >=5 D-(1/2+D). $]
Therefore $D<1/6$, as claimed.

== Integrating the negative part

Set $u_i=t_i/D$ for the five smaller entries and $S=sum_i u_i$. Write $s=sum_i (1-u_i)_+$. In the open region giving a positive integrand we have
#eq(209)[$ u_i>0, quad s<1, quad D=1/(2(S-1)), quad z=(S-2)/(2(S-1)). $]
Conversely these conditions on the $u_i$ suffice. Their sum exceeds four and the sum of any four exceeds three, so $z$ is the largest relative logarithm. The absolute determinant of the map from $u$ to the first five entries is $D^5/(S-1)$ by the rank-one determinant formula. We can remove the ordering at cost $1/(5!)$ and obtain
#eq(210)[#smallfrm[$ N_6=1/30 integral_(s<1,u_i>0)
 (1-s)/((S-1)(S-2)) product_(i=1)^5 (dt u_i)/u_i. $]]
This integral counts only the negative part. In particular the signed integral $a_2$ alone would not yield it.
#pagebreak()
Separate the $k$ coordinates below one as $1-v_i$ and the rest as $1+w_i$. Thus $s=sum v_i$. For $y>0$ put
#eq(211)[$ V(y)=integral_0^infinity exp(-y w)/(1+w) dt w, $]
#eq(212)[$ H_k(y)=integral_(v_i>=0,s<1) exp(y s) (1-s)/(product_i (1-v_i)) product_i dt v_i. $]
Use $H_0=1$. The difference of the two reciprocals of $S-2$ and $S-1$ now gives
#eq(213)[#smallfrm[$ N_6=1/30 sum_(k=0)^5 binom(5,k) integral_0^infinity
 exp(-3y)(1-exp(-y)) V(y)^(5-k) H_k(y) dt y. $]]
The integrands are nonnegative. For a rational majorant use $exp(y s)<=1-s+s exp(y)$. We describe the coefficients explicitly.

For $k>=1$ set $A_(0,0)=1$, $A_(0,l)=0$ for $l>0$, and
#eq(214)[$ A_(k,l)=sum_(i=0)^l i! A_(k-1,l-i), quad
 q_l=A_(k,l)/((k+l-1)!). $]
On writing $v_i=s w_i$ with $sum w_i=1$, the angular integral of $product(1-s w_i)^(-1)$ is $sum_(l>=0) q_l s^l$ by the monomial integrals on the simplex. The sequence $q_l$ is nonincreasing. Pointwise the sum of monomials of degree $l$ multiplied by $sum w_i$ contains every monomial of degree $l+1$ at least once. Hence after multiplication by $1-s$ we have the upper polynomial
#eq(215)[$ P_k(s)=(1-s)sum_(l=0)^(M-1) q_l s^l+q_M s^M, quad M=48. $]
#pagebreak()
For $j=0,1$ put
#eq(216)[#smallfrm[$ Q_j=integral_0^1 s^(k+j-1) P_k(s) dt s =
 sum_(l=0)^(M-1) q_l/((k+l+j)(k+l+j+1))+q_M/(k+M+j). $]]
Take $U_k=Q_0-Q_1$ and $W_k=Q_1$, setting $U_0=1$, $W_0=0$. Then $H_k(y)<=U_k+W_k exp(y)$.

In (213) keep $y dt y$ for integration. After the substitution of this majorant the remaining factor is decreasing, since $V(y)$, $(1-exp(-y))/y$ and both resulting exponentials decrease. Divide every interval $[2^i,2^(i+1)]$, $-22<=i<=3$, into 512 equal parts and use left endpoint values. The resulting upper bounds, including the binomial and $1/30$, are
#eq(217)[#smallfrm[$ (0.026636,0.061173,0.024039,0.004408,0.000409,0.000016). $]]

For the tails use $H_k<=exp(y)$ since $product (1-v_i)>=1-s$. Above 16 use $V<=1/y$. Below $2^(-22)$ use $V<=log(1+1/y)$ by moving the mass of $exp(-t)$ in $integral_0^infinity exp(-t)/(y+t) dt t$ to $[0,1]$. The lower tail is bounded by
#eq(218)[$ 1/30 integral_0^(2^(-22)) y (2-log y)^5 dt y < 10^(-8). $]
The upper tail is also below $10^(-8)$. Adding these estimates proves (205). #fin

In (217) all terms were rounded outwards. The left endpoint computation uses the series and error bounds on the next page.
#pagebreak()
For $0<y<=16$ use
#eq(219)[$ V(y)=exp(y)(-gamma_"E"-log y+
 sum_(i>=1) (-1)^(i+1) y^i/(i dot i!)). $]
This is the usual exponential integral series, obtained by integrating $exp(-t)/t$ from $y$ to infinity and multiplying by $exp(y)$. The constant follows from the integral for the derivative of the gamma function at one. Stop the alternating sum at 111 for an upper bound. Enclose $exp(y)$ by its series to 111 and add one copy of its last term for the upper endpoint, since the remaining ratios are below one half.

The computation uses integer multiples of $10^(-48)$ with lower and upper rounding. Reduce logarithms to $[1,2]$ by powers of two. Use 52 terms of the series $2 sum_(j>=0) h^(2j+1)/(2j+1)$ at $h=(x-1)/(x+1)$, for a lower bound. For $log 2$ use 56 terms and bound the remaining tail by $3/3^113$. For Euler's constant use the lower bound
#eq(220)[$ gamma_"E">sum_(i=1)^N 1/i-log N-1/(2N), quad N=16384, $]
which follows by summing the trapezoidal bound for $1/t$. These conventions give an upper sum below $0.116679$ before the two tails.

== An application to actual pairs

Let $N(n)$ be $(F(n))_-$ on squarefree inputs of rank six and zero elsewhere. Put $E=C_0+N$, retaining the other conventions of (134). Then
#eq(221)[#smallfrm[$ [E,E]-[N,N]=T+4 N_6 Z_0-[N,P]-[P,N]+o(Z_0). $]]
In particular, a lower bound of $0.468 Z_0$ for the left side on arbitrarily large dyads suffices for infinitely many twin primes.
#pagebreak()
To prove (221) we give the distribution detail used again below. Let $A$ be supported on squarefree products of a fixed number of primes, at least two, all exceeding $X^u$ for fixed $u>0$. Allow a bounded Lipschitz function of the ordered relative logarithms and fixed interval restrictions on the individual prime factors. Then for any $H>0$ we have
#eq(222)[#smallfrm[$ sum_(q<=R,2 divides.not q) abs(sum_(n in I,n equiv plus.minus 2 mod q) A(n)
 -1/ph(q) sum_(n in I) A(n)) ll_(u,H,A) X L^(-H) $]]
at $R=sqrt(X) exp(-l^2/2)$, for each sign. Dependence on the weight here means dependence on its fixed regularity bounds, rank and restrictions.

Indeed take the last prime as the second variable in (25), keeping the product of the preceding primes with its unique ordered factorization as the first. For a fixed first variable the last prime is restricted to an interval. To cover the weight, first partition its logarithmic coordinate $log p/L$ into intervals of length $L^(-H-6)$, freezing just this coordinate. The change costs $O(L^(-H-6))$ pointwise since the sum of the coordinates stays bounded away from zero. Summing the trivial progression and reference bounds costs $O(X L^2)$ before this factor. The first variable determines all its own sorted factors.

Apply (25)–(29) on each interval with an enlarged saving. Both variables exceed $X^u$, and $R sqrt(X)=X exp(-l^2/2)$. For small conductors the prime number theorem in progressions applies to the last prime directly. This proves (222). The same argument works for a fixed finite sum of such weights.
#pagebreak()
For a source $A$ as above the ordinary mean divided by $X/L$ tends to the corresponding simplex integral when the restrictions are given by fixed exponent intervals. This follows by leaving the last prime free, applying the prime number theorem on its interval and summing the other primes reciprocally. First restrict the earlier exponents away from the finitely many ordering or interval boundaries by a fixed distance. Their omitted strips have measure tending to zero with that distance, since the exponents are bounded below. The factor $1/t_j$ in the density comes from the last prime.

Restrict $N$ first to $P^->X^u$, writing $N_u$ for the result. Its weight is Lipschitz by the finite sum defining it. Let $m_u$ denote the restricted integral of the negative part. From (167), (222) and the fixed cutoff (151),
#eq(223)[$ [N_u,G]= (2 m_u+o_u(1))Z_0. $]
Here $o_u(1)$ tends to zero as $X$ grows for fixed $u$. Since $N_u<=abs(F)$, the proof of (166) allows $F$ in place of $G$ and removal of repeated prime factors at the opposite position. Letting $u$ decrease to zero then costs $O(u^gamma Z_0)$ in the pair sum by (136) for $F$ on both sides, and $m_u$ increases to $N_6$. Thus
#eq(224)[$ [N,C_0]=2N_6 Z_0-[N,P]+o(Z_0) $]
and the reverse orientation holds as well. Expand (221) and apply (137). Its sufficient condition follows from the strict inequality in (205).

The change in (221) removes the unfavorable semiprime and rank-six terms completely. In the term at total rank eight the two four-factor weights already have product at least zero. The subtraction of $[N,N]$ matters at total rank twelve. Omitting it would require an additional upper bound.
#pagebreak()
= Moving every negative term beyond a growing rank

We now change the weights on composite pairs at distance two. The new weights have a nonnegative part covering *every pair* in a growing square of ranks, and a signed part with one argument of strictly higher rank. The sum over the square admits a positive lower bound by a linear sieve. The issue is the subtraction from the second part.

Use the following parameters, taking $X$ sufficiently large throughout.
#eq(225)[#smallfrm[$ J=floor(l/40), quad M=ceil(30 l), quad u=L^(-3/4), quad b=0.49, quad
 A_J=4 sqrt(pi log(2J)) 8^J. $]]
Write $E$ for the set of squarefree composites in $I$ having at most $J$ prime factors, all exceeding $X^(2u)$. Define
#eq(226)[$ C_E=bold(1)_E C_0, quad D=(C_E)_+. $]
The other argument in the signed part will be allowed to have repeated factors. Its rank, as everywhere in this section, counts distinct prime divisors.

Fix a smooth nondecreasing $chi$ which is zero through one and one from two on. For $t>=0$ put
#eq(227)[#smallfrm[$ g(t)=(1-t/b)_+^J, quad h(t)=sqrt(t) g(t) chi(t/u), quad
 Q(n)=-sum_(d divides n) mu(d)h(x_d). $]]
In particular $Q$ vanishes at primes. Write $Q_E=bold(1)_E Q$ and
#eq(228)[$ Q_H(n)=bold(1)_(J<j(n)<=M) Q(n). $]
The indices $E$ and $H$ here refer only to the two indicated restrictions. On the square define
#eq(229)[#smallfrm[$ W(n,m)= C_E(n) C_E(m)+A_J (D(n) Q_E(m)+Q_E(n) D(m)). $]]
#pagebreak()
Put
#eq(230)[#smallfrm[$ U=sum_(n,n+2 in I) W(n,n+2), quad
 V=-A_J ([D,Q_H]+[Q_H,D]). $]]

*Theorem 12.* For sufficiently large $X$,
#eq(231)[$ W(n,m)>=0 quad (n,m in I), quad U>=0.05 dot 2^J Z_0. $]
At the same time,
#eq(232)[$ U-V=T+O(Z_0 L^(-0.0012)). $]
Thus it suffices on arbitrarily large dyads to have
#eq(233)[$ V<= U-Z_0 L^(-0.001). $]
The rank of the second argument in either directed comparison making up $V$ exceeds $J$. This makes the location of the signed terms different from (180).

There is a necessary caution. If $T=0$, the ratio $V/U$ must be $1+O(2^(-J) L^(-0.0012))$. Even unconditionally the difference in (232) has bounded size in units of $Z_0$, by the dimension-two upper sieve for twins. Thus a large value of $U$ is compatible with almost complete cancellation. The proof will identify the part of $V$ forced by the correction itself.

== A sign from translations

Let $t_1,...,t_j>0$ with $j<=J$, write $a=min_i t_i$ and $t_S=sum_(i in S)t_i$. We claim
#eq(234)[#smallfrm[$ -sum_(S subset.eq \{1,...,j\}) (-1)^abs(S) sqrt(t_S) g(t_S)
 >= sqrt(a) g(a)/(2 sqrt(pi log(2 J))). $]]
The conclusion holds without a constraint on $sum_i t_i$. In particular the factor logarithms may be taken relative to $X$ exactly as in (227).
#pagebreak()
For a function $f$ on the positive half-line including zero write $T_v f(x)=f(x+v)$. Every product of at most $J$ operators $1-T_v$, $v>=0$, applied to $g$ is nonnegative. Indeed the difference is the iterated integral of $(-1)^q g^((q))$ at order $q$, and these signed derivatives are nonnegative almost everywhere up to order $J$. The derivative of order $J-1$ is locally absolutely continuous across the cutoff.

For $s>=0$ let
#eq(235)[$ B(s)= (product_(i=1)^j (1-exp(-s t_i) T_(t_i)) g)(0). $]
Expand every factor as $(1-exp(-s t_i))+exp(-s t_i)(1-T_(t_i))$. Thus the product applied to $g$ is nonnegative at every argument. Moreover, replacing a coefficient one in $1-T_(t_i)$ by $exp(-s t_i)$ can only increase the product value. To see this, the increment in that factor is $(1-exp(-s t_i))T_(t_i)$ and the remaining product is nonnegative everywhere after application to $g$.

Make the replacement at an index of minimum $t_i$ last. Using only the constant factors in the other expansions gives
#eq(236)[$ B(s)-B(0)>=g(a) product_(i=1)^j(1-exp(-s t_i)). $]
The product is at least $1/2$ for $s>=log(2 J)/a$ by the union bound. Now
#eq(237)[$ sqrt(t)=1/(2 sqrt(pi)) integral_0^infinity (1-exp(-s t)) (dt s)/s^(3/2). $]
Apply (237) to the finite sum in (234). The resulting integrand uses $B(s)-B(0)$, with the sign shown. Integrate just from $log(2J)/a$ to infinity to prove (234). #fin
#pagebreak()
On $E$ every nonunit divisor has $x_d>2u$. Thus (234) applies to $Q$ with $t_i=x_(p_i)$ and in particular $Q_E>=0$. If $a<=0.34$ then $g(a)>=4^(-J)$, giving
#eq(238)[$ A_J Q(n)>= 2^(J+1) sqrt(a). $]
An input in $E$ with $C_E(n)<0$ has rank at least four by (138) and the semiprime formula. Its least exponent satisfies $a<=x_n/4<0.34$. Pairing divisors differing by the least prime in (134) gives
#eq(239)[$ abs(C_E(n))<=2^j a/x_n<=2^J a. $]
The estimate on an input in $E$ uses the Lipschitz constant two and $2^(j-1)$ pairs. Therefore $A_J Q_E>=2(C_E)_-$ everywhere. In (229), when the first product is negative, one of the other two terms dominates its absolute value. This proves pointwise nonnegativity, including cases with an odd composite rank.

== The correction has negligible full sum

We need the following estimate for the rank-dependent source in (226). For every fixed $B>0$,
#eq(240)[#smallfrm[$ sum_(q<=X^b, 2 divides.not q) abs(sum_(n in I,n equiv plus.minus 2 mod q) D(n)
 -1/ph(q) sum_(n in I) D(n)) ll_B X L^(-B). $]]
The argument for (222) is uniform here. We give the bounds to account for the growing rank. For an input of rank $j$ the weight is bounded by $2^j$. Varying the exponent of its last prime by $Delta$ within the product range changes the weight by $O(2^j abs(Delta))$, since the logarithm in the denominator relative to $L$ is at least one. Taking a positive part preserves this bound.
#pagebreak()
For each fixed product of the previous primes there is one possible list in increasing order. The last prime lies in an interval fixed by the product range and the requirement of strict increase. Freeze its exponent on a grid of mesh $L^(-B-10)$, taking a representative inside the allowed interval when nonempty. The total error is harmless since $2^J<=L$ and the rank is at most $J$. In each grid interval the last prime still has just an interval restriction.

Both variable lengths exceed $exp(L^(1/4))$ up to constant factors. The norm in (25) for the first coefficient loses at most $2^J$. Thus (26) with a sufficiently large small-conductor threshold gives arbitrary power savings after summing the grid and the ranks. In the small conductor argument $log p>=2 L^(1/4)$ on the free prime interval, so each fixed power of $L$ is bounded by a fixed power of the endpoint logarithm. The coprimality loss in (29) costs at most a fixed logarithmic power times $exp(-L^(1/4))$. These facts prove (240).

For the reference sum we have
#eq(241)[$ sum_(d " odd") mu(d) h(x_d)/ph(d) ll_B L^(-B). $]
Indeed the first quotient on page 52 and the prime number theorem for the Möbius function give a tail $O_H((log v)^(-H))$ for $sum_(d>v,d " odd") mu(d)/ph(d)$ at every fixed $H$. Split the quotient indices at $sqrt(v)$ as for (170), using the convergence of $sum mu(d)/d$ to zero. Now $h$ has bounded variation uniformly, being a product of bounded monotone functions on $[0,b]$, and it vanishes through $X^u$ in the integer variable. Partial summation proves (241).

Only odd divisors occur opposite $D$. Combining the last two estimates with (227), including the negligible interval endpoints, proves
#eq(242)[$ A_J ([D,Q]+[Q,D]) ll_B X L^(-B). $]
#pagebreak()
== When the other argument is outside the two ranges

Write $Q_*=Q-Q_E-Q_H$. We show
#eq(243)[$ A_J ([D,abs(Q_*)]+[abs(Q_*),D]) ll Z_0 L^(-0.04). $]
First take ranks $j>M$. We have $abs(Q(n))<=2^j$, and $D(n)<=2^j$ as well. Insert $2^(j-M)$ on the high side. The total cost is at most
#eq(244)[$ ll A_J 2^(-M) X L^15, $]
by Cauchy's inequality and $sum_(n<=2X) 16^(omega(n)) ll X L^15$, using the ordinary divisor function of order sixteen. This suffices since $30 log 2>20$ and $A_J<=L^0.06$ eventually.

On the remaining rows both ranks are at most $J$. The number of such pairs, without any restriction on the sizes of their prime divisors, is
#eq(245)[$ ll Z_0 L^0.24. $]
To prove this fix the products $v,w$ of the distinct prime divisors through $z=X^(0.01/J)$ at the two positions. Each product is at most $X^0.01$. Sieve on the common progression through $z$ as in (159), omitting primes of $v w$ and two. Its length is at least a constant times $X^0.98$ whenever compatible. The upper bound is
#eq(246)[$ ll (1+J)^C X/(v w L^2). $]
This includes the possible factor two in the common divisor. The reciprocal sum at one position is at most
#eq(247)[$ sum_(k<=J) (l+C_1)^k/(k!) <= L^((1+log 40)/40+o(1)). $]
Use Mertens' estimate and the factorial lower bound at $J$. Twice the exponent is below $0.24$, proving (245).
#pagebreak()
The function $h$ of (227) satisfies, on the nonnegative line,
#eq(248)[$ abs(h(t)-h(v)) ll (1+J)sqrt(abs(t-v)). $]
Indeed $sqrt(t)chi(t/u)$ has an absolute Hölder bound of order one half, by splitting the difference at $u,2u$ and using the derivative bound on the transition interval. The other factor is bounded by one and has Lipschitz constant $J/b$. For large increments just use boundedness of $h$.

If the second input has a prime factor through $X^(2u)$, pair its squarefree divisors at the smallest prime. The two entries of each pair have opposite Möbius signs even if the input has repeated factors. From (248) we obtain $abs(Q) ll 2^J(1+J)sqrt(u)$. Consequently (245) gives cost at most
#eq(249)[#smallfrm[$ ll Z_0 L^0.24 A_J 4^J (1+J)sqrt(u)
 = Z_0 L^(0.24+(log 32)/40-3/8+o(1)). $]]
The exponent is below $-0.048$ before the $o(1)$ term. Repeated prime divisors above $X^(2u)$ cost $O(X exp(-2 L^(1/4)))$ inputs by counting square multiples. On bounded ranks through $J$ the logarithmic powers in the weights are harmless here. Prime inputs have $Q=0$. The same proof applies at the other orientation, establishing (243).

== Recovering the signed sum

By (136) with $r=1.05$ the absolute cost of ranks above $J$ in the original product is $O(Z_0 L^(-0.0012))$, since $log(1.05)/40>0.0012$. For the least factor condition use (136) separately at $r=1$, $gamma=0.08$. This costs $O(Z_0 u^0.08)$. Inserting (137) yields
#eq(250)[$ [C_E,C_E]=T+O(Z_0 L^(-0.0012)). $]
#pagebreak()
By (242) and (243) we have
#eq(251)[$ V=A_J([D,Q_E]+[Q_E,D])+O(Z_0 L^(-0.04)). $]
Substitution into (229)–(230) proves (232). In particular (251) locates a contribution to $V$ of almost exactly the size of the correction inside $U$. Any lower bound for $U-V$ must preserve this cancellation.

== Positive mass on actual pairs

It remains to prove the lower bound in (231). Restrict the first position to a semiprime $n=q r$ with $q$ prime in $(X^0.30,X^0.40]$ and $r$ prime. Write $S$ for its indicator. These integers belong to $E$ eventually, and
#eq(252)[#smallfrm[$ D(n)=C_E(n)>0.59, quad sum_(n in I) S(n) simt X/L integral_(0.30)^(0.40) (dt t)/(t(1-t))
 =X/L log(14/9). $]]
On the second position prescribe a prime $p$ and require
#eq(253)[$ X^0.01<p<=X^0.02, quad n+2=p m, quad P^-(m)>X^0.18. $]
The prime $p$ is unique. The rank at the second position is at most six for large $X$. Repeated prime factors cost a negligible number of inputs by square counting. After their exclusion, $n+2 in E$ for large $X$.

For clarity we verify that the number of these pairs is at least $0.60 Z_0$ eventually. For fixed $p$ the reference size for the sieve on $m$ is $(sum S)/(p-1)$. At an odd prime $q !=p$ the excluded density is $1/(q-1)$ by (222). At $p$ it is $1/p$ because the new modulus contains $p^2$. The prime two need not be sieved.
#pagebreak()
Apply the lower linear sieve [3] at level $X^0.47$ to each quotient. The modulus $p d$ is at most $X^0.49$. Any such modulus occurs for only a bounded number of prescribed $p$ since each exceeds $X^0.01$. The sum of absolute remainders is negligible by (222) for $S$. The density product through $X^0.18$ is asymptotic to
#eq(254)[$ SS exp(-gamma_"E")/(0.18 L), $]
uniformly in $p$, by Mertens' theorem and (11). The linear lower function for $2<s<4$ equals $2 exp(gamma_"E") log(s-1)/s$. Taking $s=0.47/0.18$ and using $sum_p 1/(p-1)=log 2+o(1)$ over (253), we obtain a lower bound in units of $Z_0$ of
#eq(255)[$ log(14/9) log 2 dot (2 log(29/18))/0.47 +o(1)>0.60. $]
The few endpoint exclusions in the dyad have negligible cost.

For these pairs the least exponent at $n+2$ lies in $(0.01,0.02]$. Equations (238) and (239) give
#eq(256)[#smallfrm[$ W(n,n+2)>=0.59 (0.20-0.02) 2^J > 0.10 dot 2^J. $]]
All remaining pairs in $U$ contribute nonnegatively. This proves (231) with room to spare, and completes Theorem 12. #fin

This use of the sieve allows every cofactor rank through five in (253). A restriction to exactly one parity of that rank would require a separate argument. The new term in (229) is effective also when the original midpoint gives zero on an odd composite.
#pagebreak()
= Separated prime factors in the compensating sum

It is possible to restrict $V$ much further. Put
#eq(257)[$ delta=10^(-8), quad k=floor(10^(-9) l). $]
Use bands of primes
#eq(258)[#smallfrm[$ calP_i=\{p: 2^i<log p<=2^(i+1)\}, quad L^delta<=2^i, quad 2^(i+1)<=L^(1-delta). $]]
Separate these bands into four lists according to $i$ modulo four. Within a list, consecutive lower endpoints in the logarithmic variable have ratio sixteen. A band is occupied by $m$ if it contains a prime divisor of $m$.

*Theorem 13.* In each term of $V$ require the input $m$ of $Q_H$ to occupy at least $k$ bands in some one list, and that no prime from the bands occurs twice in $m$. These restrictions cost $O(Z_0 L^(-0.04))$ in absolute value, including $A_J$. The retained expression admits a separated sum over products of $k$ primes as in (268) below.

Here $k$ grows, albeit slowly, and the bands may extend above the logarithmic exponent $1/2$. We use the selection idea of Hughes [6, §2] with different parameters. We need only a counting identity from that argument.

== How much can be missed?

Repeated primes from (258) cost $O(X exp(-L^delta))$ inputs, which is negligible even with the factors $A_J 2^(M+J)$. Put $z=X^(0.01/M)$. First we may discard $m$ having at least $0.001 l$ distinct prime divisors greater than $z$. In fact take the fixed constant $B=exp(10000)$ and let $r_z(m)$ count such divisors.
#pagebreak()
Expanding a product over the prime divisors and counting multiples gives
#eq(259)[#smallfrm[$ sum_(m<=2X) 2^(j(m)) B^(r_z(m))
 <=2X product_(p<=z)(1+1/p) product_(z<p<=2X)(1+(2B-1)/p)
 <=X L^(1+o(1)). $]]
Indeed the reciprocal prime mass above $z$ through $2X$ is $O(log l)$, and $B$ is fixed. On the discarded set the extra weight is at least $L^10$. Multiply by $A_J 2^J$ for the opposite input and normalization. This proves the required saving.

If every list fails, the occupied bands together have size below $4k$ in number. Fix one possible set of such indices. The eligible primes through $z$ consist of primes outside the bands and primes in the fixed occupied bands. Call this set $calP$. It satisfies
#eq(260)[$ sum_(p in calP) 1/p <= 10^(-7) l $]
for sufficiently large $X$. In fact the uncovered ends cost at most $2delta l+O(1)$ by Mertens' theorem. Each band costs at most $log 2+o(1)$ uniformly, since the first lower endpoint tends to infinity. This proves (260).

The number of possible selections is at most $L^0.001$. Indeed there are at most $2l$ bands for large $X$ and
#eq(261)[#smallfrm[$ sum_(i<=4k) binom(floor(2l),i)
 <=(4k+1)(2 ee l/(4k))^(4k) <= L^0.001. $]]
When counting each fixed selection we may drop the requirement that its listed bands are all occupied, keeping just the restriction to $calP$ at the small primes. We retain the requirement of more than $J$ distinct prime factors of $m$.
#pagebreak()
Freeze products of the distinct prime factors through $z$ at both inputs. They are at most $X^0.01$ since both ranks are at most $M$. Use (246) with $M$ in place of $J$ in the polynomial cost. At the position carrying $D$ the reciprocal sum over the products costs $L^(0.12)$ at most by (247). We may use $D<=2^J$ separately.

At the position carrying $Q_H$, the number $h$ of distinct factors through $z$ is greater than $0.024 l$, since $j(m)>J$ and $r_z(m)<0.001l$. Use $abs(Q_H(m))<=2^h 2^(0.001 l)$. The reciprocal sum including $2^h$ is at most
#eq(262)[$ sum_(h>=0.024l) (2 dot 10^(-7) l)^h/(h!) <= L^(-0.25). $]
Indeed consecutive ratios are below $10^(-5)$, and $0.024 log(0.024/(2 dot 10^(-7) ee))>0.25$. Combining (261)–(262), the total cost in units of $Z_0$ is
#eq(263)[#smallfrm[$ ll (1+M)^C A_J 2^(J+0.001 l) L^(0.12+0.001-0.25) ll L^(-0.04). $]]
This proves the first assertion of Theorem 13.

== Fourier representation

Extend $h$ from (227) by zero on the negative line. With angular Fourier frequency, write
#eq(264)[$ R_x(m)=product_(p divides m) (1-exp(i x x_p)), quad
 Q(m)=-1/(2pi) integral_(Real) hat(h)(x) R_x(m) dt x. $]
The input $m$ need not be squarefree. Only distinct prime divisors occur in the product. The next estimates specify a range of frequencies sufficient in this identity.
#pagebreak()
For any fixed integer $q>=1$, eventually $J>q$ and the product rule gives
#eq(265)[$ norm(h^((q)))_1 ll_q (1+J)^q u^(-q). $]
The constants may depend on the fixed smooth interpolation in (227). At $b$ all derivatives below order $J$ vanish from both sides. The factor $sqrt(t)$ is differentiated only at $t>=u$ on the support, proving the estimate there as well. Integration by parts with $q=1000$ shows that the integral of $abs(hat(h))$ above $abs(x)=L^0.8$ costs $O(L^(-48))$. This suffices even with $A_J 2^(J+M) X$ as the trivial bound on the remaining sum.

Conversely, if $abs(x)<=L^delta$, order one prime from each of $k$ occupied bands in the same list by decreasing size. Its $i$th member, counting from zero, has $x_p<=16^(-i)L^(-delta)$. Hence on the retained inputs
#eq(266)[$ abs(R_x(m))<=2^M 16^(-k(k-1)/2). $]
This saves every fixed power of $L$ since $k$ is proportional to $l$ asymptotically. Thus only $L^delta<abs(x)<=L^0.8$ is needed.

== Selecting a multiplier

Use the first successful list in residue order $0,1,2,3$, and the first $k$ occupied indices in that list in increasing order. For a possible selection $T'$ in list $r$ let $calA_(T')$ consist of products of one prime from each selected band. Write $omega_i(v)$ for the number of distinct prime divisors in band $i$. For a cofactor $v$ define
#eq(267)[#smallfrm[$ rho_(T')(v)=bold(1)_(calB_(T')(v)) product_(i in T') (1+omega_i(v))^(-1). $]]
#pagebreak()
The condition $calB_(T')(v)$ requires each earlier list to have fewer than $k$ occupied indices, and each unselected index of list $r$ before $max T'$ to be empty on $v$. For $m=a v$ with $a in calA_(T')$, $(a,v)=1$ and no repeated band prime in $v$, these conditions select exactly the desired list and indices. For this selection there are $product_(i in T') omega_i(m)$ possible divisors $a$. Each has weight the reciprocal of this number. This proves the multiplicity identity.

Define, for $sigma=plus.minus 2$,
#eq(268)[#smallfrm[$ B_sigma(x)=sum_(r,T') sum_v' rho_(T')(v) R_x(v)
 sum_(a in calA_(T'), (a,v)=1, a v in I)
 R_x(a) D(a v+sigma). $]]
In the primed sum require $J<j(v)+k<=M$ and no repeated band prime in $v$. Set $D=0$ outside $I$. Both the multiplicity and the product $R_x(a v)$ separate exactly because all the selected primes occur once. Every multiplier has
#eq(269)[$ log a <= 16/15 L^(1-delta). $]
Here we used the geometric spacing within a list. In particular $a=X^(o(1))$.

Combining (264) with the minus sign in (230) yields
#eq(270)[#smallfrm[$ V=A_J/pi Repart integral_(L^delta)^(L^0.8) hat(h)(x)
 (B_2(x)+B_(-2)(x)) dt x +O(Z_0 L^(-0.04)). $]]
The real part combines conjugate frequencies. This completes the proof of Theorem 13. #fin

Formula (270) has a specific target $D(a v+sigma)$, a positive part on a varying set of even ranks. Neither its coefficient nor the allowed range of bands is supplied by the prime comparison in [6, Theorem 12]. No use of that comparison is made in (270).
#pagebreak()
== What the separated estimate would have to save

Denote the integral including its factor in (270) by $I_X$. A sufficient estimate on an unbounded sequence is
#eq(271)[$ I_X<=U-Z_0 L^(-0.001). $]
Indeed (232) and (270) give $T=U-I_X+O(Z_0 L^(-0.0012))$. By (251), approximating $I_X$ by the two low-rank correction terms at their full size recovers the earlier question about the sign of $[C_E,C_E]$. The useful estimate must decide a difference at a smaller scale.

In particular (231) does not justify bounding $I_X$ by $o(U)$. Such a bound would contradict (232) and the upper sieve, even if the usual asymptotic formula for twins held. The measured cancellation is part of the problem.

== Checks of the sign and selection formulas

We checked (204) on all 38,760 nondecreasing six-term lists with entries from one through fifteen, normalizing by the sum. Integer subset differences gave 32,084 positive values, 5,004 zeros and 1,672 negative values. In every negative case the largest normalized entry lay strictly between one third and one half.

For (234) we used 900 further lists at lengths two through ten with $J$ equal to the larger of six and the length. Collecting equal integer subset sums first, we enclosed each square root by integer square roots on a mesh of $10^(-55)$. These tests checked nonnegativity and the weaker lower bound $sqrt(a) g(a)/10$ at lengths at least three. A rational lower sum for the main coefficient in (255) exceeds $0.62153$.

Finally we tested (267) on 1,000 synthetic occupancy patterns with integer multiplicative weights. There were 970 successful selections, including 733 with multiple admissible divisors. In each case the reciprocal multiplicities summed to one. These checks concern the identities only. No finite occupancy test evaluates (271).
#pagebreak()
= Evaluating the compensation by counting small factors

The change of sign on page 73 did not require information about *where* the factors lie, apart from their lower limit and the size of the smallest one. We will retain the original cap on the total number of factors but reserve a small amount of room below it. The compensating term then has a formula in terms of ordinary one-position sums.

Keep (225), including $J=floor(l/40)$ and $u=L^(-3/4)$. In this section write
#eq(272)[#smallfrm[$ Y_0=X^(2u), quad z=X^(1/l^4), quad
 w(n)=sum_(p divides n,p<=z) 1, quad R=floor(0.024 l). $]]
Write $E_R$ for the members of $E$ having $w(n)<=R$. Thus the total rank is still at most $J$. Use
#eq(273)[$ C_R=bold(1)_(E_R) C_0, quad D_R=(C_R)_+, quad
 m(f)=L/X sum_(n in I) f(n), quad Z=SS X/L^2. $]
In particular $Z_0/Z=1+O(1/L)$. We use $Z$ in the new comparison, since multiplying this last error by large normalizing coefficients without checking their size could be costly.

Use either of the two functions of $t>=0$ given by
#eq(274)[#smallfrm[$ h_(alpha,b)(t)=t^alpha (1-t/b)_+^J chi(t/u), $]]
#eq(275)[#smallfrm[$ (alpha,b)=(1/2,0.49) quad "or" quad
 (alpha,b)=(1-1/l,1/2-1/l). $]]
Let $Q_(alpha,b)$ be defined by (227) using this function, and let $Q_R$ denote its restriction to $E_R$ for the chosen parameters. With a positive coefficient $A$ put
#eq(276)[#smallfrm[$ U_R=[C_R,C_R]+ A ([D_R,Q_R]+[Q_R,D_R]). $]]
#pagebreak()
*Theorem 14.* For the first choice in (275) take $A=A_J$ from (225). For the second take
#eq(277)[$ A=2^J l^3. $]
For either choice all individual pair weights in $U_R$ are nonnegative. Moreover for every fixed $H>0$,
#eq(278)[#smallfrm[$ U_R-[C_R,C_R]= 2 A m(D_R) m(Q_R) Z+O_H(X L^(-H)). $]]
Consequently
#eq(279)[#smallfrm[$ T=U_R-2 A m(D_R) m(Q_R)Z+O(Z L^(-0.0011)). $]]
In particular the inequality
#eq(280)[$ U_R/Z >= 2 A m(D_R)m(Q_R)+ L^(-0.001) $]
on arbitrarily large dyads suffices. The right side requires only the two individual lists of values, without their ordering at displacement two.

== Counting the unprescribed large factors

For $v(n)=j(n)-w(n)$ and every fixed $B>1$ we have
#eq(281)[#smallfrm[$ sum_(n in I) B^(v(n)) <=2 X product_(z<p<=2X) (1+(B-1)/p)
 ll_B X l^(4(B-1)). $]]
This follows by expanding the product over the distinct primes of $n$. Here $log log(2X)-log log z=4 log l+o(1)$. If $w(n)<=R$ but $j(n)>J$ then $v(n)>0.001 l$. Take $B$ sufficiently large in terms of any required saving exponent. Equation (281) shows that the exceptional set costs $O_H(X L^(-H))$ for every fixed $H$. This remains true with any fixed product of divisor powers on the two inputs by Cauchy's inequality and the divisor moment bounds. We will use the same argument with any fixed positive multiple of $l$ in place of $0.001 l$.
#pagebreak()
== A uniform estimate with a small-prime restriction

Let $calS(n)$ be the set of prime divisors of $n$ through $z$. For any real function $a(S)$ of such sets with $abs(a)<=1$ write
#eq(282)[$ H_a(n)=bold(1)_(P^-(n)>Y_0) a(calS(n)). $]
Let $B_0$ be either $D$ from (226) or $D_R$. If $P_0(n)=sum_(d divides n,d<=X^b) c_d$ with $abs(c_d)<=1$ and squarefree $d$, then
#eq(283)[#smallfrm[$ [B_0,H_a P_0]= SS/X (sum_I B_0)(sum_I H_a P_0)
 +O_H(X L^(-H)) $]]
for either choice of $b$ in (275), also with the positions interchanged. The error is uniform over the functions and coefficients. In particular one may use $P_0=1$.

To prove this, the same argument as (240) applies to $D_R$ and through the slightly larger level $Q'=sqrt(X) exp(-L/(2l))$. To impose $w<=R$ simply count the primes through $z$ in the first variable, since the largest prime on a retained row has exponent at least $1/J>1/l^4$. For (26) the larger modulus range still gives an arbitrary logarithmic saving. The small-conductor argument is unchanged.

We may omit every $c_d$ with $P^-(d)<=Y_0$ by (282). Write $a_0(S)=a(S)$ if $S$ has no prime through $Y_0$, and zero otherwise. On the squarefree products $s$ of primes through $z$ set
#eq(284)[$ b_s=sum_(t divides s) mu(s/t) a_0(calS(t)), quad abs(b_s)<=2^(omega(s)). $]
Thus $H_a(n)=sum_(s divides n,P^+(s)<=z) mu(s)^2 b_s$ by finite inversion.
#pagebreak()
Truncate (284) to $omega(s)<=l^2$. This is exact if $w(n)<=l^2$ and the error otherwise costs at most $1+3^(w(n))$. The number of inputs with $w(n)>l^2$ is negligible to every fixed logarithmic power, by inserting $2^(w(n)-l^2)$ and counting divisors. The same holds in all the weighted comparisons in (283).

After multiplication by $P_0$ each modulus is $q=lcm(s,d)<=X^b z^(l^2)<=Q'$. It is squarefree. Its coefficient $c'_q$ is bounded by $5^(omega(q))$ since each prime belongs to $d$ alone, to $s$ alone, or to both, with respective costs one, two and two. Counting multiples gives
#eq(285)[$ 1/X sum_I H_a P_0=sum_q c'_q/q+O_H(L^(-H)). $]
The rounding errors have negligible total by the first moment of the divisor majorant. Applying the progression estimate just proved gives
#eq(286)[#smallfrm[$ [B_0,H_a P_0]=(sum_I B_0)sum_(q " odd") c'_q/ph(q)+O_H(X L^(-H)). $]]
Indeed $B_0$ is supported on odd inputs, so even divisors are excluded. At odd $q$ use Cauchy's inequality with the unweighted discrepancy bound and the trivial individual estimate $O(X L^C/q)$. The reciprocal sum of $25^(omega(q))$ costs only a fixed logarithmic power.

To compare (285) and (286) separate the prime factors of $s$ through $Y_0$ from those in $(Y_0,z]$. Write $s=s_0 s_1$ in that order. Exactly
#eq(287)[$ b_s=mu(s_0)b_(s_1) $]
by the zero condition on $a_0$. Neither $d$ nor $s_1$ has a prime through $Y_0$.
#pagebreak()
In the reciprocal sums only, remove the truncation on $s$. The absolute omitted tails are bounded by a fixed power of $L$ times $2^(-l^2)$. Insert $2^(omega(s)-l^2)$ and bound the resulting sum of absolute reciprocal coefficients by an Euler product with local terms $1+O(1/p)$. This works with $1/ph(q)$ as well.

We may therefore complete the $s_0$ factors in (287). Their products in (285) and (286) respectively are
#eq(288)[#smallfrm[$ product_(p<=Y_0)(1-1/p), quad
 product_(2<p<=Y_0)(1-1/(p-1)). $]]
The second divided by the first is $SS(1+O(1/Y_0))$. For the remaining modulus $q_1=lcm(s_1,d)$, all prime factors exceed $Y_0$. Before removing the truncation on $s_1$ we have $q_1/ph(q_1)=1+O(L/Y_0)$. Restoring this truncation after completing $s_0$ has the same negligible tail as above. Equations (285)–(288) prove (283). #fin

== Application to the modified square

Use $a(S)=bold(1)_(abs(S)<=R)$ and $P_0=Q_(alpha,b)$ in (283). This last function vanishes on primes. Repeated prime factors in the rough population cost $O(X/Y_0)$ before weighting and may be removed. By (281) the remaining restriction $j<=J$ costs an arbitrarily small logarithmic error, both in the ordinary sum and the pair sum. We have thus obtained (278) since $A$ costs a fixed logarithmic power.

Also (136) with $r=1.05$ shows that deleting all rows with $w>R$ from (250) costs
#eq(289)[$ ll Z_0 1.05^(-R) ll Z L^(-0.0011), $]
since $0.024 log(1.05)>0.0011$. This proves the comparison (279).
#pagebreak()
== A lower bound for the new correction

For $0<alpha<1$ the analogue of (237) is
#eq(290)[$ t^alpha=alpha/Gamma(1-alpha)
 integral_0^infinity (1-exp(-s t)) (dt s)/s^(1+alpha). $]
At a row of $E_R$ take $a$ to be its smallest prime exponent relative to $X$. Equation (236) and the same lower limit for integration yield
#eq(291)[$ Q_R(n)>= a^alpha g(a)/(2 Gamma(1-alpha) (log(2J))^alpha), $]
where $g(t)=(1-t/b)_+^J$ with the new $b$. In particular the correction is nonnegative. For the first parameters (231) gives pointwise nonnegativity on this smaller set.

For the second parameters $Gamma(1-alpha) ll l$ by the recurrence of the gamma function. For $j>=4$, $a<=x_n/j$ and
#eq(292)[$ 2^j/g(a) ll 2^J quad (4<=j<=J). $]
Indeed set $d=x_n/b=2+O(1/l)$. The function
#eq(293)[$ y log 2-J log(1-d/y) $]
is convex for $y>d$ since its second derivative is $J d(2y-d)/(y^2(y-d)^2)$. Its maximum on $[4,J]$ is at an endpoint. At four the value is $J log 2+O(1)$ since $J/l$ is bounded. At $J$ use $-J log(1-d/J)=O(1)$. This proves (292).

Since $a^alpha>=a$ and $l log(2J)=o(l^3)$, (239) and (291)–(292) give $A Q_R>=2(C_R)_-$ eventually also in the second case. Use the sign argument on page 73 to complete the proof of Theorem 14. #fin
#pagebreak()
= Size and location of the cancellation

The two changes in Theorem 14 have separate purposes. Counting only the small factors in the additional restriction gives (278). Raising the power of $t$ in (274) and moving the upper endpoint closer to $1/2$ reduce the size of the term being subtracted. We quantify this and identify the location of the leading weight in the original formula.

*Theorem 15.* Write $J$ as in (225). For the sums of Theorems 12 and 13 we have
#eq(294)[$ U/Z, quad V/Z, quad I_X/Z = 16^(J+o(J)), $]
where the order is asserted for each expression. For the two choices of Theorem 14, in the order of (275), the respective sizes are
#eq(295)[#smallfrm[$ U_R/Z=8^(J+o(J)) 2^R, quad U_R/Z=2^(J+o(J)). $]]
The product of means in (280) has the same size as $U_R/Z$ in each case.

For the original correction in (251), give pairs the nonnegative weights $D(n)Q_E(n+2)$, or the opposite orientation. On the argument $m$ carrying $Q_E$, put $a=log(P^-(m))/L$. For every fixed $epsilon>0$ the fraction of weight outside
#eq(296)[$ w(m)>(1-epsilon)J, quad abs(log(1/a)-2J)<epsilon J $]
is $O_epsilon(exp(-c_epsilon J))$ for some $c_epsilon>0$. The assertion concerns the low-rank representation (251). It is not a localization of the signed Fourier integrand at each frequency.

In contrast, in the original, uncorrected midpoint correlation the absolute contribution of all pairs with $w(m)>0.96J$ is $O(Z L^(-0.0011))$ by (136). Thus the leading mass detected by (296) can be absent from a test at the precision of (280).
#pagebreak()
== Upper bounds on individual rows

For the two exponents in (275) we have, on $E$ with $a=x_(P^-(n))$,
#eq(297)[$ 0<=Q_(alpha,b)(n) ll (1+J) a^alpha. $]
To prove the upper bound, let $B(s)$ be as on page 72. A product of at most $J$ of the operators there, with coefficients in $[0,1]$, has value between zero and one on $g$. Indeed the monotonicity used for (236) bounds it by $g$ upon reducing all coefficients to zero. For at most $J-1$ operators its derivative is bounded by $J/b$ in modulus by the same argument on $-g'$.

For $0<s<=1$ replace the coefficient at the least increment first, at cost at most $s a$. In each subsequent replacement at $t_i$ the remaining product contains the factor $1-exp(-s a)T_a$. Applied to the product of the other factors on $g$, it costs at most $s a+J a/b$ by the derivative bound. Since $sum t_i=x_n<=2$, this proves
#eq(298)[$ 0<=B(s)-B(0) ll (1+J)s a quad (0<s<=1). $]
For $s>1$ apply the same least-increment factor directly to the rest of the product defining $B(s)$. Discarding $B(0)>=0$ we obtain
#eq(299)[$ 0<=B(s)-B(0)<=min(1,s a)+J a/b. $]
Insert both bounds into (290). On the first interval use $1/((1-alpha) Gamma(1-alpha))=O(1)$. On the second split at $1/a$ for the minimum in (299). The resulting estimate is (297), uniformly for the two choices. This argument avoids paying a factor $2^j$ in the size of $Q$ at rank $j$.
#pagebreak()
We also have
#eq(300)[$ 1 ll m(D_R)<=m(D) ll 1. $]
For the lower bound take the semiprimes of (252). For the upper bound the one-position version of the proof of (136) gives $sum_I abs(F) ll X/L$. To detail the change, keep the data in (152) on one side only. In (159) the single modulus is at most $X^0.65$ for large $X$ and one residue is excluded at each prime retained in the sieve. The upper estimate is
#eq(301)[$ ll (1+j)^C X/(L a e d_1) $]
using the local notation $a,e,d_1$ of (158). The same bound without $d_1$ counts rows with the fixed data. Apply (157)–(162) first for the sum of squares, then take Cauchy with the unweighted row count. This yields (164) at one position with common factor $X/L$ and $r=1$. The series (165) converges and ranks above $l^2$ are negligible as before, proving (300).

== A reciprocal mass estimate

Return to the notation of (272). For any mask $0<=f(S)<=1$ on the set of prime factors through $z$, (282) satisfies
#eq(302)[#smallfrm[$ m(H_f)= L product_(p<=z)(1-1/p)
 sum_(s) f(calS(s))/ph(s) + O_H(L^(-H)). $]]
Here $s$ ranges over all squarefree products of primes in $(Y_0,z]$, including one, with no constraint on the product size. This follows from (284)–(285) with $P_0=1$ by completing the absolute reciprocal tail. Equivalently, in the completed finite sum each prime through $z$ is present independently with probability $1/p$, and the primes through $Y_0$ are required to be absent. The outside multiplier is comparable to $l^4$.
#pagebreak()
For $s>1$ in (302) put $a_s=x_(P^-(s))$. Uniformly for $1/4<=lambda<=5/4$ and integers $1<=k<=J$, we have
#eq(303)[$ sum_(omega(s)=k) a_s^lambda/ph(s) ll lambda^(-k). $]
To see this, fix the smallest prime $p$, and sum over the other $k-1$ primes. By reciprocal prime summation the cost is at most
#eq(304)[$ (log(1/x_p)+C_1)^(k-1)/((k-1)!). $]
Group the smallest primes by $i<=log(1/x_p)<i+1$, $i>=0$. Their reciprocal weight is bounded on each interval. Thus (303) follows on comparing the sum of $exp(-lambda i)(i+1+C_1)^(k-1)$ with the integral of $exp(-lambda v)(v+1+C_1)^(k-1)$ over $v>=0$. Each unit interval gives at least the corresponding summand times $exp(-lambda)$. Translating the integral and extending to zero costs at most a constant before the gamma integral.

It follows from (297), (302) and (303) that
#eq(305)[$ m(Q_R) ll l^C alpha^(-R). $]
For this upper bound ignore the restrictions on primes above $z$. Use $a_s^alpha$ for $s>1$ and one for $s=1$. In precisely the same way, using (283) with $P_0=1$ and (300), we have for the original $Q_E$
#eq(306)[$ [D,Q_E], [Q_E,D] ll Z l^C 2^J. $]
The mask used in (306) is the same with $J$ in place of $R$ and exponent $1/2$. No assumption on joint rank frequencies is made.
#pagebreak()
== Lower estimates and the leading exponent

Take first $k=R$. In (302) retain exactly $k$ primes in $(Y_0,z]$, all with
#eq(307)[$ l^(-4) exp(-k/alpha) < x_p <= l^(-4). $]
The lower endpoint exceeds $2u$ since $k/alpha<=0.05 l$. The reciprocal mass of this interval is $k/alpha+O(1)$, by Mertens' theorem. Summing over distinct products costs at least a constant times
#eq(308)[$ (k/alpha)^k/(k!). $]
In fact after raising the reciprocal sum to the $k$th power we may delete repeated primes with relative cost at most $binom(k,2) sum 1/(p-1)^2$ divided by the square of the reciprocal sum. This is negligible, and the unordered products divide the remaining sum by $k!$.

By (281) the cost of enforcing the total cap $J$ is negligible. Squarefree inputs may be required at negligible cost by the lower limit $Y_0$. On these inputs $a<=l^(-4)$, so $g(a)>=1/2$ eventually. Thus by (291) and (307) we have
#eq(309)[$ Q_R(n) gg l^(-C) exp(-k). $]
Combining (302), (308) and (309) with Stirling's estimate gives $m(Q_R) gg l^(-C) alpha^(-R)$. This and (305) prove (295) by Theorem 14 and (300). We used $alpha^(-R)=O(1)$ for the second choice and $T=O(Z)$.

For (294) fix any $0<tau<1$ and repeat the construction with $k=floor((1-tau)J)$ and $alpha=1/2$. Apply (283) to the indicator of this selection and $B_0=D$. The exceptions with too many factors above $z$ are negligible by (281), for each fixed $tau$.
#pagebreak()
Since $Q_E$ is nonnegative and (309) holds on the retained set, in each orientation we obtain
#eq(310)[$ [D,Q_E], [Q_E,D] gg_tau Z l^(-C) 2^k. $]
Combining (306) and (310), then letting $tau$ decrease to zero, gives $2^(J+o(J))$ in units of $Z$ for both products. Apply (251), (232) and (270). The factor $A_J=8^(J+o(J))$ gives (294).

== Concentration at the least prime

First sum (303) only through $k<=(1-epsilon)J$ with $lambda=1/2$. The resulting exponential saving compared with (310) proves the first condition in (296). This includes the empty set, which costs only a polynomial in $l$.

For the second condition, write $v=log(1/a_s)$ for $s>1$. Take $0<theta<1/4$ sufficiently small in terms of $epsilon$. In the upper estimate of (306), on $v>=(2+epsilon)J$ use
#eq(311)[$ a_s^(1/2)<= exp(-theta(2+epsilon)J) a_s^(1/2-theta). $]
By (303) the exponential rate relative to $2^J$ is at most
#eq(312)[$ -theta(2+epsilon)-log(1-2theta)<0. $]
On $v<=(2-epsilon)J$ use the exponent $1/2+theta$ and obtain $theta(2-epsilon)-log(1+2theta)<0$ for small $theta$. Both rates are negative because the derivatives at zero equal $-epsilon$. Use (310) with $tau$ sufficiently small to keep a strict exponential saving. This proves (296) and Theorem 15. #fin

In the original correction, (296) puts the smallest prime at $exp(L^(0.95+o(1)))$ in probability with respect to the stated pair weights. This is well above the lower cutoff in (225).
#pagebreak()
= A test of what the marginal formulas can decide

We now ask whether the uniform comparisons (283), coupled with the counted family (253), can force a strict inequality in (280) by positivity alone. We give a finite model on the actual integers of $I$. It changes which integers are paired. It makes no claim that this pairing is realized at distance two.

For $0<theta<1$ put $T_theta(n)=bold(1)_(P^-(n)>exp(L^theta))$. Set
#eq(313)[$ a=0.970, quad b_*=0.985, quad B=bold(1)_(P^->Y_0), $]
#eq(314)[#smallfrm[$ c=(sum_I mu^2 T_(b_*))/(sum_I mu^2 (T_a-T_(b_*))), quad
 s=mu (T_(b_*)-c(T_a-T_(b_*))). $]]
In this section $s$ is a signed function, independent of the integration parameter on page 72. We shall prove that $0<c<1$ eventually. For $-1<=lambda<=1$ define the positive measure on $I times I$ by
#eq(315)[#smallfrm[$ calJ_lambda(f,g)= SS/X sum_(n,m in I)
 B(n)B(m) f(n)g(m) (1+lambda s(n)s(m)). $]]
For a function of both entries we integrate against the same measure.

*Theorem 16.* The following statements hold for this family.

(i) For $f$ supported on $B$ and bounded by a fixed logarithmic power, and every target from (283), we have uniformly
#eq(316)[#smallfrm[$ calJ_lambda(f,H_psi P_0)=m(f)m(H_psi P_0)Z+O_H(X L^(-H)) $]]
for every fixed $H>0$, where the subscript on $H_psi$ here denotes the mask in (282). Either orientation is allowed. In particular this holds with $Q_R$ as the target for either choice in (275).
#pagebreak()
(ii) For every bounded function $f$ the value
#eq(317)[$ calJ_lambda(f,mu psi(calS_a)) $]
is independent of $lambda$ for every function $psi$ of the set $calS_a$ of prime divisors through $exp(L^a)$. This assertion is exact. It concerns the model, not a distribution estimate for the original pairs.

(iii) The family with first input in (252) and second input satisfying (253) has mass greater than $0.60 Z$ for all $lambda$ and sufficiently large $X$. Yet
#eq(318)[$ calJ_lambda(P,P)=(1+lambda) Z_0. $]
In particular the model with $lambda=-1$ has no prime pairs.

(iv) Write $U_R(lambda)$ for the integral of the pair weight in (276) against (315). For both choices of correction,
#eq(319)[#smallfrm[$ U_R(lambda)-2 A m(D_R)m(Q_R) Z
 = (1+lambda) Z_0+O(Z L^(-0.0011)). $]]
After normalizing each measure in (315) to a probability, its total variation distance from the one with $lambda=0$ is
#eq(320)[$ (8+o(1)) abs(lambda) L^(-1.47). $]

Thus even imposing every constraint in (316) and retaining the observables (317) need not distinguish the prime-free pairing from the independent one at the precision needed in (280). This is a limitation of the specified data. The pairs in (315) have no prescribed arithmetic difference.

== Two elementary cancellations

For fixed $theta<1$, the count of $T_theta$ inputs is asymptotic to $exp(-gamma_"E") X L^(-theta)$. Indeed use (30) with prime bound $exp(L^theta)$, for which the truncation lengths still cost $X^(o(1))$, then use Mertens' product formula. Imposing squarefreeness has negligible cost.
#pagebreak()
In particular $c simt L^(-0.015)$, so (315) is nonnegative. The other cancellation we need is the following. For $G=H_psi P_0$ as in (283) and $theta=a$ or $b_*$,
#eq(321)[$ sum_I mu T_theta G ll_H X L^(-H). $]
Both thresholds lie below $z$ eventually. Absorb $T_theta$ into the mask and truncate as in (284)–(285). We obtain a sum over squarefree moduli $q<=Q'$ with coefficients bounded by $5^(omega(q))$. Only primes exceeding $Y_0$ can occur in the original divisor part. For the expanded mask, primes through $Y_0$ may occur. We therefore verify the uniform estimate
#eq(322)[#smallfrm[$ sum_(n in I,q divides n) mu(n)
 =mu(q)sum_(X/q<v<=2X/q,(v,q)=1) mu(v)
 ll_H X/q L^(-H). $]]

Write $N=X/q>=sqrt(X)$ and remove coprimality by convolving $mu$ with the indicator of the whole semigroup of integers $d$ composed of primes of $q$. This is exact by the local geometric series. For $d<=sqrt(N)$ apply the prime number theorem for the Möbius sum with a larger power saving and use $sum 1/d ll L$ over this semigroup. The remaining cost divided by $N$ is at most
#eq(323)[$ ll N^(-1/4) product_(p divides q) (1-p^(-1/2))^(-1). $]
The logarithm of the product is $O(sqrt(L))$ by bounding the $i$th distinct prime below by $i+1$ and using $omega(q) ll L$. This proves (322). Summation with the stated coefficients costs only a fixed logarithmic power, proving (321).
#pagebreak()
By (314) we have $sum_I s G ll_H X L^(-H)$. Inserting this in (315) proves (316). The removal of the few exceptional inputs to pass from the masked divisor sum to $Q_R$ was justified on page 89 and uses absolute values. On the support of $s$ the set $calS_a$ is empty, so
#eq(324)[$ sum_I s mu psi(calS_a)=psi(emptyset) sum_I s mu=0 $]
by (314). This proves (317). The prime value of $s$ is $-1$, proving (318).

== The counted family survives

For (253) keep only the cases where $m$ there is prime or a product of two distinct primes exceeding $X^0.18$. All these inputs and those of (252) are rough through $exp(L^(b_*))$ for large $X$. The first input therefore has $s=1$. On the second, $s=1$ for a prime remaining cofactor and $s=-1$ for two remaining primes.

The ordinary masses of these two choices in units of $X/L$ are respectively
#eq(325)[#smallfrm[$ integral_(0.01)^(0.02) (dt t)/(t (1-t)), quad
 integral_(0.01)^(0.02) log((1-t-0.18)/0.18)/(t (1-t)) dt t, $]]
up to $o(1)$. For the second use the integration of (95) at lower limit $0.18$. Each integral exceeds $log 2$, since the logarithm in the second exceeds one. In the mixture they have coefficients $1+lambda$ and $1-lambda$. By (252) the mass divided by $Z$ is therefore at least
#eq(326)[$ 2 log(14/9) log 2+o(1)>0.60. $]
All these pairs also fall within the two restrictions defining $E_R$ for large $X$. In particular the comparison retains the large-weight subset used in (256).
#pagebreak()
== What changes in the midpoint product

We claim
#eq(327)[#smallfrm[$ m(C_R)=1+O(L^(-0.0011)), quad
 m(s C_R)=1+O(L^(-0.0011)). $]]
Indeed by the one-position version in (300) we may include a rank weight $1.05^j$ in the bound for $abs(F)$, or impose a marked prime through $X^eta$ with saving $eta^0.08$ without the rank weight. Both follow with the same proof, using the corresponding choices in (165). Thus the rank and least prime restrictions on $C_R$ cost $O(L^(-0.0011))$ in ordinary mass, as on page 89. Repeated primes above $Y_0$ have negligible cost.

For the unrestricted ordinary mean of $F$ sum (134) over multiples of each $d<=sqrt(2X)$. Partial summation, using monotonicity in the input at fixed $d$, replaces each such sum by its integral divided by $d$ with error $O(1)$. Therefore
#eq(328)[#smallfrm[$ sum_I F= integral_X^(2X) 2/(log v)
 sum_(d<=sqrt(v)) mu(d)/d log(sqrt(v)/d) dt v +O(sqrt(X)). $]]
By (170) the result is $2 X/L+O(X/L^2)$. Subtracting the prime indicator proves the first estimate of (327). On the support of $C_R$ the Möbius sign equals one. To pass to $s C_R$ it therefore suffices to discard an absolute error bounded by twice the marked cost through $exp(L^(b_*))$. This is $O(L^(-0.015 dot 0.08))$, proving the second assertion.

Using (327) in (315) gives
#eq(329)[$ calJ_lambda(C_R,C_R)=Z(m(C_R)^2+lambda m(s C_R)^2). $]
Now apply (316) to the two terms involving $Q_R$. The error there absorbs the factor $A$. This proves (319).
#pagebreak()
== Total variation and the remaining question

Let $nu$ be the uniform probability on $B=1$. In the notation of (314) put $d=integral s dt nu$ and $v=integral abs(s) dt nu$. Equation (321) gives $d=O_H(L^(-H))$ for every fixed $H$. By (314) and the rough counts on page 98,
#eq(330)[#smallfrm[$ v= (2+o(1)) (sum_I T_(b_*))/(sum_I B)
 = (4+o(1)) L^(-0.735). $]]
Here $log Y_0=2L^(1/4)$ and the balancing term contributes the same absolute mass as the first term, up to negligible square factors. The normalized density of (315) relative to $nu times nu$ is
#eq(331)[$ (1+lambda s(n)s(m))/(1+lambda d^2). $]
Subtract one, integrate the absolute value and divide by two. The answer is $abs(lambda)(v^2+O(d^2))/(2(1+lambda d^2))$, proving (320) and completing the proof of Theorem 16. #fin

The two cutoffs in (313) serve different purposes. Restricting the sign to the higher cutoff preserves its value on most of the absolute midpoint mass. The lower interval balances every measurement in (317). This explains why a parity estimate that leaves a relatively small rough subset unresolved may still lose almost the whole midpoint signal.

For the true shift, define the measured excess
#eq(332)[$ E_X=U_R/Z-2 A m(D_R)m(Q_R). $]
In (280) it is enough to find $E_X>=L^(-0.001)$ on an unbounded sequence. In the pairing with $lambda=-1$, the analogous excess is $O(L^(-0.0011))$. A method using (283) must therefore also retain arithmetic information that distinguishes the actual displacement from this pairing.
#pagebreak()
== Finite verification of the changes

We tested (284) on all 256 subsets of the first eight primes with twelve assignments of the mask and the divisor coefficients. The calculations verified inversion, multiplication by least common multiples, (287) and the completion identity in (302) with exact fractions. In the check of (288) the denominators above the first three primes were held fixed. Replacing every large-prime reciprocal totient by the ordinary reciprocal is an estimate in (283) and would give a false exact identity on these small examples.

For (292) we tested the envelope $x_n=1+1/l$ at $l=40 J$, for $4<=J<=120$ and $4<=j<=J$, with rational arithmetic. In all 6,903 cases the quotient in (292) was below $64 dot 2^J$. On 450 positive lists of lengths two through ten, normalized to sum one, we evaluated the second kernel in (275) with 58-digit arithmetic and the lower transition omitted as in (291). All the results were nonnegative. For lengths at least three the weighted value exceeded twice the absolute midpoint value whenever that value was nonzero. There were 95 negative midpoint cases.

Finally take the odd inputs of $(65536,131072]$ and replace the two roughness thresholds in (314) by the primes shown below. Entries count only squarefree inputs when forming $c$.
#align(center)[#table(columns:3,align:center,stroke:none,inset:(x:14pt,y:4pt),
table.hline(stroke:.6pt),[Lower cutoff],[Upper cutoff],[$c$],
table.hline(stroke:.4pt),
[3],[53],[527/645],[5],[97],[605/672],[7],[151],[3500/3763],
table.hline(stroke:.6pt))]
The check of (324) was made separately for every set of small prime divisors. At $lambda=-1,-1/2,0,1/2,1$ we checked nonnegativity and normalization by grouping the integers by their exact score. The restriction $c<=1$ must be checked at a toy scale. Some smaller cutoffs fail it, although it holds eventually in (314).
#pagebreak()
= Rearranging the actual integers in residue classes

In (315) an integer can be paired with many others. We now keep the actual two lists from the shift by two and use bijections. The second integer assigned to a row retains all its small prime divisors, a short interval and its residue modulo a large prime. The prime-pair count can still vary from zero to twice its independent reference. We specify the information retained by these bijections, then isolate a statistic that uses the actual ordering.

Write $I'= \{n:n,n+2 in I\}$ and put
#eq(333)[#smallfrm[$ Y=exp(L^0.985), quad z=X^(1/l^4), quad K=floor(l^2), quad
 Q=X exp(-10L/l^2). $]]
Use sufficiently large $X$, so $Y<z$. Partition $I'$ into $ceil(L^100)$ consecutive intervals $B$ of lengths differing by at most one. This fixed power of $L$ may be increased to any larger fixed power throughout. For $v in I$ let
#eq(334)[$ r(v)=product_(p divides v,p<=z) p. $]
We call a row active if both integers are rough through $Y$ and the two products in (334) each have at most $K$ factors. Partition active rows by the data
#eq(335)[$ c=(B,r(n),r(n+2)). $]
For a prime $q in [Q,2Q]$ subdivide each such cell by $n mod q$.

For a permutation $pi$ of $I'$ write
#eq(336)[$ [f,g]_pi=sum_(n in I') f(n) g(pi(n)+2), quad T_pi=[P,P]_pi. $]
We consider only permutations fixing the nonactive rows and mapping each subdivided cell to itself. Thus both inputs are the original integers, each used once in its own position. The new displacement is congruent to two modulo $q$, and can differ from two by at most the length of one interval.
#pagebreak()
*Theorem 17.* Apart from $O_H(Q L^(-H))$ exceptional primes for each fixed $H>0$, there are permutations $pi_(-)$ and $pi_(+)$ of this kind with
#eq(337)[$ T_(pi_(-))=0, quad T_(pi_(+))=2Z_0+O(X/L^4). $]
On active rows $pi_(-)$ pairs opposite signs up to negligible exceptions. The second permutation agrees with the first except where $r(n)=r(n+2)=1$. There it pairs equal signs up to negligible exceptions. In all power savings of this type below, the exponent can be prescribed arbitrarily before choosing the primes and permutations.

For $f$ any one of $P,D,D_R,C_R$ and every target $G=H_psi P_0$ of (283) with $d<=X^(1/2-1/l)$ in $P_0$, both permutations have
#eq(338)[#smallfrm[$ [f,G]_pi=[f,G]+O_H(X L^(-H)), quad
 [G,f]_pi=[G,f]+O_H(X L^(-H)). $]]
The two orders use the same permutations, uniformly over the masks and coefficients. The assertion includes $G=Q_R$ in either choice of Theorem 14. The errors allow the auxiliary residue classes to be recombined. No individual bound of this strength in every single residue is asserted.

Let $U_R(pi)$ denote (276) using (336). Then
#eq(339)[#smallfrm[$ U_R(pi_(plus.minus))/Z-2A m(D_R)m(Q_R)
 = (1 plus.minus 1) Z_0/Z+O(L^(-0.0011)). $]]
In (339) take the upper sign for $pi_(+)$ and the lower for $pi_(-)$. The counted family of (252)–(253) still has more than $0.60 Z$ pairs in either arrangement.

We use $O_H(X L^(-H))$ interchangeably with the word negligible in this proof. Fixed logarithmic losses may be paid by increasing internal saving exponents. Use $abs(B)$ for the number of starts in $B$.
#pagebreak()
== Coarse cells and weighted counts

Write $c=(B,r,s)$ and put
#eq(340)[$ V_z=product_(p<=z)(1-1/p), quad nu(r)=V_z/ph(r). $]
The labels $r,s$ are squarefree products of at most $K$ primes in $(Y,z]$, including the unit. They are coprime on a nonempty cell. Each is at most $X^(1/l^2)$. We first work without the subdivision modulo $q$.

For a weight $f$ at the first position define $M_(B,r)(f)$ to be its sum over $n in B$ with $r(n)=r$. Define the second version over $B+2$ similarly. Write $N_c$ for the cell size, and use
#eq(341)[$ S_c(f)=sum_(n in c) f(n), quad S'_c(g)=sum_(n in c) g(n+2). $]
In addition to the weights of the theorem we use the constant one and the three indicators from (252) and (325). The last two indicators require a unique prime in the prescribed band with either one or two distinct primes above $X^0.18$ in the cofactor. Take squarefree inputs for all three indicators. All nonconstant weights just listed are supported on a single Möbius sign.

Let $d$ be squarefree, $d<=X^(1/2-1/l)$, and write $d=d_0 d_1$, $d_0=r(d)$ with (334) extended to divisors. Define
#eq(342)[$ b_s(d)=bold(1)_(d_0 divides s)/d_1. $]
We claim the comparisons
#eq(343)[#smallfrm[$ N_c approx SS abs(B)nu(r)nu(s), quad
 S_c(f) approx SS M_(B,r)(f)nu(s), $]]
#eq(344)[#smallfrm[$ sum_(n in c,d divides n+2) f(n) approx b_s(d) S_c(f), quad
 sum_(n in c,d divides n+2) mu(n+2) approx 0. $]]
#pagebreak()
Here $approx$ means that absolute errors summed over cells, and also over $d$ in (344), have negligible total. All statements hold in the reverse orientation, with $r,s$ interchanged. We include the details of summation over the labels since a pointwise estimate for a single label need not suffice.

Repeated factors above $Y$ cost $O(X/Y)$ inputs in either position, so can be dropped or restored even with fixed divisor powers on both inputs. The cost remains negligible. A condition that all primes other than the prescribed ones exceed $z$ can be expanded by inclusion and exclusion through $K$ factors. Whenever the truncation differs from the exact condition one integer has more than $K$ distinct prime divisors. The number of such inputs, with any fixed divisor powers, is negligible by (244) with a larger rank threshold. In estimates summed over label choices the number of candidate labels on a fixed input is at most a divisor power. The truncated sums and the number of possible $d$ dividing the other position cost only further fixed divisor powers.

For $f=1$, require $r divides n$ and $s d_1 divides n+2$, and sieve both positions through $z$ except for the prescribed factors. If $d_0$ does not divide $s$, the count is zero. The Chinese remainder theorem gives the main density, for compatible labels,
#eq(345)[#smallfrm[$ 1/(r s d_1) dot 1/2 product_(2<p<=z,p divides.not r s) (1-2/p)
 = SS nu(r) nu(s)/d_1 (1+O(L/Y)). $]]
At a prime dividing $r s$ its assigned congruence already excludes it from the other input. The displayed approximation uses that every such prime exceeds $Y$. The combined rounding cost is $X^(1/2+o(1))$ since the labels and both extra sieve products have size at most $X^(1/l^2)$ and there are only logarithmically many intervals up to a fixed power of $L$.
#pagebreak()
For main terms, extending the truncated sieve to the full local products has negligible cost by the factorial tail with prime reciprocal sum $O(l)$. At incompatible labels the omitted product reference is negligible in total by summing $1/(p-1)^2$ over shared primes $p>Y$. These arguments permit fixed divisor powers on the labels and on the moduli. The reciprocal products still cost fixed powers of $L$ and the rounding cost stays $X^(1/2+o(1))$. In particular
#eq(346)[$ sum_d b_s(d) ll L tau(s), $]
where $tau$ is the ordinary divisor function. Thus we can replace the main term of a count by the measured count in (344) using (343) with this additional weight.

== With a prescribed first label

For the nonconstant sources first write $n=r v$, $P^-(v)>z$. We may restrict $v$ to squarefree numbers. For the sources $P,D,D_R,C_R$ or the indicators supported on products of two or three primes, the following progression estimate holds for each prescribed $r$. Write $F_r(v)=f(r v)$ with these restrictions, on the interval $r v in B$. Put $H_r=X/r$. For every fixed $A$,
#eq(347)[#smallfrm[$ sum_(m<=X^(1/2-1/l+2/l^2))
 max_(a mod m,(a,m)=1) abs(sum_(v equiv a mod m) F_r(v)
 -1/ph(m) sum_v F_r(v)) ll_A H_r L^(-A). $]]
Here $v$ must have at least one prime factor. For a single prime use maximal Bombieri–Vinogradov and partial summation. The weights are bounded by fixed powers of $L$ and have at most that much variation on the last prime interval, by the estimates on page 73. The modulus bound lies below $sqrt(H_r)$ by a factor saving every power of $L$.
#pagebreak()
For two or more factors of $v$, leave the largest prime free. Both variable lengths are at least $z$ up to a constant. The proof of (240) now applies at scale $H_r$, since $r$ is fixed and the earlier primes have a unique ordered factorization. The maximum in (347) is permissible since the character coefficients of all reduced residues have modulus one. The coprimality loss in replacing the principal character is negligible by (29) with $z$ as the lower cutoff. The residue is allowed to depend on $r$.

For $d_0 divides s$, use the condition $s d_1 divides n+2$. Sieve the second integer through $z$, omitting the primes of $r s$ and two. Any repeated prime of $s$ costs a negligible error as before. The sieve modulus $t$ is at most $X^(1/l^2)$ after truncation. The condition on $v$ is a reduced class modulo $s d_1 t$, within (347). The number of decompositions of this modulus, including the choice of $d_0$, is bounded by a fixed divisor power.

To absorb any such power in (347), use Cauchy's inequality between the summed discrepancy and its trivial pointwise bound $O(H_r L^C/m)$ times the square of the multiplicity. The reciprocal divisor moment loses only a fixed logarithmic factor. Sum $H_r$ over $r$ with at most the same kind of loss. The sources are odd, so no condition at two is needed. The main multiplier of $M_(B,r)(f)$ is consequently
#eq(348)[#smallfrm[$ 1/ph(s d_1) product_(2<p<=z,p divides.not r s)
 (1-1/(p-1))= SS nu(s)/d_1 (1+O(L/Y)). $]]
This also handles $d=1$ and proves the two assertions involving $f$, by (346). A target label incompatible with the prescribed source costs a negligible sum of reference terms, as on page 108, using $abs(M_(B,r)(f)) ll L^C X/r$.
#pagebreak()
== The sign with a divisor prescribed at the same input

For the second part of (344), put $b=s d_1$, assuming $d_0 divides s$. Write $n+2=b v$ with $P^-(v)>z$. After excluding repeated factors the sign is $mu(b) mu(v)$. We can drop the condition $(v,b)=1$ here with negligible total error. An offending input is divisible by a repeated prime above $Y$ and all multiplicities are bounded by divisor powers.

For the weight $mu(v) bold(1)_(P^-(v)>z)$ on $b v in B+2$, with $N=X/b>=X^0.49$ for large $X$, the analogue of (347) through $X^(2/l^2)$ holds with denominator scale $N$ and main term zero. To verify the progression part first separate primes, then products of at least two primes as on page 109. The sign is constant at fixed rank, and there are at most $2l^4$ possible ranks because the least prime exceeds $z$.

For the zero main term expand roughness through $K$ factors. The tail is negligible on the whole dyad of size $N$ by the divisor moments as on page 107. Each surviving modulus is at most $X^(1/l^2)$, so (322) applies with $N$ as scale and arbitrary interval endpoints inside the dyad. The sum of reciprocal moduli is logarithmically bounded. The main term is thus $O_A(N L^(-A))$ for every fixed $A$.

Impose the other label $r$ by requiring $r divides b v-2$ and sieving as on page 109. Keep the oddness of $v$ in the source. The combined modulus in $v$ is at most $X^(2/l^2)$. The preceding estimate suffices since $sum_b X/b ll X L$, and fixed divisor powers cover the multiplicities. This proves (344) for the sign, including the unweighted balance obtained by taking $d=1$. The same proof applies interchanging the two positions. #fin
#pagebreak()
== Subdivision by a large prime

The number $N$ of coarse cells is at most
#eq(349)[$ N<=L^101 X^(2/l^2). $]
For any list $w(n)$ on starts bounded by a fixed power of $L$, let $W_(c,a)$ denote its sum in $c$ on $n equiv a mod q$ and $W_c$ its sum in $c$. For all but a negligible proportion of primes $q in [Q,2Q]$ we have
#eq(350)[$ sum_c sum_(a mod q) abs(W_(c,a)-W_c/q) ll_H X L^(-H). $]
This holds simultaneously for any fixed number of such lists chosen before $q$.

Indeed the additive large sieve [2] at the reduced fractions $j/q$, $1<=j<q$, and orthogonality give
#eq(351)[#smallfrm[$ sum_q sum_c sum_(a mod q) abs(W_(c,a)-W_c/q)^2
 ll (X+Q^2)/Q sum_(n in I') abs(w(n))^2. $]]
Apply the sieve separately to the list supported on each cell and add, using disjointness. By Cauchy's inequality the average of the left side of (350) over the primes is at most
#eq(352)[$ ll L^C sqrt(N Q X). $]
Since $N Q/X<=L^101 exp(-8 L/l^2)$, this proves (350) by Markov's inequality. In particular the subdivision may have many more classes than the square root of the interval length.

Use (350) for the counts of both signs at both arguments and for the weights listed on page 106 at either argument. Also use it for the counts themselves. We do not apply it separately to the family indexed by $d$ in (344).
#pagebreak()
Discard temporarily the few rows on which either integer is not squarefree. In each subdivision, the counts of signs at each position are half the row count up to errors of negligible total absolute size. Indeed use (344) at $d=1$, then (350) to pass to the subdivisions. The discarded rows have negligible total size by square counting above $Y$.

== Capacity in each individual subdivision

To eliminate *all* prime pairs, an average bound for the margins alone would not suffice. We need the sum of the two prime counts to be at most the size of the subdivision even when the row count is exceptional in (350). This only needs proof where both labels are one, since a nonempty prime factor list through $z$ forbids primality on its side.

In such a subdivision the candidates form a progression of length $H=abs(B)/q+O(1)$, with $H>=exp(9L/l^2)$ eventually. Sieve the two arguments through $z$. The prime $q$ is larger than every sieving prime, so at an odd prime exactly two classes are forbidden, and at two exactly one. Uniformly the surviving count is
#eq(353)[$ (1+o(1))H/2 product_(2<p<=z)(1-2/p). $]
For an upper bound on the first prime margin, also exclude primes through $z'=X^(1/l^(7/2))$ from that input. The density in (353) is multiplied by
#eq(354)[$ product_(z<p<=z')(1-1/p) simt l^(-1/2). $]
The same calculation applies at the other input.

For both estimates truncate inclusion and exclusion at the adjacent degrees around $l^(5/4)$. The absolute main tail uses $sum_(p<=z') 2/p=O(l)$, hence is negligible compared to either density. The rounding cost is at most $(2z')^(l^(5/4)+2)=exp(o(L/l^2))$ by counting the possible prime lists and residues.
#pagebreak()
This proves the required capacity for all sufficiently large $X$. This calculation uses the full set of rows in the subdivision, including those with a square factor. We restore all temporarily discarded rows before making any final repairs.

== Matching by signs

Consider any choice, constant on each coarse cell, of pairing equal or opposite signs. Work independently in the subdivisions. Make two blocks, one for each first sign with its designated second sign. Pad the shorter list in each block with dummy entries having all weights zero. Take a uniformly random bijection within each padded block. The number of dummy entries over all blocks is negligible by the sign balance. Upon dropping dummy edges, match the remaining entries arbitrarily within each subdivision, also restoring the square exceptions. This changes a negligible number of terms.

For any of the nonconstant bounded weights $f,g$ on page 106 with specified signs, the expected sum in a coarse cell, after recombining its subdivisions, is
#eq(355)[$ 2 S_c(f) S'_c(g)/N_c $]
when the signs are designated to match, and zero otherwise, up to negligible errors summed in absolute value over cells. Use zero for an empty denominator. To verify this, in a padded block of size $m$ the expectation is the product of the block sums divided by $m$. We may replace $m$ by half the local count, up to a cost bounded by a logarithmic power times their difference, since each sum is bounded by the block count times a logarithmic power. This assertion also holds when one list is empty.

One way to see the subsequent replacement by coarse averages is to write $N_(c,a)$ for the local count. For a list with sums $W_(c,a)$, (350) gives
#eq(356)[#smallfrm[$ sum_(c,a) abs(W_(c,a)-N_(c,a) W_c/N_c) ll_H X L^(-H). $]]
This follows by using (350) on the list and on the constant one. Replacing a mean inside the product of means with weight $N_(c,a)$ thus costs negligible error. Doing this twice proves (355).
#pagebreak()
Now take $g(m)=bold(1)_(d divides m)$ on a single specified sign. In (355) we only replace the local mean of $f$. We can still sum the errors over all $d$ under consideration. Indeed the sum of counts of the other entries over $d$ is at most the sum of their divisor functions. For the errors from (356), if $e_(c,a)$ is the absolute error in a local mean then
#eq(357)[#smallfrm[$ sum_(c,a) e_(c,a) sum_(n in (c,a)) tau(n+2)
 <= sqrt(sum_(c,a) N_(c,a) e_(c,a)^2) sqrt(sum_I tau^2). $]]
The first squared sum is negligible by (356) and the pointwise logarithmic bound for the means. The second loses only a logarithmic factor after the common length is accounted for. The same argument applies to sign imbalances divided by the local count and to changed rows. Thus after summing over $d$ the expectation calculation remains valid with absolute errors over coarse cells.

By (344) the number of entries of either second sign divisible by $d$ in $c$ equals $b_s(d) N_c/2$ up to those same errors. Substituting into (355) shows that the expected joint sum with the unrestricted divisor test is
#eq(358)[$ b_s(d) S_c(f). $]
This is precisely the actual sum to the accuracy of (344). For the reverse orientation use the inverse permutation inside each block. A mask at the tested argument is constant throughout the coarse cell. This proves (338) at the level of expectations, including arbitrary bounded coefficients after the primes and permutations are chosen.

== Simultaneous realization

For fixed lists $f_i,g_i$ of length $m>=2$, the variance of the randomly permuted scalar product is
#eq(359)[#smallfrm[$ 1/(m-1) sum_i (f_i-bar(f))^2 sum_i (g_i-bar(g))^2. $]]
This follows by separating equal and distinct indices. A singleton block has zero variance.
#pagebreak()
For a divisor test the bound in (359) is at most a logarithmic power times the number of its hits. By independence, summing the variances over coarse cells and $d$ costs $O(X L^C)$ since each tested entry has at most its divisor count of hits. The expectation of the sum of absolute deviations is consequently at most
#eq(360)[$ ll L^C sqrt(N sqrt(X) X)=X^(3/4+o(1)), $]
by Cauchy's inequality and (349). Here we sum over the coarse cells after recombining all subdivisions. The finite list of products without a divisor test is covered by the same bound. Hence we may realize all these conclusions at once. When considering both permutations, choose the same matches outside the cells with empty labels, and sample the two choices separately inside them. Linearity of expectation over the two lists of absolute errors suffices.

For $pi_(-)$ match opposite signs in every cell. A prime pair could occur only among the repaired edges since both primes have negative sign. In a subdivision of size $n$ with $a,b$ prime entries on the two sides and $t$ prime pairs, there are $n-a-b+t$ pairs of nonprimes. By (353)–(354) this is at least $t$. Exchange the second members of the $t$ prime pairs with those of $t$ distinct nonprime pairs. This removes every prime pair. Only negligibly many entries have changed. There is no prime pair on a nonactive row since every prime pair has empty labels and is active. For $pi_(+)$ keep the final permutation outside the empty-label cells, and in these latter cells match equal signs. This proves the zero count and the sign requirements, as well as (338) for the divisor sums.

For $Q_R$ the replacements in (281) and on page 89 remain valid. Each input occurs only once on its side, so the cost of multiplying an exceptional indicator by fixed divisor powers on the two inputs is still negligible by Cauchy's inequality. This completes the verification of (338).
#pagebreak()
== The cells with no small factors

Write $c_B=(B,1,1)$. By (343) the cell size is $SS abs(B) V_z^2$ up to negligible total error and the corresponding sum of a first weight is $SS V_z M_(B,1)(f)$ to the same accuracy. A similar formula holds for a second weight. Using (355), when both signs agree the contribution from these cells under $pi_(+)$ is therefore
#eq(361)[#smallfrm[$ 2 SS sum_B (M_(B,1)(f) M_(B+2,1)(g))/abs(B) +O_H(X L^(-H)). $]]
Replacing the denominator is legitimate since the modeled size is at least $X$ divided by a fixed power of $L$ and the errors can be taken with arbitrary logarithmic precision. This also follows by the ratio argument used for (355).

With $f=g=P$ each interval has prime count $integral_B (dt t)/(log t)$ up to $O_H(X L^(-H))$ by the prime number theorem, with the same assertion for $B+2$. The sum of the products of local densities need not equal the product of the global densities to arbitrary logarithmic accuracy. In (361) the main term to arbitrary logarithmic precision is
#eq(362)[$ 2 SS sum_B (integral_B (dt t)/(log t))^2/abs(B). $]
Its difference from $2Z_0$ is $O(X/L^4)$ by the variance of $1/log t$ on the dyad. We use only the precision required in (339).

For the positive family keep the two alternatives of (325). They lie in the cells $c_B$. The ordinary interval sums in (361) have the same leading densities as on pages 77 and 100 by leaving the last prime free and applying the prime number theorem, with the interval length now divided by a fixed logarithmic power. For $pi_(-)$ only the triple at the second position is needed. For $pi_(+)$ use the semiprime there. Each lower bound exceeds $0.60 Z$ by (326).
#pagebreak()
== Restoring the signed midpoint

For the remaining use of (361) we need, uniformly on the chosen intervals,
#eq(363)[$ M_(B,1)(C_R)=abs(B)/L+O(abs(B)/L^2). $]
Here it matters that the label one already imposes roughness through $z$, larger than $Y$. Ranks above $J$ on these inputs cost negligible total by (281) since $w=0$. A repeated prime above $z$ has negligible total cost. We calculate the ordinary signed mean directly.

In the sum of $F$ on inputs rough through $z$ one may restrict to $d$ rough through $z$ in (134). Apply inclusion and exclusion through $K$ factors at the small primes. The discarded tail costs negligible total by the same argument as on page 107. Replacing the count of multiples by the corresponding integral as in (328) costs $X^(1/2+o(1))$ by the small modulus bound. The small primes supply the product $V_z$. For $H$ comparable to $sqrt(X)$ we have
#eq(364)[#smallfrm[$ sum_(d<=H,P^-(d)>z) mu(d)/d log(H/d)=1/V_z+O_A(L^(-A)). $]]
To prove this convolve $mu$ with the indicator of integers with all factors at most $z$. For a convolution index $v<=sqrt(H)$ composed of these primes use (170) at $H/v$. For larger $v$ the reciprocal tail is bounded by
#eq(365)[$ H^(-1/(2log z)) product_(p<=z)(1-p^(-1+1/log z))^(-1). $]
The product costs $O(log z)$ by Mertens' theorem and $sum_(p<=z) (log p)/p ll log z$. The leading factor is $exp(-c l^4)$ or smaller for an absolute $c>0$, absorbing trivial logarithmic costs. This proves (364).
#pagebreak()
Using (364) in the integral for $F$ and subtracting the prime count proves (363). The translated intervals have the same estimate. In (361) we therefore obtain $2Z_0+O(Z_0/L)$ from $C_R$ at both positions under $pi_(+)$. Under $pi_(-)$ this contribution vanishes up to a negligible error since $C_R$ is supported only on the positive Möbius sign. The same sign argument handles the other active cells for both permutations.

On the nonactive rows the two endpoint integers are the actual ones at distance two. The omitted marked rows satisfy
#eq(366)[#smallfrm[$ sum_(n in I', P^-(n(n+2))<=Y) abs(C_R(n) C_R(n+2))
 ll Z_0 L^(-0.0012), $]]
by the marked version of (136) at $gamma=0.08$. The rows with more than $K$ small factors cost a negligible error. Inserting (338) into the correction terms of (276) and then using (278) proves (339). This completes Theorem 17. #fin

The two permutations agree except on the cells with labels $(1,1)$. Their total size by (343) is
#eq(367)[$ (1+o(1)) SS X V_z^2 simt exp(-2 gamma_"E") l^8 Z. $]
Thus changing the pairing on a proportion $O(l^8/L^2)$ of the original starts suffices to pass between the two constructions. They agree on both sets of small prime labels at every start, on the intervals, on the retained congruence and on the comparisons (338) at the stated precision.

The congruence in this result is imposed for one large prime at a time. If the same permutation respected the displacement modulo two different primes of this size, their product would exceed $X$. It would then have to agree with the original pairing everywhere.
#pagebreak()
= Holding both signs fixed at the actual displacement

The preceding permutations show what can be changed by choosing which signs face one another. We now retain *both signs at every start*. This gives a second comparison in which the reference itself is measured at displacement two.

Use $Y$ of (333). Let $calA$ consist of $n in I'$ with both $n$ and $n+2$ squarefree and rough through $Y$. Let $N=abs(calA)$ and set
#eq(368)[$ N_("++")=abs(\{n in calA:mu(n)=mu(n+2)=1\}), quad p_X=N_("++")/N. $]
Here the subscript $"++"$ specifies the signs at the two inputs separately. Put $x_n=C_R(n)$ and $y_n=C_R(n+2)$ on these rows, using (273). Both weights are supported on the positive sign at their own position. For a prime $q$, rearrange the $x$ values uniformly in each class of $(n mod q,mu(n))$, and independently the $y$ values in each class of $(n mod q,mu(n+2))$, using only rows of $calA$.

Write $M_q$ for the expected sum of the products after this rearrangement. If $A_r$ and $B_r$ are the respective mean weights on the positive signs of residue $r$, and $N_(r,"++")$ the count of rows in (368) in that residue, then exactly
#eq(369)[$ M_q=sum_(r mod q) N_(r,"++") A_r B_r. $]
An empty mean can be set to zero. This is an identity of finite averages. It asserts no randomness in the original ordering. Define
#eq(370)[$ Delta_q=1/Z (sum_(n in calA) x_n y_n-M_q). $]
Only even composite values carry nonzero weights. The counts and means in (369) use factorizations and signs at the actual shift.
#pagebreak()
*Theorem 18.* Put $Q_1=X/L^9$. Except for a proportion $O(1/L)$ of primes $Q_1<=q<=2Q_1$, one has
#eq(371)[$ M_q/Z=4p_X+O(L^(-0.0011)), $]
#eq(372)[$ T/Z=4p_X+Delta_q+O(L^(-0.0011)). $]
In particular, with $V_Y=product_(p<=Y)(1-1/p)$,
#eq(373)[#smallfrm[$ 4p_X=1+1/N sum_(n in calA) mu(n) mu(n+2)+O_H(L^(-H)) $]]
for every fixed $H>0$. The product in (373) uses the original signs, which were never permuted in this experiment.

*Proof.* The estimates of pages 106–110, with only the empty label through $Y$ and one interval, give
#eq(374)[#smallfrm[$ N=SS X V_Y^2+O_H(X L^(-H)), quad
 sum_(n in calA) mu(n), sum_(n in calA) mu(n+2) ll_H X L^(-H). $]]
Indeed the argument uses $Y^K=X^(o(1))$, and the free prime in the sign estimate exceeds $Y$. The same conclusions follow by summing the original estimates over the labels. Expanding the two positive-sign indicators proves (373), and each list has $N/2$ positive signs up to negligible error.

We also have in both orientations
#eq(375)[$ sum_(n in calA) x_n=SS V_Y X/L (1+O(L^(-0.0011))). $]
Here the first weight is $C_R$ with the extra roughness condition. We use (343) directly to impose this condition on each of the two labels.
#pagebreak()
In detail, sum (343) over all compatible coarse labels, with $f=C_R$. The reciprocal mass $sum_s nu(s)$ over the allowed second labels is $V_Y$ up to negligible error by the finite product expansion and the rank tail above $K$. For any given first label removing collisions costs $O(K/Y)$, by a union bound on shared primes. The ordinary mass of $C_R$ restricted to roughness through $Y$ is $1+O(L^(-0.0011))$ by (327) and its marked estimate. Repeated primes above $Y$ cost negligibly, proving (375).

Use (351)–(352) on the single set $calA$ with $Q_1$ in place of $Q$. Take as the four lists the two positive-sign indicators and the two weights. All are at most $2^J<=L^0.018$ in modulus. The average total absolute discrepancy for each list over the primes in question is therefore
#eq(376)[$ ll L^0.018 sqrt(L Q_1 X)=X L^(-3.982). $]
Outside an exceptional proportion $O(1/L)$ their combined discrepancy is $O(X L^(-2.982))$.

Let $A_*,B_*$ be the means over all the corresponding positive signs. For the unnormalized discrepancy of the first list of means we have
#eq(377)[#smallfrm[$ sum_r N_(r,"++") abs(A_r-A_*)
 <=sum_r abs(X_r-X_(*) / q)+abs(A_*) sum_r abs(U_r-U_(*) / q), $]]
where $X_r$ sums $x_n$ and $U_r$ counts its positive-sign positions. Stars denote totals here. Indeed $N_(r,"++")<=U_r$. Use the analogous bound for $B_r$. Bounding the other mean by $L^0.018$ at each replacement gives
#eq(378)[$ M_q=N_("++") A_* B_*+O(X L^(-2.94)). $]
The argument requires no control on a ratio in a sparse residue class.
#pagebreak()
From (374) and (375), the two global means are $2/(L V_Y)$ times $1+O(L^(-0.0011))$. As $N_("++")<=N$, this proves (371) with an absolute error uniform even when $p_X$ tends to zero. The rows outside $calA$ cost $O(Z L^(-0.0012))$ in the original midpoint sum by (366), since $C_R$ already requires squarefreeness. Now (278)–(279) and (370) give (372). #fin

== A sufficient ordering estimate

Suppose on an unbounded sequence of dyads that
#eq(379)[$ p_X>=L^(-0.0005) $]
and that for a proportion at least $L^(-1/2)$ of primes in the range of Theorem 18 one has
#eq(380)[$ Delta_q>=-(4-L^(-0.0005)) p_X. $]
Then at least one of these primes avoids the exceptional set for each sufficiently large dyad on the sequence. Substituting gives
#eq(381)[$ T/Z>=L^(-0.001)-O(L^(-0.0011)), $]
which suffices for infinitely many twins.

These requirements separate two distinct questions. Formula (379) asks only for sufficiently many positive-sign pairs, without their weights. Formula (380) asks how much of the reference survives the actual order of the weights inside the sign classes. With $T=0$, (372) forces $Delta_q=-4p_X+O(L^(-0.0011))$ at almost all these primes.

In contrast to (350), the large sieve in (376) needs only four fixed lists. It bounds the error in estimating the reference $M_q$ and does not estimate the difference in (370). In particular one cannot infer (380) from small errors for all four lists.

== Algebra checks

Exact finite tests covered (359) on 30 pairs of lists, averaging all permutations at lengths two through seven. We checked (369) on 26 examples with nonempty positive classes by independently rotating the two positive lists. The swap removing all prime edges was tested on 294 feasible triples of margins and overlap counts at sizes one through eight. These checks concern finite identities, leaving the estimates (379) and (380) open.
#pagebreak()
= Conditioning on the two observed signs

In (370) the sum being tested is identical for every modulus. The entire dependence on $q$ is in the subtracted reference. In fact (378) implies that for any two nonexceptional moduli from Theorem 18,
#eq(382)[$ abs(Delta_q-Delta_(q')) ll L^(-0.94). $]
We now dispense with the auxiliary modulus. By allowing more rows for the sign count than for the midpoint product, we can evaluate the two marginal sums *within the actual positive-sign pairs*. This argument invokes the estimates of the preprint [6]. We distinguish that input from the unconditional comparison of the products.

For $t in (0,1)$ put
#eq(383)[#smallfrm[$ y_t=exp(L^t), quad V_t=product_(p<=y_t)(1-1/p), quad
 R_t(n)=mu(n)^2 bold(1)_(P^-(n)>y_t), quad S_t=mu R_t. $]]
Use $a=0.35$ and take either $b=0.50$ or $b=0.985$. Write
#eq(384)[#smallfrm[$ calB=\{n in I': S_a(n)=S_a(n+2)=1\}, quad N=abs(calB), quad
 K=ceil(2l). $]]
At every input let
#eq(385)[$ H_b(n)=C_0(n) R_b(n) bold(1)_(j(n)<=K). $]
The two values on a row of $calB$ are denoted by $x_n=H_b(n)$ and $y_n'=H_b(n+2)$. Here $y_n'$ denotes a weight, distinct from the cutoff $y_t$. Use the quantities
#eq(386)[#smallfrm[$ A=sum_(n in calB) x_n, quad B=sum_(n in calB) y_n', quad
 W=sum_(n in calB) x_n y_n', quad M=(A B)/N. $]]
Set $M=0$ if the set is empty. All nonzero entries in the product have two even composite arguments.
#pagebreak()
*Theorem 19.* Set $d_b=0.084(1-b)$. Using Theorem 8 we have
#eq(387)[$ W=T+O(Z L^(-d_b)). $]
Assuming in addition [6, Theorem 2 and Corollary 10] at shifts two and minus two, we have
#eq(388)[$ N=1/4 SS X V_a^2 (1+O(L^(-0.10))), $]
#eq(389)[$ A,B= (SS X V_a)/(2L) (1+O(L^(-d_b))), $]
where (389) is asserted separately for both totals. Consequently
#eq(390)[#smallfrm[$ M/Z=1+O(L^(-d_b)), quad
 T/Z=1+1/Z sum_(n in calB) (x_n-A/N) (y_n'-B/N)+O(L^(-d_b)). $]]
For $b=0.50$, a sufficient one-sided bound on unbounded dyads is
#eq(391)[$ sum_(n in calB) (x_n-A/N)(y_n'-B/N)>=-Z+Z L^(-0.04). $]
For $b=0.985$ one may use $0.001$ in place of $0.04$. The latter cutoff on the weighted inputs is exactly that of (368). The sign count in (388) concerns the larger set defined by $a$, so (388) does not assert (379) at its original cutoff.

*Proof of (387).* Since $b>a$, all nonzero products in $[H_b,H_b]$ belong to $calB$ by (138). Apply (136) with $r=1.025$ for the discarded ranks and separately with $r=1$ and $gamma=0.084$ for the least factors. The respective losses in units of $Z$ are
#eq(392)[$ ll 1.025^(-K)+L^(-0.084(1-b)) ll L^(-d_b), $]
since $2 log(1.025)>0.049$. Now apply (137). The sign count has not entered this calculation.
#pagebreak()
== Counting the signs

Write $R=R_a$, $S=S_a$ in this proof. We have
#eq(393)[#smallfrm[$ [R,R]=SS X V_a^2+O_H(X L^(-H)), quad
 [R,S],[S,R] ll_H X L^(-H) $]]
for each fixed $H$. This is (374) with the lower cutoff $y_a$. For clarity the two roughness exclusions require only products up to $y_a^(l^2)=X^(o(1))$. The estimates for the signed input are detailed on the next page.

The new input is the bound
#eq(394)[$ [S,S] ll X L^(-0.96). $]
Apply [6, Theorem 2] with parameter $0.04$ and forms $n,n+2$ at the two endpoints, keeping the function fixed. The function $S$ is multiplicative of modulus at most one and has prime value minus one beyond $exp((log x)^0.96)$ for either endpoint $x$ and large $X$. Changing a bounded number of interval endpoints has negligible cost. The error in (394) relative to $X V_a^2$ is $O(L^(-0.26))$ by Mertens' theorem. Expanding $4N=[R+S,R+S]$ proves (388), with room to spare.

For comparison, direct use of this theorem at the old cutoff $y_(0.985)$ does not yield a relative saving. At a general exponent $theta$ the relative upper bound from this calculation has order $L^(2theta-1+epsilon)$ for admissible small $epsilon>0$.

We will also need
#eq(395)[$ [P,S],[S,P] ll X V_a/L dot L^(-0.06). $]
Apply [6, Corollary 10] with parameter $0.06$. The permitted exponent $1/2-2 dot 0.06=0.38$ exceeds $a$. The frequency error for the two signs is relative to the rough squarefree count. Its size at each endpoint is $O(X V_a/L)$ by the same corollary. Subtract the endpoint sums with the common cutoff $y_a$.
#pagebreak()
== Divisor sums opposite a rough sign

At either orientation, the fixed linear cutoff $G$ of (151) satisfies
#eq(396)[$ [G,S],[S,G] ll_H X L^(-H). $]
We justify the distribution needed here since the range is longer than the short moduli in the argument on page 110. Put $Q=sqrt(X) exp(-l^2/2)$. For each fixed $H$,
#eq(397)[#smallfrm[$ sum_(d<=Q,d " odd") abs(sum_(m in I,m equiv 2 mod d) S(m)) ll_H X L^(-H), $]]
also with $-2$ in place of two.

The ordinary signed sum is negligible by excluding primes through $y_a$ from the Möbius sum. Truncate at $floor(l^2)$ factors and use (322) on the resulting small moduli. The omitted inputs have more than $floor(l^2)$ factors and cost negligibly by fixed divisor moments. The principal character restriction in the progression sum can be removed as in (29) at total cost $O(X L^2/y_a)$.

For the remaining characters separate prime inputs by maximal Bombieri–Vinogradov. For the composite inputs of each rank write $m=v p$ with $p$ the largest prime. Require $v$ to be squarefree of the prescribed residual rank, rough through $y_a$, and $p>P^+(v)$. The sign is constant at fixed rank, and both variable lengths exceed $y_a$ up to a constant. The estimates (25)–(26) therefore give arbitrary logarithmic savings for conductors greater than a sufficiently large power of $L$. The small conductors use Siegel–Walfisz on the final prime as in (27), since $log p>=L^a$ and one interval is left for this prime. There are at most $2L^(1-a)$ ranks. Enlarge the internal saving before summing them. This proves (397) and also the small-modulus estimate needed after expanding the unsigned restriction in (393). In (396) expand $G$ and use (397). Only odd divisors occur on the translate of a rough input.
#pagebreak()
== The estimate with only one midpoint factor

Let $m=n+2$ or $n-2$, with both entries in $I$. In (136) one can replace the second absolute weight by $R(m)$ and the scale $Z_0$ by $X V_a/L$. More explicitly,
#eq(398)[#smallfrm[$ sum_n r^(j(n)) abs(F(n)) R(m) ll_r X V_a/L quad (1<=r<r_*). $]]
At $r=1$ the additional restriction $P^-(n)<=X^eta$ gains a factor $eta^0.084$, and replacing $F$ by $F-G$ gains $L^(-0.084)$ without the additional restriction.

Use the argument of (152)–(165) for the first position only. Keep the names of the factors in (152) local to that argument. For clarity denote the prescribed modulus by $q$ and the first sifting limit by $z_j=X^(0.01/j)$. We have $q<=X^0.65$ eventually. On the progression of multiples of $q$ we require every prime through $z_j$ outside $q$ to miss $n$, and every prime through $y_a$ to miss $m$. For $j<=l^2$ we have $y_a<z_j$. The upper sieve gives
#eq(399)[$ ll (1+j)^C (X V_a)/(q L). $]
Indeed, omit two and primes dividing $q$, at polynomial cost in the rank. Sieve both forms through $y_a$ at level $X^0.05$ and then the first form alone from $y_a$ through $z_j$ at level $X^0.15$. The local products together cost $O(V_a/log z_j)$ before the omissions. The product of upper weights on disjoint prime ranges has rounding cost at most $X^(0.20+o(1))$, below the available length $X/q$. This proves (399) also without an additional divisor.

Now combine the bound for the sum of squares with the row count by Cauchy's inequality as for (300). The rest of the proof uses the same one-position series (165), with the marked or varying cutoff estimates in (144) as needed. Large ranks are negligible as on page 47.
#pagebreak()
== The two first moments inside the positive class

Write $D_0=X V_a/L$. The preceding estimate gives
#eq(400)[#smallfrm[$ [H_b,S]=[F-P,S]+O(D_0 L^(-d_b))=O(D_0 L^(-d_b)). $]]
For the first equality discard the ranks and small factors as in (392), now using (398). Repeated prime factors above $y_b$ have negligible cost by the square count. For the second equality replace $F$ by $G$ by (398), then use (395) and (396). This works also in reverse.

For the unsigned comparison we have
#eq(401)[$ [H_b,R],[R,H_b]=SS D_0(1+O(L^(-d_b))). $]
Indeed $m(H_b)=1+O(L^(-d_b))$ by (328) and the one-position bounds on page 101, now using (392). The source $H_b$ satisfies (240) through $X^0.49$ by leaving the largest prime free as on pages 73–74. Here its prime divisors have logarithm greater than $L^b$ and the coefficient and variation bounds cost at most a constant times $2^K$, still a fixed power of $L$. The sign of the source need not be positive. Apply the short exclusion through $y_a$ to the other side. Its reciprocal totient product at odd primes is $SS V_a(1+O(1/y_a))$ by (288). Repetitions above $y_a$ have negligible cost. This proves (401).

Since $H_b$ vanishes unless $S=1$, we have $2 A=[H_b,R]+[H_b,S]$ and the reversed equation for $B$. Equations (400) and (401) prove (389). Dividing their product by (388) gives $M$ in (390). Finally
#eq(402)[$ sum_(n in calB)(x_n-A/N)(y_n'-B/N)=W-M $]
holds exactly. Substitute (387) to finish the proof. #fin
#pagebreak()
= What the first moments leave undetermined

Use the same cutoffs and hypotheses as in Theorem 19. Choose a uniform random bijection $sigma$ of $calB$. Keep the order of all first entries and let the second entry be $sigma(n)+2$ on these rows only. Thus every individual sign on both sides is unchanged, including on the rows outside $calB$. Write
#eq(403)[$ W_sigma=sum_(n in calB) x_n y_(sigma(n))'. $]

*Proposition 20.* The two marginal weight lists admit permutations with $W_sigma=0$ and permutations with $W_sigma/Z=1+O(L^(-d_b))$. More precisely
#eq(404)[#smallfrm[$ Prob(abs(W_sigma-M)>Z L^(-d_b)) ll X^(-1) L^10. $]]
The permutation with zero product can be taken to move only $O(N L^(2(a-b)))$ entries. For $b=0.985$ this is $O(N L^(-1.27))$.

*Proof.* Let $I_1,I_2$ be the nonzero positions in the two lists. Counting the rough pairs with thresholds $y_b,y_a$ gives
#eq(405)[$ abs(I_1),abs(I_2)<= (1+o(1)) SS X V_a V_b. $]
This follows by the same two exclusions as in (393). Both individual sieve products have support at most $exp(l^2 L^b)=X^(o(1))$ and the tails save every fixed logarithmic power. The primes between the two thresholds exclude only one residue each and produce the ratio $V_b/V_a$. This gives the asserted upper bound without any weighted correlation estimate.

By (388) and (405) the combined support size is $O(N L^(a-b))=o(N)$. For each position of $I_1 cap I_2$ exchange its second entry with that of a different position outside $I_1 ∪ I_2$. There are enough positions since $abs(I_1)+abs(I_2)<=N$. This makes all products zero. The number moved is twice the original overlap, bounded by (407) below.
#pagebreak()
For (404) the mean is $M$ and (359) bounds the variance by
#eq(406)[$ 1/(N-1) sum_(n in calB) x_n^2 sum_(n in calB) (y_n')^2
 ll N 2^(4K). $]
Since $K=ceil(2l)$ we have $2^(4K) ll L^(8 log 2)$. Chebyshev's inequality gives (404), using $4+8 log 2+2 d_b<10$. This proves Proposition 20. #fin

The zero-product exchange has a precise limitation. It need not preserve the arithmetic displacement on any of the positions moved. In fact even the uniform bijection gives no probability bound for the original ordering. Its distribution is an auxiliary finite experiment.

== An estimate for the original sparse intersection

Set $J_b=I_1 cap I_2$. The degree of concentration in this smaller set is important. A second use of the upper count gives
#eq(407)[$ abs(J_b)<= (1+o(1)) SS X V_b^2 ll N L^(-2(b-a)). $]
For $b=0.985$ the exponent in the last power saving is $1.27$. On the other hand, averaging over all permutations gives
#eq(408)[$ EE_sigma sum_(n in I_1,sigma(n) in I_2) x_n y_(sigma(n))'=A B/N. $]
For the original order, a sufficient inequality is
#eq(409)[#smallfrm[$ sum_(n in J_b) x_n y_n' >= (A B)/N dot L^(-c_b),
 quad c_(0.50)=0.04, quad c_(0.985)=0.001. $]]
Indeed (390) gives $A B/N simt Z$, and in both cases $c_b<d_b$. This form calls for a shrinking proportion of the mean of (408). It requires the sum over the actual intersection with its signs, even though all the Möbius signs in $calB$ are positive.
#pagebreak()
= A comparison on composite pairs without a sign-count input

The sign count (388) used an additional hypothesis. We now give a version on a different set of rows which uses only the classical inputs of Theorem 8. This form keeps both arguments rough through the *higher* cutoff. The comparison has a determinant that can be computed without knowing the number of prime pairs.

Keep the two choices of $b$ and the rank cap in (384)–(385). Put
#eq(410)[$ B_b=R_b-P, quad v=L V_b, quad t=T/Z. $]
Thus $B_b$ is the indicator of squarefree composites rough through $y_b$. In this section all four statistics
#eq(411)[#smallfrm[$ n_b=[B_b,B_b]/Z, quad a_b=[H_b,B_b]/Z, quad
 c_b'=[B_b,H_b]/Z, quad w_b=[H_b,H_b]/Z $]]
use only these composite pairs. Denote the normalized expectation under a uniform permutation of their second entries by $m_b=a_b c_b'/n_b$. This formula uses the actual number $Z n_b$ of rows. The value $c_b'$ in (411) is separate from the exponent in (409).

*Theorem 21.* Write $epsilon_b=L^(-d_b)$ with $d_b$ as in (387). For both choices of $b$,
#eq(412)[#smallfrm[$ n_b=v^2-2v+t+O(v/L), quad w_b=t+O(epsilon_b), $]]
#eq(413)[$ a_b,c_b'=v-2+t+O(v epsilon_b). $]
Consequently
#eq(414)[#smallfrm[$ (n_b w_b-a_b c_b')/(v-2)^2=t-1+O(epsilon_b), quad
 m_b=1+O(epsilon_b). $]]
Here the assertion on the first two marginal sums in (413) is relative to the scale $v$. Their errors can exceed the constant terms. We do not use them to evaluate $t$ by subtraction.
#pagebreak()
*Proof.* Roughness at the two positions gives $[R_b,R_b]/Z=v^2$ to arbitrary logarithmic precision by the argument of (393). Write $pi_I$ for the number of primes in $I$. At a prime in either position, the opposite sieve has odd reciprocal totient product $SS V_b(1+O(1/y_b))$. Its truncated moduli are at most $y_b^(floor(l^2))=X^(o(1))$, so Bombieri–Vinogradov gives
#eq(415)[#smallfrm[$ [P,R_b]/Z, [R_b,P]/Z= v (L pi_I/X)+O_H(L^(-H))=v+O(v/L). $]]
Repeated prime factors above $y_b$ cost negligibly. Expanding $[B_b,B_b]$ gives the first formula of (412). The second is (387).

The proof of (401) works also when the opposite roughness cutoff is $y_b$, since even the larger sieve products still have size $X^(o(1))$. More precisely, for either orientation
#eq(416)[$ [H_b,R_b]/Z=v m(H_b)+O_H(L^(-H)). $]
It remains to subtract the prime position. The weighted tail estimates leading to (392) hold against $P$ by $P<=abs(F)$ and the proof of (136). As on page 52, repeated prime factors below the cutoff are included in the small-factor bound and larger repetitions cost negligibly. Hence
#eq(417)[#smallfrm[$ [H_b,P]=[F-P,P]+O(Z epsilon_b)
 =[G,P]-T+O(Z epsilon_b). $]]
The last step uses the bound for replacing one midpoint in (166). By (171), $[G,P]/Z=2+O(l^2/L)$ where $G$ uses the original fixed cutoff of (151). The same proof works for $[P,H_b]$. Subtract (417) from (416) and use $m(H_b)=1+O(epsilon_b)$ to obtain (413).
#pagebreak()
The ordinary upper sieve gives $t=O(1)$ and $v simt exp(-gamma_"E") L^(1-b)$ tends to infinity. In the determinant of (414) the main terms simplify by the identity
#eq(418)[$ (v^2-2v+t)t-(v-2+t)^2=(v-2)^2(t-1). $]
The accumulated error before division is $O(v^2 epsilon_b)$. Also $a_b c_b'/n_b=1+O(epsilon_b+1/v)$ and $1/v=o(epsilon_b)$. This proves (414). #fin

== An ordering test with a positive denominator

For $b=0.50$, $d_b=0.042$. Both marginal sums in (413) are positive eventually, and the following estimate on arbitrarily large dyads is sufficient:
#eq(419)[$ n_b w_b >= L^(-0.04) a_b c_b'. $]
Indeed this is $w_b>=L^(-0.04)m_b$, so (412)–(414) give $t>=L^(-0.04)(1+o(1))$. For $b=0.985$ one may replace $0.04$ by $0.001$. This second version has the same two weights as (409), with its reference computed on the smaller set of rough composite pairs.

For comparison with (280), either lower estimate for $t$ with a positive constant already yields infinitely many twins. At the second exponent it need not imply the precise unit coefficient in (280). No passage from one sufficient condition to the other is required.

The distinction between the mean and the sum is essential. At $t=0$ the same formulas would give $m_b=1+O(epsilon_b)$ and $w_b=O(epsilon_b)$. Thus a lower bound for the product of the marginal sums does not establish (419).
#pagebreak()
== Checks of the two row selections

As a finite check, replace $y_a,y_b$ by 3 and 47 and omit the rank cap. Take $X=2^e$ with both arguments in $(X,2X]$. The first two count columns record the rows in (384) and (411). The third gives the number of nonzero products. The last two columns are the actual sum and the expectation within the rough composite pairs, both unnormalized.
#v(4pt)
#align(center)[#table(columns:6,align:right,stroke:none,inset:(x:6pt,y:4pt),
table.hline(stroke:.6pt),
[$e$],[Signs],[Composites],[Overlap],[$W$],[Mean],
table.hline(stroke:.45pt),
[14],[579],[28],[28],[22.105],[22.111],
[17],[4,564],[539],[536],[360.214],[360.122],
[19],[18,174],[2,853],[2,669],[1,634.935],[1,638.400],
[21],[72,683],[14,059],[11,909],[6,788.951],[6,807.123],
table.hline(stroke:.6pt))]
#v(4pt)
The two row selections gave the same product sum to absolute tolerance $10^(-9)$. The computation compared divisors with the midpoint by exact integer squares and set midpoint weights of magnitude below $10^(-12)$ to zero. In each example the exchange in Proposition 20 preserved the two lists and set every product to zero within the positive-sign rows. This exchange is checked on the larger set only. With a smaller separation of the cutoffs there need not be enough unused positions at finite scales.

We also tested (402) and the permutation expectation on 48 rational examples by enumerating all permutations at lengths two through seven, and checked (418) at 4,797 rational inputs. The four scales above test identities with toy cutoffs. They give no asymptotic estimate for (419).
#pagebreak()
= Can a change of weights remove the negative pairs?

The negative terms at total rank six in (419) have a particularly simple source. One integer is a semiprime and the other has four prime factors. We ask whether changing the coefficients below the midpoint can improve every such term while keeping the same comparison with $T$.

Let $h=1/2$. For $j>=1$ put $f_j(t)=(1-2t)_+^j$ on $t>=0$. Consider an arbitrary fixed finite kernel
#eq(420)[$ K(s,t)=sum_(i,j>=1) b_(i j) f_i(s) f_j(t), quad K(0,0)=1 $]
with real coefficients, without any symmetry or rank-one requirement. For a list $u$ of positive relative logarithms summing to one, put
#eq(421)[$ D_u f=sum_(S subset.eq \{1,...,r\}) (-1)^abs(S) f(sum_(i in S) u_i), quad r=abs(u). $]
When no variables are displayed, $D_u D_v K$ means application in the first and second arguments respectively. On a squarefree composite $n$, use the list $u(n)$ of its prime logarithms divided by $log n$.

Take the same roughness and rank restrictions as in (385) at $b=0.50$. Sum over pairs of retained squarefree composites at distance two with both arguments in $I$. Define
#eq(422)[#smallfrm[$ W(K)=sum_n' D_(u(n)) D_(u(n+2)) K, quad
 J(K)=partial_1 partial_2 K(0,0)+partial_1 K(0,0)+partial_2 K(0,0). $]]
The derivatives at zero are from the right. The prime normalization is essential. Here $tensor$ denotes the product in separate variables. Let $K_1=f_1 tensor f_1$ and $K_2=f_2 tensor f_2$. Then $W(K_1)=Z w_b$ in (411).

*Proposition 22.* For every kernel (420),
#eq(423)[$ W(K)=T+J(K) Z+O_K(Z L^(-0.042)). $]
#pagebreak()
== The exact price of uniform improvement

Call a list of length two $S$ and a list of length four $Q$. Write $w_K(u,v)=D_u D_v K$. By (181), $w_(K_1)(S,Q)<=0$. For a real number $rho$, impose the pointwise conditions
#eq(424)[#smallfrm[$ w_K(S,Q)>=rho w_(K_1)(S,Q), quad w_K(Q,S)>=rho w_(K_1)(Q,S) $]]
on every such pair of lists. In particular $rho=1$ requires that no pair become worse. Taking $rho=0$ requires nonnegativity throughout these two classes. By continuity it suffices to check lists with distinct entries and no subset at the midpoint.

*Theorem 23.* If (424) holds then
#eq(425)[$ J(K)>=8(1-rho). $]
Equality holds precisely for
#eq(426)[$ K=rho K_1+(1-rho)K_2. $]
In fact, with $epsilon=J(K)-8(1-rho)$,
#eq(427)[$ norm(K-rho K_1-(1-rho)K_2)_infinity<=3 epsilon. $]
The norm is on $[0,h]^2$. This bound will follow from a one-variable inequality.

Consequently, if $J(K)=0$ and the weight changes at all, it must make some two-versus-four terms strictly more negative. This happens on an open set of the exponent lists in one orientation. In particular no coefficient change of the form (420) can remove the negative contributions pointwise in these classes without introducing a main term of at least $8 Z$ in (423).

The issue concerns all configurations in (424). It does not show that the unfavorable open set is populated at the actual difference two, or that it carries enough arithmetic weight to cancel a gain elsewhere. This distinction leaves the possibility of weighted estimates using the observed frequencies.
#pagebreak()
== Verification of the arithmetic main term

For a single index $j$ write
#eq(428)[#smallfrm[$ F_j(n)=sum_(d divides n) mu(d) f_j(log d/log n), quad
 G_j(n)=sum_(d divides n) mu(d) (1-(log d)/(log R))_+^j, $]]
where $R=sqrt(X)exp(-l^2/2)$. Each takes value one on primes in $I$. The proof of Theorem 8 applies to any two fixed indices in the respective positions. We record the details needed for the extension.

Extend each $f_j$ to the left as its polynomial near zero and cut off smoothly further left. Its derivative has bounded variation, so (141) holds with an index-dependent constant. The frequency estimates (142)–(150) only use that decay. In (154) the outside factors $x_n^(-1)$ and $(1-D)^(-1)$ become $x_n^(-j)$ and $(1-D)^(-j)$, with the same translations of the argument, where $D=l^2/L$. Thus (155)–(157) still hold with constants depending on $j$.

The only use of affineness in (160) was the unit case. On the enlarged interval covering $[0,0.2]$ and its translates through $D$, the difference function $g_a$ of (142) is now a polynomial of degree at most $j$. On $[0,0.2]$ its supremum is bounded by a constant times its integral norm of order two by finite dimensionality. Apply this bound also to $g_a(y+v)-g_a(y)$ for each fixed $abs(v)<=D$, then take the supremum in $v$. The resulting integral norm is bounded by that of the corresponding envelope. This also proves the unit bound for (156), using its factor $D$ on the untranslated part. The prime sampling case uses only Lipschitz bounds, valid as before.

This establishes the absolute rank and marked estimates of (136) and the replacement bound of (166) for the new indices, with the same ranges of exponents.
#pagebreak()
Therefore the contribution of $f_i tensor f_j$ to (422) equals
#eq(429)[#smallfrm[$ [G_i,G_j]-[G_i,P]-[P,G_j]+T+O_(i,j)(Z L^(-0.042)). $]]
Indeed one may first use the marked estimate with $gamma=0.084$ and the rank estimate with $r=1.025$, separately as in (392). Repeated primes above the cutoff give a negligible cost. On composite inputs $abs(F_j-P)<=abs(F_j)$, and similarly for $G_j$.

For the main terms, the logarithmic sum in (170) has the extension, for each fixed $j>=2$,
#eq(430)[#smallfrm[$ sum_(d<=H) mu(d)/d log^j(H/d)
 =j log^(j-1) H+O_j((1+log H)^(j-2)). $]]
Differentiate with respect to $log H$ to reduce the exponent by one and integrate back, starting at one. In the first integration the error in (170) is integrable by using a saving greater than one away from the lower endpoint.

In the Euler quotients of (167)–(169), substitute (430) or (170) in each variable. For indices through $sqrt(R)$ the resulting leading factors after normalization are $j/log R$, with errors $O_j((1+log m)/(log R)^2)$ at quotient index $m$. Larger indices are negligible by the weighted absolute convergence on page 52. Hence the progression estimate and the Chinese remainder calculation on page 53 yield
#eq(431)[#smallfrm[$ [G_i,G_j]/Z=4 i j+O_(i,j)(1/L), quad
 [G_i,P]/Z, [P,G_i]/Z=2i+O_i(1/L). $]]
The endpoints and the rounding errors satisfy the same bounds as before. As $f_i(0)=1$ and $f_i'(0)=-2i$, the offset is $4 i j-2i-2j$. Summing with the coefficients of (420) proves (423). #fin
#pagebreak()
== A one-variable inequality from four factors

For a function $f$ continuously differentiable on $[0,h]$ with $f(h)=0$, extend by zero above $h$. Use the functionals
#eq(432)[$ E f=f(0), quad A f=-f'(0), quad D f=A f-4 E f. $]
Here $D$ with no subscript is a boundary functional, distinct from the subset sum $D_u$.

*Lemma 24.* Suppose $D_Q f>=0$ for all four-entry lists with positive entries of sum one. Then
#eq(433)[#smallfrm[$ D f>=0, quad norm(f-(E f) f_2)_infinity<=3/4 D f. $]]
In particular equality $D f=0$ forces the entire function to be quadratic on $[0,h]$.

*Proof.* Put $H(t)=f(0)-f(t)$, $p=H'(0)$, $g(t)=p-H'(t)$ on $[0,h]$. Thus $H(0)=0$ and $H(h)=E f$. For $t,u>0$ with $t+u<h$ take the list
#eq(434)[$ (epsilon,t,u,1-t-u-epsilon). $]
For small positive $epsilon$ the largest entry exceeds $h$. Only subsets of the first three entries contribute. Divide by $epsilon$ and take its limit down to zero. The result is
#eq(435)[$ g(t)+g(u)>=g(t+u). $]
For example the four paired contributions after division tend to $p,-H'(t),-H'(u),H'(t+u)$, respectively.

For the second case let $t,u,v in (0,h)$ have sum one. Take the list
#eq(436)[$ (epsilon,t,u,v-epsilon). $]
Now the contributing pairs are exactly those containing the first entry, and there is no contributing triple. The limit after division is $p-H'(t)-H'(u)-H'(v)$. Consequently
#eq(437)[$ g(t)+g(u)+g(v)>=2p. $]
#pagebreak()
By continuity, (435)–(437) hold also on the boundaries of their respective regions. In particular $g(t)+g(h-t)$ is at least $g(h)$ by (435) and at least $2p-g(h)$ by (437). Hence
#eq(438)[$ r(t)=g(t)+g(h-t)-p>=0, quad integral_0^h r(t) dt t=h D f. $]
The integral follows by $integral_0^h g(t) dt t=h p-E f$ and $h=1/2$. It proves the first inequality of (433).

For a fixed $t in (0,h)$ integrate (435) in $u$ from zero to $h-t$. Then integrate (437) from $h-t$ to $h$ with $v=1-t-u$. These give
#eq(439)[#smallfrm[$ (h-t) g(t)>=integral_(h-t)^h g(u) dt u-integral_0^t g(u) dt u, $]]
#eq(440)[$ t g(t)>=2p t-2 integral_(h-t)^h g(u) dt u. $]
Adding them yields
#eq(441)[$ h g(t)>=p t-integral_0^t r(u) dt u>=p t-h D f. $]
Therefore $H'(t)<=p(1-2t)+D f$. Integrate from zero to $t$ for an upper bound, and from $t$ to $h$ for a lower bound using $H(h)=E f$. Substituting $p=4 E f+D f$, one obtains
#eq(442)[#smallfrm[$ (2t-t^2-3/4) D f <= H(t)-4(E f)t(1-t)
 <= (2t-t^2) D f. $]]
Both scalar coefficients have absolute value at most $3/4$. This proves (433). #fin

Conversely, $D_Q f_2=0$ for every such list. Complementary subsets have identical signs and their two truncated squares sum to the full square of the linear argument. The complete alternating difference of this quadratic vanishes at order four.
#pagebreak()
== Applying the inequality in both variables

For $0<t<=h$ put $S_t f=f(0)-f(t)$, which is exactly $D_((t,1-t)) f$ for our functions. The endpoint $S_h$ is $E$, and $S_t/t$ tends to $A$ as $t$ decreases to zero. Subscripts 1 and 2 on boundary functionals below specify the argument of a kernel in which they act.

Subtract the proposed extremizer by writing
#eq(443)[$ B=K-rho K_1-(1-rho)K_2. $]
Since $D_Q f_2=0$, condition (424) says precisely that $S_t$ in either argument of $B$ produces a function in the other argument satisfying Lemma 24. The assertion passes to $E$ and $A$ by limits, with positive scaling in the latter case. Define
#eq(444)[#smallfrm[$ u=D_1 E_2 B, quad v=E_1 D_2 B, quad x=D_1 A_2 B, quad y=A_1 D_2 B. $]]
All four numbers are nonnegative by (433).

For every kernel the main term operator has the identity
#eq(445)[#smallfrm[$ A_1 A_2-A_1 E_2-E_1 A_2 =
 8 E_1 E_2+D_1 E_2+E_1 D_2+1/2(D_1 A_2+A_1 D_2). $]]
Expand $D=A-4E$ to check it. The left side applied to $B$ equals $J(B)$, and $E_1 E_2 B=0$. Since $J(K_1)=0$ and $J(K_2)=8$,
#eq(446)[$ epsilon=J(B)=u+v+(x+y)/2>=0. $]
This proves (425). In particular, simply eliminating all two-versus-four losses at both orientations would require a main term as large as the one for the product of the two quadratic weights.
#pagebreak()
To prove stability, fix $t in [0,h]$ and write $b_t(s)=B(s,0)-B(s,t)$. Apply (442) first to $E_1 B$ and then to $A_1 B$, both as functions of the second variable. Since $E_2 E_1 B=0$ and $E_2 A_1 B=u$,
#eq(447)[$ abs(E b_t)<=3v/4, quad abs(A b_t)<=u+3y/4. $]
Here $4t(1-t)<=1$. Thus $0<=D b_t<=u+3y/4+3v$. A further application of (433) gives
#eq(448)[$ norm(b_t)_infinity<=3u/4+9y/16+3v. $]
Also $norm(B(dot,0))_infinity<=3u/4$ by (433). Taking the supremum over $t$ gives
#eq(449)[$ norm(B)_infinity <= 3u/2+9y/16+3v<=3 epsilon. $]
This proves (427). When $epsilon=0$ the difference $B$ vanishes identically. Conversely the weight in (426) has exactly the asserted two-versus-four values and the offset in (425). This completes Theorem 23. #fin

== A quantitative region of strict loss

Suppose $J(K)=0$, $d=norm(K-K_1)_infinity>0$. Apply (427) with $rho=1+delta$, where $delta>0$. If (424) holds, the triangle inequality and $norm(K_2-K_1)_infinity=1/4$ give
#eq(450)[$ d <=24 delta+delta/4. $]
Indeed $K_2=K_1^2$ pointwise and $K_1$ takes every value in $[0,1]$. Hence for each $0<delta<4d/97$ at least one orientation has a nonempty open region on which
#eq(451)[$ w_K < w_(K_1)-delta abs(w_(K_1)). $]
#pagebreak()
== An exact average of the boundary losses

The main term restriction has an integral form. For $t,u in (0,h)$ let $q_f(t,u)$ be the limit of the four-factor value divided by $epsilon$, using (434) if $t+u<h$ and (436) with $v=1-t-u$ otherwise. The diagonal $t+u=h$ can be omitted. The calculations on page 139 give
#eq(452)[#smallfrm[$ q_f(t,u)=cases(
 g(t)+g(u)-g(t+u) & t+u<h,
 g(t)+g(u)+g(1-t-u)-2p & t+u>h). $]]
Here $p,g$ have the meanings on that page. No sign hypothesis is needed to compute the limits. Their uniform average is precisely
#eq(453)[$ 1/h^2 integral_0^h integral_0^h q_f(t,u) dt u dt t=D f. $]
Indeed the first two terms integrate to $2 h integral_0^h g$. The remaining terms involving $g$ cancel by reflecting both variables about $h/2$, and the constant contributes $-p h^2$. Substitution proves (453).

The cost $J(K)-8$ in (445) is thus the sum of four such averages, applying (453) in one variable after applying $E$ or $A/2$ in the other. These latter operations correspond to a balanced semiprime and to the limiting semiprime of vanishing least exponent after division by its midpoint value $2t$. For $K_1$ the four averages are each $-2$.

This argument locates a constraint on the shapes even when the arithmetic frequency of the corresponding lists is unknown. The next calculation answers a different question. If a coefficient change is concentrated in a shrinking region at the endpoint, how much of the resulting negative contribution can actually be discarded at displacement two?
#pagebreak()
= The cost at displacement two of changing the slope near zero

We can approach the quadratic kernel uniformly in value while retaining the derivative of the linear weight at zero. We analyze this change on the actual integers without assuming a uniform version of Proposition 22 for varying kernels.

Put
#eq(454)[#smallfrm[$ eta=L^(-1/2), quad Z_1=X^eta, quad Y_1=exp(L^(1/4)), quad
 K_0=ceil(100l). $]]
Let $chi$ be a fixed real function on $[0,infinity)$, supported on $[0,1]$, of class $C^3$, with $chi(0)=1$. For instance take $(1-t)_+^4$. Define
#eq(455)[$ k(t)=2t chi(t/eta), quad J_X(n)=sum_(d divides n) mu(d) k(x_d). $]
Here the extra term uses $x_d=log(d)/L$ with a fixed denominator throughout the dyad. Its derivative at zero is two and its supremum is $O(eta)$. This convention will let us evaluate its effect at the moving scale.

Let $B$ consist of the squarefree composites in $I$ rough through $Y_1$ with at most $K_0$ prime factors. On this set take
#eq(456)[$ H(n)=F_2(n), quad J(n)=J_X(n), quad W(n)=H(n)+J(n), $]
extended by zero elsewhere. Subscripts $0,1$ on each of these functions restrict respectively to no factor through $Z_1$ or at least one such factor. In particular $J_0=0$. Within the first class the weight agrees exactly with the quadratic value on each individual input. Thus every term of type two versus four there is zero.

For products with both arguments in $B$ define $P_(i j)$ and $N_(i j)$ as the sums of the positive and negative parts respectively of $W_i(n)W_j(n+2)$. In both sums use nonnegative magnitudes.
#pagebreak()
*Theorem 25.* Put $epsilon=L^(-0.042)$ and $t=T/Z$. The following entrywise comparison holds with the indices zero and one in that order,
#eq(457)[$ 1/Z mat(L_(0 0),L_(0 1); L_(1 0),L_(1 1))
 =mat(t+8,-6;-6,4)+O(epsilon). $]
Here $L_(i j)=[W_i,W_j]$ uses the actual displacement two. The ordinary masses of $W_0$ and $W_1$ in units of $X/L$ are respectively $3+O(epsilon)$ and $-2+O(epsilon)$. In particular,
#eq(458)[#smallfrm[$ N_(01)+N_(10)>=(12-O(epsilon)) Z, quad
 P_(00)+P_(11)>=T+(12-O(epsilon)) Z. $]]
All four absolute sums are $O_chi(Z)$. Thus both signs have bounded mass in pair units, with each sign carrying at least twelve units up to vanishing losses, despite the uniform smallness of $k$.

The off-diagonal constants in (457) are insensitive to the detailed shape of the transition. In particular, eliminating the two-versus-four losses on the first class has not given a lower bound for $T$. A signed gain has to survive an actual negative contribution on pairs in which only one integer has a small factor.

== The quadratic part

Using the extension of Theorem 8 on page 137, its one-position version, and (430), we have
#eq(459)[#smallfrm[$ m(H_0)=3+O(epsilon), quad m(abs(H_1)) ll epsilon,
 quad m(abs(H_0)) ll 1. $]]
In detail, the linear functional giving the mean of $F_2$ is $-f_2'(0)=4$. This follows either by summing multiples as in (328) with the square or by (430) with $j=2$. Removing primes costs $1+O(1/L)$. The marked estimate for the first prime through $Z_1$ costs $O(eta^0.084)$ after normalization.
#pagebreak()
The rank truncation at $K_0$ and the removal of repeated factors above $Y_1$ are smaller errors by (244) and square counting. By (423) with $K_2$ and the marked version of (136),
#eq(460)[#smallfrm[$ [H_0,H_0]=T+8Z+O(Z epsilon), quad
 [abs(H_1),abs(H)]+[abs(H),abs(H_1)] ll Z epsilon. $]]
Changing the rank cap in (423) from $ceil(2l)$ to $K_0$ is permitted by (392) at cost $O(Z L^(-0.049))$.

== Ordinary signed mass in the short range

For computing the mean of $J$ we may use the roughness through $Y_1$ without the other restrictions. Indeed $J_X$ vanishes on primes. The upper rank and square exceptions cost $O(X L^(-10))$ even with fixed weights bounded by a constant times $2^j$ at each position of a pair. For high ranks insert $2^(j-K_0)$ and use (244) without $A_J$.

Impose roughness by inclusion and exclusion through $floor(l^2)$ primes. Its tail is negligible by the divisor moments as in (284). Counting multiples gives
#eq(461)[#smallfrm[$ m(J)=L V sum_(d<=Z_1,P^-(d)>Y_1) mu(d)/d k(x_d)+O(L^(-9)), quad
 V=product_(p<=Y_1)(1-1/p). $]]
The total moduli are at most $Z_1 Y_1^(l^2)=X^(o(1))$, and completing the reciprocal tail is harmless.

Put $U=log Z_1$ and $f(w)=2w chi(w)$. The sum after the factor $L V$ in (461) equals
#eq(462)[#smallfrm[$ eta sum_(v,P^+(v)<=Y_1) 1/v sum_m mu(m)/m
 f((log v+log m)/U). $]]
The convolution removes all prime factors through $Y_1$, including their powers. Both sums have the effective constraint $v m<=Z_1$.
#pagebreak()
Uniformly for $a>=0$ we have
#eq(463)[$ sum_m mu(m)/m f(a+(log m)/U)=-f'(a)/U+O_chi(U^(-2)). $]
For a direct proof put $M(t)=sum_(log m<=t) mu(m)/m$ for $t>=0$. By the prime number theorem this decays faster than any inverse power of $1+t$, and $integral_0^infinity M(t) dt t=1$ by (170). Integrating by parts, including the atom at zero, gives
#eq(464)[$ -1/U integral_0^infinity M(t) f'(a+t/U) dt t. $]
Replace $f'(a+t/U)$ by $f'(a)$ using the finite first absolute moment of $M$ to obtain (463).

The reciprocal sum on the outer semigroup in (462) is $1/V$. With an additional factor $log v$ its value is
#eq(465)[$ 1/V sum_(p<=Y_1) (log p)/(p-1) ll (log Y_1)/V. $]
Since $f'(0)=2$ we may replace the averaged $f'((log v)/U)$ by two with error $O(log Y_1/U)$ after normalization. Thus
#eq(466)[$ m(J)=-2+O_chi(L^(-1/4)). $]

== Absolute mass despite the shrinking support

For $y>=0$ write $r_y(n)$ for the product of distinct prime factors of $n$ through $y$. The value $J_X(n)$ depends only on $s=r_(Z_1)(n)$. We prove
#eq(467)[$ m(abs(J)) ll_chi 1. $]
By (302), extending the absolute value to all rough inputs, the required upper estimate is
#eq(468)[#smallfrm[$ ll L V_(Z_1) sum_s abs(J_X(s))/ph(s)+o(1),
 quad V_(Z_1)=product_(p<=Z_1)(1-1/p). $]]
Here $s$ ranges over squarefree products from $(Y_1,Z_1]$, and $J_X(s)$ means the divisor expression itself regardless of interval.
#pagebreak()
For the use of (302) first truncate $omega(s)$ at $K_0$. The mask then costs at most $O_chi(2^(K_0))$, a fixed power of $L$, absorbed by increasing the internal precision. The larger ranks on the integer side were already discarded on page 146. On the reciprocal side we only increase an upper bound by including them.

Extend $f$ smoothly to the left in class $C^3$ with compact support. Fourier inversion yields
#eq(469)[#smallfrm[$ sum_s abs(J_X(s))/ph(s)<= eta/(2 pi)
 integral_(Real) abs(hat(f)(xi))
 product_(Y_1<p<=Z_1)(1+abs(1-exp(i xi log p/U))/(p-1)) dt xi. $]]
The product is $O((2+abs(xi))^2)$. Indeed use $abs(xi) log p/U$ for the numerator up to $exp(U/(2+abs(xi)))$, which has bounded total reciprocal cost. Above it use two and Mertens' estimate. The integral is finite by Cauchy's inequality and Plancherel applied to the third derivative. Since $L V_(Z_1) eta ll 1$, this proves (467).

== Joint estimates for the short-range term

We claim, for $J'$ equal to $J$ or $abs(J)$ and $A$ equal to any one of $J,abs(J),H_i,abs(H_i)$, that in either orientation
#eq(470)[$ [A,J']/Z=m(A)m(J')+O_chi(L^(-3)). $]
Here $i=0,1$. All arguments in (470) are restricted to $B$. To check this first extend the second input to the full rough set as in (461). The rest of its dependence is a mask of $r_(Z_1)$, truncated through $K_0$ factors at a negligible cost to the stated precision.

The proof of (283) applies with $Y_1$ as the lower limit, $Z_1$ as the upper one and $P_0=1$. We spell out the source condition and precision next.
#pagebreak()
For the first input leave the largest prime free as in (240). It exceeds $X^(1/K_0)>Z_1$ at every rank present. Hence the mask in $J$ and the index $i$ are known from the other primes. The variation of $H$ in the free prime exponent is at most $O(2^(K_0))$ per unit length, by its subset representation and the Lipschitz bound for $f_2$. Taking the absolute value preserves this estimate. Thus every source has the requisite progression estimate with arbitrary fixed logarithmic savings at the moduli through $Z_1^(l^2)=X^(o(1))$. The last prime and the complementary product both exceed $Y_1$ on the retained composite rows. The term at prime inputs is zero by definition.

The inversion of the mask has coefficients bounded by $O_chi(2^(K_0) 2^(omega(s)))$ at modulus $s$. This is sufficient by the same divisor moment argument as in (286). The local factor in (288) gives $SS$ with an error smaller than every logarithmic power. Together with the exceptional-set estimates this proves (470).

Inserting (459), (466) and (467) into (470), we get
#eq(471)[#smallfrm[$ [H_0,J]/Z, [J,H_0]/Z=-6+O(epsilon), quad
 [J,J]/Z=4+O(epsilon), $]]
#eq(472)[$ [abs(H_1),abs(J)]+[abs(J),abs(H_1)] ll Z epsilon. $]
Since $W_0=H_0$ and $W_1=H_1+J$, (460) proves (457). The absolute estimates follow from the marked and unmarked bounds used in (460) and (470). This proves Theorem 25. #fin

The decomposition pays for the change twice in the off-diagonal entries. Retaining just one of them would leave a spurious positive main term. Summing all four entries gives
#eq(473)[$ [W,W]/Z=t+8-6-6+4+O(epsilon)=t+O(epsilon). $]
#pagebreak()
= A bounded nonnegative comparison on the actual pairs

The obstruction in Theorem 23 applies at fixed degree. We now let the degree grow and impose the same bound on the number of factors. This yields nonnegative weights bounded by *one*, without the large coefficient in (277). The resulting reference depends only on the ordinary sum of the weights and the single prime count.

For a fixed $A>2$, define
#eq(474)[#smallfrm[$ k=ceil(A l/(log l)), quad Y=X^(1/l^4), quad
 R=sqrt(X) exp(-3L/l^2), quad U=log R. $]]
Write $calC$ for the set of squarefree composites in $I$ with $P^->Y$ and $j(n)<=k$. With $M$ the ordinary sum of $W$, put
#eq(475)[$ W(n)=bold(1)_(n in calC) sum_(d divides n) mu(d)(1-(log d)/U)_+^k,
 quad M=sum_I W. $]
The names $W$ and $M$ are local to this section.

*Theorem 26.* The weights on $calC$ are strictly positive and do not exceed one. Uniformly as $X$ grows with $A$ fixed,
#eq(476)[$ L M/X= k L/U-L pi_I/X+O_A(k^2/l^4), $]
#eq(477)[$ [W,W]=SS/X (M^2-pi_I^2)+T+O_A(X L^(-A+o(1))). $]
Consequently for every fixed $0<c<A-2$ it suffices on an unbounded sequence of dyads that
#eq(478)[$ (X [W,W])/(SS M^2) >= 1-(pi_I/M)^2+L^(-c). $]
In this test both arguments of the only shifted sum are composite and have rank at most $k$. The prime count on the right is unshifted. The exact reference must be retained even though its leading asymptotic has a simpler form.
#pagebreak()
== A volume formula for the weights

Let $n in calC$ have distinct prime factors $p_1,...,p_j$ and put $a_i=log(p_i)/U$. The fundamental theorem of calculus for each difference in (475) gives
#eq(479)[#smallfrm[$ W(n)=(k!)/((k-j)!) integral_(product_(i=1)^j [0,a_i])
 (1-sum_(i=1)^j t_i)_+^(k-j) product_(i=1)^j dt t_i. $]]
At $j=k$ the last power means the indicator of a strictly positive argument. The function differentiated $k$ times has a locally absolutely continuous derivative of order $k-1$. Thus the identity holds also for intervals crossing the cutoff.

The integral is positive on a small open box at the origin. Extending the box to the whole positive orthant makes the right side one by successive integration. Equivalently (479) is the probability that the first $j$ coordinates of a uniformly sampled point on the simplex of $k+1$ nonnegative coordinates of sum one each lie below their indicated bounds.

== Why the number of retained factors is sufficient

Let $V$ denote the sum in (475) on all rough squarefree inputs of $I$, including primes, without a rank cutoff, and zero elsewhere. It equals one on primes. For any fixed $B>=1$ we claim
#eq(480)[$ sum_(n in I,P^-(n)>Y,j(n)>k) B^(j(n)) <= X L^(-A+o(1)). $]
Put $s=l/(log l)^2>1$ for sufficiently large $X$. For the upper bound multiply by $s^(j(n)-k)$ and extend to all integers, counting only prime factors exceeding $Y$ in that power and in the original weight. Expansion over subsets gives
#eq(481)[$ ll X s^(-k) product_(Y<p<=2X)(1+(B s-1)/p). $]
The logarithm of the product is $O_B(s log l)=o(l)$ by Mertens' estimate, while $k log s=A l+o(l)$. This proves (480).
#pagebreak()
Put $E=V-P-W$. On its support $abs(E)<=2^j$. By (480) its absolute first and second moments are at most $X L^(-A+o(1))$. Since the retained weights are bounded, each term with one $E$ in expanding the following comparison costs at most its absolute first moment, and the term with two costs at most the second moment. Thus
#eq(482)[$ [W,W]=[V-P,V-P]+O_A(X L^(-A+o(1))). $]
Estimating a single discarded factor by its squared moment against the full population would lose half the exponent. Separating the retained weights avoids this loss.

== Arithmetic comparison before removing the primes

Write $M_V=sum_I V$. We have for any fixed $H>0$
#eq(483)[#smallfrm[$ [V,V]=SS M_V^2/X+O_H(X L^(-H)), quad
 [V,P],[P,V]=SS M_V pi_I/X+O_H(X L^(-H)). $]]
To see this, first drop squarefreeness at negligible cost by counting repeated primes above $Y$ and using fixed divisor moments. Each coefficient in the unmasked divisor sum has modulus at most one, independently of the degree. Restrict the divisor to be rough and truncate the common small-prime exclusion to $floor(l^2)$ factors, as in (30). The exceptional inputs with more factors have negligible cost even with the other divisor weights.

Each resulting modulus has the unique form $s d$ with $s$ composed of primes through $Y$ and $d$ rough through $Y$, and satisfies
#eq(484)[$ s d<=R Y^(l^2)<=sqrt(X) exp(-2 L/l^2). $]
The rounding error for the two lists is negligible. Apply (34)–(39), with the coefficient bound now one and the ordinary sum $M_V$ in (34). Here (34) follows just by counting multiples. The prime comparisons use Bombieri–Vinogradov individually at both orientations. This proves (483).
#pagebreak()
By (480), $M_V=M+pi_I+O_A(X L^(-A+o(1)))$. The ordinary sum $M$ is at most $X$. Hence substituting (483) into (482) and expanding $(M+pi_I)^2-2 pi_I(M+pi_I)$ proves (477).

== Ordinary size

Write $V_Y$ for the product in (33). Counting multiples as in (461) gives
#eq(485)[#smallfrm[$ M_V/X=V_Y sum_(d,P^-(d)>Y) mu(d)/d f((log d)/U)+O_H(L^(-H)), $]]
where $f(t)=(1-t)_+^k$. Convolve with the semigroup in (462) through $Y$. The bound in (463) holds with absolute error $O(k^2/U^2)$ since $norm(f'')_infinity<=k^2$ for $t>=0$. It follows from (465) that
#eq(486)[$ M_V/X=k/U+O(k^2(1+log Y)/U^2). $]
In fact the leading quantity is $-f'(0)/U$. The normalized reciprocal average of $log v$ over the semigroup is $O(1+log Y)$, which bounds the cost of replacing $f'((log v)/U)$ by $f'(0)$. Multiplying (486) by $L$ and using (480) gives (476). #fin

== The exact deficit

Set $P_X=pi_I/M$, $R_X=X[W,W]/(SS M^2)$ and $Z_0=SS pi_I^2/X$. Then
#eq(487)[$ R_X=1-P_X^2+P_X^2 T/Z_0+O_A(L^(2-A+o(1))/k^2). $]
In particular $P_X simt 1/(2k)$ and the known upper sieve bound $T ll Z_0$ gives $R_X=1+O(1/k^2)$. The entire information about the twin count in (487) is on the scale $1/k^2$ or below. The convergence of $R_X$ to one alone carries no lower bound for twins.
#pagebreak()
For example take $A=4$, $c=1$. We then have the following two different statements. The unconditional lower bound from nonnegativity of $T$ is, for any fixed $delta>0$ and all sufficiently large $X$,
#eq(488)[$ R_X>=1-P_X^2-L^(-2+delta). $]
The sufficient estimate on unbounded scales is
#eq(489)[$ R_X>=1-P_X^2+1/L. $]
For this particular implication the positive margin can be replaced by $L^(-c)$ for any fixed $0<c<2$. The choice of $c$ must precede the limit. Replacing $P_X^2$ in (489) by $1/(4k^2)$ is unjustified at this precision.

== Which individual rows influence the comparison?

The probability interpretation in (479) gives a pointwise description in addition to the bound by one. For $p divides n$ put $b_p=(1-log(p)/U)_+^k$ and $S(n)=sum_(p divides n) b_p$. Then for $n in calC$,
#eq(490)[$ max(0,1-S(n))<=W(n)<=1/(1+S(n)). $]
The first estimate is the union bound for the events that an individual simplex coordinate exceeds its cutoff. Two such events have joint probability $(1-a_i-a_j)_+^k<=b_(p_i)b_(p_j)$, by translation in the simplex. Thus the number $D$ of failed cutoffs satisfies $EE D^2<=S+S^2$. If $S>0$, Cauchy's inequality gives $Prob(D>0)>=S/(1+S)$, proving (490). If $S=0$ the assertion is immediate.

In particular a single prime factor $p$ enforces
#eq(491)[$ W(n)<=1-b_p<=k log(p)/U. $]
Even with positive terms we cannot count every composite pair as one. Equations (490)–(491) keep the short factors in the row weights.
#pagebreak()
= The sharp degree requirement for pointwise positivity

There is an exact endpoint to the positivity argument on page 151. The degree need only be two less than the desired rank. In a natural polynomial class no smaller degree suffices.

*Theorem 27.* For $m>=1$ let $f_m$ be as in (420). The value $D_u f_m$ is between zero and one at every positive list of sum one and length at most $m+2$. At length $m+2$ it is zero. There are open regions with strictly negative value at length $m+3$.

More generally, let $f$ be a nonzero polynomial on $[0,h]$, nonnegative there, with $f(h)=0$, extended by zero to the right. If $D_u f>=0$ for all positive lists of sum one and lengths two through $r$, then $f$ has a zero of order at least $r-2$ at $h$. In particular, for $r>=3$, degree at most $r-2$ and $f(0)=1$, the only possibility is
#eq(492)[$ f=f_(r-2). $]

*Proof of necessity.* Write $m$ for the actual order of vanishing at $h$, so that
#eq(493)[$ f(h-s)=c s^m+O_f(s^(m+1)), quad c>0 quad (s arrow.r 0+). $]
Put $l_0=m+1$ and choose $l_0$ entries equal to $epsilon$, together with two entries equal to $h-l_0 epsilon/2$. The terms containing both large entries vanish for small $epsilon$. Those containing neither give an order $l_0$ difference near zero, of size $O_f(epsilon^(m+1))$. Each choice of a single large entry has a minus sign and leaves the other $l_0$ differences at the cutoff. Thus
#eq(494)[#smallfrm[$ D_u f=-2 c epsilon^m sum_(i=0)^(l_0) (-1)^i binom(l_0,i)(l_0/2-i)_+^m
 + O_f(epsilon^(m+1)). $]]
#pagebreak()
The sum multiplying $-2c epsilon^m$ is $m!$ times the probability density at $l_0/2$ of the sum of $l_0$ independent uniforms on $[0,1]$. Indeed inclusion and exclusion on the unit cube gives the volume below level $x$ as
#eq(495)[$ 1/(l_0 !) sum_(i=0)^(l_0) (-1)^i binom(l_0,i) (x-i)_+^(l_0). $]
Differentiate at the midpoint. This density is strictly positive there by convolution of positive interval densities. Hence (494) is strictly negative at rank $m+3$. Perturbing the entries while preserving their sum gives distinct entries on an open set, proving necessity.

== Sufficiency and the displaced cutoff

For the first assertion we prove a slightly stronger statement. Let $a_i>0$ with $sum a_i>=2$ and consider the alternating difference of $(1-t)_+^m$ at zero with these increments. Through length $m$ use (479). At length $m+1$ this is a difference of two box volumes, one inside the other, giving a number between zero and one.

At length $m+2$ take the first $m$ increments as a box of side lengths $a_1,...,a_m$. Let $p$ denote the density of the sum of the independent uniform coordinates on this box. Put $c_0=sum_(i<=m) a_i/2$ and write $d,e$ for the last two increments. Up to the positive factor $m! product_(i<=m) a_i$ the answer is
#eq(496)[$ integral_(1-d)^1 p(t) dt t-integral_(1-d-e)^(1-e) p(t) dt t. $]
The density is symmetric about $c_0$ and nonincreasing with distance from that point. To verify this, start with one interval and note that convolution with a centered uniform density integrates over a moving interval. Its derivative on the positive half-line is nonpositive almost everywhere by comparison of the two endpoint values.
#pagebreak()
The first interval of (496) has center $1-d/2$ and the second has center $1-d/2-e$. The first center is at least as close to $c_0$ as the second precisely when
#eq(497)[$ 1-d/2-e/2<=c_0. $]
This is exactly the assumption on the sum of the increments. Apply the same moving interval observation to (496). The answer is nonnegative, and zero at equality. Before subtraction the first integral times its positive factor is at most one, since the unnormalized volume is bounded by that of the standard simplex times $m!$. Taking $a_i=2u_i$ completes the proof of Theorem 27. #fin

In (475), $sum a_i=log n/U>2$ with the notation of (479). We may therefore enlarge $calC$ to include ranks $k+1$ and $k+2$, with weights in $[0,1]$ on the enlarged set. The comparison (477) and the test (478) hold with the new ordinary sum, since the discarded tail estimate (480) only improves. Strict positivity is not required in the extra ranks.

== The extremal bivariate kernel

Let $r>=3$. Suppose $K$ in (420) is nonincreasing separately on $[0,h]^2$, has degree at most $r-2$ in each variable, and satisfies
#eq(498)[$ w_K(u,v)>=0 quad (2<=abs(u),abs(v)<=r). $]
Then necessarily
#eq(499)[$ K=f_(r-2) tensor f_(r-2), quad J(K)=4(r-2)(r-3). $]
Indeed take the second list to be a balanced semiprime to obtain the assertion of (492) for $K(s,0)$. Use the same argument for $K(0,t)$. For fixed $0<t<=h$ the polynomial $K(s,0)-K(s,t)$ is nonnegative by monotonicity and has nonnegative list differences through rank $r$ by the semiprime test. Apply Theorem 27, including the case of the zero polynomial, then evaluate at $s=0$ to fix the multiple. This gives (499).
#pagebreak()
== Finite checks

We checked the subset differences at lengths two through eight on all nondecreasing lists with entries from one through seven. For length $j$ the degrees ran from $max(1,j-2)$ to $j$. The two cutoffs used the doubled entries divided by their original sum and by one less than that sum, respectively. Among 38,506 cases, 6,399 tested the exact midpoint equality at length $m+2$. The checks used integers throughout. We also tested the negative configuration in (494) for $f_m$ at every degree from one through sixty, taking $epsilon=1/(10(m+1))$.

For the scalar identity (453) we integrated both polynomial pieces of (452) over the two triangles with exact fractions for 800 polynomials through degree twenty. We tested (445) on 10,000 tensor monomials. These checks are independent of finite prime counts.

For a separate test of (475) take $k=4$, $Y=3$, $R=X^0.40$, and include the two extra ranks permitted by Theorem 27. The table gives $X=2^e$, the number of retained squarefree composites, the number among them of rank five or six, and the number of pairs before weighting.

#align(center)[#table(columns:4,align:right,stroke:none,inset:(x:8pt,y:4pt),
table.hline(stroke:.6pt),[$e$],[Retained],[Extra ranks],[Pairs],
table.hline(stroke:.4pt),
[13],[1,617],[0],[470],
[16],[14,215],[4],[4,607],
[19],[120,725],[326],[41,642],
[21],[497,121],[2,931],[176,488],
table.hline(stroke:.6pt))]
We enumerated the squarefree divisors of each input and checked the range of the resulting weights to absolute tolerance $10^(-12)$. These computations use fixed toy parameters. They do not test the error in (487) with a growing degree or establish (489).
#pagebreak()
= Sorting by the actual small prime factors

We keep the cutoff $R$ of (474), very close to the square root. We have seen how changing the divisor coefficients can introduce signed terms. We now leave the nonnegative weight (475) unchanged and sort each input by its exact set of small prime divisors. The only unknown term of substantial size in the joint law occurs when both sets are empty.

Fix $A=4$ in (474), write $lambda=k/U$ and take
#eq(500)[$ 0<a<=a_0, quad z=exp(a/lambda), quad
 r(n)=product_(Y<p<=z,p divides n) p. $]
Unless explicitly varied, $a$ is fixed. Uniform assertions below are for $a$ in a fixed compact subinterval of $(0,infinity)$. In particular $z>Y$ eventually. The empty set is represented by the label one. Put
#eq(501)[$ W_r(n)=W(n) bold(1)_(r(n)=r), quad M_r=sum_I W_r. $]
As before $P$ is the prime indicator, $T=[P,P]$, $Z=SS X/L^2$ and $Z_0=SS pi_I^2/X$.

*Theorem 28.* In total absolute error over both labels,
#eq(502)[#smallfrm[$ sum_(r,s) abs([W_r,W_s]-SS M_r M_s/X
 -(T-Z_0) bold(1)_(r=s=1)) <= Z calE_a, $]]
where a bound of the following size is admissible,
#eq(503)[$ calE_a=exp(-k log log k + k(log a-1)+o(k)). $]
In particular $calE_a$ is smaller than every inverse power of $k$. No estimate of $T$ is used to select the labels. The exponential rate describes the cost of the particular truncation below. We make no claim that the signed cell errors must reach that size.

The precision is different from (477). Here we allow a separate coefficient of modulus at most one on every pair of exact lists, including selections made after counting the pairs.
#pagebreak()
== An expansion respecting the modulus

For a squarefree $b$ composed of primes in $(Y,z]$, $r divides b$, and squarefree $c$ with prime factors above $z$, define
#eq(504)[#smallfrm[$ C_r(b c)=mu(b/r) mu(c) sum_(e divides r) mu(e) (1-log(e c)/U)_+^k. $]]
Set the coefficient to zero for all other cases. On squarefree $Y$-rough integers we have the exact identity
#eq(505)[$ V(n) bold(1)_(r(n)=r)=sum_(q divides n) C_r(q), $]
where $V$ includes primes and has no rank cap as on page 151. Indeed summing $mu(b/r)$ over $r divides b divides r(n)$ detects the precise label $r$. After this step every divisor on the right of the original weight splits as $e c$ with $e divides r$. For a fixed modulus the total coefficient cost is
#eq(506)[$ sum_r abs(C_r(b c))<=sum_(r divides b) 2^(omega(r))=3^(omega(b)). $]
Keep just $q<=R$ in (505), retaining the original squarefree and roughness conditions on the input. Call the result $V_r^*$. If $b c>R$ contributes to the discarded part, then $log c>U-log b$. For $m=omega(r(n))$ we have $log b<=m a U/k$. Consequently
#eq(507)[#smallfrm[$ sum_r abs(V(n) bold(1)_(r(n)=r)-V_r^*(n))
 <= 4^(j(n)) min(1,(a m/k)^k). $]]
This uses $sum_(q divides n) 3^(omega(q))=4^(j(n))$. The same bound without the minimum controls the sum of absolute values of the retained terms, and also the full untruncated weights. The advantage in (507) is that the truncation width is determined by the marked factors of the row itself.
#pagebreak()
== Summing the truncation error

We claim that the sum of the right side of (507) over the rough population costs at most $(X/L) calE_a$. For two rough inputs a distance two apart the sum with an extra $4^j$ on the other side costs at most $Z calE_a$. Either orientation is allowed. The $o(k)$ in (503) may be enlarged at each step.

First discard ranks above $k$ on either side. If only one rank is large, apply (480) there and use $4^k=L^(o(1))$ at the other position. If both are large use Cauchy's inequality with $B=16$ in (480) on both sides. This costs $X L^(-4+o(1))$, which suffices since $k log log k=o(l)$.

Now put $J=ceil(k/sqrt(log k))$. For a rank exceeding $J$ but at most $k$, prescribe the first $h=floor(J/3)$ factors on that side. Their product $v$ is at most $(2X)^(1/3)$. The upper sieve for multiples of $v$ rough through $Y$, with the other input also rough, gives
#eq(508)[$ ll X/(v (log Y)^2). $]
Indeed the factors of $v$ exceed $Y$. On the progression the local dimension is two except at two. Level $X^(1/3)$ suffices. For one input use a single factor $log Y$ instead. The reciprocal sum over such products is at most
#eq(509)[$ (C log l)^h/(h!)<=exp(-(1/3+o(1))k sqrt(log k)). $]
Here $sum_(Y<p<=2X) 1/p=O(log l)$. This saving absorbs $16^k$ and the factors $l^8$ or $l^4$ from the sieve, with room beyond (503).

It remains to consider ranks at most $J$. Their total weight bound $16^J$ is $exp(o(k))$, and the marked product has size at most $z^J=X^(o(1))$.
#pagebreak()
Prescribe the entire marked product and apply (508) again. After removing the length factors and the allowed $exp(o(k))$, the cost for either estimate is at most
#eq(510)[#smallfrm[$ sum_(m>=0) (a m/k)^k (C log l)^m/(m!)
 <= (a/(ee t))^k exp(C exp(t) log l) $]]
for any $t>0$. This follows by maximizing $x^k exp(-t x)$ on the positive line. Take $t=log k-2 log log k$. Then $exp(t) log l=o(k)$ and $log t=log log k+o(1)$. This proves both claims about (507).

== Main terms and the empty cell

The estimates (483) extend to the truncated family with negligible total absolute errors over all labels. We give the coefficient detail. Write $M_r^*=sum_I V_r^*$. For each fixed $H>0$,
#eq(511)[#smallfrm[$ sum_(r,s) abs([V_r^*,V_s^*]-SS M_r^* M_s^* /X) ll_H X L^(-H), $]]
#eq(512)[#smallfrm[$ sum_r abs([V_r^*,P]-SS M_r^* pi_I/X) ll_H X L^(-H), $]]
also in the opposite orientation. On dropping squarefreeness and truncating the exclusion through $Y$, the absolute coefficients at a combined modulus are bounded in sum over labels by $3^(omega(q))$ from (506), with $q$ its part above $Y$. Thus the discarded errors on exceptional inputs are bounded by fixed divisor moments, as in (30).

All moduli satisfy (484). The rounding losses for pairs still save every logarithmic power, since the extra multiplicity has an ordinary divisor majorant. The common-factor correction in (38) uses
#eq(513)[$ sum_(q<=R,p divides q) 3^(omega(q))/q ll L^3/p, $]
which follows by writing $q=p d$ and using the reciprocal third divisor moment.
#pagebreak()
For (512) the multiplicity is absorbed into Bombieri–Vinogradov by Cauchy's inequality as in (286). The local products are unchanged. All nontrivial factors of $q$ exceed $Y$, and the small-prime mask is common. This proves (511)–(512).

Write $V_r=V bold(1)_(r(n)=r)$. Equations (507)–(510) give the cost of restoring $V_r$ in the brackets, including the prime at the opposite position since primes are rough. The sum over $r$ of the absolute errors in the ordinary masses is at most $(X/L) calE_a$. The sum of the absolute ordinary masses of $V_r$ is $O(k X/L)$ by positivity through rank $k$, (476) and (480). The same bound therefore applies to the truncated masses. Multiplying out the two reference factors costs $O(k Z calE_a)$, which is absorbed in (503).

The removal of ranks above $k$ now costs $X L^(-4+o(1))$ as on page 161. We have thus proved the product formulas for
#eq(514)[$ W_r+bold(1)_(r=1) P. $]
Expanding the two prime subtractions, the mixed main terms cancel and only $(T-Z_0) bold(1)_(r=s=1)$ remains in addition to the product of the composite masses. This proves Theorem 28. #fin

In particular for bounded real functions $f,g$ on the labels with modulus at most one, put $W_f(n)=W(n)f(r(n))$ and $M_f=sum_I W_f$. Then
#eq(515)[#smallfrm[$ [W_f,W_g]=SS M_f M_g/X+(T-Z_0)f(1) g(1)+O(Z calE_a). $]]
An arbitrary selection with $f(1)=0$ loses the twin count even if the selection has a large positive ordinary mean. To get a signed test we will keep the value one at the empty list and calculate the smaller bias in the other cells.
#pagebreak()
= The single-list bias at the scale of the twin count

Let $u_p=lambda log p$ and set
#eq(516)[#smallfrm[$ pi_p(s)=(1-exp(-s u_p))/(p-exp(-s u_p)), quad Y<p<=z. $]]
At $s=1$ these are real probabilities. Use $calB_s(f)$ for the expectation of a bounded mask $f$ under independent selection of the marked primes with these probabilities, extended analytically in $s$ near one by the finite product formula. The product of the selected primes is the argument of $f$. Write
#eq(517)[#smallfrm[$ D_1 F=-F'(1)-1/2 F''(1), quad
 D_2 F=F''(1)+5/6 F'''(1)+1/8 F^((4))(1). $]]

*Theorem 29.* Uniformly over masks $abs(f)<=1$,
#eq(518)[#smallfrm[$ (M_f+pi_I f(1))/(X lambda)
 =calB_1(f)+(D_1 calB_(dot)(f))/k+(D_2 calB_(dot)(f))/k^2+O_a(k^(-3)). $]]
The dots indicate the variable $s$ of the expectations. The numerator includes the primes. In particular the leading independent law alone has insufficient precision for a shift-two test. The first correction can have size $1/k$ in these units, whereas a twin-pair contribution to the normalized joint law has size at most $O(1/k^2)$.

For the empty list write
#eq(519)[$ E(a)=integral_0^a (1-exp(-u))/u dt u, quad p(a)=exp(-E(a)). $]
In (518) with $f=bold(1)_(r=1)$ we may replace the analytic function $calB_s(f)$ by $p(a s)$, with no change to the error. This gives an elementary analytic calibration at a single moving threshold. No assumption about independence of the two factor lists at displacement two is used.
#pagebreak()
== Removing the constraint on the modulus in the mean

Write $F(t)=(1-t)_+^k$ for $t>=0$, and $V_z=product_(p<=z)(1-1/p)$. In the harmonic main term of (504)–(505) we may sum $b,c$ without imposing $b c<=R$. To see this, for $m=omega(b)$ the portion lost at $b c>R$ in absolute value summed over labels is bounded, after division by $X$, by
#eq(520)[#smallfrm[$ V_Y sum_b 3^(omega(b))/b min(1,(a m/k)^k)
 sum_(c<=R,P^-(c)>z) 1/c. $]]
Here $V_Y$ is defined as on page 153, and $b$ is squarefree with primes in $(Y,z]$. The last sum is bounded by the Euler product over $z<p<=R$, hence by $O_a(k)$. Apply (510) with three times the reciprocal mass to the $b$ sum. Since $V_Y ll l^4/L$ this costs $O_(a,H)(lambda k^(-H))$ for every fixed $H$. The errors from ordinary counting and restoring the full weight were already bounded on pages 161–163.

For a fixed $r$, summing $mu(b/r)/b$ over the permitted multiples gives $V_z/(V_Y ph(r))$. Thus
#eq(521)[#smallfrm[$ (M_r+pi_I bold(1)_(r=1))/X =
 V_z/ph(r) sum_(e divides r) mu(e)
 sum_(c,P^-(c)>z) mu(c)/c F((log(e c))/U)+E_r, $]]
where $sum_r abs(E_r) ll_(a,H) lambda k^(-H)$ for each fixed $H$. Here and below the label sum ranges over all squarefree products of marked primes. The formula includes labels with no observed entries. Its error is a total absolute estimate, so we need no relative estimate for individual sparse labels.
#pagebreak()
Convolve as in (462)–(465), now with all primes through $z$. Let $D$ be a random positive integer with $P^+(D)<=z$ and probability $V_z/D$. This is normalized by the geometric series at each prime. Put $B=lambda log D$ and
#eq(522)[$ g_k(v)=(1-v/k)_+^(k-1). $]
For each value of $D,e$ the normalized inner sum after convolution is evaluated by (463), using $norm(F'')_infinity<=k^2$. Before division by $lambda$ the leading term is $lambda g_k(B+lambda log e)$ and the error is $O(lambda^2)$. Consequently
#eq(523)[#smallfrm[$ (M_r+pi_I bold(1)_(r=1))/(X lambda)=
 1/ph(r) EE sum_(e divides r) mu(e) g_k(B+lambda log e)+E_r', $]]
with $sum_r abs(E_r') ll_(a,H) k^(-H)$ for every fixed $H$. For the new error after normalization we used
#eq(524)[$ lambda sum_r 2^(omega(r))/ph(r) ll lambda l^8 ll_H k^(-H). $]
Indeed the product is $O((log z/log Y)^2)$ and $lambda asymp k/L$.

== The analytic product

For $Repart s>0$ put
#eq(525)[#smallfrm[$ L_z(s)=EE exp(-s B)=product_(p<=z) (1-1/p)/(1-exp(-s u_p)/p), $]]
#eq(526)[#smallfrm[$ A_f(s)=L_z(s) sum_r f(r) product_(p divides r) (1-exp(-s u_p))/(p-1). $]]
We use $u_p=lambda log p$ also for the smaller primes. Direct multiplication yields the exact identity
#eq(527)[$ A_f(s)=L_Y(s) calB_s(f). $]
#pagebreak()
Uniformly on $abs(s-1)<=1/2$, the absolute value of $L_z$ is at most one, and the sum in (526) is bounded by a constant depending only on the upper limit for $a$. Use $abs(1-exp(-s u_p))<=abs(s)u_p$ and the reciprocal prime sum with a logarithm. Similarly
#eq(528)[$ L_Y(s)=1+O(lambda log Y)=1+O(k^(-3)). $]
Indeed $lambda log Y ll k/l^4$. Cauchy's inequalities give the same error for any fixed number of derivatives at one. For real $t$,
#eq(529)[$ abs(A_f(1+i t)) ll_a (2+abs(t))^2. $]
Use the smaller of two and $abs(1+i t)u_p$ in the product, splitting at $u_p=1/(2+abs(t))$. The bound follows as on page 148.

For the empty list, $A_f=L_z$. Expanding its logarithm gives, on the same disk,
#eq(530)[#smallfrm[$ log L_z(s)=-sum_(p<=z) (1-exp(-s u_p))/p+O_a(lambda)
 =-E(a s)+O_a(lambda). $]]
Terms of degree at least two at each prime cost $O(lambda log(p)/p^2)$ by the mean value integral for the exponential. For the last equality use $sum_(p<=v) log p/p=log v+O(1)$ and partial summation with the smooth function $(1-exp(-s u))/u$ on $[0,a]$, continued to zero. Equivalently $E(a s)$ denotes its integral over that interval. This also proves the claim about the empty-list derivatives by (528).

== Integration at the central scale

The inversion formula for the truncated power in (522) gives
#eq(531)[#smallfrm[$ g_k(v)=integral_(Real) H_k(t) exp(-(1+i t)v) dt t, quad
 H_k(t)=((k-1)! exp(k(1+i t)))/(2pi k^(k-1)(1+i t)^k). $]]
#pagebreak()
For example invert the Fourier transform of $exp(-x)x_+^(k-1)/(k-1)!$ at $x=k-v$. Substitute (531) into (523) and sum against the mask $f$. For each $X$ the product and the label list are finite and the expectation can be interchanged by absolute convergence. The main expression is
#eq(532)[$ integral_(Real) H_k(t) A_f(1+i t) dt t. $]
Stirling's estimate gives $abs(H_k(t)) ll sqrt(k)(1+t^2)^(-k/2)$. Thus the portion outside $abs(t)<=1/4$ is exponentially small using (529), and
#eq(533)[$ integral_(Real) abs(t)^j abs(H_k(t)) dt t ll_j k^(-j/2) $]
for fixed $j$ and large $k$. Taylor expansion through degree five, with the uniform disk bound, has integrated remainder $O_a(k^(-3))$.

The signed moments are obtained by expanding $i t=(1+i t)-1$ and applying (531) at zero with the corresponding order,
#eq(534)[#smallfrm[$ integral_(Real) (i t)^j H_k(t) dt t =
 sum_(r=0)^j (-1)^(j-r) binom(j,r) product_(m=1)^r(1-m/k). $]]
For $j=0,1,2,3,4,5$ they are respectively
#eq(535)[#smallfrm[$ 1, quad -1/k, quad -1/k+2/k^2, quad
 5/k^2+O(k^(-3)), quad 3/k^2+O(k^(-3)), quad O(k^(-3)). $]]
Inserting these values with the Taylor factorials gives (517). Equations (527)–(530) prove Theorem 29. #fin

For disjoint fixed intervals of the $u_p$, the corresponding counts have independent Poisson limits with intensity $(1-exp(-u)) dt u/u$. Indeed (516) has maximum tending to zero and squared probabilities of vanishing sum, and (530) gives the means by subtraction. This statement concerns interval counts. Formula (518) keeps the discrete locations for arbitrary masks.
#pagebreak()
= One threshold on the least prime

Keep the notation of (474)–(475) with $A=4$. Define the bit
#eq(536)[$ B_a(n)=cases(+1 & lambda log P^-(n)>a, -1 & "otherwise"). $]
On the support of $W$ this is exactly the test of the empty label, with values $+1,-1$. Let $S_X(a)$ and $D_X(a)$ be the sums of $W(n) W(n+2)$ on equal and unequal bits respectively. Set $G_X(a)=S_X(a)-D_X(a)$. These sums use only squarefree composite pairs of rank at most $k$ at both positions.

Define functions of $a$ by
#eq(537)[#smallfrm[$ c(a)=D_1(p(a dot)), quad d(a)=D_2(p(a dot)), quad
 c(a)=p(a) exp(-a)(a+1-exp(-a))/2, $]]
where the operators act in the variable $s$ of $p(a s)$. The last identity follows by differentiating (519). Let $m$ be the positive solution of $E(m)=log 2$, unique since $E$ is strictly increasing from zero to infinity. Put
#eq(538)[$ b=-c(m)/p'(m), quad a_k=m+b/k. $]

*Theorem 30.* With these constants,
#eq(539)[$ G_X(a_k)=T-2 C Z_0/k+O(Z_0/k^2), $]
#eq(540)[#smallfrm[$ C=4(d(m)+b c'(m)+b^2 p''(m)/2),
 quad 0.1933231<C<0.1933232. $]]
In particular, if on arbitrarily large dyads the two nonnegative sums satisfy
#eq(541)[$ S_X(a_k)>=D_X(a_k), $]
then there are infinitely many twin primes. The threshold is determined by two absolute constants and the degree. It requires neither $pi_I$ nor an empirical choice of a median. The constants in (538) are exact. A fixed decimal approximation to the leading term need not preserve the conclusion for unbounded $k$.
#pagebreak()
== Signed and unsigned medians

Let
#eq(542)[$ H_X(a)=pi_I+sum_(n in I) W(n) B_a(n). $]
All primes carry bit $+1$. From (515) and $Z_0=SS pi_I^2/X$,
#eq(543)[#smallfrm[$ G_X(a)=T+Z_0 ((H_X(a)/pi_I)^2-2H_X(a)/pi_I)+O(Z calE_a). $]]
The linear term in $H_X$ is important. Centering the sum including primes and centering the composite sum lead to distinct comparisons.

Apply (518) to twice the empty-list indicator minus one. Simplifying the constant mask by (528) gives
#eq(544)[#smallfrm[$ H_X(a)/(X lambda)=2p(a)-1+2c(a)/k+2d(a)/k^2+O(k^(-3)). $]]
For $s$ in any fixed bounded real interval take
#eq(545)[$ a=a_k+s/k^2. $]
Since $p(m)=1/2$ and $b p'(m)+c(m)=0$, the two leading orders in (544) cancel. Also
#eq(546)[$ (X lambda)/pi_I=2k(1+O(l^(-2)+L^(-1))). $]
Thus Taylor expansion yields, uniformly in $s$,
#eq(547)[$ H_X(a)/pi_I=(C+4s p'(m))/k+O(k^(-2)). $]
Inserting this in (543) gives
#eq(548)[#smallfrm[$ G_X(a_k+s/k^2)=T-2 Z_0/k (C+4s p'(m))+O(Z_0/k^2). $]]
This proves (539) apart from the numerical enclosure. At the unshifted median $m$ the answer is instead
#eq(549)[$ G_X(m)=T-(1-(4c(m)-1)^2) Z_0+O(Z_0/k). $]
The coefficient subtracted in (549) lies between $0.84632$ and $0.84634$.
#pagebreak()
== A forced change over a short interval

Let $s_*=-C/(4 p'(m))$. The bounds below imply
#eq(550)[$ 0.14298<s_*<0.14301. $]
If $T=0$ then for each fixed $s<s_*$, $G_X(a_k+s/k^2)$ is strictly negative at sufficiently large such scales. For each fixed $s>s_*$ it is strictly positive for all sufficiently large $X$, with no assumption on the twins. Thus signs at two nearby thresholds cannot be interchanged without justification.

The difference of the two comparisons is an estimate about the actual displacement and does not contain the unknown count. In particular, writing $a'=a_k+1/(4k^2)$, we have
#eq(551)[$ G_X(a')-G_X(a_k)=-2 p'(m) Z_0/k+O(Z_0/k^2). $]
Only a pair with exactly one least prime in the intervening band can contribute to this difference. Let $J_-$ count such pairs with the other scaled least logarithm at most $a_k$ and $J_+$ those with the other above $a'$, always with weight $W(n)W(n+2)$ and allowing either orientation. The first type changes from unequal to equal bits. The second changes the other way. Therefore
#eq(552)[$ J_--J_+=-p'(m) Z_0/k+O(Z_0/k^2). $]

One can also evaluate their separate leading sizes. Let $M_*$ be the ordinary composite weight in the band. Subtracting (544) at the two ends and using (546) gives
#eq(553)[$ M_(*) /pi_I=-p'(m)/(2k)+O(k^(-2)). $]
The ordinary masses to either side are $(k+O(1))pi_I$. Apply (515) at the larger cutoff, with one argument the band indicator. Its empty-list value is zero, so
#eq(554)[$ J_-, J_+=-p'(m) Z_0+O(Z_0/k). $]
These are two separate estimates on weighted composite pairs. The gain in (552) does not give the starting value in (541).
#pagebreak()
== Certified bounds for the threshold

The following interval suffices.
#eq(555)[$ 0.841747772786025<m<0.841747772786026. $]
For $E(x)$ use the alternating series through degrees 24 and 25 with terms $(-1)^(i+1)x^i/(i dot i!)$, starting at one. Compare at the two rational endpoints with $2 sum_(j=0)^21 3^(-2j-1)/(2j+1)$ for $log 2$, adding $3/3^45$ for its upper bound. Monotonicity gives (555).

For reproducibility put $e=exp(-m)$ and $p_j=partial_s^j p(m s)$ evaluated at one. Use the degree 25 exponential series at the upper endpoint for the lower bound on $e$, and degree 24 at the lower endpoint for the upper bound. Starting with $p_0=1/2$, use
#eq(556)[#smallfrm[$ q_j=(-1)^j (j-1)! (1-e sum_(i=0)^(j-1) m^i/(i!)), quad
 p_(n+1)=sum_(i=0)^n binom(n,i) q_(i+1) p_(n-i). $]]
Here $q_j$ is the $j$th derivative of $log p(m s)$ at one, by (519). Use $p'(m)=p_1/m$, $p''(m)=p_2/m^2$ and
#eq(557)[#smallfrm[$ c'(m)=2p'(m)c(m)+e(2e-m)/4, quad
 d(m)=p_2+5p_3/6+p_4/8. $]]
Rational interval substitution yields
#eq(558)[#smallfrm[$ -0.3380130<p'(m)<-0.3380129, quad
 0.4496793<b<0.4496794, $]]
as well as (540), (550) and the bound following (549). This finishes the proof of Theorem 30. #fin

Since $2 C>0.3866$, a deficit as large as $0.3866 Z_0/k$ on the left of (541) would still suffice on an unbounded sequence.
#pagebreak()
= A threshold chosen before examining pairs

The threshold in (538) uses no observations. If the individual weights are available, we can calibrate to much higher precision while still avoiding any search for prime pairs.

On all squarefree inputs of $I$ rough through $Y$ with $j(n)<=k$, including the primes, calculate the divisor sum of (475). Denote this weight by $V^+$, extended by zero to the other inputs. Thus $V^+=W+P$, though the calculation requires no subtraction of the prime indicator. By (479) it has values in $[0,1]$. For any real $a$ put
#eq(559)[$ H_X(a)=sum_I V^+(n) B_a(n). $]
In every bounded range of positive $a$ this equals (542) for large $X$.

Let $a_X^0$ be the first threshold at which $H_X(a)<=0$. For a prescribed target $h_X$ put $a_X(h_X)$ equal to the first threshold with $H_X(a)<=h_X$. Use the convention of (536) at a jump.

*Theorem 31.* If $h_X=o(X/(k L))$, then
#eq(560)[$ a_X(h_X)=m+b/k+(s_*+o(1))/k^2. $]
Writing
#eq(561)[$ E_*=exp(-k log log k+k(log m-1)+o(k)), $]
we have
#eq(562)[#smallfrm[$ G_X(a_X(h_X))=T+SS/X (h_X^2-2 pi_I h_X)+O(Z E_*). $]]
In particular $G_X(a_X^0)=T+O(Z E_*)$. Uniformity of (502) over the threshold near $m$ is needed here because this is a selection using the measured weights.

For example put $h_X=(X/L) exp(-k)$. At this threshold (541) again suffices, with a gain in the twin count of at least $(2+o(1)) Z_0 exp(-k)$ on every sufficiently large successful scale.
#pagebreak()
*Proof.* Equation (547) at $s=s_* plus.minus delta$ puts $H_X$ strictly on either side of the target for each fixed $delta>0$ and large $X$, in decreasing order. Monotonicity gives (560), including existence of the first crossing. At a jump with scaled logarithm near $m$ only rows with one particular least prime $p$ change bit, so the jump is at most
#eq(563)[$ 2 (X/p+1) ll X exp(-m U/(2 k)). $]
This is negligible compared with $(X/L) E_*$. Substitute $H_X(a_X(h_X))=h_X+O(X exp(-m U/(2 k)))$ in (543). The rate (503) becomes (561) by (560). This proves (562). #fin

The signed excess can be related directly to the first median by inequalities. For $h_X=(X/L) exp(-k)$ put
#eq(564)[$ a^-=a_X(h_X), quad a^+=a_X(-h_X). $]
We then have
#eq(565)[$ G_X(a^+)-G_X(a^-)= (4+o(1)) Z_0 exp(-k), $]
and the sign at $a^+$ is positive eventually even if $T=0$. If a dyad has no twins, the sign at $a^-$ is negative for sufficiently large $X$. The difference in (565) alone supplies no sign at the lower threshold.

== How much information is in the full labels?

Now divide the joint weights $[W_r,W_s]$ by their total $[W,W]$, obtaining a probability $J$ on ordered pairs of marked lists. The total is positive eventually by (476)–(477). Let $J_1,J_2$ be its two marginals, $mu_r=M_r/M$ the ordinary composite probability, and $e$ the point mass on the empty list. Here $mu_r$ denotes a probability and is unrelated to the Möbius signs.
#pagebreak()
Put
#eq(566)[$ Delta=(T-Z_0)X/(SS M^2). $]
By the upper sieve and (476) this is $O(k^(-2))$. For a signed measure on the labels let $norm(dot)_1$ be the sum of absolute masses.

*Proposition 32.* In this norm,
#eq(567)[#smallfrm[$ J-J_1 tensor J_2 =
 Delta/(1+Delta)^2 (e-mu) tensor (e-mu)+O(calE_a/k^2). $]]
Consequently, up to $O(calE_a/k^2)$, the maximum absolute covariance of any two real functions of the separate labels taking values in $[-1,1]$ is
#eq(568)[$ (4 abs(Delta))/(1+Delta)^2 (1-mu_1)^2. $]
Here $mu_1$ is the probability of the empty list. The bit in (536) attains this value up to the indicated error.

*Proof.* Divide (502) by $SS M^2/X$, which is of order $k^2 Z$, and normalize. The result is
#eq(569)[$ J=(mu tensor mu+Delta e tensor e)/(1+Delta)+O_1(calE_a/k^2). $]
Marginalization contracts the norm. Subtract the product of the two resulting marginals, keeping the same order of error, to obtain (567). For any $abs(f)<=1$ the absolute integral against $e-mu$ is at most $2(1-mu_1)$. Equality is achieved by the empty-list bit. The estimate is uniform over both choices of function, which proves (568). #fin

This is an absolute covariance bound. A variance-normalized correlation, a joint function depending on both lists, or an observation of larger factors is a different statistic. Nor does (568) establish the sign of the covariance. That sign is precisely what (566) leaves dependent on the actual prime pairs.
#pagebreak()
= The absolute cost of stopping the modulus

We finish by checking the precision of the truncation in (507) on actual starts. Take $a>0$ fixed. Use $V_1$ for the untruncated empty-label weight including the prime inputs as on page 163. The absolute sum before combining rows is
#eq(570)[#smallfrm[$ D=sum_(n,n+2 in I) abs(V_1(n) V_1(n+2)-V_1^*(n) V_1^*(n+2)). $]]

*Proposition 33.* For this truncation one has
#eq(571)[$ D=Z exp(-k log log k+k(log a-1)+o(k)). $]
This lower estimate is for the absolute value inside the sum. It does not assert a matching lower bound in (502).

*Proof.* The upper estimate is (507)–(510). For the other direction put $j=floor(k/(log k))$ and choose a product $b$ of $j$ distinct primes with
#eq(572)[$ a(1-1/log k)<lambda log p<=a. $]
Choose two further primes $q,v$ such that
#eq(573)[#smallfrm[$ R/b<q<=R exp(L/l^2)/b, quad X/(b q)<v<=(2X-2)/(b q). $]]
Then $n=b q v$ has marked part $b$. We have $v>R$, $q>z$ and $q<R$ for large $X$. The reciprocal prime mass of (572) is asymptotic to $1/log k$. Deleting repetitions in the ordered expansion costs a negligible relative amount by the size of the smallest allowed prime. Thus Stirling's estimate gives
#eq(574)[$ sum_b 1/b=exp(-k+o(k)). $]
Indeed the logarithm is $-j log j-j log log k+O(j)+o(j)$. Uniformly over these $b$ the reciprocal prime sum for $q$ is comparable to $1/l^2$ by the prime number theorem.
#pagebreak()
The true empty-label weight of $n$ vanishes. Of the omitted moduli in (505), every one containing $v$ has zero coefficient for the empty list since $v>R$ is unmarked. Every proper divisor of $b q$ lies below $R$ since each prime in $b q$ exceeds $exp(L/l^2)$. Thus the only omitted nonzero term is at $b q$, of magnitude
#eq(575)[#smallfrm[$ (1-log q/U)^k >=exp(-k log log k+k log a+o(k)). $]]
This follows from $log b/U=(a+o(1))/log k$ and $L/(l^2 U)=o(1/log k)$.

Require now that $n+2$ be rough through $z_*=exp(3 U log k/k)$. For each fixed $b,q$ in (572)–(573) the number of primes $v$ meeting this condition is
#eq(576)[$ gg X/(b q L^2). $]
Indeed put $N=X/(b q)$. At each odd sieving prime not dividing $b q$ there is one forbidden reduced class of $v$, and at primes dividing $b q$ there is none. The prime two imposes no restriction. Apply the lower linear sieve at level $N^0.4$, with the main count of primes on the interval of (573). The density product is bounded below by a constant times $1/log z_*$ by Mertens' theorem. The sifting ratio tends to infinity. The remainder sum has arbitrary logarithmic saving by maximal Bombieri–Vinogradov at scale $N$, since the reduced class for each modulus may depend on $b q$. This proves (576) uniformly.

Remove the cases with a repeated prime in $n+2$. The total number removed is $O(X/z_*)$. The representations used here are unique since the marked factors are prescribed by $n$, and the remaining primes lie on opposite sides of $R$. Hence this removal is negligible relative to the lower count from (574) and (576).
#pagebreak()
Every survivor has $j(n+2)<= log(2X)/log z_*<k$ and no marked prime on the second input. The expression $V_1^*(n+2)$ is then exact, as all nonzero coefficients on that input have modulus at most $R$. By (490), or the corresponding simplex bound for a prime input,
#eq(577)[$ V_1(n+2)>=1-k exp(-3 log k)=1-k^(-2). $]
Each such pair contributes at least (575) times (577) to (570). Sum over $v,q,b$ using (574)–(576). The reciprocal loss $1/l^2$ has logarithm $o(k)$, giving (571). #fin

In these examples the sign of the discarded coefficient is the same throughout a fixed degree, coming from $mu(b q)=(-1)^(j+1)$. Other degrees can contribute with the opposite sign. Thus (571) is an obstruction to using absolute values on each row of this expansion. It places no restriction on cancellation before the absolute value.

== What has to be resolved at the true shift

For the least-prime test with threshold $a_k$, the inequality
#eq(578)[$ k G_X(a_k)/Z_0 >=-0.3866 $]
on arbitrarily large scales suffices, by (539)–(540). With the selected threshold $a_X((X/L) exp(-k))$ it is enough that the weighted equal-bit total be at least the unequal-bit total at arbitrarily large scales. The two comparisons ask for different precisions.

The rowwise obstruction in (571) is smaller than the gain needed in either test. For the second, $exp(-k log log k+O(k))=o(exp(-k))$. The issue is therefore no longer the cost of expanding the marked lists at these thresholds. It is the sign of the difference left after the measured one-position biases in (543) are removed.
#pagebreak()
== Checks of the list expansion and the threshold

For (504)–(507) we used 480 synthetic lists of at most seven increments, taking positive integer increments through nine for marked factors and larger increments for the others, with upper limit 73 in place of $U$. Direct subset enumeration verified 5,302 label values by integer arithmetic. In 97 lists the truncated expansion differed from the full one. All errors satisfied (507).

We checked the first three polynomial coefficients in $1/k$ of each of the six moments in (535) by exact binomial expansion. The interval arithmetic in (555)–(558) used rational endpoints throughout. For 15 rational product measures with a signed adjustment at the empty pair we checked every entry of (567) without its error term, and maximized over sign functions to check (568).

As a separate finite illustration use $X=2^e$, $k=3$, $Y=2$ and $R=X^0.49$. We used the approximations $0.8417477727860252$ and $0.4496793385687768$ in (538). The last two columns are the unnormalized sums of the products of weights.
#align(center)[#table(columns:4,align:right,stroke:none,inset:(x:8pt,y:4pt),
table.hline(stroke:.6pt),[$e$],[Pairs],[$S_X(a_k)$],[$D_X(a_k)$],
table.hline(stroke:.4pt),
[14],[2,737],[729.084],[732.251],
[17],[21,966],[4,619.365],[5,390.165],
[19],[86,206],[16,357.654],[19,504.711],
[21],[334,761],[61,236.970],[66,843.948],
table.hline(stroke:.6pt))]
The exact switching identity preceding (552) was verified numerically to absolute tolerance $10^(-8)$. At $e=19$ no pair changed sign. The unequal total is larger on all four samples. These finite parameters test the computations only. Their degree, roughness and divisor cutoffs do not follow (474) and they give no inference about (541).
#pagebreak()
= An unweighted test at two fixed roots

The least-prime comparison of (541) counts pairs using a weight depending on all prime divisors. We now obtain a criterion in which each pair counts once. It asks whether a second sieve retains at least half the composite pairs that pass a first sieve. The size of the error in the comparison will matter, so we use two different levels for the two integers in a row.

For real $s>2$ let $R_s$ denote the indicator on $I$ of having no prime factor through $X^(1/s)$ and put $C_s=R_s-P$. Allow squares. Define
#eq(579)[$ N_(s,t)=[C_s,C_t], quad N_s=N_(s,s), quad Z=SS X/L^2. $]
In particular $N_14<=N_19$. The notation $T$ still counts primes at distance two with both arguments in $I$.

*Theorem 34.* For all sufficiently large $X$,
#eq(580)[#smallfrm[$ -0.33415 < (2N_14-N_19-T)/Z < -0.33374. $]]
Consequently, on any such dyad,
#eq(581)[$ 2N_14>=N_19 quad ==> quad T>Z/3. $]
More generally a sufficient estimate on arbitrarily large dyads is
#eq(582)[$ N_14>=0.498196 N_19. $]
If $T=0$ on the dyad, the stronger two-sided restriction
#eq(583)[$ 0.4981931<N_14/N_19<0.4981954 $]
holds. The intervals concern a ratio of counts, not the ordinary frequency among individual composites.

The test differs from the two classes in [1, p. 123]. Here a pair is retained only when *both* entries survive the second cutoff. Pairs in which *both* fail the second cutoff are grouped with the other discarded pairs.

We will also obtain a test using fewer prime factors, with different cutoffs on the two sides of the gap.
#pagebreak()
== Linear sieve notation

For $x>=1$ put $B(x)=x omega_"B"(x)$ and $D(x)=rho(x-1)$, with the Buchstab and Dickman functions respectively. Both are one on $[1,2]$ and for $x>2$ satisfy
#eq(584)[$ B'(x)=B(x-1)/(x-1), quad D'(x)=-D(x-1)/(x-1). $]
We use the classical linear sieve [3] with the normalization of [1, pp. 114–116]. For ratio $v>2$ and the sifting prime bound $X^(1/s)$ write
#eq(585)[$ l_s(v)=s/v (B(v)-D(v)), quad u_s(v)=s/v (B(v)+D(v)). $]
Indeed the usual functions $f(v),F(v)$ are these quantities times $exp(gamma_"E")/s$, as follows by their initial values and delay equations.

At either orientation the prime source therefore gives
#eq(586)[#smallfrm[$ l_s(s/2)-o(1)<= [P,R_s]/Z <=u_s(s/2)+o(1). $]]
Omit two and use the density $1/(p-1)$ at odd primes. Its product is asymptotic to $SS exp(-gamma_"E")s/L$. Bombieri–Vinogradov supplies the remainders through level $X^(1/2-delta)$ for fixed $delta>0$. First let $X$ tend to infinity, then let $delta$ tend to zero. Here and below bounds with $o(1)$ after passing to a limiting level express corresponding limit inferior and limit superior statements.

For the pair of rough arguments we can exploit the length $X$ in the Chinese remainder calculation. A direct use of the linear sieve on a rough composite source gives a wider interval. We next give the replacement, including the sign of the lower weight.
#pagebreak()
== Two complementary levels for the rough pair

Fix $2<a<s/2$ and put $b=s-a$. In (585) use the four values
#eq(587)[#smallfrm[$ l=l_s(a), quad u=u_s(a), quad p=l_s(b), quad q=u_s(b), quad
 e=(u-l)/2, quad f=(q-p)/2. $]]
The letters in this calculation are local. Put $E=e^2+4e f$. Then
#eq(588)[#smallfrm[$ p^2-max((u-p)^2,(l-p)^2)-E-o(1)
 <=[R_s,R_s]/Z<=q^2+E+o(1). $]]

*Proof.* First decrease both level exponents $a/s,b/s$ by a small fixed $delta$ so that their sum is strictly below one. Use the corresponding slightly decreased ratios until passing to the limit. Separate primes through $Y=X^(1/(log log X)^4)$ with the common exact roughness mask $R_0$. Use pointwise lower and upper linear sieve weights $L_i,U_i$ on primes in $(Y,X^(1/s)]$ at the two levels, $i=1,2$, multiplying each by $R_0$. Set
#eq(589)[$ A_i=(U_i+L_i)/2, quad H_i=(U_i-L_i)/2. $]
We have $L_i<=R_s<=U_i$ and $abs(A_i-R_s)<=H_i$. The coefficients in the divisor sums before the mask are bounded by a fixed divisor power. Apply the ordinary linear sieve coefficient bounds with local densities $1/p$ on these primes. The dimension condition holds by Mertens' estimate, uniformly since the lower limit tends to infinity.

For $m(F)=(L/X)sum_I F$, the resulting bounds, written at the limiting ratios, are
#eq(590)[#smallfrm[$ l-o(1)<=m(L_1)<=m(U_1)<=u+o(1), quad
 p-o(1)<=m(L_2)<=m(U_2)<=q+o(1). $]]
Indeed the small mask contributes its Mertens product and the combined density before the sieve functions is asymptotic to $s exp(-gamma_"E")/L$.
#pagebreak()
For any two of the displayed sieve expressions at levels $(1,1)$, $(1,2)$ or $(2,1)$,
#eq(591)[$ [F,G]/Z=m(F)m(G)+o(1). $]
To see this, expand both common masks through $floor((log log X)^2)$ factors. The divisor moment estimate of (30) gives negligible total error. The small products are at most $X^(1/(log log X)^2)$, fitting in the fixed slack in the two level exponents. The sum of rounding errors is $O(X^(1-delta))$ eventually, including fixed logarithmic losses. Restoring the product over the small primes gives (37). Common factors above $Y$ cost negligibly by the estimate of (38) with the divisor power absorbed in the reciprocal sums. Counting a single argument works in the same way. This proves (591).

Write $A=A_1$ and $m=m(A)$. The lower sieve can be negative. We use pointwise
#eq(592)[$ A L_2'-2H_1 H_2' <= A R_s' <= A U_2'+2H_1 H_2', $]
where a prime on a weight indicates the translated position. For $A>=0$ this follows by ordering. Otherwise $-A<=H_1$ since $U_1>=0$, and $U_2'-L_2'=2H_2'$. This proves both bounds. The same inequalities hold with the positions interchanged. By (590)–(591), $m>=0$ eventually, and
#eq(593)[$ m p-2e f-o(1)<= [A,R_s]/Z <= m q+2e f+o(1). $]

Expand the exact identity
#eq(594)[#smallfrm[$ [R_s,R_s]=[A,R_s]+[R_s,A]-[A,A]+[R_s-A,R_s-A]. $]]
The last absolute value is at most $[H_1,H_1]<=(e^2+o(1))Z$. The upper quadratic $2m q-m^2$ is at most $q^2$. The lower quadratic is $p^2-(m-p)^2$ with $m$ in the first interval of (590). Pass to the limiting levels to obtain (588). #fin
#pagebreak()
== Numerical margins

For fixed $s$, expansion of the composite counts gives
#eq(595)[$ N_s-T=[R_s,R_s]-[P,R_s]-[R_s,P]. $]
Use (588) with $(s,a)=(14,5.5)$ and $(19,7.5)$. Subtract twice the appropriate bound from (586). Directed evaluation yields
#eq(596)[$ 46.06543<(N_14-T)/Z<46.06564, $]
#eq(597)[$ 92.465006<(N_19-T)/Z<92.465008. $]
Keeping the unrounded endpoints when taking differences and ratios gives (580) and (583). For example, before the vanishing errors the directed lower and upper endpoints for $(2N_14-N_19-T)/Z$ are between $-0.334147$ and $-0.33374001$. For the ratio of $N_14-T$ to $N_19-T$ they lie between $0.49819311$ and $0.49819532$.

Under (582), write $r=0.498196$. The upper estimate on $N_14-T$ and the lower estimate on $N_19-T$ with their unrounded endpoints give
#eq(598)[$ T/Z>0.00012 $]
for sufficiently large scales. The strict gap in (580) gives (581) immediately. This finishes the deduction subject to the arithmetic verification below.

A consequence without any assumption on $T$ is
#eq(599)[$ N_14/N_19>0.4981931 $]
on every sufficiently large dyad, since adding the same nonnegative count to numerator and denominator moves this ratio toward one. The known lower fraction and the sufficient fraction in (582) differ by $0.0000029$. This distance comes from enclosing the sieve errors. It is not a bound on the difficulty of proving the remaining inequality.
#pagebreak()
== A second test with fewer factors

For fixed $s,t>4$, the identity used for the asymmetric comparison is
#eq(600)[$ N_(s,t)-T=[C_s,R_t]-[R_s,P]. $]
The ordinary mass of $C_s$ is $B(s)-1+o(1)$ by prime integration or the Buchstab recursion [1, pp. 124–126]. This source satisfies (222) by splitting into ordered prime products. There are boundedly many ranks, and a repeated prime costs negligibly even when the progression errors are summed, by counting divisors on the translated integer.

When $s<=t$ the sifting primes for $R_t$ do not divide any source element. The local sieve densities are exactly those of (586). Thus, writing $m_s=B(s)-1$,
#eq(601)[#smallfrm[$ m_s l_t(t/2)-u_s(s/2)-o(1) <= (N_(s,t)-T)/Z
 <=m_s u_t(t/2)-l_s(s/2)+o(1). $]]
For $(s,t)=(7,10)$ and $(11,11)$, the upper and lower endpoints needed give
#eq(602)[$ 2N_(7,10)-N_11 < T-0.1437 Z $]
eventually. This also holds with $N_(10,7)$ in place of $N_(7,10)$. A tie between retained and discarded pairs in either orientation implies $T>0.1437Z$.

The sieve bounds allow square factors. For integer $s$, a rough entry through $X^(1/s)$ can have rank $s$ on $(X,2X]$, but only with all factors in $(X^(1/s),2X^(1/s)]$. The number of such entries is $O_s(X/L^s)$ by the prime upper bound. More than $s$ prime factors counted with multiplicity are impossible eventually. We may therefore count only squarefree entries with ranks below the respective integers in all the strict asymptotic estimates. In (602) the largest rank then needed is ten.
#pagebreak()
== Arithmetic verification of Theorem 34

Use mesh $1/N$ with $N=40000$. Scale the lower and upper endpoints for both functions in (584) by $D_0=10^17$. On $[1,2]$ take both equal to $D_0$. To pass to the next unit interval integrate the preceding interval divided by its argument, using the sign in (584). For an individual input cell $[j/N,(j+1)/N]$ with scaled endpoints $a,b$ the trapezoid in scaled units is
#eq(603)[$ (a(j+1)+b j)/(2 j(j+1)). $]
Use integer floor for the lower data and ceiling for the upper data, subtracting or adding $ceil(D_0/(2 N^3))$ respectively. For a negative update reverse the endpoints before subtraction and clip the lower endpoint at zero.

To justify the integration error, $0<=D(x)<=1$ by the Dickman equation, and $0<=B(x)<=x$ by induction. Their first derivatives are bounded by one on the open unit intervals, and their second derivatives by two by (584). After division by the argument the absolute second derivative is bounded by six on each such interval. The trapezoid error is thus at most $1/(2 N^3)$ per cell. All relevant half-integers are mesh points.

For a check on the resulting arithmetic, the upper endpoints for $D$ at $5.5,7,7.5,8.5$ are respectively below
#eq(604)[#smallfrm[$ 0.001370120, quad 0.000019652, quad
 0.000004253, quad 0.000000175. $]]
For the asymmetric bound in (602) the computed upper endpoint for $(N_(7,10)-T)/Z$ is below $12.8154480$ and the lower endpoint for $(N_11-T)/Z$ exceeds $25.7746003$. The checks in (580), (582), (583) and (598) use rational arithmetic directly on the scaled endpoints of (584)–(588), including the square of the larger distance in the lower estimate.
#pagebreak()
= Transferring the moving threshold to unweighted counts

The fixed choices in Theorem 34 give an implication with a positive fixed margin. For the application to infinitude we can also let the margin decrease. We now choose the two roots so that the unweighted difference has the same leading bias as (539). The maximal number of prime factors needed is then considerably smaller than $k$.

Write $c=exp(-gamma_"E")$, and take $k$ as on page 159. Define, for sufficiently large $k$,
#eq(605)[$ v=(2 log k)/(log log k-2), quad
 u=(1+sqrt(2(c v-1)^2-1+2C/k))/c, $]
where $C$ is the absolute constant in (540). Thus $u>v$ eventually and $u/v$ tends to $sqrt(2)$. Here $N_s$ has the definition in (579) also at nonintegral values.

*Theorem 35.* At these cutoffs
#eq(606)[$ 2N_v-N_u=T-2 C Z/k+o(Z/k)=G_X(a_k)+o(Z/k). $]
Consequently it is enough on arbitrarily large dyads to have
#eq(607)[$ 2N_v>=N_u. $]
We can even allow $2N_v-N_u>=-0.3866 Z/k$. The larger population has at most $(2 sqrt(2)+o(1))log k/(log log k)$ prime factors at each position, including multiplicities. The tests use no divisor weights.

The proof requires a uniform sifting estimate. We give details for slowly increasing ratios to control the coefficient of the secondary logarithm in the exponent. For $t$ tending to infinity with $t<=sqrt(l)$, put $z=X^(1/t)$. We shall prove
#eq(608)[#smallfrm[$ (N_t-T)/Z=(c t-1)^2-1
 +O(exp(-t/2 (log(t/2)+log log(t/2)-1+o(1)))). $]]
For the fixed numerical choices use (588) instead. An asymptotic statement in $t$ by itself cannot certify the constants in (580).
#pagebreak()
== A sifting estimate with growing ratio

There are two applications. On all starts we sieve the product $n(n+2)$ and use $s=t$, $kappa=2$. On a prime source we sieve the opposite integer and use $s=t/2$, $kappa=1$. The local densities at odd primes are $g(p)=2/p$ and $g(p)=1/(p-1)$ respectively. At two take $1/2$ and zero respectively. Let
#eq(609)[$ V(z)=product_(p<=z)(1-g(p)). $]
In each case, for initial mass $M=X$ or $pi_I$, the sifted count is
#eq(610)[#smallfrm[$ M V(z) (1+O(exp(-s(log s+log log s-1-log kappa+o(1))))). $]]
The two endpoints of $I'$ cause negligible errors. We work with squarefree sieve moduli. In evaluating a divisor sum with coefficients bounded by $O(l^2)$, the total remainder is negligible to the stated precision for moduli through
#eq(611)[$ z^(s-2). $]
For all starts this follows from the at most $2^(omega(d))$ roots at modulus $d$, giving rounding cost $O(l^2 L X/z^2)$. For the prime source use Bombieri–Vinogradov, omitting two and allowing either sign. The support is at most $sqrt(X)/z^2$ in this case. The error in (610) before the factor $M V(z)$ is $L^(-o(1))$ since $s<=sqrt(l)$.

We construct an upper bound and a bound for its difference from the indicator of survival, each as divisor sums at (611). Their main coefficients are their expectations under independent hits at primes with probabilities $g(p)$, by multiplicativity of the main density. We write $P$ for the product of hit primes when discussing this finite construction. In the prime application only use the odd sifting primes.
#pagebreak()
== Three ranges of primes

Keep the primes through $Y=X^(1/l^4)$ separate and put $y=z^(1/s^2)$. Then $Y<y<z$ eventually. For $p<=Y$ use inclusion and exclusion to the even degree $2ceil(l^2/2)$ as upper sum. Its excess over the exact indicator is at most the number of subsets of that degree among the hits, by the adjacent odd lower sum. The expected excess divided by the local survival probability is at most
#eq(612)[$ exp(-(1+o(1))l^2 log l), $]
using $sum_(p<=Y)g(p)=O(l)$, the factorial lower bound and the product estimate $V(Y)^(-1) ll L^2$. The support costs $O(t/l^2)$ in exponents to base $z$.

For $Y<p<=y$ take the successive blocks
#eq(613)[$ z^(1/(2^(i+1) s^2))<p<=z^(1/(2^i s^2)), quad i>=0, $]
truncating at $Y$. There are $O(log l)$ blocks. Each has total hit probability bounded by a constant by Mertens' estimate, and its survival probability is bounded below by a positive absolute constant. Use the even degree $h_i=2ceil(2s+i)$ in the preceding upper construction. The sum of the relative expected excesses over these blocks is at most
#eq(614)[$ ll sum_(i>=0) C_0^(h_i)/(h_i!) <=exp(-4s log s+O(s)). $]
In particular the block count causes no loss when $s$ grows very slowly. Their combined support has exponent at most
#eq(615)[$ sum_(i>=0) h_i/(2^i s^2)=O(1/s). $]
For the top interval $(y,z]$ we use a product constraint in place of a degree constraint. This is the step giving the secondary logarithm.
#pagebreak()
Write $P_1$ for the product of hits in this interval, $D=z^(s-3)$ and put
#eq(616)[$ A=sum_(d divides P_1,d<=D) mu(d), quad E=sum_(d divides P_1,D/z<d<=D) 1. $]
Then $abs(A-bold(1)_(P_1=1))<=E$. In the missing subsets of product above $D$, order the primes decreasingly and fix the prefix through the first crossing. Summation over the optional remaining primes gives zero unless there is no remaining prime. In this last case the crossing prime is the smallest hit in $P_1$, and the product obtained by removing it belongs to $(D/z,D]$. It determines the omitted subset. Thus $A+E$ is a nonnegative upper sum with excess at most $2E$.

Put $T_1=log s+log log s-log kappa$. In the independent model the expected value of $E$ is at most
#eq(617)[#smallfrm[$ exp(-(s-4)T_1) product_(y<p<=z)(1+g(p) exp(T_1 log p/log z)). $]]
For the logarithm of the product use the upper bound
#eq(618)[#smallfrm[$ sum_(y<p<=z) g(p) exp(T_1 log p/log z)
 = kappa integral_(1/s^2)^1 exp(T_1 v) (dt v)/v +o(1)=s+o(s). $]]
The first equality follows from partial summation, with error $O(exp(T_1)/log y)$ by Mertens' estimate and the summable local corrections. For $v<=1/2$ the cost is $O(exp(T_1/2) log s)=o(s)$. Above one half the integral is $exp(T_1)/T_1$ times $1+O(1/T_1)$ by integration by parts. The reciprocal of the survival probability in this interval is $O(s^(2 kappa))$. It follows that the relative expected excess has the error size in (610).
#pagebreak()
== Combining the ranges

Let $U_i$ be the three types of upper sums just constructed, $E_i$ their nonnegative bounds on the excess, and $S_i$ the exact survival indicators. The elementary product inequality
#eq(619)[$ 0<=product_i U_i-product_i S_i<=sum_i E_i product_(j!=i) U_j $]
holds by telescoping. In any product each block has a disjoint prime support, and each divisor determines its parts uniquely. Thus the coefficients have size $O(1+log l)$ even after summing the terms on the right. The combined exponent of support to base $z$ is at most
#eq(620)[$ s-3+O(1/s+t/l^2)<=s-2 $]
eventually. In the independent model the relative expected errors add up to at most the error size of (610), by (612), (614) and (617)–(618). Indeed each other upper sum costs its own survival probability times one plus its relative error. Applying (611) to both sides proves (610).

The density products are respectively
#eq(621)[#smallfrm[$ SS (c/log z)^2(1+O(1/log z)), quad
 SS c/(log z)(1+O(1/log z)). $]]
This uses the exact local quotients at primes and Mertens' theorem. Hence by (595) and $L pi_I/X=1+O(1/L)$, the leading expression for $(N_t-T)/Z$ is $c^2 t^2-2c t$. The errors of order a fixed power of $t$ divided by $L$ are negligible. The larger relative sieve error comes from the prime source at $s=t/2$, where $kappa=1$. The polynomial factors in $t$ multiplying this error cost $exp(o(t))$. This proves (608).

The proof uses the full level of the integer progression count before subtracting the two prime-source counts. Applying a separate identical level to each integer throughout would not justify the exponent of the error in (610) for the product.
#pagebreak()
== Choice of the two roots

In (605) let $q=log k$, $r=log q$. At $s=v/2=q/(r-2)$,
#eq(622)[$ log s+log log s-1=r-1+o(1). $]
Consequently the absolute error in (608) for $t=v$ is at most
#eq(623)[$ k^(-1) exp(-(1+o(1)) q/(r-2))=o(1/k). $]
For $t=u$ the estimate is stronger, since $u/v$ tends to $sqrt(2)$. Both parameters are below $sqrt(l)$ eventually. Taking the indicated difference in (608) gives
#eq(624)[#smallfrm[$ (2N_v-N_u-T)/Z=2(c v-1)^2-(c u-1)^2-1+o(1/k)
 =-2 C/k+o(1/k). $]]
Since $Z_0/Z=1+O(1/L)$, equation (539) proves (606). Also $2 C>0.3866$ by (540), proving the two sufficient conditions. A product with all factors greater than $X^(1/u)$ and size at most $2X$ has fewer than $u(1+log(2)/L)$ prime factors with multiplicity. This proves the rank assertion and Theorem 35. #fin

The condition can be described by one observed fraction. Among the starts with both entries composite and all factors above $X^(1/u)$, take the fraction whose two entries have all factors above $X^(1/v)$. The threshold is exactly one half. From (606), if the twins stop, this fraction must be
#eq(625)[$ 1/2-C/(k c^2 u^2)(1+o(1)). $]
This is a prediction under finiteness, not an unconditional lower estimate on the other side of one half. The leading limit of the fraction is one half in either case, by the upper sieve $T ll Z$.
#pagebreak()
= A comparison using both observed margins

The single fraction in (583) can be affected by the rates of survival at the two separate positions. We now compute how much dependence between them would be necessary if twins stopped. Use the same two fixed roots as in Theorem 34. Among the $N_19$ starts, put the first label equal to one if $n$ survives the fourteenth root cutoff, and likewise for $n+2$ at the second position. The four counts are
#eq(626)[#smallfrm[$ A=N_14, quad B=N_(14,19)-A, quad D=N_(19,14)-A, quad
 E=N_19-A-B-D. $]]
Thus $B$ counts the rows surviving only at the first position, and $D$ those surviving only at the second.

*Proposition 36.* For sufficiently large $X$ one has $E>0$ and
#eq(627)[$ abs(1+(A-B D/E)/Z-T/Z)<0.002. $]
In particular
#eq(628)[$ A>=B D/E quad ==> quad T>0.998 Z. $]
A weaker sufficient test on arbitrarily large dyads, using integers alone, is
#eq(629)[$ 12500 A N_19 >= 12477 (A+B)(A+D). $]
It gives $T>0.001 Z$ on all sufficiently large successful dyads. Unconditionally
#eq(630)[$ (A N_19)/((A+B)(A+D))>0.9981496 $]
eventually. The ratio is the observed joint frequency divided by the product of the observed marginal frequencies. None of these statements presumes that the labels are independent.

*Proof.* Put $t=T/Z$ and define $a,d,b_1,b_2$ by
#eq(631)[#smallfrm[$ A/Z=a+t, quad N_19/Z=d+t, quad
 (A+B)/Z=b_1+t, quad (A+D)/Z=b_2+t. $]]
The subtraction of the same $t$ in all four definitions follows the four underlying comparisons with rough counts.
#pagebreak()
By (601) with $(s,t)=(14,19)$ and at the reverse orientation, both $b_i$ are in
#eq(632)[$ (65.3247734,65.3248527) $]
for sufficiently large scales. Use (596)–(597) for $a,d$. The exact cancellation in the determinant is
#eq(633)[#smallfrm[$ E/Z=a+d-b_1-b_2, quad
 (A N_19-(A+B)(A+D))/Z^2=a d-b_1 b_2+t E/Z. $]]
Since the left numerator is also $A E-B D$, it suffices to bound the constant part after dividing by $E/Z$. Keeping the directed endpoints of the preceding calculation gives
#eq(634)[#smallfrm[$ 7.88073<E/Z<7.88110, quad
 -1.00195<(a d-b_1 b_2)/(E/Z)<-0.99819. $]]
This proves (627) and (628).

The quotient in (630), expressed in the parameters above, is
#eq(635)[$ ((t+a)(t+d))/((t+b_1)(t+b_2)). $]
On clearing the positive denominator of its derivative the numerator is
#eq(636)[#smallfrm[$ (b_1+b_2-a-d)t^2+2(b_1 b_2-a d)t
 +(a+d)b_1 b_2-(b_1+b_2)a d. $]]
The quadratic coefficient is *negative*. Thus global monotonicity does not hold. Instead, subtract any level $r<1$ after clearing the denominator in (635). The comparison polynomial is
#eq(637)[#smallfrm[$ (1-r)t^2+(a+d-r(b_1+b_2))t+a d-r b_1 b_2, $]]
which is strictly increasing on $t>=0$ by (633)–(634).
#pagebreak()
For $r=0.9981496$ the constant term of (637) is positive. For $r=12477/12500=0.99816$ the polynomial is negative at $t=0.001$, even taking the upper bounds on $a,d$ and lower bounds on $b_i$. These are strict inequalities at the rational enclosures before passing to the limit. This proves (629)–(630). #fin

== The measured conditional difference

One can write the two conditional survival fractions at the second input as $A/(A+B)$ and $D/(D+E)$. Their difference equals
#eq(638)[$ A/(A+B)-D/(D+E)= E/((A+B)(D+E)) (A-B D/E). $]
All four entries are positive for sufficiently large $X$, by (596), (597) and (632). Thus if $T=0$, survival at the first position must lower survival at the second. This statement is about actual ordered pairs of composites.

For example, under $T=0$, (631)–(634) give
#eq(639)[$ 0.0044<D/(D+E)-A/(A+B)<0.0045 $]
eventually. Reversing the sign of the shift interchanges $B,D$ and gives the same interval for the reverse conditional difference. One cannot infer the desired sign by assuming that the exclusion of common prime factors has negligible effect. The conditional difference in (638) still contains the full twin count even after the two local sieve estimates.

The comparison (629) measures something different from moving the parameter in (605). Moving the parameter changes the sizes of the sets, while (629) uses the same four sets on both sides of the inequality. An estimate for (629) must distinguish their actual intersection from the separate marginals.
#pagebreak()
= How much can the intervening prime factors detect?

Use $v$ as in (605). In this section allow any $u>=v$ with $u/v$ bounded. Put $z=X^(1/v)$ and $w=X^(1/u)$. Denote the product of distinct prime factors of $n$ in $(w,z]$ by $b(n)$ and let $e$ be the point mass at label one. Let $nu$ be the probability on such products obtained by selecting each band prime independently with probability $1/p$. Define
#eq(640)[$ M_r=c u nu_r-e_r, quad t=T/Z. $]
The entries of $M$ are nonnegative eventually. In fact $nu_1=v/u+O(1/log w)$ by the prime number theorem and Mertens' estimate, so $M_1=c v-1+O(u/log w)$.

Let $J_(r,s)$ count the starts in $N_u$ with $b(n)=r$ and $b(n+2)=s$. In this section both labels are retained on the actual starts, with no weighting by divisor sums.

*Theorem 37.* Uniformly over these choices,
#eq(641)[$ sum_(r,s) abs(J_(r,s)/Z-M_r M_s-(t-1)e_r e_s)=o(1/k). $]
Here $k$ is the degree on page 159 and occurs only in the precision and the choice of cutoffs. The error permits arbitrary tests on the two labels chosen after observing the actual pairs.

For the lower cutoff in Theorem 35 this says more than the formula for the empty pair alone. For example, if $T=0$, every pair of labels other than the empty pair has the product reference to the stated total accuracy. The empty pair is one unit below that reference. At these sizes the resulting array is nonnegative, so the elementary requirement of nonnegative cell counts gives no contradiction.

We prove the estimate at its stated precision, since a loss exponential in $v$ at the wrong stage could alter the denominator constant in (605).
#pagebreak()
== Keeping all the exact labels

Use the proof of (610) with the upper limit $z$ and with $s=v$ for integer starts, $s=v/2$ for a prime source. In the first case a hit at an odd prime can occur at either of two residues. Label each hit in $(w,z]$ by the position at which it occurs. For a prime source only the opposite input can be hit. We require no hit through $w$, and keep the exact list of hits, with their positions, beyond $w$ through $z$.

For large $X$, $w>y=z^(1/s^2)$. Thus only the final interval $(y,z]$ in the proof of (610) needs to be changed. Keep $D=z^(s-3)$. On one row let $P_1$ be the product of all hits in this final interval. A proposed list with product $b<=D$ must prescribe only primes above $w$, each with an allowed position. First require the specified hits at $b$, then use
#eq(642)[$ sum_(d divides P_1/b,d<=D/b) mu(d) $]
to exclude all other hits. There is at most one consistent position assignment to a given divisor on each row. Give zero to any proposed list with $b>D$.

By (616) the error for a prescribed list satisfying the first requirement is bounded by the number of $d divides P_1/b$ with $D/z<b d<=D$. The argument also works when $D/b<z$. After summing absolute errors over these lists, each product $q=b d$ costs at most $2^(omega(q))$. An actual list with product exceeding $D$ supplies a prefix just before the first crossing, of size greater than $D/z$ and at most $D$. Thus a bound for the entire absolute error on this row is
#eq(643)[$ E=2 sum_(q divides P_1,D/z<q<=D) 2^(omega(q)). $]
No factor from the number of possible labels is needed outside this sum.
#pagebreak()
Let $F$ be any test of the labels of modulus at most one, and $B$ the exact value, set to zero if there is a hit between $y$ and $w$. Let $B'$ be formed with (642). Write $U_0,S_0$ for the product of the earlier upper sums and the corresponding exact survival indicator. We have
#eq(644)[$ abs(S_0 B-U_0 B')<=U_0-S_0+U_0 E. $]
Both terms can be estimated by the positive bounds from (619) and (643). In particular the error from the earlier intervals is not multiplied by the number of labels.

For the new term the argument of (617) gives the relative error
#eq(645)[$ ll exp(-s(log s+log log s-1-log(2 kappa)+o(1))). $]
Indeed replace $g(p)$ by $2g(p)$ in the Rankin product, take $T_1=log s+log log s-log(2 kappa)$, and divide by the survival product only through $w$. The logarithm of the extra reciprocal factor for $(y,w]$ is $O(log s)$ as before. In the independent calculation different residues at a hit have their actual individual local probabilities.

The new coefficients per modulus and residue are at most a fixed divisor power times $O(1+log l)$. For the integer count the extra residue multiplicity is also a divisor power. Their rounding errors are covered by (611). For the prime source use Cauchy's inequality with the absolute Bombieri–Vinogradov bound and the trivial error bound $O(X L^2/d)$ at modulus $d$. The reciprocal divisor moment loses a fixed power of $L$, covered by starting with a larger saving.

At $s=v/2$ the denominator constant two in (605) leaves the strict margin $2-1-log 2>0$. Hence (645) times any fixed power of $v$ is $o(1/k)$. At $s=v$ the factor of two in the larger level makes the error smaller still. This proves the required precision uniformly over $F$.
#pagebreak()
== Removing the prime inputs

Before prime removal the local law at a band prime $p$ for integer pairs has probabilities $1/p,1/p,1-2/p$ for the two single hits and no hit. Its total absolute difference from two independent selections of probability $1/p$ is $4/p^2$. For the prime source one band hit has probability $1/(p-1)$ with absolute difference from $1/p$ of order $1/p^2$. The product measures therefore differ by $O(1/w)$ in total absolute mass by telescoping over primes. Multiplying even by $O(u^2)$ leaves a negligible error.

Restore the survival densities through $w$ using (621). The full integer pairs in units of $Z$ have measure $c^2 u^2 nu tensor nu$ up to total error $o(1/k)$. The two prime-source measures have leading terms
#eq(646)[$ c u e tensor nu, quad c u nu tensor e $]
respectively. The prime count normalization $L pi_I/X=1+O(1/L)$ is sufficient. Subtract the two prime sources and add back $t e tensor e$. This proves (641). #fin

== The smallest comparison at prescribed roots

Consider a function $F(r,s)$ with $abs(F)<=1$ and $F(1,1)=1$, allowing any dependence on the observed labels. Its sum on $N_u$ is at least $2N_v-N_u$, since every row of $N_v$ has two empty labels. Equality is achieved by assigning minus one to every other row. Thus the joint test of Theorem 35 is pointwise minimal in this class.

For a separate product $F(r,s)=f(r)g(s)$ with $abs(f),abs(g)<=1$ and $f(1)=g(1)=1$, (641) gives the sharper comparison
#eq(647)[#smallfrm[$ 1/Z sum_(r,s) f(r)g(s) J_(r,s)
 =(sum_r f(r)M_r)(sum_s g(s)M_s)+t-1+o(1/k). $]]
Each factor on the right is at least $c(2v-u)-1+o(1/k)$ by (640).
#pagebreak()
Consequently if $u/v$ tends to a constant $beta<2$, the separate product has a strictly positive lower limit after division by $Z v^2$. More precisely,
#eq(648)[$ liminfd_(X->infinity) 1/(Z v^2) sum_(r,s) f(r)g(s) J_(r,s)
 >=c^2(2-beta)^2. $]
The bound is attained by the separate signs taking value $-1$ at every nonempty label. At the choice (605), this leading contribution alone is larger in order than $Z$. Its sign therefore cannot decide (607).

For the joint minimum, (608) gives
#eq(649)[$ (2N_v-N_u)/(Z v^2) -> c^2(2-beta^2). $]
In particular $sqrt(2)$ is the smallest limiting ratio $u/v$ at which a joint test with the stated normalization can have a vanishing leading term. Separate products require at least two. This comparison concerns only these bounded tests with value one at the empty pair. It does not optimize over general sieve weights or all proofs of infinitude.

For (605) the supporting comparison can be stated still more precisely. If a joint test $F$ as above has sum at most $O(Z/k)$, then
#eq(650)[$ sum_((r,s)!=(1,1)) (1+F(r,s)) J_(r,s) ll Z/k. $]
Indeed subtract the pointwise minimum and use (606) and $T>=0$. Hence, at this precision and this rank bound, there is little freedom to modify the test on the discarded pairs. A binary test of this size can reverse the negative label on at most $O(Z/k)$ rows.

This leaves the arithmetic comparison of the two empty-label counts in (607). A proof has to control their deviation at a smaller scale than the ordinary leading density in (649).
#pagebreak()
== Finite checks of the counting conventions

The directed mesh computation on page 186 gives bounds for the two rough-pair counts in (588) before removal of prime positions. In units of $Z$ the limiting enclosures, rounded outwards, are
#eq(651)[#smallfrm[$ (61.7863743,61.7864202), quad
 (113.8004670,113.8004678) $]]
for $s=14$ and $s=19$, respectively. We also checked 1,024 finite cases of the signed bracket comparison and the quadratic remainder, allowing the lower weights to be negative.

For (643) we enumerated all assignments of hits to the two positions or neither position for the six primes from three through seventeen. At eleven product limits and three boundaries between excluded primes and band primes this gave 24,057 cases. The total absolute error of the list expansion was bounded by (643) in every case.

For the fixed-root counts we sieved all inputs through $2^24$ and checked the identity for the number of composite pairs against the subtraction of the two prime margins with the twin count added back. Both positions were required to lie in $(X,2X]$.
#align(center)[#table(columns:4,align:right,stroke:none,inset:(x:10pt,y:5pt),
table.hline(stroke:.6pt),
[$X$],[$N_14$],[$N_19$],[$T$],
table.hline(stroke:.4pt),
[$2^21$],[780,398],[780,398],[12,495],
[$2^23$],[926,001],[3,208,495],[41,608],
table.hline(stroke:.6pt))]
In the first case the two sieves remove just the prime two. In the second, the stricter sieve also removes three. No pair can then have both positions divisible by three, so $E$ in (626) is zero on both samples. In particular the hypothesis of a positive denominator in (627) is essential. These small cases give no evidence for a bound on unbounded scales. The implication in (581) is only for sufficiently large dyads.
#pagebreak()
= The variation in the number of surviving neighbors

The conditional difference (638) groups all entries at a position into two classes. We now use more of the prime factors of the source. For each group we count neighbors that are composite and have no prime factor through $X^(1/19)$. We give a necessary lower bound on the variation of the resulting rates if the twins stop. One term comes from a region of eight prime factors on which the equality case of a quadratic bound would demand a negative number of prime neighbors.

Use $F$ from (134) and set
#eq(652)[$ H=H_(0.50), quad g=max(-1,min(3,H)), quad d=10.66773018-1, $]
where $H_b$ is (385). Thus the source has only even composite ranks, at most $ceil(2l)$, with all prime factors above $exp(sqrt(L))$. The number $d$ uses the center of the linear sieve comparison at the nineteenth root after subtracting one prime unit.

For any source weight $f$ write $m(f)=L sum_I f/X$ as before. Define at either orientation
#eq(653)[$ B(f)=d m(f)-[f,C_19]/Z. $]
For the other orientation use $[C_19,f]$ instead. This definition requires only composite pairs when the source is supported on composites.

*Theorem 38.* At both orientations, for all sufficiently large $X$,
#eq(654)[$ 2B(g)-m(g^2)>1.00025-2T/Z. $]
In particular an upper bound $2B(g)-m(g^2)<=1.00024$ at one orientation on arbitrarily large dyads gives $T>0.000005 Z$ on those dyads.

A related test uses only nonnegative source weights and the squares of the differences between the observed rates and $d$. We state it next.
#pagebreak()
== Grouping the observed rates

Let $N=ceil(L)$ and $z_i=i/N$ for $-N<=i<=3N$. On the support of the squarefree composite restriction used for $H$ put
#eq(655)[$ w_i(n)=(1-N abs(g(n)-z_i))_+ $]
and take zero elsewhere. We restrict this population to even rank throughout. The entries contribute only to the two nearest grid points, with linear interpolation. Put
#eq(656)[$ m_i=m(w_i), quad r_i=[w_i,C_19]/(Z m_i), $]
using only indices with $m_i>0$. Thus $r_i$ is the frequency of a surviving composite neighbor per unit weight, multiplied by $L/SS$. At the opposite orientation reverse the bracket.

*Corollary 39.* The sum of the squared deviations satisfies
#eq(657)[$ sum_i m_i(r_i-d)^2>1.00025-2 T/Z $]
eventually. Hence an upper estimate of $1.00024$ on unbounded dyads in either orientation suffices for infinitude.

Indeed $sum z_i w_i=g$ and the linear interpolation of the square exceeds $g^2$ by at most $1/(4N^2)$ pointwise. Complete the squares using
#eq(658)[#smallfrm[$ sum_i m_i(r_i-d)^2>=2 sum_i z_i m_i(d-r_i)-sum_i z_i^2 m_i
 >=2 B(g)-m(g^2)-L/(4N^2). $]]
The proof of (654) will give a strictly larger limiting constant, so the last error is harmless.

The statistic is centered at a specified sieve reference. It is not a variance centered at the average of the $r_i$. In (658) the choice of each $z_i$ is made from the source integer without its neighbor. The central problem is to bound the actual joint counts in (656).
#pagebreak()
== Two integrals for the midpoint

Use all the even lengths $j>=2$ and the open simplex $t_i>0$, $sum t_i=1$, without imposing order. Give it the measure
#eq(659)[$ dt nu_j=(dt t_1 ... dt t_(j-1))/(j! product_(i=1)^j t_i), quad
 nu=sum_(j " even",j>=2) nu_j. $]
Let $F(t)$ be the midpoint value (188) on the corresponding list, and write $g(t)$ for its truncation to $[-1,3]$. The measure is infinite near small coordinates. We will use the precise second moment and an explicit first absolute bound
#eq(660)[$ integral F^2 dt nu=1, quad integral abs(F) dt nu<45. $]

To prove the first formula set $s=sum y_i$ and $H_j(y)=s F(y/s)$ on the positive orthant. Equations (189)–(190) give
#eq(661)[$ H_j(y)=(-1)^(j/2+1)/pi integral_0^infinity
 product_(i=1)^j (2 sin(v y_i)) (dt v)/v^2. $]
The squared integral on the simplex equals the integral of $H_j^2 exp(-s) product_i (dt y_i/y_i)$ divided by $j!$, since the radial factor integrates to $integral_0^infinity s exp(-s) dt s=1$. The kernel from a single coordinate on squaring (661) is
#eq(662)[#smallfrm[$ K(v,w)=integral_0^infinity 4 sin(v y)sin(w y) exp(-y) (dt y)/y
 =log((1+(v+w)^2)/(1+(v-w)^2)). $]]
For the last equality take the cosine difference and integrate, or differentiate in $v$ and use the value at zero. This kernel is nonnegative for $v,w>=0$.
#pagebreak()
Absolute integration at each fixed $j$ follows by Cauchy's inequality within each coordinate. The absolute kernel is at most the geometric mean of $K(v,v)$ and $K(w,w)$, and $(log(1+4v^2))^(j/2)/v^2$ is integrable. We can now sum the nonnegative powers of $K$ to obtain
#eq(663)[$ integral F^2 dt nu=1/pi^2 integral_0^infinity integral_0^infinity
 (cosh(K(v,w))-1)/(v^2 w^2) dt v dt w. $]
By (662) the integrand after the constant is
#eq(664)[$ 8/((1+(v+w)^2)(1+(v-w)^2)). $]
Write $a=v+w$, $b=v-w$. The Jacobian is $1/2$ and the new region is $a>0$, $abs(b)<a$. Symmetry gives a quarter of the full integral of $1/((1+a^2)(1+b^2))$ over the plane. The result is $4/pi^2$ times $pi^2/4$, proving the equality in (660).

== An absolute bound with an explicit constant

For the first absolute moment insert one additional factor $s=sum_i y_i$ in the orthant integral of $abs(H_j)$ so the same radial integral is one. By symmetry we can take the last coordinate $y_j$ for this factor and divide by $(j-1)!$. Use the frequency intervals $[0,1]$ and $[U,2U]$ for $U=1,2,4,...$, and the triangle inequality between intervals. The case $j=2$ will be included separately at its exact value $2 log 2$.

Set $m=j-1$. On a block $I$ take the integral in $y_j$ against $exp(-y_j)dt y_j$ first. Apply Cauchy's inequality there and Plancherel for the sine transform. For a positive auxiliary weight $w$ on the other coordinates, a second Cauchy inequality gives the bound on the next page.
#pagebreak()
With $dt mu(y)=exp(-y) dt y/y$ write
#eq(665)[$ A=integral w dt mu, quad B(v)=integral (4sin^2(v y))/w(y) dt mu(y). $]
The bound for the block and rank is
#eq(666)[$ 1/(sqrt(pi) m!) (A^m integral_I B(v)^m (dt v)/v^4)^(1/2). $]
The sine transform contributes $sqrt(pi/2)$, with $norm(exp(-y_j))_2=1/sqrt(2)$ and $2/pi$ from (661). The product of $w$ over the other coordinates gives $A^m$ in one squared norm and the product of the reciprocal weights gives the integral of $B(v)^m$ in the other.

On $[U,2U]$ take $w(y)=1-exp(-4U y)$. Geometric expansion gives
#eq(667)[#smallfrm[$ A=log(1+4U), quad B(v)=sum_(n>=0) log(1+4v^2/(1+4U n)^2)
 <=2log U+log 17+pi^2/6. $]]
For $n>=1$ use $log(1+1/n^2)<=1/n^2$. By the arithmetic-geometric mean inequality,
#eq(668)[$ sqrt(A B(v))<= (sqrt(2) A+B(v)/sqrt(2))/2
 <=sqrt(2) log U+2.73. $]
Sum (666) over odd $m>=3$ using $sinh(x)<=exp(x)/2$ and sum over the dyadic blocks. Their total is at most
#eq(669)[$ sqrt(7/(24 pi)) exp(2.73)/(2(1-2^(sqrt(2)-3/2)))<41. $]
On $[0,1]$ use $w(y)=1-exp(-y)$, giving $A=log 2$ and $B(v)<=2pi^2 v^2/3$. As $integral_0^1 v^(2m-4) dt v<=1/3$, the low block costs at most $sinh(2.14)/sqrt(3 pi)<1.5$. Adding the rank-two term gives (660). #fin
#pagebreak()
= A strict loss in the equality case

The two integrals in (660) do not by themselves decide how well a nonnegative frequency can approximate $1+F$. We will show
#eq(670)[$ integral (F-g)^2 dt nu>0.00025418. $]
Only one part of the rank-eight simplex is needed. In this section $E$ with a random argument denotes expectation.

Write $t_i=1/8+r theta_i$ for $1<=i<=8$, where $theta$ is uniform on the unit sphere in the seven-dimensional subspace $sum theta_i=0$. Put
#eq(671)[$ A(theta)=sum_(abs(S)=4) abs(sum_(i in S) theta_i), quad R=16sqrt(2)/175. $]
For $r<=R$ all coordinates are strictly positive since $R sqrt(7/8)<1/8$. All pair sums are below one half since $R sqrt(3/2)<1/4$. These bounds follow by projecting the coordinate or pair indicator onto the subspace.

At the center the midpoint value is $-5$. Away from the center, the singleton and pair sums of linear terms are unchanged in aggregate. Group each triple with its complementary five-element set, and pair the four-element sets with their complements. This gives
#eq(672)[#smallfrm[$ F(t)=-5+r A(theta)-2 sum_(abs(S)=3) (2 t_S-1)_+, quad
 t_S=sum_(i in S)t_i. $]]
In particular $(-1-F(t))_+ >= (4-r A(theta))_+$.

The average absolute first coordinate on the unit sphere in dimension seven is $5/16$ by integrating the density proportional to $(1-x^2)^2$. A four-element indicator projects to length $sqrt(2)$ in our subspace. Hence
#eq(673)[$ EE A(theta)=70 dot 5/16 sqrt(2)=4/R. $]
The sign of the last term in (672) is useful here. Discarding it gives a lower bound on the negative excess, even when some triples cross the midpoint.
#pagebreak()
== Angular averaging of the denominator

Put $P=8^8 product_i t_i$. Then $0<P<=1$ by the arithmetic-geometric mean inequality. By Cauchy's inequality and (673),
#eq(674)[$ EE ((-1-F(t))_+^2/P)>=16(1-r/R)^2/(EE P). $]
For distinct indices, the even joint moments of the coordinates of $theta$ are
#eq(675)[$ EE product_(i=1)^(2j) theta_i =
 ((2j-1)!! (-1/8)^j)/(7 dot 9 dots (7+2j-2)). $]
Here the double factorial is the product of the positive odd integers through $2j-1$. To see (675), project a standard Gaussian onto the subspace. Its off-diagonal covariances are $-1/8$. The Gaussian pairing identity gives the numerator. The radial moment of order $2j$ is the denominator by integration of the chi-square density with seven degrees of freedom. The direction is uniform and independent of the radius. Odd moments vanish by symmetry.

For $x=r/R$ we therefore have
#eq(676)[#smallfrm[$ P_0(x)=EE P=1+sum_(j=1)^4 binom(8,2j)
 ((2j-1)!! (-8 R^2)^j)/(7 dot 9 dots (7+2j-2)) x^(2j). $]]
The $j=1$ coefficient is $-32 R^2$. The simplex coordinate measure in (659) is Euclidean volume in the subspace divided by $sqrt(8)$ before including the factorial and reciprocal coordinates. Indeed the Gram matrix of the seven tangent vectors $e_i-e_8$ has determinant eight. The unit sphere has area $16 pi^3/15$. Thus (674) gives
#eq(677)[#smallfrm[$ integral (F-g)^2 dt nu>=
 (8^8 R^7)/(8! sqrt(8)) dot (16 pi^3)/15 dot 16 integral_0^1
 (x^6 (1-x)^2)/P_0(x) dt x. $]]
The estimate remains valid if $g$ is replaced by any function bounded below by $-1$.
#pagebreak()
To check the number in (670), use $0<P_0<=1$ and
#eq(678)[$ 1/P_0>=sum_(j=0)^10 (1-P_0)^j. $]
In the polynomial on the right replace $x^(2j)$ by
#eq(679)[$ 504/((2j+7)(2j+8)(2j+9)). $]
This integrates against the probability density $252 x^6(1-x)^2$. Use $R^2=512/30625$ and $R^7/sqrt(8)=4(16/175)^7$. In (677), using only the initial term in (678) gives a lower bound greater than $0.00018665$. With all eleven terms and $pi>3.14159265$ the rational lower bound is greater than $0.00025418067$. This proves (670). #fin

== Connection with the actual midpoint

We return to $H,g$ of (652), extended by zero off the prescribed population. For each continuous function $f$ with $abs(f(x))<=C abs(x)$, we use
#eq(680)[$ m(f(H)) -> integral f(F) dt nu. $]
For a fixed number of prime factors all above $X^eta$ with $eta>0$ fixed, use prime integration on the simplex as on page 69. The function of the relative logarithms is continuous on this compact region. Odd composite ranks give zero by (138). To pass to the full range, the one-position estimate on page 93 bounds the absolute mass on ranks above $K$ by $O(1.05^(-K))$ and that on least factors through $X^eta$ by $O(eta^0.08)$, separately as on page 101. The limiting integral has convergent absolute tails by (660). Let $K$ tend to infinity and $eta$ decrease to zero to obtain (680).

We need (680) for the clipped square and for the absolute deviations at the two clipping levels. We do not infer convergence of second moments from convergence of first moments. The full squared integral was evaluated separately on page 205.
#pagebreak()
== Proof of Theorem 38

Use $t=T/Z$ and the linear functional
#eq(681)[$ D(f)=[f,P]/Z-m(f) $]
in one fixed orientation. By (417) with $b=0.50$ and (680) or (401) for the ordinary mass, we have
#eq(682)[$ D(H)=1-t+o(1). $]
If $H$ is large and positive we can use the ordinary upper linear sieve on the translate. More precisely put
#eq(683)[$ H_+=(H-3)_+, quad H_-=(-1-H)_+, quad H=g+H_+-H_-. $]
The estimates we need are
#eq(684)[$ D(H_+)<=3m(H_+)+o(1), quad D(H_-)>=-m(H_-). $]
The second follows from nonnegativity. For the first the source obeys (240) through any fixed level exponent below one half. This follows exactly as on pages 73–74 with rank cap $ceil(2l)$ and lower logarithm $sqrt(L)$. The positive-part operation preserves the Lipschitz bound, and $2^ceil(2l)$ is bounded by a fixed logarithmic power. Sieve the opposite input through $X^(1/5)$ at level $X^(1/2-delta)$, $0<delta<0.05$. The ratio is between two and three, so the upper coefficient is $2/(1/2-delta)$ in units of $m(H_+)Z$. Let $delta$ decrease to zero and use boundedness of $m(H_+)$ from (680). This proves (684).

Combining (682)–(684) gives
#eq(685)[#smallfrm[$ 2D(g)-m(g^2)>=
 2-2t-m(g^2+6H_++2H_-)+o(1). $]]
The function inside the mean grows at most linearly. Pointwise its limiting version equals
#eq(686)[$ g^2+2g(F-g)=F^2-(F-g)^2. $]
The two signs in (683) require different coefficients in this identity.
#pagebreak()
By (660), (670) and (680) we have proved
#eq(687)[$ 2D(g)-m(g^2)>=1.00025418-2t+o(1). $]
The gain comes from the incompatibility of the lower bound on a frequency with the negative values in (672). The second moment alone would give the constant one.

Finally remove the prime indicator at the opposite position. Apply (586) in its version for a rough composite source, as in (601), to the positive and negative parts of $g$ separately. The progression proof for (684) applies to each part. The individual source factors may be below $X^(1/19)$, but each exceeds $exp(sqrt(L))$. Consequently the sum of errors in removing the coprimality of the source in the reference is negligible by (29). In particular there is no need to remove a fixed interval of source factors from the sifting range.

At the nineteenth root the two linear sieve coefficients are $2(B(9.5) plus.minus D(9.5))$ in the notation of (584), with $B,D$ there denoting the delay functions only. The directed enclosures of page 186 give
#eq(688)[#smallfrm[$ 5.333865090<B(9.5)<5.333865098, quad D(9.5)<0.000000010. $]]
Therefore, in the notation of (653) and (681),
#eq(689)[$ abs(B(g)-D(g))<=4 dot 10^(-8) m(abs(g))+o(1). $]
Indeed their difference is $(d+1)m(g)-[g,R_19]/Z$. Use (680) and $integral abs(g) dt nu<45$ from (660). Subtracting twice the bound in (689) from (687) gives a limiting lower constant at least
#eq(690)[$ 1.00025418-2 dot 45 dot 4 dot 10^(-8)=1.00025058. $]
This proves (654) and gives the strict slack needed in (657). All estimates hold also at the reverse shift. #fin
#pagebreak()
== Checks and scope of the energy test

The strict margin in (690) comes instead from the combination of the eight-factor integral and the explicit first absolute moment. The latter can be checked using the following bounds.
#eq(691)[#smallfrm[$ sqrt(2)<1.414214, quad pi>3.14159265, quad
 (sqrt(2) log 5+(log 17+pi^2/6)/sqrt(2))/2 < 2.73. $]]
In the last comparison use $1/sqrt(2)=sqrt(2)/2$ and $pi<22/7$. To enclose the logarithms sum $2 sum_(j>=0) z^(2j+1)/(2j+1)$ for $z=(x-1)/(x+1)$ through $j=79$, bounding the tail by $2 z^161/(161(1-z^2))$. For the denominator in (669) use $1-exp(-w)>=w-w^2/2$ at a lower endpoint for $w=(3/2-sqrt(2))log 2$. The checks use the exponential series through degree thirty and twice the first omitted term as an upper tail bound.

As a finite check of (672), we constructed eight relative entries from integers summing to 1,000. In 1,997 trials within the indicated ball the full alternating sum agreed exactly with the four-element and three-element formula. The check included the correction for triples crossing the midpoint. The polynomial bound in (678) and the monomial integration in (679) used exact rational arithmetic.

Even if the twins stop, the statistic (657) can be larger than the threshold. This gives a necessary fluctuation in the number of composite neighbors. It does not bound the fluctuation from above. The two sufficient tests are therefore distinct. One can seek an upper bound on the single signed expression (654), or control the full sum of squared differences in (657). Neither requires identifying a prime neighbor of any given source in the final measurement.
#pagebreak()
#heading(level:1,numbering:none)[References]

\[1\] Twin Prime Project. _Rearranging prime indicators at distance two._ Paper 27, especially pp. 41–42, 124–126 and 155–166.

\[2\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53, 2004. Prime number theorem, multiplicative large sieve, Siegel–Walfisz and Bombieri–Vinogradov theorems.

\[3\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57, 2010. Upper and lower sieves.

\[4\] Twin Prime Project. _Fourth moments, divisor sums and prime factors at distance two._ Paper 16, pp. 36–58 and 72–75.

\[5\] Twin Prime Project. _Rough products at distance two from a prime._ Paper 21, pp. 30–32.

\[6\] S. D. Hughes. _Two-point Chowla and multiplicative functions at shifted primes._ #refu("https://arxiv.org/abs/2612.15815v1","arXiv:2612.15815v1"), 2026, §2, Lemma 14 for the finite selection identity. Theorem 19 and Proposition 20 in this draft also assume Theorem 2 and Corollary 10 of this preprint.

#heading(level:1,numbering:none)[Scope of the comparison]

The construction uses finite linear equations on single integers. Its growth estimate uses ordinary upper and lower sieves. The comparison (419) uses the classical inputs to Theorem 8 and does not require the preprint estimates in (388) and (395).

Theorems 34, 35 and 38 use ordinary sieve estimates and Bombieri–Vinogradov. Theorems 30 and 35 have the same leading bias at the chosen thresholds. The eight-factor calculation gives a necessary lower bound on the squared deviations under finiteness. Establishing the opposite inequality for the actual pairs remains a separate problem.