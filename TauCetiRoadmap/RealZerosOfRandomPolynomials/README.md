# Roadmap: real zeros of random polynomials

**Summary.** How many zeros of a random polynomial are real? For a polynomial of degree `n` whose
coefficients are independent standard normal variables, Kac's formula expresses the mean number
of real zeros as an explicit integral, and that mean grows like `(2/π) log n`: precisely, it
differs from `(2/π) log n` by a quantity tending to an explicit constant `C₁ = 0.6257…`. When the
`i`th coefficient has variance `C(n, i)` instead (Kostlan's polynomials), the mean is exactly
`√n`, and the real zeros are spread over the line with the Cauchy density. The Shub–Smale
theorem extends this to systems: `m` independent Kostlan polynomials in `m` variables of degrees
`d₁, …, dₘ` have on average exactly `(d₁ ⋯ dₘ)^{1/2}` common real zeros, the square root of the
Bézout number.

Most of these rest on one formula, due to Edelman and Kostlan. Let the coefficient vector of
`a₀ φ₀ + ⋯ + aₙ φₙ` be centred Gaussian with covariance `S`, let `q` be the quadratic form of `S`,
let the `φᵢ` be of class `C²` on an open set `U`, and put `v = (φ₀, …, φₙ)`. If the Gram expression
`q(v, v) q(v′, v′) − q(v, v′)²` is positive on `U`, the zeros in `U` of this random function have
intensity `π⁻¹ (q(v, v) q(v′, v′) − q(v, v′)²)^{1/2} / q(v, v)`. When `S` is positive definite, this
is `1/π` times the speed of the curve `v/|v|` on the unit sphere of the inner product `q`. For
systems with independent coefficient rows, each with covariance `S`, the functions again `C²` on
`U`, `q(v, v) > 0` and the pulled-back Fubini–Study metric positive definite on `U`, the intensity
of the common zeros in `U` is a multiple of the volume density of that metric. The roadmap proves
these two formulas, then derives Kac's formula, its logarithmic asymptotics, Kostlan's `√n`, the
Shub–Smale count, the constant density of random trigonometric sums, and the zero densities of
Gaussian power series with independent coefficients, on the disc of convergence and for random
entire functions.

The roadmap is the first consumer of the Gaussian Kac–Rice formula of
GaussianFieldsSupremaAndExcursions, which supplies the expected number of points at a given level
of a nondegenerate Gaussian field as an integral of a density times a conditional mean of a
determinant. Every formula for a mean number of zeros here comes from that one theorem by Gaussian
regression and by computing the conditional mean. For systems, that mean is the mean absolute
determinant of a
square Gaussian matrix, taken from Tau Ceti's determinant moments of the Wishart law. Mathlib
supplies the multivariate normal laws, Gaussian processes and characteristic functions.

Layer 1 proves the Edelman–Kostlan formulas, in one variable and for systems. Layer 2 treats
Kac polynomials: the formula and the limit of `E Nₙ − (2/π) log n`. Layer 3 treats Kostlan
polynomials and the Shub–Smale theorem, Layer 4 random trigonometric sums. Layer 5 proves that
almost sure limits of Gaussian processes are Gaussian, builds Gaussian random power series and
computes the zero densities of two of them.

## Conventions

- **Namespace.** The implementation is in the namespace `TauCeti`, with Mathlib's
  `ProbabilityTheory` and `MeasureTheory` opened. `Suggested.lean` states the prototypes in the
  namespace `TauCetiRoadmap.RealZerosOfRandomPolynomials`.
- **Counts and means.** As in GaussianFieldsSupremaAndExcursions, a number of zeros is
  `Set.encard` of the zero set, in `ℕ∞`, and its mean is a lower integral `∫⁻`, finite or not.
  Zero sets are sets, so a multiple zero counts once; the zeros counted in this roadmap are almost
  surely simple, by the regularity step of the supplier's formula (almost surely no zero has a
  singular derivative).
- **Gaussian coefficients.** A centred Gaussian coefficient vector is a random vector
  `a : Ω → EuclideanSpace ℝ ι` with `HasLaw a (multivariateGaussian 0 S) P` for a positive
  semidefinite `S` (Mathlib's `ProbabilityTheory.multivariateGaussian`; for `S` not positive
  semidefinite it is a Dirac mass, which is why `S.PosSemidef` is a hypothesis). Independent
  standard normal coefficients are `stdGaussian`, which is `multivariateGaussian 0 1`. Scalar
  coefficients of a series are `a k : Ω → ℝ` with law `gaussianReal 0 (c k)` and `iIndepFun a P`.
  The form `q(x, y)` is `x ⬝ᵥ S *ᵥ y`, the covariance of `a ⬝ᵥ x` and `a ⬝ᵥ y`.
- **Spaces and derivatives.** `Eucl m` is `EuclideanSpace ℝ (Fin m)`, and `coordDeriv j g t` the
  derivative of `g : Eucl m → ℝ` at `t` along the `j`th basis vector; both are verbatim copies of
  the supplier's (its Conventions). One-variable derivatives are Mathlib's `deriv`.
- **Junk values.** `Real.sqrt` of a negative number is `0` and division by `0` is `0`. For a
  positive semidefinite `S` the Gram expression of 1.1 is nonnegative, and its denominator
  `q(v, v)` vanishes only where the Gram expression does, which the theorems exclude on their
  domain; Kac's intensity of 2.1 takes the value `0` at `t = ±1`, a null set,
  and vanishes identically for `n = 0`, where the polynomial is a nonzero constant almost surely.
  `Real.log 0 = 0` occurs in 2.2 only at `n = 0`, which a limit ignores; the mean in 2.2 is finite
  by 2.1, so its `toReal` is the mean. A `tsum` of a non-summable series is `0`; the series of
  Layer 5 converge almost surely, and only on that event do their zero sets matter. In
  `volume B * ENNReal.ofReal c` the product `⊤ * 0` is `0`, which is the correct mean when
  `c = 0`. `Eucl 0` is a point of volume `1`, and the empty determinant and the empty product are
  `1`.
- **Locators** are `(Author, number, page)`. Edelman–Kostlan is cited by the page of the arXiv
  version `math/9501224v1`; Azaïs–Wschebor by the page of the authors' copy described under
  [References](#references).

## Layer 1: Gaussian linear combinations of functions

### 1.1 The Edelman–Kostlan formula in one variable

- `zeroGram S φ t = q(v, v) q(w, w) − q(v, w)²` with `v = (φ i t)ᵢ` and `w = (φ i ′(t))ᵢ`, the
  Gram determinant of `v` and `w` in the form `q`; it is nonnegative for `S` positive
  semidefinite, by the Cauchy–Schwarz inequality for `q`.
- `zeroIntensity S φ t = (zeroGram S φ t)^{1/2} / (π q(v, v))`.
- **The Edelman–Kostlan formula** (`lintegral_encard_zeros_eq`): let `a` be a centred Gaussian
  coefficient vector with covariance `S`, let `U ⊆ ℝ` be open, let every `φ i` be of class `C²`
  on `U`, and let `zeroGram S φ` be positive on `U`. Then for every Borel set `B ⊆ U` the mean
  number of zeros in `B` of `t ↦ ∑ i, a i φ i t` is `∫_B zeroIntensity S φ`. (Edelman–Kostlan,
  Theorem 3.1, p. 10, with (7); the source assumes only differentiability and gives a proof by
  integral geometry, Lemma 2.1, p. 4. The `C²` hypothesis and the positivity of the Gram
  expression are those of the supplier's Kac–Rice formula, and the proof here goes through it.)

*Needs:* GaussianFieldsSupremaAndExcursions §5.4.

Route. Positivity of `zeroGram S φ t` forces `q(v, v) > 0` (Cauchy–Schwarz again). Replace `a` by
a measurable version (`AEMeasurable.mk`), which changes the counts on a null set only. First let
`B = T = [c, d] ⊆ U`. Mathlib's `exists_contDiff_support_eq_eq_one_iff` gives a smooth `χ`,
supported in an open `V` with compact closure in `U`, equal to `1` on a closed neighbourhood of
`T`; the functions `χ φ i` are `C²` on `ℝ` and agree with `φ i` near `T`. Apply the supplier's
`lintegral_encard_levelSet_gaussian` with `n = D = 1`, `K = 0`, `Φ` the identity of
`ℝ¹ → ℝ^{1×1}`, `u = 0`, the field `f t = ∑ i, a i χ(t) φ i t`, `Y = f′`, and `B` the whole space
of marks (its frontier is empty), transported from `ℝ` to `Eucl 1` by the volume-preserving maps `PiLp.volume_preserving_toLp`
and `MeasureTheory.volume_preserving_funUnique`. The hypotheses:

- `C¹` paths hold for every `ω`, and joint measurability, since `f t ω` is a fixed linear form
  of `a ω` with `C²` coefficients in `t`;
- every finite family of values of `(f, Y)` is a linear image of `a`, so `(f, Y)` is a centred
  Gaussian process (Mathlib's `ProbabilityTheory.HasGaussianLaw.map`), with covariances given by
  `ProbabilityTheory.covarianceBilin_multivariateGaussian`;
- on `T` the covariance matrix of `(f t, f′ t)` is `[[q(v, v), q(v, w)], [q(v, w), q(w, w)]]`,
  positive definite because its determinant `zeroGram S φ t` and its corner `q(v, v)` are
  positive;
- the logarithmic modulus: `E (Y s − Y t)² = q(w(s) − w(t), w(s) − w(t))` is at most a constant
  times `|s − t|²` on `T`, since `χ φ i` is `C²`, and `x² ≤ |ln x|^{−2}` for `0 < x < 1`, which
  is the modulus with `α = 1`;
- `∂T` has at most two points, so `H⁰(∂T) < ∞`, and the frontier of the whole mark space is
  empty, of dimension `0`;
- `f t` has the continuous density `p_t` of `N(0, q(v, v))`, and the regression
  `R t = q(v, w)/q(v, v)` makes `Y t − R t f t` uncorrelated with, hence independent of, `f t`
  (Tau Ceti's `ProbabilityTheory.IsGaussianProcess.indepFun_iff_covariance_eq_zero`).

The conditional variable `A = Y t − R t f t` is `N(0, zeroGram S φ t / q(v, v))`, so
`E|A| = (2/π)^{1/2} (zeroGram S φ t / q(v, v))^{1/2}`, and with `p_t(0) = (2π q(v, v))^{−1/2}` the
supplier's integrand is `zeroIntensity S φ t`. On `T` the zero sets of `f` and of
`∑ i, a i φ i` agree. For a general Borel `B ⊆ U`, both sides are measures in `B` on `U`. On the
left, the count in a closed interval `T ⊆ U` is almost surely the increasing limit of the numbers of
sign changes of `f` along dyadic grids of `T` (zeros are simple and no grid point is a zero, almost
surely), hence almost everywhere measurable in `ω` and, by the formula, almost surely finite;
Dynkin's π-λ theorem on each such `T` extends the almost everywhere measurability to all Borel
`B ⊆ U`, the count is countably additive in `B`, and `MeasureTheory.lintegral_tsum` makes the
mean countably additive. The right side is a lower integral. They
agree on the closed intervals contained in `U`, a π-system generating the Borel sets of `U`, and on
points, where both are `0` (the left side is `P(f t = 0) = 0`). Countably many such intervals
cover `U`, each of finite measure since the intensity is continuous on it; Mathlib's
`MeasureTheory.Measure.ext_of_generateFrom_of_iUnion` concludes.

**Checks.**

- One function `φ₀ = 1` (`ι` a singleton, `S = 1`): `zeroGram = 0` everywhere, so the theorem
  does not apply, and indeed a nonzero constant has no zeros while the zero constant, of
  probability `0`, has uncountably many.
- One function `φ₀(t) = t` (`S = 1`): `zeroGram = t² · 1 − t² = 0` everywhere, so the theorem
  does not apply, and the formula would be false: `a₀ t` vanishes at `0` for every `a₀`, so the
  mean count in `B = {0}` is `1`, while `zeroIntensity` is `0` and integrates to `0` over `B`.
- The random cosine `a₀ cos t + a₁ sin t` with `S = 1`: `q(v, v) = 1`, `q(v, w) = 0`,
  `q(w, w) = 1`, so the intensity is `1/π` and `[0, 2π)` carries `2` zeros on average, which is
  exact: `R cos(t − θ)` has two zeros in every period.
- `φ = (1, t)` with `S = 1` (a random line): `zeroGram = 1`, `q(v, v) = 1 + t²`, and the intensity
  `1/(π (1 + t²))` integrates to `1`, the exact number of zeros of `a₀ + a₁ t` almost surely.
- Negative control: the intensity `π⁻¹ (q(w, w)/q(v, v))^{1/2}`, which omits the projection
  term `q(v, w)²`, gives `1/(π (1 + t²)^{1/2})` for the random line, whose integral diverges.

### 1.2 The Edelman–Kostlan formula for systems

- `fubiniStudyPullback S φ t`, for `φ i : Eucl m → ℝ`: the `m × m` matrix `G` with entries
  `(q(v, v) q(∂ⱼ v, ∂ₖ v) − q(v, ∂ⱼ v) q(v, ∂ₖ v)) / q(v, v)²`, where
  `∂ⱼ v = (coordDeriv j (φ i) t)ᵢ`.
  It is the Hessian `∂²/∂xⱼ∂yₖ log q(v(x), v(y))` at `x = y = t`, the pull-back of the
  Fubini–Study metric along `t ↦ v(t)` (Edelman–Kostlan, §4.4 and Theorem 7.1, p. 27).
- **The Edelman–Kostlan formula for systems** (`lintegral_encard_commonZeros_eq`): let the rows
  `A 0, …, A (m − 1)` be independent centred Gaussian coefficient vectors, each with covariance
  `S`, let `U ⊆ Eucl m` be open, let every `φ k` be `C²` on `U`, and let `q(v, v) > 0` and
  `G = fubiniStudyPullback S φ t` be positive definite at every `t ∈ U`. Then for every Borel
  `B ⊆ U` the mean number of common zeros in `B` of the `m` functions
  `t ↦ ∑ k, A i k φ k t` is `∫_B π^{−(m+1)/2} Γ((m+1)/2) (det G)^{1/2}` (Edelman–Kostlan,
  Theorem 7.1, p. 27, proved there by integral geometry). The definition of `G` uses the
  coordinate derivative `coordDeriv` of GaussianFieldsSupremaAndExcursions §6.3.

*Needs:* GaussianFieldsSupremaAndExcursions §§5.4, 6.3.

Route. For `m = 0` the space is a point of volume `1` and both sides equal `1` if the point is in
`B` and `0` otherwise, since `π^{−1/2} Γ(1/2) = 1` (Mathlib's `Real.Gamma_one_half_eq`). For
`m ≥ 1` proceed as in 1.1, on closed boxes `T ⊆ U` and then on Borel sets: the supplier's formula
with `n = m`, `D = m²` (index `Fin (m * m)` through `finProdFinEquiv`), `Φ` the identity reshaped
to a matrix, `K = 0`, the field `f t = (∑ k, A i k χ(t) φ k t)ᵢ` and `Y t` its derivative matrix
`(coordDeriv j (f i) t)ᵢⱼ`. Row `i` of `(f t, Y t)` depends on `A i` alone, so the joint
covariance is block diagonal with `m` equal blocks `[[q(v, v), q(v, ∂v)], [q(∂v, v), q(∂v, ∂v)]]`,
positive definite because `q(v, v) > 0` and its Schur complement `q(v, v) G` is. Regress each
row on its own value: the conditional rows `Zᵢ = Y t i − Rᵢ f t i` are independent with law
`N(0, q(v, v) G)`. The density of `f t` at `0` is `(2π q(v, v))^{−m/2}`. The matrix `M = Σᵢ Zᵢ Zᵢᵀ`
has the nonsingular Wishart law with `m` degrees of freedom and scale `q(v, v) G` (Tau Ceti's
`TauCeti.Probability.hasLaw_wishartGram_gaussian_nonsingularWishartMeasure`), and
`|det Z| = (det M)^{1/2}`. Tau Ceti's
`TauCeti.Probability.integral_rpow_det_nonsingularWishartMeasure`, with exponent `1/2` and
dimension and degrees of freedom both `m`, gives
`E|det Z| = 2^{m/2} (q(v, v)^m det G)^{1/2} Γₘ((m+1)/2)/Γₘ(m/2)`, and the ratio of multivariate
Gamma functions telescopes to `Γ((m+1)/2)/Γ(1/2)`. Multiplying,
`(2π q(v, v))^{−m/2} · 2^{m/2} q(v, v)^{m/2} (det G)^{1/2} Γ((m+1)/2) π^{−1/2}` is the stated
intensity.

**Checks.**

- `m = 1` is 1.1: `G` is the `1 × 1` matrix `zeroGram S φ t / q(v, v)²` and
  `π^{−1} Γ(1) G^{1/2} = zeroIntensity S φ t`.
- The mean absolute determinant of an `m × m` matrix of independent standard normal entries,
  `2^{m/2} Γ((m+1)/2)/Γ(1/2)`, is `(2/π)^{1/2} = 0.797884…`, `1`, `2 (2/π)^{1/2} = 1.595769…` and
  `3` for `m = 1, 2, 3, 4`; the same numbers are the products `∏_{k ≤ m} E χ_k` of chi means.
- With the Kostlan weights of 3.2 and all degrees equal to `d`, the intensity here equals that of
  3.2 (recomputed for `(m, d) = (2, 2), (2, 3), (3, 2)` at three points, to 15 digits).
- Negative control: for `m = 2` the constant `π^{−m/2} = π^{−1}` in place of
  `π^{−3/2} Γ(3/2) = 1/(2π)` doubles the mean, and gives `2` instead of `1` for two random affine
  equations in the plane, which have exactly one common zero almost surely.

### Examples

The random cosine and the random line of 1.1, and random affine systems of 1.2, have almost
surely deterministic numbers of zeros, so the formulas can be tested against them exactly. Kac,
Kostlan and Shub–Smale are Layers 2 and 3.

### Dependencies

§1.1 uses GaussianFieldsSupremaAndExcursions §5.4, and §1.2 uses GaussianFieldsSupremaAndExcursions
§§5.4, 6.3. Both use Mathlib's `multivariateGaussian`, `HasGaussianLaw`, `IndepFun`, smooth cutoffs
and `Measure.ext_of_generateFrom_of_iUnion`, and Tau Ceti's Gaussian regression residual; §1.2 also
uses Tau Ceti's Wishart determinant moments.

## Layer 2: Kac polynomials

### 2.1 Kac's formula

- `kacIntensity n t = π⁻¹ (1/(1 − t²)² − (n + 1)² t^{2n}/(1 − t^{2n+2})²)^{1/2}`.
- **Kac's formula** (`kac_formula`): for a vector `a` of `n + 1` independent standard normal
  coefficients and every Borel `B ⊆ ℝ`, the mean number of zeros in `B` of
  `∑ i, a i tⁱ` is `∫_B kacIntensity n`; the mean number of real zeros is
  `4 ∫₀¹ kacIntensity n`; and each of `(−∞, −1)`, `(−1, 0)`, `(0, 1)`, `(1, ∞)` carries the mean
  `∫₀¹ kacIntensity n` (Edelman–Kostlan, Theorem 2.1, (2), p. 6, with the density of §2.4,
  p. 8).

*Needs:* §1.1.

Route. For `n = 0` both sides vanish (see Conventions). For `n ≥ 1` apply 1.1 with `S = 1`
(`ProbabilityTheory.multivariateGaussian_zero_one`), `φ i t = tⁱ` and `U = ℝ`: `zeroGram` is
positive everywhere: `v ≠ 0`, and `w = v′ = c v` would force `c = 0` (the first entries are `1`
and `0`) and then `w = 0`, while the second entry of `w` is `1`. The identity
`zeroGram/q(v, v)² = 1/(1 − t²)² − (n + 1)² t^{2n}/(1 − t^{2n+2})²` for
`t ≠ ±1` is an identity of rational functions: `q(v, v) = (1 − t^{2n+2})/(1 − t²)`, and the
right side is `∂²/∂x∂y log q(v(x), v(y))` at `x = y = t` (Edelman–Kostlan, (3), p. 7). This gives
the first conjunct, the points `±1` being null. The intensity satisfies `ρ(−t) = ρ(t)` and, for
`t ≠ 0`, `ρ(1/t) = t² ρ(t)`, so the substitutions `t ↦ −t` and `t ↦ 1/t` carry `(0, 1)` onto
the other three intervals with equal integrals; `{−1, 0, 1}` is null, which gives the second
and third conjuncts. The integral over `[0, 1]` is finite because `ρ` extends continuously to
`t = 1`, where `π² ρ(t)² → n (n + 2)/12`.

**Checks.**

- `n = 1`: `kacIntensity 1 t = 1/(π (1 + t²))` for `t ≠ ±1`, the random line of 1.1, and the
  mean is `1`; at `t = ±1` both denominators vanish and `kacIntensity 1 t = 0`, a null set.
- `n = 2, 3, 5`: means `1.2970235741…`, `1.4927597074…`, `1.7595972118…`, each split into four
  equal quarters (recomputed by quadrature on the four intervals).
- The identity of the route, recomputed symbolically from the definitions for `n = 1, …, 6`,
  together with the symmetries `ρ(−t) = ρ(t)` and, for `t ≠ 0`, `ρ(1/t) = t² ρ(t)`; at `t = 0`
  the second fails for `n ≥ 1`, since `ρ(1/0) = ρ(0) = 1/π`.

### 2.2 The logarithmic asymptotics

- `kacConstant = (2/π) (log 2 + ∫₀^∞ ((1/x² − 1/sinh² x)^{1/2} − 1/(x + 1)) dx)`, a Bochner
  integral of an integrable function: the integrand is bounded near `0`, where
  `1/x² − 1/sinh² x → 1/3`, and is `O(1/x²)` at infinity.
- **The asymptotics of Kac's formula** (`tendsto_kac_sub_log`): if `Eₙ` is the mean number of real
  zeros of a polynomial of degree `n` with independent standard normal coefficients, then
  `Eₙ − (2/π) log n → kacConstant` (Edelman–Kostlan, Theorem 2.2, p. 8, where
  `4e^{−2x}/(1 − e^{−2x})²` is `1/sinh² x`; the source also gives the next term `2/(nπ)`).

*Needs:* §2.1.

Route. The source integrates an asymptotic series; the proof here is by dominated convergence.
By 2.1, `Eₙ = 4 ∫₀¹ ρₙ`. Put `t = 1 − x/n` and `hₙ(x) = (π/n) ρₙ(1 − x/n)` for `0 < x < n`, so that
`Eₙ = (4/π) ∫₀ⁿ hₙ`. Write `ψ(x) = (1/x² − 1/sinh² x)^{1/2}`, positive since `sinh x > x`.

- Pointwise, `hₙ(x) → ψ(x)/2`: `n(1 − t²) → 2x` and `t^{2n} → e^{−2x}`.
- On `(0, 1]`, `hₙ ≤ 1`: `π ρₙ` is the speed of `v/|v|`, at most `|v′|/|v|`, and on `[0, 1]`,
  `|v′|² = ∑ i² t^{2i−2} ≤ n² |v|²`.
- With `Aₙ = 1/(1 − t²)` and `Dₙ = (n + 1) tⁿ/(1 − t^{2n+2})`, `π ρₙ = (Aₙ² − Dₙ²)^{1/2}` and
  `0 ≤ Aₙ − (Aₙ² − Dₙ²)^{1/2} ≤ Dₙ`. Here `Aₙ/n = 1/(x (2 − x/n))`, and for `x > 1`,
  `Dₙ/n ≤ 2 e^{−x}/(1 − e^{−2})` because `tⁿ ≤ e^{−x}`.
- `∫₁ⁿ dx/(x (2 − x/n)) = (1/2) log n + (1/2) log(2 − 1/n)`, by partial fractions.

Hence `Eₙ − (2/π) log n` equals `(4/π)` times
`∫₀¹ hₙ − ∫₁ⁿ (1/(x (2 − x/n)) − hₙ) dx + (1/2) log(2 − 1/n)`. The first integral tends to
`(1/2) ∫₀¹ ψ` with majorant `1`, and the second to `(1/2) ∫₁^∞ (1/x − ψ)` with majorant
`2 e^{−x}/(1 − e^{−2})`. The limit is `(2/π) (log 2 + ∫₀¹ ψ + ∫₁^∞ (ψ − 1/x))`, which is
`kacConstant` because `∫₀^∞ (1_{x>1}/x − 1/(x + 1)) dx = −log 2 + log 2 = 0`.

**Checks.**

- `kacConstant = 0.6257358072…`, recomputed by quadrature, as in the source.
- `Eₙ − (2/π) log n` is `0.68440…`, `0.63205…`, `0.62637…` for `n = 10, 100, 1000`; its
  differences from `kacConstant + 2/(nπ)` are `−5.0 · 10⁻³`, `−5.5 · 10⁻⁵`, `−5.6 · 10⁻⁷`.
- Negative control: with `(1/π) log n` in place of `(2/π) log n` the difference diverges.

### Examples

Degree `1` is the random line of 1.1, with one zero almost surely; degrees `2`, `3`, `5` give the
means of the Checks of 2.1, and the limit of 2.2 is approached with an error of order `n⁻²` after
the source's
correction `2/(nπ)`.

### Dependencies

§2.1 uses §1.1 and §2.2 uses §2.1; Mathlib's dominated convergence and changes of variables.

## Layer 3: Kostlan polynomials and the Shub–Smale theorem

### 3.1 Kostlan polynomials

- **Kostlan polynomials** (`kostlan_expected_zeros`): if the coefficients `a 0, …, a n` are
  independent centred normal variables with `Var a i = C(n, i)`, then for every Borel `B` the mean
  number of zeros in `B` of `∑ i, a i tⁱ` is `∫_B n^{1/2}/(π (1 + t²))`, and the mean number of
  real zeros is `n^{1/2}` (Edelman–Kostlan, §3.1.2, p. 11).

*Needs:* §1.1.

Route. For `n = 0` both sides vanish. For `n ≥ 1` apply 1.1 with the diagonal `S` (positive
semidefinite by Mathlib's `Matrix.PosSemidef.diagonal`), `φ i t = tⁱ` and `U = ℝ`. By the binomial
theorem `q(v, v) = (1 + t²)ⁿ`, `q(v, w) = n t (1 + t²)^{n−1}` and
`q(w, w) = n (1 + n t²)(1 + t²)^{n−2}`, so `zeroGram = n (1 + t²)^{2n−2} > 0` and the intensity is
`n^{1/2}/(π (1 + t²))`. The total follows from Mathlib's `integral_univ_inv_one_add_sq`.

**Checks.**

- `n = 1` is the random line of 1.1, with exactly one zero almost surely.
- `n = 4`: mean `2`; the Gram expressions for `n = 1, …, 5`, recomputed symbolically, are
  `n (1 + t²)^{2n−2}`.
- Negative control: with unit variances (Kac) the mean for `n = 4` is `1.6404875…`, not `2`.

### 3.2 The Shub–Smale theorem

- `MultiIndex m d`: the multi-indices `j : Fin m → ℕ` with `|j| = j₁ + ⋯ + jₘ ≤ d`, each entry
  stored in `Fin (d + 1)`, so that the type is finite.
- `kostlanWeight j = d! / (j₁! ⋯ jₘ! (d − |j|)!)`, Mathlib's multinomial coefficient
  `Nat.multinomial` of the `m + 1` numbers `j₁, …, jₘ, d − |j|`. These variances are the
  reciprocals of the squared norms of the monomials in Tau Ceti's Bombieri–Weyl (Kostlan) inner
  product `TauCeti.polynomialForm d` on forms of degree `d` in `m + 1` variables
  (`TauCeti.polynomialForm_monomial_monomial`), read after setting the extra variable to `1`;
  the statements here use the coefficients directly.
- **The Shub–Smale theorem** (`shub_smale_expected_zeros`): let the coefficient vectors
  `a i = (a i j)_{j ∈ MultiIndex m (d i)}`, `i < m`, be independent, with independent centred
  normal entries of variances `kostlanWeight j`. Then for every Borel `B ⊆ Eucl m` the mean number
  of common zeros in `B` of the `m` polynomials `∑ j, a i j t^j` is
  `∫_B π^{−(m+1)/2} Γ((m+1)/2) (d₁ ⋯ dₘ)^{1/2} (1 + |t|²)^{−(m+1)/2} dt`, and the mean number of
  common real zeros is `(d₁ ⋯ dₘ)^{1/2}` (Azaïs–Wschebor, Theorem 3, p. 5, proved through
  Theorem 4, pp. 7–11, and §5.1, p. 11; the density for equal degrees is Edelman–Kostlan, §7.2,
  p. 28).

*Needs:* GaussianFieldsSupremaAndExcursions §5.4.

Route. If some `d i = 0`, polynomial `i` is its constant coefficient, nonzero almost surely, so
there are no common zeros, and both sides vanish. For `m = 0` both sides are `1` on the point.
Otherwise, by the multinomial theorem the covariance of polynomial `i` is
`E Xᵢ(s) Xᵢ(t) = (1 + ⟨s, t⟩)^{dᵢ}`. Apply the supplier's formula as in 1.2, on closed boxes and
then on Borel sets. The rows have different covariances, so 1.2 does not apply as stated, but its
computation does: for row `i`, `qᵢ = (1 + |t|²)^{dᵢ}` is the variance of `Xᵢ(t)`, and the
conditional gradient row is `N(0, qᵢ dᵢ M(t))` with `M(t) = ((1 + |t|²) I − t tᵀ)/(1 + |t|²)²`,
positive definite with `det M(t) = (1 + |t|²)^{−(m+1)}` (eigenvalue `(1 + |t|²)^{−2}` along `t`
and `(1 + |t|²)^{−1}` orthogonally). So the conditional matrix is `diag((qᵢ dᵢ)^{1/2}) Z M^{1/2}`
with `Z` an `m × m` matrix of independent standard normal entries, the density of `X(t)` at `0` is
`∏ᵢ (2π qᵢ)^{−1/2}`, and 1.2's Wishart computation of `E|det Z|` gives the intensity. The total is
`∫ (1 + |t|²)^{−(m+1)/2} dt = π^{(m+1)/2}/Γ((m+1)/2)`: Mathlib's
`MeasureTheory.integral_fun_norm_addHaar` with `EuclideanSpace.volume_ball` reduces it to
`m ω_m ∫₀^∞ r^{m−1} (1 + r²)^{−(m+1)/2} dr`, and the substitution `r² = u/(1 − u)` turns the last
integral into `B(m/2, 1/2)/2` (`Complex.Gamma_mul_Gamma_eq_betaIntegral`).

**Checks.**

- Degrees `(1, 1)`: two random affine equations in the plane have exactly one common zero almost
  surely, and `(1 · 1)^{1/2} = 1`.
- Degrees `(2, 3)`: mean `6^{1/2} = 2.4494…`, against the Bézout number `6`.
- `m = 1` is 3.1, with `π^{−1} Γ(1) d^{1/2} (1 + t²)^{−1}`.
- The radial integral `π^{(m+1)/2}/Γ((m+1)/2)` is `π`, `2π`, `π²` for `m = 1, 2, 3` (recomputed
  by quadrature).

### Examples

Kostlan's polynomial of degree `4` has `2` real zeros on average, against `1.6404875…` for Kac's;
two random conics in the plane (degrees `(2, 2)`) have `2` common real zeros on average, out of
the `4` of Bézout's theorem.

### Dependencies

§3.1 uses §1.1; §3.2 uses GaussianFieldsSupremaAndExcursions §5.4 and repeats the computation of
§1.2 for rows with proportional metrics.

## Layer 4: random trigonometric sums

### 4.1 Constant density

- **Random trigonometric sums** (`trigSum_expected_zeros`): let `c` be a vector of independent
  standard normal variables indexed by two copies of `Fin K`, and let `σ, ν : Fin K → ℝ` with
  `∑ σ k² > 0`. Then for every Borel `B ⊆ ℝ` the mean number of zeros in `B` of
  `∑ k, σ k (c (inl k) cos(ν k t) + c (inr k) sin(ν k t))` is
  `vol(B) π⁻¹ (∑ ν k² σ k² / ∑ σ k²)^{1/2}` (Edelman–Kostlan, §3.2.4, pp. 13–14; the source
  allows series, which are outside this roadmap, see the boundary list).

*Needs:* §1.1.

Route. If every `ν k σ k` vanishes, the sum is the constant `∑ σ k c (inl k)`, of law
`N(0, ∑ σ k²)`, nonzero almost surely, and both sides vanish. Otherwise apply 1.1 with `S = 1`,
the functions `σ k cos(ν k t)` and `σ k sin(ν k t)` and `U = ℝ`: `q(v, v) = ∑ σ k²`,
`q(v, w) = 0` and `q(w, w) = ∑ ν k² σ k²`, so `zeroGram` is a positive constant and the intensity
is the stated constant (Mathlib's `MeasureTheory.setLIntegral_const`).

**Checks.**

- Dunnage's sum `∑_{k=1}^{n} (aₖ cos kt + bₖ sin kt)` (`σ = 1`, `ν k = k`) has
  `2 ((n + 1)(2n + 1)/6)^{1/2}` zeros in `[0, 2π)` on average: `2`, `10^{1/2} = 3.1622…` and
  `4.3204…` for `n = 1, 2, 3`; for `n = 1` it is the random cosine of 1.1.
- Frequencies `0` only: the sum is a constant and the mean is `0`, by the first case of the route.

### Examples

Dunnage's sums of the Checks; a single frequency `ν ≠ 0` with `σ = 1` is the random cosine
`a cos νt + b sin νt`, with intensity `|ν|/π`, exactly two zeros per period `2π/|ν|`.

### Dependencies

§1.1.

## Layer 5: Gaussian random power series

### 5.1 Limits of Gaussian processes

- **Almost sure limits of Gaussian processes are Gaussian** (`isGaussianProcess_of_ae_tendsto`):
  if `X N : T → Ω → ℝ` are Gaussian processes and `X N t → Y t` almost surely for every `t`, then
  `Y` is a Gaussian process. The processes need not be centred and their laws may be degenerate.
  (Proved here.)

*Needs:* nothing beyond Mathlib.

Route. Fix a finite `I ⊆ T`. Each `X N t` is almost everywhere measurable (Mathlib's
`HasGaussianLaw` contains this), so the almost sure limit `Y t` is too
(`aemeasurable_of_tendsto_metrizable_ae'`), as `IsGaussianProcess` requires of `(Y t)_{t ∈ I}`. The
vectors `(X N t)_{t ∈ I}` converge almost surely, hence in
probability and in law (`MeasureTheory.tendstoInMeasure_of_tendsto_ae`,
`MeasureTheory.TendstoInMeasure.tendstoInDistribution`), so their characteristic functions
`exp(i⟨u, mₙ⟩ − ⟨u, Σₙ u⟩/2)` converge pointwise to that of the limit `μ`
(`MeasureTheory.TendstoInDistribution.tendsto_charFun`). Taking absolute values,
`⟨u, Σₙ u⟩ → −2 log |φ_μ(u)|` for `u` near `0`, where `φ_μ ≠ 0`; by homogeneity for every `u`, and
by polarization `Σₙ → Σ`. The laws are tight (`MeasureTheory.isTightMeasureSet_of_tendsto_charFun`)
and their covariances bounded, so `(mₙ)` is bounded; any two of its limit points `m, m′` satisfy
`e^{i⟨u, m⟩} = e^{i⟨u, m′⟩}` for all `u`, so `mₙ → m`. Then `μ` has the characteristic function of
`multivariateGaussian m Σ` (`ProbabilityTheory.charFun_multivariateGaussian`; `Σ` is a limit of
positive semidefinite matrices), and `MeasureTheory.Measure.ext_of_charFun` identifies them.

**Checks.**

- Constant processes `X N t = 1/N` converge to `0`, whose law is a Dirac mass; Mathlib's
  `IsGaussian` holds for Dirac masses, so the degenerate limit is covered.
- `X N t = (1 − 1/N) ξ t` for a Gaussian process `ξ` converges to `ξ`, with covariances
  `(1 − 1/N)² cov(ξ s, ξ t)`.

### 5.2 Gaussian random power series

- **Gaussian random power series** (`randomPowerSeries_isGaussianProcess`): let `a k` be
  independent with laws `N(0, c k)`, and let `R ∈ [0, ∞]` be such that `∑ c k r^{2k} < ∞` for
  every `r < R`. Then almost surely `∑ a k tᵏ` converges for every `|t| < R`; on `{|t| < R}` its
  sum is a Gaussian process; and its covariance is `∑ c k (s t)ᵏ`. (Proved here; Edelman–Kostlan,
  §3.2, p. 10, use these facts and omit their proofs.)

*Needs:* §5.1.

Route. For `|t| < r < R`, `E|a k| |t|ᵏ = (2 c k/π)^{1/2} |t|ᵏ` is summable, since
`(c k)^{1/2} rᵏ` is bounded; so `∑ |a k| rⱼᵏ < ∞` almost surely along a sequence `rⱼ ↑ R`, which
gives almost sure absolute convergence for all `|t| < R` at once. The partial sums form a Gaussian
process, being linear combinations of the independent Gaussian `a k`
(`ProbabilityTheory.iIndepFun.isGaussianProcess`, `ProbabilityTheory.IsGaussianProcess.sum_smul`),
and 5.1 passes to the limit. The partial sums converge in `L²` as well, the tails having second
moments `∑_{k ≥ N} c k t^{2k} → 0`, which gives the covariance.

**Checks.**

- `R = 0`: the index set `{t | |t| < 0}` is empty, and a process on an empty index set is
  Gaussian, its finite-dimensional laws being Dirac masses.
- `c k = 1` gives `R = 1` and the covariance `1/(1 − s t)`; `c k = 1/k!` gives `R = ∞` and
  `e^{s t}`.

### 5.3 Standard normal coefficients

- **Power series with standard normal coefficients** (`powerSeries_expected_zeros`): if the
  `a k` are independent standard normal, then for every Borel `B ⊆ (−1, 1)` the mean number of
  zeros in `B` of `∑ a k tᵏ` is `∫_B 1/(π (1 − t²))`, and for `−1 < x ≤ y < 1` the mean number
  in `[x, y]` is `(2π)⁻¹ log((1 − x)(1 + y)/((1 + x)(1 − y)))` (Edelman–Kostlan, §3.2.1,
  pp. 12–13).

*Needs:* §§5.1–5.2; GaussianFieldsSupremaAndExcursions §5.4.

Route. The coefficients are only almost everywhere measurable, and the event on which the series
converges need not be measurable for them. So first replace every `a k` by a measurable version
`a' k` (`AEMeasurable.mk`, as in 1.1). The `a' k` have the same laws and are again independent, and
since there are countably many `k`, almost surely `a' k ω = a k ω` for all `k` at once
(`MeasureTheory.ae_all_iff`); so the zero sets agree almost surely and the mean counts are equal.
Fix radii `rⱼ ↑ 1`. The event `E` that `∑ |a' k| rⱼᵏ < ∞` for every `j` is measurable: it is a
countable intersection of the sets where an `ℝ≥0∞`-valued series of measurable functions is finite
(`Measurable.tsum`). It has probability `1` by 5.2 applied to the `a' k`, since a power
series that converges on `(−1, 1)` converges absolutely at each `rⱼ`. Let `F` be the sum of
`∑ a' k tᵏ` on `E` and `0` off `E`; it agrees almost surely with the series of the `a k` at every
`|t| < 1` at once. Then argue as in 1.1, with the supplier's formula on closed intervals
`T ⊂ (−1, 1)` and then on Borel sets, for the field `f t = χ(t) F(t)`, with `χ` a smooth cutoff
supported in `(−r, r)` with `r < 1` and equal to `1` near `T`. `F` is analytic on `(−1, 1)` with the
termwise derivative (Mathlib's `HasFPowerSeriesOnBall`), so the paths of `f` are `C¹`. The pair
`(F, F′)` is a Gaussian process: the partial sums of both series are jointly Gaussian and converge
almost surely, and 5.1 applies to the process indexed by two copies of `(−1, 1)`. The covariance
kernel is `K(s, t) = 1/(1 − s t)`; with `q = K(t, t) = 1/(1 − t²)` the Gram expression
`∂ₛ∂ₜK · K − (∂ₛK)²` at `s = t` is `1/(1 − t²)⁴ > 0`, which gives the nondegeneracy, the regression
and the intensity `1/(π (1 − t²))` exactly as in 1.1. The interval formula is the integral of
`1/(π (1 − t²))`, `(2π)⁻¹ log((1 + t)/(1 − t))` between `x` and `y`.

**Checks.**

- `[−1/2, 1/2]`: `log 9/(2π) = log 3/π = 0.3496991…`, and the quadrature of the intensity agrees.
- `x = y`: a point, mean `0 = log 1`.
- The mean in `[0, y]` is `(2π)⁻¹ log((1 + y)/(1 − y))`, which tends to `∞` as `y → 1`.

### 5.4 Random entire series

- **Random entire series** (`entireSeries_expected_zeros`): if the `a k` are independent with
  laws `N(0, 1/k!)`, then for every Borel `B ⊆ ℝ` the mean number of zeros in `B` of `∑ a k tᵏ`
  is `vol(B)/π` (Edelman–Kostlan, §3.2.3, p. 13).

*Needs:* §§5.1–5.2; GaussianFieldsSupremaAndExcursions §5.4.

Route. As in 5.3: measurable versions `a' k` of the coefficients first, the measurable event `E`
of absolute convergence at radii `rⱼ ↑ ∞`, of probability `1` by 5.2, and `F` the sum on `E`
extended by `0` off it; then `R = ∞`, kernel `K(s, t) = e^{s t}`, `q = e^{t²}` and Gram expression
`e^{2t²}`, so the intensity is the constant `1/π`; the cutoff is supported in a bounded interval
around `T`.

**Checks.**

- `B = [0, 1]`: mean `1/π = 0.3183…`.
- Negative control: unit variances in place of `1/k!` give radius `1`, not an entire function, and
  the intensity of 5.3 instead.

### Examples

The two series of 5.3 and 5.4: unit variances give the intensity `1/(π (1 − t²))` on `(−1, 1)`,
and variances `1/k!` the constant intensity `1/π` on `ℝ`.

### Dependencies

§5.1 uses Mathlib's characteristic functions and convergence in distribution; §5.2 uses §5.1;
§§5.3–5.4 use §§5.1–5.2 and GaussianFieldsSupremaAndExcursions §5.4.

## Scope and ownership

**In scope.** The first moment of the number of real zeros of random functions linear in
centred Gaussian coefficients, in one variable and for square systems, with the classical
families: Kac, Kostlan, Shub–Smale, trigonometric sums with finitely many terms, and power series
with independent coefficients.

**Not in scope.**

- Non-centred coefficients (Edelman–Kostlan, §5) and correlated series (Edelman–Kostlan, §3.2.2):
  the supplier's formula is for centred fields, and 5.2 is for independent coefficients.
- Higher moments, variances and central limit theorems for the number of real zeros.
- The `2/(nπ)` term and the full asymptotic series of Edelman–Kostlan, Theorem 2.2.
- Random sums of orthogonal polynomials, Dirichlet series, Spijker's lemma and the complex zeros
  of Edelman–Kostlan, §§3.1.3–3.1.4, 3.2.5 and 8.
- Coefficients that are not Gaussian (Bernoulli, uniform; Erdős–Offord, Ibragimov–Maslova), and
  random trigonometric series with infinitely many terms.
- The probability of having no real zeros, or a fixed number of them (persistence); the
  polynomial decay of the probability of a fixed number of real roots is stated in
  ArithmeticStatisticsPartVI.

**Neighbours.** GaussianFieldsSupremaAndExcursions owns the Kac–Rice formulas and the Rice formula
for stationary processes; this roadmap uses its §5.4 and restates none of its targets.
HeightsRationalPointsAndObstructions proves that the number of real roots of a polynomial with
uniform coefficients tends to infinity in probability, a qualitative statement for another law.
RandomMatrices owns the Gaussian ensembles; the absolute determinant here comes from Tau Ceti's
Wishart moments. RealRootCountingAndIsolation counts the real roots of a fixed polynomial (Sturm,
Descartes); nothing there is random.

**Prior formalization.** The one-variable Kac–Rice formula on a compact interval, for a centred
Gaussian process with `C²` paths on an open set containing it and a `C²` covariance kernel with
positive Gram determinant on the interval, is proved without `sorry` in
google-deepmind/formal-papers (PaperLib, commit `91adefe6461210c45db016e24d90cbff62062886`,
`PaperLib/Probability/KacRiceOneDim/FirstMoment.lean`, counting with `Set.ncard`:
`ProbabilityTheory.lintegral_ncard_zeroSet_Icc_eq` and
`ProbabilityTheory.integral_ncard_zeroSet_Icc_eq`, with the density
`ProbabilityTheory.kacRiceDensity1`), together with a random-cosine witness. That theorem covers
the interval case of 1.1 for a more general process. Here 1.1 is stated on Borel sets for linear
combinations of functions with an arbitrary covariance, in the conventions of the supplier, and
proved from the supplier's formula; nothing is copied. PaperLib also has the radius-one theorem
for random complex power series, `ProbabilityTheory.ae_hasConvergenceRadius_one_of_iIndepFun`
(`PaperLib/Probability/StochasticProcess/RandomPowerSeries.lean`), and a multidimensional
critical-point density `PaperLib.ProbabilityTheory.multidimKacRiceDensity`
(`PaperLib/Probability/Gaussian/KacRiceFields.lean`); it also proves the closure of Gaussian processes under
pointwise `L²` limits, `ProbabilityTheory.isGaussianProcess_of_tendsto_L2`
(`PaperLib/Probability/StochasticCalculus/WienerIntegral/Fubini.lean`); 5.1 assumes almost sure
convergence instead, with no moment hypothesis on the limit. google-deepmind/formal-papers-2022
(commit `8ef8ddd10bca6a009e5a7998f493a09ae3fdad75`, `arxiv/2210.06721`) proves the density of the
complex zeros of the planar Gaussian entire function,
`Papers.arxiv_2210_06721.expected_zeros_gef`, a complex counterpart of 5.4. No public Lean
development found proves Kac's formula, its
asymptotics, Kostlan's `√n`, the Shub–Smale theorem, the formula of Layer 4, the almost sure
closure 5.1 or the power-series statements 5.2–5.4.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.multivariateGaussian_zero_one`,
  `ProbabilityTheory.covarianceBilin_multivariateGaussian`,
  `ProbabilityTheory.charFun_multivariateGaussian`, `ProbabilityTheory.stdGaussian`,
  `ProbabilityTheory.gaussianReal`: the Gaussian laws of the statements and their covariances.
- `ProbabilityTheory.IsGaussianProcess`, `ProbabilityTheory.HasGaussianLaw.map`,
  `ProbabilityTheory.HasLaw`, `ProbabilityTheory.iIndepFun`, `ProbabilityTheory.covariance`.
- `MeasureTheory.Measure.ext_of_charFun`, `MeasureTheory.tendstoInMeasure_of_tendsto_ae`,
  `MeasureTheory.TendstoInMeasure.tendstoInDistribution`,
  `MeasureTheory.TendstoInDistribution.tendsto_charFun`,
  `MeasureTheory.isTightMeasureSet_of_tendsto_charFun`, `aemeasurable_of_tendsto_metrizable_ae'`:
  5.1.
- `AEMeasurable.mk`, `MeasureTheory.ae_all_iff` and `Measurable.tsum`: measurable
  versions of the coefficients in 1.1, 5.3 and 5.4.
- `exists_contDiff_support_eq_eq_one_iff` (cutoffs),
  `PiLp.volume_preserving_toLp`, `MeasureTheory.volume_preserving_funUnique`,
  `MeasureTheory.lintegral_tsum`, `Nat.multinomial`,
  `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`, `MeasureTheory.setLIntegral_const`,
  `Matrix.PosSemidef.diagonal`, `Real.Gamma_one_half_eq`,
  `integral_univ_inv_one_add_sq`, `MeasureTheory.integral_fun_norm_addHaar`,
  `EuclideanSpace.volume_ball`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`, `HasFPowerSeriesOnBall`.

### From Tau Ceti

- `TauCeti/Probability/Distributions/Gaussian/IsGaussianProcess.lean`:
  `ProbabilityTheory.IsGaussianProcess.indepFun_iff_covariance_eq_zero`, the independence of the
  regression residual, used in 1.1, 1.2, 3.2, 5.3 and 5.4;
  `ProbabilityTheory.iIndepFun.isGaussianProcess` and
  `ProbabilityTheory.IsGaussianProcess.sum_smul`, used in 5.2.
- `TauCeti/Probability/Distributions/Wishart/Agreement.lean`:
  `TauCeti.Probability.hasLaw_wishartGram_gaussian_nonsingularWishartMeasure`, and
  `TauCeti/Probability/Distributions/Wishart/Determinant.lean`:
  `TauCeti.Probability.integral_rpow_det_nonsingularWishartMeasure`, for the mean absolute
  determinant in 1.2 and 3.2.
- `TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Form.lean`:
  `TauCeti.polynomialForm` and `TauCeti.polynomialForm_monomial_monomial`, the Bombieri–Weyl
  inner product whose monomial weights identify the variances `kostlanWeight` of 3.2; named for
  orientation, no route uses them.

### From TauCetiRoadmap.GaussianFieldsSupremaAndExcursions

- §5.4 `lintegral_encard_levelSet_gaussian`, the Gaussian Kac–Rice formula with marks, used with
  no marks (`K = 0`, the whole mark space as `B`) in 1.1, 1.2, 3.2, 5.3 and 5.4. Its hypotheses,
  each checked in the route of 1.1: a field `f : Eucl n → Ω → Eucl n` with derivative matrix
  `Φ (Y t ω)` for an injective linear `Φ`, jointly measurable `f`, `Y` and marks; `C¹` paths for
  every `ω` on the whole space; `T` compact with `μH[n - 1] (frontier T) < ⊤`; `B` open with
  `dimH (frontier B) ≤ D + K − 1`; `(f, (Y, g))` a centred Gaussian process; a positive definite
  joint covariance of `(f t, Y t, g t)` for `t ∈ T`; the logarithmic modulus bound on the
  increments of `Y` and `g`; a continuous density `p t` of `f t` for `t ∈ T`; and a continuous
  linear regression `R t` with `(Y t, g t) − R t (f t)` independent of `f t`. The conclusion is
  `∫⁻ count = ∫⁻ t in T, p t u * ∫⁻ |det Φ(A)| 1_B`. The `C¹` hypothesis on the whole space is why
  each route inserts a smooth cutoff equal to `1` near the compact set `T`.
- Conventions: `Eucl` and `coordDeriv` (the latter stated in its §6.3), copied verbatim in
  `Suggested.lean` with docstrings naming the owner. Counts are `Set.encard` with `∫⁻` means, as
  there.

## References

- Alan Edelman and Eric Kostlan, *How many zeros of a random polynomial are real?*, Bull. Amer.
  Math. Soc. (N.S.) 32 (1995), 1–37; arXiv `math/9501224v1`, https://arxiv.org/abs/math/9501224v1.
  Theorems 2.1, 2.2, 3.1 and 7.1, §§3.1.2, 3.2.1, 3.2.3, 3.2.4 and 7.2.
- Jean-Marc Azaïs and Mario Wschebor, *On the roots of a random system of equations. The theorem
  of Shub and Smale and some extensions*, Found. Comput. Math. 5 (2005), 125–144,
  https://doi.org/10.1007/s10208-004-0119-0. Theorems 3 and 4 and §5.1, cited by the pages of
  the authors' 2004 copy on the publication page of M. Wschebor at `cmat.edu.uy`.
- Robert J. Adler and Jonathan E. Taylor, *Random Fields and Geometry*, Springer, 2007, through
  GaussianFieldsSupremaAndExcursions §5.4 (Corollary 11.2.2).
