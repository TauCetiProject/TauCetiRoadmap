module

public import Mathlib
public import TauCeti.Analysis.SpecialFunctions.Airy.Real

/-!
# Turning points and uniform Airy expansions: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other headlines are
targets of the same standing, stated there in prose with their locators or proof routes, and are
not stated here: the envelope inequalities (§1.2), the transformed equation (§2.4), the uniform
form of the first approximation (§3.3), the asymptotics of the zeros (§4.3), the envelope form
of the expansions (§5.3) and the large-parameter connection formulas (§6.3), each a one-line
consequence of a stated theorem; and the expansion of integrals with two coalescing saddles
through the cubic normal form (§8.4), which is §8.3 after a change of variable along a general
contour, under hypotheses on that change of variable stated in the README.

The Airy functions are Tau Ceti's `TauCeti.airyAi`, `TauCeti.airyBi` and their real restrictions
`Real.airyAi`, `Real.airyBi`, imported. Their real zeros `a_k`, `b_k` are the `negativeZero`
construction of the SpecialFunctionsAiry roadmap (its Conventions and §5.2), which the pinned
Tau Ceti does not have; this file carries verbatim local copies of `negativeZero`, `airyAiZero`
and `airyBiZero`, built on Tau Ceti's real Airy functions, each with a docstring naming its owner.
The definitions carry no `sorry`.

Route tools from Tau Ceti named in the README and not imported here, since no statement needs
them: `Real.airyAi_pos` (`TauCeti/Analysis/SpecialFunctions/Airy/Recessive.lean`);
`TauCeti.airyAi_ode`, `TauCeti.airyBi_ode`, `TauCeti.wronskian_airyAi_airyBi`
(`Airy/Equation.lean`); `TauCeti.airyAi_eq_ray_integral` (`Airy/RayIntegral.lean`);
`Real.airyModulus`, `Real.airyDerivModulus`, `Real.hasDerivAt_airyModulus`, `Real.airyPhase`,
`TauCeti.airy_modulus_phase_deriv` (`Airy/ModulusPhase.lean`);
`TauCeti.exists_liouvilleGreen_isEquivalent_atTop`,
`TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop`, `TauCeti.tendsto_div_liouvilleGreen_atTop`
(`TauCeti/Analysis/ODE/Liouville/Recessive.lean`; used in Layer 6 only to the right of the
turning point, where `f > 0`);
`TauCeti.exists_cubic_normal_form` (`TauCeti/Analysis/Complex/CubicNormalForm.lean`);
`TauCeti.exists_volterra_solution` (`TauCeti/Analysis/Asymptotics/Volterra.lean`), whose name
the weighted Volterra headlines of §3.1 avoid; `TauCeti.wronskian_eq_of_hasDerivAt`
(`TauCeti/Analysis/ODE/Wronskian.lean`).

Conventions, as in the README: the large parameter is `u > 0` for differential equations and
`x > 0` for integrals; an open interval with endpoints `a b : EReal` is the preimage of
`Set.Ioo a b` under the coercion `ℝ → EReal`, so that infinite endpoints are allowed; the left
and right ends of such an interval are the filters `Filter.comap (↑) (𝓝[>] a)` and
`Filter.comap (↑) (𝓝[<] b)`; second derivatives are `iteratedDeriv 2`; powers of positive reals
are `Real.rpow`. The implementation namespace is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open Complex Filter Topology Asymptotics Set MeasureTheory intervalIntegral
open scoped Real ContDiff

namespace TauCetiRoadmap.TurningPointsAndUniformAiryExpansions

/-- The open interval with extended-real endpoints `a`, `b`, as a set of reals. -/
local notation "Ioo'" a:max b:max => ((↑) : ℝ → EReal) ⁻¹' Set.Ioo a b

/-- The left end `x → a+` of an interval with extended-real endpoint `a`. -/
local notation "leftEnd " a:max => Filter.comap ((↑) : ℝ → EReal) (𝓝[>] a)

/-- The right end `x → b−` of an interval with extended-real endpoint `b`. -/
local notation "rightEnd " b:max => Filter.comap ((↑) : ℝ → EReal) (𝓝[<] b)

/-- Tau Ceti's Airy function `Ai : ℂ → ℂ`. -/
local notation "Ai" => TauCeti.airyAi

/-! ## Local copies of supplier definitions -/

namespace Real

/-- The `k`th negative zero of `f`, counted from `0`: exactly `k − 1` zeros lie in `(x, 0)`.
Owned by SpecialFunctionsAiry (Conventions); verbatim local copy. -/
def negativeZero (f : ℝ → ℝ) (k : ℕ) : ℝ :=
  Classical.epsilon fun x : ℝ =>
    x < 0 ∧ f x = 0 ∧ {y : ℝ | x < y ∧ y < 0 ∧ f y = 0}.ncard = k - 1

/-- The zeros `a_k` of `Ai`. Owned by SpecialFunctionsAiry (Conventions, §5.2); verbatim local
copy, with Tau Ceti's `Real.airyAi`. -/
def airyAiZero (k : ℕ) : ℝ := negativeZero _root_.Real.airyAi k

/-- The negative zeros `b_k` of `Bi`. Owned by SpecialFunctionsAiry (Conventions, §5.2);
verbatim local copy, with Tau Ceti's `Real.airyBi`. -/
def airyBiZero (k : ℕ) : ℝ := negativeZero _root_.Real.airyBi k

end Real

/-! ## Layer 1: auxiliary functions of the Airy functions -/

/-- The point `c`: the negative root of `Ai(x) = Bi(x)` of smallest absolute value (Olver,
Ch. 11, §2.2). -/
def airyCrossing : ℝ := sSup {x : ℝ | x < 0 ∧ Real.airyAi x = Real.airyBi x}

/-- Olver's weight function `E(x)`: `(Bi(x)/Ai(x))^{1/2}` for `x ≥ c` and `1` for `x < c`
(Olver, Ch. 11, (2.03)). -/
def airyWeight (x : ℝ) : ℝ :=
  if airyCrossing ≤ x then √(Real.airyBi x / Real.airyAi x) else 1

/-- Olver's modulus function `M(x) = (E² Ai² + E⁻² Bi²)^{1/2}` (Olver, Ch. 11, (2.02)). -/
def airyEnvModulus (x : ℝ) : ℝ :=
  √(airyWeight x ^ 2 * Real.airyAi x ^ 2 + Real.airyBi x ^ 2 / airyWeight x ^ 2)

/-- Olver's modulus function `N(x) = (E² Ai′² + E⁻² Bi′²)^{1/2}` (Olver, Ch. 11, (2.08)). -/
def airyEnvDerivModulus (x : ℝ) : ℝ :=
  √(airyWeight x ^ 2 * deriv Real.airyAi x ^ 2 + deriv Real.airyBi x ^ 2 / airyWeight x ^ 2)

/-- The envelope `env Ai = M/E` of DLMF 2.8.20–2.8.21. -/
def envAi (x : ℝ) : ℝ := airyEnvModulus x / airyWeight x

/-- The envelope `env Bi = E M` of DLMF 2.8.20–2.8.21. -/
def envBi (x : ℝ) : ℝ := airyWeight x * airyEnvModulus x

/-- The constant `λ = sup π |x|^{1/2} M(x)²` (Olver, Ch. 11, (2.13)). -/
def airyEnvConstant : ℝ := sSup (Set.range fun x : ℝ => π * √|x| * airyEnvModulus x ^ 2)

/-- The error factor `λ⁻¹ (exp(λ V) − 1)` of Olver's bounds, for a variation `V`. -/
local notation "σ(" V ")" => airyEnvConstant⁻¹ * (Real.exp (airyEnvConstant * (V)) - 1)

/-- **1.1** The crossing point `c` (Olver, Ch. 11, §2.2). -/
theorem airyCrossing_spec :
    -0.36605 < airyCrossing ∧ airyCrossing < -0.36604 ∧
      Real.airyAi airyCrossing = Real.airyBi airyCrossing ∧
      ∀ x, airyCrossing ≤ x → 0 < Real.airyAi x ∧ Real.airyAi x ≤ Real.airyBi x ∧
        (airyCrossing < x → Real.airyAi x < Real.airyBi x) := by
  sorry

/-- **1.1** The weight function `E` is continuous, monotone and at least `1` (Olver, Ch. 11,
§2.2). -/
theorem airyWeight_spec :
    Continuous airyWeight ∧ Monotone airyWeight ∧ ∀ x, 1 ≤ airyWeight x := by
  sorry

/-- **1.2** The modulus functions are continuous and positive, and `M = (2 Ai Bi)^{1/2}` on
`[c, ∞)` (Olver, Ch. 11, (2.04), (2.05), (2.09), (2.10)). -/
theorem airyEnvModulus_spec :
    Continuous airyEnvModulus ∧ Continuous airyEnvDerivModulus ∧
      (∀ x, 0 < airyEnvModulus x ∧ 0 < airyEnvDerivModulus x) ∧
      ∀ x, airyCrossing ≤ x → airyEnvModulus x = √(2 * Real.airyAi x * Real.airyBi x) := by
  sorry

/-- **1.2** Asymptotic forms of the auxiliary functions (Olver, Ch. 11, (2.06), (2.07),
(2.12)). -/
theorem airyEnv_isEquivalent :
    airyWeight ~[atTop] (fun x => √2 * Real.exp (2 / 3 * x ^ (3 / 2 : ℝ))) ∧
      airyEnvModulus ~[atTop] (fun x => (√π)⁻¹ * x ^ (-(1 / 4 : ℝ))) ∧
      airyEnvModulus ~[atBot] (fun x => (√π)⁻¹ * (-x) ^ (-(1 / 4 : ℝ))) ∧
      airyEnvDerivModulus ~[atTop] (fun x => (√π)⁻¹ * x ^ (1 / 4 : ℝ)) ∧
      airyEnvDerivModulus ~[atBot] (fun x => (√π)⁻¹ * (-x) ^ (1 / 4 : ℝ)) := by
  sorry

/-- **1.3** The constants `λ`, `μ₁`, `μ₂` (Olver, Ch. 11, (2.13)–(2.15)). -/
theorem airyEnvConstant_spec :
    BddAbove (Set.range fun x : ℝ => π * √|x| * airyEnvModulus x ^ 2) ∧
      1.0395 < airyEnvConstant ∧ airyEnvConstant < 1.0396 ∧
      (∀ x, π * airyWeight x * airyEnvModulus x * √|x| * |Real.airyAi x| ≤ 1) ∧
      ∀ x, π * (airyWeight x)⁻¹ * airyEnvModulus x * √|x| * |Real.airyBi x| ≤ 1 := by
  sorry

/-- **1.4** Monotonicity of the auxiliary functions on `(−∞, c]` (Olver, Ch. 11, Lemma 5.1). -/
theorem airyEnv_strictMonoOn :
    StrictMonoOn (fun x => (|x| ^ (1 / 4 : ℝ) * airyEnvModulus x)⁻¹) (Iic airyCrossing) ∧
      StrictMonoOn (fun x => airyEnvDerivModulus x / |x| ^ (1 / 4 : ℝ)) (Iic airyCrossing) ∧
      StrictMonoOn airyEnvModulus (Iic airyCrossing) ∧
      StrictMonoOn (deriv airyEnvModulus) (Iic airyCrossing) ∧
      StrictMonoOn (fun x => airyEnvModulus x * airyEnvDerivModulus x) (Iic airyCrossing) := by
  sorry

/-! ## Layer 2: the Langer variable -/

/-- The Langer variable `ζ(x)` of a function `f` with a simple zero at `x₀`:
`(2/3) ζ^{3/2} = ∫_{x₀}^x f^{1/2}` for `x ≥ x₀` and `(2/3) (−ζ)^{3/2} = ∫_x^{x₀} (−f)^{1/2}` for
`x < x₀` (Olver, Ch. 11, (3.03)). -/
def langerZeta (f : ℝ → ℝ) (x₀ x : ℝ) : ℝ :=
  if x₀ ≤ x then (3 / 2 * ∫ t in x₀..x, √(f t)) ^ (2 / 3 : ℝ)
  else -((3 / 2 * ∫ t in x..x₀, √(-f t)) ^ (2 / 3 : ℝ))

/-- The coefficient `ψ` of the transformed equation `d²W/dζ² = (u² ζ + ψ) W`, as a function of
`x` (Olver, Ch. 11, (3.06)). Its value at `x₀` is a junk value; 2.3 extends it continuously. -/
def langerPsi (f : ℝ → ℝ) (g : ℝ → ℂ) (x₀ x : ℝ) : ℂ :=
  ((5 / (16 * langerZeta f x₀ x ^ 2) +
      (4 * f x * iteratedDeriv 2 f x - 5 * deriv f x ^ 2) * langerZeta f x₀ x / (16 * f x ^ 3) :
        ℝ) : ℂ) +
    (langerZeta f x₀ x : ℂ) * g x / (f x : ℂ)

/-- The density `|ψ(ζ)| |ζ|^{−1/2} dζ/dx` of the variation of Olver's error-control function
`H` (Olver, Ch. 11, (3.07)–(3.08)), as a function of `x`. -/
def langerErrorDensity (f : ℝ → ℝ) (g : ℝ → ℂ) (x₀ x : ℝ) : ℝ :=
  ‖langerPsi f g x₀ x‖ * |langerZeta f x₀ x| ^ (-(1 / 2 : ℝ)) * deriv (langerZeta f x₀) x

/-- **2.1** The Langer variable is a strictly increasing solution of `ζ (dζ/dx)² = f`
(Olver, Ch. 11, (3.02)–(3.03)). -/
theorem langerZeta_spec {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p : ℝ → ℝ}
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) :
    langerZeta f x₀ x₀ = 0 ∧ StrictMonoOn (langerZeta f x₀) (Ioo' a b) ∧
      ∀ x ∈ Ioo' a b, 0 < deriv (langerZeta f x₀) x ∧
        langerZeta f x₀ x * deriv (langerZeta f x₀) x ^ 2 = f x := by
  sorry

/-- **2.2** Lemma 3.1 of Olver, Ch. 11: `ζ(x)/(x − x₀)` is positive and `C²`, and `ζ` is `C³`. -/
theorem langerZeta_eq_mul {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p : ℝ → ℝ}
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) :
    (∃ h : ℝ → ℝ, ContDiffOn ℝ 2 h (Ioo' a b) ∧ (∀ x ∈ Ioo' a b, 0 < h x) ∧
      ∀ x ∈ Ioo' a b, langerZeta f x₀ x = (x - x₀) * h x) ∧
      ContDiffOn ℝ 3 (langerZeta f x₀) (Ioo' a b) := by
  sorry

/-- **2.3** The coefficient `ψ` extends continuously across the turning point, and off it equals
`−f̂^{−3/4} d²(f̂^{−1/4})/dx² + g/f̂` with `f̂ = (dζ/dx)²` (Olver, Ch. 11, (3.05), Lemma 3.1). -/
theorem langerPsi_spec {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p : ℝ → ℝ} {g : ℝ → ℂ}
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b)) :
    (∃ L : ℂ, ContinuousOn (Function.update (langerPsi f g x₀) x₀ L) (Ioo' a b)) ∧
      ∀ x ∈ Ioo' a b, x ≠ x₀ →
        langerPsi f g x₀ x =
          ((-(deriv (langerZeta f x₀) x ^ 2) ^ (-(3 / 4 : ℝ)) *
              iteratedDeriv 2 (fun y => (deriv (langerZeta f x₀) y ^ 2) ^ (-(1 / 4 : ℝ))) x :
              ℝ) : ℂ) +
            g x / ((deriv (langerZeta f x₀) x ^ 2 : ℝ) : ℂ) := by
  sorry

/-! ## Layer 3: the first approximation -/

/-- **3.1** Olver's weighted Volterra theorem (Olver, Ch. 6, Theorem 10.1, (10.01)–(10.03),
pp. 218–219), real variable and `ψ₁ = 0`; `φ` and `ψ₀` need only be integrable on each
`(a, ξ)`, and may be unbounded, as `|v|^{−1/2} ψ(v)` is at a turning point: the equation
`h(ξ) = ∫_a^ξ K(ξ, v) (φ(v) J(v) + ψ₀(v) h(v)) dv` with `K(ξ, ξ) = 0`,
`|K(ξ, v)| ≤ P₀(ξ) Q(v)`, `|∂K/∂ξ| ≤ P₁(ξ) Q(v)`, `Q |J| ≤ κ` and `P₀ Q ≤ κ₀` has a `C¹` solution
with `|h|/P₀, |h′|/P₁ ≤ κ Φ exp(κ₀ Ψ₀)`, where `Φ = ∫_a^ξ |φ|` and `Ψ₀ = ∫_a^ξ |ψ₀|`. -/
theorem exists_weightedVolterra_solution {a b : EReal} {K K₁ : ℝ → ℝ → ℂ} {J φ ψ₀ : ℝ → ℂ}
    {P₀ P₁ Q : ℝ → ℝ} {κ κ₀ : ℝ}
    (hK : ContinuousOn (Function.uncurry K) (Ioo' a b ×ˢ Ioo' a b))
    (hK₁ : ContinuousOn (Function.uncurry K₁) (Ioo' a b ×ˢ Ioo' a b))
    (hKderiv : ∀ v ∈ Ioo' a b, ∀ ξ ∈ Ioo' a b, HasDerivAt (fun ξ => K ξ v) (K₁ ξ v) ξ)
    (hdiag : ∀ ξ ∈ Ioo' a b, K ξ ξ = 0)
    (hJ : ContinuousOn J (Ioo' a b))
    (hP₀ : ContinuousOn P₀ (Ioo' a b)) (hP₁ : ContinuousOn P₁ (Ioo' a b))
    (hQ : ContinuousOn Q (Ioo' a b))
    (hP₀pos : ∀ ξ ∈ Ioo' a b, 0 < P₀ ξ) (hP₁pos : ∀ ξ ∈ Ioo' a b, 0 < P₁ ξ)
    (hKle : ∀ ξ ∈ Ioo' a b, ∀ v ∈ Ioo' a b, v ≤ ξ → ‖K ξ v‖ ≤ P₀ ξ * Q v)
    (hK₁le : ∀ ξ ∈ Ioo' a b, ∀ v ∈ Ioo' a b, v ≤ ξ → ‖K₁ ξ v‖ ≤ P₁ ξ * Q v)
    (hΦ : ∀ ξ ∈ Ioo' a b, IntegrableOn φ (Iio ξ ∩ Ioo' a b))
    (hΨ : ∀ ξ ∈ Ioo' a b, IntegrableOn ψ₀ (Iio ξ ∩ Ioo' a b))
    (hκ : ∀ v ∈ Ioo' a b, Q v * ‖J v‖ ≤ κ) (hκ₀ : ∀ ξ ∈ Ioo' a b, P₀ ξ * Q ξ ≤ κ₀) :
    ∃ h : ℝ → ℂ, ContDiffOn ℝ 1 h (Ioo' a b) ∧
      (∀ ξ ∈ Ioo' a b, h ξ = ∫ v in Iio ξ ∩ Ioo' a b, K ξ v * (φ v * J v + ψ₀ v * h v)) ∧
      ∀ ξ ∈ Ioo' a b,
        ‖h ξ‖ ≤ P₀ ξ * κ * (∫ v in Iio ξ ∩ Ioo' a b, ‖φ v‖) *
          Real.exp (κ₀ * ∫ v in Iio ξ ∩ Ioo' a b, ‖ψ₀ v‖) ∧
        ‖deriv h ξ‖ ≤ P₁ ξ * κ * (∫ v in Iio ξ ∩ Ioo' a b, ‖φ v‖) *
          Real.exp (κ₀ * ∫ v in Iio ξ ∩ Ioo' a b, ‖ψ₀ v‖) := by
  sorry

/-- **3.1** The sharpened bound (Olver, Ch. 6, Theorem 10.2, (10.07), p. 220): when `φ = ψ₀` and
`κ₀ > 0`, the equation `h(ξ) = ∫_a^ξ K(ξ, v) ψ₀(v) (J(v) + h(v)) dv` has a `C¹` solution with
`|h|/P₀, |h′|/P₁ ≤ (κ/κ₀) (exp(κ₀ Ψ₀) − 1)`. -/
theorem exists_weightedVolterra_solution_of_eq {a b : EReal} {K K₁ : ℝ → ℝ → ℂ} {J ψ₀ : ℝ → ℂ}
    {P₀ P₁ Q : ℝ → ℝ} {κ κ₀ : ℝ}
    (hK : ContinuousOn (Function.uncurry K) (Ioo' a b ×ˢ Ioo' a b))
    (hK₁ : ContinuousOn (Function.uncurry K₁) (Ioo' a b ×ˢ Ioo' a b))
    (hKderiv : ∀ v ∈ Ioo' a b, ∀ ξ ∈ Ioo' a b, HasDerivAt (fun ξ => K ξ v) (K₁ ξ v) ξ)
    (hdiag : ∀ ξ ∈ Ioo' a b, K ξ ξ = 0)
    (hJ : ContinuousOn J (Ioo' a b))
    (hP₀ : ContinuousOn P₀ (Ioo' a b)) (hP₁ : ContinuousOn P₁ (Ioo' a b))
    (hQ : ContinuousOn Q (Ioo' a b))
    (hP₀pos : ∀ ξ ∈ Ioo' a b, 0 < P₀ ξ) (hP₁pos : ∀ ξ ∈ Ioo' a b, 0 < P₁ ξ)
    (hKle : ∀ ξ ∈ Ioo' a b, ∀ v ∈ Ioo' a b, v ≤ ξ → ‖K ξ v‖ ≤ P₀ ξ * Q v)
    (hK₁le : ∀ ξ ∈ Ioo' a b, ∀ v ∈ Ioo' a b, v ≤ ξ → ‖K₁ ξ v‖ ≤ P₁ ξ * Q v)
    (hΨ : ∀ ξ ∈ Ioo' a b, IntegrableOn ψ₀ (Iio ξ ∩ Ioo' a b))
    (hκ : ∀ v ∈ Ioo' a b, Q v * ‖J v‖ ≤ κ) (hκ₀pos : 0 < κ₀)
    (hκ₀ : ∀ ξ ∈ Ioo' a b, P₀ ξ * Q ξ ≤ κ₀) :
    ∃ h : ℝ → ℂ, ContDiffOn ℝ 1 h (Ioo' a b) ∧
      (∀ ξ ∈ Ioo' a b, h ξ = ∫ v in Iio ξ ∩ Ioo' a b, K ξ v * (ψ₀ v * (J v + h v))) ∧
      ∀ ξ ∈ Ioo' a b,
        ‖h ξ‖ ≤ P₀ ξ * (κ / κ₀) *
          (Real.exp (κ₀ * ∫ v in Iio ξ ∩ Ioo' a b, ‖ψ₀ v‖) - 1) ∧
        ‖deriv h ξ‖ ≤ P₁ ξ * (κ / κ₀) *
          (Real.exp (κ₀ * ∫ v in Iio ξ ∩ Ioo' a b, ‖ψ₀ v‖) - 1) := by
  sorry

/-- **3.2** Olver's Theorem 3.1 of Ch. 11, recessive solution: `w'' = (u² f + g) w` has a
solution `f̂^{−1/4} (Ai(u^{2/3} ζ) + ε₂)` with
`|ε₂| ≤ env Ai(u^{2/3} ζ) λ⁻¹ (exp(λ V_{x,b}(H)/u) − 1)` and the corresponding bound for `ε₂′`;
here `f̂^{1/4} = (dζ/dx)^{1/2}`. -/
theorem exists_airyAi_approx {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p : ℝ → ℝ}
    {g : ℝ → ℂ} {u : ℝ} (hu : 0 < u)
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b))
    (hV : ∀ x ∈ Ioo' a b, IntegrableOn (langerErrorDensity f g x₀) (Ioi x ∩ Ioo' a b)) :
    ∃ w ε : ℝ → ℂ, ContDiffOn ℝ 2 w (Ioo' a b) ∧
      (∀ x ∈ Ioo' a b, iteratedDeriv 2 w x = (u ^ 2 * f x + g x) * w x) ∧
      ∀ x ∈ Ioo' a b,
        w x = ((deriv (langerZeta f x₀) x ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
          ((Real.airyAi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) : ℂ) + ε x) ∧
        ‖ε x‖ ≤ envAi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) *
          σ((∫ t in Ioi x ∩ Ioo' a b, langerErrorDensity f g x₀ t) / u) ∧
        ‖deriv ε x‖ ≤ u ^ (2 / 3 : ℝ) * deriv (langerZeta f x₀) x *
          (airyEnvDerivModulus (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) /
            airyWeight (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x)) *
          σ((∫ t in Ioi x ∩ Ioo' a b, langerErrorDensity f g x₀ t) / u) := by
  sorry

/-- **3.2** Olver's Theorem 3.1 of Ch. 11, dominant solution: `w'' = (u² f + g) w` has a
solution `f̂^{−1/4} (Bi(u^{2/3} ζ) + ε₁)` with
`|ε₁| ≤ env Bi(u^{2/3} ζ) λ⁻¹ (exp(λ V_{a,x}(H)/u) − 1)` and the corresponding bound for `ε₁′`. -/
theorem exists_airyBi_approx {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p : ℝ → ℝ}
    {g : ℝ → ℂ} {u : ℝ} (hu : 0 < u)
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b))
    (hV : ∀ x ∈ Ioo' a b, IntegrableOn (langerErrorDensity f g x₀) (Iio x ∩ Ioo' a b)) :
    ∃ w ε : ℝ → ℂ, ContDiffOn ℝ 2 w (Ioo' a b) ∧
      (∀ x ∈ Ioo' a b, iteratedDeriv 2 w x = (u ^ 2 * f x + g x) * w x) ∧
      ∀ x ∈ Ioo' a b,
        w x = ((deriv (langerZeta f x₀) x ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
          ((Real.airyBi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) : ℂ) + ε x) ∧
        ‖ε x‖ ≤ envBi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) *
          σ((∫ t in Iio x ∩ Ioo' a b, langerErrorDensity f g x₀ t) / u) ∧
        ‖deriv ε x‖ ≤ u ^ (2 / 3 : ℝ) * deriv (langerZeta f x₀) x *
          (airyWeight (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) *
            airyEnvDerivModulus (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x)) *
          σ((∫ t in Iio x ∩ Ioo' a b, langerErrorDensity f g x₀ t) / u) := by
  sorry

/-! ## Layer 4: zeros of the approximations -/

/-- **4.1** Zeros of a real solution approximated by `Ai` (Olver, Ch. 11, §§6.1–6.3): under
`λ⁻¹ (exp(λ V_{a,b}(H)/u) − 1) < 1/2`, every zero lies strictly between two consecutive zeros
`b_{n+1} < b_n` of `Bi` (on the scale `u^{2/3} ζ`), each such interval inside the range holds
exactly one zero, and that zero lies within `(π²/2) M(b_n)² σ₂` of `a_n`. -/
theorem zeros_of_airyAi_approx {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p g : ℝ → ℝ}
    {u : ℝ} (hu : 0 < u)
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b))
    (hV : IntegrableOn (langerErrorDensity f (fun x => (g x : ℂ)) x₀) (Ioo' a b))
    (hsmall : σ((∫ t in Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u) < 1 / 2)
    {w ε : ℝ → ℝ} (hw : ContDiffOn ℝ 2 w (Ioo' a b))
    (hweq : ∀ x ∈ Ioo' a b, iteratedDeriv 2 w x = (u ^ 2 * f x + g x) * w x)
    (hrep : ∀ x ∈ Ioo' a b, w x = deriv (langerZeta f x₀) x ^ (-(1 / 2 : ℝ)) *
      (Real.airyAi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) + ε x))
    (hε : ∀ x ∈ Ioo' a b, |ε x| ≤ envAi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) *
      σ((∫ t in Ioi x ∩ Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u))
    (hε' : ∀ x ∈ Ioo' a b, |deriv ε x| ≤ u ^ (2 / 3 : ℝ) * deriv (langerZeta f x₀) x *
      (airyEnvDerivModulus (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) /
        airyWeight (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x)) *
      σ((∫ t in Ioi x ∩ Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u)) :
    (∀ x ∈ Ioo' a b, w x = 0 → ∃ n : ℕ, 1 ≤ n ∧
      Real.airyBiZero (n + 1) < u ^ (2 / 3 : ℝ) * langerZeta f x₀ x ∧
      u ^ (2 / 3 : ℝ) * langerZeta f x₀ x < Real.airyBiZero n) ∧
    (∀ n : ℕ, 1 ≤ n → ∀ x ∈ Ioo' a b, w x = 0 →
      Real.airyBiZero (n + 1) < u ^ (2 / 3 : ℝ) * langerZeta f x₀ x →
      u ^ (2 / 3 : ℝ) * langerZeta f x₀ x < Real.airyBiZero n →
      |u ^ (2 / 3 : ℝ) * langerZeta f x₀ x - Real.airyAiZero n| ≤
        π ^ 2 / 2 * airyEnvModulus (Real.airyBiZero n) ^ 2 *
          σ((∫ t in Ioi x ∩ Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u)) ∧
    ∀ n : ℕ, 1 ≤ n →
      (∃ y ∈ Ioo' a b, u ^ (2 / 3 : ℝ) * langerZeta f x₀ y ≤ Real.airyBiZero (n + 1)) →
      ∃! x, x ∈ Ioo' a b ∧ Real.airyBiZero (n + 1) < u ^ (2 / 3 : ℝ) * langerZeta f x₀ x ∧
        u ^ (2 / 3 : ℝ) * langerZeta f x₀ x < Real.airyBiZero n ∧ w x = 0 := by
  sorry

/-- **4.2** Zeros of a real solution approximated by `Bi` (Olver, Ch. 11, §6.1–6.3): under
`λ⁻¹ (exp(λ V_{a,b}(H)/u) − 1) < 1/2`, there is no zero with `u^{2/3} ζ ≥ c`, every zero lies
strictly between `a_n` and `a_{n−1}` (with `a₀ = c`), each such interval inside the range holds
exactly one zero, and that zero lies within `(π²/2) M(a_{n−1})² σ₁` of `b_n`. -/
theorem zeros_of_airyBi_approx {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p g : ℝ → ℝ}
    {u : ℝ} (hu : 0 < u)
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b))
    (hV : IntegrableOn (langerErrorDensity f (fun x => (g x : ℂ)) x₀) (Ioo' a b))
    (hsmall : σ((∫ t in Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u) < 1 / 2)
    {w ε : ℝ → ℝ} (hw : ContDiffOn ℝ 2 w (Ioo' a b))
    (hweq : ∀ x ∈ Ioo' a b, iteratedDeriv 2 w x = (u ^ 2 * f x + g x) * w x)
    (hrep : ∀ x ∈ Ioo' a b, w x = deriv (langerZeta f x₀) x ^ (-(1 / 2 : ℝ)) *
      (Real.airyBi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) + ε x))
    (hε : ∀ x ∈ Ioo' a b, |ε x| ≤ envBi (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) *
      σ((∫ t in Iio x ∩ Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u))
    (hε' : ∀ x ∈ Ioo' a b, |deriv ε x| ≤ u ^ (2 / 3 : ℝ) * deriv (langerZeta f x₀) x *
      (airyWeight (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x) *
        airyEnvDerivModulus (u ^ (2 / 3 : ℝ) * langerZeta f x₀ x)) *
      σ((∫ t in Iio x ∩ Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u)) :
    (∀ x ∈ Ioo' a b, w x = 0 → ∃ n : ℕ, 1 ≤ n ∧
      Real.airyAiZero n < u ^ (2 / 3 : ℝ) * langerZeta f x₀ x ∧
      u ^ (2 / 3 : ℝ) * langerZeta f x₀ x <
        (if n = 1 then airyCrossing else Real.airyAiZero (n - 1))) ∧
    (∀ n : ℕ, 1 ≤ n → ∀ x ∈ Ioo' a b, w x = 0 →
      Real.airyAiZero n < u ^ (2 / 3 : ℝ) * langerZeta f x₀ x →
      u ^ (2 / 3 : ℝ) * langerZeta f x₀ x <
        (if n = 1 then airyCrossing else Real.airyAiZero (n - 1)) →
      |u ^ (2 / 3 : ℝ) * langerZeta f x₀ x - Real.airyBiZero n| ≤
        π ^ 2 / 2 *
          airyEnvModulus (if n = 1 then airyCrossing else Real.airyAiZero (n - 1)) ^ 2 *
          σ((∫ t in Iio x ∩ Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) / u)) ∧
    ∀ n : ℕ, 1 ≤ n →
      (∃ y ∈ Ioo' a b, u ^ (2 / 3 : ℝ) * langerZeta f x₀ y ≤ Real.airyAiZero n) →
      ∃! x, x ∈ Ioo' a b ∧ Real.airyAiZero n < u ^ (2 / 3 : ℝ) * langerZeta f x₀ x ∧
        u ^ (2 / 3 : ℝ) * langerZeta f x₀ x <
          (if n = 1 then airyCrossing else Real.airyAiZero (n - 1)) ∧ w x = 0 := by
  sorry

/-! ## Layer 5: higher approximations -/

/-- The average `I(ζ) = ζ^{−1/2} ∫₀^ζ h(v) v^{−1/2} dv` for `ζ > 0`, `2 h(0)` at `0`, and
`(−ζ)^{−1/2} ∫_ζ^0 h(v) (−v)^{−1/2} dv` for `ζ < 0` (Olver, Ch. 11, Lemma 7.1). -/
def turningPointAverage (h : ℝ → ℂ) (ζ : ℝ) : ℂ :=
  if 0 < ζ then ((√ζ : ℝ) : ℂ)⁻¹ * ∫ v in (0 : ℝ)..ζ, h v / ((√v : ℝ) : ℂ)
  else if ζ = 0 then 2 * h 0
  else ((√(-ζ) : ℝ) : ℂ)⁻¹ * ∫ v in ζ..0, h v / ((√(-v) : ℝ) : ℂ)

/-- **5.1** Lemma 7.1 of Olver, Ch. 11: the average of a `Cⁿ` function is `Cⁿ`. -/
theorem contDiffOn_turningPointAverage {α β : EReal} (hα : α < 0) (hβ : 0 < β) {n : ℕ}
    {h : ℝ → ℂ} (hh : ContDiffOn ℝ n h (Ioo' α β)) :
    ContDiffOn ℝ n (turningPointAverage h) (Ioo' α β) := by
  sorry

/-- **5.2** Olver's Theorem 7.1 of Ch. 11, recessive solution: for coefficients `A_s`, `B_s`
satisfying (7.08)–(7.09), `W'' = (u² ζ + ψ) W` has a solution
`Ai(u^{2/3} ζ) ∑_{s ≤ n} A_s u^{−2s} + Ai′(u^{2/3} ζ) u^{−4/3} ∑_{s < n} B_s u^{−2s} + ε`
with the error bounds (7.13). -/
theorem exists_airyAi_expansion {α β : EReal} (hα : α < 0) (hβ : 0 < β) {ψ : ℝ → ℂ}
    (hψ : ContDiffOn ℝ ∞ ψ (Ioo' α β)) {A B : ℕ → ℝ → ℂ}
    (hA0 : ∀ ζ ∈ Ioo' α β, A 0 ζ = 1)
    (hB : ∀ s, ∀ ζ ∈ Ioo' α β, B s ζ =
      turningPointAverage (fun v => ψ v * A s v - iteratedDeriv 2 (A s) v) ζ / 2)
    (hA : ∀ s, ∀ ζ ∈ Ioo' α β, HasDerivAt (A (s + 1))
      (-(iteratedDeriv 2 (B s) ζ) / 2 + ψ ζ * B s ζ / 2) ζ)
    {u : ℝ} (hu : 0 < u) (n : ℕ)
    (hV : ∀ m ∈ ({0, n} : Finset ℕ), ∀ ζ ∈ Ioo' α β,
      IntegrableOn (fun v => ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B m y) v‖)
        (Ioi ζ ∩ Ioo' α β)) :
    ∃ W ε : ℝ → ℂ, ContDiffOn ℝ 2 W (Ioo' α β) ∧
      (∀ ζ ∈ Ioo' α β, iteratedDeriv 2 W ζ = (u ^ 2 * ζ + ψ ζ) * W ζ) ∧
      ∀ ζ ∈ Ioo' α β,
        W ζ = (Real.airyAi (u ^ (2 / 3 : ℝ) * ζ) : ℂ) *
            ∑ s ∈ Finset.range (n + 1), A s ζ / (u : ℂ) ^ (2 * s) +
          (deriv Real.airyAi (u ^ (2 / 3 : ℝ) * ζ) / u ^ (4 / 3 : ℝ) : ℝ) *
            ∑ s ∈ Finset.range n, B s ζ / (u : ℂ) ^ (2 * s) + ε ζ ∧
        ‖ε ζ‖ ≤ 2 * envAi (u ^ (2 / 3 : ℝ) * ζ) *
          Real.exp (2 * airyEnvConstant / u *
            ∫ v in Ioi ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B 0 y) v‖) *
          (∫ v in Ioi ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B n y) v‖) /
            u ^ (2 * n + 1) ∧
        ‖deriv ε ζ‖ ≤ 2 * u ^ (2 / 3 : ℝ) *
          (airyEnvDerivModulus (u ^ (2 / 3 : ℝ) * ζ) / airyWeight (u ^ (2 / 3 : ℝ) * ζ)) *
          Real.exp (2 * airyEnvConstant / u *
            ∫ v in Ioi ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B 0 y) v‖) *
          (∫ v in Ioi ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B n y) v‖) /
            u ^ (2 * n + 1) := by
  sorry

/-- **5.2** Olver's Theorem 7.1 of Ch. 11, dominant solution: for coefficients `A_s`, `B_s`
satisfying (7.08)–(7.09), `W'' = (u² ζ + ψ) W` has a solution
`Bi(u^{2/3} ζ) ∑_{s ≤ n} A_s u^{−2s} + Bi′(u^{2/3} ζ) u^{−4/3} ∑_{s < n} B_s u^{−2s} + ε`
with the error bounds (7.12), the variations being taken over `(α, ζ)`. -/
theorem exists_airyBi_expansion {α β : EReal} (hα : α < 0) (hβ : 0 < β) {ψ : ℝ → ℂ}
    (hψ : ContDiffOn ℝ ∞ ψ (Ioo' α β)) {A B : ℕ → ℝ → ℂ}
    (hA0 : ∀ ζ ∈ Ioo' α β, A 0 ζ = 1)
    (hB : ∀ s, ∀ ζ ∈ Ioo' α β, B s ζ =
      turningPointAverage (fun v => ψ v * A s v - iteratedDeriv 2 (A s) v) ζ / 2)
    (hA : ∀ s, ∀ ζ ∈ Ioo' α β, HasDerivAt (A (s + 1))
      (-(iteratedDeriv 2 (B s) ζ) / 2 + ψ ζ * B s ζ / 2) ζ)
    {u : ℝ} (hu : 0 < u) (n : ℕ)
    (hV : ∀ m ∈ ({0, n} : Finset ℕ), ∀ ζ ∈ Ioo' α β,
      IntegrableOn (fun v => ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B m y) v‖)
        (Iio ζ ∩ Ioo' α β)) :
    ∃ W ε : ℝ → ℂ, ContDiffOn ℝ 2 W (Ioo' α β) ∧
      (∀ ζ ∈ Ioo' α β, iteratedDeriv 2 W ζ = (u ^ 2 * ζ + ψ ζ) * W ζ) ∧
      ∀ ζ ∈ Ioo' α β,
        W ζ = (Real.airyBi (u ^ (2 / 3 : ℝ) * ζ) : ℂ) *
            ∑ s ∈ Finset.range (n + 1), A s ζ / (u : ℂ) ^ (2 * s) +
          (deriv Real.airyBi (u ^ (2 / 3 : ℝ) * ζ) / u ^ (4 / 3 : ℝ) : ℝ) *
            ∑ s ∈ Finset.range n, B s ζ / (u : ℂ) ^ (2 * s) + ε ζ ∧
        ‖ε ζ‖ ≤ 2 * envBi (u ^ (2 / 3 : ℝ) * ζ) *
          Real.exp (2 * airyEnvConstant / u *
            ∫ v in Iio ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B 0 y) v‖) *
          (∫ v in Iio ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B n y) v‖) /
            u ^ (2 * n + 1) ∧
        ‖deriv ε ζ‖ ≤ 2 * u ^ (2 / 3 : ℝ) *
          (airyWeight (u ^ (2 / 3 : ℝ) * ζ) * airyEnvDerivModulus (u ^ (2 / 3 : ℝ) * ζ)) *
          Real.exp (2 * airyEnvConstant / u *
            ∫ v in Iio ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B 0 y) v‖) *
          (∫ v in Iio ζ ∩ Ioo' α β, ‖deriv (fun y => ((√|y| : ℝ) : ℂ) * B n y) v‖) /
            u ^ (2 * n + 1) := by
  sorry

/-! ## Layer 6: connection formulas -/

/-- **6.1** The first Gans–Jeffreys formula (Olver, Ch. 13, §7.2, (7.11)–(7.12)): the solution
recessive at the right end, `w ∼ f^{−1/4} exp(−∫_{x₀}^x f^{1/2})`, is
`2 (1 + α) |f|^{−1/4} (sin(∫_x^{x₀} |f|^{1/2} + π/4 + δ) + o(1))` at the left end, with
`|α|, 2|δ|/π ≤ λ⁻¹ (exp(λ V_{a,b}(H)) − 1)` when this bound is at most `1`. -/
theorem gansJeffreys_recessive {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p g : ℝ → ℝ}
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b))
    (hdiva : Tendsto (fun x => ∫ t in x..x₀, √(-f t)) (leftEnd a) atTop)
    (hdivb : Tendsto (fun x => ∫ t in x₀..x, √(f t)) (rightEnd b) atTop)
    (hV : IntegrableOn (langerErrorDensity f (fun x => (g x : ℂ)) x₀) (Ioo' a b))
    (hρ : σ(∫ t in Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) ≤ 1)
    {w : ℝ → ℝ} (hw : ContDiffOn ℝ 2 w (Ioo' a b))
    (hweq : ∀ x ∈ Ioo' a b, iteratedDeriv 2 w x = (f x + g x) * w x)
    (hwb : w ~[rightEnd b] fun x => f x ^ (-(1 / 4 : ℝ)) * Real.exp (-∫ t in x₀..x, √(f t))) :
    ∃ α δ : ℝ,
      |α| ≤ σ(∫ t in Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) ∧
      2 * |δ| / π ≤ σ(∫ t in Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) ∧
      (fun x => w x - 2 * (1 + α) * |f x| ^ (-(1 / 4 : ℝ)) *
          Real.sin ((∫ t in x..x₀, √(-f t)) + π / 4 + δ)) =o[leftEnd a]
        fun x => |f x| ^ (-(1 / 4 : ℝ)) := by
  sorry

/-- **6.2** The second Gans–Jeffreys formula (Olver, Ch. 13, §7.3, (7.15)–(7.16)): the solution
`|f|^{−1/4} (sin(∫_x^{x₀} |f|^{1/2} − π/4) + o(1))` at the left end is
`−(1 + η) f^{−1/4} exp(∫_{x₀}^x f^{1/2}) (1 + o(1))` at the right end, with
`|η| ≤ 2^{1/2} λ⁻¹ (exp(λ V_{a,b}(H)) − 1)`. -/
theorem gansJeffreys_oscillatory {a b : EReal} {x₀ : ℝ} (hx₀ : x₀ ∈ Ioo' a b) {f p g : ℝ → ℝ}
    (hp : ContDiffOn ℝ 2 p (Ioo' a b)) (hp0 : ∀ x ∈ Ioo' a b, 0 < p x)
    (hf : ∀ x ∈ Ioo' a b, f x = (x - x₀) * p x) (hg : ContinuousOn g (Ioo' a b))
    (hdiva : Tendsto (fun x => ∫ t in x..x₀, √(-f t)) (leftEnd a) atTop)
    (hdivb : Tendsto (fun x => ∫ t in x₀..x, √(f t)) (rightEnd b) atTop)
    (hV : IntegrableOn (langerErrorDensity f (fun x => (g x : ℂ)) x₀) (Ioo' a b))
    {v : ℝ → ℝ} (hv : ContDiffOn ℝ 2 v (Ioo' a b))
    (hveq : ∀ x ∈ Ioo' a b, iteratedDeriv 2 v x = (f x + g x) * v x)
    (hva : (fun x => v x - |f x| ^ (-(1 / 4 : ℝ)) * Real.sin ((∫ t in x..x₀, √(-f t)) - π / 4))
      =o[leftEnd a] fun x => |f x| ^ (-(1 / 4 : ℝ))) :
    ∃ η : ℝ, |η| ≤ √2 * σ(∫ t in Ioo' a b, langerErrorDensity f (fun x => (g x : ℂ)) x₀ t) ∧
      (fun x => v x + (1 + η) * f x ^ (-(1 / 4 : ℝ)) * Real.exp (∫ t in x₀..x, √(f t)))
        =o[rightEnd b] fun x => f x ^ (-(1 / 4 : ℝ)) * Real.exp (∫ t in x₀..x, √(f t)) := by
  sorry

/-! ## Layer 7: the Bohr–Sommerfeld rule -/

/-- The classical action `S(E) = ∫ (E − V)₊^{1/2} dx` over the classically allowed region. -/
def semiclassicalAction (V : ℝ → ℝ) (E : ℝ) : ℝ := ∫ x, √(E - V x)

/-- **7.1** The Bohr–Sommerfeld rule for bound states (Olver, Ch. 13, §8.2, pp. 495–496, and
§9.1, p. 497, in the semiclassical form `u = 1/ε`): if `−ε² y'' + V y = E y` has a nonzero
solution decaying at both ends with `E` in a window of single-well energies, then
`|S(E) − π ε (n + 1/2)| ≤ C ε²` for some `n : ℕ`. -/
theorem bohrSommerfeld_of_boundState {V : ℝ → ℝ} (hV : ContDiff ℝ 3 V) {E₁ E₂ : ℝ}
    (hwell : ∀ E ∈ Icc E₁ E₂, ∃ a b, a < b ∧ {x | V x ≤ E} = Icc a b ∧ {x | V x < E} = Ioo a b ∧
      deriv V a ≠ 0 ∧ deriv V b ≠ 0)
    {R η : ℝ} (hη : 0 < η) (hconf : ∀ x, R ≤ |x| → E₂ + η ≤ V x)
    (htail : IntegrableOn (fun x => |iteratedDeriv 2 V x| * (V x - E₂) ^ (-(3 / 2 : ℝ)) +
      deriv V x ^ 2 * (V x - E₂) ^ (-(5 / 2 : ℝ))) {x | R ≤ |x|}) :
    ∃ C ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ E ∈ Icc E₁ E₂, ∀ y : ℝ → ℝ, ContDiff ℝ 2 y →
      (∀ x, -ε ^ 2 * iteratedDeriv 2 y x + V x * y x = E * y x) →
      Tendsto y atTop (𝓝 0) → Tendsto y atBot (𝓝 0) → (∃ x, y x ≠ 0) →
      ∃ n : ℕ, |semiclassicalAction V E - π * ε * (n + 1 / 2)| ≤ C * ε ^ 2 := by
  sorry

/-! ## Layer 8: coalescing saddle points -/

/-- The Airy-type contour integral `∫ exp(x (t³/3 − ζ t)) φ(t) dt` along the contour of
SpecialFunctionsAiry §2.1, from `∞ e^{−πi/3}` through `0` to `∞ e^{πi/3}`, written as two rays. -/
def airyRayIntegral (x : ℝ) (ζ : ℂ) (φ : ℂ → ℂ) : ℂ :=
  ∫ r in Ioi (0 : ℝ),
    (cexp (π * I / 3) * cexp (x * ((r * cexp (π * I / 3)) ^ 3 / 3 - ζ * (r * cexp (π * I / 3)))) *
        φ (r * cexp (π * I / 3)) -
      cexp (-(π * I / 3)) *
        cexp (x * ((r * cexp (-(π * I / 3))) ^ 3 / 3 - ζ * (r * cexp (-(π * I / 3))))) *
        φ (r * cexp (-(π * I / 3))))

/-- The disc `|t| < R` together with the open sectors of half-angle `θ` about the rays
`arg t = ±π/3`, along which `t³/3` decreases to `−∞`. -/
def airyValleyDomain (R θ : ℝ) : Set ℂ :=
  Metric.ball 0 R ∪
    {t | t ≠ 0 ∧ (|arg (t * cexp (-(π * I / 3)))| < θ ∨ |arg (t * cexp (π * I / 3))| < θ)}

/-- **8.1** Division by `t² − ζ` (Bleistein; Wong, Ch. VII, (4.15), (4.19), pp. 368–369): a function
holomorphic on an open set containing both square roots of `ζ` is uniquely
`a + b t + (t² − ζ) ψ(t)` with `ψ` holomorphic there. -/
theorem exists_unique_bleistein_division {U : Set ℂ} (hU : IsOpen U) {ζ : ℂ}
    (hroots : ∀ t, t ^ 2 = ζ → t ∈ U) {φ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ U) :
    (∃ (a b : ℂ) (ψ : ℂ → ℂ), DifferentiableOn ℂ ψ U ∧
      ∀ t ∈ U, φ t = a + b * t + (t ^ 2 - ζ) * ψ t) ∧
    ∀ (a b a' b' : ℂ) (ψ ψ' : ℂ → ℂ), DifferentiableOn ℂ ψ U → DifferentiableOn ℂ ψ' U →
      (∀ t ∈ U, φ t = a + b * t + (t ^ 2 - ζ) * ψ t) →
      (∀ t ∈ U, φ t = a' + b' * t + (t ^ 2 - ζ) * ψ' t) →
      a = a' ∧ b = b' ∧ EqOn ψ ψ' U := by
  sorry

/-- **8.2** Bleistein's identity (Wong, Ch. VII, (4.21)–(4.31), pp. 369–370): after `n`
divisions and integrations by parts, the Airy-type integral is an exact sum of `Ai` and `Ai′`
terms plus `x^{−n}` times the integral of the `n`th amplitude. -/
theorem airyRayIntegral_eq_bleistein {U : Set ℂ} (hU : IsOpen U)
    (hrays : ∀ r : ℝ, 0 ≤ r → (r : ℂ) * cexp (π * I / 3) ∈ U ∧ (r : ℂ) * cexp (-(π * I / 3)) ∈ U)
    {ζ : ℂ} {φs ψs : ℕ → ℂ → ℂ} {a b : ℕ → ℂ}
    (hψ : ∀ m, DifferentiableOn ℂ (ψs m) U)
    (hdiv : ∀ m, ∀ t ∈ U, φs m t = a m + b m * t + (t ^ 2 - ζ) * ψs m t)
    (hrec : ∀ m, ∀ t ∈ U, φs (m + 1) t = -deriv (ψs m) t)
    (hgrowth : ∀ m, ∃ C k : ℝ, ∀ r : ℝ, 0 ≤ r →
      ‖ψs m (r * cexp (π * I / 3))‖ ≤ C * (1 + r) ^ k ∧
        ‖ψs m (r * cexp (-(π * I / 3)))‖ ≤ C * (1 + r) ^ k ∧
        ‖φs m (r * cexp (π * I / 3))‖ ≤ C * (1 + r) ^ k ∧
        ‖φs m (r * cexp (-(π * I / 3)))‖ ≤ C * (1 + r) ^ k)
    (n : ℕ) {x : ℝ} (hx : 0 < x) :
    airyRayIntegral x ζ (φs 0) =
      2 * π * I * (((x ^ (-(1 / 3 : ℝ)) : ℝ) : ℂ) * Ai (((x ^ (2 / 3 : ℝ) : ℝ) : ℂ) * ζ) *
          ∑ m ∈ Finset.range n, a m / (x : ℂ) ^ m -
        ((x ^ (-(2 / 3 : ℝ)) : ℝ) : ℂ) * deriv Ai (((x ^ (2 / 3 : ℝ) : ℝ) : ℂ) * ζ) *
          ∑ m ∈ Finset.range n, b m / (x : ℂ) ^ m) +
      (x : ℂ) ^ (-(n : ℤ)) * airyRayIntegral x ζ (φs n) := by
  sorry

/-- **8.3** The uniform Airy expansion at two coalescing saddle points (Chester, Friedman and
Ursell, by Bleistein's method; Wong, Ch. VII, (4.31)–(4.34), pp. 370–372; DLMF §2.4(v),
2.4.17–2.4.20, gives the normal form and the constant-amplitude `a₀` term): for
amplitudes holomorphic and polynomially bounded on a disc and the two valleys of `t³` that the
contour joins, the expansion holds with a compound remainder bound, uniformly for real `ζ`
near `0`. -/
theorem airyRayIntegral_uniform_expansion {R θ ζ₁ C₀ k : ℝ} (hR : 0 < R) (hθ : 0 < θ)
    (hζ₁ : 0 < ζ₁) {φs ψs : ℕ → ℝ → ℂ → ℂ} {a b : ℕ → ℝ → ℂ}
    (hψ : ∀ m, ∀ ζ ∈ Icc (-ζ₁) ζ₁, DifferentiableOn ℂ (ψs m ζ)
      (airyValleyDomain R θ))
    (hdiv : ∀ m, ∀ ζ ∈ Icc (-ζ₁) ζ₁, ∀ t ∈ airyValleyDomain R θ,
      φs m ζ t = a m ζ + b m ζ * t + (t ^ 2 - ζ) * ψs m ζ t)
    (hrec : ∀ m, ∀ ζ ∈ Icc (-ζ₁) ζ₁, ∀ t ∈ airyValleyDomain R θ,
      φs (m + 1) ζ t = -deriv (ψs m ζ) t)
    (hgrowth : ∀ ζ ∈ Icc (-ζ₁) ζ₁, ∀ t ∈ airyValleyDomain R θ,
      ‖φs 0 ζ t‖ ≤ C₀ * (1 + ‖t‖) ^ k) :
    ∃ ζ₀ > (0 : ℝ), ∀ n : ℕ, ∃ C : ℝ, ∀ x : ℝ, 1 ≤ x → ∀ ζ ∈ Icc (-ζ₀) ζ₀,
      ‖airyRayIntegral x ζ (φs 0 ζ) -
          2 * π * I * (((x ^ (-(1 / 3 : ℝ)) : ℝ) : ℂ) * Ai (((x ^ (2 / 3 : ℝ) * ζ : ℝ) : ℂ)) *
              ∑ m ∈ Finset.range n, a m ζ / (x : ℂ) ^ m -
            ((x ^ (-(2 / 3 : ℝ)) : ℝ) : ℂ) * deriv Ai (((x ^ (2 / 3 : ℝ) * ζ : ℝ) : ℂ)) *
              ∑ m ∈ Finset.range n, b m ζ / (x : ℂ) ^ m)‖ ≤
        C * x ^ (-(n : ℝ)) * (x ^ (-(1 / 3 : ℝ)) * ‖Ai (((x ^ (2 / 3 : ℝ) * ζ : ℝ) : ℂ))‖ +
          x ^ (-(2 / 3 : ℝ)) * ‖deriv Ai (((x ^ (2 / 3 : ℝ) * ζ : ℝ) : ℂ))‖) := by
  sorry

-- Tau Ceti's Airy functions, imported, and route tools from Mathlib named in the README.
#check @TauCeti.airyAi
#check @TauCeti.airyBi
#check @_root_.Real.airyAi
#check @_root_.Real.airyBi
#check @_root_.Real.wronskian_airyAi_airyBi
#check @Complex.regularizedHGFun
#check @HasStrictDerivAt.to_localInverse
#check @Complex.differentiableOn_update_limUnder_of_bddAbove
#check @Complex.norm_deriv_le_of_forall_mem_sphere_norm_le

end TauCetiRoadmap.TurningPointsAndUniformAiryExpansions
