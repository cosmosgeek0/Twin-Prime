#set document(title:"The distribution of prime factors in the descent to twin pairs",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:27))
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
#set page(footer:context [#set text(size:9pt,fill:rgb("#465970")) Twin Prime Project   ·   Working draft 34 #h(1fr) #counter(page).display()])
#align(center)[#text(size:17.5pt,weight:"bold")[The distribution of prime factors in the descent to twin pairs]
#v(.6em)
#text(size:10.7pt,fill:rgb("#465970"))[Twin Prime Project   ·   27 December 2026]]
#v(.5em)
*Abstract.* Replace a prime above three by its neighbor two away that is coprime to six, then factor and continue until a twin pair is reached. We prove that each existing pair occurs with positive logarithmic multiplicity in the trees of almost all primes. The entire normalized vector of multiplicities converges in mean in a weighted sequence space. The proof uses an upper sieve on products, a high moment and an induction with moving endpoints. We also distinguish this assertion about typical primes from the existence of new pairs.

= The descent

Write $T(p)=p+2$ for $p equiv 5 "mod" 6$ and $T(p)=p-2$ for $p equiv 1 "mod" 6$. All prime variables are at least five unless otherwise indicated. Let $R$ be the set of lower twin endpoints at least five. Define the vector $V(p)$ by
#eq(1)[$ V(r)=V(r+2)=e_r quad(r in R), quad
 V(p)=sum_(q^j ∥ T(p)) j V(q) quad(T(p) " composite"). $]
Here $e_r$ is the unit vector at $r$, and the sum uses exact positive prime powers. Extend $V$ completely additively on integers coprime to six. Every child of a split is at most $(p+2)/5<p$. As in [3], the recursion is finite and $V(p)=V(T(p))$ holds at every prime. For nonnegative vectors write $|v|_("∗")=sum_(r in R) v_r log r$, using absolute values for signed entries. Then
#eq(2)[$ |V(n)|_("∗") ll log n. $]
Indeed the sum of $log(q/2)$ over the children of a split, counted with multiplicity, is at most $log((p+2)/4)<log(p/2)$. For the upper member of a twin pair descent to the lower member decreases the same potential. Finally $log r ll log(r/2)$ for $r>=5$.

For $s$ a positive integer let $calP_s$ denote the primes in $[e^s,e^(s+1))$ above three. Write $EE_s$ and $norm(dot)_(k,s)$ for the uniform mean and the corresponding $L^k$ norm.
#pagebreak()
== Main results

*Theorem 1.* There is a vector $rho$ with $|rho|_("∗")<infinity$ and $rho_r>0$ for every $r in R$ such that
#eq(3)[$ EE_s |V(p)/(log p)-rho|_("∗") -> 0. $]
In particular, fix any real $B>=5$. Put
#eq(4)[$ D_B(n)=sum_(r in R,r>B) V_r(n) log r. $]
Either $D_B$ is identically zero or $D_B(p)/log p$ tends in probability to a strictly positive constant. The second case holds precisely when there exists a twin pair with lower member greater than $B$.

The proof begins with a uniform scalar statement. For a function $f$ of the primes write
#eq(5)[$ Y_p(f)=sum_(q^j ∥ T(p)) (j log q)/(log T(p)) f(q). $]
This is a convex combination, also when $T(p)$ is prime.

*Theorem 2.* Let $0<=u(p)<=1$ and $abs(u(p)-Y_p(u))<=4/p$. There are absolute constants $gamma>0$, $C$ and a fixed integer $k>=2$ for which some $c in [0,1]$ satisfies
#eq(6)[$ norm(u-c)_(k,s)<=C s^(-gamma). $]
For $u(p)=g(p)/log p$, where $g$ is nonnegative, completely additive, $g(p)<=log p$ and $g(p)=g(T(p))$, we have $c>0$ whenever $g$ is nonzero on the integers coprime to six. Such $u$ satisfy the required error bound by $abs(log(T(p)/p)) ll 1/p$.

Here and throughout, probability on the primes in an interval counts every prime equally. The constants in (6) are independent of $u$. This will allow the weights in (4) to range over all cutoffs. No positive lower bound uniform in the choice of a nonzero $g$ is asserted.
#pagebreak()
= An upper sieve with arbitrary selected products

We give the distribution estimate used below, since one factor may be as short as a power of a logarithm. Write $x=e^s$. For any fixed $A>0$ take $B$ sufficiently large in terms of $A$. Suppose $D M asymp x$, $D,M>=s^B$, and $0<=a_d<=1$ for $D<=d<2D$, supported on integers without prime factors through $s^B$. For either sign we claim
#eq(7)[$ sum_d a_d sum_(m<=M) ind_(d m plus.minus 2 " prime")
 ll M/s sum_d a_d + O_(A)(x s^(-A)). $]
The main constant is absolute when the comparison constants in $D M asymp x$ are absolute.

For odd moduli $h<=x^(1/5)$ let $E_h$ be the discrepancy for $d m equiv ∓ 2 "mod" h$ in this box, subtracting the sum with indicator replaced by $ind_((d m,h)=1)/ph(h)$. By character orthogonality only nonprincipal characters occur. Write $h=b f$ with primitive conductor $f>1$. For fixed $b$ and $F<=f<2F$ the absolute contribution summed over these characters and conductors is
#eq(8)[$ ll x/ph(b) (1/F+1/sqrt(D)+1/sqrt(M)+F/sqrt(x)). $]
Indeed use $ph(b f)>=ph(b)ph(f)$ and impose coprimality to $b$ separately on each input. The resulting coefficients are fixed for this $b$ across all the conductors. Cauchy's inequality and the multiplicative large sieve [1] give the product of
$((D+F^2)D)^(1/2)$ and $((M+F^2)M)^(1/2)$ divided by $F ph(b)$, up to an absolute factor.

For $f<=s^H$, use instead the bound $f tau(b)$ for the unrestricted sum on $m$, by inclusion-exclusion and complete periods. Here $tau$ is the divisor function. Summing first over characters and then over $b,f$ costs $O(D s^(2H+O(1)))$. Since $sum_(b<=x) 1/ph(b) ll s$, the sum of (8) for the remaining conductors costs at most a constant times $x s^2(s^(-H)+s^(-B/2)+x^(-3/10))$. First taking $H$ large, then $B$ large, gives any prescribed logarithmic saving in $sum_h abs(E_h)$.
#pagebreak()
== Principal term and sieve weights

The principal contribution for a given $h$ is
#eq(9)[$ M/h sum_((d,h)=1) a_d + O(D tau(h)/ph(h)). $]
After summing over $h$, the rounding error costs $D s^(O(1))$. Removing the remaining coprimality restriction costs at most
#eq(10)[$ ll M s sum_d a_d sum_(q divides d) 1/q
 ll x s^(2-B). $]
Use a dimension-one upper linear sieve with coefficients of modulus at most one, supported through $x^(1/5)$ and sifting odd primes through $x^(1/20)$ [2]. The density at odd primes is now $1/q$. Its product is $O(1/s)$. Prime outputs below the sifting threshold cost $O(x^(1/20)s)$ by elementary divisor summation. This proves (7). #endproof

= A high moment

For a nonnegative bounded prime function $f$ let $F$ be its supremum. Fix an integer $k>=2$. For $1<=j<=k$ set
#eq(11)[$ I_j(U)=sum_(s^B<q<=U) ((log q)/s)^j f(q)^j/q, $]
and abbreviate $I_j=I_j(x/s^B)$ and $I'_j=I_j(e^(.6s))$. We claim
#eq(12)[$ EE_s Y_p(f)^k
 <=C_0 I_k+C_k sum_(calI) I'_(j_1) product_(i=2)^l I_(j_i)
 +O_(k)(F^k s^(-1/2)). $]
In the sum, $calI=(j_1,…,j_l)$ ranges over ordered compositions of $k$ with $l>=2$. The coefficient $C_0$ is absolute, independent of $k$. Take $B$ large enough for (7) with a fixed saving, say $A=6$. Increase $B$ to be at least ten. All estimates start at sufficiently large $s$ depending on $k,B$.

#pagebreak()
== Proof of the moment estimate

It suffices to treat $F=1$. Removing the terms at $q<=s^B$ changes the mean of the $k$-th power by $O_(k,B)((log s)/s)$. Indeed the change is at most $k$ times the omitted total weight. For each $q^j<=sqrt(x)$ use Brun–Titchmarsh [1] at each sign to bound its incidence probability by $O(1/ph(q^j))$. Summing with weight $(log q)/s$ gives the assertion. For higher powers the union of the first omitted prime-power conditions for $q<=s^B$ costs $O(s^(B+1)/sqrt(x))$ by direct counting. A repeated prime above $s^B$ costs $O(s^(1-B))$ by the same counting over squares.

Replace $log T(p)$ in (5) by $s$, at relative cost $1+O_(k)(1/s)$ in the moment. Expand the power, grouping equal primes. A partition into $l$ blocks of sizes $j_i$ prescribes distinct primes $q_i>s^B$ and has weight
#eq(13)[$ product_(i=1)^l (((log q_i)/s) f(q_i))^(j_i),
 quad d=product_(i=1)^l q_i. $]
Only $d<=4x$ occurs. In the range $d<=x/s^B$ group $d$ dyadically, starting at $s^B$. Combine the weights into a nonnegative coefficient on $d$ of size $O_(k)(1)$, using at most $l!$ assignments. There is one assignment for $l=1$ and its weight is at most one. Apply (7) with $M=4x/D$ for each box, enlarging the complementary interval, then divide by $abs(calP_s) asymp x/s$. The total error is $O_(k)(s^(-4))$.

The main term is bounded by a constant times the sum of (13) divided by $d$. For $l>=2$ one prime is at most $sqrt(x)$, so we can put that block first and sum the others independently. For $l=1$ the main coefficient is absolute. This gives the first two terms of (12).
#pagebreak()
== Large selected products

It remains to handle $d>x/s^B$. Here $T(p)=m d$ with $m<=4s^B$. Choose a largest selected prime $q$. For large $s$ we have $q>=x^(1/(2k))$. Fixing $m$ and the other selected primes gives two prime conditions on $q$, namely $q$ and $a q plus.minus 2$ with $a=m d/q$. The two-form upper sieve [2] gives
#eq(14)[$ ll_(k) x/(a s^2) product_(t divides a,t " prime",t>2)
 (1+1/(t-2)) ll_(k) x (log s)^2/(a s^2). $]
We sum only when $4x/a>=x^(1/(2k))$. At an odd prime not dividing $a$ the forms omit two classes, otherwise at most one class is lost from that test. The displayed product is bounded by splitting at $s^2$ and applying Mertens' theorem. One may sift to a sufficiently small power of $x/a$ with level $(x/a)^(1/3)$, so the rounding errors are negligible.

Sum (14) by the reciprocal sums on $m$ and on the other $l-1$ primes, at cost $O_(k,B)((log s)^l)$. After division by $abs(calP_s)$ the result is $O_(k)(s^(-1/2))$ for fixed $B$. This includes $m=1,l=1$, and so includes the possibility that $T(p)$ itself is prime. We have proved (12). #endproof

= A contraction for a rare tail

Choose $k$ sufficiently large as below and put $alpha=1/(8k)$. Let $S$ and $s$ be positive integers with $s>=J S$ for a large integer $J$. Put $E>0$ and $D_0>=1$. Suppose
#eq(15)[$ norm(f)_(k,v)<=E (S/v)^alpha
 cases(D_0 & 1<=v<S,1 & S<=v<s), $]
and suppose the proportion on which $f$ is nonzero in $calP_v$ is at most $delta$ for $S<=v<=.6s$. We claim that for suitable parameters and $lambda=2^(-1/k)$,
#eq(16)[$ norm(Y_p(f))_(k,s)<=lambda E(S/s)^alpha + O_(k)(F s^(-1/(2k))). $]
#pagebreak()
== Choice of the high moment

Here and below $f>=0$. Write $U=E(S/s)^alpha$. On each prime interval of index $v$ the reciprocal sum with weight $f(q)^j$ is
#eq(17)[$ ll (1/v) norm(f)_(k,v)^j $]
by the prime number theorem and Hölder. In the rare range this has the extra factor $delta^(1-j/k)$ when $j<k$. All terms in $I_j$ have $v<s$. The ratio of $(v+1)^j$ to $v^j$ is at most two when $s$ is large, since $v>= B log s-1$.

After dividing $I_j$ by $U^j$ the resulting sum has terms bounded by a constant times $(v/s)^(j(1-alpha))/v$ with the indicated multipliers in (15) and (17). In particular,
#eq(18)[$ I_k/U^k<= C_1/(k(1-alpha))
 +O_(k)(D_0^k J^(-k(1-alpha))), $]
with $C_1$ absolute. For $1<=j<k$ we have
#eq(19)[$ I_j/U^j ll_(k) 1+D_0^j J^(-j(1-alpha)),
 quad I'_j/U^j ll_(k) delta^(1/k)+D_0^j J^(-j(1-alpha)). $]
These follow by summing the powers up to $s$ and $S$, respectively. In (18) one can use $sum_(v<s) v^(b-1)<=s^b/b$ for $b=k(1-alpha)>1$.

Put $xi=D_0 J^(-(1-alpha))$. If $xi<=1$, the mixed terms of (12) divided by $U^k$ cost $O_(k)(delta^(1/k)+xi)$. First take $k$ so large that $C_0 C_1/(k(1-alpha))<1/4$, then $delta$ sufficiently small in terms of $k$ alone. This works for any $D_0$ by subsequently choosing $J$ large enough in terms of $k,D_0$. Thus the first two terms in (12) total at most $U^k/2$. Taking the $k$-th root proves (16), with $lambda<1$.

We also use the estimate without rarity. If $norm(f)_(k,v)<=W(T/v)^alpha$ for $v<s$, the same sums give
#eq(20)[$ norm(Y_p(f))_(k,s) ll_(k) W(T/s)^alpha + F s^(-1/(2k)). $]
#pagebreak()
= Moving the endpoints

Suppose that $0<=a<b<=1$, $W=b-a$ and that for all integers $v>=1$,
#eq(21)[$ max(norm((a-u)_+)_(k,v), norm((u-b)_+)_(k,v))
 <=W (T/v)^alpha. $]
The scale parameters $T,K,S,J$ are positive integers. Initially take $[a,b]=[0,1]$ and $T=T_0$ large. We will shorten the interval by a fixed proportion while replacing $T$ by $S=K T$, with $K$ a fixed large integer.

Fix $k,alpha,delta$ as above. Choose $0<beta<1$ so small that
#eq(22)[$ (beta/(1-.6^alpha))^k<=delta. $]
Take $D_0=3/beta$ and choose $J$ as in (16). A sufficiently small constant $theta>0$ will be chosen before $K$. Among
#eq(23)[$ exp(theta S)<q<=exp(S/10), $]
either the primes with $u(q)>=(a+b)/2$ or those with $u(q)<=(a+b)/2$ carry at least half the reciprocal mass. By replacing $u$ by $1-u$ and reflecting the interval if needed, suppose the first case holds. This replacement preserves the hypothesis of Theorem 2.

Let $H$ be the sum of $1/(q-1)$ on these chosen primes. On every $calP_s$ with $S<=s<=J S$, the number $N_p$ of chosen divisors of $T(p)$ satisfies
#eq(24)[$ EE_s N_p=H+o(1), quad
 EE_s (N_p-H)^2<=H+o(1). $]
Indeed split $p$ into its classes modulo six. For one or two distinct marked primes the Chinese remainder theorem gives one reduced class at the corresponding modulus $6q$ or $6q q'$, per orientation. Bombieri–Vinogradov [1] applies to the total errors since the products are at most $6 exp(S/5)$ with bounded multiplicity. Use the prime number theorem for normalization. The claim follows by expanding the square.
#pagebreak()
== Starting the stronger estimate

In particular the probability of no chosen divisor can be made arbitrarily small, uniformly on $S<=s<=J S$, since $H>=1/2 log(1/(10theta))+o(1)$. Put
#eq(25)[$ c_0=theta/(10J), quad
 h_s=a+c_0 W (1+(S/s)^alpha), quad E=beta c_0 W. $]
We prove
#eq(26)[$ norm((h_s-u)_+)_(k,s)<=E(S/s)^alpha quad (s>=S). $]

On the initial range, a hit contributes at least $theta W/(4J)$ to $Y_p((u-a)_+)$ for large $S$. Since this exceeds $2c_0 W$, (5) gives
#eq(27)[$ (h_s-u(p))_+ <=Y_p((a-u)_+)
 +2c_0 W ind_(N_p=0) +4/p. $]
Choose $theta$ small enough that the middle term has norm at most $E J^(-alpha)/3$. It suffices to have $PP_s(N_p=0)<=(beta J^(-alpha)/6)^k$, where $PP_s$ is uniform probability on $calP_s$. This is independent of $K$ and $W$.

Use (20) and (21) to bound the first term in norm by
#eq(28)[$ ll_(k) W K^(-alpha)(S/s)^alpha+s^(-1/(2k)). $]
With $C_(20)$ the constant in (20), choose $K$ so that $K^(-alpha)<=min(c_0,beta c_0/(3C_(20)))$ and $K^(-1/(2k))<=(1-c_0)/2$. The remaining absolute errors are absorbed by starting at sufficiently large $T_0$. The uniform check over all successive stages is given on page 10.

The estimates on this initial range use the inherited interval (21) throughout. In particular the possible term $T(p)$ prime in the same logarithmic interval as $p$ was covered by the error on page 6.
#pagebreak()
== Propagating the estimate

For an integer $s>J S$ assume (26) for all indices from $S$ through $s-1$. Put $f(q)=(h_s-u(q))_+$. Convexity gives
#eq(29)[$ (h_s-u(p))_+<=Y_p(f)+4/p. $]
On $S<=v<s$, the bound (15) follows from $h_v>=h_s$ and the induction hypothesis. For $v<S$, the inherited estimate gives
#eq(30)[$ norm(f)_(k,v)<=(K^(-alpha)+2 c_0)W(S/v)^alpha
 <=D_0 E(S/v)^alpha. $]
On $S<=v<=.6s$ each positive value of $f$ requires
#eq(31)[$ (h_v-u(q))_+>=c_0 W (S/v)^alpha(1-.6^alpha). $]
By (22), (26) and Markov's inequality this happens on a proportion at most $delta$. Apply (16) in (29). The resulting leading term has coefficient $lambda<1$ and the errors fit in the remaining margin, proving (26).

Replace $a$ by $a+c_0 W$. The new width is $(1-c_0)W$. For $v>=S$ the lower estimate follows from (26) and the upper one from (21). At $v<S$, both bounds follow from $K^(-alpha)+c_0<=1-c_0$. This restores (21) for all earlier indices as well.

For the error check write $T_i=T_0 K^i$, $W_i=(1-c_0)^i$. Relative to $W_i(S/s)^alpha$, the terms $s^(-1/(2k))$ and $4 exp(-s)$ cost at most a constant times
#eq(32)[$ T_0^(-1/(2k)) (K^(-1/(2k))/(1-c_0))^i $]
since $alpha<1/(2k)$. The constant can depend on all already fixed parameters. Enlarge $K$ and then $T_0$. This gives the required margins at every stage.
#pagebreak()
== Identifying the limit

The nested closed intervals have one point $c$ in common. For $T_i<=s<T_(i+1)$ use (21) with $T=T_i$ to obtain $norm(u-c)_(k,s)<=3 W_i$. Since $s<K T_i$, we also have $W_i ll s^(-gamma)$ with the exponent below. This proves (6) with $gamma=-(log(1-c_0))/(log K)$, including the finitely many small intervals on enlarging the constant.

For strict positivity suppose $g(q_0)>0$. Primes $q equiv 1 "mod" 6$, $q equiv 2 "mod" q_0$ satisfy $g(q)>=g(q_0)$ by nonnegativity and the recurrence. This progression has positive prime density. In (23) use this progression as the chosen set. The estimates (24) hold as before, and taking $theta$ sufficiently small depending on $q_0$ makes the miss probability sufficiently small.

Start the lower estimate directly at a large fixed $S$. Use
#eq(33)[$ h_s=d(1+(S/s)^alpha), quad d=g(q_0)/(10J S),
 quad E=beta d. $]
A hit now contributes at least $g(q_0)/(2 J S)$ to $Y_p(u)$ on the initial range. There is no inherited negative part since $u>=0$. This starts (26) with the new parameters. At later indices $v<S$ the bound $f<=2d$ suffices for (30). The same bound at all indices gives $F<=2d$ in (16), so the moment error scales with $d$ and fits by choosing $S$ large. The term $4/p$ is exponentially small. Thus (26) holds for all $s>=S$, and (6) implies $c>=d>0$. This proves Theorem 2. #endproof

Strict positivity is a statement about each fixed nonzero coordinate. The threshold for starting (33) may depend on the first prime where it is nonzero.
#pagebreak()
= The full vector of multiplicities

For each $r in R$ apply Theorem 2 to $V_r$ after division by an absolute constant in (2). This gives
#eq(34)[$ EE_s abs(V_r(p)/(log p)-rho_r) ->0,
 quad rho_r>0. $]
To sum the conclusions, use (6) on $D_B$ from (4), again after an absolute rescaling. In fact $0<=D_B(n)<=C log n$ by (2), and $D_B(p)=D_B(T(p))$. Thus there is a number $d_B>=0$ such that
#eq(35)[$ EE_s abs(D_B(p)/(log p)-d_B) ll s^(-gamma), $]
with an absolute implied constant.

For $B$ large take $s=floor(log B)-1$. All prime inputs in the interval are below $B$ and so are their lower terminal labels. The left side of (35) equals $d_B$. Hence
#eq(36)[$ 0<=d_B ll (log B)^(-gamma). $]
This step uses the uniformity of Theorem 2 even though $D_B$ depends on $B$.

For a finite subset of $R$ above $B$, the sum of the corresponding $rho_r log r$ is bounded by $d_B$, by (34)–(35) and nonnegativity. Thus the entire series on this tail is bounded by $d_B$. The upper limit in (3) is consequently at most $2d_B$, by (34) on the initial segment and (35) on the tail. Let $B$ grow to get (3). We now have the exact identification
#eq(37)[$ d_B=sum_(r in R,r>B) rho_r log r. $]
The right side is positive if and only if at least one twin pair starts beyond $B$, however far away. This proves Theorem 1. #endproof

One cannot deduce that $d_B>0$ from (36). That estimate allows the left side to vanish identically after a finite cutoff.
#pagebreak()
= Testing divisibility by substitutions

On positive integers coprime to six allow the replacement of any prime factor $q$ by $T(q)$ and the reverse move, also inside a product. Write $a ≼ b$ if $b$ can be transformed into $a c$ for some positive integer $c$. This is divisibility in the commutative monoid defined by the relations.

Each move preserves $V$. Conversely, descending through the factors and replacing each upper twin endpoint by its lower partner gives the representative $product_(r in R) r^(V_r(n))$. Thus
#eq(38)[$ a ≼ b quad arrow.l.r.double quad V_r(a)<=V_r(b) " for all " r. $]
For a prime $p$ let $K(p)$ be the smallest positive integer $j$ such that
#eq(39)[$ a^2 ≼ (p^2)^j quad "for all " 1<a<=p, quad "gcd"(a,6)=1. $]
Take $K(p)=infinity$ when there is no such $j$. Both test inputs are composite. By (38) one may equivalently cancel the common factor two in their label vectors.

*Theorem 3.* If the twin pairs are finite, there exists a fixed $J$ such that $K(p)<=J$ for a proportion tending to one in $calP_s$. If the twin pairs are infinite then $K(p)->infinity$ along all primes.

In the finite case the finitely many limits in (34) are strictly positive. Except on a proportion tending to zero, all coordinates $V_r(p)$ are simultaneously at least $rho_r(log p)/2$. By (2), $V_r(a) ll (log p)/(log r)$ for $a<=p$. This proves the first assertion.

For the converse take $a=r^(floor((log p)/(log r)))$ separately for each $r<=p$ in $R$. The floor of a real number at least one is at least half that number. If (39) holds, then
#eq(40)[$ j |V(p)|_* >= 1/2 (log p) \#\{r in R:r<=p\}. $]
Apply (2). This also gives the asserted divergence when some tests have no finite solution. #endproof

For clarity, set $sigma_r=sup_q V_r(q)/(log q)$ over primes. Then the maximum of $V_r(a)/(log p)$ over inputs $a$ in (39) tends to $sigma_r$ for each fixed $r$. The upper bound is additivity, and powers of any fixed $q$ give the reverse limiting bound. Thus in the finite case the least *real* factor needed in the vector inequalities in (38) tends in probability to $max_r sigma_r/rho_r$. The integer test requires rounding upwards.
#pagebreak()
== What must be forced

To prove infinitude it would suffice to show that for every fixed $J$ the proportion of primes in $calP_s$ failing (39) at $j=J$ has positive upper limit. The test involves exact divisibility after substitutions and no assumed density of twin pairs. Its failure still has to be proved independently of a new terminal label. The choice of $a$ used in (40) cannot serve that purpose, since it starts with a known terminal label.

There is an instructive restriction on identifying such primes by a direct descent. Let $C(n)=sum_(r in R) V_r(n)$ be the number of leaves, with repetitions. The strict records of
#eq(41)[$ (log(p+1))/C(p) $]
over successive primes from five onward are exactly the two endpoints of each twin pair. Every such endpoint sets a record because $C(p)=1$. At a composite split $T(p)=q_1 ⋯ q_j$ with $j>=2$,
#eq(42)[$ p+1<= T(p)+3<product_i (q_i+1), $]
since all factors are at least five. Taking logarithms and dividing by $sum_i C(q_i)$ bounds (41) strictly by the maximum of the earlier ratios at these children. This explains why propagating an existing record through composite splits alone cannot give a larger one.

#heading(level:1,numbering:none)[References]

\[1\] H. Iwaniec and E. Kowalski. _Analytic Number Theory._ American Mathematical Society Colloquium Publications 53 (2004). Multiplicative large sieve, primes in progressions and Bombieri–Vinogradov.

\[2\] J. Friedlander and H. Iwaniec. _Opera de Cribro._ American Mathematical Society Colloquium Publications 57 (2010). Linear sieve and upper bounds for pairs of linear forms.

\[3\] Twin Prime Project. #refu("https://github.com/cosmosgeek0/Twin-Prime/blob/main/33-prime-neighbors.pdf","Twin primes and products of rational numbers modulo cubes"). Working paper 33, §2. The descent in (1) keeps the integer multiplicities before reduction modulo three.