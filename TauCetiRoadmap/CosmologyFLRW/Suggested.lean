module

public import Mathlib

/-!
# FLRW cosmology, ΛCDM and the de Sitter horizon bridge: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib, with proofs left as `sorry`. Every headline theorem of `README.md` (§§1.3–3.1) that is
statable directly over Mathlib is stated here; the remaining statements of §§0.1–2.4 are described
in `README.md`.
-/

@[expose] public section

namespace TauCetiRoadmap.CosmologyFLRW

open Filter Real
open scoped Topology

/-! ## Layer 0: `Time` and `SpeedOfLight` -/

/-- An instant in time with a fixed unit, orientation, and coordinate origin `mk 0`. -/
@[ext]
structure Time where
  /-- The real coordinate associated with an instant. -/
  val : ℝ

namespace Time

/-- Real-coordinate equivalence for `Time`. -/
def equivReal : Time ≃ ℝ where
  toFun := Time.val
  invFun := Time.mk
  left_inv _ := rfl
  right_inv _ := rfl

instance : One Time := ⟨⟨1⟩⟩
instance : Preorder Time := Preorder.lift Time.val

instance : AddCommGroup Time :=
  Equiv.addCommGroup equivReal

instance : Module ℝ Time :=
  AddEquiv.module ℝ ⟨equivReal, fun _ _ => rfl⟩

noncomputable instance : NormedAddCommGroup Time :=
  NormedAddCommGroup.induced Time ℝ
    ({ toFun := Time.val
       map_zero' := rfl
       map_add' := fun _ _ => rfl } : Time →+ ℝ)
    (fun _ _ h => Time.ext h)

noncomputable instance : NormedSpace ℝ Time :=
  NormedSpace.induced ℝ Time ℝ
    ({ toFun := Time.val
       map_add' := fun _ _ => rfl
       map_smul' := fun _ _ => rfl } : Time →ₗ[ℝ] ℝ)

/-- Time derivative of a real-valued function on `Time`. -/
noncomputable def deriv (f : Time → ℝ) (t : Time) : ℝ :=
  fderiv ℝ f t 1

end Time

/-- The speed of light in a chosen system of units. -/
structure SpeedOfLight where
  /-- The underlying positive real value of the speed of light. -/
  val : ℝ
  /-- Positivity of the speed of light. -/
  pos : 0 < val

namespace SpeedOfLight

instance : Coe SpeedOfLight ℝ := ⟨SpeedOfLight.val⟩

end SpeedOfLight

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
  I : Set Time
  /-- The time interval is open. -/
  isOpen_I : IsOpen I
  /-- The time interval is order-connected (convex). -/
  ordConnected_I : I.OrdConnected
  /-- Cosmic scale factor `a(t)` on `I`. -/
  a : Time → ℝ
  /-- Positivity of the scale factor on `I`. -/
  a_pos : ∀ t ∈ I, 0 < a t
  /-- Differentiability of the scale factor on `I`. -/
  differentiableOn_a : DifferentiableOn ℝ a I
  /-- Differentiability of the first time derivative of the scale factor on `I`. -/
  differentiableOn_deriv_a : DifferentiableOn ℝ (Time.deriv a) I
  /-- Constant-curvature geometry of the spatial slices. -/
  geometry : SpatialGeometry

/-- The cosmic fluid: total energy density and pressure. -/
structure CosmicFluid where
  /-- Energy density `ρ(t)` of the cosmic fluid. -/
  ρ : Time → ℝ
  /-- Isotropic pressure `p(t)` of the cosmic fluid. -/
  p : Time → ℝ

/-- `README.md`, §1.4: the first-order Friedmann equation. -/
def FirstOrderFriedmann (a ρ : Time → ℝ) (k Λ G : ℝ) (c : SpeedOfLight)
    (t : Time) : Prop :=
  (Time.deriv a t / a t) ^ 2
    = (8 * Real.pi * G / 3) * ρ t - k * (c : ℝ) ^ 2 / (a t) ^ 2
      + Λ * (c : ℝ) ^ 2 / 3

/-- `README.md`, §1.4: the second-order Friedmann equation. -/
def SecondOrderFriedmann (a ρ p : Time → ℝ) (Λ G : ℝ) (c : SpeedOfLight)
    (t : Time) : Prop :=
  Time.deriv (Time.deriv a) t / a t
    = -(4 * Real.pi * G / 3) * (ρ t + 3 * p t / (c : ℝ) ^ 2)
      + Λ * (c : ℝ) ^ 2 / 3

/-- `README.md`, §1.4: the model solves both Friedmann equations on `U.I`. -/
structure FriedmannSolution (U : FLRW) (F : CosmicFluid) (Λ G : ℝ)
    (c : SpeedOfLight) : Prop where
  /-- First-order Friedmann constraint at every `t ∈ U.I`. -/
  firstOrder : ∀ t ∈ U.I,
    FirstOrderFriedmann U.a F.ρ U.geometry.curvature Λ G c t
  /-- Second-order Friedmann acceleration constraint at every `t ∈ U.I`. -/
  secondOrder : ∀ t ∈ U.I,
    SecondOrderFriedmann U.a F.ρ F.p Λ G c t

/-- `README.md`, §1.3: the Hubble parameter `H = a'/a`. -/
noncomputable def hubbleConstant (a : Time → ℝ) (t : Time) : ℝ :=
  Time.deriv a t / a t

/-- `README.md`, §1.3: the deceleration parameter `q = -(a'' a)/(a')²`. -/
noncomputable def decelerationParameter (a : Time → ℝ) (t : Time) : ℝ :=
  -(Time.deriv (Time.deriv a) t * a t) / (Time.deriv a t) ^ 2

/-- `README.md`, §1.3: Big-Bang lower bound on `U.I` for a decelerating expanding model. -/
theorem FLRW.bddBelow_I_of_decelerating (U : FLRW) (t₀ : Time) (ht₀ : t₀ ∈ U.I)
    (hderiv : 0 < Time.deriv U.a t₀)
    (hdecel : ∀ t ∈ U.I, Time.deriv (Time.deriv U.a) t ≤ 0) :
    BddBelow (Time.val '' U.I) := by
  sorry

/-! ## Layer 2: Conservation law, density parameters, and ΛCDM -/

/-- `README.md`, §2.1: the fluid continuity equation `ρ' = -3H(ρ + p/c²)`. -/
def ContinuityEquation (a ρ p : Time → ℝ) (c : SpeedOfLight) (t : Time) : Prop :=
  Time.deriv ρ t = -3 * hubbleConstant a t * (ρ t + p t / (c : ℝ) ^ 2)

/-- `README.md`, §2.1: a Friedmann solution satisfies the continuity equation on `U.I`
when `G ≠ 0` and the density is differentiable. -/
theorem FriedmannSolution.continuityEquation {U : FLRW} {F : CosmicFluid} {Λ G : ℝ}
    {c : SpeedOfLight} (h : FriedmannSolution U F Λ G c) (hG : G ≠ 0)
    (hρ : DifferentiableOn ℝ F.ρ U.I) {t : Time} (ht : t ∈ U.I) :
    ContinuityEquation U.a F.ρ F.p c t := by
  sorry

/-- `README.md`, §2.1: first-order Friedmann plus continuity imply the second-order
equation where `a'(t) ≠ 0`. -/
theorem secondOrderFriedmann_of_continuityEquation {U : FLRW} {F : CosmicFluid}
    {Λ G : ℝ} {c : SpeedOfLight}
    (h1 : ∀ s ∈ U.I, FirstOrderFriedmann U.a F.ρ U.geometry.curvature Λ G c s)
    (hcont : ∀ s ∈ U.I, ContinuityEquation U.a F.ρ F.p c s)
    (hρ : DifferentiableOn ℝ F.ρ U.I) {t : Time} (ht : t ∈ U.I)
    (ha' : Time.deriv U.a t ≠ 0) :
    SecondOrderFriedmann U.a F.ρ F.p Λ G c t := by
  sorry

/-- `README.md`, §2.1: barotropic pressure `p = w ρ c²`. -/
noncomputable def barotropicPressure (w : ℝ) (ρ : Time → ℝ)
    (c : SpeedOfLight) : Time → ℝ :=
  fun t => w * ρ t * (c : ℝ) ^ 2

/-- `README.md`, §2.2: the critical density `ρ_c = 3H²/(8πG)`. -/
noncomputable def FLRW.criticalDensity (U : FLRW) (G : ℝ) (t : Time) : ℝ :=
  3 * hubbleConstant U.a t ^ 2 / (8 * Real.pi * G)

/-- `README.md`, §2.2: the matter/radiation density parameter `Ω = ρ/ρ_c`. -/
noncomputable def FLRW.densityParameter (U : FLRW) (F : CosmicFluid) (G : ℝ)
    (t : Time) : ℝ :=
  F.ρ t / U.criticalDensity G t

/-- `README.md`, §2.2: the cosmological-constant density parameter `Ω_Λ = Λc²/(3H²)`. -/
noncomputable def FLRW.lambdaDensityParameter (U : FLRW) (Λ : ℝ)
    (c : SpeedOfLight) (t : Time) : ℝ :=
  Λ * (c : ℝ) ^ 2 / (3 * hubbleConstant U.a t ^ 2)

/-- `README.md`, §2.2: the curvature density parameter `Ω_K = -k c² / (a² H²)`. -/
noncomputable def FLRW.curvatureDensityParameter (U : FLRW) (c : SpeedOfLight)
    (t : Time) : ℝ :=
  -U.geometry.curvature * (c : ℝ) ^ 2 / (U.a t ^ 2 * hubbleConstant U.a t ^ 2)

/-- `README.md`, §2.2: the closure identity `Ω + Ω_Λ + Ω_K = 1`. -/
theorem FLRW.densityParameter_add_lambda_add_curvature {U : FLRW} {F : CosmicFluid}
    {Λ G : ℝ} {c : SpeedOfLight} (h : FriedmannSolution U F Λ G c)
    (hG : G ≠ 0) {t : Time} (ht : t ∈ U.I) (hH : hubbleConstant U.a t ≠ 0) :
    U.densityParameter F G t + U.lambdaDensityParameter Λ c t
      + U.curvatureDensityParameter c t = 1 := by
  sorry

/-- `README.md`, §2.3: the ΛCDM deceleration split `q = ½(Ω_m + 2Ω_r - 2Ω_Λ)`. -/
theorem FLRW.decelerationParameter_lambdaCDM {U : FLRW} {F Fm Fr : CosmicFluid}
    {Λ G : ℝ} {c : SpeedOfLight} (h : FriedmannSolution U F Λ G c)
    (hG : G ≠ 0) (hρ : ∀ s, F.ρ s = Fm.ρ s + Fr.ρ s)
    (hp : ∀ s, F.p s = Fm.p s + Fr.p s)
    (hm : Fm.p = barotropicPressure 0 Fm.ρ c)
    (hr : Fr.p = barotropicPressure (1 / 3) Fr.ρ c)
    {t : Time} (ht : t ∈ U.I) (hH : hubbleConstant U.a t ≠ 0) :
    decelerationParameter U.a t = 1 / 2 * (U.densityParameter Fm G t
      + 2 * U.densityParameter Fr G t - 2 * U.lambdaDensityParameter Λ c t) := by
  sorry

/-- `README.md`, §2.4: the de Sitter scale factor. -/
noncomputable def deSitterScaleFactor (a₀ σ Λ : ℝ) (c : SpeedOfLight) :
    Time → ℝ :=
  fun t => a₀ * Real.exp (σ * Real.sqrt (Λ / 3) * (c : ℝ) * t.val)

/-- `README.md`, §2.4: de Sitter solves the first-order equation (vacuum, flat). -/
theorem deSitterScaleFactor_firstOrderFriedmann {a₀ σ Λ G : ℝ}
    {c : SpeedOfLight} (hΛ : 0 < Λ) (ha₀ : a₀ ≠ 0) (hσ : σ = 1 ∨ σ = -1)
    (t : Time) :
    FirstOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) 0 Λ G c t := by
  sorry

/-- `README.md`, §2.4: de Sitter solves the second-order equation (vacuum, flat). -/
theorem deSitterScaleFactor_secondOrderFriedmann {a₀ σ Λ G : ℝ}
    {c : SpeedOfLight} (hΛ : 0 < Λ) (ha₀ : a₀ ≠ 0) (hσ : σ = 1 ∨ σ = -1)
    (t : Time) :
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

/-- `README.md`, §3.1: for `Λ > 0`, the de Sitter horizon area equals `12π/Λ`. -/
theorem deSitterHorizonArea_eq {Λ : ℝ} (hΛ : 0 < Λ) :
    deSitterHorizonArea Λ = 12 * Real.pi / Λ := by
  sorry

/-- `README.md`, §3.1: the cosmological constant fixed by horizon entropy `S` and
fundamental length `ℓ`, `Λ(S, ℓ) = 3π / (ℓ² S)`. -/
noncomputable def entropyCosmologicalConstant (S ℓ : ℝ) : ℝ :=
  3 * Real.pi / (ℓ ^ 2 * S)

/-- `README.md`, §3.1: `Λ(·, ℓ)` is strictly decreasing on `(0, ∞)` for `ℓ ≠ 0`. -/
theorem entropyCosmologicalConstant_strictAntiOn {ℓ : ℝ} (hℓ : ℓ ≠ 0) :
    StrictAntiOn (fun S => entropyCosmologicalConstant S ℓ) (Set.Ioi 0) := by
  sorry

end TauCetiRoadmap.CosmologyFLRW
