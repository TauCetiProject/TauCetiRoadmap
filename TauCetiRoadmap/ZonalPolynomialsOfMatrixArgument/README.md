# Roadmap: Special Functions of Matrix Argument: Zonal Polynomials of Matrix Argument

**Summary.** For real symmetric and complex Hermitian `m × m` matrices, both fields at once with
`θ = 1/2` or `1` and Jack parameter `α = 1/θ`, this roadmap builds the polynomials of matrix
argument that are averages over the orthogonal or unitary group. On the positive definite cone the
spherical function `φ_s(X)`, the compact average of a generalized power with complex exponents,
satisfies the product formula `∫_K φ_s(X^(1/2) k Y kᴴ X^(1/2)) dk = φ_s(X) φ_s(Y)`, and the
spherical transform built on it is multiplicative on convolutions of radial compactly supported
functions and sends `exp(−tr X⁻¹)` to the gamma function of the cone. With natural exponents the
average is a spherical polynomial `Φ_κ`, defined on every self-adjoint matrix: the `Φ_κ` with
`|κ| = k` form a basis of the invariant homogeneous polynomials of degree `k`, each spans the
invariants of its irreducible summand, and `|Φ_κ(X)| ≤ c^|κ|` when `−cI ≤ X ≤ cI`. The
Laplace–Beltrami operator of the cone commutes with congruence, has the `Δ_κ` and the `Φ_κ` as
eigenfunctions, and acts on invariant functions at diagonal matrices as the Jack operator plus a
multiple of the Euler operator. Hence the zonal polynomial `C_κ = C_κ(I) Φ_κ` restricts on diagonal
matrices to the Jack polynomial at `α = 1/θ`, so that `Σ_(|κ|=k) C_κ(X) = (tr X)^k` for every `X`,
`C_κ ≥ 0` on positive semidefinite matrices with `C_κ(X) = 0` exactly when `rank X < ℓ(κ)`, and the
degree-two polynomials have closed forms. It proves the averaging identity
`∫_K C_κ(X^(1/2) k Y kᴴ X^(1/2)) dk = C_κ(X) C_κ(Y)/C_κ(I)` for positive semidefinite `X` and every
self-adjoint `Y`; the generalized binomial coefficients with their normalizations; the binomial
series `Σ [a]_κ C_κ(X)/|κ|! = Δ(I − X)^(−a)` on `−I < X < I` and its finite form; and the Laplace
and beta integrals of `C_κ(X^(1/2) Y X^(1/2))` with a free self-adjoint `Y`. It ends with the Jack
branching rule with the closed coefficients of Koev and Edelman and of Forrester, for every `α > 0`,
and its zonal form.

The roadmap is a synthesis of several sources: Faraut and Korányi for spherical functions, spherical
polynomials, the Laplace–Beltrami operator and the binomial series on symmetric cones, Gross and
Richards for the representation-theoretic construction and the integrals with arbitrary matrix
arguments, Muirhead and Takemura for the real zonal polynomials and their binomial coefficients, and
Koev and Edelman and Forrester for the branching rule. It consumes the integration theory of
GammaBetaAndLaplaceIntegralsOnMatrixCones, the Jack polynomials in eigenvalue variables of
[JackIntegralTransforms](../JackIntegralTransforms/README.md) and
[MacdonaldPolynomials](../MacdonaldPolynomials/README.md), and the Gelfand-pair theory of
[SpecialFunctionsGroupModels](../SpecialFunctionsGroupModels/README.md); its matrix statements lift
the eigenvalue identities of JackIntegralTransforms to matrix arguments.

## How to read the build

Layer 1 defines the spherical function of the cone and proves its product formula. Layer 2 is the
spherical transform on the cone, the matrix instance of the Gelfand-pair theory. Layer 3 defines
the spherical polynomials on all self-adjoint matrices and proves the decomposition of the
homogeneous polynomials, the mean value property, the basis theorem and the eigen-equations of
the Laplace–Beltrami operator. Layer 4 identifies the
zonal polynomials with Jack polynomials and derives the trace normalization, positivity, the rank
criterion and the degree-two formulas. Layer 5 proves the averaging identity, the generalized
binomial coefficients and series, and the Laplace and beta integrals with a free argument. Layer 6
is the branching rule.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field and carrier.** `𝕜` is `ℝ` or `ℂ` through `[RCLike 𝕜]`, `θ = d/2` is `theta 𝕜` with
  `d = finrank ℝ 𝕜`, and `α = 1/θ` is `jackParam 𝕜` (`2` for `ℝ`, `1` for `ℂ`). The carrier
  `Herm 𝕜 m`, the identity `idH`, the cone `posCone`, the interval `coneInterval`, the determinant
  `hdet`, the leading minors `leadingMinor`, the generalized power `vectorPower`, the power
  `detPow`, the pairing `pairing`, `etr X = exp(−tr X)`, the measures `coordVolume` and
  `invMeasure`, the inverse `hermInv`, the exponent `dimDivRank` and the gamma functions
  `coneGammaVec` and `coneGamma` are those of GammaBetaAndLaplaceIntegralsOnMatrixCones (its
  *Conventions*), copied verbatim into `Suggested.lean`.
- **Compact group.** `K = U(m, 𝕜)` is `Matrix.unitaryGroup (Fin m) 𝕜` (the orthogonal group for
  `𝕜 = ℝ`) with `TauCeti.haarProb`, acting by `Matrix.UnitaryGroup.selfAdjointConj`
  (`X ↦ U X Uᴴ`). `IsKInvariant f` says that `f` is invariant under this action.
- **Products.** `sqrtConj X Y` is `X^(1/2) Y X^(1/2)` with `CFC.sqrt`, through Tau Ceti's
  congruence `Matrix.selfAdjointConjugate`; it is the matrix argument written `XY` in the sources.
  It is used for positive semidefinite `X`; for other `X` it is an unspecified value of no use.
- **Partitions.** A partition with at most `m` parts is an antitone vector `κ : Fin m → ℕ`;
  `shapes m k` is the finite set of those of size `k`, `shapesUpTo m k` those of size at most `k`,
  `partLength κ` is the number `ℓ(κ)` of nonzero parts, and `|κ| = Σ κᵢ`. Boxes `(i, j)` are
  zero-based; `legLen κ i j` is the leg, the arm is `κᵢ − j − 1`, and `colLen κ j` is the column
  length `κ′_j`.
- **Generalized powers.** `minorPower κ X` is `Δ_κ(X) = ∏ⱼ Δⱼ(X)^(κⱼ − κⱼ₊₁)` with natural
  exponents (`nextPart κ j` is `κⱼ₊₁`, with `κ_(m+1) = 0`), a polynomial defined for every
  self-adjoint `X`; on the cone it is `vectorPower` at `s = κ` (1.1).
- **Spherical functions and polynomials.** `sphericalMean s X` is
  `φ_s(X) = ∫_K Δ_s(k X kᴴ) dk` with the generalized power of complex exponent `s`; it is used on
  the cone. `sphericalPoly κ X` is `Φ_κ(X) = ∫_K Δ_κ(k X kᴴ) dk` on every self-adjoint `X`.
  Faraut and Korányi write `φ_λ` with the shifted parameter `λ = s − ρ`, `ρⱼ = θ(j − (m + 1)/2)`;
  here the parameter is `s` itself.
- **Polynomial spaces.** `homogPoly 𝕜 m k` is the real space of homogeneous polynomial functions
  of degree `k` on `Herm 𝕜 m`, written basis-free as restrictions to the diagonal of real
  multilinear forms in `k` arguments. `sphericalSpace 𝕜 κ` is the span `P_κ` of the translates
  `X ↦ Δ_κ(g X gᴴ)`, `g` invertible.
- **Hooks and constants.** `hookProd α κ` and `hookProd' α κ` are the hook products
  `c_κ(α) = ∏ (α a + l + 1)` and `c′_κ(α) = ∏ (α(a + 1) + l)` of JackIntegralTransforms §1.1a
  (Koev and Edelman's products of lower and upper hooks, in that order).
  `zonalAtOne α κ` is `α^k k! ∏_(i,j) (m + α j − i) / (c_κ c′_κ)`, the value `C_κ(I_m)`.
  `shiftedFactorial θ a κ` is the generalized shifted factorial
  `[a]_κ = ∏ᵢ ∏_(j<κᵢ) (a − θ i + j)` (zero-based `i`), JackIntegralTransforms' `[a]_κ^k` at
  `k = θ`.
- **Zonal polynomials.** `zonal 𝕜 κ X` is `C_κ(X) = zonalAtOne (jackParam 𝕜) κ · Φ_κ(X)`. It is
  the normalization of JackIntegralTransforms §1.2 (`C_λ = u_λ P_λ`, trace sum `p₁^k`); for
  `𝕜 = ℝ` it is James's and Muirhead's `C_κ`, and for `𝕜 = ℂ` it is the normalized Schur
  polynomial `k! s_κ / H_κ` with `H_κ` the hook-length product.
- **Jack polynomials.** Jack polynomials have no Lean carrier in Mathlib or Tau Ceti.
  `IsJackPoly α κ p` characterizes the monic Jack polynomial `P_κ^(α)` in `m` variables: `p` is
  symmetric, homogeneous of degree `|κ|`, has coefficient `1` at `x^κ`, every exponent in its
  support is dominated by `κ` (sums of the `j` largest entries, `topSum`), and `JackEigenEq`
  holds: `D_α p = e_κ p` for `D_α = Σᵢ xᵢ² ∂ᵢ² + 2θ Σ_(i≠j) xᵢ² ∂ᵢ/(xᵢ − xⱼ)`, `θ = 1/α`, with
  eigenvalue `jackEigenvalue θ κ = Σᵢ κᵢ (κᵢ − 1 + 2θ(m − 1 − i))` (zero-based `i`); the quotient
  is taken in the fraction field. For `α > 0` it has exactly one solution, which is the
  restriction to `m` variables of the polynomial `P_κ^(α)` of MacdonaldPolynomials §3.1 (4.1).
- **Laplace–Beltrami operator.** `hermSym M` is `M + Mᴴ`. `lbOp f X` is the Laplace–Beltrami
  operator of the cone, `L f(X) = Σₐ D²f(X)(Vₐ, Vₐ) + h Df(X)(X)` with `Vₐ = X^(1/2) Eₐ X^(1/2)` and
  `h = 1 + θ(m − 1)` (`dimDivRank`), where `Eₐ` runs over an orthonormal basis of `Herm 𝕜 m` for
  `Re tr(A B)`. In `Suggested.lean` the basis sum is written as the sum over all `i`, `j` and
  `u ∈ {1, i}` of the second derivatives along `hermSym ((u/2) eᵢⱼ)`; the terms with `u = i` vanish
  over `ℝ`, and the sum is the basis sum. It is Faraut and Korányi's
  `L = (P(x) ∂/∂x | ∂/∂x) + (n/r)(x | ∂/∂x)` (Proposition VI.4.1, p. 116) and Muirhead's `Δ*_X` over
  `ℝ`. It is used at `X` in the cone. `lbEigenvalue θ κ` is `Σᵢ κᵢ (κᵢ + θ(m − 1 − 2i))` (zero-based
  `i`).
- **Branching.** `interlacing κ` is the set of `μ` with `κᵢ₊₁ ≤ μᵢ ≤ κᵢ`, so that `κ/μ` is a
  horizontal strip. `branchCoeff α κ μ` is the coefficient `β_κμ` of Koev and Edelman, (3.9): the
  product over the boxes of `κ` of `B^κ(i, j)` divided by the product over the boxes of `μ` of
  `B^μ(i, j)`, where `B^ν(i, j)` (`stripHook`) is the upper hook `l + α(a + 1)` in the columns
  with `κ′_j = μ′_j` and the lower hook `l + 1 + α a` in the others. `zonalBranchCoeff α κ μ` is
  `(α^|κ| |κ|!/(c_κ c′_κ)) β_κμ (c_μ c′_μ)/(α^|μ| |μ|!)`, the coefficient in the `C`
  normalization. `verticalStrips μ r` is the set of `λ` with `μᵢ ≤ λᵢ ≤ μᵢ + 1` and
  `|λ| = |μ| + r`, so that `λ/μ` is a vertical `r`-strip, and `pieriCoeff α λ μ` is Forrester's
  `ψ′_λ/μ`, the product over the boxes `s = (i, j)` of `λ` with `λᵢ = μᵢ` and `μ′ⱼ < λ′ⱼ` of
  `(c_λ(s)/c′_λ(s))/(c_μ(s)/c′_μ(s))`, with the lower hook `c(s) = l + 1 + α a` and the upper hook
  `c′(s) = l + α(a + 1)` of `stripHook`.
- **Cone transform.** `RadialCompact f` says that `f` is continuous, `K`-invariant and has compact
  support inside the open cone. `radialConvolution f g X` is
  `∫ f(Y) g(Y^(−1/2) X Y^(−1/2)) d_*Y` and `sphericalTransform f s` is `∫ f(X) φ_s(X⁻¹) d_*X`,
  both against `invMeasure`.
- **Junk values.** Bochner integrals over the cone are evaluated only for integrands that are
  absolutely integrable under the stated hypotheses, and the Laplace and beta integrals state
  integrability as a conjunct. The compact averages are integrals of continuous functions over a
  compact group with a probability measure.
- **Checks.** Exact values are computed symbolically from the definitions, with the Jack
  polynomials obtained by solving the conditions of `IsJackPoly`; approximate values come from
  quadrature or from Monte Carlo sampling of Haar, Wishart or matrix beta laws, as each Check
  says.
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here; it is not an exhaustive acceptance test, and the corollaries
  stated in prose are targets of the same standing.

## Layer 1: spherical functions on the cone

### 1.1 Generalized powers with natural exponents

- **Natural exponents** (`vectorPower_natCast_eq_minorPower`): for an antitone `κ` and `X` in the
  cone, `vectorPower` at `s = κ` is `minorPower κ X`.

*Proof route.* The leading minors of a positive definite matrix are positive (Mathlib
`Matrix.PosDef.det_pos` on the leading block), so the real logarithms in `vectorPower` are
defined; regroup `Σⱼ κⱼ (log Δⱼ − log Δⱼ₋₁)` as `Σⱼ (κⱼ − κⱼ₊₁) log Δⱼ` and take the
exponential. With 1.2 this gives `Φ_κ = φ_κ` on the cone, stated in prose.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones, *Conventions* (`vectorPower`); Mathlib
`Matrix.PosDef.det_pos`, `Real.exp_log`.

**Checks.**
- `m = 1`: `minorPower κ (x) = x^(κ₁)` and `vectorPower` is `exp(κ₁ log x)`.
- `X = [[4, 2], [2, 3]]`, `κ = (2, 1)`: `Δ₁^(1) Δ₂^(1) = 4 · 8 = 32`.
- `minorPower` is defined off the cone: at `diag(1, −2)`, `κ = (1, 1)` it is `Δ₂ = −2`, a value
  `vectorPower` (through the real logarithm) does not give.
- Negative control: the exponents `κⱼ` in place of `κⱼ − κⱼ₊₁` give `4² · 8 = 128 ≠ 32` at
  `X = [[4, 2], [2, 3]]`, `κ = (2, 1)`.

### 1.2 The product formula

- **Product formula** (`sphericalMean_product`): for `X`, `Y` in the cone and every complex `s`,
  `∫_K φ_s(X^(1/2) k Y kᴴ X^(1/2)) dk = φ_s(X) φ_s(Y)` (Faraut–Korányi, Proposition XIV.3.2,
  p. 306, with the proof through generalized powers on p. 307).

The values `φ_s(I) = 1`, the invariance `φ_s(k X kᴴ) = φ_s(X)`, and
`φ_(s+a)(X) = Δ(X)^a φ_s(X)` for a constant shift `a` follow from the definition and are stated in
prose.

*Proof route.* Faraut and Korányi's second proof. Write `X^(1/2) = T k₀` with `T` lower
triangular with positive diagonal and `k₀` unitary (the triangular decomposition of `X`, and
`k₀ = T⁻¹ X^(1/2)` is unitary). For `F(g) = ∫_K Δ_s(g k Y kᴴ gᴴ) dk`, triangular multiplicativity
gives `F(T) = Δ_s(T Tᴴ) φ_s(Y)`, and right invariance of Haar measure gives
`F(T k₀) = F(T)`. Averaging over a left factor in `K` and using invariance of Haar measure turns
the left side of the formula into `∫_K F(k₁ X^(1/2)) dk₁ = φ_s(X) φ_s(Y)`. The inner integrals
are integrals of continuous functions over a compact group.

*Needs:* 1.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 (triangular decomposition and
triangular multiplicativity of generalized powers); Tau Ceti `TauCeti.haarProb`,
`Matrix.UnitaryGroup.selfAdjointConj`; Mathlib `MeasureTheory.integral_prod`,
`MeasureTheory.integral_mul_left_eq_self`.

**Checks.**
- `m = 1`: `φ_s(x) = x^s` and the formula is `(x y)^s = x^s y^s`.
- `m = 2`, `𝕜 = ℂ`, `X = diag(λ₁, λ₂)`, `c = s₁ − s₂`:
  `φ_s(X) = Δ(X)^(s₂) (λ₁^(c+1) − λ₂^(c+1))/((c + 1)(λ₁ − λ₂))`, because `|u₁|²` is uniform on
  `[0, 1]` for the first row of a Haar unitary.
- `m = 2`, both fields, `s = (0.7 + 0.4i, −0.3 + 0.2i)` and random positive definite `X`, `Y`:
  Haar Monte Carlo of the left side (4000 samples) agrees with `φ_s(X) φ_s(Y)` within one
  standard error.
- `s = (1, 0, …, 0)`: `φ_s(X) = tr X / m`, and the formula is
  `∫_K tr(X k Y kᴴ) dk / m = (tr X / m)(tr Y / m)`.
- Negative control: without the average over `k` the formula fails: at `m = 2`, `s = (1, 0)`,
  `X = diag(1, 3)`, `Y = diag(3, 1)`, `φ_s(X^(1/2) Y X^(1/2)) = tr(X Y)/2 = 3`, while
  `φ_s(X) φ_s(Y) = 4`.

## Layer 2: the spherical transform on the cone

The cone is `GL(m, 𝕜)/U(m, 𝕜)` through `g ↦ g gᴴ`, and functions on the cone are right
`K`-invariant functions on `GL(m, 𝕜)`. The cone versions of the Gelfand-pair statements of
SpecialFunctionsGroupModels §5 are stated directly on the cone with `invMeasure`, which is the
image of a Haar measure of `GL(m, 𝕜)` up to a constant factor; no constant enters the statements.

### 2.1 Commutativity

- **Commutativity of radial convolution** (`radialConvolution_comm`): for `RadialCompact` `f`,
  `g`, `radialConvolution f g = radialConvolution g f`.

*Proof route.* SpecialFunctionsGroupModels §5.1 (the criterion for symmetric pairs) applied to
`G = GL(m, 𝕜)`, `K = U(m, 𝕜)`, the involution `g ↦ (gᴴ)⁻¹` fixing `K`, and the polar
decomposition `g = k p` with `p` positive definite. A `RadialCompact` function lifts to a
continuous compactly supported bi-`K`-invariant function `g ↦ f(g gᴴ)` on `G`, and the
convolution on `G` pushes forward to `radialConvolution` (Faraut–Korányi, §XIV.4, p. 308, for the
convolution on the cone). The pushforward uses the invariance of `invMeasure` under congruence.
Mathlib gives `GL(m, 𝕜)` its topological group structure, and its instance for the units of a
locally compact `T₁` monoid with continuous multiplication gives local compactness from Tau Ceti's
instance for the local compactness of matrices over a locally compact field
(`TauCeti/Topology/Instances/Matrix.lean`). The route equips
`GL(m, 𝕜)` with the Borel σ-algebra of this topology, and proves that it is unimodular, as
SpecialFunctionsGroupModels §5.1 requires: left and right multiplication by `g` on the `m × m`
matrices over `𝕜` both have Jacobian `|det g|^(d m)`, so `|det g|^(−d m)` times Lebesgue measure
on the open set of invertible matrices is a left and right Haar measure.

*Needs:* SpecialFunctionsGroupModels §5.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2
(invariance of `invMeasure` under congruence and inversion); Mathlib `Matrix.GeneralLinearGroup`,
`MeasureTheory.Measure.haar`, `CFC.sqrt`; Tau Ceti `TauCeti/Topology/Instances/Matrix.lean` (local
compactness of matrices).

**Checks.**
- `m = 1`: `radialConvolution` is the Mellin convolution `∫ f(y) g(x/y) dy/y`, commutative by
  `y ↦ x/y`.
- `m = 1`, `f = 1_[1,2]`, `g = 1_[1,3]` (before smoothing), `x = 5/2`: `(f * g)(x)` integrates
  `dy/y` over `y ∈ [1, 2]` and `(g * f)(x)` over `y ∈ [5/4, 5/2]`; both are `log 2`.
- Negative control: with `dy` in place of the invariant `dy/y` the same example gives `1` and
  `5/4`; the invariant measure is needed.

### 2.2 Spherical functions and the transform of a convolution

- **Eigenfunctions of convolution** (`radialConvolution_sphericalMean`): for `RadialCompact` `f`,
  every `s` and `X` in the cone, `radialConvolution φ_s f X = f̂(s) φ_s(X)`
  (Faraut–Korányi, Proposition XIV.4.1 (i), p. 308).
- **Multiplicativity** (`sphericalTransform_radialConvolution`): for `RadialCompact` `f`, `g` and
  every `s`, `(f * g)^(s) = f̂(s) ĝ(s)` (Faraut–Korányi, Proposition XIV.4.1 (ii), p. 308).

*Proof route.* For the first statement substitute `Y ↦ X^(1/2) Y⁻¹ X^(1/2)`-type congruences
(invariance of `invMeasure`), insert the average over `K` allowed by the invariance of `f`, and
apply the product formula 1.2 with the arguments `X⁻¹`; this is Faraut and Korányi's proof. The
second follows from the first by Fubini, since all integrands are continuous with compact support
in the variable of `f` or `g`. The second is the cone instance of the multiplicativity of the
spherical transform in SpecialFunctionsGroupModels §5.2; the route above does not use it.

*Needs:* 1.2, 2.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2;
Mathlib `MeasureTheory.integral_prod`.

**Checks.**
- `m = 1`: `sphericalTransform f s = ∫ f(x) x^(−s) dx/x` is the Mellin transform at `−s`, and
  both statements are the Mellin convolution theorem.
- `m = 1`, `f = g = 1_[1,2]` smoothed: `(f * g)^(0) = (log 2)²` in the limit, the square of
  `f̂(0) = log 2`.
- Negative control: with `φ_s(X)` in place of `φ_s(X⁻¹)` in the transform, the first statement
  fails at `m = 1` (`∫ y^s f(x/y) dy/y = x^s ∫ u^(−s) f(u) du/u`, not `x^s ∫ u^s f(u) du/u`).

### 2.3 The gamma function as a transform

- **Transform of `exp(−tr X⁻¹)`** (`sphericalTransform_etr_hermInv`): for `Re sⱼ > θ (j − 1)`
  (one-based `j`), the transform of `X ↦ exp(−tr X⁻¹)` is `coneGammaVec 𝕜 m s`
  (Faraut–Korányi, §XIV.4, Example (a), p. 309).

*Proof route.* Substitute `X ↦ X⁻¹` (invariance of `invMeasure`), write `φ_s` as the average over
`K` and exchange the integrals; invariance of `invMeasure` and of `etr` under unitary conjugation
leaves the gamma integral of the cone with vector exponent, which is
GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1. Faraut and Korányi's convergence region
`λⱼ > θ(m − 1)/2` for `λ = s − ρ` is the region here. Faraut and Korányi integrate against the
trace-form volume, and their `Γ_Ω(s)` is `2^((n − m)/2)` times `coneGammaVec 𝕜 m s`
(GammaBetaAndLaplaceIntegralsOnMatrixCones, *Conventions*); the statement here is against
`invMeasure`, built on `coordVolume`.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 (the gamma integral with vector
exponents and its convergence region); Mathlib `MeasureTheory.integral_prod`.

**Checks.**
- `m = 1`: `∫_0^∞ e^(−1/x) x^(−s) dx/x = Γ(s)`; at `s = 1.5` and `s = 2.25 + 0.5i` quadrature
  agrees with `Γ(s)` to `10⁻⁸`.
- `m = 2`, `𝕜 = ℝ`: the region is `Re s₁ > 0`, `Re s₂ > 1/2`; over `ℂ` it is `Re s₂ > 1`.
- Negative control: at `m = 1`, `s = 0` the integral `∫ e^(−1/x) dx/x` diverges at infinity, and
  `Γ(0)` is a pole; the hypothesis is sharp.

## Layer 3: spherical polynomials

### 3.1 The spaces `P_κ`

- **Spherical polynomials** (`sphericalPoly_mem_homogPoly`): for an antitone `κ`, `Φ_κ` is a
  homogeneous polynomial of degree `|κ|`, is `K`-invariant and has `Φ_κ(I) = 1`
  (Faraut–Korányi, Proposition XI.3.1, p. 228).
- **Decomposition** (`iSupIndep_sphericalSpace`): the spaces `P_κ`, `|κ| = k`, are independent
  and their sum is `homogPoly 𝕜 m k` (Faraut–Korányi, Theorem XI.2.4, pp. 226–227;
  Gross–Richards, Theorem 4.6, p. 795).
- **Mean value** (`integral_sphericalSpace`): for `p ∈ P_κ`,
  `∫_K p(k X kᴴ) dk = p(I) Φ_κ(X)` for every self-adjoint `X` (Faraut–Korányi, Proposition XI.3.1,
  p. 228).
- **Irreducibility** (`sphericalSpace_irreducible`): for an antitone `κ`, every subspace of `P_κ`
  that is stable under the congruence action `p ↦ p(g · gᴴ)` of `GL(m, 𝕜)` is `0` or `P_κ`
  (Faraut–Korányi, Theorem XI.2.4, pp. 226–227).
- **Inequivalence** (`sphericalSpace_inequivalent`): for antitone `κ ≠ μ`, every linear map that
  sends `P_κ` into `P_μ` and commutes with the congruence action vanishes on `P_κ`
  (Faraut–Korányi, Theorem XI.2.4, pp. 226–227).

The `K`-invariants of `P_κ` are the line of `Φ_κ`: this is the case `p` invariant of the mean
value statement (Gross–Richards, Theorem 4.8, p. 796, for the uniqueness of the invariant line).

*Proof route.* `Δ_κ` is a product of leading minors, each a homogeneous polynomial in the matrix
entries, so `Δ_κ ∘ (g · gᴴ)` is homogeneous of degree `|κ|`; averaging a continuous family of
such polynomials stays in the finite-dimensional space. For the decomposition, Faraut and
Korányi: every invariant subspace contains a conical polynomial (Proposition XI.2.2, p. 225),
which is a multiple of some `Δ_μ` (Proposition XI.2.1, p. 224); the gamma identity of
Lemma XI.2.3, p. 226, forces `μ = κ` inside `P_κ`, so `P_κ` is irreducible; and the Fischer inner
product makes the sum orthogonal and exhaustive (proof of Theorem XI.2.4, p. 227). The real span
is irreducible because its complexification is. For inequivalence, an equivariant map sends the
conical polynomial `Δ_κ` of `P_κ` to a polynomial of `P_μ` on which lower triangular `t` acts by
the same character `Δ_κ(t tᴴ)`; the conical polynomials of `P_μ` are the multiples of `Δ_μ`, whose
character differs, so `Δ_κ` goes to `0`, and `Δ_κ` generates `P_κ`.

The mean value is proved directly, without the decomposition. By linearity it suffices to take a
generator `p(X) = Δ_κ(g X gᴴ)`. Write `g = t k₀` with `t` lower triangular with positive diagonal
and `k₀` unitary (the triangular decomposition `g gᴴ = t tᴴ`, with `k₀ = t⁻¹ g`). Invariance of
Haar measure removes `k₀`, and the identity `Δ_κ(t Y tᴴ) = Δ_κ(t tᴴ) Δ_κ(Y)`, which holds for
every self-adjoint `Y` because each leading block of `t Y tᴴ` is `t_j Y_j t_jᴴ`, gives
`∫_K Δ_κ(t k X kᴴ tᴴ) dk = Δ_κ(t tᴴ) Φ_κ(X) = p(I) Φ_κ(X)`.

*Needs:* 1.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 (triangular decomposition and
triangular multiplicativity of generalized powers), §3.1 (the gamma integral with vector
exponents, for Lemma XI.2.3); Tau Ceti `Matrix.selfAdjointConjugate`, `TauCeti.haarProb`; Mathlib
`MultilinearMap`, `iSupIndep`, `MeasureTheory.integral_smul`.

**Checks.**
- `m = 1`: `Φ_(k)(x) = x^k`.
- `m = 2`, `𝕜 = ℝ`: `homogPoly` in degree `2` has dimension `6`.
- `m = 2`, `𝕜 = ℝ`: `P_(2)`, the span of `(vᵀ X v)²`, has dimension `5` (squares of linear forms
  on a conic in the three-dimensional dual), so `P_(1,1)` is the line of `det`.
- `m = 2`, `𝕜 = ℂ`: degree `2` has dimension `10 = 9 + 1`, with `P_(1,1)` the line of `det`.
- `Φ_(1)(X) = tr X / m`, both fields.
- `Φ_(1,1)(X) = det X` at `m = 2`, both fields.
- Negative control: `Δ_(2)(X) = x₁₁²` itself is not `K`-invariant; the average is needed.
- Negative control for irreducibility: `homogPoly 𝕜 2 2` is not irreducible, since the line of
  `det` is stable under congruence (`det(g X gᴴ) = |det g|² det X`).
- Inequivalence across degrees: `g = c I` acts on `P_κ` by `c^(2|κ|)`, so an equivariant map
  from `P_(1)` to `P_(1,1)` vanishes.
- Negative control: without antitonicity inequivalence fails: `minorPower (0, 1) = Δ₂` (the
  exponent `0 − 1` is `0` in `ℕ`), so `P_(0,1) = P_(1,1)`, and the identity map is equivariant.

### 3.2 The basis of invariants

- **Basis** (`sphericalPoly_basis`): the `Φ_κ`, `κ ∈ shapes m k`, are linearly independent and
  span the `K`-invariant homogeneous polynomials of degree `k` (Faraut–Korányi, §XI.5, p. 234;
  Gross–Richards, 4.9, p. 796).

*Proof route.* By 3.1, each invariant `f` of degree `k` decomposes into components in the `P_κ`;
the components are invariant (the decomposition is `K`-stable), hence multiples of `Φ_κ`.
Independence follows from the independence of the `P_κ`.

*Needs:* 3.1.

**Checks.**
- `m = 2`, `k = 2`: the invariants are spanned by `(tr X)²` and `tr X²`, two of them, and
  `shapes 2 2 = {(2, 0), (1, 1)}`.
- `m = 1`: one invariant `x^k` and one partition `(k)`.
- `m = 3`, `k = 3`: `shapes 3 3` has three elements, matching the three power-sum products
  `p₁³`, `p₁ p₂`, `p₃`.
- Negative control: the vector `(0, 2)` is not antitone and is not in `shapes 2 2`; partitions
  with more than `m` parts do not occur.

### 3.3 The bound on the spectral ball

- **Bound** (`abs_sphericalPoly_le`): if `c I − X` and `c I + X` are positive semidefinite, then
  `|Φ_κ(X)| ≤ c^|κ|` (Faraut–Korányi, Theorem XII.1.1 (i), p. 240).

*Proof route.* The leading `j × j` block of `k X kᴴ` has operator norm at most `c`, so its
determinant has absolute value at most `c^j`; hence `|Δ_κ(k X kᴴ)| ≤ c^|κ|` for every `k`, and the
average keeps the bound. Mathlib's eigenvalue bounds for Hermitian matrices give the block bound.

*Needs:* Mathlib `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues`.

**Checks.**
- `m = 1`: `|x^k| ≤ c^k` for `|x| ≤ c`.
- `X = c I` gives equality, `Φ_κ(cI) = c^|κ|`, so the supremum of `|Φ_κ|` over the ball
  `−cI ≤ X ≤ cI` is exactly `c^|κ|`.
- `X = diag(1, −1/2, 1/4)`, `c = 1`, `κ = (3)`: `Φ_(3)(X) = 41/320` over `ℝ` and `11/128` over
  `ℂ`, both below `1`.
- 300 random spectra at `m = 3`, `k = 3, 4`, both fields: the largest ratio
  `|Φ_κ(X)|/ρ(X)^k` is `0.951`.
- Negative control: the bound fails with `C_κ` in place of `Φ_κ`: `C_(2)(I) = 8/3 > 1` at
  `m = 2`, `𝕜 = ℝ`.

### 3.4 The Laplace–Beltrami operator

- **Congruence** (`lbOp_comp_congr`): for `f` of class `C²` on `Herm 𝕜 m`, invertible `g` and
  `X` in the cone, `L(f ∘ (g · gᴴ))(X) = (L f)(g X gᴴ)` (Faraut–Korányi, §VI.4, p. 116;
  Muirhead, (25), p. 240, with the proof on pp. 240–241, for `𝕜 = ℝ`).
- **Generalized powers** (`lbOp_minorPower`): for an antitone `κ` and `X` in the cone,
  `L Δ_κ(X) = lbEigenvalue θ κ · Δ_κ(X)` (Faraut–Korányi, Exercise VII.2, p. 141, where the
  eigenvalue is `(s | s − 2ρ)` with `ρⱼ = (d/4)(2j − m − 1)` at `s = κ`).
- **Spherical polynomials** (`lbOp_sphericalPoly`): for an antitone `κ` and `X` in the cone,
  `L Φ_κ(X) = lbEigenvalue θ κ · Φ_κ(X)` (Muirhead, (35), p. 243, for `C_κ` and `𝕜 = ℝ`).
- **Radial part** (`lbOp_selfAdjointDiagonal`): if `f` is `C²` and `K`-invariant and
  `f(diag(x)) = p(x)` for a real polynomial `p`, then at `x` with distinct positive entries
  `L f(diag(x)) = Σᵢ xᵢ² ∂ᵢ²p + 2θ Σ_(i≠j) xᵢ² ∂ᵢp/(xᵢ − xⱼ) + (1 − θ(m − 1)) Σᵢ xᵢ ∂ᵢp`, that is
  `D_α p + (1 − θ(m − 1)) E p` with the operator `D_α` of `JackEigenEq` and the Euler operator `E`
  (Faraut–Korányi, Proposition VI.4.2 (ii), pp. 117–118, with `d = 2θ` and `n/r = 1 + θ(m − 1)`;
  Muirhead, (32), p. 242, for `𝕜 = ℝ`).

Muirhead defines the real zonal polynomials by the eigen-equation of the radial part and deduces
(35) from (32); here the eigen-equation of `Φ_κ` is proved from its definition as an average, and
4.1 deduces the eigen-equation of the radial part from it.

*Proof route.* Congruence: write `h = X^(1/2)` and `h' = (g X gᴴ)^(1/2)`; then `h' = g h k` with
`k = (g h)⁻¹ h'` unitary, because `(g h)(g h)ᴴ = h'²`. The second-order term of `L f(g X gᴴ)` is the
trace, for the inner product `Re tr(A B)`, of the quadratic form `E ↦ D²f(g X gᴴ)(h' E h'ᴴ)^(⊗2)`;
since `E ↦ k E kᴴ` is orthogonal, it is the trace of `E ↦ D²f(g X gᴴ)(g h E hᴴ gᴴ)^(⊗2)`, which is
the second-order term of `L(f ∘ (g · gᴴ))(X)` by the chain rule. The first-order term `Df(Y)(Y)` is
equivariant for every linear map. In the coordinates of `Suggested.lean`, the family
`hermSym ((u/2) eᵢⱼ)` gives every element `Eₐ` of an orthonormal basis once for `i = j`, `u = 1`,
and twice for `i ≠ j`, from `(i, j)` and `(j, i)`, each time as `Eₐ/√2`, so with weight `1/2` in
the second derivative; the two weights add to `1`, which is the same sum.

Generalized powers: for lower triangular `t` with positive diagonal,
`Δ_κ(t Y tᴴ) = Δ_κ(t tᴴ) Δ_κ(Y)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3, through 1.1),
so with `X = t tᴴ` and the congruence statement, `L Δ_κ(X) = Δ_κ(X) · L Δ_κ(I)`. At `I`,
`Δⱼ(I + s eᵢᵢ) = 1 + s [i ≤ j]` and `Δⱼ(I + s E) = 1 − s²/2` for a unit off-diagonal direction
`E` inside the leading `j × j` block (and `1` outside it), which gives
`L Δ_κ(I) = Σᵢ κᵢ (κᵢ + θ(m − 1 − 2i))`. Spherical polynomials: `Φ_κ` is the average of
`Δ_κ(k X kᴴ)`, the congruence statement with `g = k` moves `L` inside, and differentiation under
the integral is allowed because the integrand is a polynomial in `X` with coefficients continuous
in `k`. Radial part: Faraut and Korányi's proof. For `E = (eᵢⱼ + eⱼᵢ)/√2` (and its imaginary
companion for `𝕜 = ℂ`), the invariance of `f` under the one-parameter unitary group generated by
`eᵢⱼ − eⱼᵢ` gives `D²f(D)(E, E) = (∂ᵢp − ∂ⱼp)/(xᵢ − xⱼ)` at `D = diag(x)` (their Lemma VI.4.3),
and `D^(1/2) E D^(1/2) = (xᵢ xⱼ)^(1/2) E`; the diagonal directions give `xᵢ² ∂ᵢ²p`. Summing,
`Σ_(i<j) 2θ xᵢ xⱼ (∂ᵢp − ∂ⱼp)/(xᵢ − xⱼ) = 2θ Σ_(i≠j) xᵢ² ∂ᵢp/(xᵢ − xⱼ) − 2θ(m − 1) E p`, and the
first-order term contributes `(1 + θ(m − 1)) E p`.

*Needs:* 1.1, 3.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 (triangular decomposition and
triangular multiplicativity of generalized powers); Tau Ceti `Matrix.selfAdjointConjugate`,
`TauCeti.selfAdjointDiagonal`; Mathlib `iteratedDeriv`, `ContDiff`, `CFC.sqrt`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- The family of `Suggested.lean` satisfies `Σₐ Eₐ² = (1 + θ(m − 1)) I` for `m = 2, 3`, both
  fields, as an orthonormal basis must.
- `m = 2`, `𝕜 = ℝ`: `lbEigenvalue` is `5` at `κ = (2)` and `2` at `κ = (1, 1)`, Muirhead's
  `ρ_κ + k(m + 1)/2` with `ρ_κ = Σ κᵢ(κᵢ − i)` (one-based `i`).
- `lbEigenvalue θ κ` equals Faraut and Korányi's `(s | s − 2ρ)` at `s = κ` for `κ = (2, 1, 0)` and
  `(3, 2, 1)`, both fields.
- `hermSym ((1/2) eᵢᵢ) = eᵢᵢ`, `hermSym ((i/2) eᵢᵢ) = 0`, and for `i ≠ j`
  `hermSym ((1/2) eᵢⱼ) = (eᵢⱼ + eⱼᵢ)/2`.
- Negative control: without the factor `1/2` in the family, `Σₐ Eₐ²` would be
  `4(1 + θ(m − 1)) I`, and `L` would be four times the Laplace–Beltrami operator in its
  second-order part.
- `L Δ_κ(X)/Δ_κ(X) = lbEigenvalue θ κ` to `10⁻¹³` at random positive definite `X`, for eight
  partitions with `m = 2, 3`, both fields.
- The congruence statement holds to `10⁻¹³` for a non-invariant cubic `f` at random `X` and
  random invertible `g`, `m = 2, 3`, both fields.
- The radial formula agrees with `L C_κ(diag(x))` to `10⁻¹⁴` for seven partitions, both fields,
  and `L C_κ(X) = lbEigenvalue θ κ · C_κ(X)` at random non-diagonal `X`.
- Negative control: without the factors `X^(1/2)` (the flat Laplacian plus the same Euler term),
  the congruence statement fails for `f(X) = x₁₁²`, `m = 2`, `𝕜 = ℝ`: `1.32` against `3.25`.
- Negative control: with the Euler coefficient `1` in place of `1 + θ(m − 1) = 3/2`,
  `L Δ_(2)/Δ_(2) = 4` instead of `5` (`m = 2`, `𝕜 = ℝ`).
- Negative control: with `θ` in place of `2θ = d` in the radial cross term, at `𝕜 = ℂ`,
  `κ = (1, 1)`, `x = (0.7, 1.9)`, the formula gives `1.33` against `L C_(1,1) = 2.66`.

## Layer 4: zonal polynomials

### 4.1 Identification with Jack polynomials

- **Jack polynomials by the eigen-equation** (`existsUnique_isJackPoly`): for `α > 0` and an
  antitone `κ`, exactly one polynomial satisfies `IsJackPoly α κ` (Muirhead, Definition 7.2.1,
  pp. 227–228, and Theorem 7.2.2, p. 229, for `α = 2`; Takemura, §4.5.4, equation (24), p. 71).
- **Identification with the Jack basis** (prose target): for `α > 0` and an antitone `κ`, the
  solution of `IsJackPoly α κ` is the restriction to `m` variables of the polynomial `P_κ^(α)` of
  MacdonaldPolynomials §3.1, and `(α^k k!/c′_κ(α)) P_κ^(α)` is the `C_λ` of
  JackIntegralTransforms §1.2 at `k_JIT = 1/α`, whose `u_λ = k!/∏ (a + 1 + l/α)` equals
  `α^k k!/c′_κ(α)`.
- **Diagonal values** (`zonal_selfAdjointDiagonal`): if `IsJackPoly (jackParam 𝕜) κ p`, then
  `C_κ(diag(x)) = (α^k k!/c′_κ(α)) p(x)` for every real `x`, with `α = 1/θ` and `k = |κ|`.

With the identification, `C_κ` on diagonal matrices is the `C_λ` of JackIntegralTransforms §1.2
at Jack parameter `α = 1/θ` and the `(α^k k!/c′_κ) P_κ^(α)` of MacdonaldPolynomials §3.1. For
`𝕜 = ℂ` this is the normalized Schur polynomial, by MacdonaldPolynomials §3.2 at `α = 1`; for
`𝕜 = ℝ` it is `C_κ = 2^k k! Z_κ/(c_κ(2) c′_κ(2))` with the zonal polynomial `Z_λ = J_λ^(2)` of
FiniteGelfandPairsAndZonalPolynomials §3.2; both remarks are stated in prose.

*Proof route.* Uniqueness and existence: `D_α` preserves the symmetric homogeneous polynomials of
degree `k`, is triangular on the monomial symmetric polynomials `m_μ` for the dominance order with
diagonal entries `e_μ`, and `e_κ > e_μ` when `μ` is strictly dominated by `κ` and `α > 0`; solve
the triangular system.

Identification: in the power sums `p_r`, the operator `D_α − 2θ(m − 1) E` is `2θ` times
`(α/2) A + (1/2) B + ((α − 1)/2) Q`, with the join operator `A = Σ_(r,s) r s p_(r+s) ∂_r ∂_s`, the
cut operator `B = Σ_(r,s) (r + s) p_r p_s ∂_(r+s)` and `Q = Σ_r r(r − 1) p_r ∂_r`, where
`∂_r = ∂/∂p_r`; it does not depend on `m` and commutes with `x_(m+1) = 0`. For the α-Hall form
`⟨p_λ, p_μ⟩ = δ_λμ z_λ α^ℓ(λ)` of MacdonaldPolynomials §3.1 the adjoint of multiplication by `p_r`
is `r α ∂_r`, so `(α/2) A` and `(1/2) B` are adjoint to each other and `Q` is diagonal: the operator
is self-adjoint. The power-sum form is a direct computation by the chain rule: the quotients enter
only through `Σ_(i≠j) (xᵢ^(r+1) − xⱼ^(r+1))/(xᵢ − xⱼ)`, which are polynomials in the power sums.
MacdonaldPolynomials §3.1 makes `P_λ^(α)` monic, dominance-triangular and orthogonal for this
positive definite form. Self-adjointness and triangularity give `⟨S P_κ, P_μ⟩ = ⟨P_κ, S P_μ⟩ = 0`
for the stable operator `S` and `μ` strictly below `κ`, so `S P_κ` is a multiple of `P_κ`.
Restricted to `m` variables, `P_κ^(α)` is then an eigenfunction of `D_α`, with the eigenvalue `e_κ`
read off at the leading monomial `m_κ`, and it satisfies the other four conditions of `IsJackPoly`;
uniqueness identifies it. The constant is the algebra `∏ (a + 1 + l/α) = α^(−k) c′_κ(α)`.

Diagonal values: `Φ_κ ∘ diag` is a symmetric polynomial `q` (3.1, `K`-invariance with the
permutation matrices). At `x` with distinct positive entries, 3.4 (spherical polynomials and the
radial part) gives `D_α q + (1 − θ(m − 1)) E q = lbEigenvalue θ κ · q`; since `E q = |κ| q` and
`lbEigenvalue θ κ − (1 − θ(m − 1))|κ| = e_κ`, this is `D_α q = e_κ q` on an open set, hence
`JackEigenEq` after multiplication by the Vandermonde product (`MvPolynomial.funext_set`). By the
Cauchy–Binet formula, `Δⱼ(k diag(x) kᴴ) = Σ_(|S|=j) |det k_([j],S)|² ∏_(s∈S) xₛ`, so every
exponent of `Δ_κ(k diag(x) kᴴ)` is dominated by `κ`, and the coefficient of `x^κ` is the average
of `∏ⱼ |det k_([j],[j])|^(2(κⱼ − κⱼ₊₁))`, which is positive. So `q` is a positive multiple of the
solution `p`, and `Φ_κ(I) = 1` makes it `p/p(1^m)`. Then `C_κ(diag(x)) = C_κ(I) p(x)/p(1^m)`, and
the hook value `P_κ(1^m) = ∏_(i,j) (m + α j − i)/c_κ(α)` of JackIntegralTransforms §1.1a (through
the identification) turns `C_κ(I)/p(1^m)` into `α^k k!/c′_κ(α)`.

*Needs:* 3.1, 3.4; JackIntegralTransforms §§1.1a, 1.2; MacdonaldPolynomials §3.1 (the Jack basis
and the α-Hall form); MacdonaldPolynomials §3.2 and FiniteGelfandPairsAndZonalPolynomials §3.2
for the remarks only; Mathlib `Matrix.IsHermitian.spectral_theorem`, `MvPolynomial.IsSymmetric`,
`MvPolynomial.pderiv`, `FractionRing`, `MvPolynomial.funext_set`.

**Checks.**
- `m = 2`, `α = 2`: `P_(2) = m_(2) + (2/3) m_(1,1)`.
- `m = 2`, `α = 2`: `e_(2) = 4` and `e_(1,1) = 1`, Muirhead's `ρ_κ + k(m − 1)`.
- `m = 1`: `P_(k) = x^k`, `e = k(k − 1)`, and `C_(k)(x) = x^k` in both fields.
- `m ≤ 3`, `k ≤ 4`, `α ∈ {2, 1, 3/2}`: the leading coefficient of `C_κ(I) P_κ/P_κ(1^m)` is
  `α^k k!/c′_κ`.
- The stable operator `D_α − 2θ(m − 1) E` is self-adjoint for the α-Hall form on the power sums
  of degree `k ≤ 4`, `α ∈ {2, 1, 3/2}`, and its matrix is the same for `m = k` and `m = k + 1`.
- `m = 2`, both fields, `|κ| = 2, 3`, `Y₀ = diag(1, −2)`: exact Gauss–Legendre quadrature of
  `Φ_κ(Y₀)` over the first row of `k` equals `P_κ(1, −2)/P_κ(1, 1)` at `α = 1/θ` to `10⁻¹²`.
- `m = 3`, both fields, `|κ| = 2, 3`: Haar Monte Carlo of `Φ_κ(X)` (200000 samples) agrees with
  `P_κ(eig X)/P_κ(1^m)` at `α = 1/θ` within `1.4` standard errors.
- Negative control: at `Y₀ = diag(1, −2)`, `𝕜 = ℝ`, Haar Monte Carlo gives
  `Φ_(2)(Y₀) = 1.3745 ± 0.0030` against `P^(2)` value `11/8` and Schur (`α = 1`) value `1`; at
  `Y₀ = [[1, i], [−i, −2]]`, `𝕜 = ℂ`, `1.3373 ± 0.0032` against `4/3` and the `α = 2` value
  `15/8`; the field fixes `α`.
- Negative control: with the Hall form of `α = 1` in place of the α-Hall form at `α = 2`, `k = 3`,
  the stable operator is not self-adjoint.
- Negative control: `x₁²` has support `(2, 0)`, not dominated by `(1, 1)` (`topSum` at `1`:
  `2 > 1`), so `IsJackPoly α (1, 1)` excludes it.

### 4.2 Trace normalization, positivity and rank

- **Trace normalization** (`sum_zonal`): `Σ_(κ ∈ shapes m k) C_κ(X) = (tr X)^k` for every
  self-adjoint `X` (Gross–Richards, Lemma 5.2 and Definition 5.3, p. 798; Muirhead,
  Definition 7.2.1 (iii), p. 228; Faraut–Korányi, §XI.5, p. 234).
- **Sign and rank** (`zonal_nonneg_and_eq_zero_iff`): for positive semidefinite `X`,
  `C_κ(X) ≥ 0`, and `C_κ(X) = 0` exactly when `rank X < ℓ(κ)` (Muirhead, Corollary 7.2.4,
  pp. 236–237, for `𝕜 = ℝ`).

With `X = Σ vᵢ vᵢᴴ`, these give `C_(k)(v vᴴ) = ‖v‖^(2k)` and `C_κ(v vᴴ) = 0` for `ℓ(κ) ≥ 2`,
stated in prose, and the exponential expansion `exp(tr X) = Σ_k Σ_κ C_κ(X)/k!`.

*Proof route.* Reduce to diagonal matrices by `K`-invariance and the spectral theorem; by 4.1 the
diagonal values are JackIntegralTransforms' `C_λ` at `α = 1/θ`, whose trace sum is §1.2. For the
sign: the monomial coefficients of `P_κ^(α)` are nonnegative (JackIntegralTransforms §1.1a), so
`C_κ ≥ 0` at nonnegative eigenvalues. Every monomial in the support has an exponent `μ`
dominated by `κ`, so `ℓ(μ) ≥ ℓ(κ)`, and vanishes when fewer than `ℓ(κ)` eigenvalues are nonzero;
when at least `ℓ(κ)` are positive, the monomial `x^κ` at the sorted eigenvalues is positive.

*Needs:* 4.1; JackIntegralTransforms §§1.1a, 1.2; Mathlib `Matrix.IsHermitian.spectral_theorem`,
`Matrix.PosSemidef.eigenvalues_nonneg`, `Matrix.rank`.

**Checks.**
- `m = 2`: `C_(2)(I) = 8/3`, `C_(1,1)(I) = 4/3` over `ℝ`, and `3`, `1` over `ℂ`; each pair sums
  to `(tr I)² = 4`.
- Rank one, `m = 3`, both fields: `C_(2)(v vᴴ) = ‖v‖⁴` and `C_(1,1)(v vᴴ) = 0`.
- Rank two, positive semidefinite, `m = 3`: `C_(1,1) > 0`, `C_(2,1) > 0` and `C_(1,1,1) = 0`.
- Negative control: positivity needs semidefiniteness: at `X = diag(1, −2, 0)`,
  `C_(1,1)(X) = −8/3` over `ℝ` and `−2` over `ℂ`.
- Negative control: `k = 0`: `C_0 = 1` and `ℓ(0) = 0`, so the rank criterion never makes `C_0`
  vanish.

### 4.3 Degree two

- **`C_(2)`** (`zonal_two`): `(1 + α) C_(2)(X) = (tr X)² + α tr X²`, for every `m ≥ 1`.
- **`C_(1,1)`** (`zonal_one_one`): `(1 + α) C_(1,1)(X) = α ((tr X)² − tr X²)`, for every `m ≥ 2`.

(Muirhead, §7.2, pp. 231–232, for `α = 2`; Faraut–Korányi, Exercise XI.2, pp. 236–237, for the
spherical polynomials of every symmetric cone; Faraut and Korányi write `(k)` for the partition
`(1, …, 1)` with `k` ones, p. 236, so their `Φ_(2)` is `Φ_(1,1)` here and their `Φ_(2,0,…,0)` is
`Φ_(2)`.)

*Proof route.* 4.1 with `P_(2) = m_(2) + 2/(1 + α) m_(1,1)` and `P_(1,1) = m_(1,1)`, the hook
values `c′_(2) = 2α²`, `c′_(1,1) = α(1 + α)`, and `m_(2) = p₂`, `m_(1,1) = (p₁² − p₂)/2` on the
eigenvalues; these match `J_(2) = p₁² + α p₂` and `J_(1,1) = p₁² − p₂` of MacdonaldPolynomials,
*Examples*.

*Needs:* 4.1, 4.2; MacdonaldPolynomials §3.1.

**Checks.**
- `m = 1`: `(1 + α) x² = x² + α x²`.
- `𝕜 = ℝ`: `C_(2) = (p₁² + 2p₂)/3` (`m ≤ 3`).
- `𝕜 = ℝ`: `C_(1,1) = 2(p₁² − p₂)/3`, so `C_(2) + C_(1,1) = p₁²`.
- `𝕜 = ℂ`: `C_(2) = (p₁² + p₂)/2`.
- `𝕜 = ℂ`: `C_(1,1) = (p₁² − p₂)/2`, so `C_(2) + C_(1,1) = p₁²`.
- Over `ℝ`, `C_(2) = Z_(2)/3` and `C_(1,1) = 2 Z_(1,1)/3` for the zonal polynomials
  `Z_(2) = p₁² + 2p₂` and `Z_(1,1) = p₁² − p₂` of FiniteGelfandPairsAndZonalPolynomials §3.2.
- Negative control: the complex formula used over `ℝ` gives `C_(2)(I₂) = 3` instead of `8/3`.
- `hookProd α (2) = 1 + α` and `hookProd' α (2) = 2α²`.
- `hookProd' α (1, 1) = α(1 + α)` and `hookProd α (1, 1) = 2`.
- Negative control: with the two hook conventions exchanged, the leading coefficient
  `α^k k!/c′_(2)` of `C_(2)` over `ℝ` would be `8/3` instead of `1` (`C_(2) = (p₁² + 2p₂)/3` has
  coefficient `1` at `x₁²`).

### 4.4 Product arguments

- **Symmetry of products** (`zonal_sqrtConj_comm`): for positive semidefinite `X`, `Y`,
  `C_κ(X^(1/2) Y X^(1/2)) = C_κ(Y^(1/2) X Y^(1/2))` (Gross–Richards, (5.4.7), p. 799).

*Proof route.* The two matrices have the same characteristic polynomial
(GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2), hence are unitarily similar; `C_κ` is
`K`-invariant.

*Needs:* 3.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2; Mathlib
`Matrix.IsHermitian.spectral_theorem`.

**Checks.**
- `m = 1`: both sides are `C_κ(x y)`.
- `X = diag(1, 0)`, `Y = [[1, 1], [1, 1]]`: the two products are `diag(1, 0)` and
  `[[1/2, 1/2], [1/2, 1/2]]`, both with eigenvalues `1, 0`, so `C_(2) = 1` on both and
  `C_(1,1) = 0` on both.
- Negative control: the statement needs `K`-invariance: for the non-invariant `f(Z) = z₁₁` the same
  `X`, `Y` give `f(X^(1/2) Y X^(1/2)) = 1` and `f(Y^(1/2) X Y^(1/2)) = 1/2`.

## Layer 5: integrals, binomial coefficients and series

### 5.1 The averaging identity

- **Averaging** (`integral_zonal_sqrtConj`): for positive semidefinite `X` and every self-adjoint
  `Y`, `∫_K C_κ(X^(1/2) k Y kᴴ X^(1/2)) dk = C_κ(X) C_κ(Y)/C_κ(I)` (Gross–Richards,
  Proposition 5.5, p. 799; Muirhead, Theorem 7.2.5, p. 243, for `𝕜 = ℝ` with `X` positive
  definite; Faraut–Korányi, Corollary XI.3.2, p. 228).

*Proof route.* For `X` in the cone, `p(Z) = Φ_κ(X^(1/2) Z X^(1/2))` lies in `P_κ`, since `Φ_κ`
does and `P_κ` is stable under congruence; the mean value statement of 3.1 gives
`∫_K p(k Y kᴴ) dk = p(I) Φ_κ(Y) = Φ_κ(X) Φ_κ(Y)`. Multiply by `C_κ(I)`. For semidefinite `X`
replace `X` by `X + εI` and let `ε → 0`: both sides are continuous in `X` (`CFC.sqrt` is
continuous on the semidefinite matrices).

*Needs:* 3.1; Mathlib `CFC.sqrt`, `CFC.continuousOn_sqrt`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**
- `m = 1`: both sides are `x^k y^k`.
- `Y = I`: the left side is `C_κ(X)`, and so is the right.
- `m = 2`, `κ = (2)`, `X₁ = [[2, 1], [1, 2]]`, `Y₀ = diag(1, −2)`, `𝕜 = ℝ`: Haar Monte Carlo
  (200000 samples) gives `16.483 ± 0.020` against `C_(2)(X₁) C_(2)(Y₀)/C_(2)(I) = 33/2`.
- `m = 2`, `κ = (2)`, `X₁ = [[2, 1 + i], [1 − i, 3]]`, `Y₀ = [[1, i], [−i, −2]]`, `𝕜 = ℂ`:
  `27.965 ± 0.040` against `28`.
- `m = 2`, `κ = (1, 1)`: `C_(1,1)(Z) = C_(1,1)(I) det Z`, so both sides are
  `C_(1,1)(I) det X det Y` exactly: `(4/3) det X det Y` over `ℝ` (`−8` at `X₁`, `Y₀`) and
  `det X det Y` over `ℂ` (`−12`).
- Negative control (`𝕜 = ℝ`): without the division by `C_κ(I)`, the right side for
  `κ = (1, 1)` at `X₁`, `Y₀` is `−32/3` against `−8`. Over `ℂ` the case `κ = (1, 1)`, `m = 2` is
  no control, because `C_(1,1)(I) = 1`; there `κ = (2)` gives `84` against `28`.

### 5.2 Generalized binomial coefficients

- **Existence and uniqueness** (`existsUnique_binomialCoeff`): for an antitone `κ` there is
  exactly one family `c`, zero off `shapesUpTo m |κ|`, with
  `Φ_κ(I + X) = Σ_(σ ∈ shapesUpTo m |κ|) c_σ Φ_σ(X)` for every self-adjoint `X` (Muirhead, §7.5,
  equation (8), p. 267; Faraut–Korányi, §XV.4, p. 343).
- **Normalizations** (`binomialCoeff_spec`): every such family has `c₀ = 1`, has `c_σ = 1` for
  `σ = κ` and `c_σ = 0` for the other `σ` of size `|κ|`, and
  `Σ_(σ ∈ shapes m j) c_σ = binom(|κ|, j)` for `j ≤ |κ|` (Muirhead, properties (i) and (v),
  p. 268).

Since `Φ_σ = C_σ/C_σ(I)`, these are Muirhead's `binom(κ, σ)` in
`C_κ(I + Y)/C_κ(I) = Σ binom(κ, σ) C_σ(Y)/C_σ(I)`; the value `binom(κ, (1)) = |κ|` is the case
`j = 1`.

*Proof route.* `Φ_κ(I + X)` is a `K`-invariant polynomial of degree at most `|κ|`; its homogeneous
components are `K`-invariant, and 3.2 expands each in the `Φ_σ`; uniqueness from 3.2 and the
independence of homogeneous components. For the normalizations: `X = 0` gives `c₀ = Φ_κ(I) = 1`;
the top component of `Φ_κ(I + X)` is `Φ_κ(X)`; and `X = tI` gives
`(1 + t)^|κ| = Σⱼ t^j Σ_(|σ|=j) c_σ`.

*Needs:* 3.1, 3.2; Mathlib `add_pow`.

**Checks.**
- `m = 2`, `𝕜 = ℝ`: `binom((2), ·) = 1, 2, 1, 0` at `0, (1), (2), (1, 1)`.
- `m = 2`, `𝕜 = ℂ`: `binom((1,1), ·) = 1, 2, 0, 1` at `0, (1), (2), (1, 1)`.
- `m = 4`, `𝕜 = ℝ`: the rows `(3, 1)`, `(2, 2)` and `(2, 1, 1)` of Muirhead's Table 2, p. 268, are
  reproduced exactly, for example `binom((3,1), (2)) = 11/3` and `binom((3,1), (2,1)) = 14/5`.
- The degree sums are `binom(k, j)` for every `κ` with `|κ| ≤ 3`, `m ≤ 3`, both fields.
- Negative control: the coefficients of the expansion in the `C_σ` (without the normalization by
  `C_σ(I)`) do not sum to `binom(k, j)`: for `κ = (2)`, `m = 2`, `𝕜 = ℝ`, the coefficient of
  `C_(2)(X)` is `3/8`.

### 5.3 The binomial series

- **Binomial series** (`hasSum_binomial`): for complex `a` and `X` with `I − X` and `I + X` in the
  cone, `Σ_κ [a]_κ C_κ(X)/|κ|! = Δ(I − X)^(−a)`, summed over all partitions with at most `m`
  parts, absolutely (Faraut–Korányi, Proposition XII.1.3 (ii), p. 244).
- **Finite form** (`sum_binomial_neg_nat`): for a natural `N` and every self-adjoint `X`,
  `Σ_(|κ| ≤ mN) [−N]_κ C_κ(X)/|κ|! = Δ(I − X)^N` (Faraut–Korányi, Proposition XII.1.3, p. 244:
  the series is finite for `a = −N`).

*Proof route.* Reduction: by `K`-invariance and the spectral theorem `C_κ(X) = C_κ(diag(x))`
for the eigenvalues `x` of `X`, with `ρ = max |xᵢ| < 1`, and by 4.1 this is the `C_λ(x)` of
JackIntegralTransforms §1.2 at `α = 1/θ`. Degreewise identity: JackIntegralTransforms §1.2 gives
the series identity on `Σ|wᵢ| < 1`, absolutely; comparing homogeneous components, the polynomial
`Σ_(|κ|=k) [a]_κ C_κ(x)/k!` is the homogeneous component of degree `k` of the Taylor series of
`∏ᵢ (1 − xᵢ)^(−a)`, an identity of polynomials. Absolute convergence: with
`b = |a| + 2θ(m − 1)`, each factor satisfies `|a − θ i + j| ≤ b − θ i + j`, so
`|[a]_κ| ≤ [b]_κ`, and 3.3 gives `|C_κ(X)| ≤ C_κ(I) ρ^|κ|`; the degreewise identity at
`x = (t, …, t)` gives `Σ_(|κ|=k) [b]_κ C_κ(I)/k! = (m b)_k/k!`, so the series is dominated by
`Σ_k (m b)_k ρ^k/k! = (1 − ρ)^(−m b)`. Summation: grouped by `|κ| = k`, the series is the Taylor
series of `∏ᵢ (1 − xᵢ)^(−a)` by total degree, which converges to it for `ρ < 1` as the Cauchy
product of `m` absolutely convergent one-variable binomial series; absolute convergence allows
the regrouping. For `a = −N`, `[−N]_κ = 0` when `κ₁ > N` (the factor `j = N` of the first row),
so only `|κ| ≤ mN` remain; both sides are polynomials in the entries of `X` that agree on the open
set `−I < X < I`, hence everywhere.

*Needs:* 3.3, 4.1; JackIntegralTransforms §1.2; Mathlib `HasSum`, `MvPolynomial.funext_set`,
`Complex.one_add_cpow_hasFPowerSeriesOnBall_zero`.

**Checks.**
- `m = 1`: `Σ (a)_k x^k/k! = (1 − x)^(−a)`.
- `m = 2`, both fields, `a = 7/3`: for `k ≤ 8` the degree-`k` part `Σ_(|κ|=k) [a]_κ C_κ(x)/k!` is
  the degree-`k` Taylor part of `(1 − x₁)^(−a) (1 − x₂)^(−a)`, as polynomials.
- `m = 2`, `a = 7/3`, `X = diag(0.6, −0.5)` (`Σ|xᵢ| = 1.1`, outside the region of
  JackIntegralTransforms §1.2): the partial sum through `|κ| = 12` is `3.265243` in both fields,
  and the Taylor partial sum through total degree `60` is `3.29341973`, which is
  `Δ(I − X)^(−a)` to eight digits.
- Finite form, `N = 2`, `m = 2`, both fields: the identity holds as polynomials.
- `shiftedFactorial` satisfies the box rule `[a]_(κ+eᵢ) = [a]_κ (a − θ i + κᵢ)` (zero-based `i`);
  for example `[a]_(2) = a(a + 1)` and `[a]_(1,1) = a(a − θ)`.
- `[−N]_κ = 0` exactly when `κ₁ > N`: `[−2]_(3) = (−2)(−1)(0) = 0`, `[−2]_(2,2) ≠ 0` for `θ = 1/2`.
- Negative control: `[a]_κ` with `+θ i` in place of `−θ i` gives the partial sums `2.357919`
  (`ℝ`) and `1.852194` (`ℂ`) through `|κ| = 12` at `X = diag(0.6, −0.5)`, against `3.265243`.

### 5.4 The Laplace integral with a free argument

- **Laplace integral** (`laplace_zonal`): for `S` in the cone, `Re a > θ(m − 1)` and every
  self-adjoint `Y`, the integral
  `∫ exp(−tr S X) Δ(X)^a C_κ(X^(1/2) Y X^(1/2)) d_*X` converges absolutely and equals
  `[a]_κ Γ_m(a) Δ(S)^(−a) C_κ(S^(−1/2) Y S^(−1/2))` (Muirhead, Theorem 7.2.7, p. 248;
  Gross–Richards, Theorem 5.9, p. 801).

At `Y = I` and `S = I` this is the matrix form of the Laplace integral of JackIntegralTransforms
§§2.1a, 2.2 at `k = θ`, stated in prose.

*Proof route.* Substitute `X ↦ S^(−1/2) X S^(−1/2)` (invariance of `invMeasure` under congruence);
`C_κ(X^(1/2) Y X^(1/2))` becomes a function of the spectrum of `X^(1/2) S^(−1/2) Y S^(−1/2) X^(1/2)`
(Mathlib `Matrix.charpoly_mul_comm`). This reduces to `S = I`. Insert the average over `K`
(invariance of `etr` and `invMeasure`) and apply 5.1: the integral becomes
`C_κ(Y)/C_κ(I) ∫ etr(X) Δ(X)^a C_κ(X) d_*X`. By `K`-invariance and 1.1,
`∫ etr(X) Δ(X)^a Φ_κ(X) d_*X` is the gamma integral of the cone at `s = a + κ`, which is
`Γ_m(a + κ) = [a]_κ Γ_m(a)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 and
`Γ(z + 1) = z Γ(z)`). Integrability: `|C_κ(X^(1/2) Y X^(1/2))| ≤ C_κ(I) ‖Y‖^|κ| (tr X)^|κ|` and the
gamma integral at `a + |κ|`.

*Needs:* 1.1, 3.3, 4.4, 5.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 (invariance of
`invMeasure`; the gamma integral with vector exponents and its integrability criterion); Mathlib
`Matrix.charpoly_mul_comm`, `Complex.Gamma_add_one`.

**Checks.**
- `m = 1`: `∫_0^∞ e^(−s x) x^a (x y)^k dx/x = Γ(a + k) s^(−a−k) y^k = (a)_k Γ(a) s^(−a) (y/s)^k`.
- `m = 2`, `S = I`, `a = 3`, `𝕜 = ℝ`, `Y₀ = diag(1, −2)`: Wishart Monte Carlo (200000 samples)
  of `E[C_κ(X^(1/2) Y₀ X^(1/2))] = [a]_κ C_κ(Y₀)` gives `43.95 ± 0.11` against `44` for
  `κ = (2)` and `−19.99 ± 0.04` against `−20` for `κ = (1, 1)`.
- `m = 2`, `S = I`, `a = 3`, `𝕜 = ℂ`, `Y₀ = [[1, i], [−i, −2]]`: `48.15 ± 0.14` against `48`
  for `κ = (2)` and `−17.97 ± 0.04` against `−18` for `κ = (1, 1)`.
- `Y = 0`: both sides vanish for `|κ| ≥ 1`.
- Negative control: `[a]_κ` with `+θ i` in place of `−θ i` gives `−28` (`ℝ`) and `−36` (`ℂ`)
  for `κ = (1, 1)` at `Y₀`, far outside the Monte Carlo error; for one-row `κ` the two agree.

### 5.5 The beta integral with a free argument

- **Beta integral** (`beta_zonal`): for `Re a, Re b > θ(m − 1)` and every self-adjoint `Y`,
  `∫_(0<U<I) Δ(U)^(a−h) Δ(I − U)^(b−h) C_κ(U^(1/2) Y U^(1/2)) dU` converges absolutely and equals
  `(Γ_m(a) Γ_m(b)/Γ_m(a + b)) ([a]_κ/[a + b]_κ) C_κ(Y)` (Muirhead, Theorem 7.2.10, p. 254;
  Gross–Richards, Corollary 5.10, p. 802).

*Proof route.* As in 5.4: the interval `0 < U < I` and `dU` are invariant under `K`, so averaging
and 5.1 reduce the integral to `C_κ(Y)/C_κ(I) ∫ Δ^(a−h)(U) Δ^(b−h)(I − U) C_κ(U) dU`, and by
`K`-invariance and 1.1 to the vector beta integral with `p = a + κ`, `q = b`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2), `Γ_m(a + κ) Γ_m(b)/Γ_m(a + b + κ)`. The shifted
factorials do not vanish under the hypotheses: `Re(a + b) − θ i + j > 0`.

*Needs:* 1.1, 5.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.2 (invariance of `dU` and
of the interval `0 < U < I` under unitary conjugation; the vector beta integral with its
integrability); Mathlib `Complex.Gamma_add_one`.

**Checks.**
- `m = 1`: `∫_0^1 u^(a−1) (1 − u)^(b−1) (u y)^k du = B(a, b) (a)_k/(a + b)_k y^k`.
- `m = 2`, `a = 2`, `b = 3`, `𝕜 = ℝ`, `Y₀ = diag(1, −2)`: Monte Carlo with the matrix beta law
  `U = (W₁ + W₂)^(−1/2) W₁ (W₁ + W₂)^(−1/2)` (`2·10⁷` samples) gives `0.73329 ± 0.00014` against
  `([a]_κ/[a + b]_κ) C_κ(Y₀) = 11/15` for `κ = (2)` and `−0.35546 ± 0.00007` against `−16/45` for
  `κ = (1, 1)`.
- `m = 2`, `a = 2`, `b = 3`, `𝕜 = ℂ`, `Y₀ = [[1, i], [−i, −2]]`: `0.7982 ± 0.0017` against `4/5`
  for `κ = (2)` and `−0.2990 ± 0.0007` against `−3/10` for `κ = (1, 1)`.
- `κ = 0`: the statement is the scalar beta integral of GammaBetaAndLaplaceIntegralsOnMatrixCones
  §3.2.
- Negative control: the ratio `[a]_κ/[a + b]_κ` replaced by `[a]_κ` alone fails at `m = 1`.

## Layer 6: branching

### 6.1 The Jack branching rule

- **Branching** (`jack_branch`): for `α > 0`, an antitone `κ` in `m + 1` parts, its Jack
  polynomial `p` and the Jack polynomials `q μ` in `m` variables, with `J = c(α) P`,
  `J_κ(x₁, …, x_(m+1)) = Σ_(μ ∈ interlacing κ) J_μ(x₁, …, x_m) x_(m+1)^(|κ|−|μ|) β_κμ`
  (Koev–Edelman, (3.8), p. 837, and (3.9), p. 838; Forrester, Proposition 12.8.7, (12.202),
  p. 588, in the `P` normalization, with `β_κμ = c_κ ψ_κ/μ / c_μ` and `ψ_κ/μ` from (12.195),
  p. 586, and (12.201), p. 588).
- **Pieri formula** (`jack_pieri`): for `α > 0`, an antitone `μ` with at most `m` parts and the
  Jack polynomials `q ν` in `m` variables, `e_r P_μ^(α) = Σ_λ ψ′_λ/μ P_λ^(α)` over
  `λ ∈ verticalStrips μ r`, with `ψ′_λ/μ = pieriCoeff α λ μ` (Forrester, Proposition 12.8.6,
  (12.195)–(12.196), pp. 586–587).
- **Dual Cauchy expansion** (`jack_dualCauchy`): for `α > 0`, `x` in `m` and `y` in `n`
  variables, `∏_(k,l) (1 + xₖ yₗ) = Σ_κ P_κ^(α)(x) P_κ′^(1/α)(y)`, over the partitions `κ` with at
  most `m` parts and parts at most `n`, whose conjugate `κ′` (`colLen`) has at most `n` parts
  (Forrester, Proposition 12.8.2 and (12.187), pp. 584–585, written there with `1 − xₖ yₗ` and the
  signs `(−1)^|κ|`).

At `α = 1` both hooks coincide, `β_κμ = H_κ/H_μ`, and the rule is Tau Ceti's Schur branching
over interlacing shapes; at `α = 2` it is the branching rule of the real zonal polynomials.

*Proof route.* The Pieri formula and the dual Cauchy expansion are the Jack limits of
statements about Macdonald polynomials, taken in the degreewise formal limit of
MacdonaldPolynomials §3.2 (`q = exp(αh)`, `t = exp(h)`, `h → 0`), in which every coefficient of
`P_λ(q, t)` tends to the coefficient of `P_λ^(α)`; the same limit with `h` replaced by `αh` and the
roles of `q` and `t` exchanged sends `P_λ(t, q)` to `P_λ^(1/α)`. The statements are first proved
for symmetric functions and then restricted to `m` variables, where `P_λ` vanishes when
`ℓ(λ) > m` and is the polynomial of `IsJackPoly` otherwise (4.1).

Pieri formula: the `q, t` Pieri formula of DoubleAffineHeckeAlgebras §3.2 writes `e_r P_μ(q, t)` as
the sum over the vertical `r`-strips `λ/μ` of `ψ′_λ/μ(q, t) P_λ(q, t)`, with `ψ′_λ/μ` the product
of `b_λ(s)/b_μ(s)` over the boxes `s` in the columns but not the rows of `λ/μ` and
`b_λ(s) = (1 − q^a t^(l+1))/(1 − q^(a+1) t^l)`. In the limit `e_r` is unchanged and `b_λ(s)` tends
to the ratio `(α a + l + 1)/(α(a + 1) + l)` of the lower and the upper hook, so `ψ′_λ/μ` tends to
`pieriCoeff α λ μ`, the coefficient of Forrester's Proposition 12.8.6.

Dual Cauchy expansion: let `ω_α` be the ring automorphism of the symmetric functions over `ℚ(α)`
with `ω_α p_r = (−1)^(r−1) α p_r` (on degree `k` it is `(−1)^k` times Forrester's `ω_(−α)`,
(12.181), p. 583); it is the limit of the involution
`ω_(q,t) p_r = (−1)^(r−1) (1 − q^r)/(1 − t^r) p_r` of MacdonaldPolynomials §2.1. Put
`Q_λ^(α) = (c_λ/c′_λ) P_λ^(α)`, the limit of `Q_λ(q, t) = b_λ P_λ(q, t)` with
`b_λ = ∏_(s∈λ) b_λ(s)` (DoubleAffineHeckeAlgebras §3.2). The identity
`ω_(q,t) P_λ(q, t) = Q_λ′(t, q)` of MacdonaldPolynomials §2.1 tends to
`ω_α P_λ^(α) = (c′_λ/c_λ) P_λ′^(1/α)`, since `b_λ′(t, q)` tends to `c′_λ(α)/c_λ(α)` (arm and leg
exchange under conjugation); hence `ω_α Q_λ^(α) = P_λ′^(1/α)`. The Cauchy kernel identity
`Σ_λ P_λ(x) Q_λ(y) = exp(Σ_r ((1 − t^r)/(1 − q^r)) p_r(x) p_r(y)/r)` of MacdonaldPolynomials
§2.1 tends to `Σ_λ P_λ^(α)(x) Q_λ^(α)(y) = exp(Σ_r p_r(x) p_r(y)/(r α))`, the identity whose
finite-variable form is JackIntegralTransforms §1.2. Applying `ω_α` in the `y` variables gives
`Σ_λ P_λ^(α)(x) P_λ′^(1/α)(y) = exp(Σ_r (−1)^(r−1) p_r(x) p_r(y)/r) = ∏ (1 + xₖ yₗ)`, and
restricting to `m` and `n` variables keeps the `κ` with `ℓ(κ) ≤ m` and `ℓ(κ′) ≤ n`.

The route differs from Forrester's for these two statements: he finds the Pieri coefficients from
interpolation Jack polynomials, (12.197)–(12.200), and the action of `ω_(−α)` from an
eigen-equation, Propositions 12.8.1–12.8.2, pp. 584–585.

Branching: expand `∏_(k,l)(1 + xₖ yₗ)` once by the dual Cauchy expansion in `m + 1` variables and
once as `∏ₗ (1 + x_(m+1) yₗ)` times the expansion in `m` variables, apply the Pieri formula in
the `y` variables at parameter `1/α`, and compare the coefficients of `P_κ′(y) P_μ(x₁, …, x_m)`
(Forrester, (12.203)–(12.204), p. 588); this gives `ψ_κ/μ = ψ′_κ′/μ′(1/α)`, and the `J`
normalization gives Koev and Edelman's form.

*Needs:* 4.1; MacdonaldPolynomials §§2.1, 3.1, 3.2 (the involution `ω_(q,t)`, the Cauchy kernel,
the Jack basis and its degeneration); DoubleAffineHeckeAlgebras §3.2 (the `q, t` Pieri formula
and the scalar `b_λ`); JackIntegralTransforms §1.1a (the hook products `c_λ`, `c′_λ`).

The one-box case `r = 1` of the Pieri formula is JackIntegralTransforms §1.1a, a Check of the
closed form. `verticalStrips` is the row-length form of the vertical strips of Tau Ceti's Young
diagrams (`TauCeti/Combinatorics/Young/VerticalStrip.lean`), which the route does not need.

**Checks.**
- `κ = (2)`, `m + 1 = 2`: `β = α + 1, 2, 1` at `μ = (0), (1), (2)`, and
  `J_(2)(x₁, x₂) = (1 + α)(x₁² + x₂²) + 2 x₁ x₂ = p₁² + α p₂`.
- `κ = (1, 1)`: `β_((1,1),(1)) = 2`, and `J_(1,1) = 2 x₁ x₂ = p₁² − p₂`.
- `α ∈ {2, 1, 3/2}`, `m + 1 ∈ {2, 3}`, `|κ| ≤ 4`: 54 identities verified symbolically.
- Forrester's coefficients in the `J` normalization, `c_κ ψ_κ/μ / c_μ`, equal `β_κμ` in 360
  cases (`α ∈ {2, 1, 3/2}` and symbolic `α`, `m + 1 ∈ {2, 3}`, `|κ| ≤ 5`).
- Negative control: exchanging the two hooks in `stripHook` gives `β_((2),(1)) = 6` instead of `2`
  at `α = 2`.
- Negative control: `μ = (2, 2)` is not in `interlacing (2, 1, 0)`; the four interlacing `μ` are
  `(1, 0), (1, 1), (2, 0), (2, 1)`.
- Pieri formula, exact symbolic computation with the Jack polynomials computed from `IsJackPoly`:
  `e_r P_μ = Σ ψ′_λ/μ P_λ` holds in all 108 cases with `α ∈ {2, 3/2}`, `m ≤ 3`, `|μ| ≤ 3`,
  `r ≤ m`.
- Pieri formula at `α = 2`, `m = 2`, `μ = (1)`: `e₁ P_(1) = P_(2) + (4/3) P_(1,1)`, since
  `P_(2) = x₁² + x₂² + (2/3) x₁ x₂`; with the two hooks exchanged in `pieriCoeff` the coefficient
  would be `3/4`.
- Dual Cauchy expansion, exact symbolic computation: the identity holds in all 16 cases with
  `α ∈ {2, 3/2}`, `m, n ≤ 3`, `m n ≤ 6`.
- Negative control: the parameter `α` on both sides in place of `1/α` on the `y` side fails at
  `α = 2`, `m = n = 2`: the left side minus the right side is `(2/3) x₁ x₂ y₁ y₂`.

### 6.2 Branching for zonal polynomials

- **Zonal branching** (`zonal_branch`): at `α = 1/θ`,
  `C_κ(diag(x₁, …, x_(m+1))) = Σ_μ c_κμ C_μ(diag(x₁, …, x_m)) x_(m+1)^(|κ|−|μ|)`, summed over
  `μ ∈ interlacing κ`, with `c_κμ = zonalBranchCoeff α κ μ`.

With `K`-invariance this evaluates `C_κ` at every self-adjoint matrix from its eigenvalues by
recursion on the number of variables. Stated in prose, as a corollary of the definition of
`branchCoeff`: let `κ/μ` and `κ/ν` be horizontal strips, `ν` obtained from `μ` by removing the last
box of row `k`, and let the column lengths agree, `κ′ᵣ = μ′ᵣ`, for the columns `r < μ_k`. With
`t = k − α μ_k`, the ratio `β_κν/β_κμ` is the product of
- the factor `α`;
- `uᵣ/(uᵣ + α − 1)` over the rows `r ≤ k`, with `uᵣ = t + 1 − r + α κᵣ`;
- `(vᵣ + α)/vᵣ` over the rows `r < k`, with `vᵣ = t − r + α μᵣ`;
- `(wᵣ + α)/wᵣ` over the columns `r < μ_k`, with `wᵣ = μ′ᵣ − t − α r`.

This is Koev and Edelman's (3.10), p. 838, and it updates the coefficients along a chain of
partitions one box at a time. Their Lemma 3.2 prints the column condition for `r ≤ k − 1`; the range
of the columns in the products of their proof, which makes the formula true, is `r < μ_k`. The route
is theirs: in the quotient of the two products (3.9) of `branchCoeff` every hook cancels except
those of the boxes in row `k` and in the column of the removed box, and the column condition makes
the boxes of row `k` to the left of the removed box carry the upper hook in both products. The cost
of the resulting algorithm is outside this roadmap.

*Proof route.* 6.1 with `C_κ = α^|κ| |κ|!/(c_κ c′_κ) J_κ`, from 4.1 and `J = c P`.

*Needs:* 4.1, 6.1.

**Checks.**
- `m + 1 = 2`, `κ = (2)`: the coefficients are `1, 2/(1 + α), 1` at `μ = (0), (1), (2)`, giving
  `C_(2) = x₁² + x₂² + 2 x₁ x₂/(1 + α)`.
- `κ = (1, 1)`: the coefficient at `μ = (1)` is `2α/(1 + α)`, giving `C_(1,1) = 2α x₁ x₂/(1 + α)`.
- `α ∈ {2, 1}`, `m + 1 ∈ {2, 3}`, `|κ| ≤ 4`: 36 identities verified symbolically.
- One-box update, exact for `α ∈ {2, 3/2, 1, 1/3}`, two and three rows and parts at most `4`: (3.10)
  holds in all `920` cases that satisfy the column condition. At `α = 2`, `κ = (3, 1)`,
  `μ = (2, 1)`, `k = 1`, both sides are `7/(14/5) = 5/2`.
- Negative control (rows in place of columns): under `κᵣ = μᵣ` for `r < k` the formula fails in
  `255` of `920` cases. At `κ = (2, 1)`, `μ = (2, 0)`, `k = 1`, where this condition is empty, the
  ratio is `(2 + α)/((2 + α)/(1 + α)) = 1 + α`, while the product is `2`.
- Negative control (the printed range): under `κ′ᵣ = μ′ᵣ` for `r ≤ k − 1`, empty at the same
  instance, the formula fails there as well.
- Negative control: the `J`-coefficient `β_κμ` used for `C` gives `C_(2)(x₁, x₂)` with
  coefficient `α + 1` at `x₂²` instead of `1`.

## Downstream consumers

- HypergeometricFunctionsOfMatrixArgument uses the bound (3.3), the zonal polynomials with their
  Jack identification, trace normalization and positivity (4.1, 4.2), the averaging identity
  (5.1), the binomial series and its finite form (5.3), the Laplace and beta integrals (5.4, 5.5)
  and the branching evaluation (6.2) for the series `pFq`, their two-argument forms and their
  integral representations.
- GaussAndConfluentFunctionsOfMatrixArgument uses the bound (3.3), the Jack identification and
  trace normalization (4.1, 4.2), the binomial series (5.3) and the Laplace and beta integrals
  (5.4, 5.5) for the Gauss and confluent functions of matrix argument.
- BesselFunctionsOfMatrixArgumentAndHankelTransforms uses the spaces `P_κ` (3.1), the bound
  (3.3), the trace normalization and positivity (4.2), the product arguments (4.4), the averaging
  identity (5.1), the binomial coefficients and series (5.2, 5.3) and the Laplace integral (5.4)
  for the Bessel functions of matrix argument, the Hankel transform and the Laguerre polynomials.
- MatrixVariateDistributionsAndLatentRoots uses the bound (3.3), the positivity and rank
  criterion (4.2) and the Laplace and beta integrals (5.4, 5.5) for noncentral Wishart laws, beta
  laws and latent-root laws.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here.

Owned here: the spherical function of the cone and its product formula (Layer 1); the cone
instance of the spherical transform (Layer 2); the spherical polynomials on all self-adjoint
matrices with their decomposition, basis and bound, and the Laplace–Beltrami operator of the cone
with its eigenfunctions and radial part (Layer 3); the matrix-argument zonal polynomials, the
identification of the eigen-equation characterization with the Jack basis, the identification of
the zonal polynomials with Jack polynomials at `α = 1/θ`, and the matrix forms of the trace
normalization, positivity, rank criterion and degree-two formulas (Layer 4); the averaging
identity, the generalized binomial coefficients and series, and the Laplace and beta integrals with
a free argument (Layer 5); the vertical-strip Pieri formula and the dual Cauchy expansion for Jack
polynomials, the closed branching coefficients and their zonal form (Layer 6).

**Not owned here.**
- Jack polynomials in eigenvalue variables for every parameter, their hook values, the trace
  normalization `Σ C_λ = p₁^k`, the nonnegativity of monomial coefficients, the `₁F₀` binomial
  series on `Σ|wᵢ| < 1`, and the Kadell and Macdonald Laplace identities at `Y = I` are
  JackIntegralTransforms §§1.1a, 1.2, 2.1, 2.1a and 2.2. Here they are consumed in Layers 4–5,
  and the matrix statements reduce to them at `Y = I`.
- The construction of `P_λ^(α)` and its degeneration from Macdonald polynomials, the branching
  rules with rational coefficients and the `α = 1` Schur comparison are MacdonaldPolynomials
  §§2.2, 3.1 and 3.2; `IsJackPoly` is a characterization, and 4.1 proves that it has exactly one
  solution. The involution `ω_(q,t)` and the Cauchy kernel are its §2.1; 6.1 takes their Jack
  limits.
- The `q, t` Pieri formula and the scalar `b_λ` of the Macdonald `Q` normalization are
  [DoubleAffineHeckeAlgebras](../DoubleAffineHeckeAlgebras/README.md) §3.2; the Jack Pieri
  formula of 6.1 is their limit at `q = exp(αh)`, `t = exp(h)`, and its one-box case is
  JackIntegralTransforms §1.1a.
- The real zonal polynomials as spherical functions of the finite Gelfand pair `(S_2n, H_n)` are
  FiniteGelfandPairsAndZonalPolynomials §3.2; here the zonal polynomials are compact averages of
  matrix polynomials.
- Gelfand pairs, spherical functions and the spherical transform on a general group are
  SpecialFunctionsGroupModels §5; Layer 2 is the cone instance.
- The principal specialization of Schur polynomials (hook-content formula) is SymmetricFunctions
  §3.2; it gives the value `C_κ(I)` at `α = 1`.
- Tau Ceti's zonal polynomials of the pair `(SO(n), SO(n − 1))`, Gegenbauer polynomials in one
  variable, are a different family and are not used.
- The spectral change of variables for `β = 1, 2` is RandomMatrices §5.2; it is not used here,
  since every reduction to eigenvalues is by the spectral theorem and `K`-invariance, not by
  integration.
- The integration theory of the cone (measures, Jacobians, gamma and beta integrals, product
  arguments, triangular decomposition) belongs to GammaBetaAndLaplaceIntegralsOnMatrixCones; this
  roadmap consumes its §§1.2, 1.3, 2.2, 3.1 and 3.2.
- The radial Laplace transform in eigenvalue coordinates and its inversion, for every Jack
  parameter, belong to JackIntegralTransforms; this roadmap does not use them.
- Euclidean Jordan algebras and their symmetric cones are EuclideanJordanAlgebras; the spherical
  polynomials of an abstract symmetric cone are owned neither there nor here (see *Beyond*).

## Exact supplier contracts

### From Mathlib

- `Matrix.PosDef.det_pos`, `Real.exp_log`: positivity of leading minors and the regrouping of
  logarithms (1.1).
- `MeasureTheory.integral_prod`, `MeasureTheory.integral_mul_left_eq_self`: Fubini and invariance
  of Haar measure (1.2, 2.2, 2.3).
- `Matrix.GeneralLinearGroup`, `MeasureTheory.Measure.haar`, `CFC.sqrt`: the group, its Haar
  measure and square roots (2.1).
- `MultilinearMap`, `iSupIndep`, `MeasureTheory.integral_smul`: homogeneous polynomials, direct
  sums and averages (3.1).
- `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues`: eigenvalue
  bounds (3.3).
- `iteratedDeriv`, `ContDiff`, `CFC.sqrt`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`:
  the Laplace–Beltrami operator and differentiation under the compact average (3.4).
- `Matrix.IsHermitian.spectral_theorem`, `MvPolynomial.IsSymmetric`, `MvPolynomial.pderiv`,
  `FractionRing`, `MvPolynomial.funext_set`: reduction to eigenvalues and the operator `D_α`
  (4.1, 4.2, 4.4).
- `Matrix.PosSemidef.eigenvalues_nonneg`, `Matrix.rank`: semidefinite spectra and rank (4.2).
- `MeasureTheory.tendsto_integral_of_dominated_convergence`: the limit `X + εI → X` (5.1).
- `add_pow`: the degree sums (5.2).
- `HasSum`, `MvPolynomial.funext_set`, `Complex.one_add_cpow_hasFPowerSeriesOnBall_zero`: series,
  polynomial identities and the one-variable binomial series (5.3).
- `Matrix.charpoly_mul_comm`, `Complex.Gamma_add_one`: spectra of products and the gamma
  recurrence (5.4, 5.5).

### From Tau Ceti

- `TauCeti.haarProb` (`TauCeti/RepresentationTheory/Compact/Haar.lean`): the Haar probability
  measure of the unitary group (1.2, 3.1), with its compactness instance from
  `TauCeti/Topology/Algebra/UnitaryGroup.lean`.
- `Matrix.UnitaryGroup.selfAdjointConj`, `TauCeti.selfAdjointDiagonal`
  (`TauCeti/Analysis/Matrix/SelfAdjoint.lean`): unitary conjugation and diagonal matrices on the
  carrier (1.2, 3.4, 4.1, 6.2).
- `Matrix.selfAdjointConjugate` (`TauCeti/LinearAlgebra/Matrix/Hermitian/Congruence.lean`):
  congruence on self-adjoint matrices (3.1, 3.4, and `sqrtConj`).
- The local-compactness instance for matrices with finitely many rows and columns over a locally
  compact space (`TauCeti/Topology/Instances/Matrix.lean`): local compactness of `GL(m, 𝕜)` (2.1).

### From [GammaBetaAndLaplaceIntegralsOnMatrixCones][GammaBeta]

- *Conventions*: the carrier, cone, determinant, leading minors, generalized and scalar powers,
  pairing and inverse (verbatim copies).
- §1.2: equal spectra of `X^(1/2) Y X^(1/2)` and `Y^(1/2) X Y^(1/2)` for semidefinite `X`, `Y`
  (4.4).
- §1.3: triangular decomposition and triangular multiplicativity of generalized powers (1.2, 3.1,
  3.4).
- §2.1: `coordVolume` and `invMeasure` (verbatim copies).
- §2.2: invariance of `invMeasure` under congruence and inversion, and of `dU` under unitary
  conjugation (2.1–2.3, 5.4, 5.5).
- §3.1: the gamma integral with vector exponents and its convergence region, `coneGammaVec` and
  `coneGamma` (verbatim copies) (2.3, 3.1, 5.4).
- §3.2: the vector beta integral on `0 < U < I` with its integrability (5.5).

### From [JackIntegralTransforms](../JackIntegralTransforms/README.md)

- §1.1a: the hook products `c_λ`, `c′_λ`, the value `P_λ(1^n)` and the nonnegativity of the
  monomial coefficients of `P_λ` (4.1, 4.2, 6.1); its one-box Pieri formula is compared with 6.1
  in a remark.
- §1.2: the normalization `C_λ = u_λ P_λ`, the trace sum `Σ_(|λ|=k) C_λ = p₁^k` and the `₁F₀`
  binomial series with its majorant (4.1, 4.2, 5.3).

### From [MacdonaldPolynomials](../MacdonaldPolynomials/README.md)

- §2.1: the involution `ω_(q,t)` with `ω_(q,t) P_λ(q, t) = Q_λ′(t, q)` and the Cauchy kernel
  identity (6.1).
- §3.1: the Jack polynomials `P_λ^(α)`, `J_λ = c_λ P_λ` and the positive definite α-Hall form
  (4.1, 4.3, 6.1).
- §3.2: the degeneration `q = exp(αh)`, `t = exp(h)` of the coefficients of `P_λ(q, t)` to those
  of `P_λ^(α)` (6.1) and the `α = 1` Schur comparison (remark of 4.1).

### From [DoubleAffineHeckeAlgebras](../DoubleAffineHeckeAlgebras/README.md)

- §3.2: the Pieri formula `e_r P_μ = Σ ψ′_λ/μ P_λ` over vertical `r`-strips with
  `ψ′_λ/μ = ∏ b_λ(s)/b_μ(s)`, and the scalar `b_λ = ∏_(s∈λ) b_λ(s)` with `Q_λ = b_λ P_λ` (6.1).

### From [FiniteGelfandPairsAndZonalPolynomials](../FiniteGelfandPairsAndZonalPolynomials/README.md)

- §3.2: `Z_λ = J_λ^(2)` (remark of 4.1).

### From [SpecialFunctionsGroupModels](../SpecialFunctionsGroupModels/README.md)

- §5.1: Gelfand's criterion for symmetric pairs on a unimodular locally compact group (2.1).
- §5.2: multiplicativity of the spherical transform, of which 2.2 is the cone instance (remark of
  2.2; not used by its route).

### From [SymmetricFunctions](../SymmetricFunctions/README.md)

- §3.2: the hook-content formula, for the value `C_κ(I)` at `α = 1` (Checks of 4.2).

## Beyond this roadmap

- The permutation symmetry `φ_s = φ_(w(s−ρ)+ρ)` and the characterization of the spherical
  functions of the cone as joint eigenfunctions of all invariant differential operators
  (Faraut–Korányi, Theorems XIV.1.7 and XIV.3.1, pp. 296 and 304): they need the algebra of
  invariant differential operators of the cone and its Harish-Chandra isomorphism, which no
  roadmap owns. The Laplace–Beltrami operator alone is 3.4.
- The quaternionic model (`d = 4`, `Sp(m)`), including the spherical polynomials and product
  formula at `θ = 2`; a general Jack parameter in matrix form, which has no matrix model. In
  eigenvalue form it is JackIntegralTransforms.
- Spherical polynomials on an abstract symmetric cone and the Fischer inner product in that
  generality (Faraut–Korányi, Chapter XI).
- The cost analysis of the evaluation algorithms of Koev and Edelman (Algorithms 4.1 and 4.2 and
  §5), which needs a cost model.
- The Laurent expansions of Faraut–Korányi, §XII.3. The generalized Laguerre polynomials and the
  Hankel transform of its §XV.4 are BesselFunctionsOfMatrixArgumentAndHankelTransforms (its
  Layers 4 and 5).

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`2e824fb`, states the targets of this roadmap for real symmetric matrices with admitted proofs.
It proves without `sorry`: in `SFMAT/Spherical/Basic.lean`, sphericalMean_one (`φ_s(I) = 1`) and
sphericalMean_natCast (`φ_κ = Φ_κ` at natural exponents, 1.1); in
`SFMAT/Spherical/Polynomials.lean`, spherical_rectangle (`Φ_κ = det^N` for the rectangular
partition `κ = (N, …, N)`); in `SFMAT/Zonal/Basic.lean`, the spherical polynomial at the
identity, at zero and for the one-box partition `(1)`, and the zonal polynomial at the identity
(zonal_one) and for `(1)`; and in `SFMAT/Basic/Parameters.lean`, partitionPochhammer_update_succ,
the box rule `[a]_(κ+eᵢ) = [a]_κ (a − θ i + κᵢ)` of the shifted factorial.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `a598bd8b`,
proves in `DLMF/MatrixArgument/`, for real symmetric matrices and without `sorry`:

- `Zonal.lean`: the zonal polynomial as an orthogonal average of products of leading minors, its
  symmetric-polynomial form in the eigenvalues (the polynomial part of 4.1), homogeneity, the
  value at `m = 1`, the bound `|Z_κ(T)| ≤ Z_κ(I) ‖T‖^|κ|` (3.3), the Laplace integral at `Y = I`
  and the beta integral with positive definite `Y` (5.4, 5.5 in special cases).
- `Zonal/MeanValue.lean`: the averaging identity with `S` positive definite and `T` symmetric
  (5.1 for `𝕜 = ℝ`).
- `Zonal/Beta.lean`: the beta integral in the symmetrized form.

Its trace sum is admitted. Neither project proves anything about the complex Hermitian case, the
product formula, the spherical transform, the Laplace–Beltrami operator, the binomial
coefficients or the branching rule.

## References

The locators refer to these editions; page numbers are printed page numbers.

- J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford Mathematical Monographs, Oxford
  University Press, 1994.
- P. J. Forrester, *Log-Gases and Random Matrices*, London Mathematical Society Monographs 34,
  Princeton University Press, 2010.
- K. I. Gross and D. St. P. Richards, Special functions of matrix argument. I: Algebraic
  induction, zonal polynomials, and hypergeometric functions, *Transactions of the American
  Mathematical Society* 301 (1987), 781–811.
- P. Koev and A. Edelman, The efficient evaluation of the hypergeometric function of a matrix
  argument, *Mathematics of Computation* 75 (2006), 833–846.
- R. J. Muirhead, *Aspects of Multivariate Statistical Theory*, Wiley, 1982.
- A. Takemura, *Zonal Polynomials*, IMS Lecture Notes–Monograph Series 4, Institute of
  Mathematical Statistics, 1984.

[GammaBeta]: ../GammaBetaAndLaplaceIntegralsOnMatrixCones/README.md
