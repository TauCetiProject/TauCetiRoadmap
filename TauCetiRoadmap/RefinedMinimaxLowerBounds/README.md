# Roadmap: refined minimax lower bounds

**Summary.** A minimax lower bound says that no estimator has small worst-case risk. The
classical route reduces estimation to testing: find hypotheses that are far apart in the loss
and close in distribution. Tau Ceti proves the three standard forms of this route (Le Cam's two
points, Fano's many points, Assouad's hypercube) for squared metric losses. This roadmap states
sharper forms for an arbitrary loss with values in `[0, ∞]`, with randomized estimators, and
applies them to three models with explicit constants. A model is a Markov kernel from parameters
to observations, and the minimax risk is the infimum over randomized estimators of the largest
expected loss.

The first headline is Le Cam's method for mixtures. Take two nonempty finite families of
parameters whose losses are measurable and such that, at every estimate, the losses of any member
of the first family and any member of the second add up to at least `2δ`. Then the minimax risk
is at least `δ (1 - TV)`, with `TV` the total variation distance, the largest difference of the
probabilities of an event, between the uniform mixtures of the two families of laws.

The second is the distance-based Fano method. Give each of `M` parameters a measurable set of
estimates outside which its loss is at least `δ ≥ 0`, and suppose no estimate lies in more than
`N` of these sets, where `1 ≤ N < M`. Then the minimax risk is at least
`δ (1 - (I + log 2) / log (M / N))`, with `I` the mutual information between a uniform index and
the observation.

The third is the global Fano method of Yang and Barron. If each of `M` laws lies within
Kullback–Leibler divergence `ε²` of one of `K` probability measures, then for `n` independent
observations the mutual information is at most `log K + n ε²`. Put into the second headline with
`N = 1`, this bounds the minimax risk below by metric entropy.

With these come Fano's method with the chi-squared divergence and Assouad's lemma with mixtures
over half-cubes. The models: the mean of `N(θ, v I)` in `ℝ^d` from `n ≥ 1` observations, with
minimax squared risk between `dv / (16n)` and `dv / n`; a law on `k ≥ 2` points from `n ≥ k`
samples in `ℓ¹`, between `√(k/n) / 32` and `√(k/n)`; and the uniform law on `[θ, θ + 1]` from
`n ≥ 1` observations, between `1 / (32 n²)` and `1 / (2 (n + 1)(n + 2))`.

The roadmap builds on Mathlib's decision theory, total variation and Kullback–Leibler divergence;
on Tau Ceti's Pinsker inequality, chain rule, categorical laws and minimax bounds of Le Cam, Fano
and Assouad, with their uniform mixture and mutual information; and on the chi-squared divergence
of MathematicalStatisticsNonparametric, which it copies. Layer 1 states the four methods, Layer 2
the metric-entropy bound, and Layer 3 the three models.

## Conventions

- **Namespace.** `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.RefinedMinimaxLowerBounds`, with Mathlib's `MeasureTheory`,
  `ProbabilityTheory` and `InformationTheory` open.
- **Models, estimators, risks.** A model is a Markov kernel `P : Kernel Θ X`; an estimator with
  values in a measurable space `Y` is a Markov kernel `κ : Kernel X Y`, so that it may be
  randomized; a deterministic estimator `T` enters as `Kernel.deterministic T hT`. A loss is any
  `ℓ : Θ → Y → ℝ≥0∞`, and the risk of `κ` at `θ` is the lower integral
  `∫⁻ y, ℓ θ y ∂(κ ∘ₘ P θ)`. The minimax risk is Mathlib's `minimaxRisk ℓ P`, the infimum over
  Markov kernels of the supremum over all of `Θ` of the risk. Every lower bound is stated for this
  quantity, so it covers randomized estimators and estimators of infinite risk.
- **Total variation** is Mathlib's `tvDist`, with values in `[0, 2]` for probability measures
  (`tvDist δ₀ δ₁ = 2`); the textbook distance `sup_A |P A - Q A|` is `tvDist / 2`, and the testing
  affinity is `1 - tvDist / 2`.
- **Divergences.** Kullback–Leibler is Mathlib's `klDiv` in `ℝ≥0∞`. The chi-squared divergence
  `chiSqDiv P Q = ∫⁻ (dP/dQ)² dQ - 1` if `P ≪ Q` and `∞` otherwise is copied verbatim from
  MathematicalStatisticsNonparametric 1.2. The uniform mixture
  `TauCeti.uniformMixture P = M⁻¹ ∑ j, P j` (the zero measure for `M = 0`) and the mutual
  information of a uniform index
  `TauCeti.mutualInfoUniform P = M⁻¹ ∑ j, klDiv (P j) (TauCeti.uniformMixture P)` are Tau Ceti's.
  A real form of a divergence is its `toReal`, used only where the divergence is finite by
  hypothesis or by a stated bound.
- **Samples.** A sample of size `n` is `x : Fin n → X` with law `Measure.pi (fun _ ↦ P θ)`. A
  model for samples is a kernel `Pn : Kernel Θ (Fin n → X)` together with the hypothesis
  `∀ θ, Pn θ = Measure.pi fun _ ↦ P θ`; the laws, not a construction, are what the statements use.
- **Separation in the loss.** Instead of a metric on `Y`, each method names the separation it
  needs as a hypothesis on `ℓ`: a lower bound on a sum of losses (Le Cam), sets of estimates
  outside which the loss is large (Fano), or a Hamming lower bound through a decoding map
  (Assouad). A squared metric loss `ℓ θ y = d(y, g θ)²` with `d(g θᵢ, g θⱼ) ≥ 2s` for `i ≠ j` has
  the first two with `δ = s²`: the open balls of radius `s` are disjoint, and
  `d(y, a)² + d(y, b)² ≥ d(a, b)² / 2`. The third needs a loss that grows with the Hamming
  distance: for `ℓ θ y = ‖y - g θ‖²` on `ℝ^m` and the vertices `g (θ ω) = (h (2 ω_c - 1))_c`, the
  sign pattern of `y` is a decoding map with `2δ = h²`. Pairwise separation alone gives only
  `2δ = s²/m`.
- **Hypercube.** Vertices are `ω : Fin m → Bool` with `hammingDist`. The half-cube mixture
  `cubeMixture P j b` is the average of `P ω` over the `2^(m-1)` vertices with `ω j = b`.
- **Locators** are (author, item, printed page) in the editions under [References](#references).

## Layer 1: lower bounds for general losses

Throughout, `P : Kernel Θ X` is a Markov kernel, `Y` a measurable space and `ℓ : Θ → Y → ℝ≥0∞`.

### 1.1 Le Cam's method for two mixtures

- **Two mixtures** (`minimaxRisk_ge_of_mixtures`; Duchi, Thm 10.1.1, p. 258, for a norm loss
  and deterministic estimators; proved here for general losses and kernels). For `a, b ≥ 1`,
  `θ₀ : Fin a → Θ`, `θ₁ : Fin b → Θ` with every `ℓ (θ₀ i)` and `ℓ (θ₁ j)` measurable, and a real
  `δ` with `ofReal (2δ) ≤ ℓ (θ₀ i) y + ℓ (θ₁ j) y` for all `i`, `j`, `y`,
  `minimaxRisk ℓ P ≥ ofReal (δ (1 - tvDist P̄₀ P̄₁ / 2))`, where `P̄₀`, `P̄₁` are the uniform
  mixtures of the laws `P (θ₀ i)` and `P (θ₁ j)`. Repetitions in `θ₀`, `θ₁` give every mixture
  with rational weights; `a = b = 1` is the two-point bound, since the uniform mixture of one law
  is that law. A norm loss with `‖g θ₀ i - g θ₁ j‖ ≥ δ'` has the separation with `δ = δ'/2`,
  which gives Duchi's constant `δ'/2`.

*Proof route.* Fix a Markov kernel `κ`, write `μᵢ = κ ∘ₘ P (θ₀ i)`, `νⱼ = κ ∘ₘ P (θ₁ j)` and
`m₀ = minᵢ ℓ (θ₀ i)`, `m₁ = minⱼ ℓ (θ₁ j)`, measurable functions with `m₀ + m₁ ≥ ofReal (2δ)`.
The supremum of the risks is at least each average:
`a⁻¹ ∑ᵢ ∫⁻ ℓ (θ₀ i) dμᵢ ≥ a⁻¹ ∑ᵢ ∫⁻ m₀ dμᵢ = ∫⁻ m₀ d(κ ∘ₘ P̄₀)`, since `κ ∘ₘ ·` commutes with
finite sums and scalars (it is `Measure.bind`) and the lower integral is additive in the measure;
likewise for `m₁`. As `a, b ≥ 1`, the mixtures `P̄₀`, `P̄₁` are probability measures. Let
`ρ = P̄₀ ⊓ P̄₁`, the largest measure below both; then `ρ ≤ P̄₀`, `ρ ≤ P̄₁` and
`ρ X = 1 - tvDist P̄₀ P̄₁ / 2` by `MeasureTheory.tvDist_eq_two_mul_measureReal_univ_sub_inf`.
Monotonicity of `κ ∘ₘ ·` in the measure gives
`∫⁻ m₀ d(κ ∘ₘ P̄₀) + ∫⁻ m₁ d(κ ∘ₘ P̄₁) ≥ ∫⁻ m₀ d(κ ∘ₘ ρ) + ∫⁻ m₁ d(κ ∘ₘ ρ)`, which equals
`∫⁻ (m₀ + m₁) d(κ ∘ₘ ρ)` because `m₀` is measurable, and is at least `ofReal (2δ) · ρ X`. The
maximum of two numbers is at least their average, so the supremum of the risks is at least
`ofReal (δ) · ρ X`. For `δ ≤ 0` the bound is `0`.

*Needs:* Mathlib `minimaxRisk`, `Measure.bind`, `lintegral_add_left`; Tau Ceti
`TauCeti.uniformMixture`, `MeasureTheory.tvDist_eq_two_mul_measureReal_univ_sub_inf`.

**Checks.**

- Sharpness: `X` a point, `Y = Bool`, `a = b = 1`, `ℓ θ₀ y = 1_{y ≠ false}`,
  `ℓ θ₁ y = 1_{y ≠ true}`. The sum is `1`, so `δ = 1/2`, and `tvDist = 0`: the bound is `1/2`, and
  the fair coin attains risk `1/2` at both parameters, so the minimax risk over `{θ₀, θ₁}` is
  `1/2`. The constant `2δ` in place of `δ` would claim `1`.
- `a ≥ 1` is needed: with `a = 0` the separation is vacuous and the uniform mixture of no laws is
  `0⁻¹ • 0 = ⊤ • 0 = 0`, so `tvDist 0 P̄₁ = 1` and the bound would be `δ/2 > 0` for `δ > 0`, while
  a model with one parameter `θ₁` and `ℓ θ₁ = 0` has minimax risk `0`.
- Measurability is needed: on `Y = [0, 1]` with `X` a point and `κ` the uniform law, let `A` be a
  set whose inner Lebesgue measure and that of its complement are both `0` (a Bernstein set),
  `ℓ θ₀ = 1_A`, `ℓ θ₁ = 1_{Aᶜ}`. The sum is `1`, `tvDist = 0`, so the bound would be `1/2`, while
  both lower integrals are `0`.

### 1.2 The distance-based Fano method

- **Distance-based Fano** (`minimaxRisk_ge_of_listFano`; Duchi–Wainwright, Cor 1, p. 2, which
  assumes `M - Nᵐⁱⁿ > N` for the neighbourhood sizes of a function `ρ` on the index set, and its
  minimax form Cor 2, p. 6, for deterministic estimators; proved here under `1 ≤ N < M` alone).
  For `1 ≤ N < M`, `θ : Fin M → Θ`,
  measurable `G : Fin M → Set Y` such that every `y` lies in at most `N` of the `G j`, and
  `δ ≥ 0` with `ofReal δ ≤ ℓ (θ j) y` whenever `y ∉ G j`,
  `minimaxRisk ℓ P ≥ ofReal (δ (1 - (I.toReal + log 2) / log (M / N)))` with
  `I = TauCeti.mutualInfoUniform (P ∘ θ)`.
  With Duchi and Wainwright's `ρ` on the index set and `t ≥ 0`, take `G j` the estimates decoded
  within `ρ`-distance `t` of `j`; then `N` is their `N_t^max`. For `N = 1`, `G` pairwise disjoint,
  this is Fano's method for a general loss. For the squared metric loss, `M ≥ 2` and the open
  balls of radius `s ≥ 0` about `2s`-separated points as `G j`, it implies Tau Ceti's
  `TauCeti.minimaxRisk_ge_of_fano`, whose average divergence to a reference law is at least the
  mutual information (`TauCeti.mutualInfoUniform_le`).

*Proof route.* The mutual information is at most `log M`, hence finite
(`TauCeti.mutualInfoUniform_le_ofReal_log`). Let `P̄` be the uniform mixture of the `P (θ j)`, so
that `P (θ j) ≤ M • P̄` (`TauCeti.le_smul_uniformMixture`). Fix `κ`, put
`aⱼ = (κ ∘ₘ P (θ j)) (G j)`, `bⱼ = (κ ∘ₘ P̄) (G j)`, and let `ā`, `b̄` be their averages. On
`Fin M × Y` let `μ = U ⊗ₘ (j ↦ κ ∘ₘ P (θ j))` and `ν = U ⊗ₘ (j ↦ κ ∘ₘ P̄)` with `U` the uniform
law on `Fin M`. By `TauCeti.klDiv_compProd_right` (`Fin M` is countable),
`klDiv μ ν = M⁻¹ ∑ j, klDiv (κ ∘ₘ P (θ j)) (κ ∘ₘ P̄)`, which is at most `I` by Mathlib's
`klDiv_comp_right_le`. The event `E = {(j, y) | y ∈ G j}` is measurable with `μ E = ā` and
`ν E = b̄`, so `MeasureTheory.Measure.ofReal_klBin_le_klDiv` gives
`ofReal (TauCeti.klBin ā b̄) ≤ klDiv μ ν`. Since `∑ⱼ 1_{G j} ≤ N` pointwise, `b̄ ≤ N/M < 1`. If
`b̄ = 0`, then every `aⱼ ≤ M bⱼ = 0`, the average error `1 - ā` is `1`, and the bound, at most
`δ`, holds. Otherwise `0 < b̄ ≤ N/M`, and `TauCeti.neg_mul_log_sub_log_two_le_klBin` gives
`TauCeti.klBin ā b̄ ≥ -ā log b̄ - log 2 ≥ ā log (M/N) - log 2`. Hence
`ā ≤ (I + log 2) / log (M/N)`, as `log (M/N) > 0`.
The risk at `θ j` is at least `ofReal δ · (κ ∘ₘ P (θ j)) (G j)ᶜ` (the lower integral is monotone
and `ℓ (θ j) ≥ ofReal δ` on `(G j)ᶜ`), and the supremum is at least the average,
`ofReal (δ (1 - ā))`.

*Needs:* Mathlib `minimaxRisk`, `klDiv_comp_right_le`, `Measure.compProd`; Tau Ceti
`TauCeti.mutualInfoUniform`, `TauCeti.mutualInfoUniform_le_ofReal_log`,
`TauCeti.le_smul_uniformMixture`, `TauCeti.klDiv_compProd_right`, `TauCeti.klBin`,
`MeasureTheory.Measure.ofReal_klBin_le_klDiv`, `TauCeti.neg_mul_log_sub_log_two_le_klBin`.

**Checks.**

- `M = 4` mutually singular laws (Dirac masses at four points), `N = 1`: `I = log 4` and the
  bound is `δ (1 - (log 4 + log 2)/log 4) = -δ/2 ≤ 0`, consistent with exact recovery.
- `M = 4` identical laws and `N = 2`: `I = 0` and the bound is `δ (1 - log 2 / log 2) = 0`; with
  `N = 1` it is `δ/2`, and the estimator that picks one of the four indices at random has
  average error `3/4`.
- `δ ≥ 0` is needed: for `δ < 0` the hypothesis on `ℓ` is vacuous, while with `M = 4` Dirac laws
  and `N = 1` the factor is `-1/2`, so the bound would be `ofReal (-δ/2) > 0` for the loss `0`.
- `1 ≤ N` is the natural range: for `N = 0` every `G j` is empty and every risk is at least `δ`,
  and the right side is also `δ`, but only through the junk values `log (M/0) = log 0 = 0` and
  `x / 0 = 0`.

### 1.3 Fano's method with the chi-squared divergence

- **Chi-squared Fano** (`minimaxRisk_ge_of_chiSqDiv`; Guntuboyina, Example II.5, inequality (12),
  for the uniform prior and tests with values in the index set; proved here for general losses
  and kernels). For `M ≥ 1`, `θ : Fin M → Θ`, pairwise disjoint measurable `G : Fin M → Set Y`,
  `δ ≥ 0` with `ofReal δ ≤ ℓ (θ j) y` whenever `y ∉ G j`, and a probability measure `Q` with
  `chiSqDiv (P (θ j)) Q ≠ ∞` for every `j`,
  `minimaxRisk ℓ P ≥ ofReal (δ (1 - 1/M - √(∑ j, (chiSqDiv (P (θ j)) Q).toReal) / M))`.

*Proof route.* Fix `κ`, put `kⱼ x = (κ x) (G j)`, a measurable function with values in
`[0, 1]`, `fⱼ = dP (θ j)/dQ` (finite chi-squared divergence gives `P (θ j) ≪ Q`),
`aⱼ = ∫ kⱼ fⱼ dQ = (κ ∘ₘ P (θ j)) (G j)` and `bⱼ = ∫ kⱼ dQ`. Since `∫ fⱼ dQ = 1`, the chi-squared
divergence is `χⱼ = ∫ (fⱼ - 1)² dQ`, and Cauchy–Schwarz gives
`(aⱼ - bⱼ)² = (∫ kⱼ (fⱼ - 1) dQ)² ≤ ∫ kⱼ² dQ · χⱼ ≤ bⱼ χⱼ`. Summing,
`∑ⱼ aⱼ ≤ ∑ⱼ bⱼ + ∑ⱼ √(bⱼ χⱼ) ≤ ∑ⱼ bⱼ + √(∑ⱼ bⱼ) √(∑ⱼ χⱼ) ≤ 1 + √(∑ⱼ χⱼ)`, since
`∑ⱼ bⱼ = (κ ∘ₘ Q) (⋃ⱼ G j) ≤ 1` by disjointness. The average error is therefore at least
`1 - 1/M - √(∑ⱼ χⱼ)/M`, and the risks are bounded below as in 1.2.

*Needs:* Mathlib `minimaxRisk`, `Measure.rnDeriv`, `integral_mul_le_Lp_mul_Lq_of_nonneg`;
MathematicalStatisticsNonparametric §1.2.

**Checks.**

- `M` mutually singular laws and `Q` their uniform mixture: `dP j/dQ = M` on the support of
  `P j`, so `χⱼ = M - 1` and the bound is `δ (1 - 1/M - √(M - 1)/√M) ≤ 0`, consistent with exact
  recovery.
- Finiteness is needed: for `P 0 = δ₀`, `P 1 = δ₁`, `Q = δ₂` both divergences are `∞`, their
  `toReal` is the junk value `0`, and the bound would be `δ/2` for a problem with exact recovery.
- `M ≥ 1` is needed: for `M = 0` the right side is `ofReal (δ (1 - 0 - 0)) = ofReal δ`, since
  `1 / 0 = 0`, while a model with every loss `0` has minimax risk `0`.

### 1.4 Assouad's lemma with half-cube mixtures

- `cubeMixture P j b = (2^(m-1))⁻¹ • ∑_{ω j = b} P ω` (Conventions); there are `2^(m-1)` such
  vertices, so for probability measures it is a probability measure.
- **Sharp Assouad** (`minimaxRisk_ge_of_assouad_mixture`; Duchi, Lemma 8.5.2 and (8.5.2),
  pp. 195–196, for deterministic estimators; for kernels by the same argument). For
  `θ : (Fin m → Bool) → Θ`, a measurable `v : Y → (Fin m → Bool)` and a real `δ` with
  `ofReal (2δ · hammingDist (v y) ω) ≤ ℓ (θ ω) y` for all `ω` and `y`,
  `minimaxRisk ℓ P ≥ ofReal (δ ∑ j, (1 - tvDist P₊ⱼ P₋ⱼ / 2))`, where `P₊ⱼ` and `P₋ⱼ` are
  `cubeMixture (P ∘ θ) j true` and `cubeMixture (P ∘ θ) j false`. The mixture form implies the
  neighbour form of Tau Ceti's `TauCeti.assouad` (the Hamming loss, `v` the identity, `δ = 1/2`):
  pairing `ω` with the vertex that differs in coordinate `j` and using the convexity of `tvDist`
  gives `tvDist P₊ⱼ P₋ⱼ ≤ max` over neighbours.

*Proof route.* Fix `κ`. The supremum over the cube is at least the average
`2^(-m) ∑_ω ∫⁻ ℓ (θ ω) d(κ ∘ₘ P (θ ω)) ≥ 2δ ∑ⱼ 2^(-m) ∑_ω (κ ∘ₘ P (θ ω)) {y | v y j ≠ ω j}`,
splitting `hammingDist` into the coordinates (the sets are measurable since `v` is). Grouping
the vertices by `ω j`, the `j`-th term is
`½ ((κ ∘ₘ P₊ⱼ) Aⱼ + (κ ∘ₘ P₋ⱼ) Aⱼᶜ)` with `Aⱼ = {y | v y j = false}`. The half-cube mixtures are
probability measures, so this is `½ (1 - ((κ ∘ₘ P₋ⱼ) Aⱼ - (κ ∘ₘ P₊ⱼ) Aⱼ))`, at least
`½ (1 - tvDist P₊ⱼ P₋ⱼ / 2)` by `MeasureTheory.abs_measureReal_sub_le_tvDist_div_two`, the symmetry
`tvDist_comm` and `MeasureTheory.Measure.tvDist_comp_le` (a Markov kernel does not increase total
variation). At `m = 0` the sum is empty and the bound is `0`.

*Needs:* Mathlib `minimaxRisk`, `hammingDist`, `tvDist_comm`; Tau Ceti
`MeasureTheory.abs_measureReal_sub_le_tvDist_div_two`, `MeasureTheory.Measure.tvDist_comp_le`.

**Checks.**

- Sharpness: `P ω` constant, `Y` the cube, `v = id`, `ℓ (θ ω) y = hammingDist y ω`, so `δ = 1/2`:
  the bound is `m/2`, attained by the uniform law on the cube, whose expected Hamming distance to
  every vertex is `m/2`. The constant `2δ` in place of `δ` would claim `m`.
- `cubeMixture` for `m = 2`, `j = 0`, `b = true` averages the two vertices with first coordinate
  `true`, with weight `(2^1)⁻¹ = 1/2` each; the normalization `2^(-m)` would give mass `1/2`.

### Examples

- For `Y` a metric space and `ℓ θ y = ofReal (d (y, g θ)²)`, Le Cam's method for two points with
  `d (g θ₀, g θ₁) ≥ 2s` gives `s² (1 - tvDist/2)`, twice the constant of Tau Ceti's
  `TauCeti.minimaxRisk_ge_of_tvDist`, since `d(y, a)² + d(y, b)² ≥ d(a, b)²/2 ≥ 2s²`.

### Dependencies

Mathlib's decision theory, total variation and Kullback–Leibler divergence; Tau Ceti's chain rule
for the Kullback–Leibler divergence, binary divergence, total variation bounds, uniform mixture
and mutual information; §1.3 uses MathematicalStatisticsNonparametric §1.2.

## Layer 2: metric entropy

### 2.1 The global Fano method

- **Mutual information and metric entropy** (`mutualInfoUniform_pi_le_of_klCovering`; Duchi,
  Prop 8.7.1, p. 206, and Cor 8.7.2, p. 207, after Yang and Barron, for the uniform index). Let
  `P : Kernel Θ X` be a Markov kernel and `Pn` a model for samples of size `n` (Conventions). For
  `θ : Fin M → Θ`, probability measures `Q : Fin K → Measure X` and a real `ε` such that every
  `P (θ i)` has `klDiv (P (θ i)) (Q k) ≤ ofReal (ε²)` for some `k`,
  `TauCeti.mutualInfoUniform (Pn ∘ θ) ≤ ofReal (log K + n ε²)`. Only the `M` chosen laws need to be
  covered, not the whole model.

*Proof route.* For `M = 0` the information is `0⁻¹ · 0 = 0`; for `M ≥ 1` the covering hypothesis
makes `K ≥ 1`. Let `Qⁿ_k` be the product law
of `Q k` and `Q̄` the uniform mixture of the `Qⁿ_k`. By `TauCeti.mutualInfoUniform_le`,
`TauCeti.mutualInfoUniform (Pn ∘ θ) ≤ M⁻¹ ∑ᵢ klDiv (Pn (θ i)) Q̄`. Take a probability measure `μ`
and `k` with `klDiv μ (Qⁿ_k) < ∞`, so that `μ ≪ Qⁿ_k`. As `Qⁿ_k ≤ K • Q̄`
(`TauCeti.le_smul_uniformMixture`), `llr Qⁿ_k Q̄ ≤ log K` almost everywhere for `Qⁿ_k`, hence for
`μ` (`TauCeti.ae_llr_le_log_of_le_smul`), and `μ ≪ Q̄`. The chain rule `TauCeti.llr_add_llr` gives
`llr μ Q̄ = llr μ Qⁿ_k + llr Qⁿ_k Q̄ ≤ llr μ Qⁿ_k + log K`, `μ`-almost everywhere; the right side
is `μ`-integrable, so `llr μ Q̄` is too (`TauCeti.integrable_llr_of_ae_le`), and integrating gives
`klDiv μ Q̄ ≤ klDiv μ (Qⁿ_k) + ofReal (log K)`. For `μ = Pn (θ i)` and the `k` of the hypothesis,
`klDiv (Pn (θ i)) (Qⁿ_k) = n · klDiv (P (θ i)) (Q k) ≤ ofReal (n ε²)`
(`MeasureTheory.Measure.klDiv_pi_const`). Averaging gives the bound. At `n = 0` the product laws
are Dirac masses and the information is `0 ≤ log K`.

*Needs:* Mathlib `klDiv`, `Measure.pi`; Tau Ceti `TauCeti.mutualInfoUniform`,
`TauCeti.mutualInfoUniform_le`, `TauCeti.le_smul_uniformMixture`,
`TauCeti.ae_llr_le_log_of_le_smul`, `TauCeti.llr_add_llr`, `TauCeti.integrable_llr_of_ae_le`,
`MeasureTheory.Measure.klDiv_pi_const`.

**Checks.**

- `K = 1` and `Q 0 = P (θ 0)` with all laws equal: the information is `0`, and the bound reads
  `0 ≤ log 1 + n · 0`.
- `M = 2` Dirac laws `δ₀`, `δ₁` on `Bool`, `K = 2`, `Q k = P (θ k)`: `ε = 0` is allowed and the
  bound `log 2 + n · 0` is attained, since the information of two mutually singular laws is
  `log 2` for every `n ≥ 1`.

### Examples

- Two laws `P (θ 0) = Ber(1/2)`, `P (θ 1) = Ber(1/4)` on `Bool` and the single reference
  `Q 0 = Ber(1/2)`: `ε²` may be `TauCeti.klBin (1/4) (1/2) = 0.13081`, and for `n = 1` the
  information, `0.0338`, is at most `log 1 + 0.13081`.
- With 1.2 for `N = 1` (pairwise disjoint sets meet the multiplicity bound `1`) and the
  monotonicity of `1 - (x + log 2)/log M` in `x` for `M ≥ 2`, the bound gives
  `minimaxRisk ℓ Pn ≥ ofReal (δ (1 - (log K + n ε² + log 2) / log M))` for pairwise disjoint
  measurable sets `G j` outside which `ℓ (θ j) ≥ ofReal δ`, `δ ≥ 0`. For fixed `M`, `K` and
  `ε > 0` it becomes vacuous once `log K + n ε² + log 2 ≥ log M`.

### Dependencies

Tau Ceti's Kullback–Leibler divergence of products, chain rule for log-likelihood ratios, uniform
mixture and mutual information; the Examples use §1.2.

## Layer 3: three models

### 3.1 The Gaussian mean in `ℝ^d`

- **Gaussian location** (`gaussianMean_minimaxRisk`). For `d`, `n ≥ 1`, `v ≥ 0` and a model
  `P` on `EuclideanSpace ℝ (Fin d)` with `P θ = Measure.pi (fun _ ↦ multivariateGaussian θ (v • 1))`
  on `Fin n → EuclideanSpace ℝ (Fin d)`, the minimax risk for `ℓ θ y = ofReal (dist y θ ^ 2)`
  satisfies `ofReal (d v / (16 n)) ≤ minimaxRisk ℓ P ≤ ofReal (d v / n)`. Here `v • 1` is the
  covariance matrix, so `v` is the variance of each coordinate. (Proved here.) The upper value is
  the exact minimax risk: for `n = 1` and `v > 0` the matching lower bound `d v` is the
  Gaussian-shift minimax theorem of MathematicalStatisticsAsymptotic 7.5
  (`lintegral_multivariateGaussian_le_iSup_risk`, with information `v⁻¹ • 1`, `A = 1` and the
  loss `‖·‖²`), and for `n ≥ 2` it would follow after reducing the sample to its mean, which is
  not treated here.

*Proof route.* Upper bound: the sample mean `x̄` is a measurable map, `Kernel.deterministic` of
it is a Markov kernel, and its risk at every `θ` is `E ‖x̄ - θ‖² = ∑` over the `d` coordinates of
the variance `v/n` of a mean of `n` independent `N(0, v)` variables. Lower bound: for `v = 0` it
is `0`. For `v > 0` let `h = √(v / (4n))` and `θ ω = (h (2 ω_c - 1))_c`, so that
`dist (θ ω) (θ ω')² = 4h² · hammingDist ω ω'`. `TauCeti.minimaxRisk_ge_of_assouad` (with
`ι = Fin d`, `g = id`, `c = 4h²`) gives `ofReal ((c/8) d · min (1 - tvDist/2))` over neighbours. For
neighbours, `klDiv (P (θ ω)) (P (θ ω')) = n · (2h)² / (2v) = 1/2` by
`MeasureTheory.Measure.klDiv_pi_const` and `TauCeti.klDiv_multivariateGaussian`, and Pinsker
(`TauCeti.etvDist_sq_le_two_mul_klDiv`) gives `tvDist² ≤ 1`, so `1 - tvDist/2 ≥ 1/2`. The bound is
`(h²/2) d (1/2) = d v / (16 n)`.

*Needs:* Mathlib `multivariateGaussian`, `Measure.pi`, `Kernel.deterministic`, `minimaxRisk`;
Tau Ceti `TauCeti.etvDist_sq_le_two_mul_klDiv`, `MeasureTheory.Measure.klDiv_pi_const`,
`TauCeti.klDiv_multivariateGaussian`, `TauCeti.minimaxRisk_ge_of_assouad`.

**Checks.**

- `d = 1`, `n = 1`, `v = 1`: the bounds are `1/16 ≤ minimaxRisk ≤ 1`.
- `d = 0`: the space is a point, every risk is `0`, and both bounds are `0`.
- `n ≥ 1` is needed for the upper bound: with no observation the risk of every estimator is
  unbounded in `θ` for `d ≥ 1` and `v` arbitrary, so the minimax risk is `∞`, while
  `d v / 0 = 0`.

### 3.2 Learning a law on `k` points in `ℓ¹`

- **Discrete distributions** (`categorical_minimaxRisk_l1`; the upper bound is Canonne, first proof
  of Thm 1, pp. 1–2; the lower bound is proved here). For `2 ≤ k ≤ n` and a model `P` on the simplex
  `StdSimplex ℝ≥0 (Fin k)` with `P p = Measure.pi (fun _ ↦ categoricalMeasure p)` on
  `Fin n → Fin k`, the minimax risk for the loss `ℓ p y = ofReal (∑ i, |y i - p i|)` on estimates
  `y : Fin k → ℝ` (the full `ℓ¹` distance, twice the total variation of two laws) satisfies
  `ofReal (√(k/n) / 32) ≤ minimaxRisk ℓ P ≤ ofReal (√(k/n))`.

*Proof route.* Upper bound: the empirical frequencies `p̂ i = #{t | x t = i} / n` have
`E |p̂ i - p i| ≤ √(p i (1 - p i)/n)` (Cauchy–Schwarz and the binomial variance), and
`∑ᵢ √(p i / n) ≤ √(k/n)` by Cauchy–Schwarz and `∑ p i = 1`. Lower bound: let `m = ⌊k/2⌋ ≥ k/4`,
`η = √(m/(2n))/2 ≤ 1/2` (as `m ≤ n/2`), and for `ω : Fin m → Bool` let `p_ω` put mass
`(1 + η)/(2m)` on point `2c` and `(1 - η)/(2m)` on point `2c + 1` when `ω c = true`, the two masses
exchanged when `ω c = false`, and mass `0` on a last point when `k` is odd. With
`v y c = decide (y (2c + 1) < y (2c))`, the two terms of the loss at a pair with `v y c ≠ ω c`
add up to at least `|p (2c) - p (2c + 1)| = η/m`, so `ℓ (p_ω) y ≥ (η/m) · hammingDist (v y) ω`:
1.4 applies with `δ = η/(2m)`. For neighbours `ω`, `ω'`,
`klDiv (p_ω) (p_ω') = (η/m) log ((1 + η)/(1 - η)) ≤ 4η²/m` for `η ≤ 1/2`, so for samples the
divergence is at most `4nη²/m = 1/2` (`TauCeti.klDiv_eq_sum_klFun_singleton` and
`MeasureTheory.Measure.klDiv_pi_const`) and Pinsker gives `tvDist ≤ 1`. For odd `k` the last
point has mass `0` under every `p_ω`, where the finite formula does not apply: the laws are images
of laws on the first `2m` points, all of positive mass, under the inclusion, and Mathlib's
`klDiv_map_le` bounds their divergence by that of the preimages. By convexity of `tvDist`
(`MeasureTheory.etvDist_eq_two_mul_iSup_sub`, a supremum of affine functions of the pair of
laws) and the pairing of each vertex with its neighbour in coordinate `c`, every half-cube pair
has `tvDist ≤ 1`. Hence the risk is at least `δ m (1 - 1/2) = η/4 = √(m/(2n))/8 ≥ √(k/n)/(16√2)`,
which exceeds `√(k/n)/32`.

*Needs:* §1.4; Mathlib `klDiv_map_le`; Tau Ceti `TauCeti.Probability.categoricalMeasure`,
`TauCeti.klDiv_eq_sum_klFun_singleton`, `TauCeti.etvDist_sq_le_two_mul_klDiv`,
`MeasureTheory.etvDist_eq_two_mul_iSup_sub`, `MeasureTheory.Measure.klDiv_pi_const`.

**Checks.**

- `(η/m) log ((1 + η)/(1 - η)) ≤ 4η²/m` at `m = 1`: `0.02007 ≤ 0.04` at `η = 1/10`,
  `0.12771 ≤ 0.25` at `η = 1/4`, `0.54931 ≤ 1` at `η = 1/2`.
- `k = n = 3`, `p` uniform: the empirical frequencies have expected `ℓ¹` error `16/27 ≤ 1`, and
  for `k = n = 2` their worst case over `p` is about `0.5925 ≤ 1`, both above `1/32`.
- `k ≥ 2` is needed: for `k = 1` the simplex is a point, the minimax risk is `0`, while
  `√(1/n)/32 > 0`.

### 3.3 The uniform location model

- **Uniform location** (`uniformLocation_minimaxRisk`; proved here). For `n ≥ 1` and a model `P`
  on `ℝ` with `P θ = Measure.pi (fun _ ↦ volume.restrict (Icc θ (θ + 1)))` on `Fin n → ℝ`, the
  minimax risk for `ℓ θ y = ofReal ((y - θ)²)` satisfies
  `ofReal (1 / (32 n²)) ≤ minimaxRisk ℓ P ≤ ofReal (1 / (2 (n + 1)(n + 2)))`.

*Proof route.* Upper bound: the estimator `T x = (min x + max x - 1)/2` is measurable, and under
`θ` the pair `(min x - θ, max x - θ)` has the law of the extremes of `n` independent uniform
variables on `[0, 1]`, with density `n (n - 1) (b - a)^(n-2)` on `0 ≤ a ≤ b ≤ 1` for `n ≥ 2`.
Their sum has mean `1` and variance `2 (n + 1) / ((n + 1)² (n + 2))`, so
`E (T - θ)² = 1 / (2 (n + 1)(n + 2))`; for `n = 1` it is the variance `1/12` of a uniform
variable. Lower bound: 1.1 with `a = b = 1`, `θ₀ = 0`, `θ₁ = h = 1/(2n)`: `y² + (y - h)² ≥ h²/2`,
so `δ = h²/4`. The minimum of the two product densities with respect to Lebesgue measure is the
indicator of `[h, 1]^n`, so by Scheffé's identity
(`MeasureTheory.integral_min_rnDeriv_eq_one_sub_tvDist_div_two`) the testing affinity is
`(1 - h)^n ≥ 1 - n h = 1/2` by Bernoulli's inequality, and the bound is
`h²/8 = 1/(32 n²)`.

*Needs:* §1.1; Mathlib `Measure.pi`, `volume`, `Kernel.deterministic`; Tau Ceti
`MeasureTheory.integral_min_rnDeriv_eq_one_sub_tvDist_div_two`.

**Checks.**

- The midrange risk `1/(2 (n + 1)(n + 2))` is `1/12`, `1/24`, `1/40`, `1/60` for `n = 1, 2, 3, 4`,
  recomputed from the joint density of the extremes; the lower bounds are `1/32`, `1/128`,
  `1/288`, `1/512`.
- The affinity: `(1 - 1/(2n))^n` is `1/2`, `9/16`, `125/216` for `n = 1, 2, 3`, each at least
  `1/2`.
- `n ≥ 1` is needed for the upper bound: with no observation the minimax risk is `∞`.

### Examples

- The rates: `1/n` for the Gaussian mean, `√(k/n)` for a discrete law in `ℓ¹`, and `1/n²` for the
  uniform location, whose support moves with the parameter.

### Dependencies

§3.2 uses §1.4 and §3.3 uses §1.1. Tau Ceti's Pinsker inequality, Kullback–Leibler formulas for
products, isotropic Gaussian laws and finite spaces, Assouad bound, Scheffé identity and
categorical laws.

## Scope and ownership

The roadmap is complete when Tau Ceti proves the four methods of Layer 1 for general losses and
randomized estimators, the global Fano bound of Layer 2, and the two-sided bounds for the three
models of Layer 3.

Already in the library or stated elsewhere, and used here, not restated:

- Mathlib owns the decision-theoretic vocabulary (`avgRisk`, `bayesRisk`, `minimaxRisk`), the
  total variation distance `tvDist`, the Kullback–Leibler divergence and its data processing
  inequality for kernels, the Hamming distance and multivariate Gaussian laws.
- Tau Ceti owns Pinsker's inequality, the convexity of the Kullback–Leibler divergence in its
  first argument, the chain rule for composition-products, the finite formula for the divergence,
  its tensorization over products and its value between isotropic Gaussian laws, the binary
  divergence, Scheffé's identity, and categorical laws. Its minimax files
  (`TauCeti/Statistics/Minimax/`) prove the reduction of estimation to testing, Le Cam's
  two-point bounds, Fano's inequality with the uniform mixture, the mutual information of a
  uniform index and the compensation identity, Assouad's lemma in its neighbour and metric forms,
  and their corollaries for `minimaxRisk` under squared metric loss
  (`TauCeti.minimaxRisk_ge_of_tvDist`, `TauCeti.minimaxRisk_ge_of_fano`,
  `TauCeti.minimaxRisk_ge_of_assouad`). This roadmap states only the forms the library lacks:
  general losses, mixtures, multiplicity `N > 1`, the chi-squared form, metric entropy, and the
  three models with two-sided constants.
- MathematicalStatisticsNonparametric states the chi-squared divergence (its 1.2), which this
  roadmap copies, and the normal-mean example `1/(16n)` for `d = 1` (its Layer 2 examples).
- MathematicalStatisticsHighDimensional owns the sparse minimax rates; StatisticalLearningTheory
  owns the PAC sample-complexity lower bounds and the minimax rates of private mean estimation;
  MultiArmedBandits and BestArmIdentification own the bandit lower bounds;
  MathematicalStatisticsAsymptotic owns the local asymptotic minimax theorem, Anderson's lemma and
  the minimax theorem for one observation of the Gaussian shift (its 7.5, cited in 3.1);
  MathematicalStatisticsFoundations owns the minimax estimator of a binomial proportion.

Not treated here: continuum Fano inequalities, Birgé's lemma, Fano's inequality for random
variables, interactive and sequential data, local privacy, the exact minimax risk of the
Gaussian mean from `n ≥ 2` observations (the reduction to the sample mean), upper bounds by
metric entropy (Le Cam–Birgé estimators), and functional estimation by fuzzy hypotheses.

Related formal work outside Tau Ceti, none of it used here:

- The Causalean library of the CausalSmith project (Jiyuan Tan; `Causalean/Stat/Minimax/`) proves,
  for deterministic measurable estimators, Le Cam's two-point bound and Fano's average-error bound
  for parameters in a metric space, Tsybakov's form of Fano's method, Assouad's lemma in its
  neighbour form, the Bretagnolle–Huber inequality, a two-point testing bound from a
  chi-squared budget, the compensation identity for the mutual information of a uniform index,
  and squared-loss minimax bounds from two fuzzy hypotheses (priors concentrated near two
  values, with close predictive mixtures). Its two-fuzzy-hypotheses bound is the squared-loss,
  general-prior relative of 1.1; it has no list or chi-squared form of Fano's method for many
  hypotheses, no half-cube mixtures and no covering bound.
- Meta's atlas-lean (`MathlibExt/Probability/Statistics/`) proves Le Cam's two-point bound and
  Assouad's lemma for Mathlib's `minimaxRisk`, with randomized estimators and a loss
  `ℓ : Θ → Θ → [0, ∞]` satisfying `ℓ θ₀ θ₁ ≤ α (ℓ θ₀ t + ℓ θ₁ t)`; its two-point bound
  `ℓ θ₀ θ₁ (1 - TV)/(2α)`, with its `TV` equal to `tvDist / 2`, is the case `a = b = 1`, `Y = Θ`
  of 1.1. Its
  `MathlibExt/Probability/LearningTheory/` has two-point and Fano bounds for probability mass
  functions on finite types, and `empFreq_l1_expectation`, the bound `√(k/n)` for the expected
  `ℓ¹` error of the empirical frequencies, written as a finite sum: the estimate behind the upper
  bound of 3.2, not stated there for `minimaxRisk`.
- B. Braams' lean-CKSD (`CKSD/Nonparametric/LowerBounds/`) proves Le Cam's two-point bound, Fano's
  inequality, Assouad's lemma, a Hamming packing and Gaussian divergence bounds, for
  deterministic estimators.

The only definitions here are the copied chi-squared divergence and this roadmap's own
`cubeMixture`, which none of these developments has.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.minimaxRisk ℓ P` (`Mathlib/Probability/Decision/Risk/Defs.lean`):
  `⨅ (κ : Kernel 𝓧 𝓨) (_ : IsMarkovKernel κ), ⨆ θ, ∫⁻ y, ℓ θ y ∂((κ ∘ₘ P) θ)`, for
  `ℓ : Θ → 𝓨 → ℝ≥0∞`, `P : Kernel Θ 𝓧`.
- `MeasureTheory.tvDist μ ν` (`Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`): the
  `toReal` of `etvDist`, in `[0, 2]` for probability measures; `tvDist_comm`.
- `InformationTheory.klDiv`; `InformationTheory.klDiv_comp_right_le`
  (`Mathlib/InformationTheory/KullbackLeibler/DataProcessing.lean`):
  `klDiv (κ ∘ₘ μ) (κ ∘ₘ ν) ≤ klDiv μ ν` for a Markov kernel `κ`.
- `ProbabilityTheory.multivariateGaussian μ S`
  (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`), a Gaussian law for positive
  semidefinite `S`.
- `MeasureTheory.Measure.pi`, `ProbabilityTheory.Kernel.deterministic`, `hammingDist`,
  `MeasureTheory.Measure.bind`, `MeasureTheory.Measure.compProd`,
  `MeasureTheory.lintegral_add_left`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`,
  `InformationTheory.klDiv_map_le`.

### From Tau Ceti

- `TauCeti.etvDist_sq_le_two_mul_klDiv`
  (`TauCeti/InformationTheory/KullbackLeibler/Pinsker.lean`): for probability measures,
  `etvDist μ ν ^ 2 ≤ 2 * klDiv μ ν`.
- `TauCeti.klDiv_compProd_right` (`TauCeti/InformationTheory/KullbackLeibler/ChainRule.lean`):
  for a finite measure `μ`, finite kernels `κ`, `η` and
  `[MeasurableSpace.CountableOrCountablyGenerated α β]`,
  `klDiv (μ ⊗ₘ κ) (μ ⊗ₘ η) = ∫⁻ a, klDiv (κ a) (η a) ∂μ`.
- `TauCeti.klDiv_eq_sum_klFun_singleton`
  (`TauCeti/InformationTheory/KullbackLeibler/Finite.lean`): the divergence of finite measures
  on a finite space as a sum over points.
- `MeasureTheory.etvDist_eq_two_mul_iSup_sub`
  (`TauCeti/MeasureTheory/Measure/TotalVariation/Basic.lean`): for finite measures of equal mass,
  `etvDist μ ν = 2 * ⨆ A measurable, μ A - ν A`;
  `MeasureTheory.tvDist_eq_two_mul_measureReal_univ_sub_inf` (same file): for a finite measure
  `μ` and a measure `ν` of the same mass, `tvDist μ ν = 2 * (μ.real univ - (μ ⊓ ν).real univ)`;
  `MeasureTheory.abs_measureReal_sub_le_tvDist_div_two` (same file): for such `μ`, `ν` and every
  set `s`, `|μ.real s - ν.real s| ≤ tvDist μ ν / 2`.
- `MeasureTheory.integral_min_rnDeriv_eq_one_sub_tvDist_div_two`
  (`TauCeti/MeasureTheory/Measure/TotalVariation/RNDeriv.lean`): for probability measures `P`,
  `Q` and a σ-finite `μ` with `P ≪ μ`, `Q ≪ μ`,
  `∫ x, min (dP/dμ x).toReal (dQ/dμ x).toReal ∂μ = 1 - tvDist P Q / 2`.
- `MeasureTheory.Measure.tvDist_comp_le`
  (`TauCeti/Probability/Kernel/Composition/TotalVariation.lean`): for a Markov kernel `κ`,
  `tvDist (κ ∘ₘ μ) (κ ∘ₘ ν) ≤ tvDist μ ν`.
- `TauCeti.klBin` (`TauCeti/InformationTheory/KullbackLeibler/Bernoulli.lean`):
  `klBin a b = a log (a/b) + (1 - a) log ((1 - a)/(1 - b))`;
  `TauCeti.neg_mul_log_sub_log_two_le_klBin` (same file): `-(a log b) - log 2 ≤ klBin a b` for
  `a, b ∈ [0, 1]`; `MeasureTheory.Measure.ofReal_klBin_le_klDiv` (same file): for probability
  measures and any set `A`, `ofReal (klBin (P.real A) (Q.real A)) ≤ klDiv P Q`.
- `MeasureTheory.Measure.klDiv_pi_const` (`TauCeti/InformationTheory/KullbackLeibler/Pi.lean`):
  for probability measures, `klDiv (P^n) (Q^n) = n * klDiv P Q`, with `P^n` the product
  `Measure.pi fun _ : Fin n ↦ P`.
- `TauCeti.klDiv_multivariateGaussian`
  (`TauCeti/InformationTheory/KullbackLeibler/Gaussian.lean`): for `v > 0`,
  `klDiv (multivariateGaussian a (v • 1)) (multivariateGaussian b (v • 1)) =
  ofReal (‖a - b‖ ^ 2 / (2 v))`.
- `TauCeti.ae_llr_le_log_of_le_smul`, `TauCeti.integrable_llr_of_ae_le`
  (`TauCeti/InformationTheory/KullbackLeibler/Basic.lean`): for σ-finite `ν` and `μ ≤ c • ν`,
  `llr μ ν ≤ log c` `μ`-almost everywhere; for finite `μ ≪ ν`, `llr μ ν` is `μ`-integrable when
  it is bounded above `μ`-almost everywhere by a `μ`-integrable function.
- `TauCeti.llr_add_llr` (`TauCeti/InformationTheory/KullbackLeibler/ChangeOfReference.lean`): for
  σ-finite measures with `γ ≪ π` and `γ ≪ R`, `llr γ π + llr π R = llr γ R`, `γ`-almost
  everywhere.
- `TauCeti.uniformMixture`, `TauCeti.mutualInfoUniform`
  (`TauCeti/Statistics/Minimax/Fano.lean`): `M⁻¹ • ∑ j, P j` and
  `M⁻¹ * ∑ j, klDiv (P j) (TauCeti.uniformMixture P)`; `TauCeti.le_smul_uniformMixture`:
  `P j ≤ M • TauCeti.uniformMixture P`; `TauCeti.mutualInfoUniform_le_ofReal_log`: for
  probability measures, `mutualInfoUniform P ≤ ofReal (log M)`; `TauCeti.mutualInfoUniform_le`: for
  probability measures `P j` and `Q`, `mutualInfoUniform P ≤ M⁻¹ * ∑ j, klDiv (P j) Q`.
- `TauCeti.minimaxRisk_ge_of_assouad` (`TauCeti/Statistics/Minimax/Assouad.lean`): for a Markov
  kernel `P`, `g : Θ → Y` into a pseudometric space with its Borel σ-algebra,
  `θ : (ι → Bool) → Θ` over a finite type `ι` and a real `c` with
  `c · hammingDist ω ω' ≤ dist (g (θ ω)) (g (θ ω'))²`, `minimaxRisk` of the squared-distance loss
  is at least `ofReal (c/8 · card ι · ⨅ neighbours, (1 - tvDist/2))`.
- `TauCeti.Probability.categoricalMeasure`
  (`TauCeti/Probability/Distributions/Categorical/Basic.lean`) on `StdSimplex ℝ≥0 ι`, with the
  measurable structure `Convexity.StdSimplex.instMeasurableSpace`
  (`TauCeti/MeasureTheory/MeasurableSpace/StdSimplex.lean`).

### From TauCetiRoadmap.MathematicalStatisticsNonparametric

- 1.2 `chiSqDiv`: copied verbatim.

## References

- C. L. Canonne, *A short note on learning discrete distributions*, arXiv:2002.11457v3, 2020.
- J. C. Duchi, *Lecture Notes on Statistics and Information Theory*, version of December 6,
  2023, Stanford University (Stats 311).
- J. C. Duchi and M. J. Wainwright, *Distance-based and continuum Fano inequalities with
  applications to statistical estimation*, arXiv:1311.2669v2, 2013.
- A. Guntuboyina, *Lower bounds for the minimax risk using f-divergences, and applications*,
  IEEE Transactions on Information Theory 57 (2011), 2386–2399; numbering of arXiv:1002.0042v2.
- Y. Yang and A. Barron, *Information-theoretic determination of minimax rates of convergence*,
  Annals of Statistics 27 (1999), 1564–1599.
