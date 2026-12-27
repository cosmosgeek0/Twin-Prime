#set document(title:"Avoiding small primes along every branch of the descent",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 40 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[Avoiding small primes along every branch of the descent]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* We count primes whose descent stays above a fixed cutoff along every branch for a prescribed number of generations. We prove an unconditional upper bound for trees that continue to split, and isolate the contribution of paths reaching a twin pair early. Assuming the marked comparison of Hughes, the logarithmic exponent for continuing trees is sharp even when we prescribe a return to every small prime at the next generation. Thus this construction cannot contradict the existence of a last pair.

= Primes that stay above a cutoff

Unless stated otherwise prime variables are at least five. For a prime $p$ set $T(p)=p-2$ if $p equiv 1$ modulo six and $T(p)=p+2$ otherwise. The children of $p$ are the prime factors of $T(p)$ with multiplicity. If $T(p)$ is prime, call $p$ terminal. Here we continue across a terminal pair by moving to the other endpoint, so the path alternates. Write $calT$ for the terminal primes.

Fix $B>=7$. Set $S_1=R_1=\{p:p>B\}$ and define
#eq(1)[$ S_(j+1)=\{p>B: q divides T(p) => q in S_j " for every prime " q\}, $]
#eq(2)[$ R_(j+1)=\{p>B:p ∉ calT, q divides T(p) => q in R_j " for every prime " q\}. $]
Thus $S_h$ requires every vertex at depths zero through $h-1$ to exceed $B$. The subset $R_h$ also requires a composite mate at every vertex at depths zero through $h-2$. Both sequences are nested. If $B$ is above the last twin endpoint, $S_h=R_h$ at every depth.

Put $L=log X$. For any set $E$ let $N(E)$ count its members in $(X,2X]$. All depths in this paper are fixed before $X$ tends to infinity.
#pagebreak()
= Main results

Put
#eq(3)[$ c=product_(5<=l<=B)(1-1/(l-1)), quad alpha_h=h-1-c $]
with $l$ prime. We have $0<c<1$.

*Theorem 1.* For $h>=3$,
#eq(4)[$ N(R_h) ll_(B,h) X/L^(alpha_h). $]
In fact this bound holds for the larger subset of $S_h$ where the path following the largest prime factor at each step makes at least $h-3$ composite splits before stopping at a terminal. Without this restriction, for $h>=4$,
#eq(5)[$ 0<=N(S_h)-N(calT) ll_(B,h)
 X/L^(alpha_h)+sum_(j=1)^(h-4) X/L^(j+2). $]
The sum is empty when $h=4$. Here and below take $X>B+2$, so both members of any pair met at the starting prime exceed $B$.

*Theorem 2.* Assume the comparison of Hughes [1, Theorems 12 and 36] in the form stated on page 5. For $h>=3$,
#eq(6)[$ N(R_h∖S_(h+1))=X L^(-alpha_h+o(1)). $]
The lower count can require that from *each* vertex at depth $h-2$ there be a two-step path to *each* prime from five through $B$. The upper estimate in (4) and the separation in (5) do not depend on the preprint.

A last pair would force $N(S_h) ll_(B,h) X/L^(alpha_h)$ for every sufficiently large fixed cutoff. The proof of (6) reaches that logarithmic exponent using only primes which must leave the set one generation later. The distinction matters because $alpha_h$ increases by one at each step, whereas every terminal starting prime is retained indefinitely once both endpoints exceed the cutoff.

= The cost of a continuing path

The set $S_2$ is, up to finitely many primes, a union of reduced classes of relative size $c$. Indeed for each orientation and each prime through $B$ from five onward, precisely one nonzero class must be excluded. By the prime number theorem in fixed progressions and partial summation,
#eq(7)[$ sum_(q<=z,q in S_2) 1/q=c log log z+O_B(1). $]
#pagebreak()
== A convergent product

To count $S_3$ sieve $p$ and remove the forbidden divisors of $T(p)$ outside $S_2$. At every prime $l>=5$ this excludes one class and at $l ∉ S_2$ one additional class. Separate the two orientations. The upper sieve [2, Theorem 2.4] and (7) give
#eq(8)[$ N(S_3) ll_B X/L^(2-c). $]
One may sieve up to a sufficiently small fixed power of $X$, with level $X^(1/4)$, since the rounding error per squarefree modulus $d$ is at most $2^(omega(d))$. In particular, for the multiplicative semigroup $calM$ generated by $S_3$, including one, and any $0<beta<1-c$,
#eq(9)[$ sum_(d in calM) (2^(Omega(d))(1+log d)^beta)/d < infinity. $]
Here $Omega$ counts factors with multiplicity. Partial summation in (8) gives convergence of $sum_(q in S_3)(log q)^beta/q$. Expand the product with local ratios $2/q$ and use $(log d)^beta<=sum_(q^a ∥ d) a(log q)^beta$ to obtain (9).

== Following the largest child

Let $k=h-3$. Suppose $p_0 in S_h$ makes $j<=k$ consecutive composite splits along the largest-child path. Write
#eq(10)[$ p_i=d_i p_(i+1)+2 epsilon_i, quad d_i>=5, quad epsilon_i in \{-1,1\} quad(0<=i<j). $]
Every $d_i$ lies in $calM$, since the remaining children belong to $S_(h-i-1) ⊆ S_3$. Put $D=product_(i<j) d_i$ and $Y=X/D$. Iterating (10) shows $abs(p_j-(p_0)/D)<=1/2$, by the geometric series with ratio $1/5$. Moreover
#eq(11)[$ L<=log p_0<=log(3Y) product_(i<j)(2+Omega(d_i)). $]
Indeed $d_i<=p_(i+1)^(Omega(d_i))$ by the largest-child choice. This retains control even when the last variable is small.
#pagebreak()
== The simultaneous upper sieve

Fix the multipliers and signs in (10). In the variable $v=p_j$ each $p_i$ is an integral affine form. Their normalized constant terms are distinct. Indeed for two indices $i<i'$ the difference is proportional to
$ sum_(t=i)^(i'-1) (2 epsilon_t)/(d_t dots.h.c d_(i'-1)). $
The last summand in absolute value exceeds the sum of the preceding absolute values. Also every normalized constant term lies in $[-1/2,1/2]$. Thus adding the form $v plus.minus 2$ creates no proportional pair. All leading coefficients and pairwise determinants are nonzero and their absolute product is at most $(3D)^(O_h(1))$.

For $j=k$ the prime $v$ belongs to $S_3$. Sieve the $j+1$ prime forms simultaneously and exclude divisors outside $S_2$ from $v plus.minus 2$ with the proper orientation. For $1<=j<k$ where $v$ is the first terminal, sieve the $j+1$ prime forms and $v plus.minus 2$ for primality. We may sum over both signs for the last constraint. The resulting bounds, with $b=alpha_h$ in the first case and $b=j+2$ in the second, are
#eq(12)[$ ll_(B,h) Y/(log(3Y))^b (1+log log(3D))^(O_h(1)). $]

Indeed outside primes dividing the product above there are $j+1$ distinct excluded classes, and a further class at every required prime. Ignore the finitely many sieving primes through $2(j+2)$. Use (7) and [2, Theorem 2.4] at level $Y^(1/4)$ with sifting limit a sufficiently small fixed power of $Y$. The rounding sums of $(j+2)^(omega(d))$ are negligible. The cost of ignoring the exceptional primes follows by Mertens' theorem, splitting at $(log(3D))^2$. Bounded $Y$ uses the trivial count.

By (11) the denominator loss on replacing $log(3Y)$ by $L$ costs at most $product_(i<j)(2+Omega(d_i))^b$. This is bounded by a constant times $product_(i<j)2^(Omega(d_i))$. The other loss in (12) is absorbed by $product_(i<j)(1+log d_i)^beta$ for any fixed $0<beta<1-c$. Summation by (9) proves (4) and (5). #endproof
#pagebreak()
= Input for the lower bound

We state the hypothesis in the form needed. For $x$ large put $u=log x$. Let $Lambda$ be the von Mangoldt function, $Lambda'$ its restriction to primes, and
#eq(13)[$ Lambda_w(n)=product_(l<=w) l/(l-1) ind_(l ∤ n) $]
over all primes, now including two and three.

*Marked comparison [1, Theorems 12 and 36].* For each fixed $A>0$ there are $K>=1$, $B_0$ and $C_0$ such that the following holds. Use prime bands
#eq(14)[$ e^(v_i)<l<=e^(2v_i), quad v_(i+1)=16v_i,
 quad C_0 log u<=v_1<=u^(1/10), $]
with $2v_i<=u^(1/4)$. From any $K$ bands form the set $calA$ of products of one prime from each band. For any $xi(a)$ which factors into weights bounded by one in modulus on the individual band primes, and $u^(B_0)<=w<=exp(u^(9/10))$, use
#eq(15)[$ sum_n abs(sum_(a in calA, x<a n-2<=2x)
 xi(a)(Lambda-Lambda_w)(a n-2)) ll_A x u^(-A). $]
These are the parameters $2,1/4,1/10$ and shift two in [1]. We assume (15) with the indicated freedom of the starting band. The argument below does not independently verify the preprint.

== Strategy and congruences

We prove (6) by induction in the stronger form that the primes counted on the lower side can be required to be $-1$ modulo any fixed primorial $W$ containing all primes through $max(B,2h+10)$. For the initial supply $R_2$, every prime $l equiv -1$ modulo $W$ has $T(l)=l+2 equiv 1$ modulo $W$. Discarding the terminal primes leaves density $1/ph(W)$ among all primes by the twin upper sieve. We may impose the stated two-step property on these initial primes. We explain this strengthening next.
#pagebreak()
= The chain and its factors

Let $m=h-2$. Use the following integers, whose primality will be imposed in order.
#eq(16)[$ p_i=a_i p_(i+1)-2 quad(0<=i<m-1),
 quad p_(m-1)=a_(m-1)b l-2. $]
Here $l$ is prime and $b<=X^(1/10)$ is supported on $R_2$, with $b equiv 1$ modulo $W$. Each $a_i$ is a product of an odd number of primes from $R_(h-i-1)$, all congruent to $-1$ modulo $W$.

Call a prime $s$ suitable if $s>B$, $s equiv 1$ modulo six and $s equiv 2$ modulo every prime from five through $B$. Choose a suitable $s$ above all prime factors of $W$. Write $W'$ for the primorial through $s$. Require each band prime to be $-1$ modulo $W'$. Also require $l equiv -1$ modulo $W'/s$ and $l equiv -2$ modulo $s$. Then $l+2$ is divisible by $s$ but coprime to $W$, giving $l in R_2$ for large $l$.

== Choosing the bands in order

At step $i$, suppose all earlier sieve polynomials have divisor supports through $L^(E_j)$, $j<i$, as constructed on page 8. Take
#eq(17)[$ E=sum_(j<i) E_j, quad A_i>2E+2m+10. $]
Use (15) at accuracy $A_i$ and denote its constants by $K_i,B_i,C_i$. Choose $w_i=L^(beta_i)$ with $beta_i>B_i+1$, strictly increasing with $i$. Take the first $K_i$ bands in (14), adding one further band if $K_i$ is even. This last band, when used, is kept in the cofactor. Start at $v_1=D_i log L$ for a sufficiently large fixed $D_i$, so the band primes exceed every preceding support, band and cutoff, and also $w_i$. All these choices are admissible for $x=X/L^(O(1))$, since $log x ∼ L$.

Use primes between $e^v$ and $2e^v$ in each band, with $v$ the lower logarithmic endpoint. Impose the strengthened induction hypothesis within each slot at its own depth. Each such range has reciprocal mass at least $L^(-o(1))$ after the required restrictions by the induction hypothesis, or the initial $R_2$ assertion at the enlarged, still fixed primorial. Indeed $e^v$ is a fixed power of $L$. The reciprocal mass is also bounded. Consequently
#eq(18)[$ L^(-o(1))<=sum_(a_i) 1/a_i ll_h 1. $]
The $a_i$ are uniquely factored into their chosen slots. The extra two-step property for the initial supply is proved on page 7.
#pagebreak()
== Forcing the exit in the next generation

Take $D$ so large that $L^D$ exceeds every band and model cutoff of (16). Every prime from five through $B$ divides $T(s)$. Require $b=r b'$ with a prime
#eq(19)[$ L^D<r<L^(2D), quad r equiv 1 "mod" (W'/s), quad r equiv 2 "mod" s. $]
By the prime number theorem in fixed progressions their reciprocal sum is bounded below by a positive constant. We have $r in R_2$ because $T(r)=r-2$ is composite and coprime to $W$. But $r ∉ S_3$, since $s ∉ S_2$.

Take $b'$ squarefree on primes in $R_2$ with the two-step property between $L^(3D)$ and $X^(1/(100 log L))$. Require the number chosen in each allowed unit class modulo $W'$ to be a multiple of its multiplicative order. Thus $b' equiv 1$ modulo $W'$. The reciprocal sum of available primes in each allowed class is
#eq(20)[$ H=(log L)/ph(W')+o(log L). $]
Indeed $S_2$ is specified by residue classes modulo $W'$ except at small primes. Requiring a suitable divisor of $T(q)$ removes a set of relative density zero from each allowed class of primes $q$. Indeed for a finite list of suitable primes $t$ outside $W'$, the proportion missing them all tends to $product_t(1-1/(t-1))$ by the Chinese remainder theorem and prime distribution in fixed progressions. This product tends to zero by divergence of the reciprocal sum on the suitable progression. Partial summation gives (20). This argument also applies to the initial band primes. Removing terminal primes costs bounded reciprocal mass by Brun's theorem.

Choose the largest multiple $j<=H$ of the corresponding order. The sum of reciprocals of unordered products of these $j$ primes is at least $(1-o(1))H^j/j!$. In ordered tuples, the relative cost of repetitions is at most $binom(j,2) sum_q q^(-2)/H^2=o(1)$ over the available primes. Stirling's formula gives logarithm $H+o(log L)$ for the resulting sum. Summing (20) over the classes gives $(c+o(1))log L$. In particular the number of factors is at most $2log L$ and $b<=X^(1/10)$ for large $X$. We obtain
#eq(21)[$ sum_b 1/b=L^(c+o(1)). $]
The upper bound follows by the full Euler product on the same primes. The disjoint sizes uniquely identify $r$ and $b'$.

Modulo $W'/s$ all forms $p_i$ are $-1$. Modulo $s$ we have $b equiv 2$, so $p_(m-1) equiv 2$. The preceding forms alternate between $-4$ and $2$ modulo $s$. Thus all are units at every prime of $W'$.
#pagebreak()
= A lower weight for the successive sieves

Ignore primes dividing $W'$ in every sieve, since each form in (16) is already a unit there. Use common blocks of primes
$ exp(2^j)<v<=exp(2^(j+1)) $
for $j>=0$, intersected at level $i$ with $v<=w_i$. Let $J_i$ be the last block index used. For a block $e=(i,j)$ write $N_e$ for the number of its primes dividing $p_i$. Choose a sufficiently large integer $R$ depending only on $m$ and set
#eq(22)[$ k_e=2(R+J_i-j), quad U_e=sum_(a=0)^(k_e)(-1)^a binom(N_e,a),
 quad D_e=binom(N_e,k_e). $]
Bonferroni gives $U_e>=t_e>=U_e-D_e$ for $t_e=ind_(N_e=0)$.

For a collection $E$ of blocks already treated define
#eq(23)[$ G_E=product_(e in E) U_e-sum_(e in E) D_e product_(f in E,f != e) U_f. $]
Start with $G_(emptyset)=1$. For each new block $g$,
#eq(24)[$ G_E t_g >= G_(E union \{g\}). $]
In the difference, the term with all earlier $U$ factors contains $t_g-U_g+D_g>=0$. Each term with a previous $D$ contains $U_g-t_g>=0$. This sign check permits successive lower bounds even when $G_E$ takes negative values.

Expanding at level $i$ uses squarefree divisors $d_i$ of $p_i$ with
#eq(25)[$ log d_i<= sum_(j<=J_i) k_((i,j)) 2^(j+1) ll (R+1)log w_i. $]
This defines a fixed $E_i$ in (17) such that $d_i<=L^(E_i)$. A divisor selects its subset uniquely within each block. Hence after combining (23) the coefficient of any divisor tuple is bounded by one plus the number of blocks, which is $L^(o(1))$. The choice of $R$ on page 10 is independent of the band exponents and the number of blocks.
#pagebreak()
= Transferring the prime conditions

Sum over the specified $a_i,b$ and primes $l$ in the prescribed class modulo $W'$, restricting $X<p_0<=2X$, with weight
#eq(26)[$ (log l) product_(0<=i<m) Lambda'(p_i). $]
In this range $l>X^(4/5)$ for all sufficiently large $X$. Write $P_i=product_(j<i)a_j$. The condition on $p_0$ puts $p_i$ in $(X/P_i,2X/P_i]$ up to shifts bounded in terms of $h$, by (16).

Replace the factors in order starting with $i=0$. The earlier factors have been replaced by their model normalizations $product_(v<=w_j) v/(v-1)$ times (23) for all preceding blocks jointly. Keep the later factors as $Lambda'$. Fix the earlier $a_j$ and a divisor tuple from (23). Write $a_i=e_i v$ where $v$ contains the $K_i$ active slots and $e_i$ is the extra factor or one. In (15) take $x=X/P_i$ and cofactor
#eq(27)[$ n=e_i p_(i+1) " if " i<m-1, quad n=e_i b l " otherwise". $]
The cofactor determines the remaining variables on the nonzero support of the later weights. In the first case its unique prime factor above $X^(4/5)$ is $p_(i+1)$. Repeatedly factor the next mate to recover subsequent marks and primes. At the last level the bands, $b$ and $l$ occupy disjoint size ranges.

Each earlier divisibility condition is a congruence on $v n$. For fixed $n$ the combined indicator is a function on the units $v$ modulo the least common multiple of the $d_j$, of size at most $L^E$. Expand it in at most $L^E$ Dirichlet characters with coefficients of modulus at most one depending on $n$. Each character times the slot restrictions is an allowed product mask. Take absolute values in the cofactor after this expansion.

The divisor tuples cost at most $L^E$, and the remaining weights at most $O_h(L^m)$ times $L^(o(1))$ for previous normalizations. Thus the total comparison error at step $i$ is
#eq(28)[$ ll X L^(2E+m-A_i+o(1)), $]
using (18) for the sum over earlier choices.
#pagebreak()
Displaced endpoints and the higher prime powers in replacing $Lambda'$ by $Lambda$ cost $X^(1/2+o(1))$ at each step. Indeed each affected integer has $X^(o(1))$ factorizations into the indicated active slots and cofactor, and all remaining losses are fixed powers of $L$. After comparison use (24) for the blocks of the new model. All unprocessed weights are nonnegative. The total error of these operations is $o(X)$ by (17).

= Summing the lower weight

At fixed $a_i,b$ the last variable $l$ runs over an interval of length $Z=X/(b product_i a_i)$. Apply Siegel–Walfisz [3] to (23) in this variable. By (25) only a fixed power of $log X$ occurs in the moduli. The resulting weighted sum equals
#eq(29)[$ Z/ph(W') EE G_E +O_A(Z L^(-A)) $]
for every fixed $A$, taking sufficient accuracy before summing the expansion. In this expectation $l$ is independently uniform on the units at each sieving prime by the Chinese remainder theorem.

For a prime $v$ in any active block, every relevant form is affine in $l$ with invertible leading coefficient modulo $v$. Indeed at level $i$ all factors of $b$ and $a_i,...,a_(m-1)$ exceed $w_i$. At most $m$ reduced residues are forbidden, even if several forms coincide. For one common block $j$ let $Q_j$ be the probability of no hit at any of its active levels. Then $Q_j gg_m 1$ since $v>2m+2$ and the sum of reciprocals in one block is bounded.

Within this block each $N_e$ has bounded exponential moments of every fixed order by independence over primes and the same reciprocal bound. From $2^(k_e) D_e<=3^(N_e)$ we obtain $norm(D_e)_m ll_m 2^(-k_e)$. As $U_e<=1+D_e$, Hölder bounds the expectation of a product with a single $D_e$ and all other $U$ factors in this block by $O_m(2^(-k_e))$. The expectation of the upper product in the block is at least $Q_j$. Factor the distinct blocks in (23) by independence. Choosing $R$ large in (22) makes the sum of relative errors at most one half, because $sum_e 2^(-k_e) ll m 4^(-R)$. Hence
#eq(30)[$ EE G_E >= 1/2 product_j Q_j. $]
#pagebreak()
== Returning to prime counts

For each prime $v$ outside $W'$ let $r_v$ be the number of levels whose sieve includes $v$. The local joint survival probability is at least $1-r_v/(v-1)$. Multiplying by the model normalizations gives at this prime a factor at least
#eq(31)[$ (1-r_v/(v-1))(1-1/v)^(-r_v)=1+O_m(1/v^2). $]
All factors are positive. Hence their product is bounded below by a positive constant, uniformly in the chosen coefficients. Primes dividing $W'$ contribute only fixed normalization factors. In (29) one may take $A$ large enough to absorb the normalizations, whose product is at most $O_m((log L)^m)$ with fixed band parameters.

Summing over the $a_i$ and $b$ using (18) and (21) now gives a lower bound for (26) of
#eq(32)[$ gg_(h,W) X L^(c-o(1)). $]
The use of (15) at each step has cost $o(X)$, which is absorbed since $c>0$. Each weight in (26) is $O_h(L^(m+1))$. There is no multiplicity loss in counting the resulting starting primes. Factor $p_0+2$ and follow the unique large prime at every step, recovering each slot in its disjoint band. At the final step the remaining factors below $X^(1/10)$ outside the bands give $b$, and the prime above $X^(4/5)$ gives $l$.

Every $p_i$ has composite mate. Reading (16) backwards, its children are in $R_(h-i-1)$, beginning with $R_2$ at $i=m-1$. Hence $p_0 in R_h$. All children of $p_(m-1)$ have the two-step property, including $r$ and $l$ by the choice of $s$. For children in earlier bands it holds at the required depth inside their own trees by induction. Thus each vertex at depth $m=h-2$ reaches every prime from five through $B$ two steps later. In particular $p_0 ∉ S_(h+1)$. We have proved the inductive lower bound, since $m+1-c=h-1-c$. The upper bound (4) completes the proof of Theorem 2. #endproof
#pagebreak()
#heading(level:1,numbering:none)[Where the last-pair assumption enters]

At depth four, (5) becomes
#eq(33)[$ N(S_4)=N(calT)+O_B(X/L^(3-c)). $]
At every fixed depth $h>=5$, (5) gives
#eq(34)[$ N(S_h)=N(calT)+O_(B,h)(X/L^3). $]
These are unconditional absolute error bounds. No asymptotic for $N(calT)$ is being used. We count endpoints from five onwards, with both endpoints counted when both are in the dyad.

There is also a restriction on any constant-factor improvement to (6). For $h>=4$, the contribution to $N(R_h)$ from paths with $D>Z$ in (10) is $o_(Z->infinity)(X/L^(alpha_h))$ uniformly in $X$, by the convergent majorant in (9)–(12). Hence a positive upper limit for $(N(R_h)L^(alpha_h))/X$ would force a fixed tuple of multipliers and signs on infinitely many primes. Even at $h=4$ this requires infinitely many primes $q$ for which $d q plus.minus 2$ is prime at one fixed $d>=5$ and one fixed sign. In (16) every initial marked multiplier grows with $X$.

If all terminal primes are below $B$, the first alternative in the upper sieve applies throughout, and the stronger exponent $h-1-c$ holds for the entire population. The proof of the lower bound forces a genuine factorization at every stage to which the marked comparison is applied. It consequently stays inside that first alternative regardless of the number of terminal primes.

In particular, even the exact logarithmic order in (6) is compatible with a last pair. Replacing a split by a unit cofactor would identify two of the linear forms in the upper estimate. It would also assert primality of the mate at that stage. The construction supplies no such step. The contradiction with a last pair remains unresolved.

#heading(level:1,numbering:none)[References]

\[1\] S. D. Hughes. #refu("https://arxiv.org/abs/2612.15815v1","Two-point Chowla and multiplicative functions at shifted primes"). Preprint, 2026. Theorems 12 and 36 and the band definition in §2.

\[2\] K. Ford. #refu("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes. Upper sieve in Theorem 2.4 and bounds for prime patterns.

\[3\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53 (2004). Siegel–Walfisz and prime distribution in fixed residue classes.

\[4\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/39-random-descent.pdf","The first steps of a random descent to twin primes"). Working paper 39. There a single random path is followed. Here (1) and (2) constrain every branch.