#set document(title:"Detecting twin pairs on rough composite inputs",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 51 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:17.8pt,weight:"bold")[Detecting twin pairs on rough composite inputs]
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
#let RR=math.bb("R")
#let TT=math.bb("T")
#let calPp=math.cal("P")
#let calBf=math.cal("B")
#let calIota=math.cal("I")


#let calO=math.cal("O")
#let calM0=math.cal("M")
#let calH0=math.cal("H")
#let calD0=math.cal("D")
#let calB0=math.cal("B")
#let co=math.op("cov")

#let calA0=math.cal("A")
#let calN0=math.cal("N")
#let calP0=math.cal("P")
#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* We study completely multiplicative functions with values zero and one. They are required to agree on a prime and its neighbor coprime to six, with a small allowance for errors. We show that infinitely many twin primes are equivalent to disagreement on a positive proportion of the natural sieve scale of rough composite pairs two apart. The smaller integer can be a product of two distinct primes, the larger a squarefree product of two or three primes. We also analyze a fractional relaxation of the divisibility condition and prove an obstruction to constructing the functions by reflection in a finite ring. The independent existence argument remains open.]]

= An ordinary count of composite pairs
Take integers $X equiv 1 " mod " 6$ tending to infinity and put
#eq(1)[$ L=log X, quad ell=log L, quad b(X)=exp(-ell^3) . $]
For $n$ coprime to six let $chi(n)$ be one for $n equiv 1 " mod " 6$ and minus one otherwise. The neighboring integer coprime to six is
#eq(2)[$ T(n)=n-2chi(n) . $]
Let $f$ be completely multiplicative on these positive integers, with $f(1)=1$ and values in ${0,1}$. The choice can depend on $X$. Equivalently choose a set $S$ of primes from five through $X$ where $f$ vanishes. Up to $X$ we have
#eq(3)[$ f(n)=ind_(gcdop(n,product_(p in S) p)=1) . $]
Throughout the paper $p,q$ in prime sums are at least five. Define
#eq(4)[$ D_X(f)=sum_(5<=p<=X) (abs(f(p)-f(T(p))))/p . $]
The upper endpoint convention ensures $T(p)<=X$. We ask what this rule at prime inputs forces at composite inputs.

#pagebreak()
For $eta>0$ let $N_eta(X,f)$ count $X/2<n<=X-2$ with $n equiv 5 " mod " 6$ satisfying
#eq(5)[$ n,n+2 " composite", quad mu^2(n(n+2))=1, quad
 P^-(n(n+2))>X^eta , $]
#eq(6)[$ f(n)=0, quad f(n+2)=1 . $]
Here $P^-$ is the least prime factor. In particular both labels have at most $1/eta$ prime factors. The direction in (6) is fixed. Section 7 also treats products of two and at most three primes.

*Theorem 1.* If the twin pairs are finite, uniformly over $D_X(f)<=b(X)$, for every fixed $A>0$ and $eta>0$ we have
#eq(7)[$ N_eta(X,f) ll_A X L^(-A) . $]
If there are infinitely many twin pairs, there is a fixed $eta>0$ for which on an unbounded sequence one can choose $f$ with
#eq(8)[$ D_X(f)=0, quad N_eta(X,f) gg X/L^2 . $]
In (8) we can require that exactly one prime divisor $p$ of $n$ belongs to $S$, with $X^eta<p<=X^(1/32)$, and that $n/p$ is composite.

Thus it would suffice to construct assignments with $D_X(f)<=b(X)$ and, for a fixed $A$, at least $X/L^A$ disagreements of the indicated kind on arbitrarily large scales. This conclusion does not require that twin primes themselves occur at any prescribed rate.

The proof of (8) starts with a large twin pair and propagates its two endpoints to larger primes using [1]. The number of composite pairs is then obtained by an ordinary lower sieve on integers. Reversing that argument would require the assignment in (3) before the composite count is used.

#pagebreak()
= Repair at the prime inputs
Call a prime terminal if its neighbor in (2) is prime. For a nonterminal prime $p$ draw an edge to each prime divisor of $T(p)$. For a set $E$ of primes through $X$ let $A_X(E)$ consist of the starting primes through $X$ having a path to $E$, including paths of length zero. A strict step has the form
#eq(9)[$ p=m q plus.minus 2, quad m>=5, quad q<p . $]
We use the following input from [1, Theorem 2]. With $m(E)=sum_(q in E) 1/q$, for fixed $beta,J>0$,
#eq(10)[$ m(E)<=exp(-ell^(2+beta)) quad ==>
 m(A_X(E)) ll_(beta,J) L^(-J) . $]
All conclusions here that use (10) depend on the uniform sieve argument in that working paper.

Give both endpoints of each terminal pair through $X$ the value of $f$ at the lower endpoint. At remaining primes in increasing order set $h(p)=h(T(p))$, evaluating the right side multiplicatively. This produces an exact assignment $h$ through $X$. Write $E={p<=X:f(p)!=f(T(p))}$. If $h(p)!=f(p)$ away from $E$, then $p$ is nonterminal and some child has also changed. Strict descent therefore gives
#eq(11)[$ {p<=X:h(p)!=f(p)} subset.eq A_X(E) . $]
By (10) with $beta=1$, the number of coprime-to-six integers through $X$ where the values change is
#eq(12)[$ <= X m(A_X(E)) ll_J X L^(-J) . $]
Indeed each changed input is a multiple of a changed prime. Thus the same bound, with twice the constant, controls the change in (5)–(6).

#pagebreak()
*Proof of (7).* If the terminal list is finite and $X$ is large enough to contain it, there are only finitely many exact assignments $h$. Each extends to all primes by the same recursion. If $h$ is identically one, its disagreement count is zero. Otherwise [2, Theorem 2] gives $s<1$ with
#eq(13)[$ sum_p h(p) p^(-s)<infinity . $]
The hypotheses hold since $h$ is completely multiplicative, has a zero on a prime, satisfies the substitution equality and has finite terminal support. We can increase $s$ to place it in $(0,1)$. The Euler product on primes at least five gives
#eq(14)[$ sum_(m<=X,(m,6)=1)h(m)
 <=X^s product_p (1-h(p)p^(-s))^(-1) ll_h X^s . $]
Any disagreement of type (6) for $h$ requires $h(n+2)=1$. Take the worst of the finitely many bounds and use (12) to obtain (7). #endproof

= Placing the marked primes
For the rest of the proof of Theorem 1 suppose there are arbitrarily large twin pairs $r,r+2$. Let $S_r$ consist of both endpoints and all primes reaching either by strict steps. Define
#eq(15)[$ F(y)=sum_(p in S_r,p<=y) 1/p . $]
The function vanishing exactly on the multiples of primes in $S_r$ is completely multiplicative and satisfies $f(p)=f(T(p))$ on every prime. At a composite split the two sides vanish precisely when at least one child belongs to $S_r$.

Fix a small constant $c$ in $(0,1/10)$, to be specified in Section 4. Let $X$ be the first integer congruent to one modulo six for which $F(X)>=c$. Existence follows already from primes congruent to one modulo six and two modulo $r$, by the prime number theorem in fixed progressions. As $r$ tends to infinity,
#eq(16)[$ X>=r, quad c<=F(X)<=c+2/r . $]
#pagebreak()
*Lemma 2.* Fix $0<a<b<1$. For some $c_1 gg_(a,b) c$ and all sufficiently large choices in (16),
#eq(17)[$ F(X^b)-F(X^a)>=c_1 . $]
This prevents all of the mass from concentrating at very small factors or immediately below $X$.

== Controlling the upper end
On $Y<p<=2Y$, $X^b/2<=Y<=X$, write $s=log Y$. We claim
#eq(18)[$ F(2Y)-F(Y) ll (F(Y))/s + (log s)^3/s^2 . $]
Any member except the initial endpoints has $T(p)=m q$, with $m>=5$ and $q in S_r$ below $Y$. The two endpoints themselves cost $O(1/Y)$ in this dyad.

Choose a sufficiently large fixed $B$. For $q<=s^B$ use Brun–Titchmarsh on $p equiv plus.minus 2$ modulo $q$ to get total reciprocal mass $O((F(Y))/s)$. For $s^B<q<=Y/s^B$ split into dyads $q sm Q$ and enlarge the multiplier range to $m<=4Y/Q$. The estimate [1, (27)] with a single form $m q plus.minus 2$ gives
#eq(19)[$ ll Y/s sum_(q sm Q,q in S_r) 1/q + O(Y s^(-5)) $]
for the number of outputs on each such dyad. Keep the indicated restrictions on $q$ if a dyad is clipped. In this application the smaller of $Q$ and $4Y/Q$ exceeds $s^B/2$. Thus the fixed logarithmic loss in [1, (11)]–[1, (12)] is absorbed by choosing $B$ large. The linear sieve normalization for a single form is $gg s$. Sum (19) on $O(s)$ dyads and divide by $Y$.
#pagebreak()
Finally for $q>Y/s^B$ we have $m<=3s^B$. Sieve the two forms $q,m q plus.minus 2$ in the variable $q$ through $3Y/m$, dropping the restriction to $S_r$. By [1, (23), (26)] the count per $m$ and sign is
#eq(20)[$ ll (Y/m)((log s)/s)^2 . $]
Indeed the roots are distinct, the coefficients have logarithmic size in $Y$, and both primes exceed the sieving range. Sum reciprocally over $m$ and divide by $Y$. This proves (18).

Successive applications of (18) from $X^b$ to $X$ give a fixed $C_b>=1$ such that
#eq(21)[$ F(X)<=C_b F(X^b)+O_b(ell^3/L) . $]
The product of the factors $1+O(1/s)$ is bounded in terms of $b$ on this range. In particular $F(X^b)>=c/(2C_b)$ for large $r$.

== Filling a prescribed band
By (21) with $a/5$ in place of $b$, $F(X^(a/5))>=c/(2 C_(a/5))$ eventually. In each dyad $X^a<=Y<p<=2Y<=X^b$ count the hits of $T(p)$ by primes $q in S_r$ through $X^(a/5)$. Each hit puts $p$ in $S_r$. Under uniform sampling of the primes in the dyad the mean hit count is
#eq(22)[$ M+o(1), quad M=sum_(q in S_r,q<=X^(a/5)) 1/(q-1)
 >= c/(2 C_(a/5)) . $]
The second moment is at most $M+M^2+o(1)$. For both estimates use Bombieri–Vinogradov [3] in the two orientations as in [1, (48)]. Every double modulus is at most $6Y^(2/5)$ and determines the unordered pair. By (16), $M<=2c$ eventually.

#pagebreak()
Cauchy's inequality gives a proportion $gg_a c$ of primes with a hit. By the prime number theorem each dyad contributes $gg_a c/(log Y)$ to the reciprocal mass. Summing over the successive complete dyads gives
#eq(23)[$ F(X^b)-F(X^a) gg_a c log(b/a) $]
for large $X$. This proves Lemma 2. #endproof

= Creating composite disagreements
We give uniform constants so that $c$ can be fixed before $a$ and $eta$. Use $a=1/64$, $b=1/32$ here. Put $z=X^eta$ and $U=X/p$ for $X^a<p<=X^b$. Consider the interval
#eq(24)[$ X/2<p t<=X-2, quad p t equiv 5 " mod " 6 . $]
In addition to this one class modulo six we may impose one class modulo $d$ with $(d,6)=1$, $P^-(d)>z$, including the case $d=1$.

*Lemma 3.* For some absolute $eta_0>0$, if $0<eta<min(a,eta_0)$ is fixed and $U/d>=X^(1/16)$, then the number of positions in (24) in that class with $P^-(t(p t+2))>z$ is
#eq(25)[$ asymp U/(d (log z)^2) , $]
with absolute comparison constants for all sufficiently large $X$.

*Proof.* In the progression parameter we have an interval of length $N asymp U/d$. Each prime $5<=q<=z$ excludes two distinct classes since the step is $6d$, $p>z$ and the two forms have determinant two in the original variable. We detail the truncation of this elementary sieve.
#pagebreak()
Divide these primes into the bands $(z^(1/2^(j+1)),z^(1/2^j)]$ for $j>=0$. In each band the sum of $2/q$ is bounded absolutely by Mertens' theorem, and the product of $1-2/q$ is bounded away from zero. Let $n_j$ count hits on a position in the band and set
#eq(26)[$ k_j=2k+2j, quad
 B_j=sum_(l=0)^(k_j) (-1)^l binom(n_j,l), quad
 G_j=binom(n_j,k_j+1) , $]
with $k$ a large fixed integer. If $I$ indicates no hits, the Bonferroni inequalities and telescoping give
#eq(27)[$ 0<=product_j B_j-I<=sum_j G_j product_(i!=j) B_i . $]
Empty bands can be omitted.

Take complete means with independent residues at each prime. Each $G_j$ has mean at most $C^(k_j+1)/(k_j+1)!$. The mean of $B_j$ is bounded below by the survival probability in its band. Choose $k$ large enough that the sum of the ratios of the two means over all bands is at most $1/4$. Thus the complete means of the two bounding polynomials for $I$ are comparable to the exact product
#eq(28)[$ product_(5<=q<=z) (1-2/q) asymp 1/(log z)^2 . $]

Every term uses a squarefree modulus at most $z^(4k+6)$, by summing $(2k+2j+1)/2^j$. A modulus determines the active primes uniquely, and in the error polynomial it determines the exceptional band too. Its rounding error is $O(2^(omega(d')))$ for modulus $d'$. Hence the total rounding error is $O(z^(4k+6) log z)$. Take $eta_0$ with $(4k+6)eta_0<1/32$. The rounding error is negligible relative to $N/(log z)^2$, proving (25). #endproof
#pagebreak()
== Two explicit factors
Fix $p in S_r$ in the band (17). To ensure genuine composite values, use distinct primes $d,e$ from
#eq(29)[$ calI=(X^(1/8),X^(1/6)] $]
and impose $d divides t$ and $e divides p t+2$. The conditions prescribe a single class modulo $d e$. By (25), summed over $d,e$, the resulting count with multiplicity is
#eq(30)[$ gg U/(log z)^2 sum_(d,e in calI,d!=e) 1/(d e)
 gg U/(log z)^2 . $]
Here $d,e$ in the sum are primes, $U/(d e)>=X^(1-b-1/3)$, and the prime reciprocal sum in (29) tends to $log(4/3)$. Each position occurs at most $8^2$ times. Also both labels $t,p t+2$ exceed $X^(1/6)$, so the prescribed divisors are proper.

Every prime factor of either label at these positions is at most $X^(7/8)$. Indeed a prime distinct from the prescribed divisor is at most the complementary quotient. To exclude all factors from $S_r$, we may now forget the two prescribed divisibilities. For each prime $q in S_r$ with $z<q<=X^(7/8)$, either of $q divides t$ and $q divides p t+2$ prescribes at most one class modulo $q$. If $q=p$ the second condition is impossible. We have $U/q>=X^(1-b-7/8)>X^(1/16)$, so (25) bounds the total cost by
#eq(31)[$ ll U/(log z)^2 sum_(q in S_r,z<q<=X^(7/8)) 1/q
 <= U/(log z)^2 (c+2/r) $]
up to an absolute constant. The primes through $z$ were already excluded. The constant in (30) after removing multiplicity is absolute, as is the loss in (31). We therefore fix $c$ sufficiently small, then choose $eta$ as in Lemma 3.

#pagebreak()
== Removing squares and counting
The position already avoids $p divides t$ because $p in S_r$. Also $p$ does not divide $p t+2$. To remove squares in $t(p t+2)$, sum the two class counts for $l^2$ over primes $z<l<=sqrt(X)$ other than $p$. This costs
#eq(32)[$ ll U/z+sqrt(X) =o(U/(log z)^2) . $]
Here $U>=X^(1-b)$, and the two arguments are odd and coprime. Thus the contribution for each marked $p$ after (31) and (32) is at least a fixed positive multiple of $U/(log z)^2$.

Take $n=p t$. The factor $p$ is its unique prime divisor in $S_r$. Consequently different $p$ give disjoint outputs, and all outputs satisfy (5)–(6). Summing by (17),
#eq(33)[$ N_eta(X,f) gg X/(log z)^2 (F(X^b)-F(X^a))
 gg X/L^2 . $]
The assignment from (15) is exact, proving (8) and Theorem 1. #endproof

The scale in (33) is at most a constant factor from the total number of eligible pairs for fixed $eta$. Sieve $n,n+2$ through $z$ as in (25), now with the variable $n$ alone. Their total count with no prime divisor through $z$ is $O(X/(log z)^2)$. Only the upper estimate is needed here.

This result separates two observations about a single multiplicative function. It can have zero violations on primes and yet differ at a positive proportion of the eligible composite pairs at an appropriate scale, provided a sufficiently large pair is available to start the construction. To try to obtain such a function without that starting point, we next examine two relaxations of the covering problem.

#pagebreak()
= Fractional weights and divisibility
Fix $0<alpha<1/2$, put $K=exp(ell^3)$ and let $I$ be the primes in $[L^alpha,X]$. Define the matrix $A$ on $I$ by
#eq(34)[$ A_(p q)=ind_(q divides T(p)) . $]
Every distinct prime divisor in the interval has one entry. In particular equality $q=T(p)$ is permitted. For $0<=theta<=1$ and real weights $0<=v_p<=1$ define
#eq(35)[$ J_theta(v)=sum_(p in I) (v_p-K(v_p-theta (A v)_p)_+)/p,
 quad F_theta=max_v J_theta(v) . $]
The notation $u_+$ means $max(u,0)$. A weight can be supported by the sum of many smaller weights. The following results determine what is gained by this freedom.

Write $calB$ for the primes in $I$ that can reach a twin pair contained in $I$, using the edges (34). Include the endpoints of those pairs. Use $norm(v)_m=sum_(p in I) (abs(v_p))/p$.

*Theorem 4.* Uniformly over $v$, for every fixed $J>0$,
#eq(36)[$ J_1(v)+norm(v-ind_calB)_m <=m(calB)+O_J(L^(-J)) . $]
In particular
#eq(37)[$ m(calB)<=F_1<=m(calB)+O_J(L^(-J)) . $]
Infinitely many twin pairs are equivalent to $limsup_(X->infinity) F_1/ell>0$.

Define $theta=1-eps$ with $0<=eps<=1$. For any fixed $0<gamma<alpha$, on the range $0<=eps<=L^gamma/K$ the same positive upper limit criterion holds for $F_theta$. In contrast, uniformly when
#eq(38)[$ K eps>= exp(2ell^(5/2)) , $]
one has $F_theta ll_J L^(-J)$ unconditionally. In particular a relative loss of size $K^(-1+o(1))$ can erase the distinction.

#pagebreak()
== The exact dual
The elementary equality $K u_+=max_(0<=y<=K) y u$ and minimax on the two compact boxes yield
#eq(39)[$ F_theta=min_(0<=y<=K)
 sum_(q in I) (1/q + theta sum_(p in I) (A_(p q) y_p)/p - y_q/q)_+ . $]
Indeed the expression after introducing $y$ is bilinear apart from a linear term, and maximization in each $v_q$ takes the positive part. A bound for a signed sum before taking these positive parts does not give the desired lower bound in (39).

*Proof of (36).* Put $D=I ∖ calB$ and write $A_D$ for the restriction. No edge from $D$ ends in $calB$, and all edges within $D$ are strict steps (9). Hence
#eq(40)[$ P=(I_0-A_D)^(-1)=sum_(k>=0) A_D^k $]
is a finite sum, where $I_0$ is the identity matrix. Its entries count directed paths including paths of length zero.

Every row sum of $P$ is $O(L)$. In fact unfold the tree counting repeated occurrences as separate vertices. Give a vertex $p$ potential $log(p/2)$. If it has at least two children their total potential is at most $log((p+2)/4)$, a drop of at least $log(10/7)$. For a single retained child use $q<=(p+2)/5$, again giving at least this drop. Leaves retain at least $log(5/2)$. The bound follows by summing the drops and the leaf potentials.

Define
#eq(41)[$ H_q=q sum_(p in D) P_(p q)/p, quad
 E={q in D:H_q>=K/3} . $]
By the row bound and Mertens' theorem,
#eq(42)[$ m(E)<=3/K sum_(p,q in D) P_(p q)/p
 ll (L ell)/K <= exp(-ell^(5/2)) . $]

#pagebreak()
Put $R=D ∩ A_X(E)$, and $G=D ∖ R$. By (10) with $beta=1/2$ we have $m(R) ll_J L^(-J)$. No edge of (34) leaves $G$. Indeed an edge to $calB$ would put its starting point in $calB$, and an edge to $R$ would give a path to $E$.

There is an integer choice of the dual weights with a useful margin. Put $y=0$ off $G$ and, in decreasing prime order, set
#eq(43)[$ y_q=ceil(2+sum_(p in G) A_(p q) q/p y_p)
 quad (q in G) . $]
By induction $y_q<=3 H_q<K$, since $H_q=1+sum_(p in D) A_(p q) q H_p/p$ by (40)–(41). For this choice the coefficient inside the positive part in (39) at $theta=1$ is at most $-1/q$ on $G$ and exactly $1/q$ elsewhere. Using the same coefficients against $v$ before maximization gives
#eq(44)[$ J_1(v)<=sum_(q in calB union R) v_q/q - sum_(q in G) v_q/q . $]
Adding the distance to $ind_calB$ gives at most $m(calB)+2m(R)$. This proves (36). Taking $v=ind_calB$ gives the lower bound of (37), since every member of $calB$ has at least one child there. #endproof

== The lower comparison after a small change of coefficients
For $0<gamma<alpha$ suppose $eps<=L^gamma/K$. Under finiteness the interval eventually contains no complete pair, so (37) and $F_theta<=F_1$ give $F_theta=o(1)$. In the other direction let $r$ run over lower twin endpoints and choose the largest $X equiv 1 " mod " 6$ below or equal to $exp(r^(1/alpha))$. Then $r>=L^alpha$ and $r sim L^alpha$.
#pagebreak()
Let $B$ be the part of $calB$ reaching this particular pair. By [1, (72)] we have $m(B) gg ell$. The estimate remains true after rounding $X$ by at most six, since in [1, Section 6] the growth exponent can be taken strictly larger than $alpha$. Write $d(p)$ for the minimum number of edges needed to reach an endpoint of this pair from $p in B$. We have $d(p) ll L$ by strict decrease before reaching the pair. Put $v_p=theta^(d(p))$ on $B$ and zero elsewhere. Every nonendpoint in $B$ has a child at distance one less, so
#eq(45)[$ J_theta(v)>= (1-O(eps L)) m(B) -
 K eps (1/r + 1/(r+2)) . $]
The last term is $O(L^(gamma-alpha))=o(1)$. This proves the asserted positive upper limit, including at $theta=1$.

== Why a larger loss matters
Suppose (38) holds. The matrix
#eq(46)[$ P_theta=sum_(j>=0) theta^j A^j $]
exists with all row sums $O(L/eps)$. In each tree the strict portion has $O(L)$ visits. Every continuation thereafter alternates along a single pair, costing at most $1/eps$ per arrival. For $d_p=(v_p-theta (A v)_p)_+$ we have
#eq(47)[$ v<= P_theta d , $]
by iterating $v<=d+theta A v$ and using convergence of the series.

Set $H_q'=q sum_(p in I) (P_theta)_(p q)/p$. Form $E'$ from all $q$ with $H_q'>=K$ and their in-range twin mates if present. By (38),
#eq(48)[$ m(E') ll (L ell)/(K eps)<=exp(-ell^(5/2)) . $]
Any path reaching one of the large columns starts in $A_X(E')$. If it uses a terminal step, stop instead at its first arrival at the pair.
#pagebreak()
Outside $A_X(E')$ the inequality (47) therefore uses only columns with $H_q'<K$. Sum (47) with weight $1/p$ there and use $v_p<=1$ on the remaining points. This gives
#eq(49)[$ sum_(p in I) v_p/p<= m(A_X(E'))+K sum_(p in I) d_p/p . $]
Now (10) yields the asserted upper estimate on $F_theta$. This proves Theorem 4. #endproof

= Congruences and the reflection
Consider the signed integer $sigma(n)=chi(n)n$ for integers coprime to six. It satisfies
#eq(50)[$ sigma(n) equiv 1 " mod " 6, quad
 sigma(m n)=sigma(m)sigma(n), quad sigma(T(n))=2-sigma(n) . $]
One could try to construct the set in (3) by taking the primes outside a multiplicative collection of residues. The reflection identity suggests which closure rule to impose. We show that this particular attempt fails for every modulus.

*Theorem 5.* Let $6 divides M$, $M>0$. Suppose $H$ is a multiplicative submonoid of the residues modulo $M$ congruent to one modulo six, with $-5 in H$. Assume
#eq(51)[$ x in H, quad (2-x,M)=1 quad ==> quad 2-x in H . $]
Then $H$ contains every unit congruent to one modulo six. If $2-x in H$ is required also for nonunits, then $H$ contains every residue congruent to one modulo six.

For the proposed construction choose $p$ when $sigma(p) mod M$ lies outside $H$. If $p ∤ M$, then (51) would force some prime factor of $T(p)$ to be chosen. But the theorem shows that there are no chosen primes coprime to $M$ in the first place. If nonunits alone remain, the modulus can simply encode a list of primes as its divisors. This does not give the coverage of that list.

#pagebreak()
== A product of distinct residue fields
First let $H_0$ be a nontrivial multiplicative monoid in a product of distinct prime fields of characteristics at least five. Suppose (51) holds with unit meaning nonzero in every coordinate. Among nonidentity elements choose one with a minimal nonempty support $S$, meaning the coordinates different from one. There is a nonidentity unit with this support. Indeed, if there are zero coordinates, a sufficiently divisible power is zero there and one elsewhere. Its reflection is a nonidentity unit with support contained in $S$. Use minimality.

The units supported within $S$ form a group $G$ by finiteness, of order $d>1$. Projection to any one coordinate of $S$ is injective since the kernel would have smaller support. In particular every corresponding prime is $1$ modulo $d$. Say that a member of $G$ fails if its reflection is not a unit. Let $b$ be the number failing. A failure requires a coordinate with value two, and a given coordinate can witness at most one failure. At any witnessing prime $p$,
#eq(52)[$ p equiv 1 " mod " d, quad p divides 2^d-1 . $]
We claim $b<=d/4$. If $d>=9$ and $b>d/4$, then $b>=3$. Choose one distinct witnessing prime for each failure. The product of the three smallest is at least $(d+1)(2d+1)(3d+1)>16^3$. The geometric mean over all the chosen primes is thus greater than 16. Their product exceeds $16^b>2^d$, contradicting (52).

For $d=2$ no such prime occurs. For $3<=d<=8$, the factorizations of $2^d-1$ are $7, 3 dot 5, 31, 3^2 dot 7, 127, 3 dot 5 dot 17$, respectively. In each case at most one prime satisfies (52). For $d=3$ the successful reflections are an involution on $G$ minus the failures with exactly one fixed point. Hence $d-b$ is odd and $b=0$. This proves the claim.
#pagebreak()
Fix a coordinate in $S$ of characteristic $p$ and write $A$ for the image of $G$ there. By scaling (51) by any element of $G$, reflection about any $a in A$ takes at least $d-b$ elements of $A$ into $A$. Composing two such reflections gives
#eq(53)[$ abs(A ∩ (A+2t))>=d-2b quad(t in A-A) . $]
Indeed at most $b$ starting elements fail at the first reflection and at most $b$ more fail at the second. Sum over distinct $t$, noting that two is invertible, to obtain
#eq(54)[$ abs(A-A)<=d^2/(d-2b)<=2d . $]
The nonzero differences are a union of multiplicative cosets of $A$, hence there is exactly one such coset. For $d=2$, $b=0$ makes the sharper bound in (54) equal to two, impossible since zero and two distinct signed differences occur.

For $d>=3$, the sums of the first and second powers of elements in any coset are zero in the field. For $a in A$, the $d-1$ nonzero elements of $A-a$ omit just one element $y$ from the difference coset. Summing their first powers and then their squares gives
#eq(55)[$ -d a=-y, quad d a^2=-y^2 . $]
Consequently $p$ divides $d+1$. Since $d<=p-1$, we have $d=p-1$. This is true at every coordinate of $S$, so the distinct characteristics force $S$ to be a singleton. We have found a full unit group supported at one coordinate.

== Lifting and separating a prime power
Return to $M$. Remove from consideration a prime power $p^e$ with $p>=5$ once all its units supported just there are known to be in $H$. Project to the residue fields of the remaining primes at least five. The image still satisfies (51). Indeed, if a reflection is a unit in this projection, any lifted input may first be multiplied by isolated units at the removed coordinates so that its entries there avoid two modulo each prime. A zero residue there already avoids two. The entries at two and three cause no obstruction.
#pagebreak()
While a prime remains the projected monoid is nontrivial because $-5$ differs from one at every such prime. The field argument gives an element supported at one remaining prime $p$ with residue $-1$. Lift it and adjust the removed coordinates as above. Its reflection gives a unit with residue three at $p$ and residue one at every other remaining prime. Clear the removed coordinates using the available isolated units.

Suppose units equal to one modulo $l^(min(j,v_l(M)))$ for every prime $l!=p$ of $M$ have nontrivial image at $p$, initially with $j=1$. Their image at $p$ is a group closed under every reflection with nonzero result, hence full by the one-field argument. Choose a lift $x$ of $-1$ in this group. Then
#eq(56)[$ x(2-x)=1-(x-1)^2 $]
has residue $-3!=1$ at $p$, is a unit, and doubles the precision at every other prime. Iteration supplies the full image modulo $p$ supported at the single prime power.

Choose such a unit with value $1+a$ at $p^e$ and $a equiv 1$ modulo $p$. For isolated units one can form $2u-v$ when this is a unit, by first reflecting $v/u$. Starting at $1,1+a$, this generates $z_j=1+(j-1)a$ for $1<=j<p$. Hence
#eq(57)[$ 2z_(p-1)-z_(p-3)=1+p a . $]
This generates the principal units modulo $p^e$ by binomial expansion, since $v_p((1+p a)^(p^k)-1)=k+1$. Thus all isolated units at $p^e$ are available and we may remove this component.

Finally adjust $-5$ in the removed components before reflecting it, then clear them. This gives seven on the two- and three-primary part alone. Successive reflections from one and seven there give every residue one modulo six. This proves the unit assertion. With unrestricted reflections, an isolated nonunit $x$ modulo $p^e$ is the reflection of the isolated unit $2-x$. Products give the second assertion. #endproof

#pagebreak()
== What happens over the integers
In the integers let $M_B$ be the smallest set containing one and the signed primes through $B>=5$ and closed under multiplication and $x mapsto 2-x$. Its elements are congruent to one modulo six. By Theorem 5, reduction modulo any multiple of six gives every class one modulo six. Nevertheless, over the integers,
#eq(58)[$ M_B=1+6 ZZ quad arrow.l.r.double quad
 "every twin pair above three has a member at most " B . $]
Indeed if each pair has such a member then reflection supplies both. For a nonterminal prime its mate factors into smaller primes. Induction and (50) give its signed value and hence all signed integers coprime to six. These are exactly $1+6 ZZ$.

Conversely, if both primes of a pair exceed $B$, consider a shortest expression producing either signed endpoint. It cannot be an initial value. A product giving an integer of prime absolute value has a unit factor, necessarily one since minus one is not available. A reflection would already require the other signed endpoint. Both alternatives contradict minimality.

This shows why passing to any finite number of congruences loses the particular obstruction in (58). Units can be inverted in a finite multiplicative group, a step which need not preserve membership in the integer construction.

= Restricting the number of prime factors
*Theorem 6.* Under the infinitude hypothesis in Theorem 1 one may also attain (8), for a fixed possibly smaller $eta$, with
#eq(59)[$ Omega(n)=2, quad Omega(n+2) in {2,3} . $]
Here $Omega$ counts prime factors with multiplicity. We impose (5)–(6). The additional conditions on $n/p$ following (8) are not used. In particular this construction allows both factors of $n$ to be in the marked set.

We use Chen's switching method in the form of [4, (73)–(84)], with an extra small prime in each argument. We give the distributions and local factors since the two extra primes occur in the moduli on opposite sides of the switch.
#pagebreak()
== The lower weight
Fix $kappa<1/2$, $beta<1/3$ sufficiently close to their upper endpoints, as chosen below. Take $h>0$ sufficiently small that $2h<1/8$ and
#eq(60)[$ kappa+2h<(1-h/4)/2, quad
 kappa+h/4<(1-2h)/2 . $]
Use the sets
#eq(61)[$ calP={p in S_r:X^(h/8)<p<=X^(h/4)}, $]
$ calE={e in PP ∖ S_r:X^h<e<=X^(2h)} . $
The subscript $r$ in $S_r$ continues to denote the root used in (15). Put $P_0=m(calP)$, $E_0=m(calE)$. By Lemma 2, $P_0 gg_h c$. Also $E_0>=log 2-2c$ eventually by Mertens' theorem and (16).

Let $Z=X^(1/8)$, $Y_1=X^beta$, $D=X^kappa$. Sum over $p in calP,e in calE$ and positive integers $u,v$ with
#eq(62)[$ n=p u=e v-2, quad X/2<n<=X-2 . $]
Write $S_j^plus.minus(A,y;t)$ for the usual upper and lower linear sieve polynomials of level $A$ through $y$ on the odd primes excluding $j$. Use the beta-sieve with sieve parameter two [5]. Set
#eq(63)[$ G_p(v)=S_p^(-)(D,Z;v)
 -1/2 sum_(Z<l<=Y_1,l divides v)
 S_p^(+)(D/l,Z;v) , $]
where $l$ is prime. Define $b(v)$ to vanish except on products of three distinct primes $Z<l_1<l_2<l_3$. There it is $1/2$ for $l_1<=Y_1<l_2$, one for $Y_1<l_1$, and zero otherwise. With $P(u)=log u$ on primes and zero elsewhere, use
#eq(64)[$ W=P(u)G_p(v)-L b(v) S_e^(+)(D,X^(1/5);u) . $]

#pagebreak()
If $W>0$ then $u$ is prime and $v$ avoids primes through $Z$. Indeed $u$ is large so $v$ is odd, and $p$ cannot divide $v$ by (62). On squarefree $v$ let $j$ count its prime factors through $Y_1$. The sieve inequalities give $G_p(v)<=1-j/2$. If $j<=1$ and $Omega(v)>=3$, then $v$ has exactly three factors since $1/8+3beta>1$ and $4beta>1$. In that case the second term of (64) cancels the possible positive part since $P(u)<=L$ and the upper sieve at a prime is at least one. Thus apart from squareful exceptions,
#eq(65)[$ W>0 quad ==> quad u in PP, quad P^-(v)>Z, quad
 1<=Omega(v)<=2 . $]
Everywhere $W_+<=L$. In the positive range a square in $v$ would give a square divisor of $n+2$ with base above $Z$. These $n$ number $O(X/Z)$ by summing over the bases. Since the representation multiplicity is divisor bounded, their total positive cost is $O(X^(7/8+o(1)))$.

== The two progression sums
For an unexceptional odd sieve prime $l$ use density $1/(l-1)$. Write $s^plus.minus(A,y)$ for the two sums of sieve coefficients divided by the totient of the divisor, now including all odd sieve primes. Define
#eq(66)[$ C_0=s^(-)(D,Z) -
 1/2 sum_(Z<l<=Y_1) (s^(+)(D/l,Z))/(l-1), quad
 C_2=s^(+)(D,X^(1/5)) . $]
For the first term in (64) hold $p$ fixed. The modulus for a condition $d divides v$ is the literal product $e d$, with $u equiv -2 overline(p)$ modulo $e d$. This includes any external prime of (63) in $d$. All classes are reduced since $p$ is omitted. For a fixed resulting modulus the number of choices of its parts is bounded by a fixed divisor power.
#pagebreak()
Use maximal Bombieri–Vinogradov at scale $X/p$. The first inequality of (60) puts $e d$ below the square root by a fixed power. To allow divisor weights use Cauchy, taking the trivial estimate from counting a progression in one copy and arbitrary logarithmic savings in the other. Proper prime powers are negligible even summed over all moduli since the level is below the square root by a power. Thus after summing over $p$ the total first term is
#eq(67)[$ sum P(u)G_p(v) = X/2 P_0 E_0 C_0 + O_J(X L^(-J)) . $]
Here and in the next sum use the full range (62). If $e divides d$, the factor after taking out $1/ph(e)$ is $1/e$ instead of $1/(e-1)$. The density at $p$ is omitted. Replacing these densities and $1/ph(e)$ by the separated expression in (67) costs a power saving. Indeed the sum of absolute reciprocal coefficients is bounded by a logarithmic power and restricting to divisors containing one specified large prime saves its reciprocal up to logarithmic factors. All the specified primes exceed $X^(h/8)$.

For the subtraction fix $e$ and sum over $p$ together with the sieve divisors of $u$. The modulus is $p d$ and $v equiv 2 overline(e)$ modulo $p d$. Use the triple progression estimate of [4, (98)–(100)] at scale $X/e$. The second inequality in (60) gives fixed power slack. The selected set of primes $p$ is arbitrary because it selects moduli in the absolute error sum.

For clarity, all three factors in $b(v)$ exceed $X^(1/8)$. Group the smaller two and leave the largest free. The small primitive conductors through a sufficiently large fixed logarithmic power use Siegel–Walfisz on this last prime. At larger conductors $f sm R$, writing the full modulus as $f t$, the two lengths $M,N$ have product at most $O(X/e)$ and each exceeds a fixed power of $X$.
#pagebreak()
Separate the order of the last two primes by the discrete Fourier expansion of an interval in their difference. Separate the product endpoint by Perron inversion at a half-integer, real part $1/L$ and height $X^5$. The total costs are logarithmic and the endpoint factors bounded uniformly, with error $O(X^(-4))$ per product. Cauchy and the multiplicative large sieve yield a bound divided by $X/e$ of
#eq(68)[$ ll L^C/ph(t)
 (1/R+1/sqrt(M)+1/sqrt(N)+R/sqrt(X/e)) . $]
The last term saves a power by (60). Summing and choosing the conductor cutoff large proves the required arbitrary logarithmic saving. Removal of shared factors with the modulus in the principal term costs a power saving since every prime factor of a triple exceeds $Z$. The treatment of divisor weights is the same as for (67).

With $s=(log v)/L$ the unrestricted density for the triples is $(T_0(s))/L$, where
#eq(69)[$ T_0(s)=integral_(1/8<x<y<s-x-y)
 (b_0(x,y))/(x y(s-x-y)) dif x dif y . $]
The function $b_0$ uses the rule for $b$ with $x,y,beta$ in place of $l_1,l_2,Y_1$. This follows by prime summation on the three variables and changing variables to $x=(log l_1)/L$, $y=(log l_2)/L$, and $v$. Denominators are separated from zero and the domains have linear boundaries, so $T_0(s)=T_0(1)+O(h+1/L)$ uniformly here. In particular all exponent cutoffs refer to $X$, even though the progression estimate used the shorter scale $X/e$.

Correcting the local factors at $p,e$ as in (67) now gives
#eq(70)[$ sum L b(v) S_e^(+)(D,X^(1/5);u)
 = X/2 P_0 E_0 (T_0(1)+O(h)+o(1)) C_2
 +O_J(X L^(-J)) . $]
All error constants in the density variation are bounded as $beta$ tends to $1/3$.

#pagebreak()
== The strict margin
Let $Sg=2 product_(l>2)(1-1/(l-1)^2)$ over primes. The linear sieve with densities $1/(l-1)$ has product asymptotic to $(Sg exp(-gamma_0))/(log y)$ through $y$, with $gamma_0$ Euler's constant. For $s=(log A)/(log y)$ use the upper function $(2exp(gamma_0))/s$ for $1<=s<=3$ and the lower function $((2exp(gamma_0))/s)log(s-1)$ for $2<=s<=4$ [5]. The inverse products meet the dimension-one condition by Mertens' theorem. This is the calculation in [4, (82)–(84)] with all odd primes included.

Thus the limiting lower estimate for $(L(C_0-T_0(1) C_2))/Sg$, as $kappa,beta$ approach their endpoints from below, is
#eq(71)[$ 4 log 3-2 log 6-2 I_0, quad
 I_0=integral_(1/8)^(1/3) (log(2-3t))/(t(1-t)) dif t . $]
Indeed the middle loss in (66) gives $integral_(1/8)^(1/3) 1/(t(1/2-t)) dif t=2 log 6$ by prime reciprocal summation. Integrating (69) first in $y$ gives $T_0(1) arrow.r I_0/2$. Also $L C_2/Sg$ has limiting upper bound four.

For $0<=x<=5/8$, $log(1+x)<=x-4x^2/13$ by differentiation. Therefore
#eq(72)[$ 13 I_0<=9 log(8/3)-42 log(21/16)+15/2<13 log(3/2) . $]
For the last inequality use $log(8/3)<1$, $log(21/16)>10/37$ and $log(3/2)>2/5$. This gives strict positivity in (71). Fix $kappa,beta$ to preserve that margin and then $h$ small enough for (60) and the error in (70). Equations (67) and (70) give $sum W gg X P_0 E_0/L$.
#pagebreak()
== Removing marked factors on the second side
By (65) and the bound $W_+<=L$ there are $gg X P_0 E_0/L^2$ representations with $u$ prime and $v$ squarefree, free of factors through $Z$ and having at most two factors. The selected $p$ is the unique small prime of $n$, and $e$ the unique prime below $Z$ in $n+2$. Both numbers are squarefree. Also $n$ and $n+2$ are odd and avoid three, so $n equiv 5$ modulo six.

If a prime $q in S_r$ divides $v$, then $q>Z$ and we distinguish two cases.

+ If $v=q$, fix $p,q$. The prime $e$ lies in a progression modulo $p$ of nominal length comparable to $X/(p q) gg X^(3h/4)$. Sieve the two forms $e,(e q-2)/p$ in its parameter. This costs
#eq(73)[$ ll_h X/(p q L^2) . $]
+ If $v=q k$ with $k>Z$ prime, fix $p,e,q$. Sieve $k,(e q k-2)/p$ on the progression for $k$ modulo $p$. Its nominal length is comparable to $X/(p e q)>=Z/p$, and the cost is
#eq(74)[$ ll_h X/(p e q L^2) . $]

Indeed in both cases the two forms have determinant of absolute value two. Their slopes have no odd prime factor below $X^(h/16)$. The upper proof of (25) applies with a sufficiently small fixed sifting exponent depending on $h$ and with the primes two and three omitted. Summation using (16) costs $O_h(c X P_0/L^2)$, since the reciprocal sum on $e$ is bounded.

Choose $c$ sufficiently small after $h$. A positive proportion of the lower estimate remains, since $E_0$ is bounded below and $P_0 gg_h c$. The marked $p$ gives $f(n)=0$ and all factors of $n+2$ are unmarked. Take $eta<h/8$ to conclude (59) and (8). #endproof

#pagebreak()
= The unresolved construction
The prime-input error condition is essential. We give a construction that needs no unbounded sequence of twin pairs and produces the same large number of composite disagreements with a single error. It illustrates exactly what is missing.

*Proposition 7.* For each fixed $0<lambda<1/2$ there is a fixed $eta>0$ and an unbounded sequence of $X$ on which some $f$ has
#eq(75)[$ 0<D_X(f)<=L^(-lambda), quad N_eta(X,f) gg X/L^2 . $]
There is exactly one prime in (4) with nonzero summand, and $f$ equals one at every twin endpoint in its domain. One can obtain the number of disagreements in (75) with (59) imposed as well.

*Proof.* Take arbitrarily large primes $r$ in the class $1$ modulo six and $2$ modulo five. Their neighbor is composite. Start the set in (15) with $r$ alone and take all primes reaching $r$ through the strict edges of (9). Let $f$ vanish on their multiples. There are no terminal vertices in this set. At every prime except $r$ we have exact substitution by the recursion. The factors of $T(r)$ are smaller than $r$ and unmarked, so the defect is precisely $1/r$ once $X>=r$.

Use the same first crossing (16). By [1, Theorem 3] applied at $Y=exp(r^(1/lambda))$, the prime $r$ already has ancestors of reciprocal mass at least $3/2$ through $Y^(1/4)$. Thus $X<=Y$ for large $r$ and $1/r<=L^(-lambda)$. Lemma 2 applies unchanged, with only a single starting vertex to charge in (18). The counts in Sections 4 and 7 use just the small total reciprocal mass and the lower bound in the selected band. This proves (75). #endproof

The sole exceptional prime in this construction has a composite neighbor. Its reciprocal cost tends to zero, but the estimate in (75) is too weak to invoke Theorem 1.
#pagebreak()
== Which information must change?
In the other direction, if (8) holds with zero defect, a single artificial error can be placed above $X/2$ without losing any composite disagreement in (5)–(6). Choose a prime $s$ in $(X/2,X)$ congruent to one modulo six and two modulo five. Such a prime exists for large $X$ by the prime number theorem in a fixed progression. Reverse the value of $f(s)$, retaining the other prime values and extending by multiplicativity.

The neighbor at $s$ is composite and smaller than $s$. No neighbor of a different prime in the range can be a multiple of $s$, because the only candidate is $s$ and $T(s)$ is composite. No composite input through $X$ is a multiple of $s$ either. The resulting defect in (4) is exactly $1/s<2/X$, with the same composite count. Thus even stipulating exactly one discrepancy on prime inputs does not by itself locate the difficulty.

In precise terms a sufficient construction would give fixed $eta,c_0>0$ and arbitrarily large $X$ together with functions satisfying
#eq(76)[$ D_X(f)<=exp(-ell^3), quad
 N_eta(X,f)>=c_0 X/L^2 . $]
Theorem 1 proves necessity as well. Theorem 6 allows the factor counts in (59), while Proposition 7 shows that a single uncontrolled prime can produce the desired composite abundance by itself.

None of the constructions here gives (76) on an unbounded sequence independently of the existence of large twin pairs. The signed residue construction loses all excluded units by Theorem 5. In the fractional problem, (36) forces every nearly optimal weight to be close, in the indicated reciprocal norm, to the indicator of the set reaching a genuine pair. An independent proof of the required lower bound remains open.
#pagebreak()
#heading(numbering:none)[References and proof dependencies]
#set text(size:11.6pt)
Theorem 1 uses the sparse-set bound and the product estimate of [1], together with the convergence result of [2]. Theorem 4 uses [1] but does not need the Chen calculation. The finite-ring assertion of Theorem 5 is independent of the analytic estimates. Theorem 6 uses the strict sieve margin and triple distribution in [4]. In particular the input there concerns a product of three large prime factors, with an extra modulus of fixed small power size.

\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/98e0fd8d87a0ff5b610a557f8eac0d758927adb8/50-prime-cover.pdf","An almost covering criterion for twin primes"). Working paper 50 (2026). Theorems 2 and 3 and equations (27), (48), (72).

\[2\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/f1a06270c8ff31e6659aeb528baf9319b4410c34/35-prime-descent.pdf","Prime descent from finitely many twin pairs"). Working paper 35 (2026). Theorem 2 and the comparison of Euler products in (27)–(28).

\[3\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015). See also H. Iwaniec and E. Kowalski, _Analytic Number Theory_, American Mathematical Society (2004), for the Brun–Titchmarsh inequality.

\[4\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/bb86249174e12e6706e95bfeccc8ea7e34fbbe58/48-centered-determinants.pdf","Centered prime weights on a determinant of two"). Working paper 48 (2026). Equations (73)–(84) and (98)–(100).

\[5\] J. Friedlander and H. Iwaniec. _Opera de Cribro_. American Mathematical Society (2010), Chapter 11. See also L. Grimmelt, #href("https://arxiv.org/pdf/1809.10008#page=17","Vinogradov’s theorem with Fouvry–Iwaniec primes"), the beta-sieve definition and Lemma 2.5.

#v(.4em)
#text(fill:rgb("#496075"),size:9.7pt)[Prepared with OpenAI Codex. This working draft has not received independent peer review.]
