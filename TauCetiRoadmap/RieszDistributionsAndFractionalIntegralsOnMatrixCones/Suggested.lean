import Mathlib
import TauCeti.MeasureTheory.Measure.SelfAdjointMatrix.Basic

/-!
# Riesz distributions and fractional integrals on matrix cones: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The field is a variable `𝕜` with `[RCLike 𝕜]`, so every statement covers real symmetric
(`𝕜 = ℝ`) and complex Hermitian (`𝕜 = ℂ`) matrices at once. The carrier, the constants, the
coordinate measure, the Laplace transform and the cone convolution are verbatim copies of the
definitions of the roadmap GammaBetaAndLaplaceIntegralsOnMatrixCones, which owns them; each copy
names its section there. Distributions are Mathlib's `𝓓'(Ω, F)` on the open set `⊤` of the
whole space, with values in `ℂ` and real test functions.

Every theorem is a target with a `sorry` proof. The Mathlib declarations the routes of the README
use are checked at the start of the layer that uses them. The Tau Ceti declarations the README
names are not imported here, because no statement needs them: the route tools
`MeasureTheory.Measure.ae_rank_eq_min` (`TauCeti/MeasureTheory/Measure/Matrix/Basic.lean`) and
`MeasureTheory.Measure.support_map_eq_closure_range`
(`TauCeti/MeasureTheory/Measure/Support.lean`); the congruence `Matrix.selfAdjointConjugate` and
`MeasureTheory.lintegral_comp_selfAdjointConjugate`,
consumed through GammaBetaAndLaplaceIntegralsOnMatrixCones; and, for Checks only, the scalar
integrals `TauCeti.fractionalIntegral` and `TauCeti.weylFractionalIntegral` and the real Gram law
`TauCeti.Probability.wishartGramMeasure`, `TauCeti.Probability.ae_rank_eq_wishartGramMeasure` and
`TauCeti.Probability.support_wishartGramMeasure_of_posDef`; and, for a remark only, the Capelli
identity `Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet`
(`TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/Capelli.lean`).
-/

noncomputable section

open MeasureTheory Matrix Complex TopologicalSpace
open scoped ENNReal ComplexOrder MatrixOrder TauCeti.SelfAdjointMatrix Distributions ContDiff

namespace TauCetiRoadmap.RieszDistributionsAndFractionalIntegralsOnMatrixCones

/-! ## Copies of definitions of GammaBetaAndLaplaceIntegralsOnMatrixCones -/

/-- The real vector space of `m × m` self-adjoint matrices over `𝕜`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
abbrev Herm (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Type _ :=
  selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) 𝕜)

/-- Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
instance hermFiniteDimensional {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} :
    FiniteDimensional ℝ (Herm 𝕜 m) :=
  FiniteDimensional.finiteDimensional_submodule _

/-- `θ = d / 2`, where `d = dim_ℝ 𝕜` is `1` for `ℝ` and `2` for `ℂ`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def theta (𝕜 : Type*) [RCLike 𝕜] : ℝ := (Module.finrank ℝ 𝕜 : ℝ) / 2

/-- The real dimension `n = m + θ m (m − 1)` of `Herm 𝕜 m`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def coneDim (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ := m + theta 𝕜 * m * (m - 1)

/-- The exponent `h = n / m = 1 + θ (m − 1)` of the invariant measure. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def dimDivRank (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : ℝ := 1 + theta 𝕜 * (m - 1)

/-- The open cone of positive definite matrices. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def posCone (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) : Set (Herm 𝕜 m) :=
  {X | (X : Matrix (Fin m) (Fin m) 𝕜).PosDef}

/-- The open matrix interval `0 < U < X`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
*Conventions*; copied verbatim. -/
def coneInterval {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : Set (Herm 𝕜 m) :=
  {U | U ∈ posCone 𝕜 m ∧ X - U ∈ posCone 𝕜 m}

/-- The determinant `Δ(X)`, a real number for self-adjoint `X`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def hdet {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : ℝ :=
  RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).det

/-- The leading principal minor of order `k`; it is `1` for `k = 0`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def leadingMinor {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) (k : Fin (m + 1)) : ℝ :=
  RCLike.re ((X : Matrix (Fin m) (Fin m) 𝕜).submatrix (Fin.castLE k.is_le)
    (Fin.castLE k.is_le)).det

/-- The scalar power `Δ(X)^a`, through the real logarithm of `Δ(X)`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def detPow {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) (a : ℂ) : ℂ :=
  Complex.exp (a * (Real.log (hdet X) : ℂ))

/-- The real trace pairing `⟨S, X⟩ = Re tr(S X)`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied verbatim. -/
def pairing {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (S X : Herm 𝕜 m) : ℝ :=
  RCLike.re ((S : Matrix (Fin m) (Fin m) 𝕜) * X).trace

/-- `etr(−X) = exp(−tr X)`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; copied
verbatim. -/
def etr {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Herm 𝕜 m) : ℝ :=
  Real.exp (-RCLike.re (X : Matrix (Fin m) (Fin m) 𝕜).trace)

variable {𝕜 : Type*} [RCLike 𝕜] {m : ℕ}

/-- Coordinate Lebesgue measure `dX`: the product of Lebesgue measures in the real diagonal
entries and the real and imaginary parts of the entries below the diagonal. It is the
trace-form volume divided by `2^((n − m)/2)`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
*Conventions*, §2.1; copied verbatim. -/
def coordVolume (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m : ℕ) :
    Measure (Herm 𝕜 m) :=
  ENNReal.ofReal (2 ^ (-(coneDim 𝕜 m - m) / 2)) • volume

/-- The cone gamma function `Γ_m(s) = π^((n − m)/2) ∏ⱼ Γ(sⱼ − θ (j − 1))`, as a product. Owned
by GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §3.1; copied verbatim. -/
def coneGammaVec (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (s : Fin m → ℂ) : ℂ :=
  ((Real.pi ^ ((coneDim 𝕜 m - m) / 2) : ℝ) : ℂ) *
    ∏ j : Fin m, Complex.Gamma (s j - (theta 𝕜 * (j : ℕ) : ℝ))

/-- The scalar cone gamma function `Γ_m(a)`. Owned by GammaBetaAndLaplaceIntegralsOnMatrixCones
*Conventions*, §3.1; copied verbatim. -/
def coneGamma (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (a : ℂ) : ℂ := coneGammaVec 𝕜 m fun _ => a

/-- The entrywise embedding `𝕜 → ℂ`, `z ↦ Re z + i Im z`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §4.1; copied verbatim. -/
def toComplex {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (X : Matrix (Fin m) (Fin m) 𝕜) :
    Matrix (Fin m) (Fin m) ℂ :=
  X.map fun z => (RCLike.re z : ℂ) + (RCLike.im z : ℂ) * Complex.I

/-- The point `S + i T` of the complexification. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §4.1; copied verbatim. -/
def tubePoint {𝕜 : Type*} [RCLike 𝕜] {m : ℕ} (S T : Herm 𝕜 m) : Matrix (Fin m) (Fin m) ℂ :=
  toComplex (S : Matrix (Fin m) (Fin m) 𝕜) + Complex.I • toComplex (T : Matrix (Fin m) (Fin m) 𝕜)

/-- The holomorphic logarithm of `Δ` on the tube: for `Z = S + i T` with `S > 0`,
`log Δ(S) + Σ_τ log(1 + i τ)` over the eigenvalues `τ` of `S⁻¹ T`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §4.1; copied verbatim. -/
def tubeLogDet {m : ℕ} (Z : Matrix (Fin m) (Fin m) ℂ) : ℂ :=
  let S : Matrix (Fin m) (Fin m) ℂ := (2 : ℂ)⁻¹ • (Z + Zᴴ)
  let T : Matrix (Fin m) (Fin m) ℂ := (2 * Complex.I)⁻¹ • (Z - Zᴴ)
  (Real.log S.det.re : ℂ) +
    ((S⁻¹ * T).charpoly.roots.map fun τ => Complex.log (1 + Complex.I * τ)).sum

section MeasureDefs

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- The Laplace transform `𝓛f(Z) = ∫_Ω e^(−tr(Z X)) f(X) dX` on the complexification. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §4.1; copied verbatim. -/
def laplace (f : Herm 𝕜 m → ℂ) (Z : Matrix (Fin m) (Fin m) ℂ) : ℂ :=
  ∫ X in posCone 𝕜 m,
    Complex.exp (-(Z * toComplex (X : Matrix (Fin m) (Fin m) 𝕜)).trace) * f X ∂coordVolume 𝕜 m

/-- Absolute convergence of the Laplace integral at a real point `S`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §4.1; copied verbatim. -/
def Damped (f : Herm 𝕜 m → ℂ) (S : Herm 𝕜 m) : Prop :=
  IntegrableOn (fun X => (Real.exp (-pairing S X) : ℂ) * f X) (posCone 𝕜 m) (coordVolume 𝕜 m)

/-- Cone convolution `(f * g)(X) = ∫_(0 < Y < X) f(X − Y) g(Y) dY`. Owned by
GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §4.4; copied verbatim. -/
def coneConv (f g : Herm 𝕜 m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  ∫ Y in coneInterval X, f (X - Y) * g Y ∂coordVolume 𝕜 m

end MeasureDefs

/-! ## Layer 1: the Cayley operator `Δ(∂)` -/

#check @selfAdjointPart
#check @fderiv
#check @hasFDerivAt_integral_of_dominated_of_fderiv_le
#check @AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq

/-- The self-adjoint direction `(E_ij + E_ji) / 2` (and `E_ii` on the diagonal) (§1.1). -/
def symDir (i j : Fin m) : Herm 𝕜 m :=
  ⟨(selfAdjointPart ℝ (Matrix.single i j (1 : 𝕜)) : Matrix (Fin m) (Fin m) 𝕜),
    (selfAdjointPart ℝ (Matrix.single i j (1 : 𝕜))).2⟩

/-- The self-adjoint direction `(i E_ij − i E_ji) / 2`; it is `0` over `ℝ` and on the diagonal
(§1.1). -/
def skewDir (i j : Fin m) : Herm 𝕜 m :=
  ⟨(selfAdjointPart ℝ (Matrix.single i j (RCLike.I : 𝕜)) : Matrix (Fin m) (Fin m) 𝕜),
    (selfAdjointPart ℝ (Matrix.single i j (RCLike.I : 𝕜))).2⟩

/-- The partial derivative `∂ / ∂x_ij`: for `i ≠ j` over `ℂ`, in the coordinates `x_ij = u + i v`
of the entry `x_ij` itself, it is `(∂_u + i ∂_v) / 2` (the holomorphic `∂ / ∂z_ji` restricted to
self-adjoint matrices); over `ℝ` it is `∂_u / 2`; on the diagonal it is `∂ / ∂x_ii` (§1.1). -/
def partialD (i j : Fin m) (f : Herm 𝕜 m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  fderiv ℝ f X (symDir i j) + Complex.I * fderiv ℝ f X (skewDir i j)

/-- The Cayley operator `Δ(∂) = det(∂ / ∂x_ij)`, expanded over permutations (§1.1). -/
def cayley (f : Herm 𝕜 m → ℂ) : Herm 𝕜 m → ℂ :=
  ∑ σ : Equiv.Perm (Fin m), ((Equiv.Perm.sign σ : ℤ) : ℂ) •
    (List.finRange m).foldr (fun i g => partialD i (σ i) g) f

/-- The symbol of `Δ(∂)`: `Δ(∂) e^⟨Y, X⟩ = Δ(Y) e^⟨Y, X⟩` (§1.1). -/
theorem cayley_exp_pairing (Y X : Herm 𝕜 m) :
    cayley (fun X' : Herm 𝕜 m => (Real.exp (pairing Y X') : ℂ)) X =
      (hdet Y : ℂ) * Real.exp (pairing Y X) := by
  sorry

/-- The Bernstein identity `Δ(∂) Δ^s = ∏ⱼ (s + θ (j − 1)) Δ^(s − 1)` on the cone, for every
complex `s` (§1.2). -/
theorem cayley_detPow (s : ℂ) {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    cayley (fun Y : Herm 𝕜 m => detPow Y s) X =
      (∏ j : Fin m, (s + (theta 𝕜 * (j : ℕ) : ℝ))) * detPow X (s - 1) := by
  sorry

/-- `Δ(∂)` on a Laplace transform at real points: `Δ(∂_S) 𝓛f(S) = (−1)^m 𝓛(Δ f)(S)` (§1.2). -/
theorem cayley_laplace [MeasurableSpace 𝕜] [BorelSpace 𝕜] {f : Herm 𝕜 m → ℂ}
    (hf : ∀ S ∈ posCone 𝕜 m, Damped f S) {S : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m) :
    Damped (fun X => (hdet X : ℂ) * f X) S ∧
      cayley (fun S' : Herm 𝕜 m => laplace f (tubePoint S' 0)) S =
        (-1) ^ m * laplace (fun X => (hdet X : ℂ) * f X) (tubePoint S 0) := by
  sorry

section Measure

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-! ## Layer 2: Riesz integrals, Riemann–Liouville and Kober integrals -/

#check @MeasureTheory.integral_prod
#check @MeasureTheory.lintegral_prod

/-- The Riesz density `R_a(X) = Δ(X)^(a − h) / Γ_m(a)` on the cone, `0` off it (§2.1). For
`Re a ≤ θ (m − 1)` it is not locally integrable; Layer 3 continues it as a distribution. -/
def rieszDensity (a : ℂ) (X : Herm 𝕜 m) : ℂ :=
  (posCone 𝕜 m).indicator (fun Y => detPow Y (a - dimDivRank 𝕜 m) / coneGamma 𝕜 m a) X

/-- The Riemann–Liouville integral of order `a` on the cone,
`I^a f(X) = Γ_m(a)⁻¹ ∫_(0 < Y < X) Δ(X − Y)^(a − h) f(Y) dY` (§2.2). -/
def rlInt (a : ℂ) (f : Herm 𝕜 m → ℂ) : Herm 𝕜 m → ℂ :=
  coneConv (rieszDensity a) f

/-- The convolution law of Riesz densities, `R_a * R_b = R_(a + b)`, everywhere (§2.1). -/
theorem coneConv_rieszDensity {a b : ℂ} (ha : theta 𝕜 * (m - 1) < a.re)
    (hb : theta 𝕜 * (m - 1) < b.re) (X : Herm 𝕜 m) :
    IntegrableOn (fun Y => rieszDensity a (X - Y) * rieszDensity b Y) (coneInterval X)
        (coordVolume 𝕜 m) ∧
      coneConv (rieszDensity a) (rieszDensity b) X = rieszDensity (a + b) X := by
  sorry

/-- The semigroup law `I^a I^b f = I^(a + b) f` almost everywhere on the cone (§2.2). -/
theorem rlInt_add {a b : ℂ} (ha : theta 𝕜 * (m - 1) < a.re) (hb : theta 𝕜 * (m - 1) < b.re)
    {f : Herm 𝕜 m → ℂ} (hf : ∀ X ∈ posCone 𝕜 m, IntegrableOn f (coneInterval X) (coordVolume 𝕜 m)) :
    ∀ᵐ X ∂(coordVolume 𝕜 m).restrict (posCone 𝕜 m),
      IntegrableOn (fun Y => rieszDensity a (X - Y) * rlInt b f Y) (coneInterval X)
          (coordVolume 𝕜 m) ∧
        rlInt a (rlInt b f) X = rlInt (a + b) f X := by
  sorry

/-- The Laplace multiplier of `I^a`: `𝓛(I^a f)(Z) = Δ(Z)^(−a) 𝓛f(Z)` on the tube (§2.2). -/
theorem laplace_rlInt {a : ℂ} (ha : theta 𝕜 * (m - 1) < a.re) {f : Herm 𝕜 m → ℂ}
    {S : Herm 𝕜 m} (hS : S ∈ posCone 𝕜 m) (hf : Damped f S) (T : Herm 𝕜 m) :
    Damped (rlInt a f) S ∧
      laplace (rlInt a f) (tubePoint S T) =
        Complex.exp (-a * tubeLogDet (tubePoint S T)) * laplace f (tubePoint S T) := by
  sorry

/-- The Kober integral of the first kind,
`K⁺_(u,a) f(X) = Δ(X)^(−u−a) Γ_m(a)⁻¹ ∫_(0 < Y < X) Δ(Y)^u Δ(X − Y)^(a − h) f(Y) dY` (§2.3). -/
def koberLeft (u a : ℂ) (f : Herm 𝕜 m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  detPow X (-u - a) / coneGamma 𝕜 m a *
    ∫ Y in coneInterval X, detPow Y u * detPow (X - Y) (a - dimDivRank 𝕜 m) * f Y
      ∂coordVolume 𝕜 m

/-- The Kober integral of the second kind,
`K⁻_(u,a) f(X) = Δ(X)^u Γ_m(a)⁻¹ ∫_(Y > X) Δ(Y)^(−u−a) Δ(Y − X)^(a − h) f(Y) dY` (§2.3). -/
def koberRight (u a : ℂ) (f : Herm 𝕜 m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  detPow X u / coneGamma 𝕜 m a *
    ∫ Y in {Y | Y - X ∈ posCone 𝕜 m}, detPow Y (-u - a) * detPow (Y - X) (a - dimDivRank 𝕜 m) *
      f Y ∂coordVolume 𝕜 m

/-- `K⁺_(u,a) Δ^s = Γ_m(u + s + h) / Γ_m(u + s + h + a) · Δ^s` (§2.3). -/
theorem koberLeft_detPow {u a s : ℂ} (ha : theta 𝕜 * (m - 1) < a.re)
    (hv : theta 𝕜 * (m - 1) < (u + s + dimDivRank 𝕜 m).re) {X : Herm 𝕜 m}
    (hX : X ∈ posCone 𝕜 m) :
    IntegrableOn (fun Y => detPow Y u * detPow (X - Y) (a - dimDivRank 𝕜 m) * detPow Y s)
        (coneInterval X) (coordVolume 𝕜 m) ∧
      koberLeft u a (fun Y => detPow Y s) X =
        coneGamma 𝕜 m (u + s + dimDivRank 𝕜 m) / coneGamma 𝕜 m (u + s + dimDivRank 𝕜 m + a) *
          detPow X s := by
  sorry

/-- `K⁻_(u,a) Δ^s = Γ_m(u − s) / Γ_m(u − s + a) · Δ^s` (§2.3). -/
theorem koberRight_detPow {u a s : ℂ} (ha : theta 𝕜 * (m - 1) < a.re)
    (hv : theta 𝕜 * (m - 1) < (u - s).re) {X : Herm 𝕜 m} (hX : X ∈ posCone 𝕜 m) :
    IntegrableOn (fun Y => detPow Y (-u - a) * detPow (Y - X) (a - dimDivRank 𝕜 m) * detPow Y s)
        {Y | Y - X ∈ posCone 𝕜 m} (coordVolume 𝕜 m) ∧
      koberRight u a (fun Y => detPow Y s) X =
        coneGamma 𝕜 m (u - s) / coneGamma 𝕜 m (u - s + a) * detPow X s := by
  sorry

end Measure

/-! ## Layer 3: Riesz distributions -/

#check @TestFunction
#check @Distribution.ofFun
#check @Distribution.ofFun_apply
#check @Distribution.lineDerivCLM
#check @Distribution.mapCLM
#check @Distribution.dsupport
#check @Distribution.dsupport_lineDerivOp_subset
#check @Distribution.delta
#check @Distribution.dsupport_delta
#check @MeasureTheory.Integrable.fourierInv_fourier_eq
#check @FourierTransform.fourier

/-- The distributional partial derivative `∂ / ∂x_ij` on `ℂ`-valued distributions (§3.1). -/
def partialDist (i j : Fin m) :
    𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ) →L[ℝ] 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ) :=
  Distribution.lineDerivCLM (symDir i j) +
    (Distribution.mapCLM (ContinuousLinearMap.mul ℝ ℂ Complex.I)).comp
      (Distribution.lineDerivCLM (skewDir i j))

/-- The distributional Cayley operator `Δ(∂)` (§3.1). -/
def cayleyDist : 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ) →L[ℝ] 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ) :=
  ∑ σ : Equiv.Perm (Fin m), (Equiv.Perm.sign σ : ℤ) •
    ((List.finRange m).map fun i => (partialDist i (σ i) :
      𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ) →L[ℝ] 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ))).prod

section Measure

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- `Δ(∂)` on the distribution of a function of class `C^m` is the distribution of `Δ(∂) f`
(§3.1). -/
theorem cayleyDist_ofFun {f : Herm 𝕜 m → ℂ} (hf : ContDiff ℝ m f) :
    cayleyDist (Distribution.ofFun ⊤ f (coordVolume 𝕜 m) ⊤) =
      Distribution.ofFun ⊤ (cayley f) (coordVolume 𝕜 m) ⊤ := by
  sorry

/-- The number of applications of `Δ(∂)` used to define `R_a`: the least `k` with
`Re a + k ≥ h` (§3.2). -/
def rieszShift (𝕜 : Type*) [RCLike 𝕜] (m : ℕ) (a : ℂ) : ℕ :=
  ⌈dimDivRank 𝕜 m - a.re⌉₊

/-- The Riesz distribution `R_a = Δ(∂)^k R_(a + k)`, with `k = rieszShift 𝕜 m a`, so that
`R_(a + k)` is a locally integrable function (§3.2). -/
def rieszDist (a : ℂ) : 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ) :=
  (cayleyDist ^ rieszShift 𝕜 m a)
    (Distribution.ofFun ⊤ (rieszDensity (a + rieszShift 𝕜 m a)) (coordVolume 𝕜 m) ⊤)

/-- The defining formula holds with every shift `k` that makes `R_(a + k)` a function; with
`k = 0` it says that `R_a` is the Riesz density when `Re a > θ (m − 1)` (§3.2). -/
theorem rieszDist_eq_pow {a : ℂ} {k : ℕ} (hk : theta 𝕜 * (m - 1) < (a + k).re) :
    rieszDist a =
      (cayleyDist ^ k) (Distribution.ofFun ⊤ (rieszDensity (a + k)) (coordVolume 𝕜 m) ⊤) := by
  sorry

/-- `Δ(∂) R_a = R_(a − 1)` for every complex `a` (§3.2). -/
theorem cayleyDist_rieszDist (a : ℂ) :
    cayleyDist (rieszDist a : 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ)) = rieszDist (a - 1) := by
  sorry

/-- `a ↦ R_a(φ)` is entire for every test function `φ` (§3.2). -/
theorem differentiable_rieszDist (φ : 𝓓((⊤ : Opens (Herm 𝕜 m)), ℝ)) :
    Differentiable ℂ fun a : ℂ => rieszDist a φ := by
  sorry

/-- `R_0` is the Dirac mass at `0` (§3.2). -/
theorem rieszDist_zero :
    (rieszDist 0 : 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ)) =
      Distribution.mapCLM Complex.ofRealCLM (Distribution.delta (0 : Herm 𝕜 m)) := by
  sorry

/-- `R_a` is supported in the closed cone of positive semidefinite matrices (§3.2). -/
theorem dsupport_rieszDist (a : ℂ) :
    Distribution.dsupport (rieszDist a : 𝓓'((⊤ : Opens (Herm 𝕜 m)), ℂ)) ⊆
      closure (posCone 𝕜 m) := by
  sorry

/-! ## Layer 4: the continued Riemann–Liouville integral -/

/-- Smooth functions supported in a translate `X₀ + Ω̄` of the closed cone (§4.1). -/
def IsConeSupported (f : Herm 𝕜 m → ℂ) : Prop :=
  ContDiff ℝ ∞ f ∧ ∃ X₀ : Herm 𝕜 m, Function.support f ⊆ {X | X - X₀ ∈ closure (posCone 𝕜 m)}

/-- The Riemann–Liouville operator `I^a f = R_a * f` for every complex `a`, as
`∫_Ω (Δ(∂)^k f)(X − Y) R_(a + k)(Y) dY` with `k = rieszShift 𝕜 m a` (§4.1). -/
def rlOp (a : ℂ) (f : Herm 𝕜 m → ℂ) (X : Herm 𝕜 m) : ℂ :=
  ∫ Y in posCone 𝕜 m, (cayley^[rieszShift 𝕜 m a] f) (X - Y) *
    rieszDensity (a + rieszShift 𝕜 m a) Y ∂coordVolume 𝕜 m

/-- The defining formula holds with every admissible shift `k` (§4.1). -/
theorem rlOp_eq_iterate {a : ℂ} {k : ℕ} (hk : theta 𝕜 * (m - 1) < (a + k).re)
    {f : Herm 𝕜 m → ℂ} (hf : IsConeSupported f) (X : Herm 𝕜 m) :
    IntegrableOn (fun Y => (cayley^[k] f) (X - Y) * rieszDensity (a + k) Y) (posCone 𝕜 m)
        (coordVolume 𝕜 m) ∧
      rlOp a f X = ∫ Y in posCone 𝕜 m, (cayley^[k] f) (X - Y) * rieszDensity (a + k) Y
        ∂coordVolume 𝕜 m := by
  sorry

/-- `I^0 f = f` (§4.2). -/
theorem rlOp_zero {f : Herm 𝕜 m → ℂ} (hf : IsConeSupported f) : rlOp 0 f = f := by
  sorry

/-- `I^a` preserves the class, and `I^a I^b f = I^(a + b) f` for all complex `a, b` (§4.2). -/
theorem rlOp_add (a b : ℂ) {f : Herm 𝕜 m → ℂ} (hf : IsConeSupported f) :
    IsConeSupported (rlOp b f) ∧ rlOp a (rlOp b f) = rlOp (a + b) f := by
  sorry

/-- `Δ(∂) I^a f = I^a Δ(∂) f = I^(a − 1) f` (§4.2). -/
theorem cayley_rlOp (a : ℂ) {f : Herm 𝕜 m → ℂ} (hf : IsConeSupported f) :
    cayley (rlOp a f) = rlOp (a - 1) f ∧ rlOp a (cayley f) = rlOp (a - 1) f := by
  sorry

/-! ## Layer 5: Gindikin's positivity theorem and rank -/

#check @integral_gaussian
#check @measureSpaceOfInnerProductSpace
#check @Complex.volume_preserving_equiv_real_prod
#check @Complex.Gamma_add_one
#check @MeasureTheory.Measure.support
#check @Matrix.rank_conjTranspose_mul_self
#check @Matrix.posSemidef_conjTranspose_mul_self

/-- The Gram matrix `Aᴴ A` of a `j × m` matrix (§5.1). -/
def gramH {j : ℕ} (A : Fin j → Fin m → 𝕜) : Herm 𝕜 m :=
  ⟨(Matrix.of A)ᴴ * Matrix.of A, Matrix.isHermitian_conjTranspose_mul_self _⟩

/-- The Gram measure `π^(−θ j m)` times the image of Lebesgue measure on `j × m` matrices under
`A ↦ Aᴴ A` (§5.1). -/
def gramMeasure (𝕜 : Type*) [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜] (m j : ℕ) :
    Measure (Herm 𝕜 m) :=
  ENNReal.ofReal (Real.pi ^ (-(theta 𝕜 * j * m))) •
    (volume : Measure (Fin j → Fin m → 𝕜)).map gramH

/-- `R_(θ j)` is the Gram measure for every `j ∈ ℕ` (§5.1). -/
theorem rieszDist_theta_mul (j : ℕ) :
    IsLocallyFiniteMeasure (gramMeasure 𝕜 m j) ∧
      ∀ φ : 𝓓((⊤ : Opens (Herm 𝕜 m)), ℝ),
        rieszDist (((theta 𝕜 * j : ℝ)) : ℂ) φ = ∫ X, (φ X : ℂ) ∂gramMeasure 𝕜 m j := by
  sorry

/-- The Gram measure lives on matrices of rank `min j m` (§5.1). -/
theorem ae_rank_gramMeasure (j : ℕ) :
    ∀ᵐ X : Herm 𝕜 m ∂gramMeasure 𝕜 m j, (X : Matrix (Fin m) (Fin m) 𝕜).rank = min j m := by
  sorry

/-- The closed support of the Gram measure is the set of positive semidefinite matrices of rank
at most `j` (§5.1). -/
theorem support_gramMeasure (j : ℕ) :
    (gramMeasure 𝕜 m j).support =
      {X : Herm 𝕜 m | (X : Matrix (Fin m) (Fin m) 𝕜).PosSemidef ∧
        (X : Matrix (Fin m) (Fin m) 𝕜).rank ≤ j} := by
  sorry

/-- The leading-minor moments of the Riesz probability law `etr(−X) R_a`,
`∫ e^(−tr X) Δ_k(X) R_a(X) dX = ∏_(i < k) (a − θ i)` (§5.2). -/
theorem integral_leadingMinor_rieszDensity {a : ℂ} (ha : theta 𝕜 * (m - 1) < a.re)
    (k : Fin (m + 1)) :
    Integrable (fun X => (etr X : ℂ) * leadingMinor X k * rieszDensity a X) (coordVolume 𝕜 m) ∧
      ∫ X, (etr X : ℂ) * leadingMinor X k * rieszDensity a X ∂coordVolume 𝕜 m =
        ∏ i ∈ Finset.range k, (a - (theta 𝕜 * i : ℝ)) := by
  sorry

/-- A measure that represents `R_a` lives on the closed cone and has Laplace transform
`Δ(S)^(−a)` (§5.2). -/
theorem lintegral_exp_pairing_of_rieszDist_eq {a : ℝ} {μ : Measure (Herm 𝕜 m)}
    [IsLocallyFiniteMeasure μ]
    (hμ : ∀ φ : 𝓓((⊤ : Opens (Herm 𝕜 m)), ℝ), rieszDist (a : ℂ) φ = ∫ X, (φ X : ℂ) ∂μ) :
    μ (closure (posCone 𝕜 m))ᶜ = 0 ∧
      ∀ S ∈ posCone 𝕜 m, ∫⁻ X, ENNReal.ofReal (Real.exp (-pairing S X)) ∂μ =
        ENNReal.ofReal (hdet S ^ (-a)) := by
  sorry

/-- Gindikin's theorem: for `m ≥ 1`, `R_a` is a positive measure exactly when `a` lies in
`{0, θ, …, θ (m − 1)} ∪ (θ (m − 1), ∞)` (§5.2). -/
theorem rieszDist_eq_measure_iff [NeZero m] (a : ℝ) :
    (∃ μ : Measure (Herm 𝕜 m), IsLocallyFiniteMeasure μ ∧
        ∀ φ : 𝓓((⊤ : Opens (Herm 𝕜 m)), ℝ), rieszDist (a : ℂ) φ = ∫ X, (φ X : ℂ) ∂μ) ↔
      (∃ j : Fin m, a = theta 𝕜 * (j : ℕ)) ∨ theta 𝕜 * (m - 1) < a := by
  sorry

end Measure

end TauCetiRoadmap.RieszDistributionsAndFractionalIntegralsOnMatrixCones

end
