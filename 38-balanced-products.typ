#set document(title:"Prescribing terminal counts in balanced prime products",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 38 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[Prescribing terminal counts in balanced prime products]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* Assuming specified estimates of Hughes, we prescribe an exact difference of terminal vectors between a prime and a product of two comparable primes. We can independently prescribe the terminal multiplicities at the first split of each of the three primes. A small difference does not automatically give a small first witness. We locate the obstruction in the common factors of the three shifted products.

= Definitions

Use positive integers coprime to six. Unless otherwise specified, prime inputs are at least five. Put $chi(n)=1$ when $n equiv 1$ modulo six and $chi(n)=-1$ otherwise. For $n>1$ set
#eq(1)[$ T(n)=n-2 chi(n). $]
This is an involution. A prime $p$ is terminal when $T(p)$ is prime. Its label is $min(p,T(p))$. Let $calT$ be the set of terminal primes and $R$ the set of labels.

For a nonterminal prime split $T(p)$ into its prime factors with multiplicity, continuing recursively at each nonterminal factor. The factors are smaller than $p$. Write $V(p)$ for the vector of terminal counts after all splits. Extend $V$ completely additively, so $V(p)=V(T(p))$. Define
#eq(2)[$ F_(r)(n)=nu_r(n)+nu_(r+2)(n), quad D(p)=F(T(p)), $]
where $nu_r$ denotes ordinary prime multiplicity. Thus $D$ at a nonterminal prime counts only those factors which are already terminal at the first split. It can vanish when $V$ is nonzero.

Write $norm(z)_(star)=sum_(r in R) abs(z_r) log r$ for integer vectors of finite support. The symbol $e_r$ denotes the unit vector at $r$. Put $L=log X$.
#pagebreak()
= The exact comparison

*Theorem 1.* Assume the comparisons of Hughes [1, Theorems 3, 12 and 36]. Fix $C>0$. For any signed integer vector $z$ and nonnegative integer vectors $P,Q,S$ on $R$ satisfying
#eq(3)[$ norm(z)_(star)+norm(P)_(star)+norm(Q)_(star)+norm(S)_(star)<= C log L, $]
there are $X^(2-o(1))$ distinct pairs $(p,q s)$, where all three primes are nonterminal, with
#eq(4)[$ X<p<=2X, quad p/2<q s<=p, quad q<s, quad q,s asymp sqrt(X), $]
#eq(5)[$ V(q s)-V(p)=z, quad D(p)=P, quad D(q)=Q, quad D(s)=S. $]
The equality is in the entire vector, including all coordinates outside the four specified supports. The data may depend on $X$. If $R$ is finite, only Theorems 12 and 36 are needed.

For example, we may take $z=e_5$ and $P=Q=S=0$. The product gains exactly one copy of five. Neither factor nor the target exhibits any terminal prime at the first split. This distinguishes full counts from the direct incidences in [3, (33)].

The exact formula in [4, (24)] involved a bounded multiple and an additional vector from one bounded prime. Here the change is prescribed with neither ambiguity, and the two factors are on the square-root scale. The new analytic input is a comparison for almost all cofactors from a recent preprint. We use the statements on pages 5 and 10 as hypotheses. We have not independently verified the proofs of [1].

== Proof structure

First we encode (5) in three small coefficients. Two groups of auxiliary primes then give many products which pass a common sieve. We partition these products by the full vector at each individual auxiliary prime before applying the marked comparison. The prime outputs may use different auxiliary products. The partition ensures that their terminal counts still agree exactly.
#pagebreak()
= Encoding the direct and full counts

*Lemma 2.* For each $r in R$ there are a nonterminal prime $u_r$ and an integer $b_r$ with no terminal prime divisor such that
#eq(6)[$ V(u_r)-V(b_r)=e_r, quad log u_r+log b_r ll log r. $]

*Proof.* We find a prime $u in (Y,2Y]$ with $u equiv 1$ modulo six and $u-2=t b$ for one of $t=r,r+2$, excluding all terminal factors from $b$. Take $Y=r^K$ for a sufficiently large absolute constant $K$ when $r$ is large. Put $M=2Y/t$. First exclude terminal primes through a sufficiently large fixed $B$ and write $W=6 product_(l in calT,l<=B) l$.

For large $r$ the two candidate moduli $t W$ have greatest common divisor $W$. The Landau–Page theorem [5] allows at most one exceptional primitive real conductor through $(r+2)W$, for a zero within $c/log((r+2)W)$ of one with small absolute $c$. A conductor dividing fixed $W$ cannot be exceptional for large $r$. Thus one choice satisfies the no-exception condition in [5, Theorem 2(i)], with an absolute constant since the two log moduli are comparable. Choose $K$ large enough that the relative error there permits differencing at $Y,2Y$. Higher prime powers are negligible. Summing the eligible reduced classes gives
#eq(7)[$ gg Y/(t log Y) product_(l in calT,l<=B)(1-1/(l-1)) gg M/(log M). $]
The product is bounded below independently of $B$ by Brun's theorem [6]. For bounded $r$ take $Y$ sufficiently large and use the prime number theorem at fixed moduli. If $t<=B$, prescribe exact multiplicity one at $t$ modulo $t^2$. The local exclusion in the product becomes $1-1/t$.

For a remaining terminal divisor $l>B$ of $b$, Brun–Titchmarsh [6] on the class two modulo $t l$ gives the upper bound
#eq(8)[$ ll M/(l(1+log(M/l))). $]
For $l>M/e$ count multiples directly. The estimate includes $l=t$.
#pagebreak()
For $B<l<=sqrt(M)$ the sum in (8) is at most a constant times
$ M/(log M) sum_(l in calT,l>B) 1/l. $
Take $B$ large enough that this costs less than half the lower bound in (7). The reciprocal sum over terminal primes in $[e^v,e^(v+1))$ is $O(1/v^2)$ by the twin-prime upper sieve [6]. Summing (8) in these intervals for $sqrt(M)<l<=M$ costs
$ O(M log log M/(log M)^2). $
Thus a qualifying prime exists. Its mate contains exactly one terminal prime, counted once, so (6) follows. The finitely many bounded labels are absorbed into the absolute constant. #endproof

== Three coefficients

For the given data choose positive integers $d_p,d_q,d_s$ coprime to six with
#eq(9)[$ F(d_p)=P, quad F(d_q)=Q, quad F(d_s)=S, $]
#eq(10)[$ V(d_q)+V(d_s)-V(d_p)=z. $]
Start with the products of lower endpoints to their prescribed multiplicities. To correct the difference by $z-Q-S+P$, insert the relation (6) once per unit, multiplying $d_q$ by $u_r$ and $d_p$ by $b_r$ for a positive unit and interchanging them for a negative unit. This preserves (9).

Finally $37$ and $47$ are nonterminal, with mates $35$ and $49$. Both have vector $2e_5$. Multiplying $d_p,d_q$ by these two primes in one order or the other permits
#eq(11)[$ 1.2<=rho=d_p/(d_q d_s)<=1.8, quad max(d_p,d_q,d_s)<= L^H. $]
Indeed the ratio step $47/37$ lies strictly between one and $1.8/1.2$. The initial logarithms cost $O_C(log L)$ by (3) and (6), so the same bound holds after this adjustment. Fix $H>=1$ depending only on $C$.

The rest of the proof will insert factors whose full contributions cancel between the two sides and whose immediate contributions are zero.
#pagebreak()
= Two inputs and a common choice of bands

Write $Lambda$ for the von Mangoldt function and
#eq(12)[$ Lambda_w(n)=product_(l<=w) l/(l-1) ind_(l ∤ n), $]
where the product runs over all primes, including two and three. Use three real parameters $x=X, 0.5sqrt(X),1.5sqrt(X)$ and write $L_x=log x$.

*Marked comparison [1, §2 and Theorems 12, 36].* Take $c=2$, $theta.alt=1/4$ and $kappa=1/10$ in that paper. For each fixed $A>0$ there are constants $K_0,B_0,C_0$ with the following property. Form bands of primes
#eq(13)[$ e^(w_i)<l<=e^(2w_i), quad w_(i+1)=16 w_i,
 quad C_0 log L_x<=w_1<=L_x^kappa, $]
retaining the indices with $2w_i<=L_x^(1/4)$. In any $K_0$ of them take products $a$ of one prime per band. A mask $xi(a)$ is a product of weights of modulus at most one chosen separately on the band primes. For each $nu in \{-2,2\}$ we use
#eq(14)[$ sum_h abs(sum_(a, x<a h-nu<=2x) xi(a)(Lambda-Lambda_w)(a h-nu)) ll x L_x^(-A), $]
uniformly for $L_x^(B_0)<=w<=exp(L_x^(1-kappa))$ and the choices above. We never impose an arbitrary mask on the entire product.

Fix $A>10H+50$ first. Then take $w=L^(B_0+2)$ and $w_1=C_1 log L$ with $C_1$ sufficiently large, in particular large enough for the sieve on page 7. We may increase $B_0$ to at least one. The same bands and cutoff work at all three scales. Take $k=max(K_0,2)$ and use the first $2k$ bands, available eventually since $k$ is fixed.

For each band put $Y_i=e^(w_i)$, and narrow it to $(Y_i,(1+delta)Y_i]$ with $delta>0$ fixed so that $(1+delta)^k<=1.001$. The $Y_i$ are fixed powers of $L$, possibly much larger than $L^A$. All exceed $w$.
#pagebreak()
== Partitioning primes by their full vector

For each $Z>=5$ we use the following tail bound, uniform in $Z$ and of the form studied in [2, (35)–(36)]. Pages 10–11 derive the version needed here directly from [1, Theorem 3], with $gamma=1/4$. For positive integers $h$ we have
#eq(15)[$ "mean"_(e^h<=v<e^(h+1)) (sum_(r>Z)V_(r)(v)log r)/(log v)
 ll (log Z)^(-gamma)+h^(-gamma) $]
over prime $v$. It follows that in any interval of fixed positive relative width at scale $Y$, on discarding $o(Y/log Y)$ primes only $Y^(o(1))$ vectors occur. Indeed take $Z=sqrt(log Y)$ and apply Markov to (15) on the bounded number of exponential intervals involved. The upper tail has weight $o(log Y)$ off the exceptional set. Its counts are then encoded by the integer $product_(r>Z) r^(V_(r)(v))=Y^(o(1))$. The other counts have at most $(1+C'log Y)^Z$ possibilities, using [3, (8)]. If $R$ is finite, the latter elementary count alone suffices.

In each narrow band take primes congruent to one modulo six. Remove terminal primes, a vanishing proportion by the twin-prime upper sieve, and the exceptional primes just described. The remaining primes in each band fall into $L^(o(1))$ classes according to $V$. Write $a$ for a product from the first $k$ bands and $b$ for one from the second $k$. With $U$ and $W$ the products of the corresponding $Y_i$, we have
#eq(16)[$ U<a<=1.001U, quad W<b<=1.001W. $]
Here $W$ is new notation independent of the fixed modulus on page 3. Counts of available products are $U L^(-o(1))$ and $W L^(-o(1))$ by the prime number theorem in progressions. A class of products specifies the class at every slot. All such classes are permitted masks on any selected active slots of (14).

== Two further primes

Put
#eq(17)[$ M=(0.6 sqrt(X))/(d_q U), quad N=(1.85 sqrt(X))/(0.6 rho d_s W). $]
Take nonterminal primes $m,n$ congruent to one modulo six from $(M,1.001M]$ and $(N,1.001N]$, respectively. Keep only the typical vectors as above. There are $gg M N/L^2$ pairs. Both primes exceed all band primes for large $X$.
#pagebreak()
= A common set of survivors for the sieve

For each fixed pair $m,n$ consider the integers
#eq(18)[$ T(d_q a m), quad T(d_s b n), quad T(d_p a b m n). $]
The signs in (1) depend only on the corresponding coefficients since all the other factors are one modulo six. The three integers lie respectively in
#eq(19)[$ (0.59,0.61)sqrt(X), quad (1.7,2.6)sqrt(X), quad (1.84,1.87)X $]
for all large $X$, by (11), (16) and (17).

We show that at least $U W L^(-o(1))$ pairs $(a,b)$ make all three integers free of prime factors through $w$. First choose $b$ to sieve the middle form. Then for each such $b$ choose $a$ to sieve the other two together.

In either operation, fixing all but one slot gives one or two linear forms in a free band prime $v$. The forms are units modulo six. At each prime $5<=l<=w$ they forbid $nu_l<=2$ reduced classes. This number is unchanged by the choices in the other slots of the current group, since their product is a common unit multiplier. Put
#eq(20)[$ delta_0=product_(5<=l<=w) (1-nu_l/(l-1)) gg (log w)^(-2). $]
In the second operation $delta_0$ may depend on $b,n$. These stay fixed as we vary the slots of $a$. For the free slot of scale $Y_i$, before removing exceptional primes, the number of survivors is
#eq(21)[$ asymp delta_0 Y_i/(log Y_i). $]
Indeed use the fundamental lemma in dimension at most two [6] at level $Y_i^(1/4)$ with Bombieri–Vinogradov on the primes in the slot. The sieve parameter is at least $C_1/(4(B_0+2))$, sufficiently large by choice of $C_1$. At a squarefree modulus $d$ the error is at most $2^(omega(d))$ times the maximum reduced-class discrepancy modulo $6d$. Cauchy's inequality removes this weight by Bombieri–Vinogradov with arbitrary logarithmic saving, using the trivial discrepancy bound $O(Y_i/d)$ and $sum_(d<=T)4^(omega(d))/d ll (log(2T))^4$. This proves both bounds in (21) uniformly.
#pagebreak()
To remove the exceptional and terminal primes in any one slot, hold that slot fixed and apply the upper bound in (21) in a *different* slot. Such a slot exists since $k>=2$. The factor $delta_0$ is the same as before. Each removed fraction is $o(1)$ of the unsieved slot, so together the losses are $o(1)$ relative to the lower count in (21) times the sizes of the other slots. This proves the asserted common survival count after both operations.

= Transfer to prime outputs

For each $m,n$, some classes $I,J$ of the $a,b$ products contain at least $U W L^(-o(1))$ jointly surviving pairs. In particular there are at least $U L^(-o(1))$ distinct first components and $W L^(-o(1))$ distinct second components of such pairs. Since (12) is at least one on survivors, the three model sums over $I$, $J$ and $I times J$ for the respective forms in (18) are at least
#eq(22)[$ U L^(-o(1)), quad W L^(-o(1)), quad U W L^(-o(1)). $]

Fix the classes for the moment. Replace $Lambda_w$ by $Lambda$ in those sums. Write $E_(q)(m), E_(s)(n), E_(p)(m,n)$ for the signed changes, respectively. We claim
#eq(23)[$ sum_m abs(E_(q)(m))+sum_n abs(E_(s)(n)) ll sqrt(X) L^(-A), $]
#eq(24)[$ sum_(m,n) abs(E_(p)(m,n)) ll X L^(-A). $]
For (23) use $K_0$ active slots within the relevant group and move any extra slot into the cofactor $h$ of (14). For example $h=d_q m a_0$, where $a_0$ is the extra factor or one. Given $h$, divide by $d_q$ and recover $m$ as the unique large prime. Disjoint bands recover the other factor. The signs and the dyadic restrictions agree by (19). Thus the triangle inequality followed by (14) proves the bound.

For (24) activate $K_0$ slots of $a$ and leave $b$ in the cofactor. The resulting value is
$ h=d_p m n b a_0. $
After dividing by $d_p$ the two large prime factors determine the ordered pair up to at most two choices. The rest is uniquely assigned by the disjoint bands. This is why there is no factor of $W$ in (24).
#pagebreak()
== The size of the exceptional set

In (23) and (24) we may replace $Lambda$ by its restriction to primes. For each prime power of higher exponent there are at most $x^(o(1))$ factorizations of its translate into the fixed number of variables, by the divisor bound. The cost is $O(x^(1/2+o(1)))$ at that scale, smaller than the permitted error. The same argument applies to (24).

Use the thresholds $U/L,W/L,U W/L$ for the three errors. By Markov's inequality, (23)–(24) and a union bound over the $L^(o(1))$ possible class choices, the total number of discarded cofactor pairs is at most
#eq(25)[$ L^(1-A+o(1)) ( (N sqrt(X))/U + (M sqrt(X))/W + X/(U W) ). $]
By (17) the three terms in parentheses are $O(M N L^H)$, since $M N=1.85 X/(d_p U W)$. Hence (25) is $o(M N/L^2)$. For every retained pair use the classes supplied by (22). The three prime sums are positive. We have therefore obtained primes
#eq(26)[$ q=T(d_q a m), quad s=T(d_s b n), quad p=T(d_p a' b' m n), $]
with $a,a' in I$ and $b,b' in J$. They have composite mates. Since the auxiliary factors, $m$ and $n$ have no terminal divisors, their direct counts are exactly as in (9).

== Independent choices with one common vector

Set $v=V(a)+V(b)+V(m)+V(n)$. Equality within each class gives
#eq(27)[$ V(p)=V(d_p)+v, quad V(q s)=V(d_q)+V(d_s)+v. $]
There are only $X^(o(1))$ possible $v$ by the choices on page 6. Some single vector occurs for $X^(1-o(1))$ pairs $m,n$. Pair any parent output from this class with any product output from it. By (19) the product lies between $1.003 X$ and $1.586 X$, so (4) holds. Each $p$ or $q s$ determines $m,n$ up to $X^(o(1))$ choices by factoring the respective mates. Hence these independent choices give $X^(2-o(1))$ distinct comparisons. Equations (10) and (27) give (5). #endproof
#pagebreak()
= A direct proof of the tail estimate

Here we derive (15) without invoking the concentration theorem of [2]. For $Z>=5$ let $g(n)=sum_(r>Z)V_(r)(n) log r$ on the integers coprime to six. Then $g$ is completely additive, $g(p)=g(T(p))$, and $0<=g(n)<=2log n$ by the product inequality $product_r(r-1)^(V_(r)(n))<=n-1$ for $n>1$, proved in [3, (8)].

Hold $Z$ fixed for the calculation, with all constants uniform in $Z$. Write $x=e^u$ and use a local cutoff $w=u^B$ with sufficiently large fixed $B$, separate from page 5. For any multiplicative $f$ bounded by one, we assume [1, Theorem 3] in the form
#eq(28)[$ sum_(p<=x) (log p) f(p+nu)
 =sum_(n<=x) Lambda_w(n) f(n+nu)+O(x u^(-3/8)), $]
for $nu=plus.minus 2$, omitting nonpositive arguments and allowing all primes. Define
#eq(29)[$ A(u)=e^(-u) sum_(5<=p<=e^u) (log p)g(p). $]
Apply (28) at both signs to $exp(i g(n)/u^(9/8))$ on the integers coprime to six, extended by zero elsewhere. Take imaginary parts and multiply by $u^(9/8)$. Replacing the resulting scaled sine by $g$ costs $O(u^(3/4))$ pointwise. The total mass on either side is $O(x)$ by the prime number theorem and (28) at $f=1$.

At each prime at least five just one shift contributes, giving $g(p)$. In the model, change variables to $m=n+nu$. For $m>1$ coprime to six exactly one candidate $n=m plus.minus 2$ is a unit modulo six, namely $T(m)$. The two endpoints and the small primes cost negligibly. Thus
#eq(30)[$ A(u)=1/x sum_(1<m<=x,gcdop(m,6)=1) Lambda_w(T(m))g(m)
 +O(u^(3/4)). $]
We evaluate the main sum by ordinary divisibility. There is no hypothesis on how often the terminal labels occur.
#pagebreak()
== Divisibility in the presieved population

Let $d=l^a$ with $l>=5$ prime. For $d<=x exp(-(log u)^4)$, the model mass with $d divides m$, divided by $x$, is
#eq(31)[$ 1/d cases(l/(l-1)& l<=w, 1 & l>w) +O(1/(d u^3)). $]
Indeed separate the two classes of $m$ modulo six. On each the excluded classes from $T(m)$ are fixed. For every prime from five through $w$ other than $l$ exactly one class is excluded, with none at $l$ if it occurs. The two lengths $x/(6d)$ combine with the local multiplier three at two and three.

For precision, truncate inclusion-exclusion above and below at adjacent orders near $2 ceil((log u)^2)$. The reciprocal mass of sieving primes is $O(log log w)$, so the first omitted symmetric sum is at most that mass to the corresponding power divided by its factorial. Even after multiplying by $O(log w)$ this costs $o(u^(-3))$. Counting the progressions produces at most $exp(O((log u)^3))$ rounding error before division by $x$, admissible throughout the stated range.

Larger powers may use the direct bound $O((log w)/d)$. Their total contribution weighted by $g(l)$ is $O((log u)^5)$ by summing $(log l)/l$ over the final logarithmic interval and using convergence for repeated powers. Inserting (31) into (30) gives
#eq(32)[$ A(u)=sum_(5<=l<=e^u) g(l)/l +O(u^(3/4))
 =integral_1^u A(t)/t dif t +O(u^(3/4)). $]
Here $l$ is prime. Repeated powers and the local correction in (31) cost $O(1)$ in their main terms. Partial summation gives additional terms $A(u)/u$ and $integral_1^u A(t)/t^2 dif t$, both $O(1+log u)$ since $A(t) ll t$.

Put $J(u)=integral_1^u A(t)/t dif t$. Then $(J(u)/u)'=O(u^(-5/4))$ almost everywhere. Since $A$ vanishes through $log Z$, integration and (32) give $A(u)/u ll (log Z)^(-1/4)$ for $u>=log Z$. Bounded starting scales are absorbed by enlarging the constant. Use $u=h+1$ and the prime number theorem to conclude (15).
#pagebreak()
= The cost of a first failure

Define $H_0(n)$ to be the least positive integer $h$ coprime to six for which some $V_(r)(h)>V_(r)(n)$. This is $H(n)$ in [3]. For $d$ coprime to six,
#eq(33)[$ H_0(n)<=H_0(d n)<=d H_0(n). $]
The first inequality is monotonicity and the second follows by multiplying a failing input by $d$. By (26), every parent obtained here satisfies
#eq(34)[$ 0<=log H_0(p)-log H_0(m n)<=log(d_p a' b') ll_C log L. $]
Thus the small factors cannot by themselves turn a positive power cost on the product $m n$ into a cost of size $X^(o(1))$.

The family selected in (27) has a single common value of $V(p)$. If even one comparison in that family satisfies $V_(r)(q s)>2V_(r)(p)$ at some coordinate, then $z_r>=V_(r)(p)+1$. The same coordinate works throughout, giving
#eq(35)[$ H_0(p)<=r^(z_r)<=L^C $]
for $X^(1-o(1))$ distinct parent primes. Finding such families on unbounded scales would suffice by [3, (16)], which uses the weighted theorem in [7].

We can impose *all* the data in (5) while preventing any coordinate of $V(q s)$ from exceeding twice the corresponding count of $V(p)$. Just multiply both $d_p,d_q$ by
#eq(36)[$ product_(r:z_r>0) u_r^(z_r) $]
before choosing the analytic parameters. The cost is still $O_C(log L)$ on the logarithmic scale. Neither (9) nor (10) nor the ratio changes. By (6), $V_(r)(p)>=z_r$ at each positive coordinate. Then $V(q s)<=2V(p)$ everywhere. This works even when the support varies with $X$. It gives no lower bound on $H_0(p)$, since other test inputs remain available.

The open problem is to force a small first witness independently of new labels. Exact control of the difference and of the three immediate rows leaves the common vector in (27) undetermined.
#pagebreak()
#heading(level:1,numbering:none)[An example with no immediate terminal factors]

At $X=76000000$ take $p=140263391$, $q=5309$ and $s=16127$. The product $q s=85618243$ lies between $p/2$ and $p$. The three splits are
#eq(37)[$ T(p)=1657 dot 84649, quad T(q)=47 dot 113, quad T(s)=127^2. $]
Each displayed factor is a nonterminal prime. The completed counts are $V(p)=10e_5$, $V(q)=5e_5$, and $V(s)=6e_5$. In particular (5) holds with $z=e_5$ and $P=Q=S=0$, whereas $V(q s)<=2 V(p)$. Nevertheless $H_0(p)=11$, since five and seven are covered and eleven is absent.

The accompanying script verifies the example by integer factorization. It also checks the compensating relations, size margins and local residue counts used in the proof. It does not test the asymptotic prime estimates.

#heading(level:1,numbering:none)[References]

\[1\] S. D. Hughes. #refu("https://arxiv.org/abs/2612.15815v1","Two-point Chowla and multiplicative functions at shifted primes"). Preprint, 2026. Theorems 3, 12 and 36, and the band definitions in §2.

\[2\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/34-twin-descent.pdf","The distribution of prime factors in the descent to twin pairs"). Working paper 34, equations (35)–(36).

\[3\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/37-least-witness.pdf","The least failed comparison in the prime descent"). Working paper 37, Theorem 1 and equations (8), (16), (33).

\[4\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/36-first-exponent.pdf","A genuine failure of divisibility in the prime descent"). Working paper 36, Theorem 3.

\[5\] T. Tao. #refu("https://terrytao.wordpress.com/2015/02/22/254a-notes-7-linniks-theorem-on-primes-in-arithmetic-progressions/","254A, Notes 7, Linnik's theorem on primes in arithmetic progressions"). Theorem 2 and the Landau–Page discussion.

\[6\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57 (2010). Upper and lower sieves, Brun–Titchmarsh and Bombieri–Vinogradov.

\[7\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/35-prime-descent.pdf","Prime descent from finitely many twin pairs"). Working paper 35, Theorems 2–3.