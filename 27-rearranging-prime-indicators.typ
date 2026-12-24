#set document(title:"Rearranging prime indicators at distance two", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:23))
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
#align(center)[#text(size:21pt,weight:"bold")[Rearranging prime indicators at distance two]
#v(.6em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 23 December 2026]]
#v(.6em)
#block(inset:(x:11pt))[#text(size:11.4pt)[*Abstract.* We study the information available about prime pairs from prime counts on each side of a gap. We restrict to pairs with no small factors and no divisor in a specified interval of primes. We prove that on almost all of the short intervals and moduli considered, every admissible class has many genuine primes at each position. Nonetheless, the two marginal counts are compatible with every overlap from zero through the smaller count. The rearrangements use actual integers at distance two and artificial prime indicators. We prove two sharp interval comparisons by a hybrid large sieve. A single rearrangement changes both errors by less than their respective bounds, even with arbitrary interval endpoints. A complementary divisor sum gives a separate signed test with an absolute error tending to zero. We center the remaining divisor scores exactly within every least-prime class. A nonnegative version gives a sufficient comparison on long progressions.]]

= The counts on a short interval

Let $X$ tend to infinity, and write
#eq(1)[$ L=log X, quad h=X^0.77, quad z=X^0.0375, quad Q=X^0.04, $]
#eq(2)[$ calP={p " prime": X^0.2222<p<=X^0.27201}, quad
 SS=2 product_(p>2)(1-1/(p-1)^2). $]
We use a slightly wider interval of primes than the two in [1, (389), (417)]. Each is contained in (2) for large $X$ since $log(0.27201/0.2222)>1/5$.

An integer is eligible if it is squarefree, is divisible by no prime at most $z$, and has no prime divisor in $calP$. A row has entries $n,n+2$ with both eligible. Every prime in the scale under consideration is eligible.
#pagebreak()
Fix $X<=y<=2X$, a prime $Q<q<=2Q$ and a residue $u$ with $q divides.not u(u+2)$. Use the rows
#eq(3)[$ y<n<=y+h, quad n equiv u mod q. $]
Let $S$ be their number and let $L_1,L_2$ count respectively the rows having a prime in the first and in the second position. Write $T$ for the number with both prime. Use the reference
#eq(4)[$ H=(SS h)/(q L^2). $]
All these counts depend on the interval and residue. No individual primality observation has yet been changed.

*Theorem 1.* For all sufficiently large $X$, all the indicated $y,q,u$ satisfy
#eq(5)[$ S>119H, quad max(L_1,L_2)<54H. $]
Moreover for every fixed $A>0$ outside a set of pairs $(y,q)$ of relative measure $O_A(L^(-A))$ one has, in every admissible residue simultaneously,
#eq(6)[$ 7.28H<min(L_1,L_2)<=max(L_1,L_2)<16H, quad S<235H. $]
The upper estimate for $S$ holds without exceptions. Relative measure uses ordinary length for $y$ and counting measure for $q$.

In particular the number of rows with two composites exceeds the number of rows with two primes by more than $11H$, even in exceptional cells. Indeed
#eq(7)[$ (S-L_1-L_2+T)-T=S-L_1-L_2. $]
For the actual matching we know only from the two margins that
#eq(8)[$ max(0,L_1+L_2-S)<=T<=min(L_1,L_2). $]
The first member of (8) vanishes under (5). The lower estimates in (6) show that the other member can be large on exactly the same set of rows.
#pagebreak()
== What is allowed to move

In a given cell, retain each integer and its factorization. Attach the two prime indicators as separate labels at the two positions in the row. Keep the first labels fixed and allow a permutation of the second labels within the cell. When a label moves, the new indicator can disagree with genuine primality. In particular we are not permuting factors of the integers or prescribing that the newly selected numbers be prime.

*Corollary 2.* For every cell in Theorem 1, every integer between zero and $min(L_1,L_2)$ is a possible overlap of the new labels. On cells satisfying (6), the mean number of overlaps over a uniform permutation satisfies
#eq(9)[$ (L_1 L_2)/S > 52/235 H. $]
A label can be moved only within a distance $h$ and to another integer congruent to it modulo $6q$.

*Proof.* Put the requested number of ones among the $L_1$ positions opposite a first one. All other second ones fit among the remaining positions by (5). The mean follows by symmetry of the uniform permutation and (6). Each $n$ is congruent to five modulo six since $n,n+2$ avoid two and three. The congruence modulo $q$ is part of (3). #fin

In particular to reduce the overlap to zero it suffices to interchange one second label from each prime pair with the second label of a distinct row with two composites. This changes exactly $2T$ individual labels. No label need move if $T=0$.

The construction becomes a statement about a single indicator on the integers when performed on disjoint windows for one chosen modulus. We return to this point after proving the estimates. A simultaneous permutation for different overlapping partitions is a different question.
#pagebreak()
= Two sieves in one residue class

We give a local proof of (5). Write $a=0.0375$ and
#eq(10)[$ V(v)=product_(p<=v)(1-1/p), quad D_0=exp(-gamma_"E")/a, $]
where $gamma_"E"$ is Euler's constant. We use $14.972<D_0<14.973$. The dimension-one linear sieve [2] has lower and upper functions $f,F$, normalized to approach one. We need only
#eq(11)[$ f(4)>0.978, quad F(4)<1.022, quad F(3)=2exp(gamma_"E")/3. $]
Indeed $f(4)=exp(gamma_"E")log(3)/2$, and
#eq(12)[$ F(4)=exp(gamma_"E")/2 (1+integral_2^3 log(u-1)/u dif u). $]
The enclosure [1, (228)] gives the stated upper bound. We use the monotonicity of the two functions beyond four.

Consider the simultaneous avoidance conditions through $v_1$ and $v_2$ on the two positions in (3). Initially allow either sign of the shift, and omit any squarefree condition. We will use $v_i=z$ or $X^0.19$. The product of the local probabilities on the progression is
#eq(13)[$ (SS+o(1)) V(v_1) V(v_2). $]
At two there is just one forbidden residue. At odd primes through the smaller limit there are two, and between the two limits there is one. The prime $q$ is omitted since the two fixed residues are units. Its removal changes the estimate by a factor $1+O(1/q)$, uniformly in the admissible residue.

For $v_1=v_2=z$, multiplying (13) by the progression length $h/q$ gives $(D_0^2+o(1)) H$.
#pagebreak()
== Simultaneous bounds and their errors

Use sieve levels $X^0.15$ for $z$ and $X^0.57$ for $X^0.19$. The limiting ratios are four and three. For the upper estimate we use a product of upper sums. If $I_i$ indicates the absence of hits at the corresponding argument and $U_i>=I_i>=L_i'$ are its linear sieve estimates, then
#eq(14)[$ L'_1 U_2+U_1 L'_2-U_1 U_2 <= I_1 I_2 <= U_1 U_2. $]
For the lower bound this follows by bounding the loss from $U_1 U_2$ by the sum of the two separate losses. Multiplying two possibly negative lower sums would not give this conclusion.

Here is a justification of multiplying the one-variable principal estimates in this setting. Impose the joint exclusion through $w=L^10$ exactly first. On the primes above $w$ the two sets of progressions are incompatible if the two divisors share any prime. In the product of the two independent principal sums, the absolute error at such terms, before multiplying by the length, is bounded by
#eq(15)[$ ll sum_(p>w) 1/p^2 (sum_(d<=X) 1/d)^2 ll L^(-8). $]
We use the usual linear sieve coefficients bounded in absolute value by one. This error is negligible on the scale $L^(-2)$. The linear sieve estimates apply on the remaining primes, with the small-prime factors omitted, by the standard dimension-one product bound and the fundamental lemma at the small end. Equivalently, restrict the full upper and lower lists to primes above $w$ and compare their values on the independent model conditioned on no small prime.

For the latter comparison one can also apply the linear sieve directly to the sequence with the primes through $w$ removed from its sifting set. The dimension-one bound is uniform since removing primes only decreases the inverse product. The local product through $w$ is restored by the common preliminary exclusion.
#pagebreak()
In each retained progression after the two large-prime sieves, count the small-prime avoidance by truncation through $floor((log L)^2)$ factors and the adjacent degree. Either direction is then available before summing signed coefficients. The reciprocal mass of the forbidden classes is $O(log L)$, so the relative and absolute factorial errors save arbitrary powers of $L$. The total reciprocal cost of the large-prime weights loses only logarithmic powers. The number of extra moduli and residue choices per progression is $X^(o(1))$.

The largest product of sieve levels used is $X^0.72$. Thus all rounding errors together are $O(X^(0.72+o(1)))$, smaller than $H$ since $h/q>=X^0.73/2$. For a prime at the first position and roughness at the second, majorize the prime by avoidance through $X^0.19$. The bound in (13), multiplied by the upper coefficients, now gives
#eq(16)[$ L_1/H <=2/0.57 dot 1.022 dot 14.973+o(1)<54. $]
We dropped the band exclusion, and use the same argument for $L_2$.

For the count with both arguments rough through $z$, write $S_0$ for the result before excluding the band and the squares. In the independent model above $w$ each normalized upper factor lies between one and $1.022$ for large $X$. Each normalized lower factor is at least $0.978$. In (14) the lower expression is nonincreasing in the two upper factors when the other upper factor exceeds the corresponding lower one. It follows that
#eq(17)[#smallfrm[$ (2 dot 0.978 dot 1.022-1.022^2)D_0^2-o(1)
 <= S_0/H <= 1.022^2 D_0^2+o(1). $]]
In particular $S<=S_0<235H$.
#pagebreak()
== Removing the band and the repeated factors

For each $p in calP$ and either position, impose divisibility by $p$ at that position. This reduces the length by a factor $p$. Both arguments are still sifted through $z$, so no sifting prime has been prescribed. The sum of rounding costs now has exponent at most $0.27201+0.30+o(1)<0.73$. The upper estimate used in (17), summed over these divisibilities, bounds the total number of removed rows in units of $H$ by
#eq(18)[$ 2 dot 1.022^2 D_0^2 sum_(p in calP)1/p+o(1). $]
The reciprocal sum tends to $log(0.27201/0.2222)<0.20227$. This upper estimate permits repeated deductions of the same row.

For a square of a prime $p>z$ the congruence costs at most $h/(q p^2)+1$ in either position when $p!=q$, and nothing when $p=q$. Thus the additional loss is $O(h/(q z)+sqrt(X))=o(H)$. Subtracting (18) from the lower estimate in (17) gives
#eq(19)[#smallfrm[$ S/H >= 14.972^2 (2 dot 0.978 dot 1.022-1.022^2(1+2 dot 0.20227))-o(1)
 >119. $]]
Together with (16) this proves (5) and the upper bound for $S$ in (6). #fin

Note the difference between (5) and a lower bound on the overlap. We have bounded the number of rows having a prime in a *specified* position from above, and the number of rows with no prime from below. These facts enable an interchange of labels. They give no lower bound on the number of rows having both labels one.
#pagebreak()
= Genuine primes in the two positions

To prove the remaining part of Theorem 1 we use a short interval theorem of Koukoulopoulos [3, Theorem 1.2]. For an integer modulus $m$ define
#eq(20)[#smallfrm[$ E(y,h,m)=max_((v,m)=1)
 abs(sum_(y<p<=y+h,p equiv v mod m) log p - h/ph(m)). $]]
At our length the input, for every fixed $A>0$, is
#eq(21)[$ integral_X^(2X) sum_(m<=X^0.346) E(y,h,m) dif y ll_A X h L^(-A). $]
Indeed the exponent of the length is $0.77>5/8$, and
#eq(22)[$ 2 dot 0.346 < 0.77-(1-0.77)/3-0.001. $]
To replace $y$ by $y+2$ changes the error by at most $O(L)$ per modulus, so the same estimate applies to the second position.

Write $E_q(y)$ for the sum of (20) at both starts over $m<=X^0.346$ divisible by $q$. Each modulus contains at most eight distinct prime factors above $Q$. Summing (21) and using the prime number theorem to count choices of $q$ gives, outside a set of relative measure $O_A(L^(-A))$,
#eq(23)[$ E_q(y)<=h/(q L^8). $]
For example, apply Markov's inequality to $q E_q(y)$, using the saving $A+11$ in (21). Fix such a pair $(y,q)$. The estimate is simultaneous in the residue $u$ by the maximum in (20). No further union over residue classes is needed.
#pagebreak()
== A shifted sieve in each good cell

First suppose $n$ is prime. Before requiring the other argument to be squarefree and avoiding $calP$, count the primes by weight $log n$ and sieve $n+2$ through $z$. The prime two never needs to be tested. For an odd squarefree divisor $e$ supported on the sifting primes, imposing $e divides n+2$ selects a reduced class modulo $q e$, because $q>z$ and $u$ is admissible. The local densities are $1/(p-1)$ at odd primes.

The available level $X^0.305$ fits (23) for large $X$, and the ratio $0.305/0.0375$ exceeds four. The local product is
#eq(24)[#smallfrm[$ product_(2<p<=z)(1-1/(p-1))=(SS+o(1)) exp(-gamma_"E")/(a L). $]]
The source mass in logarithmic weights is $h/ph(q)$ up to (23). Returning to ordinary prime counts costs a factor $(1+O(1/L))/L$, uniformly on the short window. Thus the lower and upper coefficients before the two final exclusions are $0.978 D_0-o(1)$ and $1.022 D_0+o(1)$ in units of $H$. The effect of $q/ph(q)$ is $1+o(1)$. In particular the upper bound is below sixteen.

If a band prime $p$ divides $n+2$, set $t=log p/L$. Require roughness on the quotient, relaxing the sifting limit to $X^((0.305-t)/3)$ when this is below $z$. In fact it is below $z$ throughout this band. The residual level is $X^(0.305-t)$ and the upper sieve coefficient at ratio three gives
#eq(25)[$ 2/(0.305-t) dot 1/(p-1) $]
in units of $H$ as its leading upper coefficient for a fixed $p$. The progression errors for these estimates will be summed together.
#pagebreak()
The modulus on the prime is now $q p e$. The large prime $p$ is uniquely identifiable since all the prime factors of $e$ lie below $z$. The residue is reduced at $p$ because the shift is two. Thus (23) bounds the sum of the progression errors in the marked estimates by $o(H)$ after removal of the logarithmic weight.

One may first subdivide the $t$ interval into a fixed fine mesh, choosing the smallest available residual level on each piece and its cube root as the sifting limit. This keeps the ratio three. The remaining exponent is bounded below by $0.032$. The upper integrals therefore converge to
#eq(26)[#smallfrm[$ integral_(0.2222)^(0.27201) 2/(0.305-t) (dif t)/t
 =2/0.305 log((0.27201(0.305-0.2222))/((0.2222)(0.305-0.27201)))<7.361. $]]
The elementary square bound of page 7 applies without any prime restriction. Consequently, on all sufficiently large good windows,
#eq(27)[$ L_1/H >=0.978 dot 14.972-7.361-o(1)>7.28. $]
For the second orientation use $n+2$ as prime, with residue $u+2$ modulo $q$, and sieve its translate by $-2$. Both starting points are included in (23). This proves (6) and completes Theorem 1. #fin

The numerical margins here require only elementary enclosures. For example the series $2 sum_(j>=0)t^(2j+1)/(2j+1)$ with $t=(v-1)/(v+1)$ gives $log v$. All logarithms in (18), (22)–(27) with fixed numerical arguments can use the first forty terms and the geometric bound for the remaining terms.
#pagebreak()
== A prime factor which is not recorded by the band

The lower estimate (27) can be compared with a second upper sieve on the same windows. Put $v=X^(0.305/3)$. Let $B_1$ count rows with a prime in the first position whose second integer has no prime divisor through $v$. Define $B_2$ with the two positions interchanged. This notation is local.

*Corollary 3.* On every good cell of Theorem 1 and for sufficiently large $X$, for $i=1,2$ we have
#eq(28)[$ B_i<6.56H, quad L_i-B_i>0.72H. $]
In particular, at either orientation more than $0.72H$ prime entries have a squarefree composite partner with a prime factor in
#eq(29)[$ (X^0.0375,X^(0.305/3)]. $]
These are actual incidences at distance two in every admissible residue of a good window and modulus.

*Proof.* For the upper bound drop the band restriction on the translate. Use the prime input as on page 9, at level $X^0.305$ with sifting limit $v$, omitting $q$ since its class is already a unit. The missing local factor has cost $1+O(1/q)$. The limiting ratio is three, hence
#eq(30)[$ B_i/H<=2/0.305+o(1)<6.56. $]
Subtract this from (6). Every translate counted in the difference is eligible and has a proper prime divisor at most $v$. #fin

This distinction will give a direct way to separate a model with too many apparent prime pairs from genuine primes. It does not say that every composite partner must have such a divisor.
#pagebreak()
= Refining the residue classes

For the application we keep more than the information modulo one prime. Take
#eq(31)[$ W=lcm(1,2,dots,floor(log L)), quad M=W q. $]
In particular $6 divides W$ eventually, $W=L^(1+o(1))$ by the prime number theorem and $(W,q)=1$. Set
#eq(32)[$ nu(2)=1, quad nu(p)=2 quad (p>2), $]
#eq(33)[$ g(W)=W product_(p divides W) (1-nu(p)/p), quad H_W=H/g(W). $]
There are exactly $g(W)$ classes $b mod W$ satisfying $(b(b+2),W)=1$.

*Lemma 4.* Fix the pair $(y,q)$ and restrict the rows of Theorem 1 to any such class $b$. Equations (5) and (7)–(8) hold with the new counts and $H_W$. On the same good pairs after shrinking their set if necessary, (6), (9) and (28) also hold in every such class with $H_W$. The relative exceptional measure remains $O_A(L^(-A))$ for every fixed $A$.

*Proof.* In the integer sieve the progression length becomes $h/(q W)$ and we omit primes of $W$ at both positions. Thus the density in (13) acquires the factor $W/g(W)$. This gives precisely (33), including for the upper estimates at the longer sifting limit. The primes of $W$ are below $L^10$ and are consequently removed at the small-prime step. The rounding errors remain negligible since $W$ is bounded by a logarithmic power. The upper estimate for square divisors and the band comparison are unchanged after division by the new reference.
#pagebreak()
In the prime sieve the initial mass changes by a factor $1/ph(W)$. For the odd small primes dividing $W$ remove their exclusions from (24). The net change is
#eq(34)[$ 1/ph(W) product_(p divides W,p>2) (1-1/(p-1))^(-1) = 1/g(W). $]
The factor at two is included by $1/ph(W)$. Each new modulus is divisible by $q$ and at most $q W X^0.305<X^0.346$ eventually. Within each of the marked sums the label is still identifiable, since the band exceeds all the other prime ranges. The prime progression errors after removal of the logarithm cost $O(h/(q L^9))$ by (23), enough even with the extra factor $g(W)$ in the denominator of $H_W$. This verifies the assertions at both orientations. #fin

== Disjoint windows and one common modulus

We want a partition rather than an average over overlapping intervals. In a dyad $(X,2X]$ we may choose one prime $q in (Q,2Q]$ and one origin $t in [0,h)$, and take consecutive complete windows of length $h$ starting at $X+t+j h$, $j>=0$, up to $2X$. Then all but $o(X/h)$ of these windows are good for this same $q$ in every admissible class modulo $W q$.

Indeed, average the number of bad starts on this grid over $t$ and $q$. Integrating the sum over $t$ counts each start in the dyad at most once, so its expectation is $o(X/h)$ by Theorem 1 and Lemma 4. Choose a grid attaining at most the average. Merge an incomplete first or last window with its adjacent complete window, so the resulting lengths at the two ends lie in $[h,2h]$. Declare these at most two windows exceptional. The proof of (5) is uniform at these lengths after replacing $h$ by the actual length in the reference, since rounding errors can only improve in relative size. Thus the entire dyad is partitioned and (5) holds in all cells.
#pagebreak()
= Two arrangements of one sequence of labels

For all sufficiently large dyadic scales $X=2^j$, fix a partition as on page 13. The windows partition possible *first* arguments. In each window take the admissible classes modulo $W q$ and restrict to eligible rows. The modulus and the partition may change from one dyad to the next. Leave every other row unchanged.

Write $P$ for the prime indicator and, for any zero-one valued $B$, put
#eq(35)[$ T_B(X)=sum_(X<n<=2X) B(n) B(n+2), quad XX(X)=SS X/L^2. $]
We may disregard an initial bounded interval. Each potentially prime pair at large arguments is a row $6k-1,6k+1$. These rows are disjoint even when a dyadic endpoint lies between their two entries.

*Theorem 5.* There are simultaneous choices of these partitions and families of zero-one valued functions $P_t$, $0<=t<7.28$, with the following properties for each fixed $t$.

- All first labels are the genuine prime indicators. In each cell the list of second labels is a permutation of the original list.
- Every changed label belongs to an eligible position, and the number changed per dyad is $O(XX(X))$.
- For $t=0$ there is no selected pair at distance two above the initial range. In general,
#eq(36)[$ T_(P_t)(X)=(t+o(1)) XX(X). $]
- For any interval $I$ of integers in $(X,2X]$, and any residue modulo a divisor of $W q$ in the dyad, the discrepancy between the counts for $P_t$ and $P$ is $O(h)$.

In particular $P_t$ has the ordinary asymptotic prime counting function. It is an artificial selection among integers and need not vanish at composites.
#pagebreak()
*Proof.* In every good cell assign the overlap $floor(t H_W)$ by Corollary 2 and Lemma 4. In the exceptional windows use zero. An inadmissible residue cannot contain a true prime pair since $W q$ has all prime factors below $X$. A row which is not eligible cannot contain one either. Altering the labels does not introduce any new type of row since only integers congruent to one modulo six are moved and they remain in this class. Thus the assignments define a single function $P_t$.

The sum of $H_W$ over all the classes in one complete window is
#eq(37)[$ (q-2) g(W) (SS h)/(q g(W) L^2)=(1-2/q)(SS h)/L^2. $]
Good complete windows cover a proportion $1-o(1)$ of the dyad. The total rounding error from all the classes and windows is at most
#eq(38)[$ O((X/h)q W)=X^(0.27+o(1)). $]
This proves (36). If the requested overlap is below the observed overlap, swap second labels from rows with two ones into rows with two zeroes. If it is higher, swap between rows of the two types having just one label. Exactly twice the absolute change in overlap suffices. The sum of the bounds $54H_W$ in (5) controls the total number of changes.

Displacing by two to account for the location of the second label, the counts agree on complete windows in every specified residue. The two partial windows and the possible boundary carry from an adjacent dyad cost $O(h)$. Summing over dyads proves the assertion on ordinary counting. #fin

No common refinement for multiple independent choices of $q$ has been used. However every fixed integer eventually divides $W$. Thus for each fixed modulus, every large dyad has the last count property for all its classes.
#pagebreak()
== A comparison that distinguishes the high overlaps

The number $7.28$ in Theorem 5 exceeds the upper coefficient in (28). For instance use $t=7$. In each good cell, there are at least
#eq(39)[$ floor(7H_W)-6.56 H_W $]
newly paired first primes whose second position has a prime factor in (29). Indeed every first label is genuine, and the *actual* second integers without such a factor occur in at most $6.56 H_W$ of their rows by Lemma 4. Summing (39) gives at least $(0.44-o(1))XX(X)$ such rows.

Thus a test for these extra divisors distinguishes this high-overlap arrangement from the primes. The same argument is silent at zero overlap, where there is no newly paired first prime. It is important to keep the direction of this distinction when seeking a lower bound.

For the zero-overlap model there is a precise link between the number of changed positions and the original question. One may use exactly $2 T_P(X)$ changes of second labels attached to first arguments in the dyad. This is minimal under the cell constraints. Every original overlap must lose its second label, and the number lost has to be restored somewhere. In particular no assumption that there are infinitely many twins was needed to construct the zero-overlap model.

Every moved position is squarefree and has all prime factors greater than $X^0.0375$. If a new label is placed on a composite in a large dyad, that integer has between two and twenty-six distinct prime factors, since $27 dot 0.0375>1$. This does not give the correct parity of those factors. The next question is what the divisor weights can detect without using the whole factorization.
#pagebreak()
= Which data survive the rearrangement?

Denote the genuine prime indicator by $P$ and an indicator in Theorem 5 by $B$. We use the starting points
#eq(40)[$ D={n:n equiv 5 mod 6}. $]
This restriction loses no large twin pair. The rows $n,n+2$ with $n in D$ are disjoint. In particular we do not claim preservation of the measurements outside (40).

At a dyadic scale $X$ let $D_*=X^0.035$ and put
#eq(41)[$ calL(n)={d<=D_*:d divides n}, quad calJ(n)={p in calP:p divides n}. $]
Use these two lists at each position. On every eligible row, each $calL$ consists of one and each $calJ$ is empty. Other rows with these same lists may occur. Their labels are unchanged.

*Proposition 6.* Within any one window and class modulo $W q$, both sums
#eq(42)[$ sum_(n in D) c(n)P(n), quad sum_(n in D) c(n)P(n+2) $]
are unchanged if $P$ is replaced by $B$. The sums use the first arguments in that window and class. The coefficient $c$ can be any function of all four lists, chosen separately in every cell. For the product of the two labels, the change is exactly
#eq(43)[$ c_0(T_B-T_P), $]
where $c_0$ is the coefficient on the eligible lists and the counts are for the cell.

*Proof.* The coefficient is constant where labels can change. The two marginal sums are fixed and (43) is the defining change of overlap. #fin

The proposition permits arbitrary decisions based on the lists but does not permit the coefficient to depend on the remaining large factors or on the index of the row in the cell.
#pagebreak()
== Precision on smooth tests

Let $w$ be a fixed smooth function supported on $(1/2,1)$ and write
#eq(44)[$ [f,g]_(w,D)=sum_(n in D) w(n/Y) f(n)g(n+2). $]
The test scale $Y$ may be any sufficiently large real number. Use $T_w(B)=[B,B]_(w,D)$. Take the prime bands of [1, (389), (417)] at scale $Y$, with coefficients $c=5,12$ respectively. They start above $Y^(2/9)$ and stop at reciprocal totient mass $1/c$ including the last term.

For either band let $J(n)$ be the number of distinct band primes dividing $n$. Define on this range
#eq(45)[$ G(n)=1-c J(n), quad C_B(n)=G(n)-B(n). $]
The indicator $P$ gives the composite weight of [1]. In a test using $B$ the arithmetic divisors are the same while the labels can differ.

On every changed row meeting the support of (44), the dyadic parameter $X$ of its construction and $Y$ are within fixed factors. By the strict exponent margins in (2) both test bands at $Y$ are contained in $calP$ at $X$, eventually. Moreover $Y^0.035<X^0.0375$. At every changed row $G$ equals one at both positions. This is also true of
#eq(46)[$ Q(n)=1-J(n)+binom(J(n),2). $]
All selected integers in the support, whether original or newly selected, have no band divisor. Thus $C_B=(1-B)G$ and $Q-B=(1-B)Q$ there.

The two weights in (45) and (46) are the ones in the signed and the nine-cell comparisons of [1, pp. 139–153, 173–177]. We first compare the errors in those identities directly, then give an estimate on sharp intervals.
#pagebreak()
*Theorem 7.* For every sequence of Theorem 5 and either band,
#eq(47)[#smallfrm[$ [C_B,C_B]_(w,D)-T_w(B)
 =[C_P,C_P]_(w,D)-T_w(P)+O_w(Y^0.77). $]]
For the shorter band this holds also with $Q-B$ and $Q-P$ in place of $C_B$ and $C_P$. The same comparison holds for [1, (419)] after restricting to (40) and subtracting the corresponding twin terms, summing the absolute errors of the change over all $d,e<=Y^0.035$.

*Proof.* Expand both subtractions in (45). The product of the two labels is precisely the term subtracted in (47). The remaining change comes from the mixed terms. At each changed row the multiplier at the other position is one. The unweighted sum of changes vanishes in each construction cell. By the mean value theorem $w(n/Y)$ varies by $O_w(Y^(-0.23))$ on such a cell. There are $O(Y)$ rows in the dyads involved. Use the extension by zero at the ends of the support to include partial windows. This proves (47) and the assertion for (46).

For the version with prescribed divisors, any nonunit $d$ or $e$ makes the changed contribution zero by (41). Thus only the unit pair can contribute to the sum of absolute differences. #fin

The result concerns the error after subtracting the respective overlaps. In the nine-cell count all entries with a positive number of hits at either end are unchanged even without subtraction. In the remaining cell the unweighted change on each complete partition cell is exactly the change in overlap. Thus the arrangement tests specifically the one entry singled out on page 177 of [1].
#pagebreak()
= A mean value with an interval maximum

The smooth estimate of [1, (399)] uses the short effective lengths of the dual variables. To retain a maximum over sharp intervals, the dual length must also account for the Mellin frequency. We separate that frequency before forming products and use a hybrid large sieve.

For $2<=R<=X^(1/2)$ and $1<=H<=X$ let
#eq(48)[#smallfrm[$ M(X,H,R)=sum_(R<r<=2R)1/ph(r) sum_(chi mod r)^ast
 max_(I) abs(sum_(p in I) chi(p)), $]]
where the star means primitive characters, the inner sum is over primes and $I$ ranges over intervals of length at most $H$ inside $[X,3X]$. The symbol $H$ in this section denotes the length bound only.

*Theorem 8.* For every fixed $epsilon>0$ we have
#eq(49)[$ M(X,H,R) ll_epsilon X^epsilon (H/R + X^(3/10) sqrt(H)+ R sqrt(X)). $]
We also obtain the bound
#eq(50)[#smallfrm[$ M(X,H,R) ll_epsilon X^epsilon (H/R+R sqrt(X)+X^(7/9)+X^(9/14)sqrt(R)). $]]
The latter is useful near the full length. In particular for $X^(2/9) ll R ll X^0.242$ it is $O_epsilon(X^(7/9+epsilon))$ for all lengths. It gives exponent less than $0.78$ throughout $[X^(2/9),X^0.272]$ when $epsilon$ is sufficiently small.

We prove both versions. A crucial point is that the original common twist reappears on the dual sums after taking the absolute value of each factor separately. It is then possible to use a single integral over that twist in the large sieve estimate.
#pagebreak()
== Hybrid large sieve

For coefficients supported in $[A,2A]$ and $T>=1$ we use
#eq(51)[#smallfrm[$ sum_(R<r<=2R) sum_(chi mod r)^ast integral_(-T)^T
 abs(sum_n a_n chi(n) n^(i t))^2 dif t
 ll (R^2 T+A) sum_n abs(a_n)^2. $]]
For completeness put $delta_0=1/(2T)$. On the left insert the squared modulus of the Fourier transform of the indicator of $[0,delta_0]$, bounded below there by a constant times $delta_0^2$. By Plancherel, the resulting bound is
#eq(52)[#smallfrm[$ ll delta_0^(-2) integral_RRb sum_(R<r<=2R) sum_(chi mod r)^ast
 abs(sum_(v<log n<=v+delta_0) a_n chi(n))^2 dif v. $]]
In the inner interval the length in the integer variable is $O(1+A delta_0)$. Apply the ordinary multiplicative large sieve [4] on that interval. The integral of the squared coefficient norm is $delta_0 sum abs(a_n)^2$. This proves (51). Dyadically splitting a polynomial supported up to $A$ incurs at most logarithmic losses in the ranges below.

== Reducing to products

We first prove (49) and (50) with the von Mangoldt function in place of the prime indicator. Higher prime powers then cost $O(R sqrt(X) log X)$ in (48) before removal of the logarithm, by trivial counting on each character. Partial summation with the interval maximum gives the estimates as stated.

Use the Heath-Brown identity of order ten from [1, (400)], replacing $2X$ by $4X$ in the cutoff. The expansion is a bounded linear combination of convolutions in at most twenty variables. Each Möbius slot has upper bound $(4X)^(1/10)$. All other variables are free, with one logarithm.
#pagebreak()
Separate the variables into dyads of scales $N_i$. On free variables use smooth partitions formed by dilations of fixed functions supported in $(1/2,2)$. Only boxes with $product_i N_i asymp X$ need be retained. The number of these is at most a fixed power of $L$.

In each box impose the product interval by truncated Perron inversion, taking its endpoints halfway between integers. We may use the line with real part zero since the product interval is a difference of two cutoffs and the sum is finite. For endpoints $a,b$ the kernel is $(b^(i t)-a^(i t))/(i t)$, with the value at zero given by continuity. The error at an integer product $m$ on truncating at $X^3$ is bounded, up to a fixed factor, by
#eq(53)[$ 1/(X^3 abs(log(a/m))) + 1/(X^3 abs(log(b/m))) ll X^(-2). $]
This follows by integration by parts on the two tails of the sine integral. The total error is negligible after summing the absolute values of all weights and characters.

Choose the sign of $t$ so that the twists on the integer variables are $n^(i t)$. On $T<=abs(t)<=2T$, and with $T=1$ also covering the central interval, the absolute kernel is
#eq(54)[$ ll min(H/X,1/T). $]
Rounding the endpoints is allowed since $H>=1$. This bound removes all dependence of the integral estimate on the chosen interval, so we can take the maximum even if the maximizing endpoints depend on the character.

It remains to estimate an integral of the absolute value of a product of at most twenty Dirichlet polynomials. We now fix $T$ on one such frequency block. A factor logarithmic in $X$ from the number of blocks will be absorbed into $X^epsilon$.
#pagebreak()
== A dual sum with the frequency retained

Let $N$ be the scale of a free variable with $N>sqrt(R T)$. Its factor after removing an initial number of modulus one is
#eq(55)[$ sum_n chi(n) F_t(n/N), quad F_t(y)=F(y)y^(i t). $]
Here $F$ is the smooth dyadic weight, possibly multiplied by $log(N y)$. Every fixed derivative of $F$ is $O_j(L)$. With Fourier kernel $exp(-2 pi i u y)$, Poisson summation for the primitive character gives
#eq(56)[$ (N tau(chi))/r sum_(k!=0) overline(chi)(k) hat(F_t)(k N/r). $]
The Gauss sum has modulus $sqrt(r)$. Primitivity and $r>1$ ensure that the frequency zero is absent.

Fix a small parameter $delta>0$. First truncate the dual sum at the modulus-independent length
#eq(57)[$ D=X^delta R T/N. $]
The discarded tail saves any required power by integration by parts in $hat(F_t)$, since the frequency there exceeds $X^delta T/2$. The differentiation cost is at most a fixed power of $L$ times $T$ per differentiation. Absolute polynomial bounds on the remaining slots and characters suffice for all these errors. If $D<1$ the whole transformed term is negligible.

For $u>0$ the Mellin transform of $hat(F_t)(plus.minus u)$ on the line $re s=1/2$ is
#eq(58)[#smallfrm[$ (2 pi)^(-s) exp(minus.plus i pi s/2) Gamma(s) calM F(1+i t-s), $]]
where $calM F(s)=integral_0^infinity F(y)y^(s-1) dif y$. One can first add a damping factor $exp(-epsilon u)$ in the outer integral. Evaluate that integral before sending $epsilon$ to zero, using compact support away from zero in the remaining $y$ integral.
#pagebreak()
In Mellin inversion put $s=1/2+i(t+v)$. The first three factors of (58) have product of bounded modulus on this line by the identity $abs(Gamma(1/2+i u))^2=pi/cosh(pi u)$. The last factor is bounded by $O_j(L(1+abs(v))^(-j))$ for every fixed $j$, independently of $t$.

It follows from (56)–(58) that the absolute value of the transformed slot, with negligible tail removed, is at most a constant times
#eq(59)[#smallfrm[$ sqrt(N) L integral_RRb (1+abs(v))^(-2)
 abs(sum_(k<=D) overline(chi)(k) k^(-1/2-i(t+v))) dif v. $]]
Here $k$ runs over positive integers. The two frequency signs have been bounded separately and the powers of $N/r$ of imaginary exponent disappear in modulus. In particular there is no power of $T$ from the size of the integral in (59).

Conjugate the entire inner polynomial inside its absolute value. It now has the same character and the same sign of the common twist as every original factor. Its additional coefficient $k^(-1/2+i v)$ has squared norm $O(L)$ uniformly in $v$.

Apply this operation to all the free slots above $sqrt(R T)$. Interchange the absolute integrals. For fixed extra frequencies $v$ every product can be grouped before using (51), with coefficients independent of $r,chi,t$. We would lose this property by taking the modulus of individual terms in the sum over $k$. We would also lose the benefit of the shorter length if (58) were used without first retaining the truncation (57).
#pagebreak()
== The two effective lengths

For an unchanged variable use $D_i=N_i$, and for transformed ones use (57). With at most ten transformations,
#eq(60)[$ product_i D_i ll X^(1+10delta), quad
 max_i D_i ll X^delta max(X^(1/10),sqrt(R T)). $]
All nonnegligible lengths are at least one, up to fixed scale constants.

Group the logarithms to base $X$ into two sums in decreasing order, each time choosing the smaller current sum. Denote the resulting products by $A,B$. For the first four assignments there is always a group with at most one previous entry. Hence the new sum at each of those steps is bounded by twice the largest individual exponent. From the fifth assignment onwards the incoming exponent $v$ is at most $(1+10delta)/5+O(1/L)$. The new sum is at most $(1+10delta+v)/2+O(1/L)$. Thus
#eq(61)[$ max(A,B) ll X^(12delta) max(X^(3/5),R T). $]

The squared norm of a grouped coefficient sequence is bounded by a fixed divisor moment loss times the product of the original scales $N_i$ in that group, including the prefactors $sqrt(N_i)$ in (59). Indeed the number of representations of any product is at most a fixed divisor function, bounded by $O_delta(X^delta)$ on all the lengths at issue. Apply Cauchy's inequality to the representations, then use the individual squared norms. The product of the two resulting norms is therefore $O_delta(X^(1/2+O(delta)))$.

Cauchy's inequality over both the characters and the common frequency, followed by (51), now bounds the contribution to (48) on this block by
#eq(62)[#smallfrm[$ ll_delta X^(1/2+O(delta))/R min(H/X,1/T)
 sqrt((R^2 T+A)(R^2 T+B)). $]]
The fixed logarithmic factors, including those from the dyadic partitions, are absorbed in the loss.
#pagebreak()
== Two bounds for the same frequency integral

In (62) the terms coming from $R^2 T$ and $sqrt(A B)$ after expanding the square root cost, apart from $X^(O(delta))$,
#eq(63)[$ R sqrt(X), quad H/R. $]
The remaining term is bounded by
#eq(64)[$ sqrt(X) min((H sqrt(T))/X,1/sqrt(T)) sqrt(max(A,B)). $]
Using (61) and $min(H sqrt(T)/X,1/sqrt(T))<=sqrt(H/X)$ gives the bound $X^(3/10)sqrt(H)+sqrt(X R)$, up to the same losses. This proves (49) on taking $delta$ sufficiently small in terms of $epsilon$.

For the second version put $v=log(R T)/L$. We claim the grouping also satisfies
#eq(65)[$ max(A,B) ll X^(O(delta)) max(X^(5/9),X^(2/7) R T). $]
If $v<=2/7$ use the first eight assignments. The new sum is at most $max(4/10,2v)$ up to the small losses. Since $2v<=2/7+v$, these meet (65). For the ninth and later assignments the bound is $5/9$ up to the losses, as in [1, (409)].

For $2/7<=v<=4/7$ use the first six assignments instead. Their bound is $3v/2<=2/7+v$ before the losses. On later assignments use $4/7<=2/7+v$. Finally (61) suffices when $v>=4/7$. This proves (65).

In (64) insert (65) and retain the factor $1/sqrt(T)$. Since $T>=1$ this gives the last two terms in (50) apart from the allowable loss. This completes the proof of Theorem 8. #fin
#pagebreak()
= Two sharp comparisons in a residue class

Use an interval $I subset [X,3X-2]$ of length at most $H<=X$, with $H>=1$. For a positive integer $m$ and integer $u$ with $(u(u+2),m)=1$, set
#eq(66)[#smallfrm[$ [f,g]=sum_(n in I,n equiv u mod m) f(n)g(n+2), quad T_I=[P,P], quad
 A_1=[P,1], quad A_2=[1,P]. $]]
The endpoints may be taken half open. Let $0<alpha<beta$, $m<X^alpha$, and fix an integer $c>=2$ with $log(beta/alpha)>1/c$. Take consecutive primes $p>X^alpha$ up to the first point at which
#eq(67)[$ sum_(p in calB) 1/(p-1)>=1/c. $]
Mertens' theorem gives $max calB<=X^beta$ eventually. Define $J,G,Q$ by (45)–(46) for this band, and write
#eq(68)[$ C=G-P, quad Z=Q-P, quad b=1-1/c+1/(2c^2). $]

*Theorem 9.* For $j=1,2$ put
#eq(69)[#smallfrm[$ E_j=H X^(-alpha)+X^(2j beta)+m X^(1/2+j beta)+X^(3/10)sqrt(H). $]]
For $m X^(j beta)<=sqrt(X)$ the following estimate of index $j$ holds, with any fixed $epsilon>0$,
#eq(70)[$ [C,C]=T_I+O_epsilon(X^epsilon E_1), $]
#eq(71)[#smallfrm[$ [Z,Z]=b^2 abs(I)/m-b(A_1+A_2)+T_I+O_epsilon(X^epsilon E_2). $]]
In either estimate one can instead replace the final term in (69) by
#eq(72)[$ X^(7/9)+X^(9/14)sqrt(m X^(j beta)). $]
Constants may depend on the fixed band parameters. No approximation to the prime totals in (66) is used.
#pagebreak()
== Counting the integer terms

For the two versions use $V_1=G,V_2=Q$ and $b_1=0,b_2=b$. Write
#eq(73)[$ V_j(n)=sum_(d divides n) a_j(d). $]
Only products of at most $j$ distinct band primes occur, with coefficient one at the unit, and coefficients $-c$ or $-1$ respectively at a single prime. In the second case each pair of primes has coefficient one.

The overshoot in (67) is $O(X^(-alpha))$. The sum of $1/(p-1)^2$ over the band has that same bound, as does the difference between the reciprocal totient mass and the reciprocal prime mass. Expanding their first two powers gives
#eq(74)[$ sum_d a_j(d)/d=b_j+O(X^(-alpha)), quad
 sum_d a_j(d)/ph(d)=b_j+O(X^(-alpha)). $]
The corresponding absolute sums are bounded.

For $[V_j,V_j]$, all divisors are coprime to $m$. Two such divisors $d,e$ lie at the two positions only if they are coprime, since their common primes would divide two. For coprime $d,e$ we get $abs(I)/(m d e)+O(1)$ by the Chinese remainder theorem. The number of terms is $O(X^(2j beta))$. Extending the main term to all pairs costs $O(H X^(-alpha)/m)$, since any omitted pair has a common prime, giving a factor $1/p^2$ times bounded reciprocal sums. We obtain
#eq(75)[$ [V_j,V_j]=b_j^2 abs(I)/m+O(H X^(-alpha)+X^(2j beta)). $]

The exclusion of shared primes matters for the exact sign. For example for $G$ the density multiplying $abs(I)/m$ before approximation is
#eq(76)[$ (1-c sum_(p in calB) 1/p)^2-c^2 sum_(p in calB)1/p^2. $]
#pagebreak()
== The mixed terms

For $[V_j,P]$ count primes $ell in I+2$ with $ell equiv u+2 mod m$ and $ell equiv 2 mod d$. In the character expansion modulo $m d$ the part with character principal at every prime of $d$ gives exactly $A_2/ph(d)$, since the primes counted exceed the factors of $m d$. The remaining conductors have the form
#eq(77)[$ r=r_0 d', quad r_0 divides m, quad 1<d' divides d. $]
In particular $r>X^alpha$. The band primes of $r$ recover $d'$ uniquely since $m<X^alpha$. For each fixed $m d$ a primitive character at this conductor has a unique induced character. On the primes summed here their values agree.

The absolute coefficient of a given primitive character after summing over $d$ is therefore bounded by
#eq(78)[#smallfrm[$ sum_(d' divides d) abs(a_j(d))/ph(m d) ll 1/(ph(m)ph(d')) <= 1/ph(r). $]]
Indeed the extra primes contribute at most a bounded reciprocal totient sum. This covers the case of just one active prime in a product of two. For the other orientation use primes in $I$, with residue $u$ modulo $m$ and $-2$ modulo $d$.

The nonprincipal contributions in (77) are bounded by a constant times the sum of (48) over dyads meeting $(X^alpha,m X^(j beta)]$. By (49) this is $O_epsilon(X^epsilon E_j)$ after decreasing the internal loss. Formula (50) gives the alternative (72). Together with (74) this proves
#eq(79)[#smallfrm[$ [V_j,P]=b_j A_2+O_epsilon(X^epsilon E_j), quad
 [P,V_j]=b_j A_1+O_epsilon(X^epsilon E_j). $]]
Expand $[V_j-P,V_j-P]$ using (75) and (79). This proves Theorem 9. #fin
#pagebreak()
== A test on intervals of length at most the power 0.61

*Corollary 10.* Take
#eq(80)[#smallfrm[$ H=X^0.61, quad m<=X^0.006, quad alpha=0.028, quad beta=0.034, quad c=6. $]]
Then $b=61/72$ and both errors in Theorem 9 are $O_epsilon(X^(0.605+epsilon))$. Consequently either of the inequalities
#eq(81)[$ [C,C]>=X^0.606, $]
#eq(82)[$ [Z,Z]>=b^2 abs(I)/m-b(A_1+A_2)+X^0.606 $]
for some admissible choice on arbitrarily large scales implies infinitely many twin primes.

*Proof.* We have $log(17/14)>1/6$. For $j=2$ the four exponents in (69) are at most
#eq(83)[$ 0.582, quad 0.136, quad 0.574, quad 0.605. $]
The bounds also apply to $j=1$. With $epsilon<0.001$ either inequality implies $T_I>0$ for sufficiently large $X$. Every such pair has its first prime at least $X$. #fin

The signed count in (81) uses only composites, with an integer weight of $1-6i$ on a composite having $i$ hits. The left side of (82) uses nonnegative integer weights $(i-1)(i-2)/2$ on the same composites. In particular it requires no subtraction within the pair count.

For fixed $m$ and $H=X^(0.6+eta)$, $0<eta<=0.1$, (69) with (80) gives a power saving relative to $H$ for each of the two tests. The margin in (81)–(82) is sufficient. Infinitude without a quantitative lower bound would not imply that particular margin.
#pagebreak()
== The earlier bands without smoothing

We give also the consequences for the two prime ranges of [1]. Use $alpha=2/9$, $H=X$ and fixed $m$, including $m=1$ or $m=6,u=5$. For $c=5$ we can take $beta=0.272$, and for $c=12$ take $beta=0.242$. The logarithmic inequalities required in (67) are strict.

For $j=1$, using (72), the error exponent apart from $epsilon$ is at most
#eq(84)[#smallfrm[$ max(7/9,2 beta,1/2+beta,9/14+beta/2)
 <0.779 quad (c=5), $]]
and at most $7/9$ when $c=12$. Thus (81) with threshold $X^0.78$ and the coefficient five gives a sharp interval version of [1, (416)]. This is an interval at scale $X$ as in (66). Its weight is one throughout the interval.

For the nonnegative count take $c=12$, so that $b=265/288$. The second version of (69) gives
#eq(85)[$ max(7/9,4 beta,1/2+2 beta,9/14+beta)=0.984. $]
Thus (82) with threshold $X^0.985$ and this value of $b$ gives a sharp version of [1, (507)]. Here at most four distinct hits are possible, since $5 alpha>1$, and exactly the nine index pairs of [1, (505)] can carry nonzero weights.

For the shorter intervals of (80) the number of possible indices increases. However the arithmetic information relevant to a rearrangement is the same. If an integer carries no hit, its weight before subtraction of the prime indicator is one in both tests. We next preserve the errors at the precision of (83), uniformly in the endpoints.
#pagebreak()
= A single rearrangement below the error in both tests

We now shorten the construction windows. The prime progression theorem at this new length no longer reaches the entire range of large divisors in (2). We apply it only to the small factors and charge losses from the large divisors once over the whole dyad.

Keep $W$ of (31) and $calP$ of (2), but for this section use
#eq(86)[#smallfrm[$ h_0=X^0.60, quad z_0=X^0.0351, quad X^0.005<q<=2X^0.005, quad M=W q, $]]
with $q$ prime. Eligibility uses $z_0$ instead of $z$. The cells consist of partition windows as on page 13 at length $h_0$ and admissible classes modulo $M$. As before the reference for a window of length $h'$ is
#eq(87)[$ K=(SS h')/(q g(W)L^2). $]

*Theorem 11.* On each sufficiently large dyad one can choose $q$ and the grid so that in the resulting cells
#eq(88)[$ S>148K, quad max(L_1,L_2)<73K $]
and, summing over the cells,
#eq(89)[$ sum min(L_1,L_2)>9.3 XX(X). $]
The bounds (88) are uniform even before choosing the grid and $q$.

Consequently one can construct a single indicator $B_t$ for each fixed $0<=t<9.3$, with (36), by these shorter displacements. Zero overlap is possible in every cell. For the positive overlaps we allow different assignments in different cells. In contrast to (6), the lower bound (89) concerns the sum of the smaller counts over the dyad.
#pagebreak()
== Constants for the shorter windows

Put $a_0=0.0351$ and $D_1=exp(-gamma_"E")/a_0$. We use
#eq(90)[#smallfrm[$ 15.995<D_1<15.997, quad f(5)>0.997, quad F(5)<1.003,
 quad F(4.5)<1.009. $]]
Here are details for checking the constants. For $3<=s<=5$ set
#eq(91)[$ U(s)=integral_0^(s-3) log(1+x)/(2+x) dif x. $]
The linear sieve equations give
#eq(92)[$ F(s)=(2 exp(gamma_"E"))/s (1+U(s)), $]
#eq(93)[#smallfrm[$ f(5)=(2 exp(gamma_"E"))/5
 (log 4+integral_0^1 U(3+y)/(3+y) dif y). $]]
For (93) one integrates the equation for $s f(s)$ using $F(s-1)$, which equals $2exp(gamma_"E")/(s-1)$ up to $s=4$.

For an elementary enclosure take mesh $1/10000$ on $[0,2]$. Bound the integrand in (91) on each subinterval using the endpoint bounds for numerator and denominator separately. Form cumulative integrals from zero. For (93) take the same mesh on $[0,1]$, bounding the nondecreasing numerator by its two cumulative enclosures and the denominator by its endpoints. One obtains
#eq(94)[#smallfrm[$ 1.006<F(4.5)<1.007, quad 1.001<F(5)<1.002,
 quad 0.998<f(5)<0.999. $]]
The series on page 10 suffices throughout, with $1.78107<exp(gamma_"E")<1.78108$. We have left slack in (90).
#pagebreak()
== A uniform reserve in every cell

The prime $q$ is now below the sifting limit. Omit its test at both positions. It changes each principal density only by a factor $1+O(1/q)$ since the class is admissible. The adjustments from $W$ are as on pages 12–13. The reference (87) has size $X^(0.595+o(1))$.

For the count before excluding the band, apply (14) with both levels $X^(5a_0)$. For the upper estimate on each excluded divisibility apply the upper product with both levels $X^(4.5a_0)$. The exponents of the two rounding costs are, up to $o(1)$,
#eq(95)[$ 10a_0=0.351, quad 0.27201+9a_0=0.58791. $]
Both are below $0.595$. The square loss is again negligible. The estimates (17)–(19) with these changes give
#eq(96)[#smallfrm[$ S/K >= D_1^2(2 dot 0.997 dot 1.003-1.003^2
 -2 dot 0.20227 dot 1.009^2)-o(1)>148. $]]

For a prime position use level $X^0.452$ with sifting exponent $0.452/3$ and use level $X^(4a_0)$ at the other position. The rounding cost has exponent $0.452+4a_0=0.5924$ before the vanishing loss. This gives
#eq(97)[$ L_i/K <= 2/0.452 dot 1.022 D_1 +o(1)<73. $]
The common small-prime exclusion through $L^10$ on page 5 is compatible with all four sieve levels. This proves (88). In particular a match of any requested size up to the smaller marginal count is available in every cell.
#pagebreak()
== A lower bound for the total capacity

For a complete window and each orientation let $R_i$ count primes in position $i$ with the other position avoiding primes through $z_0$. Do not yet remove squares or the band. Use [3, Theorem 1.2] with $theta=0.60$, so its parameter is $1/8$. The exponent $0.23$ for the moduli is admissible since
#eq(98)[$ 2 dot 0.23 < 0.60-1/8-0.001. $]
Repeat (20)–(23) with $q$ as in (86). Each modulus contains a bounded number of these primes. The estimate for the starts displaced by two is still valid. Fix $q$ and a grid by the averaging argument of page 13. All but $o(X/h_0)$ complete windows satisfy the analogue of (23) at level $X^0.23$.

The level $X^(5a_0)$ in the prime sieve costs at most $M X^(5a_0)<X^0.23$. Omit the primes dividing $M$ from the sieve. Arguing as for (24), (34), in every good cell
#eq(99)[$ min(R_1,R_2)>0.997 D_1 K $]
for large $X$. Summing these lower bounds gives at least $(0.997 D_1-o(1))XX(X)$ by (37).

Write $U_i$ for the number removed from $R_i$ when the partner is required to be squarefree and avoid the band. We need only the elementary comparison
#eq(100)[$ min(L_1,L_2)>=min(R_1,R_2)-U_1-U_2. $]
In estimating the sum of the subtractions on the right, drop all window and residue restrictions and count directly on $(X,2X]$. Every original row occurs in at most one cell. This is where we avoid needing a short interval theorem for the large band primes.
#pagebreak()
== Removing the large factors on the full interval

The partners divisible by a square of a prime above $z_0$ cost $O(X/z_0+sqrt(X))$ in total. For a band prime $p$ impose its divisibility on the partner and sieve that same argument to $z_0$ with level $X^(4a_0)$. The resulting progressions for the prime position have moduli $p e$ with
#eq(101)[$ p e<=X^(0.27201+4a_0)=X^0.41241. $]
Use the Bombieri–Vinogradov theorem [4] on the dyad, with the endpoints shifted by two if necessary. The modulus determines $p$ since $e$ has only small prime factors. Consequently the sum of all progression errors is negligible on the scale $XX(X)$. As in (24) the upper sum contributes at most $1.022 D_1/(p-1)$ in these units, up to the uniform vanishing relative error on the principal bound. Thus
#eq(102)[$ sum U_i <= (0.20227 dot 1.022 D_1+o(1)) XX(X) $]
for each orientation, summing over the good cells. Combining (99)–(102) gives
#eq(103)[#smallfrm[$ (sum min(L_1,L_2))/(XX(X)) >=
 0.997 dot 15.995-2 dot 0.20227 dot 1.022 dot 15.997-o(1)>9.3. $]]

Allocate a total of $floor(t XX(X))$ matches by taking as many as needed up to the capacity of each cell successively. If the capacity is temporarily insufficient at an initial scale, use zero there. For each fixed $t<9.3$ only finitely many such exceptions can occur. Use the permutations of page 3 on the disjoint rows exactly as on pages 14–15. The change count remains $O(XX(X))$ by (97). This proves Theorem 11. #fin
#pagebreak()
== Both sharp errors for one sequence

For a label function $B$ set $A_1(B)=[B,1]$, $A_2(B)=[1,B]$ and $T_I(B)=[B,B]$. Define
#eq(104)[#smallfrm[$ D_j(B)=[V_j-B,V_j-B]-b_j^2 abs(I)/m
 +b_j(A_1(B)+A_2(B))-T_I(B). $]]
Here $V_j$ and $b_j$ are as on page 28. The brackets are those of (66). Use $I subset (X,2X]$ at the dyadic scales of Theorem 11.

*Theorem 12.* For the indicators of Theorem 11 use any $m divides M$ with $6 divides m$ and any admissible $u$ modulo $m$. For the band (80), or either of the bands on page 31, uniformly over all such intervals,
#eq(105)[$ D_j(B_t)-D_j(P)=O(X^0.60), quad j=1,2. $]
For a union of complete partition windows the difference is zero. For (80) and $abs(I)<=X^0.61$ one has
#eq(106)[$ abs(D_j(B_t)) ll_epsilon X^(0.605+epsilon), quad j=1,2. $]
In particular this holds for a single sequence with no large pairs and for another with $T_(B_9)(X) simt 9 XX(X)$, using the same modulus and grid.

*Proof.* Admissibility forces the first argument to be five modulo six. Its label is fixed. Every changed second label is on a row with no hit at either position in any of the three bands. The band in (80) lies below $z_0$, while both bands on page 31 lie inside $calP$. In (104) the two products of the labels cancel. The change on each such row is exactly
#eq(107)[$ (b_j-1)(B_t(n+2)-P(n+2)). $]
#pagebreak()
This expression sums to zero in every complete cell. Each class under consideration is a union of classes modulo $M$. At most two partial windows remain, each of length at most $2 h_0$. In fact the error in (105) is $O(1+h_0/m)$ by counting integers in those windows. Theorem 9 gives (106) since $M<=X^0.006$ eventually. #fin

The prime totals in (104) also change by $O(1+h_0/m)$. Any fixed modulus divisible by six eventually divides $M$ at every scale. For moduli varying with the scale the divisibility restriction is essential to this argument.

The possible difference between the overlaps is visible even on individual short intervals. Partition $(X,2X]$ into $ceil(X^0.39)$ equal pieces. By Theorem 11 and averaging, for some such piece with $m=6,u=5$ one has
#eq(108)[#smallfrm[$ T_I(B_9)-T_I(B_0)>=(9-o(1)) SS X^0.61/L^2. $]]
This exceeds $X^0.606$ for all sufficiently large scales. On exactly that piece both indicators obey (106). Thus estimates for the two errors, even taken together with control of both prime totals, leave room for the change that matters in Corollary 10.

For a further check, (41)–(43) continue to hold on the new complete cells, since $0.0351>0.035$. The argument for (47) gives $O_w(Y^0.60)$ for this construction. In all these comparisons the artificial indicators use the same fixed rows, including their true divisors. We have used no assertion that the artificial selections have the factorization of primes.
#pagebreak()
= An arithmetic test for the changed positions

One can detect changes of label without comparing any two prime indicators at a time. The range of divisors required is important. Let $n$ run through the starting points five modulo six in $(X,2X]$. Put $Y=sqrt(2X+2)$ and
#eq(109)[#smallfrm[$ U(B)=sum_n B(n+2) sum_(z_0<p<=Y,p divides n+2) 1. $]]
The inner index runs over primes. For $B=P$ this quantity is identically zero. For the arrangements of Theorem 11 take only the exchanges necessary for the prescribed overlaps as on page 15. Write $T_E(B)$ for the overlap in a cell $E$.

*Proposition 13.* If $D=sum_E abs(T_E(B)-T_E(P))$, then
#eq(110)[$ D<=U(B)<=28 D. $]
In particular $D=T_P(X)$ for the zero arrangement. In (109) one can omit every prime in $calP$.

*Proof.* Exactly $D$ new labels equal to one lie at composite second positions. Each is eligible, so its least prime divisor exceeds $z_0$, avoids $calP$ and is at most $Y$. It has at most 28 prime factors since $29 dot 0.0351>1$. The other ones are genuine primes, giving zero. #fin

The lower estimate explains a difficulty specific to a zero arrangement. Proving that its divisor count is positive at arbitrarily large scales would already require proving that some actual matches had been removed. In contrast, for $B_9$ one can detect spurious labels using an upper sieve for actual pairs. The upper sieve does not give a corresponding lower bound.
#pagebreak()
== Finite checks

For an illustration of the restriction on the available rows, take 5,000 consecutive starts five modulo six and replace the large and small bands by the sets $\{7,11\}$ and $\{13,17,19\}$. Use only starts at which neither argument has a factor in those sets. Group by residue modulo five. In residue one, counting the two types of rows gives
#v(4pt)
#align(center)[#table(columns:(auto,auto,auto),stroke:none,inset:(x:9pt,y:6pt),
table.hline(stroke:.6pt),
[First start in list],[Two composites],[Two primes],
table.hline(stroke:.45pt),
[10,001],[69],[137],
[10,000,001],[164],[58],
table.hline(stroke:.6pt))]
#v(4pt)
The first list has too few rows in this class to remove all overlaps. In the second list all five classes have enough rows. Interchanging second labels removes 160 overlaps in total, with both differences in (104) exactly zero on each whole class for the corresponding toy weights. This calculation checks the algebra of the permutations. It is independent of the limiting estimates for the sizes of the cells.
#pagebreak()
= A divisor sum that distinguishes the prime value

We return to the complementary divisor identity in [5, p. 37]. It gives a test involving no prime labels. Its usefulness here comes from counting the composites on which its value is close to the prime value.

For an integer $m>1$ put
#eq(111)[#smallfrm[$ A(m)=sum_(d divides m) mu(d)(1/2 log m-log d)_+, quad F(m)=(2 A(m))/(log m). $]]
Here $F$ is local to this section. It can be calculated from divisors up to the square root. In particular $F(m)=1$ at primes. For squarefree $m$ the complementary divisor formula gives
#eq(112)[$ (1-mu(m))A(m)=P(m)log m. $]
Indeed the signed sum of $1/2 log m-log d$ without truncation is the von Mangoldt function. Pair complementary divisors and use $mu(m/d)=mu(m)mu(d)$. On every squarefree composite with an odd number of prime factors, $F$ is therefore zero.

For fixed $0<a<1/2$ let $calR_a$ consist of starts $X<n<=2X$ with both $n$ and $n+2$ squarefree and avoiding primes up to $X^a$. Define
#eq(113)[$ Delta(m)=min_(j in ZZ) abs(F(m)-(2j+1)). $]

*Theorem 14.* Fix $0<eta<a$. For either $m=n$ or $m=n+2$ and $0<=rho<=1$, uniformly,
#eq(114)[#smallfrm[$ \#\{n in calR_a:m " composite", Delta(m)<=rho\}
 ll_(a,eta) (rho+X^(-eta)) XX(X). $]]
The estimate controls distance to every odd integer, even for the higher even ranks. The proof uses the other member of the pair only through its absence of small factors.
#pagebreak()
== Integral slopes in the factor variables

By the dimension-two upper sieve [2] we have $\# calR_a ll_a XX(X)$. For example sift the two integers only through $X^(a/10)$ at level $X^(1/2)$, using the ordinary bound of two excluded residues at odd primes and one at two. The remainder sum costs $X^(1/2+o(1))$. Thus we may assume
#eq(115)[$ X^(-eta)<=rho<1/2 $]
by enlarging smaller $rho$ and using that bound for larger values.

Write $m=p_1 dots p_k$, with distinct prime factors. There are boundedly many ranks in terms of $a$, since $m<=2X+2$ and each $p_i>X^a$. By (112) we need only consider even $k>=2$. Fix the collection $calD$ of subsets of the indices whose products are less than $sqrt(m)$. There are finitely many collections in terms of $a$. Pairing a subset with its complement shows that
#eq(116)[$ sum_(S in calD) (-1)^(abs(S))=0. $]
The two signs in each pair are the same and the sum over all subsets is zero.

Thus (111) gives an integral linear form
#eq(117)[#smallfrm[$ F(m)log m=sum_(i=1)^k b_i log p_i,
 quad b_i=-2 sum_(S in calD,i in S)(-1)^(abs(S)). $]]
All $b_i$ are even and bounded in terms of $a$. In particular the weighted average $F(m)$ is bounded. There are only boundedly many odd integers $v$ to test. Fix one of them and put $c_i=b_i-v$. Every $c_i$ is an odd integer. The condition $abs(F(m)-v)<=rho$ requires
#eq(118)[$ abs(sum_i c_i log p_i)<=rho log m. $]
The coefficients must have both signs, as otherwise the left side is at least $log m$.
#pagebreak()
== Two prime factors with opposite coefficients

Choose indices of opposite signs and call their primes $p,q$ with coefficients $c>0$ and $d<0$. Fix the remaining primes of product $r$ and put $B$ equal to their contribution to (118). With $m=r p q$ we have
#eq(119)[#smallfrm[$ abs(c log p+d log q+B)<=2 rho L, quad
 log p+log q=L-log r+O(1). $]]
Eliminating $log q$ shows that $log p$ is confined to an interval of length $O_a(1+rho L)$, since $c-d>=2$. Over that interval
#eq(120)[$ sum_p 1/p ll_a rho+1/L $]
by covering it with intervals of unit length in $log p$, using $p>X^a$ and the ordinary upper bound for the number of primes.

For each such $p$ the first relation of (119) restricts $log q$ to length $O(rho L)$ since $abs(d)>=1$. Also $q$ lies at scale $X/(r p)$. The allowed interval in the integer variable is contained in one of length a fixed multiple of
#eq(121)[$ U=X/(r p) min(1,rho L). $]
Whenever a solution is possible, $X/(r p) gg X^a$. Hence $U gg X^(a-eta)$. This lower bound on the enlarged length lets us use a sieve even for very small $rho$.

We require $q$ prime and $r p q plus.minus 2$ free of prime divisors up to $X^a$, with the sign determined by the chosen position. Sift these two linear functions of $q$ through $X^((a-eta)/10)$ at level $X^((a-eta)/2)$. At each odd sifting prime there are two distinct forbidden residues, since $r p$ has no small factor. At two there is only one.
#pagebreak()
The upper sieve therefore bounds the number of possibilities by $O_(a,eta)(U/L^2)$. The rounding error at a squarefree divisor $h$ costs at most $2^(omega(h))$, where $omega$ counts distinct prime factors. The sum up to the level is $X^((a-eta)/2+o(1))$, absorbed since $U gg X^(a-eta)$. Enlarging the interval in the sieve is harmless since we ask only for avoidance of the sifting primes there.

By (120) the sum over $p$ of these bounds is
#eq(122)[#smallfrm[$ ll_(a,eta) X/(r L^2) min(1,rho L)(rho+1/L)
 ll X/(r L^2) rho. $]]
The last inequality follows by splitting at $rho L=1$. The reciprocal sum over all ordered lists of the remaining $k-2$ factors is bounded by
#eq(123)[$ (sum_(X^a<p<=3X)1/p)^(k-2) ll_a 1. $]
Summing over the boundedly many choices of ranks, collections, coefficients and indices proves (114). #fin

There are two separate uses of divisibility in this proof. Short divisors of $m$ determine the number $F(m)$. The individual factors of $m$ then permit an upper bound on the number of composites attaining a narrow range of that number. Keeping only the counts of the prime labels in a residue class would omit precisely this latter restriction.

For example in the rearrangements of Theorem 11, take $a=0.0351$. Among the $D$ new composite labels of Proposition 13, all but $O_(a,eta)((rho+X^(-eta))XX(X))$ have distance greater than $rho$ from every odd integer in (113). This bound counts the entire exceptional set, independently of how the labels were placed.
#pagebreak()
== A finite sum of phases

For an even integer $N>=2$ define
#eq(124)[#smallfrm[$ K_N(m)=abs(1/N sum_(j=0)^(N-1) (-1)^j exp(pi i j F(m)))^2. $]]
It lies between zero and one. It equals one at primes and zero on squarefree composites of odd rank by (112). On the remaining integers, the geometric series and $sin(pi t/2)>=t$ for $0<=t<=1$ give
#eq(125)[$ K_N(m)<=min(1,1/(N^2 Delta(m)^2)), $]
with the bound one understood at distance zero.

*Corollary 15.* For every fixed $0<eta<a<1/2$, uniformly in even $N>=2$, we have
#eq(126)[#smallfrm[$ 0<=sum_(n in calR_a) K_N(n)K_N(n+2)-T_P(X)
 ll_(a,eta) (1/N + X^(-eta)) XX(X). $]]

*Proof.* Every sufficiently large prime pair in the dyad belongs to $calR_a$. For pairs with a composite endpoint use (125) on that endpoint and the bound one on its partner. By Theorem 14 those within distance $1/N$ contribute at most the bound on the right in (126). On distances between $2^j/N$ and $2^(j+1)/N$, $j>=0$, the weight is at most $2^(-2j)$. Sum
#eq(127)[$ sum_(j>=0) 2^(-2j) (2^(j+1)/N+X^(-eta)). $]
This proves the upper bound at each orientation. Positivity gives the lower bound. #fin

No restriction on the growth of $N$ is needed for (126). Beyond $X^eta$ the stated upper error ceases to improve.
#pagebreak()
== Extending the exponent when only two factors contribute

For $1/4<a<1/2$ the estimate (126) in fact holds for *every* $0<eta<1/2$. The rank bound is then three, so only products $m=p q$ of two distinct primes $p<q$ need consideration. In this case
#eq(128)[$ F(m)=(2 log p)/(log m), quad Delta(m)=(log(q/p))/(log m). $]
Choose $eta<b<1/2$. If $Delta(m)<=rho<=1-2b$ then $p>=m^b>=X^b$. Thus $p,q$ both exceed $X^b$, up to a possible equality at the lower endpoint which does not affect the estimates.

Repeat (119)–(122) with $r=1$ and the new lower bound $X^b$ for both prime factors. The partner is rough through $X^a$, so choose the sifting exponent $min(a,b-eta)/10$ and level exponent $min(a,b-eta)/2$. This gives (114) with the larger $eta$. When $rho>1-2b$ the ordinary upper bound for the number of rows suffices, with a constant depending on $b$. Taking $b=(eta+1/2)/2$ proves the extension by the proof of Corollary 15.

In particular take $a=0.26$, $eta=0.49$ and $N=2 ceil(X^0.49/2)$. The estimate is
#eq(129)[#smallfrm[$ sum_(n in calR_(0.26)) K_N(n)K_N(n+2)
 =T_P(X)+O(X^0.51/L^2). $]]
Consequently a sufficient lower bound on unbounded scales is
#eq(130)[$ sum_(n in calR_(0.26)) K_N(n)K_N(n+2)>=X^0.51/L. $]
The left side uses only roughness, squarefreeness and divisor sums through the square root. In particular the normalization has removed all prime labels from this test.
#pagebreak()
== A restriction on two simultaneous small distances

The possible contamination in (129) admits a further split which is purely arithmetic.

*Proposition 16.* On $calR_(0.26)$, if both endpoints are composite, then
#eq(131)[$ max(Delta(n),Delta(n+2))>X^(-1/4)/(4L) $]
for all sufficiently large $X$. Moreover the total contribution of such starts to (129) is
#eq(132)[$ O(X^0.03). $]

*Proof.* A rank-three entry has distance one. For a semiprime write $m=p q=s^2-t^2$ with $s=(p+q)/2$ and $t=(q-p)/2$, which are integers since the primes are odd. By (128),
#eq(133)[$ t=sqrt(m) sinh(Delta(m)log(m)/2). $]
If (131) fails, each $t$ is at most $X^(1/4)/2$ for large $X$, using $m<=2X+2$ and $sinh(v)/v -> 1$ as $v -> 0$. The two squares $s^2$ then differ by at most $2+sqrt(X)/4$. Distinct squares at least $X$ differ by more than $2sqrt(X)$. Equal squares would give a difference of two between two squares of integers $t$, impossible modulo four. This proves (131).

On the endpoint with the larger distance the bound (125) now saves a factor $O(X^(-0.48)L^2)$. Sum the other composite weight as in (127), using the extended estimate on page 46. Its sum is $O(X^0.51/L^2)$. Allow either ordering. This gives (132). #fin

Thus the main possible error in (129) comes from one genuine prime and one semiprime. The separation of squares alone cannot exclude that case.
#pagebreak()
== Counting representations by two differences of squares

In fact the bound (132) tends to zero after a further count. Write $D_N$ for the sum of $K_N(n)K_N(n+2)$ on the rows of $calR_(0.26)$ with both entries composite.

*Theorem 17.* For any even $N>=2$ put $B=sqrt(X)L/N$. For every fixed $epsilon>0$ we have
#eq(134)[$ D_N ll_epsilon X^epsilon B^3 X^(-1/4). $]
With the choice of (129) this is $O_epsilon(X^(-0.22+epsilon))$.

*Proof.* Nonzero terms have two semiprimes. Use $s_1,t_1,s_2,t_2$ as in (133), where $t_1,t_2>=1$ since the entries are squarefree. Then
#eq(135)[$ (s_2-s_1)(s_2+s_1)=t_2^2-t_1^2+2. $]
The right side is nonzero modulo four since squares are zero or one modulo four. Its absolute value is at most $O(X^2)$. For each pair $t_1,t_2$, the number of choices of the two positive $s_i$ is therefore $O_epsilon(X^epsilon)$ by the elementary divisor bound. No primality is needed in this last count. Also
#eq(136)[$ max(t_1,t_2) gg X^(1/4) $]
since distinct $s_i$ are larger than $sqrt(X)$.

For the moment restrict to $t_i<=sqrt(X)$ at both positions. Formula (133) implies $Delta(m) gg t_i/(sqrt(X)L)$ there. Hence (125) bounds the weight by a constant times $min(1,B^2/t_i^2)$. In particular we have
#eq(137)[#smallfrm[$ sum_(t>=1) min(1,B^2/t^2) ll B, quad
 sum_(t>=c X^(1/4)) min(1,B^2/t^2) ll_c B^2 X^(-1/4) $]]
for every fixed $c>0$.
#pagebreak()
By (135)–(137) the restricted contribution satisfies (134). For larger $t_i$ the inequality linear in $t_i$ for the distance is no longer available. We handle these terms by counting possible starts directly.

If $t_i>sqrt(X)$ then $Delta(m) gg 1/L$ by (133), so its weight is $O(B^2/X)$. For the other position we claim the elementary estimate
#eq(138)[$ sum_(m) K_N(m) ll B sqrt(X), $]
summing over all squarefree semiprimes in $(X,2X+2]$. Indeed when $t<=sqrt(X)$ there are $O(sqrt(X))$ choices of $s$ per $t$, so (137) applies. For $t>sqrt(X)$ use $O(X)$ integers and cost $O(min(1,B^2/X))$ per integer, giving $O(B sqrt(X))$ in both ranges of $B$.

Each possible partner determines the other integer at the chosen orientation. These remaining contributions are therefore $O(B^3/sqrt(X))$, proving (134). Since $B<=X^0.01 L$ in (129), the stated special case follows by reducing the interior $epsilon$. #fin

The separation in (136) by itself had given only (132). The extra saving is due to fixing both half differences first. Their two values leave at most a divisor count of possible locations of the row, even though the common size of the two products is allowed to vary throughout the dyad.

For example if $N$ is the next even integer at or above $X^theta$, (134) is $O_epsilon(X^(5/4-3theta+epsilon))$. This already tends to zero for any fixed $theta>5/12$. The following signed comparison uses the fact that the main term of interest is an integer.
#pagebreak()
== A signed count with a vanishing absolute error

Let $mu$ be the ordinary Möbius function. For $N$ even and positive and $k>=1$ an integer put
#eq(139)[#smallfrm[$ J_(N,k)=-1/2 sum_(n in calR_(0.26)) (mu(n)+mu(n+2))
 K_N(n)^k K_N(n+2)^k. $]]

*Theorem 18.* For $N$ the smallest even integer at least $X^0.49$,
#eq(140)[$ 0<= T_P(X)-J_(N,1) ll_epsilon X^(-0.22+epsilon). $]
There is also a choice of trigonometric degree $O(X^(1/4)L^2)$ in each variable with
#eq(141)[$ 0<= T_P(X)-J_(N,k)<=2 X^(-2). $]

*Proof.* On every row only primes and semiprimes can survive, since rank three is killed by (124). A prime and a semiprime have opposite Möbius signs. Thus their combined coefficient in (139) is zero, at either orientation. Two primes have coefficient one. Two semiprimes have coefficient minus one. Consequently
#eq(142)[#smallfrm[$ T_P(X)-J_(N,k)=sum_(n in calR_(0.26), "both composite")
 K_N(n)^k K_N(n+2)^k. $]]
For $k=1$ this is $D_N$, proving (140) by Theorem 17.

For (141) take
#eq(143)[$ N=2 ceil(4 X^(1/4)L), quad k=ceil(3 L/log 4). $]
On each row on the right of (142) the larger distance in (131) gives $K_N<=1/4$ by (125), while the other factor is at most one. Hence the product of powers is at most $4^(-k)<=X^(-3)$. There are at most $2X$ rows. The degree bound follows from $k(N-1)$ in each coordinate $pi F$. #fin
#pagebreak()
== A test at the scale of one pair

In the choice (143), for all sufficiently large $X$ the exact identity
#eq(144)[$ T_P(X)=ceil(J_(N,k)) $]
follows from (141). In particular it suffices to prove
#eq(145)[$ J_(N,k)>0 $]
on arbitrarily large dyads. The converse holds on an unbounded sequence if there are infinitely many twin primes. No positive density or prescribed power of growth enters (145).

The coefficient in (139) is linear in the two Möbius values. For a single orientation it would retain the terms with one semiprime and one prime. The same symmetric product of the two kernels in both orientations eliminates them exactly. This is the reason for using the *sum* of the two Möbius values.

The estimate has a precise limitation. After the cancellation in (142), every positive row in (139) is already a prime pair. The upper bound on the absolute size of the negative contribution does not give a positive row. Any use of the finite Fourier expansion to prove (145) has to estimate the signed average by another method.

For an explicit form let $w_j$ be the probability that the sum of $k$ independent differences of two independent uniform integers on $\{0,dots,N-1\}$ equals $j$. The numbers $w_j$ are nonnegative and sum to one. Then
#eq(146)[$ K_N(m)^k=sum_j w_j (-1)^j exp(pi i j F(m)). $]
Thus the remaining lower bound concerns a weighted average of ordinary oscillatory divisor sums on rough squarefree rows at the fixed displacement two. A bound on the absolute values of the errors in (126) cannot by itself give the sign of this average.
#pagebreak()
== Finite verification of the cancellation

For a squarefree integer $m$, the numerator $2A(m)$ can be expanded in the individual logarithms of the prime factors without floating point arithmetic. The coefficient at $log p_i$ is
#eq(147)[#smallfrm[$ sum_(S in calD) (-1)^(abs(S)) (1-2 bold(1)_(i in S)). $]]
Membership in $calD$ is decided by squaring the product. For the 39,843 squarefree integers from 2 through 65,536 this calculation gives coefficient one at rank one, all zeroes at higher odd ranks, and only even coefficients at every even rank.

Here are four of the eight dyads used for a separate check of (142). The columns give prime pairs, mixed prime and semiprime rows, two-semiprime rows, and the last sum in (142) to six decimal places. Use $a=0.26$, $k=1$ and $N$ as in (140).
#v(5pt)
#align(center)[#table(columns:(auto,auto,auto,auto,auto),align:right,stroke:none,inset:(x:8pt,y:5pt),
table.hline(stroke:.6pt),
[$X$],[Prime pairs],[Mixed],[Two products],[$D_N$],
table.hline(stroke:.45pt),
[512],[12],[27],[6],[0.007424],
[4,096],[70],[127],[63],[0.015863],
[32,768],[355],[745],[345],[0.029953],
[65,536],[666],[1,279],[617],[0.000971],
table.hline(stroke:.6pt))]
#v(5pt)
Every two-semiprime row checked the nonzero integer identity (135), and every mixed row had zero coefficient in (139). The numerical difference in (142) was below $10^(-9)$ in absolute value after subtracting $D_N$ on each dyad. The variation of $D_N$ shows why no monotonicity in the scale is assumed. The decay in Theorem 17 comes from the count of representations.
#pagebreak()
= One real variable and a matrix of moments

The kernel in (139) uses both divisor values separately. In the particular range $a=0.26$ the sign information allows a simpler reduction. Put
#eq(148)[#smallfrm[$ h_n=(F(n)+F(n+2))/2, quad
 c_n=-(mu(n)+mu(n+2))/2, quad g(t)=t(2t-1). $]]
Throughout this section the rows are $n in calR_(0.26)$. Define the moments for nonnegative integers $j$ by
#eq(149)[$ M_j=sum_n c_n h_n^j, quad H_j=M_(j+1)-2M_(j+2), $]
with the zeroth power equal to one. For $d>=0$ form the real symmetric Hankel matrix
#eq(150)[$ B_d=(H_(i+j))_(0<=i,j<=d). $]

*Lemma 19.* Let $calS$ denote the rows where both entries are products of two primes. For any real polynomial $f(t)=sum_(i=0)^d v_i t^i$ with coefficient vector $v$, we have
#eq(151)[#smallfrm[$ v^top B_d v=sum_(n in calS) g(h_n)f(h_n)^2-T_P(X) f(1)^2. $]]
For sufficiently large $X$ and every row in $calS$,
#eq(152)[$ 1/2<h_n<=1-delta, quad delta=X^(-1/4)/(8L). $]
In particular $B_d$ has at most one negative eigenvalue. A single negative direction at any degree proves a pair in the dyad.

*Proof.* If the ranks have opposite parity then $c_n=0$. If both ranks are odd, they are one or three. The corresponding values of $F$ are one and zero. Hence $h_n$ is one for two primes, one half for ranks one and three, and zero for two triples. The last two values are roots of $g$.
#pagebreak()
If both ranks are even they must both be two. Each smaller prime factor exceeds $X^0.26$, hence (128) gives $F>0.52 L/log(2X+2)>1/2$ eventually. Also
#eq(153)[$ 1-h_n=(Delta(n)+Delta(n+2))/2>=delta $]
by Proposition 16. This proves (152). Expanding the quadratic form gives $-sum_n c_n g(h_n) f(h_n)^2$. Its contributions are exactly (151). On the subspace $f(1)=0$ the form is nonnegative, proving the assertion about its negative eigenvalues. #fin

== A degree bound for a negative direction

*Theorem 20.* Put
#eq(154)[$ d=ceil((2L)/sqrt(delta)). $]
Then for all sufficiently large $X$,
#eq(155)[#smallfrm[$ T_P(X)>0 quad arrow.l.r.double quad B_d " has a negative eigenvalue". $]]
In particular $d=O(X^(1/8)L^(3/2))$. Only the scalar moments of orders at most $2d+2$ enter the matrix. The test can succeed at a smaller degree.

*Proof.* Write $C_d$ for the Chebyshev polynomial of the first kind, characterized by $C_d(cos u)=cos(d u)$. Define
#eq(156)[#smallfrm[$ x(t)=2t/(1-delta)-1, quad f(t)=C_d(x(t))/C_d(x(1)). $]]
On $[0,1-delta]$ the numerator has absolute value at most one. For the denominator use
#eq(157)[#smallfrm[$ x(1)=(1+delta)/(1-delta)=cosh(log((1+sqrt(delta))/(1-sqrt(delta)))). $]]
Since the logarithm in (157) is at least $2sqrt(delta)$ and $C_d(cosh u)=cosh(d u)$, the denominator is at least $exp(2d sqrt(delta))/2>=X^4/2$.
#pagebreak()
It follows that $f(1)=1$ and $abs(f(t))<=2 X^(-4)$ on $[0,1-delta]$. Since $0<g(h_n)<=1$ on $calS$, (151) gives
#eq(158)[$ 0<=v^top B_d v+T_P(X)<=8X^(-7). $]
A single prime pair therefore gives a strictly negative direction. The converse follows at once from Lemma 19. #fin

The theorem supplies a one-variable equivalent criterion. To show infinitude it suffices to prove that on arbitrarily large dyads some principal minor of $B_d$ is negative, at any degree. Indeed a real symmetric matrix is positive semidefinite if and only if all its principal minors are nonnegative. Conversely (155) guarantees such a minor on large dyads containing a twin pair.

== A restriction on estimates of individual moments

For $i,j>=0$ with $i+j<=d$ consider the difference of monomials $t^i-t^(i+j)$. Its value at one vanishes. Lemma 19 shows that
#eq(159)[#smallfrm[$ H_(2i)-2H_(2i+j)+H_(2i+2j)
 = sum_(n in calS) g(h_n)h_n^(2i)(1-h_n^j)^2>=0. $]]
Such comparisons cancel all information about prime pairs exactly. More generally every coefficient vector with sum zero has this property.

For $T_P(X)=0$ we have the stronger set of necessary inequalities
#eq(160)[$ H_i>=0, quad H_i H_(i+2)>=H_(i+1)^2 quad (i>=0). $]
Indeed each $H_i$ would be a moment of the positive measure on $calS$ in (151). Cauchy's inequality gives the second assertion. The latter test allows three individually nonnegative quantities to certify a pair through their relative sizes. Its success at a prescribed low index is a separate question.
#pagebreak()
== A negative minor with three positive entries

The proof of (151) applies to any subinterval of the dyad, keeping the same roughness cutoff. Take $X=65536$ and restrict the starts to
#eq(161)[$ 75419<=n<=75587. $]
Here $17<X^0.26<18$. Direct division leaves just three rows with $c_n g(h_n)!=0$. Their two entries are
#v(4pt)
#align(center)[#table(columns:(auto,auto,auto),align:right,stroke:none,inset:(x:12pt,y:5pt),
table.hline(stroke:.6pt),
[Start],[First entry],[Second entry],
table.hline(stroke:.45pt),
[75,419],[$53 dot 1423$],[$199 dot 379$],
[75,539],[$75539$],[$75541$],
[75,587],[$131 dot 577$],[$269 dot 281$],
table.hline(stroke:.6pt))]
#v(4pt)
The two products on the first and last rows give $h_n$ in $(0.82483636,0.82483637)$ and $(0.93206255,0.93206256)$ respectively. For these bounds write each input of a logarithm as $2^j u$, $1<=u<2$, and use the series on page 10 separately on two and on $u$. The middle row has $h_n=1$. One obtains
#eq(162)[#smallfrm[$ 0.34129<H_0<0.34130, quad 0.19270<H_1<0.19271, $]]
#eq(163)[#smallfrm[$ 0.06428<H_2<0.06429, quad -0.01520<H_0 H_2-H_1^2< -0.01519. $]]
Thus none of the three signs alone gives a certificate here. Their determinant does. This example was selected to illustrate the distinction. An argument on unbounded scales requires an independent estimate of a minor or quadratic form, without enumerating the prime pairs.
#pagebreak()
= How tightly can the two products concentrate?

Keep $calS$, $h_n$ and $g$ from Lemma 19. We seek bounds on the positive measure in (151) which make no assumption about the number of prime pairs. Let
#eq(164)[$ V(I)=\#\{n in calS:h_n in I\}, quad
 Z=XX(X)=SS X/L^2. $]
All counts use the entire dyad unless a further restriction is specified.

*Theorem 21.* For every fixed $0<eta<1/8$, uniformly in real intervals $I$,
#eq(165)[$ V(I) ll_eta (abs(I)+X^(-eta)) Z. $]
At the upper endpoint, for every $0<=u<=1$, we have the stronger estimate
#eq(166)[$ V([1-u,1]) ll u^2 Z. $]
There is no lower cutoff on $u$ in (166). In particular this estimate applies on the scale of the separation obtained in (152).

The two powers of $u$ reflect the need for two nearly equal pairs of factors. An estimate imposing the small distance at just one position as in (114) would give only one power. We first count solutions using one of the four prime factors as a modulus, as in [6, pp. 67–68]. The extra factor to sieve there will be the quotient at that modulus. In the narrowest range we change variables. A difference of the two factor sums supplies a smaller modulus and makes all four primality conditions accessible to a single upper sieve.

A consequence of (165) is a lower bound for the first two-by-two determinant under the hypothesis of no twin pairs. We give that consequence after the proof, keeping track of the size of the first moment required for it.
#pagebreak()
== Three prime conditions on a modular hyperbola

Write
#eq(167)[#smallfrm[$ n=p q, quad n+2=r s, quad p<q, quad r<s, quad
 r s equiv 2 mod p, quad q=(r s-2)/p. $]]
The four factors are prime and exceed $X^0.26$. Put $Y=sqrt(X)$. Fix the prime $p<=2Y$. For a rectangle in $r,s$ with side lengths $A,B$ and with the coordinates of sizes $R,S$ respectively, suppose
#eq(168)[#smallfrm[$ R S asymp X, quad min(R,S) gg X^0.26,
 quad A asymp lambda R, quad B asymp lambda S, quad X^(-eta)<=lambda<=1. $]]
Then the number of points satisfying the last two conditions of (167) for which $r,s,q$ are primes exceeding $X^0.26$ is
#eq(169)[$ ll_eta (A B)/(p L^3). $]

To see this, fix a squarefree integer $k$ coprime to $p$ and one pair of residue classes modulo $k$. With the additional congruence in (167), the count in those classes is
#eq(170)[#smallfrm[$ ((p-1) A B)/(p^2 k^2)
 +O(sqrt(p)L^2+(A+B)/p+1). $]]
Indeed, write $r=r_0+k i$, $s=s_0+k j$. Multiplying by the inverse of $k$ modulo $p$ on each side of the product gives, after translating $i,j$, a product congruence with a nonzero right side in intervals of lengths $A/k,B/k$. Translation here is by a fixed integer in each variable.

Subtract the product of the two counts of units divided by $p-1$. Complete periods in either coordinate contribute zero to this difference. On the remaining intervals complete the two sums by finite Fourier inversion.
#pagebreak()
A zero frequency in either variable gives zero in the subtracted sum. For two nonzero frequencies the complete product sum has size at most $2sqrt(p)$ by the Weil bound for Kloosterman sums [4]. The subtracted complete term has absolute value $1/(p-1)$. Each interval has normalized Fourier coefficients of total absolute value $O(L)$ by the geometric series bound. Restoring the counts of units, each equal to length times $(p-1)/p$ up to $O(1)$, proves (170).

For a prime $ell!=2,p$, failure of one of the three tests on $r,s,q$ modulo $ell$ means
#eq(171)[$ r=0, quad s=0 quad "or" quad r s=2 quad (mod ell). $]
There are exactly $3ell-2$ forbidden pairs, since the last set is disjoint from the two axes. The local proportion is $3/ell-2/ell^2$. Thus the main term for $k divides r s q$ is the unsifted mass $(p-1) A B/p^2$ times a multiplicative density. Its remainder is bounded by $k^2$ times the error of (170), by counting all possible classes.

For clarity, put $sigma=1/4-2eta>0$. Relative to $A B/p$, the three errors in (170) taken together are
#eq(172)[#smallfrm[$ ll (p^(3/2) L^2)/(lambda^2 X)+1/(lambda X^0.26)+p/(lambda^2 X)
 ll X^(-sigma) L^2. $]]
Use an upper sieve of dimension three [2] to level $X^(sigma/10)$, sifting through a sufficiently small fixed positive power of $X$ depending on $sigma$, and omitting two. The sum of the relative remainders with the factor $k^2$ and any fixed divisor powers is $O(X^(-sigma/2))$. The inverse local products satisfy the dimension-three bound by Mertens' theorem. The upper main term is $O_eta(A B/(p L^3))$, proving (169). #fin
#pagebreak()
== A short interval anywhere in the range

Suppose $h_n$ is constrained to an interval $I$. Take $w=max(abs(I),X^(-eta))$. On all rows in (167),
#eq(173)[#smallfrm[$ h_n=(log p)/(log(r s-2))+(log r)/(log(r s))
 =(log(p r))/(log(r s))+O(1/(X L)). $]]
This follows from (128), using $r s=n+2$. The denominator in the last fraction is $L+O(1)$.

First let $w>=1/L$. For fixed $p$, (173) restricts $log r$ to an interval of length $O(1+w L)$. Since $r s$ lies between $X$ and $3X$, each unit interval of $log r$ needs only a bounded number of unit intervals of $log s$. Use (169) with $lambda=1$. The reciprocal mass of all possible primes $p$ is bounded by Mertens' theorem. Hence the count is
#eq(174)[$ ll_eta (1+w L) X/L^3 ll_eta w Z. $]

Now let $w<1/L$ and put $lambda=w L$. For fixed $p$ both logarithms are still restricted to intervals of bounded length. Divide the $log r$ range into $O(1/lambda)$ intervals of length $lambda$. For any fixed one of these, (173) restricts $log s$ to an interval of length $O(lambda)$. Indeed
#eq(175)[$ log s=(log(p r))/h_n-log r+O(1/X), $]
and $h_n>1/2$ on the rows at issue. Its allowed variation contributes $O(w L)$.

Apply (169) on enlarged rectangles with side lengths comparable to $lambda R,lambda S$. The resulting bound is
#eq(176)[$ ll_eta lambda^(-1) lambda^2 X/L^3 ll_eta w Z. $]
This proves (165). The calculation counts the projection onto a sum of logarithms, allowing either factor pair to be far from its own midpoint.
#pagebreak()
== The upper endpoint through the first range

If $h_n>=1-u$ each of $F(n)$ and $F(n+2)$ is at least $1-2u$ since neither exceeds one. For $u>=1/L$ this puts both $log p$ and $log r$ in intervals of length $O(1+u L)$ near $L/2$, by (128). The sum of $1/p$ over the permitted primes is $O(u)$ by the prime upper bound on unit logarithmic intervals, using $p>X^0.26$. Hence (174) gains a further factor $u$, giving (166).

Suppose next that
#eq(177)[$ X^(-1/10)<=u L<=1. $]
Put $lambda=u L$. The logarithms of all four prime factors differ from $log(sqrt(n))$ by $O(lambda)$ by (128) and $log(n+2)-log n=O(1/X)$. In particular
#eq(178)[$ p,q,r,s asymp Y, quad abs(r-p)+abs(s-p) ll lambda Y. $]
For each fixed $p$ use (169) with $eta=1/10$ on a single enlarged rectangle of side lengths comparable to $lambda Y$. The reciprocal mass of primes $p asymp Y$ is $O(1/L)$. Consequently
#eq(179)[$ V([1-u,1]) ll lambda^2 X/L^4 ll u^2 Z. $]

This use of a single rectangle saves a factor $lambda$ over (176). For smaller $lambda$ we cannot continue to pay for the square-root error in (170) against the area of that rectangle. However, (178) then implies that three integer differences are small. The next argument uses the smallest of them as the new modulus.
#pagebreak()
== A smaller modulus from the four factors

Let $u L<X^(-1/10)$. If the range is nonempty then $u>=X^(-1/4)/(8L)$ by (152). Set $U=u L Y$, so
#eq(180)[$ X^(1/4)/8<=U<X^0.4. $]
Equation (178) continues to hold with $lambda=u L$, since $1/X$ is negligible in this range. Introduce the integers
#eq(181)[$ i=(r-p)/2, quad j=(s-p)/2, quad d=(p+q-r-s)/2. $]
All four factors are odd. Expanding $r s-p q=2$ gives
#eq(182)[$ p d=2 i j-1. $]
In particular $d$ is odd and nonzero. With $D=abs(d)$ we have
#eq(183)[#smallfrm[$ abs(i),abs(j) ll U, quad abs(i j) asymp D Y, quad
 1<=D ll U^2/Y. $]]
Here $p asymp Y$. The product estimate also shows that neither $i$ nor $j$ can vanish.

Given $i,j,d$ the four primes are uniquely determined. Their numerators over the common denominator $d$ are
#eq(184)[#smallfrm[$ 2 i j-1, quad 2(i+d)j-1, quad
 2i(j+d)-1, quad 2(i+d)(j+d)-1, $]]
in the order $p,s,r,q$. We have the single integrality condition $2 i j equiv 1 mod D$.

Use boxes of fixed signs with $abs(i) asymp I_0$, $abs(j) asymp J_0$, each size ranging through powers of two. For a box meeting (183),
#eq(185)[#smallfrm[$ I_0 J_0 asymp D Y, quad min(I_0,J_0) gg D Y/U >= D X^(1/10). $]]
The sides contain many complete periods of the new modulus. This permits an elementary count even when one has to sieve all four entries.
#pagebreak()
== Four local exclusions

Fix one of the boxes and $d$. Write $A,B$ for its side lengths, comparable to $I_0,J_0$. There are $ph(D)$ allowed pairs modulo $D$, since $D$ is odd and each unit $i$ determines $j$. This also holds for $D=1$ with one pair. For squarefree $k$ coprime to $2D$, prescribe one class in each variable modulo $k$. The Chinese remainder theorem and interval counting give
#eq(186)[#smallfrm[$ (ph(D) A B)/(D^2 k^2)+
 O(ph(D)((A+B)/(D k)+1)). $]]
The main term before the additional restrictions is $M=ph(D)A B/D^2 ll Y$.

At a prime $ell$ not dividing $2D$, each of the four forbidden equations from (184) has $ell-1$ solutions modulo $ell$. Two equations differing in only one translation have no common solution, since the common unshifted or shifted coordinate would have to be zero. If both translations differ, subtraction leaves an affine line, whose intersection with either equation has at most two points. Indeed both linear coefficients are nonzero, giving a genuine quadratic after substitution. Thus the forbidden proportion is
#eq(187)[$ 4/ell+O(1/ell^2). $]
Omit the primes through seven. All remaining proportions are strictly below one.

For $k<=X^(1/100)$ the total remainder for divisibility by $k$ of the product of the four numerators is at most $k^2$ times the error in (186). Its ratio to $M$ is
#eq(188)[#smallfrm[$ ll k D (1/A+1/B)+k^2 D^2/(A B)
 ll k X^(-1/10)+k^2 X^(-1/5). $]]
The sum up to this level saves a fixed power, even with fixed divisor weights. Omitting the primes of $D$ from the sieve ensures the test is on the actual factors as well as their numerators.
#pagebreak()
Apply the dimension-four upper sieve [2] to this level, with a sufficiently small fixed positive sifting exponent. The dimension bound is uniform in $D$, since removing primes can only decrease the product of inverse local factors over any interval. The price of the omissions in the final upper bound is at most
#eq(189)[$ W(D)=product_(ell divides D) (1+C/ell) $]
for a sufficiently large absolute $C$. In particular the number in a single box is
#eq(190)[$ ll W(D) Y/L^4 $]
by (187), Mertens' theorem and (188).

Choose a sufficiently large constant $C_0$ and put $K=C_0 U^2/Y$, so $D<=K$ in (183). There are $O(1+log(K/D))$ boxes for each $D$, including choices of signs. Indeed $I_0$ lies between constant multiples of $D Y/U$ and $U$, and for each such size there are boundedly many $J_0$ by (185).

We have
#eq(191)[#smallfrm[$ sum_(D<=t) W(D)<=t sum_(b>=1)(mu(b)^2 C^(omega(b)))/b^2 ll t $]]
by expanding the finite product. The series converges by its Euler product. Integrating this estimate against $dif t/t$ up to $K$ bounds the sum with the extra weight $log(K/D)$ also by $O(K)$. Thus (190) gives
#eq(192)[$ V([1-u,1]) ll (K Y)/L^4 ll U^2/L^4 = u^2 X/L^2. $]
This proves (166) in the remaining range and completes the proof of Theorem 21. #fin

The integrality condition in (182) has a nonzero constant term. If the displacement were zero the modulus could vanish. If one used only an upper bound for the number of divisors of each product difference, one would also lose the four logarithms in (190).
#pagebreak()
= Testing the size of a positive determinant

We give consequences for the matrix in (150). Restrict all moments to the same arbitrary subset of the starts, and write $T$ for the number of twin pairs retained. The upper bounds on the positive measure are still valid with $Z$ for the original dyad. Put
#eq(193)[#smallfrm[$ D=H_0 H_2-H_1^2, quad A=H_0-H_1, quad
 E=H_0-2 H_1+H_2. $]]
We have exactly
#eq(194)[#smallfrm[$ D=H_0 E-A^2, quad A=sum_(calS) g(h)(1-h), quad
 E=sum_(calS) g(h)(1-h)^2, $]]
where $h=h_n$ and all sums are restricted as above. Only $H_0$ in the first expression retains a contribution from prime pairs.

*Theorem 22.* Fix $0<eta<1/8$. There are constants $c,C>0$ depending only on $eta$ such that, if $H_0>=C X^(-eta) Z$ and $b=H_1/H_0$, then
#eq(195)[$ D+H_0 T (1-b)^2 >= c H_0^4/Z^2. $]
Consequently, a sufficient test on an unbounded sequence is
#eq(196)[$ H_0/(X^(-eta) Z) -> infinity, quad
 D Z^2/H_0^4 -> 0. $]
The test allows all four entries of the two-by-two matrix and the determinant to be positive. It gives no assertion that (196) holds on an unbounded sequence.

*Proof.* Let $nu$ put mass $g(h)$ at each retained two-semiprime value $h$, with repetitions counted. Its total mass is $H_0+T$, and (165) bounds its mass on every interval since $0<g(h)<=1$. Write $C_1>=1$ for the implied constant. We may enlarge it so that the total mass is at most $2C_1 Z$.
#pagebreak()
Set $r=H_0/(8C_1 Z)$ and require $H_0>=4C_1 X^(-eta)Z$. Then
#eq(197)[$ nu([b-r,b+r])<=C_1(2 r+X^(-eta)) Z<=H_0/2. $]
Regardless of the location of $b$, the mass outside this interval is at least $H_0/2$. The exact second moment about $b$ gives
#eq(198)[#smallfrm[$ D/H_0 + T(1-b)^2
 =integral (t-b)^2 dif nu(t) >= r^2 H_0/2. $]]
This proves (195) with $c=1/(128 C_1^2)$ and proves (196). #fin

== What the endpoint estimate adds

Formula (166) gives a second, unconditional restriction. Write $M=H_0+T$. If $M>0$, choose $r=sqrt(M/(2C_2 Z))$, where $C_2$ is an upper constant in (166) for the whole dyad, enlarged if necessary. At least $M/2$ of the positive mass is at distance at least $r$ from one. Hence
#eq(199)[$ A gg M^(3/2)/sqrt(Z), quad E gg M^2/Z. $]
If $M=0$, both inequalities hold trivially. These are lower bounds on the two differences in (194) even though neither difference counts any prime pairs.

One may also sum (166) against powers. For every integer $j>=1$,
#eq(200)[#smallfrm[$ 0<=H_j+T=integral t^j dif nu(t)
 <= C_2 Z integral_0^1 j v^(j-1) (1-v)^2 dif v
 = (2 C_2 Z)/((j+1)(j+2)). $]]
The second power in this rate is due to the simultaneous restriction on both factorizations. The estimate holds for every index, with no loss growing with $j$.
#pagebreak()
== A bound at each matrix degree

There is a faster rate if the powers are combined. Let
#eq(201)[$ Q_d=min_(deg f<=d,f(1)=1) v^top B_d v $]
with the coefficient convention of (151). A minimum exists by finite dimensional least squares in (151), even when the matrix is singular. Uniformly for all integers $d>=0$,
#eq(202)[$ 0<=Q_d+T ll Z/(1+d)^4. $]

*Proof.* For $m>=1$ define the polynomial $P_m(t)$ on $[0,1]$ by $cos theta=2t-1$ and
#eq(203)[#smallfrm[$ P_m(t)=abs(1/m sum_(j=0)^(m-1) exp(i j theta))^2
 <=min(1,1/(m^2(1-t))). $]]
Indeed the squared modulus is a real linear combination of $cos(j theta)$ for $0<=j<m$. Thus it is a polynomial of degree at most $m-1$, with value one at one. The inequality follows by summing the geometric series and using $sin^2(theta/2)=1-t$.

Use $m=floor(d/2)+1$ and $f=P_m^2$. The mass within $m^(-2)$ of one is $O(Z m^(-4))$ by (166). In the range $2^j/m^2<1-t<=2^(j+1)/m^2$, $j>=0$, the squared polynomial $f^2$ is at most $2^(-4j)$. The mass in that range is at most $O(Z 2^(2j) m^(-4))$. Summation proves (202). #fin

For example, if the matrix is positive semidefinite, then $T ll Z/(1+d)^4$. This is a bound on what can remain undetected at degree $d$. When seeking to detect just one pair the separation argument of Theorem 20 gives a smaller sufficient degree.
#pagebreak()
== An integer constraint from only three moments

Here is a different test with no implied constants. Suppose $H_0>0$, $D>=0$ and the two-semiprime values lie in $[a,1]$ with $a>1/2$. Use $b=H_1/H_0$. If $T=0$ then $b in [a,1]$. Assuming this, define
#eq(204)[#smallfrm[$ R_b(t)=8/((2t-1)(2b-1)^2)-1/(t b^2), quad m=H_0/g(b). $]]

*Proposition 23.* If $T=0$, the following interval contains an integer,
#eq(205)[$ [m+R_b(1) D/H_0, quad m+R_b(a) D/H_0]. $]
In fact it must contain the number of retained two-semiprime rows.

*Proof.* For $t>1/2$, put $f(t)=1/g(t)=2/(2t-1)-1/t$. Subtracting the two elementary linear approximations gives exactly
#eq(206)[$ f(t)=f(b)+f'(b)(t-b)+R_b(t)(t-b)^2. $]
The coefficient $R_b(t)$ decreases on $[a,1]$, as follows by differentiation using $2t-1<=t$ and $2b-1<=b$. Integrate against $nu$. Under $T=0$ the linear term vanishes, the centered second moment is $D/H_0$ and the integral of $f$ is the number of atoms counted with multiplicity. This proves (205). #fin

The integer in this argument counts the original rows before weighting by $g$. The restriction can exclude a positive definite two-by-two moment matrix that is perfectly consistent with a positive measure having arbitrary real masses.
#pagebreak()
== A positive definite matrix that certifies a pair

At $X=262144$ take the starts $326267<=n<=326507$, keeping the cutoff $X^0.26$ between 25 and 26. Every semiprime under consideration has smaller factor at least 26, so that
#eq(207)[$ h_n>=2 log(26)/log(326509)>0.5132 $]
on two-semiprime rows. Use $a=0.5132$.

Direct division and the logarithm enclosures of page 56 give the following numbers with errors below $10^(-10)$ in the first three and $10^(-9)$ in the determinant,
#eq(208)[#smallfrm[$ H_0 approx 1.07527740028, quad H_1 approx 0.78931928768,
 quad H_2 approx 0.57966074194, $]]
#eq(209)[$ D approx 0.00027115772. $]
Thus both eigenvalues are positive. Using the unrounded bounds in (204)–(205) gives
#eq(210)[#smallfrm[$ 3.13790<m+R_b(1)D/H_0<=m+R_b(a)D/H_0<3.47698. $]]
There is no integer in this interval. Hence $T>0$.

For reproducibility, the starts carrying a nonzero coefficient in these three moments were
#eq(211)[#smallfrm[$ 326267, quad 326297, quad 326327, quad 326351, quad 326411, quad 326507. $]]
At the fourth start the two entries are both prime. The other five starts have two semiprimes each. The check encloses the logarithms first, then rounds the two-semiprime values outwards to a mesh of $10^(-14)$ before evaluating the moments.

The interval was selected to show the difference between the two tests. To use (205) for infinitude one would need estimates placing its endpoints in the same open unit interval at arbitrarily large scales.
#pagebreak()
= A whole interval test by distance to the integers

The integrality in (205) concerns the total number of unweighted rows. We next use an integer contributed by each composite row separately. This permits a test on the full dyad with a logarithmic number of scalar moment sums. It requires correspondingly accurate control of a single linear combination of them.

Use the same $calR_(0.26)$, $c_n$ and the *unnormalized* divisor sum $A$ from (111). For a row put $x=A(n)$ and $y=A(n+2)$. Let
#eq(212)[$ U(t)=exp(3t)-exp(t), quad W=-2 sum_n c_n U(x)U(y). $]
We also allow restriction to any subset as in Theorem 22.

*Theorem 24.* For sufficiently large $X$ there is an integer $b$ such that
#eq(213)[$ T/(24 X)<=W-b<= T/(2 X), quad 0<=W-b<1/2. $]
In particular $W$ is an integer exactly when the retained set has no twin pair.

*Proof.* The three ranks on a single entry $m$ give
#eq(214)[#smallfrm[$ exp(A(m))=cases(
 sqrt(m) & "at a prime",
 p & "at a product of two primes " p<q " with " m=p q,
 1 & "at a product of three primes"). $]]
These statements follow from (111), (112) and (128). A triple gives $U=0$. The opposite parity of a prime and a semiprime gives $c_n=0$. On a row with two semiprimes and smaller factors $p,r$ the summand of $W$ is exactly
#eq(215)[$ 2(p^3-p)(r^3-r) in ZZ. $]
The only remaining terms are those with two primes.
#pagebreak()
For a prime pair put $s=n+1$. We have $n(n+2)=s^2-1$ and $(n-1)(n+1)=s^2-2s$. The summand in (212) is therefore
#eq(216)[#smallfrm[$ -2(s^2-2s)sqrt(s^2-1)
 =-(2s^3-4s^2-s+2)+R(s), $]]
where rationalizing the difference yields
#eq(217)[#smallfrm[$ R(s)=2(s^2-2s)(s-1/(2s)-sqrt(s^2-1))
 =(1-2/s)/(2(s-1/(2s)+sqrt(s^2-1))). $]]
This is strictly positive. For $s>=4$ it lies between $1/(8s)$ and $1/(2s)$. Add the integer parts displayed in (215) and (216) to obtain $b$. Since $X<s<=2X+1$, summing the bounds gives the first part of (213). The prime number theorem, or the elementary restriction to one starting class modulo six, gives $T<X$ for large $X$, proving the last bound. #fin

The sign in front of (212) makes all the small remainders positive. In particular there is no cancellation among different prime pairs. A test for nonintegrality at a scale smaller than $1/(24X)$ is enough even if there is only one pair in the dyad.

The appearance of the shift two in (217) is exact. The two prime arguments lie on either side of their integer midpoint. The second order approximation to their geometric mean becomes an integer after multiplication by $2(s^2-2s)$, and the error has one sign. The integer test is sensitive to the much smaller remainder left after this operation.
#pagebreak()
== Finite moments with an absolute tolerance

Define a single list of real numbers
#eq(218)[#smallfrm[$ V_j=-2 sum_n c_n ((3x+3y)^j+(x+y)^j
 -(3x+y)^j-(x+3y)^j). $]]
Here the notation for $x,y$ is as in (212) and the zeroth powers are one. Set
#eq(219)[$ m=ceil(24L), quad W_m=sum_(j=0)^m V_j/(j!). $]
Let $norm(t)_(ZZ)$ denote distance to the nearest integer.

*Corollary 25.* For sufficiently large $X$,
#eq(220)[$ abs(W-W_m)<=X^(-6), $]
and the following two statements are equivalent,
#eq(221)[$ T>0 quad arrow.l.r.double quad norm(W_m)_(ZZ)>1/(48X). $]

*Proof.* Expanding the product of exponentials in (212) gives the four terms used in (218). By (214) each of the four nonnegative arguments is at most $3 log(2X+2)<=4L$ for sufficiently large $X$. For each $j>=m+1$ the ratio of the next Taylor term to the current one is at most $1/6$ for a positive argument. The first omitted term is at most
#eq(222)[$ ((4 ee L)/(m+1))^(m+1)<= (ee/6)^(24L) $]
by the factorial lower bound. The argument zero has no tail. Summing the four errors over at most $2X$ rows, with $abs(c_n)<=1$, proves (220). Distance to the integers is Lipschitz with constant one. The bounds in (213) now separate the two cases in (221). #fin

For a computation one can allow a further absolute error of $1/(100X)$ in the combination (219) without changing the decision in (221) for large $X$. The number of moments in this test is small compared with (154), but their required joint accuracy is much finer.
#pagebreak()
== Retaining a fixed absolute tolerance

Instead of a single linear combination use integer multipliers before summing. For $j=0,1,dots,J$ put
#eq(223)[$ J=ceil(L/log 2), quad a_j(n)=floor((n+1)/2^j). $]
Let $W(j)$ be (212) with each summand multiplied by $a_j(n)$. Denote the corresponding finite combination (218)–(219) by $W_m(j)$, with the same degree and the multiplier inside each row sum.

*Theorem 26.* Uniformly in $j$ and in the retained subset,
#eq(224)[$ norm(W_m(j)-T/(4 dot 2^j))_(ZZ) ll T/X+X^(-5). $]
For all sufficiently large $X$ the numbers $W_m(j)$, even if each is supplied only modulo one with absolute circular error at most $1/16$, uniquely determine $T$. In particular, on the full dyad a sufficient and necessary condition for a pair at sufficiently large $X$ is
#eq(225)[$ max_(0<=j<=J) norm(W_m(j))_(ZZ)>1/8. $]
The decision in (225) is unchanged by the stated errors.

*Proof.* The integer multipliers preserve integrality on the rows in (215) and on the polynomial part of (216). By (217) we have
#eq(226)[$ R(s)=1/(4s)+O(1/s^2), quad
 floor(s/2^j) R(s)=1/(4 dot 2^j)+O(1/s). $]
The second estimate uses only that the rounding error is at most one. The bound for Taylor truncation in (220) is obtained by summing absolute errors over the rows, so that multiplication by $a_j(n)<=2X+1$ costs at most that factor. Summing (226) gives (224).
#pagebreak()
Any two distinct candidate integers $T_1,T_2$ in $[0,X]$ give separated lists. Let $j$ be the largest integer for which $2^j$ divides $T_1-T_2$. It belongs to $[0,J]$ and
#eq(227)[$ norm((T_1-T_2)/(4 dot 2^j))_(ZZ)=1/4. $]
Since $T ll X/L$ by the prime number theorem, the right side in (224) tends to zero. Thus even after errors of $1/16$, the list has distance strictly less than $1/8$ at each coordinate from the list for the true count. Equation (227) gives uniqueness. Comparing with zero proves (225). #fin

One can recover the count successively. Suppose $r$ is its known residue modulo $2^j$, starting with $r=0$ at $j=0$. Subtract $r/(4 dot 2^j)$ from the observed coordinate $j$ and round to the nearest quarter modulo one. The answer determines $(T-r)/2^j$ modulo four, so in particular it gives the next binary digit. No computation at separation $1/X$ is needed in this step.

The fixed tolerance refers to the final combinations. Individual summands can be large, and (224) uses the integrality of their contributions before approximation. A relative asymptotic for the full real sum does not in general give a bound on its fractional part. In particular an estimate of the two-semiprime counts up to a small relative error would lose the exact integrality in (215).

For the problem of infinitude it suffices to show (225) at arbitrarily large scales by an estimate independent of $T$. Formula (224) does not supply that estimate. When $T=0$, each untruncated combination belongs to the integers separately.
#pagebreak()
== Checks on the two factorizations and the weighted sums

On the dyad beginning at $262144$ there are 2,097 rows in $calS$. At all of them direct calculation of the four numerators (184) gives exactly $d$ times the entries in the stated order. For every odd prime through 87, enumeration of the two coordinates gives $3ell-2$ exclusions in (171). For each nonzero translation modulo the same primes the four exclusions of (187) together have between $4(ell-1)-4$ and $4(ell-1)$ elements.

For a separate test of (224), compute $x,y$ from the coefficient vectors in (147), with the factor one half restored for $A$. Evaluate each Taylor polynomial by nested multiplication using 78 decimal digits. The table gives the count recovered by successive quarters, and the maximum over $j$ of the left side of (224), rounded upwards. The region of the first three tests is the whole dyad.
#v(4pt)
#align(center)[#table(columns:(auto,auto,auto,auto),align:right,stroke:none,inset:(x:8pt,y:5pt),
table.hline(stroke:.6pt),
[$X$],[Starts],[Recovered],[Error below],
table.hline(stroke:.45pt),
[512],[Full],[12],[0.008480],
[1,024],[Full],[26],[0.008967],
[4,096],[Full],[70],[0.006115],
[65,536],[(161)],[1],[0.000007],
[262,144],[326267–326507],[1],[0.000002],
[262,144],[326267–326350],[0],[$10^(-43)$],
table.hline(stroke:.6pt))]


Adding $1/16$ to every coordinate, and separately subtracting $1/16$ from every coordinate, left the recovered counts unchanged. These numerical checks test the evaluation of the formulas. The uniform tolerance follows from (224) and (227).
#pagebreak()
= The signed term at the actual shift

In the moment comparison the differences in (194) do not measure the atom at one. We now retain the genuine prime at one argument and decompose the divisor formula at the other. This gives a signed condition at shift two and estimates on the part of the sum where one factor is small. No shifted-prime conjecture is used as an input. One estimate below invokes Theorems 3 and 7 of the preprint [7]. We identify separately the conclusions which use them.

Write $L=log X$. In this section $p$ always runs over primes in $(X,2X]$ and $m=p+2$. Define
#eq(228)[$ T^* =1/X sum_(p) (log p) Lambda(p+2). $]
For a smooth real function $w$ on $[0,infinity)$ with compact support, define
#eq(229)[#smallfrm[$ B_w(m,U)=sum_(k d=m) mu(d)(log k) w((log k)/U), $]]
#eq(230)[$ E_w(U)=1/X sum_p (log p) B_w(p+2,U). $]
The full divisor sum with the cutoff replaced by one is $Lambda(m)$. We study $1<=U<=L$. A fixed smooth cutoff $w_0$ is nonincreasing, equal to one through 1 and zero from $5/4$ onwards.

*Theorem 27.* At the upper end $U_1=3L/5$, for each $A>0$ we have
#eq(231)[$ E_(w_0)(U_1)=T^*-SS+O_A(L^(-A)). $]
At the other end, assuming [7, Theorems 3 and 7], for fixed $0<alpha<1/2$ and every fixed $0<eta<1/2$,
#eq(232)[$ E_(w_0)(L^alpha) ll_(alpha,eta) L^(alpha-1/2+eta). $]
#pagebreak()
For a general fixed $w$ as above the following two bounds are independent of [7]. They hold uniformly in $1<=U<=L$ and $0<delta<=1$,
#eq(233)[$ 1/X sum_p (log p) abs(B_w(p+2,U)) ll_w 1, $]
#eq(234)[#smallfrm[$ 1/X sum_(p,P^-(p+2)<=exp(delta U)) (log p) abs(B_w(p+2,U)) ll_w delta. $]]
Here $P^-$ denotes the smallest prime factor. The absolute value in both estimates is outside the sum over divisors. Keeping this order is necessary in the proof.

== The upper end

Subtract the truncated sum in (229) from the full one, with $w=w_0$, $U=3L/5$. The removed terms require $k>X^0.6$, hence $d<=3 X^0.4$. The divisor $d$ is odd and $p equiv -2 mod d$ is a reduced class. For $X<=t<=2X$ put
#eq(235)[#smallfrm[$ V_d(t)=log((t+2)/d) (1-w_0(log((t+2)/d)/U_1)). $]]
The supremum is $O(L)$ and the total variation is $O(1)$ on the dyad. By partial summation and the maximal Bombieri–Vinogradov theorem [4], the difference $T^*-E_(w_0)(U_1)$ is
#eq(236)[#smallfrm[$ 1/X integral_X^(2X) sum_(d<=3X^0.4,2 divides.not d)
 (mu(d) V_d(t))/ph(d) dif t +O_A(L^(-A)). $]]
All smaller divisors $d<=X^0.24$ have the full weight $log(t+2)-log d$ when $X$ is sufficiently large. We evaluate the resulting two moments of the reciprocal totient sum.
#pagebreak()
For $re s>0$ the relevant series factors as
#eq(237)[#smallfrm[$ sum_(2 divides.not d) (mu(d))/(ph(d)d^s)=G(s)/zeta(1+s), $]]
#eq(238)[#smallfrm[$ G(s)=(1-2^(-1-s))^(-1) product_(ell>2)
 (1-ell^(-s)/(ell-1))/(1-ell^(-1-s)). $]]
The Dirichlet series for $G$ converges absolutely at $re s=-1/4$. Indeed for each odd prime the first nonconstant coefficient has absolute value $1/(ell(ell-1))$ and higher ones have a further geometric factor. In particular $G(0)=SS$.

The prime number theorem with classical remainder for the Möbius sums [4] implies, for every $A>0$,
#eq(239)[#smallfrm[$ sum_(d<=y,2 divides.not d) (mu(d))/ph(d) ll_A (log y)^(-A), quad
 sum_(d<=y,2 divides.not d) (mu(d) log d)/ph(d)=-SS+O_A((log y)^(-A)). $]]
For the first estimate convolve the coefficients of $G$ with $mu(n)/n$, splitting the first index at $sqrt(y)$. Above this point use absolute convergence at $-1/4$. Below it the second partial sum saves any fixed logarithmic power. The same argument with one logarithm gives the second estimate, with constant the negative derivative of (237) at zero.

In (236) the range $d>X^0.24$ costs $O_A(L^(-A))$ by (239) and partial summation, using variation $O(L)$ of $V_d(t)$ as a function of $d$. The smaller range supplies $SS+O_A(L^(-A))$ uniformly in $t$. This proves (231). #fin

In particular the sign of the main term in (231) is negative. If all sufficiently large dyads are free of twins, $T^*$ is $O(X^(-1/2)L^3)$ by counting higher prime powers.
#pagebreak()
== A multiplicative function for each frequency

Extend $b(t)=t exp(t)w(t)$ from the nonnegative axis to a smooth compactly supported function on the real line. Use Fourier inversion in the convention $b(t)=integral_RRb hat(b)(v) exp(i v t) dif v$. Set
#eq(240)[#smallfrm[$ s=(1-i v)/U, quad f_s(m)=sum_(k d=m) mu(d) k^(-s). $]]
Then
#eq(241)[$ B_w(m,U)=U integral_RRb hat(b)(v) f_s(m) dif v. $]
For a prime $ell$ and $a>=1$,
#eq(242)[$ f_s(ell^a)=ell^(-(a-1)s)(ell^(-s)-1). $]
In particular $f_s$ is multiplicative and $abs(f_s)<=d_2$, the ordinary divisor function. Write $V=1+abs(v)$ and $t_ell=(log ell)/U$. The two bounds used below are
#eq(243)[$ abs(1-ell^(-s))<=min(V t_ell,1+exp(-t_ell)). $]
For the first use the integral of the derivative on the segment from zero to $t_ell$.

We record two harmonic estimates,
#eq(244)[#smallfrm[$ sum_(ell<=3X) abs(f_s(ell))/ell <=log(L/U)+O(log(2V)), $]]
#eq(245)[#smallfrm[$ sum_(ell<=3X) max(1,abs(f_s(ell)))/ell <=log L+O(log(2V)). $]]
For $t_ell<=1/V$ the contribution of $V t_ell/ell$ is bounded by the elementary estimate for $sum_(ell<=y) (log ell)/ell$. Between $1/V$ and one use the bound two and Mertens' theorem. Above one the extra exponential contributes $O(1)$ by dividing $t_ell$ into unit intervals. This proves both assertions.
#pagebreak()
== Absolute bounds with a cost for small factors

For a nonnegative multiplicative $F$ bounded by a fixed divisor function $d_C$, the Nair–Tenenbaum upper bound [8, Theorem 1] gives
#eq(246)[#smallfrm[$ 1/X sum_p (log p) F(p+2)
 ll_C 1/L exp(sum_(ell<=3X) F(ell)/ell). $]]
Indeed use the two forms $n,n+2$ and at the first form majorize primality by avoidance of primes through $X^(1/10)$. This first weight is multiplicative with bounded prime reciprocal mass on the given scale. The product of the forms has no fixed prime divisor and the local product in [8] is $O(1/L^2)$. Each form has one root modulo each prime power. The reciprocal series for the majorants is bounded by the indicated exponential times a constant, since higher prime powers have bounded total cost. A fixed divisor bound supplies both growth conditions of [8], uniformly here. The extra factor $L$ comes from $log p$.

With $F=abs(f_s)$, (244) gives a bound $O(V^C/U)$ in (246) for some absolute $C$. Insert this in (241) and use rapid decay of $hat(b)$ to prove (233).

To prove (234), if $delta V>=1$ the same bound suffices at the cost of one extra power of $V$. Otherwise multiply $abs(f_s(ell^a))$ by $1/(delta V)$ at all prime powers with $ell<=exp(delta U)$. This defines a multiplicative majorant still bounded by $d_2$, since the new value there is at most $t_ell/delta<=1$. The added harmonic cost is at most
#eq(247)[$ 1/(delta U) sum_(ell<=exp(delta U)) (log ell)/ell ll 1. $]
On the restricted integers the majorant gains at least $1/(delta V)$. Apply (246) and (241) as before. This proves (234). #fin
#pagebreak()
== The short end and the comparison theorem

We now invoke the shifted-prime estimate of Hughes [7, Theorems 3 and 7]. For a fixed sufficiently large $B$ let $z=L^B$ and put
#eq(248)[#smallfrm[$ Lambda_z(n)=product_(ell<=z) (1-1/ell)^(-1) bold(1)_((n,product_(ell<=z) ell)=1). $]]
In (248) the indicator is applied once to the whole product. The majorant on prime powers for the application of [7] is
#eq(249)[$ F(ell^a)=max(1,abs(f_s(ell^a))). $]
It is extended multiplicatively and is bounded by $d_2$. Since $F(ell)>=1$, condition (1.1) of [7] holds with density parameter one and an absolute additive constant by Mertens' theorem. Its reciprocal mass is bounded by (245). Consequently the comparison, for $0<eta<1/2$, gives
#eq(250)[#smallfrm[$ sum_p (log p) f_s(p+2)
 =sum_(X<n<=2X) Lambda_z(n) f_s(n+2)
 +O_eta(X L^(-1/2+eta) V^C). $]]
Use the same $z$ at both endpoints of the dyad by increasing $B$. All constants in the majorant conditions are independent of $U$ and $v$. The factor $V^C$ comes only from exponentiating (245).

Integrating (250) gives
#eq(251)[#smallfrm[$ E_w(U)=1/X sum_(X<n<=2X) Lambda_z(n) B_w(n+2,U)
 + O_(w,eta)(U L^(-1/2+eta)). $]]
Here the term with the prime model is still present. Its smallness needs proof even when the cofactor cutoff is short. The next argument treats it without using [7].
#pagebreak()
== Removing the prime model

We prove that for each fixed $epsilon>0$ and every $A>0$, if the support in (229) requires $k<=X^(1-epsilon)$, then
#eq(252)[$ sum_(X<n<=2X) Lambda_z(n) B_w(n+2,U) ll X L^(-A). $]
The constant here can depend on $w,epsilon,B,A$. The following proof also permits a coefficient of absolute value at most one on each $k$ inside (229).

Fix $k$, write $n=k d-2$ and sum over $(X+2)/k<d<=(2X+2)/k$. An even $k$ contributes nothing. For odd $k$ require $d$ odd and impose the remaining avoidance on $k d-2$ by inclusion and exclusion at odd primes $ell<=z$ not dividing $k$. At each such prime the excluded class of $d$ is a unit. A squarefree product $r$ of these primes therefore gives one reduced class modulo $2r$.

Truncate at $J=ceil((log L)^2)$ prime factors. In absolute value the error for each $d$ is at most the next elementary symmetric sum of its divisibility indicators, by the two adjacent Bonferroni bounds. This estimate is applied before summing with the sign $mu(d)$. Put $y=X/k$. The total error for the fixed $k$ is at most
#eq(253)[#smallfrm[$ ll y (sum_(ell<=z)1/ell)^(J+1)/((J+1)!)+z^(J+1)
 ll_D y L^(-D) $]]
for every fixed $D>0$, since $y>=X^epsilon$ and $z^(J+1)=X^(o(1))$. The normalization in (248) costs only $O_B(log L)$.

For the retained terms, the moduli $2r<=2 z^J$ occur at most once each. Both endpoints of the $d$ interval are comparable to $y$. The Bombieri–Vinogradov theorem for the Möbius function [9] bounds the sum of absolute discrepancies from the reduced-class means by $O_D(y L^(-D))$.
#pagebreak()
For completeness the reduced-class means have the same saving here. If $q=2r$, $v asymp y$ then
#eq(254)[#smallfrm[$ sum_(b<=v,(b,q)=1) mu(b)=sum_(a<=v,rad(a) divides q) sum_(c<=v/a) mu(c). $]]
This follows by restoring the Euler factors at the primes dividing $q$. When $a<=sqrt(v)$ use the prime number theorem with logarithmic savings for the inner sum. The cost of the outer reciprocal sum is $O(log z)$. For $a>sqrt(v)$ use the trivial bound inside and note that
#eq(255)[#smallfrm[$ sum_(a>sqrt(v),rad(a) divides q) 1/a <=
 v^(-1/(2 log z)) product_(ell<=z) (1-ell^(-1+1/log z))^(-1). $]]
The product is bounded by a fixed power of $log z$ by Mertens' theorem. The first factor saves every power of $L$. Since $sum_(q<=2z^J) 1/ph(q) ll log(2 z^J)$, division by $ph(q)$ and summation retain arbitrary logarithmic savings.

This proves the requisite bound at each $k$. Summing with the weights in (229) loses at most $O_w(L^2)$ from $sum_(k<=X) (log k)/k$. Thus (252) follows. With $U=L^alpha$ the support restriction for (252) holds eventually for any fixed $epsilon<1$. Combining (251) and (252) proves (232) and completes Theorem 27. #fin

The two estimates at the ends have different origins. At $U_1$ the main term comes from a derivative at zero in (237). At $L^alpha$ the comparison term is negligible because a long Möbius sum remains after fixing the cofactor. The error in (251) prevents extending (232) directly to $U$ proportional to $L$.
#pagebreak()
= Absolute errors over prime multipliers

The same comparison theorem gives information at individual prime factors of the translate. In this section and its applications we assume [7, Theorems 3 and 7]. Take
#eq(256)[$ 0<alpha<1/2, quad Y=exp(L^alpha), quad D_0=exp(sqrt(L)), $]
#eq(257)[$ V(Y)=product_(2<ell<=Y)(1-1/(ell-1))
 simt SS exp(-gamma_"E")/log Y. $]
Here $D_0$ has a new meaning. For a prime $Y<q<=2X+2$ and $sigma=plus.minus 1$ put
#eq(258)[#smallfrm[$ N_sigma(q)=sum_(X<p<=2X, p+2=q d, P^-(d)>Y,mu(d)=sigma) log p. $]]
The sum is over prime $p$ with positive integral $d$. We set $P^-(1)=infinity$ and $mu(1)=1$. Thus the unit is retained in the positive sign.

*Theorem 28.* For every fixed $0<eta<1/2$ and either sign we have
#eq(259)[#smallfrm[$ sum_(Y<q<=2X+2, q " prime")
 abs(N_sigma(q)-(X V(Y))/(2q)) ll_(alpha,eta) X L^(-1/2+eta). $]]
The range extends beyond the square root. The strength lies in taking absolute values before summing over the multipliers. It gives relative information on a range of primes only when their reciprocal mass times $V(Y)$ dominates the normalized error.

For instance on $X^a<q<=X^b$ for fixed $0<a<b<1$, the reciprocal mass tends to $log(b/a)$. For $eta<1/2-alpha$ both counts have their stated leading term for all but a vanishing proportion in reciprocal prime measure. This does not assert a relative estimate on every dyadic interval of $q$.
#pagebreak()
== Isolating each multiplier

Let $g$ be either of the two multiplicative functions
#eq(260)[$ g_0(d)=mu(d)^2 bold(1)_(P^-(d)>Y), quad
 g_1(d)=mu(d) bold(1)_(P^-(d)>Y). $]
For any subset $calQ$ of the primes in (259) and coefficients $abs(xi(q))<=1$, put $R=1/log L$ and define a multiplicative function $f_t$ for $abs(t)=1$ on prime powers by
#eq(261)[#smallfrm[$ f_t(ell^a)=g(ell^a)+t R xi(ell)g(ell^(a-1)) bold(1)_(ell in calQ) quad (a>=1), $]]
where $xi$ is extended by zero. Use $f_t(1)=1$. For every integer $m$ the coefficient of $t$ in $f_t(m)$ is exactly
#eq(262)[$ R sum_(q in calQ,q divides m) xi(q) g(m/q). $]
The exponent $a-1$ in (261) is important when $q^2$ divides $m$.

At each prime power the absolute value is bounded by $1+R$. The multiplicative function with this value at all prime powers is bounded by $d_2$, satisfies [7, (1.1)] with parameter one and has prime reciprocal mass $log L+O(1)$. Apply the comparison as in (250), extract the coefficient by integration on the unit circle and divide by $R$. Decreasing the internal $eta$ absorbs $log L$. Since the $xi(q)$ can now align each difference separately, this proves
#eq(263)[#smallfrm[$ sum_(q in calQ) abs(sum_(X<p<=2X,q divides p+2) (log p) g((p+2)/q)
 -M_g(q)) ll_eta X L^(-1/2+eta), $]]
where $M_g(q)$ uses all integers $n$ in the same range, $q divides n+2$ and the weight $Lambda_z(n)$ of (248) in place of $log p$.
#pagebreak()
== Evaluating the two comparison terms

First let $Y<q<=X/D_0$ and write $y=X/q$. The comparison sums are over integers $d$ with $X<q d-2<=2X$. Uniformly in these $q$, for each fixed $A>0$ we claim
#eq(264)[#smallfrm[$ M_(g_0)(q)=y V(Y)+O_(alpha,A)(y L^(-A)), quad
 M_(g_1)(q) ll_(alpha,A) y L^(-A). $]]

For the first estimate we may drop the squarefree condition at a cost $O((log z)y/Y)$. Indeed sum over multiples of $ell^2$ up to $3y$ for primes $ell>Y$. Since $q>Y>z$ for large $X$, the conditions at the odd primes $ell<=z$ exclude the two classes zero and $2/q$ modulo $ell$ on $d$. At two they exclude one class. For $z<ell<=Y$ only zero is excluded. After the normalization in (248), the density is
#eq(265)[#smallfrm[$ product_(2<ell<=z)(1-1/(ell-1))
 product_(z<ell<=Y)(1-1/ell)=V(Y)(1+O(1/z)). $]]
The ratio differs from one by $O(1/z)$ since the individual ratios differ from one by $O(1/ell^2)$.

For any requested saving in (264), take $B$ in $z=L^B$ sufficiently large in (248) and (263). Truncate the avoidance conditions at $ceil((log L)^2)$ factors as on page 82. The sum of local excluded masses is $O(log L)$, so the factorial error saves every power of $L$. The rounding cost is at most
#eq(266)[$ exp(O(L^alpha (log L)^2))=y^(o(1)), $]
using $log y>=sqrt(L)$. This proves the first assertion of (264) with the indicated choice of $B$.
#pagebreak()
The second assertion of (264) uses the exact convolution
#eq(267)[$ g_1(d)=sum_(h c=d,P^+(h)<=Y) mu(c), $]
with $P^+(1)=1$. It follows by cancellation at each prime at most $Y$. The terms $h>sqrt(y)$ give a total error at most
#eq(268)[#smallfrm[$ ll y (log z) y^(-1/(2 log Y))
 product_(ell<=Y) (1-ell^(-1+1/log Y))^(-1). $]]
Indeed for each $h<=3y$ there are at most $3y/h$ choices of $c$. The product is at most a fixed power of $log Y$, and $log y/log Y>=L^(1/2-alpha)$. Thus (268) saves arbitrary powers of $L$.

For $h<=sqrt(y)$ use the fixed multiplier $q h$ in the argument of (252). The summation length in $c$ is $y/h>=exp(sqrt(L)/2)$. Although this need not exceed a fixed power of $X$, the argument still gives every fixed logarithmic saving. To check this, the moduli have logarithms $O_B((log L)^3)$ and hence fit inside the Bombieri–Vinogradov range for $c$. The logarithm of the length is at least $sqrt(L)/2$, so increasing the requested exponent of the logarithmic saving in that theorem suffices. The bound (255) now saves $exp(-c_0 sqrt(L)/log L)$ up to powers of $log L$ for some $c_0>0$. The error from (253) is also admissible.

Finally $sum_(P^+(h)<=Y)1/h ll log Y$ by Mertens' theorem. Summing the preceding estimates gives the second assertion of (264). This proof permits $q$ close to $X$ because the comparison sum after (263) uses the small-prime exclusions on $q d-2$ instead of any primality requirement on that integer.
#pagebreak()
== The last range, including the unit

For $X/D_0<q<=2X+2$ the sum of the reference terms in (259) is
#eq(269)[$ ll X V(Y) (log D_0)/L ll X/sqrt(L) $]
by the ordinary prime upper bound on unit intervals in $log q$. We may estimate the actual counts here by positivity. Exchange $q$ and $d$, so $d<=3D_0$. Only odd $d$ can occur. For fixed odd $d$, upper sieve the two linear forms $q$ and $d q-2$ over $q$ in the interval of length $X/d$. This gives
#eq(270)[#smallfrm[$ \#\{q " prime":X<d q-2<=2X, d q-2 " prime"\}
 ll X/(d L^2) product_(ell divides d) (ell-1)/(ell-2)
 ll X/(ph(d)L^2). $]]
Indeed one may use level $X^(1/2)$ and sifting limit $X^(1/20)$ in the dimension-two upper sieve. The two forms have distinct roots at odd primes away from $d$ and one root at primes of $d$. The period errors cost $X^(1/2+o(1))$, while $d<=3D_0=X^(o(1))$. For the second inequality use the convergent product of $(ell-1)^2/(ell(ell-2))$ over odd primes.

Multiplying by $O(L)$ for the prime logarithm and using $sum_(d<=3D_0) 1/ph(d) ll log(3D_0)$ gives a total $O(X/sqrt(L))$. This includes $d=1$.

On the earlier range write the sign indicator as $(g_0+sigma g_1)/2$. Use (263) for each of the two functions and (264), with $A$ sufficiently large to absorb the reciprocal prime sum. Together with (269)–(270) this proves (259). #fin

The argument on this last range is an upper estimate throughout. An error acceptable in (259) can cover the entire contribution from the unit.
#pagebreak()
= A single interval of very large prime multipliers

We narrow the interval of $q$ in Theorem 28 to a factor of two. The error in (259) could cover the entire main term in this range. We use the earlier stage of the comparison in [7], before the contribution from integers with too few marked factors was estimated. The result below is conditional on [7, Theorem 36], including its uniformity in the start of the bands.

Let $u>=3$ be a fixed integer. In this section the new parameters are
#eq(271)[#smallfrm[$ L^A<=D<=exp(L^(1/3)), quad Q=X/D, quad Y=D^(1/u), quad
 Q<q<=2Q, $]]
where $q$ is prime and $A$ will be sufficiently large in terms of $u$. Use the definition in (258) with this $Y$. Thus the primes counted have the form
#eq(272)[$ p=q d-2, quad D/2<d<=3D, quad P^-(d)>Y. $]
Every such $d$ has at most $u$ prime factors, counting multiplicity, for sufficiently large $X$.

For $t>=1$ define continuous functions $b_+(t), b_-(t)$ by
#eq(273)[#smallfrm[$ b_+(t)=b_-(t)=1 quad (1<=t<=2), quad
 b_(plus.minus)(t)=1 plus.minus integral_1^(t-1) b_(plus.minus)(v)/v dif v quad (t>2). $]]
Here the subscript signs specify the signs of the integral. These are $t omega(t)$ and $rho(t-1)$ in the usual notation for the Buchstab and Dickman functions. In particular
#eq(274)[$ b_+(t) simt exp(-gamma_"E")t, quad 0<=b_-(t)<=1. $]
Only the elementary delay equations, the limit of the Buchstab function and boundedness of the Dickman function are needed.
#pagebreak()
*Theorem 29.* Assume the comparison in [7, Theorem 36]. There are absolute constants $C,J$ such that for each fixed integer $u>=3$ and sufficiently large $A=A(u)$, uniformly in (271),
#eq(275)[#smallfrm[$ sum_(Q<q<=2Q, q " prime")
 abs(N_sigma(q)-(SS X)/(2 q log D) (b_+(u)-sigma b_-(u)))
 <= (C(1+log u)^J+o_u(1)) X/(L log D). $]]
One can take the same $A$ for both signs. In this formula the prime logarithm remains in $N_sigma$. The constants $C,J$ are independent of $u$, which is essential when using (274).

*Corollary 30.* Under the same hypothesis, given any fixed $0<epsilon<1$, one can choose fixed $u,A$ so that, for every sufficiently large $X$ and each $D$ in (271), at least a proportion $1-epsilon$ of the primes in $(Q,2Q]$ satisfy both estimates
#eq(276)[#smallfrm[$ abs(N_sigma(q)-(SS exp(-gamma_"E") X)/(2 q log Y))
 <=epsilon (SS exp(-gamma_"E") X)/(2 q log Y), quad sigma=plus.minus 1. $]]
In particular one may take $D=L^A$ with fixed $A$. In ordinary counts both orientations of the Möbius sign then occur with order of magnitude $D/(L log Y)$ for these primes $q$.

*Proof of the corollary.* The prime number theorem gives $\#\{q\} simt Q/L$ and $sum_q 1/q simt (log 2)/L$ in this interval. By (274) the replacement of the coefficient in (275) has relative cost tending to zero as $u$ tends to infinity. The mean relative error from (275) is $O((1+log u)^J/u)+o_u(1)$. Choose $u$ first and apply Markov's inequality to the sum of the two relative errors. Then take $A$ large enough and $X$ sufficiently large. #fin
#pagebreak()
== Marking the cofactor before estimating the exceptions

Use [7, Theorem 36] with $c=2$, $vartheta=2/5$, $kappa=1/30$, shift two and requested saving $L^(-6)$. Write $K,B,C_0$ for its constants, increasing $C_0$ if necessary. We take $z=L^B$ in (248), increasing $B$ if required by the theorem. All these choices are fixed before choosing $u$. The comparison we use is
#eq(277)[#smallfrm[$ sum_h abs(sum_(a in calA_T, X<a h-2<=2X) xi(a)
 (Lambda(a h-2)-Lambda_z(a h-2))) ll X L^(-6). $]]
Here $T$ is a set of $K$ bands from one grid and $calA_T$ consists of products of one prime from each chosen band. The coefficient $xi(a)$ is a product of arbitrary coefficients of modulus at most one on the selected primes. The comparison is uniform over the grids specified next.

Use four grids indexed by $j=0,1,2,3$. The bands of logarithms in grid $j$ are
#eq(278)[#smallfrm[$ (w,2w], quad w=2^j C_0 (log L) 16^i, quad i>=0, quad 2w<=L^(2/5). $]]
These starts are allowed in [7, Theorem 36] for large $X$. The bands of all four grids are disjoint, and consecutive bands of the union meet at their endpoints without overlap. Take $A/u$ so large that $Y>L^(8 C_0+B)$. The union covers the prime factors in $(Y,3D]$ on the logarithmic scale. The number of bands meeting that interval is $O(1+log u)$, since the ratio of the largest logarithm to the smallest is at most $2u$.

Call $d$ marked if at least one of the four grids has at least $K$ occupied bands, where a band is occupied if it contains the logarithm of a prime divisor of $d$. Use the first qualifying grid and its first $K$ occupied bands.
#pagebreak()
Write $d=a b$ with one prime from each selected band in $a$. Let $m_i(b)$ count the distinct prime divisors of $b$ in band $i$. In the chosen grid give this representation weight
#eq(279)[#smallfrm[$ product_(i in T) 1/(1+m_i(b)) dot
 product_(j<max T,j in.not T) bold(1)_(m_j(b)=0). $]]
Require also that every earlier grid has fewer than $K$ occupied bands on $b$. This last test is possible on $b$ because no prime of $a$ belongs to any earlier grid. On squarefree $d$ the sum of the weights over representations in the selected bands is exactly one. A band with $r$ possible choices contributes $r$ terms with weight $1/r$. This is the counting identity of [7, Lemma 14] with the additional selection among disjoint grids.

We apply (277) with $h=q b$. There is at most one prime $q$ in the prescribed interval dividing $h<=2X+2$, since $Q^2>2X+2$. Thus $h$ determines $q$ and $b$. To sum absolute errors over $q$, take a coefficient of modulus one at each $q$ aligning its error, and put it in the coefficient on $h$ along with (279), the earlier-grid condition and $g_i(b)$ from (260). For the $a$ coefficient use the product of the values of $g_i$ at its prime factors. On squarefree $d$ the two multiplicative factors give exactly $g_i(d)$.

If a prime is repeated across $a,b$, the product may differ from $g_i(d)$. Such a prime exceeds $Y$ whenever the weight is nonzero. The number of possible $d<=3D$ divisible by any such square is $O(D/Y)$. Each representation of nonzero weight has at most $u$ prime factors on $d$, hence bounded multiplicity for fixed $u$. Summing even with a cost $O(L)$ over each of $O(Q)$ possible $q$ gives $O_u(X L/Y)$, negligible here by the choice of $A$.
#pagebreak()
There are $O((1+log u)^K)$ band selections. The prime powers of exponent at least two in $Lambda$ cost $O(sqrt(X)L^2)$ since a given integer $q d$ determines $q$ uniquely here. It follows from (277) for each of $g_0,g_1$ that the total absolute error on marked cofactors is
#eq(280)[$ o_u(X/(L log D)). $]
The same holds for their signed combinations in (258).

== Bounding the unmarked part on its own scale

An unmarked $d$ has prime factors in at most $J=4(K-1)$ bands. To bound its count we select up to $J$ of the available bands, at a cost $O((1+log u)^J)$, and allow only primes in the selected bands. For each selection the count of such integers between $D/2$ and $3D$ is $O(D/log D)$ with an absolute implied constant depending on $J$.

Indeed apply the dimension-one upper sieve to ordinary integers, excluding every prime through $D^(1/10)$ outside the selected bands at level $D^(1/2)$. Each band permits a bounded reciprocal prime mass by Mertens' theorem, so the omissions have cost $O_J(1)$. The sieve remainder is $O(D^(1/2+o(1)))$. This gives
#eq(281)[#smallfrm[$ \#\{D/2<d<=3D:P^-(d)>Y, d " unmarked"\}
 ll (1+log u)^J D/log D. $]]
In particular the loss is measured relative to the length of the short cofactor range. Estimating all unmarked integers up to $X$ would lose the saving in (281) when summing over one interval of large primes.

For fixed such $d$ the number of primes $q$ for which $q d-2$ is prime is $O(Q/L^2)$ by the two linear forms upper sieve as in (270). The missing local factors at primes of $d$ cost $O(1)$ since $d$ has at most $u$ prime factors, all above $Y$, and $X$ is sufficiently large in terms of $u$.
#pagebreak()
For the comparison weight we need the sum of $Lambda_z(q d-2)$ over prime $q$ in the interval. Sift $q$ through $X^(1/20)$ and $q d-2$ through $z$. The dimension-two upper sieve at level $X^(1/2)$ gives an upper bound $O(Q/(L log z))$ before multiplication by the normalization. To see the dimension bound, there are two excluded residues at odd primes through $z$, except at primes dividing $d$, and one at larger sifting primes. There is one at two. This also gives the required main product. The remainder is $O(X^(1/2+o(1)))$ and $Q=X^(1-o(1))$.

Both weights therefore cost $O(Q/L)$ per unmarked $d$. Together with (280) and (281), this shows
#eq(282)[#smallfrm[$ sum_q abs(N_sigma(q)-1/2 (M_(g_0)(q)+sigma M_(g_1)(q)))
 ll (1+log u)^J X/(L log D). $]]
The implied constant is independent of $u$ for sufficiently large $X$ in terms of $u$. The sums $M$ are as on page 85, now with the parameters (271).

== The rough cofactor model

It remains to evaluate the two model sums. We need an accuracy of $O(D/log D)$ with an absolute constant, rather than $O_u(D/log D)$, since the principal size is of order $u D/log D$. We may increase $A$ in terms of $u$. In particular this makes $z$ a sufficiently small power of the least possible factor $Y$.

For $q$ fixed let $I_q=((X+2)/q,(2X+2)/q]$ and $y=X/q$. On the squarefree integers $d$ in $I_q$ with all factors greater than $Y$, split the count by the number $j$ of prime factors. We have $1<=j<=u$. We first evaluate the unrestricted count at each rank and then restore the small-prime conditions on $q d-2$.
#pagebreak()
== Rank densities in the comparison

Let $b_1(t)=1$ for $t>=1$. For $j>=2$ put
#eq(283)[#smallfrm[$ b_j(t)=1/(j!) integral_(v_1+ dots +v_j=1, v_i>=1/t)
 (dif v_1 dots dif v_(j-1))/(v_1 dots v_j), $]]
where the last variable is determined by the sum and an empty region has integral zero. The count at rank $j$ in $I_q$ before the small-prime sieve is
#eq(284)[$ (b_j(u)+o_u(1)) y/(log D). $]

To prove this, use ordered prime factors and divide by $j!$. Repetitions cost $O_u(D/Y)$ by the square estimate. Fix the first $j-1$ primes of product $b$. The final prime must lie in $I_q/b$ above $Y$. For $b< (X+2)/(q Y)$ the ordinary prime number theorem supplies a factor
#eq(285)[$ (1+o_u(1)) y/(b log(y/b)) $]
uniformly, since $y/b$ is at least a fixed multiple of $Y$. The remaining nonempty boundary has $b$ between constant multiples of $D/Y$. Its contribution is $o_u(D/log D)$ for $j>=2$. In fact, after fixing all but one of the factors in $b$, its last factor lies above $Y$ in a range of bounded ratio with reciprocal prime mass $O(1/log Y)$. All other reciprocal masses are $O_u(1)$. Use the ordinary prime upper bound on the final factor outside $b$. Rank one needs only the prime number theorem.

With $v_i=log p_i/log D$, Mertens' theorem on each fixed subinterval gives the measure $dif v_i/v_i$ for reciprocal prime sums. The lower cutoff is $1/u$. The factor $log D/log(y/b)$ converges to $1/v_j$ away from the boundary, uniformly in $q$. Approximating by boxes, with a bounded integrand and boundary of measure zero, now gives (283)–(284).
#pagebreak()
In (283) change variables to $s_i=t v_i$. The numerator acquires the factor $t$ after including the denominators. Replace it by $sum_i s_i$ and use symmetry of the simplex measure. This gives
#eq(286)[#smallfrm[$ b_j(t)=1/((j-1)!) integral_(s_1+ dots +s_(j-1)<=t-1,s_i>=1)
 (dif s_1 dots dif s_(j-1))/(s_1 dots s_(j-1)). $]]
Grouping by the sum of these $j-1$ variables gives, for $t>2$,
#eq(287)[$ b_j(t)=integral_1^(t-1) b_(j-1)(v)/v dif v $]
where the functions vanish below their allowed ranks. Hence $sum_j b_j(t)=b_+(t)$ and $sum_j(-1)^j b_j(t)=-b_-(t)$ by (273). Formula (274) follows from the classical Buchstab and Dickman properties [10].

== Sifting the translate uniformly in the multiplier

For fixed $b$ as above, an odd squarefree modulus $r$ composed of primes through $z$ selects one reduced class of the last prime by the condition $r divides q d-2$. Indeed both $q$ and every factor of $b$ exceed $z$. There is no test at two, since $q d-2$ is odd.

Apply the upper and lower linear sieves with local densities $1/(ell-1)$ at odd primes through $z$, using level $Y^(1/4)$. The sum of absolute prime progression errors through the level is
#eq(288)[$ ll_(u,H) y/(b (log D)^H) $]
for every fixed $H$ by the maximal Bombieri–Vinogradov theorem. Even for an interval cut by $Y$, its upper endpoint is at least $Y$ whenever it contributes. The error is measured against the size of the upper endpoint, bounded by $3 y/b$, and the modulus level fits with room. Summing (288) over the fixed lists costs a bounded reciprocal factor in terms of $u$.
#pagebreak()
The ratio of the logarithm of the level to the logarithm of the sifting limit is
#eq(289)[$ (log Y)/(4 log z)>=(A)/(4u B). $]
Choose $A$ large enough in terms of $u,B$ that both linear sieve functions differ from one by at most $u^(-2)$ throughout this range. They tend to one as the ratio tends to infinity. The remaining sieve errors tend to zero for fixed $u$. Repeated factors in the ordered sums still cost $O_u((log z) D/Y)$ with normalization. Multiplying the local density by the model normalization gives
#eq(290)[#smallfrm[$ product_(ell<=z)(1-1/ell)^(-1)
 product_(2<ell<=z)(1-1/(ell-1))=SS+o(1). $]]

Apply these estimates to the nonnegative count of each rank, then combine using (287). Since $b_+(u) ll u$, uniformly in $q$ we obtain
#eq(291)[#smallfrm[$ M_(g_0)(q)= (SS y)/(log D)
 (b_+(u)+O(1/u)+o_u(1)), $]]
#eq(292)[#smallfrm[$ M_(g_1)(q)= (SS y)/(log D)
 (-b_-(u)+O(1/u)+o_u(1)). $]]
The constants on $1/u$ are absolute. For (292) the error is bounded by the sum of the absolute errors from the ranks, including both signs. Summing with $sum_q 1/q ll 1/L$ and using (282) proves Theorem 29. #fin

In particular on every interval of large prime multipliers in (271), the method gives many examples of both parities at the same multiplier when the permitted rank is a sufficiently large constant. The numerical value of that constant has not been optimized. It depends on the number of marked bands required in (277).
#pagebreak()
== Reducing the exceptional set for the lower bounds

For a lower bound one can do better than the exceptional proportion in Corollary 30. The unmarked prime values need not be bounded from above. It is enough to bound their counterparts in the comparison separately at each $q$.

*Theorem 31.* Assume [7, Theorem 36]. Given fixed $H>0$ and $0<epsilon<1$, there are fixed $u,A$ so that for every sufficiently large $X$ and each $D$ as in (271), all but $O_(H,epsilon)(Q L^(-H))$ primes $q$ in $(Q,2Q]$ satisfy, for both signs,
#eq(293)[$ N_sigma(q)>=(1-epsilon) (SS exp(-gamma_"E") X)/(2q log Y). $]
The same lower bound holds when counting only the marked $d$ for the grids chosen in the proof. No corresponding upper bound with this exceptional set is asserted for the unrestricted $d$.

*Proof.* Choose the saving in (277) to be $H+6$ instead of six. All band constants, including $K$ and $J=4(K-1)$, then depend on $H$. For the first step retain $u$ fixed but arbitrary and take $A$ sufficiently large in terms of $u,H$. In particular take $Y>=L^(H+10)$ and $z<D^(1/10)$. The proof on page 92 gives, writing a superscript $*$ for marked cofactors only,
#eq(294)[#smallfrm[$ sum_q abs(N_sigma^*(q)-(M_(g_0)^*(q)+sigma M_(g_1)^*(q))/2)
 ll_(u,H) X L^(-H-5). $]]
There are boundedly many choices of the occupied bands for fixed $u,H$. The prime power and repeated-factor errors are absorbed by the above choices. In this step $q$ ranges over the same primes as in (271).
#pagebreak()
For fixed $q$ the unmarked part of either comparison sum in absolute value is at most
#eq(295)[$ ll_H (1+log u)^J D/(log D). $]
Indeed for each selection of up to $J$ bands as on page 93, impose on $d$ the avoidance of primes up to $D^(1/10)$ outside the selection. Also impose the avoidance of primes through $z$ on $q d-2$. For odd primes in both tests the two roots are distinct, since $q$ is larger than the sifting primes. There is a single root at two. Apply the dimension-two upper sieve to $d$ at level $D^(1/2)$. The selected bands cost a bounded factor depending only on $J$. Before normalization we get
#eq(296)[$ ll_H D/((log D) log z) $]
for one selection by Mertens' theorem. The residue errors are $O(D^(1/2+o(1)))$. Multiplication by $O(log z)$ and summation over the selections gives (295).

Now (291)–(292) apply at each $q$. The ratio of (295) to the leading term of either sign is $O_H((1+log u)^J/u)$, since $X/q asymp D$. For the given $H$ choose $u$ large enough that, by (274), the marked model for each sign exceeds the reference of (293) with $1-epsilon/2$ in place of $1-epsilon$. Then fix $A$ satisfying all of the preceding conditions. No constant used to choose $u$ depends on this final $A$.

By (294) the number of exceptions in either sign is at most
#eq(297)[$ ll_(u,H,epsilon) X L^(-H-5) (log Y)/D ll Q L^(-H). $]
This proves (293), first on the marked cofactors and then by nonnegativity on the full set. #fin
#pagebreak()
== Returning to the count of prime pairs

For the same parameters define the positive, explicitly sifted comparison
#eq(298)[#smallfrm[$ C_sigma(q)=1/2 (M_(g_0)^*(q)+sigma M_(g_1)^*(q)), quad
 R_sigma(q)=N_sigma^*(q)/C_sigma(q). $]]
The proof of Theorem 31 gives $C_sigma(q) gg D/log Y$ at every prime in the interval, after fixing the parameters as there. By (294),
#eq(299)[$ sum_q abs(R_sigma(q)-1) ll_(u,H) Q L^(-H-4). $]
This permits weighting even an unknown subset of primes with almost no loss in absolute count.

For instance use $T_P(Q)$ of (35) and the prime indicator $P$. The product of the two measured ratios obeys
#eq(300)[#smallfrm[$ sum_q P(q+2) R_+(q) R_-(q)=T_P(Q)+O_(u,H)(Q L^(-H-2)). $]]
Indeed each numerator is bounded by $O(D L)$ simply by counting all possible $d$. Thus each ratio is $O(L log Y)$, and expanding the difference of the product from one proves the estimate by (299). A lower bound exceeding $Q L^(-H-1)$ on arbitrarily large such intervals would suffice.

There is an exact limitation. For every fixed $q$ the admissible $d$ in this construction exceed $Y$ once $X$ is large. The relation $q d-2$ at $d=1$ never enters (294). Using the reverse orientation $q-2$ in place of $q+2$ in (300) would put this missing multiplier at precisely the desired shift. Its prime indicator is still required. The argument supplies both parities around almost every prime multiplier, without selecting any primes at the unit multiplier.
#pagebreak()
= A necessary negative contribution on a single scale

We return to Theorem 27. Here the input from [7] is only Theorems 3 and 7 used in (232). Fix $0<alpha<1/2$. Set
#eq(301)[#smallfrm[$ U_j=2^(-j) (3L)/5, quad
 J=max\{j>=0:U_j>=L^alpha\}, quad w(t)=w_0(t)-w_0(2t). $]]
Thus $w>=0$ is supported in $[1/2,5/4]$ on the positive axis. Write $l=log L$. We have $J=(1-alpha)l/log 2+O(1)$.

At each scale use the following restrictions on $m=p+2$. Require $m$ to be squarefree,
#eq(302)[$ P^-(m)>exp(U_j/l^3), quad
 \#\{ell " prime":ell divides m, ell<=exp(5U_j/4)\}<=R, $]
where $R=ceil(5 log l)$. Let $S_j$ denote the expression (230) with this $w$, parameter $U_j$ and the additional restrictions. In a surviving summand $k$ is a product of at most $R$ distinct primes and satisfies
#eq(303)[$ exp(U_j/2)<=k<=exp(5U_j/4)<=X^(3/4). $]
The complementary factor $d=(p+2)/k$ is at least $X^(1/4)$.

*Theorem 32.* With the stated comparison hypothesis, uniformly as $X$ tends to infinity,
#eq(304)[$ T^*=SS+sum_(0<=j<J) S_j+O_alpha(l^(-2)). $]
In particular if the prime pairs are finite, then at every sufficiently large scale at least one of these sums satisfies
#eq(305)[$ S_j<=-(SS-o(1))/J. $]
All factors in the signed sum in (305) are divisors of the actual shifted integer.
#pagebreak()
*Proof.* Before imposing the restrictions there is an exact telescoping identity
#eq(306)[$ sum_(0<=j<J) E_w(U_j)=E_(w_0)(U_0)-E_(w_0)(U_J). $]
The first term is given by (231). For the second use (251)–(252) with $L^alpha<=U_J<2L^alpha$ and $0<eta<1/2-alpha$. This term saves a fixed logarithmic power. Summing (234) at $delta=l^(-3)$ costs $O(l^(-2))$ in total.

At a remaining nonsquarefree input some prime exceeding $exp(L^alpha/l^3)$ has its square dividing $m$. Their number is $O(X exp(-L^alpha/l^3))$ by summing over possible squares. The trivial bound $abs(B_w(m,U_j)) ll L d_2(m)$ and Cauchy's inequality with $sum_(m<=3X) d_2(m)^2 ll X L^3$ show that the total contribution saves every power of $L$, even after summing the scales and restoring $log p$.

It remains to justify the rank cutoff without taking absolute values on the individual divisors. In (241) multiply $abs(f_s(m))$ by
#eq(307)[$ exp(\#\{ell " prime":ell divides m, ell<=exp(5U/4)\}). $]
This is a nonnegative multiplicative majorant bounded by a fixed divisor function by (242). The added prime harmonic mass is at most
#eq(308)[$ (ee-1) sum_(ell<=exp(5U/4)) abs(f_s(ell))/ell ll log(2V), $]
by (243), splitting the range at $t_ell=1/V$ as on page 79. Thus (246) again gives $O(V^C/U)$ with a new absolute $C$. The inverse integral costs a constant depending on $w$. Above rank $R$ this saves $exp(-R)<=l^(-5)$ per scale. This proves (304), and averaging gives (305). #fin
#pagebreak()
== The remaining signed estimate

For example a sufficient estimate on arbitrarily large scales, for some $epsilon>0$, is
#eq(309)[$ min_(0<=j<J) S_j >= -(SS-epsilon)/J. $]
A less restrictive version is to bound the sum of the negative parts by $SS-epsilon$. Either estimate gives $T^*>=epsilon-o(1)$ by (304). Higher prime powers contribute $o(1)$ and a prime pair has weight $(1+o(1)) L^2/X$. These tests seek a positive proportion on a sequence. For the original goal, the margin $epsilon$ can also be replaced by $1/l$, because of the error in (304).

In these sums a prime factor $k$ carries a contribution of just one sign determined by the parity of $d$. For a composite $k$ the same holds, but a fixed $m$ can have many such $k$. Retaining the sum at a fixed $m$ was essential in (234) and (307). The restriction in (302) is on the entire list of its primes up to the indicated bound.

There is a specific distinction from the prime-multiplier estimate (259). In (259) the restriction to a prime $q$ is compensated by taking a sum of absolute errors over all the possible primes. In (303) even a prime $k$ can carry the extra weight $log k$ of order $L$. Multiplying the error of (259) by $L$ would already exceed the desired scale after division by $X$. Moreover the roughness in (302) varies with the scale. None of (259), (275) or (293) provides (309).

The matrix and cofactor comparisons therefore retain separate tests. Equation (205) uses three moments on a common set of rows. Equation (304) isolates a signed contribution over prime translates. Both keep the displacement equal to two throughout.
#pagebreak()
== Checks on the cofactor decomposition

At all 8,192 integers $m$ from one through 8,192, direct divisor enumeration checked the following identities.

- The full sum in (229) with no cutoff gives $Lambda(m)$. The convolution (267) holds with the toy cutoff five.
- The value of (240) at $s=(1-3i)/4$ agrees with the product of the prime power factors (242) to within $10^(-11)$.
- The coefficient in (262), before the common factor $R$, agrees with direct linear coefficient extraction for both functions in (260). We used $Y=5$ and signs determined by the residue modulo four. There were 391 inputs divisible by the square of a test prime above five.
- The telescoping in (306) holds to within $10^(-10)$ for four steps starting at seven. We used a piecewise linear cutoff in this last algebraic check. Smoothness is needed in (241) for the decay estimate in the proof.

For (279) we also enumerated the $3^12$ patterns obtained by giving each of twelve bands zero, one or two distinct prime factors. Use four interlaced grids, each of three bands, and require two occupied bands on one grid. There are 529,040 marked patterns, of which 501,600 qualify in more than one grid. Summing over choices in the first qualifying grid gives exactly one on every marked pattern and zero on every other pattern. Omitting the choice of the first grid would cause multiple counting.

These finite checks do not certify the input comparison (277) or the estimates at the chosen asymptotic levels. In particular the number of bands required by [7] is not set to two in the proof of Theorem 29.
#pagebreak()
= Cancellation before separation into scales

We take a different order of summation in (229). A weight constant near the unit gives a comparison with no factor $log k$. It also permits a simultaneous estimate for every possible list of small prime factors of the translate. The argument below does not use [7].

Let $0<theta<1/4$. Choose fixed numbers
#eq(310)[$ theta<beta<rho<1/2-theta. $]
For example take $rho=1/4$ and $beta=(theta+1/4)/2$. Fix a smooth function $h$ on the nonnegative axis between zero and one, equal to one on $[0,beta]$ and zero on $[rho,infinity)$. Write $L=log X$ and
#eq(311)[$ C(m)=sum_(d divides m) mu(d) h((log d)/L). $]
The value at a prime above $X$ is one. Throughout this section $p$ runs over primes in $(X,2X]$ and $m=p+2$. Use the signed mass
#eq(312)[$ calM(F)=L/X sum_p (log p) C(m) F(m). $]
For $y=X^(1/u)$ let $r_y(m)$ be the product of the distinct prime divisors of $m$ through $y$, with empty product one.

*Theorem 33.* For every $A>0$, uniformly for $u$ sufficiently large and $u<=sqrt(L)$,
#eq(313)[#smallfrm[$ sum_r abs(calM(bold(1)_(r_y=r))) ll_(A,h,theta)
 L^(-A)+exp(-theta u (log u+log log u)+O_(h,theta)(u)). $]]
Here the sum includes $r=1$. In particular the same bound holds on applying $calM$ to any function of the list with modulus at most one. This follows by grouping by $r$. Conversely coefficients matching the signs of the masses attain the left side.
#pagebreak()
== A comparison on genuine composite partners

Write the actual pair count with one logarithmic weight as
#eq(314)[$ T_1=L/X sum_(p,p+2 " prime") log p. $]
It is comparable to $L^2 T_P(X)/X$ with relative factor $1+O(1/L)$. Define
#eq(315)[#smallfrm[$ B_u=L/X sum_(p,m=p+2 " composite", P^-(m)>y) (log p) C(m). $]]
The conditions in the sum concern $m=p+2$. By the empty-list term of (313),
#eq(316)[#smallfrm[$ abs(B_u+T_1) ll_(A,h,theta)
 L^(-A)+exp(-theta u (log u+log log u)+O_(h,theta)(u)). $]]
All nonempty lists in (313) consist exclusively of rows with a composite partner.

In terms of the original cofactor variable the weight on each composite is
#eq(317)[$ C(m)=sum_(k d=m) mu(d) h((log(m/k))/L). $]
Only $k>=m X^(-rho)$ occur. Equivalently, since $sum_(d divides m) mu(d)=0$ for $m>1$, one may take minus the sum with $1-h$ in place of $h$. This second representation uses only $k<m X^(-beta)$. The equality is pointwise and precedes any estimate of a sum over $p$.

The role of the plateau of $h$ will be visible in the next calculation. The ordinary prime progression main term vanishes by the Möbius sum at zero. It also vanishes on prescribing a small divisor, because every translation of the profile induced by a divisor of that prescription still starts on the plateau. This would fail for a cutoff changing inside the prescribed range.
#pagebreak()
== Prescribed divisibilities

For every fixed $K>=1$ and $A>0$ one has
#eq(318)[#smallfrm[$ sum_(b<=X^theta, b " squarefree") K^(omega(b))
 abs(calM(bold(1)_(b divides m))) ll_(K,A,h,theta) L^(-A). $]]
All even divisors can be ignored. Open (311). For the odd squarefree pair $b,d$ the modulus is $q=lcm(b,d)<=X^(theta+rho)$ and the residue of $p$ is $-2$. The total coefficient in absolute value at this modulus, allowing the weight in (318), is at most $(1+2K)^(omega(q))$. Each prime belongs to the second divisor alone, the first alone or both. Thus the progression errors are admissible by Bombieri–Vinogradov, since $theta+rho<1/2$.

In detail let $E(q)$ be the absolute error for the logarithmically weighted prime count in that progression on the dyad, with main term $X/ph(q)$. Use $E(q) ll X L^2/q$ and Cauchy's inequality. For a fixed $R>=1$ and $Q=X^(theta+rho)$ this gives
#eq(319)[#smallfrm[$ (sum_(q<=Q,q " odd") R^(omega(q)) E(q))^2
 ll X L^2 (sum_(q<=Q) R^(2 omega(q))/q)
 sum_(q<=Q,q " odd") E(q). $]]
The reciprocal sum is bounded by a fixed power of $L$ by the Euler product bound. The last sum saves any prescribed logarithmic power, enough also for the normalization in (312).

For the main term split $d=c e$ with $c$ dividing $b$ and $e$ coprime to $2b$. Before the factor $L$ in (312), its value for a fixed odd squarefree $b$ is
#eq(320)[#smallfrm[$ 1/ph(b) sum_(c divides b) mu(c)
 sum_((e,2b)=1) mu(e)/ph(e) h((log c+log e)/L). $]]
#pagebreak()
== Uniformity in the prescribed divisor

For each fixed $c_0>0$ and $H>0$ we have
#eq(321)[#smallfrm[$ sum_(e<=v,(e,2b)=1) mu(e)/ph(e) ll_(c_0,H) L^(-H)
 quad (X^(c_0)<=v<=X, b<=X^theta). $]]
To see this, restore the omitted Euler factors in (237). This convolves the coefficients of (237) with nonnegative weights $a_b(j)$ having series
#eq(322)[#smallfrm[$ sum_j a_b(j) j^(-s)
 =product_(ell divides b,ell>2) (1-ell^(-s)/(ell-1))^(-1). $]]
For $j<=sqrt(v)$ apply (239) with an increased saving. The sum of all the weights is at most a fixed power of $L$.

For the tail take $tau=1/log L$. At $s=-tau$ the product in (322) is also bounded by a fixed power of $L$, uniformly in $b$. Indeed up to $L^2$ the factor $ell^tau$ is bounded by $exp(2)$, and the finitely many small primes have denominators bounded away from zero for large $X$. For larger primes the sum of $ell^tau/(ell-1)$ over divisors of $b$ is $O(1)$ since there are $O(L)$ of them and each costs $O(L^(-2+2tau))$. Hence
#eq(323)[$ sum_(j>sqrt(v)) a_b(j) ll v^(-tau/2) L^C $]
for an absolute $C$. Even a trivial reciprocal totient sum costs only a further logarithm. This proves (321).

In (320) the derivative of the cutoff as a function of $e$ is supported above $X^(beta-theta)$. Partial summation with (321) therefore gives $O_H(L^(-H))$ for the inner sum, uniformly in $c$. Summing $K^(omega(b)) d_2(b)/ph(b)$ over squarefree $b$ costs only logarithmic powers. This proves (318). #fin
#pagebreak()
== A bound on multiples of a specified product

To pass from (318) to all lists, the absolute mass beyond the product cutoff must be controlled. For this purpose we adapt the Fourier argument of [11, pp. 171–173] to a single genuine prime. We require an estimate retaining the individual factors of the specified product.

Choose a smooth compactly supported extension of $h$ to the real line, with the Fourier convention of page 79. For $v$ real put
#eq(324)[#smallfrm[$ F_v(m)=product_(ell divides m) (1-ell^(i v/L)), quad
 C(m)=integral_RRb hat(h)(v) F_v(m) dif v. $]]
Here and below $ell$ denotes a prime. For $V=1+abs(v)$ write
#eq(325)[$ a_v(ell)=abs(1-ell^(i v/L))<=min(2,V log ell/L). $]
In particular
#eq(326)[$ sum_(ell<=3X) a_v(ell)/ell ll 1+log V $]
by splitting at $exp(L/V)$, as in (244).

Fix $K>=1$. For odd squarefree $b<=X^theta$ we claim the bound
#eq(327)[#smallfrm[$ L/X sum_(p,b divides m) (log p) K^(omega(m)) abs(F_v(m))
 ll_K V^C C^(omega(b))/b product_(ell divides b) a_v(ell). $]]
The constant $C$ may depend on $K$. All occurrences of $b$ in the implied bound are displayed.

Write $m=b r$ and take the factors at primes dividing $b$ outside. The remaining weight on $r$ is multiplicative with value one at every power of a prime of $b$, and $K a_v(ell)$ at every positive power of any other prime. This prescription handles a repeated prime of $b$ in $r$. The weight is bounded by a fixed divisor function, uniformly in $b,v$.
#pagebreak()
Apply the Nair–Tenenbaum estimate [8, Theorem 1] to the forms $r,b r-2$, majorizing primality of the latter by avoidance through $(X/b)^(1/10)$. The forms are distinct and primitive for odd $b$. The product polynomial $b r^2-2r$ has discriminant four, independent of $b$, and has no fixed prime divisor. The height is $O(b)$ and the scale of summation is comparable to $X/b$, which exceeds any fixed multiple of $b^2$ for large $X$. One may enlarge to a bounded number of dyads. These facts make the fixed growth and height conditions uniform.

The local product saves two logarithms except that for primes of $b$ and at two the number of excluded classes is one. The loss is at most $C^(omega(b))$ times an absolute constant. The reciprocal mass for the avoidance weight is bounded. For the factor at $r$ the prime reciprocal sum is at most a constant depending on $K$ times $1+log V$, plus $sum_(ell divides b) 1/ell$ by (326). Higher prime powers cost a bounded factor. Thus the count with the remaining weight is at most
#eq(328)[$ ll_K X/(b L^2) C^(omega(b)) V^C. $]
Restoring the removed factors, the logarithm of the prime and the normalization proves (327). #fin

For example $b=1$ and Fourier inversion imply
#eq(329)[$ L/X sum_p (log p) K^(omega(m)) abs(C(m)) ll_(K,h) 1. $]
This uniform estimate uses the vanishing factors in (325). Summing the individual divisors of (311) in absolute value before taking the product would lose it.
#pagebreak()
== From divisibility to exact lists

Let $G$ be any function of squarefree products of primes through $y$, with $abs(G)<=1$. Write
#eq(330)[#smallfrm[$ c_b=sum_(a divides b) mu(b/a) G(a), quad
 G(r_y)=sum_(b divides r_y) c_b, quad abs(c_b)<=2^(omega(b)). $]]
Truncation at $b<=X^theta$ gives a sum controlled by (318). The remaining absolute error on a row is at most
#eq(331)[$ 3^(omega(m)) bold(1)_(r_y(m)>X^theta). $]
In the exceptional case there is a divisor $b$ of $r_y(m)$ with
#eq(332)[$ X^theta/y < b <= X^theta. $]
Indeed multiply its primes until the first crossing of $X^theta$ and omit the last prime. No condition on their order is required.

Use (324) and (327) with $K=3$ on this last range. At frequency $v$ the normalized error before multiplication by $abs(hat(h)(v))$ is at most
#eq(333)[#smallfrm[$ ll V^C sum_(X^theta/y<b<=X^theta,P^+(b)<=y)
 (mu(b)^2 C^(omega(b)))/b product_(ell divides b) a_v(ell). $]]
For $lambda=log u+log log u$ set $s=lambda/log y$. Multiplying the summands by $(b y/X^theta)^s>=1$ and extending the sum to all squarefree products gives the bound
#eq(334)[#smallfrm[$ ll V^C exp(-(theta u-1)lambda)
 product_(ell<=y) (1+C ell^s a_v(ell)/ell). $]]
In estimating this product the $v$ dependence needs to remain polynomial for the Fourier integral. We use (326) only for the part without the tilt, then apply $a_v(ell)<=2$ to the increment.
#pagebreak()
The increment in the logarithm of the product is at most a constant times
#eq(335)[$ sum_(ell<=y)(ell^s-1)/ell ll exp(lambda)/lambda ll u. $]
Here is a direct bound uniform in the stated range. Put $M=log y$. For $log ell<=M/lambda$ the summand is at most a constant times $s (log ell)/ell$, so the sum there is bounded. For the rest divide $log ell$ into intervals of length $M/lambda$, counting backwards from $M$. On the upper half each interval has reciprocal prime mass $O(1/lambda)$ by the prime upper bound and partial summation, since $M>=sqrt(L)$ and $lambda=O(log L)$. Summing the geometric series of upper bounds proves the required estimate there. The lower half above $M/lambda$ costs $O(exp(lambda/2) log(2lambda))$, which is also admissible.

By (326) and (335) the bound in (334) is at most
#eq(336)[$ ll V^(C') exp(-theta u lambda+O(u)). $]
Integration against $abs(hat(h)(v))$ preserves the exponential estimate. Together with (318)–(331) this proves (313) by choosing $G$ to be the sign of the mass in each list. #fin

The order of the two operations matters. We first evaluate the entire divisor weight at a fixed translate. We can then take absolute values after grouping by the small-factor list, including simultaneous choices of which lists to retain. No estimate of the individual signs of large divisors was used in the proof.

The term with $r_y=1$ alone gives (316). The other terms give an additional restriction on potential lower-bound arguments. Even an arbitrary selection of nonempty lists, based on their signed totals, has a contribution bounded by (313). An argument using this weight must retain information beyond these lists.
#pagebreak()
== A moving bound on the number of factors

For example, given $B>0$, let $l=log L$, choose a fixed $c>B/theta$, and set
#eq(337)[$ u=c l/(log l). $]
As $X$ tends to infinity, $u(log u+log log u)=(c+o(1))l$. Using (316) with $A>B$ gives
#eq(338)[$ B_u=-T_1+O_B(L^(-B)). $]
Every input contributing to $B_u$ has at most $u(1+O(1/L))$ prime factors with multiplicity. The implied constant in (338) can also depend on the fixed weight and on $c,theta$. One can require squarefreeness in (338). The cost of squares above $y$ is negligible by the square bound and the second moment of the divisor function as on page 102.

Alternatively let $j=log l$ and take $u=c j/(log j)$ with $c>2/theta$. Then the error is $O(l^(-2))$. This gives the same size of allowable loss as in (304), with the rank bound now on the *entire* composite argument. The sufficient estimate
#eq(339)[$ B_u<=-1/l $]
on an unbounded sequence gives infinitely many prime pairs by (316). The direction is negative because the prime has value one and the whole signed average is small.

One need not estimate the sums $S_j$ separately for this comparison. With the hypotheses of (304) both (304) and (316) refer to the same pairs. Indeed $T^*-T_1=O(1/L)$ by the two-dimensional upper sieve for prime pairs and the estimate for higher powers. Thus the procedure replaces an aggregate signed estimate by a different one. The value of the composite sum in (339) has yet to be bounded in that direction.
#pagebreak()
= A sharp fourth-root test with no logarithmic weights

We turn to a fixed cutoff, taking all starts in the dyad and counting each prime with weight one. Use only the classical distribution results in [4], [12] and [13]. The unrestricted small-factor sieve and the sieves with prescribed divisors will be used at different levels. Retaining this dependence produces an exact change of sign in the lower coefficient.

Let $u>0$, $y=X^(1/u)$ and $v>=1$. Put
#eq(340)[#smallfrm[$ K_v(m)=sum_(d divides m,d<=y^v) mu(d), quad
 A_v=sum_(X<p<=2X,P^-(p+2)>y) K_v(p+2), $]]
with $p$ prime. Write $Z=SS X/L^2$ and use the functions of (273) in the form
#eq(341)[$ W(t)=b_+(t)/t, quad N(t)=b_-(t)/t quad (t>=1), $]
extended by zero below one. Thus $W$ is Buchstab's function and $N(t)=rho(t-1)/t$ in the notation of (274). Define
#eq(342)[#smallfrm[$ J_s(t)=W(t)N(s-t)+N(t)W(s-t), $]]
#eq(343)[#smallfrm[$ B(s,v)=u integral_v^(s/2) J_s(t) dif t, quad
 E(s,v)=2u(N(s)+integral_1^v W(t)N(s-t) dif t). $]]
Here $s$ is the total level exponent multiplied by $u$.

*Theorem 34.* For $s=u/2$ or $s=4u/7$, and fixed $1<=v<=s/2$ with $s-v>2$,
#eq(344)[$ B(s,v)-o(1)<= A_v/Z <= B(s,v)+E(s,v)+o(1). $]
At the boundary $v=s/2$ the lower coefficient is zero. In particular for $v=u/4$ the ordinary level one half gives zero when $u>8$. The level $4/7$ gives a strictly positive lower coefficient there for $u>=8$.
#pagebreak()
== The convolution giving the boundary

Let $k(t)=bold(1)_(t>=1)/t$ for $t>0$. Use additive convolution on the positive real axis and denote the unit point mass at zero by $delta_0$. Formula (283) gives
#eq(345)[#smallfrm[$ W=sum_(j>=1) k^(ast j)/(j!), quad
 N=sum_(j>=1) (-1)^(j-1) k^(ast j)/(j!). $]]
For example $(k^(ast j))(t)$ integrates the product of the $j$ reciprocal coordinates on their sum $t$, all at least one. This is $j! b_j(t)/t$ by scaling. The series are locally finite and the two signs follow from (287). Therefore
#eq(346)[$ (delta_0+W) ast (delta_0-N)=delta_0, quad W-N=W ast N. $]
One can also multiply the finite series on any compact interval and use the binomial identity. Symmetry under $t$ going to $s-t$ gives, for $s>2$,
#eq(347)[$ W(s)-N(s)=integral_1^(s/2) J_s(t) dif t. $]

The linear sieve functions, denoted here by $f,F$, have the form
#eq(348)[#smallfrm[$ f(t)=exp(gamma_"E")(W(t)-N(t)), quad
 F(t)=exp(gamma_"E")(W(t)+N(t)), quad t>=1. $]]
For $1<=t<=2$ these are zero and $2exp(gamma_"E")/t$. On $[2,3]$ the upper formula is unchanged and the lower has the additional logarithm $log(t-1)$ multiplying $2exp(gamma_"E")/t$. The delayed differential equations thereafter follow by adding and subtracting the equations from (273). This verifies the normalization including the endpoint constants.
#pagebreak()
== Grouping the prescribed divisors

Open (340). Only squarefree $d$ without prime factors through $y$ occur. The term $d=1$ is kept separately. Divide the exponents $t=log d/log y$ in $[1,v]$ into fixed intervals and separate the two signs of $mu(d)$ within each interval. Write $calD$ for one of the resulting sets. For the moment suppose $v<s/2$.

Take the nonnegative sequence on $m=p+2$ of weight
#eq(349)[$ a_m=sum_(d in calD,d divides m) 1. $]
If $e$ is squarefree and composed of odd primes through $y$, the count on multiples of $e$ has main term
#eq(350)[$ (pi(2X)-pi(X))/ph(e) sum_(d in calD)1/ph(d), $]
since $d$ and $e$ are coprime. The error is
#eq(351)[#smallfrm[$ r(e)=sum_(d in calD) (pi(2X,d e,-2)-pi(X,d e,-2)
 -(pi(2X)-pi(X))/ph(d e)). $]]
The sieve omits two, as $m$ is odd. The density at the sifting primes is $1/(ell-1)$. Its product is $(SS+o(1))exp(-gamma_"E")u/L$ by (257).

Let $T$ be the upper exponent in the chosen interval, or zero for the unit. Take the sieve level
#eq(352)[$ D=X^(s/u-T/u-delta) $]
for sufficiently small fixed $delta>0$. Its ratio to the sifting limit on the logarithmic scale is $s-T-u delta>2$. At $s=u/2$ the absolute sum of (351) through this level saves every logarithmic power by Bombieri–Vinogradov. The split into $d$ and $e$ at a fixed modulus is unique. The argument at the other level must keep the sieve coefficients.
#pagebreak()
== Keeping the level after the prescribed divisor

We give details for $s=4u/7$. Set $M=X^(T/u)$. The two inequalities used in the distribution argument are
#eq(353)[$ M<X^(2/7), quad M D=X^(4/7-delta). $]
Use Iwaniec's linear sieve with its separated remainder terms [12, Theorem 4, pp. 310–312]. The dimension-one condition holds by Mertens' theorem. The square and higher power densities can be set to zero since only squarefree sifting divisors are needed. Both versions apply since $y<D^(1/2)$. The upper version bounds the sifted sum from above and the lower version from below, as is also seen from the signs of the nonnegative additional terms in the two versions of $W_R$ of [12].

Here is the factorization check for the remainders. Take the auxiliary truncation index of [12] equal to one. Fix $epsilon>0$ small enough that $D^(epsilon^2)<y$ and put $eta=epsilon^9$. The errors in the main sieve functions tend to $O(epsilon)$ as $X$ tends to infinity for fixed parameters. In addition to a term with a single coefficient on $b<D^epsilon$, the remainders are sums over boundedly many boxes, with the bound depending only on $epsilon$. For each box the modulus before attachment of $d$ has the form
#eq(354)[$ b p_1 dots p_j, quad b<D^epsilon, quad
 D_i<=p_i<D_i^(1+eta). $]
The primes of $b$ are below $D^(epsilon^2)$ and all $D_i>=D^(epsilon^2)$. The $p_i$ are sifting primes. The coefficient on $b$ has modulus at most one. The restrictions on inequality between prime slots are discussed below.

Order the $D_i$ decreasingly. The upper support satisfies $D_1 dots D_(i-1) D_i^3<D$ at odd indices, the lower at even indices. In both cases $D_1<=sqrt(D)$. These are the box conditions of [12].
#pagebreak()
At every index the prefix ending before $D_i$ times $D_i^2$ is at most $D$. If the cubic condition is absent at $i>=2$, use the cubic condition at $i-1$ and $D_i<=D_(i-1)$. The assertion at one uses $D_1<=sqrt(D)$. Thus for any split of $D$ into two capacities the slots can be assigned to fit. Indeed, before placing a slot, the product of the unused capacities is at least the square of its size, so it fits one of them. This is the packing argument of [12, Lemma 1].

The actual prime slots have the same property for total level $D^(1+eta)$ by taking the $(1+eta)$th root of both capacities. The additional slot $b$ fits at total level
#eq(355)[$ D'=D^(1+eta+epsilon). $]
To see this, allocate $D^epsilon$ first to the larger capacity. The remaining capacities have product $D^(1+eta)$.

We spell out how to obtain bounded coefficients independently of the split. Terms where two prime slots coincide may be deleted. The combined modulus then contains the square of a prime at least $D^(epsilon^2)$. The total cost for fixed $epsilon$ is
#eq(356)[#smallfrm[$ ll X^(1+o(1)) sum_(p>=D^(epsilon^2)) p^(-2)
 ll X^(1-c_epsilon) $]]
for some $c_epsilon>0$. In fact the modulus will be below $X^(4/7)$, the number of representations is bounded by a fixed divisor function, and both progression count and main term are $O(X^(1+o(1))/q)$ at modulus $q$. This applies to all coincidences that the original box may permit.

For the distinct slots independently color every available prime uniformly with one of $j$ colors, requiring slot $i$ to have color $i$. Average over colorings and multiply by $j^j$. This restores each distinct tuple exactly. Boxes without prime slots need no coloring.
#pagebreak()
For each fixed coloring all variable sets in (354) have disjoint prime supports, including the small variable $b$. Consequently every product inside either group of a split determines its slots uniquely and the grouped coefficient is bounded by one. This gives a well-factorable sequence of level $D'$ in the sense of [13, Definition 1], for each colored box. The factors may depend on the split, but the sequence being factored is unchanged. The single small remainder mentioned above satisfies the same property.

Now attach the single coefficient $bold(1)_(d in calD)$, supported through $M$. Choose $epsilon$ so small in terms of $delta$ that
#eq(357)[$ M D'<=X^(4/7-delta/2), quad M<=sqrt(M D'). $]
The second inequality follows on choosing $delta$ sufficiently small first since $T/u<2/7$. For every split of $M D'$ allocate $M$ to the larger capacity and split $D'$ into the residual capacities. Since all prime factors of $d$ exceed $y$, uniqueness of the split at the sifting limit preserves the bound one on the resulting coefficients.

Apply the Bombieri–Friedlander–Iwaniec theorem [13, Theorem A] separately at $X,2X$ in the fixed residue $-2$. It gives an error $O_H(X L^(-H))$ for every $H$ for each colored sequence, uniformly in the coloring. Averaging, restoring the bounded factors for the boxes, and allowing (356) gives a negligible error on the scale $Z$. All applications use the grouped nonnegative sequence (349), so the coefficients from Iwaniec's theorem are common to the entire set $calD$.

This justifies (352) at the higher level. First let $X$ tend to infinity with the interval partition and the two small parameters fixed, then let $epsilon$ and $delta$ tend to zero in that order. Finally refine the partition. In particular we have not invoked a sum of absolute prime progression errors beyond the square root.
#pagebreak()
== Combining the two signs

Under reciprocal totient weighting, the limiting measures for the prescribed divisor on $0<=t<=v$ are
#eq(358)[#smallfrm[$ sum_d 1/ph(d) delta_(log d/log y) -> delta_0+W(t)dif t,
 quad sum_d mu(d)/ph(d) delta_(log d/log y) -> delta_0-N(t)dif t. $]]
The sums here are over squarefree $y$-rough $d<=y^v$. Each rank is bounded by $v$. At rank $j>=1$ the reciprocal sum converges to the measure $k^(ast j) dif t/(j!)$ by Mertens' theorem on the scaled prime intervals. Repetitions and the change from $1/d$ to $1/ph(d)$ have vanishing cost by the sum of reciprocal prime squares above $y$. Summing the ranks proves (358).

For the lower bound use the lower sieve at positive coefficients and the upper sieve at negative coefficients. At exponent $t$ the limiting central value in units of $Z$ per reciprocal totient is $u W(s-t)$ and the half-width is $u N(s-t)$ by (348)–(352). Thus (358) gives
#eq(359)[#smallfrm[$ A_v/Z>=u (W(s)-N(s)-integral_1^v J_s(t) dif t)-o(1). $]]
Equation (347) gives exactly $B(s,v)$. Reversing the choices of the two sieves adds twice the half-width integrated against the unsigned measure in (358). This is $E(s,v)$.

If $v=s/2$, first stop at $v'<v$ so that the strict factorization condition holds. The missing interval has vanishing normalized contribution as $v'$ increases to $v$. Indeed before roughness the primes in each progression are bounded by $O_u(X/(ph(d)L))$ by Brun–Titchmarsh. To retain the second logarithm use the ordinary upper sieve on both $p$ and $(p+2)/d$ as explained next.
#pagebreak()
Write $p=d r-2$. Here $d<=X^(2/7)$ and every prime dividing $d$ exceeds $y$. At each odd prime below $X^c$, with $c=min(1/(2u),1/40)$, the two tests for $r$ and $d r-2$ exclude two distinct classes. At two there is one excluded class. The upper sieve at level $X^(1/3)$ bounds the number for a fixed $d$ by $O_u(X/(d L^2))$, since the length is $X/d$ and rounding errors are $O(X^(1/3+o(1)))$. By the first measure in (358) the total cost over the missing interval is $O_u((v-v'+o(1))Z)$. This completes the endpoint argument and proves Theorem 34. #fin

== An explicit consequence at the fourth root

Let $T=T_P(X)$. For $u=8,10$ use $v=u/4$ and put
#eq(360)[#smallfrm[$ M_u=sum_(X<p<=2X,m=p+2 " composite",P^-(m)>X^(1/u))
 K_(u/4)(m). $]]
Then $A_(u/4)=T+M_u$. The number $M_u$ is an integer and no summand counts a pair of primes. For sufficiently large $X$, at the level $4/7$ Theorem 34 gives
#eq(361)[$ 0.84246<(T+M_8)/Z<1.89557, $]
#eq(362)[$ 0.56215<(T+M_10)/Z<0.90314. $]

For a direct description let $j$ count distinct prime divisors of $m$ in $(X^(1/u),X^(1/4)]$. Let $e$ count unordered pairs of these primes with product at most $X^(1/4)$. Each summand of $M_8$ is $1-j$. Each summand of $M_10$ is $1-j+e$. Indeed a product of two selected primes is too large at $u=8$, and a product of three is too large at $u=10$. These formulas also hold when some factors repeat.
#pagebreak()
The following two one-sided tests are therefore each sufficient on an unbounded sequence,
#eq(363)[$ M_8<=0.84246 Z, quad M_10<=0.56215 Z. $]
For instance at the tenth root one could use the simpler count comparison
#eq(364)[#smallfrm[$ sum_m max(j-1,0)>=\#\{m:j=0\}+sum_m e, $]]
with the same indexing as (360) and $u=10$. Indeed $1-j=bold(1)_(j=0)-max(j-1,0)$. This would make $M_10<=0$ and imply $T>0.56215 Z$ directly. The sign of this comparison on large dyads is not determined by (362).

== The size of the numerical margins

For the bounds in (361)–(362) use mesh $1/N_0$ with $N_0=140000$. The integration limits $1,v,s/2$ for both cases are grid points. Start with $b_+=b_-=1$ on $[1,2]$ and extend through six using (273). On each interval use the left and right endpoint bounds on the delayed numerator in its order of monotonicity and the two endpoint bounds on the denominator. In updating the lower bound for $b_-$ subtract an upper estimate for the integral. Its lower bound can be clipped at zero by (274).

Round all updates outwards in multiples of $10^(-15)$. Divide interval enclosures of the numerators by interval enclosures of the argument to obtain bounds for $W,N$. In the integration use the reversed grid for the argument $s-t$. The resulting bounds are
#v(4pt)
#align(center)[#table(columns:(auto,auto,auto),align:center,stroke:none,inset:(x:9pt,y:6pt),
table.hline(stroke:.6pt),
[$u$],[$B(s,v)$],[$B(s,v)+E(s,v)$],
table.hline(stroke:.45pt),
[8],[(0.84247, 0.84249)],[(1.89547, 1.89556)],
[10],[(0.56216, 0.56219)],[(0.90302, 0.90313)],
table.hline(stroke:.6pt))]
#pagebreak()
= Two classes of composite integers

We give a comparison with no primality requirement on a neighbor beyond checking that both numbers are composite. Every counted pair will have weight one. The method uses the two sieve levels of the preceding argument, but requires no divisor sum in the final test.

Use $X<n<=2X$ and consider only starts for which $n$ and $n+2$ are both composite and have no prime factor at most $X^(1/18)$. Put an entry in class $A$ if its least prime factor exceeds $X^(1/10)$, and in class $B$ otherwise. In both cases the thresholds are fixed throughout the dyad. Write
#eq(365)[#smallfrm[$ S=\#\{"pairs in the same class"\}, quad
 D=\#\{"pairs in different classes"\}. $]]
The classes allow square factors. As before let $T=T_P(X)$ and $Z=SS X/L^2$.

*Theorem 35.* For all sufficiently large $X$,
#eq(366)[$ S-D<T-0.8027 Z, quad S+D<T+81.926 Z. $]
With only the ordinary distribution level one half, the first constant can be taken as $0.7856$. In particular
#eq(367)[$ 52 S>=51 D quad ==> quad T>0.007 Z. $]
At the ordinary level $53 S>=52 D$ implies $T>0.004 Z$.

The first inequality of (366) is an upper bound on the difference. The remaining task is a lower bound on the same count. To check (367), add the second inequality of (366) to 103 times the first. The left side is $2(52 S-51 D)$ and
#eq(368)[$ (103 dot 0.8027-81.926)/104 > 0.007. $]
Use 105 times the first inequality instead for the ordinary level. In particular each test on arbitrarily large dyads suffices for infinitude.
#pagebreak()
== Distribution of the two sources

For $t=10,18$ let $R_t$ indicate integers free of prime factors at most $X^(1/t)$, including primes on this dyad. Define $P$ as the prime indicator and use set names also for indicators. Thus
#eq(369)[#smallfrm[$ A=R_10-P, quad B=R_18-R_10, quad
 C=A-B, quad K=2R_10-R_18=C+P. $]]
Use brackets for summation over $X<n<=2X$ at displacement two. Both translated and untranslated counts of a single source have the same leading term.

The ordinary masses of $A,B$ in units of $X/L$ are
#eq(370)[$ a=b_+(10)-1, quad b=b_+(18)-b_+(10), $]
up to $o(1)$, by (283)–(287) with parameters 10 and 18. Square factors above $X^(1/18)$ have negligible total mass. Both sources have the Bombieri–Vinogradov estimate in a fixed nonzero reduced residue up to $X^(1/2-delta)$, for every fixed $delta>0$. The needed form is
#eq(371)[#smallfrm[$ sum_(q<=X^(1/2-delta),(q,2)=1)
 abs(sum_(X<n<=2X,n equiv 2 mod q) F(n)
 -1/ph(q) sum_(X<n<=2X) F(n))
 ll_(H,delta) X L^(-H) $]]
for $F=A,B$, and likewise with residue $-2$. We include the details because uniformity over the rank conditions matters.

First decompose the rough composites by their bounded rank. At rank $j>=2$ write them as products of $j$ ordered primes above the specified cutoff divided by $j!$, imposing the dyad on the total product. The discrepancy from repeated factors is negligible after summation in (371). Indeed for fixed $n$ the number of moduli in a progression term is bounded by the divisor count of $n-2$ or $n+2$, which is $X^(o(1))$. The reference term uses only a logarithmic sum.
#pagebreak()
== A convolution proof of (371)

Split the first prime and the product of the others into dyadic scales $M,N$ with $M N asymp X$ and $min(M,N) gg X^(1/18)$. There are $O(L^2)$ boxes. Both coefficient lists are bounded by constants depending only on the rank. First use the reduced-class mean, restricting the reference sum to inputs coprime to $q$. In removing this restriction the cost for each $n$ is bounded by
#eq(372)[#smallfrm[$ sum_(ell divides n,ell " prime") sum_(q<=X,ell divides q) 1/ph(q)
 ll L sum_(ell divides n,ell " prime")1/(ell-1) ll L X^(-1/18). $]]
This is acceptable after summing over the source.

In the character expansion first take nonprincipal characters induced by conductors at most $L^J$, with $J$ fixed and large in terms of $H$. Fix the second variable, leaving an interval for the first prime. Siegel–Walfisz gives a saving of every logarithmic power there. Removing primes dividing $q$ costs $O(L)$ per character on that interval. The total reciprocal weight of such characters, including lifts to multiples, is bounded by a fixed power of $L$ depending on $J$. This follows by using $ph(r d)>=ph(r) ph(d)$ at conductor $r$.

For larger conductors write $q=r d$. For fixed $d$ the coprimality with $d$ is imposed separately in each variable, and the remaining characters are primitive modulo $r$. Separate the product cutoff by the finite Perron integral of page 22 with half-integer endpoints. It costs at most a logarithmic factor in absolute integration, with negligible truncation error. The individual coefficient norms are unchanged by the imaginary twists.

For $R<r<=2R$ use the multiplicative large sieve [4] on both factors and Cauchy's inequality. Up to logarithmic factors the resulting bound for fixed $d$ is
#eq(373)[#smallfrm[$ ll sqrt(X)/(R ph(d)) sqrt((R^2+M)(R^2+N)). $]]
#pagebreak()
Expanding this bound and summing $1/ph(d)$ and the dyads gives, up to a fixed power of $L$ independent of $J$,
#eq(374)[$ ll X^(1-delta)+X^(1-1/36)+X/L^J. $]
Choose $J$ sufficiently large to conclude (371). Changing either endpoint by two is harmless by the same divisor bound used for repeated factors. #fin

== Sieve the opposite argument

Define for a level exponent $lambda$ and $t=10,18$ the midpoint and radius
#eq(375)[#smallfrm[$ m_lambda(t)=b_+(lambda t)/lambda, quad
 r_lambda(t)=b_-(lambda t)/lambda. $]]
If a source $F$ has ordinary mass $f$ in units of $X/L$, the linear sieve on its translate gives
#eq(376)[#smallfrm[$ abs([F,R_t]/Z-f m_lambda(t))<= f r_lambda(t)+o(1). $]]
This is (348) multiplied by the local product of page 116. We use $lambda=1/2$ for $F=A,B$ by (371), first reducing the level by a fixed amount and then passing to the limit. For $F=P$ take $lambda=4/7$ by pages 117–119 with no prescribed divisor. The bound holds in both orientations. The ordinary Bombieri–Vinogradov theorem also gives $lambda=1/2$ for $P$.

For the signed target $K$ put
#eq(377)[#smallfrm[$ m_lambda=2m_lambda(10)-m_lambda(18), quad
 r_lambda=2r_lambda(10)+r_lambda(18). $]]
By (376) we have $[A,K]/Z<=a(m_(1/2)+r_(1/2))+o(1)$ and $[B,K]/Z>=b(m_(1/2)-r_(1/2))-o(1)$. The two signs in $C$ are separated before using either of these estimates. No upper sieve inequality is applied to a source that changes sign.
#pagebreak()
== The exact differences

The two identities that retain the same $T$ are
#eq(378)[$ S-D=[C,C]=[C,K]-[K,P]+T, $]
#eq(379)[$ S+D=[A+B,R_18]-[R_18,P]+T. $]
Indeed $C=K-P$ and $A+B=R_18-P$. Every mixed pair is counted once with the indicated orientation in the expansion of the brackets.

For the prime term in (378) use the lower bound $[K,P]/Z>=m_lambda-r_lambda-o(1)$, with $lambda$ chosen as above. Equations (376)–(378) give
#eq(380)[#smallfrm[$ (T-S+D)/Z>=m_lambda-r_lambda-(a-b)m_(1/2)
 -(a+b)r_(1/2)-o(1). $]]
For (379) use level one half throughout, giving
#eq(381)[#smallfrm[$ (S+D-T)/Z<=(a+b-1)m_(1/2)(18)
 +(a+b+1) r_(1/2)(18)+o(1). $]]

Here are directed bounds on the right-hand coefficients, before the vanishing errors. Extend the grid of page 122 to 18 with exactly the same rounding rules. In the decreasing function $b_-$ any negative lower bound is replaced by zero. Evaluate (370), (375) and (377) by interval arithmetic. The coefficient in (380) exceeds $0.80282$ at $4/7$ and $0.78578$ at $1/2$. The coefficient in (381) is below $81.92489$. These estimates give (366) with the stated slack and complete Theorem 35. #fin

Under finiteness of the twins, (366) implies that the proportion of pairs in the same class is eventually below $51/103$ whenever the denominator is positive. Counting the two classes separately does not force a violation of this inequality. The direction of their association at distance two is the relevant issue.
#pagebreak()
== Checks of the two sharp counts

We used four finite intervals of 65,536 consecutive starts beginning at $X+1$. The thresholds were kept at the powers of $X$ used above. Trial division on the interval and its translate gives the following values. For the three larger $X$ these are proper subintervals of the dyad.
#v(4pt)
#align(center)[#table(columns:(auto,auto,auto,auto,auto,auto),align:right,stroke:none,inset:(x:7pt,y:6pt),
table.hline(stroke:.6pt),
[$X$],[$S$],[$D$],[$T$],[$M_8$],[$M_10$],
table.hline(stroke:.45pt),
[$2^16$],[38,648],[16,137],[666],[481],[481],
[$2^20$],[6,647],[17,114],[455],[261],[−97],
[$10^10$],[3,732],[4,543],[173],[109],[13],
[$2^36$],[3,681],[4,779],[157],[82],[5],
table.hline(stroke:.6pt))]
#v(5pt)
In every case the left side of (340) at $v=u/4$, computed by enumerating all squarefree divisors through the fourth root, agreed with $T+M_u$ computed by the hit counts of page 121. We used integer comparisons of powers at the endpoints. The pair counts by direct assignment to the two classes also agreed with both expansions (378)–(379).

The inequality $52 S>=51 D$ holds in the first sample only, while each sample contains prime pairs. These finite results do not test the limiting lower bounds in (366), which were established only on full dyads for sufficiently large $X$.

As a separate check, 16,000 lists of integer slot sizes in logarithmic units with the upper or lower cubic constraints of page 117 were assigned to two capacities. Each list fitted the prescribed split. The proof of the packing step for all lists is the prefix inequality on page 118.
#pagebreak()
= Which cell can see the prime pairs?

Use the classes of page 123 and write $[F,G]_h$ for the bracket with $X<n<=2X$ and $n+h$ in the second position, where $h=2$ or $-2$. Write $Z=SS X/L^2$ and $T=T_P(X)$. Changing the orientation and interchanging the two positions costs $O(1)$ rows. This includes comparisons with $T$.

*Proposition 36.* In either orientation, for all sufficiently large $X$,
#eq(382)[$ 20.247<([A,A]_h-T)/Z<20.342, $]
#eq(383)[$ 20.681<[B,A]_h/Z<20.774, $]
#eq(384)[$ 20.130<[B,B]_h/Z<20.221. $]
The estimates use the ordinary level on the composite sources and $4/7$ on the prime source.

*Proof.* In the notation (369) the three exact identities are
#eq(385)[#smallfrm[$ [A,A]_h=[A,R_10]_h-[R_10,P]_h+[P,P]_h, $]]
#eq(386)[#smallfrm[$ [B,A]_h=[B,R_10]_h-[R_18,P]_h+[R_10,P]_h, $]]
#eq(387)[$ [B,B]_h=[B,R_18]_h-[B,R_10]_h. $]
For $t=10,18$ put $l_t=m_(1/2)(t)-r_(1/2)(t)$ and $u_t=m_(1/2)(t)+r_(1/2)(t)$. Use $l'_t,u'_t$ for the analogous endpoints with $4/7$. By (376), before the vanishing error the three intervals for the normalized quantities in (382)–(384) are
#eq(388)[#smallfrm[$ [a l_10-u'_10,a u_10-l'_10], quad
 [b l_10-u'_18+l'_10,b u_10-l'_18+u'_10], $]]
#eq(389)[$ [b(l_18-u_10),b(u_18-l_10)]. $]
#pagebreak()
These give the displayed bounds using the grid of page 127. #fin

It follows, for instance, that
#eq(390)[$ [A,A]_h>=20.35 Z $]
on arbitrarily large dyads would imply infinitely many twin primes. Only the class above the tenth root appears in this test. The two cross counts, by contrast, can be large and well estimated even if there is no pair. This distinction determines which portion of a least-factor split needs an independent estimate.

== An origin with prescribed least prime

Allow real $r>s>2$ and use
#eq(391)[#smallfrm[$ C_(r,s)=2 R_s-R_r-P, quad K_(r,s)=2R_s-R_r. $]]
The first weight is zero at primes. On composites its values are one above the cutoff $X^(1/s)$, minus one between $X^(1/r)$ and $X^(1/s)$, and zero otherwise. The original $C$ is $C_(18,10)$. For primes $q$ let
#eq(392)[#smallfrm[$ calH_q=\{X<n<=2X:n " composite",P^-(n)=q\},
 quad t_q=(log q)/L, $]]
#eq(393)[$ V_q(h;r,s)=sum_(n in calH_q) C_(r,s)(n+h). $]
These integers can be computed entirely on composite pairs. For a set $E$ of primes define $nu(E)=sum_(q in E) 1/q$. A set need not be chosen in advance.

We adapt the two ways of sifting in [6, pp. 10–12]. The changes are to keep every rank, to use the separated remainder terms of pages 117–119 for the least prime, and to bound exceptions with a power of the logarithm on each dyad. We keep the labels $A,B$ of page 123 throughout. The order of these letters in [6] was the reverse.
#pagebreak()
== Upper cost of a prime partner

For $1/18<=t<=1/2$ put
#eq(394)[#smallfrm[$ M(t)=b_+(1/t-1)/(1-t), quad lambda=4/7, $]]
#eq(395)[#smallfrm[$ U(t)=cases(
 min(4 M(t),(b_+(lambda/t-1)+b_-(lambda/t-1))/(lambda-t)) & t<=2/7,
 4 M(t) & t>2/7). $]]
For $t_q$ between $1/2$ and $log(sqrt(2X))/L$ use the values at $1/2$. The functions $b_+,b_-$ are those of (273).

Write $G^-(r,s),G^+(r,s)$ for the lower and upper coefficients when sifting the target $K_(r,s)$ at level one half, so
#eq(396)[#smallfrm[$ G^(plus.minus)=4 b_+(s/2)-2 b_+(r/2)
 plus.minus (4 b_-(s/2)+2 b_-(r/2)). $]]
These are respectively the minus and plus choices in (396).

*Lemma 37.* For $r,s$ as used below, for any selection $E$ from $X^(1/18)<q<=sqrt(2X)$, we have
#eq(397)[#smallfrm[$ 1/Z sum_(q in E) V_q(h;r,s)
 >=sum_(q in E) (G^- M(t_q)-U(t_q))/q-o(1). $]]
The error tends to zero uniformly in the selection. When $t_q<=0.14$ throughout $E$, for every fixed $epsilon>0$ and $H>0$, the error $-o(1)$ may instead be taken as
#eq(398)[$ -epsilon nu(E)-O_(epsilon,H)(L^(-H)). $]

The uniformity in (398) allows selections made from a single dyadic interval of primes in this shorter range. To handle the upper endpoint $2/7$ of (395) care is needed about the total level. We give the endpoint argument separately.
#pagebreak()
*Proof.* First keep $t_q$ in a compact subinterval of $[1/18,1/2)$. The cofactor $n/q$ lies in $(X/q,2X/q]$ and has no prime factor smaller than $q$. The count of these cofactors by the prime number theorem and (283)–(287) gives
#eq(399)[$ (L q)/X \# calH_q=M(t_q)+o(1). $]
Indeed the ratio of $log(X/q)$ to $log q$ is $1/t_q-1$. The difference from allowing a second copy of $q$ is $O(X/q^2)$. The estimate is uniform on compact ranges. This follows also by taking a convergent sequence of exponents and squeezing the roughness cutoff between fixed nearby exponents at the cofactor scale. The limiting coefficient is continuous for arguments greater than one. The final range $1/2-delta<=t_q<=log(sqrt(2X))/L$ for small fixed $delta$ has total ordinary mass in prime units $O(delta)+o(1)$ by counting the remaining prime directly.

Let $F_E$ indicate the union of the $calH_q$ for $q in E$. The estimate (371) holds uniformly for this source. Separate ranks and order the prime slots above $X^(1/18)$. Leave the largest prime in the unrestricted slot and keep the least prime selection entirely on the other side of the product. For clarity one may partition the prime ranges into intervals of ratio $1+L^(-J)$ and discard ties of two slots in one interval. For a fixed pair of slots the count of ties is at most
#eq(400)[#smallfrm[$ ll X sum_(p>X^(1/18),p<=2X) 1/p
 sum_(p<=q<=p(1+L^(-J))) 1/q ll X(L^(-J)+X^(-1/18)). $]]
The inner variable here may run over all integers. The same estimate with a power of the saving survives the progression-error sum by Cauchy's inequality and divisor moments, as on page 124.
#pagebreak()
After ordering there are at most a fixed power of $L$ many boxes for fixed $J$. Take sufficiently large logarithmic savings on each box in the argument of page 125. The coefficient on the selected side is bounded independently of $E$. The estimate at small conductors uses the prime interval on the other side. This proves (371) for the selected source.

Apply (376) with this source at the two target cutoffs and use (399). This gives a lower bound on the contribution of $K_(r,s)$ with coefficient $G^- M(t_q)$. On the same source, upper sieve at a limit of exponent one sixth bounds the cost of a prime translate by $4 M(t_q)$ after reciprocal summation. In either application we first use a fixed level just below one half. On the compact range the errors from taking this reduction small and from (399) can be bounded by an arbitrarily small multiple of $nu(E)$. The progression errors cost $O_H(L^(-H))$ in the normalized sums.

For the other upper bound in (395) suppose $t_q<2/7$ with a fixed gap. Use a prime at the translated argument, denoted by $p=n+h$. If $q$ is the least prime of $n$, then
#eq(401)[$ p equiv h mod q, quad P^-(p-h)=q. $]
Group the selected $q$ by a fixed fine mesh $t_q in (a,b]$. Sift $p-h$ through the smaller limit $X^c$ with
#eq(402)[$ c=min(a,(lambda-b-delta)/3), $]
and take remaining level $X^(lambda-b-delta)$, for fixed small $delta>0$. This only drops requirements, and the sifting primes are smaller than the prescribed prime. Adjustment of endpoints by at most two integers costs a negligible error after summation. The grouped modulus coefficient of $q$ includes the arbitrary selection $E$.
#pagebreak()
The proof on pages 117–119 applies to this upper sieve because $b<2/7$ and the remaining ratio is at least three. Here the residue is $h$ and the prescribed slot is a single prime. The limiting upper coefficient as the mesh and level losses decrease to zero is
#eq(403)[#smallfrm[$ (b_+(lambda/t-1)+b_-(lambda/t-1))/(lambda-t). $]]
Indeed for $(lambda-t)/t>=3$ use (348) directly. Otherwise the upper function at three gives $2/(lambda-t)$, which agrees with (403) since the sum of the two numerators is two through three. The change from $1/(q-1)$ to $1/q$ is negligible.

Use the better bound on each subset, splitting $E$ at the comparison of the two continuous expressions if necessary. On $t_q<=0.14$ we have fixed gaps from all limiting endpoints. For any required $epsilon$ choose the mesh, level losses and sieve parameter so their combined cost is below the allowed multiple of $nu(E)$. Take the progression saving after these choices. This gives (398), since the main errors in the sieve functions are relative to the source mass.

To prove the uniform $o(1)$ assertion over the whole range, first omit a fixed small left neighborhood of $2/7$ from the higher-level calculation. Use the $4 M(t)$ bound there. The total replacement cost tends to zero with the length of that neighborhood by the prime number theorem and boundedness of both functions. Treat the end near one half by the selected source bounds and the final-range estimate following (399). Finally let the lengths of both neighborhoods tend to zero. This proves (397). #fin

The use of two error statements is deliberate. The shorter range gives a quantitative exception estimate. The argument at $2/7$ only needs a vanishing total error and makes no assertion on a shrinking interval about that point.
#pagebreak()
== A sign change required by the absence of twins

Use two choices of $(r,s)$,
#eq(404)[$ (r_1,s_1)=(18,10), quad (r_2,s_2)=(26.218,14). $]
For $i=1,2$ write $V_q^(i)(h)=V_q(h;r_i,s_i)$ and let
#eq(405)[#smallfrm[$ E_i(h)=\{q:X^(a_i)<q<=sqrt(2X), V_q^(i)(h)<0\},
 quad a_1=0.132, quad a_2=0.1. $]]
The indices $q$ are primes. Only composite pairs at the indicated displacement are used to form these sets.

*Theorem 38.* For either fixed sign $h=plus.minus 2$ the following estimates hold.

For every fixed $H>0$, apart from a set of primes with reciprocal sum $O_H(L^(-H))$, we have simultaneously at both signs
#eq(406)[#smallfrm[$ V_q^(1)(h)>0.039 Z/q quad (X^(1/18)<q<=X^0.132). $]]
Moreover for all sufficiently large $X$,
#eq(407)[$ T/Z >=0.474-5.4 nu(E_1(h)), $]
#eq(408)[$ T/Z >=0.9455-5.4 nu(E_2(h)). $]
In particular if the twin pairs are finite, at both signs and all sufficiently large scales one must have
#eq(409)[$ nu(E_1(h))>0.0877, quad nu(E_2(h))>0.175. $]

On a dyadic interval $(Q,2Q]$ inside the range of (406) there are at most $O_H(Q L^(-H))$ exceptional primes. Thus almost every lower-class least prime has more neighbors of the upper class than of the lower class, with the orientation fixed. The comparison extends into the upper class. In (408) the translated classes have been adjusted so their signed reference coefficient is close to one.
#pagebreak()
*Proof.* Denote the two pairs of coefficients in (396) by $G_i^(plus.minus)$. The following bounds are verified below,
#eq(410)[#smallfrm[$ 1.10308<G_1^-<=G_1^+<1.14256, quad
 1.00031<G_2^-<=G_2^+<1.00073. $]]
The lower estimate in (397) for the first weight has integrand
#eq(411)[$ G_1^- M(t)-U(t)>0.0394 quad (1/18<=t<=0.132). $]
Select all violations of (406) in this range and use (398) with $epsilon=0.0002$. Their reciprocal mass multiplied by $0.0002$ is at most $O_H(L^(-H))$. Take the union of the two exceptional sets. This proves (406).

For general fixed $a$ in $[0.1,0.225]$, let $H_a$ be the indicator of composites rough through $X^a$. Summing the scores in (393) above that threshold gives
#eq(412)[#smallfrm[$ sum_(q>X^a) V_q^(i)(h)
 =[H_a,K_(r_i,s_i)]_h-[R_(1/a),P]_h+[P,P]_h. $]]
This follows by using $H_a=R_(1/a)-P$ in the second term only. Its ordinary mass is $b_+(1/a)-1$ in prime units. Hence
#eq(413)[$ 1/Z sum_(q>X^a) V_q^(i)(h)<=T/Z-B_i(a)+o(1), $]
where
#eq(414)[#smallfrm[$ B_i(a)=(b_+(lambda/a)-b_-(lambda/a))/lambda
 -G_i^+ (b_+(1/a)-1). $]]
Use (376) at one half for the first term in (412) and $lambda=4/7$ for the second. The latter is applied with the orientation reversed. In particular $B_1(a_1)>0.4948$ and $B_2(a_2)>0.99525$.
#pagebreak()
Discarding the nonnegative scores on the left of (413) and using (397) on the negative scores gives
#eq(415)[#smallfrm[$ B_i(a_i)-T/Z <= sum_(q in E_i(h)) (U(t_q)-G_i^- M(t_q))/q +o(1). $]]
For any fixed $c>0$ the right side is at most
#eq(416)[#smallfrm[$ c nu(E_i(h)) + integral_(a_i)^(1/2)
 (U(t)-G_i^- M(t)-c)_+ (dif t)/t +o(1). $]]
This uses a pointwise upper bound by $c$ plus the excess over $c$. We charge the excess on every prime in the range, so Mertens' theorem applies with no condition on the unknown sets. The possible extra primes just above $sqrt(X)$ have negligible reciprocal sum.

With $c=5.4$, the two integrals in (416) are below $0.02048$ and $0.04951$, respectively. Substituting the numerical enclosures into (415) gives (407) and (408), with slack before the error tending to zero. Formula (409) follows by setting $T=0$. #fin

The second choice of classes gains in (414) because $G_2^+$ is close to one. Using exactly the same definition of a negative score for both sets would not justify adding the two lower bounds. A prime may occur in both sets and in both orientations.

For example a sufficient condition on a sequence of dyads, at either orientation, is
#eq(417)[$ nu(E_2(h))<=0.175. $]
This would give $T>=0.0005 Z$ there for large $X$. The total available reciprocal mass in the second range tends to $log 5$. Thus (417) is an upper bound on a specific adverse subset, not a statement that a few individual least primes have nonnegative scores.
#pagebreak()
== Directed bounds for the least prime integrals

We record the numerical procedure for (410)–(416). Use the bounds for $b_+,b_-$ on the grid of page 127. A lower bound on $b_+(x)$ at an intermediate argument uses the lower value at the grid point to the left. For $b_-$ the direction is reversed. The function $b_+$ is nondecreasing and $b_-$ is nonincreasing by (273)–(274).

Use a second grid $t=i/G$ with $G=126000$. For the interval from $t=i/G$ to $t'=(i+1)/G$ bound
#eq(418)[#smallfrm[$ b_+(1/t'-1)/(1-t)<=M(v)<=b_+(1/t-1)/(1-t')
 quad (t<=v<=t'). $]]
For the upper bound on $U$ use four times the upper bound on $M$ and, if $t'<=2/7$, take the minimum with
#eq(419)[$ (b_+(lambda/t-1)+b_-(lambda/t'-1))/(lambda-t'). $]
Round (418)–(419) outwards at multiples of $10^(-10)$. Subtract the upper bound for $U$ from the lower bound for $G_i^- M$ to obtain a lower bound for the signed integrand on the interval. For (416) use $integral_t^(t') dif v/v<=1/i$ and round each positive contribution upwards at the same precision. The grid contains $1/18$, $0.1$, $0.132$, $2/7$ and $1/2$.

The lower bound from this calculation for the minimum in (411) is $0.0394463$. The upper bounds for the two integrals rounded further upwards are $0.0204710$ and $0.0495011$. The margin in (408) uses $0.99525-0.04951>0.9455$. For the other comparison one has $0.4948-0.02048>0.474$.
#pagebreak()
= Restricting one position to two or three factors

A further consequence places a constraint just on products whose factors are all larger than the fifth root, or even larger than $X^0.225$. Write $F_a$ for the indicator of the squarefree products of two or three primes with each prime greater than $X^a$. In this section a subscript on a bracket always specifies the direction $h=plus.minus 2$.

*Theorem 39.* For each direction and all sufficiently large $X$,
#eq(420)[$ [F_(1/5),C_(18,10)]_h<T-0.055 Z, $]
#eq(421)[$ [F_(0.225),C_(26.218,14)]_h<T-0.008 Z. $]
Each left side is a difference between two unweighted counts of composite pairs. A nonnegative value on arbitrarily large full dyads at either comparison suffices for infinitude.

*Proof.* For each of the two exponents in the theorem write $H_a=F_a+J_a$, with $H_a$ as in (412). Up to repeated factors, $J_a$ consists of rank four. At $a=1/5$ rank five can occur on the dyad, but its ordinary mass in units of $X/L$ tends to zero by (283), since its limiting simplex has volume zero. Repeated factors cost $O(X^(1-a))$ by the elementary square bound. For the rank-five terms the translated upper sieve (376) bounds their contribution to any of the counts at issue by $o(Z)$.

The limiting ordinary mass $m_a$ of $J_a$ in prime units is $b_4(1/a)$. Put $z=1/a-4$. By (286), shifting three variables down by one, we have
#eq(422)[#smallfrm[$ m_a=1/6 integral_(x_i>=0,sum x_i<=z)
 (dif x_1 dif x_2 dif x_3)/((1+x_1)(1+x_2)(1+x_3)). $]]
#pagebreak()
The denominator in (422) is at least $1+sum x_i$. Integrating first by the sum of the variables gives
#eq(423)[$ m_a<=1/12 integral_0^z t^2/(1+t) dif t
 =(z^2/2-z+log(1+z))/12. $]
In particular the upper bounds are $0.016096$ at $1/5$ and $0.001838$ at $0.225$.

On the discarded ranks we only need the lower estimate
#eq(424)[$ [J_a,C_(r_i,s_i)]_h/Z>=(G_i^- -4)m_a-o(1). $]
Indeed the target before subtracting the prime has the lower coefficient $G_i^-$ on the nonnegative product source. For the prime itself we use the upper sieve at one sixth and level approaching one half. The product progression estimate for each retained rank is the same as (371).

Subtract (424) from (413) to obtain
#eq(425)[#smallfrm[$ ([F_a,C_(r_i,s_i)]_h-T)/Z<=-B_i(a)+(4-G_i^-)m_a+o(1). $]]
The grid bounds used on page 138 give $B_1(1/5)>0.1017$ and $B_2(0.225)>0.01385$. Thus the positive margins in (420) and (421) follow respectively from
#eq(426)[#smallfrm[$ 0.1017-(4-1.10308) dot 0.016096>0.055, $]]
#eq(427)[#smallfrm[$ 0.01385-(4-1.00031) dot 0.001838>0.008. $]]
This proves the result. #fin

This restriction removes the whole interval in (406) from the starting position. The favorable lower bound (406) is therefore not a lower bound for either expression in Theorem 39.
#pagebreak()
= A second restriction at the translated position

We now count pairs with two or three prime factors at the origin and between two and five at the translate. We use the sixth root for the first cutoff to gain room for the discarded ranks at the second argument. All entries counted in this section are composite. The cutoffs are powers of $X$.

Write $H=F_(1/6)$. For $t>2$ let $J_t$ now denote the indicator of the squarefree products of two through five primes above $X^(1/t)$. For $r>s>2$ put
#eq(428)[$ U_s=[H,J_s]_h, quad V_(r,s)=[H,J_r-J_s]_h. $]
Thus the two counts have identical origins. The opposite sets are disjoint, divided according to whether the least prime exceeds $X^(1/s)$.

*Theorem 40.* For either $h=2$ or $h=-2$ the following three bounds hold for all sufficiently large $X$,
#eq(429)[$ U_9-V_(16.45,9)<T-0.052 Z, $]
#eq(430)[$ U_(9.8)-3 V_(12.5,9.8)<T-0.114 Z, $]
#eq(431)[$ U_(9.8)-3 V_(12.48,9.8)<T-0.041 Z. $]
In particular a tie suffices in (429), or a ratio at least three in (430) or (431), on arbitrarily large dyads. These are sufficient comparisons for a single direction.

The separate lower estimates are
#eq(432)[#smallfrm[$ U_9>T+7.877 Z, quad 8.912 Z<V_(16.45,9)<9.666 Z, $]]
#eq(433)[#smallfrm[$ U_(9.8)>T+8.937 Z, quad 3.319 Z<V_(12.5,9.8)<3.507 Z, $]]
#eq(434)[#smallfrm[$ 3.294 Z<V_(12.48,9.8)<3.481 Z. $]]
The constants are rounded outwards. In particular these lower estimates do not yet attain any of the three sufficient comparisons.
#pagebreak()
== The prime and the discarded ranks

Write $B(t)=b_+(t)$ and introduce the masses
#eq(435)[$ a=b_2(6)+b_3(6), quad e=B(6)-1-a, $]
#eq(436)[$ j(t)=sum_(i=2)^5 b_i(t), quad d(t)=B(t)-1-j(t). $]
These are ordinary counts in units of $X/L$. In particular $a$ is the mass of $H$, and $e$ accounts for the remaining composite ranks above the sixth root. Equality of cutoff exponents at the last possible rank contributes zero to the limiting volume. Repeated factors in all the following comparisons have size $o(Z)$ by summing the large squares.

Use again $l_t,u_t$ for the endpoints of (376) at level one half, and $l'_t,u'_t$ at $4/7$. Since $R_6$ consists of the prime, $H$, and the discarded ranks of mass $e$, (376) gives
#eq(437)[$ l'_6-4e-o(1)<=([H,P]_h+T)/Z<=u'_6+o(1). $]
For the lower bound, upper sieve the prime on the translate of the discarded ranks, at level one half through the sixth root. The cost is $4e+o(1)$. For the upper bound drop the discarded nonnegative count after reversing the orientation.

Write $D_t=R_t-P-J_t$. This is the indicator of precisely the composites omitted by the rank and squarefree restrictions. It is increasing in $t$ and has mass $d(t)$. Two useful inequalities are
#eq(438)[$ [H,D_s]_h/Z<=4 d(s)+o(1), $]
#eq(439)[$ [H,D_r-D_s]_h/Z<=4(d(r)-d(s))+o(1). $]
To see this, enlarge $H$ to $R_6$ and use the discarded set on the opposite side as progression source. The elements with a repeated factor may first be dropped at cost $o(Z)$. The remaining products have bounded rank, so (371) applies. The upper linear sieve gives four as claimed.
#pagebreak()
== Only charge the discarded part of the lower class

Let $c>0$ and put
#eq(440)[$ M=(1+c)R_s-c R_r. $]
By the definitions,
#eq(441)[#smallfrm[$ U_s-c V_(r,s)=[H,M]_h-[H,P]_h-[H,D_s]_h+c[H,D_r-D_s]_h. $]]
This identity fixes the signs of the two discarded contributions. In an upper bound we may drop $-[H,D_s]_h$. There remains a charge for $D_r-D_s$ only. Using $D_r$ in this last position would lose the benefit of the subtraction.

By (376) on the two nonnegative targets before taking their difference,
#eq(442)[#smallfrm[$ [H,M]_h/Z<= a((1+c)u_s-c l_r)+o(1). $]]
Combining (437), (439), (441) and (442) gives
#eq(443)[#smallfrm[$ (T-U_s+c V_(r,s))/Z>=
 l'_6-4e-a((1+c)u_s-c l_r)-4c(d(r)-d(s))-o(1). $]]
In the reverse direction (437)–(439) give the separate estimates
#eq(444)[$ (U_s-T)/Z>=a l_s-u'_6-4d(s)-o(1), $]
#eq(445)[#smallfrm[$ a(l_r-u_s)-4(d(r)-d(s))-o(1)
 <=V_(r,s)/Z<=a(u_r-l_s)+o(1). $]]
The upper bound in (445) is obtained simply by restoring all omitted ranks in the lower class. The lower bound first counts the full class and then subtracts just its omitted ranks.

The least prime conditions of $D_s$ and $D_r-D_s$ are disjoint. No assumption about a joint law of ranks on adjacent composite numbers was used. All three bounds use one direction of the displacement at a time.
#pagebreak()
== Numerical verification of Theorem 40

For (435)–(436) use (287) on the grid of page 122. In more detail set $P_j(t)=b_(j+1)(t+1)$ for $t>=0$, so $P_0(t)=1$ and for $j>=1$,
#eq(446)[$ P_j(t)=integral_1^t P_(j-1)(v-1)/v dif v quad (t>=1), $]
with $P_j(t)=0$ below one. The functions are nondecreasing. On the cell $[i/N_0,(i+1)/N_0]$ use the previous lower numerator at $(i-N_0)/N_0$ divided by $i+1$ as the lower increment, and the previous upper numerator at $(i+1-N_0)/N_0$ divided by $i$ as the upper increment. Round outwards on the same integer scale as on page 122.

One obtains $2.29311<a<2.29313$, $e<0.07566$ and $l'_6-4e>2.80293$. The lower coefficients in (443) for the three choices in order are bounded below by
#eq(447)[$ 0.05288, quad 0.11420, quad 0.04126. $]
The estimates (444)–(445) give (432)–(434) with strict slack. This proves Theorem 40. #fin

As a comparison of ordinary sizes only, the same integrals give
#eq(448)[#smallfrm[$ j(9)/(j(16.45)-j(9))>1.0045, quad
 j(9.8)/(j(12.48)-j(9.8))>3.0514. $]]
These ratios concern single integers. For observed pairs, (432)–(434) prove only
#eq(449)[#smallfrm[$ U_9/V_(16.45,9)>0.814, quad
 U_(9.8)/V_(12.48,9)>2.567. $]]
Thus a transfer of the ratios in (448) with a sufficiently small relative loss would suffice, but substituting them directly for the ratios in (449) would assume the overlap estimate under investigation.
#pagebreak()
== Checking the discarded terms

The identities (385)–(387), (412) and (441) were checked in both orientations on 65,536 consecutive starts above each of $2^16$, $2^20$, $10^10$ and $10^13$. The two extra integers on each side were included when factoring the translates. Powers were compared as integers after clearing denominators in the exponents.

Here are the results for $X=10^13$. The two last columns are the two discarded counts before applying their signs and coefficients in (441).
#v(5pt)
#align(center)[#table(columns:(auto,auto,auto,auto,auto,auto,auto),align:right,stroke:none,inset:(x:6pt,y:5pt),
table.hline(stroke:.6pt),
[$h$],[$r$],[$s$],[$U$],[$V$],[$[H,D_s]_h$],[$[H,D_r-D_s]_h$],
table.hline(stroke:.45pt),
[$-2$],[16.45],[9],[866],[657],[10],[103],
[$-2$],[12.5],[9.8],[911],[370],[13],[38],
[$-2$],[12.48],[9.8],[911],[231],[13],[18],
[$+2$],[16.45],[9],[843],[656],[13],[100],
[$+2$],[12.5],[9.8],[886],[366],[17],[36],
[$+2$],[12.48],[9.8],[886],[225],[17],[19],
table.hline(stroke:.6pt))]
#v(5pt)
The change between the last two cutoffs at either orientation is unusually large on this interval. The reason can be checked exactly from
#eq(450)[$ 11^(312/25)<10^13<11^(25/2). $]
Thus the integer eleven, as a possible least prime factor, is admitted at $r=12.5$ but excluded at $r=12.48$. This effect changes the sign of $U-3V$ at both orientations in the table. These short intervals check the identities only. They do not supply the unbounded sequence required in Theorem 40.
#pagebreak()
= A test beyond the least prime

We distinguish the information in a least-prime calculation from the extra information in a marked divisor. We first give a model for the least-prime inequalities. This is a positive measure on prime and composite labels, without the requirement that the labels arise from a single sequence of integers. It helps locate the precise limitation of those inequalities.

On the range of exponents $1/27<=t<=1/2$ put
#eq(451)[$ dif m(t)=M(t) (dif t)/t, quad m(\{P\})=1 $]
with a separate prime atom $P$. The notation for a set and its indicator is interchangeable. The set $R_z$ for $2<=z<=27$ consists of the prime atom and the exponents $t>1/z$. In particular
#eq(452)[$ m(R_z)=b_+(z) $]
by (273), or by distinguishing the least prime in (283).

*Proposition 41.* There is a symmetric nonnegative measure $J$ on ordered pairs of these labels with $J(P,P)=0$ having all of the following properties.

- For every nonnegative bounded composite source $F$, the endpoints in (376) with level one half hold for $J(F,R_z)$ with $f=m(F)$ and without an error. For the prime source the same holds at level $4/7$.
- The prime-neighbor density on the composite labels is bounded above by the two least-prime tests in (395).
- For every composite source $F$ as above,
#eq(453)[$ m(F)<=J(F,P)<=1.32 m(F). $]
For every such pair $F,G$,
#eq(454)[$ 0.8976 m(F)m(G)<=J(F,G)<=m(F)m(G). $]

Only the displayed marginal and least-prime inequalities are asserted. The construction need not satisfy tests involving another specified prime of the same integer.
#pagebreak()
== The construction

For $1/10<=t<=1/2$ put
#eq(455)[#smallfrm[$ R(t)=min(0.32 M(t),U(t)-M(t)), quad I=integral_(1/10)^(1/2) R(t) (dif t)/t. $]]
The second entry of the minimum is nonnegative. Up to $2/7$ this follows from monotonicity of the upper linear sieve function and (348), since $(lambda/t)-1<1/t-1$. Above $2/7$ use $U=4M$. The numerical bound we use is $I>1.0007$.

Define the real function $e$ by $e(P)=-1$, $e(t)=0$ below $1/10$ and $e(t)=R(t)/(I M(t))$ elsewhere. On composite labels $0<=e<=0.32$ and its integral is one. Define
#eq(456)[#smallfrm[$ J(F,G)=m(F)m(G)-m(e F)m(e G). $]]
The kernel $1-e(x)e(y)$ is nonnegative, vanishes at $(P,P)$ and lies between $0.8976$ and one on two composite labels. This proves (453)–(454), and the construction gives $(1+e(t))M(t)<=U(t)$.

Write $l'(z)=l'_z$ for the lower prime coefficient as in (388). If $z>=10$, $m(e R_z)=0$. For $2<=z<=10$ set $d(z)=-m(e R_z)>=0$. We claim
#eq(457)[$ d(z)<=b_+(z)-l'(z). $]
For $z<=7/2$ the lower coefficient is zero, and $d(z)<=1$. For $7/2<=z<=10$ we integrate from $1/10$ to $1/z$ using the bound on $R(t)$. By (273), the derivative of $b_+(1/t)-l'(1/t)$ with respect to $log t$ in the interior of this range is
#eq(458)[#smallfrm[$ (b_+(lambda/t-1)+b_-(lambda/t-1))/(lambda-t)-M(t). $]]
#pagebreak()
The derivative dominates $R(t)/I$, while the starting difference at $1/10$ is nonnegative by (348) and monotonicity of the linear sieve functions. This proves (457). Since $J(P,R_z)=b_+(z)-d(z)$, the prime upper and lower estimates follow, with $d(z)=0$ for $z>=10$.

For a composite source of positive mass,
#eq(459)[#smallfrm[$ J(F,R_z)/m(F)=b_+(z)+d(z) m(e F)/m(F). $]]
The lower estimate follows from $d(z)>=0$. For $z>=10$ the upper estimate follows again by monotonicity, and for $2<=z<=10$ we use
#eq(460)[$ u_z-b_+(z)-0.32 (b_+(z)-l'(z))>0.009. $]
Here $u_z$ is the upper coefficient at level one half. This completes the proof of Proposition 41 subject to the two numerical checks.

For the first check, on the grid $G=126000$ from page 138 use the lower endpoint bound for $M$ in the first argument of (455). For the second take the lower bound on the numerator in (419) by reversing the endpoint choices, divide by $lambda-t$, then subtract the upper bound on $M$. Take the minimum with $3M$ and the first argument, clipping negative lower estimates at zero. Beyond $2/7$ only the first argument is needed. Weight each cell by $1/(i+1)$ and round down at $10^(-10)$ as before. The sum exceeds $1.00078$.

For (460), use mesh $1/10000$ and bound the $b_+$ and $b_-$ terms separately with their respective monotonicities. The minimum of the resulting lower bounds exceeds $0.00921$. #fin

The measure can also be extended to full lists of factor exponents by using the ordinary simplex distribution conditional on each least exponent. The kernel (456) would still give (453) for every nonnegative composite selection. We next derive a restriction that rules this out.
#pagebreak()
== A marked prime need not be the least

Use the fixed exponents
#eq(461)[$ tau=0.11, quad alpha=0.135, quad beta=0.225 $]
and let $j(n)$ count distinct prime divisors in $(X^alpha,X^beta]$. In this section write $R(x)=R_(1/x)$ for roughness through $X^x$. Define a signed weight on composites by
#eq(462)[$ W(n)=2(R(alpha)(n)-P(n))-j(n) R(tau)(n). $]
On our interval it vanishes at every prime. Write $W_+,W_-$ for its nonnegative parts, $W=W_+-W_-$. For a bounded weight $F$ of this type let $m(F)$ denote its ordinary limiting mass in units of $X/L$. These masses exist by the prime product simplex integrals. Repeated prime factors among rough inputs give a negligible contribution.

*Theorem 42.* At each sign of the shift, for all sufficiently large $X$,
#eq(463)[#smallfrm[$ (2T+[W,P]_h)/Z>m(W)+1.7398, quad m(abs(W))<4.8644. $]]
In particular, if $T=0$ on a sufficiently large dyad then at least one of the inequalities
#eq(464)[#smallfrm[$ [W_+,P]_h>1.357 m(W_+) Z, quad
 [W_-,P]_h<0.643 m(W_-) Z $]]
holds at that orientation. This excludes the extension of (453) to the marked observations in (462).

Indeed, if both statements in (464) fail, then $[W,P]_h/Z<=m(W)+0.357 m(abs(W))$. Since $0.357 dot 4.8644<1.7366$, we have in that case the stronger conclusion $T>0.0016 Z$. Thus simultaneous failure of (464) on unbounded dyads would suffice for infinitude.
#pagebreak()
== Sieve evaluation at the marked factor

For $x=tau,alpha$ put
#eq(465)[$ G_x=integral_alpha^beta b_+((1-t)/x)/(1-t) (dif t)/t. $]
The ordinary mass of $j R(x)$ is $G_x$. To see this, prescribe the marked prime $q$ and count the remaining factor $n/q$ with all primes above $X^x$. The marked prime already exceeds that cutoff. Sum over $q$ by the prime number theorem and (283)–(287). This calculation counts each eligible prime divisor once as required.

For the marked rows next to a prime, the upper estimate we need is
#eq(466)[#smallfrm[$ [j R(tau),P]_h/Z<=U_*+o(1), $]]
#eq(467)[#smallfrm[$ U_*=integral_alpha^beta
 (b_+((lambda-t)/tau)+b_-((lambda-t)/tau))/(lambda-t) (dif t)/t. $]]
Apply (349)–(357) to one prescribed prime in each exponent interval, reversing orientation if necessary. The sifting exponent is $tau$ throughout. We have $beta<2/7$ and $(lambda-beta)/tau>3$. Thus both the prescribed slot and the residual sieve satisfy the required strict bounds before taking the limiting integrals. In particular this step does not require a level beyond $4/7$.

Write $A_0=b_+(1/alpha)-1$ and $L_0=l'_(1/alpha)$. By the lower prime estimate at cutoff $alpha$ and the upper bound (466),
#eq(468)[$ (2T+[W,P]_h)/Z>=2L_0-U_*-o(1). $]
Here the term $2T$ restores the primes excluded in (462), up to the bounded orientation error. On the other hand $m(W)=2A_0-G_tau$. Subtracting gives the excess
#eq(469)[$ 2(L_0-A_0)-U_*+G_tau-o(1). $]
The crucial difference from (395) is that the lower sifting limit $tau$ permits a factor smaller than the marked prime.
#pagebreak()
== The cost of repeated marks

On a composite counted by $R(alpha)$ one has $abs(2-j)=2-j+2(j-2)_+$. Below that roughness threshold the only possible contribution is $-j$. Consequently
#eq(470)[#smallfrm[$ m(abs(W))=2 A_0+G_tau-2G_alpha+2m(R(alpha)(j-2)_+). $]]
For all nonnegative integers $j$, $(j-2)_+<=binom(j,3)$. Prescribe an unordered triple of marked primes. Since $3 beta<1$ their product leaves a nonempty factor. The rough density at the remaining scale is bounded above in units of $1/L$ by
#eq(471)[$ 0.57/alpha $]
because its Buchstab argument is at least $(1-3beta)/alpha>2$ and the Buchstab function is bounded by $0.57$ above two. For the latter bound on $2<=t<=3$ use $1+log(t-1)<=0.57 t$, checked at the maximum of the difference, $t=1+1/0.57$. For $t>=3$ integrate the delay equation starting at three and proceed by intervals of length one.

By reciprocal prime summation this gives
#eq(472)[#smallfrm[$ m(R(alpha)(j-2)_+)<=0.57/(6alpha) (log(beta/alpha))^3 <0.09390. $]]
The factor six removes ordering. This is an upper bound for the full cost even if a row admits several distinct marked triples.

For the numerical integrals in (465) and (467) use the mesh $1/140000$ as on page 122 and the outward bounds already obtained for $b_+,b_-$. On $[t,t']$ one uses the value at the smaller argument for a lower bound on $b_+$ and the value at the larger argument for a lower bound on $b_-$. Bound the two denominator factors independently. Reverse the choices for upper bounds. Grid endpoints in the arguments of the functions are rounded outwards.
#pagebreak()
This yields
#eq(473)[#smallfrm[$ A_0<3.15898, quad L_0>4.10774, quad G_alpha>2.12443, $]]
#eq(474)[#smallfrm[$ 2.60725<G_tau<2.60743, quad U_*<2.76489. $]]
Equations (469) and (470) now give (463) with strict margins. This proves Theorem 42. #fin

== A composite-only version

One may test the same obstruction without using a primality condition at the other end. Set
#eq(475)[$ C_*=C_(26.219,14), quad K_*=C_*+P. $]
This choice differs slightly from (404). Using (396) at this pair of thresholds gives
#eq(476)[$ 0.99975<G^-<=G^+<1.00017. $]
The masses $W_+,W_-$ are bounded weights on fixed products specified by their prime exponents. The ordered prime proof of (371) therefore applies to them separately. In particular
#eq(477)[#smallfrm[$ abs([W,K_*]_h/Z-m(W))<=0.00025 m(abs(W))+o(1). $]]
Since $[W,P]_h=[W,K_*]_h-[W,C_*]_h$, the first part of (463) gives
#eq(478)[$ 2T>[W,C_*]_h+1.7385 Z $]
for sufficiently large $X$. Here we used $1.7398-0.00025 dot 4.8644>1.7385$.

Thus a sufficient lower estimate at either shift on arbitrarily large dyads is
#eq(479)[$ [W,C_*]_h>=-1.737 Z. $]
Every nonzero summand on the left has two composite positions. In particular it would suffice to show that the negative bias in these integer counts is smaller than the stated constant. This sign information is additional to the sieve estimates used above.
#pagebreak()
= Separating the least prime from a marked prime

We first examine whether prescribing a second factor improves (467). Use the notation of (461), $lambda=4/7$, and write $x$ for the exponent of a least prime $r$ and $t$ for that of a marked prime $q$. The two ranges are
#eq(480)[$ tau<x<=alpha<t<=beta. $]
Define, for $v>=1$,
#eq(481)[#smallfrm[$ H(v)=b_+(v)+b_-(v), quad K(v)=b_+(v)-b_-(v). $]]
Set $K(v)=0$ below one. For fixed $t$ let
#eq(482)[#smallfrm[$ U_t(z)=H((lambda-t)/z)/(lambda-t), quad
 L_t(x)=K((lambda-t-x)/x)/(lambda-t-x). $]]

*Proposition 43.* At the leading coefficients of the two linear sieves,
#eq(483)[$ U_t(tau)-integral_tau^alpha L_t(x) (dif x)/x=U_t(alpha). $]
Thus estimating the entire marked population from above and removing the contribution of the smaller least prime by its lower sieve gives exactly the direct upper coefficient for the remaining population.

*Proof.* For $v>3$, (273) gives $H'(v)=K(v-1)/(v-1)$. For $1<v<=3$ the derivative is zero and $K(v-1)=0$. Throughout the ranges in (480), $lambda-t>2 alpha$. Consequently
#eq(484)[$ (dif U_t(x))/(dif log x)=-L_t(x). $]
Integration proves (483). The right side of (483) is the upper coefficient for requiring absence of factors through $X^alpha$ while prescribing $q$. The coefficients at $tau$ were used on page 150. We check below that the integral can indeed be supplied by the lower sieve on the prescribed pair. #fin
#pagebreak()
== The two prescribed slots in the lower estimate

For each prime neighbor fix the marked factor $q$. If the marked integer is rough through $X^tau$ but fails roughness through $X^alpha$, its least prime $r$ is unique. Require no prime below $r$ and prescribe $r,q$. The normalized ordinary reciprocal weights on the two selected primes tend to $dif x dif t/(x t)$, with the sieve cost measured separately.

The lower coefficient is zero where $t+3x>=lambda$. On compact rectangles in the other region, put the two prescribed slots into intervals with upper exponents $x_1,t_1$. Take remaining level exponent $lambda-t_1-x_1-delta$ and sift through the lower endpoint of the least-prime interval. Then subtract extra divisors in the least-prime interval. This gives a lower bound on the required count.

For the latter subtraction, count one additional prime in the same interval as $r$. After fixing a sufficiently fine mesh, the product of the three prescribed primes has exponent at most $beta+2alpha=0.495$. Upper sieve the remaining cofactor and the prime translate through a sufficiently small fixed power of $X$. These are two linear forms with distinct forbidden roots away from the prescribed primes and two. In units of $Z$ the cost is bounded by a constant times the product of the three reciprocal prime sums. The two copies of the same interval thus give a total tending to zero with the mesh. A repeated prime dividing the input twice costs $o(Z)$ by direct counting, even with the bounded number of marks.

For the factorization in (357) use two prescribed slots, placing the larger first. In logarithmic units any two capacities with sum slightly below $lambda$ accommodate them successively, because
#eq(485)[$ 2t_1<=0.45<lambda, quad t_1+2x_1<=0.495<lambda. $]
The remaining capacities fit the sieve boxes of pages 117–119. The prime supports of the two slots and the lower sifting range are disjoint.
#pagebreak()
This yields $L_t(x)$ after taking limits in the order on page 119. Exhausting the positive region by rectangles suffices by nonnegativity. The same upper calculation at $alpha$ is allowed when the remaining ratio lies between two and three, since the sifting exponent is then still less than half of the remaining level. This verifies the sieve interpretation of (483).

The split therefore requires genuinely joint information to improve the bound. We now remove the dependence on the empirical least-prime counts altogether. The construction uses a triangular system on the actual integers of one dyad. It is independent of the marked estimates in [7].

= Exact centering within each least-prime class

Use an integer $X$ and the interval $I=(X,2X]$. For this section both endpoints must be in $I$. Put
#eq(486)[#smallfrm[$ L=log X, quad l=log L, quad Y=exp(l^2), quad
 B=sqrt(X)exp(-3l^4), quad Q=(2X)^(1/3). $]]
All comparisons are for sufficiently large $X$, so $Y<Q<B$. Let $R_z(n)$ indicate $P^-(n)>z$ on $I$. Here the subscript is the cutoff itself. Denote by $P$ the prime indicator on $I$ and by $S=R_B-P$ the remaining population. Put
#eq(487)[$ pi_I=sum_I P, quad s=sum_I S, quad Z_0=SS pi_I^2/X. $]
Every member of $S$ is a product of two primes above $B$, allowing a square. For functions on $I$ write
#eq(488)[$ [F,G]=sum_(n,n+2 in I) F(n)G(n+2), quad T=[P,P]. $]

For each prime $p$ in $(Y,B]$ let $I_p$ be the integers in $I$ with least prime factor $p$. Write $N_p=\# I_p$ and, for primes $p<q<=B$, let $N_(p q)$ count the integers in $I_p$ divisible by $q$. A prime factor is recorded once even if it occurs to a higher power.
#pagebreak()
Define the numbers $g_p$ in decreasing order of the primes by
#eq(489)[$ g_p=1-sum_(p<q<=B) (N_(p q)/N_p) g_q. $]
They are rational numbers determined by single-integer divisor counts. The lower bound on $N_p$ is proved on page 157. For $n in I$ set
#eq(490)[#smallfrm[$ G(n)=R_Y(n)(1-sum_(Y<p<=B,p divides n) g_p), quad
 D(n)=R_B(n)-G(n). $]]
At each $n in I_p$ the value of $D$ is the sum of the weights of prime factors larger than $p$ through $B$, less its actual average in $I_p$. Thus
#eq(491)[$ sum_(n in I_p) D(n)=0 quad "for every " p in (Y,B]. $]
For $p>Q$ the cofactor must be a single prime above $B$, since $p>B$ is excluded, $p^3>2X$ and $X/p>=X/B>B$. Hence $g_p=1$ and $D$ vanishes there. It also vanishes on $R_B$ and outside $R_Y$. In particular $D$ is supported on composites whose least prime lies in $(Y,Q]$.

*Theorem 44.* For every fixed $A>0$ one has
#eq(492)[$ [G-P,G-P]=T-SS (pi_I^2-s^2)/X+O_A(X L^(-A)). $]
The exactly centered weights satisfy
#eq(493)[$ [D,D]=T-Z_0+O((X l^4)/L^3). $]
In particular it suffices on arbitrarily large dyads to establish
#eq(494)[$ [D,D]>=-Z_0+X/L^(5/2). $]
In (493)–(494) each nonzero term belongs to a pair of composites with a specified least prime on each side. In each of these least-prime classes the score has exactly zero mean, without any postulate about the distribution of its factors.
#pagebreak()
== Bounds for the triangular system

For $Y<p<=Q$ we have
#eq(495)[#smallfrm[$ N_p gg X/(p log p), quad N_(p q) ll X/(p q log p) quad (p<q<=B). $]]
Indeed, if $p<=X^(1/4)$, the cofactor interval has length $X/p>=p^3$. The lower linear sieve through $p$ at level $(X/p)^(9/10)$ has ratio at least $2.7$, giving the first estimate. If $p>X^(1/4)$ count prime cofactors, using $X/p>p$ and comparability of $log(X/p)$ and $log p$.

For the second estimate write $n=p q r$. We have $r>X/B^2>1$, and a solution requires $r>=p$. Thus if any solution exists then $X/(p q)>=p/2$. Upper sieve on the remaining integer through $p^(1/10)$ at level $p^(1/2)$ proves (495). The same lower estimate for $N_p$ holds up to $B$ by counting prime cofactors for all $p>X^(1/4)$, since $B^2<X$.

In particular there is an absolute constant $C$ such that
#eq(496)[$ abs(g_p)<=1+C sum_(p<q<=B) abs(g_q)/q. $]
Descending induction bounds the right side by $product_(p<q<=B)(1+C/q)$, as is seen by expanding the product according to its smallest selected prime. By Mertens' theorem,
#eq(497)[$ max_p abs(g_p)+max_(n in I) abs(D(n)) ll L^C $]
with a possibly increased constant. The analogous estimate holds for $G$. This polynomial control is important for using a distribution estimate with an arbitrary logarithmic saving. Neither positivity nor a smooth variation of the $g_p$ is assumed.

Finally, (490)–(491) give the exact ordinary sum
#eq(498)[$ sum_I G=sum_I R_B=pi_I+s. $]
#pagebreak()
== A short divisor expansion with the right ordinary sum

Put $J=ceil(l^2)$. Truncate inclusion and exclusion for $R_Y$ at $J$ distinct primes. Multiply by the parenthesis in (490) and write the resulting function as
#eq(499)[$ G_0(n)=sum_(d divides n) a_d. $]
The moduli are squarefree and each is either a product of at most $J$ primes through $Y$, or one such product times a single prime in $(Y,B]$. The representations are unique. Hence $abs(a_d) ll L^C$, and the support satisfies
#eq(500)[$ d<=B Y^J<=sqrt(X)exp(-l^4). $]
By the adjacent Bonferroni bounds the absolute error before multiplication is at most the number of subsets of $J+1$ small primes dividing the input. Its sum on $I$ is bounded by
#eq(501)[$ X/(J+1)! (sum_(p<=Y) 1/p)^(J+1)+Y^(J+1). $]
This saves arbitrary powers of $L$, since the sum in parentheses is $O(log l)$ and $log(Y^(J+1))=O(l^4)$. Thus, for every fixed $A$,
#eq(502)[$ sum_I abs(G-G_0) ll_A X L^(-A). $]
The same replacement in any bracket with $G,G_0,P$ or $S$ at the other position is allowed. For $G_0$ use the bound $O(L^C d_2(n))$ and the fourth divisor moment followed by interpolation between the first and fourth moments. Endpoint terms cost $X^(o(1))$.

Counting multiples of each $d$ gives the calibration
#eq(503)[$ sum_d a_d/d=(pi_I+s)/X+O_A(L^(-A)) $]
by (498), (500) and (502). This calibration uses the actual list counts from (489). It remains to compare the two shifted local densities with the ordinary density.
#pagebreak()
== Local products for the displacement two

Set
#eq(504)[#smallfrm[$ V_0=product_(p<=Y)(1-1/p), quad
 H_0=1-sum_(Y<p<=B)g_p/p, quad
 SS_Y=2product_(2<p<=Y)(1-1/(p-1)^2). $]]
Then $SS_Y=SS+O(1/Y)$. In evaluating reciprocal sums we may complete the small-factor products, with a loss saving any fixed logarithmic power. Indeed the absolute tail is bounded by the exponential-series tail with parameter $O(log l)$ at degree $J$, times logarithmic powers by (497). The same calculation holds with reciprocal totients at odd primes.

Consequently
#eq(505)[#smallfrm[$ sum_d a_d/d=V_0 H_0+O_A(L^(-A)), quad
 sum_(d " odd") a_d/ph(d)=SS V_0 H_0+O_A(L^(-A)). $]]
In the second formula the small-prime product is $product_(2<p<=Y)(1-1/(p-1))=SS_Y V_0$. The shift is allowed at two for an odd prime source. At larger primes the replacement of $1/(p-1)$ by $1/p$ costs $O(L^C/Y)$.

The Chinese remainder theorem gives, for the two integer positions,
#eq(506)[#smallfrm[$ [G,G]/X=sum_((d,e) divides 2) a_d a_e/lcm(d,e)+O_A(L^(-A)). $]]
The absolute rounding cost follows by squaring the support length in (500). On completing the small-prime sums in (506), the product is
#eq(507)[$ 1/2 product_(2<p<=Y)(1-2/p)=SS_Y V_0^2. $]
For clarity the truncation error here is also negligible. When one divisor is prescribed, the reciprocal cost of the other is bounded by twice its independent absolute reciprocal sum, since common divisors in (506) divide two. Thus the same absolute exponential tails suffice.
#pagebreak()
The remaining double product is $H_0^2$ up to $O(L^(2C)/Y)$, since a common large prime cannot divide the difference two. Using (503)–(507) gives
#eq(508)[$ [G,G]=SS (pi_I+s)^2/X+O_A(X L^(-A)). $]

== The mixed comparisons

For each of $F=P,S$ we claim, in both orientations,
#eq(509)[$ [G,F]=SS (pi_I+s)/X sum_I F+O_A(X L^(-A)). $]
For $P$, apply Bombieri–Vinogradov to the odd moduli in (500) and residues $2$ or $-2$, allowing a loss $L^C$ in the coefficients. The endpoint adjustment is harmless, and (505) gives the main coefficient. Even moduli cannot occur since the prime is odd.

For $S$ the required distribution theorem has the same range as (500). To verify it directly, write $S$ as half the count of ordered prime products with both factors above $B$, adjusting for squares. The cost of squares in the sum over moduli is at most $X^(1/2+o(1))$ by the divisor bound on the shifted integer. Use the character argument of pages 124–126, with both variable lengths between $B$ and $2X/B$. The upper conductor dyads in (373) now have $R<=sqrt(X) exp(-l^4)$. Thus the three terms in (374) are replaced, apart from fixed logarithmic powers, by
#eq(510)[$ X exp(-l^4), quad X^(3/4+o(1)), quad X/L^K $]
with $K$ arbitrarily large. The small conductors are handled by Siegel–Walfisz on a single prime and the coprimality correction by (372) with $B$ as the minimum prime. This proves (509).

Expanding $[G-P,G-P]$ by (508) and (509) gives (492). Similarly, since $D=R_B-G$ and $R_B=P+S$, we obtain
#eq(511)[$ [D,D]=[R_B,R_B]-SS (pi_I+s)^2/X+O_A(X L^(-A)). $]
#pagebreak()
== The terminal interval of two-prime products

For $n$ counted by $S$ the smaller factor lies between $B$ and $sqrt(2X)$. In particular its reciprocal prime mass is $O(l^4/L)$, by the prime upper bound on each dyadic interval. The prime number theorem on the remaining factor therefore gives
#eq(512)[$ s ll X l^4/L^2. $]
For the joint count, majorize $R_B$ at the other position by avoidance of primes through $X^(1/10)$. Apply the upper linear sieve with source $S$ at level $X^(1/3)$, using the progression estimate just proved. This gives
#eq(513)[$ [S,R_B]+[R_B,S] ll s/L+X L^(-5) ll X l^4/L^3. $]
The only local conditions in this application are at odd primes below $X^(1/10)$, all coprime to the products in the source. Equations (512) and (513) in (511) prove (493), and (494) follows since $l^4/sqrt(L)$ tends to zero. #fin

A useful feature of (511) is its exact treatment of the last interval. Its contribution has not been assigned a sign by assuming any equidistribution of primes at an individual semiprime. The difference $[R_B,R_B]-T$ counts only pairs with at least one such product. If a finer error is required one can instead keep (492), whose left side is a count on composites with the weight $S-D$.

The conditional mean (491) removes a specific degree of freedom in the comparisons of pages 146–148. For any collection of coefficients $a_p$ one has exactly
#eq(514)[$ sum_(Y<p<=Q) a_p sum_(n in I_p) D(n)=0. $]
Thus even knowing an arbitrary bias separately for every actual least prime does not prescribe the correlation of the residuals. We next measure how much of it could result from the individual counts on the two progressions making up each row.
#pagebreak()
= The observed means on the two progressions

For distinct primes $p,q$ in $(Y,Q]$ let $calL_(p q)$ consist of the starts $n,n+2 in I$ with $p divides n$ and $q divides n+2$. Its length is
#eq(515)[$ N_(p,q)^*=X/(p q)+O(1) gg X^(1/3). $]
We distinguish this length from the single-integer incidence in (489). Define two lists on this progression by
#eq(516)[#smallfrm[$ a_n=D(n) bold(1)_(P^-(n)=p), quad
 b_n=D(n+2) bold(1)_(P^-(n+2)=q). $]]
Both lists include their zeroes. Denote their sums by $A_(p q)$ and $B_(p q)$, their means by $bar(a)_(p q)$ and $bar(b)_(p q)$.

*Theorem 45.* With some absolute $C$, the marginal sums satisfy
#eq(517)[$ sum_(p!=q)(abs(A_(p q))+abs(B_(p q))) ll X L^C /sqrt(Y). $]
In particular if $V$ denotes the sum over all these rows of
#eq(518)[$ sum_(n in calL_(p q)) (a_n-bar(a)_(p q))(b_n-bar(b)_(p q)), $]
then
#eq(519)[$ V=T-Z_0+O(X l^4/L^3). $]

This is a sum of observed centered products at displacement two. The estimate (517) concerns the individual lists, even with arbitrary choices of which rows to retain. It does not prescribe the order in which entries of the two lists are matched.

*Proof.* We refine the two-label argument of [6, pp. 64–65]. Here the coefficient depends on the observed counts in (489), which can vary with the prime. We first isolate that dependence.
#pagebreak()
Write $n=p r$ at the first position. For $P^-(r)>p$ the entry in (516) is
#eq(520)[$ (g_p-1)+H(r), quad
 H(r)=sum_(Y<ell<=B,ell divides r) g_ell. $]
Cases with $p divides r$ can be dropped at total absolute cost $O(X L^C/Y)$ by the square count and (497), since each first entry has at most $O(L)$ possible labels on its translate. The same bound applies to their contributions to the principal means below. Thus we need only two fixed coefficient sequences in $r$, the constant function and $H$, with outside factors bounded by a fixed power of $L$.

In dyads $p asymp P_0$ and $q asymp Q_0$ put $M=X/P_0$. For any coefficient $c(r)$ supported on $1<=r<=3M$ and independent of both labels define
#eq(521)[#smallfrm[$ E_(p q)(c)=sum_r c(r)(bold(1)_(p r equiv -2 mod q)
 -bold(1)_(q divides.not r)/(q-1)). $]]
For fixed $q$, the unit residues of $p$ map injectively to the required residues of $r$. Each residue of $p$ occurs at most $O(1+P_0/Q_0)$ times. Parseval on the units therefore gives
#eq(522)[#smallfrm[$ sum_p abs(E_(p q)(c))^2 ll (1+P_0/Q_0)/Q_0
 sum_(chi mod q,chi!=chi_0) abs(sum_r c(r)chi(r))^2. $]]
All these nonprincipal characters are primitive. Sum over $q$ and apply the multiplicative large sieve [4], giving
#eq(523)[#smallfrm[$ sum_(p,q) abs(E_(p q)(c))^2 ll
 (1+P_0/Q_0)/Q_0 (M+Q_0^2) sum_r abs(c(r))^2. $]]
It remains to restore the constraints on $r$ that depend on $p$.
#pagebreak()
Use the two coordinates $r$ and $P^-(r)$, with the value for one placed at the top of the second range. Each of the conditions $p r in I$ and $P^-(r)>p$ is an interval condition on a single coordinate for fixed $p$. Decompose the resulting rectangle into $O(L^2)$ products of binary intervals from the usual repeated bisection of integer ranges. The endpoint condition $p r+2 in I$ can be included in the first coordinate.

For each row use Cauchy's inequality on its selected rectangles. Extend the resulting sum of squares to all the binary rectangles and use (523) on the fixed coefficient restricted to each such rectangle. Each $r$ lies in at most $O(L^2)$ rectangles when counted over all levels. Thus the last squared norm in (523) summed over rectangles costs at most $O(M L^C)$. This proves (523) with the varying restrictions and a fixed logarithmic loss, including the outside factors in (520).

The square of the resulting sum of absolute errors on the dyad is bounded by $X^2 L^C$ times
#eq(524)[$ 1/P_0+1/Q_0+Q_0^2/X+(P_0 Q_0)/X ll 1/Y. $]
Indeed multiply the square sum by $O(P_0 Q_0)$ and use $M=X/P_0$.

For the principal term of (521) the sum without the coprimality restriction vanishes by (491), up to the omitted squares and two endpoints. Removing the condition $q divides.not r$ costs at most $O(X L^C/Y)$ in total, since each $r$ has $O(L)$ possible prime divisors $q>Y$ and the weight is $1/(q-1)$. The two endpoints cost at most a logarithmic power by the same divisor and harmonic bounds. Summation of (524) over the dyads proves the estimate in (517) for $A_(p q)$. Interchanging the two positions replaces $-2$ by two in (521) and proves the other estimate.
#pagebreak()
The sum of the uncentered products over the rows equals $[D,D]$. Every nonzero product has a unique pair of least primes. The two primes are different because they exceed two and cannot both divide the difference. Subtracting the observed means changes the sum by
#eq(525)[#smallfrm[$ sum_(p!=q) (A_(p q) B_(p q))/N_(p,q)^*, quad
 sum_(p!=q) abs((A_(p q) B_(p q))/N_(p,q)^*) ll X L^C/sqrt(Y). $]]
This follows from (517) and the pointwise bound on the means in (497). Since $sqrt(Y)=exp(l^2/2)$, the error saves every logarithmic power. This proves (519). #fin

== What a finite number of prime pairs would force

If the twin pairs are finite, for every sufficiently large $X$ one has
#eq(526)[$ V/Z_0=-1+O(l^4/L). $]
In particular this conclusion cannot be reproduced by matching the two observed lists independently within each progression. The mean of (518) under a uniform permutation of the second list is exactly zero in every row.

One can quantify this distinction. Take independent uniform permutations on the rows, writing $V^*$ for the resulting sum. With the two centered lists on a row denoted by $a'_n,b'_n$ its contribution to the variance is
#eq(527)[$ ((sum_n (a'_n)^2)(sum_n (b'_n)^2))/(N_(p,q)^*-1). $]
Indeed at different indices the mean of the product of two permuted entries is the negative of their mean square divided by the length minus one. Sum this formula using the fact that each centered list has sum zero. By (497) and (515) the total variance is $O(X L^C)$, since the sum of the row lengths is at most $O(X L^2)$. Chebyshev's inequality gives
#eq(528)[$ Prob(abs(V^*)>=Z_0/2) ll L^C/X. $]
These random matchings are not the arithmetic matching. The estimate isolates an issue with the order of entries at the fixed displacement.
#pagebreak()
== Exact finite checks of the centering

We tested the recursion with smaller artificial cutoffs satisfying $Y<(2X)^(1/3)<B<sqrt(X)$. The table gives the number of nonempty least-prime classes in (489), the number of nonempty progressions in (515), and the two signed sums before and after subtracting the observed row means. Numerical values are rounded to four decimal places after exact rational computation.

#v(4pt)
#align(center)[#table(columns:(auto,auto,auto,auto,auto,auto,auto),align:right,stroke:none,inset:(x:6pt,y:6pt),
table.hline(stroke:.6pt),
[$X$],[$Y$],[$B$],[Classes],[Rows],[$[D,D]$],[$V$],
table.hline(stroke:.45pt),
[4,096],[3],[53],[14],[30],[1.0874],[1.3956],
[16,384],[5],[101],[23],[56],[−0.3034],[0.0403],
[65,536],[7],[211],[43],[110],[2.3116],[2.1975],
table.hline(stroke:.6pt))]
#v(5pt)

Each prime in a list was counted once regardless of multiplicity. In each of the 80 classes the conditional sum in (491) was exactly zero. The 196 row calculations verified the signed correction in (525), including its direction. In a separate check, enumeration of all permutations for sample lists of lengths two through seven gave exactly (527).

The change of sign in the second line illustrates that centering by the observed row means is a further operation after (491). The negligible size of (525) is an asymptotic conclusion with the cutoffs (486), not a finite identity with value zero.

At this stage an estimate such as $V>=-Z_0+X/L^(5/2)$ on a sequence of arbitrarily large dyads would suffice. The prediction for the permutation mean is insufficient for that purpose.
#pagebreak()
= A nonnegative count on longer progressions

There is a different way to treat the marks. We give unit weight to a specified occurrence of a prime other than the least one. This loses the exact centering in (491), but it permits a one-sided estimate after deleting every short progression. Both integers will have at least three prime factors. We use no comparison at a level exceeding one half.

All parameters in this section are local. Fix $k$ and $b$ as in the table below and put
#eq(529)[$ a=1/(2k), quad z(t)=(1/2-t)/k, quad t_p=(log p)/L. $]
For $n in I=(X,2X]$ define the integer
#eq(530)[#smallfrm[$ D(n)=\#\{p " prime":p divides n, a<t_p<=b,
 quad X^(z(t_p))<P^-(n)<p\}. $]]
Use the same cutoff $X$ at both positions. If $D(n)>0$ then $n$ has a factor $r=P^-(n)$ and a strictly larger factor $p$, both at most $X^b$. Since $r p<=X^(2b)<X$, at least one more factor occurs, counted with multiplicity. Thus
#eq(531)[$ X^(z(b))<P^-(n)<=(2X)^(1/3), quad 0<=D(n)<=2k $]
for large $X$. Every summand counts one mark, with no sign or fractional weight.

For the two parameter choices let $c$ be the exponent of the largest retained product of least factors.
#v(3pt)
#align(center)[#table(columns:(auto,auto,auto,auto),align:center,stroke:none,inset:(x:12pt,y:6pt),
table.hline(stroke:.6pt),
[Choice],[$k$],[$b$],[$c$],
table.hline(stroke:.45pt),
[I],[8],[0.499],[0.44],
[II],[7],[0.49],[0.50],
table.hline(stroke:.6pt))]
The lower exponents $z(b)$ are $1/8000$ and $1/700$ respectively. These small fixed cutoffs require correspondingly large scales.
#pagebreak()
== The two counts

For distinct primes $p,q$ between $X^(z(b))$ and $(2X)^(1/3)$ with $p q<=X^c$, let $calL_(p q)$ consist of
#eq(532)[#smallfrm[$ n,n+2 in I, quad n equiv 5 mod 6, quad p divides n, quad q divides n+2. $]]
Its size $N_(p q)$ is $X/(6p q)+O(1) gg X^(1-c)$. Use the lists
#eq(533)[#smallfrm[$ a_n=D(n)bold(1)_(P^-(n)=p), quad
 b_n=D(n+2)bold(1)_(P^-(n+2)=q). $]]
These include zeroes. Let $A_(p q),B_(p q)$ denote their sums. Define
#eq(534)[#smallfrm[$ J_c=sum_(p,q) sum_(n in calL_(p q)) a_n b_n, quad
 Q_c=sum_(p,q) (A_(p q)B_(p q))/N_(p q). $]]
The second count is the mean of the first after independently permuting the second list in every retained row. Put $kappa=2 SS/3$ and $Z=SS X/L^2$.

*Theorem 46.* For sufficiently large $X$, the two comparisons are
#eq(535)[$ T>=J_(0.44)-kappa Q_(0.44)+0.021 Z quad "(I)", $]
#eq(536)[$ T>=J_(0.50)-0.88 Q_(0.50)+0.146 Z quad "(II)". $]
In particular either $J_(0.44)>=kappa Q_(0.44)$ in I or
#eq(537)[$ 25 J_(0.50)>=22 Q_(0.50) quad "(II)" $]
on unbounded scales suffices for infinitude.

Here $T$ counts prime pairs with both entries in $I$. The comparison in II asks for a lower bound on an actual count relative to the observed marginal data of these same rows. The estimate (536) gives the other direction under finiteness.
#pagebreak()
== Removing the least mark

For $n in I$ write $R(x)$ for avoidance through $X^x$. Define
#eq(538)[#smallfrm[$ G(n)=R(a)(n)-sum_(a<t_p<=b,p divides n) R(z(t_p))(n). $]]
We have the exact identity
#eq(539)[$ D=R(b)-G. $]
Indeed if the least prime lies in the marked band, it is present in the sum in (538) since $z(t_p)<a$. In that case $R(a)-R(b)$ subtracts this one occurrence. If the least prime lies below or above the band no such subtraction is made.

Denote by $m(F)$ the limiting mass of $F$ in units of $X/L$. Use $W(t)=b_+(t)/t$ as on page 114. Since $1/b$ lies between two and three, put
#eq(540)[$ d=log((1-b)/b), quad m(R(b))=1+d. $]
For the other terms we have
#eq(541)[#smallfrm[$ m(G)=2k W(2k)-integral_a^b W((1-t)/z(t))/z(t) (dif t)/t, $]]
#eq(542)[$ m(D)=1+d-m(G). $]
To prove (541), first partition the fixed interval $[a,b]$ by exponent. For each prime in a piece, count the cofactors in the dyad divided by that prime. Their minimum factor is tested at the varying limit $X^(z(t_p))$. The cutoff is below the marked prime throughout. Use the rough number law derived on pages 95–96, or bound between the two endpoints of each piece before refining. Its ratio argument stays in a fixed compact interval of $[1,infinity)$, since $b<1/2$ is fixed. Mertens' theorem finishes the reciprocal summation.

Every nonempty list in (533) now uses the same mark rule as (538) except for the least prime. This permits a comparison using one sifting operation on each nonnegative source.
#pagebreak()
== Comparison against one source

For $F=R(b)$ or $D$ define
#eq(543)[#smallfrm[$ I_k=integral_a^b 1/z(t) (dif t)/t
 =2k log(((k-1)b)/(1/2-b)), quad
 E_k=(2k+I_k) (2 rho(k-1))/k, $]]
Here $rho$ is the Dickman function. The antiderivative in (543) is $2k log(t/(1/2-t))$. At $a=1/(2k)$ the ratio in this logarithm is $1/(k-1)$. We claim that in either orientation
#eq(544)[$ abs([F,G]/Z-m(F)m(G))<=m(F) E_k+o(1). $]

Both sources are nonnegative. Their progression estimates of the form (371) hold up to any fixed level below one half. For $R(b)$ use the prime theorem in progressions and the product proof on pages 124–126. For $D$ all prime factors exceed $X^(z(b))$, a fixed positive power, and the multiplicity is bounded by (531). At a fixed rank order the prime slots and impose (530). Its boundaries are linear inequalities in the logarithms. In the mesh proof of page 132, a boundary $P^-(n)=X^(z(t_p))$ restricts one prime to a relative interval of length $O(L^(-J))$ after fixing the other. The reciprocal sum over that slot is $O(L^(-J)+X^(-z(b)))$ as in (400). The marked prime and the least prime are different. This handles the boundary error and leaves a free prime on each separated box. There are only boundedly many ranks for fixed parameters. Repeated primes may be removed at a power saving by the same divisor estimate as on page 124.

For the first term in (538) use the linear sieve at level tending to one half, giving ratio $k$. In the integral term first fix a small exponent interval $(t_0,t_1]$ for the marked prime. The level exponent left after prescribing it is $1/2-t_1-delta$, and the two limiting cutoffs for the sift are $z(t_0)$ and $z(t_1)$. Use them in the appropriate directions.
#pagebreak()
The sifting primes lie below the marked prime, so each modulus determines the mark. Thus the progression errors are admissible by (371). Use fixed intervals, let $delta$ decrease to zero and then refine the intervals. Since $z(b)>0$, the limiting ratio is $k$ throughout.

For clarity define
#eq(545)[$ L_k=W(k)-rho(k-1)/k, quad U_k=W(k)+rho(k-1)/k. $]
For the unmarked part the normalized coefficients lie between $2k L_k$ and $2k U_k$. For the marked part the bounds before subtraction are $I_k L_k$ and $I_k U_k$, in each case per unit of source mass. This follows from (348). For any $v>=k$, $W(v)$ also lies between $L_k$ and $U_k$ by the monotonicities of the sieve functions. All arguments of $W$ on the right of (541) are at least $k$. The difference of the bounds for each term thus covers its difference from the ordinary value in (541). This proves (544).

== The complete count before cutting the rows

Set $J=[D,D]$. Expand only once at each orientation,
#eq(546)[$ J=[R(b),R(b)]-[G,R(b)]-[D,G]. $]
There is no signed source on the right of either use of (544). The mass identity is
#eq(547)[#smallfrm[$ (m(R(b))+m(D))m(G)=(1+d)^2-m(D)^2. $]]

Every entry counted by $R(b)$ is prime or a product of two primes above $X^b$ for large $X$. The second population has mass $d$. Use it as the source in each orientation and upper sieve the other entry at the sixth root. By (376) the coefficient is at most four. Therefore
#eq(548)[$ [R(b),R(b)]<=T+(8d+o(1))Z. $]
In this upper bound a pair of two products can be included twice.
#pagebreak()
Combining (544)–(548) gives
#eq(549)[#smallfrm[$ (J-T)/Z<= m(D)^2-(1-6d+d^2)
 +(1+d+m(D))E_k+o(1). $]]
The total $J_c$ is at most $J$ because all deleted terms are nonnegative. To exploit this fact, the part of the reference $Q_c$ that was deleted needs a separate upper bound.

== The product of the two observed counts

Let $f_p$ denote the sum of $D(n)$ over the dyad with $P^-(n)=p$. For the two parameter choices we have
#eq(550)[#smallfrm[$ sum_(p,q) abs(A_(p q)-f_p/(2q))+
 sum_(p,q) abs(B_(p q)-f_q/(2p))=o(Z). $]]
Both sums run over the retained rows. We explain the extra conditions in applying the proof of (517).

On writing $n=p r$ with $p$ the least factor, each contribution to $D$ comes from a prime $v$ dividing $r$ with
#eq(551)[$ max(p,X^a,X^(1/2)/p^k)<v<=X^b. $]
Cases with $p$ dividing $r$ cost $O(X^(1-z(b)))$ up to logarithms by the square count. The varying constraints are the interval for $r$, the test $P^-(r)>p$, and the lower endpoint in (551). Use three binary decompositions instead of two on page 164, with the third coordinate $v$. A given $r$ occurs with bounded multiplicity by (531). At each triple of binary levels the sum of the squared coefficient norms is $O(X/P_0)$ on a dyad $p asymp P_0$, since the number of candidate marks for each $r$ is bounded. The loss over all levels is logarithmic. Fix the class of $p$ modulo six to include the required class of $r$ in the coefficients. The same proof works on the other argument with residue one modulo six.
#pagebreak()
In (524) both label sizes are between fixed multiples of $X^(z(b))$ and $(2X)^(1/3)$, so the sum of absolute errors saves a power. It remains to halve the unrestricted label counts to account for the residue modulo six.

For fixed least prime $p$, order the remaining factors strictly, discarding repeats. On the squarefree part fix all but the last prime. Each mark in (551) leaves either the ordinary ordered interval for the last prime or a subinterval determined by (551). The last prime exceeds $X^(z(b))$. The prime number theorem in the two reduced classes modulo six gives the factor $1/2$ with arbitrary logarithmic accuracy after summing, since the reciprocal sum of the fixed products costs at most a logarithm. The same argument applies after shifting by two. The extra coprimality mask and the change from $q-1$ to $q$ cost a power saving by summing over divisibility by $q>X^(z(b))$. This proves (550).

Put
#eq(552)[#smallfrm[$ P_c=L^2/X^2 sum_(p!=q,p q<=X^c) f_p f_q. $]]
Since the row averages are bounded by $2k$ and $f_p ll X/p$, (550) permits both replacements in (534). Replacing each denominator by $X/(6p q)$ costs $O(1)$ per row, hence $O(X^(2/3))$ in total. We obtain
#eq(553)[$ kappa Q_c/Z=P_c+o(1). $]
In particular the multiplier $kappa$ is necessary. The observed means incorporate the classes modulo six, whereas the full comparison includes the local density corrections at all primes.

The excluded diagonal in (552) is negligible by $sum_p f_p^2 ll X^2/X^(z(b))$. Without the product restriction the limit of (552) is therefore $m(D)^2$. The remaining loss concerns only pairs of large least factors.
#pagebreak()
== The deleted region

Let $x=log p/L$ be the least exponent at the first position and $y$ the corresponding exponent at the second. In the deleted region $x+y>c$ both exponents are at least $c-1/3-o(1)$ by (531). This exceeds $a$ in both choices. Thus at such an origin the small condition in (530) is automatic, and every prime divisor greater than the least and at most $X^b$ is counted. Enlarge this upper limit to $X^(1/2)$.

In the limiting single-input measure in units of $X/L$, an upper density in the least exponent is
#eq(554)[#smallfrm[$ H(x)=integral_x^(min(1/2,1-2x))
 b_+((1-x-t)/x)/(x t (1-x-t)) dif t, $]]
on $c-1/3<=x<=1/3$, and zero elsewhere for this calculation. In fact prescribe the least prime and one larger prime, with exponents $x,t$. Their reciprocal measures are $dif x/x$ and $dif t/t$. Since $x+t<=5/6$ in the limit there must be a further factor, rough through the least prime. This gives $1-x-t>=x$ and by (283)–(287) the last factor in (554). No symmetry factor is needed since the smaller prime is the least one and the other is distinguished.

For a rigorous limiting upper bound, discard repeated factors at a power saving and partition both exponent ranges into fixed intervals. Bound the cofactor count on boxes crossing $1-x-t=x$ by the ordinary upper sieve at a sufficiently small fixed power. This is uniform since $1-x-t$ stays bounded below. The total mass of boundary boxes then tends to zero by reciprocal prime summation. Off the boundary use the ordinary rough count and refine. This also handles the small change between $X^(1/3)$ and $(2X)^(1/3)$. Consequently
#eq(555)[#smallfrm[$ m(D)^2-P_c<=J(c)+o(1), quad J(c)=
 integral_(x+y>c) H(x)H(y) dif x dif y. $]]
#pagebreak()
We use the following numerical upper bounds,
#eq(556)[$ J(0.44)<0.952, quad J(0.50)<0.235. $]
Here are details of the enclosure. First bound $b_+$ from above through ten on a grid of mesh $1/M$, $M=50000$. Use (273) and monotonicity of the delayed numerator. For an upper increment from index $i$ to $i+1$ starting at $i>=2 M$, divide the upper numerator at $i+1-M$ by $i-M$ and round upwards in multiples of $10^(-12)$.

Take $N=30000$. For $N(c-1/3)<=i<=N/3$, bound the integral of $H$ on the $i$th cell by the following sum over integers $i<=j<=min(N/2,N-2i)$,
#eq(557)[#smallfrm[$ F_i=sum_j (N overline(b)_+((N-i-j)/i))/(i j (N-i-j-2)). $]]
In this formula the upper numerator uses the next grid point at or above its argument. Indeed $x>=i/N$, $t>=j/N$, and $1-x-t>=(N-i-j-2)/N$ in a cell. Multiply by the area $1/N^2$ to obtain the summand. Include boundary cells in full.

Round each summand upwards on the same integer scale as before, then form the upper sum
#eq(558)[$ sum_(i+k'>=c N-1) F_i F_(k'). $]
It is less than $0.951752$ and $0.234151$ respectively. The restriction in (558) includes every cell that can meet $x+y>c$. This proves (556).

The use of a product of ordinary densities in this step concerns only (552). The estimate on the actual overlap in the deleted region was its nonnegativity. No equidistribution of actual products in those short progressions is needed.
#pagebreak()
== Completing the two comparisons

The numerical bounds needed for the single sieves are
#eq(559)[$ rho(6)<0.000020, quad rho(7)<0.000001. $]
For example start with one on $[0,1]$ and use $t rho(t)=integral_(t-1)^t rho(v) dif v$. On a mesh $1/20000$ the upper value at index $i>20000$ is the sum of the previous 20,000 upper values divided by $i$, rounded up to the next multiple of $10^(-20)$. This is an upper enclosure by monotonicity. The two values obtained are below $0.000019658$ and $0.000000875$.

By (545) and the bounds for Euler's constant, $0.561<W(t)<0.562$ for $t>=7$. This follows since the interval in (545) contains both $W(t)$ and $exp(-gamma_"E")$ and has length $2rho(k-1)/k$ at $k=7$. Thus
#eq(560)[$ m(D)<=1+d+0.562 I_k-0.561 dot 2k. $]
In I we have $d<0.00401$, $I_k<130.54$, and $m(D)<65.392$. In II the bounds are $d<0.04001$, $I_k<79.571$, and $m(D)<37.905$. Finally $kappa<0.88022$ by retaining the primes through $131072$ in its defining product. All omitted factors are below one.

It follows from (549), (553) and (555) that
#eq(561)[#smallfrm[$ (T-J_c+kappa Q_c)/Z>=
 1-6d+d^2-(1+d+m(D))E_k-J(c)-o(1). $]]
For I the right side before the vanishing error exceeds $0.02104$. For II, to replace $kappa$ by $0.88$, subtract at most
#eq(562)[$ (1-0.88/0.88022) m(D)^2+o(1) $]
when $kappa>=0.88$. For smaller $kappa$ no subtraction is needed.
#pagebreak()
For II the margin after this adjustment exceeds $0.1466$ before the vanishing error. This proves (535)–(536). #fin

== An unconditional lower estimate in the second case

For choice II and all sufficiently large $X$,
#eq(563)[$ J_(0.50)>0.8748 Q_(0.50). $]
We give the lower estimate separately because it requires an upper bound on the actual deleted pairs, for which the product of masses in (555) does not suffice.

Each deleted pair has one least prime above $X^(1/4)$. The other least prime exceeds $X^(1/6)/2^(1/3)$ by (531). Denote by $D_t$ the restriction of $D$ to least primes above $X^t$ on this page. At $t=1/4$ all contributing integers have exactly three factors with multiplicity for sufficiently large $X$, apart from a negligible set of rank four. In fact a fourth factor would require all four to have size within a fixed factor of $X^(1/4)$. The ordinary mass of that set tends to zero by (283) and its pair count with a rough translate is $o(Z)$ by (376). Each rank-three entry has at most two marks. Hence
#eq(564)[$ m(D_(1/4))<=2 b_3(4)<0.2945, $]
using $b_3(4)=b_+(4)-1-log 3$. The grid on page 122 gives the last inequality. Similarly
#eq(565)[$ m(D_(0.30))<=2 b_3(10/3)<=1/18. $]
For (565) shift the two integration variables in (286) down by one and bound the integrand by one on a triangle of side $1/3$.

When the selected least exponent on the first side is at most $0.30$, the opposite one must exceed $0.20$. Thus it carries at most three marks apart from negligible endpoint ranks. For a larger selected exponent the opposite side carries at most four marks, up to the corresponding endpoint rank at one sixth.
#pagebreak()
For these endpoint assertions, the ordinary mass of rank five above the fifth root and rank six above a fixed multiple of the sixth root tends to zero. Apply (376) to that source with a rough translate at the fourth root, or use the weaker upper sieve through a fixed smaller power. All weights are bounded. We may therefore charge three marks on the other side for every row counted by (564) and one additional mark for the smaller set in (565).

Sieve the other position at level approaching one half, through $X^(1/6)/2^(1/3)$. The limiting upper coefficient is four. Counting both orientations gives
#eq(566)[#smallfrm[$ (J-J_(0.50))/Z <=
 8(3 dot 0.2945+1/18)+o(1)<7.513. $]]
In the opposite direction to (549), drop the nonnegative term $[R(b),R(b)]$ in (546). Equations (544) and (547) give
#eq(567)[#smallfrm[$ J/Z>=m(D)^2-(1+d)^2-(1+d+m(D))E_k-o(1). $]]
For II we have $m(D)>37.81$ by (540)–(542), $I_k>79.57$ and the bounds on $W$. Also $(1+d+m(D))E_k<0.021$. Combining with (566), (553) and $P_c<=m(D)^2+o(1)$ gives
#eq(568)[#smallfrm[$ J_(0.50)/Q_(0.50)>=
 kappa (1-((1.04001)^2+0.021+7.513)/(37.81)^2)-o(1). $]]
The denominator is positive for large $X$ by (555)–(556). The same finite product as on page 176, with the tail bounded below by one minus $sum_(n>=131072) 1/n^2$, gives $kappa>0.8802$. Substitution proves (563). #fin

The remaining difference between the sufficient ratio and this lower bound is $0.0052$. It is a difference of two bounds, with no assertion that it describes the actual deficit.
#pagebreak()
== Finite enumeration and interpretation of the ratio

We checked the identities with two independent enumerations on the first 65,536 integers above $X$, taking both entries inside that interval. For these toy ranges we imposed the exclusion of two and three explicitly at every roughness test. At sufficiently large $X$ this is automatic. Prime power cutoffs were compared by integer arithmetic.

One enumeration factored every integer in the interval and indexed the starts by the primes dividing the two arguments. The other used the Chinese remainder theorem to generate each progression (532) and evaluated both lists along it. We required agreement on the length, the two sums and the sum of products in each nonempty row. We also checked (539) and (546).
#v(4pt)
#align(center)[#table(columns:(auto,auto,auto,auto,auto,auto),align:right,stroke:none,inset:(x:8pt,y:5pt),
table.hline(stroke:.6pt),
[$X$],[Choice],[Rows],[$J$],[$J_c$],[$Q_c$],
table.hline(stroke:.45pt),
[$2^26$],[I],[766],[6,137],[5,993],[6,206.299],
[$2^26$],[II],[1,788],[5,949],[5,909],[6,135.191],
[$2^30$],[I],[2,586],[8,508],[8,405],[8,556.650],
[$2^30$],[II],[4,954],[8,253],[8,241],[8,385.772],
[$2^34$],[I],[6,176],[10,613],[10,524],[10,681.634],
[$2^34$],[II],[8,666],[10,321],[10,301],[10,466.708],
table.hline(stroke:.6pt))]
#v(5pt)
The last column was computed as a rational sum and rounded for display. The finite ratios cannot be extrapolated to full dyads. In particular the smallest sifting powers in (529) are below two at these scales. The question in (537) concerns the actual alignment in (532) for the original cutoffs as $X$ tends to infinity.
#pagebreak()
= A sharper estimate on the deleted pairs

In this section use choice II of (529)–(534) throughout. We improve the lower estimate (563) for the same $J_(0.50),Q_(0.50)$. The main change is to use an additional prime divisor on the side with the smaller least factor.

Write
#eq(569)[$ W=(J-J_(0.50))/Z, quad H=[R(b),R(b)]/Z, $]
#eq(570)[$ m=m(D), quad I_*=m^2-P_(0.50), quad kappa=2 SS/3. $]
Here $I_*$ depends on $X$. All quantities have the normalization of (549)–(553). The sign of the two losses can be read directly from (546). There is a real $e_X$ with
#eq(571)[$ abs(e_X)<0.021 $]
for all sufficiently large $X$, such that
#eq(572)[#smallfrm[$ J_(0.50)/Z=H-(1+d)^2+m^2-W+e_X, $]]
#eq(573)[#smallfrm[$ kappa Q_(0.50)/Z=m^2-I_*+o(1). $]]
In particular $W$ is the deletion in the actual count, while $I_*$ is the deletion from the normalized product of the two ordinary masses.

*Theorem 47.* For all sufficiently large $X$,
#eq(574)[$ 0.2275<I_*<0.235, quad W<1.974, $]
#eq(575)[$ J_(0.50)>0.87845 Q_(0.50). $]
With the additional convolution estimate [14, Proposition 4.4], we obtain
#eq(576)[$ W<1.440, quad J_(0.50)>0.87878 Q_(0.50). $]

We prove the ordinary and the additional estimates separately. The proof of (575) requires no distribution level above one half.
#pagebreak()
== The actual mass of the ordinary product removed

Let $H_b(x)$ denote the function in (554) with $b=0.49$ replacing the upper cutoff $1/2$ in the inner integral. Then
#eq(577)[#smallfrm[$ I_*=integral_(x+y>1/2) H_b(x) H_b(y) dif x dif y+o(1). $]]
In fact both least exponents in the omitted region exceed $1/6-o(1)$ by (531). Thus the lower sifting condition in (530) and the lower bound on the marked prime are automatic there. The argument of page 174, retaining the actual upper cutoff on the marked prime, gives the limit by the same boxes from below as well as from above. The boundary has measure zero. This is a calculation on single integers throughout.

We use the upper bound in (556). For a lower sum take $M=50000$, $N=30000$, and the lower directed recurrence for $b_+$ as in (273). For an interval starting at $i/N$ retain only complete cells starting at $j/N$ with
#eq(578)[$ i+1<=j<min(0.49 N,N-2i-2). $]
A lower estimate for the mass of each such cell is
#eq(579)[#smallfrm[$ (N b^"lo"_+((N-i-j-2)/(i+1)))/((i+1)(j+1)(N-i-j)). $]]
The numerator uses the grid point at or immediately below its argument. Round the recurrence and each cell contribution down at multiples of $10^(-12)$. In multiplying the resulting lower cell sums keep indices $i,k$ with $i+k>=N/2$. The resulting sum is greater than $0.227609$. This proves the first pair of inequalities in (574).

In particular there is a strictly positive contribution of the deleted region to the ordinary product. Comparing only the two upper estimates for the losses would not provide this gain in the lower ratio.
#pagebreak()
== Orienting an actual deleted pair

For a deleted pair with nonzero weight denote the larger least exponent by $x$. Call that integer the origin and write the opposite integer as $m$. Either orientation is possible. If $y$ is the least exponent of $m$, then
#eq(580)[$ 1/4<x<=1/3+O(1/L), quad 1/2-x<y<=x. $]
Repeated prime factors may be discarded at cost $o(Z)$ by the square estimate, since both least exponents exceed $1/6-o(1)$. Similarly, origins of rank four cost $o(Z)$ by (564) and the argument preceding it. The origin is therefore a product of three distinct primes and has weight at most two.

For $1/4<x<1/3$, an upper density in $x$ for the ordinary mass of such weighted origins is
#eq(581)[$ F(x)=2/(x(1-x)) log((1-2x)/x). $]
Indeed, after fixing the least prime the other two factors form a semiprime with limiting coefficient $b_2((1-x)/x)=log((1-2x)/x)$. Apply reciprocal prime summation and the bound two for the mark count. This gives (581) on each fixed subinterval, with a vanishing error in prime units.

We can omit origins near $1/4$ and $1/3$ first. Sifting the translate only through $X^(1/7)$ and using the bound $2k$ on its marks shows by (376) that their cost tends to zero in units of $Z$ as the neighborhoods shrink. It is therefore enough to work with $x$ in compact subintervals of $(1/4,1/3)$.

Put $v=1/2-x$ and let $j$ be the number of prime factors of $m$. It lies between three and five for large $X$ on these subintervals. Every factor is greater than $X^v$ and at least one is at most $X^x$. We give two different majorants for $D(m)$.
#pagebreak()
== Charging the marks at the other position

In the first bound count prime factors in $(X^v,X^x]$. We have
#eq(582)[$ D(m)<=2 sum_(p divides m,v<t_p<=x)1. $]
For $j=3$ one such prime suffices. For $j>=4$ there must be at least two, since just one would force total exponent greater than $v+3x=1/2+2x$, bounded away from one on the fixed compact subinterval. Since $D(m)<=j-1<=4$, this proves (582).

In the second bound put $w=0.445$ and take all the factors below $X^w$. Then
#eq(583)[#smallfrm[$ D(m)<=2/(3w-1) sum_(p divides m,v<t_p<=w) (w-t_p)+O(1/L). $]]
Indeed $sum (w-t_p)_+>=j w-1-O(1/L)$, since $m<=2X$. Also
#eq(584)[$ 2(j w-1)-(j-1)(3w-1)=(j-3)(1-w)>=0. $]
The error in (583) is paid only on the original pairs. There are $O(Z)$ such pairs by the ordinary upper sieve on both positions through a fixed small power. The resulting total error is $o(Z)$.

In either majorant, after choosing the new prime of exponent $t$, we keep the requirement that $m$ have no factor through $X^v$, relaxing it when necessary. The two majorants may be used on different origin intervals. We choose the smaller *integrated* bound for each $x$, which does not require taking a pointwise minimum of the individual weights at $t$.

The factor in (582) is important near $x=1/4$, where its interval of summation has vanishing length. Formula (583) uses more of the restriction on the sum of all exponents near the other end.
#pagebreak()
== The ordinary level

On an exponent box with marked prime of exponent $t$ on $m$, the remaining level for a linear upper sieve approaches $1/2-t$. We can use its cube root as the sifting limit since
#eq(585)[$ (1/2-t)/3<= (1/2-v)/3=x/3<v<=t. $]
Thus the marked prime is separate from the sifting primes. The upper coefficient per unit of origin mass and per unit of reciprocal marked prime mass is $2/(1/2-t)$. More precisely take the largest exponent in a fixed interval for $t$ and reduce the remaining level by a small fixed amount. The modulus is the new prime times the sifting divisor, with a unique split. Use (371) on the rank-three origin and pass to the limit as on page 171.

For (582) and (583) respectively the resulting upper coefficients per unit of origin mass are
#eq(586)[#smallfrm[$ C_1(x)=4 integral_v^x (dif t)/(t(1/2-t)), quad
 C_2(x)=4/(3w-1) integral_v^w (w-t)/(t(1/2-t)) dif t. $]]
In applying the estimates on a box of origins use its outer endpoints to enlarge the prime intervals and reduce the sifting limit if necessary. Riemann summation is valid since all denominators stay away from zero. By (581), including the two orientations,
#eq(587)[$ W<=2 integral_(1/4)^(1/3) F(x) min(C_1(x),C_2(x)) dif x+o(1). $]
The right side before the vanishing error is below $1.97395$. We give the enclosure on page 189.

== An additional distribution input

We now improve (582) alone. Use the triply well-factorable convolution estimate of Pascadi [14, Proposition 4.4], in the explicit range of that proposition. The next pages verify its application to a triple at the origin and a prescribed prime on the other side.
#pagebreak()
For $1/6<=t<=1/3$ define
#eq(588)[#smallfrm[$ lambda(t)=cases(
 3/5 & 1/6<=t<0.18,
 (1+t)/2 & 0.18<=t<=1/4,
 1-3t/2 & 1/4<t<=4/15,
 3/5 & 4/15<t<=1/3). $]]
We claim that the coefficient $2/(1/2-t)$ in the proof of (582) can be replaced by $2/(lambda(t)-t)$ under [14]. We may omit small neighborhoods of the finitely many endpoints in (588) and of $t=x$. Their contributions tend to zero by the single marked ordinary estimate in (585) integrated over those neighborhoods. We retain fixed margins in what follows. Since $lambda(t)<=5/8$ and $t>=1/6$, the cube root of the remaining level is below both $X^t$ and $X^v$.

Write the origin as the product of its least prime of exponent $x$ and the product of its two other primes. Enlarge the origin weight to two as in (581). Use ordered slots and separate the least prime from the other slots on a fine relative mesh as in (400). The sequence in the first variable is then the prime indicator on an interval, supported above a fixed power, with the Siegel–Walfisz property in [14, Definition 4.3]. The remaining coefficient is bounded, and can be normalized to modulus at most one. We impose the product constraint by the same mesh, leaving the first prime coefficient untwisted.

Write $d_1,d_2,d_3$ for the logarithmic sizes of the three groups of modulus slots. The inequalities needed in [14, (4.15)], with fixed slack, are
#eq(589)[#smallfrm[$ d_1<x, quad 2x+d_2+2d_3<1, quad
 2x+5d_2+2d_3<2. $]]
We handle the interval separation and coefficient conditions on page 188. We first describe the allocation on one box.
#pagebreak()
== Allocating the prescribed prime and the sieve primes

For the proof let $lambda=lambda(t)$. Take a small fixed $delta>0$ below the geometric margins of the box. Use upper sieve boxes from [12] as on pages 117–119 with remaining level exponent $L_0=lambda-t-10delta$. The central exponents $s_1>=dots>=s_j$ of the prime slots satisfy
#eq(590)[$ sum_(i<r)s_i+3s_r<=L_0 quad (r " odd"). $]
The inequality with $2s_r$ holds at every index by the previous odd index. The small initial weight and the width of the sieve slots can be made to cost less than $delta$ by choosing the auxiliary sieve parameter sufficiently small after $delta$ is fixed.

Select the second group to have sum $d_2$ in the range
#eq(591)[$ 2lambda-1<=d_2<=(2-2lambda)/3 $]
before the small losses. Fill the first group to at most $x-2delta$. The third group has capacity
#eq(592)[$ max(0,lambda-d_2-x-2delta). $]
For a positive capacity these choices give strict slack in the last two tests of (589) from $2lambda-d_2<=1$ and $2lambda+3d_2<=2$. If the expression inside the maximum is negative the third group is empty. In this case it suffices that $2x+d_2<1$ and $2x+5d_2<2$. Both are strict on our compact ranges for $d_2<=4/15$.

When $0.18<=t<=4/15$ put the prescribed slot alone in group two. In each of the two middle cases in (588), $d_2=t$ satisfies (591). The sum of the remaining capacities is at least $lambda-t-4delta$. Thus the unused slots fit by the prefix inequality from (590). The same reasoning applies below after assigning an initial segment of the sieve slots, provided the prescribed prime has already been placed.
#pagebreak()
In the two outer ranges $lambda=3/5$. Place the prescribed prime in group one. If $t<0.18$, also place $s_1$ there when it exists. This fits since
#eq(593)[$ x-t>1/2-2t>=(3/5-t)/3. $]
If $t>4/15$, no initial sieve slot is required in group one. In either case put the next sieve slots in descending order into group two until their sum reaches $1/5$ or the list ends.

We check the upper endpoint $4/15$ in (591). When $t>4/15$, the residual exponent is below $1/3$. The first two slots sum to at most $2/9$. At a third-slot crossing the sum is at most
#eq(594)[$ (1/3+2 dot (1/5))/3<4/15 $]
by the cubic test at three. At any later crossing the last increment is at most $1/15$ since three preceding slots in the group have sum below $1/5$.

When $t<0.18$ the first slot of group two is $s_2$. Now $L_0<13/30$. A crossing by the third slot of group two is covered by
#eq(595)[#smallfrm[$ s_2+s_3+s_4<=s_2+2s_3<=3/5 (2s_2+3s_3)<=3/5 L_0<4/15, $]]
using $s_2>=s_3$ and (590) at three. This bound also covers a crossing at $s_3$ by omitting $s_4$. A crossing at $s_2$ is impossible since $s_2<=L_0/3$. For a later crossing use the bound $1/15$ as before.

If the list ends before reaching $1/5$ then group three is empty and the last two inequalities of (589) have strict slack. Otherwise allocate the remaining slots by (592) and the prefix inequality. This proves the claim on the three capacities.
#pagebreak()
== Applying the convolution estimate

Choose fixed compact subranges as on page 185, then a sufficiently small $delta$, and a sufficiently fine fixed mesh for the exponents. This allows the upper endpoints of the modulus sizes and the critical endpoints of the source size to be used in (589), keeping strict margins. The residual level comes from a prescribed prime outside the sifting interval. Separate the slots in the upper sieve as on pages 117–119. Delete the repeated large sieve primes by (356), and average disjoint color assignments on the remaining slots. For each coloring the products in all three groups determine their slots, because the small initial coefficient has prime factors below the slots and the prescribed prime is above them. Each grouped coefficient is therefore bounded by one.

For the origin use a further mesh of relative width $1+L^(-J)$ on each of the three prime variables. Delete boxes meeting an ordering boundary as in (400) and boxes crossing a product endpoint. The latter cost $O(X L^(-J)+1)$ inputs before the divisor losses. In the error terms the number of congruence tests at one input is at most a fixed divisor power of its translate. This still permits arbitrary logarithmic savings by Cauchy's inequality and the divisor moments, taking $J$ large after fixing the sieve parameter. The same holds for the reciprocal principal sums. We can thus restrict the product interval without a large twist on the Siegel–Walfisz variable.

Each source prime interval fits the hypothesis of [14, Definition 4.3], by the prime number theorem in progressions for logarithmically small moduli and trivial counting for larger moduli. Excluding primes of an extra integer costs at most its divisor count. The small-prime support restriction in [14] holds since $x>1/4$. Split the modulus groups and the second source variable into dyads. With these choices [14, Proposition 4.4] applies with fixed residue $2$ or $-2$, with a sufficiently small loss parameter in (4.15) there. The arbitrarily large logarithmic saving covers the mesh and dyadic costs. Removing coprimality from the principal term costs a power saving by (372), since every origin factor is above the fourth root.
#pagebreak()
This gives the claimed upper estimate with total exponent approaching $lambda(t)$. Take the limits as on page 119, and finally restore the removed boundary strips via (585). The higher-level analogue of (587), here using only (582), is
#eq(596)[#smallfrm[$ W<=2 integral_(1/4)^(1/3) F(x)
 (4 integral_(1/2-x)^x (dif t)/(t(lambda(t)-t))) dif x +o(1). $]]

== Directed integrals and the ratio

We describe the quadrature for (587) and (596). Use $N=120000$, with all the breakpoints in (588) on the grid. In the origin cell $[i/N,(i+1)/N]$ bound $F$ above by its value at $i/N$. Both the logarithm and the reciprocal of $x(1-x)$ in (581) decrease. Use the series of page 10 with argument $(N-3i)/(N-i)$ and fourteen terms plus a geometric tail for the logarithm.

For the inner integrals take $x=(i+1)/N$ to enlarge the ranges. In a cell $[j/N,(j+1)/N]$ bound each positive denominator below separately. For instance for (596) the upper increment is
#eq(597)[$ (4N)/(j (m_j-j-1)), $]
where $m_j$ is the floor of $N$ times the infimum of $lambda$ in the cell interior. For (583) use the left endpoint for the numerator $w-t$. Round the increments and each upper mass of an origin cell upwards to multiples of $10^(-14)$. The three upper sums using (582) alone at the ordinary level, (587), and (596), respectively, are below
#eq(598)[$ 2.07982, quad 1.97395, quad 1.43990. $]
This proves the claimed bounds on $W$.

For the last step we use $kappa>0.880214$, by the same Euler product calculation as on page 178 extended through one million.
#pagebreak()
In (572) use $H>=0$ and the bounds on $d$ and $m$ from pages 176–178. For $C=1.974$ or $1.440$, according to the input, we get
#eq(599)[#smallfrm[$ J_(0.50)/Q_(0.50)>=
 0.880214 (1-((1.04001)^2+0.021+C-0.2275)/(37.81^2-0.235))-o(1). $]]
The two constant expressions exceed $0.878459$ and $0.878788$, respectively. This proves Theorem 47. #fin

== What an estimate of the deletion can achieve

Let $delta_0=1-0.88/kappa$. The exact comparison before one-sided estimates, up to the indicated error, is
#eq(600)[#smallfrm[$ (J_(0.50)-0.88 Q_(0.50))/Z
 =H-W-(1+d)^2+delta_0 m^2+(1-delta_0)I_*+e_X+o(1). $]]
Using $0.880214<kappa<0.88022$, $0.04000<d<0.04001$, $37.81<m<37.905$ and (571), (574) yields
#eq(601)[#smallfrm[$ H-W-0.528<(J_(0.50)-0.88 Q_(0.50))/Z<H-W-0.466. $]]
The margins here matter in interpreting the numerical ratio. Even an upper estimate of zero for the deleted mass would not make the lower bound from (600) reach zero by using $H>=0$. The missing information is a lower bound on $H-W$ or an estimate of the marked overlap that bypasses this expansion.

By (548), $H<=T/Z+8d+o(1)$. In particular when $T=0$, $H<0.321$ for large $X$. The upper inequality of (601) is consistent with the sign required by Theorem 46 in that case. The change in the lower ratio does not remove this dependence.
#pagebreak()
== Retaining the center of the sieve bounds

We finish with a smaller sufficient ratio for the same choice II, using the ordinary distribution level only.

*Corollary 48.* For sufficiently large $X$ one has
#eq(602)[$ T>=J_(0.50)-0.8799 Q_(0.50)+0.006 Z. $]
In particular $10000 J_(0.50)>=8799 Q_(0.50)$ on arbitrarily large dyads suffices.

*Proof.* The argument of (544) used the full difference between the two endpoints of the linear sieve. Its midpoint is $W(7)$ in the notation of (545), where $W(t)$ with an argument denotes Buchstab's function. Every argument from (541) is at least fourteen. Thus the loss per unit in (545) can be replaced by
#eq(603)[$ rho(6)/7+abs(W(7)-W(10))+rho(9)/5. $]
Indeed the sieve radius is $rho(6)/7$. Both $W(10)$ and each $W(v)$ with $v>=14$ lie between $L_10$ and $U_10$ of (545), which differ by $rho(9)/5$.

We have the enclosures
#eq(604)[#smallfrm[$ 0.56145947<W(7),W(10)<0.56145949, quad rho(9)<10^(-8). $]]
For the last inequality extend the calculation of (559). For the first two bounds integrate $b_+'(t)=W(t-1)$ from two onwards on a mesh of size $1/N$ with $N=20000$. Use the trapezoidal rule on each cell, with the upper and lower endpoint enclosures carried through separately. The derivative of $W$ on $t>2$ is $(W(t-1)-W(t))/t$, so $abs(W')<=1$ there. On $1<t<2$ use $W(t)=1/t$. Differentiating once more gives $abs(W'')<=3$ in the interiors of the unit intervals, since $0<=W<=1$.
#pagebreak()
No cell crosses an integer internally. It suffices to allow $N^(-3)$ for the integration error in each increment. Round all divisions outwards at multiples of $10^(-20)$. At $i>=2N$ the two endpoint values before averaging and multiplying by $1/N$ use the already computed values of $b_+$ at indices $i-N$ and $i+1-N$, divided by their respective arguments. This gives (604).

The factor in front of (603) in the total error is at most $(1.04001+37.905)(14+79.571)$ by (543), (544) and (560). Using (559), the resulting bound including the vanishing error is below $0.0106$. Thus
#eq(605)[$ abs(e_X)<0.0106 $]
for sufficiently large $X$. Also,
#eq(606)[$ I_*<0.2285, quad kappa<0.880216. $]
For the first bound use (557)–(558) with the actual upper limit $j<=0.49 N$ on the marked exponent cells instead of $N/2$. The sum is below $0.228497$. The second bound uses the finite product on page 189.

Now repeat (561)–(562) with $0.8799$ in place of $0.88$. Before the vanishing error the lower coefficient of $Z$ is at least
#eq(607)[#smallfrm[$ 1-6v+v^2-0.0106-0.2285
 -(1-0.8799/0.880216)37.905^2>0.0066, $]]
where $v=0.04001$. This proves (602). #fin

The powers and the populations have been kept fixed in (575), (576) and (602). In particular the stronger input to (576) is not needed in the implication (602). An independent lower estimate reaching $0.8799$ remains necessary for that particular test. Other routes to infinitude need not give a positive proportion of pairs.
#pagebreak()
#heading(level:1,numbering:none)[References]

#text(size:11.6pt)[
\[1\] Twin Prime Project. _A rare factor count among composites at distance two._ Paper 26, especially pp. 139–159 and 173–177.

\[2\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57, 2010. Linear sieve and its sieve functions.

\[3\] D. Koukoulopoulos. #refu("https://arxiv.org/pdf/1405.6592#page=3")[Primes in short arithmetic progressions]. Theorem 1.2.

\[4\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53, 2004. Multiplicative large sieve and Bombieri–Vinogradov theorem.

\[5\] Twin Prime Project. _Fourth moments, divisor sums and prime factors at distance two._ Paper 16, pp. 36–37, in particular the complementary divisor identity (119).

\[6\] Twin Prime Project. _Least prime factors of two composites at distance two._ Paper 22, pp. 64–68 and pp. 5–18 on selection by a least factor.

\[7\] S. D. Hughes. #refu("https://arxiv.org/pdf/2612.15815")[Two-point Chowla and multiplicative functions at shifted primes]. Preprint, arXiv:2612.15815v1. Theorems 3, 7, 12 and 36, Lemma 14.

\[8\] K. Henriot. #refu("https://arxiv.org/pdf/1102.1643#page=2")[Nair–Tenenbaum bounds uniform with respect to the discriminant]. Theorem 1 as quoted there, for two linear forms including the varying forms of page 110.

\[9\] A. Granville and X. Shao. #refu("https://arxiv.org/pdf/1706.05710")[When does the Bombieri–Vinogradov theorem hold for a given multiplicative function?] See §1 for the Möbius example.

\[10\] C. Pomerance. #refu("https://math.dartmouth.edu/~carlp/rough.pdf#page=9")[The sieve of Eratosthenes and rough numbers]. The Buchstab function and its limiting value. See also [4] for smooth numbers and the Dickman function.

\[11\] Twin Prime Project. _Prime multipliers with a common cofactor._ Paper 25, pp. 171–173. Fourier bounds for the final product before a cutoff.

\[12\] H. Iwaniec. #refu("https://matwbn.icm.edu.pl/ksiazki/aa/aa37/aa37127.pdf")[A new form of the error term in the linear sieve]. Acta Arithmetica 37 (1980), 307–320. Theorem 4 and Lemma 1.

\[13\] J. Maynard. #refu("https://arxiv.org/pdf/2006.07088#page=2")[Primes in arithmetic progressions to large moduli II. Well-factorable estimates]. Definition 1 and Theorem A, citing Bombieri, Friedlander and Iwaniec, Theorem 10.

\[14\] A. Pascadi. #refu("https://arxiv.org/pdf/2505.00653v2#page=20")[On the exponents of distribution of primes and smooth numbers]. Version 2, Definition 4.3 and Proposition 4.4.
]
#pagebreak()
#heading(level:1,numbering:none)[Dependence of the results]

The first construction uses [2] and [3]. Theorem 9 uses [4] and the convolution identity in [1].

Theorem 14 uses the upper sieve [2]. Theorems 17 and 18 rely on the separation of two squares and the elementary divisor bound. Theorem 20 adds polynomial approximation. Theorems 21 and 22 use [2] and the Weil bound in [4]. Proposition 23 and Theorems 24 and 26 use elementary identities.


The lower end (232), Theorem 28 and Theorem 32 invoke [7, Theorems 3 and 7]. Theorems 29 and 31 and Corollary 30 instead use [7, Theorem 36]. The upper end (231), (233)–(234) and (252) are independent of [7].

Theorem 33 uses Bombieri–Vinogradov and [8]. For Theorems 34 and 35 only the level $4/7$ uses [12] and [13].

Theorems 38–40 and 42 use the sieve bounds of pages 116–127. Proposition 41 concerns a model of the stated inequalities. The additional observation (462) rules out that model on the full factor lists, but does not exclude all possible laws without a twin pair. An independent estimate in the direction of (479) on arbitrarily large dyads would suffice.

Proposition 43 uses the same factorization as Theorem 34 with two prescribed primes. Theorems 44–46 use only ordinary sieves, Bombieri–Vinogradov, the prime number theorem and the multiplicative large sieve. They do not require the higher level or the comparison in [7].
Theorem 47 gives two bounds for exactly the same overlap. Only (576) uses the additional convolution estimate [14]. Corollary 48 sharpens the sufficient test by retaining the actual cutoff in the loss integral and estimating the distance to the center of the sieve interval. Neither deletion bound gives a lower estimate for the term $H$ in (569).

The concluding estimates concern the input sets and the full intervals specified on pages 167–168. A test of the same shape for other marks or for a short subinterval requires its own justification.
