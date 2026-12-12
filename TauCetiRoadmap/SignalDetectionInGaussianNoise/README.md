# Roadmap: signal detection in Gaussian noise

**Summary.** This roadmap proves the classical theorems on detecting a signal in Gaussian noise
from finitely many observations, and the facts about ROC curves that measure such detectors. An
observation is a vector in a finite-dimensional Euclidean space. The noise is Gaussian with mean
zero and a positive definite covariance `S`, and the signal is a known vector `s`, or a known
waveform on a pair of orthonormal vectors with an unknown phase. Tests are measurable functions
with values in `[0, 1]`. The false-alarm probability of a test is its mean under noise alone, and
its detection probability is its mean under signal plus noise.

- *Known signal.* The likelihood ratio of `N(s, S)` against `N(0, S)` is
  `exp(⟪S⁻¹s, x⟫ − d²/2)`, where `d = √⟪s, S⁻¹s⟫` is the deflection. For `s ≠ 0`, the test
  that rejects when the matched filter `⟪S⁻¹s, x⟫` exceeds `τ` has false-alarm probability
  `Φ(−τ/d)` and detection probability `Φ(d − τ/d)`. No test with no larger false-alarm
  probability detects with larger probability. At each level `α` in `(0, 1)`, the largest
  detection probability is therefore `Φ(d − Φ⁻¹(1 − α))`. Among linear statistics, the matched
  filter maximizes the deflection.
- *ROC curves.* Take a score with law `μ₀` under noise and `μ₁` under signal, and the threshold
  test of exact size `α` that randomizes at an atom. The area under its ROC curve is
  `P(X₀ < X₁) + P(X₀ = X₁)/2` for independent `X₀ ∼ μ₀` and `X₁ ∼ μ₁`. This holds for every pair
  of probability laws on the line.
- *The Gaussian ROC.* The curve `α ↦ Φ(d − Φ⁻¹(1 − α))` has slope `exp(dz − d²/2)` at `α`,
  where `z = Φ⁻¹(1 − α)`. This slope is the likelihood ratio at the threshold. For `d > 0` the
  curve is strictly concave and lies above the diagonal on `(0, 1)`, and for every real `d` its
  area is `Φ(d/√2)`.
- *Unknown phase.* Let the signal be `a(cos θ u + sin θ v)` in white noise, with `u`, `v`
  orthonormal and `θ` uniform. The likelihood ratio averaged over the phase is
  `exp(−a²/2) I₀(a r)`, where `r` is the envelope of the two quadrature matched filters. The
  ratio maximized over the phase is `exp(|a| r − a²/2)`. For `τ ≥ 0`, the test `r > τ` has
  false-alarm probability `exp(−τ²/2)` and detection probability `Q₁(a, τ)`, Marcum's function.
  No test with no larger false-alarm probability does better.

The roadmap builds on the Neyman–Pearson lemma of MathematicalStatisticsFoundations, on Mathlib's
multivariate Gaussian laws, and on Tau Ceti's Gaussian distribution function, quantile, Bessel
function `I₀` and noncentral chi laws. Layer 1 treats a known signal, Layer 2 the ROC curve of an
arbitrary score, Layer 3 the Gaussian ROC, and Layer 4 the unknown phase. Layer 3 uses Layers 1
and 2, and Layer 4 uses Layer 1.

## Conventions

- `ι` is a finite type and observations lie in `EuclideanSpace ℝ ι`. A matrix
  `S : Matrix ι ι ℝ` acts by `Matrix.toEuclideanLin`, and `S⁻¹` is Mathlib's matrix inverse. The
  hypothesis `S.PosDef` is stated wherever it is used.
- `N(m, S)` is Mathlib's `multivariateGaussian m S`, and `N(m, I)` is
  `multivariateGaussian m 1`.
- `Φ` is `cdf (gaussianReal 0 1)` and `Φ⁻¹` is Tau Ceti's quantile `(gaussianReal 0 1).quantile`.
  Every statement about `Φ⁻¹(u)` takes `u ∈ (0, 1)`.
- A test is a function `ψ` with `IsStatisticalTest ψ` (measurable, with values in `[0, 1]`). The
  definition is copied verbatim from MathematicalStatisticsFoundations 1.3.
- `matchedFilter S s x = ⟪S⁻¹s, x⟫` and `deflection S s = √⟪s, S⁻¹s⟫`. The threshold test at
  `τ` is `x ↦ 1` if `τ < matchedFilter S s x` and `0` otherwise.
- `I₀` is Tau Ceti's `Real.besselI 0`.

## Layer 1: a known signal in coloured Gaussian noise

### 1.1 The likelihood ratio

Prove `rnDeriv_multivariateGaussian_shift`: for positive definite `S` and every `s`,
`N(s, S) ≪ N(0, S)`, and the Radon–Nikodym derivative of `N(s, S)` with respect to `N(0, S)` is,
`N(0, S)`-almost everywhere, `x ↦ exp(⟪S⁻¹s, x⟫ − ⟪s, S⁻¹s⟫/2)` (Nowak, Lecture 8, §3, the
log-likelihood ratio; §1 for `S = σ²I`).

Route. By Tau Ceti's `multivariateGaussian_eq_withDensity`, both laws are Lebesgue measure with
the densities `multivariateGaussianPDFReal s S` and `multivariateGaussianPDFReal 0 S`. These share
the factor `(2π)^(−n/2) (det S)^(−1/2)`, and the second density is positive everywhere
(`multivariateGaussianPDFReal_pos`, `Matrix.PosDef.det_pos`). So `N(s, S)` is `N(0, S)` with the
density equal to the quotient of the two. The quotient is
`exp((⟪x, S⁻¹x⟫ − ⟪x − s, S⁻¹(x − s)⟫)/2)`. Since `S⁻¹` is symmetric (`Matrix.PosDef.inv`), the
exponent is `⟪S⁻¹s, x⟫ − ⟪s, S⁻¹s⟫/2`. Then `Measure.rnDeriv_withDensity` identifies the
derivative.

**Checks.**

- One coordinate, `S = (σ²)` with `σ ≠ 0`, `s = m`: the ratio of `N(m, σ²)` to `N(0, σ²)` at `x`
  is `exp(mx/σ² − m²/(2σ²))`, which is the formula. On the line, Tau Ceti's
  `gaussianReal_tilted_mul` states it as a tilting: `N(0, σ²)` tilted by `x ↦ tx` is `N(σ²t, σ²)`.
- Positive definiteness is needed. Take `S = 0` and `s ≠ 0`. Then `N(s, 0)` is the point mass at
  `s` and `N(0, 0)` is the point mass at `0`, so `N(s, S) ≪ N(0, S)` fails.

*Needs:* Tau Ceti `multivariateGaussian_eq_withDensity`, `multivariateGaussianPDFReal_pos`;
Mathlib `Matrix.PosDef.det_pos`, `Matrix.PosDef.inv`, `Measure.rnDeriv_withDensity`.

### 1.2 The matched filter is most powerful

Prove `matchedFilter_mostPowerful`. Let `S` be positive definite, `s ≠ 0`, `d = deflection S s`,
`τ ∈ ℝ`, and let `φ` be the threshold test at `τ`. Then the following hold.

- The false-alarm probability is `∫ φ dN(0, S) = Φ(−τ/d)`.
- The detection probability is `∫ φ dN(s, S) = Φ(d − τ/d)`.
- Every test `ψ` with `∫ ψ dN(0, S) ≤ ∫ φ dN(0, S)` has `∫ ψ dN(s, S) ≤ ∫ φ dN(s, S)`.

(Nowak, Lecture 8, §3: the statistic `(S₁ − S₀)ᵀΣ⁻¹X`, its laws and `P_FA`; §1.3 for the
closed forms `P_FA = Q(γ/(σ‖S‖))` and `P_D = Q(Q⁻¹(P_FA) − ‖S‖/σ)` with white noise. The
optimality is the Neyman–Pearson lemma, Nowak, Lecture 6, Lemma 1, stated there for
non-randomized tests.)

Prove `isGreatest_power_gaussianROC`: for positive definite `S`, every `s` and `α ∈ (0, 1)`,
`gaussianROC (deflection S s) α = Φ(d − Φ⁻¹(1 − α))` is the greatest detection probability
`∫ ψ dN(s, S)` over tests `ψ` with `∫ ψ dN(0, S) ≤ α`.

Route. Write `T = matchedFilter S s` and `q = S⁻¹s`, so that `⟪q, S q⟫ = ⟪s, S⁻¹s⟫ = d²` and
`d > 0` for `s ≠ 0` (`Matrix.PosDef.inv`).

1. Closed forms. By Tau Ceti's `map_inner_multivariateGaussian`, `T` has law `N(0, d²)` under
   `N(0, S)` and law `N(d², d²)` under `N(s, S)`. Then `measureReal_Ioi_gaussianReal_eq_cdf`
   gives `P(T > τ) = Φ((0 − τ)/d)` and `Φ((d² − τ)/d) = Φ(d − τ/d)`.
2. Optimality. Let `ℓ` be the real version of the likelihood ratio of 1.1 and
   `κ = exp(τ − d²/2) > 0`. Then `ℓ(x) > κ` exactly when `T(x) > τ`, so `φ = 1` where `ℓ > κ` and
   `φ = 0` where `ℓ < κ`. Apply MathematicalStatisticsFoundations 6.2,
   `integral_le_of_generalized_neyman_pearson`, with `μ = N(0, S)`, `f₀ = ℓ`, one constraint
   `f 0 = 1` and `k 0 = κ`. Both functions are integrable (`Measure.integrable_toReal_rnDeriv`),
   and the constraint `κ ∫ ψ ≤ κ ∫ φ` is the size hypothesis. The lemma gives
   `∫ ψ ℓ dN(0, S) ≤ ∫ φ ℓ dN(0, S)`. Since `N(s, S) ≪ N(0, S)` (1.1), `integral_rnDeriv_smul`
   turns both sides into integrals against `N(s, S)`.
3. Level form. If `s = 0`, the two laws coincide and `d = 0`. Every test of level `α` then has
   detection probability at most `α`, and the constant test `α` attains it. Also
   `Φ(−Φ⁻¹(1 − α)) = 1 − (1 − α) = α` by `cdf_gaussianReal_zero_one_neg` and `cdf_quantile` (`Φ` is
   continuous, being differentiable by `hasDerivAt_cdf_gaussianReal`). If
   `s ≠ 0`, take `τ = d Φ⁻¹(1 − α)`. By step 1 its false-alarm probability is
   `Φ(−Φ⁻¹(1 − α)) = α` and its detection probability is `gaussianROC d α`. Step 2 bounds every
   test of level `α` by it.

**Checks.**

- `s ≠ 0` is needed in the first theorem. For `s = 0` and `τ = 1`, the test is `0` everywhere,
  so its false-alarm probability is `0`. The formula reads `Φ(−1/0) = Φ(0) = 1/2`, with Lean's
  `1/0 = 0`.
- Two coordinates with `S = [[1, ρ], [ρ, 1]]`, `−1 < ρ < 1`, and `s = (1, 1)`. Here
  `S⁻¹s = (1, 1)/(1 + ρ)`, so the matched filter is `(x₁ + x₂)/(1 + ρ)` and `d² = 2/(1 + ρ)`
  (compare Nowak, Lecture 8, Example 4). A positive correlation of the noise along `s` lowers the
  deflection.
- `d = 0`: `gaussianROC 0 α = α`, the diagonal.
- `S = σ²I` with `σ > 0`: the matched filter is `⟪s, x⟫/σ²`, and `d = ‖s‖/σ`.

*Needs:* 1.1; MathematicalStatisticsFoundations 6.2 (`integral_le_of_generalized_neyman_pearson`);
Tau Ceti `map_inner_multivariateGaussian`, `measureReal_Ioi_gaussianReal_eq_cdf`,
`cdf_gaussianReal_zero_one_neg`, `Measure.cdf_quantile`, `hasDerivAt_cdf_gaussianReal`; Mathlib
`Matrix.PosDef.inv`, `Measure.integrable_toReal_rnDeriv`, `integral_rnDeriv_smul`.

### 1.3 The matched filter maximizes the deflection

Prove `sq_inner_le_deflection_sq_mul`: for positive definite `S` and all `s`, `q`,
`⟪q, s⟫² ≤ ⟪s, S⁻¹s⟫ ⟪q, S q⟫`. If `s ≠ 0`, equality holds exactly when `q = c S⁻¹s` for some
real `c`. The linear statistic `⟪q, x⟫` has mean shift `⟪q, s⟫` between the two hypotheses and
noise variance `⟪q, S q⟫` (`map_inner_multivariateGaussian`). So the inequality says that its
squared mean shift is at most `d²` times its noise variance, with equality only for multiples of
the matched filter. (Proved here. Modiano, Lectures 8 and 9, derives the white-noise
continuous-time form with the Cauchy–Schwarz inequality and its equality case.)

Route. `B(a, b) = ⟪a, S b⟫` is a symmetric bilinear form (`Matrix.PosDef.isHermitian`) with
`B(a, a) > 0` for `a ≠ 0`. Put `b = S⁻¹s`, so that `S b = s` (`Matrix.mul_nonsing_inv`). Then
`B(q, b) = ⟪q, s⟫` and `B(b, b) = ⟪s, S⁻¹s⟫`. For every real `t`,
`0 ≤ B(q − t b, q − t b) = B(q, q) − 2t B(q, b) + t² B(b, b)`.

- If `b = 0`, then `s = 0` and both sides vanish.
- If `b ≠ 0`, take `t = B(q, b)/B(b, b)`. This gives `B(q, b)² ≤ B(q, q) B(b, b)`, which is the
  inequality. Mathlib states this inequality for positive definite matrices as
  `Matrix.PosDef.star_dotProduct_mulVec_mul_le` (with `A = S`, `x = q`, `y = S⁻¹s`), so only the
  equality case needs the argument with `t`.
- Equality forces `B(q − t b, q − t b) = 0`, so `q = t b`. Conversely, `q = c b` gives
  `B(q, b)² = c² B(b, b)² = B(q, q) B(b, b)`.

**Checks.**

- `S = diag(1, 9)` and `s = (1, 1)`, so `S⁻¹s = (1, 1/9)` and `⟪s, S⁻¹s⟫ = 10/9`. For
  `q = (9, 1) = 9 S⁻¹s`: `⟪q, s⟫² = 100` and `⟪q, S q⟫ = 81 + 9 = 90`, with equality
  `100 = (10/9)·90`. For `q = (1, 0)`: `1 < 10/9`.
- `s ≠ 0` is needed for the equality case. For `s = 0` both sides vanish for every `q`, but the
  only multiple of `S⁻¹s = 0` is `0`.

*Needs:* Mathlib `Matrix.PosDef.inv`, `Matrix.PosDef.isHermitian`, `Matrix.PosDef.det_pos`,
`Matrix.PosDef.star_dotProduct_mulVec_mul_le`, `Matrix.mul_nonsing_inv`.

### Examples

- White noise `S = σ²I` with `σ > 0`. Then `d = ‖s‖/σ`. At false-alarm probability `α`, the
  detection probability is `Φ(‖s‖/σ − Φ⁻¹(1 − α))`, Nowak's `P_D = Q(Q⁻¹(P_FA) − ‖s‖/σ)`.
- At `α = 1/2` the threshold is `τ = 0` and the detection probability is `Φ(d)`.

### Dependencies

Mathlib's multivariate Gaussian laws and positive definite matrices; Tau Ceti's Gaussian
densities, projections, distribution function and quantile;
MathematicalStatisticsFoundations 6.2.

## Layer 2: the ROC curve of a score and its area

A score is a real statistic. Its law is `μ₀` under noise and `μ₁` under signal, both probability
measures on `ℝ`. For `α ∈ (0, 1)`, the threshold is `t = rocThreshold μ₀ α = μ₀.quantile (1 − α)`.
The randomization `γ = rocRandomization μ₀ α` is `(α − μ₀(t, ∞))/μ₀{t}` if `μ₀{t} > 0` and `0`
otherwise. The test rejects above `t`, rejects with probability `γ` at `t`, and accepts below `t`.
Its detection probability is `rocCurve μ₀ μ₁ α = μ₁(t, ∞) + γ μ₁{t}`.

### 2.1 The area under the ROC curve is the Mann–Whitney probability

Prove `integral_rocCurve`: for probability measures `μ₀`, `μ₁` on `ℝ`,
`∫₀¹ rocCurve μ₀ μ₁ α dα = (μ₀ ⊗ μ₁){p | p.1 < p.2} + (μ₀ ⊗ μ₁){p | p.1 = p.2}/2`. In words, the
area is `P(X₀ < X₁) + P(X₀ = X₁)/2` for independent `X₀ ∼ μ₀` and `X₁ ∼ μ₁`. (Fawcett, §7,
p. 868: the AUC is the probability that a random positive is ranked above a random negative,
equivalent to the Wilcoxon statistic; §5, p. 867 and Fig. 6: tied scores give the segment between
the optimistic and pessimistic curves. Fawcett states this for finite samples. The statement for
arbitrary laws, with the tie term, is proved here.)

Route. First, for `α ∈ (0, 1)` the test has exact size: `γ ∈ [0, 1]` and
`μ₀(t, ∞) + γ μ₀{t} = α`. This is the threshold test of MathematicalStatisticsFoundations 6.1,
with its randomization written out, and the short proof is kept here. Let `u = 1 − α`. By
`Measure.le_cdf_quantile`, `F(t) ≥ u`, so `μ₀(t, ∞) ≤ α`. By `Measure.measureReal_Iio_quantile_le`,
`μ₀(−∞, t) ≤ u`, so `μ₀[t, ∞) ≥ α`. If `μ₀{t} > 0`, these give `0 ≤ α − μ₀(t, ∞) ≤ μ₀{t}`, so
`γ ∈ [0, 1]`, and the size identity is the definition of `γ`. If `μ₀{t} = 0`,
`Measure.cdf_quantile'` gives `F(t) = u`, so `μ₀(t, ∞) = α` and `γ = 0`.

Next, write `φ_α(y)` for the test at the score `y`, so that
`rocCurve μ₀ μ₁ α = ∫ φ_α dμ₁`. The map `(α, y) ↦ φ_α(y)` is measurable: the quantile is measurable
(`Measure.measurable_quantile`), `x ↦ μ₀(x, ∞)` is antitone, and `x ↦ μ₀{x} = F(x) − F(x−)` is a
difference of monotone functions, so `t` and `γ` are measurable in `α`. It
is bounded, so by Fubini `∫₀¹ rocCurve dα = ∫ (∫₀¹ φ_α(y) dα) dμ₁(y)`. Fix `y`, and write
`F(y−) = μ₀(−∞, y)` and `F(y) = μ₀(−∞, y]`. The threshold `t(α)` is nonincreasing in `α`.

1. By `Measure.lt_quantile_iff`, `t(α) > y` holds exactly when `F(y) < 1 − α`, that is, for
   `α < 1 − F(y)`. There `φ_α(y) = 0`.
2. `t(α) < y` holds exactly when some `x < y` has `1 − α ≤ F(x)`. This holds for
   `1 − α < F(y−)` and fails for `1 − α > F(y−)`, so up to one point it is `α > 1 − F(y−)`.
   There `φ_α(y) = 1`, on a set of length `F(y−) = μ₀(−∞, y)`.
3. The remaining `α` form an interval `J` of length `F(y) − F(y−) = μ₀{y}`, up to null sets, and
   there `t(α) = y`. If `μ₀{y} = 0`, `J` is null. Otherwise `J = [1 − F(y), 1 − F(y−))` and
   `φ_α(y) = γ(α) = (α − μ₀(y, ∞))/μ₀{y} = (α − (1 − F(y)))/μ₀{y}`. This rises linearly from `0`
   to `1` across `J`, so its integral over `J` is `μ₀{y}/2`.

So `∫₀¹ φ_α(y) dα = μ₀(−∞, y) + μ₀{y}/2`. Integrating in `y` against `μ₁` gives
`(μ₀ ⊗ μ₁){p.1 < p.2} + (μ₀ ⊗ μ₁){p.1 = p.2}/2`, by `Measure.prod_apply_symm` applied to the
measurable sets `{p.1 < p.2}` and `{p.1 = p.2}`.

**Checks.**

- `μ₀ = μ₁ = δ₀`: `t = 0`, `γ = α` and `rocCurve = α`, so the area is `1/2`. The right side is
  `0 + 1/2`. Without the randomization the curve would be `0` and the area `0 = P(X₀ < X₁)`, so
  the tie term belongs to the randomized curve.
- `μ₀ = δ₀`, `μ₁ = δ₁`: `rocCurve = 1` and the area is `1 = P(0 < 1)`.
- `μ₀ = μ₁ = (δ₀ + δ₁)/2`: the area is `1/2`, and `P(X₀ < X₁) + P(X₀ = X₁)/2 = 1/4 + 1/4`.
- Exact size: for `μ₀ = (δ₀ + δ₁)/2` and `α = 1/4`, `F(0) = 1/2 < 3/4 ≤ F(1)`, so `t = 1`,
  `γ = (1/4)/(1/2) = 1/2`, and the size is `0 + 1/2 · 1/2 = 1/4`.

*Needs:* MathematicalStatisticsFoundations 6.1 (the construction, proved inline); Tau Ceti
`Measure.quantile`, `Measure.le_cdf_quantile`, `Measure.measureReal_Iio_quantile_le`,
`Measure.cdf_quantile'`, `Measure.lt_quantile_iff`, `Measure.measurable_quantile`; Mathlib
`integral_prod`, `Measure.prod_apply_symm`.

### Examples

- For a continuous `μ₀`, `γ = 0`, the curve is `α ↦ μ₁(μ₀.quantile (1 − α), ∞)`, and the area is
  `P(X₀ < X₁)`.
- For finitely supported laws the curve is piecewise linear, and the area is the trapezoidal sum
  over the atoms of `μ₀`.

### Dependencies

MathematicalStatisticsFoundations 6.1; Tau Ceti's quantile; Mathlib's product measures and
Fubini's theorem.

## Layer 3: the shape and the area of the Gaussian ROC

`gaussianROC d α = Φ(d − Φ⁻¹(1 − α))` (1.2) is the greatest detection probability at level `α` for
deflection `d`.

### 3.1 The slope is the likelihood ratio, and the curve is concave

Prove `hasDerivAt_gaussianROC`: for every real `d` and `α ∈ (0, 1)`, `gaussianROC d` has
derivative `exp(dz − d²/2)` at `α`, where `z = Φ⁻¹(1 − α)`. This is the likelihood ratio
`exp(dz − d²/2)` of `N(d, 1)` against `N(0, 1)` at the threshold `z`, and the value of 1.1 at the
threshold of the matched filter. Prove `strictConcaveOn_gaussianROC`: for `d > 0`,
`gaussianROC d` is strictly concave on `(0, 1)` and `α < gaussianROC d α` there. (Medlock and
Oppenheim, §3, Eq. (7): the slope of the ROC of a threshold test at threshold `γ` is
`f₁(γ)/f₀(γ)`; §1 states that a continuous ROC of likelihood-ratio tests is strictly concave. The
Gaussian case is proved here.)

Route.

1. By `quantile_gaussianReal_zero_one`, `z(α) = √2 erfInv(2(1 − α) − 1)` on the open set `(0, 1)`.
   By `Real.hasDerivAt_erfInv`, the chain rule and `HasDerivAt.congr_of_eventuallyEq`,
   `z'(α) = −2 · √2 · (√π/2) exp(erfInv(1 − 2α)²) = −√(2π) exp(z²/2)`, which is `−1/φ(z)` with
   `φ(z) = exp(−z²/2)/√(2π)`.
2. By `hasDerivAt_cdf_gaussianReal`, `Φ' = φ`. So
   `(gaussianROC d)'(α) = φ(d − z)/φ(z) = exp(−(d − z)²/2 + z²/2) = exp(dz − d²/2)`.
3. `z` is strictly decreasing on `(0, 1)` (`Φ` is strictly increasing). For `d > 0` the
   derivative `exp(dz(α) − d²/2)` is therefore strictly decreasing on `(0, 1)`, and
   `StrictAntiOn.strictConcaveOn_of_deriv` gives strict concavity.
4. `Φ` is strictly increasing, so `gaussianROC d α = Φ(d − z) > Φ(−z) = 1 − Φ(z) = α`
   (`cdf_gaussianReal_zero_one_neg`, and `Measure.cdf_quantile` with `Φ` continuous).

**Checks.**

- `d = 0`: `gaussianROC 0 α = α` with slope `1 = exp(0)`. The curve is not strictly concave, so
  `d > 0` is needed for the second theorem.
- `α = 1/2`: `z = 0`, and the slope is `exp(−d²/2)`, below `1` for `d ≠ 0`.
- `d < 0`: the slope `exp(dz − d²/2)` is strictly increasing in `α`, and the curve is strictly
  convex and below the diagonal.

*Needs:* 1.2 (`gaussianROC`); Tau Ceti `quantile_gaussianReal_zero_one`, `Real.hasDerivAt_erfInv`,
`hasDerivAt_cdf_gaussianReal`, `cdf_gaussianReal_zero_one_neg`, `Measure.cdf_quantile`; Mathlib
`HasDerivAt.congr_of_eventuallyEq`, `StrictAntiOn.strictConcaveOn_of_deriv`.

### 3.2 The area under the Gaussian ROC

Prove `integral_gaussianROC`: for every real `d`, `∫₀¹ gaussianROC d α dα = Φ(d/√2)`. (Proved
here.)

Route. Apply 2.1 with `μ₀ = N(0, 1)` and `μ₁ = N(d, 1)`. `μ₀` has no atoms, so `γ = 0` and, for
`α ∈ (0, 1)`, `rocCurve μ₀ μ₁ α = N(d, 1)(t, ∞) = Φ(d − t)` with `t = Φ⁻¹(1 − α)`
(`measureReal_Ioi_gaussianReal_eq_cdf`). This is `gaussianROC d α`. The two integrands agree off
`{0, 1}`, so the integrals agree. On the right, the diagonal is `μ₀ ⊗ μ₁`-null, because
`μ₀ ⊗ μ₁` of it is `∫ μ₀{y} dμ₁(y) = 0`. Also `P(X₀ < X₁) = P(X₁ − X₀ > 0)` with
`X₁ − X₀ ∼ N(d, 2)`, by `gaussianReal_conv_gaussianReal` and `gaussianReal_map_neg`. So the right
side is `Φ((d − 0)/√2)`.

**Checks.**

- `d = 0`: area `1/2 = Φ(0)`.
- The areas for `d` and `−d` add to `1`, as `Φ(−d/√2) = 1 − Φ(d/√2)`.

*Needs:* 2.1; Tau Ceti `measureReal_Ioi_gaussianReal_eq_cdf`; Mathlib
`gaussianReal_conv_gaussianReal`, `gaussianReal_map_neg`, `Measure.prod_apply`.

### Examples

- `d = 1`: the area is `Φ(1/√2) ≈ 0.760`. For `d = 3` it is `Φ(3/√2) ≈ 0.983`.
- At level `α = 0.01`, `Φ⁻¹(0.99) ≈ 2.326`, so detection probability `1/2` needs `d ≈ 2.326`.

### Dependencies

Layers 1 and 2; Tau Ceti's error function, Gaussian distribution function and quantile.

## Layer 4: a signal of unknown phase

Let `u`, `v` be orthonormal (`Orthonormal ℝ ![u, v]`), and `a` real. Write
`sig θ = quadratureSignal u v a θ = a(cos θ u + sin θ v)` and
`envelope u v x = r(x) = √(⟪u, x⟫² + ⟪v, x⟫²)`. Let `randomPhaseLaw u v a` be the mixture of
`N(a(cos θ u + sin θ v), I)` over `θ` uniform on `(−π, π]` (Tau Ceti's `uniformMeasure (−π) π`,
mixed by `Measure.bind`). Marcum's function is
`marcumQ a b = ∫_{(b, ∞)} x exp(−(x² + a²)/2) I₀(ax) dx`.

### 4.1 The likelihood ratio averaged over the phase

Prove `rnDeriv_randomPhaseLaw`: `randomPhaseLaw u v a ≪ N(0, I)`, and its Radon–Nikodym
derivative with respect to `N(0, I)` is, `N(0, I)`-almost everywhere,
`x ↦ exp(−a²/2) I₀(a r(x))` (Schniter, slide "Likelihood ratio", where the likelihood ratio is
`exp(−nā²/(4σ²)) I₀(r/σ²)` for noise variance `σ²`).

Route. Write `y_c = ⟪u, x⟫`, `y_s = ⟪v, x⟫` and `(y_c, y_s) = r(cos ψ, sin ψ)`. By
orthonormality, `‖quadratureSignal u v a θ‖ = |a|`. By 1.1 with `S = 1` (`Matrix.PosDef.one`),
`N(sig θ, I)` has density `g(θ, x) = exp(⟪sig θ, x⟫ − a²/2)` with respect to `N(0, I)`, and
`⟪sig θ, x⟫ = a(y_c cos θ + y_s sin θ) = a r cos(θ − ψ)`. The kernel `θ ↦ N(sig θ, I)` is
measurable: `g` is continuous, so `θ ↦ N(sig θ, I)(A) = ∫⁻_A g(θ, x) dN(0, I)` is measurable for
each measurable `A` (`Measurable.lintegral_prod_right'`), and
`Measure.measurable_of_measurable_coe` applies. So `Measure.bind_apply` and
`lintegral_lintegral_swap` show that the mixture is `N(0, I)` with the density
`x ↦ (2π)⁻¹ ∫_{−π}^{π} exp(a r cos(θ − ψ) − a²/2) dθ`. The integrand has period `2π` in `θ`, so
the shift by `ψ` does not change the integral (`intervalIntegral.integral_comp_add_right` and
`Function.Periodic.intervalIntegral_add_eq`). Then `Real.integral_exp_mul_cos_mul_cos` with
`n = 0` gives `2π I₀(a r)`. Conclude with `Measure.rnDeriv_withDensity`.

**Checks.**

- `a = 0`: the mixture is `N(0, I)` and the ratio is `I₀(0) = 1` (`Real.besselI_zero`).
- `I₀` is even (`Real.hasSum_besselI_natCast`: only even powers occur), so the ratio for `−a` is
  the same. Indeed `θ ↦ θ + π` carries the signal for `a` to that for `−a`.

*Needs:* 1.1; Tau Ceti `uniformMeasure`, `Real.besselI`, `Real.integral_exp_mul_cos_mul_cos`,
`Real.besselI_zero`, `Real.hasSum_besselI_natCast`; Mathlib `Matrix.PosDef.one`,
`Measurable.lintegral_prod_right'`, `Measure.measurable_of_measurable_coe`, `Measure.bind_apply`,
`lintegral_lintegral_swap`, `intervalIntegral.integral_comp_add_right`,
`Function.Periodic.intervalIntegral_add_eq`, `Measure.rnDeriv_withDensity`.

### 4.2 The likelihood ratio maximized over the phase

Prove `isGreatest_phase_likelihoodRatio`: for every `x`, the set of values
`exp(⟪sig θ, x⟫ − ‖sig θ‖²/2)`, `θ ∈ ℝ`, has greatest element `exp(|a| r(x) − a²/2)`. Each value
is the likelihood ratio of 1.1 for the phase `θ`. So the generalized likelihood ratio is an
increasing function of the envelope, and the quadrature sum of the two matched filters is its
statistic. (Proved here. Allen et al., §IV, Eqs. (4.1)–(4.2), search over the unknown phase by the
modulus of the complex matched-filter output, the quadrature sum of two orthogonal-phase filters.)

Route. `‖sig θ‖² = a²` by orthonormality. By the Cauchy–Schwarz inequality in `ℝ²`,
`a(y_c cos θ + y_s sin θ) ≤ |a| √(y_c² + y_s²) = |a| r`. If `r = 0` every `θ` attains it.
Otherwise take `θ` with `(cos θ, sin θ) = sign(a)(y_c, y_s)/r` (the argument `Complex.arg` of
`y_c + i y_s`, with `Complex.norm_mul_exp_arg_mul_I`, shifted by `π` when `a < 0`). `exp` is
increasing.

**Checks.**

- `⟪u, x⟫ = 3`, `⟪v, x⟫ = 4`, `a = −2`: `r = 5`, the maximum is `exp(10 − 2)`, and it is attained
  at `(cos θ, sin θ) = (−3/5, −4/5)`.

*Needs:* Mathlib `Complex.arg`, `Complex.norm_mul_exp_arg_mul_I`.

### 4.3 The envelope test is most powerful

Prove `envelopeTest_mostPowerful`: for `τ ≥ 0`, let `φ` be the test `1` if `τ < r(x)` and `0`
otherwise. Then the following hold.

- The false-alarm probability is `∫ φ dN(0, I) = exp(−τ²/2)`.
- The detection probability is `∫ φ d(randomPhaseLaw u v a) = marcumQ a τ`.
- Every test `ψ` with `∫ ψ dN(0, I) ≤ ∫ φ dN(0, I)` has
  `∫ ψ d(randomPhaseLaw u v a) ≤ ∫ φ d(randomPhaseLaw u v a)`.

(Schniter, slides "Envelope Detector", "Probability of False Alarm" and "Probability of
Detection": the likelihood ratio test compares `y_c² + y_s²` with a threshold and needs no
randomization; `α = exp(−τ₀²/2)` and `P_D = Q(b, τ₀)`, Marcum's function, with `b² = nā²/(2σ²)`.
With unit noise and orthonormal `u`, `v`, `b = |a|` and `τ₀ = τ`.)

Route.

1. Laws. Let `L` be the `2 × ι` matrix with rows `u` and `v`. Then `L Lᵀ = 1` by orthonormality,
   and `map_affine_multivariateGaussian` gives that `(y_c, y_s)` has law `N(L m, I₂)` under
   `N(m, I)`. Under `N(sig θ, I)`, `‖L sig θ‖ = |a|`. So `r` has the noncentral chi law
   `noncentralChiMeasure 2 |a| 1` for every `θ` (`map_norm_multivariateGaussian_noncentral`),
   hence also under the mixture (`Measure.bind_apply`, with the kernel measurable as in 4.1).
   Under `N(0, I)` it has `noncentralChiMeasure 2 0 1`.
2. Tails. By `noncentralChiMeasure_eq_withDensity` and `noncentralChiPDFReal_two_eq_besselI`,
   this law has density `x exp(−(x² + a²)/2) I₀(|a|x)` on `x > 0`. Since `I₀` is even and
   `τ ≥ 0`, `P(r > τ) = marcumQ a τ`. For `a = 0`, `I₀(0) = 1` and
   `∫_τ^∞ x exp(−x²/2) dx = exp(−τ²/2)`.
3. Optimality. If `a = 0` the two laws coincide (4.1), and the claim is the size hypothesis. If
   `a ≠ 0`, the ratio `ℓ = exp(−a²/2) I₀(a r)` of 4.1 is a strictly increasing function of
   `r ≥ 0`. Indeed `I₀' = I₁` on `x ≠ 0` (`Real.hasDerivAt_besselI` with `ν = 0`), `I₁ > 0` on
   `(0, ∞)` (`Real.besselI_pos`), `I₀` is continuous (`Real.continuous_besselI_natCast`), and
   `I₀` is even. With `κ = exp(−a²/2) I₀(|a|τ)`, `φ = 1` where `ℓ > κ` and `φ = 0` where
   `ℓ < κ`. Conclude as in step 2 of 1.2, with
   MathematicalStatisticsFoundations 6.2 (`integral_le_of_generalized_neyman_pearson`) and 4.1.

**Checks.**

- `τ ≥ 0` is needed. For `τ = −1` the test is `1` everywhere, so its false-alarm probability is
  `1`, while `exp(−1/2) < 1`.
- `τ = 0`: the false-alarm probability is `1`, and `marcumQ a 0 = 1` because the Rice density
  integrates to `1`.
- `a = 0`: `marcumQ 0 τ = exp(−τ²/2)`, so detection and false alarm coincide.
- Schniter's level form: for `α ∈ (0, 1]`, the threshold `τ = √(2 log(1/α))` has false-alarm
  probability `α` and detection probability `marcumQ a √(2 log(1/α))`.

*Needs:* 4.1; MathematicalStatisticsFoundations 6.2 (`integral_le_of_generalized_neyman_pearson`);
Tau Ceti `map_affine_multivariateGaussian`, `map_norm_multivariateGaussian_noncentral`,
`noncentralChiMeasure_eq_withDensity`, `noncentralChiPDFReal_two_eq_besselI`,
`Real.hasDerivAt_besselI`, `Real.besselI_pos`, `Real.besselI_zero`,
`Real.continuous_besselI_natCast`; Mathlib `Measure.bind_apply`.

### Examples

- At false-alarm probability `0.01`, `τ = √(2 log 100) ≈ 3.035`, and detection probability `1/2`
  needs `|a| ≈ 2.862`. The coherent detector of 1.2 at the same level needs `d ≈ 2.326`.

### Dependencies

Layer 1; Tau Ceti's Bessel function `I₀`, uniform law, affine images of Gaussian vectors and
noncentral chi laws; MathematicalStatisticsFoundations 6.2.

## Scope and ownership

This roadmap owns the matched-filter detection theorems for finite-dimensional Gaussian vectors
(1.1–1.3), the randomized ROC curve of a score with its area (2.1), the slope, concavity and
area of the Gaussian ROC (3.1–3.2), and the unknown-phase detection theorems with Marcum's
function (4.1–4.3). It defines `matchedFilter`, `deflection`, `gaussianROC`, `rocThreshold`,
`rocRandomization`, `rocCurve`, `quadratureSignal`, `envelope`, `randomPhaseLaw` and `marcumQ`.
`IsStatisticalTest` is MathematicalStatisticsFoundations 1.3's definition, copied.

- MathematicalStatisticsFoundations, Layer 6, states the Neyman–Pearson lemma for general laws;
  1.2 and 4.3 use its generalized form (6.2). The Gaussian specializations, closed forms and
  ROC facts here are not stated there.
- RandomizedSmoothing, 1.2, states the Gaussian shift inequality for `[0, 1]`-valued functions and
  standard Gaussian noise on a Euclidean space (Cohen–Rosenfeld–Kolter). With `δ = s`, its upper
  form is the white-noise case `S = I` of the bound in 1.2 here. 1.2 adds coloured noise, the
  matched-filter statistic and the exact false-alarm and detection probabilities.
- StandardDistributions, Layer 10.5, owns the noncentral chi and noncentral chi-squared laws,
  including the Rice density; 4.3 cites their Tau Ceti statements. Marcum's function is defined
  here as the tail integral of that density, and no named tail function exists there.
- DiscriminantAnalysisAndLogisticRegression, 1.3, writes the posterior of two Gaussian classes
  with a common covariance as the sigmoid of `⟪S⁻¹(μ₁ − μ₀), x⟫ + w₀`; 1.1 here is the
  Radon–Nikodym derivative itself. Its 2.1 (Fisher's discriminant) states the bound and equality
  case of 1.3 in quotient form for the within-class scatter matrix of a labelled sample and the
  difference of its class means; 1.3 is stated for every positive definite `S` and every `s`.
- Tau Ceti's `gaussianReal_tilted_mul` is the one-coordinate case of 1.1, as a tilting.
- MathematicalStatisticsNonparametric, 3.3, owns the Mann–Whitney count for samples, and
  MathematicalStatisticsAsymptotic, 8.3, the Wilcoxon–Mann–Whitney test. 2.1 is the population
  identity between the area under the ROC curve and the Mann–Whitney probability. No inference
  for the area is treated.
- HypothesisTestingExponents treats error exponents (Stein, Chernoff) for i.i.d. samples, and
  GaussianChannelsAndWaterFilling lists the matched filter among its exclusions.
  PowerSpectraAndWienerKhinchin treats continuous-time filters.
  Matched filtering of continuous-time signals is not treated here.
- Not treated: ROC convex hulls and iso-performance lines, concavity of the optimal ROC for
  general pairs of laws, the correspondence and dominance between ROC and precision–recall curves
  (Davis–Goadrich), overlap metrics on sets (Jaccard and Dice coefficients), detection over unknown
  arrival times, unknown amplitudes, and non-Gaussian noise.

**Prior formalization.** The collection facebookresearch/atlas-lean (commit f99a5a5dc) has
related Lean files, with no `sorry` in the declarations named below.

- `MathlibExt/LinearAlgebra/Matrix/MatchedSNRQuotient.lean`:
  `sq_dotProduct_le_inv_quadForm_mul_quadForm` proves the inequality of 1.3 in product form on
  `ι → ℝ`, and `matchedSNR_le_dotProduct_inv_mulVec` and `matchedSNR_eq_dotProduct_inv_mulVec_iff`
  the bound and its equality case in quotient form for nonzero weights.
- `MathlibExt/Probability/Distributions/GaussianShift.lean`: `stdGaussian_shift_upper` proves the
  white-noise, identity-covariance case of the bound in 1.2 for sets.
- `PhyslibExt/Instrumentation/GaussianMatchedDecision.lean`:
  `matchedFilterRule_minimizes_binaryCostAvgRisk` proves that the Bayes rule for two Gaussian
  means with a common covariance is a matched-filter threshold rule (a Bayes-risk statement, not
  the Neyman–Pearson one).
- `MathlibExt/Probability/Statistics/MannWhitneyAUC.lean`: `empiricalAUC_eq_mannWhitneyU` proves
  that the trapezoidal area under the empirical ROC curve of two samples is the Mann–Whitney
  statistic with ties counted one half, the sample analogue of 2.1.

No Lean development of the unknown-phase theorems (Layer 4), of Marcum's function, or of the
Gaussian ROC's slope, concavity or area (Layer 3) was found in Mathlib, Tau Ceti, atlas-lean,
lean-pool, math-proof/lemma, Math-Formalization, formal-conjectures, cslib-frontier, cslib or
physlib.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.multivariateGaussian`
  (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`): the Gaussian law with mean `m`
  and covariance `S` on `EuclideanSpace ℝ ι`, the point mass at `m` when `S` is not positive
  semidefinite.
- `ProbabilityTheory.gaussianReal_conv_gaussianReal`, `ProbabilityTheory.gaussianReal_map_neg`
  (`Mathlib/Probability/Distributions/Gaussian/Real.lean`): the convolution of two real Gaussian
  laws, and the image under negation.
- `Matrix.PosDef.inv`, `Matrix.PosDef.det_pos`, `Matrix.PosDef.isHermitian`, `Matrix.PosDef.one`
  and `Matrix.PosDef.star_dotProduct_mulVec_mul_le` (for positive definite `A`,
  `(x ⬝ᵥ A *ᵥ y)² ≤ (x ⬝ᵥ A *ᵥ x)(y ⬝ᵥ A *ᵥ y)` over the reals)
  (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`); `Matrix.mul_nonsing_inv`
  (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`): `A A⁻¹ = 1` when `det A` is a unit.
- `MeasureTheory.Measure.rnDeriv_withDensity`
  (`Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean`): for σ-finite `ν` and measurable
  `f`, `(ν.withDensity f).rnDeriv ν = f` `ν`-a.e.; `MeasureTheory.integral_rnDeriv_smul`
  (`Mathlib/MeasureTheory/Measure/Decomposition/RadonNikodym.lean`): for `μ ≪ ν`,
  `∫ (dμ/dν) • f dν = ∫ f dμ`; `MeasureTheory.Measure.integrable_toReal_rnDeriv`
  (`Mathlib/MeasureTheory/Measure/Decomposition/IntegralRNDeriv.lean`).
- `MeasureTheory.Measure.bind_apply` (for an a.e.-measurable kernel) and
  `MeasureTheory.Measure.measurable_of_measurable_coe`
  (`Mathlib/MeasureTheory/Measure/GiryMonad.lean`),
  `MeasureTheory.lintegral_lintegral_swap`, `Measurable.lintegral_prod_right'` and
  `MeasureTheory.Measure.prod_apply_symm` (`Mathlib/MeasureTheory/Measure/Prod.lean`),
  `MeasureTheory.integral_prod` (`Mathlib/MeasureTheory/Integral/Prod.lean`).
- `intervalIntegral.integral_comp_add_right`, `Function.Periodic.intervalIntegral_add_eq`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/`): translation and periodic shift of an
  interval integral.
- `HasDerivAt.congr_of_eventuallyEq` (`Mathlib/Analysis/Calculus/Deriv/Basic.lean`).
- `StrictAntiOn.strictConcaveOn_of_deriv` (`Mathlib/Analysis/Convex/Deriv.lean`): a continuous
  function on a convex set whose derivative on the interior is strictly antitone is strictly
  concave.
- `Complex.arg`, `Complex.norm_mul_exp_arg_mul_I`
  (`Mathlib/Analysis/SpecialFunctions/Complex/Arg.lean`): `‖x‖ exp(arg(x) i) = x`.

### From Tau Ceti

- `TauCeti.Probability.multivariateGaussian_eq_withDensity`,
  `TauCeti.Probability.multivariateGaussianPDFReal_pos`
  (`TauCeti/Probability/Distributions/Gaussian/Density.lean`): for positive definite `S`,
  `N(m, S)` has the density `multivariateGaussianPDFReal m S`, positive when `det S > 0`.
- `TauCeti.Probability.map_inner_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/Transforms.lean`): for positive semidefinite `S`,
  `⟪q, x⟫` has law `N(⟪q, m⟫, ⟪q, S q⟫)` under `N(m, S)`.
- `TauCeti.Probability.measureReal_Ioi_gaussianReal_eq_cdf`,
  `TauCeti.Probability.cdf_gaussianReal_zero_one_neg`,
  `TauCeti.Probability.hasDerivAt_cdf_gaussianReal`
  (`TauCeti/Probability/Distributions/Gaussian/Cdf.lean`): `N(m, v)(x, ∞) = Φ((m − x)/√v)` for
  `v ≠ 0`, `Φ(−x) = 1 − Φ(x)`, and the derivative of a Gaussian distribution function.
- `TauCeti.Probability.quantile_gaussianReal_zero_one`
  (`TauCeti/Probability/Distributions/Gaussian/Quantile.lean`): `Φ⁻¹(u) = √2 erfInv(2u − 1)` for
  `u ∈ (0, 1)`.
- `MeasureTheory.Measure.quantile`, `Measure.le_cdf_quantile`,
  `Measure.measureReal_Iio_quantile_le`, `Measure.cdf_quantile'`, `Measure.cdf_quantile`,
  `Measure.lt_quantile_iff`, `Measure.measurable_quantile` (`TauCeti/Probability/Quantile.lean`):
  the quantile `u ↦ sInf {x | u ≤ F(x)}`, `u ≤ F(Q(u))` for `u < 1`, `μ(−∞, Q(u)) ≤ u`,
  `F(Q(u)) = u` without an atom at `Q(u)` or for continuous `F`, `x < Q(u) ↔ F(x) < u` for
  `u ∈ (0, 1)`, and measurability of `Q`.
- `Real.hasDerivAt_erfInv` (`TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean`): the derivative
  `√π/2 · exp(erfInv(y)²)` on `(−1, 1)`.
- `Real.besselI`, `Real.besselI_zero`, `Real.besselI_pos`, `Real.hasDerivAt_besselI`,
  `Real.continuous_besselI_natCast`,
  `Real.hasSum_besselI_natCast`, `Real.integral_exp_mul_cos_mul_cos`
  (`TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`): `I_ν`, `I_ν(0)`, `I_ν > 0` on `(0, ∞)` for
  `ν > −1`, `I_ν' = I_(ν+1) + (ν/x) I_ν` for `x ≠ 0`, the power series of `I_n`, and
  `∫_{−π}^{π} exp(κ cos θ) cos(nθ) dθ = 2π I_n(κ)`, and continuity of `I_n` for natural `n`.
- `TauCeti.Probability.uniformMeasure` (`TauCeti/Probability/Distributions/Uniform/Basic.lean`):
  normalized Lebesgue measure on `(a, b]` for `a < b`.
- `TauCeti.Probability.gaussianReal_tilted_mul` (`TauCeti/Probability/Distributions/Tilted.lean`):
  `N(m, v)` tilted by `x ↦ tx` is `N(m + vt, v)`.
- `TauCeti.Probability.map_affine_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/Affine.lean`): the image of `N(m, S)` under
  `x ↦ L x + c` is `N(L m + c, L S Lᵀ)`, for positive semidefinite `S`.
- `TauCeti.Probability.map_norm_multivariateGaussian_noncentral`
  (`TauCeti/Probability/Distributions/NoncentralChi/Gaussian.lean`): `‖x‖` has law
  `noncentralChiMeasure (card ι) ‖m‖ 1` under `N(m, I)`.
- `TauCeti.Probability.noncentralChiMeasure_eq_withDensity`,
  `TauCeti.Probability.noncentralChiPDFReal_two_eq_besselI`
  (`TauCeti/Probability/Distributions/NoncentralChi/PDF.lean`): the density of the noncentral chi
  law at positive degree and scale, and at degree two the Rice density
  `x/s² exp(−((x/s)² + δ²)/2) I₀(δx/s)` for `x > 0`.

### From TauCetiRoadmap.MathematicalStatisticsFoundations

- 1.3 `IsStatisticalTest` (copied verbatim).
- 6.2 `integral_le_of_generalized_neyman_pearson`: for integrable `f₀`, `f i`, tests `φ`, `ψ`,
  if `φ = 1` where `f₀ > ∑ kᵢ fᵢ` and `φ = 0` where `f₀ < ∑ kᵢ fᵢ` (`μ`-a.e.), and
  `kᵢ ∫ ψ fᵢ dμ ≤ kᵢ ∫ φ fᵢ dμ` for every `i`, then `∫ ψ f₀ dμ ≤ ∫ φ f₀ dμ`.

## References

- R. Nowak, *ECE 830 Statistical Signal Processing*, University of Wisconsin–Madison, Fall 2010,
  Lecture 8, "Signal Detection and Noise Assumption" (scribe F. Ju),
  https://nowak.ece.wisc.edu/ece830/ece830_lecture8.pdf: §1, §1.3, §3, Example 4.
- R. Nowak, *ECE 830*, Fall 2011, Lecture 6, "Neyman–Pearson Detectors",
  https://nowak.ece.wisc.edu/ece830/ece830_fall11_lecture6.pdf: Lemma 1, §1.1.
- E. Modiano, *16.36 Communication Systems Engineering*, MIT, Lectures 8 and 9, "Signal
  Detection: matched filter", https://web.mit.edu/16.36/2006directory/lectures/Lectures89.pdf.
- P. Schniter, *Non-coherent Detection of an AM Signal in Additive White Gaussian Noise*, EE806
  handout, https://phil-schniter.web.app/ee806/handouts/noncoherentAM4.pdf: slides "Likelihood
  ratio", "Envelope Detector", "Probability of False Alarm", "Probability of Detection".
- B. Allen, W. G. Anderson, P. R. Brady, D. A. Brown and J. D. E. Creighton, *FINDCHIRP: an
  algorithm for detection of gravitational waves from inspiraling compact binaries*, Phys. Rev. D
  85 (2012) 122006, arXiv:gr-qc/0509116v2: §IV, Eqs. (4.1)–(4.2).
- T. Fawcett, *An introduction to ROC analysis*, Pattern Recognition Letters 27 (2006) 861–874:
  §5, p. 867, Fig. 6; §7, p. 868.
- C. Medlock and A. Oppenheim, *Optimal ROC curves from score variable threshold tests*,
  arXiv:2012.08391v1: §1, §3, Eq. (7).
