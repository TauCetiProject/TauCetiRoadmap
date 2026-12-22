# Roadmap: zeros of elliptic L-functions

**Summary.** Let `E` be an elliptic curve over `ℚ` of conductor `N` and
`Λ(E, s) = N^(s/2) (2π)^(−s) Γ(s) L(E, s)` its completed L-function, entire with
`Λ(E, 2 − s) = ±Λ(E, s)`, so that the critical line is `Re s = 1`. At a prime `p` write the local
polynomial as `(1 − αX)(1 − βX)` and put `b(p^j) = (α^j + β^j) p^(−j/2)`, a real number of absolute value
at most `2` (at good primes `2 cos(jθ_p)`). For a width `h > 0` the **tent sum** of `E` is

    T_(E,h)(d) = Σ_(p, j ≥ 1) (log p) p^(−j/2) b(p^j) · max(h − |d − j log p|, 0),

a finite sum for each real `d`, weighing the prime powers whose logarithm lies within `h` of `d` by a
triangle. The roadmap proves that tent sums control the zeros of `Λ(E, s)` in both directions:

- **A zero criterion.** If a sequence `a` with `a(1) = 0` has an absolutely convergent Dirichlet series
  far to the right, `0 < h ≤ log 2`, and the tent sum of `a` grows more slowly than every exponential,
  then a function meromorphic on `Re z > 0` whose negative logarithmic derivative is that Dirichlet
  series far to the right has neither zeros nor poles on `Re z > 0`. The growth bound must be two-sided.
- **The Riemann hypothesis for `E` from tent sums.** If `T_(E,h)` is bounded for one `h ∈ (0, log 2]`,
  every zero of `Λ(E, s)` has real part `1`. Over a number field the same bound makes every
  meromorphic continuation of the L-series of an elliptic curve free of zeros and poles on `Re s > 1`.
- **The converse.** For every `E`, every zero of `Λ(E, s)` has real part `1` exactly when `T_(E,h)` is
  bounded for every `h > 0`, exactly when it is bounded for one `h ∈ (0, log 2]`. Then
  `T_(E,h)(d) = −r h² + O_E(1)` for `d ≥ h`, uniformly in the width `h`, with `r` the order of `L(E, s)`
  at `s = 1`, and
  `−Σ_(p^j ≤ e^x) (x − j log p)(log p) p^(−j/2) b(p^j) = (r/2) x² + (log(2π/√N) + γ) x + O(1)`. The same
  equivalence holds for every L-function record with an Euler sum, gamma shifts of real part at least
  `−1/2`, a functional equation, and a completed function with no pole and of order at most one.
- **Symmetric powers.** For `m ≥ 1`, if the completed L-function of `Sym^m E`, divided by the
  completed zeta function when `E` has complex multiplication and `4 | m`, is entire with a functional
  equation, bounded tent sums put its zeros on `Re s = (m + 1)/2`.

So the tent bound for `E` is not weaker than the Riemann hypothesis for `L(E, s)`: it is equivalent to
it, and the roadmap proves no unconditional statement about zeros. An unrefereed manuscript (OpenAI,
2026) asserts the tent bound for every `E` and every symmetric power; that derivation is not part of the
roadmap.

The roadmap rests on these neighbours: EllipticCurvePeriodsAndModularParametrizations supplies the
Euler product of the L-series and its nonvanishing; EllipticCurveModularity the entire continuation and
functional equation of `Λ(E, s)`; ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and
Tau Ceti the L-function records, their Riemann hypothesis, Hadamard factorization, Laplace transforms
and the growth of strong functional-equation pairs; ModularityAndLanglandsExtensions the symmetric
powers.

## How to read the build

Layer 1 defines the Frobenius power sums and the logarithmic derivative of the L-series of an elliptic
curve over every number field. Layer 2 defines completions of `L(E, s)`, the statement on zeros, and
shows that a completion has order at most one. Layer 3 is general analysis: tent sums of a Dirichlet
series, their Laplace transform and the zero criterion. Layer 4 applies it to elliptic curves. Layer 5
proves the explicit formula for tent sums of an L-function record and with it the converse, the
equivalence and the weighted count of prime powers. Layer 6 treats the symmetric powers.

## Conventions

- **Curves and fields.** `K` is a number field and `W : WeierstrassCurve K` with `[W.IsElliptic]`;
  `E : WeierstrassCurve ℚ` with `[E.IsElliptic]`. `𝔭` runs over the maximal ideals of `𝓞_K`
  (Mathlib's `HeightOneSpectrum (𝓞 K)`), `q = N𝔭` is its norm, `p` runs over the rational primes,
  and `j ≥ 1`. The local polynomial `P_𝔭 ∈ ℤ[X]` is Mathlib's `localPolynomial` of `W` base-changed to
  the completion at `𝔭`, over its valuation ring: `1 − a_𝔭X + qX²`, `1 − X`, `1 + X` or `1`.
- **Normalisations.** Elliptic statements are in the arithmetic normalisation: centre `s = 1`,
  functional equation `s ↦ 2 − s`. L-function records (Tau Ceti's `AnalyticLFunctionData`) are in the
  analytic normalisation: centre `1/2`, functional equation `s ↦ 1 − conj s` through the dual record.
  The elliptic record of 5.4 passes between them by `s ↦ s + 1/2`.
- **Zeros.** A zero of `f` at `ρ` is `0 < meromorphicOrderAt f ρ`, a pole is a negative order; no
  value of a function is read at a pole, where Mathlib's total functions take junk values
  (`Complex.Gamma 0 = 0`). "Zero-free right of `σ`" is Tau Ceti's `TauCeti.ZeroFreeRightOf`.
- **Tents and ramps.** For `h > 0`, the tent is `τ_h(x) = max(h − |x|, 0)` and the ramp is
  `x₊ = max(x, 0)`. The tent kernel is `K_h(z) = (2 sinh(hz/2)/z)²` for `z ≠ 0` and `K_h(0) = h²`; it
  is entire and even, and it is the bilateral Laplace transform of `τ_h`.
- **Laplace transforms.** "Laplace transform" is Tau Ceti's `TauCeti.HasLaplace f z w μ`: absolute
  convergence of `∫ e^(−zt) f(t) dμ` together with its value. The one-sided transform uses the default
  measure on `(0, ∞)`, the bilateral one Lebesgue measure on `ℝ`.
- **Tent sums.** For `a : ℕ → ℂ`, the tent sum `T_h[a](d) = Σ_(n ≥ 1) a(n) τ_h(d − log n)` and the ramp
  sum `R[a](x) = Σ_(n ≥ 1) a(n) (x − log n)₊`. The elliptic tent sum is `T_(E,h) = T_h[n ↦ Λ_E(n)/n]`,
  with `Λ_E` the coefficients of the logarithmic derivative (1.2); at `n = p^j` the weight
  `Λ_E(n)/n` is `(log p) p^(−j/2) b(p^j)`.
- **Frobenius power sums.** `a_j(𝔭)` is the sum of the `j`-th powers of the reciprocal roots of
  `P_𝔭` (1.1), an integer; `b(𝔭^j) = a_j(𝔭) q^(−j/2)` is its normalisation by the norm of `𝔭`, not by
  the residue characteristic. These are power sums, not Dirichlet coefficients: for 11a1 at `p = 2`
  the power sum `a_2 = 0` while the Dirichlet coefficient at `4` is `2` (1.1).
- **Formal statements.** `Suggested.lean` states the zero criterion (3.4), the elliptic Riemann
  hypothesis from tent sums and its number-field form (4.2, 4.3), the explicit formula and the
  equivalence for records (5.2, 5.3), the elliptic equivalence with its centre term (5.5) and the
  weighted count (5.7), with the definitions they need: Frobenius power sums, elliptic von Mangoldt
  coefficients, completions, the elliptic Riemann hypothesis, tents, the tent kernel, tent and ramp sums,
  and Euler sums. The critical-line statement for symmetric powers (6.3) is not statable at the pins,
  which have no completed symmetric-power L-function, only its Euler factor at a prime of good
  reduction. The other targets, their API and the Checks are stated here only.

## Layer 1: Frobenius power sums and the logarithmic derivative

The local data at every prime and the Dirichlet series of `−L′/L` for a Weierstrass curve over any
number field. The Euler product itself is EllipticCurvePeriodsAndModularParametrizations §3.2; this
layer reads its logarithmic derivative.

### 1.1 Power sums of the reciprocal roots of a local polynomial

Let `R` be a discrete valuation ring with fraction field `F` and finite residue field of order `q`,
and `W` a Weierstrass curve over `F`. Define the **Frobenius power sums** `a_j(W, R) ∈ ℤ`, `j ≥ 1`, as
the coefficients of the power series `−X P′(X) P(X)^(−1) ∈ ℤ⟦X⟧`, where `P = W.localPolynomial R`
has constant term `1`, so that `P^(−1)` is Mathlib's `W.localPowerSeries R`. Prove:

- If `P = (1 − αX)(1 − βX)` over a field containing `α` and `β` (with `β = 0` when `deg P ≤ 1` and
  `α = β = 0` when `P = 1`), then `a_j = α^j + β^j` for every `j ≥ 1`.
- At good reduction, with `a = q + 1 − #W̃(𝔽_q)`: `a_1 = a`, `a_2 = a² − 2q` and
  `a_(j+1) = a·a_j − q·a_(j−1)` for `j ≥ 2`; at split multiplicative, nonsplit multiplicative and
  additive reduction `a_j = 1`, `(−1)^j` and `0`.
- At good reduction, `a_j = q^j + 1 − #W̃(𝔽_(q^j))`, the point count of the reduction over the
  extension of degree `j`, by the zeta function of an elliptic curve over a finite field.
- Hasse: at good reduction `|a_j| ≤ 2 q^(j/2)`, and at bad reduction `|a_j| ≤ 1`. So the normalised
  power sum `b_j = a_j q^(−j/2)` is real with `|b_j| ≤ 2`; at good reduction `b_j = 2 cos(jθ)` where
  `2√q cos θ = a`, `θ ∈ [0, π]`, and at bad reduction `b_j = (a/√q)^j` with `a ∈ {1, −1, 0}`.
- Newton's identity with the Dirichlet coefficients `c_j` of `W.localPowerSeries R`:
  `j c_j = Σ_(i=1)^j a_i c_(j−i)`.

Lean: `frobeniusPowerSum`, defined for every `j` (its value at `j = 0` is `0`).

(OAI26RHE Section 1.1, pp. 2–3, and the definition of `b` before Definition 11.12, p. 972, for the
weights at good and bad primes.)

**Checks.**

- 11a1 at `p = 2`: `P = 1 + 2X + 2X²`, roots of the reversed polynomial `−1 ± i`, so
  `(a_1, a_2, a_3, a_4) = (−2, 0, 4, −8)` and `(b_1, b_2, b_3, b_4) = (−√2, 0, √2, −2)`. Newton's
  identity gives the Dirichlet coefficients `c = (1, −2, 2, 0, −4)`; normalising them instead would
  give `c_2/2 = 1 ≠ b_2 = 0`.
- The point counts of 11a1 over `𝔽_2, 𝔽_4, 𝔽_8, 𝔽_16` are `3 − a_1 = 5`, `5 − a_2 = 5`, `9 − a_3 = 5`
  and `17 − a_4 = 25`, each divisible by `5`, as the rational `5`-torsion point of 11a1 requires.
- 11a1 at its split multiplicative prime `11`: `P = 1 − X`, `a_j = 1`, `b_j = 11^(−j/2)`.
- 11a1 over `ℚ(√5)`, where `2` is inert: the prime above `2` has `q = 4`, `P = 1 + 4X²`,
  `a_1 = 0`, `a_2 = −8`, so `b_1 = 0` and `b_2 = −8/4 = −2`, which is `b_4` of 11a1 over `ℚ`.
  Normalising by the residue characteristic `2` instead of `q = 4` would give `−4`.

*Needs:* Mathlib `WeierstrassCurve.localPolynomial`, `WeierstrassCurve.localPowerSeries`,
`Polynomial.derivative`, `PowerSeries`; Tau Ceti `WeierstrassCurve.hasse_bound`,
`WeierstrassCurve.frobeniusTrace`; EllipticCurves Layer 3 and EllipticCurves §4.1.

### 1.2 The elliptic logarithmic derivative over a number field

For `W` over `K`, define the **elliptic von Mangoldt coefficients**
`Λ_W(n) = Σ (log N𝔭) a_j(𝔭)`, the finite sum over the pairs `(𝔭, j)` with `j ≥ 1` and `N𝔭^j = n`;
`Λ_W(n) = 0` unless `n` is a prime power. Prove:

- `|Λ_W(n)| ≤ 2 [K : ℚ] Λ(n) √n` for every `n ≥ 1`, with `Λ` the von Mangoldt function.
- `W.LSeries` is analytic and nonzero on `Re s > 3/2`, and there
  `−logDeriv W.LSeries s = Σ_(n ≥ 1) Λ_W(n) n^(−s)`, the series converging absolutely; equivalently
  `−W.LSeries′/W.LSeries = Σ_𝔭 Σ_j (log N𝔭)(α_𝔭^j + β_𝔭^j) N𝔭^(−js)`.
- For `Re z > 1/2`, `−logDeriv W.LSeries (1 + z) = LSeries (n ↦ Λ_W(n)/n) z`, and each pair `(𝔭, j)`
  with `N𝔭^j = n` contributes `(log N𝔭) N𝔭^(−j/2) b(𝔭^j)` to the weight `Λ_W(n)/n`; over `ℚ` the norm
  `p^j` determines the pair, so `Λ_E(p^j)/p^j = (log p) p^(−j/2) b(p^j)`.

Route: the Euler product of EllipticCurvePeriodsAndModularParametrizations §3.2 converges absolutely
and locally uniformly on `Re s > 3/2`, with nonzero factors; Mathlib's `logDeriv_tprod_eq_tsum` turns
it into the sum of the local logarithmic derivatives, and the local term is
`−d/ds log P_𝔭(q^(−s))^(−1) = (log q) Σ_j a_j(𝔭) q^(−js)` by the definition of `a_j` in 1.1. The bound
uses `|a_j| ≤ 2 q^(j/2)` and that at most `[K : ℚ]` primes lie above `p`, with `Σ f_𝔭 ≤ [K : ℚ]`.

Lean: `ellipticVonMangoldt`, real-valued, with the completion of `K` at `𝔭` for the local data.

(OAI26RHE Section 1.1, p. 3, and Bob13 (arXiv v1) Section 2.1, equation (1), for the expansion over
`ℚ`; the form over a number field is derived here from the Euler product over the primes of `K`.)

**Checks.**

- `Λ_W(1) = 0`: there is no pair with `N𝔭^j = 1`.
- 11a1 over `ℚ`: `Λ_E(2) = −2 log 2`, `Λ_E(4) = 0`, `Λ_E(8) = 4 log 2`, `Λ_E(16) = −8 log 2`.
- 11a1 over `ℚ(√17)`, where `2` splits into two primes of norm `2`: `Λ_W(2) = −4 log 2`, within the
  bound `4√2 log 2`. The bound without the factor `[K : ℚ]` would be `2√2 log 2 < 4 log 2`, so the
  degree is needed. The weight `Λ_W(2)/2 = −2 log 2` is the sum of the two contributions
  `(log 2) 2^(−1/2) (−√2) = −log 2`; a single one would give `−log 2`.
- 11a1 over `ℚ(√5)`: `Λ_W(2) = 0` (no prime of norm `2`) and `Λ_W(16) = (log 4)(−8) = −16 log 2`. These
  are `Λ_E(n) + Λ_(E⊗χ)(n)` for the quadratic twist by the character `χ` of `ℚ(√5)`, whose power sums at
  `2` are `χ(2)^j a_j = (−1)^j a_j`: `−2 log 2 + 2 log 2 = 0` and `−8 log 2 − 8 log 2`, as the
  factorisation `L(W, s) = L(E, s) L(E ⊗ χ, s)` of a quadratic base change (EllipticCurveModularity
  Layer R29.6) requires.

*Needs:* 1.1; EllipticCurvePeriodsAndModularParametrizations §3.2; EllipticCurveModularity
Layer R29.6 (*Elliptic coefficient summability*, and *Quadratic base change factorization* for a
Check); Mathlib `logDeriv_tprod_eq_tsum`, `LSeries_analyticOnNhd`, `LSeriesSummable`,
`ArithmeticFunction.vonMangoldt`.

### 1.3 Rational primes and the `ℚ_p` factors

For `K = ℚ`, index the local data by rational primes. Prove:

- At `v ∈ HeightOneSpectrum (𝓞 ℚ)` above `p`, `Λ_E(p^j) = (log p) a_j(E/ℚ_p)`, with `a_j(E/ℚ_p)` the
  power sums of `(E.baseChange ℚ_[p]).localPolynomial ℤ_[p]`: by EllipticCurveModularity Layer R29.4
  that polynomial equals the local polynomial over the completion at `v`, so `a_j` may be computed
  over `ℚ_p`.
- At a prime of good reduction, `b(p^j) = 2 cos(j θ_p)` with Tau Ceti's `WeierstrassCurve.frobeniusAngle`
  `θ_p`, and `a_j(p) = 2 p^(j/2) cos(j θ_p)`; at a bad prime `b(p^j) = (a_p/√p)^j`.

(OAI26RHE Section 1.1, pp. 2–3; OAI26lib `RankCircuits/Arithmetic.lean`, `HW.localFactor`.)

**Checks.**

- 11a1 at `2`: `cos θ_2 = −2/(2√2)`, so `θ_2 = 3π/4` and `2 cos(3jπ/4) = −√2, 0, √2, −2` for
  `j = 1, …, 4`, agreeing with 1.1.
- 37a1 at its nonsplit multiplicative prime `37`: `P = 1 + X`, `b(37^j) = (−1)^j 37^(−j/2)`.

*Needs:* 1.1, 1.2; EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet
coefficients*); Mathlib `Rat.HeightOneSpectrum.adicCompletion.padicEquiv`,
`Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv`; Tau Ceti
`WeierstrassCurve.frobeniusAngle`, `WeierstrassCurve.cos_frobeniusAngle`,
`WeierstrassCurve.map_localPolynomial_eq_mul`.

### Examples

11a1 over `ℚ`, `ℚ(√5)` and `ℚ(√17)` (1.1, 1.2); 37a1 at its nonsplit prime (1.3).

### Dependencies

1.1 needs EllipticCurves Layer 3, EllipticCurves §4.1 and the pinned libraries. 1.2 needs 1.1,
EllipticCurvePeriodsAndModularParametrizations §3.2 and EllipticCurveModularity Layer R29.6
(*Elliptic coefficient summability*; a Check of 1.2 uses *Quadratic base change factorization*
there). 1.3 needs 1.1, 1.2 and EllipticCurveModularity Layer R29.4 (*The bad factors and all
Dirichlet coefficients*).

## Layer 2: completions of the elliptic L-function and the statement on zeros

The notion of a completion of `L(E, s)`, its existence and uniqueness, the statement that every zero of
the completion lies on `Re s = 1`, with its bridges to the predicates of the library, and the order of
growth of a completion; the bridge to the Riemann hypothesis of an L-function record is 5.4, below.

### 2.1 Completions

Define a **completion** of `E` of level `N` and sign `w` as a pair `(L, Λ)` of entire functions such
that `L(s) = E.LSeries s` for `Re s > 3/2`, `N ≥ 1` is a natural number, `w ∈ {1, −1}`,
`Λ(s) = N^(s/2) (2π)^(−s) Γ(s) L(s)` for `Re s > 0` (principal powers) and `Λ(2 − s) = w Λ(s)` for
every `s ∈ ℂ`. A completion of `E` is a completion of some level and some sign. Prove:

- **Same zeros.** If `(L, Λ)` is a completion, `meromorphicOrderAt Λ s = meromorphicOrderAt L s` for
  `Re s > 0`, since `N^(s/2)(2π)^(−s)Γ(s)` is analytic and nonzero there.
- **Uniqueness.** A completion determines its level and its sign, and `E` has at most one completion.
  Route: two completions share `L`, the L-function of `E`, since an entire function that agrees with
  `E.LSeries` on `Re s > 3/2` is the L-function of `E` and `E` has only one (RankAndOrderOfVanishing
  §2.2); `Λ` is not identically zero there, because `E.LSeries` does not vanish on `Re s > 3/2`; on
  `0 < Re s < 2` the two relations give `w′(N′/N)^(s/2) Λ(s) = w (N′/N)^(1 − s/2) Λ(s)`, so
  `(N′/N)^(s − 1)` is constant on an open set where `Λ ≠ 0`, which forces `N′ = N`, then `w′ = w` and
  `Λ′ = Λ`.
- **Existence.** `E` has a completion. EllipticCurveModularity Layer R29.6 (*Continuation and the
  functional equation*) gives an entire `Λ` with the relation on `Re s > 3/2` and
  `Λ(s) = wΛ(2 − s)` for every `s` (the functional equation asked here, with `s` replaced by `2 − s`),
  where `w = ±1` and `N` is the level of the attached newform `F_E`, which is the conductor `N_E`
  (EllipticCurveModularity Layer R29.4). For such a triple `(Λ, N, w)`, RankAndOrderOfVanishing §5.2
  proves that `L(s) = Λ(s) N^(−s/2) (2π)^s / Γ(s)` is the L-function of `E` and that the relation holds
  on `Re s > 0`. The completed function is Tau Ceti's
  `CuspForm.frickeCompletedL` of `F_E` at level `N_E`, the Mellin transform of `t ↦ F_E(it/√N_E)`:
  both are entire and agree on `Re s > 3/2` through the coefficient identity `A_n(F_E) = a_n(E)`.
- **Reality.** `Λ(conj s) = conj Λ(s)` and `L(conj s) = conj L(s)`: the coefficients of `E.LFunction`
  are integers, so both sides agree on `Re s > 3/2`, and the identity theorem extends this.
- **Trivial zeros.** `L` has a simple zero at every `s = 0, −1, −2, …`, where `1/Γ` vanishes and
  `Λ(−n) = w Λ(2 + n) ≠ 0`.

Lean: `IsEllipticCompletion`, with the level and the sign as arguments.

(OAI26RHE, the paragraph before Theorem 1.1, p. 1, for the completed function and its normalisation;
OAI26lib `RankCircuits/Arithmetic.lean`, `HW.IsLFunction`, `HW.IsCompletion`, `CompletionExistence`,
and `RankCircuits/Analytic/HW/Radial.lean`, `IsLFunction.unique`, for the notions.)

**Checks.**

- The relation is asked only on `Re s > 0`. Mathlib's `Γ` takes the junk value `Γ(0) = 0`, so a
  relation on all of `ℂ` would force `Λ(0) = 0`, while `Λ(0) = w Λ(2) = w N (2π)^(−2) L(E, 2) ≠ 0`; no
  completion would exist, and every statement quantified over completions would be vacuous.
- For 11a1, `N = 11` and `w = +1`, as in the sign Check of EllipticCurveModularity Layer R29.6.
- Uniqueness of the level: for `N = 11`, `N′ = 44`, the factor `(N′/N)^(s − 1) = 4^(s − 1)` takes the
  values `1` at `s = 1` and `4` at `s = 2`, so it is not constant.
- The level must be positive: with `N = 0`, the principal power `0^(s/2)` is `0` for `s ≠ 0`, so the
  pair `(L, 0)` would satisfy both relations; the zero function has infinite order at every point,
  and the elliptic Riemann hypothesis of 2.2 would then fail for every `E`.

*Needs:* EllipticCurvePeriodsAndModularParametrizations §3.2; EllipticCurveModularity Layer R29.3
(*The newform of an elliptic curve*), EllipticCurveModularity Layer R29.4 (*The level is the
conductor* and *The bad factors and all Dirichlet coefficients*) and EllipticCurveModularity
Layer R29.6 (*Continuation and the functional equation*); RankAndOrderOfVanishing §§2.2 and 5.2;
Mathlib `Complex.Gamma_ne_zero_of_re_pos`, `Complex.differentiable_one_div_Gamma`,
`Complex.Gamma_zero`, `Complex.Gamma_neg_nat_eq_zero`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; Tau Ceti `CuspForm.frickeCompletedL`,
`CuspForm.differentiable_frickeCompletedL`.

### 2.2 The statement on zeros

Define the **elliptic Riemann hypothesis** for `E` as the statement: for every completion `(L, Λ)` of
`E`, of any level and sign, and every `s` with `0 < meromorphicOrderAt Λ s`, `Re s = 1`. Prove, for a
completion `(L, Λ)`:

- The hypothesis holds exactly when `Λ` is zero-free right of `1`, exactly when `L` is zero-free
  right of `1`, and exactly when the zero-free statement `ZF(E)` of RankAndOrderOfVanishing §5.1 holds,
  that is, `L(s) ≠ 0` for every `s` with `Re s > 1`, `L` being the L-function of `E` (2.1). Route:
  RankAndOrderOfVanishing §5.2, for the triple `(Λ, N, w)`, whose hypotheses a completion meets, makes
  `ZF(E)` equivalent to every zero of `Λ` having real part `1`; this is the hypothesis, since a
  completion is unique (2.1) and the entire function `Λ`, not identically zero, vanishes exactly where
  its order is positive. The two zero-free forms follow because `L` and `Λ` have the same orders on
  `Re s > 0` (2.1) and a positive order of the entire function `L`, not identically zero, is a vanishing
  value.
- By 2.1 the hypothesis is not vacuous: it holds exactly when every zero of the entire completed
  function of EllipticCurveModularity Layer R29.6 has real part `1`.
- It is invariant under isogeny over `ℚ`: isogenous curves have the same `E.LFunction` (Tau Ceti
  `TauCeti.Isogeny.LFunction_eq`), hence the same completions.

Lean: `EllipticRiemannHypothesis`.

(OAI26RHE Theorem 1.1, p. 1, for the statement; OAI26lib `RankCircuits/Arithmetic.lean`,
`HW.EllipticRH`, and `RankCircuits/Analytic/HW/Radial.lean`, `IsCompletion.zero_iff`.)

**Checks.**

- The statement reads `Λ`, not `L`: by the last clause of 2.1, `L` vanishes at `0, −1, −2, …`, so
  "every zero of `L` has real part `1`" is false for every `E`.
- Zero-free right of `1` is the right threshold: a zero at `1 + 0.1 + it` would reflect to `1 − 0.1 − it`;
  zero-freeness right of `3/2` (the Euler product) says nothing about the strip `1 < Re s ≤ 3/2`.

*Needs:* 2.1; RiemannHypothesisStatementsAndConsequences §9.2; RankAndOrderOfVanishing §§5.1 and
5.2; Tau Ceti `TauCeti.ZeroFreeRightOf`,
`TauCeti.Isogeny.LFunction_eq`; Mathlib `meromorphicOrderAt`.

### 2.3 Finite order of Fricke-completed L-functions of cusp forms

Let `Γ` be an arithmetic subgroup of `GL₂(ℝ)`, `k` an integer, `f` a cusp form of weight `k` on `Γ` and
`N` a positive integer. Prove that the entire function `CuspForm.frickeCompletedL f N`, the Mellin
transform of `t ↦ f(it/√N)`, has order at most one: there is a constant `C` with
`‖frickeCompletedL f N s‖ ≤ exp(C (1 + ‖s‖) log(2 + ‖s‖))` for every `s ∈ ℂ`, hence
`TauCeti.OrderLE (frickeCompletedL f N) 1`. Consequently, for every completion `(L, Λ)` of `E`, the
function `Λ` has order at most one, and so has `s ↦ Λ(s + 1/2)`.

Route. For `k ≤ 0` the form, and with it the function, is `0`. For `k > 0`,
`frickeCompletedL f N s = N^(s/2) Λ_f(s)`, with `Λ_f` Mathlib's completed L-function of `f`
(Tau Ceti `CuspForm.frickeCompletedL_eq_cpow_mul_Λ`). `Λ_f` is the completed function of a strong
functional-equation pair (Mathlib `CuspForm.isStrongFEPair`) whose kernels `t ↦ f(it)` and
`t ↦ (f|S)(it)` decay exponentially as `t → ∞`, because `f` and its translate `f|S` by the inversion
`S`, a cusp form on the conjugate arithmetic subgroup, vanish at `i∞` (Mathlib
`CuspFormClass.exp_decay_atImInfty`). For such a pair Tau Ceti's `IsStrongFEPair.orderLE_Λ` gives
order at most one, by bounding the Mellin integral split at `t = 1`; `s ↦ N^(s/2)` has order at most
one (`TauCeti.orderLE_cpow_mul`), and a product of functions of order at most one has order at most
one (`TauCeti.OrderLE.mul`). For a completion of `E`, `Λ` is `frickeCompletedL` of the newform `F_E`
at level `N_E` (2.1), and a translate of the variable keeps the order (`TauCeti.OrderLE.comp_mul_add`).

(OAI26RHE, proof of Lemma 11.13, p. 973, for the consequence for `E`: the Mellin integral of its
newform split at height one, and the growth bound `exp(O((1 + |z|) log(2 + |z|)))`.)

**Checks.**

- The order is exactly one, not less: for 11a1 and real `σ → ∞`, `Λ(σ) = 11^(σ/2) (2π)^(−σ) Γ(σ) L(E, σ)`
  with `L(E, σ) → 1`, which grows like `exp(σ log σ)` and is `O(exp(σ^A))` for no `A < 1`.
- Both kernels must decay: `Γ(s)` is the Mellin transform of `t ↦ e^(−t)`, which decays as `t → ∞` but
  tends to `1` as `t → 0`, and `Γ` has poles at `0, −1, −2, …`; the decay of `f|S` at `i∞` is the decay
  of `f(it/√N)` as `t → 0` that makes the transform entire.
- In weight `k ≤ 0` every cusp form is `0`, and so is its completed function, of order at most one.

*Needs:* 2.1; Mathlib `ModularForm.Λ`, `CuspForm.isStrongFEPair`, `CuspFormClass.exp_decay_atImInfty`;
Tau Ceti `CuspForm.frickeCompletedL`, `CuspForm.frickeCompletedL_eq_cpow_mul_Λ`,
`IsStrongFEPair.orderLE_Λ`, `TauCeti.orderLE_cpow_mul`, `TauCeti.OrderLE.mul`,
`TauCeti.OrderLE.comp_mul_add`.

### Examples

11a1 (level `11`, sign `+1`) and its isogenous curves 11a2 and 11a3, which share one completion
(2.1, 2.2); the growth of the completion of 11a1 on the real axis (2.3).

### Dependencies

2.1 needs EllipticCurvePeriodsAndModularParametrizations §3.2, EllipticCurveModularity Layer R29.3
(*The newform of an elliptic curve*), EllipticCurveModularity Layer R29.4 (*The level is the
conductor* and *The bad factors and all Dirichlet coefficients*), EllipticCurveModularity Layer R29.6
(*Continuation and the functional equation*) and RankAndOrderOfVanishing §§2.2 and 5.2. 2.2 needs 2.1,
RiemannHypothesisStatementsAndConsequences §9.2 and RankAndOrderOfVanishing §§5.1 and 5.2. 2.3 needs
2.1 and the pinned libraries.

## Layer 3: tent sums of Dirichlet series and a zero criterion

General analysis, with no elliptic input: the Laplace transform of a tent sum is the tent kernel
times the Dirichlet series, and a tent sum of subexponential growth continues the Dirichlet series
holomorphically to `Re z > 0`.

### 3.1 Tents, ramps and tent sums

Define the tent `τ_h`, the ramp, the tent kernel `K_h`, and for `a : ℕ → ℂ` the **tent sum**
`T_h[a](d) = Σ_(n ≥ 1) a(n) τ_h(d − log n)` and the **ramp sum** `R[a](x) = Σ_(n ≥ 1) a(n)(x − log n)₊`,
as in the conventions. Prove:

- `T_h[a](d)` is a finite sum (over `e^(d−h) < n < e^(d+h)`), continuous and piecewise linear in `d`,
  and linear in `a`; `R[a]` is continuous, piecewise linear and `0` on `(−∞, 0]`.
- `τ_h(x) = (x + h)₊ − 2x₊ + (x − h)₊`, hence `T_h[a](d) = R[a](d + h) − 2R[a](d) + R[a](d − h)`: the tent
  sum is the second difference of the ramp sum.
- If `a(1) = 0` and `h ≤ log 2`, then `T_h[a](d) = 0` for `d ≤ 0`: every tent `τ_h(· − log n)` with
  `n ≥ 2` is supported in `[log n − h, log n + h] ⊂ [0, ∞)`.
- `∫_ℝ τ_h(x) e^(−zx) dx = K_h(z)` for every `z ∈ ℂ`; `K_h` is entire and even, positive on `ℝ`, and
  its zeros are the points `2πik/h` with `k ∈ ℤ ∖ {0}`, all on the imaginary axis.

Lean: `tent`, `tentKernel`, `tentSum` and `rampSum`; the sums run over `n ≥ 1`, so the value of `a` at
`0` is never read.

(OAI26RHE p. 6, the triangle weight as the length of `I ∩ (J − j log p)` for `I = (0, h)`,
`J = (d, d + h)`; p. 978, the transform of the triangle.)

**Checks.**

- `K_h(0) = h² = ∫ τ_h`, and the second-difference identity at `x = 0` reads `h − 0 + 0 = τ_h(0)`.
- `h = log 2` and `a` the indicator of `n = 2`: `T(d) = τ_h(d − log 2)`, which vanishes at `d = 0`
  exactly. For `h = 1 > log 2`, `T(0) = 1 − log 2 > 0`, so the vanishing on `(−∞, 0]` fails.

*Needs:* Mathlib `intervalIntegral`, `Complex.sinh`, `Real.log`.

### 3.2 The Laplace transform of a tent sum

Let `a : ℕ → ℂ` with `a(1) = 0`, let `0 < h ≤ log 2`, and let `z ∈ ℂ` with
`LSeriesSummable a (Re z)`. Then `T_h[a]` has one-sided Laplace transform `K_h(z) · LSeries a z` at
`z`: the integral `∫_0^∞ T_h[a](d) e^(−zd) dd` converges absolutely and equals
`(2 sinh(hz/2)/z)² Σ_n a(n) n^(−z)`. Route: by 3.1 each tent lies in `[0, ∞)`, its transform is
`n^(−z) K_h(z)` by translation, and Fubini–Tonelli applies because
`Σ_n |a(n)| ∫ τ_h(d − log n) e^(−d Re z) dd = K_h(Re z) Σ_n |a(n)| n^(−Re z)` is finite.

The bilateral form needs neither `a(1) = 0` nor `h ≤ log 2`: for every `a : ℕ → ℂ`, every `h > 0` and
every `z` with `LSeriesSummable a (Re z)`, `T_h[a]` has bilateral Laplace transform `K_h(z) · LSeries a z`
at `z` (Lebesgue measure on `ℝ`), by the same Fubini–Tonelli argument, since
`∫_ℝ τ_h(d − log n) e^(−zd) dd = n^(−z) K_h(z)` by 3.1 and translation. The one-sided statement above is
the case in which `T_h[a]` vanishes on `(−∞, 0]` (3.1). The ramp sum has the same property with `1/z²`
in place of `K_h(z)`: for every `a : ℕ → ℂ` and every `z` with `Re z > 0` and
`LSeriesSummable a (Re z)`, `R[a]` has bilateral Laplace transform `LSeries a z / z²` at `z`, because
`∫_ℝ (x − log n)₊ e^(−zx) dx = n^(−z)/z²` and `Σ_n |a(n)| ∫ (x − log n)₊ e^(−x Re z) dx` equals
`(Re z)^(−2) Σ_n |a(n)| n^(−Re z)`, which is finite; as `R[a]` vanishes on `(−∞, 0]` (3.1), this is also
its one-sided transform.

(OAI26RHE display (1.3), p. 7, and the end of the proof of Theorem 11.17, p. 978, for the elliptic and
symmetric-power weights.)

**Checks.**

- `a` the indicator of `n = 2`: the transform of `τ_h(d − log 2)` is `K_h(z) 2^(−z)`.
- `a(1) = 0` is needed: for `a` the indicator of `n = 1`, `T_h[a] = τ_h`, whose one-sided transform at
  `z = 0` is `h²/2`, not `K_h(0) = h²`; its bilateral transform at `0` is `∫_ℝ τ_h = h² = K_h(0)`, as the
  bilateral form says.
- Elliptic instance: for `a(n) = Λ_E(n)/n`, `LSeries a z = −L′/L(E, 1 + z)` by 1.2, which is the
  manuscript's identity (1.3).

*Needs:* 3.1; Tau Ceti `TauCeti.HasLaplace`, `TauCeti.HasLaplace.unique`; Mathlib `LSeriesSummable`,
`MeasureTheory.integral_tsum`.

### 3.3 Holomorphy from subexponential growth

Let `a` and `h` be as in 3.2, let `σ_a ≥ 0` be such that `LSeriesSummable a σ` for every `σ > σ_a`, and
let `0 ≤ σ₁ ≤ σ_a`. Suppose that `d ↦ T_h[a](d) e^(−εd)` is integrable on `(0, ∞)` for every `ε > σ₁`;
this holds when `T_h[a]` is bounded, or of polynomial growth, and `σ₁ = 0`. Then the Laplace transform
`Φ` of `T_h[a]` is holomorphic on `Re z > σ₁`, the quotient `G = Φ / K_h` is holomorphic on `Re z > σ₁`,
and `G = LSeries a` on `Re z > σ_a`. Route: a convergent Laplace integral is holomorphic in the open
half-plane of convergence (Tau Ceti); `K_h` has no zero with `Re z > 0` (3.1); on `Re z > σ_a` the two
transforms agree by 3.2.

(OAI26RHE p. 7, the paragraph after Figure 1.)

**Checks.**

- For `a = 0`: `T = 0`, `Φ = G = 0`.
- For `a(n) = Λ(n)/√n` (the zeta weights), `T_h[a](d) ≥ 0` grows like `K_h(1/2) e^(d/2)` by the prime
  number theorem, so the growth hypothesis holds for `σ₁ = 1/2` and fails for every smaller `σ₁`,
  matching the pole of `−ζ′/ζ(z + 1/2)` at `z = 1/2`.

*Needs:* 3.1, 3.2; Tau Ceti `TauCeti.differentiableOn_of_hasLaplace_re_gt`; Mathlib `LSeries_analyticOnNhd`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

### 3.4 The zero criterion

Let `a`, `h`, `σ_a` and `σ₁` be as in 3.3, with the growth hypothesis of 3.3. Let `F` be meromorphic on
`Re z > σ₁`, analytic and nonzero on `Re z > σ_a`, with `−logDeriv F = LSeries a` there. Then
`meromorphicOrderAt F z = 0` for every `z` with `Re z > σ₁`: `F` has neither zeros nor poles there.
Route: `F` is not locally zero at any point of the connected half-plane, so its orders are finite; at a
point of order `k ≠ 0`, `F = (z − z₀)^k g` with `g` analytic and nonzero, so `−logDeriv F` has a simple
pole with residue `−k`; but `−logDeriv F = G` on `Re z > σ_a`, hence on the half-plane minus the
discrete set of zeros and poles, and `G` is holomorphic there (3.3).

Lean: `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum`.

(OAI26RHE display (1.3) and the paragraph after it, p. 7; the end of the proof of Theorem 11.17,
p. 978.)

**Checks.**

- A one-sided bound does not suffice. For `a(n) = −Λ(n)/√n`, `LSeries a z = ζ′/ζ(z + 1/2)` and
  `F(z) = 1/ζ(z + 1/2)` has a zero at `z = 1/2`; here `T_h[a](d) ≤ 0` for every `d`, bounded above, and
  `T_h[a](d) ~ −K_h(1/2) e^(d/2)`, so the two-sided growth hypothesis fails, as it must.
- Symmetrically, `a(n) = Λ(n)/√n`, `F(z) = ζ(z + 1/2)` with a pole at `z = 1/2`: `T_h[a] ≥ 0` is bounded
  below and unbounded above.
- `a = 0`: the criterion says that a meromorphic `F` with `F′ = 0` on `Re z > σ_a` is a nonzero
  constant, which has order `0` everywhere.
- The factor `K_h` cannot cancel a pole of `G`: its zeros lie on `Re z = 0`, outside the half-plane.

*Needs:* 3.3; Mathlib `MeromorphicOn`, `meromorphicOrderAt`, `logDeriv`,
`MeromorphicOn.meromorphicOrderAt_ne_top_of_isPreconnected`, `meromorphicOrderAt_eq_int_iff`.

### Examples

The zeta weights `±Λ(n)/√n` (3.3, 3.4) and single prime powers (3.1, 3.2).

### Dependencies

3.1 needs the pinned libraries only; 3.2 needs 3.1, and its third Check uses 1.2; 3.3 needs 3.1 and 3.2;
3.4 needs 3.3. No elliptic input enters a statement of this layer.

## Layer 4: zeros of elliptic L-functions from bounded tent sums

The tent hypothesis for an elliptic curve and the deduction of the statement on zeros, over `ℚ` and
in zero-free form over every number field.

### 4.1 The tent hypothesis

For `E` over `ℚ` and `h > 0` the **elliptic tent sum** is `T_(E,h) = T_h[n ↦ Λ_E(n)/n]`, that is
`T_(E,h)(d) = Σ_(p, j) (log p) p^(−j/2) b(p^j) τ_h(d − j log p)`; for `W` over `K` it is
`T_(W,h) = T_h[n ↦ Λ_W(n)/n]`. Define the **tent hypothesis** for `E`: there is `h₀ > 0` such that
`T_(E,h)` is bounded on `[0, ∞)` for every `h ∈ (0, h₀)`. Prove:

- The terms with `j ≥ 2` form a bounded function of `d ≥ 0`, for every `h > 0`: the squares contribute
  at most `2h Σ (log p)/p` over the primes `p` with `|2 log p − d| < h`, which is at most
  `2h θ(e^((d+h)/2)) e^(−(d−h)/2) ≤ 2h (log 4) e^h` by Chebyshev's bound `θ(y) ≤ (log 4) y`, and the cubes
  and higher powers converge absolutely. So the tent hypothesis concerns the prime terms alone.
- The hypothesis depends only on `E.LFunction`, so it is invariant under isogeny over `ℚ`.

The prime terms carry the whole difficulty: their absolute values sum to at most
`Σ_p (log p) · 2 p^(−1/2) τ_h(d − log p)`, which by the prime number theorem is asymptotic to
`2 K_h(1/2) e^(d/2)` as `d → ∞`, so a bound on `T_(E,h)` asks for cancellation of exponential size among
the Frobenius traces.

(OAI26RHE display (1.2), p. 4, and the remarks that one width suffices and that only the prime terms
need cancellation, p. 6.)

**Checks.**

- For 11a1 the prime term at `p = 2` has weight `(log 2) 2^(−1/2) b(2) = (log 2) 2^(−1/2) (−√2) = −log 2`;
  with `h = log 2` it contributes `−(log 2)²` to `T_(E,h)(log 2)`, and nothing at `d = 0`.

*Needs:* 1.2, 1.3, 3.1; Mathlib `Chebyshev.theta_le_log4_mul_x`; Tau Ceti `TauCeti.Isogeny.LFunction_eq`.

### 4.2 The elliptic Riemann hypothesis from bounded tent sums

Let `E` be an elliptic curve over `ℚ`, and suppose that for one `h ∈ (0, log 2]` the function
`d ↦ T_(E,h)(d) e^(−εd)` is integrable on `(0, ∞)` for every `ε > 0` (for instance, `T_(E,h)` bounded).
Then the elliptic Riemann hypothesis holds for `E`: every zero of `Λ(E, s)` has real part `1`. In
particular the tent hypothesis of 4.1 implies it, and with 2.1 every zero of the completed function of
EllipticCurveModularity Layer R29.6 has real part `1`. Route: for a completion `(L, Λ)` apply 3.4 with
`a(n) = Λ_E(n)/n`, `σ_a = 1/2`, `σ₁ = 0` and `F(z) = L(1 + z)`, entire, equal to `E.LSeries(1 + z)` on
`Re z > 1/2` and nonzero there, with `−logDeriv F = LSeries a` (1.2); so `L` has no zero on `Re s > 1`,
and 2.2 concludes.

Lean: `ellipticRiemannHypothesis_of_integrableOn_tentSum`.

(OAI26RHE Theorem 1.1, p. 1; the proof of Theorem 11.17, pp. 976–978, and the passage to the arithmetic
normalisation after it, p. 978.)

**Checks.**

- `h ≤ log 2` is used through 3.2: for a larger width the tent at `2` meets `d < 0`, and the one-sided
  Laplace identity fails when the weight at `2` is nonzero, as for 11a1, whose weight at `2` is
  `−log 2` (3.1, 3.2). It need not fail otherwise: for `y² = x³ − x` the weights at `2`, `3` and `4`
  vanish (additive reduction at `2`, `a_3 = 0`), the first nonzero one is `Λ_E(5)/5 = −(2/5) log 5`, and
  the identity holds for every `h ≤ log 5`.
- The hypothesis is two-sided (3.4).

*Needs:* 1.2, 2.1, 2.2, 3.4, 4.1; EllipticCurvePeriodsAndModularParametrizations §3.2;
EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*).

### 4.3 Number fields

Let `W` be an elliptic Weierstrass curve over a number field `K`, and suppose that for one
`h ∈ (0, log 2]` the function `d ↦ T_(W,h)(d) e^(−εd)` is integrable on `(0, ∞)` for every `ε > 0`. Then
every function meromorphic on `Re s > 1` that equals `W.LSeries` on `Re s > 3/2` has neither zero nor
pole on `Re s > 1`. In particular, for a continuation `(U, F)` of
EllipticCurvePeriodsAndModularParametrizations §3.3 with `U ⊇ {Re s > 1}`, `F` has no zero on
`Re s > 1`. Route: 3.4 with `a(n) = Λ_W(n)/n` and `F(z) = (the function)(1 + z)`, by 1.2.

Lean: `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum_numberField` states the first sentence.

(The argument of OAI26RHE display (1.3) and the paragraph after it, p. 7, read over a number field.)

**Checks.**

- Over `K = ℚ` this is the zero-free half of 4.2.
- For 11a1 over `ℚ(√5)`, `T_(W,h) = T_(E,h) + T_(E⊗χ,h)` by linearity in the coefficients and the
  identity `Λ_W = Λ_E + Λ_(E⊗χ)`, the logarithmic derivative of the quadratic base change factorisation
  `L(W, s) = L(E, s) L(E ⊗ χ, s)` of EllipticCurveModularity Layer R29.6 (computed at `n = 2` and `16` in
  the Checks of 1.2): the hypothesis for the base change follows from the hypotheses for `E` and for
  its twist.

*Needs:* 1.2, 3.4, 4.1; EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.3.

### Examples

11a1 and 37a1 over `ℚ`; 11a1 over `ℚ(√5)` (4.3).

### Dependencies

4.1 needs 1.2, 1.3 and 3.1; 4.2 needs 1.2, 2.1, 2.2, 3.4 and 4.1 (its first Check uses 3.1 and 3.2),
with EllipticCurvePeriodsAndModularParametrizations §3.2 and EllipticCurveModularity Layer R29.6
(*Continuation and the functional equation*); 4.3 needs 1.2, 3.4 and 4.1 (its first Check uses 4.2)
and EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.3, and its second Check uses
EllipticCurveModularity Layer R29.6 (*Quadratic base change factorization*).

## Layer 5: the explicit formula for tent sums and the converse

For an L-function record whose completion has order at most one, the tent sums are a sum over the
zeros; under the Riemann hypothesis of the record every term is bounded. This gives the converse of
Layer 4, the equivalence, and the weighted count of prime powers.

### 5.1 Euler sums of a record

Let `d` be a Tau Ceti `AnalyticLFunctionData` with `HasDirichletAgreement`. An **Euler sum** of `d` is
`c : ℕ → ℂ` with `c(1) = 0`, `LSeriesSummable c σ` for every `σ > 1`, and, for every `s` with `Re s > 1`,
`LSeries d.coeff s ≠ 0` and `−logDeriv (LSeries d.coeff) s = LSeries c s`. The **tent sums of `d`** are
`T_h[d] = T_h[n ↦ c(n)/√n]`. Prove:

- An Euler sum is unique at every `n ≥ 1` (the coefficients of an absolutely convergent Dirichlet series
  are determined by its values on a half-plane); its value at `0` is never read.
- If moreover `d` satisfies `HasMeromorphicContinuation` (it suffices that `d.completed` is
  meromorphic on `ℂ`), then on `Re s > 1`, `d.continuedL` agrees with `LSeries d.coeff` (Tau Ceti), so
  `−logDeriv d.continuedL (1/2 + z) = LSeries (n ↦ c(n)/√n) z` for `Re z > 1/2`.
- `riemannZetaData` has the Euler sum `Λ`, the von Mangoldt function.

Lean: `IsEulerSum`.

(Suz22 Section 2.1, the Euler sum condition (S5′) of the semi-extended Selberg class.)

**Checks.**

- For `riemannZetaData`, `T_h[d](x) = Σ Λ(n) n^(−1/2) τ_h(x − log n)`, the weights of the Checks of 3.3;
  the Euler sum `Λ` has `Λ(1) = 0`, as required.
- The meromorphy in the second bullet is needed: a record with the coefficients of `ζ`, conductor `1`,
  the real gamma shift `0`, no pole, and completed function `Γ_ℝ(s) ζ(s)` on `Re s > 1` but `exp(conj s)`
  on `Re s ≤ 1` satisfies `HasDirichletAgreement` and has the Euler sum `Λ`; its completed function is
  meromorphic at no point of `Re s < 1`, so `d.continuedL = 0` (Tau Ceti), which differs from
  `LSeries d.coeff = ζ` at `2`.

*Needs:* 3.1; Tau Ceti `TauCeti.LFunctions.AnalyticLFunctionData`,
`TauCeti.LFunctions.AnalyticLFunctionData.HasDirichletAgreement`,
`TauCeti.LFunctions.AnalyticLFunctionData.HasMeromorphicContinuation`,
`TauCeti.LFunctions.AnalyticLFunctionData.continuedL`,
`TauCeti.LFunctions.AnalyticLFunctionData.HasDirichletAgreement.continuedL_eq_LSeries`,
`TauCeti.LFunctions.AnalyticLFunctionData.continuedL_of_not_meromorphic`,
`TauCeti.LFunctions.riemannZetaData`; Mathlib
`LSeries`, `LSeriesSummable`, `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`.

### 5.2 The explicit formula for tent sums

Let `d` satisfy `HasDirichletAgreement` and `HasMeromorphicContinuation`, let its entire completion have
order at most one (`OrderLE d.entireCompletion 1`), and let `c` be an Euler sum of `d`. Then for every
`h > 0` and every `x ≥ h`,

    T_h[d](x) = − Σ_w ord_w(d.continuedL) · K_h(w − 1/2) · e^((w − 1/2) x),

the sum over the points `w` where the continued L-function has a zero or a pole, with
`ord_w = meromorphicOrderAt d.continuedL w` (zeros, trivial ones included, count positively; poles
negatively), and the family is absolutely summable. No functional equation is assumed.

Route. `d.continuedL` times the polar polynomial of `d` is entire of order at most one (Tau Ceti
`orderLE_poleClearedContinuedL`) and not identically zero; choose a base point `s₀` with `Re s₀ > 1`
where it does not vanish. Hadamard's theorem at order one gives the partial-fraction expansion of its
logarithmic derivative about `s₀`, absolutely convergent, with `Σ_w |ord_w| / |w − s₀|² < ∞`; dividing by
the polar polynomial restores the finitely many polar terms. Each term
`−ord_w (1/(z − (w − 1/2)) + 1/(w − s₀))` of
`D(z) = −logDeriv d.continuedL (1/2 + z)`, multiplied by `K_h(z)`, is the bilateral Laplace transform of
`−ord_w (g_(w − 1/2) + τ_h/(w − s₀))`, where `g_u(x) = ∫_0^∞ τ_h(x − t) e^(ut) dt` equals
`K_h(u) e^(ux)` for `x ≥ h`; the constant term of the expansion is a multiple of `τ_h`, which vanishes for
`x ≥ h`. The resulting series of functions converges absolutely, locally uniformly, and dominated on
each line `Re z = σ > 1/2`: no zero or pole of `d.continuedL` has `Re w > 1`, and with `u = w − 1/2`,
`|K_h(u) e^(ux)| ≤ 4 e^((x + h) Re u)/|u|²` when `Re u ≥ 0`, and `≤ 4/|u|²` when `Re u ≤ 0` and
`x ≥ h`. Both sides of the identity then have the same bilateral Laplace transform on `Re z = σ`,
equal to `K_h(z) D(z)` (the bilateral form of 3.2 for the left side, valid for every `h > 0`), which is
integrable along the line; uniqueness of the transform (Fourier uniqueness of the damped functions,
Tau Ceti) and continuity give equality.

Lean: `hasSum_tentSum_of_isEulerSum`, with `ord_w` read from Mathlib's divisor of `d.continuedL`.

(Mes86 Section I.2, pp. 212–215, the explicit formula for test functions satisfying its conditions
(i)–(iii), which the shifted tents satisfy; OAI26RHE Lemma 11.13 and its proof, pp. 973–974.)

**Checks.**

- Sign witness, `riemannZetaData`: `d.continuedL = ζ`, with a pole at `1` (order `−1`), the
  nontrivial zeros `ρ` and the trivial zeros `−2k`; `ζ(0) = −1/2` is neither. The formula reads
  `T_h(x) = K_h(1/2) e^(x/2) − Z_h(x) − G_h(x)`, with `Z_h(x) = Σ_ρ m_ρ K_h(ρ − 1/2) e^((ρ − 1/2)x)` over
  the nontrivial zeros and `G_h(x) = Σ_(k ≥ 1) K_h(−2k − 1/2) e^(−(2k + 1/2)x)` over the trivial ones.
  The pole gives the positive main term `K_h(1/2) e^(x/2)`, matching the prime number theorem
  `Σ Λ(n) n^(−1/2) τ_h(x − log n) ≈ ∫ e^(u/2) τ_h(x − u) du = K_h(1/2) e^(x/2)`, since `K_h` is even; the
  opposite sign convention would make a sum of nonnegative terms tend to `−∞`.
- For `h = log 2`, `K_h(1/2) = 16 sinh²((log 2)/4) ≈ 0.4853`, close to `h² ≈ 0.4805`.
- A zero at the centre `w = 1/2` of order `r` contributes the constant `−r h²` (`K_h(0) = h²`); a zero at
  `1/2 + it` contributes `−K_h(it) e^(itx)` with `K_h(it) = (2 sin(ht/2)/t)² ≥ 0`.

*Needs:* 3.1, 3.2, 5.1; Tau Ceti `TauCeti.LFunctions.AnalyticLFunctionData.HasMeromorphicContinuation`,
`TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion`,
`TauCeti.LFunctions.AnalyticLFunctionData.orderLE_poleClearedContinuedL`,
`TauCeti.LFunctions.AnalyticLFunctionData.meromorphicOrderAt_continuedL`, `TauCeti.OrderLE`,
`TauCeti.hadamard_of_orderLE_one`, `TauCeti.OrderLE.logDeriv_eq_add_tsum`,
`TauCeti.OrderLE.summable_divisor_toNat_mul_norm_inv_sq`, `TauCeti.HasLaplace.fourierIntegral_probChar_eq`,
`MeasureTheory.Integrable.ae_eq_of_fourier_eq`; Mathlib `MeromorphicOn.divisor`.

### 5.3 The Riemann hypothesis of a record and bounded tent sums

Let `d` satisfy `HasDirichletAgreement`, `HasMeromorphicContinuation` with no pole (`d.polarOrder = 0`),
and `HasFunctionalEquation`; let every real and every complex gamma shift of `d` have real part at least
`−1/2`; and let `c` be an Euler sum of `d`. Then (ii) ⇒ (iii) ⇒ (iv) ⇒ (v) ⇒ (i) below; if moreover the
entire completion has order at most one, then (i) ⇒ (ii), and all five are equivalent:

- (i) `d.GeneralizedRiemannHypothesis`: every zero of `d.completed` has real part `1/2`;
- (ii) `T_h[d]` is bounded on `[0, ∞)` for every `h > 0`;
- (iii) there is `h₀ > 0` with `T_h[d]` bounded on `[0, ∞)` for every `h ∈ (0, h₀)`;
- (iv) `T_h[d]` is bounded on `[0, ∞)` for some `h ∈ (0, log 2]`;
- (v) for some `h ∈ (0, log 2]`, `x ↦ T_h[d](x) e^(−εx)` is integrable on `(0, ∞)` for every `ε > 0`.

Moreover, under (i) and order at most one, let `r` be the order of `d.continuedL` at `1/2` (the order of
`d.completed` there plus one for each gamma shift equal to `−1/2`, whose gamma pole lies at `1/2`). Then
`|T_h[d](x) + r h²| ≤ 4 Σ_(w ≠ 1/2) ord_w/|w − 1/2|²` for every `h > 0` and every `x ≥ h`, the sum over the
zeros `w ≠ 1/2` of `d.continuedL`: the centre contributes `−r h²` and the error is bounded independently
of the width. Route: (ii) ⇒ (iii) ⇒ (iv) ⇒ (v) are immediate. (v) ⇒ (i): 3.4 with
`F(z) = d.continuedL (1/2 + z)` (5.1) makes `d.continuedL` zero-free right of `1/2`, and Tau Ceti's
`HasFunctionalEquation.generalizedRiemannHypothesis_iff_zeroFreeRightOf_continuedL_of_shifts`
(RiemannHypothesisStatementsAndConsequences §9.3) gives (i); this implication uses neither the absence of
poles nor the order. (i) ⇒ (ii): in 5.2, the zeros of the completed function lie on `Re w = 1/2`, the
trivial zeros are poles of the gamma factor with `Re w ≤ 1/2` by the shift hypothesis, and there are no
poles, so every `ord_w ≥ 0`; the centre term of 5.2 is `−r K_h(0) = −r h²`, and with `u = w − 1/2` every
other term has `|K_h(u) e^(ux)| ≤ 4/|u|²` for `x ≥ h` (the bound of 5.2 for `Re u ≤ 0`), which is summable
because the order is at most one. On `[0, h)` the tent sum is a finite sum.

Lean: `generalizedRiemannHypothesis_of_integrableOn_tentSum` is (v) ⇒ (i), without the hypotheses on
poles and order, and `tfae_generalizedRiemannHypothesis_tentSum` the equivalence of the five; the bound
on the centre term is stated here only.

(OAI26RHE Lemma 11.13 with (11.9), pp. 973–974, in the rectangle form `K_E[I, J]` with `I = (0, h)` and
`J = (x, x + h)`, which is `−T_(E,h)(x)` when `h ≤ log 2` (the source takes `2h < log 2`; for a larger width
the atoms at `−j log p` also meet the rectangle); Suz22 Theorem 4.1, the formula for the second
primitive (the screw function) of a member of the semi-extended Selberg class, which holds with no
hypothesis on the zeros and gives the tent form of 5.2 through the second difference of 3.1.)

**Checks.**

- The no-pole hypothesis is needed: `riemannZetaData` satisfies (i) exactly when `RiemannHypothesis`
  holds (Tau Ceti `riemannZetaData_generalizedRiemannHypothesis_iff`), yet its tent sums grow like
  `K_h(1/2) e^(x/2)` by 5.2, so (ii) fails for it whatever its zeros.
- The functional equation is needed for (v) ⇒ (i): without it, zero-freeness right of `1/2` says
  nothing about `Re w < 1/2`.
- The centre order is read on `d.continuedL`: a real gamma shift `−1/2` puts the pole of
  `Γ_ℝ(s − 1/2)` at `1/2`, so `d.continuedL` has order `r₀ + 1` there when `d.completed` has order `r₀`,
  and the centre term of 5.2 is `−(r₀ + 1) h²`; with `r₀` in the bound, `|T_h[d](x) + r₀ h²|` would be
  at least `h²` minus a constant, unbounded in the width.

*Needs:* 3.1, 3.4, 5.1, 5.2; RiemannHypothesisStatementsAndConsequences §9.3; Tau Ceti
`TauCeti.LFunctions.AnalyticLFunctionData.HasFunctionalEquation`,
`TauCeti.LFunctions.AnalyticLFunctionData.HasFunctionalEquation.generalizedRiemannHypothesis_iff_zeroFreeRightOf_continuedL_of_shifts`,
`TauCeti.LFunctions.riemannZetaData_generalizedRiemannHypothesis_iff`.

### 5.4 The elliptic record

Let `(L, Λ)` be a completion of `E` with level `N` and sign `w` (2.1). Define the **elliptic record**
`d_E`: coefficients `n ↦ a_n(E) n^(−1/2)` (`a_n(E) = E.LFunction n`), conductor `N`, no real gamma shift,
one complex gamma shift `1/2`, root number `w`, completed function `s ↦ 2 N^(−1/4) Λ(s + 1/2)` and polar
divisor `0`. The conductor of a record is a positive integer; here it is the level `N` of the completion,
which is positive by the definition of a completion (2.1). Prove:

- `d_E` satisfies `HasDirichletAgreement` (`a_1 = 1`, degree `2`, and
  `N^(s/2) Γ_ℂ(s + 1/2) L(E, s + 1/2) = 2 N^(−1/4) Λ(s + 1/2)` on `Re s > 1`), `HasMeromorphicContinuation`
  and `HasFunctionalEquation` (from `Λ(2 − s) = wΛ(s)` and the reality of 2.1, which makes `d_E` its own
  dual).
- `n ↦ Λ_E(n)/√n` is an Euler sum of `d_E` (1.2), so `T_h[d_E] = T_(E,h)`; its gamma shift `1/2`
  satisfies the hypothesis of 5.3; and `d_E.continuedL (s) = L(E, s + 1/2)` for the entire `L` of 2.1.
- `d_E.GeneralizedRiemannHypothesis` holds exactly when the elliptic Riemann hypothesis holds for `E`:
  the zeros of `d_E.completed` are those of `Λ` translated by `−1/2` (the translation clause of
  RiemannHypothesisStatementsAndConsequences §9.2), and 2.2 applies.
- The entire completion of `d_E` has order at most one: `d_E` has no pole, so its entire completion is its
  completed function `s ↦ 2 N^(−1/4) Λ(s + 1/2)`, of order at most one by 2.3.
- `d_E` is the analytic record that the normalisation translation of LFunctions Layer 0 attaches to the
  arithmetic record of `E` of weight `1`, whose completed function is `N^(s/2) Γ_ℂ(s) L(E, s) = 2Λ(s)`.

(OAI26RHE Definition 1.2, p. 2: `Λ_1(u) = 2 N^(−1/4) Λ(E, u + 1/2)`.)

**Checks.**

- For 11a1, `d_E` has conductor `11`, degree `2`, root number `+1`, and
  `analyticConductorAt d_E (1/2) = 11 · (1 + 3)(2 + 3) = 220` in the convention of ZerosOfLFunctions
  §2.4; with the shift `0` in place of `1/2` it would be `11 · 3.5 · 4.5 = 173.25`.
- The gamma factor `Γ_ℂ(s + 1/2)` has its poles at `s = −1/2 − k`, `k ≥ 0`, which are the trivial zeros
  `w` of `d_E.continuedL` with `w − 1/2 = −(k + 1)`: in 5.2 they contribute `−K_h(−n) e^(−nx)` for
  `n ≥ 1`, the poles of `ψ(1 + z)` in `−L′/L(E, 1 + z)`.

*Needs:* 1.2, 2.1, 2.2, 2.3, 4.1, 5.1, 5.3; RiemannHypothesisStatementsAndConsequences §9.2; LFunctions Layer 0;
Mathlib `meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt`; Tau Ceti
`TauCeti.LFunctions.AnalyticLFunctionData`, `TauCeti.LFunctions.NormalizationTranslation`,
`CuspForm.frickeCompletedL`.

### 5.5 The elliptic equivalence

For every elliptic curve `E` over `ℚ` the following are equivalent: the elliptic Riemann hypothesis
for `E`; the tent hypothesis of 4.1; `T_(E,h)` bounded on `[0, ∞)` for every `h > 0`; `T_(E,h)` bounded on
`[0, ∞)` for one `h ∈ (0, log 2]`. Under them, for every `h > 0` and `x ≥ h`,

    T_(E,h)(x) = −r h² − Σ_(u > 0) m_u (4/u²)(1 − cos uh) cos(ux) − Σ_(n ≥ 1) K_h(−n) e^(−nx),

where `r` is the order of `L(E, s)` at `s = 1` and `m_u` the multiplicity of the zeros `1 ± iu`; so
`|T_(E,h)(x) + r h²| ≤ 8 Σ_(u > 0) m_u/u² + π²/6` for every `h > 0` and every `x ≥ h`, a bound that depends
on `E` and not on the width. Route: 5.3 and 5.2 for the record `d_E` of 5.4, whose pairs of zeros
`1/2 ± iu` give `K_h(±iu) = (2 sin(hu/2)/u)²` and
`2 (2 sin(hu/2)/u)² cos(ux) = (4/u²)(1 − cos uh) cos(ux)`, of absolute value at most `8/u²`, and whose
trivial zeros give `0 < K_h(−n) e^(−nx) ≤ e^(−n(x − h))/n² ≤ 1/n²` for `x ≥ h`.

Lean: `tfae_ellipticRiemannHypothesis_tentSum` is the equivalence, and
`exists_norm_tentSum_add_le_of_ellipticRiemannHypothesis` the bound, with an unnamed constant and with
`r` read as the order at `1` of the function `L` of a completion.

(OAI26RHE Lemma 11.13 with (11.9), pp. 973–974, and the proof of Theorem 11.17, p. 978.)

**Checks.**

- The centre contributes `−r h²` for every `x ≥ h`: `0` for 11a1, whose analytic rank is `0`, and `−h²`
  for 37a1, whose analytic rank is `1` (EllipticCurvePeriodsAndModularParametrizations §3.4, Checks).
- `Σ_u m_u/u² < ∞` because the completion has order at most one, so the zero series is bounded by
  `8 Σ_u m_u/u²`; the gamma series is bounded by `Σ_n 1/n² = π²/6` on `x ≥ h`.

*Needs:* 2.2, 3.1, 4.1, 4.2, 5.2, 5.3, 5.4; EllipticCurveModularity Layer R29.6 (*Continuation and the
functional equation*).

### 5.6 The ramp sum of a record

Let `d` satisfy `HasDirichletAgreement` and `HasMeromorphicContinuation` with no pole, let its entire
completion have order at most one, and let `c` be an Euler sum of `d`. Let `r` be the order of
`d.continuedL` at `1/2` and `κ` the constant term of `−logDeriv d.continuedL (1/2 + z) + r/z` at `z = 0`.
Then for every `x ≥ 0`,

    −R[n ↦ c(n)/√n](x) = (r/2) x² − κ x + B(x),
    B(x) = Σ_(w ≠ 1/2) ord_w (e^((w − 1/2)x) − 1) / (w − 1/2)²,

the sum over the zeros `w ≠ 1/2` of `d.continuedL`, trivial ones included, absolutely convergent. If
moreover every gamma shift has real part greater than `−1/2`, then
`κ = (1/2) log N + logDeriv d.gammaFactor (1/2) − A₀`, with `A₀` the constant term of the Laurent
expansion of `logDeriv d.completed` at `1/2`; under `HasFunctionalEquation`, `A₀` is purely imaginary,
and `A₀ = 0` when `d` is its own dual and `d.completed` is real on the real axis. Under (i) of 5.3 and
the shift hypothesis there, `|B(x)| ≤ 2 Σ_(w ≠ 1/2) ord_w/|w − 1/2|²` on `[0, ∞)`.

Route: the ramp sum has bilateral Laplace transform `D(z)/z²` on `Re z > 1/2` (3.2 and 5.1), with
`D(z) = −logDeriv d.continuedL (1/2 + z)`. The Hadamard expansion of 5.2, taken about the centre after
removing the factor `(s − 1/2)^r`, writes `D(z) = −r/z + κ − Σ_(w ≠ 1/2) ord_w (1/(z − u) + 1/u)` with
`u = w − 1/2`; and `(1/(z − u) + 1/u)/z² = 1/(u z (z − u))` is the bilateral transform of
`x ↦ (e^(ux) − 1)/u²` on `x ≥ 0` (and `0` on `x < 0`), while `1/z³` and `1/z²` are those of `x²₊/2` and
`x₊`. Uniqueness of the transform, as in 5.2, gives the identity.

(Suz22 Theorem 4.1 with (4.2)–(4.6), the second primitive in the semi-extended Selberg class; Mes86
Section I.2, pp. 212–215.)

**Checks.**

- `A₀` is purely imaginary: the functional equation gives
  `logDeriv d.completed (1/2 + t) = −conj (logDeriv d.completed (1/2 − conj t))`, so the Laurent expansion
  `r/t + A₀ + O(t)` satisfies `A₀ = −conj A₀`.
- A pair of zeros `1/2 ± it` of multiplicity `m` contributes
  `m ((e^(itx) − 1)/(it)² + (e^(−itx) − 1)/(−it)²) = 2m (1 − cos tx)/t²` to `B(x)`, in `[0, 4m/t²]`; a
  trivial zero `w = 1/2 − n` contributes `−(1 − e^(−nx))/n²`.
- At `x = 0` both sides vanish: `R(0) = 0` (3.1), and `B(0) = 0` termwise.

*Needs:* 3.1, 3.2, 5.1, 5.2, 5.3; Tau Ceti `TauCeti.OrderLE.logDeriv_eq_add_tsum`,
`TauCeti.LFunctions.AnalyticLFunctionData.gammaFactor`; Mathlib `Complex.digamma`.

### 5.7 The weighted count for elliptic curves

Assume the elliptic Riemann hypothesis for `E`, and let `N` be the level of its completion. Then for
every `x ≥ 0`,

    −Σ_(p^j ≤ e^x) (x − j log p)(log p) p^(−j/2) b(p^j) = (r/2) x² + (log(2π/√N) + γ) x + B(x),

with `γ` Euler's constant, `r` the order of `L(E, s)` at `s = 1`, and
`B(x) = Σ_(u > 0) m_u (2/u²)(1 − cos ux) − Σ_(n ≥ 1) (1 − e^(−nx))/n²`, the first sum over the zeros
`1 ± iu`; `B` is bounded on `[0, ∞)`. The left side is `−R[n ↦ Λ_E(n)/n](x)`. Route: 5.6 for `d_E` (5.4),
with `A₀ = 0` (`d_E` is self-dual with real completed function) and
`−κ = −(1/2) log N − logDeriv Γ_ℂ (1) = −(1/2) log N + log 2π − ψ(1) = log(2π/√N) + γ`; the pairs
`1/2 ± iu` and the trivial zeros `1/2 − n` of `d_E.continuedL` give the two sums of `B` (5.6, Checks).

Lean: `exists_norm_neg_rampSum_sub_le_of_ellipticRiemannHypothesis`, with the bounded remainder `B` in
place of its series.

(OAI26RHE Corollary 1.4 with (1.1), p. 3, and its proof, p. 978; Bob13 (arXiv v1) Section 2.1, Lemma 2.1
with equation (2), and equation (3) for a test function whose Fourier transform is a triangle; Mes86
Section II, pp. 215–216.)

**Checks.**

- For 11a1 the linear coefficient is `log 2π − (1/2) log 11 + γ = 1.837877 − 1.198948 + 0.577216 ≈ 1.216145`.
- A zero at `s = 1` contributes `x²/2`; a pair `1 ± iu` contributes `2(1 − cos ux)/u² ∈ [0, 4/u²]`.
- `B(0) = 0`, as the left side vanishes for `x < log 2`.

*Needs:* 1.2, 2.1, 2.2, 3.1, 5.4, 5.6; Mathlib `Complex.digamma_one`.

### Examples

`riemannZetaData` (5.2, 5.3, the role of the pole); the records `d_E` of 11a1 and 37a1 (5.4, 5.5, 5.7).

### Dependencies

5.1 needs 3.1 and Tau Ceti's records (its first Check uses 3.3). 5.2 needs 3.1, 3.2 and 5.1. 5.3 needs
3.1, 3.4, 5.1, 5.2 and RiemannHypothesisStatementsAndConsequences §9.3. 5.4 needs 1.2, 2.1–2.3, 4.1, 5.1
and 5.3 (its second Check uses 5.2), RiemannHypothesisStatementsAndConsequences §9.2 and LFunctions
Layer 0, and the first Check of 5.4 uses ZerosOfLFunctions §2.4. 5.5 needs 2.2, 3.1, 4.1, 4.2, 5.2–5.4
and EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*), and the first
Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4. 5.6 needs 3.1, 3.2 and 5.1–5.3.
5.7 needs 1.2, 2.1, 2.2, 3.1, 5.4 and 5.6.

## Layer 6: symmetric powers

The same deduction for the symmetric powers of `E`, in the unitary variable `u = s − m/2`, with the zeta
factor removed when `E` has complex multiplication and `4 | m`.

### 6.1 Unitary local data of symmetric powers

Let `m ≥ 1`. For each prime `p` let `P_(m,p)(X) = det(1 − X r_m(Fr_p) | W_p)`, the inverse local factor of
`Sym^m E` of ModularityAndLanglandsExtensions §4.17 in the unitary normalisation (geometric Frobenius on
`H¹`, eigenvalues multiplied by `p^(−1/2)` before the symmetric power, inertia invariants of the kernel
of the monodromy), so that `L_m(u) = L(Sym^m E, u + m/2) = Π_p P_(m,p)(p^(−u))^(−1)`. Define `b_m(p^j)` as the
coefficients of `−X P′_(m,p)/P_(m,p)`, the power sums of the reciprocal roots. Prove:

- `|b_m(p^j)| ≤ m + 1`: `W_p` has dimension at most `m + 1`, and every eigenvalue of the normalised
  Frobenius on `W_p` has absolute value at most `1`. Route, by the reduction of `E` at `p`. At good
  reduction the eigenvalues are `e^(i(m − 2k)θ_p)` (next bullet). If `E` has potentially good
  reduction, it has good reduction over a finite extension `L/ℚ_p` (EllipticCurves §4.1) and inertia
  acts on the Tate module through a finite quotient (EllipticCurves §4.3); so the monodromy is `0`
  (ArithmeticGaloisRepresentations §2.4) and `W_p` is the space of inertia invariants. If `p^f` is the
  order of the residue field of `L`, an arithmetic Frobenius of `L` acts on the Tate module as the
  `p^f`-power Frobenius of the reduction (ArithmeticGaloisRepresentations §6.1), a root of
  `X² − aX + p^f` with `a² ≤ 4p^f` (EllipticCurves §1.12 and EllipticCurves Layer 3); so a geometric
  Frobenius of `L` has eigenvalues of absolute value `p^(f/2)` on `H¹` and `p^(fm/2)` on its `m`-th
  symmetric power. It differs from the `f`-th power of a geometric Frobenius of `ℚ_p` by an element of
  inertia, which acts trivially on `W_p`, so every eigenvalue on `W_p` has absolute value `p^(m/2)`,
  and `1` after normalisation. Otherwise `j(E)` has negative valuation (the `j`-integrality criterion
  of EllipticCurves §4.1), and `E` is the twist of a Tate curve `E_q` by a quadratic
  character `η`, unramified exactly when the reduction is multiplicative (PadicHodgeTheory §9.3). The
  Weil–Deligne representation of `E_q` is `Sp(2)` (ArithmeticGaloisRepresentations §6.3), so the kernel
  of the monodromy on the `m`-th symmetric power is the `m`-th power of its kernel line, on which
  inertia acts by `η^m`: `W_p` is that line, with root `η(Fr_p)^m p^(−m/2)`, when `η^m` is unramified,
  and `0` otherwise.
- At a prime of good reduction, `b_m(p^j) = Σ_(k=0)^m e^(i(m − 2k)jθ_p)`, real, and
  `P_(m,p)(X) = TauCeti.symPowerEulerFactor m (e^(iθ_p)) (e^(−iθ_p)) X`; at multiplicative reduction
  `b_m(p^j) = (a_p/√p)^(mj)`; at additive reduction `b_m(p^j) = p^(−mj/2)` when `j(E)` has negative
  valuation and `m` is even, and `b_m(p^j) = 0` when `j(E)` has negative valuation and `m` is odd.
- The Euler product of `L_m` converges absolutely on `Re u > 1` to a nonzero value, and there
  `−L_m′/L_m(u) = Σ_(p, j) (log p) b_m(p^j) p^(−ju)`.
- Put `e_m = 1` if `E` has complex multiplication over `ℚ̄` and `4 | m`, and `e_m = 0` otherwise. On
  `Re u > 1`, `−(L_m/ζ^(e_m))′/(L_m/ζ^(e_m))(u) = Σ (log p)(b_m(p^j) − e_m) p^(−ju)`.

(OAI26RHE Definition 11.16, p. 975, and the proof of Theorem 11.17, pp. 976–977, for the unitary local
factors and the bound on their roots.)

**Checks.**

- `m = 1`: `b_1 = b` of 1.3.
- `m = 2`, 11a1 at `p = 2`: `b_2(2) = 1 + 2 cos(3π/2) = 1`, which is `a_1²/2 − 1 = 4/2 − 1` with the
  trace `a_1 = −2` of 1.1 (the power sum `a_2 = 0` would give `−1`).
- `y² = x³ − x` (complex multiplication by `ℤ[i]`) at the inert prime `3`: `a_3 = 0`, `θ_3 = π/2`, and
  `b_4(3) = 1 − 1 + 1 − 1 + 1 = 1 = e_4`, so the coefficient `b_4(3) − e_4` of the quotient vanishes.
- `y² = x³ − x` at its additive prime `2`, where `j = 1728` is integral and the reduction is
  potentially good: for `m = 1` the factor is `1` and `b(2^j) = 0` (1.3), but for `m = 4` the
  normalised fourth symmetric power contains the trivial character (its middle summand under complex
  multiplication, as `4 | m`), which is unramified at `2`, so `W_2 ≠ 0` and `P_(4,2)` has the
  reciprocal root `1`, of absolute value `1`. A rule that set the factor to `1` at every additive prime
  would lose this root, so the bound at such a prime needs the potentially good case of the first
  bullet.

*Needs:* 1.3; ModularityAndLanglandsExtensions §4.17; EllipticCurves §§1.12, 4.1 and 4.3 and
EllipticCurves Layer 3; ArithmeticGaloisRepresentations §§2.4, 6.1 and 6.3; PadicHodgeTheory §9.3; Tau Ceti
`TauCeti.symPowerEulerFactor`, `WeierstrassCurve.frobeniusAngle`.

### 6.2 The completed quotient and its continuation hypothesis

Let `Λ(Sym^m E, s)` be the completed function of ModularityAndLanglandsExtensions §4.17 and
`Λ_0(s) = Γ_ℝ(s) ζ(s)` (Mathlib's `completedRiemannZeta`). The **continuation hypothesis** `(CFE_m)` for
`E` is: the function `Q_m(u) = Λ(Sym^m E, u + m/2) / Λ_0(u)^(e_m)`, defined on `Re u > 1`, extends to an
entire function with `Q_m(1 − u) = ε_m Q_m(u)` for a constant `ε_m` of absolute value `1`. Under it, the
record `d_m` with the coefficients of `L_m/ζ^(e_m)`, conductor `N_m`, the Hodge gamma shifts of
ModularityAndLanglandsExtensions §4.17 in the unitary variable (the factor `Γ_ℝ(u)` removed when
`e_m = 1`), root number `ε_m` and completed function `N_m^(−m/4) Q_m`, satisfies `HasDirichletAgreement`, `HasMeromorphicContinuation`
with no pole and `HasFunctionalEquation` (the coefficients of `L_m` are real, so `d_m` is its own dual);
its Euler sum is `n ↦ (log p)(b_m(p^j) − e_m)` at `n = p^j` (6.1), and its gamma shifts are
nonnegative.

(OAI26RHE Definition 1.2 and the paragraph after Theorem 1.3, p. 2, for the completed function and the
sources of its continuation; Theorem 11.17 and the start of its proof, p. 976, for the continuation and
functional equation of the quotient.)

**Checks.**

- The manuscript's `Λ_m(s − m/2)` (OAI26RHE Definition 1.2) and the `Λ(Sym^m E, s)` of
  ModularityAndLanglandsExtensions §4.17 differ by the constant `N_m^(−m/4)`: the conductor factor
  `N_m^((s − m/2)/2)` is `N_m^(s/2) N_m^(−m/4)`, the factors `Γ_ℂ(u + (m − 2k)/2)` are `Γ_ℂ(s − k)`, the
  even-`m` factor `Γ_ℝ(u + ϵ)` with `ϵ ≡ m/2 mod 2` is `Γ_ℝ(s)` at `m = 2` (the middle-sign Check of
  ModularityAndLanglandsExtensions §4.17), and the finite factors are the same Weil–Deligne factors. So
  the two have the same zeros.
- At `m = 1`, `(CFE_1)` holds by 2.1, with `Q_1(u) = Λ(Sym¹E, u + 1/2) = 2 Λ(E, u + 1/2)` by the `n = 1`
  Check of ModularityAndLanglandsExtensions §4.17 (`Γ_ℂ(s) = 2(2π)^(−s)Γ(s)`); the completed function
  `N^(−1/4) Q_1` of `d_1` is `2 N^(−1/4) Λ(E, u + 1/2)`, that of `d_E` (5.4). For 11a1, `Q_1` is
  `11^(1/4) ≈ 1.821` times that completed function, so reading `Q_1` as `2 N^(−1/4) Λ(E, u + 1/2)` would be
  off by this factor.
- For `y² = x³ − x` and `m = 4` the middle summand is the trivial character, so `Λ(Sym^4 E, s)` contains
  `Λ_0(s − 2)` with its poles at `s = 2, 3`; at `m = 2` the middle summand is the quadratic character of
  `ℚ(i)` and there is no pole.

*Needs:* 5.1, 6.1; ModularityAndLanglandsExtensions §4.17; Tau Ceti
`TauCeti.LFunctions.AnalyticLFunctionData`; Mathlib `completedRiemannZeta`.

### 6.3 Zeros of symmetric power L-functions from bounded tent sums

Define the **tent hypothesis for `Sym^m E`**: there is `h₀ > 0` such that, for every `h ∈ (0, h₀)`,
`T_h[n ↦ c_m(n)/√n]` is bounded on `[0, ∞)`, where `c_m(p^j) = (log p)(b_m(p^j) − e_m)`; at `m = 1` it is
the tent hypothesis of 4.1. Prove, for `m ≥ 1`:

- Given `(CFE_m)` and the tent hypothesis for `Sym^m E` (or the growth condition (v) of 5.3 for one
  `h ∈ (0, log 2]`), every zero of `Q_m` lies on `Re u = 1/2`: every zero of
  `Λ(Sym^m E, s)/Λ_0(s − m/2)^(e_m)` has real part `(m + 1)/2`.
- Under the same hypotheses, every zero of `Λ(Sym^m E, s)` has real part `(m + 1)/2`, and its only poles
  are simple poles at `s = m/2` and `s = m/2 + 1`, present exactly when `e_m = 1`. Route: `Q_m(1) ≠ 0` and
  `Q_m(0) = ε_m Q_m(1) ≠ 0`; the zeros of `Λ_0` lie on its critical line by `RiemannHypothesis`, which
  GeneralizedRiemannHypothesisFromWindowBounds §5.2 states as a theorem (the first bullet does not use
  it), and its poles at `0` and `1` are simple.
- If moreover `Q_m` has order at most one, the tent hypothesis for `Sym^m E` is equivalent to the first
  conclusion (5.3).

Route: 5.3 (v) ⇒ (i) for the record `d_m` of 6.2.

(OAI26RHE Theorem 1.3, p. 2; Theorem 11.17 and its proof with display (11.12), pp. 976–978.)

**Checks.**

- At `m = 1` this is 4.2 in the unitary variable.
- The poles: for `y² = x³ − x` and `m = 4`, `Λ(Sym^4 E, s)` has simple poles at `2` and `3` (6.2), while for
  a curve without complex multiplication `e_4 = 0` and `Λ(Sym^4 E, s)` is entire.

*Needs:* 3.1, 4.1, 5.3, 6.1, 6.2; RiemannHypothesisStatementsAndConsequences §9.3;
GeneralizedRiemannHypothesisFromWindowBounds §5.2; Tau Ceti
`TauCeti.meromorphicOrderAt_completedRiemannZeta_one`; Mathlib `completedRiemannZeta_one_sub`.

### Examples

11a1 at `m = 2` (6.1); the curve `y² = x³ − x` with complex multiplication by `ℤ[i]` at `m = 2` and
`m = 4` (6.1–6.3).

### Dependencies

6.1 needs 1.3, ModularityAndLanglandsExtensions §4.17, EllipticCurves §§1.12, 4.1 and 4.3,
EllipticCurves Layer 3, ArithmeticGaloisRepresentations §§2.4, 6.1 and 6.3 and PadicHodgeTheory §9.3.
6.2 needs 5.1 and 6.1 (its second Check uses 2.1 and 5.4) and
ModularityAndLanglandsExtensions §4.17. 6.3 needs 3.1, 4.1, 5.3, 6.1 and 6.2 (its first Check uses 4.2),
RiemannHypothesisStatementsAndConsequences §9.3 and GeneralizedRiemannHypothesisFromWindowBounds §5.2.

## Downstream consumers

- Conditional upper bounds for the analytic rank of an elliptic curve from explicit formulas, in the
  manner of Mestre and Bober, use the weighted count of 5.7 and the centre term of 5.5.
- Explicit formulas with tent test functions for other L-function records (Dirichlet, Hecke and
  automorphic L-functions) use 5.2 and 5.3.
- Effective Sato–Tate estimates that assume the Riemann hypothesis for every symmetric power use 6.3.
- A derivation of the tent hypothesis, of 4.1 for `E` and of 6.3 for `Sym^m E`, uses 4.2 and 6.3 to
  turn it into the statements on zeros: every zero of `Λ(E, s)` has real part `1` (2.2), and, under the
  continuation hypothesis `(CFE_m)` of 6.2, every zero of `Λ(Sym^m E, s)/Λ_0(s − m/2)^(e_m)` has real
  part `(m + 1)/2`. Roadmaps of the family restating the formal library OAI26lib that accompanies
  OAI26RHE, among them ArithmeticTensorProductFormula, name the statement on zeros of 2.2 among the end
  results of their programme, reached from inputs they name. This roadmap relies on none of them.

## Scope and ownership

Owned here: the Frobenius power sums and the elliptic von Mangoldt coefficients over every number
field (1.1–1.2), the `ℚ_p` reading of the local data (1.3), completions of `L(E, s)` with their level
and sign, and the elliptic Riemann hypothesis with its forms through `TauCeti.ZeroFreeRightOf`
(2.1, 2.2), the finite order of Fricke-completed L-functions of cusp forms
(2.3; ZerosOfLFunctions §3.1 proves finite order for the Dedekind and Hecke records only), tent sums of
Dirichlet series with their Laplace transform and the zero criterion (Layer 3), the elliptic tent
hypothesis and the deductions of Layer 4, Euler sums of records, the explicit formula for tent sums of
a record, the equivalence of the Riemann hypothesis of a record with bounded tent sums, the elliptic
record, the ramp sum of a record and the weighted count (Layer 5), and the unitary data, continuation
hypothesis and critical-line statement for symmetric powers (Layer 6). Nearby statements in other
roadmaps:
PositivityOfDirichletSeriesWithKernels Layer 6 (one-sided Landau arguments for Laplace transforms),
GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3 (one-sided window bounds for Riesz remainders of
characters), RiemannHypothesisStatementsAndConsequences §8.4a (the explicit formula for Riesz remainders
of primitive characters, with the weight `y/n − 1` and not the tent), ZerosOfLFunctions §8.4 (Weil's
explicit formula for Dedekind zeta functions with smooth compactly supported test functions) and
AnalyticNumberTheoryPartI §1.8 (Weil's explicit formula in Mestre's formalism, for a pair of functions
with gamma factors, Euler products of fixed degree and a functional equation, and admissible test
functions). A shifted tent `y ↦ τ_h(x − y)` is admissible there, so for a record with a functional
equation that also meets the other hypotheses of AnalyticNumberTheoryPartI §1.8 (finitely many poles,
boundedness in vertical strips away from them, an Euler product of fixed degree with `|α_i(p)| ≤ p^c`,
and gamma shifts of non-negative real part), the formula of 5.2 is an instance of that section with the
gamma terms written as integrals; 5.2 differs in assuming no functional equation, in using an Euler sum
in place of an Euler product of fixed degree, in allowing gamma shifts of any real part, in asking order
at most one in place of boundedness in vertical strips, in writing the trivial zeros out as zeros of
the continued L-function, and in being stated on Tau Ceti's L-function records.

Stated by other roadmaps or already in the library, and used above:

- The Euler product of `W.LSeries` and its nonvanishing on `Re s > 3/2` over every number field:
  EllipticCurvePeriodsAndModularParametrizations §3.2; continuations on convex domains:
  EllipticCurvePeriodsAndModularParametrizations §3.3; coefficient summability: EllipticCurveModularity
  Layer R29.6.
- The entire continuation and functional equation of `Λ(E, s)`, the attached newform and the level:
  EllipticCurveModularity Layers R29.3, R29.4 and R29.6; the transport of local polynomials from the
  completions of `ℚ` to `ℚ_p`: EllipticCurveModularity Layer R29.4; the factorisation of the L-function
  of a quadratic base change: EllipticCurveModularity Layer R29.6.
- The L-function of `E`, the entire extension of `E.LSeries` from `Re s > 3/2`, and its uniqueness:
  RankAndOrderOfVanishing §2.2; the zero-free statement `ZF(E)`: RankAndOrderOfVanishing §5.1; for an
  entire completed function with a level and a sign, the quotient by the gamma factor as the
  L-function, the relation with `Γ` on `Re s > 0`, and the equivalence of `ZF(E)` with every zero of
  the completed function having real part `1`: RankAndOrderOfVanishing §5.2. The existence of a
  completion (2.1) and the equivalence of the elliptic Riemann hypothesis with `ZF(E)` (2.2) are taken
  from there; 2.1 and 2.2 add the level and the sign as data of a completion with their uniqueness,
  reality, the trivial zeros, the zeros read as meromorphic orders of `Λ`, and the forms through
  `TauCeti.ZeroFreeRightOf`.
- The equality of the L-functions of isogenous curves, which EllipticCurves §7.2 states: already in Tau
  Ceti (`TauCeti.Isogeny.LFunction_eq`).
- The local Galois inputs of the bound in 6.1: potential good reduction, its `j`-integrality criterion
  and Néron–Ogg–Shafarevich, EllipticCurves §§4.1 and 4.3; Weil–Deligne representations and the Tate
  modules at good reduction and of a Tate curve, ArithmeticGaloisRepresentations §§2.4, 6.1 and 6.3; a
  curve with nonintegral `j` as a quadratic twist of a Tate curve, PadicHodgeTheory §9.3.
- Hadamard factorization at order at most one (ZerosOfLFunctions §5.5), the order predicate
  (ZerosOfLFunctions §0.1), L-function records with their Riemann hypothesis, continued and
  pole-cleared L-functions and finite order (LFunctions Layer 0, ZerosOfLFunctions Layer 0,
  RiemannHypothesisStatementsAndConsequences §9.3), Laplace transforms and their holomorphy
  (ArithmeticDirichletSeriesPartII §0.1), Fourier uniqueness, Frobenius angles and symmetric-power
  Euler factors: already in Tau Ceti. The growth of the completed function of a strong
  functional-equation pair, on which 2.3 rests: already in Tau Ceti. Chebyshev's bound
  `θ(y) ≤ (log 4) y`, and cusp forms as strong functional-equation pairs: already in Mathlib.
- `RiemannHypothesis`: GeneralizedRiemannHypothesisFromWindowBounds §5.2.
- The completed symmetric power L-function: ModularityAndLanglandsExtensions §4.17. For every
  `m ≥ 1` and every `E`, this roadmap takes the continuation and functional equation of the quotient
  `Q_m(u) = Λ(Sym^m E, u + m/2) / Λ_0(u)^(e_m)` as a hypothesis, `(CFE_m)` of 6.2. The cited roadmaps
  supply it in these cases: for `m = 1` it is EllipticCurveModularity Layer R29.6 (2.1); for `m ≥ 2`
  and `E` without complex multiplication, entireness is ModularityAndLanglandsExtensionsPartII §14.6
  and the functional equation is ModularityAndLanglandsExtensionsPartII §13.13 at `F = ℚ`, through the
  comparison of ModularityAndLanglandsExtensions §4.17 with the automorphic completion. For `E` with
  complex multiplication, ModularityAndLanglandsExtensions §4.13 decomposes `Sym^m` into induced Hecke
  characters; this roadmap does not derive from that decomposition the continuation of `Q_m`.

Stated by RankAndOrderOfVanishing and not used above: the Euler product of `L(E, s)` over the
rational primes with the `ℚ_p` polynomials, in the sense of Mathlib's `HasProd`
(RankAndOrderOfVanishing §2.1).

Not proved here: the derivation of the tent hypothesis. The manuscript OAI26RHE asserts the
tent hypothesis for every `E` and for every symmetric power (display (1.2), p. 4; the proof of
Theorem 11.17 with display (11.12), pp. 976–977), from the extended Riemann hypothesis for number fields
(RiemannHypothesisStatementsAndConsequences §9.5, entering at Lemma 3.20 of OAI26RHE, p. 121),
equidistribution of the Frobenius classes of `E` (SatoTateGroups §§10.6–10.7, entering at
Proposition 9.40 of OAI26RHE, p. 923), and further results that chapters 2–11 of OAI26RHE cite, among
them statements of earlier manuscripts of the same collection (the paragraph of OAI26RHE on inputs,
p. 15), through Lemma 11.11 (p. 970) and Lemma 11.15 with (11.11) (p. 974) of OAI26RHE. By 5.5 a
proof of the tent hypothesis for `E` is a proof of the Riemann hypothesis for `L(E, s)`; this roadmap
states both directions of that equivalence and proves neither side. The rank side of the same
manuscript (its Theorems 11.4 and 12.3) belongs to the analytic rank and is not stated here; the
modularity statement and the prime count of the accompanying formal library are stated by
RankAndOrderOfVanishing Layers 3 and 4.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry/EllipticCurve/LFunction.lean`: `WeierstrassCurve.localPolynomial`,
  `WeierstrassCurve.localPowerSeries`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries`; used in
  Layers 1, 2 and 4.
- `Analysis/Calculus/LogDerivUniformlyOn.lean`: `logDeriv_tprod_eq_tsum`, used in 1.2.
- `NumberTheory/LSeries/Deriv.lean`: `LSeries_analyticOnNhd`; `NumberTheory/LSeries/Basic.lean`:
  `LSeries`, `LSeriesSummable`; used in 1.2, 3.2, 3.3 and 5.1.
- `NumberTheory/Padics/HeightOneSpectrum.lean`: `Rat.HeightOneSpectrum.adicCompletion.padicEquiv`,
  `Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv`, used in 1.3.
- `Analysis/SpecialFunctions/Gamma/Basic.lean` and `Beta.lean`: `Complex.Gamma_zero`,
  `Complex.Gamma_neg_nat_eq_zero`, `Complex.Gamma_ne_zero_of_re_pos`,
  `Complex.differentiable_one_div_Gamma`, used in 2.1; `Analysis/SpecialFunctions/Gamma/Digamma.lean`:
  `Complex.digamma`, `Complex.digamma_one`, used in 5.6 and 5.7.
- `NumberTheory/ModularForms/LFunction.lean`: `ModularForm.Λ`, `CuspForm.isStrongFEPair`;
  `NumberTheory/ModularForms/QExpansion.lean`: `CuspFormClass.exp_decay_atImInfty`; used in 2.3.
- `Analysis/Meromorphic/Order.lean` and `Analysis/Meromorphic/Divisor.lean`: `meromorphicOrderAt`,
  `meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt`, `meromorphicOrderAt_eq_int_iff`,
  `MeromorphicOn.meromorphicOrderAt_ne_top_of_isPreconnected`, `MeromorphicOn.divisor`; used in 2.2,
  3.4, 5.2 and 5.4.
- `Analysis/Analytic/Uniqueness.lean`: `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, used in 2.1
  and 3.3.
- `NumberTheory/Chebyshev.lean`: `Chebyshev.theta_le_log4_mul_x`, used in 4.1;
  `MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.integral_tsum`, used in 3.2.
- `NumberTheory/LSeries/RiemannZeta.lean`: `completedRiemannZeta`, `completedRiemannZeta_one_sub`,
  `RiemannHypothesis`; `NumberTheory/LSeries/Dirichlet.lean`:
  `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`; used in 5.1, 6.2 and 6.3.

### From Tau Ceti

- `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`: `WeierstrassCurve.hasse_bound`;
  `TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean`: `WeierstrassCurve.frobeniusTrace`; used
  in 1.1.
- `TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.lean`: `WeierstrassCurve.frobeniusAngle`,
  `WeierstrassCurve.cos_frobeniusAngle`, `WeierstrassCurve.map_localPolynomial_eq_mul`, used in 1.3
  and 6.1.
- `TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.lean`: `TauCeti.Isogeny.LFunction_eq`,
  isogenous elliptic curves over a number field have the same L-function; used in 2.2 and 4.1.
- `TauCeti/NumberTheory/ModularForms/LFunction/FunctionalEquation.lean`: `CuspForm.frickeCompletedL`,
  `CuspForm.differentiable_frickeCompletedL`, `CuspForm.frickeCompletedL_eq_cpow_mul_Λ`, used in 2.1,
  2.3 and 5.4.
- `TauCeti/NumberTheory/LSeries/MellinGrowth.lean`: `IsStrongFEPair.orderLE_Λ`, the completed function
  of a strong functional-equation pair whose kernels decay stretched-exponentially has order at most one;
  used in 2.3.
- `TauCeti/Analysis/Meromorphic/ZeroFree.lean`: `TauCeti.ZeroFreeRightOf`, used in 2.2.
- `TauCeti/Analysis/LaplaceTransform/Basic.lean` and `Fourier.lean`: `TauCeti.HasLaplace`,
  `TauCeti.HasLaplace.unique`, `TauCeti.differentiableOn_of_hasLaplace_re_gt`,
  `TauCeti.HasLaplace.fourierIntegral_probChar_eq`; `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`:
  `MeasureTheory.Integrable.ae_eq_of_fourier_eq`; used in 3.2, 3.3 and 5.2.
- `TauCeti/Analysis/Complex/GrowthOrder.lean` and `Hadamard/OrderOne.lean`: `TauCeti.OrderLE`,
  `TauCeti.OrderLE.mul`, `TauCeti.OrderLE.comp_mul_add`, `TauCeti.orderLE_cpow_mul`,
  `TauCeti.hadamard_of_orderLE_one`, `TauCeti.OrderLE.logDeriv_eq_add_tsum`;
  `GrowthOrder/Zero/Summability.lean`: `TauCeti.OrderLE.summable_divisor_toNat_mul_norm_inv_sq`; used
  in 2.3, 5.2 and 5.6.
- `TauCeti/NumberTheory/LFunctions/Data/Basic.lean`: `TauCeti.LFunctions.AnalyticLFunctionData` with
  `HasDirichletAgreement`, `HasMeromorphicContinuation`, `HasFunctionalEquation`, `dual`, `gammaFactor`;
  `Data/Normalization.lean`: `TauCeti.LFunctions.NormalizationTranslation`; used in Layers 5 and 6.
- `TauCeti/NumberTheory/LFunctions/Continued/Basic.lean` and `PoleCleared.lean`:
  `TauCeti.LFunctions.AnalyticLFunctionData.continuedL`,
  `TauCeti.LFunctions.AnalyticLFunctionData.HasDirichletAgreement.continuedL_eq_LSeries` (which asks
  that `d.completed` be meromorphic), `TauCeti.LFunctions.AnalyticLFunctionData.continuedL_of_not_meromorphic`,
  `TauCeti.LFunctions.AnalyticLFunctionData.meromorphicOrderAt_continuedL`,
  `TauCeti.LFunctions.AnalyticLFunctionData.orderLE_poleClearedContinuedL`; used in 5.1–5.3.
- `TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.lean` and `GeneralizedRiemannHypothesis.lean`:
  `TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion`,
  `TauCeti.LFunctions.AnalyticLFunctionData.GeneralizedRiemannHypothesis`,
  `TauCeti.LFunctions.AnalyticLFunctionData.HasFunctionalEquation.generalizedRiemannHypothesis_iff_zeroFreeRightOf_continuedL_of_shifts`,
  `TauCeti.LFunctions.riemannZetaData_generalizedRiemannHypothesis_iff`; used in 5.3 and 6.3.
- `TauCeti/NumberTheory/LFunctions/Data/RiemannZeta.lean`: `TauCeti.LFunctions.riemannZetaData`, used in
  5.1–5.3.
- `TauCeti/NumberTheory/LSeries/CompletedRiemannZeta.lean`:
  `TauCeti.meromorphicOrderAt_completedRiemannZeta_one`, used in 6.3.
- `TauCeti/NumberTheory/EulerProduct/SymPower.lean`: `TauCeti.symPowerEulerFactor`, used in 6.1.

### From TauCetiRoadmap.EllipticCurvePeriodsAndModularParametrizations

- §3.2: the Euler product of `W.LSeries` over every number field, absolutely convergent with nonzero
  factors on `Re s > 3/2`, and `W.LSeries s ≠ 0` there; used in 1.2, 2.1, 4.2 and 4.3.
- §3.3: continuations on open convex domains containing `{Re s > 3/2}` and `1`, and their uniqueness;
  used in 4.3.
- §3.4: the analytic ranks of 11a1 and 37a1, named in a Check of 5.5.

### From TauCetiRoadmap.EllipticCurveModularity

- Layer R29.3, *The newform of an elliptic curve*: the attached newform `F_E` with integer
  coefficients; used in 2.1.
- Layer R29.4, *The level is the conductor*: the level of an attached newform is the conductor; used in
  2.1. *The bad factors and all Dirichlet coefficients*: every local factor and Dirichlet coefficient
  agrees with the newform's, and the transport of local polynomials from completions of `ℚ` to `ℚ_p`;
  used in 1.3 and 2.1.
- Layer R29.6, *Elliptic coefficient summability*: summability on `Re s > 3/2` over every number field;
  used in 1.2. *Continuation and the functional equation*: the entire completed function
  `N^(s/2)(2π)^(−s)Γ(s)L(E, s)` with `Λ(E, s) = w_E Λ(E, 2 − s)`, `w_E = ±1`; used in 2.1, 4.2 and 5.5.
  *Quadratic base change factorization*: `L(E_K, s) = L(E, s) L(E^K, s)`, with the local identity of
  Euler polynomials behind it, named in Checks of 1.2 and 4.3.

### From TauCetiRoadmap.RankAndOrderOfVanishing

- §2.2: the L-function of `E`, an entire function with the Euler product of `E`, equivalently an entire
  extension of `E.LSeries` from `Re s > 3/2`, and its uniqueness; used in 2.1.
- §5.1: the zero-free statement `ZF(E)`, that every L-function of `E` is nonzero on `Re s > 1`; used in
  2.2.
- §5.2: for an entire `Λ`, a natural number `N ≥ 1` and `w ∈ {1, −1}` with
  `Λ(s) = N^(s/2)(2π)^(−s)Γ(s)·E.LSeries s` on `Re s > 3/2` and `Λ(s) = wΛ(2 − s)` for every `s`, the
  function `Λ(s) N^(−s/2)(2π)^s/Γ(s)` is the L-function of `E`, the relation with `Γ` holds on
  `Re s > 0`, and `ZF(E)` holds exactly when every zero of `Λ` has real part `1`; used in 2.1 and 2.2.

### From TauCetiRoadmap.EllipticCurves

- §1.12: every endomorphism, the Frobenius among them, is a root of `X² − tX + deg`; used in 6.1.
- Layer 3: the Hasse bound and the zeta function of an elliptic curve over a finite field, with the
  point counts over every finite extension; used in 1.1 and 6.1.
- §4.1: reduction types of minimal models over a discrete valuation ring, potential good reduction and
  its `j`-integrality criterion; used in 1.1 and 6.1.
- §4.3: Néron–Ogg–Shafarevich, good reduction exactly when the Tate module is unramified and potential
  good reduction exactly when inertia acts on it through a finite quotient; used in 6.1.

### From TauCetiRoadmap.RiemannHypothesisStatementsAndConsequences

- §9.2: zero-free half-planes and their translation clause; used in 2.2 and 5.4.
- §9.3: the Riemann hypothesis of a record, its half-plane and uncompleted forms, and the record of `ζ`;
  used in 5.3 and 6.3.

### From TauCetiRoadmap.GeneralizedRiemannHypothesisFromWindowBounds

- §5.2: `RiemannHypothesis`; used in 6.3 for the zeros of `Λ_0`.

### From TauCetiRoadmap.ZerosOfLFunctions

- §2.4: the analytic conductor of a newform record, named in a Check of 5.4.

### From TauCetiRoadmap.LFunctions

- Layer 0: the normalisation translation between arithmetic and analytic records; used in 5.4.

### From TauCetiRoadmap.ModularityAndLanglandsExtensions

- §4.17: the completed symmetric power L-function `Λ(Sym^n E, s)` with its Weil–Deligne factors at all
  primes, its conductor and its Hodge gamma factor; used in 6.1 and 6.2.

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

- §2.4: the Weil–Deligne representation of an `ℓ`-adic representation of a local Galois group, with
  its monodromy `N` unique, so that `N = 0` when an open subgroup of inertia acts trivially; used in 6.1.
- §6.1: at good reduction the prime-to-residue-characteristic torsion is unramified and arithmetic
  Frobenius acts as the Frobenius endomorphism of the reduction; used in 6.1.
- §6.3: the Tate-module sequence of a Tate curve and its Weil–Deligne representation `Sp(2)`; used in
  6.1.

### From TauCetiRoadmap.PadicHodgeTheory

- §9.3: an elliptic curve over a finite extension of `ℚ_p` whose `j`-invariant has negative valuation
  is the twist of a Tate curve by a quadratic character, unramified exactly when the reduction is
  multiplicative; used in 6.1.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*,
  OpenAI Math Release preprint, December 19, 2026 edition (openai/math, commit 25d68c0, `paper.pdf`);
  not refereed. Theorem 1.1 (p. 1); Definition 1.2 and Theorem 1.3 (p. 2); Section 1.1 and Corollary 1.4
  with (1.1) (pp. 2–3); display (1.2) (p. 4); the remarks on one width and on prime terms (p. 6);
  display (1.3) (p. 7); paragraph on inputs (p. 15); Lemma 3.20 (p. 121); Proposition 9.40 (p. 923);
  Definition 11.12 (p. 972); Lemma 11.13 with (11.8)–(11.10) (pp. 973–974); Definition 11.16 (p. 975);
  Theorem 11.17 with (11.12) and its proof (pp. 976–978); proof of Corollary 1.4 (p. 978).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (openai/math,
  commit 25d68c0): `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean` (`HW.localFactor`,
  `HW.IsLFunction`, `HW.IsCompletion`, `HW.EllipticRH`, `CompletionExistence`) and
  `RankCircuits/Analytic/HW/Radial.lean` (`IsLFunction.unique`, `IsCompletion.zero_iff`).
- [Mes86] J.-F. Mestre, *Formules explicites et minorations de conducteurs de variétés algébriques*,
  Compositio Math. 58 (1986), 209–232: Section I.2 (pp. 212–215), Section II (pp. 215–216).
- [Bob13] J. W. Bober, *Conditionally bounding analytic ranks of elliptic curves*, ANTS X, Open Book
  Series 1 (2013), 135–144; cited as arXiv:1112.1503v1, Section 2.1, equation (1), Lemma 2.1 with
  equation (2), and equation (3).
- [Suz22] M. Suzuki, *Screw functions of Dirichlet series in the extended Selberg class*, Int. J.
  Number Theory 21 (2025), 1815–1823; cited as arXiv:2209.12832v2, Theorem 4.1 with (4.2)–(4.6).
