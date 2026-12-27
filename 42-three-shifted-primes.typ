#set document(title:"Three shifted primes and the missing fourth value",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#let SS=math.frak("S")
#let calE=math.cal("E")
#let calM=math.cal("M")
#let calD=math.cal("D")
#let calB=math.cal("B")
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 42 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[Three shifted primes and the missing fourth value]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* Fix a row and a column of a multiplication table. We count ways of choosing another row and column so that three entries of the resulting rectangle become primes after a fixed translation. We identify the local dependence on the unused entry. Assuming a bilinear estimate of Pouly, we obtain a uniform asymptotic and the order of magnitude for representations of a given rational by three shifted primes. Unconditionally we bound the contribution of triples containing a close prime neighbor, prove a finite covering theorem for composite neighbors, and isolate a signed remainder on neighbors with at least five distinct prime factors.

= Three values and a fourth

For positive odd $a,b$ consider the table
#eq(1)[$ mat(a b+2, a d+2; b c+2, c d+2). $]
The variables $c,d$ range over very different scales. With $a=1$ and $b=p$ prime, the top left asks for $p+2$ prime. All three other entries can be prime even if the top left is composite. For instance $a=1$, $b=23$, $c=15$, $d=9$ give
$ mat(25,11;347,137). $

The number of such completions retains information about $p+2$. After normalization, its limiting loss is of order $p^(-2)$ if $p+2$ is prime and at least $1/(p+2)$ otherwise. This distinction comes from a single residue pair at each relevant prime.

We first state the counting results. Pages 3–4 give a separate argument using Maynard's theorem [1] that does not depend on the bilinear estimate. We return to the fourth value after proving the asymptotic.
#pagebreak()
= Counting statements

Write $Lambda'(n)=(log n)ind_(n " prime")$ for $n>1$, and zero otherwise. Fix a nonzero integer $h$ and a positive integer $g$. Put
#eq(2)[$ L=log D, quad L^(1/5)<=log C<=L^(1/3), quad
 1<=a,b<=L^(1/100), quad gcdop(a b g,h)=1. $]
Use intervals $I⊆(C,2C]$, $J⊆(D,2D]$. Define
#eq(3)[$ S=sum_(c in I,d in J) Lambda'(a c+h) Lambda'(b d+h) Lambda'(g c d+h). $]
Relative to (1) the names $a,b$ are interchanged. For each prime $l$, let $N_l$ count pairs $u,v$ modulo $l$ with
$ l ∤ (a u+h)(b v+h)(g u v+h). $
Put $SS=product_l N_l/(l^2(1-1/l)^3)$.

*Theorem 1.* Assume the estimate (9) on page 5. Uniformly in (2) and the intervals, as $D$ tends to infinity,
#eq(4)[$ S=SS abs(I) abs(J)+O_(h,g)(C D L^(-1/10)). $]
Here $abs(I),abs(J)$ are lengths. The product converges and is positive for every choice of the parameters.

*Theorem 2.* Fix coprime positive integers $A,B$ with $gcdop(A B,h)=1$. Let $M(X)$ count ordered triples of pairwise distinct primes $P,Q,R$ exceeding $abs(h)$ with
#eq(5)[$ X<R<=2X, quad (P-h)(Q-h)/(R-h)=A/B. $]
Then
#eq(6)[$ M(X) asymp_(A,B,h) (X log log X)/(log X)^2. $]
The upper bound is unconditional. The lower bound assumes (9). This includes the shift $h=-1$ from Elliott's question [2] and the shifts $h=plus.minus 2$ for odd $A,B$.
#pagebreak()
= Composite neighbors and a finite set of primes

For $p>=5$ prime set $T(p)=p-2$ if $p equiv 1$ modulo six, and $T(p)=p+2$ otherwise. Call $p$ nonterminal when $T(p)$ is composite. The two possible values of $h=p-T(p)$ are $2$ and $-2$.

*Theorem 3 (unconditional).* There is a finite set $F$ of nonterminal primes such that every nonterminal $p ∉ F$, with $n=T(p)$, satisfies
#eq(7)[$ n=T(p_0) product_(i=1)^j (T(P_i))/(T(Q_i)), quad
 p_0 in F, quad T(p_0)<n, quad j in \{1,2\}. $]
The auxiliary primes $P_i,Q_i$ can be taken pairwise distinct and arbitrarily large, all nonterminal. All primes in the formula have the same $h$ as $p$. None of the individual neighbors on the right is divisible by $n$.

If $n$ is prime such a representation is impossible. Clearing denominators would force $n$ to divide a numerator factor.

== A finite selection argument

Fix $h$ and write every relevant $n$ as $u v$ with $u,v>1$, using its smallest prime factor for $u$. Fix $k>=2$ so that Maynard [1, Theorem 3.4] gives at least two simultaneous prime values for any fixed admissible collection of $k$ distinct primitive linear forms of positive slope with nonnegative constant terms, infinitely often. We only use fixed forms. Let $m$ be the least size that forces a monochromatic $k$-clique in every two-coloring of the edges of a complete graph, and put $W=product_(l<=k+1) l$.

Split the pairs $(u,v)$ by their residues modulo $W$. Take any $m$ distinct pairs in one class as graph vertices. Let $H$ be the product of their $u v$.
#pagebreak()
== Selecting two common multipliers

Join two first coordinates $u_i,u_j$ if they agree or if arbitrarily large $d$ coprime to $H$, congruent to the common second coordinate modulo six, make both $u_i d+h,u_j d+h$ prime. Define the second-coordinate relation by interchanging the coordinates, using multiplier $c$.

Every $k$ pairs contain a first-coordinate link. If there is no repetition, take a progression for $d$ imposing the required class modulo six. Both forms in each desired link are units modulo six since $u_i v_i+h$ is a prime above three. For every $l>=5$ dividing $H$ avoid zero and the roots of all $k$ forms. For $l<=k+1$ there is at most one distinct root by the common residue, and for larger $l$ at most $k$. These choices are possible.

Write $d=d_0+M t$ with $M=6 product_(l divides H) l$. These forms are admissible. Outside the progression modulus choose $d equiv 0$ modulo the tested prime, which does not divide $h$. Move the origin forward to make all constant terms positive. The pairwise determinants are $M h (u_i-u_j)!=0$. Apply [1] with interval length $x$ and pigeonhole the successful pair. The same holds for second coordinates.

Color edges red when there is a first-coordinate link, blue otherwise. No blue $k$-clique exists. Inside a red one choose a second-coordinate link. Order this pair by $u v>u'v'$. With both coordinates distinct we have
#eq(8)[$ u v=u'v' dot (u d)/(u'd) dot (v c)/(v'c). $]
Omit a ratio for equal coordinates. Choose the multipliers successively large to give distinct new primes. Each product is the neighbor of its associated prime by the classes modulo six, and has two factors greater than one. Its coefficient is smaller than $u v$ and its multiplier coprime to $u v$, proving nondivisibility.

Scan each class in increasing order of $n$. Keep a prime if no earlier kept prime gives (7) with all stated conditions. The preceding argument forbids $m$ kept primes per class. Their union $F$ has size at most $2W^2(m-1)$. #endproof
#pagebreak()
= The comparison needed for three primes

We state the analytic assumption in detail. It is the proposed estimate of Pouly [3, Proposition 2.2, §§11–12], using the specific exceptional set in that proof. We have not verified the determinant estimates underlying it.

Put $Q_0=g D$, $L_0=log Q_0$, $s=(log C)/(log L_0)$ and $w=L_0^B$ with $B$ sufficiently large. Here $B$ denotes a sieve exponent unrelated to the denominator in (5). Write
$ Lambda_(w)(n)=product_(l<=w) l/(l-1) ind_(l ∤ n) $
over primes. For $c ∼ C$ meaning $C<c<=2C$, and similarly for $v$, assume for $abs(xi),abs(gamma)<=1$
#eq(9)[$ abs(sum_(c ∼ C,v ∼ Q_0) xi(c) gamma(v)
 (Lambda-Lambda_w)(c v+h)) ll C Q_0 L_0^(-10), $]
where $Lambda$ is von Mangoldt and $xi$ vanishes off the set specified below. Both weights can be arbitrary subject to these conditions. We take $theta=2/5$ in [3, (1.1)], allowed by (2).

== The set supporting the small variable

In [3, §11] take $delta=1/20$, $theta.alt=9/20$ and $kappa=1/40$. For a sufficiently small fixed $0<eta<1/200$ put
#eq(10)[$ f=L_0^(s^eta), quad T=L_0^(s^(2eta)), quad
 B_0=ceil(C_1 log s), $]
$ b_0=ceil(C_2 (log s)/(log log s)), quad K=ceil(10 b_0/kappa). $
Here $C_1,C_2$ are sufficiently large as in that section. In particular $K=o(log s)$. Factor $c=m A$ with $m$ the full part on primes at most $f$. We list the support conditions on the next page.
#pagebreak()
== Keeping the prime condition on the small variable

Require $m<=T$, $tau(m)<=L_0^6$ with $tau$ the divisor count, and $A$ squarefree with $K<=omega(A)<=B_0$ distinct prime factors. For every prime $p divides A$ require
#eq(11)[$ "card"\{r " prime":r divides A, p^(1/(100 B_0))<=r<=p\}<=b_0. $]
Here and below $"card"$ denotes cardinality. Call the excluded set $calE$. We claim
#eq(12)[$ sum_(c in calE) Lambda'(a c+h) ll_h C L^(-3/20). $]

*Proof.* We give the details because a count of $calE$ among all integers would lose the prime density. Except for $omega(A)<K$, the exclusions cost $O(C s^(-3))$ integers as in [3, Lemma 11.1]. Indeed squares above $f$ cost $O(C/f)$ and a large divisor count costs $O((C log C)/(L_0^6))$. Summing $m^(1/(log f))$ over $c$ costs $O(C)$ by expansion into divisors with nonnegative coefficients. The bounding Euler product is
$ product_(l<=f) (1-1/l)/(1-l^(-1+1/(log f)))=O(1) $
since $sum_(l<=f)(log l)/l=O(log f)$. Thus $m>T$ costs $O(C exp(-s^eta))$.

For prime sets of reciprocal sum $v$, integers with at least $2j$ distinct factors there number $O(C v^j/j!)$, by taking the $j$ smallest. Use $v<=log s+O(1)$ for the upper bound on $omega(A)$. For (11) put $log p$ in dyads $(u,2u]$ and include all $log r$ in $[u/(100B_0),2u]$. There are $O(log s)$ dyads and $v=O(log(2B_0))$ for each. Stirling's formula gives the claimed costs with $C_1,C_2$ large. Multiplication by $O(log C)$ is harmless here.
#pagebreak()
== Too few factors

Take the primes of the interval
#eq(13)[$ calI=(f,L_0^(s^(1-eta))], quad
 sum_(l in calI) 1/l=(1-2eta)log s+o(1). $]
If $omega(A)<K$, the product $e$ of the distinct factors in $calI$ has fewer than $K$ factors and is $C^(o(1))$, uniformly. For fixed $e$ write $c=e t$. Sieve out divisibility of $a e t+h$ by primes up to $C^(1/20)$ and of $t$ by the primes in $calI$ outside $e$. All primes in $calI$ are within the sieve range and exceed $a$ and $abs(h)$ for large $D$.

By the dimension-two upper sieve [4], the count for this $e$ is at most a constant depending on $h$ times
#eq(14)[$ C/(e log C) (a e)/(ph(a e))
 product_(l in calI,l ∤ e) (1-1/(l-1)). $]
Indeed the two roots are distinct at the primes with an extra exclusion. At primes dividing $a e$ there is no root of the first form. Use level $C^(1/3)$, with rounding costs at most $sum_(d<=C^(1/3))2^(omega(d))=C^(1/3+o(1))$ for each $e$, absorbed in (14).

The totient ratio is $L^(o(1))$, and the product in (14) is $s^(-1+2eta+o(1))$ by (13). Removing primes dividing $e$ changes it by a factor $1+o(1)$. Finally
#eq(15)[$ sum_e 1/e <= sum_(j<K) (log s+O(1))^j/(j!)=s^(o(1)), $]
since $K=o(log s)$. Restore the weight $O(log C)$. Since $s>=L^(1/5-o(1))$, this proves (12). #endproof
#pagebreak()
= Passing to a product of local densities

For each $c$ put $H_c=abs(b g c h (b-g c))$. For large $D$ this is nonzero. The two-form upper sieve [4, §§2.1–2.2] gives
#eq(16)[$ sum_(d in J) Lambda'(b d+h) Lambda'(g c d+h)
 ll_(h,g) D product_(l divides H_c)(1+O(1/l)). $]
Indeed outside $H_c$ the two forbidden roots are distinct. At the remaining primes bound the allowed proportion by one. Sieve to $D^(1/20)$ and sum rounding errors as in (14). The prime logarithms cost $O(L^2)$, canceled by the density of the sieve. A prime dividing both coefficients of a form makes that form composite throughout for large $D$.

The product is $L^(o(1))$ by $H_c<=C^3$ eventually and Mertens' estimate, splitting at $log H_c$. Replacing the second weight by $Lambda_w$ gives a bound $O(D (b/ph(b)) log w)=D L^(o(1))$ by the prime number theorem in progressions for the first weight. Consequently (12) allows us to omit or restore the excluded $c$ on either side at cost $O(C D L^(-1/8))$.

On the rest, use $xi$ proportional to $Lambda'(a c+h)$ on $I$ and zero elsewhere. Use $gamma(v)$ proportional to $Lambda'(b d+h)$ for $v=g d$ with $d in J$, zero elsewhere. The two normalizations together cost $O(L^(4/3))$. Higher powers in $Lambda(g c d+h)$ cost at most $(C D)^(1/2+o(1))$ in total, since each value occurs at most a divisor count of times. Thus (9) yields
#eq(17)[$ S=sum_(c in I,d in J) Lambda'(a c+h) Lambda'(b d+h)
 Lambda_(w)(g c d+h) + O(C D L^(-1/8)). $]
The masks in this application depend on one variable each.
#pagebreak()
== Counting the two progressions

For a prime $l$ use the independent uniform classes $u,v$ subject to $l ∤ a u+h$ and $l ∤ b v+h$, respectively. Let $rho_l$ be the probability that $l divides g u v+h$. This is zero if $l divides g h$, and is $O(1/l)$ otherwise. Let $rho(e)=product_(l divides e)rho_l$ on squarefree integers.

For products $e$ of at most $2 ceil((log L)^2)+1$ distinct primes through $w$, the sum of the first two weights in (17) subject to $e divides g c d+h$ has main term
#eq(18)[$ abs(I)abs(J) a/(ph(a)) b/(ph(b)) rho(e). $]
The sum of the absolute errors is $O_(M)(C D L^(-M))$ for every fixed $M$. Here is the progression argument.

All $e$ are at most $exp(O((log L)^3))$. Primes dividing $g h$ can be omitted from the list of sieving primes, since a hit there is impossible on the two prime supports. For each remaining $e$ there are at most $e$ residue pairs, since $c$ must be invertible. Retain only classes giving units for both linear forms. This loses nothing because both prime values exceed $e$. Each class has main weights $a abs(I)/ph(a e)$ and $b abs(J)/ph(b e)$, even if $e$ shares a divisor with $a b$. The respective numbers of eligible classes before imposing the product equation are $ph(a e)/ph(a)$ and $ph(b e)/ph(b)$. This proves (18).

When replacing one weight sum at a time, the other sum or main term is bounded by $O(D L^2/e)$ or $O(C L^2/e)$ as appropriate. Thus the residue count costs no power of $e$. Sum the maximal progression errors by Bombieri–Vinogradov [4, Theorem 3.4] and partial summation. The moduli $a e,b e$ have no repetitions within either sum and lie below $(a C)^(1/3),(b D)^(1/3)$, respectively.
#pagebreak()
== Convergence and positivity

Use inclusion-exclusion for the last factor in (17), truncated above and below at the adjacent orders used on page 9. Since $sum_(l<=w) rho_l ll log log w+1$, the gap between the two model sums is bounded, apart from the prefactors in (18), by
$ (O(1+log log w))^j/(j!), quad j=2 ceil((log L)^2)+1. $
This saves every fixed power of $L$, also after restoring $product_(l<=w)(1-1/l)^(-1) ll log w$. The main coefficient in (17) is therefore
#eq(19)[$ a/(ph(a)) b/(ph(b)) product_(l<=w) (1-rho_l)/(1-1/l)
 = product_(l<=w) N_l/(l^2(1-1/l)^3). $]
Indeed all prime divisors of $a b$ lie below $w$. The first two ratios account for the normalized probability of the first two forms being units, with the product giving the remaining conditional probability.

At primes outside $a b g h$, the two lines and the hyperbola of forbidden pairs have sizes $l,l,l-1$. Each pair of these three sets intersects in one point. All three share a point exactly when $a b+g h equiv 0$ modulo $l$. Hence
#eq(20)[$ N_l=l^2-3l+4-ind_(l divides a b+g h). $]
In particular the local factor is $1+O(1/l^2)$, uniformly even when $a b+g h=0$. At any prime not dividing $h$ the pair $(0,0)$ is allowed. At primes dividing $h$ take $(1,1)$.

This proves positivity and absolute convergence. The product through $w$ is $L^(o(1))$ by the trivial local bound at divisors of $a b g h$ and (20) elsewhere. Extending to all primes costs $O(L^(o(1))/w)$ in the coefficient. Taking $B>=2$ gives (4). #endproof
#pagebreak()
= How many representations?

For the lower bound in Theorem 2 take $a=A$, $b=1$, $g=B$ in (3). Then
#eq(21)[$ P=A c+h, quad Q=d+h, quad R=B c d+h $]
satisfy (5) whenever they are primes of the indicated sizes. To fit the last interval take
$ C=2^j, quad D=X/(B C), quad I=(1.05C,1.2C], quad J=(D,1.2D] $
for every positive integer $j$ with
#eq(22)[$ (log X)^(1/4)<=j log 2<=(log X)^(3/10). $]
This keeps away from the lower boundary even for negative $h$, since $1.05 X<B c d<=1.44 X$. The inequalities (2) hold uniformly, and the three primes grow on separate scales, since $C=o(D)$ and $C$ tends to infinity.

By (4) each rectangle contributes at least a constant times
#eq(23)[$ (C D)/((log C)(log D)^2) gg_(A,B,h) X/(j (log X)^2) $]
ordered triples, since $SS$ is fixed and positive. The two prime values $P,Q$ recover $c,d$ uniquely and the intervals in $c$ are disjoint. Summing $1/j$ over (22) gives $(1/20)log log X+O(1)$. This proves the lower bound.

For $h=-1$, Fan [5] proposed a bound $gg X/(log X)^(12/5)$ for the representation problem. The factorization in (21) is closely related to that construction. The comparison used here is explicitly conditional. The logarithmic factor in (6) comes from summing many disjoint scales, each having a uniform main term.
#pagebreak()
== The unconditional upper bound

Split $A=a b$ in all possible ways. Every triple counted by (5) has, for some such split,
#eq(24)[$ P=a c+h, quad Q=b d+h, quad R=B c d+h. $]
Indeed $A$ divides $(P-h)(Q-h)$, so distribute its prime factors with multiplicities between the two terms. After interchanging the first two primes if necessary we can take $c<=d$, hence $c ll sqrt(X)$ and $d asymp X/c$. Exclude $B c=b$, which gives $Q=R$. If a prime divides both $B c$ and $h$, the large value $R$ cannot be prime.

For each remaining $c$ with $a c+h$ prime, the upper sieve used for (16), now without logarithmic weights, bounds the count of $d$ by
#eq(25)[$ ll_(A,B,h) X/(c(log X)^2) F(c), quad
F(c)=product_(l divides c(B c-b))(1+K_1/l) $]
with an absolute $K_1$. The scale of $d$ is at least a constant times $sqrt(X)$, so its logarithm is comparable to $log X$.

We show that the average of $F$ over the permitted $c$ is bounded in the sense
#eq(26)[$ sum_(c ∼ Z, B c != b, a c+h " prime") F(c)
 ll_(A,B,h) Z/(log Z) quad (Z>=2). $]
Expand $F$ over squarefree divisors $e$ of $c(B c-b)$ with coefficients $K_1^(omega(e))/e$. The tail $e>Z^(1/4)$ costs $Z^(-1/4+o(1))$ per integer by the divisor bound. For the other terms the congruence has at most $2^(omega(e))$ roots modulo $e$, since $gcdop(B,b)=1$. Each root gives $O_(A,h)(Z/(ph(e) log Z))$ primes by Brun–Titchmarsh [4], with nonunit classes empty for large $Z$.

The series $sum_(e " squarefree") (2 K_1)^(omega(e))/(e ph(e))$ converges. This proves (26). Sum (25) on dyads, adding $c=1,2$ separately and allowing a factor two for the interchange. This proves the upper bound of (6). #endproof
#pagebreak()
== How often is a prime in the triple near another prime?

*Theorem 4 (unconditional).* For fixed $k>=1$ the number of triples in (5) in which at least one of $P,Q,R$ is within distance $k$ of another prime is
#eq(27)[$ ll_(A,B,h,k) X/(log X)^2. $]
Under (9), therefore, even the triples in which all three primes are isolated by this distance have the full order (6).

*Proof.* Use the splitting (24), with $c<=d$. Fix a nonzero integer $j$ with $abs(j)<=k$. If $P+j$ is prime, the two forms $a c+h$ and $a c+h+j$ are prime together. The two-form upper sieve gives $O(Z/(log Z)^2)$ possibilities on $c ∼ Z$. A fixed prime divisor of either form or of their product leaves at most finitely many exceptions. By Mertens' theorem $F(c) ll (1+log log(3c))^(K_2)$ for a fixed $K_2$, excluding $B c=b$. Thus the sum of $F(c)/c$ over these possibilities converges. Apply (25).

For $Q+j$ or $R+j$ prime, include its linear form in the sieve over $d$ alongside $b d+h$ and $B c d+h$. A determinant between forms of equal slope is nonzero. A cross determinant is affine in $c$ and not identically zero since $h!=0$. The finitely many $c$ making any determinant zero cost $O(X/(log X)^2)$ by (25).

Elsewhere, outside the primes dividing the slopes or determinants, there are three forbidden roots. The product of these nonzero slopes and determinants is polynomially bounded in $X$. The dimension-three upper sieve, as in (16), therefore gives
$ ll X/(c (log X)^3) (log log X)^(O(1)) $
choices per $c$. The reciprocal sum over $c$ with $a c+h$ prime is $O(log log X)$, by prime summation. Sum over the finitely many choices and signs. #endproof
#pagebreak()
= What the three primes reveal at shift two

Take $h=2$, $g=a=1$ and $b=p>=5$ prime in (3). The three forms are $c+2$, $p d+2$ and $c d+2$. Use the full intervals in (3). For odd primes $l$ put $H(l)=l^2-3l+4$. Define
#eq(28)[$ B(p)=2 (p^2-2p+2)/(H(p))
 product_(l>2) (l H(l))/((l-1)^3). $]
This is bounded above and below by positive absolute constants. At two the only allowed pair is $(1,1)$. At $p$ there is just one forbidden line together with the hyperbola, meeting once. At every remaining prime apply (20). We obtain the exact identity
#eq(29)[$ 1-SS/B(p)=Delta(p):=1-product_(l divides p+2)(1-1/(H(l))). $]

*Corollary.* The local loss $Delta(p)$ satisfies
#eq(30)[$ Delta(p)=1/(p^2+p+2) quad "if " p+2 " is prime", $]
#eq(31)[$ Delta(p)>=1/(p+2) quad "if " p+2 " is composite". $]
Indeed, in the second case the least prime factor $l$ is at most $sqrt(p+2)$, and $H(l)<=l^2$. This argument covers prime powers. Equations (28)–(31) are elementary and independent of (9).

Under (9), Theorem 1 moreover gives
#eq(32)[$ 1-S/(C D B(p))=Delta(p)+O(L^(-1/10)) $]
uniformly for $5<=p<=L^(1/100)$. Thus the comparison error is even $o(1/p^2)$ in this range. No primality assumption on $p+2$ was used to estimate the three-prime sum. The dependence on its factors enters when the local restrictions are evaluated.
#pagebreak()
== The order of the averaging

Here is an unconditional way to see the scale problem with passing to a mean in (29). Write $B_2=product_(l>2)(1-1/(l-1)^2)$, and let $A_j(x)$ denote the mean of $(1-Delta(p))^j$ over primes in $(x,2x]$. For every fixed positive integer $j$,
#eq(33)[$ lim_(x->infinity) A_j(x)
 =product_(l>2) (1-(1-(1-1/(H(l)))^j)/(l-1))
 =: M_j. $]
Indeed truncate at $z$. The change in the integrand is $O(j/z)$ uniformly, by the convergent sum of $1/H(l)$ in the tail. For the finite product use the prime number theorem in fixed progressions and the Chinese remainder theorem. Now let $z$ tend to infinity.

As $j$ tends to infinity,
#eq(34)[$ M_j ∼ (4 B_2 e^(-gamma))/(log j), $]
where $gamma$ is Euler's constant. Below $z_-=sqrt(j)/(log j)$ replacing $(1-1/H(l))^j$ by zero costs a relative $o(1)$, by exponential decay. Above $z_+=sqrt(j)log j$ the total loss is $O(j/z_+^2)$. The reciprocal sum between these two cutoffs tends to zero by Mertens' theorem. Thus the product in (33) is asymptotic to
$ product_(2<l<=z_-) (1-1/(l-1)) ∼ (2 B_2 e^(-gamma))/(log z_-), $
as required.

If there were a last twin pair, (31) would imply for all large $x$ and every $j$
#eq(35)[$ A_j(x)<=exp(-j/(2 x+2)). $]
This is compatible with (33)–(34). In particular taking $j=ceil(4x log log x)$ in (35) makes the upper bound $o(1/(log x))$. Substituting this same $j$ into the fixed-moment limit is unjustified.
#pagebreak()
== Moving powers below and above the transition

The estimate $A_j(x) ∼ M_j$ still holds whenever $log(j+1)=o(log x)$. Indeed set $z=(j+1)^2(log x)^2$. Select each odd prime $l<=z$ independently with probability $1-(1-1/H(l))^j$. The expected indicator that no selected prime divides $p+2$ equals the truncated moment integrand. For any selected set the linear sieve has local densities $1/(l-1)$ at the selected primes, zero elsewhere. The fundamental lemma [4] applies uniformly by domination of the reciprocal products by those for all odd primes. At level $x^(1/3)$ the sieve ratio tends to infinity and Bombieri–Vinogradov gives an arbitrarily small inverse logarithmic error. Averaging the main products gives the truncation of (33). Both tails cost $O(j/z)=o(M_j)$ by (34).

At the other end, uniformly for integers $x<=j<=x^(3/2)$ we have
#eq(36)[$ A_j(x)=(pi_2(2x)-pi_2(x))/(pi(2x)-pi(x))
 + O((log x)^(-2)), $]
where $pi_2$ counts the smaller member. Indeed twin starts have weight $1+O(x^(-1/2))$. If $p+2$ is composite with least prime factor $r<=(2x+2)^(1/3)$, its weight is $O(exp(-c_0 x^(1/3)))$ for some $c_0>0$.

Otherwise $p+2=r v$ with $v$ prime. For fixed $r$ sieve $v,r v-2$ from above, obtaining $O(x/(r(log x)^2))$ possibilities, uniformly since the only exceptional primes are two and $r$. On each dyadic block with upper endpoint $sqrt(2x+2)/2^k$, $k>=0$, the weights are $O(exp(-c_1 4^k))$ with $c_1>0$, and the prime reciprocal sum is $O(1/(log x))$ on the retained range. This gives $O(x/(log x)^3)$ before normalization, as claimed.
#pagebreak()
== The remaining issue

It follows that the extrapolation $A_j(x) ∼ M_j$ must actually fail on at least one of the scales $j=ceil(x)$ and $j=floor(x^(3/2))$. By (36) the two prime averages differ by $O((log x)^(-2))$, whereas the products in (34) differ by
#eq(37)[$ (4 B_2 e^(-gamma)+o(1))/(3 log x). $]
A matching estimate on the scale of (34) in this range would assert a quantitative supply of twin primes. Infinitude alone asks for much less. In terms of (29), it suffices that for arbitrarily large $x$ just one prime in the interval have $Delta(p)<1/(p+2)$.

Under (9), the three-prime theorem evaluates the expression attached to each given $p$. The local factor in that evaluation still contains every prime dividing $p+2$. Neither the number of representations in (6) nor the existence of the products in (7) forces an input with the smaller loss.


== Returning to signed divisors

Instead of taking powers, we next expand a finite product over primes dividing $p+2$. We keep the actual upper limit on divisors. A cutoff just below the square root leaves room to apply Bombieri–Vinogradov even after requiring that $p+2$ has no small prime factor. The remaining sum has a rigid sign on several classes of factorizations. We show exactly where a negative contribution could still occur.

The remaining argument is unconditional. We use neither (9) nor any distribution estimate beyond the square root.
#pagebreak()
= An unconditional signed formula

Start fresh with $x$ large, $L=log x$, $l=log L$, and put
#eq(38)[$ U=l^4, quad z=x^(1/U), quad D=sqrt(x) z^(-l^2), quad
 y=D/z, quad R=floor(sqrt(log l)). $]
All subsequent assertions are for sufficiently large $x$, so $R>=5$. Write $N=2x+2$, $K=ceil(10 log U)$. For each prime $x<p<=2x$ set $n=p+2$. Keep the set $calA$ of these $n$ that are squarefree and have least prime factor greater than $z$. Write $k(n)=omega(n)$ and $P^+(n)$ for the largest prime factor, taking $P^+(1)=1$. Define
#eq(39)[$ T_(y)(n)=sum_(d divides n,d>D,P^+(d)<=y) mu(d), $]
where $mu$ denotes the Möbius function. Let $N_3$ count $n in calA$ with $k(n)=3$ and $P^+(n)<=y$. Consider the following disjoint subsets of $calA$.
#eq(40)[$ calB=\{n in calA: 5<=k(n)<=R, k(n) " odd", P^+(n)<=y\}, $]
$ calD=\{n in calA:R<k(n)<=K, P^+(n)<= N/D\}. $

*Theorem 5.* With $B_2$ from page 15,
#eq(41)[$ pi_2(2x)-pi_2(x)=(4 e^(-gamma) B_2+o(1)) x/L^2
 +2 N_3 + sum_(n in calB union calD) T_y(n). $]
The threshold $R$ tends to infinity. The formula eliminates every fixed even number of factors, and the three-factor term has positive sign. There is a cancellation hidden in (41). On page 24 we identify where the entire explicit main term is lost and state the resulting shorter formula.
#pagebreak()
== A finite inclusion-exclusion

The sum of $mu(d)$ over all divisors of $n$ with $P^+(d)<=y$ is the indicator that $n$ has no prime factor at most $y$. Since $y^3>N$, the only composites counted have two prime factors exceeding $y$. Even without imposing squarefreeness their contribution is
#eq(42)[$ ll x/L^2 sum_(y<q<=sqrt(N)) 1/q =o(x/L^2). $]
Here and below $q$ denotes a prime. For (42), write $n=q r$ with $q<=r$ and sieve $r,q r-2$ from above. The only exceptional primes are two and $q$. The last estimate follows from $log y ∼ L/2$ and Mertens' theorem. Hence
#eq(43)[$ pi_2(2x)-pi_2(x)=sum_(n in calA) (F(n)+T_(y)(n)) +o(x/L^2), $]
$ F(n)=sum_(d divides n,d<=D,P^+(d)<=y) mu(d). $

In evaluating the total of $F$ we may drop the squarefree requirement. Indeed a nonsquarefree retained integer has $q^2 divides n$ for some $q>z$. Use $abs(F(n))<=tau(n)$ and $tau(q^2 m)<=3 tau(m)$ to bound the change by $O(x L/z)$.

For a rough input the divisors in $F$ have no prime factor through $z$. Any such divisor at most $D$ with a factor greater than $y$ must itself be prime since $y z=D$. Thus let $calI$ consist of the squarefree $d<=D$ with every prime factor in $(z,y]$, including $d=1$. The coefficient sum to evaluate is
#eq(44)[$ sum_(d in calI) mu(d)/ph(d)
 = M_(z)(D)+sum_(y<q<=D) 1/(q-1), $]
where $M_(z)(t)$ sums $mu(d)/ph(d)$ over $d<=t$ with no prime factor through $z$.
#pagebreak()
== Room for the progression estimate

For each $d in calI$, count primes with $d divides p+2$ and no prime through $z$ dividing $p+2$. Two is automatic. Apply the upper and lower Bonferroni sums to the odd primes through $z$, with adjacent orders $J-1,J$ and $J=2 floor(l^2/4)$. Every resulting modulus has the form $d e$ where $e$ is squarefree and composed of those odd primes. We have
#eq(45)[$ d e<= D z^J <=sqrt(x) z^(-l^2/2). $]
The modulus determines $d$ and $e$ since their prime factors lie on different sides of $z$. The class $-2$ is reduced. Thus the total absolute progression error for either truncation is $O_(A)(x L^(-A))$ for every fixed $A$, by Bombieri–Vinogradov. For negative $mu(d)$ exchange the two bounding sums.

Write
$ V(z)=product_(2<q<=z) (1-1/(q-1)), quad I(x)=integral_x^(2x) (dif t)/(log t). $
For each $d$, the corresponding density differs from $V(z)/ph(d)$ by at most
$ 1/ph(d) (sum_(2<q<=z) 1/(q-1))^J/(J!). $
Since the sum in parentheses is $O(l)$, the error factor saves every power of $L$. Also $sum_(d<=D)1/ph(d) ll log(2D)$, by expanding $d/ph(d)=sum_(e divides d)mu(e)^2/ph(e)$. Consequently
#eq(46)[$ sum_(n in calA) F(n)
 =I(x)V(z) (M_(z)(D)+sum_(y<q<=D)1/(q-1))+o(x/L^2). $]
The absence of repeated moduli in (45) is important here. It lets us retain the signs in the divisor sum without an estimate at level greater than one half.
#pagebreak()
== The short Möbius sum

Let $M(t)$ be the sum of $mu(d)/ph(d)$ over odd $d<=t$. For every fixed $A>0$ the classical prime number theorem for the Möbius function gives
#eq(47)[$ M(t) ll_A (log(2t))^(-A). $]
To see the weight change, convolve $mu(d)/d$ with the coefficients of
$ (1-2^(-1-s))^(-1)
 product_(q>2) (1-q^(-s)/(q-1))/(1-q^(-1-s)). $
This series converges absolutely at $s=-1/4$, since the sum of absolute local terms of positive degree is $O(q^(-7/4))$. Split the convolution at $sqrt(t)$ in the new coefficient. Use partial summation of the Möbius prime number theorem for the first part and absolute convergence with the power saving for the rest.

Define $h_z$ multiplicatively, supported on odd numbers formed from primes through $z$, by $h_(z)(q^a)=(q-1)^(-a)$ on those primes. Removal of these Euler factors gives
#eq(48)[$ M_(z)(D)=sum_(m<=D) h_(z)(m) M(D/m). $]
At $sigma=1/(log z)$ we have $sum_m h_(z)(m)m^sigma ll log z$. Indeed the unweighted product is $1/V(z)$, and the logarithm of the ratio is $O(sum_(q<=z) (log q)/(q log z))=O(1)$. Hence the part with $m>sqrt(D)$ is $O((log z) exp(-U/5))$. For the rest apply (47). This gives $M_(z)(D)=o(1/U)$.

By Mertens' theorem and prime summation,
$ V(z) ∼ (2 B_2 e^(-gamma))/(log z), quad
 sum_(y<q<=D) 1/(q-1) =log((log D)/(log y))+O(1/L) ∼ 2/U. $
Since $log z=L/U$, (46) gives the main term of (41).
#pagebreak()
== Products close to the square root

We discard a thin set of factorizations, with an estimate that allows $R$ to grow. Call $n in calA$ central if it has a divisor $d$ with
#eq(49)[$ D<=d<=N/y. $]
We claim
#eq(50)[$ sum_(n in calA,k(n)<=R,n " central") 2^(k(n))=o(x/L^2). $]

First the reciprocal sum of the possible $d$ in (49) is $l^(-2+o(1))$ or smaller. Indeed set $W=x^(1/(3R))$. Since $D>x^(1/3)$, one factor of $d$ must be at least $W$. Fix the other factors, whose product is $a$. The large prime lies in $[D/a,N/(a y)]$ above $W$. The logarithmic length is $log(N/(D y))=O(L/l^2)$. By Mertens' theorem its reciprocal sum is $O(R/l^2)$, with endpoint error $O(1/(log W))$. Allowing all the other factors costs at most
#eq(51)[$ sum_(i=0)^R (sum_(z<q<=N) 1/q)^i <= (O(1+log U))^(R+1)=l^(o(1)). $]

Now $n/d>=x y/N>x^(1/3)$ as well. Write $n/d=b r$ with $r>=W$ prime. For fixed $d,b$ use the upper sieve on $r,d b r-2$ up to $2x/(d b)+2/(d b)$. This gives
$ ll (x R^2)/(d b L^2) $
possibilities whenever the interval is nonempty. The prime divisors of $d b$ exceed $z$, with at most $R$ of them, so the local correction is bounded. The reciprocal sum over $b$ again costs at most (51). Since $2^R R^2=l^(o(1))$, even counting every eligible $d$ proves (50).
#pagebreak()
== Removing the extreme numbers of factors

First we have
#eq(52)[$ sum_(n in calA,k(n)>K) 2^(k(n))=o(x/L^2). $]
For $k=k(n)$ write $n=m r$ with $r$ its largest prime. Then $r>=x^(1/k)$ and $k<=2U$ since all prime divisors exceed $z$. The two-form upper sieve on $r,m r-2$ gives $O(x k^2/(m L^2))$ possibilities for fixed $m$ in any nonempty range. Indeed the interval can be bounded above by $N/m$, and $log(N/m)>=L/k$. The correction at the prime factors of $m$ is $exp(O(U/z))$. The reciprocal sum over the squarefree $m$ is at most
$ 1/((k-1)!) (sum_(z<q<=N) 1/q)^(k-1)
 <= (log U+O(1))^(k-1)/((k-1)!). $
After multiplying by $2^k k^2$, the series tail tends to zero by the factorial bound, since $k>10 log U$. This proves (52).

For all remaining terms of (43) with $P^+(n)>N/D$, no divisor counted by $T_y$ exists. If $k(n)<= R$ and $P^+(n)>y$, any term of $T_y$ would have $D<d<=N/y$, already covered by (50).

Suppose $k(n)<= R$, $P^+(n)<=y$, and $n$ is not central. For each complementary divisor pair precisely one member exceeds $D$, since $D^2<x$ and the absence of a central divisor precludes two such members. When $k(n)$ is even the two signs agree, so the high sum is half the complete sum and vanishes. One prime factor is impossible here. With three factors every singleton is small, so all pairs are large and the sum is $3-1=2$. The terms from central inputs can be restored with error (50). This proves (41). #endproof
#pagebreak()
== Where the apparent main term goes

For $n in calA$ put
#eq(53)[$ A_(D)(n)=sum_(d divides n,d<=D)mu(d), quad
 J(n)=sum_(y<q<=D,q divides n)1. $]
On this set $F(n)=A_(D)(n)+J(n)$ exactly, as in (44). The proof of (46) applied separately to $J$ gives
#eq(54)[$ sum_(n in calA) J(n)=(4e^(-gamma)B_2+o(1))x/L^2. $]
Every input counted by $J$ is central, using the divisor $n/q$ in (49). Any prime factor other than the indicated $q$ divides $n/q$. To enter $calD$ we need the stronger bound $P^+(n)<=N/D$. If $P^+(n)>N/D$ and $J(n)>0$, these two prime factors leave a cofactor smaller than $D/y=z$, necessarily one. Such products have both primes above $y$ and cost $o(x/L^2)$ by (42), including multiplicity. By (50) and (52) the remaining mass in (54) lies in $calD$ up to $o(x/L^2)$.

Every input of $calB union calD$ has a factor at most $y$, as $y^3>N$. Hence its $T_(y)(n)$ equals $-A_(D)(n)-J(n)$. Substituting (54) into (41) proves unconditionally
#eq(55)[$ pi_2(2x)-pi_2(x)=2N_3-sum_(n in calB union calD) A_(D)(n)+o(x/L^2). $]

The cancellation of the explicit constant holds regardless of the number of twin pairs. The remaining sum is over squarefree integers with at least five distinct prime factors. A five-factor input, if present with all five logarithms between $0.19 L$ and $0.21 L$, would have an adverse sign. Indeed, exactly the empty product, singletons and pairs are at most $D$ for large $x$, giving $A_(D)(n)=1-5+10=6$.
#pagebreak()
== Scope of the reduction

As a check on the cancellation, apply the proof of (46) directly to $A_(D)$ and use (48). For every fixed $a>0$ this gives
#eq(56)[$ sum_(n in calA) A_(D)(n) ll_(a) x L^(-a). $]
This estimate includes the very primes one wants to count, each with weight one. Applying it to the restricted sum in (55) would lose the distinction.

The sum in (55) keeps the genuine prime condition on $n-2$. For instance, a fixed positive surplus of $2N_3$ over that sum in units of $x/L^2$ along an unbounded sequence would suffice. Nothing in (55) requires infinitude itself to have such a rate. The upper sieves in this section bound discarded ranges. They do not control the sign of the remaining sum.

One distinction between (55) and the local comparison is worth making. The factors of the integer $p+2$ enter the local count in (29) through a product with nonnegative terms. In (55) they enter through a truncated alternating sum on composites only. The three-prime comparison does not evaluate this alternating sum. A last pair would require its value to be $2N_3+o(x/L^2)$ on every sufficiently large dyadic interval.

#heading(level:1,numbering:none)[References]

\[1\] J. Maynard. #refu("https://arxiv.org/pdf/1405.2593#page=3","Dense clusters of primes in subsets"). Theorem 3.4.

\[2\] P. D. T. A. Elliott. #refu("https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/0886-01.pdf","The multiplicative group of rationals generated by the shifted primes"). RIMS Kôkyûroku 886 (1994), 1–9.

\[3\] B. Pouly. #refu("https://hexagonmath.org/pdf/2612.08594v1","Primes in a fixed residue class with an arbitrary weight on the quotient"). Preprint, Proposition 2.2 and §§11–12.

\[4\] K. Ford. #refu("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes, §§2–3.

\[5\] Y. Fan. #refu("https://hexagonmath.org/2612.03773v2","Representing positive rationals by three shifted primes"). Preprint, version 2.