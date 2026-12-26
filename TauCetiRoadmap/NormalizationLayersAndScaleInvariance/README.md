# Roadmap: normalization layers and scale invariance

**Summary.** Batch normalization and layer normalization apply one map to a vector `x` of `ℝⁿ`:
subtract the empirical mean `μ(x)` from every coordinate and divide by `√(σ²(x) + ε)`, where
`σ²(x)` is the empirical variance (division by `n`) and `ε` is a fixed constant. Batch
normalization applies it to the values of one feature across a batch, layer normalization to the
features of one example. RMS normalization divides `x` by `√(‖x‖²/n + ε)` without centring. This
roadmap studies the two maps on Euclidean space as functions of their input, wherever the
quantity under the square root is positive, and the scale-invariant losses they produce.

Its headline theorems are these.

- The Jacobian of the standardization map at `x` is `s` times a projection plus a multiple of
  a projection of rank at most one: `s (P + ε/(σ² + ε) · Q)`, where `s = (σ² + ε)^(−1/2)`, `P` is
  the orthogonal projection onto the complement of the span of the all-ones vector and the
  output, and `Q` is the projection onto the line of the output. Its rank is `n − 2` when `ε = 0`
  and `n − 1` otherwise (`0` when `n = 0`). The Jacobian of RMS normalization has the same shape
  with the input in place of the output.
- For a loss `L` differentiable at the output `z` of the layer `x ↦ γ N_ε(x) + β 1`, the squared
  norm of the gradient through the layer is `γ² s²` times
  `‖g‖² − ⟨1, g⟩²/n − (2 − ‖x̂‖²/n) ⟨x̂, g⟩²/n`, where `g = ∇L(z)` and `x̂` is the output of the standardization map. At `ε = 0`
  this is the bound of Santurkar, Tsipras, Ilyas and Madry, with equality.
- For `ε > 0` both maps are `ε^(−1/2)`-Lipschitz for the Euclidean norm, with strict inequality
  between distinct points. No smaller constant works when `n ≥ 2` (standardization) or
  `n ≥ 1` (RMS normalization).
- If a function `F` on a real Hilbert space satisfies `F(c w) = F(w)` for all `c > 0` and is
  differentiable at every nonzero point, gradient descent on `F` from a nonzero point, with any
  real step sizes `η_t`, never reaches zero, the squared norm of the iterate grows
  by `η_t² ‖∇F(w_t)‖²` at each step, and the direction `w_t/‖w_t‖` follows projected gradient
  descent on the unit sphere with step `η_t/‖w_t‖²` (Arora, Li and Lyu).

The derivatives use Mathlib's Fréchet derivative and gradient, orthogonal projections and the
mean value inequality. The scale-invariant losses come from the rescaling identities of both
maps. The roadmap is a neighbour of RobustnessCertificates, which bounds Lipschitz
constants of fully connected layers, and of FirstOrderOptimization, which analyses gradient
methods.

Layer 1 defines the maps and proves the derivative formula, the norm of the output with
Samuelson's bound, and the invariance identities. Layer 2 proves the projection form, the
gradient identity and the Lipschitz constants. Layer 3 treats scale-invariant functions and
gradient descent on them.

## Conventions

- `n : ℕ` and vectors live in `EuclideanSpace ℝ (Fin n)`, with the Euclidean norm and inner
  product `⟨·,·⟩`. `1` is the all-ones vector `ones n`, so `⟨1, g⟩ = g₁ + ⋯ + gₙ` and
  `‖1‖² = n`.
- `μ(x) = (x₁ + ⋯ + xₙ)/n` and `σ²(x) = ((x₁ − μ)² + ⋯ + (xₙ − μ)²)/n`, both `0` when `n = 0`.
- `N_ε(x)ᵢ = (xᵢ − μ(x))/√(σ²(x) + ε)` and `x̂ = N_ε(x)`; `s = (σ²(x) + ε)^(−1/2)`.
  `R_ε(x)ᵢ = xᵢ/√(‖x‖²/n + ε)` and `q = √(‖x‖²/n + ε)`.
- `ε` is any real number. The derivative statements assume `σ²(x) + ε > 0` (for `N_ε`) or
  `‖x‖²/n + ε > 0` (for `R_ε`). The Lipschitz statements assume `ε > 0`. At `ε = 0` the condition
  `σ²(x) > 0` says that `x` is not constant, which forces `n ≥ 2`.
- `P_V` is the orthogonal projection onto a subspace `V` (Mathlib `Submodule.starProjection`),
  `V⊥` its orthogonal complement and `ℝv` the line spanned by `v`.
- The learned affine part `γ x̂ + β 1` of a normalization layer appears only in 2.3.

## Layer 1: the standardization map and RMS normalization

### 1.1 Definitions

Define `ones n`, `empiricalMean x`, `empiricalVariance x`, `standardize ε x` and
`rmsNormalize ε x` as in the conventions. The mean `empiricalMean x` is Tau Ceti's
`TauCeti.empiricalMean id (fun i ↦ x i)`, the mean `TauCeti.finiteMean ℝ` of the coordinates of
`x` (`TauCeti.empiricalMean_eq_finiteMean`, `TauCeti.finiteMean_eq_inv_smul_sum`), and the
Lean file defines it so. The standardization map is the normalization step of batch
normalization (Ioffe–Szegedy, Algorithm 1, p. 3, over a batch) and of layer normalization
(Ba–Kiros–Hinton, §3, Eq. (3), over the units of a layer). The variance divides by `n`, not
`n − 1`, in both sources; Ioffe–Szegedy add `ε` to the variance, Ba–Kiros–Hinton's Eq. (3) has
no `ε`. RMS normalization is Zhang–Sennrich's Eq. (4) (p. 3) with `ε` added under the root, where
their Eq. (4) has none.

**Checks.**
- `n = 2`, `x = (0, 2)`, `ε = 0`: `μ = 1`, `σ² = 1`, `N_0(x) = (−1, 1)`. With the unbiased
  variance (division by `n − 1 = 1`) one would get `σ² = 2` and `(−1, 1)/√2` instead.
- `x = (3, 4)`, `ε = 0`: `‖x‖²/2 = 25/2` and `R_0(x) = (3, 4)/√(25/2)`, of squared norm `2 = n`.
- A constant vector `x = c 1` with `ε > 0` has `σ² = 0` and `N_ε(x) = 0`; with `ε = 0` the
  formula divides by `√0 = 0`, and the convention `t/0 = 0` again gives `0`.

### 1.2 The derivative of the standardization map

Prove `hasFDerivAt_standardize`: if `σ²(x) + ε > 0`, then `N_ε` has Fréchet derivative at `x`

    DN_ε(x) g = s (g − ⟨1, g⟩ 1 / n − ⟨x̂, g⟩ x̂ / n).

In coordinates, `∂x̂ᵢ/∂xⱼ = (s/n)(n δᵢⱼ − 1 − x̂ᵢ x̂ⱼ)`. This is Santurkar et al., Fact C.2, Eq.
(1) (p. 19), at `ε = 0`, and Kim–Papamakarios–Mnih, Appendix N (p. 24), with `ε` and a gain
vector. Route: write `N_ε(x) = r(x)⁻¹ (x − μ(x) 1)` with `r = √(σ² + ε)`. Centring is linear
with derivative `g ↦ g − ⟨1, g⟩ 1/n`. The variance has derivative `g ↦ (2/n)⟨x − μ1, g⟩`,
because the centred vector has coordinate sum `0`. Then `HasFDerivAt.sqrt` (using `r(x)² ≠ 0`),
`hasDerivAt_inv` and the product rule give
`DN g = r⁻¹(g − ⟨1,g⟩1/n) − r⁻³ (1/n) ⟨x − μ1, g⟩ (x − μ1)`, which is the display, since
`x − μ1 = r x̂`. For `n = 0` both sides are maps on the zero space.

Credit: the statement is proved, under the same hypothesis `σ²(x) + ε > 0` and with the same
formula, row by row on flattened `m × n` arrays in the repository lean-dojo/TorchLean
(`TorchLean/NN/Norm/RowNorm.lean`, `hasFDerivAt_nrm`, `nrmD_apply` and `hasFDerivAt_nrmVec`).
For `ε > 0` the formula is proved coordinate by coordinate on `Fin n → ℝ` in *Verified Deep
Learning with Lean 4* (repository brettkoonce/lean4-mlir), file
`LeanMlir/Proofs/Architectures/BatchNorm.lean`: `pdiv_bnNormalize` (the Jacobian entries) and
`bnVar_hasFDerivAt` (the derivative of the variance). There layer normalization is defined as
the same map, and `LeanMlir/Proofs/Architectures/LayerNorm.lean`, `layerNormHasVJP_correct`, is
its input-gradient statement.

*Needs:* Mathlib `HasFDerivAt.sqrt`, `hasDerivAt_inv`, `HasDerivAt.comp_hasFDerivAt`,
`HasFDerivAt.smul`.

### 1.3 The output: centring, norm and Samuelson's bound

Prove `standardize_sum_norm_sq_samuelson`: if `σ²(x) + ε > 0`, then

- the coordinates of `x̂` sum to `0`;
- `‖x̂‖² = n σ²/(σ² + ε)`;
- for every `i`, `x̂ᵢ² ≤ (n − 1) σ²/(σ² + ε)`, with equality exactly when the coordinates `xⱼ`,
  `j ≠ i`, are all equal.

At `ε = 0` the last item is Samuelson's inequality `(xᵢ − μ)² ≤ (n − 1) σ²` (Sharma, §1, p. 2,
Eqs. (1.2) and (1.3)). Sharma's identity (1.2) writes `σ²` as `(n − 1)/n` times the variance of
the other `n − 1` coordinates plus `(xᵢ − μ)²/(n − 1)`, so equality holds exactly when that
variance vanishes. Route: with `zⱼ = xⱼ − μ`, `Σ zⱼ = 0` and `Σ zⱼ² = n σ²` (definitions; both
trivial for `n = 0`); divide by `√(σ² + ε)`. For the bound with its equality case, let `n ≥ 2`.
Expanding the square with `Σ_{j≠i} zⱼ = −zᵢ` gives Sharma's identity in the form
`n ((n − 1) σ² − zᵢ²) = (n − 1) Σ_{j≠i} (zⱼ + zᵢ/(n − 1))²`. The right side is a sum of squares,
so `zᵢ² ≤ (n − 1) σ²`, with equality exactly when `zⱼ = −zᵢ/(n − 1)` for every `j ≠ i`
(`Finset.sum_eq_zero_iff_of_nonneg`). That holds exactly when the `xⱼ`, `j ≠ i`, are equal: if
they all equal `c`, then `(n − 1)(c − μ) = Σ_{j≠i} zⱼ = −zᵢ`. Divide by `σ² + ε > 0`. For `n = 1`,
`x̂ = 0`, the bound is `0` and the condition is empty.

Credit: the first two items are proved for `n ≥ 1` in the repository zariuq/MeTTapedia (the
first at `ε = 0`, `sum_exactLayerNormalize_eq_zero`; the second as
`stabilized_secondMoment_eq_variance_ratio`, files `LayerNormalizationBoundary.lean` and
`BatchNormalizationDependence.lean` under
`Mettapedia/MachineLearning/NeuralNetworks/Architecture/`).
The book proves the cruder bound `x̂ₖ² ≤ n` for `ε > 0`
(`LeanMlir/Proofs/Architectures/BatchNorm.lean`, `bnXhat_sq_le`). The inequality at `ε = 0`,
without the equality case, is proved for a family indexed by a `Finset` in the repository
PerAlexandersson/RealRooted (`RealRooted/LaguerreSamuelson.lean`,
`RealRooted.Samuelson.sq_sub_mean_le_finset`).

**Checks.**
- `n = 3`, `x = (0, 0, 3)`, `ε = 0`: `μ = 1`, `σ² = 2`, `x̂₃ = 2/√2`, so `x̂₃² = 2 = (n − 1)`:
  equality, and the other two coordinates are equal. For `x = (0, 1, 3)`: `μ = 4/3`,
  `σ² = 14/9`, `x̂₃² = (25/9)/(14/9) = 25/14 < 2`.

*Needs:* Mathlib `Finset.sum_eq_zero_iff_of_nonneg`.

### 1.4 Invariance under rescaling and shifts

Prove `standardize_rmsNormalize_smul`: for `a > 0`, real `b` and every `ε`,
`N_ε(a x + b 1) = N_{ε/a²}(x)` and `R_ε(a x) = R_{ε/a²}(x)`. In particular `N_0` is invariant
under every map `x ↦ a x + b 1` with `a > 0`, and `R_0` under `x ↦ a x` with `a > 0`. These are
the invariances of Ba–Kiros–Hinton, §5.1 (pp. 3–4) and Table 1 (p. 4), of Ioffe–Szegedy, §3.3 (p. 5), and
of Zhang–Sennrich, Eqs. (6)–(7) (p. 4). Route: `μ(a x + b 1) = a μ(x) + b` and
`σ²(a x + b 1) = a² σ²(x)`. By `Real.sqrt_mul'`, `√(a² σ² + ε) = a √(σ² + ε/a²)`, which holds even
when `σ² + ε/a² ≤ 0`. Cancel `a`; when the root is `0` both sides are `0` under `t/0 = 0`. The same
computation with `‖a x‖²/n + ε = a² (‖x‖²/n + ε/a²)` gives the RMS statement. Prior work: the
case `ε = 0` of the first identity is proved in zariuq/MeTTapedia
(`exactLayerNormalize_pos_scale`, `exactLayerNormalize_add_const`), and the second identity, row
by row on matrices, in MarkoKarbevski/skips_fix_gauges (`rmsNorm_smul_of_pos`, a private lemma
of `SkipsLean/Depth/ScaledSuffix.lean`).

**Checks.**
- `x = (0, 2)`, `ε = 1`: `N_1(x) = (−1, 1)/√2` but `N_1(2x) = (−2, 2)/√5`, so with `ε > 0` fixed
  the map is not scale-invariant; `N_{1/4}(x) = (−2, 2)/√5` agrees with the identity.
- `a = −1`: `N_0(−x) = −N_0(x)`, so the hypothesis `a > 0` cannot be dropped.

*Needs:* Mathlib `Real.sqrt_mul'`.

### Examples

- Layer normalization of one example and batch normalization of one feature over a batch are both
  `x ↦ γ N_ε(x) + β 1`, with `x` the vector of features or of batch values.
- Section 1.4 with `b = −μ(x)` shows `N_ε(x)` depends only on the centred vector.

### Dependencies

1.2, 1.3 and 1.4 rest on the definitions of 1.1 and on Mathlib calculus. 1.3 and 1.4 do not use
1.2.

## Layer 2: the Jacobians in projection form

### 2.1 Projection form and rank

Prove `fderiv_standardize_eq_starProjection`: if `σ²(x) + ε > 0`, then with
`K = span {1, x̂}`

    DN_ε(x) = s (P_{K⊥} + (ε/(σ² + ε)) P_{ℝx̂}),

and the range of `DN_ε(x)` has dimension `n − 2` if `ε = 0` and `n − 1` (natural-number
subtraction) if `ε ≠ 0`. So at `ε = 0`, `σ · DN_0(x)` is the orthogonal projection onto `K⊥`, with
kernel `K`; for `ε ≠ 0` the kernel is `ℝ1` and, when `x̂ ≠ 0`, `x̂` is an eigenvector with
eigenvalue `s ε/(σ² + ε)`. (Proved here.)

Route. By 1.3, `⟨1, x̂⟩ = 0` and `‖x̂‖²/n = ρ` with `ρ = σ²/(σ² + ε)`. For `n ≥ 1`,
`g ↦ ⟨1, g⟩1/n` is `P_{ℝ1}`. For `x̂ ≠ 0`, `g ↦ ⟨x̂, g⟩ x̂/n = ρ P_{ℝx̂} g`. For `x̂ = 0`, both
sides of that identity are `0` (then `σ² = 0` and `ρ = 0`). Since `1 ⊥ x̂`,
`P_K = P_{ℝ1} + P_{ℝx̂}`: the right side maps `g` into `K`, and `g` minus its image is orthogonal
to `1` and to `x̂` (`Submodule.eq_starProjection_of_mem_of_inner_eq_zero`). By
`Submodule.starProjection_orthogonal`, 1.2 becomes `s (P_{K⊥} + (1 − ρ) P_{ℝx̂})`, and
`1 − ρ = ε/(σ² + ε)`. Since `fderiv` agrees with any derivative, this is `fderiv`. For `n = 0`
everything is `0`. Rank: `K⊥` and `ℝx̂ ⊆ K` are orthogonal, so the range is `K⊥` when `ε = 0` or
`x̂ = 0`, and `K⊥ ⊕ ℝx̂` otherwise. `Submodule.finrank_add_finrank_orthogonal` gives
`dim K⊥ = n − dim K`. If `ε = 0`, then `σ² > 0`, so `x̂ ≠ 0` and `n ≥ 2`, `dim K = 2`, and the rank
is `n − 2`. If `ε ≠ 0` and `x̂ ≠ 0`, the rank is `(n − 2) + 1 = n − 1`, since `x̂ ≠ 0` forces
`n ≥ 2`. If `ε ≠ 0` and `x̂ = 0`, then `K = ℝ1` and the rank is `n − 1`, also when `n = 0`.

**Checks.**
- `n = 3`, `x = (0, 1, 2)`, `ε = 0`: `σ² = 2/3`, `x̂ = (−1, 0, 1)·√(3/2)`, `K⊥ = ℝ(1, −2, 1)`, and
  `DN_0(x) = (3/2)^(1/2) · (1/6) [[1, −2, 1], [−2, 4, −2], [1, −2, 1]]`, of rank `1`.
- `n = 2`, non-constant `x`, `ε = 0`: `K` is the whole plane and `DN_0(x) = 0`. Indeed
  `N_0(a, b) = (−1, 1)` whenever `a < b`.
- `n = 1`, `ε > 0`: `N_ε ≡ 0`, rank `0 = n − 1`.

*Needs:* 1.2, 1.3; Mathlib `Submodule.starProjection_orthogonal`,
`Submodule.finrank_add_finrank_orthogonal`, `Submodule.starProjection_singleton`,
`Submodule.eq_starProjection_of_mem_of_inner_eq_zero`.

### 2.2 The derivative of RMS normalization

Prove `hasFDerivAt_rmsNormalize`: if `q² = ‖x‖²/n + ε > 0`, then `R_ε` has Fréchet derivative

    DR_ε(x) = q⁻¹ (P_{(ℝx)⊥} + (ε/q²) P_{ℝx}),

that is `q⁻¹ (g − ⟨x, g⟩ x/(n q²))`. At `ε = 0` and `x ≠ 0` this is Zhang–Sennrich's matrix `R`
of Eq. (9) (p. 5), and `q · DR_0(x)` is the projection onto `(ℝx)⊥`. Route: `‖x‖²` has
derivative `2⟨x, ·⟩`, so as in 1.2 `DR g = q⁻¹ g − q⁻³ ⟨x, g⟩ x/n`. Split
`g = P_{(ℝx)⊥} g + P_{ℝx} g`; then `⟨x, g⟩ x/n = (‖x‖²/n) P_{ℝx} g`, and
`1 − ‖x‖²/(n q²) = ε/q²`. At `x = 0`,
`P_{ℝx} = 0` and `P_{(ℝx)⊥}` is the identity. (The case `ε ≠ 0` is not in the cited source; its
route is the one given here.) Prior work: the formula `q⁻¹ g − q⁻³ ⟨x, g⟩ x/n` is proved row by
row on matrices for `ε > 0`, and for `ε = 0` at rows `x ≠ 0`, in MarkoKarbevski/skips_fix_gauges
(`fderiv_rmsNorm_apply` in `SkipsLean/Depth/SuffixRMS.lean`, `fderiv_rmsNorm_zero_apply` in
`SkipsLean/Depth/SuffixZero.lean`); the projection form is not stated there.

**Checks.**
- `n = 1`, `ε > 0`: `R_ε(t) = t/√(t² + ε)` has derivative `ε/(t² + ε)^(3/2) = q⁻¹ · ε/q²`.

*Needs:* Mathlib `HasFDerivAt.sqrt`, `hasDerivAt_inv`, `HasFDerivAt.smul`,
`Submodule.starProjection_orthogonal`, `Submodule.starProjection_singleton`.

### 2.3 The gradient through a normalization layer

Prove `norm_sq_gradient_comp_standardize`. Let `σ²(x) + ε > 0`, `γ, β` real, and let `L` be
differentiable at `z = γ x̂ + β 1`, with `g = ∇L(z)`. Then

    ‖∇(y ↦ L(γ N_ε(y) + β 1))(x)‖² =
      γ²/(σ² + ε) · (‖g‖² − ⟨1, g⟩²/n − (2 − ‖x̂‖²/n) ⟨x̂, g⟩²/n).

Since `‖x̂‖²/n = σ²/(σ² + ε)`, for `ε ≥ 0` the factor `2 − ‖x̂‖²/n` is at least `1`. Hence
`‖∇(L ∘ (γ N_ε + β 1))(x)‖² ≤ γ²/(σ² + ε) · (‖g‖² − ⟨1, g⟩²/n − ⟨x̂, g⟩²/n)`, with equality
exactly when `γ = 0`, `ε = 0` or `⟨x̂, g⟩ = 0`. That inequality at `ε = 0` is Santurkar et al.,
Theorem 4.1 (p. 8; proof in App. C.2, p. 20, Eqs. (3)–(9), which in fact give equality).
(The case `ε ≠ 0` is not in the cited source; its route is the one given here.) Prior work: at
`ε = 0` and `n ≥ 1`, zariuq/MeTTapedia proves the identity for the vector
`(γ/σ)(g − ⟨1, g⟩1/n − ⟨x̂, g⟩x̂/n)`, written down as the pullback rather than derived as a
gradient (`exactBatchNorm_gradientPullback_normSq_eq`, file
`BatchNormalizationGradientProjection.lean`).

Route: by the chain rule (`HasFDerivAt.comp`) and 1.2, the derivative of the composite is
`γ DL(z) ∘ DN_ε(x)`. By 2.1, `DN_ε(x)` is a combination of orthogonal projections, hence
self-adjoint (`isSelfAdjoint_starProjection`). So the gradient is `γ DN_ε(x) g`
(`hasGradientAt_iff_hasFDerivAt`, `ContinuousLinearMap.adjoint_inner_left`). Put `u = x̂/√n`
(for `n ≥ 1`), `a = ⟨1, g⟩/n` and `b = ⟨u, g⟩`. Then `DN_ε(x) g = s (g − a 1 − b u)`, and with
`⟨1, u⟩ = 0`, `‖1‖² = n`, `‖u‖² = ρ`:
`‖g − a1 − bu‖² = ‖g‖² − 2a⟨1,g⟩ + a²n − 2b² + b²ρ = ‖g‖² − ⟨1,g⟩²/n − (2 − ρ) b²`, and
`b² = ⟨x̂, g⟩²/n`. Multiply by `γ² s²`. For `n = 0` both sides are `0`.

**Checks.**
- `n = 2`, `x = (0, 2)`, `ε = 0`, `γ = 1`, `β = 0`, `g = (1, 0)`: the right side is
  `1 − 1/2 − 1·(1/2) = 0`, matching `DN_0(x) = 0` from 2.1.
- `n = 3`, `x = (0, 1, 2)`, `ε = 1`, `γ = 1`, `g = (1, 0, 0)`: `σ² = 2/3`, `ρ = 2/5`,
  `x̂ = (−1, 0, 1)·(3/5)^(1/2)`, `⟨x̂, g⟩² = 3/5`. The right side is
  `(3/5)(1 − 1/3 − (8/5)(3/5)/3) = (3/5)(2/3 − 8/25) = 26/125`, and `‖DN_1(x) g‖²` computed from
  1.2 is the same.

*Needs:* 1.2, 2.1; Mathlib `HasFDerivAt.comp`, `isSelfAdjoint_starProjection`,
`hasGradientAt_iff_hasFDerivAt`, `ContinuousLinearMap.adjoint_inner_left`.

### 2.4 The Lipschitz constant of the standardization map

Prove `lipschitzWith_standardize`: for `ε > 0`, `N_ε` is `ε^(−1/2)`-Lipschitz on
`EuclideanSpace ℝ (Fin n)`. Moreover `‖N_ε(x) − N_ε(y)‖ < ε^(−1/2) ‖x − y‖` whenever `x ≠ y`, and
for `n ≥ 2`, `ε^(−1/2)` is the least Lipschitz constant. For `n ≤ 1`, `N_ε ≡ 0`. (Proved here.)

Route.
- *Operator norm.* By 2.1, `DN_ε(z) = s(z)(P_{K⊥} + ρ' P_{ℝẑ})` with `0 < ρ' = ε/(σ² + ε) ≤ 1`.
  Since `K⊥ ⊥ ℝẑ`, `‖(P_{K⊥} + ρ' P_{ℝẑ}) g‖² = ‖P_{K⊥} g‖² + ρ'² ‖P_{ℝẑ} g‖²`. As `ℝẑ ⊆ K`,
  `‖P_{ℝẑ} g‖ = ‖P_{ℝẑ} P_K g‖ ≤ ‖P_K g‖`, and `‖P_{K⊥} g‖² + ‖P_K g‖² = ‖g‖²`; so the sum is at
  most `‖g‖²`. So
  `‖DN_ε(z)‖ ≤ s(z) ≤ ε^(−1/2)` at every `z`. Further, `s(z) < ε^(−1/2)` exactly when `z` is not
  constant.
- *Lipschitz bound.* `lipschitzWith_of_nnNorm_fderiv_le`.
- *Strict inequality.* Let `x ≠ y`. If `y − x ∈ ℝ1`, then `N_ε(y) = N_ε(x)` by 1.4 (`a = 1`).
  Otherwise the segment `z_t = x + t(y − x)`, `0 ≤ t ≤ 1`, meets the line `ℝ1` of constant vectors
  for at most one `t`, since two such `t` would put `y − x` in `ℝ1`. The path `t ↦ N_ε(z_t)` has
  derivative `DN_ε(z_t)(y − x)`, continuous in `t` by the formula of 1.2. By
  `intervalIntegral.integral_eq_sub_of_hasDerivAt` and
  `intervalIntegral.norm_integral_le_integral_norm` and `intervalIntegral.integral_mono_on`,
  `‖N_ε(y) − N_ε(x)‖ ≤ ‖y − x‖ ∫₀¹ s(z_t) dt`. Here `t ↦ s(z_t)` is continuous, at most
  `ε^(−1/2)`, and strictly less at all but at most one `t`. So
  `intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt` gives
  `∫₀¹ s(z_t) dt < ε^(−1/2)`.
- *Least constant.* If `N_ε` is `K`-Lipschitz, `norm_fderiv_le_of_lipschitz` gives
  `‖DN_ε(0)‖ ≤ K`. At `0`, `x̂ = 0`, so `DN_ε(0) = ε^(−1/2) P_{(ℝ1)⊥}` by 2.1. For `n ≥ 2`,
  `(ℝ1)⊥ ≠ 0`, and `Submodule.norm_starProjection` gives norm `1`.
- *`n ≤ 1`.* Every vector is constant, so `x̂ = 0`.

**Checks.**
- At `ε = 0` there is no Lipschitz constant: for `n = 2`, `N_0(t, −t) = (1, −1)` for every
  `t > 0`, while `N_0(0, 0) = 0`.
- `n = 2`, `x = (0, 1)`, `ε = 3/10`: `σ² = 1/4`, and `‖DN_ε(x)‖ = s ε/(σ² + ε) = s · 6/11 < s`.
  Here `K⊥ = 0` and the bound `s(z)` is not attained. The operator norm `ε^(−1/2)` is reached
  only at constant vectors, and by the strict inequality no pair of points attains the ratio
  `ε^(−1/2)`: it is a supremum, approached by `x = 0` and `y = t v` with `v ⊥ 1` as `t → 0`.

*Needs:* 1.2, 1.4, 2.1; Mathlib `lipschitzWith_of_nnNorm_fderiv_le`,
`norm_fderiv_le_of_lipschitz`, `Submodule.norm_starProjection`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`,
`intervalIntegral.norm_integral_le_integral_norm`, `intervalIntegral.integral_mono_on`,
`intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt`,
`HasFDerivAt.comp_hasDerivAt`.

### 2.5 The Lipschitz constant of RMS normalization

Prove `lipschitzWith_rmsNormalize`: for `ε > 0`, `R_ε` is `ε^(−1/2)`-Lipschitz. Moreover
`‖R_ε(x) − R_ε(y)‖ < ε^(−1/2) ‖x − y‖` whenever `x ≠ y`, and for `n ≥ 1`, `ε^(−1/2)` is the least
Lipschitz constant. (Proved here.) Route: as in 2.4, from 2.2. `‖DR_ε(z)‖ ≤ q(z)⁻¹ ≤ ε^(−1/2)`,
since `0 < ε/q² ≤ 1`. For `n ≥ 1`, `q(z)⁻¹ < ε^(−1/2)` exactly when `z ≠ 0`, and a segment between
distinct points passes through `0` for at most one parameter. At `z = 0`,
`DR_ε(0) = ε^(−1/2) · id`, of norm `ε^(−1/2)` when `n ≥ 1`. For `n = 0` there are no distinct
points and every constant is a Lipschitz constant.

*Needs:* 2.2; the Mathlib declarations of 2.4.

### Examples

- The bound of 2.4 is a bound for the whole layer `x ↦ γ N_ε(x) + β 1`: it is
  `|γ| ε^(−1/2)`-Lipschitz.
- For `ε = 10⁻⁵` the constant `ε^(−1/2)` is about `316`. By 2.4 no smaller constant works for
  `n ≥ 2`: the derivative has this norm at every constant input.

### Dependencies

2.1 needs 1.2 and 1.3; 2.2 needs only Mathlib; 2.3 needs 1.2 and 2.1; 2.4 needs 1.2, 1.4 and 2.1;
2.5 needs 2.2.

## Layer 3: scale-invariant functions and gradient descent

### 3.1 Scale-invariant functions and their gradients

Define `ScaleInvariant F` for `F : E → ℝ` on a real vector space: `F (c • w) = F w` for all
`c > 0` and all `w` (Arora–Li–Lyu, Definition 2.1, p. 3).

Prove `ScaleInvariant.inner_gradient_self_eq_zero_and_gradient_smul`. Let `E` be a real Hilbert
space and `F` scale-invariant and differentiable at `w`. Then `⟨∇F(w), w⟩ = 0`, and
`∇F(c w) = c⁻¹ ∇F(w)` for every `c > 0`. These are Arora–Li–Lyu, Lemma 2.4(1) (p. 6) and
Lemma 2.2 (p. 4). The scaling law for a batch-normalized weight matrix is Ioffe–Szegedy, §3.3
(p. 5). Route: `t ↦ F(t w)` is constant on `t > 0`, a neighbourhood of `1`.
`HasFDerivAt.apply_self_eq_smul_of_eventuallyEq` with the constant function `1` gives
`DF(w) w = 0`, which is `⟨∇F(w), w⟩ = 0` (`hasGradientAt_iff_hasFDerivAt`). For the second claim,
`F = F ∘ (c⁻¹ •)` everywhere. By `HasFDerivAt.comp`, `F` is differentiable at `c w` with
`DF(c w) = c⁻¹ DF(w)`, so `∇F(c w) = c⁻¹ ∇F(w)`. Prior work: the first claim is proved in the
repository leonardopedro/timepiece (`BayesianTransformer.scaleInvariant_inner_grad_zero`, file
`BayesianTransformer/Analysis/ScaleInvariance.lean`); the scaling law is not.

**Checks.**
- `E = ℝ²`, `F(w) = w₁²/‖w‖²` for `w ≠ 0` and `F(0) = 0`. At `w = (1, 1)`,
  `∇F(w) = (2w₁w₂², −2w₁²w₂)/‖w‖⁴ = (1/2, −1/2)`, orthogonal to `w`; at `2w` it is `(1/4, −1/4)`.

*Needs:* Mathlib `HasFDerivAt.apply_self_eq_smul_of_eventuallyEq`, `HasFDerivAt.comp`,
`hasGradientAt_iff_hasFDerivAt`.

### 3.2 Gradient descent on a scale-invariant function

Prove `ScaleInvariant.gradientDescent`. Let `E` be a real Hilbert space and `F` scale-invariant
and differentiable at every nonzero point. Let `η_t` be real step sizes and
`w_{t+1} = w_t − η_t ∇F(w_t)` with `w_0 ≠ 0`. Put `v_t = w_t/‖w_t‖`. Then for every `t`:

- `w_t ≠ 0`;
- `‖w_{t+1}‖² = ‖w_t‖² + η_t² ‖∇F(w_t)‖² = ‖w_t‖² + (η_t²/‖w_t‖²) ‖∇F(v_t)‖²`;
- `v_{t+1} = Π(v_t − (η_t/‖w_t‖²) ∇F(v_t))`, where `Π(u) = u/‖u‖`.

This is Arora–Li–Lyu, Lemma 2.4(2) and Theorem 2.5 (p. 6), where `η_t/‖w_t‖²` is called the
effective learning rate. Route, by induction on `t`. Since `w_t ≠ 0`, `F` is differentiable at
`w_t`, and 3.1 gives `⟨w_t, ∇F(w_t)⟩ = 0`. Pythagoras (`norm_sub_sq_real`) gives the first
identity, so `‖w_{t+1}‖ ≥ ‖w_t‖ > 0`. 3.1 with `c = ‖w_t‖⁻¹` gives `∇F(v_t) = ‖w_t‖ ∇F(w_t)`, hence
the second identity, and `w_{t+1} = ‖w_t‖ (v_t − (η_t/‖w_t‖²) ∇F(v_t))`. Normalizing removes the
positive factor `‖w_t‖`.

*Needs:* 3.1; Mathlib `norm_sub_sq_real`.

### Examples

- *Normalized weights.* Let `A : E →ₗ[ℝ] EuclideanSpace ℝ (Fin n)` be linear, `ℓ` any real
  function on `EuclideanSpace ℝ (Fin n)`, and `ε` real. By 1.4,
  `w ↦ ℓ(N_{ε‖w‖²}(A w))` and `w ↦ ℓ(R_{ε‖w‖²}(A w))` are scale-invariant, since
  `ε‖c w‖²/c² = ε‖w‖²`. For `ε = 0` and `A w = (⟨w, u_b⟩)_b` over a batch `u_1, …, u_n`, the first
  is the loss of a batch-normalized neuron as a function of its weight vector (Ioffe–Szegedy,
  §3.3). For `ε > 0` it is the smoothed normalization of Arora–Li–Lyu, §2.4, Eq. (8), p. 5.
  By the Check of 1.4, the plain `N_ε` with fixed `ε > 0` does not give a scale-invariant loss.
- With constant steps `η_t = η`, the identity `‖w_{t+1}‖² = ‖w_t‖² + η_t² ‖∇F(w_t)‖²` of 3.2
  telescopes:
  `η² Σ_{t<T} ‖∇F(w_t)‖² = ‖w_T‖² − ‖w_0‖²`.

### Dependencies

3.1 needs only Mathlib; 3.2 needs 3.1. The Examples use 1.4.

## Scope and ownership

This roadmap owns the standardization map, RMS normalization and scale-invariant functions as
defined above. It owns their derivatives, projection structure, Lipschitz constants and invariance
identities, and the gradient-descent identities of 3.2. Nothing in Mathlib or Tau Ceti defines
these maps; Mathlib provides the calculus, the orthogonal projections and the local Euler identity
for homogeneous maps used in 3.1. Roadmaps on main do not treat normalization layers.

- RobustnessCertificates bounds Lipschitz constants of networks built from affine maps and
  slope-restricted activations. Normalization layers are not among its layers, and 2.4–2.5
  supply their constants.
- FirstOrderOptimization analyses gradient methods under smoothness. The convergence rates that
  Arora–Li–Lyu derive from 3.2 under smoothness on the sphere (their Theorems 3.1 and 4.2) are
  not treated here.
- Reverse-mode differentiation of general programs, and its cost, is the subject of
  NewtonTypeMethodsAndAlgorithmicDifferentiation (Layers 7–8); nothing of it is used here. A
  closed-form layer derivative such as 1.2 is a statement about one map and is not an instance of
  it; compositions of layers follow from the chain rule.
- EquivariantLayersAndConvolutionalNetworks treats equivariant linear layers and
  convolutional networks and has no normalization layers; the two roadmaps share no object.
- Not treated: running statistics at inference time (an affine map per channel), group and
  instance normalization (the same map on other slices of a tensor), weight normalization, and the
  Hessian bound of Santurkar et al., Theorem 4.2.

**Prior formalization.** Several public Lean repositories prove parts of this roadmap; nothing
here is taken from them, and the definitions above are this roadmap's own.

- *Verified Deep Learning with Lean 4* (repository brettkoonce/lean4-mlir, BSD-3-Clause) proves,
  on `Fin n → ℝ` with the sup norm and for `ε > 0`, the base layer of 1.2 and a weaker form of
  1.3, in `LeanMlir/Proofs/Architectures/BatchNorm.lean`: `pdiv_bnNormalize` (the Jacobian
  entries of the normalization step), `bnVar_hasFDerivAt` (the derivative of the variance),
  `bn_input_grad_correct` (the input gradient of the layer with its affine part) and
  `bnXhat_sq_le` (`x̂ₖ² ≤ n`). In `LeanMlir/Proofs/Architectures/LayerNorm.lean` layer
  normalization is defined as the same map, and `layerNormHasVJP_correct` is its input-gradient
  statement. `LeanMlir/Proofs/Float/BnInputBridge.lean`, `bnForward_input_close`, bounds the
  change of each output coordinate on bounded inputs, a cruder estimate than 2.4. The book has
  no projection form, no RMS normalization and no scale-invariance statement.
- lean-dojo/TorchLean (MIT) proves 1.2 as stated, row by row on flattened `m × n` arrays
  (`TorchLean/NN/Norm/RowNorm.lean`), together with coordinate bounds on the derivative and the
  second derivative of layer normalization for `ε > 0` (`TorchLean/NN/Norm/LayerNorm/Bounds.lean`,
  `Hessian.lean`); it has no projection form and no Lipschitz constant.
- zariuq/MeTTapedia (MIT) proves, for `n ≥ 1`, the first two items of 1.3 (the first at
  `ε = 0`), the case `ε = 0` of the standardization identity of 1.4, and the case `ε = 0` of
  the identity of 2.3 for the explicit pullback vector, files `LayerNormalizationBoundary.lean`,
  `BatchNormalizationDependence.lean` and `BatchNormalizationGradientProjection.lean` under
  `Mettapedia/MachineLearning/NeuralNetworks/Architecture/`.
- MarkoKarbevski/skips_fix_gauges (Apache-2.0) defines RMS normalization row by row on matrices
  (`SkipsLean/Basic/RMSNorm.lean`) and proves the RMS identity of 1.4 and the derivative formula
  of 2.2 for `ε > 0`, and for `ε = 0` at nonzero rows, without the projection form; it proves
  only local Lipschitz continuity.
- leonardopedro/timepiece (Apache-2.0) proves the first claim of 3.1,
  `⟨∇F(w), w⟩ = 0` (`BayesianTransformer/Analysis/ScaleInvariance.lean`).
- PerAlexandersson/RealRooted (Apache-2.0) proves Samuelson's inequality for multisets and
  `Finset`-indexed families (`RealRooted/LaguerreSamuelson.lean`,
  `RealRooted.Samuelson.sq_sub_mean_le_finset`), but not its equality case.
- Zetetic-Dhruv/transformer-learning-theory (Apache-2.0) proves, for its fixed constant
  `ε = 10⁻⁶`, that layer normalization with a bounded gain is Lipschitz for the sup distance with
  constant `(2√d + 2)/√ε` times the gain bound
  (`TLT_Proofs/Bridge/Lipschitz/LayerNormLipschitz.lean`, `layerNormCoord_lipschitz`); 2.4 gives
  the exact Euclidean constant for every `ε > 0`.
- TUMcps/CORALean (`src/CORALean/NN/Layers/Definitions/BatchNorm.lean`) defines batch
  normalization at inference time, with frozen statistics, as a per-channel affine map; that is a
  different map.

New here: the projection form and rank of 2.1, the projection form of 2.2 and the case `ε < 0`
of its hypothesis, the identity of 2.3 for every `ε` with its derivation as a gradient, the exact
Lipschitz constants of 2.4–2.5 with their optimality, the equality case of Samuelson's bound in
1.3, the scaling identity of 1.4 for the standardization map with `ε ≠ 0`, the scaling law of
3.1 and the gradient-descent identities of 3.2.

## Exact supplier contracts

### From Mathlib

- `HasFDerivAt.sqrt` (`Mathlib/Analysis/SpecialFunctions/Sqrt.lean`): a derivative of `√(f y)` at
  a point where `f x ≠ 0`.
- `hasDerivAt_inv` (`Mathlib/Analysis/Calculus/Deriv/Inv.lean`): derivative of `y ↦ y⁻¹` at
  `x ≠ 0`.
- `HasDerivAt.comp_hasFDerivAt` and `HasFDerivAt.comp_hasDerivAt`
  (`Mathlib/Analysis/Calculus/Deriv/Comp.lean`), `HasFDerivAt.comp`
  (`Mathlib/Analysis/Calculus/FDeriv/Comp.lean`) and `HasFDerivAt.smul`
  (`Mathlib/Analysis/Calculus/FDeriv/Mul.lean`): the chain and product rules.
- `HasFDerivAt.apply_self_eq_smul_of_eventuallyEq`
  (`Mathlib/Analysis/Calculus/LineDeriv/Basic.lean`): if `f (t • x) = w t • f x` for `t` near
  `1`, then `L x = w' • f x`.
- `hasGradientAt_iff_hasFDerivAt` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean`): the gradient
  is the Riesz representative of the derivative, in a complete real inner product space.
- `ContinuousLinearMap.adjoint_inner_left` (`Mathlib/Analysis/InnerProductSpace/Adjoint.lean`) and
  `isSelfAdjoint_starProjection` (same file): adjoints, and self-adjointness of projections.
- `Submodule.starProjection_orthogonal`, `Submodule.starProjection_singleton`,
  `Submodule.norm_starProjection`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`):
  `P_{U⊥} = id − P_U`, the projection onto a line, and `‖P_U‖ = 1` for `U ≠ ⊥`.
- `Submodule.finrank_add_finrank_orthogonal`
  (`Mathlib/Analysis/InnerProductSpace/Projection/FiniteDimensional.lean`): `dim U + dim U⊥ = n`.
- `lipschitzWith_of_nnNorm_fderiv_le` (`Mathlib/Analysis/Calculus/MeanValue.lean`) and
  `norm_fderiv_le_of_lipschitz` (`Mathlib/Analysis/Calculus/FDeriv/Basic.lean`).
- `intervalIntegral.integral_eq_sub_of_hasDerivAt`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`): the fundamental
  theorem of calculus for vector-valued functions.
- `intervalIntegral.norm_integral_le_integral_norm` and
  `intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`): the norm of an integral, and
  strict comparison of integrals of continuous functions on `[a, b]`.
- `Finset.sum_eq_zero_iff_of_nonneg` (`Mathlib/Algebra/Order/BigOperators/Group/Finset.lean`):
  a sum of nonnegative terms vanishes exactly when every term does.
- `Submodule.eq_starProjection_of_mem_of_inner_eq_zero`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`): `v ∈ K` with `u − v ⊥ K` is the
  projection of `u`.
- `intervalIntegral.integral_mono_on`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`): monotonicity of the integral.
- `Real.sqrt_mul'` (`Mathlib/Analysis/Real/Sqrt.lean`): `√(x y) = √x √y` for `0 ≤ y`.
- `norm_sub_sq_real` (`Mathlib/Analysis/InnerProductSpace/Basic.lean`):
  `‖x − y‖² = ‖x‖² − 2⟨x, y⟩ + ‖y‖²`.

### From Tau Ceti

- `TauCeti.finiteMean`, `TauCeti.finiteMean_eq_inv_smul_sum` and `TauCeti.finiteMean_of_isEmpty`
  (`TauCeti/Analysis/Convex/FiniteMean.lean`): the mean of a finite family,
  `(card ι)⁻¹ • Σ_i z i`, with value `0` on the empty family; `empiricalMean x` is this mean of
  the coordinates of `x`.
- `TauCeti.empiricalMean` and `TauCeti.empiricalMean_eq_finiteMean`
  (`TauCeti/Statistics/Samples/EmpiricalMean.lean`): the empirical mean
  `TauCeti.finiteMean ℝ (g ∘ z)` of a real function `g` over a sample `z : Fin n → Z`;
  `empiricalMean x` is `TauCeti.empiricalMean id (fun i ↦ x i)`.
- `TauCeti.sum_sub_finiteMean` (`TauCeti/Analysis/Convex/FiniteMean.lean`):
  `Σ_i (z i − finiteMean z) = 0`, the step "the centred vector has coordinate sum `0`" of 1.2
  and 1.3.

## References

- S. Ioffe and C. Szegedy, *Batch normalization: accelerating deep network training by reducing
  internal covariate shift*, ICML 2015; arXiv:1502.03167v3. Algorithm 1 (p. 3), §3.3 (p. 5).
- J. L. Ba, J. R. Kiros and G. E. Hinton, *Layer normalization*, arXiv:1607.06450v1 (2016). §3,
  Eq. (3) (p. 2); §5.1 (pp. 3–4) and Table 1 (p. 4).
- B. Zhang and R. Sennrich, *Root mean square layer normalization*, NeurIPS 2019;
  arXiv:1910.07467v1. Eq. (4) (p. 3), Eqs. (6)–(7) (p. 4), Eq. (9) (p. 5).
- S. Santurkar, D. Tsipras, A. Ilyas and A. Madry, *How does batch normalization help
  optimization?*, NeurIPS 2018; arXiv:1805.11604v5. Theorem 4.1 (p. 8), Fact C.2 (p. 19), App. C.2
  (p. 20).
- H. Kim, G. Papamakarios and A. Mnih, *The Lipschitz constant of self-attention*, ICML 2021;
  arXiv:2006.04710v2. Appendix N (p. 24).
- S. Arora, Z. Li and K. Lyu, *Theoretical analysis of auto rate-tuning by batch normalization*,
  arXiv:1812.03981v1 (2018). Definition 2.1 (p. 3), Lemma 2.2 (p. 4), §2.4 Eq. (8) (p. 5),
  Lemma 2.4 and Theorem 2.5 (p. 6).
- R. Sharma, *Remark on variance bounds*, arXiv:1704.06292v1 (2017). §1, p. 2, Eqs. (1.2)–(1.3), with
  Samuelson's inequality attributed to P. A. Samuelson, *How deviant can you be?*, J. Amer.
  Statist. Assoc. 63 (1968), no. 324, 1522–1525.
- B. Koonce, *Verified Deep Learning with Lean 4*, repository brettkoonce/lean4-mlir
  (BSD-3-Clause).
