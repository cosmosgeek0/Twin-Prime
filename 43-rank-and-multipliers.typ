#set document(title:"Prime factors and persistent excess at shift two",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:28))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 43 #h(1fr) #counter(page).display()]
])
#set text(font:"Times New Roman",size:12.7pt,lang:"en",fill:rgb("#142231"))
#show math.equation: set text(font:"STIX Two Math",size:12.7pt)
#set par(justify:true,leading:.71em,spacing:.94em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1em,below:.82em,sticky:true)[#text(size:15pt,weight:"bold",fill:rgb("#152c44"))[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.72em,below:.72em)
#let eq(n,body)=block(width:100%,above:.8em,below:.8em,breakable:false)[#grid(columns:(24pt,1fr,24pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10.5pt)[(#n)])]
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
#align(center)[#text(size:19.4pt,weight:"bold")[Prime factors and persistent excess at shift two]
#v(.32em)
#text(size:10.6pt,fill:rgb("#455c6c"))[Twin Prime Project   ·   Research draft   ·   28 December 2026]]
#block(inset:(x:9pt))[#text(size:11pt)[*Abstract.* We study what a last twin pair would force. One consequence is a signed discrepancy in which both integers are composite and at least one has four or more distinct prime factors. Another concerns primes $q$ for which $q y+s$ is prime, with $s=plus.minus 2$. On a set of multipliers of positive reciprocal mass, the same $y$ must exhibit excess on many separated scales of $q$. A four-factor model preserves all prescribed sublists through $11/21$. A comparison with semiprimes excludes this model. Ordered triple comparisons give a further criterion involving only composites and rule out every positive semidefinite correction through length four satisfying the stated observations. Longer lists can evade the argument.]]

= A discrepancy on composite pairs
Put $I=(X,2X]$, $L=log X$, and
#eq(1)[$ Sg=2 product_(p>2)(1-1/(p-1)^2), quad Z=Sg X/L^2, quad m(A)=L/X sum_(n in I) A(n). $]
Here $p$ always denotes a prime. Extend every weight by zero off $I$. We use the symmetric bilinear form
#eq(2)[$ Delta(A,B)=m(A)m(B)-1/(2Z) sum_(n in I) A(n) (B(n+2)+B(n-2)). $]
Let $P$ denote the prime indicator and let $tau$ be the number of twin pairs in $I$ divided by $Z$. Thus $Delta(P,P)=1-tau+o(1)$.

Fix a small $delta>0$. Set $w=X^(delta^2)$ and $D=X^(1/2-delta)$. Call an integer rough if its least prime factor exceeds $w$. Use these two divisor sums on rough integers, setting them to zero otherwise,
#eq(3)[$ F(n)=sum_(d divides n, d<=D) mu(d), quad
U(n)=-sum_(d divides n, d<=D, P^+(d)>X^(1/3)) mu(d). $]
Here $P^+(1)=1$ and $P^+(d)$ is the largest prime factor for $d>1$. Each divisor counted in $U$ has exactly one prime above the cube root.
#pagebreak()
= The two estimates
Use only squarefree rough integers for the following indicators. Let $S$ select products of two primes both above $X^(1/3)$. Let $T_i$ select products of three primes all below $sqrt(X)$, with exactly $i$ above $X^(1/3)$, for $i=1,2$. Write
#eq(4)[$ T=T_1+T_2, quad V=T_1+2T_2. $]
Let $E$ and $G$ be $F$ and $U$ restricted to squarefree integers having at least four prime factors. Define
#eq(5)[$ calH= Delta(E,E)+Delta(G,S-V)-Delta(E,5/2 T_1+4T_2). $]

*Theorem 1.* In Sections 1–5 the notation $R=o_*(1)$ means $lim_(delta arrow.r 0) limsup_(X arrow.r infinity) abs(R)=0$. Then
#eq(6)[$ 1-tau=calH+Delta(S,S)+3/2 Delta(P,T_1)+Delta(T_1,T_2)+o_*(1). $]
In particular $tau+calH>=0.05+o_*(1)$. To prove infinitude it would suffice to show $calH<=0.05-c$ for a fixed $c>0$ on unbounded scales at arbitrarily small fixed $delta$. For each such $delta$ the number of prime factors is bounded independently of $X$.

There is also a linear version. In (6) one may replace $calH$ by
#eq(7)[$ Delta(G,S-V)-Delta(E,P+1/2 T_1+2T_2). $]
This version is linear in the higher-rank weights at the cost of testing one endpoint for primality. Both versions keep the exact shift.

*Theorem 2.* Fix $s in {2,-2}$ and $1<theta<7/5$. If there is a last twin pair, there exist $c,eta>0$ such that for every sufficiently large $X$ a set of integers $y>1$ of reciprocal mass at least $c$ has the following property. For each such $y$, at least $c log X$ distinct powers of two $Q$ satisfy
#eq(8)[$ Q>=X^eta, quad P^-(y)>2 Q, quad X<=Q y, quad 2 Q y<= X^2, $]
#eq(9)[$ sum_(Q<q<=2 Q, q in PP) (log(q y+s))/q ind_(PP)(q y+s)
 > theta Sg sum_(Q<q<=2Q, q in PP) 1/q . $]
The prime factors of $y$ are all larger than every multiplier prime used for that $y$. Section 8 separates these scales. Section 9 gives a consequence involving just two fixed intervals of exponents.
#pagebreak()
= The distribution calculation
We first establish the orthogonality used in (6). Neither this part nor the proof of Theorem 2 requires uniformity of the determinant rows.

Let $B$ be $P,S,T_1$ or $T_2$. We also allow the specific weights $R,R'$ in Section 4 on the squarefree two- and three-factor exceptions, and their positive and negative parts. For these weights,
#eq(10)[$ Delta(F,B)=Delta(U,B)=o_*(1), quad Delta(F,F)=o_*(1). $]
We give details because restricting the divisors to the rough population changes the local factors.

For $A=F$ or $U$ write $a_d$ for its coefficient on rough $d<=D$. The fundamental lemma [2, Theorem 3.6] gives upper and lower weights on squarefree products $e<=B_0=X^(delta/2)$ of primes through $w$. Their absolute values are at most one. At the local densities used below the relative error is $O(exp(-c/delta))$ for some absolute $c>0$, since $log B_0/log w=1/(2delta)$. We have
#eq(11)[$ d e<=H=X^(1/2-delta/2), quad sum_(d<=D,P^-(d)>w) 1/d ll delta^(-2). $]
The second assertion follows by the Euler product and Mertens' theorem. Set $P^-(1)=infinity$. Each modulus $d e$ determines both parts uniquely.

Put $V_w=product_(p<=w)(1-1/p)$ and $V'_w=product_(2<p<=w)(1-1/(p-1))$. Ordinary counting on multiples of each $d$ gives
#eq(12)[$ m(A)=L V_w sum_d a_d/d + O(delta^(-4) exp(-c/delta))+o_delta(1), $]
where $o_delta(1)$ tends to zero for fixed $delta$. The rounding cost before normalization is $O(H)$. Apply the sieve bounds according to the sign of each coefficient.

At displacement $s=plus.minus 2$ the prime two needs no exclusion since $B$ has odd support. Use the progression estimate
#eq(13)[$ sum_(h<=H, h " odd") abs(sum_(v in I, v equiv s "mod" h) B(v)
 - (sum_(v in I)B(v))/ph(h)) ll_delta X L^(-8). $]
Apply it separately to the positive and negative parts in the case of signed weights. For each rough $d$, the local density at odd $p<=w$ is $1/(p-1)$. The shifted count divided by $Z$ therefore equals
$ m(B) L V'_w /Sg sum_d a_d/ph(d) + o_*(1). $
Indeed $m(abs(B))=O(1)$ by Section 4, and (11) absorbs the sum of the fundamental lemma errors. Boundary changes at two integers are harmless. As $d/ph(d)=1+O_delta(1/w)$ and $V'_w/V_w=Sg+O(1/w)$, this proves the first two comparisons.
#pagebreak()
== The progression estimate
For $P$, (13) follows from Bombieri–Vinogradov [1]. For the products, write $v=p b$ with $p$ its largest prime, breaking the ranges into dyads $p asymp M$, $b asymp N$. Both lengths exceed $X^(1/4)$ for large $X$ and $M N asymp X$. Each $b$ is prime or a product of two distinct primes. Given $b$, the allowed $p$ lie in a bounded number of intervals depending on $b$. The ordering, the product window and the subset product comparisons in Section 4 all have this form.

The error of replacing the principal count by the full count is bounded by
$sum_v abs(B(v)) sum_(h<=H,(v,h)>1)1/ph(h) ll X L^2/w$,
by roughness and the bounded number of factors. Expand the rest in Dirichlet characters of conductor $r>1$ and write $h=r t$. For $r<=L^40$, Siegel–Walfisz on $p$ for each $b$ saves arbitrary logarithms. Omitting primes dividing $t$ costs $O(1)$ per inner sum. The total coefficient cost here is polynomial in $L$ since $sum_(h<=H)1/ph(h) ll L$.

For the remaining conductors $r asymp R>L^40/2$, separate interval endpoints by truncated Perron inversion at half integers, height $X^5$ and real part $1/L$. The integral costs $O(L)$ in absolute coefficient mass. The pointwise error $O(X^(-4))$ is harmless even summed over all characters. For each $t$ absorb coprimality to $t$ into each sequence. Cauchy and the multiplicative large sieve [1] give, on the conductor dyad, the bound
#eq(14)[$ ll L^2/R sqrt((M+R^2)(N+R^2) M N). $]
Indeed $1/ph(r t)<=1/(ph(r)ph(t))$ and the primitive large sieve carries weight $r/ph(r)$. Summation over $t$ costs the second logarithm. After division by $X$ the bound is
$O(L^2(1/R+1/sqrt(M)+1/sqrt(N)+R/sqrt(X)))$.
Even after all dyadic sums this proves (13).

== The two divisor sums
For $F$ against itself, count $d divides n$, $d' divides n+2$ for rough $d,d'$. They must be coprime. At each small odd prime exclude two classes and at two exclude one. Sieve these classes at level $B_0$. The total rounding error is $O(D^2 B_0 L)$, by summing $2^omega(e)$ over $e<=B_0$. The small-prime product is $V_w V'_w$.
#pagebreak()
The shared-factor exclusion costs $O(delta^(-4)/w)$ in the double reciprocal sum, by summing $1/p^2$ above $w$ and using (11). The two reciprocal sums and normalization cost only powers of $1/delta$, so the fundamental lemma error is $o_*(1)$. Comparison with (12) proves $Delta(F,F)=o_*(1)$. #endproof

= Which products survive
Let $R=F-P+2T-E$ and $R'=U-S-V-G$. Repeated factors contribute negligibly to any of the bilinear expressions. Indeed $O(X/w)$ inputs have such a factor and, at fixed $delta$, all weights are bounded in terms of $delta$ alone. We can henceforth omit them.

On prime inputs, $F=1$ and $U=0$. On two or three factors, first exclude a prime in $[D,2X/D]$. If a factor is above this strip the complementary product is at most $D$. Its complete divisor sum vanishes. The marked sum vanishes too, unless the complement is just a prime above $X^(1/3)$, when it is one. This uses the fact that two primes above $X^(1/3)$ cannot divide a number at most $D$.

Otherwise all factors are below $D$. There must be three, every pair exceeds $D$, and the weights are $-2$ and the number of primes above $X^(1/3)$. Three such primes must all be at most $2X^(1/3)$. Thus the only exceptions are this last narrow range and the stated strip.

For either exception write $n=a r$ with $r$ a prime in the strip or in the last narrow range. In the strip, $a$ lies in $[D/2,2X/D]$, with at most two prime factors above $w$ and none smaller. Consequently
#eq(15)[$ sum_a 1/a ll delta (1+log(1/delta))+o_delta(1). $]
Indeed the largest prime of $a$ has exponent at least $1/5$. Once the other prime, if present, is fixed, the reciprocal sum over the largest prime is $O(delta)+o_delta(1)$ by Mertens' theorem. The other reciprocal sum is $O(1+log(1/delta))$. In the three-large-prime exception the two factors of $a$ lie in $[X^(1/3),2X^(1/3)]$, costing $O(1/L^2)$. Counting $r$ now gives $m(abs(R))+m(abs(R'))=o_*(1)$ on these bounded-rank sets.
#pagebreak()
== Opposite the exceptional sets
Suppose $a r+s$ is rough with at most three prime factors, as in the low-rank tests or another exception. Expose its factors through $X^(1/20)$, of product $j$. There are at most two. Since $a,j$ are odd and coprime, $j divides a r+s$ fixes a reduced class for $r$ modulo $j$. In this progression sieve $r$ and $(a r+s)/j$ through $X^(1/20)$.

The interval in the progression parameter has length comparable to $X/(a j)$ when enlarged to the full range $X<a r<=2X$. This is at least $X^(1/5)$ for large $X$. The two roots are distinct at every odd prime not dividing $a j$, since the determinant is $s$. At odd primes dividing $a j$ one root is lost. The product of corrections is bounded by an absolute constant for large $X$ at fixed $delta$, since the factors exceed $w$. The upper sieve [2, Section 3] therefore costs
#eq(16)[$ ll X/(a j L^2), quad sum_j 1/j ll (1+log(1/delta))^2 . $]
Here $j=1$ is allowed. Equations (15)–(16) give $o_*(1)$ for all normalized pairings of an exception with a low-rank test or another exception. Against $F$ or $U$ use (10) instead. The exceptional coefficients use only a bounded number of interval tests on the largest prime and this prime is of polynomial size, with complementary product also of polynomial size, as required in Section 3.

== The masses of the low ranks
Prime summation gives $m(S)=log 2+o_*(1)$. Indeed the smaller prime contributes the integral of $1/(t(1-t))$ from $1/3$ to $1/2$. The case of two factors above $sqrt X$ costs $O(1/L)$ after normalization.

On triples with exponents $t,u,v>0$, $t+u+v=1$ and $max(t,u,v)<1/2$, the limiting unordered density is $(dif t dif u)/(6 t u v)$. For each fixed $delta$ this follows by summing the last prime by the prime number theorem and the others with reciprocal weights on exponents above $delta^2$. The boundaries have measure zero. The integral below is finite, so the restriction can then be removed.
#pagebreak()
= The deficit identity
Let $a_i$ denote the limiting masses of $T_i$ in this order of limits. Counting each coordinate of a triple once gives the marginal
#eq(17)[$ (dif t)/(2t) integral_(1/2-t)^(1/2) (dif u)/(u(1-t-u))
 = (-log(1-2t))/(t(1-t)) dif t. $]
Weighting by $t$ and summing over coordinates counts each triple with total weight one. Counting coordinates above $1/3$ instead gives the second evaluation
#eq(18)[$ a_1+a_2=integral_0^1 (-log v)/(1+v) dif v=pi^2/12, quad
a_1+2a_2=integral_(log 3)^infinity v/(sinh v) dif v. $]
The first integral follows by expanding the denominator. For the second use $1-2t=exp(-v)$. Since $1/sinh v>2(exp(-v)+exp(-3v))$, we get $a_1<11/50$ by integrating these two terms.

Write $[A,B]=Delta(A,B)$ on this page. All equalities below are up to $o_*(1)$. As $P=F+2T-E-R$, (10) and the treatment of $R$ give
#eq(19)[$ [P,P]=4[T,T]-4[E,T]+[E,E]. $]
In fact $[F,E]=[F,F-P+2T-R]=o_*(1)$, and the same substitution gives $[R,E]=o_*(1)$. The marked identity tested against $S$ and $V$ gives
#eq(20)[$ [V,V]=[S,S]+[G,S-V]. $]
Finally $V=2T-T_1$ and $2[T,T_1]=[P,T_1]+[E,T_1]$. Hence
#eq(21)[$ 4[T,T]=[V,V]+3[T,T_1]+[T_1,T_2]. $]
Substituting (20)–(21) into (19) proves (6). To obtain (7) use $[E,E]=-[E,P]+2[E,T]$. For nonnegative arguments $[A,B]<=m(A)m(B)$. The three low-rank terms of (6) are therefore at most
#eq(22)[$ (log 2)^2+(3/2+pi^2/12-a_1)a_1 + o_*(1)<0.95+o_*(1), $]
using $log 2<0.694$ and $pi<22/7$. This proves Theorem 1. #endproof

#pagebreak()
= A positive weight on a logarithmic interval
We turn to Theorem 2. The reason for using a single weight on a logarithmic interval is to keep the cofactor fixed while the least prime changes scale. For a fixed choice of $s$ and $theta$ choose $rho$ and then $b$ so that
#eq(23)[$ 1/2<rho<4/7, quad theta<2/(2-rho), quad rho+2b<4/7, quad b>0. $]
Choose $0<eps<1$ sufficiently small that
#eq(24)[$ g=theta log(1+eps)-(theta-1) 2 eps/rho >0 . $]
This is possible by the strict inequality in (23). Set $calI=(X,X^(1+eps)]$ and $D_0=X^rho$. Use the upper linear sieve from [3, (3.1)], with $z=X^(1/4)$. Precisely, let $lambda(1)=1$ and $lambda(d)=mu(d)$ for squarefree $d=p_1 dots p_r$ with $z>p_1>dots>p_r$ and
#eq(25)[$ p_1 dots p_(j-1) p_j^3 <= D_0 quad "for every odd" j<=r . $]
Elsewhere $lambda=0$. This is the ordinary upper weight. In particular $sum_(d divides n) lambda(d)>=0$. To see this, expand inclusion and exclusion in decreasing prime order. Every branch first stopped by (25) begins at an odd depth, so its omitted signed sum is nonpositive.

With $0<alpha<b/4$ fixed sufficiently small and $v=X^alpha$, put
#eq(26)[$ W(n)=ind_(P^-(n)>v) sum_(d divides n)lambda(d), quad
 B=sum_(n in calI) W(n)/n. $]
The weight equals one on primes in $calI$ and $0<=W ll_alpha 1$. Removing the roughness condition for an upper bound and counting multiples gives
#eq(27)[$ B<=eps L sum_d lambda(d)/d + o(1)<=2 eps/rho+o(1). $]
Indeed rounding costs $O(D_0/X)$. The ordinary main term [3, (4.9)] is $product_(p<z)(1-1/p)(F_"lin"(4rho)+o(1))$ with $F_"lin"(t)=2 exp(gamma)/t$ for $1<=t<=3$. Mertens' theorem gives the displayed constant.
#pagebreak()
== A comparison at one fixed shift
Write $Lambda'(n)=ind_(PP)(n) log n$ for $n>1$. We claim that for sufficiently small fixed $alpha$ and then all sufficiently large $X$,
#eq(28)[$ abs(1/Sg sum_(n in calI) W(n) Lambda'(n+s)/n - B)<g/4 . $]
We will need a lower bound on the shifted sum. We give the factorization details for a two-sided comparison.

The roughness condition permits us to use only $d$ with all prime factors above $v$. The number of its prime factors is at most $rho/alpha$. Subdivide their logarithms divided by $L$ at a sufficiently fine fixed mesh. Keep boxes with disjoint coordinate intervals wholly inside the inequalities in (25) and the range of the factors. The cost of the omitted strips in $sum 1/d$ tends to zero with the mesh, at fixed $alpha$, by reciprocal prime summation. For every omitted $d$ in a strip, the contribution in absolute value to either sum in (28) is $O_alpha(1/d)$. Indeed on $n=d k$ in a dyadic block of size $T>=X$ one can upper-sieve $k$ through $v$ and $d k+s$ through $X^(1/20)$. The length $T/d$ exceeds $X^(3/7)$, the local roots are distinct at odd primes away from $d$, and the primes dividing $d$ have bounded total correction. The counts for the unshifted rough condition and for both conditions are respectively
#eq(29)[$ ll_alpha T/(d L), quad ll_alpha T/(d L^2). $]
Multiplication by $1/T$ or $O(L/T)$ and summation over $O(L)$ blocks prove the assertion.

In each kept box sandwich the roughness condition by the fundamental lemma with weights $xi_e^+ , xi_e^-$ supported on small-prime products $e<=X^b$ [2, Theorem 3.6]. Apply the inequalities according to the sign $(-1)^r$. For the shifted sum one omits the factor two from this sieve, since $n+s$ prime already forces $n$ odd. All resulting moduli are coprime to $s$ in that sum.
#pagebreak()
== Why the combined moduli are admissible
The coefficient sequence on $d e$ from one box and one of these sieves is well-factorable of level $X^(rho+2b)$. Thus for any two capacities $C_1,C_2>=1$ with that product it is the multiplicative convolution of two sequences bounded by one and supported within the respective capacities. To prove this, put the $e$ variable into the larger capacity and charge $X^b$ there. Write $P_i$ for the upper endpoints of the prime intervals. We have
#eq(30)[$ P_1 dots P_(j-1) P_j^2 <= D_0 quad (1<=j<=r). $]
For odd $j$ use (25), and for even $j$ use its predecessor and $P_j<=P_(j-1)$. Assign each prime interval in turn to the larger remaining capacity. Before step $j$ the product left is at least $D_0/(P_1 dots P_(j-1))$, which suffices by (30). Disjoint prime supports and unique factorization keep both coefficients bounded by one. The empty box $d=1$ causes no change.

Apply the Bombieri–Friedlander–Iwaniec theorem in the form [3, Theorem 2.2] at residue $s$ to these odd moduli. The level is admissible with fixed slack uniformly at all endpoints between $X+s$ and $X^(1+eps)+s$. Partial summation with $log(n+s)/n$ replaces the shifted prime count by its ordinary integral divided by $ph(d e)$. More explicitly the distribution error is $O_K(T L^(-K))$ at height $T$ for any fixed $K$, hence negligible after integration. The prime number theorem supplies the integral $eps L$, since the weight after translating the prime variable is $1/n$. The ordinary count uses $eps L/(d e)$ directly, with total rounding $O(X^(rho+b-1))$.

The resulting small-prime products are $V'_v$ and $V_v$ of Section 3. Their ratio tends to $Sg$, and $d/ph(d)=1+o_alpha(1)$ uniformly on these boxes. The relative sieve errors are $O(exp(-c b/alpha))$. By $sum_d 1/d ll 1/alpha$ on the rough support, their total cost is $O(alpha^(-2)exp(-c b/alpha))$. Choose $alpha$ first, then the mesh and finally $X$. This proves (28). #endproof
#pagebreak()
= Keeping the same cofactor
Write $B_c$ for the contribution of composites to $B$. Then $B_c=B-log(1+eps)+o(1)$. If there is a last twin pair, the prime inputs give no contribution to the shifted sum in (28). Thus (24), (27) and (28) imply
#eq(31)[$ sum_(n in calI, n " composite") W(n)/n (Lambda'(n+s)/Sg-theta)
>=g/2 . $]
Every composite input of positive weight has the unique representation $n=q y$, where $q$ is its least prime factor. For fixed $y$ split $q$ into intervals $(Q,2Q]$ with $Q$ a power of two. A block is kept when (8) holds with $eta=alpha$, it lies in $calI$ after multiplication by $y$, and $W(q y)$ is constant on its primes.

The terms omitted cost $o(1)$ in total. To see this, first note that
#eq(32)[$ sum_(1<y<=X^(1+eps),P^-(y)>v) 1/y ll_alpha 1 $]
by the Euler product. On any block meeting the support, $Q>v/2$ and $P^-(y)>v$. The upper sieve for $q,q y+s$ bounds their simultaneous prime count by $O_alpha(Q/L^2)$. The local correction at primes dividing $y$ is bounded by roughness. The prime number theorem for $q$ alone then gives an absolute block cost $O_alpha(1/(y L))$, including any clipping.

For each $y$, at most $O_alpha(1)$ blocks need be discarded. The endpoints, $v$ and $P^-(y)$ each affect at most two blocks. On the other blocks $v<q<P^-(y)$. In fact
$ W(q y)=sum_(d divides y, lambda(d)=1) ind_(d q^3>D_0). $
For $q<z$, a negative coefficient cancels with its extension by $q$, since the new index is even. A positive coefficient cancels unless the last odd comparison fails. For $q>=z$ only $d=1$ contributes, and $z^3>D_0$. Thus there are only boundedly many changes, since $y$ has boundedly many divisors at fixed $alpha$. This proves the asserted error by (32).
#pagebreak()
Call a kept block good if (9) holds. On any other kept block the signed contribution in (31) is nonpositive, by constancy and nonnegativity of $W$. Writing $J(y)$ for the number of good blocks, we obtain
#eq(33)[$ sum_(y>1, P^-(y)>v) J(y)/y gg_alpha L. $]
Here $J(y)=0$ outside the range of (32). Since $J(y) ll L$, deleting the $y$ with $J(y)<c L$ for a sufficiently small fixed $c$ leaves a set of reciprocal mass bounded below. This proves Theorem 2. #endproof

= Separated scales and the unresolved estimate
For each fixed positive integer $k$ one can require the same $k$ separated ranges of exponents for a whole set of $y$. More precisely, there is a finite collection of $k$-tuples of intervals in $[eta,2]$ and $c_k>0$, independent of $X$. Within each tuple the gaps between consecutive intervals exceed $c_k$. For every sufficiently large $X$ under the last-pair assumption some tuple has a set of $y$ of reciprocal mass at least $c_k$ such that each interval in the tuple contains at least $c_k L$ values of $log Q/L$ satisfying (8)–(9) for each such $y$.

Indeed partition $[eta,2]$ into $H_0$ equal intervals. Each contains at most $2L/(H_0 log 2)+1$ log-scales. Discard intervals containing fewer than $c L/(2H_0)$ good scales for a given $y$. The remaining intervals carry at least $c L/2$ scales, hence number at least $2k$ for $H_0$ sufficiently large in terms of $c,k$. Take alternating intervals and pigeonhole among the finitely many possible choices, with measure $1/y$.

Consequently, to prove infinitude it would suffice to show for some fixed $s,theta$ as in Theorem 2 and every sufficiently small fixed $eta>0$ that on an unbounded sequence
#eq(34)[$ sum_(y>1) 1/y (J_0(y)/L)^k=o(1), $]
where $J_0$ counts all blocks satisfying (8)–(9), with no reference to $W$. All fixed positive integers $k$ give equivalent criteria by Hölder and the bounds on the mass and on $J_0/L$. An upper sieve gives boundedness here. It does not imply (34).

#pagebreak()
= A comparison on two fixed exponent intervals
The exceptional-set formulation can be replaced by a count with deterministic ranges. For $J=(a,b]$ with $0<a<b$, let
#eq(35)[$ A_J(y)=sum_(X^a<q<=X^b, q in PP) Lambda'(q y+s)/(Sg q), quad
  l_J=log(b/a). $]
Let $calY=calY(u,v_0,lambda)$ consist of $X^u<y<=X^(v_0)$ with $P^-(y)>X^lambda$. Write $dif sigma(y)=1/y$ for reciprocal counting measure.

*Proposition 3.* Under a last-pair assumption there is a finite family of choices $J,J',u,v_0,lambda$, and a constant $c_0>0$, such that for every sufficiently large $X$ one choice satisfies
#eq(36)[$ integral_calY A_J A_(J') dif sigma >= (sigma(calY)+c_0) l_J l_(J'). $]
The intervals $J,J'$ have a positive gap, with $lambda$ below both and $u$ above both. Thus the four prime values $q,r,q y+s,r y+s$ in the expanded sum are distinct. Upper bounds by $(sigma(calY)+o(1))l_J l_(J')$ for every such fixed choice on a common unbounded sequence would contradict (36).

*Proof.* By (31)–(32) and the uniform absolute block bound, on a set of $y$ of reciprocal mass bounded below, the signed contribution inside the outer $1/y$ weight exceeds a fixed positive constant. Remove the exceptional blocks as in Section 7. The remaining blocks form boundedly many runs with constant $W$ for each $y$. At least one run with positive weight therefore has
$ A_I(y)-theta l_I gg 1 $
on its exponent interval $I$, by Mertens' theorem and boundedness of $W$. Trim both ends inward to a sufficiently fine fixed grid, leaving a fixed positive margin at each end. Trimming exponent length $h$ costs $O_alpha(h+1/L)$ by (29) applied to the two linear forms in $q$. Pigeonhole among the finitely many trimmed intervals. We obtain a choice from a finite list of intervals $I=(a,b]$ with $u>b$ such that the indicated $y$ lie in $(X^u,X^2]$ and $A_I(y)-l_I gg 1$ there on a set of reciprocal mass bounded below. With a trim of at least $h$ at the upper end one may take $u=b+h/2$, since every retained block has $2Q<y$.
#pagebreak()
Take $v_0=2$ and fix $0<lambda<alpha$ sufficiently small. These $y$ still lie in $calY$. In particular, for some $c_1>0$ independent of small $lambda$,
#eq(37)[$ integral_calY (A_I-l_I)^2 dif sigma >= c_1 . $]
In contrast, every fixed subinterval $J subset.eq I$ satisfies
#eq(38)[$ abs(integral_calY (A_J-l_J) dif sigma) ll
 l_J lambda^(-1) exp(-c_2/lambda)+o_lambda(1) . $]
Here $c_2>0$ depends on the fixed gaps. To see this, sieve $y$ through $X^lambda$ at level $X^xi$, where $0<xi<min(a,(u-b)/2)$. For $d divides y$ in this sieve the prime $q y+s$ lies in class $s$ modulo $q d$ and $q$ is determined by $q d$. On each dyad $q asymp Q$ the moduli are below $sqrt(Q X^u)$ by a power. Bombieri–Vinogradov for the maximal progression errors, followed by partial summation, permits replacing the weighted inner sum of $Lambda'(q y+s)/(q y)$ by
$ (2-u)L/ph(q d) $
for odd $d$, in aggregate. Indeed on $y asymp Y$ the averaged error at height $4Q Y$ is multiplied by $O(1/(Q Y))$, and there are $O(L^2)$ dyad pairs. Even $d$ give zero. The sieve product is $V'_(X^lambda)$ and $sum_q 1/ph(q)=l_J+o(1)$ on the interval. Counting $y$ without the prime condition instead gives $(2-u)L V_(X^lambda)$ with the same relative sieve error $O(exp(-c_2/lambda))$. This proves (38).

Divide $I$ into $H_0$ equal intervals. Each centered sum is $O(1/H_0)$ for sufficiently large $X$, by the two-form upper sieve. Here factors of $y$ smaller than $q$ are allowed, but their local correction is $1+o_lambda(1)$ since $P^-(y)>X^lambda$. Equal and adjacent intervals in (37) cost $O(1/(lambda H_0))$ altogether. Choose $lambda$ small and then $H_0$ large. The remaining ordered pairs contribute at least $c_1/2$. Uncentering with (38) costs $O(l_I^2 lambda^(-1)exp(-c_2/lambda))+o(1)$ in total. Hence one separated pair satisfies (36), since $sum_(J,J') l_J l_(J')=l_I^2$ over all pairs. #endproof
#pagebreak()
= What observations below a fixed level can determine
We give a precise limitation of Theorem 1. It concerns the distribution of the logarithms of prime factors, without requiring the two lists to come from integers at distance two.

For a list $x$ of $j$ positive coordinates summing to one, use the measure
#eq(39)[$ dif nu_j(x)=(dif x_1 dots dif x_(j-1))/(j! x_1 dots x_j), quad nu=sum_(j>=1)nu_j, $]
with a unit atom at $(1)$. Functions of a list are symmetric. A mark of level $h$ sums a bounded symmetric function over all sublists of a prescribed size whose sum is below $h$. Include the empty mark, of value one. For example a two-coordinate mark counts an unordered pair once. We say a symmetric correction $C(x,y)$ preserves the marks if
#eq(40)[$ integral C(x,y) M(x) dif nu(x)=0 quad "for almost every" y $]
for each such mark $M$. Assume the correction is absolutely integrable and supported on lists of bounded length in both arguments. The candidate joint density relative to $nu times nu$ is $1-C$. All cancellation statements use the finite signed correction, since $nu$ itself has infinite mass.

*Theorem 4.* For $h=17/33$ there is a correction with $1-C>=0$, $C((1),(1))=1$, preserving every mark of level $h$, with both list lengths at most four on its support. No such correction supported through length three exists, even at $h=1/2$.

*Necessity.* Use the bilinear form obtained by integrating $A(x)B(y) C(x,y)$ against the product measure. On lists through length three the alternating sublist sum below $1/2$ equals $P-2T$. Its negative restricted to sublists containing a coordinate above $1/3$ equals $S+V$. The letters have the same factor conditions as in Theorem 1, using coordinates in place of exponents. Boundaries are null. Thus (19)–(21) apply with $E=G=0$. The form at $(P,P)$ equals one, but (22) bounds it by less than $0.95$, using $C<=1$. This proves necessity.
#pagebreak()
== A correction on four factors
Set $h=17/33$, $e=h-1/2$, $r=1-h$, $b=5/16$, $K=156$, $B=56$. Write
#eq(41)[$ H=(r-1/4)^2-(b-1/4)^2, quad
 J=K/2 (e H-e^2 (r-b)/2), $]
#eq(42)[$ m_0=1/3+(3r-1)^2/6, quad A=(12 (1/2-J))/(3r-1)^2. $]
We construct $C(x,y)=phi(x)phi(y)$. Put $phi((1))=1$, and write $f_j(x)=phi(x)/(x_1 dots x_j)$ at lengths two through four. The correction vanishes at all larger lengths. Values on null boundaries may be assigned arbitrarily within the unit bound.

*Four coordinates.* Set $f_4=-K$ if the largest coordinate $d$ satisfies $b<d<r$ and all other coordinates exceed $1/2-d$. Set $f_4=0$ elsewhere. No three-coordinate mark of level $h$ occurs on this support.

*Three coordinates.* For $a<=c<=t$ with $a+c+t=1$ and $t<r$ put
#eq(43)[$ f_3=A+B(a^2+c^2+t^2-m_0). $]
For $t>=r$ and $c<r$ put
#eq(44)[$ f_3=cases(K (r-max(b,1/2-a))_+ quad & a+c<1/2,
 K(c-a)/2 quad & a+c>1/2 " and " c>b,
 0 quad & "otherwise"). $]
Set $f_3=0$ for $c>=r$. Here $z_+=max(z,0)$.

*Two coordinates.* For $0<t<=1/2$, set $f_2(t,1-t)=-D(t)$ with the following prescription. For $t<r$ put $j_t=max(t,1/2-t,b)$ and $H_t(z)=((z-t)_+^2-(j_t-t)^2)_+$. Then
#eq(45)[$ D(t)=(t-2e)_+/2 (A+B(t^2+(1-t)^2/2+(t-2e)_+^2/6-m_0)) $]
$ +K/4 (H_t(r)+H_t(min(r,h-t)))-K/3 ind_(t>b)((t-1/4)^2-3e(t-1/4)+3e^2/4). $
For $r<=t<=1/2$ put $D(t)=K/2 (H-(1/2-t)(r-b))$.
#pagebreak()
== Cancellation of every marked marginal
For $i$ fixed marked coordinates on a list of length $j$, the density after removing the factors $x_1 dots x_j$ uses the complementary factorial $1/(j-i)!$, apart from the common factor $1/i!$ on the ordered marks.

Fix a pair $a<=c$ of total below $h$. Its triple completion must use $t=1-a-c>r$. If $c>=r$, neither the triple nor the quadruple contributes. If $a+c<1/2$, the largest quadruple coordinate must be one of the two remaining ones, and ranges from $max(b,1/2-a)$ to $r$ when this interval is nonempty. The two choices remove the complementary factorial. If $a+c>1/2$, the largest must be $c>b$ and the two remaining coordinates both exceed $1/2-c$. Their interval has length $c-a$. These are exactly the two cancellations in (44).

For a singleton $t<r$, triples entirely below $r$ give the first line of (45). Indeed the other coordinate varies about $(1-t)/2$ over length $(t-2e)_+$, with complementary factorial two. For the other triples, integrate the pair cancellation with one mark fixed at $t$. Each contributing triple has exactly one other coordinate below $r$ and the pair meets the cutoff. Thus adding the quadruple integral amounts to weighting $f_4$ by one minus the number of partners of $t$ with pair sum below $h$.

When $t$ is not largest, its two partners other than the largest always qualify. The largest $d$ also qualifies for $d<h-t$. For each $j_t<d<r$ the other two coordinates range over length $d-t$, giving precisely the $K/4$ term. When $t>b$ is largest, subtract $1/2-t$ from each other coordinate. The remaining simplex has total $2(t-1/4)$. A partner qualifies when its new coordinate is below $e$. Integrating one minus the count of such partners gives the final term of (45).

For $r<t<h$, only triples and pairs contribute. By the pair calculation, the triple density at $t$ equals the negative of the quadruple pair density at sum $1-t$. Complementation makes that density symmetric about $1/2$. At $r<=z<1/2$ its negative is
#eq(46)[$ K integral_0^(z/2) (r-max(b,1/2-a))_+ dif a
 = K/2 (H-(1/2-z)(r-b)). $]
This proves the singleton cancellation.
#pagebreak()
== Total mass and nonnegativity
The signed integral of $phi$ on triples with maximum below $1/2$ is $1/2$. Indeed the part with maximum below $r$ has mass $A(3r-1)^2/12$ by (43). Subtracting the coordinates from $r$ gives an ordinary simplex of total $3r-1$ on which the mean of the original sum of squares is $m_0$. The remaining part with largest coordinate in $(r,1/2)$ contributes the integral of (46) from $r$ to $1/2$, namely $J$. The alternating sum over sublists of total below $1/2$ is zero at length four by complementation. It is zero on pairs, one at the prime atom and $-2$ on balanced triples, vanishing on other triples. Since the nonempty proper marks have zero integral, the empty mark does too.

For the pointwise bounds, $abs(phi_4)<=156/256$. In (43) write $z=a^2+c^2+t^2$. The arithmetic-geometric mean inequality gives
#eq(47)[$ 0<=phi_3<= ((1-z)/6)^(3/2) (A+B(z-m_0)) < 1 . $]
For the last bound check the endpoints of $[1/3,1/2]$ and the single possible critical point $(2B-3A+3 B m_0)/(5B)$. In (44) the first case costs at most $K(r-b)/32$ since $t>=1/2$. For the second, maximize $a c(c-a)$ at fixed sum to obtain the bound $K h^3/(24 sqrt(3))$, which is below one.

We include a rational certificate for (45). On each interval in the table substitute $t=l+(u-l)z$ in $t(1-t) D(t)$, where $l,u$ are its endpoints. If the resulting powers of $z$ have coefficients $c_i$, the degree-five Bernstein coefficients are
$ b_j=sum_(i=0)^j c_i binom(j,i)/binom(5,i). $
The two rows enclose all six coefficients on each successive interval, in thousandths, using the one-sided values at its endpoints. The endpoints in order are $0,e,2e,3/16,h-b,b,19/50,r$.
#align(center)[#table(columns:8,align:center,stroke:.35pt+rgb("#b6c5d0"),inset:(x:6pt,y:3pt),
[Interval],[1],[2],[3],[4],[5],[6],[7],
[Lower],[0],[0],[31],[764],[779],[976],[983],
[Upper],[0],[32],[765],[780],[991],[995],[995])]
Since the Bernstein basis is a partition of unity, these imply the unit bound. On $[r,1/2]$ use $K H/8=185731/185856<1$. This proves Theorem 4. #endproof

#pagebreak()
= An arithmetic observation that excludes the model
We now test the specific construction at $17/33$. Certain groups of three factors beyond it can be tested against a genuine prime in the opposite position. We give one example with strict margins. Use the exponent intervals of radius $0.0005$ about
#eq(48)[$ 0.046, quad 0.194, quad 0.278. $]
For $0<alpha<0.0001$, put $v=X^alpha$. Let $M_X(n)$ count triples of primes dividing $n$, one in each interval, using exponents $log p/L$. Set the count to zero unless $P^-(n)>v$.

*Proposition 5.* With the symmetric deficit of (2),
#eq(49)[$ lim_(alpha arrow.r 0) limsup_(X arrow.r infinity)
 abs(Delta(P,M_X))=0 . $]
In contrast the correction in Theorem 4 predicts a deficit of $-156 dot 10^(-9)$ for the corresponding observation.

*Proof.* Denote the product of the selected primes by $d$. Apply the fundamental lemma to the remaining roughness condition at level $X^(0.001)$, as in Section 3. Every modulus $d e$ appearing in the shifted sum factors with sizes at most
#eq(50)[$ X^(0.0465) quad "and" quad X^(0.1945+0.2785+0.001)=X^(0.474). $]
The first factor is the first marked prime. The other two and $e$ are identifiable by their disjoint supports. The exponents are strictly below $1/21$ and $10/21$, respectively. Thus Maynard [4, Corollary 1.4] for fixed residue $2$ or $-2$ gives an aggregate error saving every fixed power of $L$ for the prime count. Only odd moduli are used there. The ordinary count needs just rounding, of cost $O(X^(0.5205))$.

Writing $V_v,V'_v$ as in Section 3, the two normalized main terms are
#eq(51)[$ L V_v sum_d 1/d, quad (L V'_v)/Sg sum_d 1/ph(d). $]
Here $m(P)=1+o(1)$, $d/ph(d)=1+o(1)$ uniformly, and $sum_d 1/d ll 1$ by the three fixed prime intervals. Thus the error in (49) before taking the limits is $O(alpha^(-1) exp(-c/alpha))+o_alpha(1)$.
#pagebreak()
In the model, the sum of the three marked coordinates lies between $0.5165$ and $0.5195$. A triple by itself cannot contribute since its coordinates must sum to one. On a quadruple the remaining coordinate lies between $0.4805$ and $0.4835$, strictly below $16/33$. It is the largest, and every marked coordinate exceeds one half minus that largest coordinate. Consequently $f_4=-156$ throughout the box. The ordering multiplicity cancels the factorial in (39). The mark therefore integrates against $phi$ to $-156(0.001)^3$. The prime atom has $phi=1$, proving the asserted discrepancy. #endproof

The rank-four construction allows zero prime-pair mass under the shorter observations. Equation (49) eliminates this particular construction. An arbitrary correction need not be a product of two functions. Even for a product correction the same triple may have completions at higher ranks. In the integer problem these completions occur in the very same sum.

== What the exclusion establishes
We next show that even a continuum of additional comparisons need not suffice to exclude all such models. The new example will leave every mark through $11/21$ unchanged in the sense of (40). This includes the box (48) since $0.5195<11/21$. We will also prove an upper limit on the level attainable by this type of correction on four factors.

For clarity, (40) tests a mark whose dependence is entirely on the selected coordinates. A further condition on the other coordinates need not be preserved. In (49) the extra roughness requirement disappears in the limit $alpha arrow.r 0$. The prescribed mark is bounded on the support of each correction and the signed measure there is finite, so dominated convergence applies. No such statement is required of the infinite uncorrected measure.

= A second correction and a limit on its range
*Theorem 6.* A correction of the form $C(x,y)=phi(x)phi(y)$, with $phi((1))=1$, $abs(phi)<=1$ and support through length four, can preserve all marks of level $11/21$. No correction of this form and length can preserve all marks of level $14/25$.

The lower assertion is a construction for factor lists. It does not assert the availability of distribution estimates at either level for arbitrary integer moduli.

#pagebreak()
== Construction at the larger level
Keep the definitions (41)–(45) with the parameters
#eq(52)[$ h=11/21, quad r=10/21, quad e=1/42, quad b=5/16, quad K=169, quad B=64. $]
We modify the four-coordinate density and propagate the change to the lower ranks. In $f_4$ subtract an additional $40$ on the part with largest coordinate $d$ satisfying
#eq(53)[$ 1/3<d<r, quad h-d<x_i<2/7 quad "for each of the other three coordinates." $]
The extra part is contained in the original support. Every pair containing $d$ there has sum greater than $h$. Every pair avoiding $d$ has sum less than $r$, by complementation.

Keep (43). In the case $a<=c<=t$, $t>=r$, replace (44) by
#eq(54)[$ f_3(a,c,t)=-1/2 integral_0^t f_4(a,c,v,t-v) dif v . $]
This expression is zero if $c>=r$. It gives pair cancellation by construction. Only triples with $t>h$ receive a change, so $J$ and the total integral on balanced triples remain as in Section 10. In particular that integral is $1/2$.

Take $f_2$ to cancel the singleton marginal. On the central interval $r<=t<=h$ the prescription is unchanged because the additional four-coordinate part has no pair of sum in $[r,h]$. The complementary identity (46) still applies.

For $t<r$, write $-f_2(t,1-t)=D(t)+D_1(t)$ with $D$ from (45) at the new parameters. As before the multiplier of the four-coordinate density in the singleton integral is one minus the number of visible partners. Thus the exact correction is
#eq(55)[$ D_1(t)=
 20 integral_(1/3)^r ell(t,d) dif d
 -40/12 ind_(t>1/3)(t^2-2t/7-1/147). $]
Here $ell(t,d)$ is zero unless $h-d<t<2/7$. Otherwise it is the length of the set of $u$ for which both $u$ and $1-d-t-u$ lie in $(h-d,2/7)$.
#pagebreak()
When $t$ is one of the three smaller coordinates in (53), it has two visible partners. There are three choices of largest remaining coordinate, giving the factor $40 dot 3/6=20$. When $t$ is largest, it has no visible partner. After translating the other coordinates by $-(h-t)$, the total is $2t-4/7$ with upper bound $t-5/21$ per coordinate. Removing the three disjoint excess triangles gives area
$ ((2t-4/7)^2-3(t-1/3)^2)/2 . $
This gives the last term in (55). All other marginals vanish as before, including the empty one.

== Checking the unit bound
At length four use $209/256$. For (43) use (47) with $A=1292399/48384$ and $m_0=107/294$. The same critical point gives a bound below $0.93$. In (54) a change to (44) is possible only at $t>h$. Then $a c t<=r^2h/4$, and the full triple coefficient gives
#eq(56)[$ abs(phi_3)<=r^2h/4 (K(r-b)+40(r-1/3))=3084125/3111696<1. $]
The unchanged cases satisfy the bounds following (47). For $r<=t<=1/2$ the semiprime bound is $K H/8=901615/903168$.

For the remaining semiprimes the negative terms in $t(1-t)(D+D_1)$ have absolute sum at most $209(r-1/4)^2/12<1$. To check the upper bound, use
#eq(57)[$ ell(t,d)<=ind_(t<2/7)(d-1/21-t) . $]
Indeed subtract the two lower endpoints from the required sum. Integration in (55) gives at most $ind_(t<2/7)(20/7)(5/14-t)$ for its positive term. In (45) replace $H_t(r)$ by $(r-t)^2-(b-t)_+^2$ and $H_t(min(r,h-t))$ by $ind_(t<h-b)e(1-4t+e)$. These are upper bounds by expanding the squares and using $j_t>=1/2-t$.

For the resulting upper polynomial including $t(1-t)$, the successive maxima of its degree-five Bernstein coefficients, rounded up in thousandths by the formula on page 18, are $296,883,970,970,988,991$. The interval endpoints are $0,1/21,71/336,2/7,5/16,1/3,10/21$. Hence the unit bound holds.
#pagebreak()
== Why this construction cannot persist at every level
Take $h=14/25$, $r=1-h=11/25$ and suppose such a correction exists. A three-coordinate mark of total below $h$ has a unique possible completion through length four, so $phi_4$ vanishes almost everywhere on lists with largest coordinate above $r$. A triple with two coordinates above $r$ has zero density correction as well. Mark the smaller remaining coordinate and one of the two large ones. Their sum is below $h$, and a four-coordinate completion would still have a coordinate above $r$.

As in Section 10, the alternating sum below one half forces signed mass $1/2$ on balanced triples. Those with maximum below $r$ have ordinary mass $I_3(r)$. Those with maximum between $r$ and $1/2$ are counted once by their large singleton, whose correction must cancel against the semiprime singleton. Thus
#eq(58)[$ 1/2 <= I_3(r)+integral_r^(1/2) (dif t)/(t(1-t)) = I_3(r) + log(h/r). $]
Integrating over the two remaining coordinates at fixed maximum $t$ gives
#eq(59)[$ I_3'(t)=(log(t/(1-2t)))/(t(1-t)) quad (1/3<t<1/2). $]
Set $a=1/2-r=3/50$. Substitute $t=1/2-u$ and use $log((1/2-u)/r)>=2(a-u)$ on $0<u<a$. It follows that
#eq(60)[$ I_3(1/2)-I_3(r)>=4a(1+log(r/(2a)))+4a^2. $]
Since $I_3(1/2)=pi^2/12$, the right side of (58) is strictly less than $1/2$, a contradiction. For instance use $pi<22/7$, $log(11/3)>1.299$ and $log(14/11)<0.242$. The logarithmic bounds follow from the first eight terms of $2 sum_(j>=0) z^(2j+1)/(2j+1)$ at $z=4/7,3/25$, bounding the remaining tail by a geometric series. #endproof

The contradiction in (58) assumes a product correction through length four and the entire family of marks at $14/25$. Neither assumption follows from finiteness of twin primes.
#pagebreak()
= Testing the second correction against semiprimes
Replacing the prime at the opposite endpoint changes the distribution estimate available to us. Define $N_X$ as in Section 11 with the three centers now at
#eq(61)[$ 0.058, quad 0.190, quad 0.278, $]
each again with radius $0.0005$. Use the same roughness cutoff $X^alpha$. Let $B_X$ be the indicator of products of two primes in $I$ whose smaller prime has logarithmic exponent in $(0.48,0.49)$.

Use the directed form
$ calD(A,B)=m(A)m(B)-1/Z sum_n A(n+2)B(n). $
Then $Delta$ is its symmetrization. This keeps the tested residue equal to $+2$ throughout, in accordance with [4, Section 6].

*Proposition 7.* With this orientation,
#eq(62)[$ lim_(alpha arrow.r 0) limsup_(X arrow.r infinity)
 abs(calD(B_X,N_X))=0 . $]
The second correction of Theorem 6 predicts a strictly positive deficit. Thus neither of the explicit product corrections in this paper represents the observed joint counts at distance two.

*Proof.* Again use the first marked prime as one modulus factor and group the other two primes with the small sieve divisor of size at most $X^(0.001)$. The upper exponents are $a=0.0585$ and $b=0.470$. These obey
#eq(63)[$ a+2b=0.9985<1, quad 12a+7b=3.992<4 . $]
Use [4, Proposition 8.1] with $eps=10^(-6)$, so both inequalities hold with the required slack $100 eps$. Split both modulus factors and both primes of $B_X$ into dyadic ranges. The semiprime factors exceed $X^(1/7+10eps)$ with a power margin and the smaller factor lies between $X^(3/7+eps)$ and $X^(4/7-eps)$ with a power margin. Thus the subset condition holds. Dyadic endpoints retain the margins for large $X$. The product window and the range on the smaller prime use only a bounded number of monomial inequalities, as allowed in that proposition.

Every constituent prime of the modulus is smaller than either semiprime factor. Hence the coprimality restriction on the main term is automatic. Unique attribution of the modulus factors and the absolute sum in the proposition permit the sieve weights. Summing over the dyadic ranges costs only powers of $L$.
#pagebreak()
As in (51), the main terms both acquire the common factor $m(B_X)$, which is bounded by prime summation. The same fundamental lemma comparison proves (62).

The selected three exponents sum to between $0.5245$ and $0.5275$, above $11/21$. In the model the fourth lies between $0.4725$ and $0.4755$. Every smaller coordinate is above $h-d$ and below $2/7$. Thus both terms of the four-coordinate density contribute. The signed integral of the mark is $-209 dot 10^(-9)$. The semiprime integral from (46) at the new parameters is
#eq(64)[$ -K/2 integral_(0.48)^(0.49) (H-(1/2-t)(r-b)) dif t
 = -4273841/112896000 , $]
where $b=5/16$ again denotes the construction parameter. The product of these two nonzero negative numbers contradicts (62) for this model. #endproof

== What the comparison rules out
The same comparison applies to subintervals of the three slots and of the semiprime interval. Suppose a product correction through length four matches those comparisons, and its semiprime integral on the indicated interval is nonzero. Then the four-coordinate correction must vanish almost everywhere on the marked box. Indeed, every subbox has zero signed integral by (62), and differentiation of integrals gives the assertion. This is a restriction on a whole region, independent of the polynomial formula used in Theorem 6.

The restriction changes if higher lengths are allowed. For example, keeping both the nonzero semiprime integral and the rank-four density of the second construction would require the higher lengths to contribute exactly $+209 dot 10^(-9)$ to the marked marginal, assuming a product correction of bounded length. The additional factors of the cofactor are not observed by the mark. In particular one cannot discard the longer completions when applying (62) to the integers.
#pagebreak()
= Two routes using actual integers
For a pair of disjoint exponent intervals in Proposition 3, expand the left side of (36). Before normalization by $Sg^2$, it is the positive count
#eq(65)[$ sum_(y in calY) 1/y
 sum_(q,r in PP, log q/L in J, log r/L in J')
 (Lambda'(q y+s) Lambda'(r y+s))/(q r) . $]
This count keeps one cofactor, two distinct multipliers and one prescribed shift. The two separate first moments are controlled in (38). The proposed upper bound requires a comparison for the product. Averages allowing two independent cofactors do not estimate (65).

Theorem 1 gives a second sufficient estimate involving only composite endpoints. It uses the actual pairing of products at distance two. The construction in Theorem 6 preserves the shorter marked observations even when tested against an arbitrary function of the opposite list, provided the integral against the correction exists. Theorem 6 therefore limits what can follow from those observations alone.

Either of the following estimates on unbounded scales would suffice.

- Show that the signed composite expression (5) stays strictly below the required positive threshold in Theorem 1.
- Exclude the excess in (36) for the finite family supplied by Proposition 3. A bound for every fixed choice on one common sequence would suffice.

The open step in each case is the estimate for the two quantities evaluated together. Theorem 8 below supplies a further composite criterion which separates the higher lengths from the quadratic comparisons.

#v(.5em)

The next argument organizes products of three primes by their largest factor. It extracts another criterion on the integers, then uses the same algebra to exclude a class of corrections in the model. The order of the intervals will let an earlier product test a later one. This avoids any estimate at two exactly equal exponents.
#pagebreak()
= Ordered intervals of prime factors
Return to $I=(X,2X]$, $w=X^(delta^2)$ and the iterated limit of Theorem 1. For the rest of the paper, integer weights use squarefree rough inputs except where the original $F$ occurs. Use the coordinates $log p/log n$ of the factors of $n$ so that they sum to one exactly. Write $T$ for the indicator of triples with maximum below $1/2$ in these coordinates. The change from Section 2 lies inside the strip of Section 4.

Choose a finite ordered family of nonempty compact intervals $I_i$ of positive length in $(11/25,1/2)$, with positive gaps. Let $B_i$ select the members of $T$ with largest coordinate in $I_i$, and let $S_i$ select the semiprimes with smaller coordinate there. Put
#eq(66)[$ L_i=sum_(j<i)B_j, quad B=sum_i B_i, quad A=T-B, quad C_i=B_i+S_i. $]
Use the simplex masses $t_i=nu(B_i)$, $s_i=nu(S_i)$, $a=nu(A)$, meaning that the same coordinate conditions are applied to lists. These are the limits of the arithmetic masses in the order fixed above. Define
#eq(67)[$ w_i=sum_(j<i) s_j, quad W_i=w_i+s_i, quad h=sum_i s_i, quad g=1/2-a-h. $]
Fix the intervals so that
#eq(68)[$ g>0, quad sum_i t_i^2/W_i < g. $]
To see that this is possible, (58)–(60) give
$ I_3(11/25)+log(14/11)<1/2 . $
First trim the ends of the range slightly. On the resulting compact interval the density of triple maxima is bounded by (59) and that of the smaller semiprime coordinate is bounded above and below by positive constants. Divide it into $k$ equal parts and remove gaps of total length $O(1/k)$, leaving comparable lengths. Then $t_i ll 1/k$, $W_i gg i/k$ and the sum is $O((log k)/k)$. Choose the intervals once, before $delta$ and $X$.

== A mark with no four-factor term
For any list $x$, put
#eq(69)[$ f_i(x)=sum_(t in x inter I_i) (1 - sum_(b in x, b!=t) ind_(b<1-2t)). $]
Here and below each occurrence is counted, and lists with ties can be ignored.
#pagebreak()
For a three-coordinate sublist $J$ let $v_J=1-sum_(t in J)t$. Define
#eq(70)[$ M_i(x)=f_i(x) - sum_(J subset.eq x, abs(J)=3, v_J>max J)
 f_i(J union {v_J}), quad K_i=M_i-C_i . $]
On semiprimes the first sum counts precisely the smaller coordinate if it is in the interval. On triples a selected largest coordinate contributes one, since the smaller of the other two exceeds $1-2t$. A selected nonlargest coordinate has exactly one partner below $1-2t$ and contributes zero. On quadruples the unique sublist omitting the largest coordinate reconstructs the whole list. Thus $K_i$ is supported on lengths at least five.

Each mark in (69)–(70) has total at most $1-inf I_i$. For a pair this follows from $t+b<1-t$. For a triple completing with nonzero coefficient, its omitted largest coordinate must be at least $inf I_i$.

== The arithmetic inequality
Let $E_5$ be $F$ restricted to squarefree inputs with at least five prime factors. Write $[U,V]=Delta(U,V)$ and set
#eq(71)[$ Y=2T-B/h, quad G_i=L_i+(w_i/s_i) S_i quad (i>=2), $]
#eq(72)[$ R_i=2calD(L_i,K_i)+calD(L_i,C_i)-calD(C_i,L_i). $]
The last two terms retain the order of the endpoints. Define the following expression using only composite inputs,
#eq(73)[$ calE = h[Y,Y]+sum_(i>=2) (s_i [G_i,G_i])/(w_i W_i) + sum_i R_i/W_i $]
$ + [E_5,(2-4h)T+2B-(1-h) E_5] . $

*Theorem 8.* For the fixed intervals above,
#eq(74)[$ calE <= -2g+sum_i t_i^2/W_i +(1-h)tau+o_*(1). $]
Under a last pair the right side is strictly below $-g$ for sufficiently small fixed $delta$ and all sufficiently large $X$ depending on $delta$. A lower bound $calE>=-g$ on unbounded scales for arbitrarily small fixed $delta$ suffices for infinitude. This particular sufficient estimate would in fact give a positive lower bound for $tau$ along a subsequence. Infinitude alone makes no such demand.
#pagebreak()
= Comparing an earlier triple with a later mark
The main analytic input to Theorem 8 is
#eq(75)[$ calD(B_j,M_i)=o_*(1) quad (j<i). $]
Fix $j<i$ and choose $d$ strictly between $1-inf I_i$ and $1-sup I_j$. In particular $d<14/25$. We first bound the sum over odd moduli through $X^d$ of absolute progression errors at residue $2$ for the earlier triples, using the coprime main term.

On a prime box let the three ordered exponents be $u<=v<=t$ and $t in I_j$. We have $u>=1-2sup I_j>0$ and $u+v=1-t>d$. Take the lengths in [4, Section 8] to have exponents $v,u,t$ in the order $K,L_1,M$. For moduli from $sqrt X L^(-C)$ to $X^d$, there are two cases.

- For $v<=3u$ apply [4, Lemma 8.6]. We have $u+v<14/25<4/7$, $d<127/224$ and $L_1<=K<=(K L_1)^(3/4)$ with the last comparison interpreted on the actual dyadic lengths.
- For $v>3u$ apply [4, Proposition 8.3]. Indeed $u<(u+v)/4$, and
#eq(76)[$ v+d<1, quad u+v+d/7<16/25<153/224, $]
$ v+4u+d<77/50<57/32 . $
These inequalities have fixed slack on the closed ranges under consideration, including the second case at $v=3u$. At a dyadic boundary choose the case by the actual lengths, interchanging the two smaller slots if necessary. A perturbation of exponents of size $O(1/L)$ is absorbed by this slack.

The two smaller slots are primes of polynomial size and satisfy the required rough-support condition. The Siegel–Walfisz hypothesis on the $K$ slot follows from the prime number theorem in progressions for small moduli, deleting prime divisors of an auxiliary integer at cost at most its divisor count. For larger moduli the trivial progression estimate suffices. The fixed shift here is $+2$.
#pagebreak()
For clarity, the box restriction can be imposed as follows. Subdivide the three dyads at relative mesh $L^(-J)$, with $J$ a sufficiently large constant. The product, order and largest-coordinate boundaries affect at most $O(X L^(-J+O(1)))$ triples, by fixing two factors and counting possible third factors in the swept intervals. At the ratio boundary one may always vary the largest factor. The same estimate holds for the number of affected products, with bounded multiplicity. For a boundary population $calA$ the absolute sum of errors costs at most
#eq(77)[$ ll sum_(n in calA) tau_0(n-2)+L abs(calA)
 ll sqrt(X L^3 abs(calA))+L abs(calA), $]
where $tau_0$ counts divisors. Thus the boundary cost can be made $O(X L^(-10))$. On interior boxes choose the logarithmic precision in [4] large enough to absorb all box counts. For moduli below $sqrt X L^(-C)$ use the convolution argument of Section 3 on the full earlier population, with $C$ sufficiently large. The precision in [4] can be chosen larger than $C$ to overlap the two ranges.

For the later mark choose fixed $xi>0$ with $1-inf I_i+2xi<d$. A marked product $m$ has at most three prime factors, all above $w$. Freeze the marked coordinates at denominator $log X$. The changed tuples meet strips of width $O(1/L)$ along finitely many affine hyperplanes. For fixed $delta$ their reciprocal mass tends to zero by prime summation. This remains valid for the triple subtraction, where $v_J$ is computed by complementation.

Use the fundamental lemma at level $X^xi$ for the small primes of the marked input. The total modulus $m e$ is below $X^d$ and identifies the two parts. The marked coefficients are bounded, and
#eq(78)[$ sum_m 1/m ll (1+log(1/delta))^3 . $]
The primes dividing the earlier product exceed a fixed power of $X$ by the lower bound on $u$. Replacing the coprime count by the full count therefore costs a power saving, by the argument preceding (14). As in (12)–(13), the two local products have ratio tending to $Sg$. The sieve error $O(exp(-c xi/delta^2))$ absorbs (78) and the factor $L V_w$. The same upper bound on the unsigned boundary marks justifies freezing the coordinates. Repeated factors on the marked side have negligible cost at fixed $delta$. This proves (75). #endproof
#pagebreak()
= Proof of the composite inequality
We first show
#eq(79)[$ [F,Q]=[R,Q]=o_*(1), quad R=F-P+2T-E_5, $]
for $Q=P,T,B,R,F$. The earlier estimates apply with one enlargement. On four distinct factors the full alternating sum below $sqrt n$ is zero by complementation. A change at $D$ requires a subset product between $D$ and $2X/D$. Use the complement if necessary to obtain such a product avoiding the largest prime.

Fix the other three factors. One of the selected exponents is at least $1/7$ for small $delta$. Summing that prime last gives a reciprocal cost $O(delta)+o_delta(1)$. The other two give at most $O((1+log(1/delta))^2)$ together. The largest prime now has scale at least $X^(1/4)$. In (16) use cutoff $X^(1/100)$ and expose at most three small factors of the opposite product. The residual progression length is at least a constant times $X^(0.22)$. This proves the low-rank strip estimates, including $[R,R]=o_*(1)$. For $[F,R]$ use (13) on the strip population. The largest prime and its complement both have polynomial size and the restrictions again give boundedly many intervals. Any nonsquarefree terms are negligible by the fixed cutoff.

By (75) and symmetrization, $2[L_i,B_i]=-2[L_i,S_i]-R_i+o_*(1)$. Expand the square at $L_(i+1)=L_i+B_i$. For $i>=2$ this gives
#eq(80)[$ ([L_(i+1),L_(i+1)])/W_i - ([L_i,L_i])/w_i
 + (s_i [G_i,G_i])/(w_i W_i) + R_i/W_i $]
$ = ([B_i,B_i]+(w_i/s_i)[S_i,S_i])/W_i+o_*(1). $
Start the sum with $[B_1,B_1]/s_1$. The right side summed over all intervals is bounded above by
#eq(81)[$ sum_i (t_i^2+w_i s_i)/W_i +o_*(1)
 <= h+sum_i t_i^2/W_i +o_*(1). $]
Here the only positivity input is the nonnegativity of the pair counts for $S_i$ and $B_i$ separately.
#pagebreak()
Write $Y'=P-B/h$. By $P=F+2T-E_5-R$ and (79), we have $[E_5,F-R]=o_*(1)$ by substitution. Consequently
#eq(82)[$ h[Y',Y']=(h-1)[P,P]+2[P,A]-[P,E_5]+[B,B]/h +o_*(1), $]
#eq(83)[$ [Y',Y']=[Y,Y]-[E_5,P+2T-2B/h]+o_*(1). $]
Subtract the common terms and use $[P,E_5]=[2T-E_5,E_5]+o_*(1)$. From $[P,A]<=a+o_*(1)$ and (80)–(81), the upper bound for (73) becomes
$ (h-1)(1-tau)+2a+h+sum_i t_i^2/W_i+o_*(1). $
Since $g=1/2-a-h$, this is (74). #endproof

The loss from nonnegativity can be recorded exactly. Set $Pi(U,V)=m(U)m(V)-[U,V]$. Keeping each diagonal in (81) and the full value of $[P,A]$ gives
$ calE=(1-h)tau-2g-2Pi(P,A) $
$ +sum_i (t_i^2-s_i^2-Pi(B_i,B_i)-(w_i/s_i)Pi(S_i,S_i))/W_i +o_*(1). $
Thus the upper estimate by itself gives no lower bound for $tau$. A proof along this route needs information on the signed terms of (73) beyond the earlier-triple comparisons.

== A consequence for general symmetric corrections
*Corollary 9.* Suppose the symmetric correction in (40) is supported through length four, cancels every mark below one half, and gives zero deficit in each earlier-triple comparison (75). If its density $1-C$ is nonnegative and $C((1),(1))=1$, then its bilinear form takes a strictly negative value on one of the squares $Y$ or $G_i$ in (71).

Indeed on these lengths $E_5=K_i=0$. The alternating sum below one half equals $P-2T$, and the exceptional strips are absent. Symmetry removes the directed differences in (72). The same calculation gives
#eq(84)[$ h [Y,Y]+sum_(i>=2) (s_i [G_i,G_i])/(w_i W_i) < -g . $]
All coefficients are positive. Thus no positive semidefinite correction in this class can remove the prime pair. In particular this excludes *every* product correction of the form $phi(x)phi(y)$ through length four satisfying these observations.

Neither symmetry of a model nor positive semidefiniteness is used in (74) for integers. In particular the orientation terms in (72) have not been discarded in the arithmetic inequality.

#pagebreak()
= Why longer lists change the conclusion
Corollary 9 cannot be extended to all lengths using only the indicated marginal comparisons. We give a product correction, using the modified Liouville functions of Ford and Maynard [5, Section 9]. This also identifies a term of (73) that can supply the whole negative contribution in a model.

*Proposition 10.* Fix $0<theta<1$. There is a bounded-length product correction preserving all marks of level $theta$, with $phi((1))=1$ and a strict uniform bound $abs(phi)<1$ on composite lists. The length bound depends on $theta$.

*Proof.* Fix $0<c<(1-theta)/2$. For sufficiently small $0<xi<c$, take $M=M^((c,xi))$ from [5, (9.5)]. We record the properties used. The function is zero below $xi$. By [5, Lemma 9.3] it satisfies
#eq(85)[$ -1<=M(t)<=-1+ 1/(c xi) rho(c/xi-1) quad (xi<=t<=1), $]
where $rho$ is Dickman's function. For $m=1,2$ and $u>m c$, [5, Lemma 9.2] gives
#eq(86)[$ sum_(j>=1) m^j/(j!) integral_(sum x_i=u) product_(i=1)^j (M(x_i))/(x_i)
 dif x_1 dots dif x_(j-1) = 0 . $]
The integral uses positive coordinates and the final coordinate is determined by the sum. All terms with $j>u/xi$ vanish.

Put $k_0=floor(1/xi)$ and $epsilon_0=2^(-k_0-1)$. The error in (85) is smaller than $epsilon_0$ for sufficiently small $xi$, by Dickman decay. On a list of length $j$ take
#eq(87)[$ phi(x)= (1-epsilon_0 2^j)/((1-2epsilon_0) M(1)) product_(i=1)^j M(x_i). $]
This normalizes the prime atom. On composite lists of nonzero weight, $2<=j<=k_0$, giving
#eq(88)[$ abs(phi(x)) <= (1-4epsilon_0)/((1-2epsilon_0)(1-epsilon_0)) < 1 . $]
#pagebreak()
For any selected sublist of sum below $theta$, the sum of the unselected coordinates is greater than $2c$. In (87) separate the two powers $1^j$ and $2^j$. For either power, integration over all completions gives exactly (86) times the fixed factor from the selected entries. This includes the empty mark. The support has bounded length and is separated from all coordinate faces, so all the integrals are absolutely convergent. Once $xi$ is fixed, imposing a minimum coordinate $delta^2<xi$ leaves the signed correction unchanged. #endproof

== Where the discrepancy occurs
Take $theta=14/25$ and let $lambda(U)=integral U phi dif nu$. Then every $M_i$ in (70) has zero integral against $phi$. As $xi$ tends to zero at fixed intervals, dominated convergence on the two low ranks gives
#eq(89)[$ lambda(K_i) arrow.r s_i-t_i<0, quad lambda(L_i) arrow.r sum_(j<i)t_j . $]
Indeed (59) gives a ratio $log(t/(1-2t))>1$ between the triple and semiprime densities on the chosen interval. At fixed length $j$, (87) tends to $(-1)^(j-1)$ in the interior.

In this model only, form $E_5$ using the exact alternating sublist sum below one half on lengths at least five. Complementation removes length four. The full alternating mark has zero integral by (86), so
#eq(90)[$ lambda(E_5)=2lambda(T)-1 arrow.r pi^2/6-1>0 . $]
The other argument of its pairing in (73) has limiting integral
$ (1-h) - 2h nu(T)+2nu(B)>0 $
by $h<=log(14/11)$ and $nu(T)=pi^2/12$. All square terms are nonnegative and all orientation differences vanish. Thus only the mixed terms with $K_i$ can contribute negatively in this example for small $xi$. This example uses no information about the actual matching of integers at distance two.

The exact half cutoff used for this model is consistent with the order of limits. At fixed $xi$ the correction is unchanged by any minimum coordinate below $xi$. The hyperplanes on which a proper sublist sums to one half have zero measure. The lengths are bounded at that fixed $xi$, so dominated convergence permits taking the moving cutoff to one half before sending $xi$ to zero.

#pagebreak()
== The opposite sign is also possible
We can make the last pairing in (73) the only negative contribution. Take (87) with $theta=0.97$. Let $m$ count coordinates below $1/5$ and set
#eq(91)[$ psi(x)=phi(x)(1-m)(1-m/4)
 =phi(x)(1-m+1/2 binom(m,2)). $]
There are at most four such coordinates, so the multiplier has absolute value at most one and equals one on the prime atom. The new product correction still cancels every mark of level $14/25$. In the product of a mark with the last expression in parentheses, group by the union of the selected sublists. Even if two new coordinates enter, the union has total below $0.56+0.4=0.96$. Thus each integral vanishes for the original $phi$.

Write $lambda_psi(U)=integral U psi dif nu$. A balanced triple has at most one coordinate below $1/5$. Exactly those with no such coordinate survive. By (17),
#eq(92)[$ lim_(xi arrow.r 0)lambda_psi(T)=pi^2/12-
 integral_0^(1/5) (-log(1-2t))/(t(1-t)) dif t <0.43, $]
since the integrand exceeds two. Thus $lambda_psi(E_5) < -0.14$ for small $xi$. The other argument of its pairing in (73) has positive integral by $h<1/4$ and $lambda_psi(B)>=0$.

At a maximum $t in (0.44,0.5)$ the two remaining coordinates must be at least $0.2$. Integrating from $0.2$ to $0.8-t$ as in (17) gives the ratio $log((0.8-t)/0.2)$ to the semiprime density. This lies strictly between zero and one. Thus $0<lim lambda_psi(B_i)<s_i$, whereas $lambda_psi(S_i) arrow.r -s_i$. It follows that $lambda_psi(K_i)>0$ for small $xi$. Every mixed term with $i>=2$ is positive and all squares are nonnegative.

Both examples give zero prime-pair mass. They show why a lower bound for (73) must address both types of longer completion. The shared-cofactor bound in (65) remains a separate route.

#heading(numbering:none)[References]
#set text(size:10.6pt)
\[1\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

\[2\] K. Ford. #href("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes (2023), Section 3, in particular Theorem 3.6.

\[3\] J. D. Lichtman. #href("https://arxiv.org/pdf/2109.02851","A modification of the linear sieve, and the count of twin primes"). Theorem 2.2 (Bombieri–Friedlander–Iwaniec), equations (3.1), (3.2) and (4.9).

\[4\] J. Maynard. #href("https://arxiv.org/pdf/2006.06572#page=4","Primes in arithmetic progressions to large moduli I. Fixed residue classes"). Corollary 1.4, Propositions 8.1 and 8.3, and Lemma 8.6.

\[5\] K. Ford and J. Maynard. #href("https://arxiv.org/pdf/2407.14368#page=72","On the theory of prime producing sieves"). Section 9, in particular Lemmas 9.2 and 9.3.

#v(.5em)
#text(fill:rgb("#496075"),size:9.8pt)[This working draft was prepared with OpenAI Codex. It has not received independent peer review.]
