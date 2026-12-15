module

public import Mathlib

/-!
# FLRW cosmology, ΛCDM and the horizon bridge: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib, with proofs left as `sorry`. The implementation ports the cited Physlib files under
`TauCeti/Geometry/Manifold/Lorentzian/`, keeping the source namespaces (`Time`, `SpeedOfLight`,
`Cosmology.FLRW`).
-/

@[expose] public section

namespace TauCetiRoadmap.CosmologyFLRW

open Filter Real
open scoped Topology

/-! ## Layer 0: `Time` and `SpeedOfLight` (suggested forms) -/

/-- An instant in time: the implementation coordinate. The port adds the affine, metric,
manifold and order structures of `Physlib.SpaceAndTime.Time.Basic` and `.InnerProductSpace`. -/
structure Time where
  /-- The implementation coordinate associated with an instant. -/
  val : ℝ

namespace Time

/-- Time derivative along the coordinate (suggested form of `Time.deriv` / `∂ₜ`). -/
noncomputable def tderiv (f : Time → ℝ) : Time → ℝ :=
  fun t => deriv (fun τ : ℝ => f ⟨τ⟩) t.val

end Time

/-- The speed of light in a chosen but arbitrary system of units. -/
structure SpeedOfLight where
  /-- The underlying value of the speed of light. -/
  val : ℝ
  /-- The value is positive. -/
  pos : 0 < val

namespace SpeedOfLight

instance : Coe SpeedOfLight ℝ := ⟨SpeedOfLight.val⟩

@[simp]
lemma val_pos (c : SpeedOfLight) : 0 < (c : ℝ) := c.pos

@[simp]
lemma val_ne_zero (c : SpeedOfLight) : (c : ℝ) ≠ 0 := ne_of_gt c.pos

end SpeedOfLight

/-! ## Layer 1: The FLRW metric data and the Friedmann equations -/

/-- The spatial geometry of the FLRW slices. -/
inductive SpatialGeometry : Type where
  | Spherical (k : ℝ) (h : k < 0)
  | Flat
  | Saddle (k : ℝ) (h : k > 0)

namespace SpatialGeometry

/-- The curvature parameter: `1/k²`, `0`, `-1/k²`. -/
noncomputable def curvature : SpatialGeometry → ℝ
  | Spherical k _ => 1 / k ^ 2
  | Flat => 0
  | Saddle k _ => -1 / k ^ 2

end SpatialGeometry

/-- An FLRW model: the interval of cosmic time, the scale factor, and the spatial geometry. -/
structure FLRW where
  /-- The interval of cosmic time on which the model is defined. -/
  I : Set Time
  /-- The scale factor as a function of cosmic time. -/
  a : Time → ℝ
  /-- The geometry of the spatial slices. -/
  geometry : SpatialGeometry

/-- The cosmic fluid: total energy density and pressure. -/
structure CosmicFluid where
  /-- The total energy density as a function of cosmic time. -/
  ρ : Time → ℝ
  /-- The pressure as a function of cosmic time. -/
  p : Time → ℝ

/-- `README.md`, §1.4: the first-order Friedmann equation. -/
def FirstOrderFriedmann (a ρ : Time → ℝ) (k Λ G : ℝ) (c : SpeedOfLight)
    (t : Time) : Prop :=
  (Time.tderiv a t / a t) ^ 2
    = (8 * Real.pi * G / 3) * ρ t - k * (c : ℝ) ^ 2 / (a t) ^ 2
      + Λ * (c : ℝ) ^ 2 / 3

/-- `README.md`, §1.4: the second-order Friedmann equation. -/
def SecondOrderFriedmann (a ρ p : Time → ℝ) (Λ G : ℝ) (c : SpeedOfLight)
    (t : Time) : Prop :=
  Time.tderiv (Time.tderiv a) t / a t
    = -(4 * Real.pi * G / 3) * (ρ t + 3 * p t / (c : ℝ) ^ 2)
      + Λ * (c : ℝ) ^ 2 / 3

/-- `README.md`, §1.5: the model solves both Friedmann equations on `U.I`. -/
structure FriedmannSolution (U : FLRW) (F : CosmicFluid) (Λ G : ℝ)
    (c : SpeedOfLight) : Prop where
  /-- The first-order Friedmann equation holds on `U.I`. -/
  firstOrder : ∀ t ∈ U.I,
    FirstOrderFriedmann U.a F.ρ U.geometry.curvature Λ G c t
  /-- The second-order Friedmann equation holds on `U.I`. -/
  secondOrder : ∀ t ∈ U.I,
    SecondOrderFriedmann U.a F.ρ F.p Λ G c t

/-- `README.md`, §1.4: the Hubble parameter `H = a'/a`. -/
noncomputable def hubbleConstant (a : Time → ℝ) (t : Time) : ℝ :=
  Time.tderiv a t / a t

/-- `README.md`, §1.4: the deceleration parameter `q = -(a'' a)/(a')²`. -/
noncomputable def decelerationParameter (a : Time → ℝ) (t : Time) : ℝ :=
  -(Time.tderiv (Time.tderiv a) t * a t) / (Time.tderiv a t) ^ 2

/-! ## Layer 2: Exact solutions, matter content, and ΛCDM -/

/-- `README.md`, §2.5: the de Sitter scale factor. -/
noncomputable def deSitterScaleFactor (a₀ σ Λ : ℝ) (c : SpeedOfLight) :
    Time → ℝ :=
  fun t => a₀ * Real.exp (σ * Real.sqrt (Λ / 3) * (c : ℝ) * t.val)

/-- `README.md`, §2.5: de Sitter solves the first-order equation (vacuum, flat). -/
theorem deSitterScaleFactor_firstOrderFriedmann {a₀ σ Λ G : ℝ}
    {c : SpeedOfLight} (hΛ : 0 < Λ) (ha₀ : a₀ ≠ 0) (hσ : σ = 1 ∨ σ = -1)
    (t : Time) :
    FirstOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) 0 Λ G c t := by
  sorry

/-- `README.md`, §2.5: de Sitter solves the second-order equation (vacuum, flat). -/
theorem deSitterScaleFactor_secondOrderFriedmann {a₀ σ Λ G : ℝ}
    {c : SpeedOfLight} (hΛ : 0 < Λ) (ha₀ : a₀ ≠ 0) (hσ : σ = 1 ∨ σ = -1)
    (t : Time) :
    SecondOrderFriedmann (deSitterScaleFactor a₀ σ Λ c) (fun _ => 0) (fun _ => 0)
      Λ G c t := by
  sorry

/-- `README.md`, §2.3: the critical density `ρ_c = 3H²/(8πG)`. -/
noncomputable def FLRW.criticalDensity (U : FLRW) (G : ℝ) (t : Time) : ℝ :=
  3 * hubbleConstant U.a t ^ 2 / (8 * Real.pi * G)

/-- `README.md`, §2.3: the density parameter `Ω = ρ/ρ_c`. -/
noncomputable def FLRW.densityParameter (U : FLRW) (F : CosmicFluid) (G : ℝ)
    (t : Time) : ℝ :=
  F.ρ t / U.criticalDensity G t

/-- `README.md`, §2.3: the cosmological-constant density `Ω_Λ = Λc²/(3H²)`. -/
noncomputable def FLRW.lambdaDensityParameter (U : FLRW) (Λ : ℝ)
    (c : SpeedOfLight) (t : Time) : ℝ :=
  Λ * (c : ℝ) ^ 2 / (3 * hubbleConstant U.a t ^ 2)

/-- `README.md`, §2.2: the barotropic pressure `p = w ρ c²`. -/
noncomputable def barotropicPressure (w : ℝ) (ρ : Time → ℝ)
    (c : SpeedOfLight) : Time → ℝ :=
  fun t => w * ρ t * (c : ℝ) ^ 2

/-- `README.md`, §2.4: the ΛCDM deceleration split `q = ½(Ω_m + 2Ω_r - 2Ω_Λ)`. -/
theorem FLRW.decelerationParameter_lambdaCDM {U : FLRW} {F Fm Fr : CosmicFluid}
    {Λ G : ℝ} {c : SpeedOfLight} (h : FriedmannSolution U F Λ G c)
    (hρ : ∀ s, F.ρ s = Fm.ρ s + Fr.ρ s) (hp : ∀ s, F.p s = Fm.p s + Fr.p s)
    (hm : Fm.p = barotropicPressure 0 Fm.ρ c)
    (hr : Fr.p = barotropicPressure (1 / 3) Fr.ρ c)
    {t : Time} (ht : t ∈ U.I) :
    decelerationParameter U.a t = 1 / 2 * (U.densityParameter Fm G t
      + 2 * U.densityParameter Fr G t - 2 * U.lambdaDensityParameter Λ c t) := by
  sorry

/-! ## Layer 3: The horizon bridge (downstream interface) -/

/-- `README.md`, §3.1: the de Sitter horizon area `12π/Λ`. -/
noncomputable def deSitterHorizonArea (Λ : ℝ) : ℝ := 12 * Real.pi / Λ

/-- `README.md`, §3.1: horizon area from radius `√(3/Λ)`. -/
theorem deSitterHorizonArea_eq {Λ : ℝ} (hΛ : 0 < Λ) :
    deSitterHorizonArea Λ = 12 * Real.pi / Λ := by
  sorry

/-- `README.md`, §3.1: the entropy cosmological constant `3π/(ℓ²S)`. -/
noncomputable def entropyCosmologicalConstant (S ℓ : ℝ) : ℝ :=
  3 * Real.pi / (ℓ ^ 2 * S)

/-- `README.md`, §3.1: the entropic Λ feeds a de Sitter Friedmann solution. -/
theorem entropyCosmologicalConstant_firstOrderFriedmann {a₀ σ S ℓ G : ℝ}
    {c : SpeedOfLight} (hS : 0 < S) (hℓ : ℓ ≠ 0) (ha₀ : a₀ ≠ 0)
    (hσ : σ = 1 ∨ σ = -1) (t : Time) :
    FirstOrderFriedmann
      (deSitterScaleFactor a₀ σ (entropyCosmologicalConstant S ℓ) c)
      (fun _ => 0) 0 (entropyCosmologicalConstant S ℓ) G c t := by
  sorry

end TauCetiRoadmap.CosmologyFLRW
