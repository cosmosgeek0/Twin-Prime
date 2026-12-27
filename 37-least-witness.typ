#set document(title:"The least failed comparison in the prime descent",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
#set page(width:595.28pt,height:775pt,margin:(x:65pt,top:57pt,bottom:60pt))
#set text(font:"Times New Roman",size:11.9pt,lang:"en",fill:rgb("#151b26"))
#show math.equation: set text(font:"STIX Two Math",size:12pt)
#set par(justify:true,leading:.68em,spacing:.97em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1em,below:.86em,sticky:true)[#text(size:15pt,weight:"bold")[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.72em,below:.72em)
#let eq(n,body)=block(width:100%,above:.84em,below:.84em,breakable:false)[#grid(columns:(25pt,1fr,25pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10pt)[(#n)])]
#let endproof=h(1fr)+box(stroke:.65pt,width:5.9pt,height:5.9pt,baseline:0pt)
#let ll=math.op("≪")
#let gg=math.op("≫")
#let FF=math.bb("F")
#let EE=math.bb("E")
#let PP=math.bb("P")
#let NN=math.bb("N")
#let ZZ=math.bb("Z")
#let QQ=math.bb("Q")
#let eps=math.epsilon
#let om=math.omega
#let refu(url,words)=text(fill:rgb("#1a4766"))[#link(url)[#words]]
#let calP=math.cal("P")
#let calI=math.cal("I")
#let ph=math.phi.alt
#let av=math.op("av")
#let e=math.upright("e")
#let ind=math.upright("1")
#let bigO=math.op("O")
#let calT=math.cal("T")
#let calN=math.cal("N")
#let calS=math.cal("S")
#let calU=math.cal("U")
#let calA=math.cal("A")
#let gcdop=math.op("gcd")
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 37 #h(1fr) #counter(page).display()])
#align(center)[#text(size:18pt,weight:"bold")[The least failed comparison in the prime descent]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* We reduce the question of infinitely many twin primes to the size of the first failed comparison at multiplier one. We give an exact recursion for the least integer carrying a prescribed number of copies of a terminal label. Its logarithm differs from a linear function by at most $2/(r-2)^2$. The least integer dominating all tests through $y$ has a limiting growth exponent whose ceiling recovers the number of twin labels, allowing infinity. A mixed product at 449 makes the finite exponent strictly nonintegral.

= The first failure

Let $calN$ consist of positive integers coprime to six. Prime variables are at least five. Put $T(p)=p+2$ if $p equiv 5$ modulo six and $T(p)=p-2$ otherwise. A prime is terminal if $T(p)$ is prime. Its label is $min(p,T(p))$. Let $R$ be the set of all labels.

At any other prime, replace it by the prime factors of $T(p)$ with multiplicity. Each is at most $(p+2)/5<p$. Let $V_(r)(p)$ count terminal occurrences with label $r$, and extend to $n in calN$ by complete additivity. Write $V=(V_r)_(r in R)$, with the coordinatewise order. Thus $V(p)=V(T(p))$.

For $n in calN$ define
#eq(1)[$ H(n)=min\{a in calN: V(a) ≰ V(n)\}, $]
#eq(2)[$ Q(n)=min\{u " nonterminal prime": V(u) ≰ V(n)\}. $]
Here a failed inequality means strict excess in at least one coordinate. Powers of five supply a candidate for (1). Existence in (2) follows on page 4.

*Theorem 1.* The twin primes are infinite if and only if
#eq(3)[$ (log Q(p))/(log p) -> 0 quad (p->infinity, p " nonterminal prime"). $]
One may replace $Q$ by $H$. Neither direction requires the concentration or weighted transfer results of the preceding papers. The open direction for proving infinitude is to establish the limit independently.
#pagebreak()
= The least cost of one label

For $r in R$ set $A_(r)(0)=1$ and for $k>=1$ put
#eq(4)[$ A_(r)(k)=min\{n in calN:V_(r)(n)>=k\}. $]
We temporarily omit the subscript. Since a label is no larger than the original input, $A(1)=r$. For $k>=2$ define
#eq(5)[$ B(k)=min_(1<=i<k) A(i) A(k-i). $]

*Theorem 2.* For $k>=2$ we have
#eq(6)[$ A(k)=cases(B(k)-2 & "if " B(k)-2 " is prime", B(k) & "otherwise"). $]
In addition $V(A_(r)(k))=k e_r$, where $e_r$ is the unit vector at $r$.

*Proof.* Any product in (5) qualifies, so $n=A(k)<=B(k)$. If $n$ is composite, factor it as $u v$ with $u,v>1$. Their individual counts are below $k$ by minimality. Since the sum is at least $k$, we have $1<=i=V_(r)(u)<k$ and $V_(r)(v)>=k-i$. Hence $n>=B(k)$.

If $n$ is prime it cannot be terminal. Apply the same argument to a nontrivial factorization of $T(n)$, whose two factors are each smaller than $n$. This gives $T(n)>=B(k)$. Since $B(k)$ is composite and odd, $n<=B(k)-2$. Thus $n=B(k)-2$ and $T(n)=B(k)$.

Conversely if $B(k)-2$ is prime it is at least 23. Necessarily $B(k) equiv 1$ modulo six, since the alternative makes $B(k)-2$ divisible by three. Thus this prime has mate $B(k)$ and qualifies. This proves (6). By induction the minimizing product in (5) has vector exactly $k e_r$, and (6) preserves it. #endproof

In particular
#eq(7)[$ H(n)=min_(r in R) A_(r)(V_(r)(n)+1). $]
For example the first eight positive costs for five are $5,23,113,529,2599,12167,59777,279841$. At four copies the candidate $529-2=17 dot 31$ is composite.
#pagebreak()
= A uniform error for the logarithmic cost

Let $f(k)=log A_(r)(k)$, $lambda_m=min_(1<=j<=m) f(j)/j$ and $lambda=inf_(j>=1) f(j)/j$. Write $b=r-1$. The product inequality
#eq(8)[$ product_(t in R) (t-1)^(V_(t)(n))<= n-1 quad(n in calN, n>1) $]
follows by induction. It holds at terminal primes. For a product $u v$ of two proper factors at least five we have $(u-1)(v-1)<=u v-9$. The same estimate absorbs the shift by two when splitting a nonterminal prime. Consequently $A_(r)(k)>=b^k+1$ for $k>=1$, so $log b<=lambda<=log r$.

*Theorem 3.* For all $m,k>=1$,
#eq(9)[$ 0<=lambda_m-lambda<=2/b^(m+1), $]
#eq(10)[$ 0<=f(k)-k lambda<=2/(r-2)^2. $]

*Proof.* Unfold the minimizing splits in (5) at indices greater than $m$. The terminal indices sum to $k$, so their total cost is at least $k lambda_m$. Passing from two children to their parent at index $h>m$ discounts this total by at most
$ log(B(h)/A_(r)(h))<=2/A_(r)(h)<=2/b^(m+1). $
There are at most $k-1$ splits. Divide by $k$ and take the infimum to obtain (9).

Choose $j<=k$ attaining $lambda_k$ and write $k=q j+h$, $0<=h<j$. By multiplying representatives,
$ f(k)<=q f(j)+f(h). $
Thus $E(k)=f(k)-k lambda$ satisfies $E(k)<=2k/b^(k+1)+E(h)$ by (9). The index decreases strictly to zero, so summing $2k/b^(k+1)$ over all positive integers proves (10). #endproof

Writing $lambda(r)$ for the limiting cost per copy, (7) now gives
#eq(11)[$ 0<=log H(n)-min_(r in R) (V_(r)(n)+1)lambda(r)<=2/9. $]
The minimum exists even for an infinite list because $lambda(r)>=log(r-1)$.
#pagebreak()
= From a single small failure to every multiplier

Use Linnik's theorem [1] with absolute exponent $L>=1$ and a fixed implied constant. For any $a in calN$, $a>1$, and integer $J>=1$ there exists a prime
#eq(12)[$ q equiv 1 "mod" 6, quad q equiv 2 "mod" 5 a^J, quad q ll (30 a^J)^L. $]
The progression is reduced. Since $q-2$ is divisible by a composite, $q$ is nonterminal and $V(q)>=J V(a)$. Taking $a=H(n)$ and $J=1$ proves
#eq(13)[$ log H(n)<= log Q(n) ll log H(n). $]

*Proof of Theorem 1.* For any finite nonempty $F ⊆ R$, powers of its labels and (8) give
#eq(14)[$ abs(F) log H(n)<=sum_(r in F)(V_(r)(n)+1) log r
 <=2 log n+sum_(r in F) log r. $]
If $R$ is infinite, take the upper limit after dividing by $log n$ with $F$ fixed. Let its size grow. This proves (3) even on all inputs in $calN$ by (13).

If $R$ is finite, set $D=product_(r in R) r$. For $k>=2$ take a prime $p equiv 1$ modulo six and $p equiv 2$ modulo $D^k$, with $p ll (6D^k)^L$. These nonterminal primes tend to infinity and $V_(r)(p)>=k$ for every $r$. Thus by (8), $log H(p)>=(k+1)log 4$ while $log p=O_R(k)$. This contradicts (3). #endproof

== A weaker sufficient test

For $X<p<=2X$, let $E_J(p)$ count squarefree products $p/2<q s<=p$ of nonterminal primes with $V(q s) ≰ J V(p)$. If $a=H(p)<=X^eps$, (12) gives $V(q) ≰ J V(p)$. For $L J eps<1/3$ take any prime $p/(2q)<s<=p/q$ congruent to one modulo six and two modulo 25. Then $s>q$ and $T(s)$ is composite. The prime number theorem in this fixed progression gives
#eq(15)[$ E_J(p) gg_J X^(1-L J eps)/(log X). $]
#pagebreak()
Define $N(X,eps)$ to be the number of primes in $(X,2X]$ with $H(p)<=X^eps$. By (15), it would suffice to prove
#eq(16)[$ lim_(eps -> 0^(+)) "lim sup"_(X->infinity)
 (log(1+N(X,eps)))/(log X)=1. $]
Indeed for any fixed $J$ sum (15) over these primes, take the upper exponent and then send $eps$ to zero. This gives [2, (37)] and hence infinitude by [2, Theorem 3]. The implication from (16) uses that earlier theorem. The pointwise test (3) was proved separately above.

= Covering an interval of tests

Let $U(y)$ be the least $n in calN$ such that $V(a)<=V(n)$ for every $a in calN$ through $y$. Equivalently, $H(n)>y$. Set
#eq(17)[$ m_r=m_(r)(y)=max\{k:A_(r)(k)<=y\}, quad R(y)=\#\{r in R:r<=y\}. $]
The required coordinates are exactly $V_(r)(n)>=m_r$, by (4). Define
#eq(18)[$ D(y)=product_(r in R,r<=y) A_(r)(m_r). $]
By Theorem 2 each factor contributes precisely its own coordinate. Thus $U(y)<=D(y)<=y^(R(y))$. Moreover $m_r>=floor(log y/log r)>=(log y)/(2log r)$ for $r<=y$. Applying (8) gives
#eq(19)[$ y^(R(y)/4)<=U(y)<=y^(R(y)). $]
The same lower bound holds for the least nonterminal prime with $H(p)>y$. By (12) with $a=U(y)$ and $J=1$, that prime is $O(U(y)^L)$ for $y>=5$.

*Theorem 4.* There is a constant $0<tau<2/3$ such that
#eq(20)[$ log U(y)=log D(y)-tau log y+O(1). $]
Consequently $lim_(y->infinity) log U(y)/log y$ equals $abs(R)-tau$ if the label set is finite and equals infinity otherwise. The ceiling in the finite case is the exact number of labels. The pair $(3,5)$ is outside our convention.
#pagebreak()
== A joint minimum and deletion of one occurrence

For any finitely supported vector $w$ of nonnegative integers on $R$, write
#eq(21)[$ A(w)=min\{n in calN:V(n)>=w\}, quad f(w)=log A(w). $]
Here $A(0)=1$. Powers of the roots make every demand feasible. Multiplying representatives gives $f(u+v)<=f(u)+f(v)$. We claim
#eq(22)[$ A(w+e_r)>=(r-1/2)A(w)+1/2. $]

In fact for any $n$ with at least one occurrence of $r$, we can remove one copy, keeping the other labels exactly, and obtain an integer $a$ with $(r-1/2)a<=n-1/2$. At a terminal prime use $a=1$. At a product or a composite split, apply the assertion to one child carrying $r$, leaving the other factors unchanged. The reduction after including the factor $r-1/2$ is at least one half times the product of the other factors. This is at least $5/2$ and absorbs even an upward shift of two.

Applying this deletion to the minimizer proves (22). It also proves $V(A(w))=w$, since an excess occurrence could be deleted. In particular $A(k e_r)=A_(r)(k)$.

For $norm(w)_1>=2$, there exist nonzero $u,v$ with $w=u+v$ and
#eq(23)[$ 0<=f(u)+f(v)-f(w)<=2/A(w). $]
Indeed if $A(w)$ is composite, split it. Otherwise it is a nonterminal prime, so split its mate. In either case the two vectors have the required sum, and the product of their minima is at most $A(w)+2$.

By (22) and Brun's theorem [4] on the convergence of $sum_(r in R) 1/r$,
#eq(24)[$ sum_(w != 0) 1/A(w) <= product_(r in R)(1-1/(r-1/2))^(-1)<infinity. $]
This summability will keep the total error bounded even as the number of demanded labels grows.
#pagebreak()
== Rounding with a bounded total cost

For integer $w>=0$ set $P(w)=lim_(j->infinity) f(j w)/j$, which equals $inf_(j>=1) f(j w)/j$ by subadditivity. Then
#eq(25)[$ 0<=f(w)-P(w)<=2 sum_(v != 0) 1/A(v). $]

To prove the upper bound fix $w != 0$ and start with coefficient $1/j$ at the single vector $j w$. The demand is the sum of all vectors times their coefficients. The cost of a coefficient $c$ at vector $v$ is $c f(v)$. Process vector types in decreasing order of their coordinate sum, combining all contributions to a type before processing it.

At a type of size at least two, retain its integer part. Replace the fractional part by an equal coefficient at each child in one splitting (23), counting a repeated child twice. This preserves the demand and increases the cost by at most $2/A(v)$, once for that type. The procedure terminates, since every vector is bounded coordinatewise by $j w$ and the children have smaller size. At the end every unit-vector coefficient is integral, by subtracting the retained integer contributions from $w$. The retained representatives give an integer solution of cost at most $f(j w)/j+2 sum_(v != 0)1/A(v)$. Letting $j$ grow proves (25).

By homogeneity extend $P$ to rational vectors, then by continuity on each finite set of coordinates to real nonnegative vectors of finite support. Indeed (22), subadditivity and $P(e_r)=lambda(r)$ give first on rational vectors
#eq(26)[$ t log(r-1/2)<=P(w+t e_r)-P(w)<=t lambda(r) quad(t>=0). $]
These bounds give the continuity and persist on extension.

Put $G(w)=sum_r lambda(r) w_r-P(w)$. Its increase per unit of coordinate $r$ is between zero and
#eq(27)[$ c_r=lambda(r)-log(r-1/2)<=log(r/(r-1/2)). $]
Brun's theorem gives $sum_r c_r<infinity$. By (10) and (25), with $m=(m_(r)(y))_r$,
#eq(28)[$ log D(y)-log U(y)=G(m)+O(1). $]
Here the individual errors sum to at most $sum_(r in R) 2/(r-2)^2$.
#pagebreak()
== Evaluation of the saving

Define $w(y)_r=1/lambda(r)$ for $r<=y$ and zero otherwise. Then $G(w(y))$ increases weakly to a limit $tau$, since (27) gives
#eq(29)[$ 0<=G(w(y))<=sum_(r in R) c_r/lambda(r)
 <=2/3 sum_(r in R) 1/(r log r)<2/3. $]
Indeed $c_r<=1/(2r-1)<=5/(9r)$ and $log r<=6/5 log(r-1)$ for $r>=5$.

The sum over all primes $v>=5$ of $1/(v log v)$ is less than one. Integrate $sum_(v>=5)v^(-1-t)$ from zero to infinity. On $(0,1)$ the integrand is at most $log zeta(1+t)-2^(-1-t)-3^(-1-t)$. Since $zeta(1+t)<=1+1/t$, this part costs at most
$ 2 log 2-1/(4 log 2)-2/(9 log 3)<0.825. $
The remaining integral costs at most $sum_(n>=5)n^(-2)/log 5<=1/(4log 5)<0.16$.

By (10), $m_(r)(y)=(log y)/lambda(r)+O(1)$ uniformly for $r<=y$. Indeed $A_(r)(m_r)<=y<A_(r)(m_r+1)$ and $lambda(r)>=log 4$. By (27) and summability of $c_r$, replacing $m$ by $(log y) w(y)$ costs $O(1)$ in $G$. Moreover
#eq(30)[$ 0<=(tau-G(w(y)))log y<=sum_(r>y) (c_r log y)/lambda(r) ll sum_(r>y) 1/r. $]
Thus (28) and homogeneity prove (20).

For strict positivity, 11 and 41 are labels, and the prime 449 has mate $451=11 dot 41$. For both labels $A_(r)(2)=r^2$, since $119=7 dot 17$ and $1679=23 dot 73$. Hence (9) at $m=2$ gives
#eq(31)[$ lambda(11)+lambda(41)>=log 451-2/10^3-2/40^3>log 449, $]
using $log(451/449)>=2/451$. Therefore $G(e_(11)+e_(41))>0$. A positive multiple of that vector is dominated by $w(41)$, proving $tau>0$. If $R$ is finite then $log D(y)=abs(R)log y+O_R(1)$ by (10). Otherwise (19) proves the claimed divergence. #endproof
#pagebreak()
= A matrix using only immediate factors

Let $S_y$ be the nonterminal primes through $y$ and $P_(star)(y)$ the least nonterminal prime whose vector dominates every row $V(u)$, $u in S_y$. Equivalently $P_(star)(y)$ is the least nonterminal prime $p$ with $Q(p)>y$. Let $d(y)$ be the rational rank of these rows and $b(y)$ the number of distinct labels occurring in them.

*Theorem 5.* For large $y$, with absolute comparison constants,
#eq(32)[$ log P_(star)(y) asymp d(y) log y asymp b(y) log y. $]
The rank is unchanged on replacing the rows by
#eq(33)[$ M_(u,r)=nu_r(T(u))+nu_(r+2)(T(u)), $]
where $nu_v$ denotes ordinary prime multiplicity.

*Proof.* Fix $d=d(y)$ independent columns. Among all $d$ rows choose those maximizing the absolute determinant on these columns. By Cramer's rule every other row is a linear combination with each coefficient of absolute value at most one. Indeed replacing a row in the determinant gives the numerator of the corresponding coefficient. The representation holds on all columns because these rows are a basis. By nonnegativity the sum of the chosen rows dominates every row. Apply (12) to the product of the corresponding primes at $J=1$. This gives $log P_(star)(y) ll d log y$.

For every visible label $r$ we have
#eq(34)[$ max_(u in S_y) V_(r)(u)log(r-1) gg log y. $]
For $r>y^(1/(4L))$ one occurrence suffices. Otherwise take $j=floor(log y/(2 L log r))>=2$. Use (12) with $a=r$, $J=j$. It gives $u ll y^(1/2)$ with $V_(r)(u)>=j$. The floor loses at most a factor of two. Summing (34) over the visible labels and using (8) at $P_(star)(y)$ proves the lower bound. Now $d<=b(y)$ proves (32).

Order the rows by increasing prime. From each row subtract the original rows of its immediate nonterminal children, with multiplicities. This triangular operation has ones on the diagonal and gives (33). #endproof

Every label eventually appears by (12). Thus unbounded rank is equivalent to infinitude. Formula (33) shows that counting further generations alone cannot prove the rank grows.
#pagebreak()
#heading(level:1,numbering:none)[Finite checks and scope]

The script constructs all vectors for positive integers through 300,000 coprime to six. It computes a first occurrence directly for each label and each attainable multiplicity. For every label it also tests the first index whose minimum lies beyond the cutoff. The comparison with (6) uses only integer operations.

The enumeration covers 100,000 inputs including one, 2,993 labels, and 38 higher minima. For each of 25,995 primes it compares a direct search for $H(p)$ with (7). It checks the mixed-label replacement at 449, a deletion retaining only five, and 20,009 rows of (33). It also checks (22) and (23) on joint minima.

The limiting statements of this paper use proofs independent of these finite computations. In particular a long finite sequence of newly observed labels cannot establish (3).

#heading(level:2,numbering:none)[What remains to be shown]

One sufficient assertion is that the least integer dominating all the tests through $y$ exceeds $y^B$ for every fixed $B$ once $y$ is sufficiently large. By (19), counting labels already known to occur cannot establish this without a separate argument for their unbounded supply.

Theorem 1 asks instead for small failures on individual prime inputs. The proof on page 4 constructs them using arbitrary finite sets of existing labels. The missing implication is an independent construction proving (3), or enough such failures for (16). The result on the first multiplier in [3] gives comparisons at comparable sizes. It does not force the small first witness needed here.

#heading(level:1,numbering:none)[References]

\[1\] T. Xylouris. #refu("https://arxiv.org/abs/0906.2749","On Linnik's constant"). We use only the existence of an absolute exponent for the least prime in a reduced residue class.

\[2\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/35-prime-descent.pdf","Prime descent from finitely many twin pairs"). Working paper 35, Theorem 3 and equation (37).

\[3\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/36-first-exponent.pdf","A genuine failure of divisibility in the prime descent"). Working paper 36, Theorems 1 and 3.

\[4\] T. Tao. #refu("https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/","254A, Notes 4, Some sieve theory"). Brun's theorem following Corollary 19, 2015.