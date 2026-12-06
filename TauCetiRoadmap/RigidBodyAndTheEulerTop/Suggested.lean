import Mathlib
import TauCeti.Analysis.SpecialFunctions.JacobiElliptic.Basic

/-!
# The rigid body and the Euler top: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions they
need; every definition has a real body.

A rigid body turns about a fixed point. In body principal axes its moments of inertia are
`I : Fin 3 → ℝ`, its angular velocity is `ω : Fin 3 → ℝ`, and the upward unit vertical, seen
from the body, is `γ : Fin 3 → ℝ`. Gravity enters through `c = M g χ`, with `χ` the position of
the centre of mass. The state of the heavy body is the pair `(ω, γ)`. Vectors are Mathlib's
`Fin 3 → ℝ` with `crossProduct`; `I * ω` is the pointwise product, the angular momentum.

The definitions `forwardSolutions` and `IsLyapunovStable` of Section 2.0 are copied verbatim
from LyapunovStabilityOfODEs, Section 1.1 and 1.2.
-/

noncomputable section

open Filter Topology Metric Set

namespace TauCetiRoadmap.RigidBodyAndTheEulerTop

/-! ## Layer 1: the Euler–Poisson equations -/

/-- 1.1 The Euler–Poisson vector field of a heavy rigid body with a fixed point, in body
principal axes with moments `I`: `I ω' = (I ω) × ω + γ × c` and `γ' = γ × ω`. -/
def eulerPoissonField (I c : Fin 3 → ℝ) (x : (Fin 3 → ℝ) × (Fin 3 → ℝ)) :
    (Fin 3 → ℝ) × (Fin 3 → ℝ) :=
  (fun i ↦ (crossProduct (I * x.1) x.1 i + crossProduct x.2 c i) / I i, crossProduct x.2 x.1)

/-- 1.1 The kinetic energy `½ ∑ I i ω i²`. -/
def rotationalEnergy (I ω : Fin 3 → ℝ) : ℝ := (∑ i, I i * ω i ^ 2) / 2

/-- 3.1 The squared length `∑ (I i ω i)²` of the angular momentum. -/
def angularMomentumSq (I ω : Fin 3 → ℝ) : ℝ := ∑ i, (I i * ω i) ^ 2

/-- 1.1 The energy of the heavy body: kinetic energy plus the potential `⟪c, γ⟫`. -/
def heavyTopEnergy (I c : Fin 3 → ℝ) (x : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : ℝ :=
  rotationalEnergy I x.1 + ∑ i, c i * x.2 i

/-- 1.1 The vertical component `⟪I ω, γ⟫` of the angular momentum (the area integral). -/
def verticalMomentum (I : Fin 3 → ℝ) (x : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : ℝ :=
  ∑ i, I i * x.1 i * x.2 i

/-- 1.1 **Well-posedness and the classical integrals.** For positive moments and every `c`, the
Euler–Poisson equations have exactly one solution on all of `ℝ` through each initial state, and
along every solution on `ℝ` the energy, the vertical momentum and `|γ|²` are constant. -/
theorem existsUnique_eulerPoisson {I c : Fin 3 → ℝ} (hI : ∀ i, 0 < I i)
    (x₀ : (Fin 3 → ℝ) × (Fin 3 → ℝ)) :
    (∃! x : ℝ → (Fin 3 → ℝ) × (Fin 3 → ℝ),
        x 0 = x₀ ∧ ∀ t, HasDerivAt x (eulerPoissonField I c (x t)) t) ∧
      ∀ x : ℝ → (Fin 3 → ℝ) × (Fin 3 → ℝ),
        (∀ t, HasDerivAt x (eulerPoissonField I c (x t)) t) → ∀ t,
          heavyTopEnergy I c (x t) = heavyTopEnergy I c (x 0) ∧
          verticalMomentum I (x t) = verticalMomentum I (x 0) ∧
          ∑ i, (x t).2 i ^ 2 = ∑ i, (x 0).2 i ^ 2 := by
  sorry

/-- 1.2 Kovalevskaya's quantity `|(ω₀ + iω₁)² − (c₀/C)(γ₀ + iγ₁)|²`, written out in real
form. -/
def kovalevskayaIntegral (C c₀ : ℝ) (x : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : ℝ :=
  (x.1 0 ^ 2 - x.1 1 ^ 2 - c₀ / C * x.2 0) ^ 2 + (2 * x.1 0 * x.1 1 - c₀ / C * x.2 1) ^ 2

/-- 1.2 **Kovalevskaya's integral.** For the Kovalevskaya top (moments `2C, 2C, C`, centre of
mass in the equatorial plane on the first axis) Kovalevskaya's quantity is constant along every
solution on `ℝ`. -/
theorem kovalevskayaIntegral_eq {C c₀ : ℝ} (hC : 0 < C) {x : ℝ → (Fin 3 → ℝ) × (Fin 3 → ℝ)}
    (hx : ∀ t, HasDerivAt x (eulerPoissonField ![2 * C, 2 * C, C] ![c₀, 0, 0] (x t)) t) (t : ℝ) :
    kovalevskayaIntegral C c₀ (x t) = kovalevskayaIntegral C c₀ (x 0) := by
  sorry

/-! ## Layer 2: stability of steady rotations -/

section CopiedFromLyapunovStabilityOfODEs

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 2.0 (copied verbatim from LyapunovStabilityOfODEs 1.1) The forward solutions of
`x' = f x` from `x`: curves `γ` with `γ 0 = x` whose derivative within `[0, ∞)` at every
`t ≥ 0` is `f (γ t)`. -/
def forwardSolutions (f : E → E) (x : E) : Set (ℝ → E) :=
  {γ | γ 0 = x ∧ IsIntegralCurveOn γ (fun _ ↦ f) (Ici 0)}

/-- 2.0 (copied verbatim from LyapunovStabilityOfODEs 1.2) `x₀` is Lyapunov stable for
`x' = f x`: for every `ε > 0` there is `δ > 0` such that from every point within `δ` of `x₀`
there is a forward solution, and every forward solution from such a point stays within `ε` of
`x₀` for all `t ≥ 0`. -/
def IsLyapunovStable (f : E → E) (x₀ : E) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, dist x x₀ < δ →
    (forwardSolutions f x).Nonempty ∧
      ∀ γ ∈ forwardSolutions f x, ∀ t, 0 ≤ t → dist (γ t) x₀ < ε

end CopiedFromLyapunovStabilityOfODEs

/-- 2.1 Euler's equations of the free rigid body, `I ω' = (I ω) × ω`, solved for `ω'`. -/
def eulerField (I ω : Fin 3 → ℝ) : Fin 3 → ℝ :=
  fun i ↦ crossProduct (I * ω) ω i / I i

/-- 2.1 **Rotation about the major or the minor axis is stable.** If the moment `I i` is strictly
larger than the other two, or strictly smaller than the other two, then the steady rotation
`Ω eᵢ` is Lyapunov stable, for every `Ω`. -/
theorem isLyapunovStable_eulerField_of_extreme {I : Fin 3 → ℝ} (hI : ∀ i, 0 < I i) {i : Fin 3}
    (hi : (∀ j, j ≠ i → I j < I i) ∨ (∀ j, j ≠ i → I i < I j)) (Ω : ℝ) :
    IsLyapunovStable (eulerField I) (Pi.single i Ω) := by
  sorry

/-- 2.2 **Rotation about the middle axis is unstable.** If `I j < I i < I l` and `Ω ≠ 0`, the
linearization at `Ω eᵢ` has the positive eigenvalue `|Ω| √((I l − I i)(I i − I j)/(I j I l))`,
and the steady rotation `Ω eᵢ` is not Lyapunov stable. -/
theorem not_isLyapunovStable_eulerField_of_middle {I : Fin 3 → ℝ} (hI : ∀ i, 0 < I i)
    {i j l : Fin 3} (hji : I j < I i) (hil : I i < I l) {Ω : ℝ} (hΩ : Ω ≠ 0) :
    (∃ v : Fin 3 → ℝ, v ≠ 0 ∧ fderiv ℝ (eulerField I) (Pi.single i Ω) v =
        (|Ω| * √((I l - I i) * (I i - I j) / (I j * I l))) • v) ∧
      ¬ IsLyapunovStable (eulerField I) (Pi.single i Ω) := by
  sorry

/-- 2.3 **Steady rotations about an axis of a repeated moment.** For positive moments, `Ω ≠ 0`
and `I i = I j` for some `j ≠ i`, the steady rotation `Ω eᵢ` is Lyapunov stable exactly when
all three moments are equal. -/
theorem isLyapunovStable_eulerField_iff_of_eq {I : Fin 3 → ℝ} (hI : ∀ i, 0 < I i) {i j : Fin 3}
    (hji : j ≠ i) (hIji : I j = I i) {Ω : ℝ} (hΩ : Ω ≠ 0) :
    IsLyapunovStable (eulerField I) (Pi.single i Ω) ↔ ∀ l, I l = I i := by
  sorry

/-! ## Layer 3: the explicit solution -/

/-- 3.1 The squared modulus `k² = (I₁ − I₂)(2h I₀ − m)/((I₀ − I₁)(m − 2h I₂))` of the solution
with energy `h` and squared angular momentum `m`. -/
def eulerModulusSq (I : Fin 3 → ℝ) (h m : ℝ) : ℝ :=
  (I 1 - I 2) * (2 * h * I 0 - m) / ((I 0 - I 1) * (m - 2 * h * I 2))

/-- 3.1 The time scale `√((I₀ − I₁)(m − 2h I₂)/(I₀ I₁ I₂))`. -/
def eulerRate (I : Fin 3 → ℝ) (h m : ℝ) : ℝ :=
  √((I 0 - I 1) * (m - 2 * h * I 2) / (I 0 * I 1 * I 2))

/-- 3.1 Jacobi's solution of Euler's equations with energy `h`, squared angular momentum `m`
and sign `s`: `ω = (s a₀ dn(r t, k), −s a₁ sn(r t, k), a₂ cn(r t, k))`. -/
def eulerJacobi (I : Fin 3 → ℝ) (h m s t : ℝ) : Fin 3 → ℝ :=
  ![s * √((m - 2 * h * I 2) / (I 0 * (I 0 - I 2))) *
      TauCeti.Real.jacobiDn (√(eulerModulusSq I h m)) (eulerRate I h m * t),
    -(s * √((2 * h * I 0 - m) / (I 1 * (I 0 - I 1))) *
      TauCeti.Real.jacobiSn (√(eulerModulusSq I h m)) (eulerRate I h m * t)),
    √((2 * h * I 0 - m) / (I 2 * (I 0 - I 2))) *
      TauCeti.Real.jacobiCn (√(eulerModulusSq I h m)) (eulerRate I h m * t)]

/-- 3.1 The period `4 K(k)/r` of Jacobi's solution. -/
def eulerPeriod (I : Fin 3 → ℝ) (h m : ℝ) : ℝ :=
  4 * TauCeti.Real.legendreK (√(eulerModulusSq I h m)) / eulerRate I h m

/-- 3.1 **Jacobi's solution.** Let `0 < I₂ < I₁ < I₀` and `2h I₁ < m < 2h I₀`. Then
`0 ≤ k² < 1`, and for `s = ±1` Jacobi's curve solves Euler's equations with energy `h` and
squared angular momentum `m`. -/
theorem eulerJacobi_solution {I : Fin 3 → ℝ} (h2 : 0 < I 2) (h21 : I 2 < I 1) (h10 : I 1 < I 0)
    {h m s : ℝ} (hm₁ : 2 * h * I 1 < m) (hm₀ : m < 2 * h * I 0) (hs : s = 1 ∨ s = -1) :
    0 ≤ eulerModulusSq I h m ∧ eulerModulusSq I h m < 1 ∧
      ∀ t, HasDerivAt (eulerJacobi I h m s) (eulerField I (eulerJacobi I h m s t)) t ∧
        rotationalEnergy I (eulerJacobi I h m s t) = h ∧
        angularMomentumSq I (eulerJacobi I h m s t) = m := by
  sorry

/-- 3.2 **Every rotating solution is Jacobi's, and periodic.** Let `0 < I₂ < I₁ < I₀` and let `γ`
solve Euler's equations on `ℝ`, with energy `h` and squared angular momentum `m`. If
`2h I₁ < m < 2h I₀`, then `γ` is a time shift of Jacobi's curve for a sign `s = ±1`, and has
least period `4K(k)/r`. If `2h I₂ < m < 2h I₁`, the same holds with the axes `0` and `2`
exchanged. -/
theorem eq_eulerJacobi {I : Fin 3 → ℝ} (h2 : 0 < I 2) (h21 : I 2 < I 1) (h10 : I 1 < I 0)
    {γ : ℝ → Fin 3 → ℝ} (hγ : ∀ t, HasDerivAt γ (eulerField I (γ t)) t) :
    let h := rotationalEnergy I (γ 0)
    let m := angularMomentumSq I (γ 0)
    (2 * h * I 1 < m → m < 2 * h * I 0 →
      (∃ s : ℝ, (s = 1 ∨ s = -1) ∧ ∃ t₀ : ℝ, ∀ t, γ t = eulerJacobi I h m s (t - t₀)) ∧
      0 < eulerPeriod I h m ∧ Function.Periodic γ (eulerPeriod I h m) ∧
      ∀ T, 0 < T → Function.Periodic γ T → eulerPeriod I h m ≤ T) ∧
    (2 * h * I 2 < m → m < 2 * h * I 1 →
      (∃ s : ℝ, (s = 1 ∨ s = -1) ∧ ∃ t₀ : ℝ, ∀ t,
        γ t = eulerJacobi (I ∘ Fin.rev) h m s (t - t₀) ∘ Fin.rev) ∧
      0 < eulerPeriod (I ∘ Fin.rev) h m ∧ Function.Periodic γ (eulerPeriod (I ∘ Fin.rev) h m) ∧
      ∀ T, 0 < T → Function.Periodic γ T → eulerPeriod (I ∘ Fin.rev) h m ≤ T) := by
  sorry

/-- 3.3 The separatrix solutions, on the level `m = 2h I₁`, with signs `s₀`, `s₂`. -/
def eulerSeparatrix (I : Fin 3 → ℝ) (h s₀ s₂ t : ℝ) : Fin 3 → ℝ :=
  ![s₀ * √(2 * h * (I 1 - I 2) / (I 0 * (I 0 - I 2))) /
      Real.cosh (√(2 * h * (I 0 - I 1) * (I 1 - I 2) / (I 0 * I 1 * I 2)) * t),
    -(s₀ * s₂) * √(2 * h / I 1) *
      Real.tanh (√(2 * h * (I 0 - I 1) * (I 1 - I 2) / (I 0 * I 1 * I 2)) * t),
    s₂ * √(2 * h * (I 0 - I 1) / (I 2 * (I 0 - I 2))) /
      Real.cosh (√(2 * h * (I 0 - I 1) * (I 1 - I 2) / (I 0 * I 1 * I 2)) * t)]

/-- 3.3 **The separatrix.** Let `0 < I₂ < I₁ < I₀` and let `γ` solve Euler's equations on `ℝ`
with `m = 2h I₁`, not a steady rotation about the middle axis. Then `γ` is a time shift of a
separatrix solution, and it runs from the steady rotation `(s₀ s₂) √(2h/I₁) e₁` at `t → −∞` to
the opposite rotation `−(s₀ s₂) √(2h/I₁) e₁` at `t → +∞`. -/
theorem eq_eulerSeparatrix {I : Fin 3 → ℝ} (h2 : 0 < I 2) (h21 : I 2 < I 1) (h10 : I 1 < I 0)
    {γ : ℝ → Fin 3 → ℝ} (hγ : ∀ t, HasDerivAt γ (eulerField I (γ t)) t)
    (hm : angularMomentumSq I (γ 0) = 2 * rotationalEnergy I (γ 0) * I 1)
    (hne : γ 0 0 ≠ 0 ∨ γ 0 2 ≠ 0) :
    ∃ s₀ s₂ : ℝ, (s₀ = 1 ∨ s₀ = -1) ∧ (s₂ = 1 ∨ s₂ = -1) ∧ ∃ t₀ : ℝ,
      (∀ t, γ t = eulerSeparatrix I (rotationalEnergy I (γ 0)) s₀ s₂ (t - t₀)) ∧
      Tendsto γ atBot
        (𝓝 ![0, s₀ * s₂ * √(2 * rotationalEnergy I (γ 0) / I 1), 0]) ∧
      Tendsto γ atTop
        (𝓝 ![0, -(s₀ * s₂) * √(2 * rotationalEnergy I (γ 0) / I 1), 0]) := by
  sorry

/-! ## Layer 4: the sleeping top -/

/-- 4.1 **The sleeping top is stable above the Maievski threshold.** For the Lagrange top with
moments `A, A, C` and gravity vector `(0, 0, a)`, the upright spinning state
`(Ω e₂, e₂)` is Lyapunov stable when `C² Ω² > 4 A a`. -/
theorem isLyapunovStable_sleepingTop {A C a Ω : ℝ} (hA : 0 < A) (hC : 0 < C)
    (h : 4 * A * a < C ^ 2 * Ω ^ 2) :
    IsLyapunovStable (eulerPoissonField ![A, A, C] ![0, 0, a])
      (Pi.single 2 Ω, Pi.single 2 1) := by
  sorry

/-- 4.2 **The sleeping top is unstable below the Maievski threshold.** Under the hypotheses of
4.1 with `C² Ω² < 4 A a`, the upright spinning state is not Lyapunov stable. -/
theorem not_isLyapunovStable_sleepingTop {A C a Ω : ℝ} (hA : 0 < A) (hC : 0 < C)
    (h : C ^ 2 * Ω ^ 2 < 4 * A * a) :
    ¬ IsLyapunovStable (eulerPoissonField ![A, A, C] ![0, 0, a])
      (Pi.single 2 Ω, Pi.single 2 1) := by
  sorry

end TauCetiRoadmap.RigidBodyAndTheEulerTop
