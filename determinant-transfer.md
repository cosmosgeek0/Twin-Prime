# Two composite factors and the determinant at shift two

This is a continuation of [(D1)–(D3)](README.md#the-four-weights-a-last-twin-pair-would-force). We use the notation and the numbered steps of that argument. This working draft was prepared with OpenAI Codex and has not been independently peer reviewed.

We derive a stronger consequence of the existence of a last twin pair. If there is a last twin pair, (D1) still holds on at least $cL^2$ separated pairs of short dyads when **both underlying long indicators are products of at least two prime slots**. Moreover one can replace the two residuals by weights with a power saving against every additive frequency. The final implication, (D8), involves four evaluations of a single weight at nonzero differences. The missing estimate is an upper bound incompatible with that implication.

## Signed removal of the exceptional products

Take a small fixed $0<h<1/100$. In step 1 of the linked argument use a smooth cutoff between zero and one, flat at one through $1/2-2h$ and zero from $1/2-h$ onward. Equation (D3) still holds. The divisor ranges now fit below Bombieri–Vinogradov with a power margin $h$, and the CRT rounding cost is $O(X^{1-2h})$.

Use $P$ for the prime indicator and $[A,B]$ for the sum of $A(u)B(u-2)$ with both arguments in $(X,2X]$. Here $C=F-P$ for the divisor sum $F$ formed with the new cutoff. Let $E$ agree with $C$ on the following inputs and vanish elsewhere:

```math
u=ap,\quad p>\sqrt{2X}\ \text{prime},\quad a>X^{1/2-2h},\quad a\ \text{squarefree},\quad P^-(a)>X^{1/7}.
```

Here $P^-$ is the least prime factor. Since $a<\sqrt{2X}$, every proper divisor of $a$ lies in the flat part for large $X$. Hence $E(ap)=\mu(a)(f(\log a/L)-1)$ and $|E|\le1$. The reciprocal sum of eligible $a$ is $O(h)+o(1)$ with an absolute implied constant. Indeed there are at most three factors. Fix all but one and sum reciprocally over the remaining prime, whose logarithm divided by $L$ lies in an interval of width $2h+O(1/L)$ above $1/7$. The other reciprocal sums are bounded.

Consequently $\sum |E|\ll(h+o(1))X/L$. Sieving $p$ and $ap\pm2$ through $X^{1/20}$ gives

```math
[|E|,P]+[P,|E|]+[|E|,|E|]\ll (h+o(1))X/L^2.
```

To make this useful we need the signed estimates $[E,F],[F,E]\ll_{A,h}XL^{-A}$ for every fixed $A$. Here are details. Use dyads $a\sim M,p\sim N$ and expand $F$ over odd $d\le X^{1/2-h}$ coprime to $a$. Subdivide the two variable ranges at relative mesh $L^{-J}$ to impose the product boundary. Counting the progression on $p$ trivially in each affected slice costs in total $O(XL^{1-J}+X^{1-h}L^{O(1)})$, allowing an additional logarithm for the dyads. Take $J$ large first.

Expand the congruence $ap\equiv\pm2\bmod d$ by additive characters and group by reduced denominator $r\mid d$. Step 4 above bounds the part $r>L^B$ with any required logarithmic saving, since $M\gg X^{1/2-2h}$, $N\gg\sqrt X$ and $r^2/X\le X^{-2h}$. In the range $r\le L^B$ use Siegel–Walfisz on $p$. Replacing each reduced exponential sum by its average over units times the prime count gives factor $\mu(r)/\varphi(r)$ per primitive frequency. The errors are negligible after summing, since $B,J$ are fixed and the moduli $d$ carry weight $1/d$.

The resulting coefficient for $d$ is $d^{-1}\sum_{r\mid d,\,r\le L^B}\mu(r)c_r(2)/\varphi(r)$, where $c_r$ is the Ramanujan sum. Extending to all $r\mid d$ costs $O(L\sum_{r>L^B}1/(r\varphi(r)))$ in total since $d$ is odd. The extended factor is $1/\varphi(d)$ for squarefree $d$. The Möbius sum in (D3) now applies, since excluding the at most three primes dividing $a$ costs $O(LX^{-1/7})$. This proves the signed estimates.

Thus $C'=C-E$ has mean sum $(-1+O(h)+o(1))X/L$, and

```math
[C',C']=[P,P]+O((h+o(1))X/L^2).
```

Choose $h$ small before choosing the small-factor cutoff $\eta$ in step 2. In removing tiny factors from $C'$ the terms with $E$ on the other side obey the same bound as before. To see this, majorize $|E|$ by the indicator of no factor through $X^{1/7}$. In the Fourier majorant in step 2 a missing transform can be replaced by a constant, since the rough input avoids all primes up to the auxiliary cutoff. The constants for this truncation may depend on the now fixed $h$.

After the strip exclusions, a largest factor below the midpoint cannot form the long side alone. If the largest is above the midpoint, its cofactor $a$ must exceed $X^{1/2-2h}$ for $C'$ to be nonzero. It now contains a prime at most $X^{1/7}$. Move the least such factor to the long side. The remaining short exponent exceeds $1/2-2h-1/7>1/3$. The extra strip at $1/7$ is discarded by the same prime summation as in step 2. In every case the long side has at least two prime factors, all exceeding $X^\eta$. Include the vanishing strip between $\sqrt X$ and $\sqrt{2X}$ in the midpoint exclusion. All decisions can be frozen on the fixed boxes. Since $h$ and then the partition error can be taken sufficiently small, the positive lower bound in step 5 still forces (D1).

## Removing the frequencies near rational points on both sides

Fix the prime-product boxes and constants from the preceding argument. Let $0<\sigma<\min(\eta,\delta)/1000$, $R=X^\sigma$, $T=R^2$. If a last twin pair exists, then on at least $cL^2$ separated short dyad pairs the following strengthening of (D1) holds, allowing a change in $c$. Both long weights $g$ on their respective scales $V$ can be chosen with

```math
|g(v)|\ll L^{O(1)}\tau(v),\quad \sum_v|g(v)|^2\ll V/L,\qquad \sup_{\theta,I}\left|\sum_{v\in I}g(v)e(\theta v)\right|\ll V X^{-\sigma/3}. \qquad\text{(D4)}
```

Here $\tau$ counts divisors, $e(t)=\exp(2\pi it)$, and the supremum uses every real $\theta$ and all subintervals of the dyad. The weights also satisfy (D2). The pointwise bound in (D4) replaces the bound one in (D1). The short weights stay unchanged.

### Projection

Write $\beta$ for the indicator of one long prime product restricted to its cell in $(V,2V]$. Use real smooth cutoffs $\psi$ supported on $(1/2,3)$ and equal to one on a neighborhood of $[1,2]$, and $W$ even, supported in $(-1,1)$ and equal to one on $[-1/2,1/2]$. Define

```math
D_{r,a}(t)=\sum_v \frac{\beta(v)}{v}e(-av/r)v^{-it},\qquad G(x)=\psi(x/V)\sum_{r\le R}\sum_{a\bmod r}^{*}e(ax/r)\int W(t/T)D_{r,a}(t)x^{it}\frac{dt}{2\pi}.
```

Include the fraction zero at denominator one. Here $e(t)=\exp(2\pi i t)$ and $e_r(u)=e(u/r)$. Use $g=1_{\rm odd}(\beta-G)$ on the cell, extended by zero. This model follows [Pouly, Section 9](https://hexagonmath.org/pdf/2612.09287v1#page=22). We give the estimates needed here directly, with the smaller power determined by the prime slots.

We use the hybrid large sieve in two forms. For a sequence $u$ at scale $V$ with $R^2 T\le V$, the sum of the integrals over $|t|\le T$ of

```math
\left|\sum_v u(v)v^{it}\xi(v)\right|^2
```

over reduced additive characters of denominator through $R$, or over primitive multiplicative characters through $R$, is $O(V\sum_v |u(v)|^2)$. Indeed localize $\log v$ with a moving interval of length $1/(3T)$. Its Fourier transform has magnitude $\gg 1/T$ on this band. By Plancherel it suffices to integrate the ordinary large sieve bound on this interval and multiply by $O(T^2)$. The cost there is $O(V/T+R^2)$, and each term is included for length $1/(3T)$. The same proof works after translating the band. We use the classical additive and multiplicative [large sieve inequalities](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/).

In the additive version apply the bound to $\beta(v)/v$ and then use the dual inequality for synthesis. Since $\sum\beta(v)\ll V/L$ by roughness, $\sum_x|G(x)|^2\ll V/L$ over integers. This proves the second assertion of (D4).

For the first assertion, $v$ on the support of $\beta$ is coprime to every $r\le R$. Expand $e(-av/r)$ in characters on the units modulo $r$. For a character induced from conductor $j\mid r$, put $k=r/j$. Its Gauss sum at a unit has magnitude at most $\sqrt j$. At $x$ the corresponding sum is bounded by $\sqrt j\sum_{\ell\mid(k,x)}\ell$. Both follow by inserting Möbius inversion for coprimality to $k$ and using the primitive Gauss sum. Thus, after division by $\varphi(jk)$, the cost at each character is at most

```math
O\left(\frac{L}{k}\sum_{\ell\mid(k,x)}\ell\right).
```

The sum over $k\le R$ of these bounds costs $O(L^2\tau(x))$. The remaining estimate is

```math
\sum_{j\le R}\sum_{\chi\bmod j}^{*}\int_{-T}^T\left|\sum_v\frac{\beta(v)}v\chi(v)v^{it}\right|dt\ll L^{O(1)}.
```

Split the prime product into two nonempty groups in dyadic intervals. Their lengths each exceed $X^\eta/2$ and their coefficients have modulus at most one by disjointness of prime slots. Separate the product interval by Perron inversion at half-integer boundaries with height $X^4$ and real part $1/L$. This costs $O(L)$ in coefficient norm. The pointwise truncation error is $O(X^{-3})$, harmless after summing over the parameters. Cauchy and the translated multiplicative hybrid bound give $O(1)$ on each pair of dyads before the Perron and dyadic losses. This proves the first part of (D4).

### Additive uniformity

For $\widehat \beta(\theta)=\sum_v\beta(v)e(-v\theta)$, first bound the minor arcs. If no reduced $a/r$ with $r\le R$ lies within $2R/V$ of $\theta$ on the circle, Dirichlet approximation gives $R<j\le V/R$ and a reduced fraction with error at most $1/j^2$. For two groups of lengths $U_1,U_2$ with $U_1 U_2\asymp V$, Cauchy gives the bound below for each pair of dyads. Use the larger bound over the logarithmically many pairs, absorbing that count in the logarithmic loss.

```math
|\widehat\beta(\theta)|\ll V L^{O(1)}\left(U_1^{-1}+U_2^{-1}+j^{-1}+j/V\right)^{1/2}
```

Indeed, Cauchy in one variable reduces the off-diagonal contribution to a sum of $\min(U_1,\|h\theta\|^{-1})$ over differences $0<|h|\le 2U_2$. Blocks of length $\lfloor j/2\rfloor$ contain frequencies separated by at least $1/(2j)$. Product restrictions leave intervals in the geometric sum. This estimate holds on all partial intervals of the product as well.

For the Fourier transform of $G$ put $K_T(u)=\int W(t/T)e^{itu}\,dt/(2\pi)$. Poisson summation gives one term for each $a/r$ and each integer lift $\xi$ of $\theta-a/r$. The term is

```math
\sum_v\beta(v)e(-\theta v)E_v(\xi),\quad E_v(\xi)=\int_0^\infty\psi(x/V)K_T(\log(x/v))e(-\xi(x-v))\,dx/v.
```

For every fixed $J$ the bound is $E_v(\xi)\ll_J (1+V|\xi|/T)^{-J}$ by integration by parts. Since $R^5=o(V)$, at most one lift, with $|\xi|\le R^3/V$, matters up to an arbitrary power saving in $R$. On $|\xi|\le 2R/V$ one has $E_v(\xi)=1+O(1/R)$ by the first absolute moment of the kernel and $\int K_T=1$. Elsewhere use the minor-arc bound above and partial summation. In fact $|E_v|+|v\partial_v E_v|\ll1$ uniformly. Substitute $x=v\exp(u/T)$, then integrate the differentiated phase by parts using $T(1-\exp(-u/T))\partial_u$ on that phase. Rapid decay bounds all terms.

This proves $\|\widehat\beta-\widehat G\|_\infty\ll V L^{O(1)}R^{-1/2}$. Cutting to an interval costs at most a logarithm by Fourier inversion, and odd restriction costs at most one. This gives (D4).

### The progression and Mellin bounds survive

For $|t|\le R^{10}$, test $G$ on an interval $I$ against $e(bx/j)x^{it}$, with $b/j$ reduced and $j\le L^H$. In the expansion of $G$ all fractions except $a/r=-b/j$ have distance at least $1/(rj)$ from resonance. Geometric summation and partial summation bound their combined contribution by $O(R^2 T R L^H(1+R^{10}))$. For the resonant term replace the integer sum by an integral, at cost $O(T(1+R^{10}))$ by total variation. The answer, including the preceding errors, is

```math
W(-t/T)\sum_{v\in I}\beta(v)e(bv/j)v^{it}+O(V/R).
```

Indeed in the integral for each $v$ put $x=v\exp(u/T)$. The kernel becomes the inverse Fourier transform of $W$, and the remaining oscillation is $\exp(itu/T)$. Outside distance $V/R$ of the endpoints the tails lost to the interval are negligible by rapid decay. The change from the smooth density to its value at $v$ costs $O(1/T)$ per term, and the boundary slots cost $O(V/R)$.

When $|t|\le T/2$ the two terms cancel upon subtracting $G$ from $\beta$. When $T/2<|t|\le XL^H$, the sum on $\beta$ alone saves arbitrary logarithms by step 3 above, integrating its main density by parts. For the remaining range $|t|>R^{10}$ up to $XL^H$, the second derivative estimate bounds the sum on $G$, including the additive twist, by

```math
O\left(R^2 T \left(\sqrt{|t|}+V/\sqrt{|t|}\right)\right).
```

Indeed each Mellin summand has frequency $t+s$ with $|s|\le T$. Both terms save a fixed power since $V\gg X^{1/2+\delta}$. Additive orthogonality for the progression and the parity restriction now give (D2).

### Transfer on the determinant

Write $S(U,G)$ for the sum in (D1) with the same short weights and the two indicated long weights, the second cut to its prescribed interval. Suppose $U$ has odd support and satisfies (D2), $\|U\|_\infty\le X^{o(1)}$ and $\sum|U(n)|^2\ll NL^{O(1)}$. We show

```math
S(U,G)\ll_A XL^{-A}\qquad\text{for every fixed }A. \qquad\text{(D5)}
```

We allow either sign of the shift. Since $m,q,n$ are odd, $y$ is automatically odd. In $G$ take $V=Y$. We may keep $(m,q)=1$ throughout the initial expansion.

Before expanding the condition $q\mid mn-2$, change $y^{it}\psi(y/Y)$ to $(mn/q)^{it}\psi(mn/(qY))$ on solutions. The total cost is $O(X^{o(1)} R^2 T(1+T))$, since the count of solutions is $O(X)$ by fixing $m,q$. The sharp cell endpoints in $y$ may be placed at half-integers and smoothed over width $1/8$. This gives the same indicator at $y$ and $y+2/q$ for large $X$. Mellin inversion of the smooth cutoff costs $O(L)$ in transform norm, with negligible tail beyond $X$ by repeated integration by parts since $Y\ll X^{1-\eta}$ even in the second splitting below. Write $\tau=t+u$ for the resulting frequency, where $u$ is the new variable and $D_{r,a}$ still uses $t$.

For $r\le R$ both short variables are units modulo $r$. Set $h=am\bar q\bmod r$. The additive factor becomes $e_r(hn-2h\bar m)$, and we use

```math
\mathbf1_{n\equiv2\bar m\bmod q}=q^{-1}\sum_{s\mid q}\sum_{j\bmod s}^{*}e_s(jn-2j\bar m).
```

For fixed $r,h,t,u$, the coefficient of the sum on $n$ at frequency $j/s+h/r$ is

```math
C_{s,j}=\sum_{s\mid q}\frac{\gamma(q)}{q^{1+i\tau}}\sum_{(m,q)=1}\alpha(m)m^{i\tau} e_s(-2j\bar m)e_r(-2h\bar m)D_{r,hq\bar m}(t).
```

All weights on the inner sum except $e_s(-2j\bar m)$ are independent of $j$ and bounded. Orthogonality in $j$ and the triangle inequality over $q$ give $\sum_j^*|C_{s,j}|^2\ll M(M+s)/s^2$. Here $\sum_{q\sim Q,\ s\mid q}1/q\ll1/s$. Thus each dyadic range $s\sim Z$ with $s>1$ costs

```math
\ll L^{O(1)}\sqrt{\frac{M(M+Z)}Z N(N+Z^2)}.
```

This is step 4 with a common additive frequency translation. As $Z\gg X^\eta$ and $Z\ll Q$, it absorbs the $O(R^2 T L)$ cost of the remaining integrations and sums.

### The zero mode

When $s=1$ we may drop $(m,q)=1$ at cost $O(X^{1-\eta+o(1)}R^2 T)$ by the common-prime bound of step 5. For fixed $r$ put $F_h=\sum_n U(n)n^{i\tau}e_r(hn)$ and $D_a=D_{r,a}(t)$. Substituting $h=km\bmod r$ gives

```math
\sum_{k\bmod r}^{*}e_r(-2k)\left(\sum_m\alpha(m)m^{i\tau}F_{km}\right)\left(\sum_q\gamma(q)q^{-1-i\tau}D_{kq}\right). \qquad\text{(D6)}
```

Use the unitary multiplicative Fourier transform of the two vectors on the units. The short factors after normalization are

```math
A_\chi=M^{-1}\sum_m\alpha(m)m^{i\tau}\chi(m),\qquad \Gamma_\chi=\sum_q\gamma(q)q^{-1-i\tau}\chi(q).
```

Both have Euclidean norm $O(1)$ over characters by orthogonality, since $r\ll M,Q$. The matrix entries after expansion are $\varphi(r)^{-1}\sum_k^* e_r(-2k)(\chi\chi')(k)$. Their absolute values are at most $\sqrt{2r}/\varphi(r)$. Indeed the unnormalized Gauss sum has the same modulus at all additive frequencies of gcd $(2,r)$ with $r$. There are at least $\varphi(r)/2$ such frequencies, and the total squared mass is $r\varphi(r)$ by Parseval. Cauchy in the two character indices bounds (D6) by

```math
\ll M\frac{\sqrt{2r}}{\varphi(r)}\|F\|_2\|D\|_2.
```

For $r>L^B$, sum and integrate by Cauchy. The hybrid additive bounds on the integrated squared norms, summed over $r$, are $O(N^2 L^{O(1)})$ and $O(1)$, respectively, uniformly in $u$. Thus this part costs $O(XL^{O(1)-B/3})$ including the outer cutoff. Choose $B$ sufficiently large.

For $r\le L^B$, (D2) gives $|F_h|\ll_J rNL^{-J}$ while $|D_a|\ll1$. In (D6) group $m,q$ into their classes modulo $r$ before estimating the integral. Each normalized short sum on a class has bounded $L^2(dt)$ norm by the Dirichlet polynomial mean-value theorem, since $T\ll M,Q$. Cauchy in $t$ removes the length of the band. The remaining losses are fixed logarithmic powers, absorbed by choosing $J$ last. This proves (D5).

### Put the two replacements together

For each side write $B=\Lambda_w\rho_i$ for the old model, $G_o=1_{\rm odd} G$ for the new one, $b=\beta-B$ and $g=\beta-G_o$. All functions are restricted to their original cells. Use primes on the symbols for the other side. The exact comparison is

```math
S(b,b')-S(g,g')=S(b,G'_o-B')+S(G_o-B,g').
```

Estimate (D5) treats the two new model terms. The old model terms follow from step 4 with the following detail for the enlarged pointwise bound. The squared mass of either residual on all determinant solutions is $O(XL^{O(1)})$. Indeed it is bounded by a logarithmic power times

```math
\sum_{m,n}\tau(n)^2\tau(mn-2)\ll X L^{O(1)}
```

by Cauchy and the ordinary divisor moments, using $\sum_{m,n}\tau(mn-2)^2\le\sum_{u\le 10X}\tau(u)\tau(u-2)^2$. The same argument works at the other orientation.

Truncate the presieve at adjacent orders near $K=\lceil(\log L)^2\rceil$. The first omitted symmetric sum on $y$ has squared sum over solutions at most a constant times

```math
X\sum_{j=K}^{2K}\frac{(3\sum_{p\le w}1/p)^j}{j!}+MQX^{o(1)}.
```

For each pair of subsets take their union. Each prime in the union has three membership choices, and the divisor condition selects one residue of the progression parameter. The bound saves every logarithmic power, even after the normalizing factors. On a boundary of relative width $L^{-J}$ the squared absolute truncated sum costs $O(XL^{-J}\prod_{p\le w}(1+3/p)+MQX^{o(1)})$ by the same union count. Cauchy against the residual therefore justifies both truncation and the boundary cuts. The large sieve in step 4 requires only the squared norm and (D2).

The difference is consequently $O_A(XL^{-A})$ for every fixed $A$ per cell. Select the many cells using the original bounded residuals first, and transfer them individually. This proves the claimed correlation with (D2) and (D4), without a pointwise prime majorant for the projected residuals.

The argument eliminates the projections from the joint sum. It does not eliminate the product of the two remaining errors. An estimate ruling out these simultaneous correlations on an unbounded sequence of scales would contradict a last twin pair.

## A consequence involving just one long weight

The same proof also works with **both short weights supported on single primes**. This changes the ranges of the short variables. In fact every nonzero semiprime term of $C'$ has already been removed, apart from the midpoint strip and squares. For $u=ap$ with $p>\sqrt{2X}$ and $a$ prime, the flat part gives zero when $a\le X^{1/2-2h}$. Otherwise the term belongs to $E$. The case of two factors both at most $\sqrt{2X}$ lies in the discarded midpoint strip.

For every retained list choose its least prime as short factor. At least two prime slots remain. Discard a thin strip at exponent $1/3$ as above. The scales now satisfy, for a possibly smaller $\delta>0$,

```math
X^\eta/2\le M,Q\le X^{1/3-\delta},\qquad |\log(M/Q)|\ge\kappa L.
```

The short scales have a weaker lower bound and a stronger upper bound. All mixed estimates still save a power outside their small denominators since $1/M,1/Q\le 2X^{-\eta}$, and $\sigma$ was chosen after $\eta,\delta$. The model calculation and the original per-cell upper sieve apply without further change. Thus there are again at least $cL^2$ such scale pairs satisfying the lower bound in (D1) with the new weights in (D4). The two choices of splitting need not give the same pairs.

### A single signed sum

Interchange the sides if necessary to arrange $M<Q$, writing $mn-qy=s$ with $s=\pm2$. Denote the two projected long residuals by $b,d$. For every odd $m\sim M$ and unit class $a$ modulo $m$, form the matrix

```math
B_{m,a}(q,y)=b((qy+s)/m),\quad q\sim Q,\ q\equiv a\bmod m,\quad y\sim Y,\ y\equiv-s\bar a\bmod m.
```

The row and column indices range over **all integers** in the stated progressions. Extend $b$ by zero off its interval. A last pair forces

```math
\mathcal T=\sum_{\substack{m\sim M\\m\ {\rm odd}}}\sum_a^*\operatorname{tr}((B_{m,a} B_{m,a}^*)^2)\gg N^2/L^9. \qquad\text{(D7)}
```

Indeed, to bound $S=S(b,d)$ first keep only prime $m$ from the actual short weight. On each matrix the sum is bounded by the operator norm times the product of the Euclidean norms of the restricted $\gamma$ and $d$ vectors. The squared norm of the first vector is $O(Q/(ML))$ by Brun–Titchmarsh, using $Q/M\ge X^\kappa$. The squared norms of the second vectors sum over $a$ to $O(Y/L)$ for each $m$ by (D4). Thus the squared products of vector norms sum to $O(X/L^3)$. There are $O(M^2/L)$ matrices in this restricted family. Two Cauchy inequalities give

```math
|S|^4\ll (X/L^3)^2 (M^2/L)\mathcal T.
```

Here we used that the fourth power of the operator norm is bounded by the trace in (D7), which is nonnegative, so the outer sum can be enlarged. Apply the lower bound in (D1) and $MN\asymp X$.

Expanding the trace, write $q'=q+jm$, $y'=y+km$ and $n=(qy+s)/m$. The four entries use the arguments

```math
n,\quad n+jy,\quad n+kq,\quad n+jy+kq+jkm.
```

The product of the first and fourth arguments minus the product of the second and third is exactly $sjk$. Terms with $jk=0$ cost $O(X^{1+o(1)}(Q/M+Y/M))$. Indeed each $m$ has at most $O(QY/m)$ choices of $(q,y)$, and the pointwise bound in (D4) is $X^{o(1)}$. Dividing by $N^2$ gives $O(X^{o(1)}(M/Y+M/Q))$, a power saving. Thus (D7) persists for the signed sum with $jk\ne0$.

This removes three weights and the zero displacements from the estimate one needs to contradict. It leaves four evaluations of the **same** function $b$ across different moduli. The sum over nonzero displacements has no established upper bound here that contradicts (D7).

### Both differences can be small

The same forced correlation localizes further. Write $\mathcal C(j,k)$ for the sum of the products of the four entries just displayed, over the indices in (D7) with $q+jm\sim Q$ and $y+km\sim Y$. The residual is real. There is a fixed $B>0$ such that for any positive integers $A_1,A_2,J,K$ satisfying

```math
J,K\ge L^B,\qquad A_1J\le Q/M,\qquad A_2K\le Y/M,
```

the very same cell satisfies

```math
\sum_{0<|i|<J}\sum_{0<|l|<K}(1-|i|/J)(1-|l|/K)\,\mathcal C(A_1i,A_2l)\gg XJK/L^9. \qquad\text{(D8)}
```

To prove this, for fixed $m,a$ number the rows and columns by their progression parameters. Split these numbers into residue classes modulo $A_1$ and $A_2$, then split each class into blocks of $J$ and $K$ consecutive members respectively, clipping at the ends. For the prime values of $m$ there are $O(X/(JKL))$ submatrices in total. The sum of the squared products of the two restricted vector norms remains unchanged since the row and column blocks form a Cartesian partition. Thus the argument of (D7) gives a sum of traces at least a constant times $XJK/L^9$. Enlarge to odd $m$ again and average the two origins uniformly and independently. The probabilities of membership in the same block are exactly the two triangular weights, including weight one for a zero difference.

For these shorter blocks a divisor-moment bound controls the diagonal. The fourth powers of the entries over all matrices sum to $O(X L^{C})$ for a fixed $C$, by (D4) and the same divisor-moment estimate used for the sieve tail, now with $\tau(n)^4$ in place of $\tau(n)^2$. The zero differences therefore cost $O((J+K)XL^C)$ by Cauchy within each row or column. Taking $B>C+10$ proves (D8).

In particular, one can take $A_1=A_2=1$ and $J=K=\lceil L^B\rceil$. In the forced cells some nonzero pair of these small differences gives $\mathcal C(i,l)\gg X/L^9$. The four long arguments then have determinant of size at most $2\lceil L^B\rceil^2$. The restrictions on their differences and the common origin still have to be retained. A bound for independent arguments of comparable size without these restrictions does not give the required signed estimate.
