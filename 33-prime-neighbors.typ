#set document(title:"Twin primes and products of rational numbers modulo cubes",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
#set page(width:595.28pt,height:775pt,margin:(x:65pt,top:57pt,bottom:60pt))
#set text(font:"Times New Roman",size:12.1pt,lang:"en",fill:rgb("#151b26"))
#show math.equation: set text(font:"STIX Two Math",size:12pt)
#set par(justify:true,leading:.73em,spacing:.97em)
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 33 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[Twin primes and products of rational numbers modulo cubes]
#v(.65em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.55em)
*Abstract.* We give a logarithmic density formula for ratios of neighboring composites. Its vanishing is equivalent to infinitely many twin primes, with no lower bound on their frequency. We also prove that representations of bounded logarithmic cost have density zero unconditionally. The outstanding question is whether the unrestricted representations have density zero.

= A test on composite pairs

Let $G$ be the multiplicative group of positive rationals supported on primes at least five. All sums and products indexed by $p$ are over primes. For a prime $p>=5$ let $T(p)$ be the unique one of $p-2,p+2$ coprime to six. For $X$ tending to infinity write
#eq(1)[$ y=6 floor(X^(2/3)/6)+1, quad H_y=⟨ p/T(p) : 5<=p<=y ⟩ ⊆ G. $]
Use the window $X^(3/4)<m<=X$ with probability $PP_X$ proportional to $1/m$. Put $A=6m-1$, $B=6m+1$. Let $S$ be the event that all prime factors of $A B$ are at most $y$. For large $X$, both endpoints in $S$ are composite.

*Theorem 1.* If $r$ is the total number of twin pairs with smaller member at least five, then
#eq(2)[$ lim_(X->infinity) PP_X (B/A in H_y G^3 | S)=3^(-r), $]
with $3^(-infinity)=0$. In particular even vanishing along a subsequence suffices for infinitude.

*Theorem 2.* For any fixed $K>0$, the conditional probability in (2) tends to zero if a representation is required of the form
#eq(3)[$ B/A=u^3 product_(5<=p<=y) (p/T(p))^(e_p),
 quad sum_(5<=p<=y) abs(e_p) log p<=K log X, $]
where $u in G$ and $e_p in ZZ$. The distinction between (2) and (3) concerns the cost before cancellation. The same exclusion holds for any positive $K=K(X)$ with $K=o((log log X) / (log log log X))$, as shown on page 8.
#pagebreak()
= Descending through the prime factors

If $T(p)$ is composite then each of its prime factors is at most $(p+2)/5<p$. Otherwise $T(T(p))=p$. In each twin pair keep only the generator $p/T(p)$ at the larger prime, calling the smaller prime a root. Call all primes at least five other than the roots pivots. Through $y$, all twin pairs are complete since $y equiv 1 "mod" 6$.

Give every root a distinct basis vector of a vector space over $FF_3$. Set $V(p)=V(T(p))$ on pivots and extend by complete additivity, with $V(2)=V(3)=0$. In prime order this always uses earlier values. Equivalently replace the ordinary valuation basis through $y$ by the roots and the ratios at pivots. The change of basis is triangular with diagonal one, already over the integers. Thus, on $S$,
#eq(4)[$ B/A in H_y G^3 quad arrow.l.r.double quad V(A)=V(B). $]
Outside $S$ membership is impossible. Indeed a prime above $y$ that occurs divides just one endpoint, and its exponent is one since $y^2>6X+1$ eventually.

The event $S$ has probability bounded away from zero. For $X^(3/4)<=t<=X$, the number of $m<=t$ with some prime above $y$ in $A B$ is at most
#eq(5)[$ 2t sum_(y<p<=6t+1) 1/p + O(pi(6t+1))
 <=(2log(3/2)+o(1))t. $]
Use the two residue classes at each prime, Mertens' theorem and the prime number theorem. Partial summation over the window gives $PP_X(S)>=1-2log(3/2)-o(1)>0$.

For the proof of (2), take any nontrivial character of a projection onto finitely many of the basis coordinates. Composing with $V$ gives a completely multiplicative function $f$ with $f^3=1$ and
#eq(6)[$ f(p)=f(T(p)) quad (p>=5 " prime"). $]
It differs from one on some prime at least five.
#pagebreak()
= The cubic characters

*Lemma.* For each Dirichlet character $chi$ the primes on which $f$ differs from $chi$ have divergent reciprocal sum.

Suppose otherwise. By primes in arithmetic progressions, every unit value of $chi$ is a cube root of unity. Pass to the primitive inducing character with conductor $d$. Let $E$ be the primes away from $6d$ where disagreement occurs. For $q>=5$ prime the Brun–Titchmarsh inequality [3] and partial summation give
#eq(7)[$ sum_(5<=p<=x,q divides p-2) 1/p ll (1+log log x)/q. $]
The range up to $2q$ costs $O(1/q)$. Above $2q$ integrate the bound $O(t/(q log(t/q)))$.

Fix any reduced class $a$ modulo $6d$ with $a equiv 1 "mod" 6$ and $a-2$ also a unit. Among primes $p$ in it we may avoid $q divides p-2$ for every $q in E$, and require $p ∉ E$, infinitely often. Indeed imposing the exclusions through $Q$ leaves a logarithmic prime density equal to
#eq(8)[$ 1/phi(6d) product_(q in E,q<=Q)(1-1/(q-1)). $]
This has a positive limit by the assumed convergence. By (7) the tail has upper density $O(sum_(q in E,q>Q)1/q)$, and the primes of $E$ themselves have density zero. Here prime density is measured with weight $1/p$ and denominator $log log x$.

Hence $chi(a)=chi(a-2)$ by (6). At a conductor prime $l>=5$, vary only that local class. The ratios $1-2/a$ run through all units unequal to one modulo $l$, including their lifts. Their quotients generate the full unit group, since for any unit $b$ one can choose $v$ with both $v,b v$ unequal to one modulo $l$. At three the ratios range over the coset $-1$ modulo three, so the character factors locally through modulus three. The local factors have order dividing three. The unit groups at three modulo three and at all powers of two admit no nontrivial cubic character. Thus $chi$ is principal.
#pagebreak()
To finish the lemma choose a prime $q_0>=5$ with $f(q_0)!=1$. Impose $p equiv 1 "mod" 6$ and $p equiv 2+q_0 "mod" q_0^2$. Repeat (7)–(8) for all other exceptional primes. We obtain $f(p)=1$ and $f(p-2)=f(q_0)!=1$, contrary to (6). #endproof

= The logarithmic average

By the lemma and Frantzikinakis [1, Proposition 6.1], $f$ is strongly aperiodic. In particular, for each fixed $D>=1$ and each fixed Dirichlet character $chi$,
#eq(9)[$ min_(abs(t)<=D X) sum_(p<=X)
 (1-"Re"(f(p) chi(p) p^(-i t)))/p -> infinity. $]
The version with $D X$ follows by applying the proposition at $D X$ and removing primes between $X$ and $D X$, of bounded reciprocal mass.

Use $f_X(n)=f(n)$ on integers with all prime factors at most $y$ and zero elsewhere. It is multiplicative. The sum in (9) changes by at most $sum_(y<p<=X) 1/p=O(1)$, uniformly in $t$. Consequently Tao's nonasymptotic logarithmic Elliott theorem [2, Theorem 1.3] gives
#eq(10)[$ EE_X f_X(B) overline(f_X(A))=o(1). $]
Indeed the forms $6m+1$ and $6m-1$ have nonzero determinant. The window parameter is $X^(1/4)$, and (9) applies simultaneously to the finitely many characters up to each fixed conductor bound.

Divide (10) by $PP_X(S)$. Fourier inversion gives conditional probability $3^(-k)+o(1)$ that the first $k$ chosen coordinates agree, for any fixed set of $k$ roots. If $r$ is finite take all $r$ coordinates. Otherwise first bound the upper limit by $3^(-k)$ and then let $k$ grow. This proves Theorem 1. #endproof

The argument says nothing about a relative error uniform in a growing number of coordinates. In particular, it does not by itself show that new coordinates exist.
#pagebreak()
= How long must a representation be?

Write $L=log X$. In (3) first combine inverse generators and reduce every exponent to $0,1$ or $-1$ modulo three, absorbing cubes in $u$. Transferring a lower twin generator to its upper partner raises its logarithmic weight by a factor less than two. Combining and reducing therefore costs at most $2K L$. The reduced exponents on the pivots are unique by triangularity.

For an integer coprime to six, start one tree at each prime factor, with multiplicity. At each pivot $v$ append the prime factors of $T(v)$ with multiplicity. A root is terminal. The coordinates of a number in the triangular basis are the numbers of visits to each prime in this forest, taken modulo three. Indeed the expansion at $v$ is exactly the substitution $v=(v/T(v))T(v)$. In the forest of $A,B$, give the two sides opposite signs. A prime appearing just once must be a pivot if (3) holds, and its reduced exponent then has absolute value one.

For any input at most $8X$ the forest has $O(L)$ vertices. To see this, assign a prime $v$ potential $log(v/2)$. At every split into two or more children the potential drops by at least $log(2v/(v+2))>=log(10/7)$. The potential of a terminal vertex is bounded below by $log(5/2)$. A single-child step only goes from a larger twin to a terminal vertex. These bounds control every type of vertex.

Fix a positive integer $h$ and put $Z=exp(sqrt(L))$. Let $D(b)$ be the set of primes visited at any depth from the integer $b$ coprime to six. Write $R_h(t)$ for the primes $v<=8X$ from which $t$ can be reached in at most $h$ steps, allowing zero steps. Then
#eq(11)[$ sum_(v in R_h(t)) 1/v ll_h L^h/t. $]
For a reverse step from $t$ the possible parents have the form $j t plus.minus 2$ with $j>=1$. Their reciprocal sum is $O(L/t)$ by the harmonic sum alone. Iterate, including the shorter paths. All the factors implicit in $ll_h$ here may be bounded by $C^(h+1)$ with absolute $C$, by summing the geometric bounds for the individual lengths.
#pagebreak()
== Excluding repeated visits

Fix $0<delta<1/20$. Consider a prime $p$ dividing $A$ with
#eq(12)[$ X^delta<p<=X^(1/20). $]
Except on a set of probability $o(1)$ in $S$, every vertex $t>Z$ in the first $h$ generations from any such $p$, including $p$ itself, occurs exactly once in the entire forest. The second occurrence could be arbitrarily deep. We give the details.

First discard $p^2 divides A$ by summing $O(1/p^2)$ over (12). Another initial prime $r$ of $A B$ has $r<=y$ on $S$. For distinct $p,r$, the probability that $p divides A$ and $r divides A B$ is $O(1/(p r))$ by the Chinese remainder theorem on each dyad, since $p r ll X^(1/20+2/3)=o(X^(3/4))$. Therefore the probability of a repeated visit from a different initial prime is at most
#eq(13)[$ ll sum_(r<=y) 1/r sum_(t in D(r), t>Z)
 sum_(p in R_h(t)) 1/p ll_h L^(h+2)/Z. $]
The outer variable in (13) is a prime at least five.

Now suppose two paths from $p$ reach the same $t>Z$. At their first split $v$ write $T(v)=a b$ where $b$ is the child on the short path and $a$ includes all its siblings. Necessarily $t in D(a)$ and $b in R_h(t)$. This includes the case of two equal children in different positions. For fixed $a,b$ there are at most two choices of $v$, with $1/v ll 1/(a b)$. Hence the reciprocal sum over possible $v$ is at most
#eq(14)[$ ll sum_(a<=7X) 1/a sum_(t in D(a),t>Z)
 sum_(b in R_h(t))1/b ll_h L^(h+2)/Z, $]
where $a$ is coprime to six. By (11) the climb back to $p$ costs at most another $O_h(L^h)$ factor. The probability that $p divides A$ is $O(1/p)$. This proves the assertion.
#pagebreak()
== Preserving the logarithmic mass

Put $J=L^(1/(4h))$. Write $Omega$ for the number of prime factors with multiplicity. Up to depth $h-1$ from the primes in (12), the probability of meeting a pivot with more than $J$ children is $o(1)$. Indeed
#eq(15)[$ sum_(v<=7X, Omega(T(v))>J) 1/v
 ll 2^(-J) sum_(n<=8X, gcd(n,6)=1) 2^(Omega(n))/n
 ll 2^(-J) L^2. $]
Here $v$ runs through primes at least five. The last bound follows from the product of $(1-2/p)^(-1)$ for primes from five to $8X$. Use (11) to return to (12), costing $O_h(L^h)$.

The number of distinct prime divisors of $A$ in (12) has mean
#eq(16)[$ M_delta+o(1), quad M_delta=log(1/(20delta)), $]
and variance at most $M_delta+o(1)$, by the first two moments. In detail, on each dyad the class counts for a prime or two distinct primes have main proportions $1/p$ and $1/(p q)$. The sum of rounding errors is negligible since the products are at most $X^(.1)$. Partial summation gives the same assertions for the logarithmic window. Hence the probability of having no such divisor is at most $1/M_delta+o(1)$.

Take any $p$ in (12) after excluding these exceptional events. Prune its tree each time a child at most $Z$ is reached. If (3) holds, no retained vertex through depth $h$ is terminal, by the uniqueness of visits. There are $O_h(J^h)$ vertices through that depth before counting descendants of the pruned branches. The total logarithm lost at the cuts is at most
#eq(17)[$ O_h(J^h log Z)=O_h(L^(3/4)). $]
At each retained split the sum of logarithms changes before pruning by $log(T(v)/v)=O(1/Z)$. Thus every generation through $h$ has logarithmic mass at least $delta L/2$ for large $X$.
#pagebreak()
Every retained prime has a unique occurrence, hence a nonzero reduced exponent. Thus the reduced cost is at least
#eq(18)[$ (h+1) delta L/2. $]
For each fixed $delta$ take $h>4K/delta$ before letting $X$ tend to infinity. Equations (13)–(17) bound the upper limit of the probability of (3) by $1/M_delta$. Send $delta$ to zero, and use (5) to condition on $S$. This proves Theorem 2. #endproof

*Growing depth.* Set $s=log L$ and $h=floor(s/(12 log s))$. The two repeat bounds including the climb are $O((C L)^(2h+4)/Z)=o(1)$. The branching exception costs $O((C L)^(h+2)2^(-J))=o(1)$ since $J>=s^3$. There are at most $2J^h$ vertices through level $h$ in the pruned tree including cut children, so (17) still applies. For fixed $delta$, (18) exceeds $2K(X)L$ eventually if $K(X)=o(s/log s)$. Then send $delta$ to zero.

= The order of the limits

Let $P_X(K)$ denote the conditional probability of (3). The two results give
#eq(19)[$ lim_(K->infinity) lim_(X->infinity) P_X(K)=0,
 quad lim_(X->infinity) lim_(K->infinity) P_X(K)=3^(-r). $]
The limits commute precisely when there are infinitely many twin primes. If there is a last twin pair, then for every fixed $K$ a positive limiting proportion of the smooth pairs have representations, all of cost greater than $K log X$.

The tree-size bound allows reduced cost of order $L^2$. Cancellation among small descendants after both paths grow long remains uncontrolled. The estimates do not establish that the limits commute.

#heading(level:1,numbering:none)[References]

\[1\] N. Frantzikinakis. #refu("https://arxiv.org/abs/1606.08420","An averaged Chowla and Elliott conjecture along independent polynomials"). Proposition 6.1.

\[2\] T. Tao. #refu("https://arxiv.org/abs/1509.05422","The logarithmically averaged Chowla and Elliott conjecture for two-point correlations"). Theorem 1.3.

\[3\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53 (2004). Prime number theorem in progressions and the Brun–Titchmarsh inequality.