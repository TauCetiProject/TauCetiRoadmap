import Mathlib
import TauCeti.Geometry.Symplectic.Hamiltonian.CentralForce.Radial
import TauCeti.Geometry.Symplectic.Hamiltonian.CentralForce.RadialAction

/-!
# Bertrand's theorem and the Kepler problem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need; every definition has a real body and is copied verbatim from the roadmap
that owns it.

A particle of mass `m` moves in a central potential `U : ℝ → ℝ` on the phase space `V × V` of a
finite-dimensional real inner product space, with Tau Ceti's Hamiltonian
`TauCeti.centralForceHamiltonian m U`, its Hamiltonian vector field for
`TauCeti.stdSymplecticForm`, the angular momentum `TauCeti.angularMomentum u w` in the plane of an
orthonormal pair, the radial momentum `TauCeti.radialMomentum` and the Runge–Lenz vector
`TauCeti.rungeLenz m κ` of the Kepler potential `fun r ↦ -κ / r`. The radial motion at angular
momentum `ℓ` is the one-dimensional system `TauCeti.centralForceHamiltonian m
(TauCeti.effectivePotential m ℓ U)` on `ℝ × ℝ`, and the polar angle swept between two turning
radii is Tau Ceti's `TauCeti.apsidalAngle m U ℓ E r₁ r₂`. The force law enters through `deriv U`
and `deriv (deriv U)`; the quantity `3 + r U''(r) / U'(r)` of the classical theory is written
`3 * deriv U r + r * deriv (deriv U) r` with the denominator cleared where its sign is all that
matters.

Copied verbatim: `forwardSolutions` and `IsLyapunovStable` from LyapunovStabilityOfODEs, and the
real Bessel function `Real.besselJ` from SpecialFunctionsBessel.
-/

noncomputable section

open Set Filter Topology
open scoped InnerProductSpace Real

namespace TauCetiRoadmap.BertrandsTheoremAndTheKeplerProblem

open TauCeti

/-! ## Definitions copied verbatim from LyapunovStabilityOfODEs -/

section CopiedFromLyapunovStabilityOfODEs

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 1.2 (copied verbatim from LyapunovStabilityOfODEs 1.1): the forward solutions of `x' = f x`
from `x`: curves `γ` with `γ 0 = x` whose derivative within `[0, ∞)` at every `t ≥ 0` is
`f (γ t)`. -/
def forwardSolutions (f : E → E) (x : E) : Set (ℝ → E) :=
  {γ | γ 0 = x ∧ IsIntegralCurveOn γ (fun _ ↦ f) (Ici 0)}

/-- 1.2 (copied verbatim from LyapunovStabilityOfODEs 1.2): `x₀` is Lyapunov stable for
`x' = f x`: for every `ε > 0` there is `δ > 0` such that from every point within `δ` of `x₀` there
is a forward solution, and every forward solution from such a point stays within `ε` of `x₀` for
all `t ≥ 0`. -/
def IsLyapunovStable (f : E → E) (x₀ : E) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, dist x x₀ < δ →
    (forwardSolutions f x).Nonempty ∧
      ∀ γ ∈ forwardSolutions f x, ∀ t, 0 ≤ t → dist (γ t) x₀ < ε

end CopiedFromLyapunovStabilityOfODEs

/-! ## Definition copied verbatim from SpecialFunctionsBessel -/

namespace Real

/-- 3.4 (copied verbatim from SpecialFunctionsBessel, Conventions): `J_ν(x)` for real `ν`, `x`:
the real part of the complex value. -/
def besselJ (ν x : ℝ) : ℝ := (Complex.besselJ ν x).re

end Real

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-! ## Layer 1: orbits near a circular orbit -/

/-- 1.1 **The apsidal angle of near-circular orbits.** Let `m > 0`, let `U` be `C²` near `r₀ > 0`,
and let `r₀` be a circular radius for the angular momentum `ℓ`, `U'(r₀) = ℓ² / (m r₀³)`, with
`3 U'(r₀) + r₀ U''(r₀) > 0`. Then the apsidal angle between turning radii `r₁ < r₂` close to
`r₀` tends to `π sign ℓ / √(3 + r₀ U''(r₀) / U'(r₀))`. -/
theorem abs_apsidalAngle_sub_lt_of_near_circular {m ℓ r₀ : ℝ} {U : ℝ → ℝ} (hm : 0 < m)
    (hr₀ : 0 < r₀) (hU : ContDiffAt ℝ 2 U r₀)
    (hcirc : deriv U r₀ = ℓ ^ 2 / (m * r₀ ^ 3))
    (hstab : 0 < 3 * deriv U r₀ + r₀ * deriv (deriv U) r₀) :
    ∀ ε > 0, ∃ δ > 0, ∀ E r₁ r₂ : ℝ, r₀ - δ < r₁ → r₁ < r₂ → r₂ < r₀ + δ →
      effectivePotential m ℓ U r₁ = E → effectivePotential m ℓ U r₂ = E →
      |apsidalAngle m U ℓ E r₁ r₂ -
          π * SignType.sign ℓ / √(3 + r₀ * deriv (deriv U) r₀ / deriv U r₀)| < ε := by
  sorry

/-- 1.2 **Circular orbits at a maximum of the effective potential are unstable.** Let `m > 0`, let
`U` be `C²` near `r₀ > 0`, let `U'(r₀) = ℓ² / (m r₀³)`, and let `3 U'(r₀) + r₀ U''(r₀) < 0`. Then
the equilibrium `(r₀, 0)` of the radial motion at angular momentum `ℓ` is not Lyapunov stable. -/
theorem not_isLyapunovStable_of_circular {m ℓ r₀ : ℝ} {U : ℝ → ℝ} (hm : 0 < m) (hr₀ : 0 < r₀)
    (hU : ContDiffAt ℝ 2 U r₀) (hcirc : deriv U r₀ = ℓ ^ 2 / (m * r₀ ^ 3))
    (hunst : 3 * deriv U r₀ + r₀ * deriv (deriv U) r₀ < 0) :
    ¬ IsLyapunovStable ((stdSymplecticForm (V := ℝ)).hamiltonianVectorField
      (centralForceHamiltonian m (effectivePotential m ℓ U))) (r₀, 0) := by
  sorry

/-- 1.3 **Newton's theorem of revolving orbits.** Let `m ≠ 0` and let `γ = (q, p)` be a motion in
the potential `U` on a preconnected open set `s` of times, avoiding the collision set, in the
plane of an orthonormal pair `u, w`, with `q = ‖q‖ (cos θ u + sin θ w)` for a continuous angle
`θ`, and let `ℓ` be its angular momentum. For every real `k`, the curve with the same radius and
radial momentum, the angle `k θ` and the angular momentum `k ℓ` is a motion in the potential
`U(r) + (1 - k²) ℓ² / (2 m r²)`. -/
theorem hasDerivAt_revolvingOrbit {m k ℓ : ℝ} (hm : m ≠ 0) {U : ℝ → ℝ} {u w : V}
    (hu : ‖u‖ = 1) (hw : ‖w‖ = 1) (huw : ⟪u, w⟫_ℝ = 0) {γ : ℝ → V × V} {θ : ℝ → ℝ} {s : Set ℝ}
    (hs : IsOpen s) (hs' : IsPreconnected s)
    (hγ : ∀ t ∈ s, HasDerivAt γ
      ((stdSymplecticForm (V := V)).hamiltonianVectorField (centralForceHamiltonian m U) (γ t)) t)
    (hq : ∀ t ∈ s, (γ t).1 ≠ 0) (hU : ∀ t ∈ s, DifferentiableAt ℝ U ‖(γ t).1‖)
    (hθ : ContinuousOn θ s)
    (hpolar : ∀ t ∈ s, (γ t).1 = ‖(γ t).1‖ • (Real.cos (θ t) • u + Real.sin (θ t) • w))
    {t₀ : ℝ} (ht₀ : t₀ ∈ s) (hℓ : angularMomentum u w (γ t₀) = ℓ) :
    ∀ t ∈ s, HasDerivAt
      (fun t ↦ (‖(γ t).1‖ • (Real.cos (k * θ t) • u + Real.sin (k * θ t) • w),
        radialMomentum (γ t) • (Real.cos (k * θ t) • u + Real.sin (k * θ t) • w) +
          (k * ℓ / ‖(γ t).1‖) • (-Real.sin (k * θ t) • u + Real.cos (k * θ t) • w)))
      ((stdSymplecticForm (V := V)).hamiltonianVectorField
        (centralForceHamiltonian m fun r ↦ U r + (1 - k ^ 2) * ℓ ^ 2 / (2 * m * r ^ 2))
        (‖(γ t).1‖ • (Real.cos (k * θ t) • u + Real.sin (k * θ t) • w),
          radialMomentum (γ t) • (Real.cos (k * θ t) • u + Real.sin (k * θ t) • w) +
            (k * ℓ / ‖(γ t).1‖) • (-Real.sin (k * θ t) • u + Real.cos (k * θ t) • w))) t := by
  sorry

/-! ## Layer 2: Bertrand's theorem -/

/-- 2.1 **Bertrand's theorem.** Let `m > 0` and let `U` be `C²` on `(0, ∞)`, attractive
(`U' > 0`), with every circular orbit at a strict minimum of the effective potential
(`3 U' + r U'' > 0`). If every bounded noncircular radial motion has an apsidal angle that is a
rational multiple of `π`, then `U` is, up to an additive constant, `a r²` with `a > 0` or `-k / r`
with `k > 0`. -/
theorem bertrand {m : ℝ} (hm : 0 < m) {U : ℝ → ℝ} (hU : ContDiffOn ℝ 2 U (Ioi 0))
    (hatt : ∀ r, 0 < r → 0 < deriv U r)
    (hstab : ∀ r, 0 < r → 0 < 3 * deriv U r + r * deriv (deriv U) r)
    (hclosed : ∀ ℓ E r₁ r₂ : ℝ, 0 < r₁ → r₁ < r₂ →
      effectivePotential m ℓ U r₁ = E → effectivePotential m ℓ U r₂ = E →
      (∀ r ∈ Ioo r₁ r₂, effectivePotential m ℓ U r < E) →
      ∃ a : ℚ, apsidalAngle m U ℓ E r₁ r₂ = a * π) :
    (∃ a > 0, ∃ c : ℝ, ∀ r, 0 < r → U r = a * r ^ 2 + c) ∨
      (∃ k > 0, ∃ c : ℝ, ∀ r, 0 < r → U r = -k / r + c) := by
  sorry

/-! ## Layer 3: the Kepler problem -/

/-- 3.1 **Hamilton's hodograph.** Let `m, κ > 0` and let `γ` be a Kepler motion in the plane of an
orthonormal basis `b`, defined at all times and avoiding the collision set, with angular
momentum `L`, Runge–Lenz vector `A` and energy `H` at time `0` (these hypotheses force
`L ≠ 0`). The momenta it takes are exactly the points `p` of the circle of centre
`L⁻¹ (A₀ b₁ - A₁ b₀)`, with `Aᵢ = ⟪A, bᵢ⟫`, and radius `m κ / |L|` that satisfy
`‖p‖² > 2 m H`. -/
theorem range_snd_eq_hodograph {m κ : ℝ} (hm : 0 < m) (hκ : 0 < κ)
    (b : OrthonormalBasis (Fin 2) ℝ V) {γ : ℝ → V × V}
    (hγ : ∀ t, HasDerivAt γ ((stdSymplecticForm (V := V)).hamiltonianVectorField
      (centralForceHamiltonian m fun r ↦ -κ / r) (γ t)) t)
    (hq : ∀ t, (γ t).1 ≠ 0) :
    range (fun t ↦ (γ t).2) =
      {p | ‖p - (angularMomentum (b 0) (b 1) (γ 0))⁻¹ •
          (⟪rungeLenz m κ (γ 0), b 0⟫_ℝ • b 1 - ⟪rungeLenz m κ (γ 0), b 1⟫_ℝ • b 0)‖ =
            m * κ / |angularMomentum (b 0) (b 1) (γ 0)| ∧
        2 * m * centralForceHamiltonian m (fun r ↦ -κ / r) (γ 0) < ‖p‖ ^ 2} := by
  sorry

/-- 3.2 **Euler's parabolic time formula.** Let `m, κ > 0` and let `γ` be a Kepler motion of zero
energy, defined at all times and avoiding the collision set. For `t₁ ≤ t₂`, with
`r₁ + r₂ = ‖q(t₁)‖ + ‖q(t₂)‖` and chord `c = ‖q(t₂) - q(t₁)‖`,
`6 √(κ / m) (t₂ - t₁) = (r₁ + r₂ + c)^(3/2) ∓ (r₁ + r₂ - c)^(3/2)`, with `-` when the origin is not
in the convex hull of the arc and `+` when it is. -/
theorem euler_parabolic {m κ : ℝ} (hm : 0 < m) (hκ : 0 < κ) {γ : ℝ → V × V}
    (hγ : ∀ t, HasDerivAt γ ((stdSymplecticForm (V := V)).hamiltonianVectorField
      (centralForceHamiltonian m fun r ↦ -κ / r) (γ t)) t)
    (hq : ∀ t, (γ t).1 ≠ 0) (hH : centralForceHamiltonian m (fun r ↦ -κ / r) (γ 0) = 0)
    {t₁ t₂ : ℝ} (ht : t₁ ≤ t₂) :
    ((0 : V) ∉ convexHull ℝ ((fun t ↦ (γ t).1) '' Icc t₁ t₂) →
      6 * √(κ / m) * (t₂ - t₁) =
        (‖(γ t₁).1‖ + ‖(γ t₂).1‖ + ‖(γ t₂).1 - (γ t₁).1‖) ^ (3 / 2 : ℝ) -
          (‖(γ t₁).1‖ + ‖(γ t₂).1‖ - ‖(γ t₂).1 - (γ t₁).1‖) ^ (3 / 2 : ℝ)) ∧
    ((0 : V) ∈ convexHull ℝ ((fun t ↦ (γ t).1) '' Icc t₁ t₂) →
      6 * √(κ / m) * (t₂ - t₁) =
        (‖(γ t₁).1‖ + ‖(γ t₂).1‖ + ‖(γ t₂).1 - (γ t₁).1‖) ^ (3 / 2 : ℝ) +
          (‖(γ t₁).1‖ + ‖(γ t₂).1‖ - ‖(γ t₂).1 - (γ t₁).1‖) ^ (3 / 2 : ℝ)) := by
  sorry

/-- 3.3 **Lambert's theorem.** Let `m, κ > 0`, and let `s ↦ (γ_s, τ_s)`, `s ∈ I` preconnected, be a
family of Kepler arcs: `γ_s` a Kepler motion defined at all times and avoiding the collision set,
followed from time `0` to time `τ_s`, with `τ` continuous on `I`. If the chord
`‖q_s(τ_s) - q_s(0)‖`, the sum of radii `‖q_s(0)‖ + ‖q_s(τ_s)‖` and the energy are the same for
all `s ∈ I`, then so is the duration. -/
theorem lambert {m κ : ℝ} (hm : 0 < m) (hκ : 0 < κ) {I : Set ℝ} (hI : IsPreconnected I)
    {γ : ℝ → ℝ → V × V} {τ : ℝ → ℝ}
    (hγ : ∀ s ∈ I, ∀ t, HasDerivAt (γ s) ((stdSymplecticForm (V := V)).hamiltonianVectorField
      (centralForceHamiltonian m fun r ↦ -κ / r) (γ s t)) t)
    (hq : ∀ s ∈ I, ∀ t, (γ s t).1 ≠ 0)
    (hτc : ContinuousOn τ I)
    {c ρ h : ℝ} (hc : ∀ s ∈ I, ‖(γ s (τ s)).1 - (γ s 0).1‖ = c)
    (hρ : ∀ s ∈ I, ‖(γ s 0).1‖ + ‖(γ s (τ s)).1‖ = ρ)
    (hh : ∀ s ∈ I, centralForceHamiltonian m (fun r ↦ -κ / r) (γ s 0) = h) :
    ∀ s ∈ I, ∀ s' ∈ I, τ s = τ s' := by
  sorry

/-- 3.4 **Bessel's series for the eccentric anomaly.** For `|e| < 1` and a solution `E` of
Kepler's equation `E - e sin E = M`,
`E - M = Σ_{n ≥ 1} (2 / n) J_n(n e) sin (n M)`. -/
theorem hasSum_besselJ_eccentricAnomaly {e : ℝ} (he : |e| < 1) {M E : ℝ}
    (hE : E - e * Real.sin E = M) :
    HasSum (fun n : ℕ ↦ 2 / ((n : ℝ) + 1) * Real.besselJ ((n : ℝ) + 1) (((n : ℝ) + 1) * e) *
      Real.sin (((n : ℝ) + 1) * M)) (E - M) := by
  sorry

end TauCetiRoadmap.BertrandsTheoremAndTheKeplerProblem
