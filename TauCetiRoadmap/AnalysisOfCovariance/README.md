# Roadmap: analysis of covariance

**Summary.** This roadmap builds the exact theory of the analysis of covariance with one covariate.
There are `n` observations `yᵢ`, each in one of finitely many groups (treatments), `k` of them
nonempty, and a covariate `xᵢ` measured on each observation. The parallel-lines model says
`yᵢ = m(g(i)) + β xᵢ + εᵢ`: one regression line per group, with a common slope. Everything is
written through the within-group sums of squares and cross products `E_xx`, `E_xy`, `E_yy`. The
errors are, in turn, absent (the geometry of least squares), of mean zero with covariance `σ²` times
the identity, and Gaussian, `σ` times a standard Gaussian vector with `σ ≠ 0`.

The headline theorems are these.

- *Fit and adjusted means.* The slope of the parallel-lines model is determined by its mean vector
  exactly when `E_xx > 0`. Then the least-squares slope is the pooled within-group slope
  `β̂ = E_xy/E_xx`, the residual sum of squares is `E_yy − E_xy²/E_xx`, and the adjusted mean of
  group `j` is `ȳⱼ − β̂ (x̄ⱼ − x̄)`. The treatment sum of squares adjusted for the covariate is the
  between-group sum of squares of `y − β̂x` minus `(β̂ − b_T)² T_xx`, where `b_T` and `T_xx` are
  the slope and the sum of squares of `x` in the single regression line.
- *Exact tests and intervals.* For Gaussian errors, `E_xx > 0`, `k ≥ 2` and `n > k + 1`, the
  ratio of the adjusted treatment mean square to the residual mean square has the noncentral `F`
  law with `k − 1` and `n − k − 1` degrees of freedom; it is central exactly when the group effects
  are equal. Every combination `∑ cⱼ ȳⱼ,adj` of the adjusted means with `c` nonzero on some
  nonempty group, centred at its mean and studentized with the variance factor
  `∑ cⱼ²/nⱼ + (∑ cⱼ (x̄ⱼ − x̄))²/E_xx`, has Student's law with `n − k − 1` degrees of freedom. When
  separate slopes are allowed in the `q ≥ 2` groups where `x` is not constant and `n > k + q`, the
  test of equal slopes has a noncentral `F` law with `q − 1` and `n − k − q` degrees of freedom,
  central when the slopes are equal.
- *What adjustment buys.* For a covariate `ν + τ Xᵢ` with `X` a standard Gaussian vector
  independent of the errors, `τ ≠ 0`, `σ ≠ 0` and `n > k + 2`, every nonzero contrast
  (`∑ cⱼ = 0`) of the adjusted means has variance exactly `(1 − ρ²)(n − k − 1)/(n − k − 2)` times that of the same contrast of
  the raw means, `ρ` the within-group correlation of covariate and response; and its studentized
  form keeps Student's law unconditionally.

The roadmap rests on GaussianLinearModels: its one-way layout (group means and within-group sums of
squares), its second-order noise, and its laws of the studentized functional and of the variance
ratio, which give every distribution here once the subspaces are identified. The noncentral `F`,
Student and chi-squared laws are Tau Ceti's. The projection identity of partitioned least squares
(1.1) is the geometric device throughout.

## How to read the build

Layer 1 is deterministic: partitioned least squares, the parallel-lines and separate-lines
subspaces, the fitted values, adjusted means and adjusted sums of squares, at every covariate,
including those for which `E_xx = 0`. Layer 2 adds errors with a covariance and gives means and
variances. Layer 3 adds Gaussian errors and gives the exact laws, and treats a Gaussian random
covariate.

## Conventions

- **Namespace.** `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.AnalysisOfCovariance`.
- **Layout.** `ι` is a finite type of observations, `n` its cardinality, and `g : ι → G` assigns a
  group to each observation; `G` is any type with decidable equality and groups may be empty. `k` is
  the number of nonempty groups, the cardinality of the image of `g`, and `nⱼ ≥ 1` the size of a
  nonempty group `j`. Sums over groups run over the nonempty groups. The observation space is
  `EuclideanSpace ℝ ι`; a function `y : ι → ℝ` is identified with the vector `WithLp.toLp 2 y`.
- **Means and sums of squares.** `ȳⱼ = groupMean g y j` is the mean of group `j` and `ȳ` the grand
  mean; `E_xx = withinSS g x`, `E_xy = withinSP g x y`, `E_yy = withinSS g y` are the within-group
  sums of squares and cross products; `T_xx`, `T_xy`, `T_yy` are the same sums for the layout with
  one group, that is about the grand means. `groupMean`, `withinSS` and `betweenSS` are copied from
  GaussianLinearModels 4.1.
- **Junk values.** Division by `0` gives `0`. So the pooled slope `β̂ = pooledSlope g x y` is `0`
  when `E_xx = 0`, and `ancovaRSS g x y = E_yy − E_xy²/E_xx` is then `E_yy`. Statements that hold
  at every covariate say so; the others assume `E_xx > 0`.
- **Subspaces.** `V` is the span of the indicators of the groups (the vectors constant on groups,
  of dimension `k`); `L = parallelLinesSpace g x = V + span{x}` is the mean space of the
  parallel-lines model; `L₁` is the parallel-lines space of the layout with one group, the span of
  the constants and `x` (the single-line model); `L' = separateLinesSpace g x` is the span of the
  indicators and of the covariate restricted to each group. `P_K` is the orthogonal projection onto
  `K` (Mathlib's `K.starProjection`) and `Kᗮ` the orthogonal complement.
- **Errors.** Second-order statements assume GaussianLinearModels' `IsCenteredWithCovariance ε
  (σ² · id) P` (copied verbatim): `ε` is square integrable with mean zero and covariance `σ²` times
  the identity; `σ = 0` is allowed. Gaussian statements take `Yᵢ = μᵢ + σ Zᵢ` with `Z` of law
  `stdGaussian (EuclideanSpace ℝ ι)` and `σ ≠ 0`.
- **Laws and degrees of freedom.** `F(a, b; λ)` and `t(ν)` are Tau Ceti's `noncentralFMeasure` and
  `studentTMeasure`, with real degrees of freedom. Every degree of freedom such as `n − k − 1` is a
  real number, and the hypothesis that makes it positive is stated in `ℕ` (`k + 1 < n`).

## Layer 1: the geometry of the parallel-lines model

Everything in this layer is deterministic and holds at every covariate unless a statement says
otherwise.

### 1.1 Partitioned least squares

**Theorem** (`starProjection_sup_eq_add`). For subspaces `A`, `B` of a finite-dimensional real
inner product space, `P_{A ⊔ B} = P_A + P_C` with `C` the image of `B` under `P_{Aᗮ}`.

- `(A ⊔ B) ⊓ Aᗮ = C`, and `dim(A ⊔ B) = dim A + dim C`.
- **One regressor.** For a vector `x`, put `r = P_{Aᗮ} x`. Then
  `P_{A ⊔ span{x}} y = P_A (y − b x) + b x` with `b = ⟪r, y⟫/‖r‖²`, and the squared distance from
  `y` to `A ⊔ span{x}` is `‖P_{Aᗮ} y‖² − ⟪r, y⟫²/‖r‖²`; both hold for `r = 0`, where `b = 0`.
- This is the partialling-out identity of regression, known as the Frisch–Waugh–Lovell theorem:
  the coefficient of `x` in the fit on `A ⊔ span{x}` is the coefficient of the regression of the
  residual `P_{Aᗮ} y` on the residual `r`.

*Route.* Every `b ∈ B` is `P_A b + P_{Aᗮ} b` (Mathlib
`Submodule.starProjection_add_starProjection_orthogonal`), so `B ≤ A ⊔ C`, and
`P_{Aᗮ} b = b − P_A b` gives `C ≤ A ⊔ B`; hence `A ⊔ B = A ⊔ C`, and `C ≤ Aᗮ`. For `u`, the vector
`v = P_A u + P_C u` lies in `A ⊔ C`; `u − v` is orthogonal to `A` because `u − P_A u` is and
`P_C u ∈ C ≤ Aᗮ`, and orthogonal to `C` because `u − P_C u` is and `P_A u ∈ A ⟂ C`. So
`v = P_{A ⊔ B} u` (Mathlib `Submodule.eq_starProjection_of_mem_of_inner_eq_zero`). The meet
identity follows: an element of `A ⊔ B` orthogonal to `A` equals its own projection
`P_A w + P_C w = P_C w ∈ C`. The dimension count is `Submodule.finrank_add_inf_finrank_orthogonal`
with `A ≤ A ⊔ B`. For one regressor `C = span{r}`, `P_C y = (⟪r, y⟫/‖r‖²) r` (Mathlib
`Submodule.starProjection_singleton`, valid for `r = 0`), and
`P_A y + b (x − P_A x) = P_A (y − b x) + b x`; the distance follows from Pythagoras, since
`y − P_{A ⊔ B} y = P_{Aᗮ} y − P_C y` with `P_C y ⟂ P_{Aᗮ} y − P_C y`. (Proved here.)

**Checks.**

- `A = span{(1, 1, 1)}`, `B = span{(0, 1, 2)}` in `ℝ³`: `C` is spanned by `r = (−1, 0, 1)`, and for
  `y = (1, 1, 4)` the formula gives `P_A y + (3/2) r = (2, 2, 2) + (−3/2, 0, 3/2) = (1/2, 2, 7/2)`,
  the fit of GaussianLinearModels' first Check of 1.4, with `b = 3/2`.
- `B ≤ A`: `C = 0` and `P_{A ⊔ B} = P_A`. `B ⟂ A`: `C = B` and the identity is the sum of two
  orthogonal projections. Adding `P_A` and `P_B` instead is wrong when `A` and `B` are not
  orthogonal: for `A = B` it gives `2 P_A`.

*Needs:* Mathlib `Submodule.starProjection`,
`Submodule.starProjection_add_starProjection_orthogonal`,
`Submodule.eq_starProjection_of_mem_of_inner_eq_zero`, `Submodule.starProjection_singleton`,
`Submodule.finrank_add_inf_finrank_orthogonal`, `Submodule.norm_sq_eq_add_norm_sq_starProjection`.

### 1.2 The parallel-lines space

Define `withinSP g x y = ∑ᵢ (xᵢ − x̄_{g(i)}) (yᵢ − ȳ_{g(i)})` and
`parallelLinesSpace g x`, the span of the group indicators and of `x`, which is the set of vectors
`(a(g(i)) + b xᵢ)ᵢ` with `a : G → ℝ` and `b` real.

**Theorem** (`finrank_parallelLinesSpace_and_slope_unique`). `dim L = k + 1` if `E_xx > 0` and
`dim L = k` if `E_xx = 0`; and the slope `b` of a vector `(a(g(i)) + b xᵢ)ᵢ` is determined by the
vector (equal vectors have equal slopes) if and only if `E_xx > 0`.

- `P_V y = (ȳ_{g(i)})ᵢ`, so `‖y − P_V y‖² = withinSS g y`, and `x − P_V x = r_x` with
  `r_x,i = xᵢ − x̄_{g(i)}`, `‖r_x‖² = E_xx` and `⟪r_x, y⟫ = E_xy`. Hence `x ∈ V` exactly when
  `E_xx = 0`.
- **Treatment contrasts.** For nonempty groups `j ≠ j'`, the difference of intercepts
  `a(j) − a(j')` is determined by the vector if and only if `E_xx > 0` or `x̄ⱼ = x̄ⱼ'`.

*Route.* The indicators of the nonempty groups are nonzero and pairwise orthogonal, hence linearly
independent (Mathlib `linearIndependent_of_ne_zero_of_inner_eq_zero`), and the indicator of an
empty group is `0`; so `dim V = k`. The vector `(ȳ_{g(i)})ᵢ` lies in `V`, and `y − (ȳ_{g(i)})ᵢ`
sums to zero over each group, so it is orthogonal to every indicator; this is `P_V y`
(`Submodule.eq_starProjection_of_mem_of_inner_eq_zero`). Since `r_x` sums to zero over each group,
`⟪r_x, y⟫ = ∑ᵢ (xᵢ − x̄_{g(i)}) yᵢ = E_xy`. By 1.1 with `A = V` and `B = span{x}`,
`dim L = k + dim span{r_x}`, which is `k + 1` when `E_xx > 0` and `k` otherwise. If
`a(g(i)) + b xᵢ = a'(g(i)) + b' xᵢ` for all `i`, then `(b − b') x ∈ V`, so `b = b'` when
`x ∉ V`. If `E_xx = 0`, then `xᵢ = x̄_{g(i)}`, and `a'(j) = a(j) + x̄ⱼ`, `b' = b − 1` give the same
vector with another slope. For the contrasts: when `E_xx > 0` the slope is determined, and then
`a(j) = vᵢ − b xᵢ` for any `i` in group `j`; when `E_xx = 0` the representations of one vector
are exactly `(a + t x̄, b − t)`, under which `a(j) − a(j')` moves by `t (x̄ⱼ − x̄ⱼ')`. (Proved
here.)

**Checks.**

- Two groups, of observations 1–2 and 3–4, with `x = (0, 2, 1, 3)`: `E_xx = 2 + 2 = 4` and
  `dim L = 3`.
- `x` constant within every group, `x = (1, 1, 3, 3)`: `E_xx = 0`, `x ∈ V`, `dim L = 2`, the slope
  is not determined, and neither is `a(1) − a(2)`, since `x̄₁ = 1 ≠ 3 = x̄₂`.
- `x = (2, 2, 2, 2)`: `E_xx = 0` and the slope is not determined, but `a(1) − a(2)` is, since
  `x̄₁ = x̄₂`. A criterion "contrasts are determined exactly when `E_xx > 0`" would be wrong here.
- Every group a singleton: `E_xx = 0` and `dim L = k = n`.

*Needs:* 1.1; Mathlib `linearIndependent_of_ne_zero_of_inner_eq_zero`,
`Submodule.eq_starProjection_of_mem_of_inner_eq_zero`; GaussianLinearModels' definitions
`groupMean`, `withinSS` (copied).

### 1.3 The pooled slope, the fit and the adjusted means

Define `pooledSlope g x y = E_xy/E_xx`, `ancovaRSS g x y = E_yy − E_xy²/E_xx` and the adjusted mean
`adjustedMean g x y j = ȳⱼ − β̂ (x̄ⱼ − x̄)`, with `x̄` the grand mean of `x`.

**Theorem** (`starProjection_parallelLinesSpace`). For every covariate, the fitted values of the
parallel-lines model are `(P_L y)ᵢ = ȳ_{g(i)} + β̂ (xᵢ − x̄_{g(i)})`, and
`‖y − P_L y‖² = E_yy − E_xy²/E_xx` (Oehlert, §17.1, pp. 455–456, and Gregory, slides 8 and 14–15,
for the model and its residual sum of squares, defined by the fit; the formulas are proved here).

**Theorem** (`sum_sq_eq_ancovaRSS_iff`). If `E_xx > 0`, then
`∑ᵢ (yᵢ − a(g(i)) − b xᵢ)² = E_yy − E_xy²/E_xx` if and only if `b = β̂` and
`a(j) = ȳⱼ − β̂ x̄ⱼ` for every nonempty group `j`.

- For every covariate, `E_yy − E_xy²/E_xx` is the least value of `∑ᵢ (yᵢ − a(g(i)) − b xᵢ)²` over
  `a` and `b`.
- The adjusted mean of group `j` is the fitted line of group `j` evaluated at the grand mean `x̄`,
  `â(j) + β̂ x̄` (Oehlert, §17.1, p. 456; Gregory, slide 19). The difference of two adjusted means
  is the difference of the intercepts and does not depend on the reference value `x̄`.
- With one group (`k = 1`) the model is simple linear regression, the case treated by
  GaussianLinearModels 4.3: `β̂ = T_xy/T_xx` and the residual sum of squares is
  `T_yy − T_xy²/T_xx`.

*Route.* By 1.1 with `A = V`, `B = span{x}` and 1.2, `P_L y = P_V y + (E_xy/E_xx) r_x`, which is
the formula (when `E_xx = 0`, `r_x = 0` and both sides are `P_V y`), and
`‖y − P_L y‖² = ‖y − P_V y‖² − E_xy²/E_xx`. For the second theorem, the vector
`v = (a(g(i)) + b xᵢ)ᵢ` lies in `L`, and `‖y − v‖² = ‖y − P_L y‖² + ‖P_L y − v‖²`; so equality
holds exactly when `v = P_L y = (ȳ_{g(i)} − β̂ x̄_{g(i)} + β̂ xᵢ)ᵢ`, and by the uniqueness of the
slope in 1.2 this means `b = β̂` and then `a(g(i)) = ȳ_{g(i)} − β̂ x̄_{g(i)}` for every `i`. The
first bullet is `Submodule.starProjection_minimal` with `L` the set of vectors `v`. (Proved here.)

**Checks.**

- The groups of the first Check of 1.2, `x = (0, 2, 1, 3)`, `y = (1, 3, 5, 4)`: `E_xx = 4`,
  `E_xy = 1`, `E_yy = 5/2`, `β̂ = 1/4`, residual sum of squares `5/2 − 1/4 = 9/4`; group means of
  `y` are `2` and `9/2`, of `x` are `1` and `2`, `x̄ = 3/2`, and the adjusted means are
  `2 + 1/8 = 17/8` and `9/2 − 1/8 = 35/8`.
- `x` constant within groups: `β̂ = 0` by the junk value, the fit is the one-way fit, and the
  minimizers form a line (the second theorem needs `E_xx > 0`).
- The pooled within-group slope is not the slope `b_T = T_xy/T_xx` of the single line: in the first
  Check `T_xx = 5`, `T_xy = 7/2` and `b_T = 7/10 ≠ 1/4`.

*Needs:* 1.1, 1.2; Mathlib `Submodule.starProjection_minimal`,
`Submodule.norm_sq_eq_add_norm_sq_starProjection`.

### 1.4 The adjusted treatment sum of squares

Define `adjustedTreatmentSS g x y` as the residual sum of squares of the single-line model minus
that of the parallel-lines model, `(T_yy − T_xy²/T_xx) − (E_yy − E_xy²/E_xx)`; in Lean the first
term is `ancovaRSS` of the layout with one group.

**Theorem** (`adjustedTreatmentSS_eq`). For every covariate,
`adjustedTreatmentSS g x y = ‖P_L y − P_{L₁} y‖²`, and
`adjustedTreatmentSS g x y = B(y − β̂ x) − (β̂ − b_T)² T_xx`, where `B(u) = ∑ᵢ (ū_{g(i)} − ū)²` is
the between-group sum of squares (`betweenSS`), `b_T = T_xy/T_xx` and `T_xx = ∑ᵢ (xᵢ − x̄)²`
(Gregory, slides 15–16, and Oehlert, §17.1, p. 455, define it as the difference of residual sums of
squares; the second form is proved here).

- `B(y − β̂ x) = ∑ⱼ nⱼ (ȳⱼ,adj − ȳ)²`: the one-way analysis of variance of the covariate-corrected
  responses `y − β̂ x` measures the spread of the adjusted means about `ȳ`, and it exceeds the
  adjusted treatment sum of squares by exactly `(β̂ − b_T)² T_xx`; the two agree exactly when
  `β̂ = b_T` or `T_xx = 0`.
- `adjustedTreatmentSS g x y ≥ 0`, and it is `0` for every `y` when `k ≤ 1`.
- The covariate sum of squares `E_yy − ancovaRSS g x y = E_xy²/E_xx` is `‖P_L y − P_V y‖²`
  (Gregory, slide 15).

*Route.* `L₁ ≤ L`, since the constant vector is the sum of the indicators of the nonempty groups.
Put `v = P_L y − P_{L₁} y`. It lies in `L` and is orthogonal to `L₁`, because `P_{L₁} P_L = P_{L₁}`
(Mathlib `Submodule.starProjection_comp_starProjection_of_le`); and `y − P_{L₁} y = (y − P_L y) + v`
with `y − P_L y ⟂ L ∋ v`. So `‖y − P_{L₁} y‖² = ‖y − P_L y‖² + ‖v‖²`, and 1.3 for the two layouts
gives the first identity. By 1.3, `vᵢ = uᵢ + (β̂ − b_T) wᵢ` with
`uᵢ = (ȳ_{g(i)} − β̂ x̄_{g(i)}) − (ȳ − β̂ x̄)`, the deviation of the group mean of `y − β̂ x` from
its grand mean, and `wᵢ = xᵢ − x̄`. As `w ∈ L₁` and `v ⟂ L₁`, `⟪u, w⟫ = −(β̂ − b_T) ‖w‖²`, hence
`‖v‖² = ⟪v, u⟫ = ‖u‖² − (β̂ − b_T)² ‖w‖²`, with `‖u‖² = B(y − β̂x)` and `‖w‖² = T_xx`. Since
`uᵢ = ȳ_{g(i)},adj − ȳ`, the first bullet follows. With one nonempty group `V` is the line of
constants and `L = L₁`. The last bullet is 1.1 with `A = V`. (Proved here.)

**Checks.**

- First Check of 1.3: `T_yy = 35/4`, single-line residual sum of squares `35/4 − (7/2)²/5 = 63/10`,
  so the adjusted treatment sum of squares is `63/10 − 9/4 = 81/20`. The adjusted means deviate
  from `ȳ = 13/4` by `∓9/8`, so `B(y − β̂ x) = 4 · 81/64 = 81/16`, and
  `81/16 − (1/4 − 7/10)² · 5 = 81/16 − 81/80 = 81/20`. The covariate sum of squares is `1/4`.
- The same groups, `x = (2, 2, 2, 2)`, `y = (1, 2, 4, 7)`: `E_xx = T_xx = 0`, the
  adjusted treatment sum of squares is the one-way between-group sum of squares `16`.
- The same `y` with `x = (1, 1, 3, 3)`: `L = L₁ = V` and the adjusted treatment sum of squares is
  `0`, although the groups differ: the covariate is confounded with the groups.
- One group, `x = (0, 1, 5)`, `y = (2, 3, 1)`: the adjusted treatment sum of squares is `0`.

*Needs:* 1.1, 1.3; Mathlib `Submodule.starProjection_comp_starProjection_of_le`;
GaussianLinearModels' definition `betweenSS` (copied).

### 1.5 The separate-lines model

Define `groupSP g x y j = ∑_{g(i) = j} (xᵢ − x̄ⱼ)(yᵢ − ȳⱼ)` (so `E_xx^(j) = groupSP g x x j`), the
set `spreadGroups g x` of the nonempty groups with `E_xx^(j) > 0`, of cardinality `q`, the residual
sum of squares `separateLinesRSS g x y = ∑ⱼ (E_yy^(j) − E_xy^(j)²/E_xx^(j))`, and
`separateLinesSpace g x`, the set of vectors `(a(g(i)) + b(g(i)) xᵢ)ᵢ`.

**Theorem** (`separateLines_finrank_and_rss`). For every covariate, `dim L' = k + q`, and
`‖y − P_{L'} y‖² = ∑ⱼ (E_yy^(j) − E_xy^(j)²/E_xx^(j))` (Oehlert, §17.3, pp. 463–464, and Gregory,
slides 30 and 35, for the model and the definition by the fit; the formula is proved here).

- `L ≤ L'`. In a group where `x` is constant the slope of that group is not determined; it adds
  nothing to `L'`, and its term in the sum is `E_yy^(j)` by the junk value.

*Route.* `L'` is the sum of the subspaces `Wⱼ = span{eⱼ, x eⱼ}`, `eⱼ` the indicator of group `j`,
which have disjoint supports and are pairwise orthogonal. Applying 1.1 one group at a time (for
`B ⟂ A` the image of `B` under `P_{Aᗮ}` is `B`), `P_{L'} = ∑ⱼ P_{Wⱼ}`, and within one group 1.2
and 1.3 for the one-group layout on that group give `dim Wⱼ = 1 + [E_xx^(j) > 0]` and the
residual `E_yy^(j) − E_xy^(j)²/E_xx^(j)` on that group. `x = ∑ⱼ x eⱼ` gives `L ≤ L'`. (Proved here.)

**Checks.**

- Oehlert's keyboarding data (Table 17.1, p. 456; groups of four): `q = k = 3`, the parallel-lines
  residual sum of squares is `2528643/6152 ≈ 411.03` and the separate-lines one `≈ 290.76`, a
  difference `≈ 120.27` on `2` degrees of freedom with `6` error degrees of freedom, as in Oehlert's
  Listing 17.3 (`120.27`, `290.76`).
- The first Check of 1.3: every group has two points, `q = 2`, and `L'` contains `y`: the residual
  is `0` and `n − k − q = 0`.

*Needs:* 1.1, 1.2, 1.3.

### Examples

- **Keyboarding** (Oehlert, Example 17.2, Table 17.1 and Listing 17.1, pp. 456–459; `n = 12`,
  `k = 3`). `E_xx = 769/2`, `β̂ = 2799/1538 ≈ 1.8199`, adjusted means `≈ 73.565`, `54.495`,
  `49.440`, residual sum of squares `≈ 411.03`, adjusted treatment sum of squares `≈ 1195.82`,
  covariate sum of squares `≈ 1273.47`: Oehlert prints `1.8199`, `73.57`, `54.50`, `49.44`,
  `411.0`, `1195.8` and `1273.5`. Here `b_T = 1149/508`, `T_xx = 508`, `B(y − β̂ x) ≈ 1295.02` and
  `(β̂ − b_T)² T_xx ≈ 99.21`.
- **VO2 max** (Gregory, slides 3, 11 and 24; two groups of six, covariate age): `β̂ =
  101461/53800 ≈ 1.8859` and adjusted means `≈ 5.190` and `−0.252`, as printed.

### Dependencies

1.2 uses 1.1; 1.3 uses 1.1 and 1.2; 1.4 uses 1.1 and 1.3; 1.5 uses 1.1, 1.2 and 1.3. Mathlib's
orthogonal projections, and GaussianLinearModels' definitions `groupMean`, `withinSS`, `betweenSS`.

## Layer 2: second-order theory

Here `(Ω, P)` is a probability space, `ε` satisfies `IsCenteredWithCovariance ε (σ² · id) P`, and
`Yᵢ = m(g(i)) + β xᵢ + εᵢ` with `m : G → ℝ`, `β` real and the covariate fixed.

### 2.1 Adjusted contrasts

Define, for `c : G → ℝ`, the adjusted contrast `adjustedContrast g x y c = ∑ⱼ cⱼ ȳⱼ,adj` and the
factor `contrastVarianceFactor g x c = ∑ⱼ cⱼ²/nⱼ + (∑ⱼ cⱼ (x̄ⱼ − x̄))²/E_xx`.

**Theorem** (`integral_and_variance_adjustedContrast`). If `E_xx > 0`, the adjusted contrast of `Y`
has mean `∑ⱼ cⱼ (m(j) + β x̄)` and variance `σ²` times `∑ⱼ cⱼ²/nⱼ + (∑ⱼ cⱼ (x̄ⱼ − x̄))²/E_xx`
(Gregory, slide 20, for one adjusted mean and for the difference of two).

- The adjusted mean of group `j` has variance `σ² (1/nⱼ + (x̄ⱼ − x̄)²/E_xx)`, and the difference of
  two has variance `σ² (1/nⱼ + 1/nⱼ' + (x̄ⱼ − x̄ⱼ')²/E_xx)`.
- `β̂` has mean `β` and variance `σ²/E_xx`, and it is uncorrelated with every group mean `ȳⱼ`.

*Route.* The contrast is `⟪a, y⟫` with `aᵢ = c(g(i))/n_{g(i)} − D r_x,i/E_xx`, where
`D = ∑ⱼ cⱼ (x̄ⱼ − x̄)`: indeed `ȳⱼ = ⟪eⱼ/nⱼ, y⟫` and `β̂ = ⟪r_x, y⟫/E_xx` (1.2). On the mean vector
`μ`, `ȳⱼ(μ) = m(j) + β x̄ⱼ` and `β̂(μ) = β` (as `⟪r_x, μ⟫ = β E_xx`), so
`⟪a, μ⟫ = ∑ⱼ cⱼ (m(j) + β x̄)`. The mean of `⟪a, ε⟫` is `0` and its second moment is `⟪a, σ² a⟫`
(the two integral fields of the definition), so the variance is `σ² ‖a‖²` (Mathlib
`ProbabilityTheory.variance_eq_integral`). The two parts of `a` are orthogonal, since `r_x` sums to
zero over each group, and `‖a‖² = ∑ⱼ cⱼ²/nⱼ + D²/E_xx`. The bullets are `c` an indicator, a
difference of indicators, and the functional `⟪r_x, ·⟫/E_xx`, orthogonal to every `eⱼ`. (Proved
here.)

**Checks.**

- Keyboarding: with the residual mean square `411.03/8 ≈ 51.38` in place of `σ²`, the estimated
  standard deviations of the three adjusted means are `≈ 3.641`, `3.722`, `3.943`, as printed by
  Oehlert (Listing 17.1).
- First Check of 1.3, `c = (1, −1)`: the factor is `1/2 + 1/2 + (1 − 2)²/4 = 5/4`.
- `E_xx > 0` is used: for `x` constant within groups the adjusted means are the raw means, of means
  `m(j) + β x̄ⱼ`, which differ from `m(j) + β x̄` when `x̄ⱼ ≠ x̄`.

*Needs:* 1.2, 1.3; GaussianLinearModels 2.1 (the definition, copied); Mathlib
`ProbabilityTheory.variance_eq_integral`.

### Examples

- For two groups and the contrast `c = (1, −1)`, 2.1 is the variance of the adjusted difference
  `ȳ₁ − ȳ₂ − β̂ (x̄₁ − x̄₂)`; it exceeds the variance `σ² (1/n₁ + 1/n₂)` of the raw difference
  `ȳ₁ − ȳ₂` by `σ² (x̄₁ − x̄₂)²/E_xx`. The raw difference has mean `m(1) − m(2) + β (x̄₁ − x̄₂)`, so
  it is unbiased only when `β (x̄₁ − x̄₂) = 0`; the extra variance is the price of removing that
  bias.
- **What the covariate buys.** GaussianLinearModels 2.2 states, for white noise and a subspace
  `K`, `∫ ‖P_K Y‖² ∂P = σ² dim K + ‖P_K μ‖²`. With `K = Vᗮ`, of dimension `n − k`, and
  `P_{Vᗮ} μ = β r_x` (1.2), the one-way residual sum of squares `withinSS g Y` has mean
  `σ² (n − k) + β² E_xx`; with `K = Lᗮ`, of dimension `n − k − 1` when `E_xx > 0`, and
  `P_{Lᗮ} μ = 0`, the residual sum of squares `ancovaRSS g x Y` of 1.3 has mean `σ² (n − k − 1)`.
  Ignoring the covariate inflates the error mean square unless `β = 0` (Oehlert, §17.1,
  pp. 459–460, observes the inflation in Example 17.2). On the keyboarding data the one-way
  residual mean square is `1684.5/9 ≈ 187.17` and the parallel-lines one `≈ 51.38`, a ratio
  `≈ 3.64` (Oehlert: "about 3.6 times larger", p. 459).

### Dependencies

Layer 1 (1.2, 1.3); GaussianLinearModels 2.1 (the definition, copied).

## Layer 3: exact Gaussian theory

Here `Z` has law `stdGaussian (EuclideanSpace ℝ ι)` under `P`, `σ ≠ 0`, and in 3.1 and 3.2
`Yᵢ = m(g(i)) + β xᵢ + σ Zᵢ` with the covariate fixed. Every statistic is a ratio of squared
lengths of projections of `Y`, identified in Layer 1, so each law is an instance of
GaussianLinearModels 3.5 or 3.6 on explicit subspaces.

### 3.1 The tests for treatments and for the covariate

**Theorem** (`hasLaw_noncentralF_adjustedTreatment`). If `E_xx > 0`, `k ≥ 2` and `n > k + 1`, then
`(adjustedTreatmentSS g x Y/(k − 1)) / (ancovaRSS g x Y/(n − k − 1))` has the law
`F(k − 1, n − k − 1; λ)` with `λ = adjustedTreatmentSS g x μ/σ²`, `μᵢ = m(g(i)) + β xᵢ` (Gregory,
slide 16, and Oehlert, §17.1, p. 455, for the central law and the degrees of freedom).

**Theorem** (`hasLaw_noncentralF_covariate`). If `E_xx > 0` and `n > k + 1`, then
`(E_xy(Y)²/E_xx) / (ancovaRSS g x Y/(n − k − 1))` has the law `F(1, n − k − 1; β² E_xx/σ²)`
(Gregory, slide 16, for the central law).

- `λ = 0` exactly when `m` is constant on the nonempty groups: then the first law is the
  Fisher–Snedecor law with `k − 1` and `n − k − 1` degrees of freedom.
- The covariate statistic is the square of `β̂ √E_xx / s` with `s² = ancovaRSS g x Y/(n − k − 1)`,
  and `(β̂ − β) √E_xx / s` has Student's law with `n − k − 1` degrees of freedom.

*Route.* GaussianLinearModels' `hasLaw_noncentralF_variance_ratio` with `M = Lᗮ`, `m₀ = 0` and, for
treatments, `K = L₁ᗮ ⊓ L`. By 1.2, `dim L = k + 1`; `T_xx > 0`, since `x` constant would put `x`
in `V` and give `E_xx = 0`, so 1.2 for the layout with one group gives `dim L₁ = 2`; hence
`dim K = k − 1 ≥ 1` (`Submodule.finrank_add_inf_finrank_orthogonal`) and
`dim M = n − k − 1 ≥ 1` (`Submodule.finrank_add_finrank_orthogonal`). `K ≤ L` is orthogonal to
`M`, and `μ ∈ L ≤ Mᗮ` (`Submodule.le_orthogonal_orthogonal`). The route of 1.4 shows
`P_K y = P_L y − P_{L₁} y` (`Submodule.eq_starProjection_of_mem_of_inner_eq_zero`), so
`‖P_K Y‖² = adjustedTreatmentSS g x Y` by 1.4, and `‖P_M Y‖² = ‖Y − P_L Y‖² = ancovaRSS g x Y` by
1.3 (`Submodule.starProjection_orthogonal_val`); the noncentrality is
`‖P_K μ‖²/σ² = adjustedTreatmentSS g x μ/σ²`. `P_K μ = 0` means `μ ∈ L₁`; as `x ∉ V`, `V` meets
`span{1, x}` only in the constants, which gives the first bullet. For the covariate take
`K = span{r_x}`, of dimension `1`, inside `L`: `‖P_K y‖² = ⟪r_x, y⟫²/E_xx = E_xy²/E_xx` (1.1) and
`‖P_K μ‖² = (β E_xx)²/E_xx`. The second bullet is GaussianLinearModels'
`hasLaw_noncentralT_studentized` with `a = r_x` and `t₀ = β E_xx`. (Proved here.)

**Checks.**

- Keyboarding: the treatment statistic is `(1195.82/2)/(411.03/8) ≈ 11.637` on `(2, 8)` degrees of
  freedom and the covariate statistic `1273.47/51.38 ≈ 24.786` on `(1, 8)`; Oehlert prints `11.64`
  and `24.79`.
- VO2 max: `≈ 9.1788` and `≈ 40.776` on `(1, 9)` degrees of freedom; Gregory prints `9.1788` and
  `40.7759` (slide 17).
- First Check of 1.3 (`n = 4`, `k = 2`, one error degree of freedom): `(81/20)/(9/4) = 9/5` and
  `(1/4)/(9/4) = 1/9`.
- `k = 1` is excluded: the adjusted treatment sum of squares is `0` and the `F` measure with a
  degree `0` is the zero measure. `n = k + 1` is excluded: the residual sum of squares is `0`.
  `E_xx = 0` is excluded: then `L = V`, the residual has `n − k` degrees of freedom, and the stated
  degrees are wrong.

*Needs:* 1.1, 1.2, 1.3, 1.4; GaussianLinearModels 3.5 (`hasLaw_noncentralT_studentized`) and 3.6
(`hasLaw_noncentralF_variance_ratio`); Mathlib `Submodule.finrank_add_inf_finrank_orthogonal`,
`Submodule.finrank_add_finrank_orthogonal`, `finrank_euclideanSpace`,
`Submodule.le_orthogonal_orthogonal`, `Submodule.eq_starProjection_of_mem_of_inner_eq_zero`,
`Submodule.starProjection_orthogonal_val`;
Tau Ceti `noncentralFMeasure`, `noncentralFMeasure_zero_noncentrality`.

### 3.2 Studentized adjusted contrasts

**Theorem** (`hasLaw_studentT_adjustedContrast`). If `E_xx > 0`, `n > k + 1` and `c` is nonzero on
some nonempty group, then with `s² = ancovaRSS g x Y/(n − k − 1)` and `V_c` the factor of 2.1,
`(∑ⱼ cⱼ ȳⱼ,adj − ∑ⱼ cⱼ (m(j) + β x̄)) / √(s² V_c)` has Student's law with `n − k − 1` degrees of
freedom (Gregory, slide 21, for the intervals for one adjusted mean and for a difference).

- **Intervals.** For `q ≥ 0`, the interval `∑ⱼ cⱼ ȳⱼ,adj ± q s √V_c` contains `∑ⱼ cⱼ (m(j) + β x̄)`
  with probability exactly the mass of `t(n − k − 1)` on `[−q, q]`. For a contrast (`∑ⱼ cⱼ = 0`)
  the centre is `∑ⱼ cⱼ m(j)`, free of `β`.

*Route.* GaussianLinearModels' `hasLaw_noncentralT_studentized` with `M = Lᗮ`, the vector `a` of 2.1
(in `L`, and nonzero since `‖a‖² = V_c ≥ ∑ⱼ cⱼ²/nⱼ > 0`) and `t₀ = ⟪a, μ⟫`, which 2.1 computes;
the noncentrality is `0` (Tau Ceti `noncentralTMeasure_zero_noncentrality`), and
`‖a‖ √(‖P_M Y‖²/(n − k − 1)) = √(s² V_c)`. (Proved here.)

**Checks.**

- VO2 max, `c = (1, −1)`: the difference of the adjusted means is `≈ 5.4426`, and `√(s² V_c)` with
  `s² ≈ 70.389/9` and `V_c = 1/6 + 1/6 + (x̄₁ − x̄₂)²/E_xx` is `≈ 1.7965`; Gregory prints the group
  coefficient `−5.4426` with standard error `1.7965` (slide 11), the same contrast with the other
  sign.
- `c = 0` on every nonempty group is excluded: the statistic is `0/0`.

*Needs:* 2.1, 1.3; GaussianLinearModels 3.5 (`hasLaw_noncentralT_studentized`); Tau Ceti
`studentTMeasure`, `noncentralTMeasure_zero_noncentrality`.

### 3.3 The test of equal slopes

Here `Yᵢ = m(g(i)) + b(g(i)) xᵢ + σ Zᵢ` with `b : G → ℝ`.

**Theorem** (`hasLaw_noncentralF_equalSlopes`). If `q ≥ 2` and `n > k + q`, then
`((ancovaRSS − separateLinesRSS)/(q − 1)) / (separateLinesRSS/(n − k − q))`, evaluated at `Y`,
has the law `F(q − 1, n − k − q; λ)` with `λ = (ancovaRSS g x μ − separateLinesRSS g x μ)/σ²`
(Gregory, slide 35, for `q = k`, the central law and degrees `k − 1`, `n − 2k`).

- If `b` is constant on the groups in which `x` is not constant, then `μ ∈ L`, `λ = 0`, and the law
  is the Fisher–Snedecor law with `q − 1` and `n − k − q` degrees of freedom.

*Route.* GaussianLinearModels' `hasLaw_noncentralF_variance_ratio` with `K = Lᗮ ⊓ L'`, `M = L'ᗮ`,
`m₀ = 0`, `μ ∈ L'`. `E_xx = ∑ⱼ E_xx^(j) > 0` since `q ≥ 1`, so `dim L = k + 1` (1.2),
`dim L' = k + q` (1.5), `dim K = q − 1` and `dim M = n − k − q`. As in 1.4,
`‖P_K y‖² = ‖y − P_L y‖² − ‖y − P_{L'} y‖²`, which is `ancovaRSS − separateLinesRSS` by 1.3 and 1.5,
and `‖P_M y‖²` is `separateLinesRSS` by 1.5. In the bullet, the slope of a group with constant `x`
is absorbed in its intercept, so `μ ∈ L`. (Proved here.)

**Checks.**

- Keyboarding: `(120.27/2)/(290.76/6) ≈ 1.241` on `(2, 6)` degrees of freedom; Oehlert prints
  `1.24095` (Listing 17.3).
- Gregory's soybean data (slides 26 and 37; three groups of fifteen): `q = 3`, statistic `≈ 2.494`
  on `(2, 39)`, as printed (`2.4938`).
- `q = k` is not assumed: a group in which `x` is constant contributes an intercept and no slope,
  and the degrees `q − 1` and `n − k − q` count slopes only for the groups with spread. `q ≥ 2` is
  used: with `q = 1` the numerator degree is `0`.

*Needs:* 1.2, 1.3, 1.5; GaussianLinearModels 3.6 (`hasLaw_noncentralF_variance_ratio`); Mathlib
`Submodule.finrank_add_inf_finrank_orthogonal`, `Submodule.finrank_add_finrank_orthogonal`,
`finrank_euclideanSpace`.

### 3.4 A Gaussian random covariate

Here `(X, Z)` has the law `stdGaussian ⊗ stdGaussian` on `EuclideanSpace ℝ ι × EuclideanSpace ℝ ι`
(independent standard Gaussian vectors), the covariate is `xᵢ = ν + τ Xᵢ` with `τ ≠ 0`, and
`Yᵢ = m(g(i)) + β xᵢ + σ Zᵢ`; `c` is a contrast, `∑ⱼ cⱼ = 0`. The covariate is not affected by the
groups, as in a randomized experiment.

**Theorem** (`variance_adjustedContrast_randomCovariate`). If `n > k + 2`, the adjusted contrast has
variance `σ² (∑ⱼ cⱼ²/nⱼ) (n − k − 1)/(n − k − 2)`, and the unadjusted contrast `∑ⱼ cⱼ ȳⱼ` has
variance `(σ² + β² τ²) ∑ⱼ cⱼ²/nⱼ`.

**Theorem** (`hasLaw_studentT_adjustedContrast_randomCovariate`). If `σ ≠ 0`, `n > k + 1` and `c` is
nonzero on some nonempty group, the studentized adjusted contrast of 3.2, centred at
`∑ⱼ cⱼ m(j)`, has Student's law with `n − k − 1` degrees of freedom.

- **The variance-reduction factor.** When `σ² + β² τ² > 0` and `c` is nonzero on some nonempty
  group, the ratio of the two variances is
  `(1 − ρ²)(n − k − 1)/(n − k − 2)`, with `ρ² = β² τ²/(σ² + β² τ²)` the squared correlation of
  `xᵢ` and `Yᵢ` within a group. Adjustment lowers the variance of a contrast nonzero on some
  nonempty group exactly when `ρ² > 1/(n − k − 1)`.

*Route.* For the first theorem write `w = (c(g(i))/n_{g(i)})ᵢ ∈ V`, so that `∑ⱼ cⱼ ȳⱼ = ⟪w, Y⟫`, and
`D = ∑ⱼ cⱼ (x̄ⱼ − x̄) = ∑ⱼ cⱼ x̄ⱼ = τ ⟪w, X⟫` (the shift `ν` and `x̄` cancel because `∑ⱼ cⱼ = 0`).
The unadjusted contrast is `∑ⱼ cⱼ m(j) + β τ ⟪w, X⟫ + σ ⟪w, Z⟫`, with independent terms of variances
`β² τ² ‖w‖²` and `σ² ‖w‖²`, and `‖w‖² = ∑ⱼ cⱼ²/nⱼ`. For the adjusted contrast `A`, fix `X`: on
`E_xx > 0`, 2.1 with `ε = σ Z` gives conditional mean `∑ⱼ cⱼ m(j)` and conditional second moment about it `σ² (‖w‖² + D²/E_xx)`; by
Fubini on the product law (Mathlib `MeasureTheory.integral_prod`), `Var A = σ² (‖w‖² + E[D²/E_xx])`.
That `σ Z` is white noise of variance `σ²` (stated in prose in GaussianLinearModels 2.1) is
immediate from Mathlib: `Z` is square integrable (`IsGaussian.memLp_two_id`), has mean `0`
(`integral_id_stdGaussian`) and covariance the inner product (`covarianceBilin_stdGaussian`).
The event `E_xx = 0` is null: `E_xx = τ² ‖P_{Vᗮ} X‖²`, whose law is `τ²` times `χ²(n − k)` (Tau Ceti
`Submodule.map_norm_sq_starProjection_stdGaussian`), without atoms (`chiSquaredMeasure_singleton`).
`⟪w, X⟫ = ⟪w, P_V X⟫` is independent of `‖P_{Vᗮ} X‖²` (Tau Ceti
`iIndepFun_orthogonalProjectionOnto_stdGaussian` for the orthogonal pair `V`, `Vᗮ`) and has second
moment `‖w‖²`, so `E[D²/E_xx] = ‖w‖² E[1/χ²(n − k)]`; and
`E[1/χ²(ν)] = 2⁻¹ Γ(ν/2 − 1)/Γ(ν/2) = 1/(ν − 2)` for `ν > 2` (Tau Ceti
`integral_rpow_chiSquaredMeasure` with exponent `−1`, and `Real.Gamma_add_one`; integrability by
`integrable_rpow_chiSquaredMeasure_iff`). Hence `Var A = σ² ‖w‖² (1 + 1/(n − k − 2))`. For the
second theorem, the statistic is `T(X, Z)` for a measurable `T`; for every `x` with `E_xx(x) > 0`
the law of `T(x, Z)` is `t(n − k − 1)` by 3.2 (its centre is `∑ⱼ cⱼ (m(j) + β x̄) = ∑ⱼ cⱼ m(j)`),
and this holds for almost every `x`; `MeasureTheory.Measure.prod_apply` gives
`P(T ∈ S) = ∫ P(T(x, Z) ∈ S) dN(x) = t(n − k − 1)(S)` for every measurable `S`. (Proved here.)

**Checks.**

- `n = 12`, groups of sizes `3, 4, 5`, `c = (1, −1, 0)`, `σ = 1.3`, `β = 0.7`, `τ = 1.5`: the
  adjusted difference has variance `1.69 · (7/12) · 8/7 ≈ 1.1267` and the raw one
  `(1.69 + 1.1025) · 7/12 ≈ 1.6290`; `ρ² ≈ 0.3948` and the factor is `(1 − ρ²) · 8/7 ≈ 0.6916`.
- `E[1/χ²(ν)]` is `1`, `1/2` and `1/7` for `ν = 3, 4, 9`; for `ν ≤ 2` it is infinite, which is
  why `n > k + 2` is assumed in the first theorem.
- `τ = 0` is excluded: the covariate is constant, `E_xx = 0`, the adjusted contrast is the raw one,
  of variance `σ² ∑ⱼ cⱼ²/nⱼ`.
- The factor `(n − k − 1)/(n − k − 2)` is the price of estimating `β`: with `β` known the adjusted
  contrast `∑ⱼ cⱼ (ȳⱼ − β x̄ⱼ)` has variance `σ² ∑ⱼ cⱼ²/nⱼ`.

*Needs:* 2.1, 3.2, 1.2; GaussianLinearModels 2.1 (the definition, copied); Tau Ceti
`Submodule.map_norm_sq_starProjection_stdGaussian`,
`iIndepFun_orthogonalProjectionOnto_stdGaussian`, `chiSquaredMeasure_singleton`,
`integral_rpow_chiSquaredMeasure`, `integrable_rpow_chiSquaredMeasure_iff`; Mathlib
`MeasureTheory.integral_prod`, `MeasureTheory.Measure.prod_apply`, `Real.Gamma_add_one`,
`ProbabilityTheory.IsGaussian.memLp_two_id`, `ProbabilityTheory.integral_id_stdGaussian`,
`ProbabilityTheory.covarianceBilin_stdGaussian`.

### Examples

- **Keyboarding** (Oehlert, Listing 17.1): treatments adjusted for keyboarding time give
  `F ≈ 11.64` on `(2, 8)` degrees of freedom, against `F ≈ 6.74` on `(2, 9)` for the one-way
  analysis that ignores the covariate (Oehlert, Listing 17.1, item 7).
- **Equal slopes then adjusted treatments.** On the keyboarding data the slopes test (3.3) gives
  `1.24` on `(2, 6)`, so the parallel-lines model of 3.1 is not contradicted.

### Dependencies

Layers 1 and 2; GaussianLinearModels 2.1, 3.5 and 3.6; Tau Ceti's chi-squared, Student and
noncentral `F` laws and the projection laws of a standard Gaussian vector.

## Scope and ownership

**Owned here.** The partitioned least-squares identity for two subspaces of any rank (1.1); the
parallel-lines space, its dimension and the identifiability of its slope and contrasts (1.2); the
pooled within-group slope, the fit, the residual sum of squares and the adjusted means (1.3); the
adjusted treatment sum of squares and its relation to the adjusted means (1.4); the separate-lines
model (1.5); means and variances of adjusted contrasts (Layer 2); the exact laws of the analysis of covariance and the random-covariate variance and law
(Layer 3).

**Not owned here.**

- GaussianLinearModels states the general least-squares geometry, Gauss–Markov, Cochran's theorem
  and the `t` and `F` laws (its Layers 1 to 3) and one-way analysis of variance, the two-sample `t`
  statistic, simple linear regression and the balanced two-way additive layout (its Layer 4). The
  parallel-lines model with one group is its simple linear regression (4.3), and the model without
  the covariate is its one-way analysis of variance (4.1); neither is restated.
- ImportanceSamplingAndVarianceReduction, Layer 3, states the optimal control-variate coefficients
  (its 3.1; with one control the least variance is `(1 − ρ²) Var Y`) and the asymptotic law of
  the regression estimator with an estimated coefficient for an independent sample (its 3.2). 3.4 above is a finite-sample statement in a different model: groups, an
  estimated slope, and Gaussian errors, where the exact factor is `(1 − ρ²)(n − k − 1)/(n − k − 2)`.
- Not treated: several covariates (the slope becomes `E_xx⁻¹ E_xy` with `E_xx` the Gram matrix of
  the within-group residuals of the covariates, positive definite exactly when the covariates and
  the indicators are linearly independent, and the error degrees become `n − k − p` for `p`
  covariates; the geometry of 1.1 covers it, Layers 1 to 3 here are written for one); covariates
  affected by the treatments (Oehlert, §17.2); covariates in blocked and factorial designs;
  simultaneous intervals (Tukey's and Scheffé's) for adjusted means; random-effects models;
  nonlinear covariate effects.

**Related formal work.** Several public Lean developments prove the partialling-out identity of
1.1 or the slope of 1.3 in other forms; none is a dependency of Tau Ceti, so these are targets here.

- google-deepmind/formal-papers, `PaperLib/Statistics/LinearModel/FrischWaughLovell.lean` (commit
  `91adefe64`, Apache-2.0): `olsHatMatrix_fromCols`, the hat matrix of a partitioned design
  `[X₀ | X₁]` as the hat matrix of `X₀` plus that of the residualized `X₁`, and `multipleOlsEstimate_fromCols_inl_residualMaker`, the
  coefficient form, for matrix designs whose Gram matrix is invertible. 1.1 is the form for
  subspaces of any rank.
- Jiyuan-Tan/CausalSmith, `Causalean/Mathlib/Analysis/InnerProductSpace/FrischWaughLovell.lean`
  (commit `a7085d88d`, Apache-2.0): `fwlCoef_original_minimizes`, the coefficient form for a
  nuisance subspace and finitely many regressors with an invertible residualized Gram matrix.
- facebookresearch/atlas-lean (commit `9b10bd321`):
  `MathlibExt.Biology.StatisticalGenetics.Eigenstrat.exists_frischWaughLovell`
  (`Domains/Biology/StatisticalGenetics/Eigenstrat.lean`), the one-regressor form of 1.1 as an
  existence statement;
  `MathlibExt.Probability.Statistics.WithinEstimator.lsdv_slope_eq_within_estimator`
  (`MathlibExt/Probability/Statistics/WithinEstimator.lean`), that a solution of the normal
  equations of the regression on group indicators and regressors has the within-group slope, for an
  invertible within-group Gram matrix: the slope part of 1.3 for matrix regressors; and
  `frischWaughLovell` and `frischWaughLovell_block`
  (`MathlibExt/LinearAlgebra/Matrix/FrischWaughLovell.lean`), the coefficient form for weighted
  least squares with a symmetric weight matrix, stated for solutions of the normal equations.
- statopia/established-results (commit `6f9d95800`), a statistics benchmark:
  `frisch_waugh_lovell_identity`
  (`statistics-benchmark/frisch_waugh_lovell_identity/input/input.lean`), the coefficient form
  for two full-rank blocks of a matrix design.
- google-deepmind/formal-papers-2024, `arxiv/2408.00618/Papers/arxiv_2408_00618/ContinuousInvariance.lean`
  (commit `cd973309d`, Apache-2.0), a formalization of Kowal's categorical-modifier paper:
  `ancovaMain_covFactor_slope_eq` gives the
  variance factor `1/E_xx` of the slope in a constrained parametrization of the parallel-lines
  model, the slope case of 2.1.

## Exact supplier contracts

### From Mathlib

- `Submodule.starProjection`; `Submodule.starProjection_add_starProjection_orthogonal`
  (`P_K v + P_{Kᗮ} v = v`); `Submodule.eq_starProjection_of_mem_of_inner_eq_zero` (`v ∈ K` and
  `u − v ⟂ K` give `P_K u = v`); `Submodule.starProjection_singleton`
  (`P_{span{v}} w = (⟪v, w⟫/‖v‖²) v`); `Submodule.starProjection_comp_starProjection_of_le`
  (`U ≤ V` gives `P_U P_V = P_U`); `Submodule.starProjection_orthogonal_val`
  (`P_{Kᗮ} u = u − P_K u`); `Submodule.starProjection_minimal`;
  `Submodule.norm_sq_eq_add_norm_sq_starProjection`; `Submodule.le_orthogonal_orthogonal`
  (`Analysis/InnerProductSpace/Projection/Basic.lean`, `Orthogonal.lean`).
- `Submodule.finrank_add_inf_finrank_orthogonal` (`K₁ ≤ K₂` gives
  `dim K₁ + dim (K₁ᗮ ⊓ K₂) = dim K₂`) and `Submodule.finrank_add_finrank_orthogonal`
  (`Analysis/InnerProductSpace/Projection/FiniteDimensional.lean`); `finrank_euclideanSpace`;
  `linearIndependent_of_ne_zero_of_inner_eq_zero`.
- `ProbabilityTheory.variance_eq_integral` (for an a.e. measurable `X`,
  `Var X = ∫ (X − E X)²`); `ProbabilityTheory.HasLaw`; `ProbabilityTheory.stdGaussian`;
  `MeasureTheory.Measure.prod_apply` (`(μ ⊗ ν)(s) = ∫⁻ ν(s_x) dμ(x)` for measurable `s` and
  s-finite `ν`); `MeasureTheory.integral_prod`; `Real.Gamma_add_one`;
  `ProbabilityTheory.IsGaussian.memLp_two_id`, `ProbabilityTheory.integral_id_stdGaussian`,
  `ProbabilityTheory.covarianceBilin_stdGaussian` (a standard Gaussian vector is square
  integrable with mean `0` and covariance the inner product).

### From Tau Ceti

- `TauCeti.Probability.noncentralFMeasure`, `noncentralFMeasure_zero_noncentrality`
  (`NoncentralF/Basic.lean`); `TauCeti.Probability.studentTMeasure` (`StudentT/Basic.lean`);
  `noncentralTMeasure_zero_noncentrality` (`NoncentralT/Basic.lean`; `noncentralTMeasure ν 0 =
  studentTMeasure ν`).
- `TauCeti.Probability.integral_rpow_chiSquaredMeasure` (for `k > 0` and `q > −k/2`,
  `∫ x^q dχ²(k) = 2^q Γ(k/2 + q)/Γ(k/2)`), `integrable_rpow_chiSquaredMeasure_iff`,
  `chiSquaredMeasure_singleton` (no atoms for `k > 0`) (`ChiSquared/Basic.lean`).
- `Submodule.map_norm_sq_starProjection_stdGaussian` (the squared norm of the projection of a
  standard Gaussian vector onto `K` has law `χ²(dim K)`) and
  `TauCeti.Probability.iIndepFun_orthogonalProjectionOnto_stdGaussian` (projections onto pairwise
  orthogonal subspaces are independent) (`Gaussian/Projection.lean`).

### From TauCetiRoadmap.GaussianLinearModels

- Definitions copied verbatim: `groupMean`, `withinSS`, `betweenSS` (4.1) and
  `IsCenteredWithCovariance` (2.1).
- `hasLaw_noncentralT_studentized` (3.5): for `Y = μ + σZ`, `σ ≠ 0`, a subspace `M` of positive
  dimension `ν` with `μ ⟂ M`, and a nonzero `a ⟂ M`, `(⟪a, Y⟫ − t₀)/(‖a‖ √(‖P_M Y‖²/ν))` has the law
  `t(ν; (⟪a, μ⟫ − t₀)/(|σ| ‖a‖))`.
- `hasLaw_noncentralF_variance_ratio` (3.6): for orthogonal `K`, `M` of positive dimensions `k`,
  `ν`, `μ ⟂ M` and any `m₀`, `(‖P_K (Y − m₀)‖²/k)/(‖P_M Y‖²/ν)` has the law
  `F(k, ν; ‖P_K (μ − m₀)‖²/σ²)`.

## References

- G. W. Oehlert, *A First Course in Design and Analysis of Experiments*, W. H. Freeman, 2000; the
  author's free edition, <http://users.stat.umn.edu/~gary/book/fcdae.pdf>.
  Chapter 17, §§17.1–17.3, pp. 453–465: the parallel-lines, single-line and separate-lines models,
  covariate-adjusted means, Example 17.2 with Table 17.1 and Listings 17.1 and 17.3.
- K. Gregory, *STAT 516 Lec 11: Analysis of covariance (ANCOVA)*, lecture slides, University of
  South Carolina, 13 April 2026,
  <https://people.stat.sc.edu/gregorkb/STAT_516_sp_2026/STAT_516_Lec_11.pdf>: the model, full and
  reduced models, the analysis-of-covariance table, variances of adjusted means and intervals, the
  separate-lines model and the test of equal slopes; data of R. O. Kuehl.
