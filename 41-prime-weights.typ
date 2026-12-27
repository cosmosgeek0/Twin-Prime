#set document(title:"Exact progression counts after removing twin endpoints",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
#set page(width:595.28pt,height:775pt,margin:(x:65pt,top:57pt,bottom:60pt))
#set text(font:"Times New Roman",size:11.9pt,lang:"en",fill:rgb("#151b26"))
#show math.equation: set text(font:"STIX Two Math",size:12pt)
#set par(justify:true,leading:.68em,spacing:.97em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1em,below:.86em,sticky:true)[#text(size:15pt,weight:"bold")[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.72em,below:.72em)
#let eq(n,body)=block(width:100%,above:.84em,below:.84em,breakable:false)[#grid(columns:(25pt,1fr,25pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10pt)[(#n)])]
#let endproof=h(1fr)+box(stroke:.65pt,width:5.9pt,height:5.9pt,baseline:0pt)
#let ll=math.op("≪")
#let gg=math.op("≫")
#let FF=math.bb("F")
#let EE=math.bb("E")
#let PP=math.bb("P")
#let NN=math.bb("N")
#let ZZ=math.bb("Z")
#let QQ=math.bb("Q")
#let eps=math.epsilon
#let om=math.omega
#let refu(url,words)=text(fill:rgb("#1a4766"))[#link(url)[#words]]
#let calP=math.cal("P")
#let calI=math.cal("I")
#let ph=math.phi.alt
#let av=math.op("av")
#let e=math.upright("e")
#let ind=math.upright("1")
#let bigO=math.op("O")
#let calT=math.cal("T")
#let calN=math.cal("N")
#let calS=math.cal("S")
#let calU=math.cal("U")
#let calA=math.cal("A")
#let gcdop=math.op("gcd")
#let calM=math.cal("M")
#let calD=math.cal("D")
#let calB=math.cal("B")
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 41 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[Exact progression counts after removing twin endpoints]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* We construct nonnegative real weights on the actual primes in a dyadic interval. They give mass zero to every twin endpoint, yet reproduce the ordinary and logarithmic prime counts exactly in every progression up to a growing modulus bound. The equalities hold separately on short intervals with the orientation and a record of small factors on the opposite side fixed. One choice of weights even matches products of a growing number of observations. The maximum upward change is of the smallest possible order for the stated deletion. The weights need not be integers. We show why this qualification is essential.

= Which information is retained?

Put $L=log X$ and, for sufficiently large $X$, set
#eq(1)[$ Z=exp(sqrt(L)/(log L)^3), quad Q=floor(Z), quad
 D=exp(sqrt(L)/(log L)), quad Y=X^delta, $]
where $delta>0$ is a sufficiently small absolute constant. All four parameters depend on $X$. For each prime $X<p<=2X$ let $epsilon=1$ for $p equiv 1$ modulo six and $epsilon=-1$ otherwise. Define
#eq(2)[$ T=p-2 epsilon, quad O=p+2 epsilon. $]
Only $T$ can be prime. We call $p$ a twin endpoint if $T$ is prime. Write
#eq(3)[$ U=\{p:P^-(T)>Z\}, quad V=\{p:P^-(T)>Y\}, quad
 rho=(log Z)/(log Y), $]
where $P^-$ denotes the least prime factor. Every twin endpoint belongs to $V ⊆ U$.

List the prime factors of $O$ through $Z$ in increasing order, with repetitions, and multiply them until the product first exceeds $D$. Record this product $d$, or the full product if it never crosses $D$. Then $d<=D Z$. Partition $(X,2X]$ into $Q$ equal intervals, open on the left. A cell specifies the interval, $epsilon$ and $d$.
#pagebreak()
= The exact preservation theorem

*Theorem 1.* For all sufficiently large $X$ there is a real function $w$ on the primes of the dyad with
#eq(4)[$ w(p)=1 quad(p ∉ U), quad w(p)=0 quad(p in V), $]
#eq(5)[$ 1/2<=w(p)<=1+C rho quad(p in U∖V) $]
for an absolute $C$. In every cell $A$, for every $q<=Q$, every residue $a$ modulo $q$, and $j=0,1,2$ simultaneously,
#eq(6)[$ sum_(p in A,p equiv a "mod" q) (w(p)-1) (log p)^j=0. $]
The same weight works for all these equations. The order $rho$ in (5) cannot be reduced to $o(rho)$ while retaining (4) and the total mass. All assertions are unconditional.

Every prime retained by this weight has a proper prime factor of $T$ through $Y$. No composite is given the role of a prime input. At the same time, any sum supported where $T$ has a factor at most $Z$ is unchanged term by term. This includes any assignment of weights to the inputs on that support, even one inspecting all their further factorizations.

The theorem places no such condition on arbitrary functions of the full opposite factorization. The record $d$ can truncate it. Also, (6) permits any linear combination of its observations, but a product of two residue conditions can require a modulus larger than $Q$.

== Why the size of the correction matters

The ordinary linear sieve and Bombieri–Vinogradov [1] give
#eq(7)[$ abs(U) asymp X/(L log Z), quad abs(V) asymp X/(L log Y). $]
In each orientation use the primes in the indicated class modulo six. Sieve the corresponding translate at primes from five onwards with local density $1/(l-1)$. The level $X^(1/4)$ suffices, taking $delta$ small enough for the lower sieve. Its lower constant in the normalization of (7) can be fixed for all sufficiently small $delta$, so the lower bound for $V$ exceeds the twin upper bound when $delta$ is small enough. Since (6) gives the total mass, the sum of $w-1$ over $U∖V$ must be $abs(V)$. This proves the lower bound for the largest increase.
#pagebreak()
= An averaged estimate with a possible exceptional zero

We give the precision used for converting approximate counts into exact equalities. There is an absolute $c>0$ such that, with $R=exp(eta sqrt(L))$ for a sufficiently small fixed $eta>0$, the following holds. For a possible primitive real character $chi$ of conductor $r<=R$ and a real zero $beta$ near one let
#eq(8)[$ D_(m)(t,a)=1-ind_(r divides m) chi(a)t^(beta-1). $]
When there is no exception the subtracted term is zero. Uniformly on $X<=y<=2X$ we use
#eq(9)[$ sum_(m<=X^(3/20)) max_(gcdop(a,m)=1) sup_y
 abs(psi(y,m,a)-1/ph(m) integral_1^y D_(m)(t,a) dif t)
 ll X exp(-c sqrt(L)). $]
Here $psi$ denotes the von Mangoldt sum on the progression. Replacing the usual primitive functions $y,y^beta/beta$ by integrals changes the total by $O(L)$.

For completeness, reduce all characters to primitive ones. Across all multiples of a conductor $f$ its weight is at most $O(L/ph(f))$, by summing $1/ph(m)$. The imprimitive correction costs $O(X^(3/20)L^2)$. Through $R$ use the prime number theorem for characters and Landau–Page [2, §11.2 and Theorem 11.16]. Keep the one possible real zero above $1-c_0/(log R)$ for a sufficiently small absolute $c_0$. Other real-zero terms are absorbed in an exponential error. These small conductors together cost $O(X L R exp(-c_1 sqrt(L)))$ for an absolute $c_1>0$, taking $eta$ sufficiently small.

For $R<f<=X^(3/20)$ apply Vaughan's inequality [3, Proposition 1.3] on successive dyadic blocks $J<f<=2J$. The cost per block, including the conductor weight, is
#eq(10)[$ ll L^3(X/J + J sqrt(X) + X^(13/14+1/100)). $]
Summation proves (9). The prime powers of exponent at least two may be discarded throughout, at total cost $O(X^(1/2+3/20)L^2)$.
#pagebreak()
== The reference measure

Let $n$ denote a system of independent uniform reduced residue classes at distinct primes, using compatible lifts at every power needed. Use the product of this probability measure with $(dif t)/(log t)$ on $(X,2X]$. If the exceptional character occurs, multiply this measure by
#eq(11)[$ 1-chi(n)t^(beta-1). $]
Denote the resulting measure by $nu$ and the original product measure by $nu_0$. Averages of (11) on a residue class modulo $m$ give exactly (8), by primitivity. By Siegel's theorem [2, Corollary 11.15], $1-beta gg_epsilon r^(-epsilon)$ for each $epsilon>0$. Thus throughout our interval
#eq(12)[$ exp(-o(sqrt(L))) d nu_0 <= d nu <= 2 d nu_0, $]
since $1-t^(beta-1) gg min(1,(1-beta)L)$. We do not need an effective threshold.

On a cell interval $I=(A_0,A_1]$ put
#eq(13)[$ y(t)=(log t-log A_0)/(log A_1-log A_0). $]
It takes values from zero to one. By partial summation in (9), a bounded power $y(t)^j$ on $I$, $0<=j<=4$, costs only a constant in the summed error when passing to ordinary prime counts. The total variation of $(y(t)^j)/(log t)$ there is $O(1/L)$.

Explicitly, consider a linear combination of residue-class indicators, with time factors as above and moduli at most $X^(3/20)$. If for each modulus the sum of the absolute coefficients is at most $exp(o(sqrt(L)))$, the sum on primes differs from the integral against $nu$ by
#eq(14)[$ O(X exp(-c' sqrt(L))) $]
for a fixed $c'>0$. This follows by taking the maximum residue error for each modulus in (9). We will track the coefficient budget per modulus throughout.
#pagebreak()
= A polynomial on the intermediate prime factors

Partition primes in $(Z,Y]$ into the blocks
#eq(15)[$ exp(u_j)<l<=exp(2 u_j), quad u_j=(delta L)/2^(j+1), quad j>=0, $]
intersected with $(Z,Y]$. Drop empty blocks. Temporarily omit the primes dividing the exceptional conductor $r$, taking $r=1$ when absent. Let $n_j$ count distinct remaining block primes dividing $T$. On actual inputs $n_j<=N_j=ceil((2L)/u_j)$, since $T<=2X+2$.

Write $C_k$ for the Chebyshev polynomial with $C_k(cos v)=cos(k v)$. Put $k_j=ceil((j+1)sqrt(N_j))$ and
#eq(16)[$ P_(j)(t)= ( (C_(k_j)((N_j+1-2t)/(N_j-1))) / (C_(k_j)((N_j+1)/(N_j-1))) )^2,
 quad P=product_j P_(j)(n_j). $]
We have $P_(j)(0)=1$. The numerator before squaring is bounded by one on $[1,N_j]$. Since the inverse hyperbolic cosine of $(N_j+1)/(N_j-1)$ is at least $2/sqrt(N_j)$,
#eq(17)[$ 0<=P_(j)(t)<=4 exp(-4(j+1)) quad(1<=t<=N_j). $]

== Coefficients and support

Make $delta$ small enough that $2k_j<=N_j$ for all $j$, using $N_j>=2^(j+2)/delta$. In the Newton expansion of $P_(j)(t)$ in $binom(t,i)$ the coefficient at $i<=2k_j$ is the $i$th forward difference at zero. Its absolute value is at most $2^i$ by (17). Thus $P$ expands as a divisor sum on $T$, with squarefree divisors having at most $2k_j$ primes in each block. Each divisor determines its selections uniquely.

There are $O(log L)$ blocks and the smallest $u_j$ is at least $(log Z)/2$. Consequently
#eq(18)[$ sum_j k_j ll (log L) sqrt(L/(log Z))=o(sqrt(L)). $]
Each divisor coefficient is therefore at most $exp(o(sqrt(L)))$ in modulus.
#pagebreak()
The logarithm of each divisor in this expansion is bounded by
#eq(19)[$ 4sum_j u_j k_j ll sqrt(delta) L sum_(j>=0)(j+1) 2^(-j/2)+delta L. $]
Choose the fixed $delta$ small enough that the right-hand bound gives support below $X^(1/10)$, with $delta<1/60$ and the requirements on pages 2 and 5. All implied constants in (18)–(19) are absolute.

== Centering in the residue model

Fix the orientation and set $theta=EE_0 P$, the expectation on the intermediate coordinates under the untwisted residue law. Every prime in these blocks hits with probability $1/(l-1)$, independently. We claim
#eq(20)[$ theta asymp rho. $]
Indeed if $p_j$ is the probability of no hit in a block, then $p_j$ is bounded below absolutely by Mertens' theorem. Under the model, $n_j$ can exceed $N_j$. The Newton expansion bounds $abs(P_(j)(t))<=3^t$ for every nonnegative integer $t$. Thus the contribution from $n_j>N_j$ is bounded by $2^(-N_j) EE_0 6^(n_j) ll 2^(-N_j)$, since the reciprocal mass of each block is bounded. It follows from (17) that
#eq(21)[$ p_j<=EE_0 P_(j)(n_j)<=p_j+4e^(-4(j+1))+O(2^(-N_j)). $]
The errors are summable, so the product of the expectations is comparable to $product_j p_j$. This is of order $rho$ by Mertens' theorem. Removing the exceptional primes above $Z$ changes the product by $1+o(1)$ since their number is $O(sqrt(L))$.

Let $A$ indicate that none of those omitted primes divides $T$. Define
#eq(22)[$ h=1-A (P-theta)/(1-theta). $]
In the model, conditional on all coordinates through $Z$, the time variable and all exceptional prime coordinates, the mean of $h$ is exactly one. This holds also under $nu$ because the factor (11) is already determined by these coordinates.
#pagebreak()
= Transferring moments in each cell

On actual primes in $U$ the preliminary weight satisfies
#eq(23)[$ h=0 " on " V, quad 0.9<=h<=1+O(rho) " on " U∖V. $]
If $A=0$ then $h=1$. Otherwise at least one hit gives $P<=4e^(-4)$, and no hit gives $P=1$.

Fix a cell and let $C$ denote its intersection with $U$, viewed both on primes and in the residue model. We use only feasible cells. For every function $f$ of a residue modulo $q<=Q^2$ with every prime divisor of $q$ at most $Z$, bounded in modulus by one, and $0<=j<=4$, we claim for $g=1$ or $g=h$ that
#eq(24)[$ sum_(p in C) g(p) f(p)y(p)^j
 = integral_C f(n)y(t)^j dif nu+O(X e^(-c_2 sqrt(L))). $]
Here and below positive constants in exponential savings can decrease. In (24) the same right side works for $g=h$ by the exact centering in (22).

== Detecting the record

The cell requires $d divides O$. If $d<=D$, no prime through $Z$ may divide $O/d$. If $d>D$, put $s=P^+(d)$, the largest prime factor. In this case $d/s<=D$ by the stopping rule, and only primes strictly below $s$ are forbidden in $O/d$. Further copies of $s$ are allowed. Conversely these conditions give exactly the specified record.

Split into reduced classes modulo $M="lcm"(6,d "rad"(d))$, where $"rad"(d)$ is the product of its distinct prime divisors. This fixes the required valuations at primes dividing $d$. The remaining conditions through $Z$ forbid at most two classes at each other prime, namely $2 epsilon$ for $T$, and possibly $-2 epsilon$ for $O$. All restrictions at two and three have already been included. The unconditioned model mass of the cell satisfies
#eq(25)[$ M_0=nu_(0)(C) gg X/(Q L ph(M)(log Z)^2)
 =X exp(-o(sqrt(L))). $]
Indeed at least one initial reduced class is possible, and the other local densities are at least $1-2/(l-1)$ at $l>=5$.
#pagebreak()
== Precision of the sieve expansion

Take the number of forbidden hits at primes through $Z$ outside $M$ and use inclusion-exclusion through an even order
#eq(26)[$ K=2 floor(sqrt(L/(log L))). $]
The absolute error of this polynomial is bounded by the sum of the products of hit indicators over all subsets of size $K+1$. In the untwisted residue model its expectation in each initial class is at most
#eq(27)[$ (C_0 log L)^(K+1)/(K+1)! <=exp(-c_3 sqrt(L log L)), $]
by the reciprocal sum over the primes. The same upper bound up to a factor two holds with the exceptional density (11). This upper polynomial for the error also transfers to the actual primes by (14).

Here are the details of the transfer. A subset in the low sieve gives a squarefree modulus at most $Z^(K+1)=X^(o(1))$, and at most $2^(K+1)$ class choices. Outside the low part, the expansion of $P$ uses moduli through $X^(1/10)$ by (19). To expand $A$ use the squarefree divisors of the product of omitted primes, which divides $r<=exp(O(sqrt(L)))$. These three prime ranges are disjoint. The modulus $q$ has no prime factor above $Z$. A factor of $q$ or $M$ overlapping the low part causes at most $2^(omega(q M))$ choices of the low divisor for a given final modulus. The possible initial classes and values of the residue in $f$ cost at most $M q$ choices.

In particular all final moduli are at most $X^(1/10+o(1))$. At any one modulus the total coefficient size is $exp(o(sqrt(L)))$ by (18), (26), and $M q=exp(o(sqrt(L)))$. We may therefore apply (14) to the truncated sums, with or without $h$, and to the low-sieve error majorant alone. Nonunit classes are empty on both sides.

On the prime side the error from truncation is bounded using $0<=h<=1+O(rho)$, valid before imposing the low conditions. In the model first average $h$ conditionally as on page 6. The low-sieve error can then be bounded by (27) without any pointwise bound on $h$ in the model. This proves (24).
#pagebreak()
= An exact real correction

In $C$ the conditional law of the residue variables under $nu_0$ is a product over primes, since all conditions on a record are local. At each prime $l<=Q$ choose a real orthonormal basis of functions of the residue, nested in the exponent. Start with the constant and extend to each higher power $l^j<=Q$. A new basis function at that power has supremum at most $l^(j/2)$ because every allowed residue has conditional probability at least $l^(-j)$, by conditioning the uniform reduced classes on an allowed set of first digits or a fixed valuation. In the latter case the admissible partial lifts are uniform at every precision.

Extend basis functions by zero on inadmissible residues. Take the distinct tensor products of these functions needed for all residue spaces through $Q$. Each is attached to a modulus at most $Q$, and there are at most $sum_(q<=Q) q$ of them. Tensor again with a real orthonormal basis of $1,y,y^2$ for the normalized time measure on the interval. The coefficients in the variable $y$ of these three polynomials are bounded absolutely, since the density in $y$ is bounded above and below by positive constants. Denote the vector of basis functions by $Phi$. Thus
#eq(28)[$ "dim" Phi ll Q^2, quad norm(Phi)_infinity ll sqrt(Q), quad
 1/M_0 integral_C Phi Phi^("T") dif nu_0=I. $]

On actual primes form
#eq(29)[$ G=1/M_0 sum_(p in C)h(p)Phi(p)Phi(p)^("T"),
 quad b=1/M_0 sum_(p in C)(1-h(p))Phi(p). $]
By (24), (25) and (28), in operator and Euclidean norms respectively,
#eq(30)[$ norm(G-1/M_0 integral_C Phi Phi^("T") dif nu)+norm(b)
 ll exp(-c_4 sqrt(L)). $]
Products of two basis functions use the least common multiple of two moduli through $Q$. It is at most $Q^2$ and all its prime divisors are at most $Z$. Their degree in $y$ is at most four. The entrywise losses and dimension factors are $exp(o(sqrt(L)))$.

By (12) the least eigenvalue of the model matrix is at least $exp(-o(sqrt(L)))$. Consequently $G$ is invertible for large $X$, uniformly over the cells.
#pagebreak()
Set $v=G^(-1)b$. By (28) and (30),
#eq(31)[$ sup_(p in C) abs(Phi(p)^("T") v) ll exp(-c_5 sqrt(L)). $]
Define $w(p)=h(p)(1+Phi(p)^("T") v)$ in this cell, repeating the construction independently on all the other cells in $U$. Keep $w=1$ outside $U$. We have identically
#eq(32)[$ sum_(p in C)(w(p)-1)Phi(p)=M_0(G v-b)=0. $]
This is exact equality on the finite prime population. By the span property of (28) it gives (6), since $log p$ is affine in $y(p)$ on the interval. Equations (20), (23) and (31) give (4) and (5). This proves Theorem 1. #endproof

= Consequences for lower bounds

Let $E$ be the actual twin endpoints in this dyad. On $U$ allow a function $F$ to be a linear combination, separately in each cell, of functions of $p$ modulo $q<=Q$ multiplied by polynomials of degree at most two in $log p$. Off $U$ leave $F$ arbitrary. If $F$ is real and $F(p)<=ind_(p in E)$ on the genuine primes, then
#eq(33)[$ sum_p F(p)=sum_p w(p) F(p)<=0. $]
The same conclusion holds with $V$ in place of $E$. Thus a pointwise lower bound in this function space cannot give a positive total, even if one needs the inequality only at primes.

There is also a quantitative statement without a one-sided inequality. On $U$ let $F$ use moduli through $sqrt(Q)$ and degree at most one, allowing complex coefficients. Then $abs(F)^2$ on $U$, extended by zero elsewhere, belongs to the larger space. Hence
#eq(34)[$ sum_(p in V) abs(F(p))^2
 =sum_(p in U∖V)(w(p)-1)abs(F(p))^2
 <=C rho sum_(p in U∖V) abs(F(p))^2. $]
The order $rho$ is attained up to constants by $F=1$ on $U$ according to (7).
#pagebreak()
== The contribution of genuine composite mates

*Theorem 2.* For all complex $F$ in the full space on page 10, including moduli through $Q$ and degree two, we have uniformly
#eq(35)[$ rho sum_(p in U) abs(F(p))^2 ll sum_(p in V∖E) abs(F(p))^2
 <=sum_(p in V) abs(F(p))^2 ll rho sum_(p in U) abs(F(p))^2. $]

*Proof.* Work in each cell separately. In (24) the estimates for $g=1,h$ apply to all matrix entries, hence to $abs(F)^2$ with error $O(exp(-c_6 sqrt(L)))$ times its total mass in the cell on $U$, by (12) and (28)–(30). Since $h$ vanishes on $V$ and is bounded above by $1+O(rho)$, the upper estimate follows.

Put $S=sum_j n_j$ and $J=sum_(Y<l<=Y^2) ind_(l divides T)$ over primes. On $U$ we have
#eq(36)[$ g=delta/2 A P (1-S) J<=ind_(V∖E). $]
Indeed $J<=2/delta$ and a positive term requires no hit through $Y$ but a proper factor through $Y^2$. In the model, $EE_0 J=log 2+o(1)$. Also by independence,
#eq(37)[$ (EE_0 S P)/theta=sum_j (EE_0 n_j P_(j)(n_j))/(EE_0 P_(j)(n_j)) < 1/2. $]
In detail, the means of $n_j$ are at most $log 2+o(1)$ and the zero probabilities are at least $1/2-o(1)$, uniformly. By (17) and the tail argument of (21) with $EE_0 n_j 6^(n_j) ll 1$, the sum is at most
#eq(38)[$ (8 log 2)/(exp(4)-1)+O(2^(-4/delta))+o(1), $]
which suffices on choosing $delta$ small.

The model mean of $g$ conditional on time and the low coordinates is therefore $gg rho$. Indeed $P,S,J$ use no exceptional primes, since $r<Y$. If $r$ has a prime above $Z$, its character averages to zero conditional on the low coordinates, and imposing $A$ loses at most $2 sum_(l divides r,l>Z)1/(l-1)=o(1)$ in this conditional law. Otherwise $A=1$.

Apply the transfer argument of (24) with the model mean for this new polynomial. The added factors increase support by at most $X^(3delta)$ and multiplicity by $O(L)$ per modulus, since in $S P$ the added prime can be either new or already present, and the prime from $J$ is determined. The low-sieve error costs at most another $O_delta(L)$ on actual inputs. The model conditional mean of $abs(g)$ is $O_delta(rho)$ by bounding $abs(1-S)$ by $1+S$ and using (37). Hence, using (12) and (28) as above,
#eq(39)[$ sum_(p in C) g(p)abs(F(p))^2 gg rho sum_(p in C) abs(F(p))^2. $]
Sum (39) over cells and apply (36). #endproof
#pagebreak()
== Products of many observations

The exact correction admits a useful strengthening. Put $k=floor((log L)^2)$. There is one choice of weights satisfying (4)–(6) that also preserves the sum of every product of at most $k$ functions from the space on page 10. On $U$ this allows, for example, simultaneous residue conditions at $k$ different moduli through $Q$, and a logarithmic factor for each observation.

To see this, repeat the construction of the basis with all moduli through $Q^k$ having no prime divisor above $Z$, and use time polynomials of degree through $2k$. Indeed the product of $k$ original observations can be expanded into a sum of such functions. The least common multiple of the individual moduli cannot have a new prime divisor.

We verify the error budgets because the exponent now grows. The modulus of any product of basis functions used in (30) is at most
$ Q^(2k) <= exp(2 sqrt(L)/(log L))=exp(o(sqrt(L))). $
Consequently the residue dimensions, basis bounds, class expansion and divisor multiplicities on pages 8–9 still cost $exp(o(sqrt(L)))$. The independence required for centering continues to hold.

For the time functions take the shifted Legendre basis normalized for Lebesgue measure on $[0,1]$. Explicitly the polynomial of index $j$ is
$ sqrt(2j+1) sum_(i=0)^j (-1)^(j-i) binom(j,i) binom(j+i,i) y^i. $
Orthogonality follows from the Rodrigues formula. The coefficient sum in absolute value is $exp(O(j+1))$, so bounds on products and their total variations in (14) cost $exp(O(k))$. The conditional time density under $nu_0$ in the variable $y$ stays between absolute positive constants on every interval. Hence the identity matrix in (28) is replaced by a matrix whose eigenvalues stay between absolute positive constants, independently of the degree.

The error in (30) therefore remains exponentially small in $sqrt(L)$, and the inversion in (31)–(32) works unchanged. This proves the asserted matching with the larger basis. The degree restriction on the logarithms is retained. The statement does not cover arbitrary functions of the individual prime values.
#pagebreak()
== Why the arithmetic of the weights matters

Suppose the same identities hold with rational weights. Taking the first logarithmic moment and summing the cells gives
#eq(40)[$ sum_p (w(p)-1) log p=0. $]
Clearing denominators and exponentiating shows $w(p)=1$ at every prime by unique factorization. More generally the same conclusion holds for algebraic weights by Baker's theorem [4], since logarithms of distinct primes are linearly independent over the rationals. Thus the exact statement of Theorem 1 genuinely needs the freedom to use real coefficients.

One can see the distinction even in a single cell. Apply (40) in the cell using $j=1$ and $q=1$ in (6). Since $V$ is nonempty for large $X$ by (7), at least one nonalgebraic coefficient is unavoidable.

There is a difference between exact and approximate logarithmic preservation. Keep only (4) and the equations of (6) with $j=0$. These define a nonempty rational affine space. Its rational points are dense by row reduction. Since the weights on $U∖V$ in (31)–(32) have strict slack in (5) after increasing $C$, a rational choice can preserve all ordinary counts exactly and miss all the logarithmic equations by arbitrarily little, for each fixed $X$.

== Location of the lost information

When $T$ has a prime factor through $Z$ there is no freedom used in our construction. In particular it preserves every sum supported on a factor from bands below $Z$ on the mate side. For each fixed $theta<1/2$, $exp(L^theta)<Z$ eventually. This includes the properly oriented marked products in [5] and [6]. A mark in $O$ can reveal different information if its complementary factor is also retained. The record on page 1 does not include that complementary factor.

The deleted set contains composite mates as well as any prime mates. The conclusion is about what can follow from a pointwise linear lower bound in the space on page 10. In particular, a proof using the exact unweighted indicator of primes need not respect the change of measure. The construction gives no implication that the actual twin endpoints are absent.

Arithmetic rigidity prevents deleting an existing twin endpoint with rational weights. It cannot force one to exist.
#pagebreak()
#heading(level:1,numbering:none)[References]

\[1\] K. Ford. #refu("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes. Fundamental lemma, the upper and lower sieve and Bombieri–Vinogradov.

\[2\] H. L. Montgomery and R. C. Vaughan. #refu("https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf","Multiplicative Number Theory I. Classical Theory"). Cambridge University Press, Chapter 11, in particular Corollaries 11.10 and 11.15 and Theorem 11.16.

\[3\] A. Sedunova. #refu("https://www.numdam.org/item/10.5802/jtnb.1098.pdf","A logarithmic improvement in the Bombieri–Vinogradov theorem"). _Journal de Théorie des Nombres de Bordeaux_, Proposition 1.3. We only use the primitive character mean value estimate.

\[4\] A. Baker. _Transcendental Number Theory._ Cambridge University Press, 1975, Theorem 2.1. This input is used only for the observation about algebraic coefficients on page 13.

\[5\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/39-random-descent.pdf","The first steps of a random descent to twin primes"). Working paper 39, equations (8)–(10).

\[6\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/40-branch-avoidance.pdf","Avoiding small primes along every branch of the descent"). Working paper 40, equations (14)–(16).

#heading(level:1,numbering:none)[Scope of the inputs]

Theorem 1 uses the classical prime estimates in [1]–[3]. No conjecture on a zero-free half-plane is imposed. The possible exceptional term is kept throughout the comparison, and the lower bound for its density is needed only to invert the moment matrix. References [5] and [6] describe the motivating prime factorizations. Their conditional comparison estimates are not hypotheses of this paper.