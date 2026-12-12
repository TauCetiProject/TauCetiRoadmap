# Roadmap: analysis and optimality of block designs

**Summary.** A block design allocates `v` treatments to `n` experimental units grouped into
blocks; the count `n_{pl}` is the number of units of block `l` receiving treatment `p`, `r_p` and
`k_l` are the treatment and block totals, and the observations follow the additive model
`Y_u = τ_{t(u)} + γ_{β(u)} + ε_u` with fixed effects. Eliminating the blocks
leaves the information matrix `C = R − N K⁻¹ Nᵀ` and the adjusted treatment totals
`Q_p = ∑_{t(u) = p} (Y_u − Ȳ_{β(u)})`. This roadmap builds on that pair the analysis of any block
design and of balanced incomplete block designs, and the optimality of balanced designs. Errors
are uncorrelated with variance `σ²`, or Gaussian, `Y = μ + σZ` with `σ ≠ 0`.

The headline theorems are these.

- *The information matrix.* `C` is the Gram matrix of the treatment columns projected
  orthogonally to the blocks; the treatment parts of the least-squares fits are exactly the
  solutions of `C τ̂ = Q`; `∑ w_p τ_p` is estimable exactly when `w` is in the range of `C`; and
  the rank of `C` is `v` minus the number of components of the concurrence graph, so, for
  `v ≥ 1`, all contrasts are estimable exactly when that graph is connected.
- *The intrablock `F` test.* In a connected design with `v ≥ 2` and `ν = n − b − v + 1 ≥ 1`
  (`b` the number of blocks that occur), the treatment sum of squares adjusted for blocks, over
  `v − 1`, divided by the residual mean square has the noncentral `F` law with degrees `v − 1`,
  `ν` and noncentrality `τᵀ C τ / σ²`. For a balanced incomplete block design with parameters
  `(v, k, λ)` and `b` blocks, `C = (λv/k)(I − J/v)`, the adjusted sum of squares is
  `(k/(λv)) ∑ Q_p²`, `ν = bk − b − v + 1`, and the noncentrality is
  `(λv/k) ∑ (τ_p − τ̄)² / σ²`.
- *Balance.* A binary design with at least one block and blocks of size `k`, `2 ≤ k < v`, is a
  `2`-design exactly when its information matrix is `(λv/k)(I − J/v)`; and a connected design has all elementary contrasts
  estimated with equal variance exactly when `C` is a multiple of `I − J/v`.
- *Optimality (Kshirsagar, Kiefer).* Among designs with `v` treatments in `b` blocks of size
  `k ≥ 1`, with any multiplicities, `tr C ≤ b(k − 1)` with equality exactly for binary designs;
  the average variance of the elementary contrasts (A, for connected designs), `det(C + J/v)`
  (D) and the smallest eigenvalue of `C` on the contrasts (E, for `v ≥ 2`) are bounded by their
  values at `C = (b(k − 1)/(v − 1))(I − J/v)`, and each bound is attained only there. A balanced
  incomplete block design with these `v`, `b`, `k` attains all three.

The design combinatorics, Fisher's inequality included, are StronglyRegularGraphsAndDesigns,
Layer 5; the linear-model theory is GaussianLinearModels; the factor spaces are
TwoWayAnovaAndBalancedDesigns, Layer 1, whose additive layout covers complete block designs.

## How to read the build

Layer 1 treats an arbitrary block design: the information matrix, connectedness, intrablock
least squares, the best linear unbiased estimators and the exact `F` law. Layer 2 specializes
to balanced incomplete block designs and characterizes variance balance. Layer 3 compares the
information matrices of all designs with the same `v`, `b` and `k`; it needs only Layer 1.

## Conventions

- **Namespace.** `Suggested.lean` states the targets in the namespace
  `TauCetiRoadmap.BlockDesignAnalysisAndOptimality`.
- **Designs.** `ι` is a finite type of units, `T` a finite type of treatments with `v` elements,
  `B` a finite type of block labels with `b` elements; a design is a pair of maps `t : ι → T`,
  `β : ι → B`. The count matrix `countMatrix t β` has entries
  `n_{pl} = #{u | t u = p ∧ β u = l}`; `r_p = ∑_l n_{pl}`, `k_l = ∑_p n_{pl}`. A label `l` with
  `k_l = 0` is a block that does not occur; `b'` is the number of blocks that occur. The design is
  binary when every `n_{pl} ≤ 1`, and its incidence relation is `p ~ l ⟺ ∃ u, t u = p ∧ β u = l`.
- **Information matrix.** For a real matrix `N : Matrix T B ℝ`, `infoMatrix N` is
  `diag(r) − N diag(k⁻¹) Nᵀ`, with Lean's `0⁻¹ = 0`: a block with `k_l = 0` contributes nothing.
  `J` is the all-ones matrix and `I − J/v` is the orthogonal projection onto the contrasts
  `{x | ∑_p x_p = 0}`.
- **Concurrence graph.** `concurrenceGraph N` joins distinct treatments `p`, `q` when
  `N p l ≠ 0` and `N q l ≠ 0` for some block `l`. A design is connected when its concurrence
  graph is connected (which needs `v ≥ 1`).
- **Adjusted totals.** `adjustedTotal t β y p = ∑_{t u = p} (y_u − ȳ_{β u})`, where `ȳ_l` is
  GaussianLinearModels' `groupMean β y l`, the mean of `y` over block `l`.
- **Spaces.** Observations live in `EuclideanSpace ℝ ι`. `V_t = factorSpace t` and
  `V_β = factorSpace β` are TwoWayAnovaAndBalancedDesigns' factor spaces (vectors constant on
  each treatment, respectively each block); `P_K` is the orthogonal projection onto `K`
  (`K.starProjection`). The mean vector is `m(τ, γ) : u ↦ τ (t u) + γ (β u)`, an element of
  `V_t ⊔ V_β`. The adjusted treatment sum of squares of `y` is
  `‖P_{V_t ⊔ V_β} y‖² − ‖P_{V_β} y‖²` and the residual sum of squares is
  `RSS(y) = ‖y − P_{V_t ⊔ V_β} y‖²`.
- **Variances of contrasts.** For `w` in the range of `C`, the variance of the best linear
  unbiased estimator of `∑ w_p τ_p` is `σ² w ⬝ᵥ z` for any `z` with `C z = w` (1.4); the number
  `w ⬝ᵥ z` does not depend on the choice of `z`. No inverse of `C` is used: `C` is singular
  whenever `v ≥ 1`, because `C 1 = 0`.
- **Errors and laws.** Second-order errors are GaussianLinearModels' `IsCenteredWithCovariance`
  with covariance `σ² · id` (copied verbatim). Gaussian errors are `σ Z` with `Z` of law
  `stdGaussian (EuclideanSpace ℝ ι)` and `σ ≠ 0`. `F(k, ν; δ)` is Tau Ceti's
  `noncentralFMeasure`, with real degrees of freedom; it is the zero measure when a degree is not
  positive, which is why every `F` statement makes both degrees at least `1`.
- **Designs as combinatorial objects.** `Design.IsTwoDesign inc v k λ` is copied verbatim from
  StronglyRegularGraphsAndDesigns, 5.1: `v` points, every block incident with `k` points, every
  two distinct points together in `λ` blocks, and `2 ≤ k < v`, `0 < λ`; `Suggested.lean` writes
  `λ` as `ℓ`. The complete block design `k = v` is excluded there and is not a `2`-design here.

## Layer 1: the information matrix of a block design

### 1.1 The information matrix and the adjusted totals

**Statement** (`inner_starProjection_orthogonal_factorSpace`). For every design `(t, β)`:

- for all `x, x' : T → ℝ`,
  `⟪P_{V_βᗮ} X_t x, P_{V_βᗮ} X_t x'⟫ = x ⬝ᵥ C x'`, where `X_t x = (u ↦ x (t u))` and
  `C = infoMatrix (countMatrix t β)`;
- for every observation `y` and every `x`, `⟪P_{V_βᗮ} y, X_t x⟫ = x ⬝ᵥ Q(y)`, where
  `Q(y) = adjustedTotal t β y`.

So `C = (P_{V_βᗮ} X_t)ᵀ (P_{V_βᗮ} X_t)` and `Q(y) = (P_{V_βᗮ} X_t)ᵀ y`. No hypothesis is
needed: blocks that do not occur and treatments that do not occur are allowed.

**Checks.**

- Two blocks `{0, 1}`, `{0, 2}` on three treatments (one unit per listed treatment):
  `r = (2, 1, 1)`, `k = (2, 2)`, and
  `C = [[1, −1/2, −1/2], [−1/2, 1/2, 0], [−1/2, 0, 1/2]]`, with row sums `0`.
  For `y = (y₁, y₂ | y₃, y₄)` (units in that order: treatments `0, 1 | 0, 2`),
  `Q = ((y₁ − y₂)/2 + (y₃ − y₄)/2, (y₂ − y₁)/2, (y₄ − y₃)/2)`.
- A treatment that occurs in no unit has a zero row and column in `C` and `Q_p = 0` (an empty sum).

*Needs:* TwoWayAnovaAndBalancedDesigns `factorSpace`; GaussianLinearModels `groupMean`; Mathlib
`Submodule.starProjection`, `Submodule.inner_starProjection_left_eq_right`. (Proved here.)

*Route.* The vector `g(u) = ȳ_{β u}` lies in `V_β` (it is `h ∘ β` with `h = groupMean β y`), and
`y − g` is orthogonal to `V_β`: for `h : B → ℝ`,
`⟪y − g, h ∘ β⟫ = ∑_l h(l) ∑_{β u = l} (y_u − ȳ_l) = 0`, since the deviations in a block sum to
`0` (for a label with no unit the inner sum is empty). Hence `P_{V_β} y = g` and
`P_{V_βᗮ} y = y − g`, so `⟪P_{V_βᗮ} y, X_t x⟫ = ∑_u x(t u)(y_u − ȳ_{β u}) = ∑_p x_p Q_p(y)`: the
second item. For the first, `P_{V_βᗮ}` is symmetric and idempotent, so the left side is
`⟪P_{V_βᗮ}(X_t x), X_t x'⟫ = x' ⬝ᵥ Q(X_t x)` by the second item. Now
`Q(X_t x)_p = ∑_{t u = p} (x_p − (∑_q n_{q,β u} x_q)/k_{β u})`, which is
`r_p x_p − ∑_l n_{pl} k_l⁻¹ ∑_q n_{ql} x_q = (C x)_p`, and `C` is symmetric (a diagonal matrix
minus `N D Nᵀ` with `D` diagonal), so `x' ⬝ᵥ C x = x ⬝ᵥ C x'`.

### 1.2 Rank and connectedness

**Statement** (`rank_infoMatrix_add_card_connectedComponent`). Let `N : Matrix T B ℝ` have
nonnegative entries and `C = infoMatrix N`. Then

- `C` is symmetric and, for every `x`,
  `x ⬝ᵥ C x = ∑_l (2 k_l)⁻¹ ∑_{p, q} N_{pl} N_{ql} (x_p − x_q)²`, so `C` is positive
  semidefinite;
- `rank C` plus the number of connected components of the concurrence graph equals `v`;
- if `T` is nonempty, the concurrence graph is connected exactly when `rank C = v − 1`.

**Checks.**

- Disconnected design: blocks `{0, 1}, {0, 1}, {2, 3}, {2, 3}` on four treatments: the
  concurrence graph has the two components `{0, 1}` and `{2, 3}`, and `rank C = 2 = 4 − 2`.
- `T` nonempty is used in the last item: for `T` empty, `rank C = 0 = 0 − 1` in `ℕ`, but the
  empty graph is not connected.
- A treatment that occurs nowhere is an isolated vertex, a component of its own, and adds one
  dimension to the kernel of `C` (its coordinate is free).

*Needs:* Mathlib `SimpleGraph.fromRel`, `SimpleGraph.lapMatrix_mulVec_eq_zero_iff_forall_adj`,
`SimpleGraph.card_connectedComponent_eq_finrank_ker_toLin'_lapMatrix`,
`Matrix.PosSemidef.dotProduct_mulVec_zero_iff`, `Matrix.rank_eq_finrank_range_toLin`,
`LinearMap.finrank_range_add_finrank_ker`. Statement of the kernel form: Bailey–Cameron,
Theorem 1 (d) (for the Laplacian `kC` of an equal-block design). (Proved here.)

*Route.* Symmetry as in 1.1. Since `∑_p N_{pl} = k_l`,
`x ⬝ᵥ C x = ∑_l (∑_p N_{pl} x_p² − k_l⁻¹ (∑_p N_{pl} x_p)²)`. For a block with `k_l > 0`,
expanding `(x_p − x_q)² = x_p² + x_q² − 2x_p x_q` gives
`∑_{p,q} N_{pl} N_{ql} (x_p − x_q)² = 2 k_l ∑_p N_{pl} x_p² − 2 (∑_p N_{pl} x_p)²`, which is the
`l`-th term times `2 k_l`; for `k_l = 0` all `N_{pl}` vanish (they are nonnegative) and both
sides are `0`. So `C` is positive semidefinite, and `C x = 0` iff `x ⬝ᵥ C x = 0` iff
`x_p = x_q` whenever `N_{pl} N_{ql} > 0` for some `l`, that is, whenever `p` and `q` are adjacent
in the concurrence graph `G`. By Mathlib's `lapMatrix_mulVec_eq_zero_iff_forall_adj` this is the
kernel of the Laplacian of `G`, of dimension the number of components of `G`; rank–nullity gives
the second item. For nonempty `T`, `G` is connected iff it has exactly one component.

### 1.3 Intrablock least squares and estimability

**Statement** (`infoMatrix_mulVec_eq_adjustedTotal_iff`). For every design and every
observation `y`, with `C`, `Q` as in 1.1:

- `τ̂` is the treatment part of a least-squares fit, that is, there is `γ̂` with
  `‖y − m(τ̂, γ̂)‖ ≤ ‖y − m(τ, γ)‖` for all `τ`, `γ`, exactly when `C τ̂ = Q(y)`;
- for every `τ̂` with `C τ̂ = Q(y)`, the adjusted treatment sum of squares is
  `‖P_{V_t ⊔ V_β} y‖² − ‖P_{V_β} y‖² = τ̂ ⬝ᵥ Q(y)`;
- `w ⬝ᵥ τ` is determined by the mean vector (`m(τ, γ) = m(τ', γ')` implies
  `w ⬝ᵥ τ = w ⬝ᵥ τ'`) exactly when `w = C z` for some `z`.

In particular every estimable `w` has `∑_p w_p = 0` (as `C 1 = 0` and `C` is symmetric), and a
connected design makes every contrast estimable (1.2: the range of `C` is then the orthogonal
complement of the constants).

**Checks.**

- The design of the Checks of 1.1 with `y = (1, 2, 3, 5)`: `Q = (−3/2, 1/2, 1)`, and
  `τ̂ = (0, 1, 2)` solves `C τ̂ = Q`; the adjusted sum of squares is `τ̂ ⬝ᵥ Q = 5/2`. Directly:
  here `n = 4 = b' + v − 1`, the fit is exact, `‖P_{V_t ⊔ V_β} y‖² = ‖y‖² = 39`, the block means
  are `3/2` and `4`, `‖P_{V_β} y‖² = 2 (3/2)² + 2 · 4² = 73/2`, and `39 − 73/2 = 5/2`.
- `τ_0 + τ_1` (`w = (1, 1, 0)`) is not estimable in any design: `∑ w ≠ 0`; adding a constant
  to `τ` and subtracting it from `γ` leaves the mean unchanged.

*Needs:* 1.1, 1.2; GaussianLinearModels 1.1 (`isLeastSquares_iff_adjoint_apply`, applied to the
design `x ↦ P_{V_βᗮ} X_t x` on `EuclideanSpace ℝ T`); Mathlib
`Submodule.starProjection_minimal`, `Submodule.orthogonal_orthogonal`.
Credit: the reduction of the dummy-variable regression to the within regression in normal-
equation form is `lsdv_slope_within_normal_eq` and `lsdv_normal_eq_of_within_normal_eq` in
facebookresearch/atlas-lean (see Scope); with the treatment indicators as regressors its
within Gram matrix is `C`. (Proved here.)

*Route.* For fixed `τ`, the closest point of `X_t τ + V_β` to `y` is
`X_t τ + P_{V_β}(y − X_t τ)`, at squared distance `f(τ) = ‖P_{V_βᗮ} y − A τ‖²` with
`A = P_{V_βᗮ} X_t`. So `(τ̂, γ̂)` is a least-squares fit iff `τ̂` minimizes `f` and
`m(0, γ̂) = P_{V_β}(y − X_t τ̂)`; conversely, if `τ̂` minimizes `f`, such a `γ̂` exists because
`P_{V_β}(y − X_t τ̂) ∈ V_β`. By GaussianLinearModels 1.1, `τ̂` minimizes `f` iff
`A† A τ̂ = A† P_{V_βᗮ} y`; by 1.1 above, `A† A = C` and `A† P_{V_βᗮ} y = Q(y)` (read through
`⟪A x, ·⟫`), which is the first item. For the second, `V_t ⊔ V_β = V_β ⊕ K` with
`K = range A ⊆ V_βᗮ` (each `X_t x = P_{V_β} X_t x + A x`), so
`‖P_{V_t ⊔ V_β} y‖² − ‖P_{V_β} y‖² = ‖P_K y‖²`; `P_K y = A τ̂` for any minimizer `τ̂` of `f`
(the fitted value), and `‖A τ̂‖² = τ̂ ⬝ᵥ C τ̂ = τ̂ ⬝ᵥ Q(y)`. For the third, `m(τ, γ) = m(τ', γ')`
for some `γ, γ'` iff `X_t (τ − τ') ∈ V_β` iff `A (τ − τ') = 0` iff `τ − τ' ∈ ker A = ker C`
(`‖A x‖² = x ⬝ᵥ C x` and `C` is positive semidefinite, 1.2); so `w ⬝ᵥ τ` is determined iff
`w ⊥ ker C`, iff `w ∈ range C`, as `C` is symmetric.

### 1.4 The best linear unbiased estimators

**Statement** (`integral_variance_dotProduct_adjustedTotal`). Let
`IsCenteredWithCovariance ε (σ² · id) P` and `Y = m(τ, γ) + ε`. For every `z : T → ℝ`:

- `z ⬝ᵥ Q(Y)` has mean `(C z) ⬝ᵥ τ` and variance `σ² (z ⬝ᵥ C z)`;
- every `⟪b, Y⟫` with mean `(C z) ⬝ᵥ τ'` under every mean vector `m(τ', γ')` has variance at
  least `σ² (z ⬝ᵥ C z)`.

So `z ⬝ᵥ Q(Y)`, which equals `w ⬝ᵥ τ̂` for every solution `τ̂` of 1.3 (`w = C z`), is the best
linear unbiased estimator of `w ⬝ᵥ τ`, and its variance `σ² (z ⬝ᵥ C z) = σ² (w ⬝ᵥ z)` depends on
`w` only.

**Checks.**

- The design of the Checks of 1.1 and `w = (1, −1, 0)`: `z = (2, 0, 2)` gives `C z = w`, so the
  variance is `σ² (w ⬝ᵥ z) = 2σ²`. Directly, treatment `1` occurs only beside treatment `0` in the
  first block, and the estimator is `y₁ − y₂`, of variance `2σ²`.
- `σ = 0`: every variance is `0` and the inequality is an equality.

*Needs:* 1.1, 1.3; GaussianLinearModels 2.1 (`IsCenteredWithCovariance`), 2.3
(`variance_inner_eq_variance_inner_starProjection_add`). Bailey–Cameron, Theorem 2, states the
variance as `xᵀ L⁻ x · kσ²` for an equal-block design with Laplacian `L = kC`. (Proved here.)

*Route.* By 1.1, `z ⬝ᵥ Q(y) = ⟪a, y⟫` with `a = P_{V_βᗮ} X_t z`. Its mean is `⟪a, m(τ, γ)⟫`
(the mean of `⟪a, ε⟫` is `0` by 2.1), and `⟪a, m(τ, γ)⟫ = ⟪a, X_t τ⟫ = z ⬝ᵥ C τ = (C z) ⬝ᵥ τ`
(`a ⊥ V_β`, then 1.1 and symmetry). Its variance is `E⟪a, ε⟫² = σ² ‖a‖² = σ² (z ⬝ᵥ C z)`, from
the second-moment clause of 2.1 with `u = v = a`, as the variance of `⟪a, m⟫ + ⟪a, ε⟫` is the
second moment of the centred part. For the bound, let `L = V_t ⊔ V_β`; every element of `L` is
some `m(τ', γ')`, so the hypothesis on `b` says `⟪b − a, x⟫ = 0` on `L`, i.e. `b − a ∈ Lᗮ`.
As `a = X_t z − P_{V_β} X_t z ∈ L`, `P_L a = a`, and GaussianLinearModels 2.3 gives
`Var ⟪b, Y⟫ = Var ⟪a, Y⟫ + σ² ‖b − a‖² ≥ σ² (z ⬝ᵥ C z)`.

### 1.5 The exact `F` test of treatments adjusted for blocks

**Statement** (`hasLaw_noncentralF_adjustedTreatment`). Let the concurrence graph of
`countMatrix t β` be connected, `v ≥ 2`, and `b' + v ≤ n`, where `b'` is the number of blocks
that occur; write `ν = n − b' − v + 1 ≥ 1`. For `Y = m(τ, γ) + σ Z` with `σ ≠ 0`, the statistic

`((‖P_{V_t ⊔ V_β} Y‖² − ‖P_{V_β} Y‖²)/(v − 1)) / (RSS(Y)/ν)`

has the law `F(v − 1, ν; τ ⬝ᵥ C τ / σ²)`. The noncentrality is `0` exactly when `C τ = 0`, that is
(connected design) when all `τ_p` are equal.

**Checks.**

- `v ≥ 2` is used: for `v = 1` the numerator degree is `0`.
- `b' + v ≤ n` is used: a single complete block (`n = v`, `b' = 1`) has `ν = 0` and the
  residual sum of squares is identically `0`.
- The adjusted sum of squares is not the unadjusted one: for the design and `y` of the Checks of
  1.3 the between-treatment sum of squares is `27/4` (treatment means `2, 2, 5`, grand mean
  `11/4`), the adjusted one `5/2`. The treatment and block effect spaces are not orthogonal there
  (TwoWayAnovaAndBalancedDesigns 1.1: treatment `1` and the first block have
  `n_{1l} · n = 1 · 4 ≠ 2 = r_1 k_l`).
- The complete block design (`k_l = v`, every `n_{pl} = 1`, `b` blocks): `C = b (I − J/v)`,
  `ν = (b − 1)(v − 1)`, and the statistic is that of TwoWayAnovaAndBalancedDesigns 2.2 for the
  treatment factor (the frequencies are proportional), with noncentrality `b ∑ (τ_p − τ̄)²/σ²`.

*Needs:* 1.2, 1.3; GaussianLinearModels 3.6 (`hasLaw_noncentralF_variance_ratio`); Mathlib
`Submodule.finrank_add_finrank_orthogonal`. Shalabh, Ch. 5, p. 16 states the independence and
chi-squared laws of the adjusted treatment and error sums of squares. (Proved here.)

*Route.* Let `L = V_t ⊔ V_β`, `K = L ⊓ V_βᗮ` and `M = Lᗮ`; `K ⟂ M`, `m(τ, γ) ∈ L = Mᗮ`, and
`P_L = P_{V_β} + P_K`, so the numerator is `‖P_K Y‖²/(v − 1)` and `RSS(Y) = ‖P_M Y‖²`. As in
the route of 1.3, `K = range(P_{V_βᗮ} X_t)`, of dimension `rank C = v − 1` (1.2: connected).
`V_β` has dimension `b'` (the indicators of the blocks that occur form a basis), so
`dim L = b' + v − 1` and `dim M = n − b' − v + 1 = ν`. GaussianLinearModels 3.6 with `m₀ = 0`
gives the law `F(v − 1, ν; ‖P_K m(τ, γ)‖²/σ²)`, and
`P_K m(τ, γ) = P_{V_βᗮ} m(τ, γ) = P_{V_βᗮ} X_t τ`, whose squared norm is `τ ⬝ᵥ C τ` by 1.1.

### Examples

- The Fano plane as a design with `7` treatments, `7` blocks of size `3` (lines
  `{0,1,2}, {0,3,4}, {0,5,6}, {1,3,5}, {1,4,6}, {2,3,6}, {2,4,5}`): `C = (7/3)(I − J/7)`, every
  elementary contrast has variance `6σ²/7`, and `ν = 21 − 7 − 7 + 1 = 8`.
- Two disjoint pairs `{0, 1}`, `{2, 3}`: `τ_0 − τ_2` is not estimable (1.3), and `rank C = 2`.

### Dependencies

1.1 uses TwoWayAnovaAndBalancedDesigns 1.1 (`factorSpace`) and GaussianLinearModels 4.1
(`groupMean`); 1.2 uses Mathlib's Laplacian kernel; 1.3 uses 1.1, 1.2 and GaussianLinearModels
1.1; 1.4 uses 1.1, 1.3 and GaussianLinearModels 2.1, 2.3; 1.5 uses 1.2, 1.3 and
GaussianLinearModels 3.6.

## Layer 2: balanced incomplete block designs and variance balance

### 2.1 The information matrix of a `2`-design

**Statement** (`isTwoDesign_iff_infoMatrix_eq`). Let the design `(t, β)` be binary, with at least
one block label, every block of exactly `k` units, `2 ≤ k < v`, and let `λ` be a natural number. The incidence relation
is a `2`-`(v, k, λ)` design exactly when `C = (λv/k)(I − J/v)`.

**Checks.**

- Fano plane (`λ = 1`): `C = (7/3)(I − J/7)`. The design `{0, 1}, {0, 2}, {1, 2}` (`λ = 1`,
  `v = 3`, `k = 2`): `C = (3/2)(I − J/3)`.
- Binary is used: the blocks `{2, 2}`, `{1, 2}`, `{0, 2}`, `{0, 1}` (`v = 3`, `k = 2`; the first
  block has two units with treatment `2`) have weighted concurrence `1/2` for every pair, so
  `C = (3/2)(I − J/3)`, which is `(λv/k)(I − J/v)` with `λ = 1`; but the first block is incident
  with one treatment only, so the incidence relation is not a `2`-design.
- `k < v` is used: one complete block of size `k = v = 3` has `C = I − J/3`, which is
  `(λv/k)(I − J/v)` with `λ = 1`, but `k = v` is not a `2`-design.
- `2 ≤ k` is used: with `k = 0` (no units) `C = 0`, which is `(λv/0)(I − J/v) = 0` under
  `x/0 = 0`, for every `λ`.
- A block is used: with no block labels at all, `C = 0`, which is `(0 · v/k)(I − J/v)`; but
  `λ = 0` is not a `2`-design.

*Needs:* 1.1; StronglyRegularGraphsAndDesigns 5.1 (`IsTwoDesign.card_blocks_through`,
`IsTwoDesign.incMatrix_mul_transpose`). Shalabh, Ch. 6, p. 10 derives
`C = rI − NNᵀ/k = (λv/k)(I − J/v)` for a BIBD. (Proved here.)

*Route.* Binary with blocks of size `k` means `countMatrix t β` is the real incidence matrix
`incMatrix ℝ inc` of StronglyRegularGraphsAndDesigns, every `k_l = k > 0`, and so
`C = diag(r) − (1/k) N Nᵀ`, with `(N Nᵀ)_{pq}` the number `λ_{pq}` of blocks containing both `p`
and `q` (for `p ≠ q`) and `r_p` the number of blocks containing `p`. (⇒) The design supplies
`r_p = r` with `r (k − 1) = λ (v − 1)` (`IsTwoDesign.card_blocks_through`; `k ≥ 2` and `v ≥ 1`,
so the natural subtractions are honest) and `N Nᵀ = (r − λ) I + λ J`
(`IsTwoDesign.incMatrix_mul_transpose`). Then `C = (r − (r − λ)/k) I − (λ/k) J` and
`r − (r − λ)/k = (r(k − 1) + λ)/k = λ v/k`. (⇐) Off the diagonal, `−λ_{pq}/k = −λ/k`, so every
two distinct treatments lie together in exactly `λ` blocks. The other fields of the `2`-design
are: `v` points; `k` treatments in every block (a binary block of `k` units carries `k`
distinct treatments); `2 ≤ k < v` by hypothesis; and `0 < λ`, because some block exists and contains two
distinct treatments `p ≠ q` (`k ≥ 2`, binary), whence `λ = λ_{pq} ≥ 1`. So, given a block, no
positivity hypothesis on `λ` is needed: for `λ = 0` both sides are false.

### 2.2 The exact `F` test of a balanced incomplete block design

**Statement** (`hasLaw_noncentralF_twoDesign`). Let the design `(t, β)`, with every block of `k`
units, have as incidence relation a `2`-`(v, k, λ)` design with `b` blocks. For
`Y = m(τ, γ) + σ Z` with `σ ≠ 0`, the statistic

`((k/(λv)) ∑_p Q_p(Y)² / (v − 1)) / (RSS(Y)/(bk − b − v + 1))`

has the law `F(v − 1, bk − b − v + 1; (λv/k) ∑_p (τ_p − τ̄)²/σ²)`, `τ̄ = (∑_p τ_p)/v`.

The estimator of a contrast `w` (`∑ w_p = 0`) is `(k/(λv)) ∑_p w_p Q_p(Y)`, with variance
`(k/(λv)) σ² ∑_p w_p²`; in particular `Var(τ̂_p − τ̂_q) = 2kσ²/(λv)` (1.4 with `z = (k/(λv)) w`).
The efficiency factor `E = λv/(rk) = v(k − 1)/((v − 1)k)` lies in `(0, 1)` and
`Var(τ̂_p − τ̂_q) = (1/E) · 2σ²/r`, where `2σ²/r` is the variance of the same contrast in a
complete block design with `r` blocks and the same `σ`.

**Checks.**

- The binary hypothesis of 2.1 is not needed here: a block of `k` units carrying `k` distinct
  treatments (the `2`-design) has no repeated treatment.
- The error degrees `bk − b − v + 1` are at least `1`: Fisher's inequality `b ≥ v` gives
  `bk − b − v + 1 ≥ v(k − 2) + 1 ≥ 1`. Oehlert, Example 14.2 (a `2`-`(9, 3, 1)` design in `12`
  blocks): `36 − 12 − 9 + 1 = 16` error degrees, `E = 9 · 2/(8 · 3) = 3/4`.
- Fano plane: `E = 7 · 2/(6 · 3) = 7/9`, `2σ²/(rE) = 2σ²/(3 · 7/9) = 6σ²/7`.

*Needs:* 1.3, 1.4, 1.5, 2.1; StronglyRegularGraphsAndDesigns 5.1 (`IsTwoDesign.rank_incMatrix`);
Mathlib `Matrix.rank_le_card_width`. Shalabh, Ch. 6, pp. 11–12 (the adjusted sum of squares,
the intrablock analysis of variance table with error degrees `bk − b − v + 1`, the variance of an
elementary contrast) and p. 13 (the efficiency factor). (Proved here.)

*Route.* Binary: by `card_block` a block has `k` distinct treatments and, by hypothesis, `k`
units. Two distinct treatments share `λ ≥ 1` blocks, so the concurrence graph is complete and
connected, with `v ≥ 3`. Every label is a block that occurs (`k ≥ 2`), so `b' = b` and `n = bk`.
`IsTwoDesign.rank_incMatrix` gives `rank N = v`, and `rank N ≤ b` (`Matrix.rank_le_card_width`),
so `b + v ≤ 2b ≤ bk = n`. Apply 1.5. By 2.1, `C = (λv/k)(I − J/v)`; `∑_p Q_p(y) = 0` (the
deviations in each block sum to `0`), so `τ̂ = (k/(λv)) Q(y)` solves `C τ̂ = Q(y)`, and 1.3 gives
the adjusted sum of squares `τ̂ ⬝ᵥ Q(y) = (k/(λv)) ∑_p Q_p²`. The noncentrality is
`τ ⬝ᵥ C τ = (λv/k)(∑ τ_p² − (∑ τ_p)²/v) = (λv/k) ∑ (τ_p − τ̄)²`, and
`ν = n − b − v + 1 = bk − b − v + 1`. For the remarks: `C ((k/(λv)) w) = w` for a contrast `w`,
so 1.4 gives the variance `σ² (k/(λv)) ∑ w_p²`; `bk = vr` and `r(k − 1) = λ(v − 1)` give the
two forms of `E`, and `k < v` gives `E < 1`.

### 2.3 Variance balance

A design is *variance balanced* (`IsVarianceBalanced C`) when there is `d` such that
`(e_p − e_q) ⬝ᵥ z = d` for all `p ≠ q` and every `z` with `C z = e_p − e_q`: all elementary
contrasts are estimated with the same variance `σ² d` (1.4).

**Statement** (`tfae_isVarianceBalanced`). Let `N` have nonnegative entries and a connected
concurrence graph. The following are equivalent:

1. the design is variance balanced;
2. `C = c (I − J/v)` for some real `c`;
3. the weighted concurrences `∑_l N_{pl} N_{ql} / k_l`, `p ≠ q`, are all equal.

For a binary design with blocks of size `k`, the weighted concurrence of `p ≠ q` is `λ_{pq}/k`,
so (3) says that every pair lies in the same number of blocks: with `2 ≤ k < v` the connected
variance-balanced binary designs with blocks of size `k` are exactly the `2`-designs (2.1).

**Checks.**

- Connectedness is used: blocks `{0, 1}`, `{2, 3}` give `(e_0 − e_1) ⬝ᵥ z = 2` for every
  solution `z` of `C z = e_0 − e_1` and likewise for `{2, 3}`, while `C z = e_0 − e_2` has no
  solution; so the design is variance balanced with `d = 2`, but `C_{01} = −1/2 ≠ 0 = C_{02}`.
- A variance-balanced design need not be binary: the blocks `{2, 2}`, `{1, 2}`, `{0, 2}`,
  `{0, 1}` of the Checks of 2.1 have `C = (3/2)(I − J/3)` and `d = 4/3`.
- `v = 1`: all three statements hold, with `C = 0`.

*Needs:* 1.2. Shalabh, Ch. 6, p. 7 defines variance balance for connected designs;
Bailey–Cameron, §2.3, gives the generalized inverse `(L + J/v)⁻¹ − J/v` of a connected
Laplacian. (Proved here.)

*Route.* Row sums: `∑_q C_{pq} = r_p − ∑_l N_{pl} k_l⁻¹ k_l = 0` (a block with `k_l = 0` has
`N_{pl} = 0`), and `C_{pq} = −∑_l N_{pl} N_{ql}/k_l` for `p ≠ q`. (3 ⇒ 2) If every off-diagonal
entry is `−w`, the diagonal is `(v − 1) w`, so `C = v w (I − J/v)`. (2 ⇒ 3) The off-diagonal
entries of `c (I − J/v)` are `−c/v`. (2 ⇒ 1) If `v = 1` there is nothing to prove. Otherwise
`rank C = v − 1 ≥ 1` (1.2), so `c ≠ 0`; `C z = e_p − e_q` gives `c (z − z̄ 1) = e_p − e_q`, and
`(e_p − e_q) ⬝ᵥ z = (e_p − e_q) ⬝ᵥ (z − z̄ 1) = 2/c`. (1 ⇒ 2) Let `v ≥ 2` (for `v = 1`, `C = 0`).
`C + J/v` is invertible: if `(C + J/v) x = 0` then `x ⬝ᵥ C x + (∑ x)²/v = 0`, so both terms vanish,
`x` is constant (1.2: connected) with sum `0`, and `x = 0`. Put `G = (C + J/v)⁻¹ − J/v`. Since
`C 1 = 0` and `(C + J/v) 1 = 1`, `G` is symmetric, `G 1 = 0` and `C G = I − J/v`. For `p ≠ q`,
`z = G(e_p − e_q)` solves `C z = e_p − e_q`, so `G_{pp} + G_{qq} − 2 G_{pq} = d`. Hence
`G = (g 1ᵀ + 1 gᵀ − d J)/2 + (d/2) I` with `g_p = G_{pp}`; `G 1 = 0` makes `g` constant and then
`G = (d/2)(I − J/v)`. Now `I − J/v = C G = (d/2) C (I − J/v) = (d/2) C`, so `d ≠ 0` and
`C = (2/d)(I − J/v)`.

### Examples

- Fano plane: variance balanced with `d = 6/7`; `c = 7/3`, `d = 2/c`.
- Three treatments in the three blocks `{0, 1}`, `{0, 2}`, `{1, 2}`: `c = 3/2`, `d = 4/3`
  (Oehlert's eye-drop example 14.1).

### Dependencies

2.1 uses 1.1 and StronglyRegularGraphsAndDesigns 5.1; 2.2 uses 1.3, 1.4, 1.5, 2.1 and
StronglyRegularGraphsAndDesigns 5.1; 2.3 uses 1.2.

## Layer 3: optimality among designs with blocks of a fixed size

Here `N : Matrix T B ℕ` is any treatment-by-block matrix of natural numbers whose columns all sum
to `k` (blocks of size `k`, multiplicities allowed), `C = infoMatrix N` (read over `ℝ`), and
`c = b(k − 1)/(v − 1)`. When a `2`-`(v, k, λ)` design with `b` blocks exists, its information
matrix is `c (I − J/v)` (2.1, with `λv/k = b(k − 1)/(v − 1)` from `bk = vr` and
`r(k − 1) = λ(v − 1)`), so it attains every bound of this layer.

### 3.1 The trace bound

**Statement** (`trace_infoMatrix_le`). If `k ≥ 1`, then `tr C ≤ b(k − 1)`, with equality
exactly when every `N_{pl} ≤ 1`.

**Checks.**

- `k ≥ 1` is used: for `k = 0`, `C = 0` and `b(k − 1) = −b < 0` when `b ≥ 1`.
- `v = b = 7`, `k = 3`: the Fano plane has `tr C = 14 = b(k − 1)`. Replacing its line
  `{0, 1, 2}` by the block `{0, 0, 1}` gives `tr C = 40/3 < 14`.

*Needs:* nothing beyond the definition. Bailey–Cameron, §4.1, states that binary designs
maximize `tr L`. (Proved here.)

*Route.* `tr C = ∑_p r_p − ∑_l k⁻¹ ∑_p N_{pl}² = ∑_l (k − k⁻¹ ∑_p N_{pl}²)`, as
`∑_p r_p = ∑_l k`. For natural numbers `N_{pl}² ≥ N_{pl}`, with equality iff `N_{pl} ≤ 1`; so
`∑_p N_{pl}² ≥ k` and each term is at most `k − 1`, with equality in every block iff the design
is binary.

### 3.2 A-optimality

**Statement** (`sum_dotProduct_contrast_ge`). Let the concurrence graph of `N` be connected, and
let `C z_{pq} = e_p − e_q` for all `p`, `q`. Then
`∑_{p, q} (e_p − e_q) ⬝ᵥ z_{pq} ≥ 2 v (v − 1)²/(b(k − 1))`, with equality exactly when
`C = c (I − J/v)`.

The left side is `v(v − 1)` times the average of the variances `Var(τ̂_p − τ̂_q)/σ²` over ordered
pairs `p ≠ q` (1.4); the bound says that this average is at least `2(v − 1)/(b(k − 1))`, the
value of a `2`-design. This is Kshirsagar's theorem in Kiefer's form: the class fixes `v`, `b`,
`k` and allows any multiplicities and any replications.

**Checks.**

- Fano plane: every pair has `6/7`, the sum is `42 · 6/7 = 36 = 2 · 7 · 36/14`.
- `v = b = 7`, `k = 3`: the blocks `{i, i + 1, i + 2}` mod `7` give the sum `1680/41`, average
  `40/41 > 6/7`; the Fano plane with `{0, 1, 2}` replaced by `{0, 0, 1}` gives `159/4`, average
  `53/56 > 6/7`.
- `v = 1`: both sides are `0` and `C = 0 = c (I − J)`.

*Needs:* 1.2, 2.3 (the generalized inverse `G` of its route), 3.1; Mathlib
`Matrix.IsHermitian.spectral_theorem`, `Finset.sum_mul_sq_le_sq_mul_sq`. Bailey–Cameron, §3.2 (the
average variance is `2kσ² tr(L⁻)/(v − 1)`) and §4.1 (Kiefer's argument, in four lines).
(Proved here.)

*Route.* Let `v ≥ 2` (for `v = 1` both sides vanish and `C = 0`). Connectedness forces a block
with two distinct treatments, so `k ≥ 2` and `b ≥ 1`. With `G` from the route of 2.3,
`z_{pq} − G(e_p − e_q) ∈ ker C = span 1` (1.2) and `e_p − e_q ⊥ 1`, so
`(e_p − e_q) ⬝ᵥ z_{pq} = G_{pp} + G_{qq} − 2 G_{pq}`; summing over all `p`, `q` and using `G 1 = 0`
gives `2 v tr G`. Take an orthonormal eigenbasis of the symmetric matrix `C`; its kernel is the
line of constants (1.2), so it is spanned by one basis vector `1/√v`, and the other `v − 1`
vectors `u_i` are contrasts with eigenvalues `θ_i > 0`. Then `C + J/v` has eigenvalues
`θ_1, …, θ_{v−1}, 1` on the same basis, and `G = ∑_i θ_i⁻¹ u_i u_iᵀ`, so `tr G = ∑ θ_i⁻¹` while
`∑ θ_i = tr C ≤ b(k − 1)` (3.1). By Cauchy–Schwarz,
`(v − 1)² = (∑ √θ_i · θ_i^{−1/2})² ≤ (∑ θ_i)(∑ θ_i⁻¹)`, so
`tr G ≥ (v − 1)²/tr C ≥ (v − 1)²/(b(k − 1))`. Equality forces all `θ_i` equal (Cauchy–Schwarz)
and `tr C = b(k − 1)`, i.e. every `θ_i = c`, i.e. `C = c ∑ u_i u_iᵀ = c (I − J/v)`; conversely
`C = c (I − J/v)` gives `θ_i = c` and `tr C = (v − 1) c = b(k − 1)`.

### 3.3 D-optimality

**Statement** (`det_infoMatrix_add_le`). If `k ≥ 1`, then
`det(C + J/v) ≤ c^{v − 1}`, with equality exactly when `C = c (I − J/v)`.

For a connected design `det(C + J/v)` is the product of the eigenvalues of `C` on the contrasts.
When the design is binary, `kC` is the Laplacian of the concurrence multigraph (`p ≠ q` joined
by one edge for each block containing both), and Kirchhoff's matrix-tree theorem
(Bailey–Cameron, Theorem 3) makes this product `v/k^{v−1}` times the number of spanning trees of
that multigraph; for a disconnected design it is `0`.

**Checks.**

- Fano plane: `det(C + J/7) = (7/3)^6 = c^6`.
- `k ≥ 1` is used: `v = 2`, `b = 1`, `k = 0` gives `C = 0`, `det(J/2) = 0 > −1 = c^1`.
- `v = 1`: `det(C + J) = 1 = c^0`, and `C = 0 = c (I − J)`.

*Needs:* 3.1; Mathlib `Matrix.IsHermitian.det_eq_prod_eigenvalues`,
`Real.geom_mean_le_arith_mean_weighted`. Bailey–Cameron, §3.2
(D-optimality maximizes the geometric mean of the `θ_i`) and §4.1. (Proved here.)

*Route.* For `v ≤ 1` both sides are `1` (`C = 0`, the only `1 × 1` matrix with zero row sum)
and `C = c (I − J/v)` holds. Let `v ≥ 2`. `C 1 = 0` and `C` is symmetric, so `C` maps the
contrasts to themselves; take an orthonormal basis `u_1, …, u_{v−1}` of the contrasts made of
eigenvectors of `C`, with eigenvalues `θ_i ≥ 0` (1.2), and `u_v = 1/√v`. Then `C + J/v` has
eigenvalues `θ_1, …, θ_{v−1}, 1`, so `det(C + J/v) = ∏ θ_i`. By the inequality of arithmetic and
geometric means and 3.1, `∏ θ_i ≤ (tr C/(v − 1))^{v−1} ≤ c^{v−1}` (`0 ≤ tr C ≤ b(k − 1)` and
`x ↦ x^{v−1}` increases on `[0, ∞)`). If `c = 0` (`k = 1`), `tr C ≤ 0` forces every `θ_i = 0`,
`C = 0 = c (I − J/v)` and equality. If `c > 0`, equality forces `tr C = b(k − 1)` (strict
monotonicity) and all `θ_i` equal (equality in the arithmetic–geometric inequality), so every
`θ_i = c` and `C = c (I − J/v)`; the converse is immediate.

### 3.4 E-optimality

**Statement** (`le_of_forall_mul_le_dotProduct`). If `k ≥ 1` and `v ≥ 2`, every `e` with
`e ‖x‖² ≤ x ⬝ᵥ C x` for all contrasts `x` satisfies `e ≤ c`; and `e = c` has this property
exactly when `C = c (I − J/v)`.

The largest such `e` is the smallest eigenvalue `θ_1` of `C` on the contrasts, and
`1/θ_1` is the largest variance factor `w ⬝ᵥ z / ‖w‖²` of a normalized contrast (Bailey–Cameron,
§3.2).

**Checks.**

- `v ≥ 2` is used: for `v = 1` the only contrast is `0`, every `e` qualifies, and `e ≤ c` fails
  for `e = 1` (`c = b(k − 1)/0 = 0`).
- `k ≥ 1` is used: `v = 2`, `b = 1`, `k = 0`: `C = 0`, `e = 0` qualifies, and `c = −1`.
- Fano plane: `x ⬝ᵥ C x = (7/3) ‖x‖²` for every contrast, `c = 14/6 = 7/3`.

*Needs:* 3.1, the eigenbasis of the route of 3.3. Bailey–Cameron, §3.2 and §4.1. (Proved here.)

*Route.* With the basis of the route of 3.3, take `x = u_1` with `θ_1 = min θ_i`: the hypothesis
gives `e ≤ θ_1 ≤ (∑ θ_i)/(v − 1) = tr C/(v − 1) ≤ c` by 3.1. If `e = c` qualifies, then
`θ_i ≥ c` for every `i` (take `x = u_i`) while `∑ θ_i ≤ (v − 1) c`, so every `θ_i = c` and
`C = c (I − J/v)`. Conversely, `C = c (I − J/v)` gives `x ⬝ᵥ C x = c ‖x‖²` for every contrast.

### Examples

- `v = b = 7`, `k = 3`, `c = 7/3`: the Fano plane attains `det(C + J/7) = (7/3)^6 = 117649/729`
  and smallest contrast eigenvalue `7/3`; the blocks `{i, i + 1, i + 2}` mod `7` give
  `82369/729` and `2 − (4 cos(2π/7) + 2 cos(4π/7))/3`, between `1.317` and `1.318` (the matrix
  is circulant); the Fano plane with `{0, 1, 2}` replaced by `{0, 0, 1}` gives
  `76832/729` and `4/3`.
- `k = 2` (each block a pair): `C = L/2` where `L` is the Laplacian of the multigraph whose edges
  are the blocks with two distinct treatments; for `v = 3`, `b = 3`, the triangle attains
  `c = 3/2`.

### Dependencies

3.1 uses the definition only; 3.2 uses 1.2, 2.3 and 3.1; 3.3 and 3.4 use 3.1.

## Scope and ownership

**Owned here.** The information matrix of an arbitrary block design and its relation to the
block-adjusted treatment columns; the concurrence graph and connectedness; intrablock least
squares, estimability and the best linear unbiased estimators; the exact `F` law of the
adjusted treatment sum of squares for any connected design and its explicit form for balanced
incomplete block designs; the characterization of `2`-designs by their information matrix and of
variance balance; the trace, A-, D- and E-bounds with their equality cases. The definitions
`infoMatrix`, `concurrenceGraph`, `countMatrix`, `adjustedTotal` and `IsVarianceBalanced` are
owned here.

**Taken from other roadmaps and not restated.**

- StronglyRegularGraphsAndDesigns, Layer 5: `Design.IsTwoDesign` (copied verbatim), the
  replication number and `r(k − 1) = λ(v − 1)`, `bk = vr`, the Gram identity
  `N Nᵀ = (r − λ) I + λ J`, the rank of the incidence matrix and Fisher's inequality `b ≥ v` (and
  Fisher's inequality is also LinearAlgebraMethodInCombinatorics, 1.3). Symmetric designs,
  projective planes, existence and constructions are there or outside this roadmap.
- GaussianLinearModels: `groupMean` and `IsCenteredWithCovariance` (copied verbatim), least
  squares (1.1), the Gauss–Markov theorem (2.3) and the variance ratio (3.6).
- TwoWayAnovaAndBalancedDesigns: `factorSpace` (copied verbatim) and the additive layout with
  proportional frequencies (Layers 1 and 2), which contains the complete block design `k = v`:
  there the frequencies are proportional, the adjusted and unadjusted treatment sums of squares
  coincide, and 1.5 here gives the same law as 2.2 there. GaussianLinearModels 4.4 is the
  balanced case with one observation per cell.

**Not treated.** Random block effects (the expected block mean square adjusted for treatments,
the interblock estimator and the combined estimator); partially balanced designs and
association schemes (DelsarteTheoryOfCodesAndDesigns states Fisher-type bounds for designs in
schemes); resolvable, lattice, alpha and cyclic designs; Φ_p-optimality for general `p`,
universal optimality and optimality of group-divisible or regular-graph designs; randomization
theory; existence of `2`-designs.

**Prior formal work.** Pinned Mathlib and Tau Ceti contain no block design and no information
matrix; Mathlib's Laplacian of a simple graph (`SimpleGraph.lapMatrix`, with the kernel theorem
used in 1.2) is unweighted. Public Lean libraries, none of them a dependency of Tau Ceti, contain
the following related statements.

- google-deepmind/formal-papers (commit `91adefe64`),
  `PaperLib/Combinatorics/BlockDesign/GroupDivisibleOptimality.lean`: `BlockDesign.cMatrix`
  (`diag(Xᵀ1) − k⁻¹ XᵀX` for a block-by-treatment matrix and a fixed block size `k`),
  `genCMatrix` (blocks of varying size, `{0, 1}` entries), their symmetry, the zero row sums,
  positive semidefiniteness for `{0, 1}` matrices and a quadratic-form expansion
  (`dotProduct_cMatrix_mulVec`); the smallest contrast eigenvalue (`contrastMinEigenvalue`); and
  Takeuchi's E-optimality of group-divisible designs with `λ₂ = λ₁ + 1` among binary designs
  with the same block size and number of blocks (`IsGroupDivisibleDesign.eOptimal_cMatrix`).
  Groups there have size at least `2`, but a single group is allowed, and a group-divisible
  design with one group is a `2`-design; so that theorem contains the E-optimality of a
  `2`-design among binary designs with the same `v`, `b` and `k`. 3.4 here admits non-binary
  competitors, does not assume that a `2`-design exists, and states the equality case; the
  linear model, estimability, the `F` law and the A- and D-criteria are not in that file. In
  `PaperLib/Combinatorics/SpectralGraph/WeightedLaplacianSpectrum.lean` of the same commit,
  `Matrix.rank_outLaplacian_eq_sub_card_connectedComponent` gives the rank of the Laplacian of a
  symmetric nonnegative weight matrix as `v` minus the number of components, which is the
  second item of 1.2 once `C` is written as such a Laplacian.
- google-deepmind/formal-papers-2023 (commit `b3424c5cd`),
  `arxiv/2308.16401/Papers/arxiv_2308_16401/Optimality.lean` and `AOptimality.lean`:
  variance balance of spanning bipartite block designs, and
  `IsInClassOmega.isAOptimum_of_equal_eigenvalues`: in a class of such designs whose
  interaction eigenvalues are positive with a fixed sum, a design with equal eigenvalues is
  A-optimal (a different model, with interaction contrasts).
- facebookresearch/atlas-lean (commit `9b10bd321`),
  `MathlibExt/Probability/Statistics/WithinEstimator.lean`: `lsdv_slope_within_normal_eq` and
  `lsdv_normal_eq_of_within_normal_eq`, the equivalence of the normal equations of a regression
  on group dummies and regressors with those of the group-demeaned regression (with the
  treatment indicators as regressors this is the normal-equation form of the first item of 1.3).
  `MathlibExt/Combinatorics/EndpointMapMultigraph/WeightedLaplacian.lean`:
  `EndpointMapMultigraph.rank_laplacian_add_card_connectedComponent`, the rank of the weighted
  Laplacian of a multigraph with positive weights plus its number of components.
- ericwang2004/combinatorial-designs-formalization and the Lean library of Wang and Uskuplu
  (ITP 2026) formalize `2`-designs and Fisher's inequality; no linear model.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph.fromRel` (`Mathlib/Combinatorics/SimpleGraph/Basic.lean`): the graph with
  `Adj a b ↔ a ≠ b ∧ (r a b ∨ r b a)`.
- `SimpleGraph.lapMatrix_mulVec_eq_zero_iff_forall_adj`,
  `SimpleGraph.card_connectedComponent_eq_finrank_ker_toLin'_lapMatrix`
  (`Mathlib/Combinatorics/SimpleGraph/LapMatrix.lean`): for a finite graph with decidable
  adjacency, `L x = 0` iff `x` is constant on edges, and the number of components is the
  dimension of `ker L`; used in 1.2.
- `Matrix.PosSemidef.dotProduct_mulVec_zero_iff` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`):
  for a positive semidefinite matrix, `x ⬝ᵥ A x = 0` iff `A x = 0`; used in 1.2.
- `Matrix.rank_eq_finrank_range_toLin`, `LinearMap.finrank_range_add_finrank_ker`,
  `Matrix.rank_le_card_width`: rank–nullity and the rank bound; used in 1.2 and 2.2.
- `Submodule.starProjection` and `Submodule.inner_starProjection_left_eq_right`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`); used in 1.1, 1.3, 1.5.
- `Matrix.IsHermitian.spectral_theorem`, `Matrix.IsHermitian.det_eq_prod_eigenvalues`
  (`Mathlib/Analysis/Matrix/Spectrum.lean`); used in 3.2 and 3.3.
- `Real.geom_mean_le_arith_mean_weighted` (`Mathlib/Analysis/MeanInequalities.lean`): weighted
  arithmetic–geometric means for nonnegative reals; used in 3.3.
- `Finset.sum_mul_sq_le_sq_mul_sq` (`Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`):
  the Cauchy–Schwarz inequality for finite sums; used in 3.2.
- `Submodule.starProjection_minimal`, `Submodule.orthogonal_orthogonal`,
  `Submodule.finrank_add_finrank_orthogonal`: the projection is the closest point, `Kᗮᗮ = K`, and
  `dim K + dim Kᗮ = dim E`; used in 1.3 and 1.5.

### From Tau Ceti

- `TauCeti.Probability.noncentralFMeasure`
  (`TauCeti/Probability/Distributions/NoncentralF/Basic.lean`): the noncentral `F` law with real
  degrees and noncentrality in `ℝ≥0`; the law of 1.5 and 2.2.

### From TauCetiRoadmap.GaussianLinearModels

- `groupMean` (4.1) and `IsCenteredWithCovariance` (2.1), copied verbatim.
- `isLeastSquares_iff_adjoint_apply` (1.1): least squares iff the normal equations, any rank;
  used in 1.3.
- `variance_inner_eq_variance_inner_starProjection_add` (2.3): for white noise and
  `b − a ∈ Lᗮ`, `Var ⟪b, Y⟫ = Var ⟪P_L a, Y⟫ + σ² ‖b − P_L a‖²`; used in 1.4.
- `hasLaw_noncentralF_variance_ratio` (3.6): for orthogonal `K`, `M` of positive dimension and
  `μ ∈ Mᗮ`, the variance ratio has the law `F(dim K, dim M; ‖P_K(μ − m₀)‖²/σ²)`; used in 1.5.

### From TauCetiRoadmap.StronglyRegularGraphsAndDesigns

- `Design.IsTwoDesign` (5.1), copied verbatim; `Design.incMatrix` (5.1).
- `Design.IsTwoDesign.card_blocks_through` (5.1): every point lies on `r = replication v k λ`
  blocks and `r(k − 1) = λ(v − 1)`; used in 2.1.
- `Design.IsTwoDesign.incMatrix_mul_transpose` (5.1): `N Nᵀ = (r − λ) I + λ J` over any
  commutative ring; used in 2.1.
- `Design.IsTwoDesign.rank_incMatrix` (5.1): the real incidence matrix has rank `v`; used in 2.2
  for `b ≥ v`.

### From TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns

- `factorSpace` (1.1), copied verbatim.

## References

- R. A. Bailey and P. J. Cameron, *Using graphs to find the best block designs*, in *Topics in
  Structural Graph Theory*, Cambridge University Press, 2013; arXiv:1111.3768v1,
  https://arxiv.org/abs/1111.3768v1. Theorem 1 (p. 8), §2.4 (p. 9), Theorem 2 and §3.2
  (pp. 10–11), §4.1 (pp. 13–14), §7.2 (p. 26).
- Shalabh, *Analysis of Variance*, Chapter 5, *Incomplete Block Designs*, IIT Kanpur,
  http://home.iitk.ac.in/~shalab/anova/chapter5-anova-incomplete-block-designs.pdf (pp. 9–10,
  16, 31); Chapter 6, *Balanced Incomplete Block Design*,
  http://home.iitk.ac.in/~shalab/anova/chapter6-anova-bibd.pdf (pp. 7, 10–13).
- G. W. Oehlert, *A First Course in Design and Analysis of Experiments*, Freeman, 2000; author's
  PDF http://users.stat.umn.edu/~gary/book/fcdae.pdf, §14.1, pp. 358–365.
