# Roadmap: noncentral quadratic forms and the generalized Cochran theorem

**Summary.** This roadmap treats quadratic forms `xᵀAx` in a Gaussian vector `x` with a mean `μ`
and a positive semidefinite covariance matrix `C` that may be singular, `A` a real symmetric
matrix. It asks when such a form has a noncentral chi-squared law, when two such forms are
independent, and how a sum of such forms splits into independent chi-squared pieces. The
noncentral chi-squared law with `m` degrees of freedom and noncentrality `l` is the one with mean
`m + l`, so the noncentrality of `‖z + v‖²` for a standard Gaussian `z` is `‖v‖²`.

The headline theorems are these.

- **The noncentral chi-squared criterion.** The form `xᵀAx` has the noncentral chi-squared law
  with `m` degrees of freedom and noncentrality `l` if and only if `CACAC = CAC`, `CAC` has rank
  `m`, and `μᵀAμ = μᵀACAμ = μᵀACACAμ = l`. No condition on `C` beyond `C ⪰ 0` is needed, and the
  noncentrality is forced to be `μᵀAμ`. If `AC` has the same rank as `CAC`, or rank equal to its
  trace, the conditions read: `AC` idempotent of rank `m` and `μᵀAμ = μᵀACAμ = l`.
- **Independence of two noncentral forms.** For symmetric `A`, `B`, the forms `xᵀAx` and `xᵀBx`
  are independent if `CACBC = 0`, `CACBμ = CBCAμ = 0` and `μᵀACBμ = 0`.
- **Styan's generalized Cochran theorem.** Let `Q = xᵀ(∑ Aᵢ)x` and `Qᵢ = xᵀAᵢx` for finitely many
  symmetric `Aᵢ`, and consider (a) `Q` is chi-squared with `rank(C(∑Aᵢ)C)` degrees of freedom and
  noncentrality `μᵀ(∑Aᵢ)μ`, (b) each `Qᵢ` is chi-squared with `rank(CAᵢC)` degrees of freedom and
  noncentrality `μᵀAᵢμ`, (c) the `Qᵢ` are pairwise independent, (d) the ranks add up. For `μ = 0`,
  any of the pairs (a, d), (a, b), (a, c), (b, c) implies all four, and then the `Qᵢ` are
  mutually independent. With a mean, (a) and (b) imply (c) and (d) for every `C ⪰ 0`, and (a) and
  (d) imply (b) and (c) when `C` is invertible or every `Aᵢ` is positive semidefinite.

The matrix algebra under these theorems is a layer of its own: Styan's lemma on matrices with
`X² = X³`, and the generalized idempotent theorem for matrices whose sum is idempotent (Cochran's
algebraic theorem is the case of sum `1`).

The roadmap builds on GaussianLinearModels, whose algebraic Cochran theorem and law of squared
projections of a shifted standard Gaussian are inputs of all three layers, and on
QuadraticFormsAndMultivariateTests, whose Craig theorem for centred forms gives the centred
generalized Cochran theorem. It uses Tau Ceti's noncentral chi-squared law, its moment-generating
function and the moment-generating function of a centred Gaussian quadratic form.

Layer 1 is matrix algebra over a field. Layer 2 treats one form, or two, with a mean: the
moment-generating function, the chi-squared criterion and the independence condition. Layer 3
uses Layers 1 and 2 for the generalized Cochran theorem.

## Conventions

- Vectors live in `EuclideanSpace ℝ ι` for a finite type `ι`; `n` is its dimension. A matrix acts
  by `Matrix.toEuclideanLin`, and the quadratic form of `A` is `x ↦ ⟪x, A.toEuclideanLin x⟫`,
  written `xᵀAx`. "Symmetric" is `Matrix.IsHermitian` over `ℝ`; `C ⪰ 0` is `C.PosSemidef` and
  `C ≻ 0` is `C.PosDef`. Ranks are `Matrix.rank`, natural numbers.
- `N(μ, C)` is Mathlib's `multivariateGaussian μ C`, the image of the standard Gaussian `z` of
  `EuclideanSpace ℝ ι` under `z ↦ μ + Kz` with `K = CFC.sqrt C`. For `C` not positive
  semidefinite it is the point mass at `μ`, so every theorem assumes `C ⪰ 0`. Then `K` is
  symmetric and positive semidefinite, `K² = C`, `ker K = ker C` and `range K = range C`.
- `χ²(m; l)` is Tau Ceti's `noncentralChiSquaredMeasure m l`, with `l : ℝ≥0`: for `m ≥ 0` the
  Poisson mixture with weights of rate `l/2` of the central laws of degrees `m + 2k`. Its mean is
  `m + l`, and its moment-generating function is `(1 − 2t)^(−m/2) exp(lt/(1 − 2t))` for
  `t < 1/2`. Sources that write `exp(2tλ/(1 − 2t))` use `λ = l/2`. `χ²(0; 0)` is the point mass
  at `0`. Noncentralities `μᵀAμ`, which are real, enter through `Real.toNNReal`.
- Throughout Layers 2 and 3, for a symmetric `A` we write `Ã = KAK` and `c = KAμ`. Then
  `xᵀAx = μᵀAμ + 2⟪c, z⟫ + zᵀÃz` for `x = μ + Kz`, and `μᵀACAμ = ‖c‖²`, `μᵀACACAμ = cᵀÃc`.
- Three matrix facts are used in every route of Layers 2 and 3 (proved here).
  - (M1) `ker K ∩ range K = 0`, so `ℝⁿ = range K ⊕ ker K`: `K` is symmetric.
  - (M2) For every `M`, `KMK = 0` if and only if `CMC = 0` (the matrix lemma of
    QuadraticFormsAndMultivariateTests, Layer 2). Indeed `CMC = K(KMK)K`; conversely, if
    `CMC = 0`, then `N = KMK` has `K(NKu) = 0` and `NKu ∈ range K` for every `u`, so `N` vanishes
    on `range K` by (M1), and it vanishes on `ker K`; hence `N = 0`.
  - (M3) For every `M`, `rank(CMC) = rank(KMK)`. Indeed `N = KMK` vanishes on `ker K`, so
    `N(range K) = range N`, and `range N ⊆ range K`, on which `K` is injective by (M1); hence
    `rank(KNK) = rank N`, and `KNK = CMC`.
  With `M = ACA − A`, (M2) gives `Ã² = Ã ⟺ CACAC = CAC`; (M3) gives `rank Ã = rank(CAC)`.

## Layer 1: matrix algebra

### 1.1 Styan's lemma

**Statement** (`tfae_isIdempotentElem_of_sq_eq_pow_three`). Let `K` be a field of characteristic
zero and `X` a square matrix over `K` with `X² = X³`. The following are equivalent: `X` is
idempotent; `rank X = tr X` in `K`; `rank X = rank X²`. (Styan 1969, §1, Lemma 1, pp. 2–3, for real
matrices, not necessarily symmetric.)

Route (Styan's proof, written out). Let `r = rank X` and factor `X = YZ` with `Y` of size `n × r`
injective and `Z` of size `r × n` surjective (rank factorization). Then `X² = Y(ZY)Z` and
`X³ = Y(ZY)²Z`; cancelling `Y` on the left and `Z` on the right, `X² = X³` gives
`W² = W` for the `r × r` matrix `W = ZY`.
- Idempotent `X` has `rank X = tr X` (Mathlib `LinearMap.IsProj.trace`) and `X² = X`.
- If `rank X = tr X`, then `tr W = tr(YZ) = r` in `K`; as `W` is idempotent,
  `tr W = rank W` in `K`, so `rank W = r` by characteristic zero, `W` is invertible and
  idempotent, so `W = 1` and `X² = YWZ = X`.
- If `rank X = rank X²`, then `rank X² = rank(YWZ) = rank W`, as `Y` is injective and `Z`
  surjective; so `rank W = r` and again `W = 1`.

*Needs:* Mathlib `Matrix.rank`, `LinearMap.IsProj.trace`, `Matrix.trace_mul_comm`.

**Checks.**

- Khatri's matrices (Styan 1969, (1)): `A = [[2, −1, 0], [−1, 0, 0], [0, 0, 1]]`,
  `C = [[1, 1, 0], [1, 1, 0], [0, 0, 1]]`, `X = AC = [[1, 1, 0], [−1, −1, 0], [0, 0, 1]]`:
  `X² = X³ = diag(0, 0, 1)`, `rank X = 2`, `tr X = 1`, `rank X² = 1`, and `X` is not idempotent.
- The hypothesis `X² = X³` is used: the `1 × 1` matrix `X = (2)` has `rank X = rank X² = 1` and is
  not idempotent.
- Characteristic zero is used for the trace condition: over the field with two elements, the
  `5 × 5` block-diagonal `X = N ⊕ N ⊕ (1)` with `N = [[0, 1], [0, 0]]` has `X² = X³ = 0 ⊕ 0 ⊕ (1)`,
  `rank X = 3 = 1 = tr X` in that field, and is not idempotent.

### 1.2 The generalized idempotent theorem

**Statement** (`tfae_orthogonalIdempotents_of_isIdempotentElem_sum`). Let `K` be a field of
characteristic zero and `B₁, …, B_k` square matrices over `K` whose sum `B` is idempotent. The
following are equivalent: every `Bᵢ` is idempotent; the `Bᵢ` are orthogonal idempotents
(idempotent with `BᵢBⱼ = 0` for `i ≠ j`, Mathlib's `OrthogonalIdempotents`);
`rank B = ∑ rank Bᵢ`. (Styan 1969, §4, proof of Theorem 6, p. 9, following Chipman and Rao, for
real symmetric matrices; proved here for any square matrices.)

Route (proved here). Put `B₀ = 1 − B`; the family `B₀, B₁, …, B_k` sums to `1`, and `B₀` is
idempotent. Since `B` is idempotent, `range B₀ = ker B`, so `rank B₀ = n − rank B`. Apply the
algebraic Cochran theorem of GaussianLinearModels (3.1) to the endomorphisms of `Kⁿ` given by
`B₀, …, B_k`: all idempotent, all pairwise products zero, and ranks adding up to `n` are
equivalent. The last condition is `rank B = ∑_{i ≥ 1} rank Bᵢ`. Every `Bᵢ` idempotent makes all
of `B₀, …, B_k` idempotent, hence all products zero, so the `Bᵢ` are orthogonal idempotents; and
orthogonal idempotents are idempotent.

*Needs:* GaussianLinearModels 3.1; Mathlib `OrthogonalIdempotents`, `Matrix.toLin'`,
`LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- `B₁ = [[1, 1, 0], [0, 0, 0], [0, 0, 0]]`, `B₂ = [[0, −1, 0], [0, 1, 0], [0, 0, 0]]`: the sum
  `diag(1, 1, 0)` is idempotent of rank `2 = 1 + 1`, both are idempotent and `B₁B₂ = B₂B₁ = 0`,
  although neither is symmetric.
- `B₁ = B₂ = diag(1/2, 0)`: the sum `diag(1, 0)` is idempotent of rank `1`; the ranks add up to
  `2`, neither `Bᵢ` is idempotent and `B₁B₂ = diag(1/4, 0) ≠ 0`. All three conditions fail.
- Characteristic zero is used: over the field with two elements, three copies of the `1 × 1`
  identity sum to the identity and are idempotent, but their ranks add up to `3 ≠ 1`.
- The empty family: the sum `0` is idempotent of rank `0`, and the three conditions hold.

### 1.3 Orthogonal symmetric families

**Statement** (`orthogonalIdempotents_of_isIdempotentElem_sum`). Let `B₁, …, B_k` be real
symmetric matrices whose sum `B` is idempotent and with `BᵢBⱼ = 0` for `i ≠ j`. Then every `Bᵢ` is
idempotent. (Styan 1969, §4, proof of Theorem 6, p. 9.)

Route (proved here). Fix `j`. Then `BⱼB = Bⱼ²` and `BBⱼ = Bⱼ²`, so
`Bⱼ² = BⱼB = BⱼB² = Bⱼ²B = Bⱼ³`. Put `D = Bⱼ² − Bⱼ`, symmetric. Then `BⱼD = Bⱼ³ − Bⱼ² = 0`,
so `D² = Bⱼ(BⱼD) − BⱼD = 0`, and `tr(DᵀD) = tr(D²) = 0` makes every entry of `D` zero.

*Needs:* Mathlib `Matrix.trace_conjTranspose_mul_self_eq_zero_iff`.

**Checks.**

- Symmetry is used: `N = [[0, 1], [0, 0]]`, `B₁ = N`, `B₂ = −N` have sum `0`, idempotent, and
  `B₁B₂ = B₂B₁ = 0`, but `B₁² = 0 ≠ B₁`.
- `B₁ = diag(1, 0)`, `B₂ = diag(0, 1)`: the sum is `1` and the products vanish; both are
  idempotent, as 1.3 says.

### Examples

- One-way layout with `g ≥ 1` nonempty groups and `N` observations: the projections onto the
  group means minus the grand mean and onto the within-group residuals are symmetric idempotents
  with sum `1 − J/N` (`J` the all-ones matrix), itself idempotent; by 1.2 their ranks `g − 1` and
  `N − g` add up to `rank(1 − J/N) = N − 1`.

### Dependencies

GaussianLinearModels 3.1; Mathlib.

## Layer 2: one quadratic form with a mean

Throughout, `C ⪰ 0`, `A` and `B` are symmetric, `K`, `Ã`, `c` are as in the Conventions, and
`(λᵢ, eᵢ)` is an orthonormal eigenbasis of `Ã`, with `cᵢ = ⟪eᵢ, c⟫`.

### 2.1 The moment-generating function

**Statement** (`mgf_inner_toEuclideanLin_multivariateGaussian_mean`). Let `t` be real with
`1 − 2tKAK` positive definite. Under `N(μ, C)` the moment-generating function of `xᵀAx` at `t` is

    det(1 − 2tAC)^(−1/2) · exp(t μᵀAμ + 2t² μᵀA(1 − 2tCA)⁻¹CAμ).

(Zhang 2018, §3, p. 319, for `z ~ N(0, 1)` and the form `zᵀÃz + bᵀz + c`; the matrix form is
proved here.)

Route (proved here).
1. By the definition of `N(μ, C)` and the identity of the Conventions, the form is
   `μᵀAμ + 2⟪c, z⟫ + zᵀÃz` under the standard Gaussian `z`. In the eigenbasis the coordinates
   `wᵢ = ⟪eᵢ, z⟫` are independent standard Gaussians (Mathlib
   `stdGaussian_eq_map_pi_orthonormalBasis`) and the form is `μᵀAμ + ∑ᵢ (λᵢwᵢ² + 2cᵢwᵢ)`.
2. The hypothesis is `2tλᵢ < 1` for all `i`. For `λ ≠ 0`, `λw² + 2cw = λ(w + c/λ)² − c²/λ`, and
   `(w + c/λ)²` has law `χ²(1; c²/λ²)` (Tau Ceti `gaussianReal_map_sq_noncentral`); its
   moment-generating function at `tλ < 1/2` (Tau Ceti `mgf_id_noncentralChiSquaredMeasure`) gives
   `E exp(t(λw² + 2cw)) = (1 − 2tλ)^(−1/2) exp(2t²c²/(1 − 2tλ))`. For `λ = 0` this is
   `exp(2t²c²)`, the Gaussian moment-generating function (Tau Ceti `mgf_inner_multivariateGaussian`
   in dimension one, or Mathlib `mgf_gaussianReal`).
3. Independence multiplies the factors (Mathlib `iIndepFun.mgf_sum`):
   `∏ᵢ (1 − 2tλᵢ)^(−1/2) = det(1 − 2tÃ)^(−1/2)` and
   `∑ᵢ cᵢ²/(1 − 2tλᵢ) = cᵀ(1 − 2tÃ)⁻¹c`.
4. `det(1 − 2tÃ) = det(1 − 2tAC)` (Tau Ceti
   `Matrix.PosSemidef.det_one_sub_smul_sqrt_mul_mul_sqrt_eq_det_one_sub_smul_mul`), and the same
   identity for `CA` (Mathlib `Matrix.det_one_sub_mul_comm`) shows that `1 − 2tCA` is invertible.
   From `(1 − 2tCA)K = K(1 − 2tÃ)`, `K(1 − 2tÃ)⁻¹ = (1 − 2tCA)⁻¹K`, so
   `cᵀ(1 − 2tÃ)⁻¹c = μᵀAK(1 − 2tÃ)⁻¹KAμ = μᵀA(1 − 2tCA)⁻¹CAμ`.

*Needs:* Tau Ceti `gaussianReal_map_sq_noncentral`, `mgf_id_noncentralChiSquaredMeasure`,
`Matrix.PosSemidef.det_one_sub_smul_sqrt_mul_mul_sqrt_eq_det_one_sub_smul_mul`; Mathlib
`multivariateGaussian`, `stdGaussian_eq_map_pi_orthonormalBasis`, `iIndepFun.mgf_sum`,
`mgf_gaussianReal`, `Matrix.det_one_sub_mul_comm`, `Matrix.IsHermitian.eigenvectorBasis`.

**Checks.**

- `μ = 0`: the formula is Tau Ceti's `mgf_inner_toEuclideanLin_multivariateGaussian`.
- `C = 1`, `A = 1` on `ℝ¹`, `μ = (a)`: `(1 − 2t)^(−1/2) exp(ta² + 2t²a²/(1 − 2t)) =
  (1 − 2t)^(−1/2) exp(a²t/(1 − 2t))`, the function of `χ²(1; a²)`.
- The logarithm of the formula, expanded in `t` to order `5`, agrees with the cumulants of `xᵀAx`
  computed from exact Gaussian moments, for six rational examples on `ℝ³` with `C = LLᵀ` of ranks
  `1`, `2` and `3`, and for `C = diag(1, 1, 0)`, `A = [[1, 0, 0], [0, 0, 1], [0, 1, 1]]`,
  `μ = (0, 0, 1)`, where `xᵀAx = w₁² + 2w₂ + 1` and the first four cumulants are `2, 6, 8, 48`.

### 2.2 The noncentral chi-squared criterion

**Statement** (`map_inner_multivariateGaussian_eq_noncentralChiSquared_iff`). For `C ⪰ 0`, a
symmetric `A`, a mean `μ`, `m : ℕ` and `l ≥ 0`, the form `xᵀAx` under `N(μ, C)` has law
`χ²(m; l)` if and only if

    CACAC = CAC,   rank(CAC) = m,   μᵀAμ = μᵀACAμ = μᵀACACAμ = l.

(Zhang 2018, Theorem 3, pp. 319–320, there with `l = μᵀAμ` given; Styan 1969, §2, Theorem 4,
p. 4, after Khatri 1963.)

Route, "if" (Zhang's proof, written out). By (M2) and (M3), `Ã` is idempotent of rank `m`: the
orthogonal projection `P` onto `U = range Ã`, of dimension `m`. Next
`‖c − Ãc‖² = ‖c‖² − cᵀÃc = μᵀACAμ − μᵀACACAμ = 0`, so `c ∈ U`. Then
`‖P(z + c)‖² = zᵀÃz + 2⟪c, z⟫ + ‖c‖²`, and `‖c‖² = μᵀACAμ = μᵀAμ`, so the form equals
`‖P(z + c)‖²`. By GaussianLinearModels 3.2 for the single subspace `U` and the vector `c`, its law
is `χ²(m; ‖Pc‖²) = χ²(m; cᵀÃc) = χ²(m; l)`.

Route, "only if" (proved here; it replaces the comparison of singular points in Zhang's proof of
necessity, which uses an identity valid only near `t = 0`, by a comparison of Taylor
coefficients).
1. Write `d = μᵀAμ`. Equal laws have equal moment-generating functions. For `|t|` small, both
   2.1 and the formula of `χ²(m; l)` apply, and both are positive, so near `0`

       −(m/2) log(1 − 2t) + lt/(1 − 2t)
         = td + ∑ᵢ (−½ log(1 − 2tλᵢ) + 2t²cᵢ²/(1 − 2tλᵢ)).

2. Both sides are sums of power series converging near `0`, so their coefficients agree. The
   coefficient of `tʲ`, multiplied by `j/2^(j−1)`, is `m + jl` on the left for `j ≥ 1`; on the
   right it is `d + ∑ λᵢ` for `j = 1`, `∑ λᵢ² + 2 ∑ cᵢ²` for `j = 2`, and
   `S_j = ∑_{λᵢ ≠ 0} (λᵢʲ + j cᵢ² λᵢ^(j−2))` for `j ≥ 3`. So `S_j = m + jl` for `j ≥ 3`.
3. Claim: if `I` is a nonempty finite family of nonzero reals `λᵢ` with weights `cᵢ²`, and
   `ρ = max |λᵢ|`, then `T_j = ∑_{i ∈ I} (λᵢʲ + j cᵢ² λᵢ^(j−2))` satisfies `T_j/ρʲ ≥ 1/2` for
   all large even `j`. Indeed, for even `j` a term with `|λᵢ| = ρ` is at least `ρʲ`, and a term
   with `|λᵢ| < ρ` is at most `(1 + j cᵢ²/λᵢ²)|λᵢ|ʲ` in absolute value, which is `o(ρʲ)`.
4. If some nonzero `λᵢ` had `|λᵢ| > 1`, the claim for all nonzero `λᵢ` would give
   `(m + jl)/ρʲ ≥ 1/2` for large even `j`, while `(m + jl)/ρʲ → 0`. So every `|λᵢ| ≤ 1`.
5. Let `N₊`, `N₋` count the `λᵢ` equal to `1`, `−1`, and `C₊`, `C₋` be the sums of `cᵢ²` over
   them. The terms with `0 < |λᵢ| < 1` sum to some `R_j → 0`, and
   `S_j = N₊ + (−1)ʲN₋ + j(C₊ + (−1)ʲC₋) + R_j = m + jl`. Dividing by `j` and letting `j → ∞`
   along even and along odd `j` gives `C₊ + C₋ = l = C₊ − C₋`, so `C₋ = 0`, `C₊ = l`; then the
   same limits of `N₊ + (−1)ʲN₋ + R_j = m` give `N₋ = 0`, `N₊ = m`; hence `R_j = 0` for all
   `j ≥ 3`. If some `λᵢ` had `0 < |λᵢ| < 1`, the claim for these `λᵢ` would contradict
   `R_j = 0`. So every nonzero `λᵢ` is `1`, there are `m` of them, and `∑_{λᵢ = 1} cᵢ² = l`.
6. At `j = 2`: `m + 2 ∑ᵢ cᵢ² = m + 2l`, so `cᵢ = 0` whenever `λᵢ = 0`. At `j = 1`:
   `d + m = m + l`, so `d = l`.
7. Hence `Ã` is idempotent of rank `m`, `c = Ãc` and `‖c‖² = l`. By (M2) and (M3),
   `CACAC = CAC` and `rank(CAC) = m`; and `μᵀACAμ = ‖c‖² = l`, `μᵀACACAμ = cᵀÃc = ‖c‖² = l`,
   `μᵀAμ = d = l`.

*Needs:* 2.1; GaussianLinearModels 3.2; Tau Ceti `noncentralChiSquaredMeasure`,
`mgf_id_noncentralChiSquaredMeasure`, `isProbabilityMeasure_noncentralChiSquaredMeasure`;
Mathlib `mgf_map`, `HasFPowerSeriesAt.eq_formalMultilinearSeries`, (M1)–(M3).

**Checks.** Below, `w₁, w₂` are independent standard Gaussians and every cumulant is computed
from exact Gaussian moments.

- All conditions hold: `C = diag(1, 1, 0)`, `A = [[1, 0, 2], [0, 0, 0], [2, 0, 4]]`,
  `μ = (0, 0, 1)`. Then `rank(CAC) = 1`, `μᵀAμ = μᵀACAμ = μᵀACACAμ = 4`, and
  `xᵀAx = (w₁ + 2)²`, of law `χ²(1; 4)`.
- Only `CACAC = CAC` fails: `C = 1`, `A = diag(2, 0)`, `μ = 0`. The form `2w₁²` has cumulants
  `2, 8, 64`; the only `χ²(k; l)` with the first two is `k = 0`, `l = 2`, with third cumulant `48`.
- Only `μᵀAμ = μᵀACAμ` fails (Zhang 2018, §3, p. 319): `C = diag(1, 0)`, `A = 1`, `μ = (0, 1)`.
  `CAC` is idempotent of rank `1` and `AC` is idempotent, `μᵀAμ = 1`, `μᵀACAμ = μᵀACACAμ = 0`;
  the form `w₁² + 1` is not chi-squared (its first two cumulants `2, 2` would need `l = −1`).
- Only `μᵀACAμ = μᵀACACAμ` fails: `C = diag(1, 1, 0)`, `A = [[1, 0, 0], [0, 0, 1], [0, 1, 1]]`,
  `μ = (0, 0, 1)`. `CAC = diag(1, 0, 0)`, `μᵀAμ = μᵀACAμ = 1`, `μᵀACACAμ = 0`; the form
  `w₁² + 2w₂ + 1` has the mean `2` and variance `6` of `χ²(1; 1)`, but third cumulant `8`, not `32`.
- Rank zero: for `C = 0` the form is the constant `μᵀAμ`; the conditions read `m = 0` and
  `μᵀAμ = 0 = l`, and indeed `χ²(0; l)` is a point mass only for `l = 0`, at `0`.
- Over 4000 integer cases on `ℝ³` (`A` with entries in `{−1, 0, 1, 2}`, `μ ∈ {−1, 0, 1}³`, and
  `C = LLᵀ` for four fixed `L` of ranks `1` and `2`), the conditions hold exactly when the first six
  cumulants are those of some `χ²(k; l)`, and then `k = rank(CAC)` and `l = μᵀAμ`.

### 2.3 The criterion through `AC`

**Statement** (`map_inner_multivariateGaussian_eq_noncentralChiSquared_iff_isIdempotentElem`).
Assume `rank(AC) = rank(CAC)` or `rank(AC) = tr(AC)`. Then `xᵀAx` under `N(μ, C)` has law
`χ²(m; l)` if and only if `(AC)² = AC`, `rank(AC) = m` and `μᵀAμ = μᵀACAμ = l`. (Styan 1969, §1,
Theorem 3, pp. 2–3, for `μ = 0`, and §2, Corollary 1, pp. 4–5; proved here from 2.2.)

Route (proved here). Put `X = AC`.
- "Only if": by 2.2, `CACAC = CAC`, `rank(CAC) = m` and `μᵀAμ = μᵀACAμ = l`. Then
  `X³ = A(CACAC) = A(CAC) = X²`. Also `rank(CAC) = rank(CACAC) ≤ rank(ACAC) ≤ rank(CAC)`, so
  `rank X² = rank(CAC)`. Under the first hypothesis `rank X = rank X²`; under the second,
  `rank X = tr X`; either way 1.1 makes `X` idempotent, and `rank X = rank(CAC) = m`.
- "If": `CACAC = C(ACAC) = CAC`; `μᵀACACAμ = μᵀ(ACAC)Aμ = μᵀACAμ = l`; and
  `rank(CAC) = rank X = m`, because `C` is injective on `range X` (if `v = Xw` and `Cv = 0`, then
  `v = Xv = ACv = 0`). Now apply 2.2. The rank hypothesis is used only in "only if".

*Needs:* 1.1, 2.2; Mathlib `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`.

**Checks.**

- Khatri's matrices of 1.1 with `μ = 0`: the form is `w₂²`, of law `χ²(1)`, while `AC` is not
  idempotent. Here `rank(AC) = 2`, `rank(CAC) = 1` and `tr(AC) = 1`: both alternatives of the
  hypothesis fail.
- For `C ≻ 0`, `rank(AC) = rank A = rank(CAC)`, and the criterion reads: `AC` idempotent of rank
  `m` and `μᵀAμ = l` (then `ACA = A`); this is Zhang 2018, Theorem 2, p. 317, in the convention
  `l = 2λ`.
- Zhang's example of 2.2 (`C = diag(1, 0)`, `A = 1`, `μ = (0, 1)`): `AC = C` is idempotent of
  rank `1`, but `μᵀAμ = 1 ≠ 0 = μᵀACAμ`, and the form `w₁² + 1` is not chi-squared.

### 2.4 Independence of two noncentral forms

**Statement** (`indepFun_inner_multivariateGaussian_of_mul_eq_zero`). For `C ⪰ 0`, symmetric `A`
and `B`, and a mean `μ`: if `CACBC = 0`, `CACBμ = 0`, `CBCAμ = 0` and `μᵀACBμ = 0`, then `xᵀAx`
and `xᵀBx` are independent under `N(μ, C)`. (Styan 1969, §3, Theorem 5, conditions (12)–(14),
p. 6, stated there with its converse after Khatri 1963; the "if" direction is proved here.)

Route (proved here). Write `B̃ = KBK`, `c_A = KAμ`, `c_B = KBμ`, and let
`U_A = range Ã + ℝc_A`, `U_B = range B̃ + ℝc_B`.
1. `ÃB̃ = K(ACB)K = 0` by (M2), since `C(ACB)C = CACBC = 0`.
2. `Ãc_B = KACBμ`, and `K(KACBμ) = CACBμ = 0`; as `KACBμ ∈ range K`, (M1) gives `Ãc_B = 0`.
   Likewise `B̃c_A = 0`.
3. `⟪c_A, c_B⟫ = μᵀACBμ = 0`.
4. By 1–3 and the symmetry of `Ã`, `B̃`, the subspaces `U_A` and `U_B` are orthogonal. With `P_A`
   the orthogonal projection onto `U_A`, `Ã = P_AÃP_A` and `⟪c_A, z⟫ = ⟪c_A, P_Az⟫`, so
   `xᵀAx = μᵀAμ + 2⟪c_A, P_Az⟫ + (P_Az)ᵀÃ(P_Az)` is a function of `P_Az`; likewise `xᵀBx` of
   `P_Bz`. The projections of the standard Gaussian onto orthogonal subspaces are independent
   (Tau Ceti `iIndepFun_orthogonalProjectionOnto_stdGaussian`), and so are functions of them.

*Needs:* Tau Ceti `iIndepFun_orthogonalProjectionOnto_stdGaussian`; Mathlib `multivariateGaussian`,
`IndepFun.comp`; (M1), (M2).

**Checks.** Each negative control satisfies all conditions but one, and the forms have a nonzero
joint cumulant, computed from exact Gaussian moments, so they are dependent.

- Only `CACBC = 0` fails: `C = 1`, `μ = 0`, `A = B = diag(1, 0)`; `Cov(w₁², w₁²) = 2`.
- Only `CACBμ = 0` fails: `C = diag(1, 1, 0)`, `μ = (0, 0, 1)`, `A = diag(1, 0, 0)`,
  `B = [[0, 0, 1], [0, 0, 0], [1, 0, 0]]`. The forms are `w₁²` and `2w₁`; `CACBμ = (1, 0, 0)`,
  `CBCAμ = 0`, `μᵀACBμ = 0`; the joint cumulant of orders `(1, 2)` is `8`.
- Only `μᵀACBμ = 0` fails: `C = diag(1, 0)`, `μ = (0, 1)`, `A = B = [[0, 1], [1, 0]]`. Both forms
  are `2w₁`, `CAC = 0`, and `μᵀACBμ = 1`; their covariance is `4`.
- All conditions hold: `C = 1`, `μ = (1, 0)`, `A = diag(1, 0)`, `B = diag(0, 1)`: the forms
  `(w₁ + 1)²` and `w₂²` are independent.

### Examples

- The sufficiency half of 2.2 with `A = C⁺`, the Moore–Penrose inverse: `CC⁺CC⁺C = C`,
  `rank(CC⁺C) = rank C`, and `C⁺CC⁺ = C⁺` makes the three quadratic expressions in `μ` equal, so
  `xᵀC⁺x` has law `χ²(rank C; μᵀC⁺μ)` for every mean `μ`. For `C ≻ 0` and `A = C⁻¹` this is the
  Mahalanobis law `χ²(n; μᵀC⁻¹μ)`.
- With `CAμ = 0` the linear part `c` vanishes (as `Kc = CAμ` and `c ∈ range K`), and 2.2 says that
  `xᵀAx` is `χ²(m; l)` exactly when `CACAC = CAC`, `rank(CAC) = m` and `μᵀAμ = 0 = l` (compare
  Styan 1969, §2, Corollary 2, p. 5).

### Dependencies

Layer 1 (1.1 for 2.3); GaussianLinearModels 3.2; Tau Ceti's noncentral chi-squared law, its
moment-generating function, the moment-generating function of a centred Gaussian quadratic form
and the projection independence of the standard Gaussian.

## Layer 3: the generalized Cochran theorem

Throughout, `C ⪰ 0`, `A₁, …, A_k` are symmetric (indexed by a finite type, possibly empty),
`A = ∑ Aᵢ`, `Qᵢ = xᵀAᵢx`, `Ãᵢ = KAᵢK`, `cᵢ = KAᵢμ`, `Ã = ∑ Ãᵢ` and `c = ∑ cᵢ`.

### 3.1 The propositions

**Definition** (`IsChiSquaredForm μ C A`): the form `xᵀAx` under `N(μ, C)` has law
`χ²(rank(CAC); μᵀAμ)`, the noncentrality entering through `Real.toNNReal`. Styan's propositions
are: (a) `IsChiSquaredForm μ C A`; (b) `IsChiSquaredForm μ C Aᵢ` for every `i`; (c) `Qᵢ` and
`Qⱼ` are independent for `i ≠ j`; (d) `rank(CAC) = ∑ rank(CAᵢC)`. (Styan 1969, §4, pp. 7–8.)

Two readings used by the routes below (proved here).
- (L) `IsChiSquaredForm μ C A` holds if and only if `Ã² = Ã`, `c = Ãc` and `μᵀAμ = ‖c‖²`. By 2.2
  with `m = rank(CAC)` and `l = Real.toNNReal(μᵀAμ)`, the law is equivalent to `Ã² = Ã` and
  `μᵀAμ = ‖c‖² = cᵀÃc` (the rank condition holds by (M3), and `μᵀAμ = ‖c‖² ≥ 0` makes
  `Real.toNNReal` exact); for idempotent symmetric `Ã`, `‖c − Ãc‖² = ‖c‖² − cᵀÃc`.
- (J) If the `Ãᵢ` are orthogonal idempotents, `cᵢ = Ãᵢcᵢ` and `μᵀAᵢμ = ‖cᵢ‖²` for every `i`,
  then (b) holds and `Q₁, …, Q_k` are mutually independent. Indeed the `Pᵢ = Ãᵢ` are orthogonal
  projections onto pairwise orthogonal subspaces `Uᵢ` (symmetric idempotents with zero products),
  `Pᵢc = cᵢ`, and as in 2.2 `Qᵢ = ‖Pᵢ(z + c)‖²`; GaussianLinearModels 3.2 gives the product law
  of the `χ²(dim Uᵢ; ‖Pᵢc‖²)`, and `dim Uᵢ = rank(CAᵢC)` by (M3), `‖Pᵢc‖² = μᵀAᵢμ`.

**Checks.**

- The empty family: `A = 0`, the form is `0`, of law `χ²(0; 0)`; (a)–(d) hold.
- The noncentrality is `μᵀAμ`, not `‖μ‖²`: for `C = 1`, `A = diag(1, 0)`, `μ = (0, 5)` the form
  `w₁²` is `χ²(1; 0)`, and `IsChiSquaredForm` holds.

### 3.2 The centred theorem

**Statement** (`generalizedCochran_of_mean_eq_zero`). Let `μ = 0`. If (a) and (d), or (a) and
(b), or (a) and (c), or (b) and (c) hold, then (a), (b) and (d) hold and `Q₁, …, Q_k` are mutually
independent. (Styan 1969, §4, Theorem 6, case (II), (17)–(20), pp. 8–9.)

Route (Styan's proof, written out). Here `c = cᵢ = 0`, so by (L) the propositions (a), (b) read
`Ã² = Ã`, `Ãᵢ² = Ãᵢ`. By (M3), (d) reads `rank Ã = ∑ rank Ãᵢ`. By Craig's theorem of
QuadraticFormsAndMultivariateTests (2.2) and (M2), (c) gives `ÃᵢÃⱼ = 0` for `i ≠ j`. In each
case the `Ãᵢ` are orthogonal idempotents:
- (a) and (d), or (a) and (b): 1.2 for the real matrices `Ãᵢ`, whose sum `Ã` is idempotent.
- (a) and (c): 1.3.
- (b) and (c): by definition; then `Ã` is idempotent (Mathlib
  `OrthogonalIdempotents.isIdempotentElem_sum`), which is (a).
Then 1.2 gives (d), and (J) gives (b) and mutual independence.

*Needs:* 1.2, 1.3, 2.2 via (L); QuadraticFormsAndMultivariateTests 2.2; GaussianLinearModels 3.2
via (J); Mathlib `OrthogonalIdempotents.isIdempotentElem_sum`; (M2), (M3).

**Checks.**

- (b) and (d) do not suffice: `C = 1`, `A₁ = diag(1, 0)`, `A₂ = [[1, 1], [1, 1]]/2`. Both forms
  are `χ²(1)` and `rank(A₁ + A₂) = 2 = 1 + 1`, but `A₁A₂ ≠ 0` and
  `Cov(Q₁, Q₂) = 2 tr(A₁A₂) = 1`.
- Singular `C`: `C = diag(1, 1, 0)`, `A₁ = diag(1, 0, 0)`, `A₂ = [[0, 0, 0], [0, 1, 3], [0, 3, 5]]`:
  `CA₂C = diag(0, 1, 0)`, the forms are `w₁²` and `w₂²`, and all four propositions hold, although
  `A₂` is not idempotent.

### 3.3 Ranks that add, with a mean

**Statement** (`generalizedCochran_of_rank_sum`). Assume that `C` is positive definite, or
`μ = 0`, or every `Aᵢ` is positive semidefinite. If (a) and (d) hold, then (b) holds and
`Q₁, …, Q_k` are mutually independent. (Styan 1969, §4, Theorem 6, (17), cases (I)–(III),
pp. 8–9.)

Route (Styan's proof, written out; the bound of case (III) is proved here). By (L), `Ã² = Ã`,
`c = Ãc`, `μᵀAμ = ‖c‖²`; by (M3) and (d), `rank Ã = ∑ rank Ãᵢ`; by 1.2 the `Ãᵢ` are orthogonal
idempotents, with pairwise orthogonal ranges `Uᵢ`. By (J) it remains to show `cᵢ = Ãᵢcᵢ` and
`μᵀAᵢμ = ‖cᵢ‖²` for each `i`.
- `μ = 0`: `cᵢ = 0` and `μᵀAᵢμ = 0`.
- `C ≻ 0`: `K` is invertible, and `K(AᵢCAᵢ)K = Ãᵢ² = Ãᵢ = KAᵢK` gives `AᵢCAᵢ = Aᵢ`. Then
  `Ãᵢcᵢ = K(AᵢCAᵢ)μ = cᵢ` and `‖cᵢ‖² = μᵀAᵢCAᵢμ = μᵀAᵢμ`.
- Every `Aᵢ ⪰ 0`: write `Aᵢ = GᵢGᵢ` with `Gᵢ = CFC.sqrt Aᵢ` symmetric, and `Hᵢ = KGᵢ`. Then
  `Ãᵢ = HᵢHᵢᵀ`, so `range Ãᵢ = range Hᵢ ∋ Hᵢ(Gᵢμ) = cᵢ`, and `Ãᵢcᵢ = cᵢ`. Next,
  `‖Hᵢᵀu‖² = uᵀÃᵢu = ‖Ãᵢu‖² ≤ ‖u‖²` for every `u`, so
  `‖Hᵢw‖² = ⟪w, HᵢᵀHᵢw⟫ ≤ ‖w‖ ‖Hᵢw‖`, that is `‖Hᵢw‖ ≤ ‖w‖`; hence
  `‖cᵢ‖² ≤ ‖Gᵢμ‖² = μᵀAᵢμ`. Finally the `cᵢ ∈ Uᵢ` are pairwise orthogonal, so
  `∑ ‖cᵢ‖² = ‖c‖² = μᵀAμ = ∑ μᵀAᵢμ`, and every inequality is an equality.

*Needs:* 1.2, 2.2 via (L); GaussianLinearModels 3.2 via (J); Mathlib `CFC.sqrt_mul_sqrt_self`,
`Matrix.PosDef.isUnit`; (M3).

**Checks.**

- The case hypothesis is used: `C = diag(1, 1, 0)`, `μ = (0, 0, 1)`,
  `A₁ = [[1, 0, 0], [0, 0, 1], [0, 1, 0]]`, `A₂ = [[0, 0, 0], [0, 0, −1], [0, −1, 0]]`. Here `C` is
  singular, `μ ≠ 0` and `A₁` is not positive semidefinite. `A = diag(1, 0, 0)` and `Q = w₁²` is
  `χ²(1; 0)`, ranks `1 = 1 + 0`, so (a) and (d) hold; but `Q₁ = w₁² + 2w₂` is not chi-squared
  (`μᵀA₁μ = 0 ≠ 1 = μᵀA₁CA₁μ`), and `Q₂ = −2w₂` depends on `Q₁`.
- Case (III) with a singular `C` and a mean: `C = diag(1, 1, 0)`, `μ = (0, 0, 1)`,
  `A₁ = [[1, 0, 1], [0, 0, 0], [1, 0, 1]]`, `A₂ = [[0, 0, 0], [0, 1, 1], [0, 1, 1]]`, both positive
  semidefinite: `Q₁ = (w₁ + 1)²`, `Q₂ = (w₂ + 1)²`, `Q = Q₁ + Q₂` of law `χ²(2; 2)`, ranks
  `2 = 1 + 1`; the conclusion holds.

### 3.4 Chi-squared sum and summands, with a mean

**Statement** (`generalizedCochran_of_forall_isChiSquaredForm`). For every `C ⪰ 0` and mean `μ`:
if (a) and (b) hold, then `Q₁, …, Q_k` are mutually independent and (d) holds. (Styan 1969, §4,
Theorem 6, (18), pp. 8–9, under cases (I)–(III); proved here without them.)

Route (proved here). By (L) for `A` and for each `Aᵢ`: `Ã² = Ã`, and `Ãᵢ² = Ãᵢ`, `cᵢ = Ãᵢcᵢ`,
`μᵀAᵢμ = ‖cᵢ‖²`. By 1.2 the `Ãᵢ` are orthogonal idempotents and `rank Ã = ∑ rank Ãᵢ`, which is
(d) by (M3). (J) gives mutual independence.

*Needs:* 1.2, 2.2 via (L); GaussianLinearModels 3.2 via (J); (M3).

**Checks.**

- Neither `C ≻ 0` nor positive semidefinite summands are needed: `C = diag(1, 1, 0)`,
  `μ = (−1, −1, 0)`, `A₁ = [[0, 0, −1], [0, 1, 0], [−1, 0, 0]]`,
  `A₂ = [[1, 0, −1], [0, 0, 1], [−1, 1, 0]]`, neither positive semidefinite: `Q₁ = (w₂ − 1)²`,
  `Q₂ = (w₁ − 1)²`, (a) and (b) hold, ranks `2 = 1 + 1`, and the forms are independent.

### Examples

- With `C = 1` and orthogonal projections `Aᵢ` onto pairwise orthogonal subspaces summing to
  `1`, the form of `∑ Aᵢ = 1` is `‖x‖²`, of law `χ²(n; ‖μ‖²)`, and the ranks add up, so (a) and
  (d) hold for every `μ`; 3.3 returns the case of GaussianLinearModels 3.2 in which the
  subspaces span the whole space.

### Dependencies

Layers 1 and 2; GaussianLinearModels 3.2; QuadraticFormsAndMultivariateTests 2.2 (for 3.2).

## Scope and ownership

Owned here: Styan's lemma (1.1); the generalized idempotent theorem (1.2, 1.3); the
moment-generating function of a Gaussian quadratic form with a mean (2.1); the noncentral
chi-squared criterion for a singular covariance (2.2, 2.3); the sufficient condition for
independence of two noncentral forms (2.4); the predicate `IsChiSquaredForm` and Styan's
generalized Cochran theorem in the forms 3.2–3.4.

Left to others:
- GaussianLinearModels states Cochran's algebraic theorem for a family summing to the identity
  (3.1 there, the case `B = 1` of 1.2), the law of squared projections of a shifted standard
  Gaussian (3.2 there, the case `C = 1`, `Aᵢ` orthogonal projections of 3.3 and 3.4) and the
  chi-squared characterisation for the standard Gaussian (3.3 there, the case `C = 1`, `μ = 0`,
  `l = 0` of 2.2). They are used, not restated.
- QuadraticFormsAndMultivariateTests states, under `N(0, C)`: the central chi-squared criterion
  with `tr(AC) = r` (2.1 there; the case `μ = 0`, `l = 0` of 2.2 here, where `rank(CAC) = tr(AC)`
  under `CACAC = CAC`), Craig's theorem in both directions (2.2 there; the case `μ = 0` of 2.4 here
  is its "if" half), Kac's theorem and the covariance of two forms. They are not restated.
- MathematicalStatisticsAsymptotic states the Mahalanobis law of `xᵀC⁻¹x` under `N(μ, C)`, `C ≻ 0`,
  and the central law of `xᵀC⁺x` (1.3 there); both are instances of 2.2 (Examples of Layer 2).
- Already in the library: the noncentral chi-squared law with its moment-generating function, the
  moment-generating function of a centred Gaussian quadratic form, and the independence of
  projections of the standard Gaussian onto orthogonal subspaces. Tau Ceti, after the revision
  pinned here, also proves that the ranks of orthogonal idempotent matrices add up
  (`Matrix.OrthogonalIdempotents.rank_sum`), one implication of 1.2; once the pin moves past it,
  that implication of 1.2 is cited rather than proved.
- Not treated: the "only if" direction of 2.4 (for `μ ≠ 0`, Styan 1969, Theorem 5, after Khatri
  1963) and therefore the implications (19) and (20) of Styan's Theorem 6 with a mean ((a) and (c),
  or (b) and (c), imply the rest), which rest on it; the Hogg–Craig theorem; quadratic forms in
  non-Gaussian vectors; Wishart forms.

Related formal work. These are outside libraries, not dependencies of Tau Ceti; nothing below is
proved there at the generality of this roadmap.
- google-deepmind/formal-papers (PaperLib, commit `91adefe64`),
  `PaperLib/Statistics/Asymptotic/SingularQuadForm.lean`,
  `ProbabilityTheory.map_matrixQuadForm_pinv_multivariateGaussian`: the law
  `χ²(rank C; μᵀC⁺μ)` of `xᵀC⁺x` under `N(μ, C)`, `C ⪰ 0`, the case `A = C⁺` of the sufficiency
  in 2.2.
- mostlyharmfuleconometrics/lean-hansen-econometrics (commit `4d4f883d5`),
  `HansenEconometrics/ChiSquared.lean`,
  `HansenEconometrics.hasLaw_multivariateGaussian_zero_quadratic_of_factor_symmIdem`: the central
  chi-squared law of `xᵀAx` under `N(0, BBᵀ)` when `BᵀAB` is symmetric idempotent of positive
  rank, a case of the sufficiency in 2.2.
- facebookresearch/atlas-lean (commit `9b10bd321`),
  `MathlibExt/Probability/Distributions/CochranIndependence.lean`, `Matrix.cochran_rank_criterion`:
  Cochran's rank criterion for square matrices over a field summing to the identity, the case
  `B = 1` of 1.2; the same folder proves the central chi-squared law of an idempotent form of
  independent standard coordinates and independence statements for identity covariance.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.multivariateGaussian μ C` (`Probability/Distributions/Gaussian/Multivariate`):
  the image of `stdGaussian` under `x ↦ μ + toEuclideanCLM (CFC.sqrt C) x`; the point mass at `μ`
  off `C.PosSemidef`.
- `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis (b : OrthonormalBasis ι ℝ E)`: the
  standard Gaussian is the image of independent standard coordinates in any orthonormal basis.
- `ProbabilityTheory.iIndepFun.mgf_sum`, `ProbabilityTheory.mgf_map`,
  `ProbabilityTheory.mgf_gaussianReal`.
- `Matrix.det_one_sub_mul_comm (A : Matrix m n α) (B : Matrix n m α)`:
  `det (1 - A * B) = det (1 - B * A)`.
- `OrthogonalIdempotents` (`RingTheory/Idempotents`), with
  `OrthogonalIdempotents.isIdempotentElem_sum`.
- `LinearMap.IsProj.trace`: the trace of a projection onto a free submodule is its rank.
- `Matrix.trace_conjTranspose_mul_self_eq_zero_iff`, `Matrix.rank_mul_le_left`,
  `Matrix.rank_mul_le_right`, `CFC.sqrt_mul_sqrt_self`, `Matrix.IsHermitian.eigenvectorBasis`,
  `HasFPowerSeriesAt.eq_formalMultilinearSeries`.

### From Tau Ceti

- `TauCeti.Probability.noncentralChiSquaredMeasure (k : ℝ) (l : ℝ≥0)`
  (`Probability/Distributions/NoncentralChiSquared/Basic`): the Poisson mixture of
  `chiSquaredMeasure (k + 2n)` with rate `l / 2` for `k ≥ 0`, zero for `k < 0`;
  `isProbabilityMeasure_noncentralChiSquaredMeasure` for `k ≥ 0`.
- `TauCeti.Probability.mgf_id_noncentralChiSquaredMeasure` (`NoncentralChiSquared/Transforms`):
  for `k ≥ 0` and `t < 1/2`, the mgf is `(1 - 2t)^(-(k/2)) * exp (l t / (1 - 2t))`.
- `TauCeti.Probability.gaussianReal_map_sq_noncentral` (`NoncentralChiSquared/Gaussian`): the
  square of `N(m, 1)` has law `noncentralChiSquaredMeasure 1 (‖m‖₊ ^ 2)`.
- `TauCeti.Probability.mgf_inner_toEuclideanLin_multivariateGaussian`
  (`Gaussian/QuadraticForm`): for `S ⪰ 0`, `Θ` symmetric and `1 - 2t √S Θ √S` positive definite,
  the mgf of `⟪x, Θx⟫` under `N(0, S)` is `det(1 - 2tΘS)^(-1/2)`.
- `Matrix.PosSemidef.det_one_sub_smul_sqrt_mul_mul_sqrt_eq_det_one_sub_smul_mul`
  (`Analysis/Matrix/Sqrt`): `det(1 - s √S Θ √S) = det(1 - s Θ S)` for `S ⪰ 0`.
- `TauCeti.Probability.mgf_inner_multivariateGaussian` (`Gaussian/Transforms`): the mgf of a
  linear form of a Gaussian vector.
- `TauCeti.Probability.iIndepFun_orthogonalProjectionOnto_stdGaussian` (`Gaussian/Projection`):
  projections of the standard Gaussian onto pairwise orthogonal subspaces are independent.

### From TauCetiRoadmap.GaussianLinearModels

- `tfae_isIdempotentElem_of_sum_eq_one` (3.1): for a field `K` of characteristic zero, a
  finite-dimensional `V` and endomorphisms `A i` with `∑ A i = 1`, TFAE: every `A i` idempotent;
  `A i * A j = 0` for `i ≠ j`; `∑ finrank (range (A i)) = finrank V`.
- `hasLaw_pi_norm_sq_starProjection_add_stdGaussian` (3.2): for `Z` of law `stdGaussian F`,
  pairwise orthogonal subspaces `K i` and `v : F`, the family `‖P_{K i} (v + Z)‖²` has law
  `Measure.pi (fun i ↦ noncentralChiSquaredMeasure (finrank (K i)) (‖P_{K i} v‖₊ ^ 2))`.

### From TauCetiRoadmap.QuadraticFormsAndMultivariateTests

- `indepFun_inner_multivariateGaussian_iff` (2.2): for `C ⪰ 0` and symmetric `A`, `B`, the forms
  of `A` and `B` are independent under `multivariateGaussian 0 C` if and only if
  `C * A * C * B * C = 0`.

## References

- G. P. H. Styan, *Notes on the distribution of quadratic forms in singular normal variables*,
  Technical Report 122, School of Statistics, University of Minnesota, 1969 (University of
  Minnesota Digital Conservancy).
- J. Zhang, *On the distribution of a quadratic form in normal variates*, REVSTAT 16 (2018)
  315–322, https://www.ine.pt/revstat/pdf/REVSTAT_v16-n3-3.pdf.
