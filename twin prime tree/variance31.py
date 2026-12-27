r"""
A full-list divisor weight for the twin-prime variance
======================================================

Run with Python 3.9+ as
    python3 -B temp/variance31.py
from the project directory. No files, packages or network access are needed by
the computation. All decisions use integers or rational numbers. The script
checks numerical inequalities, signed subset identities and normalizations.
The proof of the asymptotic reductions is given here.

Result
------
Fix h in {-2,2}, L = log X, Y = 2X, a = 1/12, b = 1/2 - sqrt(eta),
y = Y^a, z = X^eta, 0 < eta sufficiently small, and

    S = 2 product_{primes l>2} (1 - 1/(l-1)^2),
    Z0 = S X/L^2,  tau = T/Z0,
    T = #{m prime : m, m+h in (X,Y], m+h prime}.

For N = X/n, t_n = log(N)/L, take all n with y <= N <= X^b and no
prime factor <= z. Give n measure mu_n = 1/(n t_n). Let lambda(l) be
log l on primes and zero elsewhere. Put

    b_n(p) = log(p) lambda(pn+h)/(S N)
             for p prime in (N,2N] with pn+h in (X,Y], zero elsewhere,
    Z_n = sum_p b_n(p),
    V_eta = sum_n mu_n (Z_n-1)^2,
    F_eta = sum_n mu_n sum_{p != r} b_n(p)b_n(r),  ordered,
    M_eta = exp(-gamma) log(b/a)/eta.

Write q = exp(-gamma), rho for the Dickman function and omega for
Buchstab's function. Set B(s)=0 for s<0, B(s)=1 for 0<=s<=1 and
B'(s)=B(s-1)/s above 1. Then omega(v)=B(v-1)/v for v>=1.
Use rho(s)=0 for s<0, rho(s)=1 for 0<=s<=1, s rho'(s)=-rho(s-1)
above 1. Define

    A = 2(B(5)-rho(5)) - (B(11)-1),
    J = B(11)-1 - integral_2^12 omega(v-1)^2 I(v/2-1) dv,
    I(s) = integral_0^s rho(u) du.

The following holds with the limit in X taken first.

    limsup_{eta -> 0+} limsup_{X -> infinity}
        [(A-tau)_+^2 / 0.82933 - V_eta] <= 0.                  (1)
    F_eta - M_eta = V_eta + o_eta(1) + E(eta).                 (2)

Here o_eta(1) tends to zero at fixed eta as X grows, and E(eta) tends
to zero with eta. The bounds A > 0.9992715 and J > 1.2326302 are
certified below. Thus (1) saves more than 0.40330 from J. If T=o(Z0)
on a sequence, the iterated lower limit of V_eta and of F_eta-M_eta
there exceeds 1.204. In particular an iterated lower limit <=1.204
for either expression implies infinitely many twin primes. This is a
sufficient condition. The needed arithmetic upper bound remains open.

These definitions match Draft 30, equations (198), (264), (268)-(269),
(346)-(350), (374) and (397). No numerical estimate or unreleased
distribution result from that draft is assumed.

Analytic inputs
---------------
Use the prime number theorem, Mertens' theorems, Bombieri-Vinogradov
(BV) with maximal endpoints at each fixed level <1/2, the dimension
one linear sieve and its fundamental lemma, and the two-linear-form
upper sieve. For clarity the linear sieve normalization used here is
as follows. With density 1/(l-1) at odd primes and s = log(level)/log(z),
its lower and upper factors multiplying the sieve product are
exp(gamma) (B(s-1) -/+ rho(s-1))/s for s >= 2, respectively. This
follows from the initial intervals and the differential recursions.
Thus the relative errors at s tending to infinity are smaller than
every power of 1/s. One can equally use the fundamental lemma with
coefficients of modulus <= 1. All level restrictions are checked below.

For the classical differential equations and Dickman transform see
https://encyclopediaofmath.org/wiki/Dickman_function . The transform
also follows by differentiating under the integral using
u rho(u)=integral_{u-1}^u rho(v) dv and matching at infinity.
The BV and sieve inputs are standard, e.g. Friedlander and Iwaniec,
Opera de Cribro, and Iwaniec, A new form of the error term in the
linear sieve. No hypothesis about prime pairs is used.

Prime counts and the arithmetic reduction
------------------------------------------
The upper sieve on p and np+h gives Z_n=O(1) uniformly for sufficiently
large X at each fixed eta. Indeed n is odd, its prime factors exceed z,
and their extra local product is 1+o_eta(1) since their number is at
most 1/eta. The sieve may stop at N^delta for a small absolute delta.
The diagonal in F_eta costs at most O(L^2/y) times the first moment.

We give one cancellation rule for later use. A divisor polynomial on m
may have any bounded coefficients depending on X on squarefree d <=
X^(D/12) with all prime factors above z, for fixed D<6. On X<m,m+h<=Y
and P^-(m)>z, the sum of this polynomial times (lambda(m+h)/S - 1),
multiplied by L/X, is E_D(eta)+o_{D,eta}(1). To see this, insert upper
and lower small-prime sieve weights of level X^delta with
0<delta<1/2-D/12. Apply them to each nonnegative count before taking
differences and allow both coefficient signs. The BV moduli d l0 have
a unique split at z. Terms with l0 even give no prime. The principal
density on the prime side divided by S is

    product_{2<l<=z}(1-1/(l-1))/(S phi(d))
      = product_{l<=z}(1-1/l) (1+o_eta(1))/d.

On the ordinary side the density is product_{l<=z}(1-1/l)/d.
Indeed d/phi(d)=1+o_eta(1) uniformly. The reciprocal sum of d is
O(1/eta) by Mertens, and L times the small-prime product is O(1/eta).
Consequently the fundamental lemma at ratio delta/eta absorbs all
costs. Ordinary integer rounding is negligible by the same level
restriction. This proves the rule. No assertion uniform as D tends
to 6 before eta tends to zero is needed.

For (2), ordinary sieving of n gives sum mu_n=M_eta+E(eta)+o_eta(1).
Use partial summation with the same small-prime product and
integral dn/(n t_n)=L log(b/a) over the range, in absolute orientation.
To see sum mu_n(Z_n-1)=E(eta)+o_eta(1), replace the one by the ordinary
prime sum sum log(p)/N on its full allowed interval. This costs
o_eta(1) by the prime number theorem. Fix p and sieve n in the resulting
difference. The progression modulus p l0 is below X^(1/2-sqrt(eta)/2)
for large X on taking small-prime level X^(sqrt(eta)/4). Its split
is unique. BV handles the weight log(p)/t_n by partial summation.
The same principal densities apply with extra factor p/(p-1) on the
prime side and the length measured in n. The sum of (log p)/p is O(L).
The fundamental lemma at ratio 1/(4 sqrt(eta)) suffices. Expanding the
square and removing the diagonal proves (2).

Use exponent units 12 log(l)/L, and write eps=12 eta. Fix 11/2<D<6.
A list has small entries in (eps,1), eligible ones in (1,D) and other
entries above D. Its small and eligible sets are denoted by S0 and E,
and k=|E|. Threshold equalities can be settled either way. We use
squarefree inputs. Repetitions on rough products cost O(X/z) before
logarithms, harmless at fixed eta. Write u_I for the sum over I.
Let c=33/200, e=7/200, g(u,r)=c+2eu+er. With H=(D-u-r)_+ put

    K_D(u,r) = q [(c+eD+eu) H - (e/2)(H-1)_+^2],
    C_D = sum_{I subset S0, J' subset E nonempty}
                     (-1)^(|I|+|J'|) K_D(u_I,u_J'),
    U_D = 1_{S0 empty} + C_D.                                 (3)

The empty I is allowed. At every eligible position use U_D/k. There
is no assigned weight at any other position. In the row n append 12t_n
to the list of prime exponents of n and use the coefficient at that
position as W(n), or zero if n is not squarefree. The sum of the
virtual list is exactly 12. The condition D/12<b holds eventually.

Now sum mu_n W(n)(Z_n-1). As above replace 1 by its ordinary prime sum.
Writing m=pn gives a weight log(p)/(X t_n) times W(n)(lambda(m+h)/S-1).
On changing the appended entry to 12 log(p)/L its shift is O(1/L).
Off the two threshold strips all coefficients change by O_eta(1/L),
since the rank is bounded at fixed eta and K_D is Lipschitz.
Reordering is immaterial. The two strips around 1 and D cost o_eta(1):
at each p the upper sieve on n,pn+h through a sufficiently small fixed
power below z gives O_eta(X/(p L^2)) rows, and the reciprocal sum over
a constant-ratio prime interval is O(1/L). Ordinary rows cost
O_eta(X/(p L)). This also handles the Y rather than X in y. The full
rough population has sum of 1+lambda(m+h) of order O_eta(X/L) by
the same sieves. Hence log(p)/t_n can be replaced by L. Every eligible
representation of the remaining product occurs and the weights sum to
U_D. Consequently the correlation equals

    L/X sum_{m rough through z, k>=1} U_D(m)(lambda(m+h)/S-1)
       + o_eta(1),                                            (4)

with the two dyad endpoints understood. In C_D the condition k>=1 may
be dropped. It is exactly a bounded divisor polynomial supported through
X^(D/12), so its contribution is E_D(eta)+o_eta(1) by the earlier rule.

For the other part, the lower linear sieve on m+h prime with m rough
through X^(1/12), using BV up to X^(1/2-delta) then delta down to zero,
gives at least (2(B(5)-rho(5))-o(1))Z0 rows. The sieve product is
asymptotic to 12 q S/L and s tends to 6. Subtract T for primes.
Composites missed by k>=1 have least prime of exponent between D and
6+O(1/L). The two-form sieve as above, here through a fixed power
independent of eta, bounds this loss by O(6-D)+o(1) in units Z0.
The ordinary rough composites contribute B(11)-1+o(1) in units X/L,
by the ordered-prime count proved next. Logarithms of primes in the
dyad are L+O(1) and the upper sieve bounds these counts. We have proved

    sum mu_n W(n)(Z_n-1) >= A-tau-O(6-D)-E_D(eta)-o_eta(1).    (5)

Ordered lists and the unallocated norm
--------------------------------------
Let nu_eps on ordered lists of total 12, entries above eps, have density
12 dx_1 ... dx_{j-1}/(x_1 ... x_j). A one-entry list has mass 1.
Equivalently use unordered slots with factor 1/j! and constrain their
sum by a delta mass. Reciprocal prime summation gives

    lim_{X->infinity} sum mu_n W(n)^2
      = integral_{k>=1} U_D^2/k d nu_eps.                     (6)

In fact the appended position supplies 12/x_i. Eliminating any one
coordinate has Jacobian one, so summing over its k possible positions
gives k(U_D/k)^2. At fixed eps all integrands are bounded on the
finitely many simplexes and threshold boundaries have measure zero.
The ordinary product count in units X/L has the same list measure:
hold all but the largest prime fixed and count the last by the prime
number theorem, then sum reciprocal weights. Strips of vanishing
width at ties or cutoffs are negligible by the same upper bound.

For a measure m write exp_*(m)=sum m^{*j}/j! with the zero term the
atom at 0. Let M=exp_*(1_{x>=1} dx/x) and M_eps=exp_*(1_{eps<x<1} dx/x).
Write superscript minus for the inverse obtained by negating the
intensity. Marking a slot shows r M(dr) = (M * 1_{x>=1} dx)(dr).
Thus M([0,v])=B(v) and its density above zero is omega(v) for v>=1,
zero for v<1. The rough list density at unscaled total R>eps is
omega(R/eps)/eps. In particular the ordinary mass above cutoff 1 at
total 12 is 12 omega(12)=B(11). Marking a slot with negative intensity
gives M^- = delta_0 + 1_{v>0} rho'(v) dv.

Let P(du)=q rho(u)du. Its Laplace transform is
exp(integral_0^1 (exp(-s x)-1) dx/x). Thus P is a probability law of
mean 1 and variance 1/2, and P=eps M_eps * P_eps where P_eps is the
law of eps times a variable of law P. Also P*B(v)=q v_+, by the inverse
formula M^- above, and uP(du)=(P*1_{0<x<1}dx)(du). In particular
eps M_eps converges weakly to P. These identities give

    K_D(u,r) = integral P(dz) integral_{0<=v<=D-u-r-z}
                       g(u+z,r+v) M(dv).                      (7)

For example the term with z uses q[H^2-(H-1)_+^2]/2, and the term
with v uses q(H-1)_+^2/2. Empty ranges contribute zero.

All limits below first take eps down to zero for fixed D and then
D up to 6. Write N0 for the limiting integral of U_D^2. Its three
terms are the ordinary rough mass, twice the mixed term and the square
of C_D. The mixed term selects no small factors. Summing its nonempty
eligible subsets gives density -rho(r-1)/r and the unselected factors
supply omega(12-r). In the square mark three disjoint subsets: shared,
first only, second only. The shared subset has positive sign, the other
two have independent alternating signs. The 1/j! rule gives exactly
the product measures, with no extra binomial factors. The remaining
mass R is >=12-2D>0. Its density is q/eps up to an error smaller than
every power of eps. Indeed omega'(x)=(omega(x-1)-omega(x))/x for x>2,
so successive unit-interval derivative bounds decay factorially by
integrating over [x-1,x]. The limit is q by P*B(v)=qv_+ and B(v)=O(v+1).
The error absorbs the absolute subset costs O_D(eps^-3).

For shared small and large masses u,r integrate one exclusive part:

    L_eps(u,r) = integral M_eps^-(dy) M^-(dv)
                   1_{r+v>0} K_D(u+y,r+v).

Using (7), the convolution identities give L_eps/eps as the P_eps
average, with u replaced by u+z, of

    g(u,r) 1_{u+r<=D}                          if r>0,
    -integral_{0<v<=D-u} g(u,v) M(dv)           if r=0.

The latter subtracts the forbidden empty large subset. Both expressions
are bounded. The squared contribution is therefore the limit of
12 q integral (L_eps/eps)^2 eps M_eps(du) M(dr). Weak convergence
applies since the moving boundary has zero limiting measure, treating
the atom r=0 separately. The same bounded convergence applies as D
increases to 6. Put

    B1(v)=integral_0^{(v-1)_+} B(x) dx,
    B2(v)=integral_0^{(v-1)_+} (x+1)B(x) dx,
    G(v)=0.375 v_+ - 0.0175 (v-1)_+^2,   g0(u)=c+2eu.

B1 and B2 are the two truncated positive moments of M. At D=6 the
kernel is q[G(6-u-r)+eu(6-u-r)_+]. The resulting norm is

    N0 = B(11) - 24 integral_1^6 rho(r-1) q G(6-r) omega(12-r) dr/r
         + 12 q^2 integral_0^5 rho(u) [
             (g0(B-1)+eB1)^2 + g0^2(B-1) + 2e g0 B1 + e^2 B2 ] du, (8)

with B,B1,B2 in the square evaluated at 6-u. This includes the entire
r=0 contribution and the mixed term of the remaining square.

The one-eligible-position correction
------------------------------------
Let N1 denote the iterated upper limit of the mass of U_D^2 at k=1.
Write dS for the measure on all small lists, without a constraint on
their sum, namely sum_j product dx_i/x_i / j! on (0,1)^j. The empty
list has mass 1. Define

    Delta f(S) = sum_{I subset S} (-1)^|I| f(u_I),
    Uh(S) = Delta [v -> integral h(v+z) P(dz)](S).

Then integral |Uh|^2 dS <= integral |h|^2 dP. For h(u)=exp(-s u)
and another exponent t, the inner product on the left is
P_hat(s) P_hat(t) exp(integral_0^1 (1-exp(-sx))(1-exp(-tx)) dx/x)
= P_hat(s+t). Linearity and uniform polynomial approximation in
exp(-u) suffice for continuous functions on the compactified half-line.
For piecewise continuous functions with finitely many jumps and at
most polynomial growth, truncate and approximate at the jumps with
a uniform polynomial envelope. The forward averages converge at every
v because P has a density and finite moments. Fatou gives the inequality.

There can be at most one factor above D besides the sole eligible t,
since 2D+1>12. First suppose there is such a factor. Eliminating it
gives 12/(12-t-w) where w is the sum of the small list. This is <=12/D.
By (7) the coefficient is 1_{S empty} - Uh_t(S), where at D=6

    h_t(u)=1_{u+t<=6} [(c+2eu+et) B(6-t-u) + e B1(6-t-u)].

Use D in place of 6 before the limit. Its P-mean at 6 is qG(6-t).
Keep the empty list exactly and use the squared norm inequality on
nonempty lists (subtract the square at the empty atom). This gives

    L1 = integral_1^6 12(1-qG(6-t))^2 dt/[t(12-t)]
          + 2 integral_1^6 [integral h_t^2 dP - q^2 G(6-t)^2] dt/t.

A further positive correction is available for one small entry s.
The list is absent if t+s>=6 and otherwise has its exact Jacobian.
Deduct the following from L1:

    E1 = q^2 integral_{1<t<6, 0<s<1}
          [G(6-t)-G(6-t-s)-es(6-t-s)_+]^2
          [2 - 1_{t+s<6} 12/(12-t-s)] ds dt/(st).              (9)

For finite D the leading 2 is 12/D and the condition is t+s<12-D.
Extend the nonnegative small-list integrals to (0,1) before applying
the norm bound. For the deduction one may first restrict to s>eps.
Bounded convergence in the mean and Fatou for the deduction justify
the indicated limiting inequality.

If there is no factor above D, eliminate the eligible t=12-w. Then
12-D<w<11 and the density factor 12/t is <=12. Put r_b(v)=(v-b)_+.
Complement the selected small subset in (3). With b0=12-D the
coefficient, up to a common sign, is exactly

    q [(c+eD+e(w-b0)) Delta r_b0
       - e Delta (r_b0^2) - (e/2) Delta (r_{b0+1}^2)].

The first scalar in brackets is <=0.55. The functions
    a_b(u)=u-b-1+B(b-u)/q,
    d_b(u)=(u-b-1)^2-1/2-(2/q) integral_0^{(b-u)_+} B(x) dx
have forward P-averages r_b and r_b^2 by P*B and the first two moments.
Use the triangle inequality in L^2 and the preceding norm bound.
The P-norms are continuous in b near 6 and 7 by domination, so it
suffices to bound the two endpoints. The certificate gives
integral a_b^2 dP < 0.0000263 and integral d_b^2 dP < 0.0000918
at both. The all-small contribution is at most

    12 q^2 (0.55 sqrt(0.0000263) + 0.0525 sqrt(0.0000918))^2
       < 0.00005.                                             (10)

Three nonoverlapping deductions and conclusion
-----------------------------------------------
The rank-one prime list is in k=0 and contributes 1 to N0. Therefore
the iterated upper limit of (6) is at most

    (N0 - 1 + N1)/2 - R3/6 - R41/6 - R40/4.                   (11)

Indeed each list with k>=3 permits deduction (1/2 - 1/k)U_D^2.
R3 uses exactly three factors all eligible, R40 four all eligible,
and R41 four with one small and three eligible. These are the
integrals of U_6^2 on the indicated lists against nu at eps=0.
For lower sums fixed interior cells suffice, or apply Fatou as the
cutoffs disappear. No discarded list has a negative deduction.

For R3 the sum of any two factors exceeds 6, giving
    U_6=1-q sum_i G(6-x_i).

For R40 write x<y<z<w, m0=min(x,6-w), and let a_j be
|6-x-y|, |6-x-z|, |6-y-z|. Only singles and pairs occur. Opposite
pairs have opposite signed distance from 6, so exactly the three
positive-part pair terms G(a_j) remain, allowing zero at equality.
Since sum a_j=6-2m0 and sum (6-x_i)^2 - sum a_j^2=36, expansion gives
    U_6=1-q H4,
    H4=.410(6+2m0)-.0175[37+sum (1-a_j)_+^2-sum (x_i-5)_+^2].
For R41 write s<1<y<z<w, and use
    D0(r,s)=G(r)-G(r-s)-es(r-s)_+-G(s-r),
    U_6=-q sum_{v in {y,z,w}} D0(6-v,s).
The last term in D0 is the contribution of the complementary pair.
For 0<=r<=5 and 0<=s<=1, D0 increases to r=s and decreases afterwards
in either variable with the other fixed. For example on r>=s the
r derivative is G'(r)-G'(r-s)-es <= 0 and the s derivative is
G'(r-s)-e(r-2s) >= .375-.035*4-.035*5 > 0. On r<s use G'>0.
Thus lower bounds on rectangles need only four corner values.

The integer sums below certify
    N0 < 2.13591,  N1 <= L1-E1+.00005 < .65761-.00717+.00005,
    R3 > .02151, R41 > .06761, R40 > .19610.
The right side of (11) is < .829321667 < .82933. Cauchy-Schwarz in
(5)-(6), taking the positive part before squaring, proves (1).
For example fix D sufficiently near 6, take eta small depending on D,
then X large depending on both. Finally send D up to 6. The inequality
is uniform in tau>=0 since (A-tau)_+ is bounded. Together with (2)
this proves the stated sufficient condition.

What iteration controls in arithmetic coordinates
-------------------------------------------------
This separate upper estimate concerns the actual prime scores, and is
not an input to (1). It also specifies a limitation on this approach.

Fix integers K,B0>=1, an even Q0<=L^B0, and partition the n range into
disjoint intervals I=[U,U'] (half open at internal endpoints) with
sqrt(2)<=U'/U<=2. On each block and each unit class a0 mod Q0 one may
choose, at every prime l>z, up to K distinct residues beta mod l.
The choices may use the observed scores but are fixed across n,p in
that block and class. Set

    D_I = U X^(-1/2-sqrt(eta)/2) / 4.

Let H0 be the direct sum over blocks and classes of the spans of

    product_{l|d} 1_{n=beta_l mod l},                            (12)

for squarefree d<=D_I supported on primes >z, including d=1. Allow
every tuple of chosen residues and arbitrary coefficients. For example,
zero selects an actual divisor. Other choices can simultaneously mark
prime factors of fixed translates or fixed linear forms in n. A product
of tests remains in the span whenever the combined squarefree support
stays in budget, since inconsistent residue choices give zero.
Write Pi for weighted orthogonal projection in the actual row measure
mu. Then for every fixed A0>0, uniformly in these choices,

    ||Pi (Z-1)||_mu^2 <= O_{A0,K,B0}(eta^A0) + o_eta(1).          (13)

In particular this gives an upper bound on the variance after retaining
these arithmetic dimensions, even for normalized test functions with
unbounded, score-dependent expansion coefficients. The following proofs use Siegel-Walfisz (SW) for
polylogarithmic moduli in addition to the earlier inputs. The last
example uses the multiplicative large sieve for primitive characters,
in its usual (length + squared conductor) form, for example
https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/ .

Proof of (13). Write Vz=product_{l<=z}(1-1/l). Within a block and
class use mass m=Vz integral_I dn/(n t_n) / phi(Q0). The sum of the
masses is O(1/eta). By expansion the normalized products

    R_{d,beta} = product_{l|d} (l 1_{n=beta_l mod l}-1)/sqrt(l-1)

span the same space. In the uniform independent residue model products
of different supports are orthogonal. For a common support the Gram
matrix is a tensor product of matrices with diagonal 1 and off-diagonal
-1/(l-1). Its eigenvalues tend uniformly to 1 at fixed eta since there
are at most 1/eta primes, each >z, and K is fixed.

Here is the comparison with the true Gram matrix divided by m. For one
consistent congruence of squarefree modulus v with all factors above z,
ordinary sieving through z at level X^(1/48) gives normalized density
1/v with error

    O(delta_eta/v + R),  R = O(phi(Q0) X^(1/48)/(Vz U)),

where delta_eta <= exp(-c1 log(1/eta)/eta) for some absolute c1>0.
This is the dimension one fundamental lemma, or the linear sieve at
ratio 1/(48 eta). Integer rounding after partial summation accounts for
R. Combining divisibility expansions, the absolute error at d,f is
bounded by

    exp(O(1/eta)) [delta_eta gcd(d,f)/sqrt(df) + R sqrt(df)].

Indeed each pair of subproducts v|d, w|f has coefficient vw/sqrt(phi(d)
phi(f)) in magnitude. Its density is zero for an inconsistent pair and
1/lcm(v,w) otherwise. Use Schur weights 1/sqrt(d). The first row sum
is bounded using
    sum_{f<=D_I, P^-(f)>z} gcd(d,f)/f
       <= tau_div(d) product_{z<l<=D_I} (1-1/l)^(-1)
       << 2^(1/eta)/eta.
Here tau_div counts divisors and f is squarefree. At most K^(1/eta)
tuples per support enter. The second row sum is bounded by
exp(O_K(1/eta)) R D_I^2 = o_eta(1), since D_I^2/U <= U/X <= X^(-1/12).
Thus the true Gram matrices have smallest eigenvalue >=1/2 eventually.

Put f=Z-1. On every such class the ordinary upper bound on a congruence
v|d is <=2m/v for large X. By the bounded score and absolute expansion,
    |<f,R_{d,beta}>| <= C m 2^omega0(d) / sqrt(phi(d)),
where omega0 counts distinct prime factors. The Gram bound and the
normal equations bound the projection norm squared by twice the sum
of |<f,R>|^2/m. Using the last estimate on one factor, it suffices to
bound the sum over blocks, classes, d and tuples of

    (2^omega0(d)/phi(d)) sum_{v|d} v
             |sum_{n in class, n=beta mod v} mu_n f(n)|.        (14)

For the prime part of the inner sum fix p. The progression for pn+h
has modulus p Q0 v l0, with l0 a sieve divisor through z coprime to Q0
and <=X^(sqrt(eta)/4). This is below X^(1/2-sqrt(eta)/8) eventually.
If the class is nonreduced there is no prime, because the modulus is
smaller than X. The reduction conditions are (p a0+h,Q0)=1 and
(p beta_l+h,l)=1 for l|v. At odd l|l0, pn+h is h modulo l,
and the factor 2 is covered by Q0. The principal density
relative to Vz/(phi(Q0) v), after division by S, is on allowed p

    (1+o_eta(1)) (p v)/phi(p v) C(Q0),
    C(Q0) = product_{l|Q0, l>2} (l-1)/(l-2).

The ratio (p v)/phi(p v) tends uniformly to 1, including p|v.
For each fixed n, average log p over its interval by SW. Exactly
1/C(Q0) of the unit classes modulo Q0 are allowed. Additional forbidden
classes for l|v lose at most O_eta(L(1/z+1/N)) of the normalized sum
before multiplying by C(Q0), by counting integers. This remains o_eta(1).
One may interchange continuous lengths and the p sum in these main
terms. Thus they cancel the ordinary principal term with error
O(m/v) times an arbitrarily high power of eta plus o_eta(m/v).
For ordinary counts use the preceding integer sieve at level X^(1/48).
The total absolute principal cost in (14) is bounded by
    O(1/eta) product_{z<l<=max D_I}(1+4K/(l-1)),
a fixed power of 1/eta. The sieve errors at ratio 1/(4 sqrt(eta))
absorb it. For BV, remove Q0 from the specified modulus. Its remaining
small part determines l0, and there are O_eta(1) choices of p, then
v is determined. At fixed v the sum over the residual d/v, including
v/phi(d), is O_{eta,K}(1) by the same product bound, and all class
and block counts are polylogarithmic. Maximal BV and partial summation
therefore give an aggregate o_eta(1) in (14). This proves (13).

Why (13) does not bound the whole variance
------------------------------------------
The following comparison keeps the arithmetic positions. Let Lio(m)=(-1)^Omega(m), counting multiplicities,
and in the prime multiplier average replace lambda(m+h)/S by

    G*(m) = C(Q0) 1_{(m+h,Q0)=1} (1+Lio(m)).

The complete-product value is identical across all its representations.
It vanishes on prime m. It obeys the indicated local exclusions modulo
Q0. By SW, uniformly in the rough rows, the new score is
1-Lio(n)+O_{B0,A0}(L^(-A0)) for every A0. Its variance is therefore
M_eta + E(eta) + o_eta(1). It passes (13) even with the nonzero residues
and all their adaptive linear combinations. This last assertion concerns
the product model alone. It asserts neither a prime indicator nor
agreement with prime translates on additional tests.

Here are details for the projection assertion, to avoid assuming a
parity cancellation hypothesis. In (14) use f=Lio(n). Write v=v0 v1
where beta_l is zero on v0 and a unit on v1. Then n=v0 s, s is rough
through z and lies in one reduced class modulo Q0 v1. Its scale
T0=U/v0 is >=X^(1/2), and the modulus range satisfies
    Q0 D_I/v0 <= sqrt(T0) X^(-1/25)
for large X, by U<=X^(11/12). For fixed v0 we claim the signed rough
count of s, summed in maximum absolute discrepancy over those v1 from
its full signed count divided by phi(Q0 v1), has error O_{eta,H2}
(T0 L^(-H2)) for every fixed power H2. The assertion is uniform on
subintervals of the dyad of s, so partial summation is allowed.

For rank one use BV. At each larger fixed rank j<=1/eta, count ordered
prime products divided by j! with sign (-1)^j. The square-factor error
in a reduced class of modulus b' is
O(T0/(z b') + sqrt(T0)) by summing over squares, negligible in aggregate.
Removing nonunits from the complete principal count costs
O_eta(T0/z) before division by phi(b'). Separate one prime of size P0
and the product of the other primes of size R0 into intervals of ratio
1+L^(-H1), for an arbitrarily large fixed H1. Multiplicities are bounded
at fixed eta. Ambiguous product endpoints cost
O_eta(T0 L^(-H1)/b' + 1) per class by the integer count. There are
polylogarithmically many boxes and P0 R0 is comparable to T0, with
both factors at least a constant times z.

For a box use character orthogonality. Nonprincipal characters induced
by a conductor dividing Q0 are handled by SW on the prime variable,
removing the O_eta(1) primes dividing v1. Every remaining conductor r
contains a prime >z. Write b'=r k'. The character lift is enforced by
coprimality to k' on both variables, independent of r at fixed k'.
Use 1/phi(r k') <= 1/(phi(r) phi(k')). By Cauchy-Schwarz and the
multiplicative large sieve the sum over primitive characters with
r of size W, weighted by 1/phi(r), is at most
    O_eta(sqrt(P0 R0 (P0+W^2)(R0+W^2))/W).
Dividing by T0 leaves
    O_eta(1/W + 1/sqrt(P0) + 1/sqrt(R0) + W/sqrt(T0)),
a power saving. The sum of 1/phi(k') and the number of dyads are
polylogarithmic. This proves the discrepancy claim. The extra sums
over v0 cost at most a constant at fixed eta after normalizing by U,
since sum 1/v0 << 1/eta on this support. The remaining weights in
(14) are bounded at fixed eta as in the BV argument.

Finally the signed full count of s has local density
rho'(log(T0)/log(z))/log(z) up to o_eta(1/L), uniformly on these
dyads. This follows by the same finite ordered-prime integrations as
for the ordinary mass, using the inverse measure delta_0+d rho and
rescaling the exponent unit to log z. More precisely the count on a
subinterval equals its length times that density plus o_eta(T0/L).
Here log(T0)/log(z)>=1/(2 eta), so the density is O_{A0}(eta^A0/L)
for every A0 by the Dickman equation. Its total contribution in (14)
is negligible by the same polynomial bound. The projection argument
now proves (13) for this comparison model.

Consequently iterating linear combinations and products inside (12)
cannot yield an additive O(1) upper bound from (13) and the exchange
identity alone. By Pythagoras the missing quantity for actual primes
is ||(1-Pi)(Z-1)||_mu^2. A bound there needs information outside the
proved family, for example cancellation in a correlation of two actual
translated prime values with the same quotient. No such estimate is
assumed here.

Numerical conventions
---------------------
The integer grids enclose B and rho using the trapezoid rule for
their derivatives at mesh 1/n. Derivatives are taken from within
each open cell. There B<=1+x by induction, |B'|,|rho'|<=1 and
|B''|,|rho''|<=2. Hence the second derivative of either integrand
f(x-1)/x, x>1, has magnitude <= 2/x^1 + 2/x^2 + 2/x^2 <= 6.
The local error is <=7/(12n^3). Every kink is a mesh boundary,
and two extra units at scale H more than cover the local error.
Round the delayed trapezoid outwards with the correct subtraction
direction. Ordinary cumulative integrals use left and right rectangles.

All lower cells in three and four factors have total 12 and use the
largest permitted denominator in each coordinate. Unordered ties and
cell edges have zero measure. Dropped cells have nonnegative integrand.
The one-small correction also drops cells crossing t+s=6. q is enclosed
by the signed Euler-Maclaurin remainders for harmonic numbers and two
Taylor polynomials. Printed decimals, when truncated, are for display.
The rational comparisons and exact integer totals are authoritative.
"""

from array import array
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
from random import Random

N = 60_000
H = 10**13
SCALE = 10**8
QLO = 56_145_948
QHI = QLO + 1
q = QLO * (H // SCALE)
Q = QHI * (H // SCALE)


def check(condition, label):
    """Keep checks active even when Python is run with -O."""
    if not condition:
        raise ArithmeticError(label)


def up(a, b):
    return -(-a // b)


def decimal(x, digits=16):
    x = F(x)
    sign = "-" if x < 0 else ""
    n = abs(x.numerator) * 10**digits // x.denominator
    return f"{sign}{n // 10**digits}.{n % 10**digits:0{digits}d}"


def report(label, x):
    print(f"{label:32s} {decimal(x)}", flush=True)


def gamma_bounds():
    """For m=64 enclose log m + gamma, then m times its negative exponential."""
    m = 64
    lo = (sum(F(1, i) for i in range(1, m + 1))
          - F(1, 2*m) + F(1, 12*m*m) - F(1, 120*m**4))
    hi = lo + F(1, 252*m**6)

    def polynomial(x, order):
        value = F(1)
        for i in range(order, 0, -1):
            value = 1 - x * value / i
        return value

    check(0 < lo < hi < 5, "Euler-Maclaurin interval")
    check(F(QLO, SCALE) < m * polynomial(hi, 35), "lower q")
    check(m * polynomial(lo, 36) < F(QHI, SCALE), "upper q")


def grids():
    """An array('q') stores bounded nodes only. Operations use Python integers."""
    check(7*H < 24*N**3 and H % SCALE == 0, "grid scales")
    B, b, P, p = [array("q", [H]) * (N+1) for _ in range(4)]
    for j in range(N+1, 11*N+1):
        k = j-N
        div = 2*j*(j-1)
        B.append(B[-1] + up(j*B[k-1] + (j-1)*B[k], div) + 2)
        b.append(b[-1] + (j*b[k-1] + (j-1)*b[k]) // div - 2)
        if j <= 6*N:
            P.append(P[-1] - (j*p[k-1] + (j-1)*p[k]) // div + 2)
            p.append(max(0, p[-1] - up(j*P[k-1] + (j-1)*P[k], div) - 2))
    check(all(0 <= l <= u for l, u in zip(p, P)), "Dickman enclosure")
    check(all(H <= l <= u for l, u in zip(b, B)), "B enclosure")
    # Y,y bound integral_0^x B, and Y2 bounds integral_0^x (1+v) B(v) dv.
    Y, y, Y2 = [array("q", [0]) for _ in range(3)]
    for j in range(1, 7*N+1):
        Y.append(Y[-1] + up(B[j], N))
        y.append(y[-1] + b[j-1] // N)
        Y2.append(Y2[-1] + up((N+j)*B[j], N*N))
    return B, b, P, p, Y, y, Y2


def original_constants(B, b, P):
    """J subtracts a nonnegative integral. Bound it above to bound J below."""
    I = [0]
    for i in range(5*N):
        I.append(I[-1] + up(P[i], N))
    integral = sum(up(N * B[i+1]**2 * I[(i+2)//2], H**2 * (N+i)**2)
                   for i in range(10*N))
    J = F(b[11*N] - H - integral, H)
    A = F(2*(b[5*N] - P[5*N]) - B[11*N] + H, H)
    check(A > F("0.9992715") and J > F("1.2326302"), "A and J")
    report("A lower", A)
    report("J lower", J)
    return A, J


def G_num(j, n):
    """400 n^2 G(j/n)."""
    return 150*n*max(j, 0) - 7*max(0, j-n)**2


def norm_terms(B, b, P, p, Y, Y2):
    """Bound (8) and the two one-dimensional terms in L1."""
    eg = 7*H // 200
    cross = square = empty = mean_square = 0
    check(Q * G_num(5*N, N) < H * 400*N*N, "1-qG is nonnegative")
    for i in range(5*N):
        # u from i/N to (i+1)/N, r=t=1+u. Lower bound qG(6-t).
        low = q * G_num(5*N-i-1, N) // (400*N*N)
        cross += N*p[i+1]*low*b[10*N-i-1] // (H**2*(N+i+1)*(11*N-i))
        bb = B[6*N-i] - H
        g0 = up((33*N + 14*(i+1))*H, 200*N)
        j = 5*N-i
        z = ((g0*bb + eg*Y[j])**2
             + H*(g0*g0*bb + 2*eg*g0*Y[j] + eg*eg*Y2[j]))
        square += up(P[i]*z, N*H**4)
        empty += up(12*N*(H-low)**2, H*(11*N-i-1)*(N+i))
        mean_square += low*low // (H*(N+i+1))
    total = F(B[-1] - 24*cross + up(12*Q**2*square, H**2), H)
    check(total < F("2.13591"), "unallocated norm")
    report("N0 upper", total)
    return total, empty, mean_square


def ramp_bounds(B, b, P, Y, y):
    """Bound (10) for both b=6 and b=7 using v=b-u for u<b."""
    first = second = 0
    for i in range(7*N):
        # rho(b-v) <= rho(max(0,6-v)). Bound |a_b|, |d_b| on the cell.
        j = max(0, 6*N-i-1)
        a = max(up((N+i+1)*H, N) - b[i]*H//Q,
                up(B[i+1]*H, q) - (N+i)*H//N)
        d = max(up((N+i+1)**2*H, N*N) - H//2 - 2*y[i]*H//Q,
                up(2*Y[i+1]*H, q) + H//2 - (N+i)**2*H//(N*N))
        first += up(P[j]*Q*a*a, H**3*N)
        second += up(P[j]*Q*d*d, H**3*N)

    # u>=b, u-b in [j,j+1]. rho(6+j)<=rho(6)/7^j by its integral equation.
    # After j=34 both polynomial/geometric summands have ratio below 1/4.
    def tail(term):
        check(term(36) * 4 < term(35), "tail ratio at start")
        return F(Q*P[-1], H*H) * (sum(term(j) for j in range(35))
                                    + F(4, 3)*term(35))

    a2 = F(first, H) + tail(lambda j: F((j+1)**2, 7**j))
    d2 = F(second, H) + tail(lambda j: F((2*(j+1)**2 + 1)**2, 4*7**j))
    check(a2 < F("0.0000263") and d2 < F("0.0000918"), "ramp norms")

    def sqrt_hi(r):
        z = isqrt(r.numerator*H*H // r.denominator) + 1
        check(F(z*z, H*H) > r, "upper square root")
        return F(z, H)

    cost = 12*F(Q, H)**2 * (F(".55")*sqrt_hi(F(".0000263"))
                             + F(".0525")*sqrt_hi(F(".0000918")))**2
    check(cost < F(".00005"), "all-small mass")
    report("all-small upper", cost)
    return cost


def large_factor_bound(B, P, Y, empty, mean_square, m=2000):
    """Upper rectangles on 0<=u, 1<=t, u+t<=6 for the positive term in L1."""
    check(N % m == 0, "compatible 2D mesh")
    h = N // m
    s = 0
    denom = 200*m
    V = [B[i*h] for i in range(5*m+1)]
    U = [7*m*Y[max(0, i-m)*h] for i in range(5*m+1)]
    for i in range(5*m):
        # u=i/m, t=1+j/m at the lower corner. Use upper u,t in g.
        # For B, B1 use the largest allowed argument. Include crossing cells.
        w = 0
        C = 40*m + 14*i + 21
        for j in range(5*m-i):
            k = 5*m-i-j
            Z = (C + 7*j)*V[k] + U[k]
            w += Z*Z // (m+j) + 1
        s += P[i*h]*w
    pos = up(Q*s, denom**2*H**3*m)
    total = F(empty + 2*(pos-mean_square), H)
    check(total < F("0.65761"), "one-large-factor bound")
    report("L1 upper before deduction", total)
    return total


def rank3_and_correction(n=500):
    """Two-dimensional lower sums for R3 and the single-small correction (9)."""
    den = 400*n*n
    G = lambda j: G_num(j, n)
    total = count = 0
    for i in range(n, 4*n):
        for j in range(max(i+1, 6*n-i), (12*n-i-3)//2+1):
            k = 12*n-i-j
            h = G(6*n-i-1) + G(6*n-j-1) + G(6*n-k)
            m = max(0, QLO*h//den - SCALE)
            total += 12*n*m*m // ((i+1)*(j+1)*k)
            count += 1
    check((count, total) == (686_000, 215_186_274_370_836), "rank 3 audit")
    r3 = F(total, SCALE**2)
    check(r3 > F(".02151"), "R3 lower sum")
    report("R3 lower", r3)
    s = 0
    for i in range(n, 6*n):
        for j in range(n):
            u = 6*n-i-j
            h = G(6*n-i-1) - G(u) - 14*(j+1)*max(u, 0)
            m = max(0, QLO*h//den)
            if u <= 0:
                s += 2*m*m // ((i+1)*(j+1))
            elif u >= 2:
                s += 2*(u-2)*m*m // ((i+1)*(j+1)*(6*n+u-2))
    check(s == 71_720_168_766_748, "single-small audit")
    deduction = F(s, SCALE**2)
    check(deduction > F(".00717"), "E1 lower sum")
    report("E1 lower", deduction)
    return r3, deduction


def rank4(n=200):
    """R41 and R40. The dependent fourth coordinate lies in [(l-3)/n,l/n]."""
    den = 400*n*n

    def D0(r, s):
        return (G_num(r, n) - G_num(r-s, n) - 14*s*max(0, r-s)
                - G_num(s-r, n))

    def minima(r, i, width):
        return min(D0(z, s) for z in (r, r+width) for s in (i, i+1))

    # Upper (1-|6-x-y|)_+^2 and lower (w-5)_+^2, scaled by n^2.
    deficits = [max(0, n-max(6*n-k-2, k-6*n, 0))**2 for k in range(12*n+1)]
    losses = [max(k-3-5*n, 0)**2 for k in range(12*n+1)]
    totals = [0, 0]
    counts = [0, 0]
    for i in range(3*n):
        rough = int(i >= n)
        if not rough:
            a = [minima(6*n-k-1, i, 1) for k in range(6*n)]
            b = [minima(6*n-k, i, 3) for k in range(6*n+1)]
        subtotal = rows = 0
        for j in range(max(i+1, n), (12*n-i)//3+1):
            common = (i+1)*(j+1)
            for k in range(max(j+1, 6*n-i-j), (12*n-i-4-j)//2+1):
                l = 12*n-i-j-k
                if rough:
                    # Drop any additional favorable individual losses.
                    h = (164*n*(6*n + 2*min(i, 6*n-l))
                         - 7*(37*n*n + deficits[i+j] + deficits[i+k]
                              + deficits[j+k] - losses[l]))
                    m = max(0, QLO*h//den - SCALE)
                else:
                    m = max(0, QLO*(a[j]+a[k]+b[l])//den)
                subtotal += 12*n*m*m // (common*(k+1)*l)
                rows += 1
        totals[rough] += subtotal
        counts[rough] += rows
    check(counts == [23_378_989, 22_246_561], "rank 4 cells")
    check(totals == [676_134_601_686_350, 1_961_074_280_285_887], "rank 4 audit")
    r41, r40 = (F(v, SCALE**2) for v in totals)
    check(r41 > F(".06761") and r40 > F(".19610"), "rank 4 lower sums")
    report("R41 lower", r41)
    report("R40 lower", r40)
    return r41, r40


def audit_subsets():
    """Check the analytical shortcuts against (3), without integral evaluation."""
    n = 120
    rng = Random(414)
    G = lambda j: G_num(j, n)

    def signed_subsets(xs):
        for size in range(len(xs)+1):
            for group in combinations(xs, size):
                yield (-1)**size, sum(group)

    def direct(xs):
        # C_D / q times 400 n^2, D=6.
        small = [x for x in xs if x < n]
        eligible = [x for x in xs if n < x < 6*n]
        return sum(a*b*(G(6*n-u-r) + 14*u*max(0, 6*n-u-r))
                   for a, u in signed_subsets(small)
                   for b, r in signed_subsets(eligible) if r)

    counts = [0, 0, 0]
    for _ in range(30_000):
        i, j, k = sorted(rng.sample(range(1, 12*n), 3))
        xs = sorted([i, j-i, k-j, 12*n-k])
        x, y, z, w = xs
        if n in xs or y <= n or w >= 6*n:
            continue
        if x > n:
            deficit = sum(max(0, n-abs(6*n-u-v))**2
                          for u, v in combinations(xs[:3], 2))
            deficit -= sum(max(0, u-5*n)**2 for u in xs)
            val = -164*n*(6*n + 2*min(x, 6*n-w)) + 7*(37*n*n+deficit)
        else:
            val = -sum(G(r)-G(r-x)-14*x*max(0, r-x)-G(x-r)
                       for r in (6*n-u for u in xs[1:]))
        check(val == direct(xs), "rank 4 subset expansion")
        counts[int(x < n)] += 1
    for _ in range(250):
        xs = [rng.randrange(1, n) for _ in range(rng.randint(7, 14))]
        w = sum(xs)
        if not 6*n < w < 11*n:
            continue
        val = sum(sign*((150*n+14*(w-6*n))*max(0, v-6*n)
                        - 14*max(0, v-6*n)**2 - 7*max(0, v-7*n)**2)
                  for sign, v in signed_subsets(xs))
        check(direct(xs+[12*n-w]) == (-1)**(len(xs)+1)*val,
              "complement on a smooth list")
        counts[2] += 1
    check(min(counts) > 0, "all audit families represented")
    print("Subset audit counts", counts, flush=True)


def main():
    gamma_bounds()
    audit_subsets()
    B, b, P, p, Y, y, Y2 = grids()
    A, J = original_constants(B, b, P)
    total, empty, mean_square = norm_terms(B, b, P, p, Y, Y2)
    smooth = ramp_bounds(B, b, P, Y, y)
    one_large = large_factor_bound(B, P, Y, empty, mean_square)
    r3, deduction = rank3_and_correction()
    r41, r40 = rank4()
    bound = (total-1+one_large-deduction+smooth)/2 - (r3+r41)/6 - r40/4
    rounded = ((F("2.13591")-1+F(".65761")-F(".00717")+F(".00005"))/2
               - (F(".02151")+F(".06761"))/6 - F(".19610")/4)
    target = F(".82933")
    check(0 < bound < rounded < target, "allocated norm")
    check(J-target > F(".40330"), "improvement over J")
    check(A > F(".9992715") and F(".9992715")**2/target > F("1.204"),
          "sufficient threshold")
    report("allocated norm upper", bound)
    report("rounded upper", rounded)
    report("J - .82933 lower", J-target)
    report("threshold lower", F(".9992715")**2/target)
    print("PASS: all rational inequalities and integer audits")


if __name__ == "__main__":
    main()
