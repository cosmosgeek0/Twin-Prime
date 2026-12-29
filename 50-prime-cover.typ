#set document(title:"An almost covering criterion for twin primes",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 50 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:17.8pt,weight:"bold")[An almost covering criterion for twin primes]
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

#let calK=math.cal("K")
#let calG=math.cal("G")
#let calX=math.cal("X")
#let calU=math.cal("U")
#let calZ=math.cal("Z")
#let calW=math.cal("W")
#let Var=math.op("Var")

#let calC=math.cal("C")
#let calWgt=math.cal("W")
#let calEps=math.cal("E")
#let RR=math.bb("R")
#let TT=math.bb("T")
#let calPp=math.cal("P")
#let calBf=math.cal("B")
#let calIota=math.cal("I")


#let calO=math.cal("O")
#let calM0=math.cal("M")
#let calH0=math.cal("H")
#let calD0=math.cal("D")
#let calB0=math.cal("B")
#let co=math.op("cov")
#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* We ask for sets of large primes in which almost every member has a neighbor two away divisible by a member of the set. We measure the exceptions by the sum of their reciprocals. We prove that this condition, with an explicit allowance for exceptions, is equivalent to infinitely many twin primes. A sieve for a growing number of affine forms controls chains ending in the exceptional set. For almost all starting primes we obtain an upper bound of order $(log log X)^(2+beta)$ for every fixed $beta>0$, both here and for ordinary Pratt tree height. We construct binary trees of strict steps of depth proportional to $log log X$. We exhibit sets without twin pairs that meet a weaker condition. The required construction in (4) remains open.]]

= The covering question
Primes in the covering and descent problems are at least five. Define
#eq(1)[$ T(p)=cases(p+2 & p equiv 5 " mod " 6, p-2 & p equiv 1 " mod " 6). $]
This is the neighbor coprime to six. For a finite set $S$ of primes let
#eq(2)[$ m(S)=sum_(p in S) 1/p, quad
 partial S={p in S: gcdop(T(p),product_(q in S)q)=1} . $]
Thus $p$ is covered if some $q in S$ divides $T(p)$. The definition does not distinguish a prime neighbor from a product of several primes.

For large real $X$ use
#eq(3)[$ L=log X, quad ell=log L, quad b_beta(X)=exp(-ell^(2+beta)) . $]
Let $alpha_*$ denote the unique solution of $alpha_*=2^(-alpha_*)$ in $(0,1)$. Uniqueness follows by strict monotonicity of the difference. One may take $alpha=1/2$ and $beta=1$ in the theorem on the next page.

#pagebreak()
*Theorem 1.* Fix $0<alpha<alpha_*$ and $beta>0$. Each of the following conditions is equivalent to infinitely many twin primes.

+ For arbitrarily large $X$ there is a set $S$ of primes in $[L^alpha,X]$ satisfying
#eq(4)[$ m(S)>=1, quad m(partial S)<= b_beta(X) . $]
+ For arbitrarily large $X$ such a set can be chosen with
#eq(5)[$ 1<=m(S)<=2, quad (b_beta(X))/10<=m(partial S)<= b_beta(X) . $]

The positive lower bound on the exceptions in (5) is optional. The proof actually allows at least $X (b_beta(X))/10$ uncovered primes above $X/2$ in this second formulation. No frequency of twin pairs at the scale $X$ is assumed in either implication.

For comparison, the estimate in [1, (111)] and its identity (110) together amount to a positive upper limit for the weighted twin count divided by $X$. This follows by dividing (110) by $X$ and reducing the fixed positive constant slightly in either direction. The present criterion only needs a pair beyond each cutoff.

== Two parts of the proof
Whenever $T(p)$ is composite, draw a directed edge from $p$ to each prime $q$ dividing $T(p)$. Thus
#eq(6)[$ p=m q plus.minus 2, quad m>=5, quad q< p . $]
Do not draw edges from a prime whose neighbor is prime. For $E$ a set of primes through $X$, let $A_X(E)$ consist of the primes through $X$ from which a directed path reaches $E$. Include paths of length zero.

*Theorem 2.* For every fixed $beta>0$ and $J>0$,
#eq(7)[$ m(E)<=b_beta(X) quad ==> quad
 m(A_X(E)) ll_(beta,J) L^(-J) . $]
The estimate is uniform in the choice of $E$. It does not require any hypothesis on twin primes.

#pagebreak()
If $S$ has no twin pair and $p in S$ is covered, then $T(p)$ must be composite. A prime neighbor would itself belong to $S$. Thus there is a strictly smaller member of $S$ among the children of $p$. Iterating inside $S$ gives
#eq(8)[$ S subset.eq A_X(partial S) quad "if there is no twin pair in " S . $]
By (7), any set in (4) for sufficiently large $X$ must contain a twin pair. Since its members are all at least $L^alpha$, this proves the implication to infinitude once Theorem 2 is established.

For the converse we need the following uniform growth statement. It works both for a twin pair and for a single prime without a prime neighbor.

*Theorem 3.* Fix $0<lambda<alpha_*$. For all sufficiently large $X$, every prime $r$ with $5<=r<=L^lambda$ satisfies
#eq(9)[$ m(A_(X^(1/4))({r}))>=3/2 . $]
Only a seed going to infinity will be needed. We prove the uniform assertion by starting the estimates well above the seed. The two theorems concern different initial sizes. A single seed in (9) has mass at least $L^(-lambda)$, much larger than the total allowance in (7).

== The reason for the first large multiplier
For a path $p_0,p_1,dots$ set $m_j=(T(p_(j-1)))/p_j$. One obstruction in summing paths is the range of small $m_j$. The elementary bound obtained by fixing $p_j$ and summing $1/m_j$ over this range loses a factor at each step. We retain the primality of every vertex of a short initial segment. At the first sufficiently large $m_i$, the product $m_i p_i$ can be treated with $p_i$ drawn from an arbitrary subset of smaller primes.

The method builds on the treatment of prime chains in [2], the two orientations in [3] and the single-form product estimate in [4, (7)]. Sections 2 and 3 supply uniform estimates as the number of forms increases.

#pagebreak()
= Distribution of a product in unit classes
Let $Q,M>=2$, $U=Q M$, $s=log U$ and $V=min(Q,M)$. Let $calQ$ be any subset of the primes in $(Q,2Q]$. For $d<=U^(1/5)$ put
#eq(10)[$ E_d=max_((a,d)=1) abs(sum_(q in calQ) sum_(1<=m<=M)
 ind_(q m equiv a " mod " d) - (M abs(calQ))/d) . $]
The unrestricted factor $m$ is an integer.

*Lemma 4.* For absolute $c,C>0$ and $U$ sufficiently large,
#eq(11)[$ sum_(d<=U^(1/5)) E_d ll U s^C V^(-c) . $]
For each fixed $eta>0$ there are $c_eta,C_eta>0$ such that for every integer $i>=1$,
#eq(12)[$ sum_(d<=U^(1/5)) (12i)^(omega(d)) E_d
 ll_eta U exp(C_eta i^(1+eta) log s) V^(-c_eta) . $]
Here $omega$ counts distinct prime divisors.

*Proof.* Write the main sum in (10) using characters modulo $d$. The principal character gives
#eq(13)[$ M/d sum_(q in calQ) ind_(q ∤ d) +O((Q tau(d))/(ph(d))) , $]
by inclusion and exclusion on $m$, with $tau$ the divisor function. The total rounding error is $O(Q s^C)$ by the elementary divisor sum. Restoring omitted primes costs at most
#eq(14)[$ M sum_(q in calQ) sum_(d<=U^(1/5),q divides d) 1/d ll M s . $]
Here we used that the $q$ are primes in a single dyadic interval. A product $q m$ has at most $O(s)$ such representations. Counting integers in one class through $2U$ gives the additional bound $E_d ll U s/d$.
#pagebreak()
For a nonprincipal character use its primitive conductor $f>1$ and write $d=b f$. Keep coprimality to $b$ separately on both factors. Put $F_0=V^(1/5)$. When $f<=F_0$, the sum on $m$ costs at most $f tau(b)$ by inclusion and exclusion and complete character periods. The sum on $q$ costs $O(Q)$. Since $ph(b f)>=ph(b)ph(f)$, summing over characters and moduli costs
#eq(15)[$ ll Q F_0^2 s^C . $]
For $f>F_0$ use dyads $F<f<=2F$ and hold $b$ fixed. Cauchy and the multiplicative large sieve for primitive characters [5] give the bound
#eq(16)[$ ll 1/(F ph(b))
 sqrt((Q+F^2)(M+F^2) Q M) . $]
Indeed the factors on $q$ and $m$ have squared norms at most $2Q$ and $M$. The large sieve uses weight $f/ph(f)$, accounting for $1/F$ in (16). After division by $U$ the bound is
#eq(17)[$ ll 1/ph(b) (1/F+1/sqrt(Q)+1/sqrt(M)+F/sqrt(U)) . $]
Summing over dyads and $b$ costs at most powers of $s$, and $F<=U^(1/5)$. This proves (11), for example with $c=1/5$.

Apply Hölder to the measure with masses $E_d$, using exponent $1+eta$ on the weight. By the trivial bound following (14),
#eq(18)[$ sum_(d<=U^(1/5)) (12i)^((1+eta)omega(d)) E_d
 ll U s product_(p<=U^(1/5))
 (1+(12i)^(1+eta)/(p-1)) . $]
The logarithm of the product is $O_eta(i^(1+eta)log s)$ by Mertens' theorem. Combining with (11) proves (12). #endproof

#pagebreak()
= A square sieve weight for several forms
Let $F_j(n)=a_j n+b_j$, $1<=j<=i$, be integer affine forms with positive slopes and pairwise distinct rational roots. Assume $U$ is large, $s=log U$, $1<=i<=s^(1/2)$ and
#eq(19)[$ max_j (a_j+abs(b_j))<=U^2 . $]
In the product case all $b_j$ must be nonzero. In the single integer case one intercept may vanish. Define a nonzero integer
#eq(20)[$ Delta=product_j a_j product_(b_j!=0)b_j
 product_(j<k)(a_j b_k-a_k b_j) . $]
The product over nonzero intercepts is indexed by $j$. We have $log abs(Delta) ll i^2 s$.

Take $R=U^(1/10)$ and sieve with primes $p<=U^(1/(100i))$ satisfying $p>2i$ and $p ∤ Delta$. Each prime excludes exactly $i$ distinct classes where some form is zero. In the product case all these classes are units. Set $g_p=i/p$, and denote the excluded indicator by $I_p(n)$. Form
#eq(21)[$ Y_p(n)=(g_p-I_p(n))/(1-g_p), quad h_p=g_p/(1-g_p) , $]
#eq(22)[$ Z(n)=sum_(d<=R)^* product_(p divides d)Y_p(n), quad
 G=sum_(d<=R)^* product_(p divides d) h_p . $]
The stars restrict to squarefree integers supported on the sieving primes, including one. The square $((Z(n))/G)^2$ majorizes simultaneous survival. Its complete mean is $1/G$ since the independent local variables have mean zero and second moment $h_p$.

*Lemma 5.* There is an absolute $c_1>0$ with
#eq(23)[$ G >= ((c_1 s)/(i log s))^i . $]
For a single form $n+2$ or $n-2$ we have $G gg s$ with an absolute constant.

#pagebreak()
*Proof.* Remove the restriction $d<=R$ in $G$ for the moment. In the resulting product measure weighted by $product_(p divides d)h_p$, the expected logarithm of $d$ is
#eq(24)[$ sum_p g_p log p <= s/100+O(i) , $]
where the sum uses just the sieving primes. Thus the restriction to $d<=R$ retains at least half the product for large $s$. Each factor $1+h_p=(1-i/p)^(-1)$ is at least $(1-1/p)^(-i)$. The omitted primes through $s^4$ cost at most $C log s$ in the product with exponent one. The remaining prime divisors of $Delta$ cost a bounded factor, since their reciprocal sum is $O(i^2 s/s^4)$. Mertens' theorem at the sieve limit now gives (23). For the stated single form only the prime two must be omitted. #endproof

== Counting the errors
Expand $(Z/G)^2$ as a linear combination of the indicators $I_d=product_(p divides d) I_p$ for squarefree $d<=R^2$. Denote the coefficients by $lambda_d$. Then
#eq(25)[$ abs(lambda_d)<=12^(omega(d)) . $]
In fact in $Z/G$ the coefficient at $I_e$ is at most $2^(omega(e))$ in absolute value. For each original multiple $e f$ of $e$ the selected factors cost $product_(p divides e)(1-g_p)^(-1)$ and the sum of complementary weights is at most $G$. In the square the least common multiple $d$ comes from at most $3^(omega(d))$ ordered pairs of divisors. This proves (25).

On any interval of $O(U)$ consecutive integers, if prime values of the forms are required to exceed the sieve limit, the count is at most
#eq(26)[$ ll U/G+U^(1/5) exp(O(i log s)) . $]
Indeed each $I_d$ uses $i^(omega(d))$ classes. The sum of the rounding errors is bounded using (25) and $sum_(d<=R^2)(12i)^(omega(d))/d<=exp(O(i log s))$, as in (18).
#pagebreak()
For the product $n=q m$ of Lemma 4, use the same expansion and apply (12) to the excluded unit classes. The number of pairs giving the required prime values is at most
#eq(27)[$ (M abs(calQ))/G
 + O_eta(U exp(C_eta i^(1+eta) log s) V^(-c_eta)) . $]
The exact main term uses the complete mean computed after (22). Neither estimate needs lower-bound sieving.

= Paths reaching a sparse set
*Proof of Theorem 2.* We may assume $0<beta<=1$, by replacing larger $beta$ by one. Fix $eta=beta/4$. Write $A=A_X(E)$ and
#eq(28)[$ F(t)=sum_(p in A,p<=t) 1/p . $]
Every member of $E$, and therefore of $A$, is at least $exp(ell^(2+beta))$ by the hypothesis in (7). We first show that there is an absolute $C_0$ such that for every fixed $B_0>0$ and dyadic $Y$ in the range of interest,
#eq(29)[$ F(2Y)-F(Y)<=C_0/(log Y) F(Y)+O_(beta,B_0)(L^(-B_0)) . $]
Only $Y<X$ with $s=log Y>=ell^(2+beta)/2$ need consideration. Use $F(t)=F(X)$ above $X$.

The constants in the next construction are chosen in order. Let $D$ be sufficiently large in terms of $beta,B_0$, then let $B$ be sufficiently large in terms of $D,beta,B_0$. Put
#eq(30)[$ h=ceil((D ell)/(log s)), quad
 M_j=exp(B(ell+j^(1+eta) log s)) quad (1<=j<=h) . $]
For each $p_0 in A$ in $(Y,2Y]$ follow one path until it reaches $E$. Stop also on first encountering $m_i>=M_i$, or after $h$ edges if all are short. At a large multiplier keep that edge. All earlier edges are short.
#pagebreak()
== Sizes and forms
For a fixed sequence of $j<=h$ short edges write $K=m_1 dots m_j$, with $K=1$ at $j=0$. Uniformly,
#eq(31)[$ log K<= B(h ell+h^(2+eta)log s)
 ll_(B,D) ell^(2+eta)=o(s) . $]
We used $(D ell)/(log s)>=1$, so the ceiling in (30) costs at most a factor two. Also $h+1=o(s^(1/2))$. For any specified edge signs we have
#eq(32)[$ p_0=K p_j+c, quad (abs(c))/K<=2 sum_(l>=1)5^(-l)=1/2 . $]
For bounds on the reciprocal mass, the cost of summing each short multiplier and both signs with weight $1/m_j$ is at most
#eq(33)[$ 2 sum_(5<=m<M_j) 1/m ll_(B,D) ell^(1+eta) . $]
Let $W=C(B,D) ell^(1+eta)$ denote a common upper bound. For fixed $B,D$ one has $W^h<=exp(O_D(ell))$ for sufficiently large $X$, since $log s gg log ell$. The threshold for this assertion can depend on $B$.

The successive vertices above $p_j$ are affine forms in $p_j$. With the identity form at the bottom, these have distinct rational roots. Indeed if one lower form vanishes, the next has value $plus.minus 2$, and thereafter multiplication by at least five and addition of $plus.minus 2$ never give zero. The same reasoning applies if the bottom form is $n+2$ or $n-2$. In that case no intercept vanishes. In either use the slopes and absolute intercepts are $O(K)$ by (32) and its subpath versions.

If the selected path reaches $E$ using at most $h$ short edges only, (32) gives $1/p_0<=2/(K p_j)$. Thus all such paths together contribute
#eq(34)[$ ll (h+1) W^h m(E) ll_(B_0) L^(-B_0) . $]

#pagebreak()
== Paths with many short steps
Fix $h$ short multipliers and their signs. By (32), $p_h$ lies in $[U/2,3U]$ with $U=Y/K$, so $log U sim s$. Apply (26) in this variable to the $h+1$ prime forms, including $p_h$. All values being counted exceed the sieve limit, and (19) holds by (31). Multiplying by $1/Y$ and then summing over the short choices gives
#eq(35)[$ ll W^h ((C(h+1) log s)/s)^(h+1)+exp(-s/2) . $]
Here $U^(1/5)exp(O((h+1)log s)) ll U exp(-0.7s)$ uniformly since $(h+1)log s=O_D(ell)=o(s)$. This also explains the rounding term after the summation.

For some $nu>0$ depending only on $beta$ and all large $X$,
#eq(36)[$ C(h+1) W (log s)/s ll_(B,D) ell^(2+eta)/s <= s^(-nu) . $]
In this inequality one may decrease $nu$ so that any fixed constants are absorbed. Indeed $s>=ell^(2+beta)/2$ and $eta<beta$. Thus (35) is $O(L^(-B_0))$ on taking $D$ with $nu D>B_0+2$. This choice does not depend on $B$.

== The first large step
Suppose the first large step is $i<=h$. Keep the preceding $i-1$ multipliers fixed with product $K$ and fix all $i$ signs. Write $q=p_i$ and $m=m_i$. Since $p_0<=2Y$, already $p_1<Y$, so
#eq(37)[$ q in A, quad q<Y, quad m>=M_i, quad
 Y/(2K)<=q m<=4Y/K . $]
The vertices above $q$ are now $i$ prime forms in $n=q m$, beginning with $n plus.minus 2$. All of them exceed $Y/(4K)$ for large $X$. Section 4.1 verifies distinct roots and nonzero intercepts.
#pagebreak()
Take a dyad $Q<q<=2Q$ meeting (37), let $calQ$ be its primes in $A$ below $Y$, and enlarge the integer range for $m$ to $1<=m<=M=4Y/(K Q)$. Now $U=Q M=4Y/K$ and
#eq(38)[$ log U sim s, quad V=min(Q,M)>=M_i/2 . $]
Indeed $Q>=exp(ell^(2+beta))/2$ by the smallest possible member of $A$, whereas $log M_i ll_(B,D) ell^(1+eta)$. We can ignore any enlarged pairs for which a form is below the sieve limit. We only need the upper estimate for the original pairs.

For $i=1$ put $a_1=C_3/s$, and for $2<=i<=h$ put $a_i=((C_3 i log s)/s)^i$, with a sufficiently large absolute $C_3$. Equations (23), (27) and (38) bound the contribution of this dyad before summing the fixed multipliers and signs by
#eq(39)[$ ll 1/K (a_i (abs(calQ))/Q
 +exp(C'_eta i^(1+eta) log s) M_i^(-c_eta)) . $]
The second term in parentheses is at most $O_eta(exp(-c_eta B ell/2))$ by (30) for sufficiently large $B$. The number of dyads is $O(L)$. The sum of the costs $1/K$, including all signs and indices, is at most $2 h W^h$. Since $W^h<=exp(O_D(ell))$ eventually, one can choose $B$ so the total error is $O(L^(-B_0))$.

On each dyad $(abs(calQ))/Q<=2 sum_(q in calQ) 1/q$. Hence the other terms cost at most an absolute constant times
#eq(40)[$ F(Y) ( 1/s + sum_(i=2)^h W^(i-1) ((C_3 i log s)/s)^i ) . $]
In particular there is no extra factor for the number of dyads in this main term.
#pagebreak()
Let $rho=(C_3 h W log s)/s$. By (36), $rho<=1/2$ eventually. The sum in (40) from $i=2$ onward, multiplied by $s$, is at most
#eq(41)[$ (C_3^2 W (log s)^2)/s sum_(i=2)^h i^2 rho^(i-2)=o(1) . $]
Indeed $(log s)^2/s$ is decreasing in the range of interest, so the prefactor tends to zero even at the smallest $s$. This proves (29), with $C_0$ absolute. The estimates at the three stopping conditions were upper bounds, so double counting at a shared endpoint causes no problem.

== Summation over scales
Take consecutive dyadic endpoints $Y=2^n$ starting just below the smallest possible member of $A$. Apply (29) up to the first endpoint at least $X$. For a fixed absolute $C_4$ we have
#eq(42)[$ F(2^(n+1))<=(1+C_4/n)F(2^n)+O_(beta,B_0)(L^(-B_0)) . $]
All the dyads with a possible contribution satisfy the stated lower bound on $s$. There are $O(L)$ of them. Since $product_(n<=2L)(1+C_4/n) ll L^(C_4)$, the initial value zero gives
#eq(43)[$ F(X) ll_(beta,B_0) L^(1+C_4-B_0) . $]
We may take $B_0>J+1+C_4$ as the leading constant was independent of $B_0$. This proves (7). #endproof

As a further consequence, for *any* set $S$ with $m(partial S)<=b_beta(X)$, every member except for a set of reciprocal mass $O_(beta,J)(L^(-J))$ can reach a twin pair in $S$ without leaving $S$. Indeed start inside $S$ and continue along a covering edge until a pair is reached or there is no next step. Every start reaching the second alternative belongs to $A_X(partial S)$.

#pagebreak()
= Growth from a single prime
*Proof of Theorem 3.* Fix constants $a,theta,kappa$ with
#eq(44)[$ lambda<a<alpha_*, quad 0<theta<1/2, quad
 0<kappa<1, quad a<kappa theta^a . $]
This is possible because $a<2^(-a)$. Put $A=A_X({r})$ and, for integers $n$ through $L$, set
#eq(45)[$ H(n)=sum_(p in A,p<=exp(n)) 1/p . $]
A decreasing path from $p$ stays below or at $p$. Thus changing the upper cutoff in $A_X$ does not affect membership below the new cutoff.

Choose $0<delta<gamma<1$ such that $a(gamma-delta)>lambda$. Put $n_0=ceil(L^delta)$ and $n_1=ceil(L^gamma)$. For $n_0<=n<floor(L/4)$ use $Y=exp(n)$ and the set
#eq(46)[$ calQ_n={q in A:q<=exp(floor(theta n))},
 quad H_0=H(floor(theta n)). $]
This set contains $r$ for all sufficiently large $X$, so $H_0>=1/r>=L^(-lambda)$.

== A lower bound for each step
For primes $p$ in $(Y,e Y]$ let $Z(p)$ count divisors of $T(p)$ belonging to $calQ_n$. Here $e$ is the base of the natural logarithm. Any hit puts $p$ in $A$, since $q<=Y^theta$ guarantees $T(p)>q$. Write
#eq(47)[$ M_1=sum_(Y<p<=e Y) (Z(p))/p, quad
 M_2=sum_(Y<p<=e Y) Z(p)^2/p . $]
For the first moment, a fixed $q$ gives one class modulo $6q$ for each orientation. They are the classes $p equiv 1 " mod " 6$ with $p equiv 2 " mod " q$ and $p equiv 5 " mod " 6$ with $p equiv -2 " mod " q$. They are both reduced.
#pagebreak()
Apply maximal Bombieri–Vinogradov [5] at $e Y$ with moduli $6q<=6Y^theta$, then partial summation. The combined error in reciprocal mass is $O_J(n^(-J))$ for every fixed $J$. The main term is
#eq(48)[$ M_1=log(1+1/n) sum_(q in calQ_n) 1/(q-1)
 +O_J(n^(-J)) . $]
The factor two from the classes is canceled by $ph(6)=2$. In particular, for a sufficiently large fixed $J$,
#eq(49)[$ M_1>=(1-o(1)) H_0/n $]
uniformly in the given range, because $n>=L^delta$ and $H_0>=L^(-lambda)$.

For any two distinct marked divisors $q_1,q_2$ use Brun–Titchmarsh [6] on the two classes modulo $6 q_1 q_2<=6Y^(2theta)$. This bounds their joint reciprocal contribution by $O_theta(1/(n q_1 q_2))$. Consequently
#eq(50)[$ M_2<=M_1+C_theta H_0^2/n . $]
Cauchy's inequality on the primes with positive $Z(p)$ yields
#eq(51)[$ H(n+1)-H(n)>=M_1^2/M_2
 >= (1-o(1)) H_0/(n(1+C'_theta H_0)) . $]
Increase $C'_theta$ if necessary. Choose $c>0$ small in terms of (44). While $H(n)<c$, (51) gives
#eq(52)[$ H(n+1)-H(n)>=kappa H(floor(theta n))/n . $]

== Reaching fixed mass
If $H(n_1)<c$, induction on $n_0<=n<=n_1$ gives
#eq(53)[$ H(n)>=1/r (n/n_0)^a . $]
The base case follows from membership of $r$. If $floor(theta n)<n_0$, the same bound at the earlier index follows from the seed alone.
#pagebreak()
Otherwise use the induction hypothesis at the earlier index. In either case the increment available in (52) is at least
#eq(54)[$ kappa (theta-1/n)^a (n^(a-1))/(r n_0^a)
 >= ((n+1)^a-n^a)/(r n_0^a) $]
for large $X$ by (44) and concavity. But $L^(-lambda)(n_1/n_0)^a$ tends to infinity. This proves $H(n_1)>=c$.

For $ceil((n_1+1)/theta)<=n<floor(L/4)$ the earlier mass $H_0$ is at least $c$. By (51) the increment is now at least $c'/n$ for fixed $c'>0$. Summing over this range gives an unbounded lower bound, since $gamma<1$. In particular $H(floor(L/4))>=3/2$. This proves (9). #endproof

= Both directions of the criterion
The forward construction uses just one pair at a time. Suppose $r,r+2$ are twin primes with $r$ arbitrarily large, put $X=exp(r^(1/alpha))$ and fix $alpha<lambda<alpha_*$. Apply Theorem 3 at $X^(2/5)$, since $r=L^alpha<=(2L/5)^lambda$ eventually. Start with the two endpoints and take all ancestors of either endpoint through $X^(1/10)$. The resulting mass is at least $3/2$. Order these primes increasingly, stopping when their mass first reaches one, and call the initial segment $S_0$. We have
#eq(55)[$ 1<=m(S_0)<=1+1/r, quad partial S_0=emptyset . $]
Indeed both endpoints occur before the stopping time. Every other member has a strictly smaller child on a path to an endpoint, hence a covering divisor already in the list. This gives (4).

To obtain (5), add genuinely uncovered primes on the scale $X$. We give the count, since a bound for a union of individual congruence classes would lose its margin near total mass one.

#pagebreak()
Restrict to primes $X/2<p<=X$, $p equiv 1 " mod " 6$. Exclude those with $p equiv 2 " mod " q$ for some $q in S_0$. Put $u_q=1/(q-1)$. Then
#eq(56)[$ sum_(q in S_0) u_q=1+o(1), quad
 sum_(q in S_0) u_q^2=o(1) $]
by the size of the least member and (55). Inclusion and exclusion through three hits gives a lower bound. For each selection of at most three distinct primes the congruences give a reduced class modulo six times their product. These moduli are distinct for distinct subsets and at most $6X^(3/10)$. By Bombieri–Vinogradov, relative to the prime count in the original class, the surviving proportion is at least
#eq(57)[$ 1-sum_q u_q + sum_(q<t)u_q u_t
 -sum_(q<t<v)u_q u_t u_v + o(1)=1/3+o(1) . $]
All indices are in $S_0$. In particular $gg X/L$ primes survive.

Choose $ceil(X (b_beta(X))/10)$ survivors and call their set $P_0$. There are enough since $L b_beta(X)$ tends to zero and $X b_beta(X)$ tends to infinity. None can be covered by another chosen prime. The only possible such divisor of $p-2<X$ above $X/2$ is $p-2$ itself, in the wrong class modulo six. Hence for $S=S_0 union P_0$ we have
#eq(58)[$ partial S=P_0, quad
 (b_beta(X))/10<=m(P_0)<= (b_beta(X))/5+2/X . $]
Also $m(S)<=2$ eventually. This proves (5). Conversely (5) implies (4) and (8) with Theorem 2 proves the remaining implication. #endproof

This argument starts from a twin pair in constructing the initial segment. The extra uncovered primes show that exact closure need not be required in the criterion. They do not supply the initial pair.

#pagebreak()
= A bound on the length of a strict descent
The argument for (29) also controls long paths without specifying the last vertex. For this purpose either use (6), or use the ordinary prime chains of [2] in descending order. The latter have edges from a prime $p$ to all prime divisors of $p-1$, including two. In each graph let $H(p)$ denote the maximum number of edges in a path starting at $p$. Set
#eq(59)[$ Z=exp(ell^(2+beta)) $]
and let $H_Z(p)$ denote the maximum number of edges with the entire path at or above $Z$, using zero if $p<Z$.

*Theorem 6.* For either graph and any fixed $beta,J>0$ there is $C_J>0$ such that, for all sufficiently large $X$,
#eq(60)[$ sum_(p<=X,H_Z(p)>C_J ell) 1/p ll_(beta,J) L^(-J) . $]
Consequently
#eq(61)[$ sum_(p<=X,H(p)>3ell^(2+beta)) 1/p ll_(beta,J) L^(-J) . $]
In particular in the ordinary graph the height of the Pratt tree, counted in edges, is $O_beta((log log p)^(2+beta))$ outside a set of primes of relative density zero. We make no assertion about the maximum height.

*Proof.* As before, it suffices to consider $beta<=1$. All constants below may be enlarged to cover both graphs. Fix a positive constant $P$ and set
#eq(62)[$ w(p)=cases(min(2^(H_Z(p)), L^P) & p>=Z, 0 & p<Z),
 quad G(t)=sum_(p<=min(t,X)) (w(p))/p . $]
Here $P$ is the truncation exponent and can be arbitrarily large. We prove a bound $G(X) ll L^C$ with $C$ independent of $P$. This independence is essential because $P$ will be chosen after $C$.
#pagebreak()
== Applying the stopping argument with weights
Again put $s=log Y$ in the dyad $(Y,2Y]$, where $s>=ell^(2+beta)/2$. Use (30) with $B_0=P+4$, choosing $D$ then $B$ as in Section 4. For $H_Z(p_0)<h$ the mass in the dyad is
#eq(63)[$ ll 2^h/s ll L/s $]
eventually by the prime number theorem and $h=O_D(ell/log ell)$. Fix for each remaining $p_0$ one path of maximum length above the threshold. Its first $h$ edges have both endpoints at least $Z$. If all are short, their contribution is at most $L^P$ times (35), hence $O(L^(-4))$.

If the first large multiplier is at $i<=h$, the tail of the chosen path gives $H_Z(p_i)>=H_Z(p_0)-i$. Truncation in (62) respects
#eq(64)[$ w(p_0)<=2^i w(p_i) . $]
Use (39) with primes $q=p_i$ weighted by $w(q)$. To justify this for an arbitrary weight through $L^P$, write
#eq(65)[$ w(q)=integral_0^(L^P) ind_(w(q)>v) dif v $]
and apply (39) to each subset in the integral. All $q$ counted are at least $Z$ and below $Y$, so (38) holds. Only the error is multiplied by the full $L^P$. The main term uses the actual sum of $(w(q))/Q$ on the dyad, so it is paid for by $G(Y)$ after summing.

The factors $2^i$ in (64) can be absorbed by doubling the absolute constant $C_3$ in (39)–(41) for the main term. The extra loss $2^h=L^(o(1))$ in the error leaves $O(L^(-3))$. The resulting dyadic estimate is
#eq(66)[$ G(2Y)-G(Y)<= C_5/s G(Y)+O(L/s)+O(L^(-3)) $]
with an absolute $C_5$. We have not assumed that $w$ is independent of any primality condition. Uniformity in the arbitrary subset in (27) is what allows (65).
#pagebreak()
== Checking the ordinary prime chains
For $q>=Z$ dividing $p-1$, the multiplier $(p-1)/q$ is even since both primes are odd. Thus the strict steps used above now have multiplier at least two, and the sign in (6) is always positive with translation one. In (32) the error divided by the product is at most $sum_(l>=1) 2^(-l)=1$. This only changes absolute constants in the size comparisons. The next vertex below $p_0<=2Y$ is strictly less than $Y$.

Each upper form in the bottom variable is obtained by multiplying the preceding form by at least two and adding one. A zero of any lower form gives value one at the next, followed by strictly positive values. The roots are distinct, the intercepts in the product case are nonzero, and for the single form $n+1$ only two needs omission in (23). The lower bound two in the sum in (33) instead of five changes the constant only. Thus (66) holds for this graph too.

Summing (66) over dyads from the initial zero value as in (42) gives, for an absolute $C_6$ independent of $P$,
#eq(67)[$ G(X) ll_(P,beta) L^(C_6) . $]
Indeed the product of the multipliers of $G$ costs a fixed power and the sum of the inhomogeneous terms is $O(L log L)$. Choose $P>C_6+J+1$, and then $C_J>P/(log 2)$. Each prime counted by (60) now carries weight $L^P$, which proves (60).

Once a path has fallen below $Z$ its remaining length is at most $2+(log Z)/(log 2)$ in either graph. For the ordinary graph this allows for the final step from three to two. In (6) the child is at most half its parent. Consequently (60) implies (61). For the assertion about relative density apply (61) with $J=3$ to the range $sqrt(X)<p<=X$ and use the prime number theorem. #endproof

#pagebreak()
= One long path above a moving threshold
Let $0<alpha<alpha_*$ and $beta>0$. In this section permit a step from $p$ to *any* prime divisor of $T(p)$, even when the divisor is $T(p)$ itself. Do not stop at a prime neighbor. Define
#eq(68)[$ k_X=ceil(4 ell^(2+beta)), quad y_X=L^alpha . $]
Let $P_X$ be the proportion of primes $p$ in $(X/2,X]$ starting a sequence
#eq(69)[$ p_0=p, quad p_(j+1) divides T(p_j), quad
 p_j>=y_X quad (0<=j<=k_X), $]
where all terms are prime and the divisibilities are for $j<k_X$. No restriction is placed on branches other than the one selected.

*Theorem 7.* If there are only finitely many twin pairs, then for every fixed $J>0$,
#eq(70)[$ P_X ll_(alpha,beta,J) L^(-J) . $]
If there are infinitely many, then
#eq(71)[$ limsup_(X->infinity) P_X=1 . $]

*Proof.* Above the largest twin endpoint all steps are strict. When $y_X$ exceeds that endpoint, (61) bounds the number of primes in (69) by $O_J(X L^(-J-2))$ on increasing the exponent there. The prime number theorem proves (70).

For the other direction, take $X=exp(r^(1/alpha))$ as in (55) along an unbounded sequence of lower endpoints. Use a fixed $lambda$ strictly between $alpha$ and $alpha_*$ as there. The proof of Theorem 3 at scale $X^(2/5)$ gives
#eq(72)[$ m(A_(X^(1/10))({r})) gg log L . $]
Indeed the sum of the lower bounds $c'/n$ at the end of Section 5 has this order. Every prime in (72) has an infinite continuation above $y_X=r$ by alternating between $r$ and $r+2$ after reaching $r$.
#pagebreak()
For a prime $p$ in the target interval count the primes from (72) dividing $T(p)$. Write $Z_p$ for their number and let
#eq(73)[$ M=sum_(q in A_(X^(1/10))({r})) 1/(q-1) . $]
The two classes per divisor in Section 5 give, for uniform sampling of these $p$,
#eq(74)[$ EE Z_p=M+o(1), quad EE (Z_p-M)^2 <= M+o(1) . $]
Indeed, for distinct $q,t$ the same two orientations give joint density $1/((q-1)(t-1))$ with total error saving every logarithmic power by Bombieri–Vinogradov. All moduli are at most $6X^(1/5)$ and have bounded multiplicity. The individual error can also be taken smaller than any fixed negative power of $L$, which absorbs the extra factor $M=O(ell)$. As $M gg ell$, the proportion with $Z_p=0$ tends to zero. Any hit followed by a continuation above the threshold supplies (69), proving (71). #endproof

For comparison, [7] imposes a cutoff along every branch for fixed depth. Here only one branch is required, and both the cutoff and the length grow. The condition in (69) is an ordinary finite count for each $X$.

== What remains
For example it is sufficient to find a fixed $A>0$ and arbitrarily large $X$ with
#eq(75)[$ P_X>=L^(-A) . $]
By (70) this would exclude a last pair. The strict path estimate means one cannot prove (75) simply by finding sufficiently many paths in which every multiplier is at least five. These paths alone have proportion smaller than every fixed inverse power of $L$ at the length in (68). The lower argument for (71) uses an existing pair to supply a continuation of arbitrary length.

There is also an obstruction to replacing the small error in (4) by qualitative convergence. We give it on actual primes in the next section.
#pagebreak()
= What a single uncovered prime can supply
*Proposition 8.* Let $0<alpha<lambda<alpha_*$. For every sufficiently large $X$ there is a set $S$ of primes in $[L^alpha,X]$ with
#eq(76)[$ 1<=m(S)<=2, quad m(partial S) asymp L^(-lambda) , $]
such that $S$ contains no twin pair. In fact every member can be required to have a composite neighbor in (1).

*Proof.* Take a prime $r$ in $(L^lambda/2,L^lambda]$ with $r equiv 1$ modulo six and $r equiv 2$ modulo five. Such a prime exists by the prime number theorem in a fixed progression. Its neighbor $r-2$ is a multiple of five larger than five. Take $A_(X^(1/4))({r})$ in increasing order up to and including the first term making its reciprocal mass at least one. This is possible by (9), and the resulting set $S$ satisfies
#eq(77)[$ 1<=m(S)<=1+1/r, quad partial S={r} . $]
Each prime after the first has an edge to an earlier member and has a composite mate by definition of the graph. The first prime cannot be covered since $r-2<r$. All primes selected exceed $L^alpha$ eventually. #endproof

Thus a set can have reciprocal mass one and a single exception of vanishing mass without containing a twin pair. The difference between this construction and (4) concerns the quantitative size of that exception. Theorem 2 shows that taking all ancestors of much sparser nonterminal seeds does not close this difference.

Neither (4) nor (75) has been established on an unbounded sequence independently of the existence of large twin pairs. These are the missing lower estimates. The descent and height bounds are upper estimates, and the infinitude question remains open.

#pagebreak()
= An equivalent condition on neighboring composites
The same estimate (7) allows imperfect substitution rules. Here we use ordinary integer weights, without a bound on their magnitudes. For a positive integer $x$ set $X=6x+1$. Give each prime from five through $X$ an integer $g(p)$, and extend by complete additivity to numbers coprime to six with these prime factors. Define
#eq(78)[$ D_X(g)=sum_(5<=p<=X,g(p)!=g(T(p))) 1/p . $]
Both endpoints are in range, since $X equiv 1 " mod " 6$. Let $C_x(g)$ be the probability of
#eq(79)[$ g(6m-1)!=g(6m+1) $]
for $sqrt(x)<m<=x$, with probability proportional to $1/m$, conditional on both arguments being composite. This conditioning removes a proportion $O(1/log x)$ by the prime number theorem and partial summation.

*Theorem 9.* Fix $beta>0$.

+ If there are only finitely many twin pairs, uniformly over $D_X(g)<=b_beta(X)$ one has
#eq(80)[$ min(C_x(g),1-C_x(g))=o(1) . $]
+ If there are infinitely many twin pairs then for each fixed $0<c<1$ there are $x$ tending to infinity and assignments with $D_X(g)=0$ for which $C_x(g) arrow.r c$.

In particular an intermediate disagreement rate on the composite inputs, together with the small error in (78), would suffice for infinitude. The proof requires the quantitative error threshold in the first assertion. The argument below uses [8]–[10] only in this section.

== Repair
Give both endpoints of each twin pair the value assigned by $g$ at its lower prime. On the remaining primes define $f(p)=f(T(p))$ in increasing order, extending by complete additivity. All child primes at a composite split are smaller. This gives a function with exact substitution and integer values.
#pagebreak()
Let $E$ consist of the defective primes in (78). If $f(p)!=g(p)$ and $p$ is not in $E$, then $p$ is not a twin endpoint. Indeed the lower endpoint is unchanged, and a changed upper endpoint is defective. Hence some child differs as well, by additivity. Following this child proves
#eq(81)[$ {p:f(p)!=g(p)} subset.eq A_X(E) . $]
A given prime $p$ divides either $6m-1$ or $6m+1$ with probability $O(1/p)$ under the measure of (79). On each dyad $M<m<=2M$ this follows by counting two classes, with the rounding absorbed since a hit requires $p<=12M+1$. Sum the logarithmic weights and use the lower bound on the probability of the conditioning event. Therefore (7) gives, uniformly,
#eq(82)[$ abs(C_x(g)-C_x(f)) ll_(beta,J) L^(-J) . $]

== Exact colorings
Index the lower twin endpoints by $r>=5$. Define $V_r(p)$ to be one at the two endpoints of its pair, zero at the other terminal pairs, and on a composite split the sum of $V_r$ over all child primes with multiplicity. Extend by complete additivity. Every exact integer assignment is
#eq(83)[$ f(n)=sum_r f(r)V_r(n) $]
on its range. For any nonzero fixed finite linear combination $F$ of these coordinates with integer coefficients and any fixed odd prime $d$ not dividing all its coefficients,
#eq(84)[$ F(6m+1)-F(6m-1) " is asymptotically uniform modulo " d $]
under the sampling in (79).

To prove this use any nontrivial Fourier mode modulo $d$ and put $u(n)=exp(2pi i j (F(n))/d)$, extending by $u(2)=u(3)=1$. Here $1<=j<d$. It is completely multiplicative, nontrivial on some prime at least five, and $u(p)=u(T(p))$ for every such prime.
#pagebreak()
The character argument of [8, (6)–(8)] works for every odd prime order. We include the details. Suppose the set of primes where $u$ differs from a Dirichlet character has convergent reciprocal sum. Pass to the inducing primitive character $chi$ of conductor $b$. All its unit values have order dividing $d$ by the prime number theorem in fixed progressions. Let $E'$ be the exceptional primes away from $6 b$.

In any reduced class $a$ modulo $6 b$ with $a equiv 1$ modulo six and $a-2$ a unit, one may choose arbitrarily large primes $p$ outside $E'$ with no prime of $E'$ dividing $p-2$. Indeed removing finitely many such divisors leaves a relative logarithmic prime density equal to the corresponding product of $1-1/(q-1)$, with strictly positive limit. The larger divisors are controlled by
#eq(85)[$ sum_(p<=y,q divides p-2) 1/p ll (1+log log y)/q quad(q>=5) $]
from Brun–Titchmarsh and partial summation, separating $p<=2q$. Thus $chi(a)=chi(a-2)$. At a conductor prime $l>=5$ the local ratios $(a-2)/a$ run through every unit unequal to one modulo $l$, including the lifts. Their quotients generate all units, since given a unit $v$ we may choose $t$ with both $t,v t$ different from one modulo $l$. Varying just that component eliminates it. At three the ratios fill the coset of minus one modulo three, forcing the local character to factor through three. The components at two and modulo three have no nontrivial odd order. Thus $chi$ is principal.

Choose a prime $q_0>=5$ with $u(q_0)!=1$. Now impose $p equiv 1$ modulo six and $p equiv 2+q_0$ modulo $q_0^2$. The same avoidance argument for all other exceptional primes forces $1=u(p)=u(p-2)=u(q_0)$, a contradiction.

#pagebreak()
Since the possible values form a finite set for each fixed character, the divergence of the disagreement sum gives infinite pretentious distance from that character. Proposition 6.1 of Frantzikinakis [9] gives strong aperiodicity. The frequency range through a fixed multiple of $x$ follows by applying it at that multiple and dropping a bounded reciprocal tail. The logarithmic two-point theorem of Tao [10, Theorem 1.3] on the forms $6m+1$ and $6m-1$ therefore gives
#eq(86)[$ sum_(sqrt(x)<m<=x) (u(6m+1)overline(u(6m-1)))/m=o(log x) . $]
Conditioning as in (79) changes the normalized average by $o(1)$. Fourier inversion proves (84).

== Uniformity and the converse
If the list of roots is finite, a nonzero $f$ in (83) can be divided by the positive greatest common divisor of its root values without changing equality on any two arguments. This primitive coefficient vector is nonzero modulo every prime $d$. For fixed $d$ only finitely many vectors modulo $d$ occur, so (84) bounds the probability of exact equality by $1/d+o_d(1)$ uniformly. Let $d$ tend to infinity after $x$. The zero assignment gives disagreement zero. Together with (82) this proves (80).

For a fixed existing $r$, (84) for $V_r$ gives $C_x(V_r) arrow.r 1$ by the same divisibility argument, whether or not the list is finite. For $6x+1<r$ it is zero. Consecutive values of $C_x(V_r)$ differ by $O(1/(sqrt(x) log x))$, uniformly in $r$. Only the two ends of the sampling interval change and its total weight on composite pairs is asymptotic to $(log x)/2$.

If there are arbitrarily large roots, take for each such $r$ the first $x$ after a zero initial range for which $C_x(V_r)>=c$. These indices tend to infinity and the excess above $c$ tends to zero. The restrictions of $V_r$ have zero defect by construction. This proves Theorem 9. #endproof

#pagebreak()
= How far strict paths alone can go
We give a lower counterpart to (60) for the graph (6). Call a prime of type one or type five according to its class modulo six. Fix $beta>0$ and $Z$ as in (59).

*Theorem 10.* There is an absolute $c>0$ such that for a proportion tending to one of primes in $(X/2,X]$ there is a binary tree of strict steps from that prime of depth $floor(c ell)$, all vertices at least $Z$. At each split one child is of type one and one of type five. All vertices in the tree can be required to be distinct.

In particular, (60) has the correct order of magnitude for the longest path above $Z$ on a set of relative density one. This construction does not require a single terminal pair along the tree.

*Proof.* Use bands of width $100$ in $log log p$, separated by gaps of width $log 6$, starting at $log log Z$ and ending before $ell/2$. That is, take bands
#eq(87)[$ exp(exp(t)) <p<= exp(exp(t+100)), quad
 t=log log Z+j(100+log 6) $]
with $j>=0$ an integer and $t+100<=ell/2$. There are $(1/2+o(1))ell/(100+log 6)$ such bands, and each preceding band lies below the sixth root of the next lower endpoint.

In the first band take all primes of each type. In each next band keep a prime precisely when $T(p)$ has a divisor from each of the two retained sets in the preceding band. All the resulting edges are strict since the selected divisors are proper. We claim that each type retains reciprocal mass at least $10$ in every band. The base case follows from the prime number theorem in progressions and partial summation, which give mass $50+o(1)$ per type before restrictions.
#pagebreak()
Fix a type of parent in the current band and sample such primes with reciprocal weights. For one of the two preceding sets let $N$ be its divisor count in $T(p)$ and $H$ the sum of $1/(q-1)$ on this set. Then
#eq(88)[$ EE N=H+o(1), quad EE(N-H)^2<=H+o(1) . $]
Indeed each selected divisor specifies one reduced class in the given orientation, and pairs give moduli at most six times the cube root of the lower endpoint. Apply maximal Bombieri–Vinogradov and partial summation on dyadic pieces. The errors sum to $o(1)$ uniformly, since the lower endpoints tend to infinity and the reciprocal sum over each preceding band is bounded. By induction $H>=10$. A union bound after Chebyshev gives probability at least $1-2/10-o(1)$ that both counts are positive. This proves the claim independently at each stage.

For the last step from $(X/2,X]$ use as available children the union for each type over the upper half of the bands. Both reciprocal masses are $gg ell$ and every available child is at most $exp(sqrt(L))$. The argument for (88) still applies with errors smaller than any fixed inverse power of $L$. Consequently all but a proportion $O(1/ell)$ of the starting primes have children of both types there. Each chosen child permits recursion down the bands. We obtain the stated depth, for example with $c=1/1000$, initially allowing identifications between different branches.

== Separating the branches
Put $h=floor(c ell)$. For a prime $t>=Z$ let $D_h(t)$ consist of primes through $X$ having a strict path of at most $h$ edges to $t$, including $t$ itself. For an absolute $C$,
#eq(89)[$ m(D_h(t)) <= (C L)^(h+1)/t . $]
At a single reverse step from $q$, sum $1/(m q plus.minus 2)$ over $5<=m<=2X/q$ for both signs. This costs at most $C' L/q$. Iterating gives (89).
#pagebreak()
If there is a repeated vertex $t$ on two branches, at their first separation some prime $v$ has distinct children $q,r in D_h(t)$. Thus $q r$ divides $T(v)$. Summing $1/v$ over all candidates $v$ for this pair costs $O(L/(q r))$, by the same harmonic sum including multiplier one. The starting prime reaches $v$ in at most $h$ steps. Apply (89) once to $v$ and twice to $t$ to bound the total reciprocal mass of possible starting primes by
#eq(90)[$ ll L(C L)^(3h+3) sum_(t>=Z) 1/t^2
 ll exp(O(ell^2)-ell^(2+beta)) . $]
This is smaller than every fixed inverse power of $L$. Hence after discarding a proportion tending to zero in $(X/2,X]$, no such coincidence occurs. A repeated vertex along a single path is impossible by strict decrease. This proves Theorem 10. #endproof

== Consequence for a proof by long paths
Theorem 10 produces many distinct choices of paths and permits either orientation at every step after the first. The bound (60) still applies to the longest of all these paths. Thus simply increasing the number of branches does not bridge the gap between these paths and (75). In the latter criterion even one path of the required length for a sufficiently large proportion of starting primes would suffice.

The two thresholds must be kept separate. In Theorem 10 the lower cutoff $Z$ is much larger than $L^alpha$ in Theorem 7. The argument for (70) allows a further $O(ell^(2+beta))$ strict steps below $Z$. Any much longer continuation above $L^alpha$ outside the exceptional set of (61) has to use the step where the whole neighbor is a prime. Neither the forcing of that step nor an independent proof of (4) is supplied by the preceding constructions.
#pagebreak()
#heading(numbering:none)[References and scope]
#set text(size:11.4pt)
The proof of Theorem 2 uses the multiplicative large sieve and elementary counting. Theorem 3 also uses the distribution of primes in progressions. The height assertion in Section 7 is a research claim requiring scrutiny, in particular the uniformity of (27), the choice of threshold in (30), and the independence of the exponent in (67) from the cap. For an earlier bound for ordinary Pratt trees see [2, Theorem 4]. The three criteria do not establish a supply of new twin pairs.

\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/13b188c22082990cb12318c6ba33507e53d256f7/49-positive-shifts.pdf","Positive correlations on prime and semiprime shifts"). Working paper 49 (2026), equations (109)–(111).

\[2\] K. Ford, S. V. Konyagin and F. Luca. #href("https://arxiv.org/pdf/0904.0473","Prime chains and Pratt trees"). Theorems 1 and 4.

\[3\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/8ed2aa6e309fb2daf7be792b5e8fa305097b9869/35-prime-descent.pdf","Prime descent from finitely many twin pairs"). Working paper 35 (2026).

\[4\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/8ed2aa6e309fb2daf7be792b5e8fa305097b9869/34-twin-descent.pdf","The distribution of prime factors in the descent to twin pairs"). Working paper 34 (2026).

\[5\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

\[6\] H. Iwaniec and E. Kowalski. _Analytic Number Theory_. American Mathematical Society (2004). The Brun–Titchmarsh inequality.

\[7\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/8ed2aa6e309fb2daf7be792b5e8fa305097b9869/40-branch-avoidance.pdf","Avoiding small primes along every branch of the descent"). Working paper 40 (2026).

\[8\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/8ed2aa6e309fb2daf7be792b5e8fa305097b9869/33-prime-neighbors.pdf","Twin primes and products of rational numbers modulo cubes"). Working paper 33 (2026).

\[9\] N. Frantzikinakis. #href("https://arxiv.org/pdf/1606.08420#page=12","An averaged Chowla and Elliott conjecture along independent polynomials"). Proposition 6.1.

\[10\] T. Tao. #href("https://arxiv.org/pdf/1509.05422#page=5","The logarithmically averaged Chowla and Elliott conjectures for two-point correlations"). Theorem 1.3.

#v(.28em)
#text(fill:rgb("#496075"),size:9.7pt)[Prepared with OpenAI Codex. This working draft has not received independent peer review.]
