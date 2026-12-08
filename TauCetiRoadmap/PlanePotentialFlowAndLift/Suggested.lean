import Mathlib
import TauCeti.Analysis.Calculus.ContDiff.PiecewiseC1On
import TauCeti.Analysis.Contour.Winding.Number.Basic
import TauCeti.Analysis.Green.Basic

/-!
# Plane potential flow and the theory of lift: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

A steady plane flow is described by a complex potential `w`, holomorphic on an open set of `ℂ`, or
by its complex velocity `W = w'`; the velocity field is `u = conj W`, read as a vector of `ℝ²`.
Pressure enters only through Bernoulli's relation `p = C − ρ‖W‖²/2`, a definition here. A body is
bounded by a closed piecewise-`C¹` curve in Tau Ceti's sense, and the pressure force and moment on
it are interval integrals along that parametrization.

The headlines are: the kinematics and steady Euler equations of a complex potential
(`potential_kinematics`, `steady_euler_of_potential`), its weak solenoidality in the sense of the
roadmap IncompressibleFluids (`isSolenoidalOn_velocity`), the existence of a complex potential
(`exists_complexPotential_iff`); the Milne-Thomson circle theorem (`circle_theorem`) and the flow
past a circular cylinder with circulation and its stagnation points (`cylinder_flow`); Blasius's
force and moment theorems (`blasius_force`, `blasius_moment`), the circle identity
behind Kutta–Joukowski (`circleIntegral_sq_eq_two_mul_circleIntegral`) and, for a body, the
Kutta–Joukowski theorem with d'Alembert's paradox (`kutta_joukowski`); the Joukowski map
(`joukowski_mapping`), its injectivity on the exterior of an aerofoil circle
(`joukowski_injOn_aerofoil_exterior`), the Kutta condition (`kutta_condition`) and the lift on a
Joukowski aerofoil (`joukowski_aerofoil_force`).
-/

noncomputable section

open Complex ComplexConjugate Filter Topology Set MeasureTheory Metric Bornology
open scoped Real InnerProductSpace Distributions

namespace TauCetiRoadmap.PlanePotentialFlowAndLift

/-! ## Conventions -/

/-- Conventions. The velocity field `u = conj (w')` of a complex potential `w`, a plane vector
field written as a map `ℂ → ℂ`. -/
def velocity (w : ℂ → ℂ) (z : ℂ) : ℂ :=
  conj (deriv w z)

/-- Conventions. The divergence `∂ₓu₁ + ∂ᵧu₂` of a plane vector field `u : ℂ → ℂ`, from its real
Fréchet derivative. -/
def planarDiv (u : ℂ → ℂ) (z : ℂ) : ℝ :=
  (fderiv ℝ u z 1).re + (fderiv ℝ u z I).im

/-- Conventions. Bernoulli's pressure `C − ρ‖W‖²/2` at a point where the complex velocity is `W`,
for density `ρ` and Bernoulli constant `C`. -/
def bernoulliPressure (ρ C : ℝ) (W : ℂ) : ℝ :=
  C - ρ / 2 * ‖W‖ ^ 2

/-- Conventions. The pressure force `∫ i p(t) γ'(t) dt` on the curve `γ` over `[a, b]`, for a
pressure `p` given along the parameter. For `γ` running counterclockwise round a body, `i γ'` is
the inward normal times the speed, so this is the force the fluid exerts on the body, as
`X + iY`. -/
def pressureForce (p : ℝ → ℝ) (γ : ℝ → ℂ) (a b : ℝ) : ℂ :=
  ∫ t in a..b, I * (p t : ℂ) * deriv γ t

/-- Conventions. The counterclockwise moment about the origin of the pressure thrusts on `γ`:
`∫ p(t) Re(conj(γ t) γ'(t)) dt`, that is `∫ p (x dx + y dy)`. -/
def pressureMoment (p : ℝ → ℝ) (γ : ℝ → ℂ) (a b : ℝ) : ℝ :=
  ∫ t in a..b, p t * (conj (γ t) * deriv γ t).re

/-- Conventions. The Milne-Thomson image term `conj (f (a² / conj z))` of a complex potential `f`
in the circle `‖z‖ = a`. -/
def milneThomsonImage (a : ℝ) (f : ℂ → ℂ) (z : ℂ) : ℂ :=
  conj (f ((a : ℂ) ^ 2 / conj z))

/-- Conventions. The complex velocity of the flow past the circle `‖z − ζ₀‖ = a` with velocity
`U e^{iα}` at infinity and counterclockwise circulation `Γ`:
`U (e^{−iα} − a² e^{iα} / (z − ζ₀)²) + Γ / (2πi (z − ζ₀))`. -/
def cylinderVelocity (ζ₀ : ℂ) (a U α Γ : ℝ) (z : ℂ) : ℂ :=
  U * (exp (-((α : ℂ) * I)) - (a : ℂ) ^ 2 * exp ((α : ℂ) * I) / (z - ζ₀) ^ 2) +
    Γ / (2 * π * I * (z - ζ₀))

/-- Conventions. The Joukowski map `ζ ↦ ζ + c² / ζ`. -/
def joukowski (c : ℝ) (ζ : ℂ) : ℂ :=
  ζ + (c : ℂ) ^ 2 / ζ

/-- Conventions. The centre `c − a e^{−iβ}` of the circle of radius `a` through the trailing-edge
point `c`, the camber angle being `β`. -/
def aerofoilCentre (c a β : ℝ) : ℂ :=
  c - a * exp (-((β : ℂ) * I))

/-! ## Layer 1: complex potentials -/

/-- 1.1. If `w` is complex differentiable at `z`, the velocity potential `Re w` has gradient
`u = conj (w')` there, the stream function `Im w` has gradient `i u`, and along any trajectory of
the velocity field through `z` the stream function is stationary while the velocity potential
grows at the rate `‖u‖²`. -/
theorem potential_kinematics {w : ℂ → ℂ} {z : ℂ} (hw : DifferentiableAt ℂ w z) :
    gradient (fun x => (w x).re) z = velocity w z ∧
      gradient (fun x => (w x).im) z = I * velocity w z ∧
      ∀ (x : ℝ → ℂ) (t : ℝ), x t = z → HasDerivAt x (velocity w z) t →
        HasDerivAt (fun s => (w (x s)).im) 0 t ∧
          HasDerivAt (fun s => (w (x s)).re) (‖velocity w z‖ ^ 2) t := by
  sorry

/-- 1.2. The velocity field of a complex potential holomorphic on an open set is divergence free
and irrotational there, and with Bernoulli's pressure it solves the steady Euler equations
`ρ (u·∇)u + ∇p = 0`. The scalar curl is Tau Ceti's `TauCeti.Green.curl` of the components. -/
theorem steady_euler_of_potential {Ω : Set ℂ} (hΩ : IsOpen Ω) {w : ℂ → ℂ}
    (hw : DifferentiableOn ℂ w Ω) {z : ℂ} (hz : z ∈ Ω) (ρ C : ℝ) :
    planarDiv (velocity w) z = 0 ∧
      TauCeti.Green.curl (fun x => (velocity w x).re) (fun x => (velocity w x).im) z = 0 ∧
      (ρ : ℂ) * fderiv ℝ (velocity w) z (velocity w z) +
        gradient (fun x => bernoulliPressure ρ C (deriv w x)) z = 0 := by
  sorry

/-! The two definitions below are copied verbatim from IncompressibleFluids §1.1; 1.3 uses them. -/

section IncompressibleFluidsCopy

open TopologicalSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- **Weak divergence** (§1.1). A locally integrable vector field `u` has weak divergence `g` on
the open set `Ω` when `∫ ⟪u, ∇φ⟫ = −∫ φ g` for every scalar test function `φ` on `Ω`. This asks
only for the scalar `div u`, not for the full weak derivative `TauCeti.HasWeakFDerivOn`. -/
def HasWeakDivergenceOn (Ω : Opens E) (u : E → E) (g : E → ℝ) : Prop :=
  LocallyIntegrableOn u Ω volume ∧ LocallyIntegrableOn g Ω volume ∧
    ∀ φ : 𝓓(Ω, ℝ), ∫ x, ⟪u x, gradient (φ : E → ℝ) x⟫_ℝ = -∫ x, (φ : E → ℝ) x * g x

/-- A field is **solenoidal** on `Ω` when its weak divergence there is zero (§1.1). -/
def IsSolenoidalOn (Ω : Opens E) (u : E → E) : Prop :=
  HasWeakDivergenceOn Ω u 0

end IncompressibleFluidsCopy

/-- 1.3. The velocity field of a complex potential holomorphic on an open set `Ω` is solenoidal
on `Ω` in the weak sense of IncompressibleFluids §1.1. -/
theorem isSolenoidalOn_velocity (Ω : TopologicalSpace.Opens ℂ) {w : ℂ → ℂ}
    (hw : DifferentiableOn ℂ w Ω) : IsSolenoidalOn Ω (velocity w) := by
  sorry

/-- 1.4. Let `u` be real differentiable, divergence free and irrotational on an open set `Ω`.
Then `u` is the velocity field of a complex potential holomorphic on `Ω` if and only if
`∮_γ conj u dz = 0`, that is, the circulation and the flux of `u` vanish, along every closed
piecewise-`C¹` curve `γ` in `Ω`. -/
theorem exists_complexPotential_iff {Ω : Set ℂ} (hΩ : IsOpen Ω) {u : ℂ → ℂ}
    (hu : DifferentiableOn ℝ u Ω) (hdiv : ∀ z ∈ Ω, planarDiv u z = 0)
    (hcurl : ∀ z ∈ Ω, TauCeti.Green.curl (fun x => (u x).re) (fun x => (u x).im) z = 0) :
    (∃ w : ℂ → ℂ, DifferentiableOn ℂ w Ω ∧ ∀ z ∈ Ω, velocity w z = u z) ↔
      ∀ (γ : ℝ → ℂ) (a b : ℝ), TauCeti.IsPiecewiseC1On γ a b → MapsTo γ (uIcc a b) Ω →
        γ a = γ b → ∫ t in a..b, deriv γ t * conj (u (γ t)) = 0 := by
  sorry

/-! ## Layer 2: flows past a circular cylinder -/

/-- 2.1. **The Milne-Thomson circle theorem.** Let `f` be holomorphic on an open set `U` containing
the closed disc `‖z‖ ≤ a`, `a > 0`. The image term `g z = conj (f (a² / conj z))` is holomorphic
on an open set containing `‖z‖ ≥ a`; on the circle `‖z‖ = a` the potential `f + g` is real and
its velocity has no normal component; and `g` tends to `conj (f 0)` and its derivative to `0` at
infinity. -/
theorem circle_theorem {f : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U) {a : ℝ} (ha : 0 < a)
    (hdisc : closedBall (0 : ℂ) a ⊆ U) (hf : DifferentiableOn ℂ f U) :
    IsOpen {z : ℂ | z ≠ 0 ∧ (a : ℂ) ^ 2 / conj z ∈ U} ∧
      {z : ℂ | a ≤ ‖z‖} ⊆ {z : ℂ | z ≠ 0 ∧ (a : ℂ) ^ 2 / conj z ∈ U} ∧
      DifferentiableOn ℂ (milneThomsonImage a f) {z : ℂ | z ≠ 0 ∧ (a : ℂ) ^ 2 / conj z ∈ U} ∧
      (∀ z : ℂ, ‖z‖ = a → (f z + milneThomsonImage a f z).im = 0 ∧
        (z * deriv (fun x => f x + milneThomsonImage a f x) z).re = 0) ∧
      Tendsto (milneThomsonImage a f) (cobounded ℂ) (𝓝 (conj (f 0))) ∧
      Tendsto (deriv (milneThomsonImage a f)) (cobounded ℂ) (𝓝 0) := by
  sorry

/-- 2.2. The flow past the circle `‖z − ζ₀‖ = a` with circulation `Γ`: its complex velocity is
holomorphic off `ζ₀`, has no normal component on the circle, has circulation `Γ` and zero flux
round it, and tends to `U e^{−iα}` at infinity. For `U > 0` its stagnation points in
`‖z − ζ₀‖ ≥ a` are the two points `ζ₀ + a e^{i(α + θ)}`, `ζ₀ + a e^{i(α + π − θ)}` with
`sin θ = Γ / (4πaU)` when `|Γ| ≤ 4πaU`, and the single point
`ζ₀ + i e^{iα} (Γ + sign Γ · √(Γ² − 16π²a²U²)) / (4πU)` when `|Γ| > 4πaU`. -/
theorem cylinder_flow (ζ₀ : ℂ) {a : ℝ} (ha : 0 < a) (U α Γ : ℝ) :
    DifferentiableOn ℂ (cylinderVelocity ζ₀ a U α Γ) {ζ₀}ᶜ ∧
      (∀ z : ℂ, ‖z - ζ₀‖ = a → ((z - ζ₀) * cylinderVelocity ζ₀ a U α Γ z).re = 0) ∧
      (∮ z in C(ζ₀, a), cylinderVelocity ζ₀ a U α Γ z) = Γ ∧
      Tendsto (cylinderVelocity ζ₀ a U α Γ) (cobounded ℂ) (𝓝 (U * exp (-((α : ℂ) * I)))) ∧
      (0 < U → |Γ| ≤ 4 * π * a * U →
        {z : ℂ | a ≤ ‖z - ζ₀‖ ∧ cylinderVelocity ζ₀ a U α Γ z = 0} =
          {ζ₀ + a * exp (((α + Real.arcsin (Γ / (4 * π * a * U)) : ℝ) : ℂ) * I),
            ζ₀ + a * exp (((α + π - Real.arcsin (Γ / (4 * π * a * U)) : ℝ) : ℂ) * I)}) ∧
      (0 < U → 4 * π * a * U < |Γ| →
        {z : ℂ | a ≤ ‖z - ζ₀‖ ∧ cylinderVelocity ζ₀ a U α Γ z = 0} =
          {ζ₀ + I * exp ((α : ℂ) * I) *
            (((Γ + Γ / |Γ| * Real.sqrt (Γ ^ 2 - 16 * π ^ 2 * a ^ 2 * U ^ 2)) / (4 * π * U) : ℝ) :
              ℂ)}) := by
  sorry

/-! ## Layer 3: forces on a body -/

/-- 3.1. **The theorem of Blasius (force).** Let `γ` be a closed piecewise-`C¹` curve, `W`
continuous on its image, and suppose `γ` is a streamline: `Im (W (γ t) γ'(t)) = 0`. Then the
Bernoulli pressure force on `γ` satisfies `X − iY = (iρ/2) ∮_γ W² dz`. -/
theorem blasius_force {γ : ℝ → ℂ} {a b : ℝ} (hγ : TauCeti.IsPiecewiseC1On γ a b)
    (hclosed : γ a = γ b) {W : ℂ → ℂ} (hW : ContinuousOn W (γ '' uIcc a b))
    (hstream : ∀ t ∈ uIcc a b, (W (γ t) * deriv γ t).im = 0) (ρ C : ℝ) :
    conj (pressureForce (fun t => bernoulliPressure ρ C (W (γ t))) γ a b) =
      I * ρ / 2 * ∫ t in a..b, deriv γ t * W (γ t) ^ 2 := by
  sorry

/-- 3.2. **The theorem of Blasius (moment).** Under the hypotheses of 3.1 the moment about the
origin of the Bernoulli pressure thrusts is `Re (−(ρ/2) ∮_γ z W² dz)`. -/
theorem blasius_moment {γ : ℝ → ℂ} {a b : ℝ} (hγ : TauCeti.IsPiecewiseC1On γ a b)
    (hclosed : γ a = γ b) {W : ℂ → ℂ} (hW : ContinuousOn W (γ '' uIcc a b))
    (hstream : ∀ t ∈ uIcc a b, (W (γ t) * deriv γ t).im = 0) (ρ C : ℝ) :
    pressureMoment (fun t => bernoulliPressure ρ C (W (γ t))) γ a b =
      (-(ρ / 2 : ℂ) * ∫ t in a..b, deriv γ t * (γ t * W (γ t) ^ 2)).re := by
  sorry

/-- 3.3. If `W` is holomorphic on `‖z‖ > R₀` and tends to `A` at infinity, then on every circle
`‖z‖ = R` with `R > R₀`, `∮ W² dz = 2A ∮ W dz`. -/
theorem circleIntegral_sq_eq_two_mul_circleIntegral {W : ℂ → ℂ} {R₀ R : ℝ} {A : ℂ}
    (hW : DifferentiableOn ℂ W {z : ℂ | R₀ < ‖z‖}) (hA : Tendsto W (cobounded ℂ) (𝓝 A))
    (hR : R₀ < R) :
    (∮ z in C(0, R), W z ^ 2) = 2 * A * ∮ z in C(0, R), W z := by
  sorry

/-- 3.4. **The Kutta–Joukowski theorem and d'Alembert's paradox.** Let `W` be holomorphic on an
open set `Ω` containing `‖z‖ > R₀`, with limit `A` at infinity. Let `γ` be a closed
piecewise-`C¹` streamline in `Ω` with the same winding number `n` round every point outside `Ω`
(`n = 1` for a body), with circulation `∮_γ W dz = Γ` (real). Then the Bernoulli pressure force
on `γ` is `−iρΓ conj A`: perpendicular to the velocity `conj A` at infinity, so the drag
vanishes. -/
theorem kutta_joukowski {Ω : Set ℂ} (hΩ : IsOpen Ω) {W : ℂ → ℂ} (hW : DifferentiableOn ℂ W Ω)
    {R₀ : ℝ} (hfar : {z : ℂ | R₀ < ‖z‖} ⊆ Ω) {A : ℂ} (hA : Tendsto W (cobounded ℂ) (𝓝 A))
    {γ : ℝ → ℂ} {a b : ℝ} (hγ : TauCeti.IsPiecewiseC1On γ a b) (hclosed : γ a = γ b)
    (hγΩ : MapsTo γ (uIcc a b) Ω)
    (hwind : ∃ n : ℤ, ∀ z ∉ Ω, TauCeti.Contour.windingNumber γ a b z = n)
    (hstream : ∀ t ∈ uIcc a b, (W (γ t) * deriv γ t).im = 0) {Γ : ℝ}
    (hΓ : ∫ t in a..b, deriv γ t * W (γ t) = Γ) (ρ C : ℝ) :
    pressureForce (fun t => bernoulliPressure ρ C (W (γ t))) γ a b = -I * ρ * Γ * conj A := by
  sorry

/-! ## Layer 4: Joukowski aerofoils -/

/-- 4.1. **The Joukowski map** `J ζ = ζ + c² / ζ`, `c > 0`. For nonzero `ζ₁, ζ₂`,
`J ζ₁ = J ζ₂` exactly when `ζ₁ = ζ₂` or `ζ₁ ζ₂ = c²`; `J` is injective on `‖ζ‖ > c` and maps it
onto the plane slit along `[−2c, 2c]`; `J' = 1 − c²/ζ²` vanishes only at `±c`; `J` maps the
circle `‖ζ‖ = c` onto the segment `[−2c, 2c]` and each circle `‖ζ‖ = R > c` onto the ellipse with
semi-axes `R + c²/R` and `R − c²/R`. -/
theorem joukowski_mapping {c : ℝ} (hc : 0 < c) :
    (∀ ζ₁ ζ₂ : ℂ, ζ₁ ≠ 0 → ζ₂ ≠ 0 →
      (joukowski c ζ₁ = joukowski c ζ₂ ↔ ζ₁ = ζ₂ ∨ ζ₁ * ζ₂ = (c : ℂ) ^ 2)) ∧
      InjOn (joukowski c) {ζ : ℂ | c < ‖ζ‖} ∧
      joukowski c '' {ζ : ℂ | c < ‖ζ‖} = {z : ℂ | ¬(z.im = 0 ∧ |z.re| ≤ 2 * c)} ∧
      (∀ ζ : ℂ, ζ ≠ 0 → HasDerivAt (joukowski c) (1 - (c : ℂ) ^ 2 / ζ ^ 2) ζ ∧
        (1 - (c : ℂ) ^ 2 / ζ ^ 2 = 0 ↔ ζ = c ∨ ζ = -c)) ∧
      joukowski c '' sphere 0 c = {z : ℂ | z.im = 0 ∧ |z.re| ≤ 2 * c} ∧
      ∀ R : ℝ, c < R → joukowski c '' sphere 0 R =
        {z : ℂ | (z.re / (R + c ^ 2 / R)) ^ 2 + (z.im / (R - c ^ 2 / R)) ^ 2 = 1} := by
  sorry

/-- 4.2. **Injectivity on the exterior of an aerofoil circle.** Let the circle of radius `a`
with centre `ζ₀ = c − a e^{−iβ}`, which passes through `c`, enclose `−c`. Every `ζ` with
`‖ζ − ζ₀‖ ≥ a`, `ζ ≠ c`, is nonzero, has its Joukowski partner `c²/ζ` inside the open disc
`‖ζ − ζ₀‖ < a`, and has `J'(ζ) = 1 − c²/ζ² ≠ 0`; and `J` is injective on `‖ζ − ζ₀‖ ≥ a`. -/
theorem joukowski_injOn_aerofoil_exterior {c a β : ℝ}
    (hlead : ‖-(c : ℂ) - aerofoilCentre c a β‖ < a) :
    (∀ ζ : ℂ, a ≤ ‖ζ - aerofoilCentre c a β‖ → ζ ≠ c →
        ζ ≠ 0 ∧ ‖(c : ℂ) ^ 2 / ζ - aerofoilCentre c a β‖ < a ∧ 1 - (c : ℂ) ^ 2 / ζ ^ 2 ≠ 0) ∧
      InjOn (joukowski c) {ζ : ℂ | a ≤ ‖ζ - aerofoilCentre c a β‖} := by
  sorry

/-- 4.3. **The Kutta condition.** Take the circle of radius `a` through the trailing-edge point
`c` with centre `ζ₀ = c − a e^{−iβ}`, and the flow past it with velocity `U e^{iα}` at infinity
and circulation `Γ`. The velocity `W / J'`, a function of `ζ`, stays bounded near the trailing
edge, outside the circle, if and only if `Γ = −4πaU sin (α + β)`. -/
theorem kutta_condition {c a : ℝ} (hc : 0 < c) (ha : 0 < a) (β U α Γ : ℝ) :
    (∃ δ > 0, ∃ M : ℝ, ∀ ζ : ℂ, a < ‖ζ - aerofoilCentre c a β‖ → ‖ζ - c‖ < δ →
        ‖cylinderVelocity (aerofoilCentre c a β) a U α Γ ζ / (1 - (c : ℂ) ^ 2 / ζ ^ 2)‖ ≤ M) ↔
      Γ = -4 * π * a * U * Real.sin (α + β) := by
  sorry

/-- 4.4. **Lift on a Joukowski aerofoil.** If the circle of 4.3 also encloses `−c`, the Bernoulli
pressure force on the aerofoil `J ∘ γ`, `γ` the counterclockwise circle, with the Kutta
circulation `Γ = −4πaU sin (α + β)` and velocity `W / J'` along the profile, is
`4πiρaU² sin (α + β) e^{iα}`: a lift `4πρaU² |sin (α + β)|` perpendicular to the stream and no
drag. -/
theorem joukowski_aerofoil_force {c a : ℝ} (hc : 0 < c) (ha : 0 < a) {β : ℝ}
    (hlead : ‖-(c : ℂ) - aerofoilCentre c a β‖ < a) (U α ρ C : ℝ) :
    pressureForce
        (fun t => bernoulliPressure ρ C
          (cylinderVelocity (aerofoilCentre c a β) a U α (-4 * π * a * U * Real.sin (α + β))
              (circleMap (aerofoilCentre c a β) a t) /
            (1 - (c : ℂ) ^ 2 / circleMap (aerofoilCentre c a β) a t ^ 2)))
        (fun t => joukowski c (circleMap (aerofoilCentre c a β) a t)) 0 (2 * π) =
      4 * π * I * ρ * a * U ^ 2 * Real.sin (α + β) * exp ((α : ℂ) * I) := by
  sorry

end TauCetiRoadmap.PlanePotentialFlowAndLift
