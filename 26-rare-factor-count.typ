#set document(title:"A rare factor count among composites at distance two", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:23))
#set page(width:595.28pt,height:775pt,margin:(x:73pt,top:67pt,bottom:68pt))
#set text(font:"Times New Roman",size:13.2pt,lang:"en",fill:rgb("#151b26"),hyphenate:true)
#show math.equation: set text(font:"STIX Two Math",size:13.1pt)
#set par(justify:true,leading:.80em,spacing:1.14em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1.10em,below:.92em,sticky:true)[#text(size:16pt,weight:"bold")[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show heading.where(level:2): it=>block(above:1.05em,below:.75em,sticky:true)[#text(size:13pt,weight:"bold")[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.86em,below:.86em)
#let eq(n,body)=block(width:100%,above:.95em,below:.95em,breakable:false)[#grid(columns:(24pt,1fr,24pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10.5pt)[(#n)])]
#let refu(url,words)=text(fill:rgb("#1a4766"))[#link(url)[#words]]
#let fin=h(1fr)+box(stroke:.65pt,width:5.9pt,height:5.9pt,baseline:0pt)
#let ph=math.phi.alt
#let PP=math.bb("P")
#let XX=math.cal("X")
#let DD=math.cal("D")
#let FF=math.cal("F")
#let RR=math.cal("R")
#let BB=math.cal("B")
#let TT=math.cal("T")
#let SS=math.frak("S")
#let Mod=math.op("mod")
#let taghead(textbody)=text(size:11pt,weight:"bold",fill:rgb("#29364a"))[#textbody]

#let calP=math.cal("P")
#let calA=math.cal("A")
#let calB=math.cal("B")
#let calR=math.cal("R")
#let calG=math.cal("G")
#let calH=math.cal("H")
#let calT=math.cal("T")
#let calM=math.cal("M")
#let calL=math.cal("L")
#let calV=math.cal("V")
#let calN=math.cal("N")
#let calD=math.cal("D")
#let calW=math.cal("W")
#let calU=math.cal("U")
#let ind=math.upright("1")
#let li=math.op("li")
#let lcm=math.op("lcm")
#let rad=math.op("rad")
#let gcdop=math.op("gcd")
#let varrho=math.rho.alt
#let eps=math.epsilon
#let epsa=math.epsilon
#let sm=math.op("sm")
#let Lip=math.op("Lip")
#let sgn=math.op("sgn")
#let erc=$a K^3$
#let Ex=$exp(-gamma)$
#let partr(t)=block(above:1.1em,below:.8em)[#text(size:10pt,weight:"bold",fill:rgb("#32485b"),tracking:1pt)[#t]]

#let QQ=math.cal("Q")
#let CC=math.cal("C")
#let calE=math.cal("E")
#let calJ=math.cal("J")
#let calF=math.cal("F")
#let calI=math.cal("I")
#let calS=math.cal("S")
#let calZ=math.cal("Z")
#let calX=math.cal("X")
#let EE=math.bb("E")
#let Prob=math.bb("P")
#let supp=math.op("supp")
#let atan=math.op("arctan")
#let arcs=math.op("arcsin")
#let sech=math.op("sech")
#let coth=math.op("coth")
#let conv=math.op("lcm")
#let vp=math.phi
#let eps=math.epsilon
#let smp=math.op("P")
#let arcc=math.op("arccos")
#let em=math.op("e")
#let ellc=math.cal("L")
#let ch(t)=text(weight:"bold",size:13pt)[#t]
#let bk=pagebreak

#let ll=math.op("≪")
#let gg=math.op("≫")
#let asymp=math.op("≍")
#let simt=math.op("∼")
#let vol=math.op("vol")
#let varp=math.phi.alt
#let tiny=math.cal("Y")
#let calQ=math.cal("Q")
#let calK=math.cal("K")
#let calO=math.cal("O")
#let calB=math.cal("B")
#let calJ=math.cal("J")
#let asterisk=math.ast
#let ee=math.upright("e")
#let vv=math.op("Var")
#let Cov=math.op("Cov")

#let calY=math.cal("Y")
#let calRho=math.cal("R")
#let ST=math.op("ST")
#let opA=math.op("AP")
#let cosh=math.op("cosh")
#let SP=math.op("supp")
#let omegad=math.omega
#let NN=math.bb("N")
#let ZZ=math.bb("Z")
#let Real=math.bb("R")
#let Sign=math.op("sgn")
#let limsupd=math.op("lim sup",limits:true)
#let liminfd=math.op("lim inf",limits:true)
#let dt=math.op("d")
#let tensor=$⊗$
#let vartheta=math.theta.alt
#let calC=math.cal("C")

#let op=math.op("op")
#let trc=math.op("tr")
#let HS=math.op("HS")
#let Hom=math.op("Hom")
#let supp=math.op("supp")
#let Bin=math.op("Bin")
#let Pois=math.op("Pois")
#let calP=math.cal("P")
#let calB=math.cal("B")
#let calI=math.cal("I")
#let calN=math.cal("N")
#let calY=math.cal("Y")
#let calD=math.cal("D")
#let calW=math.cal("W")
#let calU=math.cal("U")
#let calV=math.cal("V")
#let calZ=math.cal("Z")
#let calE=math.cal("E")
#let calQ=math.cal("Q")
#let calX=math.cal("X")
#let calR=math.cal("R")
#let calT=math.cal("T")
#let bbC=math.bb("C")
#let bfr=math.op("rad")
#let bon=math.op("Bon")
#let bnr=math.op("box")
#let disj=math.op("⊔")
#let disun=math.op("⊔")
#let bm=math.op("bin")
#let reg=math.op("reg")
#let logp=math.op("log")
#let sb=math.op("s")
#let sc=math.op("sc")
#let ht=math.op("ht")
#let lct=math.op("lcm")
#let ac=math.op("ac")
#let fa=math.frak("a")
#let Ord=math.op("ord")
#let Cram=math.op("Cr")
#let bbH=math.bb("H")
#let tstar=math.theta
#let normop=math.op("op")
#let qmark=math.op("q")
#let cor=math.op("cor")
#let varth=math.theta.alt
#let Unit=math.op("U")
#let upto=math.op("up")
#let one=math.upright("1")
#let av=math.op("av")
#let chh=math.op("ch")

#let calO=math.cal("O")
#let calY=math.cal("Y")
#let calP=math.cal("P")
#let calH=math.cal("H")
#let calV=math.cal("V")
#let calZ=math.cal("Z")
#let calS=math.cal("S")
#let calX=math.cal("X")
#let calB=math.cal("B")
#let calA=math.cal("A")
#let calD=math.cal("D")
#let calM=math.cal("M")
#let calU=math.cal("U")
#let calK=math.cal("K")
#let calE=math.cal("E")
#let calT=math.cal("T")
#let calR=math.cal("R")
#let norm2=math.op("norm")
#let least=math.op("lcm")
#let dc=math.op("d")
#let Sel=math.op("Sel")
#let area=math.op("area")
#let RS=math.op("RS")
#let po=math.op("P")
#let eff=math.op("eff")
#let full=math.op("full")
#let good=math.op("good")
#let odd=math.op("odd")
#let pr=math.op("prime")
#let sp=math.op("sp")
#let sh=math.op("sh")
#let res=math.op("res")
#let logq=math.op("log")
#let tht=math.theta.alt
#let pp=math.phi.alt
#let ds=math.op("d")
#let mycal(t)=text(size:11pt,weight:"bold",fill:rgb("#273c52"))[#t]
#let capeq(n,b)=block(width:100%,above:.9em,below:.9em,breakable:false)[#grid(columns:(26pt,1fr,26pt),align:(left+horizon,center+horizon,right+horizon),[],b,text(size:10.5pt)[(#n)])]
#let smallfrm(body)={show math.equation: set text(size:11.8pt);body}


#let HH=math.cal("H")
#let KK=math.cal("K")
#let WW=math.cal("W")
#let LL=math.cal("L")
#let MM=math.cal("M")
#let Zb=math.cal("Z")
#let RRb=math.bb("R")
#let row=math.op("row")
#let dup=math.op("rep")
#let diag=math.op("diag")
#let calY=math.cal("Y")
#let calB=math.cal("B")
#let NS=math.op("sq")
#let scr=math.op("sf")
#let langle=math.chevron.l
#let rangle=math.chevron.r

#let cap=math.inter
#let ssq=math.op("sf")
#let Repart=math.op("Re")

#let Cond=math.op("cond")
#let rad=math.op("rad")
#let Impr=math.op("Im")
#let re=math.op("Re")
#let im=math.op("Im")
#let xx=math.cal("X")

#let inner=math.op("I")

#let eqlocal=math.op("≐")
#align(center)[#text(size:20pt,weight:"bold")[A rare factor count among composites at distance two]
#v(.55em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 23 December 2026]]
#v(.6em)
#block(inset:(x:11pt))[#text(size:11.5pt)[*Abstract.* We study signed counts of composite pairs with difference two. A bounded integer weight using prime divisors in one interval recovers a smoothly weighted count of twin primes up to an error of order $X^(7/9+epsilon)$. We prove an absolute version with prescribed divisors and give a fixed-margin comparison that also uses single-prime progression counts. We estimate the two signs separately and identify a nonnegative comparison on nine classes. A conditional argument based on Hughes treats the joint distribution of large prime divisors.]]

= A test with a nonnegative weight

Let $X$ tend to infinity and put
#eq(1)[$ I=(X/2,X], quad H=X/2, quad L=log X, quad l=log L, $]
#eq(2)[$ Y=l^4, quad y=exp(Y), quad U=L/Y, quad SS=2 product_(p>2) (1-1/(p-1)^2). $]
The letter $p$ in a prime product denotes a prime. Write $P$ for the indicator of primes in $I$ and $R$ for the indicator of squarefree integers in $I$ whose least prime factor exceeds $y$. For two functions supported on $I$, set
#eq(3)[$ [F,G]=sum_n F(n)G(n+2), quad T=[P,P], quad p_I=sum_n P(n). $]
Use the reference $calX=SS p_I^2/H$. The prime number theorem gives $calX simt SS H/L^2$. No asymptotic for the twin count $T$ is assumed.
#pagebreak()
For any $n$ let
#eq(4)[$ S_D(n)=sum_(d divides n,d<=D) mu(d), quad F(n)=5 integral_(0.04)^(0.24) S_(X^u)(n) dif u. $]
Set
#eq(5)[$ W(n)=R(n) F(n)^2, quad C(n)=W(n)-P(n). $]
Since $F=1$ at each prime of $I$, $C$ is nonnegative and supported on composites. Equivalently, compute the square only at squarefree composites rough through $y$. If a composite in $I$ has a prime factor $>=X^0.96$, every cutoff in (4) includes the entire divisor set of the remaining cofactor and no multiple of the large prime. Then $F=0$. In particular this removes the products of three primes in [1, (393)].

For a fixed $A>0$ take
#eq(6)[$ k=floor(A l/log l), quad J(n)=sum_(y<p<=y^2,p divides n) 1. $]
Throughout we take $X$ sufficiently large that $k>=2$. Write
#eq(7)[$ C_k(n)=C(n) ind_(J(n)=k), quad c=sum_n W(n)/p_I, quad b_k=sum_n C_k(n)/p_I. $]
Thus $c$ includes the primes and $b_k$ does not. Form the frequencies
#eq(8)[$ q_k=(sum_n C_k(n))/(sum_n C(n)), quad r_k=([C_k,C])/([C,C]). $]
Both are computable entirely on composites. The first tests one integer with weight $C$. The second tests the smaller member of an ordered pair at distance two with weight equal to the product of the two weights. We also use the reversed frequency $r'_k=[C,C_k]/[C,C]$.
#pagebreak()
*Theorem 1.* For the quantities in (1)–(8), $c=5+o(1)$ and
#eq(9)[$ b_k=L^(-1-A+o(1)). $]
All the denominators in (8) are positive for large $X$. For every fixed $B>0$,
#eq(10)[$ r_k/q_k = (c-1)^2/(c(c-2)+T/calX) + O_(A,B)(L^(-B)). $]
The same estimate holds with $r'_k$ in place of $r_k$. The exact value of $c$ is retained in the main term. In particular, under finiteness of the twin primes both ratios tend to $16/15$. If either ratio is at most $1.06$ for arbitrarily large $X$, then on those scales
#eq(11)[$ T/calX >= 5/53-o(1). $]
One can also use a vanishing margin. For any fixed $B_0>0$ it suffices that
#eq(12)[$ min(r_k,r'_k)/q_k <= (c-1)^2/(c(c-2))-L^(-B_0) $]
on arbitrarily large scales. Indeed use $B>B_0$ in (10) to deduce $T gg calX L^(-B_0)$ there.

The comparison is with the frequency in a population weighted by the *same* square. Unweighted frequencies can have a different scale. In particular the rarity of the event in (6) alone does not give (12). The ratio $16/15$ comes from removing the two possible prime entries in the denominator of $r_k$, with a correction for the pair where both entries are prime.

The proof builds on the harmonic comparison of [1, Lemma 40 and equations (470)–(478)]. The small labels here lie in a single band of bounded reciprocal mass. We require an estimate for the individual rare count, including a lower bound strong enough to divide by it in (10).
#pagebreak()
= Localization by the prime factors of one input

Theorem 1 has the following signed version. Put $D_k=C-lambda_k C_k$ with
#eq(13)[$ lambda_k=c(c-2)/((c-1)b_k). $]
Then $lambda_k=L^(1+A+o(1))$ and
#eq(14)[$ [D_k,C]=T+O_(A,B)(X L^(-B)) $]
for every fixed $B$. The sum of the magnitudes of the negative terms is $(15+o(1))calX$. The sum of the positive terms is $(15+o(1))calX+T$.

*Proposition 2.* If a term in (14) at $n$ is negative, the smaller integer $n$ has exactly $k$ prime factors in $(y,y^2]$. Write $n=r m$ with $r$ the product of these factors. Then $m$ is composite, all its prime factors exceed $y^2$, and some $d divides m$ satisfies
#eq(15)[$ X^a/r<=d<=X^a quad "for" quad a in {0.04,0.24}. $]
In particular the rank of $n$ is at least $k+2$, and the multiplicative width in (15) is at most $exp(2 k Y)=X^(o(1))$. Both $n$ and $n+2$ are squarefree composites with largest prime factor below $X^0.96$.

*Proof.* Since $lambda_k>1$ eventually, a negative term requires $C_k(n)=C(n)>0$. The remaining cofactor exceeds one and cannot be prime by the observation after (5). Write
#eq(16)[$ f(u)=5 ind_([0.04,0.24])(u), quad H_f(t)=integral_t^infinity f(u) dif u. $]
The function $H_f$ is continuous and affine on each interval between its two breakpoints.
#pagebreak()
For $t_d=log d/L$ the divisor factorization is
#eq(17)[$ F(n)=sum_(d divides m) mu(d) sum_(e divides r) mu(e) H_f(t_d+t_e). $]
For every squarefree $r$ with at least two prime factors one has
#eq(18)[$ sum_(e divides r) mu(e)=sum_(e divides r) mu(e)t_e=0. $]
The first equality uses the complete subset sum. For the second, distinguish one prime from the logarithm and sum over the remaining primes. Thus if $[t_d,t_d+t_r]$ lies in an interval of affinity, its inner sum in (17) is zero. A nonzero term requires a breakpoint, proving (15). #fin

There is a complementary cancellation on pairs. The negative part in (14) is restricted to the class in Proposition 2, and its size can be evaluated without knowing $T$. The positive complement is the only part in which the unknown density survives. The statement obtained by reversing the arguments has the same restriction on the larger member of the pair.

= A generating function on the small band

Use $rho$ for the Dickman function extended by zero on the negative half-line. Its restriction to $[0,1]$ equals one and $u rho'(u)=-rho(u-1)$ on $u>1$. Let
#eq(19)[$ hat(h)(xi)=integral_RRb h(u) exp(-i xi u) dif u. $]
Write $gamma_"E"$ for Euler's constant and define
#eq(20)[$ V(xi)=2 integral_1^2 (1-cos(xi u)) (dif u)/u. $]
For a complex parameter $z$ let
#eq(21)[#smallfrm[$ M_X(z)=U exp(-2gamma_"E")/(2pi) integral_RRb abs(hat(rho)(xi))^2
 abs(hat(f)(U xi))^2 exp((z-1)V(xi)) dif xi. $]]
We use $0^0=1$ when writing $z^(J(n))$ at zero.
#pagebreak()
*Lemma 3.* Put $W_z(n)=z^(J(n)) W(n)$ for $abs(z)<=1$. Uniformly on that disk and for every fixed $B>0$,
#eq(22)[$ sum_n W_z(n)=H/L M_X(z)+O_B(X L^(-B)), $]
#eq(23)[$ [W_z,P], [P,W_z] = (SS p_I)/L M_X(z)+O_B(X L^(-B)), $]
#eq(24)[$ [W_z,W_v]=(SS H)/L^2 M_X(z)M_X(v)+O_B(X L^(-B)), $]
where also $abs(v)<=1$. Each estimate holds with the same error order for the corresponding individual coefficients, even at indices depending on $X$.

*Proof.* Write $calD$ for all squarefree products of at most $floor(l^2)$ primes in $(y,y^2]$, including one. Expand $z^(J(n))$ as a divisor sum with coefficient $(z-1)^omega(r)$ at each squarefree product $r$ from that band. We can truncate to $calD$. Indeed the number of inputs with more than $floor(l^2)$ primes in the band is at most
#eq(25)[$ X/(k_0!) (sum_(y<p<=y^2) 1/p)^(k_0), quad k_0=floor(l^2)+1. $]
This saves arbitrary logarithmic powers since the reciprocal sum is bounded. The full and truncated factors are bounded by fixed divisor powers, and so are all the weights in (22)–(24). Use Cauchy's inequality and the ordinary divisor moments at the two shifts.

Every retained label is at most $exp(2 l^2 Y)=X^(o(1))$. We can therefore use the divisor calculation in [1, pp. 146–148], with the following changes of range. The two cutoffs in the square are integrated separately. They need not be close. Only their sum of logarithmic exponents and the lower bounds on the exponents after splitting off the label matter in the proof.
#pagebreak()
== Checking the moduli and the main term

At one endpoint let $r$ be the prescribed divisor. For each $u,v$ in $[0.04,0.24]$, expand the product $S_(X^u) S_(X^v)$ on multiples of $r$. After separating divisors $a,b$ of $r$ on the squarefree support, the two cutoffs on the remaining part are $X^u/a,X^v/b$. Both exceed $X^0.03$ eventually. We may drop the squarefree conditions after the expansion, with arbitrary logarithmic accuracy since the input is rough through $y$. Each resulting modulus, including the small sieve through $y$ truncated at degree $floor(l^2)$, is at most
#eq(26)[$ r X^(u+v) y^(l^2+1)<= X^(0.48+o(1)) < X^0.49. $]
The two-modulus comparison uses the Chinese remainder theorem. Total rounding errors cost $O(X^(0.98+o(1)))$. When a prime is the other input, use maximal Bombieri–Vinogradov [2]. As in [1, Lemma 40], weights and multiplicities bounded by fixed divisor powers are allowed. Shared factors of rough moduli cost $O(X L^C/y)$ by reciprocal summation over their common primes. The small sieve tail saves arbitrary logarithmic powers by the bound analogous to (25), using all primes through $y$.

For the single harmonic coefficient the result of [1, (435)] is
#eq(27)[#smallfrm[$ exp(-2gamma_"E")/(r Y) sum_(a,b divides r) mu(a)mu(b) K(U(v-u)+log(a/b)/Y), $]]
where $K$ is the autocorrelation of $rho$ on the line after extension by zero. The error is summable in absolute value with arbitrary logarithmic savings as in [1, (438)]. For a prime at the other argument multiply the coefficient by $SS p_I$. For two divisor arguments multiply the corresponding two coefficients and $SS H$.
#pagebreak()
Insert Fourier inversion for $K$ with the convention (19). The sum over $a,b$ gives
#eq(28)[$ product_(p divides r) abs(1-exp(i xi log(p)/Y))^2. $]
The integral over $u,v$ with the two factors of $f$ gives $abs(hat(f)(U xi))^2$. The integrals use bounded fixed functions. No derivatives of $f$ are needed.

After restoring the larger ranks of labels by the exponential tail as in (25), now with reciprocal weights and a factor eight per prime, the sum of (28) times $(z-1)^omega(r)/r$ gives
#eq(29)[$ product_(y<p<=y^2) (1+(z-1) abs(1-exp(i xi log(p)/Y))^2/p). $]
This is bounded uniformly in $xi$ and $abs(z)<=1$. Up to any fixed power of $L$ in absolute frequency it equals $exp((z-1)V(xi))+O_B(L^(-B))$ for every fixed $B$. Indeed the sum of the squared first-order arguments is $O(1/y)$, and the prime number theorem in reciprocal form gives a cumulative error $O(exp(-c_1 sqrt(Y)))$ on the scaled interval $(1,2]$. Partial summation costs $O(1+abs(xi))$. Above the chosen power one can use $abs(hat(rho)(xi)) ll (1+abs(xi))^(-1)$, since $rho$ has bounded variation and finite integral. Choose that power after the desired error saving.

Multiplication by $L$ now gives (21) in the single calculation. For the double calculation the two main factors separate. The errors are uniform before extracting a coefficient on the unit circle, which proves the lemma. #fin

The lemma concerns the squared averages in (4), with the two cutoff variables integrated before squaring the observed value. Integrating the individual squares instead would give a different scale.
#pagebreak()
= The size of the exceptional class

With $m_k$ the coefficient of $z^k$ in (21), (22) gives
#eq(30)[$ c=H/(L p_I) M_X(1)+O_B(L^(-B)), quad b_k=H/(L p_I) m_k+O_B(L^(-B)). $]
The prime input has $J=0$ and hence does not enter the second identity. By the change of variable $v=U xi$ in (21) and dominated convergence,
#eq(31)[$ M_X(1) arrow.r exp(-2gamma_"E") abs(hat(rho)(0))^2 norm(f)_2^2=5, $]
since $hat(rho)(0)=exp(gamma_"E")$ by [1, (505)].

For the nonunit count we will need the transform at a nonzero frequency. For real $t$ define
#eq(32)[$ I(t)=integral_0^1 (1-cos(t v)) (dif v)/v. $]
Then
#eq(33)[$ abs(hat(rho)(t))^2=exp(2gamma_"E"-2 I(t)). $]
For a proof, use $(v rho(v))'=rho(v)-rho(v-1)$ on the positive half-line. For the Laplace transform $D(s)$, integration by parts gives $s D'(s)=(exp(-s)-1)D(s)$. The factorial decay of $rho$ allows the transform and differentiation on the imaginary axis. Solving with the given value at zero proves (33).

Let $xi_0=2pi/3$, $V_0=V(xi_0)$ and $b_0=3 sqrt(3)/xi_0$. Put
#eq(34)[$ c_0=50/(pi xi_0^2) exp(-2 I(xi_0)-V_0) sqrt((2 pi V_0)/b_0). $]
In particular $c_0$ is strictly positive. The leading contribution will come from $xi_0$ and $-xi_0$.
#pagebreak()
*Lemma 4.* At the rank (6) we have
#eq(35)[$ b_k simt c_0/(U sqrt(k)) V_0^k/(k!). $]

*Proof.* We first check the maximum in (20). For $xi>0$,
#eq(36)[$ V'(xi)=2/xi (cos xi-cos(2xi)). $]
The maxima are at $2pi/3+2pi j$, $j>=0$, and the minima at $4pi/3+2pi j$ apart from the endpoint. Multiples of $2pi$ in the interior are stationary without reversal of the derivative. For $xi>=8pi/3$, integration by parts gives
#eq(37)[$ V(xi)<=2 log 2+4/xi <1.87. $]
On the other hand $V_0>=3 log 2>2$ since $cos(xi_0 u)<=-1/2$ for $1<=u<=2$. This proves that the maximum is unique on the positive half-line, with $V''(xi_0)=-b_0$.

Since $abs(hat(f)(v))^2=50(1-cos(v/5))/v^2$, (21) and (33) give
#eq(38)[#smallfrm[$ m_k=25/(pi U k!) integral_RRb (1-cos(U xi/5)) exp(-2 I(xi)-V(xi)) V(xi)^k/xi^2 dif xi. $]]
Outside fixed small neighborhoods of the two maxima, $V<=V_0-c_2$ for some $c_2>0$. This region contributes $O((V_0-c_2)^(k-1))$ to the integral. Indeed $V(xi)/xi^2$ is integrable on the full line since $V(xi)=O(xi^2)$ near zero.

Near a maximum the cosine term contributes $O((1+k)V_0^k/U)$ by integration by parts, using the smoothness of the other factor there. This is $o(V_0^k/sqrt(k))$ for (6).
#pagebreak()
In the remaining integral put $xi=xi_0+u/sqrt(k)$ at the positive maximum. The factor $V(xi)^k/V_0^k$ tends to $exp(-b_0 u^2/(2 V_0))$ and is bounded by $exp(-c_3 u^2)$ on a sufficiently small neighborhood, for some $c_3>0$. The other factor is smooth there. Thus the two maxima together contribute
#eq(39)[$ (2+o(1)) exp(-2 I(xi_0)-V_0)/xi_0^2 sqrt((2pi V_0)/(k b_0)) V_0^k $]
to the integral of (38). This gives the asserted constant by (30), since the additive error there is negligible by the following calculation. Stirling's formula gives
#eq(40)[$ log(U sqrt(k) k! V_0^(-k))=log U+k log k+O(k)=(1+A+o(1)) l. $]
Use any $B>A+2$ in (30). This proves (35) and (9). #fin

== Recovering the ratio

*Proof of Theorem 1.* The coefficient comparisons of Lemma 3 give, with arbitrary logarithmic savings,
#eq(41)[$ [C,C]/calX=c^2-2c+T/calX+O_B(L^(-B)), $]
#eq(42)[$ [C_k,C]/calX,[C,C_k]/calX=b_k(c-1)+O_B(L^(-B)), $]
#eq(43)[$ [C_k,C_k]/calX=b_k^2+O_B(L^(-B)). $]
For (41) expand $C=W-P$. The two mixed terms each contribute $c$ by (23) and (30). In (42) the first nonunit coefficient does not contain the prime, so only the other input contributes a subtraction. In (43) neither input does. In these three formulas the constants may also depend on $A$.
#pagebreak()
The denominator of $r_k$ is bounded below by $(15-o(1))calX$ since $c$ tends to five. By (7)–(8), $q_k=b_k/(c-1)$. Dividing (42) by (41) and by $q_k$ gives (10) with the claimed error, on increasing the initial saving using (9). This proves Theorem 1. #fin

For (14) subtract $lambda_k$ times (42) from (41), using (9) once again. On the event $J(n)=k$ the factor $D_k(n)$ is $(1-lambda_k)C(n)$, so the total negative magnitude is
#eq(44)[$ (lambda_k-1)[C_k,C]=(15+o(1))calX. $]
The remaining positive sum is $[C,C]-[C_k,C]$, as claimed. One also has the symmetric identity
#eq(45)[#smallfrm[$ [C-(c-2)/b_k C_k,C-(c-2)/b_k C_k]=T+O_(A,B)(X L^(-B)), $]]
by using all three formulas. Here a pair can have a negative product only if exactly one of the two inputs belongs to the selected class.

== The conditional frequency

There is a formulation avoiding the ordinary count in the denominator of $q_k$. Within the population of pairs, put
#eq(46)[$ s_k=([C_k,C_k])/([C,C_k]). $]
This is the frequency of the event at the smaller member, conditional on its occurrence at the larger member. By (42)–(43),
#eq(47)[$ s_k=q_k(1+O_(A,B)(L^(-B))). $]
The same holds after reversing the test. Consequently under finiteness the conditional frequency is asymptotically $15/16$ times the unconditional frequency $r_k$ inside the pairs. The two rare events would have a negative covariance in that population. This does not follow from disjointness of the prime factor sets alone.
#pagebreak()
= The other factors of a selected integer

Write
#eq(48)[$ Z=exp(L/l^4), quad V_1=log(Z)/Y=L/l^8, quad
 J_1(n)=sum_(y^2<p<=Z,p divides n)1. $]
In (6) we chose an unusually large number of primes in a single short band. This selection also affects the distribution above that band.

For expectations in this section take one of the following finite measures, divided by its total mass:
#eq(49)[#smallfrm[$ C_k(n), quad C_k(n) P(n+h), quad C_k(n) C(n+h), quad
 C_k(n) C_k(n+h) $]]
with $h=plus.minus 2$. All these masses are positive for sufficiently large $X$ by Lemmas 3–4 and (42)–(43). At every choice we count $J_1$ at the selected position $n$. Define
#eq(50)[$ c(t)=-integral_t^infinity cos(u) (dif u)/u quad (t>0), quad
 M=2 log(V_1/2)+2c(2xi_0). $]
Here $c(t)$ denotes a function, distinct from the scalar $c$ in (7).

*Theorem 5.* Uniformly on each fixed compact subset of the complex plane,
#eq(51)[$ EE w^(J_1)=exp((w-1)M)(1+o(1)). $]
In particular
#eq(52)[$ EE (-1)^(J_1) simt exp(-2M), quad Prob(J_1=0) simt exp(-M). $]
These are relative estimates even for the small signed average at $w=-1$. They concern the indicated prime range. They make no assertion of parity independence of the remaining large factors.

Under each of the laws in (49), $(Omega(n)-k-M)/sqrt(M)$ tends in distribution to a standard normal. In particular $Omega(n)=(2+o(1))l$ in probability. The term $k$ in the centering cannot be dropped in the normal limit.
#pagebreak()
== Two prime ranges in the same integral

Use $z$ on the lower band as before, and give every prime hit in (48) the additional weight $w$. Put
#eq(53)[$ D(xi)=2 integral_2^(V_1) (1-cos(xi u)) (dif u)/u. $]
Then in the comparison of Lemma 3, on imposing $J=k$ and including the weight $w^(J_1)$ on one side, the main factor at that endpoint becomes
#eq(54)[#smallfrm[$ m_k(w)=25/(pi U k!) integral_RRb (1-cos(U xi/5))
 (exp(-2 I(xi)-V(xi)) V(xi)^k)/(xi^2) exp((w-1)D(xi)) dif xi. $]]
This follows by inserting the extra Euler product as in (29) and extracting the coefficient of $z^k$ as in (38).

To justify the additional labels use degree $floor(l^2)$ for the combined expansion. The reciprocal mass of the primes through $Z$ is $O(l)$, so the bound with $k_0$ as in (25) still saves every logarithmic power. All absolute coefficients for $w$ in a fixed disk are bounded by fixed divisor powers. The new largest combined label has size at most $Z^(l^2+1)=X^(o(1))$, sufficient for (26). The other estimates of Lemma 3 apply, with a fixed power of $L$ now allowed in bounding the Euler products over all frequencies. The frequency cutoff can be chosen correspondingly large.

At a prime both factor counts are zero. In particular, selection of the coefficient at $k>=1$ produces no prime term. For the third law in (49), subtract the second law from the pairing with $W$ on the opposite side. The same scalar $c-1$ as in (42) results. By (9) errors of arbitrary logarithmic order remain so after normalization in all four laws. Therefore
#eq(55)[$ EE w^(J_1) =m_k(w)/m_k(1)+O_(A,B)(L^(-B)) $]
for every $B>0$, with constants also depending on the disk.
#pagebreak()
*Proof of (51).* For $xi!=0$ we have
#eq(56)[#smallfrm[$ D(xi)-M=2c(2abs(xi))-2c(V_1 abs(xi))-2c(2xi_0). $]]
Away from zero this expression is uniformly bounded, and on compact neighborhoods of either maximum $plus.minus xi_0$ it tends uniformly to a continuous function vanishing at that maximum. For $abs(xi)<1$ its absolute value is bounded by $C+2log(1/abs(xi))$, using the logarithmic expansion at zero as in [1, (499)]. The bound also holds when $V_1 abs(xi)<1$, by cancellation of the two logarithms.

Divide (54) by $exp((w-1)M)$. The extra factor in the resulting integral is bounded on any fixed disk of $w$ by $C_1(1+abs(xi)^(-C_2))$. In the complement of the two neighborhoods, reserve a sufficiently large fixed number of powers of $V$ in (54) for integrability at zero. The remainder is exponentially smaller in $k$ than the contribution of the maxima, exactly as on page 10.

On the two neighborhoods the extra factor is uniformly close to one after first shrinking the neighborhoods and then taking large $X$. This comparison is relative to the integral at $w=1$ because $1-cos(U xi/5)$ and all the other factors there are nonnegative. We have proved
#eq(57)[$ m_k(w) exp(-(w-1)M) / m_k(1) =1+o(1) $]
uniformly on each disk. Since $M=O(l)$, the additive error in (55) can be made negligible even after division. This proves (51), and substitution gives (52). #fin
#pagebreak()
== From the middle range to the full rank

For fixed real $t$ apply (51) with $w=exp(i t/sqrt(M))$. Multiplying by $exp(-i t sqrt(M))$ gives the limiting characteristic function $exp(-t^2/2)$ by Taylor expansion. To prove the last assertion of Theorem 5 it remains to show that the number of prime factors above $Z$ is $o(sqrt(M))$ in probability.

Set $sigma=1/200$. At any of the four laws the mean count of primes in $(Z,X^sigma]$ is at most
#eq(58)[$ 4 sum_(Z<p<=X^sigma) 1/p+o(1)=O(log l). $]
Indeed prescribe one further prime $p$ in this interval in the coefficient calculation for $C_k$. It contributes the additional factor
#eq(59)[$ 1/p abs(1-exp(i xi log p/Y))^2 $]
in (38), by splitting the divisors as in (27)–(28). The maxima in (26) increase to at most $X^(0.485+o(1))$. The harmonic comparisons are still valid, since both reduced cutoffs after label removal have exponent at least $0.035-o(1)$. The prime $p$ is uniquely distinguished by being above $Z$. All errors can be summed in absolute value before extracting the coefficient by [1, Lemma 40 and p. 156], with exactly these changes in the bounds on moduli. Now use nonnegativity of the integral in (38) and the upper bound $4/p$ for (59). This proves (58).

There are at most $1/sigma$ remaining prime factors above $X^sigma$. Since $log l=o(sqrt(M))$, Markov's inequality completes the normal limit. Finally $M simt 2 l$, $k=o(l)$ and $k/sqrt(l)$ tends to infinity. #fin
#pagebreak()
= Opposite ranks in the signed comparison

We now compare the ranks of the two arguments in (14). Call $n$ the first and $n+2$ the second. We use two probability measures on the pairs. The first has mass proportional to the positive part of $D_k(n) C(n+2)$ and the second has mass proportional to its negative magnitude.

*Theorem 6.* Under the positive measure both ranks are bounded in probability. Under the negative measure the first has the normal limit in Theorem 5, whereas the second is bounded in probability. More explicitly, for any fixed $0<delta<=1/200$, at each position asserted to have bounded rank the probability of a prime factor at most $X^delta$ has upper limit at most $15delta$.

This gives a comparison between two sets of pairs with very different factor counts. We will then remove parts of both sets with a quantitative bound for the cost relative to $calX$.

*Proof.* Let $p$ be a prime in $(y,X^delta]$. In the main coefficient (21) with $z=1$ the extra factor from $p$ is (59). Let $a_p$ denote this new main coefficient. By replacing $xi$ by $v/U$ and using $abs(hat(rho))<=exp(gamma_"E")$, we obtain
#eq(60)[#smallfrm[$ a_p<=1/(2pi p) integral_RRb abs(hat(f)(v))^2 abs(1-exp(i v log p/L))^2 dif v
 = (50 log p)/(p L). $]]
In fact the squared norm of the difference of two translates of $f$ by distance $u$ is $50u$ for $0<=u<=0.2$. This proves (60) by Plancherel's theorem. Consequently
#eq(61)[$ sum_(y<p<=X^delta) a_p<=50delta+o(1). $]
#pagebreak()
For the unsigned population $C(n)C(n+2)$ the count in the first variable with $p$ prescribed uses $W$ there, since its prime argument is absent. The other factor remains $C$. Thus in units of $calX$, and summed over $p$, the upper estimate for a small factor at this position is
#eq(62)[$ (c-1) H/(L p_I) sum_(y<p<=X^delta) a_p+o(1). $]
This follows as in (42), now using the label in (59) without any color or band weight. The same bound holds at the second position. The positive population of Theorem 6 is a subset of this unsigned population with the same weights. Its total is at least $(15-o(1))calX$ by (41)–(42). Therefore the probability in question has upper limit at most $(4 dot 50)/15 dot delta<15delta$.

For the negative population, (44) allows us to use $C_k(n) C(n+2)$ after normalization. At the first position Theorem 5 then applies directly. The analogue of (62) at the second position has $b_k$ in place of $c-1$, and the error can be taken $o(b_k)$ since the errors in the divisor comparison save every fixed logarithmic power. The mass of this population in pair units is $b_k(c-1)+o(b_k)$. This gives an upper limit of $50delta/4$ for the indicated probability. A rank greater than $1/delta$ forces a prime factor at most $X^delta$. Taking $delta$ small proves boundedness in probability. #fin

== A comparison after removal of two small tails

For fixed $delta$ as above let $P_delta$ be the sum of positive terms in (14) for which both arguments have all prime factors above $X^delta$. Let $N_delta$ be the sum of negative magnitudes with the same requirement only at the second argument. We also require at the first argument of $N_delta$ that $1.9 l<=Omega(n)<=2.1 l$.
#pagebreak()
*Corollary 7.* For any sufficiently small fixed $delta>0$ one has
#eq(63)[$ -401delta <= (P_delta-N_delta-T)/calX <=188delta $]
for all sufficiently large $X$. In particular $P_delta-N_delta>=189delta calX$ along an unbounded sequence for one such $delta$ suffices for infinitude.

*Proof.* At either position (62) bounds the positive loss in pair units by $200delta+o(1)$. For the negative loss at the second position multiply the corresponding bound by $lambda_k-1$ and use $(lambda_k-1)b_k arrow.r 15/4$. The resulting upper limit is at most $187.5delta$. The discarded ranks in the first position cost $o(1)$ in the same units by Theorems 5 and 6. The signed sum decreases by the positive loss and increases by the negative loss. Combining these estimates with (14) gives (63), since the two losses enter with opposite signs. #fin

Thus the positive sum in (63) uses only pairs with both ranks bounded by a fixed constant. For the negative sum one rank is in a moving interval around twice $log log X$ and the other is bounded by that same fixed constant. The first endpoint also has a divisor in one of (15). The upper and lower bounds on the individual losses use no smallness of $T$.

A related assertion is valid with $1.9$ and $2.1$ replaced by any two positive constants strictly bracketing two. We next improve the precision of the comparison by adjusting the coefficient of the rare count after performing the deletion.
#pagebreak()
= A more accurate comparison at a fixed power

There is an alternative to estimating the absolute losses in (63). After removing all small factors on the ordinary side of the comparison, measure the new mass of that side and adjust the coefficient on the rare side. For the sharp integration interval in (4) the product over small prime labels behaves as a mixture of nonnegative multiplicative functions. This allows a sieve with a uniform remainder even though $f$ has jumps.

Use
#eq(64)[$ W_delta(n)=W(n) ind_(P^-(n)>X^delta), quad
 C_delta^(ast)(n)=W_delta(n)-P(n), $]
#eq(65)[$ c_delta=(sum_n W_delta(n))/p_I, quad
 d_delta=(c_delta(c_delta-2))/((c_delta-1)b_k). $]
Here $C_delta^(ast)$ concerns the least prime cutoff and $C_k$ still denotes the selected count in (7). The two supports are disjoint once $X^delta>=y^2$. Define
#eq(66)[$ P_delta=[C_delta^(ast),C_delta^(ast)], quad
 N_delta^(ast)=d_delta [C_k,C_delta^(ast)]. $]
The positive sum coincides with that on page 18. The second sum here uses the new coefficient and initially includes all ranks of the first argument.

*Theorem 8.* Let $0<theta<0.02$ be fixed. For all sufficiently small fixed $delta>0$ and then all sufficiently large $X$,
#eq(67)[#smallfrm[$ abs(P_delta-N_delta^(ast)-T)<=calX exp(-theta/delta log(1/delta)). $]]
Both sums on the left are nonnegative and of order $calX$, uniformly at these small fixed cutoffs. The estimate holds also when the selected endpoint in $N_delta^(ast)$ is restricted by $1.9l<=Omega(n)<=2.1l$.

In particular the small uncertainty in (67) concerns a comparison of a sum on two bounded ranks with one on a bounded rank and a growing rank. The apparent overlap of the sign ranges disappears at a fixed cutoff.
#pagebreak()
== The distribution on prescribed divisors

Fix $theta<sigma<0.02$. For squarefree $r<=X^sigma$ composed of primes above $y$, use the main coefficient
#eq(68)[$ a(r)=integral_RRb product_(p divides r) g_xi(p) dif nu(xi), $]
#eq(69)[#smallfrm[$ dif nu(xi)=U exp(-2gamma_"E")/(2pi) abs(hat(rho)(xi))^2 abs(hat(f)(U xi))^2 dif xi, quad
 g_xi(p)=abs(1-p^(i xi/Y))^2/p. $]]
The mass of $nu$ is $M_X(1)$ and $0<=g_xi(p)<=4/p$. The two labels in a pairing have independent integration variables in their main terms.

Let $W_r'(n)=W(n)ind_(r divides n)$. With errors whose sum of absolute values over the displayed labels is $O_B(X L^(-B))$ for any $B$, we have
#eq(70)[$ sum_n W_r'(n) approx H/L a(r), quad
 [W_r',P] approx (SS p_I)/L a(r), $]
#eq(71)[$ [W_r',W_s'] approx (SS H)/L^2 a(r)a(s), $]
#eq(72)[$ [C_k,W_r'] approx (SS H)/L^2 m_k a(r). $]
The approximation symbol in these three displays denotes only the stated type of error. Either orientation is permitted. The last estimate has a separate label at the other input, so it does not require an independence assumption between two conditions on one integer.

For (70)–(71) apply (27)–(28) directly. The reduced cutoffs start at $X^(0.04-sigma)$ and the largest modulus at one endpoint is at most $X^(0.48+sigma+o(1))$. These bounds retain the strict margins at $0.02$ and $1/2$ required for the harmonic integral and the progression estimate.
#pagebreak()
For (72) truncate the expansion on the selected side as in (25). Use (26) there and the larger modulus on the opposite side. Their product is at most $X^(0.96+sigma+o(1))$. The omitted cross factors and the error in (25) are still negligible after summing labels with any fixed divisor powers by Cauchy's inequality and the divisor moments. Extract the coefficient at $k$ as in Lemma 3. This proves all three comparisons.

== A uniform sieve for the mixture

Take $s=sigma/delta$ sufficiently large. We describe upper and lower polynomials for absence of prime factors in $(y,X^delta]$. Their divisor coefficients are bounded by a fixed divisor power, independent of $xi$, and the divisors have size at most $X^sigma$. On the multiplicative densities $g_xi$ their sums both equal
#eq(73)[#smallfrm[$ (1+O(E_s)) product_(y<p<=X^delta)(1-g_xi(p)), quad
 E_s=exp(-(1-o(1))s log s). $]]
Here the $o(1)$ tends to zero as $s$ tends to infinity, and the bound is uniform in $xi$ and in all sufficiently large $X$. We specify an upper envelope for the error below.

Put $b=1/log s$. Partition the primes in question into
#eq(74)[$ X^(delta b^(i+1))<p<=X^(delta b^i), quad i>=0, $]
intersecting each range with $p>y$. For each nonempty band the sum of the local probabilities is at most $C(1+log(1/b))=:H_s$, by Mertens' theorem. Since all probabilities are below $4/y$, the probability of no hit in the independent model of one band is at least $exp(-2H_s)$.

Choose the largest even $K$ with
#eq(75)[$ K/(1-b)+(2b)/(1-b)^2<=s. $]
Then $K=(1-o(1))s$. In band $i$ use upper and lower Bonferroni polynomials $U_i,L_i$ through degrees $K+2i,K+2i-1$.
#pagebreak()
Writing $I_i$ for the indicator of no hit, we have $U_i>=I_i>=L_i$ and $I_i>=0$. Thus an upper and a lower bound for the simultaneous event are
#eq(76)[$ U_*=product_i U_i, quad
 L_*=U_*-sum_i(U_i-L_i)product_(j!=i)U_j. $]
Only nonempty bands enter. The lower bound follows by telescoping $product U_i-product I_i$. On any subset the upper coefficient is its inclusion and exclusion sign if all degree tests pass, and zero otherwise. In the lower polynomial this coefficient is multiplied by one minus the number of saturated bands. Thus the lower coefficients can exceed one in absolute value. They are bounded by a divisor power, which suffices in (70)–(72). Equation (75) gives the asserted support for both polynomials.

In the independent probability model of a given frequency the ratio of the expected difference $U_i-L_i$ to the no-hit probability in its band is at most
#eq(77)[$ exp(2H_s) H_s^(K+2i)/(K+2i)!. $]
Their sum is bounded by $2 exp(2 H_s) (exp(1)H_s/K)^K$ for large $s$. This is of the form $E_s$ in (73). Independence across bands, (76) and $1+u<=exp(u)$ now prove (73). For a pair of inputs use the product of the uppers, subtracting the two single corrections as in (76). The same uniform error applies to each pair of frequencies.

The integral (68) is nonnegative, and all arithmetic sources in (70)–(72) are nonnegative. Consequently we may average these bounds directly. In particular no absolute integral of an Euler product growing at high frequencies is needed.
#pagebreak()
== Calibration by the observed mass

Use the abbreviation
#eq(78)[$ m_delta=integral_RRb product_(y<p<=X^delta) (1-g_xi(p)) dif nu(xi). $]
We have $m_delta<=M_X(1)$, and by the union bound and (60)–(61),
#eq(79)[$ M_X(1)-50delta-o(1)<=m_delta. $]
In particular $m_delta$ stays bounded away from two for the small cutoffs considered here. Equations (70)–(76) give, for any fixed $B>0$,
#eq(80)[$ c_delta=H/(L p_I)m_delta+O(E_s+L^(-B)), $]
#eq(81)[#smallfrm[$ [C_delta^(ast),C_delta^(ast)]/calX=c_delta^2-2c_delta+T/calX+O(E_s+L^(-B)), $]]
#eq(82)[#smallfrm[$ [C_k,C_delta^(ast)]/calX=b_k(c_delta-1)+O(b_k E_s+L^(-B)). $]]
Indeed (81) follows by expanding the two prime subtractions after applying the bounds for the nonnegative sums. In (82) the multiplier $m_k$ in (72) is nonnegative by (38), and the relative error in sifting the opposite argument is uniform in the frequency. This supplies the factor $b_k$ on the error $E_s$.

Choose $B$ sufficiently large in terms of $A$. The subtraction in (66) now costs $O(E_s)+o(1)$ in pair units by (9). Since $theta<sigma$, this proves (67) in the indicated order of limits. Restoring the central rank restriction costs $o(1)$ in the same units by Theorem 5 for $C_k C$, since $C_delta^(ast)<=C$. This proves Theorem 8. #fin
#pagebreak()
= Transfer to products of a bounded number of primes

There is a stronger form of (82). Fix $0<delta<1/2$. On squarefree products of primes above $X^delta$ in $I$ let $G$ be a bounded weight defined separately at each rank. As a function of the ordered logarithmic exponents of the factors, take it to be uniformly Lipschitz on each cell of a fixed finite arrangement of affine hyperplanes. The constants in these planes may depend on $X$ and their nonzero normals are fixed. Set $G=0$ elsewhere and put $g=sum_n G(n)/p_I$.

*Proposition 9.* For every fixed $B>0$, at both orientations,
#eq(83)[$ [C_k,G]/calX=b_k g+O_(A,B,G)(L^(-B)). $]
In particular (82) holds without the term $O(b_k E_s)$ for any such fixed $delta$. The formula also permits intervals of prime factors and prescribed ranks on the opposite integer.

*Proof.* Use the expansion of the selected argument in Lemma 3. All its moduli are less than $X^0.49$ and the absolute multiplicities are bounded by fixed divisor powers. Since the opposite input is odd, remove the prime two from the small sieve of the selected input, retaining its prescribed odd parity. The progression discrepancy on $G$ satisfies [1, (300)] up to exponent $0.49$, with the changes below.

At each rank take all ordered tuples and divide by the factorial after symmetrizing the weight. The number of slots is bounded by $1/delta$. For one prime use maximal Bombieri–Vinogradov and partial summation separately on the intervals. For two or more, split one prime from the others as in [1, pp. 93–94]. Use a relative mesh of width $L^(-K)$ and freeze the weight in each retained box.
#pagebreak()
For a box meeting an affine boundary, hold all but one slot with nonzero coefficient fixed. The last prime is in a relative interval of length $O_G(L^(-K))$, with reciprocal mass $O_G(L^(-K)+X^(-delta))$ by summation over integers. Summing the other slots by reciprocal mass and using that the product is at most $X$ bounds the number of tuples by $O_G(X(L^(-K)+X^(-delta)))$. Repeated primes cost $O_G(X^(1-delta))$ tuples. The absolute cost in the discrepancy, summed over the moduli, is bounded per input $n$ by a fixed power of
#eq(84)[$ L tau(n)tau(n+h), quad h=plus.minus 2. $]
Indeed a contributing modulus divides $n+h$ in the progression term, and the reciprocal totients with divisor powers cost a logarithmic power. Thus Cauchy's inequality and divisor moments absorb the discarded strips, the product endpoints and the approximation of the weight, for sufficiently large $K$.

For each retained box use the bilinear estimate as in [1, (31)–(32), (300)], with the prime in an interval satisfying Siegel–Walfisz. A fixed divisor power on the moduli is allowed by Cauchy's inequality, the trivial progression bound and the reciprocal divisor moments. The correction from moduli sharing a prime with $n$ is negligible, since each prime factor exceeds $X^delta$ and the sum of reciprocal totients over its multiples saves that prime up to logarithms.

The principal computation is now identical to (23) with $p_I$ there replaced by $sum G$. Coefficient extraction and (30) prove (83). The weight in (64) satisfies the stated regularity by (16)–(17). #fin

This argument controls either one of the two mixed counts. It leaves the positive count in (81) to be estimated separately.
#pagebreak()
= A least prime factor test on one population

The new test concerns the least prime factor of a composite weighted by the upper linear sieve. Even in the smaller class every prime factor exceeds a fixed power at each choice of parameters.

Write $x=X/2$ and fix
#eq(85)[$ 0.59<=theta<3/5, quad D=x^theta, quad z_t=x^t, quad t in {eta,2eta}. $]
Take $eta>0$ sufficiently small in terms of $theta$. Let $calD_t$ consist of the squarefree integers with decreasing prime list $p_1>dots>p_j>z_t$ satisfying
#eq(86)[$ p_1 dots p_(i-1) p_i^3<D quad (i<=j, i "odd"). $]
Include one. Let $R_t$ indicate the integers of $I$ rough through $z_t$, without a squarefree condition. Define
#eq(87)[$ U_t(n)=sum_(d divides n, d in calD_t) mu(d), quad F_t=mu^2 R_t U_t, $]
#eq(88)[$ B_t=F_t-P, quad m_t=(sum_n F_t(n))/p_I, quad tau_2=T/calX. $]
All divisors in (86) are below $D$ and their primes are below $D^(1/3)$. The upper rule gives $U_t>=0$. At primes of $I$ we have $F_t=1$.

Write $B=B_eta$ and form the selected class
#eq(89)[$ A_0=B_eta-B_(2eta)=B ind_(z_eta<P^-<=z_(2eta)). $]
On the support of $R_(2eta)$ both divisor sums coincide. Thus $0<=A_0<=B$. Both weights can be evaluated directly on composites. Let $a=m_eta-m_(2eta)$.
#pagebreak()
== The limiting ratio

Write $E$ for an error whose absolute upper limit as $X$ tends to infinity at fixed $eta,theta$ is $O_(theta,J)(eta^J)$ for every fixed $J>0$. Each occurrence may be different. Let $m=m_eta$ and put
#eq(90)[$ q=(sum_n A_0(n))/(sum_n B(n)), quad r=([A_0,B])/([B,B]), quad s=([A_0,A_0])/([B,A_0]). $]

*Theorem 10.* With the distribution inputs of [3, Lemma 31] and [4, Propositions 4.4 and 5.2], all denominators in (90) are positive for sufficiently small fixed $eta$ and then sufficiently large $X$. We have
#eq(91)[$ r/q=(m-1)^2/(m(m-2)+tau_2)+E, quad s/q=1+E. $]
Both orientations are allowed. In the successive limits $X$ large and then $eta$ small, $m$ tends to $2/theta$ and $q$ tends to zero. For sufficiently small fixed $eta$ and then sufficiently large $X$ we have $a>=eta^14$.

If the twin primes are finite, the successive limiting value of $r/q$ as $theta$ finally increases to $3/5$ is
#eq(92)[$ ((10/3-1)^2)/((10/3)(10/3-2))=49/40. $]
The same holds for $r/s$. Choose $theta$ sufficiently close to $3/5$ and then $eta$ sufficiently small. At all sufficiently large scales,
#eq(93)[$ r/q<=6/5 quad ==> quad T>0.09 calX. $]
Indeed the limiting lower bound given by the inequality in (93) is $5/54$. The strict difference between this number and $0.09$ permits the stated choice of parameters.
#pagebreak()
== Size of the least factor class

*Lemma 11.* For the parameters in (85), in the stated order,
#eq(94)[$ eta^14<=a ll_theta eta log(1/eta). $]
If $A_0(n)>0$ then
#eq(95)[$ Omega(n)>1+(2 log(theta/(6eta)))/(log 3). $]

*Proof.* Let $p$ be the least prime factor. Pairing divisors with and without $p$ gives the exact identity on squarefree composites with $p>z_eta$,
#eq(96)[$ B(n)=sum_(d divides n/p,d in calD_eta,2 divides omega(d)) ind_(d p^3>=D). $]
Indeed only the even prefixes with failure of the next odd test remain [3, Lemma 30]. For any witness $d$ with $2j$ slots set $r_0=theta$ and subtract from it the exponents to base $x$ of successive pairs of primes of $d$. If $r_i$ remains after $i$ pairs, each of the next two exponents is below $r_i/3$. Hence $r_j>theta/3^j$ for $j>0$. The last test gives $r_j<=6eta$ on (89), proving (95).

For a lower bound let $j$ be the nearest integer to $log(theta/(2.5eta))/log 2$, and put
#eq(97)[$ w=(2.5eta/theta)^(1/j), quad h_i=theta w^i. $]
Take $eta$ small enough that $0.495<=w<=0.505$. Maintain $0.996h_i<=r_i<=1.004h_i$. Choose each next pair of prime exponents $u,v$ by
#eq(98)[$ 0.266<=u/h_i<=0.270, quad 0.996 h_(i+1)<=r_i-u-v<=1.004 h_(i+1). $]
#pagebreak()
Then $0.218<v/h_i<0.246$. All pairs are strictly ordered, both internally and across successive pairs, and $3u<r_i$. The last $v$ exceeds $1.07eta$. Choose the exponent of $p$ in $(1.01eta,1.04eta]$. Since $r_j<=2.51eta$, this gives the last condition in (96). Complete $d p$ to $n=d p Q in I$ with a prime $Q$. Its exponent exceeds $0.39$ and so it is the largest prime, and the construction counts distinct integers.

At fixed $eta$ the reciprocal mass of the choices for each pair is greater than $10^(-4)$ for large $X$. Indeed the limiting lower bound is
#eq(99)[$ log(0.270/0.266) (0.008 dot 0.495)/(0.246) > 0.0002 $]
by reciprocal prime summation, uniformly over the preceding choices. The reciprocal sum over $p$ is bounded below by a positive constant. The prime number theorem supplies at least $x/(2d p L)$ primes $Q$ for each choice. This proves $a gg 10^(-4j)$, sufficient since $4 log(10)/log 2<14$.

For the upper estimate use the comparison of [3, (364)–(368)] with the following parameters in that ordinary count only. Set $sigma_0=K eta log(1/eta)$ and $Y_0=x^(theta+2sigma_0)$. The relative error of the fundamental lemma [5] is $O(exp(-c_1 sigma_0/(2eta)))$. Its absolute cost in prime units is at most a constant times this quantity times $eta^(-2)$, using
#eq(100)[$ V_t=product_(p<=z_t)(1-1/p), quad sum_(d in calD_t) 1/d ll 1/eta, quad L V_t ll 1/eta. $]
#pagebreak()
Take $K$ sufficiently large for the error to be $O(eta^2)$. On both intervals the principal coefficient is
#eq(101)[$ M_t=L V_t sum_(d in calD_t) mu(d)/d. $]
In the shorter interval $(Y_0/2,Y_0]$ multiply the rough weight by $1-lambda(n)$, with $lambda$ the Liouville function. This preserves nonnegativity before the small sieve. After expansion each modulus is at most $Y_0 x^(-sigma_0)$, so the part containing $lambda$ is negligible by complete multiplicativity and the prime number theorem estimate for its sums. The primes alone supply a lower coefficient $2/(theta+2sigma_0)$. The full upper rule through $D^(1/3)$ dominates (87) on the original interval and gives coefficient $2/theta$. Thus
#eq(102)[$ 2/(theta+2sigma_0)-O(eta^2)-o_eta(1)<=m_t<=2/theta+o_eta(1). $]
Here and below $o_eta(1)$ tends to zero at fixed $eta,theta$. This proves (94). #fin

== A correlation of the two upper weights

*Lemma 12.* With the inputs of Theorem 10, for $t,v in {eta,2eta}$,
#eq(103)[$ m_t=M_t+E, quad [P,F_t]/calX=[F_t,P]/calX+E=m_t+E, $]
#eq(104)[$ [F_t,F_v]/calX=m_t m_v+E. $]
The two levels in (104) can have sum exceeding one. We give details because applying the Chinese remainder theorem directly to both expanded large divisor sums would produce an excessive rounding error.
#pagebreak()
*Proof.* Work throughout with
#eq(105)[$ sigma=sqrt(eta)/4, quad 0<delta<10^(-5), quad theta<3/5-50delta, quad sigma<delta/10, $]
choosing $delta$ before $eta$. We can drop squarefreeness at the start of each calculation for (103)–(104). There are $O(X/x^eta+sqrt(X))$ affected inputs, and the large divisor weights are bounded at fixed $eta$. Removing this restriction allows repeated factors of the cofactor of each divisor in (86). Endpoint shifts cost a bounded number of inputs.

The comparison for $m_t$ follows as for (101) with $sigma$ replacing $sigma_0$. All fixed powers of $1/eta$ times $exp(-c_2 sigma/(2eta))$, for $c_2>0$, are errors of type $E$. For a prime at one position use [3, pp. 99–100] on the other. A small odd prime has density $1/(p-1)$ in the progression main term. Its product through $z_t$ gives
#eq(106)[$ product_(2<p<=z_t)(1-1/(p-1))=(SS+o_eta(1)) V_t. $]
For a large divisor the replacement of $1/ph(d)$ by $1/d$ is harmless by (100), since its prime factors exceed $x^eta$ and there are boundedly many at fixed $eta$.

For clarity, the prime discrepancy proof in [3] at $0.593$ works at (105). The threefold Heath-Brown expansion [6, (171)] uses a slot of exponent between $3delta$ and $1/3+delta$ when present, after the auxiliary roughness restriction. The coefficient conditions and removal of the complementary divisor weights are checked in [6, pp. 17–19]. The allocation is as in [4, Proposition 5.2] with room for the small modulus.
#pagebreak()
Otherwise there are one or two long free variables. The modulus stays below $x^(5/8)$, so the errors of [6, (174)] are power savings. The local computation gives $M_t+E$ before (102) is invoked. This distinction is needed since (102) alone has insufficient precision to divide by $a$.

== The empty list at the first position

In (104) expand only $U_t$ at the first position. The empty list contributes $[R_t,F_v]$. Sieve the small prime restrictions on $n$ and $n+2$ together, retaining $U_v(n+2)>=0$ until after making the two comparisons. The forbidden classes are zero through $z_t$ and $-2$ through $z_v$, with one common class modulo two. Their local avoidance product is
#eq(107)[$ (SS+o_eta(1)) V_t V_v. $]
Indeed the factors through the smaller limit are $1-2/p$ at odd primes, and those in the remaining range are $1-1/p$.

Use the dimension two fundamental lemma [5] through the larger limit at level $x^sigma$. On expanding $U_v$, the condition $d divides n+2$ for $d in calD_v$ has density $1/d$. A small modulus $e$ coprime to $d$ has at most $2^omega(e)$ residue choices. If $e$ shares a prime with $d$, that prime exceeds $z_v$ and its forbidden class is zero on $n$, so the simultaneous term vanishes. Removing the corresponding independent terms costs at most
#eq(108)[$ ll 1/d sum_(p divides d) sum_(e<=x^sigma,p divides e) 2^omega(e)/e ll_eta L^2/(d x^eta) $]
in density. Rounding costs $O(x^(theta+sigma)L^2)$ in total. Thus (100) and (107) give
#eq(109)[$ [R_t,F_v]/calX=(sum_n R_t(n))/p_I dot M_v+E, $]
using the ordinary fundamental lemma on $R_t$.
#pagebreak()
== The nonempty lists

Split the remaining lists of $U_t$ according to the sign of $mu(d)$. Each part, taken positively with $R_t$, has ordinary mass $O(eta^(-2)p_I)$ for large $X$. To see this, sieve the source through $z_t$ on multiples of each $d$ at level $x^sigma$ and sum using (100). The rounding errors cost $O(x^(theta+sigma))$. This polynomial bound permits both comparisons below.

For either part use the small upper and lower weights on the target, keeping its $U_v$ nonnegative until the comparison. Only odd primes need be used since the source is odd. For each target modulus $q=e d'$, with $e<=x^sigma$ supported on small odd primes through $z_v$ and $d' in calD_v$, subtract the principal term
#eq(110)[$ ind_((n,q)=1)/ph(q) quad "from" quad ind_(n equiv -2 mod q). $]
In that principal term the coprimality condition can then be removed. Each source input has boundedly many prime factors, all exceeding $x^eta$. The sum of reciprocal totients over moduli sharing one of them is $O_eta(L^2/x^eta)$ since $e,d'$ are uniquely recoverable from $q$. Thus by (106) the main contribution of each part in pair units equals its ordinary mass in prime units times $M_v$, up to $E$.

To bound the discrepancy, retain the exact roughness at the first position. Write the largest prime of its nonempty divisor list as $p$ and the input as $n=p b$. On separated boxes the coefficient of $p$ is a prime indicator on an interval, and the coefficient of $b$ counts the remaining listed primes dividing $b$, with $P^-(b)>z_t$. This coefficient is bounded at fixed $eta$ by unique factorization. No primality or smoothness of the unlisted cofactor is required.
#pagebreak()
== Allocation at the smallest source primes

Let $N$ be the dyadic size of $p$ and $u=log N/log x$. We have $eta-o(1)<=u<=theta/3$. For three target groups of exponents $v_1,v_2,v_3$, [4, Proposition 4.4] requires
#eq(111)[$ v_1<u, quad 2u+v_2+2v_3<1, quad 2u+5v_2+2v_3<2 $]
with fixed positive margins. The prime coefficient satisfies [4, Definition 4.3] by Siegel–Walfisz as in [1, p. 34]. In particular $x^eta$ eventually exceeds the required roughness limit.

When $u>=delta/2$, use [4, Proposition 5.2] on $d'$ with parameter $delta/5$. The three inequalities have slack $delta/5$ before inserting $e$. Place $e$ in group one by (105).

When $u<delta/2$, use the same proposition with parameter $delta$ at the auxiliary size $x^(2delta)$. This gives $d'=d_1 d_2 d_3$ with $d_1<=x^delta$. Now use the groups
#eq(112)[$ 1, quad d_2, quad d_1 d_3 e. $]
Compared with the auxiliary inequalities, the change in either of the last two left sides of (111) is at most
#eq(113)[$ 2(u-2delta+delta+sigma)<-delta+2sigma<0. $]
The first inequality has margin at least $eta/2$ for large $X$. Thus both allocations permit the losses of [4, (4.15)] with a sufficiently small fixed parameter. This step avoids the incompatible requirement $sigma<eta$ at the smallest prime slot.
#pagebreak()
== Separation and summation

At fixed $eta$ partition all listed primes in the source and target into relative intervals of width $L^(-K)$. Discard boxes meeting a tie or a cubic boundary within either list. Summing one prime last gives reciprocal loss $O_eta(L^(-K)+x^(-eta))$ for the list, since all other slots have bounded reciprocal mass. Such a list divides the corresponding input, so the number of exceptional inputs is at most $O_eta(X(L^(-K)+x^(-eta)))$ on that side.

On the source side use (84) and Cauchy's inequality for the discarded inputs and for product endpoint strips of $p b$, after subdividing $b$ as well. On the target side each disputed large divisor $d'$ and small modulus $e$ costs $O_eta(X/(e d'))$ in the progression and at most a further logarithmic factor in the principal sum. These estimates allow any fixed logarithmic saving by choice of $K$.

On every retained box the order and all cubic tests are constant. Choose the groups using one representative. The margins in (111) persist throughout the box and under dyadic subdivision. The target group products identify their listed slots because the intervals are disjoint within each list. The small divisor is identifiable by its prime range even in (112). Thus each target coefficient is bounded by one, with the unit group permitted. We may divide the complementary source coefficient by a constant depending on $eta$. The number of boxes is bounded by a fixed power of $L$ at fixed $eta,K$.

Apply [4, Proposition 4.4] with residue $-2$ on each box and logarithmic saving chosen after the subdivision. This bounds the sum of discrepancies in (110). Restoring the signs and adding (109) gives (104). All arguments are unchanged for the reversed shift. #fin
#pagebreak()
== Proof of the frequency comparison

*Proof of Theorem 10.* Expanding each of $B_t$ and $B_v$ in Lemma 12 gives
#eq(114)[$ [B_t,B_v]/calX=(m_t-1)(m_v-1)-1+tau_2+E. $]
The last two main terms are independent of both cutoffs. In particular
#eq(115)[$ [B,B]/calX=m(m-2)+tau_2+E. $]
Taking a difference in either index and then in both gives
#eq(116)[$ [A_0,B]/calX=a(m-1)+E, quad [B,A_0]/calX=a(m-1)+E, $]
#eq(117)[$ [A_0,A_0]/calX=a^2+E. $]
Since $m$ stays bounded away from two, Lemma 11 proves positivity of the denominators. Errors of type $E$ retain that property upon division by $a$ or $a^2$. Now $q=a/(m-1)$ exactly, proving (91). Apply (102) and then (92) to obtain the claims at the limiting level. #fin

The comparison also gives a sign constraint inside the pairs. Under the measure proportional to $B(n)B(n+2)$ let $J_-$ and $J_+$ indicate the band in (89) at the two positions. From (115)–(117),
#eq(118)[$ ("Cov"(J_-,J_+))/(EE J_- dot EE J_+)=(tau_2-1)/(m-1)^2+E. $]
Here $tau_2$ is bounded by the ordinary upper sieve. In the successive limits under finiteness, the normalized covariance tends to $-9/49$. Since the band probability tends to zero, a small absolute covariance alone would not decide (93).
#pagebreak()
= Separating products of two primes

Let $S_b$ indicate squarefree products $p q in I$ with $p<q$ and $p>=x^b$. We keep $F_eta$, $B$, $m$ and the error notation from (85)–(91). Write $s_b=sum_n S_b(n)/p_I$.

*Proposition 13.* With the same inputs as Theorem 10, for each fixed $b$ with
#eq(119)[$ theta/3<=b<1-theta $]
one has
#eq(120)[$ [S_b,F_eta]/calX=m s_b+E, quad [F_eta,S_b]/calX=m s_b+E. $]
Here $s_b=log((1-b)/b)+o_eta(1)$. In particular at $b=2/5$ the two coefficients tend in the successive limits to $(10/3)log(3/2)$. This covers the entire central interval of smaller factors in one count.

*Proof.* At rank two, (96) allows only the empty divisor, hence the rank two part of $F_eta$ is exactly $S_(theta/3)$. At rank three and higher, the least prime has exponent at most $1/3+O(1/L)$. Use it as the selected prime slot in (110)–(113). The rank and the least prime are separated by listing all prime factors in decreasing order. Discard boxes meeting an ordering or cubic boundary as on page 36. The finite number of divisor choices at fixed $eta$ and the nonnegative total input $F_eta$ permit the two target comparisons, with ordinary source mass bounded by $m$.

This gives (120) with $S_b$ replaced by $F_eta-P-S_(theta/3)$ and the corresponding ordinary mass. The small-slot argument applies up to $1/3+O(1/L)$ by [4, Proposition 5.2]. Subtract the rank three and higher terms and the prime in (103) from (104). The result is (120) at $theta/3$.
#pagebreak()
It remains to subtract $S_(theta/3)-S_b$. For the part where the smaller exponent $u$ is at most $1/3$, use the same prime slot. For $1/3<=u<=b$ use two groups for the large modulus primes, with capacities
#eq(121)[$ u-epsilon, quad theta-u+epsilon. $]
At zero $epsilon$ the last two left sides in (111) are $theta+u<1$ and $5theta-3u<2$. These strict inequalities have uniform slack by (85) and (119). Choose $epsilon$ small, then take $eta$ so small that the extra divisor of exponent at most $sigma$ fits in group one with slack.

At every index of the decreasing modulus list one has
#eq(122)[$ p_1 dots p_(i-1) p_i^2<D. $]
At an even index this follows from the preceding odd test. Thus the two unused capacities sum to more than twice the next exponent at every insertion, and at least one group can receive it. The argument of page 36 completes the subtraction at both orientations. The ordinary coefficient follows from the prime number theorem by summing $1/(u(1-u))$ in integral form over $[b,1/2]$. #fin

The argument recovers the central interval by subtraction. It does not assert the same accuracy on each subinterval with both ends above $1-theta$. For example, the direct two-group argument loses its first strict inequality there.

For every $b$ in (119), (120) gives an exact alternative up to $E$,
#eq(123)[$ [S_b,B]/calX=m s_b-[S_b,P]/calX+E. $]
Keeping track of the prime term is essential. A relative estimate for the left side cannot be inferred just by conditioning on the semiprime factor sizes.
#pagebreak()
== How much the known rows determine

One can test the logical strength of these estimates without assuming a conjecture on prime pairs. Split $F_eta$ into $P$, $A_0$ and the remaining composite population $B-A_0$. Their masses in prime units are $1,a,d$, with $d=m-1-a>1$ for the parameters above.

*Proposition 14.* There is a symmetric nonnegative table of pair masses with prime cell zero which satisfies the main terms of (103)–(104), (115)–(117) and (120) simultaneously. The table also allows any subdivision of the last class into parts of prescribed nonnegative mass.

*Proof.* In the stated order take the table in pair units
#eq(124)[$ mat(0,a,d+1; a,a^2,a d; d+1,a d,d^2-1). $]
Each row sum equals the corresponding ordinary mass times $m$. The middle row is exactly the product of its ordinary mass and the vector of ordinary masses. Removing the middle row or column gives the mixed totals at the second cutoff, as $F_(2eta)=F_eta-A_0$. Removing the first row or column gives the corresponding composite comparisons.

For a subdivision with masses $d_i$ split the last row proportionally by $d_i/d$ and the last column independently in the same way. Every new row still has sum $m d_i$. By (95) the semiprimes are outside $A_0$ for small $eta$. Subdividing at any finite family of the cutoffs (119) therefore supplies all the corresponding row and column identities in (120). #fin

This is an obstruction to inference from the displayed totals alone. No realization by the integers is asserted. In particular, further subdivision followed only by a proof of the same row totals cannot by itself force (93). An estimate inside a row must use additional arithmetic information.
#pagebreak()
= An integer comparison with a two-rank target

We combine the sixth-root bounds of [3] with a short divisor sum related to [7]. In this section put
#eq(125)[$ beta=sqrt(log l)/l, quad Z_*=X^beta, quad D_*=X^0.499. $]
In $I$ let $C_*$ indicate squarefree integers with two or three prime factors, all above $X^(1/6)$. At the first argument use the signed integer
#eq(126)[$ K_*(n)=-ind_(n in I," squarefree",P^-(n)>Z_*,Omega(n)>=3) S_(D_*)(n). $]
It uses at most $1/beta=o(l)$ prime factors, and every prime factor of a contributing input is below $X^0.501$. Indeed if the largest is at least this large, all divisors of the complementary cofactor occur in the sum and cancel.

Write
#eq(127)[$ M=[K_*,C_*], quad N=[C_*,C_*], quad k_*=(sum_n K_*(n))/p_I, quad c_*=(sum_n C_*(n))/p_I. $]

*Theorem 15.* With the inputs of [3, Theorem 13 and Lemma 15], for all sufficiently large $X$,
#eq(128)[$ M+T>2.8978 calX, quad N-T<5.23351 calX. $]
Consequently
#eq(129)[$ 11 M<=6 N quad ==> quad T>0.0279 calX. $]
The same holds with $M=[C_*,K_*]$. All primality decisions used in forming these two integers are on factors of composites. The numerator $M$ includes signs. No normalized frequencies have to be estimated to apply (129).
#pagebreak()
== Transferring a short sum across the gap

Let $E_*$ indicate squarefree products of two primes both greater than $D_*$ in $I$. Then
#eq(130)[$ K_*=P+E_*-V_*, quad V_*(n)=ind_(n in I," squarefree",P^-(n)>Z_*) S_(D_*)(n). $]
Each semiprime has at most one factor at most $D_*$, since $D_*^2<X/2$ eventually. If exactly one such factor occurs, the divisor sum cancels. This proves (130) also when roughness excludes the semiprime.

For any fixed $J>0$ we claim
#eq(131)[$ sum_n V_*(n), quad [V_*,C_*], quad [C_*,V_*] =O_J(X L^(-J)), $]
where the bound applies separately to each expression. We detail the cutoff because the exponent of $Z_*$ is larger than that in (2).

Discard nonsquarefree inputs in the rough population at negligible cost, or equivalently drop the squarefree restriction in $V_*$. The exception has size $O(X/Z_*+sqrt(X))$ before divisor weights. In the divisor sum retain only $d$ with $P^-(d)>Z_*$. Expand the roughness indicator by inclusion and exclusion, stopping before products of primes up to $Z_*$ exceed $X^sigma$ with $sigma=0.0005$.

For clarity, one may keep exactly the terms of size at most $X^sigma$ from the full expansion. A discarded divisor forces the presence of a divisor $r$ with
#eq(132)[$ X^(sigma-beta)<r<=X^sigma, quad p divides r ==> p<=Z_*. $]
Multiply its prime factors in order until first passing the lower limit. The product then meets (132).
#pagebreak()
Take $v=log(1/beta)/(beta L)$. Bounding the exceptional inputs by reciprocal summation over squarefree $r$ gives
#eq(133)[#smallfrm[$ X X^(-(sigma-beta)v) product_(p<=Z_*)(1+p^(v-1))
 <= X exp(-((sigma-beta) log(1/beta))/beta+O(l+1/beta)). $]]
Indeed $p^v-1<=(1/beta-1) log p/log Z_*$ by convexity. Sum using Mertens' estimates. Since $log(1/beta)/beta simt l sqrt(log l)$, the right side saves all fixed logarithmic powers. Cauchy's inequality and divisor moments absorb the absolute multiplicity of the discarded sums.

Each remaining modulus $e d$ is below $X^0.4995$ up to equality, and $e,d$ are uniquely determined by their prime ranges. In the paired case use (300) of [1] with the fixed rank changes of Proposition 9. The proof applies to exponent $0.4995$ since (300) allows $0.4998$. In the small-prime sum use just odd primes on a translate of the odd source, so that the residue is reduced.

In each principal term the large divisor contributes
#eq(134)[$ sum_(d<=D_*,P^-(d)>Z_*) mu(d)/d=rho(0.499/beta)+O_J(L^(-J)). $]
With a totient in place of $d$ the change is negligible, as all prime factors exceed $Z_*$. The other divisor sum costs at most a logarithm in either case. For (134) use the proof of [1, (432)] with $log Z_*$ in place of $Y$. The reciprocal prime measure has smaller error and the scaled range is shorter. The Dickman term saves arbitrary logarithmic powers by the factorial bound, as in (133). Thus (131) holds.
#pagebreak()
== The sign of the terminal correction

Equations (130)–(131) give
#eq(135)[$ M=[P,C_*]+[E_*,C_*]+O_J(X L^(-J)). $]
The second count is nonnegative. In particular it need not be bounded from above to prove (128). Let $R_*$ indicate all squarefree inputs rough through $X^(1/6)$ and $D'=R_*-P-C_*$. By [3, (111), (112), (120)] the ordinary mass of $D'$ in prime units is at most $0.07564+o(1)$ and
#eq(136)[#smallfrm[$ (T+[P,C_*])/calX=([P,R_*]-[P,D'])/calX
 >=3.149954-10/3 dot 0.07564-o(1). $]]
The constant before the error exceeds $2.8978206$. This proves the first inequality. For the other, (117)–(120) of [3] give the upper expression
#eq(137)[$ 3.545952 dot 2.29313-3.149954+10/3 dot 0.07564 $]
up to a vanishing error. The endpoint convention in [3] changes the corresponding counts by $O(1)$ and the reference changes by a factor tending to one.

With the upper bound $5.23351$ from [3, Theorem 13], (128) yields
#eq(138)[$ 17T>6N-11M+(11 dot 2.8978-6 dot 5.23351) calX. $]
The last coefficient is $0.47474$. Dividing by seventeen proves (129). #fin

The direction of the comparison matters twice. The terminal semiprime correction increases $M$ in (135). The desired upper bound on $M$ then forces the prime contribution in (136) to come in part from twins.
#pagebreak()
== A necessary discrepancy beyond semiprimes

By (130)–(131) and ordinary prime summation,
#eq(139)[$ k_*=1+log(501/499)+o(1), quad c_*<=2.29313+o(1). $]
In particular $k_* c_*<2.30231$ eventually. It follows that, with the same inputs,
#eq(140)[$ (M+T)/calX-k_* c_*>0.5954. $]
This yields a second sufficient inequality on unbounded scales,
#eq(141)[$ M<=5/4 k_* c_* calX quad ==> quad T>0.019 calX. $]
Here the reference uses the signed mass $k_*$, without absolute values.

There is also a classical comparison. In (136) replace the two estimates by the lower linear sieve at ratio approaching three on a prime source and the upper linear sieve through the sixth root on the source $D'$. Both use a level tending to one half from below, with the product distribution argument of Proposition 9 on ranks four and five. All prime factors of the latter exceed the sixth root, so the summed local coprimality corrections cost a power saving. This gives
#eq(142)[$ (M+T)/calX>=4log 2-4 dot 0.07564-o(1)>2.4700 $]
for sufficiently large $X$, and hence a lower bound of $0.1676$ in (140) with classical inputs only.

Consequently a model in which all departures from the product of the two ordinary masses occur only when *both* ranks are at most two cannot meet (142) under finiteness. The first argument in $M$ has rank at least three. A model which assigns it product mass even after weighting by (126) would give $M/calX=k_*c_*+o(1)$. This conclusion concerns those weighted sums. Rank counts alone need not determine them.
#pagebreak()
== Where the negative mass must occur

Write $K_j$ for the restriction of $K_*$ to rank $j$, and let $s_0=log(501/499)$. The restriction to rank three has a fixed sign, whereas the higher odd ranks together must have negative total mass.

*Proposition 16.* In ordinary prime units, for all sufficiently large $X$,
#eq(143)[$ K_3>=0, quad sum_n K_3(n)>1.59 p_I, $]
#eq(144)[$ sum_(j>=5,j " odd") sum_n K_j(n)<-0.59 p_I, $]
#eq(145)[$ sum_(j>=4,j " even") sum_n K_j(n)=(s_0+o(1))p_I. $]

*Proof.* First use (130) with $lambda(n)=(-1)^Omega(n)$. The bound for the single sum in (131) holds also with $V_* lambda$. Indeed use the same truncation and the same exceptional set. Each retained modulus $e d$ leaves a free variable up to the endpoints divided by $e d$. Those endpoints exceed $X^0.5$ for large $X$. Complete multiplicativity and the prime number theorem estimate for the sum of $lambda$ give any logarithmic saving. The sum of reciprocal moduli costs at most a logarithm.

It follows that
#eq(146)[$ (sum_n lambda(n) K_*(n))/p_I=-1+(sum_n E_*(n))/p_I+O_J(L^(-J)). $]
Together with (130)–(131) this gives (145) and an odd-rank mass of $1+O_J(L^(-J))$. All constants in this argument concern the single integer and do not use [4].
#pagebreak()
For three factors at least one lies below $D_*$. At most one product of two factors can be at most $D_*$, since its complementary factor must exceed $X^0.501/2$. If such a product occurs, its two primes are individually counted and the third is above $D_*$. Thus $K_3$ is nonnegative. It equals two whenever all three factors are at most $D_*$ on the rough support.

Set $d=0.499$. In this last region each factor is at least $X^(1-2d)/2$, above $Z_*$ eventually. Using all orderings, ordinary prime summation gives a lower bound on the limiting mass of $K_3$ of
#eq(147)[$ 2/3 integral_(1-2d)^d log(d/(1-d-t)) (dif t)/(t(1-t)). $]
Indeed the other two exponents lie in $[1-t-d,d]$ and sum to $1-t$ in the limit. Their inner integral is $2 log(d/(1-t-d))/(1-t)$. Multiply by $2/6$ for the weight and the orderings. The prime number theorem on the last slot and two reciprocal prime sums justify the integral since all exponents stay away from zero. Repetitions cost a power saving.

Put $r=(1-2d)/d=2/499$. Substituting $v=(1-d-t)/d$ in (147) gives
#eq(148)[$ 2/3 integral_r^1 log(1/v) (1/(1+r-v)+1/(1+v)) dif v. $]
On $(0,1)$ the two integrals without the factor $2/3$ are $sum_(j>=1)(1+r)^(-j)/j^2$ and $pi^2/12$, by the geometric series. The loss on $(0,r)$ for each is at most $r(1+log(1/r))$.
#pagebreak()
The first series decreases from $pi^2/6$ as $r$ increases from zero. Differentiating for $r>0$ and integrating the derivative from zero gives a loss bounded by
#eq(149)[$ integral_0^r log(1+1/t)/(1+t) dif t <= r(1+log(1/r))+r^2/2. $]
Here $log(1+t)<=t$. Thus (148) is at least
#eq(150)[$ pi^2/6-2r(1+log(1/r))-r^2/3>1.592. $]
This proves (143), and the odd-rank mass calculation then proves (144). #fin

== Testing a parity model

For comparison use the model of [3, (124)] with zero prime cell. For two weights $f,g$ write $m(f)=sum_n f(n)/p_I$. Its prediction in pair units, extended linearly to signed weights, is
#eq(151)[$ m(f)m(g)-m(lambda f)m(lambda g). $]
This is a numerical model for the following comparison. It does not follow from the ordinary identities (143)–(146).

Let $b_2,b_3$ be the limiting masses of the two ranks in $C_*$. By (139) and (146) the values predicted for $M/calX$ and $N/calX$ are respectively
#eq(152)[$ 2 b_2+2s_0 b_3, quad 4 b_2 b_3. $]
Here $b_2=log 5$ and $0.68367<b_3<0.68369$ by [3, (133)–(134)]. The first value exceeds $3.224$ and the second is below $4.402$. This model survives (128) at $T=0$ and violates the sufficient inequality (129). To control $M$ it therefore matters how the higher odd ranks in (144) interact with each of the two opposite ranks in the integers.
#pagebreak()
= A finite comparison preserving the marginal counts

We give a limitation of combining many divisor tests in one argument. The comparison now uses the actual integers and their factorizations. It retains a congruence of the shift and can confine the endpoints to a short common interval. It does not retain the exact difference of two. This distinction is essential.

Let $w=w(X)$ and $z=z(X)$ obey
#eq(153)[$ l^2 log l<=w<=L/2, quad L<=z, quad h=w/log z arrow.r infinity, quad (h log h)/l arrow.r infinity. $]
Set $D_0=X exp(-w)$. Fix $A>0$, an integer $1<=q<=w^A$, and an interval $J subset.eq I$ of length at least $X/L^A$. Put
#eq(154)[$ U_b={n in J:n equiv b mod q}, quad U'_b=U_(b+2) $]
for any residue $b$. The baseline draws each endpoint uniformly and independently in its specified class.

*Theorem 17.* For all sufficiently large $X$ there is a nonnegative density $H_b(n,m)$ relative to that baseline with both marginals exactly uniform. It vanishes on all pairs of primes, is strictly positive at all other pairs, and is one when either endpoint has a prime factor at most $z$. Also $H_b<=2$.

For all fixed $B,C>0$, uniformly in $J,q,b$ along each such choice of $w,z$,
#eq(155)[#smallfrm[$ max_(m in U'_b) sum_(d<=D_0) tau(d)^C abs(1/(abs(U_b)) sum_(n in U_b,d divides n) (H_b(n,m)-1)) ll_(A,B,C) L^(-B). $]]
The same holds with endpoints exchanged. In particular the opposite integer may be observed exactly, with an arbitrary choice of bounded divisor coefficients depending on it.
#pagebreak()
== Uniform cancellation on residual intervals

Set $g(n)=lambda(n) ind_(P^-(n)>z)$. We first prove that for every fixed $B>0$, uniformly for $d<=D_0$,
#eq(156)[$ abs(sum_(n in U_b,d divides n) g(n)) ll_(A,B) X/d L^(-B). $]
If $d$ has a small prime factor the sum vanishes. Otherwise divide by $d$ and use complete multiplicativity. The congruence on the quotient is empty or a single residue modulo a divisor of $q$.

Write $Y'=X/d>=exp(w)$. Expand the restriction through $z$, keeping squarefree small-prime divisors $e<=exp(w/2)$. As in (132) a discarded term implies a divisor $r$ with $exp(w/2)/z<r<=exp(w/2)$ composed of primes at most $z$. With $v=log(h)/log z$ the number of exceptional quotients is at most
#eq(157)[$ Y' exp(-(h/2-1)log h+O(l+h)). $]
Indeed the logarithm of the Euler product is at most $sum_(p<=z)1/p+sum_(p<=z)(h-1) log p/(p log z)$. By (153) the bound in (157) saves every fixed logarithmic power. The multiplicity of the truncation is bounded by the ordinary divisor function, so the absolute loss does also.

For each retained $e$ the remaining interval has endpoints between $Y'/(2e)$ and $Y'/e$ and is subject to at most one residue condition modulo a divisor of $q$. In particular $log(Y'/e)>=w/2$. The required estimate for the Liouville function is uniform in these intervals and moduli, as verified next.
#pagebreak()
Put $T'=Y'/e$ and let $Q$ be the remaining modulus. For a nonreduced class divide the variable and modulus by the common greatest divisor, using complete multiplicativity. The new scale $T''$ has logarithm at least $w/3$ eventually, and the new modulus is at most $w^A$. For a reduced class use
#eq(158)[$ lambda(n)=sum_(j^2 divides n) mu(n/j^2). $]
For $j<=(T'')^(1/4)$ use the exponential Möbius version of Siegel–Walfisz [8]. Its bound here is $O_A(T'' j^(-2) exp(-c_1 sqrt(w)))$ with $c_1>0$, since the modulus is at most a fixed power of the logarithm at the inner scale. Only $j$ coprime to the reduced modulus occur. The remaining square tail costs $O((T'')^(3/4))$.

By (153), $sqrt(w)/l$ tends to infinity. Thus even after summing $1/e$ over all retained divisors the cost saves arbitrary powers of $L$. This proves (156). A bound by fixed powers of $1/w$ alone would be insufficient at the lower limit in (153).

== Exact centering

If either residue class is nonreduced, use the density one. That class contains no prime in $I$ for large $X$. Otherwise work separately in each class $U$ of (154). The two sets of composites in $U$ where $g=1$ and where $g=-1$ each have cardinality
#eq(159)[$ gg_A X/L^(2A+3). $]
For the first set use products of a prime near $X^0.3$ and a prime completing the product into $J$. For the second use two distinct primes near $X^0.2$ and a completing prime. All factors exceed $z$ eventually since $log z=o(L)$.
#pagebreak()
For each initial choice in the dyads just specified, write $d$ for the product of the chosen primes. They exceed $q$. The last prime is in a reduced class modulo $q$ and an interval of length at least $X/(d L^A)$. Its count is $gg_A X/(d L^A ph(q) L)$ by Siegel–Walfisz. Summing over the initial choices, with bounded multiplicity by unique factorization, proves (159).

Leave the value $-1$ at all primes and zero where $g=0$. First multiply $g$ on both composite sets by $1-exp(-l^2)$. The sum of the modified values still has magnitude $O_F(X L^(-F))$ for every fixed $F$, by (156) at $d=1$. If this sum is nonzero, decrease the absolute value uniformly on the composite set of its sign until it is zero. By (159) the required change is smaller than every fixed power of $1/L$. Thus the resulting function $g_U$ satisfies
#eq(160)[$ sum_(n in U) g_U(n)=0, quad max_(n in U) abs(g_U(n)-g(n)) ll_F L^(-F). $]
Its absolute value is strictly less than one on every composite. Define
#eq(161)[$ H_b(n,m)=1-g_(U_b)(n) g_(U'_b)(m). $]
This proves the claims on support and marginals. To prove (155), apply (156) and (160), bounding the number of multiples of $d$ by $X/d$ before dividing by the size of $U_b$. The reciprocal divisor moment costs at most a fixed power of $L$. This completes the proof of Theorem 17. #fin

One may mix these laws over $b$ with any probabilities, retaining the same class probabilities as in the corresponding baseline. Every pair then satisfies $m-n equiv 2 mod q$.
#pagebreak()
== Which tests the comparison preserves

For example, one may take
#eq(162)[$ w=l^2 log l, quad z=L. $]
Then $D_0=X exp(-l^2 log l)$ exceeds $X^c$ for every fixed $c<1$ at sufficiently large $X$. For a second example put
#eq(163)[$ w=L/(log l)^(1/4), quad z=Z_*. $]
Now $h=l/(log l)^(3/4)$ satisfies (153). The change of density vanishes wherever either integer has a prime divisor through the cutoff in (125). All sufficiently large fixed-power divisor ranges below exponent one are again covered.

In (155) one can also test both positions by divisor sums with joint coefficients bounded by $tau(d)^C tau(e)^C$ for $d,e<=D_0$. Indeed the difference in (161) factors, so the absolute sum of all the errors is bounded by the product of two one-variable estimates from (156) and (160). On the other hand the prime pair has positive baseline mass whenever both classes are reduced, by Siegel–Walfisz. Its new mass is exactly zero.

Take $q=1$, $J=I$ and (163). Both $K_*$ and $C_*$ are supported above $z$ in least prime factor. Replacing $g_U$ by $lambda$ on these supports costs arbitrary logarithmic savings by (160) and divisor moments. Thus, multiplying the expectation of their product by $(abs(I cap bb(Z))/p_I)^2$, the change of law gives precisely the first model value in (152) up to $o(1)$. The same holds for the second value with $C_*$ at both positions.

The tested errors compare two laws on pairs in residue classes. Neither law is a distribution on the line $m=n+2$. In particular (155) does not give a bound on the difference of these divisor tests from their actual values at shift two.
#pagebreak()
== One law for the three comparisons

For $q=1$, $J=I$ and (163), write $G=g_U$ from (160), and use the normalization of (151). Then for any two weights $f_1,f_2$ the pair prediction of (161) in the same units is
#eq(164)[$ m(f_1)m(f_2)-m(G f_1)m(G f_2). $]
The notation $m(f)$ from (151) denotes a normalized sum. In particular $m(G P)=-1$ exactly.

For the square in (5) we have, for every fixed $B>0$,
#eq(165)[$ m(G W)=O_B(L^(-B)), quad m(G C_k)=0. $]
In the first formula replace $G$ by $g$ using (160). On the new support $P^->Z_*>y$ and square divisors cost a negligible amount by divisor moments. Expand the two divisor sums in (4). Their least common multiple is below $X^0.48$ up to equality, and multiplicities are bounded by a divisor power. Thus (156) suffices. In the second formula every selected integer has a prime factor at most $y^2<Z_*$.

For either $F_t$ from (87) the analogous conclusion is
#eq(166)[$ m(G F_t)=E. $]
Indeed $z_t>Z_*$ eventually at fixed $eta$. Apply the proof of (366) in [3] now on $I$ itself. Compare $F_t$ and $(1-lambda) F_t$ separately by the upper and lower small sieve at (105). Each free length exceeds a fixed power of $X$. Both principal masses equal $M_t+E$.

Substitution in (164) gives (10) and (91) at $T=0$ to the indicated precision, as well as (152). Thus the three comparisons can coexist with zero prime-pair mass under one law on the actual integer endpoints. This conclusion is subject to the distinction on page 53.
#pagebreak()
= Four nonnegative counts at distance two

We return to the actual line $m=n+2$. In (129) the first argument can have arbitrarily many prime factors. We give a different comparison in which the only ranks at either argument are two and three. The two positions use different weights. In particular neither position has a signed weight.

For a squarefree product in $I$, let $u<=v$ or $u<=v<=w$ denote the logarithms of its prime factors divided by the logarithm of the product. Use the following weight from [9, (83)].
#eq(167)[$ Q=cases(4u(1-u) & "on rank two",8u v-8(1/2-w)_+^2 & "on rank three",0 & "otherwise"). $]
Put $Q=0$ on nonsquarefree inputs. It satisfies $0<=Q<=1$. Write $Q_a$ for its restriction to least prime above $X^a$ and set $a_0=1/1000$. Retain $C_*$ from (126)–(127). Write $Q_(a,i)$ and $C_(ast,j)$ for the restrictions to ranks $i,j$ respectively. Put
#eq(168)[$ A_(i j)=[Q_(a_0,i),C_(ast,j)], quad A=sum_(i,j in {2,3}) A_(i j). $]
For the ordinary masses use $m(f)=sum_n f(n)/p_I$ as on page 48.

*Theorem 18.* With the distribution estimates used in [3, Lemma 15] and the quadratic tail bound in [10, Proposition 7],
#eq(169)[$ A-T<6.89405 calX $]
for all sufficiently large $X$. The same upper bound holds if the restriction at $a_0$ is omitted. Both conclusions hold in reversed order as well.
#pagebreak()
== A relative comparison

For the fixed cutoff in (168),
#eq(170)[$ m(Q_(a_0))>3.11810, quad m(C_*)>2.29311 $]
for sufficiently large $X$. Thus either of the following conditions on arbitrarily large scales suffices for infinitude.
#eq(171)[$ A>=0.965 m(Q_(a_0)) m(C_*) calX, $]
#eq(172)[$ A_(i j)>=0.965 m(Q_(a_0,i)) m(C_(ast,j)) calX quad (i,j in {2,3}). $]
All four inequalities in (172) are required on the same scales. Summing proves (171), which gives $T>0.0058 calX$ by (169). With $Q$ itself the analogous sufficient ratio is $0.962$. The baseline is defined by the two ordinary counts and $SS/H$. Independence of the two endpoints would be an additional assertion.

*Proof of (170).* By [9, (84)] the limiting ordinary mass without the cutoff is
#eq(173)[$ q_0=2+4log 2-pi^2/6>3.12765. $]
On ordered exponents the rank-two loss tends to $4a_0$. At rank three bound the loss using $Q<=8u v$. With $w=1-u-v$, the resulting integral is at most
#eq(174)[$ 8 integral_0^(a_0) integral_u^((1-u)/2) (dif v dif u)/(1-u-v) <=8a_0 log 2. $]
These integrals follow by prime summation as in [9, pp. 33–35]. Equivalently one may first remove factors below $X^epsilon$ at cost $O(epsilon)$ by the same weights and the prime number theorem on the largest prime. The combined upper bound is below $0.00955$. The second estimate in (170) is [3, (120)]. #fin
#pagebreak()
== A quadratic sum against each opposite rank

Let $R_a$ indicate squarefree integers of $I$ with least factor above $X^a$. For this section define
#eq(175)[$ B_a(n)=R_a(n) sum_(d divides n) mu(d)(1-2log d/log n)_+^2. $]
Use $o_*(1)$ for errors tending to zero first in upper absolute limit as $X$ tends to infinity and then as $a$ decreases to zero.

*Lemma 19.* For $j=2,3$ in either orientation,
#eq(176)[$ [B_a,C_(ast,j)]/calX=4m(C_(ast,j))+o_*(1). $]
This statement uses only classical estimates.

*Proof.* Use the expansion in [9, (100)–(105)] with $C_(ast,j)$ as progression source. We give the endpoint details to specify the level and the error when removing the roughness cutoff. Set $epsilon=a log(1/a)$, with $a$ fixed and sufficiently small. Replacing $log n$ in (175) by $L$ changes each coefficient by $O(1/L)$. There are boundedly many divisors at fixed $a$, and a two-dimensional upper sieve gives $O_a(X/L^2)$ rough pairs. Removing the squarefree condition on the first integer then costs a power saving by square divisibility.

For $d<=X^(1/2-epsilon)$ with $P^-(d)>X^a$, write the first input as $d r$. Sieve $r$ through $X^a$ at level $X^(epsilon/2)$ with the upper and lower fundamental lemma weights. Only odd primes are needed. The combined moduli are below $X^(1/2-epsilon/2)$ up to equality and split uniquely into the two prime ranges. The product estimate in Proposition 9 applies at this fixed level by the proof of [1, (300)] with $0.4998$ replaced by any fixed exponent below one half.
#pagebreak()
The local product is (106) with $X^a$ in place of $z_t$. The source factors all exceed $X^(1/6)$, so removal of coprimality in the principal term costs a power saving on summing reciprocal totients. Replacing $1/ph(d)$ by $1/d$ is harmless at fixed $a$. Since $sum_d 1/d ll 1/a$ on these divisors, the total loss is smaller than every fixed power of $a$ by the fundamental lemma error $exp(-(1+o(1))s log s)$ with $s=log(1/a)/2$. Here one may use (73)–(77) for the independent local probabilities $1/(p-1)$, separating the prime three if needed. The small primes have bounded total contribution to the estimates for the logarithm of the avoidance product.

For $X^(1/2-epsilon)<d<=X^(1/2)$ the coefficient is bounded by $4epsilon^2$. At fixed $d$ upper sieve $r$ and $d r+2$ through $X^a$, then just $d r+2$ from $X^a$ through $X^0.05$. Use levels $X^0.05$ and $X^0.1$ respectively on disjoint prime ranges. The number of possible $r$ is
#eq(177)[$ ll X/(d a L^2), $]
by multiplication of the two local products, with rounding cost $O(X^0.15 L^C)$ and a bounded correction at primes dividing $d$. The reciprocal mass of $d$ on this strip is $O(epsilon/a)$ for sufficiently large $X$ by the ordinary upper sieve. Thus its total cost in pair units is $O(epsilon^3/a^2)=o_*(1)$. The same bound covers extension of the principal sum through the strip.
#pagebreak()
For fixed $a$, the signed reciprocal sum up to $X^t$ over the allowed $d$ tends to $rho(t/a)$ by [9, (104)]. Using Mertens' theorem and partial summation, the normalized main factor multiplying the ordinary source mass is consequently
#eq(178)[$ 4exp(-gamma_"E") integral_0^(1/(2a)) rho(v)(1-2a v) dif v. $]
This tends to four, since the integral of $rho$ is $exp(gamma_"E")$. This proves (176). #fin

== Paying for the higher ranks

On prime inputs $B_a=1$. On the next two ranks the divisor formula gives $Q_a$ exactly, including the subtraction $8(1/2-w)_+^2$ in (167). At even ranks greater than two pair each subset with its complement. Their signs agree, and the two positive-part squares sum to the full square. The complete difference of a quadratic polynomial in more than two variables is zero. Thus
#eq(179)[$ B_a=P+Q_a+H_a^+ - H_a^-, $]
where $H_a^+$ and $H_a^-$ are the nonnegative parts of the signed tail on odd ranks five and higher. The negative mass estimate of [10, (105), (125)] gives
#eq(180)[$ limsup_(X arrow.r infinity) m(H_a^-)<=0.174662. $]
Indeed for fixed $a$ the rank integrals are truncated to exponents above $a$ in the limit and the integrand for this bound is nonnegative. The quoted estimate bounds the full sum. It controls negative mass separately, which is necessary for the next inequality.

We claim for fixed $a$, writing $R_*$ as on page 44,
#eq(181)[$ [H_a^-,C_*]<= [H_a^-,R_*]<= (3.545952 m(H_a^-)+o_a(1))calX. $]
#pagebreak()
Use the upper sieve through $X^(1/6)$ in [3, Lemma 15]. We explain the change of source. At fixed $a$ there are finitely many ranks, each at least five. On each ordered region the weight is bounded and Lipschitz in the factor exponents with constants depending on $a$. Separate these slots on relative intervals of width $L^(-K)$ as on pages 25–26 and 36. Product endpoint strips, repeated factors and the price of freezing the weight are absorbed by (84). The least prime slot has exponent between $a$ and $1/5$ up to $O(1/L)$. Use [4, Propositions 4.4 and 5.2] with this prime slot, the other factors being in the bounded complementary coefficient. As in [3, p. 29], first use a fixed level below $3/5$, with the allocation parameter small relative to $a$, then approach $3/5$. Small-prime sieve parameters here may be chosen after $a$. The coefficient $3.545952$ is the upper estimate at ratio $3.6$ of [3, (111)]. This proves (181) at either orientation.

*Proof of (169).* Sum (176) and discard the positive tail on the right of (179) after solving for $[Q_a,C_*]$. By (136), (180) and (181),
#eq(182)[#smallfrm[$ ([Q_a,C_*]-T)/calX <= 4 dot 2.29313-3.149954
 +10/3 dot 0.07564 +3.545952 dot 0.174662 +o_*(1). $]]
The numerical expression is less than $6.894043$. For $a<a_0$ one has $Q_(a_0)<=Q_a$, so this proves (169) immediately. For the version without the cutoff, the discarded part costs $O(a)$ in pair units by [9, (96)–(99)], with the second integer already rough through the sixth root. This also proves the version without the cutoff. #fin
#pagebreak()
== A finite test with integer coefficients

Define
#eq(183)[$ D=2048, quad U(n)=floor(D Q_(a_0)(n)), quad I_0=[U,C_*]. $]
This is a nonnegative integer count with multiplicities at most $D$. Its two positions always have two or three prime factors. Put $u_0=m(U)/D$.

*Corollary 20.* For all sufficiently large $X$ under the hypotheses of Theorem 18,
#eq(184)[$ I_0>=0.97 SS/H (sum_n U(n))(sum_n C_*(n)) quad ==> quad T>0.0073 calX. $]

*Proof.* The limiting ordinary mass of the support of $Q_(a_0)$ is at most
#eq(185)[$ log 999+1/2(log 999)^2<31.5. $]
This follows from the simplex formula [3, (26)–(27)]. At rank three discard the constraint on the sum of the two coordinates after bounding each coordinate by $999$ in the rescaled integral. Hence $u_0>3.11810-31.5/2048$ eventually. The assumption gives $A>=I_0/D>=0.97u_0 m(C_*) calX$, and
#eq(186)[$ 0.97(3.11810-31.5/2048) dot 2.29311-6.89405>0.0073. $]
Use (169). #fin

Equivalently $U$ is a sum of the indicators $Q_(a_0)>=j/D$ for $1<=j<=D$. Finiteness forces at least one nonempty such level, at each sufficiently large scale, to have a conditional rate into $C_*$ below $97$ percent of the reference. The level with a shortfall could vary with $X$.
#pagebreak()
== The four entries under the comparison law

In the law on page 54, both least prime factors on the support of (168) exceed $Z_*$ eventually. Thus (164) applies with $G=lambda$ up to errors tending to zero there. The two equal-rank entries in the model tend to zero in pair units. For the other two the model multiplies the ordinary product by two. In particular the predicted upper limit for $A/calX$ is at most
#eq(187)[$ 2(2 dot 0.68369+1.127655 dot 1.60944)<6.365, $]
by (173) and [3, (133)–(134)], even before the small factors in $Q$ are removed. The inequality (169) is compatible with this value at $T=0$.

It is useful to express the target without requiring all four lower bounds. Put
#eq(188)[$ D_(i j)=A_(i j)/calX-m(Q_(a_0,i))m(C_(ast,j)). $]
For all sufficiently large $X$, (169)–(170) imply
#eq(189)[$ tau_2>sum_(i,j in {2,3}) D_(i j)+0.25. $]
In fact $3.11810 dot 2.29311-6.89405>0.25$. Thus a sum of discrepancies as low as $-1/4$ already suffices. Positive errors at the unequal ranks count in full against possible deficits at equal ranks. The inequality is one-sided, with no required bound on a separate entry.

For a version using only the classical transfer in Lemma 19, one can keep the signed tail exactly using (179). The use of [4] in (189) concerns the constants in the removal of this tail and the lower bound in (136).
#pagebreak()
= An exact limiting law for the signed rank masses

We now calculate which ranks of the sharp cutoff (126) supply its ordinary signed mass. Let $0<t<1$ and put
#eq(190)[$ V_t(n)=ind_(n in I," squarefree",P^-(n)>Z_*) S_(X^t)(n), quad s_t=log((1-t)/t). $]
The subscript $t$ here is local. At $t=0.499$ this is $V_*$ of (130). Let $z$ be complex.

*Theorem 21.* Uniformly for $t$ in a compact subinterval of $(0,1)$ and $z$ in a fixed compact set,
#eq(191)[$ 1/p_I sum_n V_t(n) z^Omega(n) = exp(s_t z) sin(pi z)/pi + O(beta). $]
In particular, with $K_j$ from Proposition 16, $s_0=log(501/499)$ and $j>=3$, define
#eq(192)[$ k_j=-(im((s_0+i pi)^j))/(pi j!). $]
Then for every fixed real $R>=1$,
#eq(193)[$ sum_(j>=3) R^j abs(m(K_j)-k_j) ll_R beta. $]
The absolute value is taken after summing within each rank.

For example, $k_3=pi^2/6-s_0^2/2$, $k_4=s_0(pi^2-s_0^2)/6$, and
#eq(194)[$ k_5=-(pi^4-10pi^2 s_0^2+5s_0^4)/120. $]
Thus the rank-five mass alone is below $-0.811$ in the limit, and the odd ranks starting at seven have positive combined mass. The conditional versions involving an integer at distance two require a separate argument.
#pagebreak()
== A delay equation with a complex parameter

For $u>=0$ let
#eq(195)[$ A_z(u)=sum_(j>=0) z^j/(j!) integral_(v_i>=1,sum v_i<=u) product_(i=1)^j (dif v_i)/(v_i). $]
The empty contribution is one. Set $A_z=0$ on negative inputs. There is an atom of size one at zero. The function is locally absolutely continuous on the positive half-line with
#eq(196)[$ u A_z'(u)=z A_z(u-1) $]
almost everywhere. Indeed on the integration boundary write $u$ as the sum of the coordinates, then use symmetry to distinguish the last one. Only finitely many ranks occur on bounded intervals.

*Lemma 22.* For $abs(z)<=R$ and $u>=2$,
#eq(197)[$ A_z(u)=u^z (exp(-gamma_"E" z)/Gamma(1+z)+O_R(1/u)). $]
The reciprocal gamma function is taken in its entire continuation. In particular the estimate is additive inside the parentheses, even when the displayed leading term vanishes.

*Proof.* For $u>=1$ set $B_z(u)=u^(-z) A_z(u)$ and $H_z(u)=max_(1<=v<=u) abs(B_z(v))$. For $u>=4$, (196) gives
#eq(198)[$ B_z'(u)=z u^(-1-z)(A_z(u-1)-A_z(u)), $]
#eq(199)[$ abs(B_z'(u)) ll_R u^(-2) H_z(u). $]
For the latter, integrate (196) from $u-1$ to $u$ and compare $(v-1)^(re z)$ with $u^(re z)$ throughout. The estimate of $H_z(4)$ is uniform by (195).
#pagebreak()
Gronwall's inequality with the integrable coefficient $O_R(u^(-2))$ bounds $H_z$ uniformly. Thus $B_z(u)$ has a limit $b(z)$ with error $O_R(1/u)$. It is entire in $z$ by locally uniform convergence.

For real $s>0$ taking the Laplace transform of (195) gives
#eq(200)[$ s integral_0^infinity exp(-s u) A_z(u) dif u
 =exp(z integral_1^infinity exp(-s v) (dif v)/v). $]
The series is absolutely integrable after damping. For real $z>0$ multiply by $s^z$ and let $s$ decrease to zero. On the left substitute $s u$ as variable and use the bound just proved. On the right the inner integral equals $-log s-gamma_"E"+o(1)$. Hence
#eq(201)[$ b(z) Gamma(1+z)=exp(-gamma_"E" z). $]
The identity theorem applied to the formula for $b$ proves (197) everywhere. #fin

== Passing from primes to a density

Fix a compact range for $t$ and take $X$ large. Use the two measures with cumulative functions
#eq(202)[$ F(v)=A_(-z)(v/beta), quad G(v)=A_z(v/beta). $]
These represent the chosen divisor and its cofactor. We claim that the numerator in (191) equals, to error $O_(R,J)(X L^(-J))$ for any fixed $J$,
#eq(203)[#smallfrm[$ integral_(u<=t,1-log(2)/L<u+v<=1) X^(u+v) dif F(u) dif G(v). $]]
The signs on the two measures differ because only the chosen divisor supplies its Möbius sign.
#pagebreak()
To see (203), sum over two ordered prime lists, dividing by the two factorials. Each prime of exponent $a=log p/L$ has weight $1/p$ and the product weight is restored by $X^(u+v)$. The total absolute reciprocal mass before restoration is at most
#eq(204)[$ exp(2R sum_(Z_*<p<=X) 1/p) ll_R beta^(-2R). $]
Allowing repetitions changes the reciprocal mass by $O_R(beta^(-2R)/Z_*)$ by marking two identical entries, also across the lists. For each individual prime the cumulative reciprocal error against $dif a/a$ on $(beta,1]$ is $O(exp(-c sqrt(beta L)))$ by the prime number theorem. Holding all other coordinates fixed, the remaining admissible set is an interval, on which the restoring weight is increasing and at most $X$. Telescope over all slots using partial summation and (204), as in [1, (432)–(434)]. The resulting error saves every fixed logarithmic power. This proves (203).

For $1-log(2)/L<s<=1$ the density in the variable $s=u+v$ restricted by $u<=t$ is
#eq(205)[$ H_z(s,t)=integral_([0,t]) G'(s-u) dif F(u). $]
There is no atom from $G$ in this range since $s-u$ is bounded away from zero. The atom in $F$ must still be included. The notation $H_z$ in this subsection denotes this density only.

*Lemma 23.* For $s>t+beta$ and $t>beta$,
#eq(206)[#smallfrm[$ s H_z(s,t)=z F(t) G(s-t-beta)
 +z integral_(t-beta)^t F(u) G'(s-u-beta) dif u. $]]
The identity replaces a convolution with a single value and an integral of length $beta$.
#pagebreak()
*Proof.* Split the multiplier $s$ as $u+(s-u)$. The term with $u$ uses (196) for $F$ and has no contribution from the atom. Changing variables gives
#eq(207)[$ -z integral_0^(t-beta) F(u) G'(s-u-beta) dif u. $]
For the second term use (196) for $G$. Integration by parts, including the jump of $F$ from zero to one at zero, gives
#eq(208)[$ z F(t) G(s-t-beta)+z integral_0^t F(u) G'(s-u-beta) dif u. $]
Adding leaves (206). #fin

*Proof of Theorem 21.* In the range of (205) both scaled arguments in the first product of (206) are bounded below by a constant times $1/beta$. The same holds in the integral, using (196) once more for the differentiated function. By (197) its integrand is bounded by a constant depending only on $R$ and the compact range of $t$. The factors $beta^z$ and $beta^(-z)$ cancel. Therefore
#eq(209)[$ s H_z(s,t)=z/(Gamma(1-z)Gamma(1+z)) ((s-t)/t)^z +O_R(beta), $]
where dependence on the compact range is understood. Euler's reflection formula and $s=1+O(1/L)$ turn the main term into the one in (191) up to $O_R(1/L)$. Finally,
#eq(210)[$ integral_(1-log(2)/L)^1 X^s dif s=H/L, quad p_I=H/L (1+O(1/L)). $]
This proves (191). At ranks three and above $K_j$ is the restriction of $-V_(0.499)$. Apply the Cauchy coefficient estimate on the circle of radius $2R$ and sum the resulting geometric majorant to obtain (193). #fin
#pagebreak()
= The rank law on a shifted comparison population

We show that the full signed generating function can be transferred to a population of actual pairs at distance two. The other member will be selected by the rare band at the start of this paper. Write $C_k,b_k$ as in (6)–(7). Here $C_k$ is indexed by the number of factors in the small band and $K_j$ by the full rank.

*Theorem 24.* For $z$ in any fixed disk and $t$ in a compact subinterval of $(0,1)$, at both orientations and for every $J>0$,
#eq(211)[#smallfrm[$ ([V_t z^Omega,C_k])/(b_k calX)=m(V_t z^Omega)+O_J(L^(-J)). $]]
The left side therefore has the limit in (191). Moreover,
#eq(212)[#smallfrm[$ sum_(j>=3) R^j abs(([K_j,C_k])/(b_k calX)-m(K_j)) ll_(R,J) L^(-J) $]]
for each fixed $R>=1$. In particular (193) also holds with the corresponding normalized actual pair counts.

The result concerns the signed sum along the first integer. The small band used to define the other position is below $Z_*$, so a conclusion for pairs with the prescribed band is distinct from one concerning two integers rough through $Z_*$. We make that distinction quantitative on page 71.

== Distribution with a growing number of factors

Put $D_z(n)=V_t(n) z^Omega(n)$. We claim
#eq(213)[#smallfrm[$ sum_(q<=X^0.49) max_((b,q)=1) abs(sum_(n equiv b mod q) D_z(n) - (sum_n D_z(n))/ph(q)) ll_J X L^(-J). $]]
A bounded number of prime slots is no longer available. We split the divisor from its cofactor before summing over the ranks.
#pagebreak()
For $d>1$, write $n=d r$ with $d<=X^t$. The two weights are
#eq(214)[$ mu(d) z^Omega(d), quad mu(r)^2 z^Omega(r), $]
each supported on integers with least factor above $Z_*$. Ignore $(d,r)=1$ temporarily. The discrepancy caused by a repeated prime is negligible even in (213). For a prime $p>Z_*$ one counts at most $X/(p^2 q)+1$ multiples of $p^2$ in a reduced class modulo $q$ when $p$ does not divide $q$, and none otherwise. Summing without weights costs
#eq(215)[$ ll X L/Z_* + X^0.99. $]
To insert the weights use Cauchy's inequality over the progressions with their chosen classes, counting each repeated input once. The square moment in a chosen class is bounded by a fixed divisor moment in that class, or directly here by $L^(o(1))$ times its length. Indeed $Omega(n)<=1/beta=o(l)$ and the number of choices of $d$ is at most $2^Omega(n)$. This proves the assertion, also for the principal term.

Use dyads and then intervals of relative width $L^(-B)$ on $d,r$ with the cut at $X^t$ included. Boxes crossing either endpoint of $I$ are contained in intervals in $n$ of length $O(X L^(-B))$. Their cost is negligible for large $B$ by the same multiplicity bound and direct counting in each progression. On every retained box of lengths on scales $U,V$, both scales are at least $Z_(ast)/2$ for large $X$ and $U V asymp X$.

For clarity, the small-conductor bound for the first sequence of (214) follows by writing $d=p s$ with $p$ the least prime. Sum over $p$ last with $p<P^-(s)$, taking $P^-(1)=infinity$.
#pagebreak()
For a nonprincipal character of conductor at most $L^F$, the sum over $p$ in the resulting interval is $O_G((U/s)L^(-G))$ for every fixed $G$. This follows from Siegel–Walfisz since $U/s gg Z_*$ and $log Z_*=beta L>L^(1/2)$ eventually. When the character is induced to the original modulus, removing primes dividing that modulus costs at most $O(L)$ per $s$, which is absorbed. The factors depending on $s$ are bounded by $L^(o(1))$ and $sum 1/s ll L$. The second sequence admits the same proof.

Thus the large sieve calculation in [1, (31)–(32)] for a conductor dyad $Q$ is bounded up to fixed logarithmic powers by
#eq(216)[$ X/Q + X/sqrt(U)+X/sqrt(V)+Q sqrt(X). $]
Use this for $L^F<=Q<=X^0.49$. For smaller conductors use the preceding prime sum. First choose the mesh, then $F$, then the small-conductor saving. In returning to the principal term the inputs sharing a prime with the modulus cost $O(X L^C/Z_*)$ by reciprocal summation. These estimates also allow a fixed divisor power on the moduli in (213) by Cauchy's inequality and the trivial progression bound.

For $d=1$ take prime inputs separately by Bombieri–Vinogradov. For the remaining squarefree inputs distinguish any one prime $p$ and write $n=p r$ with $r>1$. Give the complementary sequence the coefficient $mu^2(r) z^(1+Omega(r))/(1+Omega(r))$. This division counts each product once and no ordering condition is needed. Dropping $p divides.not r$ costs (215) as before. Use the prime slot for the small conductors and (216) for the others. This proves (213).
#pagebreak()
== Comparing the two populations

*Proof of Theorem 24.* Apply the proof of Proposition 9 with (213) on the opposite side from $C_k$. All source inputs have least prime above $Z_*$, and the coefficients grow at most as a fixed divisor power. Thus the errors of the truncation and the coprimality corrections have the required savings. Formula (83) holds with $D_z$ in place of $G$. Divide by $b_k$ using (9) to obtain (211). The constants may depend on the band parameter in (6). At $t=0.499$ take coefficients by integration on the circle of radius $2R$ and sum as for (193). This proves (212). #fin

Use the notation
#eq(217)[#smallfrm[$ d_(j i)=([K_j,C_(ast,i)])/calX -
 m(C_(ast,i)) ([K_j,C_k])/(b_k calX), quad j>=3, quad i=2,3. $]]
The ratio $m(C_(ast,i))/b_k$ is exactly the quotient of the two ordinary composite masses. All terms are therefore measured using only composites and the normalization $calX$.

*Corollary 25.* If there are finitely many twin primes, then for every sufficiently large $X$,
#eq(218)[$ sum_(j>=3,i in {2,3}) d_(j i)>0.1676. $]
Under the inputs of Theorem 15 this lower bound increases to $0.5954$. In particular at least one entry in the latter case exceeds $0.2977 beta$.

*Proof.* Sum (212) at $R=1$ and apply (140) or its classical version with the strict numerical margins on page 45. There are at most $2/beta$ possible entries. #fin

The ordinary rank law determines the second term in (217) in aggregate with the precision of (212). The first term retains the exact shift with a prescribed opposite rank. Bounding the sum from above requires information about that term.
#pagebreak()
= An unweighted test with one set

The preceding sections separate the two ranks and identify the price of a signed tail. Allowing one additional rank gives a particularly simple test. Use the same set at both ends, without logarithmic weights or signs. Let
#eq(219)[#smallfrm[$ B={n in I:mu^2(n)=1, P^-(n)>X^(1/8), 2<=Omega(n)<=4}. $]]
Write $b_X$ for its cardinality and $N_X$ for the number of $n in B$ with $n+2 in B$. Use $H=X/2$ as before. In particular each ordered gap is counted only once.

*Theorem 26.* The classical distribution estimates imply that for all sufficiently large $X$,
#eq(220)[$ 25H N_X>=32 b_X^2 quad ==> quad T>0.016 calX. $]
With the additional distribution inputs of [6, Lemma 25], one has
#eq(221)[$ 4H N_X>=5 b_X^2 quad ==> quad T>0.131 calX. $]
Either antecedent on arbitrarily large scales, with the inputs indicated, suffices for infinitude. For even integer $X$, both tests can be made using only integer operations and the factor lists of the composites.

The classical condition asks whether the proportion of $n in B$ retained after adding two is at least $1.28$ times the proportion of $B$ in the interval. The second uses $1.25$. The extra factor is relevant even in the absence of any hypothesis on twin primes, since the two endpoints share local restrictions at small primes.

The proof uses the same subtraction as [3, (117)] with a change of the cutoff and the discarded ranks. We give the constants separately for the two versions.
#pagebreak()
== The exact identity

Write $R$ for all squarefree inputs in $I$ rough through $X^(1/8)$ and $D=R-P-B$ in indicator notation. The set $D$ consists of ranks five through seven. It is important to include its contribution with the correct sign. With both endpoints in $I$, one has exactly
#eq(222)[$ N_X-T=[B,R]-[R,P]+[D,P]-[B,D]. $]
Indeed $[B,B]=[B,R]-[B,P]-[B,D]$. Substitute $[B,P]=[R,P]-[P,P]-[D,P]$. In particular dropping $[B,D]$ from (222) gives an upper bound.

Let $b=lim b_X/p_I$ and $e=lim m(D)$. By the simplex computation of [3, (26)–(27)],
#eq(223)[$ b=sum_(j=1)^3 A_j^*(7), quad e=sum_(j=4)^6 A_j^*(7), $]
where $A_j^*(u)$ is the coefficient of $z^j$ in (195). We use
#eq(224)[$ 3.46435<b<3.46439, quad 0<=e<0.02731. $]

For a reproducible enclosure take $n=10^5$, $V=10^14$. Use the arrays $a_(j,i)^-$ and $a_(j,i)^+$ at $i/n$ for $0<=i<=7n$, starting with $V$ at rank zero. At rank $j>0$ use zero through $i=j n$. For $j n<=i<7n$ the increments to index $i+1$ are
#eq(225)[$ floor((a_(j-1,i-n)^-)/(i+1)), quad ceil((a_(j-1,i+1-n)^+)/i). $]
The differential relation (196) bounds the numerator by monotonicity and the denominator by its two endpoints.
#pagebreak()
At index $7n$ the sums of the first three lower and upper arrays are $346435314376963$ and $346438529468882$. The sum of the three upper arrays starting at $j=4$ is $2730743094984$. This proves (224). Also
#eq(226)[$ SS<2 product_(2<p<=283) (p(p-2))/(p-1)^2<1.321. $]
The finite product may be checked by integer multiplication. Every omitted factor is less than one.

== Classical estimates

By the proof of [3, Lemma 4], either $B$ or $D$ may serve as a progression source through any fixed level below one half. At a fixed rank use the product of prime indicators, retaining order and the interval as in Proposition 9. Removing the prime factors of the source which divide a modulus in the principal term costs a power saving after summation, since they all exceed $X^(1/8)$. For primes use Bombieri–Vinogradov. The odd local product is (106) at the new cutoff. The two sieve functions are continuous at the limiting ratio four, so one may first take the large-scale limit and then approach the level one half.

At this ratio the lower and upper coefficients in pair units per unit of ordinary source mass are
#eq(227)[$ L_8=4log 3, quad U_8=4(1+integral_2^3 (log(u-1))/u dif u)<4.589. $]
These follow by integrating [3, (22)]. For an elementary upper enclosure take $n=10^5$ and use
#eq(228)[$ 4+4/n sum_(j=0)^(n-1) (log(1+(j+1)/n))/(2+j/n)<4.58890. $]
For example bound $log v$ by summing $2 sum_(i=0)^12 t^(2i+1)/(2i+1)$, $t=(v-1)/(v+1)$, and adding $2 t^27/(27(1-t^2))$.
#pagebreak()
Use $U_8$ for $[B,R]$ and $L_8$ for $[R,P]$ after reversing the shift. Removing squares of primes above the cutoff costs $O(X^(7/8))$. To bound $[D,P]$ from above, sift the translate at the sixth root. The limiting ratio three gives upper coefficient four. Thus
#eq(229)[#smallfrm[$ (N_X-T)/calX<=4.589 dot 3.46439-4log 3 +4 dot 0.02731+o(1)
 <11.61288 $]]
for sufficiently large $X$. The assumption in (220) gives
#eq(230)[$ N_X/calX >=32/25 (b_X/p_I)^2/SS > 1.28 dot 3.46435^2/1.321>11.62922. $]
This proves (220).

== The higher distribution input

Use the upper and lower estimates at the eighth root in [6, (224)] for the first two terms of (222). For clarity about the change of source, at ranks three and four of $B$ use the least prime slot. At rank two use the two prime expansions of [3, p. 29] and [6, pp. 63–64]. The two original primes exceed $X^(1/8)$, so when no short slot occurs each must supply a long free variable. Indeed the product of the short residual variables of either expansion is at most $X^(15delta+o(1))$. The two-variable bound remains a power saving since the total modulus exponent is below $3/5$. These are the same directional estimates at the fixed residue. At ranks five through seven of $D$ the least prime supplies the short slot for the upper estimate at the fifth root.

Consequently for all sufficiently large $X$,
#eq(231)[#smallfrm[$ (N_X-T)/calX<=4.5051 dot 3.46439-4.4734+10/3 dot 0.02731+o(1)<11.22506. $]]
The premise of (221) gives $N_X/calX>1.25 dot 3.46435^2/1.321>11.35666$. This proves (221). #fin
#pagebreak()
== The prime-factor correction and a finite check

For $z=X^(1/8)$ set
#eq(232)[$ SS_z=2 product_(2<p<=z)(1-1/(p-1)^2), quad
 r_X=(H N_X)/(SS_z b_X^2). $]
At a prime above two, the ratio of the probability of avoiding both forbidden residues to the product of the two individual probabilities is $(1-2/p)/(1-1/p)^2$. At two the ratio is two. This gives $SS_z$ by the Chinese remainder theorem on a complete period. The actual counts in $r_X$ use the interval $I$ and all of (219).

For $X=2^j$ the following are direct counts. The final two columns are rounded to six places.
#align(center)[#text(size:10.6pt)[#table(columns:5,align:right,inset:(x:8pt,y:3pt),stroke:none,table.hline(stroke:.6pt),
[$j$],[$b_X$],[$N_X$],[$H N_X/b_X^2$],[$r_X$],table.hline(stroke:.35pt),
[16],[6933],[2171],[1.480019],[0.986679],
[17],[14211],[4606],[1.494702],[0.996468],
[18],[29069],[9636],[1.494674],[0.996449],
[19],[46005],[11286],[1.397880],[0.994048],
[20],[94129],[23675],[1.400919],[0.996209],
[21],[191878],[49303],[1.404180],[0.998528],
[22],[390294],[101891],[1.402756],[0.997515],
[23],[661064],[141972],[1.362623],[0.996661],
[24],[1344210],[293644],[1.363254],[0.997123],
[25],[2728257],[604910],[1.363453],[0.997268],
[26],[5529308],[1242811],[1.363997],[0.997666],
table.hline(stroke:.6pt))]]

To reproduce the table, start with each integer in $I$, remove prime divisors through $sqrt(X)$, reject if any such divisor $p$ has $p^8<=X$ or divides twice, and count any remaining factor above one once. Retain ranks two to four and sum products of the indicators at distance two.

Throughout this table $z<11$. The decline in the fourth column mainly reflects the factors at five and seven entering the product at $j=19$ and $j=23$. These finite checks are far from the limiting regime and give no lower bound on infinitely many scales.
#pagebreak()
== A fixed-shift deficit forced by finiteness

The local correction in (232) satisfies $SS_z>=SS$. In particular a version of the sufficient conditions avoiding the rounding of $SS$ in (226) follows directly from (229) and (231). Under finiteness one must have
#eq(233)[$ limsup_(X arrow.r infinity) r_X <= 11.61288/(3.46435)^2 < 0.968, $]
and under the additional distribution inputs,
#eq(234)[$ limsup_(X arrow.r infinity) r_X <= 11.22506/(3.46435)^2 < 0.936. $]
Both statements concern the actual displacement two, without an average over displacements.

The comparison law of (163)–(164) gives a useful check at this last set. The limiting odd mass of $B$ is the rank-three coefficient $b_3=A_2^*(7)<1.21914$ by (225). The limiting even mass is $b-b_3$. Consequently the value corresponding to $r_X$ in the law of page 54 tends to
#eq(235)[$ 1-((b-2b_3)/b)^2 < 0.913. $]
Indeed the endpoints of $B$ are rough through $Z_*$ for large $X$, so the change in (164) is the negative square of the ordinary parity imbalance. The comparison uses pair units with the factor $SS$ as on page 54, and $SS/SS_z$ tends to one.

Thus even the simpler unweighted test separates the required estimate from the predictions of the comparison law. At the classical level one must rule out a persistent deficit of over three percent relative to the local product. The test itself only requires a lower bound at arbitrarily large scales.
#pagebreak()
= Lower bounds with prescribed prime factors

We retain the set $B$ in (219) and the fixed displacement two. We first require that a member of $B$ have a prime factor in a selected set. A difficulty is that one integer can account for several selections. We construct nonnegative weights whose sum is at most one on $B$, vanishes off $B$, and admits a lower estimate after the shift, even for a selection made after observing the counts.

Use exponents to base $X$, writing $t_p=log p/L$. In this section set
#eq(236)[$ a=1/8, quad b_0=0.157, quad c=0.286, quad calP={p:a<t_p<=b_0}. $]
For $a<t<=b_0$, $v>a$ put
#eq(237)[$ w(t,v)=((c-v)_+)/(4c-1+t), $]
#eq(238)[$ g(t,v)=w(t,v)+1/2 ind_(v<=b_0)(1-w(t,v)-w(v,t))_+. $]
In the second formula use the correction only in the square of the prescribed interval. For $p in calP$ and the squarefree rough indicator $R$ of page 73 define
#eq(239)[$ V_p(n)=R(n) ind_(p divides n) (1-sum_(q divides n,q!=p) g(t_p,t_q))_+. $]
The sum runs over distinct primes on the rough support only.

For a subset $S subset.eq calP$ write $V_S=sum_(p in S)V_p$. Let $B_S$ be the indicator of members of $B$ divisible by at least one prime of $S$. Thus $B_S$ counts each such integer only once, even when more than one of its factors belongs to $S$.
#pagebreak()
== Two bounds for the same weight

Define
#eq(240)[#smallfrm[$ h(t)=2/(1/2-t) log((1/2-t)/a-1)
 - integral_a^c (2g(t,v))/(v(1/2-t-v)) dif v. $]]
Write
#eq(241)[$ u(S)=sum_(p in S)1/p, quad H(S)=sum_(p in S) h(t_p)/p. $]
We use $H(S)$ for a function of the selected primes, separately from the length $H$ of $I$.

*Theorem 27.* For every $S subset.eq calP$ one has
#eq(242)[$ 0<=V_S<=B_S, quad m(V_S)>=3.10u(S)-o(1). $]
Here and below $m(F)=(sum_n F(n))/p_I$. For $F=P,B,D$ or $V_(S')$ with arbitrary $S' subset.eq calP$, in either orientation,
#eq(243)[$ sum_(p in calP) (m(F) h(t_p)/p-[F,V_p]/calX)_+ =o(1). $]
The errors are uniform in the selections. Moreover
#eq(244)[$ min_(a<=t<=b_0) h(t)>0.064, quad integral_a^(b_0) h(t) (dif t)/t>0.115 $]
using the continuous extension at $a$.

In particular any two sets $S,S'$ of these primes satisfy
#eq(245)[#smallfrm[$ [B_S,B_(S')]/calX >= 3.10 max(u(S)H(S'),u(S')H(S))-o(1). $]]
Taking both sets to be the full interval gives a lower bound exceeding $0.081$ in pair units for large $X$. This concerns a subpopulation with a prescribed factor at each endpoint. Its count is included in $N_X$.
#pagebreak()
== Pointwise verification

If $p$ divides $n in R$ and $Omega(n)>=5$, then
#eq(246)[$ sum_(q divides n,q!=p) (c-t_q)_+ >= 4c-1+t_p, $]
since $log n/L<=1$. Thus $V_p$ vanishes on all ranks five and above. A prime of $I$ cannot be in $calP$. This proves the support assertion in (242).

For the size bound fix $n$ and consider only the $k$ primes in $S$ with $V_p(n)>0$. By (238),
#eq(247)[$ g(t,v)+g(v,t)>=1 quad (a<t,v<=b_0). $]
Discard the deductions for every other prime. The sum of the $k$ positive terms is at most $k-binom(k,2)<=1$, by summing (247) over their unordered pairs. This argument after taking positive parts is needed for a subset chosen from the actual incidences.

== The source estimates

We use the ordinary progression estimate through any fixed exponent less than one half for $F$. In the last case of Theorem 27 the coefficients can depend arbitrarily on a set of primes. However, on the support of $V_(S')$ the rank is at most four, and the largest prime has exponent at least $1/4-O(1/L)>b_0$. Membership of the smaller primes in $S'$ can be imposed before using the largest prime in the Siegel–Walfisz estimate.

In detail, list all primes in order. Split the slots at the boundaries of (236) and on a relative mesh of width $L^(-K)$. For each rank there are at most eight membership patterns on the slots other than the largest. For each pattern, freeze the Lipschitz weight on that region of exponents. The condition on the smaller primes enters the complementary coefficient only.
#pagebreak()
The box argument of pages 25–26 now gives the progression estimate uniformly, since every bound on the complementary sequence there is an absolute bound. Crossing a tie costs a negligible amount by summing one prime last as on page 36. The other sources use the same calculation without a selection, or Bombieri–Vinogradov for $P$. All prime factors of every source exceed $X^a$. In particular $m(F)$ is bounded uniformly.

For each prescribed $p$ we use the elementary inequality
#eq(248)[#smallfrm[$ V_p(n)>= R(n)ind_(p divides n)
 -sum_(q!=p,a<t_q<=c) g(t_p,t_q) R(n) ind_(p q divides n). $]]
We require a lower sieve estimate on the first term and an upper estimate on the subtracted terms. The use of the same exponent $a$ in both terms allows the free quotient to contain primes below the prescribed ones.

After fixing $p$ or $p q$, sieve the remaining quotient through $X^a$ at total level $X^(1/2-epsilon)$ including the fixed divisor. One may first ignore repeated hits at a prescribed prime by omitting those primes from the small sieve. In (248) no prescribed prime is at most $X^a$ in any case. Removing squares of primes above $X^a$ before restoring the squarefree condition costs $o(calX)$ after summation, by bounded multiplicity of the prescribed large factors and square divisibility. The shift has odd arguments, so the small sieve needs only odd primes.

The total progression error after summing the absolute values over the prescribed primes saves arbitrary logarithmic powers. Indeed those primes exceed the sifting limit. There are at most two orderings for the large part of each modulus, and the sign of a total error at each prescribed $p$ may be chosen independently. In the principal terms the loss from the source sharing primes with a modulus is negligible by the reciprocal totient bound as on page 34.
#pagebreak()
== The two levels after prescribing factors

The local product through $X^a$ is the one in (106). For the first term of (248) the limiting sieve ratio is $(1/2-t_p)/a$, between two and three. For the subtracted terms it is $(1/2-t_p-t_q)/a$, positive and at most two. For the upper estimate one may lower the sifting limit to the cube root of the residual level, using the upper coefficient at ratio three. This gives the same upper formula and keeps every sieve prime below both prescribed factors.

Consequently in pair units the lower and upper main terms respectively are
#eq(249)[#smallfrm[$ (m(F))/p 2/(1/2-t_p) log((1/2-t_p)/a-1),
 quad (m(F))/(p q) 2/(1/2-t_p-t_q). $]]
To justify the limiting expressions, fix $epsilon>0$ small and subdivide the exponent intervals into finitely many subintervals. Use the minimum available residual level on each cell, send $X$ to infinity, then shrink the mesh and let $epsilon$ decrease to zero. All denominators are bounded away from zero. The changes from $p-1,q-1$ to $p,q$ are negligible after summation.

Use (249) on any subset of prescribed $p$. For each such $p$, reciprocal summation over $q$ is uniform by piecewise continuity on the two closed subintervals separated at $b_0$, using the appropriate one-sided values. Omitting $q=p$ has negligible cost. This gives
#eq(250)[$ [F,V_S]/calX>=m(F) H(S)-o(1) $]
uniformly in $S$. Choose $S$ to be precisely the indices with positive deficiency in (243). This proves that assertion. The same proof applies to the reversed orientation.
#pagebreak()
== The ordinary mass and the numerical margins

For the ordinary count in (248), after fixing either divisor, the free length has exponent at least $1-b_0-c=0.557$. We may use residual level approaching $1/2$ from below in both cases, with negligible rounding error even after summing the prescribed primes. Sieve through $X^a$ including two, using the coefficients in (227). We obtain
#eq(251)[$ m(V_S)>=sum_(p in S) h_0(t_p)/p-o(1), $]
#eq(252)[$ h_0(t)=4log 3-4.589 integral_a^c g(t,v) (dif v)/v. $]

Here is one enclosure procedure for $h_0$ and (244). Take $n=4096$ equal cells in $[a,b_0]$ for $t$ and $n$ equal cells separately on $[a,b_0]$ and $[b_0,c]$ for $v$. Write their lower and upper endpoints as $x,X_1$ and $y,Y_1$. In the first rectangle take
#eq(253)[$ G=w(x,y)+1/2 (1-w(X_1,Y_1)-w(Y_1,X_1))_+, $]
and in the second take $G=w(x,y)$. This bounds $g$ above because both arguments decrease the value of $w$ in the relevant range. Use the first convention for the single shared boundary if needed.

For the integrals in (240) and (252) use respectively the upper summands
#eq(254)[$ (2G (Y_1-y))/(y(1/2-X_1-Y_1)), quad (G (Y_1-y))/y. $]
Lower bound the initial term of (240) on the cell by using $x$ in the denominator of its prefactor and $X_1$ in the logarithm.
#pagebreak()
The smallest resulting lower estimate for $h$ exceeds $0.06420$. Summing the cell lower estimates times $(X_1-x)/X_1$ gives more than $0.11506$. The largest upper estimate for the integral in (252) is below $0.28157$, giving $h_0>3.102$. For rational arithmetic use the first twenty terms of the series on page 74 for the lower logarithms. Round $G$ upwards using its first term rounded up and the two terms within the correction rounded down in units of $10^(-8)$. Round (254) up in the same units. The displayed margins include these roundings.

This proves (242) and (244). Apply (250) with source $V_(S')$, then again in the reversed direction with source $V_S$. The pointwise bounds (242) give (245). For the full interval use $u(calP)=log(0.157/0.125)+o(1)$ and (244). This completes the proof of Theorem 27. #fin

== Consequences for the individual prime labels

Suppose $m(F)$ stays bounded away from zero along some sequence. Equation (243) implies
#eq(255)[#smallfrm[$ sum_(p in calP, p [F,V_p]<0.064 m(F) calX) 1/p=o(1). $]]
Indeed each exceptional prime costs at least $0.00020m(F)/p$ by the preceding bounds. The exceptional set can depend on $F$. For $F=V_(S')$ the bound is uniform whenever $u(S')$ exceeds a fixed positive number. This is a restriction on all large subsets of prime labels, including those chosen by inspecting the pair counts. It does not estimate the contribution from every single pair of primes.

Taking $F=D$ gives, in either orientation,
#eq(256)[$ [B,D]/calX>=0.115 e-o(1). $]
This is a positive term which was discarded in (229).
#pagebreak()
= When both endpoints have at least five factors

We next give a second estimate which can increase (256). A simple double count uses every pair of factors whose joint size is small enough to permit an upper sieve on the remaining quotient.

*Theorem 28.* In the notation of (222)–(224), for sufficiently large $X$,
#eq(257)[$ [D,D]/calX<0.636 e. $]
With [4, Propositions 4.4 and 5.2], the coefficient can be reduced to $0.427$.

*Proof of the classical assertion.* Put $d=0.46$. For an input $m$ of $D$ of rank $j$ we have
#eq(258)[#smallfrm[$ sum_(p<q,p q divides m) (d-t_p-t_q)_+
 >= d binom(j,2)-(j-1) log m/L >=0.6. $]]
In fact $j>=5$, and the last lower bound is attained in the expression at $j=5$ and $log m=L$.

Use (258) on the second argument with $D$ as source. For each prescribed pair of exponents $u,v>a$ with $u+v<d$, keep just roughness on the remaining quotient. With a total distribution level approaching $Q=1/2$, the residual exponent approaches $Q-u-v$. Its third part is less than $a=1/8$. Thus the upper sieve through the cube root of the residual level gives upper coefficient $2/(Q-u-v)$, as in (249).

As the two prime orderings divide the coefficient by two, the resulting upper bound in pair units is
#eq(259)[$ e J(Q)+o(1), quad J(Q)=1/0.6 integral_a^(d-a) integral_a^(d-a)
 (d-u-v)_+/((Q-u-v)u v) dif v dif u, $]
with the integrand defined to be zero outside $u+v<d$. The numerical verification below gives $J(1/2)<0.636$. #fin
#pagebreak()
== Choosing a source factor for each pair of prescribed primes

For the second part of Theorem 28, the level $Q$ in (259) will depend on the larger of the two exponents and occasionally on the source. Let $t$ be the exponent of the product of the two smallest prime factors of the source. Then
#eq(260)[$ 1/4<t<=2/5. $]
Split the source at $t=0.384$. In both classes use
#eq(261)[$ Q(u,v)=cases(0.60 & max(u,v)<=1/5,
 0.55 & 1/5<max(u,v)<=2/7,
 0.50 & max(u,v)>2/7). $]
In the class $t>0.384$, change $0.55$ to $0.50$ when $min(u,v)>1/5$. All exponents in (261) are approached from below.

The exception is necessary for the allocation used here. For instance at $t=0.398$ and prescribed exponents $0.225$ and $0.220$, the second capacity in (262) below is just $0.204$. Neither prescribed prime fits there, and their combined exponent exceeds the first capacity.

In the region of level $0.60$, choose the least source prime alone for the short variable of [4, Proposition 4.4]. It has exponent between $1/8$ and $1/5$. On the target the two prescribed primes are larger than all remaining sieve primes, since $(0.60-2a)/3<a$. The first cubic test holds on shrinking the upper limit for the two primes slightly. All subsequent odd tests are precisely those of the residual upper sieve. The two initial slots therefore place the whole list in the upper support at the chosen total level. Use [4, Proposition 5.2] as on pages 35–36.

Boundary strips at the fixed endpoints of (261) can be treated at level one half throughout. Their total cost tends to zero with their widths by the calculation of (259).
#pagebreak()
== The two capacities at level 0.55

In the middle region take both smallest source primes together for the short variable. The capacities for two modulus groups before allowing small fixed losses are
#eq(262)[$ t, quad c(t)=min(1-2t,(2-2t)/5). $]
These are exactly the bounds from (111) when the third group is the unit. Their sum is at least $0.55$ for the entire interval (260).

Suppose $u>=v$ by symmetry. When $t<2/7$, place $v$ in the first group and $u$ in the second. Indeed $v<0.23$ and $c(t)>=2/7$. When $t>=2/7$, place $u$ in the first and $v$ in the second. For $t<=0.384$ we have $c(t)>=0.232$, more than enough for $v$. For larger $t$ use $v<=0.20$ by the exception in (261). The narrow boundary strips at $u=2/7$ and $v=0.20$ are treated by (259).

With these strips removed, decrease both capacities by a fixed small amount and lower the total level by a larger multiple of that amount. This leaves room for a small initial sieve divisor as on page 32. Place the remaining large sieve primes in decreasing order. Their list satisfies (122) at the residual level, so at each step the sum of the remaining capacities is at least twice the exponent to be placed. Hence one of the groups can receive it.

The two source primes in the short variable satisfy Siegel–Walfisz on a separated box. Sum a nonprincipal character over one prime with the other fixed, using the two lower bounds $X^a$ and removing factors of the auxiliary modulus as on page 70. For large moduli the trivial progression bound suffices since the product coefficient is bounded. Each remaining source factor enters the complementary coefficient. Thus the source weights meet [4, Definition 4.3] after division by a bounded constant.
#pagebreak()
== Separation and the size of the exceptional class

In both higher-level calculations split the residual upper sieve into a small initial sieve and the large-prime sum as in (86)–(87) and [1, pp. 33–35]. Use a small-prime cutoff of exponent $xi$ and small modulus exponent $sqrt(xi)/4$ after choosing the fixed margins in the allocation. The small-prime comparison is valid before expanding the nonnegative large upper sum. The main upper estimate is the full upper linear sieve coefficient at ratio three, by the same ordinary comparison as (114) in [1]. The two prescribed primes contribute the reciprocal totients and have bounded total reciprocal mass.

Separate source and target prime intervals and all ordering and level tests as on page 36, at fixed $xi$. The short source product in (262) has two disjoint prime intervals, so the factors are identified uniquely. The prescribed prime slots on the target are distinguished from the sieve slots by their larger sizes. The factor $(d-u-v)_+$ can be frozen on the boxes with arbitrarily small logarithmic error. The proof of (110) applies with total modulus below a fixed exponent less than one. Let $X$ grow first, then decrease $xi$, then the losses in the total level and the fixed boundary widths. This gives (259) with (261) on each source class.

For $t>0.384$ the rank must be five, since six would give $t<=1/3$. Each of the three largest primes has exponent at least the second smallest. Hence the smallest exponent is at least $t-(1-t)/3>0.178$. The limiting mass of this source class is consequently at most
#eq(263)[$ (1-5 dot 0.178)^4/(4! 5! dot 0.178^5)<0.000285. $]
This follows by shifting each simplex coordinate down by $0.178$ and bounding the reciprocal density by its maximum. By (225), $e>0.0273$.
#pagebreak()
== Numerical verification of the three integrals

Split each axis at $1/8,1/5,2/7,0.335$ and divide each of the three intervals into $2048$ equal parts. On each rectangle the level is constant. Since $Q>d$, the function $(d-s)_+/(Q-s)$, extended by zero for $s>=d$, is nonincreasing. Thus the lower left corner gives an upper bound on the integrand in (259).

For reproducibility let $M=1400 dot 2048$, and write $x/M,y/M$ for that corner, with widths $h/M,k/M$. Put $Q_0=M Q$ and $d_0=M d$. Use zero when $x+y>=d_0$. Otherwise form the integers
#eq(264)[#smallfrm[$ r=ceil(10^6 (d_0-x-y)/(Q_0-x-y)), quad
 j=ceil((5 dot 10^6 r h k)/(3x y)). $]]
In units of $10^(-12)$ the sum of $j$ bounds (259) after division by $e$. The three upper sums are
#align(center)[#table(columns:2,align:(left,right),stroke:none,inset:5pt,table.hline(stroke:.55pt),
[Level],[Sum],table.hline(stroke:.3pt),
[Uniform $1/2$],[635214219404],
[(261) without the exception],[426687935173],
[(261) with both large labels demoted],[434911045138],
table.hline(stroke:.55pt))]
The first proves (257). By (263) the convex combination of the last two normalized bounds is below
#eq(265)[$ 0.4268+0.000285/0.0273 (0.435-0.4268)<0.427. $]
This proves the second assertion of Theorem 28. #fin
#pagebreak()
= How far the actual count can fall

We return to $N_X$ and $r_X$ of (219) and (232). Besides improving the upper threshold, the estimates give a lower bound on the same ratio, on the exact line of difference two. As before $T$ denotes the count of prime pairs with both entries in $I$.

*Theorem 29.* For all sufficiently large $X$ the classical estimates give
#eq(266)[$ 10.5096<(N_X-T)/calX<11.60939. $]
With the distribution inputs of [6, Lemma 25] and Theorem 28,
#eq(267)[$ 10.8692<(N_X-T)/calX<11.20559. $]
In particular, without any hypothesis on $T$,
#eq(268)[$ liminf_(X arrow.r infinity) r_X>0.87565 $]
classically, and the lower bound increases to $0.90561$ with the stated inputs. Under finiteness of the twins the corresponding upper limits are bounded by
#eq(269)[$ limsup_(X arrow.r infinity) r_X <0.96732 quad "or" quad <0.93367, $]
respectively. A lower estimate attaining the corresponding number along unbounded scales would thus suffice.

*Proof.* Let $l_0,u_0$ be the lower and upper coefficients on rough translates at the eighth root. Use $(4log 3,4.58890)$ for the ordinary level, or $(4.4734,4.5051)$ with [6]. The latter estimates also hold for $D$ as source. Its least prime supplies the short variable in [6, (224)]. Use $v_0=4$ or $10/3$ for the cost of a prime translate of $D$ as on page 75.
#pagebreak()
For the lower estimate in (222) retain just the nonnegativity of $[D,P]$. For the last term use $[B,D]<=[R,D]$ and reverse the orientation of the sieve. This gives
#eq(270)[$ (N_X-T)/calX>=l_0 b-u_0(1+e)-o(1). $]
For the upper estimate we now retain the last term. Classically use (256). For the larger level use
#eq(271)[$ [B,D]=[R,D]-[P,D]-[D,D]. $]
The first term has a lower bound, the second an upper bound. Thus by Theorem 28,
#eq(272)[#smallfrm[$ [B,D]/calX >= (4.4734-10/3-0.427)e-o(1) >= 0.713 e-o(1). $]]
This use of a lower bound requires the upper estimate on the two large ranks in (271). For $w_0=0.115$ and $0.713$ respectively, (222) gives
#eq(273)[$ (N_X-T)/calX<=u_0 b-l_0+(v_0-w_0)e+o(1). $]
Inserting (224) gives (266) and (267). Finally
#eq(274)[$ r_X=(SS/SS_z)(N_X/calX)(p_I/b_X)^2. $]
Use $SS_z arrow.r SS$ and $T>=0$ in the lower estimates, and $T=0$ eventually under finiteness for the upper ones. This proves (268)–(269). #fin

The remaining intervals in (268)–(269) both contain the prediction (235). The new estimates concern genuine pairs of integers and apply also to subsets chosen by inspecting the prime factors. They have not separated that prediction from the true count.
#pagebreak()
= A sign test separating two and four factors

There is a second use of the rank split. We can cancel the mixed pairs exactly before applying either sieve bound. We allow more ranks on one side of this comparison, at the cost of including some pairs with just one prime. The advantage is that a tie in two unweighted counts is sufficient.

For $d=10$ or $12$, write $R_d$ for the squarefree integers of $I$ rough through $X^(1/d)$. Let $A_d$ consist of its members with exactly two or exactly four prime factors and $J_d$ of its composite members of all other ranks. Thus
#eq(275)[$ R_d=A_d+F_d, quad F_d=P+J_d. $]
As before, sets in sums or brackets stand for their indicators. Define
#eq(276)[$ U_d=[A_d,A_d], quad
 V_d=[J_d,J_d]+[P,J_d]+[J_d,P]. $]
One can enumerate $V_d$ by starting from the members of $J_d$, checking each neighbor at distance two for membership in $F_d$, and counting pairs within $J_d$ only once. Neither count in (276) includes a pair of primes.

*Theorem 30.* For all sufficiently large $X$ the following intervals hold with classical distribution estimates alone.
#eq(277)[$ 0.0297 < (T-U_(10)+V_(10))/calX <0.1406, $]
#eq(278)[$ 0.3723 < (T-U_(12)+V_(12))/calX <0.3827. $]
Here the indices ten and twelve indicate the choices of $d$. In particular
#eq(279)[$ U_d>=V_d $]
on arbitrarily large scales for either choice suffices for infinitely many twin primes. At $d=12$ even $V_(12)-U_(12)<=0.3723 calX$ suffices.
#pagebreak()
== Exact cancellation of the mixed entries

*Proof.* Expand (275), preserving the orientation. The term $[A_d,F_d]$ occurs in both brackets below and cancels, giving
#eq(280)[$ U_d-V_d-T=[A_d,R_d]-[R_d,F_d]. $]
Thus only two single sieves are required. Each source is a union of a bounded number of ranks with all factors above a fixed power. The prime source in $F_d$ uses Bombieri–Vinogradov. The other ranks use the argument on page 74. All square and boundary errors tend to zero in pair units.

Let $a_d,f_d$ be the two limiting ordinary masses of $A_d,F_d$. Write $P_j(v)$ for the coefficient of $z^j$ in (195) and set $P_0(v)=1$ on nonnegative inputs. Then
#eq(281)[$ a_d=P_1(d-1)+P_3(d-1), quad
 f_d=sum_(j>=0,j!=1,j!=3) P_j(d-1). $]
Let $l_d,u_d$ denote the two limiting sieve coefficients on a translated argument. From the differential equations of the linear sieve in [3, (22)] one obtains
#eq(282)[#smallfrm[$ l_d=4 sum_(j>=1,j " odd") P_j(d/2-1), quad
 u_d=4 sum_(j>=0,j " even") P_j(d/2-1). $]]
Indeed the two numerators of [3] equal twice the odd and even sums at argument $s-1$, respectively. They have the required initial values, and (196) gives the coupled derivatives. The final factor two is the reciprocal of the limiting level. A fixed level below one half is used before taking this limit.

It follows from (280) that the lower and upper bounds for $(T-U_d+V_d)/calX$, up to $o(1)$, are
#eq(283)[$ l_d f_d-u_d a_d, quad u_d f_d-l_d a_d. $]
#pagebreak()
Use (225) with the same mesh and integer scale, extending the index through $11n$. The following enclosures are in units of $10^(-14)$.
#align(center)[#text(size:10.8pt)[#table(columns:3,align:(left,right,right),stroke:none,inset:4pt,table.hline(stroke:.55pt),
[Quantity],[$d=10$],[$d=12$],table.hline(stroke:.3pt),
[$a_d$ lower],[279970456967190],[334073006902243],
[$a_d$ upper],[279972653158673],[334075673939407],
[$f_d$ lower],[281486778403455],[339675562417764],
[$f_d$ upper],[281489078741954],[339678517687229],
[$l_d$ lower],[560470561485720],[673678425774232],
[$u_d$ upper],[562438301845752],[673824809657704],
table.hline(stroke:.55pt))]]
Substitution in (283) proves (277) and (278). #fin

== What the comparison tests

At both cutoffs the two- and four-factor set is smaller than its complement. The product of the ordinary masses would give $U_d/calX$ near $a_d^2$ and $V_d/calX$ near $f_d^2-1$. For $d=12$ the resulting difference exceeds $0.62$. This is a comparison value only. Under (161), every member of $A_d$ has the same Liouville sign, so the normalized entry $U_d$ instead tends to zero. An estimate of the true incidence inside $A_d$ is essential.

For a finite check, on $X=2^26$ the triples $(U_d,V_d,T)$ are
#eq(284)[$ (756799,614729,140944), quad (1158036,1020873,140944) $]
at ten and twelve respectively. They satisfy (280) by direct counting. The two values of $T-U_d+V_d$ are $-1126$ and $3781$. In particular the sign in (277) already fails if the qualification on the size of $X$ is dropped.
#pagebreak()
= Fixed ranks at a gap of exactly two after inserting primes

For the set in Theorem 30 we now change the smaller integer by allowing a prescribed number of additional prime factors. The larger integer retains the original restriction on its factors. The difference remains exactly two. We show that the resulting four counts, for either two or four large factors at each argument, have the product main terms once the number of inserted primes is sufficiently large and fixed.

We spell out the analytic dependence. The result uses the estimates and the proof of the bilinear theorem in the preprint [11]. We check a change of coefficient in that proof below. The quoted theorem as stated in [11] has a more restrictive coefficient. The present result is conditional on the cited analytic inputs.

Write $x=X/2$, $L'=log x$ and retain $L=log X$ and $l=log L$. Fix
#eq(285)[$ d in {10,12}, quad 0<rho_0<rho_1<1/2, quad
 0<kappa<min(rho_0,(1-2rho_1)/3). $]
Let $calM$ consist of the primes in
#eq(286)[$ exp((L')^rho_0)<p<=exp((L')^rho_1). $]
For fixed $r>=0$ let $calM_r$ consist of the products of $r$ distinct members, including one at $r=0$. Put
#eq(287)[$ W_r=sum_(a in calM_r) 1/a simt ((rho_1-rho_0) l)^r/(r!). $]
This follows by reciprocal prime summation. Terms with a repeated prime have negligible mass even after multiplication by a fixed power of $L$. Every $a$ is $X^(o(1))$ at fixed $r$.

For any integer $m>1$ write $D_j(m)$ for the indicator that $m$ is squarefree with $j$ prime factors, all greater than $X^(1/d)$. We do not require $m in I$ in this notation.
#pagebreak()
== Statement of the comparison

For $1<=i,j<d$, put
#eq(288)[$ b_j=P_(j-1)(d-1), quad N_(i j)(r)=
 sum_(a in calM_r) sum_(a h in I,a h+2 in I) D_i(h)D_j(a h+2). $]
As on page 93, $P_j$ is a simplex integral. No pair is counted twice, since the small primes dividing $a h$ determine $a$.

*Theorem 31.* With the inputs specified on page 95, there is a fixed integer $r_0$ such that, for every fixed $r>=r_0$,
#eq(289)[$ N_(i j)(r)=(b_i b_j+o(1)) W_r calX. $]
The result applies to each of the indicated ranks and also at the reversed orientation. More precisely, for any complex $gamma$ of modulus at most one, supported on squarefree $h$ rough through $X^(1/d)$, put
#eq(290)[$ F(n)=ind_(n in I,n+2 in I) sum_(a h=n,a in calM_r) gamma(h). $]
Then uniformly in $gamma$,
#eq(291)[#smallfrm[$ sum_n F(n) D_j(n+2)=(SS b_j)/L sum_n F(n)
 + o(W_r X/L^2). $]]

For even $r>=r_0$, the sum of (288) over $i,j in {2,4}$ counts pairs with *both ranks even*. Both inputs have least factor above $exp((L')^rho_0)$, one has all its factors above $X^(1/d)$, and the other has exactly $r$ factors below that power. After division by $W_r calX$ the sum tends to $a_d^2$ as defined in (281). In particular the limiting value exceeds $11.16$ at $d=12$.

The requirement $r>=r_0$ is essential to the argument. At $r=0$ the same sum of four entries is exactly $U_d$ of (276).
#pagebreak()
== Reduction to separated prime intervals

Use [11, §2] with band parameter two and upper exponent $rho_1$. Put $Z=exp((L')^(1-kappa))$ and $R_Z(n)=ind_(P^-(n)>Z)$. In this section $V(Z)=product_(p<=Z)(1-1/p)$. Let $K$ be the number of bands needed for the bilinear estimate on page 98 at saving $1000$, with a fixed logarithmic allowance of ten on the second coefficient. Take
#eq(292)[$ r_0=4(K-1)+1. $]
Divide the interval of logarithms in (286) into consecutive intervals $(w,2w]$, starting at $(L')^rho_0$ and discarding an incomplete final interval. Every fourth interval forms a grid with ratio sixteen. Any such grid is part of an admissible system of [11] after extending backwards until the initial logarithm lies in $((L')^kappa/16,(L')^kappa]$. Thus the initial logarithm exceeds every required constant times $log L'$ eventually.

Call a product regular when each factor belongs to a different complete interval. The discarded products have reciprocal mass $O_r(l^(r-1))$ by bounded reciprocal mass per interval and summation over a repeated interval. At each $a$ the upper sieve on $h$ and $a h+2$ through $X^(1/24)$ gives
#eq(293)[$ hash{h:a h in I, P^-(h(a h+2))>X^(1/d)} ll_r X/(a L^2). $]
Here the left side may be zero. The two linear forms exclude two classes at every odd prime outside $a$, with the usual single class at two. Primes dividing $a$ cost a factor $1+o(1)$ in total. A fixed small power of $X$ suffices for this upper sieve. The one-variable count of rough $h$ is $O_r(X/(a L))$. Thus both sides of (291) lose $o(W_r X/L^2)$ upon discarding irregular products.
#pagebreak()
For each regular choice of intervals at least $K$ belong to the same grid. Choose $K$ of them by a fixed rule and write $a=u b$ with $u$ their product of primes. The remaining primes in $b$ are absorbed into the variable $b h$. The latter determines both $b$ and $h$ uniquely, including when $b=1$. Thus the corresponding contribution to (290) has the form
#eq(294)[$ F_0(n)=ind_(n in I,n+2 in I) sum_(u j=n,u in calU) gamma_0(j), $]
where $calU$ is the product set of the chosen bands and $abs(gamma_0)<=1$. We use that the bands are full and their prime coefficients equal one. The $O_r(l^r)$ choices of intervals cost less than one additional power of $L$ eventually.

== The bilinear input and its coefficient

We give details of the form of [11, Theorem 28] used here. For dyadic scales $M,N>=x^(1/6)$ with $M N asymp x$, let $beta_k$ be supported on $Z$-sifted integers of a subinterval of $(N,2N]$, bounded by $L^10$. For a bounded coefficient $alpha_m$ supported on $Z$-sifted integers of a subinterval of $(M,2M]$, suppose that for every fixed $B>0$, all characters $chi$ of moduli at most $L^B$ and all subintervals $J$,
#eq(295)[$ sup_(abs(t)<=x^3) abs(sum_(m in J) alpha_m chi(m) m^(i t)) ll_B M L^(-B). $]
Then the estimate required for (294), without its interval restriction and with $nu=plus.minus 2$, is
#eq(296)[$ sum_(m,k) alpha_m beta_k sum_(u j=m k+nu,u in calU) gamma_0(j) ll x L^(-1000). $]
All fixed coefficients of bounded size can first be normalized.
#pagebreak()
== Checking the change in [11, §8]

The original first coefficient in that section contains the Möbius function of the rough part. The following describes the dependence of the proof on it, so the modification can be checked independently of the application to prime products.

After Cauchy's inequality removes $gamma_0$, the first coefficient occurs at two endpoints of the determinant sum. The common-prime and zero-determinant errors use its absolute bound. The identification of the endpoints in [11, (8.3)] and the norm estimate (8.4) use dyadic support and the same bound. At nonzero determinant, primitivity in that argument follows from the roughness of the second sequence. None of these steps require a multiplicative first coefficient. The subsequent operator and trace estimates through (8.12) are independent of the endpoint values once the norm is bounded.

In the major-arc integral (8.13), the second moment (8.14) uses the divisor bound on the product coefficient. The denominator of each major arc is bounded by a fixed power of $L$ and hence below $Z$. The part of $m$ supported on the primes of that denominator is therefore one. In the notation of [11, p. 36] only $s_0=s'_0=1$ occurs.

For (8.15) the part where the prime polynomial is small again uses (8.14). On the exceptional intervals of [11, Lemma 34] the only further input on the first sequence is the bound for its normalized twisted sum. By (295) this bound is $O_B(L^(-B))$ for any required saving, directly, including conjugates. The frequencies in that step are below $x^2$ for large $x$. Use Lemma 34 for the integral of the squared second polynomial on the exceptional intervals, exactly as in [11, p. 37]. Thus no factor equal to the full length of the frequency range is lost. This verifies the replacement in (296), subject to the estimates in that proof.

In the long-prime calculation we will also use the original coefficient of [11, Theorem 28] without modification.
#pagebreak()
== Verifying the twisted bound

We need a version for prime products centered by a variable density. First, for $x^delta<=Y<=4x$ with fixed $delta>0$, write
#eq(297)[$ B_Z(m)=ind_(m " prime")-R_Z(m)/(V(Z) log m). $]
On $Y<m<=2Y$ and all its subintervals this coefficient satisfies (295) with scale $Y$. The assertion is uniform in $Y$.

For $abs(t)<=L^D$ with $D$ fixed, use Siegel–Walfisz for the prime term. In the second term expand the exclusion through $Z$ by inclusion and exclusion up to $floor(l^2)$ factors. All retained divisors are $x^(o(1))$. The first omitted factorial moment saves every fixed logarithmic power by the estimate $O(l)$ for the sum of reciprocal primes. For a nonprincipal character the retained inner sums on the free integer have elementary cancellation over complete periods. For the principal character, $Z$ exceeds its modulus, and the rough count is $V(Z)$ times the interval length to the required accuracy. Partial summation supplies the logarithmic weight and the twist on both sides. This proves cancellation with the precise density of (297).

Here are details for $L^D<abs(t)<=x^3$. On a scale $H>=x^(delta/2)$ the sum of $R_Z(n)chi(n)n^(i t)$ saves any desired logarithmic power relative to $H$ when $D$ is large enough. Expand the exclusion as before. For the free integer in each term the scale $H'$ exceeds $x^(delta/3)$, and the reciprocal divisors cost only logarithmic powers.

Split into residue classes modulo the character modulus $q<=L^B$. For $abs(t)<=(H')^(1/3)$, comparison with the integral on each progression costs $O(1+abs(t))$ there. The integrals together cost $O(H'/abs(t))$. This proves the required bound on this range.
#pagebreak()
For larger $abs(t)$ put $Y'=H'/q$ and take a fixed integer $j>20/delta+3$. On a progression the absolute $j$th derivative of the phase $t log(q v+b)/(2 pi)$ is comparable to $abs(t)/(Y')^j$ with constants depending only on $j$. The sign is constant. For an interval of length at most $Y'(H')^(-1/(6j))$ use its length plus one. On longer intervals of length $W$, with $lambda_0$ the lower derivative bound, we have
#eq(298)[$ lambda_0 W^j gg_j (H')^(1/6), quad lambda_0 ll_j x^3 (Y')^(-j). $]
The second quantity is bounded by a negative power of $x$, since $Y'>x^(delta/4)$ eventually. The derivative estimate [12] gives a power saving on each progression. This completes the estimate of the free rough sum, also with a logarithm by partial summation.

For the prime term use
#eq(299)[$ Lambda R_Z=(mu R_Z) star (R_Z log), $]
with pointwise multiplication inside each parenthesis and Dirichlet convolution between them. This follows from complete multiplicativity of $R_Z$. For the first convolution variable at most $sqrt(Y)$, use the free rough estimate on the second. For larger first variable use [11, Lemma 30] on that variable with the second fixed. Dyadic subdivision and reciprocal summation cost only powers of $L$. Prime powers of exponent at least two are negligible. Partial summation removing the logarithm now proves (295) for the prime term at the large frequencies, and the free rough estimate gives it for the other term of (297).

All the bounds on the long variables can use a smaller fixed $delta$ to allow constant factors in the interval endpoints.
#pagebreak()
== A block of primes in the first coefficient

Take distinct disjoint intervals of primes with lower endpoints greater than $x^0.08$, and require their product to be in a dyad of scale $M$. Single out one interval $J_0$. Let $r'$ run over the products of one prime in each remaining interval, using one if none remain. Let $D(m)$ be the number of these factorizations of $m$, including the distinguished prime. Define on the dyad
#eq(300)[$ rho_M(v)=sum_(r',v/r' in J_0) 1/(r' log(v/r')), $]
#eq(301)[$ alpha_m=D(m)-R_Z(m) rho_M(m)/V(Z). $]
In (300) membership refers to the real interval. The contribution for fixed $r'$ has supremum and total variation $O(1/(r' L))$. Consequently the same norms of $rho_M$ are $O(1/L)$ by reciprocal prime summation. In particular $alpha$ is bounded.

To verify (295), first subtract from $D$ the measure on integers $m=r's$ with weight $R_Z(s)/(V(Z)log s)$, for $s in J_0$. The difference satisfies (295) by (297), at fixed $r'$ and then by reciprocal summation. At large frequencies the subtracted measure and the second term of (301) each satisfy (295) separately by the free rough estimate. At small frequencies use the rough progression calculation of page 100. Nonprincipal twists give negligible contributions. For the principal character the first measure gives the sum of integrals
#eq(302)[$ sum_(r') integral_(s in J_0,r's in J) s^(i t) (r')^(i t) (dif s)/(log s)
 = integral_J v^(i t) rho_M(v) dif v. $]
This is just the main term of the second measure. All primes entering $r'$ exceed $Z$ for large $x$, so both measures are supported on rough integers. This proves the required coefficient estimate.
#pagebreak()
== Distribution of the marked source

For $F_0$ of (294) put $Delta=(L')^(-kappa/4)$. For every fixed $B,C>0$, one has
#eq(303)[#smallfrm[$ sum_(q<=x^(1/2-Delta/3)) tau(q)^C max_((b,q)=1) max_J
 abs(sum_(n in J,n equiv b mod q) F_0(n)-(sum_(n in J) F_0(n))/ph(q))
 ll_(B,C) x L^(-B). $]]
Here $J$ ranges over subintervals of $I$. To check this, separate a prime in one selected band. The remaining factor has a bounded coefficient independent of that prime, since its other band factors and the original $h$ are uniquely determined. The prime coefficient is precisely the prime indicator of the band. None of $gamma(h)$ or the selected residual primes impose a further condition on this prime.

Split into dyads on the two variables and a relative mesh $1+L^(-D)$. Product boundary errors for the maxima cost arbitrary logarithmic savings by the pointwise bound one and the lengths of the strips, taking $D$ sufficiently large. The first scale is at least $exp((L')^rho_0)/2$, the second $x^(1-o(1))$. Thus in the large sieve estimate (216) the terms involving the lengths save every logarithmic power, and the last term has the saving $x^(-Delta/3)$. Use Siegel–Walfisz on the prime slot for small conductors. The arguments of page 70 give the divisor weights and the coprimality correction since every input prime exceeds $exp((L')^rho_0)$.

In particular let $k$ be odd, supported on primes above $X^(1/d)$, with $k<=x^(1/2-Delta)$. Here the prime restriction means that all prime divisors of $k$ exceed the indicated power. On the translate $n+2=k m$ one may impose $R_Z(m)$ by small prime expansion as on page 100.
#pagebreak()
For weights $c_k$ bounded by a fixed divisor power the resulting comparison, with errors summed absolutely in $k$ before weighting, is
#eq(304)[#smallfrm[$ sum_(n: k divides n+2) F_0(n) R_Z((n+2)/k) B_k((n+2)/k)
 approx (SS V(Z))/k sum_n F_0(n) B_k((n+2)/k). $]]
In this formula $k$ is fixed inside each comparison, and each $B_k$ has supremum and variation bounded by a fixed power of $L$. The total weighted error is $O_B(x L^(-B))$ for every fixed $B$.

Indeed the small odd divisor $e$ is at most $Z^(l^2)=x^(o(Delta))$, so $k e$ lies within (303). The factors are recognizable, and the omitted factorial moments save arbitrary powers, including after the divisor weights by Cauchy's inequality. The reciprocal totients of the small divisors give (106) with $Z$ in place of the cutoff there. All replacements of $1/ph(k)$ by $1/k$ cost a negligible amount. Partial summation gives the variable weights as stated.

== The long prime case

Suppose the output has the form $n+2=b p$ with $p$ prime and $b<=x^0.18$ a product of at most eleven primes above $X^(1/d)$, or $b=1$. Include any fixed restrictions on the factors of $b$. We evaluate the sum with this output against $F_0$. This case also covers the prime itself.

Use the expansion (402)–(404) of [1], changing the cutoff on the von Mangoldt slot from $U$ to
#eq(305)[$ U=x^(1/5), quad V_b=x^0.19/b. $]
Thus the second sum has $l_1<=V_b$ for the von Mangoldt variable, and the third has the cofactor $v>V_b$ with coefficient $sum_(l_1 divides v,l_1>V_b) Lambda(l_1)$. The new cutoff is at least $x^0.01$.
#pagebreak()
More explicitly, impose $R_Z$ on $(n+2)/b$ and replace its prime test by the von Mangoldt function divided by $log((n+2)/b)$. Prime powers cost $O(x^(0.6+o(1)))$ by summing over $b$. The signed expansion before division by the logarithm is
#eq(306)[#smallfrm[$ sum_(d_1 s=(n+2)/b,d_1<=U) mu(d_1) R_Z(d_1 s) log s $]]
#align(center)[#smallfrm[$ -sum_(d_1 l_1 s=(n+2)/b,d_1<=U,l_1<=V_b) mu(d_1) Lambda(l_1) R_Z(d_1 l_1 s) $]]
#align(center)[#smallfrm[$ +sum_(d_1 v=(n+2)/b,d_1>U,v>V_b) mu(d_1)R_Z(d_1 v)
 sum_(l_1 divides v,l_1>V_b) Lambda(l_1). $]]
For the third term use (296) with $m=d_1$ and $k=b v$. The first variable exceeds $x^0.2$ and the second exceeds $x^0.19$. The second coefficient is bounded by $O(L)$, since the eligible divisors $b$ of $k$ have bounded multiplicity. In particular the cutoff depending on $b$ is entirely inside the second coefficient. The original admissible first coefficient of [11] suffices.

To allow division by $log((n+2)/b)$, first subdivide $b$ into intervals of relative width $L^(-20)$ and freeze $b$ in the logarithm alone. One can do this before (306), on the original prime powers, with negligible loss. For the resulting smooth function of $n+2$ use partial summation or Fourier inversion in the logarithm as in [1, p. 134]. For partial summation, an additional product endpoint may be imposed on $F_0$ by the same Mellin separation. The required twist on the first coefficient is allowed in [11].
#pagebreak()
For the first two terms of (306) use (304) at $k=b d_1$ and $k=b d_1 l_1$. Their exponents are at most $0.38$ and $0.39$ respectively. Each modulus can have several representations, bounded by fixed divisor powers. The comparison with a separate weight for each representation follows from the interval maximum in (303), charging the divisor power. The source and the translate are odd, and only rough variables in (306) occur.

Write
#eq(307)[$ D=sum_(d_1<=U) (mu(d_1) R_Z(d_1))/d_1, quad
 E=-sum_(d_1<=U) (mu(d_1) R_Z(d_1) log d_1)/d_1. $]
Then $D$ and $V(Z) E-1$ are smaller than every fixed negative power of $L$ by [11, Lemma 23] at the auxiliary integer one. Its use of reciprocal totients instead of reciprocals makes only $O(L^C/Z)$ difference, since all factors are above $Z$.

In the first principal term, $log s=log((n+2)/b)-log d_1$. The first part multiplies $D$, the other gives $E$. The entire second principal term contains $D$ since $V_b$ is independent of $d_1$. Applying (307) and restoring the logarithmic weight, the resulting answer is
#eq(308)[$ SS sum_n F_0(n) sum_b 1/(b log((n+2)/b)) $]
up to $O(x L^(-5))$. The $b$ restrictions here concern the product alone and the final prime is automatically larger than each factor in it. The sign of the shift does not affect the argument.

This calculation treats the range where no fixed-power splitting into two sufficiently long variables is available. We next describe the split on the rest of the support.
#pagebreak()
== Grouping the remaining output factors

Take the primes of the output in increasing order and use logarithmic exponents to base $x$. Remove the case where the product of all but the largest is at most $x^0.18$, already treated in (308). At rank two only, set aside the interval in which the smaller exponent exceeds $1/2-2Delta$.

On the remaining domain choose a group with product $k$ as follows. At rank two take the smaller prime. At rank at least three take one prime other than the largest in $[x^0.17,x^0.49]$ if available, with a fixed priority by size. If none is available, at most one prime exceeds $x^0.49$, since any third prime has exponent greater than $0.08$. The primes below $x^0.17$ therefore have total exponent above $0.18$. Take the shortest initial segment reaching $0.17$, omitting the largest prime of the whole list. This gives exponent below $0.34$.

The other group has product $m$. Throughout we have
#eq(309)[$ k>=x^0.17, quad k<=x^(1/2-Delta), quad m gg x^(1/2+Delta) $]
for sufficiently large $x$. This permits use of (296) and of (304) on the same box.

Subdivide the prime intervals on a relative mesh of width $L^(-12)$, including the individual cutoff points. Keep the full product interval in $F_0$. Discard boxes crossing order boundaries or the boundary of a partial product condition. Fixing the other primes and summing one last in a relative interval of width $O(L^(-12))$ gives reciprocal loss $O(L^(-12)+x^(-0.08))$ for each kind of boundary. All other prime slots have bounded reciprocal mass. The lost number of tuples is $O(x L^(-12))$, also sufficient against $F_0$ since $abs(F_0)<=1$. On the remaining boxes all tests are fixed and the slots occupy disjoint intervals.
#pagebreak()
Distinguish the largest prime in the $m$ group for (300). Apply (296) with $nu=-2$, the coefficient (301), and the product indicator for the $k$ group. The support of $F_0$ retains the required interval automatically. Dyadic subdivisions can be used in both groups, with strict room in the lengths by (309). The per-box error can be summed, since there are at most $O(L^(13j+2))$ boxes including the two dyadic indices and $j<=11$.

In the remaining term use (304) with $B_k$ given by $rho_M/V(Z)$ on the dyad. The variation bound on page 102 suffices. The factor $V(Z)$ cancels, giving
#eq(310)[$ SS sum_n F_0(n) sum_k 1/k rho_M((n+2)/k) $]
per box, up to negligible errors. The inner sum is over the $k$ products of that box. It can be restricted to dyads for $m$ by the support of the weight. The saving in (303) may be chosen after the mesh.

== The balanced two-prime strip

For the discarded rank-two case write $n+2=p q$, $p<q$, $x^(1/2-2Delta)<p<=sqrt(2x)$. Fix the full multiplier $a$ in (286)–(288). If $a h+2=p q$, the integers $q$ lie in a single class modulo $a$ since $p$ exceeds all the factors of $a$. The free length is comparable to $x/(a p)$ and exceeds $x^0.45$. In its progression parameter the two linear forms $q$ and $(p q-2)/a$ have distinct roots at odd primes outside $a p$, and only one excluded class at each odd prime of $a p$. A two-dimensional upper sieve through $x^0.04$ bounds their count by
#eq(311)[$ ll_r x/(a p L^2). $]
#pagebreak()
The product of local corrections at primes of $a p$ stays bounded. The contribution of the balanced strip is therefore $O_r(Delta W_r X/L^2)$ by reciprocal prime summation. In particular no assertion of uniform distribution at level exactly one half was needed.

== Computing the common main term

Substitute (300) into (310) and combine the result with (308). The product $b$ of the $j-1$ primes other than the largest is now $k r'$ on the grouped part. On both parts we have the same density at $y=n+2$,
#eq(312)[$ sum_b 1/(b log(y/b)), $]
where the factors of $b$ are in increasing order, above $X^(1/d)$, and the final real variable $y/b$ exceeds each of them and the cutoff. For $j=1$ this means $1/log y$.

The boxes exhaust this domain apart from the strips just treated. To restore the strips in (312), the order test involving $y/b$ now uses a fixed value of $y$ rather than an independent last prime. If the largest factor of $b$ is within relative distance $O(L^(-12))$ of $y/b$, then fixing the remaining factors still restricts that largest factor to such a relative interval, since its square lies near a fixed value. Other proper product boundaries are treated by the same one-variable reciprocal estimate. The rank-two strip costs $O(Delta/L)$ in (312).

Uniformly for $y in I$ the value in (312) is
#eq(313)[$ (b_j+o(1))/L. $]
Indeed after multiplication by $L$, reciprocal prime summation gives the integral on the ordered simplex with measure $1/(t_1 dots t_j)$ in the first $j-1$ coordinates. The sum of coordinates is $log y/L=1+O(1/L)$, and each coordinate is bounded away from zero. This is the same integral as in (281).
#pagebreak()
The total of $abs(F_0)$ over all choices of intervals is $O_r(W_r X/L)$ by the ordinary upper sieve on $h$. Hence the uniform error in (313) has the required total size. Equations (308) and (310), with the discarded parts on pages 97 and 109, prove (291).

Finally use $gamma=D_i$. For each $a in calM_r$, the interval for $h$ has length $H/a+O(1)$. The same simplex computation gives uniformly
#eq(314)[$ sum_(a h in I,a h+2 in I) D_i(h)=(b_i+o(1)) H/(a L), $]
since $log a=o(L)$ uniformly. Sum over $a$ and apply (291). For the reversed shift change $nu$ to two, leaving all local products the same. This proves Theorem 31. #fin

== Conditional frequencies for the original cofactors

For each squarefree $h$ rough through $X^(1/d)$ write $M(h)$ for the number of $a in calM_r$ with both $a h,a h+2 in I$. Write $M_j(h)$ for the number of these choices with $D_j(a h+2)=1$. The uniformity in (291) yields
#eq(315)[$ sum_h abs(M_j(h)-(SS b_j)/L M(h))=o(W_r X/L^2). $]
Indeed take the signs of the differences as the coefficient on $h$. In particular this is still true on restricting to $D_i(h)=1$. By (314), for every fixed $epsilon>0$, the fraction of these cofactors in the measure weighted by $M(h)$ for which
#eq(316)[$ abs((L M_j(h))/(M(h))-SS b_j)>epsilon $]
tends to zero, omitting zero weights. This is stronger than merely knowing the total in (289). It allows one to condition on an event depending on the original cofactor, subject to the size of the error in (315).
#pagebreak()
= Comparing the inserted and empty products

Use $d=12$. Define $U(r)$ by summing $N_(i j)(r)$ over $i,j in {2,4}$. Define $V(r)$ by summing over all pairs of indices in ${1,3,5,6,7,8,9,10,11}$ except $(1,1)$. Here the first rank refers to the cofactor $h$, and the second to $a h+2$. In particular
#eq(317)[$ U(0)=U_(12), quad V(0)=V_(12), quad W_0=1. $]
For any fixed even $r>=r_0$ the marked comparison in Theorem 31 gives
#eq(318)[$ (U(r)-V(r))/(W_r calX)=a_(12)^2-f_(12)^2+1+o(1). $]
The right side is greater than $0.6223$ for large $X$ by page 94. Put
#eq(319)[$ D(r)=(U(r)-V(r))/W_r-(U(0)-V(0)). $]

*Corollary 32.* Under the inputs of Theorem 31, for every sufficiently large $X$,
#eq(320)[$ T+D(r)>0.9946 calX. $]
Consequently it is sufficient for infinitude to have $D(r)<=0.9946 calX$ for one such fixed $r$ on unbounded scales.

*Proof.* Add (278) and (318). The signs of $U(0)$ and $V(0)$ in (319) follow from the subtraction in (280). #fin

One cannot set $r=0$ in the proof of (318). In particular, the positive main term for the even ranks at $r>=r_0$ counts no member of the unmarked pair population at the first position. Both this support restriction and the normalization by $W_r$ matter in (320).
#pagebreak()
== Where the marked estimate stops

The number of prime factors required in (292) is fixed but can be large. In the proof of [11, §8, p. 35] the moment estimate uses, in its notation,
#eq(321)[$ R (J+1)^(-K), quad R=ceil((L')^(rho_1+2kappa)), quad
 J=floor((L')^kappa). $]
At $K=2$ this displayed quantity grows as $(L')^rho_1$. The quoted argument uses $K$ large enough for a prescribed saving. A choice of $r=2$ does not follow by continuity in the parameters. Even a result for two marked factors would leave those factors below the fixed power in Theorem 30.

The distinction can also be tested using the model on pages 49–54. With the parameters in (163), every prime in (286) is below $Z_*$ for large $X$. Thus the density in (161) is one on any pair whose first argument has at least one such factor. On the independent baseline of page 54, in pair units, the rank masses in (288) multiply to give the right side of (289) up to $o(W_r)$ by (314) and ordinary prime summation. The model therefore reproduces these *aggregate* predictions for every fixed positive $r$, yet gives limit zero for $U(0)/calX$.

That observation is about the aggregate comparison. The cofactor estimate (315) and the congruence conditions below involve the individual integers. They merit separate tests before using an argument based on removing the factors.
#pagebreak()
= Keeping the original cofactor and its residue

We next keep $h$ in the original interval $I$, and allow the scale of the shifted pair to increase. This permits a test even when the choice of $h$ depends on the primality of $h-2$ or $h+2$. We require every multiplier to preserve the residue of $h$ modulo all sufficiently small primes.

Take $d=12$. Fix $rho_1=1/4$, $kappa=1/10$ for the bilinear input and a fixed even $r>=K$ with $K$ as on page 97. Choose $0<delta<min(1/20,1/(4r))$ and define
#eq(322)[$ s_i=16^(i-1)L^delta, quad Y_i=exp(s_i), quad Y=product_(i=1)^r Y_i. $]
Use one prime $p_i$ in each $(Y_i,2Y_i]$, with
#eq(323)[$ a=product_i p_i, quad a equiv 1 mod W, quad
 W=product_(p<=w) p, quad w=1/4 log L. $]
Let $calA$ be the set of these products, and put
#eq(324)[#smallfrm[$ C_W=product_(p<=w) (1-1/p)^(-1)
 product_(p>w) (1-1/(p-1)^2). $]]
The first product includes two. For a sign $s in {-2,2}$ use the set
#eq(325)[$ calH_s={h in R_(12):(h+s,W)=1}. $]
We keep the definition of $D_j$ on page 95, so the cutoff is $X^(1/12)$ even at the slightly larger output scale. In particular $D_j(a h+s)$ is tested without an interval restriction.

For rank two let $D_2^-$ include just the members of $D_2$ whose smaller prime is at most $X^(1/2-3L^(-1/40))$. At the other ranks put $D_j^-=D_j$.
#pagebreak()
*Theorem 33.* Under the inputs of Theorem 31, for either sign and all but $O(X L^(-3))$ members of $calH_s$, simultaneously for $1<=j<=11$,
#eq(326)[$ 1/abs(calA) sum_(a in calA) D_j^-(a h+s)=(C_W)/L (b_j+o(1)). $]
The errors are uniform outside the exceptional set. In particular, at rank two the right side gives a lower bound with a vanishing loss also for the full indicator. One may impose any further restriction on $h$ while keeping the same absolute exceptional count.

*Proof.* The prime number theorem gives $W=L^(1/4+o(1))$. Siegel–Walfisz applies to each prime interval in (322) modulo $W$, since $delta$ is fixed. Fixing all but the first prime, the remaining residue is a single reduced class. Hence
#eq(327)[$ abs(calA) asymp_r Y/(ph(W) product_i s_i) gg_r Y L^(-1). $]
The implied constants may also depend on $delta$. The divisors inserted on any input $h in calH_s$ are uniquely recognizable in $a h$.

Partition the output $a h+s$ into a bounded number depending on $r$ of dyads with lower endpoints $x'$ comparable to $X Y$. On each, the logarithms in (322) satisfy the permitted starting and upper bounds in [11, §2], since $delta<kappa$ and $log x'=L+O_r(L^delta)$. Each dyadic prime interval is a subset of a complete band. Use the first $K$ primes in (296), absorbing the others into the cofactor by unique factorization. The restriction $a equiv 1 mod W$ is implemented as
#eq(328)[$ 1/ph(W) sum_(chi mod W) chi(a). $]
This keeps the coefficients on the band primes separated, and the triangle inequality costs no factor $ph(W)$ after normalization.
#pagebreak()
== The local product after preserving residues

Let $gamma$ be any coefficient of modulus at most one on $calH_s$. In (303) use the source $a h$ with this coefficient and restrict the moduli $q$ to $(q,W)=1$. For each character in (328) the free prime slot is twisted by a character modulo $W$. A nonprincipal character of small conductor dividing $q$ remains nonprincipal when multiplied by the twist, by coprimality. Siegel–Walfisz still gives arbitrary logarithmic savings since $log Y_1=L^delta$. The large sieve argument for the other conductors has unchanged size bounds. This proves the restricted (303).

Every translate $a h+s$ is already coprime to $W$. Thus in (304) omit all small primes through $w$, using only moduli coprime to $W$. The local product on the remaining small primes is
#eq(329)[$ product_(w<p<=Z) (1-1/(p-1))
 = C_W V(Z)(1+O(1/Z)). $]
Here $Z$ uses the local dyad. The computations of (307)–(308) and (310) apply with $C_W$ in place of $SS$. There is no need to remove any primes from the definition of the rough variable itself, since the omitted exclusions hold on the actual support.

The two largest factors in the rank-two transition interval require care. By definition $D_2^-$ omits the entire strip of page 108 at every output dyad for sufficiently large $X$, since $log x'=L+O_r(L^delta)$. The remaining restrictions are fixed on individual prime slots. No aggregate error from (311) is needed here. Keep the continuous last variable in (312), with its actual restrictions, before applying the prime number theorem.

All boundary estimates on pages 105–109, except the omitted (311), now give total error $O_r(X Y L^(-5))$ against arbitrary $gamma$. In (312) the narrow strip removed from the main density has length tending to zero in the normalized exponent.
#pagebreak()
Denote the resulting density of (312) by $q_j(y)$, using the restriction in $D_j^-$ and the same cutoff as (325). Thus
#eq(330)[$ q_j(a h+s)=(b_j+o(1))/L $]
uniformly for the inputs considered. The total error before using this asymptotic is uniform in $gamma$. Choosing signs and dividing by (327) gives
#eq(331)[#smallfrm[$ sum_(h in calH_s) abs(1/abs(calA) sum_(a in calA)
 (D_j^-(a h+s)-C_W q_j(a h+s))) ll X L^(-4). $]]
At most $O(X L^(-3))$ terms exceed $1/L$. Since $C_W$ tends to infinity by Mertens' theorem, this error is $o(C_W/L)$. Combining with (330) and taking the union over the eleven ranks proves (326). #fin

== Application to the neighbors of Chen primes

Use the quantitative Chen theorem with the lower bound $p^(1/10)$ on both prime factors in the composite alternative [13, §6]. We only need the conclusion on an unbounded sequence of dyads.

*Corollary 34.* Under the inputs of Theorem 33, if there are finitely many twins then on arbitrarily large scales there are $gg X/L^2$ squarefree semiprimes $h in I$ such that $h-2$ is prime, both factors of $h$ exceed $X^(1/12)$, and for these same $h$
#eq(332)[#smallfrm[$ hash{a in calA: D_2(a h-2)+D_4(a h-2)=1}
 >= (3.3407-o(1)) (C_W abs(calA))/L. $]]
Each such $a h$ has exactly $r+2$ prime factors and is squarefree. The smaller member $a h-2$ has rank two or four. In particular both ranks are even at the exact difference two, and $a h-2 equiv h-2 mod W$.
#pagebreak()
*Proof.* Take $h=p+2$ for the Chen primes in the interior of the dyad. Under finiteness, the prime alternative disappears above a fixed threshold. Squares cost $O(sqrt(X))$ and the endpoint shifts cost $O(1)$. The lower bound on the two factors exceeds $X^(1/12)$ for large $X$. Thus $h in calH_(-2)$, and the exceptional set in (326) has size negligible relative to the number of remaining choices of $h$. Equation (332) follows by adding the two rank estimates and using the lower bound for $a_(12)$ on page 94. The inserted primes are distinct and smaller than every factor of $h$. #fin

For example, the outputs in (332) can themselves be required to have rank four, replacing $3.3407$ by $0.9427$. The value follows from $b_4=a_(12)-log 11$.

== The remaining comparison

The marked inequality in (332) and the empty-product test play different roles. At $a=1$ the smaller member selected in Corollary 34 is prime by construction. At the displayed nonunit products it can instead be a product of four large primes. Congruence modulo $W$ alone therefore does not propagate this rank condition to $a=1$.

A second distinction concerns size. On every marked pair just produced, each prime from (322) divides the larger member. Even though those primes tend to infinity and their number is even, each is below the twelfth root of the scale of that pair. The pair is therefore excluded from $U_(12)$. To apply (279) or (320) one needs control of the change in the count when the additional factors are absent. The proof in this section supplies a comparison population of genuine pairs for that question.
#pagebreak()
= Additional factors at either endpoint

The same method permits a fixed number of extra primes on the other side as well. It is useful to keep all numbers of insertions, including zero, in the same array. Use the notation (285)–(288) and let
#eq(333)[#smallfrm[$ N_(i j)(r,s)=sum_(a in calM_r,c in calM_s)
 sum_(a h,c k in I,c k-a h=2) D_i(h) D_j(k). $]]
Thus $N_(i j)(r,0)=N_(i j)(r)$. Each pair satisfying the conditions has a unique representation. If $a$ and $c$ share a prime they cannot occur since their primes are odd.

*Theorem 35.* Subject to the inputs of Theorem 31, for each fixed $r,s>=0$ with $max(r,s)>=r_0$ and $1<=i,j<d$ one has
#eq(334)[$ N_(i j)(r,s)=(b_i b_j+o(1)) W_r W_s calX. $]
In particular in the array of fixed indices the only entries for which this proof supplies no limiting product are in a fixed finite square. The assertion is pointwise in the indices, with no uniformity claimed as either index increases with $X$.

More generally if $r>=r_0$ we may impose an arbitrary weight $eta(c)$ of modulus at most one on the second product. With $F$ as in (290), we have
#eq(335)[#smallfrm[$ sum_n F(n) sum_(c in calM_s,c divides n+2) eta(c)D_j((n+2)/c)
 = (SS b_j)/L (sum_(c in calM_s) eta(c)/c) sum_n F(n) + o(W_r W_s X/L^2). $]]
Here the estimate is additive, even when the reciprocal sum on the right vanishes. For $s>=r_0$ the exchanged statement holds by changing the sign of the shift.
#pagebreak()
== A short product in the first coefficient

*Proof.* We describe the changes to the proof of Theorem 31. The case $s=0$ is already proved. On the second side divide the translated integer by $c$ before grouping its large factors. The quotient has scale $x^(1-o(1))$ uniformly. All the exponents in the grouping argument on page 107 keep the same margins for large $x$, since $log c=O_s((L')^rho_1)$ and $rho_1<1/2$. In particular $c<x^(Delta/10)$.

For a given box of the large factors, let $alpha$ be the centered coefficient (301) on the large group of product $m$. In (296) use the first variable $M'=c m$ with coefficient
#eq(336)[$ alpha'(M')=sum_(c in calM_s,c divides M') eta(c) alpha(M'/c). $]
The product $c$ is exactly the part of $M'$ supported on primes through $Z$, since the remaining variable is $Z$-sifted. Thus the sum has at most one nonzero term. Subdivide $M'$ into dyads as necessary.

The coefficient in (336) may contain band primes. The proof on page 99 still works. Specifically the primitive position argument of [11, pp. 31–32] uses roughness only in the second sequence, and the identification (8.3) there allows band primes in the first variable. At the major arcs every prime in $c$ exceeds every fixed power of $L$ eventually. The part of $M'$ on primes of the character modulus is again one. The twisted bound in (295) now follows by fixing $c$ and summing the bounds for the remaining variable. On a scale $H$ for $M'$ these cost
#eq(337)[$ ll_B H L^(-B) sum_(c in calM_s) 1/c=H L^(-B+o(1)). $]
The bound applies also on subintervals and recovers any fixed saving by increasing $B$.
#pagebreak()
In the principal part of the replacement, the modulus in (304) is now $c k e$ when the small sieve divisor is $e$. It remains below $x^(1/2-Delta/3)$. The factors of $c$ and $e$ need not be disjoint. The multiplicities are bounded by fixed divisor powers. We have
#eq(338)[#smallfrm[$ 1/ph(c k e)=(1+O_s(exp(-(L')^rho_0)))/(c k ph(e)), $]]
since all primes of $c k$ exceed the lower cutoff of (286), with at most $s+11$ factors. This applies even at a repeated factor. The use of (303) already covers the principal correction for factors shared with the source. Thus $1/c$ enters the calculation of (310).

For the long prime case insert $c$ on the first variable in the last term of (306). That coefficient has the form allowed by [11, Theorem 28] itself, using $eta$ restricted to $calM_s$ on the smooth part. The cutoff on the cofactor $v$ is unchanged and the second variable stays rough. The two short moduli acquire $c$ as in (338), with the same room as before. When removing the logarithmic weight, subdivide also $c$ on a relative mesh of width $L^(-20)$ before applying (306). This costs at most $O(L^21)$ extra intervals and preserves the separated form. Equation (308) acquires $1/c$, with $n+2$ inside the logarithm replaced by $(n+2)/c$.

All product boundary estimates remain valid after multiplication by $W_s$ by fixing $c$ and summing the lengths or reciprocal masses. The bound on the number of dyadic scales remains logarithmic per slot. In particular the power $1000$ still exceeds the total fixed logarithmic cost of the subdivision and the elementary weights.
#pagebreak()
== Two short products in the exceptional strips

For irregular $a$ on page 97, fix $a,c$ coprime and solve $c k=a h+2$. The two free factors $h,k$ now run over a common progression parameter in an interval of size comparable to $x/(a c)$. The upper sieve for the two forms gives $O_{r,s}(x/(a c L^2))$ possible pairs, since they have distinct forbidden residues outside the primes dividing $2 a c$. This is summable over the discarded $a$ as required.

For the balanced two-prime strip, write $c p q=a h+2$ and fix $a,c,p$. The progression length has size comparable to $x/(a c p)$, still larger than $x^0.45$. The argument of (311) applies to $h$ and $q$, giving the additional factor $1/c$ in the upper estimate. The other possible loss in (312) is again bounded by $O(Delta/L)$ uniformly, since $log c/L=o(Delta)$.

Finally (313) holds at $(n+2)/c$ with the same limiting coefficient. Summing with $eta(c)/c$ proves (335) and hence (334). #fin

For even $r,s$ and $i,j in {2,4}$ every pair counted in (334) has even rank at both positions. Thus a rule suppressing all equal parities, irrespective of the sizes of the factors, fails for these integers under the stated inputs. Suppression confined to the fixed-power rough region is different. The population of (334) contains at least one prime in (286), so (161) again leaves its aggregate product prediction unchanged. This explains why knowing (334) off the finite square does not settle the corner $(0,0)$.

The four counts at that corner give the desired positive population $U_d$. Their comparison with the other ranks in (279) still requires an estimate where neither argument is forced to contain small primes.
#pagebreak()
= The residual polynomial in the number of inserted factors

Take $d=12$ and set $H_0=sum_(p in calM) 1/p$. For $z,w in bb(C)$ form the finite generating function
#eq(339)[#smallfrm[$ G_(i j,X)(z,w)=1/calX sum_(r,s>=0)
 N_(i j)(r,s) (z/H_0)^r (w/H_0)^s. $]]
Use $0^0=1$ as before. We now use (334) without interchanging a pointwise estimate with an unbounded sum of errors.

*Theorem 36.* With the inputs of Theorem 35, from every sequence $X arrow.r infinity$ one can extract a subsequence on which, for every $1<=i,j<12$,
#eq(340)[$ G_(i j,X)(z,w) arrow.r b_i b_j exp(z+w)+Q_(i j)(z,w) $]
locally uniformly on the complex plane in both variables. The $Q_(i j)$ are polynomials of degree at most $r_0-1$ in each variable separately. The same subsequence works on all compact sets.

*Proof.* Fix a radius $B>=1$. For $a c<=X^0.1$, fix the two products in (333). In the coprime case, $h,k$ vary in one progression parameter of length comparable to $X/(a c)$. Sieve both linear forms through $X^(1/24)$. Each has to avoid these prime factors, even when one of the products has no labels. The singular correction at primes dividing $a c$ is uniformly bounded since
#eq(341)[$ sum_(p divides a c) 1/p ll L exp(-(L')^rho_0). $]
Thus the number of pairs at these products is $O(X/(a c L^2))$ uniformly in their ranks. Noncoprime products cannot occur.
#pagebreak()
The total contribution of this range at a fixed $r,s$ on the two disks of radius $B$ is consequently at most
#eq(342)[$ C B^(r+s)/(r! s!), $]
since $W_r<=H_0^r/(r!)$ for every $r$. The constant is independent of the ranks.

If $a c>X^0.1$ then one product exceeds $X^0.05$. For each endpoint there is at most one factorization into a product supported on $calM$ and a cofactor supported above $X^(1/12)$. The absolute value of either power weight is at most one for large $X$ at fixed $B$. Consequently one can ignore the other endpoint entirely in estimating this tail. With $v=(L')^(-rho_1)$, the number of possible first or second arguments is at most
#eq(343)[#smallfrm[$ 2 X X^(-0.05 v) product_(p in calM) (1+p^(v-1))
 <=2X exp(-0.05 L v+exp(1)H_0). $]]
This is negligible even in pair units. This argument does not presume that the number of labels is bounded.

The estimates (342)–(343) allow termwise passage to a limit on each compact set. By (287) and (334) all coefficients outside the finite square converge to $b_i b_j/(r! s!)$. The remaining finitely many coefficients are bounded, and we may choose a common convergent subsequence for them. The exponential series now proves (340). #fin

The degree bound allows different residual polynomials on different subsequences. In particular the argument does not determine $Q_(1 1)(0,0)$, which is the subsequential limit of $T/calX-1$.
#pagebreak()
== A cancellation criterion on the negative real axis

Form $G_X$ by summing (339) over the four cells defining $U$ on page 111 and subtracting the cells defining $V$. In particular no pair of primes enters this signed sum. For an input with $r$ inserted factors at one end and $s$ at the other, evaluation at $z=w=-t$ gives the additional factor $(-t/H_0)^(r+s)$.

*Corollary 37.* Under the same analytic inputs, if the twin primes are finite then
#eq(344)[$ liminf_(t arrow.r infinity) limsup_(X arrow.r infinity) abs(G_X(-t,-t)) >= 0.9946. $]
More precisely, on any one common subsequence in Theorem 36, the limiting function on the diagonal is
#eq(345)[$ (a_(12)^2-f_(12)^2+1) exp(-2t)+Q(-t), $]
where $Q$ is a real polynomial of degree at most $2r_0-2$ with $Q(0)<-0.9946$.

*Proof.* At zero, (278) gives the upper bound $-0.3723$ for the limit of $(U(0)-V(0))/calX$ under finiteness. Subtract the constant before the exponential in (345), which exceeds $0.6223$. Hence $Q(0)<-0.9946$. Its absolute value at negative arguments either tends to infinity or remains equal to $abs(Q(0))$. Use one fixed subsequence for every $t$ and bound the full upper limit from below by its limit on that subsequence. #fin

Thus a strict upper estimate below $0.9946$ in (344) would suffice. The inner limit concerns the original integers at fixed $t$. An argument using only the large numbers of insertions would miss the constant polynomial, even if every other coefficient were known. The comparison law on page 112 provides precisely this warning at zero.
#pagebreak()
= A sign test using only composite pairs

We make two changes to the generating function. We keep the occupied bands individually, with at most one prime selected from each. We also center the two composite counts before asking for cancellation. This will preserve the twin count in the constant term with arbitrary fixed logarithmic precision. The high degree estimate here uses the prime comparison in [11, Theorem 12] directly. It is independent of the proposed change to the first coefficient in (296).

Put $x=X/2$, $L'=log x$ and use the following system of bands. The constant $c$ is chosen to make each reciprocal mass close to one.
#eq(346)[$ c=exp(1), quad w_1=(L')^(1/10), quad w_(i+1)=8c w_i, quad Y=exp((L')^(3/4)). $]
Use all $m$ complete intervals $calP_i=(exp(w_i),exp(c w_i)]$ with $c w_i<=(L')^(1/4)$. Only primes are selected from these intervals. We have $m arrow.r infinity$ and $2^m<=L$ for large $X$.

For a subset $S$ of the indices write $calA_S$ for products of one prime from each selected band. Put $calA_emptyset={1}$. Every such product is bounded by $exp(2(L')^(1/4))$ by geometric summation. Let $R(n)$ indicate integers with no prime divisor through $Y$ and define on $I$
#eq(347)[#smallfrm[$ R_S(n)=sum_(a in calA_S,a divides n) R(n/a), quad
 P_S(n)=sum_(a in calA_S,a divides n) ind_(n/a " prime"), quad C_S=R_S-P_S. $]]
All possible quotients exceed $Y$. Thus $C_S$ is an indicator requiring a composite cofactor. An integer in these supports determines both $S$ and $a$ uniquely. We impose no squarefree restriction on the cofactor.
#pagebreak()
== Sampling signs

Take $epsilon_1,dots,epsilon_m$ independently uniform on ${-1,1}$. Put $epsilon_S=product_(i in S)epsilon_i$ and form
#eq(348)[$ C_epsilon=sum_S epsilon_S C_S, quad Z_X(epsilon)=([C_epsilon,C_emptyset])/calY. $]
Here $calY=SS integral_(X/2)^(X-2) (dif u)/(log u log(u+2))$. This is a signed count of composite pairs at gap two divided by $calY$. Its numerator is an integer. The only randomness is in the choice of signs on fixed sets of integers.

*Theorem 38.* Assume the second estimate in [11, Theorem 12] for the parameters (346). For each fixed $A>0$ there is a constant $delta_A>0$ such that for all sufficiently large $X$,
#eq(349)[#smallfrm[$ Prob(Z_X(epsilon)< -1+L^(-A)) < delta_A
 quad ==> quad T>=1/2 calX L^(-A). $]]
In particular if there are only finitely many twins, the probability on the left is bounded away from zero for every fixed $A$. This remains true upon restricting the event to choices having at least $m/3$ negative signs, with the probability still taken on the full space.

We prove more. Except on a fraction tending to zero of the sign assignments, the score differs by $O_A(L^(-A-1))$ from a real multilinear polynomial of bounded degree in the signs. The polynomial has constant coefficient
#eq(350)[$ T/calY-1+O_A(L^(-A-1)). $]
The degree is bounded independently of $X$ at fixed $A$.

A polynomial with this constant coefficient can be constant on the entire sign space. We will use a lower bound on the probability of being at or below its own mean which also covers that case.
#pagebreak()
== Centering with a variable prime density

Let $V=product_(p<=Y)(1-1/p)$, $I'={u:u,u+2 in I}$ and for $u in I$ write
#eq(351)[$ v_S=sum_(a in calA_S) V/a, quad
 p_S(u)=sum_(a in calA_S) 1/(a log(u/a)), quad c_S(u)=v_S-p_S(u). $]
Thus $p_emptyset(u)=1/log u$. For functions on the interval put
#eq(352)[$ M(f,g)=SS integral_(I') f(u)g(u+2) dif u. $]
Throughout this section $E_B$ denotes an error of size $O_B(X L^(-B))$ uniform over the subsets in use, with $B$ an arbitrarily large fixed constant unless specified.

*Lemma 39.* By classical estimates, for all $S$,
#eq(353)[#smallfrm[$ [C_S,C_emptyset]-M(c_S,c_emptyset)
 =[P_S,P_emptyset]-M(p_S,p_emptyset)+E_B. $]]
In particular the unmarked entry of either side divided by $calY$ is $T/calY-1+O_B(L^(-B))$ after increasing the initial saving.

*Proof.* We need the three estimates
#eq(354)[$ [R_S,R_emptyset]=M(v_S,v_emptyset)+E_B, $]
#eq(355)[$ [R_S,P_emptyset]=M(v_S,p_emptyset)+E_B, $]
#eq(356)[$ [P_S,R_emptyset]=M(p_S,v_emptyset)+E_B. $]
Each is valid also with a common subinterval imposed on the first input. Thus bounded weights of variation at most a fixed power of $L$ can be inserted by partial summation. It is important in (356) to use $log(u/a)$ for the prime in the quotient.
#pagebreak()
Fix $a in calA_S$ and write the first input as $a q$. In (354) sieve both $q$ and $a q+2$ through $Y$. At two there is a single forbidden residue. At an odd prime not dividing $a$ there are two. For an odd prime dividing $a$, only the condition on $q$ remains. The resulting density in $q$ is
#eq(357)[#smallfrm[$ SS_Y V^2 product_(p divides a) (p-1)/(p-2)
 =SS V^2+O_B(L^(-B)), $]]
since the least possible inserted prime exceeds $exp((L')^(1/10))$ and there are $O(l)$ of them. The error in the uniform sieve comparison is permissible by truncating inclusion and exclusion at $floor(l^2)$ prime factors. All retained moduli are $X^(o(1))$ and the first omitted factorial moment with at most two residues per prime saves every logarithmic power. Rounding errors are negligible also after summing over all $a$ since their number is $X^(o(1))$.

For (355) the prime is $a q+2$. Use the class two modulo $a$, extending this modulus to $a e$ in the expansion of small prime avoidance on $q$. Only odd $e$ occur since $q$ is odd. The ratio $ph(a)/ph(a e)$ at a new prime of $e$ contributes $1/(p-1)$ except for $p divides a$, where it contributes $1/p$. Consequently the density relative to the integral of the prime density in the second variable is
#eq(358)[#smallfrm[$ 1/(ph(a)) product_(2<p<=Y,p divides.not a)(1-1/(p-1))
 product_(p divides a)(1-1/p) = SS V/a+O_B(L^(-B)/a). $]]
The modulus $a e$ has at most a divisor power of representations. Apply maximal Bombieri–Vinogradov with the divisor weights as on page 7.
#pagebreak()
For (356), take $q$ prime. At every odd prime through $Y$ not dividing $a$ we exclude one reduced class for $q$. No exclusion is needed at primes dividing $a$. The product differs from $SS V$ by an error saving all logarithmic powers. The prime scale is comparable to $X/a=X^(1-o(1))$. Apply maximal Bombieri–Vinogradov to each $a$ and change variables in the prime integral. The result contains $1/(a log(u/a))$ as in (351). The first omitted term in both prime comparisons is bounded by the same sieve calculation as the retained terms.

For all these summations the reciprocal mass satisfies
#eq(359)[$ h_i=sum_(p in calP_i) 1/p=1+O_B(L^(-B)), quad sum_(a in calA_S)1/a=product_(i in S) h_i=1+O_B(L^(-B)). $]
Use the prime number theorem with its classical error and $log c=1$. Summing gives (354)–(356), hence (353). For the empty set the prime integral is exactly $calY$. In particular
#eq(360)[$ calY/calX=1+O(1/L^2). $]
Indeed replacing $log(u+2)$ by $log u$ costs a negligible error, and the variance of $1/log u$ on $I$ is $O(L^(-4))$. Apply the prime number theorem to the mean. This proves the lemma. #fin

The $O(1/L^2)$ in (360) is not an error of arbitrary logarithmic order. We use the full integral $calY$ in (348) and (350) for this reason.
#pagebreak()
== Large subsets of occupied bands

*Lemma 40.* Assume the second estimate of [11, Theorem 12]. For each fixed $B$ there is a fixed $K$ such that uniformly for $abs(S)>=K$,
#eq(361)[$ [P_S,P_emptyset]=M(p_S,p_emptyset)+E_B. $]

*Proof.* Apply that theorem at $x=X/2$, $c=exp(1)$, $theta=1/4$, $kappa=1/10$, $nu=-2$ and small-prime limit $Y$ from (346). In fact $1/10<min(1/4,1/6)$ and $Y<=exp((L')^(9/10))$. Choose $K$ to obtain the saving $B+10$. Choose $K$ bands from $S$ and write the first argument of the pair as $u h$ where $u$ is the product from these bands. In $h$ require one prime from each of the other selected bands and one prime larger than $Y$, with no other factors. Such a factorization in $h$ is unique. This is a bounded cofactor test. The dyadic range in the theorem constrains $u h+2$, and enforcing $u h in I$ also costs at most two boundary inputs.

The comparison replaces $Lambda(u h+2)$ by $R(u h+2)/V$. To remove the logarithm use
#eq(362)[#smallfrm[$ 1/log(u h+2)=1/L sum_(j=0)^J ((L-log(u h))/L)^j+O_J(L^(-J-2)), $]]
uniformly on this interval. Choose $J>B+5$. For every fixed $j$, expansion of the power gives a finite sum of products of bounded coefficients in the $K$ primes and $h$. For example use each individual logarithm divided by $L$ and absorb the multinomial coefficients outside the estimate.
#pagebreak()
The total error from the remainder in (362) is negligible even with the trivial bound $O(L)$ for both logarithmic weights. Prime powers with exponent greater than one cost $O(sqrt(X)L^2)$ by unique representation. Hence
#eq(363)[$ [P_S,P_emptyset]=1/V sum_(n in I') P_S(n) R(n+2)/log(n+2)+E_B. $]
Here the sum means integer arguments in $I'$. Use the weighted version of (356), with a larger saving there, to obtain (361). #fin

The proof allows extra occupied bands without choosing a new $K$ for every cardinality. There is only one application of the marked estimate to each term of (362), regardless of the number of bands absorbed into $h$.

== The deterministic main term for a choice of signs

For fixed $A$ choose $B>A+10$ above. We claim that except for sign vectors with fewer than a fixed number of negative coordinates,
#eq(364)[$ sum_S epsilon_S M(c_S,c_emptyset)=E_(A+6). $]
First,
#eq(365)[$ sum_S epsilon_S v_S=V product_i(1+epsilon_i h_i). $]
One minus sign already gives arbitrary logarithmic savings by (359) since the other factors together cost $O(2^m)$.

For the variable prime term use $log a<=2(L')^(1/4)$ and expand
#eq(366)[$ 1/log(u/a)=sum_(j=0)^J (log a)^j/((log u)^(j+1))
 +O_J(L^(-1-3(J+1)/4)). $]
Take $J$ large enough in terms of $A$. The remainder remains permissible after summation by (359) and $2^m<=L$.
#pagebreak()
For $j<=J$ the signed reciprocal moment of $(log a)^j$ is the derivative of order $j$ at zero of
#eq(367)[$ product_(i=1)^m (1+epsilon_i sum_(p in calP_i) p^(v-1)). $]
Every term in the derivative leaves at least one negative factor undifferentiated if at least $J+1$ signs are negative. It is then negligible by (359). The derivatives on the other factors cost at most a fixed power of $L$ and there are at most $O_J((1+m)^J)$ terms. This proves (364), uniformly also before integration. For large $X$ the condition of $m/3$ or more negative signs suffices.

Put
#eq(368)[$ d_S=([P_S,P_emptyset]-M(p_S,p_emptyset))/calY, quad
 D_X(epsilon)=sum_(abs(S)<K) d_S epsilon_S. $]
In particular $d_emptyset=T/calY-1$ exactly. The number of terms discarded from the full expansion is at most $2^m<=L$. Lemmas 39–40 and (364) now give, uniformly on the indicated choices,
#eq(369)[$ Z_X(epsilon)=D_X(epsilon)+O_A(L^(-A-1)). $]
The exact constant in (368) uses the varying denominator $log(u/a)$ of (351). Treating that denominator as constant even on the original dyad would not suffice for arbitrary precision.

Averaging (369) naively over every sign vector would be invalid. For example the all-positive vector does not have the cancellation of (365). We instead bound the proportion of low values of $D_X$ on the full space, and only then discard the exceptional sign vectors.
#pagebreak()
== The probability of a value below the mean

*Lemma 41.* If $P$ is a real multilinear polynomial of degree at most $k$ on independent uniform signs and $EE P=0$, then
#eq(370)[$ Prob(P<=0)>=1/(4 dot 9^k). $]

*Proof.* We include the elementary fourth moment argument. For a polynomial $f=sum_S f_S epsilon_S$, put $B(f)=sum_S 3^abs(S) f_S^2$. Induction on the number of signs gives
#eq(371)[$ EE f^4 <= B(f)^2. $]
In fact write $f=g+epsilon_m h$ and average first in the last coordinate. By Cauchy's inequality and the inductive bounds the result is at most
#eq(372)[$ B(g)^2 + 6 B(g)B(h)+ B(h)^2 <= (B(g)+3 B(h))^2. $]
The last quantity is $B(f)^2$, and the initialization for constants is equality. For degree at most $k$, orthogonality thus gives $EE P^4<=9^k(EE P^2)^2$.

If $P$ vanishes identically the result is immediate. Otherwise interpolation gives $EE abs(P)>=3^(-k)(EE P^2)^(1/2)$. The mean of its negative part is half of this first absolute moment. Apply Cauchy's inequality to that part to obtain (370). #fin

*Proof of Theorem 38.* Use $P=D_X-d_emptyset$ and $k=K-1$. With probability at least $1/(4 dot 9^k)$ we have $D_X<=T/calY-1$. The fraction of vectors with fewer than $m/3$ minus signs tends to zero by the binomial variance. Take
#eq(373)[$ delta_A=1/(8 dot 9^(K-1)). $]
For large $X$, at least this proportion satisfies both the degree comparison and (369).
#pagebreak()
If $T<calX L^(-A)/2$, (360) and (369) give $Z_X<-1+L^(-A)$ on these sign assignments. This is the contrapositive of (349). #fin

== An exact average up to the specified precision

There is a second way to deal with the exceptional choices. Fix $B>A+10$ as before, and let $J$ be the order chosen for (366). For sufficiently large $X$, set aside $J+1$ disjoint groups, each containing $K$ bands. Within each group choose signs uniformly subject to their product being $-1$. Use independent groups and independent unrestricted signs outside them. Write $EE_*$ for this expectation.

*Corollary 42.* Under the input of Theorem 38,
#eq(374)[$ EE_* Z_X=T/calY-1+O_A(L^(-A-1)). $]

*Proof.* Every vector has at least $J+1$ negative signs, so (369) is uniform. If $0<abs(S)<K$, either $S$ meets an unrestricted coordinate or it intersects a group in a nonempty proper subset. In the latter group flip one sign inside the subset and one outside it. This preserves the group product and reverses $epsilon_S$. Thus only the empty set survives the expectation of (368). #fin

This is an average of counts using genuine composite inputs on both sides. It retains the unmarked term. The fact that high degrees have small centered coefficients is insufficient on its own to bound (374) from below. Indeed setting all nonconstant coefficients of (368) to zero would give an identically negative score on the admissible vectors under finiteness. We next check an arithmetic model for precisely that behavior.
#pagebreak()
== A test of the constant coefficient

To retain the integral accuracy of (350), use the law of Theorem 17 locally. Fix any $A>0$, divide $I$ into $floor(L^(A+12))$ equal intervals, and use that theorem separately in each interval $J$, with $q=1$, $w=L/2$ and $z=Y$. Here $w$ is the parameter in (153). The conditions there hold since $w/log Y=L^(1/4)/2$. The lengths meet the requirement there after increasing its fixed exponent.

Write $m_J(f)$ for the ordinary average over the integers of $J$ and $g_J$ for (160) on that interval. Define a comparison value on a pair of functions by
#eq(375)[#smallfrm[$ B(f,h)=SS sum_J abs(J) (m_J(f)m_J(h)-m_J(g_J f)m_J(g_J h)), $]]
where $abs(J)$ means length. These are expectations in the local laws multiplied by the lengths and $SS$. They do not require that the arguments differ by two.

By (160), $g_J$ is zero when a prime through $Y$ is present, equals $-1$ on primes, and sums to zero. Hence for every sign assignment
#eq(376)[$ m_J(g_J C_epsilon)=m_J(g_J C_emptyset)=m_J(P_emptyset). $]
Indeed every nonempty band set supplies a prime through $Y$, and on the remaining rough integers the composite contribution cancels the negative prime contribution.

On the other hand, for the sign assignments of (364),
#eq(377)[$ m_J(C_epsilon)=O_A(L^(-A-6)). $]
For this estimate use the one-variable version of (351), with arbitrary logarithmic savings by the ordinary sieve and prime number theorem, then (365)–(367). The cancellation holds pointwise before integration.
#pagebreak()
The mean of $P_emptyset$ on $J$ is the average of $1/log u$ there, to arbitrary logarithmic precision. Its squared average differs from the average of its square by at most the squared oscillation on $J$, which is $O_A(L^(-2A-24))$. Thus for the same choices of signs,
#eq(378)[$ B(C_epsilon,C_emptyset)/calY=-1+O_A(L^(-A-2)). $]
The effect of the two boundary units and replacing $log(u+2)$ by $log u$ is negligible. In (377) we can take the number of required negative choices larger by a fixed amount depending on $A$. This leaves all but a vanishing proportion of the vectors.

The model consequently produces nearly the same negative value on almost every sign assignment, including when applied with the variable prime densities. The test of Theorem 38 must use the incidence along the exact line. Centering by a product of two marginal counts would not justify the required probability estimate.

= An unweighted calibration with classical estimates

We next keep the same empty set $C=C_emptyset$ and use a different comparison at the opposite position. This permits a result requiring only ordinary distribution. It will also separate the effect of adjusting the ordinary mass from the use of a marked prime estimate.

Write
#eq(379)[$ p=p_I, quad c_0=sum_n C(n), quad
 b_*=c_0-p^2/c_0. $]
Here the letter $c_0$ denotes a cardinality. Since $c_0/H simt exp(-gamma_"E")/log Y$ and $p/H simt 1/L$, the target $b_*$ is positive for large $X$. It is below $c_0$ by a proportion of order $L^(-1/2)$. Its role will be to offset the contribution of a pair of prime densities.
#pagebreak()
== Two disjoint sets of composites

For $Y^(2/5)<=Z<=Y^(3/5)$ set
#eq(380)[$ B_Z={n in I:Z<P^-(n)<=Y}, quad b_Z=abs(B_Z). $]
Choose a cutoff $Z_X$ in this interval minimizing $abs(b_Z-b_*)$, breaking ties by taking the smallest such cutoff. This uses no shifted counts. All members of $B_Z$ are composite for large $X$.

*Theorem 43.* With $B=B_(Z_X)$, for every fixed $A>0$ one has
#eq(381)[$ [C,C]-[B,C]=T+O_A(X L^(-A)). $]
The same holds with $[C,B]$ in place of $[B,C]$. In particular, if for any one fixed $A_0>2$ on arbitrarily large scales
#eq(382)[$ [C,C]>=[B,C]+X L^(-A_0), $]
then there are infinitely many twin primes. This last statement requires neither the singular series as an input to the test nor the comparison of [11].

*Proof.* Put $V(y)=product_(p<=y)(1-1/p)$. The ordinary fundamental lemma or direct truncation gives, uniformly over the prescribed range,
#eq(383)[$ c_0=H V(Y)-p+E_A, quad b_Z=H(V(Z)-V(Y))+E_A. $]
By Mertens' formula the ratios of $b_Z$ to $c_0$ tend to $3/2$ and $2/3$ at the left and right endpoints respectively. The step function changes by at most $X/Y^(2/5)$ at any prime, by counting multiples. Consequently
#eq(384)[$ b_(Z_X)=b_*+E_A, quad log Z_X/log Y arrow.r 1/2. $]
This selection can be performed by comparing the integers $b_Z c_0$ with $c_0^2-p^2$.
#pagebreak()
For the two-variable calculation let $R_y$ be the indicator of $I$ sifted through $y$. For $y_1,y_2$ between $Y^(2/5)$ and $Y$ one has
#eq(385)[$ [R_(y_1),R_(y_2)]=SS H V(y_1)V(y_2)+E_A, $]
#eq(386)[$ [R_(y_1),P],[P,R_(y_1)]=SS p V(y_1)+E_A. $]
For (385), the local product uses two classes at odd primes through the smaller limit, one above it through the larger, and one at two. The tail of $SS$ is negligible. Use the degree truncation of page 128, with the same bound on the reciprocal mass and the largest retained modulus. For (386) use the odd expansion and maximal Bombieri–Vinogradov, as in (355). The estimates are uniform before selecting $Z_X$.

Expand $C=R_Y-P$ and $B_Z=R_Z-R_Y$. By (383), (385) and (386),
#eq(387)[$ [C,C]=T+SS/H (c_0^2-p^2)+E_A, $]
#eq(388)[$ [B_Z,C]=SS/H b_Z c_0+E_A. $]
The contribution $p^2$ is a product of two ordinary counts and must be subtracted even if there is no prime pair. Equations (379) and (384) now give (381). For (382) take $A>A_0$. #fin

There is no use of the cutoff after observing any pair count. A version avoiding the prime count in the calibration replaces $p$ in (379) by $integral_I (dif t)/(log t)$. The prime number theorem gives the same precision for (384), since the change in $p$ saves every power of $L$ relative to $X$.
#pagebreak()
= A power saving with a bounded integer weight

There is a different way to remove the main density. It uses only prime moduli of intermediate size and gives a power saving. It does not depend on [4] or [11]. The construction needs no test for the number of prime factors outside the indicated band.

Let $calQ$ be the consecutive primes above $X^(2/9)$, stopping at the first prime for which
#eq(389)[$ sum_(p in calQ) 1/(p-1)>=1/5. $]
The last prime is below $X^(5/18)$ for large $X$, since $log(5/4)>1/5$. Put
#eq(390)[$ J(n)=sum_(p in calQ,p divides n)1, quad G(n)=1-5J(n), $]
#eq(391)[$ C(n)=ind_(n " composite") G(n). $]
The notation here is local. On the interval of interest $J<=4$, so the possible nonzero weights are $1,-4,-9,-14,-19$.

Fix a nonnegative smooth $w$ supported in $(1/2,1)$, bounded by one and not identically zero. For example one may extend $exp(-1/((u-1/2)(1-u)))$ by zero. Put
#eq(392)[$ [f,g]_w=sum_n w(n/X) f(n)g(n+2), quad T_w=[P,P]_w. $]

*Theorem 44.* For every fixed $epsilon>0$,
#eq(393)[$ [C,C]_w=T_w+O_(w,epsilon)(X^(7/9+epsilon)). $]
Consequently for any fixed $theta>7/9$ a lower bound $[C,C]_w>=X^theta$ at arbitrarily large scales implies infinitude. In particular one can take $theta=0.78$. This sufficient margin is smaller than every fixed inverse logarithmic proportion of the reference $calX$.
#pagebreak()
== The two distinct cancellations

On the support of (392), for large $X$, $C=G-P$ at both positions. Define
#eq(394)[$ a=sum_(p in calQ) 1/p, quad b=sum_(p in calQ) 1/(p-1), quad v=sum_(p in calQ) 1/p^2. $]
The stopping overshoot satisfies $0<=5b-1 ll X^(-2/9)$. Also $v ll X^(-2/9)$ and $0<b-a<=2v$. Thus the progressions on integers and on primes have different densities, each with a small residual after centering.

For two distinct primes in the band, the simultaneous divisibility conditions at shift two specify one class modulo their product. At equal primes they are impossible. By partial summation of progression counts,
#eq(395)[#smallfrm[$ [G,G]_w=X integral w(u) dif u ((1-5a)^2-25v) + O_w((1+abs(calQ))^2). $]]
The diagonal deduction $25v$ uses the exact gap. In particular $[G,G]_w ll_w X^(7/9)$, since the rounding term costs at most $O_w(X^(5/9))$.

For $p$ prime and $(b_0,p)=1$ let
#eq(396)[#smallfrm[$ E_p(b_0,f)= sum_(l " prime", l equiv b_0 mod p) f(l/X)
 -1/(p-1) sum_(l " prime") f(l/X). $]]
Here and below $l$ is a prime in this sum. We will show
#eq(397)[$ sum_(p in calQ) max_((b_0,p)=1) abs(E_p(b_0,f)) ll_(epsilon,f) X^(7/9+epsilon) $]
for smooth functions supported on $[1/3,2]$ with fixed uniform derivative bounds. This includes $f(u)=w(u)$ and $f(u)=w(u-2/X)$.
#pagebreak()
== A smooth mean value for prime moduli

Fix a dyadic block $Q<p<=2Q$ meeting $calQ$, so
#eq(398)[$ 1/2 X^(2/9)<=Q<=X^(5/18). $]
Every nonprincipal character modulo $p$ is primitive. By orthogonality it is enough to prove
#eq(399)[#smallfrm[$ 1/Q sum_(Q<p<=2Q) sum_(chi mod p)^ast
 abs(sum_n Lambda(n) chi(n) W(n/X))
 ll_(epsilon,W) X^(7/9+epsilon) $]]
for any smooth $W$ supported on $[1/3,2]$ with fixed bounds on its derivatives. In deducing (397) take $W(u)=f(u)/log(X u)$ on this support. The prime powers of exponent at least two can be removed in each character sum with cost $O_f(sqrt(X)L)$ before the character and modulus sums. Their total cost is $O_f(Q sqrt(X)L)$, admissible by (398). No prime counted by (396) is the modulus.

Use the Heath-Brown identity of order ten, with $mu_0(n)=mu(n)ind_(n<=(2X)^(1/10))$. For $n<=2X$,
#eq(400)[#smallfrm[$ Lambda(n)=sum_(j=1)^10 (-1)^(j+1) binom(10,j)
 (mu_0^(star j) star bold(1)^(star (j-1)) star log)(n). $]]
Indeed $delta_1-mu_0 star bold(1)$ is supported above $(2X)^(1/10)$, so its tenth convolution power vanishes throughout the range. Expand this power after convolution with $Lambda$ and use $bold(1) star Lambda=log$.

There are at most twenty variables. We call the slots carrying $bold(1)$ or $log$ free. There is no smoothness assumption on the other slots.
#pagebreak()
== Separating the dyadic sums

Partition each free variable by smooth dilations supported on $(1/2,2)$ in the scaled variable. One may use differences of a smooth cutoff and its double. For the truncated Möbius slots ordinary dyads suffice. There are $O(L^20)$ boxes with nonzero contribution. In such a box the product of the original scales $N_i$ is comparable to $X$. All scales may be taken at least one up to fixed factors.

Mellin inversion of $W$ introduces a common twist $n^(i t)$ and separates all the variables. Its transform is integrable against every fixed power of $1+abs(t)$ with constants uniform in the stated smooth family. Fix a small $eta>0$. Frequencies $abs(t)>X^eta$ can be discarded with an arbitrary power saving by using sufficiently many derivatives and the trivial estimates. We always discard boxes outside the product range before this separation.

For $abs(t)<=X^eta$ the free sums have the form
#eq(401)[$ sum_n chi(n) F_t(n/N), $]
where a scalar of modulus one was omitted and $F_t(y)$ is a fixed smooth cutoff times $y^(i t)$ and possibly $log(N y)$. Its derivatives of order $j$ cost $O_j(L(1+abs(t))^j)$.

Keep the Möbius slots and the free slots with $N<=sqrt(Q)$ in their original form. For each remaining free slot use Poisson summation modulo $p$. With $hat(F)(u)=integral F(y) exp(-2 pi i u y) dif y$, (401) equals
#eq(402)[$ (N tau(chi))/p sum_(r!=0) overline(chi)(r) hat(F_t)(r N/p), $]
where $tau(chi)$ is the Gauss sum of modulus $sqrt(p)$ in absolute value. The zero frequency vanishes by primitivity and nonprincipality.
#pagebreak()
== Removing the modulus from each transformed coefficient

At a transformed slot put
#eq(403)[$ D=X^(2eta) Q/N. $]
By repeated integration by parts the terms $abs(r)>D$ have arbitrarily small power cost in $X$ for fixed $eta$. In fact $abs(r)N/p>X^(2eta)/2$ there, while the twist is at most $X^eta$. The number of slots is bounded and the full absolute bounds for the other sums are at most fixed powers of $X$, so the saving can be chosen before summing. If $D<1$ this disposes of the whole slot.

For each remaining sign of $r$, use partial summation in (402). Up to the prefactor $O(N/sqrt(Q))$, the absolute value is bounded by an integral of the absolute prefix sums $abs(sum_(1<=r<=v) overline(chi)(r))$ with $v<=D$. Include a terminal atom at $D$ for the boundary term. The density and the atom may be bounded independently of $p$. For example the derivative in $v$ of the transformed weight is bounded by
#eq(404)[$ ll L (1+abs(t))^3 N/Q (1+v N/Q)^(-2), $]
using two integrations by parts in the Fourier integral of $y F_t(y)$. The terminal atom is bounded by $O(L)$. The total mass of this majorant is $O(L(1+abs(t))^3)$.

Apply this separately at every transformed slot, then interchange the nonnegative averages and the character sum. At fixed prefix lengths the absolute value of each dual sum equals that of its conjugate. We may therefore use the same character $chi$ on every variable, including the transformed ones. This operation takes place before the variables are grouped. In particular there is no large sieve estimate for quotients of two integers hidden in this step.
#pagebreak()
== Grouping the effective lengths

Let $D_i=N_i$ at unchanged slots and take (403) at transformed slots. Write
#eq(405)[$ D_* = product_i D_i, quad B_* = product_(i " transformed") N_i/sqrt(Q). $]
If there are $s$ transformed slots, we have
#eq(406)[$ D_* ll X^(1+2s eta), quad B_* sqrt(D_*) ll X^(1/2+s eta). $]
Indeed each replacement uses $Q/N_i<N_i$, and $(N_i/sqrt(Q))sqrt(Q/N_i)=sqrt(N_i)$. Also
#eq(407)[$ max_i D_i ll X^(5/36+2eta), $]
by (398), the threshold $sqrt(Q)$ and the cutoff in (400). We can take $D_i>=1$ throughout, increasing fixed constants if necessary.

Put the logarithms to base $X$ of these lengths in decreasing order. Put each successive number in the group with smaller current sum, starting from two empty groups. The two products $M_1,M_2$ then satisfy
#eq(408)[$ max(M_1,M_2) ll X^(5/9+50eta). $]
For each of the first eight insertions one group has at most three preceding entries. Hence the smaller sum after receiving the next entry is no greater than four times the bound on an individual exponent. This gives $4 dot 5/36=5/9$ before the small losses. For the ninth or any later insertion the incoming exponent $v$ is at most $(1+2s eta)/9+O(1/L)$ by the ordering and (406). The new sum is at most
#eq(409)[$ (1+2s eta-v)/2 + v +O(1/L), $]
which gives (408). These bounds apply also if a group is empty, in which case its product is one.
#pagebreak()
== Applying the multiplicative large sieve

At fixed $t$ and fixed prefix lengths each group is a Dirichlet polynomial in one character with coefficients independent of $p$. The coefficients are supported up to a constant times $M_j$ and bounded by a fixed divisor function times a fixed logarithmic power. This follows by counting product representations. Their squared norm is $O(M_j L^C)$ for an absolute $C$ by divisor moments, uniformly in the prefixes.

Cauchy's inequality over characters and the multiplicative large sieve [2] bound the contribution of the two groups to (399), including the prefactors but before the integrations, by
#eq(410)[$ ll L^C B_(ast)/Q sqrt((Q^2+M_1)M_1 (Q^2+M_2)M_2). $]
Since $M_1 M_2=D_*$, use (406) and (408) to bound (410) by a constant times
#eq(411)[$ L^C X^(1/2+s eta) (Q + X^(5/18+25eta)+ X^(1/2+s eta)/Q). $]
Each of the three terms in parentheses has exponent at most $5/18+25eta$ by (398). The integrations from (404) cost logarithmic powers and a fixed polynomial in $1+abs(t)$, absorbed by Mellin decay. Taking $eta$ sufficiently small for the given $epsilon$, and summing the boxes and terms of (400), proves (399). The dyadic sum over $Q$ is absorbed by decreasing $epsilon$ in the individual estimate. This proves (397).

The smoothness of the original weight is used in controlling the cost of the Mellin twist after dualization. The estimate proved here concerns a fixed smooth family. It makes no assertion of the same exponent for a maximum over sharp endpoints.
#pagebreak()
== Returning to pairs of composites

Apply (397) first with residue $-2$ to $[P,G]_w$, and then with residue two to $[G,P]_w$. The latter uses the shift of the smooth function stated after (397). The principal parts are
#eq(412)[$ (1-5b)sum_(p " prime")w(p/X), quad
 (1-5b)sum_(p " prime")w((p-2)/X). $]
Each is $O_w(X^(7/9))$ by (389). The exact expansion
#eq(413)[$ [C,C]_w=T_w+[G,G]_w-[P,G]_w-[G,P]_w $]
now proves (393) by (395) and (397). #fin

A useful way to state the remaining question is to write $I_(i j)$ for the $w$-weighted number of composite pairs in (392) with $J(n)=i$ and $J(n+2)=j$. Put
#eq(414)[#smallfrm[$ S_X=I_(0 0) + sum_(1<=i,j<=4) (5i-1)(5j-1) I_(i j), $]]
#eq(415)[$ D_X=sum_(i=1)^4 (5i-1)(I_(i 0)+I_(0 i)). $]
Then $S_X-D_X=[C,C]_w$. The five possible weights at each position are determined by ordinary divisibility once the two inputs have been restricted to composites. Using $epsilon<0.78-7/9$ in (393), the positive surplus
#eq(416)[$ S_X-D_X>= X^0.78 $]
on unbounded scales suffices. If the twins are finite, $abs(S_X-D_X) ll_(w,epsilon) X^(7/9+epsilon)$ for every $epsilon>0$.

The bound on the error in (393) does not itself give a positive surplus. The term $T_w$ is present because the prime contributions have to be removed at both ends.
#pagebreak()
= Arbitrary prescribed divisors at both positions

The preceding power saving extends to an absolute sum over two independently prescribed divisors. This requires a change in the coefficient to leave room in the modulus. The gain comes from canceling the characters of small conductor *before* estimating progression errors.

Replace five by twelve in (389)–(391). More explicitly take consecutive primes above $X^(2/9)$ stopping when their reciprocal totients sum to at least $1/12$. Call the resulting band $calQ'$ and put
#eq(417)[$ G'(n)=1-12 sum_(p in calQ',p divides n) 1, quad C'(n)=G'(n) ind_(n " composite"). $]
Both functions have absolute value at most $47$ in the range in use. Write
#eq(418)[$ D=X^0.035, quad C'_d(n)=C'(n) ind_(d divides n). $]
By reciprocal prime summation the last prime in the band is at most $X^0.242$ eventually, since $log(0.242/(2/9))>1/12$.

*Theorem 45.* For every fixed $epsilon>0$,
#eq(419)[#smallfrm[$ sum_(d,e<=D) abs([C'_d,C'_e]_w-T_w ind_(d=e=1))
 ll_(w,epsilon) X^(7/9+epsilon). $]]
Consequently one may take any complex coefficients $c_(d e)$ of modulus at most one, including choices depending on all the observed values. The weighted sum of the brackets in (419) then equals $c_(1 1) T_w$ with the same error.

The claim involves an absolute value for each distinct choice of the two divisors. It does not permit assigning individual signs to the integers in each progression.
#pagebreak()
== The terms with no prime input

Write $G'_d$ as in (418) with $G'$ in place of $C'$. If $(d,e)$ does not divide two, then $[G'_d,G'_e]_w=0$. Otherwise the two progression conditions give a single class modulo the least common multiple $[d,e]$. Every prime from $calQ'$ exceeds both labels. Thus the calculation of (395) gives
#eq(420)[#smallfrm[$ [G'_d,G'_e]_w=
 X/([d,e]) integral w(u) dif u ((1-12 a')^2-144v')
 +O_w((1+abs(calQ'))^2), $]]
where $a',v'$ are the sums with the new band in (394). The coefficient in parentheses is $O(X^(-2/9))$. For compatible classes $1/[d,e]<=2/(d e)$, and the total rounding error is $O_w(X^0.554)$. This proves the required absolute bound for these terms.

The prime subtraction from $G'_d$ occurs only at $d=1$. Thus for the two mixed terms it suffices to show
#eq(421)[$ sum_(d<=D) abs([G'_d,P]_w) ll_(w,epsilon) X^(7/9+epsilon) $]
and the reversed estimate. The term with two prime inputs is precisely the one shown in (419).

== The surviving conductors

We need (399) for all primitive Dirichlet characters of moduli in a dyad satisfying (398), including composite moduli. The proof given above establishes this as well. In (402) a primitive character has Gauss sum of modulus $sqrt(q)$ at conductor $q$, the zero frequency vanishes and the sum over characters is already bounded by the full multiplicative large sieve. Thus
#eq(422)[#smallfrm[$ 1/Q sum_(Q<q<=2Q) sum_(chi mod q)^ast
 abs(sum_(l " prime") chi(l) f(l/X)) ll_(f,epsilon) X^(7/9+epsilon) $]]
by the prime-power deduction on page 141.
#pagebreak()
For odd $d<=D$ let $S(d)$ be the sum of $f(l/X)$ over primes $l equiv 2 mod d$. Use $f(u)=w(u-2/X)$ for (421). Even $d$ contribute nothing there. For $p in calQ'$ all primes in the sum exceed $d p$. Hence character orthogonality gives
#eq(423)[#smallfrm[$ S(d p)-S(d)/(p-1)=
 1/ph(d p) sum_(chi mod d p,p divides "cond"(chi))
 overline(chi(2)) sum_(l " prime") chi(l) f(l/X). $]]
Indeed the terms with principal character in the $p$ component give the subtracted term exactly. This includes all the characters whose conductors divide $d$, even if those characters have unusually large sums on the primes.

The aggregate cost of $(1-12b')S(d)$ over $d$, with $b'$ the analogue of $b$ in (394), is $O_w(X^(7/9)L)$ by the trivial bound for a progression. The rest of (421) is bounded by twelve times the sum of absolute values of (423). Every remaining conductor $q$ satisfies
#eq(424)[$ X^(2/9)<p<=q<=p d<=X^0.277. $]
Furthermore $q$ determines $p$, since its other prime factors are at most $D$. For a fixed inducing primitive character its total coefficient in the upper estimate is at most
#eq(425)[$ sum_(m<=X^0.277,q divides m) 1/ph(m) ll L/ph(q). $]
This follows from $ph(q j)>=ph(q)ph(j)$. As $q/ph(q) ll L$, (422) and dyadic summation suffice. For the reversed shift use the class $-2$ and $f=w$. This proves (421) and Theorem 45. #fin
#pagebreak()
== Removing small prime divisors

For $y>=2$ write $C'_(y,ast)(n)=C'(n) ind_(P^-(n)>y)$, with the star distinguishing this restriction from a prescribed divisor. Set $D=X^0.035$ as in (418).

*Corollary 46.* At $y=0.03 L$ and every fixed $epsilon>0$ one has
#eq(426)[$ [C'_(y,ast),C'_(y,ast)]_w=T_w+O_(w,epsilon)(X^(7/9+epsilon)). $]
There is also a version with a bound on the rank smaller than $log log X$. At
#eq(427)[$ y=X^(sqrt(log l)/l) $]
the same conclusion holds with error $O_(w,B)(X L^(-B))$ for every fixed $B$. Both versions count only composite pairs.

*Proof.* For the first assertion the product of all primes through $y$ is $X^(0.03+o(1))$ by the prime number theorem. Thus the entire inclusion and exclusion at either position uses only divisors up to $D$. Take the product of the two Möbius coefficients in Theorem 45. The coefficient at one in both variables is one, as required.

For the second assertion keep only divisors up to $D$ in each expansion. On any integer affected by this truncation there is a squarefree divisor formed of primes through $y$ and exceeding $D$. With $b=log y/L$ and $v=log(1/b)/(b L)$ the number of exceptional inputs is therefore bounded by
#eq(428)[#smallfrm[$ X D^(-v) product_(p<=y) (1+p^(v-1))
 <=X exp(-0.035 log(1/b)/b+O(l+1/b)). $]]
As in (133), the exponent saves every fixed logarithmic power. The pointwise multiplicities of the truncated weights are at most $47 tau(n)$. Cauchy's inequality at the two translates and the divisor moments absorb the error. Apply (419) to the retained terms. #fin

For (427) each input has at most $l/sqrt(log l)$ prime factors counted with multiplicity. At the first cutoff one retains the full exponent saving, with no such bound on the rank.
#pagebreak()
== An explicit polynomial weight and the logarithmic loss

The exponent in Theorems 44 and 45 can be retained with a fixed logarithmic loss. We give a second version of the separation which avoids truncating either frequency. This also supplies a test using exact integer weights on the original interval.

*Proposition 47.* In (393) and (419) one may use any fixed nonnegative $C^43$ weight supported in $(1/2,1)$, with error $O_w(X^(7/9)L^C)$ for an absolute constant $C$. In particular take
#eq(429)[$ w(u)=(1-25(u-3/4)^2)_+^44. $]

*Proof.* Keep the dyadic partition on page 142 and use Mellin inversion on the whole real line. The absolute transform is bounded by a constant times $(1+abs(t))^(-43)$, also for the family of weights divided by the prime logarithm on page 141. On a transformed slot use partial summation up to infinity instead of (403). There is no terminal atom by decay. Four integrations by parts in place of two give a majorant for the derivative in (404) of the form
#eq(430)[$ ll L(1+abs(t))^4 N/Q (1+v N/Q)^(-4). $]
Set $y_i=v_i N_i/Q$ at transformed slots. The resulting measure there is bounded by a constant times
#eq(431)[$ L(1+abs(t))^4 (1+y_i)^(-4) dif y_i. $]
Only $v_i>=1$ need be retained. As in (404) all prefix lengths at a fixed value of the integration variables are independent of the modulus.

For grouping use the nominal length $max(1,Q/N_i)$ if the slot is transformed and $N_i$ otherwise. Each is $O(X^(5/36))$, and their product is $O(X)$. Thus (408) with no $eta$ loss applies to these nominal lengths.
#pagebreak()
Write $M_1,M_2$ for the products of the nominal lengths in the groups, and $M'_1,M'_2$ for the products using the actual lengths $v_i$ in the transformed slots. With $B_*$ as on page 144,
#eq(432)[$ B_* sqrt(M'_1 M'_2) ll sqrt(X) product_(i " transformed") sqrt(y_i), $]
since $(N_i/sqrt(Q))sqrt(v_i)=sqrt(N_i y_i)$. In addition,
#eq(433)[#smallfrm[$ sqrt((Q^2+M'_1)(Q^2+M'_2))
 <=sqrt((Q^2+M_1)(Q^2+M_2)) product_(i " transformed") (1+y_i)^(1/2). $]]
This second bound uses a nominal length of one when $Q/N_i<1$. The first uses the actual length even then.

The squared coefficient bounds in (410) use logarithmic factors which are now at most a fixed power of $L+sum_i log(1+y_i)$. Consequently (432)–(433) bound (410), up to these logarithms, by
#eq(434)[$ ll sqrt(X) (Q+X^(5/18)+sqrt(X)/Q) product_(i " transformed") (1+y_i). $]
At each slot the remaining integral against (431) converges even with the logarithmic factors. There are at most ten transformed slots because only the free variables of (400) are transformed. Their contribution in $t$ is at most $(1+abs(t))^40$. The Mellin integral thus converges absolutely after all majorizations. The remaining costs from the partitions and the divisor bounds are fixed powers of $L$. This proves the proposition by following (412)–(425). #fin

The estimate on the sum over the prescribed labels remains absolute, so the choice of smoothing in (429) is compatible with arbitrary bounded selections of those labels.
#pagebreak()
== A single integer inequality

For positive integer $X$ and the coefficient $C$ of (391) form the integer
#eq(435)[#smallfrm[$ Z(X)=sum_(X/2<n<=X-2) (16 X^2-25(4n-3X)^2)_+^44 C(n)C(n+2). $]]
The prime band is determined by rational comparisons. Its first prime is the first $p$ with $p^9>X^2$. At every input contributing to (435), division by $(16X^2)^44$ restores (429).

*Corollary 48.* For any sufficiently large $X$ satisfying both inequalities
#eq(436)[$ Z(X)>0, quad Z(X)^50 >=(16X^2)^2200 X^39, $]
the interval $I$ contains a pair of twin primes.

*Proof.* The sign condition is required because of the even power. Dividing and taking the positive fiftieth root gives the lower bound $X^(39/50)$ for the normalized correlation. By Proposition 47 and $39/50-7/9=1/450$, the error is $o(X^(39/50))$. Thus the weighted twin count is positive. #fin

Only composites contribute to $Z(X)$. The integers with a prime factor in the band have negative individual weight, and the sign in the pair count is determined by whether exactly one member has such a factor. There is no assertion that (436) holds whenever there is a single pair in $I$. It is enough to prove it on any unbounded sequence.

The classical comparison on page 137 instead uses unweighted counts and an adjustable cutoff. The two prices are different. There the estimate for the error saves arbitrary logarithmic powers. Here the error has a fixed power saving, while the pair count retains a polynomial weight and a bounded signed coefficient.
#pagebreak()
= Disjoint bands and a fixed margin

We distinguish an estimate with weights chosen from prime moduli alone from an identity which also uses measured counts of primes in single progressions. The latter allows a test with a fixed margin for infinitude. We retain the explicit weight (429).

Starting above $X^(2/9)$ take consecutive primes until the reciprocal totient sum first reaches $1/10$. Denote the resulting set by $calP_1$. Start again at the next prime and stop by the same rule to form $calP_2$. Both bands end below $X^(5/18)$ for large $X$ since $log(5/4)>1/5$. Write
#eq(437)[$ J_i(n)=sum_(p in calP_i,p divides n)1, quad
 a_i=sum_(p in calP_i)1/p, quad b_i=sum_(p in calP_i)1/(p-1). $]
For bounded real $s,t$ define
#eq(438)[$ G_1=1-s J_1, quad G_2=1-t J_2, quad
 C_i=G_i ind_("composite"). $]
Use $W_0=integral w(u) dif u$. We have
#eq(439)[#smallfrm[$ [G_1,G_2]_w=X W_0 (1-s a_1)(1-t a_2)+O(X^(-10)). $]]
For this precision, apply Poisson summation to each progression of modulus $m$ dividing a product $p q$, $p in calP_1$, $q in calP_2$. At most $O(X^(5/9))$ terms arise. For each, the error is bounded by
#eq(440)[$ ll X/m sum_(k>=1)(k X/m)^(-40) ll (m/X)^39, $]
by the derivatives of (429). The two prime conditions always have a simultaneous class because the bands are disjoint. This removes the shared-prime correction in (395).
#pagebreak()
== A comparison using two scalar measurements

Keep the position of the smooth cutoff fixed throughout the following four sums. Put
#eq(441)[#smallfrm[$ H_1=[1,P]_w, quad H_2=[P,1]_w, quad
 M_1=[J_1,P]_w, quad M_2=[P,J_2]_w. $]]
The symbol one is the constant function. Each $M_i$ can be obtained from single prime counts in residue classes, with no condition on a pair of primes. With $w$ from (429) one has
#eq(442)[$ M_i=b_i H_i+O(X^(7/9)L^C), quad H_i simt W_0 X/L $]
by the proof of Proposition 47 and the prime number theorem. In particular $M_2>0$ for large $X$.

First take $s=1/b_1$ and $t=1/b_2$. The two principal contributions in the mixed terms vanish. Since $b_i-a_i ll X^(-2/9)$ the main term in (439) is $O(X^(5/9))$. This gives the estimate of Proposition 47 with $[C_1,C_2]_w$ in place of $[C,C]_w$.

Now set
#eq(443)[$ s=1/a_1, quad t=(H_1+H_2-s M_1)/M_2. $]
These numbers can be computed before forming the composite pair sum. By (442) and the overshoots in (437),
#eq(444)[$ s=10+O(X^(-2/9)), quad t=10+O(X^(-2/9)L^(C+1)). $]
Thus the calibration is a small change of two bounded coefficients. It uses information about the actual progressions, including their errors. Replacing the $M_i$ by their principal approximations is not justified at a fixed margin.
#pagebreak()
*Theorem 49.* With (443),
#eq(445)[$ [C_1,C_2]_w=T_w+O(X^(-10)). $]
Consequently
#eq(446)[$ pi_2(X) arrow.r infinity quad <==> quad [C_1,C_2]_w>=1/2 $
  #h(.2em) for arbitrarily large integer $X$.]

*Proof.* As in (413), expand the two subtractions. The first choice in (443) kills the main term in (439) and the second gives
#eq(447)[$ [G_1,P]_w+[P,G_2]_w=H_1+H_2-s M_1-t M_2=0. $]
This proves (445). If the comparison in (446) holds, then $T_w$ is positive at all sufficiently large successful scales. Conversely take $X$ to be the nearest integer to $4p/3$ for the smaller prime of each of an unbounded sequence of twin pairs. Then $p/X$ tends to $3/4$ and the contribution from this pair tends to one. All other contributions to $T_w$ are nonnegative. This proves the converse. #fin

For integer $X$ all quantities in the comparison are rational. The factor $(16X^2)^44$ clears the denominator of $w(n/X)$ on its support. The absence of a growing margin comes from the exact removal of the mixed terms using the observations (441). Equation (446) is therefore a reformulation. It gives no independent reason that the observed composite correlation must be large.

The remaining issue in this approach is a lower bound on the correlation. The version in (416) would tolerate the progressions' errors without measuring them. In (446) those errors are available to the test, but even a single order-one change in the final sum matters.
#pagebreak()
== An explicit error at a single scale

For the calibration (443), let $X$ be an integer for which $M_2>0$ and both bands lie strictly below the prime arguments throughout the support. Assume also that their primes are odd. Define
#eq(448)[#smallfrm[$ K=4/5 dot 44/43 dot 1/9 dot 44! (250/157)^44, quad
 B_i(u)=1+abs(u)sum_(p in calP_i) p^43. $]]
The following estimate involves no unspecified constant.
#eq(449)[$ abs([C_1,C_2]_w-T_w)<=K B_1(s)B_2(t)/X^43. $]

*Proof.* Put $z=5(u-3/4)$. By Rodrigues' formula for the Legendre polynomial $P_(44)$,
#eq(450)[$ w^((44))(u)=10^44 dot 44! P_(44)(z) quad (abs(z)<1). $]
All derivatives through order 43 vanish at both endpoints on the inner side. The squared norm of $P_(44)$ on $[-1,1]$ is $2/89$ by Legendre orthogonality. Cauchy's inequality therefore gives
#eq(451)[$ norm(w^((44)))_1<=2/(5 sqrt(89)) 10^44 dot 44!. $]
Fourier integration by parts 44 times bounds the progression error at modulus $m$ by
#eq(452)[$ 2zeta(44) norm(w^((44)))_1/(2 pi)^44 (m/X)^43. $]
Use $zeta(44)<=1+1/43$, $sqrt(89)>9$ and $pi>3.14$. Sum the four types of progressions in (439) before using (447). Their absolute coefficients give the two factors in (449). #fin
#pagebreak()
== Direct checks of the calibration

We computed (443), the composite correlation in (445) and the upper bound (449) by rational arithmetic. The middle columns list the inclusive endpoints of the prime bands. The twin count is weighted as in (392).
#align(center)[#text(size:10.7pt)[#table(columns:5,align:right,stroke:none,inset:5pt,table.hline(stroke:.55pt),
[$log_2 X$],[First],[Second],[$T_w$],[Error upper bound],table.hline(stroke:.3pt),
[12],[7–7],[11–11],[2.88855],[$3.45 dot 10^(-11)$],
[16],[13–17],[19–23],[45.74553],[$3.50 dot 10^(-32)$],
[18],[17–19],[23–31],[118.26281],[$1.86 dot 10^(-50)$],
[20],[23–29],[31–47],[391.53623],[$3.62 dot 10^(-57)$],
[22],[31–43],[47–71],[1346.96585],[$2.35 dot 10^(-71)$],
table.hline(stroke:.55pt))]]
The last column is rounded upwards from the right hand side of (449). At all five scales the two sides of (445) agree to the displayed precision. The exponent in (445) is an asymptotic estimate with a constant depending on the weight. One must not replace that constant by one in a finite check.

For comparison, at $X=2^20$ the single band of (389) runs from 23 through 47. Its signed sum (391) with the same $w$ is approximately $-7955.41$, even though $T_w$ is positive. The other three checks at $X=2^12,2^16,2^18$ also produced negative signed sums for (391). None is a counterexample to the one-sided implication of Theorem 44.

For the finite procedure one can compute $J_i$ by marking multiples in the two bands. Accumulate $H_i,M_i$ and the four coefficients of the polynomial in $s,t$ contributed by composite pairs. Evaluate this polynomial at (443). Separately enumerate the prime pairs to check (449).
#pagebreak()
= What is known in each column of the composite count?

We separate the classes in (414)–(415). The main distinction is whether a prime from the specified interval divides the second integer. In the affirmative case that integer is already composite. The dependence on the twin count is confined to a single entry.

Use either coefficient $c=5$ or $12$ and the corresponding prime set $calQ$ from (389) or (417). In this section $J$ counts the distinct prime factors in that set. Write
#eq(453)[$ B_j(n)=ind_(J(n)=j), quad F_j(n)=binom(J(n),j), quad 0<=j<=4, $]
on the range in question, including prime inputs. Thus $F_0=1$ and $F_1=J$. For the composite counts use
#eq(454)[$ I_(i j)=[B_i-P ind_(i=0),B_j-P ind_(j=0)]_w. $]
We take $w$ as on page 139. Set $W_0=integral w(u) dif u$ and
#eq(455)[$ D_j=sum_(i=1)^4 (c i-1) I_(i j)- I_(0 j), quad M_j=[P,B_j]_w. $]
Here $M_j$ is an incidence with one tested prime. Membership in $B_j$ involves only divisibility by primes from $calQ$.

*Theorem 50.* Uniformly over these five columns,
#eq(456)[$ D_j=M_j-T_w ind_(j=0)+O_(w,epsilon)(X^(7/9+epsilon)). $]
The estimates hold with the arguments exchanged. For $j>=1$ we thus obtain each signed column directly from a count requiring primality at only one position. The difference of the two signs in (414)–(415) for the chosen coefficient is exactly
#eq(457)[$ [C,C]_w=sum_(j=1)^4 (c j-1)D_j-D_0. $]
Here $C=G-P$ and $G=1-c J$ on the support.
#pagebreak()
== A smooth comparison on a single band prime

For arbitrary complex $a_p$ with $abs(a_p)<=1$ on $calQ$ put
#eq(458)[$ U(n)=sum_(p in calQ,p divides n) a_p, quad u=sum_(p in calQ) a_p/p. $]
We prove for every $j$ that
#eq(459)[$ [U,F_j]_w=u [1,F_j]_w +O_(w,epsilon)(X^(7/9+epsilon)), $]
and likewise at the other orientation. For $j=0,1$ count in progressions as in (395). The diagonal for $j=1$ costs $O(X^(7/9))$. Suppose now $2<=j<=4$.

Replace $F_j$ by the number of ordered representations
#eq(460)[$ m=p_1 dots p_j r, quad p_i in calQ, $]
divided by $j!$, without requiring distinctness. An extra representation forces $p^2 divides m$ for a prime in $calQ$. The number of representations at any $m$ is bounded and $abs(U)<=4$ throughout. Therefore this costs $O(X^(7/9))$ by summation of $X/p^2$.

Write $m=n+2$. For each modulus $p in calQ$ subtract the principal term $1/(p-1)$ times the sum on $m$ coprime to $p$. We may then use $1/p$ times the unrestricted sum in that principal term. Indeed the count of multiples of $p$ is $O(X/p)$ and the summed cost is again $O(X^(7/9))$.

All remaining characters are primitive. Group the first two primes of (460) into one coefficient and the other factors into a second. On any contributing dyads of scales $A,B$ respectively one has
#eq(461)[$ A B asymp X, quad X^(4/9) ll A,B ll X^(5/9). $]
The first assertion uses the smooth cutoff and the bounds on the second group follow from those on the first.
#pagebreak()
Use Mellin inversion to remove $w((m-2)/X)$ as on page 142. The coefficients of both groups are bounded by fixed divisor powers, and the prime intervals themselves require no smoothing. Cauchy's inequality and the multiplicative large sieve over a dyad $Q<p<=2Q$ give, up to logarithmic factors,
#eq(462)[$ 1/Q sqrt((Q^2+A) A (Q^2+B) B)
 ll sqrt(X)(Q+X^(5/18)+sqrt(X)/Q). $]
This is $O(X^(7/9))$. Integration against the absolute Mellin transform and the dyadic sums prove (459).

By the finite binomial inversion
#eq(463)[$ B_j=sum_(i=j)^4 (-1)^(i-j) binom(i,j) F_i, $]
the same assertion holds with $B_j$ on the right of the pairing. Take $a_p=1$ in (458) and use the overshoot bound of page 140. We obtain
#eq(464)[$ [G,B_j]_w ll_(w,epsilon) X^(7/9+epsilon). $]
Now expand (455). The first argument of the signed sum is $P-G$ and the second is $B_j-P ind_(j=0)$. Equation (456) follows by (464) and the mixed prime estimate from page 146, also valid with twelve in place of five. Multiplying each column by $c j-1$ and summing proves (457). #fin

The contribution $T_w$ in (456) is entirely in $I_(0 0)$, since both primes have zero hits. In particular the nonzero columns can have rigorous one-sided estimates without forcing the required excess in (457). To exploit individual columns one must compare their accumulated effect with the zero column at the accuracy of the proposed surplus.
#pagebreak()
== Two factorial moments in an actual column

The shorter band of (417) allows both of the first two factorial moments to be evaluated against a genuine prime at the opposite position. For this part put $c=12$, $a=1/12$ and $Pi_w=[P,1]_w$. Then for every fixed $A>0$,
#eq(465)[$ sum_j j D_j=a Pi_w+E_A, quad sum_j binom(j,2)D_j=a^2/2 Pi_w+E_A. $]
For the first estimate use (397). For the second, each product of distinct primes from the band is at most $X^0.484$. The modulus determines the unordered pair. Use Bombieri–Vinogradov at these moduli and the fixed reduced residue $-2$, with partial summation to insert $w$. The principal coefficient is the second elementary symmetric function of $1/(p-1)$ over the band. Its difference from $a^2/2$ costs $O(X^(-2/9))$. Apply (456) to pass to $D_j$.

*Corollary 51.* At every sufficiently large scale the following bounds hold with classical inputs,
#eq(466)[$ 0.0763 Pi_w < D_1 < 0.0811 Pi_w, $]
#eq(467)[$ 0.00057 Pi_w < D_2+D_3+D_4 < 0.00348 Pi_w, $]
#eq(468)[$ 0.9184 Pi_w < D_0+T_w < 0.9202 Pi_w. $]

*Proof.* At $2<=j<=4$ one has $2/3<=j/binom(j,2)<=2$ and $1<=binom(j,2)<=6$. Use these on the nonnegative masses $M_j$ to obtain (466)–(467). At $0<=j<=4$ the bounds
#eq(469)[$ 1-j+1/2 binom(j,2)<=ind_(j=0)<=1-j+binom(j,2) $]
give (468) by (456) and (465). #fin
#pagebreak()
== A prime estimate with a smaller error than the cell size

For the same shorter band define
#eq(470)[$ f_k=a^k/(k!), quad
 pi_j=sum_(k=j)^4 (-1)^(k-j) binom(k,j) f_k, quad a=1/12. $]
The symbol $pi_j$ here denotes a coefficient, distinct from a counting function. These are the coefficients of the polynomial $sum_(k=0)^4 f_k(t-1)^k$ in $t$. In particular each is positive, their sum is one and their mean index is $a$.

*Proposition 52.* Under [11, Theorem 3], for every fixed $epsilon>0$,
#eq(471)[$ D_j+T_w ind_(j=0)=pi_j Pi_w +O_(w,epsilon)(X L^(-3/2+epsilon)). $]

*Proof.* Take the multiplicative function $z^J$ for the five fifth roots of unity. Here $J$ counts distinct prime divisors from a band fixed at $X$, so the function is multiplicative also on nonsquarefree inputs. The Fourier inversion on these roots gives $B_j$ on the output range since no fifth hit occurs. Use the prime comparison in [11] at shift two and linear coefficient one, keeping the same function at all endpoints of partial summation. One may take the common auxiliary cutoff $y=exp(L^(1/3))$. The comparison replaces the prime logarithm by $R_y/V(y)$ with error $O(X L^(-1/2+epsilon))$, where $R_y$ now denotes roughness without a squarefree condition.

Evaluate the comparison by expanding (463) and applying inclusion and exclusion through $y$ to degree $floor(l^2)$. The moduli in (460) with distinct labels are at most $X^0.968$ and are coprime to every small modulus. The rounding cost is at most $X^(0.968+o(1))$. The first omitted factorial moment saves any fixed logarithmic power, using boundedness of the four counts.
#pagebreak()
The main coefficient of $F_k$ in the comparison is the sum of reciprocal products of $k$ distinct band primes without order. This is $f_k+O(X^(-2/9))$ by (394) with the new band. This calculation is uniform over subintervals of the given dyad. Remove the logarithm and insert the smooth weight by partial summation. The resulting additional factor $O(1/L)$ on the error gives (471) by (456) and the prime number theorem. #fin

The uncertainty in (471) still exceeds $X/L^2$. The first two moments in (465) have smaller errors but are insensitive to any change at $j=0$. We next estimate the counts with no prime restriction at either position.

= Joint distribution of two counts of large divisors

For this section take a fixed $epsilon>0$. In the next statement the additional analytic input is the argument of [11, §8] with a first coefficient verified below. Theorem 3 of [11] alone would not supply the stated conclusion.

*Theorem 53.* For the band of (417), subject to the bilinear estimates specified below, every pair of indices $0<=i,j<=4$ satisfies
#eq(472)[$ [B_i,B_j]_w=X W_0 pi_i pi_j+O_(w,epsilon)(X L^(-1+epsilon)). $]
In particular each composite count $I_(i j)$ has this same estimate, since the cost of dropping prime inputs is $O(X/L)$. The total positive contribution and the magnitude of the negative contribution to $[C,C]_w$ are each
#eq(473)[$ 2 pi_0^2 W_0 X+O_(w,epsilon)(X L^(-1+epsilon)). $]
For the original longer band a modification on page 171 gives an asymptotic formula without the logarithmic rate.
#pagebreak()
== Removing one prime from each factorial moment

Write $d_i=sum 1/b$ over products $b$ of $i$ distinct primes in the shorter band, with $d_0=1$. For $2<=i<=4$ put
#eq(474)[$ H_i(n)=F_i(n)-d_(i-1)/i J(n). $]
Then, unless $n$ has a square divisor from the band,
#eq(475)[$ i H_i(n)=sum_(p in calQ,p divides n) (F_(i-1)(n/p)-d_(i-1)). $]
Indeed any particular subset of $i$ primes can designate its first prime in exactly $i$ ways. On the short band $d_i=f_i+O(X^(-2/9))$. The exceptional set in (475) has size $O(X^(7/9))$. Every expression used there is bounded.

The single means of $F_i$ are $X W_0 f_i$ with errors saving arbitrary logarithmic powers by the direct calculation on page 163. Theorem 50 and (459) control every term with one $J$, so after (474) it is enough to prove
#eq(476)[$ [H_i,H_j]_w ll_(w,epsilon) X L^(-1+epsilon) quad (2<=i,j<=4). $]
In this formula we must center by a multiple of $J$ in (474). Subtracting the scalar $f_i$ instead does not produce (475).

Choose the bands of [11, §2], with fixed parameters
#eq(477)[$ 0<theta<1/2, quad 0<kappa<min(theta,(1-2theta)/3), quad c>=2. $]
Use the standard start $(log x)^kappa$ at $x=X/2$, ratio $8c$ and upper bound $(log x)^theta$ on the logarithms of their primes. These primes are all far below the large divisors counted by $J$.
#pagebreak()
== The bilinear estimate with an unrestricted first variable

In the notation of [11, §8] we use dyadic scales $M,N$ with $M N asymp x$,
#eq(478)[$ X^(2/9) ll N ll X^0.242, quad M gg X^0.758. $]
The second coefficient is a bounded function on band primes of scale $N$, hence supported on integers sifted through $Z=exp((log x)^(1-kappa))$. We specify a hypothesis on the bounded first coefficient which allows small factors in it. This requires checking one step beyond the version on page 99.

For every fixed $B>0$, $q<=L^B$, $s<=X^0.01$ supported on primes dividing $q$, every character $chi$ modulo $q$, all subintervals $I_0$ of the first dyad, and $abs(t)<=x^3$, require
#eq(479)[#smallfrm[$ abs(sum_(s l in I_0) alpha_(s l) chi(l) (s l)^(i t)) ll_B (M/s)L^(-B). $]]
Here zero character values at nonunits enforce the coprimality on $l$. With (479), we use (296) at any one fixed saving, say ten, with a sufficiently large fixed number $K$ of small bands. We give the reduction to the estimates of [11] explicitly.

Through [11, (8.14)] the checks on page 99 apply without a restriction on the small prime factors of the first variable. In particular the second sequence alone supplies the needed roughness for the primitive endpoints at nonzero determinant. At the two major arc endpoints sum over $s,s'$ supported on the primes of the arc modulus $q$. For $s,s'<=X^0.01$ use (479) in the exceptional-frequency part of (8.15), in place of the Möbius estimate. This supplies $O_B(L^(-B)/s)$ and its counterpart at $s'$. The rest of (8.15) uses (8.14) and [11, Lemma 34] as before.
#pagebreak()
For larger $s$ or $s'$ use (8.14) and Cauchy's inequality directly in the frequency integral (8.13). On the effective frequency range this costs a fixed power of $L$ times $(s s')^(-1/2)$ after the normalization there. The tail in $s$ is bounded by
#eq(480)[$ sum_(s divides q^infinity,s>X^0.01) s^(-1/2)
 <=X^(-0.0025) product_(p divides q)(1-p^(-1/4))^(-1). $]
The product is bounded by a fixed power of $q$. The analogous estimate holds for $s'$, and unrestricted sums of the reciprocal square roots cost only powers of $q$. The moduli, characters and remaining arc parameters cost fixed powers of $L$. This proves that this part is negligible, since $q$ is at most a fixed power of $L$. The rapid frequency tails in (8.13) already have the required summable bounds.

We thereby reduce the needed bilinear bound to the estimates of [11]. This use of (479), like the extension on page 99, is a proposed modification of its proof. We next verify the additional condition for the particular coefficients.

== The free factor after prescribing the large primes

Take $alpha_m=F_(i-1)(m)-d_(i-1)$. We will also need this coefficient multiplied by the indicator of fewer than $K$ occupied small bands. Write $U$ for the selected collection of all the small bands in (477). The indicator that a subset $V subset.eq U$ is the exact occupied set equals
#eq(481)[#smallfrm[$ sum_(E subset.eq V) (-1)^abs(E)
 ind_("no primes from " (U - V) union E " divide the input"). $]]
Here the set operations apply to the indices of the bands. Sum over $abs(V)<K$. The total number of terms is bounded by a fixed power of $l$, since $K$ is fixed.
#pagebreak()
Expand each exclusion in (481) through degree $floor(l^2)$. All the resulting divisors $e$ are $X^(o(1))$, with prime factors greater than every fixed power of $L$ and smaller than $X^(2/9)$. In particular they are coprime to $q$ and to the products $b$ occurring in $F_(i-1)$. The error in (479) from the truncation is negligible by the first omitted factorial moment on the free variable $l$ there. The unexpanded factor is bounded.

For a given $e$ and $b$ the remaining length in the sum in (479) is on the scale $M/(s e b)$, which exceeds $X^0.021$ eventually since
#eq(482)[$ 0.758-0.01-3 dot 0.242=0.022. $]
Thus for $abs(t)$ exceeding a sufficiently large fixed power of $L$ the progression derivative estimate on pages 100–101 gives any logarithmic saving on the free factor. Both $sum_e 1/e$ and $sum_b 1/b$ cost at most logarithmic powers. This treats the two terms of $alpha$ separately.

For smaller $abs(t)$ use elementary comparison with the integral in the residue classes modulo $q$. The nonprincipal main term vanishes. For the principal character the main term before multiplying by the coefficient at $e$, summed over the products $b$, is
#eq(483)[$ ph(q)/q 1/(s e) integral_(I_0) v^(i t) dif v sum_b 1/b. $]
This cancels the term from $d_(i-1)$ exactly. The rounding errors cost a fixed power of $L$ per choice of $b,e$, so (482) makes them negligible. This verifies (479) in both cases, including for the coefficient without any small exclusions.
#pagebreak()
== Two applications with the orientations reversed

Call an integer active if at least $K$ of the small bands in (477) contain a factor. Denote this indicator by $A$ and the complementary one by $I_0$. Decompose
#eq(484)[#smallfrm[$ [H_i,H_j]_w=[H_i,A H_j]_w+[H_i,I_0 H_j]_w. $]]
In the second term insert $A+I_0$ at the first argument. This leaves three disjoint cases.
#eq(485)[#smallfrm[$ [H_i,A H_j]_w, quad [A H_i,I_0 H_j]_w, quad [I_0 H_i,I_0 H_j]_w. $]]

In the first case apply (475) to $n=m p$. For $n+2$ use the first $K$ occupied small bands and the identity [11, Lemma 14]. For clarity, for a fixed first set $T$ write $n+2=a h$ with one prime in each band of $T$ placed in $a$. Require all earlier unselected bands to be empty in $h$, and weight $h$ by the reciprocal of
#eq(486)[$ product_(i in T) (1+omega_i(h)), $]
where $omega_i$ counts distinct prime divisors from that band. Away from squares of small band primes this sums to one on the required set. The omitted squares save arbitrary logarithmic powers by the lower limit on the primes. Also $H_j(a h)=H_j(h)$ since no prime of $a$ lies in $calQ$.

We therefore have the weight on the cofactor alone required in (296). In the second case reverse orientation. Now (475) on $n+2=m p$ has first coefficient multiplied by $I_0(m)$, since $p$ is outside all small bands. This was the reason to verify (479) with that additional condition.
#pagebreak()
For these two applications we subdivide into dyads and use Mellin inversion of the smooth weight. Twists up to $x$ are harmless in (479), by applying the argument there with frequency limit $x^4$ in place of $x^3$. Larger frequencies are absorbed by smooth decay. The number of dyad pairs is $O(L^2)$ and the number of choices of the first bands is $O_K(l^K)$. Thus the saving ten suffices.

It remains to bound the last term of (485). Fix the fewer than $K$ occupied bands on each side and upper sieve to exclude the other bands at the respective positions. Each small prime excluded at both positions gives two distinct forbidden classes. A prime excluded on only one side gives one. This upper bound also follows by truncating inclusion and exclusion over primes through degree $floor(l^2)$ with even rounding. The first omitted factorial moment saves arbitrary logarithmic powers and all retained products are $X^(o(1))$.

The reciprocal mass in the union of the bands before omitting occupied ones is
#eq(487)[$ ((theta-kappa) log c)/(log(8c)) l+O_c(1). $]
Each omitted interval costs $O_c(1)$ on its own side. The upper bound for the number of pairs after summing the choices is
#eq(488)[$ ll_(c,K) X (1+l)^(2K) L^(-(2(theta-kappa)log c)/(log(8c))). $]
Choose $theta$ close enough to $1/2$, then $kappa$ sufficiently small and $c$ sufficiently large to make the exponent less than $-1+epsilon/2$. These choices precede the choice of $K$. This proves (476).

Substitution of (474) and (459) proves the product formula for the factorial moments. Apply (463) in both arguments to obtain (472). The positive part of $G$ has limiting mean $pi_0$, and the negative magnitude also has mean $pi_0$ since the coefficient in (417) is twelve and the mean number of hits tends to $1/12$. This proves (473). #fin
#pagebreak()
== The longer band and the product boundary

For the band in (389), the endpoint exponent tends to $b=(2/9) exp(1/5)$ by reciprocal prime summation. Replace $f_j$ in (470) by
#eq(489)[$ f_j=1/(j!) integral_(2/9<=u_h<=b,sum u_h<=1) product_(h=1)^j (dif u_h)/u_h $]
with $f_0=1$. With these coefficients the conclusions (472)–(473) hold with $o(X)$ errors under the same type of bilinear input. The coefficient in (473) is now calculated from (489) and the band weight is five.

To see this fix $0<delta<0.01$. Truncate each factorial moment at products at most $X^(1-delta)$. The discarded products that divide an integer in the interval are at most $X$. Summing the upper bound $X$ divided by their product over the strip of exponents costs $O(delta X)+o(X)$ by reciprocal prime summation. All weights are bounded. The strip can therefore be restored at the end.

In (475) subdivide the distinguished prime into dyads with upper endpoint $P$ and require the other product to be at most $X^(1-delta)/P$. The boundary change is within an exponent strip of width $O(1/L)$ and costs $o(X)$ overall. Use the corresponding reciprocal sum $d_(i-1)(P)$ for centering on each dyad. Now the free length before the small exclusions is $gg X^delta$. In (479)–(480) use $X^(delta/4)$ in place of $X^0.01$. The same proof applies. The term removed by centering is a weighted sum of single band divisors as in (458), so (459) controls its pairing with the other full factorial moment. The cost of replacing a full moment by its truncation is as above also against this bounded sum.
#pagebreak()
The product of the two single-divisor sums is evaluated on the integers by the Chinese remainder theorem. Their means differ from those for the original factorial moments by $O(delta)+o(1)$. Let $X$ grow first and then decrease $delta$ to zero. The resulting simplex integrals are (489). This proves the assertion for the longer band.

== Cancellation of the large cell contributions

The precision required for the remaining question can now be compared with the size of each sign. For either band write $A=B_0$ and $B=sum_(j>=1)(c j-1) B_j$, using $c=5$ or $12$ accordingly. Thus $G=A-B$, $C=A-P-B$. The magnitude of the negative contribution is
#eq(490)[$ D_X=[A-P,B]_w+[B,A-P]_w. $]
Substitute $B=A-G$ and apply (464) and the prime estimates. One obtains
#eq(491)[$ D_X=2[A,A]_w-[P,A]_w-[A,P]_w+O_(w,epsilon)(X^(7/9+epsilon)). $]
The corresponding positive total satisfies
#eq(492)[#smallfrm[$ S_X=2[A,A]_w-[P,A]_w-[A,P]_w+T_w+O_(w,epsilon)(X^(7/9+epsilon)). $]]
These two identities are classical. In particular the large joint frequency of two zero hits occurs with precisely the same coefficient in both signs. A more accurate estimate for that frequency substituted in both displays cancels out of the difference.

For the shorter band one may use (471) for the two prime terms and (472) for the first term. This gives main terms on the actual integer pairs, but the individual errors are larger than the scale on which the weighted twin count is sought. The column calculation identifies the entry where a comparison beyond those main terms must act.
#pagebreak()
= A classical estimate for the size of each sign

We now give an unconditional estimate at the shorter band. All claims from here through the end of this section use classical estimates alone. Keep $c=12$, $a=1/12$, the counts of page 159, and the constants in (470). In particular put
#eq(493)[$ Q(n)=1-J(n)+F_2(n), quad b=1-a+a^2/2=265/288. $]
As a function of the number of hits, $Q$ takes the values
#eq(494)[$ (1,0,0,1,3) quad "at" quad (0,1,2,3,4). $]
The zero-hit indicator has the decomposition
#eq(495)[$ A=B_0=Q-E, quad E=B_3+3B_4=F_3-F_4. $]
Thus only the last two classes require a correction to the nonnegative quadratic weight.

*Lemma 54.* For $j=0,1,2,3,4$, one has
#eq(496)[$ [F_2,F_j]_w=f_2 [1,F_j]_w+O_(w,epsilon)(X^(0.984+epsilon)), $]
at either orientation. Consequently
#eq(497)[$ [Q,B_j]_w=b [1,B_j]_w+O_(w,epsilon)(X^(0.984+epsilon)). $]

*Proof.* Write $F_2$ as a sum of the tests $p q divides n$ over unordered distinct prime pairs from the band. When $j=0,1$ use the Chinese remainder theorem. For $j=1$ coincidences of the opposite prime with either prescribed prime cost $O(X^(7/9))$ in the independent main terms by reciprocal summation. Rounding costs at most $O_w(X^0.726)$. The reciprocal sum over the two labels is $f_2+O(X^(-2/9))$.
#pagebreak()
For $j>=2$ use (460) as on page 160. The replacement can be made before expanding the first argument since $F_2$ is bounded. In the sum on $m=n+2$ write $f(m)=w((m-2)/X)$ times the ordered representation count divided by $j!$. At modulus $p q$ the principal character term may be replaced by $(p q)^(-1) sum_m f(m)$ with aggregate error $O(X^(7/9))$. Indeed $f$ is bounded and the loss on multiples of $p$ or $q$ is estimated by their ordinary count before dividing by $ph(p q)$.

For the primitive characters of conductor $p q$, use (462) with conductor scale $R$ in place of $Q$. A dyad meeting the products has
#eq(498)[$ X^(4/9) ll R ll X^0.484. $]
The factor lengths still satisfy (461), so (462) costs at most $O(X^0.984)$ before logarithmic factors. There is just one unordered representation of the modulus.

For characters induced from a nonprincipal character modulo $p$, their total at $p q$ is
#eq(499)[#smallfrm[$ 1/(q-1) (sum_(m equiv 2 mod p,q divides.not m) f(m)
 -1/(p-1) sum_((m,p q)=1) f(m)). $]]
Removing the exclusion at $q$ costs $O(X/(p q^2))$ by counting multiples of $q$ in the single class modulo $p$ and in the principal term. The sum of these costs is $O(X^(7/9))$. Now sum over $q$ by its bounded reciprocal mass and use the absolute estimate over $p$ in the proof of (459). Exchange the two labels for the remaining characters. This proves (496), and (497) follows by (459) and (463). #fin
#pagebreak()
== Bounding the last two classes without the bilinear input

Put $e=f_3-f_4$, so $pi_0=b-e$. Ordinary counting gives the means of $Q,E,B_4$ with coefficients $b,e,f_4$, respectively, and errors $O_w(X^0.968)$ by direct expansion. From (495) and (497),
#eq(500)[#smallfrm[$ [A,A]_w= X W_0 (pi_0^2-e^2)+[E,E]_w+O_(w,epsilon)(X^(0.984+epsilon)). $]]
The correction is nonnegative. For an upper bound use both pointwise inequalities
#eq(501)[$ E<=1/3 F_2+B_4, quad E<=1/2 F_2 $]
which can be checked at the five integers in (494). Consequently
#eq(502)[#smallfrm[$ [E,E]_w<=1/3 [F_2,E]_w+1/2 [B_4,F_2]_w
 = X W_0 f_2(e/3+f_4/2)+O_(w,epsilon)(X^(0.984+epsilon)). $]]
This proves, for $W_0>0$ and sufficiently large $X$,
#eq(503)[#smallfrm[$ -9 dot 10^(-9)<([A,A]_w)/(X W_0)-pi_0^2<1.04 dot 10^(-7). $]]
The strict numerical bounds follow by substituting $f_i=1/(12^i i!)$ for $0<=i<=4$. For instance $e^2<8.92 dot 10^(-9)$ and $f_2(e/3+f_4/2)-e^2<1.039 dot 10^(-7)$.

The bound in (503) is independent of [11]. For the large scales in this comparison, even an arbitrarily small *fixed* numerical error would eventually exceed $1/L^2$.
#pagebreak()
*Corollary 55.* For all sufficiently large $X$, each of the normalized quantities $S_X/(X W_0)$ and $D_X/(X W_0)$ in the shorter band lies strictly between $1.6929635$ and $1.6929638$.

*Proof.* The two prime terms in (491) are bounded by $O(X/L)$ in total, as is $T_w$. In (500)–(502) the limiting lower and upper coefficients for each sign are therefore bounded by
#eq(504)[#smallfrm[$ 2(pi_0^2-e^2), quad 2(pi_0^2-e^2+f_2(e/3+f_4/2)), $]]
respectively. They lie inside the stated interval by rational arithmetic. #fin

== A nonnegative quadratic count

Let $Z=Q-P$. This is a nonnegative weight on composites which vanishes when the band has one or two hits. Its autocorrelation is given by the entries in (454).
#eq(505)[#smallfrm[$ [Z,Z]_w=I_(0 0)+I_(0 3)+I_(3 0)+I_(3 3)
 +3(I_(0 4)+I_(4 0)+I_(3 4)+I_(4 3))+9 I_(4 4). $]]
Set $H_1=[1,P]_w$ and $H_2=[P,1]_w$.

*Theorem 56.* For every fixed $epsilon>0$,
#eq(506)[#smallfrm[$ [Z,Z]_w=X W_0 b^2 - b(H_1+H_2)+T_w + O_(w,epsilon)(X^(0.984+epsilon)). $]]
In particular the lower estimate
#eq(507)[$ [Z,Z]_w>=X W_0 b^2-b(H_1+H_2)+X^0.985 $]
on arbitrarily large scales suffices for infinitude. Only the single prime totals enter on the right.
#pagebreak()
*Proof.* We need the estimate with prime powers removed
#eq(508)[#smallfrm[$ [F_2,P]_w=f_2 H_1+O_(w,epsilon)(X^(0.984+epsilon)), $]]
and its reverse with $H_2$. Here is the change of modulus range in the proof of (399).

Take a conductor dyad $R$ as in (498). The bounds for the transformed lengths in the proof of Proposition 47 now have nominal exponents at most $0.242$. The smaller-group rule gives a largest product of size $O(X^0.621)$, since at an insertion of exponent $v$ the new sum is at most $(1+v)/2+O(1/L)$. The two groups in (434) therefore give, after integration and up to fixed logarithmic factors,
#eq(509)[$ sqrt(X) (R+X^0.3105+sqrt(X)/R) ll X^0.984. $]
Prime powers cost at most $O(R sqrt(X) L)$, also admissible after allowing $epsilon$. This treats the primitive characters in (508). The induced terms are handled by (499) with $f$ now the smooth prime weight. Use (397) after removing the extra exclusion. The principal coefficient is the reciprocal totient sum for distinct pairs, equal to $f_2+O(X^(-2/9))$. This proves (508).

Expand $[Z,Z]_w$ using $Z=Q-P$. For $[Q,Q]_w$ use (497) and ordinary counting of $Q$. The two mixed terms use (508) and (397), giving the coefficients $b$ in (506). The last term is $T_w$. Choose $epsilon<0.001$ for the implication (507). #fin

This identifies the zero-hit entry in a comparison with no negative composite weights. The desired lower bound still requires an estimate of that entry jointly with the other eight. Estimating (500) alone does not give (507).
#pagebreak()
#heading(numbering:none)[References and scope]

[1] Twin Prime Project, _Prime multipliers with a common cofactor_, Paper 25, pp. 33–35, 93–94, 130–136 and 142–175.

[2] H. Iwaniec and E. Kowalski, _Analytic Number Theory_, AMS Colloquium Publications 53 (2004), the prime number theorem, Siegel–Walfisz, the large sieve and Bombieri–Vinogradov.

[3] Twin Prime Project, _Least prime factors of two composites at distance two_, Paper 22, pp. 7–8, 26–31 and 94–100. For a different obstruction on factor lists see pp. 35–39.

[4] A. Pascadi, #refu("https://arxiv.org/pdf/2505.00653v2#page=20")[_On the exponents of distribution of primes and smooth numbers_], arXiv:2505.00653v2, Definition 4.3 and Propositions 4.4 and 5.2.

[5] J. Friedlander and H. Iwaniec, _Opera de Cribro_, AMS Colloquium Publications 57 (2010), the fundamental lemma and linear sieve.

[6] Twin Prime Project, _Rough products at distance two from a prime_, Paper 21, pp. 15–20 and 47–49.

[7] Twin Prime Project, _Midpoint signs near a large prime factor_, Paper 24, pp. 103–109.

[8] H. L. Montgomery and R. C. Vaughan, _Multiplicative Number Theory I. Classical Theory_, §11.3, Exercise 13, exponential Siegel–Walfisz estimate for the Möbius function.

[9] Twin Prime Project, _Composite pairs and character sums at distance two_, Paper 17, pp. 31–38.

[10] Twin Prime Project, _Balanced semiprimes and opposite shifts in a composite count_, Paper 18, pp. 32–37.
#pagebreak()
#heading(numbering:none)[Analytic inputs and scope]

[11] S. D. Hughes, #refu("https://arxiv.org/pdf/2612.15815v1#page=28")[_Two-point Chowla and multiplicative functions at shifted primes_], arXiv:2612.15815v1. We use the band definitions in §2, Theorems 3 and 12, Lemmas 14, 23, 30 and 34, and the bilinear argument of §8, in particular Theorem 28 and its proof through (8.15).

[12] J. Arias de Reyna, #refu("https://arxiv.org/abs/2407.02094")[_Explicit van der Corput’s $d$-th derivative estimate_], arXiv:2407.02094, theorem on p. 1.

[13] B. Green and T. Tao, #refu("https://arxiv.org/pdf/math/0405581#page=19")[_Restriction theory of the Selberg sieve, with applications_], §6, quantitative Chen theorem and the discussion of the least prime factor. We use the exponent $1/10$ on an unbounded sequence of dyads.

[14] OpenAI, #refu("https://github.com/openai/math/tree/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026")[_The joint Dickman law for consecutive integers_], preprint, 24 September 2026. For comparison see §2 on prime factors in intervals. Here the count in (472) is at displacement two.

Theorems 10, 15 and 18 use [4], as do the higher levels in Theorems 26, 28 and 29. Theorems 27 and 30 use classical estimates.

The results from Theorem 31 through Corollary 37 use [11] and the coefficient extension on pages 98–102. Theorem 53 uses the extension on pages 166–168. Both are deductions proposed here from the cited proof. Theorem 38, Corollary 42 and Proposition 52 use stated estimates of [11] directly.

Theorems 43–51 and Lemma 54 through Theorem 56 use classical estimates. The explicit bound (449) uses Legendre orthogonality and Rodrigues' formula. The positive surplus on unbounded scales required in (416) or (507) remains open.

This manuscript was prepared with OpenAI Codex for the Twin Prime Project. It has not undergone independent peer review or formal verification.
