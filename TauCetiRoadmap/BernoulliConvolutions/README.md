# Roadmap: Bernoulli convolutions

**Summary.** For a contraction parameter `λ ∈ (0, 1)`, the **Bernoulli convolution** `ν_λ` is the
distribution of the random power series `X_λ = ∑_{n ≥ 0} ε_n λⁿ` where `ε_n ∈ {−1, +1}` are i.i.d.
fair coin flips — equivalently, the unique self-similar Borel probability measure solving
`ν_λ = ½ (T₋)_* ν_λ + ½ (T₊)_* ν_λ` for the affine contractions `T_±(x) = λ x ± 1`. Despite this
elementary two-map definition, deciding for which `λ ∈ (1/2, 1)` the measure `ν_λ` is absolutely
continuous with respect to Lebesgue measure has driven a century of harmonic analysis, fractal
geometry, probability, and algebraic number theory: Jessen and Wintner (1935) proved that `ν_λ` is
always of pure type; Erdős (1939) proved that `ν_λ` is singular whenever `λ⁻¹ ∈ (1, 2)` is a Pisot
number (such as the golden ratio); Garsia (1962) constructed explicit algebraic parameters with
bounded density; and Solomyak (1995) and Peres–Solomyak (1996) proved that `ν_λ` is absolutely
continuous with an `L²` density for Lebesgue-almost every `λ ∈ (1/2, 1)`. This roadmap builds the
classical theory of Bernoulli convolutions through Solomyak's almost-everywhere absolute-continuity
theorem in Tau Ceti.

The headline theorems are these.

- **IFS invariance, exact moments, characteristic function, and continuity.** For every
  `λ ∈ (0, 1)`, `ν_λ` is the unique Borel probability measure satisfying the self-similar equation
  `ν_λ = ½ (T₋)_* ν_λ + ½ (T₊)_* ν_λ`, is affinely equivalent to the `[0, 1]`-normalized measure
  (`Y_λ = (1 − λ) ∑ b_n λⁿ`, `b_n ∈ {0, 1}`), has exact moments `E[X_λ²] = (1 − λ²)⁻¹` and
  `E[X_λ⁴] = 3 (1 − λ²)⁻² − 2 (1 − λ⁴)⁻¹` (kurtosis `(1 + 5 λ²) / (1 + λ²)`), has infinite-product
  Fourier transform `ν̂_λ(t) = ∏_{n ≥ 0} cos(λⁿ t)`, and is continuous (nonatomic) for all
  `λ ∈ (0, 1)`.
- **Support dichotomy, `λ = 1 / 2`, and Cantor singularity for `0 < λ < 1 / 2`.** The support of
  `ν_λ` is the full interval `[−(1 − λ)⁻¹, (1 − λ)⁻¹]` if and only if `1/2 ≤ λ < 1`. At
  `λ = 1 / 2`, the `[0, 1]`-normalized measure is Lebesgue measure on `[0, 1]`. For
  `0 < λ < 1 / 2`, the support is a self-similar Cantor set of Hausdorff dimension
  `log 2 / log(λ⁻¹) < 1`, hence Lebesgue null, so `ν_λ` is mutually singular with Lebesgue measure.
- **Jessen–Wintner pure-type dichotomy (1935) and root-of-`1/2` smoothness.** By Kolmogorov's 0–1
  law, for every `λ ∈ (0, 1)`, `ν_λ` is either purely absolutely continuous or purely singular with
  respect to Lebesgue measure. For `λ = 2^{-1/k}`, decomposing into `k` residue classes expresses
  `ν_λ` as a `k`-fold convolution of uniform intervals, proving absolute continuity with a
  `C^{k-2}` density for `k ≥ 2`.
- **Erdős's theorem (1939) on Pisot reciprocals.** Whenever `θ = λ⁻¹ ∈ (1, 2)` is a Pisot number,
  `ν̂_λ(π θᵏ)` fails to vanish as `k → ∞` (since `∑ dist(θᵐ, ℤ)² < ∞`), so by the Riemann–Lebesgue
  lemma and Jessen–Wintner pure type, `ν_λ` is purely singular. In particular, `ν_{(√5 − 1)/2}` is
  purely singular despite having full interval support.
- **Garsia's theorem (1962) and Solomyak's theorem (1995).** Whenever `β = λ⁻¹ ∈ (1, 2)` is a
  Garsia number (an algebraic integer of norm `±2` with all conjugates outside the closed unit
  disc), `ν_λ` is absolutely continuous with a bounded density. Combining `(*)`-function
  transversality on `(1/2, 0.649)`, Peres–Solomyak's subseries ("drop every third term")
  transversality on `(2^{-2/3}, 0.71)`, differentiation of measures for `L²` densities, and
  convolution powers `λ ↦ λᵏ`, **for Lebesgue-almost every `λ ∈ (1/2, 1)`, `ν_λ` is absolutely
  continuous with an `L²` density** (Solomyak 1995; Peres–Solomyak 1996). Worked benchmarks at
  `λ = 2 / 3` record exact moments (`E[X²] = 9/5`, `E[X⁴] = 2349/325`, normalized variance `1/20`),
  full support, continuity, and the refinement operator.

This roadmap builds on Mathlib's infinite product probability measures, characteristic functions,
Lebesgue decomposition, differentiation of measures, Hausdorff dimension, and algebraic integers,
and on Tau Ceti's iterated function systems, self-similar measures, Minkowski's integral
inequality, and Pisot number library, consuming FractalGeometry (Cantor sets) and
ClassicalArithmeticCompletion (near-integer powers of Pisot numbers).

Layer 0 defines `ν_λ` and its `[0, 1]` normalization, proves IFS uniqueness, computes exact moments
and the infinite-product Fourier transform, and proves continuity. Layer 1 proves the support
dichotomy, the `λ = 1 / 2` Lebesgue identification, and Cantor singularity for `0 < λ < 1 / 2`.
Layer 2 proves the Jessen–Wintner pure-type dichotomy and `λ = 2^{-1/k}` convolution smoothness.
Layer 3 proves Erdős's singularity theorem for all Pisot reciprocals (including the golden ratio).
Layer 4 proves Garsia's bounded-density theorem, standard and subseries transversality, Solomyak's
a.e. `L²`-density theorem on `(1/2, 1)`, and the `λ = 2 / 3` benchmark properties.

## Conventions

- **Fair coin space.** The sequence space is `ℕ → Bool` equipped with the product `σ`-algebra and
  the i.i.d. fair-coin probability measure `bernoulliSeqMeasure := Measure.infinitePi fun _ : ℕ ↦ fairCoin`,
  where `fairCoin := ProbabilityTheory.bernoulliMeasure true false ⟨1 / 2, _⟩` reuses Mathlib's
  `ProbabilityTheory.bernoulliMeasure` (closely related to Tau Ceti's
  `TauCeti.Probability.rademacherMeasure` on `{−1, 1} ⊂ ℝ`).
- **Symmetric vs. unit-interval normalization.**
  - `bernoulliSeries (λ : ℝ) (ω : ℕ → Bool) : ℝ := ∑' n : ℕ, (if ω n then (1 : ℝ) else -1) * λ ^ n`
    with law `bernoulliConv λ := bernoulliSeqMeasure.map (bernoulliSeries λ)` supported in
    `[−(1 − λ)⁻¹, (1 − λ)⁻¹]`;
  - `bernoulliUnitSeries (λ : ℝ) (ω : ℕ → Bool) : ℝ := (1 - λ) * ∑' n : ℕ, (if ω n then (1 : ℝ) else 0) * λ ^ n`
    with law `bernoulliConvUnit λ := bernoulliSeqMeasure.map (bernoulliUnitSeries λ)` supported in
    `[0, 1]`.
  Since `bernoulliUnitSeries λ ω = ((1 - λ) / 2) * bernoulliSeries λ ω + 1 / 2`, every
  measure-theoretic property (`≪ volume`, `⟂ₘ volume`, `L²` density, bounded density, continuity,
  dimension) transfers identically between `bernoulliConv λ` and `bernoulliConvUnit λ`.
- **Characteristic function and mutual singularity.** Mathlib's
  `MeasureTheory.charFun μ t = ∫ x, exp (⟪x, t⟫ * I) ∂μ` (no `2 π` factor) gives
  `charFun (bernoulliConv λ) t = ∏' n : ℕ, (Real.cos (λ ^ n * t) : ℂ)`. Mutual singularity is
  Mathlib's `MeasureTheory.Measure.MutuallySingular` (`⟂ₘ`).
- **Algebraic integers.** Pisot numbers use Tau Ceti's `TauCeti.IsPisot`
  (`TauCeti.NumberTheory.Pisot.Basic`); Garsia numbers (`IsGarsia β`) require `IsIntegral ℤ β`,
  `1 < β < 2`, `|(minpoly ℤ β).coeff 0| = 2`, and `∀ z ∈ (minpoly ℤ β).aroots ℂ, 1 < ‖z‖`.
- **Homes.** `TauCeti/Dynamics/BernoulliConvolutions/`.

---

## Layer 0: Self-similarity, moments, Fourier transform, and continuity

### 0.1 Definition, IFS invariance, affine normalization, and exact moments

Define `fairCoin`, `bernoulliSeqMeasure`, `bernoulliSeries`, `bernoulliConv`, `bernoulliUnitSeries`,
and `bernoulliConvUnit` as in the Conventions, together with the affine contractions
`T₋(x) = λ x − 1`, `T₊(x) = λ x + 1` (and `S₀(x) = λ x`, `S₁(x) = λ x + (1 − λ)` on `[0, 1]`).
Prove, for every `λ ∈ (0, 1)`:

- `bernoulliSeries λ` is continuous (hence measurable) on `ℕ → Bool` and bounded in
  `[−(1 − λ)⁻¹, (1 − λ)⁻¹]`; `bernoulliConv λ` and `bernoulliConvUnit λ` are Borel probability
  measures linked by `bernoulliConvUnit λ = (bernoulliConv λ).map (fun x ↦ ((1 - λ) / 2) * x + 1 / 2)`;
- **IFS self-similarity and uniqueness (`bernoulliConv_selfSimilar`):**
  `bernoulliConv λ = (1 / 2 : ℝ≥0∞) • (bernoulliConv λ).map (fun x ↦ λ * x - 1) + (1 / 2 : ℝ≥0∞) • (bernoulliConv λ).map (fun x ↦ λ * x + 1)`,
  and `bernoulliConv λ` is the unique Borel probability measure solving this equation (consuming
  Tau Ceti `TauCeti.IFS`, `TauCeti.IFS.existsUnique_isSelfSimilarMeasure`, FractalGeometry §§1.4–1.5);
- **refinement operator:** on densities `g ∈ L¹(ℝ)`, the pushforward equation corresponds to the
  transfer/refinement operator `(R_λ g)(x) = (2 λ)⁻¹ (g((x + 1) / λ) + g((x − 1) / λ))` (or on
  `[0, 1]`, `(R_λ^{unit} g)(x) = (2 λ)⁻¹ (g(x / λ) + g((x − (1 − λ)) / λ))`);
- **exact moments (`bernoulliConv_moments` states mean zero, variance, and fourth moment; symmetry
  and the kurtosis formula are additional targets below):**
  - symmetry: `(bernoulliConv λ).map (fun x ↦ -x) = bernoulliConv λ`, so all odd moments (in
    particular the mean `∫ x, x ∂(bernoulliConv λ) = 0`) vanish;
  - variance: `∫ x, x ^ 2 ∂(bernoulliConv λ) = (1 - λ ^ 2)⁻¹`;
  - fourth moment: `∫ x, x ^ 4 ∂(bernoulliConv λ) = 3 * (1 - λ ^ 2)⁻¹ ^ 2 - 2 * (1 - λ ^ 4)⁻¹`;
  - kurtosis ratio: `(∫ x, x ^ 4 ∂ν_λ) / (∫ x, x ^ 2 ∂ν_λ) ^ 2 = (1 + 5 * λ ^ 2) / (1 + λ ^ 2)`.

*Needs:* Mathlib `ProbabilityTheory.bernoulliMeasure`, `MeasureTheory.Measure.infinitePi`,
`MeasureTheory.Measure.map`, `MeasureTheory.IsProbabilityMeasure`, `MeasureTheory.integral`,
`tsum`; Tau Ceti `TauCeti.IFS`, `TauCeti.IFS.existsUnique_isSelfSimilarMeasure`;
FractalGeometry §§1.4–1.5.

**Checks.**

- At `λ = 1 / 2`: variance `4 / 3`, fourth moment `16 / 5`, kurtosis `9 / 5`, matching
  `Uniform[−2, 2]`.
- At `λ = 2 / 3`: variance `9 / 5`, fourth moment `2349 / 325`, kurtosis `29 / 13`; for
  `bernoulliConvUnit (2 / 3)`, mean `1 / 2` and variance `1 / 20`.

### 0.2 Infinite-product Fourier transform and continuity (non-atomicity)

Prove, for every `λ ∈ (0, 1)`:

- **infinite-product characteristic function (`charFun_bernoulliConv`):** for every `t : ℝ`,
  `MeasureTheory.charFun (bernoulliConv λ) t = ∏' n : ℕ, (Real.cos (λ ^ n * t) : ℂ)` (and the
  infinite product converges absolutely, since `1 − cos(λⁿ t) = O(λ^{2n} t²)`);
- **continuity / non-atomicity (`bernoulliConv_singleton_eq_zero`):** for every `λ ∈ (0, 1)` and
  every `x : ℝ`, `bernoulliConv λ {x} = 0` (every Bernoulli convolution is continuous, i.e., has no
  point masses; Jessen–Wintner 1935, Theorem 35, and Kershner–Wintner 1935, p. 541; direct
  self-similar proof below).

Route for continuity. Let `M = ⨆ x : ℝ, (bernoulliConv λ {x}).toReal`. If `M > 0`, the set
`{x | (bernoulliConv λ {x}).toReal ≥ M / 2}` has cardinality at most `⌊2 / M⌋` (since `ν_λ` is a
probability measure), so the maximum `M` is attained on a nonempty finite set `S`. Let `x₀ = max S`
and `x₁ = min S`. By the self-similar equation
`ν_λ({x}) = ½ ν_λ({(x + 1) / λ}) + ½ ν_λ({(x − 1) / λ})`, both `(x₀ + 1) / λ` and `(x₁ − 1) / λ`
must lie in `S`. Hence `(x₀ + 1) / λ ≤ x₀`, which gives `1 ≤ (λ − 1) x₀ = −(1 − λ) x₀` and thus
`x₀ ≤ −(1 − λ)⁻¹ < 0`; symmetrically `(x₁ − 1) / λ ≥ x₁` gives `x₁ ≥ (1 − λ)⁻¹ > 0`, contradicting
`x₁ ≤ x₀`.

*Needs:* Mathlib `MeasureTheory.charFun`, `tprod`, `Real.cos`; §0.1.

**Checks.**

- At `t = 0`, `charFun (bernoulliConv λ) 0 = 1`.
- For `λ = 1 / 2`, `∏' n, cos(t / 2^n) = sin(2 t) / (2 t)` for all `t ≠ 0` (Viète's product,
  matching the Fourier transform of `Uniform[−2, 2]`).

---

## Layer 1: Support dichotomy, `λ = 1 / 2`, and the Cantor regime `0 < λ < 1 / 2`

### 1.1 Support dichotomy, `λ = 1 / 2` Lebesgue law, and Cantor singularity for `λ < 1 / 2`

Prove (Kershner–Wintner 1935, pp. 541–545; Peres–Schlag–Solomyak 2000, §2):

- **compactness and full-support dichotomy (`support_bernoulliConv_eq_Icc_iff`):** for every
  `λ ∈ (0, 1)`, `(bernoulliConv λ).support` (`Measure.support`) is the unique IFS attractor of
  `{T₋, T₊}` (Tau Ceti `TauCeti.IFS`, FractalGeometry §1.3), contained in
  `Icc (-(1 - λ)⁻¹) (1 - λ)⁻¹`, and equals the full closed interval `Icc (-(1 - λ)⁻¹) (1 - λ)⁻¹`
  **if and only if** `1 / 2 ≤ λ < 1` (equivalently
  `(bernoulliConvUnit λ).support = Icc 0 1 ↔ 1 / 2 ≤ λ < 1`);
- **exact `λ = 1 / 2` Lebesgue law (`bernoulliConvUnit_half_eq_volume`):**
  `bernoulliConvUnit (1 / 2) = MeasureTheory.volume.restrict (Set.Icc 0 1)` (and
  `bernoulliConv (1 / 2) = (1 / 4 : ℝ≥0∞) • MeasureTheory.volume.restrict (Set.Icc (-2) 2)`);
- **Cantor singularity for `0 < λ < 1 / 2` (`bernoulliConv_singular_of_lt_half`):** for every
  `λ ∈ (0, 1 / 2)`, the IFS `{T₋, T₊}` satisfies the strong separation (disjoint images) condition
  (Tau Ceti `TauCeti.IFS.IsAttractor.dimH_eq_of_disjoint`, FractalGeometry §§4.3, 5.1), so
  `(bernoulliConv λ).support` is a Cantor set with Hausdorff dimension
  `dimH (bernoulliConv λ).support = ENNReal.ofReal (Real.log 2 / Real.log (λ⁻¹)) < 1`;
  consequently `volume (bernoulliConv λ).support = 0` and
  `MeasureTheory.Measure.MutuallySingular (bernoulliConv λ) volume` (`bernoulliConv λ ⟂ₘ volume`).

*Needs:* Mathlib `MeasureTheory.Measure.support`, `dimH`, `MeasureTheory.volume`,
`MeasureTheory.Measure.MutuallySingular`, `Real.log`; Tau Ceti `TauCeti.IFS`,
`TauCeti.IFS.IsAttractor.dimH_eq_of_disjoint`; FractalGeometry §§1.3, 4.3, 5.1; §0.1.

**Checks.**

- At `λ = 1 / 3`, `(bernoulliConvUnit (1 / 3)).support` is the classical middle-thirds Cantor set
  of Hausdorff dimension `log 2 / log 3 < 1`, and `bernoulliConvUnit (1 / 3)` is the Cantor–Lebesgue
  measure (`⟂ₘ volume`).
- At `λ = 1 / 2`, the images `[0, 1/2]` and `[1/2, 1]` touch at a single point `1/2`, filling
  `[0, 1]` with zero overlap and yielding normalized Lebesgue measure.

---

## Layer 2: Jessen–Wintner pure-type dichotomy and `λ = 2^{-1/k}` smoothness

### 2.1 The Jessen–Wintner pure-type theorem (1935)

Prove (Jessen–Wintner 1935, Theorem 35):

- **Jessen–Wintner pure-type dichotomy (`jessen_wintner_pure_type`):** for every `λ ∈ (0, 1)`,
  `MeasureTheory.Measure.AbsolutelyContinuous (bernoulliConv λ) volume ∨ MeasureTheory.Measure.MutuallySingular (bernoulliConv λ) volume`
  (equivalently, in the Lebesgue decomposition `ν_λ = ν_ac + ν_s`, either `ν_s = 0` or `ν_ac = 0`).

Route. By Lebesgue decomposition (`MeasureTheory.Measure.HaveLebesgueDecomposition`,
`haveLebesgueDecomposition_spec`), write `ν_λ = ν_ac + ν_s` with `ν_ac ≪ volume` and
`ν_s ⟂ₘ volume`; pick a Borel set `E` with `volume E = 0` and `ν_s (Eᶜ) = 0`. Let
`D = AddSubgroup.closure (Set.range fun n : ℕ ↦ (2 : ℝ) * λ ^ n)` be the countable additive
subgroup generated by `{2 λⁿ | n : ℕ}`, and set `E' = ⋃ d ∈ D, (fun x ↦ x + d) '' E`. Then
`volume E' = 0` (countable union of translates of a null set), so `ν_ac E' = 0` and
`ν_λ E' = ν_s E' = ν_s Set.univ`. Fixing `c_N = ∑_{n < N} λⁿ`, every finite prefix satisfies
`∑_{n < N} (±1) λⁿ − c_N ∈ D`, so `bernoulliSeries λ ω ∈ E' ↔ c_N + ∑_{n ≥ N} ε_n λⁿ ∈ E'` depends
only on `(ω_N, ω_{N+1}, …)`, making `{ω | bernoulliSeries λ ω ∈ E'}` a tail event of the i.i.d.
sequence `ω_n`. By Kolmogorov's 0–1 law (`ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`),
`ν_λ E' ∈ {0, 1}`, forcing either `ν_s = 0` (`ν_λ ≪ volume`) or `ν_s = ν_λ` (`ν_λ ⟂ₘ volume`).

*Needs:* Mathlib `MeasureTheory.Measure.AbsolutelyContinuous`,
`MeasureTheory.Measure.MutuallySingular`, `MeasureTheory.Measure.HaveLebesgueDecomposition`,
`MeasureTheory.Measure.haveLebesgueDecomposition_spec`, `AddSubgroup.closure`,
`ProbabilityTheory.iIndepFun`,
`ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`; §0.1.

**Checks.**

- Pure type fails for general mixtures of self-similar measures (e.g., `½ ν_{1/3} + ½ ν_{1/2}` has
  both nonzero absolutely continuous and nonzero singular parts), showing independence of the
  terms in `∑ ε_n λⁿ` is essential.

### 2.2 Decimation identity and smoothness at `λ = 2^{-1/k}` (Wintner 1935)

Prove (Wintner 1935, pp. 834–837; Peres–Schlag–Solomyak 2000, §2):

- **decimation / convolution identity:** for every `λ ∈ (0, 1)` and every integer `k ≥ 1`,
  partitioning `n = k m + r` (`0 ≤ r < k`) expresses `bernoulliConv λ` as the `k`-fold convolution
  (`MeasureTheory.Measure.conv`) of copies of `bernoulliConv (λ ^ k)` scaled by
  `1, λ, …, λ^{k-1}`;
- **smoothness at roots of `1 / 2` (`bernoulliConv_absolutelyContinuous_root_half`):** for every
  `k ≥ 1`, setting `λ = (1 / 2 : ℝ) ^ ((1 : ℝ) / k)` gives `λ ^ k = 1 / 2`, so `bernoulliConv λ`
  is the `k`-fold convolution of uniform measures on intervals, hence is absolutely continuous with
  a compactly supported bounded density (`k = 1` is §1.1); for `k ≥ 2`, it admits a
  `ContDiff ℝ (k - 2)` density (continuous for `k = 2`), which is the statement carried by
  `bernoulliConv_absolutelyContinuous_root_half`.

*Needs:* Mathlib `MeasureTheory.Measure.conv`, `ContDiff`; §§0.1, 1.1.

**Checks.**

- At `λ = 2^{-1/2}` (`k = 2`), `bernoulliConv (2^{-1/2})` is the convolution of two uniform
  distributions of different widths (a continuous trapezoidal density, `≪ volume`).
- At `k = 1`, the decimation identity reduces to reflexivity and `λ = 1 / 2` recovers the uniform
  density of §1.1.

---

## Layer 3: Erdős's theorem on Pisot reciprocals

### 3.1 Singularity at Pisot reciprocals (Erdős 1939)

Use Tau Ceti's `TauCeti.IsPisot` (`TauCeti.NumberTheory.Pisot.Basic`, the definition of
ClassicalArithmeticCompletion §6.1). Prove (Erdős 1939, main theorem, pp. 974–976;
Peres–Schlag–Solomyak 2000, Theorem 2.1):

- **Erdős's singularity theorem (`erdos_pisot_singular`):** for every `λ ∈ (1 / 2, 1)` with
  `TauCeti.IsPisot λ⁻¹`, writing `θ = λ⁻¹`:
  1. the sequence `k ↦ MeasureTheory.charFun (bernoulliConv λ) (Real.pi * θ ^ k)` does **not**
     converge to `0` as `k → ∞` (in fact `0 < liminf_k ‖charFun (bernoulliConv λ) (Real.pi * θ ^ k)‖`);
  2. **`MeasureTheory.Measure.MutuallySingular (bernoulliConv λ) volume`** (combining non-vanishing
     of `charFun` at infinity, the Riemann–Lebesgue lemma for `L¹` densities, and the
     Jessen–Wintner pure-type dichotomy of §2.1);
- **golden-ratio sanity-check instantiation (`bernoulliConv_goldenRatio_singular`):** instantiating
  `erdos_pisot_singular` with `TauCeti.isPisot_goldenRatio` and
  `1 / 2 < (Real.sqrt 5 - 1) / 2 < 1` gives `bernoulliConv ((Real.sqrt 5 - 1) / 2) ⟂ₘ volume`,
  even though its support is the full interval
  `Icc (-(1 - (Real.sqrt 5 - 1) / 2)⁻¹) ((1 - (Real.sqrt 5 - 1) / 2)⁻¹)`.

Route. Write `θ = λ⁻¹ ∈ (1, 2)` and evaluate
`|charFun (bernoulliConv λ) (π θᵏ)| = (∏_{m=0}^k |cos(π θᵐ)|) · (∏_{j=1}^∞ |cos(π λʲ)|)`.
1. By ClassicalArithmeticCompletion §6.47, `dist(θᵐ, ℤ) ≤ C ρᵐ` for some `ρ < 1`, so
   `∑_{m ≥ 0} (1 − |cos(π θᵐ)|) < ∞`. Because `θᵐ` is an algebraic integer, `θᵐ ∉ ℤ + 1 / 2`, so
   every factor `|cos(π θᵐ)| > 0`; hence `∏_{m=0}^∞ |cos(π θᵐ)| = c₁ > 0`.
2. For `j = 1`, `λ > 1 / 2` gives `θ < 2`, so `λ ≠ 1 / 2`. For `j ≥ 2`, `λʲ = 1 / 2` would give
   `θʲ = 2`, whose minimal polynomial `Xʲ − 2` (Eisenstein-irreducible) has `j ≥ 2` complex
   conjugates of modulus `2^{1/j} > 1`, contradicting `TauCeti.IsPisot θ`. Hence `λʲ ≠ 1 / 2` and
   `|cos(π λʲ)| > 0` for all `j ≥ 1`, while `∑_{j ≥ 1} (1 − |cos(π λʲ)|) = O(∑ λ^{2j}) < ∞`, giving
   `∏_{j=1}^∞ |cos(π λʲ)| = c₂ > 0`.
3. Thus `‖charFun (bernoulliConv λ) (π θᵏ)‖ ≥ c₁ c₂ > 0` for all `k`, contradicting the
   Riemann–Lebesgue lemma (`Real.tendsto_integral_exp_smul_cocompact`) if `bernoulliConv λ ≪ volume`.

*Needs:* Mathlib `Real.tendsto_integral_exp_smul_cocompact`; Tau Ceti `TauCeti.IsPisot`,
`TauCeti.isPisot_goldenRatio`; ClassicalArithmeticCompletion §6.47; §§0.2, 2.1.

**Checks.**

- For `θ = θ₀ ≈ 1.3247` (the smallest Pisot number, real root of `X³ − X − 1`,
  ClassicalArithmeticCompletion §6.48), `λ = θ₀⁻¹ ≈ 0.7549` lies in `(1 / 2, 1)` and satisfies
  `erdos_pisot_singular`.
- At `θ = 2` (`λ = 1 / 2`), `TauCeti.IsPisot 2` holds yet `λ ∉ (1 / 2, 1)` and
  `bernoulliConv (1 / 2) ≪ volume`, showing `1 / 2 < λ` (`θ < 2`) is sharp.

---

## Layer 4: Garsia numbers, Solomyak's theorem, and the `ν_{2/3}` benchmark

### 4.1 Garsia numbers and bounded density (Garsia 1962)

Define `IsGarsia (β : ℝ) : Prop`: `IsIntegral ℤ β`, `1 < β`, `β < 2`,
`|(minpoly ℤ β).coeff 0| = 2`, and `∀ z ∈ (minpoly ℤ β).aroots ℂ, 1 < ‖z‖`. Prove (Garsia 1962,
Theorem 1.8; Peres–Schlag–Solomyak 2000, §3):

- **Garsia's separation lemma:** if `IsGarsia β` and `λ = β⁻¹`, there exists `c > 0` such that for
  every `n : ℕ` and any two distinct sign prefixes `u, v : Fin n → Bool`, the finite sums
  `s(u) = ∑_{k < n} (±1) λᵏ` satisfy `|s(u) − s(v)| ≥ c * (1 / 2 : ℝ) ^ n`;
- **Garsia's theorem (`garsia_absolutelyContinuous_bounded_density`):** if `λ ∈ (1 / 2, 1)` and
  `IsGarsia λ⁻¹`, then `bernoulliConv λ` is absolutely continuous with a **measurable bounded**
  density: there exist `f : ℝ → ℝ≥0∞` and `C : ℝ≥0∞` with `Measurable f`, `C < ⊤`,
  `∀ x, f x ≤ C`, and `bernoulliConv λ = volume.withDensity f`;
- **explicit examples:** every `β = 2^{1/k}` (`k ≥ 2`) and the real root of `X³ − X² − 2` are
  Garsia numbers, yielding explicit algebraic parameters in `(1 / 2, 1)` with bounded densities.

Route. Write `s(u) − s(v) = 2 P(β) / β^{n − 1}` where `P ∈ {−1, 0, 1}[X]` is nonzero of degree
`< n`. Factoring out the highest power `X^r ∣ P` leaves `Q(0) = ±1`, so `Q(β) ≠ 0` (otherwise
`minpoly ℤ β ∣ Q` would force `2 ∣ Q(0) = ±1`). Thus `P(β)` is a nonzero algebraic integer, so
`1 ≤ |N(P(β))| = |P(β)| · ∏_{β_i ≠ β} |P(β_i)|`. Since `|β_i| > 1` for every conjugate,
`|P(β_i)| ≤ |β_i|^{n − 1} / (1 − |β_i|⁻¹)`, and the product over the other conjugates satisfies
`∏_{β_i ≠ β} |β_i|^{n − 1} = (2 / β)^{n − 1}`. Hence `|P(β)| ≥ C⁻¹ (β / 2)^{n − 1}`, so
dividing by `β^{n − 1}` cancels `β^{n − 1}` and gives `|s(u) − s(v)| ≥ c · 2⁻ⁿ`. Because
`ν_λ = ν_{λ,n} ∗ tail` places at most two separated atoms of mass `2⁻ⁿ` in any interval of length
`c · 2⁻ⁿ`, covering an arbitrary interval `I` by `⌈|I| / (c · 2⁻ⁿ)⌉` such subintervals yields
`ν_λ(I) ≤ (2 / c) · volume(I) + 2 · 2⁻ⁿ` and letting `n → ∞` gives `ν_λ(I) ≤ (2 / c) · volume(I)`,
yielding a measurable density bounded by `2 / c`.

*Needs:* Mathlib `IsIntegral`, `minpoly`, `Polynomial.aroots`,
`MeasureTheory.Measure.withDensity`, `Measurable`; §0.1.

**Checks.**

- For `β = √2` (`minpoly ℤ √2 = X² − 2`): conjugates are `±√2` (both modulus `√2 > 1`) and
  `|coeff 0| = 2`, so `IsGarsia √2`, agreeing with §2.2 (`ν_{2^{-1/2}}` has a bounded density).
- Neither `β = 3 / 2` (not integral over `ℤ`) nor `β = (1 + √5) / 2` (conjugate `(1 − √5) / 2` has
  modulus `< 1` and `|coeff 0| = 1`) satisfies `IsGarsia`.

### 4.2 Standard and subseries transversality

Define the power-series family `g_a(λ) := ∑' n : ℕ, (a n : ℝ) * λ ^ n` for `a : ℕ → ℤ` with
`a 0 = 1` and `∀ n, |a n| ≤ 1`, and the two "drop every third term" subfamilies (corresponding
to `X'_λ = ∑_{m ≥ 0} (ε_{3m} λ^{3m} + ε_{3m+1} λ^{3m+1})` in the decomposition `X_λ = X'_λ + X''_λ`)
where either `∀ j, a (3 * j + 2) = 0` or `∀ j, a (3 * j + 1) = 0`. Prove (Solomyak 1995, §§2–3;
Peres–Solomyak 1996, §§2–3):

- **standard `(*)`-function transversality on `(0, 0.649)`:** using the elementary barrier
  `1 − λ − λ² − λ³ + c λ⁴ + λ⁵ / (1 − λ)` with `c ∈ [−1, 1]` (`c ≈ 0.08753`, double zero
  `≈ 0.64914 > 0.649`), for every compact subinterval `[a₀, b₀] ⊂ (0, 649 / 1000)` there exists
  `δ > 0` such that for every `a` with `a 0 = 1` and `∀ n, |a n| ≤ 1` and every `λ ∈ [a₀, b₀]`,
  `|g_a(λ)| < δ → δ ≤ |deriv g_a λ|`;
- **subseries transversality on `(0, 71 / 100)`:** when every third coefficient vanishes
  (`∀ j, a (3 * j + 2) = 0`, or `∀ j, a (3 * j + 1) = 0`), the corresponding `m = 6` `(*)`-function
  barriers (`c ≈ 0.85595`, double zero `≈ 0.71620`, and `c ≈ −0.39512`, double zero `≈ 0.76987`)
  have double zeros above `0.716 > 2^{-1/2} ≈ 0.7071`, so transversality holds on every compact
  `[a₀, b₀] ⊂ (0, 71 / 100)`;
- **transversality measure bound:** on any compact `[a₀, b₀]` satisfying transversality with
  constant `δ > 0`, there is a constant `C > 0` (independent of `a`) such that for every `r > 0`,
  `volume {λ ∈ [a₀, b₀] | |g_a(λ)| ≤ r} ≤ C * r`.

*Needs:* Mathlib `deriv`, `MeasureTheory.volume`, `tsum`; §0.1.

**Checks.**

- Standard transversality on all `{-1, 0, 1}` series genuinely fails before `2^{-1/2}`: the
  minimum double zero lies at `α₂ ≈ 0.66848 < 0.7071` (Shmerkin–Solomyak 2006,
  arXiv:math/0504545v1, Theorem 2.5(i), p. 6, showing `α₂ ∈ (0.6684755, 0.6684757)`, and §6.1,
  p. 18, comparing `[-1, 1]` coefficients, where the double zero is `≈ 0.64914`), which is why the
  subseries decomposition on `(2^{-2/3}, 2^{-1/2}) ≈ (0.630, 0.707)` is required to bridge
  `[0.649, 2^{-1/2}]`.

### 4.3 Solomyak's theorem (1995) on `(1 / 2, 1)` and the `λ = 2 / 3` benchmark

Prove (Solomyak 1995, main theorem, p. 611 & §4; Peres–Solomyak 1996, Theorem 1.1;
Peres–Schlag–Solomyak 2000, §4):

- **Peres–Solomyak `L²`-density criterion via differentiation of measures:** for a parametrized
  family of probability measures `μ_λ` whose difference series obey the transversality measure
  bound of §4.2 on `[a₀, b₀]` and whose branching-contraction ratio exceeds `1` (specifically
  `2 λ > 1` for `ν_λ` on `[a₀, b₀] ⊂ (1 / 2, 649 / 1000)`, and `4 λ³ > 1 ↔ λ > 2^{-2/3}` for the
  drop-every-third-term law `Law(X'_λ)` on `[a₀, b₀] ⊂ (2^{-2/3}, 71 / 100)`), apply Fatou's lemma
  (`MeasureTheory.lintegral_liminf_le`) along the dyadic sequence `r_n = 2⁻ⁿ → 0⁺` to obtain
  `∫_{a₀}^{b₀} ∫ liminf_{n → ∞} (2 r_n)⁻¹ μ_λ(Metric.closedBall x r_n) dμ_λ(x) dλ < ∞`, and apply
  Besicovitch differentiation of measures (`Besicovitch.vitaliFamily`) twice—to the singular part
  via `VitaliFamily.ae_eventually_measure_zero_of_singular` to force `μ_s = 0`, and to `volume` via
  `VitaliFamily.ae_tendsto_rnDeriv` to identify the `liminf` with `μ_λ.rnDeriv volume` and obtain
  `∫ f² d volume = ∫ f dμ_λ < ∞`—deducing that `μ_λ` is absolutely continuous with an `L²(ℝ)`
  density for Lebesgue-a.e. `λ ∈ [a₀, b₀]`;
- **Solomyak's theorem on the full interval `(1 / 2, 1)` (`solomyak_ae_absolutelyContinuous_L2`):**
  1. `(1 / 2, 649 / 1000)` is covered directly by `ν_λ`;
  2. `(2^{-2/3}, 71 / 100) ≈ (0.630, 0.71)` strictly contains `2^{-1/2}` and overlaps both
     `(1 / 2, 649 / 1000)` and `(2^{-1/2}, 1)`, covered by `ν_λ = Law(X'_λ) ∗ Law(X''_λ)`
     (here `λ³ < 0.71³ < 1 / 2`, so `Law(X''_λ)` is a singular Cantor probability measure;
     convolving `volume.withDensity f` (`f ∈ L²`) with any Borel probability measure `τ` produces
     `volume.withDensity (fun x ↦ ∫⁻ y, f (x - y) ∂τ)`, whose `L²` norm is bounded by `‖f‖₂` via
     Minkowski's integral inequality `TauCeti.lintegral_Lp_lintegral_le` or Cauchy–Schwarz +
     Tonelli);
  3. `(2^{-1/2}, 1) = ⋃_{k ≥ 2} (2^{-1/k}, 2^{-1/(2k)})` is covered by the decimation identity
     `ν_λ = ∗_{r < k} (scaled ν_{λ^k})` (§2.2, since `λ ↦ λ^k` preserves Lebesgue null sets and
     each convolution with a Borel probability measure preserves `L²` density).
  Hence **for Lebesgue-almost every `λ ∈ Set.Ioo (1 / 2) 1`**, `bernoulliConv λ` is absolutely
  continuous with an **`L²` density**:
  `∀ᵐ λ ∂(volume.restrict (Set.Ioo (1 / 2) 1)), ∃ f : ℝ → ℝ, (∀ x, 0 ≤ f x) ∧ MemLp f 2 volume ∧ bernoulliConv λ = volume.withDensity (fun x ↦ ENNReal.ofReal (f x))`;
- **worked sanity-check instantiation `λ = 2 / 3` (`bernoulliConv_twoThirds_summary`):**
  instantiate the general support, continuity, and moment theorems at `λ = 2 / 3`
  (`bernoulliConv (2 / 3)` and `bernoulliConvUnit (2 / 3)`): full support `Icc (-3) 3` and
  `Icc 0 1`, continuity (`∀ x, bernoulliConv (2 / 3) {x} = 0`), exact moments `∫ x² dν_{2/3} = 9 / 5`,
  `∫ x⁴ dν_{2/3} = 2349 / 325`, and normalized variance `1 / 20` (immediately implying kurtosis
  `29 / 13`, normalized mean `1 / 2`, and Jessen–Wintner pure type from §2.1; absolute continuity of
  `ν_{2/3}` at the individual rational `2 / 3` has been a long-standing open problem—an unrefereed
  December 2026 manuscript and Lean 4 formalization by R. Banthia announces an `L²` density, not yet
  peer-reviewed, and this roadmap stops at the classical theory through Solomyak 1995).

*Needs:* Mathlib `MeasureTheory.MemLp`, `MeasureTheory.Measure.withDensity`,
`MeasureTheory.lintegral_liminf_le`, `Besicovitch.vitaliFamily`, `VitaliFamily.ae_tendsto_rnDeriv`,
`VitaliFamily.ae_eventually_measure_zero_of_singular`; Tau Ceti
`TauCeti.lintegral_Lp_lintegral_le`; §§0.1–0.2, 1.1, 2.1–2.2, 4.2.

**Checks.**

- Overlap check on the covering of `(1 / 2, 1)`: `2^{-2/3} ≈ 0.62996 < 0.649` and
  `2^{-1/2} ≈ 0.70711 < 0.71`, and `2^{-1/(k+1)} < 2^{-1/(2k)}` for all `k ≥ 2`, so every point
  of `(1 / 2, 1)` lies in an open interval of the cover.
- The exceptional set of §4.3 is nonempty: by Erdős's theorem (§3.1), it contains the countably
  many Pisot reciprocals in `(1 / 2, 1)` (a Lebesgue-null set).

---

## Scope and ownership

This roadmap owns:

- the Bernoulli convolution probability measures `bernoulliConv λ` and `bernoulliConvUnit λ` for
  `λ ∈ (0, 1)`, IFS uniqueness, refinement operator, exact moments, infinite-product Fourier
  transform, and continuity (Layer 0);
- the full-interval support dichotomy (`1 / 2 ≤ λ < 1`), exact identification of `ν_{1/2}` with
  Lebesgue measure, and Cantor singularity for `0 < λ < 1 / 2` (Layer 1);
- the Jessen–Wintner pure-type dichotomy via Kolmogorov's 0–1 law, decimation identities, and
  `C^{k-2}` convolution smoothness at `λ = 2^{-1/k}` (Layer 2);
- Erdős's singularity theorem for all Pisot reciprocals in `(1 / 2, 1)`, including the golden
  ratio (Layer 3);
- Garsia's bounded-density theorem for Garsia numbers, standard and subseries transversality,
  Solomyak's a.e. `L²`-density theorem on `(1 / 2, 1)`, and the `λ = 2 / 3` worked benchmark
  (Layer 4).

The following belong elsewhere:

- General IFS attractors, self-similar measures, Frostman's lemma, energy-dimension bounds, and
  Cantor sets belong to FractalGeometry; this roadmap consumes them.
- `b`-adic digit measures and local dimension of digit sets belong to
  DimensionOfMeasuresAndDigitSets.
- General convergence of series of independent / Rademacher random variables belongs to
  SeriesOfIndependentRandomVariables.
- Pisot and Salem numbers, Mahler measure, and near-integer powers of Pisot numbers belong to
  ClassicalArithmeticCompletion Layer 6; Layer 3 consumes them.
- Fractional parts of rational powers `{ξ (p / q)ⁿ}`, Mahler's `3 / 2` problem, and high-entropy /
  Garsia-entropy absolute continuity theorems (Hochman 2014, Shmerkin 2014, Varjú 2019 on
  transcendental parameters and Hausdorff dimension zero of the exceptional set) are outside this
  roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/Distributions/Bernoulli.lean`, `Mathlib/Probability/ProductMeasure.lean`,
  `Mathlib/Probability/Independence/Basic.lean`, `Mathlib/Probability/Independence/ZeroOne.lean`:
  `ProbabilityTheory.bernoulliMeasure`, `MeasureTheory.Measure.infinitePi`,
  `ProbabilityTheory.iIndepFun`,
  `ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`.
- `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`,
  `Mathlib/MeasureTheory/Measure/Support.lean`,
  `Mathlib/MeasureTheory/Measure/AbsolutelyContinuous.lean`,
  `Mathlib/MeasureTheory/Measure/MutuallySingular.lean`,
  `Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean`,
  `Mathlib/MeasureTheory/Measure/WithDensity.lean`,
  `Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean`: `MeasureTheory.charFun`,
  `MeasureTheory.Measure.support`, `≪`, `⟂ₘ`, `volume`, `withDensity`,
  `HaveLebesgueDecomposition`, `haveLebesgueDecomposition_spec`.
- `Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean`,
  `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`,
  `Mathlib/MeasureTheory/Group/Convolution.lean`: `MeasureTheory.MemLp`,
  `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.Measure.conv`.
- `Mathlib/MeasureTheory/Covering/Besicovitch.lean`,
  `Mathlib/MeasureTheory/Covering/Differentiation.lean`: `Besicovitch.vitaliFamily`,
  `VitaliFamily.ae_tendsto_rnDeriv`, `VitaliFamily.ae_eventually_measure_zero_of_singular`.
- `Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean`,
  `Mathlib/Analysis/Calculus/Deriv/Basic.lean`, `Mathlib/Analysis/Calculus/ContDiff/Defs.lean`:
  `Real.tendsto_integral_exp_smul_cocompact`, `deriv`, `ContDiff`.
- `Mathlib/Topology/MetricSpace/HausdorffDimension.lean`,
  `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean`: `dimH`, `tsum`, `tprod`.
- `Mathlib/FieldTheory/Minpoly/Basic.lean`,
  `Mathlib/RingTheory/IntegralClosure/IsIntegral/Defs.lean`,
  `Mathlib/Algebra/Polynomial/Roots.lean`: `minpoly`, `IsIntegral`, `Polynomial.aroots`.

### From Tau Ceti

- `TauCeti/NumberTheory/Pisot/Basic.lean`: `TauCeti.IsPisot`, `TauCeti.isPisot_goldenRatio`.
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.lean`,
  `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/SelfSimilarMeasure.lean`,
  `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Similarity/Disjoint.lean`: `TauCeti.IFS`,
  `TauCeti.IFS.existsUnique_isSelfSimilarMeasure`, `TauCeti.IFS.IsAttractor.dimH_eq_of_disjoint`.
- `TauCeti/MeasureTheory/Integral/MinkowskiIntegral.lean`: Minkowski's integral inequality
  (`TauCeti.lintegral_Lp_lintegral_le`, for bounding the `L²` norm of `x ↦ ∫⁻ y, f (x - y) ∂τ` when
  convolving an `L²` density with an arbitrary—possibly singular—Borel probability measure `τ`;
  alternatively provable directly from Cauchy–Schwarz and Tonelli in Mathlib).

### From TauCetiRoadmap.FractalGeometry

- §§1.3–1.5, 4.3, 5.1 (IFS attractors, coding maps, self-similar measures, disjoint IFS images,
  and Cantor sets of dimension `log 2 / log(λ⁻¹)`).

### From TauCetiRoadmap.ClassicalArithmeticCompletion

- §6.47 (geometric near-integer bound `|θⁿ − Tr(θⁿ)| ≤ (d − 1) ρⁿ` for Pisot numbers, implying
  `∑ dist(θᵐ, ℤ)² < ∞`).

## References

- B. Jessen and A. Wintner, "Distribution functions and the Riemann zeta function", *Trans. Amer.
  Math. Soc.* **38** (1935), 48–88 (Theorem 35, pure-type dichotomy).
- A. Wintner, "On convergent Poisson convolutions", *Amer. J. Math.* **57** (1935), 827–838.
- R. Kershner and A. Wintner, "On symmetric Bernoulli convolutions", *Amer. J. Math.* **57**
  (1935), 541–548.
- P. Erdős, "On a family of symmetric Bernoulli convolutions", *Amer. J. Math.* **61** (1939),
  974–976.
- A. M. Garsia, "Arithmetic properties of Bernoulli convolutions", *Trans. Amer. Math. Soc.*
  **102** (1962), 409–432.
- B. Solomyak, "On the random series `∑ ± λⁿ` (an Erdős problem)", *Ann. of Math.* **142**
  (1995), 611–625.
- Y. Peres and B. Solomyak, "Absolute continuity of Bernoulli convolutions, a simple proof",
  *Math. Res. Lett.* **3** (1996), 231–239.
- Y. Peres, W. Schlag, and B. Solomyak, "Sixty years of Bernoulli convolutions", in *Fractal
  Geometry and Stochastics II*, Progress in Probability **46**, Birkhäuser (2000), pp. 39–65.
- P. Shmerkin and B. Solomyak, "Zeros of `{-1, 0, 1}` power series and connectedness loci for
  self-affine sets", *Experiment. Math.* **15** (2006), 499–511 (arXiv:math/0504545).
- P. P. Varjú, "Recent progress on Bernoulli convolutions", *European Congress of Mathematics*,
  EMS Press (2018), pp. 847–867.
