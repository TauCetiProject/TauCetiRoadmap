# Roadmap: Wilks' Λ and multivariate analysis of variance

**Summary.** This roadmap builds the exact theory of Wilks' likelihood-ratio statistic in the
Gaussian multivariate linear model. An observation is a row `Yᵣ` of `p` real responses, the rows
are independent with laws `N(μᵣ, S)`, and the mean columns lie in a subspace `L` of the
observation space `ℝᴺ`. For a null subspace `L₀ ≤ L` the error matrix `E` and the hypothesis matrix
`H` are the matrices of inner products of the data columns projected onto `Lᗮ` and onto the part
of `L` orthogonal to `L₀`, and Wilks' statistic is `Λ = det E / det (E + H)`. Wilks' law
`Λ(p, ν, q)` is the law of a product of `p` independent beta variables, the `i`-th (from `0`) with
parameters `(ν − i)/2` and `q/2`.

The headline theorems are these.

- *Wilks' theorem.* If `E` and `H` are independent Wishart matrices of degrees `ν` and `q` and a
  common positive definite scale, with `p ≤ ν` and `q ≥ 1`, then `det E / det (E + H)` has the
  law `Λ(p, ν, q)`. In the linear model with means in `L₀`, `p + dim L ≤ N` and
  `dim L₀ < dim L`, Wilks' statistic has the law `Λ(p, N − dim L, dim L − dim L₀)`, whatever the
  positive definite scale and the mean; in the one-way layout with `k ≥ 2` nonempty groups, a
  common mean and a positive definite scale it has the law `Λ(p, N − k, k − 1)`.
- *Likelihood ratio.* When `E` is positive definite, the Gaussian likelihood attains its maximum
  under each model, and the ratio of the maximum under `L₀` to the maximum under `L` is
  `Λ^(N/2)`.
- *Symmetry and exact `F` laws.* For `p, q ≥ 1`, `Λ(p, ν, q) = Λ(q, ν + q − p, p)`. If `q = 1`
  then `((ν − p + 1)/p)(1 − Λ)/Λ` has Snedecor's law `F(p, ν − p + 1)`; if `q = 2` then
  `((ν − p + 1)/p)(1 − √Λ)/√Λ` has law `F(2p, 2(ν − p + 1))` (both for `1 ≤ p ≤ ν`). If `p = 1`
  then `(ν/q)(1 − Λ)/Λ` has law `F(q, ν)`; if `p = 2` then `((ν − 1)/q)(1 − √Λ)/√Λ` has law
  `F(2q, 2(ν − 1))` (both for `q ≥ 1` and `ν ≥ p`). These two follow from the first two by the
  symmetry, which also replaces `ν` by `ν + q − p`.

The Wishart laws, their congruence property, the projection laws of a standard Gaussian vector and
the beta, gamma and Snedecor laws come from Tau Ceti. GaussianLinearModels is the case `p = 1`:
there Cochran's theorem gives chi-squared laws and the one-way layout gives the `F` test.
QuadraticFormsAndMultivariateTests supplies the law of a Gaussian vector against an independent
Wishart matrix, which is the case `q = 1` seen from Hotelling's side.

## How to read the build

Layer 1 is deterministic: Wilks' ratio, the matrices of projected columns, the one-way
decomposition into within- and between-groups matrices, and the likelihood ratio. Layer 2 is the
analysis of Wilks' law as a law on the line: its Mellin transform, its symmetry and its exact `F`
cases; it uses only the beta and gamma functions. Layer 3, which uses Layers 1 and 2, is the
Gaussian theory: the matrix form of Cochran's theorem, Wilks' theorem, and the test in the linear
model and in the one-way layout.

## Conventions

- **Namespace.** `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.WilksLambdaAndMANOVA`, with Mathlib's `MeasureTheory`, `ProbabilityTheory` and
  Tau Ceti's `TauCeti.Probability` opened.
- **Data.** `p` is the number of responses and `ι` a finite type of `N` observations. A sample is
  `Y : ι → EuclideanSpace ℝ (Fin p)`; its `j`-th column is the vector `r ↦ Y r j` of
  `EuclideanSpace ℝ ι`. Subspaces `K`, `L`, `L₀` are subspaces of `EuclideanSpace ℝ ι`, `P_K` is
  Mathlib's `K.starProjection`, and `dim` is `finrank`.
- **Matrices.** `projectedSSCP K Y` is the symmetric `p × p` matrix with entries
  `⟪P_K yⱼ, P_K yₖ⟫` for the columns `yⱼ` (Mathlib's `Matrix.gram` of the projected columns).
  `wishartGram v` (Tau Ceti) is `∑ᵣ vᵣ vᵣᵀ`, the case `K = ⊤`.
  `wilksLambda E H = det E / det (E + H)`; when `det (E + H) = 0` this is `0` by Lean's
  convention `x / 0 = 0`.
- **Laws.** `N(m, S)` is Mathlib's `multivariateGaussian m S`; for `S` not positive semidefinite
  it is the Dirac mass at `m`. `W(ν, S)` is Tau Ceti's `wishartGramMeasure ν S`, the law of
  `∑ᵣ zᵣ zᵣᵀ` for `ν` independent `N(0, S)` vectors, defined for every natural `ν` (singular laws
  included, `W(0, S)` the Dirac mass at `0`). `Beta(a, b)` is Mathlib's `betaMeasure a b` and
  `F(m, n)` is Tau Ceti's `fisherSnedecorMeasure m n`, the image of `Beta(m/2, n/2)` under
  `u ↦ (n/m) u/(1 − u)`, and the zero measure unless `m, n > 0`.
- **Wilks' law.** `wilksMeasure p ν q` is `Λ(p, ν, q)`: the image under `x ↦ ∏ᵢ xᵢ` of the product
  over `i : Fin p` of `Beta((ν − i)/2, q/2)`. The three parameters are, in this order, the
  dimension, the error degrees of freedom and the hypothesis degrees of freedom; every number
  below is computed in this convention. `Λ(0, ν, q)` is the Dirac mass at `1`.
- **Degenerate parameters.** Mathlib's beta function is `Γ(a)Γ(b)/Γ(a + b)` with `Γ(0) = 0`, so
  `Beta(0, b)` and `Beta(a, 0)` are the zero measure. Hence for `p ≥ 1` and `q = 0` Wilks' law is
  the zero measure, and so it is for `ν < p` (the factor `i = ν` is `Beta(0, q/2)`). The Snedecor
  law is the zero measure for a nonpositive degree. For `ν < p` the statements of Layer 2 hold
  with both sides zero, so they carry no hypothesis `p ≤ ν`; the hypotheses `p ≥ 1` and `q ≥ 1`
  that they do carry are needed, each shown by a Check. The statements of Layer 3 are laws of probability and assume `p ≤ ν` and `q ≥ 1`.
- **Degrees of freedom.** `N − dim L`, `dim L − dim L₀`, `N − k`, `k − 1` and `ν + q − p` are
  natural subtractions; every statement that uses them carries the hypothesis that makes them
  exact.

## Layer 1: sums of squares and products

### 1.1 Wilks' ratio and projected columns

Definitions `wilksLambda` and `projectedSSCP` (Conventions). For orthogonal subspaces `K ⟂ K'`
the columns of `P_{K ⊔ K'} y` are `P_K y + P_{K'} y` with orthogonal summands, so
`projectedSSCP (K ⊔ K') Y = projectedSSCP K Y + projectedSSCP K' Y`. For `L₀ ≤ L`,
`L₀ᗮ = Lᗮ ⊔ (L ⊓ L₀ᗮ)` with orthogonal summands, so `E + H = projectedSSCP L₀ᗮ Y`, the error matrix
of the smaller model (Marden, Section 7.2.5, (7.45)). For an invertible `C` and a shift `M` whose
columns lie in `L₀`, replacing every row `Yᵣ` by `C Yᵣ + Mᵣ` replaces `E` and `H` by `C E Cᵀ` and
`C H Cᵀ`, and `wilksLambda` is unchanged: `det (C E Cᵀ) / det (C (E + H) Cᵀ)` equals
`det C² det E / (det C² det (E + H))`, also when `det (E + H) = 0`.

**Checks.**

- For `p = 1`, `E = 2` and `H = 2`, `wilksLambda E H = 1/2`; for `E = 0`, `H = 0` it is `0/0 = 0`.

### 1.2 The one-way decomposition

For a layout `g : ι → G` (groups `{r | g r = j}`, empty groups allowed), `Ȳⱼ` is the mean of the
rows of group `j` (`groupMeanVec`, Tau Ceti's `finiteMean` over the group) and `Ȳ` the grand mean.
The within-groups matrix is `withinSSCP g Y = ∑ᵣ (Yᵣ − Ȳ_{g r})(Yᵣ − Ȳ_{g r})ᵀ` and the
between-groups matrix `betweenSSCP g Y = ∑ᵣ (Ȳ_{g r} − Ȳ)(Ȳ_{g r} − Ȳ)ᵀ`. The group space is the
span of the indicator vectors of the groups, and the constant space is the span of the all-ones
vector.

**Statement** (`withinSSCP_betweenSSCP_eq`). For every layout and every sample,
`withinSSCP g Y = projectedSSCP (groupSpace g)ᗮ Y`,
`betweenSSCP g Y = projectedSSCP (groupSpace g ⊓ (constantSpace ι)ᗮ) Y`, and
`withinSSCP g Y + betweenSSCP g Y = ∑ᵣ (Yᵣ − Ȳ)(Yᵣ − Ȳ)ᵀ`. (Marden, Section 7.2.5, (7.47)–(7.50),
where (7.49) is Exercise 7.6.6; proved here.)

Route (proved here).
1. For `y ∈ ℝ^ι` let `ȳ_g = (r ↦ mean of y over the group of r)`. It lies in the group space
   (it is `∑ⱼ ȳⱼ 1ⱼ` over the nonempty groups), and `y − ȳ_g` is orthogonal to every indicator
   `1ⱼ`: `∑_{g r = j} (y_r − ȳⱼ) = 0` (Tau Ceti `TauCeti.sum_sub_finiteMean` on the group; an
   empty group gives an empty sum). Hence `P_{groupSpace} y = ȳ_g`. Likewise
   `P_{constantSpace} y` is the constant vector of the mean of `y`.
2. If `ι` is nonempty the all-ones vector is the sum of the indicators of the nonempty groups, so
   `constantSpace ι ≤ groupSpace g`, and the projection onto `groupSpace g ⊓ constantSpaceᗮ` is
   `P_{groupSpace} − P_{constantSpace}`. If `ι` is empty all three matrices are `0`.
3. The mean of the rows is computed coordinatewise (`finiteMean` is a center of mass, and a
   coordinate is linear), so the `j`-th column of `r ↦ Yᵣ − Ȳ_{g r}` is `P_{(groupSpace g)ᗮ} yⱼ`
   and the `j`-th column of `r ↦ Ȳ_{g r} − Ȳ` is `P_{groupSpace ⊓ constantSpaceᗮ} yⱼ`.
   `wishartGram v` is the Gram matrix of the columns of `v` (`coe_wishartGram_eq_gram`), which
   gives the first two identities.
4. The third is 1.1 with `K = (groupSpace g)ᗮ`, `K' = groupSpace g ⊓ constantSpaceᗮ`, whose sum
   is `constantSpaceᗮ`, and step 1 for the constant space.

*Needs:* Tau Ceti `TauCeti.finiteMean`, `TauCeti.sum_sub_finiteMean`, `coe_wishartGram_eq_gram`;
Mathlib `Matrix.gram`, `Submodule.starProjection`.

**Checks.**

- Two groups in the plane: rows `(1, 2), (0, −1)` in group 1 and `(3, 1), (2, 5), (−1, 0)` in
  group 2. Then `withinSSCP = [[55/6, 13/2], [13/2, 37/2]]`,
  `betweenSSCP = [[5/6, 3/2], [3/2, 27/10]] = (6/5) d dᵀ` with `d = Ȳ₁ − Ȳ₂ = (−5/6, −3/2)`, and
  their sum is the scatter matrix of the five rows. Adding a third label that no row uses changes
  nothing.
- One observation per group: the within matrix is `0`; one group: the between matrix is `0`.

### 1.3 The likelihood ratio

`sampleLikelihood M C Y = ∏ᵣ ((2π)ᵖ det C)^(−1/2) exp(−⟪Yᵣ − Mᵣ, C⁻¹ (Yᵣ − Mᵣ)⟫ / 2)`, the product
of the densities of `N(Mᵣ, C)` at `Yᵣ` for positive definite `C`. `gaussianModel L` is the set of
pairs `(M, C)` with every column of `M` in `L` and `C` positive definite.

**Statement** (`exists_isGreatest_sampleLikelihood_div_eq`). Let `L₀ ≤ L` and let the error matrix
`E = projectedSSCP Lᗮ Y` be positive definite, and put `H = projectedSSCP (L ⊓ L₀ᗮ) Y`. Then the
likelihood has a greatest value `ℓ` on `gaussianModel L` and a greatest value `ℓ₀` on
`gaussianModel L₀`, and `ℓ₀ / ℓ = (det E / det (E + H))^(N/2)`. (Marden, (9.49), p. 169, states
this, with proof left to Exercises 9.6.7–9.6.9; Lemma 9.1, pp. 163 and 168, is the maximisation
over the covariance. Proved here.)

Route (proved here).
1. Fix `C` positive definite. With `R = Y − M` and `A = ∑ᵣ Rᵣ Rᵣᵀ`,
   `∑ᵣ ⟪Rᵣ, C⁻¹ Rᵣ⟫ = tr (C⁻¹ A)`. If the columns of `M` lie in `L`, each column of `Y − M` is
   `P_{Lᗮ} yⱼ + (P_L yⱼ − mⱼ)` with orthogonal summands, so `A = E + D` with `D` the Gram matrix
   of the vectors `P_L yⱼ − mⱼ`, positive semidefinite. As `C⁻¹` is positive definite,
   `tr (C⁻¹ D) ≥ 0`, with equality at `mⱼ = P_L yⱼ`. So over the means the likelihood is largest
   at the fitted columns, with exponent `−tr (C⁻¹ E)/2`.
2. Over `C`: put `f(C) = N log det C + tr (C⁻¹ E)`. With `T = E^(1/2) C⁻¹ E^(1/2) / N`, positive
   definite with eigenvalues `λ₁, …, λ_p > 0`, `f(C) − f(E/N) = N ∑ₖ (λₖ − 1 − log λₖ) ≥ 0` by
   `log x ≤ x − 1` (Mathlib `Real.log_le_sub_one_of_pos`). Since `E` is positive definite, `N ≥ 1`
   when `p ≥ 1`, and `E/N` is admissible. Hence the maximum over `gaussianModel L` is
   `ℓ = ((2π)ᵖ det (E/N))^(−N/2) e^(−Np/2)`, attained at `(P_L Y, E/N)` (Marden, Lemma 9.1, (9.15)).
3. Under `L₀` the same two steps apply with `L₀ᗮ`, whose error matrix is `E + H` by 1.1; it is
   positive definite because `H` is positive semidefinite. So
   `ℓ₀ = ((2π)ᵖ det ((E + H)/N))^(−N/2) e^(−Np/2)`, and
   `ℓ₀/ℓ = (det E / det (E + H))^(N/2)` by `det (c A) = cᵖ det A` (Mathlib `Matrix.det_smul`).
4. For `p = 0` every determinant is `1`, every likelihood is `1`, and both sides are `1`.

*Needs:* 1.1; Mathlib `Real.log_le_sub_one_of_pos`, `Matrix.det_smul`, `Matrix.det_mul`,
`Matrix.PosDef`.

**Checks.**

- `p = 1`, `N = 2`, `Y = (0, 2)`, `L` the constant vectors, `L₀ = 0`: `E = 2`, `H = 2`,
  `Λ = 1/2`. The maxima are `(2π · 1)⁻¹ e⁻¹` at mean `1` and variance `1`, and `(2π · 2)⁻¹ e⁻¹` at
  mean `0` and variance `2`; their ratio is `1/2 = Λ^(2/2)`.
- `E` singular: for `p = 1`, `Y ∈ L` gives `E = 0`, and the likelihood at the fitted mean is
  unbounded as `C → 0`, so no greatest value exists.

### Examples

- With `p = 1` the matrices are numbers: `E = ‖P_{Lᗮ} y‖²` is the residual sum of squares and
  `Λ = RSS/RSS₀`, the ratio of the residual sums of squares of GaussianLinearModels (Layer 1.4),
  and 1.3 is the likelihood-ratio bullet of its 3.7 (with `m₀ = 0`).

### Dependencies

Tau Ceti's Gram sums and finite means; Mathlib's projections and matrix determinants.

## Layer 2: Wilks' law

Throughout, `aᵢ = (ν − i)/2` for `i : Fin p`, so `Λ(p, ν, q)` is the law of `∏ᵢ Bᵢ` with
independent `Bᵢ ~ Beta(aᵢ, q/2)`.

### 2.1 The Mellin transform

**Statement** (`integral_rpow_wilksMeasure`). For `q ≥ 1` and real `s > −(ν − p + 1)/2`,
`∫ x^s dΛ(p, ν, q) = ∏ᵢ Γ(aᵢ + s) Γ(aᵢ + q/2) / (Γ(aᵢ) Γ(aᵢ + q/2 + s))`. For `ν < p` both sides
are `0`. (Proved here.)

Route (proved here).
1. If `ν ≥ p`, every `aᵢ ≥ (ν − p + 1)/2 > 0`, and `aᵢ + s > 0`. The product measure is carried by
   `(0, 1)ᵖ`, where `(∏ᵢ xᵢ)^s = ∏ᵢ xᵢ^s` (Mathlib `Real.finsetProd_rpow`), so the integral is
   `∏ᵢ ∫ x^s dBeta(aᵢ, q/2)` (Mathlib `integral_fintype_prod_eq_prod`).
2. Tau Ceti's `integral_rpow_mul_one_sub_rpow_betaMeasure` with exponents `s` and `0` gives
   `beta(aᵢ + s, q/2) / beta(aᵢ, q/2)`, which is the `i`-th factor.
3. If `ν < p`, the factor `i = ν` is `Beta(0, q/2) = 0` (Tau Ceti `betaMeasure_zero_left`), so the
   product measure is `0` and so is the integral; on the right the same factor has `aᵢ = 0` and
   denominator `Γ(0) Γ(q/2 + s) = 0` (Mathlib `Real.Gamma_zero`), so it is `0`.

*Needs:* Tau Ceti `integral_rpow_mul_one_sub_rpow_betaMeasure`, `betaMeasure_zero_left`;
Mathlib `integral_fintype_prod_eq_prod`, `Real.finsetProd_rpow`, `Real.Gamma_zero`.

**Checks.**

- `p = 1`, `ν = 4`, `q = 2`, `s = 1`: `Γ(3)Γ(3)/(Γ(2)Γ(4)) = 4/6 = 2/3`, the mean of `Beta(2, 1)`.
- `p = 3`, `ν = 5`, `q = 2`, `s = 1`: `a = (5/2, 2, 3/2)` and the product is
  `(5/7)(2/3)(3/5) = 2/7`.
- `q = 0` fails: for `p = 1`, `ν = 2`, `s = 1` the law `Beta(1, 0)` is zero and the integral is
  `0`, while the right side is `Γ(2)Γ(1)/(Γ(1)Γ(2)) = 1`.

### 2.2 Symmetry

**Statement** (`wilksMeasure_symm`). For `p ≥ 1` and `q ≥ 1`,
`Λ(p, ν, q) = Λ(q, ν + q − p, p)`. (Proved here; the case `ν = p` is the symmetry of the
half-integer beta products proved in PaperLib, see Scope.)

Route (proved here).
1. If `ν < p` both sides are zero: on the left by the Conventions; on the right `m = ν + q − p`
   (natural subtraction) is `< q`, and the factor `j = m` of `Λ(q, m, p)` is `Beta(0, p/2)`.
2. Let `ν ≥ p`, `c = (ν − p + 1)/2 > 0`, and `g(m) = Γ(m/2 + s)/Γ(m/2)`, positive for
   `m ≥ ν − p + 1` and `s > −c`. By 2.1 the Mellin transform of the left side is
   `∏_{m = ν−p+1}^{ν} g(m) / ∏_{m = ν+q−p+1}^{ν+q} g(m)` and that of the right side (whose
   threshold `(ν + q − p − q + 1)/2` is again `c`) is
   `∏_{m = ν−p+1}^{ν+q−p} g(m) / ∏_{m = ν+1}^{ν+q} g(m)`. Cross-multiplied, both equalities read
   `∏_{m = ν−p+1}^{ν+q} g(m)` on each side, split at `ν` or at `ν + q − p`.
3. Both laws are probability measures carried by `(0, 1)`. Their images under `log` have
   moment-generating function `t ↦ ∫ x^t`, finite for `t > −c` (Tau Ceti
   `integrable_rpow_mul_one_sub_rpow_betaMeasure_iff` factor by factor), so `0` is interior to the
   set where it is finite, and the two agree there by step 2. Tau Ceti's
   `TauCeti.Measure.ext_of_mgf` identifies the images under `log`, and `exp ∘ log` is the
   identity on `(0, 1)`.

*Needs:* 2.1; Tau Ceti `TauCeti.Measure.ext_of_mgf`,
`integrable_rpow_mul_one_sub_rpow_betaMeasure_iff`, `betaMeasure_zero_left`.

**Checks.**

- `q = 1`: the right side is `Λ(1, ν + 1 − p, p) = Beta((ν − p + 1)/2, p/2)`, the law of 2.3.
- `Λ(3, 7, 4)` and `Λ(4, 8, 3)` have mean `7/33`: by 2.1 at `s = 1` the products are
  `(7/11)(3/5)(5/9)` and `(8/11)(7/10)(2/3)(5/8)`.
- `p = 0` fails: `Λ(0, ν, q)` is the Dirac mass at `1`, while `Λ(q, ν + q, 0)` is zero for
  `q ≥ 1` (factors `Beta(·, 0)`). `q = 0` fails likewise with the roles exchanged.

### 2.3 Exact `F` laws: one dimension or one hypothesis degree of freedom

**Statement** (`map_wilksMeasure_one_eq_fisherSnedecor`). For `p ≥ 1`, the image of `Λ(p, ν, 1)`
under `x ↦ ((ν − p + 1)/p)(1 − x)/x` is `F(p, ν − p + 1)`. For all `ν`, `q`, the image of
`Λ(1, ν, q)` under `x ↦ (ν/q)(1 − x)/x` is `F(q, ν)`. (Marden, Exercise 7.6.7, for `p = 1`;
proved here.)

Route (proved here).
1. `Λ(1, ν, q) = Beta(ν/2, q/2)` by definition. For `q = 1` and `p ≤ ν`, induction on `p` with Tau
   Ceti's `map_mul_prod_betaMeasure` (`Beta(a, b) · Beta(a + b, c) = Beta(a, b + c)` for
   independent factors) at `a = (ν − p)/2`, `b = 1/2`, `c = p/2` gives
   `Λ(p, ν, 1) = Beta((ν − p + 1)/2, p/2)`; `a > 0` because `p + 1 ≤ ν` at the step.
2. `1 − Λ` has law `Beta(p/2, (ν − p + 1)/2)` (Tau Ceti `betaMeasure_map_one_sub`), and
   `fisherSnedecorMap p (ν − p + 1)` sends `1 − x` to `((ν − p + 1)/p)(1 − x)/x`; Tau Ceti's
   `fisherSnedecorMeasure_eq_map` concludes. The second identity is the same with `(q, ν)`.
3. Outside the ranges both sides are zero: for `ν < p` the left by the Conventions and the right
   because `ν − p + 1 ≤ 0` (`fisherSnedecorMeasure_of_not_pos`); for `ν = 0` or `q = 0` in the
   second identity, `Beta(0, q/2)`, `Beta(ν/2, 0)` and `F(q, 0)`, `F(0, ν)` are zero.

*Needs:* Tau Ceti `map_mul_prod_betaMeasure`, `betaMeasure_map_one_sub`,
`fisherSnedecorMeasure_eq_map`, `fisherSnedecorMeasure_of_not_pos`, `betaMeasure_zero_left`.

**Checks.**

- `p = 2`, `ν = 3`, `q = 1`: `Λ(2, 3, 1) = Beta(1, 1)`, of mean `1/2`, equal to the product of the
  means `(3/4)(2/3)` of `Beta(3/2, 1/2)` and `Beta(1, 1/2)`.
- `p = 0` fails in the first identity: `Λ(0, ν, 1)` is the Dirac mass at `1`, sent to the Dirac
  mass at `0`, while `F(0, ν + 1)` is zero.

### 2.4 Exact `F` laws: two dimensions or two hypothesis degrees of freedom

**Statement** (`map_wilksMeasure_two_eq_fisherSnedecor`). The image of `Λ(2, ν, q)` under
`x ↦ ((ν − 1)/q)(1 − √x)/√x` is `F(2q, 2(ν − 1))`. For `p ≥ 1`, the image of `Λ(p, ν, 2)` under
`x ↦ ((ν − p + 1)/p)(1 − √x)/√x` is `F(2p, 2(ν − p + 1))`. (Proved here.)

Route (proved here).
1. Let `ν ≥ 2`, `q ≥ 1`. For `s > −(ν − 1)/2`, 2.1 with `p = 2` gives
   `E Λˢ = U(s)/U(0)` with `U(s) = Γ(ν/2 + s)Γ((ν−1)/2 + s) / (Γ((ν+q)/2 + s)Γ((ν+q−1)/2 + s))`.
   Legendre's duplication formula
   `Γ(z)Γ(z + 1/2) = Γ(2z) 2^(1−2z) √π` (Mathlib `Real.Gamma_mul_Gamma_add_half`) at
   `z = (ν−1)/2 + s`, `(ν−1)/2`, `(ν+q−1)/2 + s`, `(ν+q−1)/2` turns this into
   `Γ(ν − 1 + 2s) Γ(ν + q − 1) / (Γ(ν − 1) Γ(ν + q − 1 + 2s))`, the moment of order `2s` of
   `Beta(ν − 1, q)` (Tau Ceti `integral_rpow_mul_one_sub_rpow_betaMeasure`); the powers of `2`
   and `√π` cancel.
2. So the images of the law of `√Λ` and of `Beta(ν − 1, q)` under `log` have the same
   moment-generating function on `(−(ν − 1), ∞)`, and as in 2.2 step 3, `√Λ ~ Beta(ν − 1, q)`.
   Then `1 − √Λ ~ Beta(q, ν − 1)`, and `fisherSnedecorMap (2q) (2(ν − 1))` sends `1 − y` to
   `((ν − 1)/q)(1 − y)/y`, which gives `F(2q, 2(ν − 1))` as in 2.3.
3. For `ν ≤ 1` or `q = 0` both sides are zero (Conventions; `F(2q, 2(ν − 1))` has a nonpositive
   degree).
4. The second identity: for `p ≤ ν`, 2.2 gives `Λ(p, ν, 2) = Λ(2, ν + 2 − p, p)`, and the first
   identity with `ν' = ν + 2 − p ≥ 2` and `q' = p` gives `F(2p, 2(ν − p + 1))` with coefficient
   `(ν' − 1)/q' = (ν − p + 1)/p`. For `ν < p` both sides are zero.

*Needs:* 2.1, 2.2; Mathlib `Real.Gamma_mul_Gamma_add_half`; Tau Ceti
`integral_rpow_mul_one_sub_rpow_betaMeasure`, `betaMeasure_map_one_sub`,
`fisherSnedecorMeasure_eq_map`, `TauCeti.Measure.ext_of_mgf`.

**Checks.**

- `p = 3`, `ν = 5`, `q = 2`: `E Λ = 2/7` by 2.1, and `√Λ ~ Beta(3, 3)` gives
  `E Λ = E B² = (3 · 4)/(6 · 7) = 2/7`.
- `p = q = 2`: both identities give `F(4, 2(ν − 1))` with coefficient `(ν − 1)/2`.
- `p = 0` fails in the second identity, as in 2.3.

### Examples

- One-way analysis of variance for one response (`p = 1`, `ν = N − k`, `q = k − 1`): by 2.3,
  `((N − k)/(k − 1))(1 − Λ)/Λ = (B/(k − 1))/(W/(N − k))` has law `F(k − 1, N − k)`, the central case
  of the `F` statistic of GaussianLinearModels 4.1.

### Dependencies

Tau Ceti's beta, gamma and Snedecor laws and its moment determinacy; Mathlib's Gamma function.

## Layer 3: Gaussian samples

### 3.1 Cochran's theorem for matrices

**Statement** (`hasLaw_pi_projectedSSCP`). Let `Y` have the law of independent rows `N(μᵣ, S)`,
let `K_a` (`a` in a finite type) be pairwise orthogonal subspaces of `ℝ^ι`, and let
`P_{K_a} mⱼ = 0` for every mean column `mⱼ = (r ↦ μᵣ j)`. Then the matrices `projectedSSCP K_a Y`
are independent and the `a`-th has law `W(dim K_a, S)`. (Marden, Lemma 3.1 and Corollary 3.1,
pp. 58–59, for one idempotent and mean zero; proved here.)

Route (proved here).
1. If `S` is not positive semidefinite, every row is almost surely its mean
   (`multivariateGaussian_of_not_posSemidef`), every projected matrix is `0`, and every factor
   `W(dim K_a, S)` is the Dirac mass at `0` (`wishartGramMeasure_of_not_posSemidef`); the product
   of Dirac masses is the Dirac mass at the family (`Measure.pi_eq` on boxes).
2. Let `S ⪰ 0` and `R = √S`. By the definition of `multivariateGaussian` and
   `Measure.pi_map_pi`, `Y` has the law of `r ↦ μᵣ + R Zᵣ` with independent standard rows `Zᵣ`.
   The `j`-th column of `Y` is `mⱼ + ∑ₗ Rⱼₗ zₗ` with `zₗ` the columns of `Z`, and `P_{K_a} mⱼ = 0`,
   so `projectedSSCP K_a Y = R · projectedSSCP K_a Z · R`. By
   `map_symmetricCongruenceLinearMap_wishartGramMeasure` (scale `R · 1 · Rᵀ = S`) it suffices to
   treat `S = 1`, `μ = 0`.
3. Then `Z` is a standard Gaussian vector of `F = EuclideanSpace ℝ (ι × Fin p)` (both are images of
   the product of `Np` standard normals: `stdGaussian_eq_map_pi_orthonormalBasis`,
   `multivariateGaussian_zero_one`). The subspaces `K̃_a = {z | every column of z lies in K_a}`
   are pairwise orthogonal, and `P_{K̃_a}` projects every column onto `K_a`. By Tau Ceti's
   `iIndepFun_orthogonalProjectionOnto_stdGaussian` and
   `Submodule.map_orthogonalProjectionOnto_stdGaussian` the projections are independent and
   standard Gaussian on `K̃_a`.
4. Fix an orthonormal basis `e₁, …, e_k` of `K_a`. The map `w ↦ (c ↦ (l ↦ ⟪e_c, column l of w⟫))`
   is a linear isometry equivalence from `K̃_a` onto `Fin k → ℝᵖ` with the `L²` norm, so its image
   has `k` independent rows of law `N(0, 1)` (`stdGaussian_map`). The Gram matrix of the projected
   columns has entries `∑_c ⟪e_c, z_l⟫⟪e_c, z_m⟫`, the Gram sum of these rows, so by
   `hasLaw_wishartGram_gaussian` it has law `W(k, 1)`. Independence passes to functions of the
   independent projections.

*Needs:* Tau Ceti `iIndepFun_orthogonalProjectionOnto_stdGaussian`,
`Submodule.map_orthogonalProjectionOnto_stdGaussian`, `hasLaw_wishartGram_gaussian`,
`map_symmetricCongruenceLinearMap_wishartGramMeasure`, `wishartGramMeasure_of_not_posSemidef`;
Mathlib `multivariateGaussian_of_not_posSemidef`, `multivariateGaussian_zero_one`,
`stdGaussian_map`, `stdGaussian_eq_map_pi_orthonormalBasis`, `Measure.pi_map_pi`.

**Checks.**

- `p = 1`, `S = (σ²)`: `W(k, σ²)` is `σ²` times `χ²(k)`, and 3.1 is the central case of
  Cochran's theorem in GaussianLinearModels 3.2.
- The mean condition is needed: `N = 1`, `p = 1`, `K = ℝ`, `μ = 1`, `S = 0` gives the matrix `1`
  almost surely, while `W(1, 0)` is the Dirac mass at `0`.
- One-way layout, `N = 9`, groups of sizes `3, 2, 4`, common mean: by 1.2 the within matrix
  has law `W(6, S)` and the between matrix, independent of it, `W(2, S)`.

### 3.2 Wilks' theorem

**Statement** (`hasLaw_wilksLambda_wilksMeasure`). Let `W` and `B` be independent with laws
`W(ν, S)` and `W(q, S)`, `S` positive definite, `p ≤ ν` and `q ≥ 1`. Then `det W / det (W + B)`
has law `Λ(p, ν, q)`. (Witkovský, (17), states the law; proved here.)

Route (proved here).
1. Reduction to `S = 1`. With `R = √S`, invertible, `(W, B)` has the law of `(R W' R, R B' R)`
   for independent `W' ~ W(ν, 1)`, `B' ~ W(q, 1)` (`wishartGramMeasure_eq_map_sqrt`; the joint law
   of independent variables is the product of their laws). By 1.1 the ratio is unchanged.
2. Realisation. Let `x₁, …, x_p` be independent standard Gaussian vectors of `ℝ^(ν+q)`, written
   `xⱼ = (zⱼ, uⱼ)` with `zⱼ ∈ ℝ^ν`, `uⱼ ∈ ℝ^q`. Then `W' = gram(z)`, `B' = gram(u)` and
   `W' + B' = gram(x)` jointly in law (`wishartGramMeasure_eq_map_pi`, `coe_wishartGram_eq_gram`,
   `multivariateGaussian_zero_one`; the rows of a matrix of independent standard normals are
   independent standard vectors exactly when its columns are). So `Λ = det gram(z)/det gram(x)`.
3. Since `ν ≥ p`, `gram(z)` is positive definite almost surely (`ae_posDef_wishartGramMeasure`),
   so the `zⱼ` and hence the `xⱼ` are linearly independent almost surely
   (`Matrix.det_gram_ne_zero_iff_linearIndependent`), and so are the first `k` of them for every
   `k ≤ p`.
4. Schur step. For linearly independent `v₀, …, v_{k−1}` spanning `V` and any `v`,
   `det gram(v₀, …, v_{k−1}, v) = det gram(v₀, …, v_{k−1}) · ‖P_{Vᗮ} v‖²`: by
   `Matrix.det_fromBlocks₁₁` the left side is `det A · (‖v‖² − bᵀA⁻¹b)` with `A = gram(v_{<k})`,
   `bᵢ = ⟪vᵢ, v⟫`, and `bᵀA⁻¹b = ‖P_V v‖²` because `P_V v = ∑ cᵢ vᵢ` with `A c = b`.
5. Hence, almost surely, `Λ_{k+1} = Λ_k · V_k`, where `Λ_k` is the ratio for the first `k`
   columns and `V_k = ‖P_M x_k‖² / ‖P_L x_k‖²` with `L = (span x_{<k})ᗮ ⊆ ℝ^(ν+q)` and
   `M = {(v, 0) | v ⟂ z_{<k}}`. Indeed `P_M x_k = (P_{(span z_{<k})ᗮ} z_k, 0)`, and `M ⊆ L`
   because `⟪(v, 0), x_i⟫ = ⟪v, z_i⟫ = 0`. On the event of step 3, `dim M = ν − k` and
   `dim L = ν + q − k`, so `L ⊓ Mᗮ` has dimension `q`, and
   `‖P_L x‖² = ‖P_M x‖² + ‖P_{L ⊓ Mᗮ} x‖²`. As a measurable function we take
   `V_k = Λ_{k+1}/Λ_k`, a ratio of polynomials in the coordinates.
6. Conditional law. Fix `a = x_{<k}` in the event of step 3. As `x_k` is standard Gaussian and
   independent of `x_{<k}`, `‖P_M x_k‖²` and `‖P_{L ⊓ Mᗮ} x_k‖²` are independent with laws
   `χ²(ν − k)` and `χ²(q)` (`iIndepFun_norm_sq_orthogonalProjectionOnto_stdGaussian`,
   `Submodule.map_norm_sq_starProjection_stdGaussian`); `ν − k ≥ 1` and `q ≥ 1`, so these are
   `Gamma((ν − k)/2, 1/2)` and `Gamma(q/2, 1/2)` (`chiSquaredMeasure_eq_gammaMeasure`), and the
   ratio `V_k` has law `Beta((ν − k)/2, q/2)` (`map_div_add_prod_gammaMeasure`), whatever `a`.
7. Independence. For measurable `A` and `C`, Fubini over the product law of `(x_{<k}, x_k)`
   gives `P(x_{<k} ∈ A, V_k ∈ C) = P(x_{<k} ∈ A) · β(C)` with `β = Beta((ν − k)/2, q/2)`,
   because the inner probability is `β(C)` for every `x_{<k}` in the event of step 3.
   So `V_k` is independent of `x_{<k}`, hence of
   `(V₀, …, V_{k−1})`. By induction the `V_k`, `k < p`, are independent with laws
   `Beta(a_k, q/2)`, and `Λ = ∏ₖ V_k` almost surely; that is `Λ(p, ν, q)`.
8. `p = 0`: both sides are the Dirac mass at `1`.

*Needs:* 1.1; Tau Ceti `wishartGramMeasure_eq_map_sqrt`, `wishartGramMeasure_eq_map_pi`,
`coe_wishartGram_eq_gram`, `ae_posDef_wishartGramMeasure`,
`iIndepFun_norm_sq_orthogonalProjectionOnto_stdGaussian`,
`Submodule.map_norm_sq_starProjection_stdGaussian`, `chiSquaredMeasure_eq_gammaMeasure`,
`map_div_add_prod_gammaMeasure`; Mathlib `multivariateGaussian_zero_one`,
`Matrix.det_fromBlocks₁₁`, `Matrix.det_gram_ne_zero_iff_linearIndependent`.

**Checks.**

- `q = 0` fails: `B = 0` almost surely and `Λ = 1`, while `Λ(p, ν, 0)` is zero for `p ≥ 1`.
- `ν < p` fails: for `p = 2`, `ν = 1`, `q = 1`, `det W = 0` almost surely and `Λ = 0`, while
  `Λ(2, 1, 1)` has the factor `Beta(0, 1/2) = 0` and is the zero measure.
- `S` singular fails: for `S = 0` and `p ≥ 1`, `W = B = 0` and `Λ = 0/0 = 0`, while `Λ(p, ν, q)`
  is a probability measure carried by `(0, 1)`.
- `p = 1`, `S = (σ²)`: `W` and `B` are `σ²` times independent `χ²(ν)` and `χ²(q)` variables,
  and `W/(W + B)` has law `Beta(ν/2, q/2) = Λ(1, ν, q)`.

### 3.3 Wilks' test in the linear model

**Statement** (`hasLaw_wilksLambda_linearModel`). Let `Y` have the law of independent rows
`N(μᵣ, S)`, `S` positive definite, with every mean column in `L₀`, `L₀ ≤ L`,
`p + dim L ≤ N` and `dim L₀ < dim L`. Then
`wilksLambda (projectedSSCP Lᗮ Y) (projectedSSCP (L ⊓ L₀ᗮ) Y)` has law
`Λ(p, N − dim L, dim L − dim L₀)`. (Marden, (9.48)–(9.49); proved here.)

Route (proved here). `Lᗮ` and `L ⊓ L₀ᗮ` are orthogonal, and both annihilate the mean columns,
which lie in `L₀ ≤ L`. By 3.1 the two matrices are independent with laws `W(dim Lᗮ, S)` and
`W(dim (L ⊓ L₀ᗮ), S)`; `dim Lᗮ = N − dim L` (`Submodule.finrank_add_finrank_orthogonal`) and
`dim (L ⊓ L₀ᗮ) = dim L − dim L₀` (the same lemma inside `L`). The hypotheses give
`p ≤ N − dim L` and `dim L − dim L₀ ≥ 1`, and 3.2 concludes.

*Needs:* 3.1, 3.2; Mathlib `Submodule.finrank_add_finrank_orthogonal`.

**Checks.**

- `L₀ ≤ L` is needed: `N = 3`, `p = 1`, `S = 1`, mean `0`, `L₀` spanned by `e₁` and `L` by
  `e₂, e₃`. Then `Lᗮ = L₀`, `L ⊓ L₀ᗮ = L`, `E = Y₁²` and `H = Y₂² + Y₃²`, so `Λ ~ Beta(1/2, 1)`
  with mean `1/3`, while `Λ(1, 1, 1) = Beta(1/2, 1/2)` has mean `1/2`.

### 3.4 One-way multivariate analysis of variance

**Statement** (`hasLaw_wilksLambda_oneWay`). Let `Y` have the law of `N` independent rows with
the common law `N(m, S)`, `S` positive definite, and let the layout `g` have `k ≥ 2` nonempty
groups with `p + k ≤ N`. Then `wilksLambda (withinSSCP g Y) (betweenSSCP g Y)` has law
`Λ(p, N − k, k − 1)`. (Marden, Section 7.2.5; proved here.)

Route (proved here). By 1.2 the two matrices are those of 3.3 with `L = groupSpace g` and
`L₀ = constantSpace ι`. The indicators of the `k` nonempty groups are nonzero and pairwise
orthogonal and the others are `0`, so `dim L = k`; `ι` is nonempty, so `dim L₀ = 1 < k`, and
`L₀ ≤ L` by 1.2 step 2. The mean columns `mⱼ · 1` lie in `L₀`. 3.3 gives
`Λ(p, N − k, k − 1)`.

*Needs:* 1.2, 3.3.

**Checks.**

- `N = 9`, groups of sizes `3, 2, 4`, `p = 3`: `Λ ~ Λ(3, 6, 2)`, so by 2.4
  `(4/3)(1 − √Λ)/√Λ` has law `F(6, 8)` and `E Λ = (3/4)(5/7)(2/3) = 5/14`.
- `k = 1` fails: the between matrix is `0`, `Λ = 1`, and `Λ(p, N − 1, 0)` is zero for `p ≥ 1`.

### Examples

- Two groups and Hotelling. With `k = 2`, the between matrix is `(n₁n₂/N) d dᵀ` with `d` the
  difference of the group means, so by the matrix determinant lemma
  (`Matrix.det_add_replicateCol_mul_replicateRow`)
  `(1 − Λ)/Λ = (n₁n₂/N) ⟪d, E⁻¹ d⟫` when `E` is positive definite. With `ν = N − 2`, 2.3 makes
  `((ν − p + 1)/p)(1 − Λ)/Λ` of law `F(p, ν − p + 1)`, which is the central case of
  QuadraticFormsAndMultivariateTests 3.2 for `y = (n₁n₂/N)^(1/2) d` and `m = ν`. For the data of
  the Check of 1.2 (`p = 2`, `n₁ = 2`, `n₂ = 3`, `ν = 3`): `Λ = 191/222`, and both
  `((ν − p + 1)/p)(1 − Λ)/Λ` and `((m − p + 1)/p) ⟪y, E⁻¹ y⟫` equal `31/191`.

### Dependencies

Layers 1 and 2; Tau Ceti's Gaussian projection laws, Wishart laws, chi-squared, gamma and beta
laws; Mathlib's multivariate Gaussian measures and block determinants.

## Scope and ownership

Owned here: Wilks' ratio and the matrices of projected columns (1.1); the one-way decomposition
(1.2); the likelihood-ratio characterisation (1.3); Wilks' law, its Mellin transform, its symmetry
and its exact `F` cases (Layer 2); the matrix form of Cochran's theorem, Wilks' theorem, and
Wilks' test in the linear model and the one-way layout (Layer 3).

Taken from others and not restated:

- Tau Ceti owns the Gaussian-Gram Wishart law at every natural degree and every scale, its
  congruence property, its almost sure positive definiteness for `ν ≥ p`, the projection laws of
  a standard Gaussian vector, the beta, gamma, chi-squared and Snedecor laws, the gamma–beta
  ratio, the telescoping product of beta variables, the real moments of the beta law and the
  determinacy of a law by its moment-generating function. StandardDistributions (Layer 6) plans
  the Wishart laws that are built there.
- GaussianLinearModels owns the case `p = 1`: Cochran's theorem with chi-squared laws (3.2), the
  likelihood of the univariate model (3.7), and the one-way decomposition and `F` test (4.1), of
  which 1.2 is the matrix form. Its group mean `groupMean` is a real-valued mean; here the group
  mean of a vector sample is Tau Ceti's `finiteMean`.
- MathematicalStatisticsFoundations 9.5 names the scatter matrix and the minimiser
  `(x̄, scatter/n)` of the Gaussian likelihood with a common mean, in its README; 1.3 proves the
  maximisation over a mean subspace inline.
- QuadraticFormsAndMultivariateTests owns the multivariate Student theorem (3.1), the law of a
  Gaussian vector against an independent Wishart matrix (3.2) and Hotelling's theorem (3.3); its
  3.2 is used in the Example of Layer 3. The scatter law `W(n − 1, S)` of its 3.1 is the case
  `K = constantSpaceᗮ`, mean columns constant, of 3.1 here; the joint law with the sample mean
  is not restated. DiscriminantAnalysisAndLogisticRegression owns the
  within-class scatter matrix of two labelled classes (2.1), the same sum as `withinSSCP` for a
  two-valued layout.

Not treated: real (non-integer) degrees of freedom, where the projection route of 3.2 does not
apply; Bartlett's approximation (Marden, (7.37)), which the sources state without proof, and
Box's expansion; the noncentral law of `Λ` under alternatives; the Pillai, Lawley–Hotelling and
Roy statistics (Marden, (7.38)) and their agreement with `Λ` when `min(p, q) = 1`; the growth-curve
model.

Prior formal work. The pinned Mathlib and Tau Ceti state no Wilks' law, no multivariate analysis
of variance and no likelihood ratio of the multivariate linear model. One public Lean library,
without `sorry` in the file named and not a dependency of Tau Ceti, proves special cases:

- google-deepmind/formal-papers (commit `91adefe64`), file
  `PaperLib/Probability/RandomMatrix/StiefelBetaOverlap.lean`:
  `ProbabilityTheory.HasLaw.hasLaw_sq_det_inner_gramSchmidtNormed` gives the law
  `∏_{j<k} Beta((j + 1)/2, (d − k)/2)` of the squared overlap determinant of a random `k`-plane in
  `ℝᵈ` with a fixed one, which is `Λ(k, k, d − k)` (the case `ν = p` of 3.2, for a ratio of this
  special form); `ProbabilityTheory.map_prod_pi_betaMeasure_comm` is the case `ν = p` of 2.2; and
  `ProbabilityTheory.map_mul_betaMeasure_prod_betaMeasure_add` is the telescoping product that
  Tau Ceti's `map_mul_prod_betaMeasure` also proves. 2.2 and 3.2 are stated here for every
  `ν ≥ p`.

google-deepmind/formal-papers-2023 formalises Fréchet analysis-of-variance permutation tests for
random objects in metric spaces (`arxiv/2306.12066`); they concern a different statistic and
contain no Wilks' law.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.multivariateGaussian` (`Probability/Distributions/Gaussian/Multivariate.lean`),
  with `multivariateGaussian_of_not_posSemidef` (Dirac mass at the mean for `S` not positive
  semidefinite) and `multivariateGaussian_zero_one` (`N(0, 1)` is `stdGaussian`).
- `ProbabilityTheory.stdGaussian_map` (invariance under a linear isometry equivalence) and
  `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, same file.
- `ProbabilityTheory.betaMeasure` (`Probability/Distributions/Beta.lean`).
- `Real.Gamma_mul_Gamma_add_half` (`Analysis/SpecialFunctions/Gamma/Beta.lean`), for every real
  `s`; `Real.Gamma_zero`.
- `Matrix.gram`, `Matrix.det_gram_ne_zero_iff_linearIndependent`
  (`Analysis/InnerProductSpace/GramMatrix.lean`); `Matrix.det_fromBlocks₁₁` (`A` invertible),
  `Matrix.det_add_replicateCol_mul_replicateRow` (`LinearAlgebra/Matrix/SchurComplement.lean`);
  `Matrix.det_mul`, `Matrix.det_smul`.
- `Submodule.starProjection`, `Submodule.finrank_add_finrank_orthogonal`
  (`Analysis/InnerProductSpace/Projection/`).
- `MeasureTheory.integral_fintype_prod_eq_prod` (`MeasureTheory/Integral/Pi.lean`),
  `MeasureTheory.Measure.pi_map_pi`, `MeasureTheory.Measure.pi_eq`,
  `Real.finsetProd_rpow`, `Real.log_le_sub_one_of_pos`.

### From Tau Ceti

- `Probability/Distributions/Wishart/Basic.lean`: `wishartGram`, `coe_wishartGram_eq_gram`,
  `wishartGramMeasure`, `wishartGramMeasure_eq_map_pi`, `hasLaw_wishartGram_gaussian` (independent
  rows of law `N(0, S)`), `map_symmetricCongruenceLinearMap_wishartGramMeasure` (`S ⪰ 0`, any
  rectangular `M`), `wishartGramMeasure_eq_map_sqrt` (`S ⪰ 0`),
  `wishartGramMeasure_of_not_posSemidef`.
- `Probability/Distributions/Wishart/Agreement.lean`: `ae_posDef_wishartGramMeasure`
  (`S ≻ 0`, `p ≤ ν`).
- `Probability/Distributions/Gaussian/Projection.lean`:
  `iIndepFun_orthogonalProjectionOnto_stdGaussian`,
  `iIndepFun_norm_sq_orthogonalProjectionOnto_stdGaussian` (pairwise orthogonal subspaces),
  `Submodule.map_orthogonalProjectionOnto_stdGaussian`,
  `Submodule.map_norm_sq_starProjection_stdGaussian`.
- `Probability/Distributions/ChiSquared/Basic.lean`: `chiSquaredMeasure_eq_gammaMeasure` (`0 < k`).
- `Probability/Distributions/Gamma/Beta.lean`: `map_div_add_prod_gammaMeasure` (positive shapes
  and rate).
- `Probability/Distributions/Beta/`: `map_mul_prod_betaMeasure` (`Product.lean`, positive
  `a, b, c`), `betaMeasure_map_one_sub` (`Reflection.lean`), `betaMeasure_zero_left`,
  `integral_rpow_mul_one_sub_rpow_betaMeasure` and
  `integrable_rpow_mul_one_sub_rpow_betaMeasure_iff` (`Basic.lean`, positive shapes).
- `Probability/Distributions/FisherSnedecor/Basic.lean`: `fisherSnedecorMeasure`,
  `fisherSnedecorMap`, `fisherSnedecorMeasure_eq_map` (`0 < m`, `0 < n`),
  `fisherSnedecorMeasure_of_not_pos`.
- `Probability/Moments/Determinacy.lean`: `TauCeti.Measure.ext_of_mgf` (`0` interior to the
  exponential-integrability set of the first measure).
- `Analysis/Convex/FiniteMean.lean`: `TauCeti.finiteMean`, `TauCeti.sum_sub_finiteMean`.

### From TauCetiRoadmap.QuadraticFormsAndMultivariateTests

- 3.2 `hasLaw_noncentralF_inner_inv_wishartGram`: for `1 ≤ p ≤ m`, `S ≻ 0`, `y ~ N(δ, S)` and
  `W ~ W(m, S)` independent, `((m − p + 1)/p) ⟪y, W⁻¹ y⟫` has law
  `F(p, m − p + 1; ⟪δ, S⁻¹ δ⟫)`. Used in the Example of Layer 3.

## References

- J. I. Marden, *Multivariate Statistics: Old School*, 2015,
  http://istics.net/pdfs/multivariate.pdf: Lemma 3.1 and Corollary 3.1 (pp. 58–59), Section 7.2.4
  ((7.35)–(7.39), pp. 129–130), Section 7.2.5 ((7.40)–(7.50), pp. 130–132), Lemma 9.1 (p. 163)
  with its proof in Section 9.3.4 (p. 168), Section 9.4.1 ((9.41)–(9.49), pp. 168–169).
- V. Witkovský, *Exact distribution of selected multivariate test criteria by numerical
  inversion of their characteristic functions*, arXiv:1801.02248v1, Section 3, (17)–(18).
