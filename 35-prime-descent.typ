#set document(title:"Prime descent from finitely many twin pairs",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 35 #h(1fr) #counter(page).display()])
#align(center)[#text(size:19pt,weight:"bold")[Prime descent from finitely many twin pairs]
#v(.65em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.6em)

*Abstract.* For any fixed finite list of twin pairs, consider the primes whose entire descent terminates in that list. Either the list is complete, or the counting function of these primes has a power saving. We prove a weighted version by adapting the matrix method for Pratt trees. Two affine transitions give a translation on a residue field, and an inequality using both row and column sums controls the full sequence of moduli. We give a necessary and sufficient condition for infinitude in terms of the exceptional primes in a divisibility test.

= The prime descent

Let $calN$ be the positive integers coprime to six. Unless specified otherwise, all primes in the paper are at least five. Set $chi(n)=1$ for $n equiv 1$ modulo six and $chi(n)=-1$ for $n equiv 5$. For $p$ prime write
#eq(1)[$ T(p)=p-2chi(p), quad calT=\{p:T(p) " is prime"\}. $]
Stop at a prime in $calT$ and label it by the lower member of its twin pair. At any other prime replace $p$ by all prime factors of $T(p)$, with multiplicities. Each child is at most $(p+2)/5$, so this gives a finite tree. Let $V_r(p)$ be the number of leaves with label $r$, extended completely additively to $calN$.

For a finite set $E$ of lower twin endpoints let $calP(E)$ consist of all primes whose leaves have labels only in $E$.

*Theorem 1.* If $E$ omits a twin pair, some $delta>0$ satisfies
#eq(2)[$ sum_(p in calP(E)) p^(-1+delta)<infinity. $]
If $E$ contains every label then $calP(E)$ consists of all primes at least five. Thus a single omitted pair, even if it is the last, forces the power saving in (2).
#pagebreak()
== A weighted form

*Theorem 2.* Suppose $h:calN -> [0,1]$ is completely multiplicative with $h(1)=1$, and
#eq(3)[$ h(p)<=h(T(p)) quad "for every prime", quad h(q_0)<1 " for some prime " q_0. $]
Then for some $s<1$ the series $sum_p h(p)p^(-s)$ converges if and only if for some $s_0<1$ the series $sum_(p in calT) h(p)p^(-s_0)$ converges. The exponents may differ.

For Theorem 1 use the indicator of $calP(E)$ on the primes, extended completely multiplicatively. This gives equality in the first part of (3), the missing pair gives the second part, and only finitely many terminal primes have nonzero weight. Necessity in Theorem 2 is immediate. We prove sufficiency below.

Ford [1] studies sets closed under prime factors of $p-1$. Here the shift depends on $p$. We use the same strategy of separating the number of large children, with a different contraction argument.

= Initial convergence

We first show
#eq(4)[$ C=sum_(k in calN) h(k)/k=product_p (1-h(p)/p)^(-1)<infinity. $]
For all sufficiently large primes $q equiv 1$ modulo six with $q equiv 2$ modulo $q_0$, (3) gives $h(q)<=h(q_0)=theta$. Denote this progression of primes by $calA$.

For $p<=x$ split the two orientations in (1). In each orientation the weight is at most $theta$ raised to the number of distinct divisors of $T(p)$ in $calA$ through $z=x^(.01)$, with $0^0=1$. From the whole set $calA$ through $z$ select each prime independently with probability $1-theta$, and exclude its translated residue when selected. The resulting survival probability is exactly this majorant.
#pagebreak()
== Averaging the sieve product

Ignore $p<=z$. For every fixed selection, sieve out residue zero at all primes from five to $z$ and the additional residue $2$ or $-2$ at the selected primes. The upper sieve of dimension two [2] is uniform in the selection. At each prime there are at most two excluded classes. The level $x^(.2)$ suffices, since a squarefree modulus $d$ contributes rounding error at most $2^(omega(d))$ and the total rounding cost is $x^(.2+o(1))$. Here $omega$ counts distinct prime factors.

After averaging the products the result is
#eq(5)[$ sum_(p<=x) h(p) ll z + x/(log x)
 product_(q<=z,q in calA) (1-(1-theta)/(q-1))
 ll_(h) x/(log x)^(1+eta) $]
for some $eta>0$. We used Mertens' theorem and the prime number theorem for the fixed progression $calA$. Partial summation proves (4).

= A finite matrix

For $Y>=5$ let $Q$ be the product of the primes from five to $Y$. Use the states $calU=(ZZ/Q ZZ)^times$. If $T(p)=k q$ with $k>1$ and $q$ prime then $chi(p)=-chi(k)chi(q)$, so
#eq(6)[$ chi(p)p=2-chi(k) k chi(q) q. $]
Put $Z=product_(l>Y)(1-h(l)/l)^(-1)$, over primes. In particular $Z->1$. Define the nonnegative matrix with parent $b$ indexing the row and child $a$ the column by
#eq(7)[$ K(b,a)=1/Z sum_(k in calN,k>1,b equiv 2-chi(k)k a " mod " Q) h(k)/k. $]
The matrix with rows and columns interchanged, before division by $Z$, will act on weights in the final induction. We prove that the spectral radii of $K$ stay strictly below one as $Y$ grows.
#pagebreak()
== The two directions of summation

For $b in calU$ set $d=d(b)=gcdop(2-b,Q)$, taking $gcdop(0,Q)=Q$. The congruence in (7) requires $gcdop(k,Q)=d$. Conversely each such multiplier prescribes one unit residue of $a$ at each prime of $Q/d$ and leaves any unit at each prime of $d$. Thus there are exactly $ph(d)$ choices of $a$.

Write $k=d m$. The factors of $m$ divide $d$ or exceed $Y$. Including $k=1$ for a moment and multiplying the Euler factors, the normalized row sum is
#eq(8)[$ ph(d) h(d)/d product_(l divides d)(1-h(l)/l)^(-1)
 = product_(l divides d) (h(l)(l-1))/(l-h(l)) <=1. $]
The exclusion of $k=1$ subtracts $1/Z$ when $d=1$. The matrix $K$ therefore has row sums at most one. If a fixed prime $w<=Y$ with $h(w)<1$ divides $d(b)$, its factor in (8) bounds that row sum strictly below one, uniformly in $Y>=w$.

In the other direction, for fixed $a,k$ the putative $b$ is unique. Thus
#eq(9)[$ sum_b K(b,a)<= C, quad
 sum_(b:d(b)>D) K(b,a)<= C_D =sum_(k in calN,k>D) h(k)/k. $]
Here $d(b)$ must divide $k$, and $C_D->0$ by (4).

The two bounds play different roles. Loss of mass along rows will exclude fixed small factors of $d$. The column estimate will prevent the mass from moving entirely to states for which $d$ is large.
#pagebreak()
= Contraction by a translation

Suppose to the contrary that along a sequence $Y->infinity$ the spectral radius $rho$ tends to one. Assume $rho>0$ along this sequence. Take a diagonal irreducible block attaining this spectral radius. By Perron–Frobenius take positive left and right eigenvectors $u,v$ there, with $sum_b u_b v_b=1$. Within the block the probabilities
#eq(10)[$ mu_b=u_b v_b, quad nu_(b a)=u_b K(b,a)v_a/rho $]
satisfy $sum_a nu_(b a)=mu_b$ and $sum_b nu_(b a)=mu_a$. Extend the probabilities by zero outside.

For any real function $f(b,a)$, Jensen's inequality gives
#eq(11)[$ rho exp(EE_nu f)<= min(
 max_b sum_a K(b,a) e^(f(b,a)), max_a sum_b K(b,a) e^(f(b,a))). $]
Indeed adding $log(v_b/v_a)$ inside the expectation changes nothing by equality of the marginals. Apply Jensen and substitute (10) to obtain the first bound. Adding $log(u_a/u_b)$ instead gives the second. Enlarging either sum to the full matrix only increases it.

For the event $d>D$, take $f=t ind_(d(b)>D)$ with $t>0$. By the column estimate,
#eq(12)[$ mu(d>D)<=1/t log((C+e^t C_D)/rho). $]
Take the upper limit along the sequence in $Y$, then let $D$ tend to infinity and finally $t$ tend to infinity. Thus the measures of $d$ are tight, in the sense that
#eq(13)[$ lim_(D->infinity) "lim sup"_(Y->infinity) mu(d>D)=0. $]
All limits in $Y$ in this argument refer to the chosen sequence.
#pagebreak()
== Propagating a loss of mass

Call a family of state sets negligible if its $mu$-mass tends to zero along this sequence. Write $K(b,B)=sum_(a in B) K(b,a)$.

Where the row sum is at most $1-eps$ for fixed $0<eps<1$, the states are negligible. Indeed take $f=-log(1-eps)$ on those rows and zero elsewhere in (11). In particular $d=1$ is negligible. So is $w divides d$ for every fixed prime $w$ with $h(w)<1$.

If $B$ is negligible and $K(b,B)>=eta>0$ for $b in A$, then $A$ is negligible. To see this, set $c=1-e^(-1)$ and take
#eq(14)[$ f(b,a)=c eta ind_(b in A)-ind_(a in B). $]
The full row sums after the exponential weighting are at most one since $e^(c eta)(1-c eta)<=1$. Thus
#eq(15)[$ c eta mu(A)<=mu(B)-log rho ->0. $]
This also works if the lower bound is only valid for $b in A$ with $d(b)<=D$, outside a negligible set, with $eta$ depending on $D$. First fix $D$ and apply (15), then use (13). In particular we may omit, at each fixed $D$, all states whose $d<=D$ contains a prime of weight below one. There are only finitely many such primes for that $D$.

Now fix $l$ with $h(l)=1$. Choose a prime $w>l+1$ of weight below one, possible by (4) and divergence of the sum of reciprocal primes. Write $g=chi(l)l$ modulo $w$, so $g$ is a unit different from one. We will show that $l divides d$ is negligible too.
#pagebreak()
== Two affine steps

For a unit $x$ modulo $w$ define
#eq(16)[$ A_x=\{b in calU: l divides d(b), quad b equiv x " mod " w\}. $]
The set $A_2$ is negligible since $w$ divides $d$ there. Take $x!=2$. For either $lambda=g$ or $g^(-1)$ consider the map $F_lambda(x)=(2-x)/lambda$ in the field modulo $w$.

We claim that if $A_(F_lambda(x))$ is negligible then so is $A_x$. Work first at $d<=D$ with all its prime divisors of weight one, taking $Y$ larger than $D,l,w$. Prescribe $k$ with precisely the prime divisors of $d$. Give each prime other than $l$ exponent $w-1$, and give $l$ total exponent one or $w-2$, respectively. These choices give
#eq(17)[$ 1<k<=D^(w-1), quad h(k)=1, quad chi(k) k equiv lambda " mod " w. $]
Use multiplicativity of $chi$ and Fermat's theorem. Since $w$ does not divide $d$, the new residue modulo $w$ is $F_lambda(x)$. Among the $ph(d)$ lifts choose those with $a equiv 2$ modulo $l$. This gives a transition from $b$ into $A_(F_lambda(x))$ of mass at least
#eq(18)[$ ph(d)/((l-1) k Z) >= 1/((l-1) D^(w-1) C). $]
Apply (15), then (13), as on page 6.

Now $F_(g^(-1))(F_g(x))=x+2(g-1)$. Repeating this translation reaches two from every residue, since $w$ is prime. Stop on the first occurrence of two, even if it occurs halfway through a two-step move. No earlier input can give zero as its next residue. Induction backwards on this finite path proves that every $A_x$ is negligible.
#pagebreak()
== Fixing one modulus

Thus $l divides d$ is negligible for each fixed prime $l$, regardless of its weight. For every fixed $D$ the states with $d<=D$ are contained in the union of $d=1$ and the finitely many events $l divides d$ with $l<=D$. This contradicts (13). We have obtained
#eq(19)[$ "lim sup"_(Y->infinity) rho(K)<1. $]
No estimate on how rapidly a translation reaches two as $w$ grows is required. Each $w$ is fixed when applying (15).

= Moving the exponent below one

Since $Z->1$, fix $Y$ so that $M=Z K^("T")$ has spectral radius below one. Here the superscript denotes transpose. With $ind$ the vector of ones, $v=(I-M)^(-1) ind$ has entries at least one by the geometric series and satisfies $M v=v-ind$. Write $U=max_a v_a$, $kappa=1/(2U)$. Choose $0<r<1/2$ so small that $8 U C r<kappa/4$.

For an integer $B>Q$ let $calS_B$ be the integers of $calN$ having no prime factor above $B$, including one. Put
#eq(20)[$ M_(B,s)(a,b)=sum_(k in calS_B,k>1,b equiv 2-chi(k)k a " mod " Q) h(k) k^(-s). $]
At $s=1$ this matrix is at most $M$ entrywise. Fix $0<s_0<1$ with $sum_(p in calT)h(p)p^(-s_0)<infinity$, increasing $s_0$ if necessary. Choose an integer $B>Q$ large enough to have
#eq(21)[$ (1+4/B) M v <= (1-3 kappa/2) v, $]
#eq(22)[$ sum_(p>B,p in calT) h(p)p^(-s_0)
 +2sum_(k>B-2,k in calN) h(k)/k < kappa r/(4 U). $]
This uses (4) and the fixed vector $v$.
#pagebreak()
== The induction on the parent prime

At fixed $B$ all sums over $calS_B$ with weights $h(k) k^(-s)$ converge locally uniformly for real $s>0$ by the finite Euler product. Hence fix $s_0<s<1$ sufficiently close to one that
#eq(23)[$ (1+4/B) M_(B,s) v <= (1-kappa) v,
 quad sum_(k in calS_B) h(k) k^(-s)<=2 C, $]
and the bound in (22) holds with the second sum taken only over $calS_B$ at exponent $s$ and right side $kappa r/(2 U)$. We have used no convergence below one of the full series on the primes.

For integer $N>=B$ put
#eq(24)[$ W(N)=sum_(B<p<=N) v_(chi(p) p " mod " Q) h(p) p^(-s). $]
Assume $W(N-1)<=r$. The terminals above $B$ cost at most $U$ times the first sum in (22). For all other parents, replace $h(p)p^(-s)$ by the upper bound $(1+4/B)h(T(p)) T(p)^(-s)$. The map $p mapsto T(p)$ is injective, being the restriction of an involution on $calN$ above one.

Classify by the number of prime factors of $T(p)$ above $B$, counted with multiplicity. If there is none then $T(p)>B-2$ and the cost together with the terminals is at most $kappa r/2$ by the perturbed (22). If there is just one, call it $q$. In (6) we have $q<p$ and $k in calS_B$, $k>1$. For fixed $q,k$ at most one parent is possible. By (23) the resulting cost is at most $(1-kappa)W(N-1)$.

With two or more such factors, overcount by ordered lists. Their cost is bounded by
#eq(25)[$ 4U C sum_(j>=2) W(N-1)^j <=8U C r^2. $]
All children are strictly smaller than their parent. The three bounds sum to less than $r$. Starting at integer $B$ gives $W(N)<=r$ for all $N$, proving Theorem 2. #endproof
#pagebreak()
= One omitted pair and the tail of the descent

Write $R$ for the set of all lower twin endpoints at least five. For a finite $E ⊆ R$ define
#eq(26)[$ D_E(n)=sum_(r in R,r ∉ E) V_r(n) log r. $]
If $E$ is complete this is identically zero. Otherwise $h(n)=exp(-D_E(n))$ satisfies (3), since $V(p)=V(T(p))$ and any omitted root $r$ has $h(r)=1/r$. The terminal series converges at $s_0=1/2$, by comparison away from $E$ with twice the sum of $r^(-3/2)$ over integers. Theorem 2 therefore gives some $0<delta<1$ with
#eq(27)[$ sum_p exp(-D_E(p)) p^(-1+delta)<infinity. $]
The corresponding Euler product converges too. Indeed each local variable is at most $5^(-1+delta)<1$. It follows, even for integers, that
#eq(28)[$ \#\{n in calN:n<=x, D_E(n)<=delta/2 log n\}
 ll_(E) x^(1-delta/2). $]
Each counted integer contributes at least $x^(-1+delta/2)$ to the convergent series. Thus just one omitted pair forces a logarithmic amount of missing terminal mass except on a set of size bounded by a smaller power of $x$.

There is a useful caution about reversing this argument. The test $h$ is nontrivial in (3) precisely because we already have an omitted root. If $E$ is complete, the initial sum (4) diverges and the matrix proof cannot start. A proof of (27) independent of this assumption, for the list of all pairs through arbitrarily large cutoffs, would settle infinitude.
#pagebreak()
== Exceptional primes in a divisibility test

For $a,b in calN$ use the relation
#eq(29)[$ a ≼ b quad arrow.l.r.double quad V_r(a)<=V_r(b) quad (r in R). $]
Equivalently one may replace a prime factor by its mate or make the reverse substitution inside a product, asking whether $b$ can thereby become a multiple of $a$. The equivalence follows by descending both arguments to products of the lower twin endpoints [3, (38)].

Assume for now that $R$ is finite. For each $r in R$ apply Theorem 2 to $h(n)=exp(-V_r(n))$. The terminal series is finite. As in (28), after a finite union there are $c,delta>0$ for which
#eq(30)[$ \#\{p<=x:min_(r in R) V_r(p)<c log p\} ll x^(1-delta). $]
We also have the absolute bound
#eq(31)[$ sum_(r in R) V_r(a) log r <= C_1 log a. $]
Indeed the potential $log(q/2)$ decreases in total under a composite split because there are at least two children, and under replacement of an upper twin by its lower partner. At termination $log r ll log(r/2)$.

Take an integer $J>C_1/(c log 5)$. Outside the exceptions of (30), every $a<=p$ in $calN$ satisfies $V_r(a)<=J V_r(p)$ simultaneously for all $r$. In particular, if $R$ is finite then
#eq(32)[$ \#\{p<=x: exists a in calN, a<=p, "not" (a ≼ p^J)\} ll x^(1-delta). $]
This strengthens the finite-rank conclusion of [3, Theorem 3]. It uses the prime substitutions and the preceding matrix argument independently of the concentration theorem in that paper.
#pagebreak()
== A test using two nonterminal factors

For a fixed positive integer $J$ let $E_J(p)$ count squarefree products $a=q s$ in $(p/2,p]$ of two primes such that $T(q)$ and $T(s)$ are both composite and $a$ fails the comparison with $p^J$ in (29). The test inputs have no prime factor that is itself a twin endpoint.

*Theorem 3.* If the twin pairs are finite then some fixed integer $J>=1$ and $delta>0$ give
#eq(33)[$ sum_(X<p<=2X) E_J(p) ll X^(2-delta). $]
If the twin pairs are infinite, then for every fixed $J$ and $0<eps<1$,
#eq(34)[$ E_J(p) gg_(J,eps) p^(1-eps) $]
for all sufficiently large primes $p$.

The first claim follows from (32) and $E_J(p)<=p$. For the second let $L$ be an absolute exponent in Linnik's theorem [4] and take $alpha>0$ with $alpha L<eps/3$. Choose a fixed list of more than $2 J C_1/alpha$ distinct lower twin endpoints. By (31), for every $p$ some $r$ on the list satisfies
#eq(35)[$ J V_r(p)<(alpha log p)/(2 log r). $]
Set $j=floor((alpha log p)/(log r))$. Eventually $j>=2$ and $j>J V_r(p)$, uniformly over this fixed list. Linnik's theorem gives a prime
#eq(36)[$ q equiv 1 " mod " 6, quad q equiv 2 " mod " r^j,
 quad q ll (6 r^j)^L < p^(eps/2). $]
The two classes give one reduced progression. Now $T(q)=q-2$ is composite and $V_r(q)>=j$. Every prime $s$ in $(p/(2q),p/q]$ with composite mate gives a different failing product $q s$. Such $s$ exceed $q$ eventually. There are $gg p/(q log p)$ choices by the prime number theorem in the fixed reduced class $s equiv 1$ modulo six, $s equiv 2$ modulo 25. For these primes $s-2$ is composite. This proves (34). #endproof
#pagebreak()
= What would prove infinitude?

Theorem 3 gives the exact criterion
#eq(37)[$ "lim sup"_(X->infinity)
 (log(1+sum_(X<p<=2X) E_J(p)))/(log X)=2
 quad "for every fixed integer" J>=1. $]
Indeed the trivial upper bound on the sum is $O(X^2)$. If there are infinitely many pairs, sum (34) over the dyad and then let $eps$ decrease to zero. If there are finitely many, (33) rules out (37) at one exponent.

This does not require any prescribed rate of growth of the number of twin primes. In proving (34) the list of roots is chosen before sending $p$ to infinity, and its members can be arbitrarily far apart.

The unresolved direction is to force the lower growth in (37) using arithmetic information independent of the size of the root set. The proof on page 12 cannot supply it, since it begins with the availability of arbitrarily many roots. The contradiction in §4 proves a strict contraction for a nontrivial weight. It does not exclude a complete finite list of labels.

== A false positive from a single internal prime

There is a close analogue of (37) that can be proved with no assumption on the number of pairs. At a prime $t$ outside $calT$ let $N_t(n)$ count all visits to $t$ in the descent of the prime factors of $n$, with multiplicity. This function is completely additive. It obeys
#eq(38)[$ N_t(p)=N_t(T(p))+ind_(p=t). $]
Consequently $h(n)=exp(-N_t(n))$ meets (3). But $N_t$ does not respect the equivalence used for (29), since at $t$ there is an extra unit.

For every large dyad one can choose a single nonterminal $t$ such that replacing the failure condition in $E_J(p)$ by $N_t(a)>J N_t(p)$ gives the full exponent two, for every fixed $J$. Indeed there are $gg L^2/(log L)$ nonterminal primes $L^2<t<=2L^2$, where $L=log X$. Use the same fixed class modulo 150 as on page 12. Each tree on the dyad has $O(L)$ vertices, since its leaf count is $O(L)$ by (31) and each internal vertex has at least two children. Averaging thus yields a $t$ absent from all but an $o(1)$ proportion of the trees.
#pagebreak()
For each prime $p$ with such an absence, choose a prime $sqrt(X)<q<=2sqrt(X)$ in the reduced class
#eq(39)[$ q equiv 1 " mod " 6, quad q equiv 2 " mod " t. $]
There are $gg sqrt(X)/L^3$ choices by Siegel–Walfisz [5], uniformly in $t$. Now $q-2$ is composite and $N_t(q)>=1$. Choose a distinct prime $s$ in $(p/(2q),p/q]$ with composite mate, giving $gg sqrt(X)/L$ choices by the fixed progression used above. Each unordered pair arises at most twice, so summing over $p$ gives
#eq(40)[$ gg X^2/L^5 $]
apparent failures, all with $N_t(q s)>J N_t(p)=0$.

An explicit example shows why this is insufficient. The prime $863$ and $23 dot 37=851$ both descend to four copies of the label five. Indeed $865=5 dot 173$, $175=5^2 dot 7$, $25=5^2$ and $35=5 dot 7$. Yet $N_(23)(851)=1$ and $N_(23)(863)=0$. The product passes the original comparison even at $J=1$.

Thus even a test differing from the true prime recursion at one internal vertex per dyad can give the desired growth for the wrong reason. The comparison in (37) must be made after all internal vertices have been eliminated.

#heading(level:1,numbering:none)[References]

\[1\] K. Ford. #refu("https://arxiv.org/abs/1212.3498","Sieving by very thin sets of primes, and Pratt trees with missing primes"). Sections 3 and 4. The original descent uses prime factors of $p-1$.

\[2\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57 (2010). Upper sieve in fixed dimension.

\[3\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/34-twin-descent.pdf","The distribution of prime factors in the descent to twin pairs"). Working paper 34, pp. 1 and 13–14.

\[4\] T. Xylouris. #refu("https://arxiv.org/abs/0906.2749","On Linnik's constant"). We use only the existence of an absolute exponent for the least prime in a reduced class.

\[5\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53 (2004). Primes in progressions to logarithmic moduli.