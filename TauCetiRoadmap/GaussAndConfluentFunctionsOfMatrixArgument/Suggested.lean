import Mathlib
import TauCeti.LinearAlgebra.Matrix.Hermitian.Congruence
import TauCeti.MeasureTheory.Measure.SelfAdjointMatrix.Basic
import TauCeti.RepresentationTheory.Compact.Haar
import TauCeti.Topology.Algebra.UnitaryGroup

/-!
# Gauss and confluent functions of matrix argument: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the corollaries and comparisons the README states in prose are targets of the same standing. They
are, with the reason each is prose:
- the continuation of `gaussEuler` to the tube (1.1): its statement needs the complexified tube
  and the holomorphic logarithm of GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1, whose
  definitions are not copied here;
- the uniqueness of the continuation (1.1): the identity theorem applied to the analyticity
  conjunct of `analyticOnNhd_gaussEuler`;
- the bound of the Euler integral on `0 < X < I` (2.2): the domination in the route of
  `tendsto_gaussEuler_one`;
- the limit at large negative argument (2.2): `gaussEuler_pfaff` composed with
  `tendsto_gaussEuler_one`;
- the uniform convergence of the series in the parameters (3.1): a lemma of the routes of 3.1,
  3.2 and 4.2, quantified over compact sets of multisets of parameters;
- Tricomi's function at `m = 1` (5.1): a comparison with the scalar function of
  SpecialFunctionsConfluent §2.1 at a single rank;
- the two values `Ψ(a; a + h; X) = Δ(X)^(−a)` and `Ψ(a; c; 0)` (5.1): one-step instances of the
  Laplace transform and the beta integral of the second kind of
  GammaBetaAndLaplaceIntegralsOnMatrixCones §§4.3 and 3.3;
- the agreement of `butlerWood` with Butler and Wood's printed formula (7.2): an algebraic
  identity between two closed forms.

The field is a variable `𝕜` with `[RCLike 𝕜]`, so every statement covers real symmetric
(`𝕜 = ℝ`, `θ = 1/2`) and complex Hermitian (`𝕜 = ℂ`, `θ = 1`) matrices at once; the
Butler–Wood approximation of Layer 7 is a function of a real vector and carries no field.

The first section copies, verbatim, definitions of GammaBetaAndLaplaceIntegralsOnMatrixCones; the
second copies definitions of ZonalPolynomialsOfMatrixArgument; the third copies definitions of
HypergeometricFunctionsOfMatrixArgument (admissibility, the coefficients, the spectral bound and
the series). The siblings own them, in their Conventions.

Every theorem that evaluates `pfq` carries hypotheses under which the series converges
absolutely, and every Bochner integral is either evaluated with an integrability conjunct or
under hypotheses for which a sibling or an earlier headline proves integrability, so that no
statement rests on a junk value.

Every theorem is a target with a `sorry` proof. The library lemmas that the README names for the
proof routes are pinned by `#check` after the theorems of the layer whose routes use them.
-/

noncomputable section

open MeasureTheory Matrix Complex Filter
open scoped ENNReal ComplexOrder MatrixOrder TauCeti.SelfAdjointMatrix Topology

namespace TauCetiRoadmap.GaussAndConfluentFunctionsOfMatrixArgument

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

/-- The partial sum of `pfq` over the partitions of size at most `N`. Owned by
HypergeometricFunctionsOfMatrixArgument (Conventions); copied verbatim. -/
def partialPFQ (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (N : ℕ)
    (A B : Multiset ℂ) (X : Herm 𝕜 m) : ℂ :=
  ∑ κ ∈ shapesUpTo m N, pfqTerm 𝕜 A B κ X

end Haar

/-! ## Owned definitions -/

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The Euler integral of `₂F₁`:
`Γ_m(c)/(Γ_m(b) Γ_m(c − b)) ∫_(0<U<I) Δ(U)^(b−h) Δ(I − U)^(c−b−h) Δ(I − U^(1/2) X U^(1/2))^(−a) dU`,
read for `X < I` and `Re b, Re(c − b) > θ(m − 1)`. -/
def gaussEuler (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (a b c : ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  coneGamma 𝕜 m c / (coneGamma 𝕜 m b * coneGamma 𝕜 m (c - b)) *
    ∫ U in coneInterval (idH 𝕜 m), detPow U (b - dimDivRank 𝕜 m) *
      detPow (idH 𝕜 m - U) (c - b - dimDivRank 𝕜 m) * detPow (idH 𝕜 m - sqrtConj U X) (-a)
      ∂coordVolume 𝕜 m

/-- The series `pFq(A; B; ·)` at the diagonal matrix with real entries `x`, as a function of the
eigenvalue vector. -/
def eigFun (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (A B : Multiset ℂ)
    (x : Fin m → ℝ) : ℂ :=
  pfq 𝕜 A B (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) x)

/-- The second-kind function
`Ψ(a; c; X) = Γ_m(a)⁻¹ ∫_(T>0) etr(−X T) Δ(T)^(a−h) Δ(I + T)^(c−a−h) dT`, read for `X > 0` and
`Re a > θ(m − 1)`. -/
def psi (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (a c : ℂ)
    (X : Herm 𝕜 m) : ℂ :=
  (coneGamma 𝕜 m a)⁻¹ *
    ∫ T in posCone 𝕜 m, (Real.exp (-pairing X T) : ℂ) * detPow T (a - dimDivRank 𝕜 m) *
      detPow (idH 𝕜 m + T) (c - a - dimDivRank 𝕜 m) ∂coordVolume 𝕜 m

end Haar

/-- The partial derivative `∂ᵢ f(x)` of a complex function of a real vector. -/
def coordDeriv (f : (Fin m → ℝ) → ℂ) (i : Fin m) (x : Fin m → ℝ) : ℂ :=
  deriv (fun t : ℝ => f (Function.update x i t)) (x i)

#check @Pi.single

/-- The `i`-th Gauss operator, `L = 0` being the `i`-th equation of the system of `₂F₁`:
`xᵢ(1 − xᵢ) fᵢᵢ + [c − r − (a + b + 1 − r) xᵢ] fᵢ`
`+ θ Σ_(j≠i) (xᵢ(1 − xᵢ) fᵢ − xⱼ(1 − xⱼ) fⱼ)/(xᵢ − xⱼ) − a b f`, with `r = θ(m − 1)`. -/
def gaussOp (θ : ℝ) (a b c : ℂ) (f : (Fin m → ℝ) → ℂ) (x : Fin m → ℝ) (i : Fin m) : ℂ :=
  ((x i * (1 - x i) : ℝ) : ℂ) * coordDeriv (coordDeriv f i) i x +
    (c - ((θ * ((m : ℝ) - 1) : ℝ) : ℂ) -
      (a + b + 1 - ((θ * ((m : ℝ) - 1) : ℝ) : ℂ)) * (x i : ℂ)) * coordDeriv f i x +
    (θ : ℂ) * ∑ j ∈ Finset.univ.erase i,
      (((x i * (1 - x i) : ℝ) : ℂ) * coordDeriv f i x -
        ((x j * (1 - x j) : ℝ) : ℂ) * coordDeriv f j x) / ((x i - x j : ℝ) : ℂ) -
    a * b * f x

/-- The `i`-th confluent operator, `L = 0` being the `i`-th equation of the system of `₁F₁`:
`xᵢ fᵢᵢ + (c − r − xᵢ) fᵢ + θ Σ_(j≠i) (xᵢ fᵢ − xⱼ fⱼ)/(xᵢ − xⱼ) − a f`, with `r = θ(m − 1)`. -/
def kummerOp (θ : ℝ) (a c : ℂ) (f : (Fin m → ℝ) → ℂ) (x : Fin m → ℝ) (i : Fin m) : ℂ :=
  (x i : ℂ) * coordDeriv (coordDeriv f i) i x +
    (c - ((θ * ((m : ℝ) - 1) : ℝ) : ℂ) - (x i : ℂ)) * coordDeriv f i x +
    (θ : ℂ) * ∑ j ∈ Finset.univ.erase i,
      ((x i : ℂ) * coordDeriv f i x - (x j : ℂ) * coordDeriv f j x) / ((x i - x j : ℝ) : ℂ) -
    a * f x

/-- The root `u = 2a / ((c − x) + √((c − x)² + 4 a x))` of `x u² + (c − x) u − a = 0`; for
`0 < a < c` the radicand and the denominator are positive. -/
def saddleRoot (a c x : ℝ) : ℝ :=
  2 * a / ((c - x) + Real.sqrt ((c - x) ^ 2 + 4 * a * x))

/-- The uncalibrated Laplace approximation
`L(x) = ∏ᵢ e^(xᵢ uᵢ) uᵢ^a (1 − uᵢ)^(c−a) / √(∏_(i≤j) [a(1 − uᵢ)(1 − uⱼ) + (c − a) uᵢ uⱼ])`
with `uᵢ = saddleRoot a c xᵢ`. -/
def laplaceApprox (a c : ℝ) (x : Fin m → ℝ) : ℝ :=
  (∏ i, Real.exp (x i * saddleRoot a c (x i)) * saddleRoot a c (x i) ^ a *
      (1 - saddleRoot a c (x i)) ^ (c - a)) /
    Real.sqrt (∏ i, ∏ j ∈ Finset.Ici i,
      (a * (1 - saddleRoot a c (x i)) * (1 - saddleRoot a c (x j)) +
        (c - a) * saddleRoot a c (x i) * saddleRoot a c (x j)))

/-- The calibrated Butler–Wood approximation `L(x) / L(0)` to `₁F₁(a; c; diag(x))` for real
symmetric matrices. -/
def butlerWood (a c : ℝ) (x : Fin m → ℝ) : ℝ :=
  laplaceApprox a c x / laplaceApprox a c (0 : Fin m → ℝ)

section Haar

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-! ## Layer 1: the Euler integral of `₂F₁` -/

/-- The Euler integral converges for `X < I`, is real-analytic there, and equals the series on
the spectral ball (1.1). The last conjunct is the instance of the beta recurrence of
HypergeometricFunctionsOfMatrixArgument, restated as the link between `gaussEuler` and `pfq`. -/
theorem analyticOnNhd_gaussEuler (a : ℂ) {b c : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hcb : theta 𝕜 * ((m : ℝ) - 1) < (c - b).re) :
    (∀ X : Herm 𝕜 m, idH 𝕜 m - X ∈ posCone 𝕜 m →
      IntegrableOn (fun U => detPow U (b - dimDivRank 𝕜 m) *
          detPow (idH 𝕜 m - U) (c - b - dimDivRank 𝕜 m) *
          detPow (idH 𝕜 m - sqrtConj U X) (-a))
        (coneInterval (idH 𝕜 m)) (coordVolume 𝕜 m)) ∧
      AnalyticOnNhd ℝ (gaussEuler 𝕜 a b c) {X | idH 𝕜 m - X ∈ posCone 𝕜 m} ∧
      ∀ X : Herm 𝕜 m, (∃ ρ < 1, SpecBound X ρ) → gaussEuler 𝕜 a b c X = pfq 𝕜 {a, b} {c} X := by
  sorry

/-- Pfaff's transformation of the Euler integral on `X < I` (1.2). -/
theorem gaussEuler_pfaff (a : ℂ) {b c : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hcb : theta 𝕜 * ((m : ℝ) - 1) < (c - b).re) {X : Herm 𝕜 m}
    (hX : idH 𝕜 m - X ∈ posCone 𝕜 m) :
    gaussEuler 𝕜 a b c X =
      detPow (idH 𝕜 m - X) (-a) * gaussEuler 𝕜 a (c - b) c (idH 𝕜 m - hermInv (idH 𝕜 m - X)) := by
  sorry

/-- Euler's transformation of the Euler integral on `X < I` (1.2). -/
theorem gaussEuler_euler (a : ℂ) {b c : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hcb : theta 𝕜 * ((m : ℝ) - 1) < (c - b).re) {X : Herm 𝕜 m}
    (hX : idH 𝕜 m - X ∈ posCone 𝕜 m) :
    gaussEuler 𝕜 a b c X =
      detPow (idH 𝕜 m - X) (c - a - b) * gaussEuler 𝕜 (c - a) (c - b) c X := by
  sorry

#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
#check @Convex.isPreconnected

/-! ## Layer 2: the Gauss sum at the identity -/

/-- The series converges absolutely at `I` when `Re(c − a − b) > θ(m − 1)`, with sum
`Γ_m(c) Γ_m(c − a − b) / (Γ_m(c − a) Γ_m(c − b))` (2.1). -/
theorem hasSum_gauss_one {a b c : ℂ} (hc : Admissible (theta 𝕜) m {c})
    (habc : theta 𝕜 * ((m : ℝ) - 1) < (c - a - b).re) :
    Summable (fun κ : {κ : Fin m → ℕ // Antitone κ} => ‖pfqTerm 𝕜 {a, b} {c} κ.1 (idH 𝕜 m)‖) ∧
      HasSum (fun κ : {κ : Fin m → ℕ // Antitone κ} => pfqTerm 𝕜 {a, b} {c} κ.1 (idH 𝕜 m))
        (coneGamma 𝕜 m c * coneGamma 𝕜 m (c - a - b) /
          (coneGamma 𝕜 m (c - a) * coneGamma 𝕜 m (c - b))) := by
  sorry

/-- For `m ≥ 1` and real `a, b, c − b > θ(m − 1)` the excess condition is necessary: if
`c − a − b ≤ θ(m − 1)` the series at `I` diverges (2.1). At `m = 0` the series has one term. -/
theorem not_summable_gauss_one (hm : 0 < m) {a b c : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a)
    (hb : theta 𝕜 * ((m : ℝ) - 1) < b) (hcb : theta 𝕜 * ((m : ℝ) - 1) < c - b)
    (habc : c - a - b ≤ theta 𝕜 * ((m : ℝ) - 1)) :
    ¬ Summable fun κ : {κ : Fin m → ℕ // Antitone κ} =>
      pfqTerm 𝕜 {(a : ℂ), (b : ℂ)} {(c : ℂ)} κ.1 (idH 𝕜 m) := by
  sorry

/-- The Euler integral tends to the Gauss sum as `X → I` within `X < I` (2.2). -/
theorem tendsto_gaussEuler_one {a b c : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hcb : theta 𝕜 * ((m : ℝ) - 1) < (c - b).re)
    (habc : theta 𝕜 * ((m : ℝ) - 1) < (c - a - b).re) :
    Tendsto (gaussEuler 𝕜 a b c) (𝓝[{X | idH 𝕜 m - X ∈ posCone 𝕜 m}] (idH 𝕜 m))
      (𝓝 (coneGamma 𝕜 m c * coneGamma 𝕜 m (c - a - b) /
        (coneGamma 𝕜 m (c - a) * coneGamma 𝕜 m (c - b)))) := by
  sorry

#check @Complex.GammaSeq_tendsto_Gamma
#check @Complex.Gamma_add_nat_div_Gamma_eq
#check @Complex.Gamma_neg_nat_eq_zero
#check @MeasureTheory.integral_tsum_of_summable_integral_norm
#check @differentiableOn_tsum_of_summable_norm
#check @AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq
#check @MeasureTheory.tendsto_integral_filter_of_dominated_convergence

/-! ## Layer 3: transformations of the series -/

/-- Pfaff's transformation of the series, for all `a`, `b` and admissible `c`, on
`SpecBound X ρ` with `ρ < 1/2` (3.1). -/
theorem pfq_pfaff (a b : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c}) {X : Herm 𝕜 m}
    (hX : ∃ ρ < (1 / 2 : ℝ), SpecBound X ρ) :
    pfq 𝕜 {a, b} {c} X =
      detPow (idH 𝕜 m - X) (-a) * pfq 𝕜 {a, c - b} {c} (idH 𝕜 m - hermInv (idH 𝕜 m - X)) := by
  sorry

/-- Euler's transformation of the series, for all `a`, `b` and admissible `c`, on the spectral
ball (3.1). -/
theorem pfq_euler (a b : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c}) {X : Herm 𝕜 m}
    (hX : ∃ ρ < 1, SpecBound X ρ) :
    pfq 𝕜 {a, b} {c} X = detPow (idH 𝕜 m - X) (c - a - b) * pfq 𝕜 {c - a, c - b} {c} X := by
  sorry

/-- Kummer's transformation `₁F₁(a; c; X) = etr(X) ₁F₁(c − a; c; −X)`, for all `a`, admissible
`c` and every self-adjoint `X` (3.2). -/
theorem pfq_kummer (a : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c}) (X : Herm 𝕜 m) :
    pfq 𝕜 {a} {c} X =
      (Real.exp (RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace) : ℂ) * pfq 𝕜 {c - a} {c} (-X) := by
  sorry

#check @Set.Countable.isPathConnected_compl_of_one_lt_rank

/-! ## Layer 4: the radial systems -/

/-- The eigenvalue function is real-analytic: on all of `ℝ^m` when `p ≤ q`, on `|xᵢ| < 1` when
`p = q + 1` (4.1). -/
theorem analyticOnNhd_eigFun {A B : Multiset ℂ} (hB : Admissible (theta 𝕜) m B) :
    (Multiset.card A ≤ Multiset.card B →
        AnalyticOnNhd ℝ (eigFun 𝕜 A B) (Set.univ : Set (Fin m → ℝ))) ∧
      (Multiset.card A = Multiset.card B + 1 →
        AnalyticOnNhd ℝ (eigFun 𝕜 A B) {x : Fin m → ℝ | ∀ i, |x i| < 1}) := by
  sorry

/-- `₂F₁` satisfies the Gauss system at distinct eigenvalues in the spectral ball (4.2). -/
theorem gauss_system (a b : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c}) {x : Fin m → ℝ}
    (hx : ∀ i, |x i| < 1) (hinj : Function.Injective x) (i : Fin m) :
    gaussOp (theta 𝕜) a b c (eigFun 𝕜 {a, b} {c}) x i = 0 := by
  sorry

/-- The Euler integral satisfies the Gauss system at distinct eigenvalues below `1` (4.2). -/
theorem gaussEuler_system (a : ℂ) {b c : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hcb : theta 𝕜 * ((m : ℝ) - 1) < (c - b).re) {x : Fin m → ℝ} (hx : ∀ i, x i < 1)
    (hinj : Function.Injective x) (i : Fin m) :
    gaussOp (theta 𝕜) a b c
      (fun y => gaussEuler 𝕜 a b c (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) y)) x i = 0 := by
  sorry

/-- A symmetric function, analytic on a ball about `0`, with value `1` at `0` and solving the
Gauss system there, is `₂F₁` (4.2). -/
theorem eq_eigFun_of_gauss_system (a b : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c})
    {ε : ℝ} (hε : 0 < ε) (hε₁ : ε ≤ 1) {f : (Fin m → ℝ) → ℂ}
    (hf : AnalyticOnNhd ℝ f (Metric.ball 0 ε))
    (hsymm : ∀ (σ : Equiv.Perm (Fin m)) (x : Fin m → ℝ), f (x ∘ σ) = f x) (h0 : f 0 = 1)
    (hsys : ∀ x ∈ Metric.ball (0 : Fin m → ℝ) ε, Function.Injective x →
      ∀ i, gaussOp (theta 𝕜) a b c f x i = 0) :
    Set.EqOn f (eigFun 𝕜 {a, b} {c}) (Metric.ball 0 ε) := by
  sorry

/-- `₁F₁` satisfies the confluent system at all distinct real eigenvalues (4.3). -/
theorem kummer_system (a : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c}) {x : Fin m → ℝ}
    (hinj : Function.Injective x) (i : Fin m) :
    kummerOp (theta 𝕜) a c (eigFun 𝕜 {a} {c}) x i = 0 := by
  sorry

/-- A symmetric function, analytic on a ball about `0`, with value `1` at `0` and solving the
confluent system there, is `₁F₁` (4.3). -/
theorem eq_eigFun_of_kummer_system (a : ℂ) {c : ℂ} (hc : Admissible (theta 𝕜) m {c})
    {ε : ℝ} (hε : 0 < ε) {f : (Fin m → ℝ) → ℂ} (hf : AnalyticOnNhd ℝ f (Metric.ball 0 ε))
    (hsymm : ∀ (σ : Equiv.Perm (Fin m)) (x : Fin m → ℝ), f (x ∘ σ) = f x) (h0 : f 0 = 1)
    (hsys : ∀ x ∈ Metric.ball (0 : Fin m → ℝ) ε, Function.Injective x →
      ∀ i, kummerOp (theta 𝕜) a c f x i = 0) :
    Set.EqOn f (eigFun 𝕜 {a} {c}) (Metric.ball 0 ε) := by
  sorry

#check @TendstoLocallyUniformlyOn.deriv

/-! ## Layer 5: the function of the second kind -/

/-- The integral defining `Ψ(a; c; X)` converges for `X > 0`, `Re a > θ(m − 1)` and every `c`
(5.1). -/
theorem integrableOn_psi {a : ℂ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a.re) (c : ℂ) {X : Herm 𝕜 m}
    (hX : X ∈ posCone 𝕜 m) :
    IntegrableOn (fun T => (Real.exp (-pairing X T) : ℂ) * detPow T (a - dimDivRank 𝕜 m) *
        detPow (idH 𝕜 m + T) (c - a - dimDivRank 𝕜 m)) (posCone 𝕜 m) (coordVolume 𝕜 m) := by
  sorry

/-- The transformation `Ψ(a; c; X) = Δ(X)^(h−c) Ψ(a + h − c; 2h − c; X)` (5.2). -/
theorem psi_transform {a c : ℂ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a.re)
    (hac : theta 𝕜 * ((m : ℝ) - 1) < (a + dimDivRank 𝕜 m - c).re) {X : Herm 𝕜 m}
    (hX : X ∈ posCone 𝕜 m) :
    psi 𝕜 a c X = detPow X (dimDivRank 𝕜 m - c) *
      psi 𝕜 (a + dimDivRank 𝕜 m - c) (2 * dimDivRank 𝕜 m - c) X := by
  sorry

/-- `₂F₁(a, b; c; I − c X⁻¹) → Δ(X)^b Ψ(b; b − a + h; X)` as `c → ∞` through the reals (5.3). -/
theorem tendsto_gaussEuler_psi (a : ℂ) {b : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    Tendsto (fun c : ℝ => gaussEuler 𝕜 a b c (idH 𝕜 m - c • hermInv X)) atTop
      (𝓝 (detPow X b * psi 𝕜 b (b - a + dimDivRank 𝕜 m) X)) := by
  sorry

/-- `Ψ(a; c; ·)` satisfies the confluent system of `₁F₁(a; c; ·)` at distinct positive
eigenvalues (5.3). -/
theorem psi_system {a : ℂ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a.re) (c : ℂ) {x : Fin m → ℝ}
    (hx : ∀ i, 0 < x i) (hinj : Function.Injective x) (i : Fin m) :
    kummerOp (theta 𝕜) a c (fun y => psi 𝕜 a c (TauCeti.selfAdjointDiagonal (𝕜 := 𝕜) y)) x i =
      0 := by
  sorry

/-! ## Layer 6: bounds and asymptotics -/

/-- For `X ≥ 0` and real `a, c − a > θ(m − 1)` the tail of `₁F₁` after degree `N` is real and
lies between `0` and `e^(tr X) (tr X)^(N+1) / (N + 1)!` (6.1). -/
theorem kummer_tail {a c : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a)
    (hca : theta 𝕜 * ((m : ℝ) - 1) < c - a) {X : Herm 𝕜 m}
    (hX : (X : Matrix (Fin m) (Fin m) 𝕜).PosSemidef) (N : ℕ) :
    (pfq 𝕜 {(a : ℂ)} {(c : ℂ)} X - partialPFQ 𝕜 N {(a : ℂ)} {(c : ℂ)} X).im = 0 ∧
      0 ≤ (pfq 𝕜 {(a : ℂ)} {(c : ℂ)} X - partialPFQ 𝕜 N {(a : ℂ)} {(c : ℂ)} X).re ∧
      (pfq 𝕜 {(a : ℂ)} {(c : ℂ)} X - partialPFQ 𝕜 N {(a : ℂ)} {(c : ℂ)} X).re ≤
        Real.exp (RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace) *
          RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace ^ (N + 1) / (N + 1).factorial := by
  sorry

/-- The two rays: `Δ(tX)^a ₁F₁(a; c; −tX) → Γ_m(c)/Γ_m(c − a)` and
`etr(−tX) Δ(tX)^(c−a) ₁F₁(a; c; tX) → Γ_m(c)/Γ_m(a)` as `t → ∞`, for `X > 0` and real
`a, c − a > θ(m − 1)` (6.2). -/
theorem tendsto_kummer_atTop {a c : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a)
    (hca : theta 𝕜 * ((m : ℝ) - 1) < c - a) {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    Tendsto (fun t : ℝ => detPow (t • X) a * pfq 𝕜 {(a : ℂ)} {(c : ℂ)} (-(t • X))) atTop
        (𝓝 (coneGamma 𝕜 m c / coneGamma 𝕜 m (c - a))) ∧
      Tendsto (fun t : ℝ =>
          (Real.exp (-(t * RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace)) : ℂ) *
            detPow (t • X) (c - a) * pfq 𝕜 {(a : ℂ)} {(c : ℂ)} (t • X)) atTop
        (𝓝 (coneGamma 𝕜 m c / coneGamma 𝕜 m a)) := by
  sorry

/-- The large-argument expansion of `Ψ` along the ray `tX`, `X > 0`, real `a > θ(m − 1)` and
real `c`, with remainder `O(t^(−N−1))` (6.3). -/
theorem isBigO_psi_remainder {a c : ℝ} (ha : theta 𝕜 * ((m : ℝ) - 1) < a) {X : Herm 𝕜 m}
    (hX : X ∈ posCone 𝕜 m) (N : ℕ) :
    (fun t : ℝ => detPow (t • X) a * psi 𝕜 a c (t • X) -
        ∑ k ∈ Finset.range (N + 1), (-1 : ℂ) ^ k / ((t : ℂ) ^ k * (k.factorial : ℂ)) *
          ∑ κ ∈ shapes m k, shiftedFactorial (theta 𝕜) a κ *
            shiftedFactorial (theta 𝕜) (a + dimDivRank 𝕜 m - c) κ *
            (zonal 𝕜 κ (hermInv X) : ℂ))
      =O[atTop] fun t : ℝ => (t ^ (N + 1))⁻¹ := by
  sorry

#check @taylor_mean_remainder_lagrange

end Haar

/-! ## Layer 7: the calibrated Laplace approximation -/

/-- For `0 < a < c` and real `x`, `saddleRoot a c x` is the unique root in `(0, 1)` of
`x u² + (c − x) u − a = 0` (7.1). -/
theorem saddleRoot_spec {a c : ℝ} (ha : 0 < a) (hac : a < c) (x : ℝ) :
    saddleRoot a c x ∈ Set.Ioo 0 1 ∧
      x * saddleRoot a c x ^ 2 + (c - x) * saddleRoot a c x - a = 0 ∧
      ∀ u ∈ Set.Ioo (0 : ℝ) 1, x * u ^ 2 + (c - x) * u - a = 0 → u = saddleRoot a c x := by
  sorry

/-- The Butler–Wood approximation is exact at `0` and satisfies Kummer's relation exactly (7.2). -/
theorem butlerWood_kummer {a c : ℝ} (ha : 0 < a) (hac : a < c) (x : Fin m → ℝ) :
    butlerWood a c (0 : Fin m → ℝ) = 1 ∧
      butlerWood a c x = Real.exp (∑ i, x i) * butlerWood (c - a) c (-x) := by
  sorry

end TauCetiRoadmap.GaussAndConfluentFunctionsOfMatrixArgument
