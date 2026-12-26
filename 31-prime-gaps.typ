#set document(title:"One difference per quotient in a four-prime correlation", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:27))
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

#set page(footer: context [#set text(size:9pt,fill:rgb("#465970"))
#box(width:100%)[Twin Prime Project    ·    Working draft 31 #h(1fr) #counter(page).display()]])
#align(center)[#text(size:19pt,weight:"bold")[One difference per quotient in a four-prime correlation]
#v(.8em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 27 December 2026]]
#v(.7em)
#block(inset:(x:11pt))[#text(size:11.6pt)[*Abstract.* For prime or semiprime $n$ consider the primes $p$ in $(X/n,2X/n]$ for which $n p-2$ is prime. A weighted count of pairs $p,r$ in this set gives a sufficient test for infinitely many twins. We restrict the two translated primes to have difference congruent to two modulo a common prime $q$. A short interval then leaves only one possible nonzero difference $r-p$ in each row. A fourth moment over $n$ gives a power saving, simultaneously in all nonzero residue classes for almost all $q$ in a specified interval. We obtain an unconditional configuration with $d=r-p$, $d-1$ prime, $d+1$ prime or semiprime, and at most sixteen prime factors in the product of $n d/2 plus.minus 1$. We sharpen the upper bound for the original pair count to $12.996$. The required four-prime upper estimate remains open.]]

= The counting problem

Write $Y=2X$, $L=log X$ and
#eq(1)[$ SS=2 product_(l>2) (1-1/(l-1)^2), quad
 calZ=SS X/L^2, quad tau=T/calZ, $]
where the product runs over primes and $T$ counts primes $m$ with $m-2$ prime and both in $(X,Y]$. Let $N=N_n=X/n$ and $t_n=log N/L$. Put
#eq(2)[$ y=Y^(4/35), quad z=Y^(1/4). $]
Let $calC$ consist of primes and products of two distinct primes $n$ such that
#eq(3)[$ N>=y, quad P^-(n)>max(2N,z), $]
where $P^-$ denotes the least prime factor. In particular $n>sqrt(2X)$. The set $Q_n$ consists of primes $p$ with $X<n p-2$, $n p<=Y$ and $n p-2$ prime. Both prime values grow with $X$.
#pagebreak()
== Weights and the distinct-pair count

Write
#eq(4)[$ w_n=cases(1/2 & N<=z,1 & N>z), quad beta_n=w_n/(n t_n), $]
#eq(5)[$ a_n(p)=(log p log(n p-2))/(SS N) ind_(p in Q_n),
 quad Z_n=sum_p a_n(p). $]
Extend $a_n$ by zero to all integers. For every signed integer difference $d$ set
#eq(6)[$ nu_n(d)=sum_p a_n(p) a_n(p+d). $]
The count in [1, (401)] and its first moment are
#eq(7)[$ F=sum_(n in calC) beta_n sum_(d!=0) nu_n(d),
 quad W=sum_(n in calC) beta_n Z_n. $]
Both orders of each pair are included. The row weight appears only once.

We recall the input from [1, Theorem 21]. With $M_X=sum beta_n$, taken over these rows,
#eq(8)[$ 2.11427<lim M_X<2.114325, $]
#eq(9)[$ 2.77145-o(1)<= W+tau<=3.70300+o(1). $]
These bounds use the linear sieve and distribution of primes for well-factorable weights at level approaching $4/7$. The row bound $Z_n ll 1$ follows by upper sieving $p,n p-2$ as in [1, (345)]. All prime factors of $n$ exceed $2N$. In particular
#eq(10)[$ N nu_n(0) ll L^2, quad F=sum_n beta_n Z_n^2+o(1). $]
By Cauchy's inequality $F>=W^2/M_X-o(1)$. Thus if $tau=o(1)$ on a sequence of dyads then
#eq(11)[$ liminfd F>=2.77145^2/2.114325>3.6328. $]
The restriction of the differences below uses the individual row bound and (8), independently of the lower-sieve estimate (9).
#pagebreak()
= A single admissible difference

Let $H=floor(X^(1/10))$ and let $calP$ denote the primes $q$ in $(2H,4H]$. Write $k_D(d)=(1-abs(d)/D)_+$. Define the average on short intervals
#eq(12)[$ F(D)=sum_n beta_n N/D sum_(d!=0) k_D(d) nu_n(d). $]
For $q in calP$ and $c$ a nonzero class modulo $q$ put
#eq(13)[#smallfrm[$ F_q(c)=sum_n beta_n N/3
 sum_(d!=0,n d equiv c "mod" q) k_(3q)(d) nu_n(d). $]]
The condition on $n$ makes it coprime to $q$. Each multiplier in $Q_n$ is odd and avoids one of the two unit classes at three, since both $p$ and $n p-2$ are prime. Thus every contributing $d$ is divisible by six. There is exactly one possible difference per row, namely
#eq(14)[$ d_n=6 j_n, quad -q/2<j_n<q/2, quad
 6 n j_n equiv c "mod" q. $]
There need not be a pair of prime multipliers at this difference. With $c=2$ the difference of the translated primes is two modulo $q$.

*Theorem 1.* Uniformly as $X$ tends to infinity,
#eq(15)[$ (EE_(q in calP) max_(c!=0) abs(F_q(c)-F(3q))^2)^(1/2)
 ll L^(11/4) H^(-1/4). $]
Also $F(3q)>=F-o(1)$ uniformly. Thus if $tau=o(1)$, then for all but $o(abs(calP))$ primes $q$ one has
#eq(16)[$ min_(c!=0) F_q(c)>3.6328 $]
eventually along that sequence. In particular bounding $F_q(2)$ above by $3.632$ on a fixed positive proportion of the moduli on unbounded dyads would suffice for infinitely many twin pairs.
#pagebreak()
== A fourth moment over integer quotients

We give a general estimate with a separate function of $d$ at every prime. Let $J=abs(calP)$, and take arbitrary complex numbers $b_q$ with $sum_q abs(b_q)^2<=J$, and arbitrary nonzero $c_q$ modulo $q$. Let $psi_q$ be any functions supported on $0<abs(d)<12H$ with $abs(psi_q)<=1$. Write $ee(t)=exp(2pi i t)$. Define
#eq(17)[#smallfrm[$ G_q(n,alpha)=1/H sum_d psi_q(d) ee(d alpha)
 (q ind_(n d equiv c_q "mod" q)-1), $]]
#eq(18)[$ G(n,alpha)=1/J sum_(q in calP) b_q G_q(n,alpha). $]
For every integer $M>=1$ we have
#eq(19)[#smallfrm[$ 1/M sum_(M<n<=2M) sup_(alpha in RRb) abs(G(n,alpha))^4
 ll (log H)^2 (1/H+H^3/M). $]]

*Proof.* Fix $alpha$. Each $G_q$ is periodic in $n$ modulo $q$ and absolutely bounded. Indeed if $q∤n$ the congruence selects one class in $d$ from an interval of length $24H$. If $q divides n$ it selects none. Its mean over a complete period is bounded in modulus by $12/H$, since each $d$ prime to $q$ has exactly one solution in $n$ and only a bounded number of multiples of $q$ occur. Let $g_q$ be the result of subtracting that mean.

On a uniform residue $n$ modulo the product of all primes of $calP$, the $g_q$ are independent, centered and bounded. In the fourth power of the modulus of their sum, a term vanishes if an index occurs exactly once. The remaining contributions come from two pairs or a single index. Consequently
#eq(20)[$ EE_"complete" abs(1/J sum_q b_q g_q)^4
 ll J^(-4)(sum_q abs(b_q)^2)^2<=J^(-2). $]
#pagebreak()
== Replacing the period by an interval

Put $g=J^(-1) sum b_q g_q$. Expand its square in additive characters of $n$. Every frequency in $g^2$ has reduced denominator at most $16H^2$, since each product of two terms has period dividing the product of the two primes. This includes equal indices. After collecting identical frequencies modulo one write
#eq(21)[$ g(n)^2=sum_(theta in calT) A_theta ee(n theta). $]
By Parseval on the complete period and (20),
#eq(22)[$ sum_(theta in calT) abs(A_theta)^2 ll J^(-2). $]
The distinct frequencies are separated on the circle by at least $1/(256H^4)$. The dual additive large sieve [2] gives
#eq(23)[$ sum_(M<n<=2M) abs(g(n))^4 ll (M+H^4)J^(-2). $]
The mean discarded from (18) has size $O(1/H)$ by Cauchy's inequality. It follows that (23) holds also for $G$ at every fixed $alpha$.

To take the supremum, use $100H$ equally spaced frequencies $alpha$. For each fixed $n$, $G(n,alpha)^2$ as a polynomial in $alpha$ has frequencies of magnitude below $24H$. By discrete Fourier orthogonality the sum of squared absolute values of its coefficients equals the average of $abs(G(n,alpha))^4$ on the grid. Cauchy's inequality therefore gives
#eq(24)[#smallfrm[$ sup_alpha abs(G(n,alpha))^4 <=
 (48H+1)/(100H) sum_(j=0)^(100H-1) abs(G(n,j/(100H)))^4. $]]
Sum (23) over the grid and use $J asymp H/log H$ by the prime number theorem. This proves (19). #fin

The interval length in (23) matters. At the smallest possible quotient in (3), $H^4/M ll X^(-1/10)$. A second moment alone would have cost a full power of $H$ upon taking the supremum in (24).
#pagebreak()
== Applying the estimate to the weighted prime rows

For each $n$ let $S_n(alpha)=sum_p a_n(p) ee(p alpha)$. Fourier inversion gives
#eq(25)[$ nu_n(d)=integral_0^1 abs(S_n(alpha))^2 ee(-d alpha) dt alpha. $]
Set $psi_q(d)=H k_(3q)(d)/(3q)$ for $d!=0$ and zero at zero. This allows the interval length to depend on $q$. Equations (12), (13) and (17)–(18) give
#eq(26)[#smallfrm[$ 1/J sum_q b_q(F_q(c_q)-F(3q))
 =sum_n beta_n N integral_0^1 abs(S_n(alpha))^2 G(n,-alpha) dt alpha. $]]
The absolute value of the right side is at most
#eq(27)[$ ll L^2 (sum_n beta_n sup_alpha abs(G(n,alpha))^4)^(1/4) $]
by (8), (10), Parseval and Hölder's inequality. On each dyad $M<n<=2M$ one has $beta_n ll 1/M$ and $M gg sqrt(X)$ if the row set is nonempty. Enlarge the fourth moment to all integers on the dyad and apply (19). Summing $O(L)$ dyads gives a bound $O(L^3/H)$ inside the fourth root.

For each $q$ choose a class attaining the maximum in (15), then take the supremum of the left side of (26) in absolute value over the allowed coefficients $b_q$. By finite-dimensional duality this is exactly the left side of (15). This proves the stated error estimate. In fact the proof permits arbitrary choices of the $psi_q$ under the conditions on page 4.

The class $c_q$ may be chosen after all rows have been observed, but it is common to all $n$ at fixed $q$. The proof does not give a choice of $c_q$ depending on $n$ itself.
#pagebreak()
== The short average contains the original moment

Take a uniform origin for a partition into blocks of $D$ successive integers, $D=3q$. For each $n$ sum the squares of the total weights in those blocks. The expected sum is
#eq(28)[$ sum_d k_D(d) nu_n(d), $]
now including zero. At most $N/D+2$ blocks meet $(N,2N]$, so Cauchy's inequality gives
#eq(29)[$ N/D sum_(d!=0) k_D(d) nu_n(d)
 >=Z_n^2/(1+2D/N)-N/D nu_n(0). $]
Since $N>=Y^(4/35)$, summation with (8)–(10) shows that
#eq(30)[$ F(3q)>= F-O(H/y+L^2/H). $]
Together with (11) and (15) this proves Theorem 1. #fin

To describe the quantifier over prime moduli more precisely, for fixed $eps>0$ the exceptional set with $max_(c!=0) abs(F_q(c)-F(3q))>eps$ has size
#eq(31)[$ ll_eps H^(1/2) L^(9/2). $]
Indeed multiply the squared bound by $J ll H/L$. Therefore it suffices in (16) to find more than this order of moduli with small counts along a sequence. No estimate for a prescribed individual modulus follows.

For $c=2$ the necessary lower bound under scarcity is now on the sum
#eq(32)[#smallfrm[$ sum_n beta_n N/3 (1-2abs(j_n)/q)
 sum_p a_n(p)a_n(p+6j_n), quad 3 n j_n equiv 1 "mod" q. $]]
This uses a single signed difference at each quotient. It is a test on four actual primes. Nonzero residue two does not assert that the physical gap $6 n j_n$ is two. Indeed its absolute value exceeds $6sqrt(2X)$.
#pagebreak()
= Sifting two integers at distance two

The differences in (14) are even. Consider the two absolute values
#eq(33)[$ m_-(n,d)=abs(n d/2-1), quad m_+(n,d)=abs(n d/2+1). $]
For $d!=0$ on our rows they differ by two. We show that a simultaneous exclusion of prime divisors through a fixed power can be imposed on this pair in the one-difference theorem. We give both a conditional consequence on the two ranks and an unconditional consequence on a larger set of rows.

Fix $w$ sufficiently large, independently of $X$. Put
#eq(34)[$ B=4 product_(3<=l<=w) l, quad z_0=X^(1/2500), quad
 V=product_(w<l<=z_0)(1-2/l), $]
#eq(35)[$ C_B=B/2 product_(3<=l<=w)(1-2/l). $]
Thus $C_B$ is the number of classes of $p$ modulo $B$ with $p(n p-2)$ coprime to $B$. It is independent of $n$ for all sufficiently large $X$. Let $F_q^*(c)$ be (13) with the two extra requirements
#eq(36)[$ B divides d, quad P^-(m_-(n,d)m_+(n,d))>z_0, $]
and with the whole sum multiplied by $C_B/V$. The class $c$ is as before, and $B$ divides the difference. It is coprime to each multiplier.

*Theorem 2.* With $w$ a sufficiently large fixed constant, on any sequence with $tau=o(1)$ and for all but $O(X^(-.01) abs(calP))$ moduli,
#eq(37)[$ min_(c!=0) F_q^*(c)>3.632. $]
In particular there are at least a constant times $X/L^6$ distinct ordered pairs of translated primes at each such $q$ and each nonzero $c$, satisfying (36) and (14). The constants can depend on $w$. For the special class $c=2$, $q$ divides $m_-(n,d)$, with the signs as in (33).
#pagebreak()
== An unconditional family

Replace (3) for the moment by all integers $n$ with
#eq(38)[$ Y^(25/163)/2<=N<sqrt(Y), quad P^-(n)>N. $]
Use weight $beta_n=1/(n t_n)$ and restrict the positive weights (5) further by $Y^(25/163)<p<P^-(n)$. This is a bounded-rank condition since $n<=2X/Y^(25/163)$ and each prime factor exceeds $Y^(25/163)/2$. It allows at most five factors for large $X$. Each row with a hit satisfies $n>p>N$, hence $n>sqrt(X)$.

*Theorem 3.* For every sufficiently large $X$ and all but $O(X^(-.01) abs(calP))$ primes $q$ of the specified size, every nonzero residue $c$ admits
#eq(39)[$ gg X/(log X)^6 $]
distinct ordered pairs of primes $n p-2,n r-2$ in $(X,2X]$ with $p,r$ prime, satisfying (14) and (36) in the family (38).

The two weights $F$ in the original family and its counterpart under (38) have a positive lower bound in their respective hypotheses. In (3) this is (11). For (38) use [1, Theorem 13], which gives a lower count of the products with prime translate, unique least prime above $Y^(25/163)$, and at least two prime factors. In units of $calZ$ that lower bound is
#eq(40)[$ 7/2 log((4 dot 163)/(7 dot 25)-1)-7/2-o(1)>0.0095 $]
eventually. Every such representation lies in (38). The contribution to the first moment is $(1+o(1))/calZ$ per product by $N<p<=2N$. The total mass of the row weights is bounded, since $t_n$ is bounded below and the Euler product for reciprocal sums on integers having no small factors is bounded. Cauchy's inequality gives a fixed positive lower bound on $F$ in this family. In particular this use of [1] does not assume sparsity of twins.
#pagebreak()
== An estimate at the small denominators

We give the argument for both families. One always has $N gg X^(4/35)$ and $P^-(n)>N$, and $Z_n ll 1$ by the two-form upper sieve. For fixed $n$, an interval of at most $12H$ consecutive integers and a single class $b$ modulo $B$, define
#eq(41)[$ S(alpha)=sum_p a_n(p) ee(((p-b)/B) alpha), quad Z=S(0), $]
where the sum is on that interval and class. Only the supported terms are included. For $w<=R<=X^(.019)$ we claim, with an absolute constant for sufficiently large $X$ at fixed $w$,
#eq(42)[$ sum_(s<=R) sum_(k " mod " s)^* abs(S(k/s))^2
 ll H/(B N) Z log^2(2R). $]
A star denotes primitive residues, including zero at denominator one.

Write $P_0=H/B$. At a prime $l>R$ up to $P_0^(.01)$ the variable $(p-b)/B$ avoids two distinct classes, since neither $B$ nor $n$ is zero modulo $l$ and $p,n p-2$ are primes larger than $l$. Parseval on residues and Cauchy's inequality on the $l-2$ allowed classes give
#eq(43)[$ sum_(j=1)^(l-1) abs(S(alpha+j/l))^2
 >=2/(l-2) abs(S(alpha))^2. $]
Iterate (43) over squarefree $u<=P_0^(1/4)$ supported on primes in $(R,P_0^(.01)]$. The resulting fractions from a primitive $k/s$ have reduced denominator $s u$. There is no duplication across the original fractions and the different $u$, since the prime divisors of $u$ all exceed $R$ and the Chinese remainder theorem determines each numerator.
#pagebreak()
== Recovering both logarithms

The sum of the multipliers obtained from (43), including the empty one, is
#eq(44)[$ sum_u product_(l divides u) 2/(l-2) gg
 (L/(log(2R)))^2. $]
If $R>=P_0^(.01)$ the empty multiplier suffices with an absolute constant. Otherwise the full Euler product has the required order by Mertens' theorem. After normalization each prime is selected with probability $2/l$. The expected logarithm of the product is at most $.02 log P_0+O(1)$. Thus Markov's inequality retains a fixed positive fraction below the cutoff.

All the new denominators are at most $R P_0^(1/4)$, whose square is $o(P_0)$. The additive large sieve [2], the interval length in (41) and (5) therefore bound the enlarged sum of squares by
#eq(45)[$ ll P_0 sum_p a_n(p)^2 ll P_0 Z L^2/N. $]
Divide by (44) to get (42). The integer shift of the interval has no effect on the estimate. In particular the bound is uniform over the position of each interval and the class $b$.

== Lower and upper weights

We sieve at all primes $w<l<=z_0$. On $B divides d$, the two values in (33) are already units at primes through $w$. In the variable $d/B$ each remaining prime excludes two residues. The coefficients depend on $n$, which is why Theorem 1 cannot be applied directly with the exact sifted indicator. We construct a short polynomial that can be transferred.

Subdivide the sifting primes into blocks
#eq(46)[$ (z_0^(2^(-j-1)),z_0^(2^(-j))] inter (w,z_0], quad j>=0, $]
omitting empty blocks. In block $j$ take the even Bonferroni polynomial $U_j$ of order $2(10+j)$ in the excluded events, and the odd polynomial $L_j$ one order higher. We keep these polynomials also when an order exceeds the size of the block.
#pagebreak()
== Fourier coefficients of the lower weight

As in [1, (131)] a lower bound for the sifted indicator is
#eq(47)[$ D^-=product_j U_j - sum_i (U_i-L_i) product_(j!=i) U_j. $]
The upper polynomials are nonnegative. The difference $U_i-L_i$ is exactly the elementary symmetric sum of order $21+2i$. Every divisor in the expansion is at most
#eq(48)[$ z_0^(sum_(j>=0)(21+2j)2^(-j))=z_0^46=X^(.0184). $]
In particular only squarefree indices occur. Each coefficient on an intersection of excluded events has modulus at most one, since the subtracted products have exactly one block at its odd order.

In the uniform residue model let $V_i$ be the avoidance probability in the block. For sufficiently large $w$, Mertens' theorem gives uniformly $sum_(l " in block " i) 2/l<=1.5$ and $V_i>=1/5$. The first inequality follows by comparison with the complete block of primes between a number and its square. As a result
#eq(49)[$ sum_i (EE(U_i-L_i))/V_i
 <=5 sum_(i>=0) 1.5^(21+2i)/(21+2i)! <10^(-14). $]
By independence across blocks the constant Fourier coefficient of (47) is at least $(1-10^(-12)) V$.

At a primitive frequency of denominator $s>1$ on the variable $d/B$, the Fourier coefficient of (47) has modulus at most
#eq(50)[$ C V 50^(omega_0(s))/s, $]
where $omega_0$ counts distinct prime factors and $C$ is absolute. Indeed on a block meeting $s$, each expansion term must contain every prime of that block dividing $s$. Their Fourier coefficients cost at most $2/l$ apiece, and the sum of the other absolute values is at most $exp(1.5)$. Divide by $V_i$ to obtain at most $50$ per required prime. On the other blocks use the ordinary means and (49).
#pagebreak()
== A lower bound before the congruence

For completeness, when the index of the difference $U_i-L_i$ in (47) meets $s$, there are at most $omega_0(s)$ such indices. In that block the same absolute bound applies. The per-prime cost before allowing for this multiplicity is at most $2 exp(1.5) dot 5<45$. The factor $1+omega_0(s)$ is absorbed in (50) by an absolute constant. All $s>1$ appearing here have least prime above $w$.

Apply (47) to pairs of multipliers in a block and class as on page 10. Its constant coefficient contributes at least $(1-10^(-12)) V Z^2$. By (42) and dyadic summation, the absolute error from all other coefficients is at most
#eq(51)[$ ll V H/(B N) Z (log(2w))^2/sqrt(w). $]
Indeed for sufficiently large $w$ one has $50^(omega_0(s))<=sqrt(s)$, and each dyadic block supplies the square sum of $S$ in (42). Use the same proof of (42) up to $2X^(.0184)<=X^(.019)$ at the last endpoint.

Now partition into blocks of $D=3q$ consecutive integers at a uniform origin. Sum over the blocks and the $C_B$ allowed classes, and scale by $N C_B/(D V)$. There are at most $C_B(N/D+2)$ cells on each row. The same Cauchy argument as in (29) applies. At difference zero every exclusion fails to occur and $D^-=1$, so the diagonal removed in this calculation is $O_w(L^4/H)$ by (10).

Denote by $F^-(D)$ the sum in (12) with $B divides d$ and weight $(C_B/V)D^-$ inserted. We have proved
#eq(52)[#smallfrm[$ F^-(3q)>=(1-10^(-12)) F
 -O((log(2w))^2/sqrt(w))-o_w(1). $]]
The constants in the first error are absolute since $C_B<=B$ and the weighted first moments of the row masses are bounded. The bound is uniform over $q in calP$.
#pagebreak()
== Transferring the polynomial to one difference

Let $F_q^-(c)$ be (13) with the same extra weight as $F^-(D)$. For any fixed row $n$, the function $ind_(B divides d) D^-$ is a sum of additive characters of $d$ with coefficients of total absolute value at most
#eq(53)[$ sum_(s<=X^(.0184)) 2^(omega_0(s))<=X^(.0184+o(1)). $]
In fact each divisor term in (48) specifies at most $2^(omega_0(s))$ residues modulo $B s$. The factor $B$ imposes just one residue, so introduces no extra multiplier in the absolute Fourier sum. The bound is uniform in $n$.

In (26) each character merely shifts the argument of $G$ on its own row. By (27) and (53), and because $C_B/V ll_w L^2$,
#eq(54)[#smallfrm[$ (EE_q max_(c!=0) abs(F_q^-(c)-F^-(3q))^2)^(1/2)
 ll_w X^(-.025+.0184+o(1)). $]]
This step uses a supremum over frequencies before summing in $n$. No separation of the character coefficients across rows is needed. Since $F_q^*(c)>=F_q^-(c)$, first choose $w$ sufficiently large in (52), then use (54) and Chebyshev's inequality for the error at any fixed tolerance. This proves (37), and gives a fixed positive lower bound on the larger family by (40). In both cases the exceptional proportion is $O_w(X^(-.01))$.

Each ordered pair contributes at most $O_w(L^6/X)$ to the normalized sum, by (5) and $n N=X$. The two translated primes determine $n$ as the greatest common divisor of the integers obtained by adding two, since the multipliers are distinct primes. Thus representations do not duplicate an ordered prime pair. This proves the counting conclusions of Theorems 2 and 3. #fin

In particular both values in (33) have fewer than 2,500 prime factors with multiplicity for sufficiently large $X$, since each is below $X$ and all its prime factors exceed $X^(1/2500)$. The choice of the sifting power here favors a direct proof of (54).
#pagebreak()
= Improving the bound on the four-prime count

We return to (3), with no congruence on the differences. The upper estimate in [1, (420)] uses each prescribed prime separately. There is a gain from counting pairs of prescribed primes before bounding the residual weights. We prove
#eq(55)[$ limsupd_(X->infinity) (W+tau)<3.617806,
 quad limsupd_(X->infinity) F<14.472. $]
These use the same inputs as [1, Theorem 21]. We give a separate refinement with additional hypotheses below.

Let $v=35/4$, $B=35/16$, reusing the letter $B$ locally. On $m$ in $(X,Y]$ with $m-2$ prime in the same interval require squarefreeness and $P^-(m)>y$. A prime divisor of $m$ has scaled exponent $x=v log p/log Y$. Mark a factor if $1<x<=B$. Let $i$ count the marks and $j$ all the prime factors. Use $R$ for the total row count divided by $calZ$ and $I$ for the same count with weight $i/2$.

For a function $f$ of these rows write $calA(f)$ for its sum divided by $calZ$. The unshifted measure in the exponent variables for a symmetric function is
#eq(56)[$ C(f)=sum_(j=1)^8 v/(j!) integral_(x_i>1,sum x_i=v)
 f(x_1,…,x_j) (dt x_1 … dt x_(j-1))/(x_1 … x_j). $]
The integral eliminates the last variable. For one factor it is point evaluation. Write $D_(-)=C((i/2-1)_+)$.

The least-factor counting identity [1, (408)] gives
#eq(57)[$ W+tau<=R-I+calA((i/2-1)_+)+o(1). $]
Indeed each positive contribution before removing rank four has at most one mark. The prime and the two retained composite ranks give $tau+W+o(1)$. Removing rank four is an upper estimate on this side only because its retained weight is nonnegative.
#pagebreak()
== Paying for pairs only once

Select a region of pairs of scaled exponents $1<x<y'<=B$, and let $K$ count the selected unordered pairs of marked factors of $m$. Set $d_i=(i/2-1)_+$. For $i>=3$ use
#eq(58)[$ (d_i-K/6)_+<= d_i-K/6+e_i,
 quad e_i=cases(0 & i=3,4,(i-3)(i-4)/12 & i>=5). $]
This follows from $K<=binom(i,2)$. Put $e_i=0$ for $i<3$. The positive part on the left vanishes for $i<3$ as well, even if a pair was selected.

Apply the product upper bound [1, (414)] to the nonnegative weight $(d_i-K/6)_+$. It is a bounded function on products of at most eight primes. We take the regions below to be cut out by finitely many linear inequalities in the exponents. As in [1, p. 136], freeze these inequalities on boxes, using the least prime as the free slot on every retained product. Boundaries cost $o(1)$ in the normalized count by taking the mesh sufficiently fine. Thus, with $C_0=4$,
#eq(59)[#smallfrm[$ calA(d_i)<= 1/6 calA(K)+C_0
 (D_(-) -1/6 C(K ind_(i>=3))+C(e_i))+o(1). $]]
The same rule with $C_0=10/3$ uses the additional distribution estimate in [1, p. 144], since the least prime on the support of the residual weight is marked.

The reason for restricting the negative term in (59) to $i>=3$ is that a selected pair on an input with exactly two marks has no negative contribution to restore. Charging every pair in that term would overstate the saving.
#pagebreak()
== The unshifted and prime counts of two marks

Let $s=x+y'$ and use $B_0(t)$ for the function of [1, (209)], equal to one on $[0,1]$ and with $B_0'(t)=B_0(t-1)/t$ for $t>1$. On $2<s<=3.3$, define
#eq(60)[#smallfrm[$ J(s)=v/(v-s) (B_0(v-s-1)-B_0((v-s)/B-1)),
 quad H(s)=2v/(5-s). $]]
For the selected region $calD$ in this strip,
#eq(61)[$ C(K ind_(i>=3))=integral_calD J(x+y') (dt x dt y')/(x y'), $]
#eq(62)[$ calA(K)<=integral_calD H(x+y') (dt x dt y')/(x y')+o(1). $]
For (61) prescribe the two selected factors first. The remaining mass is $v-s$ and it must contain another mark. Subtract the measure with every remaining factor above $B$ from the one with every factor above one. Summation of the ranks by (56) gives exactly (60). The ordering of the two marked slots removes the factor two.

For (62), aggregate the two prescribed primes in disjoint exponent intervals before applying the upper linear sieve to the remaining small prime divisors. The available scaled exponent tends to $5-s$, since $v (4/7)=5$. The sieve numerator is two for $1<=5-s<=3$. For clarity, the two capacity checks for placing the prescribed factors, in decreasing order, at total level five are
#eq(63)[$ 2y'<=2B<5, quad y'+2x<=3s/2<=4.95. $]
They have fixed slack. After placing them, the remaining slots fit by the upper support and the argument in [1, pp. 71 and 135]. This is the well-factorable estimate [3, 4] in the fixed class two. The individual residue errors above level one half are not summed in absolute value.
#pagebreak()
== Numerical gain at level four sevenths

Take all pairs with $s<=3.3$. The loss $C(e_i)$ is below $0.0013615$ by the marked recurrence [1, (421)]. At fixed $s$ the variable $x$ runs from $a_s=max(1,s-B)$ to $s/2$. Thus the improvement on the earlier upper estimate is at least
#eq(64)[#smallfrm[$ G=1/6 integral_2^3.3 (4J(s)-H(s))
 log((s-a_s)/a_s) (dt s)/s-4 dot 0.0013615. $]]
The directed check gives $G>0.0851949$. Since [1, p. 138] gives $U_4<=3.702996721285375$, substitution in (57)–(59) gives the first bound of (55). The second follows from $F<=4W+o(1)$ in [1, (420)]. #fin

Here is the enclosure for (64). Put $n=40000$, $u=10^12$ and $V=v n$. Use integer lower and upper bounds in units of $1/u$ for $B_0$ at grid points as on page 73 of [1]. For the cell with scaled endpoints $i,i+1$, use
#eq(65)[#smallfrm[$ J_"lo"=V/(V-i) (B_0((V-i-1)/n-1)-
 B_0(ceil((V-i)/B)/n-1)), $]]
taking the lower and upper bounds in order. The other function has upper bound $2V/(5n-i-1)$. For the logarithm use the positive series with argument $w$,
#eq(66)[$ 2 sum_(j=0)^5 w^(2j+1)/(2j+1),
 quad w=cases((i-2n)/i & i<(B+1)n,
 (2B n-i-1)/(i+1)&"otherwise"). $]
The breakpoint is a grid point. These arguments use the smaller endpoint value in each cell. Round the argument and each term down. The lower difference $4J_"lo"-H_"hi"$ is nonnegative on every cell by the integer check, so we may multiply by the lower logarithm and divide by $i+1$.
#pagebreak()
= A larger sifting power at the selected difference

A refinement of the fourth moment lets us keep almost the entire length $H$ as a level of distribution. We first impose one progression of differences and then expand the fourth moment over the quotient variable. This avoids the loss in (53).

For the families (3) and (38) put $D=3q$ and
#eq(67)[$ f_(n,q)(d)=N/D k_D(d) nu_n(d) ind_(d!=0). $]
For each integer $1<=s<=X^(.099)$ choose, in every row $n$, a class $b_s(n)$ modulo $s$ which depends only on $n$ modulo $s$. It may also depend on $s$ and $X$. Put
#eq(68)[#smallfrm[$ E_s(q,c)=sum_n beta_n sum_(d equiv b_s(n) "mod" s)
 f_(n,q)(d) (q ind_(n d equiv c "mod" q)-1). $]]
The classes $b_s(n)$ are fixed independently of $q$. The target $c$ can be chosen separately for each $q$.

*Theorem 4.* For every fixed $j>=0$,
#eq(69)[$ EE_(q in calP) sum_(s<=X^(.099)) tau_0(s)^j
 max_(c!=0) abs(E_s(q,c)) ll_j X^(-.0002), $]
where $tau_0$ denotes the number of divisors. A list of at most $tau_0(s)^j$ prescribed classes at each index is also allowed, with the sum of absolute errors over that list, on increasing the fixed exponent in the proof. Each class may be suppressed on any subset of the classes of $n$ modulo $s$.

In particular this estimate is available for the two excluded residues at each prime in (36), including their products by the Chinese remainder theorem. The cutoff $X^(.099)$ is smaller than $H$ by a power of $X$ and is below every possible $P^-(n)$ in either family.
#pagebreak()
== The gain in the fourth moment

Fix $s$, a dyadic range $M<n<=2M$ and one residue of $n$ modulo $s$. Write $n=a+s m$ and $d=b+s k$ with $b$ the chosen representative. Let $R=H/s$. In this proof use arbitrary $abs(eps_q)<=1$ and nonzero classes $c_q$. For fixed $alpha$ use
#eq(70)[#smallfrm[$ g_q(m)=1/H sum_(0<abs(b+s k)<12H)
 psi_q(b+s k) ee(k alpha)
 (q ind_((a+s m)(b+s k) equiv c_q "mod" q)-1), $]]
where $psi_q(d)=H k_(3q)(d)/(3q)$. All degrees in $alpha$ are at most $14R$ for large $X$. The modulus $q$ is prime to $s$.

The function $g_q$ is bounded. For fixed $m$ the congruence gives at most one class of $k$ modulo $q$, hence a bounded number of solutions. Its mean over $m$ modulo $q$ is $O(1/H)$ since only a bounded number of differences are divisible by $q$. Its second and fourth absolute moments are $O(1/s)$. Indeed at most $O(R)$ classes of $m$ permit any solution, and on the rest $g_q=O(1/s)$.

Let $g$ be the average over $q$ of $eps_q$ times $g_q$ minus its mean, centering each summand. Independence on the complete product of the moduli gives
#eq(71)[$ EE_"complete" abs(g)^4
 ll 1/(J^2 s^2)+1/(J^3 s) ll 1/(J^2 s^2). $]
The first term comes from two distinct pairs of equal indices, and the second from four equal indices. Here $J=abs(calP)$ and $s=o(J)$. The mean subtraction has no significant cost. The $O(1/H)$ bound on the mean covers differences divisible by $q$ even if there is no solution for any $m$.
#pagebreak()
== Summing the moduli

Repeat (21)–(24) on the interval of length comparable to $M/s$, using a grid of size $ceil(128R)$ in $alpha$. Its complete mean square input for $g^2$ is (71). After restoring the means we obtain
#eq(72)[#smallfrm[$ s/M sum_m sup_alpha abs(1/J sum_q eps_q g_q(m))^4
 ll R (1+s H^4/M)/(J^2 s^2)+1/H^4
 ll L^2/(H s^3). $]]
Indeed $M gg sqrt(X)$ on any dyad of interest and $s H^4/M ll X^(-.001)$. The bound is uniform in the two residue choices.

Insert (25) at the differences $d=b+s k$. The factor $ee(-b alpha)$ has modulus one and the frequency for $k$ is $-s alpha$, already covered by the supremum in (72). Use (10) and $beta_n ll 1/M$ as on page 6. Summing all the classes of $n$ and then the $O(L)$ dyads costs at most
#eq(73)[$ abs(1/J sum_q eps_q E_s(q,c_q))
 ll L^(11/4) (H s^3)^(-1/4). $]
The maximizing classes $c_q$ and signs can be chosen after the sums over $n$. The individual choices for $b$ must still be fixed on each residue of $n$ before the $q$ average. Since $tau_0(s)^j<=X^(o(1))$ at fixed $j$, the total in (69) is bounded by
#eq(74)[$ X^(o(1)) (X^(.099)/H)^(1/4)=X^(-.00025+o(1)). $]
This proves Theorem 4. #fin

The gain compared to (54) arises twice. Passing from $d$ to $k$ shortens the necessary Fourier grid by the factor $s$. The individual local second moments also decrease by the factor $s$, and two such factors occur in the main term of (71).
#pagebreak()
== Two separate linear sieves

*Theorem 5.* In the counting conclusion (39) we can require
#eq(75)[$ P^-(m_- m_+)>X^(1/54) $]
instead of the threshold $z_0$ of (34), with the same conclusion for all but a proportion $O(X^(-.0001))$ of the moduli. This also holds on the original two ranks under $tau=o(1)$. Each of $m_-,m_+$ then has at most 53 prime factors with multiplicity.

*Proof.* Put $Y_0=L^200$, $z_1=X^(1/54)$ and $D_1=X^(.0494)$. On the primes $(w,Y_0]$ use (46)–(49) with $Y_0$ as endpoint. Write its upper and lower bounds as $U_0,L_0$. On the primes $(Y_0,z_1]$ use a separate upper and lower linear sieve $U_i,L_i$ on each of the two neighbors, $i=1,2$, with level $D_1$. All these are pointwise bounds, with nonnegative uppers. The expression
#eq(76)[#smallfrm[$ calL=U_0 U_1 U_2-sum_(i=0)^2 (U_i-L_i)
 product_(j!=i) U_j $]]
minorizes the simultaneous exclusion by the same telescoping argument as in (47).

Each large-prime sieve has local densities $1/l$. Use the standard linear sieve as in [1, (166)], now at ratio $s=0.0494 dot 54=2.6676$. With $V_1=product_(Y_0<l<=z_1)(1-1/l)$ the lower and upper main factors are bounded respectively below and above by
#eq(77)[$ V_1(2 exp(gamma) log(s-1)/s-o(1)), quad
 V_1(2 exp(gamma)/s+o(1)). $]
Deleting the primes through $Y_0$ from the sifting set preserves the dimension-one upper product condition. Alternatively use the standard Rosser weights on the remaining primes only. Each has coefficients of modulus at most one.
#pagebreak()
== Lower mean of the combined sieve

Compute the mean over complete residue classes of the variable $d/B$. For the two large-prime weights on distinct forms, the product of the individual means differs from the joint mean by
#eq(78)[$ ll sum_(l>Y_0) 1/l^2 (sum_(k<=D_1) 1/k)^2
 ll L^2/Y_0. $]
Indeed a common prime in the two moduli makes the two residue conditions incompatible. This error is negligible compared with $V_1^2$. The small-prime factor is independent of both.

Denote by $V_0$ the product of $1-2/l$ over the small block primes $(w,Y_0]$. In (76), divide the principal term by the product of the three upper means. Each large-prime lower to upper ratio is at least $log(s-1)-o(1)$, the small ratio exceeds $1-10^(-12)$ by (49), and we subtract two. As $2log(s-1)-1>0.022$, the joint mean of (76) is at least
#eq(79)[$ 0.02 V_0 V_1^2 $]
eventually. We used that every upper mean is at least its avoidance probability. Notice $V_0 V_1^2 asymp_w L^(-2)$.

The expansion of (76) uses squarefree moduli $s'$ through
#eq(80)[$ Y_0^46 D_1^2<=X^(.099) $]
eventually, with at most a fixed divisor power of choices of excluded residues for each modulus. At denominator $r>1$ involving only primes through $Y_0$, its Fourier coefficient in the variable $d/B$ is at most
#eq(81)[$ ll V_0 V_1^2 50^(omega_0(r))/r. $]
This follows from (50) by using the mean of the large-prime factors. Equation (77) and the lower bound on the mean of a lower sieve control those factors in modulus. In particular (51) applies with $V_0 V_1^2$ in place of $V$.
#pagebreak()
== Frequencies containing a larger prime

For any other reduced denominator $r$ one may simply bound the terms absolutely. The Fourier coefficient of (76) is at most
#eq(82)[$ ll L^6 8^(omega_0(r))/r. $]
For a proof, at a modulus $s'$ there are at most $O(4^(omega_0(s')))$ classes including all assignments to the two large slots, and each has Fourier coefficients bounded by $1/s'$. Sum over multiples of $r$ using the Euler product for the remaining factors. This gives (82) with room.

In the notation of (41), group $r$ on dyads of size $R>=Y_0/2$. The ordinary large sieve gives
#eq(83)[$ sum_(r " in dyad") sum_k^* abs(S(k/r))^2
 ll (H/B+R^2)L^2 Z/N. $]
For all sufficiently large $r$, $8^(omega_0(r)) ll r^(.001)$. After summing the error on one such dyad, its ratio to $H Z/(B N)$ is at most
#eq(84)[$ ll_w L^8 (R^(-.999)+R^(1.001)/H). $]
With $R<=2 X^(.099)$, the sum over dyads is $o(L^(-2))$. This is small enough before summation over the blocks and residue classes. The diagonal $d=0$ again has weight one before normalization, since both neighbors have absolute value one.

Repeat the argument on page 13 using (79). After multiplication by $C_B/(V_0 V_1^2)$ the lower bound is $0.02 F$ less an error which can be made arbitrarily small with fixed $w$ and then large $X$. To transfer the polynomial, each residue condition in (80) together with $B divides d$ gives one class modulo $B s'$, depending on $n$ only through that modulus. Since $B$ is fixed, the total level still fits in (69).
#pagebreak()
== Returning to the selected residue

The absolute mean of the transfer error after normalization is $O_w(L^2 X^(-.0002))$ by (69). At a fixed positive tolerance the exceptional proportion is therefore $O_w(X^(-.0001))$. The two lower bounds used on page 9 are positive, so the ordered pair count follows by the same maximum weight argument as after (54). Finally $m_-,m_+<X$ for large $X$ since $n<=X/y$ on the original family, $n<=2X/Y^(25/163)$ on the larger family, and $abs(d)<12H$. This proves the claim about multiplicities. #fin

== Why the sifting level cannot simply be raised

The comparison for the short difference is over real arithmetic rows. The two numbers in (33) are at distance two, and (75) eliminates an initial range of factors of each. However the two linear sieves in (76) require both a positive lower to upper ratio and a joint modulus within (80). For example making either neighbor prime by sifting it through the square root of its full possible size would consume more than the whole available distribution range in (69).

The signs of the prime conditions on the multipliers are also relevant. The support restrictions at the small primes supplied the gain in (44). Taking an arbitrary dense set of integers in place of $Q_n$ need not retain that gain. The distribution calculation in (70)–(74), in contrast, needs only the interval size, a bound on the sum of squares of the row coefficients, and the elementary mass estimate.

The upper test for actual twins remains the one in (16) or (37), with the specified normalization. The change of cutoff in Theorem 5 gives a counting assertion and does not replace the coefficient $3.632$ in (37) at the new cutoff.
#pagebreak()
= A Chen pair around the multiplier difference

There are two different even differences in this problem. The multipliers differ by $d$, while the translated primes differ by $n d$. This distinction allows a condition on $d$ to be imposed before applying the fourth moment over $n$.

*Theorem 6.* Use the family (38), or the family (3) on a sequence with $tau=o(1)$. There is a constant $delta>0$ such that for all but a proportion $O(X^(-.01))$ of the primes $q in calP$, every nonzero residue $c$ admits at least a constant times
#eq(85)[$ X/L^6 $]
distinct ordered pairs of translated primes from the indicated family with
#eq(86)[$ delta H<=d=r-p<=H, quad n d equiv c "mod" q, $]
#eq(87)[$ 4 divides d, quad d-1 " prime", quad
 Omega(d+1)<=2, quad P^-(d+1)>H^(1/20). $]
Here $Omega$ counts prime factors with multiplicity. The gap $d$ is the unique candidate (14). The theorem does not specify which of the two possible ranks occurs at $d+1$.

We use the weighted Chen theorem of Bienvenu, Shao and Teräväinen [8, Proposition 5.2], only for bounded trigonometric tests. We first treat a single interval before imposing the residue $c$.

*Lemma 7.* For each fixed $delta_0>0$, suppose an interval of length $H$ contains a subset $A$ of $Q_n$ of size at least $delta_0 H/L^2$. Then
#eq(88)[$ \#\{p,r in A:delta H<=r-p<=H,
 " (87) holds"\} gg_(delta_0) H^2/L^6 $]
for some $delta=delta(delta_0)>0$. This is uniform in the position of the interval and in $n$ from either family. We may also impose $2W_0 divides d$, with $W_0$ any fixed primorial sufficiently large in terms of $delta_0$. The implied constant then may depend on $W_0$.
#pagebreak()
== Passing to one small residue class

Choose $w$ sufficiently large, in an order specified below, and write $W_0=product_(l<=w) l$, $B=2W_0$, $v_0=ph(W_0)/W_0$. Let $T=ceil(H/B)+1$. Take a class modulo $B$ containing the largest number of elements of $A$. The possible number of classes is $C_B asymp B v_0^2$ by (35). After translating the interval, write the elements of this class as $p=b+B x$ with $1<=x<=T$. Use the cyclic group of order $M=8T$ and the functions
#eq(89)[$ sigma=v_0^2 log^2 M, quad
 f(x)=sigma ind_(b+B x in A,1<=x<=T). $]
Thus $EE f gg delta_0$, with an absolute constant for sufficiently large $X$ at each fixed $w$. Put $g(u)=sigma$ on $1<=u<=4T$ where $B u-1$ is prime, $Omega(B u+1)<=2$ and $P^-(B u+1)>H^(1/20)$. Set it to zero elsewhere.

We use normalized convolution, normalized Fourier coefficients and counting measure on frequencies. On this group
#eq(90)[$ sum_xi abs(hat(f)(xi))^(5/2)+sum_xi abs(hat(g)(xi))^(5/2) ll 1 $]
with a constant independent of $w$. Also $EE f,EE g ll 1$. These facts are the point at which the sparsity of the prime conditions enters the proof.

To justify (90) use [7] on the two pairs of forms
#eq(91)[$ b+B x, quad n(b+B x)-2, quad "and" quad
 B u-1, quad B u+1. $]
Each pair has nonzero determinant. At primes dividing $B$ every candidate residue is allowed in the chosen coordinates. At primes above $w$ there are two forbidden residues, with the exception of primes dividing $n$ for the first pair. The loss at those primes is bounded since each exceeds $N$ and their number is bounded. Thus the two singular series are $O(v_0^(-2))$.
#pagebreak()
== Uniformity of the restriction estimate

The coefficient sizes in (91) may exceed $M$. We record why the proof in [7] still applies. Use Proposition 3.1 there at auxiliary size $M^12$ with the sieve parameter $R=floor(M^(1/1000))$. The coefficients in (91) have modulus at most $M^12$ for large $X$, since $W_0$ is fixed and the original product range is of order $X$. The majorant is global on integers whose form values have no prime factors at most $R$. Its Fourier coefficients are supported on reduced fractions with denominator at most $R^2$ and are bounded by $O_eps(s^(-1+eps))$ at denominator $s$. On $[1,M]$ the crude bound is $O_eps(M^eps)$ by applying the bound at the auxiliary size with exponent $eps/12$.

The proofs of Propositions 4.1 and 4.2 of [7] at cyclic size $M$ use these conclusions with $R^10=o(M)$, and the crude bound to dispose of sets larger than $R^eps$. Here the latter step holds by using a sufficiently small exponent in the bound just given, since $M$ is a fixed power of $R$ up to constants. The Fourier expansion and the spacing estimates are unchanged. The mean of the majorant is bounded by summing its expansion on $[1,M]$.

In particular, if $beta$ denotes the appropriate nonnegative majorant, either of $f,g$ is bounded by $C beta$ with absolute $C$. For $g$ this uses that $B u-1$ prime may be below $R$ at the start. We henceforth set $g=0$ also for $u<=M^(1/2)$ to remove these terms. This leaves every later use unchanged. For $f$ the two primes are larger than $R$ automatically. The restriction inequality used here is
#eq(92)[$ norm2(hat(a beta),5/2) ll (EE abs(a)^2 beta)^(1/2) $]
for arbitrary complex $a$, with $norm2$ denoting the indicated sequence norm. Applying it with $a=f/beta$ or $g/beta$, defined as zero when needed, proves (90).
#pagebreak()
== A nonnegative trigonometric test

Put $C=f ∗ tilde(f)$ with $tilde(f)(x)=f(-x)$. Thus $hat(C)=abs(hat(f))^2$. For a small fixed $eps>0$ let $S$ be the frequencies with $abs(hat(f))>eps$. Their number is $O(eps^(-5/2))$. For a large fixed integer $m$, form a kernel by normalizing to mean one the product
#eq(93)[$ product_(xi in S) K_m(xi x/M), quad
 K_m(t)=1/m abs(sum_(j=0)^(m-1) ee(j t))^2. $]
Call the resulting kernel $D$. Each factor has nonnegative Fourier coefficients and constant term at least one. The same holds for the unnormalized product and its subproducts. In particular $0<=hat(D)<=1$ and, for $xi in S$,
#eq(94)[$ 1-hat(D)(xi)<=2/m. $]
Indeed multiply the product by $1-cos(2pi xi x/M)$. Its corresponding factor then has supremum at most $2/m$. The mean of the remaining product is at most the mean of the original one.

The function $chi=C ∗ D$ is even and nonnegative, and has mean $(EE f)^2$. Its Fourier expansion has boundedly many terms of bounded size in terms of $eps,m$ only. By (90),
#eq(95)[$ abs(EE(C-chi)g) ll eps^(1/2)+1/m. $]
On the small spectrum bound $abs(hat(f))^2$ by $eps^(1/2) abs(hat(f))^(3/2)$ and use Hölder with (90). On the remaining frequencies use (94) and the bounded supremum of $hat(f)$.

The significance of this smoothing is that the weighted Chen theorem needs a nonnegative test of bounded complexity. A bare truncation of the Fourier series of the autocorrelation need not be nonnegative.
#pagebreak()
== Applying the weighted Chen theorem

Define a function of the integer $j$ by
#eq(96)[$ xi(j)=ind_(j " odd") chi((j+1)/2). $]
It is nonnegative and a trigonometric polynomial on the integers with boundedly many frequencies, since each frequency can be halved and multiplied by the parity mask. After division by a constant depending on $eps,m$, it is a bounded Lipschitz test of a linear orbit on a fixed-dimensional torus. More precisely, lift each frequency to a separate circle, sum the real parts with the corresponding coefficients, and clip the normalized sum into $[0,1]$. The clipping changes none of the sampled values and gives a function with bounded Lipschitz norm on the entire torus.

Apply [8, Proposition 5.2] to this test up to $8T-1$ with intercept $W_0-1$. Both $W_0-1$ and $W_0+1$ are units modulo $W_0$. At odd $j=2u-1$ the two values are exactly $B u-1,B u+1$. The lower cutoff on prime factors in [8] is $(8T-1)^(1/10)>H^(1/20)$ for large $X$. The two restrictions $u<=M^(1/2)$ and $u<=delta H/B$ can be discarded at a cost tending to zero and $O(delta)$ respectively in the normalized weighted mean. For the latter bound use the two-form upper sieve on the initial interval, at any sifting exponent below $1/1000$ and with the singular series in (91). The supremum of $chi$ may enter that cost.

Evenness gives $sum_(u=1)^(4T) chi(u)>=M (EE f)^2/2-O_(eps,m)(1)$. The main factor in the theorem cancels the normalization $sigma$ up to an absolute constant. First take $eps$ small and $m$ large in (95) in terms of $delta_0$, then the error parameter in [8] small enough to allow for the normalization of $xi$. Take $w$ sufficiently large and then $delta$ sufficiently small. It follows that $EE C g gg delta_0^2$ even on the retained interval.
#pagebreak()
== Returning to the multiplier rows

In (95) the same error estimate holds with $g$ restricted to any subset of its support by (92). Thus the preceding argument applies after removal of the initial interval, without any sign claim about $C-chi$. Since $M=8T$, a positive difference up to $4T$ of two elements of $[1,T]$ has no cyclic wraparound. Undoing the normalized autocorrelation gives at least a constant times
#eq(97)[$ M^2/sigma^3 gg_w H^2/L^6 $]
ordered pairs with the stated difference. This proves Lemma 7. #fin

For Theorem 6, a positive amount of the $beta_n$ mass is on rows with $Z_n>=delta_1$ for some fixed $delta_1>0$, by (9) or (40), bounded total mass and the uniform upper bound on $Z_n$. Each such row has $gg N/L^2$ hits. In a partition into intervals of length $H$ each block contains $O(H/L^2)$ hits by the two-form upper sieve. Indeed its coefficients can be large but all sieving moduli below $H^(.1)$ have the usual local densities. Thus $gg N/H$ blocks have at least $delta_0 H/L^2$ hits for a sufficiently small fixed $delta_0$.

Apply Lemma 7 in each such block. Each pair has $k_(3q)(d)>=5/6$ and $a_n(p)a_n(r) gg L^4/N^2$. Hence the sum in (12) with (86) except the congruence, and with (87), is $gg L^(-2)$ uniformly in $q$. The indicator of this gap condition is independent of the quotient $n$ and can therefore be inserted into $psi_q$ in (17). Equation (15) gives the same lower order after the congruence, outside a proportion $O(L^(19/2) H^(-1/2))$ of the moduli. This is $O(X^(-.01))$.

In (13) a single pair costs at most $O(L^4/X)$. The gcd argument on page 14 proves distinctness. This proves Theorem 6. #fin
#pagebreak()
= Simultaneous conditions at two scales

We now keep the condition on $d$ in (87) while limiting the total number of prime factors on the two sides of $n d/2$. These involve different scales. In particular (87) cannot be used as an estimate for residue classes with moduli growing as powers of $X$.

*Theorem 8.* For the unconditional family (38), and also for (3) along any sequence with $tau=o(1)$, all but a proportion $O(X^(-.00001))$ of the primes $q in calP$ have the following property. For every nonzero $c$ modulo $q$ there are
#eq(98)[$ gg X/L^8 $]
distinct ordered prime pairs $n p-2,n r-2$ in the stated family satisfying (86) and (87), and also
#eq(99)[$ min(P^-(m_-),P^-(m_+))>X^(.006), $]
#eq(100)[$ max(Omega(m_-),Omega(m_+))<=14, quad
 Omega(m_- m_+)<=24. $]
These bounds include multiplicities and count any compulsory factor $q$. For instance $q divides m_-$ when $c=2$.

On (38) set $h=.1659$, $H=floor(X^h)$ and take the primes $2H<q<=4H$. Then the same result holds, replacing the cutoff in (99) by $X^(.06h)$ and (100) by
#eq(101)[$ max(Omega(m_-),Omega(m_+))<=10, quad
 Omega(m_- m_+)<=16. $]
In this version $n$ can be required to have at most four prime factors. Theorem 11 reduces this to at most two.

The key to combining the two conditions is to give each local exclusion the correct mean as a function of $n$ even when its coefficient $d/2$ is divisible by the sifting prime. We first describe the sieve in an independent probability space.
#pagebreak()
== A weighted lower sieve

Write $h=1/10$ for now. Use $H=floor(X^h)$, and put
#eq(102)[$ a=.06h, quad b=.97h, quad theta=.998h, quad
 lambda=4.54. $]
For each prime $w<l<=X^b$ allow three mutually exclusive outcomes, denoted $-,+,0$. Write $E_(l,i)$ for the indicator of outcome $i$ for $i in {-,+}$, and $E_l$ for their sum. In the independent model each of the two signs has probability $rho_l=1/(l-1)$, independently across primes. Let
#eq(103)[#smallfrm[$ V_("∗") =product_(w<l<=X^a)(1-2rho_l), quad
 A=sum_(X^a<l<=X^b) (1-(log l)/(b L)) E_l. $]]
Our target is the event of no sign through $X^a$ and $A<lambda$.

Let $D^-$ be (76), now with threshold $X^a$ and individual large-prime levels $X^(7a)$. Use (47) up to $Y_0=L^200$, as before, on the events $E_l$. For $Y_0<l<=X^a$ the two linear sieves use the separate signs. For every prime $P$ in the sum (103), let $D_P^+$ be the product of the small upper sieve and two linear upper sieves of levels $(X^theta/P)^(1/2)$ on that same sifting set. Define
#eq(104)[#smallfrm[$ D=D^- -1/lambda sum_(X^a<P<=X^b)
 (1-(log P)/(b L)) E_P D_P^+. $]]
Pointwise, $D$ is at most the no-sign indicator through $X^a$ times $1-A/lambda$, hence at most the indicator of the target. The upper sieves are nonnegative. Every index in the expansion is squarefree after incompatible signs at any one prime are removed.
#pagebreak()
== Mean in the independent model

We use the dimension-one sieve functions $F_1,f_1$ of [9], with normalized upper and lower means $F_1(s)+o(1)$ and $f_1(s)-o(1)$ as bounds in the corresponding directions. Here $s$ is the logarithm of the level divided by $a L$. The local probabilities $rho_l$ satisfy the dimension-one product condition uniformly by Mertens' theorem, since $rho_l=1/l+O(1/l^2)$. The initial block estimates (49) still hold with $2rho_l$ by taking $w$ large. For the larger primes the two upper or lower means can be multiplied at a cost $o(V_("∗"))$ as in (78), since $sum_(m<=X) mu^2(m)/ph(m) ll L$. This last bound follows from the Euler product. The product of the two avoidance probabilities differs from the joint one by a factor $1+O(1/Y_0)$.

For clarity, the linear functions satisfy
#eq(105)[#smallfrm[$ F_1(s)-f_1(s)=2exp(gamma)/s rho(s-1), quad s>=1, $]]
where $rho$ is Dickman's function. This follows by subtracting the two differential equations with the common initial difference $2exp(gamma)/s$ on $1<=s<=2$. Since $rho(2)=1-log 2<.307$ and $t rho(t)=integral_(t-1)^t rho(u) dt u$ for $t>=1$, monotonicity gives $rho(6)<=.307/360$. Thus $F_1(7)-f_1(7)<.000435$ and
#eq(106)[$ EE D^->=.998 V_("∗") $]
eventually. Indeed in (76) each large-prime ratio loses at most $.000435+o(1)$ since the upper mean is at least the avoidance probability. The initial block loses less than $10^(-12)$.
#pagebreak()
== The cost of charging one prime

In (104) each $E_P$ is independent of $D_P^+$ and has expectation $2/(P-1)$. The upper sieve at $s<1$ may simply ignore primes above its level, giving the usual upper factor $2exp(gamma)/s$ by Mertens' theorem. The argument only uses $s$ in a fixed compact interval of positive numbers. Thus in units of $V_("∗")$ the cost before division by $lambda$ is at most
#eq(107)[#smallfrm[$ I=2integral_a^b (1/t-1/b)
 F_1((theta-t)/(2a))^2 dt t $]]
up to $o(1)$ and the initial upper factor of at most $1+10^(-12)$. This is prime summation by Mertens' theorem. One can first partition the range of $t=log P/L$ into fixed intervals, using the smaller admissible level throughout each interval, then refine the partition.

Use $F_1(s)<=1.023$ for $s>=4$ and $F_1(s)<=1.188$ for $s>=3$. The second bound uses $F_1(3)=2exp(gamma)/3$. The first uses monotonicity and
#eq(108)[$ F_1(4)=exp(gamma)/2 (1+integral_2^3 (log(u-1))/u dt u). $]
For $s<3$ use $2 exp(gamma)/s$. At $h=.1$ the three successive intervals split at $.0518$ and $.0638$. The corresponding upper bounds are
#eq(109)[$ 3.524, quad .240, quad .744. $]
They are unchanged on scaling $h$. It follows in the independent model that, eventually,
#eq(110)[$ c_0=EE D/V_("∗") >.004, $]
since $.998-4.508/4.54>.005$. The estimates in (108)–(109) are detailed on the next page.
#pagebreak()
== Evaluation and support of the weights

For (108) the integrand is increasing. A right sum with 2,000 intervals gives an upper bound of $.1474$ for its integral. We may use $exp(gamma)<1.782$ throughout. For (109) on the first two intervals $[x,y]$ with upper function bounded by $C$, use
#eq(111)[$ 2C^2(log(y/x)-(y-x)/b). $]
On the last interval the upper function is at most $7.128a/(theta-t)$. The corresponding bound is $2(7.128a)^2$ times
#eq(112)[#smallfrm[$ 1/theta^2 log((y(theta-x))/(x(theta-y)))
 +(1/theta-1/b) (1/(theta-y)-1/(theta-x)). $]]
All the displayed comparisons can be made with rationals by using (66) with more terms and a geometric bound on the tail. The accompanying check implements this calculation.

In (104) the small primes contribute indices up to $Y_0^46$, while $14a<theta$. The two upper levels for a prescribed $P$ have product $X^theta/P$. Thus the total support fits inside
#eq(113)[$ Y_0^46 X^theta<=X^(.999h) $]
for sufficiently large $X$, with power room for the fixed modulus $B$. At each squarefree index $s$ the number and total absolute weight of all choices is $O(C^(omega_0(s)))$ for an absolute constant $C$. Indeed each large prime is assigned to one of two signs, the possible charged prime is the only one above $X^a$, and the small-prime intersection coefficients have modulus at most one.

For later use, the total expected absolute contribution of the charged prime alone is bounded by $sum_(X^a<P<=X^b) 2/(P-1) ll 1$. The prime range here is separated from zero on the logarithmic scale.
#pagebreak()
== Centering in the quotient

Return to $d=B u$ and $m_i=abs(n W_0 u+i)$ for $i in {-1,1}$. At each prime in (104) use the sign for which $l divides m_i$, if any. There cannot be both signs. Make a modification at $l divides n u$ only. There neither sign occurs, and we insert an independent draw from the three outcomes on page 33. The modification can only remove outcomes from the target in (103), since inserting a sign either triggers an exclusion or increases the charge.

Average the multilinear expression (104) over the inserted draws. Denote the result by $D(n,u)$. It is still a pointwise minorant for the actual target. The conditional probabilities and centered local variables are
#eq(114)[#smallfrm[$ e_(l,i)(n,u)=cases(ind_(l divides n W_0 u+i)&l ∤ n u,
 rho_l&l divides n u), quad
 z_(l,i)=e_(l,i)-rho_l. $]]
For every fixed $u$ one has
#eq(115)[$ sum_(n " mod " l) z_(l,i)(n,u)=0, quad z_(l,i)(0,u)=0. $]
For unit $u$ this uses one root among $l-1$ units. For the other $u$ the function vanishes identically.

For squarefree $s$ and a choice $eta$ of a sign at each prime of $s$, put $Z_(s,eta)=product_(l divides s) z_(l,eta_l)$. This notation with two subscripts is separate from the row mass $Z_n$. We have
#eq(116)[$ D(n,u)/V_("∗")=c_0+sum_(s>1) sum_eta c_(s,eta) Z_(s,eta)(n,u). $]
The constant is exactly (110). Distinct signs at one prime must first be treated as incompatible, before substituting any fractional probabilities.
#pagebreak()
== Bounds for the centered coefficients

With a sufficiently large absolute $C$ the coefficients in (116) satisfy
#eq(117)[#smallfrm[$ sum_eta abs(c_(s,eta)) ll
 C^(omega_0(s)) cases(1& P^+(s)<=Y_0,L^8 & "otherwise"). $]]
Here $P^+$ is the greatest prime factor. To see the second bound, expand every intersection by $e_(l,i)=rho_l+z_(l,i)$. For a given retained index $s$ the required primes have bounded cost per prime. All additional selected primes carry their mean. In the small-prime range the sum of absolute values is bounded by a product of $1+2rho_l$, which is $O((log Y_0)^2)$. The same product over the large-prime range up to $X^a$ is $O(L^2)$. The extra charged prime, if not retained, costs $O(1)$ in total. Dividing by $V_("∗") gg L^(-2)$ proves the claim with room.

For the first bound in (117), average the entire large-prime part before taking absolute values. For each term in the vector sieve its mean in absolute value is at most a constant times its avoidance probability, by (77) with the appropriate linear functions, (78) and (105). The charged terms have the same bound after summing over $P$, since (107) is finite. For the small blocks meeting $s$, the sum over their unretained primes costs at most $exp(1.5)$ per block. Each such block has avoidance probability at least $1/5$. The untouched blocks cost a bounded factor times their joint avoidance probability by (49). The possible choices for the odd block meeting $s$ number at most $omega_0(s)$. Absorb this multiplicity and the retained sign choices into $C^(omega_0(s))$.

All constants here are uniform for sufficiently large fixed $w$ and then sufficiently large $X$.
#pagebreak()
== Fourier bounds with an extra excluded residue

Use the function $g$ of Lemma 7, including both lower cutoffs on $u$ from its proof. This function is common to all rows. On the group of order $M=8T$ let
#eq(118)[$ G_(s,eta)(n,xi)=EE_u g(u) Z_(s,eta)(n,u) ee(-u xi/M). $]
For every divisor $r$ of $s$ and every residue $j$ modulo $r$,
#eq(119)[$ EE_u g(u) ind_(u equiv j "mod" r) ll C^(omega_0(r))/r. $]
Indeed the length available in a progression up to $4T$ is at least a constant times $H/(B r)$, which exceeds $X^(.00008)$ for large $X$ by (113). Apply a dimension-two upper sieve to the two forms $B u plus.minus 1$ there, for instance through $X^(.000001)$. The remainder in counting a class is at most one, so a sieve of level $X^(.00002)$ suffices. Above $w$ the two forbidden classes are distinct except at divisors of $r$, which can be omitted at cost $C^(omega_0(r))$. The factor from the primes through $w$ cancels against $v_0^2$ in $sigma$. The cutoffs guarantee that both form values avoid the sieving primes.

If $l ∤ n$, then $abs(z_(l,i))$ is bounded by $rho_l$ plus the indicator of one residue of $u$ modulo $l$. Its square has the same bound. If $l divides n$ it vanishes. Expanding these bounds by (119) gives
#eq(120)[$ EE_u g(u) (abs(Z_(s,eta))+abs(Z_(s,eta))^2)
 ll C^(omega_0(s))/s. $]
The estimate is uniform in $n$, with no multiplicative power of $log X$.
#pagebreak()
== The fourth moment of the centered sum

With counting measure on $xi$, (120) gives the supremum bound below. Apply (92) with $a=g Z_(s,eta)/beta$ using $g ll beta$ for the other bound. Suppressing the indices and the variable $n$, we get
#eq(121)[#smallfrm[$ norm2(G,infinity) ll C^(omega_0(s))/s, quad
 norm2(G,5/2) ll C^(omega_0(s))/sqrt(s). $]]
Taking the power $3/2$ of the first bound times the power $5/2$ of the second gives
#eq(122)[$ sum_xi abs(G_(s,eta)(n,xi))^4
 ll C^(omega_0(s)) s^(-11/4). $]

For $U<s<=2U$ sum $c_(s,eta) G_(s,eta)$ over $s,eta$ in (116), calling the result $R_U(n,xi)$. Set $K_U=1$ if $2U<=Y_0$ and $K_U=L^8$ otherwise. On a complete period in $n$ the result is
#eq(123)[$ EE_"complete" sum_xi abs(R_U(n,xi))^4
 ll_eps K_U^4 U^(-3/4+eps). $]
Indeed a tuple of four indices contributes zero if some prime divides exactly one of them. Expand (118) before taking the average over that prime and apply (115). In all other tuples the product of the distinct primes dividing the indices is at most $(2U)^2$. Given this product $r$, the choices of the four divisors cost at most $16^(omega_0(r))$. The sum of the absolute values of coefficients for these choices is $ll K_U^4 C^(omega_0(r))$ after enlarging $C$. Hölder in $xi$ with (122) then costs $U^(-11/4)$ times a further factor $C^(omega_0(r))$. This proves (123) by the elementary divisor bound.
#pagebreak()
== Keeping the density of the quotients

We need the gain $1/L$ from roughness even at small $U$. Put $R_0=X^(.01)$ and let
#eq(124)[$ T_0(n)=sum_(j divides n,j<=R_0) lambda_j, quad lambda_1=1, $]
with real Selberg weights on squarefree indices such that
#eq(125)[$ EE_"complete" T_0(n)^2 =
 (sum_(r<=R_0) mu^2(r)/ph(r))^(-1) ll 1/L. $]
Indeed expanding the square and using $gcd(j,k)=sum_(r divides j,r divides k) ph(r)$ gives the quadratic form $sum_r ph(r)y_r^2$ with $y_r=sum_(r divides j) lambda_j/j$. By inversion $lambda_1=sum_r mu(r)y_r$. Take $y_r$ proportional to $mu(r)/ph(r)$ with the required normalization. The final bound follows already from the positive density of squarefree numbers.

On every row being counted, $T_0(n)=1$. Insert $T_0(n)^2$ in the complete fourth moment (123). Terms with a prime occurring exactly once still vanish. After expanding (124), divisibility by that prime either is compulsory, in which case (115) gives zero at the zero residue, or is unrestricted, in which case (115) gives zero on averaging. For the remaining tuples, apply the uniform bound (122) at each $n$, keeping $T_0(n)^2$ intact and nonnegative. Its mean supplies the factor $1/L$.

For a quotient interval $A_0<n<=2A_0$ apply the dual large sieve to $T_0(n) R_U(n,xi)^2$. Its frequencies have denominators at most $4R_0 U^2$. The square of this bound is $o(A_0)$ since $A_0 gg X^(5h)$ and $U<=X^(.999h)$. Thus the complete moment just obtained also bounds the interval average up to an absolute constant.
#pagebreak()
== Uniformity in the choice of the prime blocks

Sum the last estimate over frequencies and quotient intervals, using $beta_n ll 1/A_0$. Equivalently one can sum the large-sieve estimates over $xi$ before using (122). With $eps=.05$ in (123) we get
#eq(126)[$ sum_n beta_n sum_xi abs(R_U(n,xi))^4
 ll K_U^4 U^(-.70). $]
The $O(L)$ intervals cost exactly the factor supplied by (125). The fourth roots in (126) sum on dyads from $U>w/2$ to a quantity bounded by
#eq(127)[$ ll w^(-.175)+L^8 (Y_0/2)^(-.175). $]
In particular, if $R(n,xi)=sum_U R_U(n,xi)$ then
#eq(128)[$ sum_n beta_n norm2(R(n,dot),4) ll w^(-.175)+o(1). $]
Here we used Minkowski's inequality followed by Hölder and bounded total row mass.

In a dense block from Lemma 7 take its selected class and its $f,C$ as in (89) and (93). The functions $g,R$ are independent of that choice. From (90), $norm2(hat(C),4/3) ll 1$ since $hat(C)=abs(hat(f))^2$ is bounded in the stronger sequence norm of exponent $5/4$. Equations (116) and (118) give
#eq(129)[#smallfrm[$ EE_u C(u) g(u) D(n,u)/V_("∗")
 >=c_0 EE_u C(u)g(u)-O(norm2(R(n,dot),4)). $]]
This step uses the full autocorrelation and needs no regularity of the chosen block as a function of $n$. In particular the sign of $D$ causes no difficulty.
#pagebreak()
== A positive sum before selection

As on page 31 choose rows of bounded below mass $Z_n$ carrying a positive total $beta_n$ weight. In each use a fixed partition into length $H$ blocks, retaining all dense blocks and one densest admissible class per retained block. Make all choices before considering $q$. Each such block has $EE C g$ bounded below by a positive constant independent of sufficiently large $w$, by the proof of Lemma 7. By (110), (128) and (129), after choosing $w$ sufficiently large we may discard a set of rows of small total weight and have
#eq(130)[$ EE_u C(u)g(u)D(n,u)/V_("∗") gg 1 $]
in every selected block of the remaining rows. Indeed the error in (129) is bounded by the same expression on every block in a row. The lower constant in (130) is fixed before applying Markov's inequality to (128).

For each retained cell $I$ set $a_I(p)=sigma/N$ on its hits and zero elsewhere. Write
#eq(131)[$ nu'_n(d)=sum_I sum_p a_I(p) a_I(p+d). $]
On other rows take this to be zero. For positive $d=B u$ put $K(n,d)=g(u)D(n,u)/V_("∗")$ on $1<=u<=4T$, and put it equal to zero elsewhere. Then
#eq(132)[$ sum_n beta_n N/H sum_d nu'_n(d) K(n,d) gg_w 1. $]
In fact the contribution inside the two sums after fixing a row and cell, before multiplication by $beta_n$, is $M^2/(N H)$ times (130). This follows by expanding $C$ with the averaging factor $1/M$ and using the second factor $1/M$ from the mean over $u$. There are $gg N/H$ cells in each retained row and $M asymp H/B$.
#pagebreak()
== Transferring the signed polynomial

Multiply the summand in (132) by $q ind_(n d equiv c "mod" q)$. We claim that its total changes by $o(1)$ for every nonzero $c$, except for a proportion $O(X^(-.00001))$ of the primes $q$.

Use (70)–(74) with the following changes. The triangular weight is replaced by the bounded mask $g(d/B)/sigma$ at positive multiples of $B$, and zero elsewhere. The factor $sigma/V_("∗")$ costs $O_w(L^4)$. Replace $abs(S_n)^2$ in (25) by the sum of the squared moduli of the cell transforms. Its integral is $nu'_n(0) ll L^2/N$ by disjointness, (89) and the upper bound for the number of hits. Thus the same Parseval argument applies.

Expand (104) into intersections before substituting (114). On actual rows $n$ is a unit at every sifting prime. Each signed probability is the sum of one root condition and $rho_l$ times the condition $u equiv 0 "mod" l$. An intersection therefore gives at most $2^(omega_0(s))$ residue conditions at index $s$, each depending only on $n$ modulo $s$. Together with $B divides d$ these give classes modulo $B s$. Equations (113) and (74) now bound the mean maximum absolute change by
#eq(133)[$ X^(o(1)) (X^(.999h)/H)^(1/4)
 = X^(-.00025h+o(1)). $]
Indeed $s H^4/A_0 ll X^(-.001h)$ also at the new endpoint, with a fixed factor allowed for $B$. This proves the claim by Markov's inequality, since $h>=.1$. We transfer the polynomial itself. Transferring only its constant coefficient would give no exclusion at the selected difference.
#pagebreak()
== Multiplicity and the count of prime pairs

The positive indicator majorizing $D(n,u)$ now gives a positive lower bound for the transferred sum with the target in (103). This indicator involves the actual signs of divisibility. We remove from that count the pairs for which a charged prime divides either neighbor twice.

For fixed $q,c,d$ and prime $X^a<P<=X^b$ the conditions $n d equiv c$ modulo $q$ and $P^2 divides n d/2 plus.minus 1$ specify at most two classes of $n$ modulo $q P^2$. This uses $P<q$ and the fact that solubility implies the relevant coprimality. On each row there are at most $O(N)$ possible $p$ for a fixed $d$. After applying the positive indicator, the weight of all these terms for this $n,d$ is at most $O_w(beta_n L^8 q/H)$ by (131)–(132). On a quotient dyad the total cost of the removal is therefore at most
#eq(134)[$ ll_w L^8 sum_(X^a<P<=X^b) (1/P^2+q/A_0). $]
Here we summed over $O(H)$ possible differences. Since $A_0 gg X^(5h)$ this is negligible even after summing the dyads.

For a remaining pair every prime factor at most $X^b$ is charged exactly once. For either neighbor, or for their product $m$, we have
#eq(135)[$ Omega(m) <= (log m)/(b L) + A < (log m)/(b L)+lambda. $]
Larger prime powers are covered with full multiplicity by the logarithm. For $h=.1$ each neighbor is $O(X^(69/70))$ on either family. Hence the two bounds before rounding are below $15$ and $25$. All primes through $w$ were avoided automatically. Each ordered pair has weight $O_w(L^8/X)$ and determines its quotient by the gcd argument on page 14. This proves (98)–(100).
#pagebreak()
== A fixed larger scale from Bombieri–Vinogradov

We supply a direct source of rows in (38). Use primes $p$ in the fixed range
#eq(136)[#smallfrm[$ X^(.166)<p<=X^(.1661), quad
 X<n p-2, quad n p<=2X, quad P^-(n)>X^(.1669). $]]
The added prime condition is that $n p-2$ is prime. We claim there are $gg X/L^2$ such hits. For each $p$, sieve $n$ at level $D_0=X^(.33385)$. Omit the prime two, which never divides $n$. For odd squarefree $k<=D_0$ with $k divides n$ we count primes in the class $-2$ modulo $p k$. With $J_X=integral_X^(2X-2) 1/(log t) dt t$ the main term is
#eq(137)[$ J_X/ph(p) dot g_p(k), quad
 g_p(l)=cases(1/(l-1)&l!=p,1/p&l=p). $]
Extend $g_p$ multiplicatively on squarefree indices.

These densities satisfy the dimension-one product condition uniformly. The ratio $.33385/.1669$ exceeds two. The ordinary lower linear sieve gives a fixed positive multiple of $J_X/(ph(p)L)$ before remainders, using $f_1(s)>0$ for $s>2$. The product of the two modulus ranges is at most $X^(.49995)$. Each modulus has boundedly many representations as $p k$, since $p>X^(.166)$. Thus Bombieri–Vinogradov [2] bounds the sum of the absolute remainders over both indices by $O(X/L^4)$. The reciprocal sum of the primes in (136) tends to $log(.1661/.166)>0$, proving the claim.

Here $N<X^(.1661)$ and $N>X^(.166)/2$. In particular $P^-(n)>2N$ for large $X$, and $n$ has at most four factors since $5 dot .1669>.834$. All these hits are admitted in (38).
#pagebreak()
== The larger scale in the proof

Use $h=.1659$ and take the rows of (136), allowing all hits of (38) in these rows. Equation (137) and the paragraph following it give a positive first moment, since the weight of one hit in that moment is comparable to $L^2/X$. The row mass is uniformly bounded by the usual two-form upper sieve and the total $beta_n$ mass is bounded. Thus the dense-block argument on page 31 applies.

The changes of scale used on pages 26–45 require only the following checks. With $H=floor(X^h)$,
#eq(138)[#smallfrm[$ N/H gg X^(.0001), quad
 X^(.8339) < n <=2X^(.834). $]]
The lower bound exceeds $X^(5h)$. In particular the degree and spacing calculations are valid, $P^-(n)>H$ and each multiplier exceeds the Fourier restriction cutoff. The arguments at (91) and (119) are uniform at this scale. In (133) the exceptional proportion at a fixed tolerance is again $O(X^(-.00001))$.

Now each neighbor is at most $O(H^(1+.834/.1659))$, and $1+.834/.1659<6.028$. Therefore
#eq(139)[$ 6.028/.97+4.54<11, quad
 2 dot 6.028/.97+4.54<17. $]
Applying (135) proves (101). #fin

For $c=2$ one neighbor necessarily contains $q$. This excludes its primality at this scale. The assertion about both neighbors in (101) is valid for the other nonzero classes too. In contrast the assertion about $d-1$ in (87) really is primality, and it refers to the smaller scale of the multiplier difference.
#pagebreak()
= How many distinct differences occur?

A concentration of the pairs in (98) on a few differences would greatly weaken its meaning. In fact the number of distinct differences has the same order of magnitude as the upper sieve bound for all the candidates in (87).

*Theorem 9.* Use the rows and primes of Theorem 8. At the larger scale restrict to its rows from (136). For each good modulus of that theorem and every nonzero $c$ there are
#eq(140)[$ gg H/L^2 $]
distinct positive differences $d$ satisfying (86)–(87), each represented by
#eq(141)[$ gg X/(q L^6) $]
ordered pairs satisfying all the conclusions at that scale. In (86) the congruence is imposed on the representations. Moreover the order $X/L^8$ of (98) is sharp for these rows.

For a nonzero integer $m$ set
#eq(142)[$ J_0(m)=product_(l divides m,l>5)(1+10/l). $]
We will need a uniform upper estimate for the number $A_d$ of the indicated pairs with a fixed difference $d$. It will hold at every $q$ and every nonzero $c$, without an exceptional set.

Fix a dyad $A_0<n<=2A_0$ and write $P=X/A_0$. We have $P/2<p<=2P$, $P/H$ grows at least as a fixed power of $X$, and $A_0 gg X^(5h)$. The first fact follows from $p in (N,2N]$. The second uses (138) for the larger scale. In particular $p-d$ is strictly positive for large $X$.
#pagebreak()
== Five exclusions on the quotient

With $p,p+d$ prime, sieve $n equiv c/d$ modulo $q$ at primes $5<l<=X^(.001)$. Since $d<=H<q$, this is one class. The five forms which must be free of these primes are
#eq(143)[#smallfrm[$ n, quad n p-2, quad n(p+d)-2, quad
 n d/2-1, quad n d/2+1. $]]
At a prime not dividing $d$ their forbidden residues are
#eq(144)[$ 0, quad 2/p, quad 2/(p+d), quad 2/d, quad -2/d. $]
All are distinct unless $l divides (p-d)(p+2d)$, since $p,p+d$ themselves exceed the sifting range. At primes dividing $d$ we can omit the exclusion. Omitting any prime $l>5$ costs a factor at most $(1-5/l)^(-1)$ relative to the generic product. For $l>=11$ this is at most $1+10/l$, and seven can be absorbed into an absolute constant.

The upper sieve therefore gives the bound for $n$
#eq(145)[$ ll A_0/(q L^5) J_0(d) J_0(p-d) J_0(p+2d). $]
Here and below one may use the fixed-dimension fundamental lemma [9]. For example, sieve to a fixed power small enough that a level $X^(.02)$ is more than sufficient, decreasing $.001$ by a fixed factor if necessary. The number of classes at a squarefree modulus $s$ is at most $5^(omega_0(s))$. Rounding therefore costs at most $X^(.02+o(1))$, negligible beside the main upper bound. The same reasoning with at most two classes applies to the progressions used below.
#pagebreak()
== Summing the singular factors

For fixed positive integer $k$ one has
#eq(146)[#smallfrm[$ J_0(m)^k<=sum_(e divides m) mu^2(e) C_k^(omega_0(e))/e $]]
for a sufficiently large constant $C_k$. For $m$ of size at most $3P$, terms with $e>P^(1/4)$ total at most $P^(-1/4+o(1))$. For each smaller $e$ and any residue of $p$ modulo $e$, an upper sieve on $p,p+d$ bounds their prime count by
#eq(147)[$ ll P/(e L^2) J_0(e) J_0(d). $]
Primes dividing $e d$ may be omitted. All progression lengths here are at least of order $P^(3/4)$, so the rounding bound on page 49 applies.

Use $2x y<=x^2+y^2$ on the last two factors in (145). Apply (146) separately with $m=p-d$ and $m=p+2d$ and use (147). The remaining series converges since $sum_e C^(omega_0(e))/e^2$ converges for fixed $C$. Summing the $O(L)$ quotient dyads gives
#eq(148)[$ A_d ll X/(q L^6) J_0(d)^2. $]
Finally, if $calD$ is the set of positive differences in $[delta H,H]$ satisfying (87), then
#eq(149)[$ sum_(d in calD) J_0(d)^k ll_k H/L^2. $]
Indeed use (146) at size $H$ and the same two-form upper sieve on $d-1,d+1$ in the class zero modulo $e$. Away from two the forms have distinct roots, and both avoid primes through $X^(.001)$ for large $X$. This proves (149), also for $k=0$ by dropping the weights.
#pagebreak()
== Many representations of one difference

Summing (148) with (149) at $k=2$ gives the asserted total upper bound. For the lower statement choose a sufficiently small constant $eps_0>0$. By (149) at $k=0$ the total contribution from differences with
#eq(150)[$ A_d<eps_0 X/(q L^6) $]
is at most half the lower bound in (98). On the remaining set $calD'$ we have, by (148), Cauchy's inequality and (149) at $k=4$,
#eq(151)[#smallfrm[$ X/L^8 ll sum_(d in calD') A_d
 ll X/(q L^6) abs(calD')^(1/2) (H/L^2)^(1/2). $]]
Since $q asymp H$, rearrangement proves (140) and (141). #fin

== An exact alternative for the prime endpoint

Take the unconditional larger scale. If the twin primes are finite then eventually every one of the differences counted in (140) has
#eq(152)[$ d+1=l_1 l_2, quad H^(1/20)<l_1<=l_2 $]
with $l_1,l_2$ prime. In fact the square case contributes only $O(sqrt(H))$ differences and can be dropped. The factors here concern the upper endpoint of the smaller pair. The upper sieve in (145) has already used both neighbors of $n d/2$.

For example, a sufficient further result would be that for a fixed positive proportion of the moduli on arbitrarily large dyads, the number of distinct $d$ satisfying (87), (152) and (141) for $c=2$ is $o(H/L^2)$. This upper estimate is open. It concerns configurations with a composite upper endpoint only. Theorem 9 quantifies the number and multiplicity that must be controlled in that test.
#pagebreak()
== Two exact examples at the same modulus

Take $X=922360163421$ and $h=.1659$, so $H=96$. In both examples set $p=97$, $q=193$, $c=2$. We have $X^(.166)<p<=X^(.1661)$ and $2H<q<=4H$. The following calculations illustrate the arithmetic conditions, independently of any asymptotic lower bound.

*First example.* For $n=9512420497$ the selected difference in (14) is $d=12$. The multiplier $r=109$ is prime. The translated primes are
#eq(153)[$ 922704788207, quad 1036853834171. $]
Here $d-1=11$ and $d+1=13$ are prime. The two neighbors of $n d/2$ are
#eq(154)[$ 7 dot 139 dot 193 dot 491 dot 619, quad 57074522983. $]

*Second example.* For $n=9510909169$ the selected difference is $d=84$. The multiplier $r=181$ is prime. The translated primes are
#eq(155)[$ 922558189391, quad 1721474559587. $]
Here $d-1=83$ is prime and $d+1=5 dot 17$. The two neighbors of $n d/2$ are
#eq(156)[$ 193 dot 2069731529, quad 399458185099. $]

All displayed factorizations are complete. In each example $n$ is prime and the translated primes lie in $(X,2X]$. Adding two to both and taking their greatest common divisor recovers $n$. The script accompanying this paper checks primality by trial division and the exponent comparisons by integer powers. The two cases illustrate why control of the number of representations is separate from distinguishing the ranks of $d+1$.
#pagebreak()
= The bilinear estimates at level four sevenths

We return to the original family (3). We sharpen (55) by using the bilinear estimates of Bombieri, Friedlander and Iwaniec [10, Theorems 1 and 2] with the corrections in [11, §3] in addition to their theorem for primes with well-factorable weights. We use the separated product sieve of [1, pp. 140–141]. The argument below does not use the higher distribution levels of [5, 6].

*Theorem 10.* With $F,W,tau$ as on pages 1–2,
#eq(157)[$ limsupd_(X->infinity) (F+3.5 tau)<12.996. $]
For comparison, (11) forces $liminfd F>3.6328$ along a sequence with $tau=o(1)$. Both estimates concern exactly the same ordered pairs and use a single copy of the row weight.

Here is the selected-row bound used in the proof. For $4/35<=t<=1/2$ define
#eq(158)[#smallfrm[$ s_0(t)=min(4/7,1/2+t/3,1-t), quad
 C_0(t)=2/s_0(t). $]]
We claim
#eq(159)[$ sum_n beta_n (Z_n-C_0(t_n))_+=o(1). $]
Moreover, on a fixed product pattern with all prime exponents bounded below, the ordinary coefficient of (56) can be multiplied by $C_0(t)$ to upper bound the count with a prime translate, if one can take a prime or two-prime slot of exponent $t$ as the free variable. This means that on a separated box we use the product of the indicated factors as the coefficient satisfying the distribution conditions of [10]. The other variable may carry an arbitrary bounded selection.

We verify the claim, including which modulus factor receives the lower limit on its length.
#pagebreak()
== Hypotheses for the bilinear estimates

Fix a small interval of exponents around $t$ and a level $s$ strictly below $s_0(t)$. Consider the discrepancy of a product $m n'$ in class two modulo $Q'R'$, summed with separate coefficients on $Q'$ and $R'$ and over dyadic lengths
#eq(160)[$ m asymp X^(1-t), quad n' asymp X^t, quad
 Q' asymp X^u, quad R' asymp X^v. $]
As usual the exponents denote actual logarithms of dyadic lengths, allowing variation inside the fixed interval. The main term uses the restriction to units in both input coefficients. The estimate needed is $O_A(X L^(-A))$ for every fixed $A>0$. See [10, (3.1)–(3.3)], with $a=2$.

Take the coefficient on $n'$ to be prime in an interval, or the convolution of two primes in separated intervals. We give the details of the inputs (A1)–(A5). The intervals may be taken of relative width a fixed inverse power of $L$, discarding boundary boxes as on page 55. Both lengths exceed a fixed positive power of $X$. The free coefficient has bounded multiplicity and is supported on integers with all prime factors above a fixed power. Each full box has mass at least the length of its product dyad divided by a fixed power of $L$, by the prime number theorem in each interval. Its fourth moment therefore satisfies (A5) with any fixed power slack. If a product straddles a dyadic endpoint, take the whole box inside a dyad with a shifted origin for the dyadic scales, which is allowed by the dyad convention of [10].

For (A2) and moduli bounded by fixed logarithmic powers use Siegel–Walfisz in one prime interval, fixing the other prime in a convolution. Coprimality to an auxiliary integer removes its prime divisors, at cost covered by the divisor factor in (A2). For larger moduli use bounded multiplicity and the elementary interval bound, making the logarithmic cutoff sufficiently large. Logarithmic losses from the norm in (A2) are absorbed by increasing the saving. The other input needs only its square norm, and the two modulus weights satisfy (A3).
#pagebreak()
== Splitting the sieve modulus

Apply the upper Rosser construction in [1, (432)–(433)] at level $X^s$, with an arbitrarily small extra level for the initial primes. For the decreasing large factors $p_1,…,p_j$ in that construction one has
#eq(161)[$ p_1 … p_(i-1) p_i^2<=X^s quad (1<=i<=j). $]
At odd $i$ this follows from the cubic support test, and at even $i$ from the preceding test. Hence one can split the list into any two capacities with product $X^s$, by placing each next factor in the larger remaining capacity. Take the capacity exponents
#eq(162)[$ s-t+delta, quad t-delta $]
in order, with $delta>0$ sufficiently small compared with the level slack. If $s$ can be taken below one half, ordinary convolution distribution [10, (1.5)] already suffices. Thus we may suppose $s>1/2$ when using (162), and stay away from $t=1/2$ by the fixed slack or treat an endpoint interval below the half level.

For clarity, place all the large factors in disjoint ordered prime intervals of relative mesh $L^(-J)$ and make the split on the boxes. The extra factor of level $X^(o_delta(1))$ from the initial primes fits in the slack by making the initial cutoff sufficiently small. The two modulus weights separate on each box. Prime order ties or crossings of a support boundary cost $o(1)$ in the normalized count by [1, p. 141]. For input products the same deletion uses bounded multiplicity and the ordinary count of integers in the boundary strips. The number of remaining boxes is bounded by a fixed power of $L$, absorbed by the arbitrary logarithmic saving. This procedure keeps the row selection on $m$ when $n'$ is the prime multiplier.

The actual exponents $u,v$ in (160) may be smaller than either capacity. In particular the lower restriction on the free length must hold with $v$ as large as its capacity.
#pagebreak()
== Checking the two ranges

For $t>=2/7$ the conditions of [10, Theorem 1, p. 225] are, with fixed positive slack,
#eq(163)[#smallfrm[$ v<t, quad 2t+u<1, quad t+5u+v<2, quad
 2t+4u+v<2. $]]
At the limiting capacities $(s-t,t)$ the last three read
#eq(164)[$ s+t<1, quad 5s-3t<2, quad 4s-t<2. $]
They follow from $s<s_0(t)$ and $t>=2/7$. First choose the level slack, then $delta$ small, giving all four strict inequalities in (163).

For $t<=2/7$ use [10, Theorem 2, p. 230]. The conditions in addition to $v<t$ are
#eq(165)[$ 2u+2t<1+v, quad u+5t/2<1, quad 3u/2+2t<1. $]
The last two follow at the limiting capacities from $s<4/7$ and $t<=2/7$. For the first one, choose a sufficiently small $eps_1>0$. When $u+v<1/2-eps_1$, use [10, (1.5)], with the two modulus factors combined. Divisor multiplicities are harmless there by Cauchy's inequality and the trivial progression bound. Otherwise
#eq(166)[$ 3u+2t<=3s-t+3delta+o_delta(1)<3/2-eps_1, $]
since $s<1/2+t/3$. This implies the first inequality of (165). Here the small slot exponent can be made as small as desired after $delta$.

These strict checks persist on sufficiently short exponent intervals. By the product-sieve normalization in [1, (433)] the upper coefficient is $2/s$. Apply it to the rows exceeding $C_0(t_n)$ on each interval, then decrease the level slack and mesh. Bounded total mass gives (159). The identical calculation on a fixed separated factor pattern gives the second assertion on page 53.
#pagebreak()
== The two ends of the exponent range

Write $k=7/2$ and
#eq(167)[$ g(t)=(12/(3+2t)-k)_+. $]
This function vanishes for $t>=3/14$ and is at most $49/226$ on our range. Since $Z_n$ is uniformly bounded, (159) gives
#eq(168)[#smallfrm[$ F<=k W+sum_n beta_n g(t_n) Z_n + E +o(1), $]]
where the final cost comes only from $3/7<t_n<=1/2$. In this range the quotient is prime, for a semiprime quotient would satisfy $n>(2N)^2$ and therefore $t_n<1/3$. Apply (159) again with the bounded nonnegative multiplier $(2/(1-t_n)-k)_+$. By the prime number theorem we can take
#eq(169)[#smallfrm[$ E=integral_(3/7)^(1/2) (2/(1-t)-k) 2/(1-t)
 (dt t)/(t(1-t)) =9/8-3log(4/3)<.261954. $]]

For the other end return to the scaled exponents of (56), writing $v_0=35/4$ and $B_1=35/16$. Let $G$ be the sum of $g(x/v_0)$ over the $i$ marked factors, and let $K$ count the unordered marked pairs with sum at most $3.1$. Use the weight
#eq(170)[$ P=k(1-i/2)+G/2+K/3. $]
Since $K<=binom(i,2)$ and $G<=49 i/226$, $P<=0$ for each $3<=i<=8$. It is nonnegative for $i<=2$. As in (57) each row contributing to $W$ has at most one mark. On a contributing row where $g(t_n)$ is positive the mark is precisely the least prime and has weight one half. The change of scale from $log X$ to $log Y$ costs $o(1)$ by continuity and the boundary-strip estimate.
#pagebreak()
== Estimating the negative part

It follows from (168)–(170) that
#eq(171)[$ F+k tau<= E+calA(P)+calA((-P)_+)+o(1). $]
On each pattern with at least three marks we can take a free slot of exponent between $3/14$ and $3/7$. If a single mark has exponent at least $3/14$ it works, since it is at most $1/4$. Otherwise take two marks together. Their exponents add to at least $8/35$ and at most $3/7$. On this entire interval (158) gives $C_0(t)=k$. Freeze all pattern weights on the boxes as in (59). Thus
#eq(172)[#smallfrm[$ calA((-P)_+)<=k(k D_(-)
 -1/2 C(G ind_(i>=3))-1/3 C(K ind_(i>=3)))+o(1). $]]
There is no correction for a change of sign within these ranks.

Use (61)–(62) for $K$. The net saving from this term, including its cost in $calA(P)$, is bounded below, up to $o(1)$, by
#eq(173)[#smallfrm[$ 1/3 integral_2^3.1 (k J(s)-H(s))
 log(s-1) (dt s)/s>.0914. $]]
This is (64) with lower endpoint $a_s=1$, changed constants and no excess term. Using (65)–(66) on the same grid gives a lower sum exceeding $.09173$.

For $G$, the prime count and the subtraction of marks must be combined before applying the lower linear sieve. In $calA(P)$ the coefficient on each marked prime is
#eq(174)[$ -(k-g(x/v_0))/2<0. $]
In particular the lower bound in [1, (412)] applies with this nonnegative discount from $k$, using short intervals of the marked prime. Estimating the two terms separately would lose the improvement below.
#pagebreak()
== The numerical comparison

Let $K_0$ denote the lower linear-sieve numerator of [1, (166)]. By [1, (411)–(413), (422)–(424)] the part of $calA(P)$ excluding $K/3$ is at most, up to $o(1)$,
#eq(175)[$ k(4.9213569-1.7580244)+.1737+o(1). $]
Indeed the discount added to the directed lower sum for $k I$ costs less than $.1737$. With the grid of page 18 use the existing cell lower bound for
#eq(176)[$ 7/8 K_0(5-x) (1/x+1/(5-x)) $]
multiplied by the upper value of $g(x/v_0)$ at the left endpoint, stopping at $x=15/8$. The sum rounded in this direction is below $.17362$. The discount is applied to the very same lower sum as the undiscounted coefficient.

For $C(G ind_(i>=3))$, fix the marked slot $x$ and require exactly two further marks and one last prime. The remaining exponent after these three marks is at least $v_0-15/8-2 B_1>B_1$. Average the reciprocal of the remaining exponent by Jensen's inequality with the two marks independent under normalized logarithmic measure on $[1,B_1]$. The two further marks are unordered. This gives
#eq(177)[#smallfrm[$ C(G ind_(i>=3))>=
 (v_0 log^2 B_1)/(2(v_0-1-2(B_1-1)/log B_1))
 integral_1^(15/8) g(x/v_0) (dt x)/x >.568 dot .07388. $]]
Use the right endpoint for both factors in the integral to bound it below. Finally $D_(-)<.1349161$ by [1, (424)]. Put $U=4.9213569-1.7580244+k dot .1349161$. The estimates give
#eq(178)[#smallfrm[$ limsupd (F+k tau)<= k U+.261954+.1737-1.75 dot .568 dot .07388-.0914 <12.996. $]]
This proves Theorem 10. #fin
#pagebreak()
= Restriction to prime and semiprime quotients

We can retain the larger scale of Theorem 8 and bring its unconditional existence assertion down to quotients with at most two prime factors. The gain is small in the first moment, so we give the endpoint calculations.

*Theorem 11.* At the fixed exponent $h=.1659$, Theorems 8 and 9 hold unconditionally on the following subfamily of (38), in place of the rows from (136). The quotient $n$ is a prime or a product of two distinct primes. It admits a hit with
#eq(179)[$ X^alpha<p<=X^beta, quad P^-(n)>X^gamma_0, $]
where
#eq(180)[$ alpha=.16591, quad beta=.16592, quad gamma_0=.166821. $]
The counted multipliers can both be required to lie in the interval in (179). The quotient cutoff here is below the fourth-root cutoff of (3).

*Proof.* Normalize the number of hits in (179) by
#eq(181)[$ calZ log(beta/alpha). $]
First admit all ranks of $n$. Take $D=4/7-beta$ as a limiting exponent for the lower linear sieve of $n$. With the prime translate imposed, the lower bound in units (181) is
#eq(182)[$ 2/D log(D/gamma_0-1)-o(1)>1.76683 $]
eventually. This is the usual value $f_1(s)=2exp(gamma)log(s-1)/s$ at $s=D/gamma_0$ between two and four. The local factor in (137), multiplied over the odd primes, gives $SS exp(-gamma)/(gamma_0 L)$ asymptotically, uniformly over the specified $p$. In this expression $gamma$ denotes Euler's constant. We next justify the distribution level in (182).
#pagebreak()
== A prescribed prime in the modulus

Use the lower separated sieve as in [1, pp. 71–72, 135], taking a small fixed slack below $D$. Omit the prescribed prime $p$ from the sifting set for $n$ and discard the cases $p divides n$ afterwards. They cost $O(X^(1-alpha))$ before normalization. Omitting this prime changes the local product by a factor $1+o(1)$. The change from $g_p(p)$ to zero makes no further difference.

For every split into two capacities of total exponent just below $4/7$, put $p$ in the larger capacity. That capacity exceeds $beta$ by a fixed amount. After allowing the tiny sieve slot, the remaining combined capacity can be taken strictly larger than the residual level. The first remaining exponent is at most $gamma_0$ with $2gamma_0<D$. At an even index use the lower cubic support test, and at subsequent odd indices use the preceding even test. Thus each prefix times the square of the next factor fits as in (161). This proves the required splitting property.

For the separated boxes including $p$, overlaps of the prescribed prime interval with a large sieve slot are handled by subdivision, discarding ties at a cost tending to zero as on page 55. In a tie the sum of $1/(p l)$ over the two primes with ratio $1+O(L^(-J))$ is $O(L^(-J)+X^(-alpha))$ by elementary summation. A fixed power of $L$ covers the remaining divisor sums, and $J$ can be arbitrarily large. On disjoint boxes the prescribed prime is recovered from its own interval. The two grouped coefficients are bounded by one, with the small part recovered by its cutoff. Apply [10, Theorem 10] to the resulting well-factorable weights at the fixed class $-2$, as in [1, (412)]. We use the convolution splitting for each requested pair of capacities, with the same unsplit box weight. This gives (182) on letting the slack decrease.
#pagebreak()
== The cost of quotient ranks three and four

There are at most four factors of $n$ since $5gamma_0>1-alpha$. Repeated factors cost a power saving by the same square-divisor estimate as for $p$. In ranks three and four there is a slot among the quotient primes, or a pair of those primes, whose exponent lies in $[3/14,3/7]$ up to vanishing boundary errors. Indeed at most one exponent exceeds $3/7$. If none lies in the stated interval, take two smaller ones. Their sum exceeds $2gamma_0>3/14$. Thus the product estimate of §9 gives the multiplier $7/2$ on both discarded ranks.

At multiplier exponent $t$ set $v'=(1-t)/gamma_0<5$. By the same prime-slot integration as in (56), the joint ordinary coefficient of ranks at least three of $n$, with measure $dt t/t$, is
#eq(183)[#smallfrm[$ 1/(1-t) (B_0(v'-1)-1-log(v'-1)). $]]
Indeed summing the ordinary simplex coefficients over all positive ranks gives $B_0(v'-1)$, as in (60). Ranks one and two contribute one and $log(v'-1)$. The difference is increasing here, by the differential equation on page 17. The total cost in units (181) is at most
#eq(184)[$ 7/2 (B_0(4)-1-log 4)/(1-beta)+o(1)
 <1.76662 $]
eventually. The upper array of page 18 gives $B_0(4)<2.807294$, and $log 4>1.386294$.

Subtracting (184) from (182) gives a positive first moment on the stated two ranks. Keep only these hits in the dense-block argument. Now $N/H gg X^(.00001)$, $n>X^(.83408)$ and $n<=2X^(.83409)$. In particular $1+.83409/.1659<6.028$, so (139) is unchanged. All bounds for (38) still hold on this restriction. This proves Theorem 11. #fin
#pagebreak()
= Common differences and prime rectangles

There is a strengthening of (140) in which almost the same set of differences works across all choices of the auxiliary data.

*Theorem 12.* For the rows of Theorem 11, there is a set $calD_0$ of $gg H/L^2$ positive differences as in (87), chosen before $q,c$, with $J_0(d) ll 1$. Except for a proportion $O(X^(-.00001))$ of the primes $q$, for each $c!=0$ modulo $q$ all but
#eq(185)[$ O(X^(-.000012) H/L^2) $]
members of this set have the bound (141). Thus for any family of at most $X^(.00001)$ such choices $(q,c)$ there are $gg H/L^2$ differences working simultaneously. The representations may vary with the choice.

*Proof.* Write $R(d)$ for the contribution of $d$ to (132), including its sign, and $R_(q,c)(d)$ for its counterpart after multiplication by the congruence weight. We have
#eq(186)[#smallfrm[$ EE_q max_(c!=0) sum_d abs(R_(q,c)(d)-R(d))
 ll X^(-.00025h+o(1)). $]]
Indeed multiply the mask on page 44 by an arbitrary sign depending on $q,d$. For each $q$ first choose the maximizing residue and then the sign of the discrepancy at every $d$. After these choices the row sum is linear and (70)–(74) apply without alteration. The choices can depend on the entire array. They must be common to all rows at given $q,d$.

To bound the positive part of $R(d)$ remove the congruence from (145)–(148), replacing $A_0/q$ by $A_0$. The positive indicator majorizes the signed polynomial even without deleting repeated factors. Each pair before selection has weight $O_w(L^8/(H X))$. Hence
#eq(187)[$ R(d)_+ ll_w J_0(d)^2 L^2/H. $]
#pagebreak()
== Common support of the positive counts

By (149) at $k=4$ we may discard all $d$ with $J_0(d)$ above a sufficiently large fixed constant, losing at most a quarter of the lower bound in (132). By (149) at $k=0$, discard next the $d$ with $R(d)<c_1 L^2/H$, for a sufficiently small fixed $c_1>0$. The remaining positive mass and (187) give a set $calD_0$ of the claimed size.

Since $.00025h>.000022$, (186) bounds the total absolute discrepancy by $X^(-.000012)$, uniformly in $c$, except for a proportion $O(X^(-.00001))$ of the moduli. The mass of pairs with a repeated charged prime after imposing the congruence is much smaller by (134). Majorize the signed expression by the positive counts and then delete these pairs. A failure to retain mass at least $c_1 L^2/(2H)$ costs at least that much from the combined error budget. This proves (185), and the maximum weight per pair on page 45 gives (141). A union bound proves the assertion for multiple choices. #fin

== Rectangular configurations

Fix a retained $q,c,d$ with (141). The bound on a single quotient dyad from (145)–(148) is $O(X/(q L^7))$ since $J_0(d)$ is bounded. Thus on $gg L$ dyads,
#eq(188)[$ A_(d,A_0) gg X/(q L^7). $]
Fix one of these dyads. Set $T=A_0/q$, $P=X/A_0$. Join each admissible quotient $n$ to the multiplier $p$ if this pair of indices contributes to $A_(d,A_0)$. There are $gg T P/L^7$ edges. The number of vertices on the two sides is at most
#eq(189)[$ O(T/L^3), quad O(P/L^2), $]
respectively. For the first bound sieve just $n,n d/2-1,n d/2+1$ in the prescribed class. For the second sieve $p,p+d$.
#pagebreak()
== Repeated use of a single difference

For each fixed pair of positive integers $u,v$ the number of labeled complete bipartite subgraphs on $u$ quotients and $v$ multipliers is
#eq(190)[$ gg_(u,v) (T^u P^v)/(L^(3u+2v+2u v)). $]
Indeed, for vertex counts $A,B$ and edge count $E$, convexity gives at least $A^u B^v (E/(A B))^(u v)$ homomorphisms. To see this, sum the $u$-th power of the common-neighbor count over ordered $v$-tuples, and apply Jensen first to these counts and then to the $v$-th powers of the individual degrees. Use (188)–(189) and $X/q=T P$. Repeated vertices or overlapping multiplier pairs cost $O_(u,v)(T^(u-1) P^v + T^u P^(v-1))$, negligible since both scales grow as powers of $X$.

One may also let the number of multipliers increase. Put
#eq(191)[$ v=floor(.15 L/(log L)). $]
At least half the edges lie in rows with degree $gg P/L^4$, by (189). There are $gg T/L^5$ such rows by the upper bound on the number of multipliers. In each choose $v$ ordered multipliers successively, excluding the at most three forbidden choices per previous multiplier to keep all pairs disjoint. At least $(c_2 P/L^4)^v$ choices remain for some fixed $c_2>0$. There are at most $(c_3 P/L^2)^v$ choices overall. Thus some tuple is common to at least
#eq(192)[$ gg T/L^5 (c_2/(c_3 L^2))^v >=X^(.03) $]
quotients eventually, since $T gg X^(.668)$ by (179)–(180). All $2v$ translates in each such row are prime. The same $d$ works throughout the rectangle.
#pagebreak()
== What a finite set of twin primes would imply

The prime endpoints involved in the preceding conclusions have three different roles. The $2v$ primes per row just obtained are translates of products. Their differences in each column pair are $n d$. The neighbors of $n d/2$ have the upper bounds on ranks proved in (101). Finally the integers $d-1,d+1$ differ by two, and $d-1$ is prime. The other endpoint has rank at most two.

Consequently, if there are only finitely many twins, then after deleting the $O(sqrt(H))$ squares from $calD_0$ we have
#eq(193)[$ d=l_1 l_2-1, quad l_1<l_2 " prime", quad
 l_1 l_2-2 " prime" $]
for every remaining member. The simultaneous conclusions of Theorem 12 and (188)–(192) persist on these differences. In particular the population in (193) would support rectangles with arbitrarily many rows and columns, even when the same differences must serve many choices of the auxiliary data.

An upper estimate excluding that population would prove infinitude. The estimates on pages 49–50 give the correct order for all the candidates together, and do not distinguish how much is contributed by (193). An argument using those upper estimates alone has no strict saving to spend on the semiprime case.

A separate target remains the upper estimate for (32). The cost of selecting a residue is quantitatively controlled by (15). The lower bound (11) comes from the large first moment forced by a shortage of twins. The difference between that bound and (157) concerns how frequently two multipliers succeed for the same quotient. Neither (190) nor (192) gives the needed upper bound for that frequency.
#pagebreak()
#heading(level:1,numbering:none)[References]
\[1\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/30-prime-factors-draft.pdf","Prime factors and correlations at distance two"). Working paper 30, §§16 and 25–28.

\[2\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53 (2004), Chapters 7 and 17. Additive large sieve, duality and Bombieri–Vinogradov.

\[3\] H. Iwaniec. #refu("https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf","A new form of the error term in the linear sieve"). _Acta Arithmetica_ 37 (1980), 307–320. Theorem 4 and Lemma 1.

\[4\] J. Maynard. #refu("https://arxiv.org/abs/2006.07088","Primes in arithmetic progressions to large moduli II. Well-factorable estimates"). Theorem A, citing Bombieri, Friedlander and Iwaniec, Theorem 10.

\[5\] A. Pascadi. #refu("https://arxiv.org/abs/2505.00653","On the exponents of distribution of primes and smooth numbers"). Version 2, Propositions 4.4, 5.2 and 5.5.

\[6\] R. Li. #refu("https://arxiv.org/abs/2611.29075v2","Primes in arithmetic progressions to large moduli with multilinear weights"). Preprint, version 2, Theorem 1.3.

\[7\] B. Green and T. Tao. #refu("https://arxiv.org/abs/math/0405581","Restriction theory of the Selberg sieve, with applications"). Propositions 3.1, 4.1 and 4.2.

\[8\] P.-Y. Bienvenu, X. Shao and J. Teräväinen. #refu("https://arxiv.org/abs/2106.09001","A transference principle for systems of linear equations, and applications to almost twin primes"). _Algebra & Number Theory_ 17 (2023), no. 2. Cited as arXiv:2106.09001v2, Proposition 5.2.

\[9\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57 (2010). Linear sieve functions and the fundamental lemma.

\[10\] E. Bombieri, J. Friedlander and H. Iwaniec. #refu("https://doi.org/10.1007/BF02399204","Primes in arithmetic progressions to large moduli"). _Acta Mathematica_ 156 (1986), 203–251. Theorems 1, 2 and 10.

\[11\] E. Bombieri, J. Friedlander and H. Iwaniec. #refu("https://arxiv.org/abs/1903.01371","Some corrections to an old paper"). arXiv:1903.01371 (2019), §3.