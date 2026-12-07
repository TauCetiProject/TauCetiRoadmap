# Roadmap: two-way analysis of variance and balanced designs

**Summary.** This roadmap builds the exact theory of analysis of variance for observations
classified by several factors. A factor assigns a level to each of `n` observations; the vectors
that depend on the observation only through its level form the factor space, and its effect
space is the part orthogonal to the constant vectors. Two factors have proportional frequencies
when every pair of levels occurs `n_a n_b / n` times, `n_a` and `n_b` being the level counts;
balanced layouts, Latin squares and sets of orthogonal Latin squares are examples. The
observations are Gaussian, `Y = μ + σZ` with `Z` standard Gaussian and `σ ≠ 0`, and the mean `μ`
is additive in the factors or, for two factors, arbitrary on the cells.

The headline theorems are these.

- *Orthogonal factors.* The effect spaces of two factors are orthogonal if and only if the
  factors have proportional frequencies. For finitely many pairwise proportional factors, the
  constants and the effect spaces split the additive model orthogonally, so the total sum of
  squares is the sum of the between-level sums of squares and of a residual sum of squares; in
  the Gaussian additive model these are independent noncentral chi-squared variables, and the
  `F` statistic of each factor has the noncentral `F` law with degrees `m − 1` (`m` levels
  occur) and `ν = n − 1 − ∑ (m_k − 1)`, whenever `m ≥ 2` and `ν ≥ 1`.
- *Interaction.* For two proportional factors with `a` and `b` levels that occur, the
  interaction space has dimension `(a − 1)(b − 1)` and the interaction sum of squares is
  `∑ (ȳ_{cell} − ȳ_{row} − ȳ_{column} + ȳ)²`. For any cell means, the sums of squares of rows,
  columns, interaction and error are independent, and with `a, b ≥ 2` (for a main effect, at
  least two levels of that factor) and `n > ab` the interaction and main-effect `F` statistics
  have exact noncentral `F` laws on `n − ab` error degrees of freedom.
- *Tukey's test for nonadditivity.* In the additive two-factor model with proportional
  frequencies, `a, b ≥ 2` and `ν = n − a − b + 1 ≥ 2`, Tukey's one-degree-of-freedom statistic
  has exactly the Fisher–Snedecor law with degrees `1` and `ν − 1`, whatever the additive mean.
  Its sum of squares is the reduction in residual sum of squares obtained by adding the squared
  fitted values to the additive model.
- *Latin squares.* For `κ` mutually orthogonal Latin squares of order `s` with `κ + 2 ≤ s`, the
  treatment `F` statistic of each square in the additive model of rows, columns and treatments
  has the noncentral `F` law with degrees `s − 1` and `(s − 1)(s − 1 − κ)`; `κ = 1` is the Latin
  square and `κ = 2` the Graeco-Latin square.

Every law is read off GaussianLinearModels, Layer 3 (Cochran's theorem with a mean and the
variance ratio); its one-way layout (4.1) supplies the group means and sums of squares, and its
balanced two-way additive layout (4.4) is a case of Layer 2 here.

## How to read the build

Layer 1 is deterministic geometry: the orthogonality criterion, the additive decomposition and
its sums of squares. Layer 2 reads Layer 1 through Cochran's theorem and the variance ratio of
GaussianLinearModels. Layer 3 adds the cells of two factors and the interaction. Layer 4, on
Layers 1 and 2, is Tukey's test, whose law comes from conditioning on the estimated main
effects. Layer 5 applies Layer 2 to Latin squares.

## Conventions

- **Namespace.** `Suggested.lean` states the targets in the namespace
  `TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns`.
- **Observations.** `ι` is a finite type of observations, `n` its cardinality, and
  `F = EuclideanSpace ℝ ι`; a vector `y` is read as a function `ι → ℝ`. The grand mean is
  `ȳ = (∑ᵢ yᵢ)/n`, which is `0` for `n = 0` by the convention `x/0 = 0`.
- **Factors.** A factor is a map `f : ι → A` to a type of levels with decidable equality; `A`
  may be infinite. A level `a` occurs if `f i = a` for some `i`; `n_a` is the number of such
  `i`, and the number of levels that occur is the cardinality of the image of `f`. For two
  factors `f`, `g`, `n_{ab}` counts the `i` with `f i = a` and `g i = b`, and the cell factor is
  `i ↦ (f i, g i)`, Mathlib's `Function.prod f g`.
- **Means and sums of squares.** `groupMean f y a` (written `ȳ_a`), `withinSS f y` and
  `betweenSS f y = ∑ᵢ (ȳ_{f i} − ȳ)²` are the definitions of GaussianLinearModels, 4.1, copied
  verbatim. `groupMean f y a = 0` for a level that does not occur; such values never enter a sum.
- **Spaces.** `factorSpace f` is the subspace of `F` of vectors `i ↦ h (f i)` for functions
  `h : A → ℝ`; the constant factor `fun _ ↦ ()` gives the line `𝟙` of constant vectors.
  `effectSpace f = factorSpace f ⊓ 𝟙ᗮ`. `P_K` is the orthogonal projection onto `K` (Mathlib's
  `K.starProjection`) and `⟂` is orthogonality of subspaces (Mathlib's `Submodule.IsOrtho`).
- **Proportional frequencies.** `IsProportional f g` means `n_{ab} · n = n_a · n_b` for all
  levels `a`, `b`, in natural numbers. Both sides vanish when `a` or `b` does not occur. For
  `n ≥ 1` it forces every pair of levels that occur to occur together.
- **Families.** A family of factors is `f : ∀ k, ι → C k` over a finite index type `K`, so that
  different factors may have different level types; `m_k` is the number of levels of `f k` that
  occur, and the family is pairwise proportional when `IsProportional (f k) (f l)` for `k ≠ l`.
- **Gaussian observations.** As in GaussianLinearModels, Layer 4: `Z : Ω → F` has law
  `stdGaussian F` under `P`, and `Yᵢ = μᵢ + σ Zᵢ` with `σ ≠ 0`. `χ²(k; λ)`, `F(k, ν; λ)` and
  `F(k, ν)` are Tau Ceti's `noncentralChiSquaredMeasure`, `noncentralFMeasure` and
  `fisherSnedecorMeasure`, with real degrees and `λ ≥ 0`; `χ²(0; 0)` is the Dirac mass at `0`,
  and the `F` measures are the zero measure when a degree is not positive, which is why every `F`
  statement assumes positive degrees.
- **Degrees of freedom** are written in `ℝ` (for example `n − ab` is `(n : ℝ) − a b`), so no
  natural-number subtraction enters a law; dimensions are natural numbers and their formulas are
  stated for `n ≥ 1`, where no subtraction truncates.

## Layer 1: factors, orthogonality and the additive decomposition

### 1.1 Orthogonal factors

Definitions: `factorSpace`, `effectSpace`, `IsProportional` (see the Conventions).

- **Criterion** (`effectSpace_isOrtho_iff`). For factors `f : ι → A` and `g : ι → B` on any
  finite `ι`, the effect spaces of `f` and `g` are orthogonal if and only if `f` and `g` have
  proportional frequencies.

(Proved here; Oehlert, §13.3.3, p. 328, states the direction "balance implies orthogonal
contrasts" for Latin squares.) Route. If `n = 0`, `F = 0` and both sides hold. Let `n ≥ 1` and
write `1_a` for the indicator vector of `{i | f i = a}` and `1` for the constant vector. The
factor space of `f` is spanned by the `1_a` over the levels `a` that occur, and it contains `1`;
so for `v` in it, `v − ȳ_v 1` lies in the effect space, where `ȳ_v` is the mean of `v`, and the
effect space of `f` is spanned by the vectors `u_a = 1_a − (n_a/n) 1`. With
`u'_b = 1'_b − (n_b/n) 1` for `g`,
`⟪u_a, u'_b⟫ = n_{ab} − n_a n_b/n − n_a n_b/n + n_a n_b/n = n_{ab} − n_a n_b/n`.
The effect spaces are orthogonal exactly when all these vanish for `a`, `b` that occur, that
is, when `n_{ab} n = n_a n_b` for those levels; for a level that does not occur both sides of
that equation are `0`.

*Needs:* Mathlib `Submodule.isOrtho_iff_inner_eq`, `Submodule.span_induction`.

**Checks.**

- Counts `n_{ab} = [[1, 2], [2, 4]]` (rows `a`, columns `b`; `n = 9`): `1 · 9 = 3 · 3`,
  `2 · 9 = 3 · 6`, `4 · 9 = 6 · 6`, so the factors are proportional without being balanced, and
  the effect spaces are orthogonal.
- Counts `[[2, 0], [1, 1]]` (`n = 4`): `n_{01} · 4 = 0 ≠ 2 · 1 = n_0 n_1`, and indeed
  `⟪u_0, u'_1⟫ = 0 − 2 · 1/4 = −1/2`.
- If `f` has one level that occurs, its effect space is `0` and `f` is proportional to every
  factor: `n_{ab} = n_b` for that level `a`, and `n_b · n = n · n_b`.

### 1.2 The additive decomposition

Definition: `additiveSpace f = 𝟙 ⊔ ⨆ₖ factorSpace (f k)` for a family `f`.

- **Projection and dimension** (`additiveSpace_starProjection_apply_and_finrank`). Let `n ≥ 1`
  and let the family `f` be pairwise proportional. Then for every `y` and `i`,
  `(P_L y)ᵢ = ȳ + ∑ₖ (ȳ_{f k i} − ȳ)`, with `L` the additive space and `ȳ_{f k i}` the mean of
  `y` over the level `f k i` of `f k`, and `dim L = 1 + ∑ₖ (m_k − 1)`.

(Proved here; Oehlert, §8.6, Display 8.3, p. 180, and §13.3.3, p. 328, for balanced layouts.)
Route. For one factor `f`, the vectors `1_a` over the levels that occur are nonzero and pairwise
orthogonal and span the factor space, which therefore has dimension `m_f`; and
`(P_{factorSpace f} y)ᵢ = ȳ_{f i}`, because `i ↦ ȳ_{f i}` lies in the factor space and
`∑_{f i = a} (yᵢ − ȳ_a) = 0` makes `y − (ȳ_{f i})ᵢ` orthogonal to every `1_a` (this is the
first target of GaussianLinearModels, 4.1). Since
`1` lies in the factor space, it is the orthogonal sum of `𝟙` and the effect space, so the effect
space has dimension `m_f − 1` and `(P_{effectSpace f} y)ᵢ = ȳ_{f i} − ȳ`. Hence
`L = 𝟙 ⊔ ⨆ₖ effectSpace (f k)`, and these subspaces are pairwise orthogonal: the effect spaces
lie in `𝟙ᗮ`, and two of them are orthogonal by 1.1. So `P_L = P_𝟙 + ∑ₖ P_{effectSpace (f k)}`
and the dimensions add.

*Needs:* 1.1; GaussianLinearModels, 4.1 (first target); Mathlib
`Submodule.starProjection_comp_starProjection_of_le`,
`Submodule.finrank_add_finrank_orthogonal`,
`Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`.

**Checks.**

- A `3 × 3` Latin square with its rows, columns and symbols as three factors (`n = 9`, each
  `m_k = 3`): `dim L = 1 + 3 · 2 = 7`; order `5` with rows, columns and two orthogonal squares:
  `dim L = 1 + 4 · 4 = 17`.
- `n = 0` is excluded for the dimension: `L = 0`, while `1 + ∑ₖ (m_k − 1)` is `1` in natural
  numbers.

### 1.3 The sums of squares of the additive layout

Definition: `residualSS f y = ∑ᵢ (yᵢ − ȳ − ∑ₖ (ȳ_{f k i} − ȳ))²`, the residual sum of squares of
the additive fit.

- **Decomposition** (`norm_sq_sub_starProjection_additiveSpace`). For a pairwise proportional
  family and every `y`: `‖y − P_L y‖² = residualSS f y` and
  `∑ᵢ (yᵢ − ȳ)² = ∑ₖ betweenSS (f k) y + residualSS f y`.

(Proved here; Oehlert, §8.6, p. 180, for two balanced factors, and §13.3.3, p. 328, for Latin
squares, where the error sum of squares is found by subtraction.) Route. For `n = 0` every term
is `0`. Otherwise the first identity is the coordinate formula of 1.2. By 1.2,
`y − ȳ 1 = (y − P_L y) + ∑ₖ P_{effectSpace (f k)} y` with pairwise orthogonal terms, and
`‖P_{effectSpace (f k)} y‖² = ∑ᵢ (ȳ_{f k i} − ȳ)² = betweenSS (f k) y`; Pythagoras gives the
second identity.

*Needs:* 1.2; Mathlib `Submodule.norm_sq_eq_add_norm_sq_starProjection`.

**Checks.**

- `3 × 3` Latin square `(r, c) ↦ r + c mod 3`, data by rows `[[10, 12, 9], [11, 15, 13],
  [8, 9, 14]]`: `ȳ = 101/9`, the between sums of squares are `128/9` (rows), `98/9` (columns)
  and `50/9` (symbols), `residualSS = 152/9`, and the total is `428/9`.
- With `K` empty, `L = 𝟙` and `residualSS f y = ∑ᵢ (yᵢ − ȳ)²`.
- Proportionality is used: for counts `[[2, 1], [1, 2]]` (`n = 6`), the cells `(0,0)`, `(0,1)`,
  `(1,0)`, `(1,1)` holding `{1, 2}`, `{3}`, `{4}`, `{5, 6}`, the difference
  `betweenSS` of the cells minus the row and column `betweenSS` is `−31/6`, so the row and
  column sums of squares exceed the between-cell sum of squares and cannot be squared lengths of
  orthogonal pieces of it.

### Examples

- GaussianLinearModels, 4.4, is the case of two factors `I × J × R → I` and `I × J × R → J` of
  a balanced layout: `n_{ij} = r` and `n_i n_j = br · ar = r · n`. Its sums of squares and
  dimension `a + b − 1` are 1.2 and 1.3 there; the randomized complete block design is the case
  `r = 1`.
- Two factors with counts `[[1, 2], [2, 4]]` are orthogonal although no two cells have equal
  counts: proportional frequencies, not balance, is what 1.1 to 1.3 use.

### Dependencies

1.1 uses Mathlib only; 1.2 uses 1.1 and the projection formula of GaussianLinearModels, 4.1
(first target); 1.3 uses 1.2.

## Layer 2: exact laws in the additive layout

In this layer `n ≥ 1`, the family `f` is pairwise proportional, and the mean is additive:
`μᵢ = m + ∑ₖ αₖ (f k i)` for a real `m` and functions `αₖ : C k → ℝ`. Put
`ν = n − 1 − ∑ₖ (m_k − 1)`, the dimension of `Lᗮ` by 1.2.

### 2.1 Independent sums of squares

- **Joint law** (`hasLaw_pi_sumsOfSquares_additive`). The random vector indexed by `K` with one
  extra index for the residual, with entries `betweenSS (f k) Y/σ²` and `residualSS f Y/σ²`, has
  the product law of `χ²(m_k − 1; betweenSS (f k) μ/σ²)` and `χ²(ν; 0)`: the sums of squares are
  independent, with these laws.

(Proved here; Oehlert, §8.6, p. 181, states the independence for balanced factorials.) Route.
`Y/σ = μ/σ + Z`. The effect spaces of the factors and `Lᗮ` are pairwise orthogonal (1.2), so
GaussianLinearModels, 3.2 (`hasLaw_pi_norm_sq_starProjection_add_stdGaussian`, with `v = μ/σ`)
gives independent noncentral chi-squared laws of degrees the dimensions `m_k − 1` and `ν` (1.2)
and noncentralities `‖P_K μ‖²/σ²`. By 1.3, `‖P_{effectSpace (f k)} y‖² = betweenSS (f k) y` and
`‖P_{Lᗮ} y‖² = residualSS f y`, applied to `Y/σ` and to `μ/σ`; `P_{Lᗮ} μ = 0` because `μ ∈ L`.
Both sums of squares are homogeneous of degree two, so dividing `y` by `σ` divides them by `σ²`.

*Needs:* 1.2, 1.3; GaussianLinearModels, 3.2.

**Checks.**

- `K` empty: the single entry is `∑ᵢ (Yᵢ − Ȳ)²/σ²` with law `χ²(n − 1)`, Student's sample
  variance law.
- A factor with one level that occurs has `m_k − 1 = 0`: its `betweenSS` is `0` and `χ²(0; 0)`
  is the Dirac mass at `0`, in agreement.

### 2.2 The `F` test of one factor

- **Noncentral `F`** (`hasLaw_noncentralF_additive`). If moreover `m_k ≥ 2` for the factor
  `f k` and `ν ≥ 1`, then `(betweenSS (f k) Y/(m_k − 1)) / (residualSS f Y/ν)` has the law
  `F(m_k − 1, ν; betweenSS (f k) μ/σ²)`; when `αₖ` is constant on the levels that occur, it is
  `F(m_k − 1, ν)`.

(Oehlert, §8.6, p. 181, for two balanced factors, and §13.3.3, p. 328, for a Latin square.)
Route: GaussianLinearModels, 3.6 (`hasLaw_noncentralF_variance_ratio`) with
`K = effectSpace (f k)`, `M = Lᗮ`, `m₀ = 0`, and `μ ∈ L ≤ Mᗮ`; the two norms are identified by
1.3 and the dimensions by 1.2. For the central case, `betweenSS (f k) μ = 0` when `αₖ` is
constant on the levels that occur, because then `μ − m₀` for a constant `m₀` lies in the span of
the other factor spaces, which is orthogonal to `effectSpace (f k)` by 1.1, and Tau Ceti's
`noncentralFMeasure_zero_noncentrality` applies.

*Needs:* 1.1, 1.2, 1.3; GaussianLinearModels, 3.6; Tau Ceti `noncentralFMeasure_zero_noncentrality`.

**Checks.**

- GaussianLinearModels, 4.4, first Check (`a = b = 2`, `r = 1`, `y = [[1, 2], [3, 6]]`):
  `betweenSS` of the rows `9`, of the columns `4`, `residualSS = 1`, `ν = 4 − 1 − 2 = 1`, and the
  row statistic is `9`, as there.
- `m_k = 1` makes the numerator `0/0` and `ν = 0` (for example a `2 × 2` table with one
  observation per cell and the Latin square `r + c` in `ZMod 2` as a third factor) makes the
  denominator `0/0`; both are
  excluded, and the `F` measure with a degree `0` is the zero measure.

### Examples

- The noncentrality is `betweenSS (f k) μ/σ² = ∑_a n_a (αₖ(a) − ᾱₖ)²/σ²` with
  `ᾱₖ = (∑_a n_a αₖ(a))/n` over the levels that occur; for a factor whose `s` levels each occur
  `s` times in `s²` observations it is `s ∑_a (αₖ(a) − ᾱₖ)²/σ²`.
- The Latin squares of Layer 5 and the balanced layout of GaussianLinearModels, 4.4, are cases.

### Dependencies

2.1 uses 1.2, 1.3 and GaussianLinearModels, 3.2; 2.2 uses 1.1 to 1.3 and GaussianLinearModels, 3.6.

## Layer 3: the two-way layout with interaction

In this layer `f : ι → A` and `g : ι → B` have proportional frequencies, `a` and `b` are their
numbers of levels that occur, and the mean is any function of the cell:
`μᵢ = m (f i, g i)` with `m : A × B → ℝ`.

### 3.1 The interaction decomposition

Definitions: `interactionSpace f g = factorSpace (Function.prod f g) ⊓ (factorSpace f ⊔
factorSpace g)ᗮ`; `interactionSS f g y = betweenSS (Function.prod f g) y − betweenSS f y −
betweenSS g y`.

- **Decomposition** (`interactionSpace_finrank_and_norm_sq`). Let `n ≥ 1`. The interaction space
  has dimension `(a − 1)(b − 1)`, and for every `y`,
  `‖P_{interactionSpace f g} y‖² = interactionSS f g y` and
  `interactionSS f g y = ∑ᵢ (ȳ_{(f i, g i)} − ȳ_{f i} − ȳ_{g i} + ȳ)²`.

(Proved here; Oehlert, §8.6, Display 8.3 and the identity
`∑ n (ȳ_{ij} − ȳ)² = SSA + SSB + SSAB`, p. 180, for balanced layouts.) Route. Proportional
frequencies give `n_{ab} = n_a n_b/n > 0` for levels that occur, so the cell factor has `ab` levels
that occur and, by the one-factor case of 1.2, its factor space `V_c` has dimension `ab`. The
sum `V_f ⊔ V_g` of the two factor spaces is the additive space of the pair (it contains `𝟙`), of
dimension `a + b − 1` by 1.2, and it lies in `V_c`, since a function of `f i` is a function of
`(f i, g i)`. So `V_c` is the orthogonal sum of `V_f ⊔ V_g` and the interaction space, whose
dimension is `ab − a − b + 1`, and `P_{interactionSpace f g} = P_{V_c} − P_{V_f ⊔ V_g}`. In
coordinates this is `ȳ_{(f i, g i)} − (ȳ_{f i} + ȳ_{g i} − ȳ)` by the one-factor case of 1.2 and
by 1.2 for the pair, which gives the last expression. For the squared length,
`‖P_{V_c} y − ȳ 1‖² = betweenSS (Function.prod f g) y` (one-factor case of 1.3) is the sum of
`‖P_{V_f ⊔ V_g} y − ȳ 1‖² = betweenSS f y + betweenSS g y` (1.3 for the pair) and
`‖P_{interactionSpace f g} y‖²`.

*Needs:* 1.2, 1.3; Mathlib `Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`,
`Submodule.starProjection_comp_starProjection_of_le`, `Submodule.finrank_add_finrank_orthogonal`.

**Checks.**

- `2 × 2` layout with two observations per cell, cells `(0,0)`, `(0,1)`, `(1,0)`, `(1,1)` holding
  `{1, 3}`, `{2, 4}`, `{5, 7}`, `{2, 2}`: `ȳ = 13/4`, `betweenSS f y = 9/2`, `betweenSS g y = 9/2`,
  `interactionSS f g y = 25/2`, `withinSS (Function.prod f g) y = 6`, and the total
  `∑ (yᵢ − ȳ)² = 55/2` is their sum.
- Counts `[[1, 2, 1], [2, 4, 2]]`: proportional, `a = 2`, `b = 3`, interaction dimension `2`.
- Proportionality is used: the third Check of 1.3 has `interactionSS = −31/6 < 0`, which is no
  squared length.
- `a = 1` (one row): the interaction space is `0` and `interactionSS f g y = 0`, since the cells
  are the columns and the rows contribute nothing; `(a − 1)(b − 1) = 0`.

### 3.2 Independent sums of squares

- **Joint law** (`hasLaw_pi_sumsOfSquares_interaction`). Let `n ≥ 1`. The vector
  `(betweenSS f Y, betweenSS g Y, interactionSS f g Y, withinSS (Function.prod f g) Y)/σ²` has
  the product law of `χ²(a − 1; betweenSS f μ/σ²)`, `χ²(b − 1; betweenSS g μ/σ²)`,
  `χ²((a − 1)(b − 1); interactionSS f g μ/σ²)` and `χ²(n − ab; 0)`.

(Proved here; Oehlert, §8.6, p. 181, states the independence for balanced layouts.) Route. The
effect spaces of `f` and `g` (orthogonal by 1.1), the interaction space (orthogonal to
`V_f ⊔ V_g`, which contains both effect spaces) and `V_cᗮ` (orthogonal to all three, which lie in
`V_c`) are pairwise orthogonal, of dimensions `a − 1`, `b − 1` (1.2), `(a − 1)(b − 1)` (3.1) and
`n − ab` (3.1, Mathlib `Submodule.finrank_add_finrank_orthogonal`). Apply GaussianLinearModels,
3.2, to `Y/σ = μ/σ + Z` and these four subspaces, and identify the squared lengths by 1.3, 3.1
and the one-factor case of 1.3 for the cells (`‖P_{V_cᗮ} y‖² = withinSS (Function.prod f g) y`).
`P_{V_cᗮ} μ = 0` because `μ` depends only on the cell.

*Needs:* 1.1, 1.2, 1.3, 3.1; GaussianLinearModels, 3.2.

**Checks.**

- `n = ab` (one observation per cell): the error entry is `0` and `χ²(0; 0)` is the Dirac mass
  at `0`.

### 3.3 The `F` test of interaction

- **Noncentral `F`** (`hasLaw_noncentralF_interaction`). If `a, b ≥ 2` and `n > ab`, then
  `(interactionSS f g Y/((a − 1)(b − 1))) / (withinSS (Function.prod f g) Y/(n − ab))` has the law
  `F((a − 1)(b − 1), n − ab; interactionSS f g μ/σ²)`.

(Oehlert, §8.6, p. 181, for balanced layouts and the central case.) Route: GaussianLinearModels,
3.6, with `K` the interaction space, `M = V_cᗮ`, `m₀ = 0`, `μ ∈ V_c ≤ Mᗮ`; norms and dimensions
as in 3.2.

*Needs:* 3.1, 3.2 (its identifications); GaussianLinearModels, 3.6.

**Checks.**

- The `2 × 2 × 2` data of 3.1: the statistic is `(25/2)/(6/4) = 25/3` on degrees `1` and `4`.
- If the mean is additive (`m (a, b) = α a + β b`), `interactionSS f g μ = 0` by 3.1 and the law
  is the central `F((a − 1)(b − 1), n − ab)`.

### 3.4 The `F` test of a main effect in the presence of interaction

- **Noncentral `F`** (`hasLaw_noncentralF_mainEffect`). If `a ≥ 2` and `n > ab`, then
  `(betweenSS f Y/(a − 1)) / (withinSS (Function.prod f g) Y/(n − ab))` has the law
  `F(a − 1, n − ab; betweenSS f μ/σ²)`. Exchanging `f` and `g` gives the column test.

(Oehlert, §8.6, p. 181, for balanced layouts and the central case.) Route: GaussianLinearModels,
3.6, with `K` the effect space of `f`, `M = V_cᗮ`, `m₀ = 0`. For the column test, `IsProportional`
is symmetric and the cells of `(g, f)` are those of `(f, g)` with the coordinates exchanged, so
`withinSS` is unchanged.

*Needs:* 1.2, 1.3, 3.1, 3.2 (its identifications); GaussianLinearModels, 3.6.

**Checks.**

- The `2 × 2 × 2` data of 3.1: the row statistic is `(9/2)/(6/4) = 3` on degrees `1` and `4`.
- The hypothesis tested is `betweenSS f μ = 0`, that the row means of the cell means weighted by
  the column frequencies `n_b/n` agree. For counts `[[1, 2], [2, 4]]` and cell means
  `[[0, 3], [3, 0]]` the unweighted row means are both `3/2`, but the weighted ones are `2` and
  `1`, and `betweenSS f μ = 2`.

### Examples

- Balanced layout `a × b` with `r` observations per cell and
  `m (i, j) = m₀ + αᵢ + βⱼ + γᵢⱼ` with `∑ αᵢ = ∑ βⱼ = 0` and `γ` summing to `0` along rows and
  columns: `betweenSS f μ = b r ∑ αᵢ²`, `betweenSS g μ = a r ∑ βⱼ²` and
  `interactionSS f g μ = r ∑ γᵢⱼ²`. For `a = 2`, `b = 3`, `r = 2`, `α = (1, −1)`,
  `β = (1, 0, −1)`, `γ = [[1, −1, 0], [−1, 1, 0]]` these are `12`, `8` and `8`.
- For errors of mean zero and covariance `σ²` times the identity, with no Gaussian assumption,
  GaussianLinearModels, 2.2, applied to the subspaces of 3.2 gives the expected mean squares
  `E[interactionSS f g Y] = (a − 1)(b − 1) σ² + interactionSS f g μ` and
  `E[withinSS (Function.prod f g) Y] = (n − ab) σ²`, and the same form for the rows and columns.

### Dependencies

3.1 uses 1.2 and 1.3; 3.2 uses 1.1 to 1.3, 3.1 and GaussianLinearModels, 3.2; 3.3 and 3.4 use
3.1, 3.2 and GaussianLinearModels, 3.6.

## Layer 4: Tukey's one degree of freedom for nonadditivity

In this layer `f : ι → A` and `g : ι → B` have proportional frequencies, `a` and `b` levels that
occur, and `L` is the additive space of the pair, of dimension `a + b − 1` by 1.2. Write
`âᵢ = ȳ_{f i} − ȳ`, `b̂ᵢ = ȳ_{g i} − ȳ` and `w(y)ᵢ = âᵢ b̂ᵢ`, and
`R(y) = ∑ᵢ (yᵢ − ȳ_{f i} − ȳ_{g i} + ȳ)²`, which is `residualSS` of the pair and so `‖y − P_L y‖²`
by 1.3.

Definition: `tukeySS f g y = (∑ᵢ âᵢ b̂ᵢ yᵢ)² / ∑ᵢ (âᵢ b̂ᵢ)²`, which is `0` when the denominator is
`0`.

### 4.1 Tukey's sum of squares as a regression sum of squares

- **Squared fitted values** (`norm_sq_starProjection_sup_span_sub`). Let `q` be the vector of
  squared fitted values, `qᵢ = ((P_L y)ᵢ)²`. Then
  `‖P_{L ⊔ span q} y‖² − ‖P_L y‖² = tukeySS f g y`: adding `q` to the additive model reduces the
  residual sum of squares by Tukey's sum of squares.

(Proved here; Oehlert, §9.2.4, p. 218, steps 1–4 of the algorithm, which use `q` divided by
twice the grand mean; the span is the same when `ȳ ≠ 0`, and the statement uses `q` itself.)
Route. *Step 1: `w(y)` is orthogonal to `L`.* `âᵢ` depends only on `f i` (write `â_a`) and `b̂ᵢ`
only on `g i`. For `h : A → ℝ`, proportional frequencies give
`∑ᵢ âᵢ b̂ᵢ h(f i) = ∑_{a,b} n_{ab} â_a b̂_b h(a) = (1/n) (∑_a n_a â_a h(a)) (∑_b n_b b̂_b)`, and
`∑_b n_b b̂_b = ∑ᵢ b̂ᵢ = 0`. Symmetrically for functions of `g i`; the constants are functions of
`f i`. *Step 2.* `(P_L y)ᵢ = ȳ + âᵢ + b̂ᵢ` (1.2), so `qᵢ = (ȳ + âᵢ)² + b̂ᵢ² + 2 ȳ b̂ᵢ + 2 âᵢ b̂ᵢ`,
whose first four terms form a vector of `L`; hence `P_{Lᗮ} q = 2 w(y)`. *Step 3.* `L ⊔ span q`
is the orthogonal sum of `L` and `span (P_{Lᗮ} q) = span w(y)`, so the difference of squared
lengths is `‖P_{span w(y)} y‖² = ⟪w(y), y⟫²/‖w(y)‖² = tukeySS f g y` when `w(y) ≠ 0`; when
`w(y) = 0` both sides are `0`.

*Needs:* 1.2, 1.3; Mathlib `Submodule.starProjection_singleton`,
`Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`.

**Checks.**

- `3 × 3`, one observation per cell, `y = [[1, 2, 4], [2, 3, 7], [3, 5, 11]]`: `R = 64/9`,
  `∑ âᵢ b̂ᵢ yᵢ = 2396/81`, `tukeySS = 358801/51012`; adding the squared fitted values to the
  additive fit reduces the residual sum of squares by the same number.
- By Step 1's computation, `n ∑ᵢ (âᵢ b̂ᵢ)² = betweenSS f y · betweenSS g y`; in the previous Check
  `9 · (2396/81)² / ((218/9)(416/9)) = 358801/51012`.
- `a = 1`: `â = 0`, `w = 0` and `tukeySS = 0`; `span q ≤ L` there, because `P_{Lᗮ} q = 2w = 0`.

### 4.2 Tukey's test is exact

- **Fisher–Snedecor law** (`hasLaw_fisherSnedecor_tukey`). Let `a, b ≥ 2` and
  `ν = n − a − b + 1 ≥ 2`, and let `Yᵢ = m + α(f i) + β(g i) + σ Zᵢ` with `σ ≠ 0` and any `m`,
  `α`, `β`. Then `tukeySS f g Y / ((R(Y) − tukeySS f g Y)/(ν − 1))` has the law `F(1, ν − 1)`.

(Proved here. The statistic was introduced by Tukey (1949) for one observation per cell.
Oehlert, §9.2.4, pp. 217–218, step 5, states the test for a preliminary additive
model; the classical layout is one observation per cell, `ν = (a − 1)(b − 1)`.) Route, by
conditioning on the estimated main effects. Write `E_f`, `E_g` for the effect spaces of `f`, `g`
and `M = Lᗮ`, of dimension `ν` (1.2).

- *Step 1.* By 4.1, `w(y) ∈ M`, so `∑ᵢ w(y)ᵢ yᵢ = ⟪w(y), P_M y⟫`; and `R(y) = ‖P_M y‖²` (1.3).
  `w(y)` depends on `y` only through `X(y) = (P_{E_f} y, P_{E_g} y)`, since `âᵢ = (P_{E_f} y)ᵢ`
  and `b̂ᵢ = (P_{E_g} y)ᵢ` (1.2). So the statistic is `h(X(Y), P_M Y)` with
  `h(x, u) = ⟪e, u⟫² / ((‖u‖² − ⟪e, u⟫²)/(ν − 1))`, `e = w/‖w‖` for `w = w(x) ≠ 0`.
- *Step 2: independence.* `E_f`, `E_g` and `M` are pairwise orthogonal (1.1, and both effect
  spaces lie in `L`). By Tau Ceti's `HasLaw.iIndepFun_orthogonalProjectionOnto_stdGaussian` the
  projections of `Z` onto them are independent; `P_M Y = σ P_M Z` because `μ ∈ L`, and
  `X(Y) = (P_{E_f} μ + σ P_{E_f} Z, P_{E_g} μ + σ P_{E_g} Z)`. So `X(Y)` and `P_M Y` are
  independent.
- *Step 3: the conditional law.* Fix `x` with `w(x) ≠ 0`, put `e = w(x)/‖w(x)‖ ∈ M`,
  `K₁ = span e` and `M₁ = M ⊓ eᗮ`, of dimensions `1` and `ν − 1 ≥ 1`. Then
  `‖P_{K₁} y‖² = ⟪e, P_M y⟫²` and `‖P_{M₁} y‖² = ‖P_M y‖² − ⟪e, P_M y⟫²`, so `h(x, P_M Y)` is the
  variance ratio of GaussianLinearModels, 3.6, for `K₁ ⟂ M₁`, `μ ∈ L ≤ M₁ᗮ` and `m₀ = 0`, with
  noncentrality `‖P_{K₁} μ‖²/σ² = 0`. Its law is `F(1, ν − 1; 0) = F(1, ν − 1)` (Tau Ceti
  `noncentralFMeasure_zero_noncentrality`), the same for every such `x`.
- *Step 4: `w(X(Y)) ≠ 0` almost surely.* Every pair of levels that occur occurs in a cell
  (proportional frequencies, `n ≥ 1`), so `w(x) = 0` exactly when `â = 0` or `b̂ = 0`, that is,
  when `P_{E_f} y = 0` or `P_{E_g} y = 0`. `P_{E_f} Z` has law `stdGaussian E_f`
  (Tau Ceti `HasLaw.orthogonalProjectionOnto_stdGaussian`), which has a density with respect to
  the volume of `E_f` (Tau Ceti `stdGaussian_eq_withDensity_norm`); the volume has no atoms since
  `dim E_f = a − 1 ≥ 1` (Mathlib `MeasureTheory.Measure.IsAddHaarMeasure.nullSingletonClass`). So
  `P_{E_f} Y = 0`, that is `P_{E_f} Z = −P_{E_f} μ/σ`, has probability `0`; likewise for `g`.
- *Step 5: integrate.* By independence the law of `(X(Y), P_M Y)` is the product of the two laws
  (Mathlib `indepFun_iff_map_prod_eq_prod_map_map`). For a Borel set `S`, Mathlib's
  `Measure.prod_apply` writes the probability that `h(X(Y), P_M Y) ∈ S` as the integral over `x`
  of the probability that `h(x, P_M Y) ∈ S`, which is `F(1, ν − 1)(S)` for almost every `x` by
  Steps 3 and 4. `h` is Borel measurable as a composition of inner products, norms and division.

*Needs:* 1.1, 1.2, 1.3, 4.1; GaussianLinearModels, 3.6; Tau Ceti
`HasLaw.iIndepFun_orthogonalProjectionOnto_stdGaussian`,
`HasLaw.orthogonalProjectionOnto_stdGaussian`, `stdGaussian_eq_withDensity_norm`,
`noncentralFMeasure_zero_noncentrality`; Mathlib `indepFun_iff_map_prod_eq_prod_map_map`,
`MeasureTheory.Measure.prod_apply`, `MeasureTheory.withDensity_absolutelyContinuous`,
`MeasureTheory.Measure.IsAddHaarMeasure.nullSingletonClass`.

**Checks.**

- The `3 × 3` data of 4.1: `R − tukeySS = 64/9 − 358801/51012 = 439/5668`, `ν − 1 = 3`, and the
  statistic is `358801/1317 ≈ 272.4` on degrees `1` and `3`, as expected for data close to a
  product of row and column effects.
- `ν ≥ 2` is used: for `a = b = 2` with one observation per cell, `ν = 1`, `M` is a line spanned
  by `w(Y)`, so `tukeySS = R` and the denominator of the statistic is `0/0`; for
  `y = [[1, 2], [3, 6]]` both are `1`.
- Additivity is used: if `μ ∉ L`, then `P_M μ ≠ 0` and `R(Y)/σ²` has the noncentral law
  `χ²(ν; ‖P_M μ‖²/σ²)` (GaussianLinearModels, 3.2), so Step 3 of the route fails.

### Examples

- One observation per cell (`ι = I × J`): `n = ab`, `ν = (a − 1)(b − 1)`, and `R` is the
  interaction sum of squares of 3.1; the test needs `(a − 1)(b − 1) ≥ 2`, so a `2 × 2` table is
  excluded and a `2 × 3` table is the smallest.
- With `r` replicates per cell, `R` pools the interaction and the within-cell sums of squares,
  and the test is exact with `ν = abr − a − b + 1`.

### Dependencies

4.1 uses 1.2 and 1.3; 4.2 uses 1.1 to 1.3, 4.1, GaussianLinearModels, 3.6, and the Tau Ceti
projection laws.

## Layer 5: Latin squares and mutually orthogonal Latin squares

### 5.1 The analysis of a set of orthogonal Latin squares

Definitions: `IsLatinSquare L` for `L : R × C → T`, every row `c ↦ L (r, c)` and every column
`r ↦ L (r, c)` bijective; `AreOrthogonalSquares L M` for `L : R × C → T` and `M : R × C → T'`,
`x ↦ (L x, M x)` bijective (the notions of MathematicalStatisticsFoundations, 9.5, on cells
`R × C`); `squaresResidualSS L y`, the residual sum of squares of the fit
`ȳ + (ȳ_r − ȳ) + (ȳ_c − ȳ) + ∑ₖ (ȳ_{L k (r, c)} − ȳ)` for a family `L : K → R × C → T`.

- **Exact `F` laws** (`hasLaw_noncentralF_latinSquares`). Let `R`, `C`, `T` be finite, `R`
  nonempty, let
  `L k`, for `k` in a finite type `K` with `κ` elements, be Latin squares, pairwise orthogonal,
  `s` the number of symbols, and `κ + 2 ≤ s`. In the model
  `Y(r, c) = m + ρ(r) + γ(c) + ∑ₖ τₖ(L k (r, c)) + σ Z(r, c)` with `σ ≠ 0`, for each `k` the
  statistic `(betweenSS (L k) Y/(s − 1)) / (squaresResidualSS L Y/((s − 1)(s − 1 − κ)))` has the
  law `F(s − 1, (s − 1)(s − 1 − κ); betweenSS (L k) μ/σ²)`.

(Oehlert, §13.3.3, pp. 327–328, for one square, with error degrees `(g − 2)(g − 1)`; §13.4,
pp. 343–344, for Graeco-Latin and hyper-Latin squares, stated without degrees.) Route. `R` is
nonempty and each row is a bijection `C → T`, so `|C| = s ≥ 2`; then each column is a bijection
`R → T`, so `|R| = s`. Rows and columns: `n_{rc} = 1` and `n_r n_c = s · s = n`. A row and the
symbols of a Latin square: each symbol occurs once in each row, so `n_{rt} = 1` and
`n_r n_t = s · s`; likewise for columns. Two orthogonal squares: each pair of symbols occurs in
exactly one cell, `n_{tu} = 1` and `n_t n_u = s · s`. So the family of rows, columns and the `κ`
squares is pairwise proportional with `s` levels each, and `squaresResidualSS L y` is its
`residualSS`. Then 2.2 applies with `ν = s² − 1 − (κ + 2)(s − 1) = (s − 1)(s − 1 − κ) ≥ s − 1 ≥ 1`,
and the mean is additive in the family.

*Needs:* 2.2; MathematicalStatisticsFoundations, 9.5 (the notions).

**Checks.**

- The Latin square of 1.3 (`s = 3`, `κ = 1`, `ν = 2`): the statistic is
  `((50/9)/2) / ((152/9)/2) = 25/76` on degrees `2` and `2`.
- `R` nonempty is used: for `R` and `C` empty every array is vacuously a Latin square, there are
  no observations, and the statistic is the constant `0`.
- `κ + 2 ≤ s` is used: a Graeco-Latin square of order `3` (`(r, c) ↦ r + c` and `r + 2c` in
  `ZMod 3`) has `ν = 2 · 0 = 0` and leaves no error degrees of freedom; order `4` with two squares
  gives `ν = 3`, order `5` with three squares `ν = 4`.

### Examples

- `K` with one element is the Latin square, with error degrees `(s − 1)(s − 2)` as in Oehlert;
  two elements give the Graeco-Latin square, with `(s − 1)(s − 3)`.
- MathematicalStatisticsFoundations, 9.5, gives as instances of its notions the squares
  `(i, j) ↦ i + a j` in `ZMod s` for prime `s` and distinct nonzero `a`; they are Latin and
  pairwise orthogonal, so 5.1 applies to `κ ≤ s − 2` of them.
- The row and column statistics have the laws of 2.2 applied to the row or column factor: the same
  degrees `s − 1` and `(s − 1)(s − 1 − κ)`, with their own noncentralities.

### Dependencies

5.1 uses 2.2 and the notions of MathematicalStatisticsFoundations, 9.5.

## Scope and ownership

**Owned here.** The factor and effect spaces of a factor, proportional frequencies and the
orthogonality criterion; the additive decomposition of a pairwise proportional family, its sums
of squares and exact laws (Layers 1 and 2); the interaction space and sum of squares of two
proportional factors and the exact laws of the two-way layout with interaction (Layer 3); Tukey's
sum of squares, its regression form and its exact law (Layer 4); the exact analysis of Latin
squares and of sets of mutually orthogonal Latin squares (Layer 5). The definitions
`factorSpace`, `effectSpace`, `IsProportional`, `additiveSpace`, `residualSS`,
`interactionSpace`, `interactionSS`, `tukeySS` and `squaresResidualSS` are owned here.

**Taken from GaussianLinearModels and not restated.** The least-squares geometry and nested
models (1.4), means of quadratic forms (2.2), Cochran's theorem with a mean (3.2) and the
variance ratio (3.6), and the one-way layout (4.1), whose `groupMean`, `withinSS` and `betweenSS`
are copied verbatim, with its projection formula for group-constant vectors (4.1, first
target), used in 1.2. Its balanced two-way additive layout (4.4) is the case of Layer 2 described
in the Examples of Layer 1.

**Elsewhere.** The notions of a Latin square and of orthogonal Latin squares belong to
MathematicalStatisticsFoundations, 9.5 ("Latin squares of order `s` and their orthogonality"),
with the squares `(i, j) ↦ i + a j` over `ZMod s` as its instances; that roadmap states them in
its README and declares no Lean definition for them. `IsLatinSquare` and `AreOrthogonalSquares`
in `Suggested.lean` are these notions written on cells `R × C` with separate types of rows,
columns and symbols, so that 5.1 can be stated. Existence of Latin squares and of orthogonal sets
is not a target here. Random and mixed effects, variance components and the intraclass
correlation on the subspaces of Layers 1 and 3 are not treated here. Not treated: unbalanced
layouts with non-proportional frequencies (sequential and adjusted sums of squares), whose
failure of orthogonality is the "only if" of 1.1; three-factor interactions; multiple
comparisons; the randomization distribution of the `F` statistic; incomplete block designs.

**Prior formal work.** Pinned Mathlib and Tau Ceti contain no factor space, interaction space,
Tukey statistic or Latin square; on main, Latin squares appear only in the README of
MathematicalStatisticsFoundations, 9.5 (see above), and no roadmap states a factor space, an
interaction space or a Tukey statistic. Public Lean libraries, none of them a
dependency of Tau Ceti, contain the following related statements, all different from the targets
here.

- google-deepmind/formal-papers (commit `91adefe64`), `PaperLib/Combinatorics/LatinSquare/`:
  `LatinSquare.IsLatinSquare` (`Basic.lean`), Latin squares as `L : α → α → α` with bijective
  rows and columns, and `AreOrthogonalArrays`, `AreMutuallyOrthogonal` (`Orthogonality.lean`),
  orthogonality as bijectivity of the superposition, with a combinatorial theory of Latin squares
  and orthogonal arrays. `IsLatinSquare` and `AreOrthogonalSquares` here are the standard
  definitions, stated on cells `R × C` with three types of rows, columns and symbols. No analysis
  of variance is there.
- google-deepmind/formal-papers-2026 (commit `b24c22670`),
  `arxiv/2609.09030/Papers/arxiv_2609_09030/Diagnostics.lean`: `anova_variance_decomposition`,
  the identity total = rows + columns + interaction + within for a balanced table of cell means
  and cell variances, which is the balanced case of the sums-of-squares partition behind 3.1.
- AItoBit/mathematics (commit `938bd8eba`), `1st year/Introduction to the Practice of Statistics
  David S Moore/Chapter13.lean`: `balanced_anova`, the same partition for a balanced layout
  `y : A → B → K → ℝ` with `|K|` replicates per cell; no distributional statement.
- facebookresearch/atlas-lean (commit `9b10bd321`), `MathlibExt/Probability/Statistics/ANOVA/`:
  `OneWay.lean` proves the one-way central `F` law (`hasLaw_oneWay_ANOVA_F`) and
  `NestedProjector.lean` chi-squared laws of nested projections; `LinearModel/FactorialOLS.lean`
  (`factorial_ols_effects`) gives least-squares contrasts of a balanced `2^k` factorial.
- StatLean/Stat-Lean (commit `b972a0814`), `StatLean/ExperimentalDesign/`: one-way analysis of
  variance (`Analysis/OneWayANOVA.lean`) and the character expansion of two-level factorials
  (`Factorial/TwoLevel.lean`, `factorialParseval`).

## Exact supplier contracts

### From Mathlib

- `Submodule.starProjection`, `Submodule.norm_sq_eq_add_norm_sq_starProjection`,
  `Submodule.starProjection_comp_starProjection_of_le`,
  `Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`,
  `Submodule.finrank_add_finrank_orthogonal`, `Submodule.starProjection_singleton` (the projection
  onto `span {v}` is `⟪v, y⟫/‖v‖² · v`), `Submodule.IsOrtho` and
  `Submodule.isOrtho_iff_inner_eq` (`Mathlib/Analysis/InnerProductSpace/Projection/`,
  `Mathlib/Analysis/InnerProductSpace/Orthogonal.lean`).
- `LinearMap.funLeft` (`Mathlib/Algebra/Module/Equiv/Basic.lean`), `WithLp.linearEquiv`
  (`Mathlib/Analysis/Normed/Lp/WithLp.lean`), `Function.prod`
  (`Mathlib/Logic/Function/Defs.lean`), `EuclideanSpace`.
- `ProbabilityTheory.HasLaw`, `ProbabilityTheory.stdGaussian`,
  `ProbabilityTheory.indepFun_iff_map_prod_eq_prod_map_map` (two random variables are independent
  if and only if their joint law is the product of their laws)
  (`Mathlib/Probability/Independence/Basic.lean`); `MeasureTheory.Measure.prod_apply` (the
  product measure of a measurable set is the integral of the measures of its slices);
  `MeasureTheory.withDensity_absolutelyContinuous`;
  `MeasureTheory.Measure.IsAddHaarMeasure.nullSingletonClass` (an additive Haar measure on a
  nontrivial finite-dimensional real normed space has no atoms); `Measure.pi`.

### From Tau Ceti

All in `TauCeti/Probability/Distributions/`.

- `ProbabilityTheory.HasLaw.iIndepFun_orthogonalProjectionOnto_stdGaussian` and
  `HasLaw.orthogonalProjectionOnto_stdGaussian` (`Gaussian/Projection.lean`): for `X` of law
  `stdGaussian E`, the projections onto pairwise orthogonal subspaces are independent, and the
  projection onto `K` has law `stdGaussian K`.
- `TauCeti.Probability.stdGaussian_eq_withDensity_norm` (`Gaussian/Density.lean`): `stdGaussian E`
  has the density `(2π)^(−dim E/2) exp(−‖x‖²/2)` with respect to the volume.
- `TauCeti.Probability.noncentralChiSquaredMeasure` (`NoncentralChiSquared/Basic.lean`),
  `TauCeti.Probability.fisherSnedecorMeasure` (`FisherSnedecor/Basic.lean`),
  `TauCeti.Probability.noncentralFMeasure` and `noncentralFMeasure_zero_noncentrality`
  (`l = 0` gives `fisherSnedecorMeasure m n`) (`NoncentralF/Basic.lean`).

### From TauCetiRoadmap.GaussianLinearModels

- `groupMean`, `withinSS`, `betweenSS` (4.1), copied verbatim.
- 4.1, first target (README): for `g : ι → G`, the vectors constant on the groups form a
  subspace `L` whose dimension is the number of nonempty groups, and
  `(P_L y)ᵢ = groupMean g y (g i)`.
- 3.2, `hasLaw_pi_norm_sq_starProjection_add_stdGaussian`: for `Z` of law `stdGaussian F`, a
  vector `v` and pairwise orthogonal subspaces `K i`, the vector `(‖P_{K i}(v + Z)‖²)ᵢ` has the
  product law of `χ²(dim K i; ‖P_{K i} v‖²)`.
- 3.6, `hasLaw_noncentralF_variance_ratio`: for `σ ≠ 0`, orthogonal `K`, `M` of positive
  dimensions `k`, `ν`, `μ ∈ Mᗮ` and any `m₀`, `(‖P_K(μ + σZ − m₀)‖²/k) / (‖P_M(μ + σZ)‖²/ν)` has
  the law `F(k, ν; ‖P_K(μ − m₀)‖²/σ²)`.
- 2.2 (README): for errors of mean zero and covariance `σ²` times the identity,
  `E‖P_K Y‖² = σ² dim K + ‖P_K μ‖²`; used in the Examples of Layer 3 only.

### From TauCetiRoadmap.MathematicalStatisticsFoundations

- 9.5 (README): the notions of a Latin square of order `s` and of the orthogonality of two such
  squares. `IsLatinSquare` and `AreOrthogonalSquares` state them, in the standard sense (each
  symbol once in every row and every column; each pair of symbols in exactly one cell), on
  cells `R × C`.

## References

- G. W. Oehlert, *A First Course in Design and Analysis of Experiments*, W. H. Freeman, 2000;
  the author's edition at
  [users.stat.umn.edu/~gary/book/fcdae.pdf](http://users.stat.umn.edu/~gary/book/fcdae.pdf).
  Locators give the section and the printed page: §8.6 (pp. 179–181), §9.2.4 (pp. 217–218),
  §13.3.3 (pp. 327–328), §13.4 (pp. 343–344).
- J. W. Tukey, One degree of freedom for non-additivity, *Biometrics* 5 (1949), no. 3,
  232–242, [doi:10.2307/3001938](https://doi.org/10.2307/3001938): the original proposal of the
  statistic of Layer 4, for a two-way table with one observation per cell.
