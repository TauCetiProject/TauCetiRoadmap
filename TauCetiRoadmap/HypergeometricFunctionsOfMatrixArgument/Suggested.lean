import Mathlib
import TauCeti.LinearAlgebra.Matrix.Hermitian.Congruence
import TauCeti.MeasureTheory.Measure.SelfAdjointMatrix.Basic
import TauCeti.RepresentationTheory.Compact.Haar
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Analysis.SpecialFunctions.GeneralizedHypergeometric.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Alternant

/-!
# Hypergeometric functions of matrix argument: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the corollaries stated in prose in the README are targets of the same standing.

The field is a variable `𝕜` with `[RCLike 𝕜]`, so every statement covers real symmetric
(`𝕜 = ℝ`, `θ = 1/2`, Jack parameter `α = 2`) and complex Hermitian (`𝕜 = ℂ`, `θ = 1`, `α = 1`)
matrices at once. Layer 5 is about `𝕜 = ℂ` only.

The first section copies, verbatim, definitions of GammaBetaAndLaplaceIntegralsOnMatrixCones (the
carrier, constants, powers, measures and the gamma function of the cone); the second copies
definitions of ZonalPolynomialsOfMatrixArgument (partitions, hooks, the shifted factorial and the
zonal polynomials). Both siblings own them in their Conventions.

Parameters are multisets of complex numbers, as in Mathlib's `Complex.regularizedHGFun` and Tau
Ceti's `Complex.generalizedHypergeometric`. The series `pfq` and `pfqTwo` are `tsum`s over
partitions coded as antitone vectors `κ : Fin m → ℕ`; every theorem that evaluates one carries
hypotheses (`Admissible`, `PFQRegion`, `PFQRegion₂`) under which the series converges absolutely,
so that no statement rests on the junk value of a divergent sum. Three statements need less, since
the terms they discard vanish exactly whatever the weights are: the terminating sum
`pfq_eq_sum_of_neg_nat` (a zero factor of `[−N]_κ`), the padding `pfq_padZero` (a zero zonal
polynomial) and the rank-one reduction `pfq_rankOne`, which assumes only that the one-row weights
`(b)_k` do not vanish (every term with two or more rows has a zero zonal polynomial).

Every theorem is a target with a `sorry` proof.
-/

noncomputable section

open MeasureTheory Matrix Complex Filter
open scoped ENNReal ComplexOrder MatrixOrder TauCeti.SelfAdjointMatrix Topology

namespace TauCetiRoadmap.HypergeometricFunctionsOfMatrixArgument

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

/-- The open matrix interval `0 < U < X`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
(Conventions); copied verbatim. -/
def coneInterval {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : Set (Herm 𝕜 m) :=
  {U | U ∈ posCone 𝕜 m ∧ X - U ∈ posCone 𝕜 m}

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


/-! ## Owned definitions: parameters -/

/-- The lower parameters `B` are admissible for rank `m` and `θ`: no `b − θ i` (`i < m`) is a
nonpositive integer, so that no `[b]_κ` vanishes. -/
def Admissible (θ : ℝ) (m : ℕ) (B : Multiset ℂ) : Prop :=
  ∀ b ∈ B, ∀ i : Fin m, ∀ n : ℕ, b - ((θ * (i : ℕ) : ℝ) : ℂ) ≠ -(n : ℂ)

/-- The coefficient `∏_(a ∈ A) [a]_κ / ∏_(b ∈ B) [b]_κ` of the series. -/
def hgWeight {n : ℕ} (θ : ℝ) (A B : Multiset ℂ) (κ : Fin n → ℕ) : ℂ :=
  (A.map fun a => shiftedFactorial θ a κ).prod / (B.map fun b => shiftedFactorial θ b κ).prod

/-- Some upper parameter is a nonpositive integer `−N`, so that the series terminates. -/
def Terminates (A : Multiset ℂ) : Prop :=
  ∃ N : ℕ, -(N : ℂ) ∈ A

/-! ## Owned definitions: the series -/

/-- The spectral bound `−r I ≤ X ≤ r I`. -/
def SpecBound (X : Herm 𝕜 m) (r : ℝ) : Prop :=
  ((r • idH 𝕜 m - X : Herm 𝕜 m) : Matrix (Fin m) (Fin m) 𝕜).PosSemidef ∧
    ((r • idH 𝕜 m + X : Herm 𝕜 m) : Matrix (Fin m) (Fin m) 𝕜).PosSemidef

/-- A region on which the series `pFq` converges absolutely at `X`: the series terminates, or
`p ≤ q`, or `p = q + 1` and the spectral radius of `X` is less than `1`. -/
def PFQRegion (A B : Multiset ℂ) (X : Herm 𝕜 m) : Prop :=
  Terminates A ∨ Multiset.card A ≤ Multiset.card B ∨
    (Multiset.card A = Multiset.card B + 1 ∧ ∃ r < 1, SpecBound X r)

/-- A region on which the two-argument series converges absolutely at `(X, Y)`: the series
terminates, or `p ≤ q`, or `p = q + 1` and the product of the spectral radii is less than `1`. -/
def PFQRegion₂ (A B : Multiset ℂ) (X Y : Herm 𝕜 m) : Prop :=
  Terminates A ∨ Multiset.card A ≤ Multiset.card B ∨
    (Multiset.card A = Multiset.card B + 1 ∧
      ∃ r s : ℝ, r * s < 1 ∧ SpecBound X r ∧ SpecBound Y s)

/-- The block matrix `diag(X, 0)` of size `m + 1`. -/
def padZero (X : Herm 𝕜 m) : Herm 𝕜 (m + 1) :=
  ⟨Matrix.reindex finSumFinEquiv finSumFinEquiv
      (Matrix.fromBlocks (X : Matrix (Fin m) (Fin m) 𝕜) 0 0 (0 : Matrix (Fin 1) (Fin 1) 𝕜)),
    (Matrix.IsHermitian.fromBlocks X.2 (by simp) Matrix.isHermitian_zero).submatrix _⟩

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The term `[A]_κ / [B]_κ · C_κ(X) / |κ|!` of the series. -/
def pfqTerm (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (κ : Fin m → ℕ) (X : Herm 𝕜 m) : ℂ :=
  hgWeight (theta 𝕜) A B κ * (zonal 𝕜 κ X : ℂ) / ((∑ i, κ i).factorial : ℂ)

/-- The hypergeometric function `pFq(A; B; X) = Σ_κ [A]_κ / [B]_κ · C_κ(X) / |κ|!`, summed over
all partitions with at most `m` parts. -/
def pfq (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  ∑' κ : {κ : Fin m → ℕ // Antitone κ}, pfqTerm 𝕜 A B κ.1 X

/-- The partial sum of `pfq` over the partitions of size at most `N`. -/
def partialPFQ (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (N : ℕ)
    (A B : Multiset ℂ) (X : Herm 𝕜 m) : ℂ :=
  ∑ κ ∈ shapesUpTo m N, pfqTerm 𝕜 A B κ X

/-- The two-argument function `pFq(A; B; X, Y) = Σ_κ [A]_κ / [B]_κ · C_κ(X) C_κ(Y) / (|κ|! C_κ(I))`.
-/
def pfqTwo (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (X Y : Herm 𝕜 m) : ℂ :=
  ∑' κ : {κ : Fin m → ℕ // Antitone κ},
    hgWeight (theta 𝕜) A B κ.1 * (zonal 𝕜 κ.1 X : ℂ) * (zonal 𝕜 κ.1 Y : ℂ) /
      (((∑ i, κ.1 i).factorial : ℂ) * (zonalAtOne (jackParam 𝕜) κ.1 : ℂ))

end Haar

/-! ## Layer 1: parameters and weights -/

/-- Admissibility is the nonvanishing of every `[b]_κ`, and already of the `[b]_κ` at the
rectangular partitions `(N, …, N)` (1.1). -/
theorem admissible_iff_shiftedFactorial_ne_zero (θ : ℝ) (B : Multiset ℂ) :
    (Admissible θ m B ↔ ∀ b ∈ B, ∀ κ : Fin m → ℕ, shiftedFactorial θ b κ ≠ 0) ∧
      (Admissible θ m B ↔ ∀ b ∈ B, ∀ N : ℕ, shiftedFactorial θ b (fun _ : Fin m => N) ≠ 0) := by
  sorry

/-- Adding a box in row `i` multiplies the weight by `∏ (a + κᵢ − θ i) / ∏ (b + κᵢ − θ i)`
(1.2). -/
theorem hgWeight_addBox {n : ℕ} (θ : ℝ) (A B : Multiset ℂ) (κ : Fin n → ℕ) (i : Fin n) :
    hgWeight θ A B (κ + Pi.single i 1) =
      hgWeight θ A B κ *
        (A.map fun a => a + (κ i : ℂ) - ((θ * (i : ℕ) : ℝ) : ℂ)).prod /
          (B.map fun b => b + (κ i : ℂ) - ((θ * (i : ℕ) : ℝ) : ℂ)).prod := by
  sorry

/-- `Σ_(|κ| = k) [a]_κ C_κ(I) = (m a)_k` (1.3). -/
theorem sum_shiftedFactorial_zonalAtOne (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (a : ℂ) (k : ℕ) :
    ∑ κ ∈ shapes m k, shiftedFactorial (theta 𝕜) a κ * (zonalAtOne (jackParam 𝕜) κ : ℂ) =
      (ascPochhammer ℂ k).eval ((m : ℂ) * a) := by
  sorry

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-! ## Layer 2: the series -/

/-- Absolute convergence on the region (2.1). -/
theorem summable_norm_pfqTerm {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B)
    {X : Herm 𝕜 m} (hX : PFQRegion A B X) :
    Summable fun κ : {κ : Fin m → ℕ // Antitone κ} => ‖pfqTerm 𝕜 A B κ.1 X‖ := by
  sorry

/-- The partial sums converge locally uniformly on the region, and `pfq` is continuous there
(2.1). -/
theorem tendstoLocallyUniformlyOn_partialPFQ {A B : Multiset ℂ}
    (hB : Admissible (theta 𝕜) m B) :
    IsOpen {X : Herm 𝕜 m | PFQRegion A B X} ∧
      TendstoLocallyUniformlyOn (fun N X => partialPFQ 𝕜 N A B X) (pfq 𝕜 A B) atTop
        {X : Herm 𝕜 m | PFQRegion A B X} ∧
      ContinuousOn (pfq 𝕜 A B) {X : Herm 𝕜 m | PFQRegion A B X} := by
  sorry

/-- A non-terminating series diverges: for `p ≥ q + 2` at every nonzero `X`, for `p = q + 1`
when the spectral radius of `X` exceeds `1` (2.1). At spectral radius `1` nothing is claimed. -/
theorem not_summable_pfqTerm {A B : Multiset ℂ} (hA : ∀ a ∈ A, ∀ n : ℕ, a ≠ -(n : ℂ))
    (hB : Admissible (theta 𝕜) m B) {X : Herm 𝕜 m}
    (h : (Multiset.card B + 2 ≤ Multiset.card A ∧ X ≠ 0) ∨
      (Multiset.card A = Multiset.card B + 1 ∧ ¬ SpecBound X 1)) :
    ¬ Summable fun κ : {κ : Fin m → ℕ // Antitone κ} => pfqTerm 𝕜 A B κ.1 X := by
  sorry

/-- The series grouped by degree, with its constant term `1` and its linear term
`(∏ a / ∏ b) tr X` (2.2). -/
theorem hasSum_degree {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B) {X : Herm 𝕜 m}
    (hX : PFQRegion A B X) :
    HasSum (fun k => ∑ κ ∈ shapes m k, pfqTerm 𝕜 A B κ X) (pfq 𝕜 A B X) ∧
      ∑ κ ∈ shapes m 0, pfqTerm 𝕜 A B κ X = 1 ∧
      ∑ κ ∈ shapes m 1, pfqTerm 𝕜 A B κ X =
        A.prod / B.prod * (RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace : ℂ) := by
  sorry

/-- Stability of zonal polynomials under `X ↦ diag(X, 0)` (2.3). -/
theorem zonal_padZero {κ : Fin (m + 1) → ℕ} (hκ : Antitone κ) (X : Herm 𝕜 m) :
    zonal 𝕜 κ (padZero X) = if κ (Fin.last m) = 0 then zonal 𝕜 (Fin.init κ) X else 0 := by
  sorry

/-- `pFq(A; B; diag(X, 0)) = pFq(A; B; X)`, with no hypothesis on the parameters (2.3). -/
theorem pfq_padZero (A B : Multiset ℂ) (X : Herm 𝕜 m) :
    pfq 𝕜 A B (padZero X) = pfq 𝕜 A B X := by
  sorry

/-- At a rank-one diagonal matrix the series is the scalar `pFq` (2.3). Admissibility is not
assumed: every term with two or more rows has the factor `C_κ(diag(x, 0, …, 0)) = 0`, whatever the
value of its weight. -/
theorem pfq_rankOne {A B : Multiset ℂ} (hB : ∀ b ∈ B, ∀ n : ℕ, b ≠ -(n : ℂ)) {x : ℝ}
    (hx : Multiset.card A ≤ Multiset.card B ∨
      (Multiset.card A = Multiset.card B + 1 ∧ |x| < 1)) :
    pfq 𝕜 A B (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) (Pi.single (0 : Fin (m + 1)) x)) =
      Complex.generalizedHypergeometric A B x := by
  sorry

/-- A terminating series is the finite sum over `|κ| ≤ m N`, at every self-adjoint `X` and with
no hypothesis on the lower parameters (2.4). -/
theorem pfq_eq_sum_of_neg_nat {A B : Multiset ℂ} {N : ℕ} (hN : -(N : ℂ) ∈ A) (X : Herm 𝕜 m) :
    pfq 𝕜 A B X = ∑ κ ∈ shapesUpTo m (m * N), pfqTerm 𝕜 A B κ X := by
  sorry

/-! ## Layer 3: two matrix arguments -/

/-- Absolute convergence of the two-argument series (3.1). -/
theorem summable_norm_pfqTwo {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B)
    {X Y : Herm 𝕜 m} (hXY : PFQRegion₂ A B X Y) :
    Summable fun κ : {κ : Fin m → ℕ // Antitone κ} =>
      ‖hgWeight (theta 𝕜) A B κ.1 * (zonal 𝕜 κ.1 X : ℂ) * (zonal 𝕜 κ.1 Y : ℂ) /
        (((∑ i, κ.1 i).factorial : ℂ) * (zonalAtOne (jackParam 𝕜) κ.1 : ℂ))‖ := by
  sorry

/-- The compact average of `pFq(A; B; X^(1/2) k Y kᴴ X^(1/2))` is `pFq(A; B; X, Y)` (3.1). -/
theorem integral_pfq_sqrtConj {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B)
    {X Y : Herm 𝕜 m} (hX : (X : Matrix (Fin m) (Fin m) 𝕜).PosSemidef)
    (hXY : PFQRegion₂ A B X Y) :
    ∫ U, pfq 𝕜 A B (sqrtConj X (Matrix.UnitaryGroup.selfAdjointConj U Y))
        ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin m) 𝕜) =
      pfqTwo 𝕜 A B X Y := by
  sorry

/-- The orbital integral `∫_K exp(Re tr(X k Y kᴴ)) dk = ₀F₀(X, Y)` for all self-adjoint `X`, `Y`
(3.2). -/
theorem integral_exp_pairing_conj (X Y : Herm 𝕜 m) :
    ∫ U, (Real.exp (pairing X (Matrix.UnitaryGroup.selfAdjointConj U Y)) : ℂ)
        ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin m) 𝕜) =
      pfqTwo 𝕜 0 0 X Y := by
  sorry

/-! ## Layer 4: integral transforms and limits -/

/-- The Laplace transform raises `(p, q)` to `(p + 1, q)` (4.1). -/
theorem laplace_pfq {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B) {S : Herm 𝕜 m}
    (hS : S ∈ posCone 𝕜 m) {a : ℂ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a.re) {Y : Herm 𝕜 m}
    (hY : Terminates A ∨ Multiset.card A < Multiset.card B ∨
      (Multiset.card A = Multiset.card B ∧
        (((Y : Matrix (Fin m) (Fin m) 𝕜).PosSemidef ∧ S - Y ∈ posCone 𝕜 m) ∨
          ((-Y : Herm 𝕜 m) : Matrix (Fin m) (Fin m) 𝕜).PosSemidef ∧ S + Y ∈ posCone 𝕜 m))) :
    Integrable (fun X => (Real.exp (-pairing S X) : ℂ) * detPow X a *
        pfq 𝕜 A B (sqrtConj X Y)) (invMeasure 𝕜 m) ∧
      ∫ X, (Real.exp (-pairing S X) : ℂ) * detPow X a * pfq 𝕜 A B (sqrtConj X Y)
          ∂invMeasure 𝕜 m =
        coneGamma 𝕜 m a * detPow S (-a) * pfq 𝕜 (a ::ₘ A) B (sqrtConj (hermInv S) Y) := by
  sorry

/-- The beta transform raises `(p, q)` to `(p + 1, q + 1)` (4.2). -/
theorem beta_pfq {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B) {a b : ℂ}
    (ha : theta 𝕜 * ((m : ℝ) - 1) < a.re) (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    {Y : Herm 𝕜 m} (hY : PFQRegion A B Y) :
    IntegrableOn (fun U => detPow U (a - dimDivRank 𝕜 m) *
        detPow (idH 𝕜 m - U) (b - dimDivRank 𝕜 m) * pfq 𝕜 A B (sqrtConj U Y))
        (coneInterval (idH 𝕜 m)) (coordVolume 𝕜 m) ∧
      ∫ U in coneInterval (idH 𝕜 m), detPow U (a - dimDivRank 𝕜 m) *
          detPow (idH 𝕜 m - U) (b - dimDivRank 𝕜 m) * pfq 𝕜 A B (sqrtConj U Y)
          ∂coordVolume 𝕜 m =
        coneGamma 𝕜 m a * coneGamma 𝕜 m b / coneGamma 𝕜 m (a + b) *
          pfq 𝕜 (a ::ₘ A) ((a + b) ::ₘ B) Y := by
  sorry

/-- The Laplace transform of the two-argument function (4.3). -/
theorem laplace_pfqTwo {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B) {S : Herm 𝕜 m}
    (hS : S ∈ posCone 𝕜 m) {a : ℂ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a.re) {Y : Herm 𝕜 m}
    (hY : Terminates A ∨ Multiset.card A < Multiset.card B ∨
      (Multiset.card A = Multiset.card B ∧
        ∃ r s : ℝ, r * s < 1 ∧ SpecBound (hermInv S) r ∧ SpecBound Y s)) :
    Integrable (fun X => (Real.exp (-pairing S X) : ℂ) * detPow X a * pfqTwo 𝕜 A B X Y)
        (invMeasure 𝕜 m) ∧
      ∫ X, (Real.exp (-pairing S X) : ℂ) * detPow X a * pfqTwo 𝕜 A B X Y ∂invMeasure 𝕜 m =
        coneGamma 𝕜 m a * detPow S (-a) * pfqTwo 𝕜 (a ::ₘ A) B (hermInv S) Y := by
  sorry

/-- Confluence in an upper parameter: `pFq(A, c; B; X/c) → pFq(A; B; X)` locally uniformly on
all self-adjoint matrices when `p ≤ q` (4.4). -/
theorem tendstoLocallyUniformly_pfq_upper {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B)
    (hAB : Multiset.card A ≤ Multiset.card B) :
    TendstoLocallyUniformly (fun (c : ℝ) (X : Herm 𝕜 m) => pfq 𝕜 ((c : ℂ) ::ₘ A) B (c⁻¹ • X))
      (pfq 𝕜 A B) atTop := by
  sorry

/-- Confluence in a lower parameter: `pFq(A; B, c; c X) → pFq(A; B; X)` locally uniformly on the
region when `p ≤ q + 1` (4.4). -/
theorem tendstoLocallyUniformlyOn_pfq_lower {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B)
    (hAB : Multiset.card A ≤ Multiset.card B + 1) :
    TendstoLocallyUniformlyOn (fun (c : ℝ) (X : Herm 𝕜 m) => pfq 𝕜 A ((c : ℂ) ::ₘ B) (c • X))
      (pfq 𝕜 A B) atTop {X : Herm 𝕜 m | PFQRegion A B X} := by
  sorry

/-- The terminating Gauss sum `₂F₁(−N, b; c; I) = [c − b]_(N^m) / [c]_(N^m)` (4.5). -/
theorem pfq_neg_nat_at_one (N : ℕ) (b : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c}) :
    pfq 𝕜 {-(N : ℂ), b} {c} (idH 𝕜 m) =
      shiftedFactorial (theta 𝕜) (c - b) (fun _ : Fin m => N) /
        shiftedFactorial (theta 𝕜) c (fun _ : Fin m => N) := by
  sorry

end Haar

/-! ## Layer 5: the complex Hermitian case -/

/-- `H_κ C_κ(x) a_δ(x) = |κ|! a_(κ+δ)(x)` for the complex zonal polynomials, with the alternants
`a_δ = det(xᵢ^(m−1−j))` and `a_(κ+δ) = det(xᵢ^(κⱼ+m−1−j))`: the Schur form of
ZonalPolynomialsOfMatrixArgument §4.1 in the alternant coding used by 5.2 (5.1). -/
theorem zonal_complex_mul_alternant {κ : Fin m → ℕ} (hκ : Antitone κ) (x : Fin m → ℝ) :
    hookProd 1 κ * zonal ℂ κ (TauCeti.selfAdjointDiagonal (𝕜 := ℂ) x) *
        MvPolynomial.eval x (TauCeti.alternant (Fin m) ℝ fun j => m - 1 - (j : ℕ)) =
      (∑ i, κ i).factorial *
        MvPolynomial.eval x (TauCeti.alternant (Fin m) ℝ fun j => κ j + (m - 1 - (j : ℕ))) := by
  sorry

/-- The determinant formula
`a_δ(x) pFq(A; B; diag(x)) = det(xᵢ^(m−1−j) pFq(A − j; B − j; xᵢ))` for complex Hermitian
matrices (5.2). -/
theorem pfq_complex_mul_det {A B : Multiset ℂ} (hB : Admissible (theta ℂ) m B) (x : Fin m → ℝ)
    (hx : Multiset.card A ≤ Multiset.card B ∨
      (Multiset.card A = Multiset.card B + 1 ∧ ∀ i, |x i| < 1)) :
    (Matrix.of fun i j : Fin m => (x i : ℂ) ^ (m - 1 - (j : ℕ))).det *
        pfq ℂ A B (TauCeti.selfAdjointDiagonal (𝕜 := ℂ) x) =
      (Matrix.of fun i j : Fin m => (x i : ℂ) ^ (m - 1 - (j : ℕ)) *
        Complex.generalizedHypergeometric (A.map fun a => a - (j : ℕ))
          (B.map fun b => b - (j : ℕ)) (x i)).det := by
  sorry

/-! ## Supplier declarations named in the README -/

#check @Finset.prod_ne_zero_iff
#check @Multiset.prod_map_mul
#check @div_mul_div_comm
#check @YoungDiagram.transpose
#check @Nat.Partition.hasProd_powerSeriesMk_card_restricted
#check @Complex.one_add_cpow_hasFPowerSeriesOnBall_zero
#check @Summable.of_norm_bounded
#check @tendstoUniformlyOn_tsum
#check @Matrix.IsHermitian.eigenvalues
#check @Complex.regularizedHGFun
#check @Complex.radius_regularizedHGFunSeries_eq_top
#check @Complex.radius_regularizedHGFunSeries_eq_one
#check @HasSum.sigma
#check @Function.Injective.tsum_eq
#check @Complex.regularizedHGFunCoeff
#check @Complex.regularizedHGFunCoeff_add_one
#check @tsum_eq_sum
#check @MeasureTheory.integral_tsum_of_summable_integral_norm
#check @MvPolynomial.funext_set
#check @tendsto_tsum_of_dominated_convergence
#check @Matrix.det_vandermonde
#check @Complex.Gamma_add_nat_div_Gamma_eq
#check @TauCeti.haarProb
#check @Matrix.UnitaryGroup.selfAdjointConj
#check @TauCeti.selfAdjointDiagonal
#check @Complex.generalizedHypergeometric
#check @TauCeti.alternant

end TauCetiRoadmap.HypergeometricFunctionsOfMatrixArgument
