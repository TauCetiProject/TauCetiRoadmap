# Roadmap: inference for circular and spherical data

**Summary.** Directional data are points of the circle or of the unit sphere `S^{d-1}` of a
`d`-dimensional real inner product space, such as wind directions or times of day. This roadmap
develops the basic inference for such data: the von Mises–Fisher model as an estimation problem,
and the classical tests of uniformity on the sphere and of goodness of fit on the circle.

For `d ≥ 2` the mean of the von Mises–Fisher law with mean direction `m` and concentration
`κ ≥ 0` is `A_d(κ) m` with `A_d = I_{d/2} / I_{d/2-1}`. That `A_d` is strictly increasing from
`[0, ∞)` onto `[0, 1)` is already in Lean outside Tau Ceti; it is stated here (1.1) only because
the likelihood theorem needs it. The headline theorems are these.

- *Maximum entropy.* Among all probability laws on the sphere with mean vector `A_d(κ) m`, the
  von Mises–Fisher law has the least relative entropy with respect to the uniform law, and it is
  the only law that attains it.
- *Maximum likelihood.* For a sample `x₁, …, xₙ` on `S^{d-1}` with resultant `S = ∑ xᵢ`, the
  maximum likelihood estimate of `(m, κ)` over `κ ≥ 0` exists and is unique exactly when
  `0 < ‖S‖ < n`; it is `m̂ = S / ‖S‖` with `A_d(κ̂) = ‖S‖ / n`.
- *Gaussian origin.* For a Gaussian vector `X = ν + σ Z` with `Z` standard, given `‖X‖ = r` the
  direction of `X` follows the von Mises–Fisher law with natural parameter `(r / σ²) ν`.
- *The Rayleigh test.* For independent uniform points of `S^{d-1}`,
  `(d / n) ‖X₁ + ⋯ + Xₙ‖²` converges in law to `χ²(d)`, in every dimension `d ≥ 1`.
- *Kuiper's and Watson's tests on the circle.* Kuiper's `V = sup (F̂ₙ - F) + sup (F - F̂ₙ)` and
  Watson's `U² = n ∫ (F̂ₙ - F - ∫ (F̂ₙ - F) dF)² dF` computed from any origin on the circle take
  the same value, for every hypothesised law. For a continuous `F` they are distribution-free,
  `U²` is the Cramér–von Mises statistic minus `n (ū - 1/2)²` and has the Fourier form
  `(2π² n)⁻¹ ∑_{j ≥ 1} |∑ᵢ e^{2πi j F(xᵢ)}|² / j²`. Under the null hypothesis `U²` converges in
  law to `∑_{j ≥ 1} (Z_j² + Z_j'²) / (4π² j²)`, whose distribution function is `K(π √x)` with `K`
  Kolmogorov's, mean `1/12` and variance `1/360`; and `√n V` converges in law to the range
  `sup B - inf B` of a Brownian bridge.

The roadmap builds on StandardDistributions, whose Layer 12 provides, implemented in Tau Ceti,
the uniform law on the sphere and the von Mises–Fisher and von Mises laws with their means.
MathematicalStatisticsNonparametric provides the empirical distribution function, the
Cramér–von Mises statistic and the Kolmogorov distribution function;
MathematicalStatisticsAsymptotic provides the multivariate central limit theorem and Donsker's
theorem with its Brownian bridge limit.

Layer 1 treats the von Mises–Fisher model, Layer 2 the Rayleigh test, Layer 3 the finite-sample
theory of Kuiper's and Watson's statistics and Layer 4 their limit laws.

## Conventions

**The circle.** Angles are points of `AddCircle (2 * π)`, the carrier of the von Mises law in
Tau Ceti (`TauCeti.Probability.vonMisesMeasure`), with Haar probability `haarAddCircle`. An angle
is a class modulo `2π`, so a statistic that is a function of the circle points has no origin; a
statistic built on real representatives depends a priori on where the circle is cut, and 3.1
proves that Kuiper's and Watson's statistics do not. The cut at `a : ℝ` is the chart
`circleChart a θ`, the representative of `θ` in `[a, a + 2π)`, given by Mathlib's
`AddCircle.equivIco (2 * π) a`; that equivalence needs `Fact (0 < 2 * π)`, which Mathlib does not
provide as a global instance, so the Lean file declares it as a local instance from
`Real.two_pi_pos`. Circle data are spherical data with `d = 2` through Tau Ceti's
`TauCeti.circleSphereHomeomorph`.

**The sphere.** `E` is a finite-dimensional real inner product space with `d = finrank ℝ E`,
the sphere is `sphere (0 : E) 1`, and `σ = uniformSphereMeasure E`. The von Mises–Fisher law
with natural parameter `η` is `vonMisesFisherNaturalMeasure η = σ.tilted ⟪η, ·⟫`, and with mean
direction `m` and concentration `κ` it is `vonMisesFisherMeasure m κ`, the natural law at `κ • m`
for `κ ≥ 0` and the zero measure for `κ < 0`. The direction of a vector is Tau Ceti's
`sphereDirection e x`, equal to `x / ‖x‖` for `x ≠ 0` and to the chosen point `e` at the origin.

**The mean resultant length.** `vmfMeanResultantLength d κ = I_{d/2}(κ) / I_{d/2-1}(κ)` with
`Real.besselI` of Tau Ceti. Lean's `besselI ν 0` is `0` for `ν ≠ 0` and `besselI 0 0 = 1`, so
`A_d(0) = 0` for every `d ≥ 2` (as `0 / 1` for `d = 2` and as the junk value `0 / 0` for `d ≥ 3`),
which is the value of the mean resultant length of the uniform law.

**Statistics of a real sample.** A sample of size `n` is `x : Fin n → ℝ`; `F̂ₙ = empiricalCdf x`
and `F = cdf P`, Mathlib's right-continuous distribution function of a probability `P` on `ℝ`.
`empiricalCdf` is copied verbatim from MathematicalStatisticsNonparametric, so the empty sample
has `F̂₀ = 0` (the junk value `0 / 0`). Suprema run over `ℚ`; both functions are bounded and
right-continuous, so the supremum over `ℚ` is the supremum over `ℝ`. A sequence of observations
`X : ℕ → Ω → ℝ` is sampled through `firstN X n`, and i.i.d. with law `P` means
`IsIndependentIdenticallyDistributed μ X P`, copied verbatim from MathematicalStatisticsFoundations
8.5. The uniform law on `[0, 1]` is `volume.restrict (Icc 0 1)`. Convergence in law is Mathlib's
`TendstoInDistribution`. The standard Gaussian on `E` is Mathlib's `stdGaussian E`, and i.i.d.
standard Gaussians are `Measure.infinitePi fun _ : ℕ ↦ gaussianReal 0 1`. A Brownian bridge law
is a probability `B` on `C(unitInterval, ℝ)` whose finite-dimensional marginals are the centred
Gaussians with covariance `min s t - s t`, the form in which MathematicalStatisticsAsymptotic 3.4
takes it.

## Layer 1: the von Mises–Fisher model

Throughout this layer `d ≥ 2`. Write `c(κ) = log ∫ exp (κ ⟪m, x⟫) dσ(x)`, the cumulant generating
function `cgf (⟪m, ·⟫) σ κ`; the observable `⟪m, ·⟫` is bounded by `1`, so `c` is finite and
analytic on all of `ℝ`, and `vonMisesFisherMeasure m κ = σ.tilted (κ ⟪m, ·⟫)` for `κ ≥ 0`.

### 1.1 The mean resultant length

`vmfMeanResultantLength d` is strictly increasing on `[0, ∞)` and its image of `[0, ∞)` is
`[0, 1)`: `strictMonoOn_vmfMeanResultantLength`. (Proved here, as an input of 1.3; the same fact is
in Lean outside Tau Ceti, see Prior formalization.)

Route. By Mathlib's `deriv_cgf`, `c'(κ)` is the mean of `⟪m, ·⟫` under `σ.tilted (κ ⟪m, ·⟫)`,
which is `A_d(κ)` by `integral_coe_vonMisesFisherMeasure` for `κ > 0` and by
`integral_coe_vonMisesFisherMeasure_zero` and the junk value of the Conventions for `κ = 0`. By
`iteratedDeriv_two_cgf` and `variance_tilted_mul`, `c''(κ)` is the variance of `⟪m, ·⟫` under the
tilted law. That law has a positive density against `σ`, and under `σ` the observable `⟪m, ·⟫`
has the law of `-1 + 2β` with `β` a Beta `((d-1)/2, (d-1)/2)` variable
(`map_inner_uniformSphereMeasure`), which charges every subinterval of `[-1, 1]`; so the variance
is positive and `A_d` is strictly increasing (`strictMonoOn_of_deriv_pos`). The mean is `< 1`
because `⟪m, x⟫ < 1` off the `σ`-null point `m`. For the limit, fix `0 < ε < 1`; the tilted mass
of `{⟪m, ·⟫ ≤ 1 - ε}` is at most `exp (-κ ε / 2) / σ {⟪m, ·⟫ ≥ 1 - ε / 2}`, and the denominator is
positive by the same Beta law, so `1 - A_d(κ) ≤ ε + 2 exp (-κ ε / 2) / σ {⟪m, ·⟫ ≥ 1 - ε / 2}`
and `A_d(κ) → 1`. `A_d` is continuous on `[0, ∞)` as the derivative of an analytic function, so
by the intermediate value theorem its image is `[A_d(0), 1) = [0, 1)`.

**Checks.**

- `A_2(1) = I₁(1) / I₀(1) ≈ 0.44639`; the reversed ratio `I₀ / I₁` is `≈ 2.2402` at `1`, not a
  mean resultant length.
- `A_3(κ) = coth κ - 1 / κ` for `κ > 0`, so `A_3(20) = 0.95` to two decimals.
- `A_d(0) = 0` holds in Lean with its junk values, for `d = 2` and for `d = 3`.

*Needs:* nothing beyond the suppliers.

### 1.2 Maximum entropy

Let `κ ≥ 0` and let `P` be a probability on the sphere with `∫ x dP = A_d(κ) m`. Then
`klDiv (vonMisesFisherMeasure m κ) σ ≤ klDiv P σ`, with equality exactly when
`P = vonMisesFisherMeasure m κ`: `klDiv_vonMisesFisherMeasure_le`. [BDGS], §2.1, p. 1349,
states that the von Mises–Fisher density is the maximum-entropy density with a given mean.
(Proved here.)

Route. Put `f x = κ (1 - ⟪m, x⟫) ≥ 0`; then `σ.tilted (-f) = vonMisesFisherMeasure m κ`, since
tilting ignores additive constants. Tau Ceti's `klDiv_tilted_neg_add_ofReal_neg_log` gives, for
every probability `Q`,
`klDiv Q vMF + ofReal (-log Z) = ∫⁻ ofReal (f x) dQ + klDiv Q σ` with `Z = ∫ exp (-f) dσ ≤ 1`.
For `Q = P` and for `Q = vMF` the integral equals `κ (1 - A_d(κ))`, by the mean constraint and by
the mean formula (`integral_coe_vonMisesFisherMeasure`, or the uniform law when `κ = 0`). With
`Q = vMF` and `klDiv vMF vMF = 0` this makes `klDiv vMF σ` finite, and subtracting the two
identities gives `klDiv P σ = klDiv P vMF + klDiv vMF σ`. Mathlib's `klDiv_eq_zero_iff` gives
the equality case.

**Checks.**

- `κ = 0`: the statement is Gibbs' inequality `0 ≤ klDiv P σ` for centred `P`, with equality only
  at `σ`.
- On the circle with `κ = 0.8`, the von Mises law has `klDiv = κ A_2(κ) - log I₀(κ) ≈ 0.14284`,
  and the cardioid density `1 + 2 A_2(κ) cos θ` against Haar measure, which has the same mean,
  has `klDiv ≈ 0.14958`.

*Needs:* nothing beyond the suppliers.

### 1.3 Maximum likelihood

The log-likelihood of `x : Fin n → sphere` is
`vmfLogLikelihood x m κ = ∑ᵢ (κ ⟪m, xᵢ⟫ - c(κ))`, the logarithm of the product of the densities
`exp (κ ⟪m, xᵢ⟫ - c(κ))` of `vonMisesFisherMeasure m κ` against `σ`. Over `(m, κ)` with `κ ≥ 0`:

- a unique maximizer exists exactly when `0 < ‖S‖ < n`, `S = ∑ xᵢ`:
  `existsUnique_isMax_vmfLogLikelihood_iff`;
- when `0 < ‖S‖ < n`, `(m, κ)` is a maximizer exactly when `m = S / ‖S‖` and
  `A_d(κ) = ‖S‖ / n`: `isMax_vmfLogLikelihood_iff`.

The equations `m̂ = S / ‖S‖` and `A_d(κ̂) = ‖S‖ / n` are [BDGS], equations (2.4)–(2.5), derived
there as first-order conditions in Appendix A.1, pp. 1373–1374. (Existence and uniqueness proved
here.)

Route. The normalizer `∫ exp (κ ⟪m, y⟫) dσ(y)` does not depend on `m`: a linear isometry sends
`m` to any other unit vector and preserves `σ` (`LinearIsometryEquiv.map_uniformSphereMeasure`).
So `vmfLogLikelihood x m κ = κ ⟪m, S⟫ - n c(κ)`. For `κ > 0` and `S ≠ 0`, Cauchy–Schwarz on
the sphere makes `m = S / ‖S‖` the unique maximizer in `m`, giving `g(κ) = κ ‖S‖ - n c(κ)`. By
1.1, `g'(κ) = ‖S‖ - n A_d(κ)` is strictly decreasing from `‖S‖` at `0` to `‖S‖ - n` at infinity.
If `0 < ‖S‖ < n` it has exactly one zero `κ̂ > 0`, where `g` has its unique maximum on `[0, ∞)`;
at `κ = 0` the likelihood is `0` for every `m` and smaller than `g(κ̂)`. If `‖S‖ = n` then
`g' > 0` everywhere and, since `⟪m, S⟫ ≤ ‖S‖`, no maximizer exists. If `S = 0` the likelihood is
`-n c(κ)`, maximal exactly at `κ = 0` (`c(κ) > c(0) = 0` for `κ > 0` by 1.1), with every `m` a
maximizer; the sphere has more than one point, so the maximizer is not unique. This includes
`n = 0`.

**Checks.**

- `n = 1`: `‖S‖ = 1 = n`, so no maximizer: the likelihood increases without bound along `m = x₁`.
- Two antipodal points: `S = 0`, the maximizers are all `(m, 0)`.
- On `S²` with `‖S‖ / n = 0.638`, the root of `coth κ - 1 / κ = 0.638` is `κ̂ = 2.694` to three
  decimals.

*Needs:* 1.1.

### 1.4 The Gaussian origin of the von Mises–Fisher law

`vmfDirectionKernel ν σ` is the Markov kernel `r ↦ vonMisesFisherNaturalMeasure ((r / σ²) • ν)`
from `ℝ` to the sphere. For `σ > 0` and `X = ν + σ Z` with `Z` standard Gaussian on `E`, the
joint law of `(‖X‖, sphereDirection e X)` is the law of `‖X‖` composed with this kernel (`⊗ₘ`):
`map_norm_sphereDirection_gaussian`. [HG], §1, p. 2, states the case of a unit mean, covariance
`κ⁻¹ I` and radius `1`. (Proved here.)

Route. The law of `X` has density `exp (⟪ν, x⟫ / σ² - ‖ν‖² / (2σ²))` against the law of `σ Z`. By
Tau Ceti's `stdGaussian_map_sphereDirection_prod_norm` and `sphereDirection_smul_of_pos`, under the
law of `σ Z` the direction is uniform and independent of the norm. At `x = r u` with `r = ‖x‖`
and `u` the direction, the density is a function of `r` times `exp (r ⟪ν, u⟫ / σ²)`. Hence the law
of `(r, u)` under `X` is a product `ρ ⊗ σ` tilted by `(r, u) ↦ r ⟪ν, u⟫ / σ²`; testing against
`1_A(r) 1_B(u)` and using Fubini shows that it is `ρ' ⊗ₘ vmfDirectionKernel ν σ`, where `ρ'` has
density `∫ exp (r ⟪ν, u⟫ / σ²) dσ(u)` against `ρ` (up to the normalizing constant) and is the law
of `‖X‖`. The origin is a null set, so the choice of `e` does not matter. Measurability of the
kernel is Tau Ceti's `measurable_vonMisesFisherNaturalMeasure`.

**Checks.**

- `ν = 0`: the kernel is constantly `σ`, and the statement is
  `stdGaussian_map_sphereDirection_prod_norm` (direction uniform and independent of the radius).
- In the plane with `ν = 1.7 (0.8, -0.6)` and `σ = 0.9`, the angular density of the Gaussian on
  the circle of radius `r ∈ {0.3, 1, 2.5}`, normalized, is the von Mises density with mean
  `arg ν` and concentration `r ‖ν‖ / σ²`.

*Needs:* nothing beyond the suppliers.

### Examples

- The circle is the case `d = 2`, where `A_2 = I₁ / I₀` and the von Mises–Fisher law is
  StandardDistributions' von Mises law transported by `circleSphereHomeomorph`.
- For `d = 3`, `A_3(κ) = coth κ - 1 / κ`, and the likelihood equation reads
  `coth κ̂ - 1 / κ̂ = ‖S‖ / n`.

### Dependencies

StandardDistributions Layer 12 (all implemented in Tau Ceti); Mathlib's cumulant generating
function and tilted measures; Tau Ceti's relative-entropy identity for Gibbs measures.

## Layer 2: the Rayleigh test

### 2.1 The Rayleigh limit

For `X : ℕ → Ω → sphere` i.i.d. with law `σ`, the statistics
`(d / n) ‖X₀ + ⋯ + X_{n-1}‖²` converge in law to `‖Z‖²`, `Z` standard Gaussian on `E`, whose law
is `chiSquaredMeasure d` by Tau Ceti's `stdGaussian_map_norm_sq`: `tendstoInDistribution_rayleigh`.
[GPV], §2.5 for `d = 2` and §3.1 for `S^{p-1}`, states the result. (Proved here.)

Route. The embedded mean is `0` (`integral_coe_uniformSphereMeasure`). For a unit vector `v`,
`E ⟪v, X₀⟫² = 1 / d`: by `LinearIsometryEquiv.map_uniformSphereMeasure` this does not depend on
`v`, and over an orthonormal basis the squares add up to `‖X₀‖² = 1`. By polarization the
covariance is `(1/d) I`. Transport `E` isometrically to `EuclideanSpace ℝ (Fin d)` and apply
MathematicalStatisticsAsymptotic 1.2: `n^{-1/2} ∑ Xᵢ` converges in law to the centred Gaussian
with covariance `(1/d) I`, the law of `d^{-1/2} Z`. The continuous map `y ↦ d ‖y‖²` and Mathlib's
`TendstoInDistribution.continuous_comp` finish. For `d = 1` the sphere is `{±1}` and the same
argument applies; for `d = 0` the sphere is empty and the hypothesis is never met.

**Checks.**

- For every `n ≥ 1` the statistic has mean exactly `d`: the cross terms have mean `0`.
- `n = 0`: the statistic is `(d / 0) · 0 = 0`.
- For `d = 2` the limit law is `chiSquaredMeasure 2 = expMeasure (1/2)` (`chiSquaredMeasure_two`).

*Needs:* nothing beyond the suppliers.

### Examples

- The circle: `χ²(2)` is the exponential law of mean `2`, so the level-`5%` critical value of
  `2 ‖S‖² / n` in the limit is `2 log 20 = 5.991` to three decimals.

### Dependencies

MathematicalStatisticsAsymptotic 1.2; Tau Ceti's uniform sphere law and `stdGaussian_map_norm_sq`.

## Layer 3: Kuiper's and Watson's statistics

For a probability `P` on `ℝ` and `x : Fin n → ℝ`, with `G = F̂ₙ - F`:

- `kuiperStatistic P x = sup_{t ∈ ℚ} G(t) + sup_{t ∈ ℚ} (-G(t))`;
- `watsonU2 P x = n ∫ (G - ∫ G dP)² dP`.

For a law `ν` on the circle, `circleKuiper ν a θ` and `circleWatsonU2 ν a θ` are these statistics
for the law `ν.map (circleChart a)` and the sample `circleChart a ∘ θ`.

### 3.1 Independence of the origin

For every probability `ν` on the circle, every sample `θ` and all `a, b : ℝ`,
`circleKuiper ν a θ = circleKuiper ν b θ` and `circleWatsonU2 ν a θ = circleWatsonU2 ν b θ`:
`circleKuiper_circleWatsonU2_origin`. [GPV], §§2.1–2.2, states the invariance for the uniform law.
(Proved here, with atoms allowed.)

Route. `circleChart (a + 2π) = circleChart a + 2π`, and both statistics are unchanged when law
and sample are translated together, so take `a < b < a + 2π`. Let `G_a`, `G_b` be the differences
for the two charts. On `[b, a + 2π)`, `F_b(s) = F_a(s) - F_a(b⁻)` and likewise for `F̂`; on
`[a + 2π, b + 2π)`, `F_b(s) = 1 - F_a(b⁻) + F_a(s - 2π)`. Hence
`G_b(s) = G_a(τ s) - G_a(b⁻)` with `τ s = s` or `s - 2π`, and `G_b = 0` outside `[b, b + 2π)`.
The set of values of `G_a` on `ℝ` is its set of values on `[a, a + 2π)` together with `0`, and
`0 = G_a((a + 2π)⁻)` because both laws give `[a, a + 2π)` full mass; `G_a(b⁻)` is a limit of
values on `[a, b)`. So `sup G - inf G` is the same for both charts, which is Kuiper's statistic.
Watson's is `n` times the variance of `G` under the law, and `τ` carries one law to the other, so
it changes by the constant `G_a(b⁻)` only.

**Checks.**

- `n = 0`: `F̂₀ = 0`, so `V = 0 + 1 = 1` and `U² = 0` for every origin.
- `n = 1` and `ν` the Haar probability: `V = 1` and `U² = 1/12` for every origin.
- Let `ν` give mass `0.15, 0.1, 0.05` to the angles `0, 2.2, 5.9` and have density
  `0.7 (1 + 0.6 cos (θ - 1)) / (2π)` against Lebesgue measure elsewhere, and let
  `θ = (0, 0, 2.2, 1, 4, 5.9, 3.3)`. For the origins `-π, 0, 0.5, 2.2, 3, 5.9, 7`, including cuts
  at an atom and at a tie, `V = 0.2880` and `U² = 0.0391` to four decimals.

*Needs:* nothing beyond the definitions.

### 3.2 Watson's statistic and the Cramér–von Mises statistic

For `F` continuous, `watsonU2 P x = cvmStatistic P x - n (ū - 1/2)²` with
`ū = (∑ F(xᵢ)) / n`: `watsonU2_eq_cvmStatistic_sub`. With
MathematicalStatisticsNonparametric's `cvmStatistic_eq` this is the order-statistic formula of
[GPV], §2.2. (Proved here.)

Route. Expanding the square, `U² = n ∫ G² dP - n (∫ G dP)²`. For continuous `F`,
`∫ F̂ₙ dP = (1/n) ∑ P [xᵢ, ∞) = 1 - ū` and `∫ F dP = 1/2`: the second integral is
`(P ⊗ P) {(s, t) | s ≤ t}`, the diagonal is null because `P` has no atoms, and the two halves
have equal mass by symmetry. So `∫ G dP = 1/2 - ū`. For `n = 0` both sides are `0`.

**Checks.** `n = 1`: `U² = 1/12 + (u - 1/2)² - (u - 1/2)² = 1/12`.

*Needs:* nothing beyond the definitions.

### 3.3 Kuiper's formula

For `n ≥ 1`, `F` continuous and `x` monotone,
`kuiperStatistic P x = max_i ((i + 1) / n - F(xᵢ)) + max_i (F(xᵢ) - i / n)`, `i` running over
`Fin n` from `0`: `kuiperStatistic_eq_iSup`. [GPV], §2.1, with a one-based index. (Proved here.)

Route. `G` is right-continuous, jumps up at the data and is nonincreasing between consecutive
data points, so its supremum is attained at a data point and equals `max_i ((i + 1)/n - F(xᵢ))`
when ties are grouped (at a tie the largest index counts). Its infimum is a left limit at a data
point, `min_i (i / n - F(xᵢ))`, or the value `0` near `±∞`, which is at least the left limit
`-F(x₀)` at `x₀`. The supremum over
`ℚ` equals that over `ℝ` by right-continuity.

**Checks.**

- `n = 1`: `V = (1 - u) + u = 1`.
- Ties: `x = (0.1, 0.3, 0.3, 0.7)` under the uniform law gives `V = 0.45 + 0.1 = 0.55`, which the
  definition also gives.

*Needs:* nothing beyond the definitions.

### 3.4 Distribution-freeness

For continuous `F`, the law of `kuiperStatistic P` under `P^n` equals the law of
`kuiperStatistic U` under `U^n`, `U` the uniform law on `[0, 1]`: `map_kuiperStatistic_pi`; and
the same for `watsonU2`: `map_watsonU2_pi`. (Proved here.)

Route. Pointwise, `V(P, x) = V(U, F ∘ x)` and `U²(P, x) = U²(U, F ∘ x)` for every sample `x`:
both statistics are symmetric in the sample, so sort it, and the right sides of 3.3 and 3.5
depend on `x` only through `F ∘ x`; for `n = 0` both sides are `1`, respectively `0`. A continuous
`F` gives `P {t} = F(t) - F(t⁻) = 0`, so `P` has no atoms, and Tau Ceti's
`cdf_map_eq_volume_restrict` (the probability integral transform) gives `P.map F = U`; hence
`P^n.map (F ∘ ·) = U^n`.

**Checks.** The pointwise identity holds for samples with points inside an interval where `F` is
flat, such as `x = (1.5, 1.7)` for the mixture of the uniform laws on `[0, 1]` and `[2, 3]`.

*Needs:* 3.3, 3.5.

### 3.5 The Fourier form of Watson's statistic

For continuous `F`,
`watsonU2 P x = (2π² n)⁻¹ ∑_{j ≥ 1} |∑ᵢ exp (2πi j F(xᵢ))|² / j²`: `watsonU2_eq_tsum`.
(Proved here.)

Route. Off a `P`-null set, `G(t) = g(F(t))` with `g(u) = (1/n) #{i | F(xᵢ) ≤ u} - u` on `[0, 1]`:
the exceptions lie in intervals where `F` is flat. Since `P.map F = U` (as in 3.4), `U² = n`
times the variance of `g` on `[0, 1]`, which by Parseval on `AddCircle 1` (Mathlib's
`tsum_sq_fourierCoeff`) is `n ∑_{j ≠ 0} |ĝ(j)|²`. For `j ≠ 0`, `ĝ(j) = (2πi j n)⁻¹ ∑ᵢ e^{-2πi j uᵢ}`
with `uᵢ = F(xᵢ)`, from `∫_{uᵢ}^1 e^{-2πi j u} du = (1 - e^{-2πi j uᵢ}) / (-2πi j)` and
`∫_0^1 u e^{-2πi j u} du = 1 / (-2πi j)`; the terms `±j` contribute equally. For `n = 0` both
sides are `0`.

**Checks.**

- `n = 1`: `(2π²)⁻¹ ∑ 1/j² = 1/12`.
- The normalization `2 / (π² n)` instead of `(2π² n)⁻¹` gives `4 U²`, not `U²`.

*Needs:* nothing beyond the definitions.

### Examples

- On the circle the hypothesis of uniformity is `ν = haarAddCircle`; its chart law is the
  uniform law on `[a, a + 2π)`, and 3.3 reads `V = max ((i+1)/n - uᵢ) + max (uᵢ - i/n)` with
  `uᵢ = (θᵢ - a) / (2π)` sorted.

### Dependencies

MathematicalStatisticsNonparametric 3.5 (`cvmStatistic`, `cvmStatistic_eq`); Tau Ceti's
probability integral transform; Mathlib's Parseval identity on `AddCircle`.

## Layer 4: limit laws

`watsonSeries z = ∑_{j ≥ 0} (z_{2j}² + z_{2j+1}²) / (4π² (j + 1)²)`, summed in `ℝ≥0∞` and read in
`ℝ`, and `watsonLimitLaw` is its law under i.i.d. standard Gaussians.

### 4.1 Watson's limit theorem

For `X` i.i.d. with law `P` and continuous `F`, `watsonU2 P (firstN X n)` converges in law to
`watsonSeries` under `Measure.infinitePi fun _ ↦ gaussianReal 0 1`:
`tendstoInDistribution_watsonU2`. (Proved here.)

Route. By 3.5 the statistic is a function of `uᵢ = F(Xᵢ)`, i.i.d. uniform on `[0, 1]` by the
probability integral transform. For fixed `J`, the vectors
`n^{-1/2} (∑ᵢ cos 2πj uᵢ, ∑ᵢ sin 2πj uᵢ)_{j ≤ J}` converge in law to a centred Gaussian with
covariance `(1/2) I` (MathematicalStatisticsAsymptotic 1.2: the coordinates have mean `0`,
variance `1/2` and are uncorrelated), so the truncation `T_{J,n}` of 3.5 to `j ≤ J` converges in
law to the truncated Watson series `T_J` (continuous mapping). The remainders satisfy
`E |U² - T_{J,n}| = (2π²)⁻¹ ∑_{j > J} 1/j²` for every `n ≥ 1`, since `E |∑ᵢ e^{2πi j uᵢ}|² = n`,
and `E |T - T_J|` is the same bound. For a bounded `L`-Lipschitz `h`,
`|E h(U²) - E h(T)| ≤ 2L (2π²)⁻¹ ∑_{j > J} 1/j² + |E h(T_{J,n}) - E h(T_J)|`; let `n → ∞` and
then `J → ∞`, and conclude by Mathlib's `tendsto_iff_forall_lipschitz_integral_tendsto`.

**Checks.** `E U² = 1/12` for every `n ≥ 1` under the null hypothesis, equal to the mean of the
limit (4.2).

*Needs:* 3.5.

### 4.2 Watson's limit law

`watsonLimitLaw` is a probability with mean `1/12` and variance `1/360`, and
`cdf watsonLimitLaw x = kolmogorovCdf (π √x)` for every real `x`: `watsonLimitLaw_cdf`. [GPV],
§2.2, states the distribution function. (Proved here.)

Route. The terms of the series are independent (`iIndepFun_infinitePi`), and
`z_{2j}² + z_{2j+1}²` has law `chiSquaredMeasure 2 = expMeasure (1/2)` (`gaussianReal_map_sq`,
`chiSquaredMeasure_conv_chiSquaredMeasure`, `chiSquaredMeasure_two`), so the `j`-th term is
exponential with rate `λ_j = 2π² (j + 1)²` (`expMeasure_map_const_mul`). Mean and variance:
`∑ 1/λ_j = 1/12` and `∑ 1/λ_j² = 1/360` by `hasSum_zeta_two` and `hasSum_zeta_four`; the series
is finite almost surely, so its `ℝ≥0∞` sum is real. The partial sum `T_J` of `J` terms has law
`hypoexponentialMeasure λ` (`infinitePi_map_restrict`, `iIndepFun_iff_map_fun_eq_pi_map`), so by
`cdf_hypoexponentialMeasure_of_injective`, for `x ≥ 0`,
`P(T_J ≤ x) = 1 - ∑_{k ≤ J} e^{-2π² k² x} ∏_{j ≤ J, j ≠ k} j² / (j² - k²)`. The product is
`2 (-1)^{k-1} (J!)² / ((J - k)! (J + k)!)`, by telescoping `∏ j/(j - k)` and `∏ j/(j + k)`; it
has absolute value at most `2` and tends to `2 (-1)^{k-1}`. Dominated convergence for the sum
over `k` (for `x > 0`) and `{T ≤ x} = ⋂_J {T_J ≤ x}` give
`P(T ≤ x) = 1 - 2 ∑_{k ≥ 1} (-1)^{k-1} e^{-2π² k² x} = kolmogorovCdf (π √x)`. For `x ≤ 0` both
sides are `0`, as `T > 0` almost surely and `√x = 0`.

**Checks.**

- The product formula holds exactly for all `1 ≤ k ≤ J ≤ 11`.
- `kolmogorovCdf (π √0.187) ≈ 0.9501`.
- The finite-`J` distribution functions at `x = 0.05` are `≈ 0.3485, 0.2988, 0.2935` for
  `J = 10, 100, 1000`, decreasing to `K(π √0.05) ≈ 0.2929`.

*Needs:* nothing beyond the suppliers.

### 4.3 Kuiper's limit theorem

For `X` i.i.d. with law `P`, continuous `F`, and a Brownian bridge law `B` on
`C(unitInterval, ℝ)`, `√n · kuiperStatistic P (firstN X n)` converges in law to
`x ↦ sup x - inf x` under `B`: `tendstoInDistribution_kuiperStatistic`. (Proved here.)

Route. `√n V = Φ(√n (F̂ₙ - F))` with `Φ f = sup f - inf f` on the bounded functions of `t ∈ ℝ`,
by right-continuity. `Φ` is `2`-Lipschitz for the supremum norm. MathematicalStatisticsAsymptotic
3.4 (`isDonsker_indicator_Iic`) gives outer convergence of the empirical process to a tight law
`L`, which is a Brownian bridge law for the half-line indicators (3.1,
`IsDonsker.isBrownianBridgeLaw`), equal by uniqueness of marginals to the image of `B` under
`x ↦ x ∘ F` (`isBrownianBridgeLaw_map_comp_cdf`, `ext_of_marginal`). The bridge 2.2 of that
roadmap turns this into
convergence in law of `Φ` of the process to `L.map Φ`, under the product laws `P^n`; the law of
`firstN X n` under `μ` is `P^n` by independence, and convergence in law depends only on the laws.
Finally `Φ (x ∘ F) = sup x - inf x` for continuous `x` on `[0, 1]`: the range of `F` contains
`(0, 1)` and lies in `[0, 1]`.

**Checks.**

- `n = 1`: `√1 · V = 1`.
- `sup x - inf x ≥ 0`; for a bridge path, `x 0 = 0` gives `sup x ≥ 0 ≥ inf x`.

*Needs:* nothing beyond the suppliers.

### Examples

- Uniformity on the circle: the level-`5%` critical value `0.187` of Watson's `U²` in the limit
  has `K(π √0.187) ≈ 0.9501` (4.2).

### Dependencies

MathematicalStatisticsAsymptotic 1.2, 2.2, 2.3, 3.1, 3.4; Tau Ceti's chi-squared, exponential and
hypoexponential laws; Mathlib's zeta values and Lipschitz portmanteau theorem.

## Scope and ownership

Owned here: maximum entropy (1.2), maximum likelihood for the von Mises–Fisher model (1.3), the
Gaussian origin (1.4), the Rayleigh limit (2.1), Kuiper's and Watson's statistics with their
finite-sample theory (3.1–3.5) and their limit laws (4.1–4.3). The monotonicity and range of the
mean resultant length (1.1) is stated here as an input of 1.3 only.

The laws themselves are StandardDistributions Layer 12's: the uniform law on the sphere, the von
Mises–Fisher law, its normalizer, its mean `A_d(κ) m` and its equivariance, the von Mises law and
its trigonometric moments, and the wrapped normal and wrapped Cauchy laws. They are implemented in
Tau Ceti and used through its declarations, not restated. The empirical distribution function,
the Kolmogorov–Smirnov and Cramér–von Mises statistics and the Kolmogorov distribution are
MathematicalStatisticsNonparametric's; the multivariate central limit theorem, empirical processes
and Brownian bridge laws are MathematicalStatisticsAsymptotic's. The Brownian bridge itself is
constructed by StochasticCalculus §1.4.

Dimension `d = 1` is excluded from Layer 1: the sphere is `{±1}`, and the mean formula of Tau Ceti
used by the routes needs `d ≥ 2`. Layer 2 holds for every `d`.

Not treated: Kuiper's explicit series for the limit law of `√n V` and its `n^{-1/2}` correction;
the exact law of the resultant length for `n ≥ 3` (Kluyver's integral, which needs Bessel
functions of the first kind); the local optimality of the Rayleigh test and the Sobolev class of
tests; tests on the sphere other than Rayleigh's; the Watson–Williams approximate test for equal
mean directions; Bayesian and regression models for directional data.

**Prior formalization.** A web search, GitHub code search and an index of public Lean repositories
found no Lean development with the Rayleigh limit, Kuiper's or Watson's statistics, the
maximum-entropy property or the maximum likelihood theorem. The monotonicity and
range of the Bessel ratio in 1.1 are in Lean in libraries that are not dependencies of Tau Ceti,
so 1.1 is stated here in its own form; no declaration was copied from them. The PaperLib library
of google-deepmind's `formal-papers` repository (commit
`91adefe6461210c45db016e24d90cbff62062886`), in
`PaperLib/Analysis/SpecialFunctions/ModifiedBessel/Ratio.lean`, proves for `ν ≥ -1/2` that
`I_{ν+1} / I_ν` is strictly increasing with range `[0, 1)` on `[0, ∞)` and tends to `1`
(`strictMono_besselIRatio`, `image_besselIRatio_Ici_zero`, `tendsto_besselIRatio_atTop`), with an
inverse `besselIRatioInv`; the same library has closed forms for relative entropies of
von Mises–Fisher laws (`PaperLib/InformationTheory/KullbackLeibler/VonMisesFisher.lean`). The
case `d = 2` (`I₁ / I₀` increasing on `(0, ∞)`) is `strictMonoOn_besselI_one_div_zero` in
`formal-papers-2025` (commit `e6720d19c303b72fdea348bdc7aa3445a0a095cf`, `arxiv/2510.18367`), and
monotonicity lemmas for the same ratio are in
`projects/sharp-mean-field-lsi/lean/Campaign/DGPS/Circle/BesselMonotonicity.lean` of
`DGR-Collab-Public` (commit `0e65eebf06a989e6da2f0ce34384afe75083d9d7`). `formal-papers-2023`
(commit `b3424c5cdc40fc76511b1aa7dc9278f56549bb52`, `arxiv/2304.05988`) defines the sample mean
resultant length and an approximate concentration estimator, not the maximum likelihood estimate.

## Exact supplier contracts

Pins: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`.

### From Mathlib

- `AddCircle.equivIco` (`Mathlib/Topology/Instances/AddCircle/Defs.lean`), `Real.two_pi_pos`
  (Conventions).
- `ProbabilityTheory.cgf`, `deriv_cgf`, `iteratedDeriv_two_cgf`
  (`Mathlib/Probability/Moments/MGFAnalytic.lean`); `Measure.tilted`, `variance_tilted_mul`
  (`Mathlib/Probability/Moments/Tilted.lean`) (1.1, 1.3).
- `InformationTheory.klDiv`, `klDiv_eq_zero_iff`, `klDiv_self`
  (`Mathlib/InformationTheory/KullbackLeibler/Basic.lean`) (1.2).
- `stdGaussian`, `gaussianReal`, `multivariateGaussian`, `Measure.infinitePi`,
  `infinitePi_map_restrict` (`Mathlib/Probability/ProductMeasure.lean`), `iIndepFun_infinitePi`
  (`Mathlib/Probability/Independence/InfinitePi.lean`), `iIndepFun_iff_map_fun_eq_pi_map`
  (`Mathlib/Probability/Independence/Basic.lean`) (1.4, 2.1, 4.1, 4.2).
- `TendstoInDistribution`, `TendstoInDistribution.continuous_comp`
  (`Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`);
  `tendsto_iff_forall_lipschitz_integral_tendsto` (`Mathlib/MeasureTheory/Measure/Portmanteau.lean`)
  (2.1, 4.1, 4.3).
- `ProbabilityTheory.cdf`, `Measure.pi`, `Measure.compProd`, `ProbabilityTheory.Kernel`.
- `fourier`, `fourierCoeff`, `tsum_sq_fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`)
  (3.5).
- `hasSum_zeta_two`, `hasSum_zeta_four` (`Mathlib/NumberTheory/ZetaValues.lean`) (4.2).

### From Tau Ceti

- `TauCeti.Probability.uniformSphereMeasure`, `integral_coe_uniformSphereMeasure`,
  `LinearIsometryEquiv.map_uniformSphereMeasure`, `stdGaussian_map_sphereDirection_prod_norm`
  (`TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean`); `map_inner_uniformSphereMeasure`
  (`…/Uniform/Sphere/Coordinate.lean`) (1.1, 1.4, 2.1).
- `TauCeti.sphereDirection`, `sphereDirection_smul_of_pos`
  (`TauCeti/Analysis/Normed/Module/Normalize.lean`) (1.4).
- `vonMisesFisherNaturalMeasure`, `vonMisesFisherMeasure`, `vonMisesFisherMeasure_of_nonneg`,
  `measurable_vonMisesFisherNaturalMeasure`
  (`TauCeti/Probability/Distributions/VonMisesFisher/Basic.lean`);
  `integral_coe_vonMisesFisherMeasure`, `integral_coe_vonMisesFisherMeasure_zero` (`…/Moments.lean`)
  (Layer 1).
- `Real.besselI`, `besselI_zero` (`TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`) (1.1).
- `TauCeti.klDiv_tilted_neg_add_ofReal_neg_log`
  (`TauCeti/InformationTheory/KullbackLeibler/Tilted.lean`) (1.2).
- `stdGaussian_map_norm_sq` (`TauCeti/Probability/Distributions/Chi/Gaussian.lean`),
  `chiSquaredMeasure`, `chiSquaredMeasure_two`, `chiSquaredMeasure_conv_chiSquaredMeasure`
  (`…/ChiSquared/Basic.lean`), `gaussianReal_map_sq` (`…/Gaussian/ChiSquared.lean`) (2.1, 4.2).
- `expMeasure_map_const_mul` (`…/Exponential/Basic.lean`), `hypoexponentialMeasure`,
  `cdf_hypoexponentialMeasure_of_injective` (`…/Hypoexponential/Basic.lean`, `…/Cdf.lean`) (4.2).
- `MeasureTheory.Measure.cdf_map_eq_volume_restrict` (`TauCeti/Probability/Quantile.lean`): for
  a probability `ν` on `ℝ` with no atoms, `(cdf ν)` pushes `ν` to `volume.restrict (Icc 0 1)`
  (3.4, 3.5, 4.1).
- `TauCeti.circleSphereHomeomorph` (`TauCeti/Geometry/Euclidean/Circle.lean`),
  `TauCeti.Probability.vonMisesMeasure` (`…/Distributions/VonMises/Basic.lean`) (Conventions,
  Examples).

### From TauCetiRoadmap.MathematicalStatisticsFoundations

- §8.5 `IsIndependentIdenticallyDistributed` (copied verbatim).

### From TauCetiRoadmap.MathematicalStatisticsNonparametric

- `empiricalCdf`, `firstN` (copied verbatim from its Foundations section), §3.5 `cvmStatistic`
  and §3.6 `kolmogorovCdf` (copied verbatim).
- §3.5 `cvmStatistic_eq`: for `0 < n`, continuous `F` and monotone `x`,
  `cvmStatistic P x = 1 / (12 n) + ∑ᵢ (F(xᵢ) - (2i + 1) / (2n))²` (3.2).

### From TauCetiRoadmap.MathematicalStatisticsAsymptotic

- §1.2 `tendstoInDistribution_inv_sqrt_smul_sum_sub_euclidean`: for i.i.d. square-integrable
  vectors in `EuclideanSpace ℝ (Fin k)`, `n^{-1/2} ∑ (Xᵢ - E X₀)` converges in law to
  `multivariateGaussian 0 (covMatrix (law of X₀))` (2.1, 4.1).
- §2.2 `TendstoInOuterDistribution.tendstoInDistribution_comp`: a continuous measurable image of
  an outer-convergent process converges in law (4.3).
- §2.3 `ext_of_marginal`: two tight probabilities on `ℓ^∞(T)` with the same finite-dimensional
  marginals are equal (4.3).
- §3.1 `IsDonsker.isBrownianBridgeLaw`, §3.4 `isDonsker_indicator_Iic` and
  `isBrownianBridgeLaw_map_comp_cdf`: the half-line indicators are Donsker for every `P` on `ℝ`,
  and the limit is the image of a standard bridge law `B` under `x ↦ x ∘ F` (4.3).

## References

- [GPV] E. García-Portugués and T. Verdebout, *An overview of uniformity tests on the
  hypersphere*, arXiv:1804.00286v1, §§2.1, 2.2, 2.5, 3.1, https://arxiv.org/pdf/1804.00286v1.
- [BDGS] A. Banerjee, I. S. Dhillon, J. Ghosh and S. Sra, *Clustering on the unit hypersphere
  using von Mises–Fisher distributions*, J. Mach. Learn. Res. 6 (2005), 1345–1382, §2.1, §2.2 and
  Appendix A.1, https://www.jmlr.org/papers/volume6/banerjee05a/banerjee05a.pdf.
- [HG] K. Hornik and B. Grün, *movMF: an R package for fitting mixtures of von Mises–Fisher
  distributions*, J. Stat. Softw. 58 (2014), no. 10, §1, https://doi.org/10.18637/jss.v058.i10.
