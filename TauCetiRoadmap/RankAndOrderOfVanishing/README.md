# Roadmap: rank and order of vanishing

**Summary.** For an elliptic curve `E` over `ℚ`, the rank part of the conjecture of Birch and
Swinnerton-Dyer says that the rank of the Mordell–Weil group `E(ℚ)` equals the order of vanishing of
`L(E, s)` at `s = 1`. This roadmap states that equality in two exact forms, those of a machine-written
manuscript and its formal library, and relates them to the predicates the library already has. The
*meromorphic rank statement*, defined over every number field, asks for a meromorphic continuation of
the L-series of a Weierstrass curve whose order at `1` is the rank. The *internal rank statement*
asks, for an elliptic curve over `ℚ`, for exactly one entire function with the Euler product of `E`
over the rational primes, whose order of vanishing at `1` is a natural number equal to the rank of
`E(ℚ)` as a cardinal.

The headline theorems are these.

- *The bridge.* For every sequence `a : ℕ → ℂ`, point `z₀` and natural number `n`: if a function
  meromorphic on `ℂ` agrees with the Dirichlet series of `a` on a right half-plane and has order `n`
  at `z₀`, then so has every analytic continuation of the series to a connected open set that
  contains `z₀` and meets its half-plane of absolute convergence, and every continuation to a convex
  open set that contains `z₀` and a right half-plane. When the series has an entire extension, the
  three readings coincide, the convex one taken with a half-plane on which the series converges
  absolutely. Hence, for every elliptic curve over `ℚ`, the meromorphic rank statement implies the
  library's weak Birch–Swinnerton-Dyer predicate, and, given modularity and the Mordell–Weil theorem,
  the two rank statements and the weak predicate are equivalent.
- *Modularity in coefficient form.* For every elliptic curve `E` over `ℚ` there are a level `N` and
  a weight-two cusp form on `Γ₀(N)` whose Fourier coefficients are the Dirichlet coefficients of
  `L(E, s)`, with integer traces satisfying the Hasse bound, the bad primes exactly those dividing
  `N`, and the form an eigenvector of the Fricke involution.
- *An effective count of primes.* If `ζ` has no zero with `Re s > σ`, where `1/2 ≤ σ < 1`, then
  `abs(θ(y) − y) ≤ C·y^σ·(1 + log y)²` for every `y ≥ 1`, with one constant `C`.
- *The rank equality from two joint statements.* Assume the count of primes at `σ = 1/2`. Assume
  that, given it, every `E` satisfies `rank E(ℚ) ≤ ord_(s=1) L(E, s)` together with a radial bound
  on the logarithmic derivative of its L-function near `1`; and that, given these bounds for every
  `E`, modularity in coefficient form and the count, a short Weierstrass model over `ℤ` whose
  L-function vanishes to order `a > 0` at `1` always has `a` independent rational points. Then every
  `E` satisfies the internal and the meromorphic rank statements and the weak predicate. The count at
  `σ = 1/2` follows from the Riemann hypothesis, which GeneralizedRiemannHypothesisFromWindowBounds
  states as a theorem; with it, the first assumption is discharged.

The roadmap proves no unconditional rank statement. Its two joint statements are the formal
library's, here under further hypotheses and with the zero-free clause of the first in an
equivalent form; the first contains the Riemann hypothesis for `L(E, s)` and
`rank ≤ order`, the second `order ≤ rank`. The manuscript and a companion manuscript assert them;
this roadmap assumes them as hypotheses of its rank equality and proves neither, so the Riemann
hypothesis for `L(E, s)` enters it only through the first. Its Checks use the rank equality where
the literature proves it: in analytic rank at most one, by the theorem of Gross, Zagier and
Kolyvagin, and for single curves of higher analytic rank, such as 389a1 and 5077a1, curve by curve.

It rests on EllipticCurveModularity (the attached newform, every local factor, the entire completed
L-function), on EllipticCurvePeriodsAndModularParametrizations (the Euler product over the primes of
a number field, convex continuations, the weak statement over a number field), on Tau Ceti's weak
Birch–Swinnerton-Dyer predicate and continuations of L-series, and on
RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds (prime
counts under a zero-free half-plane, the Riemann hypothesis).

Below, Layer 1 compares three readings of the order of a Dirichlet series at a point; Layer 2 builds
the L-functions of `E` and the two rank statements and compares them with the library's predicates;
Layers 3 and 4 prove modularity in coefficient form and the count of primes; Layer 5 states the
radial bound and the two joint statements, from which Layer 6 deduces the rank equality.

## Conventions

- **Curves and fields.** `K` is a number field and `W : WeierstrassCurve K`; `E : WeierstrassCurve ℚ`
  with `[E.IsElliptic]`. An elliptic curve over `ℚ` always means such an `E`.
- **Points and ranks.** `E(ℚ)` is Mathlib's group `E.toAffine.Point`, the point at infinity
  included; `W(K)` likewise (its group law uses decidable equality on `K`, which the formal
  statements carry as an instance). The rank `rk(E) = Module.rank ℤ E(ℚ)` is a cardinal, and
  `frk(E) = Module.finrank ℤ E(ℚ)` is a natural number: it is `rk(E)` when `rk(E)` is finite and `0`
  otherwise. Points `P₁, …, P_m` are *independent* when the family is `ℤ`-linearly independent,
  equivalently when no combination with a nonzero integer coefficient vector has finite order. A
  family containing a torsion point is never independent.
- **The L-series.** `L(E, s)` and `L(W, s)` are Mathlib's `WeierstrassCurve.LSeries`, the Dirichlet
  series of the integer coefficients `a_n` of `WeierstrassCurve.LFunction`. It is a `tsum`, with value
  `0` wherever the series is not absolutely summable; for an elliptic curve it is absolutely summable
  on `Re s > 3/2` (2.1). The statements below read an L-series on its half-plane of absolute
  convergence, except where they say that they use the value `0` outside it (1.1, the reading
  (V_τ) of 1.2 for `τ < σ_a(a)`, and the Checks that exhibit that value). `σ_a(a)` is Mathlib's
  `LSeries.abscissaOfAbsConv a`, an element of `[−∞, +∞]`.
- **Local polynomials over `ℚ_p`.** For a prime `p`, `P_p(E, T)` is Mathlib's local polynomial of
  `E.baseChange ℚ_[p]` over `ℤ_[p]`: `1 − a_p T + p T²` at good reduction, `1 − T`, `1 + T` and `1` at
  split multiplicative, nonsplit multiplicative and additive reduction. Its Euler factor at `s` is
  `P_p(E, p^(−s))^(−1)`.
- **Euler products and L-functions.** A function `f : ℂ → ℂ` *has the Euler product of `E`* if for
  every `s` with `Re s > 3/2` the family `p ↦ P_p(E, p^(−s))^(−1)` over the primes has product `f(s)`
  in the sense of Mathlib's `HasProd`. An *L-function of `E`* is an entire function (Mathlib
  `Differentiable ℂ`) with the Euler product of `E` (2.2).
- **Orders.** `ord(f, z)` is Mathlib's `analyticOrderAt f z ∈ ℕ ∪ {∞}` and `mord(f, z)` its
  `meromorphicOrderAt f z ∈ ℤ ∪ {∞}`; they agree where `f` is analytic
  (`AnalyticAt.meromorphicOrderAt_eq`). A zero of an entire function is a point where it vanishes.
- **Normalisation.** Arithmetic throughout: the centre is `s = 1` and the functional equation relates
  `s` and `2 − s`.
- **Primes.** `θ(y) = Σ_(p ≤ y) log p` is Mathlib's `Chebyshev.theta`.
- **Short models.** For integers `A, B`, `W_(A,B)` is the curve `y² = x³ + Ax + B` over `ℚ`, Tau
  Ceti's `WeierstrassCurve.shortCurve` at `(A : ℚ)` and `(B : ℚ)`; it is elliptic exactly when
  `4A³ + 27B² ≠ 0`. `E` is *carried to* `W_(A,B)` when `u • E = W_(A,B)` for
  some `u : WeierstrassCurve.VariableChange ℚ` (Mathlib's action).
- **Joint statements.** A joint statement is a proposition defined here that the manuscript and its
  companion assert and that the formal library assembles (5.3, 5.4). This roadmap does not prove a
  joint statement: wherever one enters a theorem of this roadmap, it enters as a hypothesis.
- **Formal statements.** `Suggested.lean` states the headline theorems: the bridge (1.2), its
  elliptic instance (2.4 (b)–(d)), modularity in coefficient form (3.2), the prime count (4.1 (a))
  and the rank equality (6.3 (c)), with the definitions they need (the three readings of 1.2,
  Euler products and L-functions, the two rank statements, the coefficient form of modularity, the
  prime count, the rank bound, the zero-free statement, the radial bound and the two joint
  statements; the short models are Tau Ceti's). The other targets, their API and the Checks are
  stated here only; the weak assertion of EllipticCurvePeriodsAndModularParametrizations §3.7 is a
  predicate of that roadmap, so the formal forms of 2.4 and 6.3 omit it (its content over `ℚ` is
  the convex reading of 1.2 at `τ = 3/2` and `z₀ = 1`).

**Checks.**

- 11a1 is `y² + y = x³ − x² − 10x − 20`, of conductor `11`. Its reduction modulo `2` is
  `y² + y = x³ + x²`, with the four affine points `(0, 0), (0, 1), (1, 0), (1, 1)` and the point at
  infinity, so `a₂ = 2 + 1 − 5 = −2` and `P₂(T) = 1 + 2T + 2T²`; at its split multiplicative prime,
  `P₁₁(T) = 1 − T`. At `s = 2` the Euler factor at `2` is `(1 + 2/4 + 2/16)^(−1) = 8/13`, and at `11`
  it is `(1 − 1/121)^(−1) = 121/120`; the reciprocal convention would give `13/8` and `120/121`.
- The point `(5, 5)` of 11a1 has order `5`, so the one-point family `(5, 5)` is not independent
  although its point is nonzero: counting nonzero points in place of independent ones would be wrong.

## Layer 1: orders of Dirichlet series under continuation

General analysis with no elliptic input: the order at a point of a Dirichlet series that has been
continued, read through a meromorphic continuation, through continuations to connected open sets,
and through continuations to convex open sets.

### 1.1 Meromorphic continuations of a Dirichlet series

Let `a : ℕ → ℂ` and `σ ∈ ℝ`. A *meromorphic continuation of `LSeries a` from `Re s > σ`* is a
function `L : ℂ → ℂ`, meromorphic at every point (Mathlib `Meromorphic`), with `L(s) = LSeries a s`
for every `s` with `Re s > σ`. Prove:

- **Independence.** If `L₁` and `L₂` are meromorphic continuations of `LSeries a` from `Re s > σ₁`
  and from `Re s > σ₂`, then `mord(L₁, z) = mord(L₂, z)` for every `z ∈ ℂ`. Route: the two agree on
  `Re s > max(σ₁, σ₂)`, hence on a punctured neighbourhood of every point
  (`TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`), and `meromorphicOrderAt_congr`.
- **Finite order.** If `σ_a(a) < +∞` and `a(n) ≠ 0` for some `n ≥ 1`, every meromorphic continuation
  `L` has `mord(L, z) ≠ ∞` for every `z`. Route: the set where the order is `∞` is open and closed
  in the connected `ℂ` (`MeromorphicOn.isClopen_setOfPred_meromorphicOrderAt_eq_top`); if it were all
  of `ℂ`, the series, analytic on `Re s > σ_a(a)` (`LSeries_analyticOnNhd`), would vanish on a right
  half-plane, and then `a(n) = 0` for every `n ≥ 1` (`LSeries_eventually_eq_zero_iff'`).
- **Divergence everywhere.** If `σ_a(a) = +∞`, then `LSeries a s = 0` for every `s`: absolute
  summability depends only on `Re s` (`LSeriesSummable_iff_of_re_eq_re`), and Mathlib's sum of a
  family that is not summable is `0`. So every meromorphic continuation has order `∞` at every point,
  and no statement "some continuation has order `n`" with `n ∈ ℕ` holds: such a statement is false,
  not vacuous.

(OAI26CC, `BSD.lean`: `HasseWeil.HasMeromorphicContinuation`, the notion this section studies.)

**Checks.**

- For `a(n) = n!` the abscissa is `+∞`; the zero function is a meromorphic continuation, with order
  `∞` everywhere, and by independence every continuation has that order.
- For the sequence with `a(0) = 1` and `a(n) = 0` for `n ≥ 1`, the abscissa is `−∞` and `LSeries a`
  vanishes identically, because the L-series never reads `a(0)`: every continuation has order `∞`.
  A finiteness clause asking only `a ≠ 0` would be false here; the clause asks for some `n ≥ 1`.
- For `a ≡ 1`, Mathlib's `riemannZeta` is a meromorphic continuation from `Re s > 1`, with order `−1`
  at `1`, `0` at `0` (`ζ(0) = −1/2`) and `1` at `−2`.

*Needs:* Mathlib `Meromorphic`, `meromorphicOrderAt`, `meromorphicOrderAt_congr`,
`MeromorphicOn.isClopen_setOfPred_meromorphicOrderAt_eq_top`, `LSeries`, `LSeries.abscissaOfAbsConv`,
`LSeries_analyticOnNhd`, `LSeriesSummable_iff_of_re_eq_re`, `LSeries_eventually_eq_zero_iff'`; Tau Ceti
`TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`.

### 1.2 Three readings of the order at a point

Fix `a : ℕ → ℂ`, `z₀ ∈ ℂ` and `n ∈ ℕ`, and consider three readings of "the series of `a` has order
`n` at `z₀`".

- **(M)** Some meromorphic continuation `L` of `LSeries a` from some right half-plane has
  `mord(L, z₀) = n`.
- **(C)** Some pair `(F, U)` with `LSeries.IsContinuationOn a F U` (Tau Ceti: `U` open and connected,
  meeting `Re s > σ_a(a)`, `F` analytic on `U` and equal to the series on `U ∩ {Re s > σ_a(a)}`) has
  `z₀ ∈ U`; and every such pair with `z₀ ∈ U` has `ord(F, z₀) = n`.
- **(V_τ)**, for a real `τ`: every pair `(U, F)` with `U` open and convex, containing `z₀` and the
  half-plane `Re s > τ`, `F` analytic on `U` and equal to `LSeries a` on `Re s > τ`, has
  `ord(F, z₀) = n`.

(C) at `z₀ = 1` is the shape of Tau Ceti's `WeierstrassCurve.WeakBirchSwinnertonDyer`; (V_τ) at
`τ = 3/2` and `z₀ = 1` is the universal clause of EllipticCurvePeriodsAndModularParametrizations
§§3.3–3.7. Prove:

- **(a)** (M) implies (C), and (M) implies (V_τ) for every real `τ`. No hypothesis on `a` is needed.
- **(b)** If `LSeries a` has a meromorphic continuation from some right half-plane, (C) implies (M).
  If `a` has an entire extension (Tau Ceti `LSeries.HasEntireExtension a`), then for every real
  `τ ≥ σ_a(a)` the readings (M), (C) and (V_τ) are equivalent.

Route of (a). Let `L` witness (M). By 1.1, `σ_a(a) < +∞` and `a(n) ≠ 0` for some `n ≥ 1`, else the
order would be `∞`. On `Ω = {Re s > σ_a(a)}` the meromorphic function `L − LSeries a` vanishes on a
right half-plane, so it vanishes on a punctured neighbourhood of every point of the connected `Ω`. The
normal form `F` of `L` (Mathlib `toMeromorphicNFOn`, or Tau Ceti `TauCeti.meromorphicContinuation`)
is analytic exactly where `L` has nonnegative order, and equals the series on `Ω`. The poles of `L`
form a closed discrete, hence countable, set `P`, so `U = ℂ ∖ P` is open and path-connected
(`Set.Countable.isPathConnected_compl_of_one_lt_rank`), contains `Ω` and `z₀`, and `(F, U)` is a
continuation with `ord(F, z₀) = mord(L, z₀) = n`. For any continuation `(G, V)` with `z₀ ∈ V`,
`G − L` has order `∞` at the points of `V ∩ Ω`, hence on the connected `V`, so
`ord(G, z₀) = mord(L, z₀)`. For (V_τ): if `τ ≥ σ_a(a)`, a convex pair `(U, F)` is a continuation in
the sense of (C), because `F` and the series agree on the convex set `U ∩ Ω`; if `τ < σ_a(a)`, the
series vanishes on the strip `τ < Re s < σ_a(a)`, so `F` would vanish on `U`, then the series on `Ω`,
and no such pair exists. Route of (b): `L` itself, respectively the entire extension, which is an
admissible pair `(ℂ, G)` for (V_τ) when `τ ≥ σ_a(a)`
(`LSeries.HasEntireExtension.exists_isContinuationOn_univ`).

Lean: the readings are `HasMeromorphicOrderAt`, `HasContinuationOrderAt` and
`HasConvexContinuationOrderAt`; (a) is `hasContinuationOrderAt_of_hasMeromorphicOrderAt`, and the two
clauses of (b) are `hasMeromorphicOrderAt_of_hasContinuationOrderAt` and
`hasMeromorphicOrderAt_iff_of_hasEntireExtension`.

(OAI26lib, `BSD/WeakBSD.lean`, `Rat.weakBSD`: the formal library's passage from its internal statement
to the meromorphic statement.)

**Checks.**

- A function equal to an entire continuation `G` except at `1`, where it takes the value `G(1) + 1`,
  satisfies (M) with the order of `G`, because the meromorphic order ignores the value at the point;
  it is not analytic at `1`, so the witness for (C) must be the normal form, not `L` itself.
- Pole on the segment: for `a ≡ 1` and `z₀ = 0`, (M) holds with `n = 0` (`riemannZeta`) and (C) holds
  on `ℂ ∖ {1}`, but every open convex set containing `0` and a half-plane `Re s > τ` contains `1`,
  where `ζ` has a pole: no admissible pair exists, so (V_τ) holds for `n = 0` and equally for `n = 5`.
  Without an entire extension (V_τ) does not determine the order, and (b) asks for one.
- Half-plane below the abscissa: the coefficients of 11a1 have an entire extension (2.2) and
  `σ_a ≥ 1`. At `τ = 0` an admissible pair would vanish on the strip `0 < Re s < 1`, where the series
  takes the junk value `0`, hence everywhere, against the nonzero value of the series at `2`: so no
  pair exists and (V_0) holds for every `n`, at every `z₀`. At `τ = 3/2 ≥ σ_a` and `z₀ = 1`, where
  `L(1) ≠ 0`, the pair `(ℂ, L)` is admissible and (V_(3/2)) holds for `n = 0` only. The condition
  `τ ≥ σ_a(a)` in (b) is needed.
- For `a` the indicator of the primes, `LSeries a` is the prime zeta function `P(s)`. (C) holds at
  `z₀ = 2` with `n = 0`, through the series itself on `Re s > 1`, where `P(2) > 0`. (M) fails: `P(s)`
  differs from `log(1/(s − 1))` by a function bounded as `s → 1⁺` (the Euler product of `ζ`), while a
  function meromorphic at `1` is either bounded near `1` or at least of size `c·(s − 1)^(−1)` along
  the real axis. So the converse in (b) needs its meromorphic continuation.

*Needs:* §1.1; Tau Ceti `LSeries.IsContinuationOn`, `LSeries.HasEntireExtension`,
`LSeries.HasEntireExtension.exists_isContinuationOn_univ`, `LSeries.IsContinuationOn.eqOn_of_subset`,
`TauCeti.meromorphicContinuation`; Mathlib `toMeromorphicNFOn`,
`MeromorphicNFAt.meromorphicOrderAt_nonneg_iff_analyticAt`,
`Set.Countable.isPathConnected_compl_of_one_lt_rank`, `AnalyticAt.meromorphicOrderAt_eq`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `Convex.isPreconnected`.

### Examples

The Riemann zeta function as a continuation of the constant sequence (1.1, 1.2), the coefficients of
11a1 against a half-plane below their abscissa (1.2), and the prime zeta function, which has no
meromorphic continuation (1.2).

### Dependencies

1.1 needs the pinned libraries. 1.2 needs 1.1 and Tau Ceti's continuations of L-series.

## Layer 2: the L-series of a rational elliptic curve and its L-functions

The Euler product of `L(E, s)` over the rational primes, the L-functions of `E`, the two rank
statements, and their comparison with the predicates of the library.

### 2.1 The Euler product over the rational primes

Let `E` be an elliptic curve over `ℚ`. Prove:

- **Coefficients.** For every prime `p` and `k ≥ 0`, `a_(p^k)` is the coefficient of `T^k` in the
  inverse of `P_p(E, T)` in `ℤ⟦T⟧`; so the prime-power recurrences of EllipticCurveModularity
  Layer R29.4 (*The bad factors and all Dirichlet coefficients*) hold in this form. Route:
  `WeierstrassCurve.LFunction` is Mathlib's Euler product over the height-one primes of the ring of
  integers of `ℚ`, whose value at a prime power is read from the one factor at the prime above `p`,
  and that factor's polynomial over the completion is `P_p(E, T)` by the transport of
  EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*).
- **The Euler product.** For every `s` with `Re s > 3/2`, `P_p(E, p^(−s)) ≠ 0` for every prime `p`,
  and the family `p ↦ P_p(E, p^(−s))^(−1)` over `Nat.Primes` has product `E.LSeries s` in the sense
  of `HasProd`. Route: `n ↦ a_n n^(−s)` is multiplicative (`WeierstrassCurve.isMultiplicative_LFunction`),
  vanishes at `0` and is summable in norm (EllipticCurveModularity Layer R29.6, *Elliptic coefficient
  summability*), so `EulerProduct.eulerProduct_hasProd` gives the product of the local sums
  `Σ_k a_(p^k) p^(−ks)`; by the first clause the local sum is the value at `x = p^(−s)` of the power
  series inverse of `P_p(E, T)`, which converges for `abs x < p^(−1/2)` because the reciprocal roots of
  `P_p(E, T)` have absolute value at most `√p` (Tau Ceti `WeierstrassCurve.hasse_bound`), and its
  value there is `P_p(E, x)^(−1)`.
- **Nonvanishing.** `E.LSeries s ≠ 0` for `Re s > 3/2`, and `E.LSeries s > 0` for real `s > 3/2`
  (EllipticCurvePeriodsAndModularParametrizations §3.2).

The section is stated here and not in EllipticCurvePeriodsAndModularParametrizations Layer 3:
EllipticCurvePeriodsAndModularParametrizations §3.2 has the Euler product over the primes of the ring
of integers of a number field, with the polynomials over the completions, while the indexing by
`Nat.Primes` with the `ℚ_p` polynomials is the formal library's form, which the Euler products of 2.2
and 5.1 and the coefficient form of 3.1 read.

(OAI26BSD, Section 1, the Euler product and its local factors (p. 1), and Section 1.1, absolute
convergence for `Re s > 3/2` (p. 2); OAI26lib, `EllipticRank/Statement.lean`, `localFactor`, and
`RankCircuits/Arithmetic.lean`, `HW.Euler`.)

**Checks.**

- 11a1 at `2`: the inverse of `1 + 2T + 2T²` is `1 − 2T + 2T² + 0·T³ − 4T⁴ + …`, so `a₄ = 2`,
  `a₈ = 0` and `a₁₆ = −4`, as the good recurrence `a₄ = (−2)² − 2` gives; at `11`, the inverse of
  `1 − T` gives `a₁₂₁ = 1`, where the good recurrence would give `1 − 11 = −10`.
- Junk values: for 11a1, every good prime `p ≠ 5` has `5 ∣ #Ẽ(𝔽_p)` (the rational `5`-torsion injects),
  so `a_p ≡ p + 1 (mod 5)` and `a_p ≠ 0` for the primes `p ≡ 1 (mod 5)`; the series `Σ abs(a_n)/n`
  diverges, and `E.LSeries 1 = 0`, while the central value of the L-function of 11a1 is about
  `0.2538` (EllipticCurvePeriodsAndModularParametrizations §3.4). Nothing here reads `E.LSeries` at
  `s = 1`.

*Needs:* EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) and
EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*);
EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.4, the second for a Check only; Mathlib
`WeierstrassCurve.localPolynomial`, `WeierstrassCurve.localPowerSeries`,
`WeierstrassCurve.LFunction`, `ArithmeticFunction.eulerProduct`, `EulerProduct.eulerProduct_hasProd`,
`Rat.HeightOneSpectrum.primesEquiv`; Tau Ceti `WeierstrassCurve.isMultiplicative_LFunction`,
`WeierstrassCurve.hasse_bound`.

### 2.2 L-functions of an elliptic curve

An L-function of `E` is an entire function with the Euler product of `E` (Conventions). Prove:

- **Characterisation.** A function has the Euler product of `E` exactly when it equals `E.LSeries` on
  `Re s > 3/2` (2.1 and uniqueness of limits, `HasProd.unique`). So an entire function is an
  L-function of `E` exactly when it extends `E.LSeries` from `Re s > 3/2`, and two L-functions of `E`
  are equal (`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`).
- **Finite order.** An L-function `L` is nonzero on `Re s > 3/2`; in particular `L(2) ≠ 0`, so
  `ord(L, z)` is a natural number for every `z`, and `ord(L, 1) ∈ ℕ`. By the next clause this is also
  Tau Ceti's finiteness of the order of every continuation of the L-series
  (`WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn`).
- **The library's continuations.** An L-function is an entire extension of the coefficients of `E`
  (`LSeries.HasEntireExtension`), a continuation `LSeries.IsContinuationOn` on `ℂ`, and a continuation
  on `ℂ` in the sense of EllipticCurvePeriodsAndModularParametrizations §3.3.
- **Existence.** Every elliptic curve over `ℚ` has an L-function, hence exactly one: the entire
  continuation of EllipticCurvePeriodsAndModularParametrizations §3.3 over `ℚ`, obtained from the entire
  completed function of EllipticCurveModularity Layer R29.6 (*Continuation and the functional
  equation*) by dividing by `N^(s/2)(2π)^(−s)Γ(s)`, whose reciprocal is entire.

Lean: `HasEulerProduct` (the Euler product of the Conventions) and `IsLFunction`.

(OAI26lib, `EllipticRank/Statement.lean`, `IsLFunction`, and `RankCircuits/Analytic/HW/Radial.lean`,
the uniqueness of L-functions.)

**Checks.**

- `E.LSeries` is not an L-function of 11a1: it vanishes on the open half-plane `Re s < 1` (the series
  diverges absolutely there, 2.1) and not at `2`, and an entire function vanishing on an open set is
  `0`.
- The function equal to `E.LSeries` on `Re s > 3/2` and to `0` elsewhere has the Euler product of
  11a1 but is not entire; it differs at `1` from the L-function, whose value there is about `0.2538`.
  So "entire" is what makes the L-function unique.
- The L-function of 11a1 has order `0` at `1`, and that of 37a1 order `1`
  (EllipticCurvePeriodsAndModularParametrizations §3.4).

*Needs:* §2.1; EllipticCurvePeriodsAndModularParametrizations §§3.2, 3.3 and 3.4, the last for Checks
only; EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*); Mathlib
`HasProd.unique`, `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`,
`Complex.differentiable_one_div_Gamma`, `Complex.Gamma_ne_zero_of_re_pos`; Tau Ceti
`LSeries.HasEntireExtension.of_extension_of_eq_on_lt_re`, `LSeries.IsContinuationOn`,
`WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn`.

### 2.3 The meromorphic and the internal rank statements

Define the following statements.

- **The meromorphic rank statement** `HM_K(W)`, for a number field `K` and `W : WeierstrassCurve K`:
  some meromorphic continuation `L` of `W.LSeries` from `Re s > 3/2` has `mord(L, 1) = frk(W)`, where
  `frk(W) = Module.finrank ℤ W(K)`. Write `HM` for "`HM_ℚ(E)` for every elliptic curve `E` over `ℚ`".
  For a singular `W` (`Δ(W) = 0`), Mathlib's local polynomials are read on `W.minimal R`, a model
  chosen among the integral ones that `W` does not determine, so `HM_K(W)` is then a statement about
  that choice; every theorem below that uses `HM_K(W)` takes `W` elliptic. (OAI26CC, `BSD.lean`:
  `HasseWeil.HasMeromorphicContinuation` and `WeierstrassCurve.Affine.NumberField.WeakBSD`, defined
  over every number field, and `WeierstrassCurve.Affine.Rat.weakBSD`, the assertion over `ℚ`.)
- **The internal rank statement** `RI(E)`: `E` has exactly one L-function, and for every L-function
  `L` of `E` there is `r ∈ ℕ` with `ord(L, 1) = r` and `rk(E) = r`. Write `RI` for "`RI(E)` for every
  `E`". `RI` is the rank part of the conjecture of Birch and Swinnerton-Dyer (BSD65, p. 79,
  conjecture (A), with the zeta function of p. 82, (2.2)). (OAI26BSD Theorem 1.1, p. 1; OAI26lib,
  `BSD/Statement.lean`, `MainStatement`.)
- **The upper statement** `Upper(E)`: `E` has exactly one L-function, and every L-function `L` of `E`
  is nonzero on `Re s > 3/2` and has `ord(L, 1) = r ∈ ℕ` with `rk(E) ≤ r`. (OAI26BSD Theorem 1.2,
  p. 2; OAI26lib, `EllipticRank/Statement.lean`, `Upper`.)
- **The lower statement** `Lower(E)`: for every L-function `L` of `E` and every `m ∈ ℕ` with
  `m ≤ ord(L, 1)`, `m ≤ rk(E)`. (OAI26BSD Theorem 1.3, p. 2; OAI26lib, `BSD/Statement.lean`, `Lower`.)

Prove:

- By 1.1, `HM_K(W)` holds exactly when `W.LSeries` has a meromorphic continuation from `Re s > 3/2`
  and every such continuation has order `frk(W)` at `1`.
- `Lower(E)` holds exactly when for every L-function `L` of `E` and every `m ≤ ord(L, 1)` the group
  `E(ℚ)` contains `m` independent points (`Module.le_rank_iff`).
- `Upper(E)` and `Lower(E)` together imply `RI(E)`: with `r = ord(L, 1)`, `rk(E) ≤ r` and `r ≤ rk(E)`.
  (OAI26lib, `BSD/Assembly.lean`, `of_bounds`.)
- `RI(E)` implies that `rk(E)` is finite and equal to `frk(E)`.

Lean: `MeromorphicRankStatement` (for every number field) and `InternalRankStatement`; the upper and
lower statements enter no headline and are stated here only.

**Checks.**

- If `rk(E)` were infinite, `frk(E) = 0` and `HM_ℚ(E)` would assert order `0` at `1`; `RI(E)` and
  `Upper(E)` exclude an infinite rank, since they bound the cardinal itself above by a natural number.
  `Lower(E)` does not: with `rk(E) = ℵ₀` every `m ≤ rk(E)` holds, so `Lower(E)` is true whatever the
  L-function, while `Upper(E)` and `RI(E)` are false.
- 389a1, `y² + y = x³ + x² − 2x`, has an L-function of order `2` at `1`
  (EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1`). `Upper` alone allows
  `rk = 0`; `Lower` at `m = 2` asks for two independent points, and `(−1, 1)` and `(0, 0)` are such.
- `RI` reads an analytic order of an entire function and `HM` a meromorphic order of a meromorphic one;
  for the L-function they agree (`AnalyticAt.meromorphicOrderAt_eq`), which 2.4 uses.

*Needs:* §§1.1 and 2.2; Mathlib `Module.rank`, `Module.finrank`, `Module.le_rank_iff`,
`Meromorphic`, `meromorphicOrderAt`, `analyticOrderAt`; for a Check only,
EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1`.

### 2.4 Comparison with the library's weak Birch–Swinnerton-Dyer predicates

Prove:

- **(a)** For every number field `K` and every `W : WeierstrassCurve K` with `[W.IsElliptic]` (the
  base of EllipticCurvePeriodsAndModularParametrizations Layer 3), `HM_K(W)` implies the weak
  assertion of EllipticCurvePeriodsAndModularParametrizations §3.7 for `W`: every continuation in
  the sense of EllipticCurvePeriodsAndModularParametrizations §3.3 has analytic rank
  (EllipticCurvePeriodsAndModularParametrizations §3.4) equal to `frk(W)`. Route: 1.2 (a) at
  `τ = 3/2` and `z₀ = 1`, which needs no ellipticity; for a singular `W` its conclusion is the clause
  (V_τ) of 1.2 at `τ = 3/2`, `z₀ = 1`, `n = frk(W)`.
- **(b)** For every elliptic `E` over `ℚ`, `HM_ℚ(E)` implies `WeierstrassCurve.WeakBirchSwinnertonDyer E`
  (Tau Ceti, the statement of EllipticCurves §7.3). Route: 1.2 (a) at `z₀ = 1`; no further input.
- **(c)** Conversely, for every elliptic `E` over `ℚ`, `WeierstrassCurve.WeakBirchSwinnertonDyer E`
  implies `HM_ℚ(E)`, and so does the assertion of EllipticCurvePeriodsAndModularParametrizations §3.7
  for `E`. Route: 1.2 (b) with the L-function of 2.2 as the entire extension. So for every `E` the
  three statements are equivalent.
- **(d)** For every elliptic `E` over `ℚ`, `RI(E)` and `HM_ℚ(E)` are equivalent. `RI(E)` implies
  `HM_ℚ(E)`: the L-function is a meromorphic continuation from `Re s > 3/2` (2.2), and its order at
  `1` is `rk(E) = frk(E)` (2.3). Conversely `HM_ℚ(E)` implies `RI(E)`: `E` has exactly one
  L-function (2.2), by 1.1 it has meromorphic order `frk(E)` at `1`, hence analytic order `frk(E)`,
  and `rk(E) = frk(E)` because `E(ℚ)` is finitely generated (Mordell–Weil, Tau Ceti
  `WeierstrassCurve.Affine.fg_point_of_numberField`, and `Module.finrank_eq_rank`). So `RI`, `HM`,
  "the weak predicate for every `E`" and "the assertion of
  EllipticCurvePeriodsAndModularParametrizations §3.7 for every `E` over `ℚ`" are equivalent.

Lean: `internalRankStatement_iff_meromorphicRankStatement` states (b), (c) and (d) for every elliptic
`E` over `ℚ`, without the assertion of EllipticCurvePeriodsAndModularParametrizations §3.7
(Conventions, *Formal statements*).

(OAI26lib, `BSD/WeakBSD.lean`, `Rat.weakBSD`; OAI26CC, `BSD.json`, which names that declaration as
the solution of the statement file.)

**Checks.**

- The implications (a) and (b) need no summability: if `σ_a` of the coefficients were `+∞`, `HM`
  would be false by 1.1, not vacuously true.
- The converse (c) uses the continuation: the assertion of
  EllipticCurvePeriodsAndModularParametrizations §3.7 alone is vacuously true for a curve without a
  convex continuation, and over a number field other than `ℚ` no continuation is claimed, so only (a)
  is stated there.
- For 11a1 and 37a1 the internal and meromorphic statements, the weak predicate and the assertion of
  EllipticCurvePeriodsAndModularParametrizations §3.7 all hold, with ranks `0` and `1` (the theorem of
  Gross, Zagier and Kolyvagin: GZ86, Theorems (6.3) and (7.3), and Zhang14, pp. 193–195;
  ArithmeticStatisticsPartVI, *Heegner logarithm and low rank*).

*Needs:* §§1.1, 1.2, 2.2 and 2.3; EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4 and 3.7;
EllipticCurves Layer 6 and EllipticCurves §7.3; EllipticCurveModularity Layer R29.6 (*Continuation and
the functional equation*); Tau Ceti `WeierstrassCurve.WeakBirchSwinnertonDyer`,
`WeierstrassCurve.Affine.fg_point_of_numberField`; Mathlib `Module.finrank_eq_rank`; for a Check only,
ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*).

### Examples

11a1, 37a1 and 389a1 (2.1–2.3); the junk value of `E.LSeries` at `1` for 11a1 (2.1, 2.2).

### Dependencies

2.1 needs EllipticCurveModularity Layers R29.4 and R29.6 and EllipticCurvePeriodsAndModularParametrizations
§3.2. 2.2 needs 2.1, EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.3 and EllipticCurveModularity
Layer R29.6. 2.3 needs 1.1 and 2.2. 2.4 needs 1.1, 1.2, 2.2, 2.3, EllipticCurvePeriodsAndModularParametrizations
§§3.3, 3.4 and 3.7, EllipticCurves Layer 6, EllipticCurves §7.3 and EllipticCurveModularity
Layer R29.6. In Checks only, 2.1 and 2.2 also use EllipticCurvePeriodsAndModularParametrizations §3.4.
In a Check only, 2.3 uses the worked example `389.a1` of EllipticCurvePeriodsAndModularParametrizations.
In a Check only, 2.4 uses ArithmeticStatisticsPartVI Layer 4.

## Layer 3: modularity in coefficient form

The formal library's form of modularity, which names no newform: a cusp form on `Γ₀(N)` with the
Dirichlet coefficients of `E`, with the traces, the bad primes and the Fricke sign it needs, and its
derivation from the modularity of EllipticCurveModularity.

### 3.1 The coefficient form of modularity

Say that an elliptic curve `E` over `ℚ` is *modular in coefficient form* if there are a natural number
`N > 0` and integers `t_q`, one for each prime `q`, with the following properties. Put `d_q = q` if
`q ∤ N` and `d_q = 0` if `q ∣ N`; let `c_q(0) = 1`, `c_q(1) = t_q` and
`c_q(k + 2) = t_q c_q(k + 1) − d_q c_q(k)`; and let `c(0) = 0` and `c(n) = ∏_q c_q(v_q(n))` for
`n ≥ 1`.

- (i) `P_q(E, T) = 1 − t_q T + d_q T²` for every prime `q`.
- (ii) `t_q² ≤ 4q` for every prime `q`; for `q ∣ N`, `abs(t_q) ≤ 1`, and `t_q ≠ 0` exactly when
  `v_q(N) = 1`.
- (iii) Some cusp form `f` of weight `2` on `Γ₀(N)` (Mathlib `CuspForm`) satisfies
  `f(z) = Σ_(n ≥ 0) c(n) e^(2πinz)` (`HasSum`) for every `z` in the upper half-plane, and
  `f ∣[2] W_N = f` or `f ∣[2] W_N = −f`, where `W_N` is the matrix with rows `(0, −1)` and `(N, 0)`
  (Tau Ceti `TauCeti.frickeGL`) and the slash is Mathlib's, with its determinant factor:
  `(f ∣[2] W_N)(z) = N^(−1) z^(−2) f(−1/(Nz))`.

*Modularity in coefficient form* is the statement that every elliptic curve over `ℚ` is modular in
coefficient form. Prove:

- under (i), `c(n) = a_n(E)` for every `n` (2.1), so (iii) says that `f` has the Dirichlet
  coefficients of `E`;
- `t_q` is determined by `E`, as minus the coefficient of `T` in `P_q(E, T)`; the primes dividing `N`
  are those with `d_q = 0`, the primes of bad reduction; and the form `f` is nonzero, since
  `c(1) = 1`.

Lean: `traceRecurrence` is the sequence `c_q`, `coeffOfTraces` the sequence `c`, and
`IsModularInCoefficientForm` the predicate.

(OAI26lib, `RankCircuits/XL/Modularity.lean`, `Modularity`; `RankCircuits/XL/Classic/Atlas.lean`,
`Atlas`; `RankCircuits/XL/Classic/Stages.lean`, `Score` and `Atlas.StrongAt`;
`Transcendence/MixedTate/Modular/Newform.lean`, `fricke`.)

**Checks.**

- 11a1: `N = 11`, `t₂ = −2`, `t₁₁ = 1`; `v₁₁(11) = 1` and `t₁₁ ≠ 0`, as (ii) requires;
  `c(4) = t₂ c(2) − 2 c(1) = 4 − 2 = 2 = a₄`, and `c(121) = 1`.
- `y² = x³ − x` (32a2) at `2`: additive reduction, `P₂ = 1`, `t₂ = 0`, `v₂(32) = 5`, so `t₂ ≠ 0` and
  `v₂(N) = 1` are both false, consistently with (ii). 37a1 at `37`: `P₃₇ = 1 + T`, `t₃₇ = −1 ≠ 0`,
  `v₃₇(37) = 1`.
- The determinant factor: with it, `W_N` acts as an involution in weight `2`, since `W_N²` is `−N`
  times the identity, which acts by `N² · (−N)^(−2) = 1`. A slash without the factor gives
  `N^(−2) z^(−2) f(−1/(Nz))`, which is `N^(−1)` times `f ∣[2] W_N`; a nonzero `f` equal to plus or minus
  that would satisfy `f ∣[2] W_N = ±N f`, and applying the involution twice would give `f = N² f`. So
  that variant of (iii) fails for every `N > 1`; for 11a1 it would ask for a factor `11` that is not
  there.

*Needs:* §2.1; Mathlib `WeierstrassCurve.localPolynomial`, `CuspForm`, `CongruenceSubgroup.Gamma0`,
`Function.Periodic.qParam`, `SlashAction`, `HasSum`, `Nat.factorization`; Tau Ceti `TauCeti.frickeGL`.

### 3.2 Modularity in coefficient form from the newform of the curve

Prove that every elliptic curve `E` over `ℚ` is modular in coefficient form. Route: EllipticCurveModularity
Layer R29.6 (*The three equivalent modularity formulations*) gives a newform `F` of weight `2`, level
`M > 0` and trivial character attached to `E` (EllipticCurveModularity Layer R29.3, *The newform of
an elliptic curve*), with `A_n(F) = a_n(E)` for every `n` and, for every prime `q`,
`P_q(E, T) = 1 − t_q T + (q T² if q ∤ M, 0 if q ∣ M)` with `t_q = A_q(F) ∈ ℤ` (EllipticCurveModularity
Layer R29.4, *The bad factors and all Dirichlet coefficients*). Take `N = M`. Then:

- (i) is that local polynomial identity.
- For `q ∤ M` the polynomial has `T²`-coefficient `q ≠ 0`, so Mathlib's definition is in its good
  branch: the minimal model has good reduction, its reduction is elliptic over the residue field
  `𝔽_q` (`WeierstrassCurve.hasGoodReduction_iff_isElliptic_reduction`, `PadicInt.residueField`), and
  `t_q = q + 1 − #Ẽ(𝔽_q)` (Tau Ceti `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`)
  satisfies `t_q² ≤ 4q` (Tau Ceti `WeierstrassCurve.hasse_bound`). For `q ∣ M` the polynomial is
  `1 − t_q T`, one of the bad branches `1 − T`, `1 + T`, `1`
  (`WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction`), so `abs(t_q) ≤ 1`. For `q ∣ M`,
  `t_q ≠ 0` exactly when `v_q(M) = 1`, by the classification of the coefficients of a newform at the
  primes of its level with trivial character
  (`HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff`, the character's conductor being `1`).
- (iii): `f` is `F` read on `Γ₀(M)` (`HeckeRing.GL2.Newform.toCuspFormGamma0`, the same function by
  `HeckeRing.GL2.Newform.coe_toCuspFormGamma0`); its `q`-expansion sums to it
  (`ModularForm.hasSum_qExpansion`) with coefficients
  `A_n(F) = a_n(E) = c(n)` by 3.1; and the normalised Fricke operator acts on `F` by its Fricke sign,
  which is `±1` (`HeckeRing.GL2.Newform.normalizedFrickeOperatorCusp_eq_frickeSign_smul`,
  `HeckeRing.GL2.Newform.frickeSign_eq_one_or_neg_one`), and is the slash by `W_M` in weight `2`
  (`TauCeti.coe_normalizedFrickeOperatorCusp`, `TauCeti.atkinLehnerNormalizer_weight_two`).

The statement asserts less than EllipticCurveModularity Layers R29.3 and R29.4: it names no newform,
no Hecke eigensystem and no conductor.

Lean: `isModularInCoefficientForm`.

(OAI26lib, `RankCircuits/XL/Modularity.lean`, `Modularity`, whose closed term in the library,
`RankCircuits/LT/Coda.lean`, `modularity`, is not this route.)

**Checks.**

- 11a1 at `2`: `M = 11`, `2 ∤ 11`, `t₂ = −2` and `t₂² = 4 ≤ 8`; at `11`, `t₁₁ = 1` and `v₁₁(11) = 1`.
- 11a1: the attached newform `η(z)²η(11z)²` has Fricke eigenvalue `−1`
  (EllipticCurveModularity Layer R29.6, the sign Check), so `f ∣[2] W₁₁ = −f`; the statement allows
  either sign and does not identify it with the sign of the functional equation, which is `+1`.

*Needs:* §§2.1 and 3.1; EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*),
EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) and
EllipticCurveModularity Layer R29.6 (*The three equivalent modularity formulations*); EllipticCurves
Layer 3; Mathlib `WeierstrassCurve.hasGoodReduction_iff_isElliptic_reduction`, `PadicInt.residueField`,
`ModularForm.hasSum_qExpansion`;
Tau Ceti `WeierstrassCurve.hasse_bound`, `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`,
`WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction`, `HeckeRing.GL2.Newform.toCuspFormGamma0`,
`HeckeRing.GL2.Newform.coe_toCuspFormGamma0`, `HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff`,
`HeckeRing.GL2.Newform.normalizedFrickeOperatorCusp_eq_frickeSign_smul`,
`HeckeRing.GL2.Newform.frickeSign_eq_one_or_neg_one`, `TauCeti.coe_normalizedFrickeOperatorCusp`,
`TauCeti.atkinLehnerNormalizer_weight_two`.

### Examples

11a1 (level `11`, Fricke eigenvalue `−1`), 37a1 at its nonsplit prime and `y² = x³ − x` at its additive
prime (3.1, 3.2).

### Dependencies

3.1 needs 2.1. 3.2 needs 2.1, 3.1, EllipticCurveModularity Layers R29.3, R29.4 and R29.6 and
EllipticCurves Layer 3.

## Layer 4: an effective count of primes

### 4.1 The prime count with one constant on `[1, ∞)`

For real `σ`, let `P(σ)` be the statement: there is `C > 0` with
`abs(θ(y) − y) ≤ C·y^σ·(1 + log y)²` for every `y ≥ 1`. Equivalently, with `x = log y`,
`abs(θ(e^x) − e^x) ≤ C·e^(σx)·(1 + x)²` for every `x ≥ 0`, which at `σ = 1/2` is the form of the
manuscript's formal library. Prove:

- **(a)** For `1/2 ≤ σ < 1`, if `riemannZeta` is zero-free right of `σ` (`TauCeti.ZeroFreeRightOf`,
  RiemannHypothesisStatementsAndConsequences §9.2), then `P(σ)`. Route:
  RiemannHypothesisStatementsAndConsequences §9.9, at `K = ℚ`, gives `θ(y) − y = O(y^σ log² y)`
  with an absolute constant beyond some `y₀`; on `[1, y₀]`, `abs(θ(y) − y) ≤ θ(y₀) + y₀` while
  `y^σ (1 + log y)² ≥ 1`, and `log² y ≤ (1 + log y)²`.
- **(b)** `RiemannHypothesis` implies `P(1/2)`: RiemannHypothesisStatementsAndConsequences §9.9 under
  the Riemann hypothesis, with the bound on `[1, y₀]` and the comparison `log² y ≤ (1 + log y)²` of
  the route of (a) for one constant on `[1, ∞)`. Under the Riemann hypothesis the classical bound
  is explicit: `abs(θ(y) − y) < √y·log² y/(8π)` for `y > 599` (Schoenfeld76, Theorem 10, (6.3)).
- **(c)** `P(1/2)` holds: (b), with `RiemannHypothesis` as a theorem
  (GeneralizedRiemannHypothesisFromWindowBounds §5.2).
- **(d)** `P(σ)` implies `P(σ′)` for `σ ≤ σ′`, and `P(1)` holds by Chebyshev's bound
  `θ(y) ≤ (log 4) y` (`Chebyshev.theta_le_log4_mul_x`); the content of (a) is `σ < 1`.

The section is stated here and not beside the prime counts of RiemannHypothesisStatementsAndConsequences
§9.9, which are `O`-bounds for large `y`: the form with one constant on `[1, ∞)` and `(1 + log y)²` is
the formal library's (at `σ = 1/2`, in the logarithmic form above), and the joint statements of
Layer 5 read it.

Lean: `UniformPrimeCount` is `P(σ)`, and (a) is `uniformPrimeCount_of_zeroFreeRightOf`.

(OAI26lib, `RankCircuits/Analytic/PNT.lean`, `W` and `Effective`.)

**Checks.**

- At `y = 1`: `θ(1) = 0`, so the left side is `1` and the right side is `C`; any admissible `C` is at
  least `1`. With `log² y` in place of `(1 + log y)²` the right side at `y = 1` is `0` and the bound
  fails for every `C`: the form with `1 + log y` is what allows one constant on `[1, ∞)`.
- At `y = 2`: `θ(2) = log 2`, the left side is `2 − log 2 ≈ 1.307`, and at `σ = 1/2` the right side
  is `C·√2·(1 + log 2)² ≈ 4.054 C`.
- In the logarithmic form at `x = 0`, the sum of `log p` over the primes with `log p ≤ 0` is empty, and
  the left side is `abs(0 − 1) = 1`.

*Needs:* RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9; GeneralizedRiemannHypothesisFromWindowBounds
§5.2; Mathlib `Chebyshev.theta`, `Chebyshev.theta_le_log4_mul_x`, `riemannZeta`, `RiemannHypothesis`;
Tau Ceti `TauCeti.ZeroFreeRightOf`.

### Examples

The values of `θ` at `1` and `2` (4.1).

### Dependencies

4.1 needs RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9 and, for (c),
GeneralizedRiemannHypothesisFromWindowBounds §5.2.

## Layer 5: the radial bound and the two joint statements

The rank bound, the zero-free statement and the radial bound of an elliptic curve, the equivalence of
the zero-free statement with the Riemann hypothesis for `L(E, s)`, and the two joint statements on
which the rank equality rests.

### 5.1 The rank bound, the zero-free statement and the radial bound

For an elliptic curve `E` over `ℚ` define:

- **the rank bound** `RB(E)`: every L-function `L` of `E` has `ord(L, 1) = r ∈ ℕ` with `rk(E) ≤ r`;
- **the zero-free statement** `ZF(E)`: every L-function `L` of `E` has `L(s) ≠ 0` for every `s` with
  `Re s > 1`;
- **the radial bound** `Rad(E)`: some `R : ℂ → ℂ` with the Euler product of `E` is differentiable and
  nonzero at every `s` with `Re s > 1`, and for every `r ∈ ℕ` with `r ≤ rk(E)` and every real
  `c < r`, `c < x·Re(R′(1 + x)/R(1 + x))` for all sufficiently small real `x > 0`.

Prove:

- **(a)** `Rad(E)` implies `RB(E)` and `ZF(E)`. Route: an L-function `L` agrees with `R` on the
  connected half-plane `Re s > 1`, where both are analytic and agree on `Re s > 3/2` (2.2), so `L` has
  no zero there; `ord(L, 1) = r₀` is finite (2.2) and `x·L′(1 + x)/L(1 + x) → r₀` as `x → 0⁺`; so
  every natural `r ≤ rk(E)` is at most `r₀`, which excludes an infinite rank and gives `rk(E) ≤ r₀`.
- **(b)** If `E` has an L-function `L`, then `Rad(E)` holds exactly when `RB(E)` and `ZF(E)` both hold:
  for the converse take `R = L`.

Lean: `RankBound`, `ZeroFree` and `RadialBound`.

(OAI26lib, `RankCircuits/Arithmetic.lean`, `HW.RankBound` and `HW.Radial`;
`RankCircuits/Analytic/HW/Radial.lean`, `Radial.rankBound` and `Radial.ellipticRH`.)

**Checks.**

- 37a1: the L-function has a simple zero at `1` and `rk = 1`, so `x·L′/L(1 + x) → 1` and the clause
  holds for `r = 0, 1`. With `−L′/L` in place of `L′/L` the limit is `−1`, and the clause at `r = 1`,
  `c = 1/2` fails: the sign is pinned.
- A function with a simple pole at `1`, such as `(s − 1)^(−1)` times a function analytic and nonzero
  near `1`, has `x·R′/R(1 + x) → −1`; the clause at `r = 0`, `c = −1/2` fails, so the radial bound
  excludes a pole at `1` even in rank `0`.

*Needs:* §2.2; Mathlib `deriv`, `HasProd`, `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`,
`analyticOrderAt`.

### 5.2 The zero-free statement and the Riemann hypothesis for `L(E, s)`

Let `Λ : ℂ → ℂ` be entire, `N ≥ 1` a natural number and `w ∈ {1, −1}`, with
`Λ(s) = N^(s/2)(2π)^(−s)Γ(s)·E.LSeries s` for `Re s > 3/2` and `Λ(s) = w·Λ(2 − s)` for every `s`;
EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) supplies such a
triple, with `N` the conductor. Prove that `L(s) = Λ(s)·N^(−s/2)(2π)^s/Γ(s)` is the L-function of `E`,
that `Λ(s) = N^(s/2)(2π)^(−s)Γ(s)L(s)` for `Re s > 0`, and that `ZF(E)` holds exactly when every zero
of `Λ` has real part `1`. Route: `Γ` has no zero or pole on `Re s > 0`, so `Λ` and `L` have the same
zeros there; a zero with `Re s < 1` reflects to the zero `2 − s` with `Re(2 − s) > 1`.

So, given the entire completed function of EllipticCurveModularity, the zero-free statement for `E` is
the Riemann hypothesis for `L(E, s)`.

(OAI26RHE Theorem 1.1, p. 1, the Riemann hypothesis for `E` in this form; OAI26lib,
`RankCircuits/Arithmetic.lean`, `HW.IsCompletion` and `HW.EllipticRH`, and
`RankCircuits/Analytic/HW/Radial.lean`, `IsCompletion.zero_iff`.)

**Checks.**

- The statement reads `Λ`, not `L`: `L` vanishes at `0, −1, −2, …`, where `1/Γ` does while
  `Λ(−k) = w·Λ(2 + k) ≠ 0`, so "every zero of `L` has real part `1`" is false for every `E`.
- The relation `Λ = N^(s/2)(2π)^(−s)Γ(s)L(s)` holds on `Re s > 0` and not on `ℂ`: Mathlib's
  `Complex.Gamma 0 = 0` would force `Λ(0) = 0`, while `Λ(0) = w·Λ(2) ≠ 0`.
- 11a1: `N = 11`, `w = +1`, and `Λ(1) = (√11/(2π))·L(E, 1) ≈ 0.5279 × 0.2538 ≈ 0.1340`, a nonzero
  value at the centre, as rank `0` requires (the central value from
  EllipticCurvePeriodsAndModularParametrizations §3.4).

*Needs:* §§2.2 and 5.1; EllipticCurveModularity Layer R29.6 (*Continuation and the functional
equation*); EllipticCurvePeriodsAndModularParametrizations §3.4, for a Check only; Mathlib
`Complex.Gamma`, `Complex.Gamma_ne_zero_of_re_pos`, `Complex.differentiable_one_div_Gamma`,
`Complex.Gamma_zero`, `Complex.Gamma_neg_nat_eq_zero`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

### 5.3 The arithmetic joint statement

The *arithmetic joint statement* is: if `P(1/2)` holds (4.1), then every elliptic curve `E` over `ℚ`
satisfies `RB(E)`, `ZF(E)` and `Rad(E)`.

By 5.1 it is equivalent to "if `P(1/2)`, then `Rad(E)` for every `E`", and by 5.1 (b) and 2.2 to "if
`P(1/2)`, then `RB(E)` and `ZF(E)` for every `E`". By 5.2 its zero-free clause is the Riemann
hypothesis for `L(E, s)`. It is a joint statement: the manuscript asserts its rank bound
(OAI26BSD Theorem 1.2, p. 2, taking the order of vanishing from OAI26RHE Corollary 1.4, p. 3, as it
says on p. 4), the companion manuscript its zero-free clause (OAI26RHE Theorem 1.1, p. 1), and the
formal library assembles the three clauses. The formal library states the
zero-free clause as the Riemann hypothesis for the completed function; here it is `ZF(E)` in the form
of 5.1, equivalent to the library's by 5.2.

Lean: `ArithmeticJointStatement`.

(OAI26lib, `RankCircuits/Arithmetic.lean`, `Arithmetic`; `RankCircuits/Analytic/HW.lean`,
`arithmetic_of_window`; `EllipticRank/Main.lean`, `arithmetic`.)

**Checks.**

- For a curve of analytic rank at most `1`, given modularity, the rank bound is the theorem of Gross,
  Zagier and Kolyvagin (GZ86, Theorems (6.3) and (7.3); Zhang14, pp. 193–195;
  ArithmeticStatisticsPartVI, *Heegner logarithm and low rank*): for 11a1 it reads `0 ≤ 0`, for 37a1
  `1 ≤ 1`. That theorem concerns the order at the centre only and gives no zero-free clause: in this
  roadmap `ZF(E)`, for 11a1 and 37a1 as for every curve, enters only through the arithmetic joint
  statement.

*Needs:* §§2.2, 4.1, 5.1 and 5.2; for a Check only, ArithmeticStatisticsPartVI Layer 4 (*Heegner
logarithm and low rank*).

### 5.4 The short-model joint statement

The *short-model joint statement* is: assume modularity in coefficient form (3.1), the conclusion of
the arithmetic joint statement for every elliptic curve over `ℚ`, and `P(1/2)`. Then for all integers
`A, B` with `4A³ + 27B² ≠ 0` and every natural number `a > 0`: if some elliptic curve `E` over `ℚ` is
carried to `W_(A,B)` and has an L-function `L` with `ord(L, 1) = a`, then `W_(A,B)(ℚ)` contains `a`
independent points.

It is a joint statement: its conclusion follows from the manuscript's Theorem 1.3 (p. 2), proved
through its criterion for extracting points (Theorem 15.1, p. 873), applied to `E` and carried to
`W_(A,B)`; the formal library states that conclusion with no hypothesis.

Lean: `ShortModelJointStatement`, with `W_(A,B)` written as Tau Ceti's `WeierstrassCurve.shortCurve`.

(OAI26lib, `BSD/RADCOM/HasOrder.lean`, `HasOrder` and `LowerShort`; `BSD/RADCOM/EC/Defs.lean`,
`Curve`; `BSD/RADCOM/Join/Part24.lean`, `Join.LowerShort`.)

**Checks.**

- 37a1, `y² + y = x³ − x`, is carried to `y² = x³ − 16x + 16` by `X = 4x`, `Y = 8y + 4`, with
  `4·(−16)³ + 27·16² = −9472 ≠ 0`; its L-function has order `1`, and the point `(0, 4)`, the image of
  the generator `(0, 0)`, has infinite order, so the conclusion at `a = 1` holds, as Gross, Zagier and
  Kolyvagin give for analytic rank `1` (GZ86, Theorem (7.3); ArithmeticStatisticsPartVI, *Heegner
  logarithm and low rank*).
- Independence is not nonvanishing: on 11a1 the nonzero point `(5, 5)` is torsion (Conventions).

*Needs:* §§2.2, 3.1, 4.1 and 5.3; Tau Ceti `WeierstrassCurve.shortCurve`; for a Check only,
ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*).

### Examples

37a1 for the radial bound and the short-model statement (5.1, 5.4); 11a1 for the completed function
(5.2).

### Dependencies

5.1 needs 2.2. 5.2 needs 2.2, 5.1 and EllipticCurveModularity Layer R29.6. 5.3 needs 2.2, 4.1, 5.1
and 5.2. 5.4 needs 2.2, 3.1, 4.1 and 5.3. In a Check only, 5.2 also uses
EllipticCurvePeriodsAndModularParametrizations §3.4. In Checks only, 5.3 and 5.4 use
ArithmeticStatisticsPartVI Layer 4.

## Layer 6: the rank equality from the joint statements

### 6.1 The upper bound

Prove: if `RB(E)` holds for every elliptic curve `E` over `ℚ`, then `Upper(E)` holds for every `E`.
Route: existence and uniqueness of the L-function and its nonvanishing on `Re s > 3/2` are 2.2,
unconditionally; the order is `RB(E)`.

(OAI26lib, `EllipticRank/UpperOfArithmetic.lean`, `upper_of_arithmetic`; `EllipticRank.lean`, `upper`.)

**Checks.**

- The nonvanishing on `Re s > 3/2` needs no joint statement: for 11a1 at `s = 2` the Euler product is a
  convergent product of positive factors such as `8/13` and `121/120`.

*Needs:* §§2.2, 2.3 and 5.1.

### 6.2 The lower bound

Prove: if the conclusion of the short-model joint statement holds, then for every elliptic `E` over
`ℚ`, every L-function `L` of `E` and every `m ∈ ℕ` with `m ≤ ord(L, 1)`, `E(ℚ)` contains `m`
independent points; in particular `Lower(E)`. Route: for `m = 0` take the empty family. For `m > 0`,
`ord(L, 1) = a` is a natural number (2.2) with `a ≥ m > 0`. Carry `E` to a short Weierstrass form
(`WeierstrassCurve.exists_variableChange_isShortNF`, since `2` and `3` are invertible in `ℚ`) and then,
by the change with `u = 1/D`, `r = s = t = 0`, where `D` is a positive integer with `D⁴a₄` and `D⁶a₆`
integers (a common denominator of `a₄` and `a₆` is one), to `W_(A,B)` with `A = D⁴a₄` and `B = D⁶a₆`
(Tau Ceti `WeierstrassCurve.shortCurve_a₄_a₆` and `WeierstrassCurve.smul_shortCurve`);
`4A³ + 27B² ≠ 0` because the discriminant `−16(4A³ + 27B²)` of `W_(A,B)` is a nonzero multiple of
that of `E`. The statement, with `E` itself as the witness, gives `a` independent points of
`W_(A,B)(ℚ)`, and the group isomorphism `WeierstrassCurve.Affine.Point.addEquivVariableChange`
carries them to `a` independent points of `E(ℚ)`, of which the first `m` are independent.
`Module.le_rank_iff` gives `m ≤ rk(E)`.

The finiteness of `ord(L, 1)` comes from 2.2 and not from the upper bound, so this deduction needs
only the short-model statement: the two inequalities are proved independently, as the manuscript
says of its own proofs (OAI26BSD p. 2, before Theorem 1.2; its paragraph *Organization of the
proof*, p. 11, assigns them to Parts I and II).

(OAI26lib, `BSD/RADCOM/ShortBridge.lean`, `reduce_short`, `independent_of_short`, `lower_of_short`;
`BSD/RADCOM.lean`, `independent`.)

**Checks.**

- The scaling direction: `y² = x³ + x/16 + 1/64` with `D = 2` is carried by `u = 1/2` to
  `y² = x³ + x + 1`, since Mathlib's change multiplies `a₄` by `u^(−4) = 16` and `a₆` by
  `u^(−6) = 64`; the change with `u = 2` would give `a₄ = 1/256`, not an integer.

*Needs:* §§2.2, 2.3 and 5.4; Mathlib `WeierstrassCurve.exists_variableChange_isShortNF`,
`WeierstrassCurve.VariableChange`, `Module.le_rank_iff`; Tau Ceti
`WeierstrassCurve.Affine.Point.addEquivVariableChange`, `WeierstrassCurve.shortCurve`,
`WeierstrassCurve.shortCurve_a₄_a₆`, `WeierstrassCurve.smul_shortCurve`.

### 6.3 The rank equality

Prove:

- **(a)** If `Upper(E)` and `Lower(E)` hold for every `E`, then `RI` holds (2.3).
- **(b)** If the arithmetic joint statement and the short-model joint statement hold, then `RI` and
  `HM` hold, and for every elliptic curve `E` over `ℚ`, `WeierstrassCurve.WeakBirchSwinnertonDyer E`
  and the weak assertion of EllipticCurvePeriodsAndModularParametrizations §3.7 hold. Route: `P(1/2)`
  holds (4.1 (c)); every `E` is modular in coefficient form (3.2); the arithmetic joint statement gives
  `RB`, `ZF` and `Rad` for every `E`, hence `Upper` (6.1); the short-model joint statement then gives its
  conclusion, hence `Lower` (6.2); (a) gives `RI`, and 2.4 the other three.
- **(c)** The same conclusion holds under the arithmetic joint statement, the short-model joint
  statement and `P(1/2)` as hypotheses, without 4.1 (c).

Lean: `rankEquality_of_jointStatements_of_uniformPrimeCount` is (c), for every elliptic `E` over `ℚ`
and without the assertion of EllipticCurvePeriodsAndModularParametrizations §3.7 (Conventions,
*Formal statements*); (b), which is (c) together with 4.1 (c), is stated here only.

(OAI26BSD Theorem 1.1, p. 1; OAI26lib, `BSD/Assembly.lean`, `of_bounds`; `BSD/RADCOM.lean`, `main`;
`BSD/RADCOM/Join/Part24.lean`, `Join.Lower` and `Join.MainStatement`; OAI26CC, `BSD.lean`.)

**Checks.**

- The ranks and analytic ranks `0, 0` for 11a1, `1, 1` for 37a1, `2, 2` for 389a1 and `3, 3` for 5077a1
  (EllipticCurvePeriodsAndModularParametrizations §3.4 and worked examples `389.a1` and `5077.a1`) agree
  with `RI`; the last two lie outside analytic rank at most `1`, the range of the theorem of Gross,
  Zagier and Kolyvagin (Zhang14, pp. 193–195), and for them the equality is verified curve by curve:
  for 5077a1, the rank is BGZ85, §2, pp. 475–476, and the triple zero BGZ85, p. 479.

*Needs:* §§2.3, 2.4, 3.2, 4.1, 5.3, 5.4, 6.1 and 6.2; for a Check only,
EllipticCurvePeriodsAndModularParametrizations §3.4 and its worked examples `389.a1` and `5077.a1`.

### Examples

The four curves 11a1, 37a1, 389a1 and 5077a1 (6.3).

### Dependencies

6.1 needs 2.2, 2.3 and 5.1. 6.2 needs 2.2, 2.3 and 5.4. 6.3 needs 2.3, 2.4, 3.2, 4.1, 5.3, 5.4, 6.1 and
6.2. In a Check only, 6.3 also uses EllipticCurvePeriodsAndModularParametrizations §3.4 and the worked
examples `389.a1` and `5077.a1` of EllipticCurvePeriodsAndModularParametrizations.

## Worked examples

- **11a1**, `y² + y = x³ − x² − 10x − 20`, conductor `11`: `P₂(T) = 1 + 2T + 2T²`, `P₁₁(T) = 1 − T`;
  torsion `ℤ/5` generated by `(5, 5)`; rank `0`, `L(E, 1) ≈ 0.2538`, sign `+1`, Fricke eigenvalue `−1`.
- **37a1**, `y² + y = x³ − x`, conductor `37`: `P₃₇(T) = 1 + T`; rank `1`, generator `(0, 0)`; simple
  zero at `1`; short model `y² = x³ − 16x + 16` with the point `(0, 4)`.
- **389a1**, `y² + y = x³ + x² − 2x`: rank `2`, independent points `(−1, 1)` and `(0, 0)`; order `2` at
  `1`.
- **5077a1**, `y² + y = x³ − 7x + 6`: rank `3`; order `3` at `1`.

## Downstream consumers

- Statements about the order of vanishing of `L(E, s)` that read it through the Tau Ceti weak predicate,
  through EllipticCurvePeriodsAndModularParametrizations §3.7 or through a meromorphic continuation use
  the bridge of 1.2 and 2.4 to pass between the three.
- Applications of the rank equality (weighted counts of prime powers, ranks of quadratic twists,
  Tunnell's criterion for congruent numbers) can be stated given `RI` (6.3). Tunnell83 proves one
  direction of the criterion and derives the other from the conjecture of Birch and Swinnerton-Dyer
  (Theorem 4 and the conjecture after it, p. 330).
- Proofs of the arithmetic and the short-model joint statements (5.3, 5.4) give, through Layer 6, the
  rank equality of 6.3 (b): `RI`, `HM` and the weak predicate for every elliptic curve over `ℚ`. That
  equality is one of the three results in which the programme of ArithmeticTensorProductFormula ends,
  given the inputs that programme names. The prime count `P(σ)` of 4.1, with its clause (b), is used by
  PressureLawsAndTaggedPackets. Both roadmaps restate parts of the formal library OAI26lib, and this
  roadmap relies on neither.

## Scope and ownership

Owned here: the three readings of the order of a Dirichlet series and their comparison (Layer 1);
the Euler product of `L(E, s)` over the rational primes with the `ℚ_p` polynomials, in the formal
library's indexing (2.1; EllipticCurvePeriodsAndModularParametrizations §3.2 has the product over the
primes of a number field); the L-functions of an elliptic curve over `ℚ` (2.2); the meromorphic and the
internal rank statements, the upper and lower statements, and their comparison with the library's weak
predicates (2.3, 2.4); modularity in coefficient form and its derivation (Layer 3); the prime count
with one constant on `[1, ∞)`, in the formal library's form (4.1;
RiemannHypothesisStatementsAndConsequences §9.9 has the `O`-bounds for large `y`); the rank bound, the
zero-free statement, the radial bound and the two joint statements (Layer 5); and the deduction of the
rank equality (Layer 6).

Stated by other roadmaps or already in the library, and used above:

- The Euler product over the primes of a number field and the nonvanishing of `L(W, s)` on
  `Re s > 3/2`: EllipticCurvePeriodsAndModularParametrizations §3.2. Continuations on convex domains,
  the analytic rank and the weak and strong statements over a number field:
  EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4 and 3.7.
- Elliptic coefficient summability, the attached newform with its local factors and coefficients, the
  transport from completions to `ℚ_p`, and the entire completed L-function with its sign:
  EllipticCurveModularity Layers R29.3, R29.4 and R29.6.
- The weak predicate `WeierstrassCurve.WeakBirchSwinnertonDyer`, which realises EllipticCurves §7.3;
  continuations of L-series and entire extensions, and the finiteness of the order of every
  continuation of the L-series of a Weierstrass curve; the agreement of meromorphic functions equal on
  a half-plane; the branches of the local polynomial; Mordell–Weil over number fields (EllipticCurves
  Layer 6); the Hasse bound (EllipticCurves Layer 3); newforms, their Fricke signs and their
  coefficients at the primes of the level; the Fricke matrix; the short Weierstrass curve
  `y² = x³ + Ax + B` and its scalings: already in Tau Ceti.
- Prime counts under a zero-free half-plane and under `RiemannHypothesis`:
  RiemannHypothesisStatementsAndConsequences §9.9. `RiemannHypothesis` as a theorem:
  GeneralizedRiemannHypothesisFromWindowBounds §5.2.
- The theorem of Gross, Zagier and Kolyvagin in analytic rank at most one, named only in Checks:
  ArithmeticStatisticsPartVI, *Heegner logarithm and low rank*.

This roadmap does not prove the two joint statements; they enter its theorems as hypotheses
(Conventions). The manuscript OAI26BSD proves the
rank bound in its Part I, taking the order of vanishing from OAI26RHE, and the short-model statement
in its Part II (through Theorems 12.1, 13.6, 14.3 and 15.1, pp. 756–873); its formal library closes
both through its own form of modularity and its own statements on the zeros of zeta functions of
number fields. None of these is restated or relied on here. The leading coefficient and the
Tate–Shafarevich group are EllipticCurves §§7.2–7.3 and EllipticCurvePeriodsAndModularParametrizations
§§3.6–3.7. The location of the zeros of `L(E, s)` through sums of Frobenius traces, beyond the
equivalence of 5.2, is outside this roadmap. The manuscript's applications
(OAI26BSD Corollaries 16.1, 16.3, 16.5 and 16.7, pp. 889–891) are consumers of `RI`; its Corollary
16.9 (p. 892) is an algorithm.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry/EllipticCurve/LFunction.lean`: `WeierstrassCurve.localPolynomial`,
  `WeierstrassCurve.localPowerSeries`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries`; used in
  Layers 2, 3 and 5.
- `AlgebraicGeometry/EllipticCurve/Reduction.lean`:
  `WeierstrassCurve.hasGoodReduction_iff_isElliptic_reduction`, used in 3.2.
  `AlgebraicGeometry/EllipticCurve/NormalForms.lean`: `WeierstrassCurve.exists_variableChange_isShortNF`;
  `AlgebraicGeometry/EllipticCurve/VariableChange.lean`: `WeierstrassCurve.VariableChange` and its
  action; used in 5.4 and 6.2.
- `NumberTheory/ArithmeticFunction/LFunction.lean`: `ArithmeticFunction.eulerProduct`;
  `NumberTheory/EulerProduct/Basic.lean`: `EulerProduct.eulerProduct_hasProd`;
  `NumberTheory/Padics/HeightOneSpectrum.lean`: `Rat.HeightOneSpectrum.primesEquiv`;
  `NumberTheory/Padics/RingHoms.lean`: `PadicInt.residueField`; used in 2.1 and 3.2.
- `NumberTheory/LSeries/Basic.lean`, `Convergence.lean`, `Deriv.lean` and `Injectivity.lean`: `LSeries`,
  `LSeries.abscissaOfAbsConv`, `LSeriesSummable_iff_of_re_eq_re`, `LSeries_analyticOnNhd`,
  `LSeries_eventually_eq_zero_iff'`; used in Layer 1.
- `Analysis/Meromorphic/Basic.lean`, `Order.lean` and `NormalForm.lean`: `Meromorphic`,
  `meromorphicOrderAt`, `meromorphicOrderAt_congr`, `AnalyticAt.meromorphicOrderAt_eq`,
  `MeromorphicOn.isClopen_setOfPred_meromorphicOrderAt_eq_top`, `toMeromorphicNFOn`,
  `MeromorphicNFAt.meromorphicOrderAt_nonneg_iff_analyticAt`; `Analysis/Analytic/Order.lean`:
  `analyticOrderAt`; `Analysis/Analytic/Uniqueness.lean`:
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; `Analysis/Normed/Module/Connected.lean`:
  `Set.Countable.isPathConnected_compl_of_one_lt_rank`; `Analysis/Convex/PathConnected.lean`:
  `Convex.isPreconnected`; used in Layers 1, 2 and 5.
- `Topology/Algebra/InfiniteSum/Defs.lean`: `HasProd`, `HasProd.unique`; used in 2.1, 2.2 and 5.1.
- `Analysis/SpecialFunctions/Gamma/Basic.lean` and `Beta.lean`: `Complex.Gamma`, `Complex.Gamma_zero`,
  `Complex.Gamma_neg_nat_eq_zero`, `Complex.Gamma_ne_zero_of_re_pos`,
  `Complex.differentiable_one_div_Gamma`; used in 2.2 and 5.2.
- `NumberTheory/ModularForms/Basic.lean`, `CongruenceSubgroups.lean`, `SlashActions.lean` and
  `QExpansion.lean`: `CuspForm`, `CongruenceSubgroup.Gamma0`, the slash action `SlashAction`
  (notation `f ∣[k] γ`, with the factor `abs(det γ)^(k − 1)`), `ModularForm.hasSum_qExpansion`;
  `Analysis/Complex/Periodic.lean`: `Function.Periodic.qParam`; used in Layer 3.
- `NumberTheory/Chebyshev.lean`: `Chebyshev.theta`, `Chebyshev.theta_le_log4_mul_x`;
  `NumberTheory/LSeries/RiemannZeta.lean`: `riemannZeta`, `RiemannHypothesis`; used in 4.1.
- `LinearAlgebra/Dimension/Basic.lean`, `Finrank.lean` and `StrongRankCondition.lean`: `Module.rank`,
  `Module.finrank`, `Module.le_rank_iff`, `Module.finrank_eq_rank`; used in 2.3, 2.4 and 6.2.

### From Tau Ceti

- `TauCeti/NumberTheory/LSeries/Continuation.lean` and `EntireExtension.lean`:
  `LSeries.IsContinuationOn`, `LSeries.IsContinuationOn.eqOn_of_subset`, `LSeries.HasEntireExtension`,
  `LSeries.HasEntireExtension.exists_isContinuationOn_univ`,
  `LSeries.HasEntireExtension.of_extension_of_eq_on_lt_re`; used in 1.2, 2.2 and 2.4.
- `TauCeti/Analysis/Meromorphic/Continuation.lean`:
  `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`, `TauCeti.meromorphicContinuation`; used in
  1.1 and 1.2. `TauCeti/Analysis/Meromorphic/ZeroFree.lean`: `TauCeti.ZeroFreeRightOf`, used in 4.1.
- `TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Statement.lean`:
  `WeierstrassCurve.WeakBirchSwinnertonDyer`, used in 2.4 and 6.3.
- `TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Basic.lean`:
  `WeierstrassCurve.isMultiplicative_LFunction`, `WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn`;
  `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`: `WeierstrassCurve.hasse_bound`;
  `TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean`:
  `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`,
  `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction`; used in 2.1, 2.2 and 3.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.lean`:
  `WeierstrassCurve.Affine.fg_point_of_numberField`, used in 2.4.
  `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean`:
  `WeierstrassCurve.Affine.Point.addEquivVariableChange`, used in 6.2.
  `TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean`: `WeierstrassCurve.shortCurve`,
  `WeierstrassCurve.shortCurve_a₄_a₆`, `WeierstrassCurve.smul_shortCurve`; used in 5.4 and 6.2.
- `TauCeti/NumberTheory/ModularForms/AtkinLehner/Sign.lean`: `HeckeRing.GL2.Newform.toCuspFormGamma0`,
  `HeckeRing.GL2.Newform.coe_toCuspFormGamma0`; `Newforms/Fricke.lean`:
  `HeckeRing.GL2.Newform.normalizedFrickeOperatorCusp_eq_frickeSign_smul`,
  `HeckeRing.GL2.Newform.frickeSign_eq_one_or_neg_one`; `Fricke/Normalized.lean`:
  `TauCeti.coe_normalizedFrickeOperatorCusp`; `Fricke/Matrix.lean`: `TauCeti.frickeGL`, the matrix
  `!![0, -1; N, 0]` in `GL (Fin 2) ℝ`; `AtkinLehner/Normalizer.lean`:
  `TauCeti.atkinLehnerNormalizer_weight_two`; `Newforms/BadPrime/Classification.lean`:
  `HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff`; used in 3.1 and 3.2.

### From TauCetiRoadmap.EllipticCurvePeriodsAndModularParametrizations

- §3.2: the Euler product of `L(W, s)` over the primes of a number field and `L(W, s) ≠ 0` on
  `Re s > 3/2`, with positivity for real `s`; used in 2.1 and 2.2.
- §3.3: continuations on open convex domains containing `{Re s > 3/2}` and `1`, and over `ℚ` the
  entire continuation obtained from EllipticCurveModularity Layer R29.6; used in 2.2 and 2.4.
- §3.4: the analytic rank `(analyticOrderAt F 1).toNat` of a continuation, used in 2.4, and the
  values for 11a1 and 37a1, named in Checks of 2.1, 2.2, 5.2 and 6.3.
- §3.7: the weak assertion over a number field; used in 2.4 and 6.3.
- The worked examples `389.a1` and `5077.a1`, named in Checks of 2.3 and 6.3.

### From TauCetiRoadmap.EllipticCurveModularity

- Layer R29.3: the attached newform, of trivial character; used in 3.2.
- Layer R29.4: every local factor in Mathlib's convention is that of an attached newform at its level,
  every Dirichlet coefficient agrees with the newform's, the prime-power recurrences, and the transport
  of local polynomials from completions of `ℚ` to `ℚ_p`; used in 2.1 and 3.2.
- Layer R29.6: elliptic coefficient summability on `Re s > 3/2`; the existence of an attached newform
  (*The three equivalent modularity formulations*); the entire completed function
  `N^(s/2)(2π)^(−s)Γ(s)L(E, s)` with `Λ(s) = w Λ(2 − s)`, `w = ±1`; used in 2.1, 2.2, 3.2 and 5.2.

### From TauCetiRoadmap.EllipticCurves

- Layer 3: the Hasse bound; used in 3.2.
- Layer 6: the Mordell–Weil theorem over number fields; used in 2.4.
- §7.3: the statement-only weak and strong statements over `ℚ`, realised by Tau Ceti's
  `WeierstrassCurve.WeakBirchSwinnertonDyer`; used in 2.4.

### From TauCetiRoadmap.RiemannHypothesisStatementsAndConsequences

- §9.2: zero-free half-planes; used in 4.1.
- §9.9: `θ(y) − y = O(y^σ log² y)` with an absolute constant when `ζ` is zero-free right of
  `σ ∈ [1/2, 1)`, and `O(√y log² y)` under `RiemannHypothesis`; used in 4.1.

### From TauCetiRoadmap.GeneralizedRiemannHypothesisFromWindowBounds

- §5.2: `RiemannHypothesis` as a theorem; used in 4.1 (c) and through it in 6.3 (b).

### From TauCetiRoadmap.ArithmeticStatisticsPartVI

- Layer 4, *Heegner logarithm and low rank*: the implication from analytic rank at most one to the
  same algebraic rank, named in Checks of 2.4, 5.3 and 5.4.

## References

- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI
  Math Release preprint, December 19, 2026 edition (openai/math, commit 25d68c0, `paper.pdf`); not
  refereed. Theorem 1.1 and Section 1 (p. 1); Theorems 1.2 and 1.3 with the sentence before them,
  Section 1.1 (p. 2); Section 1.3 with its use of [36, Corollary 1.4] (p. 4); paragraph *Organization
  of the proof* (p. 11);
  Theorems 12.1 (p. 756), 13.6 (p. 796), 14.3 (p. 828) and 15.1 (p. 873); Corollaries 16.1 and 16.3
  (p. 889), 16.5 (p. 890), 16.7 (p. 891) and 16.9 (p. 892).
- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*,
  OpenAI Math Release preprint, December 19, 2026 edition (same repository and commit); not refereed.
  Theorem 1.1 (p. 1); Corollary 1.4 (p. 3).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (openai/math,
  commit 25d68c0, folder `lean/OAI/NumberTheory`), cited by path and declaration name: `BSD/` and
  `BSD/RADCOM/`, `EllipticRank/`, `RankCircuits/` and `Transcendence/MixedTate/Modular/Newform.lean`.
- [OAI26CC] OpenAI, comparator statement file `lean/ComparatorChallenges/BSD.lean` with `BSD.json`
  (same repository and commit).
- [BGZ85] J. P. Buhler, B. H. Gross and D. B. Zagier, *On the conjecture of Birch and Swinnerton-Dyer
  for an elliptic curve of rank 3*, Math. Comp. 44 (1985), 473–481. §2 (pp. 475–476), the rank of
  5077a1; p. 479, its triple zero at `1`.
- [BSD65] B. J. Birch and H. P. F. Swinnerton-Dyer, *Notes on elliptic curves. II*, J. reine angew.
  Math. 218 (1965), 79–108. Conjecture (A) (p. 79); the zeta function (2.2) (p. 82).
- [GZ86] B. H. Gross and D. B. Zagier, *Heegner points and derivatives of L-series*, Invent. Math. 84
  (1986), 225–320. Theorem (6.3) (p. 230); Theorem (7.3) (p. 231).
- [Schoenfeld76] L. Schoenfeld, *Sharper bounds for the Chebyshev functions θ(x) and ψ(x). II*,
  Math. Comp. 30 (1976), 337–360. Theorem 10, (6.3) (p. 337).
- [Tunnell83] J. B. Tunnell, *A classical Diophantine problem and modular forms of weight 3/2*,
  Invent. Math. 72 (1983), 323–334. Theorem 4 and the conjecture after it (p. 330).
- [Zhang14] W. Zhang, *Selmer groups and the indivisibility of Heegner points*, Cambridge J. Math. 2
  (2014), 191–253. Pp. 193–195, the theorem of Gross, Zagier and Kolyvagin in analytic rank at most
  one, cited by the locator OAI26BSD gives (p. 2).
