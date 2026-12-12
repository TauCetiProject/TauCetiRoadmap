import Mathlib
import TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Carlson.Basic
import TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Carlson.RJ

/-!
# Half-space elasticity and Hertz contact: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib and Tau Ceti, every theorem with `sorry` and every definition with a
real body.

Points are in `EuclideanSpace ℝ (Fin n)`; the elastic body is the open half-space where the last
coordinate is positive (`x 2 > 0` in `ℝ³`, `x 1 > 0` in `ℝ²`), so that coordinate is the depth.
Displacements are maps `EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)`; partial derivatives
are values of `fderiv` on the coordinate vectors. The Lamé constants are `lam` and `μ`. The Lamé
(Navier) operator `lameOperator` is EllipticSystemsAndElasticity's (§4.4), copied verbatim.

The headlines are Kelvin's point-force solution (`kelvin_solution`), the point loads of
Boussinesq, Cerruti and Flamant on the half-space (`boussinesq_solution`, `cerruti_solution`,
`flamant_solution`), the half-space under a distributed pressure (`pressureDisplacement_solution`),
Hertz's identity for the elliptical pressure (`surfacePotential_hertzProfile`), Hertz's contact
law (`hertz_contact_iff`), the rigid flat punch (`flatPunch_surfacePotential`) and Hertz's impact
law (`hertz_impact`).
-/

open MeasureTheory Set Real Filter Topology
open scoped ContDiff RealInnerProductSpace

noncomputable section

namespace TauCetiRoadmap.HalfSpaceElasticityAndHertzContact

/-! ## Layer 1: isotropic elasticity and Kelvin's solution -/

/-- 1.1 The partial derivative `∂ⱼ f(x)`, the derivative of `f` at `x` along the `j`-th coordinate
vector. -/
def partialDeriv {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (j : Fin n)
    (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  fderiv ℝ f x (EuclideanSpace.single j 1)

/-- 1.1 The divergence `div u = ∑ᵢ ∂ᵢuᵢ` of a displacement field. -/
def divergence {n : ℕ} (u : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  ∑ i, partialDeriv (fun y ↦ u y i) i x

section LameOperator

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 1.1 The isotropic Lamé operator `Lφ = μΔφ + (λ + μ)∇ div φ` on a `C²` field, componentwise.
This is `TauCetiRoadmap.EllipticSystemsAndElasticity.lameOperator` (EllipticSystemsAndElasticity
§4.4), copied verbatim; the copy is to be replaced by that declaration. Where the field is `C²`
near `x` it is `μ Δuᵢ(x) + (λ + μ) ∂ᵢ(div u)(x)`, with Mathlib's Laplacian. -/
def lameOperator (lam mu : ℝ) (φ : EuclideanSpace ℝ ι → EuclideanSpace ℝ ι)
    (x : EuclideanSpace ℝ ι) (i : ι) : ℝ :=
  mu * ∑ α, iteratedFDeriv ℝ 2 φ x ![EuclideanSpace.single α 1, EuclideanSpace.single α 1] i +
    (lam + mu) *
      ∑ β, iteratedFDeriv ℝ 2 φ x ![EuclideanSpace.single i 1, EuclideanSpace.single β 1] β

end LameOperator

/-- 1.1 The stress `σᵢⱼ = λ (div u) δᵢⱼ + μ (∂ⱼuᵢ + ∂ᵢuⱼ)` of the displacement `u` (Hooke's law
for an isotropic material). -/
def stress {n : ℕ} (lam μ : ℝ) (u : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) (i j : Fin n) : ℝ :=
  lam * divergence u x * (if i = j then 1 else 0) +
    μ * (partialDeriv (fun y ↦ u y i) j x + partialDeriv (fun y ↦ u y j) i x)

/-- 1.2 Kelvin's displacement for the force `F` at the origin of the unbounded body:
`(1/(8πμ(λ + 2μ))) ((λ + 3μ) F/‖x‖ + (λ + μ) ⟪F, x⟫ x/‖x‖³)`. -/
def kelvin (lam μ : ℝ) (F x : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  (8 * π * μ * (lam + 2 * μ))⁻¹ •
    (((lam + 3 * μ) / ‖x‖) • F + ((lam + μ) * ⟪F, x⟫ / ‖x‖ ^ 3) • x)

/-- 1.2 Kelvin's solution. Off the origin Kelvin's displacement is smooth and solves the
homogeneous Navier equations; it is `O(1/‖x‖)`; and on `ℝ³` it solves
`μ Δu + (λ + μ) ∇(div u) + F δ₀ = 0` in the sense of distributions: for every smooth compactly
supported `φ`, `∫ ⟪u, μ Δφ + (λ + μ) ∇(div φ)⟫ = −⟪F, φ(0)⟫`. -/
theorem kelvin_solution {lam μ : ℝ} (hμ : μ ≠ 0) (hlμ : lam + 2 * μ ≠ 0)
    (F : EuclideanSpace ℝ (Fin 3)) :
    ContDiffOn ℝ ∞ (kelvin lam μ F) {0}ᶜ ∧
      (∀ x : EuclideanSpace ℝ (Fin 3), x ≠ 0 → ∀ i,
        lameOperator lam μ (kelvin lam μ F) x i = 0) ∧
      (∃ C : ℝ, ∀ x : EuclideanSpace ℝ (Fin 3), ‖x‖ * ‖kelvin lam μ F x‖ ≤ C) ∧
      ∀ φ : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3), ContDiff ℝ ∞ φ →
        HasCompactSupport φ →
          ∫ x, ∑ i, kelvin lam μ F x i * lameOperator lam μ φ x i = -⟪F, φ 0⟫ := sorry

/-! ## Layer 2: point loads on the half-space -/

/-- 2.1 The point `(y₀, y₁, c)` of `ℝ³` over the point `y` of the boundary plane, at depth `c`. -/
def liftPoint (y : EuclideanSpace ℝ (Fin 2)) (c : ℝ) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![y 0, y 1, c]

/-- 2.1 Boussinesq's displacement for the normal load `P` at the origin of the boundary of the
half-space `x₂ > 0`, pushing into the body. -/
def boussinesq (lam μ P : ℝ) (x : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  (P / (4 * π * μ)) • WithLp.toLp 2
    ![x 0 * x 2 / ‖x‖ ^ 3 - μ / (lam + μ) * x 0 / (‖x‖ * (‖x‖ + x 2)),
      x 1 * x 2 / ‖x‖ ^ 3 - μ / (lam + μ) * x 1 / (‖x‖ * (‖x‖ + x 2)),
      x 2 ^ 2 / ‖x‖ ^ 3 + (lam + 2 * μ) / ((lam + μ) * ‖x‖)]

/-- 2.1 Boussinesq's problem. Boussinesq's displacement is smooth off the closed negative
`x₂`-axis and solves the Navier equations in the open half-space; on the closed half-space minus
the origin its traction across horizontal planes is `σ e₂ = −(3P/(2π)) x₂² x/‖x‖⁵`, which
vanishes on the boundary plane; every plane `x₂ = c > 0` transmits the total force `−P e₂`; and it
is `O(1/‖x‖)` on the closed half-space. -/
theorem boussinesq_solution {lam μ : ℝ} (hμ : μ ≠ 0) (hlμ : lam + μ ≠ 0) (P : ℝ) :
    ContDiffOn ℝ ∞ (boussinesq lam μ P) {x | 0 < ‖x‖ + x 2} ∧
      (∀ x : EuclideanSpace ℝ (Fin 3), 0 < x 2 → ∀ i,
        lameOperator lam μ (boussinesq lam μ P) x i = 0) ∧
      (∀ x : EuclideanSpace ℝ (Fin 3), x ≠ 0 → 0 ≤ x 2 → ∀ i,
        stress lam μ (boussinesq lam μ P) x i 2 = -(3 * P / (2 * π)) * x 2 ^ 2 * x i / ‖x‖ ^ 5) ∧
      (∀ c : ℝ, 0 < c → ∀ i,
        Integrable (fun y ↦ stress lam μ (boussinesq lam μ P) (liftPoint y c) i 2) ∧
          ∫ y, stress lam μ (boussinesq lam μ P) (liftPoint y c) i 2 =
            if i = 2 then -P else 0) ∧
      ∃ C : ℝ, ∀ x : EuclideanSpace ℝ (Fin 3), 0 ≤ x 2 →
        ‖x‖ * ‖boussinesq lam μ P x‖ ≤ C := sorry

/-- 2.2 Cerruti's displacement for the tangential load `Q` along `e₀` at the origin of the
boundary of the half-space `x₂ > 0`. -/
def cerruti (lam μ Q : ℝ) (x : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  (Q / (4 * π * μ)) • WithLp.toLp 2
    ![1 / ‖x‖ + x 0 ^ 2 / ‖x‖ ^ 3 +
        μ / (lam + μ) * (1 / (‖x‖ + x 2) - x 0 ^ 2 / (‖x‖ * (‖x‖ + x 2) ^ 2)),
      x 0 * x 1 / ‖x‖ ^ 3 - μ / (lam + μ) * x 0 * x 1 / (‖x‖ * (‖x‖ + x 2) ^ 2),
      x 0 * x 2 / ‖x‖ ^ 3 + μ / (lam + μ) * x 0 / (‖x‖ * (‖x‖ + x 2))]

/-- 2.2 Cerruti's problem: the statements of 2.1 for the tangential load, with traction
`σ e₂ = −(3Q/(2π)) x₀ x₂ x/‖x‖⁵` and transmitted force `−Q e₀`. -/
theorem cerruti_solution {lam μ : ℝ} (hμ : μ ≠ 0) (hlμ : lam + μ ≠ 0) (Q : ℝ) :
    ContDiffOn ℝ ∞ (cerruti lam μ Q) {x | 0 < ‖x‖ + x 2} ∧
      (∀ x : EuclideanSpace ℝ (Fin 3), 0 < x 2 → ∀ i,
        lameOperator lam μ (cerruti lam μ Q) x i = 0) ∧
      (∀ x : EuclideanSpace ℝ (Fin 3), x ≠ 0 → 0 ≤ x 2 → ∀ i,
        stress lam μ (cerruti lam μ Q) x i 2 = -(3 * Q / (2 * π)) * x 0 * x 2 * x i / ‖x‖ ^ 5) ∧
      (∀ c : ℝ, 0 < c → ∀ i,
        Integrable (fun y ↦ stress lam μ (cerruti lam μ Q) (liftPoint y c) i 2) ∧
          ∫ y, stress lam μ (cerruti lam μ Q) (liftPoint y c) i 2 =
            if i = 0 then -Q else 0) ∧
      ∃ C : ℝ, ∀ x : EuclideanSpace ℝ (Fin 3), 0 ≤ x 2 →
        ‖x‖ * ‖cerruti lam μ Q x‖ ≤ C := sorry

/-- 2.3 The point `(t, c)` of the plane at depth `c` over the boundary point `t`. -/
def liftPoint₂ (t c : ℝ) : EuclideanSpace ℝ (Fin 2) :=
  WithLp.toLp 2 ![t, c]

/-- 2.3 Flamant's plane-strain displacement for the normal line load `P` at the origin of the
boundary of the half-plane `x₁ > 0`, with `θ = 2 arctan (x₀/(‖x‖ + x₁))` the angle from the
depth axis:
`(P/(2πμ)) (x₀x₁/‖x‖² − μθ/(λ + μ), x₁²/‖x‖² − ((λ + 2μ)/(λ + μ)) log ‖x‖)`. -/
def flamant (lam μ P : ℝ) (x : EuclideanSpace ℝ (Fin 2)) : EuclideanSpace ℝ (Fin 2) :=
  (P / (2 * π * μ)) • WithLp.toLp 2
    ![x 0 * x 1 / ‖x‖ ^ 2 - μ / (lam + μ) * (2 * arctan (x 0 / (‖x‖ + x 1))),
      x 1 ^ 2 / ‖x‖ ^ 2 - (lam + 2 * μ) / (lam + μ) * log ‖x‖]

/-- 2.3 Flamant's problem. Flamant's displacement is smooth off the closed negative `x₁`-axis,
solves the plane Navier equations in the open half-plane, its stress on the closed half-plane
minus the origin is Flamant's radial distribution `σᵢⱼ = −(2P/π) x₁ xᵢ xⱼ/‖x‖⁴` (so the boundary
line is traction-free off the origin), and every line `x₁ = c > 0` transmits the force `−P e₁`. -/
theorem flamant_solution {lam μ : ℝ} (hμ : μ ≠ 0) (hlμ : lam + μ ≠ 0) (P : ℝ) :
    ContDiffOn ℝ ∞ (flamant lam μ P) {x | 0 < ‖x‖ + x 1} ∧
      (∀ x : EuclideanSpace ℝ (Fin 2), 0 < x 1 → ∀ i,
        lameOperator lam μ (flamant lam μ P) x i = 0) ∧
      (∀ x : EuclideanSpace ℝ (Fin 2), x ≠ 0 → 0 ≤ x 1 → ∀ i j,
        stress lam μ (flamant lam μ P) x i j = -(2 * P / π) * x 1 * x i * x j / ‖x‖ ^ 4) ∧
      ∀ c : ℝ, 0 < c → ∀ i,
        Integrable (fun t ↦ stress lam μ (flamant lam μ P) (liftPoint₂ t c) i 1) ∧
          ∫ t, stress lam μ (flamant lam μ P) (liftPoint₂ t c) i 1 = if i = 1 then -P else 0 :=
  sorry

/-! ## Layer 3: distributed pressure -/

/-- 3.1 The compliance `θ = (λ + 2μ)/(4πμ(λ + μ))`, which is `(1 − ν²)/(πE)` in terms of Young's
modulus `E` and Poisson's ratio `ν`. -/
def contactCompliance (lam μ : ℝ) : ℝ :=
  (lam + 2 * μ) / (4 * π * μ * (lam + μ))

/-- 3.1 The surface potential `∫ p(y)/‖x − y‖ dy` of a density `p` on the boundary plane. -/
def surfacePotential (p : EuclideanSpace ℝ (Fin 2) → ℝ) (x : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  ∫ y, p y / ‖x - y‖

/-- 3.1 The displacement `∫ p(y) u_B(x − (y, 0)) dy` of the half-space under the normal pressure
`p` on its boundary, `u_B` Boussinesq's displacement for a unit load. -/
def pressureDisplacement (lam μ : ℝ) (p : EuclideanSpace ℝ (Fin 2) → ℝ)
    (x : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  ∫ y, p y • boussinesq lam μ 1 (x - liftPoint y 0)

/-- 3.1 The half-space under a distributed pressure. For a bounded measurable pressure `p` with
compact support, `pressureDisplacement` is smooth and solves the Navier equations in the open
half-space; its traction `σ e₂` tends to `−p(x') e₂` at every boundary point `x'` where `p` is
continuous; its normal component tends to `θ ∫ p(y)/‖x' − y‖ dy` at every boundary point; and it
is `O(1/‖x‖)` at infinity. -/
theorem pressureDisplacement_solution {lam μ : ℝ} (hμ : μ ≠ 0) (hlμ : lam + μ ≠ 0)
    {p : EuclideanSpace ℝ (Fin 2) → ℝ} (hp : Measurable p) (hpb : ∃ C, ∀ y, |p y| ≤ C)
    (hpc : HasCompactSupport p) :
    ContDiffOn ℝ ∞ (pressureDisplacement lam μ p) {x | 0 < x 2} ∧
      (∀ x : EuclideanSpace ℝ (Fin 3), 0 < x 2 → ∀ i,
        lameOperator lam μ (pressureDisplacement lam μ p) x i = 0) ∧
      (∀ x' : EuclideanSpace ℝ (Fin 2), ContinuousAt p x' → ∀ i,
        Tendsto (fun x ↦ stress lam μ (pressureDisplacement lam μ p) x i 2)
          (𝓝[{x | 0 < x 2}] liftPoint x' 0) (𝓝 (if i = 2 then -p x' else 0))) ∧
      (∀ x' : EuclideanSpace ℝ (Fin 2),
        Tendsto (fun x ↦ pressureDisplacement lam μ p x 2)
          (𝓝[{x | 0 < x 2}] liftPoint x' 0)
          (𝓝 (contactCompliance lam μ * surfacePotential p x'))) ∧
      ∃ C ρ : ℝ, ∀ x : EuclideanSpace ℝ (Fin 3), 0 < x 2 → ρ ≤ ‖x‖ →
        ‖x‖ * ‖pressureDisplacement lam μ p x‖ ≤ C := sorry

/-! ## Layer 4: Hertz contact -/

/-- 4.1 Hertz's profile `√(1 − y₀²/a₀² − y₁²/a₁²)` on the ellipse with semi-axes `a₀, a₁`; since
`Real.sqrt` vanishes on negative numbers, it is `0` outside the ellipse. -/
def hertzProfile (a₀ a₁ : ℝ) (y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  √(1 - y 0 ^ 2 / a₀ ^ 2 - y 1 ^ 2 / a₁ ^ 2)

/-- 4.1 Hertz's identity: on the closed ellipse with semi-axes `a₀, a₁ > 0`, the surface
potential of Hertz's profile is the quadratic
`π a₀ a₁ (R_F(a₀², a₁², 0) − (R_D(0, a₁², a₀²) x₀² + R_D(0, a₀², a₁²) x₁²)/3)`. -/
theorem surfacePotential_hertzProfile {a₀ a₁ : ℝ} (h₀ : 0 < a₀) (h₁ : 0 < a₁)
    {x : EuclideanSpace ℝ (Fin 2)} (hx : x 0 ^ 2 / a₀ ^ 2 + x 1 ^ 2 / a₁ ^ 2 ≤ 1) :
    surfacePotential (hertzProfile a₀ a₁) x =
      π * a₀ * a₁ * ((Complex.carlsonRF ((a₀ ^ 2 : ℝ) : ℂ) ((a₁ ^ 2 : ℝ) : ℂ) 0).re -
        ((Complex.carlsonRD 0 ((a₁ ^ 2 : ℝ) : ℂ) ((a₀ ^ 2 : ℝ) : ℂ)).re * x 0 ^ 2 +
          (Complex.carlsonRD 0 ((a₀ ^ 2 : ℝ) : ℂ) ((a₁ ^ 2 : ℝ) : ℂ)).re * x 1 ^ 2) / 3) :=
  sorry

/-- 4.2 Hertz's contact law. For a disc of radius `a > 0`, the pressure `p₀ √(1 − ‖y‖²/a²)`
carries the load `F` and makes `θ` times its surface potential equal to `δ − ‖x‖²/(2R)` on the
closed disc exactly when `a³ = 3πθFR/4`, `p₀ = 3F/(2πa²)` and `δ = a²/R`. -/
theorem hertz_contact_iff {θ R F a p₀ δ : ℝ} (hR : R ≠ 0) (ha : 0 < a) :
    ((∫ y, p₀ * hertzProfile a a y) = F ∧
        ∀ x : EuclideanSpace ℝ (Fin 2), ‖x‖ ≤ a →
          θ * surfacePotential (fun y ↦ p₀ * hertzProfile a a y) x = δ - ‖x‖ ^ 2 / (2 * R)) ↔
      a ^ 3 = 3 * π * θ * F * R / 4 ∧ p₀ = 3 * F / (2 * π * a ^ 2) ∧ δ = a ^ 2 / R := sorry

/-- 4.3 The flat-punch profile `(a² − ‖y‖²)^(−1/2)` on the open disc of radius `a`,
`0` outside. -/
def flatPunchProfile (a : ℝ) (y : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) a).indicator (fun y ↦ (√(a ^ 2 - ‖y‖ ^ 2))⁻¹) y

/-- 4.3 The rigid flat punch: the profile has total `2πa`, and its surface potential is the
constant `π²` on the open disc. -/
theorem flatPunch_surfacePotential {a : ℝ} (ha : 0 < a) :
    (∫ y, flatPunchProfile a y) = 2 * π * a ∧
      ∀ x : EuclideanSpace ℝ (Fin 2), ‖x‖ < a → surfacePotential (flatPunchProfile a) x = π ^ 2 :=
  sorry

/-- 4.4 Hertz's theory of impact. If the approach `α` solves `α'' = −k max(α, 0)^(3/2)` with
`α(0) = 0`, `α'(0) = v > 0`, then contact lasts until the first `T > 0` with `α(T) = 0`; there
`α'(T) = −v`, the largest approach is `α₁ = (5v²/(4k))^(2/5)`, reached at `T/2`, and
`T = (2α₁/v) ∫₀¹ (1 − s^(5/2))^(−1/2) ds`. -/
theorem hertz_impact {k v : ℝ} (hk : 0 < k) (hv : 0 < v) {α α' : ℝ → ℝ}
    (hα : ∀ t, HasDerivAt α (α' t) t)
    (hα' : ∀ t, HasDerivAt α' (-(k * (max (α t) 0) ^ (3 / 2 : ℝ))) t)
    (h0 : α 0 = 0) (h0' : α' 0 = v) :
    ∃ T : ℝ, 0 < T ∧ α T = 0 ∧ α' T = -v ∧ (∀ t ∈ Ioo 0 T, 0 < α t) ∧
      α (T / 2) = (5 * v ^ 2 / (4 * k)) ^ (2 / 5 : ℝ) ∧
      (∀ t ∈ Icc 0 T, α t ≤ (5 * v ^ 2 / (4 * k)) ^ (2 / 5 : ℝ)) ∧
      T = 2 * (5 * v ^ 2 / (4 * k)) ^ (2 / 5 : ℝ) / v *
        ∫ s in (0 : ℝ)..1, (√(1 - s ^ (5 / 2 : ℝ)))⁻¹ := sorry

end TauCetiRoadmap.HalfSpaceElasticityAndHertzContact
