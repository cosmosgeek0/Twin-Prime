# A set without pairs two apart can pass growing-modulus tests

Supplement to [the prime-tuple model](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/prime-tuple-model.tex#L39-L204) · 11 December 2026

The public model treats every **fixed** tuple in every **fixed** progression. Two archived constructions address different uniformity questions. The first uses one sequence for all shifts and cutoffs. The second counts tuples on a dyadic interval and takes a sum of maximal errors over larger moduli. Both allow composites. They test what can be inferred from distribution data alone.

## 1. One sequence for every other gap

Write $L=\log X$, $U=\log L$, $Q=\lfloor X^{1-1/U}\rfloor$. For a nonempty finite set of shifts $H$, let $\nu_p(H)$ count the distinct residues modulo $p$ and put

$$
\mathfrak S(H)=\prod_p\frac{1-\nu_p(H)/p}{(1-1/p)^{|H|}},
\qquad S(h)=\mathfrak S(\{0,h\}).
$$

There is one deterministic sequence $b(n)\in\{0,\log n\}$, $n\ge2$, with $b(n)b(n+2)=0$ everywhere. For every fixed $A>0$ and all sufficiently large integers $X$ it satisfies

$$
\sum_{q\le Q}\max_{(a,q)=1}\sup_{0\le y\le X}
\left|\sum_{\substack{2\le n\le y\\ n\equiv a\pmod q}} b(n)-\frac y{\varphi(q)}\right|
\ll_A X L^{-A},
$$

$$
\sum_{2\le n\le X-h}b(n)b(n+h)=(X-h)S(h)+O_A(XL^{-A})
\quad(1\le h<X,\ h\ne2).
$$

The second bound is uniform in integer $h$ with **additive** error on the $X$ scale. The mass is $X+O_A(XL^{-A})$ and the sum of squares is $X\log X-X+O_A(XL^{-A})$.

### Construction

In each sufficiently large dyadic block $(Y,2Y]$, $Y=2^j$, put

$$
z_Y=\exp((\log\log Y)^2),\quad V(z)=\prod_{p\le z}(1-1/p),\quad
r_z(n)=\mathbf{1}_{\{p\nmid n\ \mathrm{for\ all\ primes}\ p\le z\}}.
$$

Set $p_n=1/(V(z_Y)\log n)$ except at the last two positions, where it is zero. By Mertens' product theorem, $p_n\le1/4$ if the starting block is large enough. Recursively set $q_n=0$ at the last two positions and $q_n=p_n/(1-q_{n+2})$ elsewhere, going backwards. Induction gives $0\le q_n\le1/2$. Use independent bits $B_n$ of means $q_n$ and put

$$
b(n)=(\log n)r_{z_Y}(n)B_n(1-B_{n+2}).
$$

Use zero bits and weights before the starting block. The last two weights in every block vanish. Two positions at distance two require contradictory values of the shared bit. Any other two distinct positions use disjoint bits. Hence the mean $m(n)$ equals $r_{z_Y}(n)/V(z_Y)$ on the interior and zero at omitted positions. Pair expectations for $h\ne2$ are exactly $m(n)m(n+h)$, even across blocks.

### Uniform estimates for the means

Discard starts $n\le\sqrt X$ and the $O(L)$ block ends of either argument. Since $m\ll U^2$, the progression cost including the discarded main terms is
$O(U^2(\sqrt X L+QL))$, using $\sum_{q\le Q}1/\varphi(q)\ll L$.
For pairs the cost is $O((\sqrt X+L)(U^4+L))$, using $S(h)\ll L$ by Mertens. These bounds save every fixed log power. Cut the rest at both sets of block boundaries into $O(L)$ segments. On them $z_*\le z_Y\le e^{U^2}$ with $z_*=\exp((U-\log 3)^2)$ for large $X$.

Take $D=X^{1/(2U)}$ and the largest even $j$ with $\exp(jU^2)\le D$. The Bonferroni sums of orders $j-1,j$ enclose the indicator of avoiding the forbidden residue classes. At each prime there are at most two forbidden residues. Their density sum is $G\ll\log U$, so the difference of the two density sums is at most

$$
\epsilon=G^j/j!\le(eG/j)^j\le e^{-c L/U^2},
\qquad j\sim L/(2U^3).
$$

All retained products of primes are at most $D$. By the Chinese remainder theorem, counting on an incomplete segment costs at most one rounding error per residue. The total per segment before normalization is $O(D)$ for one form and $O(\sum_{d\le D}2^{\omega(d)})=O(D\log D)$ for two, by the divisor bound $2^{\omega(d)}\le\tau(d)$.

For a reduced class modulo $q$ the primes dividing $q$ are already avoided. On a segment of length $s$ the normalized local main term is

$$
\frac{s}{q}\prod_{\substack{p\mid q\\p\le z_Y}}(1-1/p)^{-1}
=\frac s{\varphi(q)}\prod_{\substack{p\mid q\\p>z_Y}}(1-1/p).
$$

The omitted reciprocal sum is at most $L/(z_*\log z_*)$. Summing the errors, uniformly in class and prefix, costs
$O(U^2(LQD+XL\epsilon)+XL^2/(z_*\log z_*))$.
Here $QD\le X^{1-1/(2U)}$. Real prefix endpoints add at most $O(L)$ in total.

For pairs, primes between the smaller and larger cutoff remove one residue and cancel against one normalizer. Up to the smaller cutoff $z$ the product is exactly $S(h)$ truncated at $z$. Odd $h$ gives zero. For even $h$ the tail at primes not dividing $h$ costs $O(1/z)$ relatively, from the factors $1-1/(p-1)^2$. Those dividing $h$ cost $O(L/(z\log z))$ relatively. Thus the uniform absolute error in the product is $O(L^2/z_*)$. The total error on the retained segments is

$$
O\big(U^4(X\epsilon+LD\log D)+XL^2/z_*\big).
$$

Both totals are $O_A(X L^{-A})$ for every fixed $A$.

### Simultaneous realization

Use [McDiarmid's bounded differences inequality](https://www.cambridge.org/core/books/abs/surveys-in-combinatorics-1989/on-the-method-of-bounded-differences/AABA597B562BDA7D89C6077E302694FB). A sum with bit sensitivities $c_i$ deviates from its mean by at least $t$ with probability at most $2\exp(-2t^2/\sum c_i^2)$. Each progression prefix uses $O(X/q+1)$ bits with sensitivity at most $2L$. At threshold $L^2\sqrt{X/q+1}$ the failure probabilities are summable over integer $X$ and the $O(XQ^2)$ choices at each $X$. The summed fluctuation is $O(L^2(\sqrt{XQ}+Q))$. A pair sum uses $O(X)$ bits with sensitivity at most $4L^2$. At threshold $X^{3/4}$ the probability is at most $2\exp(-c\sqrt X/L^4)$, summable even after taking all $h$. Borel–Cantelli supplies a single realization. The displayed rates work for every $A$. Taking $q=1$ gives the mass. Partial summation at precision $A+2$ gives the second moment since $b(n)^2=b(n)\log n$.

## 2. Larger moduli for tuples on a dyadic interval

Here the set may depend on the scale. Fix $\eta>0$, $k\ge1$, $C>0$ and put

$$
Q'=\left\lfloor X\exp(-U^{2+\eta})\right\rfloor .
$$

For large integer $X$ one can choose $E_X\subset(X,2X]$ with no pair two apart. Simultaneously for admissible $k$-element $H\subset[-L^C,L^C]\cap\mathbb Z$ with $2\notin H-H$, and for every fixed $A>0$ as $X$ grows,

$$
\sum_{q\le Q'}\max_{a\ \mathrm{primitive}}\ \sup_{I\subset(X,2X]}
\left| N(H;q,a,I)-
\frac{\mathfrak S(H)}q
\prod_{p\mid q}(1-\nu_p(H)/p)^{-1}
\int_I\left(\prod_{h\in H}\frac{1}{\log(t+h)}\right)dt
\right|\ll_{A,k,C,\eta}X L^{-A}.
$$

Here $I$ runs over intervals, $N$ counts starts $n\in I$ in class $a\bmod q$ with $n+H\subset E_X$, and primitive means $\gcd(q,\prod_{h\in H}(a+h))=1$. Admissibility means $\nu_p(H)<p$ for every prime. For $H=\{0\}$ the coefficient of the integral is $1/\varphi(q)$.

### Verification of the range

Choose $0<\delta<\eta$, for example $\delta=\eta/2$, and $R=\exp(U^{1+\delta})$. Use the same independent-bit construction on this one block, with cutoff $R$ and retention probability $1/(V(R)\log n)=o(1)$ before sifting. Take the support of the weights. Away from an endpoint strip of width $O(L^C+2)$ all $k$ bit pairs are disjoint. The tuple probability is exactly

$$
V(R)^{-k}\prod_{h\in H}\frac{r_R(n+h)}{\log(n+h)} .
$$

For primitive classes only $p\nmid q$ impose conditions. Each such prime forbids $\nu_p(H)$ residues. Apply consecutive Bonferroni truncations ending at an even $J\asymp_{B,k,\eta} U$, with the constant sufficiently large for precision $L^{-B}$. Indeed $\sum_{p\le R}\nu_p(H)/p=O_{k,\eta}(\log U)$, so the same factorial bound applies. With the log factors handled by partial summation, the normalized errors per class and interval are bounded by

$$
O_{B,k,\eta}\left(V(R)^{-k}\left[\frac Xq L^{-B}+R^J k^J\right]\right).
$$

The floor term counts at most $R^J$ products with at most $k^J$ residue choices. The normalized density, excluding $1/q$, is
$V(R)^{-k}\prod_{p\le R,\ p\nmid q}(1-\nu_p(H)/p)$.
For $p>R$ all shifts are distinct modulo $p$. Completing the product has relative cost
$O_k(1/R+L/(R\log R))$, the second term covering $p\mid q$. The truncated density is at most $V(R)^{-k}\ll_k(\log R)^k$. Thus completion and truncation cost $O_A(X L^{-A})$ after summing over $q$, taking $B$ sufficiently large. The endpoint strips cost $O(Q'(L^C+2)(1+V(R)^{-k}))$. In particular

$$
Q' V(R)^{-k} R^J k^J
\le X\exp\big(-U^{2+\eta}+O_{B,k,\eta}(U^{2+\delta})\big).
$$

For a given prefix, $O_k(X/q+1)$ independent bits matter, each changing at most $2k$ tuple indicators. Deviations above $L\sqrt{X/q+1}$ have probability $\le 2e^{-c_kL^2}$. The union over at most $O(X^3(1+L^C)^k)$ tuples, moduli, classes and integral prefixes has probability tending to zero. Subtracting two prefixes handles intervals, with rounding absorbed in the floor bound. The summed fluctuation $O_k(L(\sqrt{XQ'}+Q'))$ saves every log power. A realization satisfying these thresholds works independently of the precision used in estimating its means.

The argument does not reach $X/(\log X)^B$ for fixed $B$. A class excluded only by a prime divisor of $q$ above $R$ need not vanish in the model. The progression estimate is restricted to primitive classes. Neither construction gives information about the primality of its chosen elements.

## Finite checks

Run `python3 verify_archive_examples.py` with Python 3.9 or later. The [companion verifier](verify_archive_examples.py) enumerates all 256 outcomes in checkpoint 38A's two six-position blocks. It checks the total probability, 12 marginals, 66 pair probabilities and pointwise exclusion at distance two. The asymptotic estimates above require the separate argument.

The remaining functions are independent examples from the same archive. Each includes its inputs, interpretation and scope.

| Record | What can be checked | Related public text |
|---|---|---|
| §308HH, 30356–30364 and 30420–30430 | The 18-row example matches all short count-and-total tests and all short one- and two-tag tests. Balanced rank-two mass differs by 10/231. The 10- and 17-row examples explain why the hypotheses matter. | [Angular overlap measures](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/two-site-fractional-moments.tex#L825-L897) |
| §308IN, 36771–36779 and 36834–36836 | Positive null vectors force both signs across balanced ranks for the surviving parts of a reflected polynomial of degree at most four. | [Polynomial cancellation](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/two-site-fractional-moments.tex#L579-L594) |
| §§268–270, 13423–13478 | A composite survives a one-profile correction. A second cutoff detects that same example. | [Cutoff weights](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/truncated-divisor-weights.tex#L685-L706) |
| (CG), 24215–24231 | A seven-tile reference mean of −11/64 becomes zero with the extra term specified in the record. | [Folded correlation](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/folded-divisor-correlation.tex#L28-L68) |
| §308IG, 35391 | For 192881 the shift by two is prime and every nonunit proper divisor has composite shift. | [Shifted-prime support](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/fixed-rank-shifted-primes.tex#L353-L378) concerns a different test. |

## Source and scope

[Public archive](https://github.com/cosmosgeek0/Twin-Prime/blob/0e72f3ae3cd4347cdb46cb656d88c7ecf65d4240/history/twin-prime-research-history-2026-11-25.tar.xz), member **research/Saved ChatGPT Research/2026-11-19/Twin-prime-full-record.txt**, checkpoint 38A–E and statement (lines 4873–4949), §308HR (31884–31905). Part 2 uses the variable retention probabilities of 38A to implement HR's log weights and its final choice of cutoff. The assertion with exponent $2+\eta$ uses the dyadic scope. No claim of priority or extension to actual primes is made.

The underlying mathematical research involved ChatGPT and Codex. OpenAI ChatGPT (GPT-6) recovered the arguments, checked the error terms and wrote this supplement. No independent human review is claimed.

admin@cosmosgeek.org · b321014@iiit-bh.ac.in
