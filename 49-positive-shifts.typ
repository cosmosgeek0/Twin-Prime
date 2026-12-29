#set document(title:"Positive correlations on prime and semiprime shifts",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 49 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:17.8pt,weight:"bold")[Positive correlations on prime and semiprime shifts]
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

#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* Suppose there were a last twin prime pair. We recover the positive sign of two fourfold correlations at the same shifts. Each shift lies between a product of two distinct large primes and a prime. A single probability measure on these shifts has a small negative Fourier error at every frequency and gives little mass to any specified prime factor. The proof uses simultaneous even and odd moments of a signed sieve. Separately, we express the signed discrepancy using only counts of composites. We locate the entire discrepancy of order $X$ in tuples with exactly one position where both labels avoid the specified small factors.]]

= A consequence of a last twin pair
Use natural logarithms and put
#eq(1)[$ L=log X, quad ell=log L, quad H=floor(X^0.024) . $]
Fix $0<sigma<1/4$. Allow a parameter $U_0$ with
#eq(2)[$ ell<=U_0<=L^sigma, quad E=exp(U_0^2), quad h=exp(-U_0) . $]
In particular the error $h$ can be smaller than every fixed inverse power of $L$. We keep the two costs in (2) separate.

Write $P(n)=log n$ for primes and zero otherwise. Let $P^-(n)$ be the least prime factor, with $P^-(1)=infinity$. As in [1], put
#eq(3)[$ z=exp(L^(1/4)), quad w=exp(ell^(3/2)), quad Y=sqrt(X)exp(L^(3/10)), $]
#eq(4)[$ g(n)=P(n)-ind_(P^-(n)>w)/V(w), quad V(w)=product_(p<=w)(1-1/p). $]
All letters in prime products index primes.

#pagebreak()
For coprime odd $a,b>1$ use the integer solutions
#eq(5)[$ b v-a u=2, quad X<a u<=2X-2, quad
 u,v>Y, quad u v>X^(41/40) . $]
Let $calR_0$ consist of the cofactor pairs admitting solutions and $calR$ of those in $calR_0$ with $a b$ squarefree and $P^-(a b)>z$. Pairs with an empty integer interval contribute zero throughout. For either family $calA$ define
#eq(6)[$ C_calA(j)=sum_((a,b) in calA) sum_(u,v)
 g(u)g(v)g(u+j b)g(v+j a) , $]
requiring (5) at both positions. The same $a,b$ occur at the two positions.

*Theorem 1.* Assume that only finitely many twin primes exist. There are constants $c>0$ and $B_0>0$ such that for every sufficiently large $X$ and (2) a probability $pi_j$ exists on even integers $H E^(-B_0)<=j<=H$ satisfying
#eq(7)[$ j-1=p q, quad H^(1/8)<p<q, quad p,q,j+1 in PP , $]
#eq(8)[$ min(C_calR(j),C_(calR_0)(j)) >= c X/L^(3/2) . $]
It satisfies all three bounds
#eq(9)[$ max_j pi_j<=E^(B_0)/H, quad
 sum_(j:p divides j-1) pi_j<=B_0/p quad (p in PP), $]
#eq(10)[$ sum_j pi_j cos(2pi j theta)>=-h quad (theta in RR/ZZ) . $]
Here $pi_j$ denotes a weight and $pi$ in the cosine is the circle constant. Constants can depend on $sigma$. The proof is ineffective as regards the first admissible $X$.

Theorem 6 of [1] gives a count with an absolute value, separately for the two families. That count gives a stronger guarantee on the number of shifts at its own threshold. Equations (8)–(10) concern the sign, simultaneous choice and distribution.
#pagebreak()
== Why the sign matters
The input from [1, Theorem 1] is the identity
#eq(11)[$ S:= sum_((a,b) in calR) sum_((u,v) " in (5)") g(u)g(v)
 = T-Sg X+O(X L^(-0.09)), $]
where $T=sum_(X<x<=2X-2) P(x)P(x+2)$ and
$ Sg=2 product_(p>2)(1-1/(p-1)^2) $.
Under the hypothesis of Theorem 1 we have $T=0$ eventually. Thus $S$ is negative of order $X$. The sign recovered in (8) concerns the four factors in (6). The two-factor expression (11) still needs a lower estimate.

Parameterize each row (5) by $(u,v)=(u_0+b t,v_0+a t)$. Write $f_(a,b)(t)=g(u)g(v)$ on its interval of $N_(a,b)$ consecutive integers, and zero elsewhere. Pad the interval with $H$ zeros and regard it as cyclic of length $n_(a,b)=N_(a,b)+H$. For $abs(j)<=H$ no nonzero terms can wrap around. Finite Fourier inversion gives
#eq(12)[$ C_calA(j)=integral_TT cos(2pi j theta) dif nu_calA(theta) , $]
with $TT=RR/ZZ$. The measure sums the squared absolute Fourier sums of each row at $k/n_(a,b)$, divided by $n_(a,b)$. It is nonnegative. Its mass at zero satisfies
#eq(13)[$ nu_calA({0}) >= sum_((a,b) in calR)
 (abs(sum_t f_(a,b)(t)))^2/n_(a,b)
 >= S^2/(sum_((a,b) in calR)n_(a,b)) . $]
The first inequality keeps just the restricted family. In particular the constant term is present in both families.

#pagebreak()
By [1, (7), (47), (49)] the total padded length in (13) is $O(X L^(3/2))$, and $nu_calA(TT) ll X L^6$. Indeed $a b<=4X^(39/40)$, and the reciprocal sum of allowed $a$ in the restricted family is $O(L^(3/4))$. The padding alone costs $O(X^0.999 L)$. Therefore for suitable fixed $c_1,c_2>0$ the sequence $(C_calA(j))/(c_2 X L^6)$ on these shifts has a representation by a nonnegative symmetric measure of mass at most one, with
#eq(14)[$ "mass at zero" >= c_1 L^(-15/2) . $]

We prove a general assertion for several such measures. A further application in Section 6 retains the direction of the discrepancy in (11) using a nonnegative function supported on two composites. This gives an additional restriction on the very same shifts.

= The precision available under finiteness
*Lemma 2.* Under the hypothesis of Theorem 1 there exists $c_3>0$ such that for every real primitive nonprincipal Dirichlet character of conductor $q$ and every real zero $beta_0$ in $(0,1)$,
#eq(15)[$ (1-beta_0) log q >= c_3 . $]

*Proof.* Otherwise there is a sequence with $q$ tending to infinity and $eta_0=1/((1-beta_0)log q)$ tending to infinity. A bounded set of conductors is excluded by nonvanishing at one. Use Matomäki and Merikoski [2, Theorem 1.3] at shift two and $x=q^10$. Write $q=2^r q'$ with $q'$ odd. The factor multiplying $Sg x$ differs from one by at most
#eq(16)[$ product_(p divides q') 1/(p-2) = o(1) . $]
Indeed $r<=3$, $q'$ is squarefree and its largest prime tends to infinity. The product over the other odd primes is at most one.
#pagebreak()
Taking the two fixed parameters in that theorem to be $1$ and $1/10$, the relative error is bounded up to a constant by
#eq(17)[$ exp(-sqrt(10 log eta_0))+exp(-sqrt(log x))
 +10(log eta_0)^6/eta_0 . $]
Hence $sum_(n<=x) Lambda(n)Lambda(n+2) sim Sg x$. Proper powers contribute $O(sqrt(x) log^3 x)$ by counting. Finitely many pairs of primes contribute a bounded amount, a contradiction. #endproof

In consequence, if $T>=H^c$ for a fixed $c>0$, then for any fixed $J$ and $q<=E^J$ the progression prime number theorem gives, uniformly for reduced classes,
#eq(18)[$ sum_(n<=T,n equiv a " mod " q) P(n)
 =T/ph(q)+O(T exp(-c_4 sqrt(L))) . $]
Here we use [3, Corollary 11.17]. Even if an exceptional term occurs, its primitive conductor is at most $E^J$, so (15) makes that term admissible since $U_0^2<=L^(2sigma)=o(sqrt(L))$. Constants can depend on the fixed parameters. The same argument applies at fixed positive powers of $X$.

== The three comparison weights
Write $e(t)=exp(2pi i t)$. In the next section we establish the following estimates. For each fixed $A>0$ there are real weights $w_j,v_j$ on even $j$ in $[H E^(-C),H]$, with $C$ depending on $A$, such that
#eq(19)[$ abs(w_j)<=v_j, quad sum_j v_j=1+O(E^(-A)), quad
 sum_j (w_j)_+^2 ll L^12/H . $]
On $w_j>0$ condition (7) holds. Write $calPp$ for the primes between $H^(1/8)$ and $H^(7/8)$, with the left endpoint excluded. For each subset $D subset.eq calPp$ put $b_D=sum_(p in D) 1/p$.

#pagebreak()
There are nonnegative weights $l_(D,j)$ such that
#eq(20)[$ l_(D,j)>=(w_j)_+ ind_(exists p in D:p divides j-1) . $]
For a real vector $u$ define $calF u(theta)=sum_j u_j cos(2pi j theta)$. Uniformly in $theta$ and $D$ we claim
#eq(21)[$ calF v=Phi+O(E^(-A)), quad calF w=delta Phi+O(E^(-A)), $]
#eq(22)[$ calF l_D=delta_D Phi+O(E^(-A)) , $]
where $Phi(0)=1$, $0<=Phi<=1$, $delta>=delta_0>0$, $delta ll 1$ and $0<=delta_D ll b_D$. The bounds on the scalars are independent of the requested precision $A$ for sufficiently large $X$. The threshold for $X$ can depend on $A$.

= A uniform comparison on shifts
We give the changes to the argument in [1, Sections 7–9], including the estimates that need more than a fixed logarithmic saving. Use
#eq(23)[$ R=E^B, quad Z=H^(1/8), quad Y_1=H^beta, quad D_1=H^kappa . $]
Here $kappa<1/2$ and $beta<1/3$ are fixed sufficiently near the two endpoints as in [1, Lemma 7]. First choose $C>A+10$, then the arc exponent $K$ below and finally $B>K+2$. Use even $j$ as in (19), $m=j-1$, $n=j+1$, and $H_0=H E^(-C)/2$.

On $R<p<=y$ write $S^plus.minus(D',y;t)$ for the upper and lower linear sieve polynomials of level $D'$ at $t$ as in [1, (76)]. Put $s^plus.minus(D',y)$ for the corresponding sums of coefficients divided by $ph(d)$. Use the local products
#eq(24)[$ D_±(j)=product_(2<p<=R)(1+2 ind_(p divides j)-ind_(p divides j∓1)) . $]
#pagebreak()
Define $G,b,D_2$ by [1, (76)–(78)]. In detail,
#eq(25)[$ G(m)=S^(-)(D_1,Z;m)
 -1/2 sum_(Z<p<=Y_1,p divides m) S^(+)(D_1/p,Z;m) . $]
For $m=p_1 p_2 p_3$ with $Z<p_1<p_2<p_3$ prime, $b(m)$ is $1/2$ if $p_1<=Y_1<p_2$, one if $Y_1<p_1$, and zero otherwise. Put $b=0$ off these triples. Write $T_0(s)$ for the integral of $(b_0(x,y))/(x y (s-x-y))$ on $1/8<x<y<s-x-y$, where $b_0$ uses the same rule with $x,y,beta$ replacing $p_1,p_2,Y_1$. With $eta>0$ sufficiently small and fixed, set
#eq(26)[$ D_2(m)=(T_0(1)+eta)/(T_0((log m)/(log H))) log(H+1).
$]
Since $T_0$ is Lipschitz and positive near one and $(log m)/(log H)=1+o(1)$, this is at least $log(H+1)$.

Use the following three unnormalized expressions, with $S_n=S^(+)(D_1,H^(1/5);n)$,
#eq(27)[$ A_j=D_+(j)P(n)G(m)-D_-(j)D_2(m)b(m) S_n , $]
#eq(28)[$ B_j=D_+(j)P(n) S^(+)(D_1,Z;m) , $]
#eq(29)[$ L_(D,j)=D_-(j) S_n sum_(p q=m,p in D,q in PP)
 (log(H+1))/(log(H_0/p)) P(q) . $]
In (29) the ordered pair uses an unrestricted prime $q$. Both factors are at least $H^(1/8-o(1))$. In particular the denominator is positive and the ratio is at most nine for large $H$.
#pagebreak()
The sieve bounds give $A_j<=B_j$ and $B_j>=0$. If $A_j>0$ then $n$ is prime and $m$ is free of factors through $Z$. For squarefree $m$ with at least three factors, two factors through $Y_1$ would give $G(m)<=0$. With at most one factor through $Y_1$ there are exactly three factors, since $1/8+3beta>1$ and $4beta>1$. Then (26) and the subtraction in (27) remove the possible positive part since $D_+=D_-$ here and $S_n>=1$. A prime $m$ is excluded by finiteness since $H_0$ tends to infinity. The remaining nonsquarefree exceptions number $O(H/Z)$ by counting squares. Replace $A_j$ by zero only on these positive exceptions. This changes its unnormalized transform by $O(H^(1-1/8+o(1)))$ using the divisor bound.

On the surviving positive support, $A_j<=D_+(j) log(H+1)$. A factor from $D$ gives $q=m/p>=H_0/p$, so (29) dominates $A_j$ there. This proves the required support inequalities before normalization.

== Normalization
Put $s_1=s^(+)(D_1,Z)$, $s_2=s^(+)(D_1,H^(1/5))$ and
#eq(30)[$ c_H=s^(-)(D_1,Z)-1/2 sum_(Z<p<=Y_1)
 (s^(+)(D_1/p,Z))/(p-1)
 - (T_0(1)+eta)(log(H+1))/(log H) s_2 . $]
By the linear sieve and [1, (81)–(84)],
#eq(31)[$ (log R)/(log H) ll c_H<=s_1 ll (log R)/(log H),
 quad s_2 ll (log R)/(log H). $]
Indeed the product from $R$ to $y$ is asymptotic to $(log R)/(log y)$ at these fixed powers $y$ of $H$, with $log R=o(log H)$. The dimension bound and the strict margin in [1, (84)] are unchanged. For $c_H<=s_1$ take the expectation of the pointwise sieve inequalities with independent local probabilities $1/(p-1)$.

#pagebreak()
Use $B_R=product_(2<p<=R) p/(p-1)$ and set
#eq(32)[$ N_j=(2(1-j/H))/(H B_R(2s_1-c_H)), quad
 (w_j,v_j,l_(D,j))=N_j (A_j,2B_j-A_j,L_(D,j)) . $]
Then (19) apart from its total mass statement, and (20), follow. For the square sum use $(A_j)_+<=L 3^(omega(j))$ and $sum_(j<=H) 9^(omega(j)) ll H L^8$, as in [1, (104)]. The multipliers in (21) and (22) will be
#eq(33)[$ delta=c_H/(2s_1-c_H), quad
 delta_D=s_2/(2s_1-c_H) sum_(p in D)
 (log(H+1))/(p log(H_0/p)) . $]
These satisfy the claimed bounds by (31). In particular $b_D$ stays bounded by prime reciprocal summation. The exact coefficients in (33) are important. The error in a linear sieve asymptotic would not justify the precision of (21).

== Removing small moduli from the error
Put $k=ceil(U_0^2)$. Expand (24) through $k$ nonconstant choices. The products of selected primes satisfy
#eq(34)[$ R^(k+1)=exp(O_B(U_0^4))=H^(o(1)) . $]
For each product of $k+1$ primes, the two root choices per prime give at most $2^(k+1)$ classes. Summing their densities gives at most
#eq(35)[$ (sum_(p<=R) 2/p)^(k+1)/(k+1)! = exp(-Omega(k log k)) . $]
Indeed $sum_(p<=R) 1/p=O(1+log U_0)$ here. The rounding cost is $H^(o(1))$. On these exceptional inputs both the original weights and their truncations are bounded by fixed divisor and logarithmic powers at $j,j-1,j+1$. Thus Cauchy and divisor moments give error $O_J(H E^(-J))$ for every fixed $J$ before normalization.
#pagebreak()
For complete averages over units the absolute tail has the same saving, by summing all orders beyond $k$ with $3/(p-1)$ in place of $2/p$. This bound also holds with an additive character inserted.

== Away from rational approximations
For any prescribed fixed $J$ the triangularly weighted sums of (27)–(29) against $e(j theta)$ are $O(H E^(-J))$ outside
#eq(36)[$ norm(theta-a/q)<=E^K/H, quad
 (a,q)=1, quad 1<=q<=E^K , $]
for sufficiently large $K$ independent of $B$. We verify the precision changes to [1, Section 8].

In [1, (87)–(88)] the hit proportion can be $rho>=E^(-J_1)$ with fixed $J_1$. The multiplier and tolerance losses are polynomial in $1/rho$. Indeed for a linear phase on $[1,T]$ with tolerance $Delta<=H^(-c)$, take a difference $d<=2/rho$ between hits and use $u=norm(d xi)<=2Delta$. For $u>0$ the bound
#eq(37)[$ rho T <= (2+T u)(1+2d Delta/u) $]
forces $u ll rho^(-2)Delta/T$ when $T$ exceeds a sufficiently large power of $1/rho$ times an absolute constant. Here $d Delta=o(rho)$. For the quadratic monomial, count pairs of hits to get $gg rho^2 T$ differences each with $gg rho^2 T$ pairs. Apply (37) first to the resulting linear phases and then in the differences after fixing a common multiplier by pigeonholing. Short monomial ranges use one hit directly. Iteration in a fixed number of coordinates, retaining fibers with at least half the current proportion, therefore gives for exponents $s_i in {1,2}$ an integer $r$ with
#eq(38)[$ 1<=r<=E^(O(1)), quad
 norm(r xi) ll E^(O(1)) Delta / (product_i T_i^(s_i)) . $]
This applies when the original hits have $norm(xi product_i t_i^(s_i))<=Delta$ and $1<=t_i<=T_i$. All losses are subpower in $H$.
#pagebreak()
Apply the factorization [1, (89)] to the original prime, removing higher powers at a power saving. In Type I the short factor times the entire modulus is $t<=H^(1/2+kappa+o(1))$. The geometric bound in [1, (90)] on $t sm T$ forces a proportion $E^(-O(1))$ of hits with $norm(t theta)<=E^(O(1))T/H$ if the saving fails. To see this, first discard divisor weights exceeding $E^a$ by a higher moment with sufficiently large fixed $a$, then split at the stated tolerance. Equation (38) places the frequency in (36).

In Type II write $M>=N$ for the two lengths. The original side has $N>=H^(1/3-o(1))$. In the triple product the middle prime is the shorter variable, with exponent between $beta$ and $7/16$. For (29) use the two primes themselves. Either may be shorter, and $N>=H^(1/8-o(1))$. The arbitrary set $D$ stays in the coefficient on its own prime. The product interval and the ordering in the triple are handled by partial summation and the Fourier expansion of comparisons as in [1, Section 8.2].

For a small fixed $tau>0$, split the modulus into $q,r$ of sizes $Q,R_1$ satisfying
#eq(39)[$ Q<=N H^(-3tau), quad Q R_1^2<=M H^(-3tau) . $]
Indeed the capacities $N H^(-4tau)$ and $M H^(-kappa-4tau)$ have product exceeding $H^kappa$ by a power, since $M N gg H E^(-C)$. Both exceed one. Only (25) has a marked prime to put first, and it fits the first capacity by $beta<1/3$. Subsequent sieve primes in descending order fit by [1, (92)], since the product of the preceding primes times the square of the next is at most the remaining original sieve level after removing the mark. The entire small modulus in (34), including the parity restriction, fits the reserved slack on the first factor.

#pagebreak()
Truncate divisor counts for the variables and the full modulus at $E^a$ by fixed higher moments as above. In this estimate a modulus divides a product of the shifted variables $j,j-1,j+1$ and the number of factorizations is divisor bounded. As in [1, (93)–(94)], keep the full first residue in the outer Cauchy sum. Two second moduli $g_0 x,g_0 y$ with $(x,y)=1$ require the shorter variables to differ by $q g_0 l$. The diagonal costs $E^(O(1)) Q/N$ in the squared estimate normalized by $(M N)^2$. The off-diagonal is bounded by
#eq(40)[$ E^(O(1)) sum_(g_0<=2R_1) g_0/(N R_1^2)
 sum_(q,x,y,l)^* min(1,(Q R_1^2)/(M g_0 norm(theta q^2 g_0^2 x y l))) . $]
Here $q sm Q$, $x,y sm R_1/g_0$, $0<abs(l) ll N/(Q g_0)$. This follows by summing a geometric progression of step $q g_0 x y$ in the longer variable. The length after imposing congruences dominates rounding by (39).

By counting, the part for each $g_0$ costs $O(1/g_0^2)$ before the initial factor. Hence one may keep $g_0<=E^(O(1))$. Failure of the desired saving gives, for some such $g_0$, a proportion $E^(-O(1))$ of hits with tolerance $E^(O(1))Q R_1^2/(M g_0)$, still power small. The product of scales in (38) is comparable to $Q R_1^2 N/g_0^3$. Applying (38) to $g_0^2 theta$ gives
#eq(41)[$ norm(r theta)<=E^(O(1))/(M N), quad 1<=r<=E^(O(1)) $]
after absorbing $g_0^2$. This proves the assertion by $M N gg H E^(-C)$. The size in (34) enters only through power slack. The divisor exponents in the argument are independent of $B$.
#pagebreak()
== Progression estimates on the arcs
We detail the needed precision for each sequence $a(m)$ in (42) before imposing the local masks or sieve congruences.
#eq(42)[$ P(m), quad b(m), quad
 sum_(p q=m,p in D,q in PP) (log(H+1))/(log(H_0/p)) P(q) . $]
Take $kappa<kappa_1<1/2$. For fixed $J$ and $c>0$,
#eq(43)[$ sum_(d<=H^kappa_1) tau(d)^c max_((l,d)=1) max_I
 abs(sum_(m in I,m equiv l " mod " d)a(m)-1/ph(d)sum_(m in I)a(m))
 ll H E^(-J) , $]
where $I$ ranges over subintervals of $[H_0,H+1]$ and $tau(d)$ here denotes the divisor count. Each sequence is bounded by $O(L)$. Remove the divisor power by Cauchy, bounding the discrepancy trivially by $O(L (H/d+H/ph(d)))$ in one copy and requesting twice the saving plus extra powers of $E$ in the other. Products sharing a prime with $d$ in the principal term cost $O(H^(1-1/8+o(1)))$ in total since each factor is at least $H^(1/8-o(1))$. This follows by summing first on the products and then the reciprocals of multiples of each factor.

For induced characters write $d=r t$ with primitive conductor $r$. If $1<r<=E^a$, with $a$ a fixed large constant, apply (18) on the free prime. In the triple fix the two smaller primes first. In the last sequence fix $p$ and leave $q$ free. There are boundedly many intervals for each choice. After summing over the fixed factors, reduced classes and conductors the cost is
#eq(44)[$ ll H E^(O(a)) exp(-c_5 sqrt(L))+H^(1-1/8+o(1)) . $]
Indeed the endpoint sizes sum to $O(H L^2)$ by reciprocal summation. Omitting prime divisors of $t$ costs at most $O(L^2)$ per interval. Use $1/ph(r t)<=1/(ph(r)ph(t))$ throughout.
#pagebreak()
For $r sm R_0$ above $E^a$ separate product intervals by truncated Perron inversion at half-integers as in [1, (99)]. The factors on the vertical line of real part $1/L$ up to height $H^5$ have bounded modulus and the absolute integral costs $O(L)$. The endpoint factor is uniformly bounded inside the integral, allowing the maximum in (43). The endpoint error per product is $O(H^(-4))$ before coefficients. The comparison of the middle with the last prime separates by a discrete Fourier expansion of cost $O(L)$. Keep coprimality to $t$ on each variable. The large sieve for primitive characters [4] and Cauchy bound each dyadic product of lengths $M,N$ by
#eq(45)[$ L^(O(1))/(R_0 ph(t))
 sqrt((M+R_0^2)(N+R_0^2) M N) . $]
Each squared coefficient norm is bounded by its length times a logarithmic power. Dividing by $H$ gives at most a logarithmic power times
#eq(46)[$ 1/ph(t) (1/R_0+1/sqrt(M)+1/sqrt(N)+R_0/sqrt(H)) . $]
The last two sequences in (42) have both lengths above fixed powers of $H$ by grouping the smaller two primes in the triple. Sum over $t$ and all dyads, taking $a$ sufficiently large.

For the prime sequence use Vaughan's identity with both short cutoffs $H^lambda$, where $0<2lambda<1-2kappa_1$. Explicitly, with subscript $s$ for the short part and $l$ for its complement, write
#eq(47)[$ Lambda=Lambda_s + mu_s ast log - mu_s ast Lambda_s ast bold(1)
 +mu_l ast (Lambda_l ast bold(1)). $]
The first term is absent on $I$. In the next two terms sum the free variable over character periods, using partial summation for the logarithm. This costs $O(d L)$ per short choice including coprimality. Summing over characters and moduli with the factor $1/ph(d)$ costs $O(H^(2kappa_1+2lambda) L^(O(1)))$. The last term uses (45). Proper prime powers cost $H^(1/2+kappa_1+o(1))$ or less. This proves (43).

#pagebreak()
== The common main term
For an interval $I$ as in (43) the total of the last sequence in (42) is
#eq(48)[$ abs(I) sum_(p in D) (log(H+1))/(p log(H_0/p)) +O_J(H E^(-J)).
$]
Apply the prime number theorem in $q$ with endpoints divided by $p$, which are at least $H^(1/8-o(1))$. The free prime logarithm is essential to this exact density. Likewise the triple density before multiplication by $D_2$ is $(T_0((log m)/(log H)))/(log H)$ with the same integrated error. Indeed all prime sections are bounded unions of intervals above fixed powers of $H$. Apply the prime number theorem successively as in [1, (100)], using the exponential remainder in (18) with modulus one. The changes of variables $p_1=H^x,p_2=H^y,m=p_1 p_2 p_3$ give precisely the integral defining $T_0$.

On an arc (36) write $theta=a/q+xi$. Expand the local masks as in (34) and use the rational phase on classes modulo $q$. The combined moduli are at most $H^(kappa+o(1))$. All classes counted are units in the product variable. Indeed the sieve imposes the residue $plus.minus 2$ on odd moduli, the local mask uses only units on its chosen nonconstant terms, and the prime factors counted in (42) exceed $q$. The multiplicity of each resulting modulus is bounded by a divisor power times $E^(O(K))$ by recovering the parts as divisors. Partial summation against the triangular cutoff, the slow phase and (26) also costs $E^(O(K+1))$. Use (43) and (48) with larger fixed $J$.

Complete the factors at primes through $R$ using (35). Larger primes from the sieve or the mark in (25) give the separate probability $1/(p-1)$. For each odd $p<=R$, weighting $j+1$ uniform on units by $D_+$, or $j-1$ by $D_-$, gives local mean $p/(p-1)$ in either case.
#pagebreak()
After division by this local mean, the mass of $j$ is $3/p$ at zero, zero at $plus.minus 1$ and $1/p$ elsewhere. The nontrivial Fourier coefficients are $(2-2cos(2pi r/p))/p$. A higher prime power in the reduced denominator gives zero by summing over lifts. The parity condition gives coefficient one at denominator two. Write $rho(a,q)$ for the resulting product, which is real and nonnegative, with $rho(0,1)=1$.

The three real transforms before division in (32), including the triangular cutoff, have common factor $H B_R/2$ times
#eq(49)[$ Phi(theta)=rho(a,q) (sin(pi H xi)/(pi H xi))^2 $]
on the disjoint arcs, with the continuous value at $xi=0$. Indeed the real part of the integral of $(1-t/H)e(t xi)$ from zero to $H$ is $H/2$ times this squared sine quotient. Extending down to zero costs $O(E^(-C))$ in the normalized integral. Off the arcs put $Phi=0$. The respective scalars are $c_H$ for (27), $s_1$ for (28) and $s_2 sum_(p in D) (log(H+1))/(p log(H_0/p))$ for (29). The change of variable between $j$ and $m$ or $n$ is made before integrating the phase. This proves (19)–(22) by (32)–(33).

= Simultaneous recovery of positive values
Call $x(j)$ a test if it is the cosine transform of a nonnegative symmetric measure on $TT$ of mass at most one. Thus $abs(x)<=1$ and products of tests are tests, by convolution. Write $h_i$ for a guaranteed mass at zero of the measure of $x_i$.

*Lemma 3.* Fix $d$ and $D_0>=1$. For any $d$ tests with $h_i>=exp(-D_0 U_0)$, there is a probability on (7) with (9), supported on
#eq(50)[$ x_i(j)>=c_* h_i quad (1<=i<=d), quad j>=H E^(-B_0) . $]
The positive constants in this statement can be chosen uniformly over the tests. Here and below we assume finiteness of the twin pairs.
#pagebreak()
*Proof.* Choose a large fixed $M$, then a sufficiently large $A$ in (19)–(22). Set $N=ceil(M U_0)$. For integer vectors $r$ with $0<=r_i<=3N$ write
#eq(51)[$ P_r(j)=product_(i=1)^d x_i(j)^(2r_i), quad m(r)=sum_j v_j P_r(j) . $]
All products being integrated have representing mass at most one. Integration of (21) and (22) against their measures gives
#eq(52)[$ sum_j w_j P_r(j)=delta m(r)+O(E^(-A)),
 quad sum_j l_(D,j) P_r(j)=delta_D m(r)+O(E^(-A)) . $]
In addition $sum w_j y(j)>=-O(E^(-A))$ for every test $y$. The convolution measure of $P_r$ has mass at least $product_i h_i^(2r_i)$ at zero. Since $Phi(0)=1$ and $Phi>=0$,
#eq(53)[$ m(r)>=product_i h_i^(2r_i)-O(E^(-A))>=E^(-A_0) $]
for a fixed $A_0>6d(M+1)D_0+1$ and $A>2A_0+10$. We may take $M$ large independently of $A$ because $delta_0$ in (21) is independent of $A$.

For the coordinate vector $e_i$ set $R_i(r)=(m(r+e_i))/(m(r))$ where defined. The representing measure of $x_i^2$ dominates $h_i^2$ times a unit mass at zero. Thus by the same comparison,
#eq(54)[$ 1>=R_i(r)>= h_i^2-O(E^(-A)/m(r))>=h_i^2/2 . $]
Here the difference of the two measures is nonnegative and has total mass at most one. The upper bound follows from $v>=0$. Cauchy's inequality shows that $R_i(r)$ is nondecreasing in $r_i$ along each coordinate line.

#pagebreak()
== Selecting the powers
Let $D_1'=max(2,d)$. Given any small $tau_0>0$, there is an $r$ in $[N,2N]^d$ such that for every $i$
#eq(55)[$ R_i(r+D_1' e_i)<=(1+tau_0) R_i(r) . $]
Indeed, on a coordinate line the sum over $N<=r_i<=2N$ of the corresponding logarithmic increments is at most $D_1'(2D_0 U_0+log 2)$ by telescoping and (54). Summing over the other coordinates and over $i$, the proportion failing any inequality in (55) is less than one for $M$ large enough. Use $N>D_1'+1$.

Give $j$ probability $(v_j P_r(j))/(m(r))$ and denote expectation by $EE_r$. Set $a_i=sqrt(R_i(r))$ and $Z_i=x_i/a_i$. Then $EE_r Z_i^2=1$, and
#eq(56)[$ EE_r (abs(Z_i)-1)^2<=EE_r (Z_i^2-1)^2 <= tau_0,
 quad EE_r abs(Z_i)^(2D_1') <= (1+tau_0)^(D_1') . $]
For the second estimate telescope $(m(r+D_1' e_i))/(m(r))$ using (55). This requires only separate coordinate estimates, even when the tests are dependent.

Let $s_i(j)=1$ for $x_i(j)>0$ and $-1$ otherwise. Replace $Z_i$ by $s_i$ one factor at a time. Equations (56) give
#eq(57)[$ EE_r abs(product_i (1+Z_i)-product_i(1+s_i)) ll_d sqrt(tau_0) . $]
Indeed the changed factor contributes $abs(abs(Z_i)-1)$ and hence costs at most $sqrt(tau_0)$ by Cauchy. The remaining product has bounded second moment by Hölder and the last estimate in (56).
#pagebreak()
The polynomial $P_r product_i(1+Z_i)$ is a positive linear combination of tests with total coefficient at most $product_i(1+1/a_i) ll_d exp(d D_0 U_0)$. Its constant choice in the product contributes $delta m(r)+O(E^(-A))$ against $w$. The other terms have combined contribution at least $-O_d(E^(-A) exp(d D_0 U_0))$. By (53) this error is $o(m(r))$.

As $abs(w_j)<=v_j$, use (57) with sufficiently small $tau_0$ depending only on $d$ and $delta_0$. Since $product_i(1+s_i)$ is $2^d$ times the indicator that all $x_i$ are positive, we obtain
#eq(58)[$ sum_(j:forall i,x_i(j)>0) (w_j)_+ P_r(j) >= c_6 m(r) $]
for some $c_6>0$. By (56) the probability of any $abs(Z_i)<1/2$ is at most $4d tau_0$. Decreasing $tau_0$ at the outset, we may impose (50) with $c_*=1/4$ and keep at least half of (58), by (54).

== Controlling the two prime factors
Normalize the remaining weights $(w_j)_+ P_r(j)$ to probability $lambda_j$. The preceding lower bound and (19) imply
#eq(59)[$ sum_j lambda_j^2 ll L^12 E^(2A_0)/H . $]
Also by (20), (22) and (52), with a uniform constant $C_1$,
#eq(60)[$ sum_(j:exists p in D,p divides j-1) lambda_j
 <=C_1 b_D +O(E^(-A+A_0)) . $]
It is important here that $D$ can depend on the final distribution. For a single large prime the error in (60) could exceed $1/p$.
#pagebreak()
Let $D$ consist of primes with $sum_(j:p divides j-1) lambda_j>C_2/p$. Each $j-1$ has exactly two distinct factors so $b_D<=2/C_2$. By (60) the total probability meeting $D$ is less than $1/4$ for large fixed $C_2$. Remove these positions. Also remove those with $lambda_j>E^(2A_0+2)/H$. Their total probability is $o(1)$ by (59). The surviving probability before renormalization exceeds $1/2$. Renormalizing proves (9) and (50) with $B_0$ sufficiently large. #endproof

= A single measure for every frequency
*Proof of Theorem 1.* Take the two tests from (12)–(14) with $D_0$ large enough, and add a third test depending on an arbitrary probability $lambda$ on $TT$,
#eq(61)[$ y(j)= h+(1-h) integral_TT cos(2pi j theta) dif lambda(theta) . $]
Its measure after symmetrization has mass at least $h$ at zero. Let $calK$ be the compact convex set of probabilities satisfying (7)–(9) and the lower endpoint in Theorem 1, with constants chosen uniformly by Lemma 3 for these three tests. By (50), for every $lambda$ some $pi in calK$ satisfies
#eq(62)[$ sum_j pi_j integral_TT cos(2pi j theta) dif lambda(theta)
 >= -(1-c_*) h/(1-h) >= -h $]
for all sufficiently large $X$.

For any finite list of frequencies, consider the vector of their real transforms as $pi$ varies in $calK$. Its compact convex image meets the orthant with all coordinates at least $-h$. Otherwise strict separation gives a nonzero normal with nonnegative entries, since the orthant extends to positive infinity. Normalizing it to probability contradicts (62). Compactness of $calK$ now gives (10) by the finite intersection property. #endproof

#pagebreak()
= A signed comparison using only composites
We now return to the first moment. This section is unconditional. It uses the original rows (5) in $calR$ and the inputs from [1]. The parameter $j$ will be a gap between windows. We do not prescribe the displacement between the two individual samples inside those windows.

There is a reason for averaging within windows. Every sufficiently large $j$ in (7) is divisible by six. Suppose a nonnegative weight $F(t)$ in a row vanishes unless $u$ is prime. Its support occupies at most two classes modulo six since $b$ is a unit there. Pad the row with at least $H$ zeros to a cyclic length $n$ divisible by six. With $S_F=sum F$ and $pi_j$ as in (10) supported on multiples of six, one has
#eq(63)[$ sum_j pi_j sum_t F(t)F(t+j)
 >= 3 S_F^2/n - h sum_t F(t)^2 . $]
Indeed all six frequencies $k/6$ have multiplier one. Their combined contribution equals $6/n$ times the sum of the six squared class totals. Cauchy gives the claimed factor three. Thus even the comparison $S_F^2/n$ can miss a large local term. Positivity of the transform by itself does not correct this error.

== Integer counts in separated windows
Index rows by $i=(a,b)$ and shift the parameter so $1<=t<=N_i$. Write $u_t,v_t$ for the two labels in that row. Put
#eq(64)[$ D_i=X/(a b), quad K_i=floor(D_i/L^20), quad V=V(w) . $]
Each $D_i>=X^(1/40)/4$. In particular $K_i/H$ tends to infinity uniformly. Take an integer $1<=k<=L^(2/5)$. In each row choose arbitrary integer gaps $0<=j_(i,r)<=H$ for $1<=r<k$. Let $s_(i,1)=0$ and
#eq(65)[$ s_(i,r+1)=s_(i,r)+K_i+j_(i,r) . $]
The same gap $j$ can be used everywhere.
#pagebreak()
For a full window $[t,t+K_i)$ write $B_i(t)$ for the number of its integer positions $l$ for which
#eq(66)[$ u_l,v_l " are both composite", quad
 P^-(u_l v_l)>w, quad mu^2(u_l v_l)=1 . $]
The labels are coprime whenever both are odd, by (5). Let $l_t=log u_t$, $m_t=log v_t$, suppressing the row subscript. Define
#eq(67)[$ M_i(t)=Sg(V l_t-1)(V m_t-1), quad
 R_i(t)= (l_t m_t B_i(t))/(K_i M_i(t)) . $]
The normalizing factor $M_i(t)$ is positive, of order $L^2/ell^3$ by Mertens' theorem. Let $J_i$ be the starting integers for which all $k$ windows are full, namely $1<=t<=N_i-s_(i,k)-K_i+1$. Empty intervals contribute zero.

*Theorem 4.* Uniformly over all these choices,
#eq(68)[$ calD_k=1/k sum_(i in calR) sum_(t in J_i)
 M_i(t) ( product_(r=1)^k R_i(t+s_(i,r))-1 ) , $]
#eq(69)[$ calD_k=T-Sg X+O(X L^(-0.09)) . $]
In particular a last twin pair would force the same negative main term for every one of the gap patterns. For $k>=2$ the product counts tuples from disjoint windows in the same row. Within a row all $k$ chosen positions are distinct, with both labels composite at every position. The only primality restriction on their divisors in (66) concerns small primes. No prime label count occurs in (68).

The error in (69) is absolute on the scale $X$ after division by $k$. A comparison with relative error $o(1)$ in the uncentered product can be too weak, since the sum of the $M_i(t)$ can be much larger than $X$.
#pagebreak()
== The single prime terms on each window
Write $U(n)=ind_(P^-(n)>w)/V$. For $(f,g_1)$ equal to $(P,U),(U,P)$ or $(U,U)$, let $E_i(f,g_1)$ denote the maximum of
#eq(70)[$ abs(1/K_i sum_(t<=l<t+K_i) f(u_l)g_1(v_l)-Sg) $]
over full windows in row $i$, with zero for a row admitting none. For every fixed $A>0$,
#eq(71)[$ sum_i D_i E_i(f,g_1)^2 ll_A X L^(-A) . $]
We explain the maximization since the full-row quantity alone in [1, (10)] would not justify it.

For the two roughness indicators, inclusion and exclusion through $floor(ell)$ primes gives at most two residue classes per prime in the parameter. The normalized truncation and rounding cost, up to logarithmic factors, is
#eq(72)[$ (2 sum_(p<=w)1/p)^(floor(ell)+1)/(floor(ell)+1)!
 + 2^(floor(ell)+1) E_0/K_i, quad E_0=exp(2ell^(5/2)) . $]
It saves every logarithmic power by $sum_(p<=w)1/p=O(log ell)$. The local mean divided by $V^2$ is $Sg+O(1/w)$ from the one forbidden class at two and two at every odd prime.

For $(P,U)$, truncation is the same with one class per prime and a factor $O(L)$ for the prime. A divisor $d<=E_0$ in the roughness expansion imposes $u equiv -2 overline(a)$ modulo $b d$ and even $d$ have zero contribution. Indeed $P(u)$ is supported on odd inputs in this range. We have $(a b,d)=1$ and the prime inputs exceed $b d$. The characters induced from modulus $d$ therefore give the sum on the corresponding class modulo $d$ divided by $ph(b)$. Maximal Bombieri–Vinogradov [4] handles all endpoints of the window simultaneously.

#pagebreak()
The normalization by $K_i$ costs at most $O(L^20)$ more than normalization by $D_i$, which is absorbed by taking the saving in that theorem large. The main term is
#eq(73)[$ b/ph(b) 1/V product_(2<p<=w)(1-1/(p-1))
 =Sg+O(1/w+L/z) . $]
Use an interval in $u$ of length $b K_i$ containing precisely the desired progression points. For the remaining characters the conductor contains a prime factor of $b$, hence exceeds $z$. The bound [1, (42)–(45)] has a maximum over all subintervals before applying the large sieve. More explicitly on $a sm A_1,b sm B_1$, put $N=X/A_1$. For conductor size $R$ the contribution to the mean square on the box, dividing by $A_1 B_1$, is at most
#eq(74)[$ L^40 exp(O(ell^(5/2))) (1/A_1+1/R)(1+R^2/N) . $]
The $L^40$ allows for the two normalizations. To recall the estimate, truncate $tau(b)$ at $exp(ell^(5/2))$ by the first moment before expanding, using the trivial logarithmic bound for (70). Cauchy over $d$ and the conductors dividing $b d$ then costs $exp(O(ell^(5/2)))$. Each conductor occurs for $O(B_1 d/R)$ values of $b$. Character orthogonality in $a$ and the multiplicative large sieve over conductors give $(A_1+R)(N+R^2)N L^(O(1))$ for the squared primitive sums. Dyadic subdivision of the inner interval supplies the maximum at logarithmic cost. This yields (74).

Here $A_1,R gg z$, $R/N ll E_0 X^(-1/40)$ and $R^2/(A_1 N) ll E_0^2 exp(-2L^(3/10))$. Thus (74) saves every logarithmic power. Sum over dyads and reverse the roles for $(U,P)$ to obtain (71).
#pagebreak()
== A uniform upper estimate inside the window
We use only the upper estimate
#eq(75)[$ 0<=A_i(t):=1/K_i sum_(t<=l<t+K_i) P(u_l)P(v_l) ll 1 . $]
Here is a square-weight proof. Write $K=K_i$, $R=K^(1/10)$, and use primes $2<p<=R$ not dividing $a b$. For such a prime the two linear forms have distinct roots by (5), so the forbidden set has density $g_p=2/p$. Put
#eq(76)[$ Y_p(l)=(g_p-ind_(p divides u_l v_l))/(1-g_p), quad h_p=g_p/(1-g_p) . $]
Sum over squarefree $d<=R$ supported on these primes, including one, and set
#eq(77)[$ Z(l)=sum_d product_(p divides d)Y_p(l), quad
 G=sum_d product_(p divides d) h_p . $]
If both labels are prime then $Z(l)=G$, since both exceed $R$. On complete periods each $Y_p$ has mean zero and mean square $h_p$. Thus the complete mean of $Z^2$ is $G$ by the Chinese remainder theorem. Expanding the square on an interval of length $K$ gives
#eq(78)[$ sum_(t<=l<t+K) Z(l)^2=K G + O(R^(2+o(1))) . $]
Indeed each of the $O(R^2)$ pairs of divisors costs at most $R^(o(1))$ in rounding. Expand its local factors as a constant and a multiple of the forbidden indicator. The absolute coefficients and numbers of classes cost at most a fixed constant per prime, and $C^(omega(d))=d^(o(1))$ for fixed $C$.

Restrict the Euler product for $G$ to primes through $R^(1/10)$, temporarily allowing products above $R$. Its value is $gg (log R)^2$ by Mertens' theorem. Omitting the primes of $a b$ costs a bounded factor since their reciprocal sum is $O(L/z)$.
#pagebreak()
With the Euler weights normalized to probability, the mean of $log d$ is at most $sum_(p<=R^(1/10)) 2(log p)/p=(1/5+o(1))log R$. Hence a fixed proportion of the mass has $d<=R$, giving $G gg (log R)^2$. Equations (77)–(78) now give (75) since $log R asymp L$.

== The signed error in one interval
Define
#eq(79)[$ E_i(t)=M_i(t)(R_i(t)-1) . $]
In the definition of $B_i(t)$ first omit the squarefree restriction, denoting the corresponding error by $E_i^0(t)$. Put $e_i$ equal to the sum of the three maxima in (70). Throughout a full window the two logarithms differ from their values at its start by $O(L^(-20))$ because $a b K_i<=X/L^20$. Expand the identity
#eq(80)[$ (log u) ind_(P^-(u)>w,u " composite")=V (log u) U(u)-P(u) $]
at both labels. The right side is exact on the present range. The estimates for the three terms with a factor $U$ imply
#eq(81)[$ E_i^0(t)=A_i(t)-Sg+O(L^2 e_i+L^(-18)) . $]
Indeed their main terms sum to $Sg(V^2 l_t m_t-V l_t-V m_t)=M_i(t)-Sg$. The window count uses the two logarithms at the start, which changes its weighted mean by $O(L^(-19))$.

Squareful exclusions are negligible in the sum over all windows. If an excluded label has a squared prime factor, either $a u$ or $b v$ is divisible by $p^2$ for some $p>w$. This happens for $O(X/w)$ inputs by square counting. The multiplicity at a given input is at most $tau(x)tau(x+2)$ where $x=a u$. Cauchy and divisor moments leave $O(X L^c/sqrt(w))$ entries for an absolute $c$. Each lies in at most $K_i$ full windows of its row and is counted there with weight $O(L^2/K_i)$.

#pagebreak()
The difference $E_i-E_i^0$ is pointwise $O(L^2)$, so the preceding argument also makes the sum of its squares negligible to any logarithmic precision. By (71), (75), (81) and $sum_i D_i ll X L^(3/2)$ we have
#eq(82)[$ sum_i sum_(t " full") abs(E_i(t))^2 ll X L^(3/2) . $]
For each $1<=r<=k$, the starting points $t+s_(i,r)$ with $t in J_i$ cover all but $O(k K_i)$ full starts per row. Apart from $O(k K_i)$ entries at the ends, each position is counted with total weight one in the corresponding average $A_i$. This remains valid for short rows by bounding the entire row trivially. The boundary cost is
#eq(83)[$ ll k L^2 sum_i K_i ll X k L^(-20+2+3/2) . $]
By Cauchy, the sum of the $L^2 e_i$ errors in (81) saves any prescribed logarithmic power by (71). Consequently
#eq(84)[$ sum_i sum_(t in J_i) E_i(t+s_(i,r))
 =sum_i sum_(l=1)^(N_i) (P(u_l)P(v_l)-Sg)+O(X L^(-10)) . $]
The full sum on the right equals $T-Sg X+O(X L^(-0.09))$ by [1, (34)]. Replacing real progression lengths there by $N_i$ costs $O(X^(39/40)L)$ since $a b<=4X^(39/40)$.

== Expansion of the product
We need a pointwise upper bound that remains useful when raised to the power $k$. Ignoring the composite and squarefree conditions gives
#eq(85)[$ B_i(t)/K_i <= V^2 (Sg+O_A(L^(-A))) $]
by the uniform two-indicator calculation (72), for any fixed $A$. It follows that
#eq(86)[$ 0<=R_i(t)<=1+O(ell^(3/2)/L) . $]
In particular the product of any subcollection of the $k$ factors in (68) is bounded by an absolute constant.
#pagebreak()
Write $x_r=R_i(t+s_(i,r))-1$. Taylor's formula for $product_r(1+theta x_r)$ on $0<=theta<=1$ gives
#eq(87)[$ abs(product_r(1+x_r)-1-sum_r x_r)
 ll (sum_r abs(x_r))^2 <= k sum_r x_r^2 . $]
Indeed each term of the second derivative has a remaining product bounded by (86), even if some factors vanish at the endpoint. No pointwise smallness of negative $x_r$ is needed.

Across the entire set of windows in a row at a given start, the logarithms vary by $O(k L^(-20))$. In particular
#eq(88)[$ (M_i(t))/(M_i(t+s_(i,r)))=1+O(k L^(-20)) . $]
After multiplication by $M_i(t)/k$ and summation, the linear terms in (87) thus give $T-Sg X+O(X L^(-0.09))$ by (84). The additional error from (88) is $O(X k L^(-20+3/2))$ by (82) and Cauchy.

Since $M_i(t) asymp L^2/ell^3$, the total contribution of the remainder in (87) is bounded by
#eq(89)[$ ll ell^3/L^2 sum_(r=1)^k sum_i sum_(t in J_i) E_i(t+s_(i,r))^2
 ll X k ell^3/L^(1/2) . $]
This is $O(X L^(-0.09))$ for $k<=L^(2/5)$. This proves (69). #endproof

For example one may take $k=floor(L^(2/5))$ and use the same gap from (7) throughout each row. If a last pair existed, Theorem 1 would force (8) and simultaneously $calD_k=-Sg X+o(X)$ at every gap supporting its measure. In (8) the displacement is exact. In (68) two successive sampled positions differ by a number between $j+1$ and $j+2K_i-1$. This distinction prevents identifying the two correlations.

#pagebreak()
= Where the discrepancy can occur
The following localization limits what can be obtained by choosing many different gaps. Write $a sm A$, $b sm B$ using dyadic left endpoints. Put
#eq(90)[$ s_A=log(X/A^2), quad y_A=exp(s_A/ell^4), quad
 s_B=log(X/B^2), quad y_B=exp(s_B/ell^4) . $]
Both $s_A$ and $s_B$ are at least $L^(3/10)$ eventually by (5), so both new thresholds exceed $w$. A position in (66) is called unmarked if
#eq(91)[$ P^-(u_l)>y_A, quad P^-(v_l)>y_B . $]
Every other position in (66) is marked by at least one proper prime divisor at or below its threshold. We use a single indicator even if many divisors qualify.

Write $B_i^*(t)$ for the count with (91) added. Set
#eq(92)[$ M_i^*(t)=Sg(V(y_A) l_t-1)(V(y_B) m_t-1), quad
 rho_i(t)=(M_i^*(t))/(M_i(t)) . $]
In (68) distinguish the contribution $U_r$ from the unmarked samples and $W_r$ from the marked samples to $R_i(t+s_(i,r))$. Thus at a window start $t'$ these are $l_(t') m_(t')$ times $B_i^*(t')$ or $B_i(t')-B_i^*(t')$, divided by $K_i M_i(t')$. Their model values are $rho_i(t')$ and $1-rho_i(t')$.

Expand the product in (68) as $product_r(U_r+W_r)$ and expand the subtracted one using the model values. Define $calD_(k,m)$ by keeping terms with exactly $m$ unmarked choices in each expansion, with the same prefactor $M_i(t)/k$ and the same summations as in (68). These are signed differences of actual counts and model terms. They satisfy $calD_k=sum_(m=0)^k calD_(k,m)$.
#pagebreak()
*Theorem 5.* With the range and uniformity of Theorem 4,
#eq(93)[$ abs(calD_(k,0))+sum_(m=2)^k abs(calD_(k,m)) ll X L^(-0.09), $]
#eq(94)[$ calD_(k,1)=T-Sg X+O(X L^(-0.09)) . $]
Thus the entire discrepancy at order $X$ is confined to the term with exactly one unmarked position. Both of its composite labels have no factor through their respective thresholds. This statement concerns the signed errors. There can be many actual tuples in the other classes.

== Extending the comparison on a window
Use $U_y(n)=ind_(P^-(n)>y)/V(y)$. We first prove (71) for the three choices
#eq(95)[$ (P,U_(y_B)), quad (U_(y_A),P), quad
 (U_(y_A),U_(y_B)) . $]
The sieve limits now depend on the dyadic box. Omit primes dividing $a b$ in both sieves at a negligible cost. Indeed, for each such prime $p$ the corresponding divisibility condition is either impossible or one class in the parameter. The total proportion affected in a window is $O(L/z+L/K_i)$ before logarithmic factors. The local densities change by a relative $O(L/z)$.

Truncate inclusion and exclusion at $k_0=floor(ell^2)$ distinct primes. On the second label all divisors used, including the first omitted order, are bounded by
#eq(96)[$ E_B=exp(2s_B/ell^2)=X^(o(1)) , $]
and likewise for the first label. The prime reciprocal sums are $O(ell)$. The factorial bound of (72) therefore saves arbitrary powers of $L$ and the rounding loss is $X^(o(1))/K_i$. For two indicators one can truncate the union of forbidden classes, using at most two roots at each prime. The joint local product divided by $V(y_A)V(y_B)$ is $Sg+O(1/min(y_A,y_B)+L/z)$.
#pagebreak()
For $(P,U_(y_B))$ all the moduli $b d$ in (38) of [1] are smaller than the prime labels $u$. In fact $B^2 E_B^2/X=exp(-(1-4/ell^2)s_B)$, and $u>Y$. The characters induced from modulus $d$ use maximal Bombieri–Vinogradov exactly as for (73), since $E_B=X^(o(1))$. We detail the change needed in (74). Losing a factor $E_B$ by counting divisors without their reciprocal weights might now exceed the conductor saving.

Discard $tau(b)>exp(ell^2)$ as in (74). All retained $d$ have $tau(d)<=2^(k_0)$, and every remaining conductor $r$ divides $b d$ and contains a prime factor of $b$. For conductor size $R$ and $N=X/A$, let $Z_r(a)$ be the maximum over subintervals of $[1,3N]$ of the absolute value of
#eq(97)[$ sum_(chi " primitive mod " r)
 overline(chi)(-2 overline(a)) sum_(u in I) P(u) chi(u), $]
with value zero at nonunit $a$. The coefficient of each such sum in the normalized comparison is at most $L^c/(d N)$, by $D_i/K_i ll L^20$ and the bound for $b d/ph(b d)$. Cauchy with weight $1/d$ costs at most
$ sum_(d<=E_B)^"retained" tau(b d)/d <= exp(O(ell^2)) . $
For fixed occurring $r$, summing the second copy of that weight over all choices gives
#eq(98)[$ sum_(b sm B) sum_(d<=E_B,r divides b d) 1/d
 ll (B/R) tau(r) L . $]
Indeed for fixed $d$ the number of eligible multiples of $r/(r,d)$ is at most $2B(r,d)/r$. Sum using $(r,d)<=sum_(e divides r,e divides d)e$. For each occurring $r$ the divisor count is $exp(O(ell^2))$.

#pagebreak()
The bound from [1, (42)–(43)] for $sum_(a sm A,r sm R) Z_r(a)^2$ is $(A+R)(N+R^2)N L^(O(1))$. Hence by (98) the squared mean over the cofactor box costs at most
#eq(99)[$ exp(O(ell^2)) (1/A+1/R)(1+R^2/N) . $]
Here $R<=2B E_B$ and $R gg z$. The terms after expansion are negligible since $A gg z$, $R/N ll X^(-1/40) E_B$ and $R^2/(A N) ll exp(-(1-4/ell^2)s_B)$. This proves (71) with the first pair in (95). Reverse the roles and change the sign of the shift for the second pair. This completes the extension.

== Size of the unmarked component
Write $rho_i^+$ for the supremum of $rho_i(t)$ on full windows, using zero if none exist. Uniformly on those windows, Mertens' theorem gives
#eq(100)[$ ell^8 ll M_i^*(t) ll (L^2 ell^8)/(s_A s_B), quad
 rho_i^+ ll ell^11/(s_A s_B) . $]
In particular $0<rho_i(t)<1$ eventually on full windows. The sharper average estimate is
#eq(101)[$ sum_i D_i rho_i^+ ll X L^(-1/2) ell^13 . $]
Indeed the one-coordinate sum over permitted cofactors satisfies
#eq(102)[$ sum_(a<=2X/Y) (mu^2(a) ind_(P^-(a)>z))/(a log(X/a^2))
 ll L^(-1/4) ell . $]
Up to $X^(2/5)$ use $log(X/a^2)>=L/5$ and the harmonic bound in Section 1. Above that point use partial summation with [1, (27)]. The constant in the harmonic sum cancels. The main term is bounded by $V(z)$ times the integral of $1/(t log(X/t^2))$, which is $O(ell)$ on this range. Bound the denominator at the dyadic left endpoint by monotonicity and apply (102) twice to obtain (101).
#pagebreak()
== Removing all other terms
*Proof of Theorem 5.* At a single full start $t$ put
#eq(103)[$ E_i^*(t)=(l_t m_t B_i^*(t))/K_i-M_i^*(t),
 quad Z_i(t)=A_i(t)-Sg . $]
Equations (80)–(84) apply with the new cutoffs by (95), with the same squareful error bound. In particular
#eq(104)[$ sum_i sum_(t " full") (abs(E_i^*(t)-Z_i(t))+abs(E_i(t)-Z_i(t)))
 ll X L^(-10) . $]
The $O(L^(-18))$ logarithm errors here are summed over $O(X L^(3/2))$ starts. The terms $Z_i(t)$ have an absolute constant bound from (75).

At each position $r$, now writing $t'=t+s_(i,r)$, replace the two actual entries $U_r,W_r$ by
#eq(105)[$ rho_i(t')+(Z_i(t'))/(M_i(t')), quad 1-rho_i(t') . $]
These are nonnegative by (100) and (75), and their sum is $1+O(ell^3/L^2)$. Products of the sums over any subset of positions are bounded, also with any mixture of actual and replaced entries, by (86). Thus telescoping one position at a time bounds the sum of absolute changes over all patterns by a constant times the sum of the two absolute changes at each position. By (104) and (88), after multiplication by $M_i(t)/k$ and summation this costs $O(X L^(-10))$. The pattern with no unmarked entry now agrees exactly with its model.

Next replace the first entry in (105) by $rho_i(t')$. To affect a term with at least two unmarked positions, a change at one position requires another unmarked position among the others. Their total weight is $O(k rho_i^+)$ by summing over that other position, since (100) makes the first entry in (105) at most a constant times $rho_i^+$. All remaining factors sum to bounded products as above.
#pagebreak()
The changed entry costs $O(1/M_i(t'))$. Summing over the $k$ choices of that entry and using (88) gives total error after normalization at most
#eq(106)[$ ll k sum_i D_i rho_i^+ ll X L^(-1/10) ell^13
 ll X L^(-0.09) . $]
This proves (93), including the absolute values. Subtract from (69) to obtain (94). #endproof

== How much can the gaps change?
One can quantify the limitation without the prime estimates in (71). If the start of a full window changes by $d$ with $abs(d)<=k H$ and the new window is full, its count changes by at most $abs(d)$. The variation of the logarithms is $O(abs(d)/D_i)$. By (67) and the size of $M_i$,
#eq(107)[$ abs(R_i(t+d)-R_i(t)) ll ell^3 (abs(d))/K_i . $]
For two specifications of the gaps, corresponding starts differ by at most $k H$. Telescope the product using (86) and (107), and allow $k H$ starts per row for a change of domain. Since $N_i<=D_i+1$, $K_i asymp D_i/L^20$ and $M_i ll L^2/ell^3$, the resulting difference satisfies
#eq(108)[$ abs(calD_k(bold(j))-calD_k(bold(j)')) ll
 k H L^22 abs(calR) ll X^0.999 L^24 . $]
Thus varying the gaps alone cannot move an error of order $X$. This fact holds even if a different list of gaps is selected for each row.

There is a related restriction on coincidences of prime factors. In the actual counts in (68) and (94) one may require all $2k$ sampled labels to be pairwise coprime and coprime to $a b$. The resulting change is $O_A(X L^(-A))$ for every fixed $A$. Here the normalization and the model terms are left unchanged.

#pagebreak()
Indeed select one label pair first. A prime $p>w$ dividing its product excludes at most two classes in the next specified window, since a slope divisible by $p$ leaves the corresponding form nonzero modulo $p$ by (5). Thus the excluded fraction of that window, before the normalization in (67), is $O(L/w+L/K_i)$ by counting the possible factors. The same bound holds for factors shared with $a b$. The normalization costs $O(ell^3)$ per selected window. Use (86) on the remaining positions, sum over pairs of windows and apply $sum_i D_i ll X L^(3/2)$. This proves the assertion.

= The outstanding inequality
The single remaining comparison can be stated without any windows. In each row let $calU_i$ consist of the positions satisfying (66), (91) and $(u_t v_t,a b)=1$. Put
#eq(109)[$ calB_X=sum_i sum_(t=1)^(N_i) M_i^*(t), quad
 calA_X=sum_i sum_(t in calU_i) l_t m_t . $]
The preceding proof gives the unconditional identity
#eq(110)[$ calA_X-calB_X=T-Sg X+O(X L^(-0.09)) . $]
To see this, sum (103)–(104) over full starts. Each interior point occurs $K_i$ times, the logarithms can be moved from the start to the point at total cost $O(X L^(-10))$, and the end losses obey (83). The same removal of common prime factors applies with $k=1$. Finally apply (84) to the sum of $Z_i(t)$.

It would therefore suffice to show for some fixed $eps>0$ on an unbounded sequence of $X$ that
#eq(111)[$ calA_X >= calB_X-(1-eps) Sg X . $]
The right side uses only the given row data and the products in (92). In $calA_X$ the two composite labels have only large prime factors, with the thresholds changing according to the two cofactor sizes. Neither the simultaneous positive correlations nor the estimates on the other patterns prove (111).
#pagebreak()
== Why the one-label estimates stop here
In a fixed window restrict to the positions where the two labels avoid primes through $y_A,y_B$, respectively. Condition also on squarefreeness. On this finite set let $I$ and $J$ indicate that the two labels are prime. The identity
#eq(112)[$ "Cov"(1-I,1-J)="Cov"(I,J) $]
is exact whenever the set is nonempty. Knowing the total eligible count and the two individual prime counts leaves the intersection unspecified. Indeed, for arbitrary subsets of an $n$-element set with sizes $r,s$, every intersection size from $max(0,r+s-n)$ to $min(r,s)$ is attainable by selecting the common elements first.

This elementary freedom does not assert that the integer labels can be reassigned. It locates the missing information. A lower bound in (111) would have to control how factorization on one side of $b v-a u=2$ constrains factorization on the other. Expanding both composite indicators into their prime complements restores the same unknown joint term. The infinitude of twin primes remains unproved here.

#heading(numbering:none)[References]
#set text(size:11.2pt)
\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/bb86249174e12e6706e95bfeccc8ea7e34fbbe58/48-centered-determinants.pdf","Centered prime weights on a determinant of two"). Working paper 48 (2026). Equations (9), (34), (38)–(49) and Sections 7–9.

\[2\] K. Matomäki and J. Merikoski. #href("https://arxiv.org/pdf/2112.11412#page=3","Siegel zeros, twin primes, Goldbach’s conjecture, and primes in short intervals"). Theorem 1.3, arXiv:2112.11412v2 (2022).

\[3\] H. L. Montgomery and R. C. Vaughan. #href("https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf","Multiplicative Number Theory I. Classical Theory"). Chapter 11, Corollary 11.17.

\[4\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

#v(.3em)
#text(fill:rgb("#496075"),size:9.7pt)[Prepared with OpenAI Codex. This working draft has not received independent peer review.]
