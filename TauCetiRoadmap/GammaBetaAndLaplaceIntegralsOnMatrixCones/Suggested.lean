import Mathlib
import TauCeti.Analysis.Matrix.SelfAdjoint
import TauCeti.Analysis.SpecialFunctions.MultivariateGamma.Basic
import TauCeti.LinearAlgebra.Matrix.Hermitian.Congruence
import TauCeti.MeasureTheory.Measure.HermitianMatrix.Lebesgue
import TauCeti.MeasureTheory.Measure.SymmetricMatrix.Lebesgue
import TauCeti.RepresentationTheory.Compact.Haar
import TauCeti.Topology.Algebra.UnitaryGroup

/-!
# Gamma, beta and Laplace integrals on matrix cones: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the corollaries the README states in prose are targets of the same standing.

The field is a variable `𝕜` with `[RCLike 𝕜]`, so every statement covers real symmetric
(`𝕜 = ℝ`) and complex Hermitian (`𝕜 = ℂ`) matrices at once. The carrier is Tau Ceti's
`selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)` with the Frobenius structure of the scope
`TauCeti.SelfAdjointMatrix`; `coordVolume` rescales its trace-form `volume` to the product of the
independent real coordinates. Lower triangular matrices with real diagonal are coded by the
self-adjoint matrix with the same entries on and below the diagonal (`lowerPart`), so that
`coordVolume` is also the coordinate measure `dT` of triangular coordinates.

The instance `hermFiniteDimensional` only restates `FiniteDimensional.finiteDimensional_submodule`
so that `volume` elaborates on the generic carrier under `import Mathlib`.

The Euclidean Jordan algebra definitions `IsCompleteSystem`, `IsPrimitive`, `IsJordanFrame`,
`rank`, `quadratic`, `IsJordanIdeal` and `IsSimpleJordan` are verbatim copies of the definitions
of EuclideanJordanAlgebras §§1.2, 2.1, 2.3, 3.1 and 6.1, which own them.

Three targets are proved here and are to be moved as they stand: `coordVolume_real`,
`coordVolume_complex` and `coneGamma_real`. Two proved statements are sanity checks, not
headlines: `charpoly_sqrtConj_swap` (three rewrites with Mathlib lemmas) and `coneGamma_add_one`
(`Complex.Gamma_add_one` under a product). Every other theorem is a target with a `sorry` proof.
The file ends with a catalogue of the supplier declarations the README names that are in its
imports. The README also names Tau Ceti declarations that no statement here needs, which are
cited by module and not imported: `MeasureTheory.lintegral_comp_selfAdjointConjugate`
(`TauCeti/MeasureTheory/Measure/HermitianMatrix/Jacobian.lean`),
`Matrix.det_symmetricCongruenceLinearMap` and
`Matrix.GeneralLinearGroup.map_symmetricCongruence_symmetricLebesgue`
(`TauCeti/MeasureTheory/Measure/SymmetricMatrix/Congruence.lean`),
`TauCeti.map_symmetricInv_symmetricLebesgue`
(`TauCeti/MeasureTheory/Measure/SymmetricMatrix/Inv.lean`),
`TauCeti.exists_lintegral_selfAdjoint_spectral`
(`TauCeti/MeasureTheory/Measure/SelfAdjointMatrix/SpectralIntegration.lean`),
`Matrix.PosDef.exists_isUpperTriangular_conjTranspose_mul_self_eq`
(`TauCeti/Analysis/Matrix/LDL.lean`) and `Matrix.IsLowerTriangular.eq_of_mul_transpose_self_eq`
(`TauCeti/LinearAlgebra/Matrix/Triangular.lean`).
-/

noncomputable section

open MeasureTheory Matrix Complex
open scoped ENNReal ComplexOrder MatrixOrder TauCeti.SelfAdjointMatrix

namespace TauCetiRoadmap.GammaBetaAndLaplaceIntegralsOnMatrixCones

/-! ## Euclidean Jordan algebras (copies of EuclideanJordanAlgebras definitions) -/

/-- A complete system of orthogonal idempotents. Owned by EuclideanJordanAlgebras §1.2; copied
verbatim. -/
structure IsCompleteSystem {J : Type*} [NonAssocCommRing J] {n : ℕ} (p : Fin n → J) : Prop where
  /-- Every member is nonzero. -/
  nonzero : ∀ i, p i ≠ 0
  /-- Every member is an idempotent. -/
  idempotent : ∀ i, IsIdempotentElem (p i)
  /-- Distinct members are orthogonal. -/
  orthogonal : ∀ i j, i ≠ j → p i * p j = 0
  /-- The members sum to the unit. -/
  sum_eq_one : ∑ i, p i = 1

/-- A primitive idempotent: nonzero, with no nonzero idempotent strictly below it. Owned by
EuclideanJordanAlgebras §2.1; copied verbatim. -/
def IsPrimitive {J : Type*} [NonAssocCommRing J] (p : J) : Prop :=
  p ≠ 0 ∧ IsIdempotentElem p ∧
    ∀ q : J, IsIdempotentElem q → p * q = q → q = 0 ∨ q = p

/-- A Jordan frame: a complete system of primitive idempotents. Owned by EuclideanJordanAlgebras
§2.1; copied verbatim. -/
def IsJordanFrame {J : Type*} [NonAssocCommRing J] {n : ℕ} (p : Fin n → J) : Prop :=
  IsCompleteSystem p ∧ ∀ i, IsPrimitive (p i)

/-- The rank, as the largest size of a Jordan frame. Owned by EuclideanJordanAlgebras §2.3;
copied verbatim. -/
def rank (J : Type*) [NonAssocCommRing J] : ℕ :=
  sSup {n : ℕ | ∃ p : Fin n → J, IsJordanFrame p}

/-- The quadratic representation `P(x) = 2 L_x² − L_(x²)`. Owned by EuclideanJordanAlgebras §3.1;
copied verbatim. -/
def quadratic (J : Type*) [NonAssocCommRing J] [Module ℝ J] [SMulCommClass ℝ J J]
    [IsScalarTower ℝ J J] (x : J) : Module.End ℝ J :=
  (2 : ℝ) • (LinearMap.mulLeft ℝ x * LinearMap.mulLeft ℝ x) - LinearMap.mulLeft ℝ (x * x)

/-- An ideal: a submodule stable under multiplication by every element. Owned by
EuclideanJordanAlgebras §6.1; copied verbatim. -/
def IsJordanIdeal {J : Type*} [NonAssocCommRing J] [Module ℝ J] (I : Submodule ℝ J) : Prop :=
  ∀ x : J, ∀ y ∈ I, x * y ∈ I

/-- A simple algebra: nontrivial, with no ideals other than `⊥` and `⊤`. Owned by
EuclideanJordanAlgebras §6.1; copied verbatim. -/
def IsSimpleJordan (J : Type*) [NonAssocCommRing J] [Module ℝ J] : Prop :=
  Nontrivial J ∧ ∀ I : Submodule ℝ J, IsJordanIdeal I → I = ⊥ ∨ I = ⊤

/-! ## Carrier, constants and measures -/

/-- The real vector space of `m × m` self-adjoint matrices over `𝕜`. -/
abbrev Herm (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Type _ :=
  selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)

instance hermFiniteDimensional {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} :
    FiniteDimensional ℝ (Herm 𝕜 m) :=
  FiniteDimensional.finiteDimensional_submodule _

/-- `θ = d / 2`, where `d = dim_ℝ 𝕜` is `1` for `ℝ` and `2` for `ℂ`. -/
def theta (𝕜 : Type*) [RCLike 𝕜] : ℝ := (Module.finrank ℝ 𝕜 : ℝ) / 2

/-- The real dimension `n = m + θ m (m − 1)` of `Herm 𝕜 m`. -/
def coneDim (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ := m + theta 𝕜 * m * (m - 1)

/-- The exponent `h = n / m = 1 + θ (m − 1)` of the invariant measure. -/
def dimDivRank (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ := 1 + theta 𝕜 * (m - 1)

/-- The identity matrix as an element of `Herm 𝕜 m`. -/
def idH (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Herm 𝕜 m :=
  ⟨1, (Matrix.isHermitian_one : (1 : Matrix (Fin m) (Fin m) 𝕜).IsHermitian)⟩

/-- The open cone of positive definite matrices. -/
def posCone (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Set (Herm 𝕜 m) :=
  {X | (X : Matrix (Fin m) (Fin m) 𝕜).PosDef}

/-- The open matrix interval `0 < U < X`. -/
def coneInterval {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : Set (Herm 𝕜 m) :=
  {U | U ∈ posCone 𝕜 m ∧ X - U ∈ posCone 𝕜 m}

/-- The determinant `Δ(X)`, a real number for self-adjoint `X`. -/
def hdet {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : ℝ :=
  RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).det

/-- The leading principal minor of order `k`; it is `1` for `k = 0`. -/
def leadingMinor {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) (k : Fin (m + 1)) : ℝ :=
  RCLike.re ((X : Matrix (Fin m) (Fin m) 𝕜).submatrix (Fin.castLE k.is_le)
    (Fin.castLE k.is_le)).det

/-- The generalized power `Δ_s(X) = ∏ⱼ Δⱼ(X)^(sⱼ − sⱼ₊₁)` with `s_(m+1) = 0`, written as
`∏ⱼ (Δⱼ(X) / Δⱼ₋₁(X))^(sⱼ)` through real logarithms. -/
def vectorPower {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (s : Fin m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  Complex.exp (∑ j : Fin m, s j *
    ((Real.log (leadingMinor X j.succ) - Real.log (leadingMinor X j.castSucc) : ℝ) : ℂ))

/-- The scalar power `Δ(X)^a`, through the real logarithm of `Δ(X)`. -/
def detPow {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) (a : ℂ) : ℂ :=
  Complex.exp (a * (Real.log (hdet X) : ℂ))

/-- The real trace pairing `⟨S, X⟩ = Re tr(S X)`. -/
def pairing {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (S X : Herm 𝕜 m) : ℝ :=
  RCLike.re ((S : Matrix (Fin m) (Fin m) 𝕜) * X).trace

/-- `etr X` is `exp(−tr X)` (Muirhead writes `etr(−X)` for this). -/
def etr {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : ℝ :=
  Real.exp (-RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace)

variable {𝕜 : Type*} [RCLike 𝕜] {m : ℕ}

/-- Coordinate Lebesgue measure `dX`: the product of Lebesgue measures in the real diagonal
entries and the real and imaginary parts of the entries below the diagonal. It is the
trace-form volume divided by `2^((n − m)/2)`. -/
def coordVolume (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) :
    Measure (Herm 𝕜 m) :=
  ENNReal.ofReal (2 ^ (-(coneDim 𝕜 m - m) / 2)) • volume

/-- The invariant measure `d_*X = Δ(X)^(−h) dX` on the cone. -/
def invMeasure (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) :
    Measure (Herm 𝕜 m) :=
  ((coordVolume 𝕜 m).restrict (posCone 𝕜 m)).withDensity
    fun X => ENNReal.ofReal (hdet X ^ (-dimDivRank 𝕜 m))

/-- Inversion of a self-adjoint matrix (Mathlib's junk inverse off the invertible ones). -/
def hermInv {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : Herm 𝕜 m :=
  ⟨(X : Matrix (Fin m) (Fin m) 𝕜)⁻¹, Matrix.IsHermitian.inv X.2⟩

/-! ## Triangular coordinates -/

/-- The lower triangular matrix with the entries of `A` on and below the diagonal. -/
def lowerPart {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (A : Herm 𝕜 m) : Matrix (Fin m) (Fin m) 𝕜 :=
  Matrix.of fun i j => if j ≤ i then (A : Matrix (Fin m) (Fin m) 𝕜) i j else 0

/-- The chart of lower triangular matrices with positive diagonal. -/
def lowerChart (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Set (Herm 𝕜 m) :=
  {A | ∀ i, 0 < RCLike.re ((A : Matrix (Fin m) (Fin m) 𝕜) i i)}

/-- The Gram matrix `T Tᴴ` of the lower triangular matrix `T = lowerPart A`. -/
def lowerGram {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (A : Herm 𝕜 m) : Herm 𝕜 m :=
  Matrix.selfAdjointConjugate ℝ (lowerPart A) (idH 𝕜 m)

/-- The Jacobian `2^m ∏ᵢ tᵢᵢ^(1 + d(m − i))` of `T ↦ T Tᴴ` (one-based `i`). -/
def lowerJacobian {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (A : Herm 𝕜 m) : ℝ :=
  2 ^ m * ∏ i : Fin m, RCLike.re ((A : Matrix (Fin m) (Fin m) 𝕜) i i) ^
    (1 + Module.finrank ℝ 𝕜 * (m - 1 - (i : ℕ)))

/-! ## Constants -/

/-- The cone gamma function `Γ_m(s) = π^((n − m)/2) ∏ⱼ Γ(sⱼ − θ (j − 1))`, as a product. -/
def coneGammaVec (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (s : Fin m → ℂ) : ℂ :=
  ((Real.pi ^ ((coneDim 𝕜 m - m) / 2) : ℝ) : ℂ) *
    ∏ j : Fin m, Complex.Gamma (s j - (theta 𝕜 * (j : ℕ) : ℝ))

/-- The scalar cone gamma function `Γ_m(a)`. -/
def coneGamma (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (a : ℂ) : ℂ := coneGammaVec 𝕜 m fun _ => a

/-- The spectral constant on the decreasing chamber,
`m! π^((n − m)/2) ∏ⱼ Γ(1 + θ) / Γ(1 + j θ)`. -/
def spectralConstant (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ :=
  m.factorial * Real.pi ^ ((coneDim 𝕜 m - m) / 2) *
    ∏ j : Fin m, Real.Gamma (1 + theta 𝕜) / Real.Gamma (1 + ((j : ℕ) + 1) * theta 𝕜)

/-- The decreasing chamber. -/
def chamber (m : ℕ) : Set (Fin m → ℝ) := {x | StrictAnti x}

/-! ## The tube domain -/

/-- The entrywise embedding `𝕜 → ℂ`, `z ↦ Re z + i Im z`. -/
def toComplex {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Matrix (Fin m) (Fin m) 𝕜) :
    Matrix (Fin m) (Fin m) ℂ :=
  X.map fun z => (RCLike.re z : ℂ) + (RCLike.im z : ℂ) * Complex.I

/-- The point `S + i T` of the complexification. -/
def tubePoint {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (S T : Herm 𝕜 m) : Matrix (Fin m) (Fin m) ℂ :=
  toComplex (S : Matrix (Fin m) (Fin m) 𝕜) + Complex.I • toComplex (T : Matrix (Fin m) (Fin m) 𝕜)

/-- The complexification `V_ℂ` in linear coordinates `w` for a real basis `b` of `Herm 𝕜 m`. -/
def complexify {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℝ (Herm 𝕜 m)) (w : ι → ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  ∑ k, w k • toComplex (b k : Matrix (Fin m) (Fin m) 𝕜)

/-- The tube `Ω + i V` in the coordinates of `complexify b`. -/
def tubeCoords {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℝ (Herm 𝕜 m)) : Set (ι → ℂ) :=
  {w | ∑ k, (w k).re • b k ∈ posCone 𝕜 m}

/-- The holomorphic logarithm of `Δ` on the tube: for `Z = S + i T` with `S > 0`,
`log Δ(S) + Σ_τ log(1 + i τ)` over the eigenvalues `τ` of `S⁻¹ T`. -/
def tubeLogDet {m : ℕ} (Z : Matrix (Fin m) (Fin m) ℂ) : ℂ :=
  let S : Matrix (Fin m) (Fin m) ℂ := (2 : ℂ)⁻¹ • (Z + Zᴴ)
  let T : Matrix (Fin m) (Fin m) ℂ := (2 * Complex.I)⁻¹ • (Z - Zᴴ)
  (Real.log S.det.re : ℂ) +
    ((S⁻¹ * T).charpoly.roots.map fun τ => Complex.log (1 + Complex.I * τ)).sum

section MeasureDefs

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The Laplace transform `𝓛f(Z) = ∫_Ω e^(−tr(Z X)) f(X) dX` on the complexification. -/
def laplace (f : Herm 𝕜 m → ℂ) (Z : Matrix (Fin m) (Fin m) ℂ) : ℂ :=
  ∫ X in posCone 𝕜 m,
    Complex.exp (-(Z * toComplex (X : Matrix (Fin m) (Fin m) 𝕜)).trace) * f X ∂coordVolume 𝕜 m

/-- Absolute convergence of the Laplace integral at a real point `S`. -/
def Damped (f : Herm 𝕜 m → ℂ) (S : Herm 𝕜 m) : Prop :=
  IntegrableOn (fun X => (Real.exp (-pairing S X) : ℂ) * f X) (posCone 𝕜 m) (coordVolume 𝕜 m)

/-- Cone convolution `(f * g)(X) = ∫_(0 < Y < X) f(X − Y) g(Y) dY`. -/
def coneConv (f g : Herm 𝕜 m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  ∫ Y in coneInterval X, f (X - Y) * g Y ∂coordVolume 𝕜 m

end MeasureDefs

/-! ## Layer 1: the determinant law, product arguments and generalized powers -/

section Jordan

variable {J : Type*} [NonAssocCommRing J] [Module ℝ J]
  [SMulCommClass ℝ J J] [IsScalarTower ℝ J J] [IsCommJordan J]
  [Module.Finite ℝ J] [IsFormallyReal J]

/-- The determinant law `det(P(x) y) = det(x)² det(y)` in a Euclidean Jordan algebra, with
`det` read off Jordan frames as the product of the eigenvalues (§1.1). -/
theorem det_quadratic_frame {p q r : Fin (rank J) → J} {a b c : Fin (rank J) → ℝ}
    (hp : IsJordanFrame p) (hq : IsJordanFrame q) (hr : IsJordanFrame r) {x y : J}
    (hx : x = ∑ i, a i • p i) (hy : y = ∑ i, b i • q i)
    (hxy : quadratic J x y = ∑ i, c i • r i) :
    ∏ i, c i = (∏ i, a i) ^ 2 * ∏ i, b i := by
  sorry

/-- In a simple Euclidean Jordan algebra, `Det P(x) = det(x)^(2 n / r)` (§1.1). -/
theorem det_linearMap_quadratic (hs : IsSimpleJordan J) {p : Fin (rank J) → J}
    {a : Fin (rank J) → ℝ} (hp : IsJordanFrame p) :
    LinearMap.det (quadratic J (∑ i, a i • p i)) ^ rank J =
      (∏ i, a i) ^ (2 * Module.finrank ℝ J) := by
  sorry

end Jordan

/-- Sanity check: the spectra of `X^(1/2) Y X^(1/2)` and `Y^(1/2) X Y^(1/2)` agree for positive
semidefinite `X`, `Y` (§1.2). -/
theorem charpoly_sqrtConj_swap {X Y : Matrix (Fin m) (Fin m) 𝕜} (hX : X.PosSemidef)
    (hY : Y.PosSemidef) :
    (CFC.sqrt X * Y * CFC.sqrt X).charpoly = (CFC.sqrt Y * X * CFC.sqrt Y).charpoly := by
  rw [Matrix.charpoly_mul_comm (CFC.sqrt X * Y), ← Matrix.mul_assoc,
    CFC.sqrt_mul_sqrt_self X hX.nonneg, Matrix.charpoly_mul_comm (CFC.sqrt Y * X),
    ← Matrix.mul_assoc, CFC.sqrt_mul_sqrt_self Y hY.nonneg, Matrix.charpoly_mul_comm]

/-- Every positive definite matrix has a unique decomposition `T Tᴴ` with `T` lower triangular
with positive diagonal (§1.3). -/
theorem existsUnique_lowerGram {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    ∃! A, A ∈ lowerChart 𝕜 m ∧ lowerGram A = X := by
  sorry

/-- `Δ_s(T Tᴴ) = ∏ᵢ tᵢᵢ^(2 sᵢ)` (§1.3). -/
theorem vectorPower_lowerGram {A : Herm 𝕜 m} (hA : A ∈ lowerChart 𝕜 m) (s : Fin m → ℂ) :
    vectorPower s (lowerGram A) =
      ∏ i, Complex.exp (2 * s i *
        (Real.log (RCLike.re ((A : Matrix (Fin m) (Fin m) 𝕜) i i)) : ℂ)) := by
  sorry

/-- `Δ_s(T Y Tᴴ) = Δ_s(T Tᴴ) Δ_s(Y)` for lower triangular `T` with positive diagonal (§1.3). -/
theorem vectorPower_selfAdjointConjugate_lowerPart {A Y : Herm 𝕜 m} (hA : A ∈ lowerChart 𝕜 m)
    (hY : Y ∈ posCone 𝕜 m) (s : Fin m → ℂ) :
    vectorPower s (Matrix.selfAdjointConjugate ℝ (lowerPart A) Y) =
      vectorPower s (lowerGram A) * vectorPower s Y := by
  sorry

/-! ## Layer 2: measures and Jacobians -/

section Measure

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- Over `ℝ`, coordinate measure is Tau Ceti's `symmetricLebesgue` (§2.1). -/
theorem coordVolume_real : coordVolume ℝ m = TauCeti.symmetricLebesgue m := by
  have h : (2 : ℝ) ^ (-(coneDim ℝ m - m) / 2) * 2 ^ ((m : ℝ) * (m - 1) / 4) = 1 := by
    rw [← Real.rpow_add (by norm_num)]
    have : -(coneDim ℝ m - m) / 2 + (m : ℝ) * (m - 1) / 4 = 0 := by
      simp only [coneDim, theta, Module.finrank_self, Nat.cast_one]; ring
    rw [this, Real.rpow_zero]
  rw [coordVolume, TauCeti.volume_symmetricMatrix_eq_smul_symmetricLebesgue, smul_smul,
    ← ENNReal.ofReal_mul (by positivity), h, ENNReal.ofReal_one, one_smul]

/-- Over `ℂ`, coordinate measure is Tau Ceti's `hermitianLebesgue` (§2.1). -/
theorem coordVolume_complex : coordVolume ℂ m = TauCeti.hermitianLebesgue m := by
  have h : (2 : ℝ) ^ (-(coneDim ℂ m - m) / 2) * 2 ^ ((m : ℝ) * (m - 1) / 2) = 1 := by
    rw [← Real.rpow_add (by norm_num)]
    have : -(coneDim ℂ m - m) / 2 + (m : ℝ) * (m - 1) / 2 = 0 := by
      simp only [coneDim, theta, Complex.finrank_real_complex, Nat.cast_ofNat]; ring
    rw [this, Real.rpow_zero]
  rw [coordVolume, TauCeti.volume_hermitianMatrix_eq_smul_hermitianLebesgue, smul_smul,
    ← ENNReal.ofReal_mul (by positivity), h, ENNReal.ofReal_one, one_smul]

/-- Congruence `X ↦ C X Cᴴ` has Jacobian `|det C|^(2h)` (§2.2). -/
theorem lintegral_comp_selfAdjointConjugate_coordVolume {C : Matrix (Fin m) (Fin m) 𝕜}
    (hC : C.det ≠ 0) (f : Herm 𝕜 m → ℝ≥0∞) :
    ∫⁻ X, f (Matrix.selfAdjointConjugate ℝ C X) ∂coordVolume 𝕜 m =
      ENNReal.ofReal (‖C.det‖ ^ (-(2 * dimDivRank 𝕜 m))) * ∫⁻ X, f X ∂coordVolume 𝕜 m := by
  sorry

/-- Inversion of the cone has Jacobian `Δ(X)^(−2h)` (§2.2). -/
theorem lintegral_posCone_comp_hermInv (f : Herm 𝕜 m → ℝ≥0∞) :
    ∫⁻ X in posCone 𝕜 m, f (hermInv X) ∂coordVolume 𝕜 m =
      ∫⁻ X in posCone 𝕜 m, ENNReal.ofReal (hdet X ^ (-(2 * dimDivRank 𝕜 m))) * f X
        ∂coordVolume 𝕜 m := by
  sorry

/-- `d_*X` is invariant under congruence by an invertible matrix and under inversion (§2.2). -/
theorem map_invMeasure {C : Matrix (Fin m) (Fin m) 𝕜} (hC : C.det ≠ 0) :
    (invMeasure 𝕜 m).map (Matrix.selfAdjointConjugate ℝ C) = invMeasure 𝕜 m ∧
      (invMeasure 𝕜 m).map hermInv = invMeasure 𝕜 m := by
  sorry

/-- Triangular coordinates: `dX = 2^m ∏ᵢ tᵢᵢ^(1 + d(m − i)) dT` (§2.3). -/
theorem lintegral_posCone_eq_lowerChart (f : Herm 𝕜 m → ℝ≥0∞) :
    ∫⁻ X in posCone 𝕜 m, f X ∂coordVolume 𝕜 m =
      ∫⁻ A in lowerChart 𝕜 m, ENNReal.ofReal (lowerJacobian A) * f (lowerGram A)
        ∂coordVolume 𝕜 m := by
  sorry

/-- Spectral coordinates for `coordVolume` with the constant `spectralConstant` (§2.4). -/
theorem lintegral_coordVolume_spectral (f : Herm 𝕜 m → ℝ≥0∞) (hf : Measurable f) :
    ∫⁻ X, f X ∂coordVolume 𝕜 m =
      ENNReal.ofReal (spectralConstant 𝕜 m) * ∫⁻ x in chamber m,
        ENNReal.ofReal (∏ i : Fin m, ∏ j ∈ Finset.Ioi i, |x i - x j| ^ Module.finrank ℝ 𝕜) *
          ∫⁻ U, f (Matrix.UnitaryGroup.selfAdjointConj U (TauCeti.selfAdjointDiagonal x))
            ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin m) 𝕜) := by
  sorry

/-- Logarithmic coordinates: the radial part of `d_*X` at `x = e^u` is
`∏_(i<j) |2 sinh((uᵢ − uⱼ)/2)|^d du` (§2.5). -/
theorem lintegral_invMeasure_logSpectral (f : Herm 𝕜 m → ℝ≥0∞) (hf : Measurable f) :
    ∫⁻ X, f X ∂invMeasure 𝕜 m =
      ENNReal.ofReal (spectralConstant 𝕜 m) * ∫⁻ u in chamber m,
        ENNReal.ofReal (∏ i : Fin m, ∏ j ∈ Finset.Ioi i,
          |2 * Real.sinh ((u i - u j) / 2)| ^ Module.finrank ℝ 𝕜) *
          ∫⁻ U, f (Matrix.UnitaryGroup.selfAdjointConj U
            (TauCeti.selfAdjointDiagonal fun i => Real.exp (u i)))
            ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin m) 𝕜) := by
  sorry

/-! ## Layer 3: gamma, beta and Dirichlet integrals and polar coordinates -/

/-- Absolute convergence of the gamma integral exactly for `Re sⱼ > θ (j − 1)` (§3.1). -/
theorem integrable_vectorPower_iff (s : Fin m → ℂ) :
    Integrable (fun X => (etr X : ℂ) * vectorPower s X) (invMeasure 𝕜 m) ↔
      ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (s j).re := by
  sorry

/-- The gamma integral of the cone (§3.1). -/
theorem integral_vectorPower {s : Fin m → ℂ} (hs : ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (s j).re) :
    ∫ X, (etr X : ℂ) * vectorPower s X ∂invMeasure 𝕜 m = coneGammaVec 𝕜 m s := by
  sorry

/-- Over `ℝ` the scalar cone gamma function is Tau Ceti's `multivariateGamma` (§3.1). -/
theorem coneGamma_real (a : ℝ) :
    coneGamma ℝ m (a : ℂ) = (TauCeti.multivariateGamma m a : ℂ) := by
  have h1 : (coneDim ℝ m - m) / 2 = (m : ℝ) * (m - 1) / 4 := by
    simp only [coneDim, theta, Module.finrank_self, Nat.cast_one]; ring
  have h2 : ∀ j : Fin m, theta ℝ * (j : ℕ) = (j.val : ℝ) / 2 := fun j => by
    simp only [theta, Module.finrank_self, Nat.cast_one]; ring
  simp only [coneGamma, coneGammaVec, TauCeti.multivariateGamma, h1, h2, Complex.ofReal_mul,
    Complex.ofReal_prod]
  congr 1
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [← Complex.ofReal_sub, Complex.Gamma_ofReal]

omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] in
/-- Sanity check: `Γ_m(a + 1) = Γ_m(a) ∏ⱼ (a − θ (j − 1))` away from the points
`a = θ (j − 1)` (§3.1). -/
theorem coneGamma_add_one {a : ℂ} (ha : ∀ j : Fin m, a ≠ ((theta 𝕜 * (j : ℕ) : ℝ) : ℂ)) :
    coneGamma 𝕜 m (a + 1) = coneGamma 𝕜 m a * ∏ j : Fin m, (a - (theta 𝕜 * (j : ℕ) : ℝ)) := by
  simp only [coneGamma, coneGammaVec, mul_assoc, ← Finset.prod_mul_distrib]
  congr 1
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [add_sub_right_comm, Complex.Gamma_add_one _ (sub_ne_zero.mpr (ha j)), mul_comm]

/-- The vector beta integral on `0 < U < I` (§3.2). -/
theorem integral_vectorBeta {p q : Fin m → ℂ} (hp : ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (p j).re)
    (hq : ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (q j).re) :
    IntegrableOn (fun U => vectorPower p U * vectorPower q (idH 𝕜 m - U) *
        (((hdet U * hdet (idH 𝕜 m - U)) ^ (-dimDivRank 𝕜 m) : ℝ) : ℂ)) (coneInterval (idH 𝕜 m))
        (coordVolume 𝕜 m) ∧
      ∫ U in coneInterval (idH 𝕜 m), vectorPower p U * vectorPower q (idH 𝕜 m - U) *
          (((hdet U * hdet (idH 𝕜 m - U)) ^ (-dimDivRank 𝕜 m) : ℝ) : ℂ) ∂coordVolume 𝕜 m =
        coneGammaVec 𝕜 m p * coneGammaVec 𝕜 m q / coneGammaVec 𝕜 m (p + q) := by
  sorry

/-- The vector beta integral on `0 < Y < X` (§3.2). -/
theorem integral_vectorBeta_scaled {p q : Fin m → ℂ}
    (hp : ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (p j).re)
    (hq : ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (q j).re) {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    ∫ Y in coneInterval X, vectorPower p Y * vectorPower q (X - Y) *
        (((hdet Y * hdet (X - Y)) ^ (-dimDivRank 𝕜 m) : ℝ) : ℂ) ∂coordVolume 𝕜 m =
      coneGammaVec 𝕜 m p * coneGammaVec 𝕜 m q / coneGammaVec 𝕜 m (p + q) *
        vectorPower (p + q) X * ((hdet X ^ (-dimDivRank 𝕜 m) : ℝ) : ℂ) := by
  sorry

/-- The substitution `T = U (I − U)⁻¹ = (I − U)⁻¹ − I` maps `0 < U < I` onto the cone with
Jacobian `Δ(I − U)^(−2h)` (§3.3). -/
theorem lintegral_coneInterval_betaSubst (f : Herm 𝕜 m → ℝ≥0∞) :
    ∫⁻ U in coneInterval (idH 𝕜 m),
        ENNReal.ofReal (hdet (idH 𝕜 m - U) ^ (-(2 * dimDivRank 𝕜 m))) *
          f (hermInv (idH 𝕜 m - U) - idH 𝕜 m) ∂coordVolume 𝕜 m =
      ∫⁻ T in posCone 𝕜 m, f T ∂coordVolume 𝕜 m := by
  sorry

/-- The beta integral of the second kind (§3.3). -/
theorem integral_betaPrime {a b : ℂ} (ha : theta 𝕜 * (m - 1) < a.re)
    (hb : theta 𝕜 * (m - 1) < b.re) :
    ∫ T in posCone 𝕜 m, detPow T (a - dimDivRank 𝕜 m) * detPow (idH 𝕜 m + T) (-(a + b))
        ∂coordVolume 𝕜 m =
      coneGamma 𝕜 m a * coneGamma 𝕜 m b / coneGamma 𝕜 m (a + b) := by
  sorry

/-- The matrix simplex `U₁, …, U_k > 0`, `I − Σ Uᵢ > 0`. -/
def coneSimplex (𝕜 : Type*) [RCLike 𝕜] (m k : ℕ) : Set (Fin k → Herm 𝕜 m) :=
  {U | (∀ i, U i ∈ posCone 𝕜 m) ∧ idH 𝕜 m - ∑ i, U i ∈ posCone 𝕜 m}

/-- The Dirichlet integral (§3.4). -/
theorem integral_dirichlet {k : ℕ} {a : Fin (k + 1) → ℂ}
    (ha : ∀ i, theta 𝕜 * (m - 1) < (a i).re) :
    ∫ U in coneSimplex 𝕜 m k,
        (∏ i : Fin k, detPow (U i) (a i.castSucc - dimDivRank 𝕜 m)) *
          detPow (idH 𝕜 m - ∑ i, U i) (a (Fin.last k) - dimDivRank 𝕜 m)
        ∂(Measure.pi fun _ : Fin k => coordVolume 𝕜 m) =
      (∏ i, coneGamma 𝕜 m (a i)) / coneGamma 𝕜 m (∑ i, a i) := by
  sorry

/-- The first `m` columns of the `l × l` identity. -/
def frameEmbedding (𝕜 : Type*) [RCLike 𝕜] (l m : ℕ) : Matrix (Fin l) (Fin m) 𝕜 :=
  Matrix.of fun i j => if (i : ℕ) = j then 1 else 0

/-- Polar coordinates on `l × m` matrices, `l ≥ m`:
`dA = π^(d l m / 2) / Γ_m(l θ) · Δ(X)^(l θ − h) dX dQ` (§3.5). -/
theorem lintegral_rect_polar {l : ℕ} (hl : m ≤ l) (g : (Fin l → Fin m → 𝕜) → ℝ≥0∞)
    (hg : Measurable g) :
    ∫⁻ A, g A =
      ENNReal.ofReal (Real.pi ^ (theta 𝕜 * l * m) / (coneGamma 𝕜 m ((theta 𝕜 * l : ℝ) : ℂ)).re) *
        ∫⁻ X in posCone 𝕜 m, ENNReal.ofReal (hdet X ^ (theta 𝕜 * l - dimDivRank 𝕜 m)) *
          ∫⁻ U, g ((U : Matrix (Fin l) (Fin l) 𝕜) * frameEmbedding 𝕜 l m *
            CFC.sqrt (X : Matrix (Fin m) (Fin m) 𝕜))
            ∂TauCeti.haarProb (Matrix.unitaryGroup (Fin l) 𝕜) ∂coordVolume 𝕜 m := by
  sorry

/-! ## Layer 4: Laplace transforms -/

omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] in
/-- `Δ(Z)` is the exponential of the holomorphic logarithm on the tube (§4.1). -/
theorem exp_tubeLogDet {S T : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m) :
    Complex.exp (tubeLogDet (tubePoint S T)) = (tubePoint S T).det := by
  sorry

omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] in
/-- The logarithm of `Δ` is holomorphic on the tube (§4.1). -/
theorem analyticOnNhd_tubeLogDet {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ (Herm 𝕜 m)) :
    AnalyticOnNhd ℂ (fun w => tubeLogDet (complexify b w)) (tubeCoords b) := by
  sorry

/-- The Laplace transform is holomorphic on the tube (§4.1). -/
theorem analyticOnNhd_laplace {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ (Herm 𝕜 m))
    {f : Herm 𝕜 m → ℂ} (hf : ∀ S ∈ posCone 𝕜 m, Damped f S) :
    AnalyticOnNhd ℂ (fun w => laplace f (complexify b w)) (tubeCoords b) := by
  sorry

/-- The Laplace transform on the real cone determines the function (§4.1). -/
theorem ae_eq_of_laplace_eq {f g : Herm 𝕜 m → ℂ} (hf : ∀ S ∈ posCone 𝕜 m, Damped f S)
    (hg : ∀ S ∈ posCone 𝕜 m, Damped g S)
    (h : ∀ S ∈ posCone 𝕜 m, laplace f (tubePoint S 0) = laplace g (tubePoint S 0)) :
    f =ᵐ[(coordVolume 𝕜 m).restrict (posCone 𝕜 m)] g := by
  sorry

/-- Laplace inversion with the constant `2^(n − m) / (2π)^n` (§4.2). -/
theorem laplace_inversion {f : Herm 𝕜 m → ℂ} {S X : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m)
    (hsupp : ∀ Y ∉ posCone 𝕜 m, f Y = 0) (hf : Damped f S)
    (hslice : Integrable (fun T => laplace f (tubePoint S T)) (coordVolume 𝕜 m))
    (hX : X ∈ posCone 𝕜 m) (hcont : ContinuousAt f X) :
    f X = ((2 ^ (coneDim 𝕜 m - m) / (2 * Real.pi) ^ coneDim 𝕜 m : ℝ) : ℂ) *
      ∫ T, Complex.exp (tubePoint S T * toComplex (X : Matrix (Fin m) (Fin m) 𝕜)).trace *
        laplace f (tubePoint S T) ∂coordVolume 𝕜 m := by
  sorry

/-- The Laplace transform of a generalized power at a real point:
`∫ etr(−S X) Δ_s(X) d_*X = Γ_m(s) Δ_s(S⁻¹)` (§4.3). -/
theorem integral_exp_pairing_vectorPower {S : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m)
    {s : Fin m → ℂ} (hs : ∀ j : Fin m, theta 𝕜 * (j : ℕ) < (s j).re) :
    ∫ X, (Real.exp (-pairing S X) : ℂ) * vectorPower s X ∂invMeasure 𝕜 m =
      coneGammaVec 𝕜 m s * vectorPower s (hermInv S) := by
  sorry

/-- The Laplace transform of `Δ^(a − h)` on the tube is `Γ_m(a) Δ(Z)^(−a)` (§4.3). -/
theorem laplace_detPow {S T : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m) {a : ℂ}
    (ha : theta 𝕜 * (m - 1) < a.re) :
    laplace (fun X : Herm 𝕜 m => detPow X (a - dimDivRank 𝕜 m)) (tubePoint S T) =
      coneGamma 𝕜 m a * Complex.exp (-a * tubeLogDet (tubePoint S T)) := by
  sorry

/-- The convolution theorem on the cone (§4.4). -/
theorem laplace_coneConv {f g : Herm 𝕜 m → ℂ} {S : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m)
    (hf : Damped f S) (hg : Damped g S) (T : Herm 𝕜 m) :
    (∀ᵐ X ∂(coordVolume 𝕜 m).restrict (posCone 𝕜 m),
        IntegrableOn (fun Y => f (X - Y) * g Y) (coneInterval X) (coordVolume 𝕜 m)) ∧
      Damped (coneConv f g) S ∧
        laplace (coneConv f g) (tubePoint S T) =
          laplace f (tubePoint S T) * laplace g (tubePoint S T) := by
  sorry

end Measure

end TauCetiRoadmap.GammaBetaAndLaplaceIntegralsOnMatrixCones

/-! ## Supplier declarations named in the README

Mathlib, then Tau Ceti at the pinned commit. -/

#check @Matrix.charpoly_mul_comm
#check @CFC.sqrt_mul_sqrt_self
#check @CFC.sqrt
#check @MvPolynomial.eval
#check @MvPolynomial.funext_set
#check @Matrix.det_mul
#check @MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar
#check @MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul
#check @Complex.Gamma_eq_integral
#check @Complex.Gamma_add_one
#check @Complex.Gamma_ofReal
#check @integral_gaussian
#check @Real.sinh
#check @Matrix.charpoly
#check @Polynomial.roots
#check @Complex.log
#check @AnalyticOnNhd
#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le
#check @MeasureTheory.Integrable.fourierInv_fourier_eq
#check @AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq
#check @Convex.isPreconnected
#check @MeasureTheory.charFun
#check @MeasureTheory.Measure.ext_of_charFun
#check @MeasureTheory.Measure.withDensity
#check @MeasureTheory.lintegral_prod
#check @MeasureTheory.integral_prod
#check @MeasureTheory.lintegral_add_right_eq_self
#check @MeasureTheory.integral_add_right_eq_self

#check @TauCeti.symmetricLebesgue
#check @TauCeti.hermitianLebesgue
#check @TauCeti.volume_symmetricMatrix_eq_smul_symmetricLebesgue
#check @TauCeti.volume_hermitianMatrix_eq_smul_hermitianLebesgue
#check @Matrix.selfAdjointConjugate
#check @Matrix.det_selfAdjointConjugate
#check @Matrix.det_selfAdjointConjugate_complex
#check @Matrix.UnitaryGroup.selfAdjointConj
#check @TauCeti.selfAdjointDiagonal
#check @TauCeti.haarProb
#check @TauCeti.multivariateGamma
