#set document(title:"Prime grids in the shifted multiplication table",author:"Twin Prime Project",date:datetime(year:2026,month:12,day:28))
#set page(width:595.28pt,height:791pt,margin:(x:62pt,top:56pt,bottom:61pt),footer: context [
  #line(length:100%,stroke:.35pt+rgb("#bcc9d0"))
  #v(1pt)
  #text(size:9pt,fill:rgb("#43586a"))[Twin Prime Project   ·   Working paper 44 #h(1fr) #counter(page).display()]
])
#set text(font:"Times New Roman",size:12.5pt,lang:"en",fill:rgb("#142231"))
#show math.equation: set text(font:"STIX Two Math",size:12.5pt)
#set par(justify:true,leading:.71em,spacing:.94em)
#set heading(numbering:"1.1.")
#show heading.where(level:1): it=>block(above:1em,below:.82em,sticky:true)[#text(size:15pt,weight:"bold",fill:rgb("#152c44"))[#if it.numbering!=none [#counter(heading).display() ]#it.body]]
#show math.equation.where(block:true):set block(above:.72em,below:.72em)
#let eq(n,body)=block(width:100%,above:.8em,below:.8em,breakable:false)[#grid(columns:(24pt,1fr,24pt),align:(left+horizon,center+horizon,right+horizon),[],body,text(size:10.5pt)[(#n)])]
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
#align(center)[#text(size:19.4pt,weight:"bold")[Prime grids in the shifted multiplication table]
#v(.32em)
#text(size:10.6pt,fill:rgb("#455c6c"))[Twin Prime Project   ·   Research draft   ·   28 December 2026]]

#let sim=math.op("∼")
#let ZZ=math.bb("Z")
#let EE=math.bb("E")
#let Prob=math.bb("P")
#let calN=math.cal("N")
#let calM=math.cal("M")
#let rad=math.op("rad")
#let limi=math.op("lim inf",limits:true)
#block(inset:(x:9pt))[#text(size:11pt)[*Abstract.* We count ordered square grids of distinct primes $u_i v_j+s$ with $s=plus.minus 2$. The side length grows as the square of $log log X$. After taking the root indexed by the number of entries and dividing by the local prediction, we obtain a lower bound of one and an upper bound of four, up to vanishing errors. A shortage of twin primes raises the lower bound. The argument removes all primality restrictions on the input variables. The lower bound survives arbitrary deletion of $o(X/(log X)^2)$ outputs. We also give a sufficient comparison with one composite entry.]]

= A count on one interval
Let $X$ tend to infinity. Write
#eq(1)[$ L=log X, quad l=log L, quad k=ceil(l^2), quad H=product_(p<=2k)(1-1/p)^(-1), $]
where $p$ always denotes a prime. Thus $H sim e^gamma log(2k)$. For a fixed $s in {-2,2}$ let $N_s(X)$ count ordered pairs of integer vectors $(u,v)$ of length $k$ with
#eq(2)[$ u_i,v_j >=exp(sqrt L), quad X<u_i v_j<=2X quad (1<=i,j<=k), $]
such that the $k^2$ numbers $u_i v_j+s$ are distinct primes. There is no primality requirement on either vector. Set
#eq(3)[$ R_s(X)=L/H (N_s(X)/X^k)^(1/k^2). $]
Let $T(X)$ count primes $p$ with $X<p<p+2<=2X$ and $p+2$ prime. Normalize by
#eq(4)[$ Sg=2 product_(p>2)(1-1/(p-1)^2), quad tau(X)= (L^2 T(X))/(Sg X) . $]

*Theorem 1.* For each of the two signs,
#eq(5)[$ 1+2/5 (1-tau(X))_+ - o(1) <= R_s(X) <= 4+o(1). $]
Here $a_+=max(a,0)$. The term $X^k$ corresponds to $2k$ vertex choices at complementary sizes. The exponent $1/k^2$ corresponds to the prime conditions.
#pagebreak()
== What would imply infinitude
A last twin pair would force
#eq(6)[$ limi_(X arrow.r infinity) min_(s=plus.minus 2) R_s(X) >=7/5 . $]
A bound $R_s(X)<=7/5-c$ for any fixed $c>0$ on an unbounded sequence for either sign would contradict (6). In fact this would give $tau(X)>=5c/2-o(1)$ there. This is stronger than the infinitude sought. Section 12 allows an exceptional set of outputs to be removed before seeking this upper bound. The bound in (5) leaves the condition open.

The problem has a feature that distinguishes it from an upper bound for twin pairs. In the part of the grid used to force the extra term, $u_i v_j$ is a product of at least two primes exceeding three. Whenever $p=u_i v_j+s$ is prime, the neighbor $p-s$ is composite and $p+s$ is divisible by three. Thus no output used for the extra term is a twin endpoint. The implication is through a change in the number of grids.

== The order of the argument
At each $X$ the count uses all grids in (2). The proof of the lower bound starts on a rectangle inside this region. Two applications of Jensen's inequality convert an edge average into a grid count. Even a loss of a fixed power of $log X$ per vertex disappears after taking the root in (3).

The unconditional lower bound uses the usual distribution of primes in arithmetic progressions. To obtain the additional term in (5), we first show that a shortage of twins forces an excess on a rectangle, using the fixed-residue sieve comparison of [1, Sections 6–7] on a single dyad. We then restrict the vertices to compatible residue classes. The cost in density is small on the scale of the root.

For the upper bound we fix all vertices except those of one edge. All other edge conditions then factor into two vertex weights. A sieve estimate uniform in both weights therefore applies, and we can replace the edges one at a time. This permits sieving an increasing number of forms while paying a constant loss per edge. Section 8 explains a limitation of a different procedure that treats all the residues in a single local calculation.
#pagebreak()
= Local densities
Write $V(z)=product_(p<=z)(1-1/p)$. Let $a_p$ be the probability, for $2k$ independent uniform vertices modulo $p$, that none of the entries $u_i v_j+s$ vanishes modulo $p$. Put
#eq(7)[$ calH_k=product_p a_p(1-1/p)^(-k^2). $]
The condition that the outputs be different is imposed on the integers. Their residues are allowed to coincide.

*Lemma 2.* The product converges at each $k$ and
#eq(8)[$ calH_k^(1/k^2)=H exp(O(1/log k)). $]
Moreover for any $w>=2k$ the normalized product through $w$ satisfies the same estimate.

*Proof.* At two, $a_2=2^(-2k)$. At an odd prime partition the nonzero classes into equal halves. Assign the $u_i$ to the first half and $-s/v_j$ to the second. This gives $a_p>=3^(-2k)$. Since $a_p<=1$, the primes through $2k$ contribute $k^2 log H+O(k^2/log k)$ to the logarithm.

For $p>2k$, let $D_p$ count distinct nonzero row residues. Conditional on the rows, the survival probability is $(1-D_p/p)^k$. Averaging gives $a_p$. By convexity,
#eq(9)[$ a_p>= (1-EE D_p/p)^k >= (1-1/p)^(k^2), $]
since $EE D_p=(p-1)(1-(1-1/p)^k)$. For the other direction put $C_p=k-D_p$. At the $i$th draw the probability of a zero or repetition, given the past, is at most $i/p$. Hence
#eq(10)[$ log EE exp(k C_p/p)<= sum_(i<=k) i/p (exp(k/p)-1) ll k^3/p^2. $]
Use $(1-D_p/p)^k<=exp(-k^2/p+k C_p/p)$ and $-log(1-1/p)=1/p+O(1/p^2)$. Summing (10) with $sum_(p>2k)p^(-2) ll 1/(k log k)$ proves (8). #endproof
#pagebreak()
= From a rectangle to a grid
Let $calA,calB$ be finite sets of positive integers, with probability measures $mu,nu$. Assume every product belongs to $(X,2X]$ and that all vertices satisfy the lower cutoff in (2). Put $G(u,v)=ind_(PP)(u v+s)$ and let $d=EE_(mu times nu)G$. Suppose
#eq(11)[$ max mu ll Q^(-1)exp(o(k)), quad max nu ll Y^(-1) exp(o(k)), $]
where $Q Y asymp X$ and both $Q,Y$ exceed a fixed power of $X$.

*Lemma 3.* If $d gg 1/L$ then
#eq(12)[$ N_s(X)>=X^k d^(k^2) exp(-o(k^2)). $]

*Proof.* Choose all vertices independently. The probability of having prime outputs is
$ EE_(u_1,dots,u_k) (EE_v product_i G(u_i,v))^k
>= (EE_v (EE_u G(u,v))^k)^k >= d^(k^2). $
For two different index pairs, condition on all variables except one occurring on just one side of the equality $u_i v_j=u_(i')v_(j')$. This leaves at most one choice. Even summed over the $O(k^4)$ pairs, the probability of a coincidence is smaller by a power of $X$ than $d^(k^2)$, since $k^2 log L=o(L)$. Divide the probability left by the maximum point mass from (11). #endproof

== A small modulus
In all lower bounds take
#eq(13)[$ z=k/log k, quad W=product_(p<=z)p, quad H_z=1/V(z). $]
Then $log W=O(z)=o(k)$ and $H_z/H arrow.r 1$. A single residue class modulo $W$ is thus affordable in (11), even alongside any fixed logarithmic losses. The modulus grows faster than every fixed power of $log X$. The estimates needed below average errors over moduli or over divisors of $W$.
#pagebreak()
= The unconditional lower bound
Take $Q=X^(1/3)$ and $Y=X^(2/3)$, and intervals $calQ=(Q,1.2Q]$, $calY=(Y,1.2Y]$. All products are in $(X,2X]$. Restrict $u in calQ$ to the units modulo $W$, and let $m$ count them. Then $m sim 0.2 Q/H_z$. For each such $u$, count primes $u v+s$ with $v in calY$.

The maximal Bombieri–Vinogradov theorem [2] gives
#eq(14)[$ sum_(u in calQ,(u,W)=1) sum_(v in calY) G(u,v)
 = (0.2Y)/L sum_(u in calQ,(u,W)=1) u/ph(u)
 +o(m Y/L), $]
where a relative $O(1/L)$ in the main term is understood, by partial summation. Here and below interval sums run over integers unless otherwise specified. The moduli are below $2X^(1/3)$, the residue $s$ is reduced, and the progression endpoints are at most $2X+2$. In particular some unit class of $u$ modulo $W$ has edge density at least $(1-o(1))/L$.

Keep the entire chosen class. For all these $u$ the same single class of $v$ is forbidden at each prime through $z$. All edges remain on removing those classes, since their outputs exceed $z$. The Chinese remainder theorem leaves $(1+o(1))0.2Y/H_z$ possible columns. The new edge density is at least $(1-o(1))H_z/L$. Both uniform vertex measures satisfy (11), so Lemma 3 proves $R_s(X)>=1-o(1)$.

== Why the second lower bound needs different vertices
In (14) the vertex $u$ may be composite. In the next argument it is the least prime factor of the unshifted product. The density cost of requiring a prime is again negligible in (11). The arithmetic gain will come from the fact that a prime input $n$ has full sieve weight regardless of whether $n+s$ is prime.
#pagebreak()
= The excess under a shortage of twins
For this section let $1/2<rho<4/7$ and $D=X^rho$. Take the ordinary upper linear-sieve weights $lambda(d)$ of [3, (3.1)] with sieving primes below $X^(1/4)$. Thus $lambda(1)=1$, and $lambda(d)=mu(d)$ on decreasing squarefree prime lists satisfying
#eq(15)[$ p_1 dots p_(j-1) p_j^3 <=D quad "for each odd" j . $]
Other coefficients vanish. For a small fixed $alpha>0$ write
#eq(16)[$ A(n)=ind_(P^-(n)>X^alpha) sum_(d divides n) lambda(d), quad
 B_X=L/X sum_(X<n<=2X)A(n). $]
The weight is nonnegative by the upper sieve and equals one on prime inputs. Also $A(n) ll_alpha 1$ in this interval.

*Lemma 4.* For every fixed $eps>0$, taking $alpha$ sufficiently small in terms of $eps,rho$, we have
#eq(17)[$ B_X<=2/rho+o(1), quad
 abs(L^2/(Sg X) sum_(X<n<=2X) A(n) ind_(PP)(n+s)-B_X)<eps $]
for all sufficiently large $X$.

*Proof.* We include the passage to one dyad from [1]. Drop the roughness condition for an upper bound on $B_X$, count multiples and apply the linear-sieve main term [3, (4.9)]. With $F(t)=2 exp(gamma)/t$ for $1<=t<=3$, this gives
$ B_X <= L V(X^(1/4))(F(4rho)+o(1))+O(L D/X) = 2/rho+o(1). $
A possible endpoint prime in the sieve product changes this by $o(1)$.

To compare the two masses retain only rough $d$ in (16). Split the decreasing prime coordinates $log p/log X$ into fixed small intervals, retaining disjoint boxes strictly inside (15). At most $rho/alpha$ prime slots occur. The omitted boundary strips have arbitrarily small reciprocal divisor mass at fixed $alpha$, by prime reciprocal summation.

#pagebreak()
For each omitted rough divisor write $n=d j$. The upper sieve [4] gives
#eq(18)[$ sum_(j asymp X/d, P^-(j)>X^alpha)1 ll_alpha X/(d L), quad
sum_(j asymp X/d, P^-(j)>X^alpha) ind_(PP)(d j+s) ll_alpha X/(d L^2). $]
One can sieve $j$ through $X^alpha$ and $d j+s$ through $X^(1/20)$. The two roots at a common odd prime are distinct, the correction at divisors of $d$ is bounded, and $X/d>=X^(3/7)$. Thus the omitted strips cost arbitrarily little in both normalized sums.

Choose $b>0$ with $rho+2b<4/7$ and $alpha<b/4$. On each retained box insert the fundamental lemma through $X^alpha$ at level $X^b$ with the two appropriate signs. For $n+s$ prime the small-prime restriction at two is automatic. Each coefficient on the combined modulus is well-factorable of level $X^(rho+2b)$ in the sense of [3, Definition 2.1]. Indeed for any division of the level into two capacities at least one, put the small sieve into the larger capacity, charging $X^b$. Then assign the prime intervals in decreasing order, always to the larger remaining capacity. For the upper endpoints $P_i$, condition (15) gives
#eq(19)[$ P_1 dots P_(j-1) P_j^2 <= D quad "for all" j. $]
At even $j$ use the preceding odd condition. Thus each assignment fits, and the disjoint prime supports keep the convolution factors bounded by one.

Apply Bombieri–Friedlander–Iwaniec [3, Theorem 2.2] at the fixed residue $s$. For ordinary counting use rounding, with error $O(X^(rho+b))$ before normalization. Write $w_0=X^alpha$. On a retained box the two main terms, ordinary and shifted, are respectively
#eq(20)[$ L V(w_0) sum_d lambda(d)/d, quad
 L/Sg product_(2<p<=w_0)(1-1/(p-1)) sum_d lambda(d)/ph(d). $]
Their difference tends to zero at fixed parameters, since $d/ph(d)=1+o_alpha(1)$ uniformly and the small products have ratio tending to $Sg$. The two relative sieve errors cost $O(alpha^(-2)exp(-c b/alpha))$ in absolute total by $sum_d 1/d ll 1/alpha$ on rough divisors. Choose $alpha$ first, then the mesh and then $X$. #endproof
#pagebreak()
== Extracting a rectangle
Suppose $tau(X) arrow.r t<1$ on some sequence. Fix
#eq(21)[$ 1<theta<1+2/5(1-t). $]
Choose $rho<4/7$ so close to $4/7$ that $theta-(theta-1)2/rho>t$, and then take $eps$ small in Lemma 4. Subtract the prime inputs, whose contribution uses $T(X)$ up to two endpoints. We obtain
#eq(22)[$ sum_(X<n<=2X, n " composite") A(n) (L/Sg ind_(PP)(n+s)-theta)
 gg X/L . $]
In fact the left side multiplied by $L/X$ is at least $theta-(theta-1)B_X-tau(X)-eps+o(1)$.

Write $n=q y$ with $q$ the least prime factor. The cases $q divides y$ cost $O_alpha(L X^(1-alpha))$ by square counting. For fixed $y$ rough through $w_0$, the coefficient
#eq(23)[$ A(q y) ind_(X<q y<=2X) ind_(w_0<q<P^-(y)) $]
changes only a bounded number of times as $q$ runs through the primes. Indeed the divisors of $y$ are bounded in number at fixed $alpha$, and each extension by $q$ puts it last in (15). All eligibility tests in $q$ are interval tests.

Use consecutive intervals for $q$ of ratio $1+gamma_0$ on $(w_0,sqrt(2X)]$, allowing a full last interval. Discard the pieces for each $y$ which contain a transition, including any clipped endpoints. The absolute cost per transition is
#eq(24)[$ ll_alpha gamma_0 X/(y L) . $]
For the positive term, upper-sieve both $q$ and $q y+s$ in an interval of length comparable to $gamma_0 X/y$ through $X^(alpha/20)$. The local correction is bounded since every prime factor of $y$ exceeds $w_0$. For the other term sieve $q$ alone. These estimates hold with constants independent of fixed small $gamma_0$ once $X$ is large enough. The reciprocal sum of the possible $y$ is $O_alpha(1)$ by the Euler product. Choose $gamma_0$ sufficiently small after $alpha$.
#pagebreak()
Among $O_(alpha,gamma_0)(L)$ intervals, one therefore has retained signed total $gg X/L^2$. Denote its prime set by $calQ$ and its left endpoint by $Q$. Write $Y=X/Q$. Let $a_y$ be the constant coefficient in (23) on this interval. Retain only the $y$ with $a_y>0$. Then
#eq(25)[$ sum_y a_y sum_(q in calQ) (L/Sg G(q,y)-theta) gg X/L^2. $]
All $y$ in the sum are comparable to $Y$, and $Q,Y$ exceed fixed powers of $X$.

Group $y$ by its class modulo $W$ from (13). Pick a class contributing $gg X/(W L^2)$. Its total coefficient mass is at least a constant times $Y/(W L^3)$, by the trivial bound on the inner sum. Thus sampling these $y$ proportionally to $a_y$ gives maximum atom $Y^(-1)exp(o(k))$.

Every successful $q$ avoids the same nonzero forbidden residue modulo each odd $p<=z$, since all selected $y$ are in one unit class. The proportion of eligible primes among $calQ$ is
#eq(26)[$ (1+o(1)) product_(2<p<=z)(1-1/(p-1))
 = (1+o(1))Sg / H_z . $]
For this assertion expand by inclusion and exclusion. Each odd divisor of $W$ requires one reduced residue class of $q$. The moduli are at most $W=X^(o(1))$, so Bombieri–Vinogradov at size $Q$ absorbs the sum of absolute errors. The identity of the products follows from (4). The prime two is already avoided by the output for odd vertices.

Sample uniformly from these eligible primes. The number of them is $gg Q/(L H_z)$, so (11) holds. Equation (25), on the chosen class, gives edge density at least $(theta-o(1)) H_z/L$. Apply Lemma 3 and let $theta$ increase to the limit allowed by (21). This proves the lower bound in (5) on the chosen sequence. Along any sequence violating (5) by a fixed amount, the unconditional lower bound would permit passage to a subsequence with $tau(X) arrow.r t<1$. This finishes the proof of the lower bound. #endproof
#pagebreak()
= A sieve comparison for a single entry
Use boxes $Q<u<=4Q$, $Y<v<=4Y$ where $Q Y asymp X$, $Q<=Y$ and $Q>=exp(sqrt L)/4$. All estimates below are uniform on these boxes. Put
#eq(27)[$ w=exp(L^(1/10)), quad D=sqrt X exp(-4 L^(1/5)), quad R=sqrt D, $]
and $U(u,v)=ind_(P^-(u v+s)>w)$. For large $X$ all arguments are positive.

*Lemma 5.* Uniformly for arbitrary real coefficients $0<=a_u,b_v<=1$,
#eq(28)[$ sum_(u,v) a_u b_v G(u,v) <= (4+o(1))/(L V(w))
 sum_(u,v) a_u b_v U(u,v)+O(X exp(-c L^(1/10))) $]
for an absolute $c>0$.

== A square on the large prime factors
Write $calD$ for squarefree integers through $R$ supported on primes above $w$, including one. Set
#eq(29)[$ J=sum_(m in calD)1/ph(m), quad
 lambda_d= (mu(d)d)/J sum_(m in calD, d divides m)1/ph(m) quad (d in calD). $]
The other coefficients are zero. Here $lambda_1=1$ and $abs(lambda_d)<=1$. Indeed in $J$ group the terms $m=a b$ with $a divides d$, $(b,d)=1$, $b<=R/d$, and use $sum_(a divides d)1/ph(a)=d/ph(d)$.

Expand the nonnegative square
#eq(30)[$ (sum_(d divides n)lambda_d)^2=sum_(d divides n) c_d, quad
 c_d=sum_([i,j]=d)lambda_i lambda_j, $]
where $[i,j]$ denotes the least common multiple. Thus $d<=D$ when $c_d!=0$ and $abs(c_d)<=3^(omega(d))$ for squarefree $d$. Moreover
#eq(31)[$ sum_d c_d/d = sum_(m in calD)ph(m)(sum_(d in calD, m divides d)lambda_d/d)^2=1/J . $]
Indeed expand the gcd using Euler's totient, then invert (29) to obtain $mu(m)/(J ph(m))$ inside the square.
#pagebreak()
The harmonic sum over the integers through $R$ is at most
$ V(w)^(-1) sum_(n<=R,P^-(n)>w) 1/n <= V(w)^(-1) J. $
For the first bound split an integer into the part supported on primes through $w$ and the rest. For the second group the rough integers by their radical and extend all permitted exponents to infinity. Consequently
#eq(32)[$ 1/J <= 1/(V(w) log R) = (4+o(1))/(L V(w)). $]

== The two sets of prime factors
Restrict the vertices to odd integers, as both indicators vanish otherwise. Majorize the absence of odd prime factors through $w$ by Bonferroni through an even order $m_0 sim L^(1/10)$. Let $b_e'$ denote its coefficients on products $e$ of distinct odd primes through $w$. Set $E=w^(m_0+1)$, so $D E<=sqrt X exp(-2 L^(1/5))$ for large $X$.

On prime entries the product of the square and the Bonferroni upper weight is one, and on all other entries it is nonnegative. It suffices, by (31), to bound the centered expression
#eq(33)[$ sum_(d,e) c_d b_e' sum_(u,v) a_u b_v
 (ind_(d e divides u v+s) - 1/d ind_(e divides u v+s)). $]
In the term without $d$, replacing the upper weight by the actual roughness condition costs $O(X exp(-c L^(1/10)))$. For each omitted squarefree product $e$ at order $m_0+1$, summing first on $v$ costs $O(Q(Y/e+1))$. Use
#eq(34)[$ sum_e 1/e <= (sum_(p<=w)1/p)^(m_0+1)/(m_0+1)!, $]
at that order, and $Q E ll X^(1/2+o(1))$ for the rounding. This proves the asserted replacement by the factorial bound.

If $(u,e)>1$ both indicators vanish. If $(u,d)>1$ the first vanishes. The second then contributes negligibly, since uniformly in $u$,
$ sum_(d, (d,u)>1) abs(c_d)/d ll L^3 sum_(p divides u,p>w)1/p ll L^4/w . $
Here one also sums the absolute small-prime weight, whose mean over $v$ is $O(log w+E/Y)$ by counting progressions.
#pagebreak()
== Nonzero frequencies of large denominator
For $(u,d e)=1$ expand the congruence modulo $d e$ and group by the reduced denominator $r$. The terms with $r divides e$ are exactly the subtracted term of (33), by additive orthogonality modulo $e$. Every other $r$ is above $w$. Write $e_r(t)=exp(2pi i t/r)$.

For a fixed modulus $m=d e$ and $r divides m$, the coefficient at numerator $h$ of the additive transform of $b_v$ contains
$ sum_((u,m)=1) a_u e_r(h s overline(u)), $
where the inverse is modulo $r$. Its squared norm over $h$ modulo $r$ is $O(Q(Q+r))$. Indeed multiplication by $s$ and inversion permute the units, and each residue occurs $O(1+Q/r)$ times. The modulus determines $d,e$ uniquely. For each fixed $r$ the absolute weights obey
#eq(35)[$ sum_(d,e, r divides d e) (abs(c_d b_e'))/(d e) ll L^3 3^(omega(r))/r . $]
This follows by extending the sum over squarefree complementary factors to the Euler product through $D E$.

On a dyad $r asymp M$, the triangle inequality for this norm and $sum_(r<=2M)9^(omega(r)) ll M L^8$ give total squared coefficient mass
#eq(36)[$ ll L^14 Q(Q+M)/M . $]
By Cauchy and the additive large sieve [2], the contribution divided by $Q Y$ is bounded by
#eq(37)[$ ll L^7 sqrt(1/M+1/Q+M/Y+M^2/(Q Y)). $]
All four terms save an exponential in $L^(1/10)$, since $M>w/2$, $M<=D E$, $Y gg sqrt X$ and $Q>=exp(sqrt L)/4$. Summing the dyads proves (28). #endproof

#pagebreak()
= Replacing all the entries
For a function $B$ on a rectangle write
#eq(38)[$ t_k(B)=EE_(u,v) product_(1<=i,j<=k) B(u_i,v_j), $]
with independent uniformly distributed vertices. For the upper bound we may drop distinctness and enlarge the product range. Every grid in (2) has all its rows within a factor of two of each other, by fixing one column, and conversely. Thus it lies in one of $O(L)$ rectangles as in Section 6, up to transposition. Indeed take the dyad containing the smallest row and the dyad containing the smallest column. Their lower endpoints have product comparable to $X$. We may use the enlarged intervals of ratios four.

Apply (28) to the first entry after fixing every other vertex. All the other factors either are constant or depend on just one of the two free vertices. They are bounded between zero and one. The same remains true after any number of replacements by $U$. The multiplier in (28) is below one for large $X$, so iteration gives
#eq(39)[$ t_k(G)<= ((4+o(1))/(L V(w)))^(k^2)t_k(U)
 +O(k^2 exp(-c L^(1/10))). $]

== Evaluation on the small primes
At each prime $p<=w$ declare a failure if $p$ divides at least one entry. The probability of failure for independent uniform residues modulo $p$ is $1-a_p$. For $p>2$ it is at most $k^2/p$ by the union bound. In the product of the local probability spaces the sum of the failure probabilities is therefore $O(k^2 log L)$.

Use the two Bonferroni truncations adjacent to the even order $m_0$ of Section 6. Each intersection is a test modulo a squarefree integer $e<=E$. The distribution of one integer vertex in a box of length $Z$ differs from uniform residues in total variation by at most $e/Z$. Thus the total error replacing the truncated integer sums by the corresponding independent residue sums is
#eq(40)[$ ll k E^2 /min(Q,Y) ll exp(-c sqrt L). $]
The bound is for the complete table of local residues, with no independence assumed between entries sharing a vertex.
#pagebreak()
The error between consecutive truncations in the local probability space is at most $(C k^2 log L)^(m_0)/m_0!$, which is $O(exp(-c L^(1/10)))$. Thus (8) gives
#eq(41)[$ t_k(U)=(H V(w))^(k^2) exp(O(k^2/log k)). $]
Indeed the two absolute errors are negligible relative to the local product since $k^2 log L=o(L^(1/10))$. For the same reason the additive error in (39) is negligible at the grid scale.

In passing from a probability to the count on all boxes, the factor in addition to $X^k$ is at most $O(L) C^k=exp(o(k^2))$. Substitution of (41) in (39) now proves the upper bound of (5). #endproof

= A limitation of simultaneous local comparisons
A different approach is to seek a single majorant on the product of all small-prime residue spaces. We quantify a loss for a specified class of such majorants. This is a statement about local information. It does not bound the actual grid count from below by the same amount.

Fix $C>0$ and let $P_0=ceil(2sqrt X)$. Take uniform independent vertex residues at each prime through $P_0$, independently between primes. Write $E_0$ for the event that no prime through $P_0$ divides an entry. In the integer range (2), avoiding these primes is equivalent to primality for sufficiently large $X$, before checking distinctness.

Let $F$ be a sum of arbitrary real functions. Each summand may examine the entire table of vertex residues at a set $J$ of primes subject only to
#eq(42)[$ product_(p in J)p <= X^(C k). $]
Require $F>=ind_(E_0)$ on every configuration in the product space.

*Theorem 6.* Under the independent uniform measure,
#eq(43)[$ L/H (EE F)^(1/k^2) gg_C k . $]
In particular an upper bound of constant order for the normalized root cannot follow from such a pointwise majorant evaluated by its independent residue expectation. Estimate (28) instead uses the sizes of the integer boxes and uniformity in two arbitrary vertex weights.
#pagebreak()
== Proof by changing the residue measure
Keep the independent law through $Z=X^(1/k)$. By (8) the probability of no failure there has $k^2$-th root
#eq(44)[$ H V(Z) exp(O(1/log k)) asymp k H/L . $]
At the larger primes use bands
$ Z^(2^a)<p<=min(P_0,Z^(2^(a+1))), quad a=0,1,dots $
until exhausted. Within one band the sum of the failure probabilities is $O(k^2)$ by Mertens' theorem and each is at most $k^2/Z$. Partition the primes into $B=O(k^2)$ blocks with probability of no failure at least $1/2$ per block. For instance start a new block before the accumulated sum of failure probabilities would exceed $1/2$.

A set $J$ from (42) touches at most $t=min(B,floor(C k^2/2^a))$ blocks in this band. For the event $E_i$ of no failure in block $i$, put
#eq(45)[$ U_i=ind_(E_i)/Prob(E_i)-1, quad
 D_t=sum_(j=0)^t binom(B,j), quad
 P_t=sum_(abs(S)<=t) product_(i in S)U_i. $]
The variables $U_i$ are independent, have mean zero and absolute value at most one. On this band change the probability law by the density
#eq(46)[$ 1+D_t^(-1)(product_(i=1)^B(1+U_i)-P_t). $]
It is nonnegative since $P_t<=D_t$ and the complete product is nonnegative. All terms of the difference contain more than $t$ centered factors. Integration outside any $t$ blocks therefore leaves the original joint law there, also proving normalization.

On the other hand the new probability of no failure in the entire band is at least $1/D_t$. Indeed the complete product in (46) is its original indicator divided by its original probability, while $1-P_t / D_t$ is nonnegative.
#pagebreak()
Make the changes independently across bands. For bounded $a$ use $log D_t <= B log 2$. For larger $a$, the binomial sum bound gives
#eq(47)[$ log D_t ll_C k^2 (1+a)2^(-a) . $]
For $t=0$ this is immediate. Otherwise one may increase $B$ to a fixed constant times $k^2$ and use $D_t<=(e B/t)^t$ for $t<=B/2$. The sum of the losses in (47) is $O_C(k^2)$. Every summand of $F$ retains its expectation exactly, but the probability of $E_0$ is now at least its small-prime contribution from (44) times $exp(-O_C(k^2))$. This gives (43). #endproof

= Why four occurs in the single-entry estimate
We finally show that a certain scalar optimization in Section 6 is sharp. Take $w,D$ from (27). Suppose that
#eq(48)[$ A(n)=sum_(d divides n,d<=D,P^-(d)>w) a_d $]
majorizes the prime indicator at every $w$-rough value $n=u v+s$ satisfying the input restrictions (2), with $P^-(1)=infinity$ and $abs(a_d)<=L^C tau_0(d)^C$ for fixed $C$. Here $tau_0$ counts divisors. Then
#eq(49)[$ sum_(d<=D,P^-(d)>w) a_d/d >= (4-o(1))/(L V(w)). $]
In (30)–(32) this main coefficient is attained asymptotically.

*Proof.* Write $Z=sqrt X$. For every rough $n in (Z,2Z]$, we can choose primes $u,p$ satisfying, with $B=exp(sqrt L)$,
$ B<u<=1.1B, quad 1.25X/n<p<=1.4X/n, quad p equiv s overline(n) "mod" u . $
Indeed sum over the indicated $u$ coprime to $n$. The main term has size $gg Z/(L log B)$ by the prime number theorem. Maximal Bombieri–Vinogradov [2] makes the error negligible uniformly in $n$ at scale $Z$, since $B=Z^(o(1))$. Now $v=(n p-s)/u$ is an admissible vertex and $p>D$, whence $A(n)=A(n p)>=0$. Also $a_1>=1$ by testing a prime entry from Section 4, so $A(n)>=1$ on primes of the smaller interval. Let $lambda(n)=(-1)^(Omega(n))$ denote the Liouville function. It follows that
#eq(50)[$ sum_(Z<n<=2Z,P^-(n)>w) (1-lambda(n))A(n) >= (4-o(1)) Z/L . $]
The factor two from $1-lambda(p)$ matters in this argument.
#pagebreak()
For $D$ as above the length remaining after exposing any divisor in (48) is at least $Z/D=exp(4L^(1/5))$. For $t>=Z/D$ with $t<=Z$, we have uniformly, for any fixed $J>0$,
#eq(51)[$ sum_(t<m<=2t,P^-(m)>w) 1 = t V(w)+O_J(t L^(-J)), $]
$ sum_(t<m<=2t,P^-(m)>w) lambda(m)=O_J(t L^(-J)). $
For the first formula use Bonferroni as in (34), including two. The same absolute truncation error applies to the second since $abs(lambda)<=1$. Every remaining Liouville sum is over an interval of scale at least $exp(2L^(1/5))$ after removing the small divisor. Complete multiplicativity and the classical prime number theorem for Liouville with arbitrary logarithmic savings give the estimate after summing the reciprocal small divisors. That theorem also follows by summing the Möbius prime number theorem over square divisors.

The sum of $abs(a_d)/d$ is at most a fixed power of $L$ by ordinary divisor moments. Expand (48) on the left of (50) and apply (51), taking $J$ large first. The result is
$ Z V(w) sum_(d<=D,P^-(d)>w) a_d/d + o(Z/L), $
giving (49). #endproof

== The open inequality
The two restrictions in Sections 8 and 9 are different. The first concerns a majorant on an independent residue space. The second concerns single-integer divisor sums that must majorize the prime indicator pointwise on every eligible entry. Neither excludes a bound exploiting the other prime entries of a grid. A proof of
#eq(52)[$ limi_(X arrow.r infinity) min_(s=plus.minus 2) R_s(X)<7/5 $]
would give infinitely many twin primes by Theorem 1. The estimates above leave (52) open.

#pagebreak()
= One composite entry
We give a more specific version of the upper comparison. Let $C_s(X)$ count grids with the same input restrictions and distinctness as in (2), in which every entry except the first is prime. The first entry $n=u_1 v_1+s$ must be composite and is given weight
#eq(53)[$ U(u_1,v_1) (sum_(d divides n) lambda_d)^2, $]
using exactly the coefficients in (29).

*Proposition 7.* For either fixed sign,
#eq(54)[$ R_s(X) (1+C_s(X)/N_s(X)) <= 4+o(1). $]
In particular a lower bound $C_s(X)>=(13/7+c) N_s(X)$ for any fixed $c>0$ on an unbounded sequence would prove infinitude, since $4/(1+13/7)=7/5$.

*Proof.* Let $G_0$ be $G$ with the input and product restrictions of (2), and let $U_0$ be $U$ with the same input cutoffs but product range $X/2<u v<=4X$. For a vertex function of two arguments $B$ write
$ calN(B)=sum_(u,v) product_(i,j) B(u_i,v_j) $
with counting measure and repetitions allowed. All vertices may be restricted to integers at most $4X$. For this enlarged product range the covering rectangles in Section 7 use intervals of ratio sixteen, since two vertices on the same side have ratio at most eight. This changes the count by at most a constant to the power $k$ in the covering bound. Thus
#eq(55)[$ calN(U_0) <= X^k (H V(w))^(k^2) exp(o(k^2)). $]
Also $calN(G_0)=(1+o(1))N_s(X)$. Indeed on each covering rectangle the number of assignments with a repeated product is at most $O(k^4 exp(-sqrt L))(C X)^k$, by fixing all but one vertex. The lower bound in (5) absorbs the total over the boxes.

The sum $N_s+C_s$ is at most the count with one weight (53) and $k^2-1$ weights $G_0$, omitting distinctness. We may drop the product restriction on the first entry. The other three corners of any rectangle through it automatically give
$ X/2 < u_1 v_1 = ((u_1 v_2)(u_2 v_1))/(u_2 v_2) <=4X . $
#pagebreak()
Fix the other $2k-2$ vertices. If there is any completion then the free ranges are intervals of ratios at most two at complementary scales. Indeed the column $v_2$ constrains $u_1$ and the row $u_2$ constrains $v_1$. The lower cutoffs in (2) can be absorbed into the vertex weights. The proof of (28) majorizes (53) itself with the same normalized error. Using this comparison, the first entry can therefore be replaced by $U_0$ at cost $(4+o(1))/(L V(w))$, with total additive error
#eq(56)[$ ll C^k L X^k exp(-c L^(1/10))=o(N_s(X)). $]
Here the other vertices already form a complete grid and are counted using the same dyadic covering.

For nonnegative functions $B_(i j)$ on the common finite vertex sets one has
#eq(57)[$ sum_(u,v) product_(i,j) B_(i j)(u_i,v_j)
 <= product_(i,j) calN(B_(i j))^(1/k^2). $]
To see this, sum over the columns first and apply Hölder in the row vector to the $k$ column factors. Each resulting $k$th power introduces $k$ copies of a single column. Expanding it and applying Hölder in these copies to the $k$ row factors gives (57). Hence
#eq(58)[$ N_s+C_s <= (4+o(1))/(L V(w))
 calN(U_0)^(1/k^2)calN(G_0)^(1-1/k^2)+o(N_s). $]
Equations (3) and (55) yield (54). #endproof

Every term counted with (53) is nonnegative. This does not imply that enough completions are composite. The scalar majorant in (49) establishes the cost of one comparison and gives no lower bound for the part supported on composites.

#pagebreak()
= Sensitivity to a sparse change
The upper bound sought in (52) concerns the actual primes. We show that arbitrary logarithmic accuracy for averages of individual entries need not give that upper bound.

*Proposition 8.* For each sufficiently large $X$ and either fixed sign $s$, there exists a set $E_X$ of products of two distinct primes exceeding $X^(2/5)$, contained in $(X,2X]$, such that
#eq(59)[$ abs(E_X) ll_A X L^(-A) quad "for every fixed" A>0 . $]
Adding $E_X$ to the primes creates no new pair at distance two. Yet the normalized grid count for the enlarged set satisfies
#eq(60)[$ R_(s,PP union E_X)(X) >= 1+log(3/2)-o(1) , $]
with $1+log(3/2)>7/5$. The set may depend on $X$.

*Proof.* Let $Q=1.05 X^(1/3)$, $Y=X^(2/3)$. Use the intervals $(Q,1.1Q]$ and $(Y,1.1Y]$. Both the products and the shifted products lie in $(X,2X]$. Take $u$ coprime to $W$ from (13). For now accept any output $n=u v+s$ which is a prime or a product
#eq(61)[$ n=p r, quad X^(2/5)<p<=sqrt X<r, quad p,r in PP . $]
Require also $n equiv -s "mod" 3$. For each $u$ this and the condition modulo $u$ select one reduced class modulo $3u$.

The ordinary density of accepted outputs before the residue conditions is
#eq(62)[$ 1/L (1+integral_(2/5)^(1/2) (dif t)/(t(1-t))+o(1))
 = (1+log(3/2)+o(1))/L . $]
Indeed for each smaller prime $p$ count the larger prime in the corresponding interval by the prime number theorem and sum reciprocally. This holds uniformly for intervals of length comparable to $X$ inside the dyad.
#pagebreak()
Apply maximal Bombieri–Vinogradov and its convolution version to the moduli $3u$. Each prime in (61) exceeds $3u$, and the sole prime in a prime output does as well. If $m$ is the number of permitted $u$, the total number of accepted pairs is consequently
#eq(63)[$ (1+log(3/2)+o(1)) (0.1Y)/(2L)
 sum_(u in calQ,(u,W)=1) u/ph(u) , $]
where $calQ=(Q,1.1Q]$. In particular the sum over $u$ is at least $m$.

Here is a verification of the convolution step, to make explicit the uniformity in the two endpoints and the residue classes. Use the argument of [1, p. 4] with the smaller prime in (61) as one variable and the larger as the other. Both lengths are at least a constant times $X^(2/5)$. For fixed endpoints the average of the maximal discrepancy over classes, summed over the moduli, saves arbitrary logarithms. In fact small conductors use Siegel–Walfisz, and on primitive conductors of size $R>L^B$ the normalized bound from [1, (14)] is at most
#eq(64)[$ ll L^2(1/R+X^(-1/5)+R/sqrt X) . $]
Here $R ll X^(1/3)$. The bound is independent of the class by taking absolute values in character orthogonality. One may also remove endpoint dependence by rounding both to a grid of spacing $X/L^J$. The total rounding error is $O(X L^(1-J)+Q)$ by counting integers in a progression, using uniqueness in (61). Take $J$ sufficiently large and then $B$ sufficiently large for every grid point. This proves (63).

Choose a single unit class of $u$ modulo $W$ attaining at least the average density in (63), measured relative to all columns before removing any residues. For that class all hits require $v$ to avoid one residue at each prime through $z$, and at three to avoid zero as well. Exactly a proportion $(1+o(1))V(z)/2$ of the column interval remains. This follows by counting the allowed classes modulo $W$. Thus the retained density is at least
#eq(65)[$ (1+log(3/2)-o(1)) H_z/L . $]
#pagebreak()
Add just the outputs of type (61) on this restricted rectangle. There are at most $O(X/W)$ of them. Since $log W sim k/log k$ and $k=ceil(l^2)$, this proves (59). The vertex sets satisfy (11), and the proof of Lemma 3 applies to the new predicate. Equation (65) now implies (60).

All added numbers are congruent to $-s$ modulo three. The neighbor $n-s$ equals the composite product $u v$, and $n+s$ is divisible by three. No two added numbers differ by two. This proves the exact assertion about twin pairs. #endproof

The change in the sum of individual entries over the entire range (2), even against arbitrary weights bounded by one, is at most
#eq(66)[$ sum_(n in E_X) tau_0(n-s) ll
 abs(E_X)^(1/2) X^(1/2) L^(3/2) ll_A X L^(-A). $]
The first inequality counts all factor representations and the second follows by Cauchy and the divisor second moment. The lower bound (60) passes the threshold for the proposed upper estimate. The next construction also separates the altered statistic from the genuine upper bound in (5).


== An exceptional set independent of the scale
A variant makes the sensitivity simultaneous in $X$ and the two signs. There is a single set $E$ of semiprimes with
#eq(67)[$ abs(E inter (X,2X]) ll_A X L^(-A), quad
 min_(s=plus.minus 2) R_(s,PP union E)(X) >= 1+log 24-o(1), $]
creating no new pair at distance two.

Indeed use centers $T=1.04^j$ for all sufficiently large integers $j$. At each center and for each sign repeat Proposition 8 with $Q=1.05T^(1/30)$, $Y=T^(29/30)$, smaller prime in $(T^(1/25),sqrt T]$ and larger prime above $sqrt T$. Require the row $u$ to be composite. The fraction of rows lost among units modulo $W$ is $O(H_z/log T)=o(1)$. In (63) the sum is simply restricted to these rows, since the discrepancy bound is absolute. Both semiprime factors exceed $3u$ for large $T$, and (64) applies with $T^(-1/50)$ in place of $X^(-1/5)$. The integral in (62) is now $log 24$.

Take the union of the additions. For each added value $n$, one neighbor is divisible by three and the other has at least three prime factors with multiplicity. Neither neighbor can be another added entry, since the additions have exactly two prime factors, both above three.
#pagebreak()
Every unit class of rows used in the construction contains $gg Q/(z W)$ composite members. Indeed choose a prime $z<p<=2z$ and count multiples of $p$ in that class by the Chinese remainder theorem. This gives the required bound (11) even after excluding prime rows.

Only a bounded number of centers contribute to any one dyad. For $T<=X<1.04T$ the rectangle at $T$ is wholly inside the range (2), since its products lie between $1.05T$ and $1.05(1.1)^2T$. Use the value of $k$ calculated at $X$ in Lemma 3. The ratio of that value to the one at $T$ tends to one, so both the atom condition and the asymptotic for $H$ persist. This proves (67). In particular $1+log 24>4$.

= A criterion allowing exceptional outputs
The sparse perturbation can be removed from the problem. For any set $D_X$ of positive integers write $R_s(X;D_X)$ for the statistic in (3) using only primes outside $D_X$ as outputs. Keep the original twin count $T(X)$.

*Theorem 9.* For either sign and any choice of sets with $abs(D_X)=o(X/L^2)$,
#eq(68)[$ R_s(X;D_X)>=1+2/5(1-tau(X))_+ -o(1). $]
In particular, infinitude follows if there are such sets and an unbounded sequence on which
#eq(69)[$ min_(s=plus.minus 2) R_s(X;D_X) <= 7/5-c $]
with a constant $c>0$ independent of $X$.

*Proof.* For the unconditional lower bound in Section 4, restrict the $u$ before the progression calculation to primes in the row interval. There are $gg Q/L$ such rows and every one is a unit modulo $W$. The same average has $gg X/L^2$ prime entries. Any particular value $p=u v+s$ occurs at most four times since each row prime divides $p-s$ and exceeds $X^(1/3)$. Thus removing $D_X$ loses a vanishing proportion.

After deletion, pigeonhole the row class with its natural weight proportional to the number of row primes in that class. More explicitly the total remaining edge count is at least $(1-o(1))m abs(calY inter ZZ)/L$, with $m$ now the number of row primes. Delete classes with fewer than $m/(W L^2)$ rows. Their total cost is at most $m abs(calY inter ZZ)/L^2$. A retained class attains at least $(1-o(1))/L$ in edge density, and the maximum atom bound in (11) holds. Removing the same forbidden column residues as before proves $R_s(X;D_X)>=1-o(1)$.
#pagebreak()
For the second lower bound, use (22) with the deleted outputs removed only from its left-hand side. More precisely replace $ind_(PP)(n+s)$ there by $ind_(PP)(n+s) ind_(n+s in.not D_X)$. Each deleted output occurs at most once, since $n$ is determined by that output. The loss is at most
#eq(70)[$ ll_alpha L abs(D_X) = o(X/L). $]
This uses the fixed positive lower bound on the prime exponents in (16). All trimming errors remain upper bounds, and the total excess is still positive with a fixed margin at the scale of (22). The proof of (25)–(26) uses only that every surviving edge is prime. It applies verbatim to the remaining set. This proves (68). #endproof

== What the stronger criterion changes
For any fixed $b<7/5$ a last pair would imply some $c_b>0$ such that deleting at most $c_b X/L^2$ outputs cannot reduce either normalized root below $b$ for all sufficiently large $X$. Otherwise take a sequence on which the required fraction decreases to zero and use (68).

In contrast, the additional outputs in (67) belonging to $(X+s,2X+s]$ can all be removed within this budget, since moving either endpoint by two costs at most two integers. Equation (69) thus asks for an upper estimate after allowing exceptions. Another sufficient estimate is the lower bound on $C_s/N_s$ following (54).

= An unweighted completion count
There is a form of the last test involving no divisor weights. Let $N=N_s(X;D_X)$ be the count before normalization using the surviving primes of Theorem 9. Let $M$ count the same grids with the same distinctness conditions, except that the first entry need only have no prime factor through $w$ of (27). This entry may be composite or a deleted prime. Put
#eq(71)[$ B_s(X;D_X)=M/(N L V(w)). $]
The other $k^2-1$ entries must all be surviving primes. The freedom in the first entry is counted over complete choices of the vertices. If one freezes all other numerical entries of a grid, the remaining number is already determined.
#pagebreak()
*Proposition 10.* For every allowed deletion sequence,
#eq(72)[$ 1/4-o(1)<=B_s(X;D_X), quad
 R_s(X;D_X) B_s(X;D_X)<=1+o(1). $]
Thus an unbounded sequence with $B_s(X;D_X)>=5/7+c$ for some fixed $c>0$ would prove infinitude. With no deletions one has the sharper identity
#eq(73)[$ N_s+C_s=M/J+O_A(N_s L^(-A)) $]
for every fixed $A$, where $J$ is as in (29).

*Proof.* For the upper product bound apply (57) with the first entry weighted by $U_0$ and the others by the surviving prime indicators. The repeated-product error remains negligible by (68) and the proof following (55). Thus
#eq(74)[$ M<= (1+o(1))calN(U_0)^(1/k^2) N^(1-1/k^2). $]
Use (55) and divide by $N$ to obtain the second inequality in (72).

For the other direction, let $C'$ count the grids in $M$ whose first entry is not a surviving prime, weighting that entry by (53). We prove that
#eq(75)[$ N+C'=M/J+O_A(N L^(-A)). $]
Each deleted prime at the first position contributes one to $C'$. When there are no deletions $C'=C_s$. Both the adjacent even and odd Bonferroni truncations sandwich the roughness condition. Multiplication by the nonnegative square preserves the inequalities. The centered calculation (33)–(37) holds for either truncation, and for vertex weights of modulus at most one. First use the two inequalities for nonnegative vertex weights. This gives a two-sided estimate. It extends by linearity to complex weights by splitting each into the positive and negative parts of its real and imaginary parts. It follows that (53) can be replaced by $U/J$ under separated vertex weights with error $O(X exp(-c L^(1/10)))$. We explain why the exact product and distinctness conditions are admissible for this replacement.

Fix the other vertices as in Section 10. The primality and deletion conditions away from the first entry are separated. The remaining mask for $v_1$, given $u_1$, is an interval with $O(k^4)$ possible exceptions. For instance a coincidence $u_1 v_j=u_i v_1$ specifies just one value. A coincidence independent of $v_1$ can discard the entire interval.
#pagebreak()
On a cyclic group of order $m=ceil(10X)$ expand this mask in $v_1$, using normalized Fourier coefficients $a_j(u_1)$ and representatives $abs(j)<=m/2$, taking each residue once. The geometric sum formula and the bound on the number of exceptions give
#eq(76)[$ sum_j sup_(u_1) abs(a_j(u_1)) ll log m + k^4 . $]
Indeed each nonzero coefficient of an interval has modulus at most $1/(2abs(j))$, and each point removed costs $1/m$. This separates the last mask. Summing the comparison error with (76) over all fixed vertices as in (56) proves (75) to every stated logarithmic precision, since $k^2 log L=o(L^(1/10))$.

The bounds (32) and (49) applied to the square (30) give $J=(1/4+o(1))L V(w)$. Now (75) and $C'>=0$ yield the first assertion in (72). #endproof

The gap between $1/4$ and $5/7$ in this last comparison is an arithmetic question about a single relaxed position. The estimates here do not establish the required lower bound for its count.

#v(.25em)
#heading(numbering:none)[References]
#set text(size:10.7pt)
\[1\] Twin Prime Project. #href("https://github.com/cosmosgeek0/Twin-Prime/blob/465fa8e4b2e0a50864f3b9c27b51b93a32d99c58/43-rank-and-multipliers.pdf","Prime factors and persistent excess at shift two"). Working paper 43, Sections 3 and 6–8 (2026).

\[2\] T. Tao. #href("https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/","The large sieve and the Bombieri–Vinogradov theorem"). 254A, Notes 3 (2015).

\[3\] J. D. Lichtman. #href("https://arxiv.org/pdf/2109.02851","A modification of the linear sieve, and the count of twin primes"). Theorem 2.2 (Bombieri–Friedlander–Iwaniec), (3.1) and (4.9).

\[4\] K. Ford. #href("https://ford126.web.illinois.edu/sieve2023.pdf","Sieve methods"). Lecture notes (2023), Section 3 and Theorem 3.6.

#v(.4em)
#text(fill:rgb("#496075"),size:9.7pt)[This research draft was prepared with OpenAI Codex. It has not received independent peer review.]
