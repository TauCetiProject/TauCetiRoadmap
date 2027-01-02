# Roadmap: Zeros off the critical line in the Selberg class

**Summary.** The Selberg class contains a function $F$ of degree $25$ with real
Dirichlet coefficients and a conjugate pair of zeros $z,\bar z$ satisfying
$1/2<\Re z<1$ and $\Im z>0$.
This gives a negative answer to the generalized Riemann hypothesis for the full Selberg class.

The result is unconditional. At every prime $p$ the Euler factor is
$1/D_p(p^{-s})$, where $D_p$ is a polynomial of degree $25$ with all its
roots on the unit circle, counted with multiplicity.

If $\zeta$ has a zero in $1/2<\Re s<1$, then $\zeta^{25}$ has the required
pair. Otherwise an integrated Perron formula supplies the primes for a
construction of entire functions in the Selberg class. The argument works
in either case without deciding the Riemann hypothesis for $\zeta$.

For each sufficiently large integer $N$, the construction sets the Dirichlet
coefficient equal to $-1$ at $N^9$ primes just above $N^{16}$. Gu's radial
Fourier method [Gu] gives a correction at larger primes that enforces the
functional equation. The resulting function satisfies the uniform estimate

$$
F_N(s)=\zeta(25s)(1-N^{9-16s})+O(N^{-5/2})
$$

on the rectangle $11/20\le\Re s\le23/40$, $|\Im s|\le3$.
Rouché's theorem gives exactly one zero, counted with multiplicity,
in each open disc of radius $1/(16\log N)$ centered at
$9/16+2\pi i j/(16\log N)$ with $j\in\mathbb Z$ and $|2\pi j|\le32\log N$.
The central disc gives a real zero. The discs for $j=\pm1$ give the nonreal pair.

Mathlib supplies Dirichlet series, uniqueness of their coefficients and the
Mellin transform. Tau Ceti's L-functions library supplies the completed zeta
function, its meromorphic continuation library gives uniqueness of germs,
and its conformal mapping library supplies Rouché's theorem.

Layer 0 defines membership, Euler factors and the prime estimate. Layer 1
treats the two cases for $\zeta$. Layers 2 and 3 construct the coefficients
and the radial correction. Layer 4 proves the functional equation and
continues the series. Layer 5 proves the uniform approximation. Layer 6
counts the zeros and combines the two cases.

## Conventions

Write $s=\sigma+i\tau$. On positive real bases use $x^s=\exp(s\log x)$ with real
logarithm. Coefficients are indexed by naturals, with value zero at zero. Series start
at one. Primes range over `Nat.Primes`. For the Euler factors in §0.3 the logarithmic
coefficient at $p^k$ includes the factor $1/k$. Complex conjugation is `conj`.

Use the full Selberg class [D, Definition 2.1], with strictly positive gamma
slopes as in [KP, §1] and [H, §1]. A factor of slope zero that is a finite
nonzero constant can be absorbed into the phase of the functional equation.
A gamma argument identically equal to a pole is excluded. The empty gamma
product is one. The Selberg degree is twice the sum of the slopes. The degree
of the Euler denominator is a separate assertion. No primitivity or automorphy
assumption is imposed.

In the construction $N$ tends to infinity through natural numbers, $N\ge2$.
All statements about sufficiently large $N$ use `Filter.atTop`. Constants in the
uniform approximation are chosen before $N$, the point in the rectangle and the disc
index. Bounds used only for the finite order of a single function may depend on $N$.
[H] numbers the six original pages. [G] numbers the pages of the accompanying guide.

## Layer 0: Membership, local factors and the prime estimate

### 0.1 A common set of witnesses

Define membership for $F:\mathbb C\to\mathbb C$, sequences $a,b$ and real degree $d$.
Expose projections, an introduction theorem, and the existential predicate on $F$
obtained by quantifying $a,b,d$. Require all of the following [D, §§2–3] [G, p. 3].

1. Set $a(0)=0$ by convention and require $a(1)=1$. For each $\varepsilon>0$
   there is a constant $C_\varepsilon>0$ such that
   $|a(n)|\le C_\varepsilon n^\varepsilon$ for all $n\ge1$.
   For $\sigma>1$ the series $\sum_{n\ge1}a(n)n^{-s}$ converges absolutely
   to $F(s)$. Express this using `LSeriesHasSum a s (F s)`.
2. $F$ is meromorphic on the plane and holomorphic away from $1$. There are
   $m,k\in\mathbb N$, $A>0$ and an entire $H$ with
   $H(s)=(s-1)^m F(s)$ off $1$ and $|H(s)|\le\exp(A(1+|s|)^k)$ everywhere.
3. There exist $r\in\mathbb N$, $Q>0$, real $\lambda_j>0$, complex $\mu_j$
   with $\Re\mu_j\ge0$, and $\omega\in\mathbb C$ with $|\omega|=1$ such that
   $d=2\sum_{j=1}^r\lambda_j$ and the completion satisfies

   $$
   \Lambda(s)=Q^s F(s)\prod_{j=1}^r\Gamma(\lambda_j s+\mu_j),
   \qquad \Lambda(s)=\omega\overline{\Lambda(1-\bar s)}.
   $$

   Both sides of the functional equation are meromorphic and agree on a
   punctured neighborhood of **every** point. Values assigned at poles play no role.
4. $b$ vanishes outside $p^k$ for primes $p$ and $k\ge1$. There are $\theta<1/2$
   and $C>0$ with $|b(n)|\le Cn^\theta$ for $n\ge1$. For $\sigma>1$ require
   `LSeriesSummable b s` and $F(s)=\exp(\sum_{n\ge1} b(n)n^{-s})$. This fixes
   the logarithm by its absolutely convergent series, without choosing a
   pointwise principal branch.

Reindex both absolutely convergent series by $n+1$ for $n\ge0$. Prove uniqueness
of $a$ from agreement on a right half-plane and deduce $F(s)\ne0$ for $\sigma>1$
from the exponential identity.
Derive invariance under changing $F(1)$ and uniqueness off $1$ from a common series.
Show equivalence of the growth clause for entire $H$ with the existence of a real
order bound in the sense of ZerosOfLFunctions §0.1, expanding it as
$H(s)=O(\exp(|s|^B))$ at infinity for every $B$ above that bound. Use compactness on
the remaining disc and enlarge the exponent to a natural number.

*Needs:* Mathlib `LSeriesHasSum`, `LSeries.eq_of_LSeries_eventually_eq`, `Meromorphic`,
`Asymptotics.IsBigO` and `Complex.Gamma`, Tau Ceti `TauCeti.eq_of_meromorphic_of_eqOn_halfPlane`.

**Check.** The function $1$ with $a$ the convolution identity, $b=0$, $m=r=0$,
$Q=\omega=1$ has degree zero. The identically zero function fails normalization
and the exponential identity. A real shift of the variable moving a pole away from
$1$ fails the continuation clause.

### 0.2 Completion and zeros

Prove that the reciprocal archimedean factor is entire and nonzero at $1$.
Use its isolated zeros to pass from the equation at regular points of both sides
to equality of punctured germs, including at the exceptional points. Prove that for
$\sigma>0$ each gamma argument has positive real part, so all gamma factors there
are holomorphic and nonzero. On $0<\sigma<1$, prove that $F$ and its completion have
the same zeros with the same orders [G, pp. 3, 11]. Derive reflection of strip zeros
in the critical line. For real coefficients derive $F(\bar s)=\overline{F(s)}$ off
the pole by uniqueness, and everywhere for an entire representative.

*Needs:* §0.1, Mathlib `Complex.Gamma_ne_zero_of_re_pos`,
`Complex.differentiable_one_div_Gamma` and `meromorphicOrderAt`.

**Check.** Reflection takes $z$ to $1-\bar z$. For $\Re z>1/2$ this cannot supply the
second zero $\bar z$ on the same side of the line. That step uses real coefficients.

### 0.3 Euler factors with parameters of modulus one

For $m\in\mathbb N$ and a table $|\alpha_{p,j}|=1$ indexed by primes and
$j\in\mathrm{Fin}(m)$, set

$$
D_p(X)=\prod_j(1-\alpha_{p,j}X),\qquad
b(p^k)=\frac{1}{k}\sum_j\alpha_{p,j}^k\quad(k\ge1)
$$

and set $b$ to zero elsewhere. Prove that $D_p$ has degree $m$, constant term
one and roots $\alpha_{p,j}^{-1}$ with repetitions. Prove $|b(p^k)|\le m/k$.
Expand each $D_p^{-1}$ as a formal power series at zero and extend its coefficients
multiplicatively to $a$ with $a(1)=1$. Bound $|a(p^k)|$ by $(k+1)^m$ by counting
tuples. For every $\varepsilon>0$, absorb this into $p^{k\varepsilon}$ at large
primes using $k+1\le 2^k$ for $k\ge1$. Bound the supremum of the ratio separately at
each of the finitely many remaining primes.

For $\sigma>1$ prove absolute convergence, `HasProd` of $D_p(p^{-s})^{-1}$ with
value $\operatorname{LSeries}(a,s)$, and equality of this value with
$\exp(\operatorname{LSeries}(b,s))$. Sum the convergent power series at
$\alpha_{p,j}p^{-s}$ before exponentiating. Prove that real polynomial coefficients
give real $a$. Package the extra local condition using the same $a,b$ as in §0.1.
[H, §4] [G, pp. 9, 14, 18].

*Needs:* §0.1, Mathlib `PowerSeries.invOfUnit`, `Nat.factorization`,
`ArithmeticFunction.IsMultiplicative`, `LSeries` and `HasProd`.

**Check.** Taking every parameter equal to $1$ gives $(1-X)^m$ and $b(p^k)=m/k$.
In particular $b(p^2)=m/2$. Requiring distinct roots loses the example for $m>1$.

### 0.4 The short-interval prime estimate

Let $P$ be the assertion that some constants $c>0$ and $x_0\ge2$ satisfy

$$
\pi(x+x^{4/5})-\pi(x)\ \ge\ c\,x^{4/5}/\log x
\qquad\text{for every real }x\ge x_0,
$$

where $\pi(y)$ counts primes at most $y$ [H, (1)]. Prove the equivalent
formulation used in §2.1. For each such $x$ there exists a finite set $S_x$
of primes in $(x,x+x^{4/5}]$ with $|S_x|\ge c\,x^{4/5}/\log x$. For the
forward implication take all primes in that interval. Conversely, bound the
cardinality of $S_x$ by the difference of the prime counts at the two floors.

The preprint obtains $P$ unconditionally from [GM, Corollary 1.3] with
$y=x^{4/5}$ and $\varepsilon=1/10$, since $17/30+1/10<4/5<0.99$.
The archived Lean theorem for the family of entire functions takes $P$ as
a hypothesis [Z, `construction_from_short_intervals`]. For the unconditional
existence theorem, §1.4 proves $P$ in the only case in which it is needed.
Layers 2–5 use $P$ without the zero-free hypothesis.

*Needs:* Mathlib `Nat.primeCounting`, `Nat.floor`, `Finset.Ioc` and `Filter.atTop`.

**Check.** At a prime integer lower endpoint the count excludes that prime. It
includes a prime at the upper endpoint. The constant $c$ is fixed before $x$.

## Layer 1: The two zeta cases

### 1.1 The pole and the first case

Use Mathlib's `riemannZeta`. Let $Z(1)=1$ and $Z(s)=(s-1)\zeta(s)$ elsewhere.
Prove it entire using the residue. Establish on $\sigma>0$

$$
I(s)=\int_1^\infty(\lfloor x\rfloor-x)x^{-s-1}\,dx,\qquad
|I(s)|\le1/\sigma,\qquad Z(s)=s(1+(s-1)I(s)).
$$

Use partial summation on $\sigma>1$ and analytic continuation. Bound $Z$ by
$5(1+|s|)^2$ for $\sigma\ge1/4$. For $\sigma\le1/4$ use the functional equation
at $1-s$, gamma recurrence and the integral bound for $\Gamma(2-s)$ outside the
unit disc to give $|Z(s)|\le\exp(C(1+|s|)^2)$ globally [G, p. 14].

Match the zeta completion to `riemannZetaData`, with $Q=\pi^{-1/2}$, one slope
$1/2$, shift zero and phase one. For each integer $m\ge1$ prove membership of
$\zeta^m$ with degree $m$, entire pole removal $Z^m$, $m$ copies of this gamma
factor, $Q=\pi^{-m/2}$ and all local parameters one. Identify $a$ with the
$m$-fold Dirichlet convolution of the positive-index constant sequence one.

Given a zero of $Z$ with $\sigma>1/2$, exclude $1$ and $\sigma\ge1$. Exclude real
$s$ in the remaining interval by $|(s-1)I(s)|\le(1-s)/s<1$. Choose the zero or
its conjugate in the upper half-plane and show the pair persists for $m=25$.

*Needs:* §§0.1–0.3, Mathlib `riemannZeta_ne_zero_of_one_le_re`, `riemannZeta_one_sub`,
`ArithmeticFunction.LSeriesHasSum_mul`, Tau Ceti `TauCeti.LFunctions.riemannZetaData`.

**Check.** Classically $\zeta$ has a pole at $1$ and
$\lim_{s\to1}(s-1)\zeta(s)=1$. In Lean, substituting $s=1$ directly into
`(s - 1) * riemannZeta s` gives zero because `riemannZeta` is a total function.
The analytic extension must use $Z(1)=1$. The local denominator $(1-X)^{25}$
has one distinct root, of multiplicity 25.

### 1.2 A logarithmic derivative on a closed strip

Assume $Z(s)\ne0$ for $\sigma>1/2$. For $D=Z'/Z$, prove
$|D(\sigma+it)|\le C(1+|t|)^{1/2}$ uniformly for $11/20\le\sigma\le2$.
Bound $|Z(2+it)|$ below by a positive constant using absolute convergence of the
Euler logarithm. On $|w|<3/2$ take the holomorphic logarithm of
$Z(2+it+w)/Z(2+it)$ that vanishes at zero. Use the growth estimate in §1.1 to bound
its real part. Apply Borel–Carathéodory on the disc of radius $3/2$ to control
the logarithm on $|w|\le59/40$, then Cauchy's derivative estimate on circles of
radius $1/40$ centered at points of $|w|\le29/20$. Identify the von Mangoldt
series with $1/(s-1)-D(s)$ on $\sigma>1$ [G, p. 15].

*Needs:* §1.1, Mathlib `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`,
`Mathlib.Analysis.Complex.BorelCaratheodory` and `Mathlib.Analysis.Complex.CauchyIntegral`.

### 1.3 Integrated Perron inversion

For $x>1$ let $R_1(x)=\sum_{1\le n\le x}\Lambda_{\rm vM}(n)(x-n)$, where
$\Lambda_{\rm vM}$ is the von Mangoldt function. Put $\kappa(s)=1/(s(s+1))$ and
$I_c(f)=(2\pi)^{-1}\int_{\mathbb R} f(c+it)\,dt$. Prove for $c\ge11/20$ and $y>0$
that $I_c(y^s\kappa(s))=\max(1-1/y,0)$ by Fourier inversion of
$\mathbf{1}_{u>0}(e^{-cu}-e^{-(c+1)u})$ at $u=\log y$.

Interchange the series and integral at $c=2$ by summability of integrated norms.
Under the zero-free hypothesis of §1.2, derive

$$
R_1(x)=x I_2\big((1/(s-1)-D(s))x^s\kappa(s)\big)
      =(x-1)^2/2+O(x^{31/20}).
$$

Evaluate the pole term by $\kappa(s)/(s-1)=(\kappa(s-1)-\kappa(s))/2$.
Shift only the $D$ term to $11/20$. Its integrand is bounded by
$C x^\sigma(1+|t|)^{-3/2}$, giving absolute convergence and vanishing horizontal
integrals [G, p. 16].

*Needs:* §1.2, Mathlib `MeasureTheory.Integrable.fourierInv_fourier_eq`,
`MeasureTheory.hasSum_integral_of_summable_integral_norm` and rectangular Cauchy integration.

**Check.** The integrated kernel is continuous at the endpoint $y=1$ and has value
zero. The summand at the endpoint $n=x$ also vanishes.

### 1.4 From zero-freeness to prime counts

Under the hypothesis of §1.2 prove $P$ with $c=1/16$ [G, p. 17]. Set $h=x^{4/5}$,
$\psi(y)=\sum_{n\le y}\Lambda_{\rm vM}(n)$ and $\vartheta(y)=\sum_{p\le y}\log p$.
Since $31/20<8/5$, the error in §1.3 is eventually at most $h^2/32$ in absolute
value throughout $[x,x+h]$. The quadratic main term has second difference $h^2/4$
at spacing $h/2$. Bound the two increments of $R_1$ using the nonnegative
von Mangoldt weights to obtain

$$
\frac{h^2}{8}\le R_1(x+h)-2R_1(x+h/2)+R_1(x)
\le \frac h2\bigl(\psi(x+h)-\psi(x)\bigr).
$$

Thus $\psi(x+h)-\psi(x)\ge h/4$. The total von Mangoldt weight of prime powers
$p^k$ with $k\ge2$ in the interval is bounded by
$\psi(x+h)-\vartheta(x+h)\le2\sqrt{x+h}\log(x+h)\le h/8$ eventually.
Each prime in the interval contributes at most $2\log x$ to the remaining
increment of $\vartheta$, which is at least $h/8$. The prime count is therefore
at least $h/(16\log x)$. Deduce $P$ also from Mathlib's `RiemannHypothesis` by
proving it implies the zero-free hypothesis.

*Needs:* §0.4, §§1.1–1.3, Mathlib `Chebyshev.psi`, `Chebyshev.theta`,
`Chebyshev.abs_psi_sub_theta_le_sqrt_mul_log` and `RiemannHypothesis`.

## Layer 2: Prime blocks and Euler coefficients

### 2.1 Arithmetic of the windows

Assume $P$. For every sufficiently large $N$ put $Y=N^{25}$, $R=N^{-1}$ and
$r_n=n^{1/25}/N^2$ for $n\ge1$. Let $S$ be the first $N^9$ primes in
$(N^{16},N^{16}+N^{64/5}]$. Prove existence, the initial segment property, and
$p<Y<pq$ for all $p,q\in S$, including $p=q$. Prove
$\sum_{p\in S}p^{-3/5}\le N^{-3/5}$.

For $r\ge R$ set $x=(N^2r)^{25}$ and take **all** primes in $(x,x+x^{4/5}]$ as
$W(r)$. For $r<R$ set $W(r)=\varnothing$. Uniformly for $r\ge R$, prove
$|W(r)|\ge4x^{3/5}$ and, for $p\in W(r)$,
$p>Y$ and $0\le r_p-r\le r x^{-1/5}$. Indeed $x\ge Y$, and the bound in $P$
dominates $4x^{3/5}$ eventually [H, (1)–(2), §3] [G, p. 5].

*Needs:* §0.4, Mathlib `Finset`, `Real.rpow` and
`isLittleO_log_rpow_atTop`.

**Check.** $r_Y=R$. Averaging applies at equality and selects only primes strictly
above $Y$. The block $S$ is disjoint from every averaging window.

### 2.2 An Euler factor with prescribed first coefficient

For real $t$ put $P_t(X)=1-tX+tX^{24}-X^{25}$. This degree-$25$ denominator
is anti-reciprocal, since $X^{25}P_t(1/X)=-P_t(X)$ for $X\ne0$. Prove that for
$|t|\le1$ all its roots lie on the unit circle. Indeed, if $|X|<1$, the identity

$$
|1-tX|^2-|X-t|^2=(1-t^2)(1-|X|^2)
$$

gives $|1-tX|\ge|X-t|$. A root would also satisfy $1-tX=X^{24}(X-t)$.
This is impossible because $1-tX\ne0$ and $|X|^{24}<1$. This argument includes
$t=\pm1$. Inversion excludes exterior roots. Factor $P_t$ over $\mathbb C$ in
the normalization of §0.3.

For **arbitrary** real $t$, use $P_t(0)=1$ to form the formal power series
$1/P_t(X)=\sum_{k\ge0} A_k(t)X^k$. Suppress $t$ in the recurrence

$$
A_0=1,\qquad A_k=tA_{k-1}-tA_{k-24}+A_{k-25}\quad(k\ge1),
$$

with negative subscripts zero. For real parameters $t_p$, construct the real
multiplicative coefficients $a_t$ using prime factorization and prove the prime
power formula, $a_t(p)=t_p$, and dependence only on primes dividing the index
[H, §§3–4] [G, p. 9].

*Needs:* §0.3, Mathlib `Polynomial`, `PowerSeries.invOfUnit_mul` and
`Nat.factorization_mul_of_coprime`.

**Check.** $P_0=1-X^{25}$, $P_{-1}=(1+X)(1-X^{24})$, and
$P_1=(1-X)(1+X^{24})$. The first two cases determine the signs in the model.

### 2.3 The nonlinear remainder in weighted coordinates

Use the space of real sequences on positive integers with finite weighted norm
$\sum_{n\ge1} n^{-3/5}|y_n|$. The coordinates $x_n=n^{-3/5}y_n$ identify it
isometrically with real $\ell^1$ on the positive integers. If indexed by
naturals, extend by $x_0=0$. Prove coordinate recovery, completeness, and that
projection onto any nonempty set of positive indices has norm one.

For $c\in\ell^1$ supported on primes set $t_p=p^{3/5}c_p$,
$A(c)_n=n^{-3/5}a_t(n)$ and $U(c)=A(c)-e_1-c$, where $e_1$ is the first
coordinate vector. Prove on $\|c\|_1\le1/8$ that $A(c)\in\ell^1$,
$\|A(c)\|_1\le500/437$, $U(c)$ is supported on composites,
$\|U(c)\|_1\le21/1000$, and $U$ is $1/3$-Lipschitz [H, (6)] [G, p. 9].

Write $A(c)=e_1+L_c A(c)$. For $n>1$ take its least prime divisor $p$. In
$(L_c f)_n$ use the terms of §2.2 at $n/p$, $n/p^{24}$ and $n/p^{25}$ when
integral, with weights $c_p,-c_p p^{-69/5},p^{-15}$ respectively. Set
$(L_c f)_1=0$. Each map $n\mapsto(p,n/p^j)$ is injective for its fixed exponent
$j$. Estimate finite partial sums first. With $\delta=2^{-13}$ and $\eta=1/25000$
the operator norm is at most $(1+\delta)/8+\eta<b_0=63/500$.

Bound $\|A(c)-A(c')\|_1$ by $(1+\delta)(1-b_0)^{-2}\|c-c'\|_1$.
To estimate $U$, cancel the prime coordinates in the recurrence before
taking norms. In $U(c)=L_c(A(c)-e_1)+(L_c e_1-c)$ the last parenthesis contains
only the terms at $p^{24}$ and $p^{25}$. Its Lipschitz constant is at most
$\delta$, since the term at $p^{25}$ is independent of $c$. This gives

$$
\operatorname{Lip}(U)\le
\delta+(1+\delta)\big((1-b_0)^{-2}-1\big)<1/3.
$$

*Needs:* §2.2, Mathlib `lp`, `Memℓp`, `Nat.minFac` and finite partial sums of
nonnegative series.

**Check.** A sequence supported at a single sufficiently large prime can have norm
$1/8$ and $|t_p|>1$. The recurrence must work before the roots are known to
have modulus one. Also $U(0)_{p^{25}}=p^{-15}$, since $P_0(X)=1-X^{25}$.

## Layer 3: A radial correction on Gaussian tests

### 3.1 Sampling and averaging

For each $N$ as in §2.1 let $E$ be the continuous real dual of the space of all
bounded real functions on $(0,\infty)$ with the supremum norm. Tests are actual
functions, so evaluation at a single radius is well defined. Using positive radii
amounts to restricting the tests in [Z, `Testing.lean`] to the radii used here.
Define
$Vx=\sum_{n\ge1}x_n\delta_{r_n}$, where $\delta$ is evaluation. Let $d_p(r)$ be
$(N^2r)^{15}p^{-3/5}/|W(r)|$ on $p\in W(r)$ and zero elsewhere. Define
$(D\mu)_p=\mu(d_p)$ and set other coordinates to zero. This $D$ acts on
functionals and is local to the construction.

Prove $\|V\|,\|D\|\le1$, $\operatorname{supp}(D\mu)\subseteq\{p>Y:p\text{ prime}\}$,
$DVe_1=0$ and $p^{3/5}|(D\mu)_p|\le\|\mu\|/4$. For each $r$ the column has sum
at most one. Test finite sums against their coordinate signs to pass the norm bound
to arbitrary $\mu\in E$. For a bounded test $f$ with $f(r_n)\to0$, prove
$(VD\mu)(f)=\mu(r\mapsto\sum_p d_p(r) f(r_p))$ by uniform convergence, bounding
the tail by the supremum of omitted node values [G, pp. 5, 7].

*Needs:* §§2.1, 2.3, Mathlib `ContinuousLinearMap`, `lp` at exponent infinity and
`HasSum`.

**Check.** At a point evaluation $D\delta_r$ is precisely the column at $r$.
The interchange for general $\mu$ uses a norm limit. Bounded functionals on this
space need not be countably additive measures.

### 3.2 A single radius and a difference of radii

For $t>0$ put $g_t(y)=y^{15}e^{-\pi t y^2}$ and
$h_t(r)=t^{-25/2}e^{-\pi r^2/t}$. Construct, for one absolute $B>0$, functionals
in $E$ taking the following values simultaneously for every $t>0$ [G, p. 7]
[H, Lemma 2.1].

- For $r>0$, value $r^{15}h_t(r)$ on $g_t$, with norm at most $Br^5$.
- For $0<r\le u\le2r$, value $r^{15}(h_t(r)-h_t(u))$ on $g_t$, with norm at
  most $Br^4(u-r)$.

For $v\ge0$, use the odd-dimensional recurrence starting with $J_0(v)=2\cos(2\pi v)$,
$H_0(v)=2\sin(2\pi v)$ and setting
$J_{k+1}=vH_k$, $H_{k+1}=(2k+1)H_k/(2\pi)-vJ_k$.
Prove $H'_k=2\pi J_k$, $H_k(0)=0$ and the Gaussian moment
$\int_0^\infty J_k(v)e^{-\pi t v^2}\,dv=t^{-k-1/2}e^{-\pi/t}$ by integration by
parts. Establish $|J_{12}|+|vJ'_{12}|\ll\min(v^{24},v^{13})$ by induction.

For $v>0$ and $1\le a\le2$ set $q_a(v)=v^{-15}a^{-24}J_{12}(av)$. Bound $q_1$ and
$(q_1-q_a)/(a-1)$ for $a>1$ by a constant times $\min(1,v^{-2})$.
For bounded continuous $f$, integrate $r^5q_1(v)f(v/r)$ and
$r^5(q_1-q_{u/r})(v)f(v/r)$ over $0<v<\infty$ with respect to $dv$. Evaluate
on $g_t$ and use the real Hahn–Banach theorem to extend both functionals to
all bounded tests with the same norm bounds.

*Needs:* §3.1, Mathlib `Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform`,
integration by parts, the mean value theorem and `exists_extension_norm_eq`.

**Check.** The pair estimate gives the zero functional for $u=r$. Subtracting two
independent single-radius extensions would give no factor of $u-r$.

### 3.3 Transposition and inversion

The operator construction follows [Gu, Lemma 2.2, p. 4]. Its degree-$25$
bounds are given in [Gu, Lemma A.2, pp. 13–14]. Taking Gu's scale parameter
$L_{\mathrm{Gu}}=N^2$ gives $r_n=n^{1/25}/N^2$, $R=N^{-1}$ and $Y=N^{25}$.
Here the Fourier identity is expressed on Gaussian tests [G, p. 7].

Write $(J\mu)(t)=\mu(g_t)$ and define $(\mathcal F f)(t)=t^{-25/2}f(1/t)$
on functions of $t>0$. Prove $\mathcal F^2=\mathrm{id}$. For $0<r<R$ use
the first functional of §3.2. For $r\ge R$ average the second over $u=r_p$
for $p\in W(r)$. For these functionals
$k_r$ prove $\sup_r\|k_r\|\le BN^{-5}$, since
$r^4(r_p-r)\le N^{-10}$ in the second case. Define
$(K\mu)(f)=\mu(r\mapsto k_r(f))$. Prove

$$
\|K\|\le BN^{-5},\qquad JK\mu=\mathcal F J(\mu-VD\mu).
$$

Use §3.1 on Gaussian tests for the second identity. For all sufficiently large $N$
the bound is at most $1/64$. Solve $\mu+K\mu=Vx$ by contraction and prove linearity
and uniqueness of the solution. Put $Tx=-D\mu$. Establish

$$
\|\mu\|,\|Tx\|_1\le(64/63)\|x\|_1,\qquad
\|Te_1\|_1\le1/63,\qquad p^{3/5}|(Tx)_p|\le\|x\|_1/2.
$$

Prove both identities

$$
V(x+Tx)=(1-VD)\mu+K\mu=(1-VD)Vx+VDK\mu.
$$

The first implies invariance of $JV(x+Tx)$ under $\mathcal F$. The second
bounds the error in a truncated Mellin integral [H, (3)–(5)] [G, p. 7].

*Needs:* §§3.1–3.2, §2.1, Mathlib `ContractingWith.fixedPoint` and
`ContinuousLinearMap.comp`.

## Layer 4: The fixed point and the completed function

### 4.1 Construct a single sequence

Assume $P$ and take $N$ sufficiently large. Let $v_p=-p^{-3/5}$ on $S$, zero
elsewhere. On the closed ball of radius $1/10$ in the subspace supported on primes
above $Y$ put $x(u)=e_1+v+U(v+u)$. Prove that $u\mapsto T x(u)$ preserves this
ball and is a contraction. Use $\|v\|_1\le1/40$ and prove the two inequalities

$$
1/63+(64/63)(1/40+21/1000)<1/10,\qquad (64/63)/3=64/189<1.
$$

At the unique fixed point set $c=v+u$, $t_p=p^{3/5}c_p$. Show $|t_p|\le1$ using
$(1+1/40+21/1000)/2<1$ on the tail. Recover $a=a_t$ from
$A(c)=x(u)+Tx(u)$ and prove that its normalized Gaussian transform is invariant.
Use §0.3 and §2.2 to get the series, local factors, Ramanujan estimates and
logarithmic coefficients for this same $a$ [H, §3.2] [G, p. 9].

*Needs:* §§2.1–2.3, §3.3, §0.3, Mathlib `ContractingWith.exists_fixedPoint'`.

**Check.** At a prime at most $Y$, $a(p)=-1$ on the block and $0$ off it.
The bound on the weighted norm alone cannot prove $|t_p|\le1$.

### 4.2 Mellin continuation and finite growth

For these coefficients define $\Theta(t)=\sum_{n\ge1}a(n)e^{-\pi t r_n^2}$ for
$t>0$. Prove local uniform convergence, exponential decay for $t\ge1$ with
rate $\pi/(2N^4)$, and $JV(A(c))(t)=N^{-30}\Theta(t)$. Invariance gives
$\Theta(t)=t^{-25/2}\Theta(1/t)$. Deduce rapid decay at zero. Form a `WeakFEPair`
with both functions equal to $\Theta$, weight $25/2$, sign one and both
constant terms zero. The vanishing constant terms give `IsStrongFEPair`.

Put $A_N(s)=(N^4/\pi)^{25s/2}\Gamma(25s/2)$. Show that
$s\mapsto\mathcal M\Theta(25s/2)$ is entire, agrees with
$A_N(s)\sum_{n\ge1} a(n)n^{-s}$ for $\sigma>1$ and equals

$$
\Lambda_N(s)=\int_1^\infty \Theta(t)
  \big(t^{25s/2}+t^{25(1-s)/2}\big)\,\frac{dt}{t}
$$

on the whole plane. Prove $\Lambda_N(s)=\Lambda_N(1-s)$ and
$\Lambda_N(\bar s)=\overline{\Lambda_N(s)}$. Define $F_N=\Lambda_N\cdot(1/A_N)$,
using the entire reciprocal of $A_N$. Show agreement with the series, the
meromorphic functional equation and finite growth. To prove the growth bound,
estimate the split integral on $|s|\le H$, $H\ge2$, by $\exp(C_N(1+H)^2)$
using the real gamma integral, and prove
$|1/\Gamma(z)|\le\exp(2|z|+|z|^2)$ by Euler's finite products and passage to the
limit. Conclude membership with $m=0$ in the pole-removal clause, one slope $25/2$,
shift zero, $Q=(N^4/\pi)^{25/2}$ and $\omega=1$ [H, §4, (7)] [G, p. 11].

*Needs:* §4.1, §§0.1–0.2, §3.3, Mathlib `mellin`, `WeakFEPair`,
`IsStrongFEPair.hasMellin`, `IsStrongFEPair.differentiable_Λ`,
`hasSum_mellin` and `Complex.GammaSeq_tendsto_Gamma`.

**Check.** At a pole of the gamma factor, $\Lambda_N=A_N F_N$ is an equality
of meromorphic germs. The split integral supplies the value of the analytic
continuation there.

## Layer 5: A uniform approximation

### 5.1 Cutting the Mellin integral

Assume $P$. For the family of §4.2 work on the closed rectangle
$\mathcal B=\{11/20\le\sigma\le23/40,\ |\tau|\le3\}$. Define

$$
G_s(r)=\int_1^\infty e^{-\pi t r^2}
   \big(t^{25s/2}+t^{25(1-s)/2}\big)\,\frac{dt}{t}\qquad(r>0).
$$

Prove uniformly that $|A_N(s)|\asymp N^{50\sigma}$ and $r^{15}|G_s(r)|\ll1$.
Use the real and imaginary parts of $N^{30}r^{15}G_s(r)/A_N(s)$ to define a
continuous real-linear map $E\to\mathbb C$. Prove its value on $V(A(c))$ is
$F_N(s)$ by summability of the integrated norms. Apply it to the second
decomposition in §3.3, with $x=x(u)$ from §4.1.

The $VDK\mu$ contribution is $O(N^{25-50\sigma})$. Below $Y$, $x_n=A(c)_n$
and the averaging column vanishes. For $n\ge Y$ and $p\in W(r_n)$, prove
$|G_s(r_n)-G_s(r_p)|\ll N^{10+25\sigma}n^{-3/5}$ by bounding the change of
the Gaussian before integration, using $r_p^2-r_n^2\le3r_n^2 n^{-1/5}$.
Sum against the recovered coefficients of $x$ and divide by $A_N(s)$ for the
error $O(N^{10-25\sigma})$. Prove the resulting uniform cutoff [H, Lemma 5.1]
[G, p. 11],

$$
F_N(s)=A_N(s)^{-1}\sum_{1\le n<Y}a(n)G_s(r_n)+O(N^{-5/2}).
$$

*Needs:* §§4.1–4.2, §§3.1, 3.3, §2.1, Mathlib `Real.Gamma` and
`MeasureTheory.hasSum_integral_of_summable_integral_norm`.

**Check.** At the left endpoint the two exponents are $-5/2$ and $-15/4$.
The estimate must hold uniformly on the moving circles. A pointwise bound
with no control of the constant as $s$ varies would be insufficient.

### 5.2 Sparse support and comparison with zeta

For every complex-valued function $f$ on positive integers prove the exact identity

$$
\sum_{1\le n<Y}a(n)f(n)=\sum_{1\le k<N}f(k^{25})
  -\sum_{p\in S}\ \sum_{\substack{k\ge1\\pk^{25}<Y}} f(pk^{25}).
$$

Outside the block and below $Y$ the local denominator is $1-X^{25}$.
Since $pq>Y$ for all $p,q\in S$, each $n<Y$ has at most one prime factor
from $S$, counted with multiplicity.
Prove disjointness and unique indexing as well as equality of sums.

Complete both gamma integrals down to zero and bound the added integrals. After
normalization the error in replacing $G_s(r_n)/A_N(s)$ by $n^{-s}$ is at most
$C N^{50(1-2\sigma)}n^{-(1-\sigma)}$ for $n<Y$. The sparse identity gives a
total $O(N^{-16/5})$ error. For extending the two sums to infinity extract
$n^{-12/25}\le N^{-12}$ when $n\ge Y$ and use
$25(\sigma-12/25)\ge7/4$. The combined tail is bounded by

$$
\zeta(7/4)\,N^{-12}\big(1+N^{9-16(\sigma-12/25)}\big)=O(N^{-4}).
$$

Finally use
$0\le\log p-16\log N\le N^{-16/5}$ on $S$ and $|s|\le4$ to obtain
$\sum_{p\in S}p^{-s}=N^{9-16s}+O(N^{-3})$.

Prove the joint statement [H, Proposition 5.2] [G, p. 13]. Assuming $P$, there
exists $C>0$ such that for every sufficiently large $N$ there exists a single
$F_N$ with all conclusions of §4.2 and

$$
\forall s\in\mathcal B,\qquad
\left|F_N(s)-\zeta(25s)(1-N^{9-16s})\right|\le C N^{-5/2}.
$$

*Needs:* §5.1, §§2.1–2.2, §4.1, Mathlib `riemannZeta` in its half-plane
of absolute convergence, finite sums and real power estimates.

**Check.** The exponents $9-16\sigma$ at the two real endpoints are $1/5$ and
$-1/5$. Prove the corresponding negative and positive signs of $F_N$ there for
large $N$. A plus sign in the model would lose the sign change.

## Layer 6: Zero counts and the unconditional conclusion

### 6.1 Exactly one zero counted with multiplicity in each disc

Assume $P$. For $L=\log N\ge10$ and integers $j$ with $|2\pi j|\le32L$, put

$$
s_j=\frac9{16}+\frac{2\pi i j}{16L},\qquad
D_j=\{s:|s-s_j|<1/(16L)\}.
$$

The radius is at most $1/160$. The horizontal distance from each center to
either vertical edge of $\mathcal B$ is $1/80$. Also $|\Im s_j|\le2$, and the spacing
of consecutive centers is $2\pi$ times the radius. Deduce that the closures
$\overline{D_j}$ are pairwise disjoint and contained in the interior of $\mathcal B$.

Since $\Re(25s)>1$ throughout $\mathcal B$, the function $s\mapsto\zeta(25s)$
is holomorphic and nonvanishing on a neighborhood of the rectangle. Set
$b=\min_{s\in\mathcal B}|\zeta(25s)|>0$. With $w=16L(s-s_j)$ the
remaining model factor is $1-e^{-w}$. Its only zero for $|w|\le1$ is simple
at zero, and its boundary norm is at least $3-e>0$ by the exponential series.

Choose $N$ sufficiently large that §5.2 applies, $L\ge10$ and
$CN^{-5/2}<b(3-e)$. Then $|F_N-M_N|<|M_N|$ on every $\partial D_j$,
where $M_N(s)=\zeta(25s)(1-N^{9-16s})$. This strict inequality excludes
boundary zeros. Apply Rouché's theorem (`TauCeti.rouche`) to conclude that
$F_N$ has exactly one zero in $D_j$, counted with multiplicity. Equivalently,
there is a unique $z_j\in D_j$ with $F_N(z_j)=0$, and $F_N'(z_j)\ne0$.

The same $F_N$ works for **all** allowed $j$. Conjugation preserves $D_0$,
so uniqueness forces its zero to be real. It exchanges $D_1$ and $D_{-1}$.
For $z\in D_1$ one has $\Im z>(2\pi-1)/(16L)>0$, giving a nonreal conjugate
pair. All these real parts are strictly between $11/20$ and $23/40$.
State the family theorem for every sufficiently large $N$ under $P$ and
deduce the version under ordinary RH from §1.4 [H, Theorem 1.1 and §5]
[G, pp. 13–17].

*Needs:* §5.2, §4.2, §1.4, Tau Ceti `TauCeti.rouche`, Mathlib
`riemannZeta_ne_zero_of_one_le_re`, `Metric.ball` and `meromorphicOrderAt`.

**Check.** A double zero satisfies uniqueness of location. It fails the derivative
test. The discs $D_1$ and $D_{-1}$ are exchanged by conjugation and miss the real
axis because $2\pi>1$.

### 6.2 Eliminate the case distinction

Prove unconditionally that there exist $F,a,b,z$ with membership of degree $25$
from §0.1, real Dirichlet coefficients, local parameters of modulus one as
in §0.3 with $m=25$, and

$$
\frac12<\Re z<1,\qquad \Im z>0,\qquad F(z)=F(\bar z)=0.
$$

Split on the existence of a zero of $Z$ with real part greater than $1/2$. Apply
§1.1 if one exists. Otherwise apply §1.4, choose one sufficiently large $N$ in
§6.1 and take the pair from $D_{\pm1}$. Within each branch, a single table
$(\alpha_{p,j})$ determines both the Euler product and its logarithmic
coefficients, with $|b(n)|\le25$. Derive a statement
expanded entirely into Mathlib terms, including the regularity and nonvanishing
of the gamma factors at the pair [G, pp. 1, 18] [Z, `Review.expanded`].

Deduce the negation of the universal assertion of [D, Conjecture 2] for the full
class. Quantify over all degrees and members with no requirement of real
coefficients or local parameters of modulus one. Prove equivalence of
the conclusions $\Re z=1/2$ and $\exists t\in\mathbb R,\ z=1/2+it$, and state
the negation in both forms [Z, `Paper.degree25_counterexample` and `Paper.not_GRH`].

*Needs:* §§0.1–0.3, §1.1, §1.4, §6.1, Mathlib `Complex.ext`.

**Check.** In the first branch $\zeta^{25}$ has a pole of order 25 at one and
its zero multiplicities are divisible by 25. Neither simplicity nor entireness
is a conclusion of this section.

## Scope and ownership

This roadmap covers the Selberg-class interface, Euler factors with parameters
of modulus one, the integrated estimate under the zero-free hypothesis, the
radial construction, the model comparison and the two zero theorems.
Its endpoint is existential.
A numerical witness, a proof of ordinary RH, a general zero-density theorem,
primitivity, and the unconditional family via a separate short-interval theorem
are outside scope.

[LFunctions](../LFunctions/README.md) treats the completed records with standard
real and complex gamma shifts. Use its zeta instance. Arbitrary positive slopes
and an arbitrary positive $Q$ in the Selberg definition require a separate
interface. [ZerosOfLFunctions](../ZerosOfLFunctions/README.md) treats zeros and
explicit formulas for other families and excludes the Selberg class from its
scope. Its order convention is the comparison in §0.1. The hypotheses here
do not import any Dirichlet GRH result. The integrated kernel of §1.3 has a
different endpoint value from the truncated Perron kernel in
[ArithmeticDirichletSeries](../../Completed/ArithmeticDirichletSeries/README.md).

## Exact supplier contracts

### From Mathlib

- `Mathlib.NumberTheory.LSeries.Basic` and `.Injectivity` supply
  `LSeriesHasSum`, `LSeriesSummable`, `LSeriesHasSum_iff` and
  `LSeries.eq_of_LSeries_eventually_eq`. The latter identifies coefficients at
  positive indices when both abscissae of absolute convergence are strictly
  below $+\infty$ and the series agree for all sufficiently large real arguments.
  The value $-\infty$ is allowed. Absolute convergence at $2$ and agreement on
  $x>1$ suffice.
- `ArithmeticFunction.LSeriesHasSum_mul` handles convolution powers.
  `PowerSeries.invOfUnit` handles the formal inverse before imposing $|t_p|\le1$.
  `Nat.factorization` and the Euler product for multiplicative functions pass
  from prime powers to global coefficients.
- `riemannZeta`, `completedRiemannZeta`, `riemannZeta_one_sub`,
  `riemannZeta_ne_zero_of_one_le_re`, the residue at one and the von Mangoldt
  logarithmic derivative supply the zeta identities. `Chebyshev.psi`,
  `Chebyshev.theta` and their prime-power error bound supply the two counts.
- `lp`, `ContinuousLinearMap`, `exists_extension_norm_eq` and
  `ContractingWith` supply the sequence space, transposition, norm-preserving
  extension and complete-space fixed point arguments.
- Fourier inversion, the Fourier transform of a Gaussian, `mellin`,
  `WeakFEPair`, `IsStrongFEPair` and `hasSum_mellin` supply inversion, the initial
  moment, analytic continuation and equality with the Dirichlet series.
  In [Z], built with Mathlib v4.28.0, `StrongFEPair` bundles the data that
  the current interface expresses as a `WeakFEPair` satisfying `IsStrongFEPair`.
  `Meromorphic` and punctured neighborhoods express continuation identities.

### From Tau Ceti

- `TauCeti.Analysis.Meromorphic.Continuation` supplies
  `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane` and
  `TauCeti.eq_of_meromorphic_of_eqOn_halfPlane` for germ and regular-point
  uniqueness. Apply them with both continuations meromorphic.
- `TauCeti.NumberTheory.LFunctions.Data.RiemannZeta` supplies
  `TauCeti.LFunctions.riemannZetaData`. Compare its degree-one gamma factor
  $\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)$ and functional equation,
  using `AnalyticLFunctionData.HasFunctionalEquation.eventuallyEq`.
- `TauCeti.rouche` in `TauCeti.Analysis.Complex.Conformal.Rouche` from the
  completed [ConformalMapping roadmap](../../Completed/ConformalMapping/README.md)
  supplies equality of disc zero counts for analytic functions under strict
  boundary domination. Apply it to the model and $F_N$ with the bound in §6.1.

## References

- **[D]** Anup B. Dixit, [On the Selberg Class of L-Functions](https://pazuki.perso.math.cnrs.fr/index_fichiers/RMSLNS-Vol-26.pdf#page=31),
  Definition 2.1, §3 and Conjecture 2. Use the normalization in the conventions above.
- **[KP]** Jerzy Kaczorowski and Alberto Perelli,
  [On the structure of the Selberg class, VII](https://doi.org/10.4007/annals.2011.173.3.4),
  §1, pp. 1397–1398, for the gamma slopes and the definition of degree.
- **[GM]** Larry Guth and James Maynard,
  [New large value estimates for Dirichlet polynomials](https://arxiv.org/abs/2405.20552),
  Corollary 1.3, the short-interval estimate cited in [H, §2.1].
- **[Gu]** Qiyuan (Alex) Gu, [Counterexamples to Selberg's orthogonality conjectures](https://hexagonmath.org/2612.02573v1),
  Hexagon 2612.02573v1 (2026). See [Lemma 2.2, p. 4](https://hexagonmath.org/pdf/2612.02573v1#page=4)
  for the radial correction and [Appendix A, Lemma A.2, pp. 13–14](https://hexagonmath.org/pdf/2612.02573v1#page=13)
  for the three bounds on the correction operator in degree $25$.
- **[H]** [Zeros off the critical line in the Selberg class](https://doi.org/10.5281/zenodo.25378276),
  Zenodo v2, 18 December 2026. The original preprint dated 16 December is reproduced
  on the even pages 2–12 of [G]. Its §2.1 takes the prime estimate from [GM].
- **[G]** [Formalization guide](https://zenodo.org/records/25378276/files/SelbergZeros-Guide.pdf?download=1),
  from [H], especially pp. 3–13 for the construction and pp. 14–17 for the auxiliary argument
  that supplies the prime estimate inside the zero-free case.
- **[Z]** [Lean project](https://zenodo.org/records/25378276/files/SelbergZeros-Project.zip?download=1)
  and [single-file source](https://zenodo.org/records/25378276/files/SelbergZerosFull.lean?download=1)
  in the same deposit. Declaration names above are relative to `SelbergZeros`.
  The source gives a proof route. The mathematical statements here specify the targets.
