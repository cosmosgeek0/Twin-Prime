#set document(title:"A signed formula on squarefree composites for a four-prime moment", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:27))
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
#box(width:100%)[Twin Prime Project    ·    Working draft 32 #h(1fr) #counter(page).display()]])
#align(center)[#text(size:19pt,weight:"bold")[A signed formula on squarefree composites for a four-prime moment]
#v(.8em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 27 December 2026]]
#v(.7em)
#block(inset:(x:11pt))[#text(size:11.6pt)[*Abstract.* A sum counting two prime multipliers with two prime translates can be recovered, to additive error tending to zero, from signed counts in which both translates are squarefree composites of rank at least three. Their largest prime factors are bounded by $X^(1/2+o(1))$. The formula uses ordinary distribution for convolutions and a fourth moment of the divisor sum. We give an explicit sufficient upper estimate for the signed counts.]]

= The two scores

Use the notation of [1, pp. 1–2]. Put $Y=2X$, $L=log X$, $N=X/n$ and $t_n=log N/L$. Let $n$ run through primes and products of two distinct primes satisfying
#eq(1)[$ N>=Y^(4/35), quad P^-(n)>max(2N,Y^(1/4)). $]
Define
#eq(2)[$ SS=2 product_(l>2) (1-1/(l-1)^2), quad
 beta_n=w_n/(n t_n), $]
where the product is over primes and $w_n$ equals $1/2$ for $N<=Y^(1/4)$ and one otherwise. In each row let $p$ run through *all* primes with $X<n p-2$ and $n p<=Y$. Set $m=n p-2$. Define
#eq(3)[$ a_n(p)=(log p log m)/(SS N) ind_(m " prime"),
 quad Z_n=sum_p a_n(p). $]
The ordered distinct-pair moment is $F=sum_n beta_n sum_(p!=r) a_n(p) a_n(r)$. The row weight occurs once.
#pagebreak()
== The composite score and the result

Put
#eq(4)[$ R=sqrt(X) exp(-L^(1/3)), quad U=2X/R, quad
 A(m)=sum_(d divides m,d<=R) mu(d). $]
In the following score impose *all three* restrictions
#eq(5)[$ mu^2(m)=1, quad Omega(m)>=3, quad P^+(m)<=U, $]
where $P^+$ denotes the greatest prime factor. With the same prime multipliers as on page 1 define
#eq(6)[$ B_n=-(t_n L^2)/(SS N) sum_(p:" (5)") A(n p-2). $]

*Theorem 1.* As $X$ tends to infinity,
#eq(7)[$ sum_n beta_n (abs(B_n-Z_n)+abs(B_n-Z_n)^2) ll L^(-2/3). $]
In particular
#eq(8)[$ F=sum_n beta_n B_n^2+O(L^(-2/3)). $]
For every bounded Lipschitz function $f$, the weighted sums of $f(B_n)$ and $f(Z_n)$ likewise differ by $o(1)$.

The minus sign in (6) is essential. A squarefree product of three primes below $R$ with every pair product above $R$ has $-A(m)=2$. The sign can reverse in larger ranks. For example, if there are five factors all close to $X^(1/5)$, the coefficient is $-(1-5+10)=-6$. These calculations concern the factor patterns, independently of the shift condition.

The estimate in mean square matters because the coefficients in (6) have no uniform bound. In particular (8) retains the mixed terms of opposite signs in the expansion of the square.
#pagebreak()
= A divisor sum with a squarefree restriction

We prove the following estimate uniformly in real coefficients $abs(lambda_n)<=1$ on (1).
#eq(9)[#smallfrm[$ sum_n lambda_n sum_p mu^2(n p-2) A(n p-2)=O(X/L^22). $]]
The coefficients may be chosen using the values of the inner sums. This uniformity will permit taking absolute values row by row.

Each $m$ arises at most once, because $p<=2N<P^-(n)$ makes $p$ the unique least prime factor of $m+2$ and determines $n$. Expand $mu^2(m)$ by square divisors and stop at $J=floor(L^80)$. The discarded contribution has modulus at most
#eq(10)[$ sum_(m<=2X) tau_0(m)^2 ind_(exists j>J: j^2 divides m)
 ll (X L^15)^(1/2) (X/J)^(1/2), $]
where $tau_0$ is the divisor function. This uses Cauchy's inequality, the fourth divisor moment and the union bound over $j$. One can use $tau_0(m)^4<=tau_16(m)$, the ordered sixteen-fold divisor function, and elementary summation. The bound in (10) is $O(X/L^32)$.

For fixed $j<=J$ and $d<=R$ the two divisibility conditions become a single congruence
#eq(11)[$ n p equiv 2 "mod" "lcm"(d,j^2), quad
 "lcm"(d,j^2)<=R J^2. $]
Only odd $d,j$ occur since $m$ is odd, and both indices can be taken squarefree by their Möbius coefficients. For every fixed $D$ the last upper bound is below $sqrt(X) L^(-D)$ eventually.
#pagebreak()
== Distribution of the product

Use the convolution form of Bombieri–Vinogradov [3, Theorem 0(b), (1.5)]. On a rectangle in the variables $n,p$, with coefficients $lambda_n$ restricted to (1) and the prime indicator respectively, it replaces the congruence count of (11) by
#eq(12)[#smallfrm[$ 1/ph(k) sum_(n,p:gcd(n p,k)=1) lambda_n,
 quad k="lcm"(d,j^2), $]]
with total absolute error over $k<=R J^2$ bounded by $O_A(X L^(-A))$ for every fixed $A$. Both variables have length scales above a fixed power of $X$. The prime coefficient satisfies the normalized Siegel–Walfisz hypothesis on full logarithmic boxes by the prime number theorem in progressions. The other coefficient needs only its square norm. For details of the normalization see [1, p. 54]. At fixed $j,k$, the choices of $d$ number at most $tau_0(j)$, so summation over $j$ costs only a fixed power of $L$.

To make the rectangles precise use the grid of ratio $1+L^(-100)$ in both variables, retaining whole boxes contained in the product range. The end strips contain $O(X L^(-100)+1)$ possible $m$. Uniqueness and the fourth divisor moment as in (10) make their actual contribution $O(X/L^40)$. The principal sum can be evaluated on the retained boxes alone. There are at most a fixed power of $L$ boxes, which the arbitrary saving absorbs.

In (12) drop the coprimality mask. For each fixed $n p$, every prime $l$ dividing it exceeds $Y^(4/35)$, hence exceeds $J$. If $l divides k$ it must divide $d$. Since $ph(k)>=ph(d)$, the total absolute cost per input is at most
#eq(13)[$ ll J sum_(l divides n p) L/l ll J L/Y^(4/35). $]
Here we used $sum_(d<=R) mu^2(d)/ph(d) ll L$ and the bounded rank of $n p$. Even after counting all inputs this is negligible.
#pagebreak()
== Cancellation of the principal coefficient

For each odd squarefree $j<=J$ the coefficient left after removing the mask is
#eq(14)[#smallfrm[$ sum_(d<=R,2∤d) mu(d)/ph("lcm"(d,j^2))
 =1/ph(j^2) sum_(a divides j) mu(a)
 sum_(b<=R/a,gcd(b,2j)=1) mu(b)/ph(b). $]]
In fact $a=gcd(d,j)$ and $b=d/a$. We claim the inner sum is $O_A(L^(-A))$ for every fixed $A$, uniformly in these indices.

To see this, write its summand including the coprimality restriction as the Dirichlet convolution of $mu(b)/b$ with a function $h_j$. With $z$ a formal variable recording the prime exponent, the local power series of $h_j$ is
#eq(15)[$ cases((1-z/(l-1))/(1-z/l) & l ∤ 2j,
 1/(1-z/l)& l divides 2j). $]
The first series has nonconstant absolute mass $O(l^(-7/4))$ on setting $z=l^(1/4)$. Thus
#eq(16)[$ sum_s abs(h_j(s))s^(1/4) ll
 product_(l divides 2j)(1-l^(-3/4))^(-1) ll (2j)^2. $]
For $s<=sqrt(R)$ use the prime number theorem with its classical remainder, in the form $sum_(b<=x) mu(b)/b ll_D log^(-D) x$ for arbitrary $D$, at $x=R/(a s)$. This has logarithm comparable with $L$. For larger $s$ use the harmonic sum and (16), gaining $R^(-1/8)$. This proves the claim on increasing $D$ to absorb the fixed logarithmic powers. Sum (14) with the coefficients $mu(j)$, then use uniqueness to bound the total input mass by $2X$. This proves (9). #fin
#pagebreak()
= Removing the two smallest ranks

The coefficient $A(m)$ is one at primes. At a composite $m$ with a prime divisor $l>U$, the factor $m/l$ is strictly below $R$. Every divisor at most $R$ comes from $m/l$ and every divisor of that cofactor is included. Consequently
#eq(17)[$ A(m)=sum_(d divides m/l) mu(d)=0. $]

At a squarefree semiprime $m=a b$, the two primes cannot both be at most $R$ because $m>X>R^2$. If exactly one is at most $R$ then $A(m)=0$. In the remaining case both are in $(R,U]$ and $A(m)=1$. We show that there are $o(X/L^2)$ such inputs.

Fix the prime $a$. Besides $b$ being prime, $a b+2=n p$ has no prime divisor up to $X^(.01)$ by (1). At each odd prime up to this threshold the forms $b,a b+2$ exclude two distinct classes since $a>R$. A dimension-two upper sieve [4] gives
#eq(18)[$ \#\{b " as above"\} ll X/(a L^2). $]
For example use sieve level $X^(.1)$ and decrease the sifting power by a fixed factor if needed. Rounding costs $X^(.1+o(1))$, negligible compared with the right side uniformly in $a$. By partial summation and the prime number theorem
#eq(19)[$ sum_(R<a<=U,a " prime") 1/a
 ll (1+log(U/R))/L ll L^(-2/3). $]
By uniqueness each surviving product accounts for at most one row and multiplier. Summing (18) proves the required error.
#pagebreak()
== The mean square error

Put $c_n=t_n L^2/(SS N)$. Write $T_n=c_n sum_p mu^2(m)A(m)$, let $E_n$ denote $c_n$ times the number of exceptional semiprimes in the row on page 6, and write $Z'_n=c_n sum_p ind_(m " prime")$. We have
#eq(20)[$ B_n-Z'_n=E_n-T_n. $]
Select $lambda_n=w_n$ times the sign of $T_n$ in (9). It follows that $sum beta_n abs(T_n) ll L^(-20)$. By Hölder on at most $2N$ multipliers per row and uniqueness,
#eq(21)[#smallfrm[$ sum_n beta_n abs(T_n)^4 ll L^8/X sum_(m<=2X) tau_0(m)^4 ll L^23. $]]
Interpolating these two bounds gives $sum beta_n T_n^2 ll L^(-17/3)$.

Equations (18)–(19) give $sum beta_n E_n ll L^(-2/3)$. Also $E_n ll 1$ uniformly. Indeed sieve $p,n p-2$ in the interval $(N,2N]$ through $N^(.01)$. Both values avoid these small primes on the exceptional inputs. At odd sifting primes the excluded classes are distinct since $P^-(n)>2N$. The two-form upper sieve yields $O(N/L^2)$ possible multipliers. This also proves $Z_n ll 1$ independently.

Finally $log p log m=t_n L^2(1+O(1/L))$ on the prime hits, so $Z_n-Z'_n=O(1/L)$ uniformly. The total row mass is bounded [1, (8)]. Equation (20) proves (7). Put $D_n=B_n-Z_n$. Expanding the difference of squares gives
#eq(22)[#smallfrm[$ sum beta_n abs(B_n^2-Z_n^2)
 <=sum beta_n (2 Z_n abs(D_n)+D_n^2)
 ll L^(-2/3). $]]
The prime diagonal is negligible by [1, (10)], with a bound $O(L^2/Y^(4/35))$. This gives (8). #fin
#pagebreak()
= A signed test with only distinct multipliers

Set $b_n(p)=-c_n A(m)$ if (5) holds and zero otherwise, using the ranges on page 1. The diagonal of the replacement has a power saving as well. In fact uniqueness gives
#eq(23)[$ sum_n beta_n sum_p b_n(p)^2
 ll L^4/(X Y^(4/35)) sum_(m<=2X) tau_0(m)^2
 ll L^7/Y^(4/35). $]
Consequently the composite-only ordered count
#eq(24)[$ F_"comp"=sum_n beta_n sum_(p!=r) b_n(p) b_n(r) $]
satisfies $F_"comp"=F+O(L^(-2/3))$. It suffices to prove
#eq(25)[$ liminfd_(X->infinity) F_"comp"<=3.632. $]
Finitely many twins would force the lower limit above $3.6328$ by [1, (11)]. Alternatively $liminfd sum_n beta_n B_n<2.77145$ suffices by [1, (9)] and (7). The signed estimate (25) remains open.

== A first-moment consistency check

The coefficients do not depend on a conjectural density for the translated primes. For instance (7) and [1, (9)] imply
#eq(26)[$ sum_n beta_n B_n+T/calZ>=2.77145-o(1), $]
where $T$ counts twin pairs in the dyad and $calZ=SS X/L^2$. A model assigning zero mean to every signed coefficient merely on grounds of Möbius cancellation is therefore constrained by (26). The cancellation proved on page 5 concerned the full sum including the prime terms. After their removal the mean must be recomputed.
#pagebreak()
== Restrictions on any proposed upper estimate

The bound $U$ in (4) is just above the square root. All the products on the translated side in (6) are squarefree. They can have arbitrarily many factors as the parameter grows, and their small factors have no imposed lower cutoff. An estimate for only the displayed rank-three example on page 2 would omit both positive and negative terms. The row weights in (2) are essential in (7).

The reference $p$ in (6) must still be prime. For each admissible product $m+2$ the factor $p$ is determined. Ignoring this condition would change the distribution of the signed coefficients. Finally (7) applies to row sums. An extra sign depending on $p$ would enter the free prime coefficient in the convolution theorem and would require a new distribution argument.

#heading(level:1,numbering:none)[References]

\[1\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/31-prime-gaps.pdf","One difference per quotient in a four-prime correlation"). Working paper 31, §§1 and 9.

\[2\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/30-prime-factors-draft.pdf","Prime factors and correlations at distance two"). Working paper 30, pp. 131–141.

\[3\] E. Bombieri, J. Friedlander and H. Iwaniec. #refu("https://doi.org/10.1007/BF02399204","Primes in arithmetic progressions to large moduli"). _Acta Mathematica_ 156 (1986), 203–251, Theorem 0(b). See also #refu("https://arxiv.org/abs/1903.01371","Some corrections to an old paper") (2019).

\[4\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57 (2010).