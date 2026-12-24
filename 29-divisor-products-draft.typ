#set document(title:"Divisor products beyond the square root and the variation at distance two", author:"Twin Prime Project", date:datetime(year:2026,month:12,day:26))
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
#box(width:100%)[Twin Prime Project    ·    Paper 29 #h(1fr) #counter(page).display()]])
#align(center)[#text(size:20pt,weight:"bold")[Divisor products beyond the square root#linebreak()and the variation at distance two]
#v(.6em)
#text(size:11.6pt,fill:rgb("#465970"))[Twin Prime Project #h(6pt) · #h(6pt) 26 December 2026]]
#v(.6em)
#block(inset:(x:11pt))[#text(size:11.4pt)[*Abstract.* We study divisor sums on integers two apart. Marking four or five prime factors improves a quadratic comparison at the midpoint. We then derive criteria for the infinitude of twin primes from signed composite counts and estimate the variation of these counts on short arithmetic progressions. For rational frequencies counted once each, we bound the relative error of the squared norm uniformly over coefficients supported on a sifted pair of linear forms. A corrected covariance of two composite weights has the same eventual sign as the twin count. For squarefree moduli we give a single-frequency identity and determine the sharp bounds on the associated quadratic form. The independent lower bound needed for infinitude remains open.]]

= The two measurements

Use an integer $X$ tending to infinity. Write
#eq(1)[$ I=(X,2X], quad L=log X, quad l=log L, quad
 Z=SS X/L^2, $]
#eq(2)[$ SS=2 product_(p>2) (1-1/(p-1)^2). $]
Let $P$ be the indicator of primes in $I$ and put
#eq(3)[#smallfrm[$ [f,g]=sum_(n,n+2 in I) f(n) g(n+2), quad
 m(f)=L/X sum_(n in I) f(n), quad T=[P,P]. $]]
Write $R$ for the indicator of integers in $I$ with no prime divisor through $X^(1/19)$ and $C=R-P$. For $f$ supported on composites consider
#eq(4)[$ B(f)=9.66773018 m(f)-[f,C]/Z, quad
 D(f)=[f,P]/Z-m(f). $]
Either orientation may be chosen throughout by reversing the arguments inside both brackets. The comparison of the two measurements uses the linear sieve. The first needs no prime neighbor.
#pagebreak()
== The source weight

Restrict sources to the squarefree composites of $I$ with least prime above $exp(sqrt(L))$ and at most $ceil(2l)$ prime factors. Use all ranks in that range. On this population let
#eq(5)[#smallfrm[$ F(n)=sum_(d divides n) mu(d) (1-2 (log d)/(log n))_+, quad
 G(n)=sum_(d divides n) mu(d)(1-(log d)/(gamma L))_+, quad gamma=0.026. $]]
Write $x_p=log p/L$ and use the parameters
#eq(6)[$ a=0.0371, quad b=0.285, quad t_0=0.5001, quad t_1=0.511. $]
For $j=4,5$ let $calD_j$ be the open region of strictly decreasing coordinates $x_1>...>x_j>a$ satisfying
#eq(7)[$ t_0<sum_(i=1)^j x_i<t_1, quad
 sum_(i<h) x_i + 2 x_h <0.570 quad (1<=h<=j). $]
In particular $x_1<b$. Put $M_j=integral_(calD_j) product_i (dt x_i)/x_i$. We shall use finite unions of disjoint half-open boxes inside $calD_j$. Choose them with disjoint coordinate intervals within each box and closure inside the region, with total respective masses
#eq(8)[$ m_4>0.01027, quad m_5>0.00581. $]
These are fixed choices before taking the limit. The existence of both is verified on page 9. One definite rule is to take all half-open cubes of the first dyadic mesh in each dimension meeting (8), using only cubes with closure in the region.

Let $N_j(n)$ count the divisors of $n$ formed by $j$ distinct primes with their ordered exponents in the chosen union. Put
#eq(9)[$ U_j=N_j G, quad H=F+0.022 U_4-0.015 U_5, quad
 g=max(-1,min(3,H)). $]
All source weights are zero outside the prescribed population.
#pagebreak()
== The result

*Theorem 1.* At either orientation, for all sufficiently large $X$,
#eq(10)[$ 2B(g)-m(g^2)>1.00054-2 T/Z. $]
Consequently a sufficient estimate at arbitrarily large scales is
#eq(11)[$ 2B(g)-m(g^2)<=1.00053. $]
It would give $T>0.000005 Z$ at those scales. The estimate in (11) is an open condition.

There is a second version. Put $N=ceil(L)$, $z_i=i/N$ for $-N<=i<=3N$ and $w_i=(1-N abs(g-z_i))_+$ on the source population, zero elsewhere. For nonempty weights put
#eq(12)[$ m_i=m(w_i), quad r_i=[w_i,C]/(Z m_i). $]
Then for all sufficiently large $X$,
#eq(13)[$ sum_i m_i(r_i-9.66773018)^2>1.00054-2T/Z. $]
Indeed the interpolation argument in [1, (658)] bounds the left side below by $2 B(g)-m(g^2)-L/(4N^2)$. The proof of (10) will leave fixed slack above the displayed constant.

The source of [1, Theorem 38] used the linear midpoint alone, with even ranks. In (9) the additional weights can also detect odd ranks. The two inequalities on signed scores therefore have different left sides. The point of using the marked products is that their shifted discrepancies are small while their scalar products with $F$ are nonzero.

We first present the integral argument for the source norm. Then we justify the prime comparison with the indicated support in (7). The size of the marked part exceeds the square root before the factors from $G$ are attached.
#pagebreak()
= An isometry for differences on factor lists

For $c>0$ use positive lists $x=(x_1,...,x_j)$ of total $c$, $j>=1$, with measure
#eq(14)[$ dt nu_c=sum_(j>=1) (dt x_1 ... dt x_(j-1))/(j! x_1 dots x_j). $]
The first rank has mass $1/c$. Write $x_S=sum_(i in S) x_i$ and $D_x f=sum_S (-1)^abs(S) f(x_S)$. For absolutely continuous functions on $[0,c]$ with square-integrable derivatives,
#eq(15)[$ integral D_x f D_x g dt nu_c=integral_0^c f'(u)g'(u) dt u. $]
Here the functions are real and the empty subset is included. The space on the left has infinite underlying measure, so the convergence requires justification.

*Proof.* Take first $f(u)=exp(-p u)$, $g(u)=exp(-q u)$ for $p,q>0$. The differences are products of nonnegative terms. Regard the left side as a function of $c$. Its Laplace transform at $s>0$ equals
#eq(16)[#smallfrm[$ exp(integral_0^infinity exp(-s v)(1-exp(-p v))(1-exp(-q v)) (dt v)/v)-1
 = (p q)/(s(s+p+q)). $]]
Indeed integrating over $c$ removes the sum restriction, and the resulting series starts at length one. The last expression is also the transform of the right side. Both functions are continuous on $c>0$. For the first, the $j$th term is bounded by
#eq(17)[$ (p q)^j c^(2j-1)/(j! (2j-1)!) $]
by the Dirichlet integral applied to the product of the coordinates. Thus equality holds everywhere by uniqueness of the Laplace transform.

Linearity now gives the assertion on finite combinations of exponentials. Their derivatives span a dense subspace in $L^2[0,c]$ by polynomial approximation in $exp(-u)$, which is bounded away from zero.
#pagebreak()
After adding constants we may match the value at zero. Convergence of the derivatives in $L^2$ then gives uniform convergence of the functions, hence pointwise convergence of each finite difference. The isometry already proved gives an $L^2(nu_c)$ limit agreeing with these differences by taking a subsequence. Polarization proves (15). #fin

== The marked integral

Write $nu=nu_1$ and set
#eq(18)[$ f(u)=(1-2u)_+, quad h(u)=(1-u/gamma)_+. $]
In the integrals $F(x)=D_x f$ except that it is set to zero on the prime atom. Put $U_j(x)=N_j(x) D_x h$ using the same rule as in (7)–(9) on subsets of coordinates. Then (15) gives
#eq(19)[$ integral F^2 dt nu=2-1=1. $]
This also follows from the sine transform in [1, (660)–(664)].

Fix one marked subset $y$ of length $j$, of total $t$ in $(t_0,t_1)$. Its complement $x$ has total $1-t>0$, so (15) applies to this complement. The difference of $h$ on the combined list equals $D_x h$ since all nonempty selected sums exceed $gamma$. On the combined list the other difference is $D_x f_y$ with
#eq(20)[$ f_y(u)=sum_(S subset.eq \{1,...,j\}) (-1)^abs(S) f(y_S+u). $]
For $0<u<gamma$ the complete selected sum is above the midpoint, whereas every proper subset satisfies $y_S+u<t_1-a+gamma<1/2$. Consequently
#eq(21)[$ f_y'(u)=-2 sum_(S " proper") (-1)^abs(S)=2(-1)^j. $]
Integration against $h'=-1/gamma$ on this interval gives $2(-1)^(j+1)$. Outside it $h'=0$.
#pagebreak()
Summing over distinguished subsets of $j$ factors splits the factorial in (14) into the factorials for the two lists. Ordering the marked coordinates removes the first factorial, so
#eq(22)[$ integral F U_4 dt nu=-2 m_4, quad integral F U_5 dt nu=2 m_5. $]
The integrals are absolutely convergent by (15), since the number of possible marked subsets is bounded at each input by a constant depending only on $a$.

= An upper estimate for repeated choices

In the product $U_j^2$ take an ordered pair of selected subsets of length $j$. They must share at least one coordinate because $2 t_0>1$. Their union has mass at most $2t_1-a<1$, leaving a positive complementary total $c$. Every coordinate of the union exceeds $gamma$. Thus the two copies of the difference of $h$ are identical, each formed on the complement alone. By (15) their integrated product over that complement is
#eq(23)[$ min(c,gamma)/gamma^2<=1/gamma. $]

Fix the first list. If the second differs by $i$ new entries, there are $binom(j,i)$ choices of entries to omit. We sum the replacements with measure $product_h (dt x_h)/x_h$ divided by $i!$, by the same splitting of factorials. For $i=0$ the relative cost is one. Put $r=t_1-t_0=0.0109$. The sum of the replacement coordinates lies in an interval of length $r$ prescribed by the retained coordinates.

For a single change of a coordinate $x$, the cost is at most
#eq(24)[$ f_0(max(x,c_0)), quad f_0(y)=log(y/(y-r)), quad c_0=a+r. $]
Indeed the replacement lies above $max(a,x-r)$, and the integral is largest if the allowed interval starts there. We sum this bound over the original list.
#pagebreak()
Raise entries below $c_0$ to $c_0$. Their sum is at least $t_0$ and we can decrease the entries within $[c_0,b]$ until the sum is exactly $t_0$. This does not decrease the bound since $f_0$ is decreasing. Convexity makes the largest possible sum occur with all but at most one entry at an endpoint. Move mass between any two interior entries until one reaches the boundary. For $j=4,5$ the resulting list has entries
#eq(25)[$ b, quad t_0-b-(j-2)c_0, quad c_0 " repeated " j-2 " times". $]

For $i>=2$ use the density $B_i(t)$ of the total of $i$ new coordinates from $[a,b]$, including the factor $1/i!$. Dropping the upper bound at $i=2$ gives
#eq(26)[$ B_2(t)<=1/t log((t-a)/a)<=0.28/a quad (t>=2a). $]
The first bound is the elementary convolution of two reciprocal functions. For the second use $log v<=0.28(v+1)$ for $v>=1$, checking the minimum of the difference at $v=25/7$. The density is zero below $2a$. With $H_0=log(b/a)$ we have
#eq(27)[$ norm(B_i)_infinity <= 2/(i!) H_0^(i-2) 0.28/a. $]
This follows by adjoining a coordinate, costing $H_0/i$ at the step to $i$.

Multiply by the width $r$ and by the number of possible omissions. Adding the diagonal and using (25) for the single replacements gives
#eq(28)[#smallfrm[$ integral U_j^2 dt nu <= (m_j/gamma) L_j, quad L_4=2.37, quad L_5=3.51. $]]
The bounds allowing unrestricted replacement coordinates can only increase the estimate. In particular we count a second valid subset even when it selects common factors in different ordered positions.
#pagebreak()
At a common input $U_4 U_5=N_4 N_5 (D_x h)^2>=0$. The signs in (9) make this a favorable term. With $b_4=0.022$, $b_5=0.015$ and $H$ given by the corresponding simplex functions,
#eq(29)[#smallfrm[$ integral H^2 dt nu <=
 1-sum_(j=4)^5 (4b_j-(b_j^2 L_j)/gamma) m_j <1-0.0006227. $]]
This uses (8), (19), (22) and (28). The sign of (22) comes from the full subset crossing the midpoint. If the entire selected list stayed below the midpoint by more than $gamma$, the derivative in (21) would be zero instead.

== Volume calculation

Here we give a lower sum in (7) before restricting to dyadic boxes. Scale every coordinate and the total by $100000$. Divide the total into intervals $[A,B]$ of length 109 starting at 50010 and ending at 51100. Write $d=57000-B$. Divide the smallest $j-2$ coordinates into cells of common width $w$, where $w=25$ at $j=4$ and $100$ at $j=5$. Let the lower endpoints be $z,y$ or $z,x,y$ in increasing order. Start at $z=3710$, with $z+w<=d$. Start each next lower endpoint at the preceding one plus $w$, on the same mesh. Require
#eq(30)[#smallfrm[$ y+w<=d+z quad (j=4), quad
 x+w<=d+z, quad y+w<=d+z+x quad (j=5). $]]
At length five we also impose $y<=14400$. If $s$ denotes the sum of the lower endpoints, the second largest coordinate is taken in $[L/2,U/2]$, where in this computation
#eq(31)[#smallfrm[$ L=2max(y+w,B-28500-s), quad
 U=min(2(d+s),A-s-(j-2)w). $]]
Discard cells where $U<=L$.
#pagebreak()
The largest coordinate is then determined by subtraction from the total. The inequalities ensure the ordering and the bounds in (7), except possibly on sets of measure zero. For instance at any position the prefix condition in (7) reads
#eq(32)[$ x_i<57000-"total"+sum_(h>i)x_h $]
in these scaled coordinates. This explains (30) and the first upper bound in (31). The change from the largest coordinate to the total has Jacobian one.

Use the upper endpoints in the denominators of the $j-2$ small coordinates. At the second largest coordinate $v$, use the upper bound $B-s-v$ on the largest one. The resulting factor $1/(v(B-s-v))$ is convex. Subdivide $[L/2,U/2]$ into $n$ equal intervals, taking $n=4$ at rank four and $n=2$ at rank five. Jensen's inequality on each interval gives the combined lower sum by using its midpoint. More explicitly, for $0<=i<n$ put $t_i=2n L+(2i+1)(U-L)$. The summand before rounding is
#eq(33)[#smallfrm[$ (109 w^(j-2)(U-L) 8n)/(t_i (4 n(B-s)-t_i) product_(v " small")(v+w)). $]]
In this last product $v$ runs over the small lower endpoints. The scaling by $100000$ cancels between volume and reciprocal density.

Rounding each summand down in units of $10^(-16)$ gives
#eq(34)[$ 102796050918470, quad 58180482935261 $]
in these units, from 271,578 and 674,642 retained cells respectively. Both inequalities in (8) are strict for the open regions. Interior dyadic approximations reach the required bounds by convergence of the integrals on regions with boundary of measure zero. This proves existence of the choices on page 2.
#pagebreak()
= An absolute bound for the signed source

The reference at the nineteenth root has a small fixed error per unit of ordinary mass. We therefore give an explicit upper bound
#eq(35)[$ integral abs(H) dt nu < 1000. $]
The linear midpoint costs less than 45 by [1, (660)]. For $U_j$ fix the selected list and let $c$ be the remaining mass as on page 5. On summing over the selected lists the density of their total $t$ is at most
#eq(36)[$ 1/t (log(b/a))^(j-1)/((j-1)!). $]
In fact insert $1=sum x_i/t$ on the unordered simplex and integrate out the coordinate whose denominator has been canceled. Dropping the remaining restrictions gives (36). Since $log(b/a)<2.05$, the density is at most 2.88 for $j=4$ and 1.48 for $j=5$.

On the remaining simplex rescale to total one. The measure contributes $1/c$ and the function becomes $D_x (u-v)_+/u$ with $u=gamma/c$, where $v$ is the argument of the function being differenced. Consequently we need to bound
#eq(37)[#smallfrm[$ integral_I integral abs(D_x f_u) dt nu (dt u)/u^2, quad
 f_u(v)=(u-v)_+, quad I=[gamma/(1-t_0),gamma/(1-t_1)]. $]]
Here $I$ designates only the integration interval. It has length below $0.035^2$, with $u^(-2)<370$ throughout.

We claim
#eq(38)[$ integral_I integral abs(D_x f_u) dt nu dt u < 1+750 dot 0.035. $]
To see this, take separately the unit atom, which contributes $integral_I u dt u$. At rank $j>=2$ the function $D_x f_u$ of $u$ vanishes outside $[0,1]$ since a complete difference of an affine function is zero.
#pagebreak()
Its second distributional derivative is a finite sum of signed point masses at the subset sums. Thus its Fourier transform with angular frequency $v$ is
#eq(39)[$ -1/v^2 product_(r=1)^j (1-exp(-i v x_r)), $]
where the $i$ in the exponential denotes the imaginary unit. In the formulas below the letter $j$ denotes the length of the remaining list.

At frequencies $abs(v)<=1$ bound each factor by $abs(v)x_i$. Fourier inversion followed by integration over the simplex gives total cost at most
#eq(40)[$ abs(I)/pi sum_(j>=2) 1/((j-1) j! (j-1)!). $]
Together with the unit atom this costs less than one.

On each dyadic block $U<=abs(v)<=2U$, $U>=1$, use Cauchy's inequality on $I$ followed by Plancherel on the line. To integrate the resulting norm over the simplex insert $1=sum x_i$ and take the last coordinate with multiplicity $j$. Its multiplier costs at most two. This leaves $m=j-1$ coordinates which may now range freely over $(0,1)$ for an upper bound. Take $w(y)=min(1,2U y)$ and set
#eq(41)[#smallfrm[$ A=integral_0^1 w(y) (dt y)/y, quad
 B(v)=integral_0^1 (abs(1-exp(-i v y))^2)/(w(y)) (dt y)/y. $]]
Cauchy's inequality on the other coordinates with weight $product w(x_i)$ gives the block estimate at length $j$
#eq(42)[$ (2sqrt(abs(I)))/(sqrt(pi) m!) (A^m integral_U^(2U) B(v)^m (dt v)/v^4)^(1/2). $]
Both signs of the frequency have been included.
#pagebreak()
We have $A=1+log(2U)$. For $B(v)$ first take weight one, split the integral at $1/abs(v)$, and bound the shorter part by $1/2$. In the longer part use
#eq(43)[$ abs(integral_1^V cos t (dt t)/t)<=2 quad (V>=1) $]
by integration by parts. The unweighted cost is thus at most $1/2+2 log(2U)+4$. The extra cost from $1/w$ on the short interval is bounded by one using $abs(v)<=2U$. Hence $B(v)<=2log U+8.4$ and
#eq(44)[$ sqrt(A B(v))<=sqrt(2) log U+4.18 $]
by the arithmetic-geometric mean inequality with the two factors scaled by $sqrt(2)$ and its reciprocal.

Sum (42) over $m>=1$ by the exponential series, then over the dyadic blocks by the geometric series. The total is at most
#eq(45)[$ 2 sqrt(abs(I)) sqrt(7/(24pi)) exp(4.18)/(1-2^(sqrt(2)-3/2))
 <750 sqrt(abs(I)). $]
This proves (38), and the absolute convergence also justifies the use of the separate blocks. Combining (36)–(38) gives
#eq(46)[#smallfrm[$ integral abs(H) dt nu<=45+
 (0.022 dot 2.88+0.015 dot 1.48)370(1+750 dot 0.035)<1000, $]]
as claimed.

The extra integration in (37) avoids any need for an estimate at a fixed value of the remaining mass. It is available because the marked exponents occupy boxes of positive volume. The argument also applies to either one of the two selected lengths separately.
#pagebreak()
= A prime opposite the marked products

We show at both orientations that
#eq(47)[$ D(U_j)=o(1) quad (j=4,5). $]
First drop all source restrictions. Define $G$ by (5) on all integers of the dyad and use $N_j G$ there. No prime source input can contribute since it cannot contain the marked product. Work on one of the fixed boxes in (8).

Write $q$ for the product of the marked primes and $d$ for a divisor in $G$. Every prime of $q$ exceeds $X^a>X^gamma$, so the variables are coprime. In the comparison with the shifted prime only odd $d$ occur. For each modulus $q d$ the corresponding coefficient is
#eq(48)[$ mu(d)(1-log d/(gamma L))_+. $]
Here membership of the marked primes in their slots is understood, and each allowed product has exactly one such representation. We claim that the sequence of these coefficients, set to zero elsewhere, is well-factorable at level $X^0.571$ in the sense of [2, Definition 1].

Take any two capacities at least one with product $X^0.571$. Insert the prime slots in decreasing order of exponent using their upper endpoints $x_i^+$ in the chosen box. Before placing the $i$th slot, the remaining capacities have product at least
#eq(49)[$ X^(0.571-sum_(h<i)x_h^+) > X^(2x_i^+). $]
Thus the slot fits in one of them. After placing all the primes, the remaining product exceeds $X^(0.571-t_1)>X^(2gamma)$, so the whole variable $d$ fits in one of the remaining capacities.

Take the coefficients in each group by multiplying the slot coefficients, with (48) in the group containing $d$. The intervals for the prime slots are disjoint, and the factor supported through $X^gamma$ can be recognized by its prime factors. Thus every grouped coefficient has modulus at most one. Their convolution is the same sequence for every split of the level.
#pagebreak()
Since $0.571<4/7$, the Bombieri–Friedlander–Iwaniec theorem [2, Theorem A] applies to the full signed sum at a fixed residue of two or minus two. Apply it separately at $X$ and $2X$. Removing the bounded number of endpoint discrepancies costs $X^(o(1))$ by the divisor bound. Consequently the unrestricted shifted sum, in units of $Z$, is
#eq(50)[#smallfrm[$ pi_I/Z sum_q 1/ph(q)
 sum_(d<=X^gamma,d " odd") mu(d)/ph(d) (1-log d/(gamma L))
 +o(1). $]]
Here we have summed over the finitely many disjoint boxes. The order of choices is important. First fix the boxes, then let $X$ grow.

In the ordinary mean count multiples of $q d$. The rounding cost is at most $X^(t_1+gamma+o(1))$ before normalization. The normalized main term is
#eq(51)[$ L sum_q 1/q sum_(d<=X^gamma) mu(d)/d (1-log d/(gamma L)). $]
In both equations the reciprocal sum over $q$ tends to $m_j$ by prime summation in the boxes. The correction from the totient is negligible since $q$ has at most five primes, each above $X^a$. The two inner sums have leading values $SS/(gamma L)$ and $1/(gamma L)$ respectively by [1, (167), (170)]. It follows that both (50) and (51) tend to $m_j/gamma$.

This computation concerns the whole sequence of coefficients in (48) after grouping. It makes no claim of a bound on the sum of the absolute individual progression errors at these moduli. It also uses neither the primality of the residual factor nor a distribution assumption about twins.
#pagebreak()
== Restoring the source restrictions

The number of selected products on any input is bounded by a fixed constant since the selected primes exceed $X^a$. We can therefore restore the restrictions using absolute estimates for $G$. We give the needed version of [1, pp. 44–51, 93] explicitly. With $r=1.05$,
#eq(52)[#smallfrm[$ m(r^(omega(n)) abs(G(n))) ll 1, quad
 [r^omega abs(G),P] ll Z. $]]
The reverse orientation holds as well. Without the rank weight the same estimates gain $eta^0.08$ if the argument of $G$ has a prime factor at most $X^eta$, for $0<eta<=1$. Constants may depend on the fixed $gamma$ in (5).

Indeed use the compact extension of $(1-t/gamma)_+$ agreeing with this function for $t>=0$. Its derivative has bounded variation as in [1, (141)]. The block and marked estimates [1, (142)–(149)] apply with a constant depending on $gamma$. For clarity, the crucial sum of the norms of a block of frequency $U$ on initial products $b$ weighted by $s^(omega(b))/b$ is bounded by
#eq(53)[#smallfrm[$ ll_epsilon U^(-3/2) min(U,L)^(s sqrt(2)) (1+U/L)^epsilon $]]
for $1<s<3/(2sqrt(2))$. With a marked factor on $b$ it gains $min(1,eta U)$. Only a fixed cutoff is used here.

At rank $j<=l^2$ take $z=X^(0.001/j)$ and let $b$ be the product of the distinct factors through $z$. From the $h$ larger primes retain the first $t=floor(h/200)$ with product $e$. Thus $b<=X^0.001$, $e<=X^0.0051$. The grouped function
#eq(54)[$ g_b(y)=sum_(d divides b)mu(d)(1-(y+log d/L)/gamma)_+ $]
is affine for $0<=y<=0.01$. This ensures the unit case of the sampling argument on the next page.
#pagebreak()
Group $G$ by squarefree divisors $v$ composed of primes above $z$ with $v<=X^gamma$. Cauchy's inequality gives the majorant $2^h sum_v abs(g_b(log v/L))^2$ for its square. The modulus $b e v/gcdop(e,v)$ is below $X^0.032$. Apply the upper sieve through $z$ with the primes of the modulus and two omitted. At one position this costs $O((1+j)^C X/L)$ divided by the modulus. With a translated prime it costs $O((1+j)^C X/L^2)$ divided by the modulus. The omitted local factors cost at most a polynomial in $j$ as in [1, (159)].

In the reciprocal sum over $v$ there are at most $2^t$ choices for the part dividing $e$. If this is the entire divisor, (54) and equivalence of norms on affine functions bound its square by a constant times the squared integral norm of the extended group. Otherwise mark a fresh prime in $v$ and apply [1, (160)–(162)]. The logarithm of the marked prime exceeds $0.001 L/l^2$ and the squared function has variation $O_gamma(4^j)$, so the prime number theorem error remains negligible. After Cauchy's inequality with the row count, the cost of the large factors at fixed rank, apart from a polynomial in $j$, is bounded by
#eq(55)[$ r^h 2^((h+t)/2) (C_0+log j)^t/(t!). $]
Take $s>r$ in (53) and sum over ranks as in [1, (165)], writing $r^h=(r/s)^h s^h$. The length 200 between successive increments of $t$ is fixed, so the exponential series costs only a polynomial in $j$. A marked prime outside $b$ forces $j>0.001/eta$. The geometric tail suffices for this case. Ranks above $l^2$ cost arbitrarily small logarithmic errors by divisor moments.

This proves (52). Repeated primes above $exp(sqrt(L))$ cost negligibly by square counting. The marked and rank bounds give (47) for the restricted sources.
#pagebreak()
= From the integral to the measured score

For $F,G$ on a fixed rank with all relative prime logarithms bounded away from zero, the ordinary limits follow by prime integration on the simplex. For $G$ and the box tests the arithmetic exponents use $log X$, whereas the simplex uses the logarithm of the input. These differ by $O(1)$ in the denominator, so the exponents differ by $O(1/L)$. The finite set of slot boundaries cuts out sets of measure zero in each simplex. To justify this also when a subset consists of the entire list, its sum would be one, outside the allowed region. We can discard arbitrarily narrow strips at the other boundaries and use uniform continuity on the remaining compact pieces.

Let $H(x)$ be the combined simplex score in (29). By (52), the bounded number of choices of marked divisors, and the corresponding estimates for $F$ in [1], we get for every continuous $f$ with $abs(f(t))<=C abs(t)$,
#eq(56)[$ m(f(H)) -> integral f(H(x)) dt nu. $]
Indeed first truncate to fixed ranks and exponents above a small fixed cutoff, then let the rank bound increase and the cutoff decrease. The estimates on the integer side are uniform, and on the simplex side the first absolute moment is finite by (46).

== The projection and clipping inequalities

On the two orientations separately, [1, (682)] and (47) give
#eq(57)[$ D(H)=1-T/Z+o(1). $]
We also have for $H_+=(H-3)_+$ and $H_-=(-1-H)_+$,
#eq(58)[$ D(H_+)<=3m(H_+)+o(1), quad D(H_-)>=-m(H_-). $]
The second inequality follows by nonnegativity of the prime indicator. For the first we verify the progression condition for the upper linear sieve. The same condition is needed for $g$.

The support requires $j<=ceil(2l)$ squarefree prime slots. Leave the largest prime free, keeping the ordered factorization of the other slots in the first variable.
#pagebreak()
For each fixed first variable the last prime ranges over an interval, which can be split into a bounded number of intervals where both marked counts are constant. In fact only a bounded number of primes exceed $X^a$ on an input, and the boxes and their endpoints are fixed. The two divisor profiles have a Lipschitz bound $O_gamma(2^j)$ in the last prime exponent between these boundaries. The positive and negative parts and the clipping preserve the bound up to a fixed constant.

The proof of [1, (240)] therefore applies through any level $X^(1/2-delta)$ with $delta>0$ fixed. The first variable and the last prime exceed $exp(sqrt(L))$, so the large-sieve error permits the logarithmic cost of the mesh in the last exponent. The small conductors use Siegel–Walfisz on this last prime before interval decomposition. The source coprimality correction is negligible by [1, (29)].

As in [1, (684)], sieve the translated prime through $X^(1/5)$ and take the limiting upper coefficient four. This proves (58). Since $H=g+H_+-H_-$, it follows that
#eq(59)[#smallfrm[$ 2D(g)-m(g^2)>=2-2T/Z-m(g^2+6H_++2H_-)+o(1). $]]
The function inside the mean grows at most linearly. Its limit in (56) has integrand
#eq(60)[$ g(x)^2+2g(x)(H(x)-g(x))=H(x)^2-(H(x)-g(x))^2. $]
In particular (29) gives
#eq(61)[$ 2D(g)-m(g^2)>=1.0006227-2T/Z+o(1). $]
This argument uses the second moment only on the simplex. A separate uniform second-moment convergence assertion for the integer weight is not needed.
#pagebreak()
== The fixed nineteenth root

For each orientation, apply the linear sieve on the translate of each nonnegative part of $g$, at sifting limit $X^(1/19)$ and level approaching the square root from below. The product comparison at the fixed residue two or minus two uses the estimates just verified. In the normalization of [1, (585)–(586), (688)] the endpoints differ from $10.66773018$ by less than $4 dot 10^(-8)$. It follows that
#eq(62)[$ abs(B(g)-D(g))<=4 dot 10^(-8) m(abs(g))+o(1). $]
By (35) and (56) the upper limit of the absolute mass is below 1000. The resulting lower constant after subtracting the error from (61) is at least
#eq(63)[$ 1.0006227-2 dot 10^3 dot 4 dot 10^(-8)=1.0005427. $]
This proves (10) and supplies the slack needed in (13). #fin

== What remains in the upper estimate

For the signed score the proof has used three different comparisons. The prime incidence is fixed by (57), the quadratic cost by (29), and the passage from a prime to a composite target by (62). Of these only the incidence of the unmodified midpoint contains the twin count. The marked products have altered the norm while retaining (57).

One cannot deduce (11) from the improvement in (29). In particular, a smaller norm at fixed incidence increases the necessary variation when the twin count is zero. The new lower bound rules out a range of possible assignments of rates to the marked lists. The upper estimate must use information about the placement of the actual neighbors. It is not supplied by the first-moment distribution theorem for the marked products.
#pagebreak()
= Arithmetic checks

The contributions from one, two and three replacement coordinates in the four-factor calculation, each summed over the omissions, are strictly below
#eq(64)[$ 0.651, quad 0.494, quad 0.224. $]
At length five the corresponding bounds through four replacements are
#eq(65)[$ 0.979, quad 0.823, quad 0.560, quad 0.143. $]
Including the diagonal gives the values in (28). For the logarithms of $x>=1$ in these computations, sum $2 sum_(j>=0) z^(2j+1)/(2j+1)$ through $j=59$ at $z=(x-1)/(x+1)$, adding $2 z^121/(121(1-z^2))$ for an upper bound. The same computation gives $H_0<2.05$ and $log(25/7)<1.28$ as required in (26).

With just the two lower masses in (8), the decrease on the right of (29) is bounded below by
#eq(66)[#smallfrm[$ (4 dot 0.022-2.37 dot 0.022^2/0.026)0.01027
 +(4 dot 0.015-3.51 dot 0.015^2/0.026)0.00581 $]]
which is greater than $0.0006227$. All checks of (33)–(34) used integer division downwards.
#pagebreak()
= A centered weight on both composites

We now use the same weight at both ends of the actual displacement. We shorten the last divisor in each marked sum so that the two simultaneous divisibility conditions can be evaluated together. No restriction on the number of prime factors, repeated factors or least prime is made in this section.

For $0<u<1$ write
#eq(67)[$ W_u(n)=sum_(d divides n) mu(d) (1-(log d)/(u L))_+, quad
 beta=1/2-l^2/L, quad delta=L^(-1/2). $]
Use the boxes of (8) and take
#eq(68)[$ lambda=0.0041, quad v_4=0.844 lambda, quad v_5=0.570 lambda. $]
Define
#eq(69)[$ Y=W_beta-P+(v_4 N_4-v_5 N_5)W_lambda, $]
#eq(70)[$ J=delta(W_delta-W_beta), quad c_X=m(Y)/m(J), quad A=Y-c_X J. $]
Here $Y$ and $J$ vanish on primes. The denominator tends to one. In particular $A$ can be formed using just composite inputs and $m(A)=0$ exactly.

*Theorem 2.* With the weights in (67)–(70),
#eq(71)[$ limsupd_(X->infinity) m(A^2) < 0.999902, quad
 [A,A]/Z=T/Z-1+o(1). $]
Consequently infinitely many twins follow if on an unbounded sequence of dyads we have
#eq(72)[$ sum_(n,n+2 in I) A(n) A(n+2) >= -SS/L sum_(n in I) A(n)^2. $]
Indeed it would give $T/Z>0.000098$ eventually on that sequence. Cauchy's inequality gives coefficient one, whereas (72) needs $SS/L$. The saving in the mean square gives a strict margin at the smaller coefficient.
#pagebreak()
== The ordinary second moment

We prove the convergence needed for the full integer weights. Put $R=X^u$ with $u=beta,lambda$ or $delta$. Then
#eq(73)[$ m(W_u)=(1+o(1))/u, quad m(W_u^2)=(1+o(1))/u. $]
The first formula follows by counting multiples and (170) of [1]. For the second, the rounding error in the normalized mean is $O(L R^2/X)=o(1)$. Expand the greatest common divisor as a sum of totients. The resulting main term is
#eq(74)[$ L/(log^2 R) sum_(k<=R) (mu(k)^2 ph(k))/k^2 S_k(R/k)^2, $]
#eq(75)[$ S_k(H)=sum_(d<=H, gcdop(d,k)=1) mu(d)/d log(H/d)
 =sum_(a<=H, a divides k^infinity) S_1(H/a)/a. $]
The last expression uses all $a$ whose prime factors divide $k$, including one. It follows by removing the local Möbius factors at primes dividing $k$. The function $S_1$ is bounded and tends to one. In particular $abs(S_k(H)) ll k/ph(k)$.

Write $w(k)=mu(k)^2/ph(k)$. We use
#eq(76)[$ sum_(k<=R) w(k)=log R+O(1), quad
 sum_(k<=R) w(k) sum_(p divides k) (log p)/(p-1) ll log(2R). $]
For the first estimate divide the Dirichlet series by $zeta(1+s)$. Its local quotient is $(1+p^(-s)/(p-1))(1-p^(-1-s))$, of value one at zero, and the coefficients of the quotient are absolutely summable with a small positive power weight. Convolution with the harmonic sum proves the assertion. For the second estimate extract $p$ from each squarefree $k$ and sum $(log p)/(p-1)^2$.
#pagebreak()
Fix $0<xi<1$. On $k<=R^(1-xi)$ truncate (75) at $a=R^(xi/2)$. The sum of the reciprocal weights over all eligible $a$ is $k/ph(k)$. After division by this sum the omitted tail is at most
#eq(77)[$ 2/(xi log R) sum_(p divides k) (log p)/(p-1), $]
by taking the mean of $log a$ under the product of geometric distributions. This also bounds the loss from truncating the full reciprocal sum. On the retained part $S_1(H/a)=1+o(1)$ uniformly at $H=R/k$. Hence the bounded quantities $ph(k)S_k(R/k)/k$ have squared values averaging to one with weights $w(k)$ on this range, by (76). The omitted $k$ have total weight $xi log R+O(1)$. Let $xi$ decrease to zero. This proves (73).

== Retaining all ranks

On the simplex put $W_u(x)=D_x (1-t/u)_+$ with $t$ the profile variable. Equation (15) gives
#eq(78)[$ integral W_u(x)^2 dt nu=1/u. $]
For $u=beta$ take $u=1/2$ in the limit. On a fixed finite set of ranks with coordinates above a fixed positive lower bound, prime integration gives convergence of the means of squares and products, including either count $N_j$ or any fixed product of these counts. One can use squarefree inputs here. The prime atom is included and the box boundaries have zero measure on every other rank.

Let the compact restrictions exhaust the lists. By (73) and (78) the upper limits of the omitted square masses tend to zero for both $W_beta$ and $W_lambda$. This reasoning includes all repeated prime factors on the omitted side. Each $N_j$ is uniformly bounded since at most $2/a$ factors can exceed $X^a$. Cauchy's inequality now gives convergence also for all the mixed terms in $m(Y^2)$. This avoids an estimate for a divisor square with support through $X^(2(t_1+lambda))$.
#pagebreak()
== Cost of centering

The limit in the preceding calculation is the integral of the square of
#eq(79)[$ Y(x)=F(x)+(v_4 N_4(x)-v_5 N_5(x)) W_lambda(x). $]
The marked derivatives on page 5 are unchanged for $lambda<=gamma$, and the proof of (28) uses $1/lambda$ in place of $1/gamma$. Thus
#eq(80)[$ lim_(X->infinity) m(Y^2) <=
 1-sum_(j=4)^5 (4v_j-v_j^2 L_j/lambda)m_j. $]
The terms subtracted are positive and their sum, even using only the two lower endpoints in (8), exceeds $0.0000982131$. The favorable mixed term between lengths four and five was discarded.

By (73),
#eq(81)[$ m(J)=1+o(1), quad m(J^2)<=2delta^2(m(W_delta^2)+m(W_beta^2))=o(1). $]
The calculation of (51) at $lambda$ gives
#eq(82)[$ m(Y)=1+(v_4 m_4-v_5 m_5)/lambda +o(1). $]
Therefore $c_X$ stays bounded. Cauchy's inequality gives $m(A^2)=m(Y^2)+o(1)$, proving the first assertion of (71).

Write $V=A+P$. The integer divisor expansion used below is
#eq(83)[#smallfrm[$ V=(1+c_X delta)W_beta-c_X delta W_delta
 +(v_4 N_4-v_5 N_5)W_lambda. $]]
It has prime value one. Both prime comparisons satisfy
#eq(84)[$ [V,P]/Z=1+o(1), quad [P,V]/Z=1+o(1). $]
Indeed the first two profiles use Bombieri–Vinogradov as in [1, (171)]. The marked profiles use (48)–(51) with the shorter last slot. In both cases their shifted means agree with their ordinary means up to $o(1)$ after the indicated scaling. The sum has mean $m(P)$ by construction.
#pagebreak()
== A simultaneous divisibility estimate

Put $kappa=t_1+lambda=0.5151$. For sequences $a_m,b_n$ on $m,n<=X^kappa$ bounded by fixed powers of the divisor function, let $N(m,n)$ count $u,u+2 in I$ with $m divides u$ and $n divides u+2$. For each fixed $B>0$ we have
#eq(85)[#smallfrm[$ sum_(m,n) a_m b_n (N(m,n)- X ind_(gcdop(m,n) divides 2)/lcm(m,n))
 ll_B X L^(-B). $]]
We include the powers in the proof because the choice (68) uses almost the entire range of this estimate.

Split according to the common divisor, necessarily one or two for a contributing pair. Divide the two moduli, the input and the shift by it. The new moduli are coprime, and the shift $h$ is one or two. Use $X'$ for the divided scale. Replacing the interval of starts by the full divided dyad affects only boundedly many endpoints, costing $X^(o(1))$ by divisor bounds.

Smooth the dyad indicator at relative width $L^(-K)$, with $K$ sufficiently large in terms of $B$ and the coefficient bounds. The scaled smooth function $w$ has compact support and derivatives of order $i$ bounded by $O_i(L^(i K))$. The endpoint error is acceptable by Cauchy's inequality and fixed divisor moments on the full dyad, including the translated input. The main term changes by $O(X L^(-K+O(1)))$ by reciprocal summation.

On dyadic boxes of divided moduli $m asymp M$, $n asymp N$, Poisson summation gives
#eq(86)[#smallfrm[$ X'/(m n) sum_(j in ZZ) hat(w)((j X')/(m n))
 ee(-j h overline(m)/n), quad ee(t)=exp(2 pi i t). $]]
Here $overline(m)$ is the inverse modulo $n$. The zero term gives the required smoothed main term.
#pagebreak()
Take $Q=M N$, $R=max(M,N)$. By repeated integration by parts, frequencies above $X^eps Q/X'$ in absolute value give arbitrary power savings for each fixed $eps>0$. This also holds when that threshold is below one, as one can first bound the Fourier transform by $O_D((L^K Q/(X' abs(j)))^D)$ and then sum. Treat each sign separately on $abs(j) asymp J$.

Partial summation separates the Fourier factor with cost $X^(3eps+o(1))$. Indeed each scaled derivative in a distinct one of the three variables costs at most $O(1+J X'/Q)$, with uniformly bounded derivatives of $hat(w)$ of fixed orders. The two reciprocal modulus sequences have product of Euclidean norms $ll Q^(-1/2) X^(o(1))$. The frequency sequence has norm $ll sqrt(J)$. Theorem 1 of Bettin and Chandee [4] therefore bounds the block, apart from $X^(O(eps)+o(1))$, by
#eq(87)[#smallfrm[$ X sqrt(J/Q) ((J Q)^(7/20) R^(1/4)+(J Q)^(3/8)(J R)^(1/8)). $]]
The extra factor $(1+abs(h)J/Q)^(1/2)$ is bounded. For $J ll X^eps Q/X$ the two terms are bounded up to the same losses by
#eq(88)[$ X^(3/20) Q^(7/10) R^(1/4), quad Q^(7/8) R^(1/8). $]
Their exponents are at most
#eq(89)[$ 3/20+33/20 kappa=0.999915, quad
 15/8 kappa=0.9658125. $]
These are strictly below one. Choosing $eps$ sufficiently small and summing the boxes proves (85). In particular this argument uses the trilinear result of [4] with the frequency average retained. The longer estimate discussed in [5, pp. 117–119] is unnecessary.
#pagebreak()
== Evaluating the main term

In (83) each summand is a sum over divisors of length at most $X^kappa$. The coefficient bound in (85) follows from the bounded coefficients in (83) and uniqueness within each marked box. We evaluate its simultaneous main term for two summands before combination.

Write $q,r$ for the two marked products, using one if unmarked. The remaining divisors $d,e$ carry the profiles with parameters $u,v$ from (67) or (68). Replacing the kernel
#eq(90)[$ (ind_(gcdop(q d,r e) divides 2))/lcm(q d,r e)
 quad "by" quad 1/(q r) (ind_(gcdop(d,e) divides 2))/lcm(d,e) $]
costs $o(L^(-2))$ after summation. Indeed both kernels are bounded by $2/(q r d e)$, and a discrepancy requires a prime above $X^a$ shared across the two sides and belonging to at least one marked product. Dropping the support restrictions except for the sizes, the two reciprocal sums with divisibility by $p$ each cost $O(L/p)$ and each other reciprocal sum costs $O(L)$. Summing over $p>X^a$ suffices.

For the residual kernel [1, (168)–(170)] gives the sum $SS/(u v L^2)+O_B(L^(-B))$ for every fixed $B$. To see uniformity, truncate the two indices of the absolutely convergent quotient series at $X^(u/2)$ and $X^(v/2)$ respectively. The tails save a power of $exp(sqrt(L))$ and both remaining logarithms are at least $sqrt(L)/2$. The proof with two lengths is then unchanged.

The reciprocal marked sums tend to $m_j$. Summing the products and using (82) yields
#eq(91)[#smallfrm[$ [V,V]/Z=
 ((1+c_X delta)/beta-c_X+(v_4 m_4-v_5 m_5)/lambda)^2+o(1)
 =1+o(1). $]]
Expand $[V-P,V-P]$ using (84) and (91). This gives the second assertion of (71). #fin
#pagebreak()
= How much can short divisor data recover?

On the measure space (14) at total one write $p_*=(1)$ and denote the indicator of this atom by $P$. For $0<theta<1$ put
#eq(92)[$ R_theta(x)=D_x (theta-t)_+, quad sigma(x)=(-1)^j $]
on lists of length $j$. Define $calV_theta$ as the closed linear span in $L^2(nu)$ of the following two types of functions.

First include $D_x f$ for Lipschitz $f$ zero on $[theta,1]$. Next fix any length $k>=1$ and select subsets $y$ of $k$ coordinates in a measurable region with all entries bounded away from zero and total $s<theta$. Include
#eq(93)[$ U(x)=sum_y D_(x minus y) f_y, $]
where the profiles are measurable in the marks, uniformly Lipschitz and vanish on $[theta-s,1]$. The number of choices is bounded, and (15) on the remainder followed by integration in the marks gives square integrability. Each summand uses at most $theta$ in selected and differenced coordinates together.

*Theorem 3.* The orthogonal projection of $P$ onto $calV_theta$ is $R_theta$. Every $V in calV_theta$ with $V(p_*)=1$ satisfies
#eq(94)[$ integral_(x != p_*) V^2 dt nu =
 (1-theta)/theta + norm(V-R_theta/theta)^2. $]
The unmarked ramp attains the minimum. The identity is for the whole indicated space. Arithmetic distribution is only available for particular members.

*Proof.* For an unmarked generator (15) gives
#eq(95)[$ langle R_theta,D_x f rangle=-integral_0^theta f'(u) dt u=f(0). $]
This equals the value at $p_*$. A marked generator has value zero there. Fix its selected list $y$, with sum $s$, and integrate on the remaining list of total $1-s$.
#pagebreak()
The profile of $R_theta$ on this remainder is
#eq(96)[$ r_y(u)=sum_(S subset.eq \{1,...,k\}) (-1)^abs(S) (theta-y_S-u)_+. $]
For $0<u<theta-s$ every term is affine and the derivative vanishes by the binomial theorem. Elsewhere $f_y'=0$ almost everywhere. Equation (15) now gives zero, which persists after integration over $y$. Hence $P-R_theta$ is orthogonal to the closed span, and $R_theta$ belongs to it. Since $norm(R_theta)^2=theta$, subtracting the unit atom in Pythagoras gives (94). #fin

There is also an exact expression for the missing part. Complementing subsets gives $sigma(x)D_x f=D_x f(1-t)$, where the right side uses the reflected profile. Since the difference of two opposite ramps is affine,
#eq(97)[$ R_theta-P=sigma R_(1-theta). $]
In particular the discrepancy on composites is a ramp of complementary length multiplied by the sign of the full list.

Suppose a square-integrable function $h$ on composites obeys
#eq(98)[$ integral_(x != p_*) h V dt nu=V(p_*) quad (V in calV_theta). $]
The least possible squared norm is $theta/(1-theta)$, attained uniquely by
#eq(99)[$ h_theta=(R_theta-theta P)/(1-theta). $]
Indeed (95) and its marked version give (98) for this function. The difference from every other solution is orthogonal to its restriction to composites. This is a signed optimization. At $theta=0.537$ and eight coordinates equal to $1/8$, $R_theta=35 theta-20=-1.205$. Thus $h_theta<-1$ on an open part of that simplex. A density $1+h$ cannot attain that minimum.

The functions $P+H$ in (9) and $P+Y$ in (79) belong respectively to $calV_(0.537)$ and $calV_(0.5151)$. Equation (94) explains why the marked products can improve the midpoint but cannot remove its whole composite cost.
#pagebreak()
= A test of the remaining inequality

For $Y$ in (69), equations (84)–(91) with $c_X$ replaced by zero give
#eq(100)[$ [Y,Y]/Z-m(Y)^2=T/Z-1+o(1). $]
In fact the three main terms before adding the twin count are $(1+m(Y))^2$ and two copies of $-(1+m(Y))$, up to vanishing errors. Thus (72) asks for a lower bound on a signed correlation after removal of the product of the ordinary means.

We examine what this subtraction leaves in a model on lists. Use the construction of [6, Theorem 17] with divisor exponent $0.6$. It gives
#eq(101)[$ K(x,y)=1-phi(x)phi(y), quad phi(p_*)=1, $]
where $abs(phi)$ is uniformly below one on composites and $phi$ vanishes if any entry is below $10^(-4)$. The density $K$ is symmetric, vanishes at the prime pair and is bounded below by a positive constant on all other pairs. The exact annihilation identity there is
#eq(102)[$ integral phi(x) sum_(S: x_S<=0.6) f(y_S) dt nu(x)=0 $]
where $y_S$ is the selected list. This holds for every bounded function of the list, including the empty list. The support of $phi$ has finite measure and bounded rank.

In particular $phi$ annihilates the unmarked and marked generators of $calV_(0.6)$. In (93) group the selected marks and the subset in the residual difference into their union. The coefficient depends only on this union and is uniformly bounded, since only boundedly many entries can be marks. By continuity this proves annihilation on the closed span. It follows that
#eq(103)[$ integral phi H dt nu=integral phi Y dt nu=-1. $]
Here $H$ and $Y$ denote the simplex versions from (9) and (79). The subtracted atom in each case has unit integral against $phi$.
#pagebreak()
For either choice $f=Y,H$, define the centered pair integral using $K-1$. In the model we get
#eq(104)[$ integral integral f(x)f(y)(K(x,y)-1) dt nu(x) dt nu(y)=-1. $]
At $f=Y$ this violates the proposed lower bound $-integral Y^2 dt nu$ by more than $0.000098$. Adding an unmarked centering term of the form (70) changes neither (103) nor (104). This example distinguishes the arithmetic input required in (72) from any improvement of the norm alone.

== The same model at the nineteenth root

Write $R$ for the lists with every entry above $1/19$, $C=R-P$ in indicator notation. We check the precision of (62) as well. The construction [6, (147)–(155)] permits the parameter $eps=10^(-12)$ here. Indeed $k=10$, $a_0=10^(-4)$ in that construction and
#eq(105)[$ (200 k^2)/((400k-1)!) < eps (a_0/16)^k. $]
This is the smallness required in its normalization. On $R$, of rank at most eighteen, the first product in [6, (152)] differs from one by at most eighteen times the left side of (105). The second term has magnitude at most $eps$ and the normalizing denominator lies in $[1,1+eps]$. Hence
#eq(106)[$ abs(phi+sigma)<=3 eps quad "on" R. $]
For the delay functions $B_0,D_0$ defined by [1, (584)] we have
#eq(107)[$ integral R dt nu=B_0(19), quad -integral sigma R dt nu=D_0(19). $]
For example, rescale all coordinates to sum $s$ with cutoff one. The two masses at the original scale are $s$ times the sums of convolution densities of $ind_(t>=1)/t$ with coefficients $1/j!$ and $(-1)^(j-1)/j!$. Distinguishing one coordinate gives initial value one on $[1,2]$ and derivatives $plus.minus$ the preceding values divided by $s-1$, as required.
#pagebreak()
The directed mesh of [1, p. 186] at the integer endpoint gives
#eq(108)[#smallfrm[$ 10.667730176<B_0(19)<10.667730200, quad
 0<=D_0(19)<0.000000008. $]]
Write $m_0(f)=integral f dt nu$ and $[f,q]_0=integral integral f(x)q(y)K(x,y) dt nu(x)dt nu(y)$. With $d=9.66773018$ the difference between the two measurements of (4) is
#eq(109)[#smallfrm[$ (d m_0(f)-[f,C]_0)-([f,P]_0-m_0(f))
 =(d+1-B_0(19))m_0(f)+m_0(f phi)m_0(R phi). $]]
Its absolute value is below $4 dot 10^(-8)m_0(abs(f))$ for nonzero integrable $f$ by (106)–(108). At the prime target the centered functional is $-m_0(f phi)$, so (103) gives one on $H$. Since $0<=K<=2$, the clipping argument (58)–(61) applies. The same model thus satisfies the lower bound (10) at zero twin mass and fails the proposed upper bound (11).

This calculation concerns a measure on pairs of factor lists. It imposes no equation between the two integers. In particular, replacing the genuine translation in (72) by an arbitrary positive pairing that passes all the short divisor comparisons loses information needed by both tests.
#pagebreak()
= A bound with a vanishing margin

The scale in (72) can be retained even when the desired saving decreases as any fixed inverse power of $L$. Use only unshifted data to choose the coefficient. Put
#eq(110)[$ E=W_(1/4)-W_beta-d_X J, quad
 d_X=(m(W_(1/4))-m(W_beta))/m(J), $]
#eq(111)[$ A_s=A+s E, quad abs(s)<=1, quad p_X=m(P). $]
Each $A_s$ vanishes on primes and has mean zero. The centering coefficients are bounded by (73). The prime count in $p_X$ can equally be taken as the length of $I$ minus the number of composites in it.

*Theorem 4.* For any fixed $b>0$ and all sufficiently large $X$ there is a choice of $s=s_X$ in (111), depending only on ordinary moments, with
#eq(112)[$ m(A_s^2)=p_X^2-L^(-b). $]
For this choice we have, for each fixed $D>0$,
#eq(113)[#smallfrm[$ [A_s,A_s]/Z + m(A_s^2)= T/Z-L^(-b)+O_D(L^(-D)). $]]
Consequently if (72) holds with $A_s$ on arbitrarily large dyads, then $T>Z/(2 L^b)$ eventually on those dyads. For example at $b=10$ the required excess over the zero-twin value is only $L^(-10)$ in units of $Z$.

*Proof.* The argument of (73)–(78) applies also at $1/4$. By (15), $m(E^2)$ tends to $4+2-2 dot 2=2$, since $m(J^2)$ tends to zero. Choose the sign of $s$ to agree with that of $m(A E)$, taking either sign at zero. As $abs(s)$ runs from zero to one the quadratic increases from a value below $0.999902$ to one at least $m(E^2)$. This proves existence and uniqueness on the chosen half interval.
#pagebreak()
== Precision of the simultaneous comparison

For $V_s=A_s+P$ the coefficient of $W_(1/4)$ is $s$ and the other unmarked coefficients are changed by bounded amounts. In the expansion write $a_i$ for each coefficient, $u_i$ for its profile length exponent, and $Q_i$ for the exact sum of $1/q$ over its allowed marks. Use $Q_i=1$ without marks. In particular define
#eq(114)[$ M=sum_i a_i Q_i/u_i. $]
Keep these finite reciprocal sums until the end. For each fixed $D>0$ we have, uniformly in $s$,
#eq(115)[$ m(V_s)=M+O_D(L^(-D))=p_X, $]
#eq(116)[#smallfrm[$ [V_s,P]/Z=p_X M+O_D(L^(-D)), quad
 [P,V_s]/Z=p_X M+O_D(L^(-D)), $]]
#eq(117)[$ [V_s,V_s]/Z=M^2+O_D(L^(-D)). $]
In (115) count multiples as in (51), using [1, (170)] with $log R>=sqrt(L)$, and then use the exact centering. For (116) the progression estimates allow arbitrary logarithmic savings. The correction in replacing $1/ph(q)$ by $1/q$ for the marked products costs $O(X^(-a))$ times a bounded reciprocal sum. Use [1, (167)] at each length and keep the actual number of primes in the dyad. In (117) use (85) with $B>D+2$ and the error bounds on page 27. The finite number of profiles and the bounded coefficients make the errors uniform. No distribution result with coefficients selected using a shifted pair count is needed.

Subtract the two mixed estimates from (117) and add $T/Z$. This gives
#eq(118)[$ [A_s,A_s]/Z=T/Z-p_X^2+O_D(L^(-D)) $]
throughout the interval. Substitution of (112) proves (113). #fin

The invariance in (118) also limits this procedure. Varying $s$ changes the ordinary mean square, while the shifted product is constant to every fixed logarithmic order. A proof using (72) must still control the sign at the specified value of $s$.
#pagebreak()
= Cancellation for unequal divisors

The test in (113), with existence of a fixed $b>0$, asks for a quantitative form of infinitude. In fact if $T/Z>=L^(-c)$ on a sequence tending to infinity then (113) is positive there eventually for any $b>c$. Conversely the sign in (113) implies $T/Z>=L^(-b-1)$ there eventually. Infinitude by itself specifies no such rate.

We turn to a sum in which the translation by two occurs inside the congruences. We use the analytic estimates of [7, §§3–5, 18] with their spectral inputs [8, Propositions 3.3, 3.4 and 3.7]. The change is in the selection of factors from the two moduli. It gives cancellation beyond the product exponent $8/7$ when their sizes differ.

Put $t_m=(log m)/L$, $z=exp(sqrt(L))$. Let $calR_X$ consist of the starts $n,n+2 in I$ for which $n(n+2)$ is squarefree and all its prime factors exceed $z$. For a smooth compactly supported function $f$ of two real variables write
#eq(119)[$ J_f(n)=sum_(k divides n, j divides n+2) mu(k)mu(j)f(t_k,t_j). $]
For coordinates $x,y$ set
#eq(120)[#smallfrm[$ A=max(abs(x-1/2),abs(y-1/2)), quad
 B=min(abs(x-1/2),abs(y-1/2)), quad D=3A+4B. $]]

*Theorem 5.* If $supp f$ lies in $D<1/2$, then for each $sigma,tau in \{-1,1\}$ and every fixed $M>0$,
#eq(121)[$ sum_(n in calR_X, mu(n)=sigma, mu(n+2)=tau) J_f(n)
 ll_(f,M) X L^(-M). $]
The region in [7, (247)] was $A+B<1/7$. Since $3A+4B<=7(A+B)/2$, that region is included. For example $(0.35,0.50)$ is now interior. On the diagonal $A=B$ the boundary is unchanged.
#pagebreak()
== Two estimates for the nonzero frequencies

Consider odd $n$ with $d divides n$, $e divides n+2$. Order the logarithmic sizes of the two divisors as $u>=v$, and put
#eq(122)[$ a=u+v-1, quad b=(1-a)/3. $]
We shall use the open range
#eq(123)[$ a>0.13, quad v>0.49, quad u>4a, quad v>3a. $]
Adding the last two inequalities gives $1+a>7a$, hence $a<1/6$. Also $u=1+a-v<0.51+a<0.68$.

In the convolution expansion [7, (72)] each side supplies a list of at most fifteen nonnegative exponents of total $u$ or $v$, up to vanishing errors. An entry exceeding $0.09$ by a fixed amount is a smooth variable. The two possible estimates for these lists are as follows.

*Selection.* If some subset of the combined lists has sum $w$ with
#eq(124)[$ a<w<b, quad 3u+v+w<3, $]
use [7, Lemma 7]. The selected factors of the two lists have combined scale $X^(w+o(1))$. The three inequalities of [7, (33)] are exactly (124), since the upper bound $w<b$ says $u+v+3w<2$. Empty selection on one side is permitted. The last inequality holds throughout $a<w<b$ by $u<0.68$, $u+v<7/6$ and $b<0.29$.

*Two smooth variables.* Choose smooth entries $p,q$ from the respective lists and set
#eq(125)[$ r=u-p, quad s=v-q, quad R=r+s, quad theta=7/32. $]
Use [7, (75)–(78)] if the two exponents on the next page are strictly negative.
#pagebreak()
These exponents are
#eq(126)[$ E_1=2a+s-2v, $]
#eq(127)[$ E_2=R-1+max(R,a)+theta (2v-2r-3s)_+. $]
Indeed the nonzero Poisson frequencies run up to exponent $a$ apart from an arbitrarily small loss. In [8, Proposition 3.7] the level variables have exponents $r,s$ and the smooth lengths have exponents $p,q$. The squared coefficient norm costs at most exponent $R+a$. The first term in the spectral bound then costs
#eq(128)[$ R+a+2p+a+r-2(u+v)=E_1 $]
after division by the square of the product of the two modulus lengths. In the other term use $q+s=v$, $max(q,p+r)=u$, and take the general sequence parameter equal to one. This gives (127).

== Selecting from the two lists

*Lemma 6.* Throughout (123) either (124) holds for a subset, or there are smooth entries satisfying (126)–(127) with both exponents negative. The strict savings can be taken uniform on any compact subset of (123).

*Proof.* Assume there is no subset of total in $(a,b)$. Thus every entry is small, of size at most $a$, or large, of size at least $b$. In any collection of small entries merge two groups whenever their total is at most $a$, until no further merge is possible. Any two surviving groups have total at least $b$, since their union is a subset of the original lists. If there are $m>=2$ groups with total $S$, summing all pair inequalities gives
#eq(129)[$ m b/2 <= S <= m a. $]
We use this for the small entries of each list separately. The absence of a subset in the gap also applies across lists, a fact needed when the larger list has two large entries.
#pagebreak()
The relevant size inequalities are
#eq(130)[$ v<2b, quad u<5b/2, quad u<3b-a. $]
For the first, if $a<1/7$ use $v<=(1+a)/2<2b$. Otherwise $u>4a$ gives $v<1-3a<=2b$. For the second, $u<0.51+a$ and $a<1/6$ give $u<5(1-a)/6$. The third follows from $v>3a$.

The smaller list has exactly one large entry $q$. Two would violate (130), and with none (129) leaves at most three groups, contradicting $v>3a$. Its remaining mass $s$ is at most $a$, since it is below $b$ and cannot be in the gap.

The larger list has one or two large entries. Indeed with none at most four groups remain by (129), contrary to $u>4a$. Take $p$ largest. We claim
#eq(131)[$ R<=u/2+a. $]
With one large entry the rest has mass below $3b/2$, so by (129) it is at most $2a<u/2$. With two, let $t$ be the total of the small entries on the larger side. Then $t<=u-2b<b-a$. Now $s+t<b$ and this cross-list subset must have $s+t<=a$. Since $p>=(u-t)/2$, we have $r+s<=(u+t)/2+s<=u/2+a$.

Consequently $E_1<=3a-2v<0$. In (127) replace $2v-2r-3s$ by $2v-2R$. The resulting upper bound is increasing in $R$ since $2theta<1$. At $R=u/2+a$ it gives
#eq(132)[$ E_2<=3a-v+theta (3v-1-3a)_+<0. $]
This last function decreases strictly in $v$ since $3theta<1$. At $v=3a$ its value is zero by $6a<1$. This proves both strict inequalities.
#pagebreak()
For uniformity pad the lists with zeros up to fifteen entries on each side. On the compact set of lists with totals in a given compact part of (123), each successful choice remains successful in a neighborhood, including the condition that chosen smooth entries exceed $0.09$. A finite subcover supplies a common positive margin. #fin

== Returning to the congruences

For clarity, the consequence of Lemma 6 is the following extension of [7, Lemma 8]. Let $F(n/X,t_d,t_e)$ be smooth with scaled derivatives of each fixed order bounded by powers of $L$, supported in a fixed compact part of (123) after ordering, and with first argument in a fixed compact interval of positive reals. Define
#eq(133)[#smallfrm[$ Z_(h,j)=sum_(n,n+2 in I, h divides n, j divides n+2, n " odd")
 sum_(d divides n,e divides n+2) mu(d)mu(e) F(n/X,t_d,t_e). $]]
Then for coprime odd squarefree $h,j$ and some fixed $kappa>0$, for every fixed $M,C>0$,
#eq(134)[$ sum_(h,j<=X^kappa) tau(h j)^C abs(Z_(h,j)) ll X L^(-M). $]
Here $tau$ is the divisor function. Only $h,j=X^(o(1))$ are needed for (121).

To verify the extension, separate the common factors of $d,h$ and $e,j$ as in [7, (70)–(71)]. The new Möbius variables have sizes between $X^0.4$ and $X^0.72$ for small enough $kappa$. For the zero frequency, hold the second variable fixed. The first is summed with weight $mu(m)/m$ and a coprimality condition with an integer of polynomial size. Apply the harmonic estimate [7, (85)] by partial summation. The remaining reciprocal factors include $1/(h j)$ and the reciprocal of the second variable, so fixed divisor powers cost only powers of $L$ as in [7, p. 25].
#pagebreak()
For the nonzero frequencies use the convolution identity with the cutoff $X^0.09$ on each Möbius variable, as in [7, (72)]. The other factors from $h,j$ and their divisors perturb exponents by $O(kappa)$. Restrictions of coprimality against these fixed integers on smooth variables can be removed by inclusion and exclusion. The loss in smooth length exponents is also $O(kappa)$. The smooth separation, orientation of the inverse phase and frequency truncation in [7, §4] now apply. By Lemma 6 each dyadic piece has a fixed power saving before these losses. Choose the truncation loss and $kappa$ small enough to absorb the changes and the number of auxiliary divisor choices, including the sum over $h,j$. The interval endpoints are treated by smoothing over $X L^(-J)$ with $J$ sufficiently large, using divisor moments as in [7, (87)]. This proves (134).

== The four sign classes

*Proof of Theorem 5.* Expand the two signs with
#eq(135)[$ (1+sigma mu(n))(1+tau mu(n+2))/4. $]
On the squarefree support $mu(n)mu(k)=mu(n/k)$ for $k divides n$. Thus each extra sign replaces the corresponding divisor by its complement. Each transformed pair of exponents differs by $O(1/L)$ from a pair obtained by reflecting either or both original coordinates about $1/2$. These reflections preserve $D$. The new profiles retain the allowed smooth dependence on $n/X$.

It suffices to check the available estimates at each limiting pair. If the smaller coordinate is strictly below $1/2$, apply the unbalanced convolution estimate of [7, §18.1, pp. 79–80]. Both coordinates stay in a compact subset of $(0,1)$. The smaller divisor, multiplied by an auxiliary factor $X^(o(1))$, stays below $X^(1/2-c)$ for some $c>0$ locally. This is the required modulus range there. That argument uses no bound on the product of the two divisors.
#pagebreak()
If both coordinates are at least $1/2$, write them as $u=1/2+A$ and $v=1/2+B$ after ordering. For $u+v<8/7$ use [7, Lemma 8] with a small fixed margin. Otherwise $a=A+B>=1/7$ and
#eq(136)[$ u-4a=1/2-3A-4B>0, quad
 v-3a=1/2-3A-2B>0. $]
This puts the pair in (123). These alternatives hold on neighborhoods, including at $v=1/2$. Use a smooth partition on the compact support.

For the two central estimates discard repeated prime factors on the rough set at cost $O_M(X L^(-M))$ by square counting and divisor moments. Expand the two roughness conditions by inclusion and exclusion through $ceil(l^2)$ distinct primes each. The auxiliary divisors are at most $exp(sqrt(L)ceil(l^2))=X^(o(1))$. The truncation error on each input $m$ is bounded by $2^(-ceil(l^2))3^(omega(m))$, where $omega$ counts distinct prime factors. Divisor moments absorb this error. Now apply (134) or [7, (69)]. Summing the four terms proves (121). #fin

== A smaller remaining sum

Take $0<delta<1/1000$ fixed. Use $ph$ from [7, (3)], equal to one up to $1/2+delta/2$ and zero from $1/2+delta$ onwards. Choose a smooth symmetric $C_delta$ valued in $[0,1]$ with
#eq(137)[#smallfrm[$ C_delta=0 quad (D<=1/2-2delta), quad
 C_delta=1 quad (D>=1/2-delta). $]]
Such a function is obtained by smoothing the indicator of $D>1/2-3delta/2$ with a symmetric nonnegative smooth kernel of integral one supported in the square of radius $delta/20$ about zero. The variation of $D$ across this displacement is at most $7delta/20$.
#pagebreak()
For $n in calR_X$ define
#eq(138)[#smallfrm[$ H_delta(n)=sum_(k divides n,j divides n+2) mu(k)mu(j) log k log j
 ph(t_k)ph(t_j) C_delta(t_k,t_j). $]]
Write $T_L=[P log,P log]$, using the logarithm at each input.

*Corollary 7.* For every fixed $M>0$,
#eq(139)[$ 2 sum_(n in calR_X, mu(n)=mu(n+2)) H_delta(n)
 =T_L+O_(delta,M)(X L^(-M)). $]
For each contributing pair put $x=min(t_k,t_j)$ and $y=max(t_k,t_j)$. Then
#eq(140)[$ y<1/2+delta, quad 3x+4y<3+10delta. $]

*Proof.* Start with [7, Theorem 14]. Its weight uses $Psi(x+y)$ in place of $C_delta$, with $Psi=1$ through $6/7+3delta$. If $x+y>=6/7+3delta$ and $0<=x<=y<=1/2+delta$, then $A+B<=1/7-delta$. Indeed for $x<=1/2$ the upper bound is $1-x-y+2delta$, and for $x>1/2$ it is $2delta$. Thus $D<=1/2-7delta/2$ and $C_delta=0$. Thus $Psi C_delta=C_delta$ throughout the physical support. The discarded profile contains $1-C_delta$, hence is compactly supported inside $D<1/2$ after inserting harmless compact cutoffs. Apply (121) to each equal-sign class with two extra powers of $L$ for the logarithms. The endpoint convention in [7] changes at most two terms of size $X^(o(1))$.

For a nonzero summand $D>1/2-2delta$. Neither $x>1/2$ nor $y>1/2$ with $1/2-x<y-1/2$ is possible, since then $D<=7delta$. Hence
#eq(141)[$ D=7/2-3x-4y+8(y-1/2)_+. $]
This proves (140). #fin
#pagebreak()
For example, at $y=0.49$ the previous limiting upper endpoint for $x$ was $6/7-0.49$, about $0.36714$. Equation (140) gives $(3-4 dot 0.49)/3$, about $0.34667$, as $delta$ tends to zero. Each estimate is applied at fixed $delta$. For the two larger complementary factors $d=n/k$ and $e=(n+2)/j$, one has $e j-d k=2$. Coprime odd $k,j$ select a progression of possible odd $d$ with step $2j$. Before the rank and prime restrictions its parameter interval has length comparable to
#eq(142)[$ X/(k j)>X^(-10delta/3) max(k,j)^(1/3). $]
This follows by writing $3x+4y=3(x+y)+y$. In particular the enlargement removes some of the shorter progressions when the two cofactors differ.

The remaining signed question is whether, for some fixed $delta$ and $M>0$, the sum without the factor two in (139) exceeds $X L^(-M)$ for arbitrarily large $X$. All its inputs are composite since the unit divisor has zero logarithm and an entire prime has exponent above the support. There is no automatic positivity. For example, take exponent lists near $(0.2,0.8)$ and $(0.25,0.25,0.25,0.25)$. In a sufficiently small neighborhood, depending on $delta$, the cutoffs retain all four singleton and six two-element choices on the second side opposite the first small factor. They give a signed logarithm of twice the second input's logarithm. The first small factor has negative sign. This calculation is on lists and makes no assertion about the number of actual pairs of that kind.

Theorem 5 allows different smooth corrections for the four sign choices inside $D<1/2$. That region excludes the example just described.
#pagebreak()
= The balanced boundary

We classify the exact obstruction to these two exponent estimates at $u=v=4/7$. This is a statement about the factor lengths after convolution expansion. The factors may be arbitrary integers within their slots.

Measure the exponents in units of $1/7$, drop entries of size zero and write $112$ for the list $(1,1,2)$, with analogous notation for the others. The order of entries and the order of the two lists are immaterial.

*Proposition 8.* At this point the pairs for which neither (124) nor the two strict inequalities (126)–(127) work are precisely
#eq(143)[#smallfrm[$ (1111,1111), quad (1111,112), quad (1111,22), quad (1111,13), $]]
#eq(144)[$ (112,112), quad (112,22), quad (22,22). $]
For every fixed neighborhood of these pairs after padding with zeros and ordering, all sufficiently close modulus exponents have a uniform power saving on the pieces outside that neighborhood. This assertion concerns nonzero frequencies.

*Proof.* Failure of selection excludes every subset sum strictly between one and two in the new units. In either list an entry of at least two is smooth. If all entries are at most one, the merging argument gives exactly four groups of size one. No group can split into two positive pieces, since any proper positive piece together with a different whole group has forbidden size. This gives $1111$.

With two large entries the list is $22$. With one such entry, the remaining mass is at most two, hence either two or at most one. At two the same merging argument forces $112$. In the last case the large entry is at least three and the remaining entries have total at most one.
#pagebreak()
If the two lists provide smooth entries of sizes $p',q'$ with $p'+q'>=5$ in these units, then $7R<=3$. Equation (126) is strictly negative since $7s<=4$. In (127) we obtain
#eq(145)[$ 7E_2<=3-7+3+theta (8-6)=-1+2theta<0, $]
using the same increasing upper bound as on page 38. Thus an entry at least three can remain only opposite $1111$. In that case any entry strictly between zero and one would combine with a unit from the other list to give a forbidden sum. The large entry cannot be four by (145), leaving $13$.

This gives the seven cases. Conversely, every subset sum in those cases is integral and the two largest entries have sum at most four. Thus $7R>=4$ for every admissible choice, giving $7E_2>=1$. This proves the exact classification.

For the uniform assertion suppose that a sequence of pieces outside the prescribed open neighborhood approaches the balanced pair of exponents with no common slack. Take a convergent subsequence of the two padded lists. At the limit either a selection is strictly inside the allowed interval, or the preceding proof provides smooth entries of size at least one in the new units with both spectral exponents strictly negative. In the second case those lengths exceed the cutoff $0.09$ by a fixed amount in the original units. Either choice persists with positive slack on the subsequence, a contradiction. #fin

== Scope of the classification

This reduces the investigation of a uniform enlargement near the balanced point to neighborhoods of (143)–(144) within this method. The auxiliary factors whose exponents tend to zero must still be retained in the analytic sums. Even a saving on all seven neighborhoods would concern the next enlargement of (121). The signed estimate following (142) involves a wider range of cofactors.
#pagebreak()
= Removing the pair $(1111,13)$

One of the seven cases has an additional feature. The side $13$ has a smooth factor of size $X^(3/7)$ and a free complementary factor of the same size. The other side supplies a modulus with a divisor near $X^(1/7)$. Completing both smooth variables makes that divisor useful in a second differencing argument.

*Theorem 9.* In the nonzero-frequency calculation of (134), the pieces in a sufficiently small fixed neighborhood of $(1111,13)$, in either orientation, save a fixed power of $X$. Here the lists are those of Proposition 8, including the zero entries. The estimate allows sufficiently small fixed powers for the auxiliary divisors, as in (134).

We first give the required exponential sum bound. Define
#eq(146)[#smallfrm[$ ee_m(t)=exp(2pi i t/m), quad
 S_m(h,t)=sum_(b " mod " m)^* ee_m(h b+t overline(b)), quad
 K_m(t)=m^(-1/2) S_m(1,t). $]]
The star restricts to units. All these sums are real by changing $b$ to $-b$. We use the Weil bound in the form
#eq(147)[$ abs(S_m(h,t))<=tau(m)sqrt(m) sqrt(gcdop(h,t,m)). $]
We also use [9, Corollary 3.3] at rank two with four affine maps. For a prime $p$, nonzero $c,d$ modulo $p$ with $c!=d$, and $w!=0$ modulo $p$, the Fourier coefficients without normalization of
#eq(148)[$ K_p(c n) K_p(d n) K_p(c(n+w)) K_p(d(n+w)) $]
are $O(sqrt(p))$ at every frequency. The four affine maps are distinct. The possible difference of conventions at zero changes at most two summands by $O(1)$. For a bad prime use the trivial bound $O(p)$. The differencing below is related to the method of [10, §4].
#pagebreak()
== Correlating two distinct multipliers

Write $Q=X^(1/7)$. We first work at the limiting exponents and allow errors $Q^(O(xi)+o(1))$ in estimates, with $xi>0$ sufficiently small. In this argument $O(xi)$ in an exponent has an absolute constant independent of $xi$. Suppose $m'=A B$ is odd and squarefree, with
#eq(149)[$ A=Q^(1+O(xi)), quad B=Q^(3+O(xi)), quad N=Q^(2+O(xi)). $]
Let $q$ range over positive integers up to $Q^(1+O(xi))$ coprime to $m'$, and take $c$ a fixed unit modulo $m'$. For distinct $q,q'$ define
#eq(150)[$ C(q,q')=sum_(1<=n<=N) K_(m')(c overline(q) n) K_(m')(c overline(q') n). $]
The same bound below holds with $n$ replaced by $-n$.

By the Chinese remainder theorem each summand factors as $U(n)V(n)$, periodic respectively modulo $A,B$. For example the two slopes in the factor at $B$ are $c overline(A)^2 overline(q)$ and $c overline(A)^2 overline(q')$ modulo $B$. Both functions are bounded by $Q^(o(1))$ by (147).

Take $H=floor(Q^(1/2))$. Translate the entire summand, including the interval indicator, through the shifts $A i$, $1<=i<=H$, and average. The factor $U$ stays fixed. Since $A H<N$ for large $Q$, Cauchy's inequality in the new variable and expansion of the square give
#eq(151)[#smallfrm[$ abs(C(q,q'))^2 ll Q^(o(1)) (N^2/H +
 N/H sum_(h=1)^H abs(sum_(n in I_h) V(n)V(n+A h))). $]]
Here $I_h$ is the intersection of the interval with its translate by $-A h$. For each difference $h$ the starting shift disappears on translating the summation variable.
#pagebreak()
The inner sum in (151) is bounded by
#eq(152)[$ Q^(o(1)) sqrt(B) sqrt(gcdop(B,h(q-q'))). $]
Indeed at a prime dividing $B$ the two slopes coincide only if $q=q'$ modulo that prime, and the shift vanishes only if the prime divides $h$. Use (148) at all other primes. By the Chinese remainder theorem the complete Fourier sums obey (152), with a factor bounded by a fixed constant to the number of prime divisors of $B$. Completing the interval costs $O(log(2B))$ since $N<B$. All these factors are absorbed in $Q^(o(1))$.

We use
#eq(153)[$ sum_(h<=H) sqrt(gcdop(B,h))<=H sum_(d divides B) 1/sqrt(d). $]
This follows by summing over divisors of the greatest common divisor. The same argument bounds the sum over nonzero differences $q-q'$, using at most $Q^(1+O(xi))$ representations of each difference. Hence (151) gives
#eq(154)[$ abs(C(q,q')) ll Q^(7/4+O(xi)+o(1)) gcdop(B,q-q')^(1/4) $]
off the diagonal. On the diagonal use $N Q^(o(1))$.

For coefficients of size $Q^(o(1))$, Cauchy's inequality in $n$ now gives
#eq(155)[#smallfrm[$ abs(sum_(n<=N) beta_n sum_q alpha_q K_(m')(c overline(q) n))
 ll Q^(23/8+O(xi)+o(1)). $]]
In fact the square is bounded by $N Q^(o(1))$ times the sum of absolute correlations. The diagonal costs $Q^(3+O(xi)+o(1))$ before this multiplication, the other pairs at most $Q^(2+7/4+O(xi)+o(1))$. The saving in (155) relative to the exponent three is $1/8$. No uniform smallness for each individual pair of multipliers is required.
#pagebreak()
== Completing the two smooth variables

We spell out how (155) enters the original count. For the moment let the exponent errors in the slot lengths tend to zero, in units of $log Q$. After imposing fixed auxiliary divisors as on page 40, write $m$ for the modulus on the $1111$ side, and $q b$ for the modulus on the $13$ side with $b$ the smooth variable. Write $k$ for the complementary multiplier of $q b$. Their lengths are
#eq(156)[$ m=Q^(4+o(1)), quad q=Q^(1+o(1)), quad b,k=Q^(3+o(1)). $]
The possible $m$ have a factor $a=Q^(1+o(1))$ from a single slot. The products $q$ and $m$ have divisor-bounded multiplicities. Smoothness in $k$ follows from the smoothed physical interval. For a fixed $m$ the constraint is
#eq(157)[$ q b k equiv Delta "mod" m, quad gcdop(q,m)=1 $]
with $Delta=2$ or $-2$. Use odd $m,q$ and enforce odd $b,k$ by subtraction of the even variables. After division by two in either variable the new right side is still a unit modulo $m$. A prescribed coprimality condition on $b$ is removed by inclusion and exclusion, absorbing the fixed multiple into $q$. These operations change the lengths by $Q^(o(1))$ here.

Poisson summation in $k$ first gives exactly the zero frequency of the progression count used in (134). This holds before the sum over $b$, with its coprimality condition in force. Keep only the nonzero frequencies $h$ in $k$ and complete $b$ as well. If $D_1,D_2$ denote the two smooth lengths and $W$ the weight on their scaled variables, the remaining expression at fixed $m,q$ is
#eq(158)[#smallfrm[$ (D_1 D_2)/m^2 sum_(h != 0,t in ZZ)
 hat(W)((t D_1)/m,(h D_2)/m) S_m(t,h Delta overline(q)). $]]
The convention for $Delta$ in (158) includes the divisions at two. The transform uses the negative sign in both coordinates.
#pagebreak()
Fix a small $xi>0$. Truncate both frequencies at $Q^(1+xi^2)$ in absolute value with arbitrary power savings by smoothness. For fixed $m$ separate $q,h,t$ by partial summation or Fourier expansion on scaled boxes. This costs $Q^(O(xi^2)+o(1))$ and produces separate coefficients of modulus at most one up to divisor weights. Indeed the ratios of the scaled transform arguments to their natural unit scale are at most $Q^(xi^2+o(1))$, and one mixed derivative in each of the three variables suffices for partial summation. All physical weights have logarithmically bounded scaled derivatives. The factors inside the product $q$ can be separated first as in [7, §4].

The prefactor in (158) times $sqrt(m)$ is $Q^(o(1))$. We therefore estimate the sum of the normalized Kloosterman sums. For $t=0$ the Ramanujan sum is bounded by $gcdop(h,m)$, whose sum over the retained nonzero $h$ is at most $Q^(1+xi^2) tau(m)$ per sign. This contributes $Q^(O(xi^2)+o(1))$ per modulus after normalization and summation over $q$.

For the remaining frequencies the trivial bound per modulus by (147) is $Q^(3+2xi^2+o(1))$. Indeed
#eq(159)[$ sum_(1<=h,t<=Y) sqrt(gcdop(h,t,m))
 <=Y^2 sum_(g divides m) g^(-3/2). $]
We may take $Y=Q^(1+xi^2)$. The use of $xi^2$ here leaves room for discarding exceptional divisors above $Q^xi$.
#pagebreak()
== Repeated primes and common frequencies

Let $l$ be the product of the full prime powers in $m$ of exponent at least two, and write $m=l m'$ with $m'$ squarefree. The number of moduli with $l>Q^xi$ is
#eq(160)[$ ll Q^(4-xi/2+o(1)). $]
Indeed each squarefull number is a square times a cube, and there are $O(sqrt(Y))$ such numbers through $Y$ by summing over the cube. Sum their reciprocals above $Q^xi$ dyadically and count multiples. With (159) this gives a power saving for these moduli.

Fix a remaining modulus. For $h,t!=0$ put $g=gcdop(h,t,m')$. Terms with $g>Q^xi$ are negligible with a power saving by the tail in (159), grouping by the exact $g$ and allowing a factor $sqrt(l)$ from (147). The bound per modulus including $q$ is
#eq(161)[$ Q^(3+O(xi^2)+o(1)) Q^(xi/2) Q^(-3xi/2). $]
For $g<=Q^xi$ fix $g$ and the residues of $q,h,t$ modulo $l$. The factor of the normalized sum from $l$ is constant on these classes up to the fixed modulus data, and bounded by $Q^(xi/2+o(1))$. The factor from $g$ has absolute value at most $sqrt(g)$ since both arguments vanish there.

Write $m''=m' / g$. On this odd squarefree modulus the two arguments never vanish simultaneously at a prime. At each prime a change of variable, interchanging the two arguments if necessary, therefore reduces the local sum to one with first argument one. Combining the local factors gives
#eq(162)[$ K_(m'')(c overline(q) h t), quad
 c equiv Delta overline(l g)^2 "mod" m''. $]
Here $g,l$ are units modulo $m''$. The condition specifying $g$ depends only on $h,t$ once $m$ is fixed.
#pagebreak()
Take $A=gcdop(a,m'')$ with $a$ from (156) and $B=m''/A$. The product lost from $a$ divides $l g$, so (149) holds. The two moduli are coprime. Group $h,t$ by the signed product $h t$. The coefficient of each product costs at most a divisor factor and is independent of $q$ after separation. For the negative products change the sign of $c$. We can now apply (155), with length at most $Q^(2+2xi^2)$, padding the sequence with zeros if necessary.

There are at most $Q^(3xi+o(1))$ choices of the three residues and $g$, since $g$ divides $m'$. Restoring the local factors, the cost summed over $m$ is at most
#eq(163)[$ Q^(4+23/8+O(xi)+o(1)) $]
in the main range. The exponent before losses in this range is $55/8<7$. First choose $xi$ sufficiently small for this bound and the savings in (160)–(161), then let $Q$ grow. This proves a power saving relative to $Q^7=X$.

All strict estimates persist for sufficiently small fixed perturbations of the exponents in (156). Indeed for fixed $xi$ the frequency truncation has slack $xi^2$ and the remaining comparisons use finitely many fixed powers of the lengths. The auxiliary divisors, their inclusion and exclusion terms, and the sum over them cost a power tending to zero with their allowed exponent. Shrink that exponent and the neighborhood after choosing $xi$. This proves Theorem 9. #fin

*Corollary 10.* In the nonzero-frequency problem near $u=v=4/7$, the list pairs still requiring a new estimate are the six unordered pairs with repetition from
#eq(164)[$ 1111, quad 112, quad 22. $]
Indeed Proposition 8 handles the complement of any fixed neighborhoods of the seven pairs. Take the neighborhood of $(1111,13)$ inside Theorem 9. In each of the six remaining configurations neither list supplies a smooth factor of exponent $3/7$. The second completion in (158) would then have a longer frequency range.
#pagebreak()
= Unequal lengths in the second completion

We next use the completion in (158) on an open set of exponent pairs. This gives an enlargement of the region in Theorem 5, even though the six pairs in (164) have yet to be treated. It is useful to avoid fixing residues at the repeated primes. A common factor of the two frequencies can instead be taken out of the complete sum exactly.

For $A,B$ in (120) put
#eq(165)[#smallfrm[$ D_* = min(3A+4B, max(2A+5B,(59A+24B)/13)). $]]
*Theorem 11.* Under the inputs of Theorems 5 and 9, (121) holds for every smooth profile compactly supported in $D_*<1/2$, separately for each pair of signs.

For example, $(x,y)=(0.419,0.435)$ has $A=0.081$ and $B=0.065$. The old expression is $0.503$ and the two expressions in the maximum in (165) are $0.487$ and $6.339/13$. Thus the enlargement contains an open neighborhood of this point. The diagonal boundary remains unchanged.

== The exponents to be treated

Write $u>=v$ for the ordered divisor exponents and continue to use $a=u+v-1$, $b=(1-a)/3$. We prove (134) on compact subsets of the range
#eq(166)[$ a>0.13, quad v>0.49, quad v<2b, quad 35u+24a<24. $]
In fact the last two conditions imply
#eq(167)[$ (1+5a)/3<u<24(1-a)/35, quad a<37/247<0.15. $]
These follow by substituting $v=1+a-u$. In particular $v>3a$. When $u>4a$ the proof of (134) applies. We concentrate on $u<=4a$, for which $u<0.60$ and $v<= (1+a)/2<0.575$.
#pagebreak()
As in Lemma 6, a subset of the combined lists with mass strictly between $a$ and $b$ gives the required saving directly. Assume no such subset exists. Merge the small entries by (129). On the smaller side there is one large smooth variable of exponent $v-s$, with the remaining entries of total $0<=s<=a$. Indeed $v<2b$ and $v>3a$.

If the larger list contains an entry at least $b$, let $p$ be the largest such entry. With one large entry the residual has size below $3b/2$ since $u<5b/2$. It has at most two groups by (129). With two large entries the proof of (131) applies, using $u<3b-a$ from $v>3a$. There cannot be three large entries. In the two cases respectively the combined residual satisfies
#eq(168)[$ R<=3a, quad R<=u/2+a<=3a. $]
Equation (126) is negative and the increasing bound for (127) gives
#eq(169)[#smallfrm[$ E_2<=6a-1+theta(2v-6a)_+
 < -0.10+theta dot 0.25<0. $]]
Here the right side before taking the endpoints increases with $a,v$. Thus the two smooth variables suffice in this case.

It remains to consider a larger list composed entirely of small entries. As $u<5b/2$, it has at most four groups. The largest group is a divisor of the modulus on this side. Its exponent $w$ satisfies
#eq(170)[$ u/4<=w<=a. $]
We will only need a divisor in this interval. Its slots may individually carry arbitrary divisor-bounded coefficients. The smooth variable used in the second completion is on the other side.

== The size before cancellation

Use the setup of (157)–(158), now measuring exponents to base $X$. The two full moduli have lengths $X^u$ and $X^v$. Write $m$ for the former and $q b_1$ for the latter, with $b_1$ smooth. The letter $b$ alone continues to denote the endpoint in (166).
#pagebreak()
We give the calculation at limiting exponents, suppressing factors $X^(o(1))$. The smooth variables $b_1,k$ in $q b_1 k$ have lengths $X^(v-s), X^(1-v)$. The corresponding dual variables $t,h$ and their product have upper exponents
#eq(171)[$ u-v+s, quad a, quad n_0=2u+s-1, $]
with $h!=0$. The factor before the unnormalized complete sum in (158) is $X^(-n_0)$. The contribution of $t=0$ costs at most exponent
#eq(172)[$ u+s-n_0+a=v $]
by the Ramanujan sum bound. We may use the other frequencies of both signs up to the stated lengths times an arbitrarily small fixed power, at the corresponding small loss as in the proof of (158). The strictness of the estimates below permits this truncation.

For $h t!=0$ the exponent before any saving in a normalized Kloosterman sum is
#eq(173)[$ E_0=u+s+u/2=3u/2+s. $]
Here $X^u$ counts moduli with divisor-bounded multiplicities, $X^s$ counts multipliers, the factors $X^(n_0)$ and $X^(-n_0)$ cancel, and $X^(u/2)$ restores the normalization. The estimate (147) has a common divisor loss, which we include next.

== A common divisor identity

For any modulus $m$ set $g=gcdop(t,h,m)$, $m_1=m/g$. Assume $c$ is a unit modulo $m$. Then
#eq(174)[#smallfrm[$ m^(-1/2) S_m(t,h c)
 = (ph(m))/(sqrt(g) ph(m_1)) K_(m_1)(c (h/g)(t/g)). $]]
The prefactor is at most $sqrt(g)$. Use the convention that the sum at modulus one is one. Reduction of units modulo $m_1$ has constant fiber size $ph(m)/ph(m_1)$. After reduction the two arguments are coprime as a pair to $m_1$.
#pagebreak()
At each prime power dividing $m_1$ at least one argument is a unit. Interchanging arguments by inversion and then changing variables gives $S_(p^j)(r,s)=S_(p^j)(1,r s)$ in this case. In the Chinese remainder formula the same unit multiplies both local arguments. Its square therefore multiplies the product on both sides, proving (174). This handles even the case where neither argument is a unit modulo the whole modulus.

Let $X^z$ be the scale of the full squarefull part of $m$ as on page 51, and $X^d$ that of $g$. We use dyadic subdivisions, including the value one. By (160) in the new units the number of moduli in this part is at most $X^(u-z/2+o(1))$. At each modulus there are only divisor-many choices of $g$. For fixed $g$ the product of the reduced frequencies has upper exponent
#eq(175)[$ n_1=n_0-2d. $]
Each nonzero signed product has divisor-bounded multiplicity. The loss in (174) costs at most exponent $d/2$. Using the trivial bound for the normalized sum now gives exponent at most
#eq(176)[$ E_0-z/2-3d/2. $]
In particular $d>=0.05$ yields a saving since $E_0<=7a<1.05$. Henceforth take $d<0.05$.

Choose a divisor of $m$ as in (170). Keep in it only the primes occurring exactly once in $m$ and surviving in $m_1$. Calling this divisor $A_1$, write $m_1=A_1 B_1$ and denote the two exponents by $w_1,b_1'$ respectively. Then
#eq(177)[$ u/4-z-d<=w_1<=a, quad b_1'=u-d-w_1. $]
These are coprime factors. The full squarefull part of $B_1$ is at most $X^(z+o(1))$. We allow $A_1=1$.
#pagebreak()
== Differencing at the modified lengths

After separating the weights and fixing $g$ in (174), the analogue of (155) has multiplier exponent $s$ and product exponent $n_1$. The coefficient of the product does not depend on $q$. The restriction $gcdop(h/g,t/g,m_1)=1$ is imposed on the two frequencies before grouping, and $q$ remains a unit. Negative products are treated by reversing the fixed sign. From (171) and (177),
#eq(178)[$ n_1-b_1'=u+s+w_1-1-d<=6a-1<0, $]
#eq(179)[$ 3w_1<=3a<0.45<u-d. $]
For (179) use $u>=(1+a)/2$ and $d<0.05$.

For two distinct multipliers $q,q'$ repeat (150)–(152), shifting by $A_1 i$. At prime powers of exponent at least two in $B_1$ use the trivial bound for the complete correlation by (147). Their extra cost over the square root is at most $X^(z/2+o(1))$. At the other primes apply (148) with bad primes dividing $i(q-q')$. Consequently the completed inner correlation on the translated interval costs at most
#eq(180)[$ X^((b_1'+z)/2+o(1)) sqrt(gcdop(B_1,i(q-q'))). $]
Equation (178) permits completion without a factor for multiple periods. Define
#eq(181)[$ j=n_1-(b_1'+z)/2. $]
For $j>0$ take $floor(X^j)$ shifts. This is allowed since $w_1<b_1'/2$ by (179), so the total shift length is smaller than the length $X^(n_1)$ of the padded interval. After averaging over shifts, (153) bounds the common divisor loss by a factor $X^(o(1))gcdop(B_1,q-q')^(1/2)$. Thus (151) gives an upper bound for the absolute correlation of
#eq(182)[$ X^(n_1-j/2+o(1)) gcdop(B_1,q-q')^(1/4). $]
#pagebreak()
Sum over distinct $q,q'$ by (153) again and include the diagonal separately. Applying Cauchy's inequality as in (155) gives a saving over (176) of
#eq(183)[$ min(s/2,j/4). $]
The same upper estimate with this signed saving holds for $j<=0$ by (176) alone. More precisely, one can use the larger of zero and (183). We verify that even the signed saving suffices.

For the diagonal alternative, the final exponent is at most
#eq(184)[$ 3u/2+s/2 <= 3u/2+a/2 <1. $]
Indeed $35u+24a<24$ gives $3u+a<(72-37a)/35<2$ since $a>0.13$. For the other alternative, use (175), (177) and (181) to obtain
#eq(185)[$ j >= n_0-3u/8-2d-z. $]
Subtracting $j/4$ from (176) gives at most
#eq(186)[#smallfrm[$ 3u/2+s-(n_0-3u/8)/4-d-z/4
 = (35u+24s+8)/32-d-z/4<1. $]]
This last inequality is precisely where the weighted bound in (166) is used. The costs from repeated primes have been absorbed by the count of moduli, even though (173) alone may exceed one.

The savings are strict. On compact subsets of (166) the same finite cover argument as on page 39 applies to the choices of a subset, two smooth entries, or a divisor and one smooth entry. For the last choice, the estimates are stable under small changes of the lengths by (178)–(186). In particular, the exponents $d,z$ only help in (186). First allow a sufficiently small frequency truncation loss as on page 50, then take the auxiliary divisor cutoff sufficiently small for all rescalings and sums over those divisors. The zero frequency and endpoint proof of (134) is unchanged. This proves (134) on the new range.
#pagebreak()
== Consequence for the four signs

*Proof of Theorem 11.* Use the proof of (121) through the reflections. If either reflected coordinate lies strictly below the midpoint use the unbalanced estimate, as on page 40. Otherwise write $u=1/2+A$, $v=1/2+B$. The case $a<1/7$ is covered by [7, Lemma 8]. For $a>=1/7$ use (123) if $3A+4B<1/2$. In the rest of (165) we have
#eq(187)[$ 2A+5B<1/2, quad 59A+24B<13/2. $]
These are $v<2b$ and $35u+24a<24$, so (166) applies. The argument is local at each point of a compact support. The same partition and roughness expansion as for (121) complete the proof. #fin

*Corollary 12.* Use (137)–(139) with $D_*$ in place of $D$, calling the resulting weight $H_delta^*$. The identity (139) holds with this change. In addition to (140), the contributing cofactor exponents $x<=y$ now satisfy at least one of
#eq(188)[$ 2x+5y<3+12delta, quad 59x+24y<35+74delta. $]

*Proof.* The smoothing in (137) still works since the maximum change per unit of sup norm for each linear expression in (165) is at most seven. Since $D_*<=D$, the proof on page 42 applies. In particular $A=1/2-x$ and $B=1/2-y+2(y-1/2)_+$ for a contributing pair. The maximum in (165) exceeds $1/2-2delta$. Substitution in its two alternatives gives (188). #fin

The pair $(0.419,0.435)$ satisfies (140) but neither inequality of (188) at $delta=10^(-4)$. At this scale its neighborhood can therefore be removed from the signed sum. The equal-size boundary and the example of negative weight on page 43 still require separate information.
#pagebreak()
= Averaging over a prime in the opposite integer

The bound of Corollary 12 uses only the two divisor lengths. We now remove extra terms by looking at a prime anywhere in the opposite argument, including primes outside the chosen divisor. For each cofactor we sum over the prime before taking absolute values.

Use $z=exp(sqrt(L))$, $t_n=(log n)/L$ as before. Put
#eq(189)[#smallfrm[$ W(v)=max(1/66-12v/11, min(v/2,1/8-3v/4)). $]]
Here $z$ again denotes the roughness cutoff. Let $J$ be a fixed interval in $[0,1/6)$ and suppose
#eq(190)[$ 0<eta<inf_(v in J) W(v). $]
Use primes $p>z$ with $t_p in J$. Let $f$ be smooth on a neighborhood of $[0,2]^2$, zero unless $abs(y-1/2)<=eta$ in its second argument. For $h=2$ or $-2$ put
#eq(191)[#smallfrm[$ U_f(n,h)=sum_(k divides n,j divides n+h) mu(k)mu(j) f(t_k,t_j). $]]
Fix any two signs. A star on the prime sum below requires $p m,p m+h in I$, squarefree product with all prime factors above $z$, and the two chosen Möbius signs in this order.

*Theorem 13.* For any fixed $B,M>0$,
#eq(192)[$ sum_m tau(m)^B abs(sum_(p>z,t_p in J)^* U_f(p m,h))
 ll_(B,M,f,J,eta) X L^(-M). $]
In particular the outer coefficient may be chosen after observing the signed inner sum for each $m$. The absolute value is taken after summing over the prime. At a single prescribed prime there is no such conclusion.
#pagebreak()
== The convolution estimate

For an interval of prime lengths with $p asymp N$, $p>z$, use the prime indicator restricted to any subinterval as the short coefficient. For $m asymp R$ with $R N asymp X$ take any divisor-bounded long coefficient. The convolution of the two coefficients has the fixed-residue progression estimate with arbitrary logarithmic saving through
#eq(193)[$ Q<=X^(1/2+eta+epsilon) $]
for a sufficiently small fixed $epsilon>0$ depending on the margin in (190). The error is summed in absolute value over the moduli, with residue $-h$ and the usual coprime mean.

Indeed, at $v=log N/L$ the first expression in (189) follows from [11, Proposition 8.1(i)] with upper exponent $17/33-12v/11$ before the fixed loss. The lower size hypothesis there holds since $N>=z/2$. The second expression follows from [12, Théorème 1] in the form quoted in [11, proof of Proposition 8.1(iii)]. Its two upper exponents are
#eq(194)[$ 1/2+v/2, quad 5/8-3v/4. $]
Use this second input only with $v$ bounded below by a positive constant, which follows whenever $v/2>eta$. The fixed positive margin permits the dyadic endpoint errors. Both results apply with zero extension within the dyads.

The short coefficient satisfies the required Siegel–Walfisz condition uniformly. For logarithmic moduli use the prime number theorem in progressions and subtract endpoints. Removing the primes dividing an auxiliary integer $r$ costs at most $omega(r)$, absorbed by the allowed divisor factor. For larger moduli use counting in the progression and the elementary lower bound for the totient, taking the dividing logarithmic power large enough for the required accuracy. Powers of the ordinary divisor function on the long side are bounded by a fixed higher divisor function.
#pagebreak()
== Reduction to the progression estimate

Choose an arbitrary real coefficient of modulus at most $tau(m)^B$ outside the inner sum, so duality gives (192). Require $m$ squarefree and rough through $z$. The condition $p$ divides $m$ can be ignored at negligible cost, since inputs with a prime square above $z$ dividing them number $O(X/z+sqrt(X))$ and fixed divisor moments absorb the weights. The source sign is then $-mu(m)$ and can be imposed on $m$ alone. In (191) split the source divisors into $k_0$ and $p k_0$ for $k_0 divides m$. The respective coefficients are $mu(k_0)$ and $-mu(k_0)$.

Expand the target sign by $(1+sigma mu(p m+h))/2$ for the desired sign $sigma$. In the signed term replace $j$ by its complement as in (135). Thus with $n=p m$, the target coefficient in both terms is $mu(e)$, and the second profile argument is either $t_e$ or $t_(n+h)-t_e$. In particular
#eq(195)[$ abs(t_e-1/2)<=eta+O(1/L). $]
Now discard the squarefree restriction at the target, still keeping roughness. The same square count applies. Retain the explicit condition on $e$ that it have no prime factor through $z$.

Expand roughness of $n+h$ by the truncation on page 41. The resulting odd divisors $r$ have all primes at most $z$ and $r<=z^(ceil(l^2))=X^(o(1))$. The even divisors cannot occur. We have a single congruence
#eq(196)[$ m p equiv -h "mod" e r. $]
The split of $e r$ is unique by prime support. Equations (193) and (195) imply that all these moduli are in range. In applying the estimate we must also separate the two divisor labels and the physical endpoints.
#pagebreak()
Split $p,m,k_0,e$ into intervals of relative width at most $L^(-D)$ within dyads, using $O(L^(4D+4))$ boxes. Keep the restrictions $k_0 divides m$ and $t_p in J$ exactly. On each box replace the smooth profile by its value at a corner. The error is $O_f(L^(-D))$ pointwise before summing divisors. Counting the original factorizations, the absolute cost is $O(X L^(C-D))$ by fixed divisor moments, with $C$ independent of $D$. Boxes straddling a physical endpoint can be omitted at a cost $O(X L^(C-D/2))$ by Cauchy's inequality and the same moments. These errors count divisors $r$ of the actual target.

On retained boxes the $k_0$ sum goes into the long coefficient, uniformly bounded by a fixed divisor power. The coefficient on $e r$ has bounded modulus and is single-valued by (196). Apply (193) with logarithmic accuracy chosen after $D$. In the reference term one can undo the box replacements with the same accuracy since the new factor is
#eq(197)[$ ind_(gcdop(m p,e r)=1)/ph(e r). $]
Indeed the sum of reciprocal totients through a fixed power of $X$ costs $O(L)$, and counting the $m,p$ factorizations and the divisors of $m$ requires only divisor moments. Choose $D$ sufficiently large in terms of the original requested accuracy.

== Vanishing of the reference

Fix $m,p,k_0,r$ in the reference. The sum remaining in $e$ is, up to the external factors,
#eq(198)[#smallfrm[$ sum_(P^-(e)>z, gcdop(e,m p)=1) mu(e)/ph(e) F(t_e), $]]
where $P^-$ denotes the least prime and $F$ has bounded variation uniformly and support inside $(0.4,0.6)$. This support follows from (189)–(190), with $W<=1/20$.
#pagebreak()
For such rough $e$, replacing $1/ph(e)$ by $1/e$ costs $O(L^2/z)$ in the whole sum. Indeed the product of local correction factors differs from one by $O(L/z)$. The coprimality with $m p$ can also be removed at cost $O(L^2/z)$, by summing reciprocals of multiples of each prime above $z$ dividing $m p$.

The resulting sum saves every logarithmic power by [7, (243)–(245)] and partial summation. Explicitly, the arithmetic function $mu(e)ind_(P^-(e)>z)$ is the Dirichlet convolution of $mu$ with the indicator of integers whose prime factors are all at most $z$. The reciprocal sum of the latter above $X^0.1$ is exponentially small in $sqrt(L)$ by Rankin's inequality. On the remaining terms both endpoints in the harmonic Möbius estimate have power size. Summing with the weight $1/ph(r)$ and the remaining coefficients costs only logarithmic powers besides the factor $X$. This proves (192). #fin

== Removing terms without counting a pair twice

For a fixed $J$ let $c_J(m)$ count its eligible prime divisors, always requiring $p>z$. For squarefree $n$,
#eq(199)[$ sum_(p divides n, p>z, t_p in J) 1/(1+c_J(n/p))
 =ind_(c_J(n)>0). $]
Thus (192) applies with an indicator that at least one such prime occurs. If earlier disjoint prime bands must be empty, impose those exclusions on $m$ alone. In particular a finite union of bands can be tested in this way.

Use the following nested bands and widths, each with strict slack in (190). The last column gives the guaranteed lower bound on $W$ throughout the band.
#eq(200)[$ mat(delim:"(", 0&0.160&0.0046&1/210;
 0.040&0.140&0.019&0.020;
 0.090&0.106&0.044&0.045) $]
Each row lists the two endpoints of $J$, then $eta$, then the lower bound. In the first row the increasing and decreasing bounds near zero intersect at $v=1/105$. The falling branch at $v=0.16$ has value $0.005$.
#pagebreak()
*Corollary 14.* In $H_delta^*$ of Corollary 12, omit a term indexed by $k,j$ if either of the following conditions holds for any row $(J,eta)$ of (200).
#v(.25em)
- The integer $n$ has an eligible prime in $J$ and $abs(t_j-1/2)<=eta$.
- The integer $n+2$ has an eligible prime in $J$ and $abs(t_k-1/2)<=eta$.

Write $H_delta^o$ for the result. For every fixed $M>0$,
#eq(201)[$ 2 sum_(n in calR_X, mu(n)=mu(n+2)) H_delta^o(n)
 =T_L+O_(delta,M)(X L^(-M)). $]

*Proof.* For either orientation split the union by using the widest applicable strip first. Its mark band is the smallest. The next band excludes all earlier marks, which can be imposed on the remaining cofactor in (199). Equivalently use disjoint differences of the nested bands and require all preceding bands empty. The two orientations cannot overlap on a nonzero term, since both exponents would then be at least $0.456$ and $3x+4y>=3.192$, contrary to (140).

Use (192) for each equal-sign class with the logarithms divided by $L$ in the profile. Sharp strip endpoints are permitted by smoothing each at width $L^(-D)$ inside the fixed slack in (190). To see the error, the number of multiples of divisors with exponents in a boundary strip is $O(X L^(1-D)+X^0.6)$ by harmonic summation. Cauchy's inequality with divisor moments then absorbs the weights, taking $D$ sufficiently large. For the smoothed estimate one may refine the mesh on page 63 to any larger fixed logarithmic power, and the total variation in (198) stays bounded. Restore $L^2$ and use (139). #fin

On the innermost strip of half-width $0.0046$, the opposite integer must now have all its prime factors above $X^0.16$. It therefore has at most six factors. Its selected divisor has exponent below $0.344$ by (140), and so has only one or two prime factors. This deduction concerns the surviving terms of the signed sum.
#pagebreak()
= A shorter comparison and its cost

We combine the signed identity with a result already in [13]. This comparison is important for interpreting the gains in §§12–15. Those sections improve the range from [7] by different arguments. For the four-sign application alone [13, Corollary 9] already gives a strictly larger region than (165).

Use $A,B$ from (120), and put
#eq(202)[$ D_0=max(2A+5B,3A+2B). $]
Indeed the two distances to the nearer endpoints in [13, (157)] are $1/2-A$ and $1/2-B$. Substitution gives exactly $D_0<1/2$. On $A>=B>=0$ we have
#eq(203)[$ D_0<=D_*, $]
since $2A+5B<=3A+4B$ and $39A+26B<=59A+24B$. For instance $(x,y)=(0.365,0.455)$ is inside (202) at level $1/2$ but outside (165) at the same level. The use of (202) below invokes the fourth moment argument of [13]. One may retain $D_*$ without that input.

For $0<delta<0.001$ use the cutoff construction of (137) with $D_0$ replacing $D$. The resulting version of (139) follows from [13, (158)] by the proof on page 42. For the ordered exponents of a contributing term this gives (140) and
#eq(204)[$ 2x+5y<3+12delta quad "or" quad 3x+2y<2+6delta. $]
To see this, $A=1/2-x$, $B=1/2-y+2(y-1/2)_+$ by the same argument as for (141). Substitute in $D_0>1/2-2delta$.

Take smooth versions of the three exclusions in (200). In each row use a function between zero and one of the opposite divisor exponent, equal to one through distance $eta$ from $1/2$ and zero from distance $eta+0.00001$. Use just the widest applicable row on each side.
#pagebreak()
Multiply by one minus the exclusion function on each side, taking it to be zero when no row applies. Since the exclusions still have strict slack in (190) and their two orientations cannot overlap on the support, this preserves (201) by its proof. Denote the resulting weight divided by $L^2$ by $F(n)$, extended by zero outside the equal-sign pairs in $calR_X$. Put $I_2=\{n:n,n+2 in I\}$. Thus
#eq(205)[$ 2 sum_(n in I_2) F(n)=T_L/L^2+O_M(X L^(-M)) $]
for every fixed $M>0$. The same discussion applies if the three exclusions are omitted.

*Theorem 15.* Given $0<epsilon<1/12$, take $delta=epsilon/100$. There is a nonnegative weight $B_X(n)$ on odd starts in $I_2$, supported only on pairs of composites, such that
#eq(206)[$ F+B_X>=0, quad sum_(n in I_2) B_X(n) ll_epsilon X/L^2. $]
For any power of two $R$ with $2<=R<=X^(1/3-epsilon)$ and every odd residue $b$,
#eq(207)[#smallfrm[$ R/2 sum_(n in I_2, n equiv b "mod" R) B_X(n)
 =sum_(n in I_2) B_X(n)+ O_epsilon(X^(1-epsilon/2)). $]]
In particular the signed weight
#eq(208)[$ W_b(n)=F(n)+B_X(n)-R/2 ind_(n equiv b "mod" R) B_X(n) $]
has the same comparison (205) as $F$. With the largest allowed $R$ its negative part has at most $O(X^(2/3+epsilon))$ possible starts and total mass $O_epsilon(X/L^2)$.

The residue may be chosen separately on each dyad. The construction leaves the actual pairs at distance two throughout. The concentration statement concerns the modified weight, not the original sign distribution of $F$.
#pagebreak()
== A short product on every negative input

If $F(n)<0$ at least one summand in its divisor expansion is negative. Both divisors $k,j$ exceed one because of the logarithms. One has an even positive number of prime factors and hence at least two. Take a least prime in each, called $p,q$ in input order. They are distinct odd primes and
#eq(209)[#smallfrm[$ p divides n, quad q divides n+2, quad
 t_p,t_q<=1/2+delta, quad t_p+t_q<=y+x/2. $]]
The last inequality uses $x<=y$ and allows the even number of factors on either side. Equation (140) now gives
#eq(210)[$ y+x/2<(3+10delta)/6+y/3<2/3+2delta. $]
This step is why covering the negative part requires less than the full length of the two divisor sums. For instance at the configuration on page 43 the two selected primes can have exponents near $0.2$ and $0.25$.

== A bound before detecting the two primes

For $V=2^i$, $i>=0$, put
#eq(211)[$ g_V(p)=min(2,10 V t_p), quad N_n=n(n+2). $]
There are nonnegative coefficients $c_V ll_J V^(-J)$ for every fixed $J>0$ such that on the support of $F$
#eq(212)[$ abs(F(n))<=sum_V c_V product_(p divides N_n) g_V(p). $]
Indeed conditioning on the two active rows leaves a finite family of smooth profiles in $t_k,t_j$, including the factors $t_k t_j$. Extend by smooth compact cutoffs equal to one on $[0,2]^2$. Fourier inversion gives products of $1-exp(i xi t_p)$ on each side. The prime supports are disjoint, and these factors are bounded by $g_V(p)$ on the block $V<=1+max(abs(xi),abs(xi'))<2V$. Use for $c_V$ the sum over the profiles of the integrals of the absolute Fourier transforms on the block, including the inversion constant. Rapid decay absorbs the block area. This uses the grouped sum before taking its absolute value.
#pagebreak()
== A nonnegative divisor weight

Write $rho=epsilon/10$, $D=X^rho$, $Y=X^(rho/20)$. Fix $V$ and an ordered pair $p,q$ satisfying the size restrictions of (209)–(210). We impose the divisibilities in (209) in the weight. Say an odd prime $l$ other than $p,q$ is exceptional if $g_V(l)>1$. Let $K$ be a fixed integer larger than $3/rho$. If $s$ distinct exceptional primes divide $N_n$, the product of the smallest $floor(s/K)$ is at most $N_n^(1/K)<=D$ eventually. Consequently
#eq(213)[$ 2^s <= 2^K sum_(r divides N_n, r<=D)^* (2^K)^(omega(r)), $]
where the star restricts to squarefree products of exceptional primes, including one. This follows from the single term just selected.

Independently retain each nonexceptional odd prime through $Y$ other than $p,q$ with probability $1-g_V(l)$. Write $calP$ for the random set. The probability that $N_n$ avoids it is
#eq(214)[$ product_(l divides N_n, l<=Y, l " eligible") g_V(l). $]
Nonexceptional factors above $Y$ are at most one, so dropping them gives an upper bound.

For a fixed realization, define
#eq(215)[#smallfrm[$ S_(calP)(n)=(sum_(d divides N_n, d<=D, d in calD) lambda_d)^2, quad lambda_1=1, $]]
where $calD$ consists of the squarefree products of primes of $calP$. Then $S_(calP)$ majorizes the avoidance indicator. Choose the coefficients by the following elementary version of the upper-bound sieve. Put $h(l)=2/l$, $k(l)=h(l)/(1-h(l))$ on these primes and extend multiplicatively to $calD$. With $G=sum_(d in calD,d<=D) k(d)$ we obtain
#eq(216)[$ sum_(d,e) lambda_d lambda_e h(lcm(d,e))=1/G, quad
 abs(lambda_d)<=3^(omega(d)). $]
Both indices in this sum obey (215).
#pagebreak()
For the verification put $y_s=sum_(s divides d) lambda_d h(d)$. The quadratic form in (216) is $sum_s y_s^2/k(s)$ by expanding $1/h(gcdop(d,e))$. Take $y_s=mu(s)k(s)/G$ on the same support and invert over multiples. Then $lambda_1=sum_s mu(s)y_s=1$ and
#eq(217)[#smallfrm[$ abs(lambda_d)<=k(d)/h(d)= product_(l divides d)(1-2/l)^(-1)<=3^(omega(d)). $]]
This proves (216).

The unrestricted sum of $k(d)$ is $product_(l in calP)(1-2/l)^(-1)$. Under the corresponding probability on $calD$, the mean of $log d$ is at most
#eq(218)[$ sum_(l<=Y) (2log l)/l=2log Y+O(1)<(log D)/2. $]
At least half the mass therefore remains in $G$. Taking expectation over the primes retained in (214) gives
#eq(219)[$ EE(1/G) ll product_(l<=Y, l " eligible") (1-(2(1-g_V(l)))/l)
 ll_epsilon V^C/L^2 $]
for some fixed $C$. To see the second inequality compare with the full product of $1-2/l$ over odd primes through $Y$. Omitting $p,q$ costs a bounded factor. At the other primes the ratio costs at most the exponential of a constant times
#eq(220)[$ sum_(l<=3X, l " prime") g_V(l)/l ll 1+log(2V). $]
For (220) use the linear bound through $X^(1/(10V))$ and the bound two beyond it, with Mertens' estimates. The same bound applies when the splitting point falls below two, since then $L ll V$.

Define $B_V$ on odd starts by summing over the ordered pairs $p,q$ above. Each summand is the product of the divisibility indicators, $g_V(p) g_V(q)$, the right side of (213) and $EE S_(calP)(n)$. No squarefree or rank restriction on the inputs is needed in this definition.
#pagebreak()
== Counting complete periods

Take $B_X=sum_V c_V B_V$ on odd starts and zero elsewhere. Equations (209)–(215) imply $B_X(n)>=abs(F(n))$ whenever $F(n)<0$. The two marked primes guarantee that both inputs are composite. For $V>=L$ the factors in (211) are all two on odd primes, so the tail uses just the sum of the corresponding coefficients.

After expansion at fixed $p,q,r,d,e$ the odd modulus is
#eq(221)[$ m=p q r lcm(d,e)<=X^(2/3+2delta+3rho). $]
The three sets of prime factors from the two marks, the exceptional product and the sieve are mutually disjoint. Exactly $2^(omega(r lcm(d,e)))$ classes occur modulo $m$. In the progression $b$ modulo $R$ each has density $1/(m R)$, by coprimality. Thus the sum of $B_V$ on that progression is
#eq(222)[$ abs(I_2)/R calM_V+O_epsilon(X^(2/3+2delta+3rho+o(1))), $]
where the common coefficient is
#eq(223)[#smallfrm[$ calM_V=2^K sum_(p,q) (g_V(p)g_V(q))/(p q)
 (sum_(r<=D)^* (2^(K+1))^(omega(r))/r) EE(1/G). $]]
In (223) the condition $r divides N_n$ has disappeared, and the allowed primes of $r$ still exclude $p,q$. The sieve contributes (216), since a prime in $calP$ selects two residues.

For the error in (222), each tuple costs $X^(o(1))$ by (217) and divisor bounds. There are at most $X^(2/3+2delta+o(1))$ pairs $p,q$ by (210), and at most $D^3$ triples $r,d,e$. This estimate holds for every realization before expectation. In particular it is uniform in $V$.
#pagebreak()
The inner sum in (223) is bounded by the Euler product over the exceptional primes through $D$ with factors $1+2^(K+1)/l$. Their reciprocal sum is bounded by (220). Use (219) for the sieve and (220) twice more for the marked primes. For a constant $C'$ depending only on $epsilon$ this yields
#eq(224)[$ calM_V ll_epsilon (2V)^(C')/L^2. $]
Use $J>C'+2$ in (212). Summing (222) first at $R=2$ proves the mass bound in (206). For general $R$ multiply (222) by $R/2$ and compare with the odd starts. The main terms agree, and the error exponent before vanishing losses is at most
#eq(225)[$ 1-epsilon+2delta+3rho=1-0.68epsilon. $]
This proves (207) and hence (208), including the bound for the total negative mass. #fin

== The remaining inequality

In particular both sides below are sums of nonnegative weights on composite pairs. With $R$ the largest power of two in Theorem 15, a sufficient inequality for infinitely many twins is
#eq(226)[#smallfrm[$ sum_(n in I_2) (F(n)+B_X(n)) >=
 R/2 sum_(n in I_2,n equiv b "mod" R) B_X(n)+X/L^M $]]
for some fixed $M>2$ on arbitrarily large dyads. Either side is $O_epsilon(X/L^2)$, using the upper sieve for twins and (205)–(207). The second uses only $O(X^(2/3+epsilon))$ possible starts.

Choosing $b$ after the counts have been seen is permitted. By (207) this choice can only change the second sum including its multiplier by $O_epsilon(X^(1-epsilon/2))$. Such a change is smaller than the margin in (226). The construction controls the size and support of the compensation but cannot supply the strict excess by optimizing the residue.
#pagebreak()
= An exact threshold for a single pair

We now change the source. The aim is to keep an exact threshold while further reducing the number of possible negative terms. We use the exact subtraction of the mixed terms as in [5, p. 97]. The new ingredient is the support and size of a joint nonnegative majorant.

Fix $0<epsilon<1/12$, put $a=epsilon/10$, and choose a fixed smooth function $f$ equal to one through $a/2$ on the nonnegative axis and zero from $a$ onwards. Put
#eq(227)[$ G(n)=sum_(d divides n) mu(d) f(t_d), quad C=G-P. $]
In this section brackets are restricted to odd starts in $I_2$, and $T$ is unchanged for large $X$. Write
#eq(228)[$ E=[G,G]-[P,G]-[G,P]. $]
This quantity only uses progressions of integers and single primes. The exact identity is
#eq(229)[$ [C,C]=T+E. $]
In particular $C$ vanishes on every prime in $I$.

*Theorem 16.* There is a nonnegative weight $B$ on odd starts supported on pairs of composites with the following properties. Write $F_0(n)=C(n)C(n+2)$ on odd starts and zero elsewhere. Then
#eq(230)[$ F_0+B>=0, quad sum_(I_2) B ll_epsilon X/L^2. $]
For every power of two $2<=R<=X^(1/2-epsilon)$ and odd residue $b$ put
#eq(231)[#smallfrm[$ B_b(n)=R/2 ind_(n equiv b "mod" R) B(n), quad
 Delta_b=sum_(I_2) (B-B_b). $]]
We have $Delta_b ll_epsilon X^(1-epsilon/2)$ in absolute value. In particular $B_b$ has total mass $O_epsilon(X/L^2)$ and at the largest such $R$ has at most $O(X^(1/2+epsilon))$ possible starts.
#pagebreak()
The exact comparison is
#eq(232)[$ sum_(I_2) (F_0+B-B_b) -(E+Delta_b)=T. $]
Both the modified weight and its negative part vanish if either argument is prime. Consider the strict inequality
#eq(233)[$ sum_(I_2) (F_0+B-B_b)> E+Delta_b. $]
Infinitude is equivalent to (233) holding for unboundedly many integers $X$. Indeed each sufficiently large twin pair lies inside such an interval, for example with $X$ one less than its first prime, and a fixed pair belongs to only finitely many intervals.

*Proof.* For each $n$ with $F_0(n)<0$, one argument has negative $G$ and both are composite. The negative argument must have a prime factor $p<=X^a$, since otherwise the divisor sum in (227) is one. The other argument has a prime factor $q<=sqrt(2X)$. Hence, for sufficiently large $X$,
#eq(234)[$ p q<=X^(1/2+2a). $]
The two primes are odd and distinct. We allow either orientation.

The Fourier proof of (212) applies to $G(n)G(n+2)$ with a smooth compact extension of $f$. Repeated prime factors are permitted because the Möbius divisor sum only uses distinct primes. For negative inputs this product equals $F_0$. Use the construction of (213)–(223) with $rho=a$, marking an ordered pair of prime divisors of opposite arguments with one prime at most $X^a$ and the other at most $sqrt(2X)$. Count the union of the two orientations once. No roughness restriction on the primes is needed. The factors at two are absent throughout.

The lengths in (221) and the rounding error in (222) now have exponent at most
#eq(235)[$ 1/2+2a+3a=1/2+epsilon/2. $]
Keeping the sharper $sqrt(2X)$ in the count gives $1/2+4a+o(1)$ for that error. The main term bound (224) is unchanged.
#pagebreak()
Multiplying the error by $R$ therefore costs at most $X^(1-0.6epsilon+o(1))$. This proves the claims about $B$ and $Delta_b$. Equations (229) and (231) give (232) by addition. #fin

== Evaluating the right side

For $d$ odd let $w_d=mu(d)f(t_d)$. Let $pi(J,d,h)$ count primes in $J$ congruent to $h$ modulo $d$, and let $N(d,e)$ count the odd $n in I_2$ with $d divides n$ and $e divides n+2$. All indices in the next formulas are odd and at most $X^a$. Then
#eq(236)[$ [G,G]=sum_(d,e) w_d w_e N(d,e), $]
#eq(237)[#smallfrm[$ [P,G]=sum_d w_d pi(I_2,d,-2), quad
 [G,P]=sum_d w_d pi(I_2+2,d,2). $]]
The count $N(d,e)$ is zero for noncoprime indices, and otherwise is a single residue count modulo $2d e$. Likewise $Delta_b$ can be calculated by the expansion in (221) using the exact number of representatives per class. This description is an identity, with no claim of computational speed.

For every fixed $M>0$ we have
#eq(238)[$ E ll_(M,epsilon) X L^(-M) $]
in absolute value. In (237) apply Bombieri–Vinogradov and the harmonic estimate [7, (85)] at weight $1/ph(d)$ and order zero. The constant part of the profile is one through $X^(a/2)$ and the harmonic main term is zero. Partial summation handles the rest. For (236) the rounding errors cost $O(X^(2a))$. In the density $1/(2d e)$ sum first over $d$ coprime to $2e$, using [7, (85)] with weight $1/d$. The divisor loss in $e$ costs only a logarithmic power after summation with $1/e$.

Neither (238) nor the bound for $Delta_b$ resolves the exact sign. Replacing either by zero in (233) would lose the single-pair threshold.
#pagebreak()
= Exact centering at the two positions

The reference in (233) can be made zero by a choice at one argument only. This avoids comparing an unknown remainder with one. Keep $a,f,G$ from (227). Let $r$ be smooth, equal to $-t$ near zero and zero from $a$ onwards, and write
#eq(239)[$ J(n)=sum_(d divides n) mu(d) r(t_d), quad G_s=G+s J. $]
The prime value of $J$ is zero. Use the odd-start brackets of §18 and define
#eq(240)[$ K=[J,G]-[J,P]. $]

*Theorem 17.* There is one choice of the nonnegative $B$ in Theorem 16 working simultaneously for every $abs(s)<=1$ with $F_0$ replaced on odd starts by
#eq(241)[$ F_s(n)=(G_s(n)-P(n))(G(n+2)-P(n+2)). $]
Extend by zero on even starts. With $B_b,Delta_b$ defined using that same $B$, take
#eq(242)[$ s_b=-(E+Delta_b)/K. $]
For sufficiently large $X$ the denominator is nonzero, and $s_b ll_M L^(-M)$ in absolute value for each fixed $M$, uniformly in the indicated progressions. We have exactly
#eq(243)[$ T=sum_(n in I_2) (F_(s_b)(n)+B(n))-sum_(n in I_2) B_b(n). $]
Each summand within the first sum is nonnegative after addition of $B$. Both sums vanish termwise unless the two arguments are composite. With the largest allowed $R$, the second sum uses at most $O(X^(1/2+epsilon))$ possible starts.

*Proof.* For the uniform majorant take the sum of the absolute Fourier masses of the two profiles $f(x)f(y)$ and $r(x)f(y)$ on each block in (212). The witness (234) is unchanged, since $G_s$ is still one in the absence of a prime factor through $X^a$. This defines $B$ independently of $s$.
#pagebreak()
Use (236) with the first coefficient replaced by $mu(d)r(t_d)$. Against this coefficient the sum on the other side still has the flat profile. The argument for (238) gives
#eq(244)[$ [J,G] ll_M X L^(-M). $]
For $[J,P]$ the harmonic factor is
#eq(245)[$ sum_(d " odd") mu(d)/ph(d) r(t_d)= SS/L+O_M(L^(-M)). $]
Indeed near zero use the first derivative at zero of the series in [7, (83)] for $1/ph(d)$ at auxiliary integer one. Its value after differentiation is $SS$ by [7, (97)], and the derivative of $d^(-s)$ supplies the negative logarithm. The part beyond the initial linear interval contributes arbitrary logarithmic savings by partial summation with the order-zero estimate. Equivalently, the same leading term follows by subtracting two linear divisor cutoffs of different lengths with opposite constant terms.

Applying Bombieri–Vinogradov as in (237) and writing $pi(I_2+2)$ for the number of primes in that interval gives
#eq(246)[$ K=-SS pi(I_2+2)/L+O_M(X L^(-M)) simt -Z. $]
Together with (238) and the bound for $Delta_b$ this proves the assertion about (242). Now expand the left side of (229) with the changed first profile. The result is $T+E+s K$. Adding $Delta_b$ and substituting (242) gives (243). #fin

Consequently the precise sign question is
#eq(247)[$ sum_(n in I_2) (F_(s_b)(n)+B(n)) > sum_(n in I_2) B_b(n) $]
on arbitrarily large dyads. Either side is $O_epsilon(X/L^2)$ by (243), (230)–(231) and the upper sieve. The difference is an integer, even though the summands need not be. Neither increasing the common majorant nor optimizing the residue alone can establish the strict inequality, since the coefficient is recalibrated in each case. The benefit is a comparison with the full precision of a single pair and a sparse second sum.
#pagebreak()
= Composite sums on short progressions

The residue choice in (247) is canceled by (242). A different use of progressions is to sample the original signed terms, without placing a compensating weight on the sampled class. We give a second moment estimate that permits a selection made after seeing the sums. Unlike the strict test in (247), the resulting sufficient conditions seek a quantitative lower bound.

Let $Q$ be a positive integer, and take all pairs $(q,b)$ with $Q<q<=2Q$ and $0<=b<q$. Each pair has equal weight. Write $EE$ for this average and put
#eq(248)[$ N=sum_(Q<q<=2Q) q=Q(3Q+1)/2, quad H=Q Z/N, quad t=T/Z. $]
Take $1<=H<=L^D$ for any fixed $D>0$. A row consists of the starts in $I_2$ congruent to $6b+5$ modulo $6q$. These cover the admissible starts modulo six once per modulus. Every twin pair here starts at five modulo six. Thus $H$ is the reference count per row and the actual mean is $t H$.

*Theorem 18.* There is a fixed smooth symmetric function $f$ on the nonnegative quadrant, defined on pages 80, 85 and 86, for which the following holds. Form the signed sum using only pairs of composites in the row,
#eq(249)[#smallfrm[$ S(q,b)=sum_(n " in row", n " odd", n " and " n+2 " composite")
 sum_(d divides n,e divides n+2) mu(d)mu(e) f(t_d,t_e). $]]
Let $T(q,b)$ be the actual number of twin pairs in the row. For every fixed $M>0$,
#eq(250)[$ EE(S-T(q,b))=O_M(L^(-M)), $]
#eq(251)[$ EE((S-T(q,b))^2) <= (5.56+2t)H $]
for sufficiently large $X$. In (251) the expectation is of the square. Constants in this section may also depend on $D$ and on the fixed profile.
#pagebreak()
== Selecting rows by their observed values

For any set $calA$ of rows put $p=abs(calA)/N$. The set can depend on every observed score. With $Y=S-T(q,b)$,
#eq(252)[#smallfrm[$ EE(ind_(calA) S)
 <=t H+sqrt((5.56+2t)H p(1-p))+O_M(L^(-M)). $]]
Indeed use $EE(ind_(calA) T(q,b))<=t H$ by nonnegativity, and write $ind_(calA)=p+(ind_(calA)-p)$ against $Y$. Apply (250) and Cauchy's inequality to the centered indicator. No independence assumption on the rows is involved.

*Corollary 19.* Suppose on arbitrarily large dyads at least half the rows satisfy
#eq(253)[$ S(q,b)>=2.4 sqrt(H). $]
Then on those dyads, eventually,
#eq(254)[$ T>0.01 Z/sqrt(H). $]
In fact (252) with these rows would otherwise give
#eq(255)[$ 1.2 <=0.01+sqrt(5.58)/2+o(1), $]
which is impossible. More generally if $T=0$, for fixed $lambda>0$ the fraction satisfying $S>=lambda sqrt(H)$ is at most
#eq(256)[$ 5.56/(5.56+lambda^2)+o(1). $]
This follows by applying (252) and squaring along a subsequence on which the fraction has a positive limit. At $lambda=2.4$ this upper bound is below $0.492$ in the limit.

The number of starts examined in a single row is $O(H L^2)$. The full set of moduli and classes is essential to the proof. In particular (253) on a single chosen progression gives no such conclusion.
#pagebreak()
== A weight with small means

Choose fixed $a,b_0>0$ with $b_0<a$, $a+b_0<1/2$, and $a<1/2$. Take a smooth symmetric $g$ compactly supported in
#eq(257)[$ 0<x,y<a, quad x+y<1/2, quad integral integral g(x,y) dt x dt y=1, $]
where the last condition specifies the normalization. Set
#eq(258)[#smallfrm[$ f(x,y)=integral_x^infinity integral_y^infinity g(u,v) dt v dt u,
 quad r(x)=f(x,0), quad rho(x)=integral_0^infinity g(x,y) dt y. $]]
In particular $r(0)=1$, $r'=-rho$. Both coordinate derivatives of $f$ vanish in a fixed strip next to their respective axes. Choose $c<1/2$ with $x+y<=c$ on the support of $f$ in the nonnegative quadrant.

On odd starts abbreviate
#eq(259)[$ U(n)=sum_(d divides n,e divides n+2) mu(d)mu(e) f(t_d,t_e), $]
#eq(260)[$ G(m)=sum_(d divides m) mu(d) r(t_d), $]
#eq(261)[$ v(n)=U(n)-P(n)G(n+2)-G(n)P(n+2). $]
Set the start weights to zero at even inputs. If just one argument is prime, $v$ vanishes. On a twin pair $v=-1$ and on a pair of composites $v=U$. Thus
#eq(262)[$ S(q,b)-T(q,b)=sum_(n " in row") v(n). $]
The summands in (261) use at most one prime indicator each. This property is needed when we change the order of summation over moduli.

We show that for every fixed $B,M>0$, every $k<=L^B$, every residue $b$ and every interval $J subset.eq I_2$,
#eq(263)[$ sum_(n in J,n equiv b "mod" k) v(n) ll_(B,M) X L^(-M). $]
#pagebreak()
== Proof of the small-modulus estimate

Incorporate oddness in the congruence by using the least common multiple of $k$ and two, discarding incompatible classes. Continue to write $k,b$ for the resulting modulus and class. All divisors can be restricted to odd numbers.

For $U$ the interval rounding cost is $O(X^c L)$, since $d e<=X^c$. In the main term require $(d,e)=1$, $(d,k) divides b$ and $(e,k) divides b+2$. The density is
#eq(264)[$ (gcdop(d,k)gcdop(e,k))/(k d e). $]
For fixed $e$ and $h=(d,k)$ write $d=h j$, where $(j,k e)=1$ on the squarefree support. The inner sum contains $mu(j)/j$ and a profile constant through a fixed positive exponent of $j$, since $h<=L^B$ and $f$ is flat at the axis. The harmonic estimate [7, (85)] and partial summation give arbitrary logarithmic saving with a fixed power of $tau(2k e)$ as loss. Summation in $e$ and $h$ therefore costs at most logarithmic powers besides the interval length.

For $P(n)G(n+2)$ a nonunit starting class for the prime gives zero. Otherwise the progression at fixed $e$ has a reduced residue modulo $lcm(k,e)$ when compatible. Apply Bombieri–Vinogradov, with arbitrary logarithmic saving, uniformly in the endpoints. The moduli are at most $k X^a$. For each modulus there are at most $tau(k)$ choices of $e$, since $e/gcdop(e,k)$ is fixed. In the reference fix $h=(e,k)$ and write $e=h j$. Compatibility depends only on $h$. The denominator is $ph(k)ph(j)$, and the sum in $j$ again saves arbitrary powers by flatness and [7, (85)], now with the reciprocal totient. The reverse order just changes the starting class and shift. This proves (263).
#pagebreak()
== Switching the modulus

The off-diagonal calculation needs only (263). Expand the square in (262) over all rows. Let $I_5$ be the starts in $I_2$ equal to five modulo six. Each diagonal in $I_5$ occurs $Q$ times. For different starts ordered as $m>n$, a common row requires $m=n+6k q$ with $1<=k<=X/(6Q)$. Their total contribution in this order is
#eq(265)[#smallfrm[$ sum_(n in I_5) v(n) sum_(1<=k<=X/(6Q))
 sum_(m in I_2, m equiv n "mod" 6k, 6k Q<m-n<=12k Q) v(m). $]]
Every representation is counted, even when several moduli divide one difference. Since $X/Q ll L^(D+2)$, the inner interval and residue are covered by (263). Also $sum abs(v(n)) ll X L^C$ by divisor moments. Taking the accuracy there sufficiently high, dividing by $N$ and adding the other order gives
#eq(266)[$ EE(Y^2)= Q/N sum_(n in I_5) v(n)^2 + O_M(L^(-M)). $]
Use (263) at modulus six for (250). Formula (265) would not justify a restriction to prime $q$ or arbitrary coefficients on $q$.

For an upper bound on this diagonal, enlarge to all odd starts. For odd starts, pointwise,
#eq(267)[#smallfrm[$ v(n)^2=U(n)^2-P(n)G(n+2)^2-G(n)^2 P(n+2)
 +2P(n)P(n+2). $]]
This follows by the same three cases as in (262). In particular there are two copies of the twin term in this expression.

For any smooth $j$ on the nonnegative axis, constant near zero and vanishing from $b_0$ on, put $J(m)=sum_(d divides m) mu(d) j(t_d)$. Then
#eq(268)[$ G^2>=2G J-J^2. $]
Both products on the right involve combined moduli below the square root, by $a+b_0<1/2$. This permits a lower bound for both subtracted terms in (267).
#pagebreak()
== The diagonal evaluations

For the fixed profiles above,
#eq(269)[$ 1/Z sum_(n in I_2) U(n)^2=integral integral g(x,y)^2 dt x dt y+o(1), $]
#eq(270)[$ [P,G J]/Z=integral_0^infinity r'(u)j'(u) dt u+o(1). $]
The latter also holds in reverse order and with $G=J$ and $r=j$. We give the details for the constants.

In (269) the two copies have combined product of divisor lengths at most $X^(2c)$, giving negligible rounding errors. At an odd prime $p$ the local density factor for the four variables, numbered by site, is
#eq(271)[#smallfrm[$ 1+( -z_1-z_2+z_1 z_2-z_3-z_4+z_3 z_4)/p, quad z_i=p^(-s_i). $]]
The two sites cannot both select the prime. At two the factor is one and the outside density is $1/2$. In (270) use Bombieri–Vinogradov as in (263), weighting any multiplicity by a fixed divisor power as in [7, (103)]. Here the odd local density factor for two variables is
#eq(272)[$ 1+(-z_1-z_2+z_1 z_2)/(p-1). $]
At two the prime argument is already odd.

Divide (271) by the two local factors for the pairs $(1,2),(3,4)$ of the following series, and (272) by one such factor,
#eq(273)[$ zeta(1+s_i+s_j)/(zeta(1+s_i)zeta(1+s_j)). $]
The quotients have absolutely summable coefficients even with a small positive power of the product of the indices. Indeed at odd primes the terms of order $1/p$ cancel coefficient by coefficient, and the remaining absolute cost is $O(p^(-2+4xi))$ with weight exponent $0<xi<1/8$. The geometric factors at two also converge. At zero the full quotients are $2 SS$ and $SS$, respectively.
#pagebreak()
Here is the limiting evaluation after convolving back. For a smooth compactly supported function $w$ on the nonnegative axis,
#eq(274)[$ L sum_(d>=1) mu(d)/d w(x+t_d) -> -w'(x) $]
uniformly on $x>=0$. Indeed write $M(t)=sum_(d<=t) mu(d)/d$. Partial summation on the left gives
#eq(275)[$ -integral_1^infinity M(t) w'(x+log(t)/L) (dt t)/t. $]
The integral of $M(t)/t$ is absolutely convergent by the prime number theorem with its classical error, and equals one by taking the limit of $1/(s zeta(1+s))$ as $s$ decreases to zero. Uniform continuity proves (274). The same argument applies to any fixed derivative, with a uniform bound by a constant times the supremum of the next derivative.

In (271) the profile is $f(x_1,x_3)f(x_2,x_4)$. Apply (274) in each coordinate for the reciprocal zeta factors, costing $L^(-4)$. The two numerator series give independent common translations in their two coordinates. After division by $L$ each harmonic sum becomes ordinary integration, by partial summation. The two translations give back $L^2$ and integrate the mixed derivative to $integral integral g^2$. Translations from each fixed index of the quotient series tend to zero, and the bounds just proved permit dominated convergence in that series. The outside factor $X/2$ and the value $2 SS$ give (269). The argument for (272) is identical with two derivatives, one common translation and a prime count asymptotic to $X/L$. This proves (270).

Combining (266)–(270) and approximating $j'$ by $r'$ on $(0,b_0)$, zero elsewhere, gives the diagonal coefficient
#eq(276)[#smallfrm[$ EE(Y^2)/H <= integral integral g^2 -2 integral_0^(b_0) rho(x)^2 dt x+2t+o(1). $]]
The approximation can be taken with a smooth derivative supported inside the interval and the value at zero is free. Equivalently first take the upper limit after subtracting $2t$, then let the approximation error tend to zero.
#pagebreak()
== Choosing the two lengths

For comparison with (257) use the limiting values $a=0.38$, $b_0=0.12$ and the domain
#eq(277)[$ Omega=\{(x,y) in (0,a)^2 : x+y<1/2\}. $]
It has area $1/8-b_0^2$. Define on this domain, and set to zero off it,
#eq(278)[$ g_0(x,y)=c(1+2a ind_(x<b_0)+2a ind_(y<b_0)), $]
#eq(279)[$ 1/c=1/8-b_0^2+4a^2 b_0=0.179912. $]
The two small-coordinate strips each have area $a b_0$. Thus $g_0$ integrates to one. For $x<b_0$ its marginal is $c(a+2a^2+2a b_0)=2a c$. Multiplying (278) by $g_0$ and integrating shows that the difference of the first two terms in (276) is precisely
#eq(280)[$ c=125000/22489 <5.56. $]
In fact this minimizes that expression among symmetric functions on $Omega$ of integral one. For a perturbation of integral zero the linear term vanishes by (278) and the marginal identity. The quadratic term is at least $1-2a$ times the squared norm by Cauchy's inequality in each row, so equality requires zero perturbation.

The limiting profile itself reaches the edge of the region where we used integer rounding. We specify a smooth profile with strict margins on the next page. This optimization concerns (268) at the two fixed limiting lengths. It leaves open improvements from other lower estimates for the prime terms.
#pagebreak()
== An explicit profile with slack

Let $(U,V)$ have density $g_0$ and let $Z_1,Z_2$ be independent of each other and of this pair, with common probability density proportional to $exp(-1/(w(1-w)))$ on $0<w<1$, zero outside. Use $g$ equal to the density of
#eq(281)[#smallfrm[$ (s U+10^(-6)(1+Z_1), s V+10^(-6)(1+Z_2)), quad s=0.99995. $]]
It is smooth by convolution, with each coordinate below $0.379984$ and sum below $0.49998$. Thus in (257) we may take $a=0.37999$ and $b_0=0.12$.

Translation and averaging after dilation give $integral integral g^2<=s^(-2) integral integral g_0^2$ by convexity. Also $U<0.12$ implies $s U+10^(-6)(1+Z_1)<0.12$. Hence the mass of the first marginal in this strip is at least the old mass. Cauchy's inequality shows that the integral of its square there is at least the old value, since the old marginal was constant on the strip. Put $c=125000/22489$ as above. The coefficient of (276) before adding $2t$ is at most
#eq(282)[#smallfrm[$ c+(s^(-2)-1)(c+0.24(0.76c)^2)<5.5593<5.56. $]]
This proves (251) for the stated profile and finishes the proof of Theorem 18. #fin

For comparison, the constant density of integral one on the square $(0,1/4)^2$ has squared norm sixteen. Subtracting both full marginal square integrals leaves eight. Both calculations here are limiting calculations with the length restrictions imposed before applying the progression estimates.

The upper bound on the error in (251) is uniform for the full range of $Q$ in Theorem 18. For instance taking $Q=floor(2Z/(3 log L))$ gives $H simt log L$. A typical row then has order $L^2 log L$ starts.
#pagebreak()
== A test with a vanishing proportion of rows

We give a second consequence in which the threshold grows with $H$ but the required fraction of successful rows can tend to zero. Fix $lambda>0$ and $c_1>5.56/lambda^2$. Suppose $H$ tends to infinity within the range of Theorem 18. If at arbitrarily large scales
#eq(283)[$ abs(\{(q,b):S(q,b)>=lambda H\})/N >= c_1/H, $]
then for each fixed $0<d<lambda c_1-sqrt(5.56c_1)$, eventually at those scales
#eq(284)[$ T>d Z/H. $]
Indeed put $r=p H$ for the fraction $p$ of successful rows. If $t<=d/H$, (252) gives
#eq(285)[$ lambda r <=d+sqrt((5.56+2d/H)r)+o(1). $]
The function $lambda r-sqrt((5.56+2d/H)r)$ is increasing for $r>=c_1$ for large $H$, and its value at $c_1$ exceeds $d$ by a fixed margin. This proves the assertion. For example $lambda=1$, $c_1=6$ permit $d=0.2$.

The test is on signed sums on pairs of actual composites. It allows the successful rows to be selected after all scores have been evaluated. The estimate uses the cancellation in (265) and the diagonal comparison for the full collection of rows. A lower estimate for their number is still required.

As in the earlier comparison at (113), (253) and (283) would imply a quantitative lower bound on the number of twins. The strict excess in (247) remains the test in this paper requiring only a single pair.
#pagebreak()
== Why the choice of starting classes matters

Consider instead the rows $n equiv b "mod" q$ for the same indices $(q,b)$, zeroing the even starts. In this alternative sampling the half-row condition of (253) is impossible for all sufficiently large $X$, irrespective of the twin count.

Indeed if $2 divides q$ and $2 divides b$, the row vanishes. Let $p$ be a fixed odd prime. Rows with $p divides q$ and $b equiv 0$ or $-2 "mod" p$ have no twin pairs. Their total mean square, still divided by $N$, is $o(H)$. To prove this, repeat (265) with $m=n+p k r$ and $Q/p<r<=2Q/p$, restricting $n$ to either indicated class modulo $p$. Equation (263) applies to the modulus $p k$. The diagonal is bounded by $Q/N$ times
#eq(286)[$ sum_(n in I_2, p divides n(n+2)) v(n)^2=o(Z). $]
For (286), $v$ on this set is either zero or $U$. At $p divides n$ pair the divisors containing $p$ with those omitting it, giving the profile
#eq(287)[$ f(x,y)-f(x+t_p,y) $]
on divisors coprime to $p$. At $p divides n+2$ use the other coordinate. In the evaluation (269) omit the local factor at $p$, impose the one residue of density $1/p$ and use the difference profile. All its fixed derivatives are $O_p(1/L)$ by smoothness. The uniform derivative bounds following (275) give (286). Thus only $o(N)$ of these rows can meet the threshold.

For a fixed finite set of primes the fraction of remaining indices tends to the product of the allowed fractions. This follows by grouping $q$ modulo their product and summing with weight $q$. Already through seventeen this gives
#eq(288)[$ 3/4 product_(3<=p<=17, p " prime") (1-2/p^2)<0.497. $]
This proves the impossibility for the alternative sampling. Using $6b+5$ modulo $6q$ in (249) removes the losses at two and three.
#pagebreak()
== What a positive fraction of rows would imply

We can locate the strength of the test independently of the numerical constant. Suppose $H$ tends to infinity as in (283). For this choice of $Q(X)$ the following are equivalent.

- The upper limit of $T/Z$ is positive.
- For some fixed $lambda,c_2>0$, at arbitrarily large $X$ at least a fraction $c_2$ of the rows have $S>=lambda H$.

One direction follows immediately from (252) by division by $H$, since $t$ is bounded by the upper sieve. For the other we show
#eq(289)[$ EE(T(q,b)^2) ll H+H^2. $]
The diagonal is $t H$. For the other terms write the positive difference as $h=6k q$ as in (265). Both starts being twins requires primality at the four offsets $0,2,h,h+2$. The elementary upper sieve in dimension four gives the bound
#eq(290)[#smallfrm[$ ll X/L^4 w(h)w(h-2)w(h+2), quad
 w(r)=product_(p divides r)(1+20/p). $]]
Indeed sieve through $X^(1/100)$ with level $X^(1/2)$. The four residues at primes larger than five are distinct unless the prime divides $h(h-2)(h+2)$. The local correction to $1-4/p$ is bounded by $1+20/p$ at such primes. The smaller primes cost a fixed factor for an upper bound, and the rounding errors for squarefree moduli have size at most four to the number of their prime factors. This gives (290) uniformly by the upper-bound sieve [3]. The range has $h>=6$ so all the linear forms are distinct.

We have $w(6k q)<=w(6)w(k)w(q)$. For each fixed $k$ the averages over $q$ of the cubes of $w(q)$ and $w(6k q plus.minus 2)$ are bounded uniformly for $k<=X/Q$.

#pagebreak()
To verify this expand
#eq(291)[$ w(r)^3=sum_(d divides r) a_d, quad 0<=a_d<=mu(d)^2 C^(omega(d))/d $]
for an absolute $C$. For $6k q plus.minus 2$ the divisibility condition gives no solution unless $gcdop(d,6k)$ divides two. Otherwise there are at most two classes modulo $d$. The sum of $a_d/d$ is bounded by an Euler product and the sum of $a_d$ through $3X$ costs at most a fixed logarithmic power. Division by $Q$ absorbs the latter cost. The argument for $w(q)$ is the same. Hölder's inequality bounds the mean of the three factors by $O(w(k))$, and $sum_(k<=K) w(k) ll K$ follows from the analogous expansion to the first power.

The off-diagonal contribution to (289) is therefore
#eq(292)[$ ll X/(N L^4) Q X/Q ll H^2. $]
This proves (289). By (251) it also gives $EE(S^2) ll H^2$. On a sequence where $t>=t_0>0$, (250) implies $EE S>=3t_0 H/4$ eventually. The rows with $S<t_0 H/2$ contribute at most $t_0 H/2$ to this average. Cauchy's inequality on the remaining rows now gives a positive lower bound for their fraction. This proves the equivalence.

One can also let the required fraction tend to zero. For example (283) at $lambda=1$ asks only for $6/H$. A proof of that particular lower bound would be enough for infinitude. The equivalence just established explains why obtaining a fixed positive fraction at the same threshold would already imply a positive upper limit in the usual twin units.
#pagebreak()
= Finite centering and checks

At finite scales the first moment error in (250) can be appreciable. Use the exact centering
#eq(293)[$ E_X=Q/N sum_(n in I_5) v(n), quad S_0(q,b)=S(q,b)-E_X. $]
Equation (261) computes $E_X$ from divisor sums and single prime incidences without counting twin pairs. We have exactly $EE S_0=t H$, and replacing $S$ by $S_0$ in (251) reduces the left side by $E_X^2$. Consequently the sufficient tests also apply to $S_0$. The first-moment remainder in (252) becomes zero. The centered score uses global data in addition to its own row.

We checked (253) with $S_0$ at $X=2^j$, $Q=floor(X/(16 L^2))$. The columns give the exponent, the modulus parameter, the number of rows, lower and upper counts meeting the centered test, and the directly counted twin pairs.
#v(4pt)
#align(center)[#text(size:11.9pt)[#table(columns:6,align:right,stroke:none,inset:(x:6pt,y:4pt),
table.hline(),[$j$],[$Q$],[$N$],[Lower],[Upper],[$T$],table.hline(),
[12],[3],[15],[9],[9],[70],
[15],[18],[495],[269],[269],[355],
[18],[105],[16,590],[9,107],[9,110],[2,071],
[20],[341],[174,592],[96,274],[96,294],[6,965],
[21],[618],[573,195],[314,582],[314,635],[12,495],table.hline())]]
#v(5pt)
At the last scale $57.419<E_X<57.423$. Before centering, at least 569,959 rows met the numerical threshold, and the ratio of the raw average to $t H$ was between $5.26$ and $5.27$. These numbers illustrate the effect of the finite bias. They do not establish that the asymptotic estimates are effective on these dyads.

The rows overlap. The count of successful rows is an enumeration, with no interpretation as independent trials.
#pagebreak()
== Enclosing the finite scores

The upper tail integral of $g_0$ is explicit. Put $a=0.38$, $b=0.12$ and replace negative arguments by zero. For $0<=x,y<=a$ it equals
#eq(294)[#smallfrm[$ c/2 ((1/2-x-y)_+^2-(b-x)_+^2-(b-y)_+^2) $]]
plus
#eq(295)[#smallfrm[$ 2a c ((b-x)_+(a-y)+(a-x)(b-y)_+). $]]
Use zero if either argument exceeds $a$. The first term follows by removing the two parts of a right triangle beyond the square. The second uses the two rectangular strips in (278).

By (281) a lower evaluation of $f$ follows on using $(x-10^(-6))/s$ and $(y-10^(-6))/s$ in this tail, and an upper one on using $2 dot 10^(-6)$ in both places. The bounds use monotonicity in each coordinate and require no numerical integration. Reduce logarithms to $[1,2]$ by powers of two, and use the series on page 20 with 22 terms, bounding the remainder by $2w^45/(45(1-w^2))$ for $w=(x-1)/(x+1)$. Round each signed contribution outwards to multiples of $10^(-9)$.

For the singular series use the product through $P_0=2^22$, rounding down and up after each prime at scale $10^20$. The omitted factors lie between $1-1/(P_0-1)$ and one in product, by comparison with the sum of reciprocal squares over all integers beyond the cutoff. Use integer square roots to bound the threshold in (253).

For each pair of odd coprime divisors, accumulate contributions on its progression within $I_5$. Sum the lower and upper scores separately by residue, reversing bounds for subtracted terms. The checks include direct evaluation on the first 48 starts of each interval, independent trial division for the Möbius coefficients, and 20 exact checks of the off-diagonal change of variables in (265). No floating-point comparison decides any of the counts in the table.
#pagebreak()
= Progressions with no small prime in the modulus parameter

The concentration of the twin pairs themselves in a small fraction of the rows is a potential loss in (252). We address this by changing the moduli used for sampling. Continue to use the rows $6b+5$ modulo $6q$ in (249), including the factor six. Fix $D>0$ and assume $1<=H<=L^D$ as before. Use
#eq(296)[$ P_0=X/Q, quad calQ=\{Q<q<=2Q:P^-(q)>P_0\}. $]
Here $P^-$ means least prime factor. Put $R=abs(calQ)$, $N_R=sum_(q in calQ) q$ and average equally over the $N_R$ pairs $(q,b)$, writing $EE_R$ for this average. The normalizing $H$ stays as in (248).

*Theorem 20.* Without any lower assumption on $T$, the following estimates hold as $X$ tends to infinity:
#eq(297)[#smallfrm[$ EE_R((T(q,b)-T/q)^2)=(1+o(1)) R/N_R T, $]]
#eq(298)[#smallfrm[$ EE_R((S_0(q,b)-T/q)^2)<= (5.56+t+o(1)) H. $]]
The first formula means zero on both sides when $T=0$. Its error is uniform even for subsets of the twin pairs, using their own counts in (297). For the second formula $t=T/Z$ as in (248). The two deviations in (297)–(298) have mean product $o(H)$.

In particular, if $H$ tends to infinity, the fraction of these rows with $S_0>=H$ being at least $6/H$ on an unbounded sequence implies
#eq(299)[$ T>0.02 Z $]
eventually along it. This is stronger than the conclusion $T>0.2 Z/H$ of (284) for the corresponding test on all moduli. The samples are different. We do not infer the hypothesis here from the all-modulus calculations on page 91.
#pagebreak()
== The consequence of the variance bound

The rough moduli have
#eq(300)[#smallfrm[$ R simt Q V(P_0), quad N_R simt 3/2 Q^2 V(P_0),
 quad V(P_0)=product_(p<=P_0)(1-1/p). $]]
Here $P_0=X/Q$ lies between constant multiples of $L^2$ and $L^(D+2)$ as lower and upper bounds. Hence $R Z/N_R simt H$. Since $q>Q$, we have
#eq(301)[$ T/q <= (3/2+o(1))t H. $]
If $t<=0.02$ and the asserted fraction has $S_0>=H$, the left side in (298) is at least $(6 dot 0.97^2-o(1))H$. But $6 dot 0.97^2=5.6454>5.58$. This proves the implication once (298) is known.

More generally for fixed $c,lambda>0$, a proportion at least $c/H$ above $lambda H$ requires
#eq(302)[$ c(lambda-3t/2)_+^2<=5.56+t+o(1). $]
If $t$ has positive upper limit, there is some fixed $lambda>0$ for which the proportion above $lambda H$ tends to one on a subsequence with $H$ growing. Indeed if $t>=tau>0$ on that subsequence, every row has $T/q>=(3/4)tau H$. Take $lambda=tau/2$ in the lower-tail application of (298). Only a proportion $O_tau(1/H)$ can fail. Here and below $t$ is bounded by the ordinary upper sieve.

== The sampling calculation

The proof is an estimate for variance in arithmetic progressions. For background on the corresponding general-sequence problem see [14]. We give the details for (296), since the exclusion of small factors changes the frequencies sampled by the variance.

Write $n=6j+5$ on $I_5$. Use a sequence $a_j$ supported on $1<=j<=X$, extended by zero. Set
#eq(303)[$ A(alpha)=sum_j a_j ee(j alpha), quad ee(x)=exp(2pi i x). $]
#pagebreak()
For fixed $q$ the sum over its rows of the squared absolute differences from their own mean $A(0)/q$ is
#eq(304)[$ 1/q sum_(1<=h<q) abs(A(h/q))^2. $]
We prove a sufficient condition for the sum of (304) over $calQ$ to equal $(1+o(1))R norm(a)_2^2$.

On the circle let $calM_W$ be the union of intervals of radius $W/X$ around reduced rationals of denominator at most $W$, including zero. Assume for every fixed $B>0$, with $W=L^B$,
#eq(305)[$ integral_(calM_W) abs(A(alpha))^2 dt alpha
 =o(norm(a)_2^2/log L). $]
The zero sequence is allowed. It will also be useful to replace $norm(a)_2^2$ on the right by a bound $M_0>=norm(a)_2^2$, in which case the conclusion has additive error $o(R M_0)$.

For an integer $U>=1$ let
#eq(306)[$ K_U(alpha)=1/U abs(sum_(1<=j<=U) ee(j alpha))^2. $]
This nonnegative kernel has integral one and Fourier coefficients $(1-abs(k)/U)_+$. For $U=X,2X$ put
#eq(307)[$ D_U(alpha)=sum_(q in calQ) 1/q sum_(1<=h<q) K_U(alpha-h/q). $]
All frequencies of $abs(A)^2$ are strictly smaller than $X$ in absolute value. Hence the sum of (304) is exactly
#eq(308)[$ integral_0^1 abs(A(alpha))^2 (2D_(2X)(alpha)-D_X(alpha)) dt alpha. $]
For each fixed small $eta>0$ we will choose $B$ large enough that
#eq(309)[#smallfrm[$ D_U=R+O(eta R)+o(R) quad "off" calM_W, quad
 0<=D_U ll Q quad "on" calM_W. $]]
The implied constant on $eta R$ is absolute. Equations (300), (305) and Parseval then give the assertion by letting $eta$ tend to zero.
#pagebreak()
== A short upper and lower sieve for the moduli

We include a construction of the approximating divisor sums used in (309). Use the prime blocks
#eq(310)[$ P_0^(2^(-i-1))<p<=P_0^(2^(-i)), quad i>=0, $]
omitting empty blocks. The sum of $1/p$ in any block is bounded by an absolute constant $C$ by Mertens' estimate. For block $i$ use the even inclusion and exclusion sum $U_i$ through order $l_i=2k+2i$ in the indicators of prime divisibility, and denote the next elementary symmetric sum by $B_i$. For its avoidance indicator $A_i$,
#eq(311)[$ 0<=A_i<=U_i, quad 0<=U_i-A_i<=B_i. $]
Telescoping therefore gives the two weights
#eq(312)[$ product_i U_i - sum_i B_i product_(j!=i) U_j
 <=product_i A_i<=product_i U_i. $]
On expanding, either bound is a sum $sum_(d divides q) lambda_d$ with $abs(lambda_d)<=1$ and $d<=P_0^(4k+6)$. Indeed the blocks are disjoint, and the extra order can occur at only one block in each lower correction.

Take independent prime events with probabilities $1/p$. Each avoidance probability is at least $exp(-2 C)$, and the expectation of $B_i$ is at most $C^(l_i+1)/(l_i+1)!$. The sum over $i$ of these errors divided by their respective avoidance probabilities tends to zero with $k$. Independence across blocks and (312) imply that for fixed $k$ sufficiently large in terms of $eta$ both weights satisfy
#eq(313)[$ sum_d lambda_d/d=V(P_0)(1+O(eta)). $]
For example the ratio of the upper expectation to $V(P_0)$ is at most the exponential of that sum of relative errors. The subtracted expectation relative to the upper one is at most the same sum. Counting multiples in $Q<q<=2Q$ with these weights proves (300), also with the extra factor $q$ by summation. All endpoint errors cost at most $Q$ times a fixed logarithmic power for the weighted count.
#pagebreak()
== Frequencies outside the rational intervals

First include $h=0$ in (307). The resulting summand for each $q$ is nonnegative and equals
#eq(314)[$ 1+2 Repart sum_(1<=l<=U/Q) (1-l q/U)_+ ee(l q alpha). $]
Use (312) to bound the total from above and below. The constant term gives $Q V(P_0)(1+O(eta))+o(R)$ by (313). Put $D_0=P_0^(4k+6)$ and take $W=L^B$ so large that
#eq(315)[$ W>D_0 (2X/Q)^3 L^3. $]
For $d<=D_0$, $l<=U/Q$ and $alpha$ outside $calM_W$ we have $norm(d l alpha)_(RR/ZZ)> W/X$. Otherwise division by $d l$ would give one of the prohibited rational approximations. A geometric sum over multiples of $d$ and partial summation bound the individual nonconstant sums by $O(X/W)$. Their total is $O(D_0 (U/Q) X/W)=o(R)$.

To remove zero subtract $K_U(alpha) sum_(q in calQ) 1/q$. The kernel satisfies
#eq(316)[$ K_U(alpha) ll X (1+ X norm(alpha)_(RR/ZZ))^(-2). $]
Off the intervals this costs $O(X/W^2)=o(R)$. This proves the first assertion of (309).

== Frequencies near small rationals

Take $alpha=a/r+beta$, with $(a,r)=1$, $1<=r<=W$, $abs(beta)<=W/X$. We count the fractions in (307) within distance $J/X$ for $1<=J<=W$, allowing integer translations at the ends of the circle. The number, with multiplicities, is
#eq(317)[$ ll J Q^2/X. $]
To verify this, translate the numerator $h$ as necessary and put $m=r h-a q$. Then
#eq(318)[$ abs(m-r q beta)<=2r Q J/X. $]
#pagebreak()
If $m=0$, then $r divides q$. For $r=1$ the fraction is integral and was excluded. Otherwise $r>P_0$ by (296), so there are $O(Q/P_0+1)$ choices. This is acceptable since $P_0=X/Q$.

For $m!=0$ there are $O(r Q (abs(beta)+J/X))$ possible integers. Each specifies one class for $q$ modulo $r$. If $abs(beta)<=J/X$, use $O(Q/r+1)$ choices for this class. Otherwise (318) restricts the class to an interval of length $O(Q J/(X abs(beta)))$, giving
#eq(319)[$ O(1+Q J/(r X abs(beta))) $]
choices. Both bounds prove (317), since $r<=W$ and $W^2=o(Q)$. For $J>W$ the trivial bound $O(Q+J Q^2/X)$ suffices. By (315) this is also $O(J Q^2/X)$. Summing over dyadic distances using (316), with each fraction weighted by $1/q$, proves the second assertion of (309).

== The small rational intervals for twin pairs

For the indicator $a_j$ of any subset of the twin pairs on $I_5$, write $T'$ for its mass. We prove, uniformly in that subset, that
#eq(320)[$ integral_(calM_W) abs(A(alpha))^2 dt alpha
 ll_B T' (log L)^2/L^2. $]
The available small-modulus prime number theorem does not apply directly to a product of two prime indicators. Instead we majorize the support by a sieve excluding only primes larger than the denominators.

Use the frequencies
#eq(321)[#smallfrm[$ Gamma=\{a/r+k/X : 0<=a<r<=W, gcdop(a,r)=1,
 k in ZZ, abs(k)<=ceil(W)\}. $]]
These are distinct on the circle for large $X$ because $W^3=o(X)$. Their number is $O(W^3)$. For any real shift $xi$ we claim
#eq(322)[$ sum_(gamma in Gamma) abs(A(gamma+xi))^2
 ll_B X (log L)^2/L^2 T'. $]
#pagebreak()
Put $Y=X^(1/200)$ and use the square (215) with divisor limit $X^(1/10)$ on the primes $W<p<=Y$, replacing $N_n$ by $(6j+5)(6j+7)$. The density is still $2/p$ since the primes exceed three. This square is at least one on the required support. By (216)–(218) and Mertens' estimate the sum of this majorant over $1<=j<=X$ is
#eq(323)[$ ll X (log W)^2/L^2 + X^(1/5+o(1)). $]
In (218) the upper endpoint $Y$ is the twentieth root of the divisor limit, as needed.

Consider the Gram matrix of the exponentials at the frequencies (321), with the majorant as weight. For two distinct frequencies the inner product, after expanding the square, uses complete or partial progressions of step $d<=X^(1/5)$ coprime to both denominators. If the rational parts differ, the distance of their difference times $d$ from the nearest integer is at least $1/W^2$. The translations by $k/X$ change this by $O(W X^(-4/5))$. Thus a geometric sum costs $O(W^2)$ per progression.

If the rational parts coincide, the difference is $k'/X$ for a nonzero integer $abs(k')<=2ceil(W)$. Each progression on $1<=j<=X$ contains $X/d+O(1)$ terms. The numerator in the geometric sum is $O(abs(k')d/X)$ by periodicity, and the denominator is comparable with $abs(k')d/X$. This gives $O(1)$. The full interval of length $X$ in the Gram calculation matters here.

The total off-diagonal absolute row sum is therefore $O(W^5 X^(1/5+o(1)))$ by (217) and the divisor bound on the number of progressions per pair of divisors. This is negligible in (323). The bound for the quadratic form follows by $2 abs(z_i z_j)<=abs(z_i)^2+abs(z_j)^2$. It holds also on restricting the unweighted sum of squares to the support of $a_j$, since the majorant is nonnegative.
#pagebreak()
By duality the same operator bound applies to the sum of squared Fourier values of coefficients on that support. Multiplying those coefficients by $ee(j xi)$ does not change their squared norm $T'$. This proves (322). Integrate for $abs(xi)<=1/(2X)$, covering the intervals in $calM_W$ by (321). This gives (320). As $V(P_0)$ is comparable with $1/log L$, (320) is sufficient in (305). The variance conclusion of (308) proves (297).

== From the error to the composite scores

For the coefficient $v(6j+5)$ on $I_5$, the small denominator estimate (263) gives $A(alpha) ll_M X L^(-M)$ on $calM_W$ for every fixed $M$. Split by $j$ modulo $r$ and use partial summation on the real displacement of size at most $W/X$. Only fixed logarithmic powers are lost. Since the arcs have total length $O(W^3/X)$, the integral in (305) saves arbitrary logarithmic powers relative to $Z$.

Write $s_j$ for the individual composite score in (249), zero elsewhere, and $t_j'$ for the twin indicator on this list. By (262), $s_j=v(6j+5)+t_j'$ on the list. Therefore (320) and the preceding paragraph imply (305) for $s_j$ with the bound $M_0=O(Z)$ allowed there. The diagonal estimate follows from disjoint support, since
#eq(324)[$ sum_j s_j^2=sum_(n in I_5) v(n)^2-T <= (5.56+t)Z $]
eventually by (267)–(282), with strict slack. The same small-arc estimates hold for $s_j plus.minus t_j'$, with squared norm $O(Z)$. Polarization of (308) for these two combinations gives mean product $o(H)$ after centering each of the two row sums at its own modulus mean, since $sum_j s_j t_j'=0$.

At fixed $q$, the mean of $S_0$ differs from $T/q$ by
#eq(325)[$ (1/q-Q/N) sum_(n in I_5) v(n)=O_M(L^(-M)) $]
by (263). This change of center adds a negligible mean square and does not change the mixed mean with the centered twin count.
#pagebreak()
Using (308) and (324), we have in fact proved the more precise relation
#eq(326)[$ EE_R((S_0-T/q)^2)=R/N_R sum_j s_j^2+o(H). $]
Equations (300) and (324) now give (298). This proves Theorem 20. #fin

== A consequence for the distribution of scores

For $H$ tending to infinity one has
#eq(327)[$ EE_R((S_0/H - 3Q/(2q) t)^2)=o(1). $]
The difference between the two centers after division by $H$ is $t/(2q)$. Under the uniform distribution on these rows the modulus ratio $q/Q$ has limiting density $2u/3$ on $1<=u<=2$, by the same calculation as (300) on subintervals.

If $t$ tends to a positive limit $tau$ on a sequence, then, for fixed $lambda>0$, the limiting fraction with $S_0>=lambda H$ on that sequence is
#eq(328)[#smallfrm[$ 1/3 (max(1,min(2,(3tau)/(2lambda)))^2-1). $]]
Indeed the limiting event is $u<=3tau/(2lambda)$, whose boundary has zero measure. To justify the replacement, bound the error outside a fixed small neighborhood of the boundary by (327), then shrink the neighborhood. For $t$ tending to zero the same fraction tends to zero for each fixed positive $lambda$.

There is an important distinction between the two experiments. The proof of (283) averages over all $q$ in a dyad and does not restrict their factors. In (296) the moduli forming the sample avoid every prime through a growing power of the logarithm. For these moduli (302) at $lambda=1,c=6$ forces a positive upper limit of $T/Z$. The numerical checks of the earlier test cannot be transferred to this sampling rule. A lower bound of the required strength on either family of rows has yet to be obtained.
#pagebreak()
= Concentration when all moduli are retained

We return to the sampling in (248). We prove a bound on concentration that is weaker than (297) but still improves (284) for the test $lambda=1$, $c_1=6$. No condition on the distribution of the twins modulo small primes is assumed.

*Theorem 21.* For each fixed $0<epsilon<1$,
#eq(329)[$ EE(T(q,b)^2) ll_(epsilon,D) t H+t^(2-epsilon) H^2. $]
If $H$ tends to infinity and a fraction at least $6/H$ of these rows has $S_0>=H$ at arbitrarily large scales, then on those scales, for every fixed $delta>0$,
#eq(330)[$ T gg_(delta,D) Z H^(-1/2-delta). $]

*Proof.* Write $A$ for (303) on the indicator of the twin starts, and write $calT$ for the indices $j$ of those starts. If $T=0$ the moment assertion holds immediately. Summing the unrestricted version of (304), including zero, and grouping fractions by reduced denominator gives
#eq(331)[$ N EE(T(q,b)^2) <= 2 sum_(r<=2Q) 1/r sum_(a " mod " r)^* abs(A(a/r))^2. $]
Indeed for any reduced fraction the coefficient is at most $(1/r) sum_(Q/r<m<=2Q/r) 1/m <=2/r$.

For $1<=U<=X^(1/1000)$ we have
#eq(332)[$ sum_(r<=U) sum_(a " mod " r)^* abs(A(a/r))^2
 ll Z T log^2(2U). $]
To see this repeat (322) with just the rational frequencies, omitting the translations by $k/X$. Use primes $max(3,U)<p<=X^(1/200)$. The diagonal bound is $O(X log^2(2U)/L^2)$ and the entire off-diagonal absolute row sum is $O(U^4 X^(1/5+o(1)))$. This proves (332) also when $U$ grows faster than a logarithmic power.
#pagebreak()
For larger $U$ we use
#eq(333)[$ sum_(r<=U) sum_(a " mod " r)^* abs(A(a/r))^2 ll (X+U^2) T. $]
For completeness take disjoint circular intervals of length $1/(2U^2)$ about the fractions. Each point value of $abs(A)^2$ is bounded by its local mean plus the integral of the absolute derivative over the interval. The integrals sum to at most $2 norm(A)_2 norm(A')_2 ll X T$ by Parseval.

Set
#eq(334)[$ K=max(1,min(H^2,1/t)). $]
Apply (333) on dyadic intervals above $X^(1/1000)$, costing $O((X^(1-1/1000)+Q) T)=O(Q T)$ on the right of (331). Between $K$ and $X^(1/1000)$ use (332). The sum over dyads costs
#eq(335)[$ ll Z T log^2(2K)/K ll_epsilon Z^2(t^(2-epsilon)+t/H). $]
At the last interval truncate at the upper endpoint of (332). In the second inequality use boundedness of $t$ when $K=1$ and $log^2(2H^2) ll H$ when $K=H^2$.

== The small denominators

For $r<=K$ expand the square and sum the phases as Ramanujan sums. If $d$ is an integer write $tau_K(d)=sum_(j<=K,j divides d)1$, including every $j$ when $d=0$. Using $abs(c_r(d))<=gcdop(r,d)$ we obtain
#eq(336)[#smallfrm[$ sum_(r<=K) 1/r sum_(a " mod " r)^* abs(A(a/r))^2
 ll log(2K) sum_(n,m in calT) tau_K(n-m). $]]
Indeed expand the greatest common divisor as a sum of totients. For each divisor $j<=K$ of $n-m$ the remaining harmonic sum costs at most $1+log K$ after using $ph(j)<=j$.
#pagebreak()
For every fixed integer $k>=2$ and any $n in calT$,
#eq(337)[$ sum_(m in calT) tau_K(n-m)^k ll_(k,D) Z log^(C_k)(2K). $]
Expand the power into $k$ choices $d_i<=K$ and write $l=lcm(d_1,...,d_k)$. In the class $m equiv n "mod" l$ the two large primes $6m+5,6m+7$ avoid all prime divisors of $l$ since $l<=H^(2k)$ has only logarithmic size. The dimension-two upper sieve for these two forms in the progression gives a bound
#eq(338)[$ ll Z/l product_(p divides l)(1+10/p). $]
Indeed use the sifting limit $X^(1/100)$ and level $X^(1/2)$, with two excluded classes away from primes dividing $6l$. The omitted local factors at primes above three cost at most the product displayed. The rounding cost $X^(1/2+o(1))$ is negligible uniformly in this range.

The sum of (338) is at most $Z$ times an absolute constant times the product over primes $p<=K$ of
#eq(339)[$ 1+(1+10/p) sum_(j>=1) ((j+1)^k-j^k)/p^j=1+O_k(1/p). $]
Here $j$ is the largest exponent in the $k$ slots. This proves (337) by Mertens' bound.

Hölder's inequality on $m$, followed by summation on $n$, now bounds (336) by
#eq(340)[$ ll_(k,D) T^(2-1/k) Z^(1/k) log^(1+C_k/k)(2K). $]
Take $1/k<epsilon$. For $t<=1$ use $K<=1/t$ to absorb the logarithmic factor into $O_epsilon(t^(-(epsilon-1/k)))$. For $t>1$ use $K=1$ and boundedness of $t$. Together with (335) and (333), division by $N$ proves (329), since $Q T/N=t H$ and $Z^2/N asymp H^2$.
#pagebreak()
== A lower bound forced by rare successes

Under the hypothesis of (330) take $calA$ to be the rows meeting the threshold and put $p=abs(calA)/N$. By the triangle inequality on this set, (251) and (293),
#eq(341)[#smallfrm[$ sqrt(EE(T(q,b)^2)) >= H sqrt(p)-sqrt((5.56+2t) H)
 >= (sqrt(6)-sqrt(5.56+2t))sqrt(H). $]]
For $t$ below a sufficiently small positive constant the right side is a fixed positive multiple of $sqrt(H)$. By (329),
#eq(342)[$ 1 ll_(epsilon,D) t+t^(2-epsilon)H. $]
Either $t$ is bounded below by a positive constant or $t gg_(epsilon,D) H^(-1/(2-epsilon))$. Choosing $epsilon$ sufficiently small in terms of $delta$ gives (330). #fin

The same proof works for $lambda,c_1$ in (283) when $lambda sqrt(c_1)>sqrt(5.56)$. The improvement is in the number of twin pairs that the stated frequency would force. The argument does not supply that frequency.

== Larger finite intervals

The table on page 91 can be extended as follows, still taking $Q=floor(X/(16 L^2))$ and the centered half-row test (253).
#v(4pt)
#align(center)[#text(size:11.9pt)[#table(columns:6,align:right,stroke:none,inset:(x:5pt,y:4pt),
table.hline(),[$j$],[$Q$],[$N$],[Lower],[Upper],[$T$],table.hline(),
[22],[1,127],[1,905,757],[1,043,414],[1,043,666],[22,643],
[23],[2,062],[6,378,797],[3,507,065],[3,508,073],[41,608],
[24],[3,789],[21,536,676],[11,869,606],[11,873,576],[76,371],table.hline())]]
#v(5pt)
Use the same outward bounds as on page 92, now rounding signed contributions to multiples of $10^(-7)$ to keep intermediate integer sums in range. These are all-modulus calculations with $H$ near fourteen. They test neither the rough sample of (296) nor the growing-$H$ hypothesis of (330).
#pagebreak()
== The growing threshold on both samples

For the test at height $H$ take $Q=floor(X/L^3)$. Now $H simt 2 SS L/3$ tends to infinity. Compare the global centering in (293) with the per-modulus centering
#eq(343)[$ S_1(q,b)= S(q,b)-1/q sum_(n in I_5) v(n). $]
The latter has mean $T/q$ at every modulus. It is obtained without using the twin count in the centering. In (251) subtracting the per-modulus error mean can only reduce the left side. This also holds in (298) for the difference from $T/q$. Thus (299) and (330) both remain valid with $S_1$ in place of $S_0$.

Here are outward counts at this threshold. In each table the first column is $log_2 X$, the second the number of rows in the stated sample, and the remaining columns give lower and upper counts for $S_0>=H$ and then for $S_1>=H$.

*All moduli* $Q<q<=2Q$.
#align(center)[#text(size:11.1pt)[#table(columns:6,align:right,stroke:none,inset:(x:4pt,y:4pt),
table.hline(),[$j$],[$N$],[$S_0$ low],[$S_0$ high],[$S_1$ low],[$S_1$ high],table.hline(),
[22],[2,096,277],[945,255],[945,541],[1,101,538],[1,102,206],
[23],[6,428,385],[2,946,322],[2,947,216],[3,448,018],[3,450,254],
[24],[19,919,926],[9,226,210],[9,229,360],[10,812,303],[10,820,818],table.hline())]]

*Moduli without prime factors through* $X/Q$.
#align(center)[#text(size:11.1pt)[#table(columns:6,align:right,stroke:none,inset:(x:4pt,y:4pt),
table.hline(),[$j$],[$N_R$],[$S_0$ low],[$S_0$ high],[$S_1$ low],[$S_1$ high],table.hline(),
[22],[0],[–],[–],[–],[–],
[23],[45,131],[22],[22],[7,520],[7,538],
[24],[1,815,784],[482,643],[483,088],[632,337],[633,682],table.hline())]]
The three $Q$ values are $1182,2070,3644$. At the first scale $X/Q>2Q$, so the restricted sample is empty. At the other two, every retained modulus is prime. This last feature is specific to the finite scales.
#pagebreak()
The threshold fractions $6/H$ lie in the intervals
#eq(344)[#smallfrm[$ (0.4468,0.4469), quad (0.4275,0.4276), quad (0.4097,0.4098) $]]
in order of increasing $X$. With all moduli the lower counts for both scores exceed the required fraction in each experiment. For the two nonempty restricted samples even the upper counts for both scores fall short. In particular the restricted test is not a necessary condition for a positive twin count on an individual interval.

One source of sensitivity is the exact identity
#eq(345)[$ S_1-S_0=(1-(3Q+1)/(2q)) E_X. $]
At these finite scales the shift can be substantial on moduli near the upper endpoint. At $X=2^23$ every retained modulus satisfies $q>X/Q>4052$, although the whole interval of moduli begins at $2071$. Equation (325) shows that the difference in (345) is smaller than every fixed inverse logarithmic power for large enough $X$. That assertion gives no numerical accuracy at the three scales displayed here.

The counts use the enclosures of page 92, with the rounding unit of page 105. The sum of the single-site errors in the centering is enclosed before dividing by $q$ in (343). For the rational comparisons with $6/H$ we cross-multiply by the two outward bounds on $H$. No random sample of moduli is used.

The two variance estimates lead to different requirements for an arithmetic lower bound. In the whole family, a count of order $N/H$ above $H$ can include a concentration in special classes at small divisors of $q$. The proof of (329) bounds the size of that concentration using the number of divisors of differences. In the restricted family (297) shows that a positive proportion in the usual twin units would be necessary to reach the specified threshold. Neither variance inequality by itself provides a lower estimate on successful rows over unbounded scales.
#pagebreak()
= Removing the small denominators without discarding rows

The two samples on page 106 differ in two ways. A restriction on prime factors can change the sizes of the moduli that occur, and it changes which rational frequencies can recur across rows. We normalize for length and then remove the contributions of small denominators on the full sample. We keep all the hypotheses of (248), with $H$ tending to infinity.

Write $s_j$ for the single composite score supported on $6j+5 in I_5$ as on page 100. For $d>=1$ and an integer $b$ put
#eq(346)[$ C_d(b)=sum_(j equiv b "mod" d) s_j, quad
 P_d(b)=sum_(e divides d) mu(d/e) e C_e(b). $]
Thus $S(q,b)=C_q(b)$. For $A_s(alpha)=sum_j s_j ee(j alpha)$, orthogonality and Möbius inversion give
#eq(347)[$ P_d(b)=sum_(h " mod " d)^* A_s(h/d) ee(-h b/d). $]
The star requires a reduced fraction. For $d=1$ it gives just the constant component $C_1(0)$.

Set $K=floor(H^(3/2))$. We use the score
#eq(348)[$ S_2(q,b)=S_1(q,b)-1/q sum_(d divides q, 2<=d<=K) P_d(b). $]
This correction uses only the composite scores. As in (343), $S_1$ also uses a single global mean of (261), calculable from divisor terms and individual prime incidences. Every added component in (348) has mean zero on the $q$ rows. Thus the conditional mean of $S_2$ is still $T/q$.

The exact relation to the question in (247) is important. One has
#eq(349)[$ q S_2(q,b)=T+ sum_(d divides q, d>K) P_d(b). $]
In particular taking $K>=q$ would simply reconstruct the unknown count on each row. Here $K$ has logarithmic size while $q$ has order $X/(H L^2)$.
#pagebreak()
== A common threshold for the two samples

Use either of the following two conventions for $Y$ and the expectation $EE_*$.

- On the full set of rows take $Y=q S_2(q,b)/Z$, with the average in (248).
- On the restricted set (296) take $Y=q S_1(q,b)/Z$, with the average in (297).

*Theorem 22.* For either convention $EE_* Y=t$ exactly, and
#eq(350)[$ EE_* ((Y-t)^2) = (28/27+o(1)) 1/(H Z) sum_j s_j^2 + o(1/H). $]
In particular
#eq(351)[$ H EE_* ((Y-t)^2)<=28/27 (5.56+t)+o(1). $]
If a fraction at least $6/H$ has $Y>=1$ on arbitrarily large dyads, then on those dyads eventually
#eq(352)[$ T>0.018 Z. $]
In fact if $t<=0.018$, those rows would alone require
#eq(353)[$ 6(1-0.018)^2<=28/27 (5.56+0.018)+o(1). $]
The left side is $5.785944$ and the constant on the right is below $5.784593$.

This criterion uses the threshold $Z/q$ on the signed score. Equation (299) used the common threshold $H$. It also differs from (330) on the full sample by the subtraction in (348). The role of that subtraction is quantified in the proof.

== An identity for the removed part

At each $q$, the different reduced denominators give orthogonal functions of $b$ on the complete residue system. Hence
#eq(354)[#smallfrm[$ sum_(b " mod " q) abs(S_2(q,b)-T/q)^2
 = 1/q sum_(d divides q, d>K) sum_(h " mod " d)^* abs(A_s(h/d))^2. $]]
The right side plus the analogous sum over $1<d<=K$ gives the same expression on the left for $S_1$. No estimate is involved in this splitting.
#pagebreak()
== The large denominators

*Proof of Theorem 22.* First fix an interval $calI=(u Q,v Q]$ with $1<=u<v<=2$ fixed, and write $R_I$ for the number of integer moduli in the interval, with no restriction. We claim
#eq(355)[#smallfrm[$ sum_(q in calI) 1/q sum_(d divides q, d>P_0)
 sum_(h " mod " d)^* abs(A_s(h/d))^2
 =R_I sum_j s_j^2+o(Q Z), $]]
where $P_0=X/Q$. This is the unrestricted counterpart of the sampling argument of pages 95–100, with small reduced denominators removed.

Use the kernels (306) with $U=X,2X$. The density replacing (307) is
#eq(356)[#smallfrm[$ sum_(q in calI) 1/q sum_(0<=h<q, q/gcdop(q,h)>P_0)
 K_U(alpha-h/q). $]]
On the arcs in (305) it is $O(Q)$ by the proof of (317). Indeed the only use of the roughness of $q$ there was for an exact coincidence $m=0$. In (356) such a coincidence already has reduced denominator $r>P_0$. All other terms use the same count as in (319).

Away from these arcs first keep all fractions. The Fourier expansion (314) with $d=1$ gives $R_I+O((U/Q) X/W)$ for the sum over $calI$. Choose $W=L^B$ with $B$ sufficiently large in terms of $D$, in particular $W>P_0^4 L^3$. The omitted fractions have reduced denominator at most $P_0$. Each one with denominator $r$ occurs with total weight at most $2/r$, and the kernel there is $O(X/W^2)$ by (316). Thus the total omitted density is $O(P_0 X/W^2)=o(Q)$. The full error off the arcs is $o(Q)$.

Use (308) with these modified densities. The major-arc estimate on page 100 for $s_j$ is $o(Z/log L)$ and the total squared norm is $O(Z)$. This proves (355).
#pagebreak()
== The intermediate denominators

If $K<P_0$, the additional terms with $K<d<=P_0$ are negligible in (355). Indeed the summed weight per fraction is at most $2/d$. Write $A_s$ as the sum of the Fourier polynomials of the twin indicator and the signed error $v(6j+5)$ on the same list. The latter is $O_M(X L^(-M))$ at all these fractions by (263). There are only logarithmically many to a fixed power, so its squared contribution is $o(Q Z)$ after increasing $M$.

For the twin indicator apply (332) on dyadic intervals beginning at $K$. Its squared contribution is at most
#eq(357)[$ ll Z T log^2(2K)/K = o(Q Z), $]
since $T ll Z$, $Z/Q asymp H$ and $K=floor(H^(3/2))$. This reasoning also bounds the terms to be removed if $K>P_0$, since then the required denominators remain bounded by a fixed logarithmic power. The inequality $abs(x+y)^2<=2abs(x)^2+2abs(y)^2$ suffices when bounding the intermediate range. More precisely, for $K>P_0$ the lower endpoint in the bound is $P_0$ in place of $K$. Then
#eq(358)[$ H log^2(2P_0)/P_0 ll_D (log L)^2/L^2=o(1). $]
Consequently (355) holds with $K$ in place of $P_0$. More generally the proof permits any logarithmically bounded cutoff with $H log^2(2K)/K$ tending to zero.

On the restricted sample, take the original kernels of (307) and restrict $q$ to $calI$. The proof of (309) applies on this fixed interval with its own number of eligible moduli in place of $R$. The geometric sum bounds are uniform in the endpoints and the upper bound on the arcs can only decrease. The zero-frequency term is now the count of eligible moduli in this interval. Thus (355) holds there with all the nonconstant frequencies, with error $o(R Z)$ and the corresponding restricted count as coefficient.
#pagebreak()
== Weighting by the modulus

Let $calB$ be the chosen family of moduli and $M=abs(calB)$, $N_*=sum_(q in calB) q$. Use $S_i$ for the corresponding score, $i=2$ in the full family and $i=1$ for the restricted family. By (354) and the results on subintervals, for every continuous $w$ on $[1,2]$,
#eq(359)[#smallfrm[$ sum_(q in calB) w(q/Q) sum_(b " mod " q) abs(S_i(q,b)-T/q)^2
 = M integral_1^2 w(u) dt u sum_j s_j^2 + o(M Z). $]]
For step functions this follows by summation, since (300) also applies to each fixed subinterval. For continuous $w$ use uniform approximation by step functions and the $O(M Z)$ bound on the unweighted sum.

Take $w(u)=u^2$ and multiply by $Q^2/(N_* Z^2)$. Since $N_* simt 3M Q/2$ and $H simt 2Z/(3Q)$, the coefficient in (350) is
#eq(360)[$ (2/3)^2 integral_1^2 u^2 dt u = 28/27. $]
This proves (350). The remaining claims follow from (324) and (353). #fin

The same proof, by polarization with the twin indicator, shows that the part of $q T(q,b)$ with reduced denominators above $K$ has negligible mean product with the corresponding part of $q S_2(q,b)$ on the scale $Z^2/H$. The pointwise product of the two input sequences is zero, so its diagonal term vanishes. This is why an excess in the normalized scores must be tested against the full error scale.

For either sample, if $t$ tends to a limit strictly below one, the fraction with $Y>=1$ tends to zero by (351). The relevant issue is its rate of decay. In particular, a fixed positive fraction at this threshold on an unbounded sequence would already imply an upper limit of $t$ at least one.
#pagebreak()
== Finite comparison with a threshold depending on the modulus

Use $Q=floor(X/L^3)$ as on page 106. This time compare the scores to $Z/q$. In the following tables the left pair of bounds counts the rows with $q S_1>=Z$, and the right pair counts those with $q S_2>=Z$. The cutoff $K$ in (348) is respectively $49,52,56$ at $X=2^j$ for $j=22,23,24$.

*All moduli.*
#align(center)[#text(size:11pt)[#table(columns:6,align:right,stroke:none,inset:(x:3pt,y:4pt),
table.hline(),[$j$],[Rows],[$S_1$ low],[$S_1$ high],[$S_2$ low],[$S_2$ high],table.hline(),
[22],[2,096,277],[1,135,787],[1,136,545],[921,459],[924,782],
[23],[6,428,385],[3,558,491],[3,560,993],[2,864,605],[2,876,528],
[24],[19,919,926],[11,161,625],[11,171,334],[8,854,513],[8,902,207],table.hline())]]

*Restricted moduli in (296).*
#align(center)[#text(size:11pt)[#table(columns:6,align:right,stroke:none,inset:(x:4pt,y:4pt),
table.hline(),[$j$],[Rows],[$S_1$ low],[$S_1$ high],[$S_2$ low],[$S_2$ high],table.hline(),
[23],[45,131],[20,106],[20,133],[20,106],[20,133],
[24],[1,815,784],[805,260],[806,829],[805,260],[806,829],table.hline())]]
There is no restricted modulus at $j=22$. In both nonempty samples $K<P_0$, so (348) leaves the restricted rows unchanged. Comparing the lower and upper counts with (344), the full sample with $S_2$ falls short of $6/H$ at $j=22$ and clears it at the next two scales. The restricted sample with $S_1$ clears it on both nonempty intervals.

With the fixed threshold $H$, the same restricted sample fell short on both intervals. At the upper end of the modulus range $Z/q$ is smaller than $H$. The two comparisons are compatible. The finite observations do not establish the hypothesis of Theorem 22 at unbounded scales.
#pagebreak()
== Comparing nearby moduli

For each retained $q$ in (296) take a triple $(q-2,q,q+2)$ if both neighbors lie in $(Q,2Q]$, both exceed $X/Q$, and neither satisfies (296). At these two scales the middle modulus is prime and the neighbors are odd composites. Count the latter with multiplicity if they occur in more than one triple. We obtain six triples at $j=23$ and 216 at $j=24$.
#align(center)[#text(size:10.5pt)[#table(columns:7,align:right,stroke:none,inset:(x:3pt,y:4pt),
table.hline(),[$j$],[Position],[Rows],[$S_1$ low],[$S_1$ high],[$S_2$ low],[$S_2$ high],table.hline(),
[23],[Middle],[24,552],[10,842],[10,856],[10,842],[10,856],
[23],[Outer],[49,104],[29,127],[29,145],[22,107],[22,178],
[24],[Middle],[1,283,692],[569,310],[570,416],[569,310],[570,416],
[24],[Outer],[2,567,384],[1,516,458],[1,517,363],[1,148,737],[1,154,766],table.hline())]]

At $j=24$ the outer success fraction drops from between $59.06%$ and $59.11%$ to between $44.74%$ and $44.98%$. The middle fraction is between $44.34%$ and $44.44%$. Thus a large difference remains when the lengths alone are matched. Most of that difference disappears on subtracting the small-denominator components in this finite comparison.

For verification, enumerate the starts in $I_5$ in increasing order and use their indices beginning at zero. This translates every residue label by the same integer, preserving reduction to each divisor. In (348) the coefficient of $C_e$ in the sum being subtracted before division by $q$ is
#eq(361)[$ e sum_(2<=d<=K, e divides d, d divides q) mu(d/e). $]
Accumulate each $C_e$ on the grid of page 105, use (361) with the direction of each rounding bound chosen according to its sign, and compare $q S_i$ directly to the outward bounds on $Z$. The check on $K$ uses the integer square roots of the lower and upper integer parts of $H^3$. The overlap of the progressions is retained in all counts.
#pagebreak()
= The contribution of the constant term

For the full sample define
#eq(362)[$ R(q,b)=1/Z sum_(d divides q,d>K) P_d(b). $]
Here $K=floor(H^(3/2))$ as in (348), and the notation $R(q,b)$ is local to this section. This expression is computed entirely from pairs of composites. In the restricted sample use all $d>1$ in (362). In either convention the normalized score in Theorem 22 satisfies
#eq(363)[$ Y(q,b)=t+R(q,b), quad sum_(b " mod " q) R(q,b)=0. $]
In particular measuring the frequency with which $Y>=1$ can depend heavily on the constant term. We quantify this dependence and give a new profile for which the second moment of $R$ has an upper bound independent of $t$.

Use $Q=floor(X/L^3)$ in the following finite calculations. In the full sample let $r_X$ be the $ceil(6N/H)$-th largest value of $R(q,b)$, counting multiplicity. For $H>=6$ the success condition in Theorem 22 is exactly
#eq(364)[$ t>=1-r_X. $]
Both sides are real numbers. No assumption on ties is needed.

Here are bounds on the number of rows with $R>=1$ and on $r_X$ for the original profile (281). The first column is $log_2 X$.
#align(center)[#text(size:11.4pt)[#table(columns:5,align:right,stroke:none,inset:(x:5pt,y:4pt),
table.hline(),[$j$],[Rows],[Lower count],[Upper count],[$r_X$],table.hline(),
[22],[2,096,277],[11,257],[11,283],[$[0.0438,0.0447]$],
[23],[6,428,385],[30,212],[30,336],[$[0.0592,0.0602]$],
[24],[19,919,926],[84,016],[84,457],[$[0.0727,0.0740]$],table.hline())]]
At the last scale the success fraction of the full score exceeds $44%$, while the fraction for the remainder alone is below $0.43%$. The necessary value of $t$ for success on this sample is at least $0.9260$. That last number concerns this finite interval only.
#pagebreak()
== A larger support for the quadratic calculation

In §§20–24 replace (257) by the conditions
#eq(365)[$ 0<x,y<a, quad x+y<w, quad a=0.42, quad w=0.57 $]
on the compact support of a smooth symmetric density of integral one. Keep the definitions (258)–(262). We first justify the use of (269) for this larger support.

*Lemma 23.* For each fixed density in (365), the diagonal evaluation (269) holds under the factored-modulus estimate [7, Lemma 7 and §4].

*Proof.* In the two copies of $U$ use odd divisors $d_i,e_i$ for $i=1,2$. The moduli are
#eq(366)[$ D_1=lcm(d_1,d_2), quad D_2=lcm(e_1,e_2). $]
They must be coprime. The main term from the odd starts is the same as on page 83. We must justify replacing the simultaneous count by its density since $D_1 D_2$ may now exceed $X$.

Write $d_i=g d_i'$, $e_i=h e_i'$ with common divisors $g=gcdop(d_1,d_2)$, $h=gcdop(e_1,e_2)$. Each triple $(g,d_1',d_2')$ and $(h,e_1',e_2')$ has pairwise coprime, squarefree entries. Conversely these restrictions give the required common divisors and Möbius coefficients. They can be imposed with separated coefficients. Give each prime independently one of three colors, and require a separate color for each slot of the first triple, multiplying the coefficient on its entry $m$ by $3^(omega(m))$. Taking expectation gives exactly the coprimality indicator. Use independent colors for the second triple and keep coprimality across the two moduli in the inverse sum.

Work on dyads in the six factors. Assume that $D_1$ is the larger modulus in scale, interchanging positions if necessary. Let $u,v$ be the two modulus exponents and $l$ the smaller exponent of $e_1',e_2'$. We suppress errors of size $O(1/L)$ in comparing the dyadic and actual exponents.
#pagebreak()
The chosen slot is on the side with smaller modulus. From (365) we have
#eq(367)[$ u<=2a, quad u+v<=2w, quad l<=v/2. $]
Removing the slot of exponent $l$ leaves both first divisors and just one second divisor as an upper bound on the remaining product. For example if $e_1'$ is selected then
#eq(368)[$ (D_1 D_2)/(e_1')=D_1 e_2 <=d_1 d_2 e_2<=X^(a+w). $]
This identity retains the entire common factor $h$ in the unselected part. Consequently the three exponents needed for [7, (33)] satisfy
#eq(369)[$ u+v-l<=a+w=0.99<1, $]
#eq(370)[$ u+v+3l<=7/4 (u+v)<=7w/2=1.995<2, $]
#eq(371)[$ 3u+v+l<=3/2 (u+(u+v)) <=3(a+w)=2.97<3. $]
Thus the small losses from dyadic supports and from a factor of two in the odd restriction are harmless.

For completeness smooth the interval endpoints at width $X L^(-B)$, with $B$ fixed and sufficiently large. The cost in the original sum is bounded by Cauchy's inequality and fixed divisor moments, and that in the density by reciprocal sums of divisor powers. In the Poisson expansion separate the smooth factors by Fourier inversion as in [7, §4]. Each grouped coefficient is divisor-bounded, including the color factors, since each modulus has a bounded number of slots. The selected variable on the first side is one. Equations (369)–(371) give a power saving for the nonzero frequencies after including the Poisson prefactor. One may also count directly by rounding on boxes with $u+v<0.995$. All bounds are uniform in the colors. This proves the required density replacement. The quotient series calculation (271)–(275) is unchanged. #fin

The mean estimate (263) involves just one copy of $U$, so ordinary rounding suffices there. For (270) we continue to require $a+b_0<1/2$, with $b_0$ the length exponent of the shorter test.
#pagebreak()
== Keeping the prime pair in the square

For the coefficient sequence $s_j$ on composite pairs, use (267) on all odd starts and subtract the twin term once, since $v$ equals $-1$ there. More explicitly,
#eq(372)[#smallfrm[$ sum_j s_j^2 <= sum_(n in I_2,n " odd") U(n)^2
 -[P,G^2]-[G^2,P]+T. $]]
Here the odd-start convention of §18 is in force. We improve (268) on a prime input. Let $J$ be the shorter divisor test associated with $j$ as on page 82. Pointwise,
#eq(373)[$ G(m)^2 >= 2 G(m)J(m)-J(m)^2 + P(m)(1-j(0))^2. $]
At a prime, $G(m)=1$ and $J(m)=j(0)$, giving equality. When the input is composite the additional term vanishes. Thus both subtractions in (372) admit a contribution from the same unknown twin count.

Put $b=0.08$. For $0<b_0<b$ take the derivative of $j$ to approximate the constant $-d$ on $(0,b_0)$, with compact support in that interval. The value $j(0)$ then approaches $d b_0$. First take the upper limit in $X$ using (270) and Lemma 23, then approximate in squared norm and let $b_0$ increase to $b$. Boundedness of $t$ by the upper sieve permits this order of limits. For each fixed $d$ the resulting inequality is
#eq(374)[#smallfrm[$ 1/Z sum_j s_j^2 <= integral integral g^2 -4d integral_0^b rho(x) dt x
 +2b d^2 + (1-2(1-b d)^2)t+o(1). $]]
Equivalently take the upper limit of the left side after subtracting the displayed multiple of $t$. We use
#eq(375)[$ d=3.65, quad 1-2(1-b d)^2=-0.002528. $]
In particular the twin contribution can be dropped for an upper bound, without any assumption on its density.
#pagebreak()
== A profile giving a density-independent bound

On the region $Omega$ in (365) set
#eq(376)[$ g_0(x,y)=c (1+h ind_(x<b)+h ind_(y<b)), quad h=0.68, $]
and set $g_0$ to zero elsewhere. With $a,w,b$ as above,
#eq(377)[$ A=w^2/2-(w-a)^2, quad 1/c=A+2h a b. $]
Indeed $A$ is the area of $Omega$, and $a+b<w$. The first marginal on $[0,b)$ equals $m=c(a+h(a+b))$. The squared norm is
#eq(378)[$ I=c^2(A+4h a b+2h^2 b(a+b)). $]
Apply the smoothing (281) to this new density with the same $s=0.99995$. The shifted dilation stays inside (365), since $s a+2 dot 10^(-6)<a$ and $s w+4 dot 10^(-6)<w$. Also $s b+2 dot 10^(-6)<b$, so the smoothed marginal has mass at least $b m$ through $b$. Convexity as on page 86 gives
#eq(379)[$ I/s^2-4d b m+2b d^2 <5.137. $]

*Theorem 24.* With the profile just constructed, use the two conventions of Theorem 22. Then
#eq(380)[$ H EE_* (R(q,b)^2) <=5.328+o(1), $]
where the expectation is of the square. Consequently if the observed fraction with $Y>=1$ is at least $6/H$ on an unbounded sequence as in Theorem 22, then eventually there
#eq(381)[$ T>0.057 Z. $]
For the remainder alone the fraction with $R(q,b)>=1$ is at most $(5.328+o(1))/H$, regardless of $t$.

*Proof.* The proof of (350) applies since (263) holds and the squared mass is bounded by (374)–(379). Multiply $5.137$ by $28/27$ to get less than $5.328$. If $t<=0.057$, the indicated successes require $H EE_*(R^2)>=6(0.943)^2>5.328$, a contradiction for large $X$. The last claim follows by summing squares. #fin
#pagebreak()
== Checking the effect of the new profile

For the longer profile the following are outward counts in the full sample. The two middle columns count $Y>=1$, and the final two count $R>=1$. The parameters $Q=floor(X/L^3)$ and $K=floor(H^(3/2))$ are unchanged.
#align(center)[#text(size:11.5pt)[#table(columns:5,align:right,stroke:none,inset:(x:5pt,y:4pt),
table.hline(),[$j$],[$Y$ low],[$Y$ high],[$R$ low],[$R$ high],table.hline(),
[22],[905,668],[909,527],[5,106],[5,122],
[23],[2,817,406],[2,831,389],[14,880],[14,955],
[24],[8,703,177],[8,755,572],[44,140],[44,540],table.hline())]]
The corresponding intervals for the order statistic $r_X$ are
#eq(382)[#smallfrm[$ [0.0392,0.0401], quad [0.0529,0.0539], quad [0.0650,0.0662]. $]]
In particular the criterion on the largest interval requires $t>=0.9338$. As in the original calculation the full score misses at the first scale and succeeds on the next two. In the restricted sample, empty at the first scale, the counts for $Y>=1$ are between 19,737 and 19,772 at the second and between 792,468 and 794,243 at the third.

For the finite integrals in (294) replace the triangle length $1/2$ by $w$, and the two subtracted lengths by $w-a$. In (295) replace $2a$ by $h$, keeping the strip width $b$ of (376). For the remainder compute (361) including the divisor $d=1$ and subtract the resulting sum directly from $q C_q(b)$. This calculation needs no value of $T$. Bound the descending rank with the two enclosures for $H$ and round the ordinates outwards on a grid of width $10^(-4)$. The bounds at the indicated ranks lie strictly inside the positive part of the grid.

The order statistic quantifies the limitation of this test. The upper bound on its size prevents the nonconstant part from accounting for the required count. A lower bound on the full score must use information that also constrains its mean.
#pagebreak()
= A covariance with no constant component

The constant term in (363) makes a large contribution to the finite tests. We now use two different divisor cutoffs and take a covariance within each modulus. This comparison has single-pair precision. We first give an exact finite identity. Then we show that a simpler correction suffices asymptotically. Its error is proportional to the unknown number of pairs.

Let $Q$ be as in (248), so $X/Q$ is at most a fixed power of $L$. Index the starts by $i$ with $n_i=6i+5 in I_5$. For a sequence $x$ write $x(q,b)=sum_(i equiv b "mod" q) x_i$, and $x_("tot")=sum_i x_i$. Define
#eq(383)[#smallfrm[$ calC(x,y)=sum_(Q<q<=2Q) q sum_(b "mod" q)
 (x(q,b)-x_("tot")/q)(y(q,b)-y_("tot")/q). $]]
Only real coefficients are needed. This is an integer when both inputs are integer sequences. Its kernel, diagonal and off-diagonal form are
#eq(384)[$ K_(i j)=sum_(Q<q<=2Q) (q ind_(q divides i-j)-1),
 quad D=K_(i i)=Q(3Q-1)/2, $]
#eq(385)[$ calO(x,y)=sum_(i!=j) K_(i j) x_i y_j. $]
In contrast to the preceding row tests, adding a constant to all the row totals at each modulus leaves (383) unchanged.

Put $z_i=P(n_i)P(n_i+2)$, so $z_("tot")=T$. For $a=1/10$ and $b=1/5$ define
#eq(386)[$ G_c(m)=sum_(d divides m,d<=X^c) mu(d) quad (c=a,b). $]
These two sharp cutoffs are fixed before the factor lists are observed. They permit exact integer arithmetic. The formulas below also apply at finite real cutoff lengths below $X$, with the analytic conclusions using the specific exponents in (386).
#pagebreak()
For $n=n_i$, $m=n+2$, write
#eq(387)[$ s_(c,i)=(G_c(n)-P(n))(G_c(m)-P(m)), $]
#eq(388)[$ v_(c,i)=G_c(n)G_c(m)-P(n)G_c(m)-G_c(n)P(m). $]
Thus $s_c$ is supported on pairs of composites and $s_c=v_c+z$. Use a change in just the first factor of $s_a$:
#eq(389)[$ J=G_b-G_a, quad u_i=J(n)(G_a(m)-P(m)). $]
Here $J$ vanishes at primes. Let brackets on this section's inputs sum over $I_5$. Define
#eq(390)[$ A=G_a G_b, quad B=J G_b, $]
#eq(391)[#smallfrm[$ E_0=[A,A]-[P,A]-[A,P], quad E_1=[B,A]-[B,P]. $]]
The two diagonal identities are
#eq(392)[$ sum_i s_(a,i)s_(b,i)=E_0+T, quad sum_i u_i s_(b,i)=E_1. $]
In fact $(G_a-P)(G_b-P)=A-P$ since both profiles take value one on primes. Also $J(G_b-P)=B$.

*Proposition 25.* Put
#eq(393)[#smallfrm[$ B_0^* =D E_0+calO(s_a,v_b)+calO(v_a,s_b)-calO(v_a,v_b). $]]
Then exactly
#eq(394)[$ calC(s_a,s_b)-B_0^*=calC(z,z). $]
If $Q>=2$ and $(Q+1)(Q+2)>T$, this difference is strictly positive if and only if the interval contains a twin pair.

*Proof.* The off-diagonal difference is $calO(s_a-v_a,s_b-v_b)=calO(z,z)$. Use (392) for the diagonal. By (383) a zero on the right of (394) requires $z(q,b)$ constant in the residue for each $q$. In particular the two coprime numbers $Q+1,Q+2$ both divide $T$, which proves the assertion. #fin
#pagebreak()
== A correction using only separated prime positions

We replace the two off-diagonal terms involving composite indicators in (393) by using just the linear prime expressions in (388). Define
#eq(395)[$ B_0=D E_0+calO(v_a,v_b), quad B_1=D E_1+calO(u,v_b). $]
Every term on the right of (395) expands using divisibility conditions and at most two prime indicators. When there are two, the prime positions are separated by at least four, since
#eq(396)[$ abs(6(i-j)+h)>=4 quad (i!=j, quad h in \{-2,0,2\}). $]
The diagonal terms in (391) use at most one prime. In particular evaluating (395) by expansion requires no adjacent pair of prime indicators.

*Theorem 26.* For sufficiently large $X$,
#eq(397)[$ B_1<0, quad lambda=-B_0/B_1 ll_M L^(-M) $]
in absolute value for the coefficient, for every fixed $M>0$. With this choice, uniformly also when $T$ is small,
#eq(398)[#smallfrm[$ calC(s_a+lambda u,s_b)=calC(z,z)+O_M(Q^2 T L^(-M)). $]]
Consequently an exact sign criterion for infinitude is
#eq(399)[$ calC(s_a+lambda u,s_b)>0 $]
on an unbounded sequence of dyads. In fact the two covariances in (398) are both zero if $T=0$, and their ratio tends to one with arbitrary logarithmic precision along any sequence with $T>0$.

The zero constant mode in (383) is essential to the interpretation of this comparison. The two sequences being correlated have composite support. The coefficient in (397) depends on information at other gaps. Proving the sign at an externally fixed coefficient, even at zero, would need to account for this change.

We prove three estimates. The first controls the off-diagonal terms against arbitrary other coefficients. The second separates the two divisor cutoffs. The last bounds the variance of any nonempty set of starts from below.
#pagebreak()
== A uniform bound at each start

For each $x$ among $v_a,v_b,u$, every fixed $C,M>0$, every $k<=L^C$ and every interval $I'$ of the index variable we have
#eq(400)[$ sum_(i in I',i equiv r "mod" k) x_i ll_(C,M) X L^(-M). $]
Indeed this is the calculation of (263) with rectangular divisor ranges. Passing to $n_i$ gives a single progression modulo $6k$. The ordinary term has at most $X^(2b)$ divisor pairs. For a fixed common divisor with $6k$, the free harmonic Möbius sum still extends through at least $X^(a/2)$. Its reciprocal or reciprocal-totient main term vanishes by [7, (85)]. The interval errors for the mixed prime terms are covered by Bombieri–Vinogradov since the modulus is at most $6k X^b$. The assertion for $u$ follows by expanding the difference in (389). The mixed prime term on the first side is absent there because $J$ vanishes at primes.

For every fixed $i$ in the index set,
#eq(401)[$ abs(sum_(j!=i) K_(i j) x_j) ll_M Q^2 L^(-M). $]
In the part of (384) with $q divides i-j$, write $j=i+k q$ or $j=i-k q$ with $1<=k<=X/Q$. At each $k$ use (400) and partial summation for the factor $q<=2Q$. The cost is at most $O_A((X/Q) Q X L^(-A))$. Increase $A$ since $X/Q$ is at most a fixed logarithmic power. The term from the minus one in (384) costs $O_A(Q X L^(-A)+Q X^(o(1)))$ by (400) and the divisor bound for the single omitted input. This proves (401).

In particular, summing only over the indices of actual twins gives
#eq(402)[$ abs(calO(z,x)) ll_M Q^2 T L^(-M). $]
With a divisor-bounded sequence in place of $z$ the factor $T$ can be replaced by $X$ by ordinary divisor moments, increasing the accuracy first.
#pagebreak()
== Separated cutoffs on the diagonal

For odd $d$ put $w(d)=1/d$ or $1/ph(d)$. For either weight and every auxiliary integer $r<=X^2$,
#eq(403)[#smallfrm[$ sum_(d<=X^a,e<=X^b,gcdop(d e,6r)=1)
 mu(d)mu(e) w(lcm(d,e)) ll_M tau(6r)^C L^(-M). $]]
To see this, on squarefree integers define $h_w$ multiplicatively by $h_w(p)=1/w(p)-1$. Then
#eq(404)[$ w(lcm(d,e))=w(d)w(e) sum_(k divides gcdop(d,e)) h_w(k) $]
for squarefree $d,e$ coprime to six. At a fixed common divisor $k<=X^a$ in (404), the sum on the longer side includes the harmonic sum
#eq(405)[$ sum_(l<=X^b/k,gcdop(l,6r k)=1) mu(l) w(l). $]
Its endpoint exceeds $X^(b-a)$ or equals it. Apply [7, (85)] with arbitrary logarithmic saving. The shorter harmonic sum costs at most a logarithmic power, and $h_w(k) w(k)^2<=w(k)$ for squarefree $k$. This proves (403) after summing the divisor losses.

In $[A,A]$ and $[B,A]$ the two product lengths are at most $X^(a+b)$ on the second side and $X^(2b)$ on the first. The rounding errors cost at most $X^(a+3b+o(1))$. In the main term the two moduli must be coprime to each other and to six, and the density is one divided by six times the product of the moduli. Apply (403) with the first modulus as $r$ to the second side. The same calculation for $[P,A]$ and $[A,P]$ uses the reciprocal-totient weight and the fixed factor $1/ph(6)$. Bombieri–Vinogradov applies since $a+b<1/2$, with fixed divisor powers allowed. Therefore
#eq(406)[$ E_0 ll_M X L^(-M), quad E_1=-[G_b^2,P]+O_M(X L^(-M)). $]
#pagebreak()
Here $[G_b^2,P] gg X/L$. Indeed apply the same progression estimate since $2b<1/2$. Its multiplier of the ordinary prime count divided by $ph(6)$ is the quadratic form in (403) with both cutoffs $X^b$ and $w=1/ph$. Equation (404) expresses it as a sum of squares with nonnegative coefficients. For $X^b/2<k<=X^b$ the sum remaining after fixing $k$ contains only the unit. Keeping only these terms gives the lower bound
#eq(407)[#smallfrm[$ sum_(X^b/2<k<=X^b,gcdop(k,6)=1) mu(k)^2/k product_(p divides k)
 (1-1/(p-1)^2) gg 1. $]]
The product is bounded below by a positive absolute constant on this support. Squarefree integers prime to six have positive density by elementary inclusion and exclusion with square divisors. This proves the asserted lower bound. Equations (401) and (406) now imply (397).

== Precision for a single pair

For any zero-one sequence $z$ of total $0<T<=X$,
#eq(408)[$ calC(z,z) gg Q^2 min(T,Q) $]
when $Q$ is in the indicated range and $X$ is sufficiently large. For $T<=Q/2$ use $sum_b z(q,b)^2>=T$ in each term. For $T>Q/2$ the minimum at fixed $q$ is achieved by counts differing by at most one. With $theta_q$ the fractional part of $T/q$ this gives
#eq(409)[$ q sum_b (z(q,b)-T/q)^2 >= q^2 theta_q (1-theta_q). $]
For $Q<q<=2Q$ the derivative of $T/q$ in absolute value is at least $T/(4 Q^2)$. Thus the number of $q$ with $T/q$ within $eta$ of an integer is at most
#eq(410)[$ (T/Q+2)(1+8 eta Q^2/T). $]
Here $T/Q$ is at most a logarithmic power. Take $eta=1/200$. Fewer than half the moduli are excluded eventually. The remaining terms of (409) prove (408).
#pagebreak()
Expand (383) with the first sequence $s_a+lambda u$ and the second $s_b$. For the diagonal use (392). Off the diagonal insert $s_c=v_c+z$. The term without $z$ in this expansion, together with the diagonal correction, is $B_0+lambda B_1=0$. Consequently
#eq(411)[#smallfrm[$ calC(s_a+lambda u,s_b)=calC(z,z)+calO(z,v_a+v_b+lambda u). $]]
Apply (402) to obtain (398). If $T>0$, division by (408) loses at most a fixed logarithmic power because $T/Q<=X/Q$. If $T=0$ the identity is exact with both sides zero. This proves Theorem 26. #fin

== Finite checks and the sign at small scales

For exact integer arithmetic one can multiply (399) by $abs(B_1)$ whenever $B_1!=0$. We checked (394) and (411) by separate expansions at the following dyads. The first two columns are $log_2 X$ and $Q$. The last column gives the sign of the adjusted covariance in (399).
#align(center)[#text(size:11.5pt)[#table(columns:5,align:right,stroke:none,inset:(x:6pt,y:4pt),
table.hline(),[$j$],[$Q$],[$T$],[Sign of $B_1$],[Sign in (399)],table.hline(),
[12],[7],[70],[+],[−],
[15],[29],[355],[+],[+],
[18],[134],[2,071],[+],[+],
[20],[393],[6,965],[+],[+],
[21],[648],[12,495],[+],[+],
[22],[1,182],[22,643],[+],[+],table.hline())]]
All six denominators $B_1$ are positive in this finite calculation, the opposite of the eventual sign in (397). The cutoffs are tiny here. For example $G_a$ has only the unit term at all six scales after removing multiples of two and three. Thus these checks concern the algebra and do not certify the asymptotic approximation at the displayed lengths.
#pagebreak()
As a separate check, use each interval $(X,X+64]$ for $400<=X<1300$, requiring both inputs to lie in it. Use cutoff lengths three and seven, and $Q=4$. The interval contains at most eleven starts equal to five modulo six. Hence the size condition of Proposition 25 holds. Out of these 900 intervals, 177 contain no twin pair. The difference in (394) is zero on all 177 and positive on the remaining 723.

For comparison the coefficient (397) is undefined on 363 of the short intervals. Among the 516 positive-twin intervals with nonzero denominator, (399) is positive in 262, zero in 206 and negative in 48. On the 21 zero-twin intervals with nonzero denominator the adjusted covariance is zero. The short intervals test finite identities only. They are outside the dyadic asymptotic assertion.

== What remains after centering

The comparison on page 115 uses the constant term of the composite rows. In (399) the covariance omits that term exactly. The disjoint cutoffs are used on the same input to eliminate the large density contribution from the diagonal. For the correction in (395) the only products of two prime indicators have distinct, nonadjacent positions. The change of modulus on page 124 makes the remaining error small even relative to a single twin pair.

The two vectors in (399) are different. Positivity of a squared norm applies to $calC(z,z)$, and by itself gives only a non-strict bound. Nor can one force a strict inequality by varying the coefficient independently of (397). The required arithmetic step is to show that the two particular centered composite vectors have a strictly positive inner product on unboundedly many dyads. Such a proof would not require a lower bound of order $Z$ for their common signal.
#pagebreak()
= Sampling each rational frequency once

A reduced fraction of denominator $r$ occurs in (383) once for each multiple of $r$ in the modulus interval. We now remove the repetitions. For sequences supported in $1<=j<=X$ put
#eq(412)[$ A_x(alpha)=sum_j x_j ee(j alpha), quad Phi_Q=sum_(Q<q<=2Q) ph(q), $]
#eq(413)[#smallfrm[$ calP_Q(x,y)=sum_(Q<q<=2Q) sum_(h " mod " q)^*
 A_x(h/q) overline(A_y(h/q)). $]]
Here $ee(t)=exp(2pi i t)$. For real inputs the result is real, and for integer inputs it is an integer by Ramanujan summation. The diagonal coefficient is $Phi_Q simt 3Q^2/(2 zeta(2))$, by summing $ph(n)=n sum_(d divides n) mu(d)/d$.

The next estimate uses the two forbidden residue classes of the twin problem. It needs no hypothesis on the distribution of the surviving points. For background on the large sieve for sequences supported on integers without small prime factors, see [15, §11].

*Theorem 27.* Let $sqrt(X)<=Q<=X$. Suppose that $x_j$ can be nonzero only if
#eq(414)[$ p ∤ (6j+5)(6j+7) quad (3<p<=X^(1/200), p " prime"). $]
Then uniformly in these coefficients,
#eq(415)[#smallfrm[$ abs(calP_Q(x,x)-Phi_Q norm(x)_2^2)
 ll Q^2 ((log(2X/Q))/(log X))^2 norm(x)_2^2. $]]
The asymptotic consequence holds when $log(X/Q)=o(log X)$. For example if $X/Q$ is between one and a fixed power of $L$, the relative error for a nonzero sequence is $O((log L)^2/L^2)$.

In particular $x$ may be the indicator of any subset of the twin starts in §26, including a single start. On a sequence with no such starts the estimate reads zero on both sides. We give the proof because uniformity in the size of the subset is useful for the sign test.
#pagebreak()
== The energy near rational points

Write $calM_W$ for the arcs of (305), with radius $W/X$ and denominators through $W$. For $2<=W<=X^(1/1000)$ one has
#eq(416)[$ integral_(calM_W) abs(A_x(alpha))^2 dt alpha
 ll ((log(2W))/L)^2 norm(x)_2^2. $]
The proof of (320) gives this conclusion for the entire stated range. In detail, apply the square (215) to primes between $max(3,W)$ and $X^(1/200)$ with divisor cutoff $X^(1/10)$. Its diagonal on the translated frequencies (321) is
#eq(417)[$ ll X ((log(2W))/L)^2 + X^(1/5+o(1)). $]
For two distinct rational centers the geometric sums after expansion cost $O(W^2)$ per progression. Indeed the progression step is coprime to both denominators. The perturbation of the phase difference times that step is $O(W X^(-4/5))=o(W^(-2))$. At the same rational center the geometric sum with a nonzero difference of translations costs $O(1)$, as on page 99. Thus the off-diagonal absolute row sum in the Gram calculation is at most
#eq(418)[$ O(W^5 X^(1/5+o(1))). $]
It is absorbed in the first term in (417). By duality, for arbitrary coefficients on the allowed positions, the sum of squares on the translated grid costs at most the bound in (417) times $norm(x)_2^2$. Integrate the common real translation through an interval of length $1/X$ centered at zero to get (416).

== A kernel for the reduced fractions

For $U=X,2X$ use the Fejér kernel of (306). Define
#eq(419)[$ B_U(alpha)=sum_(Q<q<=2Q) sum_(h " mod " q)^* K_U(alpha-h/q). $]
The same reproducing identity as in (308) integrates $abs(A_x)^2$ against $2 B_(2X)-B_X$ to give $calP_Q(x,x)$. In contrast with (307) the terms have no factor $1/q$.
#pagebreak()
The reduced fractions are separated on the circle by at least $1/(4Q^2)$. Hence (316), summed on successive dyadic distances beginning at $1/X$, gives
#eq(420)[$ B_U(alpha) ll Q^2+X ll Q^2. $]
We need a more precise estimate away from the small rationals. Write $R=X/Q$. For $16R^2<=W<=X^(1/1000)$ we claim
#eq(421)[$ abs(B_U(alpha)-Phi_Q) ll Q^2 R/sqrt(W)
 quad (alpha ∉ calM_W). $]

*Proof.* Let $F_m(alpha)$ be the sum of $K_U(alpha-h/m)$ over all $0<=h<m$, including zero. Inclusion and exclusion gives
#eq(422)[$ B_U=sum_(l<=2Q) mu(l) sum_(Q/l<m<=2Q/l) F_m. $]
Truncate the outer sum at $J=floor(sqrt(W)/R)$. By the Fourier formula
#eq(423)[#smallfrm[$ F_m=m+2m Repart sum_(1<=k<U/m) (1-k m/U) ee(k m alpha), $]]
the error in the constant term from truncation is $O(Q^2/J)$, using $sum_(Q/l<m<=2Q/l) m ll (Q/l)^2$ for $l<=2Q$.

When $l<=J$ the nonzero frequencies have $k<=2R l<=W$. Outside $calM_W$ we have $norm(k alpha)_(RR/ZZ)>W/X$. Partial summation on $m$ gives cost $O((Q/l)X/W)$ for each $k$. In this calculation $m(1-k m/U)_+$ has total variation $O(Q/l)$ on the interval. Summing the resulting bounds over $k$ and $l$ costs
#eq(424)[$ ll J X^2/W. $]
It remains to control the discarded kernels. Taking absolute values on $mu(l)$ before grouping equal fractions can lose a logarithm here.
#pagebreak()
For a reduced fraction of denominator $r$, its multiplicity in the tail of (422), with sign, is
#eq(425)[$ c(r)=sum_(J<l<=2Q/r) mu(l)
 (floor((2Q)/(r l))-floor(Q/(r l))). $]
This is zero for $r>2Q/J$. Uniformly on its support,
#eq(426)[$ abs(c(r)) ll Q/r. $]
Indeed the untruncated expression is $ind_(Q<r<=2Q)$ by divisor inversion. The sum up to $J$ costs $O(Q/r+J)$ since $sum_(l<=J) mu(l)/l=O(1)$. The last fact also follows directly by dividing $sum_(l<=J) mu(l) floor(J/l)=1$ by $J$. On the support $J<=2Q/r$, giving (426).

For $r<=W$ each kernel costs $O(X/W^2)$ away from $calM_W$, giving total cost $O(Q X/W)$. For a dyad $V<r<=2V$ above $W$, the spacing argument of (420) and (426) bound the contribution by
#eq(427)[$ ll Q/V (V^2+X). $]
These bounds sum to $O(Q^2/J+Q X/W)$. Together with (424) and the constant term estimate this proves (421). #fin

== Proof of Theorem 27

Set $W_0=16 R^2$ and $W_1=X^(1/1000)$. If $W_0>W_1$ the right side of (415) is at least an absolute positive constant times $Q^2 norm(x)_2^2$ for sufficiently large $X$, so (420) suffices. Otherwise use (416) and (420) inside $calM_(W_0)$. In successive shells between $calM_W$ and $calM_(2W)$, double $W$ starting at $W_0$, truncating the last shell at $W_1$. By (416) and (421) the cost on each shell, divided by $Q^2 norm(x)_2^2$ for nonzero $x$, is
#eq(428)[$ ll R/sqrt(W) ((log(4W))/L)^2. $]
#pagebreak()
The sum of (428) is $O((log(2R)/L)^2)$ by geometric decay. Beyond the last shell use (421) with $W_1$ and Parseval. The remaining cost in the same units is at most a constant times $R/sqrt(W_1)$. For $R<=W_1^(1/4)$ this is at most $W_1^(-1/4)$, and for larger $R$ use $R/sqrt(W_1)<=1/4$ and $log(2R) gg L$. This proves (415). #fin

== An exact comparison without repeated fractions

Let $calO_Q^*$ be the off-diagonal part of (413). Its coefficient at $i!=j$ is
#eq(429)[$ K_(i j)^*=sum_(Q<q<=2Q) c_q(i-j)
 = sum_(d divides abs(i-j)) d sum_(Q/d<l<=2Q/d) mu(l), $]
where $c_q$ denotes the Ramanujan sum, distinct from the multiplicity in (425). Use the sequences and the scalar $E_0$ from (387)–(392). Put
#eq(430)[#smallfrm[$ B^*=Phi_Q E_0+calO_Q^*(s_a,v_b)+calO_Q^*(v_a,s_b)-calO_Q^*(v_a,v_b). $]]
Then exactly
#eq(431)[$ calP_Q(s_a,s_b)-B^*=calP_Q(z,z). $]
This is (394) with the new kernel. Its proof uses only the constant diagonal and the expansion off the diagonal.

If the number of distinct reduced fractions $Phi_Q$ exceeds the difference of the largest and smallest allowed indices, then the right side is strictly positive for every nonempty set of twin starts. In fact the corresponding polynomial in $ee(alpha)$, after removing its lowest possible power, has degree at most that difference. Vanishing at all the fractions would force the zero polynomial. For $Q>=sqrt(X)$ and sufficiently large $X$ this degree condition holds, since the index difference is at most $X/6$ and $3/(2 zeta(2))>1/6$.
#pagebreak()
= A relative estimate for the composite covariance

For this section restore the range $1<=H<=L^D$ from (248), with $D$ fixed, so $X/Q$ has logarithmic size. Write
#eq(432)[#smallfrm[$ B_0'=Phi_Q E_0+calO_Q^*(v_a,v_b), quad
 B_1'=Phi_Q E_1+calO_Q^*(u,v_b). $]]
As in (395), the products of two prime indicators found by expanding these corrections involve prime positions separated by at least four. The prime values on the diagonal are used only in the single-site sums of (391).

*Theorem 28.* For sufficiently large $X$, $B_1'<0$. Put $lambda'=-B_0'/B_1'$. For every fixed $M>0$, $abs(lambda') ll_M L^(-M)$ and
#eq(433)[#smallfrm[$ calP_Q(s_a+lambda' u,s_b)
 =calP_Q(z,z)+O_M(Q^2 T L^(-M)). $]]
In particular,
#eq(434)[#smallfrm[$ 1/Phi_Q calP_Q(s_a+lambda' u,s_b)
 = T (1+O_D((log L)^2/L^2)). $]]
The error in this last comparison vanishes if the interval has no twin pairs. For nonzero $T$ it is a relative estimate, even if $T$ stays bounded.

== An average over auxiliary moduli

*Proof.* We need a version of (400) on a larger range because of the divisor $d$ in (429). Put $delta=1/100$. For $x=v_a,v_b$ or $u$ and each fixed $M>0$,
#eq(435)[#smallfrm[$ sum_(k<=X^(2delta)) max_(r " mod " k) max_(I')
 abs(sum_(i in I',i equiv r "mod" k) x_i) ll_M X L^(-M). $]]
The intervals $I'$ are inside the index interval for the starts. Recall that $x_i$ here is a signed divisor expression, with at most one individual prime per summand.
#pagebreak()
For the ordinary divisor term work in the corresponding class modulo $6k$ in the original input variable. The rounding errors cost at most $O(X^(2b+2delta))$ in total. In the main term separate $h=gcdop(d,6k)$ for the first divisor. Its free harmonic sum has upper endpoint at least $X^a/(6k)$, which exceeds $X^0.07$ eventually. The coprimality with the other divisor is imposed in the auxiliary integer of [7, (85)]. As in (264), the remaining reciprocal factors include $1/(6k)$, with the common divisors of $6k$ fixed, and the reciprocal of the free part of the other divisor. Fixed powers of their divisor functions and the choices of common divisors therefore cost only logarithmic factors in the sum over $k$.

In the prime terms a nonunit prime class modulo $6k$ gives no primes. For the other classes use moduli $m=lcm(6k,e)<=6X^(2delta+b)$, where $e$ is the divisor at the opposite position. The number of pairs $k,e$ giving any such $m$ is at most $tau(m)^2$. The endpoint and residue maxima are covered by [7, (103)]. The reference term at $e=h j$, with $h=gcdop(e,6k)$, has denominator $ph(6k)ph(j)$. Admissibility depends only on $h$ once $(j,6k)=1$ is imposed. The harmonic zero and the same lower bound for the endpoint give the required saving by (85) of [7]. This proves (435).

== Switching after divisor inversion

We claim that, uniformly in a fixed start $i$,
#eq(436)[$ abs(sum_(j!=i) K_(i j)^* x_j) ll_M Q^2 L^(-M). $]
First take $d<=Q X^(-delta)$ in (429). The prime number theorem for the Möbius function gives
#eq(437)[$ abs(d sum_(Q/d<l<=2Q/d) mu(l)) ll_A Q L^(-A) $]
for arbitrary fixed $A$. The sum of $tau(abs(i-j)) abs(x_j)$ over $j!=i$ is $O(X L^C)$ uniformly by Cauchy's inequality and divisor moments. This part is satisfactory since $X/Q$ costs only a fixed logarithmic power.
#pagebreak()
For $d>Q X^(-delta)$ one has $l<=2X^delta$. With $l$ fixed write $j=i plus.minus k d$, so $1<=k<=X l/Q<=X^(2delta)$ eventually. The permitted range of $d$ is an interval, taking account of the index endpoints and both lower bounds on $d$. Partial summation for the weight $d$ and summation on $k$ bound the cost at this $l$ by
#eq(438)[$ ll_A Q/l X L^(-A) $]
by (435). Summing over $l$ gives (436). Although $k$ may be much larger than a logarithmic power, the use of (435) gives this estimate without multiplying by its range.

As in (402), summing (436) over twin starts costs at most $O_M(Q^2 T L^(-M))$. Against divisor-bounded coefficients the factor $T$ can be replaced by $X$. In view of (406)–(407) we obtain
#eq(439)[$ B_0' ll_M Q^2 X L^(-M), quad -B_1' gg Q^2 X/L. $]
Now expand the left side of (433) as in (411). The exact remaining error is
#eq(440)[$ calO_Q^*(z,v_a+v_b+lambda' u). $]
This proves (433). Equation (415) applied to the twin indicator proves (434), since each of its supported positions satisfies (414). #fin

== Consequence for small counts

If $T=o((L/log L)^2)$, the nearest integer to the left side of (434) is $T$ for all sufficiently large such intervals. There is no effective lower limit on $X$ asserted here. More generally, with no growth condition on $T$ the exact sign question is
#eq(441)[$ calP_Q(s_a+lambda' u,s_b)>0 $]
on arbitrarily large intervals. As in (399) it suffices to show nonvanishing, since a negative sign is excluded for sufficiently large $X$. A large positive prime-pair density is unnecessary for this test.
#pagebreak()
== A congruence and its limitation

For a prime modulus $p$ let $Z_r=sum_(i equiv r "mod" p) z_i$. The part of the right side of (431) from this single modulus is
#eq(442)[$ p sum_(r "mod" p) Z_r^2 -T^2 equiv -T^2 "mod" p. $]
This follows by subtracting the zero frequency from the complete sum. It would be enough to find a nonzero residue on the left side of the exact comparison at one prime, applying the same restriction to all the terms of (430) and to its diagonal. However the congruence itself does not force such a residue. Modulo $p$ it determines just the negative square of the missing total. Even varying the two cutoffs does not change (442).

For composite $q$ the same issue is visible from
#eq(443)[#smallfrm[$ sum_(h " mod " q)^* abs(A_z(h/q))^2=
 sum_(d divides q) mu(q/d) d sum_(r " mod " d) (sum_(i equiv r "mod" d) z_i)^2. $]]
Thus the absence of all twin pairs is consistent with every divisibility identity in this calculation. For (441) the remaining problem is the sign of an inner product of distinct composite vectors. Strict positivity of the corresponding norm would itself require a nonempty set of twin starts.

== Finite comparisons

The table uses the same intervals and cutoffs as page 127. The last column is the sign in (441), with $B_1'$ nonzero in all six cases. The exact comparison (431) instead gives the positive integer in the fourth column.
#align(center)[#text(size:11pt)[#table(columns:5,align:right,stroke:none,inset:(x:6pt,y:3pt),
table.hline(),[$j$],[$Q$],[$Phi_Q$],[$calP_Q(z,z)$],[(441)],table.hline(),
[12],[7],[46],[3,340],[+],
[15],[29],[758],[259,656],[−],
[18],[134],[16,366],[28,462,270],[+],
[20],[393],[140,748],[798,795,494],[+],
[21],[648],[382,842],[3,879,813,098],[+],
[22],[1,182],[1,274,412],[23,526,427,674],[+],table.hline())]]
#pagebreak()
For the 900 short intervals of page 128 use $Q=6$ and cutoff lengths three and seven. There are 34 reduced fractions of denominators seven through twelve. The degree condition after (431) holds on each interval. The exact difference in (431) was positive on the 723 intervals containing twins and zero on the other 177.

For the simpler correction, 165 positive-twin intervals had zero denominator. Of the other 558 positive-twin intervals, 258 gave positive sign, 203 gave zero and 97 gave negative sign. Of the 177 intervals without twins, 150 had zero denominator and the remaining 27 gave zero covariance. The asymptotic sign test therefore cannot be treated as a finite identity.

All the comparisons can be made using integer arithmetic. For each $d<=2Q$ multiply the inner product of the two vectors of class totals modulo $d$ by
#eq(444)[$ d sum_(Q/d<l<=2Q/d) mu(l) $]
and add. The calculation applies to the whole form including the diagonal. Its diagonal coefficient is checked independently by summing $ph(q)$. The exact and simplified corrections are computed before constructing the twin indicator as a check. Clearing the denominator with its sign retained gives the last column on page 137.

== Scope of the estimate

Equation (415) rules out loss of a large fraction of the squared norm through omission of the repeated frequencies in the stated near-linear range of moduli. Equation (436) controls the mixed contribution per possible start. In particular an estimate for the size of the twin population has not been used to justify the precision in (434). A proof of infinitude still requires an independent reason why the two composite vectors in (441) cannot remain orthogonal.
#pagebreak()
= One squarefree modulus

The degree condition following (431) uses many fractions. For the exact comparison one can instead use the forbidden residue classes of the prime pairs. This gives a statement at every squarefree modulus in a specified range, without averaging over its size.

*Theorem 29.* Let $q>1$ be squarefree, with every prime factor $p$ satisfying $3<p<=X$. Put
#eq(445)[$ calA_q=\{r " mod " q:gcdop((6r+5)(6r+7),q)=1\}. $]
For a complex vector $x$ supported on $calA_q$ we have
#eq(446)[#smallfrm[$ 2^(omega(q)) sum_r abs(x_r)^2
 <=sum_(h " mod " q)^* abs(sum_r x_r ee(h r/q))^2
 <=q sum_r abs(x_r)^2. $]]
Both constants are attained. In particular, if the interval contains at least one twin pair, then
#eq(447)[$ A_z(h/q)!=0 quad "for every" h " with " gcdop(h,q)=1. $]
Here the restriction on $p$ ensures that neither prime in any such pair equals $p$.

*Proof.* For a single prime $p$ the allowed residues omit the distinct roots of the two linear forms. With no normalization in the Fourier sum, the matrix of the middle quadratic form on these $p-2$ coordinates is
#eq(448)[$ p I_(p-2)-bold(1) bold(1)^top. $]
The vector of ones has eigenvalue two, and its orthogonal complement has eigenvalue $p$. The Chinese remainder theorem identifies the allowed classes at $q$ with the product of the local sets. The frequency indices coprime to $q$ correspond to independently chosen nonzero local frequencies, up to multiplication by fixed units. Thus the matrix for $q$ is the tensor product of (448). Taking a tensor product of the local eigenbases proves (446), including sharpness.
#pagebreak()
Apply (446) to $x_r=sum_(i equiv r "mod" q) z_i$. For a nonempty set of twins these nonnegative integer counts are not all zero. Hence at least one primitive Fourier value is nonzero. The polynomial $sum_(r=0)^(q-1) x_r t^r$ has rational coefficients and all the primitive $q$th roots of unity are conjugate over the rationals. If the polynomial vanished at any one of them it would vanish at all of them by irreducibility of the cyclotomic polynomial. This proves (447). #fin

== Exact comparison at a single frequency

Fix a reduced fraction $alpha=h/q$ as in Theorem 29. Define
#eq(449)[#smallfrm[$ B_alpha(x,y)=Repart (A_x(alpha) overline(A_y(alpha))),
 quad O_alpha(x,y)=B_alpha(x,y)-sum_i x_i y_i $]]
for real sequences. In the notation of (387)–(392) put
#eq(450)[#smallfrm[$ D_alpha=E_0+O_alpha(s_a,v_b)+O_alpha(v_a,s_b)-O_alpha(v_a,v_b). $]]
The same expansion as in (394) gives
#eq(451)[$ B_alpha(s_a,s_b)-D_alpha=abs(A_z(alpha))^2. $]
Consequently the left side is strictly positive at one fixed admissible fraction if and only if $T>0$. For instance one may always take $alpha=1/5$ for $X>=5$. The sum over all reduced numerators is at least
#eq(452)[$ 2^(omega(q)) max(T,T^2/abs(calA_q)), $]
by integrality and Cauchy's inequality applied to the class totals.

This comparison uses the mixed off-diagonal correction (450). It does not justify applying the simpler correction (432) at a single frequency. In particular the argument excludes cancellation among existing prime pairs at a primitive root. It leaves open the possibility that all the class counts vanish. Establishing a strict inequality on the left of (451) on arbitrarily large intervals still requires information beyond the local exclusions.
#pagebreak()
#set text(size:11.8pt)
#set par(spacing:0.83em)
#heading(level:1,numbering:none)[References]

\[1\] Twin Prime Project. _Centering at successive prime factors._ Paper 28, 2026. See especially pp. 42–53, 73–74, 93 and 202–212.

\[2\] J. Maynard. _Primes in arithmetic progressions to large moduli II. Well-factorable estimates._ #refu("https://arxiv.org/abs/2006.07088","arXiv:2006.07088"), Definition 1 and Theorem A, which states the theorem of E. Bombieri, J. Friedlander and H. Iwaniec at level $4/7$.

\[3\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57, 2010. Linear sieve estimates.

\[4\] S. Bettin and V. Chandee. _Trilinear forms with Kloosterman fractions._ Advances in Mathematics 328 (2018), 1234–1262. #refu("https://arxiv.org/abs/1502.00769","arXiv:1502.00769"), Theorem 1.

\[5\] Twin Prime Project. _Prime translates with a prescribed divisor and composite cofactors._ Paper 20, 2026. See pp. 71–72 and 117–119.

\[6\] Twin Prime Project. _Least prime factors of two composites at distance two._ Paper 22, 2026. See pp. 35–39, in particular Theorem 17.

\[7\] Twin Prime Project. _A product cutoff at distance two and almost primes in short progressions._ Paper 15, 2026. See especially Lemmas 7–8 and Theorems 14–15.

\[8\] A. Pascadi. _On the exponents of distribution of primes and smooth numbers._ #refu("https://arxiv.org/abs/2505.00653v2","arXiv:2505.00653v2"), Propositions 3.3, 3.4 and 3.7.

\[9\] É. Fouvry, E. Kowalski and Ph. Michel. _A study in sums of products._ #refu("https://arxiv.org/abs/1405.2293","arXiv:1405.2293"), Corollary 3.3.

\[10\] A. J. Irving. _The divisor function in arithmetic progressions to smooth moduli._ #refu("https://arxiv.org/abs/1403.8031","arXiv:1403.8031"), §4.

\[11\] É. Fouvry and M. Radziwiłł. _Level of distribution of unbalanced convolutions._ #refu("https://arxiv.org/abs/1811.08672","arXiv:1811.08672"), Proposition 8.1 and its proof.

\[12\] É. Fouvry. _Autour du théorème de Bombieri–Vinogradov._ Acta Mathematica 152 (1984), 219–244. #refu("https://doi.org/10.1007/BF02392198","Théorème 1").

\[13\] Twin Prime Project. _Fourth moments, divisor sums and prime factors at distance two._ Paper 16, 2026. See Corollary 9, pp. 48–49.

\[14\] A. J. Harper. _Simple Barban–Davenport–Halberstam type asymptotics for general sequences._ #refu("https://arxiv.org/abs/2412.19644","arXiv:2412.19644").

\[15\] O. Ramaré. _A spectral resolution of the large sieve._ Bulletin de la Société Mathématique de France 153 (2025), no. 3. #refu("https://smf.emath.fr/system/files/filepdf/RAMARE.pdf","Section 11").

#text(size:10.8pt)[*Manuscript status.* Prepared with OpenAI Codex for the Twin Prime Project. The work has not been independently peer reviewed. The sign problems in (441) and (451) remain open.]