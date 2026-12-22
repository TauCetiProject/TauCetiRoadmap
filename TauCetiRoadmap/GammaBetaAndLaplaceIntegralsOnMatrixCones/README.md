# Roadmap: Special Functions of Matrix Argument: Gamma, Beta and Laplace Integrals on Matrix Cones

**Summary.** On the cone of positive definite real symmetric or complex Hermitian `m × m` matrices,
this roadmap builds the integration theory behind the special functions of matrix argument, for both
fields at once. It fixes the measure: the coordinate Lebesgue measure `dX` of the independent real
entries, its relation to the trace-form volume, and the invariant measure `d_*X = Δ(X)^(−h) dX`,
which congruence by any invertible matrix and inversion both preserve. It proves the change of
variables to triangular coordinates `X = T Tᴴ` and to spectral and logarithmic eigenvalue
coordinates, each with its constant. On these it evaluates the gamma integral of the cone with a
vector of complex exponents, with the exact region of absolute convergence, the beta integral of the
first kind with vector exponents and an arbitrary upper endpoint, the beta integral of the second
kind with scalar exponents, the Dirichlet integral over the matrix simplex, and the polar
coordinates of rectangular matrices with their constant. It then develops the Laplace transform on
the tube `S + iT` with `S` positive definite: the holomorphic logarithm of the determinant there,
holomorphy and uniqueness of the transform, the inversion formula with its constant, the transforms
of generalized powers at real points and of scalar powers on the tube, and the convolution theorem.
Around these it proves the determinant law `det(P(x) y) = det(x)² det(y)` of a Euclidean Jordan
algebra and the triangular multiplicativity of generalized powers.

The roadmap is a synthesis of several sources: Faraut and Korányi for the Jordan-algebraic and
vector-exponent results, Muirhead, Gupta and Nagar, Herz and Chikuse for the real matrix
calculus, Mathai, Provost and Haubold for the complex one, and Gindikin and Terras for the
homogeneous-cone viewpoint. It consumes the real symmetric measures, Cholesky coordinates,
multivariate gamma function and inversion Jacobian of
[StandardDistributions](../StandardDistributions/README.md) Layer 6, the spectral change of
variables of [RandomMatrices](../RandomMatrices/README.md) Layer 5, and the definitions of Jordan
frames, rank and the quadratic representation of
[EuclideanJordanAlgebras](../EuclideanJordanAlgebras/README.md). The eigenvalue forms of the gamma
and Laplace integrals for a general Jack parameter belong to
[JackIntegralTransforms](../JackIntegralTransforms/README.md). The gamma and beta functions,
the polar coordinates, the Laplace transform and the convolution theorem pass to the roadmaps
RieszDistributionsAndFractionalIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument,
HypergeometricFunctionsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument and
BesselFunctionsOfMatrixArgumentAndHankelTransforms (see *Downstream consumers*).

## How to read the build

Layer 1 is algebra. It proves the determinant law of the quadratic representation in a Euclidean
Jordan algebra, which is the source of the exponent `h` in every Jacobian, and on the matrix
models the triangular decomposition `X = T Tᴴ` with the multiplicativity of generalized powers
under lower triangular congruence. Layer 2 fixes the measures and proves the changes of variables:
congruence and inversion (which make `d_*X` invariant), triangular coordinates, and spectral and
logarithmic eigenvalue coordinates. Layer 3 evaluates the gamma, beta and Dirichlet integrals,
all through the triangular coordinates of Layer 2 and the multiplicativity of Layer 1, and ends
with polar coordinates of rectangular matrices, whose constant comes from the gamma integral.
Layer 4 is the Laplace transform: the tube and its determinant logarithm, holomorphy and
uniqueness, inversion through Euclidean Fourier inversion in the coordinates of Layer 2, the
transform of generalized powers through Layer 3, and the convolution theorem.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field.** `𝕜` is `ℝ` or `ℂ`, through `[RCLike 𝕜]`; `d = finrank ℝ 𝕜` is `1` or `2` and
  `θ = d/2` is `theta 𝕜`. Every statement holds for both fields at once.
- **Carrier.** `Herm 𝕜 m` is `selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)`, the real space
  of symmetric (`𝕜 = ℝ`) or Hermitian (`𝕜 = ℂ`) matrices, with the Frobenius norm and inner
  product of Tau Ceti's scope `TauCeti.SelfAdjointMatrix`, whose `volume` is the trace-form
  volume. Its real dimension is `n = m + θ m (m − 1)` (`coneDim`), and `h = 1 + θ (m − 1)`
  (`dimDivRank`) is `n/m`. The instance `hermFiniteDimensional` restates the finite-dimensionality
  of the carrier so that `volume` elaborates on it.
- **Cone, determinant and powers.** `posCone 𝕜 m` is the open cone of positive definite matrices,
  `idH 𝕜 m` the identity, `hermInv X` the inverse, `coneInterval X` the open interval `0 < U < X`,
  `hdet X` the real determinant `Δ(X)`, and `leadingMinor X k` the determinant `Δ_k(X)` of the
  leading `k × k` block (`Δ_0 = 1`). `vectorPower s X` is the generalized power
  `Δ_s(X) = ∏ⱼ Δⱼ(X)^(sⱼ − sⱼ₊₁)` with `s_(m+1) = 0`, and `detPow X a` is `Δ(X)^a`, both through the
  real logarithm of positive numbers; off the cone they are unspecified values of no use.
  `pairing S X` is `Re tr(S X)` and `etr X` is `exp(−tr X)` (Muirhead writes `etr(−X)` for this).
- **Measures.** `coordVolume 𝕜 m` is the coordinate Lebesgue measure `dX`, the product of Lebesgue
  measures in the real diagonal entries and in the real and imaginary parts of the entries below
  the diagonal (Mathai, Provost and Haubold, §1.6, in the notation of wedge products).
  It is `2^(−(n − m)/2)` times the trace-form volume, because each off-diagonal direction has
  Frobenius norm `√2`. `invMeasure 𝕜 m` is `d_*X = Δ(X)^(−h) dX` restricted to the cone.
  Faraut and Korányi use the trace-form volume, and their gamma function is `2^((n − m)/2)` times
  the one here; the beta function, the invariant measure up to the same factor, and every
  identity whose two sides are integrals against the same measure are unaffected.
- **Triangular coordinates.** A lower triangular matrix `T` with real diagonal is coded by the
  self-adjoint matrix `A` with the same entries on and below the diagonal: `lowerPart A` is `T`,
  `lowerChart 𝕜 m` is the set where the diagonal is positive, `lowerGram A` is `T Tᴴ` and
  `lowerJacobian A` is `2^m ∏ᵢ tᵢᵢ^(1 + d(m − i))` with one-based `i`. Under this coding
  `coordVolume` is the product measure `dT` of the diagonal and the real and imaginary parts of
  the entries below it, so one measure serves both sides of the change of variables.
- **Constants.** `coneGammaVec 𝕜 m s` is `π^((n − m)/2) ∏ⱼ Γ(sⱼ − θ (j − 1))`, defined as this
  product, hence meromorphic in each `sⱼ` with poles at `sⱼ = θ (j − 1) − k`, `k = 0, 1, …`, so
  no analytic continuation of the integral is needed;
  `coneGamma 𝕜 m a` is the constant exponent `sⱼ = a`. `spectralConstant 𝕜 m` is
  `m! π^((n − m)/2) ∏ⱼ Γ(1 + θ)/Γ(1 + j θ)`, and `chamber m` is the set of strictly decreasing
  vectors.
- **Tube.** `toComplex` embeds `𝕜`-matrices entrywise into complex matrices, `tubePoint S T` is
  `S + iT`, and `tubeLogDet Z` is `log Δ(S) + Σ_τ log(1 + iτ)` over the eigenvalues `τ` of `S⁻¹T`,
  for `S = (Z + Zᴴ)/2` and `T = (Z − Zᴴ)/(2i)`. For holomorphy the complexification of
  `Herm 𝕜 m` is written in linear coordinates: for a real basis `b`, `complexify b w` is
  `Σₖ wₖ bₖ` and `tubeCoords b` is the set of `w` whose real part lies in the cone. For
  `𝕜 = ℝ` the complexification is the space of complex symmetric matrices; for `𝕜 = ℂ` it is
  every complex matrix.
- **Laplace transform.** `laplace f Z` is `∫_Ω e^(−tr(Z X)) f(X) dX`, `Damped f S` is absolute
  convergence of this integral at the real point `S`, and `coneConv f g` is
  `X ↦ ∫_(0<Y<X) f(X − Y) g(Y) dY`.
- **Junk values.** Changes of variables are stated with `∫⁻` for functions to `ℝ≥0∞`, so no
  integrability hypothesis is needed. Bochner integrals are evaluated only under hypotheses that
  make them absolutely convergent: `integral_vectorBeta` states integrability as a conjunct, and
  `integrable_vectorPower_iff` characterizes it.
- **Proved statements.** `coordVolume_real`, `coordVolume_complex` and `coneGamma_real` are
  targets whose proofs are given in `Suggested.lean`, to be moved as they stand; they are named
  as API of the owned definitions. `charpoly_sqrtConj_swap` (three rewrites with Mathlib's
  `Matrix.charpoly_mul_comm` and `CFC.sqrt_mul_sqrt_self`) and `coneGamma_add_one`
  (`Complex.Gamma_add_one` under a product) are sanity checks, proved in `Suggested.lean` and not
  counted as headlines; they are kept because the consumers of 1.2 and 3.1 cite them.
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here; it is not an exhaustive acceptance test, and the corollaries
  stated in prose are targets of the same standing.

## Layer 1: the determinant law, product arguments and generalized powers

### 1.1 The determinant law in a Euclidean Jordan algebra

`IsCompleteSystem`, `IsPrimitive`, `IsJordanFrame`, `rank`, `quadratic`, `IsJordanIdeal` and
`IsSimpleJordan` are verbatim copies of the definitions of EuclideanJordanAlgebras §§1.2, 2.1, 2.3,
3.1 and 6.1. The determinant `det x` of that roadmap's §2.4 is the product of the eigenvalues
with multiplicity, which for `x = Σᵢ aᵢ pᵢ` with a Jordan frame `p` is `∏ᵢ aᵢ`; the statements
below read it off frames, so that they need no copy of a determinant.

The section is a statement about every Euclidean Jordan algebra and extends
EuclideanJordanAlgebras Layer 6; that roadmap's §§2.4, 3.1, 6.1 and 6.2 supply every input. No later
section of this roadmap consumes it: the Jacobians of Layer 2 come from Tau Ceti's determinant
lemmas for congruence, and 1.1 is the conceptual source of their exponent `h`.

- **The determinant law** (`det_quadratic_frame`): in a Euclidean Jordan algebra, if
  `x = Σᵢ aᵢ pᵢ`, `y = Σᵢ bᵢ qᵢ` and `P(x) y = Σᵢ cᵢ rᵢ` with Jordan frames `p`, `q`, `r`, then
  `∏ᵢ cᵢ = (∏ᵢ aᵢ)² ∏ᵢ bᵢ`, that is, `det(P(x) y) = det(x)² det(y)` (Faraut–Korányi,
  Proposition III.4.2 (i), p. 52, for simple algebras).
- **The determinant of the quadratic representation** (`det_linearMap_quadratic`): in a simple
  Euclidean Jordan algebra of rank `r` and dimension `n`, `(Det P(x))^r = (det x)^(2n)`, the
  form of `Det P(x) = (det x)^(2n/r)` without division (Faraut–Korányi, Proposition III.4.2 (i),
  p. 52).

*Proof route.* For simple algebras follow Faraut–Korányi: `Tr L(x) = (n/r) tr x` by
EuclideanJordanAlgebras §6.2 and the invariance of the trace form, `P(exp x) = exp(2 L(x))` from
EuclideanJordanAlgebras §3.1, so `Det P(exp x) = exp((2n/r) tr x) = (det exp x)^(2n/r)` on the
cone; both sides of the raised identity are polynomials in `x` (EuclideanJordanAlgebras §2.4), and
they agree on the open cone, hence everywhere. By the fundamental formula
`P(P(x) y) = P(x) P(y) P(x)` (EuclideanJordanAlgebras §3.1),
`(det P(x) y)^(2n) = ((det x)² det y)^(2n)` for all `x`, `y`; the two polynomials
`det(P(x) y)` and `det(x)² det(y)` in `(x, y)` therefore differ by a real `2n`-th root of unity,
which is `1` at `x = e`. A general algebra is the product of its simple ideals
(EuclideanJordanAlgebras §6.1), on which `P`, frames and determinants factor.

*Needs:* EuclideanJordanAlgebras §§1.2, 2.1, 2.3, 2.4, 3.1, 6.1, 6.2.

**Checks.**
- In `ℝ` (rank `1`, dimension `1`), `P(x) y = x² y` and `Det P(x) = x²`, so both laws read
  `x² y = x² · y` and `x² = x²`.
- In the real symmetric `2 × 2` matrices (rank `2`, dimension `3`), `P(X) Y = X Y X`; for
  `X = diag(2, 3)` and `Y = [[1, 1], [1, 2]]`, `det(X Y X) = 36 = 6² · 1`, and
  `Det P(X) = (det X)³ = 216`, so `(Det P(X))² = 6⁶`.
- In the complex Hermitian `2 × 2` matrices (dimension `4`), `Det P(X) = (det X)⁴`; at
  `X = diag(2, 1)`, `P(X)` scales the diagonal entries by `4` and `1` and the off-diagonal real
  and imaginary parts by `2`, with determinant `4 · 1 · 2 · 2 = 16 = 2⁴`.
- Negative control: `Det P(x) = (det x)^r`, the exponent of the rank instead of `2n/r`, fails in
  the real symmetric `2 × 2` matrices at `X = 2 I`, where `Det P(X) = 4³ = 64` and
  `(det X)² = 16`.
- Matrix models at `m = 2`: for `P = [[2, 1], [1, 3]]`, `Q = [[1, 1/2], [1/2, 2]]` over `ℝ`,
  `det(P Q P) = 43.75 = 5² · 1.75`; for `P = [[2, i], [−i, 3]]`,
  `Q = [[1, (1 + i)/2], [(1 − i)/2, 2]]` over `ℂ`, `det(P Q P) = 37.5 = 5² · 1.5`.

### 1.2 Product arguments

A spectral function of a product `X Y` of two positive semidefinite matrices is read as a function
of `X^(1/2) Y X^(1/2)`; it does not depend on the order of the factors.

- **Spectra of symmetrized products** (`charpoly_sqrtConj_swap`, a sanity check): for positive
  semidefinite `X`, `Y`, the characteristic polynomials of `X^(1/2) Y X^(1/2)` and
  `Y^(1/2) X Y^(1/2)` agree. The
  proof is given: both equal that of `X Y`, by Mathlib's `Matrix.charpoly_mul_comm` and
  `CFC.sqrt_mul_sqrt_self`.

Evaluating the characteristic polynomials at `1` gives
`Δ(I − X^(1/2) Y X^(1/2)) = Δ(I − Y^(1/2) X Y^(1/2))`, the form in which beta and hypergeometric
integrands are written. A polynomial identity in the linear coordinates of a real basis of
`Herm 𝕜 m` that holds on the open cone holds everywhere: the cone contains a box with infinite
sides in those coordinates, and Mathlib's `MvPolynomial.funext_set` applies.

*Needs:* Mathlib `Matrix.charpoly_mul_comm`, `CFC.sqrt_mul_sqrt_self`, `MvPolynomial.eval`,
`MvPolynomial.funext_set`.

**Checks.**
- `m = 1`: both sides are `T − x y`.
- `X = diag(1, 0)`, `Y = [[1, 1], [1, 1]]` (both positive semidefinite, both singular over `ℝ`):
  `X^(1/2) Y X^(1/2) = diag(1, 0)` and `Y^(1/2) X Y^(1/2) = [[1/2, 1/2], [1/2, 1/2]]`, both with
  characteristic polynomial `T² − T`.
- Negative control: the products `X Y = [[1, 1], [0, 0]]` and `Y X = [[1, 0], [1, 0]]` are
  different matrices with the same characteristic polynomial; the identity is spectral, not an
  identity of matrices.
- Negative control: the polynomials `x₁₂` and `0` agree on the diagonal positive definite
  matrices, a subset of the cone with empty interior, and are different; the polynomial
  extension needs agreement on an open set.

### 1.3 Triangular decomposition and generalized powers

- **Triangular decomposition** (`existsUnique_lowerGram`): every positive definite `X` is
  `T Tᴴ` for exactly one lower triangular `T` with positive diagonal (Muirhead, Theorem A9.7,
  p. 592, real, in the transposed form `A = T′T` with `T` upper triangular).
- **Generalized powers of `T Tᴴ`** (`vectorPower_lowerGram`):
  `Δ_s(T Tᴴ) = ∏ᵢ tᵢᵢ^(2sᵢ)` (Terras, Proposition 1.2.1 (1), p. 45, real).
- **Triangular multiplicativity** (`vectorPower_selfAdjointConjugate_lowerPart`): for `T` lower
  triangular with positive diagonal and `Y` positive definite,
  `Δ_s(T Y Tᴴ) = Δ_s(T Tᴴ) Δ_s(Y)` (Faraut–Korányi, Proposition VI.3.10, p. 114; Terras,
  Proposition 1.2.1 (2), p. 45, real).

*Proof route.* Existence is Tau Ceti's
`Matrix.PosDef.exists_isUpperTriangular_conjTranspose_mul_self_eq` (Cholesky over `RCLike` fields),
which gives `X = Bᴴ B` with `B` upper triangular with positive diagonal: take `T = Bᴴ`. Uniqueness
because `T₁⁻¹ T₂` is lower triangular with positive diagonal and unitary, hence the identity; over
`ℝ` this is Tau Ceti's `Matrix.IsLowerTriangular.eq_of_mul_transpose_self_eq`, and the argument over
`ℂ` is the same. For the powers, the leading `k × k` block of `T Y Tᴴ` is `T_k Y_k T_kᴴ` with `T_k`
the leading block of `T`, so `Δ_k(T Y Tᴴ) = (∏_(i≤k) tᵢᵢ)² Δ_k(Y)` by multiplicativity of the
determinant; the telescoped exponents of `vectorPower` turn these into the two statements with real
logarithms of positive numbers. Over `ℝ` the decomposition is StandardDistributions §6.2.

*Needs:* StandardDistributions §6.2; Mathlib `Matrix.det_mul`; Tau Ceti
`Matrix.PosDef.exists_isUpperTriangular_conjTranspose_mul_self_eq`,
`Matrix.IsLowerTriangular.eq_of_mul_transpose_self_eq`, `Matrix.selfAdjointConjugate`.

**Checks.**
- `m = 1`: `T = (√x)`, and `Δ_s(x) = x^s`.
- `X = [[4, 2], [2, 3]]`, `𝕜 = ℝ`: `T = [[2, 0], [1, √2]]`; `Δ_s(X) = 4^(s₁ − s₂) 8^(s₂)` and
  `t₁₁^(2s₁) t₂₂^(2s₂) = 4^(s₁) 2^(s₂)`, equal.
- `X = [[2, i], [−i, 2]]`, `𝕜 = ℂ`: `T = [[√2, 0], [−i/√2, √(3/2)]]`, and `T Tᴴ = X`.
- With constant exponent `a`, `vectorPower` telescopes to `detPow X a`; for `s = (1, 0, …, 0)`
  it is the entry `x₁₁`.
- Negative control: multiplicativity fails for upper triangular `T`. With `s = (0.8, −0.5)`,
  `Y = [[1, 1/2], [1/2, 2]]` and `T = [[1.3, 0], [0.4, 0.7]]` over `ℝ`, the two sides agree to
  `10⁻¹⁵`, while for the upper triangular `Tᴴ` they differ by `0.928`; over `ℂ`, with
  `Y = [[1, (1 + i)/2], [(1 − i)/2, 2]]` and `T = [[1.3, 0], [0.4 + 0.2i, 0.7]]`, the difference
  for `Tᴴ` is `0.672`.
- Negative control: without positivity of the diagonal, `diag(−1, 1) · diag(−1, 1)ᴴ = I` gives a
  second factorization of `I`, so uniqueness fails.

## Layer 2: measures and Jacobians

### 2.1 Coordinate measure

`coordVolume 𝕜 m` and `invMeasure 𝕜 m` are defined in *Conventions*.

- **The two fields** (`coordVolume_real`, `coordVolume_complex`): `coordVolume ℝ m` is Tau Ceti's
  `TauCeti.symmetricLebesgue m` and `coordVolume ℂ m` is `TauCeti.hermitianLebesgue m`. The
  proofs are given, from `TauCeti.volume_symmetricMatrix_eq_smul_symmetricLebesgue` and
  `TauCeti.volume_hermitianMatrix_eq_smul_hermitianLebesgue`.

*Needs:* StandardDistributions §6.1; RandomMatrices §5.1; Tau Ceti
`TauCeti.volume_symmetricMatrix_eq_smul_symmetricLebesgue`,
`TauCeti.volume_hermitianMatrix_eq_smul_hermitianLebesgue`.

**Checks.**
- `m = 1`: `coordVolume` is Lebesgue measure on the real `1 × 1` matrices in both fields.
- `m = 2`, `𝕜 = ℝ`: the factor is `2^(−1/2)`; the unit square of coordinates
  `0 ≤ x₁₁, x₂₂, x₁₂ ≤ 1` has `coordVolume` `1` and trace-form volume `√2`.
- `m = 2`, `𝕜 = ℂ`: the factor is `2^(−1) = 1/2`, `n = 4`.
- Negative control: with the trace-form volume in place of `coordVolume`, the gamma integral of
  3.1 at `m = 2` is `√2 Γ₂(s)` over `ℝ` and `2 Γ₂(s)` over
  `ℂ`, the gamma function of Faraut and Korányi.
- `invMeasure` at `m = 1` is `x⁻¹ dx` on `(0, ∞)` in both fields.
- `invMeasure` at `m = 1` gives the intervals `(1/2, 2)` and `(1, 4)` the same mass `2 log 2`,
  by invariance under the dilation `x ↦ 2x`; `coordVolume` gives them `3/2` and `3`.

### 2.2 Congruence, inversion and the invariant measure

- **Congruence for `coordVolume`** (`lintegral_comp_selfAdjointConjugate_coordVolume`): for an
  invertible `C`, substituting `X ↦ C X Cᴴ` multiplies `dX` by `|det C|^(2h)`; real:
  `|det C|^(m+1)`, complex: `|det C|^(2m)`. Both cases are suppliers' results; the statement is
  their packaging for `RCLike` fields and `coordVolume` (Muirhead, Theorem 2.1.6, p. 58;
  Mathai–Provost–Haubold, Theorems 1.6.5 and 1.6a.5, p. 44; Herz, §1, p. 478; Chikuse, Lemma 1.5.1
  (ii), p. 19).
- **Inversion** (`lintegral_posCone_comp_hermInv`): on the cone, substituting `X ↦ X⁻¹` multiplies
  `dX` by `Δ(X)^(−2h)`; real: `Δ(X)^(−(m+1))`, complex: `Δ(X)^(−2m)` (Muirhead, Theorem 2.1.8,
  p. 59; Mathai–Provost–Haubold, Theorems 1.6.6 and 1.6a.6, p. 45; Chikuse, Lemma 1.5.1 (iv),
  p. 19).
- **Invariance of `d_*X`** (`map_invMeasure`): `invMeasure` is invariant under congruence by every
  invertible `C` and under inversion, using `Δ(C X Cᴴ) = |det C|² Δ(X)`.

*Proof route.* Over `ℂ` congruence is Tau Ceti's `MeasureTheory.lintegral_comp_selfAdjointConjugate`
for the Haar measure `coordVolume ℂ m`; over `ℝ` it is StandardDistributions §6.1
(`Matrix.GeneralLinearGroup.map_symmetricCongruence_symmetricLebesgue`, with
`coordVolume_real`). For a general `RCLike` field the same argument runs through Mathlib's
`MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar` and the determinant of the
real-linear map `Matrix.selfAdjointConjugate ℝ C`: Tau Ceti's `Matrix.det_selfAdjointConjugate`
when the imaginary unit is nonzero and `Matrix.det_symmetricCongruenceLinearMap` when it is zero.
For inversion, the derivative at `X` is `U ↦ −X⁻¹ U X⁻¹`, a congruence by `X⁻¹` up to sign, of
absolute determinant `Δ(X)^(−2h)`; inversion is a smooth involution of the open cone, and the
change-of-variables formula for injective differentiable maps (Mathlib
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`) gives the formula. Over `ℝ`
this is StandardDistributions §6.6 (Tau Ceti's `TauCeti.map_symmetricInv_symmetricLebesgue`). The
invariance follows by substituting the two Jacobians into the density `Δ^(−h)`.

*Needs:* 2.1; StandardDistributions §§6.1, 6.6; Mathlib
`MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`,
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`; Tau Ceti
`MeasureTheory.lintegral_comp_selfAdjointConjugate`,
`Matrix.GeneralLinearGroup.map_symmetricCongruence_symmetricLebesgue`,
`Matrix.det_selfAdjointConjugate`, `Matrix.det_symmetricCongruenceLinearMap`,
`TauCeti.map_symmetricInv_symmetricLebesgue`.

**Checks.**
- `m = 1`: `x ↦ c² x` has Jacobian `c²` (`h = 1`); `x ↦ 1/x` has Jacobian `x⁻²`; and
  `x⁻¹ dx` is invariant under both.
- Finite differences at `X = [[2, 1], [1, 3]]` with `C = [[1, 2], [1/2, −1]]` over `ℝ` give the
  congruence Jacobian `8 = |−2|³` and the inversion Jacobian `0.008 = 5⁻³`; at
  `X = [[2, i], [−i, 3]]` with `C = [[2, i], [1/2, 1 + i]]` over `ℂ` they give
  `39.0625 = |2 + 1.5i|⁴` and `0.0016 = 5⁻⁴`.
- Negative control: the real exponent `m + 1` in the complex case gives `|det C|³` instead of
  `|det C|⁴` at `m = 2`.
- Negative control: `Δ^(−h) dX` with `h` replaced by `m` (the complex value) is not invariant
  under inversion over `ℝ` for `m = 2`: the inversion Jacobian `Δ^(−3)` maps `Δ^(−2) dX` to
  `Δ^(−1) dX`.

### 2.3 Triangular coordinates

- **The triangular change of variables** (`lintegral_posCone_eq_lowerChart`): on the cone,
  `dX = 2^m ∏ᵢ tᵢᵢ^(1 + d(m − i)) dT` under `X = T Tᴴ`, with one-based `i`; real:
  `2^m ∏ᵢ tᵢᵢ^(m − i + 1)`, complex: `2^m ∏ᵢ tᵢᵢ^(2(m − i) + 1)` (Muirhead, Theorem 2.1.9, p. 60;
  Mathai–Provost–Haubold, Theorems 1.6.7 and 1.6a.7, p. 47; Faraut–Korányi, Theorem VI.3.9,
  p. 114, for symmetric cones in trace-form volume).

*Proof route.* Order the coordinates column by column. The derivative of `T ↦ T Tᴴ` is block
triangular; the block of column `i` has the entry `2tᵢᵢ` for the diagonal entry and `d(m − i)`
entries `tᵢᵢ` for the real coordinates below it. The map is injective on `lowerChart` with image
the cone (1.3), and the change-of-variables formula for injective differentiable maps gives the
result. Over `ℝ` this is StandardDistributions §6.2 in Tau Ceti's lower-triangular coordinates.

*Needs:* 1.3; StandardDistributions §6.2; Mathlib
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.

**Checks.**
- `m = 1`: `x = t²`, `dx = 2t dt`.
- `m = 2`, `𝕜 = ℂ`: `dX = 4 t₁₁³ t₂₂ dT`; at `T = [[1.3, 0], [0.4 + 0.2i, 0.7]]` finite
  differences give `6.1516 = 4 · 1.3³ · 0.7`.
- Negative control: the real exponents `m − i + 1` used over `ℂ` give `4 t₁₁² t₂₂ = 4.732` at the
  same `T`, against `6.1516`.
- `m = 2`, `𝕜 = ℝ`: at `T = [[1.3, 0], [0.4, 0.7]]` finite differences give
  `4.732 = 4 · 1.3² · 0.7`.

### 2.4 Spectral coordinates

RandomMatrices §5.2 owns the spectral change of variables on the real symmetric and complex
Hermitian matrices, with the null set of repeated eigenvalues, the stabilizer, the multiplicity
`m!` and the normalized Haar factor, and Tau Ceti's `TauCeti.exists_lintegral_selfAdjoint_spectral`
states it for the trace-form volume with an unspecified positive constant. Owned here is the value
of the constant for `coordVolume` and the decreasing chamber.

- **Spectral coordinates with their constant** (`lintegral_coordVolume_spectral`): for every
  measurable `f ≥ 0` on `Herm 𝕜 m`,
  `∫ f dX = spectralConstant 𝕜 m · ∫_(x decreasing) |V(x)|^d ∫_U f(U diag(x) Uᴴ) dU dx`, with `V`
  the Vandermonde determinant and `dU` the Haar probability measure on the unitary group of `𝕜`.
  Real: `spectralConstant ℝ m = π^(m²/2)/Γ_m(m/2)` (Muirhead, Theorem 3.2.17, p. 104; Terras,
  Proposition 1.2.3, p. 49, with the unordered eigenvalues).

*Proof route.* RandomMatrices §5.2, or Tau Ceti's spectral integration with `coordVolume_real` and
`coordVolume_complex`, gives the formula with some positive constant. Evaluate both sides at
`f(X) = exp(−tr X²/2)`: the left side is `(2π)^(m/2) π^((n − m)/2)`, and the right side is the
constant divided by `m!` times Mehta's integral (SpecialFunctionsGamma §10.3) with `c = θ`.

*Needs:* 2.1; RandomMatrices §5.2; SpecialFunctionsGamma §10.3; Tau Ceti
`TauCeti.exists_lintegral_selfAdjoint_spectral`, `TauCeti.haarProb`.

**Checks.**
- `m = 1`: `spectralConstant 𝕜 1 = 1`.
- `m = 2`: `spectralConstant 𝕜 2 = π` in both fields; for `𝕜 = ℝ` the rotation angle runs over
  `[0, π)` with Jacobian `|x₁ − x₂|`.
- `m = 2`, test function `exp(−tr X⁴)`: both sides are `3.4477707` over `ℝ` and `3.4894321` over
  `ℂ`.
- Real `m = 1, …, 5` and complex `m = 1, …, 5`: `spectralConstant` equals `π^(m²/2)/Γ_m(m/2)` and
  `π^(m(m−1))/Γ_m(m)` respectively, to 25 digits.
- Negative control: dropping `m!` (the constant for unordered eigenvalues) gives half the Gaussian
  integral at `m = 2`.

### 2.5 Logarithmic coordinates

- **The radial density in logarithmic coordinates** (`lintegral_invMeasure_logSpectral`): with
  eigenvalues `xᵢ = e^(uᵢ)`, for every measurable `f ≥ 0`,
  `∫ f d_*X = spectralConstant 𝕜 m · ∫_(u decr.) ∏_(i<j) |2 sinh((uᵢ − uⱼ)/2)|^d ∫ f dU du`,
  with `f` evaluated at `U diag(e^u) Uᴴ`. A simultaneous translation of all `uᵢ` is a dilation
  of `X`, and `Σ uᵢ = 0` is the determinant-one locus. This is an adaptation of 2.4.

*Proof route.* Restrict 2.4 to the cone (all `xᵢ > 0`) and substitute `xᵢ = e^(uᵢ)`, with
`dx = e^(Σ uᵢ) du`. Write `|xᵢ − xⱼ| = e^((uᵢ+uⱼ)/2) |2 sinh((uᵢ − uⱼ)/2)|`; each `uᵢ` occurs in
`m − 1` pairs, so the exponentials contribute `e^(θ (m − 1) Σ uᵢ)`, which cancels against
`Δ^(−h) = e^(−h Σ uᵢ)` and the Jacobian `e^(Σ uᵢ)`.

The substitution is Mathlib's `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.

*Needs:* 2.4; Mathlib `Real.sinh`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.

**Checks.**
- `m = 1`: `x⁻¹ dx = du`.
- The pointwise identity `|V(e^u)|^d e^((1 − h) Σ uᵢ) = ∏_(i<j) |2 sinh((uᵢ − uⱼ)/2)|^d`: at
  `u = (0.9, −0.4)` both sides are `1.3934951` over `ℝ` and `1.9418285` over `ℂ`; at
  `u = (1.1, 0.3, −0.8)` they are `2.0888189` and `4.3631645`.
- Negative control: at `u = (1, 0)`, `m = 2`, `𝕜 = ℝ`, the left side is
  `(e − 1) e^(−1/2) = 2 sinh(1/2) = 1.0422`, while `2 sinh(1)` without the half is `2.3504`.

## Layer 3: gamma, beta and Dirichlet integrals and polar coordinates

### 3.1 The gamma function of the cone

- **Absolute convergence** (`integrable_vectorPower_iff`): `etr X Δ_s(X)` is integrable for
  `d_*X` if and only if `Re sⱼ > θ (j − 1)` for every `j` (Faraut–Korányi, Theorem VII.1.1, p. 123,
  and Gindikin, Theorem 2.1, p. 22, both for sufficiency; necessity is the Tonelli argument of
  the route).
- **The gamma integral** (`integral_vectorPower`): under these conditions
  `∫ etr X Δ_s(X) d_*X = π^((n − m)/2) ∏ⱼ Γ(sⱼ − θ (j − 1))` (Faraut–Korányi, Theorem VII.1.1,
  p. 123, in trace-form volume; Gupta–Nagar, Theorem 1.4.1, p. 19, real scalar;
  Mathai–Provost–Haubold, (5.1a.3), p. 292, complex scalar; Terras, (1.45), p. 47, real vector).
- **The real case** (`coneGamma_real`): `coneGamma ℝ m a` is Tau Ceti's
  `TauCeti.multivariateGamma m a` for real `a`. The proof is given.
- **Recurrence** (`coneGamma_add_one`, a sanity check): `Γ_m(a + 1) = Γ_m(a) ∏ⱼ (a − θ (j − 1))`
  for `a` off the points `θ (j − 1)`. The proof is given.

*Proof route.* By 2.3 and 1.3 the integrand becomes
`2^m ∏ᵢ tᵢᵢ^(2sᵢ − 2h + 1 + d(m − i)) e^(−Σ |tᵢⱼ|²)`, a product of `m` one-dimensional gamma
integrals `2 ∫₀^∞ t^(2(sᵢ − θ(i − 1)) − 1) e^(−t²) dt = Γ(sᵢ − θ (i − 1))` and `(n − m)` Gaussian
integrals `√π`. Tonelli on the norm gives integrability exactly when every exponent is
`> −1`; at equality the diagonal integral diverges logarithmically. Over `ℝ` with real scalar
exponent this is StandardDistributions §6.3.

*Needs:* 1.3, 2.3; StandardDistributions §6.3; Mathlib `Complex.Gamma_eq_integral`,
`Complex.Gamma_add_one`, `Complex.Gamma_ofReal`, `integral_gaussian`.

**Checks.**
- `m = 1`: `Γ_1(s) = Γ(s)`, convergence for `Re s > 0`.
- `m = 2`, `𝕜 = ℝ`: three-dimensional quadrature of the integral at `s = (2.3, 1.9)`,
  `(1.7, 2.6)` and `(3, 3)` gives `1.834811009`, `1.685386617` and `4.71238898`, the values of
  `√π Γ(s₁) Γ(s₂ − 1/2)`.
- `m = 2`, `𝕜 = ℂ`: at the same `s` it gives `3.916880635`, `2.550604584` and `6.283185307`, the
  values of `π Γ(s₁) Γ(s₂ − 1)`, the complex gamma `Γ̃₂` of Mathai–Provost–Haubold, p. 292.
- `coneGamma ℝ m a` equals `TauCeti.multivariateGamma m a` at `(m, a)` equal to `(1, 1.3)`,
  `(2, 2.2)` and `(3, 4.1)`.
- Negative control: `s = (1, 1/2)` at `m = 2`, `𝕜 = ℝ` violates the condition at `j = 2`
  (`Re s₂ = θ`) and the integral diverges; `s = (1/2, 1)` satisfies it, so the condition is not
  symmetric in the `sⱼ`.
- Negative control: `coneGamma_add_one` without its hypothesis fails at `m = 1`, `a = 0`, where
  Mathlib's `Γ(0) = 0` makes the right side `0` and the left side `Γ(1) = 1`.
- `coneGammaVec 𝕜 0 s = 1`.

### 3.2 The beta integral of the first kind

- **Vector beta integral** (`integral_vectorBeta`): for `Re pⱼ, Re qⱼ > θ (j − 1)`,
  `Δ_(p−h)(U) Δ_(q−h)(I − U)` is integrable on `0 < U < I` and its integral is
  `Γ_m(p) Γ_m(q)/Γ_m(p + q)` (Faraut–Korányi, Theorem VII.1.7 (i), p. 130; Gindikin, Theorem 2.2,
  (2.35), pp. 24–25; scalar form in Gupta–Nagar, Theorem 1.4.2, p. 20, and Mathai–Provost–Haubold,
  (5.3a.2), p. 305, complex).
- **Scaled form** (`integral_vectorBeta_scaled`): for `X` positive definite,
  `∫_(0<Y<X) Δ_(p−h)(Y) Δ_(q−h)(X − Y) dY = B_m(p, q) Δ_(p+q−h)(X)` (Faraut–Korányi, Theorem
  VII.1.7 (ii), p. 130). The scalar form with an arbitrary endpoint is the constant-exponent case.

*Proof route.* For the scaled form, write `X = T Tᴴ` (1.3) and substitute `Y = T Z Tᴴ` (2.2): by
1.3 the integral is `Δ_(p+q−h)(X)` times its value at `X = I`. For the value, multiply the
scaled form by `etr X` and integrate over the cone: by Tonelli and the substitution
`X = Y + W` the left side is `Γ_m(p) Γ_m(q)` (3.1), and the right side is `B_m(p, q) Γ_m(p + q)`.
Run the argument with `|·|` first to get integrability.

*Needs:* 1.3, 2.2, 3.1.

**Checks.**
- `m = 1`: Euler's beta integral.
- `m = 2`, scalar `a = 2.6`, `b = 3.1`: quadrature gives `Γ₂(a) Γ₂(b)/Γ₂(a + b)`, which is
  `0.0035259467` over `ℝ` and `0.0082461406` over `ℂ`, to seven digits.
- `m = 2`, `𝕜 = ℝ`, vector `p = (2.7, 1.9)`, `q = (2.9, 2.2)`: quadrature gives
  `Γ₂(p) Γ₂(q)/Γ₂(p + q) = 0.017629136` to seven digits, and the scaled form at
  `X = [[2, 1/2], [1/2, 1]]` gives `0.2136362` on both sides.
- Negative control: the beta function in trace-form normalization is the same, while the
  integral against trace-form volume is `2^((n−m)/2)` times larger; the identity needs one
  measure on both sides.

### 3.3 The beta integral of the second kind

- **The substitution** (`lintegral_coneInterval_betaSubst`): `T = U (I − U)⁻¹ = (I − U)⁻¹ − I`
  maps `0 < U < I` onto the cone with Jacobian `Δ(I − U)^(−2h)` (Gupta–Nagar, (1.4.9), p. 20).
- **Beta integral of the second kind** (`integral_betaPrime`): for `Re a, Re b > θ (m − 1)`,
  `∫_Ω Δ(T)^(a−h) Δ(I + T)^(−(a+b)) dT = Γ_m(a) Γ_m(b)/Γ_m(a + b)` (Gupta–Nagar, (1.4.9), p. 20;
  Mathai–Provost–Haubold, (5.3a.4), p. 305, complex).

*Proof route.* The map is `U ↦ (I − U)⁻¹ − I`: inversion maps `{I − U : 0 < U < I}` onto
`{V > I}` (order reversal of inversion on the cone), with Jacobian `Δ(I − U)^(−2h)` by 2.2, and
the translation by `−I` preserves `dX`. Substitute in 3.2 with `U = T (I + T)⁻¹`, keeping all
bases positive: `Δ(U) = Δ(T)/Δ(I + T)` and `Δ(I − U) = Δ(I + T)⁻¹`.

*Needs:* 2.2, 3.2.

**Checks.**
- `m = 1`: `∫₀^∞ t^(a−1) (1 + t)^(−a−b) dt = B(a, b)`.
- `m = 2`, `a = 2.6`, `b = 3.1`: quadrature gives the values `0.0035259467` over `ℝ` and
  `0.0082461406` over `ℂ` of 3.2, to eight digits.
- The substitution at `m = 1`: `t = u/(1 − u)`, `dt = (1 − u)⁻² du`.
- Negative control: at `m = 1` with `f(t) = e^(−t)`, the correct Jacobian gives
  `∫₀¹ e^(−u/(1−u)) (1 − u)⁻² du = ∫₀^∞ e^(−t) dt = 1`, while the exponent `−h = −1` in place of
  `−2h` gives `∫₀^∞ e^(−t) (1 + t)⁻¹ dt = 0.5963`.

### 3.4 The Dirichlet integral

- **The Dirichlet integral** (`integral_dirichlet`): for `Re aᵢ > θ (m − 1)`, `i = 0, …, k`,
  `∫ ∏_(i<k) Δ(Uᵢ)^(aᵢ−h) · Δ(I − Σ Uᵢ)^(a_k − h) dU₀ ⋯ dU_(k−1)`, over the matrix simplex
  `coneSimplex 𝕜 m k` of `Uᵢ > 0` with `Σ Uᵢ < I`, is `∏ᵢ Γ_m(aᵢ)/Γ_m(Σ aᵢ)` (Gupta–Nagar,
  Definition 1.4.4 and Theorem 1.4.3, p. 21, real).

*Proof route.* Induction on `k`: integrate the last variable over `0 < U_(k−1) < I − Σ_(i<k−1) Uᵢ`
by the scaled form of 3.2, which merges `a_(k−1)` and `a_k` into `a_(k−1) + a_k` with factor
`B_m(a_(k−1), a_k)`; run the induction on the absolute values first. For `k = 0` both sides are
`1`.

*Needs:* 3.2.

**Checks.**
- `m = 1`, `k = 2`, `a = (1.7, 2.3, 1.4)`: quadrature agrees with
  `Γ(1.7) Γ(2.3) Γ(1.4)/Γ(5.4) = 0.0210904`.
- `m = 2`, `𝕜 = ℝ`, `k = 2`, `a = (2, 2.5, 3)`: the exact value
  `Γ₂(2) Γ₂(2.5) Γ₂(3)/Γ₂(7.5) = 7.30351 · 10⁻⁶`; a Monte Carlo estimate with `2 · 10⁸` samples
  gives `(7.2971 ± 0.0097) · 10⁻⁶`.
- `k = 1` is 3.2 with `a = a₀`, `b = a₁`; `k = 0` gives `1 = Γ_m(a₀)/Γ_m(a₀)`, the simplex
  `coneSimplex 𝕜 m 0` being the one point of the empty product.
- Negative control: at `m = 1`, `k = 2`, the pair `U = (0.6, 0.6)` has both entries in `(0, 1)` but
  is not in `coneSimplex 𝕜 1 2`, since `1 − 0.6 − 0.6 < 0`: the condition is on the sum, not on
  each `Uᵢ`.

### 3.5 Polar coordinates of rectangular matrices

For `l ≥ m`, an `l × m` matrix `A` of full rank is `A = Q X^(1/2)` with `X = Aᴴ A` positive
definite and `Q = A X^(−1/2)` an orthonormal frame; the frames are `U E` for `U` in the unitary
group `U_l(𝕜)` and `E = frameEmbedding 𝕜 l m` the first `m` columns of the identity, and they
form the quotient `U_l(𝕜)/U_(l−m)(𝕜)`.

- **The polar integration formula** (`lintegral_rect_polar`): with product Lebesgue measure `dA`
  on the real coordinates of `A` and Haar probability measure on `U_l(𝕜)`, for measurable
  `g ≥ 0`,
  `∫ g dA = π^(dlm/2)/Γ_m(lθ) · ∫_Ω Δ(X)^(lθ − h) ∫_U g(U E X^(1/2)) dU dX` (Herz, Lemma 1.4,
  p. 482; Muirhead, Theorem 2.1.14, p. 66, and Theorem 2.1.15, p. 70; Chikuse, Lemma 1.5.2 (i),
  p. 20, real).

*Proof route.* The rank-deficient matrices are a null set (a nonzero maximal minor is a nonzero
polynomial). Right multiplication `A ↦ A C` acts on `X = Aᴴ A` by `Cᴴ X C`, the congruence of 2.2 by
`Cᴴ`, and on `dA` by `|det C|^(dl)`, so the image of `dA` under `A ↦ Aᴴ A` has a density relative to
`dX` that transforms like `Δ^(lθ − h)` by 2.2, and is a constant multiple of it. Invariance of `dA`
under left multiplication by `U_l(𝕜)` makes the fibre measure the image of Haar measure. The
constant comes from `g(A) = exp(−tr Aᴴ A)`: the left side is `π^(dlm/2)` and the right side is
`(π^(dlm/2)/Γ_m(lθ)) Γ_m(lθ)` by 3.1 with `s = lθ`.

Tau Ceti has the local complex Gram density for square matrices near the identity, with the
volume of the unitary group (`TauCeti/MeasureTheory/Measure/HermitianMatrix/GramDensity.lean`), and
StandardDistributions §6.4 has the law of the real Gaussian Gram matrix; both are special cases of
this formula (square or Gaussian), which is owned here for all `l ≥ m`, both fields and every
`g ≥ 0`.

*Needs:* 2.2, 3.1; StandardDistributions §6.4; Mathlib `CFC.sqrt`; Tau Ceti `TauCeti.haarProb`.

**Checks.**
- `m = l = 1`, `𝕜 = ℝ`: `∫ g(a) da = ∫₀^∞ x^(−1/2) (g(√x) + g(−√x))/2 dx`.
- `m = 1`, `l = 2`, `𝕜 = ℝ`: `g = e^(−|a|²) |a|^(2t)` gives `π Γ(t + 1)` on both sides.
- Moments `E Δ(Aᴴ A)^(0.7)` for Gaussian `A` with density `π^(−dlm/2) e^(−tr Aᴴ A)`: the
  formula gives `Γ_m(lθ + 0.7)/Γ_m(lθ)`, which is `0.51802`, `0.47069`, `1.1297` over `ℝ` and
  `0.90864`, `1.4036`, `3.2212` over `ℂ` at `(l, m) = (1, 1), (2, 2), (3, 2)`; Monte Carlo with
  `2 · 10⁶` samples agrees within `1.4` standard errors in each case.
- `frameEmbedding 𝕜 l m` has `Eᴴ E = I_m`; for `l = m` it is the identity.
- Negative control: for `l > m`, `E Eᴴ = diag(I_m, 0) ≠ I_l`, so `E` is an isometry but not
  unitary.
- Negative control: with the gamma function of Faraut and Korányi in place of `Γ_m`, the constant
  at `m = 2` is too small by the factor `√2` over `ℝ` and `2` over `ℂ`.

## Layer 4: Laplace transforms

### 4.1 The tube, holomorphy and uniqueness

- **The determinant on the tube** (`exp_tubeLogDet`): for `S` positive definite and any `T`,
  `exp(tubeLogDet(S + iT)) = Δ(S + iT)`.
- **Holomorphy of the logarithm** (`analyticOnNhd_tubeLogDet`): `tubeLogDet` is holomorphic on the
  tube, in the linear coordinates of any real basis (Herz, p. 479).

Hence `Δ` has no zero on the tube, and, since `tubeLogDet(S + i0) = log Δ(S)` by definition,
`tubeLogDet` is the holomorphic continuation of the real logarithm of `Δ` from the cone.

- **Holomorphy of the transform** (`analyticOnNhd_laplace`): if the Laplace integral of `f`
  converges absolutely at every real `S > 0`, then `𝓛f` is holomorphic on the tube (Herz, p. 479).
- **Uniqueness** (`ae_eq_of_laplace_eq`): two functions with absolutely convergent transforms at
  every `S > 0` whose transforms agree at every real `S > 0` are equal almost everywhere on the
  cone (Gupta–Nagar, Definition 1.4.1, p. 18, for the real case, as a consequence of inversion).

*Proof route.* For the determinant, `S + iT = S^(1/2)(I + i S^(−1/2) T S^(−1/2)) S^(1/2)`; the
middle matrix has the eigenvalues `1 + iτ` with `τ` real, the eigenvalues of `S⁻¹ T`, so
`Δ(S + iT) = Δ(S) ∏ (1 + iτ)` and every factor has positive real part, where the principal
logarithm is holomorphic. The `τ` depend on `S` and `T` separately, not holomorphically on `Z`
(at `m = 1` the sum is `Log z − log(Re z)`), so holomorphy goes through the eigenvalues `μ` of
`Z` itself. For a unit eigenvector `v`, `Re μ = vᴴ S v > 0`, so the roots of `det(ζ − Z)`, whose
coefficients are polynomials in `Z`, lie in the open right half-plane, and
`F(Z) = Σ_μ Log μ` is holomorphic on the tube with `exp F = Δ`, by the holomorphic dependence of
`Σ_μ φ(μ)` on the coefficients (Cauchy's integral `(2πi)⁻¹ ∮ φ(ζ) p′(ζ)/p(ζ) dζ` over a contour
enclosing the roots, locally constant in `Z`). The same integral, with the characteristic
polynomial of `S⁻¹ T` (real roots, coefficients continuous in `(S, T)`) and `φ(ζ) = Log(1 + iζ)`,
shows that `tubeLogDet` is continuous. Two continuous logarithms of `Δ` on the convex tube that
agree at `Z = I` (both are `0`) are equal, so `tubeLogDet = F`. For the transform, a
compact subset of the tube has real parts bounded below by some `S₀ > 0`, and
`|e^(−tr Z X)| ≤ e^(−tr(S₀ X))` dominates the integrand and its derivatives uniformly.

For uniqueness, first extend the agreement from the real cone to the tube. Fix `S > 0` and `T`.
The map `w ↦ 𝓛f(S + wT)` is holomorphic on the strip `{w : S + (Re w) T > 0}`, by the holomorphy
of the transform composed with an affine map; the strip is convex, hence preconnected
(`Convex.isPreconnected`), and contains a real interval around `0` on which the two transforms
agree. The identity theorem `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq` gives
agreement at `w = i`. Next fix `S > 0` and let `h = e^(−tr(S ·)) (f − g)`, extended by zero off the
cone; it is integrable, and its Fourier transform for the Frobenius pairing `Re tr(T X)` is
`T ↦ 𝓛f(S + iT) − 𝓛g(S + iT) = 0`. The transform of `conj h` at `T` is the conjugate of that of
`h` at `−T`, so the transforms of `Re h` and `Im h` vanish too. For each of these the positive and
negative parts are densities of finite measures (`MeasureTheory.Measure.withDensity`) with equal
characteristic functions (`MeasureTheory.charFun`), hence equal measures by
`MeasureTheory.Measure.ext_of_charFun`; the parts have disjoint supports, so both vanish almost
everywhere, and `f = g` almost everywhere on the cone.

*Needs:* 2.1; Mathlib `Matrix.charpoly`, `Polynomial.roots`, `Complex.log`, `AnalyticOnNhd`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `Convex.isPreconnected`,
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`, `MeasureTheory.Measure.withDensity`,
`MeasureTheory.charFun`, `MeasureTheory.Measure.ext_of_charFun`.

**Checks.**
- `m = 1`: `tubeLogDet(s + it) = log s + log(1 + it/s) = log(s + it)`, the principal logarithm.
- `exp(tubeLogDet Z) = det Z` at `Z = S + iT` with `S = [[2, 1], [1, 3]]`,
  `T = [[2, 2.5], [2.5, −2]]` over `ℝ` (both `15.25 − 3i`), and with `S = [[2, i], [−i, 3]]`,
  `T = [[4, 0.5 + i], [0.5 − i, 2]]` over `ℂ` (both `−1.75 + 14i`).
- Negative control: along `Z(t) = I + i t diag(5, 4, 3)`, `t ∈ [0, 1]`, `m = 3`, `𝕜 = ℂ`, the
  principal logarithm of `det Z` jumps by `2π` (its argument passes `π`, since
  `arctan 5 + arctan 4 + arctan 3 = 3.948 > π`), while `tubeLogDet` moves continuously to imaginary
  part `3.948`.
- `tubeLogDet(S + i0) = log Δ(S)`: `S⁻¹ · 0 = 0` has the root `0` with multiplicity `m`, and
  `log 1 = 0`.
- `m = 1`, `b = (1)`: `complexify b w = w` and `tubeCoords b` is the half-plane `Re w > 0`; for
  real `w` the point `complexify b w` is the real matrix `(w)`.
- Negative control: `w = i` at `m = 1` has real part `0` on the boundary of the cone, so it is not
  in `tubeCoords b`, and `tubeLogDet` there would need `log 0`.
- `toComplex` is the identity on complex matrices and the entrywise inclusion on real ones; at
  `X = [[0, i], [−i, 0]]` it returns `X`. Negative control: the entrywise conjugate would return
  `Xᵀ = [[0, −i], [i, 0]]`, and for `T = X` the pairing `tr(T X) = 2` would become
  `tr(T Xᵀ) = −2`.
- `Damped` at `m = 1`: `f(x) = e^x` is damped at `S = 2` and not at `S = 1/2`; `Damped 0 S` holds
  for every `S`. Negative control: `f = Δ^(a−h)` with `a = θ (m − 1)`, at `m = 2`, is damped at no
  `S`, by the divergence in 3.1.

### 4.2 Inversion

- **Laplace inversion** (`laplace_inversion`): let `f` vanish off the cone, let
  `e^(−tr(S ·)) f` be integrable for a fixed `S > 0`, and let `T ↦ 𝓛f(S + iT)` be integrable for
  `dT`. At every `X` in the cone where `f` is continuous,
  `f(X) = 2^(n − m)/(2π)^n ∫ e^(tr((S + iT) X)) 𝓛f(S + iT) dT` (Gupta–Nagar, Definition 1.4.1
  and (1.4.3), p. 18; Herz, p. 479; Terras, Exercise 1.2.2, p. 46, real).

*Proof route.* The slice `T ↦ 𝓛f(S + iT)` is the Fourier transform of `e^(−tr(S X)) f(X)` for the
pairing `Re tr(T X)`. In coordinates this pairing is
`Σᵢ tᵢᵢ xᵢᵢ + 2 Σ_(i>j) Re(conj(tᵢⱼ) xᵢⱼ)`, which doubles exactly `n − m` real frequencies, so
Euclidean Fourier inversion in `ℝ^n` (Mathlib `MeasureTheory.Integrable.fourierInv_fourier_eq`)
has the constant `2^(n − m)/(2π)^n` for `dT`. The cone is open, so continuity of `f` at `X`
is continuity of the extended function there.

*Needs:* 2.1; Mathlib `MeasureTheory.Integrable.fourierInv_fourier_eq`.

**Checks.**
- `m = 1`: the Bromwich formula `f(x) = (2π)⁻¹ ∫ e^((s+it)x) 𝓛f(s + it) dt`.
- `m = 2`: the constant is `2/(2π)³` over `ℝ` and `4/(2π)⁴` over `ℂ`; on the Gaussian
  `exp(−‖X‖²/2)` the inverse Fourier integral returns `1` at `X = 0` with these constants.
- Negative control: the constant `1/(2π)^n`, without the power of two, returns `1/2` over `ℝ`
  and `1/4` over `ℂ` at `m = 2` on the same Gaussian.
- Gupta–Nagar's `2^(p(p−1)/2)/(2πi)^(p(p+1)/2)` for a contour integral in `dZ = i^n dT` is the
  real case `n − m = p(p − 1)/2`.

### 4.3 Powers under the transform

- **Generalized powers at real points** (`integral_exp_pairing_vectorPower`): for `S > 0` and
  `Re sⱼ > θ (j − 1)`, `∫ e^(−tr(S X)) Δ_s(X) d_*X = Γ_m(s) Δ_s(S⁻¹)` (Faraut–Korányi, Proposition
  VII.1.2, p. 124, at real points; Gindikin, (2.30), p. 24; Terras, Exercise 1.2.4, p. 47, real).
- **Scalar powers on the tube** (`laplace_detPow`): for `Re a > θ (m − 1)` and `S > 0`,
  `𝓛(Δ^(a−h))(S + iT) = Γ_m(a) Δ(S + iT)^(−a)`, the power taken with `tubeLogDet`
  (Faraut–Korányi, Corollary VII.1.3, pp. 124–125, at real points in trace-form volume;
  Muirhead, Theorem 2.1.11,
  p. 61, real; Gupta–Nagar, (1.4.6), p. 19, real; Herz, (1.1), p. 479).

*Proof route.* For real `S`, factor `S⁻¹ = L Lᴴ` with `L` lower triangular (1.3) and substitute
`X = L Y Lᴴ` (2.2): `tr(S X) = tr Y`, `d_*X` is invariant, and `Δ_s(L Y Lᴴ) = Δ_s(L Lᴴ) Δ_s(Y)`;
3.1 finishes. For the tube, fix `S > 0` and `T`; both `w ↦ 𝓛(Δ^(a−h))(S + wT)` and
`w ↦ Γ_m(a) exp(−a tubeLogDet(S + wT))` are holomorphic on the convex strip
`{w : S + (Re w) T > 0}` (4.1), and they agree on its real points by the first statement with `s`
constant, since there `exp(−a tubeLogDet(S + wT)) = Δ(S + wT)^(−a)`. The identity theorem
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq` gives agreement at `w = i`. Over `ℝ` at
`T = 0` and real `a`, the statement is the scaled gamma integral of StandardDistributions §6.3,
against the same measure, whose weight `exp(−tr(R⁻¹ A))` and value `Δ(R)^a Γ_m(a)` are the case
`S = R⁻¹`.

*Needs:* 1.3, 2.2, 3.1, 4.1; StandardDistributions §6.3; Mathlib `Convex.isPreconnected`,
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.

**Checks.**
- `m = 1`: `∫₀^∞ e^(−zx) x^(a−1) dx = Γ(a) z^(−a)` for `Re z > 0`.
- `m = 2`, `𝕜 = ℝ`, `S = [[1.3, 0.4], [0.4, 0.9]]`, `s = (2.4, 1.8)`: quadrature agrees with
  `Γ₂(s) Δ_s(S⁻¹)`; `𝕜 = ℂ` with `S = [[1.3, 0.4 + 0.3i], [0.4 − 0.3i, 0.9]]` likewise.
- Negative control: `Δ_(−s)(S)` in place of `Δ_s(S⁻¹)` differs at the same point; for vector `s`
  the leading minors of `S⁻¹` are the trailing minors of `S` divided by `Δ(S)` (Jacobi's
  complementary minors, checked at `m = 4`), not the reciprocals of the leading
  minors of `S`.
- `m = 2`, `𝕜 = ℝ`, `Z = S + iT` with `S = [[1.2, 0.3], [0.3, 0.8]]`,
  `T = [[0.7, −0.4], [−0.4, 1.1]]`, `a = 2.7`: quadrature of
  the complex integral agrees with `Γ₂(a) exp(−a tubeLogDet Z)` to ten digits.

### 4.4 Cone convolution

- **The convolution theorem** (`laplace_coneConv`): if the Laplace integrals of `f` and `g`
  converge absolutely at `S > 0`, then the convolution integral converges absolutely for almost
  every `X` in the cone, the Laplace integral of `f * g` converges absolutely at `S`, and
  `𝓛(f * g)(S + iT) = 𝓛f(S + iT) 𝓛g(S + iT)` (Gupta–Nagar, (1.4.4), p. 18; Herz, p. 480).

*Proof route.* Extend `f` and `g` by zero off the cone. Then `f * g` is the additive convolution
on `Herm 𝕜 m`, because `X − Y` and `Y` are both in the cone exactly when `0 < Y < X`. Tonelli on
`e^(−tr(S X)) |f(X − Y)| |g(Y)|` with `X = Y + W` gives the absolute convergence, almost everywhere
and of the transform, and `e^(−tr(Z(Y + W))) = e^(−tr(Z Y)) e^(−tr(Z W))` gives the product.

*Needs:* 2.1; Mathlib `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_prod`,
`MeasureTheory.lintegral_add_right_eq_self`, `MeasureTheory.integral_add_right_eq_self`.

**Checks.**
- `m = 1`: the Laplace convolution theorem on `(0, ∞)`.
- `f = Δ^(a−h)/Γ_m(a)`, `g = Δ^(b−h)/Γ_m(b)`: `f * g = Δ^(a+b−h)/Γ_m(a + b)` by 3.2, and the
  transforms `Δ(Z)^(−a)`, `Δ(Z)^(−b)` multiply to `Δ(Z)^(−a−b)` by 4.3.
- Negative control: without extension by zero the integral over all `Y` in `Herm 𝕜 m` of
  `f(X − Y) g(Y)` with `f = g = 1` on the cone is infinite at `m = 1`, while the cone convolution
  is `x`.

## Downstream consumers

- RieszDistributionsAndFractionalIntegralsOnMatrixCones uses the invariant measure (2.2), the
  gamma function and its recurrence (3.1), the beta integrals of both kinds (3.2, 3.3), the polar
  coordinates (3.5), the transforms of powers on the tube (4.3) and the convolution theorem (4.4)
  for the Riesz distributions, their continuation, the Gram measures and the Riemann–Liouville
  and Kober integrals.
- ZonalPolynomialsOfMatrixArgument uses the product arguments (1.2), the generalized powers and
  triangular decomposition (1.3), the invariant measure (2.2) and the gamma and beta integrals
  (3.1, 3.2) for the spherical polynomials and the Laplace and beta integrals of zonal
  polynomials.
- HypergeometricFunctionsOfMatrixArgument uses the gamma and beta functions (3.1, 3.2) for the
  generalized Pochhammer symbols and the integral representations of its series.
- GaussAndConfluentFunctionsOfMatrixArgument uses the product arguments (1.2), the invariant
  measure (2.2), the gamma and beta integrals (3.1–3.3), and the Laplace transform with its
  uniqueness and the transforms of powers (4.1, 4.3) for Euler integrals and Laplace
  representations.
- BesselFunctionsOfMatrixArgumentAndHankelTransforms uses the invariant measure (2.2), the gamma
  integral (3.1), the polar coordinates (3.5), the uniqueness of the Laplace transform (4.1) and
  the transforms of powers (4.3) for the Laplace characterization of the Bessel functions, the
  second kind, the frame integrals and the Hankel transform.
- Work on matrix-variate distributions and latent roots can use the Jacobians (2.2, 2.3), the
  spectral coordinates (2.4, 2.5), the beta and Dirichlet integrals and the polar coordinates
  (3.2–3.5) and the Laplace transform of powers (4.3) for matrix beta, Wishart and Dirichlet laws
  in both fields.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved (three targets and two
sanity checks are proved there, see *Conventions*).

Owned here: the determinant law of 1.1; the uniqueness of the triangular decomposition over `ℂ`, its
form in the coordinates `lowerPart`, and the generalized powers of 1.3 (existence over both fields
is Tau Ceti's Cholesky factorization); `coordVolume` and `invMeasure` (2.1); in 2.2 the packaging of
the congruence Jacobian for `RCLike` fields and `coordVolume` (both cases are suppliers' results),
the inversion Jacobian over `ℂ` and the invariance of `d_*X`; the triangular change of variables
over `ℂ` (2.3); the value of the spectral constant (2.4); logarithmic coordinates (2.5); the gamma
integral with vector and complex exponents and its convergence criterion (3.1); the vector beta
integrals, the beta integral of the second kind and the Dirichlet integral (3.2–3.4); polar
coordinates of rectangular matrices (3.5); the tube logarithm and the Laplace transform with
holomorphy, uniqueness, inversion, transforms of powers and convolution (Layer 4).

**Not owned here.**
- The Jordan-algebra structure theory (spectral theorem, frames, rank, Peirce decomposition, the
  quadratic representation and the fundamental formula, the cone of squares, Koecher–Vinberg, the
  classification of simple algebras and the models) is
  [EuclideanJordanAlgebras](../EuclideanJordanAlgebras/README.md); 1.1 adds only the determinant
  law, which that roadmap does not state.
- The complex congruence Jacobian for every Haar measure on the Hermitian matrices is in Tau Ceti
  (`MeasureTheory.lintegral_comp_selfAdjointConjugate`), and 2.2 consumes it.
- The real symmetric carrier, its coordinate measure and the real congruence Jacobian are
  [StandardDistributions](../StandardDistributions/README.md) §6.1; real Cholesky coordinates and
  their Jacobian are its §6.2; the real multivariate gamma function with real parameter, its
  integral and the divergence for a non-positive-definite rate are its §6.3; the real inversion
  Jacobian is its §6.6; Wishart and inverse-Wishart laws and the real Gaussian Gram law are its
  §§6.4–6.6. Tau Ceti's local complex Gram density for square matrices
  (`TauCeti/MeasureTheory/Measure/HermitianMatrix/GramDensity.lean`) is a special case of 3.5. Here
  the real cases are the instances `𝕜 = ℝ` of statements for both fields, and their routes cite
  those sections.
- The complex Hermitian coordinate measure and its relation to trace-form volume, GOE and GUE are
  [RandomMatrices](../RandomMatrices/README.md) §5.1; the spectral change of variables and the
  eigenvalue densities for `β = 1, 2` are its §5.2, which 2.4 consumes; 2.4 adds only the value of
  the constant for `coordVolume`, and 2.5 is a further statement built on it.
- Mehta's integral is [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) §10.3.
- The eigenvalue forms of the gamma integral, of the Laplace transform of `Δ^μ` and of the
  Laplace transforms of Jack polynomials, for every Jack parameter, are
  [JackIntegralTransforms](../JackIntegralTransforms/README.md) §§1.2a, 2.1a and 2.2; here the
  integrals are over matrices, for the parameters `θ = 1/2` and `θ = 1` of the two fields, and
  the uniqueness and inversion of 4.1 and 4.2 are statements about functions of matrices, not
  of eigenvalues.
- The affine-invariant geometry of the cone is
  [OperatorMonotoneFunctionsAndMatrixMeans](../OperatorMonotoneFunctionsAndMatrixMeans/README.md)
  Layer 7 and is not used.
- Riesz distributions, Gindikin's positivity theorem, the determinant differential operator, and
  the Riemann–Liouville and Kober integrals of the cone are
  RieszDistributionsAndFractionalIntegralsOnMatrixCones; zonal polynomials and their integrals
  are ZonalPolynomialsOfMatrixArgument; the series `pFq` of matrix argument are
  HypergeometricFunctionsOfMatrixArgument, and the Gauss and confluent functions are
  GaussAndConfluentFunctionsOfMatrixArgument; Bessel functions of matrix argument and Hankel
  transforms are BesselFunctionsOfMatrixArgumentAndHankelTransforms. Matrix-variate distributions
  are outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `Matrix.charpoly_mul_comm`, `CFC.sqrt_mul_sqrt_self`, `CFC.sqrt`: spectra of products and
  square roots (1.2, 3.5).
- `MvPolynomial.eval`, `MvPolynomial.funext_set`: polynomials agreeing on a box (1.2).
- `Matrix.det_mul`: multiplicativity of determinants (1.3).
- `MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`,
  `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`: linear and nonlinear changes of
  variables (2.2, 2.3).
- `Complex.Gamma_eq_integral`, `Complex.Gamma_add_one`, `Complex.Gamma_ofReal`,
  `integral_gaussian`: one-dimensional gamma and Gaussian integrals (3.1).
- `Matrix.charpoly`, `Polynomial.roots`, `Complex.log`, `AnalyticOnNhd`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le`: the tube logarithm and holomorphy (4.1).
- `Convex.isPreconnected`, `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`: the identity
  theorem on strips (4.1, 4.3).
- `MeasureTheory.Measure.withDensity`, `MeasureTheory.charFun`,
  `MeasureTheory.Measure.ext_of_charFun`: uniqueness of Fourier transforms (4.1).
- `MeasureTheory.Integrable.fourierInv_fourier_eq`: Fourier inversion (4.2).
- `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_prod`,
  `MeasureTheory.lintegral_add_right_eq_self`, `MeasureTheory.integral_add_right_eq_self`: Fubini
  and translation invariance (3.2, 4.4).

### From Tau Ceti

- `TauCeti.symmetricLebesgue`, `TauCeti.volume_symmetricMatrix_eq_smul_symmetricLebesgue`
  (`TauCeti/MeasureTheory/Measure/SymmetricMatrix/Lebesgue.lean`) and `TauCeti.hermitianLebesgue`,
  `TauCeti.volume_hermitianMatrix_eq_smul_hermitianLebesgue`
  (`TauCeti/MeasureTheory/Measure/HermitianMatrix/Lebesgue.lean`): the coordinate measures of the
  two fields and their relation to trace-form volume (2.1).
- `Matrix.selfAdjointConjugate`, `Matrix.det_selfAdjointConjugate`,
  `Matrix.det_selfAdjointConjugate_complex`
  (`TauCeti/LinearAlgebra/Matrix/Hermitian/Congruence.lean`): congruence on self-adjoint matrices
  and its real determinant (1.3, 2.2).
- `MeasureTheory.lintegral_comp_selfAdjointConjugate`
  (`TauCeti/MeasureTheory/Measure/HermitianMatrix/Jacobian.lean`): the complex congruence
  Jacobian for every Haar measure on the Hermitian matrices (2.2).
- `Matrix.det_symmetricCongruenceLinearMap`,
  `Matrix.GeneralLinearGroup.map_symmetricCongruence_symmetricLebesgue`
  (`TauCeti/MeasureTheory/Measure/SymmetricMatrix/Congruence.lean`): the real congruence
  determinant and Jacobian (2.2).
- `TauCeti/Analysis/Matrix/PosDef.lean`: the positive definite self-adjoint matrices form an open
  set (1.2).
- `Matrix.PosDef.exists_isUpperTriangular_conjTranspose_mul_self_eq`
  (`TauCeti/Analysis/Matrix/LDL.lean`): Cholesky factorization over `RCLike` fields (1.3).
- `Matrix.IsLowerTriangular.eq_of_mul_transpose_self_eq`
  (`TauCeti/LinearAlgebra/Matrix/Triangular.lean`): uniqueness of the real Cholesky factor (1.3).
- `TauCeti.map_symmetricInv_symmetricLebesgue`
  (`TauCeti/MeasureTheory/Measure/SymmetricMatrix/Inv.lean`): the real inversion Jacobian on the
  cone (2.2).
- `TauCeti.exists_lintegral_selfAdjoint_spectral`, `Matrix.UnitaryGroup.selfAdjointConj`,
  `TauCeti.selfAdjointDiagonal`
  (`TauCeti/MeasureTheory/Measure/SelfAdjointMatrix/SpectralIntegration.lean`,
  `TauCeti/Analysis/Matrix/SelfAdjoint.lean`): spectral integration with an unspecified constant
  (2.4, 2.5).
- `TauCeti.haarProb` (`TauCeti/RepresentationTheory/Compact/Haar.lean`): Haar probability measure
  on the unitary groups (2.4, 2.5, 3.5), with their compact topology from
  `TauCeti/Topology/Algebra/UnitaryGroup.lean`.
- `TauCeti.multivariateGamma` (`TauCeti/Analysis/SpecialFunctions/MultivariateGamma/Basic.lean`):
  the real multivariate gamma function (3.1).

### From [EuclideanJordanAlgebras](../EuclideanJordanAlgebras/README.md)

- §1.2: `IsCompleteSystem` (verbatim copy).
- §2.1: `IsPrimitive`, `IsJordanFrame` (verbatim copies).
- §2.3: `rank` (verbatim copy); every Jordan frame has `rank J` elements and every element has a
  frame decomposition (1.1).
- §2.4: the determinant as the product of the eigenvalues and its polynomiality (1.1).
- §3.1: `quadratic` (verbatim copy); the fundamental formula and `P(exp x) = exp(2 L(x))` (1.1).
- §6.1: `IsJordanIdeal`, `IsSimpleJordan` (verbatim copies); the decomposition into simple ideals
  (1.1).
- §6.2: the Peirce constant and `dim J = r + d r (r − 1)/2` for simple algebras (1.1).

### From [StandardDistributions](../StandardDistributions/README.md)

- §6.1: the real symmetric carrier, `TauCeti.symmetricLebesgue` and the real congruence
  Jacobian (2.1, 2.2).
- §6.2: real Cholesky decomposition (1.3), coordinates and the Jacobian `2^p ∏ L_ii^(p − i)` with
  zero-based `i` (2.3).
- §6.3: the real multivariate gamma integral (3.1) and its scaled form at a real point (4.3).
- §6.4: the law of the real Gaussian Gram matrix, a special case of 3.5.
- §6.6: the real inversion Jacobian `|det A|^(−(p + 1))` (2.2).

### From [RandomMatrices](../RandomMatrices/README.md)

- §5.1: the complex Hermitian coordinate measure (2.1).
- §5.2: the spectral change of variables for `β = 1, 2` with its Gaussian normalization (2.4).

### From [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md)

- §10.3: Mehta's integral `(2π)^(−m/2) ∫ |V(t)|^(2c) e^(−|t|²/2) dt = ∏ₖ Γ(1 + kc)/Γ(1 + c)^m`, at
  `c = θ` (2.4).

## Beyond this roadmap

- The quaternionic model `Herm_m(ℍ)` (`d = 4`): its triangular coordinates, unitary group `Sp(m)`
  with Haar measure, spectral and polar coordinates and gamma function. EuclideanJordanAlgebras
  supplies the model and 1.1 covers its determinant law; the integration theory needs a
  quaternionic spectral theorem with `Sp(m)` conjugation that is not part of any roadmap here.
- The gamma, beta and Laplace integrals on an abstract symmetric cone, and on the exceptional cone
  of `3 × 3` octonionic Hermitian matrices (Faraut–Korányi, Chapters VI–VII), beyond the
  determinant law of 1.1.
- A general Jack parameter `α` in matrix form; in eigenvalue form it is JackIntegralTransforms.
- Integrals over the bounded symmetric domains and the Siegel and Hua integrals of the classical
  domains (Hua, *Harmonic Analysis of Functions of Several Complex Variables in the Classical
  Domains*).

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`2e824fb`, works with real symmetric matrices for these topics. It proves four of the targets
without `sorry`: the matrix determinant law `det(X Y X) = det(X)² det(Y)`
(`SFMAT/Cone/Geometry.lean`, the matrix instance of 1.1), the real triangular decomposition
(`SFMAT/Cone/Geometry.lean`, the real case of 1.3), the spectral interchange of symmetrized
products (`SFMAT/Cone/Products.lean`, 1.2) and the pointwise identity behind the logarithmic
coordinates (`SFMAT/Integration/Spectral.lean`, 2.5).

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `a598bd8b`,
proves in `DLMF/MatrixArgument/`, for real symmetric matrices and without `sorry`:

- Layer 1: `GammaBeta/CholeskyCoordinates.lean` (leading minors of `T Tᵀ`) and
  `GammaBeta/GammaIntegrals.lean` (multiplicativity of products of leading minors with natural
  exponents under lower triangular congruence).
- Layer 2: `MatrixIntegrals.lean` (inversion on the cone for measurable integrands).
- Layer 3: `GammaBeta/GammaIntegrals.lean` (scalar and vector gamma integrals with complex
  exponents), `GammaBeta/CholeskyCoordinates.lean` (the separated vector gamma integrand),
  `Basic.lean` (identification with the real-parameter gamma function) and
  `GammaBeta/BetaIntegrals.lean` (beta integrals of the first and second kinds with scalar
  exponents).
- Layer 4: `GammaBeta/GammaIntegrals.lean` (Laplace transforms of complex scalar powers and of
  products of leading minors at real `S`) and `GammaBeta/LaplaceTransform.lean` (holomorphy,
  inversion and the convolution theorem under a strict exponential envelope).

Neither project treats the complex Hermitian case.

## References

The locators refer to these editions; page numbers are printed page numbers.

- Y. Chikuse, *Statistics on Special Manifolds*, Lecture Notes in Statistics 174, Springer, 2003.
- J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford Mathematical Monographs, Oxford
  University Press, 1994.
- S. G. Gindikin, Analysis in homogeneous domains, *Russian Mathematical Surveys* 19 (1964),
  no. 4, 1–89 (English translation).
- A. K. Gupta and D. K. Nagar, *Matrix Variate Distributions*, Chapman & Hall/CRC, 1999.
- C. S. Herz, Bessel functions of matrix argument, *Annals of Mathematics* 61 (1955), 474–523.
- A. M. Mathai, S. B. Provost and H. J. Haubold, *Multivariate Statistical Analysis in the Real
  and Complex Domains*, Springer, 2022 (open access).
- R. J. Muirhead, *Aspects of Multivariate Statistical Theory*, Wiley, 1982.
- A. Terras, *Harmonic Analysis on Symmetric Spaces — Higher Rank Spaces, Positive Definite Matrix
  Space and Generalizations*, 2nd ed., Springer, 2016.
