import Mathlib
import TauCeti.Analysis.SpecialFunctions.Bessel.ComplexI
import TauCeti.Analysis.SpecialFunctions.Bessel.PositiveAxisK
import TauCeti.LinearAlgebra.Matrix.Hermitian.Congruence
import TauCeti.MeasureTheory.Measure.SelfAdjointMatrix.Basic
import TauCeti.RepresentationTheory.Compact.Haar
import TauCeti.RingTheory.Polynomial.Laguerre.Basic
import TauCeti.Topology.Algebra.UnitaryGroup

/-!
# Bessel functions of matrix argument and Hankel transforms: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The prose headlines are corollaries, scalar cases or comparisons, except one:
* corollaries: continuity and analyticity of `𝒥_b` and `𝓘_b` (1.1), uniqueness of the kernel (2.1),
  symmetry of the kernel (4.1), the values of `L^b_κ` (5.1), mean zero (5.2), the basis `ℓ^b_κ`
  (5.5) and the Kummer form (5.6);
* scalar cases and comparisons: rank one and `m = 1` (1.1), `m = 1` for `𝒦_ν` (3.1) and for `L^b_κ`
  (5.1);
* not stated: the Fischer norms (5.3), a theorem of its own. It has no carrier here: the Fischer
  pairing on polynomial functions of `Herm 𝕜 m` is defined neither in Mathlib, nor in Tau Ceti, nor
  by a supplier. The theorem `laguerre_orthogonal` uses it in its route.

The field is a variable `𝕜` with `[RCLike 𝕜]`, so every statement covers real symmetric
(`𝕜 = ℝ`, `θ = 1/2`) and complex Hermitian (`𝕜 = ℂ`, `θ = 1`) matrices at once.

The first sections copy, verbatim, definitions of GammaBetaAndLaplaceIntegralsOnMatrixCones,
ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument,
RieszDistributionsAndFractionalIntegralsOnMatrixCones and
GaussAndConfluentFunctionsOfMatrixArgument; each copy names its owner and section.

Every theorem that evaluates `pfq` does so where the series converges absolutely (no upper
parameter and one admissible lower parameter, or a terminating series), and every Bochner
integral is either evaluated with an integrability conjunct or under hypotheses for which an
earlier headline proves integrability, so that no statement rests on a junk value.

Every theorem is a target with a `sorry` proof. The Mathlib and Tau Ceti declarations the README
names are checked at the start of the layer that uses them.
-/

noncomputable section

open MeasureTheory Matrix Complex Filter
open scoped ENNReal ComplexOrder MatrixOrder TauCeti.SelfAdjointMatrix Topology

namespace TauCetiRoadmap.BesselFunctionsOfMatrixArgumentAndHankelTransforms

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

/-- The invariant measure `d_*X = Δ(X)^(−h) dX` on the cone. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones (Conventions); copied verbatim. -/
def invMeasure (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) :
    Measure (Herm 𝕜 m) :=
  ((coordVolume 𝕜 m).restrict (posCone 𝕜 m)).withDensity
    fun X => ENNReal.ofReal (hdet X ^ (-dimDivRank 𝕜 m))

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

/-- The lower parameters `B` are admissible for rank `m` and `θ`: no `b − θ i` (`i < m`) is a
nonpositive integer, so that no `[b]_κ` vanishes. Owned by HypergeometricFunctionsOfMatrixArgument
(Conventions); copied verbatim. -/
def Admissible (θ : ℝ) (m : ℕ) (B : Multiset ℂ) : Prop :=
  ∀ b ∈ B, ∀ i : Fin m, ∀ n : ℕ, b - ((θ * (i : ℕ) : ℝ) : ℂ) ≠ -(n : ℂ)

/-- The coefficient `∏_(a ∈ A) [a]_κ / ∏_(b ∈ B) [b]_κ` of the series. Owned by
HypergeometricFunctionsOfMatrixArgument (Conventions); copied verbatim. -/
def hgWeight {n : ℕ} (θ : ℝ) (A B : Multiset ℂ) (κ : Fin n → ℕ) : ℂ :=
  (A.map fun a => shiftedFactorial θ a κ).prod / (B.map fun b => shiftedFactorial θ b κ).prod

/-- The spectral bound `−r I ≤ X ≤ r I`. Owned by HypergeometricFunctionsOfMatrixArgument
(Conventions); copied verbatim. -/
def SpecBound (X : Herm 𝕜 m) (r : ℝ) : Prop :=
  ((r • idH 𝕜 m - X : Herm 𝕜 m) : Matrix (Fin m) (Fin m) 𝕜).PosSemidef ∧
    ((r • idH 𝕜 m + X : Herm 𝕜 m) : Matrix (Fin m) (Fin m) 𝕜).PosSemidef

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

/-- The partial derivative `∂ᵢ f(x)` of a complex function of a real vector. Owned by
GaussAndConfluentFunctionsOfMatrixArgument (Conventions, §4.2); copied verbatim. -/
def coordDeriv (f : (Fin m → ℝ) → ℂ) (i : Fin m) (x : Fin m → ℝ) : ℂ :=
  deriv (fun t : ℝ => f (Function.update x i t)) (x i)

/-! ## Owned definitions -/

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The Bessel function of the first kind `𝒥_b(X) = ₀F₁(; b; −X)` (§1.1). -/
def besselJ (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (b : ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  pfq 𝕜 0 {b} (-X)

/-- The modified Bessel function `𝓘_b(X) = ₀F₁(; b; X) = 𝒥_b(−X)` (§1.1). -/
def besselI (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (b : ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  pfq 𝕜 0 {b} X

/-- The Bessel function of the second kind
`𝒦_ν(X) = ∫_(T>0) etr(−T − X T⁻¹) Δ(T)^ν d_*T`, read for `X > 0` (§3.1). -/
def besselK (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (ν : ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  ∫ T, (Real.exp (-(pairing (idH 𝕜 m) T + pairing X (hermInv T))) : ℂ) * detPow T ν
    ∂invMeasure 𝕜 m

/-- The Riesz measure `R_b(dX) = Δ(X)^(b − h) / Γ_m(b) dX` on the cone, for real `b`; it is
locally finite for `b > θ(m − 1)` (§4.1). -/
def rieszMeasure (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) (b : ℝ) :
    Measure (Herm 𝕜 m) :=
  (coordVolume 𝕜 m).withDensity fun X => ENNReal.ofReal (rieszDensity (b : ℂ) X).re

/-- The Hankel integral `(ℋ_b f)(Y) = ∫ 𝒥_b(X^(1/2) Y X^(1/2)) f(X) R_b(dX)` (§4.1). -/
def hankel (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (b : ℝ)
    (f : Herm 𝕜 m → ℂ) (Y : Herm 𝕜 m) : ℂ :=
  ∫ X, besselJ 𝕜 b (sqrtConj X Y) * f X ∂rieszMeasure 𝕜 m b

/-- The Laguerre polynomial `L^b_κ`, defined by the integral
`e^(tr X) ∫_(Y>0) etr(−Y) Φ_κ(Y) 𝒥_b(Y^(1/2) X Y^(1/2)) R_b(dY)`, read for real `b > θ(m − 1)`
(§5.1). -/
def laguerre (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (b : ℝ)
    (κ : Fin m → ℕ) (X : Herm 𝕜 m) : ℂ :=
  Real.exp (pairing (idH 𝕜 m) X) *
    ∫ Y, (Real.exp (-pairing (idH 𝕜 m) Y) : ℂ) * (sphericalPoly κ Y : ℂ) *
      besselJ 𝕜 b (sqrtConj Y X) ∂rieszMeasure 𝕜 m b

/-- The Laguerre function `ℓ^b_κ(X) = etr(−X) L^b_κ(2X)` (§5.5). -/
def laguerreFn (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (b : ℝ)
    (κ : Fin m → ℕ) (X : Herm 𝕜 m) : ℂ :=
  Real.exp (-pairing (idH 𝕜 m) X) * laguerre 𝕜 b κ ((2 : ℝ) • X)

/-- The weight `etr(−X) R_b(dX)` of the Laguerre polynomials, a probability measure for
`b > θ(m − 1)` (§5.3). -/
def laguerreWeight (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) (b : ℝ) :
    Measure (Herm 𝕜 m) :=
  (rieszMeasure 𝕜 m b).withDensity fun X => ENNReal.ofReal (Real.exp (-pairing (idH 𝕜 m) X))

end Haar

/-- The `i`-th Bessel operator
`xᵢ fᵢᵢ + (b − r) fᵢ + θ Σ_(j≠i) (xᵢ fᵢ − xⱼ fⱼ)/(xᵢ − xⱼ)`, with `r = θ(m − 1)` (§1.2). -/
def besselOp (θ : ℝ) (b : ℂ) (f : (Fin m → ℝ) → ℂ) (x : Fin m → ℝ) (i : Fin m) : ℂ :=
  (x i : ℂ) * coordDeriv (coordDeriv f i) i x +
    (b - ((θ * ((m : ℝ) - 1) : ℝ) : ℂ)) * coordDeriv f i x +
    (θ : ℂ) * ∑ j ∈ Finset.univ.erase i,
      ((x i : ℂ) * coordDeriv f i x - (x j : ℂ) * coordDeriv f j x) / ((x i - x j : ℝ) : ℂ)

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-! ## Layer 1: the first kind -/

#check @Complex.besselJ
#check @Complex.besselI
#check @Complex.regularizedHGFun
#check @TauCeti.selfAdjointDiagonal
#check @TendstoLocallyUniformlyOn.deriv

/-- `𝒥_b` and `𝓘_b` satisfy the Bessel system at all distinct real eigenvalues, with right sides
`−f` and `f` (§1.2). -/
theorem bessel_system {b : ℂ} (hb : Admissible (theta 𝕜) m {b}) {x : Fin m → ℝ}
    (hinj : Function.Injective x) (i : Fin m) :
    besselOp (theta 𝕜) b (fun y => besselJ 𝕜 b (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) y)) x i =
        -besselJ 𝕜 b (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) x) ∧
      besselOp (theta 𝕜) b (fun y => besselI 𝕜 b (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) y)) x i =
        besselI 𝕜 b (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) x) := by
  sorry

/-! ## Layer 2: integral representations -/

#check @TauCeti.haarProb
#check @Matrix.UnitaryGroup.selfAdjointConj
#check @MeasureTheory.norm_integral_le_integral_norm
#check @GaussianFourier.integral_cexp_neg_mul_sq_norm_add

/-- The Laplace characterization: for `Re b > θ(m − 1)`, `S > 0` and every self-adjoint `Y`,
`∫ etr(−S X) Δ(X)^b 𝒥_b(X^(1/2) Y X^(1/2)) d_*X = Γ_m(b) Δ(S)^(−b) etr(−S⁻¹ Y)`, and the same with
`𝓘_b` and `etr(S⁻¹ Y)` (§2.1). -/
theorem laplace_besselJ {b : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re) {S : Herm 𝕜 m}
    (hS : S ∈ posCone 𝕜 m) (Y : Herm 𝕜 m) :
    (Integrable (fun X => (Real.exp (-pairing S X) : ℂ) * detPow X b *
        besselJ 𝕜 b (sqrtConj X Y)) (invMeasure 𝕜 m) ∧
      ∫ X, (Real.exp (-pairing S X) : ℂ) * detPow X b * besselJ 𝕜 b (sqrtConj X Y)
          ∂invMeasure 𝕜 m =
        coneGamma 𝕜 m b * detPow S (-b) * Real.exp (-pairing (hermInv S) Y)) ∧
    (Integrable (fun X => (Real.exp (-pairing S X) : ℂ) * detPow X b *
        besselI 𝕜 b (sqrtConj X Y)) (invMeasure 𝕜 m) ∧
      ∫ X, (Real.exp (-pairing S X) : ℂ) * detPow X b * besselI 𝕜 b (sqrtConj X Y)
          ∂invMeasure 𝕜 m =
        coneGamma 𝕜 m b * detPow S (-b) * Real.exp (pairing (hermInv S) Y)) := by
  sorry

/-- Sonine's integral: for `Re b, Re u > θ(m − 1)` and every self-adjoint `Y`, `𝒥_(b+u)(Y)` is
`Γ_m(b + u)/(Γ_m(b) Γ_m(u))` times the absolutely convergent integral over `0 < U < I` of
`Δ(U)^(b−h) Δ(I − U)^(u−h) 𝒥_b(U^(1/2) Y U^(1/2))`, and the same for `𝓘` (§2.2). -/
theorem sonine {b u : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hu : theta 𝕜 * ((m : ℝ) - 1) < u.re) (Y : Herm 𝕜 m) :
    (IntegrableOn (fun U => detPow U (b - dimDivRank 𝕜 m) *
        detPow (idH 𝕜 m - U) (u - dimDivRank 𝕜 m) * besselJ 𝕜 b (sqrtConj U Y))
        {U | U ∈ posCone 𝕜 m ∧ idH 𝕜 m - U ∈ posCone 𝕜 m} (coordVolume 𝕜 m) ∧
      besselJ 𝕜 (b + u) Y = coneGamma 𝕜 m (b + u) / (coneGamma 𝕜 m b * coneGamma 𝕜 m u) *
        ∫ U in {U | U ∈ posCone 𝕜 m ∧ idH 𝕜 m - U ∈ posCone 𝕜 m},
          detPow U (b - dimDivRank 𝕜 m) * detPow (idH 𝕜 m - U) (u - dimDivRank 𝕜 m) *
            besselJ 𝕜 b (sqrtConj U Y) ∂coordVolume 𝕜 m) ∧
    (IntegrableOn (fun U => detPow U (b - dimDivRank 𝕜 m) *
        detPow (idH 𝕜 m - U) (u - dimDivRank 𝕜 m) * besselI 𝕜 b (sqrtConj U Y))
        {U | U ∈ posCone 𝕜 m ∧ idH 𝕜 m - U ∈ posCone 𝕜 m} (coordVolume 𝕜 m) ∧
      besselI 𝕜 (b + u) Y = coneGamma 𝕜 m (b + u) / (coneGamma 𝕜 m b * coneGamma 𝕜 m u) *
        ∫ U in {U | U ∈ posCone 𝕜 m ∧ idH 𝕜 m - U ∈ posCone 𝕜 m},
          detPow U (b - dimDivRank 𝕜 m) * detPow (idH 𝕜 m - U) (u - dimDivRank 𝕜 m) *
            besselI 𝕜 b (sqrtConj U Y) ∂coordVolume 𝕜 m) := by
  sorry

/-- The frame integrals: for `l ≥ m` and `A ∈ 𝕜^(l×m)`, the average over the Haar measure of
`U(l)` of `exp(i Re tr(Aᴴ U E))` is `𝒥_(lθ)(Aᴴ A/4)`, and that of `exp(Re tr(Aᴴ U E))` is
`𝓘_(lθ)(Aᴴ A/4)`, where `E` is the first `m` columns of the identity (§2.3). -/
theorem integral_exp_frame {l : ℕ} (hl : m ≤ l) (A : Fin l → Fin m → 𝕜) :
    ∫ U, Complex.exp (Complex.I * RCLike.re ((Matrix.of A)ᴴ *
        ((U : Matrix (Fin l) (Fin l) 𝕜) * frameEmbedding 𝕜 l m)).trace)
        ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin l) 𝕜) =
      besselJ 𝕜 ((theta 𝕜 * l : ℝ) : ℂ) ((1 / 4 : ℝ) • gramH A) ∧
    ∫ U, (Real.exp (RCLike.re ((Matrix.of A)ᴴ *
        ((U : Matrix (Fin l) (Fin l) 𝕜) * frameEmbedding 𝕜 l m)).trace) : ℂ)
        ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin l) 𝕜) =
      besselI 𝕜 ((theta 𝕜 * l : ℝ) : ℂ) ((1 / 4 : ℝ) • gramH A) := by
  sorry

/-- `|𝒥_b(X)| ≤ 1` on `X ≥ 0` for real `b ≥ θ(2m − 1)` and for `b = lθ`, `l ≥ m` (§2.3). -/
theorem norm_besselJ_le_one {b : ℝ}
    (hb : theta 𝕜 * (2 * (m : ℝ) - 1) ≤ b ∨ ∃ l : ℕ, m ≤ l ∧ b = theta 𝕜 * l) {X : Herm 𝕜 m}
    (hX : (X : Matrix (Fin m) (Fin m) 𝕜).PosSemidef) :
    ‖besselJ 𝕜 b X‖ ≤ 1 := by
  sorry

/-! ## Layer 3: the second kind -/

#check @Complex.positiveAxisBesselK
#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le
#check @MeasureTheory.integral_integral_swap

/-- For `X > 0` the integrand of `𝒦_ν(X)` is integrable for every complex `ν`, and `𝒦_ν(X)` is
an entire function of `ν` (§3.1). -/
theorem integrable_besselK {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    (∀ ν : ℂ, Integrable (fun T => (Real.exp (-(pairing (idH 𝕜 m) T + pairing X (hermInv T))) : ℂ) *
        detPow T ν) (invMeasure 𝕜 m)) ∧
      Differentiable ℂ fun ν => besselK 𝕜 ν X := by
  sorry

/-- The reflection `𝒦_ν(X) = Δ(X)^ν 𝒦_(−ν)(X)` for `X > 0` and every complex `ν` (§3.1). -/
theorem besselK_neg (ν : ℂ) {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    besselK 𝕜 ν X = detPow X ν * besselK 𝕜 (-ν) X := by
  sorry

/-- Two scales: for `A, B > 0` and every complex `ν`,
`∫ etr(−A T − B T⁻¹) Δ(T)^ν d_*T = Δ(A)^(−ν) 𝒦_ν(A^(1/2) B A^(1/2))` (§3.2). -/
theorem integral_two_scales_besselK {A B : Herm 𝕜 m} (hA : A ∈ posCone 𝕜 m)
    (hB : B ∈ posCone 𝕜 m) (ν : ℂ) :
    Integrable (fun T => (Real.exp (-(pairing A T + pairing B (hermInv T))) : ℂ) * detPow T ν)
        (invMeasure 𝕜 m) ∧
      ∫ T, (Real.exp (-(pairing A T + pairing B (hermInv T))) : ℂ) * detPow T ν ∂invMeasure 𝕜 m =
        detPow A (-ν) * besselK 𝕜 ν (sqrtConj A B) := by
  sorry

/-- The Mellin integral `∫ 𝒦_ν(X) Δ(X)^s d_*X = Γ_m(s) Γ_m(s + ν)` for
`Re s, Re(s + ν) > θ(m − 1)` (§3.2). -/
theorem mellin_besselK {ν s : ℂ} (hs : theta 𝕜 * ((m : ℝ) - 1) < s.re)
    (hsν : theta 𝕜 * ((m : ℝ) - 1) < (s + ν).re) :
    Integrable (fun X => besselK 𝕜 ν X * detPow X s) (invMeasure 𝕜 m) ∧
      ∫ X, besselK 𝕜 ν X * detPow X s ∂invMeasure 𝕜 m =
        coneGamma 𝕜 m s * coneGamma 𝕜 m (s + ν) := by
  sorry

/-! ## Layer 4: the Hankel transform -/

#check @MeasureTheory.Lp
#check @MeasureTheory.MemLp.toLp
#check @HasCompactSupport
#check @LinearIsometryEquiv
#check @ContinuousLinearMap.extend

/-- For real `b > θ(m − 1)` the Hankel transform is a unitary involution `U` of `L²(R_b)`; it maps
`etr(−S X)` to `Δ(S)^(−b) etr(−S⁻¹ Y)` for `S > 0`, and agrees almost everywhere with the Hankel
integral on continuous functions with compact support (§4.1). -/
theorem exists_hankel {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) :
    ∃ U : Lp ℂ 2 (rieszMeasure 𝕜 m b) ≃ₗᵢ[ℂ] Lp ℂ 2 (rieszMeasure 𝕜 m b),
      (∀ g, U (U g) = g) ∧
      (∀ S ∈ posCone 𝕜 m,
        ∀ hS : MemLp (fun X => (Real.exp (-pairing S X) : ℂ)) 2 (rieszMeasure 𝕜 m b),
          (U (hS.toLp _) : Herm 𝕜 m → ℂ) =ᵐ[rieszMeasure 𝕜 m b]
            fun Y => detPow S (-(b : ℂ)) * Real.exp (-pairing (hermInv S) Y)) ∧
      ∀ f : Herm 𝕜 m → ℂ, Continuous f → HasCompactSupport f →
        ∀ hf : MemLp f 2 (rieszMeasure 𝕜 m b),
          (U (hf.toLp f) : Herm 𝕜 m → ℂ) =ᵐ[rieszMeasure 𝕜 m b] hankel 𝕜 b f := by
  sorry

/-- The Fourier transform of a function of `Aᴴ A` on `𝕜^(l×m)`, `l ≥ m`, is
`π^(θ l m)` times the Hankel integral of order `lθ` at `Bᴴ B/4` (§4.2). -/
theorem fourier_gram {l : ℕ} (hl : m ≤ l) {f : Herm 𝕜 m → ℂ}
    (hf : Integrable fun A : Fin l → Fin m → 𝕜 => f (gramH A)) (B : Fin l → Fin m → 𝕜) :
    Integrable (fun X => besselJ 𝕜 ((theta 𝕜 * l : ℝ) : ℂ) (sqrtConj X ((1 / 4 : ℝ) • gramH B)) *
        f X) (rieszMeasure 𝕜 m (theta 𝕜 * l)) ∧
      ∫ A : Fin l → Fin m → 𝕜, f (gramH A) *
          Complex.exp (-(Complex.I * RCLike.re ((Matrix.of A)ᴴ * Matrix.of B).trace)) =
        ((Real.pi ^ (theta 𝕜 * l * m) : ℝ) : ℂ) *
          hankel 𝕜 (theta 𝕜 * l) f ((1 / 4 : ℝ) • gramH B) := by
  sorry

/-! ## Layer 5: Laguerre polynomials -/

#check @Polynomial.laguerre
#check @MeasureTheory.integral_tsum_of_summable_integral_norm


/-- The Laguerre polynomial is a finite sum: for real `b > θ(m − 1)`, a partition `κ` and every
family `c` of generalized binomial coefficients of `κ`, the integrand of `L^b_κ(X)` is integrable
and `L^b_κ(X) = [b]_κ Σ_σ c_σ (−1)^|σ| Φ_σ(X)/[b]_σ` at every self-adjoint `X` (§5.1). -/
theorem laguerre_eq_sum {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) {κ : Fin m → ℕ}
    (hκ : Antitone κ) {c : (Fin m → ℕ) → ℝ} (hc₀ : ∀ σ ∉ shapesUpTo m (∑ i, κ i), c σ = 0)
    (hc : ∀ X : Herm 𝕜 m, sphericalPoly κ (idH 𝕜 m + X) =
      ∑ σ ∈ shapesUpTo m (∑ i, κ i), c σ * sphericalPoly σ X) (X : Herm 𝕜 m) :
    Integrable (fun Y => (Real.exp (-pairing (idH 𝕜 m) Y) : ℂ) * (sphericalPoly κ Y : ℂ) *
        besselJ 𝕜 b (sqrtConj Y X)) (rieszMeasure 𝕜 m b) ∧
      laguerre 𝕜 b κ X = shiftedFactorial (theta 𝕜) b κ *
        ∑ σ ∈ shapesUpTo m (∑ i, κ i), (c σ : ℂ) * (-1) ^ (∑ i, σ i) * (sphericalPoly σ X : ℂ) /
          shiftedFactorial (theta 𝕜) b σ := by
  sorry

/-- The Laplace image `∫ etr(−S X) L^b_κ(X) R_b(dX) = [b]_κ Δ(S)^(−b) Φ_κ(I − S⁻¹)` for real
`b > θ(m − 1)` and `S > 0` (§5.2). -/
theorem laplace_laguerre {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) {κ : Fin m → ℕ}
    (hκ : Antitone κ) {S : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m) :
    Integrable (fun X => (Real.exp (-pairing S X) : ℂ) * laguerre 𝕜 b κ X) (rieszMeasure 𝕜 m b) ∧
      ∫ X, (Real.exp (-pairing S X) : ℂ) * laguerre 𝕜 b κ X ∂rieszMeasure 𝕜 m b =
        shiftedFactorial (theta 𝕜) b κ * detPow S (-(b : ℂ)) *
          (sphericalPoly κ (idH 𝕜 m - hermInv S) : ℂ) := by
  sorry

/-- Orthogonality with the norms `|κ|! [b]_κ / C_κ(I)` for the weight `etr(−X) R_b(dX)`, real
`b > θ(m − 1)` (§5.3). -/
theorem laguerre_orthogonal {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b)
    {κ μ : Fin m → ℕ} (hκ : Antitone κ) (hμ : Antitone μ) :
    Integrable (fun X => laguerre 𝕜 b κ X * laguerre 𝕜 b μ X) (laguerreWeight 𝕜 m b) ∧
      ∫ X, laguerre 𝕜 b κ X * laguerre 𝕜 b μ X ∂laguerreWeight 𝕜 m b =
        if κ = μ then
          ((∑ i, κ i).factorial : ℂ) * shiftedFactorial (theta 𝕜) b κ / zonalAtOne (jackParam 𝕜) κ
        else 0 := by
  sorry

/-- Completeness: a `K`-invariant function in `L²(etr(−X) R_b)` orthogonal to every `L^b_κ`
vanishes almost everywhere (§5.3). -/
theorem laguerre_complete {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) {g : Herm 𝕜 m → ℂ}
    (hg : MemLp g 2 (laguerreWeight 𝕜 m b))
    (hK : ∀ U : Matrix.unitaryGroup (Fin m) 𝕜,
      (fun X => g (Matrix.UnitaryGroup.selfAdjointConj U X)) =ᵐ[laguerreWeight 𝕜 m b] g)
    (horth : ∀ κ : Fin m → ℕ, Antitone κ →
      ∫ X, g X * laguerre 𝕜 b κ X ∂laguerreWeight 𝕜 m b = 0) :
    g =ᵐ[laguerreWeight 𝕜 m b] 0 := by
  sorry

/-- The generating function: for real `b > θ(m − 1)`, `X > 0` and `Z` of spectral radius less
than `1`, `Σ_κ L^b_κ(X) C_κ(Z)/|κ|! = Δ(I − Z)^(−b) ∫_K etr(−X k W kᴴ) dk` with
`W = Z (I − Z)⁻¹` (§5.4). -/
theorem hasSum_laguerre_zonal {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) {X : Herm 𝕜 m}
    (hX : X ∈ posCone 𝕜 m) {Z : Herm 𝕜 m} {ρ : ℝ} (hρ : ρ < 1) (hZ : SpecBound Z ρ) :
    HasSum (fun κ : {κ : Fin m → ℕ // Antitone κ} =>
        laguerre 𝕜 b κ.1 X * (zonal 𝕜 κ.1 Z : ℂ) / ((∑ i, κ.1 i).factorial : ℂ))
      (detPow (idH 𝕜 m - Z) (-(b : ℂ)) *
        ∫ U, (Real.exp (-pairing X (Matrix.UnitaryGroup.selfAdjointConj U
          (hermInv (idH 𝕜 m - Z) - idH 𝕜 m))) : ℂ)
          ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin m) 𝕜)) := by
  sorry

/-- The Laguerre functions are eigenfunctions of the Hankel integral with eigenvalues
`(−1)^|κ|`, for real `b > θ(m − 1)` and `Y ≥ 0` (§5.5). -/
theorem hankel_laguerre {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) {κ : Fin m → ℕ}
    (hκ : Antitone κ) {Y : Herm 𝕜 m} (hY : (Y : Matrix (Fin m) (Fin m) 𝕜).PosSemidef) :
    Integrable (fun X => besselJ 𝕜 b (sqrtConj X Y) * laguerreFn 𝕜 b κ X)
        (rieszMeasure 𝕜 m b) ∧
      hankel 𝕜 b (laguerreFn 𝕜 b κ) Y = (-1) ^ (∑ i, κ i) * laguerreFn 𝕜 b κ Y := by
  sorry

/-- The rectangular partitions: `L^b_(N,…,N)(X) = [b]_(N,…,N) ₁F₁(−N; b; X)` for real
`b > θ(m − 1)` and every self-adjoint `X` (§5.6). -/
theorem laguerre_rectangle {b : ℝ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b) (N : ℕ) (X : Herm 𝕜 m) :
    laguerre 𝕜 b (fun _ => N) X =
      shiftedFactorial (theta 𝕜) b (fun _ : Fin m => N) * pfq 𝕜 {-(N : ℂ)} {(b : ℂ)} X := by
  sorry

end Haar

end TauCetiRoadmap.BesselFunctionsOfMatrixArgumentAndHankelTransforms
