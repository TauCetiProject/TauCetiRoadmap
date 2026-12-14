import Mathlib
import TauCeti.Analysis.Matrix.SelfAdjoint
import TauCeti.LinearAlgebra.Matrix.Hermitian.Congruence
import TauCeti.MeasureTheory.Measure.SelfAdjointMatrix.Basic
import TauCeti.Probability.Distributions.NoncentralChiSquared.Basic
import TauCeti.Probability.Distributions.Wishart.Basic
import TauCeti.Probability.Distributions.Wishart.Nonsingular
import TauCeti.RepresentationTheory.Compact.Haar
import TauCeti.Topology.Algebra.UnitaryGroup

/-!
# Matrix-variate distributions and latent roots: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The field is a variable `𝕜` with `[RCLike 𝕜]`, so every statement covers real symmetric
(`𝕜 = ℝ`, `θ = 1/2`) and complex Hermitian (`𝕜 = ℂ`, `θ = 1`) matrices at once. The carrier
`Herm 𝕜 m` is Tau Ceti's `selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)`, the carrier of
Tau Ceti's real Wishart laws, so that the real identifications are equalities of measures.

The first sections copy, verbatim, definitions of GammaBetaAndLaplaceIntegralsOnMatrixCones,
ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument,
RieszDistributionsAndFractionalIntegralsOnMatrixCones and
BesselFunctionsOfMatrixArgumentAndHankelTransforms; each copy names its owner and section.

Every law is a measure built with `withDensity` from a nonnegative density or with `map`, and
every Bochner integral is of a bounded continuous function against a probability measure or
carries an integrability conjunct, so that no statement rests on a junk value. Every `pfq` and
`pfqTwo` that is evaluated has at most as many upper as lower parameters, so its series converges
absolutely for every argument.

Every theorem is a target with a `sorry` proof. The Mathlib and Tau Ceti declarations the README
names are checked at the start of the layer that uses them.
-/

noncomputable section

open MeasureTheory Matrix Complex
open scoped ENNReal NNReal ComplexOrder MatrixOrder TauCeti.SelfAdjointMatrix

namespace TauCetiRoadmap.MatrixVariateDistributionsAndLatentRoots

/-! ## Copies of definitions of GammaBetaAndLaplaceIntegralsOnMatrixCones -/

/-- The real vector space of `m × m` self-adjoint matrices over `𝕜`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
abbrev Herm (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Type _ :=
  selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)

/-- Finite-dimensionality of the carrier. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
instance hermFiniteDimensional {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} :
    FiniteDimensional ℝ (Herm 𝕜 m) :=
  FiniteDimensional.finiteDimensional_submodule _

/-- `θ = d / 2`, where `d = dim_ℝ 𝕜`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def theta (𝕜 : Type*) [RCLike 𝕜] : ℝ := (Module.finrank ℝ 𝕜 : ℝ) / 2

/-- The real dimension `n = m + θ m (m − 1)` of `Herm 𝕜 m`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def coneDim (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ := m + theta 𝕜 * m * (m - 1)

/-- The exponent `h = 1 + θ (m − 1)`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def dimDivRank (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ := 1 + theta 𝕜 * (m - 1)

/-- The identity matrix as an element of `Herm 𝕜 m`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def idH (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Herm 𝕜 m :=
  ⟨1, (Matrix.isHermitian_one : (1 : Matrix (Fin m) (Fin m) 𝕜).IsHermitian)⟩

/-- The open cone of positive definite matrices. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def posCone (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Set (Herm 𝕜 m) :=
  {X | (X : Matrix (Fin m) (Fin m) 𝕜).PosDef}

/-- The determinant `Δ(X)`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions);
copied verbatim. -/
def hdet {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : ℝ :=
  RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).det

/-- The leading principal minor of order `k`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def leadingMinor {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) (k : Fin (m + 1)) : ℝ :=
  RCLike.re ((X : Matrix (Fin m) (Fin m) 𝕜).submatrix (Fin.castLE k.is_le)
    (Fin.castLE k.is_le)).det

/-- The scalar power `Δ(X)^a`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def detPow {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) (a : ℂ) : ℂ :=
  Complex.exp (a * (Real.log (hdet X) : ℂ))

/-- The real trace pairing `⟨S, X⟩ = Re tr(S X)`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def pairing {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (S X : Herm 𝕜 m) : ℝ :=
  RCLike.re ((S : Matrix (Fin m) (Fin m) 𝕜) * X).trace

/-- Coordinate Lebesgue measure `dX`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def coordVolume (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) :
    Measure (Herm 𝕜 m) :=
  ENNReal.ofReal (2 ^ (-(coneDim 𝕜 m - m) / 2)) • volume

/-- Inversion of a self-adjoint matrix. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def hermInv {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : Herm 𝕜 m :=
  ⟨(X : Matrix (Fin m) (Fin m) 𝕜)⁻¹, Matrix.IsHermitian.inv X.2⟩

/-- The cone gamma function `Γ_m(s)`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def coneGammaVec (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (s : Fin m → ℂ) : ℂ :=
  ((Real.pi ^ ((coneDim 𝕜 m - m) / 2) : ℝ) : ℂ) *
    ∏ j : Fin m, Complex.Gamma (s j - (theta 𝕜 * (j : ℕ) : ℝ))

/-- The scalar cone gamma function `Γ_m(a)`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def coneGamma (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (a : ℂ) : ℂ := coneGammaVec 𝕜 m fun _ => a

/-! ## Copies of definitions of ZonalPolynomialsOfMatrixArgument -/

variable {𝕜 : Type*} [RCLike 𝕜] {m : ℕ}

/-- The symmetrized product `X^(1/2) Y X^(1/2)`, read as the matrix argument of `X Y`. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def sqrtConj (X Y : Herm 𝕜 m) : Herm 𝕜 m :=
  Matrix.selfAdjointConjugate ℝ (CFC.sqrt (X : Matrix (Fin m) (Fin m) 𝕜)) Y

/-- The next part `κ_(j+1)` of a partition coded as a vector, with `κ_(m+1) = 0`. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def nextPart (κ : Fin m → ℕ) (j : Fin m) : ℕ :=
  if h : (j : ℕ) + 1 < m then κ ⟨(j : ℕ) + 1, h⟩ else 0

/-- The polynomial generalized power `Δ_κ(X) = ∏ⱼ Δⱼ(X)^(κⱼ − κⱼ₊₁)`, defined on every
self-adjoint `X` as a product of leading minors with natural exponents. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def minorPower (κ : Fin m → ℕ) (X : Herm 𝕜 m) : ℝ :=
  ∏ j : Fin m, leadingMinor X j.succ ^ (κ j - nextPart κ j)

/-- The partitions of `k` with at most `m` parts, as antitone vectors. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def shapes (m k : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ => Finset.range (k + 1)).filter
    fun κ => (∀ i j : Fin m, i ≤ j → κ j ≤ κ i) ∧ ∑ i, κ i = k

/-- The partitions of size at most `k` with at most `m` parts. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def shapesUpTo (m k : ℕ) : Finset (Fin m → ℕ) :=
  (Finset.range (k + 1)).biUnion (shapes m)

/-- The leg length of the box `(i, j)` of `κ` (zero-based): the number of rows below `i` that
reach column `j`. Owned by ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def legLen {n : ℕ} (κ : Fin n → ℕ) (i : Fin n) (j : ℕ) : ℕ :=
  (Finset.univ.filter fun i' => i < i' ∧ j < κ i').card

/-- The hook product `c_κ(α) = ∏ (α a + l + 1)` of JackIntegralTransforms §1.1a, for a partition
coded as a vector. Owned by ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def hookProd {n : ℕ} (α : ℝ) (κ : Fin n → ℕ) : ℝ :=
  ∏ i, ∏ j ∈ Finset.range (κ i), (α * ((κ i - j - 1 : ℕ) : ℝ) + legLen κ i j + 1)

/-- The hook product `c′_κ(α) = ∏ (α (a + 1) + l)` of JackIntegralTransforms §1.1a, for a
partition coded as a vector. Owned by ZonalPolynomialsOfMatrixArgument (Conventions); copied
verbatim. -/
def hookProd' {n : ℕ} (α : ℝ) (κ : Fin n → ℕ) : ℝ :=
  ∏ i, ∏ j ∈ Finset.range (κ i), (α * (((κ i - j - 1 : ℕ) : ℝ) + 1) + legLen κ i j)

/-- The Jack parameter `α = 1/θ` of the field: `2` for `ℝ`, `1` for `ℂ`. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def jackParam (𝕜 : Type*) [RCLike 𝕜] : ℝ := 1 / theta 𝕜

/-- The value `C_κ(I_m) = α^k k! ∏_(i,j) (m + α j − i) / (c_κ(α) c′_κ(α))`, zero-based boxes. Owned
by ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def zonalAtOne {n : ℕ} (α : ℝ) (κ : Fin n → ℕ) : ℝ :=
  α ^ (∑ i, κ i) * (∑ i, κ i).factorial *
    (∏ i, ∏ j ∈ Finset.range (κ i), ((n : ℝ) + α * j - (i : ℕ))) /
      (hookProd α κ * hookProd' α κ)

/-- The generalized shifted factorial `[a]_κ = ∏ᵢ ∏_(j < κᵢ) (a − θ i + j)`, zero-based `i`. Owned
by ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def shiftedFactorial {n : ℕ} (θ : ℝ) (a : ℂ) (κ : Fin n → ℕ) : ℂ :=
  ∏ i, ∏ j ∈ Finset.range (κ i), (a - ((θ * (i : ℕ) : ℝ) : ℂ) + j)

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The spherical polynomial `Φ_κ(X) = ∫_K Δ_κ(k X kᴴ) dk`, on all of `Herm 𝕜 m`. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def sphericalPoly (κ : Fin m → ℕ) (X : Herm 𝕜 m) : ℝ :=
  ∫ U, minorPower κ (Matrix.UnitaryGroup.selfAdjointConj U X)
    ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin m) 𝕜)

/-- The zonal polynomial `C_κ(X) = C_κ(I) Φ_κ(X)` at `α = 1/θ`. Owned by
ZonalPolynomialsOfMatrixArgument (Conventions); copied verbatim. -/
def zonal (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (κ : Fin m → ℕ)
    (X : Herm 𝕜 m) : ℝ :=
  zonalAtOne (jackParam 𝕜) κ * sphericalPoly κ X

end Haar

/-! ## Copies of definitions of HypergeometricFunctionsOfMatrixArgument -/

/-- The coefficient `∏_(a ∈ A) [a]_κ / ∏_(b ∈ B) [b]_κ` of the series. Owned by
HypergeometricFunctionsOfMatrixArgument (Conventions); copied verbatim. -/
def hgWeight {n : ℕ} (θ : ℝ) (A B : Multiset ℂ) (κ : Fin n → ℕ) : ℂ :=
  (A.map fun a => shiftedFactorial θ a κ).prod / (B.map fun b => shiftedFactorial θ b κ).prod

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The term `[A]_κ / [B]_κ · C_κ(X) / |κ|!` of the series. Owned by
HypergeometricFunctionsOfMatrixArgument (Conventions); copied verbatim. -/
def pfqTerm (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (κ : Fin m → ℕ) (X : Herm 𝕜 m) : ℂ :=
  hgWeight (theta 𝕜) A B κ * (zonal 𝕜 κ X : ℂ) / ((∑ i, κ i).factorial : ℂ)

/-- The hypergeometric function `pFq(A; B; X) = Σ_κ [A]_κ / [B]_κ · C_κ(X) / |κ|!`, summed over
all partitions with at most `m` parts. Owned by HypergeometricFunctionsOfMatrixArgument
(Conventions); copied verbatim. -/
def pfq (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  ∑' κ : {κ : Fin m → ℕ // Antitone κ}, pfqTerm 𝕜 A B κ.1 X

end Haar


/-! ## Further copies -/

/-- The first `m` columns of the `l × l` identity. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (§3.5); copied verbatim. -/
def frameEmbedding (𝕜 : Type*) [RCLike 𝕜] (l m : ℕ) : Matrix (Fin l) (Fin m) 𝕜 :=
  Matrix.of fun i j => if (i : ℕ) = j then 1 else 0

/-- The Riesz density `R_a(X) = Δ(X)^(a − h) / Γ_m(a)` on the cone, `0` off it. Owned by
RieszDistributionsAndFractionalIntegralsOnMatrixCones (§2.1); copied verbatim. -/
def rieszDensity (a : ℂ) (X : Herm 𝕜 m) : ℂ :=
  (posCone 𝕜 m).indicator (fun Y => detPow Y (a - dimDivRank 𝕜 m) / coneGamma 𝕜 m a) X

/-- The Gram matrix `Aᴴ A` of a `j × m` matrix. Owned by
RieszDistributionsAndFractionalIntegralsOnMatrixCones (§5.1); copied verbatim. -/
def gramH {j : ℕ} (A : Fin j → Fin m → 𝕜) : Herm 𝕜 m :=
  ⟨(Matrix.of A)ᴴ * Matrix.of A, Matrix.isHermitian_conjTranspose_mul_self _⟩

/-- The open matrix interval `0 < U < X`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def coneInterval {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : Set (Herm 𝕜 m) :=
  {U | U ∈ posCone 𝕜 m ∧ X - U ∈ posCone 𝕜 m}

/-- The spectral constant on the decreasing chamber,
`m! π^((n − m)/2) ∏ⱼ Γ(1 + θ) / Γ(1 + j θ)`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def spectralConstant (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ :=
  m.factorial * Real.pi ^ ((coneDim 𝕜 m - m) / 2) *
    ∏ j : Fin m, Real.Gamma (1 + theta 𝕜) / Real.Gamma (1 + ((j : ℕ) + 1) * theta 𝕜)

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The two-argument function `pFq(A; B; X, Y) = Σ_κ [A]_κ / [B]_κ · C_κ(X) C_κ(Y) / (|κ|! C_κ(I))`.
Owned by HypergeometricFunctionsOfMatrixArgument (Conventions); copied verbatim. -/
def pfqTwo (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (X Y : Herm 𝕜 m) : ℂ :=
  ∑' κ : {κ : Fin m → ℕ // Antitone κ},
    hgWeight (theta 𝕜) A B κ.1 * (zonal 𝕜 κ.1 X : ℂ) * (zonal 𝕜 κ.1 Y : ℂ) /
      (((∑ i, κ.1 i).factorial : ℂ) * (zonalAtOne (jackParam 𝕜) κ.1 : ℂ))

/-- The Gram measure `π^(−θ j m)` times the image of Lebesgue measure on `j × m` matrices under
`A ↦ Aᴴ A`. Owned by RieszDistributionsAndFractionalIntegralsOnMatrixCones (§5.1); copied
verbatim. -/
def gramMeasure (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m j : ℕ) :
    Measure (Herm 𝕜 m) :=
  ENNReal.ofReal (Real.pi ^ (-(theta 𝕜 * j * m))) •
    (volume : Measure (Fin j → Fin m → 𝕜)).map gramH

/-- The modified Bessel function `𝓘_b(X) = ₀F₁(; b; X) = 𝒥_b(−X)`. Owned by
BesselFunctionsOfMatrixArgumentAndHankelTransforms (§1.1); copied verbatim. -/
def besselI (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (b : ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  pfq 𝕜 0 {b} X

/-- The Riesz measure `R_b(dX) = Δ(X)^(b − h) / Γ_m(b) dX` on the cone, for real `b`; it is
locally finite for `b > θ(m − 1)`. Owned by BesselFunctionsOfMatrixArgumentAndHankelTransforms
(§4.1); copied verbatim. -/
def rieszMeasure (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) (b : ℝ) :
    Measure (Herm 𝕜 m) :=
  (coordVolume 𝕜 m).withDensity fun X => ENNReal.ofReal (rieszDensity (b : ℂ) X).re

end Haar

/-! ## Owned definitions -/

/-- The eigenvalues of a self-adjoint matrix, in Mathlib's order (Conventions). -/
def eigvals (X : Herm 𝕜 m) : Fin m → ℝ :=
  (Matrix.isHermitian_iff_isSelfAdjoint.mpr X.2).eigenvalues

/-- The orthogonal projection `E Eᴴ` of `𝕜^l` onto the first `m` coordinates (§4.3). -/
def standardProjection (𝕜 : Type*) [RCLike 𝕜] (l m : ℕ) : Herm 𝕜 l :=
  gramH (frameEmbedding 𝕜 l m)ᴴ

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The standard Gaussian law on `l × m` matrices over `𝕜`, with density
`π^(−θ l m) etr(Aᴴ A)` against Lebesgue measure: independent entries, real entries `N(0, 1/2)`,
complex entries with independent real and imaginary parts `N(0, 1/2)` (Conventions). -/
def gaussMatrix (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (l m : ℕ) :
    Measure (Fin l → Fin m → 𝕜) :=
  (volume : Measure (Fin l → Fin m → 𝕜)).withDensity fun A =>
    ENNReal.ofReal (Real.pi ^ (-(theta 𝕜 * l * m)) * Real.exp (-pairing (idH 𝕜 m) (gramH A)))

/-- The Gram law of scale `C` and sample size `l`: the law of `C^(1/2) Aᴴ A C^(1/2)` for `A` with
law `gaussMatrix 𝕜 l m` (§1.2). -/
def wishartLaw (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m l : ℕ)
    (C : Herm 𝕜 m) : Measure (Herm 𝕜 m) :=
  (gaussMatrix 𝕜 l m).map fun A => sqrtConj C (gramH A)

/-- The gamma law `P_(a,C)(dX) = Δ(C)^(−a) etr(C⁻¹ X) R_a(dX)` of shape `a` and scale `C`
(§1.1). -/
def gammaLaw (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) (a : ℝ)
    (C : Herm 𝕜 m) : Measure (Herm 𝕜 m) :=
  (rieszMeasure 𝕜 m a).withDensity fun X =>
    ENNReal.ofReal (hdet C ^ (-a) * Real.exp (-pairing (hermInv C) X))

/-- The noncentral law of shape `a` and noncentrality `H` at unit scale,
`etr(X + H) 𝓘_a(X^(1/2) H X^(1/2)) R_a(dX)` (§2.1). -/
def noncentralLaw (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) (a : ℝ)
    (H : Herm 𝕜 m) : Measure (Herm 𝕜 m) :=
  (rieszMeasure 𝕜 m a).withDensity fun X =>
    ENNReal.ofReal (Real.exp (-(pairing (idH 𝕜 m) X + pairing (idH 𝕜 m) H)) *
      (besselI 𝕜 a (sqrtConj X H)).re)

/-- The matrix beta law of the first kind, `Γ_m(a + b) R_a(U) R_b(I − U) dU` on `0 < U < I`
(§3.1). -/
def betaLaw (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) (a b : ℝ) :
    Measure (Herm 𝕜 m) :=
  (coordVolume 𝕜 m).withDensity fun U =>
    ENNReal.ofReal ((coneGamma 𝕜 m (a + b : ℝ)).re * (rieszDensity (a : ℂ) U).re *
      (rieszDensity (b : ℂ) (idH 𝕜 m - U)).re)

/-- The matrix beta law of the second kind, `Γ_m(a + b) / Γ_m(b) · Δ(I + V)^(−(a + b)) R_a(dV)`
(§3.2). -/
def betaPrimeLaw (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ)
    (a b : ℝ) : Measure (Herm 𝕜 m) :=
  (rieszMeasure 𝕜 m a).withDensity fun V =>
    ENNReal.ofReal ((coneGamma 𝕜 m (a + b : ℝ)).re / (coneGamma 𝕜 m b).re *
      hdet (idH 𝕜 m + V) ^ (-(a + b)))

end Haar

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-! ## Layer 1: gamma and Gram laws -/

#check @TauCeti.Probability.nonsingularWishartMeasure
#check @TauCeti.Probability.wishartGramMeasure
#check @TauCeti.Probability.wishartGram
#check @TauCeti.Probability.ae_rank_le_wishartGramMeasure
#check @TauCeti.Probability.mutuallySingular_wishartGramMeasure_symmetricLebesgue
#check @ProbabilityTheory.multivariateGaussian
#check @MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar
#check @Polynomial.eq_of_infinite_eval_eq

/-- The gamma law: for `a > θ(m − 1)` and `C > 0`, `P_(a,C)` is a probability measure, and for
every `S ≥ 0`, `∫ etr(S X) dP_(a,C) = Δ(I + C^(1/2) S C^(1/2))^(−a)` (§1.1). -/
theorem gammaLaw_laplace {a : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a) {C : Herm 𝕜 m}
    (hC : C ∈ posCone 𝕜 m) :
    IsProbabilityMeasure (gammaLaw 𝕜 m a C) ∧
      ∀ S : Herm 𝕜 m, (S : Matrix (Fin m) (Fin m) 𝕜).PosSemidef →
        ∫ X, Real.exp (-pairing S X) ∂gammaLaw 𝕜 m a C =
          hdet (idH 𝕜 m + sqrtConj C S) ^ (-a) := by
  sorry

/-- The real gamma law is Tau Ceti's nonsingular Wishart law with `2a` degrees of freedom and
covariance `C / 2` (§1.1). -/
theorem gammaLaw_real {a : ℝ} (ha : ((m : ℝ) - 1) / 2 < a) {C : Herm ℝ m}
    (hC : C ∈ posCone ℝ m) :
    gammaLaw ℝ m a C =
      TauCeti.Probability.nonsingularWishartMeasure (2 * a)
        ((1 / 2 : ℝ) • (C : Matrix (Fin m) (Fin m) ℝ)) := by
  sorry

/-- The Gram law, for every sample size `l` and `C > 0`: it is a probability measure, it is
`Δ(C)^(−θ l) etr(C⁻¹ X)` times the Gram measure, its Laplace transform at `S ≥ 0` is
`Δ(I + C^(1/2) S C^(1/2))^(−θ l)`, and for `l ≥ m` it is the gamma law `P_(θ l, C)` (§1.2). -/
theorem wishartLaw_eq (l : ℕ) {C : Herm 𝕜 m} (hC : C ∈ posCone 𝕜 m) :
    IsProbabilityMeasure (wishartLaw 𝕜 m l C) ∧
      wishartLaw 𝕜 m l C = (gramMeasure 𝕜 m l).withDensity (fun X =>
        ENNReal.ofReal (hdet C ^ (-(theta 𝕜 * l)) * Real.exp (-pairing (hermInv C) X))) ∧
      (∀ S : Herm 𝕜 m, (S : Matrix (Fin m) (Fin m) 𝕜).PosSemidef →
        ∫ X, Real.exp (-pairing S X) ∂wishartLaw 𝕜 m l C =
          hdet (idH 𝕜 m + sqrtConj C S) ^ (-(theta 𝕜 * l))) ∧
      (m ≤ l → wishartLaw 𝕜 m l C = gammaLaw 𝕜 m (theta 𝕜 * l) C) := by
  sorry

/-- The real Gram law is Tau Ceti's Gaussian-Gram Wishart law with `l` degrees of freedom and
covariance `C / 2`, for every positive semidefinite `C` (§1.2). -/
theorem wishartLaw_real (l : ℕ) {C : Herm ℝ m}
    (hC : (C : Matrix (Fin m) (Fin m) ℝ).PosSemidef) :
    wishartLaw ℝ m l C =
      TauCeti.Probability.wishartGramMeasure l ((1 / 2 : ℝ) • (C : Matrix (Fin m) (Fin m) ℝ)) := by
  sorry

/-- The zonal moments of the Gram law, for every sample size `l`, `C > 0`, self-adjoint `Y` and
partition `κ`: `E C_κ(X^(1/2) Y X^(1/2)) = [θ l]_κ C_κ(C^(1/2) Y C^(1/2))` (§1.3). -/
theorem integral_zonal_wishartLaw (l : ℕ) {C : Herm 𝕜 m} (hC : C ∈ posCone 𝕜 m)
    (Y : Herm 𝕜 m) {κ : Fin m → ℕ} (hκ : Antitone κ) :
    Integrable (fun X => zonal 𝕜 κ (sqrtConj X Y)) (wishartLaw 𝕜 m l C) ∧
      ∫ X, (zonal 𝕜 κ (sqrtConj X Y) : ℂ) ∂wishartLaw 𝕜 m l C =
        shiftedFactorial (theta 𝕜) ((theta 𝕜 * l : ℝ) : ℂ) κ * zonal 𝕜 κ (sqrtConj C Y) := by
  sorry

/-! ## Layer 2: the noncentral law -/

#check @TauCeti.Probability.noncentralChiSquaredMeasure
#check @GaussianFourier.integral_cexp_neg_mul_sq_norm_add

/-- The noncentral law: for `a > θ(m − 1)` and `H ≥ 0` it is a probability measure, and for every
`S ≥ 0`, `∫ etr(S X) dP = Δ(I + S)^(−a) etr(H − H (I + S)⁻¹)` (§2.1). -/
theorem noncentralLaw_laplace {a : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a) {H : Herm 𝕜 m}
    (hH : (H : Matrix (Fin m) (Fin m) 𝕜).PosSemidef) :
    IsProbabilityMeasure (noncentralLaw 𝕜 m a H) ∧
      ∀ S : Herm 𝕜 m, (S : Matrix (Fin m) (Fin m) 𝕜).PosSemidef →
        ∫ X, Real.exp (-pairing S X) ∂noncentralLaw 𝕜 m a H =
          hdet (idH 𝕜 m + S) ^ (-a) *
            Real.exp (-pairing (idH 𝕜 m) H + pairing H (hermInv (idH 𝕜 m + S))) := by
  sorry

/-- The shifted Gram matrix `(A + B)ᴴ (A + B)`, `A` standard Gaussian and `B` fixed: for every
`l` its Laplace transform at `S ≥ 0` is `Δ(I + S)^(−θ l) etr(H − H (I + S)⁻¹)` with
`H = Bᴴ B`, and for `l ≥ m` its law is the noncentral law of shape `θ l` (§2.2). -/
theorem map_noncentralGram {l : ℕ} (B : Fin l → Fin m → 𝕜) :
    (∀ S : Herm 𝕜 m, (S : Matrix (Fin m) (Fin m) 𝕜).PosSemidef →
      ∫ X, Real.exp (-pairing S X) ∂(gaussMatrix 𝕜 l m).map (fun A => gramH (A + B)) =
        hdet (idH 𝕜 m + S) ^ (-(theta 𝕜 * l)) *
          Real.exp (-pairing (idH 𝕜 m) (gramH B) + pairing (gramH B) (hermInv (idH 𝕜 m + S)))) ∧
      (m ≤ l → (gaussMatrix 𝕜 l m).map (fun A => gramH (A + B)) =
        noncentralLaw 𝕜 m (theta 𝕜 * l) (gramH B)) := by
  sorry

/-- At `m = 1` over `ℝ`, twice the noncentral law of shape `a > 0` and noncentrality `H ≥ 0` is
Tau Ceti's noncentral chi-squared law with `2a` degrees of freedom and noncentrality `2H`
(§2.3). -/
theorem noncentralLaw_real_one {a : ℝ} (ha : 0 < a) {H : Herm ℝ 1}
    (hH : (H : Matrix (Fin 1) (Fin 1) ℝ).PosSemidef) :
    (noncentralLaw ℝ 1 a H).map (fun X : Herm ℝ 1 => 2 * (X : Matrix (Fin 1) (Fin 1) ℝ) 0 0) =
      TauCeti.Probability.noncentralChiSquaredMeasure (2 * a)
        (Real.toNNReal (2 * (H : Matrix (Fin 1) (Fin 1) ℝ) 0 0)) := by
  sorry

/-! ## Layer 3: beta laws -/

#check @MeasureTheory.Measure.prod_eq
#check @MeasureTheory.lintegral_prod

/-- Sum and ratio: for `a, b > θ(m − 1)` and every `C > 0`, if `X` and `Y` are independent with
laws `P_(a,C)` and `P_(b,C)`, then `T = X + Y` and `U = T^(−1/2) X T^(−1/2)` are independent with
laws `P_(a+b,C)` and the beta law of the first kind, which is a probability measure (§3.1). -/
theorem map_sum_ratio_gammaLaw {a b : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a)
    (hb : theta 𝕜 * ((m : ℝ) - 1) < b) {C : Herm 𝕜 m} (hC : C ∈ posCone 𝕜 m) :
    IsProbabilityMeasure (betaLaw 𝕜 m a b) ∧
      ((gammaLaw 𝕜 m a C).prod (gammaLaw 𝕜 m b C)).map
          (fun p => (p.1 + p.2, sqrtConj (hermInv (p.1 + p.2)) p.1)) =
        (gammaLaw 𝕜 m (a + b) C).prod (betaLaw 𝕜 m a b) := by
  sorry

/-- The second kind: for `a, b > θ(m − 1)`, if `X` and `Y` are independent with laws `P_(a,I)`
and `P_(b,I)`, then `Y^(−1/2) X Y^(−1/2)` has the beta law of the second kind, which is a
probability measure (§3.2). -/
theorem map_ratio_gammaLaw {a b : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a)
    (hb : theta 𝕜 * ((m : ℝ) - 1) < b) :
    IsProbabilityMeasure (betaPrimeLaw 𝕜 m a b) ∧
      ((gammaLaw 𝕜 m a (idH 𝕜 m)).prod (gammaLaw 𝕜 m b (idH 𝕜 m))).map
          (fun p => sqrtConj (hermInv p.2) p.1) =
        betaPrimeLaw 𝕜 m a b := by
  sorry

/-! ## Layer 4: latent roots -/

#check @TauCeti.selfAdjointDiagonal
#check @TauCeti.haarProb
#check @Matrix.UnitaryGroup.selfAdjointConj
#check @Matrix.IsHermitian.eigenvalues

/-- The latent roots of `P_(a,C)`, for `a > θ(m − 1)`, `C > 0` and every symmetric measurable
`f ≥ 0`: their law on `(0, ∞)^m` has density
`(c_m / m!) |V(x)|^d ∏ xᵢ^(a − h) / (Γ_m(a) Δ(C)^a) · ₀F₀(−diag x, C⁻¹)` (§4.1). -/
theorem lintegral_eigvals_gammaLaw {a : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a) {C : Herm 𝕜 m}
    (hC : C ∈ posCone 𝕜 m) {f : (Fin m → ℝ) → ℝ≥0∞} (hf : Measurable f)
    (hsymm : ∀ (σ : Equiv.Perm (Fin m)) (x : Fin m → ℝ), f (x ∘ σ) = f x) :
    ∫⁻ X, f (eigvals X) ∂gammaLaw 𝕜 m a C =
      ∫⁻ x in Set.univ.pi fun _ => Set.Ioi (0 : ℝ),
        ENNReal.ofReal (spectralConstant 𝕜 m / m.factorial *
          (∏ i : Fin m, ∏ j ∈ Finset.Ioi i, |x i - x j| ^ Module.finrank ℝ 𝕜) *
          (∏ i : Fin m, x i ^ (a - dimDivRank 𝕜 m)) /
          ((coneGamma 𝕜 m a).re * hdet C ^ a) *
          (pfqTwo 𝕜 0 0 (-TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) x) (hermInv C)).re) * f x := by
  sorry

/-- The interval probability: for `a > θ(m − 1)` and `C, T > 0`,
`P_(a,C)(0 < X < T) = Γ_m(h) / Γ_m(a + h) · (Δ(T) / Δ(C))^a ₁F₁(a; a + h; −T^(1/2) C⁻¹ T^(1/2))`
(§4.2). -/
theorem gammaLaw_coneInterval {a : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a) {C T : Herm 𝕜 m}
    (hC : C ∈ posCone 𝕜 m) (hT : T ∈ posCone 𝕜 m) :
    gammaLaw 𝕜 m a C (coneInterval T) =
      ENNReal.ofReal ((coneGamma 𝕜 m (dimDivRank 𝕜 m)).re /
        (coneGamma 𝕜 m (a + dimDivRank 𝕜 m : ℝ)).re * (hdet T / hdet C) ^ a *
        (pfq 𝕜 {(a : ℂ)} {((a + dimDivRank 𝕜 m : ℝ) : ℂ)}
          (-sqrtConj T (hermInv C))).re) := by
  sorry

/-- The projection integral: for `m ≤ l` and self-adjoint `B` of size `l`, the Haar average of
`exp⟨B, U P U^H⟩` over `U(l)`, `P` the projection onto the first `m` coordinates, is
`₁F₁(θ m; θ l; B)` (§4.3). -/
theorem integral_exp_projection {l : ℕ} (hl : m ≤ l) (B : Herm 𝕜 l) :
    ∫ U, (Real.exp (pairing B
        (Matrix.UnitaryGroup.selfAdjointConj U (standardProjection 𝕜 l m))) : ℂ)
        ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin l) 𝕜) =
      pfq 𝕜 {((theta 𝕜 * m : ℝ) : ℂ)} {((theta 𝕜 * l : ℝ) : ℂ)} B := by
  sorry

end Haar

end TauCetiRoadmap.MatrixVariateDistributionsAndLatentRoots
