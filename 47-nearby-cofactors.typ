#set document(title:"Nearby cofactors in a prime determinant",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 47 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:18.4pt,weight:"bold")[Nearby cofactors in a prime determinant]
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
#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* We relate the twin count to the number of prime solutions of $b q-a p=2$ for two nearby choices of each cofactor. A last twin pair would force a positive proportion of large mixed differences under a specified sampling law. In either coordinate the change can replace a product of two primes by a nearby prime, keeping every other factor fixed. Every prime factor in the determinant comparison exceeds a fixed power of the scale. The comparison isolates a sufficient estimate for infinitude. We also identify a parity obstruction to a proof from boundedness alone.]]

= An implication of a last twin pair
Let $X$ tend to infinity, $L=log X$ and $I=(X,2X-2]$. Put
#eq(1)[$ Sg=2 product_(p>2)(1-1/(p-1)^2), quad
 T=sum_(x in I) Lambda'(x)Lambda'(x+2), $]
where $Lambda'(p)=log p$ at primes, and it is zero elsewhere. Our observable is the ordinary count
#eq(2)[$ N(a,b)=sum_(p,q " prime", a p in I, b q-a p=2) 1 . $]
For a function $G$ of two variables write
#eq(3)[$ Delta G=G(a,b)-G(a',b)-G(a,b')+G(a',b') . $]
In particular the change in $G$ that results from adding any function of $a$ alone or of $b$ alone disappears in (3).

Fix a sufficiently small constant $sigma>0$. Use only squarefree cofactors having all prime factors greater than $X^sigma$. Put $delta=X^(-sigma/4)$. We specify on the next page a collection of intervals and a probability measure on them.
#pagebreak()
== The sampling rule
Use the fixed numbers
#eq(4)[$ d=0.0001, quad c=0.4995, quad h=d/2 . $]
Partition $(c,1]$ into intervals of length $d$. For two such intervals with upper endpoints $r,s$, discard their product if
#eq(5)[$ max(r,s)<=0.514 quad "or" quad r+s<=1.0254 . $]
For each remaining product use the reflected intervals of exponents obtained by $t mapsto 1-t$. Intersect each with $[h,1-c]$, omitting empty intervals. To avoid overlaps assign endpoints consistently. This gives a finite union $calG$ of rectangles in the plane of $((log a)/L,(log b)/L)$.

For each one-dimensional interval of exponents $[u,v]$ used in $calG$, partition its integer range from $X^u$ to $X^v$ into consecutive cells with real endpoint ratios $1+delta$. Omit the last piece if it is shorter. Endpoints can be assigned by using intervals open on the left. For a cell $C$ put
#eq(6)[$ m_C=sum_(a in C)^* 1/a, quad nu_C(a)=1/(a m_C) $]
on its permitted integers. The star indicates the cofactor restrictions on page 1. Cells of zero mass are ignored. Let $calB$ be the collection of cell pairs $C,D$ belonging to the retained rectangles. Put
#eq(7)[$ Z_sigma=sum_((C,D) in calB) m_C m_D . $]
Choose a cell pair with probability $m_C m_D/Z_sigma$. Independently in each coordinate choose two members of its cell with the law (6). This is the first sampling rule.

All four combinations of cofactors satisfy
#eq(8)[$ a,b>=X^h, quad a b<=X^0.9748, quad min(a,b)<=X^0.4861 . $]
Indeed the lower prime exponents on a retained box have sum at least $1.0252$, and the larger one is at least $0.5139$. These inequalities leave fixed room in the estimates below.
#pagebreak()
== Two ways of changing a cofactor
For the second sampling rule retain the cell law in (7). In each chosen cell draw $a$ by (6), conditional on $a$ being composite. Let $p_1<p_2$ be the two largest prime factors of $a$. Keep $g=a/(p_1 p_2)$ and replace $a$ by
#eq(9)[$ a'=g r, quad r " prime", quad r>X^sigma, quad
 r " does not divide " g, quad g r in C . $]
Choose $r$ with probability proportional to $1/r$ under these restrictions. Do this independently for $b$ in its cell. In particular both choices have relative change at most $delta$. We justify existence of the samples for all sufficiently large $X$ in Section 7.

*Theorem 1.* If there are only finitely many twin primes, then for every sufficiently small fixed $sigma$ there is a constant $kappa_sigma>0$ such that, for all sufficiently large $X$, under either sampling rule,
#eq(10)[$ Prob(abs(Delta N)>= kappa_sigma X/(a b L^2))>= kappa_sigma . $]
The constant may be decreased to work for both rules. We also obtain (10) on any sequence on which $abs(T/(Sg X)-1)$ stays bounded away from zero, taking $sigma$ sufficiently small in terms of that bound.

A consequence for infinitude is as follows. Suppose that on an unbounded sequence the normalized difference $a b L^2 Delta N/X$ tends to zero in probability for one rule and every sufficiently small fixed $sigma$. Then $T/(Sg X)$ tends to one on that sequence. Indeed any contrary subsequence would satisfy the second statement of Theorem 1. This condition would prove more than the existence of a pair above every cutoff.

There are no von Mangoldt weights in (10). The primes being counted must lie on the actual equation in (2), and the change in a cofactor also changes the prime ranges. Since $X/(a b)>=X^0.0252$, the scale on the right of the comparison inside (10) grows by a power up to logarithms.

#pagebreak()
= A signed cofactor identity
Fix a smooth real function $f$ equal to one on $[0,h]$, taking values in $[0,1]$ and vanishing on $[d,infinity)$. Put $w=X^sigma$, where $sigma$ is fixed while $X$ tends to infinity. Write
#eq(11)[$ R(n)=mu^2(n) ind_(P^-(n)>w), quad
 F(n)=R(n) sum_(e divides n) mu(e) f((log e)/L). $]
Here $P^-$ denotes the least prime factor, with $P^-(1)=infinity$. Thus $F(1)=1$ and $F(a)=0$ for $1<a<=X^h$. All nonzero values on integers through $2X$ are bounded by $2^(2/sigma)$.

Let $J(U,V)=sum_(x in I)U(x)V(x+2)$, so $T=J(Lambda',Lambda')$. Define
#eq(12)[$ M_t(n)=F(n) sum_(p divides n,p>X^t) log p, quad
 A_t=M_t-Lambda' . $]
Here and below letters $p,q$ in such sums denote primes. For $c<=t<1$ and $n$ in either input range, $M_t$ equals $log n$ on primes. On squarefree composites $A_t$ is the sum of $F(a)log p$ over $n=a p$ with $a>1$ and $p>X^t$. The condition $p>X^d$ ensures that $p$ cannot enter the divisor sum (11). Each eligible representation counts separately.

We write $E$ for an error bounded by
#eq(13)[$ O_B(sigma^B)+o_sigma(1) quad "for every fixed" B>0 . $]
Here $o_sigma(1)$ tends to zero with $X$ at each fixed $sigma$. Values of $E$ may vary from line to line. We take $X$ to infinity first and then $sigma$ to zero. Fixed powers of $1/sigma$ may multiply $E$ without changing its meaning.

*Proposition 2.* With the restrictions in Section 1,
#eq(14)[$ J(A_c,A_c)/(Sg X)= T/(Sg X)-1+E . $]
In Section 4 we show how to delete whole boxes of the two distinguished primes from the left side, including all boxes in (5).
#pagebreak()
== Two reciprocal sums
Let $V(w)=product_(p<=w)(1-1/p)$ and write a star for squarefree integers rough through $w$. The two sums controlling (12) are
#eq(15)[$ B_0=sum_e^* mu(e)/e f((log e)/L)=E, $]
#eq(16)[$ B_1=-sum_e^* mu(e)/e (log e)/L f((log e)/L)
 =exp(gamma)sigma+E . $]
We give a proof which also supplies the local calculation in Section 6.

On the positive real line put $lambda(dif t)=ind_(t>sigma) dif t/t$. Use the convolution exponentials
#eq(17)[$ B_+=sum_(j>=0) lambda^(ast j)/(j!), quad
 B_-=sum_(j>=0) (-1)^j lambda^(ast j)/(j!) . $]
The zeroth term is the unit mass $delta_0$ at zero. Both series are locally finite since every new coordinate exceeds $sigma$. Thus $B_- ast B_+=delta_0$. On $[0,1]$ the mass of $B_+$ is at most $exp(integral_sigma^1 dif t/t)=1/sigma$. The variation of $B_-$ is bounded by $B_+$.

At fixed $sigma$, prime reciprocal summation gives
#eq(18)[$ sum_e^* mu(e)/e G((log e)/L)
 =integral G(t) B_-(dif t) +o_sigma(1) $]
for continuous $G$ supported in $[0,1]$. Indeed order the primes in a product arbitrarily, sum independently and divide by the factorial of their number. Repetitions cost $o_sigma(1)$ since $sum_(p>w)1/p^2=o(1)$. Apply Mertens' theorem in each variable, or first check rectangles and approximate a continuous function. Omitting the signs gives the corresponding statement for $B_+$.

The cumulative mass $B_-([0,t])$ is $rho(t/sigma)$, where $rho$ is Dickman's function. For clarity we verify the normalization next.
#pagebreak()
== The density and its integral
Multiplication of the measure $B_-$ by its argument gives
#eq(19)[$ t B_-(dif t) =-((t lambda) ast B_-)(dif t) . $]
This follows by writing $t$ as the sum of the $j$ coordinates in each nonconstant term of (17). Thus its cumulative function is one through $sigma$ and its density for $t>sigma$ is
#eq(20)[$ -rho(t/sigma-1)/t, quad
 rho(u)=1 " for " 0<=u<=1, quad u rho'(u)=-rho(u-1) " for " u>1 . $]
The delay equation determines the function successively on unit intervals. Integrating gives
$ u rho(u)=integral_(u-1)^u rho(v) dif v quad (u>=1). $
A first zero is impossible by this identity, hence $rho$ is positive and nonincreasing. It follows that $rho(u)<=1/(floor(u)!)$.

For $s>0$ take the Laplace transform in (17) at scale $sigma=1$. Absolute convergence follows by integrating the unsigned exponential. This yields
#eq(21)[$ integral_0^infinity e^(-s u) rho(u) dif u
 =1/s exp(-integral_s^infinity e^(-v)/v dif v) . $]
The elementary expansion $integral_s^infinity e^(-v)/v dif v=-gamma-log s+o(1)$ at zero follows by integration by parts from $Gamma'(1)=-gamma$. Hence $integral_0^infinity rho(u) dif u=exp(gamma)$.

Since $f=1$ through $h$, the absolute value of $integral f dif B_-$ is bounded by $rho(h/sigma)$, using the unit atom and the negative density. Also
#eq(22)[$ -integral t f(t) B_-(dif t)
 =integral_sigma^infinity f(t) rho(t/sigma-1) dif t
 =sigma exp(gamma)+E . $]
The discarded tail is bounded by the factorial estimate. Equations (18)–(22) prove (15)–(16). We also have $L V(w) sim exp(-gamma)/sigma$ at fixed $sigma$.
#pagebreak()
= The arithmetic comparison
The number of nonsquarefree rough inputs is $O(X/w)$ by square counting and the cost is negligible even with fixed divisor powers by Cauchy. For an input $n$ in either of our intervals, $M_c$ has the expansion on rough squarefree integers
#eq(23)[$ sum_e^* mu(e) f((log e)/L)
 (ind_(e divides n) log(n/e) -
 sum_(w<p<=X^c) (log p) ind_(e p divides n)) . $]
To verify it, remove $log e$ from $log n$ first. The second sum then removes the other small prime factors. When $p divides e$, $e p$ cannot divide squarefree $n$. Restore the roughness by multiplying the displayed polynomial by the indicator of no prime through $w$.

For a polynomial in divisibilities by rough moduli use the reciprocal mean, replacing $ind_(m divides n)$ by $1/m$. At either input the mean of (23) is
#eq(24)[$ B_0 (log n-sum_(w<p<=X^c)(log p)/p) + L B_1 . $]
We used the literal product in (23). The sum of absolute coefficients divided by their moduli is $O(L/sigma)$ at fixed sufficiently small $sigma$, by (18) without signs. Multiplying (24) by $V(w)$ gives $1+E$ uniformly by (15) and (16).

For a prime interval $J_0$ in the partition of Section 1, let
#eq(25)[$ V_(J_0)(n)=F(n) sum_(p divides n,(log p)/L in J_0) log p . $]
On squarefree rough inputs its expansion uses just the terms $e p$ of (23) with positive outer sign and the new range on $p$. Its reciprocal mean times $V(w)$ is $E$, by (15). Its absolute version has the same upper bound as for (23). Both polynomials have coefficients bounded by $L$ times a fixed divisor power. This holds also when the logarithm of the input is separated from the coefficients.

#pagebreak()
== The sieve through a fixed power
Work with odd inputs, imposing parity exactly. Partition the odd primes through $w$ into the nonempty bands
$ (X^(sigma/2^(j+1)), X^(sigma/2^j)] quad (j>=0). $
If $N_j$ of the primes in the band divide the input, use the even Bonferroni polynomial $U_j$ through order
#eq(26)[$ k_j=2 floor(d/(16sigma))+2j, quad G_j=binom(N_j,k_j+1). $]
If $I_0$ is the indicator of avoiding these odd primes, put
#eq(27)[$ U=product_j U_j, quad G=sum_j G_j product_(i!=j) U_i,
 quad 0<=U-I_0<=G . $]
The inequality follows by telescoping and nonnegativity of every upper polynomial. Each term uses squarefree moduli of size at most
$ X^(sigma(4 floor(d/(16sigma))+5)) <= X^d $
for sufficiently small $sigma$. The coefficients are divisor-bounded, since the bands are disjoint. For instance a term of $G$ specifies its one excessive band.

Here are details on absolute errors with signed coefficients. For two arguments $x,x+2$ let $I_1,I_2$ indicate exact avoidance and use subscripts on $U,G$ for the corresponding arguments. Then
#eq(28)[$ 0<=U_1 U_2-I_1 I_2<=G_1 U_2+U_1 G_2 . $]
In the uniform residue model, condition on the individual divisibility indicators of the second argument at the odd primes. For the first argument the conditional probabilities are independently either zero or $1/(p-1)$. Their sum in each band is bounded absolutely by Mertens' theorem, and the probability of no hit in a band is bounded below absolutely. The same estimates apply to one input opposite a prime, where the probabilities are $1/(p-1)$.

In either case the conditional expectation of $G_j$ is at most $C^(k_j+1)/(k_j+1)!$ for some absolute $C$. The sum of these bounds over the bands is
#eq(29)[$ ll exp(-c_0 sigma^(-1) log(1/sigma)) $]
for some $c_0>0$.
#pagebreak()
Multiplying the band estimates shows that the conditional expectation of the gap in (27) is at most (29), up to a constant, times the conditional survival probability. For (28) first condition on the second input to treat $G_1 U_2$. Then condition on the first to bound the expectation of $I_1 U_2$ by a constant times that of $I_1 I_2$. The other term is symmetric. This verifies the same relative error at the pair level.

With parity included, the local factors for two arguments and for one opposite a prime are, respectively,
#eq(30)[$ 1/2 product_(2<p<=w)(1-2/p) sim Sg V(w)^2,
 quad product_(2<p<=w)(1-1/(p-1)) sim Sg V(w) . $]
Indeed the ratios to the powers of $V(w)$ are the partial products defining (1). The rough moduli are supported on primes above $w$. Hence the reciprocal sums of their absolute coefficients cost $O(L/sigma)$ on each side, and the factors $L V(w)$ cost $O(1/sigma)$. All such fixed powers of $1/sigma$ times (29) are absorbed by (13).

== The two progression estimates
In the comparison with a prime the combined moduli of (23) and (27) are at most
#eq(31)[$ X^(c+2d)=X^0.4997 . $]
Use the maximal Bombieri–Vinogradov theorem [2] for the residue $2$ or $-2$ on odd moduli. Proper prime powers cost $O(X^(1/2+o(1)))$ with the divisor weights. The logarithm of the input in (23) is handled by partial summation. To absorb a divisor power in the modulus coefficients, apply Cauchy to the unweighted absolute errors and the same errors times twice that divisor power. The latter sum is $O(X L^(O(1)))$ by the trivial progression bound and divisor moments. This gives arbitrary logarithmic savings. The totient denominator on a rough modulus $m$ may be replaced by $m$ with relative error $O(L/w)$ since $m$ has $O(L)$ prime factors above $w$.
#pagebreak()
For divisibility conditions on two translated integers use the following form of [3, (85)–(89)]. Suppose the two moduli have upper exponents $r',s'$ with
#eq(32)[$ 3/20+7/10(r'+s')+1/4 max(r',s') <1, $]
$ 7/8(r'+s')+1/8 max(r',s') <1 $
with fixed slack. For a subinterval $J_1$ of $I$ of length $T_1$ let $C_1(m,n)$ count integers $x in J_1$ with $m divides x,n divides x+2$. For any two divisor-bounded sequences supported in the stated ranges and each fixed $B>0$,
#eq(33)[$ abs(sum_(m,n) alpha_m beta_n (C_1(m,n)-
 T_1 ind_(gcdop(m,n) divides 2)/lcm(m,n))) ll_B X L^(-B) . $]
The absolute value is taken after summing. This covers the products in (28) separately. For odd moduli, subtract the count with first modulus doubled to restrict to odd inputs. This gives the parity factor $1/2$ without changing the exponent bounds.

For completeness, split off the exact common divisor, one or two. After division the shift is $2$ or $1$ and the two moduli are coprime. Smooth the interval endpoints on scale $X L^(-J)$ with $J$ large in terms of $B$. The cost in the actual count follows by Cauchy and ordinary divisor moments on the two arguments. The corresponding main term costs a fixed logarithmic power times the width. Write $M,N$ for dyadic modulus lengths, $Q=M N$, $R_0=max(M,N)$.

Apply Poisson summation on the simultaneous progression. The zero frequency gives (33). The others have phase $e(-j a overline(m)/n)$ on the divided moduli, where $a$ is the divided shift, $e(t)=exp(2pi i t)$ and the inverse is modulo $n$. By integration by parts truncate at $abs(j)<=X^eps Q/X$, for arbitrarily small fixed $eps>0$. Partial summation separates the smooth transform at cost $X^(O(eps)+o(1))$, since a scaled derivative in each of the three variables costs at most $O(X^eps L^J)$. For $abs(j) sm H$, Bettin–Chandee [4, Theorem 1] gives the bound
#eq(34)[$ ll X^(1+O(eps)+o(1))sqrt(H/Q)
 ((H Q)^(7/20)R_0^(1/4)+(H Q)^(3/8)(H R_0)^(1/8)) . $]
Here the reciprocal coefficients have product of norms $Q^(-1/2)X^(o(1))$, and the frequency norm costs $O(sqrt(H))$.
#pagebreak()
The additional factor $(1+abs(a) H/Q)^(1/2)$ in that theorem is bounded. Substituting the upper bound for $H$ gives the exponents in (32) up to $O(eps)+o(1)$. Take $eps$ below the fixed slack and sum the dyads. The same argument covers weights $log x$ and $log(x+2)$ by partial summation.

In applying (33), separate the parts through $w$ from the rough parts. For a common prime above $w$ the local condition is impossible. Dropping the coprimality constraint on the two rough parts costs at most
$ X L^(O(1)) sum_(p>w) 1/p^2=o_sigma(X). $
Indeed extend the two reciprocal sums to multiples of $p$ using the divisor bounds. The small-prime conditions are still evaluated jointly by (28)–(30).

== Proof of Proposition 2
For either orientation with a prime we obtain from (24), (30) and (31)
#eq(35)[$ J(M_c,Lambda'), J(Lambda',M_c)=Sg X (1+E) . $]
For both sides of type $M_c$, take $r'=s'=0.4997$ in (32). The conditions hold with slack. We get
#eq(36)[$ J(M_c,M_c)=Sg X(1+E) . $]
To justify these formulas for signed coefficients, replace the short-prime indicator by the upper polynomial and majorize the difference by the gap times the absolute coefficient envelope in (23). Apply the same progression estimates to these separated polynomials. Their main terms incur the errors of (29), with the absolute reciprocal costs following (30). The squarefree restriction can be removed before these steps by square counting. Expanding $A_c=M_c-Lambda'$ now proves (14). #endproof

Only (35) uses the distribution of primes in residue classes. We will next work past the modulus bound of (31) on both sides at once, using the integer progression count (33).

#pagebreak()
= Removing a region of the prime ranges
In the sum $J(A_c,A_c)$ there is a distinguished prime on each side. For a discarded pair of intervals in (5) the contribution is exactly $J(V_{J_1},V_{J_2})$ in the notation of (25). In fact a prime input has its own exponent above one and cannot be counted by a discarded interval. Any prime factor above $X$ in a composite input would leave cofactor less than two and is likewise impossible. The logarithmic weights in (25) retain all choices of the prime labels.

The combined modulus exponents including the two short divisor costs are at most
#eq(37)[$ r'=r+0.0002, quad s'=s+0.0002 . $]
In the first case of (5), both are at most $0.5142$. In the second case their sum is at most $1.0258$ and their maximum at most $0.5261$, since the smaller original upper endpoint is at least $0.4995$. The first quantity in (32) is at most $0.999585$ in the second case, and the other inequalities also have fixed slack. Consequently (25), (28) and (33) give
#eq(38)[$ J(V_{J_1},V_{J_2})/X=E . $]
There are only finitely many interval pairs. This deletion requires no estimate with a prime opposite a modulus above the square root.

Let $calR$ denote the remaining union of prime-exponent rectangles. With $t_j=(log j)/L$, (14) becomes
#eq(39)[$ 1/(Sg X) sum_(a,b>1) F(a) F(b)
 sum_((t_p,t_q) in calR)^* (log p)(log q)
 =T/(Sg X)-1+E . $]
In this equation the inner star requires primes with $a p in I$ and $b q=a p+2$. We may ignore the exceptional divisibilities $p divides a$ and $q divides b$ by the following direct bound. There are $O(X^(1-c))$ integers with a square factor above $X^(2c)$ coming from a prime above $X^c$. The number of representations and weights per pair costs at most $X^(o(1))$.
#pagebreak()
= Counting at fixed cofactors
Define on positive integers
#eq(40)[$ K(a,b)=(a b)/(Sg X) sum_(a p in I,b q=a p+2)^* (log p)(log q) , $]
with the star now requiring only the two primes. For permitted $a,b$ with $t_a,t_b<=0.502$ and $a b<=4X^0.975$,
#eq(41)[$ K(a,b) ll 1 . $]
Indeed $gcdop(a,b)>1$ gives no solutions since both are odd. Otherwise the solutions in integers have the form
$ p=p_0+b j, quad q=q_0+a j $
in an interval of length $X/(a b)+O(1)$. At any odd prime not dividing $a b$ the forbidden classes are distinct by the determinant two. The primes dividing $a b$ give a local multiplier $1+o_sigma(1)$ in total since they exceed $X^sigma$. The upper-bound sieve [6] through $X^0.001$ at level $X^0.01$ gives $O(X/(a b L^2))$ possibilities, since the rounding cost is at most $X^0.01 L^(O(1))$ and both output primes are larger than the sieve limit. This proves (41).

Within the determinant,
#eq(42)[$ 1-t_a<t_p<=1-t_a+(log 2)/L , $]
and similarly for $b,q$. Thus the prime-exponent restrictions in (39) can be replaced by $(t_a,t_b) in calG$ except in finitely many strips of width $O(1/L)$ in one exponent. In either version $a b<=4X^0.975$ and $t_a,t_b<=0.502$ for large $X$. Since $F$ vanishes on $1<a<=X^h$, we need only strips above exponent $h$ or meeting that endpoint. The reciprocal mass of permitted integers in each strip is $O_sigma(1/L)$ by the upper sieve on rough integers. Their full reciprocal mass is $O(1/sigma)$ by (17)–(18). Thus (41) and boundedness of $F$ at fixed $sigma$ give a total normalized error $o_sigma(1)$.
#pagebreak()
The same bound allows us to omit the last clipped cell of any interval. Consequently
#eq(43)[$ sum_((C,D) in calB) sum_(a in C,b in D)^*
 (F(a) F(b))/(a b) K(a,b)=T/(Sg X)-1+E . $]
The star in a sum over cofactors requires squarefree inputs with prime factors above $X^sigma$. The cofactor ranges are of fixed positive exponent even at the lower endpoint. All counted $p,q$ are prime and of polynomial size. In particular all prime factors of both inputs exceed $X^sigma$.

== Replacing the logarithms
Put
#eq(44)[$ K_0(a,b)=(a b L^2)/(Sg X) (1-t_a)(1-t_b) N(a,b) . $]
By (41)–(42) one has $K_0=K+O(1/L)$ in these ranges. In (43) this costs $o_sigma(1)$. On each cell pair the coefficient multiplying $N$ in (44) varies by a relative $O(delta)$. In view of (41), for four draws in those cells,
#eq(45)[$ Delta K=(a b L^2)/(Sg X) (1-t_a)(1-t_b) Delta N+O(delta+1/L). $]
No comparison between prime counts for individual progressions has been used to remove these logarithms.

The normalization in (7) satisfies
#eq(46)[$ 1 ll Z_sigma ll sigma^(-2) . $]
The upper bound was just proved. For the lower bound take the fixed cofactor exponent square with both coordinates in $(0.1,0.2]$, inside the retained region. Prime cofactors alone have reciprocal mass tending to $log 2$ there. The discarded boundaries have vanishing mass.

The main difficulty in using (43) is that the sign of $F$ varies within a cofactor interval. We next show that subtracting its average on each very short cell costs little in the whole sum.
#pagebreak()
= Local signed means
Let $C=(Y,Y(1+delta)]$ be a full cell and let $t=(log Y)/L$. Define the signed measure
#eq(47)[$ G_sigma=(f B_-) ast B_+ , $]
where $f$ multiplies the measure and (17) defines the two factors. Write $g_sigma$ for its density on the positive axis. We claim, uniformly over the full cells,
#eq(48)[$ sum_(a in C)^* F(a)/a = (log(1+delta))/L
 (g_sigma(t)+o_sigma(1)) . $]

Here are details of the moving-interval assertion. At fixed $sigma$ there are at most $ceil(2/sigma)$ prime factors. At length $j$ order them arbitrarily, divide by $j!$, and write $t_i=(log p_i)/L$. The weight is
#eq(49)[$ sum_(S subset.eq {1,dots,j}) (-1)^abs(S)
 f(sum_(i in S)t_i) . $]
Fix the first $j-1$ primes with product $m$. The last prime is in
$ (Y/m,(1+delta)Y/m] inter (X^sigma,infinity). $
Away from clipping, the length is at least $(Y/m)^(3/4)$ since $Y/m>=X^sigma$. By Huxley's short-interval prime number theorem [5, (1.1)] its reciprocal mass is
#eq(50)[$ (log(1+delta))/L (1/(t-t_m)+o_sigma(1)) . $]
Replacing its exponent in (49) by $t-t_m$ costs $o_sigma(1)$ in the coefficient. The same enclosing interval gives an upper bound $O_sigma(delta/L)$ in the clipped case. For large $X$ the length then exceeds a fixed power greater than $7/12$ of the left endpoint.

Ties among the first primes cost $o_sigma(1)$ in reciprocal mass before the last sum. Ties with the last prime cost $O_sigma(X^(-sigma))$ per fixed tuple, which is $o_sigma(delta/L)$. Thus the use of distinct primes is justified even in the short cells.
#pagebreak()
For the remaining variables use Mertens' theorem on the compact coordinate range $[sigma,1]$. The strips $abs(t-t_m-sigma)<=eta$ have reciprocal mass $O_sigma(eta)+o_sigma(1)$ uniformly in $t$ for fixed $eta>0$ when $j>=2$. Fix all but one prime to see this. Hence one may discard the clipping and then pass to the integral on the interior, letting $eta$ decrease last. Uniformity on the interior follows from approximation on a fixed fine mesh and uniform continuity away from the boundary. At $j=1$ no clipping occurs since $sigma<h$.

For each subset in (49) the integral is a convolution on the two sublists, with the selected list carrying $f$. The binomial number of choices divided by $j!$ leaves exactly the two factorials in (17). This proves (48). Equivalently, away from the unit atom the integral is the sum over $j$ of the simplex integrals of (49) against
$ 1/(j!) (dif t_1 dots dif t_(j-1))/(t_1 dots t_j), quad
 t_j=t-sum_(i<j)t_i . $

== The small size of the density
Since $B_- ast B_+=delta_0$, (47) has the identity
#eq(51)[$ G_sigma=delta_0+((f-1)B_-) ast B_+ . $]
The measure $(f-1)B_-$ is supported above $h$. Its density has absolute value at most $rho(h/sigma-1)/h$ by (20). With the mass estimate in Section 2,
#eq(52)[$ sup_(0<t<=1) abs(g_sigma(t)) <=
 1/(h sigma) rho(h/sigma-1) . $]
Summing (48) over the cells, whose total logarithmic width is at most $L$, gives
#eq(53)[$ sum_C abs(sum_(a in C)^* F(a)/a)=E . $]
Only the sum of the absolute cell means has this estimate. Moving the absolute value inside the individual cofactor sum would lose the cancellation in (51).

#pagebreak()
= Changing the two cofactors
On a cell $C$, replace $F$ on prime arguments by its mean over those primes, using reciprocal weights. Denote the result on the whole cell by $F_1$. Since $F(p)=1-f(t_p)$, the change is $O_f(delta/L)$ per input. The cell mean over all inputs is unchanged. Subtract that mean and put
#eq(54)[$ G_C=F_1-integral F_1 dif nu_C, quad
 lambda_C=G_C nu_C . $]
The symbol $lambda_C$ now denotes a signed measure of mass zero. With (53) the cost of the two changes in (43) is $E$. Indeed the absolute reciprocal sum on the other coordinate is $O(sigma^(-2))$, since $abs(F)<=tau$ and splitting off a divisor gives two reciprocal sums over rough integers through $X$, each $O(1/sigma)$ in the limit. Use (41) and change one coordinate at a time.

Thus we have the centered identity
#eq(55)[$ sum_((C,D) in calB) m_C m_D
 integral K(a,b) lambda_C(dif a) lambda_D(dif b)
 = T/(Sg X)-1+E . $]
In particular the left side annihilates any sum of two one-variable functions chosen separately on each cell pair.

Under the first rule let $EE_1$ denote expectation. Since the means in (54) vanish, the left side of (55) equals
#eq(56)[$ Z_sigma EE_1[G_C(a)G_D(b) Delta K] . $]
If $abs(T/(Sg X)-1)>=epsilon_0$ on a sequence, take $sigma$ small enough in terms of $epsilon_0$ and then $X$ large. By (46) and boundedness of $G_C,G_D$ at fixed $sigma$, we obtain $EE_1 abs(Delta K) gg_(sigma,epsilon_0) 1$. The difference is bounded by (41). It follows that the absolute difference exceeds a fixed positive number with positive probability bounded away from zero. Equation (45) proves (10) under the first rule.
#pagebreak()
== Replacing the two largest factors
We next replace independent samples within each cell by the single change (9). Denote the transition on $C$ by $P_C$, fixing prime inputs and applying (9) on composites. Its action on a measure gives the distribution after one step.

Every cell contains primes for large $X$ by (50). A positive fraction depending only on $sigma$ of the reciprocal mass of each cell consists of composites. Indeed, take a prime in $(X^sigma,X^(2sigma)]$ and choose a second prime taking the product into $C$. Since $t>=h$ and we may use $sigma<h/10$, the second prime is larger than the first. Mertens' theorem and (50) give reciprocal mass $gg_sigma delta/L$. The total mass of the cell is $O_sigma(delta/L)$ by the same finite-length sum as in (48) with weight one.

For a composite $g p_1 p_2$ with largest factors $p_1<p_2$, the lower endpoint of $C/g$ is at least $p_1 p_2/(1+delta)>p_2$. Hence every new prime $r$ is larger than all old prime factors, and (50) gives
#eq(57)[$ sum_(r in C/g,r in PP) 1/r gg_sigma delta/L . $]
The proof of (50) applies because the new lower endpoint is at least $X^(2sigma)/(1+delta)$.

We claim a measure inequality with a constant independent of $C,X$,
#eq(58)[$ nu_C P_C <= K_sigma nu_C . $]
At an output $g r$ from a merge the prime $r$ is necessarily the largest prime. Thus $g$ is uniquely determined. Before normalization the incoming mass divided by $1/(g r)$ is bounded by
#eq(59)[$ (sum_(g p_1 p_2 in C,p_1<p_2)^* 1/(p_1 p_2))
 / (sum_(r' in C/g,r' in PP) 1/r') . $]
The numerator retains the restrictions on the merged inputs. Sum first over $p_2$ for a fixed $p_1$, using the upper estimate of (50) for any clipped interval that can contribute. Then sum $1/p_1$ by Mertens' theorem. This bounds the numerator by $O_sigma(delta/L)$. Allowing an additional unit for a fixed prime proves (58).
#pagebreak()
== Finishing the proof
Write $J_0=ceil(1/sigma)$. Every composite reaches a prime within $J_0$ steps since $a<=X^(1-c)$ starts with at most $(1-c)/sigma$ prime factors and each merge removes one. Its final distribution is the same reciprocal prime law on $C$, independently of the starting point. Indeed the last step always has $g=1$. By construction $G_C$ is constant on the primes, so the signed measure it assigns there is also proportional to this law. Since its total mass is zero,
#eq(60)[$ lambda_C P_C^(J_0)=0, quad
 lambda_C=sum_(i=0)^(J_0-1) lambda_C P_C^i (I_0-P_C) , $]
where $I_0$ denotes the identity. By (58) all the measures $lambda_C P_C^i$ have absolute density bounded in terms of $sigma$ relative to $nu_C$.

Insert (60) twice into (55). A typical integral is
#eq(61)[$ integral Delta K (lambda_C P_C^i)(dif a) (lambda_D P_D^j)(dif b)
 P_C(a,dif a')P_D(b,dif b') . $]
This follows by expanding the two differences of operators. A prime at either starting point gives zero. By the density bound and the finite number of terms, the absolute value of the left side of (55) is at most
#eq(62)[$ O_sigma(Z_sigma EE_2 abs(Delta K)), $]
where $EE_2$ uses the second sampling rule. Indeed we can condition the starting measures on composites in this upper bound since the dropped probability factors are at most one. Those conditional distributions are well defined by Section 7.1.

As in (56), a discrepancy bounded below in (55) forces $abs(Delta K)$ bounded below with a fixed positive probability. Passing to the ordinary counts by (45) proves Theorem 1. #endproof

The use of the two largest factors ensures that there is no multiplicity loss from identifying the new prime at a given output. The replacement still changes the progression in which its larger partner must be prime.
#pagebreak()
= What would contradict the forced difference?
For example, suppose that under one of the two rules,
#eq(63)[$ EE [((a b L^2)/X Delta N)^2]=o(1) $]
for every sufficiently small fixed $sigma$ on a common unbounded sequence. Markov's inequality and Theorem 1 then give $T sim Sg X$ on the sequence, hence infinitely many twin primes.

A positive proportion in (10) cannot be excluded using boundedness of the normalized counts alone. On the permitted cofactors consider the auxiliary function
#eq(64)[$ K_1(a,b)=ind_((a,b)=1)(1-mu(a)mu(b)) . $]
It is nonnegative and at most two. When all four cross pairs are coprime, the second sampling rule gives $abs(Delta K_1)=4$, because the change reverses the sign of each Möbius factor.

For clarity, the cross coprimalities hold with probability tending to one at fixed $sigma$. By (58) and the lower bound on the composite fraction, either coordinate after replacement has law bounded by a constant times its original cell law. The same holds before replacement. Average using (7) and extend the resulting reciprocal sums over the full cofactor range. For any of the four pairs the probability of a shared prime is bounded by
#eq(65)[$ ll_sigma L^2 sum_(p>X^sigma) 1/p^2=o_sigma(1) . $]
The auxiliary function illustrates the effect of parity. It has no asserted realization as the prime counts (2).

The open comparison concerns genuine primes in the progression. For fixed coprime $a,b$, if two solutions occur then their labels differ by $(j b,j a)$ for some nonzero integer $j$. Squaring a count introduces the simultaneous restrictions
#eq(66)[$ p, quad q, quad p+j b, quad q+j a " all prime", quad b q-a p=2 . $]
The cross terms of (63) also involve different cofactors. An estimate on each prime label separately leaves these joint restrictions unresolved. Neither (63) nor the infinitude of twin primes is established here.

#pagebreak()
#heading(numbering:none)[Relation to the earlier comparisons]
The determinant in [7] uses a Möbius weight on a long divisor. Here the two distinguished factors $p,q$ are themselves prime. The simultaneous removal in Section 4 leaves a progression of length at least a fixed power of $X$. It uses the unequal-length estimate with its frequency variable retained.

For every fixed $sigma>0$ the inputs of the signed determinant calculation have least prime factor above $X^(1/(log L))$ once $X$ is sufficiently large. This places the surviving terms in the region where both small-prime records of [1, Section 8] are empty. The weights and comparison in (14) are derived afresh. An error estimate for the entire complement in [1] would not transfer automatically to this smaller support.

#v(.45em)
#heading(numbering:none)[References]
#set text(size:11pt)
\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/0dc99c47d57308df16fb1bc63084a36022e6d761/46-signed-classes.pdf","Cancellation on composite pairs at distance two"). Working paper 46 (2026), Sections 8–9.

\[2\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

\[3\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/7ec319e358728bd3c38c485b32f4639152e34edc/twin%20prime%20tree/29%20-%20Divisor%20products%20beyond%20the%20square%20root%20and%20the%20variation%20at%20distance%20two.pdf","Divisor products beyond the square root and the variation at distance two"). Working paper 29 (2026), equations (85)–(89).

\[4\] S. Bettin and V. Chandee. #href("https://arxiv.org/pdf/1502.00769#page=2","Trilinear forms with Kloosterman fractions"). Theorem 1.

\[5\] K. Matomäki and J. Teräväinen. #href("https://arxiv.org/pdf/1911.09076#page=1","On the Möbius function in all short intervals"). Equation (1.1) recalls the short-interval prime number theorem of M. N. Huxley.

\[6\] K. Ford. #href("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes (2023), upper-bound sieves.

\[7\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/7ec319e358728bd3c38c485b32f4639152e34edc/twin%20prime%20tree/07%20-%20A%20signed%20determinant%20sum%20on%20rough%20composite%20pairs.pdf","A signed determinant sum on rough composite pairs"). Working paper 7 (2026), Theorem 1.

#v(.45em)
#text(fill:rgb("#496075"),size:9.7pt)[This research draft was prepared with OpenAI Codex. It has not received independent peer review.]
