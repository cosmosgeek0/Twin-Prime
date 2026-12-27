#set document(title:"The first steps of a random descent to twin primes",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 39 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[The first steps of a random descent to twin primes]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* Starting at a prime, follow a prime factor of its neighbor with probability proportional to logarithmic mass. Stop at a twin endpoint. Assuming the marked comparison of Hughes, we evaluate the contribution from paths of positive length uniformly in a complex neighborhood of zero. At small negative arguments that contribution is strictly negative on every sufficiently large dyadic interval. We prove a local law at positive depths and show that the signed average hides cancellation between two contributions whose rescaled means both diverge.

= The walk

Unless specified otherwise prime variables are at least five. Write $chi(p)=1$ for $p equiv 1$ modulo six and $chi(p)=-1$ for $p equiv 5$. Set
#eq(1)[$ T(p)=p-2 chi(p), quad calT=\{p:T(p) " is prime"\}. $]
The set $calT$ contains both endpoints of each twin pair from $(5,7)$ onward. A prime in this set will be called terminal. At $p in calT$ stop. Otherwise choose a prime $q$ dividing $T(p)$ with probability
#eq(2)[$ (nu_q(T(p)) log q)/(log T(p)), $]
and continue from $q$. Here $nu_q$ is the exponent of $q$. Each child is at most $(p+2)/5<p$, so the number $D$ of steps until stopping is finite.

For $x=e^u$, $u>=a:=log(5/2)$, put
#eq(3)[$ F_(z)(p)=EE_p z^D, quad B_(z)(u)=1/x sum_(x<p<=2x)(log p) F_(z)(p). $]
Use $0^0=1$. In particular $B_0$ counts terminal starting primes with weight $(log p)/x$, while $B_(1)(u)$ tends to one. The positive-length contribution is exactly $B_z-B_0$.
#pagebreak()
= The boundary formula

Throughout we assume only the marked prime estimate (10) below in addition to standard sieve results and the prime number theorem. The estimate comes from Hughes [1, Theorem 12], a preprint. We do not independently verify that estimate here.

*Theorem 1.* There exist $delta>0$ and a function $G$ holomorphic on a neighborhood of $abs(z)<=delta$ such that, uniformly for $abs(z)<=delta$,
#eq(4)[$ u^(1-z)(B_(z)(u)-B_(0)(u))
 =z sum_(q<=x, q in calT) c_q (log q)^(-z)
 +z^2 G(z)+O(abs(z) u^(-delta)), $]
where $c_q=(q log q)/(q-1)^2$. In particular the mean weight of paths of length exactly one satisfies
#eq(5)[$ u thin [z]B_(z)(u)=sum_(q<=x,q in calT)c_q+O(u^(-delta)). $]
Here $[z]$ extracts the linear coefficient. For some absolute $c_(star)>0$ and every sufficiently small fixed $t>0$,
#eq(6)[$ B_(-t)(u)-B_(0)(u)<= -c_(star) t u^(-1-t) $]
for all sufficiently large $u$.

The distinction between $B_0$ and $B_z-B_0$ matters. Even a single terminal pair already contributes a persistent term to (5). If $calT$ is finite, then for small $t>0$ we obtain
#eq(7)[$ B_(-t)(u) ∼ -c(t)u^(-1-t),
 quad c(t)=t sum_(q in calT)c_q+O(t^2)>0. $]
If one could force $B_(-t)(u)>=0$ for arbitrarily large $u$ at such a fixed $t$, (6) would give $gg_t x/(log x)^(2+t)$ twin pairs with at least one endpoint in the dyad. This is stronger than infinitude. We prove the sign in (6) for the contribution from positive depths only.

The argument works with both shifts simultaneously. No lower bound for the density of twin primes is assumed.
#pagebreak()
= The marked estimate and the renewal equation

Fix $theta=0.06$, $kappa=0.02$ and use bands of primes
#eq(8)[$ calP_i=(exp(v_i), exp(2v_i)], quad
 v_i=16^(i-1)u^kappa, quad 2v_i<=u^theta. $]
For a set $J$ of $K$ indices let $calA_(J)$ consist of products of one prime from each selected band. Let $Lambda$ be the von Mangoldt function and put
#eq(9)[$ Lambda_w(n)=product_(l<=w) l/(l-1) ind_(l ∤ n) $]
over all primes, including two and three. We use the following special case of [1, §2 and Theorem 12]. For some fixed $K$ and sufficiently large fixed $B>=10$, with $w=u^B$, for either $nu=plus.minus 2$,
#eq(10)[$ sum_(h>=1) abs(sum_(b in calA_(J), x<b h-nu<=2x)
 (Lambda-Lambda_w)(b h-nu)) ll x u^(-6), $]
uniformly in $J$. Here the band ratio in [1] is two, the prime mask is identically one and the saving exponent six is fixed before choosing $K,B$.

== Reduction to one estimate

For $abs(z)<=1$ define
#eq(11)[$ I_(z)(u)=integral_a^u B_(z)(v) dif v,
 quad K_z=sum_q (c_q-(log q)/q) F_(z)(q). $]
The series converges absolutely and uniformly, since $abs(F_(z)(q))<=1$. The cutoff $a$ in (3) gives the exact identity
#eq(12)[$ I_(z)(u)=sum_(q<=x) (log q)/q F_(z)(q)
 +sum_(x<q<=2x)(2/q-1/x)(log q) F_(z)(q). $]
Indeed the integration window for $q$ runs from $log(q/2)$ to $log q$, truncated at $u$.

*Proposition 2.* For some $c>0$, writing $sigma=abs(z)<=1$, we have uniformly
#eq(13)[$ B_(z)(u)=B_(0)(u)+z/u (I_(z)(u)+K_z)+R_(z)(u),
 quad R_(z)(u) ll sigma u^(sigma-1-c). $]
#pagebreak()
= Estimation of the one-step sum

We first allow a constant depending on the observed range. Take $U$ large and put
#eq(14)[$ H=1+sup_(a<=v<=U,0<=s<=1) v^(1-s) B_(s)(v). $]
This is finite for fixed $U$. All estimates up to the absorption step hold for sufficiently large $u<=U$ with constants independent of $U$.

For $Q=q^j$, $j>=1$, write $b_(z)(Q)=(log q) F_(z)(q)$. All occurrences of a prime factor are counted by summing over its positive powers. The walk gives
#eq(15)[$ M_z=1/x sum_(x<p<=2x, p ∉ calT) sum_(Q divides T(p)) b_(z)(Q),
 quad B_z-B_0=z M_z+O(sigma/x). $]
Indeed replacing $(log p)/(log T(p))$ by one costs $O(1/(x u))$ relatively in the absolute majorant. Put $Y=x exp(-2u^(1/10))$. We use two bounds
#eq(16)[$ sum_(Q<=x) (b_(sigma)(Q))/Q ll H u^sigma log u, $]
#eq(17)[$ sum_(Q<=Y) (b_(sigma)(Q))/(Q log((3x)/Q)) ll H u^(sigma-1) log u. $]

For first powers use intervals $(e^v,2e^v]$ with $v$ increasing in steps of $log 2$. The reciprocal sum in each is at most $H v^(sigma-1)$. This proves (16), since $v^sigma<=u^sigma$ in these intervals up to an absolute factor. For (17) split at $v=u/2$. Below that value use (16) and above it sum the reciprocals of $u-v$, at cost $O(log u)$.

For repeated powers the reciprocal sum without $F$ $sum_q sum_(j>=2) (log q)/q^j$ converges. Its tail with $q^j>D$ is $O(D^(-1/2)(log(2D))^2)$ by integral comparison for $j<=2log(2D)$ and a geometric series afterwards. Splitting at $sqrt(x)$ proves both bounds for these terms too.
#pagebreak()
== Marking the complementary factor

For $Q<=Y$ write $T(p)=Q m$. Such terms never occur for a terminal parent, because its prime mate is larger than $Y$. Call $m$ marked if it has prime factors in at least $K$ bands of (8). Let $J$ be its first $K$ occupied bands. With $omega_(i)(d)$ the number of distinct prime factors in band $i$, put
#eq(18)[$ rho_(J)(d)=product_(i<max J,i ∉ J) ind_(omega_(i)(d)=0)
 product_(i in J) 1/(1+omega_(i)(d)). $]
Select one factor in each chosen band to make $b in calA_(J)$. Apart from repetitions, summing $rho_(J)(m/b)$ over the choices gives one. More precisely, summing over every $J$ and $b divides m$ gives zero for an unmarked $m$, at most one otherwise, and one for a marked $m$ without repeated band factors. This is the first-occupation identity of [1, Lemma 14].

In the part $Q<=Y$ of (15) we may weight each prime by $(log p)/u$ with absolute error $O(H u^(sigma-2)log u)$, by Brun–Titchmarsh in the classes $±2$ modulo $Q$ and (17). We claim that on the marked part we may then replace the prime weight $Lambda'(p)=(log p) ind_(p " prime")$ by (9) with negligible error.

For each sign $nu=±2$ insert (18) and set $h=(Q m)/b$. The coefficient of the inner sum in (10), before normalization by $x u$, is
#eq(19)[$ ind_(gcdop(h,6)=1) sum_(Q divides h,Q<=Y) b_(z)(Q) rho_(J)(h/Q). $]
Its absolute value is at most $log h$. The two signs together leave one candidate per translated integer coprime to six, since the other sign gives a multiple of three. This also holds for the model in the sense that only the proper sign can survive. Wrong-sign exceptions for $Lambda$ are powers of three. All higher prime powers together cost $O(x^(-1/2+o(1)))$ after normalization. Repeated band factors on either side cost $O(u^3 exp(-u^kappa))$ by counting multiples of their squares. There are $O((log u)^K)$ choices of $J$. Thus the comparison costs $O(u^(-5))$.
#pagebreak()
== Missing bands

There are $(0.04 log u)/(log 16)+O(1)$ bands. An unmarked $m$ avoids all primes of a union $calP$ of all but at most $K-1$ bands. There are $O((log u)^K)$ possible unions. For each, Mertens' theorem gives
#eq(20)[$ sum_(l in calP) 1/l=0.01 log u+O_K(1). $]
Indeed the mass per band is $log 2+O(1/v_i)$ and the errors sum to a bounded quantity.

Fix $Q<=Y$ and put $M=(3x)/Q$. Sieve $m<=M$ for primality of $Q m plus.minus 2$ at primes from five through $M^(1/20)$, excluding also zero at primes in $calP$. These additional primes all lie below $M^(1/20)$. For $l != q$ the excluded translated class differs from zero, and the exceptional prime $q$ costs at most a bounded factor in the product. The ordinary dimension-two upper sieve [2, Theorem 2.4] gives, after summing over possible unions,
#eq(21)[$ ll M/(log M) u^(-0.01)(log u)^K $]
prime outputs in the required interval with unmarked cofactor. One may take sieve level $M^(1/4)$, with rounding costs bounded by the sum of $2^(omega(d))$ through that level. The prime outputs exceed the sifting bound.

For the model, bound $Lambda_w ll log u$ and sieve only the missing band primes. This gives the upper bound $O(M u^(-0.01)(log u)^(K+1))$ for model weight. Divide by $x u$, whereas for the genuine prime count divide by $x$ up to a constant. Using (16)–(17), both omissions together contribute
#eq(22)[$ O(H u^(sigma-1-0.01)(log u)^(K+2)). $]

== Model density

For each $Q<=Y$ and each sign restrict $m$ to the one class modulo six for which $Q m$ and $Q m plus.minus 2$ are both units. Each sign gives length $x/(6Q)$ in that class up to rounding. The two classes together cancel the model multiplier three at two and three.
#pagebreak()
For each prime $5<=l<=w$ other than $q$, the shift excludes exactly one residue for $m$. If $q<=w$ its exclusion is absent. Hence after reinstating the unmarked model terms the contribution from $Q<=Y$ to $M_z$ is
#eq(23)[$ 1/u sum_(Q<=Y) (b_(z)(Q))/Q (1+ind_(q<=w)/(q-1))
 +O(H u^(sigma-1-c)), $]
where we fix $c=1/200$. For the model evaluation truncate inclusion-exclusion at two adjacent orders near $2 ceil((log u)^2)$. The first omitted symmetric sum is bounded by the corresponding power of $O(log log w)$ divided by the factorial. The rounding errors total $exp(O((log u)^3))$ for each $Q$, negligible against $x/Q>=exp(2u^(1/10))$. This gives arbitrary inverse powers of $u$ in the relative model error. Equation (22) fits the error in (23).

The local correction can be extended to all $q$ since the extra reciprocal sum is $O((log w)/w)$. For each $q$ the complete geometric sum is
#eq(24)[$ (log q) q/(q-1) sum_(j>=1) q^(-j)=c_q. $]
The terms $q^j>Y$ with $j>=2$ in that sum are negligible by the tail bound on page 4. The first powers in $(Y,x]$ cost $O(H u^(sigma-1+1/10))$ before division by $u$, by the interval argument for (16). The boundary sum in (12) costs at most $O(H u^(sigma-1))$. This proves that the main term of (23) can be written as $(I_(z)(u)+K_z)/u$ within the displayed error.

= One more descent at the upper edge

It remains to bound the actual contribution $Q>Y$ in (15). Repeated powers cost $O(x^(-1/2+o(1)))$ by counting multiples. For a first power put
#eq(25)[$ p=d q+2 epsilon, quad 5<=d<=D_1:=3exp(2u^(1/10)), quad epsilon in \{-1,1\}. $]
The lower bound on $d$ uses the removal of the terminal parents at the outset. This is where the depth-zero term must be kept separate.
#pagebreak()
== Bounding the short cofactors

We use the upper sieve for two or three linear forms [2, Theorem 2.5]. For $j$ such forms in a variable through $N$ the bound used here is $O(N (log N)^(-j) u^(o(1)))$. All coefficients are $x^(O(1))$. The factors at primes dividing the leading coefficients or a nonzero determinant cost at most a fixed power of $log u$ by Mertens' theorem. Indeed split the prime divisors of their product at $u^2$. All required prime values are large. If a form is not primitive and its value is strictly larger than the common divisor, it cannot give a prime. An obstruction at a fixed small prime also leaves no solutions here.

If $q$ in (25) is terminal, sieve $q,q plus.minus 2,d q+2 epsilon$. The determinants do not vanish since $d>=5$. The bound for the contribution to $M_z$ is
#eq(26)[$ ll u^(-2+o(1)) sum_(d<=D_1) 1/d ll u^(-1.9+o(1)). $]
For a nonterminal $q$ unfold once more. For every positive power $l^j$ dividing $T(q)$ write $q=k l^j+2 eta$ with $eta=plus.minus 1$. Assign it weight in absolute value at most $(2 sigma (log l) F_(sigma)(l))/x$, since $(log q)/(log T(q))<=2$. Put $D_2=exp(u^(2/3))$.

When $k<=D_2$, the terms with $j>=2$ cost $x^(-1/2+o(1))$ by counting powers and using $D_1 D_2=x^(o(1))$. For $j=1$ sieve in $l$ the three forms
#eq(27)[$ l, quad k l+2 eta, quad d k l+2(d eta+epsilon). $]
Their determinants have absolute values $2,2 abs(d eta+epsilon),2k$, all positive. Enlarge the interval to $1<=l<=(4x)/(d k)$. The logarithm of the upper endpoint is comparable to $u$. Summing the resulting bound for $M_z$ gives
#eq(28)[$ ll u^(-2+o(1))(log D_1)(log D_2)=u^(-1-7/30+o(1)). $]
#pagebreak()
When $k>D_2$, fix $d$ and $l^j$ and sieve in $k$ the forms $k l^j+2 eta$ and $d k l^j+2(d eta+epsilon)$. The absolute determinant is $2l^j$. If the range is nonempty we may count through $(4x)/(d l^j)$, whose logarithm is at least $u^(2/3)$. By (16) these terms in $M_z$ contribute
#eq(29)[$ ll u^(-4/3+o(1)) (log D_1)
 sum_(l^j<=x) ((log l) F_(sigma)(l))/l^j
 ll H u^(sigma-1-7/30+o(1)). $]
This treats the multiplicities even when different powers of one prime fall into different ranges for $k$. Together (15), (23) and (26)–(29) give
#eq(30)[$ abs(R_(z)(u)) ll sigma H u^(sigma-1-c) quad (u<=U). $]

= Removing the provisional constant

Put $J_(z)(u)=I_(z)(u)+K_z$. Since $J_z'=B_z$ almost everywhere,
#eq(31)[$ (u^(-z) J_(z)(u))'=u^(-z)(B_(0)(u)+R_(z)(u)). $]
The functions on the left before differentiation are locally absolutely continuous. For real $0<sigma<=1$, integrate from a large constant $v_0$ to $u$. The terminal source satisfies $B_(0)(v) ll 1/v$ by the twin-prime upper sieve. In particular
$ sigma integral_(v_0)^u v^(-sigma) B_(0)(v) dif v ll 1 $
uniformly down to zero. The contribution of $R_sigma$ to $sigma u^(-sigma)J_(sigma)(u)$ is $O(H v_0^(-c))$ by (30). Returning to (13) gives
#eq(32)[$ u^(1-sigma) B_(sigma)(u) <= C_(v_0)+C' H v_0^(-c). $]
This includes $sigma=0$ by the terminal bound, and smaller $u$ by enlarging $C_(v_0)$. The constant $C'$ is independent of $v_0,U$. Choose $v_0$ so $C' v_0^(-c)<1/2$ and take the supremum. This bounds $H$ absolutely and proves Proposition 2.
#pagebreak()
= Proof of the boundary formula

Integrating (31) from $a$ and using (13) gives
#eq(33)[$ u^(1-z)(B_(z)(u)-B_(0)(u)) =
 z (a^(-z) K_z + integral_a^u v^(-z) (B_(0)(v)+R_(z)(v)) dif v)
 +u^(1-z) R_(z)(u). $]
Take $delta=c/8$. The final term is $O(abs(z)u^(-delta))$ for $abs(z)<=delta$. In the integral with $R_z$ extend the upper endpoint to infinity at this same cost. Indeed its absolute integrand is $O(abs(z) v^(-1-c+2abs(z)))$. Thus the extended integral is holomorphic for $abs(z)<c/2$ and vanishes at zero.

Each terminal prime $q<=x$ contributes to the integral with $B_0$ the quantity
#eq(34)[$ (log q) integral_(log(q/2))^(log q) e^(-v)v^(-z) dif v
 = (log q)^(1-z)/q + O((abs(z)(log q)^(-"Re" z))/q). $]
The sum of the analytic differences on the right converges normally near zero, by the bound $O(y/(log y)^2)$ for the number of terminal primes through $y$. For $abs(z)<=delta$ extending the differences beyond $x$ costs $O(abs(z) u^(-1+delta))$. The incomplete windows $x<q<=2x$ in (33) contribute $O(abs(z)u^(-1+delta))$ including the outside factor $z$.

It remains to replace the weights by $c_q$. Subtract from $a^(-z)K_z$ the convergent analytic series
$ sum_(q in calT) (c_q-(log q)/q) (log q)^(-z). $
The difference is zero at $z=0$, because $F_(0)(q)=ind_(q in calT)$. The tail of the correction past $x$ is exponentially small in $u$. This proves (4), the remaining analytic terms after the factor $z$ all vanishing at zero.

Equation (5) follows by dividing by $z$ and letting $z$ tend to zero. At $z=-t$ both 5 and 7 already supply a strictly negative term of order $t$, which dominates the bounded correction of order $t^2$. This proves (6) and, in the finite case, (7). #endproof
#pagebreak()
= The law at positive depths

*Theorem 3.* For $0<s<=1$ the limit $C(s)=lim_(u->infinity) u^(1-s)B_(s)(u)$ exists and is positive. Write $lambda=log u$. If $k$ is an integer with $s=k/lambda$ in a fixed compact subinterval of $(0,1]$, then uniformly
#eq(35)[$ [z^k]B_(z)(u) ∼ C(s) (lambda^k)/(u k!). $]
The factor after $C(s)$ is the Poisson probability of $k$ at mean $lambda$. In particular $C(1)=1$ by the prime number theorem.

*Proof.* For $abs(z)<=1$, $"Re" z>0$ and $abs(z)-"Re" z<c$, define
#eq(36)[$ C(z)=z (a^(-z)K_z+integral_a^infinity v^(-z)(B_(0)(v)+R_(z)(v)) dif v). $]
The integral converges uniformly on compact subsets of this region by Proposition 2 and the bound $B_(0)(v) ll 1/v$. This gives continuity there, including relative to the closed disk. Equation (33) proves the claimed limit on the positive real axis.

For positivity, suppose $C(s)=0$. Integrate (31) backwards from infinity and drop the nonnegative terminal term. This gives
#eq(37)[$ 0<K_s<=J_(s)(u) ll_s u^(s-c). $]
This is impossible for $0<s<c$. For $s>=c$, positivity at $s'$ with $s-c<s'<s$ implies $J_(s)(u)>=J_(s')(u) gg_(s') u^(s')$ by monotonicity, again a contradiction. Start below $c$ and take steps shorter than $c$ to reach any $s<=1$.

The positivity proof also works if one keeps just paths ending at any one fixed existing twin pair. Use the indicator of that final pair in (3), and the corresponding terminal source. All error estimates are dominated by those for $F_sigma$. The positive contribution to $K_s$ from the two fixed endpoints suffices in (37).
#pagebreak()
== Extracting the coefficients

On $z=s exp(i theta)$ take a fixed small arc about zero on which $"Re" z>s/2$ and $s-"Re" z<c/2$. By (33) and (36) there is $eta>0$, uniform on the specified compact interval of $s$, with
#eq(38)[$ B_(z)(u)=u^(z-1) C(z)+O(u^(s-1-eta)). $]
Indeed the terminal tail contributes $O(1/u)$ and the other tail costs $O(u^(s-1-c))$. Off the arc (33) bounds the absolute value by
#eq(39)[$ ll (log u)/u (1+u^("Re" z)+u^(s-c)). $]
This saves a fixed power of $u$ compared with $u^(s-1)$.

Apply the coefficient integral on that circle. In the main term the oscillation after factoring out $u^(s-1)$ is $exp(k(e^(i theta)-1-i theta))$. Its modulus is bounded by $exp(-c' k theta^2)$ for $abs(theta)<=pi$. Rescaling by $sqrt(k)$, continuity and Gaussian integration give the coefficient
$ (s^(-k) u^(s-1))/sqrt(2 pi k) (C(s)+o(1)). $
Stirling's formula proves (35). #endproof

== Why the lower edge is different

For real $0<s<delta$, let $u$ tend to infinity in (4). Then
#eq(40)[$ C(s)=s sum_(q in calT) c_q (log q)^(-s) +s^2 G(s). $]
The series converges by the upper sieve. For a finite terminal set this amplitude has a simple zero at the origin, even though it is strictly positive at every $s>0$ in its domain. In particular, (35) cannot be extrapolated to $k=0$.

The same reasoning for a finite collection of actual terminal labels gives a simple zero for its contribution, whether or not other labels exist. Thus the negative main term at a small negative argument already occurs on walks to known endpoints. The issue is the behavior of the entire prime population.
#pagebreak()
= Opposing signs in the actual prime population

Fix a small $0<t<delta$ as in (6). Give the primes of $(x,2x]$ probability proportional to $log p$ and write $EE_x$ for the expectation. Set
#eq(41)[$ W_x(p)=u F_(-t)(p) ind_(p ∉ calT). $]
By (4) and the twin upper sieve $EE_x W_x=O_t(1)$, since $sum_(q<=x,q in calT) c_q(log q)^t ll_t u^t$. If there are finitely many pairs then $EE_x W_x ∼ -c(t)u^(-t)$ by (7). Nevertheless the following holds.

*Theorem 4.* The expectations of $max(W_x,0)$ and $max(-W_x,0)$ both tend to infinity.

*Proof.* Fix a finite set $S$ of primes at least five. Put $X_l=ind_(l divides T(p))$, $rho_l=1/(l-1)$ and
#eq(42)[$ a_l=-t (l log l)/(l-1) F_(-t)(l). $]
By the prime number theorem in fixed progressions the $X_l$ converge jointly to independent Bernoulli variables of means $rho_l$. For every fixed pattern $i$ we claim
#eq(43)[$ EE_x[W_x bar.v X_l=i_l, l in S]
 =EE_x W_x+sum_(l in S) a_l(i_l-rho_l)+o(1). $]

Insert the pattern into (15). In (19) it depends only on $h$, since all selected primes eventually exceed $max S$. The absolute bounds for missing bands, repetitions and the short cofactor range are unchanged. After multiplying by $u$, the error in the model replacement is $O_S(u^(t-c))=o(1)$. In the model, add the fixed congruences to the progression count on page 7. This only changes its rounding bounds by a fixed factor.

Let $P_i$ be the limiting probability of the pattern. For $Q=q^j$ with $q ∉ S$ the extra factor is $P_i$. For $q in S$ it is $P_i i_q/rho_q$, since $Q$ already forces $X_q=1$. Summing all powers gives (43) by $c_q/rho_q=(q log q)/(q-1)$. Division by the actual probability $P_i+o(1)$ is valid since $P_i>0$ and the full signed mean is bounded.
#pagebreak()
Take $S=\{5\}$. The two conditional means differ in the limit by $a_5 != 0$. Therefore $EE_x abs(W_x) gg_t 1$ on every sufficiently large dyad. Using (41) and summing over disjoint dyads gives
#eq(44)[$ sum_(5<=l<=Y) abs(a_l)/l gg_t log log Y. $]
Indeed each dyad contributes at least a constant depending on $t$ times $1/log x$.

Let $N_l$ be independent Bernoulli variables with means $rho_l$. Conditional Jensen for $W_x-EE_x W_x$ applied to (43) gives
#eq(45)[$ 2 liminf_(x->infinity) EE_x abs(W_x)
 >= EE abs(sum_(l in S) a_l(N_l-rho_l)). $]
The right side is at least half the expected absolute value of the difference from an independent copy. Write $J_l$ for the indicator that the two copies differ at $l$. These indicators are independent with means $p_l=2rho_l(1-rho_l) asymp 1/l$. Conditional on them the nonzero signs are independent and fair.

Given the indicators, the first absolute moment of this signed sum is at least $1/sqrt(3)$ times its root mean square, by interpolation and the fourth moment bound for independent signs. Cauchy's inequality thus gives a lower bound up to an absolute factor of
#eq(46)[$ EE sqrt(sum_(l in S) a_l^2 J_l)
 >= EE ((sum_(l in S) abs(a_l) J_l)/sqrt(1+sum_(l in S) J_l))
 >= (sum_(l in S) abs(a_l) p_l)/sqrt(2+sum_(l in S) p_l). $]
The last inequality conditions on each $J_l=1$ in the numerator and uses convexity of the inverse square root. Take all primes from five through $Y$. By (44) and Mertens' theorem the last expression tends to infinity. We first took $x$ to infinity at fixed $Y$, so no uniform progression estimate is implicit here.

It follows that $EE_x abs(W_x)$ tends to infinity. The signed mean stays bounded, proving the theorem. #endproof
#pagebreak()
#heading(level:1,numbering:none)[What the signed law establishes]

There are three distinct quantities. Paths of length zero count actual terminal primes. The mean of $(-t)^D$ on paths of positive length, counted with their original weights, is strictly negative in the sense of (6). After averaging the paths at each starting prime and multiplying by $log x$, the positive and negative contributions both have divergent means by Theorem 4.

For example, under a hypothetical last twin pair, conditioning on $5 divides T(p)$ would give a limiting mean of $-(15/16)t log 5$ for $W_x$. Conditioning on $23 divides T(p)$ would give $(23 dot 21)/(22^2)t^2 log 23$, since $T(23)=25$. The opposite signs follow from (43). Their presence is consistent with an overall mean tending to zero from below.

#heading(level:2,numbering:none)[A single pair already gives cancellation]

Keep only walks ending at five or seven. Denote the resulting transform by $F_z^((5))$. By the argument on page 11, (13) still holds with this payoff. Its terminal source vanishes for $x>7$, and (7) holds with linear coefficient $c_5+c_7$. Equations (42)–(46) still apply since $F_(-t)^((5))(5)=1$. In particular both opposite contributions still diverge after rescaling.

For this same payoff, (31) gives $J_(-t)^((5))(u) -> 0$ since the weighted error is integrable and $t>0$. The incomplete interval in (12) is $O(B_(t)(u))=o(1)$. Combining (11) and (12) therefore gives the identity, in increasing prime order,
#eq(47)[$ sum_q c_q F_(-t)^((5))(q)=0, quad sum_q c_q abs(F_(-t)^((5))(q))=infinity, $]
where divergence follows from (44). This is the original arithmetic walk with a restriction only on its final label.

The signed calculation therefore isolates the part that still needs a lower bound. The contribution of positive depths has a determined sign, but the argument supplies no independent lower bound for the term $B_(0)(u)$. In particular the law does not prove that the twin primes are infinite.

#heading(level:1,numbering:none)[References]

\[1\] S. D. Hughes. #refu("https://arxiv.org/abs/2612.15815v1","Two-point Chowla and multiplicative functions at shifted primes"). Preprint, 2026. Theorem 12, the bands of §2 and Lemma 14. The marked estimate used here is displayed in (10).

\[2\] K. Ford. #refu("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes, Theorem 2.5 and the upper-bound sieve.

\[3\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/38-balanced-products.pdf","Prescribing terminal counts in balanced prime products"). Working paper 38. The additive comparison in §7 is the background for the marked calculation. The argument here weights each child by its logarithmic share and keeps the stopping contribution separate.