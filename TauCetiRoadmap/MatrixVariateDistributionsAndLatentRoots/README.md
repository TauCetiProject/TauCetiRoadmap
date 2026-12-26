# Roadmap: Special Functions of Matrix Argument: Matrix-Variate Distributions and Latent Roots

**Summary.** For real symmetric and complex Hermitian `m × m` matrices, both fields at once with
`θ = 1/2` or `1`, `r = θ(m − 1)` and `h = 1 + r`, this roadmap builds the matrix-variate gamma,
Wishart, noncentral and beta laws and the laws of their latent roots, with the special functions of
matrix argument as their transforms and normalizers. The gamma law
`P_(a,C)(dX) = Δ(C)^(−a) etr(C⁻¹ X) Δ(X)^(a−h) dX/Γ_m(a)` is a probability measure for `a > r` and
`C > 0`, with Laplace transform `Δ(I + C^(1/2) S C^(1/2))^(−a)`; over the reals it is the Wishart
law with `2a` degrees of freedom and covariance `C/2`. The Gram law of `C^(1/2) Aᴴ A C^(1/2)`, for a
standard Gaussian `l × m` matrix `A`, has the same transform with `a = lθ` for every sample size
`l`, and equals `P_(lθ,C)` when `l ≥ m`; its zonal moments are `[lθ]_κ C_κ(C^(1/2) Y C^(1/2))` for
every `l`. The noncentral law `etr(X + H) 𝓘_a(X^(1/2) H X^(1/2)) R_a(dX)` is a probability measure
with Laplace transform `Δ(I + S)^(−a) etr(H − H(I + S)⁻¹)`, and it is the law of `(A + B)ᴴ(A + B)`
at `a = lθ`, `H = Bᴴ B`, `l ≥ m`; at `m = 1` it is the noncentral chi-squared law. For independent
gamma matrices of common scale, the sum and the symmetric-root ratio are independent, with a gamma
law and the matrix beta law of the first kind, and at unit scale the ratio `Y^(−1/2) X Y^(−1/2)` has
the beta law of the second kind. The latent roots of `P_(a,C)` have a density on `(0, ∞)^m` with the
two-argument `₀F₀(−diag x, C⁻¹)` as its scale factor; the probability that `X < T` is a `₁F₁` of
`−T^(1/2) C⁻¹ T^(1/2)`, which gives the law of the largest root; and the Haar average of
`exp⟨B, U P Uᴴ⟩` over a unitary group, `P` a projection of rank `m` in dimension `l`, is
`₁F₁(mθ; lθ; B)`, the normalizer of the Bingham law on frames.

The roadmap is a synthesis of several sources: Muirhead for the real Wishart, noncentral and beta
laws, their zonal moments, latent roots and largest root; Constantine for the noncentral Wishart
law through its Laplace transform; Gupta and Nagar for the independence of the sum and the ratio;
Mathai, Provost and Haubold for the complex gamma and beta laws; Forrester for the eigenvalue laws
of the Laguerre and Jacobi ensembles in three fields; and Chikuse for the Bingham and Langevin
laws on frames and projections. It takes the cone gamma integral, polar coordinates and Laplace
uniqueness from GammaBetaAndLaplaceIntegralsOnMatrixCones, the Riesz and Gram measures from
RieszDistributionsAndFractionalIntegralsOnMatrixCones, the zonal Laplace integrals from
ZonalPolynomialsOfMatrixArgument, the series and the orbital integral from
HypergeometricFunctionsOfMatrixArgument, the Laplace characterization and frame integrals of `𝓘_b`
from BesselFunctionsOfMatrixArgumentAndHankelTransforms, and the real Wishart laws from
[StandardDistributions](../StandardDistributions/README.md) Layer 6 and Tau Ceti. The supplier
contracts list the other suppliers.

## How to read the build

Layer 1 is the gamma and Gram laws: the gamma law with its Laplace transform and real
identification, the Gram laws for every sample size with their real identification, and the zonal
moments. Layer 2 is the noncentral law: its Laplace transform, the shifted Gram model and the
scalar case. Layer 3 is the two beta laws with the independence of the sum and the ratio. Layer 4
is the latent roots: their joint law at a general scale, the interval probability and the largest
root, and the projection and frame normalizers.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field and carrier.** `𝕜` is `ℝ` or `ℂ` through `[RCLike 𝕜]`, `θ = d/2` is `theta 𝕜`. The carrier
  `Herm 𝕜 m`, the identity `idH`, the cone `posCone`, the determinant `hdet`, the power `detPow`,
  the pairing `pairing`, the measure `coordVolume` (`dX`), the inverse `hermInv`, the exponent
  `dimDivRank` (`h`), the gamma function `coneGamma` (`Γ_m`), the interval `coneInterval T`
  (`0 < U < T`) and the constant `spectralConstant 𝕜 m` (`c_m`), with their dependencies `theta`,
  `coneDim`, `leadingMinor` and `coneGammaVec`, and the frame `frameEmbedding` (the first `m`
  columns of `I_l`), are those of GammaBetaAndLaplaceIntegralsOnMatrixCones (its *Conventions* and
  §3.5), copied verbatim into `Suggested.lean`. `r = θ(m − 1)` throughout. `tr X` is
  `pairing (idH 𝕜 m) X` and `etr X = exp(−tr X)`, the convention of
  GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones
  and ZonalPolynomialsOfMatrixArgument; GaussAndConfluentFunctionsOfMatrixArgument and
  BesselFunctionsOfMatrixArgumentAndHankelTransforms write `exp(tr X)` for `etr(X)`, so formulas
  taken from them change the sign of the argument. In Lean the exponentials are written out. The
  carrier is Tau Ceti's `selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)`, the carrier of Tau
  Ceti's real Wishart laws.
- **Zonal polynomials and series.** `shiftedFactorial θ a κ = [a]_κ`, `zonalAtOne` (`C_κ(I)`),
  `jackParam`, `sqrtConj X Y = X^(1/2) Y X^(1/2)` and `zonal 𝕜 κ X = C_κ(X)`, with their
  dependencies, are those of ZonalPolynomialsOfMatrixArgument (its *Conventions*); `hgWeight`,
  `pfqTerm`, `pfq 𝕜 A B X` and the two-argument `pfqTwo 𝕜 A B X Y` are those of
  HypergeometricFunctionsOfMatrixArgument (its *Conventions*); all copied verbatim. A partition
  `κ` is an antitone `κ : Fin m → ℕ`. `₀F₀(X, Y)` is `pfqTwo 𝕜 0 0 X Y`.
- **Riesz, Gram and Bessel.** `rieszDensity a X = Δ(X)^(a−h)/Γ_m(a)` on the cone and `0` off it,
  `gramH A = Aᴴ A` and `gramMeasure 𝕜 m j` (`π^(−θjm)` times the image of Lebesgue measure on
  `j × m` matrices under `gramH`) are those of RieszDistributionsAndFractionalIntegralsOnMatrixCones
  (§2.1 and §5.1); `besselI 𝕜 b X = 𝓘_b(X) = ₀F₁(; b; X)` and `rieszMeasure 𝕜 m b`
  (`R_b(dX) = Δ(X)^(b−h) dX/Γ_m(b)` for real `b`) are those of
  BesselFunctionsOfMatrixArgumentAndHankelTransforms (§1.1 and §4.1); all copied verbatim.
- **Gaussian matrices and laws.** `gaussMatrix 𝕜 l m` is the law on `l × m` matrices with density
  `π^(−θlm) etr(Aᴴ A)`: independent entries, real `N(0, 1/2)` or complex with independent real
  and imaginary parts `N(0, 1/2)`. `wishartLaw 𝕜 m l C` is the law of `C^(1/2) Aᴴ A C^(1/2)` for
  `A` with law `gaussMatrix 𝕜 l m`. `gammaLaw 𝕜 m a C` is `P_(a,C)`, the measure with density
  `Δ(C)^(−a) etr(C⁻¹ X)` against `R_a`; at `C = I` it is the Laguerre weight of
  BesselFunctionsOfMatrixArgumentAndHankelTransforms §5.3. `noncentralLaw 𝕜 m a H` has density
  `etr(X + H) Re 𝓘_a(X^(1/2) H X^(1/2))` against `R_a`. `betaLaw 𝕜 m a b` has density
  `Γ_m(a + b) R_a(U) R_b(I − U)` against `dU`, and `betaPrimeLaw 𝕜 m a b` has density
  `Γ_m(a + b)/Γ_m(b) · Δ(I + V)^(−(a+b))` against `R_a`. Real Wishart parameters translate by
  `C = 2Σ` and `a = n/2`.
- **Eigenvalues and projections.** `eigvals X` is Mathlib's `Matrix.IsHermitian.eigenvalues` of
  `X`, in Mathlib's order; every eigenvalue statement is about symmetric functions, so the order
  does not matter. `TauCeti.selfAdjointDiagonal x` is the diagonal matrix of a real vector `x`.
  `V(x) = ∏_(i<j) (xⱼ − xᵢ)` is the Vandermonde product, the convention of
  [RandomMatrices](../RandomMatrices/README.md) §5.4 and HypergeometricFunctionsOfMatrixArgument
  §3.2. `standardProjection 𝕜 l m` is `E Eᴴ`, `E = frameEmbedding 𝕜 l m`. The Haar probability of a
  unitary group is `TauCeti.haarProb`, acting by `Matrix.UnitaryGroup.selfAdjointConj`.
- **Junk values.** Every law is a `withDensity` of a nonnegative density or a `map`, so it is a
  measure for all parameters; the theorems assert that it is a probability measure only in the
  stated range. The densities read `Γ_m(a)` and `Δ(C)^(−a)` through `Real` and `Complex` values
  that are junk outside `a > r` and `C > 0`, and no headline evaluates a law outside that range.
  Every Bochner integral is of a bounded continuous function against a probability measure or
  carries an integrability conjunct. Every `pfq` and `pfqTwo` that is evaluated has at most as
  many upper as lower parameters, so the series converges at every argument
  (HypergeometricFunctionsOfMatrixArgument §2.1).
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here. The targets marked as prose are corollaries and variants of
  these headlines.

## Layer 1: gamma and Gram laws

### 1.1 The gamma law

- **Gamma law and Laplace transform** (`gammaLaw_laplace`): for `a > r` and `C > 0`, `P_(a,C)` is a
  probability measure, and for every `S ≥ 0`,
  `∫ etr(S X) P_(a,C)(dX) = Δ(I + C^(1/2) S C^(1/2))^(−a)` (Muirhead, Theorem 3.2.3, p. 87, for the
  real Wishart law with every positive integer or real `n > m − 1`, as a characteristic function;
  Mathai–Provost–Haubold, (5.2a.4) p. 299 and (5.2a.5) p. 301, for the complex law).
- **Real identification** (`gammaLaw_real`): for `𝕜 = ℝ`, `a > (m − 1)/2` and `C > 0`, `P_(a,C)` is
  Tau Ceti's `TauCeti.Probability.nonsingularWishartMeasure (2a) (C/2)` (Muirhead, Theorem 3.2.1,
  p. 85, for the density).
- **Characteristic function** (prose): for `a > r`, `C > 0` and self-adjoint `Θ`,
  `∫ exp(i tr(Θ X)) P_(a,C)(dX) = Δ(I − i C^(1/2) Θ C^(1/2))^(−a)`, with the power taken through
  the tube logarithm of GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3, the branch that is `1` at
  `Θ = 0` (Muirhead, Theorem 3.2.3, p. 87).
- **Sum law** (prose): for `a, b > r`, the convolution of `P_(a,C)` and `P_(b,C)` is `P_(a+b,C)`.

*Proof route.* Laplace transform: the change of variables `X ↦ C^(1/2) X C^(1/2)`, which carries
`dX` to `Δ(C)^h dX` (GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2), turns the integral into
`∫ etr((I + C^(1/2) S C^(1/2)) X) R_a(dX)`, which is `Δ(I + C^(1/2) S C^(1/2))^(−a)` by the gamma
integral (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1); at `S = 0` it is the total mass `1`.
Real identification: both are densities against Lebesgue measure on the same carrier, with
`coordVolume ℝ m` equal to Tau Ceti's symmetric Lebesgue measure and `coneGamma ℝ m` equal to Tau
Ceti's multivariate gamma function (GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.1, 3.1), and
the densities agree after `n = 2a`, `S = C/2`. Characteristic function: the tube transform of
`Δ^a` (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3) at the point `C⁻¹ − iΘ`. Sum law: the
convolution of two laws with densities has a density, its Laplace transform is the product of the
transforms, and Laplace uniqueness on
the cone (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1) identifies the law. Over `ℝ` the
Laplace transform is `gammaLaw_real` composed with Tau Ceti's
integral_exp_neg_trace_mul_nonsingularWishartMeasure, and the sum law is `gammaLaw_real` composed
with Tau Ceti's nonsingularWishartMeasure_conv_nonsingularWishartMeasure
([StandardDistributions](../StandardDistributions/README.md) §6.4); the new content of 1.1 is the
complex field and the Riesz-measure form.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.1, 2.2, 3.1, 4.1, 4.3; StandardDistributions
§6.4; Tau Ceti `TauCeti.Probability.nonsingularWishartMeasure`,
integral_exp_neg_trace_mul_nonsingularWishartMeasure and
nonsingularWishartMeasure_conv_nonsingularWishartMeasure.

**Checks.**
- `m = 1`: `P_(a,c)` is the scalar gamma law of shape `a` and scale `c`; at `a = 2.3`, `c = 1.7`,
  `s = 0.6` quadrature and `(1 + cs)^(−a)` both give `0.1984686201`, at `a = 0.4`, `c = 0.5`,
  `s = 2` both give `0.7578582833`.
- `m = 2`, `a = 2.3`, `C = [[1.5, 0.4], [0.4, 0.8]]`, `S = [[0.7, 0.2], [0.2, 0.5]]` (`ℝ`):
  Monte Carlo (Bartlett sampling, `4 · 10⁵` draws) gives `0.08406 ± 0.00018` against
  `Δ(I + C^(1/2) S C^(1/2))^(−a) = 0.08421`; with `C = [[1.5, 0.4 + 0.3i], [0.4 − 0.3i, 0.8]]`,
  `S = [[0.7, 0.2 − 0.1i], [0.2 + 0.1i, 0.5]]` (`ℂ`) `0.09092 ± 0.00019` against `0.09102`; the
  sample means of `X` agree with `a C` to three digits.
- Real identification, the same real `C` and `a`, at `X = [[1.1, 0.3], [0.3, 0.6]]`: the density
  of `P_(a,C)` and Tau Ceti's density at `(2a, C/2)` are both `0.0688281452`.
- Negative control: Tau Ceti's density at `(2a, C)` is `0.0059507683` and at `(a, C/2)` is
  `0.1155857787`, so neither the scale `C` nor the degree `a` is the right translation.
- Negative control: dropping the normalizing factor `Δ(C)^(−a)` gives the transform
  `Δ(C⁻¹ + S)^(−a)`, which is `0.09216` (`ℝ`) and `0.08089` (`ℂ`), not the Monte Carlo values.
- Negative control: at `C = I`, the complex law at `m = 2` written with the real exponent
  `h = 3/2` has total mass `Γ̃_2(a + 1/2)/Γ̃_2(a) = 1.491234`, not `1`, where
  `Γ̃_2(a) = π Γ(a) Γ(a − 1)` is the complex `Γ_2`; at the complex `C` above (`Δ(C) = 0.95`) the
  mass is `Δ(C)^(1/2)` times that, `1.453476`.

### 1.2 Gram laws for every sample size

- **Gram law** (`wishartLaw_eq`): for every `l ∈ ℕ` and `C > 0`, the law of `C^(1/2) Aᴴ A C^(1/2)`
  is a probability measure, it is `Δ(C)^(−θl) etr(C⁻¹ X)` times the Gram measure
  `gramMeasure 𝕜 m l`, its Laplace transform at `S ≥ 0` is `Δ(I + C^(1/2) S C^(1/2))^(−θl)`, and
  for `l ≥ m` it is `P_(θl,C)` (Muirhead, Theorem 3.2.1, p. 85, for the real density with `n ≥ m`;
  Forrester, Proposition 3.2.7, (3.22), p. 94, for `β = 1, 2, 4`).
- **Real identification** (`wishartLaw_real`): for `𝕜 = ℝ`, every `l` and every `C ≥ 0`, the law
  is Tau Ceti's `TauCeti.Probability.wishartGramMeasure l (C/2)`.

*Proof route.* Gram law: `A ↦ A C^(1/2)` multiplies Lebesgue measure on `l × m` matrices by
`|det C^(1/2)|^(dl) = Δ(C)^(θl)` and carries `Aᴴ A` to `C^(1/2) Aᴴ A C^(1/2)`, so the law is
`Δ(C)^(−θl) etr(C⁻¹ X)` times the image of `π^(−θlm) Lebesgue` under `gramH`, which is the Gram
measure. Its Laplace transform is that of `gramMeasure` at `I + C^(1/2) S C^(1/2)`, which is
`Δ^(−θl)` (RieszDistributionsAndFractionalIntegralsOnMatrixCones §§5.1, 5.2, the Riesz distribution
`R_(θl)` represented by the Gram measure, and its Laplace transform). For `l ≥ m` the Gram measure
is `R_(θl)` with its density (RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1), which is
`gammaLaw`. Real identification: the rows of `A C^(1/2)` are independent centred Gaussian vectors
with covariance `C/2`, and `C^(1/2) Aᵀ A C^(1/2)` is their Gram sum, which is Tau Ceti's
`TauCeti.Probability.wishartGram`, and the law of each row is Mathlib's
`ProbabilityTheory.multivariateGaussian` with covariance `C/2`. Over `ℝ`, the
third conjunct is `wishartLaw_real` composed with Tau Ceti's
integral_exp_neg_trace_mul_wishartGramMeasure and the fourth is Tau Ceti's
wishartGramMeasure_eq_nonsingularWishartMeasure with `gammaLaw_real`
(StandardDistributions §6.4); the new content of 1.2 is the complex field and the Gram-measure
form for every `l`.

Rank and support are consumed, not restated: through the density factor, almost every sample has
rank `min(l, m)` and the support is the positive semidefinite matrices of rank at most `l`
(RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1); over `ℝ` the rank bound is Tau
Ceti's `TauCeti.Probability.ae_rank_le_wishartGramMeasure`, the singularity to `dX` for `l < m` is
`TauCeti.Probability.mutuallySingular_wishartGramMeasure_symmetricLebesgue`, and the exact rank is
StandardDistributions §6.4.

*Needs:* 1.1; RieszDistributionsAndFractionalIntegralsOnMatrixCones §§5.1, 5.2; Mathlib
`MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`; Tau Ceti
`TauCeti.Probability.wishartGramMeasure`, `TauCeti.Probability.wishartGram`,
integral_exp_neg_trace_mul_wishartGramMeasure, wishartGramMeasure_eq_nonsingularWishartMeasure;
StandardDistributions §6.4.

**Checks.**
- `m = 2`, the matrices `C`, `S` of 1.1, Monte Carlo with `4 · 10⁵` Gaussian samples:
  `l = 1`: `0.58297 ± 0.00046` against `Δ(I + C^(1/2) S C^(1/2))^(−1/2) = 0.58397` (`ℝ`),
  `0.35232 ± 0.00041` against `0.35273` (`ℂ`); `l = 3`: `0.19952 ± 0.00031` against `0.19914`
  (`ℝ`), `0.04401 ± 0.00011` against `0.04389` (`ℂ`).
- `l = 1 < m = 2`: the largest `|det X|` over the samples is below `4 · 10⁻¹⁴`, the rank-one
  support; the mean of `X₁₁` is `lθ C₁₁` (`0.7526` against `0.75` over `ℝ`).
- Negative control: Gaussian entries of variance `1`, the density `etr(Aᴴ A/2)` of standard
  normal entries, give `0.42660` (`ℝ`, `l = 1`) and `0.00694` (`ℂ`, `l = 3`), not the formula.
- `m = 1`: the law of `c Σ |aᵢ|²` over `l` entries is the scalar gamma law of shape `lθ`, scale `c`.

### 1.3 Zonal moments

- **Zonal moments of the Gram law** (`integral_zonal_wishartLaw`): for every `l`, `C > 0`,
  self-adjoint `Y` and partition `κ`, `C_κ(X^(1/2) Y X^(1/2))` is integrable for the Gram law and
  `E C_κ(X^(1/2) Y X^(1/2)) = [θl]_κ C_κ(C^(1/2) Y C^(1/2))` (Muirhead, Corollary 7.2.8, p. 251,
  for the real Wishart law with `n > m − 1`, as `2^k (n/2)_κ C_κ(ΣB)`).
- **Moments of the gamma law** (prose): for `a > r`, `C > 0`, self-adjoint `Y` and every `κ`,
  `E C_κ(X^(1/2) Y X^(1/2)) = [a]_κ C_κ(C^(1/2) Y C^(1/2))` under `P_(a,C)`; for complex `s` with
  `Re s > r − a`, `E Δ(X)^s = Δ(C)^s Γ_m(a + s)/Γ_m(a)`; and `E X = a C`.

*Proof route.* For `l ≥ m` both statements are the zonal Laplace integral
(ZonalPolynomialsOfMatrixArgument §5.4) at `S = C⁻¹` with the free argument `Y`, divided by the
normalization of 1.1; this is also the gamma-law moment for every `a > r`. For `l < m`: the zonal
polynomial is a polynomial of degree `|κ|` in the entries, and `C^(1/2) Aᴴ A C^(1/2)` is the sum of
`l` independent rank-one terms, so expanding the degree-`|κ|` polynomial in the sum and taking
expectations term by term shows that `E C_κ(X^(1/2) Y X^(1/2))` is a polynomial in `l` of degree at
most `|κ|`; so is `[θl]_κ`. The two agree for every `l ≥ m`, so they agree for every `l`
(`Polynomial.eq_of_infinite_eval_eq`). Integrability: `|C_κ(Z)| ≤ C_κ(I) ρ^|κ|` for `−ρI ≤ Z ≤ ρI`,
from the bound `|Φ_κ| ≤ ρ^|κ|` (ZonalPolynomialsOfMatrixArgument §3.3) and `C_κ = C_κ(I) Φ_κ` (its
*Conventions*) and Gaussian moments of all orders. The determinant moment: the gamma integral
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1) at `a + s`; the mean: `κ = (1)` with `Y` running
over a basis. Over `ℝ` the determinant moment at real `s` and the mean are `gammaLaw_real` composed
with Tau Ceti's integral_rpow_det_nonsingularWishartMeasure and
integral_id_nonsingularWishartMeasure (StandardDistributions §§6.4, 6.5); the new content is the
complex field, complex `s` and the zonal moments.

*Needs:* 1.1, 1.2; ZonalPolynomialsOfMatrixArgument §§3.3, 5.4;
GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1; Mathlib `Polynomial.eq_of_infinite_eval_eq`;
StandardDistributions §§6.4, 6.5; Tau Ceti integral_rpow_det_nonsingularWishartMeasure,
integral_id_nonsingularWishartMeasure.

**Checks.**
- `m = 2`, `C` of 1.1, `Y = [[1, 0.3], [0.3, −2]]` (`ℝ`) and `[[1, 0.3 + 0.2i], [0.3 − 0.2i, −2]]`
  (`ℂ`), Monte Carlo `4 · 10⁵`: `l = 1`, `κ = (2)`: `2.1819 ± 0.0099` against
  `[1/2]_(2) C_(2) = 2.1883` (`ℝ`), `4.1925 ± 0.0151` against `4.1822` (`ℂ`); `l = 3`, `κ = (1, 1)`:
  `−4.3742 ± 0.0107` against `−4.3472` (`ℝ`), `−12.1551 ± 0.0193` against `−12.1410` (`ℂ`).
- `l = 1`, `κ = (1, 1)`: `[θ]_(1,1) = θ(θ − θ) = 0`, and `C_(1,1)` of a rank-one argument is `0`;
  both sides vanish exactly.
- Negative control: the scalar Pochhammer `(lθ)_|κ|` in place of `[lθ]_κ` gives `−2.1736` (`ℝ`)
  and `−4.0470` (`ℂ`) at `l = 1`, `κ = (1, 1)`, against the exact `0`.
- Gamma law, `a = 2.3`: `κ = (2)` gives `22.1687 ± 0.0397` against `[a]_κ C_κ = 22.1456` (`ℝ`);
  `E Δ(X)^s` at `s = 0.7 + 0.4i` gives `1.8368 + 1.4577i` against `1.8367 + 1.4557i` (`ℝ`) and
  `1.4679 + 0.8469i` against `1.4694 + 0.8483i` (`ℂ`).

## Layer 2: the noncentral law

### 2.1 The noncentral law and its Laplace transform

- **Noncentral law** (`noncentralLaw_laplace`): for `a > r` and `H ≥ 0`, the noncentral law is a
  probability measure, and for every `S ≥ 0`,
  `∫ etr(S X) dP = Δ(I + S)^(−a) etr(H − H (I + S)⁻¹)` (Muirhead, Theorem 10.3.2, p. 442, the
  density, with the remark on p. 443 for real `n > m − 1`; Theorem 10.3.3, p. 444, the
  characteristic function; Constantine, Theorem 4, (37), p. 1278).
- **General scale** (prose): for `C > 0`, the image of the noncentral law of `(a, H)` under
  `X ↦ C^(1/2) X C^(1/2)` has Laplace transform
  `Δ(I + C^(1/2) S C^(1/2))^(−a) etr(H − H (I + C^(1/2) S C^(1/2))⁻¹)`; in Muirhead's terms,
  `C = 2Σ` and `H = Σ^(−1/2) MᵀM Σ^(−1/2)/2`, which has the eigenvalues of `Ω/2` for Muirhead's
  `Ω = Σ⁻¹ MᵀM` (p. 442); Constantine's `Ω = ½ M M′ Σ⁻¹` (p. 1278) is the transposed form with the
  factor `½` included.

*Proof route.* Laplace transform: the density is `etr(H)` times
`etr((I + S) X) 𝓘_a(X^(1/2) H X^(1/2))` against `R_a`, and the Laplace characterization of `𝓘_a`
(BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.1, at the point `I + S` with the free
argument `H`) gives `Δ(I + S)^(−a) etr(−(I + S)⁻¹ H)`. At `S = 0` the total mass is
`etr(H) etr(−H) = 1`. The density is nonnegative because every coefficient of `₀F₁` with a real
lower parameter `a > r` is positive and `C_κ ≥ 0` on positive semidefinite arguments
(ZonalPolynomialsOfMatrixArgument §4.2). General scale: the change of variables of 1.1.

*Needs:* 1.1; BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.1;
ZonalPolynomialsOfMatrixArgument §4.2.

**Checks.**
- `m = 1`, quadrature: at `(a, H) = (1.7, 0.9)` the mass is `1.0000000000` and the transform at
  `s = 0.6` is `0.3209383695` both ways; at `(0.6, 2.5)`, `s = 1.3`, `0.1476679729` both ways.
- `m = 2`, `a = 2.3`, `H = [[0.9, 0.3], [0.3, 0.4]]`, `S` of 1.1 (`ℝ`), sampling `P_(a,(I+S)⁻¹)`
  and averaging `𝓘_a(X^(1/2) H X^(1/2))` through degree `40`: `0.07033 ± 0.00006` against the
  formula `0.07025`; with `H = [[0.9, 0.3 + 0.2i], [0.3 − 0.2i, 0.4]]` (`ℂ`) `0.07219 ± 0.00007`
  against `0.07226`.
- Negative control: `𝒥_a` in place of `𝓘_a` gives `0.01532` (`ℝ`) and `0.01520` (`ℂ`).
- Negative control: dropping `etr(H)` from the density gives transforms `0.789381` and
  `1.798964` at the two `m = 1` points, the second above `1`.
- `H = 0`: the law is `P_(a,I)`, since `𝓘_a(0) = 1`.

### 2.2 The shifted Gram model

- **Shifted Gram matrix** (`map_noncentralGram`): for every `l` and every `B ∈ 𝕜^(l×m)`, with `A`
  standard Gaussian and `H = Bᴴ B`, the Laplace transform of the law of `(A + B)ᴴ(A + B)` at
  `S ≥ 0` is `Δ(I + S)^(−θl) etr(H − H (I + S)⁻¹)`, and for `l ≥ m` the law is the noncentral
  law of shape `θl` and noncentrality `H` (Muirhead, Theorem 10.3.2, p. 442; Constantine,
  (34), p. 1278, the Laplace transform of `S = XX′`, and Theorem 4, (37), p. 1278).

*Proof route.* Laplace transform: `tr(S (A + B)ᴴ(A + B))` is a sum over the `l` rows, so the
integral factors into `l` Gaussian integrals on `𝕜^m`, for the row `bᵣ` of `B` equal to
`Δ(I + S)^(−θ) exp(−|bᵣ|² + bᵣ (I + S)⁻¹ bᵣᴴ)` by completing the square
(`GaussianFourier.integral_cexp_neg_mul_sq_norm_add` after the unitary diagonalization of `S`); the
product over the rows is the formula, since `Σᵣ bᵣ M bᵣᴴ = tr(H M)`. For `l ≥ m`: the transforms
agree with 2.1 at `a = θl`. Both laws have densities against `dX`: the noncentral law by
definition, and the law of `(A + B)ᴴ(A + B)` because `A + B` has a density on `l × m` matrices and
the image of Lebesgue measure under `A ↦ Aᴴ A` has one on the cone
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5). So Laplace uniqueness for functions
(GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1) identifies them. A direct route through polar
coordinates (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5) and the frame integral
(BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.3, at `A' = 2 B X^(1/2)`) gives the density
itself.

*Needs:* 2.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§3.5, 4.1; Mathlib
`GaussianFourier.integral_cexp_neg_mul_sq_norm_add`.

**Checks.**
- `m = 2`, `S` of 1.1, `B` the first `l` rows of `[[0.8, −0.3], [0.2, 0.5], [−0.4, 0.6]]` (`ℝ`;
  over `ℂ` plus `i` times the rows of `[[0.1, 0.4], [−0.3, 0], [0.2, −0.1]]`), Monte Carlo
  `4 · 10⁵`: `l = 1`: `0.49299 ± 0.00045` against `0.49240` (`ℝ`), `0.30246 ± 0.00036` against
  `0.30231` (`ℂ`); `l = 3`: `0.15150 ± 0.00025` against `0.15202` (`ℝ`), `0.03596 ± 0.00009`
  against `0.03586` (`ℂ`).
- Negative control: `H (I + S)` in place of `H (I + S)⁻¹` gives `0.93881` (`ℝ`, `l = 1`) and
  `0.15632` (`ℂ`, `l = 3`).
- `B = 0`: the central Gram law of 1.2 at `C = I`.

### 2.3 The scalar case

- **Noncentral chi-squared** (`noncentralLaw_real_one`): at `m = 1` over `ℝ`, for `a > 0` and
  `H ≥ 0`, the image of the noncentral law under `x ↦ 2x` is Tau Ceti's
  `TauCeti.Probability.noncentralChiSquaredMeasure (2a) (2H)`.

*Proof route.* Both laws are probability measures on `[0, ∞)` with the moment generating function
`(1 − 2t)^(−a) exp(2Ht/(1 − 2t))` for `t ≤ 0`: for the left side by 2.1 at `S = −2t`, for the right
side by Tau Ceti's noncentral chi-squared moment generating function (theorem
mgf_id_noncentralChiSquaredMeasure, in the module
`TauCeti/Probability/Distributions/NoncentralChiSquared/Transforms.lean`). Both laws have
densities on `(0, ∞)`, the right side as a Poisson mixture of chi-squared laws with `2a + 2k > 0`
degrees of freedom, so Laplace uniqueness for functions
(GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 at `m = 1`) identifies them.
At `a = l/2` Tau Ceti also gives the law as that of `‖x‖²` for a Gaussian vector with mean of
squared norm `2H` (theorem map_norm_sq_multivariateGaussian_noncentral, in `Gaussian.lean` of the
same directory), which is 2.2 at `m = 1`.

*Needs:* 2.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1; Tau Ceti
`TauCeti.Probability.noncentralChiSquaredMeasure` and its moment generating function.

**Checks.**
- `(a, H) = (1.7, 0.9)`, `s = 0.6`: the transform `0.3209383695` of 2.1 equals Tau Ceti's moment
  generating function `(1 − 2t)^(−2a/2) exp(2H t/(1 − 2t))` at `t = −s/2`; at `(0.6, 2.5)`,
  `s = 1.3`, both are `0.1476679729`.
- `H = 0`: the chi-squared law with `2a` degrees of freedom, the real gamma law of 1.1 at
  `m = 1`, `C = 1`, doubled.
- Negative control: Tau Ceti's moment generating function at noncentrality `H` instead of `2H`
  gives `0.3799345911` and `0.2993124665` at the two points, and at `a` degrees of freedom instead
  of `2a` it gives `0.4785459302` and `0.1895853016`.

## Layer 3: beta laws

### 3.1 The sum and the ratio

- **Sum and ratio** (`map_sum_ratio_gammaLaw`): for `a, b > r` and every `C > 0`, if `X` and `Y`
  are independent with laws `P_(a,C)` and `P_(b,C)`, then `T = X + Y` and `U = T^(−1/2) X T^(−1/2)`
  are independent, `T` has law `P_(a+b,C)` and `U` has the beta law of the first kind, which is a
  probability measure (Gupta–Nagar, Theorem 5.2.4, p. 168, the beta law of the ratio for `n₁ ≥ p`;
  Muirhead, Theorem 3.3.1, p. 109, the beta law and the independence for real parameters, with the
  triangular root of `T`; Mathai–Provost–Haubold, (5.3a.6), p. 306, for the complex density).
- **Reflection** (prose): if `U` has the beta law of `(a, b)` then `I − U` has the beta law of
  `(b, a)`.
- **Zonal moments of the beta law** (prose): for `a, b > r`, self-adjoint `Y` and every `κ`,
  `E C_κ(U^(1/2) Y U^(1/2)) = [a]_κ/[a + b]_κ · C_κ(Y)` (Muirhead, Corollary 7.2.11, p. 255).

*Proof route.* Sum and ratio: first at `C = I`. On the product of cones, the map `(X, Y) ↦ (T, U)`
is a diffeomorphism onto `cone × {0 < U < I}` with inverse
`(T, U) ↦ (T^(1/2) U T^(1/2), T^(1/2)(I − U) T^(1/2))` and Jacobian `Δ(T)^h`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2, the congruence `U ↦ T^(1/2) U T^(1/2)`), and the
product density factors as `R_(a+b)(T) etr(T) · Γ_m(a + b) R_a(U) R_b(I − U)`; the beta integral
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2) gives the total mass `1`. Over `ℝ` this density
identity is proved in lean-SFMAT (see *Prior formalization*). For general `C`, write
`X = C^(1/2) X₀ C^(1/2)` and `Y = C^(1/2) Y₀ C^(1/2)` with `(X₀, Y₀)` at unit scale; then
`T^(1/2) = C^(1/2) T₀^(1/2) Q` for the unitary `Q = T₀^(−1/2) C^(−1/2) T^(1/2)`, a measurable
function of `T₀`, so `U = Qᴴ U₀ Q`. Given `T₀`, `U₀` has the beta law, which is invariant under
unitary congruence, so `U` has the beta law and is independent of `T₀`, hence of `T`. Reflection:
the symmetry of the density under `U ↦ I − U`, `a ↔ b`. Zonal moments: the beta zonal integral
(ZonalPolynomialsOfMatrixArgument §5.5) with the free argument `Y`.

*Needs:* 1.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.2; ZonalPolynomialsOfMatrixArgument
§5.5; Mathlib `MeasureTheory.Measure.prod_eq`, `MeasureTheory.lintegral_prod`.

**Checks.**
- `m = 2`, `a = 2.3`, `b = 1.9`, `C = diag(4, 1)` (`ℝ`) and `C = [[4, 0.5i], [−0.5i, 1]]` (`ℂ`),
  Monte Carlo `4 · 10⁵`: `E U` is `0.5476 I` to three digits in both fields
  (`a/(a + b) = 0.5476`), and `E T₁₁ = 16.8166` (`ℝ`), `16.8001` (`ℂ`) against `(a + b) C₁₁ = 16.8`.
- Zonal moments, `Y = [[1, 0.3], [0.3, −2]]` (`ℝ`), `[[1, 0.3 + 0.2i], [0.3 − 0.2i, −2]]` (`ℂ`):
  `κ = (2)`: `1.31767 ± 0.00132` against `[a]_κ/[a + b]_κ C_κ(Y) = 1.31597` (`ℝ`),
  `1.08896 ± 0.00126` against `1.08776` (`ℂ`); `κ = (1, 1)`: `−0.74268 ± 0.00076` against
  `−0.74239` (`ℝ`), `−0.47438 ± 0.00056` against `−0.47386` (`ℂ`).
- Independence: `E[U₁₁ T₁₁] = 9.2045 ± 0.0096` against `E U₁₁ · E T₁₁ = 9.2048` (`ℝ`),
  `9.2047 ± 0.0096` against `9.2039` (`ℂ`).
- Negative control: unequal scales, `X` with law `P_(a,C)` and `Y` with law `P_(b,I)`, give
  `E U = diag(0.7860, 0.5198)` (`ℝ`) and `diag(0.7789, 0.4841)` (`ℂ`), not a multiple of `I`.
- The eigenvalue density of the beta law (4.1) has total mass `1.0000000000` in both fields.

### 3.2 The beta law of the second kind

- **Ratio at unit scale** (`map_ratio_gammaLaw`): for `a, b > r`, if `X` and `Y` are independent
  with laws `P_(a,I)` and `P_(b,I)`, then `V = Y^(−1/2) X Y^(−1/2)` has the beta law of the second
  kind, which is a probability measure (Gupta–Nagar, Theorem 5.2.5, p. 169;
  Mathai–Provost–Haubold, (5.3a.7), p. 306, for the complex density).
- **The kinds and inversion** (prose): if `V` has the beta law of the second kind of `(a, b)`,
  then `V⁻¹` has that of `(b, a)`, `(I + V)^(−1/2) V (I + V)^(−1/2)` has the beta law of the first
  kind of `(a, b)` and `(I + V)⁻¹` that of `(b, a)`; conversely `(I − U)^(−1/2) U (I − U)^(−1/2)`
  has the second kind of `(a, b)` (Mathai–Provost–Haubold, §5.3.1, p. 305, properties (1)–(6),
  stated for the real case and extended to the complex case on p. 306).

*Proof route.* Ratio: given `Y`, the law of `V` is the image of `P_(a,I)` under the congruence
`X ↦ Y^(−1/2) X Y^(−1/2)`, which is `P_(a,Y⁻¹)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2),
with density `Δ(Y)^a etr(Y V) R_a(dV)`. Integrating over `Y` against `P_(b,I)` (Tonelli) gives
`∫ Δ(Y)^a etr((I + V) Y) R_b(dY) = Γ_m(a + b)/Γ_m(b) · Δ(I + V)^(−(a+b))` by the gamma integral
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1). The kinds: the congruence and inversion
Jacobians (GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2) and the beta integrals of the two kinds
(GammaBetaAndLaplaceIntegralsOnMatrixCones §§3.2, 3.3).

*Needs:* 1.1, 3.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1, 3.2, 3.3; Mathlib
`MeasureTheory.lintegral_prod`.

**Checks.**
- `m = 2`, `a = 2.3`, `b = 4.5`, unit scale, Monte Carlo `4 · 10⁵`: `E V₁₁ = 0.7666 ± 0.0013`
  against `a/(b − h) = 0.7667` (`ℝ`) and `0.9220 ± 0.0017` against `0.9200` (`ℂ`); `E Δ(V)` is
  `0.3949 ± 0.0012` against `∏ᵢ (a − θi)/(b − 1 − θi) = 0.3943` (`ℝ`) and `0.3431 ± 0.0012`
  against `0.3417` (`ℂ`).
- Negative control: the unit scale is needed. With the common scale `C` of 3.1,
  `E V₁₁ = 0.7303 ± 0.0012` (`ℝ`) and `0.8284 ± 0.0015` (`ℂ`), not `a/(b − h)`.
- `m = 1`: the scalar beta-prime law `v^(a−1)(1 + v)^(−a−b)/B(a, b)`.

## Layer 4: latent roots

### 4.1 The joint law of the latent roots

- **Latent roots at a general scale** (`lintegral_eigvals_gammaLaw`): for `a > r`, `C > 0` and
  every measurable symmetric `f ≥ 0` on `ℝ^m`,
  `∫ f(eigvals X) P_(a,C)(dX)` is the integral over `(0, ∞)^m` of `f(x)` times
  `(c_m/m!) ∏_(i<j) |xᵢ − xⱼ|^d ∏ᵢ xᵢ^(a−h)/(Γ_m(a) Δ(C)^a) · ₀F₀(−diag(x), C⁻¹)` (Muirhead,
  Theorem 3.2.18, p. 106, for the real Wishart law with general `Σ` and `n > m − 1`).
- **Unit scale and the beta law** (prose): at `C = I` the factor is `etr(x)`, the Laguerre
  ensemble; the eigenvalues of `U` with the beta law of 3.1 have density
  `(c_m/m!) ∏_(i<j) |xᵢ − xⱼ|^d ∏ᵢ xᵢ^(a−h) (1 − xᵢ)^(b−h)/B_m(a, b)` on `(0, 1)^m`, the Jacobi
  ensemble, with `B_m(a, b) = Γ_m(a) Γ_m(b)/Γ_m(a + b)` (Forrester, Proposition 3.2.2, (3.16),
  p. 91, and Proposition 3.6.1, (3.74), p. 111, for `β = 1, 2, 4` and natural parameters). For
  natural parameters and `β = 1, 2` these are [RandomMatrices](../RandomMatrices/README.md) §5.3;
  the bullet extends them to real `a, b > r` and to the matrix beta law of 3.1.
- **The complex field** (prose): for `𝕜 = ℂ` and `C⁻¹` with distinct eigenvalues `c`, the factor
  is `(∏_(j<m) j!) det[exp(−xᵢ cⱼ)]/(V(−x) V(c))`, the Harish-Chandra–Itzykson–Zuber form.
- **General Jack parameter** (prose): for `k > 0`, `μ > k(m − 1)` and `c` with positive entries,
  `J_k(−c, x) Δ(x)^(μ−μ₀−1) ω_k(x) Δ(c)^μ/Γ_n(k; μ·1)`, with `n = m` and `μ₀ = k(m − 1)`, is a
  probability density on `(0, ∞)^m`, in the notation of
  [JackIntegralTransforms](../JackIntegralTransforms/README.md) §2.2 at `λ = 0`; at `k = θ` it is
  the density of the first bullet with `μ = a` and `c` the eigenvalues of `C⁻¹`.

*Proof route.* Latent roots: polar coordinates on the cone
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.4) write `∫ g dX` as `c_m` times the integral over
the decreasing chamber of `|V(x)|^d ∫_U g(U diag(x) Uᴴ) dU`; with `g = f ∘ eigvals` times the
density of `P_(a,C)`, the unitary integral of `etr(C⁻¹ U diag(x) Uᴴ)` is `₀F₀(−diag(x), C⁻¹)`
by the orbital integral (HypergeometricFunctionsOfMatrixArgument §3.2), and symmetrizing over the
`m!` orderings replaces the chamber by `(0, ∞)^m`; the diagonal set where entries coincide is
Lebesgue-null. Unit scale: `₀F₀(−x, I) = etr(x)` (HypergeometricFunctionsOfMatrixArgument §2.2);
the beta law through polar coordinates of its density. The complex field: the determinant form of
the orbital integral (HypergeometricFunctionsOfMatrixArgument §3.2 in prose, from
[RandomMatrices](../RandomMatrices/README.md) §5.4). General Jack parameter: the identification
of `₀F₀(X, Y)` with `J_θ` (HypergeometricFunctionsOfMatrixArgument §3.2 in prose) and Macdonald's
Laplace identity at `λ = 0` and `z = c`.

*Needs:* 1.1, 3.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §2.4;
HypergeometricFunctionsOfMatrixArgument §§2.2, 3.2; RandomMatrices §5.4; JackIntegralTransforms
§2.2; Tau Ceti `TauCeti.selfAdjointDiagonal`, `TauCeti.haarProb`,
`Matrix.UnitaryGroup.selfAdjointConj`; Mathlib `Matrix.IsHermitian.eigenvalues`.

**Checks.**
-  `m = 2`, `c_2/2! = π/2` in both fields. The kernel `₀F₀(−diag(x), diag(c))` by its zonal series
  through degree `40` and in closed form (`ℝ`:
  `exp(−(x₁ + x₂)(c₁ + c₂)/2) I₀((x₁ − x₂)(c₁ − c₂)/2)`; `ℂ`: the determinant form) agree to ten
  digits: at `x = (1.3, 0.4)`, `c = (1, 2)` both are `0.0820848613` (`ℝ`) and `0.0807437332` (`ℂ`);
  Haar Monte Carlo gives `0.08205 ± 0.00002` and `0.08074 ± 0.00002`.
- `m = 2`, `a = 2.3`, `C = diag(1, 2)`: the eigenvalue density has mass `1.00000000` and gives
  `E exp(−0.3 tr X) = 0.18554717 = Δ(I + 0.3 C)^(−a)` in both fields; Monte Carlo
  `0.18569 ± 0.00011` (`ℝ`), `0.18539 ± 0.00011` (`ℂ`).
- Negative control: the kernel at `C` in place of `C⁻¹` gives mass `0.0412`.
- Negative control: the beta eigenvalue density without the factor `1/m!` has mass `2`.

### 4.2 The interval probability and the largest root

- **Interval probability** (`gammaLaw_coneInterval`): for `a > r` and `C, T > 0`,
  `P_(a,C)(0 < X < T) = Γ_m(h)/Γ_m(a + h) · (Δ(T)/Δ(C))^a ₁F₁(a; a + h; −T^(1/2) C⁻¹ T^(1/2))`
  (Muirhead, Theorem 9.7.1, p. 420, for the real Wishart law with `n > m − 1`).
- **Largest root** (prose): for `t > 0`, `P(λ_max(X) < t)` is the interval probability at
  `T = t I`, `Γ_m(h)/Γ_m(a + h) · (t^m/Δ(C))^a ₁F₁(a; a + h; −t C⁻¹)` (Muirhead, Corollary 9.7.2,
  p. 421, for the real Wishart law). By Kummer's transformation it is also
  `Γ_m(h)/Γ_m(a + h) · (t^m/Δ(C))^a etr(t C⁻¹) ₁F₁(h; a + h; t C⁻¹)`, a series with nonnegative
  terms, whose tail after degree `N` lies in `[0, etr(−t C⁻¹) (t tr C⁻¹)^(N+1)/(N + 1)!]`.
- **The complex field at unit scale** (prose): for `𝕜 = ℂ` and `C = I`,
  `P(λ_max < t) = det[γ(a − m + 1 + j + k, t)]_(j,k<m)/det[Γ(a − m + 1 + j + k)]_(j,k<m)`, with
  `γ` the lower incomplete gamma function.

*Proof route.* Interval probability: substitute `X = T^(1/2) U T^(1/2)`, `dX = Δ(T)^h dU`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2); the probability becomes
`(Δ(T)/Δ(C))^a ∫_(0<U<I) etr(T^(1/2) C⁻¹ T^(1/2) U) R_a(U) dU`, and `R_h(I − U) = 1/Γ_m(h)`, so the
integral is `Γ_m(h)/Γ_m(a + h)` times the Euler integral of `₁F₁(a; a + h; ·)`
(HypergeometricFunctionsOfMatrixArgument §4.2 at `₀F₀(X) = exp(tr X)`, upper parameter `a`, lower
`a + h`). Largest root: `λ_max < t` is `X < t I`. Kummer's form:
GaussAndConfluentFunctionsOfMatrixArgument §3.2; the tail bound:
GaussAndConfluentFunctionsOfMatrixArgument §6.1 with parameters `(h, a + h)`, for which `h > r` and
`a > r`. The complex field: the eigenvalue density of 4.1 at `C = I` is a squared Vandermonde times
`∏ xᵢ^(a−m) e^(−xᵢ)`, and the Andréief identity ([RandomMatrices](../RandomMatrices/README.md) §8.2)
on `[0, t]^m` gives the determinant.

*Needs:* 1.1, 4.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2;
HypergeometricFunctionsOfMatrixArgument §4.2; GaussAndConfluentFunctionsOfMatrixArgument §§3.2,
6.1; RandomMatrices §8.2.

**Checks.**
- `m = 1`: the formula is `(t/c)^a ₁F₁(a; a + 1; −t/c)/Γ(a + 1)`, the regularized lower incomplete
  gamma function: `0.247239539913` both ways at `(a, c, t) = (2.3, 1.7, 2)`, `0.668198285817` at
  `(0.6, 0.5, 0.3)`.
- `m = 2`, `a = 2.3`, `C` of 1.1, `T = [[6, 1], [1, 4]]` (`ℝ`) and `[[6, 1 − 0.5i], [1 + 0.5i, 4]]`
  (`ℂ`), Monte Carlo `1.6 · 10⁶`: `0.75054 ± 0.00034` against `0.75054` (`ℝ`), `0.64423 ± 0.00038`
  against `0.64437` (`ℂ`); largest root at `t = 5`: `0.67693` against `0.67666` (`ℝ`), `0.62265`
  against `0.62314` (`ℂ`).
- Negative control: the scalar lower parameter `a + 1` in place of `a + h` gives `0.32285` (`ℝ`)
  and `0.11103` (`ℂ`).
- The complex field at unit scale, `m = 2`: the Andréief determinant and the `₁F₁` formula agree,
  `0.754549865904` at `(a, t) = (2.3, 5)` and `0.0763757888985` at `(1.4, 0.8)`; the product of
  scalar laws gives `0.92832899` and `0.31804765` instead (negative control).

### 4.3 Projections and frames

- **Projection integral** (`integral_exp_projection`): for `m ≤ l` and self-adjoint `B` of size
  `l`, `∫_(U(l)) exp⟨B, U P Uᴴ⟩ dU = ₁F₁(mθ; lθ; B)`, with `P` the projection onto the first `m`
  coordinates (Chikuse, (2.3.22), p. 38, and (2.3.3), p. 33, for the real case).
- **Bingham and Langevin laws** (prose): for `m ≤ l`, `B` self-adjoint of size `l` and
  `F ∈ 𝕜^(l×m)`, the laws on `m`-frames `Z = U E` in `𝕜^l`, `U` Haar distributed, with densities
  `etr(−Zᴴ B Z)/₁F₁(mθ; lθ; B)` and `exp(Re tr(Fᴴ Z))/𝓘_(lθ)(Fᴴ F/4)` against the uniform law, are
  probability measures (Chikuse, (2.3.3), p. 33, and (2.3.1), p. 31, for the real case).

*Proof route.* Projection integral: by the orbital integral of size `l`
(HypergeometricFunctionsOfMatrixArgument §3.2) the average is `₀F₀(B, P)` in rank `l`. The zonal
polynomials at `P = diag(I_m, 0)` vanish for partitions with more than `m` parts, and for the
others `C_κ(P)/C_κ(I_l) = C_κ(I_m)/C_κ(I_l) = [mθ]_κ/[lθ]_κ` by bordering with zeros
(HypergeometricFunctionsOfMatrixArgument §2.3) and the product formula of `zonalAtOne`, whose
factor `∏ (n + α j − i)` is `θ^(−|κ|) [nθ]_κ`; so `₀F₀(B, P) = Σ_κ [mθ]_κ/[lθ]_κ C_κ(B)/|κ|!`.
Bingham and Langevin: the normalizers are the projection integral (with `U P Uᴴ = Z Zᴴ`) and the
frame integral (BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.3).

*Needs:* HypergeometricFunctionsOfMatrixArgument §§2.3, 3.2;
BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.3; Tau Ceti `TauCeti.haarProb`,
`Matrix.UnitaryGroup.selfAdjointConj`.

**Checks.**
-  `l = 2`, `m = 1`, `B = [[1.2, −0.7], [−0.7, 0.4]]` (`ℝ`) and
  `[[1.2, −0.7 + 0.5i], [−0.7 − 0.5i, 0.4]]` (`ℂ`), Monte Carlo over `1.6 · 10⁶` unit vectors:
  `2.60308 ± 0.00111` against `₁F₁(1/2; 1; B) = 2.60215` (`ℝ`) and `2.57393 ± 0.00108` against
  `₁F₁(1; 2; B) = 2.57472` (`ℂ`).
- `m = l`: `₁F₁(lθ; lθ; B) = etr(−B)`; at the real `B` above both are `4.953032`.
- Negative control: `₁F₁(θ; 2θ + 1; B)` gives `1.63438` (`ℝ`) and `1.88200` (`ℂ`).
- `m = 0`: `P = 0`, the average is `1`, and `₁F₁(0; lθ; B) = 1`.

## Downstream consumers

- Wilks' `Λ` and Roy's largest-root test in multivariate analysis of variance use the beta laws of
  3.1 with their determinant moments and the largest-root law of 4.2; the complex field gives
  their complex analogues.
- Hotelling-type statistics (a Gaussian vector against an independent Wishart matrix) and
  noncentral quadratic forms use the gamma and Gram laws of Layer 1 and the noncentral law of
  Layer 2 as matrix forms of the scalar laws.
- Directional statistics uses the Bingham and Langevin normalizers of 4.3; the von Mises–Fisher law
  on the sphere is the real one-column Langevin law.

## Scope and ownership

This roadmap owns:
- `gaussMatrix`, `wishartLaw`, `gammaLaw` with their transforms, real identifications and zonal
  moments (Layer 1);
- `noncentralLaw` with its transform, the shifted Gram model and the scalar identification
  (Layer 2);
- `betaLaw`, `betaPrimeLaw` and the independence of the sum and the ratio (Layer 3);
- `eigvals`, `standardProjection`, the latent-root law at a general scale, the interval and
  largest-root probabilities and the projection integral (Layer 4).

It does not own:
- the real Wishart laws, their Laplace transforms, Bartlett decomposition, determinant and mean
  moments and convolution ([StandardDistributions](../StandardDistributions/README.md) §§6.3–6.5
  and Tau Ceti), which this roadmap consumes for the real field and extends to the complex field
  and to the Riesz-measure form;
- the eigenvalue laws of the Laguerre and Jacobi ensembles at unit scale for natural parameters
  and `β = 1, 2`, the β-ensembles and their bidiagonal models
  ([RandomMatrices](../RandomMatrices/README.md) §5.3), the Harish-Chandra–Itzykson–Zuber integral
  (§5.4) and the Andréief identity (§8.2);
- the Dunkl kernels and the Laplace and Selberg integrals for a general Jack parameter
  ([JackIntegralTransforms](../JackIntegralTransforms/README.md) §§1.2, 2.1, 2.2);
- the scalar noncentral chi-squared law (StandardDistributions §10.5 and Tau Ceti);
- the statistics built from these laws, from which nothing is consumed: Wilks' `Λ` as a product of
  scalar betas ([WilksLambdaAndMANOVA](../WilksLambdaAndMANOVA/README.md), Layers 2–3), noncentral
  quadratic forms and Cochran's theorem ([NoncentralQuadraticFormsAndGeneralizedCochran][NQF],
  Layers 2–3), Hotelling's statistic
  ([QuadraticFormsAndMultivariateTests](../QuadraticFormsAndMultivariateTests/README.md)
  §§3.2–3.3), and the von Mises–Fisher law on the sphere
  ([CircularDataInference](../CircularDataInference/README.md), Layer 1).

## Exact supplier contracts

### From Mathlib

- `Matrix.IsHermitian.eigenvalues`: the latent roots (4.1).
- `MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar`: the Jacobian of `A ↦ A C^(1/2)`
  (1.2).
- `Polynomial.eq_of_infinite_eval_eq`: the extension to `l < m` (1.3).
- `GaussianFourier.integral_cexp_neg_mul_sq_norm_add`: the Gaussian row integrals (2.2).
- `MeasureTheory.Measure.prod_eq`, `MeasureTheory.lintegral_prod`: product laws and Tonelli (3.1,
  3.2).

### From Tau Ceti

- `TauCeti.Probability.nonsingularWishartMeasure`: the real gamma law (1.1).
- integral_exp_neg_trace_mul_nonsingularWishartMeasure (module `Wishart/Transforms.lean`) and
  nonsingularWishartMeasure_conv_nonsingularWishartMeasure (`Wishart/CharFun.lean`): the real
  Laplace transform and sum law (1.1).
- `TauCeti.Probability.wishartGramMeasure`, `TauCeti.Probability.wishartGram`,
  `TauCeti.Probability.ae_rank_le_wishartGramMeasure`,
  `TauCeti.Probability.mutuallySingular_wishartGramMeasure_symmetricLebesgue`: the real Gram law,
  its rank bound and its singularity for `l < m` (1.2).
- integral_exp_neg_trace_mul_wishartGramMeasure (`Wishart/Transforms.lean`) and
  wishartGramMeasure_eq_nonsingularWishartMeasure (`Wishart/Agreement.lean`): the real Gram
  transform and the agreement for `l ≥ m` (1.2).
- integral_rpow_det_nonsingularWishartMeasure (`Wishart/Determinant.lean`) and
  integral_id_nonsingularWishartMeasure (`Wishart/Moments.lean`): the real determinant moments and
  mean (1.3).
- `TauCeti.Probability.noncentralChiSquaredMeasure`, with mgf_id_noncentralChiSquaredMeasure
  (`NoncentralChiSquared/Transforms.lean`) and map_norm_sq_multivariateGaussian_noncentral
  (`NoncentralChiSquared/Gaussian.lean`): the scalar noncentral law (2.3).

The declarations named without code spans are in Tau Ceti modules under
`TauCeti/Probability/Distributions/` that no statement here needs; they are consumed by the routes
and not imported.
- `TauCeti.selfAdjointDiagonal`, `TauCeti.haarProb`, `Matrix.UnitaryGroup.selfAdjointConj`: the
  eigenvalue functions and the unitary groups (4.1, 4.3), also through the copied definitions.

### From [GammaBetaAndLaplaceIntegralsOnMatrixCones][GammaBeta]

The definitions of its *Conventions* listed above and `frameEmbedding` (§3.5); §2.1 (the coordinate
measure, equal over `ℝ` to Tau Ceti's symmetric Lebesgue measure); §2.2 (congruence and inversion of
the cone and their Jacobians); §2.4 (polar coordinates of the cone with `spectralConstant`); §3.1
(the gamma integral, equal over `ℝ` to Tau Ceti's multivariate gamma function); §3.2 (the beta
integral of the first kind); §3.3 (the beta integral of the second kind); §3.5 (polar coordinates of
rectangular matrices, for the density of the shifted Gram law and the direct route of 2.2); §4.1
(Laplace uniqueness on the cone); §4.3 (the tube Laplace transform of `Δ^a`).

### From RieszDistributionsAndFractionalIntegralsOnMatrixCones

`rieszDensity` (§2.1), `gramH` and `gramMeasure` (§5.1); §5.1 (the Gram measure represents
`R_(θj)`, its rank and support, and its density for `j ≥ m`); §5.2 (the Laplace transform of a
Riesz distribution).

### From ZonalPolynomialsOfMatrixArgument

The definitions of its *Conventions* listed above; §3.3 (the bound `|C_κ(X)| ≤ C_κ(I) ρ^|κ|`);
§4.2 (positivity); §5.4 (the Laplace integral of `C_κ` with a free argument); §5.5 (the beta
integral of `C_κ`).

### From HypergeometricFunctionsOfMatrixArgument

The definitions of its *Conventions* listed above, including `pfqTwo`; §2.1 (absolute convergence);
§2.2 (`₀F₀(X) = exp(tr X)`); §2.3 (bordering with zeros); §3.2 (the orbital integral, with its
complex determinant form and the identification with `J_θ` in prose); §4.2 (the beta recurrence,
here the Euler integral of `₁F₁`).

### From GaussAndConfluentFunctionsOfMatrixArgument

§3.2 (Kummer's transformation); §6.1 (the truncation bound).

### From BesselFunctionsOfMatrixArgumentAndHankelTransforms

`besselI` (§1.1) and `rieszMeasure` (§4.1); §2.1 (the Laplace characterization of `𝓘_b`); §2.3
(the frame integrals).

### From StandardDistributions, RandomMatrices and JackIntegralTransforms

[StandardDistributions](../StandardDistributions/README.md) §§6.3–6.5 for the real gamma and
Wishart laws through Tau Ceti; [RandomMatrices](../RandomMatrices/README.md) §5.4 (the
Harish-Chandra–Itzykson–Zuber integral) and §8.2 (the Andréief identity);
[JackIntegralTransforms](../JackIntegralTransforms/README.md) §2.2 (Macdonald's Laplace identity).

## Beyond this roadmap

- The quaternionic field (`θ = 2`): the laws and the polar coordinates need the compact
  symplectic group `Sp(m)` and its Haar measure.
- Latent roots of the noncentral law, with the two-argument `₀F₁`, and the latent roots of the
  ratio at a general scale, with the two-argument `₁F₀` and `₂F₁` (Muirhead, Chapters 9 and 10;
  James 1964).
- Asymptotic expansions of latent-root laws for large samples and the laws of canonical
  correlations.
- The Wishart laws on abstract symmetric cones and the Riesz measures outside the continuous part
  of the Gindikin set as laws of degenerate samples beyond the Gram measures.

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`5b4696c`, states some targets of this roadmap for real symmetric matrices in
`SFMAT/Distributions/`: in `Gamma.lean` the Laplace transform, the zonal moments and the interval
probability of the gamma density (1.1, 1.3, 4.2); in `Transforms.lean` the noncentral Laplace
transform and the projection integral (2.1, 4.3); and in `Characterization.lean` the independence of
sum and ratio, the eigenvalue law and its mass, and a characterization of the parameters with a
gamma probability law (3.1, 4.1; the last is RieszDistributionsAndFractionalIntegralsOnMatrixCones
§5.2). These are admitted. It proves without `sorry` (`#print axioms`) the definition lemma of the
gamma density in `Basic.lean` and, in `Transforms.lean`, gamma_sum_ratio: the product of two gamma
densities of common scale, written in `T` and `U` with the Jacobian `Δ(T)^h`, is a gamma density in
`T` times a beta density in `U`, the density identity of the route of 3.1. The project
[lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`, has no
matrix-variate distributions in `DLMF/MatrixArgument/`. Neither project proves anything about the
complex Hermitian case.

## References

- Y. Chikuse, *Statistics on Special Manifolds*, Lecture Notes in Statistics **174**, Springer,
  2003.
- A. G. Constantine, Some non-central distribution problems in multivariate analysis, *Annals of
  Mathematical Statistics* **34** (1963), 1270–1285.
- P. J. Forrester, *Log-Gases and Random Matrices*, London Mathematical Society Monographs **34**,
  Princeton University Press, 2010.
- A. K. Gupta and D. K. Nagar, *Matrix Variate Distributions*, Chapman & Hall/CRC Monographs and
  Surveys in Pure and Applied Mathematics **104**, 1999.
- A. T. James, Distributions of matrix variates and latent roots derived from normal samples,
  *Annals of Mathematical Statistics* **35** (1964), 475–501.
- A. M. Mathai, S. B. Provost and H. J. Haubold, *Multivariate Statistical Analysis in the Real
  and Complex Domains*, Springer, 2022.
- R. J. Muirhead, *Aspects of Multivariate Statistical Theory*, Wiley, 1982.

[GammaBeta]: ../GammaBetaAndLaplaceIntegralsOnMatrixCones/README.md
[NQF]: ../NoncentralQuadraticFormsAndGeneralizedCochran/README.md
