#set document(title:"Twin pairs and failures of unique factorization",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:29))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 52 #h(1fr) #counter(page).display()]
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
#align(center)[#text(size:17.8pt,weight:"bold")[Twin pairs and failures of unique factorization]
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


#let calO=math.cal("O")
#let calM0=math.cal("M")
#let calH0=math.cal("H")
#let calD0=math.cal("D")
#let calB0=math.cal("B")
#let co=math.op("cov")

#let calA0=math.cal("A")
#let calN0=math.cal("N")
#let calP0=math.cal("P")
#block(inset:(x:7pt))[#text(size:11.2pt)[*Abstract.* Starting with the integers of absolute value at most $B$ congruent to one modulo six, close under multiplication and reflection about one. Count factorizations inside the resulting set. We give an exact formula for the number of twin pairs starting in $(B,11B/10]$. Each pair contributes an integer with exactly two factorizations into irreducibles. We bound the first failure of uniqueness above and below in terms of the first omitted pair. For any fixed number of factorizations we also prove a bound proportional to the size of that pair without a residue computation. The independent existence of failures for unbounded cutoffs remains open.]]

= A question about multiplication
Let $B>=1000$ be an integer. Write
#eq(1)[$ U=1+6 ZZ, quad R(x)=2-x, quad U_B={x in U:abs(x)<=B}. $]
Let $M_B$ be the smallest subset of $U$ containing $U_B$ and closed under multiplication and $R$. For a positive integer $m$ coprime to six, let $sigma(m)$ be the unique element of $U$ of absolute value $m$. Then
#eq(2)[$ sigma(m n)=sigma(m)sigma(n), quad sigma(1)=1. $]
In particular the signed primes of magnitude at most $B$ together with one generate the same set. A signed prime is $sigma(p)$ for a prime $p>=5$.

An *atom* of $M_B$ is a member other than one that cannot be written as a product of two members other than one. Each nonunit splits into atoms by decreasing absolute value. Let $F_B(z)$ count the unordered factorizations of $z$ into atoms, with repetitions allowed. We count the empty factorization of one. Reflection is used to generate the set. Only multiplication is used to factor its elements.

#pagebreak()
== Results
For a positive integer $n equiv 5 " mod " 6$, the two signed endpoints are
#eq(3)[$ x=-n, quad y=n+2, quad R(x)=y . $]
Write $pi_2(t)$ for the number of prime pairs $(p,p+2)$ with $p<=t$. Define
#eq(4)[$ H_B=min {abs(z):z in M_B, F_B(z)>=2}, $]
taking the minimum of the empty set to be infinity.

*Theorem 1.* There is an explicit rule depending only on $n$ modulo $85085$ that selects one endpoint $u$ in (3) and two distinct signed primes $a,b$ of magnitudes at most $449$ whenever
#eq(5)[$ B<n<=11B/10, quad n equiv 5 " mod " 6, quad
 gcdop(n(n+2),85085)=1. $]
For every such $n$, $z(n)=a b u$ belongs to $M_B$ and
#eq(6)[$ F_B(z(n))=1+ind_"both endpoints have prime magnitude" . $]
Consequently
#eq(7)[$ pi_2(11B/10)-pi_2(B)=sum_(n " satisfying (5)") (F_B(z(n))-1) . $]

*Theorem 2.* If $r$ is the least lower twin endpoint greater than $B$, then
#eq(8)[$ 35r<=H_B<=20227(r+2). $]
If there is no such pair then $M_B=U$ and $H_B=infinity$.

*Theorem 3.* For each fixed $h>=2$ there are constants $C_h,B_h$ such that if $B>=B_h$ and $r$ exists, some $z in M_B$ satisfies
#eq(9)[$ abs(z)<=C_h r, quad F_B(z)>=h . $]
The linear scale in (9) matters. Raising a single example of nonuniqueness to a power can increase the count at the expense of a higher power of $r$.

#pagebreak()
= Membership and small factors
For $m>1$ coprime to six, $R(sigma(m))$ has magnitude either $m-2$ or $m+2$. If this magnitude is composite, its prime factors are at most $(m+2)/5<m$. These elementary facts imply the following statement of [1, (58)].

*Lemma 4.* For each pair $(p,p+2)$ with $p>B$, neither signed endpoint belongs to $M_B$. If $r$ is the first such $p$, then
#eq(10)[$ {x in U: abs(x)<r} subset.eq M_B. $]
In the absence of $r$ all of $U$ belongs.

*Proof.* Take a shortest expression for either signed endpoint of an omitted pair. Neither endpoint is a seed. A last reflection would give a shorter expression for the other. A product would have a factor of magnitude one, necessarily one, which can be deleted. This exhausts the operations.

For (10), proceed by increasing magnitude. A composite splits into smaller factors. A prime whose reflected neighbor is composite follows from the preceding bound on its factors. In the remaining case the pair has an endpoint in the seed set, so reflection supplies both. The same induction runs without stopping if $r$ does not exist. #endproof

There is also a local version. In (5), if either magnitude is composite, all its prime factors are smaller than $B$. Thus
#eq(11)[$ x,y in M_B quad arrow.l.r.double quad
 "at least one of " n,n+2 " is composite". $]
In that case, for either choice of $u$, we still need to check that *its own* signed prime factors are present. If $abs(u)$ is composite this follows from the bound just given. If $abs(u)$ is prime, $u$ itself is present by reflection.

#pagebreak()
= Two multipliers for the same endpoint
Put
#eq(12)[$ W=5 dot 7 dot 11 dot 13 dot 17=85085, quad
 calC={sigma(p):5<=p<=449, p " prime"} . $]
For $u in U$, define $d_c(u)=gcdop(2-c u,W)$. For each endpoint separately, form two lists, both ordered by increasing magnitude,
#eq(13)[$ L(u)={c in calC:d_c(u)>abs(c)}, $]
#eq(14)[$ K(u)={c in L(u):385 abs(c)<=349d_c(u)} . $]
Score a list by the absolute product of its first two entries, with score infinity for a list of length less than two. For each kind of list select the endpoint with lower score, choosing $-n$ in a tie.

*Lemma 5.* For $gcdop(n(n+2),W)=1$ the selected scores satisfy
#eq(15)[$ "score for " L <=20227, quad "score for " K<=48929 . $]
The selected endpoints can differ. In particular each rule gives two distinct multipliers for the *same* endpoint.

*Finite proof.* For a divisor $m$ of $W$, use exactly the same rules with $m$ in place of $W$. It suffices to range over $0<=t<m$ with $t$ and $t+2$ units modulo $m$. The table gives the total number of such residues and the number where *neither* endpoint has two entries. The smaller moduli are included to make the computation reproducible in stages.

#align(center)[#table(columns:4,align:(right,right,right,right),stroke:none,inset:(x:11pt,y:3pt),
table.hline(stroke:.5pt),[$m$],[Admissible],[$L$ failures],[$K$ failures],table.hline(stroke:.4pt),
[5],[3],[3],[3],[35],[15],[15],[15],[385],[135],[22],[33],[5005],[1485],[10],[14],[85085],[22275],[0],[0],table.hline(stroke:.5pt))]

#pagebreak()
Here is the complete integer computation for the table and both maxima. The sentinel exceeds the product of any two candidate magnitudes. Trial division in this proof is confined to the fixed list through 449.

#block(fill:rgb("#f2f6f8"),inset:10pt,width:100%)[#set text(size:10.5pt)
#raw("from math import gcd\n\nC = [p if p % 6 == 1 else -p for p in range(5, 450)\n     if all(p % j for j in range(2, p) if j*j <= p)]\n\ndef score(u, m, tight):\n    hits = []\n    for a in C:\n        d = gcd(2 - a*u, m)\n        if d > abs(a) and (not tight or 385*abs(a) <= 349*d):\n            hits.append(a)\n            if len(hits) == 2:\n                return abs(hits[0]*hits[1])\n    return 10**9\n\nfor m in (5, 35, 385, 5005, 85085):\n    for tight in (False, True):\n        data = [min(score(-t, m, tight), score(t+2, m, tight))\n                for t in range(m) if gcd(t*(t+2), m) == 1]\n        print(m, tight, len(data), data.count(10**9), max(data))",block:true,lang:"python")]
For the final modulus the two maxima are $20227$ and $48929$, in the order printed. The product of the values $p-2$ over the five primes in (12) equals $22275$. Both signs in (3) are accounted for before taking the minimum. Since $2-c u$ is affine in $n$, each divisibility decision holds throughout its residue class. This proves (15) for all the indicated integers. #endproof

== The size of the complementary factor
If $c in L(u)$, put $d=d_c(u)$ and $v=(2-c u)/sigma(d)$. Then
#eq(16)[$ v in U, quad sigma(d) in M_B, quad
 abs(v)<= (abs(c)abs(u)+2)/d. $]
Indeed $d$ divides $W$, so all its prime factors are seeds. Also $sigma(d)$ and the numerator are both one modulo six. Once $v in M_B$, the identity
#eq(17)[$ c u=R(sigma(d)v) $]
gives membership for the product even if $u$ itself is missing.

#pagebreak()
= Proof of the interval identity
Use the $K$ rule in (14) and let $a,b$ be its first two entries at the selected endpoint $u$. For each $c in {a,b}$ the corresponding $d$ is at least seven. Thus for every input in (5),
#eq(18)[$ abs(v)<=349/385 ( (11B)/10 + 2 )+ 2/7 < B. $]
The coefficient of $B$ on the right is $349/350$ and the constant term is less than $3$. At $B=1000$ the constant term is already less than $B/350$. It follows from (16)–(17) that
#eq(19)[$ a u, b u, z(n)=a b u in M_B . $]

If $n,n+2$ are primes, then $u$ is absent by Lemma 4. The only possible nontrivial split of $a u$ over $U$ would use $u$ and $a$, up to order. Thus $a u$ is an atom of $M_B$, and the same holds for $b u$. Now $abs(z(n))$ is a product of three distinct primes. The atom containing the prime $abs(u)$ cannot be $u$ alone or the whole product. There are exactly two factorizations,
#eq(20)[$ a dot (b u)=b dot (a u) . $]
If at least one of $n,n+2$ is composite, all signed prime factors of $z(n)$ belong to $M_B$ by (11). Every composite divisor in $U$ of this number splits into its signed primes inside $M_B$. Therefore it has exactly one atom factorization. In this case (20) is just two groupings of that factorization.

This proves (6). A twin pair in the interval necessarily satisfies the congruence and coprimality conditions in (5). Summing proves (7). #endproof

The rule constructs the products in (19) for every admissible input. All the information distinguishing the two cases lies in irreducibility.

#pagebreak()
= The first failure of uniqueness
Suppose $r$ exists. Apply the $L$ rule in (13) to this particular pair. Each chosen multiplier has $d>=abs(c)+2$ since both integers are odd. Hence
#eq(21)[$ abs(v)<= (abs(c)(r+2)+2)/(abs(c)+2)<r $]
by $r>abs(c)+1$. Now (10) and (17) apply. As in (20) there are exactly two atom factorizations, with common magnitude at most $20227(r+2)$. This proves the upper bound in (8) even if $r$ is arbitrarily far above $B$.

== A formula for magnitudes below the square of $r$
Call an ordinary prime $p>=5$ missing if $sigma(p) in.not M_B$. For such $p$ put
#eq(22)[$ calI_p={d in ZZ:1<=d<r, gcdop(d,6)=1,
 sigma(p d) in M_B}. $]
Let $calA_p$ consist of the elements of $calI_p$ minimal under divisibility. If $z in M_B$ and $abs(z)<r^2$, at most one prime factor with multiplicity can be missing, since each is at least $r$. In the absence of a missing prime, $F_B(z)=1$. In the other case write $abs(z)=p m$ with $p$ missing. Then $m<r$ and
#eq(23)[$ F_B(z)=\# {d in calA_p:d divides m} . $]
Indeed a factorization uses exactly one atom containing $p$. It has magnitude $p d$ where $d$ divides $m$. A proper divisor of $d$ in $calI_p$ would split this atom, because the signed complementary factor has magnitude less than $r$. Conversely any split gives such a divisor. The remaining prime factors of $m/d$ give a unique factorization by (10).

#pagebreak()
If $abs(z)<35r$, then $abs(z)<r^2$ and in the second case $m<35$. Such an $m$ coprime to six is one or a prime power, since the two smallest distinct allowed primes have product $35$. Its divisors form a chain. Only one minimal element can occur in (23). This proves the lower bound in (8). If there is no $r$, Lemma 4 gives $M_B=U$ and uniqueness follows from (2) and ordinary unique factorization. This proves Theorem 2. #endproof

For $r>=20230$, the upper bound in (8) is strictly below $r^2$. In that range (23) gives an exact minimum
#eq(24)[$ H_B=min p lcm(d,e), $]
over missing primes $p$ and distinct $d,e in calA_p$ with $p lcm(d,e)<r^2$. Indeed the least common multiple gives an admissible multiple of either element by (10), and it divides the complementary factor of any joint occurrence.

If $p m=H_B$, each pair of the divisors counted in (23) has least common multiple $m$. Consequently their complementary divisors $m/d$ are pairwise coprime and greater than one. The first ambiguous magnitude has at most as many factorizations as $m$ has distinct prime factors.

== What a cancellation rule would imply
There is also a criterion with no count of factorizations. For $B>=1000$,
#eq(25)[$ M_B=U quad arrow.l.r.double quad
 (c u in M_B ==> u in M_B) quad (u in U, c in calC). $]
The forward implication holds in $U$. For the reverse implication, the existence of a first omitted pair gives a counterexample by (21). In fact two different signed prime multipliers fail at the same input. Indeed, any enlargement closed under multiplication, reflection and these divisions must be all of $U$. Otherwise take its least missing magnitude. As in Lemma 4 this is a lower twin endpoint. Apply (21) to that pair inside the enlargement and divide to recover the missing endpoint.

#pagebreak()
= Arbitrarily many factorizations at linear cost
We now give a second argument. It uses no table of residue classes and allows a prescribed finite set of primes to be excluded from the multipliers. The multipliers need no longer be primes.

*Lemma 6.* For each positive multiple $m$ of six there exists $D=D(m)$ with the following property. If the integers $x,y$ satisfy $x+y=2$ and both are coprime to every positive integer $d<=D$ coprime to $m$, then for one $u in {x,y}$ there are integers $c,d$ with
#eq(26)[$ c equiv 1 " mod " m, quad 1<abs(c)<d<=D, quad
 gcdop(d,m)=1, quad c u equiv 2 " mod " d . $]

== A finite test on the circle
On $RR/ZZ$ write $norm(t)$ for distance to zero. The set of $t$ satisfying
#eq(27)[$ norm(a t)>=1/m quad "for all positive " a " coprime to " m $]
consists exactly of the reduced fractions with denominator $2<=q<=m$ sharing a prime factor with $m$. Indeed an irrational fails along $a=1+m k$ by density of irrational rotations. For a reduced fraction $b/q$ with $q>m$ choose $a$ inverse to $b$ modulo $q$ and equal to one modulo each prime dividing $m$ but not $q$. Then $norm(a t)=1/q$. For $2<=q<=m$, a denominator coprime to $m$ would also allow $a=q$. For the remaining denominators no allowed multiplier can make $a t$ integral, giving the lower bound $1/q>=1/m$.

Let $S$ denote the resulting finite set. Put $s=m+1$ and choose
#eq(28)[$ 0<delta<1/((s+1)m^2) . $]
Outside the open $delta$-neighborhoods of $S$, the strict failures of (27) are an open cover of a compact set. Finitely many multipliers therefore suffice to force membership in those neighborhoods.

#pagebreak()
== Following compatible residues
Let $M$ be the least common multiple of the chosen multipliers, including one. Set $T_j=M s^j$ for $0<=j<=J$. The positive integer $J$ will be fixed in terms of $m,M$ alone. Take $D=T_J$.

Suppose (26) fails. For each $u in {x,y}$ and each positive $d<=D$ coprime to $m$, take the unique class
#eq(29)[$ c_d equiv 1 " mod " m, quad c_d u equiv 2 " mod " d,
 quad t_d=c_d/(m d) quad "in " RR/ZZ . $]
Here $c_d$ is taken modulo $m d$. We must have $norm(t_d)>=1/m$. Otherwise a representative has $abs(c_d)<d$. The only possible unit is one, which for $d>1$ would make the other endpoint divisible by $d$. For $d=1$ the bound holds directly.

For $a divides d$ we have $a t_d=t_(d/a)$ by reduction. Applying the finite test at $T_j$ therefore gives a unique $lambda_j in S$ within $delta$ of $t_(T_j)$. The two fractions $s lambda_j$ and $lambda_(j-1)$ differ modulo one by at most $(s+1)delta$. Their denominators are at most $m$, so (28) forces equality on the circle.

Write $epsilon_j$ for the real lift of $t_(T_j)-lambda_j$ of absolute value below $delta$. We have $s epsilon_j=epsilon_(j-1)$ as real numbers, since the difference is an integer of absolute value less than one. In particular
#eq(30)[$ E_u=m T_j epsilon_j=m M epsilon_0, quad abs(E_u)<m M delta . $]
This quantity may depend on the endpoint and the initial residues. The bound is independent of $J$.

#pagebreak()
== Using both endpoints
Write $T=T_J$, $lambda_J=b/q$ in lowest terms. From (29)–(30) we have
#eq(31)[$ q E_u in ZZ, quad T divides q(E_u u-2), quad
 E_u-1 in m (ZZ-T b/q). $]
In the last expression the set denotes a translate of the integers. Thus $E_u=1$ or $abs(E_u-1)>=m/q>=1$.

Use $E=E_x$, $E'=E_y$ and respective denominators $q,q'$. Because $x y$ is invertible modulo $T$ and $x+y=2$, (31) gives
#eq(32)[$ T divides q q' ((E-1)(E'-1)-1). $]
Indeed multiplying the integer on the right by $x y$ leaves $q q'(4-2x-2y)$ modulo $T$. Choose $J$ sufficiently large that
#eq(33)[$ T>m^2 ((m M delta+1)^2+1), quad T>2m, quad 2^(J-1)>m . $]
The integer in (32) must vanish. Neither difference from one can be zero, so both have magnitude one. Thus $E=E'=0$ or $E=E'=2$. Zero would require $T divides 2q$. In the other case $T divides 2q(x-1)$. Since $s$ is odd and $2^(J-1)>m>=q$, every prime dividing $s$ occurs to exponent less than $J-1$ in $q$. Hence $s$ divides $x-1$.

Finally $d=s$ and $c=2-s$ give (26) at $u=x$, a contradiction. This proves Lemma 6. #endproof

The role of the second endpoint is essential in this argument. For one endpoint (30) gives only a bounded rational residue. The identity $x+y=2$ turns the two bounded residues into the exact equality in (32).

#pagebreak()
== Proof of Theorem 3
Start with $m_1=6$. For $i=1,...,2h-1$ take $D_i=D(m_i)$ in Lemma 6 and put
#eq(34)[$ m_(i+1)=m_i dot (D_i !) . $]
All these choices precede $B$ and $r$. Take $B_h>=1000$ larger than $4 max_i D_i+4$. Apply Lemma 6 to $-r,r+2$ at every stage. Its coprimality hypothesis holds since both magnitudes are primes above $B$. The multipliers $c_i$ have pairwise coprime absolute values, because each is one modulo every preceding magnitude.

For at least $h$ of the indices the selected endpoint $u$ is the same. For each, $sigma(d_i)$ belongs to $M_B$, as does the signed complementary factor, since
#eq(35)[$ (abs(c_i)(r+2)+2)/d_i <= ((d_i-1)r+2d_i)/d_i<r. $]
As in (17) this yields $c_i u in M_B$. Renumber the chosen indices from one to $h$.

For each $i$ choose a least positive divisor $e_i$ of $abs(c_i)$ with $sigma(e_i)u in M_B$. Then $e_i>1$, since $u$ is missing. The product $sigma(e_i)u$ is an atom. Any proper factorization would have a factor containing $abs(u)$ paired with a proper divisor of $e_i$, violating minimality. Hence
#eq(36)[$ z=u product_(i=1)^h sigma(e_i) $]
has at least $h$ distinct atom factorizations. Choose which $e_i$ accompanies $u$, and split all the others into their signed primes. These belong by (10). Distinct choices give distinct atoms because the $e_i$ are pairwise coprime. This proves (9), for instance with $C_h=2 product_(i=1)^(2h-1) D_i$. #endproof

#pagebreak()
= What the factorization count still needs
Let $calD_B$ be the set of integers satisfying (5). The target is now the strict inequality
#eq(37)[$ sum_(n in calD_B) F_B(z(n)) > abs(calD_B) $]
for arbitrarily large $B$. By (7) it suffices to gain one over the right side. Conversely any sufficiently large twin pair with lower endpoint $p$ gives (37) at $B=p-1$. The set $calD_B$ and the choice of multipliers use only the range and the fixed congruences in Sections 1 and 3.

There is a specific problem with proving (37) by counting products. For every $n in calD_B$ the four elements $a,b,a u,b u$ already exist in $M_B$. Count the two splittings in (20) before requiring their factors to be atoms. This procedure gives exactly $2abs(calD_B)$ selected splittings for every $B$. For $u in M_B$ the two lists of atoms agree term by term after reordering. More precisely, writing $ind_(M_B)$ for membership, (11) and (19) give
#eq(38)[$ F_B(z(n))-1=ind_(M_B)(a u)-ind_(M_B)(u)=1-ind_(M_B)(u) . $]
The finite cover forces only the first membership. Inferring a positive excess from that fact alone would skip the entire question of the second membership.

The same issue arises in using division to simplify a candidate expression. In the range of (25), closing the set under the specified divisions already forces fullness. Such a simplification can remove the very failure one needs to detect.

We have no independent lower bound establishing (37) on an unbounded sequence. Theorems 1–3 give an identity and conditional size bounds. Infinitude remains unresolved.

#v(1em)
#heading(numbering:none)[Reference]
#set text(size:11.5pt)
[1] Twin Prime Project, #emph[Detecting twin pairs on rough composite inputs], working paper 51, Section 6, equation (58). The proof needed here is included in Lemma 4. The finite calculation in Lemma 5 and the compactness argument in Lemma 6 are independent.
