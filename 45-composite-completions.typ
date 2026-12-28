#set document(title:"Composite completions of prime grids",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 45 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:19.4pt,weight:"bold")[Composite completions of prime grids]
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
#block(inset:(x:8pt))[#text(size:11.2pt)[*Abstract.* We study grids of distinct shifted products. A dispersion estimate with two arbitrary vertex weights gives a strict gain over the one-entry sieve in [1]. We construct grids with a prescribed set of composite positions. We express both the grid count and the twin count by signed sums over squarefree composite outputs. Even after excluding semiprimes we retain a sufficient criterion at the exact shift. The sign estimate needed for infinitude remains open.]]

= The comparison
Fix $s in {-2,2}$. For $X$ tending to infinity put
#eq(1)[$ L=log X, quad k=ceil((log L)^2), quad w=exp(L^(1/10)),
 quad V=product_(p<=w)(1-1/p), $]
where $p$ denotes a prime. A grid consists of two ordered lists of positive integers $u_1,dots,u_k$ and $v_1,dots,v_k$ with
#eq(2)[$ u_i,v_j>=exp(sqrt(L)), quad X<u_i v_j<=2X . $]
Require the $k^2$ values $u_i v_j+s$ to be distinct. Write $N_s$ for the number of grids with all these values prime. In the count $M_s$, require all except $n=u_1 v_1+s$ to be prime and require $P^-(n)>w$, where $P^-$ denotes the least prime factor and $P^-(1)=infinity$. We call such an $n$ rough. For a weight $F$ let $chevron.l F chevron.r$ denote its sum at $n$ over the grids counted by $M_s$.

In the notation of [1, (3), (71)], write
#eq(3)[$ H=product_(p<=2k)(1-1/p)^(-1), quad
 R_s=L/H (N_s/X^k)^(1/k^2), quad B_s=M_s/(N_s L V). $]

*The direct question.* For the signed composite weight $W_2$ defined on page 24, Theorem 5 gives
$ sum_(X<n<=2X-2)W_2(n) W_2(n+2)=T(X)+O_A(X/L^A) $
for every fixed $A>0$, where $T(X)$ counts twin pairs wholly inside $(X,2X]$. The same $W_2$ replaces the prime indicators at all $k^2$ positions with the error in (74).
#pagebreak()
We use the following results from [1, Theorem 1 and Proposition 10],
#eq(4)[$ R_s>=1-o(1), quad R_s B_s<=1+o(1). $]
The conclusion that there are only finitely many twin primes would force $limi_(X arrow.r infinity) R_s >=7/5$. In particular *a lower bound for $B_s$ above $5/7$ by a fixed margin along an unbounded sequence would suffice for infinitude*. This is a sufficient condition and would imply more than infinitude.

Put $Z=X^(1/4) exp(-2L^(1/5))$. Let $calD$ consist of the rough squarefree integers through $Z$, including one. For squarefree $m$ write
#eq(5)[$ P_m(n)=product_(p divides m)(1-p ind_(p divides n))/(p-1), quad
 J=sum_(m in calD) 1/ph(m), quad A(n)=1/J sum_(m in calD)P_m(n). $]
Expanding the product gives exactly [1, (29)]. On a prime entry $A=1$. Define the weighted count of composite completions by
#eq(6)[$ C_s=chevron.l A^2 chevron.r - N_s . $]
All terms left after subtraction are nonnegative.

*Theorem 1.* There is an absolute $c>0$ such that for either sign,
#eq(7)[$ B_s>=1/4+c-o(1), quad R_s<=4/(1+4c)+o(1),
 quad C_s/N_s >=4c-o(1). $]
The proof gives an explicit but very small $c$. In particular this is a strict improvement on the bounds $B_s>=1/4-o(1)$ and $R_s<=4+o(1)$ of [1]. It does not reach $5/7$.

The gain comes from a second family of divisors just above $Z$. Products of the old and new tests sometimes have modulus larger than the square root. Sections 2–6 prove the estimate and apply it to grids. Section 7 locates the gain. Section 8 gives a limitation of the divisor averages. Sections 9–10 give the signed identities for grids and for pairs.
#pagebreak()
= Dispersion with two free vertex weights
Let $delta=10^(-5)$ and $eps=10^(-8)$. Use $n sm N$ for $N<n<=2N$ and similarly for other variables. In this section $n,m$ are vertices. Assume
#eq(8)[$ N M asymp X, quad exp(sqrt(L))/4<=N<=M, quad
 X^(1/2-2eps)<=Q R<=X^(1/2+2eps). $]
Take $Q>=1/2$, $R>=1/2$ and
#eq(9)[$ exp(sqrt(L)/2)<=N/Q<=X^(5delta). $]
The coefficients $a_q,rho_r$ are supported on odd positive integers and bounded in modulus by $L^C tau(q)^C,L^C tau(r)^C$, respectively, for fixed $C$. Here $tau$ counts divisors. Require $P^-(r)>w$. If $N>=X^(2/5)$ require also
#eq(10)[$ N/Q>=X^delta, quad P^-(r)>=X^(delta/3) . $]

*Lemma 2.* Let $a=plus.minus 2$ and $abs(alpha_n),abs(beta_m)<=1$. Uniformly under these hypotheses the sum
#eq(11)[$ sum_(q sm Q,r sm R) a_q rho_r sum_(n sm N,m sm M) alpha_n beta_m
 (ind_(q r divides m n-a) - 1/r ind_(q divides m n-a)) $]
is $O(X exp(-c_0 L^(1/10)))$ for some $c_0>0$. The modulus in the first indicator is the product even for $q,r$ sharing a prime.

*Proof.* Insert $ind_((n,r)=1)$ in the subtracted term. The cost is negligible since
$ sum_(r sm R,(n,r)>1) abs(rho_r)/r ll L^(O(1)) sum_(p divides n,p>w) 1/p ll L^(O(1))/w . $
Indeed the total absolute mass of the $q$-congruences with unit vertex bounds is $O(X L^(O(1)))$ by divisor moments, summing first over products $m n$. We use the standard fixed-power divisor moment bounds and $tau(j)=X^(o(1))$ on polynomial ranges throughout.

Apply Cauchy's inequality in $q,m$. The cost in the squared bound is $O(Q M L^(O(1)))$. In the resulting nonnegative square extend $q$ to all odd integers in its dyad.
#pagebreak()
== The length used after Cauchy
Choose a nonnegative Schwartz function $Psi>=1$ on $[1,2]$ with compactly supported Fourier transform. One may square the absolute value of the inverse transform of a smooth bump and dilate. We choose it to majorize one on $[0,2]$ and use
#eq(12)[$ T=cases(M & N<X^(2/5), M X^(6eps) & N>=X^(2/5)). $]
Enlarge the sum over $m$ to all integers with weight $Psi(m/T)$. The square still majorizes the original one. It remains to save a factor $exp(-c_1 L^(1/10))$ over $M N^2/Q$ in
#eq(13)[$ sum_(q sm Q,q " odd") sum_(m in ZZ) Psi(m/T)
 abs(sum_(n sm N,r sm R,(n,r)=1) alpha_n rho_r
 (ind_(q r divides m n-a)- 1/r ind_(q divides m n-a)))^2 . $]
In particular the factor outside this square still uses the original length $M$.

The terms with the same $n$ in the two copies cost $O(N T L^(O(1)))$. In fact one may bound the inner sum on $r$ by a fixed divisor power of $abs(m n-a)$ times a logarithmic power, retaining $q divides m n-a$. Summing over such $q$ costs another divisor power. On each enlarged dyad of $abs(m)$ sum by product, using Cauchy on the moments of $tau(abs(m n))$ and $tau(abs(m n-a))$. The rapidly decreasing tails are summable, and $m=0$ is harmless. Relative to our target this costs $O((T/M)(Q/N)L^(O(1)))$, sufficient by (9)–(10).

For $n_1!=n_2$ put $g=(r_1,r_2)$, $r_i=g l_i$. Each term has $(n_i,q r_i)=1$ and $q divides n_1-n_2$. The two full congruences require $q g divides n_1-n_2$. They then have a single simultaneous solution $m_0$ modulo
#eq(14)[$ D=q g l_1 l_2 . $]
This uses $(q r_1,q r_2)=q g$ and holds without assuming $(q,r_1 r_2)=1$.
#pagebreak()
== Cancellation of the main terms
Use $e(t)=exp(2pi i t)$, $e_d(t)=e(t/d)$ and $hat(Psi)(t)=integral_(bb(R)) Psi(u)e(-t u) dif u$. Poisson summation in a residue class modulo $d$ gives
#eq(15)[$ T/d sum_(h in ZZ)hat(Psi)(h T/d)e_d(h m_0) . $]
For the mixed terms the moduli are at most $4 Q R$. They are smaller than $T$ by a power of $X$ in both cases of (12). Only the zero frequency is present there.

After extracting $T hat(Psi)(0)/(q r_1 r_2)$ the combined zero frequency of the four terms is
#eq(16)[$ g ind_(q g divides n_1-n_2)-1, quad q divides n_1-n_2 . $]
In particular the expression vanishes at $g=1$. For $g>1$ there are $O(N^2/(q g))$ ordered distinct pairs surviving the first indicator. This bound also holds when there are none. The corresponding count for the subtracted term is $O(N^2/q)$. Thus the absolute cost is at most
#eq(17)[$ ll T N^2/Q L^(O(1)) sum_(p>=P_0)1/p^2, $]
where $P_0=w$ in the first case of (12) and $P_0=X^(delta/3)$ in the second. To obtain (17), expose any common prime and sum the two divisor-bounded coefficients reciprocally on its multiples. Since $6eps<delta/3$, (17) gives the required saving including the cost of enlargement.

= Reduction of the remaining phase
In the nonzero frequencies only the two full congruences remain. Write
#eq(18)[$ b=(n_1,n_2), quad n_1=b x, quad n_2=b y,
 quad z=q g, quad x-y=z f . $]
Here $(x,y)=1$ and $f!=0$ is a signed integer. We have
#eq(19)[$ b g abs(f) ll N/Q, quad
 0<abs(h) ll (Q R^2)/(g T) ll X^(6delta). $]
For the second estimate use the support of $hat(Psi)$, (8) and (9).

#pagebreak()
== An exact inverse modulo a product
Split $b=b_1 b_2$, putting into $b_1$ every prime power of $b$ supported on a prime dividing $x$. Thus $(b_1,b_2)=(b_1,y)=(b_2,x)=1$. Set
#eq(20)[$ U=b_1 x l_2, quad V_1=b_2 y l_1 . $]
The notation $V_1$ here denotes an integer, distinct from the product $V$ of (1). We have $(U,V_1)=1$. Indeed $(x,y)=(l_1,l_2)=1$ and $(b x,l_1)=(b y,l_2)=1$.

Define integers $j,j'$ from the chosen lift of $m_0$ by
#eq(21)[$ m_0 b x-a=z l_1 j, quad m_0 b y-a=z l_2 j' . $]
Subtracting the two expressions after multiplication by $y,x$ gives
#eq(22)[$ j y l_1=a f +x l_2 j' . $]
An overline below is an inverse for the modulus of its exponential. A factor of modulus one means one. The exact phase is
#eq(23)[$ e_D(h m_0)=e((a h)/(b x D))
 e_U(a h f overline(V_1))
 e_(b_1)(-a h overline(z l_2 V_1))
 e_(b_2)(-a h overline(z l_1 U)) . $]

To verify this, write $m_0/D=a/(b x D)+j/(b_2 U)$. Split the latter fraction modulo one by the Chinese remainder theorem. In the part of denominator $U$, (22) gives
$ j overline(b_2) equiv (a f+x l_2 j') overline(V_1) quad ("mod" U). $
The last summand has denominator $b_1$ after division by $U$, so (21) gives the third factor in (23). In the part of denominator $b_2$ use $j equiv -a overline(z l_1)$ modulo $b_2$. This proves (23), including the case where $x,l_2$ share a prime.

The argument of the first exponential in (23) is $O(1/(N T))$. Dropping it costs $O(X^(o(1)) N^2 R^2/(N T))$ in total. Indeed there are at most $N^2 R^2 X^(o(1))$ choices of $n_1,n_2,r_1,r_2,q$ since $q$ divides a nonzero difference. The factor $T/D$ absorbs the number of frequencies. This error is negligible by (8)–(9).
#pagebreak()
== Separating the remaining variables
Fix $b,g,f,h$, and the split of $b$. Recover $q=(x-y)/(g f)$. Fix residues of $x,y$ modulo $2 b g abs(f)$ and of $l_1,l_2$ modulo $b$. They determine whether $q$ is integral and odd, its class modulo $b$, the prescribed split of $b$, and the two small phases in (23). In particular impose $(q,b)=1$ and $(b,l_1 l_2)=1$ here. The latter is needed even after requiring $(U,V_1)=1$. The number of residue choices is $O(X^(20delta))$ by (19).

The conditions $(b x,g)=(b y,g)=1$ can be kept in separate coefficients. The conditions involving the two pairs $(x,l_2)$ and $(y,l_1)$ that are still needed are exactly the coprimalities in $(U,V_1)=1$. This last condition implies $(q,x y)=1$ when $x-y=q g f$. No constraint $(q,l_1 l_2)=1$ is needed. It is essential here that (13) uses the literal product modulus and that the original $a_q$ no longer occurs.

The dyadic cutoff on $q$ is an interval condition on $x-y$. Its discrete Fourier expansion on a cyclic group of size greater than $10(1+N)$ has coefficient norm $O(L)$, by the geometric sum bound. This separates $x$ from $y$. After removing $T g/(Q R^2)$, the smooth factor
#eq(24)[$ T/D hat(Psi)(h T/D) $]
has uniformly bounded derivatives of each fixed order in $q/Q, g l_1/R, g l_2/R$ on their dyads. Indeed $D=q g l_1 l_2$, and $hat(Psi)$ is smooth with compact support. Insert fixed smooth cutoffs equal to one on the dyads and Fourier-expand in these three normalized variables. The total absolute coefficient mass is bounded uniformly by integration by parts. A linear phase in $q/Q$ separates by (18).

Thus apart from the factor just removed and a logarithmic loss, the sums to estimate have the form
#eq(25)[$ sum_((U,V_1)=1) c_U d_(V_1) e_U(a h f overline(V_1)) . $]
The original factors group into $alpha_(b x) overline(rho_(g l_2))$ on the $U$ side and $overline(alpha_(b y)) rho_(g l_1)$ on the other. Here $rho_r$ denotes the coefficient in (11). Each integer has divisor-bounded representation multiplicity.
#pagebreak()
== The bilinear estimate
Write $U_0,V_0$ for the two lengths in (25). Thus
#eq(26)[$ U_0 asymp (N R)/(b_2 g), quad V_0 asymp (N R)/(b_1 g), quad
 Q R ll U_0,V_0 ll X^(1/2+6delta). $]
For the lower bounds use $b g ll N/Q$. The coefficients in (25) are at most $X^(o(1))$ and $0<abs(a h f) ll X^(11delta)$.

Use Bettin and Chandee [2, Theorem 1] with one numerator. On dyads, for a nonzero integer $t$, the bound for (25) with $t$ in place of $a h f$ is
#eq(27)[$ ll X^(o(1)) (U_0 V_0)^(1/2)
 (1+abs(t)/(U_0 V_0))^(1/2) $]
$ times ((U_0 V_0)^(7/20)(U_0+V_0)^(1/4)
 +(U_0 V_0)^(3/8)(U_0+V_0)^(1/8)) . $
Here $X^(o(1))$ allows arbitrarily small fixed power losses. Use a bounded subdivision into dyads if needed. At the lengths (26) the first term has exponent at most $(1/2+6delta)(1+7/10+1/4)<0.976$. The second is smaller.

There are $X^(5delta+o(1))$ choices of $b,g,f$ jointly by (19), and $O(X^(6delta))$ choices of $h$. The split of $b$ costs $X^(o(1))$. Allow another $X^(5delta)$ for $g$ in the factor of (24) and $X^(20delta)$ for the residues. The total divided by $M N^2/Q$ is at most
#eq(28)[$ ll T/M dot X^(0.976+36delta+o(1))/(N R)^2 . $]
Since $N R>=Q R>=X^(1/2-2eps)$ and $T/M<=X^(6eps)$, this saves a power. Together with the diagonal and zero frequencies this proves Lemma 2. #endproof

The purpose of enlarging $T$ was to remove the mixed frequencies exactly. The larger scale was used only when the primes dividing $r$ were large enough to absorb its cost in (17).
#pagebreak()
= Two families of divisor tests
Choose $j_0=50000$ disjoint open intervals $(a_i,b_i)$ in $(delta/3,2delta/3)$ such that
#eq(29)[$ 1/4+eps/3 < sum_i a_i < sum_i b_i < 1/4+eps/2. $]
To obtain them, choose distinct centers close to $(1/4+5eps/12)/j_0$ with this mean, and shrink the intervals about them. The number of intervals and all endpoints are fixed before $X$ tends to infinity. In this section $b_i$ is an endpoint.

Write $I_i$ for the primes with $log p/L in (a_i,b_i)$. Put
#eq(30)[$ Z_0=X^(eps/10), quad calD_0={l<=Z_0: mu^2(l)=1, P^-(l)>w}, $]
$ calT={l product_(i=1)^(j_0) p_i: l in calD_0, p_i in I_i}. $
The representation is unique and every element of $calT$ exceeds $Z$. Define
#eq(31)[$ J_0=sum_(m in calD_0) 1/ph(m), quad H_i=sum_(p in I_i) 1/(p-1),
 quad K=sum_(m in calT) 1/ph(m)=J_0 product_i H_i . $]
In particular, setting $h_i=log(b_i/a_i)$,
#eq(32)[$ J sim 1/4 L V, quad J_0 sim eps/10 L V, quad
 K/(L V) arrow.r c:=eps/10 product_i h_i>0 . $]

For the first two estimates use the rough harmonic sum up to $Z$ and $Z_0$. Here are details. For either endpoint $Y$ the sum is bounded below by $V log Y$ by splitting off the factors at most $w$. For an upper bound discard the initial interval up to $exp(L^(1/2))$ at cost $O(L^(1/2))$. Above this point the number of rough integers through $t$ equals $t V+O_A(t L^(-A))$ by Bonferroni at adjacent orders near $L^(1/10)$, as in [1, (51)]. Partial summation gives the desired upper bound. Replacing the harmonic sum by the squarefree totient sum changes it by $O(L^2/w)$ by square counting and the bound $m/ph(m)=1+O(L/w)$. Finally $H_i arrow.r h_i$ by Mertens' theorem.

#pagebreak()
== Orthogonality and the second test
Use the independent model in which each prime $p>w$ divides the input with probability $1/p$. We use $EE_0$ only for functions of finitely many such events. In particular $EE_0 ind_(d divides n)=1/d$ for rough squarefree $d$. The local functions in (5) obey
#eq(33)[$ EE_0 P_m P_l=ind_(m=l)/ph(m). $]
Indeed $P_p$ has mean zero and second moment $1/(p-1)$. Define
#eq(34)[$ B(n)=1/K sum_(m in calT) P_m(n), quad
 Z_i(n)=1/H_i sum_(p in I_i)P_p(n) . $]
If $A_0$ is the analogue of $A$ using $calD_0$ and $J_0$, then $B=A_0 product_i Z_i$. Both $A$ and $B$ equal one on primes in the range of the entries. By (33),
#eq(35)[$ EE_0 A^2=1/J, quad EE_0 A B=0, quad EE_0 B^2=1/K . $]

We also need a class of tests with the same set of prime intervals. Let $W$ be an arbitrary real linear combination of divisibility indicators of rough squarefree integers up to $Z_0$. Require its coefficients to be bounded by $L^C$ times a fixed power of the divisor function. For $S subset.eq {1,dots,j_0}$ put
#eq(36)[$ B_S(W)=W product_(i in S) Z_i. $]
If $W$ takes value one on large primes, then
#eq(37)[$ EE_0 A B_S(W)=cases(1/J & S " proper", 0 & S " full"). $]
To see this, expand $W$ in the $P_l$ with $l in calD_0$, using
$ ind_(p divides n)=(1-(p-1)P_p(n))/p . $
All indices of the resulting expansion lie in $calD$ for a proper subset, by (29) and the loss of at least $delta/3$ in the exponent. In that case pairing with $A$ gives the value at a prime divided by $J$. For the full subset all indices are outside $calD$.
#pagebreak()
= Transfer to the integer product
We prove the following for any one of the expressions
#eq(38)[$ A^2, quad A B_S(W), quad B_S(W) B_(S')(W') , $]
or for a divisor sum on rough squarefree moduli through $Z^2$, with the same coefficient bounds. We allow either choice of the two small weights and either subset.

Write $U(n)=ind_(P^-(n)>w)$ and use the boxes (8) for $n,m$, with the same lower bound on $N$. If $F$ is an expression as above, then
#eq(39)[$ sum_(n sm N,m sm M) alpha_n beta_m U(n m-a)
 (F(n m-a)-EE_0 F) ll X exp(-c_2 L^(1/10)). $]
This holds for arbitrary complex vertex weights of modulus at most one and $a=plus.minus 2$. Constants can depend on fixed interval choices and coefficient bounds.

== Removing the small primes
Only odd vertices contribute. For a square of a real linear combination of $A$ and the functions (36), use upper and lower Bonferroni truncations on the odd primes through $w$, with adjacent orders near $L^(1/10)$. Use nonnegative vertex weights first. All small divisors $e$ are bounded by
#eq(40)[$ E=exp(2 L^(1/5)). $]
Write the test as $sum_d c_d ind_(d divides n)$ on rough squarefree divisors. In expanding products use the least common multiple. All coefficients are bounded by $L^C tau(d)^C$ for a possibly larger fixed $C$. For $A$ and $A_0$ this follows from [1, (29)]. The coefficients of $Z_i$ are a constant term one and the divisibility coefficients $-p/(H_i(p-1))$ on $I_i$. There are only a fixed number of choices of subsets and the number of ways of assigning the factors of a least common multiple is divisor-bounded.

For either truncation it suffices to center every divisibility test as
#eq(41)[$ ind_(e d divides n m-a)-1/d ind_(e divides n m-a) . $]
Indeed the sum of $abs(c_d)/d$ is polynomial in $L$, and the two small-prime truncations differ in total by $O(X exp(-c_3 L^(1/10)))$ by [1, (34)].
#pagebreak()
The same Bonferroni argument applies to individual nonnegative divisor sums. A signed divisor sum can be split by the signs of its coefficients, and products of two tests can be treated by polarization of squares. After the comparison for nonnegative vertex weights, split real and imaginary parts to obtain the complex version.

== The range of the ordinary large sieve
For $d<=X^(1/2)exp(-4L^(1/5))$, equation (41) gives the required error by [1, (33)–(37)]. In detail, group the additive characters for the congruence by reduced denominator. The portion with denominator dividing $e$ is exactly the subtracted term, apart from nonunits of $n$ modulo $d$. Their cost is $O(X L^(O(1))/w)$, as in the first paragraph of Lemma 2.

Every remaining denominator exceeds $w$. On a denominator dyad of size $D_1$, orthogonality in the numerator of the inverse phases in $n$, followed by the additive large sieve in $m$, bounds the relative error by
#eq(42)[$ ll L^(O(1)) sqrt(1/D_1+1/N+D_1/M+D_1^2/X). $]
This calculation allows nonsquarefree rough $d$ in (41) as well. The modulus determines $d,e$ uniquely, and submultiplicativity gives
$ sum_(m<=X,r divides m) tau(m)^C/m ll tau(r)^C L^(O(1))/r . $
Thus [1, (35)–(36)] costs only fixed logarithmic powers. This covers $A^2$ and the extra sums after (38). The model in (39) still uses squarefree divisors.

== Identifying the large products
For $A B_S(W)$ only the full $S$ can require more. Expand $A W$ first, with resulting modulus $b<=Z Z_0$. In each designated interval choose either the constant term or one prime from $Z_i$. A missed slot, or a chosen prime already dividing $b$, reduces the exponent of the least common multiple by at least $delta/3$ compared with the crude upper exponent $1/2+3eps/5$. The original terms with these overlaps belong in (42). They have not been discarded.

Even with every slot present, $b<X^(1/4-eps)$ gives an exponent below $1/2-eps/2$. We may therefore restrict $b$ to the complementary range.
#pagebreak()
For $B_S(W) B_(S')(W')$ the residual modulus comes from $W W'$ and satisfies $b<=Z_0^2$. A missing slot on either side or a repeated prime again puts the term in (42). The upper exponent before this loss is $1/2+6eps/5$. The large part can be written using separate coefficients on $b$ and the products of two distinct primes from each interval $I_i$. Treat the pair in each interval as one factor. There is no overlap with $b$ since $Z_0<X^(delta/3)$.

In the mixed case $A B_S(W)$ extend the large part to full products
$ d=b product_i p_i $
even when a selected $p_i$ divides $b$. These extra product terms require $p_i^2 divides m n-a$. There are $O(X^(1-delta/3))$ possible output integers with such square divisibility, by summing over primes. The representation counts, including the small divisor, cost $X^(o(1))$. The extra subtracted terms in (41) cost $O(X^(1-delta/3+o(1)))$ as well, since the reciprocal product sum has the factor
$ sum_(p>X^(delta/3)) 1/p^2 . $
Here for fixed $e$ the congruence count is $O(X/e+N)$, and the sum over $e$ costs $X^(o(1))$. This extension of the product and the earlier treatment of the actual least common multiple are distinct steps.

== Allocating factors to the two moduli
Split $b$ into dyads clipped to its range. Denote the designated factors by $d_i$, either single primes or the paired products just described. Each has upper endpoint below $X^(2delta)$ and the ratio of the upper to lower products of all these intervals is at most $X^(eps/3)$. The coefficients are independent between the factors.

Set $H_0=N X^(-2delta)$. If $H_0>=1$ put $b$ into $q_0$ when its upper endpoint fits below $H_0$. Otherwise put $b$ into $r$. Fill $q_0$ with the longest initial segment of designated factors whose combined upper endpoint with its existing factor fits below $H_0$. For $H_0<1$ simply use $q_0=1$. All remaining factors go in $r$.
#pagebreak()
The supply of factors cannot run out. With $b$ included their total product exceeds $H_0$ by (29). With $b$ excluded in the mixed case, even the minimum designated product exceeds $Z Z_0$, an upper bound on the clipped $b$ range. In the paired case the designated factors alone exceed $X^(1/2)$. Thus for $H_0>=1$ the attained product $q_0$ lies between $H_0 X^(-2delta-eps)$ and $H_0$, for large $X$.

Put the small divisor into $q=e q_0$. After splitting $q,r$ into dyads (including $Q=1/2$ for the integer one), this gives
#eq(43)[$ X^(1/2-2eps)<=Q R<=X^(1/2+2eps), quad
 exp(sqrt(L)/2)<=N/Q<=X^(5delta). $]
This follows from the lower cutoff on $b$ in the mixed case and the bound (40), allowing constant factors for dyads. If $N>=X^(2/5)$ the residual $b$ always fits in $q_0$. Thus $r$ contains only designated primes and $N/Q>=X^(2delta-o(1))$, as required in (10).

The coefficients on $q$ and $r$ are separate and divisor-bounded up to logarithmic powers. The use of literal products allows us to keep them separate, even when they have a common factor. Write the centering in (41) as
#eq(44)[$ ind_(q r divides m n-a)-1/r ind_(q divides m n-a) $]
$ + 1/r (ind_(e q_0 divides m n-a)-1/q_0 ind_(e divides m n-a)). $
The first line is covered by Lemma 2. For the second use (42) with divisor $q_0$, summing the coefficients on $r$ reciprocally. Its modulus is safely within range because $q_0<=max(1,H_0)$. The weighted sum on $q_0$ remains independent of the small-prime sieve coefficient if we undo the final dyadic subdivisions before treating this second line.

The number of dyads is bounded by a fixed power of $L$, and all savings absorb this cost. This proves (39). #endproof

#pagebreak()
= Completion counts at one position
Fix any one position. Put arbitrary conditions, given by indicators depending separately on the entry at each position, on all the others. Keep (2) and the distinctness of all outputs. Write $M$ for the count with the selected entry rough, $N$ for the count with it prime, and $chevron.l F chevron.r$ for the sum of $F$ on that entry over the $M$ grids. The letters $M,N$ no longer denote lengths. For all expressions in (38) and the additional low divisor sums of Section 5, we have
#eq(45)[$ chevron.l F chevron.r = M EE_0 F+O(calE), quad
 calE=X^k exp(-c_4 L^(1/10)). $]
Here $c_4>0$ may be reduced a fixed number of times. Crucially the error is absolute even if the other restrictions select very few grids.

Fix the other $2k-2$ vertices. They form a complete smaller grid. All row variables are within a factor of two and likewise all column variables. Group by the dyads of the two minima in the smaller grid, as in [1, Section 7]. This gives $O(L)$ choices of rectangles and at most $L C^k X^(k-1)$ choices of the fixed vertices. The two free vertex ranges have complementary sizes bounded below as in (8), using the lower cutoff of (2) and subdividing into dyads. The other entry restrictions separate into one weight per free vertex.

For fixed first vertex, the remaining mask on the second is an interval, possibly empty, with at most $O(k^4)$ points removed by output collisions. Each equality between two products either is independent of the second vertex or fixes it, since repeated vertices can already be excluded. Expand this mask on a cyclic group of size $ceil(10X)$. The sum over frequencies of the maximum absolute Fourier coefficient over the first vertex is $O(L+k^4)$ by the interval estimate of [1, (76)]. This additional cost and the box count are absorbed by the saving in (39), proving (45).

For later use note from (3)–(4) that
#eq(46)[$ calE=o(c_5^(k^2) N_s L^(-A_1)) $]
for every fixed $0<c_5<=1$ and $A_1>0$, since $k^2 log L=o(L^(1/10))$.
#pagebreak()
== Proof of Theorem 1
The square
#eq(47)[$ calP(n)=((J A(n)+K B(n))/(J+K))^2 $]
equals one at a prime entry. From (35) and (45),
#eq(48)[$ N <= chevron.l calP chevron.r=M/(J+K)+O(calE) . $]
With all other positions prime, $N=N_s$ and $M=M_s$. Dividing (48) and using (32), (46) gives the asserted lower bound on $B_s$. The upper bound on $R_s$ follows from (4). Finally (35) and (45) give
#eq(49)[$ C_s=M_s/J-N_s+O(calE) >= K/J N_s-O(calE) . $]
Here $K/J arrow.r 4c$, completing the proof. #endproof

The same upper and lower root comparisons hold for [1, Theorem 9] after deleting any $o(X/L^2)$ prime outputs. Use the surviving-prime indicator at the other positions, the nonnegative square for the remaining entry, and the lower bound in [1, (68)] to absorb (45). The analogue of (49) then includes the weight of any deleted primes at the free position.

== How much mass is available
For any family $calF$ of rough squarefree integers with all pairwise least common multiples at most $X^(beta+o(1))$ uniformly, where $0<beta<=1$, one has
#eq(50)[$ sum_(m in calF) 1/ph(m) <= (beta/2+o(1)) L V . $]
Indeed each member itself has the same upper bound on its size, using the pair with itself. Two members above $X^(beta/2+eta)$ share a divisor above $X^eta$, for fixed $eta>0$ and large $X$. The square of their total reciprocal mass is at most
$ O(L^2 sum_(d>X^eta) d^(-2)) . $
Also $m/ph(m)=1+o(1)$ uniformly on the support. For smaller members apply the proof of (32) at $X^(beta/2+eta)$ and then let $eta$ decrease to zero.
#pagebreak()
The largest lower bound delivered by optimizing a normalized square in the span of such $P_m$, using only the independent second moments (33), is at most $1/2+o(1)$ for $B_s$. Here we normalize at a prime coprime to every index, as holds throughout for indices below $X/2$. The value there of $sum c_m P_m$ is $sum c_m/ph(m)$ and its mean square is $sum abs(c_m)^2/ph(m)$ for real coefficients. Cauchy gives exactly the reciprocal-mass optimization (50). This explains why simply seeking a longer list of the same tests does not supply $5/7$.

= The sign of the composite contribution
We now locate genuine entries carrying part of the extra mass. For a set $S$ of grid positions require at each of those positions a squarefree value $n$ satisfying
#eq(51)[$ P^-(n)>X^sigma, quad A(n)<0, quad
 "each" I_i "contains a prime divisor of" n . $]
Require primes everywhere else. Let $N_S$ denote the resulting count, keeping (2) and distinctness.

*Theorem 3.* For some fixed $sigma>0$ and $0<kappa<1$, uniformly over all subsets of positions,
#eq(52)[$ N_S >= (1-o(1)) kappa^abs(S) N_s . $]
Every designated entry has at least $j_0+2$ distinct prime factors for large $X$. The side length $k$ grows as in (1). The statement counts separate realizations of the different patterns. It does not assert that the other numerical entries can all be held fixed.

== A nonnegative small-divisor test
We construct a nonnegative $W$ as permitted in (36), with $W=1$ at primes and
#eq(53)[$ EE_0 W^2 ll 1/(L V) . $]
Put $t=eps/100$ and divide the primes between $w$ and $X^t$ into bands
$ calP_j=(X^(t/2^(j+1)),X^(t/2^j)] inter (w,infinity), quad j>=0 . $
Use only nonempty bands. In each take the even Bonferroni sum $W_j(n)$ on primes in that band dividing $n$, through order $2j+2$, and set $W=product_j W_j$. The divisors appearing in $W$ have exponent at most $sum_(j>=0)(2j+2)t/2^j=8t<eps/10$. Each coefficient has modulus at most one by disjointness.
#pagebreak()
The reciprocal prime mass in each band is at most an absolute constant $C$ by Mertens' theorem. The independent probability $p_j$ of no hit in that band is bounded below by an absolute positive constant. With $m$ hits, the even truncation equals one at zero, is zero for $1<=m<=2j+2$, and otherwise is nonnegative and at most $2^m$. Thus
#eq(54)[$ EE_0 W_j^2 <= p_j+sum_(m>2j+2)(4C)^m/(m!). $]
The relative errors are summable in $j$. Multiplication by independence gives (53), since $product_j p_j ll_t 1/(L V)$.

== A forced negative sign
Write
#eq(55)[$ F_0(n)= W(n) product_(i=1)^(j_0) (1-Z_i(n)) . $]
Each factor is nonnegative, because
$ 1-Z_i(n)=1/H_i sum_(p in I_i,p divides n) p/(p-1) . $
In particular this weight vanishes unless every slot is occupied. Expanding and applying (37) to all proper subsets, with the even number $j_0$ of slots, gives
#eq(56)[$ EE_0 A F_0 = -1/J, quad
 EE_0 F_0^2 = EE_0 W^2 product_i (1+1/H_i) <= C_0/J . $]
Here $C_0>0$ is fixed and (45) applies to both products by (36)–(38). In the first identity the full subset contributes zero, whereas the proper-subset signs sum to $-1$.

For every real $x$ and $y>=0$ one has
$ x^2 ind_(x<0,y>0) >= -2u x y-u^2 y^2 quad (u>0). $
Take $x=A$, $y=F_0$, $u=1/C_0$. The two moments in (56) imply, in the notation of (45),
#eq(57)[$ chevron.l A^2 ind_(A<0,F_0>0) chevron.r
 >= M/(C_0 J)-O(calE) . $]
Without a further argument this is a bound on a weighted count. We next bound the weight on individual surviving inputs.

#pagebreak()
== Discarding entries with a small factor
Fix $0<sigma<1/16$ and let $Z'=X^(1/4-sigma)$. Use $A',J'$ for the analogues of $A,J$ with this cutoff. For large $X$, $Z'<Z$. By orthogonality and (45),
#eq(58)[$ chevron.l (A-A')^2 chevron.r =
 M(1/J'-1/J)+O(calE)
 = (O(sigma)+o(1)) M/J+O(calE). $]
In the second equality the implicit coefficient of $sigma$ is absolute.

Condition on $p divides n$ in the independent model, for $w<p<=X^sigma$. In $J'A'$ the terms for $m$ and $p m$ cancel whenever $p$ does not divide $m$ and both indices are present. Indeed $P_p(n)=-1$ in that event. Thus
#eq(59)[$ EE_0 ind_(p divides n) (A')^2=
 1/(p (J')^2) sum_(Z'/p<m<=Z', (m,p)=1)^* 1/ph(m), $]
where the star restricts to rough squarefree integers. The inner sum is at most $V log p+O(L^(1/2))$ uniformly, by the harmonic sum proof of (32), since $Z'/p>=X^(1/8)$.

Sum over $p$ before using (45). The combined divisors have size at most $X^sigma (Z')^2=X^(1/2-sigma)$, and the summed coefficients are divisor-bounded up to logarithmic powers, since the exposed prime divides the modulus. Using $sum_(p<=X^sigma)(log p)/p ll sigma L$ and $L^(1/2)log L=o(J)$ gives
#eq(60)[$ chevron.l (A')^2 sum_(w<p<=X^sigma) ind_(p divides n) chevron.r
 <= (O(sigma)+o(1)) M/J+O(calE). $]
In (58)–(60), first choose $sigma$ and then let $X$ tend to infinity. The constants in the absolute errors may depend on $sigma$.

The inequality $A^2<=2(A-A')^2+2(A')^2$ and (58)–(60) bound the cost of deleting the entries with a factor through $X^sigma$ in (57). Choose $sigma$ so small that the retained weight is at least $M/(2C_0 J)-O(calE)$.
#pagebreak()
== Passing to actual counts
For the retained entries, $abs(A)<=2^(2/sigma)$ by the divisor expansion in [1, (29)], since an entry has at most $2/sigma$ prime factors with multiplicity. The nonsquarefree ones cost $O(calE)$ after decreasing $c_4$ if necessary. Indeed the number of possible integers with some $p^2$ dividing them for $p>X^sigma$ is $O(X^(1-sigma))$. Each shifted product has at most $X^(o(1))$ representations by two vertices, and the other $2k-2$ vertices have at most $L C^k X^(k-1)$ choices.

We have thus obtained a fixed $c_6>0$ for which the number with (51) at the free position is at least
#eq(61)[$ c_6 M/J-O(calE) >= kappa N-O(calE), $]
using (48) with some fixed $0<kappa<1$. This comparison is uniform in the other indicators. In particular it applies when they are already some mixture of (51) and primality. Starting from the all-prime count, impose one new condition at a time. For any prescribed $S$ this gives
#eq(62)[$ N_S>= kappa^abs(S) N_s-O(calE/(1-kappa)). $]
Now (46) gives (52), even for $abs(S)=k^2$.

To check the number of factors, choose a prime from each slot and denote their product by $Pi_0$. The remaining cofactor exceeds one by size. If it is a single prime it exceeds $X^(7/10)$ and cannot divide any index of $A$. Every proper divisor $d$ of $Pi_0$ satisfies $Z/d>=X^(delta/4)$. Its coefficient in $A$ is
#eq(63)[$ (mu(d)d)/(J ph(d)) sum_(l<=Z/d,(l,d)=1)^* 1/ph(l)
 =mu(d)(1-log d/log Z)+o(1) . $]
This uses the proof of (32) uniformly above the indicated lower limit, with any excluded prime of $d$ costing $O(L/X^(delta/3))$. The number of subsets is fixed. The complete alternating sum of this linear function is zero, and the one missing divisor $Pi_0$ has positive Möbius sign. Hence $A(n)=log Pi_0/log Z-1+o(1)>0$ by (29), a contradiction. This proves Theorem 3. #endproof
#pagebreak()
= What the divisor moments leave undetermined
The following comparison uses actual shifted products from (2), with a different measure. It addresses only deductions based on positivity and single-entry divisor moments. We make no assumption that this auxiliary measure can be realized by requiring the other entries of a grid to be prime.

Set $U=exp(sqrt(L))$. Use the pairs $u,v$ with $u$ prime in $(U,2U]$ and $X<u v<=2X$. Write $n=u v+s$ and $lambda(n)=(-1)^(Omega(n))$. For $0<=beta<=1$ weight each pair by
#eq(64)[$ ind_(P^-(n)>w)(1-beta lambda(n)). $]
Here $v>X/(2U)>U$ for large $X$. Normalize to a probability $Prob_beta$. For fixed $0<eta<1$, uniformly for rough $d<=X^(1-eta)$, we claim
#eq(65)[$ Prob_beta(d divides n)=1/d + O_eta(e^(-c_eta sqrt(L))/d),
 quad Prob_beta(n in PP) sim (1+beta)/(L V). $]
The divisor $d$ need not be squarefree. The prime assertion has relative error $o(1)$.

*Proof.* Use adjacent Bonferroni orders near $sqrt(L)$ for all primes through $w$. The small divisors $e$ are at most $exp(2L^(3/5))$. If $u divides d$ there is no solution. Otherwise $n=d e m$ requires $m equiv s overline(d e)$ modulo $u$. The ordinary count, summed over the row primes, is
#eq(66)[$ X/(d e) sum_(U<u<=2U,u in PP,(u,d)=1) 1/u + O(U). $]
The omitted row primes have reciprocal sum $O(L/U)$. All rounding errors together cost $X^(o(1))$. At the first omitted order the sum of reciprocals of $e$ is $O(exp(-c sqrt(L) log L))$ by the factorial bound. This controls the truncation error even with the weight (64), which is between zero and two.
#pagebreak()
== An estimate on the row primes
For $X^(eta/2)<=T<=2X$ we prove
#eq(67)[$ sum_(u sm U,u in PP) max_((a,u)=1)
 abs(sum_(m sm T,m equiv a " mod " u) lambda(m)) ll_eta T e^(-c_eta sqrt(L)). $]
We can decrease $c_eta>0$ from line to line. The principal characters contribute $O_eta(T exp(-c_eta sqrt(L))+T/U)$. Indeed use
$ lambda(m)=sum_(j^2 divides m)mu(m/j^2) $
and the classical prime number theorem for Möbius with error $O(t exp(-c sqrt(log t)))$ [3]. Removing multiples of $u$ costs $O(T/u)$ before division by $ph(u)$.

For the other characters take absolute values after character orthogonality. The tail $j>T^(1/8)$ costs $O(U T^(7/8))$. For a smaller $j$ write $Y=T/j^2$, $h=Y^(1/4)$ and $mu_1=mu ind_([1,h])$, $mu_2=mu-mu_1$. For Dirichlet convolution one has
#eq(68)[$ mu=2mu_1-mu_1 ast mu_1 ast bold(1)+mu_2 ast mu_2 ast bold(1) . $]
Here $bold(1)$ is the constant one function. Expand the last term and use $mu ast bold(1)$ equal to the identity. The first term vanishes on $(Y,2Y]$. In the second, complete periods on the last variable give $O(U^2 Y^(1/2))$ after summing all the character bounds with weight $1/ph(u)$.

Group the last convolution into $mu_2$ and $mu_2 ast bold(1)$. On dyads of lengths $A_1,A_2$ their coefficients are divisor-bounded, $A_i>=Y^(1/4)/2$ and $A_1 A_2 asymp Y$. Separate the product interval by truncated Perron inversion at half-integers, with real part $1/L$ and height $X^5$. The coefficient integral costs $O(L)$ and the truncation error per product is $O(X^(-4))$ since the product stays at distance at least $1/2$ from the endpoints.
#pagebreak()
All nonprincipal characters here are primitive. Cauchy's inequality and the multiplicative large sieve [4] bound each separated sum, after summing characters and row primes, by
#eq(69)[$ ll L^(O(1))/U sqrt((A_1+U^2)(A_2+U^2) A_1 A_2)
 ll_eta Y L^(O(1))/U . $]
Indeed $A_i gg T^(3/16)$, and the twists from the integral are bounded. Sum over dyads and $j$, using $sum_j j^(-2)<infinity$. Both $U^2 sqrt(T) L$ and $T L^(O(1))/U$ meet (67).

In (66), $T=X/(d e)>=X^(eta/2)$, so complete multiplicativity permits (67) for every $e$. Endpoint shifts of at most two cost $O(U)$ per $e$. Using $sum_e 1/e ll log w$ gives total weighted mass for $d$ equal to
#eq(70)[$ (X V)/d sum_(u sm U,u in PP) 1/u + O_eta(X/d e^(-c_eta sqrt(L))) . $]
Set $d=1$ for the normalizing factor, of order $X L^(-3/5)$ by the prime number theorem and Mertens' theorem. The primes among the outputs have weight $1+beta$, and ordinary Bombieri–Vinogradov [4] gives their unweighted count asymptotic to
$ X/L sum_(u sm U,u in PP) 1/ph(u). $
This proves (65). #endproof

When $beta=1$ the reciprocal of the prime probability divided by $L V$ tends to $1/2$. Expanding $A^2$ and applying (65) gives $EE_beta A^2 sim 1/J$. Hence its composite contribution divided by the prime probability tends to one. The exponential error absorbs the polynomial reciprocal coefficient mass of all tests in (38). Thus these divisor comparisons permit both ratios to stay below $5/7$ and $13/7$, respectively. They leave open the extra restrictions furnished by the other entries of a prime grid.

#pagebreak()
= A signed sum supported on composites
Let $l=log L$. For now use the parameters
#eq(71)[$ b=1/2-l^(-2), quad z=exp(L/l^12), quad m=floor(l^10/4) . $]
On integers in $[X-2,2X+2]$ define
#eq(72)[$ D(n)=sum_(a divides n, a<=X^b, P^-(a)>z) mu(a),
 quad F(n)=ind_(P^-(n)>z) D(n) . $]
For $j=2,3$ put
#eq(73)[$ W_j(n)=-mu^2(n) ind_(Omega(n)>=j) F(n) . $]
From this point on, the subscript on $W_j$ denotes the minimum number of prime factors. Define $G$ to be the prime indicator and $S_b$ to be the indicator of $p q$ with $X^b<p<q$ both prime. Let $calT_s(B)$ denote the sum over grids in (2), with distinct outputs, of $product_(i,j) B(u_i v_j+s)$.

*Theorem 4.* For some absolute $c_7>0$ and either sign,
#eq(74)[$ calT_s(W_2)=N_s+O(X^k exp(-c_7 l^10)), $]
#eq(75)[$ calT_s(W_3)=calT_s(G+S_b)+O(X^k exp(-c_7 l^10)). $]
For every entry contributing to either left-hand side in (74)–(75), all its prime factors lie in
#eq(76)[$ (z, 3X^(1-b)] . $]
In particular the second sum on the left uses only squarefree integers with at least three prime factors. For both $j=2,3$ a last twin pair would imply
#eq(77)[$ limi_(X arrow.r infinity) L/H (calT_s(W_j)/X^k)^(1/k^2) >=7/5 . $]
The signed sums are positive for large $X$. The original $k$ of (1) is used, with either parity. The comparison precedes taking roots.
#pagebreak()
== The signed divisor mean
On squarefree inputs the following identities hold exactly,
#eq(78)[$ W_2=G-F, quad W_3=G+S_b-F . $]
On a prime $F=1$. On a product of two distinct primes at most one factor is at most $X^b$. Thus $F=1$ if both exceed $X^b$ and $F=0$ otherwise. On all other squarefree composites (78) follows at once. If an entry has a prime factor exceeding $3X^(1-b)$, the remaining cofactor is below $X^b$. When it exceeds one and $P^-(n)>z$, its divisors give a complete Möbius sum in (72), proving (76).

We will use
#eq(79)[$ A_b:=sum_(a<=X^b,P^-(a)>z) mu(a)/a
 ll L^(O(1)) (e^(-c sqrt(L))+e^(-b L/(2 log z))) . $]
Indeed the rough Möbius function is the convolution of $mu$ with the indicator of positive integers $t$ all of whose prime factors are at most $z$, as seen on prime powers. For $t<=X^(b/2)$ use
$ sum_(r<=Y) mu(r)/r ll e^(-c sqrt(log Y)) quad (Y>=2) $
from [3] by partial summation and the zero of $1/zeta$ at one. The sum of $1/t$ on these smooth integers is $O(log z)$. On the remaining range use the trivial $O(L)$ harmonic bound and Rankin's inequality with $xi=1/log z$,
#eq(80)[$ sum_(t>X^(b/2),P^+(t)<=z) 1/t <=
 X^(-b xi/2) product_(p<=z)(1-p^(-1+xi))^(-1). $]
Here $P^+$ denotes the largest prime factor, with $P^+(1)=1$. The product is $O(log z)$ since $p^xi-1 ll xi log p$ and $sum_(p<=z) log p/p ll log z$. This proves (79).
#pagebreak()
== A replacement with signed weights elsewhere
Given the roughness through $w$, expand the exclusion of primes $w<p<=z$ through order $m$. Denote this Bonferroni polynomial by $B_m$. The absolute remainder is at most $E_(m+1)$, the number of products of $m+1$ distinct dividing primes from that range. Set
$ D^+(n)=sum_(a divides n,a<=X^b,P^-(a)>z) mu^2(a). $
Then
#eq(81)[$ abs(F-U B_m D)<=U E_(m+1) D^+ . $]
All divisors in either test have size at most
#eq(82)[$ X^b z^(m+1)<=X^(1/2-1/(2l^2))<Z^2 . $]
The small and large supports separate uniquely, so coefficients have absolute value at most one. By (79), independence, and the factorial inequality,
#eq(83)[$ abs(EE_0 B_m D)+EE_0 E_(m+1)D^+ ll exp(-c l^10) . $]
Indeed the absolute reciprocal sums for the large divisors and the small divisors are each $O(L)$, and the first omitted order has mean at most $(C l)^(m+1)/(m+1)!$.

Let $B_e$ be any real function of the entry at position $e$ for each of the other positions, bounded in absolute value by $1+D^+$ there. Every such bound is at most $exp(O(l^12))$, since at most $2l^12$ prime factors exceed $z$. Equation (45) still applies at the chosen position. Express each other weight as an integral of indicators for its positive and negative parts. The factor on the absolute error is at most $exp(O(k^2 l^12))=exp(O(l^16))$, absorbed by decreasing $c_4$ in (45). Combining (81)–(83) gives
#eq(84)[$ abs(sum_"grids" F(n) product_e B_e)
 ll exp(-c l^10) sum_"grids" U(n) product_e abs(B_e) + O(calE) . $]
For the remainder use (45) with the absolute weights. This distinction keeps the relative error independent of their supremum norms.
#pagebreak()
== Summing over all positions
We apply (84) when every $B_e$ vanishes on entries having a prime factor through $w$. Its last nonnegative sum is then at most the sum with each other weight replaced by $U(1+D^+)$. Apply (45) to these majorants one at a time. Their independent multipliers are at most $1+EE_0 D^+<=2+L$. Drop the remaining roughness indicators for the upper bound. As in Section 6 the number of unrestricted grids is at most $L C^k X^k$. Thus the right side of (84) is at most
#eq(85)[$ X^k exp(-c l^10+O(l^5)) + calE exp(O(l^5)) . $]
Only fixed logarithmic powers per entry multiply the first term. Using the supremum at all positions there would lose the saving.

Telescope the product of $G-F$ against that of $G$, changing one position at a time. The other entries obey precisely the support and bound just used, as do those for $G+S_b-F$ against $G+S_b$. Sum (85) over at most $k^2$ positions.

To restore (78) it suffices to discard a nonsquarefree entry with $P^->z$. At most $O(X/z)$ integers are possible. Cauchy's inequality and the divisor second moment bound the number of vertex pairs producing them by
#eq(86)[$ sum_(n " discarded") tau(n-s) ll X L^(3/2)/sqrt(z) . $]
For the other vertices use $L C^k X^(k-1)$ choices as in Section 6. Even after multiplying by $k^2 exp(O(l^16))$ this cost is absorbed in (85), because $log z=L/l^12$. This proves (74)–(75). Finally $calT_s(G+S_b)>=N_s>=X^k exp(-O(l^5))$ by (3)–(4), so (77) follows from [1, Theorem 1]. #endproof

#pagebreak()
= The correlation at exactly two
There is a direct version of (74)–(75) which involves no grids. On $I=(X,2X-2]$ write
#eq(87)[$ calJ(A,B)=sum_(n in I) A(n) B(n+2), quad T(X)=calJ(G,G) . $]
The inputs on both sides of (87) lie in $(X,2X]$. A pair can occur at only boundedly many dyadic scales. Thus $T(X)>0$ for unbounded $X$ would suffice for infinitude.

*Theorem 5.* Use (72)–(73) with either (71) or the following narrower interval for the possible semiprimes,
#eq(88)[$ b=1/2-(2l^2)/L, quad log z=l sqrt(log l), quad
 m=floor(l/sqrt(log l)). $]
For every fixed $A>0$ one has
#eq(89)[$ calJ(W_2,W_2)=T(X)+O_A(X/L^A) , $]
#eq(90)[$ calJ(W_3,W_3)=calJ(G+S_b,G+S_b)+O_A(X/L^A) . $]
In particular with (88),
#eq(91)[$ calJ(W_3,W_3)=T(X)+O(X l^2/L^3) . $]
The sum in (91) uses pairs of squarefree composites two apart, each with at least three distinct prime factors, all in the interval (76).

The error in (89) is smaller than every fixed logarithmic proportion of the interval. It need not be small compared with a single pair. For instance it would suffice to find a fixed $B>0$ and arbitrarily large $X$ with $calJ(W_2,W_2)>=X/L^B$. This implication follows on choosing $A>B$. Equation (91) trades some precision for the exclusion of semiprimes.

== Truncating the exclusion
Let $calB$ be the squarefree integers $e$ made of at most $m$ primes through $z$, including the empty product. Write $calA$ for the squarefree $a<=X^b$ with $P^-(a)>z$. Set
#eq(92)[$ F_0(n)=sum_(a in calA,e in calB) mu(a)mu(e) ind_(a e divides n) . $]
#pagebreak()
Here the notation $F_0$ is local to this section. The modulus identifies the two factors. Both $abs(F_0)$ and $abs(F)$ are at most $tau(n)$. In both parameter choices, for every fixed $C>0$,
#eq(93)[$ Y_0:=X^b z^m ll_C sqrt(X) L^(-C), quad z^(-1) ll_C L^(-C). $]
The two functions agree unless more than $m$ distinct primes through $z$ divide $n$. Counting multiples of products of $m+1$ of them bounds the exceptional set by
#eq(94)[$ ll X/(m+1)! (sum_(p<=z)1/p)^(m+1) ll_C X L^(-C) . $]
The prime sum is $O(l)$ in (71) and $O(log l)$ in (88). The latter order gives a saving $exp(-c l sqrt(log l))$. Squareful inputs rough through $z$ cost $O(X/z)$ in number. On either exceptional set, Cauchy's inequality and the fourth divisor moment absorb $tau(n)tau(n+2)$ with every fixed logarithmic saving still available. Consequently in (87) we may use (78) with $F_0$ replacing $F$, with error $O_A(X/L^A)$.

== Two truncated sums
In $calJ(F_0,F_0)$ the Chinese remainder theorem requires the common divisor of the two moduli to divide two. The small parts must satisfy $(e,e') divides 2$, and the large parts must be coprime. Each compatible pair of moduli contributes $X (e,e')/(e e' a a')+O(1)$. Thus
#eq(95)[$ calJ(F_0,F_0)=X ( A_b^2 + O(L^2/z) )
 sum_(e,e' in calB,(e,e') divides 2) (mu(e)mu(e')(e,e'))/(e e')
 +O(Y_0^2) . $]
Indeed dropping coprimality of the large parts costs at most a constant times $L^2 sum_(p>z)p^(-2)$. The small sum is $O(L^2)$. Equations (79) and (93) show that (95) is $O_A(X/L^A)$.
#pagebreak()
== A prime or two large prime factors
Let $B$ be $G$ or $S_b$. For $h=a e$ occurring in (92), an even $h$ gives no contribution to $calJ(F_0,B)$ or $calJ(B,F_0)$. For an odd $h$ we use the residue $2$ or $-2$, respectively. On the appropriate interval $I'$ (either $I+2$ or $I$), we need
#eq(96)[$ sum_(h " occurring", h " odd")
 abs(sum_(n in I', n equiv s " mod " h)B(n)
 - 1/ph(h) sum_(n in I') B(n)) ll_A X/L^A . $]
For $G$ this is Bombieri–Vinogradov [4] by (93). For $S_b$ both prime factors are larger than every prime factor of $h$, even when $h>X^b$. In particular all counted products are units, and the principal character gives the displayed mean exactly.

For detail, split the two primes into dyads of lengths $M,N gg X^(2/5)$, $M N asymp X$. For fixed first prime, the second lies in an interval, including the condition that it exceed the first. Open the nonprincipal characters, grouping them by primitive conductor $r>1$ and writing $h=r t$. For $r<=L^J$, with $J$ fixed, use Siegel–Walfisz [3] on the second prime. This saves arbitrary logarithms after summation since there are at most $L^(2J)$ primitive characters here and $sum_(h<=Y_0)1/ph(h) ll L$.

On $r sm R$ above this range, use Perron inversion at half-integer endpoints of the second variable as for (69). The endpoints depend on the first prime and give bounded factors on its side of the separated sum. The integral costs $O(L)$ and the truncation is negligible. For fixed $t$, use $1/ph(r t)<=1/(ph(r)ph(t))$, enlarge the nonnegative sum to all primitive characters on the dyad and apply the multiplicative large sieve to both factors. The result before the factor $1/ph(t)$ is
#eq(97)[$ ll L^2/R sqrt((M+R^2)(N+R^2) M N) . $]
#pagebreak()
Equivalently, after division by $X$ the bound is
#eq(98)[$ ll L^2 (1/R + X^(-1/5)+R/sqrt(X)) . $]
The same calculation appears in [1, (64)] and [5, (14)]. Here $R<=Y_0$. Summing $1/ph(t)$ and the dyads loses fixed logarithmic powers. Taking $J$ sufficiently large in terms of $A$ proves (96).

The main term when (96) is inserted in the expansion is negligible as well. Its multiplier factors as
#eq(99)[$ (sum_(e in calB,e " odd") mu(e)/ph(e))
 (sum_(a in calA) mu(a)/ph(a)) . $]
The first factor is $O(L)$. The second is $A_b+O(L^2/z)$ since $a/ph(a)=1+O(L/z)$ uniformly. This proves the required estimates for both orientations. Expanding (78) now gives (89)–(90).

== The contribution of the narrow interval
In the remaining terms with at least one $S_b$, fix the smaller prime $p$, so $X^b<p<=sqrt(2X)$. The second factor $q$ is prime and $p q plus.minus 2$ has no prime divisor through $X^(1/20)$. The upper-bound sieve [6] applied to $q,p q plus.minus 2$ gives
#eq(100)[$ ll X/(p L^2) $]
possibilities. Indeed the two forbidden classes are distinct at every odd sieving prime, $p$ is larger than the sieve limit, and the interval length is of order $X/p$ before imposing the ordering. One can use level $X^(1/4)$ with a power saving on the rounding errors.

The sum of $1/p$ here is $O(1/2-b+1/L)$ by partial summation and the prime number theorem. Thus
#eq(101)[$ 0<=calJ(G+S_b,G+S_b)-T(X)
 ll X/L^2 (1/2-b+1/L) . $]
This proves (91) using (88) and finishes the proof. #endproof

#pagebreak()
== What the two comparisons require
Equations (74) and (89) use the same signed function with the parameters (71). They lead to different sufficient estimates. An upper bound below $7/5$ by a fixed margin for the root in (77) would contradict a last pair. A positive lower bound exceeding the error in (89) on unbounded scales would exhibit pairs directly. The transfer proves neither sign estimate.

For comparison, [7, Theorem 2] uses the exact midpoint to select odd numbers of prime factors. Below that midpoint the divisor and its complement can both be excluded, so both parities must be kept here. The moving cutoffs in (71) allow the whole growing grid to be replaced with one error term. For the two-entry sum alone, (88) narrows the possible semiprime interval. The distinction matters because (101) estimates pairs and gives no corresponding bound for deleting those same values from the grid.

#v(.3em)
#heading(numbering:none)[References]
#set text(size:10.7pt)
\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/48f6100999a67ee5b99e449b53f81d0ba0693375/44-prime-grids.pdf","Prime grids in the shifted multiplication table"). Working paper 44 (2026).

\[2\] S. Bettin and V. Chandee. #href("https://arxiv.org/pdf/1502.00769#page=2","Trilinear forms with Kloosterman fractions"). Theorem 1.

\[3\] T. Tao. #href("https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/","Complex-analytic multiplicative number theory"). 254A, Notes 2 (2014). See in particular Exercise 41.

\[4\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

\[5\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/465fa8e4b2e0a50864f3b9c27b51b93a32d99c58/43-rank-and-multipliers.pdf","Prime factors and persistent excess at shift two"). Working paper 43 (2026), Section 3.

\[6\] K. Ford. #href("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes (2023), upper-bound sieves.

\[7\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/537cdbcfa576df5eab71fab8408628149118be74/twin%20prime%20tree/11%20-%20Midpoint%20divisor%20sums%20on%20rough%20shifted%20primes.pdf","Midpoint divisor sums on rough shifted primes"). Working paper 11 (2026), Theorem 2.

#v(.4em)
#text(fill:rgb("#496075"),size:9.7pt)[This research draft was prepared with OpenAI Codex. It has not received independent peer review.]
