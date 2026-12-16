module

public import Mathlib

/-!
# FLRW cosmology, ΛCDM and the de Sitter horizon bridge: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib, with proofs left as `sorry`. Every headline theorem of `README.md` (§§1.3–3.1) that is
statable directly over Mathlib is stated here; the remaining statements of §§1.1–2.4 are described
in `README.md`.
-/

@[expose] public section

namespace TauCetiRoadmap.CosmologyFLRW

open Filter Real
open scoped Topology

/-! ## Layer 1: Scale-factor kinematics and the Friedmann system -/

/-- The spatial geometry of the FLRW slices. -/
inductive SpatialGeometry : Type where
  | Spherical (k : ℝ) (h : k < 0)
  | Flat
  | Saddle (k : ℝ) (h : k > 0)

namespace SpatialGeometry

/-- The spatial curvature parameter: `1/k²` (spherical), `0` (flat), `-1/k²` (saddle). -/
noncomputable def curvature : SpatialGeometry → ℝ
  | Spherical k _ => 1 / k ^ 2
  | Flat => 0
  | Saddle k _ => -1 / k ^ 2

end SpatialGeometry

/-- An FLRW cosmological model: an open connected time interval, a positive twice-differentiable
scale factor, and the spatial geometry of the constant-time slices. -/
structure FLRW where
  /-- Open cosmic-time domain of the FLRW model. -/
  I : Set ℝ
  /-- The time interval is open. -/
  isOpen_I : IsOpen I
  /-- The time interval is order-connected (convex). -/
  ordConnected_I : I.OrdConnected
  /-- Cosmic scale factor `a(t)` on `I`. -/
  a : ℝ → ℝ
  /-- Positivity of the scale factor on `I`. -/
  a_pos : ∀ t ∈ I, 0 < a t
  /-- Differentiability of the scale factor on `I`. -/
  differentiableOn_a : DifferentiableOn ℝ a I
  /-- Differentiability of the first time derivative of the scale factor on `I`. -/
  differentiableOn_deriv_a : DifferentiableOn ℝ (deriv a) I
  /-- Constant-curvature geometry of the spatial slices. -/
  geometry : SpatialGeometry

/-- The cosmic fluid: total mass density (energy density divided by `c²`) and pressure. -/
structure CosmicFluid where
  /-- Mass density `ρ(t)` (energy density divided by `c²`) of the cosmic fluid. -/
  ρ : ℝ → ℝ
  /-- Isotropic pressure `p(t)` of the cosmic fluid. -/
  p : ℝ → ℝ

/-- `README.md`, §1.4: the first-order Friedmann equation. -/
def FirstOrderFriedmann (a ρ : ℝ → ℝ) (k Λ G c t : ℝ) : Prop :=
  (deriv a t / a t) ^ 2
    = (8 * Real.pi * G / 3) * ρ t - k * c ^ 2 / (a t) ^ 2
      + Λ * c ^ 2 / 3

/-- `README.md`, §1.4: the second-order Friedmann equation. -/
def SecondOrderFriedmann (a ρ p : ℝ → ℝ) (Λ G c t : ℝ) : Prop :=
  deriv (deriv a) t / a t
    = -(4 * Real.pi * G / 3) * (ρ t + 3 * p t / c ^ 2)
      + Λ * c ^ 2 / 3

/-- `README.md`, §1.4: the model solves both Friedmann equations on `U.I`. -/
structure FriedmannSolution (U : FLRW) (F : CosmicFluid) (Λ G c : ℝ) : Prop where
  /-- First-order Friedmann constraint at every `t ∈ U.I`. -/
  firstOrder : ∀ t ∈ U.I,
    FirstOrderFriedmann U.a F.ρ U.geometry.curvature Λ G c t
  /-- Second-order Friedmann acceleration constraint at every `t ∈ U.I`. -/
  secondOrder : ∀ t ∈ U.I,
    SecondOrderFriedmann U.a F.ρ F.p Λ G c t

/-- `README.md`, §1.3: the Hubble parameter `H = a'/a`. -/
noncomputable def hubbleConstant (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  deriv a t / a t

/-- `README.md`, §1.3: the deceleration parameter `q = -(a'' a)/(a')²`. -/
noncomputable def decelerationParameter (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  -(deriv (deriv a) t * a t) / (deriv a t) ^ 2

/-- `README.md`, §1.3: derivative of the Hubble parameter on `U.I`. -/
theorem deriv_hubbleConstant {U : FLRW} {t : ℝ} (ht : t ∈ U.I) :
    deriv (hubbleConstant U.a) t =
      (deriv (deriv U.a) t * U.a t - deriv U.a t ^ 2) / U.a t ^ 2 := by
  sorry

/-- `README.md`, §1.3: deceleration parameter in terms of `H'/H²` where `a'(t) ≠ 0`. -/
theorem decelerationParameter_eq_one_plus_hubbleConstant {U : FLRW} {t : ℝ}
    (ht : t ∈ U.I) (ha' : deriv U.a t ≠ 0) :
    decelerationParameter U.a t =
      -1 - deriv (hubbleConstant U.a) t / hubbleConstant U.a t ^ 2 := by
  sorry

/-- `README.md`, §1.3: `H' = -H² (1 + q)` where `a'(t) ≠ 0`. -/
theorem deriv_hubbleConstant_eq_neg_sq_mul {U : FLRW} {t : ℝ}
    (ht : t ∈ U.I) (ha' : deriv U.a t ≠ 0) :
    deriv (hubbleConstant U.a) t =
      -hubbleConstant U.a t ^ 2 * (1 + decelerationParameter U.a t) := by
  sorry

/-- `README.md`, §1.3: Big-Bang lower bound on `U.I` for a decelerating expanding model. -/
theorem FLRW.bddBelow_I_of_decelerating (U : FLRW) (t₀ : ℝ) (ht₀ : t₀ ∈ U.I)
    (hderiv : 0 < deriv U.a t₀)
    (hdecel : ∀ t ∈ U.I, deriv (deriv U.a) t ≤ 0) :
    BddBelow U.I := by
  sorry

/-! ## Layer 2: Conservation law, density parameters, and ΛCDM -/

/-- `README.md`, §2.1: the fluid continuity equation `ρ' = -3H(ρ + p/c²)`. -/
def ContinuityEquation (a ρ p : ℝ → ℝ) (c t : ℝ) : Prop :=
  deriv ρ t = -3 * hubbleConstant a t * (ρ t + p t / c ^ 2)

/-- `README.md`, §2.1: a Friedmann solution satisfies the continuity equation on `U.I`
when `G ≠ 0` and `c ≠ 0` (differentiability of `ρ` follows from `FirstOrderFriedmann`). -/
theorem FriedmannSolution.continuityEquation {U : FLRW} {F : CosmicFluid} {Λ G c : ℝ}
    (h : FriedmannSolution U F Λ G c) (hG : G ≠ 0) (hc : c ≠ 0)
    {t : ℝ} (ht : t ∈ U.I) :
    ContinuityEquation U.a F.ρ F.p c t := by
  sorry

/-- `README.md`, §2.1: first-order Friedmann plus continuity imply the second-order
equation where `a'(t) ≠ 0`. -/
theorem secondOrderFriedmann_of_continuityEquation {U : FLRW} {F : CosmicFluid}
    {Λ G c : ℝ}
    (h1 : ∀ s ∈ U.I, FirstOrderFriedmann U.a F.ρ U.geometry.curvature Λ G c s)
    (hcont : ∀ s ∈ U.I, ContinuityEquation U.a F.ρ F.p c s)
    {t : ℝ} (ht : t ∈ U.I)
    (ha' : deriv U.a t ≠ 0) :
    SecondOrderFriedmann U.a F.ρ F.p Λ G c t := by
  sorry

/-- `README.md`, §2.1: barotropic pressure `p = w ρ c²`. -/
noncomputable def barotropicPressure (w : ℝ) (ρ : ℝ → ℝ)
    (c : ℝ) : ℝ → ℝ :=
  fun t => w * ρ t * c ^ 2

/-- `README.md`, §2.1: barotropic density scaling `ρ(t) = C · a(t)^{-3(1+w)}` on `U.I`. -/
theorem barotropic_density_scaling {U : FLRW} {F : CosmicFluid} {w c : ℝ}
    (hbp : F.p = barotropicPressure w F.ρ c)
    (hcont : ∀ t ∈ U.I, ContinuityEquation U.a F.ρ F.p c t)
    (hρ : DifferentiableOn ℝ F.ρ U.I) :
    ∃ C : ℝ, ∀ t ∈ U.I, F.ρ t = C * (U.a t) ^ (-3 * (1 + w)) := by
  sorry

/-- `README.md`, §2.2: the critical density `ρ_c = 3H²/(8πG)`. -/
noncomputable def FLRW.criticalDensity (U : FLRW) (G t : ℝ) : ℝ :=
  3 * hubbleConstant U.a t ^ 2 / (8 * Real.pi * G)

/-- `README.md`, §2.2: the matter/radiation density parameter `Ω = ρ/ρ_c`. -/
noncomputable def FLRW.densityParameter (U : FLRW) (F : CosmicFluid) (G t : ℝ) : ℝ :=
  F.ρ t / U.criticalDensity G t

/-- `README.md`, §2.2: the cosmological-constant density parameter `Ω_Λ = Λc²/(3H²)`. -/
noncomputable def FLRW.lambdaDensityParameter (U : FLRW) (Λ c t : ℝ) : ℝ :=
  Λ * c ^ 2 / (3 * hubbleConstant U.a t ^ 2)

/-- `README.md`, §2.2: the curvature density parameter `Ω_K = -k c² / (a² H²)`. -/
noncomputable def FLRW.curvatureDensityParameter (U : FLRW) (c t : ℝ) : ℝ :=
  -U.geometry.curvature * c ^ 2 / (U.a t ^ 2 * hubbleConstant U.a t ^ 2)

/-- `README.md`, §2.2: the closure identity `Ω + Ω_Λ + Ω_K = 1`. -/
theorem FLRW.densityParameter_add_lambda_add_curvature {U : FLRW} {F : CosmicFluid}
    {Λ G c : ℝ} (h : FriedmannSolution U F Λ G c)
    {t : ℝ} (ht : t ∈ U.I) (hH : hubbleConstant U.a t ≠ 0) :
    U.densityParameter F G t + U.lambdaDensityParameter Λ c t
      + U.curvatureDensityParameter c t = 1 := by
  sorry

/-- `README.md`, §2.3: the ΛCDM deceleration split `q = ½(Ω_m + 2Ω_r - 2Ω_Λ)`. -/
theorem FLRW.decelerationParameter_lambdaCDM {U : FLRW} {F Fm Fr : CosmicFluid}
    {Λ G c : ℝ} (h : FriedmannSolution U F Λ G c) (hc : c ≠ 0)
    (hρ : ∀ s, F.ρ s = Fm.ρ s + Fr.ρ s)
    (hp : ∀ s, F.p s = Fm.p s + Fr.p s)
    (hm : Fm.p = barotropicPressure 0 Fm.ρ c)
    (hr : Fr.p = barotropicPressure (1 / 3) Fr.ρ c)
    {t : ℝ} (ht : t ∈ U.I) :
    decelerationParameter U.a t = 1 / 2 * (U.densityParameter Fm G t
      + 2 * U.densityParameter Fr G t - 2 * U.lambdaDensityParameter Λ c t) := by
  sorry

/-- `README.md`, §2.3: Big-Bang age bounds `t > t₀ - 1/H(t₀)` and `BddBelow U.I`
under `G > 0`, `c ≠ 0`, `a'(t₀) > 0`, and `ρ + 3p/c² ≥ Λc²/(4πG)` on `U.I`. -/
theorem FLRW.bddBelow_I_of_friedmann_nonneg {U : FLRW} {F : CosmicFluid} {Λ G c : ℝ}
    (h : FriedmannSolution U F Λ G c) (hG : 0 < G) (hc : c ≠ 0)
    (hcond : ∀ t ∈ U.I, F.ρ t + 3 * F.p t / c ^ 2 ≥ Λ * c ^ 2 / (4 * Real.pi * G))
    {t₀ : ℝ} (ht₀ : t₀ ∈ U.I) (hderiv : 0 < deriv U.a t₀) :
    (∀ t ∈ U.I, t₀ - 1 / hubbleConstant U.a t₀ < t) ∧ BddBelow U.I := by
  sorry

/-- `README.md`, §2.4: the de Sitter scale factor. -/
noncomputable def deSitterScaleFactor (a₀ σ Λ c : ℝ) : ℝ → ℝ :=
  fun t => a₀ * Real.exp (σ * Real.sqrt (Λ / 3) * c * t)

/-- `README.md`, §2.4: de Sitter solves the first-order equation (vacuum, flat). -/
theorem deSitterScaleFactor_firstOrderFriedmann {a₀ σ Λ G c : ℝ}
    (hΛ : 0 < Λ) (ha₀ : a₀ ≠ 0) (hσ : σ = 1 ∨ σ = -1)
    (t : ℝ) :
    FirstOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) 0 Λ G c t := by
  sorry

/-- `README.md`, §2.4: de Sitter solves the second-order equation (vacuum, flat). -/
theorem deSitterScaleFactor_secondOrderFriedmann {a₀ σ Λ G c : ℝ}
    (hΛ : 0 < Λ) (ha₀ : a₀ ≠ 0) (hσ : σ = 1 ∨ σ = -1)
    (t : ℝ) :
    SecondOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) (fun _ => 0)
      Λ G c t := by
  sorry

/-! ## Layer 3: The de Sitter horizon bridge -/

/-- `README.md`, §3.1: the de Sitter cosmological horizon radius `r_H = √(3/Λ)`. -/
noncomputable def deSitterHorizonRadius (Λ : ℝ) : ℝ :=
  Real.sqrt (3 / Λ)

/-- `README.md`, §3.1: the de Sitter horizon area `A = 4π r_H²`. -/
noncomputable def deSitterHorizonArea (Λ : ℝ) : ℝ :=
  4 * Real.pi * deSitterHorizonRadius Λ ^ 2

/-- `README.md`, §3.1 (definitional sanity check): for `Λ > 0`, the de Sitter horizon
area equals `12π/Λ`. -/
theorem deSitterHorizonArea_eq {Λ : ℝ} (hΛ : 0 < Λ) :
    deSitterHorizonArea Λ = 12 * Real.pi / Λ := by
  sorry

/-- `README.md`, §3.1: the cosmological constant fixed by horizon entropy `S` and
fundamental length `ℓ`, `Λ(S, ℓ) = 3π / (ℓ² S)`. -/
noncomputable def entropyCosmologicalConstant (S ℓ : ℝ) : ℝ :=
  3 * Real.pi / (ℓ ^ 2 * S)

/-- `README.md`, §3.1 (definitional sanity check): `Λ(·, ℓ)` is strictly decreasing on
`(0, ∞)` for `ℓ ≠ 0`. -/
theorem entropyCosmologicalConstant_strictAntiOn {ℓ : ℝ} (hℓ : ℓ ≠ 0) :
    StrictAntiOn (fun S => entropyCosmologicalConstant S ℓ) (Set.Ioi 0) := by
  sorry

/-- `README.md`, §3.1: for `S > 0` and `ℓ ≠ 0`, `deSitterScaleFactor` with
`Λ = entropyCosmologicalConstant S ℓ` solves both Friedmann equations with `H² = πc²/(ℓ²S)`. -/
theorem deSitterScaleFactor_entropyCosmologicalConstant {a₀ σ S ℓ G c : ℝ}
    (hS : 0 < S) (hℓ : ℓ ≠ 0) (ha₀ : a₀ ≠ 0)
    (hσ : σ = 1 ∨ σ = -1) (t : ℝ) :
    let Λ := entropyCosmologicalConstant S ℓ
    FirstOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) 0 Λ G c t ∧
    SecondOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) (fun _ => 0) Λ G c t ∧
    hubbleConstant (deSitterScaleFactor a₀ σ Λ c) t ^ 2 =
      Real.pi * c ^ 2 / (ℓ ^ 2 * S) := by
  sorry

end TauCetiRoadmap.CosmologyFLRW
