#set document(title:"Prime multipliers with a common cofactor", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:23))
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
#align(center)[#text(size:21pt,weight:"bold")[Prime multipliers with a common cofactor]
#v(.55em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 23 December 2026]]
#v(.6em)
#block(inset:(x:11pt))[#text(size:11.5pt)[*Abstract.* We count primes $q$ for which $r q+h$ is prime at either fixed shift $h=plus.minus 2$. A scarcity of twin primes forces an excess above one percent in a second factorial moment. We construct sets without pairs at distance two to test the arithmetic information in this estimate. One construction has prime counting density in reduced progressions on average through $X^(1/2-o(1))$. Another consists entirely of squarefree composites of odd rank, with all factors above the sixteenth root and agreement in every residue class on average through $X^(1/16)$. Under a marked prime estimate of Hughes we distinguish the second set from genuine primes by counting neighbors with a single very large prime factor. A separate construction matches the predictions for all nonunit multipliers up to a fixed power while giving zero at the unit. Under stated bilinear inputs we also realize a marked comparison on products of three primes. Two separated smooth divisor cutoffs eliminate these products and give a signed test on pairs of composites with bounded absolute mass on the prime-pair scale.]]

= A second moment at a fixed shift

Write $L=log X$, $I=(X/2,X]$ and
#eq(1)[$ SS=2 product_(p>2)(1-1/(p-1)^2), quad XX=(SS X)/(2L^2). $]
The product runs over primes. Let $T$ count $n in I$ with $n$ and $n+2$ prime and put $tau=T/XX$. Reversing the shift changes the count by $O(1)$.

Fix $h in {2,-2}$. Take
#eq(2)[$ c=1/9, quad b=499/1000, quad t=t_r=log(X/r)/L, quad beta=(1/2-t)/(11/2). $]
Use all positive integers $r$ with
#eq(3)[$ c<=t<=b, quad P^-(r)>X^beta. $]
Here $P^-$ denotes the least prime factor. In particular $r$ can have prime factors much smaller than the moving multiplier.
#pagebreak()
For each such $r$ set $Y_r=X/(2r)$ and write
#eq(4)[$ Q_r={q in (Y_r,2Y_r]: q " and " r q+h " prime"}. $]
Use the measure $mu$ and the normalizing factor $k_r$ given by
#eq(5)[$ mu_r=1/(r t), quad k_r=(SS Y_r)/(t L^2), quad Z_r=abs(Q_r)/k_r. $]
For example $integral Z dif mu=sum_r abs(Q_r)/XX$. Repeated representations of a product all enter this sum.

Let $omega_B$ denote Buchstab's function. Define
#eq(6)[$ A(t)=omega_B((1-t)/beta)/(t beta), quad M(t)=omega_B((1-t)/t)/t^2, $]
#eq(7)[$ a(t)=M(t)/A(t), quad w(t)=sqrt(a(t)(1-a(t))). $]
The ratio $a$ is the limiting fraction at exponent $t$ with $P^-(r)>X/r$. In particular $0<a<1$, as is seen by counting primes and products of two primes with smaller exponent strictly between $beta$ and $min(t,(1-t)/2)$. Put
#eq(8)[$ R_h(X)=(sum_r mu_r w(t) abs(Q_r)(abs(Q_r)-1)/k_r^2)/(sum_r mu_r w(t)). $]

*Theorem 1.* For all sufficiently large $X$ the weighted average of $Z$ with weights $mu_r w(t)$ lies strictly between $0.99953$ and $1.00047$. For either sign,
#eq(9)[$ R_h(X)<=1.01 quad ==> quad tau>0.007. $]
Thus the upper estimate on an unbounded sequence for even one sign suffices for infinitely many twins. The four prime values in a term of (8) are $q,q',r q+h,r q'+h$, with $q!=q'$. No primality test on $r$ occurs in this condition.
#pagebreak()
== The arithmetic behind the comparison

We use $D_r=ind_(P^-(r)>X/r)$ within (3). This condition makes the prime multiplier in (4) the unique least prime of the product. In the full family one can use the prime $r q+h$ as the starting sequence and prescribe $q$ in a progression test. With the smaller cutoff $X^beta$ the remaining sieve ratio tends to $11/2$. On $D$ we use a different estimate. The products $r q$ account for almost all composites rough through $X^c$, apart from a controlled range of products of two primes.

The following are the two first moment estimates that will be needed. All limits are as $X$ tends to infinity. Put $d_-=0.99953$ and $d_+=1.00047$.

*Lemma 2.* For any fixed continuous nonnegative function $g$ on $[c,b]$,
#eq(10)[$ integral g dif mu --> integral_c^b g A dif t, quad integral g D dif mu --> integral_c^b g M dif t, $]
#eq(11)[#smallfrm[$ d_- integral_c^b g A dif t-o(1)<=integral g Z dif mu<=d_+ integral_c^b g A dif t+o(1). $]]
For $g$ with positive integral, the constants in (11) have strict slack.

*Lemma 3.* With $G=log((1-b)/b)$ we have
#eq(12)[$ tau + integral D Z dif mu >= 5.0209 - 4G-o(1), $]
#eq(13)[$ integral_c^b M dif t = 9 omega_B(9)-1-G <4.0492. $]

The last expression in (13) removes the prime and then the nearly equal semiprime factors from the ordinary rough count.
#pagebreak()
== From the first moments to distinct multipliers

*Proof of Theorem 1.* Apply Lemma 2 with $g=w$ for the first assertion. Write
#eq(14)[$ J=integral_c^b w A dif t=integral_c^b sqrt(M(A-M)) dif t<9.045. $]
The numerical estimates are proved below. The identity
#eq(15)[#smallfrm[$ integral D Z dif mu=integral a Z dif mu+integral (D-a)(Z-1) dif mu+integral (D-a) dif mu $]]
has last term $o(1)$ by (10). Also
#eq(16)[#smallfrm[$ integral (D-a)^2/w dif mu --> integral_c^b ((1-2a)M+a^2 A)/w dif t = J. $]]
Here $w$ is bounded away from zero on the compact interval. For the other factor in Cauchy's inequality use
#eq(17)[$ integral w(Z-1)^2 dif mu <= J (R_h(X)+1-2d_-)+o(1) $]
whenever $R_h$ stays bounded. Indeed the diagonal contributes at most $(max_r k_r^(-1)) integral w Z dif mu=o(1)$. The linear term uses the *lower* bound in (11).

For $R_h<=1.01$ these estimates imply
#eq(18)[#smallfrm[$ integral D Z dif mu<=4.0492 d_+ + 9.045 sqrt(1.01+1-2d_-)+o(1). $]]
Using $0.004<G<0.004001$ in (12), we obtain
#eq(19)[#smallfrm[$ tau>=5.0209-0.016004-4.0492 d_+ - 9.045 sqrt(0.01094)-o(1)>0.007. $]]
This proves (9). #fin

The same argument works with any fixed upper bound for the measured second moment. The local prediction for (8) is only a reference for the threshold.
#pagebreak()
= The two roughness cutoffs

Use $F,f$ for the upper and lower functions of the linear sieve multiplied by $exp(-gamma_"E")$, as in [1, (432)]. They satisfy
#eq(20)[$ F(s)=2/s, quad f(s)=0 quad (1<=s<=2), $]
#eq(21)[$ (s F(s))'=f(s-1), quad (s f(s))'=F(s-1) quad (s>2). $]
Then $2 omega_B=F+f$. We use the linear sieve [2] with maximal Bombieri–Vinogradov [3]. All levels at exponent one half can be shortened by a sufficiently large fixed power of the logarithm.

*Proof of Lemma 2.* For a fixed cutoff exponent $z$ in a compact subinterval of $(0,1-b)$ the ordinary rough count up to $y$ is
#eq(22)[$ (y/(z L))(omega_B(log(y)/(z L))+o(1)) $]
uniformly if $log(y)/L$ lies in $[1-b,1-c]$. The same estimate holds when the ratio $log(y)/(z L)$ stays in any fixed compact subinterval of $(1,infinity)$. This is the fixed parameter Buchstab estimate, also obtained by the prime integrals of [4, (26)–(27)].

On an interval of $t$ first bound the moving cutoff above and below by constant exponents. For either endpoint exponent $z$, partial summation of (22) gives limiting measure $omega_B((1-t)/z) dif t/(t z)$ on the interval. The two boundary terms are $O(1/L)$. For the cutoff $t$ itself the smallest possible ratio is $(1-b)/b>1$. Use a finite partition, then let its mesh decrease to zero. This proves both limits (10), by continuity.
#pagebreak()
== The mean on the larger population

In (11) let $u=log q/L$. Since $r q in I$, one has $u<=t<u+(log 2)/L$. For an interval of $t$ first enlarge or shrink the interval of $u$ by $(log 2)/L$ at both ends and bracket the cutoff by the two fixed endpoint powers $X^z$. Take the partition sufficiently fine that $z<u$ throughout. The bracketing can be done before any sieve estimate since the summands are nonnegative.

Fix $q$ and use the primes $p in I+h$, $p equiv h mod q$. Sieve $r=(p-h)/q$ through $X^z$ with level $sqrt(X)/(q L^B)$. Prime two is absent. The odd prime densities are $1/(l-1)$ at $l<=X^z$ and the product is
#eq(23)[$ product_(2<l<=X^z)(1-1/(l-1)) simt (SS exp(-gamma_"E"))/(z L). $]
The summation is over primes in this product. The main term for the prime source is $(1+o(1))X/(2(q-1)L)$. Thus after division by $XX$ the upper contribution per $q$, apart from progression errors, is
#eq(24)[$ 1/(q z)(F((1/2-u)/z)+o(1)), $]
and the lower uses $f$. All the ratios stay in a compact subset of $(1,infinity)$ for a fine enough fixed partition.

For the errors each modulus $q d$ has $q$ as its unique largest prime factor, since $d$ has all prime factors at most $X^z$. Hence the sum of the absolute errors for the bounded sieve coefficients is $o(XX)$ by [3], taking $B$ sufficiently large. The residue $h$ is a unit at every modulus used.
#pagebreak()
Summing (24) by the prime number theorem gives the measure $dif u/u$ in place of the reciprocal prime sum. The endpoint enlargements and contractions have zero limiting measure. Let the mesh decrease to zero. For either sieve function $G_0=F,f$ the resulting comparison density is
#eq(25)[$ G_0(11/2)/(t beta), $]
since $(1/2-t)/beta=11/2$. In the full population $(1-t)/beta>=88/7$. We use
#eq(26)[$ f(11/2)>0.56121, quad F(11/2)<0.56171, $]
#eq(27)[$ 0.56145<omega_B(s)<0.56147 quad (s>=9). $]
Dividing the lower entry by $0.56147$ and the upper by $0.56145$ proves (11) with strict slack. #fin

== The selected part of the population

*Proof of Lemma 3.* Count $n in I$ with $P^-(n)>X^c$ and $n+h$ prime. Using the prime source without a prescribed $q$, (23) and the lower sieve at ratio $9/2$ give the lower bound in units of $XX$
#eq(28)[$ 9 f(9/2)-o(1)>5.0209. $]
The prime inputs contribute $tau+o(1)$. Prime square divisors of $n$ cost $O(X^(1-c))$ in the original count, by summing over their bases.

For a remaining composite write $n=q r$ with $q=P^-(n)$. If $q<=X^b/2$ then $X^(1-b)<r<=X^(1-c)$. If in addition $P^-(r)>X/r$ the representation contributes to $integral D Z dif mu$ in (12). We now bound the two possible losses.
#pagebreak()
If $P^-(r)<=X/r$, there is a second prime $q'$ with $q<q'<=2q$. For $q<=X^b/2$ the remaining factor $v=n/(q q')$ ranges over a dyad of length at least a constant times $X^(1-2b)$. Both $v$ and $q q' v+h$ avoid all primes below $X^(1/10000)$. The upper sieve in dimension two gives a bound
#eq(29)[$ ll X/(q q' L^2). $]
Indeed at odd primes there are two distinct roots and at two just one. The counting error at a squarefree modulus $d$ is at most $2^omega(d)$, with $omega$ the number of distinct prime factors. One may use level $X^(1/1000)$, and the sum of the errors is negligible. The sum of $1/q'$ on $(q,2q]$ is $O(1/L)$ uniformly here. The total cost of (29) is $o(XX)$.

If $q>X^b/2$ the product is necessarily a semiprime. Its ordinary count in units of $X/(2L)$ tends to
#eq(30)[$ integral_b^(1/2) (dif v)/(v(1-v))=G. $]
This follows by the prime number theorem on the larger prime with reciprocal summation on the smaller. The factor two in the cutoff and the truncation near equal primes affect only exponent intervals of width $O(1/L)$.

These semiprimes as a source have level $X^(1/2-epsilon)$ for every sufficiently small fixed $epsilon>0$, with arbitrary logarithmic savings and odd moduli. The upper sieve on the translate through $X^(1/10)$ would have a ratio near five. Instead use $X^(1/5)$, giving ratio near $5/2$ where $F(s)=2/s$. Thus the coefficient tends to four as $epsilon$ decreases to zero.
#pagebreak()
== Distribution of the discarded semiprimes

We include the distribution argument for (30). This is the ordinary product estimate of [4, pp. 5–6]. Let $U,V$ be the scales of the two primes with $U V asymp X$, both at least $X^b/4$. Impose the boundaries by boxes of relative mesh $L^(-K)$. Boxes meeting a boundary are contained in a union of product strips of relative width $O(L^(-K))$ and a strip $q'/q=1+O(L^(-K))$. The former cost $O(X L^(-K))$ integers and the latter $O(X L^(-K)+sqrt(X))$ pairs even without primality. For the sum of progression counts at the fixed residue, an integer $n$ costs at most the divisor count of $n+h$. Cauchy's inequality and the second divisor moment absorb this cost for sufficiently large $K$. The principal terms cost only an additional logarithm.

For a retained box expand by characters modulo $d$. The principal character gives the same count divided by $ph(d)$, up to removal of inputs having a factor in common with $d$. The latter costs $O(X^(1-b) L^2)$ in total by summing $1/ph(d)$ over multiples of each input prime.

Write $d=e l$ where $e$ is the conductor. In the two prime sums keep the conditions of coprimality with $l$. At conductors $Q<e<=2Q$, Cauchy's inequality and the multiplicative large sieve [3] give, for fixed $l$, the bound
#eq(31)[#smallfrm[$ ll X/(Q ph(l)) sqrt((1+Q^2/U)(1+Q^2/V)) $]]
for the nonprincipal contribution, using $ph(e l)>=ph(e) ph(l)$. The factor from dyadic subdivision and the sum over $l$ are logarithmic.
#pagebreak()
The expression on the right in (31), after removal of $1/ph(l)$, is
#eq(32)[$ ll X/Q + X/sqrt(U)+X/sqrt(V)+Q sqrt(X). $]
This suffices for $L^B<=Q<=X^(1/2-epsilon)$ by choosing $B$ after $K$. At smaller conductors apply Siegel–Walfisz on one of the two prime intervals, subtracting at most $O(1)$ primes dividing $l$. The number of characters at each conductor is at most its totient and the saving can be chosen after $B$. This proves the asserted level, with no assumption about primes in individual large progressions.

The upper coefficient in the limiting argument after (30) is $5F(5/2)=4$ by (20)–(21). This costs at most $4G+o(1)$ in (28), proving (12).

For the ordinary mass one may integrate directly. Buchstab's differential equation $(v omega_B(v))'=omega_B(v-1)$ for $v>2$ gives
#eq(33)[$ integral_c^(1/2) omega_B(1/t-1) (dif t)/t^2 = 9 omega_B(9)-1. $]
The tail from $b$ to $1/2$ is exactly (30), since $omega_B(v)=1/v$ on $[1,2]$. The numerical bounds on the next page prove (13). #fin

The use of two unrelated cutoffs is essential in this argument. The first sieve in (24) concerns all of (3). In (28) the cofactor condition is obtained by identifying the least prime only after the lower estimate. Replacing the cutoff in (24) with $X/r$ would lose the stated approximation throughout much of the interval.
#pagebreak()
= Enclosing the constants

For (20)–(21) use a mesh $1/N$ with $N=10^5$ and integer scale $S=10^12$. Set $B=4N S$, $C=0$. In order for $N<=i<=9N$ first make the updates, only if $i>2N$,
#eq(34)[#smallfrm[$ B ← B+V_(i-N-1)+V_(i-N), quad C ← C+U_(i-N-1)+U_(i-N), $]]
then put $U_i=floor(B/(2i))$, $V_i=floor(C/(2i))$. This gives
#align(center)[#text(size:11.5pt)[#table(columns:3,align:right,inset:(x:10pt,y:4pt),stroke:none,table.hline(stroke:.6pt),
[$i/N$],[$U_i$],[$V_i$],table.hline(stroke:.35pt),
[4.5],[565096128308],[557882975760],
[5.5],[561708289631],[561210065001],
[9],[561459487160],[561459479979],table.hline(stroke:.6pt))]]

The maximum error $e$ of $U_i/S,V_i/S$ as approximations to $F,f$ respectively satisfies
#eq(35)[$ e<=1/S+7/9 (e+1/(2 N^2)), quad e<10^(-9). $]
Indeed the functions have values in $[0,2]$ by induction in (21), their first derivatives are bounded by two and their second by four on each open unit interval. For the last bound differentiate the identity $F'=(f(s-1)-F(s))/s$ and its counterpart, using the first derivative bounds. Linear interpolation within each mesh cell thus costs at most $1/(2N^2)$. The delayed part integrated by (34) has length $s-2$ and is divided by $s<=9$, giving (35).

This proves (26), (28) and the upper bound in (13), since $0.004<G<0.004001$ by the series for $2 "arctanh"(0.002)$. Monotonicity of $F,f$ in opposite directions brackets $omega_B$ beyond nine by their values there, proving (27).
#pagebreak()
== An upper sum for the variance factor

We have $omega_B(v)<=4/7$ for $v>=2$. Indeed on $[2,3]$ this is equivalent to $1+log(v-1)<=4v/7$, verified at the point $v=11/4$ of maximum difference. Thereafter apply Buchstab's equation successively on unit intervals. On $[1,2]$ use $omega_B(v)=1/v$.

Set $n=9000$. For $n/9<=j<499n/1000$ put $x=j/n$, $y=(j+1)/n$. Use
#eq(36)[$ B_j=(0.56147 dot 5.5)/(min(x(1/2-x),y(1/2-y))), $]
#eq(37)[$ U_j=cases(4/(7x^2)&x<1/3, 1/(x(1-x))&x>=1/3), quad z_j=min(U_j,B_j/2). $]
On this cell $A<=B_j$ by concavity of $t(1/2-t)$ and (27), while $M<=U_j$ by the preceding bounds. The maximum of $v(B_j-v)$ for $0<=v<=U_j$ occurs at $z_j$. Consequently
#eq(38)[#smallfrm[$ n dot 10^6 J <= sum_j ceil(sqrt(10^12 z_j (B_j-z_j))) = 81395496930. $]]
The sum uses only rational arithmetic. For a positive rational $a/b$ with positive integer numerator and denominator one may use $1+floor(sqrt(floor((a-1)/b)))$ for its rounded-up square root. Division in (38) proves (14).

The weight in (7) balances the two Cauchy factors. Among positive weights $v$ in place of $w$ the product
#eq(39)[$ (integral_c^b A v dif t)(integral_c^b A a(1-a)/v dif t) $]
is minimized by a constant multiple of $w$, by Cauchy's inequality. This optimality concerns the particular projection in (15).
#pagebreak()
= Short intervals of multipliers

Take $C=10000$, $H_r=floor(C t L^2)$. For each $r$ partition the integers into consecutive blocks of $H_r$ integers, with any choice of initial residue. Retain all blocks meeting $(Y_r,2Y_r]$ in an integer. For a retained block $B$ put
#eq(40)[$ N_(r B)=abs(Q_r cap B), quad k'_r=k_r H_r/Y_r, quad mu'_(r B)=mu_r H_r/Y_r. $]
Define
#eq(41)[$ R'_h=(sum_(r,B) mu'_(r B) w(t) N_(r B)(N_(r B)-1)/(k'_r)^2)/(sum_(r,B) mu'_(r B) w(t)). $]

*Theorem 4.* For all sufficiently large $X$, uniformly in the choices of starting points,
#eq(42)[$ R'_h<=1.01 quad ==> quad tau>0.003. $]
The two primes in $Q_r$ are now at distance less than $4990 L^2$. In particular, writing $p=r q+h$ and $p'=r q'+h$,
#eq(43)[$ q' p-q p'=h(q'-q), quad 0<abs(q'p-q p')<9980 L^2. $]

*Proof.* The first moment in a row is unchanged, since
#eq(44)[$ sum_B mu'_(r B) N_(r B)/k'_r=mu_r Z_r. $]
The mass of a row changes by $O(mu_r H_r/Y_r)$, uniformly negligible in relative size. Thus (10)–(16) hold with the new measure and $Z'_(r B)=N_(r B)/k'_r$. In particular $D$ is still an indicator on the enlarged space. No assumption about the distribution of $q$ in an individual block is required.
#pagebreak()
In the diagonal term now $k'_r=C SS+o(1)$ uniformly. We have $SS>=1$ by including all integers above two in the product of (1) and telescoping. Hence in place of (17), for bounded $R'_h$,
#eq(45)[#smallfrm[$ integral w (Z'-1)^2 dif mu' <= J(R'_h+1-2d_-+d_+/C)+o(1). $]]
Using (12), (15) and (16) gives, when $R'_h<=1.01$,
#eq(46)[#smallfrm[$ tau>=5.0209-0.016004-4.0492d_+-9.045 sqrt(0.01094+d_+/C)-o(1). $]]
The right side exceeds $0.003$ for sufficiently large $X$. #fin

== Averaging the origin

One may also use all consecutive starts, dividing each weight in (40) by $H_r$. Each integer of the interval then belongs to precisely $H_r$ windows, and each pair belongs to $(H_r-abs(q-q'))_+$. Equivalently take the mean of the numerators and the mean of the denominators in (41) over the possible origins. The numerator becomes
#eq(47)[#smallfrm[$ sum_r (mu_r H_r w(t))/(Y_r (k'_r)^2) sum_(q,q' in Q_r, q!=q') (1-abs(q-q')/H_r)_+. $]]
The denominator is $J+o(1)$. The conclusion (42) holds for this ratio as well, since otherwise every partition would have numerator strictly greater than $1.01$ times its denominator.

This averaging retains the determinant bound (43). A contribution to (47) requires four primes and a common integer quotient in (3). The much narrower condition $P^-(r)>X/r$ used in (12) is absent from (47).
#pagebreak()
= Centering on the available primes

A block in (40) may contain many more or many fewer primes than predicted by its length. We next subtract a term for each available prime. This gives a test that does not charge a block for the fluctuation in this number alone. It also allows the two signs to be used together.

Let $0<=theta<=1$ and give each prime $q in (Y_r,2Y_r]$ the value
#eq(48)[#smallfrm[$ Y(r,q)=theta ind_(r q+2 " prime")+(1-theta)ind_(r q-2 " prime"), quad p_0=SS/L. $]]
Use $B^*$ for the primes of the interval that lie in block $B$. Write
#eq(49)[$ E_(r B)=1/k'_r sum_(q in B^*) (Y(r,q)-p_0), $]
#eq(50)[#smallfrm[$ V_theta=(sum_(r,B) mu'_(r B) w(t)/(k'_r)^2 sum_(q,q' in B^*,q!=q') (Y(r,q)-p_0)(Y(r,q')-p_0))/(sum_(r,B) mu'_(r B) w(t)). $]]

*Theorem 5.* Uniformly in $theta$ and the block origins, for sufficiently large $X$,
#eq(51)[$ V_theta<=0.011 quad ==> quad tau>0.0008. $]
At $theta=1/2$ one can replace $0.0008$ by $0.0029$. The same bounds hold with the sliding weights of (47).

For the equal mixture the event of a prime on either side is counted with weight one half. This costs less on the diagonal because $r q$ is then coprime to six for large $X$. One of $r q-2,r q+2$ must be divisible by three.
#pagebreak()
*Proof.* Let $Z^theta$ be the combination of the two full row statistics (5) with coefficients $theta,1-theta$. The prime number theorem on $(Y_r,2Y_r]$ gives
#eq(52)[#smallfrm[$ sum_B mu'_(r B) E_(r B)=mu_r (Z_r^theta-1+o(1)), $]]
uniformly in the row. The error requires only $Y_r>=X^c/2$. Summing first in the row eliminates all dependence on the positions of the primes within it. Thus (15) becomes
#eq(53)[#smallfrm[$ integral D Z^theta dif mu = integral a Z^theta dif mu + integral (D-a) E dif mu' + o(1). $]]
Both signs obey Lemmas 2 and 3 with the same $tau$, up to negligible endpoint errors. Their convex combination therefore satisfies the same inequalities.

For the diagonal we have $Y^2=theta^2 ind_(r q+2 " prime")+(1-theta)^2 ind_(r q-2 " prime")$. Use $(Y-p_0)^2<=Y^2+p_0^2$. The sum of the $p_0^2$ part is $O(1/L)$ after normalization, by the same prime number theorem. For the two indicators apply (44) and (11), obtaining with $b_theta=theta^2+(1-theta)^2$
#eq(54)[#smallfrm[$ integral w E^2 dif mu' <= (integral w dif mu')V_theta + J b_theta d_+/C+o(1). $]]
Here the denominator $C SS$ has been weakened to $C$. Inserting the bound of (51), then applying (16), (53) and (12), gives
#eq(55)[#smallfrm[$ tau >= 5.0209-0.016004-4.0492d_+ - 9.045 sqrt(0.011+b_theta d_+/C)-o(1). $]]
The two numerical assertions follow from $b_theta<=1$ and $b_(1/2)=1/2$. Averaging both sums in (50) proves the statement on sliding weights. #fin
#pagebreak()
== What is removed by averaging the signs?

Write $Y_+,Y_-$ for the two prime indicators and let
#eq(56)[$ F_(r B)=1/(2k'_r) sum_(q in B^*) (Y_+(r,q)-Y_-(r,q)). $]
Subtracting the diagonal after the elementary parallelogram identity gives
#eq(57)[#smallfrm[$ (V_0+V_1)/2 - V_(1/2) = (integral w F^2 dif mu')/(integral w dif mu') - d_X, $]]
where
#eq(58)[#smallfrm[$ d_X=(sum_(r,B) mu'_(r B) w(t)/(4(k'_r)^2) sum_(q in B^*) (Y_+(r,q)+Y_-(r,q)))/(sum_(r,B) mu'_(r B) w(t)). $]]
In (58) we again use the impossibility of both events at a single position. Equations (11) and (44) give
#eq(59)[$ d_-/(2 C SS)-o(1) <= d_X <= d_+/(2 C SS)+o(1). $]

The subtraction in (57) removes fluctuations of the difference of the two prime counts, up to the small correction in (59). The least prime selection in (53) acts in the direction of their sum. In fact, if $E_+$ and $E_-$ denote the scores in (49) at the two endpoints, then under $tau=o(1)$ each satisfies
#eq(60)[#smallfrm[$ integral (D-a) E_(plus.minus) dif mu' >=5.0209-0.016004-4.0492 d_+-o(1)>0.953. $]]
It follows that subtracting the two scores can lose the entire guaranteed contribution. Theorem 5 keeps their average, for which the same lower bound holds.
#pagebreak()
= Redistributing the contribution of a product

The indicator $D$ uses the smallest prime of a product. There is additional information whenever two or more of its primes could have been used as the multiplier. The primality of the translate is identical for all those choices. We now use this equality before applying Cauchy's inequality.

*Theorem 6.* For either sign in (8) and (41), and uniformly for $0<=theta<=1$ in (50), each of the following implications holds for all sufficiently large $X$.
#eq(61)[$ R_h<=1.01 quad ==> quad tau>0.070, $]
#eq(62)[$ R'_h<=1.0115 quad ==> quad tau>0.008, $]
#eq(63)[$ V_theta<=0.0125 quad ==> quad tau>0.006. $]
The last two implications apply also with averaged origins. We prove them by reducing the variance factor $J$ in (16) by more than $1.169$, while keeping the factor $J$ in (17) unchanged.

== A finite identity

For $n in I$ write $t_q=log q/L$ and form the set of prime divisors
#eq(64)[#smallfrm[$ I_n={q divides n:q " prime", c<=t_q<=b, P^-(n)>X^(beta(t_q))}. $]]
Only this section uses a subscript $q$ on $t$ for the logarithm of the prime itself. Since $beta(t)<c$ the roughness test could equally be imposed on $n/q$. Take $I_n$ nonempty and let $D_q^*=ind_(q=P^-(n))$. Put
#eq(65)[$ a_q=a(t_q), quad w_q=w(t_q), quad x_q=D_q^*-a_q. $]
We allow $P^-(n)$ to be absent from $I_n$. In that case every $D_q^*$ is zero.
#pagebreak()
Set
#eq(66)[$ lambda_n=(sum_(q in I_n) x_q)/(sum_(q in I_n) w_q), quad y_q=w_q lambda_n. $]
The dependence of $x_q,y_q$ on $n$ is implicit. For any function $F_0$ of the product alone we have
#eq(67)[$ sum_(q in I_n) y_q F_0(n)= sum_(q in I_n) x_q F_0(n). $]
Moreover
#eq(68)[$ sum_(q in I_n) x_q^2/w_q - sum_(q in I_n) y_q^2/w_q = sum_(q in I_n) (x_q-y_q)^2/w_q. $]
Indeed the cross term vanishes since $y_q/w_q$ is constant. This proves that the choice in (66) minimizes the weighted sum of squares among all real allocations preserving the sum.

For $n$ with its first two distinct prime factors in $I_n$, denote their exponents by $u<v$. Using just those two terms on the right in (68) gives a lower bound
#eq(69)[#smallfrm[$ K(u,v)=(((1-a(u))/w(u)+a(v)/w(v))^2)/(1/w(u)+1/w(v)). $]]
To see this, minimize $(x_1-w_1 l)^2/w_1+(x_2-w_2 l)^2/w_2$ over a separate real parameter $l$. The first entry has $x_1=1-a(u)$, the second $x_2=-a(v)$.

The gain (69) applies without any distribution estimate for prime translates. We next pass from an allocation on prime divisors to a function of $r$. This step is needed since the squares in (17) have already combined all prime multipliers in a given row.
#pagebreak()
== A coefficient constant along a row

For a row $r$ in (3) put
#eq(70)[#smallfrm[$ I'_r={p divides r:p " prime", c<=t_p<=b, P^-(r)>X^(beta(t_p))}. $]]
Use a further formal entry of exponent $t=t_r$, in addition to the entries in $I'_r$. Define the row coefficient
#eq(71)[$ B_r=w(t) (ind_(P^-(r)>X^c)-a(t)-sum_(p in I'_r)a_p)/(w(t)+sum_(p in I'_r)w_p). $]
The indicator in the numerator deserves attention. In the product description it asks whether the smallest prime of $n$ belongs to $I_n$. For squarefree products with a designated prime of exponent in $[c,b]$, the answer is yes exactly when all prime factors have exponent at least $c$, apart from endpoint equality. The smallest prime is automatically at most the designated prime and all the tests of roughness are then satisfied.

*Lemma 7.* With the notation of (48), write $Z^theta$ as in (52). We have
#eq(72)[$ integral B (Z^theta-1) dif mu=integral (D-a)(Z^theta-1) dif mu+o(1), $]
#eq(73)[$ integral B^2/w dif mu <= J-I_0+o(1), $]
where
#eq(74)[#smallfrm[$ I_0=integral_c^(1/3) integral_u^((1-u)/2)
 K(u,v) omega_B((1-u-v)/v) (dif v dif u)/(u v^2). $]]

Here $B$ in an integral denotes the function $r mapsto B_r$, without reference to a choice of blocks. We shall use only $I_0>1.169$.
#pagebreak()
*Proof.* For an incidence $n=r q in I$ with $q$ prime introduce the two masses
#eq(75)[$ L/X dot 2, quad 1/XX dot ind_(n+h " prime"). $]
The prime number theorem for $q$ shows that summing the first mass at a fixed $r$ gives $(1+o(1))mu_r$. The second gives $mu_r Z_r$ exactly, with the sign in use. The total of each mass over the rows of (3) is bounded by Lemma 2. We compare this incidence set to (64).

For both descriptions every factor of $n$ exceeds $X^delta$ for all large $X$, where $delta=1/6000$ works since $beta(b)=1/5500$. In particular the number of prime factors is bounded. Nonsquarefree inputs have negligible total mass by summation over large squares. We have
#eq(76)[$ 0<=t_r-t_q<(log 2)/L. $]
Incidences with $q$ within a factor two of $X^c$ or $X^b$ have negligible mass. For fixed such $q$, count $r$ rough through $X^delta$, adding primality of $r q+h$ for the second mass. The upper sieves in dimensions one and two bound the two counts by $O(X/(q L))$ and $O(X/(q L^2))$. Summing $1/q$ over the strips costs $O(1/L)$.

The change of cutoff from $beta(t_q)$ to $beta(t_r)$ can affect only products with another prime $p$ within a factor two of $X^(beta(t_q))$. The change of $D_q^*$ to $D_r$ requires a second prime between $q$ and $2q$. For either change, fix $p,q$ and upper sieve the remaining factor, with or without the prime translate. Its length is at least a constant times $X^(1-2b)$ in the second case and larger in the first.
#pagebreak()
The bounds are as above with $q$ replaced by $p q$. For example one may sieve through $X^(1/20000)$ with level $X^(1/1000)$ throughout. For fixed $q$ the reciprocal sum over the allowed $p$ is $O(1/L)$ and the reciprocal sum over $q$ is bounded. This proves the required negligible cost. Equality at the lower endpoint $X^c$ for any other factor may be dropped by counting multiples of that single integer.

Outside these exceptions $I_n$ consists exactly of $q$ and the primes in $I'_r$. Indeed the presence of the designated $q$ cannot spoil the roughness test on another entry. The sum of the $D_p^*$ over $I_n$ is then the indicator in (71). Uniform continuity, (76) and the positive minimum of $w$ show that
#eq(77)[$ x_q=D_r-a(t_r)+o(1), quad y_q=B_r+o(1) $]
uniformly. All the coefficients stay bounded even on exceptional incidences. In (67) take the two functions of $n$ in (75), in turn. Summing, subtracting and taking convex combinations gives (72).

Now sum (68) using the first mass in (75) only. By (77) the first term on the left tends to $J$ and the second is $integral B^2/w dif mu + o(1)$. For the gain use the numbers $n$ with at least three prime factors and least two exponents $c<u<v$, $u+2v<1$. Both primes are in (64) since $v<(1-c)/2<b$. After fixing them the remaining factor is rough through $X^v$. On compact subsets of the open triangle its ordinary count by (22) is
#eq(78)[$ X/(2 p q v L)(omega_B((1-u-v)/v)+o(1)). $]
Use prime reciprocal summation on the two fixed primes, with (69). Exhausting the triangle from inside gives a lower limit of at least (74) by nonnegativity. This proves (73). #fin
#pagebreak()
== A lower sum over the smallest two primes

For $x>=1$, the prime term and the term for a product of two primes in Buchstab's function give
#eq(79)[$ x omega_B(x)>=1+2(x-2)_+/x. $]
For $x>=2$ this follows from $log(x-1)>=2(x-2)/x$. Also $1/2<=omega_B(x)<=4/7$ for $x>=2$ by the differential equation and the estimate on page 12.

Use $n=900$, $S=10^9$. For $100<=i<400$ put $x=i/n$, $y=(i+1)/n$ and enclose $a(t)$ on this cell by $l_i<=a(t)<=u_i$. For $i<300$ use
#eq(80)[#smallfrm[$ l_i=((1-2y)/2)/(11y dot 0.56147), quad u_i=(4(1-2x)/7)/(11x dot 0.56145). $]]
For $i>=300$ use
#eq(81)[#smallfrm[$ l_i=(1-2y)/(11(1-y) dot 0.56147), quad u_i=(1-2x)/(11(1-x) dot 0.56145). $]]
These bounds follow from (6)–(7) and (27). Now define the integers
#eq(82)[$ A_i=floor(S sqrt((1-u_i)/u_i)), quad B_i=floor(S sqrt(l_i/(1-l_i))), $]
#eq(83)[$ H_i=1+floor(S/sqrt(min(l_i(1-l_i),u_i(1-u_i)))). $]
For first and second exponents in cells $i,j$ respectively, (69) satisfies
#eq(84)[$ K(u,v)>=(A_i+B_j)^2/(S (H_i+H_j)). $]
In particular the denominator uses *upper* bounds on the two reciprocal weights. The numerator uses monotonicity of each square root in its own argument.
#pagebreak()
Take $100<=i<300$, $i+1<=j<=floor((n-i-3)/2)$. The cells lie in the closed triangle of (74). Write $z=n-i-j$, $r_0=z-2$, $m=j+1$. The ratio $(1-u-v)/v$ is at least $r_0/m$ and the product $u v(1-u-v)$ is at most $(i+1)(j+1)z/n^3$. Thus by (79), (84) and the area $1/n^2$,
#eq(85)[#smallfrm[$ S I_0>=sum_(i,j) floor((n(r_0+2(r_0-2m)_+)(A_i+B_j)^2)/(r_0(H_i+H_j)(i+1)(j+1)z)). $]]
The sum has $29800$ terms and equals $1169647869$. The floors of square roots use integer square roots after rounding the radicand down. This proves the claimed bound for $I_0$.

== Proof of the strengthened implications

For (61) use $Z^theta-1$ at the chosen sign. For (62) use $Z'-1$. For (63) use $E$ from (49). In all three cases the integral against $B_r$ equals the left side of (72) up to $o(1)$ by (44) and (52). The corresponding upper bounds for the weighted second moment are $J e+o(1)$ with
#eq(86)[#smallfrm[$ e=0.01094, quad 0.0115+0.00094+d_+/C, quad 0.0125+d_+/C $]]
respectively, from (17), (45) and (54). Use (12), (15), (72) and Cauchy's inequality with (73). This gives
#eq(87)[#smallfrm[$ tau>=0.953792876 - sqrt(9.045(9.045-1.169)e)-o(1). $]]
The three bounds before the vanishing error exceed $0.0709$, $0.0086$ and $0.0063$. This proves Theorem 6. #fin

In particular (87) also gives
#eq(88)[$ R_h<=1.0118 quad ==> quad tau>0.001, $]
by using $e=0.01274$.
#pagebreak()
= An upper estimate and a test of the parity obstruction

There is an unconditional upper bound for (8) using a different direction of sieving. We record the constant to indicate the precision still needed. The estimate is for the original full rows.

*Proposition 8.* For either sign and all sufficiently large $X$,
#eq(89)[$ R_h(X)<16.403. $]

*Proof.* For each individual row use the primes $q in (Y_r,2Y_r]$ as source. At odd primes $p$ not dividing $r$ there is one reduced root of $r q+h$ and at primes dividing $r$ there are none. The local product analogous to (23) changes by a relative $o(1)$ uniformly, since all prime factors of $r$ exceed $X^(1/5500)$ and their number is bounded. At two there is no root among the units.

Use the upper linear sieve on $r q+h$ through $Y_r^(1/5)$ at level $sqrt(Y_r)/(log Y_r)^B$. The progression errors in a row are controlled by the maximum over reduced classes in Bombieri–Vinogradov at scale $2Y_r$. This estimate is uniform in $r$ because $Y_r>=X^c/2$. There is no need to sum the unnormalized errors separately. As $5F(5/2)=4$, this gives
#eq(90)[$ abs(Q_r)<=(4+o(1)) (SS Y_r)/(log Y_r)^2, quad Z_r<=4/t+o(1). $]
Multiplying by $Z_r>=0$ and using Lemma 2 with $g=4w/t$ gives
#eq(91)[$ R_h(X)<=d_+/J integral_c^b 4/t sqrt(M(A-M)) dif t+o(1). $]
In this inequality the estimate of a single row is used only for one of the two copies.
#pagebreak()
For numerical bounds use $n,x,y,B_j,U_j,z_j$ from (36)–(37). Let $S=10^7$ and set
#eq(92)[$ b_j=(0.56145 dot 5.5)/(max(x(1/2-x),y(1/2-y))), $]
#eq(93)[$ l_j=cases(1/(2 y^2)&x<1/3,1/(y(1-y))&x>=1/3). $]
The point $1/4$ is a grid point, so the maximum of $t(1/2-t)$ occurs at an endpoint on each cell. We have $b_j<=A$ and $l_j<=M<=U_j<b_j$. For a lower bound on $M(A-M)$ use the smaller endpoint value of the concave quadratic $v(b_j-v)$ on $[l_j,U_j]$.

Put
#eq(94)[$ g_j=floor(S sqrt(min(l_j(b_j-l_j),U_j(b_j-U_j)))), $]
#eq(95)[$ h_j=1+floor(S sqrt(z_j(B_j-z_j))). $]
Over the cells in (36) the integer sums are
#eq(96)[#smallfrm[$ sum_j g_j=795054117208, quad sum_j ceil(4n h_j/j)=13034522654052. $]]
The first is a lower bound on $S n J$, the second an upper bound on $S n$ times the integral in (91). Their ratio in reverse order multiplied by $d_+$ is less than $16.4023$, which proves the proposition. #fin

One way to examine the loss in this use of positivity is to ask what values of the row scores could produce the excess in (12) and still obey (90). The following calculation gives a test involving the ordinary integers $r$ in exactly the same family as (3).
#pagebreak()
== A score determined by the parity of the number of factors

Let $lambda(r)=(-1)^Omega(r)$, counting prime factors with multiplicity. Replace each full row score by
#eq(97)[$ Z_r^*=1-lambda(r). $]
Only the score is replaced. We keep the actual integer rows and measures in (3)–(7). This is the row version of the density in [1, (543)], since multiplying $r$ by one prime reverses its sign. It models the mean and does not assert any primality event.

*Proposition 9.* The scores (97) satisfy (11) and (90). Moreover
#eq(98)[#smallfrm[$ integral D(Z^*-1) dif mu --> rho(1/b-1)-rho(8)>0.99597, $]]
where $rho$ is Dickman's function. In particular (12) holds for this substitution with $tau=0$. The analogue of (8), with $abs(Q_r)$ replaced by $k_r Z_r^*$, tends to a number between $2$ and $2.00001$.

*Proof.* For a fixed sifting exponent $z$, set $s=(1-t)/z$. The ordinary rough count has coefficient $omega_B(s)/z$ in units of length divided by $L$. Inserting $-lambda$ changes this coefficient to
#eq(99)[$ rho(s-1)/(1-t). $]
Indeed for $j>=0$ the coefficient for $j+1$ prime factors is $P_j(s-1)/(1-t)$ where $P_j(v)$ is $1/j!$ times the integral of $product_i dif x_i / x_i$ over $x_i>=1$, $sum_i x_i<=v$. Here $P_0(v)=1$ for $v>=0$. Use the simplex calculation in [4, (26)–(27)] and sum with signs $(-1)^j$. The sum is $rho(v)$ by the differential equation $v rho'(v)=-rho(v-1)$ and the initial value one on $[0,1]$.
#pagebreak()
One may pass to moving cutoffs in (99) by partition as in (22). For the signed count the absolute change is at most the unsigned count between the two bracketing cutoffs. With $z=t$ on $D$ we obtain
#eq(100)[#smallfrm[$ integral_c^b rho(1/t-2) (dif t)/(t(1-t)) = integral_(1/b-1)^8 rho(s-1)/s dif s. $]]
The last integral is the difference in (98). We have $rho(1/b-1)=1-G$ and $rho(8)<=1/(8!)$, by monotonicity and $v rho(v)=integral_(v-1)^v rho(u) dif u$. This gives (98). Together with (13) and the table on page 11 it gives the assertion concerning (12).

For the full family $z=beta$ and $s>=88/7$. The signed contribution relative to the ordinary mass is
#eq(101)[$ 0<=rho(s-1)/(s omega_B(s))<=1/(11!) $]
by the prime term $s omega_B(s)>=1$. The full mean therefore satisfies (11). The row bound follows from $0<=Z_r^*<=2$. Finally $(Z_r^*)^2=2 Z_r^*$ and the subtracted diagonal has vanishing mass. This proves Proposition 9. #fin

The sharing of the score in (66) also respects this example. Indeed for every prime divisor $q$ of a fixed product $n$, $-lambda(n/q)=lambda(n)$. Thus averaging over its possible representations leaves the signed contribution unchanged. The arithmetic question is how much the *actual* values of $r q+h$ deviate from such a response to the parity of the cofactor.

In particular, the estimates of the two first moments, even combined with (90) and the common value on different representations, permit a second moment well above the threshold in (61). The calculation makes no prediction for the actual second moment.
#pagebreak()
= A uniform estimate for selected rows

There is a way to improve the upper estimate in Proposition 8 by retaining both variables. The set of rows on which the count is unusually large may depend on every primality test in the multiplication table. We use that set as a coefficient on just one variable.

*Theorem 10.* For every fixed $epsilon>0$ and $A_0>0$,
#eq(102)[$ sum_(r:Z_r>4+epsilon) mu_r ll_(epsilon,A_0) L^(-A_0). $]
Consequently
#eq(103)[$ limsupd_(X->infinity) R_h(X)<=4d_+=4.00188. $]
In particular, $R_h(X)<4.002$ for sufficiently large $X$. The same exceptional set bound holds simultaneously for the two signs by taking their union.

*Proof.* Take arbitrary $0<=b_r<=1$ supported on (3). Form the sequence of products $r q in I$ with $q$ prime, weighted by $b_r$, and let $S_b$ denote its total mass. For fixed $0<delta<1/20$ we claim, for every $A_1>0$,
#eq(104)[#smallfrm[$ sum_(d<=X^(1/2-delta), d " odd") abs(sum_(r q in I, r q equiv -h mod d) b_r-S_b/ph(d)) ll_(delta,A_1) X L^(-A_1). $]]
Throughout, the inner sum includes all prime multipliers, with no restriction on the translated value other than the congruence displayed.

Use the boxes on page 9, now with the two variables $r,q$ and only the two product boundaries. The total number of representations of an integer is at most the number of its prime factors above $X^c/2$, which is bounded. Thus exactly the same boundary argument applies even after arbitrary choices of $b_r$.
#pagebreak()
For every modulus the principal character excludes products with a factor dividing that modulus. The total correction to the reference in (104) is
#eq(105)[$ ll L sum_(r q in I) b_r sum_(p divides r q) 1/(p-1) ll X^(1-1/5500) L. $]
This uses the bound for the number of input factors and $sum_(d<=X,p divides d) 1/ph(d) ll L/(p-1)$. The factors of $r$ may now enter the sifting moduli, so omitting this correction without a bound would be unjustified.

In each retained box use (31) and (32). The first coefficient $b_r$ has sum of squares at most the length of its dyad. The restriction of coprimality with the auxiliary factor $l$ is imposed on both coefficients and cannot increase these sums of squares. Both lengths are at least a fixed power of $X$. At small conductors use Siegel–Walfisz solely on the prime $q$. These estimates prove (104) with constants independent of all the $b_r$.

Upper sieve $r q+h$ through $X^(1/5)$ at level $X^(1/2-delta)$. Equations (20)–(21), (23) and (104) give
#eq(106)[#smallfrm[$ sum_r b_r abs(Q_r) <= (2/(1/2-delta)+o(1)) SS/L S_b+O_(delta,A_1)(X L^(-A_1)). $]]
By the prime number theorem on the full rows,
#eq(107)[$ SS/(L XX) S_b=(1+o(1)) sum_r b_r mu_r. $]
The error here is relative to the selected mass. No lower bound on that mass is needed.
#pagebreak()
Take $delta$ so small that $2/(1/2-delta)<4+epsilon/2$. Divide (106) by $XX$ and take the selector $b_r=ind_(Z_r>4+epsilon)$. The left side is $sum_r b_r mu_r Z_r$. Absorption with (107) gives (102) by taking $A_1>A_0+2$.

The exceptional rows contribute $o(1)$ to (8) by (90) and (102). On the rest use $Z_r^2<=(4+epsilon)Z_r$. Applying Lemma 2 with $g=w$ and taking $epsilon$ to zero proves (103). #fin

== What the uniformity gives for higher moments

Put $J_X=integral w dif mu$. For any fixed positive integer $m$ the same proof gives
#eq(108)[$ limsupd_(X->infinity) 1/J_X integral w Z^m dif mu <=4^(m-1) d_+. $]
Indeed on the nonexceptional set $Z^m<=(4+epsilon)^(m-1) Z$, and (90) again applies elsewhere. The factorial moment after division by $k_r^m$ has the same limit superior since $min_r k_r$ tends to infinity.

The restriction to full rows matters. In (104) a selected row permits every prime $q$ in the corresponding interval. An arbitrary selection of individual short blocks from (40) can depend jointly on $r$ and $q$. It is not covered by the large sieve argument used here. Nor does (102) exclude the values zero and two in Proposition 9. In particular, it leaves room for an excess carried entirely by scores below the exceptional threshold.
#pagebreak()
= Distribution beyond one half for selected rows

We give a further refinement using the convolution estimate and upper sieve support of Pascadi [7]. No such improvement is used in Theorem 6 or Theorem 10. Define the continuous function
#eq(109)[$ P(t)=cases(3/5& c<=t<=1/3,min(1-t,(2+3t)/5)&1/3<t<=b). $]

*Theorem 11.* Using [7, Propositions 4.4 and 5.2] and the linear sieve mass estimate of [4, (362)–(365)], for fixed $epsilon,A_0>0$ we have
#eq(110)[$ sum_(r:Z_r>2/P(t_r)+epsilon) mu_r ll_(epsilon,A_0) L^(-A_0), $]
#eq(111)[$ limsupd_(X->infinity) R_h(X)<3.538. $]

*Proof.* Work on a sufficiently short fixed interval of $t$ and take a level exponent $s$ strictly below the minimum of $P$ there. We need the estimate
#eq(112)[#smallfrm[$ sum_r b_r abs(Q_r) <=(2/s+o_*(1)) SS/L S_b+O(X L^(-A_1)) $]]
for arbitrary selectors supported on this interval. Here $o_*(1)$ can be made as small as desired by first fixing a sufficiently small auxiliary exponent $eta$ and then taking $X$ sufficiently large. The last error allows every fixed $A_1$, with constants depending on the fixed parameters. We may assume $s>1/2$.

Set $D=X^s$, $z=X^eta$, $sigma=sqrt(eta)/4$. For products $d$ of distinct primes $p_1>dots>p_j>z$ use the upper support
#eq(113)[$ p_1 dots p_(i-1) p_i^3<D quad (i<=j, i " odd"). $]
Include the empty product. The number of slots is bounded at fixed $eta$.
#pagebreak()
== Sieve weights and the main term

The sum of the Möbius weights in (113) over divisors of the translated number is nonnegative by the upper Rosser rule. Multiply it by a nonnegative upper fundamental lemma weight at level $X^sigma$ for avoidance of the odd primes through $z$, with coefficients of absolute value at most one. The resulting product majorizes the prime indicator on the interval of translates. Every modulus in this expansion is $e d$ with all prime factors of $e$ at most $z$. This decomposition is unique.

The needed assertion from [4, pp. 97–98] for the ordinary sieve mass is
#eq(114)[$ L product_(p<=z)(1-1/p) sum_(d " in "(113)) mu(d)/d<=2/s+o_*(1). $]
For clarity, multiply the nonnegative upper divisor sum by the exact small-prime avoidance indicator on ordinary integers. This is bounded by the full upper Rosser sum at ratio three since they agree on integers surviving the small primes. The ordinary linear upper estimate has coefficient $2/s$. For the lower comparison on the small primes use the lower fundamental lemma weight at level $X^sigma$. Each product modulus occurs once and $s+sigma<1$, so rounding costs $o(X/L)$. The relative error of the fundamental lemma is exponentially small in $sigma/eta$, giving (114).

On the products $r q$ the local factors at odd primes use $1/(p-1)$. The small-prime product is therefore $(SS+o(1))$ times the full product through $z$ in (114). For $d$ the replacement of $1/ph(d)$ by $1/d$ costs $o(1/L)$ at fixed $eta$, since $sum_d 1/d ll 1/eta$ and $P^-(d)>z$. Removal of coprimality with the input in the principal sums is covered by (105). Hence the principal terms satisfy (112). It remains to justify the signed sum of progression errors.
#pagebreak()
== Allocation of the three modulus factors

Write $N$ for the dyadic scale of $q$, $t'=log(N)/L=t+O(1/L)$. The other coefficient is $b_r$ on its dyad. The prime coefficient on any subinterval of the first dyad satisfies [7, Definition 4.3]. For small moduli use Siegel–Walfisz and remove the primes dividing the auxiliary integer, at a cost bounded by its divisor count. At larger moduli use the trivial progression bound and the reciprocal totient estimate. The primes in the first dyad exceed $X^(1/(log L)^3)$ for sufficiently large $X$.

Write $u_i$ for the exponents of three groups of modulus factors. The strict inequalities needed for [7, Proposition 4.4] are
#eq(115)[#smallfrm[$ u_1<t', quad 2t'+u_2+2u_3<1, quad 2t'+5u_2+2u_3<2. $]]
All must have fixed positive slack for the chosen level. The residue is $-h$, coprime to all the moduli.

For $N<=X^(1/3+delta)$ choose $0<delta<10^(-5)$ so small that $s<3/5-50delta$ on the part meeting $t<=1/3$. We split at $1/3$ before selecting $s$, so that intervals wholly above it may be treated by the next argument whenever $s>=3/5$. By [7, Proposition 5.2], with $N>=X^(2delta)$, every list (113) at this smaller level has a factorization with slack $delta$ in (115), since the upper supports are nested.

When $t'>=1/3-O(1/L)$, use two groups alone. At the limiting capacities
#eq(116)[$ u_1=t', quad u_2=s-t', quad u_3=0 $]
the last two left sides of (115) are $t'+s$ and $5s-3t'$, strictly below one and two by (109). Decrease the first capacity by a small fixed amount and increase the second by the same amount.
#pagebreak()
For each $i$, (113) gives $p_1 dots p_(i-1) p_i^2<D$, at an even index by the preceding odd test. Thus the sum of the two remaining capacities exceeds twice the exponent to be placed. Put the primes into the groups in decreasing order, each time choosing a group with sufficient room. This proves the required allocation. In either argument put $e$ into the first group, after taking $eta$ so small that $sigma$ consumes less than half the available slack.

To separate the coefficients, use intervals of relative mesh $L^(-K)$ on every large-prime slot at fixed $eta$. Remove ties and boxes crossing a boundary of (113). For each such boundary sum one prime last in its interval of relative width $O_eta(L^(-K))$. The reciprocal cost is $O_eta(L^(-K)+1/z)$ by summation over integers. The other slots have bounded reciprocal mass. The number of product representations is bounded, and each residue costs $O(X/(e d))$ before multiplying by that bound. The principal sum costs at most an additional logarithm. This absorbs the small divisor sum and gives any prescribed saving by choice of $K$.

On the retained boxes freeze a valid allocation using one representative. The slack persists throughout the box. Each group has a coefficient of absolute value at most one by disjointness of prime intervals and recognition of the small divisor. The product boundaries on $r q$ can be handled as on page 29. Apply [7, Proposition 4.4] after dyadic subdivision, with the saving chosen after fixing the meshes. This proves (112).

Taking $s$ sufficiently close to the minimum on each interval and using continuity gives (110) by the proof of (102). Thus in (91) replace $4/t$ by $2/P(t)$. In (96) use $p_j=3/5$ for $x<1/3$ and $p_j=min(1-y,(2+3x)/5)$ otherwise. The upper integer is now
#eq(117)[$ sum_j ceil(2 h_j/p_j)=2811475708172. $]
Divide by the first sum in (96) and multiply by $d_+$ to obtain (111). #fin
#pagebreak()
= Inserting an even number of small primes

The score in (97) is unchanged when the cofactor is multiplied by two new primes. We now examine this invariance for the genuine counts. Throughout this section the range of the prime $q$ stays fixed when we multiply $r$. The size of the translated number changes. Its distance from the corresponding product is always two.

We use the marked prime estimate of Hughes [8, Theorems 12 and 36] as an explicit hypothesis. Here is the precise form needed. Fix the band parameter two, the upper exponent $1/4$, the initial exponent $1/10$ and a saving $A_0>0$. There are $k,B_0,C_0$ such that at scale $x$, with $L_x=log x$, the grid
#eq(118)[#smallfrm[$ C_0 log L_x<=s_1<=L_x^(1/10), quad s_(i+1)=16s_i, quad 2s_i<=L_x^(1/4) $]]
has the following property. Take any $k$ distinct bands of primes $(exp(s_i),exp(2s_i)]$. On products $u$ of one prime from each of those bands let $xi(u)$ be a product of coefficients of absolute value at most one on the individual primes. For $L_x^(B_0)<=v<=exp(L_x^(9/10))$ put
#eq(119)[$ Lambda_v(n)=ind_(P^-(n)>v) product_(p<=v)(1-1/p)^(-1). $]
The estimate used is
#eq(120)[#smallfrm[$ sum_j abs(sum_(u:x<u j+h<=2x) xi(u)(Lambda-Lambda_v)(u j+h)) ll x L_x^(-A_0). $]]
Here $Lambda$ is the von Mangoldt function. The sum over $j$ permits a selection after any tests on the integer $j$ alone.

We need (120) on several adjacent dyads. The grid in (118) will be the same on every one of them.
#pagebreak()
== Two sizes of the added primes

Take $A_0=40$ and $B>max(100,B_0+40)$. Set $l=log L$, $v=L^B$. Choose either start below, with fixed $C$.
#eq(121)[$ s_1=C l quad "or" quad s_1=l^3, quad C>2(B+C_0+1). $]
The first choice keeps the inserted products below a fixed power of $L$. The second will also allow selections of individual inputs. Use the first $m$ bands where $m$ is any fixed integer with $m>=k$. Within each band use only primes in
#eq(122)[$ P_i<p_i<=2 P_i, quad P_i=exp(s_i). $]
Take the $p_i$ independently and uniformly in their intervals. Put $a_S=product_(i in S)p_i$ for $S subset.eq {1,dots,m}$. An empty product has value one. Define
#eq(123)[$ H_h(n)= (log n) ind_(n " prime") $]
for $n>1$. The subscript records the intended translation.

*Lemma 12.* Let $calR_X$ be the integers of $I$ with least prime exceeding $X^(1/6000)$. For every $S$ with $abs(S)>=k$ and either start in (121),
#eq(124)[#smallfrm[$ sum_(n in calR_X) abs(EE (H_h-Lambda_v)(a_S n+h)) ll X L^(-35). $]]
In fact one may leave all but $k$ of the choices of $p_i$ outside the absolute value, averaging over those choices after taking the absolute value.

*Proof.* Select $k$ indices of $S$ to form $u$ and let $b'$ be the product of the other chosen primes. Put $Y=product_(i in S)P_i$. All $a_S n+h$ lie in the union of a bounded number of disjoint dyads of scales comparable to $Y X$. Since $log Y=O_m(l^3)$, the starts in (121) satisfy (118) at every one of those scales.
#pagebreak()
Use the indicators of (122) for the coefficients in (120). In each dyad take $j=b'n$. This determines both $n$ and all factors in $b'$ because the intervals are disjoint and the prime divisors of $n$ are larger than every inserted prime. Consequently
#eq(125)[#smallfrm[$ sum_(n in calR_X) sum_(b') abs(sum_u (Lambda-Lambda_v)(u b'n+h)) ll_m X Y L^(-40). $]]
Here (125) uses the triangle inequality across dyads, with the same $j$ kept throughout. The number of tuples is
#eq(126)[$ asymp_m Y product_(i in S) 1/s_i gg_m Y l^(-3m) $]
by the prime number theorem. The loss $l^(3m)$ is eventually smaller than $L$ even when $m$ is a very large fixed integer.

A prime power of exponent at least two has at most one representation as $a_S n+h$ with these conditions, by the same unique recovery. There are $O_m((X Y)^(1/2) L)$ such powers. Their combined logarithmic weight is negligible after division by (126), proving (124). #fin

== Rows after insertion

Let $Pi_r$ denote the number of primes in $(Y_r,2Y_r]$, with $Y_r$ as in (4). Put
#eq(127)[#smallfrm[$ U_S(r)=1/(SS Pi_r) sum_(Y_r<q<=2Y_r,q " prime") EE H_h(a_S r q+h). $]]
The prime multiplier is always drawn from the original row. All normalizations remain the same as $S$ changes. The prime number theorem and (90) give
#eq(128)[$ U_emptyset(r)=Z_r+O(1/L) $]
uniformly. For example $Pi_r=Y_r/(t L)(1+O(1/L))$, and every logarithmic weight in the empty case is $L+O(1)$.
#pagebreak()
*Theorem 13.* Assume (120). For either start in (121) and every $S$ with $abs(S)>=k$,
#eq(129)[$ integral abs(U_S-1) dif mu ll_m L^(-30). $]
The estimate holds also if the expectation over any $abs(S)-k$ of the inserted primes is taken outside the absolute value. In that assertion the inner expression uses only the remaining $k$ averages. For the second start in (121) we also have
#eq(130)[#smallfrm[$ EE H_h(a_S n+h)=SS+o(1) $]]
uniformly for all but $O_m(X L^(-34))$ inputs in $calR_X$, simultaneously at both signs and every such $S$. For the first start the error $o(1)$ in (130) can be replaced by any fixed positive tolerance by first choosing $C$ sufficiently large.

*Proof of (129).* Replacing $H_h$ by $Lambda_v$ in (127) costs $O_m(L^(-34))$ in the integral of the absolute error. Indeed $mu_r/Pi_r ll L/X$, each $n=r q$ belongs to $calR_X$ and admits only boundedly many representations since $q>X^c/2$. Apply (124), including its last assertion if needed.

For each individual $a_S,r$, the coefficient $a_S r$ is coprime to the product of all primes through $v$. In the prime variable $q$ exclude the unique reduced root of $a_S r q+h$ at each odd prime through $v$. There is no exclusion at two. The resulting main term in the average over $q$, including the normalizing factor of (119), is
#eq(131)[$ 2 product_(2<p<=v)(1-1/(p-1)^2)=SS+O(1/v). $]
The product is independent of all choices of inserted primes and of the cofactor.
#pagebreak()
For a uniform error bound in (131), use the fundamental lemma at level $Y_r^(1/3)$. The ratio $log(Y_r)/(3 log v)$ is bounded below by a constant times $L/l$. Thus the relative errors in the two principal estimates save every fixed power of $L$. The progression errors on the prime variable save every fixed power as well, by Bombieri–Vinogradov with the maximum over reduced classes. The factor $O(log v)$ from (119) is harmless. This proves (129) since $B>40$ and the total measure in (10) is bounded.

*Proof of (130).* By (124) outside the indicated exceptions the replacement error is at most $L^(-1)$. For any fixed $n$ freeze all but one of the inserted primes. The coefficient multiplying this prime is again coprime to the product of primes through $v$. Use the preceding argument with $P_i$ in place of $Y_r$, now with sieve ratio
#eq(132)[$ log(P_i)/(3 log v) >= s_1/(3 B l). $]
For $s_1=l^3$ this tends to infinity. The errors from Bombieri–Vinogradov at scale $2P_i$ are $O_A(P_i/(log P_i)^A)$ for every fixed $A$. After division by the prime count and multiplication by $O(log v)$ they still tend to zero. For $s_1=C l$ the ratio is at least $C/(3B)$. Taking $C$ sufficiently large makes the limiting fundamental lemma error smaller than any prescribed tolerance. There are only finitely many sets and signs. #fin

In (129) it matters that the final average is over the full prime interval in the original row. For (130) this prime average is unavailable. The relative sizes of $P_i$ and $v$ then determine the accuracy of the local comparison.
#pagebreak()
== Simultaneous selection by primality of the original translate

For $s_1=l^3$ the error in (130) may be used after a selection of individual inputs of size $gg X L^(-A)$ for any fixed $A<33$. More precisely, take any set $calC subset.eq calR_X$ of this size. For $abs(S)>=k$,
#eq(133)[#smallfrm[$ EE sum_(n in calC) ind_(a_S n+h " prime")=(SS+o(1)) abs(calC)/L. $]]
For the exceptional inputs use the bound one. On the rest use (130) and $log(a_S n+h)=L+O_m(l^3)$, uniformly. No independence of the selection from the prime tests in (130) is required.

For example, take $calC$ to consist of the distinct products $r q$ with $D_r=1$, $q in Q_r$, using either fixed sign in the definition of $Q_r$. If $tau<=0.001$, Lemma 3 gives more than $5.003 XX$ such products. We may use (133) with the same or the opposite sign on the dilated product. For $n$ already selected the number of prime factors of $a_S n$ has the same parity as that of $n$ if $abs(S)$ is even.

More generally take any fixed positive integer $j$, independent choices $a_(S_1),dots,a_(S_j)$ as in (122), and fixed signs $h_i=plus.minus 2$. If $A+j<34$ then
#eq(134)[#smallfrm[$ EE sum_(n in calC) product_(i=1)^j ind_(a_(S_i)n+h_i " prime") = (SS^j+o(1)) abs(calC)/L^j. $]]
Each set has at least $k$ indices. For repeated index sets take fresh independent samples. This follows by multiplying the conditional estimates for each nonexceptional $n$. It does not give a product estimate with a common random choice at different inputs.
#pagebreak()
= How much change is forced by inserting two primes?

Take $m$ even with $m>=k$ and put $d=m/2$. In the grid of (121) take $S_i={1,dots,2i}$ for $0<=i<=d$. Write $U_i=U_(S_i)$, with $U_0$ referring to the empty set. Put $M_X=integral dif mu$, $J_X=integral w dif mu$ and
#eq(135)[$ L_i=1/M_X integral abs(U_i-U_(i-1)) dif mu, $]
#eq(136)[$ B_i=(1/J_X integral w (U_i-U_(i-1))^2 dif mu)^(1/2). $]
The differences are taken after averaging over inserted primes. All original rows in (3) occur. Neither statistic uses $D$ to select a subset.

*Theorem 14.* Under (120), for either grid and either shift,
#eq(137)[$ 2 tau + M_X sum_(i=1)^d L_i >=1.88972-o(1), $]
#eq(138)[$ tau + sqrt(9.045 dot 7.876) sum_(i=1)^d B_i >=0.95379-o(1). $]
In particular on sufficiently large scales
#eq(139)[#smallfrm[$ max_(1<=i<=d)L_i<=0.0409/d quad ==> quad tau>0.0019, $]]
#eq(140)[#smallfrm[$ max_(1<=i<=d)B_i<=0.1125/d quad ==> quad tau>0.0042. $]]
The integers $d$ and $m$ are fixed as $X$ varies. The result also holds for any fixed permutation of the indices, and the starting choice of sign may be made separately for each scale.

The two estimates locate the necessary change in a chain of insertions preserving parity. They do not require prime values to occur at the same $q$ at successive steps.
#pagebreak()
*Proof.* By (10) and (27),
#eq(141)[#smallfrm[$ M_X<=2 dot 5.5 dot 0.56147 log((b(1/2-c))/(c(1/2-b)))+o(1)<46.108. $]]
From (12), (13) and (128),
#eq(142)[$ integral D(U_0-1) dif mu>=0.955696-tau-o(1). $]
The total integral of $U_0-1$ is at most $0.00047 M_X+o(1)$. Use the test $2D-1$ and (129) at the last step. Then
#eq(143)[#smallfrm[$ M_X sum_i L_i >=integral (2D-1)(U_0-U_d) dif mu $]]
#eq(144)[#smallfrm[$ >=2(0.955696-tau)-0.00047 dot 46.108-o(1). $]]
This proves (137).

For (138) use the coefficient $B_r$ of (71), here denoted $B(r)$ to distinguish it from the sizes in (136). It is bounded, so by (72), (128) and (129),
#eq(145)[#smallfrm[$ integral B(r)(U_0-U_d) dif mu = integral (D-a)(Z-1) dif mu+o(1) $]]
#eq(146)[#smallfrm[$ >=0.953792876-tau-o(1). $]]
Apply Cauchy's inequality to each successive difference with $integral B(r)^2/w dif mu<=7.876+o(1)$ from (73) and (85). The factor $J_X$ tends to $J<9.045$. This gives (138). The two numerical statements follow from
#eq(147)[#smallfrm[$ 1.88972-46.108 dot 0.0409>0.0038, quad
 0.95379-0.1125 sqrt(9.045 dot 7.876)>0.0042. $]]
#fin
#pagebreak()
= Opposite changes for the same multiplier

Use the first start in (121), so that every allowed product $a$ is at most a fixed power of $L$. Here we keep the multiplier instead of averaging it inside a row. Put
#eq(148)[#smallfrm[$ Z_r^([a])=1/k_r sum_(Y_r<q<=2Y_r,q " prime") ind_(a r q+h " prime"), $]]
#eq(149)[$ tau_a=1/XX sum_(n in I,n " prime") ind_(a n+h " prime"). $]
The superscript in (148) is an index. In particular $Z_r^([1])=Z_r$ and $tau_1=tau+o(1)$. The set $D$ refers to the original cofactor, before insertion.

*Theorem 15.* Assume (120) and take $m$ even with $m>=k$. For all sufficiently large $X$ with $tau<=0.001$, more than $3%$ of the products $a=p_1 dots p_m$ from (122) satisfy all three conditions
#eq(150)[$ tau_a>=0.90, $]
#eq(151)[$ integral D(Z-Z^([a])) dif mu>0.818, $]
#eq(152)[$ integral (1-D)(Z^([a])-Z) dif mu>0.774. $]
For each of these products we also have
#eq(153)[#smallfrm[$ mu{r:D_r=1, Z_r-Z_r^([a])>0.15}>0.052, $]]
#eq(154)[#smallfrm[$ mu{r:D_r=0, Z_r^([a])-Z_r>0.01}>0.078. $]]

The assertion holds separately for either fixed shift. Both inequalities in (153)–(154) concern the same $a$ and the same sign. The sets of $r$ are necessarily disjoint. Each $a$ consists of an even number of distinct primes smaller than every prime factor of the original $r q$.
#pagebreak()
== Uniform sieving with the multiplier present

*Lemma 16.* For the products $a$ in Theorem 15, including partial products and the empty choice, uniformly in $a$ we have
#eq(155)[$ tau_a<=4+o(1), quad d_- M_X-o(1)<=integral Z^([a]) dif mu<=d_+ M_X+o(1), $]
#eq(156)[$ tau_a+integral D Z^([a]) dif mu<=9 F(9/2)+o(1). $]
For each fixed $epsilon>0$,
#eq(157)[$ mu{r:Z_r^([a])>4+epsilon} ll_(epsilon,A) L^(-A) $]
for every fixed $A>0$. The implicit constants may depend on the fixed band parameters.

*Proof.* Write $a<=L^E$ for a fixed $E$. Every prime factor of $a$ exceeds $L^C$ and there are at most $m$ such factors. In particular $a/ph(a)=1+O_m(L^(-C))$. For (149) sieve the form $a n+h$ with prime source $n in I$. The primes dividing $a$ have no roots. At the other odd primes the unique root is a unit. The maximum over reduced classes in Bombieri–Vinogradov is uniform in $a$. At level $sqrt(X)L^(-B_1)$ and cutoff $X^(1/5)$ the upper coefficient tends to four, with a local correction $1+o(1)$ from divisors of $a$.

For the full mean repeat the prime-source argument of (23)–(25) with the source prime now in $a I+h$ and with progression modulus $a q d$. Use $sqrt(X)L^(-B_1)/a$ as the available level for $q d$. The available exponent is still one half in the limit. The prime $q$ is the largest factor of $q d$, so multiplicity of the moduli is unchanged for fixed $a$. Choose the savings in Bombieri–Vinogradov after $E$ is fixed.
#pagebreak()
The initial density now contains $a/ph(a)$ and a logarithmic correction $1+O_E(l/L)$ from the change of interval. For $p divides a$ the conditional density of $p divides r$ is $1/p$ instead of $1/(p-1)$ since the modulus already contains $p$. The product of these changes is $1+o(1)$. This proves the second part of (155).

In (156) start with primes $a n+h$, $n in I$, and impose $P^-(n)>X^c$. Use the same argument with modulus $a d$ and cutoff $X^c$. The sieve ratio tends to $9/2$ and the upper coefficient is $9F(9/2)$. The contribution of prime $n$ is $tau_a$. The products counted by $D$ are distinct and composite, but $q$ can lie between $X^c/2$ and $X^c$. For this strip fix $q$ and use the upper sieve on $r$ and $a q r+h$, with cutoff $X^(1/20000)$. The primes dividing $a$ have only one root, giving only a bounded correction. This costs $O(X/(q L^2))$ per prime $q$ and $o(XX)$ in total. This proves (156).

Finally apply (104) to the moduli coprime to $a$, taking the reduced class $-h overline(a)$ at modulus $d$. In the proof by characters, the factors from evaluating the character at that class have modulus one. The product strip argument on page 29 now uses the divisor count of $a n+h$. Its second moment over $n in I$ is bounded by the corresponding sum through $2X L^E$, so the mesh can be chosen after $E$. This gives (157) by (106)–(107). The individual bound (90) holds with an additional uniform $o(1)$ by the same omission of primes dividing $a$. #fin
#pagebreak()
== Many simultaneous examples

*Proof of Theorem 15.* We first prove
#eq(158)[$ EE_a tau_a=1+o(1). $]
Apply (124) to $n$ prime in $I$. Average the model over these primes for each fixed $a$, using precisely the argument of (131) with coefficient $a$ and row length $X/2$. The average of $H_h(a n+h)$ over the two variables is $SS+o(1)$. On prime values the logarithmic weight is $L+O_E(l)$. The prime number theorem and the definition of $XX$ give (158).

By the first bound in (155), the proportion satisfying (150) has lower limit at least
#eq(159)[$ (1-0.90)/(4-0.90)=1/31>0.03. $]
Since the intervals in (122) are disjoint, each tuple yields a different product. Now fix any $a$ satisfying (150). For $tau<=0.001$ use (12), (156) and $F(9/2)<0.565097$ from page 11. Then
#eq(160)[#smallfrm[$ integral D(Z-Z^([a])) dif mu>=5.0209-0.016004-0.001-9 dot 0.565097+0.90-o(1) $]]
which is greater than $0.818$. By (155) the difference of the two total means in absolute value is at most $0.00094 dot 46.108 +o(1)<0.04335$. Subtracting gives (152).

Off exceptional sets the scores are nonnegative and bounded by $4+epsilon$, and the exceptional integrals are negligible by (157) and the individual upper bound. Using (13), (141), then taking $epsilon$ to zero, the lower limits of the two measures are at least
#eq(161)[#smallfrm[$ (0.818-0.15 dot 4.0492)/4>0.052, quad (0.774-0.01 dot 46.108)/4>0.078. $]]
This proves the theorem. #fin
#pagebreak()
= Preserving all small congruences during insertion

We strengthen Theorem 15. One may impose simultaneous agreement with the original product at every modulus through $floor(log log X)$ and at one additional modulus as large as $log X$. This uses a correction by two prime factors and does not require that the primes in (122) be uniformly distributed at these moduli.

Choose any integer $1<=M<=L$, possibly depending on $X$, and put
#eq(162)[$ W=M lcm(1,2,dots,floor(l)). $]
By the prime number theorem for the sum of the von Mangoldt function,
#eq(163)[$ L^(1+o(1))<=W<=L^(2+o(1)). $]
Every prime through $floor(l)$ divides $W$.

*Theorem 17.* Assume (120) and use the first grid of Theorem 15. There is a family $calA$ of distinct squarefree products of exactly $m+2$ primes with
#eq(164)[$ a equiv 1 mod W, quad P^-(a)>l, quad a<=L^E $]
for a fixed $E$. Its cardinality is at least $1/W$ times the number of original tuples. Uniformly in $M$,
#eq(165)[$ 1/abs(calA) sum_(a in calA) tau_a =1+o(1). $]
For sufficiently large $X$ with $tau<=0.001$, more than three percent of $calA$ satisfy (150)–(154) simultaneously for the fixed sign.

For these same multipliers and for every integer $n$,
#eq(166)[$ a n+h equiv n+h mod d quad (d<=floor(l) " or " d=M). $]
For large $X$ the input $r q$ has no prime factor in common with $a$. Thus even the parity of the number of distinct prime factors of the input is preserved.
#pagebreak()
== A correction by two primes

*Proof.* Let $u$ denote the product of the original $m$ primes. Every $u$ is a unit modulo $W$ for large $X$. Choose a reduced residue $b_0$ containing a maximal number of the products. Its proportion is at least $1/ph(W)>=1/W$. It can be chosen independently of the sign of the shift.

We require distinct primes $p_1',p_2'$ with
#eq(167)[$ p_1' p_2' equiv overline(b_0) mod W, quad p_1',p_2' ll (2W)^6. $]
Here $overline(b_0)$ denotes the inverse class. If $b_0$ is not one, use classes $overline(b_0)$ and one modulo $W$. If $b_0$ is one, use the two classes one and $1+W$ modulo $2 W$. Both latter classes are units since $W$ is even. The least-prime bound of Linnik with exponent six [9] proves (167). Each chosen prime exceeds $l$ and both lie below $P_1$ since $C>80$.

Put $g=p_1' p_2'$ and take
#eq(168)[$ calA={g u:u equiv b_0 mod W}. $]
This gives (164) and the size assertion, since the disjoint intervals give unique factorization with the primes in the specified order. In particular $g<=L^(24+o(1))$.

There are two different costs in using (120) here. The argument to which it is applied has been enlarged by $g$, while restriction of the average to the selected class costs at most $W$. We verify that these costs occur only once each.
#pagebreak()
== Restriction to the chosen residue class

Set $Y=product_(i=1)^m P_i$. At the dyadic scales comparable to $g Y X$ use the character expansion
#eq(169)[$ ind_(u equiv b_0 mod W)=1/ph(W) sum_(chi mod W) overline(chi(b_0)) chi(u). $]
Each character splits as a product of coefficients of modulus one on the permitted prime intervals. In the argument of (125) apply (120) to the first $k$ primes. The others, with product $b'$, go into the variable $j=g b' n$. Dividing by the fixed $g$ and factoring recovers $b'$ and $n$ uniquely on $calR_X$. The character value on $b'$ is then a coefficient of modulus one at $j$.

By the triangle inequality and the normalization in (169), the sum of the absolute errors over $n$ before averaging over $calA$ is
#eq(170)[$ ll_m g Y X L^(-40). $]
No factor $ph(W)$ is lost in (170). The proper prime powers are negligible by the argument after (126), now dividing by $g$ as well when recovering the factors. The size bound for $calA$ and (126) show that
#eq(171)[#smallfrm[$ sum_(n in calR_X) abs(1/abs(calA) sum_(a in calA)(H_h-Lambda_v)(a n+h)) $]]
#eq(172)[$ ll_m X L^(-40) g W l^m ll_m X L^(-13). $]
Indeed $g W<=L^(26+o(1))$ and $l^m=L^(o(1))$. The grid in (118) remains valid at all the scales used. All bounds are uniform in the choice of $M$.
#pagebreak()
For $n$ prime in $I$ evaluate the model separately at each $a$. In (131) a prime $p divides g$ below the model cutoff has no excluded residue. Its correction to the main term is $(p-1)/(p-2)$. The product of these corrections is $1+O(1/l)$ because there are only two primes and each exceeds $l$. Thus the model still has average $SS+o(1)$ on the prime inputs. Dividing (172) by their number and using the uniform logarithmic weight $L+O_E(l)$ proves (165).

All assertions of Lemma 16 continue to hold. Indeed the number of prime factors of the multiplier stays bounded and the only change in the local estimates is a factor $1+O_m(1/l)$ tending to one. The power $E$ is fixed before selecting the logarithmic savings for progressions. Applying (159)–(161) completes the proof of Theorem 17. #fin

== A consequence for scores depending on local data

For every $a$ as in (164), define the difference
#eq(173)[$ D_X(a)=integral abs(Z_r-Z_r^([a])) dif mu. $]
Under the small twin count of Theorem 17 more than three percent of the choices have
#eq(174)[$ D_X(a)>0.818+0.774=1.592. $]
Indeed the two lower bounds are on disjoint sets of rows. On the other hand any rule assigning the same score to $r$ and $a r$ whenever their prime factor counts agree modulo two and (166) holds gives zero change. In particular for any such predictions $F_r$ the two errors satisfy, for the choices in (174),
#eq(175)[#smallfrm[$ integral abs(Z_r-F_r) dif mu + integral abs(Z_r^([a])-F_r) dif mu >1.592. $]]
The multiplier can depend on the modulus. The same multiplier works on every row in these integrals.
#pagebreak()
= A change at a single pair of primes

We can preserve congruences at every step of a chain, at a reduced range of moduli. We can also force both changes in Theorem 15 to occur at the *same step*. For this purpose we enlarge the set of cofactors. The selected part where $D=1$ stays exactly the same.

Fix $m>=max(k,2)$ with $k$ from (120), and use the first start in (121). Fix any positive integer $M<=L^(2/m)$. Put
#eq(176)[$ W=M lcm(1,2,dots,floor(2l/m)). $]
For each $i<=m$ let $calP_i$ be the primes in (122) in a most numerous reduced class $b_i$ modulo $W$. Choose distinct primes $u_i$ in the inverse classes by the construction below. Take the $p_i$ independently and uniformly in $calP_i$ and define
#eq(177)[$ a_0=1, quad a_i=product_(j=1)^i u_j p_j. $]
In particular $a_i equiv 1 mod W$ and $a_i/a_(i-1)$ has exactly two prime factors.

Let $s>=6$ be a fixed integer with
#eq(178)[$ 30/(s-1)!<0.001/m. $]
In (3) replace $beta$ by $beta_s=(1/2-t)/s$, and use $mu_s$ for the measure (5) on the resulting rows. Keep $D$ as before. Define the two changes on passing from $b'$ to $b' u p$ by
#eq(179)[#smallfrm[$ G(b',u,p)=integral D(Z^([b'])-Z^([b'u p])) dif mu_s, $]]
#eq(180)[#smallfrm[$ H(b',u,p)=integral (1-D)(Z^([b'u p])-Z^([b'])) dif mu_s. $]]
The counts in (179) are independent of $s$. The second integral takes the difference in the other direction.
#pagebreak()
*Theorem 18.* Assume (120). For all sufficiently large $X$ with $tau<=0.001$, there is an index $i$ for which the following happens on a proportion greater than $0.003/m$ of the choices of $p_1,dots,p_i$:
#eq(181)[#smallfrm[$ G(a_(i-1),u_i,p_i)>0.90/m, quad H(a_(i-1),u_i,p_i)>0.899/m. $]]
In particular there is a single fixed prefix $b'=a_(i-1)$ for which more than $0.003/m$ of the primes $p in calP_i$ satisfy both inequalities. The two arguments compared in every test agree modulo $W$, as do the translated values. The two cofactors have the same parity of the number of prime factors, with or without multiplicity.

*Proof.* Since $W<=L^(4/m+o(1))$, choose distinct primes
#eq(182)[$ u_i equiv overline(b_i) mod W, quad u_i ll_m W^6 $]
as follows. Use modulus $2^j W$ with $m<=2^j<2m$. Each reduced class modulo $W$ has $2^j$ reduced lifts because $W$ is even for large $X$. Use distinct lifts for repeated classes and apply [9]. Thus all $u_i$ exceed $2l/m$ and are below $P_1$. They do not divide any of the original $r q$ in this enlarged population once $X$ is large at fixed $s$.

The product $g=product_i u_i$ is at most $L^(24+o(1))$. The proportion retained in restricting the $m$ prime intervals is at least
#eq(183)[$ ph(W)^(-m)>=L^(-4-o(1)). $]
This time (120) can use the separate class indicators directly as coefficients. Using the variable $j$ of page 50, the total error for the analogues of (171)–(172) is $O_m(X L^(-11))$ after division by the number of retained tuples.
#pagebreak()
For the selected rows $D=1$, the products $r q$ still lie in $calR_X$ and each is represented once. Repeating the argument in (129) for these rows, and then removing the logarithmic weights $L+O_m(l)$, gives
#eq(184)[$ EE integral D Z^([a_m]) dif mu_s = integral D dif mu_s+o(1). $]
In evaluating the model, the factors of $g$ contribute a relative $1+O_m(1/l)$ as on page 51. The removal of logarithmic weights is multiplicative on the nonnegative prime terms and $Pi_r SS/(L k_r)=1+O(1/L)$ uniformly.

From (12), (13) and (184) we obtain
#eq(185)[#smallfrm[$ sum_(i=1)^m EE G(a_(i-1),u_i,p_i) >= 0.955696-tau-o(1). $]]
In particular one index gives expectation greater than $0.954/m$. We have $G<17$ uniformly, because the positive part is bounded by the first count, whose integral on $D$ is at most $4 dot 4.0492+o(1)$ by (157) and the bounded individual scores. Only the original rows occur in this last use of Lemma 16. Its proof allows the factors in (182), as in Theorem 17.

It follows that the proportion of choices with $G>0.90/m$ is at least
#eq(186)[$ (0.954-0.90)/(17m)>0.003/m. $]
To conclude we must control the total count over the full population at each intermediate stage. A separate bound on $H$ in expectation would not ensure the same choices of primes.
#pagebreak()
== Keeping the two changes together

For every allowed prefix $b'$ the argument of Lemma 16 on the enlarged set gives
#eq(187)[#smallfrm[$ f(s) C_s-o(1)<= integral Z^([b']) dif mu_s <= F(s) C_s+o(1), $]]
where
#eq(188)[$ C_s=integral_c^b (dif t)/(t beta_s) = 2s log((b(1/2-c))/(c(1/2-b))). $]
Indeed (24) uses the residual level $sqrt(X)L^(-B_1)/(b' q)$, whose limiting ratio to the cutoff in logarithmic coordinates is $s$. All estimates are uniform in the prefixes, since their size is at most a fixed power of $L$, there are at most $2m$ factors, and their smallest prime tends to infinity. The measure changes at its lower cutoff only. The prime multiplier interval is unchanged.

Subtracting (21) shows that
#eq(189)[$ F(s)-f(s)=2rho(s-1)/s $]
by the delay equation and the initial interval. Consequently the spread in (187) is at most
#eq(190)[#smallfrm[$ 4rho(s-1) log((b(1/2-c))/(c(1/2-b)))+o(1) <= 30/(s-1)!+o(1). $]]
The difference $G-H$ is the difference of two of the totals in (187). By (178) it has absolute value less than $0.001/m$ for large $X$. Thus (186) gives (181), including the assertion about a fixed prefix by averaging. #fin

The choice of $s$ comes after the number of steps is fixed. This allows the error in the total count to be smaller than the change forced in a single step, regardless of the size of the fixed number of bands.
#pagebreak()
== Tracking the prime count at the very same step

There is a variant where the change on prime inputs is known to be positive at the step giving both composite changes. Allow the two endpoints $c,b$ to vary in (179)–(180), with $s$ sufficiently large that $beta_s(c)<c$. Write $G_(c,b)$ and $H_(c,b,s)$ for the resulting statistics. The chains and the quantities $tau_a$ in (149) are unchanged.

*Theorem 19.* Assume (120). If $tau<=0.001$ at a sufficiently large scale, there is a fixed prefix $a_(i-1)$ in (177) such that for more than $0.01/m$ of the primes $p in calP_i$ one has, putting $a'=a_(i-1)u_i p$,
#eq(191)[$ tau_(a')-tau_(a_(i-1))>0.95/m. $]
For these same primes both
#eq(192)[#smallfrm[$ G_(c,b)(a_(i-1),u_i,p)>0.94/m, quad
 H_(c,b,s)(a_(i-1),u_i,p)>0.93/m $]]
hold on any prescribed finite collection of triples satisfying
#eq(193)[#smallfrm[$ 0<c<1/6, quad 1/3<b<1/2, quad beta_s(c)<c, quad s>=6, $]]
#eq(194)[#smallfrm[$ 4rho(1/(2c)-1)+4 log((1-b)/b)<0.009/m, $]]
#eq(195)[#smallfrm[$ 4rho(s-1) log((b(1/2-c))/(c(1/2-b)))<0.009/m. $]]
The threshold for $X$ may depend on this collection, fixed before taking the scale to infinity. There are admissible triples by taking $c$ small, then $b$ close to one half and finally $s$ large.
#pagebreak()
*Proof.* For the full chain, (158) remains valid. Each of the $m$ class restrictions is a separate prime coefficient and the fixed correction $g$ has the cost computed on page 53. The evaluation on the prime input is the one on page 51. Thus
#eq(196)[$ sum_(i=1)^m EE (tau_(a_i)-tau_(a_(i-1)))=1-tau+o(1). $]
For some $i$ the mean exceeds $0.998/m$. The upper bound $4+o(1)$ for each $tau_a$ shows that the proportion above $0.95/m$ is at least $(0.048/m)/(4+o(1))>0.01/m$. Average over the prefix to obtain a single choice. Nothing in this selection uses the endpoints $c,b$.

For any prefix $a$ put $N_a=tau_a+integral D Z^([a]) dif mu_s$, with the new endpoints. Uniformly over the prefixes,
#eq(197)[#smallfrm[$ f(1/(2c))/c -4 log((1-b)/b)-o(1) <= N_a <=F(1/(2c))/c +o(1). $]]
The upper estimate is the proof of (156). For the lower use (28) at cutoff $c$, with $a$ included as in Lemma 16. The loss at the second prime is estimated as in (29), with a fixed smaller auxiliary exponent if needed since $1-2b>0$. The semiprime loss is at most four times its mass by (30)–(32), using the class $-h overline(a)$ on moduli coprime to $a$ as on page 46. The prime square loss is negligible uniformly since each input has weight at most one before normalization.

The width in (197) is the left side of (194) up to $o(1)$ by (189). We have $G_(c,b)=tau_(a')-tau_(a_(i-1))+N_(a_(i-1))-N_(a')$. Apply (191), then (187)–(190) with (195), to get (192). The finite collection permits one common error threshold. #fin
#pagebreak()
= Where the change can concentrate

Theorems 18 and 19 allow the selected prefix to be empty. This detail matters. Consider the following single function of the product, defined on ordinary integers $n$:
#eq(198)[$ F_X(n)=1+lambda(n) ind_(P^-(n)>exp(sqrt(L))). $]
It has values in $[0,2]$. Use it as a model for the normalized frequency of a prime at a translate of $n$. In (149) and (148) the corresponding averages are
#eq(199)[#smallfrm[$ tau_a^*=1/pi(I) sum_(p in I,p " prime") F_X(a p), quad
 Z_r^(ast [a])=1/Pi_r sum_(Y_r<q<=2Y_r,q " prime") F_X(a r q), $]]
where $pi(I)$ denotes the prime count in the interval. The normalization here is by the actual number of available input primes.

*Proposition 20.* For all large $X$, simultaneously for every fixed finite collection as in Theorem 19,
#eq(200)[$ tau_1^*=0, quad Z_r^(ast [1])=1-lambda(r), $]
#eq(201)[$ tau_a^*=1, quad Z_r^(ast [a])=1 quad (a>1) $]
on the chains above. These scores obey the limiting bounds (187) and (197). They satisfy the mean assertions on nonempty insertions in (158), (165), (184), and put the entire change in (196) at the first pair. The sharing identity (67) holds for the model as well.

*Proof.* Every original factor is above a fixed positive power of $X$ on each family in question. For the empty choice use $lambda(q r)=-lambda(r)$. All nonempty choices contain a prime below $exp(sqrt(L))$, so that $F_X$ equals one there. Equations (200)–(201) and (67) follow.
#pagebreak()
For (187), the limit of the mean on each slice, relative to ordinary mass, is either one or one plus the ratio in (101) with this $v$ in place of $s$. Thus the density relative to $dif t/(t beta_s)$ is $omega_B(v)$ or $F(v)$, with $v=(1-t)/beta_s>s$. Both lie between $f(s)$ and $F(s)$.

Write $z=1/(2c)>3$ and $g=log((1-b)/b)$. The model values of $N_a$ in (197) tend to
#eq(202)[$ cases(2z omega_B(2z)-g&a>1,2z omega_B(2z)-2g-rho(2z-2)&a=1). $]
Indeed (33) gives the ordinary mass $2z omega_B(2z)-1-g$. At the empty choice add $rho(1/b-1)-rho(2z-2)$ by the integral in (100), using $rho(1/b-1)=1-g$.

For the lower bound at the empty choice we check the small error in (202). On $z<=u<=z+1$ the differential equations give
#eq(203)[#smallfrm[$ f'(u)=(F(u-1)-f(u))/u >=(F(u)-f(u))/u>=2rho(z)/(z+1)^2. $]]
Consequently
#eq(204)[#smallfrm[$ 2z(omega_B(2z)-f(z)) >= (4z rho(z))/(z+1)^2 >=rho(2z-2). $]]
The last inequality follows from $rho(2z-2)<=rho(2z-3)/(2z-2)<=rho(z)/(2z-2)$ and $4z(2z-2)>(z+1)^2$. This proves the lower bound in (197). All other bounds there follow directly by monotonicity of the sieve functions. #fin

This calculation concerns normalized means. It does not realize the scores by a set of primes. It shows why even a change that preserves all the congruences in (176) may be consistent with vanishing twin mass if the rule depends on the presence of a small factor.
#pagebreak()
= One set for both orientations

A prime $p>3$ has two neighbors at distance two. Exactly one is divisible by three. This allows the two orientations of the preceding model to be realized by a single indicator on the integers. We will also impose a distribution estimate in arithmetic progressions. The construction below is independent of the marked prime hypothesis.

For a set $calB$ of integers write $B$ for its indicator in this section. Put $L=log X$, $l=log L$ and
#eq(205)[$ Q(X)=sqrt(X) exp(-4 sqrt(L) l^2). $]
Write $P$ for the indicator of the genuine primes.

*Theorem 21.* There is an infinite set $calB$ with the following properties. First,
#eq(206)[#smallfrm[$ B(n) B(n+2)=B(n)P(n+2)=P(n)B(n+2)=0 $]]
for every positive integer $n$. For every $J>0$,
#eq(207)[#smallfrm[$ sum_(d<=Q(X)) max_((b,d)=1) max_(X<=t<=2X)
 abs(sum_(X<n<=t,n equiv b mod d) B(n) - 1/ph(d) integral_X^t (dif u)/(log u)) ll_J X L^(-J). $]]
In particular $calB$ has counting function asymptotic to $X/log X$. Its members have no prime factor below $exp(sqrt(log n)/2)$ for all sufficiently large $n$.

In (4) retain the genuine prime multiplier $q$ and use $B$ for the translated value, in both orientations. Then uniformly in the rows of (3),
#eq(208)[$ 1/k_r sum_(Y_r<q<=2Y_r,q " prime") B(r q+h)=1-lambda(r)+o(1). $]
Only the output indicator is replaced in (208). The role of the actual primality of the multiplier will be important below.
#pagebreak()
For a fixed $E>0$, let $1<a<=L^E$ be odd, coprime to three and with $P^-(a)>l/sqrt(log l)$. Then, again uniformly,
#eq(209)[$ 1/k_r sum_(Y_r<q<=2Y_r,q " prime") B(a r q+h)=1+o_E(1), $]
#eq(210)[$ 1/XX sum_(p in I,p " prime") B(a p+h)=1+o_E(1). $]
One may also replace the prime input in (210) by membership in $calB$:
#eq(211)[$ 1/XX sum_(n in I) B(n)B(a n+h)=1+o_E(1). $]
All these conclusions apply to a common set, for both signs and all the indicated parameters.

In particular every nonempty prefix from Theorem 19 obeys (209)–(211) for sufficiently large $X$. Equation (206) applies at the empty prefix. The same set exhibits both the near-square-root distribution in (207) and a change at the very first pair of inserted primes. This goes beyond assigning a separate score to every cofactor.

We prove the distribution estimate first. The principal issue is the signed term needed for (208). Translating a reduced class by two can give a class with a large common divisor with the modulus. We handle all classes of the signed sum.

== A distribution lemma for signed rough numbers

In the remainder of the proof let $N$ be large, $L_N=log N$, $l_N=log L_N$,
#eq(212)[$ y=exp(sqrt(L_N)), quad R_y(n)=ind_(P^-(n)>y), quad f_y(n)=lambda(n) R_y(n). $]
The convention on the least prime of one is $P^-(1)=infinity$. The function $f_y$ is completely multiplicative.
#pagebreak()
*Lemma 22.* Given $J>0$ there is $C>0$ such that uniformly for $N^(2/5)<=T<=4N$,
#eq(213)[#smallfrm[$ sum_(d<=sqrt(T) L_N^(-C)) max_(b mod d) max_(t<=T) abs(sum_(n<=t,n equiv b mod d) f_y(n)) ll_J T L_N^(-J). $]]
The maximum over classes includes zero. There is no principal term in (213).

*Proof.* For reduced classes we prove the estimate throughout $N^(1/5)<=T<=4N$. The ordinary mean has arbitrary logarithmic saving. In fact
#eq(214)[$ f_y(n)=sum_(d m=n,P^+(d)<=y) mu(d) lambda(d) lambda(m). $]
Here $P^+$ is the largest prime and the unit is included. For $t>=N^(1/10)$ use the prime number theorem bound for the summatory Liouville function [3] on terms with $d<=sqrt(t)$, summing the reciprocal weights at cost $O(L_N)$. The other terms have total absolute contribution at most
#eq(215)[#smallfrm[$ t exp(-log(t)/(2 log y)) product_(p<=y)(1-p^(-1+1/log y))^(-1). $]]
This follows by multiplying by $(d/sqrt(t))^(1/log y)$ before summing reciprocals. The product is at most a power of $L_N$ since $p^(1/log y)<=exp(1)$ and the sum of prime reciprocals is logarithmic in $log y$. Smaller $t$ may be bounded trivially in a maximum up to $T$.

In the principal sum at modulus $d$ the removal of integers sharing a prime factor with $d$ costs at most $T sum_(p divides d,p>y) 1/p ll T L_N/y$. These estimates suffice after summing $1/ph(d)$. It remains to prove the ordinary progression estimate with the principal contribution subtracted.
#pagebreak()
== Removal of the large conductors

For the nonprincipal characters use the exact identity
#eq(216)[$ f_y(n)log n=sum_(p^j m=n,p>y,j>=1) (-1)^j(log p) f_y(m). $]
This includes repeated prime factors and has total absolute weight at most $log n$ per input. For the nonprincipal discrepancy at $m=1$, $j=1$, subtract the prime principal term before applying maximal Bombieri–Vinogradov. Truncation through $y$ there costs at most $O(y L_N)$ per modulus. With $m=1$ and $j>=2$, the total weight is $O(sqrt(T) L_N^2)$ per modulus, also sufficient on choosing $C$ large.

For the rest, group $p^j,m$ on dyads of lengths $U,V$ respectively. Both lengths exceed $y/2$. Terms with product at most $T L_N^(-K)$ cost
#eq(217)[#smallfrm[$ ll L_N sum_(d<=sqrt(T)) (T L_N^(-K)/ph(d)+1) $]]
in the sum of maximum errors. Take $K$ sufficiently large. Use the relative mesh $1+L_N^(-K)$ on each variable, keeping dyadic boundaries. At any partial endpoint the boxes that meet the product boundary lie in a strip of length $O(T L_N^(-K))$ in the product. Its cost has the same bound (217). This argument is uniform in the endpoint and class, using the absolute weight bound following (216).

On the other boxes, after expanding by characters, take absolute values for each box and each nonprincipal character. This removes dependence on which boxes lie below the endpoint for a particular modulus. The number of boxes is bounded by a fixed power of $L_N$. We will choose the saving for a box after fixing $K$.
#pagebreak()
For the inducing conductor $e$ write $d=e r$. Keep coprimality with $r$ on both coefficients. If $1<e<=L_N^B$, the character sum on the prime slot saves every power of $L_N$ relative to $U$. Indeed $log U>=sqrt(L_N)-O(1)$, so Siegel–Walfisz applies on the interval, and removal of primes dividing $r$ costs $O(L_N^2)$. Higher powers in the same slot have total weight $O(sqrt(U) L_N^2)$. Use $ph(e r)>=ph(e) ph(r)$ and sum over these conductors and $r$.

For $R<e<=2R$, $R>=L_N^B/2$, the multiplicative large sieve and Cauchy's inequality as in (31)–(32) give, for fixed $r$, a bound
#eq(218)[#smallfrm[$ ll (L_N^2)/(ph(r)) (T/R + T/sqrt(U) + T/sqrt(V) + R sqrt(T)). $]]
The middle terms save every logarithmic power. The other two terms have the required savings on choosing $B,C$ sufficiently large. This proves the asserted nonprincipal estimate for the logarithmically weighted sum. Partial summation removes the logarithm on $n>=2$. The unit contributes a bounded term per modulus. This completes the proof for reduced classes.

== All residue classes

For any class $b$ put $g=gcdop(b,d)$, $e=d/g$. Write $n=g m$. The sum vanishes if $f_y(g)=0$ and otherwise it is, up to sign, the sum for the reduced class $b/g$ modulo $e$ with endpoint $t/g$. Bound the maximum by a sum over $g divides d$. We have $T/g>=sqrt(T)>=N^(1/5)$ and
#eq(219)[$ e<=sqrt(T)L_N^(-C)/g<=sqrt(T/g)L_N^(-C). $]
Use the reduced estimate with two more powers of saving and sum $1/g$ to prove (213). #fin
#pagebreak()
= Constructing the common indicator

For each dyad $N<n<=2N$ with $N$ a sufficiently large power of two use (212), and put $V(y)=product_(p<=y)(1-1/p)$. Define the inclusion probability
#eq(220)[#smallfrm[$ b(n)=R_y(n)/(V(y)log n) (1+f_y(n-2)+f_y(n+2)). $]]
Set $b(n)=0$ on the omitted initial segment. If $R_y(n)=1$, then $n$ is coprime to six, so one of the two inputs of $f_y$ is a multiple of three. Thus the parenthesis on the support is zero, one or two. By Mertens' theorem, $0<=b(n) ll 1/sqrt(log n)$. Also
#eq(221)[$ b(n)=0 quad "if either" n-2 "or" n+2 "is prime". $]
Indeed such a prime is larger than $y$ and contributes $-1$, and the other neighbor contributes zero.

All pairs at distance two within the reduced classes modulo six are of the form $6j-1,6j+1$. For each such pair choose the first with probability $b(6j-1)$, the second with probability $b(6j+1)$ and neither with the remaining probability. The initial cutoff makes the latter nonnegative. Make these choices independently over the pairs. This gives (206) identically. Each integer has the required marginal probability even at dyadic boundaries.

== Distribution of the expectation

We first prove (207) for $b(n)$, with $X=N$ and modulus limit
#eq(222)[$ Q_0=sqrt(N) exp(-3 sqrt(L_N) l_N^2). $]
Multiply by $log n$ in the sum, replacing the main integral by $t-N$. Partial summation will return the desired statement.
#pagebreak()
Use inclusion and exclusion in $R_y(n)$ through $K=floor(l_N^2)$ distinct primes. The absolute error is bounded by the sum over divisors made up of exactly $K+1$ distinct primes at most $y$. All the divisors used are at most
#eq(223)[$ D=y^(K+1)<=exp(1.5 sqrt(L_N) l_N^2). $]
For a reduced class modulo $d$ a divisor $e$ must be coprime to $d$. The total error at this modulus, before dividing by $V(y)$ and up to a bounded factor, is at most
#eq(224)[#smallfrm[$ N/d (sum_(p<=y) 1/p)^(K+1)/(K+1)! + D. $]]
The factorial quotient saves every power of $L_N$ by Mertens' theorem. Rounding errors summed over the earlier divisors cost $O(D)$ per modulus. The sum of all these errors is negligible to every logarithmic order.

For the unsigned part, the full product in the principal term after normalization gives
#eq(225)[#smallfrm[$ 1/(d V(y)) product_(p<=y,gcdop(p,d)=1)(1-1/p)
 =1/ph(d) product_(p divides d,p>y)(1-1/p). $]]
The omitted tail of inclusion and exclusion satisfies the first bound in (224). The last product is $1+O(L_N/y)$ uniformly. This proves the required estimate for the unsigned part.

For either signed part and fixed $d,e$ the two congruences specify one class modulo $d e$. The translated argument lies in a class that need not be reduced. Lemma 22 applies to that class. The modulus satisfies
#eq(226)[$ d e<=Q_0 D<=sqrt(N) exp(-1.5 sqrt(L_N) l_N^2). $]
Here the truncation length in (223) accounts for the loss in the level of distribution.
#pagebreak()
Write $E(m)$ for the two maxima in (213) at modulus $m$, with $T=3N$, and $d_2$ for the divisor function. Each modulus in (226) occurs at most $d_2(m)$ times. Since $E(m) ll N/m$ in this range, Cauchy's inequality gives
#eq(227)[#smallfrm[$ sum_(m<=Q_0 D) d_2(m) E(m)
 ll (sum_(m<=Q_0 D) E(m))^(1/2)
 (N sum_(m<=Q_0 D) d_2(m)^2/m)^(1/2). $]]
The second factor is $O(sqrt(N)L_N^2)$ by the classical divisor moment bound. The first gives any required saving by (213), absorbing also $1/V(y)$. This proves the assertion on $b(n)$ after partial summation.

== Passage to an indicator

For a fixed interval and residue class the count is a sum of independent variables in $[0,1]$, one from each pair meeting the progression. At most $2N/d+2$ variables are needed. The probability that it differs from its expectation by more than
#eq(228)[$ L_N sqrt(N/d) $]
is at most $2 exp(-c_0 L_N^2)$ for an absolute $c_0>0$ by Hoeffding's inequality. A union bound over the polynomially many choices of integer endpoints, moduli and classes is summable over dyads. Almost surely, from some dyad onward, the total extra error in (207) up to $Q_0$ is
#eq(229)[$ ll L_N sqrt(N Q_0). $]
This saves every logarithmic power relative to $N$.

A general interval $(X,t]$, $t<=2X$, meets at most two consecutive dyads. Use differences of partial intervals on each. For each of their scales $N$, $Q(X)<=Q_0(N)$ for large $X$ by (205) and (222). This proves (207). Taking modulus one and summing dyads gives the counting function assertion.
#pagebreak()
= The two types of row

We now prove (208)–(211). For (208) and (209) the input is a genuine prime $q$ with $Y_r<q<=2Y_r$. Let $a=1$ or take $a$ as on page 61 and write $m=a r$. We may use the same argument with $r=1$, $Y_r=X/2$ for (210).

Partition the prime interval at the dyadic boundaries for $n=m q+h$, using at most three pieces. On all pieces $n$ has logarithm $L+O_E(l)$. With the exception of at most two endpoints the same statement holds if the shift crosses a boundary of the original product interval. The endpoint errors are negligible. The primes of $r q$ exceed $y$ in (212) for large $X$. Every prime of $a$ is below $y$.

When $R_y(n)=1$, the other neighbor $m q+2h$ must be divisible by three, because $m q$ is a unit modulo three. The sign term at the original input is $-lambda(r)$ if $a=1$, and zero otherwise. Hence
#eq(230)[#smallfrm[$ b(m q+h)=R_y(m q+h)/(V(y)log(m q+h)) cases(1-lambda(r)&a=1,1&a>1). $]]
This exact formula uses a common weight for the two signs.

For either piece, use the prime $q$ as source and sieve $m q+h$ through $y$ with level $Y_r^(1/3)$. The sieve ratio tends to infinity at least as fast as a positive constant times $sqrt(L)$. The progression errors are uniform in $m$ by maximal Bombieri–Vinogradov on $q$. They save every power of $L$ relative to $Y_r$, since $Y_r>=X^c/2$. For the main term after division by $V(y)$ use
#eq(231)[#smallfrm[$ 2 product_(2<p<=y)(1-1/(p-1)^2) product_(p divides a)(p-1)/(p-2) = SS+o_E(1). $]]
#pagebreak()
Indeed $a$ has $O_E(l/log l)$ distinct prime factors, each larger than $l/sqrt(log l)$. Hence the logarithm of the second product in (231) is $O_E(1/sqrt(log l))$. The weaker condition $P^-(a)>sqrt(l)$ alone would not justify dropping this product. Formula (231) and the prime number theorem prove (208)–(210) for the expectation.

The terms from distinct $q$ in a row depend on distinct choices on the pairs defined after (221), since the arguments differ by at least $2m$ and $m>1$. For (208), $m=r$ is large, and for (210), $m=a>1$. Thus the deviation of each count from its expectation is at most $Y_r^(2/3)$ almost surely for all sufficiently large scales, simultaneously for all the parameters. Indeed the individual failure probability is $O(exp(-c_1 Y_r^(1/3)))$ by Hoeffding's inequality. On one dyadic range for $X$ the number of choices of the integer parameters and interval endpoints is polynomial. Apply the union bound and Borel–Cantelli, using integer upper bounds for $E$ and the lower bound on $Y_r$. For uniformity in the cutoff on $a$ one can take the union over all $1<a<=L^E$, and apply the cutoff only in the mean calculation. This proves (208)–(210).

== The indicator in both places

For (211) the two integers $n,a n+h$ are separated by more than two, so the expected summand is $b(n)b(a n+h)$. Split $I$ into the bounded number of pieces on which the two dyads in (220) are fixed, with cutoffs $y_1,y_2$. The smaller of these cutoffs will be denoted by $y_*$. Both logarithms of cutoffs are $sqrt(L)+o(1)$ uniformly.
#pagebreak()
Whenever both roughness tests on $n$ and $a n+h$ hold, $a n$ has a factor at most $y_2$ and $a n+2h$ is divisible by three. The signed terms in the second factor are therefore zero. For the first factor they are supported on the extra condition $P^-(n+2)>y_1$ or $P^-(n-2)>y_1$.

For the unsigned term, the count on a piece of length $U$ is
#eq(232)[#smallfrm[$ sum_n R_(y_1)(n) R_(y_2)(a n+h)= U V(y_1)V(y_2)(SS+o_E(1))+o_E(X/L^2). $]]
For primes through $y_*$ there are two distinct excluded residues except at two and primes dividing $a$, where there is just one. At the primes in the difference of the ranges there is one excluded residue. This gives (231) for the ratio to $V(y_1)V(y_2)$. For the error truncate inclusion and exclusion at degree $floor(l^2)$ as in (223)–(224), with at most two residue choices per prime. The rounding error is $X^(o(1))$ and the factorial tail saves every fixed power of $L$.

For the extra condition there are three excluded residues at every prime through $y_*$ outside the divisors of $2a(h+2a)(h-2a)$, a nonzero integer since $a>1$. An upper sieve, or the same truncation with at most three choices, bounds the total count by
#eq(233)[$ ll X/(log y_*)^3 product_(p divides 2a(h+2a)(h-2a))(1+C_1/p) $]
for an absolute $C_1$. The product is at most a fixed power of $l$ by Mertens' theorem since the integer is $O(L^(3E))$. Thus (233) is $o_E(X/L)$, negligible even before reintroducing the common normalization from (220).
#pagebreak()
The two factors of $log n$ and $log(a n+h)$ in the denominator are each $(1+o_E(1))L$. Hence (232) and (233) give an expectation of $(1+o_E(1)) XX$.

The products in (211) need not be independent. Each uses at most two random choices, and any one pair can enter at most four summands, twice as a first argument and twice as a second. Join two summands when they use a common pair. This graph has degree at most six, so a greedy coloring uses at most seven colors. Within each color the summands are independent. Applying Hoeffding's inequality in each color at deviation $X^(2/3)$ and taking the union over all parameters gives the same almost sure assertion as on page 69. This proves (211) and Theorem 21. #fin

== A point of distinction from primes

The constructed set admits a direct arithmetic test. Almost surely,
#eq(234)[$ sum_(N<n<=2N) B(n) lambda(n) =o(N/log N) $]
as $N$ tends to infinity through powers of two. The unsigned part of (220) after multiplication by $lambda(n)$ gives $f_y(n)/(V(y)log n)$, negligible by (213) at modulus one and partial summation. The two correction terms together have absolute expectation at most
#eq(235)[#smallfrm[$ ll 1/(V(y)log N) sum_(h=plus.minus 2) sum_(N<n<=2N) R_y(n) R_y(n+h) ll N/(log N)^(3/2), $]]
by the two-form upper sieve. Bounded independent contributions from the pairs concentrate as in (228). This proves (234).

Thus roughly half the members have even total prime factor count. Every actual prime has odd count. The use of (234) is diagnostic. Whether imposing odd count on the output together with the previous tests excludes the obstruction is a further question.
#pagebreak()
= Concentrating the exception to odd parity

We now modify (220). The aim is to keep the change at the first insertion while making the test (234) nearly indistinguishable from its value on primes. Let $l=log log X$ as before.

*Theorem 23.* There exists a set satisfying (206), (208)–(211) and (207) with the modulus limit replaced by
#eq(236)[$ Q_1(X)=sqrt(X) exp(-4L/l). $]
It satisfies
#eq(237)[#smallfrm[$ sum_(X<n<=2X, lambda(n)=1) B(n) ll X l^5/L^2. $]]
In particular its average Liouville sign tends to $-1$. All sufficiently large members have least prime factor exceeding $exp((log n)/(2(log log n)^3))$.

On the dyad $N<n<=2N$ now use
#eq(238)[$ y=exp(L_N/l_N^3), quad z=exp(l_N^2). $]
Use $R_y,f_y$ as in (212) and put
#eq(239)[$ G(n)=ind_((n,6)=1) ind_(p divides.not n " for every prime " z<p<=y). $]
We have $R_y<=G$ for large dyads. For an argument $n$ coprime to six there is at most one nonzero member of $G(n-2),G(n+2)$. Write
#eq(240)[$ G_0(n)=G(n-2)+G(n+2), $]
#eq(241)[#smallfrm[$ b_1(n)=R_y(n)/(V(y)log n) (1-lambda(n)(1-G_0(n))+sum_(h=plus.minus 2) f_y(n+h)). $]]
In these formulas $y,z$ are those of the output $n$, also for testing its two neighbors.
#pagebreak()
*Proof.* When $G_0(n)=0$ on the rough support, the parenthesis in (241) is $1-lambda(n)$. When $G_0(n)=1$ it agrees with (220). Its possible values are zero, one and two. A genuine prime neighbor still forces probability zero. The maximum probability is $O(l_N^(-3))$, so the same independent choices on pairs give (206).

== The extra term in the progression estimates

Lemma 22 holds with the new cutoff (238). In (215) the exponential now saves $exp(-c_1 l_N^3)$ up to logarithmic factors, still sufficient for every fixed saving. In the nonprincipal estimates both lengths start above the former lower bound. In (223) the new truncation satisfies $D<=exp(1.5 L_N/l_N)$. The proof of (207) therefore still applies to the terms from (220) with the new limit (236). The added term $-f_y(n)$ before normalization is covered by (213) itself.

For the last term it remains to sum
#eq(242)[$ f_y(n) G(n+h) quad (h=plus.minus 2) $]
in progressions. The restriction $(n+h,6)=1$ can be imposed by at most two classes modulo six. Expand avoidance of the primes in $(z,y]$ through $K=floor(l_N^2)$ as before. For given modulus $d$ and class $b$, a new divisor $e$ imposes $n equiv -h mod e$ as well as $n equiv b mod d$.

There is a complication with (224) here. Any number of the sieving primes may already divide $d$ and give forced hits in the chosen class. If any such prime divides $b+h$, the sum (242) is identically zero on that class. Otherwise remove all sieving primes dividing $d$ before expanding. Their avoidance is automatic. Thus $(e,d)=1$ in every term retained.
#pagebreak()
The resulting classes have modulus $lcm(6,d) e$, with $e$ coprime to six. The rounding and tail bounds in (224) now hold with bounded extra factors. For a fixed combined modulus the number of choices of $d,e$ is at most a constant times its divisor count, since $lcm(6,d)/d$ divides six. The maximum over the original classes allows the preliminary deletion just made. Apply (213) and (227). The factor six in the level is absorbed by the same slack as in (226). This proves the progression assertion for $b_1$ and then for the chosen indicator, by (228)–(229).

== Size of the exceptional set

If a member of the chosen set has even rank, it has $G_0(n)=1$. For either sign, the number of possible integers in the dyad is bounded by
#eq(243)[#smallfrm[$ sum_(N<n<=2N) R_y(n) G(n+h) ll N V(y) product_(z<p<=y) (1-1/(p-1)) ll N (log z)/(log y)^2. $]]
For this upper estimate one may drop the condition modulo six on the neighbor. At primes through $z$ only $n$ is sifted. At each larger sieving prime there are two distinct roots. Inclusion and exclusion with at most two congruence classes per prime gives (243) as on page 70.

Multiplying by the maximum probability in (241), the expected count on the dyad is
#eq(244)[$ ll (N log z)/(L_N log y)=N l_N^5/L_N^2. $]
The independent choices have negligible fluctuations by (228) at modulus one with the parity condition imposed. This proves (237) by covering any interval $(X,2X]$ by two dyads. The lower bound on the least prime follows directly from (238).
#pagebreak()
== The same behavior in all full rows

For a query $n=a r q+h$ in (208)–(210), every prime dividing $a$ is at most $L^E<z$ and all factors of $r q$ exceed $y$. This holds also for the empty choice at $a=1$. The integer $a r q$ is coprime to six. Thus $G(a r q)=1$, and on the rough support at $n$ we have $G_0(n)=1$ exactly. Formula (230) is unchanged. The sieve ratio on the prime variable is now at least a constant times $l^3$, which still tends to infinity. This proves the three row assertions by the same argument.

For (211) we retain subscripts one and two for the two cutoffs at $n$ and $a n+h$ as on page 70. On their common rough support, $G_0(a n+h)=1$ unless $n$ has a prime factor in $(y_1,y_2]$. This follows because $a$ has all prime factors below $z_2$, and $n$ is coprime to six. If $y_1<y_2$, we have
#eq(245)[$ log(y_2)/log(y_1)=1+O_E(l/L), quad sum_(y_1<p<=y_2) 1/p=o_E(1). $]
Use (238) and Mertens' theorem. At each such $p$ write $n=p v$ and sieve $v$ and $a p v+h$ through $y_1$. There are two distinct roots except at two and the divisors of $a$. By (231) and the ordinary upper estimate the count is
#eq(246)[$ ll_E X/(p (log y_1)^2). $]
The variable has length of order $X^(1-o(1))$, sufficient for the same truncation. On summing (246) and multiplying by the two probability bounds, these exceptional products contribute $o_E(XX)$.
#pagebreak()
There is no signed neighbor correction at $a n+h$ on the common rough support. Its neighbor $a n$ contains a divisor of $a$ and $a n+2h$ is divisible by three. At the input the signed neighbor correction and the term involving $G_0(n)$ can occur only when $G_0(n)=1$. As in (233), the number of cases on the common rough support is
#eq(247)[$ ll_E X l^(C_2) (log z_1)/(log y_*)^3 $]
for some absolute constant $C_2$. Indeed add a third forbidden residue at primes from $z_1$ to $y_*$ except the divisors of the same nonzero determinant. The cost is $o_E(XX)$ after normalization.

We are left with the count for the unsigned pair, already evaluated in (232), and the signed sum
#eq(248)[$ sum_n f_(y_1)(n) R_(y_2)(a n+h) $]
on each piece. This is $O_(E,J)(X L^(-J))$ for every $J$. Expand the second test by (223)–(224) with the cutoff of (238). At odd primes dividing $a$ the forbidden class is empty. At two it is automatic that $a n+h$ is odd on the support. Each remaining divisor specifies a single class modulo itself and is $X^(o(1))$. Apply (213) at the scale of the first dyad, with differences for the piece endpoints. The estimate is uniform for all partial intervals, so partial summation allows the two reciprocal logarithms as well. This proves the expected value in (211).

The concentration argument on page 71 applies verbatim since the choices are still made independently between distinct pairs. This proves Theorem 23. #fin

The exception in (237) remains larger in the upper estimate than $X/L^2$ by a factor $l^5$. The next question is whether one can remove those exceptions and keep the row constraints.
#pagebreak()
= Comparison on the inserted products

We next check that the same construction can pass a marked average such as (124), with an absolute value after fixing the original input. This comparison requires neither a parity hypothesis nor the prime estimate (120). The averaging here works for arbitrary sufficiently large sets of multipliers.

Use $v=L^b$ in this section, with any fixed $b>=100$. Write
#eq(249)[$ calU_X={a:1<a<=exp(l^2/2), gcdop(a,6)=1}. $]
Keep $calR_X$ from Lemma 12, so that every prime of $n in calR_X$ exceeds $X^(1/6000)$. Define $H_B(t)=B(t) log t$.

*Theorem 24.* The set in Theorem 23 may be chosen so that simultaneously at either shift, for all sufficiently large $X$ and every $calA subset.eq calU_X$ with $abs(calA)>=L^80$,
#eq(250)[#smallfrm[$ sum_(n in calR_X) abs(1/abs(calA) sum_(a in calA) (H_B-Lambda_v)(a n+h)) ll_b X L^(-35). $]]
The set $calA$ is the same inside every row, but may be selected after seeing the indicator. The construction in Theorem 21 also has this property.

*Proof.* The expectation of $H_B(a n+h)$ is exactly $Lambda_y(a n+h)$, with $y$ the cutoff at the output dyad. Indeed $a n$ has a prime factor below $y$ and $a n+2h$ is divisible by three whenever the output is coprime to six. In (241) one also has $G(a n)=1$ because all primes of $a$ are below $z$ and every factor of $n$ exceeds $y$. These assertions hold for large $X$ even accounting for the change from $X$ to the output dyad.
#pagebreak()
== Comparing the two sifting limits

For every $a in calA$ and $n in I$, put
#eq(251)[$ D_a(n)=Lambda_(y(a n+h))(a n+h)-Lambda_v(a n+h). $]
Here $y(t)$ denotes the output cutoff. The definition in (251) makes sense also outside $calR_X$. We claim that at distinct $a,a'$,
#eq(252)[#smallfrm[$ abs(sum_(n in I) D_a(n)D_(a')(n))
 ll_b X L^(-90). $]]
On the diagonal we use the bound $O(X L^2)$.

Partition $I$ at the dyadic boundaries of the two outputs, making a bounded number of intervals. On each, the three cutoffs $v,y,y'$ are fixed with $v<min(y,y')$. For $s in {v,y}$ and $t in {v,y'}$ the local main term per integer for the product of the two model functions is
#eq(253)[#smallfrm[$ product_(p<=max(s,t)) (1-nu_p/p)/((1-1/p)^(ind_(p<=s)+ind_(p<=t))). $]]
Here $nu_p$ is the number of residue classes at which an active form is zero. No form vanishes identically since $a,a'$ are odd and $h=plus.minus 2$.

The estimate of this main term by inclusion and exclusion is uniform to arbitrary logarithmic accuracy in the normalized sums. Truncate at $floor(l^2)$ as on page 70. The cutoffs have logarithms $O(L/l^3)$, so the rounding cost is $X^(o(1))$ and the factorial tail absorbs the normalizations $O(L^2)$. Endpoints may depend on the two multipliers.

The factors through $v$ coincide in all four products. If any is zero the four main terms vanish. Otherwise their common product is at most $V(v)^(-2) ll_b l^2$.
#pagebreak()
Above $v$, a prime not dividing $a a'(a-a')$ gives factor one when just one form is active, and $1-1/(p-1)^2$ when both are active. At an exceptional prime the factor is $1+O(1/p)$. The integer defining the exception is nonzero and has logarithmic size $O(l^2)$, so the whole product above $v$ differs from one by
#eq(254)[$ O(1/v+sum_(p>v,p divides a a'(a-a')) 1/p)=O(l^2/v). $]
Subtracting the four sums now proves (252) since $b>=100$.

By Cauchy's inequality and (252),
#eq(255)[#smallfrm[$ sum_(n in calR_X) abs(1/abs(calA) sum_(a in calA) D_a(n))
 ll_b X (L^2/abs(calA)+L^(-90))^(1/2). $]]
Here we enlarged the range to all of $I$ *after* squaring. Thus we never need to count $calR_X$ in a residue class.

== Uniform passage to the random indicator

For fixed $X,h,calA$ and signs $epsilon_n in {1,-1}$ consider the sum over $n in calR_X, a in calA$ of
#eq(256)[$ epsilon_n (H_B(a n+h)-EE H_B(a n+h)). $]
All output integers are distinct. Indeed factoring $a n$ at $X^(1/6000)$ uniquely determines $a$ and $n$. A single random choice on a pair of integers at distance two therefore occurs at most twice. Group the terms by those pairs. The independent centered variables have ranges of length $O(L)$ and there are at most $X abs(calA)$ variables.

Hoeffding's inequality bounds the probability of exceeding $X abs(calA)L^(-35)$ in absolute value by
#eq(257)[$ 2 exp(-c_2 X abs(calA)L^(-72)). $]
#pagebreak()
There are at most $2^X$ choices of signs and $2^(X^(o(1)))$ choices of multiplier sets. The exponent in (257) is at least $c_2 X L^8$ in magnitude. On a dyadic interval of scales one may take the union also over the possible integer endpoints and integer thresholds defining $calR_X,calU_X$. There are only polynomially many choices. Use the upper endpoint for bounding the logarithms in the summands and the lower endpoint in the size threshold, losing only absolute factors. No discretization of $v$ is required, since the random sum (256) does not involve it.

The probabilities are summable. Choosing the signs after averaging over the multipliers gives the absolute sum in (250) for the centered random term. Together with (255) this proves Theorem 24. #fin

== Comparison to the original insertion test

One may take $B>=100$ for the exponent in the marked hypothesis on page 37 and use either the first start there or $s_1=l^(3/2)$ in place of $l^3$. The latter change preserves (118), (126) and divergence in (132). For fixed $m$ the products of any nonempty set of these bands are then in (249) and their number exceeds $L^80$. The same holds if all the multipliers are multiplied by one fixed integer of size $L^(O(1))$ coprime to six, provided the resulting set still has the indicated size.

Thus on both grids the two constructions satisfy the analogue of (124) for a full average over the inserted primes. This comparison is made on the rough inputs of that lemma. It does not assert the full operator estimate (120) on all integers, or identify the constructed indicators with primes. In particular $a=1$ has been omitted throughout (249).
#pagebreak()
= Counting the exceptions and isolating the signed pair

Return to the construction in (241) and take $N$ through powers of two. In this section put $L=log N$, $l=log L$ and use $y,z$ from (238). Almost surely,
#eq(258)[#smallfrm[$ sum_(N<n<=2N,lambda(n)=1) B(n) simt (N log z)/(2L log y) = (N l^5)/(2L^2). $]]
Thus the order in (237) is attained by this particular construction.

*Proof.* For the expected count multiply (241) by $(1+lambda(n))/2$. In the resulting expression the main part is
#eq(259)[#smallfrm[$ 1/(2 V(y)) sum_(N<n<=2N) (R_y(n)+f_y(n)) G_0(n)/(log n). $]]
Indeed $(1+lambda(n))(1-lambda(n))=0$. All remaining terms are bounded in absolute value by a constant times $N V(y)/L$ by the two-form upper sieve, since they require both $n$ and a neighbor to be rough through $y$. This is smaller than the scale in (258) by a factor of order $1/log z$.

The term with $f_y$ in (259) saves every logarithmic power by the calculation for (242) at modulus one. For the other term we have
#eq(260)[#smallfrm[$ sum_(N<n<=2N) R_y(n) G_0(n)
 =N V(y) product_(z<p<=y)(1-1/(p-1))+O_J(N L^(-J)) $]]
for each $J>0$. At three each sign retains half the reduced classes. After summing over the two signs this restores the full factor in $V(y)$. At two there is no further restriction. Through $z$ all the other primes test the first input only. The product in (260) follows at larger primes by two distinct roots. The error follows from the truncation on page 70.
#pagebreak()
The product multiplying $N V(y)$ in (260) is asymptotic to $log z/log y$ by Mertens' theorem and convergence of the product in (1). This gives (258) in expectation. The independent choices over pairs have fluctuations $O(sqrt(N) L)$ almost surely by (228). #fin

== Inside the two roughness conditions

For either (220) or (241), with its own $y$, write
#eq(261)[#smallfrm[$ J_N={N<n<=2N-2:P^-(n(n+2))>y}, quad M_N=abs(J_N), $]]
#eq(262)[$ C_N=sum_(n in J_N) lambda(n)lambda(n+2). $]
Both cutoffs give $M_N simt SS N V(y)^2$. The same proof as for (232) works with $a=1$ on a single dyad, since only two forms are used. Also, for every fixed $J>0$,
#eq(263)[$ sum_(n in J_N) lambda(n)=O_J(N L^(-J)), quad
 sum_(n in J_N) lambda(n+2)=O_J(N L^(-J)). $]
For each orientation use (213) with the expansion of the opposite roughness test through degree $floor(l^2)$. The two linear terms involve just one signed sequence apiece.

Let $E_N$ and $O_N$ count indices in $J_N$ with both Liouville signs positive and both negative respectively. Expanding both indicators gives
#eq(264)[$ E_N,O_N=(M_N+C_N)/4+O_J(N L^(-J)). $]
The notation means that each count has the displayed estimate. The true twin count in this interval is at most $O_N$. In particular the numbers of same-parity pairs can be compared to one another very accurately without determining either one.
#pagebreak()
For $n in J_N$ at most one of the two endpoints is selected in $calB$. Let $E_N^B$ count the selected endpoints of even rank among these pairs. For either construction we have almost surely
#eq(265)[#smallfrm[$ sum_(n in J_N) sum_(m in {n,n+2}) B(m) ind_(lambda(m)=1) log m
 = (M_N+C_N)/V(y)+O_J(N L^(-J)). $]]
Indeed on the pair the probability at $n$ is $(1+lambda(n+2))/(V(y)log n)$ and symmetrically at the other end. Only pairs of two even ranks can supply a selected even endpoint. The expectation on the left is therefore $4 E_N/V(y)$, and the intervals of choice are disjoint since all the pairs are of the form $6j-1,6j+1$. The fluctuations are $O(sqrt(N)L^2)$ almost surely, which proves (265) by (264).

In particular for every fixed $J>0$ the number $T_N$ of genuine twin pairs with both endpoints in the dyad satisfies
#eq(266)[$ T_N<= (V(y) log(2N))/4 E_N^B + O_J(N L^(-J)). $]
Here we used $T_N<=O_N=E_N+O_J(N L^(-J))$. 

The direction matters. A lower bound for the unweighted number of even exceptions does not force any genuine prime pair. The next comparison shows what extra information is supplied by weighting the two endpoints before taking their signs.
#pagebreak()
== A signed sum on the exceptional members

Use the construction (220), with $y=exp(sqrt(L))$ on the dyad. In (261) restrict further to $n(n+2)$ squarefree, and call the resulting set $J_N^(ast)$. Put
#eq(267)[#smallfrm[$ A(t)=sum_(d divides t) mu(d) (1/2 log t-log d)_(+), quad P_1(t)=P(t)log t. $]]
For $m in {n,n+2}$ write $W(m)=V(y) B(m)log m$. Define the two sums
#eq(268)[#smallfrm[$ S_0=sum_(n in J_N^(ast)) (W(n)+W(n+2)) A(n) A(n+2), $]]
#eq(269)[#smallfrm[$ S_e=sum_(n in J_N^(ast)) A(n) A(n+2) sum_(m in {n,n+2}) W(m) ind_(lambda(m)=1). $]]
The sign condition in (269) is only on the selected endpoint.

*Proposition 25.* Use the midpoint estimates [10, Theorem 7 and (122)] with exponent $1/2$. For every fixed $0<gamma<(3/2-sqrt(2))/2$, almost surely
#eq(270)[$ S_0=2 SS N+O_gamma(N L^(-gamma)), $]
#eq(271)[$ S_e=sum_(N<n<=2N) P_1(n) P_1(n+2)+O_gamma(N L^(-gamma)). $]
In particular $S_e>=N L^(-0.04)$ on infinitely many such dyads would suffice for infinitely many twins. Every nonzero term of $S_e$ involves two composite arguments of even rank.

The use of the midpoint estimates is confined to this proposition. The probability calculation identifying the expectations below does not require those estimates.
#pagebreak()
*Proof.* For either sum the centered random error is $O(N^(3/4))$ almost surely on the dyads. Indeed different pairs are independent, and each term is $N^(o(1))$ by the divisor bound. The variance is at most $N^(1+o(1))$, so Chebyshev's inequality suffices on the dyadic sequence.

On squarefree arguments greater than one the complement identity is
#eq(272)[$ (1-lambda(t))A(t)=P_1(t). $]
Pair the terms at $d$ and $t/d$ and use the usual divisor identity for the von Mangoldt function. Thus $A(t)=0$ on odd-rank composites. On $J_N^(ast)$ the expected value of $W(m)$ is $1+lambda(m')$, where $m'$ is the other endpoint. With brackets denoting the sum over $J_N^(ast)$ in increasing order, this gives
#eq(273)[$ EE S_0=4[A,A]-[P_1,A]-[A,P_1]. $]
Each bracket equals $SS N+O_gamma(N L^(-gamma))$ by [10, (122)]. The bounded changes of endpoints cost $N^(o(1))$.

For $S_e$ a selected endpoint has even rank. If its neighbor has odd rank it is either a prime, excluded by (221), or a composite with zero weight by (272). With two even ranks the expected sum of $W$ is four. Consequently
#eq(274)[#smallfrm[$ EE S_e=4[A-P_1/2,A-P_1/2]=EE S_0-[P_1,A]-[A,P_1]+[P_1,P_1]. $]]
Using the same three estimates proves (271). #fin

The positive main term of (270) does not give a positive lower bound in (271). If the twin count eventually vanishes then $S_0-S_e$ supplies this entire main term to the indicated precision. On this difference the selected odd endpoint must be a genuine prime by (272). The concentration of the signed sum on such endpoints is exactly the issue left by this comparison.
#pagebreak()
= A distinguishing test at every fixed power

The progression estimate (207) tests reduced classes. The zero class gives a different conclusion even for the construction with almost exclusively odd rank. We record its behavior uniformly over divisors, including those beyond the square root.

*Proposition 26.* For either construction, almost surely, for every fixed $0<delta<1$,
#eq(275)[#smallfrm[$ sum_(N<n<=2N,d divides n) B(n)=(1+o_delta(1)) N/(d log N) $]]
uniformly in $d<=N^(1-delta)$ with $P^-(d)>y$, using its own cutoff on each dyad. Moreover for any fixed $0<alpha<1/2$, almost every member of the dyad relative to the count of $calB$ there has
#eq(276)[$ (1+o(1)) log((alpha log N)/(log y)) $]
distinct prime factors in $(y,N^alpha]$. The quantity in (276) tends to infinity in both constructions.

*Proof.* Put $T=N/d$. In the expectation along the multiples $n=d m$ the ordinary roughness condition is exactly $R_y(m)=1$. Thus
#eq(277)[$ sum_(T<m<=2T) R_y(m)=(1+o_delta(1))T V(y). $]
Use (223)–(224) with the appropriate cutoff, noting that $D=N^(o(1))$ while $T>=N^delta$. The sum of $f_y(d m)=lambda(d) f_y(m)$ over the same interval has arbitrary logarithmic saving by (214)–(215), now using $log T>=delta log N$.

It remains to bound the terms involving the neighbors. At every prime through $y$ the coefficient $d$ is a unit, which is the only hypothesis on $d$ used in the local calculation.
#pagebreak()
The number of $m$ for which $R_y(m) R_y(d m+h)=1$ is $O_delta(T V(y)^2)$ by the two distinct roots at odd primes. With $G(d m+h)$ in place of the second test the bound is
#eq(278)[$ ll_delta T V(y) (log z)/(log y), $]
as in (243). The truncations still require only $N^(o(1))$ moduli, giving uniform errors. Both bounds are $o(T V(y))$. The factor $1/log(d m)$ is $(1+O(1/log N))/log N$ on this dyad. This proves (275) in expectation. Hoeffding's inequality at deviation $T^(2/3)$ and a union bound over $d$ prove the assertion almost surely. One can take a countable sequence of $delta$ tending to zero.

Let $K(n)$ count the primes in (276) dividing $n$ and set
#eq(279)[$ H=sum_(y<p<=N^alpha) 1/p=log((alpha log N)/(log y))+o(1). $]
Under the uniform distribution on the chosen members of the dyad, apply (275) at one prime and at a product of two distinct primes. Since $2alpha<1$, a fixed $delta>0$ suffices for all these applications. We obtain
#eq(280)[$ EE K=(1+o(1)) H, quad EE K(K-1)=(1+o(1))H^2. $]
Hence $EE (K/H-1)^2=o(1)$, proving (276) by Chebyshev's inequality. #fin

For genuine primes the corresponding count $K$ is identically zero. The near agreement in reduced progressions and in the proportion of odd ranks therefore coexists with a large discrepancy in the zero classes. This discrepancy occurs even when $alpha$ is arbitrarily small but fixed.
#pagebreak()
= Trading the level for the number of even ranks

We give two further choices of parameters in (241). Both preserve the distribution (207) up to $X^(1/2-o(1))$. Put $L=log N$, $l=log L$, $r=log l$ for this section, with $N$ the left endpoint of a dyad. In expressions for a level at $X$ use the same logarithms with $X$ in place of $N$.

*Proposition 27.* The construction of Theorem 23 admits each of the following specifications.

With $y,z$ as in (238), one can replace (236) by
#eq(281)[$ sqrt(X)exp(-(2L)/(l^2 sqrt(r))). $]
Alternatively take instead
#eq(282)[$ log y=L sqrt(r)/l, quad log z=l r^(1/4). $]
The level and the asymptotic count of members of even rank on the dyad are now respectively
#eq(283)[$ sqrt(X)exp(-(2 L)/(r^(1/4))), quad (N l^2)/(2 L^2 r^(1/4)). $]

Both specifications retain (206), (208)–(211) and (275)–(276). In (250) the second choice allows $a<=exp(l r^(1/4)/2)$ instead of (249), with the same other conditions.

*Proof.* In both cases use two ranges of sieving primes. The first goes through $y_0=exp(L/l^5)$ and the second from $y_0$ through $y$. The sums of reciprocal primes in these ranges are $O(l)$ and $O(r)$ respectively. Use integer truncation degrees
#eq(284)[$ K_1=floor(l^2), quad K_2=cases(floor(l/sqrt(r))&"first choice",floor(l/r^(3/4))&"second choice"). $]
#pagebreak()
For any bounded number of forbidden classes per prime, let $A_i$ denote the avoidance indicator in each range and $B_i$ its truncated inclusion and exclusion. If $T_i$ counts the subsets of $K_i+1$ hits, then $abs(A_i-B_i)<=T_i$ and
#eq(285)[$ abs(A_1 A_2-B_1 B_2)<=T_1+T_2+T_1 T_2. $]
On a progression, first remove forced or impossible conditions as on page 73. Each variable modulus is coprime to the progression modulus, apart from the separately treated factor six. The main-term errors in the two tails are bounded relative to the unsifted progression length by
#eq(286)[$ ((C_1 l)^(K_1+1))/((K_1+1)!), quad ((C_1 r)^(K_2+1))/((K_2+1)!) $]
or their product. Both give arbitrary logarithmic savings by Stirling's formula. In the second expression $log(K_2/r) simt r$ and $K_2 r/l$ tends to infinity.

The largest divisor needed, including in the product of tails, satisfies
#eq(287)[#smallfrm[$ log D <=(K_1+1) log y_0 + (K_2+1) log y <= (1+o(1)) R, $]]
where $R=L/(l^2 sqrt(r))$ or $L/r^(1/4)$ respectively. The two prime ranges are disjoint, so a modulus determines its parts. The rounding cost with a bounded number of roots per prime is at most $D exp(O(K_1+K_2))=N^(o(1))$ per initial progression. In the signed terms on pages 66 and 73 only one class occurs per sieving prime. With initial modulus at most $sqrt(N)exp(-1.8R)$ the combined moduli in (227) stay below $sqrt(N)$ by more than every fixed logarithmic power. Changing from dyads to $X$ gives the factor two in the stated levels.
#pagebreak()
== The mean of the signed sequence at the larger cutoff

For (282) the choice of exponent in (215) alone no longer gives arbitrary logarithmic savings. Instead put $sigma=r/(2 log y)$. For $t>=N^delta$ with any fixed $delta>0$ the bound for the long divisor tail in (214) becomes
#eq(288)[$ t exp(-sigma log(t)/2) product_(p<=y)(1-p^(-1+sigma))^(-1). $]
The logarithm of the product is $O(l)$. Indeed the terms from powers at least two are bounded since $sigma$ tends to zero. For the primes themselves use
#eq(289)[#smallfrm[$ sum_(p<=y) (p^sigma-1)/p <= sigma y^sigma sum_(p<=y)(log p)/p ll r sqrt(l). $]]
This is $o(l)$ and the sum of prime reciprocals is $O(l)$. On the other hand $sigma log(t)/2>=delta l sqrt(r)/4$. This proves the needed saving, including at the lengths in (275). Thus Lemma 22 still applies.

The two-range truncation proves (260) with the new cutoffs and (258) then gives the count in (283). In the proof of (208)–(210) the sieve ratio is at least a fixed positive multiple of $l/sqrt(r)$, tending to infinity. The errors in (245) follow by the same logarithmic comparison and all upper counts through (248) permit (285). The proof of (250) uses only (285) in place of the single truncation and the smaller multiplier range to keep $G(a n)=1$. For the last assertion of Proposition 26 the quantity in (279) still tends to infinity. #fin

The second count in (283) is $o(N l^2/L^2)$, but its ratio to $N/L^2$ tends to infinity. Thus the increasingly accurate match of the ordinary parity average does not dispose of the exceptional mass on the scale of prime pairs.
#pagebreak()
= A fixed power with all residue classes

The discrepancy in (275) suggests using the true exclusion of multiples of small primes as well as the exact Liouville sign. We now impose both requirements to a fixed positive power. The construction is different from the one on page 65. In particular we will identify a marked prime test that distinguishes the new example.

*Theorem 28.* There exists an infinite set $calD$ of squarefree composites, with indicator $D$, such that
#eq(290)[$ 3<=Omega(n)<=15, quad lambda(n)=-1, quad P^-(n)>n^(1/16) quad (n in calD). $]
It has neither two members at distance two nor a member at distance two from a genuine prime. For every $J>0$,
#eq(291)[#smallfrm[$ sum_(d<=X^(1/16)) max_(b mod d) max_(X<=t<=2X)
 abs(sum_(X<n<=t,n equiv b mod d) D(n) -
 ind_((b,d)=1)/ph(d) integral_X^t (dif u)/(log u)) ll_J X/(log X)^J. $]]
The maximum now includes the zero class and every other nonreduced class. The counting function is asymptotic to that of the primes.

The proof uses the ordinary large sieve for products of primes. It does not assume (120) or an estimate for products of two translated prime indicators.

== Assigning the probabilities

Work on $N<n<=2N$ for a large power of two $N$. Put
#eq(292)[$ X_0=2N, quad c=1/16, quad v=0.437, quad Y=X_0^c, quad Z=X_0^v. $]
Use the source set $calS$ of all squarefree composites in the dyad with odd rank and all factors above $Y$. For any integer $u$ near the dyad let
#eq(293)[$ w(u)=1/(log(X_0+2)) sum_(Y<p<=Z,p divides u) log p. $]
#pagebreak()
For $n in calS$, let $n'$ be the unique one of $n-2,n+2$ coprime to three. Define on the source
#eq(294)[$ f(n)=cases(g & P^+(n)<=Z, 1-g w(n)&P^+(n)>Z), quad g=0.21, $]
#eq(295)[$ b(n)=f(n) w(n'). $]
Set $b(n)=0$ elsewhere. If $b(n)>0$ then $n'$ has a proper prime divisor and the other neighbor is a multiple of three. The choice of $n'$ is made before imposing the divisibility in (293).

The numbers (295) have been designed so that
#eq(296)[$ b(n)+b(n')<=1. $]
To verify this observe that $0<=w<=1$ on the dyad and its two neighboring integers, by the product of the distinct primes counted. If $P^+(n)>Z$ then
#eq(297)[$ w(n)<=1-(log Z)/(log(X_0+2))<0.564 $]
for sufficiently large $N$. There is nothing to check if either probability vanishes. In the other cases both integers belong to the same dyad, since a pair straddling an endpoint would include a multiple of three. If both have all factors at most $Z$ the sum is at most $2g$. If just $n$ has all factors at most $Z$ the bound is
#eq(298)[$ g w(n')+(1-g w(n')) w(n)<=1. $]
If both have a factor above $Z$, writing $x=w(n)$ and $y=w(n')$, the bound is
#eq(299)[$ x+y-2g x y<=2 dot 0.564(1-0.564g)<1. $]
The left side increases in both entries in this range.

We will show that the probabilities have more mass than needed in each of many intervals. Decreasing them separately in each interval preserves (296).
#pagebreak()
== Distribution of the source

Put $L=log X_0$ and $F(n)=ind_(n in calS) f(n)$, with zero value outside $calS$. Here $F$ with an integer input denotes this source weight. We will use a subscript on the upper sieve function to avoid confusion. Uniformly in intervals $I_0$ of the dyad write $S(I_0)=sum_(n in I_0) F(n)$. For every fixed $J>0$,
#eq(300)[#smallfrm[$ sum_(d<=X_0^0.4998) max_((a,d)=1) max_(I_0)
 abs(sum_(n in I_0,n equiv a mod d) F(n)-S(I_0)/ph(d)) ll_J X_0 L^(-J). $]]

Here are details to justify the presence of both maxima. For a fixed odd rank from three to fifteen, take all ordered tuples of primes with a factor $1/j!$ at rank $j$. Initially allow repetitions. Subdivide their dyads at the two cutoffs and use a relative mesh $1+L^(-K)$. On each box, counting factors with multiplicity in the logarithmic weight, the weight is constant or a sum of a constant and at most fifteen weights $log p/log(X_0+2)$ on single slots. Keep the product interval, its endpoints being allowed to move.

Boxes crossing a product endpoint contribute at most a constant times $X_0 L^(-K)/d+1$ per modulus in the progression count, by the length of the product strip and bounded multiplicity. The corresponding principal contribution is bounded by $(O(X_0 L^(-K))+O(1))/ph(d)$. No ordering restriction between slots is imposed, even in the same mesh interval.

The principal character correction from factors dividing the modulus has total size $O(X_0 L^2/Y)$ as in (104)–(105), since every input factor exceeds $Y$.
#pagebreak()
For a repeated prime $p$ the input is divisible by $p^2$. In a reduced class at $d$ this is impossible for $p divides d$, and otherwise it costs $O(X_0/(p^2 d)+1)$ per modulus. Thus the total cost of removing repeated primes is
#eq(301)[$ ll X_0 L/Y+X_0^0.4998 sqrt(X_0). $]
This suffices for any fixed logarithmic saving. The principal estimate is immediate as well.

In a retained box split one prime from all the others, forming two sequences of lengths $U,V$ with $U V asymp X_0$, each at least $Y/2$. Each coefficient is bounded up to a fixed factor by unique factorization. The prime slot satisfies Siegel–Walfisz also with its optional logarithmic weight, by partial summation. Thus (31)–(32) apply, taking absolute values for each nonprincipal character and each box to allow the maxima, as on pages 63–64. After fixing $K$ the small-conductor threshold and Siegel–Walfisz saving may be chosen after the number of boxes. The remaining large-conductor term costs at most $X_0^0.9998$ per box up to logarithms, apart from the first three terms of (32) which have the previous bounds. This proves (300).

== Charging a divisor of the neighbor

Put
#eq(302)[$ M_N=sum_(Y<p<=Z) (log p)/((p-1)log(X_0+2))=v-c+o(1). $]
For the weight in (295) we claim (300) up to $d<=Y$ with reference $M_N S(I_0)/ph(d)$ and with any prescribed logarithmic saving.

Fix one reduced class at $d$ and split it into reduced classes modulo $D=lcm(d,3)$. There is one class if $3 divides d$ and two otherwise. In each, the sign in $n'=n plus.minus 2$ is fixed.
#pagebreak()
Each prime $p$ in (293) is coprime to $D$ for large $N$. Requiring $p divides n'$ specifies one reduced class at modulus $D p$. We have
#eq(303)[$ D p<=3 X_0^(c+v)=3 X_0^0.4995<=X_0^0.4998 $]
for sufficiently large $N$. The prime $p$ is the largest prime factor of the modulus. After removing it there are at most two choices of $d$. This bounded multiplicity and (300) give the claimed error estimate after summing the moduli, since the coefficients in (293) are bounded by one. The main factors sum to
#eq(304)[$ sum_(a " above the given class") 1/ph(D) dot M_N=M_N/ph(d). $]
This argument is for either orientation on one common set of inputs.

== Mass of the source

For an interval $I_0$ of length at least $X_0 L^(-K)$ inside the dyad, use units of $abs(I_0)/L$. Define the following limiting coefficients for the source $calS$:
#eq(305)[#smallfrm[$ C="total mass", quad D_0="sum of " w(n), quad B_0="mass with " P^+(n)>Z. $]]
All limits are uniform at each fixed $K$. Use the sieve functions of (20)–(21), denoting the upper one by $F_0$. Ordinary squarefree counts on the slice of exponent $t$ with cutoff $c$ have odd and even rank densities
#eq(306)[$ O(t)=F_0(t/c)/(2c), quad E(t)=f(t/c)/(2c). $]
These densities are per unit of length divided by $L$ at the corresponding scale, on $t>c$. For $t<=c$ the formulas are used only by continuity from above when required. In particular $E(t)=0$ for $t<=2c$.
#pagebreak()
To see (306), add and subtract the ordinary and signed densities on page 27, now using (21) and (189). The formulas apply to the present intervals by the prime integrals [4, pp. 7–8]. More explicitly, at fixed rank choose a distinguished prime, count it last by the prime number theorem and sum the other slots with reciprocal prime measure. The prime counted last has length at least $Y$ in scale, so a relative interval of length $gg L^(-K)$ permits this computation by the prime number theorem with arbitrary logarithmic saving. If a cutoff truncates its interval, use the same absolute endpoint errors and bound the remaining reciprocal mass in a strip about that cutoff. A strip of fixed exponent width has limiting mass bounded by a constant times its width, by integration over one of the remaining prime slots. Let the width tend to zero after the limit. The repeated factors are negligible by (301). This gives uniformity in $I_0$ and the same limiting integrals as for full dyads.

Removing rank one and distinguishing a prime counted by $w$ give
#eq(307)[$ C=F_0(16)/(2c)-1, quad D_0=integral_c^v E(1-t) dif t. $]
The logarithmic weight cancels the denominator $t$ in reciprocal prime measure. For $B_0$ at most two primes can exceed $Z$, since $v>1/3$. If two do, the remaining factor is a single prime since $1-2v<3c$ and the rank is odd. Thus
#eq(308)[#smallfrm[$ B_0=integral_v^(1-2c) E(1-t) (dif t)/t -
 1/2 integral_(t,u>v,t+u<1-c) (dif t dif u)/(t u(1-t-u)). $]]
The last integral with its coefficient is at most
#eq(309)[$ (1-2v-c)^2/(4v^2 c)<0.08446. $]
#pagebreak()
For the first integral in (308), the part through $3/4$ is at least $0.5493 log(0.75/v)/(2c)>2.37359$ by $f(4)=(log 3)/2$. Thereafter use the explicit $f$ on $[2,4]$. With $x_i=3/4+i/80$ the contribution is at least
#eq(310)[#smallfrm[$ 1/80 sum_(i=0)^9 (log((1-x_(i+1))/c-1))/((1-x_i)x_(i+1)) >0.44111. $]]
Indeed the numerator is decreasing and the denominator is bounded above by the product of the separate maxima. For the logarithms one may use the first 20 odd terms of $2 "arctanh"((x-1)/(x+1))$ for a lower bound at $x>=1$.

From (27), (189) and the bounds at nine on page 11, since $(1-v)/c>9$,
#eq(311)[$ C>3.4916, quad D_0<1.68217, quad B_0>2.73024. $]
The sum of $w$ on the inputs with $P^+(n)<=Z$ has limiting coefficient $C-B_0$, since all factors are counted and $log n/log(X_0+2)$ tends to one uniformly. Hence the limiting coefficient for $M_N S(I_0)$ is
#eq(312)[#smallfrm[$ (v-c) (2g C + (1-2g) B_0 -g D_0)>1.0099. $]]
This follows by adding $g(C-B_0)$ for those inputs and $B_0-g(D_0-C+B_0)$ for the others. In particular the weight has strictly more than the mass needed for prime density even after imposing (296).
#pagebreak()
== Normalization and the single infinite set

Fix $J>=1$, and choose an integer $K>J+5$. Partition each sufficiently large dyad into intervals $I_0$ of equal real length between $X_0 L^(-K)$ and $2 X_0 L^(-K)$. Multiply (295) on each interval by
#eq(313)[$ (integral_(I_0) (dif t)/(log t))/(M_N S(I_0)). $]
By (312) this is positive and less than one for all sufficiently large $N$. Hence the pair rule remains valid. The distribution bound proved on page 95, summed over all the complete intervals, still has any requested logarithmic saving by taking the initial saving after $K$. For either partial interval at an endpoint the cost of both the expected count and the reference, summed over the moduli, is
#eq(314)[$ ll X_0 L^(1-K)+Y $]
by counting all integers of each progression and summing reciprocal totients. Nonreduced classes give exactly zero since all prime factors exceed $Y$.

To obtain a single sequence of probabilities, choose increasing dyadic thresholds for integers $J=1,2,dots$ beyond which the corresponding construction is valid and the error on the dyad in (291) is at most $N L^(-J)$. Such thresholds exist by first requiring an extra logarithmic power of saving. At each dyad take the largest index reached. Omit the finitely many initial dyads. This gives the required estimate at every fixed logarithmic order.

Now make the independent choices over pairs as on page 65. The estimate (228) applies, with total error $O(L sqrt(N Y))$ almost surely. An interval $(X,t]$ in (291) meets at most two dyads and $X^(1/16)<=Y$ on each. This proves Theorem 28. #fin
#pagebreak()
= A test that separates the fixed-power construction

Take $X=2N$ in the preceding construction. For any selected $p$ in $(X/2,X]$, its neighbor $p-h$ coprime to six must have a prime divisor in $(X^(1/16),X^0.437]$. In particular it cannot be of the form
#eq(315)[$ p-h=m q, quad q>X/H " prime", quad 1<=m<=H, quad H<=X^(1/16). $]
Indeed all factors of $m$ are too small and $q$ is too large. This holds even when $m$ is a product of inserted primes of the sizes on page 37. We now estimate (315) for genuine prime $p$. The estimate will include arbitrary bounded completely multiplicative weights on $m$.

Write $I=(X/2,X]$, $L=log X$, $l=log L$, and
#eq(316)[$ J_m=((X/2-h)/m,(X-h)/m] cap (X/H,infinity). $]
Require $(m,6)=1$ throughout this section. For $2<=H<=X^(1/16)$ define
#eq(317)[$ C(m)=product_(p divides m)(p-1)/(p-2), $]
#eq(318)[#smallfrm[$ E_h(m)=sum_(q in J_m,q " prime") (H_h(m q+h)-SS C(m)), $]]
with $H_h$ as in (123). Impose $m<=H$ in the sums below. An excluded $m>H$ in (316) would give $X<m q<=X+2$ and can affect at most two products.

Use the two parameters
#eq(319)[$ U=min(log H,L^(1/4)/2), quad R=U/l. $]
The lower bound $R>=2$ below is convenient. In particular $R$ tends to infinity when $H$ grows faster than every fixed power of $log X$.
#pagebreak()
*Theorem 29.* Assume (120). There is a fixed integer $K$ such that for $R>=2$ and every completely multiplicative $g$ with $abs(g)<=1$,
#eq(320)[#smallfrm[$ abs(sum_(m<=H,(m,6)=1) g(m) E_h(m))
 ll (X log H)/L (1+log R)^K/R. $]]
More precisely, there is a set $calE$ of exceptional cofactors described below, independent of $g$, such that
#eq(321)[#smallfrm[$ abs(sum_(m<=H,(m,6)=1,m in.not calE) g(m) E_h(m)) ll X L^(-33), $]]
#eq(322)[$ sum_(m<=H,(m,6)=1,m in calE) C(m)/m ll log H (1+log R)^K/R. $]

*Corollary 30.* If $R$ tends to infinity, the number of genuine primes $p in I$ satisfying (315) with $(m,6)=1$ is, at either sign,
#eq(323)[$ (1+o(1)) X/(4L) log(1/(1-log H/L)). $]
Each parity of $Omega(m)$ gives half of (323) up to relative error tending to zero. In particular at $H=X^(1/16)$ the two disjoint orientations together account for a limiting fraction
#eq(324)[$ log(16/15)>0.0645 $]
of the genuine primes in $I$. For every member of this family $p-h$ is the neighbor to which the test in (293) would be applied.

For the unit choice $m=1$ in (315), (323) alone has insufficient precision. The main term in (323) is larger than $X/L^2$ by a factor of order $log H$. We will keep the distinction between the aggregate estimate (320) and the absolute saving on the complementary set in (321).
#pagebreak()
== Detecting the occupied bands

Use (120) with $x=X/2$, $A_0=40$, $B>max(100,B_0+40)$, $v=L^B$ and $b=C l$ with fixed $C>2(B+C_0+1)$. Take two grids with starts $b$ and $4b$ and ratio sixteen on each. To fill the gaps between them we also take the grids with starts $2b$ and $8b$. The bands in their union are consecutive in the logarithm of the prime, with endpoints
#eq(325)[$ b, 2b,4b,8b,16b,dots. $]
Keep only complete bands ending at most at $U$. Each grid is valid in (118) for all sufficiently large $X$. If there are any bands, denote by $W$ the last logarithmic endpoint, so $U/2<W<=U$.

Let $k$ be the fixed number of slots in (120). Call $m$ exceptional if each grid has fewer than $k$ bands containing a prime factor of $m$. If no band was retained every $m$ is exceptional. In all cases take
#eq(326)[$ K=4(k-1). $]

For a nonexceptional $m$ use the first grid having at least $k$ occupied bands and the first $k$ occupied bands there. At each such band remove one prime factor to form a product $u$. We first discard inputs with a repeated factor above $exp(b)$. Before weights there are $O(X exp(-b))$ such products $m q$ by prime square summation. Each product has at most one choice of $q>X/H$, and the desired logarithmic weight costs $O(L)$.

For fixed selected bands in (120) write $j=q m/u$. The unique prime factor of $j$ greater than $X/H$ recovers $q$. The entire condition on the chosen bands is recoverable from $j$ by declaring those $k$ bands occupied, then checking the selection rule.
#pagebreak()
For the expression using $j$, multiplicities are removed by the factor
#eq(327)[$ product_(i " selected") 1/(1+omega_i(j)), $]
where $omega_i$ counts distinct prime divisors in the band. Require that $j$ have exactly one prime factor greater than $X/H$, with exponent one. For the original squarefree marked part, (327) is the reciprocal of the number of possible choices of $u$. In the expanded sums repeated factors above $exp(b)$ may again be ignored. Indeed per product the sum of the weights (327) over the possible deletions is at most one: for every slot the number of distinct primes available for deletion is at most the denominator. The selected bands are determined by the product. All estimates are also valid for the model, which costs $O_B(l)$.

No test on $u$ is needed at the boundary $m=H$ apart from the possible two products described after (318). The product $g(m)$ is $g(j/q)$ times the product of $g$ on the marked primes. Therefore (120), summed over $O_k((1+log R)^k)$ possible band selections, allows replacement of $H_h$ by $Lambda_v$ in (321). The prime powers in $Lambda$ cost $O(sqrt(X)L^2)$ before the bounded multiplicity just discussed. These errors total $O(X L^(-35))$.

For a fixed $m$ use Bombieri–Vinogradov on $q$ and the fundamental lemma through $v$ at level $(X/m)^(1/3)$, exactly as in (131). The interval may have a shortened endpoint, handled by the maximal error. At primes dividing $m$ there is no excluded residue. The resulting multiplier per available prime is
#eq(328)[$ 2 product_(2<p<=v)(1-1/(p-1)^2) product_(p divides m,p<=v)(p-1)/(p-2). $]
The relative error in replacing (328) by $SS C(m)$ is $O(L/v)$. All omitted factors are above $v$ and there are $O(L)$ factors of $m$.
#pagebreak()
For each fixed $A$ the progression and sieve errors at $m$ save $O_A((X/m)L^(-A))$. Their sum costs only an extra logarithm. Also $C(m) ll L^2$ trivially by Mertens' theorem. This proves (321).

== The reciprocal mass of the exceptional set

There are $O(1+log R)$ bands in (325). An exceptional $m$ has all its prime factors in $(exp(b),exp(W)]$ confined to at most $K$ of them. For fixed choices of those bands bound the reciprocal sum by an Euler product. The factor at an allowed $p>=5$ is
#eq(329)[$ 1+sum_(j>=1) C(p^j)/p^j=1+1/(p-2). $]
The product over all primes from five to $H$ is $O(log H)$. The product through the full band range is of order $W/b$ and each individual band has bounded product. Thus permitting the chosen $K$ bands and excluding all others costs at most a constant times $b/W$ relative to the unrestricted upper bound. Including all choices proves (322). If $U<2b$ the unrestricted estimate suffices since $R<2C$.

For each $m$ the upper linear sieve at level $(X/m)^(1/2)$ shortened by logarithms gives
#eq(330)[$ abs(E_h(m)) ll X C(m)/(m L). $]
Indeed sieve the progression $m q+h$ with prime source $q$ over the full interval before shortening at $X/H$. The local correction is at most $C(m)$. The scale $X/m$ exceeds $X^(15/16)$ up to equality. Thus the constants are uniform as in (90). The subtracted term in (318) satisfies the same bound. Combining (330) with (321) and (322) proves Theorem 29. #fin
#pagebreak()
== The main term and its signed counterpart

*Proof of Corollary 30.* The mean value of $C_0(m)=C(m)ind_((m,6)=1)$, set equal to zero off the units, is
#eq(331)[$ c_0=1/3 product_(p>3)(1+1/(p(p-2)))=1/(2 SS). $]
Indeed expand $C$ on the units as a sum over squarefree divisors with weights $product_(p divides d)1/(p-2)$. The series of these weights divided by $d$ converges absolutely. Counting multiples of each fixed $d$ on the units and then letting the truncation tend to infinity gives (331). The same argument with $lambda(m)$ gives mean zero by complete multiplicativity and the prime number theorem for the summatory Liouville function, removing factors at two and three by inclusion and exclusion.

The interval of $q$ has length $X/(2m)+O(1)$ for $m<=H/2$ up to bounded endpoint changes. For $H/2<m<=H$ the reciprocal mass of $C_0$ is $O(1)$ by the same expansion. Hence for $g=1,lambda$ the model term in (318) summed over the cofactors with weights $g(m)$ is
#eq(332)[#smallfrm[$ (SS X)/(2L) sum_(m<=H) (C_0(m) g(m))/(m(1-log m/L)) + O(X/L+X log H/L^2). $]]
Use the prime number theorem with both original endpoints comparable to $X/m$. By partial summation the sums in (332) are respectively
#eq(333)[$ c_0 L log(1/(1-log H/L))+o(log H), quad o(log H). $]
The denominator $1-log m/L$ stays above $0.93$, so the mean-value errors apply uniformly when $H$ tends to infinity.
#pagebreak()
The error in (320) is $o(X log H/L)$ as $R$ tends to infinity. Removing the weight $log p=L+O(1)$ from the two counts now gives (323) and the parity assertion. Since a prime $p>3$ has only one neighbor coprime to three, the two signs in (324) do not overlap. #fin

== How the unit cofactor enters

The exceptional set in (322) always contains one. For instance, take $H=exp(L^(1/4)/2)$. Then the total reciprocal upper bound in (322) is
#eq(334)[$ ll l^(K+1). $]
The total reciprocal mass before removing the marked bands is of order $L^(1/4)$. Thus (321) isolates a much smaller collection, but (334) still allows the entire weight at one.

For a test using precisely that collection define the signed sum
#eq(335)[#smallfrm[$ D_h=sum_(m in calE,1<m<=H,(m,6)=1) lambda(m) E_h(m). $]]
With $T_h$ the count of $p in I$ with $p,p-h$ prime, a rearrangement of (321) gives
#eq(336)[#smallfrm[$ sum_(m<=H,(m,6)=1) lambda(m) E_h(m)
 = D_h + sum_(p in I,p-h " prime") H_h(p) - SS pi(J_1)+O(X L^(-33)). $]]
Here the middle sum includes all integers $p$ in the indicated interval, with $H_h$ retaining only primes. Since $T_h=T+O(1)$ the middle term is $L T+O(T+L)$.

The estimate in (320) does not control the sign of the difference between the left side of (336) and $D_h$ at precision $X/L$. The principal term $SS pi(J_1)$ is of that order. In particular the presence of both parities in (323) cannot be used to assert the existence of a unit cofactor.
#pagebreak()
= Keeping the large prime fixed

The absolute value in (120) gives a more local statement than (323). For almost every large prime $q$ we can prescribe the number of prime factors of the multiplier, provided this number is sufficiently large. We make explicit what is lost at smaller ranks.

Fix $C$ as on page 101. In this section take
#eq(337)[$ R=(log H)/l arrow.r infinity, quad log H<=L^(1/4)/2. $]
Align the four grids of (325) by taking $b=(log H)/2^D$ with $D$ the integer such that $C l<=b<2C l$. The complete bands now cover the primes in $(exp(b),H]$. They are labeled by four colors in cyclic order according to their grids. The last band is $(sqrt(H),H]$.

For $X/H<q<=2X/H$ prime let $N_(j,h)(q)$ count squarefree $m$ with
#eq(338)[#smallfrm[$ Omega(m)=j, quad P^-(m)>exp(b), quad m q+h in I " prime". $]]
In particular $m$ is bounded between $H/4$ and $H$ up to endpoint errors. Require $m<=H$ explicitly. Write $N^+_(j,h)(q)$ for the count with the additional condition that some color has at least $k$ occupied bands.

For $j>=1$ define $P_(j,k)$ as the probability that some color occurs at least $k$ times in $j$ independent uniform choices of four colors. Then
#eq(339)[#smallfrm[$ P_(j,k)=1- j!/4^j sum_(0<=i_1,dots,i_4<k, sum i_s=j) 1/(i_1! i_2! i_3! i_4!). $]]
In particular $P_(k,k)=4^(1-k)$ and $P_(j,k)=1$ for $j>4(k-1)$. Put
#eq(340)[$ A_j(q)= (SS X)/(2 q L log H) (log R)^(j-1)/(j-1)!. $]
#pagebreak()
*Theorem 31.* Assume (120). For each fixed $j>=k$, for both orientations simultaneously apart from $o(pi(2X/H)-pi(X/H))$ exceptional primes $q$,
#eq(341)[$ N^+_(j,h)(q)=(P_(j,k)+o(1)) A_j(q). $]
For $j>4(k-1)$ the count without the color restriction satisfies
#eq(342)[$ N_(j,h)(q)=(1+o(1)) A_j(q). $]
For any fixed finite list of ranks the same exceptional set can be used. In particular the two primes at opposite shifts need not use the same product $m$.

== The marked part

Let $B_(j,h)(q)$ be the sum of $Lambda_v(m q+h)$ with the restrictions in $N^+_(j,h)$ except for primality of the output. Here $v=L^B$ with $B$ fixed as on page 101. With the corresponding prime logarithm $H_h$ in place of $Lambda_v$ call the sum $B'_(j,h)(q)$. Then
#eq(343)[#smallfrm[$ sum_(X/H<q<=2X/H,q " prime") abs(B'_(j,h)(q)-B_(j,h)(q)) ll_j X L^(-33). $]]
In the proof of (321) all the new restrictions survive after fixing the $k$ selected bands. In the residual integer divide by its unique large prime $q$. Test the remaining factors for roughness and squarefreeness and require rank $j-k$. Repetitions with a removed prime cost the same negligible error as on page 102. The sign realizing the absolute value in (343) is a function of $q$, recovered from the residual integer. Thus (120) applies with that sign retained. Adjusting the starts is allowed by the same hypothesis.

Consequently outside a set of $O_j(X/(H L^3))$ primes the individual error is at most $H/L^30$. This is $o(L A_j(q))$ uniformly.
#pagebreak()
== Counting the small prime factors

Write $m=d p$, where $p$ is the largest prime factor. Take $d<=H^(1/8)$ first. For $j=1$ this uses $d=1$. Otherwise $d$ is a squarefree product of $j-1$ primes from $(exp(b),H^(1/8)]$. The moving prime is in the interval
#eq(344)[$ ( (X/2-h)/(q d),(X-h)/(q d) ] $]
up to the upper restriction on $m$. Dropping that restriction affects at most two integers $m$ for given $q$. The whole interval is in the last band apart from this possible endpoint error. The logarithm of its scale is $log H-log d+O(1)$.

For fixed $d,q$ the average of $Lambda_v(d q p+h)$ in this prime interval is $SS+o(1)$ uniformly. Indeed $d q$ is coprime to all primes through $v$. Use the fundamental lemma on $p$ with level $(H/d)^(1/3)$ and Bombieri–Vinogradov as in (131). The ratio is at least a fixed positive multiple of $R$ and tends to infinity. The cost $O(log v)$ in the normalized progression error is harmless since $log(H/d) gg log H>=l$. The same argument gives the upper bound
#eq(345)[$ ll_j H/(d log H) $]
for the sum on the interval whenever $H/d gg H^(1/j)$. It suffices for this upper estimate to ignore the constraint that $p$ exceed the factors of $d$.

For $j>=2$ the part with $d>H^(1/8)$ has at least one factor in $d$ exceeding $H^(1/(8(j-1)))$. The reciprocal sum over that factor is $O_j(1)$ and over each of the others it is $O(log R)$. Since the largest prime of $m$ is at least a constant times $H^(1/j)$, (345) applies. Thus this part contributes
#eq(346)[$ ll_j H/(log H) (log R)^(j-2). $]
#pagebreak()
In (344) we can replace the reciprocal prime logarithm by $1/log H$ in the main sum. For $j>=2$ the total relative error is $O_j(1/log R)$, since
#eq(347)[#smallfrm[$ sum_(d<=H^(1/8),Omega(d)=j-1,P^-(d)>exp(b)) log(d)/d ll_j (log H)(log R)^(j-2). $]]
To prove this, single out one factor carrying a logarithm, with reciprocal sum weighted by that logarithm $O(log H)$, and sum the other factors independently. At rank one the replacement costs a relative $O(1/log H)$.

For $j>=2$ we can sum over ordered tuples of $j-1$ primes in $(exp(b),H^(1/8)]$ and divide by $(j-1)!$. Imposing $d<=H^(1/8)$ costs $O_j((log R)^(j-2))$ in reciprocal mass by the same estimate as for (346). Two primes in the same band, including equal primes, cost the same order since each individual band has bounded reciprocal mass, and there are $O(log R)$ bands. The reciprocal sum in each color among the allowed primes is
#eq(348)[$ 1/4 log R + O(1). $]
Indeed the reciprocal sum in a band with lower logarithm $w$ is $log 2+O(1/w)$ and there are $D-3$ bands up to $H^(1/8)$. Their colors have counts differing by at most one.

The final prime $p$ contributes a fixed color. By symmetry, conditional on the last color, the probability of the event in (339) for independent uniform choices is unchanged. Hence
#eq(349)[$ B_(j,h)(q)=(P_(j,k)+o(1)) L A_j(q). $]
When $j=k=1$ the calculation is just the mean on (344). Combining (343) and (349), then removing the logarithmic weight on the genuine primes, proves (341).
#pagebreak()
== Removing the color restriction

For $j>4(k-1)$ with $j>=2$, a nonactive tuple must have two prime factors in the same band. The number of such squarefree $m$ with $H/5<m<=H$ and the roughness in (338) is
#eq(350)[$ ll_j H/(log H) (log R)^(j-2). $]
For $d>H^(1/8)$ use the count of the largest prime by the prime number theorem and the argument of (346). For smaller $d$ the largest prime belongs to the last band. A collision must be among the remaining prime factors, so use the reciprocal bound preceding (348). If $j=1$ there is no collision.

For each individual $m$ the number of prime $q$ in question with $m q+h$ prime is $O(X/(H L^2))$. This is the upper sieve used in (330), with $m$ comparable to $H$ and with $C(m)=1+o(1)$ uniformly since the rank is fixed. Multiplication by (350) bounds the sum over all $q$ of the additional prime counts by
#eq(351)[$ ll_j X/(L^2 log H) (log R)^(j-2). $]
The sum of $A_j(q)$ on the same primes is of order $X (log R)^(j-1)/(L^2 log H)$ by the prime number theorem. Since the $A_j(q)$ are comparable, Markov's inequality proves (342). #fin

The assertion for both signs uses a union of the exceptional sets. In fact for any fixed list of ranks at least $k$, almost all these primes $q$ admit many prime neighbors of products of each prescribed rank. This includes both parities. The argument uses the primes of $m$ for (343). It therefore does not supply the missing comparison for the empty product $m=1$.
#pagebreak()
= A single model for shifted divisibility and marked products

We return to the exceptional set in (336). The following construction explains a difficulty in combining the shifted divisibility test of Ebadi [13, Theorem D] with the marked comparison of Hughes. In this section we work at just one orientation, with the output $n$ and the shifted input $n+2$. This restriction permits distribution almost to exponent one in the particular class $-2$.

For the indicator $B$ of a set let $W(n)=B(n) log n$. Use $L=log X$. We will prove the following result without assuming either preprint.

*Theorem 32.* There exists a set with no two members at distance two such that $B(n)P(n+2)=0$ for all $n$, with the following three properties.

First, for every fixed $epsilon,J>0$ with $epsilon<1$,
#eq(352)[#smallfrm[$ sum_(d<=X^(1-epsilon),d " odd") max_(X<=t<=2X)
 abs(sum_(X<n<=t,d divides n+2) W(n)-(t-X)/ph(d)) ll_(epsilon,J) X L^(-J). $]]

Second, for every fixed $J>0$ there is a fixed $b>0$ such that for $L^b<=v<=exp(L^(9/10))$ and arbitrary complex $abs(alpha_a)<=1$,
#eq(353)[#smallfrm[$ sum_j abs(sum_(L^b<a<=exp(L^(2/5)), X<a j-2<=2X)
 alpha_a (W-Lambda_v)(a j-2)) ll_J X L^(-J). $]]
In particular this covers the marked products from (118)–(120) at this orientation if the lower start is chosen sufficiently large. No separation of the coefficients over the prime factors of $a$ is needed.

Third, for each fixed $delta>0$ and sufficiently large $n$,
#eq(354)[#smallfrm[$ B(n)=1, quad P^-(n+2)>n^delta quad ==> quad mu(n+2)=1. $]]
#pagebreak()
Thus on the support where $n+2$ is rough through a fixed power, the sign factor $(1-mu(n+2))/2$ is zero. At the same time (353) permits both parities of the rank of a marked input. The construction uses a different rule on those two parts.

For comparison with [13], (352) uses logarithmic weights. By partial summation the unweighted denominator corresponds to the integral of $1/log n$ over the interval. We do not identify it with interval length divided by $log X$ to arbitrary logarithmic precision. We use no assertion about a decomposition of the residual sum in [13].

== Proof of the shifted divisibility estimate

On each dyad $N<n<=2N$ use $y=exp(sqrt(log N))$. Give the integer $n$ probability
#eq(355)[#smallfrm[$ b(n)=R_y(n)/(V(y) log n) (1+f_y(n+2)), $]]
with $R_y,f_y$ as on page 61. Omit a finite initial segment so all probabilities are at most one half. Make the independent choices over pairs as in (220), and finally discard any selected $n$ such that $n+2$ is divisible by a prime square with base greater than $y$.

These discards cost less than $N/(log N)^J$ for every fixed $J$ even with any fixed divisor power of $n+2$ and a logarithmic weight. Indeed there are $O(N/y+sqrt(N))$ candidates and one can use Cauchy's inequality and the ordinary divisor moments. This covers the sum over divisibilities in (352) and the representations in (353).

The absence of pairs follows from the choices. A genuine prime at $n+2$ forces probability zero. If $P^-(n+2)>n^delta$, then on all sufficiently large dyads $n+2$ is rough through $y$. The only surviving sign is positive and the final discards give squarefreeness. This proves (354).
#pagebreak()
We show (352) in expectation on a dyad with $d<=N^(1-epsilon)$. Write $L_N=log N$, $l_N=log L_N$. For the part without $f_y$, expand $R_y(n)$ through $floor(l_N^2)$ primes as on page 66. Since $-2$ is a unit at every odd $d$, (225) gives the asserted principal term. The sum of rounding errors is $N^(1-epsilon+o(1))$. The factorial tail is negligible as before.

For the signed part write $n+2=d m$. If $d$ is not rough through $y$, the contribution is zero. Otherwise $f_y(d m)=lambda(d) f_y(m)$. On expanding the output roughness test a divisor $e$ specifies
#eq(356)[$ m equiv 2 overline(d) mod e, quad e<=exp((1+l_N^2)sqrt(L_N)). $]
These inverses exist because all primes of $e$ are at most $y$. For fixed $d$, apply Lemma 22 at length $3N/d$ to the sum over $e$, with the maximum over endpoints. Its proof works at every fixed lower power $N^epsilon$ upon replacing the lower powers on pages 62 and 64 by $epsilon$ and $epsilon/2$, and taking the trivial initial range in (215) sufficiently short. In particular the level of that lemma contains every modulus in (356).

The truncation errors are again controlled absolutely as in (224), since the original progression modulus is $d$. Hence for each surviving $d$ the total before division by $V(y)$ is
#eq(357)[$ ll_(epsilon,J) N/d L_N^(-J)+N^(o(1)) $]
for any $J$. Summing over $d$ proves (352) in expectation.

For the random errors use (228) now through $N^(1-epsilon)$. Their sum is $O(L_N^2 N^(1-epsilon/2))$ with the logarithmic weights. Covering an interval by two dyads, using $epsilon/2$ there, proves (352).
#pagebreak()
== Unrestricted coefficients on a short multiplier

Fix $J>=1$ and take $b=4J+30$. On $N<a j-2<=t<=2N$ before discards, the expected logarithmic weight equals $Lambda_y(a j-2)$ whenever $1<a<y$. Indeed $a$ has a prime divisor at most $y$, so $f_y(a j)=0$. The whole range in (353) has this property on either dyad. The proof allows $a$ between $L_N^b/2$ and $exp(2L_N^(2/5))$ and $v$ between $L_N^b/2$ and $exp(2L_N^(9/10))$.

Take a block $A<a<=2A$ of this range. For $j$ with $N<a j-2<=t$ put
#eq(358)[$ D_a(j)=(Lambda_y-Lambda_v)(a j-2) $]
and set it to zero elsewhere. We can omit even $a$. For distinct odd $a,a'$ the joint interval in $j$ has length $O(N/A)$. The calculation in (253)–(254) now gives
#eq(359)[$ abs(sum_j D_a(j) D_(a')(j)) ll_J N/A L_N^(4-b). $]
In detail, the local products through $min(y,v)$ agree and are $O(L_N^2)$. Above this cutoff the exceptional primes divide the nonzero integer $a a'(a-a')$, whose logarithm is $O(L_N^(2/5))$. Thus the correction to the remaining product is $O(L_N^(1-b))$. The inclusion and exclusion through $floor(l_N^2)$ primes has rounding cost $exp(O(l_N^2 L_N^(9/10)))=N^(o(1))$ and the tail saves every logarithmic power. The equality of the four low-prime products cancels their contribution in (359).
#pagebreak()
The diagonal is at most a constant times $N L_N^2/A$. By Cauchy's inequality over the $O(N/A)$ possible $j$ and the triangle inequality in the two multiplier sums,
#eq(360)[#smallfrm[$ sum_j abs(sum_(a) alpha_a D_a(j)) ll_J N (L_N^2/A+L_N^(4-b))^(1/2). $]]
This suffices after adding all blocks, of which there are $O(L_N)$.

For the centered random sum use real signs on both the $a$ and $j$ indices. For each fixed sign choice the sum is over independent choices indexed by pairs. An integer $n$ is used at most $d_2(n+2)$ times. Thus the sum of squared lengths of the ranges of the grouped variables is
#eq(361)[$ ll L_N^2 sum_(N<n<=2N) d_2(n+2)^2 ll N L_N^5. $]
Hoeffding's inequality gives probability at most
#eq(362)[$ 2 exp(-c_3 N L_N^(-2J-9)) $]
of exceeding $N L_N^(-J-2)$ in absolute value. The number of sign choices is at most $exp(O(A+N/A))$. Since $A gg L_N^b$ and the upper range is $N^(o(1))$, the probabilities after the union bound are summable over dyads, including even a polynomial number of interval choices.

Real coefficients of modulus at most one are covered by convexity. For complex coefficients separate real and imaginary parts on both sides. Take the phase in the $j$ variable to obtain the sum of absolute values. No union over $v$ is needed for the random term. This proves (353) on the block with room to sum over blocks and pass to general intervals. Use a countable sequence of integer savings and reciprocal integer $epsilon$ to obtain a common realization. #fin
#pagebreak()
== Accuracy at every nonunit cofactor

There is a further distinction between a comparison on the multipliers and one at the unit. Keep the set of Theorem 32 and replace $H_h$ in (318) by its output weight $W$ at $h=-2$. Use $E^B(m)$ for the resulting discrepancy. As before, the input $q$ remains a genuine prime.

*Corollary 33.* We can choose the set so that uniformly for $2<=H<=exp(L^(2/5))$, for every $J>0$,
#eq(363)[$ sum_(1<m<=H,(m,6)=1) abs(E^B(m)) ll_J X L^(-J), $]
whereas
#eq(364)[$ E^B(1)=-SS pi(J_1). $]
In fact (363) holds also with the absolute value taken after an arbitrary further restriction of $J_m$ to an interval, separately at every $m$.

*Proof.* Every prime of $m$ is below the cutoff $y$ on the output dyads. For $m>1$, the expectation before discards is the small-prime model $Lambda_y(m q-2)$. Its average over $q$ has multiplier
#eq(365)[$ 2 product_(2<p<=y) (1-1/(p-1)^2) C(m), $]
by (231). Here we retain the full factor $C(m)$ even at small primes. The product apart from $C(m)$ differs from $SS$ by $O(1/y)$. The fundamental lemma at level $(X/m)^(1/3)$ has sieve ratio of order $sqrt(L)$. Maximal Bombieri–Vinogradov controls all progression errors on the input prime, saving arbitrary logarithmic powers uniformly in $m$. Summing the lengths $O(X/m)$ costs only logarithms. This gives (363) in expectation before discards.
#pagebreak()
The same estimate holds for the centered random error almost surely. For each $m>1$ distinct prime inputs use distinct choices, since their outputs differ by at least $2m$. The error for each interval is $O(L^2 sqrt(X/m))$ almost surely for all sufficiently large scales by the same union bound as in (228). The sum over $m$ is $X^(1/2+o(1))$. The cost of discards was estimated on page 112. Finally $B(q-2)=0$ for every prime $q$ giving a positive output, which proves (364). #fin

It follows for this example that
#eq(366)[#smallfrm[$ sum_(m<=H,(m,6)=1) lambda(m) E^B(m)=-SS pi(J_1)+O_J(X L^(-J)). $]]
Thus, even controlling the absolute sum in (363) to arbitrary logarithmic precision would not by itself produce a contribution at the unit in (336).

The orientation matters. The mask in (355) is on $n+2$. When $n=a j-2$ with small $a>1$ the mask vanishes identically. The opposite sign would instead bring in $a j+4$. Similarly the modulus estimate (352) is on one fixed class, while (291) is on all classes at a smaller level. Theorem 32 does not impose the least-prime condition of Theorem 28. The two constructions test different parts of the argument.

For the genuine primes a nonzero lower bound at the unit requires information linking the presence of a small cofactor to its absence, or a direct signed estimate on the whole sum. Equations (352)–(366) show why simply shrinking the number of untreated nonunit cofactors cannot supply such a link.
#pagebreak()
= Extending the nonunit comparison to a fixed power

We now use a function of the entire list of prime factors in place of the sign in (355). This permits full agreement on a positive power range of nonunit multipliers. The price is that the exponent is chosen after fixing the level in the shifted divisibility estimate.

*Theorem 34.* Fix $0<epsilon<1/2$ and set
#eq(367)[$ r=epsilon/2, quad k=ceil(4/r), quad eta=1/(100 k^2), quad alpha=eta/2. $]
There exists a single set with indicator $B$ having the following properties.

+ It has no two members at distance two and $B(n)P(n+2)=0$ for all $n$.
+ It satisfies (352) at this $epsilon$ for every $J>0$. It also satisfies (207) with $Q(X)=X^(1/2-delta)$ for every fixed $0<delta<1/2$.
+ It satisfies (353) with upper endpoint $X^alpha$ in the multiplier sum, for all $J>0$ with $b$ chosen as there.
+ It satisfies (363)–(364) for every $2<=H<=X^alpha$ with arbitrary logarithmic saving, including the separate interval maxima for the nonunit terms.

Here $P$ still means actual primality. The estimate (354) is *not* asserted in this theorem. The construction preserves vanishing at the prime input while allowing both parities at nearby composite inputs.

The factor calculation behind the proof is the one in [4, Theorem 17], related to the constructions in [12]. We give the passage to integer weights explicitly. In particular normalizing by the logarithm of each input is necessary to keep the exact cancellation on a full interval.
#pagebreak()
== An annihilating weight on lists of factors

For an unordered list $A$ of positive real numbers totaling one, use a real symmetric function $g(A)$ with
#eq(368)[#smallfrm[$ g((1))=1, quad abs(g(A))<=1, quad g(A)=0 " if some entry is below " eta. $]]
For any fixed list $D$ of sum $t<=1-r$, including the empty list, require
#eq(369)[#smallfrm[$ sum_(j>=1) 1/j! integral_(x_i>=eta, sum_i x_i=1-t)
 g(D,x_1,dots,x_j) (dif x_1 dots dif x_(j-1))/(x_1 dots x_j)=0. $]]
The last coordinate is determined by the others. The rank one integral is evaluation with the indicated denominator. All ranks in the sum are bounded. We also use that $g$ is a fixed linear combination of products of one-variable functions of bounded variation, including their values at jumps.

Here are details of the input from [4, pp. 36–39]. On the positive line put $f_theta(u)=theta ind_(u>=eta)/u$ and use the convolution exponential $calE(f)=delta_0+sum_(i>=1) f^(star i)/i!$. Let $g_theta=delta_0-calE(-f_theta)$, where the atom cancels, and put
#eq(370)[#smallfrm[$ Q_(theta,b)(u)=u sum_(i>=1) 1/i (g_theta ind_([eta,b)))^(star i)(u). $]]
Use $Q=Q_(1,r)$ and $U=Q_(1/2,r/2)$. For a list of length $j$ the numerator before normalization is
#eq(371)[#smallfrm[$ (-1)^(j-1)(product_(x in A) Q(x)+10^(-5)(4-2^j)product_(x in A) U(x)). $]]
Divide by its value on $(1)$. Equations (148)–(155) of [4] give (368). The normalization is strictly greater than one.
#pagebreak()
Indeed for $m b<=r$ the product of the factors $-m Q_(theta,b)(x)$ has zero integral in (369). The retained factors from $D$ are constant there. For the other factors the convolution exponential is
#eq(372)[#smallfrm[$ calE(-m Q_(theta,b)(u)/u)=(delta_0-g_theta ind_([eta,b)))^(star m), $]]
whose density vanishes above $m b$. We need only $1-t>r$ below, so no boundary value in (372) is needed. Use $(theta,b,m)$ equal to $(1,r,1)$, $(1/2,r/2,1)$ and $(1/2,r/2,2)$. This gives (369) for (371).

On each fixed compact interval these functions have bounded variation. Indeed $f_theta$ does, its convolution series on that interval is finite because the support starts at $eta$, and convolution preserves bounded variation for boundedly supported integrable functions of bounded variation. The truncation in (370) adds at most two jumps. All constants can depend on $epsilon$.

For an integer $s>1$ define
#eq(373)[#smallfrm[$ G(s)=mu(s)^2 g(( ((log p)/(log s))_(p divides s) )) $]]
when squarefree, and set it to zero otherwise. Here the tuple includes each prime divisor once. Put $G(1)=0$. In particular $G$ is one at every prime. A nonzero value requires every prime divisor to be at least $s^eta$.

*Lemma 35.* Uniformly for integers $1<=d<=N^(1-r)$, and all subintervals $I_0$ of $(N,2N+3]$,
#eq(374)[$ sum_(d m in I_0) G(d m) ll_(J,epsilon) N/d (log N)^(-J) $]
for any $J>0$. The same holds in the range $d<=N^(1-delta)$ for any fixed $delta>r$.
#pagebreak()
*Proof.* If $d$ has a repeated prime factor or a prime divisor below $N^eta$, the sum is zero. Otherwise expand $m$ into ordered prime slots with the factor $1/j!$ for rank $j$. Allow repetitions and factors common with $d$ temporarily, evaluating the list with multiplicity. The terms inserted cost
#eq(375)[$ ll_epsilon (N/d) N^(-eta) $]
by summing over multiples of the finitely many primes of $d$ and of squares with base at least $N^eta$. The number of ordered representations is bounded. There is at least one residual slot since $d<N$.

Replace the primes successively by real variables with measures $dif v/log v$. To justify a single replacement, hold all other slots fixed with product $M$. Every coordinate of the normalized list is monotone as a function of $v$. The moving coordinate is $log v/log(d M v)$ and the others have constant numerator. Thus (371) has bounded variation uniformly, including the interval restriction. The variable exceeds $N^eta$ and is at most $(2N+3)/(d M)$. The prime number theorem and partial summation therefore cost
#eq(376)[$ ll_(epsilon,J) N/(d M) (log N)^(-J) $]
on this slot. The reciprocal masses on the other prime and integral slots are bounded in terms of $eta$ since their logarithmic exponents lie between $eta$ and $2$. This proves the required uniform error.

After replacement write $u_i=log v_i/log N$, $t_0=log d/log N$ and $s=t_0+sum_i u_i$. Each differential is $N^(u_i) dif u_i/u_i$. The common exponential is $N^s/d$. At fixed $s$, let $x_i=u_i/s$ and use the first $j-1$ of these coordinates as variables, keeping $s$ as the last. The Jacobian is $s^(j-1)$, so the remaining density includes $dif s/s$.
#pagebreak()
The list $D$ now consists of $log p/(s log N)$ for $p divides d$. Its sum is $t_0/s<1-r$ since $s>1$. The restriction to $I_0$ uses only $s$. All effective lower cutoffs on $v_i$ are already present in the weight since $x_i>=eta$ implies $u_i>=eta$. Thus at every such $s$ the sum of the remaining integrals vanishes by (369), proving (374). #fin

== A signed distribution estimate

For fixed $0<delta<1/2$ and $1<=d<=N^(1/2-delta)$ write $T=N/d$ and $L_N=log N$. We have
#eq(377)[#smallfrm[$ sum_(e<=N^(1/2-delta)/d) max_((b,e)=1) max_(I_0)
 abs(sum_(d m in I_0,m equiv b mod e) G(d m)) ll_(epsilon,delta,J) T L_N^(-J), $]]
where $I_0$ ranges over the intervals of Lemma 35. For the principal part use (374). Excluding inputs with a prime factor of $e$ in $m$ costs $O_epsilon(T L_N/N^eta)$ per modulus before division by $ph(e)$.

For the discrepancy use the same slot expansion as in (375). Repetitions in $m$ cost in total at most
#eq(378)[$ ll_epsilon T L_N/N^eta + sqrt(T) N^(1/2-delta)/d $]
as in (301). For a common factor with $d$ there are only boundedly many choices of the offending prime, with total cost $O_epsilon(T L_N/N^eta+N^(1/2-delta)/d)$. In both estimates a factor shared with the modulus excludes a reduced class entirely.
#pagebreak()
For the single prime slot apply maximal Bombieri–Vinogradov at length $3T$ and use the uniform variation in the proof of (376). For two or more slots use a relative mesh $1+L_N^(-K)$ as in (300). Here the weights need not factor directly since their common denominator involves the total logarithm. We give details of the approximation.

The one-variable functions in (371) are Lipschitz between a bounded number of jumps on $[eta,1]$. This follows directly from their construction: convolution of an integrable function of bounded variation with a bounded function is Lipschitz, by the translation estimate in the integral norm. In the series only the first terms can supply additional jumps. On a box where no normalized coordinate crosses a jump, freezing the weight gives error $O_epsilon(L_N^(-K))$. The summed error is negligible by the progression bound in (217). Product endpoint boxes obey the same estimate.

For a jump at a fixed $a>0$ of a coordinate attached to $p divides d$, the condition $log p/log(d m)=a$ cuts out a product endpoint. For a free prime slot $v$, equality is equivalent to $v^(1-a)=(d M)^a$ with $M$ the product of the other free slots. All other variables lie in fixed relative mesh boxes. Thus $v$ is confined to an interval of relative width $O_epsilon(L_N^(-K))$ for fixed other variables. The case $a=1$ is impossible with at least two slots.

For the maximum over classes, small volume alone is not sufficient. Instead majorize all boxes crossing a jump by their unsigned counts, with one constant coefficient per box. Their total mass is $O_epsilon(T(L_N^(-K)+N^(-eta)))$ by summing the free slot as integers and using bounded reciprocal masses for the other primes. For a fixed-coordinate jump use the product strip directly.
#pagebreak()
After division by totients these boundary masses cost at most an additional logarithm. The discrepancies for the unsigned boundary boxes and for the frozen interior boxes are covered by (31)–(32) at product length $T$, using
#eq(379)[$ N^(1/2-delta)/d <=sqrt(T) N^(-delta). $]
Separate one prime from all other slots. Both lengths exceed a fixed power of $N$ and the prime coefficient supplies Siegel–Walfisz. The maxima over intervals are harmless by taking a sum of absolute discrepancies over all boxes before imposing the endpoint choices. This proves (377).

For the original variable $s$ this implies
#eq(380)[#smallfrm[$ sum_(q<=N^(1/2-delta)) max_(b mod q) max_(I_0)
 abs(sum_(s in I_0,s equiv b mod q) G(s)) ll_(epsilon,delta,J) N L_N^(-J). $]]
Indeed write $d=gcdop(b,q)$, $e=q/d$, apply (377) and sum over $d$, allowing an extra logarithmic loss. No factorization $G(d m)=G(d)G(m)$ is used.

== The new inclusion probabilities

Take the same output cutoff $y$ and independent choices on pairs as in (355), with the inclusion probabilities now
#eq(381)[$ b(n)=R_y(n)/(V(y) log n)(1-G(n+2)). $]
Nonnegativity follows from (368). The probabilities tend uniformly to zero. If $n+2$ is a prime its presence forces $b(n)=0$. For this construction there is no need to discard square factors of $n+2$. Formula (380) gives the estimate on the signed part needed in (226)–(227). Thus the proof of (207) applies at every fixed exponent below one half, using (380) with a smaller positive $delta$ to absorb the moduli in (223).
#pagebreak()
== The long range on the single class

For (352) fix $d<=N^(1-3epsilon/4)$ and put $s=n+2=d m$. To estimate the term with $G(s)$ it suffices to prove
#eq(382)[#smallfrm[$ sum_(d m in I_0) G(d m) Lambda_y(d m-2)
 =SS sum_(d m in I_0) G(d m)+O_(epsilon,J)(N/d L_N^(-J)). $]]
Here $I_0$ is contained in $(N+2,2N+2]$. We can then apply (374). The exponent used on each dyad includes $d<=X^(1-epsilon)$ for the two possible dyads in the required interval when $X$ is sufficiently large.

Use the expansion into prime slots from page 121. In the nonzero terms every factor exceeds $N^eta$ up to equality and is therefore larger than $y$. The costs of repetitions or common factors with $d$ are harmless even after the factor $1/V(y)$. Fix all but one free slot $p$, and call their product $M$. The estimate needed in this slot is for
#eq(383)[$ Lambda_y(d M p-2)-SS. $]
It holds on every subinterval of the allowed range with error $O_(epsilon,J)(N L_N^(-J)/(d M))$. Indeed sieve on the prime $p$ through $y$ with level $(N/(d M))^(1/3)$. The coefficient $d M$ is a unit at every sieving prime. The same calculation as in (131) applies, since the length scale is at least a constant times $N^eta$, the sieve ratio tends to infinity at least as fast as a constant times $sqrt(L_N)$ and the local product differs from $SS$ by $O(1/y)$.

Use partial summation with the bounded variation proved before (376), then sum reciprocals of the other slots. This proves (382), uniformly in $d$ and $I_0$. The unsigned term and random fluctuations are handled exactly as on page 113.
#pagebreak()
== The multiplier estimates

For $n$ in either dyad involved at scale $X$, if $n+2=a j$ with $1<a<=X^alpha$, then $n+2$ has a prime factor less than $(n+2)^eta$ for large $X$. Thus
#eq(384)[$ G(a j)=0, quad EE W(a j-2)=Lambda_y(a j-2). $]
The proof of (353) extends to $A<=X^alpha$. In (359) the exceptional integer $a a'(a-a')$ now has logarithmic size $O(L_N)$, which still permits (359). Each common interval has length $O(N/A)$ with $N/A$ exceeding a fixed power of $N$, so the inclusion and exclusion errors suffice. In (362) the number of sign choices still costs $exp(O(A+N/A))$ with $A$ between a sufficiently large logarithmic power and $O(N^alpha)$. This proves the bilinear assertion.

For the individual nonunit multipliers (365) now has the product over only the primes of $m$ at most $y$. Omitting the remaining corrections costs a relative $O(L_N/y)$ since every input has $O(L_N)$ prime factors. The prime variable still has length at least a fixed power of $N$. The sum of the random errors in the argument on page 117 is $O(L^2 X^((1+alpha)/2))$, which remains negligible to every logarithmic order. This proves the last assertion of Theorem 34. #fin

The quantifiers in (367) matter. The construction does not give a single positive $alpha$ independent of the level parameter $epsilon$. But at each fixed $epsilon$ it exhibits a genuine set of integers satisfying all the indicated tests. In (336) the exceptional set could be reduced to the unit for this example, and there would still be no twin pair. The example does not consist of genuine primes, and its reduced-class estimates do not impose primality at the output.
#pagebreak()
= Both signs on the admissible classes

The preceding nonunit property extends to both orientations on the integers pertinent to twins. We state precisely which classes are used for the longer progression estimate.

*Theorem 36.* With $epsilon,eta,alpha$ as in (367) there exists a single indicator $B$ satisfying (206) and (207) at every fixed level below one half. For either $h=2,-2$ and all fixed $J>0$ it satisfies
#eq(385)[#smallfrm[$ sum_(d<=X^(1-epsilon),gcdop(d,6)=1) max_(X<=t<=2X)
 abs(sum_(X<n<=t,d divides n-h,gcdop(n-h,3)=1) W(n) - (t-X)/(2ph(d))) ll_(epsilon,J) X L^(-J). $]]
Here $W(n)=B(n)log n$. In (353) one may use $a j+h$ and upper endpoint $X^alpha$, with $gcdop(a j,3)=1$. Equations (363)–(364) hold with $H<=X^alpha$ for each sign, using its own $J_m$ in (316).

Moreover for every fixed $0<delta<1$ we have
#eq(386)[#smallfrm[$ sum_(X/2<m q+h<=X,q " prime") B(m q+h)
 asymp_(epsilon,delta) (SS C(m) X)/(m L^2) $]]
simultaneously for all $1<m<=X^(1-delta)$ coprime to six and both signs. For $1<m<=X^alpha$ the more precise value of this sum is
#eq(387)[#smallfrm[$ (1+o_epsilon(1)) (SS C(m) X)/(2m L log(X/m)). $]]
At $m=1$ the sum is zero. The prime variable on the left side is always genuine. Thus a positive lower estimate on every nonunit multiplier, including fixed small multipliers, is compatible with a zero count at the unit when one uses this output set.
#pagebreak()
*Proof.* On the same dyads as in (381) use
#eq(388)[#smallfrm[$ b(n)=R_y(n)/(V(y) log n) (1-G(n+2)-G(n-2)). $]]
For every large candidate at most one of the two corrections is nonzero since a multiple of three has a factor below its cutoff. The pairing and the prime exclusion from (206) follow. The estimate in reduced classes to levels below one half applies to each signed term by (380).

On the classes used in (385) the term $G(n+h)$ is zero on the rough support. In fact $n$ and $n-h$ are units at three, so $3 divides n+h$. To sum the other term, write $n-h=d m$. There is no contribution from $3 divides m$ as $G(d m)=0$ there. Use (382) with the sign changed as needed. For $h=2$ the interval for $d m$ can extend to $N-2$; the proof of (374) is unchanged since $d<=N^(1-3epsilon/4)$ leaves fixed slack in (369). Equivalently, the at most two endpoint integers may be removed before the calculation. The unsigned term is on a single reduced class modulo $3d$, giving exactly the factor $1/(2ph(d))$ before the negligible tail correction in (225). The same concentration argument applies.

When $n=a j+h$ and $3$ does not divide $a j$, the unwanted term still vanishes on the rough support. Equation (384) therefore gives both the restricted bilinear estimate and the nonunit calculation of Corollary 33. The condition modulo three in the bilinear sum is a separate restriction on each of $a,j$.

For (386) we need the strict margin in (368) at composites. From [4, (153)–(155)] there is a constant $c_epsilon>0$ such that
#eq(389)[$ c_epsilon<=1-G(s)<=2 quad (s " composite"). $]
#pagebreak()
At fixed $m$ as in (386), $m q$ is composite and coprime to six for all large $X$. The other neighbor is again a multiple of three whenever $m q+h$ is on the rough support. Hence the expected count is bounded above and below by fixed positive multiples of the count with the bracket in (388) replaced by one.

Uniformly for these $m$ the unsigned expectation is
#eq(390)[$ (1+o_delta(1)) (SS C(m) X)/(2m L log(X/m)). $]
Use the calculation in (365) in each output dyad, allowing arbitrary interval endpoints. The prime variable has length scale at least $X^delta/2$, and the product at primes of $m$ above $y$ has relative effect $O(L/y)$. Partial summation or the uniform estimate $log n=L+O(1)$ supplies the denominator on the output. If $m<=X^alpha$ the bracket equals one exactly on the rough support. As in (228), the counts have fluctuations $O(L sqrt(X/m))$ almost surely and simultaneously. This is negligible relative to (390), proving both statements. #fin

== Scope of the combined test

The comparison (385) keeps the class modulo three on which the neighbor could be prime. It does not cover the progression with that neighbor divisible by three. In particular, it should not be used to claim the unrestricted (352) in both orientations.

The construction does not satisfy (290). For example the ordinary multiple count (275) persists at the cutoff in (388). Indeed $G(n plus.minus 2)$ is supported only on numbers rough through a fixed power, so its absolute value is bounded here by $R_y(n plus.minus 2)$ for large dyads. The proof on pages 86–87 applies without the need for a signed mean. Thus the zero classes at the output still distinguish these indicators from the primes. Conversely, (315) distinguishes the fixed-power construction from this one. A proof using both properties would need to address their simultaneous effect on the same output sequence.
#pagebreak()
= Combining a fixed cutoff with marked multipliers

The fixed-power example on page 91 forbids the marked counts in Theorem 29. The model on page 127 admits many multiples in zero classes. We give a third construction addressing these tests together. Its distribution in progressions is unconditional. Its comparison on marked products uses a bilinear estimate from [8]. We first prove the transfer needed for the latter.

Use a dyad $N<n<=2N$ with $N$ a power of two. Put $X_0=2N$ and
#eq(391)[#smallfrm[$ calB_N={p_1 p_2:X_0^0.001<p_1<p_2<=X_0^0.019, p_1,p_2 " primes"}, $]]
#eq(392)[$ M_N=sum_(b in calB_N) 1/b --> (log 19)^2/2>4.334. $]
The limit follows by reciprocal prime summation. Use the logarithmic weight
#eq(393)[#smallfrm[$ V_N(n)=1/M_N sum_(b in calB_N,b divides n) H_h(n/b). $]]
Here $H_h(t)=(log t) P(t)$ is as in (123). Thus $V_N$ is supported on products of three distinct primes. The prime $n/b$ exceeds $X_0^0.96$ for large $N$, so the factorization is unique. In particular $V_N(n)<=log(n)/M_N$.

Take the bands (118) at scale $x$, with $L=log x$. For any chosen $k$ bands let $calU$ consist of products of one prime in each. For any fixed $nu in {-2,2}$ use
#eq(394)[$ F(t)=sum_(a j=t,a in calU) xi(a) gamma(j), $]
where $abs(gamma)<=1$ and $xi$ is a product of prime coefficients of modulus at most one. We use $nu=-h$ so $n+nu=a j$ corresponds to $n=a j+h$.
#pagebreak()
*Theorem 37.* Assume [8, Lemmas 22–23 and Theorem 28] in the forms below. For each $A>0$ one can take a fixed $k$ and a sufficiently large lower constant in (118) so that
#eq(395)[#smallfrm[$ sum_(n in J) (V_N(n)-Lambda(n)) F(n+nu) ll_A x L^(-A) $]]
uniformly in the coefficients and in any interval $J subset.eq (x,2x] cap (N,2N]$. Either shift is allowed. Here and in the construction $N$ is the scale of the dyad containing the output, even if the marked test is taken on a different interval.

The key to (395) is that the two fixed-power primes are carried by the second coefficient of the bilinear estimate. The Möbius coefficient in its first slot is unchanged. We include the details because the marked estimate for the primes alone, (120), does not allow an arbitrary change of the output sequence.

== The inputs used

Take $U=x^(1/5)$, $E=x^(1/100)$, $Z=exp(L^(9/10))$, $Q=x^(9/20)$ and $f=exp(s_1)$. Write $R_Z(d)=ind_(P^-(d)>Z)$. The following is [8, Lemma 22] on a subinterval of $[1,4x]$. For weights $w_y$ supported on $y<=Q$, $(y,nu)=1$ with $abs(w_y)<=d_C(y)L^C$ for fixed $C$, define
#eq(396)[$ V_r(t;w)=sum_(r divides y,(y,t)=1) w_y/ph(y). $]
Here $d_C$ is the divisor function of integer order $C$. The letter $V_r$ with two arguments denotes this sum, distinct from (393).
#pagebreak()
For $1<=R_0<=f^(1/10)$ and an interval $I_0$ as above the input gives
#eq(397)[#smallfrm[$ sum_y w_y sum_(t in I_0,t equiv nu mod y) F(t)
= sum_(r<=R_0) sum_(psi mod r)^ast overline(psi(nu)) sum_(t in I_0) F(t) psi(t) V_r(t;w) $]]
up to $O(x L^(C_2) R_0^(-1/3))$, where $C_2$ depends on $C$ and the star denotes primitive characters. This estimate also holds when $F(t)$ is restricted to odd $t$, by putting that restriction on $j$.

The cancellation from [8, Lemma 23] needed here is
#eq(398)[$ D(t)=sum_(d<=U,(d,t)=1) (mu(d) R_Z(d))/ph(d) ll L exp(-L^(1/10)/50) $]
uniformly in $t<=4x$.

For the bilinear input use the case of [8, Theorem 28] with first coefficient
#eq(399)[$ alpha_d=d^(i w) mu(d) R_Z(d) ind_(d>U), quad abs(w)<=x. $]
The other coefficient $beta_s$ is supported on $R_Z(s)=1$ and bounded by $L^3$. For dyadic lengths $D_1 D_2 asymp x$ with $D_i>=x^(1/6)$ the required estimate is
#eq(400)[#smallfrm[$ sum_(d asymp D_1,s asymp D_2) alpha_d beta_s F(d s+nu) ll_B x L^(-B) $]]
for any fixed desired saving $B$, on choosing $k$ and the lower start constant accordingly. Each coefficient may be restricted to a subinterval of its dyad. Indeed the first coefficient uses the indicator of the unit for the function on the smooth part in the definition preceding that theorem. The start can be raised after choosing $k$.
#pagebreak()
== Expansion on the long prime

*Proof of Theorem 37.* In (393) replace the prime logarithm by $Lambda$. We compare two choices of the coefficients $c_b$. The first has $c_b=1/M_N$ on $calB_N$ and the second has $c_1=1$, with all unspecified coefficients zero. For both choices,
#eq(401)[$ sum_b c_b/b=1, quad b<=x^0.039, quad R_Z(b)=1 $]
on the support for large $x$. The bound on $b$ follows from $X_0<=4x$ and $0.038<0.039$. For $n in J$ prime powers of exponent at least two in $n/b$ cost $O(x^(0.54+o(1)))$ in total since $abs(F(n+nu))<=d_2(n+nu)$. We may therefore restrict to odd $t=n+nu$ and impose $R_Z(n/b)=1$ at negligible cost. Extend $F$ by zero to even arguments in what follows.

For $v>1$ set $c_U(v)=sum_(l divides v,l>U) Lambda(l)$ and set $c_U(1)=0$. Apply Vaughan's identity with both cutoffs $U$ to $n/b>U$. After multiplication by the roughness indicator the three terms, with respective signs $+,-,+$, are
#eq(402)[$ T_1(n)=sum_(b d s=n,d<=U) c_b mu(d) R_Z(d s) log s, $]
#eq(403)[$ T_2(n)=sum_(b d l s=n,d,l<=U) c_b mu(d) Lambda(l) R_Z(d l s), $]
#eq(404)[$ T_3(n)=sum_(b d v=n,d>U,v>U) c_b mu(d) R_Z(d v)c_U(v). $]
For example these identities follow from $mu star log=Lambda$, splitting the first factor at $U$ and using $log=1 star Lambda$ in the tail. The uncanceled short $Lambda$ term vanishes since $n/b>U$.
#pagebreak()
== The bilinear part

In (404) set $s=b v$. The second coefficient before a possible Mellin twist is
#eq(405)[$ beta_s=R_Z(s) sum_(b divides s,s/b>U) c_b c_U(s/b). $]
For $s<=4x$ only a bounded number of $b$ can occur because the primes in (391) exceed a fixed power. Hence $abs(beta_s) ll L$. Its support is above $U$, as is the support of the first coefficient. The latter is (399) at $w=0$.

To separate $d s in J$, replace its indicator in $log(d s/x)$ by a smooth cutoff with transition widths $L^(-K)$, bounded variation $O(1)$ and derivatives of order $j$ bounded by $O_j(L^(j K))$. One can convolve the interval indicator with a smooth kernel supported on that width. The total boundary cost is
#eq(406)[$ ll (x L^(-K)+1)^(1/2) x^(1/2) L^(C_3) $]
for some fixed $C_3$, by Cauchy's inequality and divisor moments on $n,n+nu$. Here and below the moment exponents can be fixed independently of $k$ since $abs(F(t))<=d_2(t)$. Choose $K$ after $A$. Fourier inversion in the logarithm has integral of the absolute transform $O_K(log L)$, by bounded variation and two integrations by parts. Frequencies above $x$ in absolute value cost less than any required logarithmic error, by additional integrations by parts.

There are $O(L^2)$ pairs of dyads, with product comparable to $x$ on the enlarged support. Their lengths are at least $U/2>x^(1/6)$. Thus (400) applies with a twist on each coefficient. Choosing $B>A+6$ proves the required saving for $T_3$ for both choices of $c_b$.
#pagebreak()
== The shorter modulus sums

Expand $R_Z(s)$ in (402) and (403) by squarefree divisors $e$ made of primes through $Z$, truncating at $e<=E$. All variables are odd on the support. An input affected by this truncation has its part composed of primes through $Z$ larger than $E$. By Rankin's trick with exponent $1/log Z$, such inputs number at most
#eq(407)[#smallfrm[$ 2 x E^(-1/log Z) product_(p<=Z)(1-p^(-1+1/log Z))^(-1)
 ll x L^(C_4) exp(-L^(1/10)/100). $]]
Cauchy's inequality and the same divisor moments as in (406) absorb all weights on this set.

The two resulting modulus indices are $y=b d e$ and $y=b d l e$. Both are odd and
#eq(408)[$ y<=x^(0.039+0.4+0.01)<Q. $]
In the first sum separate $log s=log n-log d-log b$. The first term here may be handled by partial summation over the interval $J$ in (397) at a cost $O(L)$. In applying (397), always use the variable $t=n+nu$ so that $y divides n$ gives the required residue $nu$.

Choose a fixed integer $C$ sufficiently large for each of the coefficient bounds of (397). This is possible by counting factorizations of $y$ in at most four slots and bounding logarithms by $O(L)$. Take $R_0=L^(3A+3C_2+15)$ and increase the start constant to ensure $R_0<=f^(1/10)$. The errors in (397) now suffice for (395).

It remains to compare the small-conductor main terms. We compare them before summing over $r$ and $t$, to avoid any assumption about signs at large moduli.
#pagebreak()
For every $r<=R_0$ the condition $r divides y$ is exactly $r divides e$, since $r<Z$ and the other factors are rough through $Z$. The coprimality with $t$ splits across all slots. We may replace the reciprocal totient of the product by the product of the reciprocal totients, with relative error $O(L/Z)$. Indeed the small part $e$ is disjoint and all shared primes among the other slots exceed $Z$. Each absolute reciprocal sum is bounded by a fixed logarithmic power, using $sum_(n<=x)1/ph(n) ll L$. Hence the replacement error is negligible even on summing over the small conductors and characters.

For terms common to the two choices of coefficients this leaves just the factor
#eq(409)[$ sum_(b,(b,t)=1) c_b/ph(b)=1+O(x^(-0.0009)) $]
in place of one. This follows from (401) and the lower bound on the primes in $b$. To bound the excluded mass, there are $O(1)$ such prime divisors of $t<=4x$, each of reciprocal size $O(x^(-0.001))$, and the reciprocal mass of the remaining prime slot is bounded.

The only extra logarithmic term is the one with $-log b$ from (402). Its small-conductor coefficient after splitting contains
#eq(410)[#smallfrm[$ - (sum_(b,(b,t)=1) (c_b log b)/ph(b)) D(t)
 sum_(e<=E,r divides e,(e,2t)=1,P^+(e)<=Z) mu(e)/ph(e). $]]
This is negligible by (398). All polynomial losses in $L$ can be absorbed, including the number of characters through $R_0$ and the mean absolute bound on $F$. This completes the comparison and proves (395). #fin

The proof uses the same $k$ for the two outputs. In the application to (420) we explicitly assume a common choice of the bands for (395) and (120).
#pagebreak()
= A set of products of three primes

In the next construction the two small factors are large compared with every fixed power of $log N$. Every marked neighbor, on the other hand, has a prime factor in a much lower range. We use a different rule on the inputs with no such low prime.

Use the notation of (391)–(393) and let $y=exp(sqrt(log N))$. For $u$ in or within two of the dyad put
#eq(411)[#smallfrm[$ w(u)=sum_(X_0^0.005<p<=X_0^0.48,p divides u) (log p)/(log(X_0+2)), quad
 A_N=sum_(X_0^0.005<p<=X_0^0.48) (log p)/((p-1)log(X_0+2)). $]]
The sums use primes. We have $0<=w<=1$ and $A_N=0.475+o(1)$. For $n$ on the support of $V_N$, let $n'$ be its neighbor at distance two coprime to three. Use
#eq(412)[$ b(n)=(V_N(n))/(log n) (1-R_y(n')+R_y(n') w(n')/A_N), $]
with zero probability outside that support. By (392),
#eq(413)[$ M_N A_N --> (log 19)^2/2 dot 0.475>2.05. $]
Hence every probability is less than $1/2$ on sufficiently large dyads. If $n'$ is prime the probability is zero. The other neighbor is a large multiple of three. Make independent choices on the pairs $6j-1,6j+1$ as on page 65.

*Theorem 38.* There is a realization with no twin pair and no genuine prime neighbor. Every chosen integer is a product of three distinct primes exceeding $n^0.001$. The distribution (291) holds with exponent $0.001$ in place of $1/16$. These assertions are unconditional.
#pagebreak()
Moreover, under the inputs of Theorem 37, the same realization with indicator $B$ has the following property. For every $A>0$, take sufficiently many marked bands and a sufficiently large start constant as in that theorem. Uniformly in the choices of slots and coefficients there,
#eq(414)[#smallfrm[$ sum_(j, gcdop(j,3)=1) abs(sum_(a in calU, x<a j+h<=2x)
 xi(a) (B(a j+h)log(a j+h)-Lambda(a j+h))) ll_A x L^(-A). $]]
Both signs hold for one set. Here $L=log x$, as in the marked comparison. The coprimality with three specifies the admissible direction. No lower cutoff on the prime factors of $j$ is used.

== Ordinary distribution of the base sequence

*Proof.* On each dyad start with $V_N(n)$. Uniformly over subintervals $I_0$,
#eq(415)[$ sum_(n in I_0) V_N(n)=abs(I_0)+O_J(N/(log N)^J) $]
for any fixed $J$, where $abs(I_0)$ denotes length. For each $b$ the last prime is counted with weight $log p$ and gives the main term $abs(I_0)/b$ by the prime number theorem. Summing the absolute errors costs a bounded reciprocal sum. This explains the use of the actual logarithm of the last prime and the exact $M_N$ in (393).

The product distribution proof of (300) applies to $V_N$ through level $N^0.49$, with arbitrary logarithmic accuracy. Indeed the prime variables all have lengths at least a fixed power of $N$, the largest prime is distinguished by its size, and the other two can be ordered in both ways with a compensating factor $1/2$. The repeated prime estimate (301) now has terms $O(N^(1-0.001)(log N)^2+N^0.99 log N)$, allowing for the weight. The loss of principal mass at shared primes is bounded as in (104)–(105).
#pagebreak()
== The correction on the unmarked neighbors

We must show that the extra term in the expectation of $B(n)log n$, namely
#eq(416)[$ V_N(n) R_y(n') (w(n')/A_N-1), $]
has negligible progression sums on average at the required level. Take $d<=X_0^0.001$. As on page 94 fix a reduced residue class modulo $d$ and refine it modulo $lcm(d,3)$ to fix the sign in $n'=n plus.minus 2$. Call the refined modulus $D$.

If the class forces any prime through $y$ to divide $n'$, the correction is zero. Otherwise drop the primes dividing $D$ from the small sieve. Expand $R_y(n')$ through $K=floor((log log N)^2)$ distinct primes. The resulting divisors $e$ are coprime to $D$. They can be taken odd, since $n$ is odd on the support. The tail of the expansion, even with the bounded factor after $R_y$ and the weight $V_N ll log N$, saves every logarithmic power by (224) and summation over $d$.

For each term impose $e divides n'$ by one reduced class modulo $D e$. Imposing additionally $p divides n'$ for a prime from (411) uses a single reduced class modulo $D e p$. The additional prime is coprime to $D e$ and is the largest prime factor of the enlarged modulus. Both enlarged moduli are below $N^0.49$ since
#eq(417)[$ D e p<=3 X_0^(0.001+0.48) N^(o(1)). $]
The principal term from $w(n')/A_N$ is exactly the principal term before inserting the prime, since
#eq(418)[#smallfrm[$ 1/A_N sum_(X_0^0.005<p<=X_0^0.48) (log p)/(ph(D e p) log(X_0+2))=1/ph(D e). $]]
This cancellation holds for the entire truncated sum.
#pagebreak()
There are at most a constant times the divisor count of the combined modulus many choices of $D,e$ after fixing whether the additional prime occurs. This factor is harmless by (227) with the unsigned progression discrepancy for $V_N$. Indeed its trivial bound at modulus $q<=N^0.49$ is $O(N (log N)^2/q)$, and the estimate used after (415) has arbitrary logarithmic saving. This proves the assertion on (416).

Partial summation removes the weight $log n$ in the expectation. Every nonreduced class receives zero by the lower bound on the factors. The independent choices give the passage to the actual indicator by (228). This proves the unconditional part of Theorem 38.

== The marked comparison

Let $n=a j+h$ be on the support of $V_N$, with $a$ marked and $j$ coprime to three. Then $n'=a j$. In particular $n'$ has a factor at most $exp(L^(1/4))<y$ on every output dyad meeting $(x,2x]$. Thus $R_y(n')=0$. Without any distributional argument we have
#eq(419)[$ EE B(a j+h) log(a j+h)=V_N(a j+h). $]
This also holds when $V_N$ is zero.

The centered random error is bounded uniformly over the indicated bilinear coefficients by (361)–(362). In fact the sign calculation on page 115 used only independence between pairs, contributions bounded by a constant times $L$ and the divisor count for the number of representations. Choose the start large enough that $a>L^(4A+30)$, which is permitted by the hypotheses on the grid. Its upper bound is below $exp(L^(2/5))$ for large $x$ since the number of slots is fixed. The full sum has the required almost sure error, simultaneously at every integer saving by countable intersection.
#pagebreak()
Apply (395) on each of the at most two output dyads, including the restriction on $j$ in the coefficient $gamma$. Choosing the phase of that coefficient to recover the absolute values gives (414) by the triangle inequality. This completes the proof of Theorem 38. #fin

== Consequence for a fixed number of inserted factors

Use the dyadic prime intervals (122) with $s_1=l^(3/2)$ and sufficiently many fixed bands for both (120) and (414). Assume a common choice of $k$ for the two estimates. The individual statements with different numbers of bands would not suffice for this step. Take all the slots in the chosen test. On $n in calR_X$ from Lemma 12 one has $gcdop(n,3)=1$. Thus (414) applies with the same products as in (125) and no factors placed in the residual variable apart from $n$. The number of dyads is bounded at fixed rank.

More explicitly take saving $40$ in both estimates and $Y=product_i P_i$. With $W(t)=B(t)log t$, (126) and (414) give
#eq(420)[#smallfrm[$ sum_(n in calR_X) abs(EE_a (W-H_h)(a n+h)) ll X L^(-35). $]]
Prime powers cost a negligible amount as in (125). Under the indicated inputs, (130) therefore holds for $W$ up to $o(1)$ outside $O(X L^(-34))$ inputs. In particular the comparison applies after selecting the genuine primes $n$ in $I$. At the empty product, by construction, $B(n+h)=0$ for every such prime.

Theorem 38 combines exact odd rank, a fixed lower power for the prime factors, ordinary distribution at that power and a comparison on products from sufficiently many small bands. It does not supply (387) at each individual multiplier or (385) at levels close to one. The distinction between an identical mean over the inserted products and an estimate at any one product is essential.
#pagebreak()
= Removing the three-prime support at multiplier one

We now work directly at shift two without (120) or (400). Consider in particular the products in (393). Each has a factorization into a prime and a cofactor below $X^0.039$. A divisor sum can give all these products value zero while giving primes value one. We use two such sums at nearby cutoffs and evaluate their correlation. Its variation with the distance between the cutoffs is important for taking out the prime contribution.

Return to $I=(X/2,X]$, $H=X/2$, $L=log X$ and $l=log L$. Put
#eq(421)[$ Y=l^4, quad y=exp(Y), quad U=L/Y, quad p_I=pi(I). $]
Write $R(n)=mu(n)^2 ind_(P^-(n)>y)$ on $I$ and take it to be zero elsewhere. Define
#eq(422)[$ S_D(n)=sum_(d divides n,d<=D) mu(d), quad P(n)=ind_(n in I " prime"). $]
For $X^0.04<=D<=X^0.23$, $0<=t<=l^2$, put
#eq(423)[$ E=D exp(t Y), quad A_(D,t)(n)=R(n) S_D(n) S_E(n), $]
#eq(424)[$ G_(D,t)(n)=A_(D,t)(n)-P(n). $]
Use the Dickman function $rho$ and the even kernel
#eq(425)[$ K(t)=integral_0^infinity rho(u)rho(u+abs(t)) dif u, quad
 k(t)=exp(-2gamma_"E")/Y K(t). $]
Here $gamma_"E"$ is Euler's constant. The letter $k$ no longer counts bands.

At a prime each divisor sum in (422) is one. If $n=q m in I$ with $q$ prime, $1<m<=X^0.04$, then $q>E$ for large $X$ and each divisor sum is $sum_(d divides m)mu(d)=0$. Thus (424) is an integer weight on composites and excludes the indicated products exactly.
#pagebreak()
== Two nearby divisor sums

For functions supported on $I$ write $[A,B]=sum_n A(n)B(n+2)$, with no normalization. Throughout the rest of this section $E_J$ denotes an error $O_J(X L^(-J))$ for every fixed $J>0$. Let $T=[P,P]$, differing from the earlier dyadic count by at most two.

*Theorem 39.* Uniformly for any two choices of the parameters in (423), denoted by subscripts one and two, we have
#eq(426)[$ sum_n A_i(n)=H k(t_i)+E_J, $]
#eq(427)[$ [A_i,P], [P,A_i]=SS p_I k(t_i)+E_J, $]
#eq(428)[$ [A_1,A_2]=SS H k(t_1)k(t_2)+E_J. $]
Consequently
#eq(429)[#smallfrm[$ [G_1,G_2]=T-SS p_I^2/H+SS H (k(t_1)-p_I/H)(k(t_2)-p_I/H)+E_J. $]]

For large $X$ let $t_*$ be the unique nonnegative solution of
#eq(430)[$ k(t_*)=p_I/H. $]
We will prove $t_* simt l/log l$. At this choice in either slot,
#eq(431)[$ [G_1,G_2]=T-SS p_I^2/H+E_J. $]
Thus even if the other slot is chosen after examining the data, the reference stays the same. A sufficient lower bound in (431) may itself be negative.

At $t_1=t_2=l^2$ both kernel values save every power of $L$. Then $[G_1,G_2]=T+E_J$. In either version only pairs of composites with both largest prime factors below $X^0.96$ need be considered. The exclusion follows from the last paragraph on page 142.
#pagebreak()
== The reciprocal measures

We include the uniformity needed when $t$ grows. For $0<=v<=2U$ one has, for every fixed $J$,
#eq(432)[#smallfrm[$ sum_(m<=y^v,P^-(m)>y) mu(m)/m = rho(v)+O_J(L^(-J)), $]]
#eq(433)[#smallfrm[$ sum_(m<=y^v,P^-(m)>y) mu(m)^2/m =1+integral_0^v omega_B(u) dif u+O_J(L^(-J)), $]]
where $omega_B$ is extended by zero on $[0,1)$.

Indeed the measure putting mass $1/p$ at $log p/Y$ for $y<p<=X^2$ differs from $(dif u)/u$ on $[1,2U]$ by $O(exp(-c_1 sqrt(Y)))$ in every cumulative sum, by the prime number theorem with its classical error. Take convolution powers with coefficient $(plus.minus 1)^j/j!$, the sign determined by (432) or (433). Their cumulative functions change by at most
#eq(434)[$ O(exp(-c_1 sqrt(Y)) exp(log(2U)+O(1))) $]
in total. To see this, telescope the $j$ copies, apply the cumulative estimate with the other coordinates fixed, then bound their total masses by $(log(2U)+O(1))^(j-1)$. Repeated primes cost $O(U/y)$ by marking one coincident pair before summing the exponential series. The bounds save every logarithmic power since $sqrt(Y)=l^2$.

The continuous series of cumulative integrals in (432) is the Dickman function as on page 27. For (433) the density of the nonconstant part is Buchstab's function by (26)–(27) of [4]. The unit contributes the atom of mass one in both formulas. This proof also works when either positive upper limit lies between prime labels.
#pagebreak()
== The common divisor of the two cutoffs

Use $D_0<=D_1$ in $[X^0.02,X^0.25]$, and put $s_i=log D_i/Y$. The ordinary harmonic coefficient including roughness is
#eq(435)[#smallfrm[$ V(y) sum_(d<=D_0,e<=D_1,P^-(d e)>y) (mu(d)mu(e))/lcm(d,e)
 = k(s_1-s_0)+O_J(L^(-J)), $]]
where $V(y)=product_(p<=y)(1-1/p)$.

Write $d=g u$, $e=g v$ where $g$ is their greatest common divisor. On the squarefree support the three variables are pairwise coprime. Dropping the coprimalities after separating the factors costs $O(L^3/y)$ by summing first over a common prime. Now (432) gives the two remaining sums and (433) sums over $g$. The coefficient before multiplying by $V(y)$ becomes
#eq(436)[#smallfrm[$ rho(s_0)rho(s_1)+integral_0^(s_0) omega_B(u)rho(s_0-u)rho(s_1-u) dif u $]]
up to arbitrary logarithmic accuracy. The use of (433) follows by partial summation, since the product of Dickman factors is bounded and monotone in $u$.

The first term and the integral through $s_0/2$ are negligible by $rho(v)<=1/floor(v)!$. On the rest $omega_B(u)=exp(-gamma_"E")+O_J(L^(-J))$. For instance (189) and monotonicity of the two sieve functions bracket the common limit $exp(-gamma_"E")$ and $omega_B(u)$ within $2rho(u-1)/u$. Change variables to $s_0-u$ and extend to infinity using the same tail bound. Finally $V(y)=exp(-gamma_"E")/Y+O_J(L^(-J))$. This proves (435).
#pagebreak()
= Keeping prescribed divisors in the comparison

Let $calD$ consist of squarefree integers $r<=X^0.01$ rough through $y$, including one. Write $A_(i,r)$ for $A_i$ multiplied by the indicator of divisibility by $r$. Define
#eq(437)[#smallfrm[$ c_i(r)=1/r sum_(a divides r,b divides r) mu(a)mu(b)
 k(t_i+(log(a/b))/Y). $]]
For the unit this is $k(t_i)$.

*Lemma 40.* Each of the following errors, summed in absolute value over its one or two displayed labels, is $O_J(X L^(-J))$ for every fixed $J$.
#eq(438)[$ sum_n A_(i,r)(n) - H c_i(r), $]
#eq(439)[$ [A_(i,r),P]-SS p_I c_i(r), quad [P,A_(i,r)]-SS p_I c_i(r), $]
#eq(440)[$ [A_(1,r),A_(2,s)]-SS H c_1(r)c_2(s). $]
This includes labels with a common prime in (440), where the actual count is zero.

*Proof.* Start with one endpoint. Write $n=r m$ and use squarefreeness to separate the divisors at the two cutoffs. The product of sums in (423) becomes
#eq(441)[#smallfrm[$ sum_(a divides r,b divides r) mu(a)mu(b) S_(D/a)(m) S_(E/b)(m). $]]
Here and in (441) we use $D,E$ of the endpoint in question. Each remaining divisor is rough through $y$. For $a,b$ in this expansion both cutoffs lie in the interval of (435) for large $X$. Their logarithmic difference in units of $Y$ is $t+log(a/b)/Y$, possibly negative.
#pagebreak()
For each of the three calculations we may discard the remaining squarefree restrictions, including coprimality of $m$ with $r$, after (441). Any resulting error is supported on a multiple of a prime square with base above $y$. The number of such inputs is $O(X/y+sqrt(X))$. Each integer meets at most $d_2(n)$ labels. The weights after expansion and the weights at a second position are bounded by fixed divisor powers, which are absorbed by the classical moment estimates and Cauchy's inequality.

For divisors $u,v$ in the two sums on $m$ use the modulus
#eq(442)[$ q=r lcm(u,v). $]
Require absence of all primes through $y$ by inclusion and exclusion through degree $floor(l^2)$. The moduli used on one side are then $q f$, with every prime of $f$ at most $y$ and
#eq(443)[$ q f<=X^(0.01+0.46+o(1))<X^0.48. $]
The tail at degree $floor(l^2)+1$ has negligible total count to every logarithmic order before the other conditions, by (224) at modulus one. This estimate persists with the other divisor weights by Cauchy's inequality. In the product of two expansions use (285) or bound one truncation by the divisor count. All multiplicities from $r,a,b,u,v$ at a given modulus are bounded by a fixed power of its divisor count. In fact $r,u,v$ are divisors of $q$, $a,b$ are divisors of $r$, and $f$ is fixed by the small part. 

For (438) the total rounding cost is $O(X^(0.48+o(1)))$. Multiplication by $V(y)$ after summing the small indices leaves precisely the left side of (435) times $1/r$ for each $a,b$. The errors of (435) are summable since $sum_(r<=X) d_2(r)^2/r ll L^4$. This proves (438).
#pagebreak()
For (439) omit two from the sifting primes since the translated input is automatically odd. The prime source is tested at a reduced class modulo $q f$. The sum of errors is negligible by maximal Bombieri–Vinogradov and (443). To include fixed divisor powers first use Cauchy's inequality as in (227), with the usual divisor moments and the trivial bound $O(X L/d)$ for the error at modulus $d$ in this range.

The small-prime product equals
#eq(444)[$ product_(2<p<=y)(1-1/(p-1))=SS V(y)(1+O(1/y)). $]
The factor $1/ph(q)$ differs from $1/q$ by a relative $O(L/y)$ since $q$ is rough. For these comparisons the absolute sum of reciprocal weights is at most a fixed power of $L$, using the multiplicity bound after (443). This gives (439).

For (440) count odd inputs and omit two from both sieve sums. The small-prime product is now
#eq(445)[$ 1/2 product_(2<p<=y)(1-2/p)=SS V(y)^2(1+O(1/y)). $]
For the two large moduli, the congruences have the product density unless a prime is shared. The absolute cost of all shared primes in the product references is $O(X L^C/y)$ for a fixed $C$. Indeed for each prime $p>y$ the sum of reciprocal weights on moduli divisible by $p$ is $O(L^(C_1)/p)$ by submultiplicativity of a fixed divisor power. Square this estimate and sum over $p$.

The simultaneous rounding errors have total $O(X^(0.96+o(1)))$ by (443). Intersecting the original dyads at their endpoints costs at most a bounded number of input integers, with divisor weights $X^(o(1))$. After summation (435) applies separately in the two variables. This proves (440). #fin
#pagebreak()
== Tuning the distance

*Proof of Theorem 39.* Lemma 40 with unit labels gives (426)–(428). Expanding both differences proves (429). We justify the choice in (430). The kernel is continuous by dominated convergence, and is strictly decreasing for $t>=0$ since $rho(u+t)$ is strictly decreasing where $u+t>1$. It tends to zero. At zero the value is at least one, while
#eq(446)[$ k(0) H/p_I asymp U arrow.r infinity. $]
For $t>=1$ we have
#eq(447)[$ rho(t+1)<=K(t)<=rho(t) integral_0^infinity rho(u) dif u. $]
Indeed $rho(u)=1$ on $[0,1]$. The integral is finite. The factorial upper bound and the inequality
#eq(448)[$ rho(v)>=lambda/v rho(v-1+lambda), quad 0<lambda<1, quad v>=1, $]
give $log K(t)=-(1+o(1))t log t$. To see the lower direction, iterate (448) until reaching the initial interval, bounding each denominator by the first one. Divide logarithms by $t log t$ and let $lambda$ decrease to zero. The inequality follows by integrating $rho$ over the first part of $[v-1,v]$.

Now (430) has a unique solution with $0<t_*<l^2$. Since $log U simt l$, (447)–(448) give $t_* simt l/log l$. This proves all assertions, including the bound at $l^2$. #fin

== An array with one undetermined entry

Set both parameters equal to $t_*$ but allow distinct $D_i$. Put $G_(i,r)(n)=G_i(n)ind_(r divides n)$ and
#eq(449)[$ b_i(r)=c_i(r)-p_I/H ind_(r=1). $]
Then $b_i(1)=0$.
#pagebreak()
*Corollary 41.* For each fixed $J>0$,
#eq(450)[#smallfrm[$ sum_(r,s in calD) abs([G_(1,r),G_(2,s)]-SS H b_1(r)b_2(s) - (T-SS p_I^2/H) ind_(r=s=1)) ll_J X L^(-J). $]]

*Proof.* The prime indicator contributes on a prescribed divisor only at the unit. Expand the product in (440) with these prime subtractions and use (439) at the two mixed positions. The absolute errors still have the sum specified in Lemma 40. #fin

Consequently either factor in (431) can be multiplied by
#eq(451)[$ 1+sum_(1<r<=X^0.01,r in calD,r divides n) a_r $]
with arbitrary bounded real coefficients, without changing the result beyond the stated errors. This assertion is for a modification on one side only. If two such changes are made, the extra main term is
#eq(452)[$ SS H (sum_(r>1) a_r b_1(r))(sum_(s>1) a'_s b_2(s)). $]
The correction need not be negligible even for prime labels. We now evaluate a case where it grows compared with the prime-pair scale.

= A band giving a negative contribution

Let $0<b<=1$ be fixed. Take the primes
#eq(453)[$ calP={p:y^(t_*)<p<=y^(t_*+b)}, quad
 N(n)=sum_(p in calP,p divides n) 1. $]
They are below $X^0.01$ eventually. The prime variable $p$ in (453) is close in logarithmic scale to $E/D$, which is the same in each of the two rows. Define
#eq(454)[$ B_b=exp(-2gamma_"E") integral_0^b K(v) dif v. $]
#pagebreak()
*Theorem 42.* Use either $G=G_i$ at $t_*$ and let $G^(ast)$ denote $G$ restricted to $N(n)>=1$. For either orientation,
#eq(455)[$ [G^(ast),P], [P,G^(ast)]=-(B_b+o(1)) U/t_* XX. $]
For the two arguments, put $G_i^0=G_i-G_i^(ast)$, $G_i^1=G_i^(ast)$. Then the four signed correlations obey
#eq(456)[#smallfrm[$ ([G_1^i,G_2^j])_(0<=i,j<=1) =
 B_b^2 U^2/t_*^2 XX mat(1,-1;-1,1)+o(U^2 XX/t_*^2) $]]
with an entrywise error $o(U^2 XX/t_*^2)$. More precisely the sum of all four entries is $T-SS p_I^2/H+E_J$ and each row or column indexed by one sums to $E_J$.

In particular each choice of sign in (456) occurs on a scale larger than $XX$ by a factor tending to infinity. This uses actual divisor labels and no unproved comparison on shifted primes. The signs at the four cells alone cannot give a lower bound for their total.

*Proof.* For $p$ in (453) write $w=log p/Y=t_*+v$, $0<v<=b$. Formula (437) gives exactly
#eq(457)[$ c_i(p)=(2 k(t_*)-k(v)-k(2t_*+v))/p. $]
In the divisor sums this comes from the change $S_D(p m)=S_D(m)-S_(D/p)(m)$ when $p$ does not divide $m$. In the product with $S_E(p m)$ the term $-S_D(m) S_(E/p)(m)$ uses two nearly equal cutoffs. Its contribution is the negative term $-k(v)/p$.
#pagebreak()
The prime number theorem and partial summation yield
#eq(458)[$ sum_(p in calP) K(log p/Y-t_*)/p
 = integral_0^b K(v) (dif v)/(t_*+v)+o(1/t_*). $]
The harmonic mass of the band is $log(1+b/t_*)+o(1/t_*)$. As $k(t_*)=p_I/H$ and $t_*=o(U)$, the other terms of (457) give a relative $o(1)$ after summation. Thus
#eq(459)[$ sum_(p in calP) c_i(p)=-(B_b+o(1))/(Y t_*). $]

We justify counting a multiple hit just once, also to high accuracy for the row and column sums. Let $calR$ consist of the nonunit squarefree products of at most $floor(l^2)$ primes from (453). All their sizes are $X^(o(1))$. Define
#eq(460)[$ d_i=sum_(r in calR) (-mu(r)) c_i(r). $]
Since $abs(c_i(r))<=4^omega(r) k(0)/r$, the terms with at least two primes cost $O(1/(Y t_*^2))$ by the exponential series. Thus (459) holds also for $d_i$ in place of its left side.

The truncated indicator of a hit is $sum_(r divides n,r in calR) -mu(r)$. Its pointwise error is at most the number of subsets of size $floor(l^2)+1$ of the hits. The unweighted sum of this bound saves arbitrary powers of $L$ by the factorial in (224) and the size bound on the product. The errors against the signed counts have the same property by Cauchy's inequality and divisor moments, since both the truncation and its remainder are bounded by divisor powers.

Applying (439) gives $[G_i^(ast),P]=SS p_I d_i+E_J$ and likewise in the other order. This proves (455).
#pagebreak()
By (450) the exact comparison of the four entries, up to $E_J$ in every entry, is
#eq(461)[#smallfrm[$ mat(T-SS p_I^2/H,0;0,0)+SS H d_1 d_2 mat(1,-1;-1,1). $]]
Here the double-hit term uses (452), and the two entries with a single hit are obtained by subtracting it from the row and column totals. In (461), $T ll XX$ by the linear sieve. The estimate of $d_i$ after (460) now proves (456). #fin

== Where the negative signs occur

For a real function $F$ let $F_+=max(F,0)$ and $F_-=max(-F,0)$. We have, at either sign of the shift and at each allowed base cutoff,
#eq(462)[$ [G_-,P], [G_+,P]>=(B_b-o(1)) U/t_* XX. $]
For the first use (455). For the second observe that the unrestricted $[G,P]$ is $SS p_I^2/H-T+E_J=O(XX)$ by (427). Both estimates also hold with the factors interchanged.

Whenever $G(n)<0$ the two nonzero integers $S_D(n)$ and $S_E(n)$ have opposite signs. Consequently
#eq(463)[$ abs(sum_(d divides n,D<d<=E)mu(d))>=2. $]
In particular there must be at least two divisors of the same Möbius sign in this short interval. A single divisor crossing does not suffice. The quotient of any two divisors there in decreasing order is at most
#eq(464)[$ E/D=exp((1+o(1)) l^5/(log l))=X^(o(1)). $]

The next bound shows that the main mass in (462) cannot come from a bounded number of prime factors. To quantify this statement we keep the square of each divisor sum and count small factors using an additional real parameter.
#pagebreak()
= The number of factors at a change of sign

Let
#eq(465)[#smallfrm[$ Z=exp(L/l^4), quad W=(log Z)/Y=L/l^8, quad
 j(n)=sum_(y<p<=Z,p divides n)1. $]]
Only this section and its applications use $W$ in this sense. Ordinary rough integers have about $l$ factors in this range in the first approximation. We show that on the large positive and negative contributions of the two nearby sums the number is instead close to $2l$.

Define the two nonnegative weights
#eq(466)[$ Q_+(n)=R(n)(S_D(n)+S_E(n))^2/4, quad
 Q_-(n)=R(n)(S_D(n)-S_E(n))^2/4. $]
The positive and negative parts of $A_(D,t)$ are bounded by $Q_+$ and $Q_-$ respectively. This follows from $A_(D,t)=Q_+-Q_-$. In particular the negative part is bounded by a square involving *only* the divisors in $(D,E]$.

*Theorem 43.* Use either $[F,P]$ or $[P,F]$ as a functional of $F$ and denote it by $B(F)$. For fixed $w>0$ and uniformly in (423),
#eq(467)[#smallfrm[$ B(w^j Q_-) /XX ll_w L^(2 w-1+o(1)), quad
 B(w^j Q_+) /XX ll_w L^(max(0,2 w-1)+o(1)). $]]
The bounds also hold for the ordinary sum divided by $H/L$. On pairs one may take the product of the two corresponding bounds. Precisely, put
#eq(468)[$ a_-(w)=2w-1, quad a_+(w)=max(0,2w-1). $]
With independent cutoffs and signs on the two sides,
#eq(469)[#smallfrm[$ [w_1^j Q_(1,s_1),w_2^j Q_(2,s_2)]/XX
 ll_(w_1,w_2) L^(a_(s_1)(w_1)+a_(s_2)(w_2)+o(1)). $]]
#pagebreak()
== An integral with a nonnegative density

Extend $rho$ to be zero on the negative half-line and use angular frequency
#eq(470)[$ hat(rho)(xi)=integral_0^infinity rho(u) exp(-i xi u) dif u. $]
By integrability and bounded variation, $abs(hat(rho)(xi)) ll 1/(1+abs(xi))$. Fourier inversion of the autocorrelation in (425) gives
#eq(471)[$ K(t)=1/(2pi) integral_RRb abs(hat(rho)(xi))^2 exp(i t xi) dif xi. $]
Both the integral and the autocorrelation are continuous.

Use the finite product
#eq(472)[#smallfrm[$ D_w(xi)=product_(y<p<=Z) (1+(w-1)/p abs(1-exp(i xi log p/Y))^2). $]]
Each factor is positive for all sufficiently large $X$. For $s=1,-1$, put
#eq(473)[#smallfrm[$ M_s(w,t)=exp(-2gamma_"E")/(2pi Y)
 integral_RRb abs(hat(rho)(xi))^2 (1+s cos(t xi))/2 D_w(xi) dif xi. $]]
The notation $1+s cos(t xi)$ means $1+cos(t xi)$ or $1-cos(t xi)$ according to the chosen sign. These integrals give the exact main terms up to arbitrary logarithmic accuracy.

*Lemma 44.* With the notation of (467),
#eq(474)[#smallfrm[$ B(w^j Q_s)=SS p_I M_s(w,t)+E_J, quad
 sum_n w^(j(n)) Q_s(n)=H M_s(w,t)+E_J. $]]
For the pairing in (469) the formula is
#eq(475)[#smallfrm[$ SS H M_(s_1)(w_1,t_1) M_(s_2)(w_2,t_2)+E_J. $]]
In these estimates the constants may depend on the fixed values of $w$.
#pagebreak()
*Proof.* Expand
#eq(476)[$ w^(j(n))= sum_(r divides n,r in calR) (w-1)^omega(r) $]
where $calR$ now denotes all squarefree products from $(y,Z]$, including the unit. We can first restrict to $r<=X^0.01$ in every sum. Indeed with $sigma=1/log Z$ the count of integers up to $X$ supporting a larger divisor in $calR$ is at most
#eq(477)[#smallfrm[$ X exp(-0.01l^4) product_(y<p<=Z)(1+p^sigma/p) ll X L^C exp(-0.01l^4). $]]
All weights in absolute value are bounded by fixed divisor powers. Cauchy's inequality and divisor moments apply, also when both arguments carry weights.

The errors of Lemma 40 may be multiplied by a fixed divisor power of the labels. To see this, at a single label $r$ the actual counts in absolute value are at most $O(X L^C/r)$ by summing the divisor weights on multiples of $r$, since $d_2(r m)<=d_2(r)d_2(m)$. On two labels we need only that the sum of the actual absolute counts multiplied by *any fixed* divisor powers is $O(X L^C)$, which follows by summing over divisors of the two inputs first. The same polynomial bound holds for the reference terms by (437). Cauchy's inequality with the absolute error as measure now proves the assertion using the unweighted error with increased saving.

Apply (437)–(440) to the two squares in (466) and to their cross term. At a single label the Fourier summand for the cross term uses
#eq(478)[#smallfrm[$ sum_(a,b divides r) mu(a)mu(b) exp(i xi log(a/b)/Y)
 = product_(p divides r) abs(1-exp(i xi log p/Y))^2. $]]
For the two squares the cutoff difference is zero. Taking real parts in (471) and combining with coefficients $1/4,1/4,s/2$ gives the trigonometric factor in (473).
#pagebreak()
Restore the larger labels in the main terms using (477) in reciprocal form with $4 abs(w-1)$ in the numerator of the Euler factors. The resulting product is precisely (472). With two endpoints the main terms separate, which proves (475). #fin

== Growth of the product

Fix $B>0$. Uniformly for $abs(xi)<=L^B$,
#eq(479)[#smallfrm[$ log D_w(xi)=2(w-1) integral_1^W (1-cos(xi u)) (dif u)/u+o(1). $]]
For the logarithm expansion the sum of the squared errors in the first-order arguments is $O_w(1/y)$. The replacement of the reciprocal prime sum uses the estimate on page 144 and partial summation, with total variation $O(1+L^B W)$. The factor $exp(-c_1 sqrt(Y))$ there absorbs every such loss.

Define
#eq(480)[$ M(xi)=min(W,max(1,W abs(xi))). $]
The integral in (479) is $log M(xi)+O(1)$. Indeed the part below $1/abs(xi)$ is bounded by the quadratic estimate at zero. On the remaining interval the cosine integral is bounded by integration by parts. This includes the case $xi=0$ by continuity. Consequently
#eq(481)[$ D_w(xi) asymp_w M(xi)^(2w-2). $]
For all larger frequencies use $D_w(xi) ll_w W^(4 abs(w-1))$ by the prime reciprocal sum. In (473) their total contribution before the prefactor is $O_w(W^(4 abs(w-1)) L^(-B))$. Choose $B$ sufficiently large in terms of $w$.

*Proof of Theorem 43.* The frequency range $abs(xi)>=1$ contributes $O_w(W^(2w-2))$ before the prefactor in (473). Below one, first use the bound one for the trigonometric factor of the plus sign.
#pagebreak()
We get an upper bound
#eq(482)[$ ll_w 1/W+W^(2w-2) integral_(1/W)^1 xi^(2w-2) dif xi $]
which is $O_w((1+log W)max(1/W,W^(2w-2)))$. For the minus sign the extra factor is at most $t^2 xi^2/4$. Thus the corresponding expression is bounded by
#eq(483)[$ ll_w t^2 (W^(-3)+W^(2w-2) integral_(1/W)^1 xi^(2w) dif xi). $]
The integral is bounded for every $w>0$. Since $t<=l^2$, (483) is $O_w((1+l^4)W^(2w-2))$ even when $w<1/2$.

Insert these estimates in (474)–(475). The normalization of a single endpoint introduces $L/Y=U$, and both $U$ and $W$ equal $L^(1+o(1))$. This proves (467) and (469). #fin

= Which factors carry the cancellation?

Put
#eq(484)[$ h(a)=a log(2 exp(1)/a)-1 quad (a>0). $]
For the negative part in (462) and any $0<a<2$,
#eq(485)[$ B(G_- ind_(j<=a l)) ll_a XX L^(h(a)+o(1)). $]
Indeed $G_-<=Q_-$ and the power test with $w=a/2$ contributes $w^(-a l)$. This gives $2w-1-a log w=h(a)$. For $a>2$ the same estimate holds for $j>=a l$ with either part $G_+$ or $G_-$, and for $1<=a<2$ it holds for the lower tail with either part.

The bound for the negative part at $a<1$ uses the vanishing of the minus kernel at frequency zero. Without it, (482) alone would not give a negative exponent in (485).
#pagebreak()
== From the selected factors to all factors

On the support of $R$ the difference between $Omega(n)$ and $j(n)$ counts primes above $Z$. We can remove integers having at least $delta l$ such factors at cost $E_J$ in all the actual sums, for any fixed $delta>0$. In fact the number of squarefree integers up to $X$ with at least $k=ceil(delta l)$ such factors is bounded by
#eq(486)[#smallfrm[$ X/k! (sum_(Z<p<=X)1/p)^k <=X exp(-delta l log l+o_delta(l log l)). $]]
The reciprocal sum is $4 log l+O(1)$. Divisor moments absorb the weights. Thus for any fixed $0<delta<1$ and at the tuned width, restricting both estimates (462) to
#eq(487)[$ abs(Omega(n)-2l)<delta l $]
preserves their lower bounds. Indeed $h$ has strict maximum one at two, and $U/t_*=L^(1+o(1))$.

*Corollary 45.* For either orientation and either choice of the positive or negative part the total weight in (462) outside (487) is a vanishing proportion of the total. In particular there are at least
#eq(488)[$ X/L^(1+(2+delta)log 4+o(1)) $]
distinct $n$ with (487) and $G(n)<0$ for which the indicated neighbor is prime. The same holds with the positive sign.

*Proof.* On (487) the weight is bounded by $4^((2+delta)l)$ by counting divisors. Use the lower bounds just proved and $U/t_* XX=X/L^(1+o(1))$. #fin

For (456) the leading signed contributions also persist if both ranks are restricted by (487). Use (469) on each of the two tails with weight one on the other side. Here $abs(G_i)<=Q_(i,+)+Q_(i,-)$, including at the prime where $G_i$ vanishes. Each error has order $O_delta(XX L^(2-c_delta))$ for some $c_delta>0$.
#pagebreak()
== Removing two tails at the scale of the target

A vanishing proportion of (462) could still be larger than a twin-prime main term. We give absolute error bounds. Define $G_-^o$ by keeping only the negative part at
#eq(489)[$ 0.3733l < Omega(n)<4.312l. $]
Then at either orientation,
#eq(490)[$ B(G_--G_-^o) ll XX L^(-0.0001). $]
Indeed $h(0.3733)<-0.000108$, $h(4.312)<-0.00071$. In fact the same error bounds the count of prime-neighbor inputs on the rough squarefree support in the lower tail for which $S_D!=S_E$, by integrality and (483). In the upper tail one may use $a=4.3119$ and (486) with $delta=0.0001$, since $h(4.3119)<-0.00063$. These inequalities can be checked by the series of page 97 with 80 terms and the geometric tail bound. For the lower tail use $j<=Omega(n)$ and (485).

On using (427) with (430) this gives
#eq(491)[#smallfrm[$ T=SS p_I^2/H - B(G_+) + B(G_-^o) + O(XX L^(-0.0001)). $]]
For example let $G_+^o$ denote the part with $Omega(n)<4.312l$. The same argument removes the upper tail of $G_+$. For any fixed $0<epsilon<0.0001$ it suffices to have
#eq(492)[#smallfrm[$ B(G_+^o)-B(G_-^o)<=SS p_I^2/H-XX L^(-epsilon) $]]
on unbounded scales for either orientation and any choice of the allowed cutoffs. No bounded-rank negative term occurs in (492) for large $X$. The bounded-rank *positive* terms are still present.

There is a distinction between (487) and (489). The first identifies the location of the large terms of both signs in relative mass. It cannot be used to discard both tails in the difference at the precision of (491).
#pagebreak()
= Sign reversal between neighboring ranges of factor counts

The bounds in Theorem 43 measure the sizes permitted for each sign. There is also a signed asymptotic at the center of the distribution. We count the factors in (465), keeping the upper cutoff $Z$ in that definition. Put
#eq(493)[$ M=2 log W, quad p_j=exp(-M) M^j/j! quad (j>=0), quad p_(-1)=0. $]
In this section take $t=t_*$. At either orientation define
#eq(494)[$ c_j=Y/(SS p_I) B(G ind_(j(n)=j)). $]
The index $j$ on the right is fixed. The factor $Y$ makes the natural size of a single second moment bounded. We shall use additive estimates for the coefficients, since some of them may be very small.

*Theorem 46.* Uniformly in $D$ and the orientation,
#eq(495)[#smallfrm[$ sum_(j>=0) abs(c_j-(p_j-p_(j-1))/t)=o(1/(t sqrt(M))). $]]
For every fixed $C>0$, uniformly on $abs(j-M)<=C sqrt(M)$, we have
#eq(496)[$ c_j= (1-j/M) p_j/t+o(1/(t M)). $]
In particular, if $(j-M)/sqrt(M)$ tends to a nonzero finite real number $a$, then
#eq(497)[$ t M c_j arrow.r -a exp(-a^2/2)/sqrt(2pi). $]
Thus on either side of the center with $abs(a)$ bounded away from zero the two signs are specified. The assertion is about the sum at a fixed factor count. It does not give the sign of each summand at that count.

The formula also shows how much cancellation is lost if a single sign is assigned to an entire factor count. We will compare the absolute sum in (495) with the contribution of the particular prime labels in (453).
#pagebreak()
== The generating function on the circle

Put $C_X(w)=sum_j c_j w^j$. The derivation of Lemma 44 applies to complex $w$ in every fixed disk with uniform absolute errors. Indeed the truncated divisor sums there have majorants with $abs(w-1)$ bounded, and the integral formulas follow by linearity. No positivity is required in that step. For $abs(w)=1$ we thus have
#eq(498)[#smallfrm[$ C_X(w)=exp(-2gamma_"E")/(2pi) integral_RRb abs(hat(rho)(xi))^2 cos(t xi) D_w(xi) dif xi +O(1/U). $]]
The subtraction of $P$ in (424) affects only $j=0$. Its size after normalization is $O(1/U)$ by the elementary upper estimate for twins. The trigonometric factor is the difference of those for the two squares in (473).

For $v>0$ define the cosine integral by
#eq(499)[$ C_i(v)=-integral_v^infinity cos(s) (dif s)/s. $]
This is $log v+O(1)$ for $0<v<=1$, and $O(1/v)$ for $v>=1$. The subscript here denotes the usual cosine integral. For $0<abs(xi)<=L^5$ the proof of (479) now gives
#eq(500)[#smallfrm[$ D_w(xi)=exp((w-1)(M+2 C_i(abs(xi))-2 C_i(W abs(xi)))) (1+O_J(L^(-J))). $]]
Use the logarithm given by its convergent series at one for each Euler factor. The error term follows since $Y=l^4$. For the omitted frequencies, the trivial bound $abs(D_w)<=1$ holds for $abs(w)=1$, because each factor is a convex combination of one and $w$. Thus their contribution in (498) is $O(L^(-5))$.
#pagebreak()
For $abs(w-1)<=1/20$ define
#eq(501)[#smallfrm[$ H_t(w)=exp(-2gamma_"E")/(2pi) integral_RRb abs(hat(rho)(xi))^2
 cos(t xi) exp(2(w-1)C_i(abs(xi))) dif xi. $]]
It is analytic in the interior by the bound $O(abs(xi)^(-1/10))$ at zero and integrability at infinity. On the part of the unit circle in this disk,
#eq(502)[$ C_X(w)=exp(M(w-1)) H_t(w)+O(W^(-1/3)). $]
To see this, remove $abs(xi)<W^(-1/2)$ on both sides first. The original integrand is bounded there and the new one costs $O(W^(-9/20))$ in the integral. For the remaining frequencies, $C_i(W abs(xi))=O(W^(-1/2))$ gives the required approximation by (500).

On the rest of the circle there is an absolute $c_2>0$ such that
#eq(503)[$ abs(C_X(w)) ll W^(-c_2). $]
In fact $1-Repart w=abs(1-w)^2/2>1/800$. The majorant for (500) is a constant times $M(xi)^(2 Repart w-2)$ with $M(xi)$ from (480), as opposed to the scalar $M$ of (493). Below $W^(-1/2)$ use boundedness again and elsewhere $M(xi)>=sqrt(W)$. This proves (503).

== The derivative controlling the sign

At $w=1$ equation (471) gives $H_t(1)=exp(-2gamma_"E") K(t)=Y p_I/H=O(1/U)$. Differentiating once,
#eq(504)[#smallfrm[$ H_t'(1)=-exp(-2gamma_"E") integral_1^infinity (K(t-s)+K(t+s)) (dif s)/s. $]]
#pagebreak()
For (504) truncate the integral $-integral_1^infinity cos(s xi) dif s/s$ at a finite endpoint and use the product of two cosines. The truncated integrals are bounded uniformly by $O(1+abs(log abs(xi)))$ below one in absolute frequency and $O(1)$ above one. Therefore the passage to the limit is justified by dominated convergence.

All absolute moments of $K$ are finite by (447). In addition,
#eq(505)[$ integral_RRb K(u) dif u=(integral_0^infinity rho(v) dif v)^2=exp(2gamma_"E"). $]
For the last equality use [1, (55)–(56)]. On $abs(s-t)<=t/2$, write $1/s=1/t+O(abs(s-t)/t^2)$. The two tails of the first kernel in (504) and the entire second kernel are negligible to every fixed inverse power of $t$. Hence
#eq(506)[$ H_t'(1)=-1/t+O(1/t^2). $]

We also need a bound for the second derivative:
#eq(507)[$ max_(abs(w-1)<=1/20) abs(H_t''(w)) ll t^(-4/5) quad (t>=2). $]
The integral for that derivative has the extra factor $4 C_i(abs(xi))^2$. By evenness take only positive frequencies. On $(0,1/t)$ the absolute integral is $O(t^(-9/10)(1+log t)^2)$. On $[1/t,1]$ integrate the cosine once by parts. The derivative of the remaining factor is
#eq(508)[$ ll xi^(-11/10)(1+abs(log xi))^2, $]
using $C_i'(xi)=cos(xi)/xi$ and boundedness of $hat(rho)$ and its derivative. This gives the same bound, including the boundary terms. Above one the amplitude and its derivative are integrable by the estimates on $C_i$ and $hat(rho)$, so that part is $O(1/t)$. This proves (507).
#pagebreak()
== Recovering the coefficients

On the small arc of (502) use the first two Taylor terms for $H_t$. By (507) the remaining integral in Fourier coefficient extraction is at most a constant times
#eq(509)[$ t^(-4/5) integral_(-pi)^pi theta^2 exp(-c_3 M theta^2) dif theta
 ll t^(-4/5) M^(-3/2) $]
with $c_3>0$. The two Taylor terms times $exp(M(w-1))$ can be integrated over the full circle since they decay by a fixed power of $W$ on the complementary arc. By (502)–(503), for some fixed $c_4>0$ and uniformly in $j$,
#eq(510)[#smallfrm[$ c_j=H_t(1)p_j+H_t'(1)(p_(j-1)-p_j)
 +O(t^(-4/5) M^(-3/2)+W^(-c_4)). $]]
Here $p_(j-1)=j p_j/M$ including at zero. Stirling's formula gives $p_j ll M^(-1/2)$, with
#eq(511)[$ sqrt(M) p_j arrow.r exp(-a^2/2)/sqrt(2pi) $]
when $(j-M)/sqrt(M) arrow.r a$. Since $t simt l/log l$ and $M simt 2 l$, we have $t^(1/5)=o(sqrt(M))$. This proves (496) and (497) by (506).

For (495) restrict first to
#eq(512)[$ abs(j-M)<=H_0, quad H_0=10 sqrt(M log M). $]
The accumulated error from (510) is $o(1/(t sqrt(M)))$. The same holds for the first Taylor term, and for the effect of replacing $H_t'(1)$ by $-1/t$, since $sum_j abs(p_j-p_(j-1))=2 max_j p_j$ by unimodality.
#pagebreak()
For the tails of (512), the proof of (482) with the trigonometric factor bounded by one gives the uniform bound
#eq(513)[$ sum_j abs(c_j) w^j ll exp(M(w-1)) quad (3/4<=w<=5/4). $]
Indeed $abs(G)<=Q_++Q_-$ and the integral of $xi^(2w-2)$ through one stays bounded on this range. Apply (513) with $w=1+H_0/M$ and $w=1-H_0/M$ for the two tails respectively. Each contributes at most
#eq(514)[$ ll exp(-(1+o(1)) H_0^2/(2M))=M^(-50+o(1)). $]
The same bounds up to a bounded factor hold for the shifted and unshifted Poisson probabilities by their exact generating functions. This proves (495). #fin

== The information lost in grouping

At the original scale Theorem 46 implies
#eq(515)[#smallfrm[$ sum_(j>=0) abs(B(G ind_(j(n)=j))) =
 (sqrt(2/pi)+o(1)) U/(t_* sqrt(M)) XX. $]]
Indeed $2 max p_j simt sqrt(2/(pi M))$ and $SS p_I/Y simt U XX$. On the other hand the sum of the absolute values of the individual terms in $B(G)$ is at least
#eq(516)[$ (2 B_b-o(1)) U/t_* XX $]
by (462). Thus even a choice of the sign separately at every value of $j(n)$ retains only a vanishing fraction of the available absolute mass.

The signed asymptotic describes the large terms to either side of the center. Its two main contributions have total zero since $sum_j(p_j-p_(j-1))=0$. Their asymptotics on the scale in (515) do not determine the sign on the smaller scale in (492).
#pagebreak()
= A separated pair of smooth cutoffs

The nearby sums exhibit a large cancellation. We next separate their ranges. This gives bounded absolute mass on the prime-pair scale, while permitting removal of every input with a factor below a fixed small power. The cost in the signed sum will be smaller than every fixed power of that small exponent.

Keep the notation of (421)–(422). Choose nonnegative smooth functions $f,g$ of integral one, compactly supported in the respective intervals
#eq(517)[$ (0.040,0.044), quad (0.170,0.175). $]
They remain fixed. For either function $h$ put
#eq(518)[$ F_h(n)=integral_RRb h(u) S_(X^u)(n) dif u. $]
For $0<a<0.001$ define
#eq(519)[#smallfrm[$ C_a(n)=ind_(n in I " squarefree composite", P^-(n)>X^a) F_f(n) F_g(n). $]]
Use $C_0$ for the version with cutoff $y$ in place of $X^a$. At every prime in $I$ the product of the two integrals is one.

For either version the product vanishes at each composite with a prime factor at least $X^0.830$. Indeed the complementary product is at most $X^0.170$ and the argument after (424) applies to the entire integral for $g$. In particular the weight vanishes on all the products (393). It also vanishes on every product $m q in I$ in (315) with $m>1$.

If $C_a(n)<0$, there must be at least two prime factors at most $X^0.175$. With none, the two integrals are one. With just one the partial divisor sum is either zero or one throughout the two ranges. In particular a negative input must have rank at least three, since the product of two such primes lies below the interval.
#pagebreak()
Put
#eq(520)[$ B_+(a)=sum_n (C_a(n) C_a(n+2))_+, quad
 B_-(a)=sum_n (C_a(n) C_a(n+2))_-, $]
where the negative part is a nonnegative magnitude. These two counts involve no primality requirement on a neighbor of one of the composites. For an explicit choice of the functions in (517) one may normalize the function $exp(-1/((u-b)(c-u)))$ on each interval $(b,c)$ and set it equal to zero elsewhere.

*Theorem 47.* Using the classical estimates only, for all sufficiently small fixed $a>0$ and then all sufficiently large $X$ one has
#eq(521)[#smallfrm[$ abs(B_+(a)-B_-(a)-T) <= XX exp(-(0.12 log(1/a))/a), $]]
#eq(522)[$ 1.45 XX<=min(B_+(a),B_-(a)), quad B_+(a)+B_-(a) ll_(f,g) XX. $]
In particular, for a comparison independent of the implicit constants, it suffices for arbitrarily small fixed $a$ and arbitrarily large scales at each such $a$ that
#eq(523)[$ (B_+(a)-B_-(a))/(B_+(a)+B_-(a)) >= a^(0.12/a). $]
The implication follows from (522) and (521). It would give a positive proportion on a subsequence for any sufficiently small successful fixed $a$.

There is also a version with no fixed lower exponent. For every fixed $J>0$,
#eq(524)[$ B_+(0)-B_-(0)=T+E_J. $]
In this setting it suffices to replace the right side of (523) by $L^(-J)$ for any one fixed $J>0$ on unbounded scales, since (522) holds at zero as well.

The proof uses cancellation in the signed quantity before estimating the absolute cost of a final set of labels. Bounding all inputs with a factor below $X^a$ absolutely at the outset gives a different error.
#pagebreak()
== The label range available after smoothing

Use squarefree labels $r,s$ rough through $y$ and at most $X^sigma$, with
#eq(525)[$ sigma=1/8. $]
For functions $h,k$ chosen from (517) and such a label, put
#eq(526)[$ A_(h k,r)(n)=R(n) ind_(r divides n) F_h(n)F_k(n). $]
Extend $rho$ by zero on the negative half-line. Set $U=L/Y$ and
#eq(527)[#smallfrm[$ B_(h,r)(s)=sum_(d divides r) mu(d) integral h(u) rho(U u-log d/Y-s) dif u. $]]
With $dif nu=delta_0+omega_B(s) dif s$ on the nonnegative half-line use
#eq(528)[$ c_(h k)(r)=V(y)/r integral B_(h,r)(s) B_(k,r)(s) dif nu(s). $]
Here $delta_0$ is the unit point mass at zero. The restriction to nonnegative $s$ and the atom are retained even when a divisor of $r$ exceeds one of the cutoffs.

*Lemma 48.* The assertions of (438)–(440) hold for (526) with coefficient (528), including arbitrary fixed divisor powers on the errors. In particular
#eq(529)[$ sum_(r<=X^sigma) abs(c_(f g)(r)) ll_J L^(-J) $]
over the allowed labels, for every $J>0$.

*Proof.* Use (441) and the common-divisor expansion on page 145. At fixed integration variables $u,v$ and fixed divisors $d,e$ of the label, the two remaining cutoffs are $X^u/d,X^v/e$. Their harmonic sums after removal of the common divisor give the two Dickman factors by (432). The logarithm of that common divisor divided by $Y$ is the variable $s$ of (527). If one remaining cutoff is below one, both the original sum and its approximation are zero.
#pagebreak()
Sum over the common divisor by (433) and partial summation. The Dickman factors with their possible jumps are uniformly of bounded variation. This yields (528) after integration against the smooth functions, including the main factor $V(y)$. All reciprocal errors have arbitrary logarithmic savings as on pages 145–148. Indeed the exponents in (443) are now bounded by
#eq(530)[$ sigma+2 dot 0.175+o(1)=0.475+o(1)<0.48. $]
Consequently the proofs using Bombieri–Vinogradov and the simultaneous rounding error still apply, including with the extra divisor powers as on page 156.

For (529), $B_(f,r)(s)=0$ when $s>0.044 U$. For $0<=s<=0.044 U$ every Dickman argument in the other function on the support of $g$ is at least
#eq(531)[$ (0.170-sigma-0.044) U=0.001 U. $]
This gives the required bound from the factorial decay of $rho$, even after summation of the reciprocal weights $d_2(r)^2/r$. #fin

== The exact location of the prime term

Set $A=A_(f g,1)$ and $C=C_0=A-P$. For a label use the notation $C_r'(n)=C(n)ind_(r divides n)$. Then
#eq(532)[#smallfrm[$ sum_(r,s) abs([C_r',C_s']-T ind_(r=s=1)) ll_J X L^(-J). $]]
Indeed the two prime subtractions are present only when the corresponding label equals one. Apply Lemma 48 to each other term, using (529). This proves (524) and also allows arbitrary bounded selections of the labels, separately or jointly.

The sum in (532) cannot yet be extended to the entire product of small factors. We need to control the cost of stopping inside its factorization. The diagonal coefficients $c_(h h)$ in (528) provide a nonnegative bound for this purpose.
#pagebreak()
== An estimate for the last divisor used

For $h=f,g$ define
#eq(533)[$ h_r(u)=sum_(d divides r) mu(d) h(u+log(d)/L). $]
Then
#eq(534)[$ B_(h,r)(s)=1/U integral_0^infinity h_r((s+v)/U) rho(v) dif v. $]
The definition on the right is also used for $s<0$. By Cauchy's inequality, (505) and integration over the real line,
#eq(535)[#smallfrm[$ integral_RRb abs(B_(h,r)(s))^2 dif s <= exp(2gamma_"E")/U norm(h_r)_2^2. $]]
At the atom use the supremum bound $exp(gamma_"E") norm(h_r)_infinity/U$ and $norm(h_r)_infinity^2<=norm(h_r)_2^2+norm(h_r')_2^2$, by integrating the derivative of the square. Hence
#eq(536)[#smallfrm[$ 0<= L c_(h h)(r) ll 1/r (norm(h_r)_2^2+norm(h_r')_2^2), $]]
since $omega_B<=1$ and $L V(y) ll U$.

Let $calL_a$ denote all squarefree labels composed of primes in $(y,X^a]$ and of size at most $X^sigma$, including one. We claim, uniformly at small $a$ and all sufficiently large $X$,
#eq(537)[#smallfrm[$ sum_(r in calL_a,r>X^(sigma-a)) L c_(h h)(r)
 ll_h exp(-((sigma-a)log(1/a))/a+C/a) $]]
for an absolute constant $C$. The proof exploits cancellation between the translates in (533) even when there are many prime factors of $r$.
#pagebreak()
Use angular frequency as in (470). By Plancherel the sum in (537) is bounded by a constant times
#eq(538)[#smallfrm[$ X^(-(sigma-a)tau) integral_RRb (1+xi^2) abs(hat(h)(xi))^2
 product_(y<p<=X^a) (1+p^(tau-1) abs(1-p^(i xi/L))^2) dif xi, $]]
where $tau=log(1/a)/(a L)$. Indeed the Fourier multiplier in (533) is the product over primes of $r$ of $1-p^(i xi/L)$. Insert the upper bound $(r/X^(sigma-a))^tau$ for one on the indicated range, then extend the product.

In the logarithm of the Euler product the extra cost from the factor $p^tau$ is at most
#eq(539)[$ 4 sum_(p<=X^a) (p^tau-1)/p ll 1/a. $]
For this use convexity on $0<=u<=1$ to obtain $(1/a)^u-1<=(1/a-1)u$, with $u=log p/(a L)$, and sum $(log p)/p$. For the remaining logarithm,
#eq(540)[$ sum_(p<=X^a) min(4,xi^2 (log p)^2/L^2)/p ll 1+log(2+abs(xi)). $]
Use the quadratic term up to $exp(L/(1+abs(xi)))$ and Mertens' theorem above it. When that threshold is below two, the bound by the full reciprocal sum suffices.

The product is thus bounded by $exp(C/a)$ times a fixed power of $2+abs(xi)$. Rapid decay of $hat(h)$ gives (537). The same proof without the size weight gives
#eq(541)[$ sum_(r in calL_a) L c_(h h)(r) ll_h 1. $]
#pagebreak()
== Inclusion and exclusion at a stopped product

Define
#eq(542)[$ D(n)=sum_(r in calL_a,r divides n) mu(r), quad
 B(n)=sum_(r in calL_a,r>X^(sigma-a),r divides n) 1. $]
For any $n$ with $R(n)=1$,
#eq(543)[$ abs(ind_(P^-(n)>X^a)-D(n))<=B(n). $]
We may assume $X^a>=y$. To see (543), list the prime divisors in $(y,X^a]$ in decreasing order. In the complete inclusion and exclusion first retain only the subsets of product at most $X^sigma$. Among larger subsets, group by their prefix through the first crossing. The sum over optional primes after that prefix vanishes unless the last included prime is the last prime of the entire list. In this case remove that last prime. The remaining product is a divisor counted by $B(n)$, and it determines the crossing subset uniquely. This proves the inequality.

Let $F=(A_(f f,1)+A_(g g,1))/2$. On composites $abs(C)<=F$ by the arithmetic-geometric mean inequality. On primes $C=0$. Use (543) at each argument. Since the exact indicator is bounded by one the error in the paired sum upon replacing both indicators by $D$ is bounded by
#eq(544)[$ [B F,F]+[F,B F]+[B F,B F]. $]
By (537), (541) and Lemma 48 the bound is
#eq(545)[$ ll_(f,g) XX exp(-((sigma-a)log(1/a))/a+C_1/a)+O_J(X L^(-J)) $]
for small enough $a$. The signed pairing after truncation $[D C,D C]$ equals $T+E_J$ by (532). The estimate (545) proves (521) on absorbing the constants at sufficiently small $a$ and then taking $X$ sufficiently large. The upper bound in (522) follows from $[F,F] ll_(f,g) XX$.
#pagebreak()
== Lower bounds for the two signs

Consider the set $R_0$ of squarefree inputs of $I$ rough through $X^c$ with $c=0.175$, and put $B_0=R_0-P$ in indicator notation. On $B_0$ both integrals in (518) equal one. Thus $B_+(a)>=[B_0,B_0]$ for every cutoff in use.

In units of $H/L$ the ordinary size of $B_0$ has limiting coefficient $m=omega_B(1/c)/c-1$. Here $omega_B(1/c)>0.56121$ by monotonicity of the lower linear sieve function, (26) and $1/c>5.5$.

On the translate, use level one half approached from below, first with source $B_0$ and then with prime source. For the former, split the finitely many ranks into prime slots and use the proof of (300). For the latter use Bombieri–Vinogradov. All factors of $B_0$ exceed the sifting limit. Removing square divisors above it has negligible cost. As on [1, p. 149],
#eq(546)[$ [B_0,B_0]=[B_0,R_0]-[R_0,P]+T $]
and consequently
#eq(547)[#smallfrm[$ ([B_0,B_0]-T)/XX >= m f(1/(2c))/c-F(1/(2c))/c-o(1). $]]
In this formula $f,F$ denote the two functions of (20). Since $1/(2c)=20/7$ the two coefficients are $4 log(13/7)$ and four. Hence the right side is greater than $1.46$ for sufficiently large $X$.

Subtract (521) from this lower bound for $B_+(a)$, retaining the positive $T$ in (546). This gives the lower estimate in (522) at both signs, also using (524) for $a=0$. #fin
#pagebreak()
== A moving version

The proof also permits $a=a(X)$ tending slowly to zero. Suppose that
#eq(548)[$ Y/L<=a, quad a=o((log l)/l). $]
Then (545) is $O_J(X L^(-J))$ for every fixed $J$. Indeed $log(1/a)/a$ divided by $l$ tends to infinity, and Lemma 48 is uniform over the labels. All remaining constants in the error bounds were independent of the particular selection from $calD$.

For example set $a=sqrt(log l)/l$. Then the difference of the positive and negative counts is $T+E_J$ for every $J$. Every argument of a surviving term has at most $l/sqrt(log l)$ factors, and the sums of each sign remain between positive constant multiples of $XX$. The sufficient test here is
#eq(549)[$ B_+(a)-B_-(a)>=X L^(-J_0) $]
on arbitrarily large scales with any fixed $J_0>2$. Thus the required gain can be smaller than the prime-pair reference by any fixed power of the logarithm.

For this example the retained ranks are strictly below the concentration range of (487). The two statements concern different weights. In (487) we took the absolute values at a fixed pair of nearby cutoffs. Here we have first averaged over separated cutoffs, including signs in the averages, and then removed the small factors. Neither conclusion describes the ordinary distribution of prime factors of the primes themselves.

For all these tests the scale of the error in the comparison is essential. The lower bounds for the two signs concern the real integers and use the true primes in the intermediate estimates. They do not give a positive lower bound for the difference of the signs.
#pagebreak()
#heading(numbering:none)[References and scope]

[1] Twin Prime Project, _Midpoint signs near a large prime factor_, Paper 24, pp. 141–149 and 182–188.

[2] J. Friedlander and H. Iwaniec, _Opera de Cribro_, AMS Colloquium Publications 57 (2010), Chapters 6 and 11.

[3] H. Iwaniec and E. Kowalski, _Analytic Number Theory_, AMS Colloquium Publications 53 (2004), prime number theorem, Siegel–Walfisz, large sieve and Bombieri–Vinogradov theorems.

[4] Twin Prime Project, _Least prime factors of two composites at distance two_, Paper 22, pp. 5–8 and 94–104.

[5] Twin Prime Project, _A semiprime excess criterion for twin primes_, Paper 5, pp. 51–54.

[6] Twin Prime Project, _Prime and semiprime neighbors of short gaps_, Paper 23, pp. 53–57.

[7] A. Pascadi, #refu("https://arxiv.org/pdf/2505.00653v2#page=20")[_On the exponents of distribution of primes and smooth numbers_], preprint, Definition 4.3 and Propositions 4.4 and 5.2.

[8] S. D. Hughes, #refu("https://arxiv.org/pdf/2612.15815#page=5")[_Two-point Chowla and multiplicative functions at shifted primes_], preprint, Theorem 12 and #refu("https://arxiv.org/pdf/2612.15815#page=40")[Theorem 36].

[9] T. Xylouris, #refu("https://arxiv.org/abs/0906.2749")[_On Linnik's constant_], for an admissible exponent below six in Linnik's least-prime theorem.

[10] Twin Prime Project, _Fourth moments, divisor sums and prime factors at distance two_, Paper 16, pp. 36–37, Theorem 7 and equations (115)–(122).
#pagebreak()
#heading(numbering:none)[Further references and scope]

[11] W. Hoeffding, #refu("https://doi.org/10.1080/01621459.1963.10500830")[_Probability inequalities for sums of bounded random variables_], Journal of the American Statistical Association 58 (1963), 13–30.

[12] K. Ford and J. Maynard, #refu("https://arxiv.org/abs/2407.14368")[_On the theory of prime producing sieves_], preprint. See their discussion of upper and lower bounds for sequences subject to Type I and Type II information.

[13] H. Ebadi, #refu("https://arxiv.org/pdf/2612.25640#page=5")[_On the Proof of the Twin Prime Conjecture_], preprint, Theorem D and Hypothesis 7.11. The fixed-shift conclusion in the preprint requires an additional signed estimate.

Theorem 10 uses ordinary product distribution. Theorem 11 adds [7] and the sieve mass from [4]. Neither upper bound rules out the score (97). Lemma 12 and Theorems 13–15, 17–19 and 29 use hypothesis (120). Lemma 16 uses classical estimates.

Theorems 21, 23 and 24 and Propositions 26 and 27 use the large sieve, prime distribution and concentration [3, 11]. Theorem 28 uses ordinary product distribution. Theorems 29 and 31 and Corollary 30 distinguish its support from that of the primes under (120).

Theorems 32, 34 and 36 do not require [8] or [13]. The last two use the factor identity from [4], related to [12]. The level in (352) concerns one class and (385) includes the modulus-three restriction. These estimates are not assertions about all reduced classes at that level.

Proposition 25 uses the midpoint estimates in [10]. Theorem 37 uses [8, Lemmas 22–23 and Theorem 28]. The set and the progression assertion in Theorem 38 use classical estimates. Its marked comparison (414) uses Theorem 37. In (420) the common choice of bands and (120) are additional inputs.

Theorems 39–47 and Lemma 48 use classical distribution estimates. The sign needed in (523) or (549) is an additional condition.

This research manuscript was prepared with OpenAI Codex for the Twin Prime Project. It has not been independently peer reviewed or formally verified.
