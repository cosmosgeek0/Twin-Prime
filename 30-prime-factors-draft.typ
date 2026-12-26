#set document(title:"Prime factors and correlations at distance two", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:27))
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
#box(width:100%)[Twin Prime Project    ·    Working draft 30 #h(1fr) #counter(page).display()]])
#align(center)[#text(size:20pt,weight:"bold")[Prime factors and correlations at distance two]
#v(.6em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 27 December 2026]]
#v(.6em)
#block(inset:(x:11pt))[#text(size:11.4pt)[*Abstract.* We study the number of prime pairs at distance two by counting the prime factors of their neighbors. A positive projection at denominator five gives an exact test for a single pair. After treating signed divisor sums, we obtain bounds on prime multipliers sharing an integer quotient. For quotients with one or two prime factors, a shortage of twins would force a weighted count of four primes above $3.6328$ in the normalization of (401). The count can be restricted to sparse arithmetic progressions of differences. The upper bound in (404) remains open. This working paper was prepared with OpenAI Codex and has not been independently peer reviewed.]]

= A local projection

Write $ee(t)=exp(2 pi i t)$. Suppose $q>1$ is coprime to six and $(h,q)=1$. Let
#eq(1)[$ calA_q=\{r " mod " q:gcdop((6r+5)(6r+7),q)=1\}. $]
For $alpha=h/q$ define
#eq(2)[$ m(alpha)=max_(abs(u)=1) min_(r in calA_q) Repart(u ee(r alpha)). $]
Here $u$ ranges over complex numbers of modulus one. A positive value supplies a lower bound on the projection of the Fourier sum for every choice of nonnegative real masses on the allowed classes.

*Theorem 1.* The only reduced fractions modulo one in this range with $m(alpha)>0$ are $2/5$ and $3/5$. At both of them
#eq(3)[$ m(alpha)=c=(sqrt(5)-1)/4. $]
At $2/5$ an optimal multiplier is $ee(2/5)$. Consequently, for nonnegative $x_r$ supported on $calA_5$,
#eq(4)[$ abs(sum_r x_r ee(2r/5))>=c sum_r x_r. $]
The constant in (4) is sharp.
#pagebreak()
== Proof of Theorem 1

A positive minimum requires all the points $ee(r alpha)$ to lie in a common open semicircle. If $p^2 divides q$, a fixed allowed residue $r$ can be translated by $j q/p$ for $0<=j<p$ while staying allowed. These points form a regular polygon of mean zero, since $p$ does not divide $h$.

Now take $q$ squarefree and suppose a prime $p>=7$ divides $q$. Fix allowed entries at all other primes. The $p-2$ allowed values at $p$ give distinct vertices of a rotated regular $p$-gon, by the Chinese remainder theorem. An open semicircle holds at most $(p+1)/2$ of the vertices. Since $p-2>(p+1)/2$ for $p>=7$, this is impossible.

It remains to consider $q=5$. The allowed residues are $1,2,4$. For $h=1$ the three cyclic gaps in units of a full circle are $1/5,2/5,2/5$. None exceeds one half. Conjugation treats $h=4$. For $h=2$ rotate by $ee(2/5)$. The three values are
#eq(5)[$ ee(-1/5), quad ee(1/5), quad 1. $]
Their minimum real part is $c$. The average of the first two is $c$, so no rotation can give both of them a larger real part. Equal masses on the first two show sharpness in (4). Conjugation gives $h=3$. #fin

Paper 29 [1, Theorem 29] gives nonvanishing at every primitive frequency of a squarefree admissible modulus for the nonempty integer counts. It uses rationality and all conjugate frequencies. The bound (4) holds for real masses without a Galois argument. The classification concerns uniform projection on the whole allowed set. It makes no assertion that a given mass distribution has zero Fourier sum elsewhere.
#pagebreak()
= A correction on the forbidden classes

Let $X$ be a large integer, $I=(X,2X]$, $L=log X$, and let $I_5$ consist of $n=6i+5$ with $n,n+2 in I$. Write $P$ for the prime indicator and $T=sum_(n in I_5) P(n)P(n+2)$. Define
#eq(6)[$ w(n)=cos((4pi(n+1))/5), quad b=(sqrt(5)+1)/4. $]
This is the real part used in (5), since $6 equiv 1 "mod" 5$. On $n equiv 1,2,4 "mod" 5$ it takes respectively the values $c,c,1$. On $n equiv 0,3 "mod" 5$ its value is $-b$. These last two classes have a multiple of five at one argument.

Fix $0<a<1/2$. Put
#eq(7)[$ G(m)=sum_(d divides m,d<=X^a) mu(d), quad J(m)=ind_(5 divides m), quad C=G-P. $]
Use the following weighted bracket throughout.
#eq(8)[$ [f,g]=sum_(n in I_5) w(n) f(n)g(n+2). $]
Consider
#eq(9)[$ E=[G,G]-[P,G]-[G,P], quad K=[J,C]+[C,J]. $]
These use no products of prime indicators. The first expression can be evaluated by counting multiples with a residue modulo thirty and by counting individual primes in progressions. The second needs only two single-prime counts and sums of divisors.

*Theorem 2.* For all sufficiently large $X$,
#eq(10)[$ K simt b X/(4L), quad lambda=-E/K, quad
 abs(lambda) ll_(a,M) L^(-M) $]
for each fixed $M>0$. With $W=C+lambda J$ one has exactly
#eq(11)[$ c T <= [W,W]=[P,P] <= T. $]
Here $W$ is zero on primes. On both members of any pair in an allowed class one has $W=C$.
#pagebreak()
== Evaluating the correction

For $n equiv 5 "mod" 30$ the weight in $[J,C]$ is $-b$ and $n+2 equiv 7 "mod" 30$. For $n equiv 23 "mod" 30$ the weight in $[C,J]$ is $-b$ and $n+2 equiv 25 "mod" 30$. These are the full supports. In either single class on the free side, summing $G$ gives a main term
#eq(12)[$ X/30 sum_(d<=X^a,gcdop(d,30)=1) mu(d)/d $]
up to $O(X^a+1)$ by counting multiples. The harmonic sum saves every logarithmic power by the prime number theorem for the Möbius function with the finitely many Euler factors removed. The ordinary prime number theorem in progressions modulo thirty gives $X/(8L)$ asymptotically in each class. Subtraction proves the assertion about $K$.

To bound $E$, work separately in each of the five classes of $I_5$ modulo thirty. For the ordinary term the rounding cost is $O(X^(2a))$. In the main term take odd divisors $d,e$ coprime to three on the two sides. They must be mutually coprime. Split off the factor five from each, checking compatibility with the fixed class. For each compatible choice the remaining divisors $d',e'$ are coprime to thirty and the density is $1/(30d'e')$. At fixed $e'$ the sum on the first side reduces up to sign to
#eq(13)[$ sum_(d'<=X^a/h,gcdop(d',30e')=1) mu(d')/d', quad h in \{1,5\}. $]
By [2, (85)] it is $O_(a,M)(tau(30e')^4 L^(-M))$ for arbitrarily large $M$. Summation with the remaining reciprocal weight costs only a logarithmic power. Thus $[G,G] ll_(a,M) X L^(-M)$.
#pagebreak()
For a mixed term, a nonunit prime class modulo thirty contributes nothing. In a unit prime class split off five from the divisor of the opposite input, as before. For every compatible choice the remaining divisor $d'$ gives a reduced class for the prime modulo $30d'$, since the shift is two and $d'$ is coprime to thirty. The progression errors sum to $O_(a,M)(X L^(-M))$ by Bombieri–Vinogradov, since $a<1/2$ is fixed. The harmonic factor after extracting $1/8$ is
#eq(14)[$ sum_(d'<=X^a/h,gcdop(d',30)=1) mu(d')/ph(d'). $]
This again saves arbitrary logarithmic powers by [2, (85)]. This proves $E ll_(a,M) X L^(-M)$ and hence (10).

Because $J$ vanishes at primes here and $J(n)J(n+2)=0$, the exact expansion is
#eq(15)[$ [W,W]=[C,C]+lambda K=E+[P,P]+lambda K=[P,P]. $]
Only allowed residues contribute to $[P,P]$. Equation (6) now proves (11). #fin

== The remaining sign

For $r=0,1,2,3,4$ put $S_r=sum W(n)W(n+2)$ over $n in I_5$ with $n equiv r "mod" 5$. The precise inequality needed on arbitrarily large intervals is
#eq(16)[$ S_4+c(S_1+S_2)> b(S_0+S_3). $]
Here $S_0,S_3$ use the correction, while the other three sums involve the two original divisor weights on composite inputs. If $T=0$, (15) gives equality exactly. Thus obtaining (16) from the class averages only up to $O_M(X L^(-M))$ does not settle the strict sign.

The next calculation checks how the correction enters the difference. It also shows why the sign of the denominator at small scales deserves separate attention.
#pagebreak()
== What the forbidden classes determine

Use $S_r^0$ for the five sums on page 5 with $lambda=0$. Write $U_r$ for the contribution to $E$ from the same starts, with $w$ omitted inside the class. Then
#eq(17)[$ S_r^0=U_r+T_r, $]
where $T_r$ counts twin starts in the class. This follows by expanding the product of the two $C$ values. In particular $S_0^0=U_0$ and $S_3^0=U_3$. On substituting (10), the entire right side of (16) becomes
#eq(18)[$ b(S_0+S_3)=b(U_0+U_3)+E=U_4+c(U_1+U_2). $]
Thus the correction on forbidden classes fixes a comparison value for the other three classes. The strict excess must come from the allowed classes. The local projection prevents destructive interference once that excess exists.

== Exact arithmetic checks

For every $2<=q<=200$ prime to six, sort the allowed points $h r "mod" q$ for each reduced numerator. A gap greater than $q/2$ including the wraparound occurs only at the two fractions in Theorem 1, among 6,186 tests.

For (15) multiply the weights in the five classes by four, representing every number $r+s sqrt(5)$ by the pair of rational coordinates $(r,s)$. On the 900 intervals $(X,X+64]$ with $400<=X<1300$, use divisor cutoff seven. The denominator is zero 206 times. All 694 remaining comparisons agree exactly, 577 positive and 117 zero. The nine dyads $X=2^j$, $8<=j<=16$, with cutoff $X^(1/5)$ all give the correct positive count after weighting. In every nonsingular test $K$ was negative, the opposite of its eventual sign. These tests verify the identity in those cases only.
#pagebreak()
= An interval of prime factors that can be removed

We now estimate the signed counts on actual integer pairs in each of the three allowed classes. This section uses a moving cutoff in place of the fixed power in (7). Let
#eq(19)[$ l=log L, quad D=X^(1/l), quad H=log D, quad
 calB=\{p " prime":sqrt(D)<p<=D^0.9\}. $]
Write $G(m)=sum_(d divides m,d<=D) mu(d)$ and $C=G-P$ for this cutoff. Put $M(m)=1$ if $m$ has a prime factor in $calB$ and zero otherwise. Let $r$ be one of $1,2,4$ and take
#eq(20)[$ I_r'=\{n in I_5:n equiv r "mod" 5\}. $]
Each class fixes a single residue modulo thirty, with both arguments coprime to thirty. Use $[f,g]_r$ for the unweighted sum over $I_r'$. Define $C_+=max(C,0)$ and $C_-=max(-C,0)$.

*Theorem 3.* For each fixed $A>0$ and either orientation,
#eq(21)[$ [C(1-M),C(1-M)]_r=T_r+O_A(X L^(-A)). $]
For the four choices of signs $sigma,tau in \{+,-\}$ put
#eq(22)[$ N_(sigma tau)=[M C_sigma,M C_tau]_r. $]
Every two of these four nonnegative quantities differ by $O_A(X L^(-A))$. Nevertheless each satisfies
#eq(23)[$ N_(sigma tau) gg X H^(8/pi-4). $]
The implied lower constant is independent of $X$. The bound concerns weighted sums.

In particular the four terms in the region with marks on both sides are all larger in order than $X/L^2$. The proof of (23) does not assume a lower bound for any prime pair count. We first show why a mark eliminates the signed contribution even with a condition at the other argument.
#pagebreak()
== A signed estimate with the opposite factors retained

Let $b_D(m)$ be the product of the distinct prime divisors of $m$ through $D$. Let $f(m)=F(b_D(m))$ where $abs(F(b))<=tau(b)^B$ with fixed $B>=0$. The function may depend on $X$. For every fixed $A$ we have
#eq(24)[$ [M G,f]_r ll_(A,B) X L^(-A), quad
 [M G,P]_r ll_A X L^(-A), $]
in absolute value, also in reverse order. On the marked side $M G=M C$.

To prove this, expand $F(b_D(m))$ over divisors of $b_D(m)$ by Möbius inversion. Its coefficients at $s$ have modulus at most $tau(s)^(B+1)$. Similarly write $M$ as a sum over nonunit squarefree divisors $u$ supported on $calB$, with coefficients $-mu(u)$. In both expansions retain only indices at most $X^theta$ for $theta=1/10$.

Here this truncation has arbitrary logarithmic accuracy in the original sums. Indeed an omitted divisor requires $b_D(m)>X^theta$. For $xi=(log l)/(2H)$ a union bound over multiples gives
#eq(25)[#smallfrm[$ 1/X sum_(m in I) ind_(b_D(m)>X^theta)
 <=2 X^(-theta xi) product_(p<=D)(1+p^(-1+xi)). $]]
The logarithm of the product is $O(l+sqrt(l) log l)$. Use Mertens' bound for the unweighted sum and
#eq(26)[$ sum_(p<=D) (p^xi-1)/p
 <=xi exp(xi H) sum_(p<=D) (log p)/p ll sqrt(l) log l. $]
Since $theta xi L=theta l log l/2$, (25) saves every fixed logarithmic power. Both complete and truncated expressions are bounded by fixed powers of divisor functions at the two inputs. Cauchy's inequality and ordinary divisor moments absorb the discarded sets.
#pagebreak()
== Why the interval begins at the square root

In the first sum of (24), after truncation let $u$ be the marked product and $d$ the divisor in $G$. Let $s$ be the label divisor on the opposite side. All three indices must be prime to thirty. For $q=lcm(u,d)$, compatibility requires $gcdop(q,s)=1$ and then the density is $1/(30 q s)$. The total rounding cost is at most
#eq(27)[$ X^(2theta+o(1)) $]
since $D=X^(o(1))$. Fix $u,s$ coprime. Write $h=gcdop(d,u)$ and $d=h j$. On the nonzero support $q=u j$ and $gcdop(j,30u s)=1$. As every prime of $u$ exceeds $sqrt(D)$, the divisor $h<=D$ is either one or a single prime at most $D^0.9$. Thus
#eq(28)[$ D/h>=D^0.1. $]
After removing $1/(30 u s)$, the sum on $d$ becomes
#eq(29)[#smallfrm[$ sum_(h divides u,h<=D) mu(h)
 sum_(j<=D/h,gcdop(j,30u s)=1) mu(j)/j. $]]
The longer harmonic sum in each term saves arbitrary logarithmic powers with a fixed divisor loss in $30u s$. We give the uniformity argument below. Summing the remaining reciprocal factors and the divisor powers now proves the first estimate of (24).

In the prime comparison, $s$ is absent. The target residue modulo $30 q$ is reduced since the fixed class at thirty is a unit on that side and the remaining residue is two or minus two. A modulus has at most $tau(q)^2$ choices of $u,d$. Since $q<=X^theta D$, the interval form of Bombieri–Vinogradov with fixed divisor weights [2, (103)] applies. In the main term extract $1/(8 ph(u))$ together with the interval prime count. The inner weight in (29) becomes $1/ph(j)$ with $s=1$. Equation (28) is unchanged.
#pagebreak()
== Uniformity at the moving endpoint

For $w(j)=1/j$ or $1/ph(j)$ and any fixed $A>0$,
#eq(30)[#smallfrm[$ sum_(j<=V,gcdop(j,b)=1) mu(j)w(j) ll_A tau(b)^4 L^(-A)
 quad (D^0.1<=V<=D, 30 divides b). $]]
Use [2, (83)–(85)] with base scale $D$ and lower exponent $0.1$. The auxiliary integer can exceed a fixed power of $D$ here, but only its local factors are used. In detail, divide the Dirichlet series in the summation variable by $1/zeta(1+s)$. Its quotient has absolutely summable coefficients with weight $m^(1/4)$ and norm $O(tau(b)^4)$ by the Euler factors in [2, (84)]. Primes dividing $b$ cost at most $(1-p^(-3/4))^(-1)$ each. At all other primes the cost is $1+O(p^(-7/4))$ or one. For quotient indices $m<=sqrt(V)$ the inner harmonic Möbius sum ends at $V/m>=D^0.05$. Use the prime number theorem for the Möbius function and $H=L/l$. For larger indices use the power weight and a trivial logarithmic estimate. This proves (30), completing (24).

== Deductions for the signs

The proof of (17) with this $G$ gives $[C,C]_r=T_r+O_A(X L^(-A))$. Indeed the harmonic estimates on pages 4–5 apply by (30), and the divisor lengths are now subpowers. In (24) one may take the other argument to be $C$ by subtracting the prime term from $G$, or to be $M G$. Expansion of both factors in (21) proves that formula.

On the marked population take $f=M C_+$ or $M C_-$. Both depend only on $b_D$ because a mark forces compositeness. Equation (24) bounds each difference $N_(+tau)-N_(-tau)$, and in the reverse direction bounds $N_(sigma+)-N_(sigma-)$. This proves the assertion on differences in Theorem 3.
#pagebreak()
= A lower bound inside the discarded region

To prove (23) prescribe the whole part through $D$ at each argument. We use disjoint prime ranges for three portions of the factorization. In this section $s$ is squarefree, has at least two prime factors, and satisfies
#eq(31)[$ s<=D^0.02, quad p divides s ==> 5<p<=D^0.001. $]
Choose two additional primes $u,v$ satisfying
#eq(32)[$ D^0.12<u<=D^0.15, quad D/(s u)<=v<=D/u. $]
The range for $v$ is inside $[D^0.83,D^0.88]$, hence $v$ is a mark. The chosen part $a=s u v$ is at most $D^1.02$. For an integer whose full part through $D$ equals $a$, put $t=log(D/(u v))$. The value of $G$ there is
#eq(33)[$ G=sum_(d divides s,log d<=t) mu(d) = B_s(t), quad 0<=t<=log s. $]
Indeed the divisors without $v$ give zero in total since $s u<D$. Among the divisors with $v$ but without $u$ the sum vanishes because $D/v>=u>s$. Those containing both primes give (33).

There are two useful integrals of this step function. First
#eq(34)[$ integral_0^(log s) B_s(t) dt t=sum_(d divides s) mu(d) log(s/d)=0 $]
since $s$ has at least two different prime factors. Second, integrating against $exp(-i t)$ gives
#eq(35)[#smallfrm[$ abs(integral_0^(log s) B_s(t) exp(-i t) dt t)
 =product_(p divides s) abs(1-exp(-i log p)) = F(s). $]]
The term at the upper endpoint vanishes after summing the Möbius coefficients. Thus both the positive and negative parts of $B_s$ have integral at least $F(s)/2$.
#pagebreak()
== Prime summation on the marked interval

Write $B_(s,+)=(B_s)_+$ and $B_(s,-)=(-B_s)_+$. For either sign and fixed $s,u$,
#eq(36)[#smallfrm[$ sum_v B_(s,sigma)(log(D/(u v)))/v
 =integral_0^(log s) B_(s,sigma)(t)/(H-log u-t) dt t
 + O_A(tau(s)^2 L^(-A)). $]]
Here and below the primes in (32) are understood. The sum splits into at most $tau(s)+1$ constant intervals and has height at most $tau(s)$. On every one of those intervals prime reciprocal summation has absolute error smaller than every inverse power of $L$ by the prime number theorem with classical error, since the lower endpoint exceeds $D^0.8$. This is an absolute estimate even when an interval between jumps is short. Consequently the sum is bounded below by $F(s)/(2H)$ less the error in (36).

At the other position use $s',u',v'$ with the same restrictions and require $gcdop(s,s')=1$. The restrictions $u!=u'$ and $v!=v'$ suffice for coprimality of the two prescribed parts. The sums of $1/u$ and $1/u'$ have common positive limit $log(0.15/0.12)$. For fixed $s,s'$ the excluded diagonals cost at most
#eq(37)[$ O(tau(s) tau(s') D^(-0.12)) $]
in the double weighted prime sum, by bounding the heights and summing reciprocal squares at the common prime. The remaining reciprocal sums over each prime slot are bounded.

It follows that the sum over (32) and its primed copy, with signs $sigma,tau$, of the product of the two sign weights divided by $u v u' v'$ is at least
#eq(38)[$ c_0 F(s) F(s')/H^2 - O_A(tau(s)^3 tau(s')^3 L^(-A)) $]
for an absolute $c_0>0$. This follows by multiplying the nonnegative integrals in (36), bounding the separate errors using the same height bounds and subtracting (37).
#pagebreak()
== The size of the two short parts

We show that
#eq(39)[$ sum_(s,s',"as in (31)",gcdop(s,s')=1)
 (F(s)F(s'))/(s s') gg H^(8/pi). $]
Put $Y=D^0.001$. By partial summation from the prime number theorem,
#eq(40)[$ sum_(5<p<=Y) abs(1-exp(-i log p))/p = 4/pi log log Y+O(1). $]
Indeed after the change of variable $t=log p$ the integral is that of $2abs(sin(t/2))/t$. The periodic numerator has mean $4/pi$ and the difference from its mean has a bounded primitive. The error in prime summation is bounded by integrating the classical error against the derivative of the reciprocal weight, using the bounded derivative of the numerator away from its corners.

Before imposing the restrictions on size and on the number of factors, the sum on the left of (39) equals
#eq(41)[$ product_(5<p<=Y) (1+2F(p)/p) asymp H^(8/pi). $]
Normalize its terms to probability one. The three choices for each prime are absence and membership of one of the two short parts. For the first part,
#eq(42)[$ EE log s<=2 sum_(p<=Y) (log p)/p=0.002H+O(1). $]
The same holds for the second part. By Markov's inequality, losing either size bound costs at most $0.2+o(1)$ of the probability. The number of factors in the first part is a sum of independent indicators of means $F(p)/(p+2F(p))$. Their sum tends to infinity by (40) and their variance is at most their total mean. Thus the condition of at least two factors costs $o(1)$ by Chebyshev's inequality, and likewise on the second side. This proves (39).

The error in (38) summed with weights $1/(s s')$ is negligible to arbitrary logarithmic precision by divisor moments. In particular the two short parts and their prime slots already supply a reciprocal weight $gg H^(8/pi-2)$ for each sign choice.
#pagebreak()
== Imposing the displacement two

For the coprime $a=s u v$ and $a'=s' u' v'$ above, prescribe $a divides n$, $a' divides n+2$ with $n in I_r'$. The three congruences give one class modulo $30a a'$. In its integer parameter, keep only the values on which
#eq(43)[$ P^-((n/a)((n+2)/a'))>D. $]
The classes modulo thirty have already excluded two, three and five. Each other prime $p<=D$ removes two classes unless $p divides a a'$, when it removes one. Indeed if $p divides a$, the other argument is congruent to two and the quotient on the first side has step coprime to $p$. The other case is the same.

Uniformly in these choices, the number of remaining starts is
#eq(44)[$ gg X/(a a' H^2). $]
For details, use the prime blocks (310) of [1] with upper endpoint $D$ and the lower weight (312) of that paper. The independent probabilities are now one or two divided by $p$. Each block has bounded sum of probabilities and avoidance probability bounded below by a fixed positive constant. As on page 96 of [1], a sufficiently large fixed starting order gives at least half the product of avoidance probabilities. This product is at least $product_(5<p<=D)(1-2/p) gg H^(-2)$. The sum of the rounding errors is at most the sum of $2^(omega(d))$ through $D^C$ for fixed $C$, which is $X^(o(1))$. Since $a a'<=D^2.04$, this proves (44).

Every retained input has exactly the prescribed part through $D$, and each such part recovers its three portions uniquely from their prime ranges. Thus no row is duplicated. Use (33), multiply by the bound (44) and sum with (38)–(39). Each of the four weighted sums is
#eq(45)[$ gg X H^(-2) H^(8/pi-2)=X H^(8/pi-4). $]
This proves (23) and finishes Theorem 3. #fin
#pagebreak()
= Extending the removal to a thinner boundary

The choice of $0.9$ in (19) simplifies the argument about the harmonic endpoint. It is possible to extend the band to
#eq(46)[$ calB'= \{p " prime": sqrt(D)<p<=D exp(-l^4)\}. $]
Write $M'$ for the corresponding indicator.

*Corollary 4.* Statements (21)–(24) hold also with $M'$ in place of $M$.

*Proof.* For large $X$ the band contains the marked prime used in (32), since $l^4=o(H)$. The reciprocal sum in (40) and the lower-bound sieve require no change. In (28) we now have $D/h>=exp(l^4)$. In (30), for this enlarged range of $V$, use the classical prime number theorem error for the Möbius function. At an endpoint $Y>=sqrt(V)$ it gives
#eq(47)[$ abs(sum_(n<=Y) mu(n)/n) ll exp(-c_1 sqrt(log Y))
 ll exp(-c_2 l^2) $]
for absolute positive constants $c_1,c_2$. This still saves every fixed power of $L$, since $L=exp(l)$. The tail of the quotient coefficients costs at most a divisor power times $V^(-1/8)$ up to a logarithmic factor, which is also sufficient. No change is needed in the size truncation or the multiplicity bound. #fin

There is a precise reason to keep the upper edge away from $D$. For $D/2<p<=D$, fixing $h=p$ in (29) leaves just the term $j=1$. Thus the proof of (24) cannot be extended term by term to every prime in that last interval. Likewise, simply adjoining smaller primes can allow a product of two selected primes to lie in $(D/2,D]$.
#pagebreak()
== The size and sign of the remaining comparison

Let $A_r=[C(1-M'),C(1-M')]_r$. Use (21) in each of the three allowed classes. For every fixed $B>0$ this gives
#eq(48)[$ A_4+c(A_1+A_2)=T_4+c(T_1+T_2)+O_B(X L^(-B)). $]
For some fixed $J>2$ it therefore suffices to show
#eq(49)[$ A_4+c(A_1+A_2)>=X L^(-J) $]
on unboundedly many intervals. This test asks for a quantitative lower bound. The earlier comparison (16) uses no error in the final identity and still permits a single pair. In particular (48) does not justify omitting the error at that precision.

By (23) the product of the two sign weights on the marked part has a total absolute mass larger than $X/L^2$ by a factor of order at least
#eq(50)[$ L^2 H^(8/pi-4)=L^(8/pi-2) l^(4-8/pi). $]
The marked part can be removed without estimating one large sign contribution against another to that relative precision. No assertion of the same cancellation has been made for the part with neither mark.

== Finite check

With $X=2^22$ and a trial divisor cutoff $D=512$, use exactly the prime interval in (19) and both marks as in (22). The entries are integer weights, with the classes specified modulo thirty.
#align(center)[#text(size:11.8pt)[#table(columns:5,align:right,stroke:none,inset:(x:9pt,y:4pt),
table.hline(),[Class],[$N_(+ +)$],[$N_(+ -)$],[$N_(- +)$],[$N_(- -)$],table.hline(),
[11],[2],[146],[172],[7,782],
[17],[1],[166],[165],[7,805],
[29],[1],[185],[189],[7,847],table.hline())]]
The trial cutoff differs from the moving one. The large finite discrepancies show why these data cannot be used as evidence of effective sign balance. The verification also compares the divisor weights at the marked positions with direct enumeration of squarefree divisors.
#pagebreak()
= Large contributions in the remaining sum

The removal (46) does not make the negative terms small in absolute value. In fact the lower construction can be moved below any fixed positive power of $D$.

*Theorem 5.* Fix $0<beta<=1/2$. In (22) replace $M$ on both sides by the indicator $R_beta$ that no prime factor of the argument lies in $(D^beta,D]$. Then for all four choices of signs,
#eq(51)[$ [R_beta C_sigma,R_beta C_tau]_r gg_beta X H^(8/pi-4). $]
In particular these terms all survive the removal in (48).

*Proof.* Choose a fixed $k>=3$ so large that, with $rho=1/(10k^2)$,
#eq(52)[$ 1/k+3(k-1)rho<beta. $]
In (31) replace $0.02$ by $rho$ and $0.001$ by $rho/20$. The proof of (39) still gives a lower bound of the same order, with a constant depending on $k$. Replace the single prime $u$ by a product $U$ of $k-1$ primes, one in each of $k-1$ fixed disjoint exponent intervals of positive lengths inside $(1/k-3rho,1/k-2rho)$. Exponents here use base $D$. Use
#eq(53)[$ D/(s U)<=v<=D/U. $]
The exponent of $v$ is between $1/k+(2k-3)rho$ and $1/k+3(k-1)rho$. Thus every selected prime lies below $D^beta$ and all the slots can be recovered from the factorization.

The product $s U v$ is at most $D^(1+rho)$. Omitting any of the $k$ large factors leaves a product strictly below $D$, because $1/k-3rho>rho$. For every proper subset of the $k$ factors the sum on divisors of $s$ therefore vanishes. Only the complete subset remains, giving $(-1)^k B_s(log(D/(U v)))$.
#pagebreak()
The two integral bounds (34)–(35) hold for either sign of this profile. The proof of (36) applies since $v$ has fixed positive exponent and the product of reciprocal sums over the other $k-1$ prime slots tends to a positive constant. In the two copies, coincident primes between corresponding slots cost a fixed power of $D$ in savings by the reciprocal-square bound in (37). Require the two prescribed parts to be coprime and impose (43) again. As their product is at most $D^(2+2rho)$, the proof of (44) is unchanged. Multiplication of the same three lower bounds proves (51). #fin

== Precision required in an absolute comparison

For example let $N_+$ and $N_-$ be the total magnitudes of the positive and negative terms on the left of (48). These include the coefficients $1,c,c$ of the three allowed classes. For every fixed $beta$ as above both quantities exceed a fixed positive multiple of the bound in (51). Since the upper sieve gives $T ll X/L^2$, equation (48) gives unconditionally
#eq(54)[$ abs(N_+-N_-)/(N_++N_-) ll H^(4-8/pi)/L^2. $]
The right side tends to zero. This holds regardless of whether the conjecture is true. The same bound need not hold after restricting the signed difference itself to $R_beta$.

In particular the marked region contains substantial contributions, but after its removal a further argument must compare the signs within the surviving population. The lower bound on each sign does not give a lower bound for the difference. The construction does not claim uniformity when $beta$ decreases with $X$.
#pagebreak()
= How much of the divisor sum can be predicted?

In (29) the troublesome products are close to $D$. We first measure their contribution to the mean square of a conditional average. We then study the signed sum itself, for which a different cutoff is possible.

Continue to use (19)–(20). Choose a start uniformly from $I_r'$ and let $m,m'$ denote its two entries in either order. Write $b_z$ for the product of distinct prime factors through $z$. For
#eq(55)[$ 1<=u<=C_0 l/(log l), quad y=D^(1/u), $]
with $C_0>0$ fixed, consider two sets of observations
#eq(56)[$ calF_0=(b_y(m)), quad
 calF_1=(b_y(m), b_D(m'), P(m')). $]
All expectations below use uniform counting on these actual rows unless a model is specified. Put
#eq(57)[$ Q_i=EE (EE(G(m) | calF_i))^2 quad (i=0,1). $]
This is the squared supremum of $abs(EE G(m) f)$ over functions of the observations with $EE f^2<=1$. We use real functions.

Let $rho$ be the Dickman function, equal to one on $[0,1]$, zero on the negative half-line, and satisfying $u rho'(u)=-rho(u-1)$ for $u>1$.

*Theorem 6.* There is a finite positive constant $K_0$ independent of the class and orientation such that, uniformly in (55),
#eq(58)[$ Q_0=(K_0+o(1))rho(u), quad
 0<=Q_1-Q_0 ll_A L^(-A) $]
for every fixed $A>0$. In particular for $u=c_0 l/log l$ with fixed $c_0>0$ the best correlation in (57), before squaring, is $L^(-c_0/2+o(1))$.

The target here is $G$. Replacing it by $C$ introduces a separate prime term which the observations in (56) do not determine.
#pagebreak()
== Comparison with independent choices at each prime

For $5<p<=D$ take independent choices across primes. The indicators $X_p,Y_p$ of divisibility at $m,m'$ have probabilities
#eq(59)[$ (1,0): 1/p, quad (0,1): 1/p, quad
 (0,0): 1-2/p. $]
Write $V_z=product_(5<p<=z)(1-1/p)$ and put
#eq(60)[$ N=X/30, quad a=(pi(2X)-pi(X))/(8 N). $]
In this model place a prime flag on the second entry only when all $Y_p=0$, with conditional probability $a/V_D$ using independent randomness. This is less than one for large $X$ by Mertens' theorem. Write $EE_*$ for model expectation.

The joint laws of $(b_D(m),b_D(m'),P(m'))$ in counting and in the model differ in total variation by $O_A(L^(-A))$. To see this, test against any function bounded by one. First ignore the flag. Invert the function on the two divisor lists as in (25), keeping indices $s,t<=X^(1/10)$. The coefficients are at most $tau(s) tau(t)$. Both tails save every logarithmic power in counting and in the model. For the latter use (25) by summing probabilities of specified divisibilities and use $EE_* tau(b_D)^j ll_j L^(2^j)$ for fixed $j$. Each compatible divisor pair has model probability $1/(s t)$ and contributes $N/(s t)+O(1)$ rows. Incompatible pairs vanish.

For the correction at flag one, the opposite list is empty. Conditional on this flag, the $X_p$ are independent with probabilities $1/(p-1)$. The model probability for $s$ together with the flag is $a/ph(s)$. The corresponding count uses a reduced class modulo $30s$ as on page 9. The same truncation and divisor-weighted Bombieri–Vinogradov give the assertion, since $ph(30s)=8ph(s)$. At most two endpoint primes are lost. Normalizing by $abs(I_r')=N+O(1)$ has negligible cost.
#pagebreak()
== Passing a conditional square through the comparison

The conditional averages can be large on rare cells. For either law, with $Z=G(m)$, the identity
#eq(61)[$ EE(EE(Z | calF_i))^2
 =sup_f EE(2Z f-f^2) $]
follows by completing the square over functions of $calF_i$. In either law $EE abs(Z)^4 ll L^B$ for an absolute $B$, by the divisor moments. Restricting to $abs(f)<=L^J$ costs $O(L^(B-2J))$ by clipping the conditional mean and using Jensen's inequality. For such functions clipping $Z$ at the same height costs the same order in (61). Apply the comparison on page 20 to the bounded expression and choose $J$ sufficiently large. Both conditional squares agree with their model values within $O_A(L^(-A))$.

In the model write
#eq(62)[$ Z_p=(p X_p-1)/sqrt(p-1), quad
 Z_s=product_(p divides s) Z_p, quad
 J_b(t)=sum_(j<=t,gcdop(j,b)=1) mu(j)/j. $]
Indices $s$ below are squarefree and coprime to thirty. The $Z_s$ are orthonormal, including $Z_1=1$. Expanding the divisibility indicators in $G$ gives
#eq(63)[$ G=sum_(s<=D) a_s Z_s, quad
 a_s=mu(s) sqrt(ph(s))/s J_(30s)(D/s). $]
Indeed for each $d$ the coefficient at $s divides d$ in its indicator is $sqrt(ph(s))/d$. Sum first over $d=s j$.

Projection on $calF_0$ keeps exactly the indices supported on primes through $y$. For $calF_1$, each additional factor $Z_p$ at $p>y$ is replaced by $-Z'_p/(p-1)$, where $Z'_p$ uses $Y_p$. This follows by conditioning (59) on $Y_p$. The independent flag randomization has no further effect.
#pagebreak()
== The contribution of products near the boundary

The projected products for distinct $s$ are still orthogonal. If $s_2$ is the part of $s$ supported on primes above $y$, the square multiplier for $calF_1$ is $1/ph(s_2)^2$. Thus the difference of the two model squares is at most $(y-1)^(-2) EE_* G^2$. This proves the difference estimate in (58). It remains to evaluate
#eq(64)[$ sum_(s<=D,P^+(s)<=y) mu(s)^2 ph(s)/s^2
 ind_(gcdop(s,30)=1) J_(30s)(D/s)^2, $]
now allowing all positive integers and taking $P^+(1)=1$.

Write $B(s)=product_(p divides 30s)(1-p^(-3/4))^(-1)$. Absolute constants $c_1,C_1>0$ give
#eq(65)[$ abs(J_(30s)(exp(t)))<=C_1 B(s) exp(-c_1 sqrt(t))
 quad (t>=0). $]
Use the convolution on page 10 with quotient supported on the primes of $30s$. Its weighted norm is exactly $B(s)$. Split at $exp(t/2)$, using the classical Möbius estimate for the shorter quotient indices and the weighted tail bound for the rest.

We use the smooth integer estimate of de Bruijn in the range given in [3, (1.8)–(1.9)]. Uniformly for $0<=h<=2l^4$,
#eq(66)[$ \#\{s<=D exp(-h):P^+(s)<=y\}
 =(1+o(1)) D exp(-h) rho(u). $]
Indeed $u$ is much smaller than $(log y)^(1/2)$, and a smoothness limit above the counting endpoint is harmless. Also $abs((log rho)'(t))<=4t$ for $t>1$. To see this use $t rho(t)=integral_(t-1)^t rho(v) dt v$ to move backwards by one half twice, bounding each ratio by $2t$ or one. Hence replacing $u-h/log y$ by $u$ has relative error $o(1)$. In this range $rho(u)>=L^(-C_0-o(1))$ by [3, (1.6)].
#pagebreak()
== Local densities in the square

For $D exp(-l^4)<=z<=D$ we have
#eq(67)[$ sum_(s<=z,P^+(s)<=y) B(s)^2 ll z rho(u). $]
Expand $B(s)^2/B(1)^2=sum_(d divides s) b(d)$ with nonnegative squarefree coefficients, $b(p)=O(p^(-3/4))$ for $p>5$ and zero otherwise. For $d<=exp(l^2)$, (66) bounds the number of smooth multiples by $O(z rho(u)/d)$. Larger divisors cost $O(z exp(-l^2/4))$, since $sum b(d)/d^(3/4)$ converges. Without smoothness the same expansion gives $O(z)$ for every $z$.

Consequently the portion of (64) with $log(D/s)>T$ for fixed $T>=1$ is at most
#eq(68)[$ O(rho(u) sum_(j>=floor(T)) exp(-c_2 sqrt(j)))+o(rho(u)). $]
Use unit intervals in the logarithm, applying (67) up to $l^4$ and the unrestricted bound thereafter in (65).

For fixed $t>=0$ define the ordinary mean
#eq(69)[$ k(t)=lim_(z->infinity) 1/z sum_(s<=z)
 mu(s)^2 ind_(gcdop(s,30)=1) ph(s)/s J_(30s)(exp(t))^2. $]
For bounded $t$ the $J$ factor tests only finitely many primes. Truncate the squarefree and totient factors to primes at most $R>max(30,exp(t))$. The resulting expression is periodic and has the same limiting mean on smooth integers through $z=D exp(-h)$ for fixed $h>=0$. Indeed it is a finite linear combination of divisibility indicators, and (66) gives relative frequency $1/d+o(1)$ for each fixed divisor $d$.
#pagebreak()
== The limiting constant

For $0<=t<=T$ the truncation error in the weight of (69) is bounded by a constant depending on $T$ times
#eq(70)[$ sum_(p>R) (ind_(p^2 divides s)+ind_(p divides s)/p). $]
In either mean this costs $O_T(sum_(p>R) p^(-2))+o(1)$. For the smooth mean use (66) for $p<=exp(l^2/2)$ and ordinary counts of multiples above that limit, dividing by $rho(u)$ in the latter bound. This proves existence in (69) and equality of the limiting means.

Over $0<=log(D/s)<=T$ there are only finitely many intervals between jumps of $J$. On each the weight in (69) is fixed as a function of $s$. By (66) and partial summation against $1/s$, its contribution to (64), divided by $rho(u)$, tends to the length of the interval times this mean. Endpoints of individual intervals cost $o(1)$ after division. Now (68) proves (58) with
#eq(71)[$ K_0=integral_0^infinity k(t) dt t. $]
This constant is positive. On $0<=t<log 7$ the harmonic sum is one. The density from the remaining factors is
#eq(72)[$ 8/30 product_(p>5) (1-2/p^2 +1/p^3)>0, $]
by separating valuation zero and valuation one at each prime. The tail bound proves finiteness. Finally [3, (1.6)] gives the stated power of $L$ in the example after (58). #fin

This calculation distinguishes two questions. The opposite prime flag adds negligible predictive power for $G$ at every cutoff in (55). But even perfect knowledge of the prediction error for $G$ leaves the effect of subtracting $P$ in $C$. We next calculate that effect on a specific set of rows.
#pagebreak()
= A second removal and the sign of its error

Let $R(y,m)=ind_(b_y(m)=1)$ and write
#eq(73)[$ U_u(m)=R(y,m) G(m), quad W_u(m)=U_u(m)-P(m)=R(y,m) C(m). $]
Here $y$ and $u$ are related by (55). Define
#eq(74)[$ S=product_(p>5)(1-1/(p-1)^2), quad
 g(u)=30/8 exp(-gamma) (u rho(u))/H. $]
The class density is already in $N$. In particular $S$ omits the primes two, three and five.

*Theorem 7.* Uniformly for $u,v$ in (55) and every fixed $A>0$,
#eq(75)[#smallfrm[$ [W_u,W_v]_r=T_r+N S ((g(u)-a)(g(v)-a)-a^2)
 +O_A(X L^(-A)). $]]
There is a unique $u_*>1$ in this range satisfying
#eq(76)[$ g(u_*)=2a, quad u_* simt (log l)/(log log l). $]
For $y_*=D^(1/u_*)$, deleting every start on which either number has a prime divisor at most $y_*$ gives
#eq(77)[$ [W_(u_*),W_(u_*)]_r=T_r+O_A(X L^(-A)). $]
Here the deletion is from the original sum $[C,C]_r$. We do not impose (46) at the same time.

On this smaller population the entire absolute sum lies between
#eq(78)[$ X l^2/L^2 ll [abs(W_(u_*)),abs(W_(u_*))]_r
 ll X l^2 u_*^4/L^2. $]
Each of the four choices of signs has the same lower bound. In contrast, (51) on the population in (48) gives a larger lower bound than the upper bound in (78) by a factor tending to infinity.
#pagebreak()
== An alternating integral with a moving upper bound

First work at one input of the model on page 20. Independence and the divisor formula give
#eq(79)[$ EE_* U_u=V_y sum_(d<=D,P^-(d)>y) mu(d)/d. $]
The integer one is included. With $t=log p/log y$ a prime in $(y,D]$ carries weight $1/p$. On any interval inside $[1,u]$ the resulting measure differs in mass from $dt t/t$ by $O(exp(-c_3 sqrt(log y)))$, by the prime number theorem with classical error, allowing a change of constant.

Set $I_0(u)=1$ for $u>=0$. For $j>=1$ define
#eq(80)[$ I_j(u)=1/(j!) integral_(t_i>=1,sum t_i<=u)
 product_(i=1)^j (dt t_i)/t_i. $]
Use ordered tuples divided by $j!$. Allowing repeated primes costs at most $O(u/y)$ after summing over all lengths, by a union bound on two positions and exponentiating the remaining reciprocal sum. Replace the measures one variable at a time. At fixed remaining variables the last condition cuts out an interval. Thus the aggregate replacement error is at most
#eq(81)[$ exp(-c_3 sqrt(log y)) sum_(j>=1)
 (j (log u+O(1))^(j-1))/(j!) ll_A L^(-A). $]
Consequently the sum in (79) is $sum_j (-1)^j I_j(u)$ to this precision.

For $u>1$ we have $u I'_j(u)=I_(j-1)(u-1)$ for $j>=1$ away from breakpoints. On the boundary insert $u=sum t_i$, cancel one denominator at a time and use symmetry. The sum therefore solves the Dickman delay equation, with initial value one. The prime number theorem also gives $V_y=(30/8)exp(-gamma)/log y+O_A(L^(-A))$. We obtain
#eq(82)[$ EE_* U_u=g(u)+O_A(L^(-A)). $]
#pagebreak()
== Separating the two positions

For parameters $u,v$ put $z=D^(1/v)$ and $w=min(y,z)$. At every prime through $w$ above five the two roughness conditions have probability $1-2/p$. Relative to independence the product of these factors gives
#eq(83)[$ product_(5<p<=w) (1-2/p)/(1-1/p)^2 =S+O(1/w). $]
Above $w$, replacing the local choices by independent indicators with the same individual probabilities changes the joint law by $O(sum_(p>w) p^(-2))=O(1/w)$ in total variation. Fourth moments of the divisor bounds cost at most a fixed power of $L$ in both laws. Thus the expectation of the product changes by less than any fixed inverse logarithmic power by Cauchy's inequality on the exceptional part of a coupling.

Use the joint comparison on page 20, with clipping as on page 21 to handle divisor weights. This yields
#eq(84)[$ [U_u,U_v]_r=N S g(u)g(v)+O_A(X L^(-A)). $]
For a prime at the other position, the flag has mean $a$. Conditional on the flag, avoidance through $y$ gives the relative factor (83) with $w=y$. Beyond $y$, the differences $1/(p-1)-1/p$ are summable with tail $O(1/y)$. Hence in both orientations
#eq(85)[$ [U_u,P]_r=N S a g(u)+O_A(X L^(-A)). $]
Expansion with the exact term $[P,P]_r=T_r$ proves (75).

The derivative of $u rho(u)$ for $u>1$ is $rho(u)-rho(u-1)<0$. At one the ratio $g(1)/a$ is asymptotic to $exp(-gamma) l$, and at the upper endpoint in (55) it tends to zero. This proves existence and uniqueness in (76). By [3, (1.6)] the equation gives $u_* log u_* simt log l$, proving the asymptotic. Substitution now gives (77).
#pagebreak()
== Absolute weights after the second removal

On every row $abs(W_u)<=R(y,m) tau(b_D(m))$. In the model
#eq(86)[$ EE_* R(y,m) tau(b_D(m))=
 V_y product_(y<p<=D) (1+1/p) ll u^2/H. $]
The product bound follows from reciprocal prime summation. Apply (83) and the argument of (84) to these majorants. This gives the upper bound in (78).

For the lower bound choose one of the following two events independently as a requirement at each position. In the first event $b_D=1$. In the second, $b_D$ consists of precisely two primes from $(sqrt(D),D]$. Their respective single-position probabilities are
#eq(87)[$ V_D, quad V_D sum_(sqrt(D)<p<q<=D) 1/((p-1)(q-1))
 simt V_D (log 2)^2/2, $]
where the asymptotic applies to the second probability. In either event roughness through $y_*$ holds for large $X$. The two values of $G$ are one and minus one respectively, because the product of the selected primes exceeds $D$.

In each of the four combinations the row count is asymptotic to $N S$ times the product of the individual probabilities by the comparison on page 20 and (83), using $w=sqrt(D)$. The single prime counts to delete when $b_D=1$ are each $O(N a V_D)$ by the conditional flag law, since the opposite event has conditional probability $O(V_D)$. This is $o(N V_D^2)$. On the rest $W_(u_*)=G$ at both positions. This proves all four lower bounds and finishes Theorem 7. #fin

The four sign contributions in the proof are genuine counts of composite pairs. Their relatively small total compared with (51) relies on changing the deletion. The new set includes the two-prime configurations just used, many of which carry a mark in (46).
#pagebreak()
= The comparison at the new cutoff

Write $Z_r(u)=[W_u,W_u]_r$ and $Z(u)=Z_4(u)+c(Z_1(u)+Z_2(u))$. For any fixed $J>2$, a sufficient test on unboundedly many dyads is
#eq(88)[$ Z(u_*)>=X L^(-J). $]
By (77) the error can be taken smaller than half this bound. Thus each successful dyad contains a pair. The signed sum involves only composite entries, and (76) uses an ordinary prime count. To obtain (88) by comparing the two signs it suffices to prove a relative excess of order $L^(2-J)/l^2$ with a sufficiently large constant by (78).

There is a check on how the cutoff can be used. For any fixed $b_0>0$, choose $u(b_0)$ by $g(u(b_0))=b_0 a$. Equation (75) gives
#eq(89)[$ Z_r(u(b_0))=T_r+N S a^2 b_0(b_0-2)
 +O_A(X L^(-A)). $]
Moving $b_0$ above two forces a positive signed sum regardless of the unknown twin contribution. At one, the sum is $T_r-N S a^2$ to the same precision. Subtracting values at different cutoffs cancels $T_r$. In particular a positive value just before the calibrated deletion need not imply (88).

== Which observation needs arithmetic information?

On $I_r'$ let $calH=(b_y(m),b_D(m'))$ and $calJ=(calH,P(m'))$. For a function $F$ of the row put
#eq(90)[$ Delta(F)=sum_"rows" (EE(F | calJ)-EE(F | calH))^2. $]
By the conditional square identity and the proof of Theorem 6,
#eq(91)[$ Delta(G(m)) ll_A X L^(-A). $]
Indeed the intermediate observations contain $calF_0$ and are contained in $calF_1$. For $P(m)$ the increment admits an exact calculation.
#pagebreak()
== The contribution from a single cell

Let $M_0$ count the rows with $b_y(m)=b_D(m')=1$. In that cell write $A_0,B_0$ for the numbers of primes at the first and second positions respectively. Then for $0<B_0<M_0$,
#eq(92)[$ Delta(P(m))=(T_r-A_0 B_0/M_0)^2/(B_0 (1-B_0/M_0)). $]
Indeed outside this cell either $P(m)$ is identically zero or the extra observation is constant. Inside the cell the old average is $A_0/M_0$ and the two new averages are $T_r/B_0$ and $(A_0-T_r)/(M_0-B_0)$. Squaring the differences with their two multiplicities gives (92).

The comparison on page 20 and (83) yield, with error $O_J(X L^(-J))$ in each entry for every fixed $J$,
#eq(93)[$ (M_0,A_0,B_0)=N S (V_y V_D, a V_D, a V_y)
 +O_J(X L^(-J)). $]
In particular $B_0/M_0 simt a/V_D=o(1)$ and $A_0 B_0/M_0 simt N S a^2$. These estimates do not require a joint model of two prime flags.

As $sqrt(Delta)$ is the norm of a linear map, (91) and the triangle inequality give
#eq(94)[$ Delta(C(m))=Delta(P(m))+O_J(X L^(-J)). $]
Use $Delta(P(m))<=abs(I_r')$ and increase the saving in (91) before taking square roots.

Thus if $T_r=0$, necessarily
#eq(95)[$ Delta(C(m)) simt N S a^3/V_y. $]
A bound strictly below this scale by any fixed proportion in one allowed class on arbitrarily large dyads would suffice. Equations (92) and (94) also explain the difficulty. Bounding the extra information for $G$ leaves exactly the discrepancy of the joint count in (92).
#pagebreak()
== Arithmetic checks

For a finite version of (59) keep just the primes $7,11,13,17,19$. Each of the $3^5$ configurations has its exact rational probability. For divisor limits $19,77,192,511,1547,2911$, expand $G$ over divisors supported on these primes. In (63) the harmonic sum is likewise restricted to that finite set.

Take the first zero through five primes as the observed list at the first position. Either hide or reveal the entire second list. For each observation cell of probability $q$ and unnormalized first moment $v$, add $v^2/q$. All 72 totals agree exactly with the sum of squared coefficients in (63) after the multipliers on page 22. The independent flag contributes nothing once the entire second list is given.

For actual integers use dyads $X=2^j$ at $j=14,16,18$, with $D=37,113$ and $y=7,19,D$. Compute the increment on the left of (92) from all the cells of both partitions by rational arithmetic. All 108 comparisons over both orientations and three classes agree. At $X=2^18$, $D=113$, $y=19$ and $m=n$ the cell counts are as follows.
#align(center)[#text(size:11.8pt)[#table(columns:5,align:right,stroke:none,inset:(x:9pt,y:4pt),
table.hline(),[Class mod 30],[$M_0$],[$A_0$],[$B_0$],[$T_r$],table.hline(),
[11],[2,288],[1,040],[1,521],[703],
[17],[2,306],[1,024],[1,533],[686],
[29],[2,314],[1,005],[1,562],[682],table.hline())]]

These are checks on (63) and (92). The ratios $B_0/M_0$ in the table are still large. The table provides no control of the moving asymptotic in (95) or of the sign in (88).
#pagebreak()
= Large prime factors in the remaining cell

Take $y=D$ in (92) and choose either orientation. Retain exactly the rows on which $m'$ is prime and $m$ has no prime divisor through $D$. Let $calR$ be this population and put
#eq(96)[$ R=abs(calR), quad U=N S a^2, quad
 R=N S a V_D+O_A(X L^(-A)). $]
This is (93) with $u=1$. In particular $R/U simt exp(-gamma) l$. The twin count on these rows is exactly $T_r$. Here we use genuine prime factors of $m$ beyond the observations in (92).

*Theorem 8.* For each of the three classes and both orientations,
#eq(97)[$ liminfd_(X->infinity) 1/R
 \#\{m in calR:P^+(m)>sqrt(2X)\}>0.55929. $]
The same lower bound holds on replacing the sample by $m=p-1$, $X<p<=2X$, over all primes with no roughness restriction. Consequently
#eq(98)[$ liminfd_(x->infinity) ( \#\{p<=x:P^+(p-1)>=sqrt(p)\})/pi(x)>0.55929. $]
For (98), Yang [4, Theorem 1.1] gives a lower bound above $0.5436$. The preprint [6, Theorem 1.1] gives the stronger limiting proportion $log 2$ for $p-1$. See page 68 for its scope. We use a quadratic function of the smaller prime factors and a separate inequality for two unequal middle factors.

The proportion in (97) is still greater than $0.55929$ in the lower limit if primes $m$ are removed, by $T_r ll U=o(R)$. We shall therefore also need an estimate on the finer scale $U$. Theorem 9 below keeps the full prime contribution while removing a range of proper cofactors.
#pagebreak()
== The cost of a factorization

Write $Y=2X$, $t_p=log p/log Y$ and count prime factors with multiplicity. Put
#eq(99)[$ W=sum_(p divides m,t_p<=1/4) t_p, quad
 calM=\{t_p:1/4<t_p<=1/2, p divides m\}, $]
where the sum and the multiset repeat each prime according to its valuation. Use the constants
#eq(100)[$ c_0=0.104, quad A=1-c_0, quad z=0.414, quad h=z/4,
 $]
#eq(101)[$ B=2h(1+log(4z)), quad K=A^2-B, quad r_0=1/16. $]
Here $A,B,K$ are local to this argument. On the middle interval define
#eq(102)[$ f(t)=2A t-t^2-B+2h max(log(z/t),0), $]
and the nonnegative expression
#eq(103)[$ F=(W-c_0)^2+sum_(t in calM) f(t). $]
Indeed $f$ is increasing. Below $z$ its derivative is $2(A-t-h/t)>0$ since $t+h/t$ is convex with endpoint values $z+1/4$. Above $z$ its derivative is $2(A-t)>0$. Moreover $f(1/4)=0.1785>K/3$.

If $P^+(m)<=sqrt(Y)$, the displayed factors exhaust $m$, so $W=1-sum_(t in calM)t+O(1/L)$. We claim
#eq(104)[$ F>=K-O(1/L). $]
For zero middle factors use $A^2>K$. For one use $f(t)>=K-(A-t)^2$. For three or more use the lower bound at one quarter. It remains to consider two factors.
#pagebreak()
== Unequal middle factors

Let $t,u$ be the two middle exponents. The excess above $K$ after replacing $W$ by $1-t-u$ is
#eq(105)[#smallfrm[$ (A-t-u)^2+f(t)+f(u)-K
 =2t u-B+2h (log^+(z/t)+log^+(z/u)), $]]
where $log^+ v=max(log v,0)$. This is bounded below by
#eq(106)[$ 2h(t u/h-1-log(t u/h))>=0 $]
since $z^2/h=4z$. This proves (104).

The correction with a logarithm is sharp for the following restricted problem. Hold $A,B$ fixed. Among integrable costs satisfying the one-factor and two-factor inequalities above, (102) minimizes the integral against $dt t/t$ on $[1/4,1/2]$. On $[z,1/2]$ equality holds in the one-factor constraint. On $[1/4,z]$ pair $t$ with $u=h/t$. This involution preserves $dt t/t$, both logarithms in (105) are nonnegative before truncation, and (106) vanishes. Integrating the two-factor inequality and dividing by two gives the required optimality.

Replacing $f$ by the maximum over $j=1,2,3$ of $2A t-j t^2-B/j$ fails. At $t=0.27$, $u=0.39$ both maxima occur at two, so the excess in (105) becomes $-(t-u)^2$. A remaining mass $0.34$ fits in two smaller slots. A check solely on equal middle factors would miss this error.

== A contribution when there is a large prime

If $m=k q$ with $q>sqrt(Y)$ prime, put $s=log k/log Y$. If $s<=1/4$ then $F=(s-c_0)^2$. For larger $s$, either $W=s$ or there is a middle factor. In either case $F>=r_0^2$. Thus on these rows
#eq(107)[$ F>=r_0^2-psi(s), quad psi(s)=(r_0^2-(s-c_0)^2)_+. $]
#pagebreak()
== The observed moments

For either population in Theorem 8 let $EE$ denote its own uniform average. We need
#eq(108)[$ EE W=1/4+o(1), quad EE W^2=3/32+o(1), $]
#eq(109)[$ EE sum_(t in calM) f(t)
 =integral_(1/4)^(1/2) f(t)/t dt t+o(1). $]
For the rough sample, discard repetitions at a cost $O(X/D)$ rows by counting multiples of squares. All functions being averaged here are bounded. First restrict the sum in $W$ to $t<=1/4-eps$ and the upper end in (109) to $1/2-eps$, for fixed small $eps>0$.

Each divisibility condition remaining after expansion prescribes either one prime or two distinct primes above $D$ with product $d<=Y^(1/2-eps)$. Invert the roughness restriction through $D$ with divisors $b<=X^(eps/2)$. The omitted rows, with divisor weights, save every fixed logarithmic power by (25)–(26) with this fixed smaller exponent. For the main term the omitted reciprocal sum is negligible by the same tilt with $1/(p-1)$ instead of $1/p$.

Now $m'$ occupies a reduced class modulo $30d b$. As $d$ and $b$ split uniquely at $D$, each modulus has bounded multiplicity, allowing two orders in the square. Bombieri–Vinogradov gives, with aggregate error $O_J(X L^(-J))$ for every fixed $J$, the main count for each $d$
#eq(110)[$ (N a)/ph(d) product_(5<p<=D)(1-1/(p-1)). $]
The product is $S V_D(1+O(1/D))$. Divide by (96) and use prime reciprocal summation. As $eps$ tends to zero the diagonal second moment gives $integral_0^(1/4) t dt t=1/32$ and the ordered distinct pairs give $(1/4)^2=1/16$. This gives (108)–(109) once the endpoints are restored.
#pagebreak()
== Upper sieve bounds at the endpoints

For a prime $p$ in either omitted strip write $m=p k$. In both cases the length in $k$ is comparable to $X/p>=sqrt(X/2)$. Sieve $k$ and $p k ± 2$ through $D$ and the latter alone from there to $X^0.01$. The fixed congruence conditions can be dropped for an upper bound. At primes above five this excludes two residues through $D$ and one thereafter, since $p>X^0.01$ for small $eps$. The bound is
#eq(111)[$ O(X/(p H L)). $]
Here are details of the upper sieve used here and below. For local excluded proportions $g_p$ and squarefree indices on the sieving primes put
#eq(112)[$ J(Q)=sum_(d<=Q) product_(p divides d) g_p/(1-g_p). $]
The Selberg square with divisor indices through $Q$ gives main multiplier $1/J(Q)$. Indeed, for $g(d)=product_(p divides d)g_p$ put $y_r=sum_(r divides d) lambda_d g(d)$. The main form with kernel $g(lcm(d,e))$ is $sum_r y_r^2/product_(p divides r)(g_p/(1-g_p))$. The normalization is $sum mu(r)y_r=1$. Equality in Cauchy's inequality gives the stated minimum. Inverting at equality yields $abs(lambda_d)<=product_(p divides d)(1-g_p)^(-1)<=tau(d)^2$ for the densities here. Thus the total error is bounded by the sum of the absolute count errors through $Q^2$ with a fixed divisor power.

For (111) take $Q=X^0.1$. The untruncated product in (112) is comparable to $H L$. Under its normalized weights $EE log d=sum g_p log p<=0.02 L+O(1)$ eventually, so a fixed fraction remains by Markov's inequality. The total rounding cost is $X^(0.2+o(1))$ since each modulus loses at most $2^(omega(d))$ in counting. This proves (111). Summing the two strips and dividing by $R$ costs $O(eps)+o(1)$, including for $W^2$ since $W<=1$.
#pagebreak()
== The unrestricted shift by one

For $m=p-1$ there is no need for the inversion through $D$. The prime progression at a prescribed product $d$ now has residue one. Bombieri–Vinogradov gives the same normalized main term $1/ph(d)$ at the trimmed endpoints, while Brun–Titchmarsh gives $O(1/q)$ as an upper bound for the proportion at any prime $q<=sqrt(Y)$. This restores the missing strips.

For powers $q^j<=sqrt(Y)$ with $j>=2$ the contribution from repeated factors to the expected logarithmic mass is
#eq(113)[$ ll 1/L sum_(q " prime") sum_(j>=2) (log q)/ph(q^j) ll 1/L. $]
Larger powers affect $O(Y^(3/4))$ integers. For squares sum $Y/q^2$ over $q>Y^(1/4)$. For $j>=3$ use $q^(-j)<=Y^(-1/4) q^(-j/2)$ when $q^j>sqrt(Y)$. These bounds also suffice for the middle interval and the second moment, since middle exponents exceed one quarter and $W<=1$. This proves (108)–(109) in the second population.

== The first numerical bound

With $J_0$ denoting the limiting average of $F$, integration of (102) gives
#eq(114)[#smallfrm[$ J_0=(1/4-c_0)^2+1/32+A/2-3/32-B log 2+h log^2(4z). $]]
Let $p_X$ be the proportion with $P^+(m)>sqrt(Y)$. By (104) and nonnegativity,
#eq(115)[$ liminfd p_X>=1-J_0/K>0.55780. $]
To use (107) as well, we need an upper bound on the proportion of large prime factors with $s$ close to $c_0$. Both endpoints of the support of $psi$ lie strictly between zero and one quarter.
#pagebreak()
== An upper bound on short cofactors

In either population, for a nonnegative continuous function $v$ supported in a fixed compact subinterval of $(0,1/4)$ we claim
#eq(116)[$ limsupd_(X->infinity) EE (ind_(P^+(m)>sqrt(Y)) v(s))
 <=4 integral_0^(1/4) v(t)/(1-t) dt t. $]
Only on the indicated event do we need to define $s$. It suffices by upper step approximations to treat fixed intervals $[a_1,a_2]$ in this range.

Write $m=k q$ with $q$ prime. In the rough sample restrict $k$ to integers with no prime divisor through $D$, and require $k q$ to have the prescribed residue modulo thirty. First omit the primality of $m'$. The number of products is
#eq(117)[$ (1+o(1)) X/30 V_D integral_(a_1)^(a_2) (dt t)/(1-t). $]
Indeed $q$ occupies one reduced class modulo thirty for each $k$, giving $(1+o(1)) X/(8 k L (1-s))$ choices. The reciprocal sum of the allowed $k$ has limiting density $(8/30)V_D L dt t$ in the logarithmic variable, in the sense of relative estimates on fixed intervals. Apply the exclusion of (25) at length $Z>=Y^(a_1)$, truncating divisors at $X^(a_1/2)$. The same tilt saves every logarithmic power and the rounding cost is $O(X^(a_1/2))$. Partial summation gives (117).

In the unrestricted sample omit $k q+1$ prime at first. Now all $k$ are allowed, and the count in (117) has $X$ in place of $X V_D/30$. Changing the product endpoints by a bounded amount costs negligibly. These positive counts can also be taken over an outer cover by disjoint multiplicative boxes with side ratios $1+L^(-10)$, allowing harmless enlargements at the two ends of the $k$ range. Each product boundary costs $O(X L^(-10) log X+Y^(a_2))$ by summing over $k$.
#pagebreak()
== Distribution of the product

Use squarefree sieve moduli $d<=X^(1/2-eps)$, coprime to thirty in the rough case. To sieve the prime translate, test $k q$ in the corresponding reduced residue $±2$ or $-1$. In the rough case split $k$ by its residue modulo thirty and put $q$ in its corresponding class. The factor thirty is fixed and kept inside the coefficients.

For clarity let $M,N_1$ denote the two box scales, $M N_1 asymp X$. Both exceed fixed powers of $X$. For the nonprincipal characters modulo $d$, write $d=f b$ with conductor $f>1$. The restriction $(k,b)=1$ stays in the first coefficient, and $q>d$ throughout. At fixed $b$ and $f$ in a dyadic interval about $F_1$, character orthogonality, Cauchy's inequality and the multiplicative large sieve give an aggregate absolute error at most a constant times
#eq(118)[#smallfrm[$ 1/ph(b) sqrt(M N_1 (M+F_1^2)(N_1+F_1^2))/F_1
 ll 1/ph(b) (X/F_1+X/sqrt(M)+X/sqrt(N_1)+sqrt(X) F_1). $]]
Indeed the primitive characters carry weight $1/ph(f)$, bounded by the large sieve weight $f/ph(f)$ divided by the lower endpoint. For $F_1>L^C$ take $C$ arbitrarily large before summing over boxes, conductor intervals and $b$ with its reciprocal totient. This saves any prescribed logarithmic power. For smaller conductors use Siegel–Walfisz on the prime variable. In the rough case $f$ is prime to thirty, so the fixed residue restriction does not make the primitive character principal.

The errors may be summed with any fixed divisor power. Apply Cauchy's inequality using the unweighted saving and the trivial bound $O(X L^2/d)$ per modulus for the sum of the actual and principal counts. Indeed the product has a unique prime factor above $sqrt(Y)$ and the enlarged boxes still have that property.
#pagebreak()
== The principal term and the upper square

In the rough case the principal term uses $1/ph(d)$ times the box count restricted by $(k,d)=1$. Dropping this restriction costs negligibly in aggregate. For each $k$ the summed reciprocal totient cost, with a fixed divisor weight, is
#eq(119)[$ ll L^C sum_(p divides k) 1/(p-1) ll L^(C+1)/D $]
for some fixed $C$. In the unrestricted case count $k$ coprime to $d$ in its interval by inclusion and exclusion. Its density is $ph(d)/d$ with rounding error $O(tau(d))$ before dividing by $ph(d)$. The total error is at most $O(N_1 L^C)$ per box, negligible since $M$ exceeds a fixed power of $X$.

Thus the local sieve densities are $g_p=1/(p-1)$ for $p>5$ in the rough case and $g_p=1/p$ for all primes in the unrestricted case. Take $Q=X^(1/4-eps/2)$ in (112), using all sieving primes through $Q$. The two respective denominators satisfy
#eq(120)[$ J(Q) simt 8/(30 S) log Q, quad J(Q) simt log Q. $]
To verify this, divide the Dirichlet series of the weight in (112) by $zeta(1+s)$. Each remaining prime factor is $(1+g_p p^(-s)/(1-g_p))(1-p^(-1-s))$ with $g_p=0$ at excluded primes. Its nonconstant coefficients are absolutely summable over primes with a small positive power weight. At zero the factors multiply to $8/(30 S)$ and one respectively. Convolve with the harmonic sum to get (120).

Multiply the two unsieved masses by their corresponding inverse denominators. Divide by $R simt X S V_D/(8L)$ or by $X/L$ respectively, and let $eps$ decrease to zero. In both cases the coefficient is four, proving (116).
#pagebreak()
== The resulting bound

Apply (116) with $v=psi$ from (107). Its upper cost is
#eq(121)[$ E_0=4 (2 A r_0+(r_0^2-A^2) log((A+r_0)/(A-r_0))). $]
By (104) and (107) we have $J_0>=K(1-p_X)+r_0^2 p_X-E_0+o(1)$. Therefore
#eq(122)[$ liminfd p_X>=(K-J_0-E_0)/(K-r_0^2)>0.55929. $]
For the unrestricted sample split the primes through $x$ into dyads. Each successful row in a dyad satisfies $P^+(p-1)>=sqrt(p)$. A fixed number of top dyads suffices up to a remainder of arbitrarily small limiting proportion by the prime number theorem. This gives (98). #fin

Here are numerical enclosures for the strict comparisons. All the parameters in (100) are rational. For $x>=1$, put $w=(x-1)/(x+1)$. Use
#eq(123)[$ 0<=log x-2 sum_(j=0)^35 w^(2j+1)/(2j+1)
 <=2 w^73/(73(1-w^2)). $]
Direct rational substitution with outward errors gives
#eq(124)[$ K>0.49140415, quad J_0<0.21729469, quad E_0<0.00145464. $]
The lower ratio in (122) exceeds $0.5592943$. The preliminary ratio in (115) exceeds $0.5578086$. The use of (116) controls the cost of a cofactor near $Y^0.104$.

This large-factor result permits $T_r=0$. To retain sensitivity to $T_r$ it is necessary to keep a term of size $U$ in a population of size comparable to $l U$. The next estimate locates a required excess among proper cofactors if there are no twin pairs.
#pagebreak()
= The excess required among proper cofactors

Return to the rough sample (96), with $Y=2X$. Use
#eq(125)[$ delta=(log l)/l, quad Z=Y^(1/2-delta), quad K_1=Y/Z. $]
For $1<=k<=K_1$ with $P^-(k)>D$ define
#eq(126)[$ A_k=1/U sum_(m in calR,m=k q,q=P^+(m)>Z)
 (log q)/(log Y), quad d_k=A_k-1/k. $]
All cofactor sums in this section use these indices only. The convention $P^-(1)=infinity$ includes $k=1$ until it is explicitly excluded. The condition that $q$ is the largest prime gives one representation per retained row.

*Theorem 9.* For either orientation in each allowed class,
#eq(127)[$ sum_(k>1) d_k=1-T_r/U+o(1), $]
#eq(128)[$ sum_(k>1) (A_k-4/k)_+=o(1). $]
In particular, uniformly in any selection $calE$ of the proper cofactors, even one chosen using their observed counts,
#eq(129)[$ sum_(k>1,k ∉ calE) d_k
 >=1-T_r/U-3 sum_(k in calE) 1/k-o(1). $]
Thus under $T_r=0$ the excess survives deletion of any set with reciprocal mass bounded strictly below one third.

The main term in (127) is on the scale of one, although the sum of the comparison terms $1/k$ diverges. In the proof this requires an error $o(U)$ on the original rows. An error $o(R)$ alone would allow the entire excess to go undetected.
#pagebreak()
== A logarithmic sum with a moving endpoint

We first prove
#eq(130)[$ sum_(m in calR) sum_(D<p<=Z,p divides m) (log p)/(log Y)
 =R ((log Z-log D)/(log Y))+o(U). $]
Each marked prime is taken once. At this endpoint we cannot use (25) with a fixed exponent. Instead group the primes in $(5,D]$ into blocks with boundaries $D^(2^(-j))$, cutting off the last at five. In block $j$ use the even Bonferroni polynomial of order $2(v+j)$ with $v=floor((log l)/16)$. The odd polynomial one order higher is a lower bound. If $U_j,L_j$ denote these polynomials, upper and lower bounds for the joint exclusion are
#eq(131)[#smallfrm[$ product_j U_j, quad
 product_j U_j-sum_i (U_i-L_i) product_(j!=i) U_j. $]]
This follows by replacing one factor at a time, since the upper factors are nonnegative. All divisors involved are at most
#eq(132)[$ D^(sum_(j>=0)(2(v+j)+1)2^(-j))=D^(4v+6)
 <=X^(delta/2) $]
eventually. Their coefficients have at most logarithmic size, including the sum in the lower bound.

In the independent model with divisibility probabilities $1/(p-1)$ each block has bounded probability sum and avoidance probability bounded away from zero. The expected gap in that block is bounded by $C^(2(v+j)+1)/(2(v+j)+1)!$. By independence, (131) therefore approximates the avoidance product with relative error $O_J(l^(-J))$ for any fixed $J$. Indeed the sum of the block gaps divided by their avoidance probabilities has this order, by the factorial bound. This is sufficient since $R/U$ has order $l$.
#pagebreak()
== Counting only the largest prime

For a marked $p$ the progression moduli are $30p b$ with $b$ from (132). They lie below $X^(1/2-delta/3)$ eventually. Splitting off the unique prime above $D$ and applying Bombieri–Vinogradov as in (110) gives the main proportion $1/(p-1)$ with the relative sieve errors just proved and negligible aggregate progression error. Since
#eq(133)[$ sum_(D<p<=Z) (log p)/(p-1)=log Z-log D+O(1), $]
this proves (130). Repeated factors cost $O(X/D)$ rows with bounded total logarithmic weight. Also $log m/log Y=1+O(1/L)$ uniformly. Subtracting (130) from the full logarithmic mass gives the weight of all prime factors above $Z$.

There are at most two such factors for large $X$. If there are two distinct ones, write $m=b p q$ with $Z<p<q$. Then $b<=Y^(2delta)$ has no prime through $D$, and $Z<p<=K_1$. For fixed $b,p$ the number of choices of $q$ with $q$ and $b p q ± 2$ prime is
#eq(134)[$ ll X/(b p L^2). $]
Indeed $X/(b p)>=Z/2$ on nonempty ranges. Sieve the two forms through $X^0.01$ as in (111), excluding just one class at the odd primes dividing $b p$. The resulting loss from their local factors is bounded since every prime of $b p$ exceeds $D$ and there are $O(l)$ such primes.

The reciprocal sum over $p$ is $O(delta)$ by Mertens' theorem with the classical error. That over $b$ is $O(1+delta l)$ by bounding it with the Euler product for $D<p<=Y^(2delta)$. Thus these rows cost
#eq(135)[$ O(U delta(1+delta l))=o(U). $]
This justifies keeping only the largest factor, including in the narrow region below the square root.
#pagebreak()
== Why the reciprocal comparison has an atom at one

Write $V=product_(p<=D)(1-1/p)=(8/30)V_D$. Since $a=(30/8)(1/L+O(1/L^2))$, we have $R/U=V log Y+o(1)$. Equations (130)–(135) now give
#eq(136)[$ sum_k A_k= V (log K_1+log D)+o(1). $]
We compare this with the full reciprocal sum over the same cofactor set. Invert the exclusion through $D$ to obtain
#eq(137)[$ sum_k 1/k=sum_(b<=K_1,P^+(b)<=D) mu(b)/b
 sum_(j<=K_1/b) 1/j. $]
The part $b>X^(1/10)$ is negligible to arbitrary logarithmic precision by the tilt of (25), now in reciprocal sums. The same holds with an additional factor $log b$ even upon extending the range to infinity, by differentiating the finite tilted Euler product or using the same bound with half the tilt in the tail saving.

On the shorter range replace the inner sum by $log(K_1/b)+gamma+O(b/K_1)$. After extension, the Euler product and its derivative give
#eq(138)[$ sum_k 1/k=V(log K_1+gamma+sum_(p<=D)(log p)/(p-1))+o(1)
 =V(log K_1+log D)+o(1). $]
Here $V=o(1)$ absorbs the bounded error in (133). In particular this sum has order $l$.

Subtract (138) from (136). The contribution $A_1$ is $T_r/U+o(1)$ by the prime logarithm and $T_r ll U$. The comparison at one is exactly one. Removing the two terms gives (127), with the indicated positive sign when there are no twins.
#pagebreak()
== A bound uniform over the selected cofactors

For an arbitrary subset $calE$ of the proper indices we claim
#eq(139)[$ sum_(k in calE) A_k <=4 sum_(k in calE) 1/k +o(1) $]
uniformly. Drop the largest-factor condition in the upper bound but keep $q>Z$ prime. Before sieving the translate, the total weight $log q/log Y$ on products in the required class is at most
#eq(140)[$ X/(8 log Y) sum_(k in calE) 1/k+O_J(X L^(-J)). $]
Indeed for fixed $k$ the prime is in one reduced class modulo thirty. Dropping the lower limit $Z$ for this estimate only, both ends of the full interval for $q$ are comparable to $X/k gg Z$. Apply the prime number theorem in this class with logarithmic weight and sum the errors by (138).

For the sieve, cover the product interval by multiplicative boxes as on page 38 with a mesh $1+L^(-10)$, keeping the selection and the lower limit on $q$ inside their coefficients. The boundary cost is $O(X L^(-9)+K_1)$ by integer counts. In (118) both lengths now exceed $D/2$. The shorter length need no longer exceed a fixed power of $X$, but $sqrt(D)$ exceeds every power of $L$, as required by the two middle terms there.

Use moduli through $X^(1/2) L^(-B_1)$ for a sufficiently large fixed $B_1$. The last term of (118) costs at most $X L^(-B_1)$ before logarithmic losses. In passing to primitive conductors, keep the masks of coprimality to the complementary modulus on both variables. They are separate coefficients at fixed complementary modulus. At small conductors the mask on $q$ removes at most $O(L)$ primes per modulus. Their total cost is negligible, as detailed next.
#pagebreak()
== Sieve losses and the signed conclusion

At conductor $f<=L^C$ and complementary modulus $b$, the missing primes in the masked character sum cost $O(L)$ before multiplying by the $k$ sum. After division by $ph(f b)$ and summation over primitive characters this is at most $O(M L^(C+3))$ over these conductors and $b$, where $M<=2K_1$ is the cofactor scale. The remaining sum uses Siegel–Walfisz with the logarithmic weight by partial summation. The principal masks on both variables can be removed by (119), since all factors exceed $D$.

For the divisor-weighted errors in (112), a product has at most two representations using $q>Z$. Thus the same trivial progression bound and Cauchy argument as on page 39 work with $B_1$ chosen after the desired saving and the box losses. All these estimates use only the unit bound for the selection coefficient. They hold even when membership of $calE$ was decided using the prime counts themselves.

Take $Q=X^(1/4)L^(-B_1/2)$ in (112). The convolution giving (120) has a bounded additive error by convergence with a positive power weight. Thus the main upper multiplier is
#eq(141)[$ 30/8 S 4/L (1+O((log L)/L)). $]
After multiplying (140) and dividing by $U$, the error from this relative factor is $O(l^2/L)=o(1)$ by (138). This proves (139). Choose $calE$ to be the indices with $A_k>4/k$ to obtain (128). Subtracting (139) less the corresponding reciprocal sum from (127) gives (129). #fin

The same argument gives $sum_(k>1,d_k>0) 1/k>=(1-T_r/U)/3-o(1)$. Indeed the positive differences must cover the signed total in (127), and (139) limits what each selection can supply.
#pagebreak()
== An interval of proper cofactors that can be omitted

For $1<alpha<2$ the allowed $1<k<=D^alpha$ are primes. Their reciprocal sum is $log alpha+o(1)$. Consequently (129) gives
#eq(142)[$ sum_(D^alpha<k<=K_1) (A_k-1/k)
 >=1-3 log alpha-T_r/U-o(1). $]
In particular the constants at $alpha=9/8$ and $4/3$ exceed $0.6466$ and $0.1369$, respectively. The right side before the twin term stays positive up to $alpha<exp(1/3)$.

A sufficient upper estimate on unboundedly many dyads, for one class and one orientation, is therefore
#eq(143)[$ sum_(D^(4/3)<k<=K_1) (A_k-1/k)<=0.1369. $]
It would force a fixed positive lower bound for $T_r/U$. This test involves prime counts at $q$ and $k q ± 2$ with a nonunit multiplier $k$. The bound (139) alone costs three times the entire remaining reciprocal mass, which tends to infinity. It does not give (143).

== The exact endpoint

For comparison, a criterion retaining even one pair uses the finite quantities
#eq(144)[#smallfrm[$ B_X=sum_(m in calR) (log m-sum_(p<=Z) v_p(m) log p)/(log Y),
 quad J_X=sum_(m in calR) sum_(j>=2,p_j>Z) (log p_j)/(log Y). $]]
Here $v_p$ is the valuation and $p_j$ are the prime factors in decreasing order with repetitions. Then
#eq(145)[$ B_X-J_X-U sum_(k>1) A_k
 =sum_(m in calR,m " prime") log m/log Y. $]
In particular strict positivity is sufficient. Equation (135) allows removal of $J_X$ on the scale of (143) only. It must be kept in the exact test. The logarithm in $B_X$ also cannot be replaced by its leading term at single-pair precision.
#pagebreak()
== Numerical checks for the large factors

The two-factor inequality (105) was checked on all $63,001$ ordered pairs from the grid with step $0.001$ on $[0.25,0.5]$. The same calculation confirmed the failure of the alternative at $0.27,0.39$. The proof on the continuous range is (106).

For an independent check of (145) take $X=2^19$, $D=37$ and $Z=128$ as fixed trial values. The three classes refer to the start $n$ modulo thirty. The offset $o$ means $m=n+o$. Write $N_1$ for the number of proper cofactor rows retained in (126), $N_2$ for those among them with $k<=D^(9/8)$, and $N_3$ for rows with two factors above $Z$, counted with multiplicity.
#align(center)[#text(size:11.1pt)[#table(columns:7,align:right,stroke:none,inset:(x:6pt,y:4pt),
table.hline(),[Class],[$o$],[$R$],[$N_1$],[$N_2$],[$N_3$],[$T_r$],table.hline(),
[11],[0],[2,578],[1,310],[170],[731],[1,256],
[11],[2],[2,520],[1,249],[160],[703],[1,256],
[17],[0],[2,562],[1,271],[148],[712],[1,274],
[17],[2],[2,554],[1,267],[155],[709],[1,274],
[29],[0],[2,530],[1,265],[143],[684],[1,255],
[29],[2],[2,549],[1,283],[156],[714],[1,255],table.hline())]]

In each row of the table the computation first extracted all prime factors and removed those through $Z$. Independently it compared the remaining logarithm, after the correction $J_X$, with the largest factors on the proper rows and the primes on the twin rows. The discrepancy before division by $log Y$ was below $10^(-6)$ in every case.

The trial deliberately includes many double occurrences. These parameters do not follow (125). In particular the large values in the $N_3$ column are no estimate of the asymptotic error in (135).
#pagebreak()
= Cancellation on multiples of small primes

We first keep the moving cutoff of Theorem 9. In this section a label records a whole set of prime divisors of $k$, and the set of labels to discard can be selected after the counts are known. Put
#eq(146)[$ alpha=1/4 log log l, quad B=D^alpha, quad
 b(k)=product_(D<p<=B,p divides k) p. $]
Only sufficiently large $X$ are considered, so $alpha>1$. The double logarithm here is applied to $l=log log X$. Continue to require $k<=K_1$ and $P^-(k)>D$.

*Theorem 10.* Including $k=1$, the differences in (126) satisfy
#eq(147)[$ sum_b abs(sum_(k:b(k)=b) d_k)=o(1). $]
The outer sum is over distinct labels. Consequently, over proper cofactors,
#eq(148)[$ sum_(k>1,P^-(k)>B) d_k=1-T_r/U+o(1). $]
The entire complement of (148) has signed sum $o(1)$, even with any bounded weight depending on its label. In particular if $T_r=0$ the excess on the left of (148) tends to one.

This also evaluates the contribution of every proper multiple of a prime in the band, in aggregate, against the one-prime term. For example, for any fixed $1<c_1<2$,
#eq(149)[$ sum_(D<p<=D^c_1) abs(d_p+sum_(k>p,p divides k,b(k)=p) d_k)=o(1). $]
Every term inside the second sum has a complementary factor free of the band except possibly a further power of $p$. The formula allows $d_p$ to be large relative to $1/p$, but in that case the other terms must compensate it on average.
#pagebreak()
== A prescribed product of marks

Let $A'_k$ denote (126) with any prime $q>Z$ instead of the largest one. A prime value is counted once, regardless of its valuation. By (135) and the square bound on page 44,
#eq(150)[$ sum_k abs(A'_k-A_k)=o(1). $]
Set $j_0=ceil(2 log l/log log l)$. Let $d$ range over squarefree products of at most $j_0+1$ band primes, including one. We show that
#eq(151)[$ sum_d 2^(omega(d)) abs(sum_(k:d divides k) (A'_k-1/k))=o(1). $]
All the allowed primes in $d$ are below $Z$. Hence $d divides k$ in the sum defining $A'_k$ if and only if $d divides m$. Also
#eq(152)[$ d<=B^(j_0+1)<=X^(0.56delta), quad
 D^(4 floor((log l)/16)+6)<=X^(0.30delta) $]
eventually. Retain the latter bound for the sieve in (131).

For the population of multiples $d divides m$ in $calR$, the main count after division by $U$ is $R/(U ph(d))$. On prescribing one further prime $D<p<=Z$ outside $d$ the main term is divided by $p-1$. To justify these statements with the indicated summation weights, the moduli are $30 d b'$ or $30 d p b'$ with $b'$ from (131). By (152) they lie below $X^(1/2-0.1delta)$ eventually. The $D$-smooth part above five recovers $b'$. There are at most a divisor function's worth of choices of the extra prime. Thus the total progression error after weighting by $2^(omega(d))$ saves every fixed logarithmic power by divisor-weighted Bombieri–Vinogradov.
#pagebreak()
== The signed sum on the prescribed multiples

The joint sieve errors in (131) have arbitrary inverse powers of $l$ relative to each main term. The total after summing with the weights in (151) remains negligible by
#eq(153)[$ sum_d 2^(omega(d))/ph(d) <=product_(D<p<=B)(1+2/(p-1)) ll alpha^2 $]
and $R/U ll l$. For the extra prime use weight $log p/log Y$, of bounded total reciprocal mass. Prime powers at either step cost negligibly. Indeed on a rough input $omega(m)<=log Y/log D=O(l)$, so the sum of the weights over its divisors is at most a fixed power of $L$, absorbed by $O(X/D)$.

Proceed as in (130), subtracting $log d/log Y$ for the primes already prescribed. Omitting those same primes from (133) costs $O((log Y)/D)$ in that unnormalized sum. Since $ph(d)/d=1+O(l/D)$, the resulting estimate for the sum of $A'_k$ over multiples of $d$ is
#eq(154)[$ V/d (log(K_1/d)+log D)+e_d, quad
 sum_d 2^(omega(d)) abs(e_d)=o(1). $]
Here $R/U=V log Y+O(l/L)$ by (60) and (96). Replacing $log m$ by $log Y$ has the same aggregate precision.

For the reciprocal sum on these multiples use (137)–(138) with endpoint $K_1/d$ and divide by $d$. That endpoint exceeds $X^0.4$ uniformly. This gives the same main term as (154), with error $O(V/d)$ plus $O_J(L^(-J)/d)$ for every fixed $J$. By (153) the total weighted error is $o(1)$. This proves (151).
#pagebreak()
== From divisibility to complete lists

For any real function $f$ of the label with $abs(f)<=1$, invert on squarefree divisors.
#eq(155)[$ f(b)=sum_(d divides b) c_d, quad
 c_d=sum_(e divides d) mu(d/e)f(e), quad abs(c_d)<=2^(omega(d)). $]
Stop the expansion at $j_0$ factors. For $w=omega(b)>j_0$ the cost of the omitted part is at most
#eq(156)[$ 1+sum_(i=0)^(j_0) 2^i binom(w,i)
 <=2 dot 3^(j_0+1) binom(w,j_0+1). $]
Indeed every subset of at most $j_0$ primes is contained in a subset of size $j_0+1$. This argument bounds the difference by the full function and the retained terms, without summing all the omitted absolute coefficients.

For either measure $1/k$ or $A'_k$, the sum of the right side of (156) is
#eq(157)[$ ll l (3(log alpha+O(1)))^(j_0+1)/(j_0+1)! +o(1)=o(1). $]
For the reciprocal measure, sum over the prescribed $j_0+1$ primes first, using (138) and the reciprocal prime sum. For the other measure, the sum of the logarithmic weights at a row is at most one. Use the first count on page 51 with those prescribed primes. All progression errors still save arbitrary logarithmic powers, since $3^(j_0+1)$ costs less than a fixed power of $L$. For the last equality in (157) the logarithm of the first term is at most $(-1+o(1))log l$ by the factorial bound.

Apply (151) to the retained terms, then (150) directly with the original bounded function. Choosing the sign of each label discrepancy proves (147). The label one contains $k=1$ with discrepancy $T_r/U-1+o(1)$, giving (148). Selecting the one-prime labels gives (149). #fin
#pagebreak()
== Size of the remaining reference

In (148) the sum of $1/k$ including the unit has asymptotic
#eq(158)[$ sum_(k<=K_1,P^-(k)>B) 1/k
 simt exp(-gamma) l/(2alpha). $]
To see this, repeat (137) with $B$ in place of $D$. For the tail use $xi=(log l)/(2log B)$. The saving in the logarithm of the bound is now a constant times $l log l/alpha$, still larger in order than $l$. Derivative weights are harmless by the same argument. The main term is $product_(p<=B)(1-1/p)(log K_1+log B+O(1))$, giving (158).

It follows that an upper bound $1-eta$ on the left of (148), for any fixed $eta>0$ on unboundedly many dyads, suffices. The comparison involves fewer terms than (143), and no fixed loss for the discarded multiples.

There is also a version uniform over every subset $calP$ of the band primes. Keep only proper indices avoiding $calP$. Selecting labels in (147) shows that their signed sum is still $1-T_r/U+o(1)$. A second deletion of a set of these indices of reciprocal mass $lambda$ reduces the lower bound by at most $3lambda+o(1)$, by (128).

The absolute error here uses a moving threshold. Forcing $alpha$ so large that $B$ is a fixed power of $X$ would violate (152). Nor does the argument control a test that inspects the remaining unmarked part of a given label. We next treat a fixed range of prime exponents by a different comparison, retaining only two possible numbers of factors in the proper cofactor.
#pagebreak()
= Two finite sets of cofactor shapes

We give an alternative to (148) with only prime and semiprime cofactors. Retain the orientation, residue class, $Y=2X$, $T_r$ and $U$ from (96). All pairs below still have both entries in $(X,2X]$. Replace the roughness threshold by $Y^(1/v)$ and mark each prime factor of $m$ with
#eq(159)[$ 1<x_p<=B, quad x_p=v log p/log Y. $]
Use two parameter choices, independent of $X$.
#eq(160)[$ (v,B)_"I"=(52/5,47/20), quad
 (v,B)_"II"=(11,121/40). $]
Only squarefree $m$ with $x_p>1$ for every factor are used. A mark count $i$ gives weight $w_i=(1-i/2)_+$. Let $W$ count $m$ having two or three prime factors with this weight, always requiring $m'$ prime. In II, additionally omit the three-factor products with zero marks. In particular every retained triple in II has exactly one prime in the marked interval.

For the reference sum write $m=k q$ with $q$ its largest prime. The index $k$ is either prime or a product of two distinct primes, coprime to thirty. Require $x_p>1$ at its primes and $k P^+(k)<Y$. Use $i=i(k)$ for its number of marks and retain only $i<=1$. In II require $i=1$ for composite $k$. Write
#eq(161)[$ beta_k=w_i/(k (1-log k/log Y)), quad M=sum_k beta_k. $]
The largest prime of a counted $m$ is unmarked for large $X$, since it exceeds $X^(1/3)$ up to equality and $B/v<1/3$ in both cases. Thus this rule on $k$ gives exactly the required weights. The condition $k P^+(k)<Y$ is necessary but does not alone ensure a valid prime multiplier.
#pagebreak()
== Forced excess on the two sets

*Theorem 11.* In every allowed class, at either orientation,
#eq(162)[$ liminfd_(X->infinity) ((T_r+W)/U-M)
 >cases(0.4704 &"in I",0.05498 &"in II"). $]
In I the limiting reference is less than $2.4970$, and in II it is less than $2.1013$. In particular a sufficient estimate on unbounded dyads in case I is
#eq(163)[$ W/(U M)<=1.188. $]
For case II the corresponding sufficient bound is $1.026$. Indeed $0.188 dot 2.4970<0.4704$ and $0.026 dot 2.1013<0.05498$. Each would force a positive lower bound for $T_r/U$ along those dyads.

The use of (161) permits a further conclusion for cofactor sets chosen using the actual counts. Write $N_k$ for the number of primes $q>P^+(k)$ giving an admissible row with $m=k q$ and $m'$ prime, and set
#eq(164)[$ h_k=k (1-log k/log Y) N_k/U. $]
Then $W/U=sum beta_k h_k$. In I on any sequence with $T_r=o(U)$ we have
#eq(165)[$ liminfd sum_(k:h_k>1.1) beta_k>0.0761. $]
Thus a small set of unusually successful multipliers, measured by (161), cannot account for all the required excess.

The assertions use the ordinary level of distribution one half. The weights make the total at ranks above three small enough to be estimated by an upper sieve. The prime cofactors and the products of two primes are kept in the same comparison.
#pagebreak()
== The lower sieve and the marked sum

Write $H_0,K_0$ for the linear sieve numerators as in [5, (22)], with $H_0(t)=2$ up to three and $K_0(t)=0$ up to two. Subsequently
#eq(166)[$ H_0'(t)=K_0(t-1)/(t-1), quad K_0'(t)=H_0(t-1)/(t-1). $]
Thus the linear upper and lower functions are $exp(gamma)H_0(t)/t$ and $exp(gamma)K_0(t)/t$. Put $s=v/2$. Let $R_v$ count all squarefree rough rows of page 55 with $m'$ prime, regardless of the number of factors. Let $I_v$ be one half the total number of marks on those rows, counted with multiplicity across rows. We claim
#eq(167)[$ liminfd R_v/U>=2 K_0(s), quad
 limsupd I_v/U<=J, $]
#eq(168)[$ J=integral_1^B H_0(s-x) (1/x+1/(s-x)) dt x. $]

For the first bound the initial prime population has size $N a+o(X/L)$ by the prime number theorem modulo thirty. On the translate the sieve density at $p>5$ is $1/(p-1)$. Its product through $Y^(1/v)$ is asymptotic to
#eq(169)[$ S 30/8 (v exp(-gamma))/(log Y). $]
The progression errors through $Y^(1/2-eps)$ have arbitrary logarithmic saving in aggregate by Bombieri–Vinogradov, for every fixed small $eps>0$. Apply the lower linear sieve and then let $eps$ decrease to zero. After division by $U=N S a^2$ the coefficient is $v K_0(s)/s$. Repetitions above the roughness threshold cost $O(X Y^(-1/v))$ rows. This proves the first bound.
#pagebreak()
== Prescribing the marked factor

For the second estimate fix a short interval of $x_p$ in $(1,B]$ with right endpoint $x_1$. Prescribe $p divides m$. Its principal factor is $1/(p-1)$. Sieve the remaining small primes from $m$ with the upper linear sieve through the same roughness threshold, at distribution exponent $1/2-eps-x_1/v$.

The moduli for the prime $m'$ now have the form $30 p d$, with all primes of $d$ at most $Y^(1/v)$. This recovers the prescribed prime from the modulus. Consequently the total absolute errors still have arbitrary logarithmic savings, including the bounded divisor weights of the sieve. The fixed residue on $m'$ is reduced at every such modulus. Removing the squarefree condition for this upper estimate can only increase the count.

The sieve parameter approaches $s-x_1$, which exceeds one throughout the ranges used. Using (169) and reciprocal prime summation on the prescribed interval, then shrinking the mesh, gives
#eq(170)[$ limsupd I_v/U<=v/2 integral_1^B H_0(s-x)/(s-x) (dt x)/x. $]
This is (168) since $s=v/2$.

== The ranks that cost an upper estimate

The signed weight before clipping is $1-i/2$. For a positive contribution at rank at least five there must be at least four unmarked factors. But $4 B+1>=v$ in both choices, whereas the sum of all exponents is at most $v$. Hence the only positive contributions to discard have rank four, together with rank three and zero marks in II.

Let $D_(j,i)$ denote the actual count at rank $j$ with $i$ marks. For $e=0$ in I and $e=1$ in II the pointwise comparison is
#eq(171)[#smallfrm[$ T_r+W >= R_v-I_v-D_(4,0)-D_(4,1)/2-e D_(3,0). $]]
All negative contributions to $R_v-I_v$ have been dropped in forming the left side. This explains the direction of the inequality.
#pagebreak()
== The reference measure and the upper bound

For $j>=2$ let $C_(j,i)(v)$ denote
#eq(172)[$ v/(j!) integral_(calD_(j,i)) (dt x_1 … dt x_(j-1))/(x_1 … x_j),
 quad x_j=v-sum_(h<j) x_h, $]
where all coordinates exceed one and exactly $i$ lie at or below $B$. Keep $B$ fixed when varying the total $v$. These are ordinary product densities with the log of each prime measured in the units of (159).

For the allowed cofactors at either of the retained ranks, the weight $1/(k(1-log k/log Y))$ has limiting sum (172) on the designated region. In fact reciprocal prime summation on the $j-1$ factors of $k$ gives $product_(h<j) (dt x_h/x_h)$ divided by $(j-1)!$. The remaining factor is $v/x_j$. The condition $k P^+(k)<Y$ selects $x_j$ largest, accounting for an additional factor $1/j$ by symmetry. The discarded equalities and the boundary have zero limiting mass by the same summation on arbitrarily thin fixed neighborhoods. Thus
#eq(173)[#smallfrm[$ M->M_0=C_(2,0)+C_(2,1)/2+(1-e)C_(3,0)+C_(3,1)/2, $]]
where the argument $v$ is understood. Here $M_0$ is a local symbol for this limit.

For every discarded positive class we also have
#eq(174)[$ limsupd D_(j,i)/U<=4 C_(j,i)(v). $]
More generally, for an arbitrary subset of the cofactors in (161),
#eq(175)[$ sum_(k in calE) beta_k h_k<=4 sum_(k in calE) beta_k+o(1) $]
with uniform error. We verify why allowing a selection and requiring the largest prime do not change the constant.
#pagebreak()
== Upper sieve after ordering the factors

For each rank in (174) separate the largest prime $q$ and put all remaining prime factors in $k$. For rank four too the largest factor is unmarked if the mark count is zero or one. Indeed an unmarked factor is then present. Enforce $q>P^+(k)$ by discarding from consideration any $k$ with $k P^+(k)>=Y$, then relaxing the ordering for the upper estimate. The corresponding reciprocal sums tend to (172) as before.

For each such $k$, writing $t_k=log k/log Y$, the number of primes $q$ in the required residue class with $X<k q<=Y$ is
#eq(176)[$ (1+o(1)) X/(8 k (1-t_k) log Y). $]
The estimate is uniform since $1-t_k>=1/j$. Indeed the largest factor of $k$ is at least $k^(1/(j-1))$. All prescribed cofactors are prime to thirty. The congruence at $q$ is fixed once the class of $k$ is chosen.

Apply the product distribution argument of pages 39–40 to $k q$ before imposing primality of the translate. The lengths of $k$ and $q$ now exceed fixed powers of $X$. The coefficient of $k$ can specify an arbitrary subset in (175). The masks at the prime $q$ are handled as on page 47 if $q$ can be smaller than the modulus. A product can have only boundedly many representations because $q$ exceeds a fixed power. All factors in $k$ exceed $Y^(1/v)$, so removing the principal masks again costs negligibly.

The upper multiplier is $(4+o(1))(30/8) S/L$ by (120), taking the limiting level one half. Multiplication by (176) and division by $U$ give (174) and (175), by summing the unsieved counts of bounded total normalized mass. The weights $w_i$ in (175) can be imposed separately for $i=0,1$.
#pagebreak()
== Computing the constants

Define $C_(1,0)(t)=ind_(t>B)$ and $C_(1,1)(t)=ind_(1<t<=B)$. Use zero when the integration range below is empty. For $j>=2$,
#eq(177)[#smallfrm[$ C_(j,0)(t)=integral_0^(t-B) C_(j-1,0)(u)/u dt u, $]]
#eq(178)[#smallfrm[$ C_(j,1)(t)=integral_0^(t-B) C_(j-1,1)(u)/u dt u
 +integral_(max(0,t-B))^(t-1) C_(j-1,0)(u)/u dt u. $]]
The integrands vanish below one. To see the recursion insert $t=sum x_i$ in (172) and cancel each denominator in turn. The distinguished slot either exceeds $B$ or is the unique mark. The other slots have total $u$.

Write $D_0=4(C_(4,0)+C_(4,1)/2+e C_(3,0))$. The following bounds use outward rounding.
#align(center)[#text(size:11pt)[#table(columns:5,align:right,stroke:none,inset:(x:5pt,y:4pt),
table.hline(),[Case],[$2 K_0(s)>$],[$J<$],[$M_0<$],[$D_0<$],table.hline(),
[I],[5.833148],[2.670107],[2.496980],[0.195658],
[II],[6.173261],[3.723541],[2.101271],[0.293464],table.hline())]]

By (167), (171) and (174), the lower limit in (162) is at least $2K_0(s)-J-M_0-D_0$. In I the table gives more than $0.4704$, and in II more than $0.05498$. This proves (162) and the claims about the reference. The next page details the numerical verification.
#pagebreak()
== Integer enclosures

Use cells of width $1/n$ with $n=40000$ and store lower and upper bounds as integers in units of $1/Q$, $Q=10^12$. Values at isolated cell boundaries do not affect the integrals. Suppose $a_i,b_i$ enclose the values of a nonnegative function in the interior of cell $i$ in these units. For the integral of the function divided by its argument, add
#eq(179)[$ floor(a_i/(i+1)), quad ceil(b_i/i) $]
to the two respective sums for $i>=n$, with zero below $n$ for the integrands used here. This follows directly by bounding the reciprocal on each cell. The cumulative sums enclose the primitive at all grid points.

For a primitive evaluated at a variable endpoint inside a cell, use the lower bound at the left edge and upper bound at the right edge. For a difference of primitives use the opposite bounds at the subtracted endpoint, clipping the lower bound at zero. All shifts in (166) and (177)–(178) are integral grid steps. Start with $H_0=2$ and alternately integrate the two recursions in (166). Each update passes the interval of validity forward by one. Three pairs suffice through $s=5.5$.

In (168) the cell numbered $i$ uses the upper bound $b$ for $H_0$ on the reflected cell numbered $n s-i-1$. Add
#eq(180)[$ ceil(b/i)+ceil(b/(n s-i-1)). $]
The indicator jumps in the initial conditions of (177)–(178) are at grid points. After computing through rank three, evaluate at the single endpoint $v$ for rank four. All entries and cumulative sums in these computations are below $50Q$, with products by the small integer multipliers performed after summation.

For the final subtraction, before rounding to the displayed table, the lower enclosures of the excess are $0.4704060024735$ and $0.054985804893$, respectively.
#pagebreak()
== How many cofactors must have an excess?

In I let $calE$ be the indices with $h_k>1.1$. The contribution to $W/U-M$ from its complement is at most $0.1 sum_(k ∉ calE) beta_k$. By (175),
#eq(181)[$ W/U-M<=0.1 M+2.9 sum_(k in calE) beta_k+o(1). $]
Combining (162) with $M_0<2.4970$ proves (165), since
#eq(182)[$ (0.4704-0.2497)/2.9>0.0761. $]
This completes Theorem 11. #fin

= A deficit on composites at the same prime divisor

We now group the prime and semiprime cofactors in I by their least prime $p$. This yields a test in which the other factor next to $p$ is always composite. Use
#eq(183)[$ a_1=5/52, quad b_1=47/208, quad
 u_p=log p/log Y, quad c_p=cases(1/2 & u_p<=b_1,1 & u_p>b_1). $]
Restrict $p$ to the interval $Y^(a_1)<p<=Z$ with the moving endpoint (125). For such a prime consider $m=p n$ with $m'$ prime on the prescribed rows. In the next formulas $n$ denotes the quotient, regardless of orientation. Require $P^-(n)>D$.

Let $E_p$ count those quotients $n$ which are composite, excluding products of two distinct primes $j q$ with
#eq(184)[$ max(p,Y^(b_1))<j<q. $]
No condition requires $p$ to be the least prime of $p n$ in $E_p$. This is important for the identity below. The excluded prime and two-prime quotients, on the other hand, always give $p$ as that least prime for large $X$.
#pagebreak()
== A reference depending on a single exponent

For $a_1<=u<=1/2$ put $w=max(u,b_1)$ and
#eq(185)[$ g_1(u)=(1+log^+((1-u-w)/w))/(1-u). $]
At $u=1/2$ interpret the truncated logarithm as zero. As on page 45 let $V$ be the Mertens product through $D$, including two, three and five. Define
#eq(186)[$ e_p=V log Y-g_1(u_p)-p E_p/U. $]

*Theorem 12.* In each class and orientation of case I one has
#eq(187)[$ sum_p c_p/p e_p=W/U-M+o(1). $]
Consequently, on any sequence of dyads with $T_r=o(U)$,
#eq(188)[$ liminfd sum_p c_p/p (e_p)_+^2>0.1811, $]
#eq(189)[$ liminfd sum_(p:e_p>0.1g_1(u_p)) 1/p>0.031. $]
Either reverse weak inequality on unbounded dyads is sufficient for infinitely many twins. The first test bounds a mean square on composite quotients. The second only counts prime divisors at which a specified deficit is exceeded.

*Proof.* Let $F_p$ count all the quotients before removing primes and the products in (184). By (131)–(132) on prescribing $p$, with the error summed in absolute value over these primes,
#eq(190)[$ sum_p abs(F_p/U-(V log Y)/p)=o(1). $]
Indeed $p<=Z$ supplies the required margin in Bombieri–Vinogradov. The reciprocal mass of this range is bounded, the relative sieve error saves arbitrary powers of $l$, and replacing $p-1$ by $p$ costs $O(l Y^(-a_1))$ up to a constant. This estimate concerns the entire quotient population, including repetitions.
#pagebreak()
== Returning to the individual prime divisors

For $p<=Z$, $X/p>p$ eventually. Thus every prime quotient exceeds $p$. An excluded two-prime quotient gives $k=p j$ and its larger prime $q$ determines a unique counted row. The lower bound in (184) enforces both ordering and the restriction to at most one mark. The highest prime is unmarked on all counted products. It follows that
#eq(191)[$ F_p-E_p=sum_(k:P^-(k)=p) N_k. $]
For each such cofactor the weight in $W$ is $c_p$. When $p>Z$, the only possible cofactor is $k=p$, since $Z^3>Y$. The reference sum of these prime indices up to $sqrt(Y)$ is $O(delta)+o(1)$, and (175) bounds their normalized counts by $o(1)$ too.

At fixed $p<=Z$ the cofactor $k=p$ contributes $1/(1-u_p)$ to $p sum beta_k/c_p$ within the group. The terms $k=p j$ add
#eq(192)[$ sum_(max(p,Y^(b_1))<j<sqrt(Y/p))
 1/(j (1-u_p-u_j)), $]
with $j$ prime. By partial summation this equals, up to a uniform $o(1)$, the integral of $1/(t(1-u_p-t))$ from $w$ to $(1-u_p)/2$, taken as zero for an empty interval. All nonempty ranges stay away from both poles. Its value is the truncated logarithm in (185) divided by $1-u_p$.

Combining these facts gives
#eq(193)[$ sum_p abs(sum_(k:P^-(k)=p) beta_k
 -(c_p g_1(u_p))/p)=o(1). $]
Multiplying (190) by the bounded coefficients, then using (191) and (193), proves (187). The removal of $p>Z$ was on the smaller scale $U$, even though the total normalized mass in (190) is of order $l$.
#pagebreak()
== Two necessary conditions in the absence of twins

By prime reciprocal summation,
#eq(194)[$ sum_p c_p/p -> 1/2 log(47/20)+log(104/47)<1.2215. $]
If $T_r=o(U)$, (187) and (162) give a lower limit greater than $0.4704$ for the weighted sum of $e_p$. Taking the positive part and applying Cauchy's inequality gives (188) since $0.4704^2/1.2215>0.1811$.

Now choose the set $calP$ of primes in (189). On its complement $e_p<=0.1g_1(u_p)$. On $calP$ apply (175) to the union of the entire selected groups. Equations (190)–(193) hold with summable absolute errors on those groups. The result, in the same way as (181), is
#eq(195)[$ sum_p c_p/p e_p<=0.1 M+
 2.9 sum_(p in calP) (c_p g_1(u_p))/p+o(1). $]
For $u_p<=b_1$ the expression $c_p g_1(u_p)$ is at most
#eq(196)[$ (1+log((1-a_1-b_1)/b_1))/(2(1-b_1))<1.4. $]
On $(b_1,1/3)$ the function is $(1+log((1-2u)/u))/(1-u)$ and is decreasing. Differentiation reduces this to $1+log((1-2u)/u)<(1-u)/(u(1-2u))$, which holds throughout since the left side is below two and the right side exceeds five. The value at $b_1$ from the right is below $2.45$. Above one third use $1/(1-u)<=2$. All numerical logarithm bounds follow from (123).

Thus (182) and (195) give a lower limit greater than $0.0761/2.45>0.031$, as asserted. #fin
#pagebreak()
== Checks with the two orientations

Take $X=2^21$ and $Y=2X$. For each allowed class and orientation first factor the input next to each prime and compute the clipped weight on the retained ranks. Separately enumerate the eligible $k$ from their own prime factors and count prime multipliers $q>P^+(k)$ in the required class. Coefficients are doubled for the integer comparison. The entries below are $2W$, with $m$ the start plus the indicated offset.
#align(center)[#text(size:11.5pt)[#table(columns:4,align:right,stroke:none,inset:(x:10pt,y:4pt),
table.hline(),[Class mod 30],[Offset],[I],[II],table.hline(),
[11],[0],[16,018],[13,563],
[11],[2],[15,918],[13,451],
[17],[0],[15,905],[13,414],
[17],[2],[16,110],[13,666],
[29],[0],[16,106],[13,658],
[29],[2],[16,001],[13,566],table.hline())]]

All twelve comparisons agree. There are 1,629 candidate cofactors in I and 1,234 in II before counting the multipliers. At this scale the least-factor thresholds are below five. The cofactor enumeration excludes five because the residue classes are units modulo thirty. The comparisons use integer powers at every boundary.

For (191) also use trial values $D=37$ and $Z=256$, restricting the grouped comparison to $37<p<=256$. In that range the prime quotients and the allowed two-prime quotients all exceed the trial roughness threshold in their least prime. Enumerating them by division of each actual neighbor gives the same count for each $p$ as adding the corresponding multiplier counts.

These checks test the finite grouping only. Neither the sieve estimates at the moving thresholds nor the inequalities needed to reverse (188) or (189) follow from this sample.
#pagebreak()
= What the law for prime predecessors determines

The stronger result in [6] concerns the unrestricted example in (98). By [6, Theorem 1.1 and (1.3)], for fixed $v>=1$ the limiting proportion of primes $p<=x$ with $P^+(p-1)<=x^(1/v)$ is $rho(v)$. Here $rho$ is the Dickman function of page 19. On $1<=v<=2$ it equals $1-log v$. Consequently the predicted value of the lower limit in (98) from that theorem is the actual limit
#eq(197)[$ 1-rho(2)=log 2. $]
For the varying threshold, first restrict to $eps x<p<=x$. The difference of the two logarithmic thresholds is $O_eps(1/log x)$. Use continuity of the limiting distribution and then let $eps$ decrease to zero. The direct argument on pages 32–41 makes no use of [6].

The passage to the selected population in (97) involves two changes. The shift has magnitude two and the conditioning event has relative size of order $l/L$ among primes. Even an analogue of (197) at that shift, with an unspecified $o(1)$ error, would not supply the relative estimate. More generally, changing a bounded statistic of modulus at most one on a fraction $theta$ of a population can change its average by at most $2theta$. The proportion of a fixed number of rough factor slots here tends to zero.

There is an additional issue with using the marked estimate [6, Theorem 3.1] directly. Its marking groups (3.2) lie below $exp(2L^0.2)$ and its weight (3.4) vanishes if a group is empty. Every input rough through $D$ misses all these groups for large $X$. Moving the marks to a midpoint changes the observable. A primality condition on the neighbor of that midpoint does not satisfy the required invariance under multiplying the midpoint by a marking prime. Hence the cited marked estimate by itself does not estimate (188).
#pagebreak()
= Keeping all the ranks in a least-prime count

We use a different selection of the quotients to obtain an estimate on actual pairs with a common prime. This section pools the three classes before applying a distribution theorem. Fix $h=2$ or $-2$, let $Y=2X$, and put
#eq(198)[$ v=163/25, quad y=Y^(1/v), quad
 calZ=SS X/L^2, quad SS=2 product_(r>2)(1-1/(r-1)^2). $]
Products indexed by $r$ in this section are over primes. The relation with (96) is $calZ simt 3 U$, since $SS=45 S/32$. Let $T$ count pairs $m,m+h$ of primes in $(X,Y]$. For each prime $p>y$, define
#eq(199)[$ calN_p=\{n>1:P^-(n)>p, quad p n,p n+h in (X,Y]\}, $]
#eq(200)[$ A_p=\{n in calN_p:p n+h " is prime"\}, quad E=sum_p abs(A_p). $]
The symbols in (198)–(200) will be local to this section and the next. The factor $p$ is the unique least prime of $p n$. No primality condition is imposed on the quotient. There are no such rows for $p>=sqrt(Y)$.

Let $omega$ denote Buchstab's function, with $omega(t)=1/t$ on $[1,2]$ and $(t omega(t))'=omega(t-1)$ for $t>2$. Use
#eq(201)[$ w(u)=omega((1-u)/u)/u, quad g(u)=w(u)/u, quad
 M=integral_(1/v)^(1/2) g(u) dt u. $]
These continuous weights are bounded above and bounded away from zero on the indicated compact interval. Write $u_p=log p/log Y$.
#pagebreak()
== A numerical comparison for the full count

*Theorem 13.* With
#eq(202)[$ C=3.5 log(4v/7-1), quad b=(30 S)/(8 L), $]
one has
#eq(203)[$ (T+E)/calZ>= C-o(1), quad T/calZ<=3.5+o(1). $]
The number $N$ of possible edges $(p,n)$ in (199) satisfying $gcdop(p n+h,30)=1$ obeys
#eq(204)[$ N simt 3/8 X/L M, quad b N simt M calZ. $]
In particular
#eq(205)[$ liminfd E/(b N)>= (C-3.5)/M >0.00358. $]
On every sequence with $T=o(calZ)$ the lower bound in (205) increases to $C/M>1.3190$.

Here and below the numerical references are deterministic normalizing constants. To see why this ratio is useful, every success in (200) has a composite $p n$. If intervals without twins persist, counting all such successes by the least prime would have to produce a large excess. We will retain that excess after requiring two distinct successes in a short interval and then four distinct successes with two common divisors.

== Proof of the sieve estimates

Let $R$ count $m$ in the same range with $m+h$ prime and $P^-(m)>y$. Apart from $O(X/y)$ multiples of repeated prime squares the alternative to $m$ prime is a unique representation (199) with $n>1$. Thus $R=T+E+o(calZ)$.

Sieve the translate of the prime variable at the odd primes. The local density is $1/(r-1)$ and the product is asymptotic to $SS exp(-gamma)/log y$. At level $X^theta$, $theta<4/7$ sufficiently close to $4/7$, the lower linear coefficient in units of $calZ$ is
#eq(206)[$ 2/theta log(theta v-1), $]
since $2<theta v<4$. The fixed shift is unrestricted by any residue selection at this step.
#pagebreak()
== Distribution in the separated sieve remainders

We specify the use of the higher level in (206). Take Iwaniec's separated remainder theorem [7, Theorem 4] at index one, as in [9, pp. 116–119] with the prescribed divisor equal to one. Its lower weight is a lower bound for the sifted count. For fixed sufficiently small $eps>0$ the error in its sieve function is $O(eps)+o(1)$. With $D_0=X^theta$, its remainder has a short part and a bounded number, depending on $eps$, of sums on products
#eq(207)[$ d p_1 … p_j, quad d<D_0^eps, quad
 D_i<=p_i<D_i^(1+eps^9). $]
The short parts use primes below $D_0^(eps^2)$ and the ordered lower endpoints $D_i$ are at least that large. The support conditions in [7, p. 311] imply
#eq(208)[$ D_1 … D_(i-1) D_i^2 <=D_0 $]
at every slot. At a missing cubic test use the preceding test and the decreasing order, using $D_1<=sqrt(D_0)$ at the start.

For any split of $D_0$ into two capacities, (208) allows the next slot to go into one of them, since the unused capacities have product at least $D_i^2$. Enlarge the two capacities by the exponent $1+eps^9$ and assign $d$ first to the larger side of any split of the enlarged total $D_0^(1+eps^9+eps)$. The remaining capacities suffice for the slots. Choose $eps$ so that this total is at most $X^(4/7-c_0)$ for a fixed $c_0>0$.

Coincident slots cost $O(X^(1-c))$ for some $c>0$ at fixed parameters, by the square divisor bound starting at $D_0^(eps^2)$ with a divisor power loss. For distinct slots, color the primes in $j$ colors, require slot $i$ to have color $i$, then average and multiply by $j^j$. In each coloring a product on either side of the split has a unique decomposition and coefficient bounded by one.
#pagebreak()
== Prime counts and the reference measure

The resulting sequence is well factorable for every split. Apply the Bombieri–Friedlander–Iwaniec theorem [8, Theorem A] in the fixed class $h$ at both ends of the prime interval. Translating endpoints by $h$ costs at most a bounded number of prime inputs with a divisor power loss. The estimates survive the fixed number of boxes and the coloring average. Take limits first in $X$, then in $eps$, then in $theta$. This proves the lower estimate in (203). For the upper bound sieve to $Y^(1/5)$ with the same level. The upper coefficient tends to $2/(4/7)=3.5$ since $5theta<3$. This also bounds the twins.

To count the potential edges, begin with all integers $m$ rough through $y$. Their number in the dyad is asymptotic to $v omega(v)X/L$. Removing the primes subtracts $(1+o(1))X/L$. The same count in each unit class modulo thirty has fraction $1/8$. For completeness, decompose into the finitely many possible ranks. For the prime rank use the prime number theorem in progressions. At each other rank fix all but the largest prime and use the same theorem on its interval in one reduced class. The upper endpoint when the interval is nonempty exceeds $y$, so by the classical absolute error and reciprocal summation on the other factors the total error is $o(X/L)$. Repeated factors are negligible. Ordinary reciprocal summation gives (172) without marks at each rank.

To check the sum of these coefficients, put $B(t)=1$ on $[0,1]$ and for $t>1$ set
#eq(209)[$ B(t)=1+integral_1^t B(s-1)/s dt s. $]
The rank recursion on page 61 gives total $B(v-1)=v omega(v)$. Also the substitution $t=1/u-1$ gives $M=integral_1^(v-1) omega(t) dt t=B(v-1)-1$. Of the eight unit classes exactly three have $m+h$ a unit. This proves (204) and the qualitative assertions of Theorem 13.
#pagebreak()
== Constants and a comparison with a single prime row

With the normalization of (198)–(202) we have
#eq(210)[$ 2.66070<M<2.66073, quad C>3.50955680, $]
#eq(211)[$ C/M>1.31902, quad (C/M)^2>1.7398, quad
 (C/M)^4>3.0269. $]
For (209) use $n=200000$ equal cells per unit and integer units of $10^(-11)$. Starting with the constant one, update the entire grid with the right side of (209) five times. Each update extends exact validity by one unit. For a cell $[(j-1)/n,j/n]$, $j>n$, use the lower value at index $j-1-n$ divided by $j$ and the upper value at $j-n$ divided by $j-1$, rounding down and up. Monotonicity proves the enclosures by induction. For $C$ use the positive series in (123) with forty terms. The ratio bounds use the integer enclosures before rounding. This proves the remaining numerical assertions. #fin

There is a direct link to the preceding composite tests. In case I of Theorem 11 let $G_p=F_p-E_p$ be as on page 65. This includes a prime quotient and some products of two primes. For $Y^(1/v)<p<=Z$ these quotients all have least prime above $p$. Thus within the same class
#eq(212)[$ G_p<=abs(A_p), $]
where on the right only the corresponding residue is counted. If $p>Y^(1/3)$, equality holds on that class. Then $n<=Y/p<p^2$, so every quotient with least factor above $p$ is prime. For smaller $p$ extra rough products enter. We use the pooled estimate (203) directly, since (212) alone would not give its stronger ratio.
#pagebreak()
= Pairs and rectangles in short intervals

Use the sets $A_p$ of (200) with both input positions in $(X,Y]$. Write $H=ceil(L^2 l)$, $K=ceil(L^3 l)$ and $k_J(d)=(1-abs(d)/J)_+$. For ordered distinct quotients in the same residue class modulo thirty put
#eq(213)[$ P_X=sum_p 1/(w(u_p))
 sum_(n!=n' in A_p,n equiv n' "mod" 30) k_H(n-n'). $]
For the rectangle take ordered distinct $p,p'$ in the same class modulo thirty and ordered distinct $n,n'$ in the same class modulo thirty. Define
#eq(214)[#smallfrm[$ R_X=sum_(p!=p') (k_H(p-p'))/g(u_p)
 sum_(n!=n' in A_p inter A_(p')) k_K(n-n'), $]]
with both congruence restrictions understood. The two quotient windows are different in (213) and (214). Define deterministic comparison values
#eq(215)[$ P_0=(b N)^2/(3 X M/H), quad
 R_0=(b N)^4/(N^2 dot 24 X L M/(H K)). $]
Here $N$ is the actual number of candidate positions from (204), before testing primality of $p n+h$.

*Theorem 14.* With $z_X=E/(b N)$,
#eq(216)[$ P_X/P_0>=z_X^2-o(1), quad R_X/R_0>=z_X^4-o(1). $]
In particular, on any sequence with $T=o(calZ)$,
#eq(217)[$ liminfd P_X/P_0>1.7398, quad
 liminfd R_X/R_0>3.0269. $]
Both ratios have absolute upper bounds, proved below. A sufficient test is $P_X<=1.739 P_0$ or $R_X<=3.026 R_0$ on unboundedly many dyads for one sign $h$. The constants in (215) serve as normalizations, without any independence assumption.
#pagebreak()
== Distinct quotients with one prime fixed

Partition the integers into consecutive blocks of $H$ integers. Fix an origin for now. In each prime row use a separate cell for each block and each residue of $n$ modulo thirty giving an allowed product. Let $d_i$ be its number of successes. The sum of the $d_i$ is $E$. Each prime row allows three residue classes. The number of blocks meeting the interval for $n$ is at most $X/(p H)+2$. Thus, writing $p(i)$ for the corresponding prime, we have
#eq(218)[$ sum_i w(u_(p(i)))<= (3+o(1)) X M/H. $]
Indeed the contribution of the extra blocks is $O(sqrt(Y))$, and the prime reciprocal sum weighted by $w$ tends to $integral_(1/v)^(1/2) w(u) dt u/u=M$.

By Cauchy's inequality and the uniform positive lower bound for $w$,
#eq(219)[$ sum_i (d_i(d_i-1))/w(u_(p(i)))
 >=E^2/((3+o(1)) X M/H)-O(E). $]
Here $E ll X/L^2$ by the ordinary upper linear sieve applied to $R$ on page 70. Since $P_0 asymp X H/L^4$, the diagonal error is $o(P_0)$.

Choose the block origin uniformly among the $H$ possibilities. Two integers are in the same block with probability $k_H$ of their difference. Averaging (219) proves the first inequality of (216).

The prime here is the common least factor, while $n$ and $n'$ run over integers with no prime divisor through it. In [10] the moving elements are prime multipliers. Keeping all ranks in the quotient gives a different pair count. It avoids any need for a prime number theorem inside individual blocks of logarithmic length.
#pagebreak()
== A finite inequality for the rectangle

Partition the two axes into blocks of lengths $H$ and $K$ respectively, at arbitrary origins. Within each block pair take the twenty-four pairs of unit residues for which $p n+h$ is a unit modulo thirty. There are eight choices for the first residue and three for the second.

For one such cell let $a$ be the number of distinct rows and $d$ the number of distinct columns meeting the candidate set. Disregard empty cells. Make a zero-one matrix on these rows and columns by entering one exactly at the successes of (200), including zeros at positions outside the candidate set. Let $e$ be its number of ones and $r$ the number of ordered rectangles with both rows distinct and both columns distinct. We have
#eq(220)[$ e<=d+a sqrt(d)+sqrt(a d) r^(1/4). $]
Indeed let $c_(i j)$ count common neighbors of two distinct rows and put $s=sum_(i!=j)c_(i j)$. Counting by columns and then applying Cauchy's inequality on row pairs gives
#eq(221)[$ e^2/d-e<=s, quad s^2<=a^2 (r+s). $]
Thus $s<=a^2+a sqrt(r)$, and $e<=d+sqrt(d s)$ proves (220). This step removes both kinds of repetition before taking a fourth root.

Write $a_i,d_i,e_i,r_i$ for the cell data. For a prime block let $u_i$ be the logarithmic exponent of its leftmost integer, clipped to $[1/v,1/2]$. Put $g_i=g(u_i)$. On the block $g_i/g(u_p)=1+o(1)$ uniformly, since the block length is $o(y)$ and $g$ is continuous and positive. Hölder's inequality gives
#eq(222)[#smallfrm[$ sum_i sqrt(a_i d_i) r_i^(1/4)
 <= (sum_i r_i/g_i)^(1/4)
 (sum_i a_i d_i)^(1/2)(sum_i g_i)^(1/4). $]]
#pagebreak()
== Counting the cells without short prime asymptotics

The following estimates are uniform in the origins.
#eq(223)[$ sum_i a_i ll X/K, quad sum_i d_i ll X/H, $]
#eq(224)[$ sum_i a_i d_i=N+o(N), quad
 sum_i g_i<=(24+o(1)) X L M/(H K). $]
For the first estimate count the quotient blocks met by each prime as in (218). For the second, every active quotient satisfies $P^-(n)>y$ and $n<=Y/y$. Its reciprocal sum over this population is bounded by the Euler product over $y<r<=Y$. For fixed $n$ there are at most $X/(n H)+2$ prime blocks meeting its range and at most eight choices of prime residue. This proves (223).

In the product of the row and column sets within a cell, an additional position beyond the candidate set either violates an interval endpoint or has $P^-(n)<=p$. The endpoint error lies in strips of width
#eq(225)[$ O(Y H/y+sqrt(Y) K+H K+1) $]
in the value of $p n$, by comparison with a candidate in the same cell. Even counting all divisor representations, this costs $o(N)$ by the divisor bound. For a failure of the least-prime condition, some other row of the same cell gave an admissible position in the same column. Thus $n$ is divisible by a prime $r$ with $p-H<=r<=p$. Counting all such possibilities gives at most
#eq(226)[$ ll sum_(y<p<=sqrt(Y)) (H+1) Y/p^2 ll (H+1)Y/y=o(N), $]
since the endpoint strips can already be removed. This proves the first part of (224).

For the last estimate in (224), a block beginning at $P$ meets at most $(1+o(1))X/(P K)+2$ quotient blocks, by the variation of $X/P$ and $Y/P$. Sum this bound with factor $24g_i$. The logarithmic Riemann sum has main integral $M$ and the extra blocks cost $O(sqrt(Y)/H+1)$.
#pagebreak()
== Averaging the rectangle inequality

The first two terms of (220) have total
#eq(227)[$ ll X/H+sqrt((X/K)N)=o(X/L^2), $]
by (223)–(224) and Cauchy's inequality. This is the reason for the extra factor $l$ in each length. From (220) and (222) we obtain
#eq(228)[#smallfrm[$ E<=o(X/L^2)+(sum_i r_i/g_i)^(1/4)
 (N+o(N))^(1/2)((24+o(1))X L M/(H K))^(1/4). $]]
Rearrange first, replacing the difference from the additive error by its positive part. Then average independently over the origins. The probability of simultaneous containment of a pair on each axis is $k_H(p-p') k_K(n-n')$. The uniform comparison of $g_i$ with $g(u_p)$ proves the second inequality in (216). By (203)–(205) and (211) this proves (217).

== A multiplicative identity among four shifted primes

Put $p_1=p$, $p_2=p'$, $n_1=n$, $n_2=n'$ and $q_(i j)=p_i n_j+h$ in a rectangle of positive weight. Then
#eq(229)[$ (q_(11)-h)(q_(22)-h)=(q_(12)-h)(q_(21)-h). $]
All four prime values are distinct, since their products before translation have specified unique least primes and the two quotients differ. They are larger than either row prime, so there are six distinct primes including $p,p'$.

Each quotient is coprime to both row primes. Also $gcdop(n,n')=1$, since a common prime would exceed $y$ but divide the nonzero difference of magnitude below $K$. Thus
#eq(230)[$ p_i=gcdop(q_(i 1)-h,q_(i 2)-h), quad
 n_j=gcdop(q_(1 j)-h,q_(2 j)-h). $]
In particular (214) has no hidden multiplicity for a fixed ordered array of the four primes.
#pagebreak()
= The residue correction in the fourth moment

For integers $m$ we have already fixed the classes modulo thirty. At a prime $r>5$ the test $p n+h$ prime forbids one entry in each row and column of the unit classes. The four tests in a rectangle are dependent at this prime.

*Theorem 15.* In the notation of Theorem 14 put
#eq(231)[$ Gamma=product_(r>5) (1+1/(r-2)^3). $]
Then
#eq(232)[$ R_X/R_0>=Gamma z_X^4-o(1). $]
In particular, $R_X<=3.026 Gamma R_0$ on arbitrarily large dyads at either sign implies infinitely many twin primes. Even the upper bound $3.059 R_0$ suffices. The product through 47 times $3.0269$ exceeds $3.0599$.

The proof must account for sparsity in the short blocks. We use no equidistribution of prime residues on either short axis. Two features of the argument are needed. First, a restriction to a fixed number of residue classes can be made before the fourth moment without paying for all the repeated-row terms. Second, averaging can be done separately in the two axes by concavity, after taking a larger rectangular cover of the product interval.

== A finite matrix for the local conditions

Fix $Q$ a product of distinct primes greater than five, and write $t=ph(Q)$. All candidates have both coordinates units modulo $Q$ for large $X$. On the units define the $t$ by $t$ matrix
#eq(233)[$ B_(i j)=ind_(gcdop(i j+h,Q)=1). $]
In each prime coordinate a column permutation gives the all-ones matrix minus the identity of size $r-1$. Thus $B$ is a tensor product up to permutations. At one coordinate the singular values are $r-2$ once and one with multiplicity $r-2$.
#pagebreak()
== A dual matrix supported on the residue classes

Write $calN(A,p)$ here for the Schatten $p$ norm, the $l^p$ norm of the singular values. Let $d_0=product_(r divides Q)(r-2)$ and let $Gamma_Q$ denote the corresponding finite product in (231). The calculations on page 79 give
#eq(234)[$ sum_(i,j) B_(i j)=t d_0, quad
 calN(B,4)^4=d_0^4 Gamma_Q. $]
The matrix $B B^T B$ has the same value at every allowed entry by permutation symmetry at each prime. Taking the inner product with $B$ shows that value is $calN(B,4)^4/(t d_0)$. Define
#eq(235)[$ F=(t d_0)/(calN(B,4)^4) B B^T B. $]
Then $F$ equals one on every allowed entry. Its values at the forbidden entries may be nonzero. From the singular values,
#eq(236)[$ calN(F,4/3)=t Gamma_Q^(-1/4). $]

For a short cell let $A$ be its zero-one success matrix. Write $a_i,d_j$ for numbers of rows and columns in the unit classes at $Q$, and $D_a,D_d$ for the corresponding diagonal matrices. Form the normalized incidence matrices $U,V$ for the two lists, each column an indicator of a class divided by the square root of its size, or zero if empty. The compression $C=U^T A V$ has entries equal to the counts between classes divided by $sqrt(a_i d_j)$ when the sizes are positive. Hence the edge count satisfies
#eq(237)[$ e=langle C,D_a^(1/2) F D_d^(1/2) rangle
 <=calN(C,4) Phi(a,d), $]
where $Phi(a,d)=calN(D_a^(1/2) F D_d^(1/2),4/3)$. Use the real matrix inner product and Hölder's inequality for singular values. This holds for any submatrix obtained by setting selected rows to zero, keeping the original normalizing sizes.
#pagebreak()
== Removing repetitions in the compressed matrix

Denote the total row and column counts in the cell by $a_*,d_*$. Fix $0<eta<1/t$. Discard the successes in row classes of size less than $eta a_*$. Use $A'$ for the remaining matrix and $C'=U^T A' V$. Let $e,r$ be the original edge and ordered rectangle counts. We have
#eq(238)[$ calN(C',4)<=r^(1/4)+sqrt(a_*)+sqrt(e/(eta a_*)). $]
Empty cells are omitted. To prove it, the square of the left side is the Frobenius norm of $C'C'^T$. Since $V V^T$ is a projection this is at most the Frobenius norm of $U^T A'A'^T U$, by monotonicity for positive semidefinite matrices.

Split $A'A'^T$ into its diagonal and off-diagonal parts. After compression the diagonal gives a nonnegative diagonal matrix of mean degrees in the retained classes, of trace at most $e/(eta a_*)$. Orthogonal compression does not increase the Frobenius norm of the off-diagonal part. Before compression the square of that norm is at most $r+s$, with $s$ as in (221). Since $s<=a_*^2+a_* sqrt(r)$ the norm is at most $sqrt(r)+a_*$. Adding the two bounds and taking a square root proves (238).

The dual norm always satisfies
#eq(239)[$ Phi(a,d) ll_Q sqrt(a_* d_*), $]
by comparing with the Frobenius norm in dimension $t$. Thus the two error terms in (238) cost at most a constant depending on $Q,eta$ times
#eq(240)[$ a_* sqrt(d_*)+sqrt(d_* e). $]
Summing these errors uses only the totals of row and column counts. In particular we need not bound the sum of squares of the uncompressed row degrees in the shorter direction.
#pagebreak()
== Averaging the dual cost

For fixed column counts the function
#eq(241)[$ Phi(a,d)^(4/3)
 =trc((D_d^(1/2) F^T D_a F D_d^(1/2))^(2/3)) $]
is concave in $a$. Indeed the matrix inside the power is positive semidefinite and linear in $a$. For completeness diagonalize the average matrix. In that basis apply scalar concavity to each average diagonal entry. For each constituent matrix its diagonal entries are convex combinations of its eigenvalues with a doubly stochastic matrix of weights. A second application of scalar concavity gives a lower bound by the trace of its power. Summing proves the assertion. Transposition proves concavity in $d$ separately.

Suppose the fine cells form the product of $I$ row blocks and $J$ column blocks, with all combinations present, including empty ones. Then
#eq(242)[$ sum_(i,j) Phi(a_i,d_j)^(4/3)
 <=I J Phi(overline(a),overline(d))^(4/3), $]
where the bars denote the two separate averages of the vectors. This is successive Jensen in the two axes. If the aggregate counts are equidistributed up to relative $o(1)$ in each class, (236) and continuity give
#eq(243)[#smallfrm[$ sum_(i,j) Phi(a_i,d_j)^(4/3)
 <=(Gamma_Q^(-1/3)+o(1)) (I J)^(1/3) (a_"tot" d_"tot")^(2/3). $]]
Here $a_"tot",d_"tot"$ are the total counts over the corresponding individual axes. A componentwise upper bound by a uniform vector gives the same conclusion with upper totals, since increasing a diagonal weight only increases the trace in (241), or its transposed form.

We construct the larger product blocks next. Their sole purpose is to enable (242) without assuming any information about the residue counts in a block of length $H$ or $K$.
#pagebreak()
== Larger product blocks

Fix $0<eps<1/10$. Split $y<p<sqrt(Y)$ into successive intervals with left endpoints $P=y(1+eps)^j$ and right endpoints $(1+eps)P$, permitting the final interval to extend past the endpoint. For each interval use the full quotient range
#eq(244)[$ X/((1+eps)P)<n<=Y/P, quad P^-(n)>P. $]
All candidate edges are covered. Keep only actual successes in the matrix, assigning each prime row to just one interval and putting zeros elsewhere. Split each axis by the original fine blocks and the residues modulo thirty, allowing partial end blocks. Any ordered rectangle counted in a split cell belongs to the original fine cell.

For a single allowed residue pair modulo thirty, the row count and an upper bound for the column count in this larger product block are, with $u=log P/log Y$,
#eq(245)[#smallfrm[$ (1+o(1)) (eps P)/(8 u L), quad
 (1+O(eps)+o(1)) X w(u)/(8 P L). $]]
The same bounds divided by $t$ hold for each unit residue on each axis modulo $Q$. The prime axis uses the prime number theorem in the fixed progressions. On the other axis use the finite rank count of page 72 with threshold $P$. Measured in units of $log P$ the logarithm of the endpoint is $(1-u)/u$. The local density is $omega((1-u)/u)/(u L)$ and each unit class modulo $30Q$ receives fraction $1/(8t)$.

For uniformity one may pass along any sequence with $u$ converging in $[1/v,1/2]$. For ranks above one the simplex boundaries have zero measure and the ordinary reciprocal sums converge by bracketing with fixed intervals. At the prime rank counting all primes of the interval is an upper bound even when its lower endpoint falls below $P$. This handles the endpoint $u=1/2$ as well. Compactness gives the uniform upper estimate for fixed $eps,Q$.
#pagebreak()
== Summing the product blocks

Let $N^+$ be the sum of the products of the two upper totals (245) over the larger blocks and the twenty-four allowed pairs. Let $G^+$ be the sum of $g(u)$ over all the constituent fine cells, including those with empty axes. As $X$ grows at fixed $eps$,
#eq(246)[#smallfrm[$ N^+<=(1+O(eps)+o(1)) N, quad
 G^+<=(1+O(eps)+o(1)) 24 X L M/(H K). $]]
Indeed the logarithmic step is $log(1+eps)/log Y$. The product of the two bounds in (245) is at most $(1+O(eps)+o(1)) eps X g(u)/(64 L^2)$. The number of fine cells for a residue pair is bounded by
#eq(247)[$ (eps P/H+2)((1+O(eps))X/(P K)+2). $]
This gives (246) by summation. It also gives the bounds $sum a_* ll X/K$, $sum d_* ll X/H$ by applying the opposite block counts to (245), with bounded constants in the limit. Thus (240) sums to $o(X/L^2)$ at fixed $Q,eta,eps$ by Cauchy's inequality and $E ll X/L^2$.

Use $g_i=g(u)$ at the larger block. Its ratio to the actual weight $g(u_p)$ tends to one uniformly. From (243), multiplying by $g_i^(1/3)$ and using Hölder across the larger blocks, we obtain
#eq(248)[#smallfrm[$ sum_i g_i^(1/3) Phi(a_i,d_i)^(4/3)
 <=(Gamma_Q^(-1/3)+o(1)) (G^+)^(1/3) (N^+)^(2/3). $]]
Apply (237) to the retained successes and then (238), (240), (248). With $R^*=sum_i r_i/g_i$ their number is at most
#eq(249)[#smallfrm[$ o(X/L^2)+(Gamma_Q^(-1/4)+o(1))(R^*)^(1/4)(G^+)^(1/4)(N^+)^(1/2). $]]
#pagebreak()
== The discarded rows

In any cell the discarded rows are at most $t eta a_*$ in number. Apply (220) to them with all columns retained. The additive terms are summably negligible as on page 78. In (222) their product mass is at most $t eta N^+$. Thus their count is at most
#eq(250)[#smallfrm[$ o(X/L^2)+sqrt(t eta) (R^*)^(1/4)(G^+)^(1/4)(N^+)^(1/2). $]]
Adding (249) and (250), rearranging as in (228) and averaging the two origins give
#eq(251)[#smallfrm[$ R_X/R_0>=
 (1-O(eps)) (Gamma_Q^(-1/4)+sqrt(t eta))^(-4) z_X^4-o(1). $]]
The use of $R_X$ on the left is permissible because splitting fine blocks at the larger boundaries can only lose rectangles. The weight comparison is uniform and $z_X$ is bounded. Send $X$ to infinity first, then $eta$ and $eps$ to zero at fixed $Q$, then let $Q$ contain each fixed prime above five in turn. The product converges absolutely. This proves (232). #fin

This factor is the exact fourth-moment correction at the specified small primes in the uniform residue model. At a single $r$, for four independent uniform units specifying two row and two column residues, the number of allowed rectangles with repetitions is
#eq(252)[$ (r-2)^4+(r-2). $]
This is the trace used in (234). Dividing by the total $(r-1)^4$ and then by the fourth power of the individual success probability $(r-2)/(r-1)$ gives $1+1/(r-2)^3$. The proof of (232) uses the residue exclusions and long-interval counts. It does not require independent prime events.
#pagebreak()
= Upper bounds for specified gaps

The counts in Theorem 14 have the following unconditional orders.
#eq(253)[$ P_X asymp X H/L^4, quad R_X asymp X H K/L^7. $]
The lower bounds follow from (205), (215) and (216). They use the strict difference $C-3.5>0$. To prove the upper bounds and describe how widely the counts are distributed, consider a fixed pair of nonzero signed gaps $a=p'-p$, $d=n'-n$ in (214). Put
#eq(254)[$ J(t)=product_(r divides abs(t),r>100)(1-8/r)^(-1). $]
A gap with a nonzero count must be divisible by thirty. Ignoring the triangular weights, the number of ordered rectangles at those gaps is
#eq(255)[$ ll X/L^7 J(a) J(d). $]
For a fixed nonzero gap $d$ in (213) the number of triples $(p,n,n')$ is $O(X J(d)/L^4)$.

Indeed put $p$ in a dyadic interval of scale $P$ and $n$ in an interval of length $O(X/P)$ containing all its possibilities. Both scales exceed $X^0.15$ up to absolute factors. Write the two integer variables as $s,t$. Every rectangle avoids all prime factors through $X^0.0005$ in the eight forms
#eq(256)[#smallfrm[$ s, s+a, t, t+d, quad
 (s+i)(t+j)+h quad (i in \{0,a\},j in \{0,d\}). $]]
At a prime $r>100$ not dividing $a d$, the number of forbidden residue pairs modulo $r$ is $8r+O(1)$. Each of the four lines has $r$ points and each of the four translated hyperbolas has $r-1$. Two distinct hyperbolas intersect in at most two points, by subtracting their equations. A line in the list meets each hyperbola in at most one point. Omit the primes dividing $a d$ for the upper bound.
#pagebreak()
== A two-variable upper square

Let $g_r$ be the local forbidden proportion for the primes retained in (256). Write $omega_0(b)$ for the number of distinct prime factors. For a squarefree sieve index $b$ the number of forbidden combinations at all its primes is at most $8^(omega_0(b))b$. Counting in the box has error at most
#eq(257)[$ O(8^(omega_0(b))(P+X/P+b)). $]
This follows by multiplying the two one-dimensional progression counts for each residue pair. Use the square in (112) with $Q=X^0.02$, sieving through $X^0.0005$. The sum of the errors through $Q^2$ with the divisor weights is $O(X^(0.9))$, since $P+X/P ll X^0.85$ on these dyads.

Under the normalized Euler product for the denominator, the mean of $log b$ is at most $0.004 L+O(1)$ by $g_r<=8/r$. A fixed fraction of the mass remains below $Q$. The reciprocal of the untruncated product is bounded above by
#eq(258)[$ ll L^(-8) J(a) J(d), $]
since $g_r=8/r+O(1/r^2)$ away from the omitted primes. Thus the count per box is $O(X L^(-8) J(a) J(d))$. Summing $O(L)$ boxes proves (255). For pairs use the five forms $s,t,t+d,s t+h,s(t+d)+h$ instead. The same argument has exponent five before summing boxes and four after.

For every fixed $j>=1$,
#eq(259)[$ sum_(1<=t<=W) J(t)^j ll_j W. $]
Expand the product as a nonnegative divisor sum. The reciprocal series converges because each nonconstant local coefficient is $O_j(1/r)$. Summing (255) and the pair bound proves (253), since the weights in (213)–(214) are bounded.
#pagebreak()
== Removing exceptional gaps

For any collection $calD$ of the possible signed gap pairs, (255) and (259) give
#eq(260)[$ (R_X(calD))/R_0 ll sqrt(abs(calD)/(H K)), $]
where the numerator restricts (214) to those pairs. For any set $calB$ of quotient gaps in (213),
#eq(261)[$ (P_X(calB))/P_0 ll sqrt(abs(calB)/H). $]
Both estimates follow by Cauchy's inequality with the second moments in (259). The collections can depend on all the observed counts.

As a consequence, a positive proportion of the $O(H K)$ gap pairs support rectangles at either sign, without assuming anything about $T$. In fact there are constants $c_1,c_2>0$ such that at least $c_1 H K$ gap pairs each support at least $c_2 X/L^7$ ordered rectangles for all sufficiently large $X$. Choose $c_2$ small enough that counts below this value cannot cover half the lower bound in (253), and apply (260) to the rest. The same conclusion holds for pairs with $H$ gaps and scale $X/L^4$.

In the sufficient tests one may discard any $o(H K)$ gap pairs or any $o(H)$ single gaps respectively while retaining the bounds $3.026 Gamma$ and $1.739$. The slack in (211) absorbs the discarded contribution.

The remaining task is quantitative. For example, the required estimate for the rectangle sum on those ordinary gaps is
#eq(262)[$ R_X("retained")<=3.026 Gamma R_0 $]
on unboundedly many dyads at either sign. The upper sieve counts the right order of configurations but its constant does not establish (262). The gap restriction removes individual exceptional families, while the incidence argument requires a proportion of all gap pairs. Neither bound assumes that the four translated primality conditions factor.
#pagebreak()
== Arithmetic checks for the paired counts

At $X=2^21$ one has $H=568$ and $K=8260$. For each sign we enumerated every least-prime row in (199). Factorization of the neighbor of each prime independently gives the same count $E$. For a rectangle count only $p<p'$ and $n<n'$ and impose the same-class restrictions, with both triangular factors positive. The last column restricts the preceding count to coprime columns.
#align(center)[#text(size:11.6pt)[#table(columns:5,align:right,stroke:none,inset:(x:7pt,y:4pt),
table.hline(),[Shift],[$N$],[$E$],[Rectangles],[Coprime],table.hline(),
[$+2$],[122,619],[30,120],[6,005],[6,004],
[$-2$],[122,589],[30,193],[5,862],[5,860],table.hline())]]

For example the two rows $31,61$ and the columns $68087,68567$ at shift two give the prime array
#eq(263)[$ mat(2110699,2125579;4153309,4182589). $]
The column gaps at this trial scale can exceed $y$. This accounts for the need to check coprimality explicitly before using the full reconstruction (230). The argument that excludes such failures for large $X$ uses $K<y$.

The enumeration also checked the ordered rectangle formula in (221) and (220) on all 4,096 binary matrices with three rows and four columns. For every prime from seven through 47 and both shifts, direct multiplication verified the local fourth trace and the constant value of $B B^T B$ on allowed entries. Those finite residue factors give $Gamma_Q>1.01091435$. The grid checks for (210)–(211) give $2.66070322<M<2.66072824$ and $C/M>1.3190211$.

These are finite tests of the identities and constants. The counts in the table are unweighted and unordered in each axis. They cannot be substituted into (262).
#pagebreak()
= A comparison on unrestricted integer quotients

We return to the pairs in a rectangle and keep the quotient common to two rows. The quotient in the resulting correlation is unrestricted within an interval. We subtract a local term depending on the difference of the two primes indexing the rows. This gives a signed test which needs only the ordinary level of distribution one half in its derivation.

Here and through the end of this section reset $v=12$. Use $Y=2X$, $L=log X$, $l=log L$, $y=Y^(1/v)$ and the same $h in \{-2,2\}$, $T$, $SS$ and $calZ$ as in (198). Define
#eq(264)[$ K=ceil(L^3 l), quad P_*=sqrt(X) exp(-l^2), quad
 calP=\{p " prime":y<p<=P_*\}. $]
For $p in calP$ put $u_p=log p/log Y$ and $I_p=\{n in NN: X<p n,p n+h<=Y\}$, with both products before and after the translation required in $(X,Y]$. Write $I_(p r)=I_p inter I_r$ and $lambda(m)=P(m)log m$ for the prime indicator with logarithmic weight. For distinct $p,r in calP$ let
#eq(265)[$ SS(d)=SS product_(q divides abs(d),q>2) (q-1)/(q-2),
 quad d=r-p, $]
where $q$ runs over primes. Define
#eq(266)[#smallfrm[$ D_(p r)=sum_(n in I_(p r))
 (lambda(p n+h) lambda(r n+h)-SS(r-p)). $]]
All the differences in (265) are nonzero and even. No prime power, smoothness or least-factor condition on $n$ occurs in (266).

The sum of interest is over ordered prime pairs, with both signs of their difference and one fixed sign of the translation.
#eq(267)[$ D_X=sum_(p,r in calP,p!=r) u_p k_K(r-p) D_(p r). $]
#pagebreak()
== The aggregate estimate

Use the functions of (166), (201), (209) and the Dickman function $rho$. Put
#eq(268)[$ M=B(11)-1, quad A=2K_0(6)-M, quad tau=T/calZ, $]
#eq(269)[$ J=integral_2^12 omega(t-1) (1-omega(t-1) I(t/2-1)) dt t,
 quad I(s)=integral_0^s rho(a) dt a. $]

*Theorem 16.* For each fixed orientation,
#eq(270)[$ (L^2 D_X)/(SS^2 X K)>=(A-tau)_+^2/J-o(1). $]
Here $A>0.99927$, $J<1.23273$ and $A^2/J>0.81003$. The same lower bound holds if every term with $abs(r-p)<=L^2$ is deleted. In particular, define
#eq(271)[$ D'_X=sum_(p,r in calP,L^2<abs(r-p)<K) u_p k_K(r-p) D_(p r). $]
A sufficient estimate for infinitely many twins is
#eq(272)[$ D'_X<=0.810 SS^2 X K/L^2 $]
on unboundedly many dyads for one sign. Both $p$ and $r$ in this test are prime and widely separated compared with the fixed shift. The centered count concerns $p n+h$ and $r n+h$, whose separation is $abs(r-p)n$.

The comparison (270) is one-sided. An upper bound for $D'_X$ of order $X K/L$ follows by an upper sieve. The additional saving and the constant in (272) are significant. In particular the numerical difference between $0.81003$ and $0.810$ does not measure the distance from that upper sieve estimate.

We first prove a formula for the square of a sum over the prime indices at each integer $n$. Only the term with two prime tests will remain unevaluated in that expansion.
#pagebreak()
== The finite local model

Write $c_d(n)=sum_(e divides gcdop(d,n)) e mu(d/e)$ for a Ramanujan sum and set
#eq(273)[$ R=L^40, quad F(m)=sum_(d<=R) mu(d)/ph(d) c_d(m),
 quad Delta_p(n)=lambda(p n+h)-F(p n+h). $]
The bound $abs(F)<=R$ suffices whenever an error saves a fixed power of $X$. For a prime $q$, $c_q(m)=q ind_(q divides m)-1$.

Take $p,r in calP$, $0<abs(r-p)<K$, and abbreviate $a=h(r-p)$. Eventually $p,r>R$. For squarefree $d,e<=R$, averaging over the period of $n$ gives
#eq(274)[$ av_n c_d(p n+h)c_e(r n+h)=ind_(d=e)c_d(a). $]
A prime belonging to only one modulus gives mean zero. At a common prime the two excluded residues coincide precisely when that prime divides $a$. This gives the local average $q-1$ or $-1$ respectively.

If instead $n$ is uniform modulo $d$ subject to $gcdop(p n+h,d)=1$, then
#eq(275)[$ av_n c_d(r n+h)=mu(d)c_d(a)/ph(d). $]
At each prime remove the residue where the first linear form vanishes from a complete sum of mean zero. These two calculations have a common consequence. Define
#eq(276)[$ S_R(a)=sum_(d<=R) mu(d)^2 c_d(a)/ph(d)^2. $]
For the product of two model terms in (273), (274) gives total $abs(I_(p r)) S_R(a)$ up to an error bounded by a fixed power of $L$ per pair. Indeed a period has length at most $R^2$, the number of terms is at most $R^2$, and each weighted product has modulus at most one.
#pagebreak()
== The two mixed terms

For the product $lambda(p n+h) F(r n+h)$, apply the prime number theorem in progressions on average with moduli $p d$, $d<=R$. Every admissible class of $n$ in (275) yields one reduced prime class modulo $p d$. Consequently the main term for this pair is
#eq(277)[$ abs(I_(p r)) p/(p-1) S_R(a). $]
Rounding the endpoints of the prime interval costs a logarithmic power per pair. We use maximal Bombieri–Vinogradov in the interval endpoints and the residue. There are at most $d$ classes for each $d$ and at most $2K$ partners $r$ for each $p$. The modulus identifies $p$ as its largest prime factor. Since
#eq(278)[$ P_* R<=sqrt(X)L^(-B_0) $]
for every fixed $B_0$ eventually, all these costs are absorbed. In particular the sum of absolute errors in (277) is $O_B(X L^(-B))$ for every fixed $B$. The estimate uses logarithmically weighted primes, as follows also by partial summation. The other mixed term interchanges $p$ and $r$.

The infinite series in (276) equals $SS(r-p)$. At two the factor is two, and at odd primes the quotient of the factor for $q divides a$ by the one for $q ∤ a$ is $(q-1)/(q-2)$. Moreover,
#eq(279)[$ abs(S_R(a)-SS(r-p)) ll_eps R^(-1/2) abs(a)^eps. $]
Insert $d^(1/2)$ into the absolute Euler product. Away from $a$ the local excess is $O(q^(-3/2))$. At primes dividing $a$ the factors are $1+O(q^(-1/2))$, costing $O_eps(abs(a)^eps)$ together.

Since $abs(a)<=2K$ and $sum_(p in calP) 1/p ll 1$, extending the series and replacing the two prefactors in (277) and its reverse by one costs $o(X K/L^2)$ in aggregate.
#pagebreak()
== Averaging a square over short blocks

Partition the integers into blocks of $K$ consecutive integers at an arbitrary origin. Retain those meeting the real range $(y,P_*]$. Write $P_b$ for the left endpoint of block $b$ and put $u_b=log P_b/log Y$. End blocks can extend beyond this range. Write
#eq(280)[$ Q_b(n)=sum_(p in b inter calP,n in I_p) Delta_p(n), quad
 V_X=sum_b u_b sum_n Q_b(n)^2. $]
All these definitions use one fixed $h$.

For a diagonal $p=r$, the sum of the squared prime terms over all rows is $O(X L)$. Indeed a value $p n+h$ has at most twelve such representations by the size of $p$, and the sum of prime logarithms is $O(X)$. The model diagonal has complete mean $sum_(d<=R) mu(d)^2/ph(d) ll log(2R)$ by orthogonality. The interval errors are again bounded by a logarithmic power per row. Thus the whole diagonal in (280) costs
#eq(281)[$ O(X L)=o(X K/L^2). $]
This is where the slowly increasing factor in $K$ is used.

On distinct pairs, expanding (280) and applying (274)–(279) leaves (266), with total absolute error $o(X K/L^2)$ uniformly in the block origin. We may replace $u_b$ by $u_p$ before averaging. The error in this weight is $O(K/y)$, while trivial bounds for all unsimplified sums together cost at most $X$ times a fixed power of $L$. The probability that both indices are in the same block is $k_K(r-p)$ for a uniform origin. We obtain
#eq(282)[$ EE_"origin" V_X=D_X+o(X K/L^2). $]

This computation also proves $D_X>=-o(X K/L^2)$ without any assumption on the number of twins. It removes the lower order terms in the expansion using absolute progression errors only below the square root.
#pagebreak()
== The mean against the rough quotients

For this step only, require $P^-(n)>p$. We claim
#eq(283)[$ sum_(p in calP) sum_(n in I_p,P^-(n)>p) Delta_p(n)
 >=SS X/L (A-tau-o(1)). $]
Indeed, apply the lower linear sieve to the prime variable at ordinary level $X^(1/2-eps)$ and cutoff $y$. By (166)–(169), now over all odd sieving primes, the lower coefficient in units of $calZ$ tends to $2K_0(6)$. Subtract $T$ and remove repeated least factors as on page 70, at cost $O(X/y)$. The upper sieve gives $O(calZ)$ rows, so replacing each logarithm on the prime side by $L$ costs $o(X/L)$.

To remove $P_*<p<=sqrt(Y)$, observe that the quotient is prime since $p^3>Y$. For fixed $p$ the two forms $n,p n+h$ are simultaneously prime on at most $O(X/(p L^2))$ inputs by the upper sieve in (134). Their total logarithmically weighted contribution is $o(X/L)$, since
#eq(284)[$ sum_(P_*<p<=sqrt(Y)) 1/p ll l^2/L. $]

For the model term use the rough composite count $M X/L+o(X/L)$ from the same rank calculation as on page 72, this time with $v=12$ and without a residue restriction. Its count removed at the upper end is $o(X/L)$ by (284) and ordinary prime counting for the quotient. The next step is to show that the mean model weight on the retained count is $SS+o(1)$. This is an estimate for a single tested factorization and needs no approximation for pairs of primes.
#pagebreak()
== Evaluating the model on that population

For each $p$ in (264), all prime factors of a rough quotient exceed $p>R$. For every $d<=R$ the quotients are therefore units modulo $d$. They are equally distributed among those units up to absolute error
#eq(285)[$ O_B((X/p)L^(-B)) $]
per residue, for every fixed $B$. To prove this, order the prime factors of $n$ and fix all but the largest. The final prime ranges over an interval with lower endpoint at least $y$. Use Siegel–Walfisz in its prescribed unit class modulo $d$, then sum the reciprocal weights of the earlier factors. Their rank is bounded and their total reciprocal prime mass is bounded since the cutoff is a fixed power. Repetitions above $y$ have negligible cost by the square bound.

The mean of $c_d(p n+h)$ on unit residues is $mu(d)c_d(h)/ph(d)$ for squarefree $d$, by computing at each prime. Therefore the model multiplier is
#eq(286)[$ sum_(d<=R) mu(d)^2 c_d(h)/ph(d)^2=SS+o(1). $]
The summed errors in (285) absorb the number of residues and the number of terms. Now (283) follows by subtraction.

== Freezing each block

Use the common interval $I_b$ given by $X<P_b n<=Y$ and the common function $B_b(n)=ind_(P^-(n)>P_b)$ there. On passing to
#eq(287)[$ sum_b sum_(n in I_b) B_b(n) Q_b(n) $]
the change from the left of (283) is $o(X/L)$, uniformly in the origin. At one prime the interval discrepancy is $O(1+X K/p^2)$. A change of the least-factor test requires a divisor between $P_b$ and $p$, costing $O(K(1+X/p^2))$ more. The model and logarithm have at most fixed powers of $L$ as their sizes. Summing the errors over $p>y$ saves a power of $X$.
#pagebreak()
== Subtracting the short divisor terms

On the same block put
#eq(288)[$ D_b=sqrt(X)/(P_b+K) exp(-l^2), quad
 alpha_b=omega((1-u_b)/u_b)/(u_b log Y). $]
If $D_b<1$ take the following sum to be empty. Define
#eq(289)[$ G_b(n)=alpha_b sum_(d<=D_b,P^+(d)<P_b)
 mu(d)/ph(d) c_d(n). $]
All its indices are coprime to every prime in the block. We prove
#eq(290)[$ sum_b abs(sum_(n in I_b) G_b(n) Q_b(n))=o(X/L). $]
This is the cancellation that permits the shorter quadratic estimate. It is not an assertion that $G_b$ equals the roughness indicator.

Consider first the prime coefficient at a fixed $p$ and a squarefree $d$ in (289). Use the interval $I_b inter I_p$ and denote its size by $N_p'$. The main term for $sum_n c_d(n) lambda(p n+h)$ is
#eq(291)[$ N_p' p/(p-1) mu(d)c_d(h)/ph(d). $]
The residue of $n$ excluded by each prime of $d$ is the root of $p n+h$. Removing it from the complete average of $c_d(n)$ gives the last quotient. Equivalently use the divisor expansion of $c_d$ in (273) and count $p n+h$ at multiples of each $e divides d$. Even $e$ contribute no prime. For odd $e$ the class is $h$ modulo $p e$.

For the error after summing (289), the absolute coefficient of the progression error at $p e$ is bounded, even omitting $alpha_b$, by
#eq(292)[$ e/ph(e) sum_(j<=D_b/e) mu(j)^2/ph(j) ll L^2. $]
The prime $p$ is determined by $p e$ as its largest prime. Since $p e<=P_*$, maximal Bombieri–Vinogradov absorbs (292).
#pagebreak()
== Orthogonality of the model terms

The complete average of $c_d(n)F(p n+h)$ equals
#eq(293)[$ ind_(d<=R) mu(d)c_d(h)/ph(d). $]
In the expansion of $F$ only its term indexed by $d$ survives. For the period errors use the coefficient bound $abs(mu(d)c_d(n)/ph(d))<=1$ and the period at most $d R$ against each of the $O(R)$ model terms. Per prime their total is $O(R^2 D_b^2)$, hence at most $X^(11/12+o(1))$ in aggregate.

On multiplication by the coefficient in (289), the discrepancy of the principal terms (291) and (293), summed over $d$, is bounded by
#eq(294)[$ ll alpha_b N_p' (1/p+R^(-1/2)). $]
Indeed $abs(c_d(h))<=1$ here since $h=±2$ and $d$ is squarefree. The series of inverse totient squares converges even with an extra factor $d^(1/2)$. Summing (294) and including the progression errors proves (290).

== Norm of the subtraction

Put $N_b=abs(I_b)$ and
#eq(295)[$ J_b=sum_(d<=D_b,P^+(d)<P_b) mu(d)^2/ph(d). $]
On $B_b=1$ all the nonzero terms in (289) have $c_d(n)=mu(d)$. Thus $B_b G_b=alpha_b J_b B_b$ pointwise. Complete averaging gives
#eq(296)[$ sum_(n in I_b) G_b(n)^2
 =N_b alpha_b^2 J_b+O(D_b^2 L^C) $]
for some absolute $C$. For the error, open both Ramanujan sums over divisors. For each two divisibility tests counting multiples of their least common multiple costs at most one in rounding error. The total absolute coefficient on a single side is $O(D_b L^C)$ by divisor estimates. In particular one need not sum the periods of pairs of large indices.
#pagebreak()
== Evaluating the reciprocal smooth sum

Write $t_b=1/u_b$. We have uniformly over the blocks
#eq(297)[$ J_b=log P_b I(t_b/2-1)+o(L). $]
Here the symbol $I$ without a subscript denotes the integral in (269). To check the squarefree weight, first write $mu^2/ph$ as the Dirichlet convolution of $1/n$ with a function $a(n)$. At each prime $q$ the local quotient is
#eq(298)[$ (1+q^(-s)/(q-1))(1-q^(-1-s)). $]
It equals one at zero. Its two nonconstant coefficients are $1/(q(q-1))$ and $-1/(q(q-1))$, so $sum abs(a(n)) n^(1/4)$ is finite.

For $P_b$-smooth integers the reciprocal sum through $P_b^z$, divided by $log P_b$, tends uniformly on $0<=z<=6$ to $I(z)$. Use partial summation of the smooth-number estimate [3, (1.8)–(1.9)] above $P_b$ and the ordinary harmonic sum below it. Strict or weak inequality at $P_b$ costs $O(L/P_b)$ if the endpoint is prime. In the convolution, each fixed quotient index has no effect on the limiting scaled endpoint. The absolute tail is uniformly negligible after dividing by $log P_b$. This proves the same limit with the weight in (295).

Finally $log D_b/log P_b=t_b/2-1+O(l^2/L)$, uniformly. When $D_b<1$ the corresponding integral tends to zero. This proves (297), including the last incomplete block.

The ordinary rough count in $I_b$ is $(alpha_b+o(1/L))N_b$ uniformly. The rank computation on page 72 applies as the ratio of the logarithms varies on a compact range. At the upper end $P_b^2<X$ for large $X$, so the entire interval lies above the least allowed prime. The prime rank has its full interval and the higher-rank integrals are continuous up to that endpoint.
#pagebreak()
== The quadratic estimate

Combine (295)–(297) with the pointwise identity preceding (296). Since $D_b^2/N_b ll 1/P_b$, uniformly
#eq(299)[#smallfrm[$ sum_(n in I_b) (B_b(n)-G_b(n))^2
 =N_b alpha_b (1-omega(t_b-1) I(t_b/2-1))+o(N_b/L). $]]
In particular the limiting integrand in (269) is nonnegative. It is positive near two. The total weighted norm is
#eq(300)[$ sum_b 1/u_b sum_(n in I_b) (B_b(n)-G_b(n))^2
 =(J+o(1)) X/K. $]
Indeed these blocks run over every integer interval of the partition meeting the real range, including those without a prime. Use $N_b=X/P_b+O(1)$ and $dt P/P=(log Y)dt u$. The factor $dt u/u^2$ becomes $-dt t$ on changing variables to $t=1/u$. The mesh is at most $O(K/(y log Y))$ in $u$, so the Riemann sum is uniform in the origin.

By (283), (287) and (290),
#eq(301)[#smallfrm[$ sum_b sum_(n in I_b) (B_b(n)-G_b(n))Q_b(n)
 >=SS X/L (A-tau-o(1)). $]]
Apply Cauchy's inequality with (300) and enlarge the nonnegative sum of $Q_b(n)^2$ to all $n$. This gives
#eq(302)[$ V_X>=(SS^2 X K)/L^2 ((A-tau)_+^2/J-o(1)). $]
Averaging the origins in (282) proves (270).

Without (289), the norm in (300) would have coefficient $M$ by (209). The change from $M$ to $J$ comes from a component that has computable correlation with both the actual primes and the finite local model. It improves the coefficient in (270) while preserving the same prime-pair discrepancy (266).
#pagebreak()
== The numerical coefficient

For $s>=1$ the sieve functions satisfy
#eq(303)[$ K_0(s)=B(s-1)-rho(s-1), quad
 H_0(s)=B(s-1)+rho(s-1). $]
This follows from the initial intervals and differentiation using (166) and (209). Also $omega(t-1)=B(t-2)/(t-1)$ for $t>=2$. Thus
#eq(304)[$ J=M-integral_2^12 (B(t-2)/(t-1))^2 I(t/2-1) dt t. $]
This integral can be bounded from below using only increasing primitive sums.

Here are details of a directed computation. Use $n=320000$ steps per unit, $Q=10^13$, and enclose node values of $B$ through 11 and $rho$ through five by lower and upper integers in units of $1/Q$. Begin with the constant one. To update $B$, for cell $[(j-1)/n,j/n]$, $j>n$, add the lower value at $j-1-n$ divided by $j$, rounded down, or the upper at $j-n$ divided by $j-1$, rounded up. Accumulate from one. For $rho$ the integrand is decreasing and subtracted. Subtract the upper at $j-1-n$ divided by $j-1$, rounded up, for the lower bound. For the upper subtract the lower at $j-n$ divided by $j$, rounded down. Use zero as an additional lower bound. Each update uses the preceding arrays and extends validity by one unit. Use ten updates and four updates respectively.

In (304) take steps of the same width starting at two. In cell $j$ starting with $j=0$, use the lower value of $B$ at $j/n$, denominator $1+(j+1)/n$, and integrate $rho$ by lower right endpoints through $floor(j/2)/n$. All reductions to units of $10^(-7)$ and multiplications of the scaled positive factors round down.
#pagebreak()
== What the absolute gap bound gives

The preceding enclosures give
#eq(305)[$ M<5.737523, quad A>0.9992715, quad J<1.232722, $]
and $A^2/J>0.81003$ by the underlying integer bounds. Independently, numerical integration gives $J$ approximately $1.232685$. For comparison $A^2/M$ is about $0.174$.

For any integer $d$ with $0<abs(d)<=X^(1/13)$ we have, with $J_1$ denoting the function of (254),
#eq(306)[$ sum_(p,r in calP,r-p=d) abs(D_(p r)) ll X/L J_1(d)^2. $]
Odd gaps have zero count. For even gaps use the argument of (255) on the four forms
#eq(307)[$ s, quad s+d, quad s t+h, quad (s+d)t+h. $]
On the box of scales $P$ and $X/P$, the forbidden proportion at $q>100$ outside $d$ is $4/q+O(1/q^2)$. The intersections are bounded as on page 86. Use the square (112) through $Q=X^0.01$ and sieve through $X^0.0005$. Both scales exceed a constant times $X^(1/12)$, and (257) summed through $Q^2$ is power saving. Thus the count is $O(X J_1(d)/L^4)$ per box. The two logarithms and $O(L)$ boxes give the asserted bound for the prime product term.

For the reference term the ordinary two-form upper sieve on $s,s+d$ gives $O(P J_1(d)/L^2)$ prime pairs at scale $P$. Multiply by $O(X/P)$ and use $SS(d) ll J_1(d)$, including an absolute constant for the small primes. This proves (306).

By (259) gaps through $L^2$ cost $O(X L)=o(X K/L^2)$ in (267). This completes Theorem 16. #fin
#pagebreak()
= Choosing the differences after observing the counts

The triangular weight in (267) is not essential. In particular one can test only differences divisible by a specified modulus or differences of squares. More generally, assign a finite real vector to each prime index. The choices may be made after computing all the $D_(p r)$.

Let $K<=W<=X^(1/13)$ be an integer. For each $p in calP$ let $a_p(j)$ be supported on integers $0<=j<W$ and require
#eq(308)[$ sum_j a_p(j)=1, quad
 sum_j a_p(j)^2<=m_W=min(1/K,L^4/W). $]
Use
#eq(309)[$ H_(p r)=sum_(x in ZZ) a_p(p-x)a_r(r-x), $]
where the summation variable is an integer center. These coefficients are symmetric, vanish when $abs(p-r)>=W$, and satisfy $abs(H_(p r))<=m_W$. Define
#eq(310)[$ calD(a)=sum_(p,r in calP,p!=r) u_p H_(p r) D_(p r). $]
The uniform assignment $a_p(j)=1/K$ on $0<=j<K$ with $W=K$ gives $D_X/K$.

*Theorem 17.* Uniformly under (308),
#eq(311)[$ (L^2 calD(a))/(SS^2 X)>=(A-tau)_+^2/J-o(1). $]
One can omit every gap of magnitude at most
#eq(312)[$ H_0^*=max(L^2,W/L^6) $]
without changing (311). Consequently an upper bound $0.810 SS^2 X/L^2$ for a single admissible assignment, on an unbounded sequence of dyads and at one fixed shift, suffices for infinitely many twins.

The uniformity in (311) matters. It controls an infimum over assignments, including signed ones. The sum in (310) itself is a quadratic form with its diagonal removed, so convexity of that expression is not assumed.
#pagebreak()
== The lower estimate for an arbitrary assignment

Replace the disjoint blocks of (280) by all integer translates $[x,x+W)$ meeting the index range, keeping even those which contain no primes. For each such center put $u_x=log x/log Y$ and
#eq(313)[$ Q_x(n)=sum_(p in calP,n in I_p) a_p(p-x) Delta_p(n). $]
Here $x>=y-W$ and $W/y$ saves a fixed power of $X$. Use (287)–(289) with $x$ as the left endpoint and $W$ as length. Denote the resulting interval and functions by $I_x,B_x,G_x$.

For each $p$ the sum of the absolute coefficients is at most $sqrt(W m_W)<=L^2$. The interval and threshold changes in (287) therefore still cost a power saving since $W<=X^(1/13)$ and $y=Y^(1/12)$. The original main sum reappears by $sum_j a_p(j)=1$. The estimate (290) holds after summing the new weighted errors. Indeed each modulus $p e$ still specifies $p$. For each such modulus sum the coefficients over the centers first in absolute value, losing at most the same factor $L^2$ in the maximal progression estimate. The period errors, square tails and prefactor errors in (293)–(294) absorb this loss as well. Hence
#eq(314)[$ sum_x sum_(n in I_x)(B_x(n)-G_x(n))Q_x(n)
 >=SS X/L (A-tau-o(1)). $]
All estimates up to this point are uniform over the choices of the coefficients.

The norm in (300) now sums once per integer center. The same Riemann sum gives
#eq(315)[$ sum_x 1/u_x sum_(n in I_x)(B_x(n)-G_x(n))^2
 =(J+o(1)) X. $]
This time the interval between successive centers is one, independently of $W$. Cauchy's inequality now bounds $sum_x u_x sum_n Q_x(n)^2$ from below by the right side of (311) multiplied by $SS^2 X/L^2$.
#pagebreak()
== Uniformity in the signed square

The diagonal of the new square costs $O(m_W X L)=o(X/L^2)$ by (281). For distinct pairs replace $u_x$ by $u_p$. Summing absolute coefficients over centers costs at most $m_W$ per pair by Cauchy's inequality. The total error is $O((W/y) X L^C)$ for an absolute constant $C$, since there are at most $2W$ partners per prime and $W m_W<=L^4$.

In (277) the sum of the absolute errors over partners now costs at most $2W m_W$ times the progression and class losses of one row. Thus (278) suffices. The model period errors are at most $O(P_* L^C)$ after weighting. For the longer gaps sharpen the tail argument in (279) by writing
#eq(316)[$ abs(S_R(h d)-SS(d)) ll R^(-1/2) tau_0(abs(d))^2 $]
for nonzero even $d$, with $tau_0$ the ordinary divisor function. The local factor after tilting by a square root at a prime dividing $h d$ is $1+sqrt(q)/(q-1)<=3$, giving this bound. For any integer $W>=2$,
#eq(317)[$ sum_(1<=d<=W) tau_0(d)^2 ll W (1+log W)^3 $]
by the fourfold divisor bound. Thus the total weighted tail error is
#eq(318)[$ ll X m_W W L^3 R^(-1/2)=o(X/L^2). $]
Here we used the bound $O(X/p)$ on the interval length and the bounded prime reciprocal sum. The prefactor changes in (277) are negligible since $p,r>y$ and the finite sums in (276) cost at most a logarithmic power.

The resulting expression is $calD(a)+o(X/L^2)$, proving (311). The absolute contribution through (312) is $O((X/L)m_W H_0^*)$ by (259) and (306). Since $m_W H_0^*<=max(L^2/K,1/L^2)$ this is negligible. #fin
#pagebreak()
== Two families of sparse differences

For $1<=q<=L^4$ an integer, take $W=q K$ and assign mass $1/K$ to each of $0,q,…,(K-1)q$ at every prime. These choices satisfy (308) eventually. Equation (311) then holds for the sum with weights
#eq(319)[$ H_(p r)=1/K ind_(q divides r-p) k_K((r-p)/q). $]
It holds simultaneously for all those moduli. One can instead take $W=K^2$ and assign the same masses to the squares of $1,…,K$, each reduced by one. The support then consists of the nonzero differences
#eq(320)[$ r-p=i^2-j^2, quad 1<=i,j<=K, quad i!=j. $]
In this example $H_(p r)$ is the number of these ordered representations divided by $K^2$. Since $K<L^4$ eventually, this assignment is also admissible.

A third choice illustrates the scope of the change in length. Take $W=floor(X^(1/13))$ and use the constant vector on all $W$ positions. After (312) every surviving gap lies between $W/L^6$ and $W$ in magnitude. The same sufficient upper bound applies on that range.

== The size of the remaining cancellation

For the constant vector on all $W$ positions, (259) and (306) give an absolute bound of order $X/L$ for (310). The sufficient estimate needs an upper bound with one more logarithm and a specified constant. The evaluated mixed terms give no estimate of that strength for the product of the two prime tests. In particular they do not justify replacing $D_(p r)$ by zero.

The advantage of (310) over an estimate of individual prime-pair errors is the freedom to choose the coefficient vectors. Any proof using that freedom must keep (308). Arbitrarily suppressing entries of the matrix of differences need not correspond to any choice of the vectors.
#pagebreak()
== A finite check of the centering

For all squarefree $d,e<=31$ and each of the prime pairs $(37,41),(43,73),(47,89),(61,67)$, enumerate a period modulo $lcm(d,e)$ for each $h=±2$. The 3,200 comparisons in (274) agree exactly. Direct enumeration of the reduced classes in (275) and the analogue for (291) gives 320 more identities.

To check (309) independently, use $X=2^16$, the 31 primes in $(37,192)$ and a trial cutoff $R=31$. Set $Z_(p n)=Delta_p(n)$ inside $I_p$ and zero elsewhere. For each vector assignment let $C_(p x)=a_p(p-x)$. The finite identity is
#eq(321)[$ sum_(x,n) ((C^T Z)_(x n))^2
 =sum_(p,r)(C C^T)_(p r) (Z Z^T)_(p r). $]
No asymptotic formula for the mixed terms is used in this test. With trial length nine, the first three vectors put equal mass on nine successive integers starting at zero, nine multiples of four starting at zero, or the first nine positive squares less one. The last choice uses 27 positions with values $-1/27,2/27,2/27$ repeated periodically, with the phase shifted by the prime's index. Each vector sums to one and has squared norm $1/9$.

Entries below give the right side of (321) excluding $p=r$, with no exponent weight, rounded to three decimal places.
#align(center)[#text(size:11pt)[#table(columns:5,align:right,stroke:none,inset:(x:5pt,y:4pt),
table.hline(),[Shift],[Consecutive],[Step four],[Squares],[Signed],table.hline(),
[$+2$],[$-227.233$],[$291.513$],[$29.270$],[$62.803$],
[$-2$],[$46.763$],[$-181.088$],[$-16.469$],[$-176.304$],table.hline())]]

The diagonal exceeds 16,000 in each instance. The two sides agree to within $10^(-7)$ after its restoration. The signs in this table do not test the asymptotic lower bound (311).
#pagebreak()
= The part common to all signed assignments

The choice in (308) allows a separate vector for every prime. We identify a component of the square which cannot be removed by any of these choices. It involves a full interval of prime multipliers for each integer quotient, with no difference weights. We also calculate its main term to additive $o(1)$ after normalization.

Keep $v=12$ and the notation of (264)–(269). Let
#eq(322)[$ calI=\{n in NN:2X/P_*<n<=X/y\}, quad N=N_n=X/n. $]
For $n in calI$ put
#eq(323)[$ t_n=(log N)/L, quad s_n=(log N+c)/L, quad c=2log 2-1. $]
Define
#eq(324)[$ B_n=sum_(N<p<=2N,n in I_p) (log p) lambda(p n+h), $]
where $p$ runs over primes. Thus every multiplier is in the range of (264). Introduce the local factor
#eq(325)[$ f(n)=cases(SS product_(q divides n,q>2)(q-1)/(q-2) & n " odd",0 & n " even"). $]
All products over $q$ use primes. In particular $f(n)$ is bounded below by $SS$ on odd $n$. The expression to be studied is
#eq(326)[$ V_X^*=1/(SS^2 X) sum_(n in calI)
 (B_n-N f(n))^2/(N s_n). $]

The denominator in (326) retains the second term of the integral of $log x$ from $N$ to $2N$. In a formula for the absolute variance it is enough to know that $s_n/t_n$ tends to one uniformly. When subtracting two quantities of order $L$, the term $c/L$ can change the constant.
#pagebreak()
== An invariant lower bound and its arithmetic form

*Theorem 18.* For all the signed assignments in (308), uniformly,
#eq(327)[$ (L^2 calD(a))/(SS^2 X)=L/(log Y) V_X^*+R_X(a)+o(1),
 quad R_X(a)>=0. $]
Here $R_X(a)$ is the sum of squared deviations defined on the next page. Put
#eq(328)[$ C_2^*=product_q (1+1/(q-1)^3), quad
 s_(-)=(log y+c)/L, quad s_(+)=(log(P_* /2)+c)/L. $]
Use the ordered count of distinct multipliers
#eq(329)[#smallfrm[$ F_X=1/(SS^2 X) sum_(n in calI) 1/(N s_n)
 sum_(N<p,r<=2N,p!=r,n in I_(p r))
 (log p)(log r) lambda(p n+h) lambda(r n+h). $]]
Then
#eq(330)[$ V_X^*=F_X-C_2^* /SS^2 L log(s_(+)/s_(-))+o(1). $]

In particular even the best assignment in (310) leaves this term, with the coefficient in (327). Conversely, (327) does not assert that one can make $R_X(a)$ small. The inequality is in the direction of a lower bound on the signed sum.

We will prove separately that if $T=o(calZ)$ then $liminfd V_X^*>0.81003$. This does not follow just by putting the lower bound (311) on the left of (327), since that bound could be carried by the other term. The independent argument will also let us keep only quotients with no small prime factors.
#pagebreak()
== Projection in the center variable

Put $Q_x(n)$ as in (313), assigning zero outside the range of centers. For each $n in calI$ every nonzero term is supported on the integer interval
#eq(331)[$ J_n=\{x:N-W<x<=2N\}, quad u_x=log x/log Y. $]
Let $m_n$ be the mean of $Q_x(n)$ on $J_n$ with weights $u_x$. Denote $U_n=sum_(x in J_n)u_x$. Define
#eq(332)[#smallfrm[$ R_X(a)=L^2/(SS^2 X) (sum_(n in calI) sum_(x in J_n)
 u_x (Q_x(n)-m_n)^2 + sum_(n ∉ calI) sum_x u_x Q_x(n)^2). $]]
Sums in the last term use only active centers. All their weights are positive. By the proof of Theorem 17 the normalized square before projection equals $L^2 calD(a)/(SS^2 X)+o(1)$. It remains to evaluate the sum of $U_n m_n^2$.

For $p$ in the support at a fixed $n$ we have
#eq(333)[$ sum_j a_p(j) log(p-j)=log p+O(L^2 W/N). $]
This uses unit mass and $sum abs(a_p(j))<=L^2$. Also
#eq(334)[$ U_n=(N(log N+c)+O((W+1)L))/(log Y). $]
Write
#eq(335)[$ Z_n=sum_(N<p<=2N,n in I_p) (log p) Delta_p(n). $]
Then $U_n m_n=(Z_n+O(W L^C))/(log Y)$ for some absolute $C$. Since $W/N<=X^(1/13)/y$, we can square and replace the denominator by the main term in (334) with a power saving in aggregate. Indeed $abs(Z_n) ll N L^C$, and $sum_(n in calI) N ll X L$.
#pagebreak()
== Averaging the local model over the prime multiplier

For each $d<=R=L^40$ the mean of $c_d(p n+h)$ over unit residues of $p$ is
#eq(336)[$ c_d(h)c_d(n)/ph(d) $]
for squarefree $d$. At a prime dividing $n$ the sum is constant. At every other prime remove the residue zero from the complete sum. The Chinese remainder theorem gives (336).

Write
#eq(337)[$ f_R(n)=sum_(d<=R) mu(d)c_d(h)c_d(n)/ph(d)^2. $]
Since $N>=y$, Siegel–Walfisz and partial summation over the prime interval give
#eq(338)[$ Z_n=B_n-N f_R(n)+O_A(N L^(-A)) $]
for every fixed $A$. The extra restriction $n in I_p$ cuts off at most a bounded number of multipliers. Its model cost is negligible at this precision. The infinite series in (337) is exactly $f(n)$, by multiplication of the local factors including two.

With $tau_0$ the divisor function, the same tilt as in (316) gives
#eq(339)[$ abs(f_R(n)-f(n)) ll L^(-20) tau_0(n)^2. $]
By dyadic summation,
#eq(340)[$ sum_(n in calI) N tau_0(n)^4 ll X L^16. $]
For example, $tau_0(n)^4<=tau_16(n)$ with the right side the ordered sixteen-fold divisor function. Here and below $B_n ll N L$ by prime counting, and $f(n) ll L$ by Mertens' theorem. Hence the replacement of $Z_n$ by $B_n-N f(n)$ costs $o(X)$ in the sum of squares with denominator $N s_n$, by (339)–(340) and Cauchy's inequality.

Multiplying the resulting sum by the coefficient from (333)–(334) proves (327). We have kept $L/log Y$ explicitly, since the variance is only bounded by $O(L)$ at this stage by the upper sieve below.
#pagebreak()
== The mixed sum on a full interval

We evaluate
#eq(341)[$ sum_(n in calI) f(n) B_n/s_n
 =sum_(n in calI) N f(n)^2/s_n+o(X). $]
First replace $f$ in both sums by $f_R$ using (339)–(340). For the left side switch the order in (324). At fixed $p$, $n$ lies in one interval and $1/s_n$ has bounded variation. For each term of (337) use (291) to count $lambda(p n+h)c_d(n)$. Combining the coefficients gives
#eq(342)[$ C_R=sum_(d<=R) mu(d)^2 c_d(h)^2/ph(d)^3. $]
Up to total $o(X)$ the left side with $f_R$ equals
#eq(343)[$ C_R sum_(p in calP) (log p) p/(p-1)
 sum_(n in calI inter I_p) 1/s_n. $]
Indeed the maximal progression errors at $p d$ absorb the factors from expanding each Ramanujan sum, the length $R$ and the extra logarithm. This uses (278). Discrete endpoints cost a fixed power of $L$ per prime. Replacing $p/(p-1)$ by one costs $O(X L^2/y)$. On returning to the quotient variable, the ordinary prime number theorem changes the sum over $p$ to $N$, with aggregate error $o(X)$.

On the right side of (341) complete orthogonality of $c_d(n)$ gives the same coefficient $C_R$. For justification, on a quotient dyad with $N$ of size $H$ the rounding error is $O(H L^C)$, using the periods of length at most $R^2$ and partial summation of $N/s_n$. Since $H<=P_* /2$, this is negligible after summation. This proves (341).
#pagebreak()
== The two distinct multipliers

For $h=±2$, $c_d(h)^2=1$ on squarefree $d$. Consequently $C_R=C_2^*+O(R^(-1))$ by the absolutely convergent series after a tilt by $d$. Integrating with $s=(log(X/n)+c)/L$ gives
#eq(344)[$ sum_(n in calI) N f(n)^2/s_n
 =C_2^* X L log(s_(+)/s_(-))+o(X). $]
The repeated multiplier in $B_n^2$ costs $O(L^2 B_n)$ before the weights. Since $sum_(n in calI)B_n ll X L^2$ and $N>=y$, this term contributes $o(1)$ to (326). Expansion using (341)–(344) proves (330). #fin

Neither endpoint in (328) should be replaced just by its limit in (330). For example $log(P_* /2)=L/2-l^2-log 2$, and the resulting correction to $L log(s_(+)/s_(-))$ includes a term of order $l^2$.

== An upper bound for the row scores

For later use, put $B_n=0$ on even quotients, as already follows from the definition. For odd $n$ in the complete range,
#eq(345)[$ B_n ll N f(n). $]
Sieve the two forms $p$ and $n p+h$ on the full multiplier interval through $N^0.01$. Each odd prime excludes two classes, except at a prime dividing $n$, which excludes one class. At two one class is excluded. The upper square as in (111) gives $O(N f(n)/(log N)^2)$ surviving multipliers. In detail the product loses a factor $(q-1)/(q-2)$ at a prime $q divides n$, and the truncation argument of page 36 applies with scale $N$. Both logarithmic weights are $O(log N)$ because $N>=Y^(1/12)$. This proves (345), and (344) gives $V_X^* ll L$.
#pagebreak()
= Restricting the variance to a fixed power

We now bound the invariant term itself. Write $a=1/12$ and, for sufficiently small fixed $eta>0$, put
#eq(346)[$ z=X^eta, quad b=1/2-sqrt(eta), quad
 calI_eta=\{n:y<=X/n<=X^b, P^-(n)>z\}. $]
For fixed $eta$ and large $X$ this is a subset of (322). Write $Z_n^*=B_n/(SS N)-1$. Put
#eq(347)[$ V_eta= sum_(n in calI_eta) (Z_n^*)^2/(n t_n), quad
 M_eta=exp(-gamma)/eta log(b/a). $]
Use $F_eta$ for (329) on this restricted range with $t_n$ in place of $s_n$. There are no terms containing $p=r$ in $F_eta$.

*Theorem 19.* As $X$ tends to infinity at fixed $eta$,
#eq(348)[$ 0<=V_eta<=V_X^*+o_eta(1), quad V_eta ll 1/eta. $]
In this section $o_eta(1)$ tends to zero with $X$ at fixed $eta$. Write $E(eta)$ for a quantity tending to zero with $eta$, possibly different at each occurrence. We have
#eq(349)[$ F_eta=M_eta+V_eta+E(eta)+o_eta(1), $]
#eq(350)[$ V_eta>=(A-tau)_+^2/J-E(eta)-o_eta(1). $]
Thus on every sequence on which $T=o(calZ)$,
#eq(351)[$ liminfd V_X^* >= liminfd_(eta->0) liminfd_(X->infinity) V_eta
 >= A^2/J>0.81003, $]
where the limits in $X$ are taken on the given sequence. In particular the large lower bound already occurs on sets of quotients having bounded rank once $eta$ is fixed sufficiently small.
#pagebreak()
== Ordinary and prime counts on the restricted range

Let $V=product_(q<=z)(1-1/q)$ and $A_n=ind_(P^-(n)>N)$, with $N=X/n$ as above. On $calI_eta$, $f(n)=SS(1+o_eta(1))$ uniformly by (325), since the number of prime factors is at most $1/eta$. Thus (345) gives $abs(Z_n^*) ll 1$ there with an absolute constant. Also
#eq(352)[$ sum_(n in calI_eta) 1/(n t_n)=M_eta+E(eta)+o_eta(1). $]
Indeed in each ordinary dyad one can remove the primes through $z$ by (131). Use the same blocks of decreasing powers of the upper limit, including the finitely many small primes. Take initial order parameter $k=floor(1/(100sqrt(eta)))$. The support is through
#eq(353)[$ z^(4k+6)<= X^(sqrt(eta)/4) $]
for sufficiently small $eta$. The error relative to the product in the independent model is $O_C(eta^C)$ for every fixed $C$, by the factorial estimate on page 43. Count each divisibility by its density with rounding error at most one. Partial summation with $1/(n t_n)$ gives $V L log(b/a)+E(eta)+o_eta(1)$ and Mertens' theorem proves (352).

The bounds on $Z_n^*$ and (352) prove the upper estimate in (348). On the restricted range changing $t_n$ to $s_n$ and $SS$ to $f(n)$ within (347) has cost $o_eta(1)$. The resulting sum is a subsum of (326), proving the comparison in (348).

We will also need the first moment
#eq(354)[$ sum_(n in calI_eta) Z_n^* /(n t_n)=E(eta)+o_eta(1). $]
This is proved along with a collection of divisor tests below. In (354) and subsequent formulas $Z_n^*$ denotes the score, not its positive part.
#pagebreak()
== A reciprocal sum with both endpoints imposed

Use the quantities
#eq(355)[$ D_n=X^(1/2-sqrt(eta)/2)/(2N), quad
 alpha_n=omega((1-t_n)/t_n)/(t_n L). $]
Let $calD_n$ consist of the squarefree $d<=D_n$ with all their prime factors in $(z,N]$, including $d=1$. Set
#eq(356)[$ G_n=alpha_n/V sum_(d in calD_n) mu(d)c_d(n)/ph(d),
 quad J_n=sum_(d in calD_n) 1/ph(d). $]
This time the short divisors omit all the sieving primes. We claim uniformly in the whole interval $y<=N<=X^b$ that
#eq(357)[$ V J_n=log N (I(1/(2t_n)-1)+E(eta)+o_eta(1)). $]

For the proof select each prime through $N$ independently with probability $1/q$. The probability that the selected product is $d$ equals $V_N/ph(d)$ on the squarefree support, where $V_N=product_(q<=N)(1-1/q)$. By (297), or its proof for an arbitrary bounded endpoint, the probability that the full product is at most $N^s$ is
#eq(358)[$ exp(-gamma) I(s)+o(1) quad (0<=s<=6). $]
If only primes above $z$ are retained, the corresponding probability at $s=log D_n/log N$ is $(V_N/V) J_n$. The expected omitted logarithmic mass in units of $log N$ is
#eq(359)[$ 1/(log N) sum_(q<=z)(log q)/q=O(eta)+o_eta(1). $]
By Markov's inequality an omitted mass above $sqrt(eta)$ costs $O(sqrt(eta))+o_eta(1)$. The remaining change in the distribution function is bounded using (358) on an interval of that width. Since $0<=rho<=1$ and $s=1/(2t_n)-1+O(sqrt(eta))+o_eta(1)$, this proves (357).
#pagebreak()
== Divisibility on the prime side

We prove (354) and
#eq(360)[$ sum_(n in calI_eta) G_n Z_n^* /(n t_n)=E(eta)+o_eta(1). $]
For the second estimate expand the Ramanujan sums. The absolute coefficient at $e divides n$, before the scalar $alpha_n/V$, is at most
#eq(361)[$ sum_(d in calD_n,e divides d) e/ph(d). $]
When interchanging the divisor sums keep the original index $d$ until after counting. Its support conditions on $n$ each give an interval. For fixed $p$, $N<p<=2N$ and the two product endpoints also cut out intervals. In the prime sum from $Z_n^*$ the weight after multiplication by $X$ is $log p/(SS t_n)$ times the logarithmically weighted prime indicator at $p n+h$, with the additional factor $alpha_n/V$ when present. These smooth scalar weights have bounded variation up to a logarithmic power, uniformly for fixed $eta$.

Insert the two bounds (131) for the restriction $P^-(n)>z$ before taking differences. For signed coefficients choose the appropriate bound term by term, or estimate the two errors separately. At a sieve divisor $l_0$ composed of odd primes through $z$ the modulus is
#eq(362)[$ p e l_0<=X^(1/2-sqrt(eta)/4). $]
Here $p<=2N$, $e<=D_n$, and (353) applies. Even sieve divisors give no prime. The prime $p$ is larger than the primes of $e$ and $l_0$. At fixed modulus one recovers all three factors. Summing (361) over the remaining $d$ costs at most a logarithmic power by (292). Maximal Bombieri–Vinogradov absorbs the costs of the weights and the sieve at fixed $eta$. Endpoint rounding for the progression main terms is negligible by the same support bound.
#pagebreak()
== Comparing the principal terms

At fixed $p,e$ the principal density for the weighted translate $lambda(p n+h)$ on $e divides n$ after the sieve is
#eq(363)[$ p/(p-1) 1/ph(e) product_(2<q<=z)(1-1/(q-1)). $]
The relative sieve error is $O_C(eta^C)$ for every fixed $C$, besides the aggregate progression errors. The product in (363) is $SS V(1+O(1/z))$. Both $p/(p-1)$ and $e/ph(e)$ equal $1+o_eta(1)$ uniformly. Thus after division by $SS$ the density is $V/e$ to that precision.

All costs in summing the relative errors are polynomial in $1/eta$. For instance, allowing every squarefree $d$ with prime support in $(z,Y]$,
#eq(364)[$ sum_d sum_(e divides d) e/ph(d) dot 1/e
 <=product_(z<q<=Y)(1+2/(q-1)) ll eta^(-2). $]
The length of the quotient interval at $p$ is at most $X/p$ and $sum_p (log p)/p ll L$, with $V L ll 1/eta$. The factor $alpha_n/V$ is bounded. Thus the factorial sieve errors remain $E(eta)$ after summation.

To complete the main term, interchange the order again. At fixed $n$, summing $log p$ across the full interval gives $N+O_C(N L^(-C))$. This interchange can be made with integer sums. Replacing a continuous interval length by a count costs at most a constant per endpoint before scalar weights. The total cost divided by $X$ is negligible by (362) and divisor bounds. For the ordinary count on $e divides n$ the integer sieve gives density $V/e$ with the same relative precision. The two principal terms therefore cancel, proving (360) and also (354) on using just $d=e=1$.

Expansion of the square in (347) now gives (349) by (352) and (354). Repeated multipliers cost $o_eta(1)$ as on page 113.
#pagebreak()
== The norm with a lower prime cutoff

In sums over $y<=N<=X^b$ write $dt mu_X(n)=1/(n t_n)$ for the positive weight at each integer. We now prove
#eq(365)[$ sum_(n in calI_eta) (A_n-G_n)^2 dt mu_X(n)
 =J+E(eta)+o_eta(1). $]
On $A_n=1$ there are no primes through $z$ and $G_n=alpha_n J_n/V$. For the square of $G_n$ use the ordinary sieve through $z$ with two divisor indices $d_1,d_2$. The divisibility density at $e_1 divides d_1,e_2 divides d_2$ is $V/lcm(e_1,e_2)$ to the same relative precision as above. To sum errors in absolute value, the analogue of (364) has at each $q>z$ a factor $1+O(1/q)$. Indeed for indices using $q$ on both sides the four choices contribute $(1+1+1+q)/(q-1)^2$. This again costs only a power of $1/eta$.

For precision on rounding, sum first on a dyad $N asymp H$. The largest possible divisor length there is $O(X^(1/2-sqrt(eta)/2)/H)$. Each pair of original indices restricts $n$ to an interval. After expanding both sums and applying (353) the total endpoint cost, including the weight $1/(n t_n)$, is
#eq(366)[$ ll_eta H/X (X^(1-sqrt(eta))/H^2) X^(sqrt(eta)/4+o(1))
 =o_eta(1)/L^2. $]
All scalar weights have bounded variation on that dyad after factoring out their order of size. Complete orthogonality on the remaining divisor indices thus gives
#eq(367)[$ sum_(n in calI_eta) G_n^2 dt mu_X(n)
 =sum_(y<=N<=X^b) alpha_n^2 J_n/V dt mu_X(n)
 + E(eta)+o_eta(1). $]
#pagebreak()
== Completing the integral

For each fixed continuous bounded function $g$ on $[a,1/2]$, ordinary rough counting yields
#eq(368)[#smallfrm[$ sum_(y<=N<=X^b) A_n g(t_n) dt mu_X(n)
 =integral_a^b g(t) omega((1-t)/t)/(t^2) dt t+o_eta(1). $]]
Bracket the variable least-factor threshold between fixed endpoint powers in each member of a finite partition of $t$. Apply the fixed-ratio rough count and partial summation. Then refine the partition. Here $b<1/2$ is fixed in the first limit. The same formula holds with $alpha_n$ in place of $A_n$ by direct integration.

By (357),
#eq(369)[$ alpha_n J_n/V=omega((1-t_n)/t_n) I(1/(2t_n)-1)
 +E(eta)+o_eta(1). $]
Thus (367) and the cross term against $A_n$ have the same limiting integral up to $E(eta)$. Applying (368) to both terms, substituting $s=1/t$ and restoring the missing interval between $b$ and $1/2$, of length $sqrt(eta)$, proves (365).

== Recovering the prime contribution

It remains to show
#eq(370)[$ sum_(n in calI_eta) A_n Z_n^* dt mu_X(n)
 >=A-tau-E(eta)-o_eta(1). $]
The subtracted mass is $M+E(eta)+o_eta(1)$ by (368) and (209). On the positive side retain only representations where $p$ is the unique least prime of $p n$. Since $N<p$ this forces $A_n=1$. Each such row contributes
#eq(371)[$ (log p)(log(p n+h))/(SS X t_n)
 =1/calZ (1+O(1/L)). $]
The error is relative and these counts are bounded in units of $calZ$. The argument therefore needs only a lower estimate, and no extra count for least prime factors just below $p$ is necessary.
#pagebreak()
== Which prime rows were lost?

Start from the rough estimate on page 95 before imposing the upper limit on $p$. It gives at least $(2 K_0(6)-tau-o(1)) calZ$ composite rows with a unique least prime above $y$, including the restriction to the two endpoints of the dyad.

If $N<y$ then $p<=2y$. At each such $p$ the two-form sieve on $n$ and $p n+h$ through $X^0.01$ gives $O(X/(p L^2))$ possible rows. This costs $o(calZ)$ in aggregate by prime reciprocal summation. If $N>X^b$, then $p>X^b$. Here $n>p$ and $p<=sqrt(Y)$. The same bound at fixed $p$ applies to this interval as well. Thus the upper-end loss divided by $calZ$ is
#eq(372)[$ ll sum_(X^b<p<=sqrt(Y)) 1/p
 <=log(1/(2b))+o_eta(1)=O(sqrt(eta))+o_eta(1). $]
Every other row retained from the lower estimate is counted in (371). This proves (370).

Subtract (360) and apply Cauchy's inequality to the two functions $A_n-G_n$ and $Z_n^*$ on $calI_eta$. By (365),
#eq(373)[$ (A-tau-E(eta)-o_eta(1))_+^2
 <=(J+E(eta)+o_eta(1)) V_eta. $]
The coefficient $J$ is positive and $tau$ is bounded. This gives (350). Taking the limits in their stated order and applying (348) proves (351). #fin

The direct calculation of (370) is important. A bound on the full signed-assignment energy by itself would still allow its entire lower bound to come from the deviations in (332). The proof above puts the surplus inside the full-interval variance even after the quotient restrictions in (346).
#pagebreak()
= Exchanging the prime multiplier

The estimate (373) uses the coefficient $A_n-G_n$ separately at each quotient. A product $m$ with several prime factors in the multiplier range contributes the same $lambda(m+h)$ at every representation $m=p n$. We use this equality to decrease the quadratic cost in (365). The earlier allocation in [10, pp. 18–19] concerns a least-prime indicator. Here we redistribute the coefficient after the Ramanujan projection. In particular its values can be negative.

*Theorem 20.* As in Theorem 19, take the limit in $X$ before decreasing $eta$. Then
#eq(374)[$ V_eta>=(A-tau)_+^2/(J-0.24994)-E(eta)-o_eta(1). $]
In particular, on any sequence on which $T=o(calZ)$, the following three quantities have lower limits greater than $1.016$.
#eq(375)[#smallfrm[$ V_X^*, quad (L^2 calD(a))/(SS^2 X), quad
 F_eta-M_eta. $]]
For the middle term one can take the infimum over all the choices (308), including their permitted window lengths. For the last term the assertion refers to the iterated lower limit. These conclusions follow from (327), (348)–(349) and (374), since
#eq(376)[$ (0.9992715)^2/(1.232722-0.24994)>1.016. $]

For a new sufficient test, for either fixed $h$ it suffices to establish
#eq(377)[$ liminfd_(eta->0) liminfd_(X->infinity) (F_eta-M_eta)<=1. $]
The inner lower limit may use a different sequence at each cutoff. Finiteness of the twin pairs would force the contrary inequality along the whole tail of $X$. A single sufficiently small fixed cutoff with the same upper bound on its inner lower limit also suffices.
#pagebreak()
== A transfer on ordered exponent lists

Fix a length $j>=3$ and consider the ordered simplex
#eq(378)[$ a<x_1<…<x_j, quad sum_i x_i=1, quad
 dt nu= (dt x_1 … dt x_(j-1))/(x_1 … x_j). $]
Take compact supports in its interior, avoiding the hyperplanes $x_i=1/2$. Only finitely many lengths occur since $a=1/12$. An eligible index has $x_i<1/2$. Choose Lipschitz functions $H_i$ of the complete list, supported there, with $H_i=0$ at ineligible indices and $sum_i H_i=0$ at every list.

For squarefree $n$ with $j-1$ prime factors, sort their logarithms divided by $L$ together with the extra coordinate $t_n$. Their sum is exactly one. Evaluate $H_i$ at the index of this extra coordinate and denote the result by $H(n)$, setting it to zero outside the support or at ties. Use zero also on nonsquarefree inputs.

For all sufficiently small fixed $eta$ the supports fit inside (346). We have
#eq(379)[$ sum_(n in calI_eta) H(n) Z_n^* dt mu_X(n)=o_eta(1). $]
To prove it, replace the subtracted one in $Z_n^*$ by $sum_(N<p<=2N,n in I_p)(log p)/N$, with negligible error by the prime number theorem. The total measure on the support is bounded by reciprocal prime summation. The summands then involve
#eq(380)[$ H(n) (log p)/(X t_n) (lambda(m+h)/SS-1), quad m=p n. $]
The equality of the last factor over all choices of $p$ is exact. All products have least factor above $X^a$ up to a fixed interior margin. Those in which $p$ divides $n$ are negligible by the square bound.
#pagebreak()
== Why the transfer preserves the signed sum

For the remaining products replace the virtual list by the actual ordered prime logarithms divided by $log m$. The coordinates change by $O(1/L)$, as $X<m<=2X$ and $p/N$ lies between one and two. The fixed support separates all relevant coordinates, so the ordering is preserved there. Extend by zero across the boundaries before this comparison. Also $log p/t_n=L+O(1)$ on the support.

For products rough through $X^a$ the sum of $1+lambda(m+h)$ is $O(X/L)$, by ordinary rough counting and the two-form upper sieve on $m,m+h$. The cost of both replacements in (380) is therefore $O(1/L)$ with constants depending on the chosen functions. If one eligible term occurs on the actual list, every other term with a nonzero $H_i$ lies in its permitted range by the same fixed margins. The sum vanishes by $sum H_i=0$. This proves (379).

For a squared coefficient, the ordinary measure of the quotient with coordinate $i$ appended is precisely $dt nu$ in the limit. Indeed reciprocal summation on the ordered primes of $n$ gives $product_(k!=i) dt x_k/x_k$, and $1/t_n$ supplies $1/x_i$. Eliminating any coordinate of the simplex has the same Jacobian. In particular
#eq(381)[$ sum_n H(n)^2 dt mu_X(n) -> integral sum_i H_i^2 dt nu. $]
The same statement holds for products with any function having a uniform continuous limit on the support. The restriction to squarefree quotients is harmless in these measure statements, by the sum of reciprocal prime squares.

We will apply this rule first on compact interiors and then exhaust them. This order avoids any boundary regularity assumption on individual prime counts.
#pagebreak()
== The coefficient at each position

Extend $I(s)$ of (269) by zero for $s<0$. Write
#eq(382)[$ P(t,u)=omega(1/t-1) I((1/2-t-u)/t). $]
Here $P(t,u)$ has two real arguments and does not denote a prime test. At eligible index $i$ the limiting value of $A_n-G_n$, in the order of limits above, is
#eq(383)[$ R_i=ind_(i=1)-sum_(S ⊆ \{1, …, i-1\})
 (-1)^abs(S) P(x_i,sum_(k in S)x_k). $]
To verify it, the factors of $n$ eligible to occur in a divisor of (356) are exactly the smaller coordinates. For a prime dividing $n$ the local coefficient $mu(q)c_q(n)/ph(q)$ equals $-1$. At primes not dividing $n$ it equals $1/(q-1)$. Fix the subset of the former occurring in a term. The latter give the harmonic sum of (357) at a logarithmic endpoint reduced by the selected mass. Omitting the bounded list of primes dividing $n$ from the harmonic model costs $O(X^(-a))$ in probability. The proof of (357) is uniform for these new endpoints, including when they cross zero. The multiplier $alpha_n/V$ then gives exactly (382). The resulting approximation is uniform on the compact supports with error $E(eta)+o_eta(1)$.

In this proof the first two coordinates are always eligible. Use the third as well whenever $x_3<1/2$, and make no change at any later index. If $overline(R)$ is the average over these two or three values, use the transfer $H_i=overline(R)-R_i$ on those positions. At the other indices put $H_i=0$. To meet the support conditions, multiply the entire correction by a common Lipschitz cutoff between zero and one. It must be the same cutoff at every position of the given list.
#pagebreak()
== Integrals for the saving

By (381) and (383), averaging the first two coefficients gives a saving $(R_1-R_2)^2/2$. Adding the third to that average, when eligible, gives the additional saving $(R_1+R_2-2R_3)^2/6$. A common cutoff $chi$ multiplies the saving by $2chi-chi^2$, which is nonnegative. Exhaust the compact interiors with cutoffs tending to one. The list measures are finite and the coefficients bounded. Hence any strict lower bound for the limiting integral can be attained on fixed compact supports.

Write $x=x_1$, $z=x_2$, $r=1-x-z$ in the integrals on these two pages, with $z$ now an exponent. The domain is
#eq(384)[$ calD=\{(x,z):a<x<z, quad x+2z<1\}. $]
At the first two positions put
#eq(385)[$ f=1-P(x,0), quad g=-P(z,0)+P(z,x). $]
The saving for these positions is
#eq(386)[$ S_2=integral_calD (f-g)^2/2 B(r/z-1)/(x z r) dt x dt z. $]
To see this, integrate over all the remaining ordered primes with total $r$ and exponents above $z$. At one remaining prime the density is $1/r$. Summing all lengths gives $B(r/z-1)/r$ by the rank recursion (209), after scaling that part by $z$.

For exactly three factors and $r<1/2$, the third value is $-P(r,0)$, since $1/2-r=x+z-1/2<x$. The extra integral is
#eq(387)[$ S_3=integral_(calD,r<1/2)
 (f+g+2P(r,0))^2/(6 x z r) dt x dt z. $]
This term charges just the third position. The first two are already included in (386).
#pagebreak()
== The third position on longer lists

For four or more factors use $t=x_3$, $r'=1-x-z-t$ and
#eq(388)[$ calD_3=\{(x,z,t):a<x<z<t, quad x+z+2t<1\}. $]
Here $t<1/2$ holds automatically. The third value is
#eq(389)[#smallfrm[$ g_3=-P(t,0)+P(t,x)+P(t,z)-P(t,x+z). $]]
The remaining contribution used in the proof is
#eq(390)[#smallfrm[$ S_4=integral_(calD_3)
 (f+g-2g_3)^2/6 B(r'/t-1)/(x z t r') dt x dt z dt t. $]]
The recursion after the third position is the same as on page 126. The integral in (390) involves no representation of the rank-three case, since $r'>t$.

The integer bounds on the next pages give
#eq(391)[$ S_2>0.227170, quad S_3>0.012015, quad S_4>0.010768. $]
Their sum exceeds $0.24994$. Fix cutoffs retaining strictly more than that saving. By (379) the corrected coefficient has the same correlation with $Z_n^*$ up to $o_eta(1)$. By (365), (381) and (383) its squared norm is at most
#eq(392)[$ J-0.24994+E(eta)+o_eta(1). $]
Use this bound instead of (365) in (373). This proves (374) and completes Theorem 20. #fin

By (345), the rough quotient scores have an absolute bound independent of the rank once $X$ is sufficiently large at fixed $eta$. The method here uses only the common product across the eligible positions. No independence of the different representations is needed.
#pagebreak()
== Directed integration of the exchange terms

Use the arrays of page 101 with $320000$ steps per unit and scale $10^13$. The following describes lower sums for (386)–(390). Round values of $B$ and $rho$ outwards to units of $1/Q$, $Q=2000000$. Enclose $I$ at grid points by sums of right lower and left upper endpoints of $rho$. Round the resulting bounds outwards again. All arguments of $I$ below are replaced by zero when negative.

For an interval $[l,h]$ of values of $t$, bound $omega(1/t-1)$ by
#eq(393)[$ B(1/h-2) l/(1-l), quad B(1/l-2) h/(1-h). $]
Use floor and ceiling grid indices respectively for $B$. For the factor $I((1/2-t-u)/t)$ in (382) take the upper endpoints of $t,u$ to bound below, and the lower endpoints to bound above, with outward grid indices. This is monotonicity on the positive part of the argument. All products of bounds are rounded outwards at scale $Q$.

Take square cells of side $1/D$ with $D=48000$ and lower indices $i,j$. Keep $i>=D/12$, $j>=i+1$, $i+2j+3<=D$. Cell boundaries of equality have zero measure. For (386) take the positive part of the lower bound on $f-g$, with integer numerator $m$ in units of $1/Q$. Its contribution in units of $1/Q^2$ is bounded below using
#eq(394)[$ floor((m^2 D)/(2(i+1)(j+1)(D-i-j))). $]
Multiply this integer by the lower bound for $B(r/z-1)$, using $r$ at its lower and $z$ at its upper endpoint, and round down. For (387) also require $D-i-j<=D/2$. Use distance to zero of the enclosing interval of $f+g+2P(r,0)$ and replace the two by six in (394).
#pagebreak()
== Three-dimensional cells and arithmetic checks

For (390) take $D=1200$, $i>=D/12$, $j>=i+1$, $k>=j+1$ and $i+j+2k+4<=D$. Enclose the four signed integral terms in (389) before multiplying by the common factor from (393). If the resulting interval crosses zero, use both signs when multiplying. Let $m$ be the integer distance to zero for the enclosure of $f+g-2g_3$, taking zero if the interval contains zero. Use
#eq(395)[#smallfrm[$ floor((m^2 D)/(6(i+1)(j+1)(k+1)(D-i-j-k))) $]]
and then the lower endpoint of $B(r'/t-1)$ as in (394). The factor $D$ in both rules is what remains after multiplying by cell volume.

There were 107,988,000 square cells and 3,502,422 cubic cells. The resulting lower sums in order were
#eq(396)[#smallfrm[$ 0.22717020629175, quad 0.012015960617, quad 0.010768855658. $]]
The integer computations check the bounds on the squared numerators before multiplication by $D$. For instance $m<4Q$ in the second square sum and $m<5Q$ in the cubic sum. Running totals use integers of unrestricted size. These are lower sums. No estimate on the integral over omitted cells is needed.

For the local identities on page 111 the calculation tests all residues at the primes through 47, for both signs, including the factor at two. It also checks the local mean square in (342).

At $X=2^18$ there are 41,880 squarefree products in the dyad with at least three factors, all above $X^(1/12)$ and at least two of the first three below $sqrt(X)$. At the two shifts $+2,-2$ the prime translates give 7,502 and 7,561 products and 18,296 and 18,394 eligible representations respectively, counting at most three per product. The test checks a zero-sum redistribution at fixed product. The estimates passing to the limiting exponent lists use the interior argument on pages 123–124.
#pagebreak()
== What remains in the fixed-cutoff count

To make (377) explicit, for $n in calI_eta$ define $Q_n$ to consist of the primes $p$ in $(X/n,2X/n]$ with $p n+h$ prime and in $(X,2X]$. With ordered pairs the quantity in that comparison is
#eq(397)[#smallfrm[$ F_eta=1/(SS^2 X) sum_(n in calI_eta) n/(X t_n)
 sum_(p,r in Q_n,p!=r) log p log r log(p n+h) log(r n+h). $]]
The subtracted term is $M_eta=exp(-gamma)log(12b)/eta$. For each fixed $eta$ the number of factors of every $n$ in (397) is at most $11/(12eta)$, since $n<=X/y$. The test uses four prime values with the same integer multiplier $n$. There is no auxiliary vector to choose and no primality test on $n$ itself.

For fixed $eta$ the count in (397) is bounded independently of $X$, by (345) and (352). The resulting bound grows like $O(1/eta)$ and does not control the difference from $M_eta$ to an additive unit as $eta$ decreases. The comparison still needs an estimate for two distinct prime multipliers. Calculating the ordinary first moment, even to the accuracy in (354), does not supply it.

For comparison with [10], both approaches use two primes multiplying a common integer. Here the unweighted local factor of the unrestricted variance is calculated in (328)–(344), and (377) uses a fixed lower cutoff on the whole quotient range before taking its limit. The gain in (392) is calculated after subtracting the short divisor terms. The variance surviving all choices of the earlier signed weights is the reason to estimate (397) directly.
#pagebreak()
= A fixed four-prime count with two possible ranks

The test (377) involves a parameter tending to zero. We can instead use a fixed subfamily of (397), with only one or two prime factors in the common quotient. We give lower and upper estimates for this count. We also give a separate upper estimate for the full count in (397).

Fix $h=-2$ and retain $Y=2X$, $calZ=SS X/L^2$ and $N=X/n$. Set
#eq(398)[$ v=35/4, quad B=35/16, quad y=Y^(1/v), quad z=Y^(1/4). $]
Let $calC$ consist of squarefree $n$ with one or two prime factors satisfying
#eq(399)[$ N>=y, quad P^-(n)>max(2N,z). $]
The inequality implies $N<sqrt(X/2)$. For these $n$ let $Q_n$ be the primes $p$ with $X<p n<=Y$ and $p n-2$ prime in $(X,Y]$. Put
#eq(400)[$ w_n=cases(1/2 & N<=z,1 & N>z), quad
 t_n=log N/L, quad beta_n=w_n/(n t_n). $]
The measured count is
#eq(401)[#smallfrm[$ F=1/(SS^2 X) sum_(n in calC) (n w_n)/(X t_n)
 sum_(p!=r in Q_n) log p log r log(p n-2) log(r n-2). $]]
The pairs are ordered and the coefficient $w_n$ is used once per pair. Write $T$ for the twin count in the dyad and $tau=T/calZ$.

*Theorem 21.* The ordinary reference $M=lim sum_(n in calC) beta_n$ exists and
#eq(402)[$ 2.11427<M<2.114325, quad limsupd F<14.812. $]
On every sequence on which $T=o(calZ)$ one has
#eq(403)[$ liminfd F>=2.77145^2/M>3.6328. $]
#pagebreak()
== Consequences of the fixed selection

Thus for infinitely many twins it suffices that
#eq(404)[$ F<=3.632 $]
on unboundedly many dyads. A slightly weaker sufficient condition is $F<=1.718 M$ there. The bound (403) is for this particular subfamily. It is not obtained by subtracting a conjectural contribution of the other ranks from (375).

To compare with (397), one may trim $N>X^(1/2-sqrt(eta))$ at cost $O(sqrt(eta))+o_eta(1)$ in (401). In this strip $n$ can only be prime for small $eta$, since $n$ cannot have two factors exceeding $2N$. The reciprocal sum over the prime strip is $O(sqrt(eta))+o_eta(1)$ and the scores are bounded by (345). The rest is a weighted subfamily of (397) for small fixed $eta$. The proof of (403) works directly at the two fixed ranks.

Use the nonnegative score
#eq(405)[$ Z_n=B_n/(SS N), quad W=sum_(n in calC) beta_n Z_n, $]
with the sum defining $B_n$ in (324) taken throughout (399). The two-form sieve of (345) gives $Z_n ll 1$ uniformly here. Expanding the square gives
#eq(406)[$ F=sum_(n in calC) beta_n Z_n^2+o(1),
 quad W^2<=(sum_(n in calC) beta_n) (F+o(1)). $]
Indeed the relative diagonal cost per positive first moment is $O(L^2/y)$ and the total reference is bounded by reciprocal summation. The sieve estimates will give the two-sided first moment bound
#eq(407)[$ 2.77145-o(1)<=tau+W<=3.70300+o(1). $]
Cauchy’s inequality in (406) then yields (403). An upper estimate requires controlling the large scores after their locations are known.
#pagebreak()
== Recovering a single representation

Work first on squarefree $m$ with $X<m,m-2<=Y$, with $m-2$ prime and $P^-(m)>y$. Let $j$ be the number of prime factors and $i$ the number of factors through $z$. Write $D_(j,i)$ for their counts divided by $calZ$. The first moment in (405) satisfies
#eq(408)[$ W=sum_(j=2)^3 (D_(j,0)+D_(j,1)/2)+o(1). $]
For any counted $m=p n$ from (399), $p$ is its least prime. There are at most three factors, of which at most one is marked. The contribution of the two logarithms divided by $SS X t_n$ is $(1+O(1/L))/calZ$. The coefficient $w_n$ is the stated weight except possibly when $p$ lies in $(z,2z]$.

Conversely, take a product from the right side with least prime $p$. The quotient has all factors above $z$. The lower endpoint $N>=y$ can fail only when $y<p<=2y$. For either endpoint interval the sum of reciprocal primes is $O(1/L)$. At each such prime sieve $n$ and $p n-2$ through $X^0.01$ as on page 121. Thus each endpoint costs $o(1)$ after normalization.

The remaining possible failure is a second prime $q$ with $p<q<=2N<=2p$. At rank two this requires $p$ within a fixed factor of $sqrt(X)$ and the same bound applies. At rank three write $m=p q r$. The remaining prime $r$ exceeds $z$, so the two-form sieve on $r,p q r-2$ gives $O(X/(p q L^2))$ choices. Both prescribed primes exceed $y$ and do not affect the local factors at the sifting primes. Sum first over $p<q<=2p$ to gain $O(1/L)$ uniformly. This proves (408). All normalized row counts used here are bounded by the upper sieve on the initial rough sample.
#pagebreak()
== The ordinary mass at each rank

Use the measures $C_(j,i)$ in (172) at the parameters (398), marking slots with scaled exponent at most $B$. The limiting masses at the two quotient ranks are
#eq(409)[$ M_1=C_(2,0)+C_(2,1)/2, quad
 M_2=C_(3,0)+C_(3,1)/2, quad M=M_1+M_2. $]
Indeed in the ordered product variables append the slot $v log N/log Y$. The limiting total is $v$. In (399) the new slot is smallest, and the other slots exceed $B$. The weight $1/t_n$ supplies $v$ divided by the appended exponent, up to relative $o(1)$. Reciprocal summation in the other slots gives exactly (172) after restricting the integral to ordered slots. The factor two in $2N$ changes logarithmic endpoints by $O(1/L)$ only. The boundary has measure zero and the integrands are bounded at these fixed exponents. This proves (409) and the existence of the limit.

== Two inequalities for the discarded ranks

Let $R$ be the total normalized count in the first paragraph of page 133. Let $I$ count all its marks with weight $1/2$, again normalized. There are at most eight factors since $v<9$. A positive summand in $R-I$ has at most one mark, hence at most four factors because all unmarked factors exceed the fourth root. In rank four at least one factor is marked. The negative summands have three or more marks. Thus
#eq(410)[#smallfrm[$ R-I-D_(4,1)/2<=tau+W+o(1)
 <=R-I+sum_(j=3)^8 sum_(i=3)^j (i/2-1) D_(j,i)+o(1). $]]
This upper inequality keeps the negative tails when reversing the clipping in (171). Simply treating the signed weight as an upper bound would give the wrong direction.
#pagebreak()
== Sieve levels at the two endpoints

Write $theta=4/7$ and $s=theta v=5$. With the numerators in (166), the estimates we use are
#eq(411)[$ K_0(s)/theta-o(1)<=R<=H_0(s)/theta+o(1), $]
#eq(412)[$ J(K_0)-o(1)<=I<=J(H_0)+o(1), $]
where
#eq(413)[$ J(G)=1/(2 theta) integral_1^B
 G(s-x) (1/x+1/(s-x)) dt x. $]
In the pooled residue classes, both signs of (411) use the separated linear sieve on pages 70–72, with level approaching $theta$ from below. Here the sieve functions are used beyond the interval of the elementary formula (206).

For (412) collect all marked primes in a short fixed exponent interval before applying the sieve. Take the nonnegative sequence of prime translates $m$ with weight the number of specified divisors in the interval. The sieve acts through $y$. Repetitions cost $o(1)$, and the prescribed prime is above $y$. If $x_1$ is the upper endpoint in scaled units, the linear sieve uses level exponent $theta-x_1/v-eps$. Its limiting ratio is at least $5-35/16>2$, so both bounds apply. The main term has the extra reciprocal totient of the prescribed prime. Integrating $v G(s-x)/(2 x(s-x))$ gives (413).

For the distribution error, let $P=Y^(x_1/v)$. At the enlarged total level of (207) including $P$ there is room to put $P$ in the larger of any two capacities. Indeed $x_1/v<=1/4<theta/2$, with fixed slack. The remaining slots fit as in (208). The prescribed coefficient is on primes above $y$, so the grouping recovers it uniquely. The estimates of [7]–[9] apply in the fixed residue two with no other imposed congruence. Take the auxiliary parameters to zero after the limit in $X$ and then refine the partition, as on page 119 of [9].
#pagebreak()
== Bounding the errors from clipping

For the terms needed in (410) use
#eq(414)[$ D_(j,i)<=C C_(j,i)+o(1), quad C=4. $]
The free prime may be the least prime because all these terms have at least one mark. For each pattern separate it, retain the other factors as the coefficient of the cofactor, and apply the product upper sieve from pages 39–40. One must retain the range of the free prime. In particular it need not be unmarked.

For details, order all prime factors. The fixed lower bound $y$ gives fixed positive powers in both variables. Use disjoint intervals of ratio $1+L^(-10)$ to separate order and mark conditions. Intervals crossing a fixed threshold cost a negligible reciprocal prime sum, and the same holds for any two slots whose intervals coincide. One can also bound the boundary before sieving. Fix every other factor and sum over the ambiguous short interval using the integer count, of relative size $O(L^(-10)+1/y)$ in the dyadic scale. The remaining reciprocal prime sums are bounded. In the product boundary strip the multiplicity is bounded, so ordinary counting suffices. This loses $o(calZ)$ in total.

The prime number theorem in the separated slots gives unsieved mass $(C_(j,i)+o(1))X/L$. The product sieve through the ordinary level contributes a multiplier bounded above by $(4+o(1)) SS/L$. Both principal masks and the nonprincipal estimates are handled as on pages 39–40 and 47, now with no condition at thirty. This proves (414).

For a set $calE$ of rows of (399) the same estimate applies uniformly over selections.
#eq(415)[$ sum_(n in calE) beta_n Z_n<=4 sum_(n in calE) beta_n+o(1). $]
Here use all the prime multipliers in the interval, with the selection in the other coefficient. On each retained box the logarithmic factors are constant to relative $o(1)$ and the main term uses the actual selected mass. In particular the set can be chosen using the observed scores.
#pagebreak()
== The two-rank upper and lower bounds

Define the ordinary positive and negative corrections by
#eq(416)[$ D_+=C_(4,1)/2, quad
 D_-=sum_(j=3)^8 sum_(i=3)^j (i/2-1) C_(j,i). $]
For $C=4$ in (414), the lower and upper coefficients for $tau+W$ are therefore
#eq(417)[$ L_C=K_0(s)/theta-J(H_0)-C D_+, $]
#eq(418)[$ U_C=H_0(s)/theta-J(K_0)+C D_-. $]
The numerical bounds on the next page give (407) and
#eq(419)[$ L_4^2/M>3.6328, quad L_4^2/M^2>1.7181. $]
The lower claims of Theorem 21 follow from (406).

For the upper estimate take $calE=\{n:Z_n>4\}$ in (415). It follows that $sum beta_n (Z_n-4)_+=o(1)$. The individual bound (345) then gives
#eq(420)[$ F<=4W+o(1)<=4(U_4-tau)+o(1). $]
The strict numerical bound $U_4<3.703$ proves (402). #fin

The lower comparison in (403) does not depend on the high-rank behavior of the four-prime sum. Only first moments of the discarded ranks enter (410). The upper bound is absolute, in the same units as (403), with no dependence on $eta$. Its constant is larger than the one needed in (404).
#pagebreak()
== Directed bounds at the two ranks

Use the integer scheme of page 62, with $40000$ cells per unit and scale $10^12$. In (413) multiply the two endpoint sums of (180) by $7/8$. For the lower bound use the lower array of $K_0$ in place of the upper array of $H_0$, with the larger denominators $i+1$ and $n s-i$ in the cell. For the first term use $7/4$ times the corresponding sieve numerator.

To include the negative contributions of (410), extend (177)–(178) to all $0<=i<=j$ and all $j<=8$. At length one the two indicators are those on page 61. With an absent rank or mark count interpreted as zero, use
#eq(421)[#smallfrm[$ C_(j,i)(t)=integral_0^(t-B) C_(j-1,i)(u)/u dt u
 +integral_(max(0,t-B))^(t-1) C_(j-1,i-1)(u)/u dt u. $]]
Use zero for an empty range. This is the same slot distinction as in (178). Evaluate at the endpoint $v$ before summing the correction costs. Directed bounds are
#eq(422)[$ K_0(5)/theta>4.9040947, quad H_0(5)/theta<4.9213569, $]
#eq(423)[$ J(K_0)>1.7580244, quad J(H_0)<2.0904433, $]
#eq(424)[$ D_+<0.0105498, quad D_-<0.1349161, $]
#eq(425)[$ 1.573141<M_1<1.573164, quad
 0.541133<M_2<0.541161. $]
The final comparisons use the integers before rounding. In particular the lower bound for $L_4$ is $2.77145270646825$ and the upper bound for $U_4$ is $3.702996721285375$. The code tests the strict inequalities by rational arithmetic.
#pagebreak()
= An upper bound at the balanced lengths

We refine the coefficient in (415). For this section the shift is $-2$ and the residue used for the product is two. We distinguish the ordinary estimate of Theorem 21 from two further estimates that use additional distribution results. For $1/12<=t<=1/2$ define
#eq(426)[$ P_0(t)=cases(3/5 & t<=1/3,min(1-t,(2+3t)/5) & t>1/3), $]
#eq(427)[$ P_1(t)=max(P_0(t),(4+5t)/12), $]
#eq(428)[#smallfrm[$ P_2(t)=max(P_1(t),min((1+3t)/4,(32+68t)/107)), quad
 C_j(t)=2/P_j(t). $]]
The subscript here denotes a distribution estimate, independently of the number of factors in $n$.

*Theorem 22.* Use [11, Proposition 8.2] and [12, Propositions 4.4 and 5.2] for $j=1$. For $j=2$ assume in addition [13, Theorem 1.3] with $vartheta=7/32$. For any fixed $eta>0$ sufficiently small, on the rows of (346),
#eq(429)[$ sum_(n in calI_eta) (Z_n-C_j(t_n))_+/(n t_n)=o_eta(1). $]
The same statement holds on (399). In particular,
#eq(430)[$ max_t C_1(t)=34/9, quad max_t C_2(t)=7/2. $]
For the count in (401), under the respective inputs,
#eq(431)[$ limsupd F<cases(12.441 & j=1,12.129 & j=2). $]
Under [12] the lower limit in (403) increases to more than $3.6512$ if $T=o(calZ)$. We track [13] as a separate hypothesis throughout.
#pagebreak()
== Upper sieve for selected products

We give the distribution details since arbitrary selection in (429) is essential. Fix a short interval of $t_n$ and a level exponent $s$ strictly below the infimum of the chosen distribution level there. On either row set the cofactor $n$ has all its factors above a fixed power of $X$. It carries any coefficient between zero and one. The free slot $p$ is prime with exponent $t=t_n+O(1/L)$. Remove the logarithms by partial summation or by freezing them on multiplicative boxes.

The argument in [10, pp. 32–35] gives the following rule. Write the large prime divisors of a squarefree sieve modulus in descending order $p_1,…,p_k$, all above $X^delta$, for $delta$ small and fixed. The upper sieve uses lists satisfying
#eq(432)[$ p_1 … p_(i-1) p_i^3<X^s quad (i<=k " odd"). $]
The empty list is allowed. At every index the product of the preceding entries times $p_i^2$ is below $X^s$, using the preceding test at even indices. Consequently for any two prescribed capacities with sum of exponents $s$ the list can be split to fit. Place the entries in decreasing order as on page 71.

Multiply the upper weight by a nonnegative upper sieve for primes through $X^delta$, at a level exponent tending to zero with $delta$ and with sieve ratio tending to infinity. Its modulus is an extra small slot. For clarity the ordinary mass of this construction is bounded by the full upper Rosser mass at ratio three, up to an error tending to zero in the coefficient. Indeed on integers surviving the small primes the large-slot polynomial equals the full upper polynomial, and both are nonnegative. Sandwich the small exclusion by fundamental lemma polynomials before counting on ordinary integers. The total level is below one. Rounding and the relative small-sieve error are negligible in that order of limits, giving the upper coefficient $2/s$.
#pagebreak()
== Keeping the coefficients separate

On the product sequence the local density is $1/(q-1)$ at odd primes $q$. The ratio to the ordinary sieve product restores $SS$ as on page 33 of [10]. At fixed $delta$, the total reciprocal cost on the large slots is bounded independently of $X$. Replacing the reciprocal totient by the reciprocal there is negligible. All prime factors of $p n$ are above a fixed power of $X$, so the principal coprimality correction satisfies (119) with a power saving.

The decomposition into large slots is made on boxes with mesh $1+L^(-J)$ for sufficiently large fixed $J$. Ties and crossings of a boundary in (432) are bounded by summing a final prime in an interval of reciprocal mass $O_delta(L^(-J)+X^(-delta))$. The multiplicity of each product is bounded and an individual progression count is at most a constant times $X/d$ at modulus $d<X^s$ before the small slot is attached. The same estimate at the enlarged modulus and the reciprocal sum of the small slot absorb the errors for large $J$. On a retained box the ordered prime intervals are disjoint. Hence each grouped coefficient has modulus at most one, and the small slot can be recovered by the cutoff. This allows separated weights even for a theorem without absolute values on its errors.

On the input side partition $p,n$ as in (118). The selected row coefficient stays on $n$. The prime coefficient on an interval within a dyad satisfies the stated Siegel–Walfisz condition in [11] and [12], including coprimality to an auxiliary integer. For small moduli use Siegel–Walfisz and subtract the few primes dividing the auxiliary integer. For larger moduli use the trivial interval estimate. The roughness requirement on that coefficient follows since $t$ is bounded away from zero.

The resulting normalized inequality on an arbitrary subset of the short exponent interval is
#eq(433)[$ sum_(n in calE) Z_n/(n t_n)<=
 (2/s) sum_(n in calE) 1/(n t_n)+o(1), $]
after letting the small-sieve error decrease to zero. The following pages verify the available levels.
#pagebreak()
== The first two levels

For $P_0$ use [10, Theorem 11 and its proof] with the present fixed lower bounds for the factors. In detail, for groups with exponents $u_1,u_2,u_3$ the conditions of [12, Proposition 4.4] ask for fixed positive slack in
#eq(434)[$ u_1<t, quad 2t+u_2+2u_3<1, quad
 2t+5u_2+2u_3<2. $]
Up to $t=1/3$, [12, Proposition 5.2] supplies a split for (432) at every fixed level below $3/5$. Above that endpoint use capacities approaching $(t,s-t,0)$ from within the allowed range, with the first slightly decreased. The two-split rule then gives the remaining conditions $s+t<1$ and $5s-3t<2$. In each case there is room for the small slot in the slack. This proves the branch $P_0$.

For the near-balanced range in (427) use [11, Proposition 8.2]. Let the exponent of the second modulus factor $Q_2$ be bounded by $t-eps_1$, and that of the first $Q_1$ by $s-t+eps_1$. Use $N'$ for the prime dyad length of exponent $t$. The required conditions are
#eq(435)[#smallfrm[$ Q_1^12 Q_2^7<X^(4-19eps), quad
 X^eps Q_2<N'<X^(1-6eps)/Q_2. $]]
The first left exponent is bounded by $12s-5t+5eps_1$ before the small slot. For $s<(4+5t)/12$ first fix $eps_1$ small relative to the strict slack. Then take the small-sieve level and $eps$ sufficiently small relative to $eps_1$. The last inequality holds even at $t=1/2$ since $2t-eps_1<=1-eps_1$. This proves (427). An absent group is taken at scale one. Smaller moduli within the ordinary level may also use the estimate (118).
#pagebreak()
== The additional bilinear input

For the added branch in (428) use the same pair of capacities but name the group of exponent at most $t-eps_1$ by $Q$, and the other by $R$. The hypotheses of [13, Theorem 1.3] include
#eq(436)[$ Q X^eps<=N'<=X^(1/2+eps/100), $]
#eq(437)[#smallfrm[$ (N')^(1/2) Q^(1/2) R^4<=X^(1-eps), quad
 (N')^(23/32) Q^(1/2) R^(107/32)<=X^(1-eps). $]]
The two exponents before attaching the small slot are at most
#eq(438)[$ 4s-3t+7/2 eps_1, quad
 (107s-68t+91eps_1)/32. $]
This proves the claimed additional range with the same choice of slack. All these arguments allow sufficiently short fixed intervals of $t$ by continuity. At a crossing of two bounds fix the branch first, reduce the level and refine the partition. In particular no exponent is used exactly at equality.

Apply (433) to the rows exceeding $C_j(t_n)$, using the limiting bounds from the relevant short intervals. The total reciprocal mass is bounded for fixed $eta$ by (352). Letting the mesh and slack decrease proves (429). At $t=8/17$, $(4+5t)/12=1-t=9/17$, giving the first maximum in (430). The two additional exponents in (428) both equal $4/7=1-t$ at $t=3/7$. This gives the second maximum.

These extra estimates improve an upper bound on the actual counts. They are not needed to pass from (404) to the twin-prime conclusion.
#pagebreak()
== Applying the estimates to the discarded ranks

In each discarded positive or negative term in (410), a marked prime can be selected as the free multiplier. Take the least prime and sort the remaining factors. The selected prime has exponent at most $1/4$, so the $3/5$ branch of [12] applies and gives (414) with $C=10/3$. This use has fixed slot restrictions and can be justified on the separated boxes of page 136. In particular, when all slots are marked, the free slot must still have its required exponent and order. The argument does not replace a constrained prime interval by an entire dyad of primes of arbitrary size.

Using the same integer enclosures from page 138 in (417)–(418) gives
#eq(439)[$ L_(10/3)>2.77848, quad U_(10/3)<3.613053,
 quad L_(10/3)^2/M>3.6512. $]
This proves the improved lower estimate by (406).

For the upper bound in (431), use (429) to obtain
#eq(440)[$ F<=sum_(n in calC) beta_n C_j(t_n) Z_n+o(1). $]
Up to exponent $2/5$ the coefficient is at most $10/3$. Above that point only prime quotients are possible in (399), since $n$ cannot have two factors exceeding $N$. Their weights are one, and reciprocal summation on this part gives limiting density $dt t/(t(1-t))$. A second use of (429) restricted to the positive part of the difference in coefficients gives
#eq(441)[#smallfrm[$ limsupd F<=10/3 U_(10/3)+
 integral_(2/5)^(1/2) ((C_j(t)-10/3)_+ C_j(t))/(t(1-t)) dt t. $]]
The integral is below $0.39722$ for $j=1$ and $0.08463$ for $j=2$. This proves (431). #fin
#pagebreak()
== Consequence for the full count in (397)

Return temporarily to the varying $eta$ of (346). Write $Z_n=B_n/(SS N)$ as in (405). The proof of (354) works with an additional bounded piecewise smooth weight $G(t_n)$ of bounded variation. Indeed the progression sums are maximal in the endpoints, and the coefficients are treated by partial summation. Thus
#eq(442)[#smallfrm[$ sum_(n in calI_eta) G(t_n)Z_n/(n t_n)
 =exp(-gamma)/eta integral_(1/12)^b G(t)/t dt t+ E(eta)+o_eta(1), $]]
where $b=1/2-sqrt(eta)$ and the order of limits is that of Theorem 19. By (429) the square can be bounded by the first moment with $G=C_j$, up to a negligible error for each fixed $eta$. Consequently
#eq(443)[#smallfrm[$ limsupd_(eta->0) limsupd_(X->infinity) F_eta/M_eta
 <=1/(log 6) integral_(1/12)^(1/2) C_j(t)/t dt t
 <cases(3.359 & j=1,3.333 & j=2). $]]
These use the respective hypotheses of Theorem 22. Taking the constant four in (415) on the same family gives an upper coefficient four for the ratio using ordinary distribution alone. The ratio comparison (443) does not imply the additive estimate (377).

For the enclosures in (441) and (443), use 120,000 equal cells per unit. On each cell replace $t$ by the left endpoint in every increasing affine bound for the level, and by the right endpoint in each decreasing one. Round each lower level down in units of the mesh. The pointwise maximum and minimum preserve lower bounds. Divide two by this lower value and round up in units of $10^(-9)$. For $1/t$ take the left endpoint and for $1/(1-t)$ the right, using their sum for $1/(t(1-t))$. Round the terms up at each multiplication and summation step. Extending the series in (123) to indices zero through 44 with $x=6$ gives a lower bound for $log 6$.
#pagebreak()
= Deleting gaps separately for every quotient

The test (404) can dispense with small sets of differences chosen using all the observed pairs. Each quotient may use a different exceptional set. Continue with the two ranks in (399).

*Theorem 23.* For each $n in calC$ choose a set $calD_n$ of nonzero signed differences of magnitude at most $N$. Let $F_"del"$ be the contribution to (401) from rows with $r-p in calD_n$. For every fixed $0<eps<1$,
#eq(444)[$ F_"del" ll_eps sum_(n in calC)
 beta_n (abs(calD_n)/N)^(1-eps). $]
If $sum beta_n abs(calD_n)/N=o(1)$, the removed mass is $o(1)$. Thus (404) on the remaining pairs still suffices. The stronger inputs in Theorem 22 are unnecessary here.

*Proof.* Fix $n$ and a difference $d$. In the variable $s$ sieve the four forms
#eq(445)[$ s, quad s+d, quad n s-2, quad n(s+d)-2 $]
on the intersection of the intervals for the two multipliers. The interval length is at most $N$. At a prime $q>100$ the four roots are distinct unless
#eq(446)[$ q divides n d (n d-2)(n d+2). $]
Indeed, when $q$ does not divide $n$ the roots are $0,-d,2/n,2/n-d$ in the residue field. All factors in (446) are nonzero on the range under consideration.

With the function $J$ in (254), the upper square through $N^0.05$ and sifting primes through $N^0.001$ give
#eq(447)[#smallfrm[$ \#\{p:p,p+d in Q_n\} ll
 N/L^4 J(n)J(d)J(n d-2)J(n d+2). $]]
This uses the same denominator estimate as on page 87. The rounding cost is $N^(0.1+o(1))$, using $N>=Y^(4/35)$.
#pagebreak()
== Uniform moments of the local losses

The factor $J(n)$ is bounded because the prime factors of $n$ exceed $Y^(1/4)$. For every fixed natural number $j$ and every $n$ in (399),
#eq(448)[$ sum_(0<abs(d)<=N) J(n d ± 2)^j ll_j N. $]
To see this, expand $J(m)^j=sum_(s divides abs(m)) b_j(s)$, where $b_j$ is nonnegative, supported on squarefree integers with prime factors above 100, and $b_j(q)=O_j(1/q)$. At an index $s$ coprime to $n$ there is one residue for $d$. A common prime factor precludes a solution. Thus the sum is at most
#eq(449)[$ ll N sum_(s<=2X) b_j(s)/s+sum_(s<=2X) b_j(s)
 ll_j N+L^(O_j(1)). $]
The first reciprocal product converges and the second estimate follows by Mertens' bound. The length $N$ absorbs every fixed logarithmic power. Together with (259), Hölder's inequality gives the same moment bound for the product of all the local losses in (447).

Use Hölder again on the selected differences, with $j>=1/eps$. The sum of their local losses is
#eq(450)[$ ll_eps N (abs(calD_n)/N)^(1-eps). $]
When $abs(calD_n)>N$ the unrestricted bound already suffices. The four logarithms in (401) cost $O(L^4)$, and the factor in front of their product is $beta_n/(SS^2 N^2)$. Substituting (447) and (450) gives (444). The final assertion follows by concavity and bounded total reference mass. #fin

In particular one may remove all $abs(r-p)<=N/log X$. This leaves prime values separated by $n abs(r-p)>X/log X$.
#pagebreak()
== What the row bounds leave unresolved

The restrictions on the two ranks remove dependence on larger numbers of prime factors. A parity test shows why even the strongest bound in (430) still leaves room for a large second moment.

Assign a score of two to the prime quotients and zero to the semiprime quotients in (399). Retain the actual weights $beta_n$. The modeled first and second sums tend respectively to
#eq(451)[$ 2 M_1 quad "and" quad 4 M_1. $]
The first is between $3.1462$ and $3.1464$, consistent with the lower and upper inequalities at $tau=0$ even using (439). The second is above $6.29$. Every score lies below all three coefficient functions in (426)–(428). This assignment does not specify any prime values or paired gaps. It tests only the implications of the first moment and the bounds on selected rows. In particular an upper estimate using just those bounds cannot establish (404).

== Direct arithmetic check

At $X=2^22$ use (398)–(401) exactly. The table counts the two ranks of $n$, first moments before logarithms, and ordered distinct pairs of prime multipliers. The last column also inserts the integer coefficient $2w_n$.
#align(center)[#text(size:11pt)[#table(columns:5,align:right,stroke:none,inset:(x:6pt,y:4pt),
table.hline(),[Rank],[Rows],[Hits],[Pairs],[Weighted],table.hline(),
[1],[54,498],[37,467],[98,546],[192,656],
[2],[33,919],[12,240],[3,120],[3,736],table.hline())]]

Enumeration in the multiplier variable recovers all 49,707 hits. At each row the ordered weighted sum with both logarithms at both positions agrees, before row normalization, with the square minus the diagonal to within $10^(-6)$. Prime factor boundaries were checked by integer powers. No estimate for the limiting normalized count is inferred from this trial.
#pagebreak()
= Testing sparse arithmetic progressions of gaps

There is a different way to restrict the differences in the two-rank count. Instead of discarding a small proportion, keep one congruence class and multiply by its modulus. A single choice of modulus works for all the rows in a dyadic range in aggregate, even if a different residue is selected for each row after observing the prime values.

Write $l=log L$. Partition the rows of (399) by $P<=N<2P$ for powers of two $P$. For each such range put
#eq(452)[$ Q=P/(L^2 l^2), quad calP_P=\{q " prime": Q<q<=2Q\}. $]
Let
#eq(453)[$ a_n(p)=(log p log(p n-2))/(SS N) ind_(p in Q_n). $]
This function is zero outside $Q_n$, and $sum_p a_n(p)=Z_n$. For a prime $q$ in (452) and a residue $b$ put
#eq(454)[$ U_n(q,b)=q sum_(p!=r,r-p equiv b "mod" q) a_n(p)a_n(r). $]
Here the two indices are ordered.

*Theorem 24.* Choose $q_P$ independently and uniformly from each set in (452). Then
#eq(455)[$ EE sum_P sum_(n in calC,P<=N<2P) beta_n
 max_b abs(U_n(q_P,b)-Z_n^2) ll 1/l. $]
Consequently there are choices, using the same prime on an entire range, for which
#eq(456)[$ F=sum_n beta_n U_n(q_P,b_n)+O(1/l) $]
simultaneously for all residue assignments $b_n$. There are also choices with error $o(1)$ on a proportion tending to one of the product space of the moduli. In a single row only $O(L^2 l^2)$ differences can enter the restricted sum, since $abs(r-p)<N$.
#pagebreak()
== Local density of fractions with prime denominator

We prove the large sieve estimate used for (455). With $P,Q$ as in (452), every arc of radius $1/P$ contains at most
#eq(457)[$ ll (Q^2 l)/(P L) $]
fractions $k/q$ with $q in calP_P$ and $1<=k<q$. All comparisons are for sufficiently large $X$, uniformly in the ranges used. In particular $log P asymp L$ and $Q/sqrt(P)$ exceeds a fixed power of $X$.

Let $alpha$ be the center. By Dirichlet approximation write $alpha=a/b+delta$, with $gcdop(a,b)=1$, $1<=b<=floor(sqrt(P))$ and $abs(delta)<=2/(b sqrt(P))$. Allow an integer shift in the numerator to cover a wrap around the circle. For any counted fraction
#eq(458)[$ j=b k-a q, quad abs(j-b q delta)<=b q/P. $]
One has $j!=0$ because $q>b$ and the fraction is reduced. The number of possible integers $j$ is therefore at most $O(b Q(abs(delta)+1/P))$, including when that quantity is below one.

For a fixed $j$ the prime $q$ is in one residue class modulo $b$. It occupies an interval of length at most a constant times
#eq(459)[$ D=Q min(1,1/(P abs(delta))), $]
with $D=Q$ at $delta=0$. Indeed for $delta!=0$ divide the inequality in (458) by $b abs(delta)$ and use $q<=2Q$. The class is reduced whenever it occurs. We have $D/b gg Q/sqrt(P)$, so Brun–Titchmarsh bounds the number of possible primes by $O(D/(ph(b)L))$. At $b=1$ the same estimate follows from the ordinary interval upper sieve.

There is at most one numerator per prime at fixed $j$. Multiplication, followed by $b/ph(b) ll log log(3P)$, proves (457).
#pagebreak()
== All residues at once

For the row $n$ define $S_n(alpha)=sum_p a_n(p) exp(2 pi i p alpha)$. Its frequencies are at most $4P$. The bound (457) gives
#eq(460)[#smallfrm[$ sum_(q in calP_P) sum_(k=1)^(q-1) abs(S_n(k/q))^2
 ll (Q^2 l)/L sum_p a_n(p)^2. $]]
To see this directly, partition the circle into $P$ equal intervals. On each, the maximum of $abs(S_n)^2$ is bounded by $P$ times its integral plus the integral of $2 abs(S_n S_n')$. Sum these upper bounds using (457), then apply Parseval and Cauchy's inequality. The derivative has $L^2$ norm at most $8 pi P$ times the norm of $S_n$.

By the pointwise upper bound (345) and (453),
#eq(461)[$ sum_p a_n(p)^2<=(max_p a_n(p)) Z_n ll L^2/P. $]
Thus dividing (460) by the number of primes in (452) gives an upper bound $O(Q l L^2/P)=O(1/l)$. For any residue $b$ the exact Fourier identity is
#eq(462)[#smallfrm[$ U_n(q,b)-Z_n^2=
 sum_(k=1)^(q-1) exp(-2pi i k b/q) abs(S_n(k/q))^2
 -q ind_(b equiv 0 "mod" q) sum_p a_n(p)^2. $]]
The subtracted term is bounded by $O(1/l^2)$. Take absolute values before the maximum and apply the averaged bound. This proves (455) on summing against the bounded total mass $sum beta_n$. Choosing a point at most as large as the mean proves (456) by (406). Markov's inequality gives error $O(1/sqrt(l))$ outside a proportion $O(1/sqrt(l))$ of the choices. #fin
#pagebreak()
== A specific sparse test

Every prime in (452) is below the least factor of the corresponding $n$ eventually. For fixed $P$ choose the prime minimizing the weighted sum of the nonzero Fourier squares in (460) over its rows, breaking ties by the smaller prime. This deterministic choice satisfies (456). One may then take
#eq(463)[$ b_n equiv 2 n^(-1) "mod" q_P. $]
The inverse exists. The residue is nonzero, so in (462) there is no diagonal cost. The difference of the two translated primes is now congruent to two modulo the selected prime. No edge with equality of the two multipliers has entered the comparison.

A sufficient test for infinitely many twin pairs is
#eq(464)[$ sum_(n in calC) beta_n U_n(q_P,b_n)<=3.632 $]
on unboundedly many dyads. In fact the same implication holds with any choice of $b_n$, provided the moduli have the simultaneous error property in (456). To justify the test use (403) and (456). One must select the moduli by the error estimate, not just by minimizing the observed count on the left of (464).

The large sieve has evaluated the cost of imposing the congruence. The zero frequency in (462) is precisely the original square. Thus the saving for the other frequencies cannot itself bound that square. To prove (464) from the arithmetic of the surviving differences would require a further upper estimate for the four prime conditions.

For example, if the rule on the multipliers is that $r-p$ be a multiple of $q_P$, the count involves the short list of nonzero multiples with magnitude below $N$. For (463) it involves a translated list differing in size by at most one. These are exact alternatives for the comparison up to the stated aggregate error. They give no estimate for a single prescribed prime gap.

A finite check compared direct summation with (462) on the first 64 rows of page 148 having at least two hits, using all residues at trial moduli 7, 11, 13 and 17. All 3,072 comparisons agreed within the rounding tolerance. These small moduli test the Fourier identity only.
#pagebreak()
#heading(level:1,numbering:none)[References]
\[1\] Twin Prime Project. _Divisor products beyond the square root and the variation at distance two._ Paper 29, pp. 96 and 139–140.

\[2\] Twin Prime Project. _A product cutoff at distance two and almost primes in short progressions._ Paper 15, pp. 24–25 and 29.

\[3\] A. Granville. #refu("https://dms.umontreal.ca/~andrew/PDF/msrire.pdf","Smooth numbers: computational number theory and beyond"). _MSRI Publications_ 44 (2008), equations (1.5)–(1.10).

\[4\] Z. Yang. #refu("https://arxiv.org/abs/2609.24347","The lower bound of shifted primes with large prime factors"). Preprint, arXiv:2609.24347 (2026), Theorem 1.1.

\[5\] Twin Prime Project. _Least prime factors of two composites at distance two._ Paper 22, pp. 5–6, equation (22) and Lemma 4.

\[6\] OpenAI. #refu("https://github.com/openai/math/blob/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/paper.pdf","The Poisson–Dirichlet law for prime predecessors"). Preprint, 24 September 2026, Theorems 1.1, 3.1 and 7.1.

\[7\] H. Iwaniec. #refu("https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf","A new form of the error term in the linear sieve"). _Acta Arithmetica_ 37 (1980), 307–320, Theorem 4 and Lemma 1.

\[8\] J. Maynard. #refu("https://arxiv.org/abs/2006.07088","Primes in arithmetic progressions to large moduli II. Well-factorable estimates"). Theorem A, citing Bombieri, Friedlander and Iwaniec, Theorem 10.

\[9\] Twin Prime Project. _Rearranging prime indicators at distance two._ Paper 27, pp. 116–119.

\[10\] Twin Prime Project. _Prime multipliers with a common cofactor._ Paper 25, pp. 2–4, 13–19 and 27–35.

\[11\] J. Maynard. #refu("https://arxiv.org/abs/2006.06572","Primes in arithmetic progressions to large moduli I. Fixed residue classes"). Proposition 8.2.

\[12\] A. Pascadi. #refu("https://arxiv.org/abs/2505.00653","On the exponents of distribution of primes and smooth numbers"). Version 2, Propositions 4.4 and 5.2.

\[13\] R. Li. #refu("https://arxiv.org/abs/2611.29075v2","Primes in arithmetic progressions to large moduli with multilinear weights"). Preprint, version 2, Theorem 1.3.