# Twin Prime

## Selected working papers · December 2026

These papers study pairs of integers two apart. They were prepared with OpenAI Codex and have not been independently peer reviewed. **The twin prime conjecture remains open in this project.**

## Where to resume

The goal is to find a pair of primes two apart beyond every proposed cutoff. No density formula is required.

**Start with [equation (55) on page 24 of Paper 42](42-three-shifted-primes.pdf#page=24).** Take $n=p+2$ with $p$ prime and $x<p\le 2x$. For the cutoffs and sets defined in [(38)–(40)](42-three-shifted-primes.pdf#page=18), the unconditional formula is

```math
\pi_2(2x)-\pi_2(x)=2N_3-\sum_{n\in\mathcal B\cup\mathcal D} A_D(n)+o(x/\log^2 x),
\qquad A_D(n)=\sum_{\substack{d\mid n\\d\le D}}\mu(d).
```

If there were a last twin pair, the restricted sum would equal $2N_3+o(x/\log^2 x)$ on every sufficiently large dyadic interval. The issue is whether that cancellation can persist. The term $N_3$ counts three-factor neighbors. Each integer in the subtracted sum is squarefree with at least five distinct prime factors.

Two cancellations matter here. The positive main term in (41) reappears with the opposite sign in (54). The estimate in (56) averages over a larger set that includes every twin start. Using it for the restricted sum would discard the very contribution being sought.

<details>
<summary>Why the change of divisor weights still allows cancellation</summary>

This calculation extends [Section 8](42-three-shifted-primes.pdf#page=18) and uses its notation. Put $\ell=\log L$, $E=D z^{-\ell^2}$ and $M=|\mathcal A|$. For $n\in\mathcal A$ consider

```math
B(n)=\sum_{\substack{d\mid n\\d\le D}}\mu(d)
\sum_{\substack{a\mid d\\a\le E}}\mu(a)(1-\omega(a)).
```

On a prime input $B(n)=1$. On a composite input with no divisor in $(E,D]$, inversion gives $B(n)=1-\omega_D(n)$, where $\omega_D(n)$ counts prime factors at most $D$. Indeed the inner sum is one on the empty product and single primes, and zero on products of two or more distinct primes. The interval $(E,D]$ cannot be discarded. In fact, for an absolute $c>0$ and all sufficiently large $x$,

```math
\sum_{\substack{n\in\mathcal A,\ n\ {\rm composite}\\
\exists d\mid n,\ E<d\le D}}\max(B(n),0)
\ \ge\ c M\log U .
```

**Proof.** First, the mean of $B$ over the whole set is negligible. In [(45)–(48)](42-three-shifted-primes.pdf#page=20) the coefficient on a squarefree divisor $d$ is bounded by $\tau(d)^2$. These divisor factors are admissible by Cauchy–Schwarz. Indeed if $e(m)$ is the maximum absolute prime counting error in a reduced class modulo $m$ on the dyad, the square of the weighted error is bounded by

```math
\left(\sum_m e(m)\right)\left(\sum_m \tau(m)^4 e(m)\right).
```

The first sum saves arbitrary powers of $L$ by [Bombieri–Vinogradov](https://ford126.web.illinois.edu/sieve2023.pdf#page=35), and the second is $O(xL^{O(1)})$ by the trivial progression bound. Both sums use only the moduli in (45), each of which uniquely determines the rough divisor. The factorial bound there absorbs the same divisor weights. The square divisibility error is negligible by $|B(n)|\le\tau(n)^3$ and summation over $q^2\mid n$ with $q>z$.

In the main term write $d=ab$. For every allowed $a\le E$ the remaining Möbius sum is $M_z(D/a)$ with the additional restriction $(b,a)=1$. Dropping that restriction costs $O(LU/z)$ by summing $1/\varphi(b)$ over multiples of each prime of $a$. Since $D/a\ge z^{\ell^2}$, the tail bound in (48) is $O((\log z)\exp(-\ell^2/2))$. The outer absolute coefficient sum is at most $\sum_{a\le E}(1+\omega(a))/\varphi(a)\ll L^{O(1)}$. Thus $\sum_{n\in\mathcal A} B(n)\ll_j xL^{-j}$ for every fixed $j$.

Next, the same progression count without signs gives $M\sim I(x)V(z)$ and, for $z<q\le D$ prime, a count $I(x)V(z)/(q-1)$ for $q\mid n$, with errors summable to any logarithmic precision. The mean of $\sum_{q\mid n,\ q\le D}\log q$ is therefore $(1/2+o(1))L$. The interval $D<q\le (2x+2)/E$ supplies only $o(ML)$ total logarithmic mass. For each such $q$ write $n=qm$ and sieve $m$ through $z$ and $qm-2$ through $x^{1/20}$. The [upper sieve](https://ford126.web.illinois.edu/sieve2023.pdf#page=18) gives $O(x/(qL\log z))$ possibilities. The reciprocal prime sum over this interval is $O(\ell^{-2})$.

The remaining factors therefore supply $(1/2+o(1))ML$ logarithmic mass. Since each input supplies at most $\log(2x+2)$, at least $(1/2-o(1))M$ inputs have a prime factor $r>(2x+2)/E$. For these inputs $n=mr$ with $m<E$ and $r>D$, so $B(n)=1-\omega(m)$. Almost every input in $\mathcal A$ has at least $(\log U)/2$ prime factors through $x^{1/5}$. Indeed their count has mean $\log U+O(1)$ and variance $O(\log U)$ by the same progression calculation for one and two distinct primes, whose products are below $D$.

This gives negative mass $\gg M\log U$. The negligible signed total forces at least this much positive mass up to a negligible error. Prime inputs and composites with every prime factor above $D$ contribute at most $M$ together. All remaining positive mass requires a divisor in $(E,D]$, as claimed.

This conclusion holds independently of whether there is a last twin pair. The sign of the restricted sum in (55) remains the issue.

</details>

## Three shifted primes

[Paper 42, Three shifted primes and the missing fourth value](42-three-shifted-primes.pdf) studies the four numbers $ab+2,ad+2,bc+2,cd+2$. With $a=1$ and $b=p$ prime the first is $p+2$. In the predicted frequency for the other three to be prime, every odd prime dividing $p+2$ removes one residue pair. [Equations (28)–(32)](42-three-shifted-primes.pdf#page=14) isolate the resulting loss. What remains is to force one prime above every cutoff with loss below $1/(p+2)$. [Pages 15–17](42-three-shifted-primes.pdf#page=15) prove that the fixed-moment prediction fails on at least one of two growing scales.

**Unconditional results.** [Theorem 3](42-three-shifted-primes.pdf#page=3) uses Maynard's theorem and finite Ramsey selection to express each composite neighbor outside a finite set through a smaller one and at most two ratios of arbitrarily large composite neighbors. No term is divisible by the target. The upper bound in [Theorem 2](42-three-shifted-primes.pdf#page=12) also holds unconditionally. [Theorem 4](42-three-shifted-primes.pdf#page=13) bounds the contribution of all triples containing a prime within any fixed distance of another prime by $O(X/(\log X)^2)$.

**Conditional results.** The three-prime asymptotic and the lower bound in Theorem 2 use [Pouly's proposed estimate](https://hexagonmath.org/pdf/2612.08594v1#page=5) with the [specific support on pages 5–7 of Paper 42](42-three-shifted-primes.pdf#page=5). For a fixed positive rational $A/B$ in lowest terms and fixed nonzero shift $h$ coprime to $AB$, the resulting count of distinct-prime representations $(P-h)(Q-h)/(R-h)=A/B$ with $X<R\le 2X$ has order $X\log\log X/(\log X)^2$. The proof keeps the condition at the smaller prime when discarding exceptional multipliers.

[Source](42-three-shifted-primes.typ) · [Research map](42-research-map.json).

## What matching progression counts can miss

[Paper 41, Exact progression counts after removing twin endpoints](41-prime-weights.pdf) rules out a class of linear lower bounds. On the genuine primes in a dyadic interval, a nonnegative real weight can give zero to every twin endpoint while matching ordinary counts and the first two logarithmic moments exactly. [Pages 1–2](41-prime-weights.pdf#page=1) specify the simultaneous progression moduli, short intervals, and the factor information retained on both sides.

One weight can even match products of up to $\lfloor(\log\log X)^2\rfloor$ of the specified observations. The weights change individual prime masses and remove some composite mates as well. For the whole class of observed functions, Theorem 2 shows that rough composite mates alone carry the full order of the squared mass. [Pages 10–13](41-prime-weights.pdf#page=10) show why that matters. A proof relying on the specified linear data alone would have to remain valid under this change. Arithmetic information outside that space is still available. The theorem uses classical results and does not require the recent marked comparison.

[Source](41-prime-weights.typ) · [Research map](41-research-map.json).

## Avoidance in the full tree

[Paper 40, Avoiding small primes along every branch of the descent](40-branch-avoidance.pdf) asks what a last twin pair would force at every fixed depth. [Theorem 1](40-branch-avoidance.pdf#page=2) gives an **unconditional** upper bound for primes whose trees continue splitting above a fixed cutoff. If the cutoff exceeds a last twin pair, this bound would cover the entire population that avoids the cutoff.

Under [Hughes’s Theorems 12 and 36](https://arxiv.org/pdf/2612.15815v1#page=40), the same logarithmic exponent occurs even among trees where every vertex at depth $h-2$ reaches every prime from five through the cutoff two steps later. [Pages 11–12](40-branch-avoidance.pdf#page=11) give the distinction between continuing branches and early twin endpoints. Increasing the fixed depth in that construction does not contradict a last pair.

[Source](40-branch-avoidance.typ) · [Research map](40-research-map.json).

## The signed contribution

[Paper 39, The first steps of a random descent to twin primes](39-random-descent.pdf) proves a signed asymptotic assuming [Hughes, Theorem 12](https://arxiv.org/pdf/2612.15815v1#page=5). The walk starts at a prime and stops as soon as its neighbor is prime. Depth zero counts twin endpoints exactly. For small fixed $t>0$, [equation (6)](39-random-descent.pdf#page=2) shows the contribution from positive depths to the average of $(-t)^D$ is strictly negative. The proof handles a large child by descending one more time and retaining every prime-power occurrence.

**Why opposing signs do not force a new pair.** The positive and negative parts of the rescaled conditional means both diverge. The [single-pair identity on page 15](39-random-descent.pdf#page=15) proves this already happens for walks ending at 5 or 7. The missing input is independent control of the full mean, including the contribution at depth zero.

[Source](39-random-descent.typ) · [Research map](39-research-map.json).

## Balanced products

[Paper 38, Prescribing terminal counts in balanced prime products](38-balanced-products.pdf) gives a **conditional exact comparison**. It assumes [Hughes, v1](https://arxiv.org/abs/2612.15815v1), Theorems 3, 12 and 36. For $X<p\le 2X$ it compares $p$ with $p/2<qs\le p$ where $q,s$ are both of order $\sqrt X$. The difference of the full terminal vectors can be prescribed independently of the immediate terminal counts at all three primes, within the logarithmic budget on [page 2](38-balanced-products.pdf#page=2).

[Page 12](38-balanced-products.pdf#page=12) gives the key test. One winning coordinate at multiplier two in a common class of the required size on unbounded scales would imply Paper 37 (16). The same prescribed differences can all occur without such a win. The [finite example](38-balanced-products.pdf#page=13) still has a small witness through a different test. **What needs control is the common vector left after the difference is taken.**

[Source](38-balanced-products.typ) · [Finite checks](38-balanced-products-checks.py) · [Research map](38-research-map.json). The script checks 5,256 unit relations, 1,512 choices of coefficients, 2,028 local residue tests and the three-prime example.

## The least witness

[Paper 37, The least failed comparison in the prime descent](37-least-witness.pdf) replaces the family of multiplier tests by one question. For a prime $p$ whose neighbor in the descent is composite, let $H(p)$ be the least positive integer coprime to six whose terminal vector exceeds $V(p)$ somewhere. Infinitude is equivalent to $\log H(p)/\log p\to 0$ along those primes. [Page 4](37-least-witness.pdf#page=4) proves both directions using Linnik’s theorem. [Equation (16)](37-least-witness.pdf#page=5) is a weaker sufficient test using Paper 35.

The [recurrence on page 2](37-least-witness.pdf#page=2) computes the least cost of each label exactly. [Pages 5–8](37-least-witness.pdf#page=5) prove a bounded-error formula for covering an entire interval of tests. The [rank criterion](37-least-witness.pdf#page=9) counts only immediate terminal contributions. **The step to prove is that small failures must occur without assuming more twin pairs.** No fixed finite collection of computed labels proves the limit.

[Source](37-least-witness.typ) · [Finite checks](37-least-witness-checks.py) · [Research map](37-research-map.json). The standard-library checker covers 25,995 prime inputs, 7,176 joint minima and 20,009 incidence rows.

## Exact differences at the first multiplier

[Paper 36, A genuine failure of divisibility in the prime descent](36-first-exponent.pdf) proves the $J=1$ case of [Paper 35, (37)](35-prime-descent.pdf#page=13). The [two-pair proof](36-first-exponent.pdf#page=2) uses the prime number theorem in a fixed progression and the pairs $(5,7)$ and $(29,31)$. It stands independently of the earlier manuscripts.

The second argument uses Papers 34 and 35 to prescribe signed changes of size $o(\log X)$ in any fixed list of counts, up to the error in (8). A separate [exact construction](36-first-exponent.pdf#page=8) gives $X^{2-o(1)}$ comparisons with an identity in **every** terminal coordinate. Its counting step uses the tail bound of Paper 34. The two cofactors can be different integers with the same full vector.

**The open step is to reach every fixed $J\ge 2$.** At $J=2$, [equation (35)](36-first-exponent.pdf#page=11) leaves a full copy of the target vector to overcome. The proof even constructs a family of full counting exponent that wins at $J=1$ and never at $J=2$ when $z$ is nonnegative. One successful comparison appears on page 12. It does not give the required frequency. Doubling every coordinate simultaneously is impossible. A single coordinate suffices and it may vary from one comparison to another.

[Source](36-first-exponent.typ) · [Finite checks](36-first-exponent-checks.py) · [Research map](36-research-map.json). Start with the map and the proof on page 2. The exact-integer checker uses the Python standard library.

## The criterion for infinitely many pairs

[Paper 35, Prime descent from finitely many twin pairs](35-prime-descent.pdf) proves an all-or-sparse alternative. If a finite list omits even one twin pair, the primes whose descent stays entirely in the list have counting function $O(x^{1-\delta})$ for some $\delta>0$. If the list is complete, it accounts for every prime above three. The proof uses a finite matrix and a translation of residues on [pages 4–9](35-prime-descent.pdf#page=4).

**The full criterion is [equation (37)](35-prime-descent.pdf#page=13).** It counts failures of the divisibility test using only products of two primes whose own neighbors are composite. The challenge is to prove the stated lower growth for each fixed exponent without starting from additional twin pairs. [Page 14](35-prime-descent.pdf#page=14) gives an explicit false positive when an intermediate prime is counted as a terminal label. The initial convergence argument on page 2 needs a nontrivial weight and cannot be applied to the indicator of a complete list.

[Source](35-prime-descent.typ) · [Finite checks](35-prime-descent-checks.py) · [Research map](35-research-map.json). The checker uses the Python standard library.

## The factor tree and divisibility

[Paper 34, The distribution of prime factors in the descent to twin pairs](34-twin-descent.pdf) keeps the integer multiplicities of the terminal pairs in Paper 33. The proof on [pages 3–12](34-twin-descent.pdf#page=3) gives concentration of the full vector and a positive limiting slope for every existing terminal pair. It uses the multiplicative large sieve, upper sieves and Bombieri–Vinogradov.

**The proof target is on [pages 13–14](34-twin-descent.pdf#page=13).** In the substitution test (39), finitely many twins would let one fixed exponent work for almost all primes. Infinitely many would force the least exponent to grow on every sequence of primes. The open step is to force failure on a positive proportion along a subsequence for every fixed exponent, independently of a new twin pair. The strict record test (41) explains why extending an existing tree alone cannot do this.

[Source](34-twin-descent.typ) · [Finite checks](34-twin-descent-checks.py) · [Research map](34-research-map.json). The checker uses Python’s standard library. It tests the exact recursion, divisibility and records without assuming a limiting distribution.

## The earlier composite ratio test

[Paper 33, Twin primes and products of rational numbers modulo cubes](33-prime-neighbors.pdf) studies an exact alternative to the density tests. Theorem 1 recovers the total number of twin pairs starting at five or later from a limit involving only neighboring composites. Theorem 2 excludes representations of bounded logarithmic cost. **The open step is the exchange of limits in [equation (19)](33-prime-neighbors.pdf#page=8).** Both paths can descend far before cancelling at small prime factors. Any proposed proof must handle those long representations.

[Source](33-prime-neighbors.typ) · [Checks](33-prime-neighbors-checks.py) · [Research map](33-research-map.json). The script uses only the Python standard library and compares two independent algorithms for finite membership. The logarithmic cancellation input is [Tao, Theorem 1.3](https://arxiv.org/pdf/1509.05422#page=5). These checks do not certify an exchange of limits.

## Earlier signed estimates

[Paper 32, A signed formula on squarefree composites for a four-prime moment](32-signed-composites.pdf) gives a second way to compute the moment in Paper 31, up to an error that tends to zero. In [equation (24)](32-signed-composites.pdf#page=8), both translates are squarefree products of at least three primes, each prime factor at most $2\sqrt X\exp((\log X)^{1/3})$. The multiplier remains prime. The signed sum is taken before squaring. The unresolved target is equation (25). Check the squarefree expansion on pages 3–5 and the mean square on page 7. [Typst](32-signed-composites.typ) · [Finite checks](32-signed-composites-checks.py) · [Research map](32-research-map.json).

## The original count and common differences

[Paper 31, One difference per quotient in a four-prime correlation](31-prime-gaps.pdf) introduces the single-difference test. It studies two prime multipliers $p,r$ for which $np-2$ and $nr-2$ are prime. Write $d=r-p$. The translated primes differ by $nd$. The two pairs at distance two are $d-1,d+1$ and $nd/2-1,nd/2+1$.

1. **Start with [pages 1–7](31-prime-gaps.pdf#page=1).** The target is infinitude. Equation (32) leaves only one possible signed difference per quotient. Its normalized count at most $3.632$ on a positive proportion of the auxiliary primes along arbitrarily large dyads would suffice. The residue is fixed at two across all rows.
2. **Check the current upper estimate on [pages 53–59](31-prime-gaps.pdf#page=53).** Theorem 10 gives $\limsup(F+3.5\tau)<12.996$ for the original ordered count. It uses the classical bilinear estimates and the separated sieve of Paper 30. The lower test under a shortage of twins is $\liminf F>3.6328$. The upper estimate concerns $F$, not a pointwise cap on (32).
3. **Trace the new configurations from [Theorem 8](31-prime-gaps.pdf#page=32) to [Theorems 11–12](31-prime-gaps.pdf#page=60).** At $H=\lfloor X^{0.1659}\rfloor$ the draft obtains prime or semiprime quotients, $d-1$ prime, and $d+1$ with at most two prime factors. The two neighbors of $nd/2$ have at most ten factors each and sixteen in total, counted with multiplicity. These rows use (179), a different cutoff from (3).
4. **Focus on [page 66](31-prime-gaps.pdf#page=66).** Finitely many twins would force the common differences to support (193) with a composite upper endpoint after discarding squares. To use this route, find an upper bound incompatible with the multiplicities and common sets in (185)–(192). Counting all candidates by order of magnitude alone leaves room for both ranks. [Page 52](31-prime-gaps.pdf#page=52) exhibits both outcomes at the same modulus.

The [research map](31-research-map.json) connects the tests to their prerequisites and the earlier [Paper 30 map](30-research-map.json). Run `python3 -B 31-prime-gaps-checks.py` with Python 3.12 and NumPy to replay the arithmetic, including the two examples, the cost of the weighted sieve and the rank comparison. The calculations check finite statements only. The [Typst source](31-prime-gaps.typ) uses Times New Roman and STIX Two Math.

## Paper 30 and its inputs

[Paper 30, pp. 131–152](30-prime-factors-draft.pdf#page=131) studies the primes $p$ and $r$ for which $pn-2$ and $rn-2$ are both prime. The common quotient $n$ is prime or a product of two distinct primes. The goal is to prove that $\pi_2(X)$ tends to infinity. A density formula is unnecessary.

1. Start with (398)–(406). The four-prime count $F$ uses **ordered, distinct pairs** and the weight $w_n$ appears once. If twin primes are finite, the manuscript derives $\liminf F>3.6328$. Showing $F\le 3.632$ along an unbounded sequence would suffice.
2. Check the size of the gap in (420) and (431). The upper bounds are 14.812 with the inputs of Theorem 21, 12.441 with the additional estimates in [11]–[12], and 12.129 conditional on the further preprint input [13]. The parity example on [page 148](30-prime-factors-draft.pdf#page=148) shows why the individual row bounds leave room for the excess.
3. For the sparse version, see [pages 149–152](30-prime-factors-draft.pdf#page=149). Equation (462) controls the cost of restricting differences to one residue class. Its zero frequency retains the unknown second moment. The upper estimate in (464) is open.
4. For an exact test capable of detecting a single pair, see [equation (145)](30-prime-factors-draft.pdf#page=48). Keep the correction for the second large factor.

The [research map](30-research-map.json) lists the claims, dependencies and open tests for Paper 30. Each implication requires all its inputs, including the open ones. The map is an index for checking the arguments.

Run `python3 -B 30-prime-factors-draft-checks.py` with Python 3.12 and NumPy. These finite checks verify identities and numerical enclosures. They do not verify the analytic estimates. The [source](30-prime-factors-draft.typ) uses Times New Roman and STIX Two Math.

## Earlier work

[Paper 29, pp. 121–140](29-divisor-products-draft.pdf#page=121) compares two centered sums on composite pairs. Theorem 28 estimates the relative error after counting each reduced frequency once. [Theorem 29 and equation (451)](29-divisor-products-draft.pdf#page=139) show that a nonempty set of twin pairs cannot cancel at a primitive frequency with the stated squarefree denominator. What remains is to prove a strict excess independently of the assumption that a pair exists.

[Pages 78–120](29-divisor-products-draft.pdf#page=78) study short arithmetic progressions. The [matched samples](29-divisor-products-draft.pdf#page=114) show the effect of removing small denominators. [Page 115](29-divisor-products-draft.pdf#page=115) separates the contribution of the twin count from the remaining variation. The exact and asymptotic covariance tests behave differently on short intervals, as documented on pages 127–128 and 137–138. The checks require Python 3 and NumPy.

For a criterion at single-pair precision, see [Paper 29, pp. 66–77](29-divisor-products-draft.pdf#page=66). The new comparison keeps the exact counts of individual primes in arithmetic progressions. Equation (243) expresses the number of twin pairs as a difference of two nonnegative sums on composite pairs. Proving that the first sum strictly exceeds the second on arbitrarily large intervals is the open step in (247).

For the earlier route, [Paper 16, p. 48](16-fourth-moments.pdf#page=48) gives a larger region of cancellation for the four sign classes than the alternative arguments in Theorems 5 and 11 of Paper 29. Theorem 9 treats one of the seven balanced configurations in Proposition 8. The six remaining configurations concern that method alone.

| Paper | Main question | Files |
| --- | --- | --- |
| 41 · Exact progression counts after removing twin endpoints | A limitation of linear lower bounds on genuine primes | [Working paper, 14 pp.](41-prime-weights.pdf) · [Typst](41-prime-weights.typ) · [Map](41-research-map.json) |
| 40 · Avoiding small primes along every branch of the descent | What a last pair would imply at fixed depth | [Working paper, 12 pp.](40-branch-avoidance.pdf) · [Typst](40-branch-avoidance.typ) · [Map](40-research-map.json) |
| 39 · The first steps of a random descent to twin primes | The signed contribution from paths of positive length under Hughes’s estimate | [Working paper, 15 pp.](39-random-descent.pdf) · [Typst](39-random-descent.typ) · [Map](39-research-map.json) |
| 38 · Prescribing terminal counts in balanced prime products | Exact balanced comparisons under Hughes’s estimates | [Working paper, 13 pp.](38-balanced-products.pdf) · [Typst](38-balanced-products.typ) · [Checks](38-balanced-products-checks.py) · [Map](38-research-map.json) |
| 37 · The least failed comparison in the prime descent | A single small witness and the cost of covering a whole interval | [Working paper, 10 pp.](37-least-witness.pdf) · [Typst](37-least-witness.typ) · [Checks](37-least-witness-checks.py) · [Map](37-research-map.json) |
| 36 · A genuine failure of divisibility in the prime descent | The first case and exact changes of the terminal vector | [Working paper, 12 pp.](36-first-exponent.pdf) · [Typst](36-first-exponent.typ) · [Checks](36-first-exponent-checks.py) · [Map](36-research-map.json) |
| 35 · Prime descent from finitely many twin pairs | Can a finite list account for every prime? | [Working paper, 14 pp.](35-prime-descent.pdf) · [Typst](35-prime-descent.typ) · [Checks](35-prime-descent-checks.py) · [Map](35-research-map.json) |
| 34 · The distribution of prime factors in the descent to twin pairs | How does an existing terminal pair affect later primes? | [Working paper, 14 pp.](34-twin-descent.pdf) · [Typst](34-twin-descent.typ) · [Checks](34-twin-descent-checks.py) · [Map](34-research-map.json) |
| 33 · Twin primes and products of rational numbers modulo cubes | Can long representations account for positive logarithmic density? | [Working paper, 8 pp.](33-prime-neighbors.pdf) · [Typst](33-prime-neighbors.typ) · [Checks](33-prime-neighbors-checks.py) · [Map](33-research-map.json) |
| 32 · A signed formula on squarefree composites for a four-prime moment | Can the paired score be estimated using only composite translates? | [Working paper, 9 pp.](32-signed-composites.pdf) · [Typst](32-signed-composites.typ) · [Checks](32-signed-composites-checks.py) · [Map](32-research-map.json) |
| 31 · One difference per quotient in a four-prime correlation | Which differences can support many pairs of prime translates at once? | [Working paper, 67 pp.](31-prime-gaps.pdf) · [Typst](31-prime-gaps.typ) · [Checks](31-prime-gaps-checks.py) · [Map](31-research-map.json) |
| 30 · Prime factors and correlations at distance two | How often can two prime multipliers succeed at the same quotient? | [Working paper, 153 pp.](30-prime-factors-draft.pdf) · [Typst](30-prime-factors-draft.typ) · [Checks](30-prime-factors-draft-checks.py) · [Map](30-research-map.json) |
| 29 · Divisor products beyond the square root and the variation at distance two | What can the covariance of divisor sums tell us about pairs at distance two? | [Working paper, 141 pp.](29-divisor-products-draft.pdf) · [Typst](29-divisor-products-draft.typ) · [Checks](29-divisor-products-draft-checks.py) |
| 28 · Centering at successive prime factors | What variation in composite neighbor counts would be necessary if twins stopped? | [PDF, 213 pp.](28-centering-at-successive-primes.pdf) · [Typst](28-centering-at-successive-primes.typ) · [Checks](28-centering-at-successive-primes-checks.py) |
| 27 · Rearranging prime indicators at distance two | Which measurements change when integers with the same local data are paired differently? | [PDF, 194 pp.](27-rearranging-prime-indicators.pdf) · [Typst](27-rearranging-prime-indicators.typ) · [Checks](27-rearranging-prime-indicators-checks.py) |
| 26 · A rare factor count among composites at distance two | How can a bounded weight on composites recover a smoothed count of twin primes? | [PDF, 179 pp.](26-rare-factor-count.pdf) · [Typst](26-rare-factor-count.typ) · [Checks](26-rare-factor-count-checks.py) |
| 25 · Prime multipliers with a common cofactor | How would a shortage of twins affect the second factorial moment of counts of prime multipliers? | [PDF, 177 pp.](25-prime-multipliers.pdf) · [Typst](25-prime-multipliers.typ) · [Checks](25-prime-multipliers-checks.py) |
| 24 · Midpoint signs near a large prime factor | How do small divisors distinguish signs near the square root? | [PDF, 193 pp.](24-midpoint-signs.pdf) |
| 22 · Least prime factors of two composites at distance two | How can a model match short divisor tests while giving zero mass to prime pairs? | [PDF, 178 pp.](22-least-prime-factors.pdf) |
| 20 · Prime translates with a prescribed divisor and composite cofactors | What can be counted when a prime divisor is specified in advance? | [PDF, 194 pp.](20-prescribed-divisors.pdf) |
| 16 · Fourth moments, divisor sums and prime factors at distance two | Which pairs of divisor sizes give cancellation separately for each pair of Möbius signs? | [PDF, 135 pp.](16-fourth-moments.pdf) |
| 15 · A product cutoff at distance two and almost primes in short progressions | Which simultaneous divisibility conditions can be evaluated in the signed sum? | [PDF, 84 pp.](15-product-cutoff.pdf) |

The numbering follows the research series. Each paper states its analytic inputs, including where it uses preprints. The Python scripts check finite identities, examples and constants. They do not verify the asymptotic arguments. The public PDFs omit the embedded research graph mentioned in the original series.

## Earlier manuscripts

**Common prime factors and synchronized progressions.** The paper studies factorizations of integers two apart. It finds progressions of each fixed length sharing an actual prime factor. The remaining factor can still be a product of two primes throughout. [Read the PDF (16 pages)](synchronized-prime-fibers.pdf) · [LaTeX](synchronized-prime-fibers.tex).

**Fourth-order increments of Möbius divisor apertures.** The paper reconstructs the corrected leading term, evaluates a fourth moment in the short range and separates two nonnegative sums whose difference detects primes. The difference on the full shifted-prime population remains unestimated. [Read the PDF (19 pages)](signed-fourth-apertures.pdf) · [LaTeX](signed-fourth-apertures.tex).

**Exponential divisor variation and complete smooth parts.** The paper derives rank laws and convolution identities involving the Dickman and Buchstab functions. The limiting averages concern ordinary integers. Transfer to shifted primes requires separate estimates. [Read the PDF (15 pages)](exponential-divisor-variation.pdf) · [LaTeX](exponential-divisor-variation.tex).

**Reciprocal phases, shifted prime covariances and quadratic symbols.** The paper studies correlations on actual prime factorizations. It separates the range of cancellation for selected columns from the upper-sieve comparison used for a large prime. [Read the PDF (21 pages)](prime-character-covariances.pdf) · [LaTeX](prime-character-covariances.tex).

**Short divisors and the limits of prime-complement tests.** The integer argument rules out a family of linear separating tests using arbitrary numerical coefficients. A separate continuous construction quantifies the cancellation cost of matching short-subset observations. [Read the PDF (7 pages)](short-divisor-separation.pdf) · [LaTeX](short-divisor-separation.tex).

**Parity obstructions for partial factor tests, rank moments and signed divisor data.** The paper separates what partial divisor data can determine from what genuinely paired information can detect. Its integer constructions include a weight supported on primes with no surviving twin pair and small changes in arithmetic progression sums. This concerns weighted sequences. [Read the PDF (18 pages)](parity-information-obstructions.pdf) · [LaTeX](parity-information-obstructions.tex).

**Paired semiprime errors, external marks and balanced divisors.** A fixed-profile variance estimate controls an external mark. A separate argument produces three-prime integers whose shifted neighbors are prime or semiprime. It does not isolate the prime alternative. [Read the PDF (19 pages)](paired-semiprime-boundaries.pdf) · [LaTeX](paired-semiprime-boundaries.tex).

**Extreme square roots of unity on rough shifted primes.** The paper bounds the scale of the first additional root for a prime times its rough neighbor. It derives a Poisson limit for roots indexed by selected factors, taking the size limit before the roughness limit. The full set of roots is outside the Poisson conclusion. [Read the PDF (20 pages)](extra-root-laws.pdf) · [LaTeX](extra-root-laws.tex).

**Signed factor densities and absolute divergence of midpoint Möbius divisor sums.** An explicit signed density law at fixed factor count accompanies a growing-rank lower bound for integers where the absolute sum equals two. The shift-two estimate is an upper bound. The lower bound for pairs averages over shifts. [Read the PDF (12 pages)](midpoint-divisor-profiles.pdf) · [LaTeX](midpoint-divisor-profiles.tex).

**Exact degree thresholds for a cosine sieve.** The full-period minimization has an explicit threshold. The same optimizer loses its mean square on typical short translates. [Read the PDF](cosine-sieve-degree.pdf) · [LaTeX](cosine-sieve-degree.tex).

**Polynomial von Mangoldt detectors at changing degree.** A fixed degree limits the formal moment coefficient. A growing-degree construction illustrates the gap between that coefficient and the actual shifted average. [Read the PDF](polynomial-von-mangoldt-detectors.pdf) · [LaTeX](polynomial-von-mangoldt-detectors.tex).

**Five tests for divisor and sieve weights.** This supplement includes a common-slope local density calculation, the second moment of odd factor counts, a quota filtration, a signed Laplace criterion and an exact transport identity. [Read the PDF](divisor-weight-tests.pdf) · [LaTeX](divisor-weight-tests.tex).

**Uniform positive composite mass in adaptive truncated divisor corrections.** The obstruction persists for every allowed profile when the correction uses the small-prime part, even with an additional divisor-count statistic. [Read the PDF](adaptive-divisor-corrections.pdf) · [LaTeX](adaptive-divisor-corrections.tex).

**Quadratic splitting restrictions and character averages on rough shifted primes.** Sieve bounds constrain the prime factors of a squarefree neighbor of a prime. They allow composite neighbors. [Read the PDF](quadratic-splitting-on-shifted-primes.pdf) · [LaTeX](quadratic-splitting-on-shifted-primes.tex).

**Close largest prime factors of odd integers two apart.** Composite pairs contribute throughout a shrinking window for the ratio of their largest prime factors, in the stated range above the square-root threshold. [Read the PDF](close-largest-prime-factors.pdf) · [LaTeX](close-largest-prime-factors.tex).

**Joint near-square divisor bounds and singular half-divisor correlations at shift two.** The paper gives bounds for two simultaneous near-square divisors and studies the range of complex orders for which absolute estimates apply. [Read the PDF](near-square-half-divisor-correlations.pdf) · [LaTeX](near-square-half-divisor-correlations.tex).

**Near-square exclusion by admissible residue classes and variance bounds for paired-sieve windows.** A simultaneous congruence test rules out short factor gaps. The paper bounds fluctuations over a full period and under conditional lifting. [Read the PDF](near-square-residue-gates.pdf) · [LaTeX](near-square-residue-gates.tex).

**Positive composite cells and sign obstructions for truncated divisor filters.** An explicit family of composites survives a single filter, and two finite certificates rule out a class of sign arguments through degree four. [Read the PDF](divisor-filter-obstruction-certificates.pdf) · [LaTeX](divisor-filter-obstruction-certificates.tex).

**Prime-like integer models without gap two.** A single model sequence can lack pairs two apart while matching the stated distribution tests over growing moduli and the prescribed correlations at other gaps. A separate construction gives dyadic tuple estimates with different quantifiers. Both constructions are proved in the paper. [Read the PDF](no-gap-two-progression-tests.pdf) · [LaTeX](no-gap-two-progression-tests.tex).


**False positives in Fermat tests for semiprimes and for pairs two apart.** [Read the manuscript](Twin%20Prime.pdf) · [LaTeX source](Twin%20Prime.tex)

The working papers are available as PDFs with editable LaTeX. The [research archive](history/twin-prime-research-history-2026-11-25.tar.xz) and [original chat records](history/hosted-research-responses-2026-11-25.md) are preserved in this repository. A [source supplement](history/hosted-proofs-supplement.md) preserves two later mathematical replies on primitive three-square counts and the parity of divisor cutoffs, together with their verification status.

## Featured manuscript — Large prime divisors of Fermat congruences and semiprime pseudoprimes

How many composite numbers built from exactly two primes can pass the base-2 Fermat test? Write $Q_2(X)$ for their count up to $X$, including squares. The manuscript proves

$$Q_2(X)\ll \frac{X^{3/4}}{(\log X)^{5/4}}.$$

For the same count with unrestricted factor sizes, Theorem 3.1 of Luca, Ralaivaosaona and Jiménez Urroz gives $O(X^{4/5}/(\log X)^{2/5})$. The improvement comes from counting possible prime factors separately at each small value of $\gcd(r-1,s-1)$ and retaining both primality conditions for large values. [Published comparison (2025)](https://doi.org/10.1007/s13370-025-01338-1) · The revision adds simultaneous order conditions at base two and the shifted log-gcd correlation. The paper covers the multibase condition and the signed crossing-template calculation for curve 24.a2. The final error estimate treats the untrimmed mixed rows and specifies the cutoff for the high-order witness. [Read the paper](fermat-divisors.pdf) · [Editable proof](fermat-divisors.tex)

This bound controls false positives. Proving that sufficiently many candidates pass the test remains open. The Twin Prime Conjecture is unresolved in this work. The comparison above concerns the cited theorem. Literature priority and independent specialist review remain open.

## A model for prime-tuple counts

For every fixed pattern without a pair two apart, one set can reproduce the predicted Hardy–Littlewood counts in every fixed progression and still contain no pair two apart. The construction identifies which pattern information is insufficient to force twins. The paper also gives a consequence for recurring ordered residue classes among actual consecutive primes, with an arbitrary prescribed lower bound on the gap. [PDF](prime-tuple-model.pdf) · [LaTeX](prime-tuple-model.tex)

## Supporting sieve notes

- **Divisor sizes and sparse couplings of rough neighbors.** For integers two apart whose prime factors exceed a fixed power of the scale, the paper bounds how often divisors of prescribed sizes occur together. It applies these estimates to whole-site sharing and paths with determinant two. [PDF](rough-neighbor-divisor-geometry.pdf) · [LaTeX](rough-neighbor-divisor-geometry.tex).

- **Real quadratic midpoint discriminants.** A first moment for positive fundamental discriminants in fixed progressions yields an explicit Euler product, a power-saving error and a weighted geodesic mean. [PDF](real-quadratic-midpoints.pdf) · [LaTeX](real-quadratic-midpoints.tex)

- **A long-divisor sign classification on three-prime products and an upper sieve for their shift by two.** Bounds a contribution where the neighboring integer satisfies specified factorization conditions. [PDF](shift-two-sieve.pdf) · [LaTeX](shift-two-sieve.tex)
- **Truncated Möbius divisor weights.** The paper computes signed means for products of two and three primes, then separates the positive and negative contributions on actual shifted primes as the divisor cutoff narrows. It gives a marked formula for the sharp cutoff and quantifies the error from flattening it. The final two-site estimates remain open. [PDF](truncated-divisor-weights.pdf) · [LaTeX](truncated-divisor-weights.tex) · [Exact numerical checks](verify_truncation_constants.py).

- **Fractional moments for a shifted-prime divisor weight.** For orders tending to one, the normalized absolute composite errors tend to $1-e^{-c}$ and $e^c-1$. The note also treats a signed subsequential limit and fixed factor counts. [PDF](fractional-moments.pdf) · [LaTeX](fractional-moments.tex)
- **Liouville signs on short differences.** Proves a conditional-on-a-dense-subset implication and gives short-window constructions showing where it fails, including a pair of squarefree composite neighbors. [PDF](short-differences.pdf) · [LaTeX](short-differences.tex)
- **Prime-factor shapes and Liouville signs on two rough neighbors.** Adapts the Tao–Teräväinen correlation argument to two rough neighbors and gives independent finite shape tests and Liouville signs outside an exceptional set of scales. Two short-interval laws determine a cross-parity matching contribution; the density for actual neighboring primes remains open. [PDF](rough-neighbor-shapes.pdf) · [LaTeX](rough-neighbor-shapes.tex)

- **A folded divisor correlation and the weighted twin count.** The November 14 calculation now gives the weighted squarefree Titchmarsh formula, its range from Fiorilli’s theorem and the explicit twin-prime-constant term before composite cancellation. [PDF](folded-divisor-correlation.pdf) · [LaTeX](folded-divisor-correlation.tex)
- **A uniform negative bound for a two-form semiprime sieve score.** The signed Apollonian calculation and the affine rescaling test explain the restrictions on a proposed transfer to a gap of two. [PDF](two-form-semiprime-score.pdf) · [LaTeX](two-form-semiprime-score.tex)
- **Two-site fractional divisor moments outside exceptional scales.** The revised paper includes factor-count fluctuations, the joint Gaussian laws under the stated weighted sampling, and the high-order damping estimates. [PDF](two-site-fractional-moments.pdf) · [LaTeX](two-site-fractional-moments.tex)
- **One- and two-site laws for the last marked prime factor.** [PDF](last-prime-factor.pdf) · [LaTeX](last-prime-factor.tex)
- **Paired Jacobsthal cleanup and a conditional divergence statement.** For every fixed cutoff there are arbitrarily high disjoint intervals where the truncated formula gives odd parity although all candidate endpoints are composite. [PDF](paired-jacobsthal.pdf) · [LaTeX](paired-jacobsthal.tex)

- **Class-number criteria and Pell–Hurwitz false positives.** Includes the ramified-conductor case and a fixed-midpoint auxiliary-prime density. The new proof gives a primitive three-square congruence on a specified progression of prime centres, and a composite counterexample to the uncorrected mock-theta test on that same progression. The revised paper averages auxiliary twists over primes of polylogarithmic size and gives successive parity tests that remove odd prime-power false positives. [PDF](class-number-criteria.pdf) · [LaTeX](class-number-criteria.tex)

[admin@cosmosgeek.org](mailto:admin@cosmosgeek.org) · [b321014@iiit-bh.ac.in](mailto:b321014@iiit-bh.ac.in)

The research and drafting involved ChatGPT and Codex. The coordinator is identified for correspondence. These manuscripts are public research drafts.

## Fixed numbers of prime factors on shifted primes

Assuming the uniform energy estimates in Propositions 4.2 and 5.3 of [Lü, Wang and Wu, v2](https://arxiv.org/abs/2610.20242v2), the paper gives a lower bound for primes whose shift by two is squarefree with a fixed number of prime factors. It separately proves an obstruction to the analogous estimate when no prime factor is marked. The finite checker covers the arithmetic examples and constants. [PDF](fixed-rank-shifted-primes.pdf) · [LaTeX](fixed-rank-shifted-primes.tex) · [Replay code and results](fixed-rank-replay.zip).

## Growing-modulus tests and finite counterexamples

[A sequence without pairs two apart](no-gap-two-progression-tests.md) meets the stated growing-modulus distribution tests while retaining the prescribed correlations at other gaps. A separate construction on dyadic intervals has different uniformity assumptions. These are model sequences that can contain composite numbers. [Five finite archive examples](verify_archive_examples.py) gives exact arithmetic checks for factor selection, divisor weights, cutoff corrections and a signed seven-tile model.

[Fermat-divisor checker](fermat-divisor-checks.py). This program checks the prime-power decomposition of gcd(n, 2ⁿ⁻¹ − 1) for 3 ≤ n ≤ 1100 and compares the cross-term congruence conditions for the first 18 labels. It gives a finite regression test for the Fermat-divisor manuscript.
