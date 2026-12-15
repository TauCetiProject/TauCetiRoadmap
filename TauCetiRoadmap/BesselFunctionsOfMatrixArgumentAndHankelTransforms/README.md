# Roadmap: Special Functions of Matrix Argument: Bessel Functions and Hankel Transforms

**Summary.** For real symmetric and complex Hermitian `m × m` matrices, both fields at once with
`θ = 1/2` or `1`, `r = θ(m − 1)` and `h = 1 + r`, this roadmap builds the Bessel functions of
matrix argument and the Hankel transform on the cone of positive definite matrices. The Bessel
function of the first kind `𝒥_b(X) = ₀F₁(; b; −X)` and its modified form `𝓘_b(X) = ₀F₁(; b; X)`
are entire, and as functions of the eigenvalues they solve a system of second-order partial
differential equations. Their Laplace transform is `Δ(S)^(−b) etr(∓S⁻¹ Y)` against the Riesz
measure `R_b(dX) = Δ(X)^(b−h) dX/Γ_m(b)`; they satisfy Sonine's integral, which raises the index
by a beta average; and at the indices `b = lθ`, `l ≥ m`, they are the characteristic functions of
the uniform frames of `l × m` matrices, so that `|𝒥_b| ≤ 1` on the closed cone for `b ≥ θ(2m − 1)`.
The Bessel function of the second kind `𝒦_ν(X) = ∫ etr(−T − X T⁻¹) Δ(T)^ν d_*T` is entire in `ν`,
satisfies `𝒦_ν = Δ^ν 𝒦_(−ν)`, absorbs a second scale and has Mellin transform `Γ_m(s) Γ_m(s + ν)`.
For `b > r` the Hankel transform with kernel `𝒥_b(X^(1/2) Y X^(1/2))` is a unitary involution of
`L²(R_b)`, and at `b = lθ` it is the Fourier transform of functions of `Aᴴ A` on `l × m` matrices.
The Laguerre polynomials `L^b_κ` of matrix argument, defined as Hankel transforms of
`etr(−Y) Φ_κ(Y)`, are finite sums of spherical polynomials with generalized binomial coefficients;
they have an explicit Laplace transform, are orthogonal for the weight `etr(−X) R_b(dX)` with
norms `|κ|! [b]_κ/C_κ(I)` and complete among invariant functions, have a generating function, give
the eigenfunctions `etr(−X) L^b_κ(2X)` of the Hankel transform with eigenvalues `(−1)^|κ|`, and
reduce to `₁F₁(−N; b; ·)` at rectangular partitions.

The roadmap is a synthesis of several sources: Herz for the Bessel functions, their Laplace and
Sonine integrals, the Hankel transform and the Laguerre polynomials as its eigenfunctions,
Faraut and Korányi for the symmetric-cone forms, the system of differential equations, the
frames, the second kind and the Hankel theorems, Muirhead for the Laguerre polynomials of real
symmetric matrices, and Terras for the second kind with two scales. It takes the hypergeometric
series with its Laplace and beta recurrences from HypergeometricFunctionsOfMatrixArgument, the
zonal polynomials with their binomial coefficients and Laplace integrals from
ZonalPolynomialsOfMatrixArgument, and the gamma integral, polar coordinates and Laplace uniqueness
of the cone from GammaBetaAndLaplaceIntegralsOnMatrixCones; at `m = 1` the functions are those of
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md). The supplier contracts list the
other suppliers.

## How to read the build

Layer 1 defines the first-kind functions `𝒥_b` and `𝓘_b` and proves their system of differential
equations. Layer 2 gives their integral representations: the Laplace characterization, Sonine's
integral, the frame integrals and the bound `|𝒥_b| ≤ 1`. Layer 3 is the second kind: convergence,
holomorphy in the index and reflection, two scales and the Mellin transform. Layer 4 is the Hankel
transform: the unitary involution of `L²(R_b)` and the Fourier transform of functions of `Aᴴ A`.
Layer 5 is the Laguerre polynomials: definition and finite expansion, Laplace image,
orthogonality and completeness, generating function, Hankel eigenfunctions and rectangular
partitions.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field and carrier.** `𝕜` is `ℝ` or `ℂ` through `[RCLike 𝕜]`, `θ = d/2` is `theta 𝕜`. The
  carrier `Herm 𝕜 m`, the identity `idH`, the cone `posCone`, the determinant `hdet`, the power
  `detPow`, the pairing `pairing`, the measures `coordVolume` (`dX`) and `invMeasure`
  (`d_*X = Δ(X)^(−h) dX`), the inverse `hermInv`, the exponent `dimDivRank` (`h`) and the gamma
  function `coneGamma` (`Γ_m`), with their dependencies `theta`, `coneDim`, `leadingMinor` and
  `coneGammaVec`, and the frame `frameEmbedding` (the first `m` columns of `I_l`), are those of
  GammaBetaAndLaplaceIntegralsOnMatrixCones (its *Conventions* and §3.5), copied verbatim into
  `Suggested.lean`. `Δ(X)^a` is `detPow X a`, through the real logarithm of `Δ(X)`, and is used only
  at positive definite matrices. `r = θ(m − 1)` throughout. `tr X` is `pairing (idH 𝕜 m) X` and
  `etr(X) = exp(tr X)`; in Lean the exponentials are written out.
- **Zonal polynomials.** `shapes`, `shapesUpTo`, `shiftedFactorial θ a κ = [a]_κ`, `zonalAtOne`
  (`C_κ(I)`), `jackParam`, `sqrtConj X Y = X^(1/2) Y X^(1/2)`, `sphericalPoly κ X = Φ_κ(X)` and
  `zonal 𝕜 κ X = C_κ(X) = C_κ(I) Φ_κ(X)`, with their dependencies, are those of
  ZonalPolynomialsOfMatrixArgument (its *Conventions*), copied verbatim. A partition `κ` is an
  antitone `κ : Fin m → ℕ`, and `|κ| = Σ κᵢ`.
- **Series.** `Admissible θ m B`, `hgWeight`, `SpecBound X ρ` (`−ρ I ≤ X ≤ ρ I`), `pfqTerm` and
  `pfq 𝕜 A B X` are those of HypergeometricFunctionsOfMatrixArgument (its *Conventions*), copied
  verbatim; parameters are multisets of complex numbers.
- **Riesz densities and Gram matrices.** `rieszDensity a X = Δ(X)^(a−h)/Γ_m(a)` on the cone and `0`
  off it, and `gramH A = Aᴴ A`, are those of RieszDistributionsAndFractionalIntegralsOnMatrixCones
  (§2.1 and §5.1), copied verbatim. `rieszMeasure 𝕜 m b` is `R_b(dX) = Δ(X)^(b−h) dX/Γ_m(b)` for
  real `b`, the measure with density `rieszDensity b` against `coordVolume`; for `b > r` it is
  locally finite and `Γ_m(b) > 0`. In terms of `d_*X`, `R_b(dX) = Δ(X)^b d_*X/Γ_m(b)`.
- **The first kind.** `besselJ 𝕜 b X = 𝒥_b(X)` is `pfq 𝕜 0 {b} (−X)` and `besselI 𝕜 b X = 𝓘_b(X)`
  is `pfq 𝕜 0 {b} X`, for complex `b`; they are read for admissible `b`, where the series converges
  absolutely at every self-adjoint `X` (HypergeometricFunctionsOfMatrixArgument §2.1), and every
  real `b > r` is admissible. The order convention of Herz is `A_ν(X) = 𝒥_(ν+h)(X)/Γ_m(ν + h)`.
- **The Bessel operators.** `coordDeriv f i x` is the derivative of `t ↦ f (Function.update x i t)`
  at `xᵢ`, copied verbatim from GaussAndConfluentFunctionsOfMatrixArgument (its *Conventions*,
  §4.2). `besselOp θ b f x i` is the left side of the `i`-th equation of §1.2; its quotients by
  `xᵢ − xⱼ` are evaluated only at injective `x`. Eigenvalue functions are composed with
  `TauCeti.selfAdjointDiagonal`, the diagonal matrix of a real vector.
- **The second kind.** `besselK 𝕜 ν X = 𝒦_ν(X)` is the integral of §3.1 against `invMeasure`,
  read for `X > 0`. The `𝒦_ν` of this roadmap puts `X` on the inverse; the second-kind function
  `B_δ` of Herz is `𝒦_(−δ)`, through `T ↦ T⁻¹`.
- **The Hankel transform.** `hankel 𝕜 b f Y` is the integral `∫ 𝒥_b(X^(1/2) Y X^(1/2)) f(X) R_b(dX)`
  for real `b`, and the unitary transform of §4.1 is its `L²` extension. `Lp ℂ 2 μ` is Mathlib's
  `MeasureTheory.Lp`, and `MeasureTheory.MemLp.toLp` its constructor.
- **Laguerre polynomials.** `laguerre 𝕜 b κ X = L^b_κ(X)` is the integral of §5.1, for real
  `b > r`; it is a polynomial in the normalization of Faraut and Korányi (`L^b_κ(0) = [b]_κ`, top
  homogeneous part `(−1)^|κ| Φ_κ`). Muirhead's `L^γ_κ` is `C_κ(I) L^(γ+h)_κ` at `θ = 1/2`.
  `laguerreFn 𝕜 b κ X = etr(−X) L^b_κ(2X)` and `laguerreWeight 𝕜 m b` is `etr(−X) R_b(dX)`, a
  probability measure for `b > r`. The generalized binomial coefficients of `κ` are a family `c`
  with `Φ_κ(I + X) = Σ_(|σ|≤|κ|) c_σ Φ_σ(X)` (ZonalPolynomialsOfMatrixArgument §5.2); theorems
  quantify over every such family, so that no definition chooses one.
- **Junk values.** Every Bochner integral is evaluated with an integrability conjunct or under
  hypotheses for which an earlier headline proves integrability. `besselK` at `X` outside the cone,
  `hankel` of a function for which the integral diverges and `laguerre` for `b ≤ r` are junk values
  that no headline evaluates.
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here; it is not an exhaustive acceptance test, and the headlines stated
  in prose are targets of the same standing. All but one of these are corollaries, scalar cases or
  comparisons. The exception is the Fischer norms (5.3), a theorem that is not stated in Lean
  because the Fischer pairing on polynomial functions of `Herm 𝕜 m` is defined neither in Mathlib,
  nor in Tau Ceti, nor by a supplier.

## Layer 1: the first kind

### 1.1 Definitions, rank one and the scalar case

The functions `besselJ` and `besselI` are defined in *Conventions*. The headlines of this section
are corollaries of the suppliers, stated in prose.

- **Continuity and analyticity** (prose): for admissible `b`, `𝒥_b` and `𝓘_b` are continuous on all
  of `Herm 𝕜 m`, real-analytic as functions of the eigenvalues, and `𝒥_b(0) = 𝓘_b(0) = 1` (Herz, p.
  486, for real symmetric matrices; Faraut–Korányi, §XV.2, p. 320).
- **Rank one** (prose): `𝒥_b(diag(x, 0, …, 0)) = ₀F₁(; b; −x)`, the scalar function, for every real
  `x` and every `b` that is not a nonpositive integer.
- **The scalar case** (prose): for `m = 1`, `x > 0` and complex `b` not in `{0, −1, −2, …}`,
  `𝒥_b(x) = Γ(b) x^((1−b)/2) J_(b−1)(2√x)` and
  `𝓘_b(x) = Γ(b) x^((1−b)/2) I_(b−1)(2√x)` (Faraut–Korányi, §XV.2, p. 320, with `𝒥_(ν+1)`).

*Proof route.* Continuity and analyticity: HypergeometricFunctionsOfMatrixArgument §2.1 with no
upper parameter, and GaussAndConfluentFunctionsOfMatrixArgument §4.1 for the eigenvalue function.
Rank one: HypergeometricFunctionsOfMatrixArgument §2.3. The scalar case: Mathlib's
`Complex.besselJ` is `(x/2)^a` times `Complex.regularizedHGFun 0 {a + 1}` at `−(x/2)²`, so at
`a = b − 1`, argument `2√x`, it is `x^((b−1)/2) ₀F₁(; b; −x)/Γ(b)`, and multiplying by `Γ(b)`
recovers `₀F₁` exactly when `Γ(b)` is not Mathlib's value `0` at a pole; Tau Ceti's
`Complex.besselI` is the same with `+(x/2)²`.

*Needs:* HypergeometricFunctionsOfMatrixArgument §§2.1, 2.3;
GaussAndConfluentFunctionsOfMatrixArgument §4.1; Mathlib `Complex.besselJ`,
`Complex.regularizedHGFun`; Tau Ceti `Complex.besselI`.

**Checks.**
- `m = 1`: `𝒥_1.7(2.3) = 0.117401510779` and `𝓘_1.7(2.3) = 3.06445482647`, both equal to the
  Bessel forms `Γ(1.7) 2.3^(−0.35) J_0.7(2√2.3)` and `Γ(1.7) 2.3^(−0.35) I_0.7(2√2.3)`; at
  `(b, x) = (0.4, 5.1)` both ways `−0.0363694091945` and `61.2747498154`, at `(3.25, 0.6)` both ways
  `0.827931564695` and `1.19815561785`.
- `m = 1`, complex parameter: `𝓘_b(2.3)` at `b = 1.7 + 0.6i` is `2.74412479950 − 0.787678636207i`
  both as the series and as `Γ(b) 2.3^((1−b)/2) I_(b−1)(2√2.3)`.
- Rank one, `m = 2`, both fields: `𝒥_1.7(diag(2.3, 0)) = 0.117401510779 = ₀F₁(; 1.7; −2.3)` and
  `𝒥_2.4(diag(6, 0)) = −0.0641025856828 = ₀F₁(; 2.4; −6)`.
- `𝒥_b(0) = 1` and `𝓘_b(0) = 1`: the degree-zero term of the series.
- The excluded parameters: at `b = 0` and `b = −1` the Lean series gives `𝒥_0(2.3) = 1` and
  `𝒥_(−1)(2.3) = 3.3` (the terms with `[b]_κ = 0` have weight `0`), while the Bessel form is `0`
  through Mathlib's `Γ(0) = Γ(−1) = 0`; at `b = 0.5` both are `−0.99412587462`.
- Negative control: at rank two `𝒥_1.7(diag(2.3, 0.9))` is `0.109285934166` (`ℝ`) and
  `0.218379583144` (`ℂ`), not the product `0.0648057781193` of the scalar values at the eigenvalues,
  which a reading of `𝒥_b` as a product over eigenvalues would give.

### 1.2 The Bessel system

The `i`-th Bessel operator, at `x` with distinct entries, is
`xᵢ fᵢᵢ + (b − r) fᵢ + θ Σ_(j≠i) (xᵢ fᵢ − xⱼ fⱼ)/(xᵢ − xⱼ)`; `besselOp θ b f x i` is this
expression.

- **The Bessel system** (`bessel_system`): for admissible `b`, the eigenvalue function
  `x ↦ 𝒥_b(diag(x))` satisfies `besselOp θ b f x i = −f(x)` and `x ↦ 𝓘_b(diag(x))` satisfies
  `besselOp θ b f x i = f(x)`, at every injective `x : Fin m → ℝ` and every `i` (Faraut–Korányi,
  Theorem XV.2.6, p. 326, for the system on the whole carrier, with its radial part in
  Theorem XV.2.7, p. 327, and the eigenvalue form in Corollary XV.2.8, p. 329).

*Proof route.* Confluence of the confluent system. For real `t > 0` put
`f_t(x) = ₁F₁(t; b; −x/t)`; by GaussAndConfluentFunctionsOfMatrixArgument §4.3 at `a = t`, `c = b`
and the chain rule, `f_t` satisfies
`xᵢ ∂ᵢᵢf_t + (b − r) ∂ᵢf_t + xᵢ ∂ᵢf_t/t + θ Σ_(j≠i) (xᵢ ∂ᵢf_t − xⱼ ∂ⱼf_t)/(xᵢ − xⱼ) = −f_t`. As
`t → ∞`, `f_t → 𝒥_b ∘ diag` locally uniformly (HypergeometricFunctionsOfMatrixArgument §4.4 with
`A = ∅`, `B = {b}`), with first and second derivatives: the same domination holds on complex
polydiscs of the eigenvalues, and Cauchy estimates (`TendstoLocallyUniformlyOn.deriv`, one
coordinate at a time) pass the limit to the derivatives. The term `xᵢ ∂ᵢf_t/t` tends to `0`. For
`𝓘_b` take `f_t(x) = ₁F₁(t; b; x/t)`, which turns `−f_t` into `+f_t` and `+xᵢ ∂ᵢf_t/t` into
`−xᵢ ∂ᵢf_t/t`.

*Needs:* 1.1; GaussAndConfluentFunctionsOfMatrixArgument §§4.1, 4.3;
HypergeometricFunctionsOfMatrixArgument §4.4; Mathlib `TendstoLocallyUniformlyOn.deriv`.

**Checks.**
- `m = 2`, `x = (1.3, 0.4)`, numerical derivatives (40 digits) of the series through degree 60:
  at `b = 1.7` and `b = 0.9 + 0.6i`, for `𝒥_b` and `𝓘_b`, the residuals are at most `1.5e−16`
  (`ℝ`, where the constants `C_κ(I)` enter in double precision) and `1.3e−32` (`ℂ`).
- Negative control: the coefficient `b` in place of `b − r` (the scalar coefficient) leaves the
  residual `0.132802` (`ℝ`) and `0.245411` (`ℂ`) for `𝒥_1.7`.
- `m = 1`: the system is `x f'' + b f' = ∓f`, the equation of `₀F₁(; b; ∓x)`.

## Layer 2: integral representations

### 2.1 The Laplace characterization

- **Laplace transform** (`laplace_besselJ`): for `Re b > r`, `S > 0` and every self-adjoint `Y`,
  `∫ etr(−S X) Δ(X)^b 𝒥_b(X^(1/2) Y X^(1/2)) d_*X` converges absolutely and equals
  `Γ_m(b) Δ(S)^(−b) etr(−S⁻¹ Y)`, and the same holds for `𝓘_b` with `etr(S⁻¹ Y)` (Herz, (2.5), p.
  486, for real symmetric matrices, with `Γ_m(b) A_(b−h)`; Faraut–Korányi, Proposition XV.2.1, p.
  321). For real `b > r` it reads
  `∫ etr(−S X) 𝒥_b(X^(1/2) Y X^(1/2)) R_b(dX) = Δ(S)^(−b) etr(−S⁻¹ Y)`.
- **Uniqueness of the kernel** (prose): for `Y ≥ 0` and real `b > r`, a continuous function `g` on
  the cone with `etr(−S X) g(X)` integrable against `R_b` for all `S > 0` and the same Laplace
  transform is `X ↦ 𝒥_b(X^(1/2) Y X^(1/2))` (Herz, p. 486).

The Laplace characterization carries a Lean name although it composes three supplier statements:
Herz takes it as the defining property of the Bessel function, and 2.3, 4.1, 5.1 and 5.5 all start
from it.

*Proof route.* HypergeometricFunctionsOfMatrixArgument §4.1 with `A = ∅`, `B = {b}`, `a = b` and
argument `−Y` (for `𝒥_b`; `sqrtConj X (−Y) = −sqrtConj X Y`), in its case `p < q`, which allows
every self-adjoint `Y`; its integrability conjunct is the first conclusion. The value is
`Γ_m(b) Δ(S)^(−b) pFq(b; b; ∓S^(−1/2) Y S^(−1/2))`; the common parameter cancels
(HypergeometricFunctionsOfMatrixArgument §1.2, admissible `b`), and
`₀F₀(Z) = etr(Z)` (HypergeometricFunctionsOfMatrixArgument §2.2) with
`tr(S^(−1/2) Y S^(−1/2)) = tr(S⁻¹ Y)`. Uniqueness: GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1
gives equality almost everywhere, and continuity of both functions everywhere on the cone.

*Needs:* 1.1; HypergeometricFunctionsOfMatrixArgument §§1.2, 2.2, 4.1;
GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1.

**Checks.**
- `m = 1`: `∫₀^∞ e^(−s x) ₀F₁(; b; −x y) x^(b−1) dx/Γ(b) = s^(−b) e^(−y/s)`: at
  `(b, s, y) = (0.7, 1.3, 2.0)` both sides are `0.1786875510`, at `(2.5, 0.8, 5.0)` both are
  `0.0033723646`.
- `m = 2`, `b = 2.3`, `S = [[1.5, 0.3], [0.3, 1]]` (`ℝ`) or `[[1.5, 0.3i], [−0.3i, 1]]` (`ℂ`),
  indefinite `Y = [[0.8, 0.2], [0.2, −1.1]]` (`ℝ`) or `[[0.8, 0.2 − 0.1i], [0.2 + 0.1i, −1.1]]`
  (`ℂ`), `200000` samples of the law `etr(−S X) R_b(dX)/Δ(S)^(−b)` (Bartlett decomposition):
  the mean of `𝒥_b(X^(1/2) Y X^(1/2))` is `1.98952 ± 0.00457` against `etr(−S⁻¹ Y) = 1.98962`
  (`ℝ`) and `1.75090 ± 0.00378` against `1.75117` (`ℂ`); the mean of `𝓘_b` is
  `0.50265 ± 0.00115` against `0.50261` (`ℝ`) and `0.57109 ± 0.00127` against `0.57105` (`ℂ`).
- Negative control: `etr(−S Y)` in place of `etr(−S⁻¹ Y)` is `0.80252` (`ℝ`) and `0.96079` (`ℂ`).

### 2.2 Sonine's integral

- **Sonine's integral** (`sonine`): for `Re b, Re u > r` and every self-adjoint `Y`, the integral
  `∫_(0<U<I) Δ(U)^(b−h) Δ(I − U)^(u−h) 𝒥_b(U^(1/2) Y U^(1/2)) dU` converges absolutely, and
  `𝒥_(b+u)(Y)` is `Γ_m(b + u)/(Γ_m(b) Γ_m(u))` times it; the same holds for `𝓘` (Herz, (2.6′),
  p. 487, for real symmetric matrices).

For real `b, u > r` the formula is an average over a probability measure, the matrix beta law: its
case `Y = 0` says that the total mass is `1`.

*Proof route.* HypergeometricFunctionsOfMatrixArgument §4.2 with `A = ∅`, `B = {b}`, Euler
parameters `a = b` and `u`, at `∓Y`, gives `pFq(b; b + u, b; ∓Y)` times `Γ_m(b) Γ_m(u)/Γ_m(b + u)`,
with absolute convergence; cancel the common parameter `b` (HypergeometricFunctionsOfMatrixArgument
§1.2).

*Needs:* 1.1; HypergeometricFunctionsOfMatrixArgument §§1.2, 4.2.

**Checks.**
- `m = 2`, `b = 1.6`, `u = 1.4`, `Y = [[2.5, 0.7], [0.7, 1.2]]` (`ℝ`) or with `0.7i` (`ℂ`),
  `200000` samples of the matrix beta law `U = (W₁ + W₂)^(−1/2) W₁ (W₁ + W₂)^(−1/2)`: the mean of
  `𝒥_b(U^(1/2) Y U^(1/2))` is `0.25461 ± 0.00038` against `𝒥_3(Y) = 0.25437` (`ℝ`) and
  `0.26408 ± 0.00033` against `0.26409` (`ℂ`); for `𝓘`, `3.13760 ± 0.00241` against `3.13876` (`ℝ`)
  and `3.18161 ± 0.00243` against `3.18164` (`ℂ`).
- Negative control: `𝒥_b(Y)` itself is `0.04676` (`ℝ`) and `0.20070` (`ℂ`).
- `m = 1`: Sonine's first finite integral for `J`.

### 2.3 Frames and the bound

For `l ≥ m` let `E` be the first `m` columns of `I_l` (`frameEmbedding`). Under the Haar
probability of `U(l)` (`O(l)` for `𝕜 = ℝ`), `Q = U E` is uniform on the frames `Qᴴ Q = I_m`.

- **Frame integrals** (`integral_exp_frame`): for `l ≥ m` and `A ∈ 𝕜^(l×m)`,
  `∫ exp(i Re tr(Aᴴ U E)) dU = 𝒥_(lθ)(Aᴴ A/4)` and `∫ exp(Re tr(Aᴴ U E)) dU = 𝓘_(lθ)(Aᴴ A/4)`
  (Faraut–Korányi, Proposition XVI.2.3, p. 354, with `N = d l m`, `ν = N/(2m) = lθ`; Herz,
  Theorem 3.4, p. 492, for real matrices).
- **Bound** (`norm_besselJ_le_one`): `|𝒥_b(X)| ≤ 1` for every `X ≥ 0` if `b = lθ` with `l ≥ m`, or
  `b` is real with `b ≥ θ(2m − 1)`. This is an adaptation: the sources state the frame integral,
  and the range `b > θ(2m − 1)` follows from Sonine's integral.

*Proof route.* Frames: for `S > 0`, integrate `exp(−tr(Aᴴ A S)) exp(i Re tr(Aᴴ B))` over `𝕜^(l×m)`
in two ways. Directly it is a Gaussian integral, `π^(θ l m) Δ(S)^(−lθ) etr(−S⁻¹ Bᴴ B/4)`: Mathlib's
`GaussianFourier.integral_cexp_neg_mul_sq_norm_add` on `𝕜^(l×m)` with the inner product
`Re tr(Aᴴ B)`, after the linear substitution `A ↦ A S^(−1/2)`, whose Jacobian is `Δ(S)^(−lθ)`. In
the polar coordinates `A = U E X^(1/2)` of GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 it is
`π^(θ l m)/Γ_m(lθ) ∫ etr(−S X) Δ(X)^(lθ−h) J(X^(1/2) Bᴴ B X^(1/2)) dX` with
`J(Z) = ∫ exp(i Re tr(Aᴴ U E)) dU` at `Aᴴ A = Z`, which depends only on `Aᴴ A` by invariance of the
Haar measure under `U ↦ V U` (and `A ↦ V A`). By 2.1 the function
`X ↦ 𝒥_(lθ)(X^(1/2) Bᴴ B X^(1/2)/4)` has the same Laplace transform, and both are continuous, so
they agree on the cone (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1); `X = I` gives
`J(Bᴴ B) = 𝒥_(lθ)(Bᴴ B/4)`. The modified integral follows by continuation in a scalar factor:
`t ↦ ∫ exp(t Re tr(Aᴴ U E)) dU` and `t ↦ 𝓘_(lθ)(t² Aᴴ A/4)` are entire in `t` (the frame is compact)
and agree on `iℝ`. Bound: at `b = lθ` every `X ≥ 0` is `Aᴴ A/4` with `A = E (4X)^(1/2)`, and
`|exp(i·real)| = 1` (`MeasureTheory.norm_integral_le_integral_norm`). For real `b > θ(2m − 1)` write
`b = mθ + u` with `u > r`; Sonine's integral (2.2) with indices `mθ` and `u` is an average over a
probability measure of `𝒥_(mθ)(U^(1/2) X U^(1/2))`, each of modulus at most `1`; `b = θ(2m − 1)` is
the case `l = 2m − 1`.

*Needs:* 2.1, 2.2; GammaBetaAndLaplaceIntegralsOnMatrixCones §§3.5, 4.1;
RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1 (`gramH`); Tau Ceti `TauCeti.haarProb`;
Mathlib `MeasureTheory.norm_integral_le_integral_norm`,
`GaussianFourier.integral_cexp_neg_mul_sq_norm_add`.

**Checks.**
- `m = 2`, `100000` Haar samples, `A` the first `l` rows of `[[1.1, −0.4], [0.3, 0.9], [−0.7, 0.5]]`
  (`ℝ`) or of `[[1.1 + 0.2i, −0.4i], [0.3, 0.9 − 0.3i], [−0.7i, 0.5]]` (`ℂ`); real part of the mean
  of `exp(i Re tr(Aᴴ U E))` against `𝒥_(lθ)(Aᴴ A/4)`, and the mean of `exp(Re tr(Aᴴ U E))` against
  `𝓘_(lθ)(Aᴴ A/4)`:
  - `ℝ`, `l = 2`: `0.57163 ± 0.00178` against `0.57169`; `1.74143 ± 0.00664` against `1.74611`;
  - `ℝ`, `l = 3`: `0.59465 ± 0.00142` against `0.59428`; `1.62083 ± 0.00561` against `1.62223`;
  - `ℂ`, `l = 2`: `0.73742 ± 0.00101` against `0.73842`; `1.34570 ± 0.00362` against `1.34488`;
  - `ℂ`, `l = 3`: `0.76831 ± 0.00089` against `0.76789`; `1.29728 ± 0.00324` against `1.29582`;
  - the imaginary parts are within two standard errors of `0`.
- `m = 1`, `𝕜 = ℝ`, `l = 2`: the average of `exp(i a·u)` over the unit circle is
  `J_0(|a|) = 𝒥_1(|a|²/4)`; `𝕜 = ℂ`, `l = 1`: the average of `exp(i Re(ā u))` over `|u| = 1` is
  again `J_0(|a|)`, with `lθ = 1`.
- Bound: on the grid `0 ≤ x₂ ≤ x₁ ≤ 30`, step `0.25`, `max |𝒥_b(diag(x))|` is `1.000000`, attained
  at `x = 0`, for `b = 1.5, 2.2` (`ℝ`, range `b ≥ 3/2`), `b = 1 = lθ` at `l = 2` (`ℝ`), and
  `b = 3, 3.5` (`ℂ`, range `b ≥ 3`), `b = 2 = lθ` at `l = 2` (`ℂ`).
- Negative controls: without the factor `1/4` the frame value is `0.28978`, `0.11016`, `0.29313`,
  `0.33913` in the four cases; the order `l` in place of `lθ` (`ℝ`) gives `0.74927` (`l = 2`) and
  `0.77504` (`l = 3`). Below the range the bound fails: `max |𝒥_0.7(diag(x))| = 5.031964` at
  `(22.25, 22.25)` (`ℝ`), `max |𝒥_1.2(diag(x))| = 3.667260` at `(25.25, 25.25)` (`ℂ`), and at
  `m = 1`, `b = 0.3`, `|₀F₁(; 0.3; −x)|` reaches `2.860598` at `x = 195.5` on `[0, 200]`, step
  `0.25`.

## Layer 3: the second kind

### 3.1 Definition, holomorphy and reflection

`𝒦_ν(X) = ∫_(T>0) etr(−T − X T⁻¹) Δ(T)^ν d_*T` is `besselK 𝕜 ν X`.

- **Convergence and holomorphy** (`integrable_besselK`): for `X > 0` the integral converges
  absolutely for every complex `ν`, and `ν ↦ 𝒦_ν(X)` is entire (Faraut–Korányi,
  Proposition XVI.3.1, p. 356, for the function of two arguments `𝒦_s(x, y)` defined on p. 355;
  Terras, Theorem 1.2.2 (1), pp. 60–61, for real symmetric matrices).
- **Reflection** (`besselK_neg`): `𝒦_ν(X) = Δ(X)^ν 𝒦_(−ν)(X)` for `X > 0` and every `ν`
  (Faraut–Korányi, p. 357; Herz, (5.2), p. 506, as `B_(−δ) = Δ^δ B_δ`).
- **The scalar case** (prose): for `m = 1`, `𝒦_ν(x) = 2 x^(ν/2) K_ν(2√x)`, and in Tau Ceti's
  notation `𝒦_ν(x) = 2 x^(ν/2) Complex.positiveAxisBesselK ν (2√x)` (Faraut–Korányi, p. 357; Terras,
  Example 1.2.1, p. 59).

*Proof route.* Convergence: let `λ > 0` be the smallest eigenvalue of `X`, so that
`tr(X T⁻¹) ≥ λ tr(T⁻¹)`. In the eigenvalues `tⱼ` of `T`, `e^(−λ/tⱼ) ≤ Cₙ tⱼⁿ` for every `n`, so
`etr(−λ T⁻¹) ≤ Cₙ^m Δ(T)ⁿ` and the integrand is dominated by `Cₙ^m etr(−T) Δ(T)^(σ+n)` with
`σ = Re ν`; for `σ + n > r` this is integrable against `d_*T`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1), uniformly for `Re ν` in a compact interval.
Holomorphy: differentiate under the integral (`hasDerivAt_integral_of_dominated_loc_of_deriv_le`);
the derivative brings down `log Δ(T)`, which the same bound absorbs since `|log t| ≤ t + 1/t`.
Reflection: the substitution `T = X^(1/2) T'⁻¹ X^(1/2)` preserves `d_*T`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2, inversion followed by the congruence by `X^(1/2)`),
turns `tr T` into `tr(X T'⁻¹)` and `tr(X T⁻¹)` into `tr T'`, and `Δ(T)^(−ν)` into
`Δ(X)^(−ν) Δ(T')^ν`; so `𝒦_(−ν)(X) = Δ(X)^(−ν) 𝒦_ν(X)`. Scalar case: substitute `t = √x u` in the
one-dimensional integral and compare with Tau Ceti's `Complex.positiveAxisBesselK`, which is
`½ ∫₀^∞ e^(−c(u + 1/u)/2) u^ν du/u` at order `ν` and argument `c = 2√x`.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1; Tau Ceti
`Complex.positiveAxisBesselK`; Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `m = 1`: the integral is `2 x^(ν/2) K_ν(2√x)`: `0.150799247111` at `(ν, x) = (0.8, 1.7)`,
  `0.710673060951` at `(−0.35, 0.4)`, `0.251187111106` at `(2.2, 3.0)`, both ways.
- `m = 2`, `X = diag(0.7, 2.0)`, quadrature in spectral coordinates (normalization checked against
  `Γ_2(2.3)`, `1.9260485581` for `ℝ` and `3.2895294535` for `ℂ`): at `ν = 0.8`,
  `𝒦_ν(X) = 0.0486353477` and `Δ(X)^ν 𝒦_(−ν)(X) = 0.0486353493` (`ℝ`), `0.0583197770` and
  `0.0583197878` (`ℂ`); at `ν = 0.4 + 0.7i`, `0.0302927427 + 0.0101516266i` against
  `0.0302927433 + 0.0101516281i` (`ℝ`).
- Negative control: `Δ(X)^(−ν) 𝒦_(−ν)(X)` is `0.028389` (`ℝ`) and `0.034042` (`ℂ`) at `ν = 0.8`.

### 3.2 Two scales and the Mellin transform

- **Two scales** (`integral_two_scales_besselK`): for `A, B > 0` and every `ν`,
  `∫ etr(−A T − B T⁻¹) Δ(T)^ν d_*T` converges absolutely and equals
  `Δ(A)^(−ν) 𝒦_ν(A^(1/2) B A^(1/2))` (Faraut–Korányi, p. 357, for `𝒦_s(x, y)` with
  `s = (ν, …, ν)`; Herz, p. 506; Terras, (1.61), p. 58, and Exercise 1.2.16, p. 60).
- **Mellin transform** (`mellin_besselK`): for `Re s > r` and `Re(s + ν) > r`,
  `∫ 𝒦_ν(X) Δ(X)^s d_*X` converges absolutely and equals `Γ_m(s) Γ_m(s + ν)`. This is the case of
  Faraut–Korányi, Proposition XVI.3.3, p. 357, at a spherical function that is a power of `Δ`; the
  route below is self-contained.

*Proof route.* Two scales: the congruence `T = A^(−1/2) T' A^(−1/2)` preserves `d_*T`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2), turns `tr(A T)` into `tr T'` and `tr(B T⁻¹)` into
`tr(A^(1/2) B A^(1/2) T'⁻¹)`, and `Δ(T)^ν = Δ(A)^(−ν) Δ(T')^ν`; integrability is 3.1 at
`A^(1/2) B A^(1/2)`. Mellin: the double integral of
`etr(−T − X T⁻¹) Δ(T)^(Re ν) Δ(X)^(Re s)` is finite by Tonelli, integrating `X` first: by
GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3,
`∫ etr(−X T⁻¹) Δ(X)^s d_*X = Γ_m(s) Δ(T)^s`, and then `∫ etr(−T) Δ(T)^(s+ν) d_*T = Γ_m(s + ν)`;
Fubini (`MeasureTheory.integral_integral_swap`) exchanges the order for the complex parameters.

*Needs:* 3.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1, 4.3; Mathlib
`MeasureTheory.integral_integral_swap`.

**Checks.**
- `m = 1`: `∫₀^∞ 2 x^(ν/2) K_ν(2√x) x^(s−1) dx = Γ(s) Γ(s + ν)`: `0.9391903817` at
  `(ν, s) = (0.8, 1.3)`, `1.6862253356` at `(−0.6, 1.1)`, both ways.
- Two scales, `m = 2`, `A = diag(1.3, 0.6)`, `B = diag(0.5, 1.7)`, `ν = 0.65`, quadrature with the
  angle coupling the two scales: `0.1297240647` against `0.1297241016` (`ℝ`) and `0.1748511452`
  against `0.1748512983` (`ℂ`).
- Mellin, `m = 2`, nested spectral quadrature: `3.55000316` against `Γ_2(1.6) Γ_2(2.5) = 3.55000336`
  (`ℝ`, `ν = 0.9`), and `78.5643` against
  `Γ_2(2.2) Γ_2(3.8) = 78.5754` (`ℂ`, `ν = 1.6 > r`, where `𝒦_ν` is bounded on the cone).
- Negative controls: `Δ(A)^ν` in place of `Δ(A)^(−ν)` gives `0.093917` (`ℝ`) and `0.126588` (`ℂ`);
  the scalar `Γ(s) Γ(s + ν)` in place of `Γ_2(s) Γ_2(s + ν)` is `1.187786` at `(ν, s) = (0.9, 1.6)`.

## Layer 4: the Hankel transform

### 4.1 The unitary involution

- **The Hankel transform** (`exists_hankel`): for real `b > r` there is a linear isometric
  equivalence `U` of `L²(R_b)` with `U ∘ U = id`, which maps the class of `X ↦ etr(−S X)` to that of
  `Y ↦ Δ(S)^(−b) etr(−S⁻¹ Y)` for every `S > 0`, and which agrees almost everywhere with the
  Hankel integral `hankel 𝕜 b f` on every continuous `f` with compact support (Herz, Theorem 3.1,
  p. 490, and Theorem 3.2, p. 491, for real symmetric matrices and all `b > r`; Faraut–Korányi,
  Theorem XV.4.1, p. 341, for `b > 2r + 1`).
- **Symmetry of the kernel** (prose): `𝒥_b(X^(1/2) Y X^(1/2)) = 𝒥_b(Y^(1/2) X Y^(1/2))` for
  `X, Y ≥ 0` (Faraut–Korányi, Theorem XV.4.1, p. 341).

*Proof route.* Herz's route, which uses only 2.1 and is the same for both fields. The exponentials
`e_S(X) = etr(−S X)`, `S > 0`, lie in `L²(R_b)` with
`⟨e_S, e_T⟩ = Δ(S + T)^(−b)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3), and they span a
dense subspace: a function orthogonal to all of them has vanishing Laplace transform on the cone,
hence vanishes (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1). Define `U e_S = Δ(S)^(−b) e_(S⁻¹)`
on finite combinations; by the determinant identity
`Δ(S)Δ(T)Δ(S⁻¹ + T⁻¹) = Δ(S + T)` it preserves inner products, so it is well defined and extends
(`ContinuousLinearMap.extend`) to an isometry of `L²(R_b)`; `U² = id` on the exponentials, hence
everywhere, so `U` is onto. For `f` continuous with compact support, the Hankel integral is
absolutely convergent and grows at most like `e^(c √‖Y‖)` (the series bound of
HypergeometricFunctionsOfMatrixArgument §2.1 with Zonal's bound §3.3 gives `|𝒥_b(Z)| ≤ e^(c √‖Z‖)`),
which suffices for Fubini against `etr(−T Y)`;
Fubini and 2.1 show that its Laplace transform is `Δ(Z)^(−b) Lf(Z⁻¹)`, the same as that of `U f`
(computed by pairing with exponentials), so they agree almost everywhere. Symmetry of the kernel:
ZonalPolynomialsOfMatrixArgument §4.4 term by term.

*Needs:* 2.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§4.1, 4.3;
HypergeometricFunctionsOfMatrixArgument §2.1; ZonalPolynomialsOfMatrixArgument §§3.3, 4.4; Mathlib
`MeasureTheory.Lp`, `MeasureTheory.MemLp.toLp`, `ContinuousLinearMap.extend`, `LinearIsometryEquiv`,
`HasCompactSupport`, `MeasureTheory.integral_integral_swap`.

**Checks.**
- `m = 1`: the classical Hankel transform of order `b − 1 > −1`: with `x = ρ²`, `R_b(dx)` and the
  kernel `𝒥_b(x y)` become `2ρ^(2b−1) dρ/Γ(b)` and `Γ(b)(ρ√y)^(1−b) J_(b−1)(2ρ√y)`, the unitary
  involution of SpecialFunctionsMotionGroupsBessel §5.2 after `y = σ²/4`.
- The measure `R_b`: `∫ etr(−X) R_b(dX) = 1` for `b > r`; by quadrature in the eigenvalues,
  `∫ etr(−X) Δ(X)^(b−h) dX = Γ_2(2.3)`, `1.9260485581` (`ℝ`) and
  `3.2895294535` (`ℂ`), to ten digits. At `m = 1`, `R_b(dx) = x^(b−1) dx/Γ(b)` on `(0, ∞)`.
- Negative control for `R_b`: the density `Δ(X)^b/Γ_m(b)` (dropping `−h`) gives total `etr(−X)`
  mass `Γ_2(b + h)/Γ_2(b)`, `11.592` (`ℝ`) and `22.6941` (`ℂ`) at `b = 2.3`, not `1`.
- The exponentials: 2.1 is the integral form of `U e_S = Δ(S)^(−b) e_(S⁻¹)`, checked there.
- Isometry on exponentials: `Δ(S)^(−b) Δ(T)^(−b) Δ(S⁻¹ + T⁻¹)^(−b) = Δ(S + T)^(−b)` at
  `S = diag(1.5, 0.4)`, `T = [[0.7, 0.2], [0.2, 2.1]]`, `b = 1.3`: both sides `0.110065082762`.
- Negative control: the map `e_S ↦ e_(S⁻¹)` without the factor `Δ(S)^(−b)` changes
  `‖e_S‖² = Δ(2S)^(−b)` into `Δ(2S⁻¹)^(−b)`, `0.320424256873` against `0.0849021399581` at
  `S = diag(1.5, 0.4)`.

### 4.2 The Fourier transform of functions of `Aᴴ A`

- **Rectangular Fourier transform** (`fourier_gram`): for `l ≥ m` and `f` with `A ↦ f(Aᴴ A)`
  integrable on `𝕜^(l×m)`, the function `X ↦ f(X) 𝒥_(lθ)(X^(1/2) Bᴴ B X^(1/2)/4)` is
  `R_(lθ)`-integrable and
  `∫ f(Aᴴ A) e^(−i Re tr(Aᴴ B)) dA = π^(θ l m) ∫ f(X) 𝒥_(lθ)(X^(1/2) Bᴴ B X^(1/2)/4) R_(lθ)(dX)`
  (Faraut–Korányi, Proposition XVI.2.5, p. 355; Herz, Theorem 3.4, p. 492, for real matrices).

*Proof route.* Polar coordinates (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5,
`dA = π^(θ l m)/Γ_m(lθ) Δ(X)^(lθ−h) dX dU`) separate the integral; the inner frame integral at
`A = U E X^(1/2)` is `𝒥_(lθ)(X^(1/2) Bᴴ B X^(1/2)/4)` by 2.3 (the sign of the phase is immaterial,
`𝒥_(lθ)` being real on self-adjoint arguments), and `Δ(X)^(lθ−h) dX/Γ_m(lθ) = R_(lθ)(dX)`.
Integrability: `|𝒥_(lθ)| ≤ 1` (2.3) and `∫ |f| dR_(lθ) = π^(−θlm) ∫ |f(Aᴴ A)| dA`.

*Needs:* 2.3; GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5;
RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1.

**Checks.**
- `m = 1`, `𝕜 = ℝ`, `l = 2`: `∫_(ℝ²) f(|a|²) e^(−i a·b) da = 2π ∫₀^∞ f(ρ²) J_0(ρ|b|) ρ dρ`, the
  radial Fourier transform of SpecialFunctionsMotionGroupsBessel §5.3 at `n = 2`.
- `m = l = 2`, `f(X) = etr(−X) tr X`: the left side is the derivative of a Gaussian,
  `π^(N/2) e^(−β)(N/2 − β)` with `N = d l m`, `β = |B|²/4`. With `B = [[0.9, −0.3], [0.4, 0.7]]`
  (`ℝ`) or `[[0.9 + 0.2i, −0.3i], [0.4, 0.7 − 0.1i]]` (`ℂ`) and `200000` samples of the probability
  law `etr(−X) R_(lθ)(dX)`, the right side is `10.79507 ± 0.01024` against `10.80215` (`ℝ`) and
  `234.82065 ± 0.17095` against `235.06296` (`ℂ`).
- Negative control (`ℝ`): the factor `π^(lm)` in place of `π^(θlm)` gives `106.54304`.

## Layer 5: Laguerre polynomials

### 5.1 Definition and finite expansion

For real `b > r` and a partition `κ`,
`L^b_κ(X) = etr(X) ∫ etr(−Y) Φ_κ(Y) 𝒥_b(Y^(1/2) X Y^(1/2)) R_b(dY)`: `etr(−X) L^b_κ(X)` is the
Hankel transform of `etr(−Y) Φ_κ(Y)` (Herz, (4.2), p. 500; Muirhead, Theorem 7.6.4, (9), p. 284,
for real symmetric matrices; Muirhead credits the integral to Constantine).

- **Finite expansion** (`laguerre_eq_sum`): for real `b > r`, every self-adjoint `X` and every
  family `c` of generalized binomial coefficients of `κ`, the integral converges absolutely and
  `L^b_κ(X) = [b]_κ Σ_(|σ|≤|κ|) c_σ (−1)^|σ| Φ_σ(X)/[b]_σ` (Faraut–Korányi, p. 343, where this is
  the definition; Muirhead, Definition 7.6.1, (4), p. 282, with `C_κ(I)` as in *Conventions*).
- **Values** (prose): `L^b_κ` is a polynomial of degree `|κ|` with `L^b_κ(0) = [b]_κ` and top
  homogeneous part `(−1)^|κ| Φ_κ(X)`, a corollary of the expansion.
- **The scalar case** (prose): for `m = 1`, `L^b_(k)(x) = k! L^(b−1)_k(x)` with the classical
  Laguerre polynomial of order `b − 1`, Tau Ceti's `Polynomial.laguerre`.

*Proof route.* Laplace transforms in `X`, on the translated cone `S > I`. On the integral side,
Fubini (the integrand is dominated as in HypergeometricFunctionsOfMatrixArgument §4.1, case
`p < q`), the symmetry of the kernel (4.1) and 2.1 with `S − I` give
`∫ etr(−S X) L^b_κ(X) R_b(dX) = Δ(S − I)^(−b) ∫ etr(−A Y) Φ_κ(Y) R_b(dY)` with
`A = I + (S − I)⁻¹ = S (S − I)⁻¹`. ZonalPolynomialsOfMatrixArgument §5.4,
`∫ etr(−A Y) Φ_κ(Y) R_b(dY) = [b]_κ Δ(A)^(−b) Φ_κ(A⁻¹)`, with `A⁻¹ = I − S⁻¹` and
`Δ(S − I) Δ(A) = Δ(S)`, makes this `[b]_κ Δ(S)^(−b) Φ_κ(I − S⁻¹)`. On the sum side,
ZonalPolynomialsOfMatrixArgument §5.4 term by term gives `[b]_κ Δ(S)^(−b) Σ c_σ Φ_σ(−S⁻¹)`, which is
the same by the defining identity of `c` at `−S⁻¹`. Laplace uniqueness
(GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1, after multiplying both sides by `etr(−X)`) and
continuity give equality on the cone; the integral converges absolutely at every self-adjoint `X`
by the same domination, and both sides are real-analytic in the entries of `X`, which extends the
equality to all of `Herm 𝕜 m`. Values: ZonalPolynomialsOfMatrixArgument §5.2 (`c₀ = 1`, and
`c_σ = δ_(σκ)` in degree `|κ|`) and `Φ_σ(0) = 0` for `σ ≠ 0`. Scalar case: `c_j = binom(k, j)` and
`[b]_(j) = (b)_j` give `k!` times the explicit sum that defines Tau Ceti's `Polynomial.laguerre`.

*Needs:* 2.1, 4.1; ZonalPolynomialsOfMatrixArgument §§5.2, 5.4;
HypergeometricFunctionsOfMatrixArgument §4.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1;
Mathlib `MeasureTheory.integral_integral_swap`; Tau Ceti `Polynomial.laguerre`.

**Checks.**
- Binomial coefficients of `κ = (3, 1)`, exact: `c = 1, 4, 7/3, 11/3, 14/5, 6/5, 1` at
  `σ = (0,0), (1,0), (1,1), (2,0), (2,1), (3,0), (3,1)` (`ℝ`) and `1, 4, 2, 4, 8/3, 4/3, 1` (`ℂ`),
  with degree sums `1, 4, 6, 4, 1`.
- `m = 1`, the integral against `k! L^(b−1)_k`: `−1.0910000000` at `(b, k, x) = (0.6, 3, 1.7)` and
  `6.1100000000` at `(2.5, 2, 0.4)`, both ways.
- `m = 2`, `b = 2.2`, `κ = (2, 1)`, `X = [[0.6, 0.2], [0.2, 1.5]]` (with `0.2 + 0.1i` for `ℂ`),
  Monte Carlo over `etr(−Y) R_b(dY)`: the integral is `1.2676 ± 0.0101` (`400000` samples) and
  `1.2942 ± 0.0071` (a second run, `800000` samples) against the finite sum `1.2895` (`ℝ`), and
  `1.6647 ± 0.0110` against `1.6755` (`ℂ`); at `κ = (1, 0)` (`ℝ`), `1.1511 ± 0.0020` against `1.15`.
- Values: `L^2.2_(2,1)(0) = 11.968 = [2.2]_(2,1)` (`ℝ`) and `8.448` (`ℂ`), top coefficient `−1`.
- Negative control: `𝓘_b` in place of `𝒥_b` gives `2501.3` (`ℝ`) and `1842.6` (`ℂ`); omitting
  `etr(X)` gives `0.1552` (`ℝ`) and `0.2039` (`ℂ`).

### 5.2 The Laplace image

- **Laplace image** (`laplace_laguerre`): for real `b > r` and `S > 0`,
  `∫ etr(−S X) L^b_κ(X) R_b(dX) = [b]_κ Δ(S)^(−b) Φ_κ(I − S⁻¹)` (Muirhead, Theorem 7.6.2, (6),
  pp. 282–283; Herz, (4.3), p. 500; Faraut–Korányi, Proposition XV.4.2, p. 344, in tube
  coordinates).
- **Mean zero** (prose): every `L^b_κ` with `|κ| ≥ 1` has mean `0` for the probability measure
  `etr(−X) R_b(dX)` (the case `S = I`).

*Proof route.* By 5.1, `L^b_κ` is a finite combination of `Φ_σ`; ZonalPolynomialsOfMatrixArgument
§5.4 integrates each, and the binomial identity at `−S⁻¹` sums them, as in 5.1. Mean zero:
`Φ_κ(0) = 0` for `|κ| ≥ 1`.

*Needs:* 5.1; ZonalPolynomialsOfMatrixArgument §§5.2, 5.4.

**Checks.**
- `m = 2`, `b = 1.9`, `κ = (2, 1)`, `S = s I`, quadrature in the eigenvalues: at `s = 1.6`,
  `0.06818958` against `[b]_κ s^(−2b)(1 − 1/s)³ = 0.06818950` (`ℝ`) and `0.04383605` against
  `0.04383611` (`ℂ`); at `s = 0.7`, `−2.35492298` against `−2.35492308` (`ℝ`) and `−1.51387920`
  against `−1.51387912` (`ℂ`).
- `m = 2`, non-scalar `S = [[1.4, 0.25], [0.25, 0.8]]` (`0.25i` for `ℂ`), `400000` samples:
  `0.04824 ± 0.00573` against `0.04178` (`ℝ`) and `0.02193 ± 0.00483` against `0.02686` (`ℂ`).
- `m = 1`: `∫₀^∞ e^(−s x) k! L^(b−1)_k(x) x^(b−1) dx/Γ(b) = (b)_k s^(−b)(1 − 1/s)^k`.
- Negative control: `Φ_κ(I − S)` in place of `Φ_κ(I − S⁻¹)` gives `−0.279304` and `0.807739`
  (`ℝ`, `s = 1.6, 0.7`), `0.10992` (`ℝ`, non-scalar `S`).

### 5.3 Orthogonality and completeness

- **Orthogonality** (`laguerre_orthogonal`): for real `b > r`,
  `∫ L^b_κ L^b_μ etr(−X) R_b(dX) = δ_(κμ) |κ|! [b]_κ/C_κ(I)` (Muirhead, Theorem 7.6.5, (10), p. 285;
  Faraut–Korányi, Corollary XV.4.3 (i), pp. 344–345, with `|κ|!/C_κ(I) = (h)_κ/d_κ`).
- **Fischer norms** (prose): for the Fischer pairing `⟨p, q⟩ = p(∂) q̄` at `0`, with `∂` dual to
  the trace inner product, the spaces `P_κ` of ZonalPolynomialsOfMatrixArgument §3.1 are mutually
  orthogonal, and `⟨Φ_κ, Φ_κ⟩ = |κ|!/C_κ(I)` (Faraut–Korányi, Theorem XI.2.4, pp. 226–227, for the
  orthogonality, and Proposition XI.4.1 (ii), p. 230, in the form `(n/r)_m/d_m`). This is a
  statement about the spherical polynomials of ZonalPolynomialsOfMatrixArgument and belongs with its
  Layer 3, whose route for §3.1 uses the Fischer inner product; it is proved here because no
  supplier states it.
- **Completeness** (`laguerre_complete`): a `K`-invariant `g` in `L²(etr(−X) R_b(dX))` orthogonal
  to every `L^b_κ` vanishes almost everywhere (Herz, Theorem 4.6, p. 502, for real symmetric
  matrices and the Laguerre functions; Faraut–Korányi, Corollary XV.4.3, pp. 344–345).

*Proof route.* Orthogonality: by 5.2 at `S = I + T`, for small self-adjoint `T`,
`F(T) = ∫ etr(−T X) L^b_κ(X) etr(−X) R_b(dX) = [b]_κ Δ(I + T)^(−b) Φ_κ(T (I + T)⁻¹)`, whose Taylor
expansion at `T = 0` starts with `[b]_κ Φ_κ(T)` in degree `|κ|`. For a polynomial `p`,
`∫ p(X) L^b_κ(X) etr(−X) R_b(dX)` is `p(−∂_T) F` at `T = 0`, with `∂_T` dual to the trace pairing.
So `L^b_κ` is orthogonal to every polynomial of degree less than `|κ|`, which by 5.1 includes
`L^b_μ` for `|μ| < |κ|` (and by symmetry the case `|μ| > |κ|`). For `|μ| = |κ|` only the top part
`(−1)^|μ| Φ_μ` of `L^b_μ` contributes, and the value is `[b]_κ Φ_μ(∂) Φ_κ` at `0`, the Fischer
pairing of `Φ_μ` and `Φ_κ`, which the Fischer norms give: `0` for `μ ≠ κ` and `|κ|!/C_κ(I)` for
`μ = κ`. Fischer norms: the transpose of `X ↦ g X gᴴ` for the trace form is `Y ↦ gᴴ Y g`, so
`⟨p(g · gᴴ), q⟩ = ⟨p, q(gᴴ · g)⟩` for every `g ∈ GL(m, 𝕜)`. Hence the orthogonal projection
`T : P_κ → P_μ` commutes with the congruence action of `GL(m, 𝕜)`: for `q ∈ P_μ`, also
`q(gᴴ · g) ∈ P_μ`, and `⟨T(p(g · gᴴ)), q⟩ = ⟨Tp, q(gᴴ · g)⟩ = ⟨(Tp)(g · gᴴ), q⟩`. For `κ ≠ μ` it
vanishes by the inequivalence of ZonalPolynomialsOfMatrixArgument §3.1, which is orthogonality.
Invariance under `U(m, 𝕜)` alone does not suffice, since every `P_κ` contains the invariant line of
`Φ_κ` (Checks). The Fischer reproducing kernel is `etr(X Y)`; its `K`-average is
`Σ_κ C_κ(X) C_κ(Y)/(|κ|! C_κ(I))` (HypergeometricFunctionsOfMatrixArgument §3.2), while the
`K`-average of the reproducing kernel of `P_κ` is `Φ_κ(X) Φ_κ(Y)/⟨Φ_κ, Φ_κ⟩` (the invariants of
`P_κ` are the line of `Φ_κ`, ZonalPolynomialsOfMatrixArgument §3.1); comparing the two expansions
gives `⟨Φ_κ, Φ_κ⟩ = |κ|!/C_κ(I)`.
Completeness: if `g` is orthogonal to every `L^b_κ`, then by triangularity it is orthogonal to every
`Φ_κ`, hence to every `K`-invariant polynomial; its Laplace transform
`G(T) = ∫ etr(−T X) g(X) etr(−X) R_b(dX)` is holomorphic for `T > −I/2` (Cauchy–Schwarz) and
`K`-invariant (as `g` is),
all its derivatives at `0` vanish, so `G = 0`, and Laplace uniqueness gives `g = 0` almost
everywhere.

*Needs:* 5.1, 5.2; ZonalPolynomialsOfMatrixArgument §§3.1, 4.2;
HypergeometricFunctionsOfMatrixArgument §3.2;
GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1.

**Checks.**
- `m = 2`, `b = 2.4`, `κ, μ ∈ {(1,0), (2,0), (1,1), (2,1)}`, quadrature in the eigenvalues: the
  diagonal is `1.2, 6.12, 6.84, 19.38` (`ℝ`) and `1.2, 5.44, 6.72, 17.136` (`ℂ`) to eight digits,
  equal to `|κ|! [b]_κ/C_κ(I)`, and the twelve off-diagonal entries are below `4e−8`; `2000000`
  Monte Carlo samples agree within two standard errors.
- Fischer norms, exact (`m = 2`): `⟨Φ_κ, Φ_κ⟩ = 1/2, 3/4, 3/2, 15/8, 5/4` (`ℝ`) and
  `1/2, 2/3, 2, 3/2, 3/2` (`ℂ`) for `κ = (1,0), (2,0), (1,1), (3,0), (2,1)`, equal to `|κ|!/C_κ(I)`;
  `⟨Φ_(2,0), Φ_(1,1)⟩ = ⟨Φ_(3,0), Φ_(2,1)⟩ = 0`; dropping `C_κ(I)` gives `|κ|! = 1, 2, 2, 6, 6`.
- Negative control (`U(m, 𝕜)` in place of `GL(m, 𝕜)`): for `m = 2` the form
  `⟨p, q⟩ + p(I) conj(q(I))` on polynomials of degree `2` is positive definite and invariant under
  `U(2, 𝕜)`, but pairs `Φ_(2,0)` and `Φ_(1,1)` to `0 + 1 · 1 = 1`.
- `m = 1`: `∫₀^∞ (k! L^(b−1)_k)² e^(−x) x^(b−1) dx/Γ(b) = k! (b)_k`, LaguerreJacobi §2.3.
- The weight: `laguerreWeight 𝕜 m b` is a probability measure (the case `S = I` of 2.1 at `Y = 0`),
  and at `m = 1` it is `e^(−x) x^(b−1) dx/Γ(b)`, Tau Ceti's Laguerre measure of order `b − 1`
  divided by `Γ(b)`.
- Negative control for the weight: against `e^(−x) dx` without `x^(b−1)/Γ(b)`, `L^b_(1)(x) = b − x`
  has integral `b − 1`, not `0`.
- Negative control: the norm `|κ|! [b]_κ` without `C_κ(I)` is `16.32` at `κ = (2, 0)`, against
  `6.12` (`ℝ`) and `5.44` (`ℂ`).

### 5.4 The generating function

- **Generating function** (`hasSum_laguerre_zonal`): for real `b > r`, `X > 0` and `Z` with
  spectral radius less than `1`,
  `Σ_κ L^b_κ(X) C_κ(Z)/|κ|! = Δ(I − Z)^(−b) ∫_K etr(−X k W kᴴ) dk` with `W = Z(I − Z)⁻¹`, the sum
  converging absolutely (Muirhead, Theorem 7.6.3, (7), p. 283; Faraut–Korányi, Exercise XV.3,
  p. 347; Herz, (4.8), p. 502, gives a related form over a basis of all polynomials).

*Proof route.* Laplace transforms in `X`, as in Muirhead's proof, on the translated cone `S > I`,
and term by term for each `k ∈ K`. Put `A = I − S⁻¹`, whose eigenvalues lie in `(0, 1)`. The left
side transforms term by term (the domination below bounds the sum of the integrals of the norms) by
5.2 into `Δ(S)^(−b) Σ_κ [b]_κ Φ_κ(A) C_κ(Z)/|κ|!`; the averaging identity
`Φ_κ(A) C_κ(Z) = ∫_K C_κ(A^(1/2) k Z kᴴ A^(1/2)) dk` (ZonalPolynomialsOfMatrixArgument §5.1) and the
binomial series (ZonalPolynomialsOfMatrixArgument §5.3) make it
`Δ(S)^(−b) ∫_K Δ(I − A^(1/2) k Z kᴴ A^(1/2))^(−b) dk`. The right side transforms by
GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 into `Δ(I − Z)^(−b) ∫_K Δ(S + k W kᴴ)^(−b) dk`. The
two integrands agree for each `k`: with `Z' = k Z kᴴ`, `(S + Z'(I − Z')⁻¹)(I − Z') = S (I − A Z')`
and `Δ(I − A Z') = Δ(I − A^(1/2) Z' A^(1/2))`. Absolute convergence of the left side at fixed
`X > 0`: let `ρ < 1` bound the spectral radius of `Z` and `0 < ε < 1 − ρ`. The growth bound of the
kernel (4.1) gives `|𝒥_b(X^(1/2) Y X^(1/2))| ≤ C etr(ε Y)` for `Y > 0` with `C = C(X, ε)`. As
`Φ_κ ≥ 0` on the cone (ZonalPolynomialsOfMatrixArgument §4.2), the integral that defines `L^b_κ`
(5.1) and the Laplace integral of `Φ_κ` (ZonalPolynomialsOfMatrixArgument §5.4) give
`|L^b_κ(X)| ≤ C etr(X) ∫ etr(−(1 − ε) Y) Φ_κ(Y) R_b(dY) = C etr(X) [b]_κ (1 − ε)^(−mb−|κ|)`. With
`|C_κ(Z)| ≤ C_κ(I) ρ^|κ|` (ZonalPolynomialsOfMatrixArgument §3.3) and `t = ρ/(1 − ε) < 1`, the
series is dominated by `C etr(X) (1 − ε)^(−mb) Σ_κ [b]_κ C_κ(I) t^|κ|/|κ|!`, and the sum is
`(1 − t)^(−mb)` by the binomial series at `t I` (ZonalPolynomialsOfMatrixArgument §5.3). Laplace
uniqueness (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1, after multiplying both sides by
`etr(−X)`, as in 5.1) concludes.

*Needs:* 4.1, 5.1, 5.2; ZonalPolynomialsOfMatrixArgument §§3.3, 4.2, 5.1, 5.3, 5.4;
GammaBetaAndLaplaceIntegralsOnMatrixCones §§4.1, 4.3; Mathlib
`MeasureTheory.integral_tsum_of_summable_integral_norm`; Tau Ceti `TauCeti.haarProb`.

**Checks.**
- `m = 2`, `b = 1.7`, `X = diag(0.9, 0.3)`, `Z = diag(0.25, −0.15)`, exact coefficients, series
  through degree 16 against the closed form with the orbital integral as the two-argument series:
  `1.1440316607` both ways (`ℝ`), `1.1421920015` both ways (`ℂ`).
- `m = 1`: `Σ_k L^(b−1)_k(x) z^k = (1 − z)^(−b) e^(−x z/(1−z))`, the classical generating function
  (here `C_(k)(z) = z^k`).
- Negative control: dropping `1/C_κ(I)` in the orbital integral gives `1.0255318548` (`ℝ`) and
  `1.0253348860` (`ℂ`).

### 5.5 The Hankel eigenfunctions

`ℓ^b_κ(X) = etr(−X) L^b_κ(2X)` is `laguerreFn 𝕜 b κ X`.

- **Eigenfunctions** (`hankel_laguerre`): for real `b > r` and `Y ≥ 0`, the Hankel integral of
  `ℓ^b_κ` converges absolutely and equals `(−1)^|κ| ℓ^b_κ(Y)` (Herz, Theorem 4.6, p. 502, for real
  symmetric matrices; Faraut–Korányi, Corollary XV.4.3 (ii), p. 345, for `b > 2r + 1`).
- **Basis** (prose): the `ℓ^b_κ` are orthogonal in `L²(R_b)`, span a dense subspace of its
  `K`-invariant part, and the transform `U` of 4.1 is diagonal on them with eigenvalues `(−1)^|κ|`.

*Proof route.* Laplace transforms in `Y`, writing `ℋ_b f` for the Hankel integral. Fubini (the
kernel grows at most like `e^(c√‖Z‖)` and `ℓ^b_κ` decays like `etr(−X)` times a polynomial) and 2.1
give, for `S > 0`,
`∫ etr(−S Y) (ℋ_b ℓ^b_κ)(Y) R_b(dY) = Δ(S)^(−b) ∫ etr(−X − S⁻¹ X) L^b_κ(2X) R_b(dX)`; by 5.2 after
`X ↦ X/2` this is `[b]_κ Δ(S + I)^(−b) Φ_κ((I − S)(S + I)⁻¹)`, while the Laplace transform of
`ℓ^b_κ` itself is `[b]_κ Δ(S + I)^(−b) Φ_κ((S − I)(S + I)⁻¹)`; homogeneity of `Φ_κ` gives the factor
`(−1)^|κ|`, and Laplace uniqueness with continuity gives equality on the cone. Basis: the dilation
`X ↦ 2X` and multiplication by `etr(−X)` carry 5.3 to `L²(R_b)`, and `U ℓ^b_κ = ℋ_b ℓ^b_κ` by
truncation to compact supports and the isometry of 4.1.

*Needs:* 2.1, 4.1, 5.2, 5.3; GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1; Mathlib
`MeasureTheory.integral_integral_swap`.

**Checks.**
- `m = 2`, `Y = [[0.9, 0.3], [0.3, 0.5]]` (`0.3i` for `ℂ`), at `b = 1.3, 3.1` (`ℝ`) and
  `b = 1.8, 3.6` (`ℂ`), the first of each inside `(r, 2r + 1]`, quadrature in the eigenvalues with
  the `K`-averaged kernel; `ℋ_b ℓ^b_κ(Y)` against `(−1)^|κ| ℓ^b_κ(Y)` for `κ = (1,0), (1,1), (2,0)`:
  - `ℝ`, `b = 1.3`: `0.02465735`, `0.05918147`, `−0.30332032` against `0.02465970`,
    `0.05918327`, `−0.30331427`;
  - `ℝ`, `b = 3.1`: `−0.41921484`, `0.54744526`, `0.85075953`, equal to eight digits;
  - `ℂ`, `b = 1.8`: `−0.09863889`, `0.15782199`, `−0.16439826` against `−0.09863879`,
    `0.15782206`, `−0.16439798`;
  - `ℂ`, `b = 3.6`: `−0.54251332`, `0.86802131`, `1.43355035`, equal to eight digits.

  The same twelve values by Monte Carlo (`400000` samples) agree within three standard errors.
- `m = 1`, `b = 0.4`, `k = 2`, `y = 1.1`: both sides `−0.2529820236`, the classical eigenfunction
  of SpecialFunctionsMotionGroupsBessel §5.2 of order `−0.6`.
- Negative control: the eigenvalue `+1` in place of `(−1)^|κ|` gives the opposite sign at `|κ| = 1`,
  `−0.02466` against `0.02466` (`ℝ`, `b = 1.3`, `κ = (1, 0)`).

### 5.6 Rectangular partitions

- **Rectangles** (`laguerre_rectangle`): for real `b > r`, `N ∈ ℕ` and every self-adjoint `X`,
  `L^b_(N,…,N)(X) = [b]_(N,…,N) ₁F₁(−N; b; X)` (Faraut–Korányi, p. 344).
- **Kummer form** (prose): `etr(−X) L^b_(N,…,N)(X) = [b]_(N,…,N) ₁F₁(b + N; b; −X)`, a corollary
  of the rectangle formula and Kummer's transformation.

*Proof route.* For `κ = (N, …, N)`, `Φ_κ(X) = Δ(X)^N` and the binomial coefficients are
`c_σ = (−1)^|σ| [−N]_σ C_σ(I)/|σ|!` by the finite binomial expansion of
ZonalPolynomialsOfMatrixArgument §5.3 applied to `Δ(I + X)^N = Δ(I − (−X))^N`; substituting into 5.1
gives `[b]_κ Σ [−N]_σ C_σ(X)/([b]_σ |σ|!)`, the terminating series
(HypergeometricFunctionsOfMatrixArgument §2.4). Kummer form:
GaussAndConfluentFunctionsOfMatrixArgument §3.2.

*Needs:* 5.1; ZonalPolynomialsOfMatrixArgument §5.3; HypergeometricFunctionsOfMatrixArgument §2.4;
GaussAndConfluentFunctionsOfMatrixArgument §3.2.

**Checks.**
- `m = 2`, `b = 1.9`, `X = diag(1.3, −0.4)`: `L^b_(1,1)(X) = 0.88` and `L^b_(2,2)(X) = −3.5216`
  (`ℝ`), `0.38` and `−3.7766` (`ℂ`), equal to `[b]_κ ₁F₁(−N; b; X)` to ten digits, with
  `Φ_(N,N)(X) = Δ(X)^N = −0.52, 0.2704`.
- `m = 1`: `L^b_(N)(x) = N! L^(b−1)_N(x) = (b)_N ₁F₁(−N; b; x)`.
- Negative control: `κ = (2, 0)` is not rectangular: `L^b_(2,0)(X) = 3.463750` (`ℝ`) and
  `3.343333` (`ℂ`), not `[b]_κ ₁F₁(−2; b; X) = −1.048095` and `−2.208538`.

## Downstream consumers

- MatrixVariateDistributionsAndLatentRoots uses `𝓘_b` (1.1) and `rieszMeasure` (4.1), the Laplace
  characterization (2.1) for the noncentral Wishart law, and the frame integrals (2.3) for the
  shifted Gram model and the projection integral.

## Scope and ownership

This roadmap owns:
- `besselJ`, `besselI` and the Bessel system with `besselOp` (Layer 1);
- the Laplace characterization, Sonine's integral, the frame integrals and the bound (Layer 2);
- `besselK` with its convergence, holomorphy, reflection, two scales and Mellin transform
  (Layer 3);
- `rieszMeasure`, `hankel`, the unitary Hankel transform and the Fourier transform of functions
  of `Aᴴ A` (Layer 4);
- `laguerre`, `laguerreFn`, `laguerreWeight` and the theorems of Layer 5, including the Fischer
  norms of the spherical polynomials (5.3), which no supplier states.

It does not own:
- the series `pfq`, its convergence, recurrences and confluence
  (HypergeometricFunctionsOfMatrixArgument), the confluent system and Kummer's transformation
  (GaussAndConfluentFunctionsOfMatrixArgument), zonal polynomials, binomial coefficients and their
  integrals (ZonalPolynomialsOfMatrixArgument), Riesz densities and Gram matrices
  (RieszDistributionsAndFractionalIntegralsOnMatrixCones), and the gamma integral, polar coordinates
  and Laplace transforms of the cone (GammaBetaAndLaplaceIntegralsOnMatrixCones);
- the scalar Bessel functions and Hankel transform at `m = 1` (SpecialFunctionsBessel,
  SpecialFunctionsMotionGroupsBessel) and the scalar Laguerre polynomials (LaguerreJacobi);
- the Wishart laws of [StandardDistributions](../StandardDistributions/README.md) §6.4, of which
  the weight `etr(−X) R_b(dX)` at `b = n/2` is the real case with covariance `I/2`;
- the type-A Dunkl–Bessel kernel of [JackIntegralTransforms](../JackIntegralTransforms/README.md)
  §1.2, which is the two-argument `₀F₀` in eigenvalue variables, not the `₀F₁` of this roadmap;
- the laws of random matrices and of their latent roots (MatrixVariateDistributionsAndLatentRoots);
- the matrix Bessel product formula, which is outside this roadmap (*Beyond this roadmap*).

## Exact supplier contracts

### From Mathlib

- `Complex.besselJ`, `Complex.regularizedHGFun`: the scalar case (1.1).
- `TendstoLocallyUniformlyOn.deriv`: derivatives of the confluence limit (1.2).
- `MeasureTheory.integral_tsum_of_summable_integral_norm`: term-by-term integration (5.4).
- `MeasureTheory.norm_integral_le_integral_norm`: the bound (2.3).
- `GaussianFourier.integral_cexp_neg_mul_sq_norm_add`: the Gaussian integral of the frame route
  (2.3).
- `hasDerivAt_integral_of_dominated_loc_of_deriv_le`: holomorphy of `𝒦_ν` in `ν` (3.1).
- `MeasureTheory.integral_integral_swap`: Fubini (3.2, 4.1, 5.1, 5.5).
- `MeasureTheory.Lp`, `MeasureTheory.MemLp.toLp`, `LinearIsometryEquiv`,
  `ContinuousLinearMap.extend`, `HasCompactSupport`: the `L²` transform (4.1).

### From Tau Ceti

- `TauCeti.selfAdjointDiagonal`: eigenvalue functions (1.2).
- `TauCeti.haarProb`, `Matrix.UnitaryGroup.selfAdjointConj`: the compact groups and their action
  (2.3, 5.3, 5.4), also through the copied definitions.
- `Complex.besselI`, `Complex.positiveAxisBesselK` and `Polynomial.laguerre`: the scalar modified
  Bessel function (1.1), the scalar second kind (3.1) and the scalar Laguerre polynomials (5.1),
  named in the `m = 1` prose only.

### From [GammaBetaAndLaplaceIntegralsOnMatrixCones][GammaBeta]

The definitions of its *Conventions* listed above and `frameEmbedding` (§3.5); §2.2 (congruence
and inversion of the cone, invariance of `d_*X`); §3.1 (the gamma integral and its range); §3.5
(polar coordinates of `l × m` matrices); §4.1 (Laplace uniqueness on the cone); §4.3 (the Laplace
transform of `Δ^a`).

### From ZonalPolynomialsOfMatrixArgument

The definitions of its *Conventions* listed above; §3.1 (the spaces `P_κ`, their decomposition,
irreducibility and inequivalence, and the invariant line of `Φ_κ`); §3.3 (the bound
`|C_κ(X)| ≤ C_κ(I) ρ^|κ|`); §4.2 (trace normalization and positivity); §4.4 (the product arguments
`X^(1/2) Y X^(1/2)` and `Y^(1/2) X Y^(1/2)`); §5.1 (the averaging identity); §5.2 (generalized
binomial coefficients); §5.3 (the binomial series and its finite form); §5.4 (the Laplace integral
of `C_κ` with a free argument).

### From HypergeometricFunctionsOfMatrixArgument

The definitions of its *Conventions* listed above; §1.2 (cancellation of a common parameter);
§2.1 (absolute convergence); §2.2 (`₀F₀ = etr`); §2.3 (rank one); §2.4 (termination); §3.2 (the
orbital integral of the exponential); §4.1 (the Laplace recurrence); §4.2 (the beta recurrence);
§4.4 (upper confluence).

### From GaussAndConfluentFunctionsOfMatrixArgument

`coordDeriv` (its *Conventions*); §3.2 (Kummer's transformation); §4.1 (analyticity of the
eigenvalue functions); §4.3 (the confluent system).

### From RieszDistributionsAndFractionalIntegralsOnMatrixCones

`rieszDensity` (§2.1) and `gramH` (§5.1).

### From SpecialFunctionsMotionGroupsBessel, SpecialFunctionsBessel and LaguerreJacobi

For `m = 1` Checks only: the scalar Hankel transform and its Laguerre eigenfunctions
([SpecialFunctionsMotionGroupsBessel](../SpecialFunctionsMotionGroupsBessel/README.md) §§5.2, 5.3),
the scalar Bessel functions ([SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) §2.3)
and the Laguerre orthogonality ([LaguerreJacobi](../LaguerreJacobi/README.md) §2.3).

## Beyond this roadmap

- Rösler's product formula `𝒥_b(R²) 𝒥_b(S²) = ∫ 𝒥_b(R² + S² + R V S + S Vᴴ R) dμ_b(V)` over the
  matrix ball, and the Bessel hypergroup of matrix argument with its Dunkl–Bessel characters of
  type `B`: they need the matrix-ball beta law, the overlap densities of independent frames and
  hypergroup foundations.
- The uniqueness of the solution of the Bessel system normalized at `0`.
- The asymptotics of `𝒥_b` and `𝒦_ν` for large argument, and `𝒦_s` with a vector index.
- The quaternionic matrices (`θ = 2`) and the abstract symmetric cones of Faraut and Korányi, with
  the Hardy-space form of the Hankel transform (Faraut–Korányi, Theorem XV.4.1 (i)).

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`5b4696c`, states the targets of this roadmap for real symmetric matrices in
`SFMAT/Bessel/` and `SFMAT/Laguerre/`, with admitted proofs; it proves none of them.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `a598bd8b`,
proves for real symmetric matrices and without `sorry`: in `DLMF/MatrixArgument/Generalized.lean`,
matrixBesselA_eq_matrixHypergeometric0F1 (Herz's `A_ν` as `₀F₁(; ν + h; −X)/Γ_m(ν + h)`, 1.1); in
`DLMF/MatrixArgument/Bessel.lean`, matrixBesselA_zero (`A_ν(0) = 1/Γ_m(ν + h)`),
integrableOn_matrixBesselB (convergence of the second kind, 3.1) and matrixBesselB_neg (the
reflection, 3.1; its `B_ν` is `𝒦_(−ν)`); and in `DLMF/MatrixArgument/Confluent.lean`,
tendsto_matrixHypergeometric1F1_matrixBesselA (the confluence `₁F₁ → ₀F₁` used in 1.2) and
tendsto_matrixKummerPsi_matrixBesselB (a confluence of `Ψ` to the second kind, beyond this
roadmap). Its Laplace and convolution integrals of `A_ν`, its mixed integral of `A_ν` and `B_ν` and
its orthogonal average are admitted. Neither project proves anything about the complex Hermitian
case.

## References

- J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford Mathematical Monographs, Oxford
  University Press, 1994.
- C. S. Herz, Bessel functions of matrix argument, *Annals of Mathematics* **61** (1955),
  474–523.
- R. J. Muirhead, *Aspects of Multivariate Statistical Theory*, Wiley, 1982.
- A. Terras, *Harmonic Analysis on Symmetric Spaces — Higher Rank Spaces, Positive Definite Matrix
  Space and Generalizations*, second edition, Springer, 2016.

[GammaBeta]: ../GammaBetaAndLaplaceIntegralsOnMatrixCones/README.md
