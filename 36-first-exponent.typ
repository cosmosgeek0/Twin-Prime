#set document(title:"A genuine failure of divisibility in the prime descent",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 36 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[A genuine failure of divisibility in the prime descent]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* Two known twin pairs suffice to prove the first case of the infinitude criterion in [1, (37)]. Using [1, 2], we then show that products of two comparable primes can realize arbitrary sublinear changes in finitely many terminal counts, to within a power of the logarithm. By matching the complete label vectors of two cofactors we also obtain an exact identity on the full set of coordinates, with one bounded prime factor in the product. Section 4 explains the restriction at higher multipliers.

= The comparison

All prime variables below are at least five. For a prime $p$ put $T(p)=p+2$ when $p equiv 5$ modulo six and $T(p)=p-2$ otherwise. If $T(p)$ is prime, label $p$ by the lower endpoint of this pair. Otherwise, factor $T(p)$ and repeat at each prime factor with multiplicity. At every composite split each factor is below $p$. For each lower endpoint $r$ let $V_(r)(p)$ be the number of terminal labels equal to $r$. Extend completely additively to integers coprime to six. In particular
#eq(1)[$ V_(r)(p)=V_(r)(T(p)). $]
A prime is called nonterminal when its mate $T(p)$ is composite.

Let $E_(J)(p)$ count squarefree products $a=q s$ of two nonterminal primes for which $p/2<a<=p$ and, for some $r$,
#eq(2)[$ V_(r)(q)+V_(r)(s)>J V_(r)(p). $]
Here $J$ is a positive integer. By [1, Theorem 3], infinitude is equivalent to
#eq(3)[$ "lim sup"_(X->infinity) (log(1+sum_(X<p<=2X) E_(J)(p)))/(log X)=2 $]
for every such $J$. Our counts use (1) exactly. No visit to an internal prime is substituted for a terminal label.
#pagebreak()
= Two known terminal coordinates

*Theorem 1.* On an unbounded sequence of $X$,
#eq(4)[$ sum_(X<p<=2X) E_1(p) gg X^2/(log X)^2. $]

*Proof.* Set $q_5=23$ and $q_(29)=839$. These are prime and
#eq(5)[$ T(23)=25=5^2, quad T(839)=841=29^2. $]
Thus $V_(r)(q_r)=2$ for $r=5,29$, since $5,7$ and $29,31$ are twin pairs.

Let $h=log(6/5)$ and $D_r=log q_r+h$. Use the primes in $[e^t,e^(t+h))$ congruent to one modulo six and two modulo 25. This is a fixed reduced class, so for large $t$ their count is of order $e^t/t$ by the prime number theorem in progressions. They are nonterminal because 25 divides their lower neighbor. Write $m_(r)(t)$ for the smallest integer at or below which at least a quarter of their $V_r$ values lie.

For any upper prime $p$ at $t$ and lower prime $s$ at $t-D_r$, we have $p/2<q_r s<=p$ since $e^(2h)<2$. For large $t$, $s>q_r$. If
#eq(6)[$ m_(r)(t)<m_(r)(t-D_r)+2, $]
at least a quarter of the upper primes and at least three quarters of the lower primes give (2) together at $J=1$. Each such Cartesian product gives distinct counted choices. Taking $X=e^t$ proves (4) at this scale, with at most one boundary prime omitted.

If (6) does not occur at arbitrarily large scales, both reverse inequalities hold for every sufficiently large $t$. Iterating separately gives $m_(r)(t)>=2t/D_r-O(1)$. At least half the upper primes meet both lower bounds, whereas
#eq(7)[$ V_5(p) log(5/2)+V_(29)(p)log(29/2)<=log(p/2). $]
Indeed $log(v/2)$ decreases in total at every composite split, and passing to a lower endpoint cannot increase it. Each $(r/2)^4>(6/5)q_r$, so each $(2log(r/2))/D_r>1/2$. This contradicts (7). #endproof
#pagebreak()
= Prescribing changes on every large dyad

*Theorem 2.* Assume [1, Theorem 2] and [2, Theorems 1–2]. Fix a finite nonempty set $F$ of lower twin endpoints. Write $V_F=(V_r)_(r in F)$ and $L=log X$. There exists $gamma>0$ such that for any real vector $z=z(X)$ with $norm(z)_1=o(L)$, all but $o(X/L)$ primes $p in (X,2X]$ admit $X^(1-o(1))$ distinct squarefree products $p/2<q s<=p$ of nonterminal primes $q,s asymp sqrt(X)$ with
#eq(8)[$ V_(F)(q s)-V_(F)(p)=z+O_(F)(L^(1-gamma/2)). $]

By [2, Theorems 1–2] there are slopes $rho_r>0$ and $0<gamma<1/4$ such that, putting $Delta(n)=V_(F)(n)-rho log n$, we have
#eq(9)[$ sum_(x<v<=2x) norm(Delta(v))_1 ll_F x/(log x)^gamma, $]
with $v$ prime. Indeed use Hölder on each of at most two exponential intervals, with $V_(r)(n)log(r/2)<=log n$ as in (7) to normalize each coordinate.

== Larger and smaller representatives

*Lemma.* For some $c,delta>0$ depending on $F$, outside $O_(F)(x^(1-delta))$ primes $p<=x$ there are integers $a_(+),a_(-)$ coprime to six with
#eq(10)[$ V_(F)(a_(plus.minus))=V_(F)(p), quad a_(-)<=p^(1-c), quad a_(+)>=p^(1+c). $]

*Proof.* Adjoin five to $F$ if necessary. Define two completely additive functions $D_(plus.minus)$. At either member of a twin pair with lower endpoint $r$, assign zero if $r in F$ and $floor(log(r-2)/log(3/2))$ otherwise. At nonterminal primes set
#eq(11)[$ D_(+)(p)=D_(+)(T(p))+ind_(p=23), quad D_(-)(p)=D_(-)(T(p))+ind_(p=47). $]
Each $exp(-D_(plus.minus))$ satisfies [1, (3)] and decays by a fixed power at terminal primes outside our list. Theorem 2 of [1] gives convergence of its prime series at some exponent below one. If that exponent is $s$, take $0<kappa<1-s$ with $s+kappa>0$. The primes with $D_(plus.minus)(p)<=kappa log p$ contribute at least $p^(-s-kappa)$ each. There are $O_(F)(x^(s+kappa))$ of them up to $x$.
#pagebreak()
Let $u=3/2$. For each sign separately take $a_(plus.minus)=p$ at zero weight $D_(plus.minus)(p)=0$. At positive weight we require matching labels on $F$ and
#eq(12)[$ a_(-) u^(D_(-)(p))<=min(p,T(p))-2, quad a_(+) u^(-D_(+)(p))>=max(p,T(p))+2. $]
At an outside pair use $1$ and $r^3$, respectively. The two special steps work because $T(23)=25$, $T(47)=49$ and five and seven have the same label. For 23 take $a_(+)=49$, and for 47 take $a_(-)=25$. Each corresponding weight is one.

At every other split multiply the child representatives. A single child $v$ of positive weight changes the scaled product from $T(p)$ by at least $2T(p)/v>=10$ in the desired direction. All other factors help or remain unchanged. This proves (12), hence (10). #endproof

== Choosing the prime factors of a modulus

The convex cone generated by all $Delta(v)$ for primes $v$ is the full space. Otherwise there is a nonzero vector $w$ with $w dot Delta(n)>=0$ for every $n$ coprime to six, by separation and additivity. A dense convex cone in finite dimension already contains a simplex around the origin. Take arbitrarily large primes satisfying (10) with $Delta(p)=o(log p)$ by (9). Since
$Delta(a_(plus.minus))=Delta(p)+rho log(p/a_(plus.minus))$, the two signs force $w dot rho=0$. Testing $n=r$ now gives $w_r>=0$ for every $r$, contrary to strict positivity of $rho$.

Choose finite nonnegative representations of the signed unit vectors. Combining them for $z$ and rounding down the coefficients gives prime powers on fixed support. Multiply their product by 25. The resulting composite integer $B$ satisfies $Delta(B)=z+O_(F)(1)$ and $log B ll_F 1+norm(z)_1=o(L)$.

Put $M=sqrt(X)/B$. Use the primes
#eq(13)[$ (2/5)sqrt(X)<q<1/2 sqrt(X), quad q equiv 1 "mod" 6, quad q equiv 2 "mod" B. $]
There are $gg_F M/L$ by [3, Theorem 2(i)]. Indeed $log(6B)=o(L)$ and the primitive real conductors dividing $6B$ belong to a fixed finite set, so their real zeros stay away from one. For growing $B$ both relative errors in [3] tend to zero. Bounded moduli use the ordinary prime number theorem in progressions. Higher prime powers contribute negligibly.
#pagebreak()
== Typical values on the residual factor

Write $q-2=B m$, with $m asymp M$ coprime to six. We claim that outside $o(M/L)$ exceptions among (13),
#eq(14)[$ norm(Delta(m))_1 ll_F L^(1-gamma/2). $]

For a prime $l$ let $f(l)=norm(Delta(l))_1$. By (7), $f(l) ll_F log l$. Covering one exponential interval by two dyads in (9) gives
#eq(15)[$ sum_(e^v<=l<e^(v+1)) f(l)/l ll_F v^(-gamma) quad (v>=1). $]

For a prime power $d=l^a<=M$ let $N(d)$ be the number of primes in (13) with $d divides m$. We have
#eq(16)[$ N(d) ll_F M/(d(1+log(M/d))). $]
For $d<=M/e$ apply Brun–Titchmarsh [4] up to $sqrt(X)$ in the class two modulo $B d$. This class is reduced and $ph(B d) gg_F B d$ because the prime support of $B$ is fixed and $d$ is a prime power. For larger $d$ count multiples directly.

By additivity the sum of $norm(Delta(m))_1$ over (13) is at most $sum_(l^a<=M) f(l) N(l^a)$. The contribution of $a>=2$ is $O_(F)(M/L)$. Up to $sqrt(M)$ use (16) and convergence of $sum_l sum_(a>=2) (log l)/l^a$. Above it, for each $2<=a ll L$ the sum of $1/n^a$ over integers $n>=2$ with $n^a>sqrt(M)$ is $O(M^(-1/4))$ by integral comparison. The resulting $O_(F)(M^(3/4)L^2)$ suffices.

For $a=1$ put $U=floor(log M)$. By (15) and (16) this part is
$ ll_F M sum_(v=1)^U v^(-gamma)/(1+U-v) ll_F M L^(-gamma) log L $
by splitting at $U/2$. Thus Markov's inequality bounds the number of exceptions by $O_(F)(M L^(-1-gamma/2)log L)=o(M/L)$, as claimed.
#pagebreak()
== Completing the comparison

Retain the primes $q$ satisfying (13) and (14). The number $B$ is composite, so $T(q)=q-2$ is composite. Substitution and additivity now give
#eq(17)[$ Delta(q)=Delta(B)+Delta(m)+rho log((q-2)/q)
=z+O_(F)(L^(1-gamma/2)). $]

Outside $o(X/L)$ exceptions the prime $p$ satisfies $norm(Delta(p))_1 ll_F L^(1-gamma/2)$ by (9) and Markov's inequality. Given any such $p$ and retained $q$, use
#eq(18)[$ p/(2q)<s<=p/q, quad s equiv 1 "mod" 6, quad s equiv 2 "mod" 25. $]
These primes are nonterminal and exceed $q$. The fixed progression gives $gg sqrt(X)/L$ choices. Only $o(sqrt(X)/L)$ primes in the entire range $[sqrt(X),5 sqrt(X)]$ fail the same coordinate estimates as for $p$, so the count survives uniformly in $p,q$.

Now $-log 2<log(q s/p)<=0$. By (17),
#eq(19)[$ V_(F)(q s)-V_(F)(p)=Delta(q)+Delta(s)-Delta(p)+rho log(q s/p). $]
This proves (8). The smaller factor determines $q$ uniquely. Consequently the number of distinct products per retained prime is
#eq(20)[$ gg_F X/(B L^2)=X^(1-o(1)). $]
This proves Theorem 2. #endproof

*Corollary.* For any positive $D(X)=o(log X)$ we can require $V_(r)(q s)>V_(r)(p)+D(X)$ throughout $F$. Take every component of $z$ equal to $D(X)+L^(1-gamma/3)$. We may also prescribe a larger sublinear increase at one coordinate and negative changes in others, provided their magnitudes dominate the error in (8).

In particular (3) holds for $J=1$ with a limit in place of the upper limit. We may demand $V_(r)(q s)>(1+eps_X)V_(r)(p)$ on the whole fixed list for any positive $eps_X$ tending to zero, by taking $D(X)$ to dominate the corresponding $O(eps_X L)$ term.
#pagebreak()
= Why a fixed multiplicative excess is different

The quartile argument on page 2 gives a one-step increase of two. The same argument with multiplier $J$ would only force
#eq(21)[$ J m_(r)(t) >= m_(r)(t-D_r)+2. $]
For $J>=2$ this admits the constant value two. In the balanced construction the strict increment in the corollary is $o(L)$. The additional demand at any fixed $J>1$ is $(J-1)rho_r L +o(L)$ in each fixed coordinate, with $rho_r>0$.

There is a universal restriction on doubling the entire vector. For $n>1$ coprime to six,
$ product_r (r-1)^(V_(r)(n))<=n-1, quad product_r (r+3)^(V_(r)(n))>=n+1. $
Indeed the terminal cases are immediate. At a composite split, decreasing each factor by one decreases the product by at least nine, and increasing each by one increases it by at least eleven. Both absorb the possible shift of two. Since $(r-1)^2>r+3$, simultaneous doubling would give $q s>p$. This argument leaves open doubling a single coordinate.

== Restricting the choice of coordinate

Suppose the number of twin pairs through $x$ is $O(x^(1-delta))$ for some $delta>0$, allowing infinitely many pairs. For every fixed finite set $F$ of existing roots there is then a fixed $J$ for which (3) *fails* if only coordinates in $F$ are allowed to certify (2).

Indeed for each $r in F$, take $h(n)=exp(-V_(r)(n))$. This satisfies [1, (3)] and its weighted series on terminal primes converges at some real exponent below one by the assumed counting bound. Theorem 2 of [1] gives some $c_r,eta_r>0$ with
#eq(22)[$ \#\{p<=x:V_(r)(p)<=c_r log p\} ll_(r) x^(1-eta_r). $]
Take a finite union and apply (7) in its general form $V_(r)(a)log(r/2)<=log a$ to $a<=p$. A sufficiently large fixed $J$ prevents any failure on $F$ outside that exceptional set. The resulting sum is $O(X^(2-eta))$ for some $eta>0$.

Thus a proof at all fixed multipliers using a single fixed list would rule out every power saving for the twin count. The open step is (3) for arbitrary fixed $J>=2$, allowing the witnessing coordinate to vary.
#pagebreak()
= An exact difference in the full vector

Write $V=(V_r)_r$, with no projection. An integer vector on a fixed finite set $F$ of lower endpoints is extended by zero elsewhere. We use the tail estimate [2, (35)–(37)] only to count possible vectors in the final step. Under a hypothetical finite list that step is automatic.

*Theorem 3.* There are constants $A>10$ and $K>=2$, and fixed nonterminal primes $s_1,...,s_(K-1)$, depending at most on $F$, with the following property. For each integer vector $z=z(X)$ on $F$ with $norm(z)_1=o(log X)$, for all sufficiently large $X$ some $1<=j<K$ gives $X^(2-o(1))$ distinct pairs of nonterminal primes $p,q$ satisfying
#eq(23)[$ X/2<p<A^K X, quad p/2<q s_j<=p, quad q>s_j, $]
#eq(24)[$ V(q s_j)-V(p)=j z+V(s_j). $]
In particular for nonnegative $z$ the product wins on at least one coordinate and loses on none. The range of $p$ is a bounded number of dyads. The multiplier $j$ and the offset $V(s_j)$ range over a finite list. The proof supplies no prescribed value of $j$.

*Proof.* Choose $A$ so large that for every $j>=1$ there is a prime
#eq(25)[$ 0.706 A^j<s_j<0.708 A^j, quad s_j equiv 1 "mod" 6, quad s_j equiv 2 "mod" 25. $]
This uses just the prime number theorem in a fixed progression. Let $K$ be a large fixed integer to be chosen. Put $L=log X$ and take an even integer $H=o(L)$ with $H>=L^(3/4)$ and $norm(z)_1=o(H)$. For $0<=i<K$ set
#eq(26)[$ b_i=product_(r in F) r^((K-1)max(z_r,0)-i z_r), quad B_0=35^(H/2). $]
Thus $log b_i=o(H)$ and the difference from a lower to a higher index is arranged so that $V(b_i)-V(b_(i+j))=j z$.
#pagebreak()
== Many coefficients with the same counts

For integers $0<=c,d<=H/100$ form
#eq(27)[$ B=b_i 5^a 7^b 23^c 47^d, quad a+b+2c+2d=H. $]
Choose $b$ nearest to
$ H/2 + (i log A-log b_i-c log(23/25)-d log(47/25))/(log(7/5)). $
Both $a,b$ are positive for large $X$, since the correction has magnitude less than $H/10$. There are $N=(1+floor(H/100))^2$ distinct values per level by unique factorization. With $R=sqrt(7/5)$ we have
#eq(28)[$ R^(-1)<=B/(A^i B_0)<=R, quad V(B)=V(b_i)+H e_5, $]
where $e_5$ is the unit vector at five. The extra factors $23,47$ leave the count in (28) unchanged when they replace two copies of five or seven.

Put $M=X/B_0$. For $M<m<=1.001M$, $m equiv 1$ modulo six, count by $N_(i)(m)$ the coefficients at level $i$ for which
#eq(29)[$ P_(B)(m)=B m-2 chi(B) " is prime", $]
where $chi(B)=1$ for $B equiv 1$ modulo six and $-1$ otherwise. Then $T(P_(B)(m))=B m$. As on page 4 the progression $B-2 chi(B)$ modulo $6B$ is reduced and its modulus has fixed prime support. The interval for each form has relative length bounded below by an absolute constant. Thus
#eq(30)[$ sum_m N_(i)(m) gg_F (N M)/L, quad sum_m N_(i)(m)^2 ll_F (N^2 M)/L^2. $]
For the second bound split the forms by sign, using $(x+y)^2<=2x^2+2y^2$. The diagonal is $O_F(N M/L)$ by Brun–Titchmarsh and $N gg L$. At two distinct coefficients $B,C$ of the same sign, the two-form upper sieve [4, 5] bounds their joint count by
#eq(31)[$ ll_F M/L^2 product_(l divides (B-C),l ∉ S) (1+1/(l-2)), $]
over primes, where $S=F union \{2,3,5,7,23,47\}$. Outside $S$ the two forms exclude two residues except where they coincide. One can ignore $S$, sieve up to $M^(1/100)$ at level $M^(1/5)$ and sum rounding errors bounded by $2^(omega(d))$ at squarefree $d$.
#pagebreak()
== Averaging the sieve factor

For $D>1$ coprime to the primes in $S$, $D<=2R A^i B_0$, at most $O(N/(1+log D)^2)$ coefficients per level lie in one residue class modulo $D$. Indeed split the $(c,d)$ square into squares of side $lambda log D$ for a small absolute $lambda>0$. Within one square, the logarithms of the reduced numerator and denominator of $B/C$ are $O(lambda log D+1)$ by (27) and the rounding rule. Thus both integers are below $D$ for large $D$, and congruence forces equality. Bounded $D$ use the trivial estimate. Here $log D=O(H)$ uniformly once $X$ is large.

Expand the product in (31) over squarefree $D$ with weights $w(D)=product_(l divides D) 1/(l-2)$ outside $S$. We have $sum_(D<=t) w(D) ll log(2t)$ by the Euler product and Mertens' estimate. Hence $sum_D w(D)/(1+log D)^2$ converges. Summing over distinct pairs proves (30), with constants independent of $K$. Only the threshold for $X$ depends on the fixed choice of $K$ and on the rate in $norm(z)_1=o(L)$.

By Cauchy applied to the nonzero terms of (30), each level occurs on at least $c_F M$ values of $m$, for a constant $c_F>0$. Take $K>2/c_F$. There are more than $2 M$ incidences and at most $M$ eligible integers. Each contributes at most $K$ incidences. Hence some two levels $i,i+j$ occur together on $gg_F M$ values. Fix one successful coefficient per level at each such value.

== Removing the common cofactor

On discarding $o(M)$ integers coprime to six we have just $M^(o(1))$ possible vectors $V(m)$. Indeed let $D_(Y)(n)=sum_(r>Y) V_r(n)log r$. By [2, (35)–(37)] the mean of $D_(Y)(v)/log v$ at primes in $[e^h,e^(h+1))$ is $O((log Y)^(-gamma)+h^(-gamma))$, uniformly for large $Y$. By additivity
#eq(32)[$ 1/M sum_(m<=2M, gcdop(m,6)=1) D_(Y)(m) <=2 sum_(l^a<=2M) D_(Y)(l)/l^a. $]
Higher powers cost $O(1)$ by the potential in (7). Summing first powers over the intervals by the prime number theorem costs $O((log M)(log Y)^(-gamma)+(log M)^(1-gamma))$.
#pagebreak()
Take $Y=sqrt(log M)$. By Markov's inequality $D_(Y)(m)=o(log M)$ outside $o(M)$ exceptions. The counts at labels through $Y$ then have at most $(1+C log M)^Y=M^(o(1))$ possibilities by (7). The remaining counts are determined by the integer $product_(r>Y) r^(V_r(m))=exp(D_(Y)(m))=M^(o(1))$. This proves the assertion. If the entire list were finite, the first count alone would suffice.

Discard those exceptions before selecting the common class. Some $M^(1-o(1))$ simultaneous successes have identical full vector $V(m)$. Take $q=P_(B)(m)$ at level $i$ and $p=P_(C)(m')$ at level $i+j$, allowing independent values $m,m'$ in that class. We obtain
#eq(33)[$ V(q)-V(p)=V(b_i)-V(b_(i+j))+V(m)-V(m')=j z. $]
The bounds (28) and the short interval for $m$ give, uniformly for large $X$,
#eq(34)[$ 1/1.402 < p/(A^j q) < 1.402. $]
Since $0.706/1.402>1/2$ and $0.708 dot 1.402<1$, (25) gives the required interval for $q s_j$. The range of $p$ follows likewise, and $q>s_j$ eventually. Each prime at each level determines $m$ up to at most $N$ choices of coefficient. Thus there are at least $M^(2-o(1))/N^2=X^(2-o(1))$ distinct pairs. This proves (23)–(24). #endproof

== The term that survives a change of multiplier

At $J=1$ the common vector disappears exactly, even at coordinates outside $F$. The corresponding identity for any $J$ is
#eq(35)[$ V(q s_j)-J V(p)=j z+V(s_j)-(J-1)V(p). $]
In fact one can choose the family in Theorem 3 so that *no* coordinate wins at $J>=2$. Enlarge $F$ to $F'$ by all labels occurring in the finitely many $V(s_j)$. Before selecting the common class, discard cofactors where $V_(F')(m)$ differs from $rho_(F') log M$ by more than $(log M)^(1-gamma/2)$. This costs $o(M)$ by (32) applied to the additive sum of the absolute prime errors from (9). Since $log C=o(log X)$, the resulting $V_(F')(p)=rho_(F') log X+o(log X)$ has strictly positive slopes. The last term in (35) dominates there. Outside $F'$ the right side is nonpositive automatically. This conclusion concerns the selected family only.
#pagebreak()
#heading(level:1,numbering:none)[References]

\[1\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/35-prime-descent.pdf","Prime descent from finitely many twin pairs"). Working paper 35, Theorems 2–3 and equations (29)–(40).

\[2\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/34-twin-descent.pdf","The distribution of prime factors in the descent to twin pairs"). Working paper 34, Theorems 1–2.

\[3\] T. Tao. #refu("https://terrytao.wordpress.com/2015/02/22/254a-notes-7-linniks-theorem-on-primes-in-arithmetic-progressions/","254A, Notes 7, Linnik's theorem on primes in arithmetic progressions"). Theorem 2(i), 2015.

\[4\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57 (2010). Brun–Titchmarsh inequality and the upper sieve in dimension two.

\[5\] T. Tao. #refu("https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/","254A, Notes 4, Some sieve theory"). Corollary 19, 2015.

#heading(level:1,numbering:none)[Finite checks]

The supporting script checks the arithmetic on pages 2–4 and 7. It computes the two coordinates by descending in prime order. At each tested window with both prime populations present, it compares the quarter quantiles with the complete Cartesian product of prime choices. The proof uses the prime number theorem to guarantee both populations for all sufficiently large scales. The finite tests do not establish that assertion.

The strict inequalities for the two logarithmic contributions in (7) are verified by raising to fourth powers, with no floating-point comparisons. The script also builds both representatives in (12) for the projection onto five and 29. It factors the representatives independently and checks their labels, as well as the two product inequalities on page 7. The limiting assertions of Theorems 2 and 3 use analytic estimates.

*An exact cancellation.* With $p=79627$, $q=379$ and $s=127$, we have $q s=48133$ and
$ T(p)=5^3 dot 7^2 dot 13, quad T(q)=29 dot 13, quad T(s)=5^3. $
The common factor 13 supplies the label eleven on both sides. Thus $V(p)=5 e_5+e_(11)$ and $V(q s)=3 e_5+e_(11)+e_(29)$. This one comparison succeeds in (2) at every $J$ because the count at 29 in $V(p)$ is zero. It gives no assertion about the frequency of that absence.