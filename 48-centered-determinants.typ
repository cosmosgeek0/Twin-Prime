#set document(title:"Centered prime weights on a determinant of two",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 48 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:17.8pt,weight:"bold")[Centered prime weights on a determinant of two]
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
#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* We express the discrepancy in the logarithmically weighted twin count by a sum of products of two centered functions on $b v-a u=2$. Both long arguments exceed the square root and their product exceeds $X^(41/40)$. There are no signed cofactor weights. The two comparisons with only one prime label hold in mean square over both cofactors. A last twin pair would force a positive lower bound for a fourfold correlation along the differences of every sufficiently large set of short shifts. Using a signed sieve on the squared correlation, we also require a prime and an integer with at most two prime factors on opposite sides of the shift.]]

= A centered identity
Put $L=log X$, $ell=log L$, $I=(X,2X-2]$ and
#eq(1)[$ z=exp(L^(1/4)), quad Y=sqrt(X) exp(L^(3/10)),
 quad w=exp(ell^(3/2)) . $]
Write $P^-(n)$ for the least prime factor, $P^-(1)=infinity$ and
#eq(2)[$ R_t(n)=ind_(P^-(n)>t), quad V(t)=product_(p<=t)(1-1/p).
 $]
The letter $p$ in prime products denotes a prime. Let $P(n)$ equal $log n$ at primes and zero elsewhere. Set
#eq(3)[$ U(n)=R_w(n)/V(w), quad g(n)=P(n)-U(n), $]
#eq(4)[$ T=sum_(x in I) P(x)P(x+2), quad
 Sg=2 product_(p>2)(1-1/(p-1)^2). $]
The word centered refers to the specified local comparison $U$. The mean of $g$ on a particular progression is not assumed to be zero.

Use coprime squarefree integers $a,b>1$, both with least prime factor above $z$. For each such pair let $calL_(a,b)$ consist of the positive integer solutions
#eq(5)[$ b v-a u=2, quad a u in I, quad
 u,v>Y, quad u v>X^(41/40) . $]
#pagebreak()
The labels $u,v$ are integers. Primality is encoded by $P$ in (3). Define $I_(a,b)$ by the real conditions
#eq(6)[$ x in I, quad x>a Y, quad x+2>b Y, quad
 x(x+2)>a b X^(41/40) . $]
This is a possibly empty interval. Write $t_(a,b)=abs(I_(a,b))/X$ for its relative length and $H_(a,b)=X/(a b)$. Let $calR$ denote the permitted cofactor pairs with $I_(a,b)$ nonempty. Then
#eq(7)[$ a,b<=2X/Y, quad a b<=4 X^(39/40), quad
 H_(a,b)>=X^(1/40)/4 . $]
For functions $f,h$ put
#eq(8)[$ D_(a,b)(f,h)=1/H_(a,b)
 sum_((u,v) in calL_(a,b)) f(u)h(v) . $]

*Theorem 1.* With the conditions above,
#eq(9)[$ sum_((a,b) in calR) sum_((u,v) in calL_(a,b)) g(u)g(v)
 = T-Sg X+O(X L^(-0.09)) . $]
Moreover, for $(f,h)$ equal to $(P,U)$, $(U,P)$ or $(U,U)$ and every fixed $J>0$,
#eq(10)[$ sum_((a,b) in calR) 1/(a b)
 abs(D_(a,b)(f,h)-Sg t_(a,b))^2 ll_J L^(-J) . $]
For fixed $a,b$, increasing $u$ by $b$ increases $v$ by $a$. The subtractions in the two copies of (3) leave a correlation along exactly this common progression. Keeping $t_(a,b)$ in (10) is essential. Near a boundary, most of the nominal interval can be missing.

Theorem 1 gives a direct sufficient condition. On any unbounded sequence where the left side of (9) exceeds $-(1-eps) Sg X$ for a fixed $eps>0$, one obtains $T gg_eps X$ and therefore infinitely many twin primes.
#pagebreak()
== A necessary fourfold correlation
One can keep $calR$ or enlarge it to the set $calR_0$ of all coprime odd $a,b>1$ satisfying (7) with $I_(a,b)$ nonempty. This removes both the squarefree and roughness restrictions. For either set $calA$ define
#eq(11)[$ C_calA(j)=sum_((a,b) in calA)
 sum_((u,v),(u+j b,v+j a) in calL_(a,b))
 g(u)g(v)g(u+j b)g(v+j a) . $]
The inner sum is over one solution whose translate also belongs to the interval. We continue to define $calL_(a,b)$ by (5) in the enlarged set.

*Theorem 2.* Suppose that for a fixed $eps>0$ one has
#eq(12)[$ abs(T-Sg X)>=eps X . $]
Let $calH$ be any finite set of integers, of cardinality $K>=L^9$ and diameter at most $X^0.024$. For all large $X$ satisfying (12),
#eq(13)[$ sum_(h,k in calH,h!=k) C_calA(h-k)
 gg_eps K^2 X/L^(3/2) . $]
The choice of the set may depend on $X$. In particular a last pair would force (13) for every sufficiently large $X$. Thus an upper bound of smaller order on one unbounded sequence, with a single admissible choice at each scale, would suffice. This remains an open estimate.

For $j!=0$ the four arguments in (11) have determinant
#eq(14)[$ u(v+j a)-v(u+j b)=-2 j . $]
The differences are multiples of the same $j$. When using $calR$ one has $C_calR(j)=0$ unless $6 divides j$. Indeed all four arguments must avoid two and three. Oddness forces $j$ even. Modulo three the units $a u,b v$ at distance two have only one possibility, forcing $j$ divisible by three. This second argument need not apply to $calR_0$.

#pagebreak()
= The uncentered calculation
For $x in I$ use the two inputs $x,x+2$. Write $J(f,h)=sum_(x in I) f(x)h(x+2)$, and set
#eq(15)[$ M(n)=mu^2(n)R_z(n) sum_(p divides n,p>Y)log p, quad A=M-P . $]
Since $Y^2>2X$, at most one prime enters the sum. Thus $M$ agrees with $P$ on primes, and $A$ counts only composites. A composite in $A$ has a unique representation $a p$ with $p>Y$. Its cofactor $a$ lies below $p$. In particular its squarefreeness condition reduces to that of $a$.

For a real input $t asymp X$ define
#eq(16)[$ m(t)=V(z)(log t-sum_(z<p<=Y)(log p)/p) . $]
The function is generally large. It must be retained until the two marginal terms have been evaluated. We write $calE$ for an error of size $O(X L^(-0.09))$ in unnormalized counts.

*Lemma 3.* We have
#eq(17)[$ J(M,P)=Sg integral_I m(t) dif t+calE , $]
$ J(P,M)=Sg integral_I m(t+2) dif t+calE , $
#eq(18)[$ J(M,M)=Sg integral_I m(t)m(t+2) dif t+calE . $]
Consequently
#eq(19)[$ J(A,A)=T-Sg X+
 Sg integral_I (m(t)-1)(m(t+2)-1) dif t+calE . $]

*Proof.* On squarefree integers,
#eq(20)[$ M(n)=R_z(n)(log n-sum_(z<p<=Y,p divides n) log p) . $]
Replacing $M$ by (20) everywhere costs less than $X L^(-J)$ for any fixed $J$ and large $X$, since only $O(X/z)$ rough integers are nonsquarefree. One can also use Cauchy and divisor moments if polynomial divisor weights are present.
#pagebreak()
== The comparison opposite a prime
We restrict to odd arguments and exclude the odd primes through $z$ by inclusion and exclusion through $k=floor(ell^2)$ factors. Write $e$ for a product in this expansion, so
#eq(21)[$ e<=E:=exp(L^(1/4)ell^2) . $]
The count of inputs hit by more than $k$ primes is at most a constant times
$ X (sum_(p<=z) 1/p)^(k+1)/(k+1)! . $
This saves arbitrary logarithmic powers, also after multiplying by fixed divisor powers by Cauchy. The reciprocal tail has the same saving, with $1/(p-1)$ in place of $1/p$ if needed.

In (17) the moduli in (20) are $e$ and $e p$, $z<p<=Y$. Each of the latter determines $p$ uniquely. For $e$ alone the term $log n$ is handled by partial summation. For all moduli below $sqrt(X)L^(-B)$ use maximal Bombieri–Vinogradov [2] with $B$ a sufficiently large fixed constant. For larger ones use the following estimate of Bombieri, Friedlander and Iwaniec, as stated in [3, Theorem 1.1]. For $s=plus.minus 2$, $Q^2<=t y$, $3<=y<=t$,
#eq(22)[$ sum_(q sm Q,(q,s)=1) abs(psi(t;q,s)-t/ph(q))
 ll t ((log y)/(log t))^2 (log log t)^C , $]
with an absolute exponent $C$. Here $psi$ denotes the sum of the von Mangoldt function on the indicated arithmetic progression up to $t$.

Only the two common endpoints are needed in this last estimate. Take $y=exp(4L^(3/10))$, since $Q<=Y E$ and $t asymp X$. The number of dyads is $O(L^(3/10))$. The coefficient $log p$ costs at most $O(L)$. Thus the total error in this range is
#eq(23)[$ ll X L^(3/10+1+2(3/10-1)) ell^C
 ll X L^(-0.09) . $]
The difference between prime and prime-power counts costs $X^(1/2+o(1))$ by the divisor bound. Endpoint changes by bounded amounts are harmless as well.
#pagebreak()
The main term has small-prime multiplier
$ product_(2<p<=z)(1-1/(p-1))=Sg V(z)(1+O(1/z)) . $
Replacing $1/(p-1)$ by $1/p$ for the large labels in (20) costs $O(L/z)$ in their multiplier. This proves (17) in both orientations. In particular no maximal estimate above the square root is required there.

== Two integer arguments
We recall the signed progression comparison used in [1, (32)–(34)]. For separated coefficients $alpha_i,beta_j$ bounded by fixed divisor and logarithmic powers, let $C_I(i,j)$ count the solutions of $i divides x,j divides x+2$ on an interval of length $T_0$ in our range. With $i<=X^r$, $j<=X^s$, one has
#eq(24)[$ abs(sum_(i,j) alpha_i beta_j
 (C_I(i,j) - (T_0 ind_(gcdop(i,j) divides 2))/lcm(i,j)))
 ll_J X L^(-J) $]
for every fixed $J$, provided both inequalities
#eq(25)[$ 3/20+7/10(r+s)+1/4 max(r,s)<1, quad
 7/8(r+s)+1/8 max(r,s)<1 $]
hold with fixed slack. The absolute value is taken after summation. This follows by Poisson summation, separating the smooth transform and using Bettin–Chandee [4, Theorem 1] with the frequency as third variable. The proof in [1] includes the powers in (25). For odd moduli subtract the term with the first modulus doubled to restrict to odd $x$. Partial summation allows the two logarithms of the inputs.

For (18) all moduli have size at most $Y E=X^(1/2+o(1))$, so (25) holds. When the two large prime labels coincide, the integer count is zero, and omitting their equality in reciprocal products costs $O(X L^(O(1))/z)$ by square summation. The local survival factor is
$ 1/2 product_(2<p<=z)(1-2/p)=Sg V(z)^2(1+O(1/z)) . $
This proves (18). Expansion of $J(M-P,M-P)$ gives (19), using $abs(I)=X-2$. #endproof
#pagebreak()
= Keeping the exact moving intervals
The following reciprocal identity explains both the unit subtraction in (19) and the normalization in (10). Put
#eq(26)[$ B(R)=sum_(a<=R) mu^2(a) R_z(a)/a . $]
Uniformly for $X^0.4<=R<=2X$ and every fixed $J>0$,
#eq(27)[$ B(R)=V(z)(log R+gamma+sum_(p<=z)(log p)/(p-1))
 +O_J(L^(-J)). $]
Indeed squareful terms cost $O(L/z)$. Expand the exclusion through order $k$ as in (21), now including two. Each coefficient contributes
$ mu(e)/e (log(R/e)+gamma+O(e/R)) . $
The rounding costs $O(E/R)$. The factorial estimate allows completion of the two Euler sums. For the logarithmic term one can use $log e<=omega(e) log z$ on each omitted order, with $omega$ counting distinct prime factors. This gives (27).

By the classical prime number theorem with remainder,
#eq(28)[$ sum_(p<=y)(log p)/(p-1)=log y-gamma+O_J(L^(-J))
 quad (z<=y<=2X) . $]
For the constant, first sum $Lambda(n)/n$ by partial summation. The constant term equals $-gamma$ from the Laurent expansion of $-zeta'(s)/zeta(s)$ at one. Completing the prime powers at primes through $y$ costs $O(y^(-1/2) log^2 y)$. Equations (16), (27) and (28) imply
#eq(29)[$ B(t/Y)=m(t)+O_J(L^(-J)) quad (t asymp X). $]

Consequently the integral in (19) counts the reciprocal cofactor mass restricted by $a,b>1$, $x>a Y$ and $x+2>b Y$. Equality at a boundary has measure zero. Pairs sharing a prime factor may be removed since their reciprocal mass is $O(L^2/z)$. It remains to handle the last inequality in (6).
#pagebreak()
== Removing a triangle in the prime ranges
Put $D=X^(41/40)$. Remove from $J(A,A)$ the terms with $p,q>Y$ and $p q<=D$, where $p,q$ are the two large prime labels. Both primes are then at most $D/Y<X^0.525$. No unit cofactor can occur. We claim that the removed sum is
#eq(30)[$ Sg X V(z)^2 1/2 log^2(D/Y^2) + O_J(X L^(-J)) $]
for every fixed $J$.

Use the truncation (21) at each position. For $p,q$ in a pair of dyads meeting the triangle, the sum of upper modulus exponents in (25) is at most $1.025+o(1)$ and the maximum is at most $0.525+o(1)$. The left sides of (25) are at most $0.99875+o(1)$ and $0.9625+o(1)$, respectively. To separate the exact condition $p q<=D$, replace the two logarithms by the integers $floor(X^3 log p)$ and $floor(X^3 log q)$ and compare their sum to $floor(X^3 log(floor(D)+1/2))$. The comparison is exact by spacing of integers near $D$. A discrete Fourier expansion of this interval on a cyclic group of size $ceil(100 X^3 L)$ costs $O(L)$ in absolute coefficient sum. This is the argument of [5, (79)].

Apply (24) as for (18). The large-label part of the main term is
#eq(31)[$ sum_(p,q>Y,p q<=D) (log p log q)/(p q)
 = integral_Y^(D/Y) log(D/(t Y)) (dif t)/t+O_J(L^(-J)) . $]
This follows twice from (28) and partial summation. The integral equals the logarithmic area in (30). The omission of repeated labels is harmless as in Lemma 3. This proves (30).

#pagebreak()
== The same triangle for the reciprocal sum
At a given real $x in I$, write $A=x/Y$ and $B=(x+2)/Y$. On $a<A$, $b<B$, the condition for deletion is
#eq(32)[$ a b >= x(x+2)/D=A B Y^2/D . $]
Both lower endpoints for nonempty sections are at least a constant times $X^0.475$. Apply (27) on these sections, taking differences to cancel the constant. Then apply partial summation in the other coordinate. The reciprocal mass deleted, with the cofactor restrictions of Section 1, is uniformly
#eq(33)[$ V(z)^2 integral_(A Y^2/D)^A log((D t)/(A Y^2)) (dif t)/t
 +O_J(L^(-J))
 = V(z)^2 1/2 log^2(D/Y^2)+O_J(L^(-J)) . $]
Endpoints can cost at most a power-saving error here. Dropping common primes costs $O(L^2/z)$ as before. The logarithmic area is independent of $x$. Thus applying (30) to the left side of (19) and (33) to the right side gives
#eq(34)[$ sum_((a,b) in calR) sum_((u,v) in calL_(a,b)) P(u)P(v)
 =T-Sg X+Sg X sum_((a,b) in calR) t_(a,b)/(a b) +calE . $]
This is an identity for all eligible pairs, without choices of signs on $a,b$. Replacing the moving intervals by whole cofactor boxes would require a new boundary estimate. In particular the total reciprocal mass here can grow with $X$.

= Removing the individual prime terms
We now prove (10). Throughout this section an error called negligible has size $O_J(L^(-J))$ for every fixed $J$ in the indicated normalization. For each cofactor pair the integer solutions in (5) form an interval on a progression, of length $t_(a,b) H_(a,b)+O(1)$ in the progression parameter. Define
#eq(35)[$ k_0=floor(ell), quad E_0=exp(2ell^(5/2)) . $]
#pagebreak()
When inserting $U$ we truncate the exclusion through $w$ at order $k_0$ with divisors of size at most $E_0$. This has negligible cost even for each individual pair. Indeed, for a squarefree product $d$ of $k_0+1$ sieving primes, the condition $d divides v$ selects one parameter class modulo $d$, since $gcdop(d,a)=1$. Its count is at most $H_(a,b)/d+1$. Thus the normalized omitted cost, before logarithmic factors, is
#eq(36)[$ ll (sum_(p<=w)1/p)^(k_0+1)/(k_0+1)! + E_0/H_(a,b) . $]
The first sum of prime reciprocals is $O(log ell)$. The estimate holds for $u$ as well. For two simultaneous sieve factors one can instead truncate the event $p divides u v$ at each prime, with at most two classes. Replace the last term in (36) by $2^(k_0+1) E_0/H_(a,b)$ and double the reciprocal sum.

For $(U,U)$ the local density is $1/2$ at two and $1-2/p$ at odd primes through $w$. The two roots are different by the shift. Hence
#eq(37)[$ D_(a,b)(U,U)
 =t_(a,b)/(2V(w)^2) product_(2<p<=w)(1-2/p)+O_J(L^(-J))
 =Sg t_(a,b)+O_J(L^(-J)). $]

== Small conductors in the mixed comparison
In $D_(a,b)(P,U)$, for the term $d divides v$ we need
#eq(38)[$ u in I_(a,b)/a, quad u equiv -2 overline(a) " mod " b d . $]
Only odd $d$ contribute. All prime labels $u$ exceed $b d$ for large $X$ by (1), (7) and (35). Use characters modulo $b d$. Those induced from characters modulo $d$ give exactly
#eq(39)[$ 1/ph(b) sum_(u in I_(a,b)/a,u equiv -2 overline(a) " mod " d) P(u) . $]
This uses $gcdop(b,d)=1$. No correction for multiples of primes in $b$ is needed.
#pagebreak()
By maximal Bombieri–Vinogradov at scale $2X/a$, summing the absolute errors of (39) over $d$ costs $O_J(X/(a ph(b)L^J))$. This permits arbitrary endpoints and reduced classes modulo $d$. Removing prime powers before the factor $1/ph(b)$ costs at most $O(E_0 sqrt(X/a) L^2)$ over these moduli. After normalization by $H_(a,b)$, summing the main terms of (39) with the sieve coefficients and dividing by $V(w)$ gives
#eq(40)[$ t_(a,b) b/ph(b) 1/V(w) product_(2<p<=w)(1-1/(p-1))
 = Sg t_(a,b)+O_J(L^(-J)) . $]
The factorial bound applies to the reciprocal tail, and $b/ph(b)=1+O(L/z)$.

== The remaining characters
Work on $a sm A$, $b sm B$, writing $N=X/A$. The aim is a negligible squared mean with denominator $A B$. Discard those $b$ with $tau(b)>exp(ell^(5/2))$. Their proportion is $O(L exp(-ell^(5/2)))$ by summing $tau(b)$, and the original $D_(a,b)(P,U)$ is bounded by a fixed logarithmic power by counting the progression. This removal is made before estimating the truncated expansion.

Every remaining primitive conductor $r$ divides $b d$ and contains a prime of $b$. In particular $r>z$. Let $r sm R$, so $R<=B d$ up to constant factors. For an interval $J_0$ in the range of $u$ put
#eq(41)[$ Z_r(a,J_0)=sum_(chi " primitive mod " r)
 overline(chi)(-2 overline(a)) sum_(u in J_0) P(u) chi(u) , $]
with the outer coefficient zero on nonunits $a$. This is the primitive expression for the corresponding characters modulo $b d$ on our unit support. The factor multiplying (41) in the normalized sum has absolute value at most
$ (a b)/(X ph(b d) V(w)) ll L^(O(1))/N . $
At fixed $b$ we may use Cauchy on $d$ and $r divides b d$ at a total cost $exp(O(ell^(5/2)))$ since there are at most $E_0$ choices for $d$ and $tau(b d)<=tau(b)tau(d)$.
#pagebreak()
For fixed $d,r$, the number of eligible $b$ is at most $O(B d/R)$ since $r divides b d$. At each $a$ replace the true interval by a maximum in (41) over all subintervals of $[1,3N]$. Character orthogonality in $a$ gives
#eq(42)[$ sum_(a sm A) max_(J_0) abs(Z_r(a,J_0))^2
 ll (A+R)L sum_(J_1) sum_(chi " primitive mod " r)
 abs(sum_(u in J_1)P(u)chi(u))^2 . $]
Here $J_1$ ranges over dyadic subintervals in a binary partition of the ambient range. Indeed each interval is a union of $O(L)$ such blocks. For a fixed block the characters on $a$ are distinct up to fixed unit factors, and the range uses each class at most $1+O(A/R)$ times.

Summing (42) over $r sm R$, the multiplicative large sieve [2] bounds the right side by
#eq(43)[$ ll (A+R)(N+R^2)N L^(O(1)) . $]
At each level of the partition the squared coefficient norms on the blocks sum to $O(N L^2)$. Combining the multiplicity of $b$, the normalization and the costs above, the mean square on a box is at most
#eq(44)[$ ll exp(O(ell^(5/2))) (1/A+1/R)(1+R^2/N) $]
per conductor dyad. Both $A,R gg z$, while
#eq(45)[$ R/N ll (A B E_0)/X, quad
 R^2/(A N) ll (B^2 E_0^2)/X . $]
The first saves a power by (7). The second is at most a constant times $E_0^2 exp(-2L^(3/10))$. All four terms in (44) therefore give negligible errors, even summed over the boxes.

For the reversed comparison interchange $a,b$, replace the shift by its negative and translate the real interval. The same proof applies. This proves (10). Expanding (3) in (9), applying Cauchy to (10) with $sum 1/(a b) ll L^2$, and using (34) now proves (9). #endproof

#pagebreak()
= Consequences for nonzero shifts
Fix $(a,b)$ and parameterize its solutions by
$ (u,v)=(u_0+b t,v_0+a t) quad (t in ZZ). $
Use $f_(a,b)(t)=g(u)g(v)$ on the progression interval and zero elsewhere. Its support is in an interval of length at most $H_(a,b)+1$. For a set $calH$ as in Theorem 2 define
#eq(46)[$ F_(a,b)(t)=sum_(h in calH) f_(a,b)(t+h) . $]
The sum over $t$ of $F_(a,b)$ is $K$ times that of $f_(a,b)$. The diameter restriction can in fact be relaxed to $H_(a,b)$ if different sets of shifts of the same cardinality are used on different progressions. In either case
#eq(47)[$ sum_((a,b) in calR) abs("supp" F_(a,b))
 ll sum_((a,b) in calR) H_(a,b) ll X L^(3/2) . $]
For the last inequality, the reciprocal sum of $z$-rough integers up to $2X$ is bounded by
$ product_(z<p<=2X) (1-1/p)^(-1) ll L/(log z)=L^(3/4) . $

Under (12), equation (9) and Cauchy's inequality give
#eq(48)[$ sum_((a,b) in calR) sum_t abs(F_(a,b)(t))^2
 gg_eps K^2 X/L^(3/2) . $]
The summands are now nonnegative, so we can enlarge the set to $calR_0$. On either set the terms with coincident shifts cost
#eq(49)[$ K C_calA(0) ll K L^4 sum_((a,b) in calR_0) H_(a,b)
 ll K X L^6 . $]
Indeed $abs(g) ll L$ by Mertens' theorem, and the unrestricted harmonic sums cost at most $O(L)$ each. Subtracting (49) from (48) and expanding the remaining terms proves (13) since $K>=L^9$. #endproof
#pagebreak()
== Two choices of displacements
First take $D_0=product_(p<=0.01L) p$ and $calH=D_0 d {1,dots,K}$ for any positive integer $d$ with $K D_0 d<=X^0.024$. For cofactor pairs in $calR$, the support of (46) lies in at most $rho D_0$ residue classes modulo $D_0$, with
#eq(50)[$ rho=1/2 product_(2<p<=0.01 L)(1-2/p) asymp 1/ell^2 . $]
Indeed all shifts preserve the excluded classes, and $w>0.01L$. The extra rounding of $O(D_0)$ per progression is absorbed by $rho H_(a,b)$ by (7) and the prime number theorem. Thus (47) gains a factor $O(ell^(-2))$ and (13) improves to
#eq(51)[$ sum_(h,k in calH,h!=k) C_calA(h-k)
 gg_eps K^2 X ell^2/L^(3/2) . $]
The same proof permits enlargement after Cauchy.

A second choice forces a large displacement on every participating progression. Put $K=ceil(L^9)$ and take any $K$ real numbers $theta_i in [0,1/2]$ with mutual spacings at least $L^(-11)$. Use
#eq(52)[$ h_i(a,b)=floor(theta_i H_(a,b)), quad j_(i k)=h_i(a,b)-h_k(a,b) . $]
By (7) the shifts are distinct. Equations (46)–(49) give
#eq(53)[$ sum_((a,b) in calA) sum_(i!=k) sum_t f_(a,b)(t) f_(a,b)(t+j_(i k))
 gg_eps K^2 X/L^(3/2) . $]
Here the difference of the products at the two arguments is
$ a b j_(i k)=(theta_i-theta_k) X+O(a b) . $
In particular it has magnitude at least $X/(2L^11)$ for large $X$. In (53) the indices of the second copy vary with the cofactors. The fixed-shift correlation in (11) does not allow this dependence.
#pagebreak()
= Restricting the shift by primality
Put $H=floor(X^0.024)$. The following consequence of (12) concerns individual differences.

*Theorem 4.* For each of $calA=calR,calR_0$, if (12) holds, there are $gg_eps H/L^25$ positive integers $j<=H$ for which
#eq(54)[$ j+1 in PP, quad P^-(j-1)>z, quad
 C_calA(j) gg_eps X/L^(3/2) . $]
Under a last twin pair, $j-1$ must be composite for all but a bounded number of these $j$. No assertion that it is prime follows from (54).

== Fourier mass near zero
Put $e(t)=exp(2pi i t)$ and write $norm(t)$ for the distance to the nearest integer. The nonnegative measure
#eq(55)[$ dif nu(theta)=sum_((a,b) in calA)
 abs(sum_t f_(a,b)(t)e(t theta))^2 dif theta $]
on $bb(R)/ZZ$ has Fourier coefficients $C_calA(j)$, real and even. Its total mass is $O(X L^6)$ by (49). In (48) take consecutive shifts through $K_0=ceil(H L^10)$. Their diameter is below $H_(a,b)$ for large $X$, even though it can exceed $H$. We obtain
#eq(56)[$ integral abs(1/K_0 sum_(k=1)^(K_0)e(k theta))^2 dif nu(theta)
 gg_eps X/L^(3/2) . $]
Off $norm(theta)<=1/(4H)$ the integrand is $O(L^(-20))$ by geometric summation. Hence
#eq(57)[$ nu {theta:norm(theta)<=1/(4H)} gg_eps X/L^(3/2) . $]
To extract positive shifts from this mass we need a weight whose real Fourier transform has a uniform lower bound, including on arcs far from zero.
#pagebreak()
== A weight on the shifts
For even $j$ with $0<j<=H$ put
#eq(58)[$ W(j)=(1-j/H) P(j+1) product_(2<p<=z) w_p(j) , $]
$ w_p(j)=1+2ind_(p divides j)-ind_(p divides j-1). $
Put $W(j)=0$ at other integers. This is nonnegative and supported on the first two conditions in (54). Write
#eq(59)[$ B=product_(2<p<=z) p/(p-1), quad
 Phi(theta)= 2/(H B) sum_j W(j)e(j theta) . $]

*Lemma 5.* For every fixed $J>0$,
#eq(60)[$ Phi(0)=1+O_J(L^(-J)), quad
 Re Phi(theta)>=-O_J(L^(-J)) . $]
On $norm(theta)<=1/(4H)$ the real part is bounded below by an absolute positive constant for large $X$.

The local calculation is as follows. At an odd prime $p<=z$ take $j+1$ uniformly among units and weight by $w_p(j)$. The mean weight is $p/(p-1)$. After dividing by this mean the distribution of $j$ modulo $p$ gives mass $3/p$ at zero, zero at $1$ and $-1$, and $1/p$ at all remaining classes. Thus each nontrivial Fourier coefficient is
#eq(61)[$ (2-2cos(2pi a/p))/p >=0 quad (p " does not divide " a) . $]
At two, $j$ is even. The choice of the coefficient two in (58) ensures the nonnegativity in (61). The rest of the proof makes the approximation by this local calculation uniform in the frequency.

#pagebreak()
== Minor arcs
*Proof of Lemma 5.* Expand the product in (58) and retain at most $k=floor(ell^2)$ nonconstant choices. Each term puts $j$ in a residue class modulo a squarefree odd $d<=E$ of (21), in addition to the parity condition. The sum of the absolute coefficients at a given $d$ is at most $3^(omega(d))$. The truncation changes the normalized sum by $O_J(L^(-J))$ for every $J$, uniformly in $theta$. Indeed the omitted terms require at least $k+1$ distinct odd primes through $z$ dividing $j(j-1)$. Counting the root classes bounds this population by
#eq(62)[$ ll H (sum_(p<=z)2/p)^(k+1)/(k+1)! + exp(O(L^(1/4)ell^2)) . $]
Each of the original and truncated weights before the prime logarithm is bounded by $3^(omega(j)) 2^(omega(j-1))$ on $j>=2$. Cauchy and the fixed divisor moments absorb this loss. For complete averages with $j+1$ a unit, the absolute tail is also negligible by the factorial bound with $3/(p-1)$.

Put $B_0=exp(L^0.35)$. The major arcs are
#eq(63)[$ norm(theta-a/q)<=B_0/H, quad
 1<=q<=B_0, quad gcdop(a,q)=1 . $]
On their complement expand a residue condition modulo $2d$ in additive characters, at absolute coefficient cost one. Each new frequency $omega=theta+l/(2d)$ has an approximation $b/r$ with
$ r<=H/B_0, quad abs(omega-b/r)<=B_0/(r H), quad gcdop(b,r)=1 $
by Dirichlet's theorem. Necessarily $r>B_0/(2d)$, since otherwise subtracting $l/(2d)$ gives (63).

Since $B_0/(r H)<=1/r^2$, the Vinogradov–Vaughan estimate [7] and partial summation now bound the corresponding prime sum by
#eq(64)[$ ll (H/sqrt(r)+H^(4/5)+sqrt(H r)) L^C . $]
One may shift $j$ to $j+1$ in this sum. The proper prime powers cost $O(sqrt(H)L^2)$. Since $E=exp(o(L^0.35))$, summing over the retained terms proves the required arbitrary logarithmic saving off the major arcs.
#pagebreak()
== Major arcs
Write $theta=a/q+beta$ modulo one as in (63). After fixing a term of the expansion, all periodic conditions have modulus dividing $m=lcm(2d,q)<=2E B_0$. The prime number theorem for progressions with the possible exceptional character retained [6] gives the principal term as the complete unit mean times
#eq(65)[$ integral_0^H (1-t/H)e(beta t) dif t . $]
Units here are for the variable $j+1$. If a primitive real exceptional character $chi$ of conductor $r_0$ has a real zero $beta_0$ in the exceptional range and $r_0 divides m$, there is also a subtracted term. Its complete mean includes $chi(j+1)$ and its integral has the extra factor $(t+1)^(beta_0-1)$.

Here are details on uniformity. For all the moduli under consideration retain at most one primitive real character with a zero above $1-c_1/sqrt(L)$, taking $c_1$ sufficiently small by the Landau–Page theorem at modulus bound $exp(sqrt(L))$. All other real-zero terms can be absorbed into $O(H exp(-c_2 sqrt(L)))$ in the progression estimate, by decreasing $c_2$. Apply the estimate above $sqrt(H)$ and bound the smaller arguments trivially. Summing over residues and the retained divisors and integrating by parts against the cutoff costs at most $exp(O(L^0.35))$, including the factor $1+H abs(beta)$. These costs preserve arbitrary logarithmic savings. The same is true of changes at the endpoints, the nonunits which are prime, and deleting proper prime powers.

We may restore all terms in the complete means by (62) and its complete-average counterpart. For the exceptional mean this assertion uses the common uniform measure on units of a multiple of all the moduli and $r_0$. A term with $r_0$ not dividing its period has zero mean with $chi$ inserted, by primitivity. This follows by averaging on the kernel of reduction to that period. Thus restoring the full product also respects the conductor restriction.
#pagebreak()
== Signs of the complete means
The principal complete mean divided by $B$ is a product of local Fourier coefficients by the Chinese remainder theorem. At odd primes through $z$ these are given by (61), with value one at frequency zero. A higher prime power in the reduced denominator gives zero by summing the lifts. At two the factor is one for denominator two and zero at higher powers. An odd prime $p>z$ occurring once in the denominator contributes a factor of modulus $1/(p-1)$, by summing the additive character over the units of $j+1$. At higher powers it gives zero.

Thus the normalized product is nonnegative real or has modulus $O(1/z)$. The real part of (65) equals
#eq(66)[$ H/2 (sin(pi H beta)/(pi H beta))^2 , $]
with the continuous value at zero. The integral has absolute value at most $H/2$.

For a possible exceptional character, its normalized local mean at an odd prime $p divides r_0$ has modulus at most
#eq(67)[$ (sqrt(p)+3)/(p-1) . $]
The odd part of a primitive real conductor is squarefree. The ordinary sum over units is a quadratic Gauss sum or zero, and changing the coefficients at the two classes in (58) adds at most three. Higher powers of $p$ in the additive denominator again give zero. All other normalized factors have modulus at most one, including that at two. The product is therefore $O_eps(r_0^(-1/2+eps))$, since the two-part of $r_0$ is bounded. By Siegel's theorem [6] and $1-beta_0<c_1/sqrt(L)$, the conductor exceeds every fixed power of $L$ for sufficiently large $X$. This error is ineffective but negligible in (60).

On the arc of zero, the principal product equals one. Formula (66) gives the asserted lower bound on the smaller arc. This proves Lemma 5. #endproof
#pagebreak()
== Large correlations at individual shifts
*Proof of Theorem 4.* Integrate the real part of (59) against the measure (55). By (49), (57) and Lemma 5,
#eq(68)[$ 2/(H B) sum_j W(j)C_calA(j) gg_eps X/L^(3/2) . $]
The normalized weights have mass $1+o(1)$. They also satisfy
#eq(69)[$ sum_j (2W(j)/(H B))^2 ll L^10/H . $]
Indeed $W(j)^2 ll L^2 9^(omega(j))$, and $9^(omega(j))$ is bounded above by the number of ordered factorizations into nine positive integers. Its sum through $H$ is $O(H L^8)$.

Cauchy's inequality for the autocorrelation gives $abs(C_calA(j))<=C_calA(0) ll X L^6$. Retain the indices whose correlation exceeds a sufficiently small fixed multiple of $X/L^(3/2)$ in (68). Their normalized mass is $gg_eps L^(-15/2)$. Cauchy and (69) give $gg_eps H/L^25$ distinct indices. Each has the first two properties of (54) by construction. #endproof

== An upper estimate that would suffice
Equations (9) and (10) separate the two first-order prime comparisons from the product of the two centered functions. Theorem 2 gives a way to use an upper estimate for four factors, with freedom to choose the differences. Theorem 4 forces an additional prime on the displacement. For example, along an unbounded sequence it would suffice to prove
#eq(70)[$ 2/(H B) sum_j W(j)C_calR(j) <= o(X/L^(3/2)) . $]
Indeed if $abs(T-Sg X)/X$ did not tend to zero there, one could apply (68) along a subsequence with fixed $eps>0$. Such a bound would imply more than infinitude.

The sign of (9) is lost in the square (48). The shift $j+1$ in (54) is prime, but the sifting of $j-1$ permits composites. These two issues prevent a direct inference of twin primes from the forced correlations alone.

#pagebreak()
= A prime and at most two prime factors
We now replace the lower bound for $C_calA$ by one for its absolute value. In exchange we can impose an additional restriction on the factorization of $j-1$.

*Theorem 6.* Let $H=floor(X^0.024)$. Under (12), for either set of cofactors in Theorem 2, at least $c_eps H/L^42$ integers $j<=H$ satisfy
#eq(71)[$ j+1 in PP, quad mu^2(j-1)=1, quad
 P^-(j-1)>H^(1/8), quad Omega(j-1)<=2 , $]
#eq(72)[$ abs(C_calA(j))>=c_eps X/L^(3/2) , $]
for some $c_eps>0$ and all sufficiently large $X$. Here $Omega$ counts prime factors with multiplicity. One may require $j>=H/L^100$. Thus under a last-pair hypothesis each surviving $j-1$ is a product of two distinct primes for large $X$.

The proof uses Chen's switching argument in a version adapted to the Fourier comparison. For the use of switching with exponential sums see Matomäki [8]. We detail the minor arcs because both sides of the switch must allow the local weights at small primes. The positivity in (54) is not claimed for the shifts in Theorem 6.

== The signed weight
Write $L_0=log H$. Put
#eq(73)[$ alpha=1/8, quad Z=H^alpha, quad Y_1=H^beta, quad D_1=H^kappa, $]
where $beta<1/3$, $kappa<1/2$ are sufficiently close to their upper endpoints and fixed. In particular $alpha+3beta>1$ and $4beta>1$. Let $R=L^B$ for a large fixed $B$ chosen later. In Sections 7–10 the letter $B$ denotes this exponent. For the local product normalization use
#eq(74)[$ B_R=product_(2<p<=R) p/(p-1) . $]
We use only even $j$ in $[H/L^100,H]$. Write $n=j+1$, $m=j-1$.
#pagebreak()
Use the two local products
#eq(75)[$ D_+(j)=product_(2<p<=R) (1+2 ind_(p divides j)-ind_(p divides m)) , $]
$ D_-(j)=product_(2<p<=R) (1+2 ind_(p divides j)-ind_(p divides n)) . $
If $m,n$ both avoid the odd primes through $R$, the products coincide. In the first expression we will use a prime at $n$, and in the second a product of three large primes at $m$.

Write $S^(+)(A,y;t)$ and $S^(-)(A,y;t)$ for the upper and lower linear sieve polynomials at $t$, of level $A$ on $R<p<=y$. Use the standard beta-sieve coefficients with sieve parameter two [9]. They bound the avoidance indicator from above and below, respectively. In particular the upper polynomial is nonnegative. In the unswitched term use
#eq(76)[$ G(m)=S^(-)(D_1,Z;m)
 -1/2 sum_(Z<p<=Y_1,p divides m) S^(+)(D_1/p,Z;m) . $]
The switched term is supported on $m=p_1 p_2 p_3$ with $Z<p_1<p_2<p_3$ prime. Assign a coefficient $b(m)$ equal to $1/2$ if $p_1<=Y_1<p_2$, one if $p_1>Y_1$, and zero otherwise, including off those triples.

For a parameter $s$ near one put
#eq(77)[$ T_0(s)=integral_(alpha<x<y<s-x-y)
 (b_0(x,y))/(x y (s-x-y)) dif x dif y , $]
where $b_0$ is $1/2$ for $x<=beta<y$, one for $x>beta$ and zero otherwise. This positive function is bounded away from zero and Lipschitz on a neighborhood of one. The region has linear boundaries, the denominators are bounded below there, and a region of positive area contributes. Choose a small fixed $eta>0$. Put
#eq(78)[$ D_2(m)=(T_0(1)+eta)/(T_0((log m)/L_0)) log(H+1) . $]
This multiplier is at least $log(H+1)$ throughout our interval for large $H$.
#pagebreak()
Define the real weight
#eq(79)[$ A(j)= D_+(j)P(n)G(m)
 -D_-(j) D_2(m)b(m) S^(+)(D_1,H^(1/5);n) , $]
and use zero outside the stated support. The dependence on $H$ is suppressed.

If $A(j)>0$ then $n$ is prime and $m$ has no prime divisor through $Z$. Indeed the second term before subtraction is nonnegative. For squarefree $m$ let $r$ count its prime factors through $Y_1$. The unswitched sieve coefficient on this support is at most $1-r/2$. For $r>=2$ it cannot be positive. For $r=1$ and $Omega(m)>=3$ there must be exactly three factors by $alpha+3beta>1$. The subtraction then has coefficient $1/2$. For $r=0$ and $Omega(m)>=3$ there must likewise be three by $4beta>1$, and the coefficient is one. In both cases $D_+=D_-$, and the upper sieve at $n$ is at least one. Hence positive weight forces (71) apart from nonsquarefree $m$. On the positive support those exceptions number $O(H/Z)$ by square counting. We will discard them after the Fourier estimate.

== The sieve constant
Write $s^(+)(A,y)$ and $s^(-)(A,y)$ for the sums of the corresponding sieve coefficients divided by $ph(d)$ over their moduli $d$. The density at a prime is $1/(p-1)$. Put
#eq(80)[$ c_H=s^(-)(D_1,Z)
 - 1/2 sum_(Z<p<=Y_1) (s^(+)(D_1/p,Z))/(p-1) $]
$ - (T_0(1)+eta) (log(H+1))/L_0 s^(+)(D_1,H^(1/5)). $

*Lemma 7.* The fixed parameters can be chosen so that
#eq(81)[$ c_H gg (log R)/L_0 . $]
We use this lower bound only to control the normalization. We will normalize by the exact expression (80).
#pagebreak()
*Proof.* Use the dimension-one linear sieve [9]. At $s=(log A)/(log y)$ the upper coefficient sum is bounded above by
$ (F(s)+o(1)) product_(R<p<=y)(1-1/(p-1)), $
and the lower sum is bounded below by the corresponding expression with $f(s)$. We use
#eq(82)[$ F(s)=(2exp(gamma))/s quad (1<=s<=3), quad
 f(s)=(2exp(gamma))/s log(s-1) quad (2<=s<=4). $]
The one-sided dimension condition is uniform by Mertens' theorem, since excluding primes through $R$ can only reduce the inverse products over subintervals. The product in the last bound is asymptotic to $(log R)/(log y)$. The errors are uniform over the compact parameter ranges here. If desired one can replace the upper sieve limit $y$ by $min(y,A^(2/5))$ in each upper polynomial. Its support already has largest prime below $A^(1/3)$, and the bound in (82) gives the same leading expression whenever the limit changes here. In particular $(kappa-t)/alpha$ stays in $[1,3]$ for $alpha<=t<=beta$ near the limiting parameters.

By prime reciprocal summation the limiting lower estimate for $c_H L_0/(exp(gamma) log R)$, as $kappa,beta$ tend from below to $1/2,1/3$ and $eta$ decreases to zero, is
#eq(83)[$ 4log 3-2 log 6-2I_0, quad
 I_0=integral_(1/8)^(1/3) (log(2-3t))/(t(1-t)) dif t . $]
Indeed the loss in the middle term is $integral_(1/8)^(1/3) dif t/(t(1/2-t))=2log 6$. In (77) the region $x>beta$ disappears in the limit and the first region gives $T_0(1) arrow.r I_0/2$ by integrating in $y$. The last upper sieve factor divided by $exp(gamma)$ contributes $2/kappa$ after scaling.

For $0<=x<=5/8$, differentiation gives $log(1+x)<=x-4x^2/13$. Integrating yields
#eq(84)[$ 13 I_0<=9 log(8/3)-42log(21/16)+15/2 <13 log(3/2) . $]
For the strict inequality use $log(8/3)<1$, $log(21/16)>10/37$ and $log(3/2)>2/5$, the latter two from $log t>2(t-1)/(t+1)$ for $t>1$. Thus (83) is positive. Continuity permits the stated fixed choices with strict margins. #endproof

#pagebreak()
= Exponential sums for the switch
For fixed $J>0$ we prove the bound
#eq(85)[$ abs(sum_j (1-j/H) A(j) e(j theta)) ll_J H L^(-J) $]
outside the arcs
#eq(86)[$ norm(theta-a/q)<=L^K/H, quad
 gcdop(a,q)=1, quad 1<=q<=L^K $]
for a sufficiently large fixed $K=K(J)$. The exponent $B$ in $R=L^B$ can then be taken larger than $K$. We give the details of the splitting needed for (85).

== A frequency observation
We use a box of positive integers with a fixed number of coordinates $u_i<=T_i$, $1<=T_i<=H^2$. Let the exponents $s_i$ be either one or two. Suppose a proportion at least $L^(-A_0)$ of its points satisfy
#eq(87)[$ norm(xi product_i u_i^(s_i))<=Delta, quad
 0<Delta<=H^(-delta) $]
for fixed $A_0,delta>0$. Then for some positive $r<=L^(O(1))$,
#eq(88)[$ norm(r xi) ll L^(O(1)) Delta/product_i T_i^(s_i) . $]
The constants may depend on the fixed data. Dyadic restrictions can be included by regarding the points as a subset of the box from one.

For the linear step allow an added constant in the phase. If $rho T$ integers through $T$ are hits with $rho>=L^(-C)$ and $T$ exceeds a sufficiently large power of $L$, two differ by some $d<=2/rho$. Put $u=norm(d xi)<=2Delta$. For nonzero $u$, multiplying the linear phase by $d$ shows that the hit count is at most
$ (2+T u)(1+2d Delta/u) . $
This counts integer lifts and then the possible points in each. Since $Delta$ is power-small the inequality forces $u ll rho^(-2)Delta/T$. The case $u=0$ is immediate.
#pagebreak()
For a quadratic monomial take all positive differences between two hits. For $gg rho^2 T$ different $h$ there are $gg rho^2 T$ pairs at that difference, by counting pairs and using the bound $T$ at each $h$. The linear observation on $2xi h u+xi h^2$ gives a multiplier of logarithmic size with tolerance $L^(O(1))Delta/T$ on $2xi h$. Pigeonhole the multiplier and apply the linear observation again in $h$. This gives (88) in one variable. If a monomial range is too short for these arguments, a single hit suffices since the corresponding power of that integer can be put in the multiplier.

For several variables, a logarithmic proportion of fibers have a logarithmic proportion of hits. Apply the one-variable result in the last coordinate and pigeonhole its multiplier before proceeding. At each stage the new tolerance is still bounded by a fixed negative power of $H$, decreasing the exponent if necessary. This proves (88).

== Reducing to two variables
In (75) expand at most $floor(ell^2)$ nonconstant choices. The moduli cost $exp(O_B(ell^3))=H^(o(1))$. As in (62), the error saves arbitrary logarithmic powers by the factorial bound. Other factors cost only fixed divisor moments at $j,j-1,j+1$ and logarithms, by Hölder. On the original side replace $P(n)$ by $Lambda(n)$ at negligible cost by square counting. Each modulus imposes a unit residue on the product variable, which is $n$ on the original side and $m$ on the switched side.

For the original prime use the Heath–Brown identity with three short Möbius variables. More explicitly, if $U_0=mu ind_([1,(2H)^(1/3)])$, then on integers through $2H$
#eq(89)[$ Lambda=sum_(i=1)^3 (-1)^(i-1) binom(3,i)
 U_0^(ast i) ast bold(1)^(ast(i-1)) ast log . $]
This follows since the third convolution power of the identity element minus $U_0 ast bold(1)$ is supported above $2H$. Convolve the binomial expansion with $Lambda$.
#pagebreak()
Split all variables into dyads. The overall product lies between $H/(2L^100)$ and $2H$. If a variable has length above $H^(1/2)$, it carries weight one or a logarithm. Leave it free and group the others together, obtaining a Type I sum with short variable of length $O(H^(1/2))$. Otherwise group the variables into two products of lengths $N<=M$ with $N>=H^(1/3-o(1))$. Indeed use a variable of length at least $H^(1/3)$ if present. Otherwise multiply until first passing that bound. The product is then at most $H^(2/3)$ and the complementary length is at least $H^(1/3-o(1))$. The dyadic losses here are logarithmic.

For the switched term take $p_2$ as the shorter variable and $p_1 p_3$ as the longer one. Its exponent lies between $beta$ and $(1-alpha)/2$ on the support. The ordering conditions can be separated by discrete Fourier expansion of integer comparisons at logarithmic cost. For example $p_1<p_2$ is an interval test on $p_1-p_2$ modulo an integer larger than $4H$. The two ranges defining $b$ are handled separately. The grouped coefficients are divisor-bounded with fixed logarithmic factors. Partial summation removes the triangular factor and $D_2$ using total variation $O(L)$, since $T_0$ is Lipschitz and separated from zero on the range used. We may thus take any product subinterval in the given range.

For Type I let $v$ be the short variable and $d_0$ the full modulus. The product $t=v d_0$ is at most $H^(1-delta)$ for a fixed $delta>0$, since $kappa<1/2$. Sum the free variable on its progression and group by $t$. On $t sm T$ the bound up to fixed logarithmic powers is
#eq(90)[$ sum_(t sm T) tau(t)^C min(H/T, norm(t theta)^(-1)) . $]
A failure to save any prescribed logarithmic power would give a logarithmic proportion of hits with tolerance $L^(O(1)) T/H$. This follows by discarding $tau(t)>L^A$ by divisor moments for sufficiently large $A$, then splitting at the indicated tolerance. Applying (88) contradicts the minor-arc assumption for sufficiently large $K$.
#pagebreak()
== Allocating the sieve factors in Type II
Let the two-variable product be $m n$ with lengths $M>=N$ as above. These letters now denote the two variables of a bilinear sum. Choose
$ 0<delta<1/20 min(1/2-kappa,1/3-beta) . $
Split the full squarefree modulus into factors $q,r$ of sizes $Q,R_1$, respectively. We arrange
#eq(91)[$ Q<=N H^(-3delta), quad Q R_1^2<=M H^(-3delta) . $]

Here is the construction. For the sieve part use capacities $N H^(-4delta)$ and $M H^(-kappa-4delta)$, whose product exceeds $D_1$ by a fixed power. First place any external prime $p$ in (76) in the first capacity. It fits because on that side $N>=H^(1/3-o(1))$ and $p<=H^beta$. Divide the available first capacity by that prime. The remaining sieve level is $D'=D_1/p$, or $D_1$ if there is no external prime.

For the beta-sieve support in descending primes $p_1>dots>p_t$, one has
#eq(92)[$ p_1 dots p_(i-1)p_i^2<=D' quad (1<=i<=t). $]
Indeed the defining inequality uses $p_i^3$ at odd $i$ for the upper weights and even $i$ for the lower. At the intermediate indices use the preceding inequality. The first lower index follows from $Z^2<D_1$. Thus the next prime fits in at least one of the two remaining capacities by (92). Attach the entire small-prime modulus, including two, to the first factor only. Its size $H^(o(1))$ is absorbed by the slack. Before this attachment the product is at most $H^kappa$, giving the second inequality of (91) by the second capacity.

A term imposes one unit residue on $m n$ modulo $q$ and the common residue $2$ or $-2$ modulo $r$ on its respective side. In the Cauchy step we keep the full first residue as an outer index. This is necessary when a small prime in (75) allows more than one class.
#pagebreak()
== The two-variable estimate
We can truncate the divisor count of the full modulus, and those of the two variables, at sufficiently large powers of $L$. For example before truncation the absolute sum for a given product $t$ is at most a logarithmic power times a fixed product of divisor powers at $t,t-1,t+1,t-2,t+2$. Each modulus divides a product of those integers, and the number of decompositions and class choices is divisor-bounded. Insert the corresponding extra divisor power divided by the truncation threshold and use Hölder and ordinary divisor moments. This costs any prescribed logarithmic saving. Henceforth the coefficients, multiplicities and first residue choices per $q$ cost fixed logarithmic powers. The two original variable coefficients remain separate from the modulus coefficients.

Apply Cauchy in $m,q$ and the first residue, at cost $M Q L^(O(1))$ in the squared estimate. Write $r_1=g_0 x,r_2=g_0 y$ in the expansion with $g_0=(r_1,r_2)$. The two conditions on $m$ require
#eq(93)[$ q g_0 divides n_1-n_2 . $]
This uses the fixed unit residue modulo $q$, the common unit modulo $g_0$ and $gcdop(q,g_0)=1$. After Cauchy extend the nonnegative square back to the full $m$ dyad, so no divisor cutoff on $m$ remains inside the geometric sum. On compatibility the step for $m$ is $q g_0 x y$. The original product restrictions leave an interval in $m$.

For $n_1=n_2$ the cost relative to $(M N)^2$ is $O(L^(O(1)) Q/N)$, by (91) and $sum_(r_1,r_2 sm R_1) gcdop(r_1,r_2) ll R_1^2 log(2R_1)$. Otherwise put $n_1-n_2=q g_0 h$. The step in the phase difference is $theta q^2 g_0^2 x y h$. For each nonzero $h$ there are $O(N)$ pairs. Summing the geometric bound, the normalized squared contribution is at most
#eq(94)[$ L^(O(1)) sum_(g_0<=2R_1) g_0/(N R_1^2)
 sum_(q,x,y,h)^* min(1,(Q R_1^2)/(M g_0 norm(theta q^2 g_0^2 x y h))) . $]
Here $q sm Q$, $x,y sm R_1/g_0$ and $0<abs(h) ll N/(Q g_0)$. We used $M g_0/(Q R_1^2) gg H^(3delta)$ to absorb rounding.
#pagebreak()
Enlarge the nonnegative sum to the indicated rectangular ranges, treating the signs of $h$ separately. Before the logarithmic factor, the contribution for fixed $g_0$ is $O(1/g_0^2)$ by counting. We may thus assume $g_0<=L^A$ for a sufficiently large fixed $A$. Failure of the required saving now forces a logarithmic proportion of the tuples for some $g_0$ to satisfy
#eq(95)[$ norm(theta q^2 g_0^2 x y h) <= L^(O(1)) (Q R_1^2)/(M g_0) . $]
The tolerance is power-small by (91). The product of the four scales, counting the first twice, is comparable to
$ Q^2 (R_1/g_0)^2 N/(Q g_0)=Q R_1^2 N/g_0^3 . $
Apply (88) to $g_0^2 theta$. This first gives tolerance $L^(O(1))g_0^2/(M N)$. Since $g_0<=L^A$, incorporate $g_0^2$ into the multiplier and the logarithmic loss. We obtain $norm(r theta)<=L^(O(1))/(M N)$ with $1<=r<=L^(O(1))$. Since $M N gg H/L^100$, this again places $theta$ in (86) for large enough $K$.

This proves (85). All powers of $L$ used in choosing $K$ depend on fixed divisor exponents, the requested saving and the fixed exponent margins. They are independent of $B$ in $R=L^B$. Indeed the multiplier from (75) has absolute coefficients bounded by a fixed divisor power, and its size enters the allocation only as $H^(o(1))$. The threshold for $H$ may depend on $B$. #endproof

#pagebreak()
= The principal terms of the switch
Take $J$ in (85) larger than 40, fix the resulting $K$ and then take $B>K+2$. Use
#eq(96)[$ Phi_1(theta)=2/(H B_R c_H)
 sum_j (1-j/H) A(j)e(j theta) . $]
We will show
#eq(97)[$ Re Phi_1(theta)>=-O(L^(-25)) $
]
everywhere, with a positive constant lower bound on $norm(theta)<=1/(4H)$. We already have the minor arcs since $c_H gg L^(-1)$.

== The triple progression estimate
For completeness the sequence $b(m)$ in the switched term satisfies, with any fixed $A_0,J_0>0$ and $kappa<kappa_1<1/2$,
#eq(98)[$ sum_(d<=H^kappa_1) tau(d)^(A_0) max_((a,d)=1) max_(T<=H)
 abs(sum_(m<=T,m equiv a " mod " d)b(m)
 -1/ph(d) sum_(m<=T)b(m)) ll_(J_0) H L^(-J_0) . $]
To see this, remove the divisor weight by Cauchy as in Lemma 2 of [5]. For this step use the trivial bound by $O(H/d+H/ph(d))$ before summing the divisor weights. Products sharing a prime with the modulus cost $O(H^(1-alpha)L^C)$ in the principal term after summing, since each prime in a contributing triple exceeds $H^alpha$.

Group the smaller two primes and leave the largest prime free. On a dyadic box with product length at most a constant times $H$, both variable lengths exceed a fixed positive power of $H$. Small primitive conductors through $L^A$ use Siegel–Walfisz on the last prime, whose range is an interval for fixed first two primes. Exclusion of prime divisors of the complementary modulus factor costs at most $O(L)$ per interval. Take the logarithmic precision sufficiently large after fixing $A$.
#pagebreak()
For larger primitive conductors split $d=r t$, where $r sm R_0$ is the conductor. The ordering condition between the second and third primes separates by Fourier expansion as in Section 8.2. Separate the product endpoint by Perron inversion at a half-integer, with real part $1/L$ and height $H^5$. The absolute coefficient integral costs $O(L)$, the error per product is $O(H^(-4))$, and the maximum over endpoints costs no extra power since the endpoint factor is bounded. Keep coprimality to $t$ in the separate coefficients. The multiplicative large sieve and Cauchy give, as in [5, (25)],
#eq(99)[$ ll L^C/(R_0 ph(t))
 sqrt((M+R_0^2)(N+R_0^2) M N) . $]
Indeed each coefficient sequence has squared norm bounded by its length times a logarithmic power. The expression divided by $H$ costs at most
$ L^C/ph(t) (1/R_0+1/sqrt(M)+1/sqrt(N)+R_0/sqrt(H)) . $
Sum on $t$, on all dyads, and choose $A$ large. This proves (98).

The unrestricted cumulative sum over any subinterval of $[H/(2L^100),H]$ may be replaced, to accuracy $O_A(H L^(-A))$, by integration against
#eq(100)[$ T_0((log m)/L_0) (dif m)/L_0 . $]
Apply the prime number theorem successively to the three variables. Each coordinate section is a bounded union of intervals with endpoints between fixed powers of $H$ and $H$. The error at an endpoint has arbitrary logarithmic savings times that endpoint, and summing it over the other variables costs at most $H$ times logarithmic powers before the saving. The same applies to the two bounding hyperplanes where the ordering changes. In the resulting integral set $p_1=H^x$, $p_2=H^y$ and use $m=p_1p_2p_3$ as the last variable. The three prime densities give exactly (100).
#pagebreak()
== Common Fourier coefficients
On (86) put $theta=a/q+xi$. Every prime of $q$ is at most $R$. Expand the truncated weights from (75), the parity condition and the sieve weights. For the original term each congruence has modulus at most $H^(kappa+o(1))$ after adjoining $q$. Use maximal Bombieri–Vinogradov as in Section 4. For the switched term use (98). Each term specifies only unit classes on the variable being counted. In expanding the rational phase one can omit nonunits at $q$ since the original prime and the three switched prime factors are all larger than $R$.

The number of occurrences of a combined modulus is bounded by a fixed divisor power times $L^(O(K))$. Indeed the possible parts of the modulus are recovered as divisors of the combined modulus, including the possible external prime and the small-prime residue choices. The conditions involving $q$ cost at most a further fixed power of $q$. The $L^(O(K))$ loss also covers partial summation in $e(j xi)$, since $H abs(xi)<=L^K$. Apply the progression estimates and (100) with the required larger exponent. Proper prime powers on the original side are negligible by square counting with divisor moments.

Restore all terms of the small-prime mask in the resulting complete averages. The factorial tail argument of Section 6.3 still applies, since $R$ is smaller than the old limit $z$. The prime factors from the sieve and the external prime are larger than $R$. Their means therefore separate, each condition at an odd prime $p$ giving a factor $1/(p-1)$.

For the original term use $j+1$ uniform on the units and the mask $D_+$. For the switched term use $j-1$ uniform on the units and $D_-$. In both cases the normalized local distribution of $j$ is exactly that of (61), with $R$ in place of $z$. Thus the two complete means agree after the sieve multipliers have been removed. Write their common normalized Fourier coefficient as $rho(a,q)>=0$, with $rho(0,1)=1$. It is real and bounded by one.
#pagebreak()
The measure (100) multiplied by (78) has constant density $(T_0(1)+eta)log(H+1)/L_0$. This is why the two terms use the same integral at every major-arc frequency, including frequencies close to a zero of the triangular transform. Their combined scalar is precisely $B_R c_H$. We conclude
#eq(101)[$ Phi_1(theta)=rho(a,q) 2/H
 integral_0^H(1-t/H)e(t xi) dif t +O(L^(-25)) . $]
Extending the lower limit down to zero costs $O(L^(-100))$ after normalization, and all the other errors above can save arbitrary logarithms. By (66) this proves (97) and the lower bound on the central arc.

== Passing to actual shifts
Under (12) the argument of (57), with the arc halved, gives mass $gg_eps X/L^(3/2)$ to $norm(theta)<=1/(8H)$ under $nu$. Its convolution with itself therefore satisfies
#eq(102)[$ (nu ast nu) {theta:norm(theta)<=1/(4H)} gg_eps X^2/L^3 . $]
Its total mass is $O(X^2 L^12)$ by (49), and its Fourier coefficients are $C_calA(j)^2$. Integrate the real part of (96) using (97). This gives
#eq(103)[$ sum_j a_j C_calA(j)^2 gg_eps X^2/L^3, quad
 a_j=(2(1-j/H)A(j))/(H B_R c_H) . $]
Discard negative coefficients on the left. This step uses the square in an essential way.

The positive coefficients have bounded total mass. For this, in (79) discard the subtractions and replace the lower polynomial by the upper one of the same level. Its total follows from the original major-arc calculation at zero with the upper coefficient sum, which is $O((log R)/L_0)$. This is comparable from above with (81). The squareful exceptions in the positive support cost $o(X^2/L^3)$ in (103) by the bound after (79), the divisor bound and (49).
#pagebreak()
Also $A(j)_+<=L 3^(omega(j))$ since in the positive range $G(m)<=1$. Hence (81) and the same calculation as in (69) give
#eq(104)[$ sum_j (a_j)_+^2 ll L^12/H . $]
By (103) and the bounded total mass, those remaining shifts with $abs(C_calA(j))>=c_eps X/L^(3/2)$ carry positive mass $gg_eps L^(-15)$ when $c_eps$ is sufficiently small. Indeed (49) bounds the squared correlation by $O(X^2 L^12)$. Applying Cauchy with (104) gives $gg_eps H/L^42$ different shifts. Each has (71), as proved after (79). This proves Theorem 6. #endproof

= The semiprime alternative
If $T=0$ for all large $X$, equations (71)–(72) force many solutions of
#eq(105)[$ p q+2 " prime", quad j=p q+1, quad
 H^(1/8)<p<q, quad abs(C_calA(j))>=c X/L^(3/2) $]
with primes $p,q$ and some fixed $c>0$. Here $j$ is the displacement inside the determinant average. These primes factor the integer $j-1$. They need not be among the four arguments in (11).

For example, let $N_c(H)$ count shifts through $H$ satisfying (105) for $calA=calR$, taking $H=floor(X^0.024)$ with the correlation at scale $X$. A sufficient estimate for infinitude is that for each fixed $c>0$ on an unbounded sequence,
#eq(106)[$ N_c(H)=o(H/L^42) . $]
Indeed, with finitely many twin pairs, (12) holds with $eps=Sg/2$ eventually. Fix its positive constant in Theorem 6. For large $X$, every contributing $j$ from that theorem has $j-1$ composite and squarefree, hence the form (105), contradicting (106).

This identifies a remaining arithmetic problem. Bounding the single-prime means in (10) does not estimate the four centered factors in (105). We have not proved (106).

#pagebreak()
#heading(numbering:none)[References and scope]
#set text(size:11.1pt)
\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/487f56a6916e58e33cdeb05b927bf463b8acafbd/47-nearby-cofactors.pdf","Nearby cofactors in a prime determinant"). Working paper 47 (2026), in particular (32)–(34).

\[2\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

\[3\] D. Fiorilli. #href("https://doi.org/10.4153/CJM-2012-005-4","On a theorem of Bombieri, Friedlander, and Iwaniec"). Canadian Journal of Mathematics 64 (2012), 1019–1035. Theorem 1.1 records the dyadic estimate used in (22).

\[4\] S. Bettin and V. Chandee. #href("https://arxiv.org/pdf/1502.00769#page=2","Trilinear forms with Kloosterman fractions"). Theorem 1.

\[5\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/0dc99c47d57308df16fb1bc63084a36022e6d761/46-signed-classes.pdf","Cancellation on composite pairs at distance two"). Working paper 46 (2026), Lemma 2 and (79).

\[6\] H. L. Montgomery and R. C. Vaughan. #href("https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf","Multiplicative Number Theory I. Classical Theory"). Cambridge University Press, Chapter 11. See Corollaries 11.10, 11.15 and 11.17 and Theorem 11.16.

\[7\] R. C. Vaughan. _The Hardy–Littlewood Method_. Second edition, Cambridge University Press (1997), Chapter 3, exponential sums over primes.

\[8\] K. Matomäki. #href("https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/B-Vexpsum.pdf","A Bombieri–Vinogradov type exponential sum result with applications"). Journal of Number Theory 129 (2009), 2214–2225. See the proof of Theorem 2 for the switch.

\[9\] J. Friedlander and H. Iwaniec. _Opera de Cribro_. American Mathematical Society (2010), Chapter 11. See also L. Grimmelt, #href("https://arxiv.org/pdf/1809.10008#page=17","Vinogradov’s theorem with Fouvry–Iwaniec primes"), the beta-sieve definition and Lemma 2.5.

The first-moment comparison and the displacement calculation have different uses. The weight in Theorem 4 is nonnegative. The switch in Theorem 6 produces a signed lower weight, so the final extraction uses the square of the correlation. Neither theorem removes the possibility of a semiprime next to the prime at the displacement.

#v(.35em)
#text(fill:rgb("#496075"),size:9.7pt)[This research draft was prepared with OpenAI Codex. It has not received independent peer review.]
