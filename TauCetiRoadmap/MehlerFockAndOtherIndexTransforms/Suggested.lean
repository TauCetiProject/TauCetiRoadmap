import Mathlib
import TauCeti.Analysis.SpecialFunctions.Bessel.PositiveAxisK

/-!
# Integral Transforms: The Mehler–Fock Transform and Other Index Transforms

This file is not the roadmap. The roadmap is `README.md`; this file states, with `sorry` proofs,
the headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, so that the statements are checked by Lean. It is not an exhaustive acceptance test: the
README's prose headlines are targets of the same standing.

Headline theorems:
- Layer 1: `associatedLegendreP_cosh_eq_integral_cosh`, `conicalP_cosh_eq_integral_sin`,
  `integral_conicalP_div_sqrt_cosh_sub`, `tendsto_integral_conicalP_cosh_mul_cos`.
- Layer 2: `integrableOn_mehlerFock_integrand`, `mehlerFock_eq_integral_cos_weylIntegral`,
  `mehlerFock_exp`, `mehlerFock_inv_add`, `inv_sqrt_add_cos_eq_integral`.
- Layer 3: `tendsto_mehlerFock_inversion`, `mehlerFock_inversion_ae_of_integrable`,
  `ae_eq_mehlerFock_of_linearIsometryEquiv`.
- Layer 4: `generalizedMehlerFock_eq_integral_cos_weylIntegral`, `generalizedMehlerFock_exp`,
  `generalizedMehlerFock_inversion_ae_of_integrable`.
- Layer 5: `integral_cpow_mul_besselJ_mul_besselKIndex`,
  `associatedLegendreP_eq_integral_besselJ_mul_besselKIndex`,
  `mehlerFock_eq_kontorovichLebedev_hankelTransform`.

Owned definitions: `conicalP`, `mehlerFock`, `mehlerFockWeight`, `generalizedMehlerFock`,
`generalizedMehlerFockWeight`.

Copied definitions, verbatim, each with a docstring naming its owner: `eulerIntegral`,
`IsEulerContinuation`, `regularizedGaussHypergeometric` (SpecialFunctionsHypergeometric, through
the copy in SpecialFunctionsLegendre), `associatedLegendreP` (SpecialFunctionsLegendre §1.1),
`besselKIndex`, `kontorovichLebedev` (KontorovichLebedevTransform §§1.1 and 2.1), `hankelTransform`
(SpecialFunctionsMotionGroupsBessel §5.2, through the copy in FourierCosineSineAndHankelTransforms
§2.1) and `weylIntegral` (FractionalIntegralsAndAbelIntegralEquations §4.1).

Prose headlines of the README, without a Lean name because each is a one-step corollary of a stated
theorem or of a supplier: the bound of the kernel (1.1, Mehler's integral at order `−μ`); the Jacobi
form of the kernel (1.1, the definitions with the quadratic and Euler transformations of
SpecialFunctionsHypergeometric); Mehler's form of the inversion (3.1, the substitution
`x = cosh α`); the index integral of `1/(x + t)` (3.1, the inversion applied to the pair
`mehlerFock_inv_add`); the Parseval relation (3.3, polarization of the isometry with the agreement
of 3.3); the index integral with `cosh³` (3.3, the Parseval relation applied to two Stieltjes
pairs); Yakubovich's form of the composition (5.1, the substitution `x = 2y² + 1`) and the
composition of order `μ` (5.1, the same Fubini argument with the kernel identity at order `μ`); the
Olevskii transform with its inversion and Parseval relation, the bridge to the Jacobi transform, and
the case `a = 1/2` (6.1, a substitution in SpecialFunctionsRankOneSymmetricSpaces §1.2). Three
bullets are marked consumed in the README and are not targets: the group form (2.1) and the unitary
on `L²((1, ∞), dx)` (3.3), both from SpecialFunctionsSU11MatrixElements §5.2, and the `L²` theory of
real order (4.1), from SpecialFunctionsRankOneSymmetricSpaces §1.2.

Tau Ceti declarations cited in the README route of 3.2 without import (module
`TauCeti/Analysis/Calculus/WeylFractionalIntegral.lean`): `TauCeti.weylFractionalIntegral`,
`TauCeti.weylFractionalIntegral_eq_zero_of_le`, `TauCeti.continuousOn_weylFractionalIntegral`.
-/

noncomputable section

namespace TauCetiRoadmap.MehlerFockAndOtherIndexTransforms

open MeasureTheory Filter Topology Set Complex
open scoped Real ENNReal

/-! ## Mathlib and Tau Ceti suppliers named in the README -/

#check @Complex.besselJ
#check @Complex.positiveAxisBesselK
#check @Complex.positiveAxisBesselK_eq_integral_cosh
#check @BoundedVariationOn
#check @Complex.Gamma_mul_Gamma_one_sub
#check @IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero

/-! ## Copied definitions -/

/-- Verbatim copy of `eulerIntegral` from the roadmap SpecialFunctionsHypergeometric, through the
copy in SpecialFunctionsLegendre, whose docstring reads: Euler's integral
`(Γ(b) Γ(c − b))⁻¹ ∫₀¹ t^{b−1} (1 − t)^{c−b−1} (1 − zt)^{−a} dt` (DLMF 15.6.1), with principal
powers. -/
def eulerIntegral (a b c z : ℂ) : ℂ :=
  (Gamma b * Gamma (c - b))⁻¹ *
    ∫ t in (0 : ℝ)..1, (t : ℂ) ^ (b - 1) * (1 - (t : ℂ)) ^ (c - b - 1) * (1 - z * t) ^ (-a)

/-- Verbatim copy of `IsEulerContinuation` from the roadmap SpecialFunctionsHypergeometric,
through the copy in SpecialFunctionsLegendre, whose docstring reads: `G` continues Euler's
integral: at every `z` of the cut plane it is entire in `b` and in `c`, and it equals Euler's
integral where `0 < Re b < Re c`. -/
def IsEulerContinuation (G : ℂ → ℂ → ℂ → ℂ → ℂ) : Prop :=
  (∀ a c z, 1 - z ∈ slitPlane → Differentiable ℂ fun b => G a b c z) ∧
  (∀ a b z, 1 - z ∈ slitPlane → Differentiable ℂ fun c => G a b c z) ∧
  (∀ a b c z, 1 - z ∈ slitPlane → 0 < b.re → b.re < c.re → G a b c z = eulerIntegral a b c z)

open scoped Classical in
/-- Verbatim copy of `regularizedGaussHypergeometric` from the roadmap
SpecialFunctionsHypergeometric, through the copy in SpecialFunctionsLegendre, whose docstring
reads: Olver's regularized hypergeometric function `𝐅(a, b; c; z)` (DLMF 15.2.2), principal branch
on `1 − z ∈ slitPlane`, with the junk value `0` off it. -/
def regularizedGaussHypergeometric (a b c z : ℂ) : ℂ :=
  if h : ∃ G, IsEulerContinuation G then
    if 1 - z ∈ slitPlane then h.choose a b c z else 0
  else 0

/-- `𝐅(a, b; c; z)`. -/
local notation "𝐅" => regularizedGaussHypergeometric

/-- Verbatim copy of `associatedLegendreP` from the roadmap SpecialFunctionsLegendre, README 1.1,
whose docstring reads: The associated Legendre function of the first kind `P^μ_ν(z)`
(DLMF 14.3.6), holomorphic on `U`. -/
def associatedLegendreP (ν μ z : ℂ) : ℂ :=
  ((z + 1) / (z - 1)) ^ (μ / 2) * 𝐅 (ν + 1) (-ν) (1 - μ) ((1 - z) / 2)

/-- Verbatim copy of `besselKIndex` from the roadmap KontorovichLebedevTransform, README 1.1,
whose docstring reads: The **Macdonald function of imaginary order** `K_{iτ}(x)`, as the real part
of Tau Ceti's `K_ν(x)` at `ν = iτ`; `K_{iτ}(x)` is real for `x > 0` (README 1.1), and the value is
`0` for `x ≤ 0`. -/
def besselKIndex (τ x : ℝ) : ℝ := (positiveAxisBesselK (τ * I) x).re

section Copied

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Verbatim copy of `kontorovichLebedev` from the roadmap KontorovichLebedevTransform,
README 2.1, whose docstring reads: The **Kontorovich–Lebedev transform**
`𝓚f(τ) = ∫₀^∞ K_{iτ}(x) f(x) dx` (Yakubovich (2.1), p. 40). The Bochner integral is `0` where the
integrand is not integrable. -/
def kontorovichLebedev (f : ℝ → E) (τ : ℝ) : E :=
  ∫ x in Ioi (0 : ℝ), besselKIndex τ x • f x

end Copied

/-- Verbatim copy of `hankelTransform` from the roadmap SpecialFunctionsMotionGroupsBessel,
README 5.2, through the copy in FourierCosineSineAndHankelTransforms §2.1, whose docstring reads:
README 5.2. The Hankel transform of order `ν`, `(H_ν φ)(R) = ∫₀^∞ φ(r) J_ν(R r) r dr`. -/
def hankelTransform (ν : ℂ) (φ : ℝ → ℂ) (R : ℝ) : ℂ :=
  ∫ r in Ioi (0 : ℝ), φ r * besselJ ν (R * r) * r

/-- Verbatim copy of `weylIntegral` from the roadmap FractionalIntegralsAndAbelIntegralEquations,
README 4.1, specialized to `E = ℂ`, whose docstring reads: README 4.1. The Weyl (right-sided
Liouville) integral of complex order `α`, `I^α_- f(x) = Γ(α)⁻¹ ∫_0^∞ t^(α-1) f(x + t) dt`. -/
def weylIntegral (α : ℂ) (f : ℝ → ℂ) (x : ℝ) : ℂ :=
  (Complex.Gamma α)⁻¹ • ∫ t in Ioi (0 : ℝ), ((t : ℝ) : ℂ) ^ (α - 1) • f (x + t)

/-! ## Owned definitions -/

/-- README Conventions. The **conical function** `P_{−1/2+iτ}(x)`, the associated Legendre
function of degree `−1/2 + iτ` and order `0`; it is real for real `τ` and `x > 1`. -/
def conicalP (τ x : ℝ) : ℂ := associatedLegendreP (-1 / 2 + τ * I) 0 x

/-- README 2.1. The **Mehler–Fock transform** `𝓜f(τ) = ∫₁^∞ P_{−1/2+iτ}(x) f(x) dx`
(Sneddon (7-6-16), p. 391). The Bochner integral is `0` where the
integrand is not integrable. -/
def mehlerFock (f : ℝ → ℂ) (τ : ℝ) : ℂ :=
  ∫ x in Ioi (1 : ℝ), conicalP τ x * f x

/-- README 3.3. The **Plancherel measure** `τ tanh(πτ) dτ` on `(0, ∞)`. -/
def mehlerFockWeight : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity fun τ => ENNReal.ofReal (τ * Real.tanh (π * τ))

/-- README 4.1. The **generalized Mehler–Fock transform of order `μ`**
`𝓜_μ g(τ) = ∫₁^∞ P^μ_{−1/2+iτ}(x) g(x) dx` (DLMF 14.20.11 without its weight). -/
def generalizedMehlerFock (μ : ℂ) (g : ℝ → ℂ) (τ : ℝ) : ℂ :=
  ∫ x in Ioi (1 : ℝ), associatedLegendreP (-1 / 2 + τ * I) μ x * g x

/-- README 4.1. The **weight of the inversion of order `μ`**,
`w_μ(τ) = π⁻¹ τ sinh(πτ) Γ(1/2 − μ + iτ) Γ(1/2 − μ − iτ)` (DLMF 14.20.11). -/
def generalizedMehlerFockWeight (μ : ℂ) (τ : ℝ) : ℂ :=
  (τ * Real.sinh (π * τ) / π : ℝ) * Gamma (1 / 2 - μ + τ * I) * Gamma (1 / 2 - μ - τ * I)

/-! ## Layer 1: the conical function on `(1, ∞)` -/

/-- README 1.1. **Mehler's integral of order `μ`**: for complex `ν`, `Re μ > −1/2` and `a > 0`,
`P^{−μ}_ν(cosh a) = (2/π)^{1/2} (sinh a)^{−μ} Γ(μ + 1/2)⁻¹ ∫₀^a cosh((ν + 1/2)t)
(cosh a − cosh t)^{μ−1/2} dt` (Sneddon (7-4-1) and (7-4-3), p. 381, for `μ ∈ ℕ` and
`ν = −1/2 + iτ`; the general case is an adaptation). -/
theorem associatedLegendreP_cosh_eq_integral_cosh (ν μ : ℂ) (hμ : -1 / 2 < μ.re) {a : ℝ}
    (ha : 0 < a) :
    associatedLegendreP ν (-μ) (Real.cosh a) =
      (Real.sqrt (2 / π) : ℂ) * (Real.sinh a : ℂ) ^ (-μ) * (Gamma (μ + 1 / 2))⁻¹ *
        ∫ t in (0 : ℝ)..a, Complex.cosh ((ν + 1 / 2) * t) *
          ((Real.cosh a - Real.cosh t : ℝ) : ℂ) ^ (μ - 1 / 2) := by
  sorry

/-- README 1.1. **Mehler's sine integral**: for real `τ ≠ 0` and `a > 0`,
`P_{−1/2+iτ}(cosh a) = (√2/π) coth(πτ) ∫_a^∞ sin(τt) (cosh t − cosh a)^{−1/2} dt`, an absolutely
convergent integral (Sneddon (7-4-4), p. 381). -/
theorem conicalP_cosh_eq_integral_sin {τ : ℝ} (hτ : τ ≠ 0) {a : ℝ} (ha : 0 < a) :
    IntegrableOn (fun t => Real.sin (τ * t) / Real.sqrt (Real.cosh t - Real.cosh a)) (Ioi a) ∧
      conicalP τ (Real.cosh a) =
        ((Real.sqrt 2 / π / Real.tanh (π * τ) *
          ∫ t in Ioi a, Real.sin (τ * t) / Real.sqrt (Real.cosh t - Real.cosh a) : ℝ) : ℂ) := by
  sorry

/-- README 1.2. **The Abel pair**: for real `τ ≠ 0` and `t > 0`,
`∫₁^{cosh t} P_{−1/2+iτ}(x) (cosh t − x)^{−1/2} dx = √2 sin(tτ)/τ` (Sneddon (7-6-3), p. 390). -/
theorem integral_conicalP_div_sqrt_cosh_sub {τ : ℝ} (hτ : τ ≠ 0) {t : ℝ} (ht : 0 < t) :
    ∫ x in Ioo 1 (Real.cosh t), conicalP τ x / (Real.sqrt (Real.cosh t - x) : ℂ) =
      ((Real.sqrt 2 * Real.sin (t * τ) / τ : ℝ) : ℂ) := by
  sorry

/-- README 1.2. **Cosine inversion of Mehler's integral**: for `a > 0` and `0 ≤ t`, `t ≠ a`, the
improper integral `∫₀^∞ P_{−1/2+iτ}(cosh a) cos(τt) dτ` is `(2(cosh a − cosh t))^{−1/2}` for
`t < a` and `0` for `t > a` (Sneddon (7-4-5), p. 381). -/
theorem tendsto_integral_conicalP_cosh_mul_cos {a t : ℝ} (ha : 0 < a) (ht : 0 ≤ t) (hta : t ≠ a) :
    Tendsto (fun T => ∫ τ in (0 : ℝ)..T, conicalP τ (Real.cosh a) * (Real.cos (τ * t) : ℂ))
      atTop (𝓝 (if t < a then (((Real.sqrt (2 * (Real.cosh a - Real.cosh t)))⁻¹ : ℝ) : ℂ)
        else 0)) := by
  sorry

/-! ## Layer 2: the transform and its pairs -/

/-- README 2.1. **Absolute convergence, the bound and continuity**: if `f` is measurable and
`∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞`, then for every real `τ` the integrand of `𝓜f(τ)` is integrable,
`|𝓜f(τ)| ≤ ∫₁^∞ P_{−1/2}(x) |f(x)| dx`, and `𝓜f` is continuous. -/
theorem integrableOn_mehlerFock_integrand {f : ℝ → ℂ}
    (hfm : AEStronglyMeasurable f (volume.restrict (Ioi 1)))
    (hf : IntegrableOn (fun x => ‖conicalP 0 x‖ * ‖f x‖) (Ioi 1)) :
    (∀ τ : ℝ, IntegrableOn (fun x => conicalP τ x * f x) (Ioi 1)) ∧
      (∀ τ : ℝ, ‖mehlerFock f τ‖ ≤ ∫ x in Ioi (1 : ℝ), ‖conicalP 0 x‖ * ‖f x‖) ∧
      Continuous (mehlerFock f) := by
  sorry

/-- README 2.1. **Factorization through the Abel integral**: if `f` is measurable and
`∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞`, then `t ↦ I^{1/2}_- f(cosh t)` is integrable on `(0, ∞)` and
`𝓜f(τ) = (2/π)^{1/2} ∫₀^∞ cos(τt) I^{1/2}_- f(cosh t) dt`. -/
theorem mehlerFock_eq_integral_cos_weylIntegral {f : ℝ → ℂ}
    (hfm : AEStronglyMeasurable f (volume.restrict (Ioi 1)))
    (hf : IntegrableOn (fun x => ‖conicalP 0 x‖ * ‖f x‖) (Ioi 1)) (τ : ℝ) :
    IntegrableOn (fun t => weylIntegral (1 / 2) f (Real.cosh t)) (Ioi 0) ∧
      mehlerFock f τ = (Real.sqrt (2 / π) : ℂ) *
        ∫ t in Ioi (0 : ℝ), (Real.cos (τ * t) : ℂ) * weylIntegral (1 / 2) f (Real.cosh t) := by
  sorry

/-- README 2.2. **The exponential pair**: for `a > 0`,
`𝓜[e^{−ax}](τ) = (2/(πa))^{1/2} K_{iτ}(a)` (Sneddon (7-6-22), p. 392). -/
theorem mehlerFock_exp {a : ℝ} (ha : 0 < a) (τ : ℝ) :
    mehlerFock (fun x => (Real.exp (-(a * x)) : ℂ)) τ =
      ((Real.sqrt (2 / (π * a)) * besselKIndex τ a : ℝ) : ℂ) := by
  sorry

/-- README 2.2. **The Stieltjes pair**: for `t > −1`,
`𝓜[(x + t)⁻¹](τ) = π sech(πτ) P_{−1/2+iτ}(t)`, which is the Ferrers function `𝖯_{−1/2+iτ}(t)` for
`t < 1` (Sneddon (7-6-5), p. 390, and (7-6-27), p. 392; DLMF 14.20.13). -/
theorem mehlerFock_inv_add {t : ℝ} (ht : -1 < t) (τ : ℝ) :
    mehlerFock (fun x => ((x + t : ℝ) : ℂ)⁻¹) τ =
      ((π / Real.cosh (π * τ) : ℝ) : ℂ) * conicalP τ t := by
  sorry

/-- README 2.2. **The expansion of `(x + cos β)^{−1/2}`**: for `x > 1` and `|β| < π`,
`(x + cos β)^{−1/2} = √2 ∫₀^∞ cosh(βτ) sech(πτ) P_{−1/2+iτ}(x) dτ`, absolutely convergent
(Sneddon (7-6-9), p. 391, inverted by README 3.1). -/
theorem inv_sqrt_add_cos_eq_integral {x : ℝ} (hx : 1 < x) {β : ℝ} (hβ : |β| < π) :
    IntegrableOn (fun τ => (Real.cosh (β * τ) / Real.cosh (π * τ) : ℝ) * conicalP τ x) (Ioi 0) ∧
      (((Real.sqrt (x + Real.cos β))⁻¹ : ℝ) : ℂ) =
        (Real.sqrt 2 : ℂ) *
          ∫ τ in Ioi (0 : ℝ), ((Real.cosh (β * τ) / Real.cosh (π * τ) : ℝ) : ℂ) * conicalP τ x := by
  sorry

/-! ## Layer 3: inversion and the `L²` theory -/

/-- README 3.1. **The Mehler–Fock theorem** (Lebedev (8.9.2) and footnote 23, p. 221): let `f` be
of bounded variation and piecewise continuous on every `[a, b] ⊂ (1, ∞)`, with
`∫₁^a |f(x)| (x − 1)^{−3/4} dx < ∞` and `∫_a^∞ |f(x)| x^{−1/2} log x dx < ∞` for every `a > 1`.
Then at every `x > 1` the improper integral `∫₀^∞ τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜f(τ) dτ` is
`½ (f(x−) + f(x+))`. -/
theorem tendsto_mehlerFock_inversion {f : ℝ → ℂ}
    (h₀ : ∀ a, 1 < a → IntegrableOn (fun x => (x - 1) ^ (-(3 / 4 : ℝ)) * ‖f x‖) (Ioc 1 a))
    (h₁ : ∀ a, 1 < a → IntegrableOn (fun x => x ^ (-(1 / 2 : ℝ)) * Real.log x * ‖f x‖) (Ioi a))
    (hbv : ∀ a b : ℝ, 1 < a → BoundedVariationOn f (Icc a b))
    (hpc : ∀ a b : ℝ, 1 < a → {y ∈ Icc a b | ¬ ContinuousAt f y}.Finite) {x : ℝ} (hx : 1 < x)
    {fm fp : ℂ} (hm : Tendsto f (𝓝[<] x) (𝓝 fm)) (hp : Tendsto f (𝓝[>] x) (𝓝 fp)) :
    Tendsto (fun T => ∫ τ in (0 : ℝ)..T,
        ((τ * Real.tanh (π * τ) : ℝ) : ℂ) * conicalP τ x * mehlerFock f τ)
      atTop (𝓝 ((fm + fp) / 2)) := by
  sorry

/-- README 3.2. **Inversion under integrability of the transform** (adapted from Yakubovich, Theorem
3.8, pp. 95–96): if `f` is measurable, `∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞` and `τ 𝓜f(τ)` is integrable
on `(0, ∞)`, then the integral `∫₀^∞ τ tanh(πτ) P_{−1/2+iτ}(x) 𝓜f(τ) dτ` converges absolutely
for every `x > 1` and equals `f(x)` for almost every `x > 1`. -/
theorem mehlerFock_inversion_ae_of_integrable {f : ℝ → ℂ}
    (hfm : AEStronglyMeasurable f (volume.restrict (Ioi 1)))
    (hf : IntegrableOn (fun x => ‖conicalP 0 x‖ * ‖f x‖) (Ioi 1))
    (hF : IntegrableOn (fun τ => τ * ‖mehlerFock f τ‖) (Ioi 0)) :
    (∀ x : ℝ, 1 < x → IntegrableOn (fun τ =>
        ((τ * Real.tanh (π * τ) : ℝ) : ℂ) * conicalP τ x * mehlerFock f τ) (Ioi 0)) ∧
    ∀ᵐ x ∂(volume.restrict (Ioi (1 : ℝ))),
      f x = ∫ τ in Ioi (0 : ℝ),
        ((τ * Real.tanh (π * τ) : ℝ) : ℂ) * conicalP τ x * mehlerFock f τ := by
  sorry

/-- README 3.3. **Agreement and the truncated inverse**: let `T` be a linear isometry of
`L²((1, ∞), dx)` onto `L²((0, ∞), τ tanh(πτ) dτ)` that agrees with `𝓜` on continuous functions
with compact support in `(1, ∞)` (such a `T` exists by SpecialFunctionsSU11MatrixElements §5.2,
read in the variable `x = cosh t`). Then `T f = 𝓜f` almost everywhere for every `f ∈ L²` with
`∫₁^∞ P_{−1/2}(x) |f(x)| dx < ∞`, and `T⁻¹ h` is the limit in `L²` of the truncated integrals
`∫_{(0, N]} τ tanh(πτ) P_{−1/2+iτ}(x) h(τ) dτ`. -/
theorem ae_eq_mehlerFock_of_linearIsometryEquiv
    (T : Lp ℂ 2 (volume.restrict (Ioi (1 : ℝ))) ≃ₗᵢ[ℂ] Lp ℂ 2 mehlerFockWeight)
    (hT : ∀ φ : ℝ → ℂ, Continuous φ → HasCompactSupport φ → tsupport φ ⊆ Ioi 1 →
      ∀ hm : MemLp φ 2 (volume.restrict (Ioi (1 : ℝ))),
        (T (hm.toLp φ) : ℝ → ℂ) =ᵐ[mehlerFockWeight] mehlerFock φ) :
    (∀ f : Lp ℂ 2 (volume.restrict (Ioi (1 : ℝ))),
        IntegrableOn (fun x => ‖conicalP 0 x‖ * ‖(f : ℝ → ℂ) x‖) (Ioi 1) →
          (T f : ℝ → ℂ) =ᵐ[mehlerFockWeight] mehlerFock (f : ℝ → ℂ)) ∧
      ∀ h : Lp ℂ 2 mehlerFockWeight,
        Tendsto (fun N : ℕ => eLpNorm (fun x => (T.symm h : ℝ → ℂ) x -
            ∫ τ in Ioc (0 : ℝ) N,
              ((τ * Real.tanh (π * τ) : ℝ) : ℂ) * conicalP τ x * (h : ℝ → ℂ) τ)
            2 (volume.restrict (Ioi (1 : ℝ))))
          atTop (𝓝 0) := by
  sorry

/-! ## Layer 4: the generalized transform of order `μ` -/

/-- README 4.1. **Factorization of order `μ`**: for `Re μ < 1/2`, measurable `g` and
`∫₁^∞ |P^{Re μ}_{−1/2}(x)| |g(x)| dx < ∞`, with `h(x) = (x² − 1)^{μ/2} g(x)`, the function
`t ↦ I^{1/2−μ}_- h(cosh t)` is integrable on `(0, ∞)` and
`𝓜_μ g(τ) = (2/π)^{1/2} ∫₀^∞ cos(τt) I^{1/2−μ}_- h(cosh t) dt`. -/
theorem generalizedMehlerFock_eq_integral_cos_weylIntegral {μ : ℂ} (hμ : μ.re < 1 / 2)
    {g : ℝ → ℂ} (hgm : AEStronglyMeasurable g (volume.restrict (Ioi 1)))
    (hg : IntegrableOn (fun x : ℝ => ‖associatedLegendreP (-1 / 2) μ.re x‖ * ‖g x‖) (Ioi 1))
    (τ : ℝ) :
    IntegrableOn (fun t => weylIntegral (1 / 2 - μ)
        (fun x => ((x ^ 2 - 1 : ℝ) : ℂ) ^ (μ / 2) * g x) (Real.cosh t)) (Ioi 0) ∧
      generalizedMehlerFock μ g τ = (Real.sqrt (2 / π) : ℂ) *
        ∫ t in Ioi (0 : ℝ), (Real.cos (τ * t) : ℂ) *
          weylIntegral (1 / 2 - μ) (fun x => ((x ^ 2 - 1 : ℝ) : ℂ) ^ (μ / 2) * g x)
            (Real.cosh t) := by
  sorry

/-- README 4.1. **The exponential pair of order `μ`**: for `Re μ < 1/2` and `p > 0`,
`𝓜_μ[e^{−px} (x² − 1)^{−μ/2}](τ) = (2/π)^{1/2} p^{μ−1/2} K_{iτ}(p)`. -/
theorem generalizedMehlerFock_exp {μ : ℂ} (hμ : μ.re < 1 / 2) {p : ℝ} (hp : 0 < p) (τ : ℝ) :
    generalizedMehlerFock μ
        (fun x => (Real.exp (-(p * x)) : ℂ) * ((x ^ 2 - 1 : ℝ) : ℂ) ^ (-μ / 2)) τ =
      (Real.sqrt (2 / π) : ℂ) * (p : ℂ) ^ (μ - 1 / 2) * (besselKIndex τ p : ℂ) := by
  sorry

/-- README 4.2. **Inversion of order `μ` under integrability of the transform**: for real `μ < 1/2`,
measurable `g`, `∫₁^∞ P^μ_{−1/2}(x) |g(x)| dx < ∞` and `w_μ(τ) 𝓜_μ g(τ)` integrable on `(0, ∞)`,
`g(x) = ∫₀^∞ w_μ(τ) P^μ_{−1/2+iτ}(x) 𝓜_μ g(τ) dτ` for almost every `x > 1` (DLMF 14.20.12). -/
theorem generalizedMehlerFock_inversion_ae_of_integrable {μ : ℝ} (hμ : μ < 1 / 2) {g : ℝ → ℂ}
    (hgm : AEStronglyMeasurable g (volume.restrict (Ioi 1)))
    (hg : IntegrableOn (fun x : ℝ => ‖associatedLegendreP (-1 / 2) μ x‖ * ‖g x‖) (Ioi 1))
    (hG : IntegrableOn (fun τ => ‖generalizedMehlerFockWeight μ τ‖ *
      ‖generalizedMehlerFock μ g τ‖) (Ioi 0)) :
    ∀ᵐ x ∂(volume.restrict (Ioi (1 : ℝ))),
      g x = ∫ τ in Ioi (0 : ℝ), generalizedMehlerFockWeight μ τ *
        associatedLegendreP (-1 / 2 + τ * I) μ x * generalizedMehlerFock μ g τ := by
  sorry

/-! ## Layer 5: the bridge to the Kontorovich–Lebedev transform -/

/-- README 5.1. **The Weber–Macdonald integral**: for `x > 0`, real `τ` and `Re(α + μ) > 0`,
`∫₀^∞ y^{α−1} J_μ(xy) K_{iτ}(y) dy = 2^{α−2} x^μ Γ((α + μ + iτ)/2) Γ((α + μ − iτ)/2)
𝐅((α + μ + iτ)/2, (α + μ − iτ)/2; μ + 1; −x²)` (DLMF 10.43.26 at order `iτ` of `K`;
Yakubovich (1.101), p. 15). -/
theorem integral_cpow_mul_besselJ_mul_besselKIndex {x : ℝ} (hx : 0 < x) (τ : ℝ) {α μ : ℂ}
    (hαμ : 0 < (α + μ).re) :
    ∫ y in Ioi (0 : ℝ), (y : ℂ) ^ (α - 1) * besselJ μ (x * y) * (besselKIndex τ y : ℂ) =
      2 ^ (α - 2) * (x : ℂ) ^ μ * Gamma ((α + μ + τ * I) / 2) * Gamma ((α + μ - τ * I) / 2) *
        𝐅 ((α + μ + τ * I) / 2) ((α + μ - τ * I) / 2) (μ + 1) (-(x : ℂ) ^ 2) := by
  sorry

/-- README 5.1. **The conical function as an index integral of `J_μ K_{iτ}`**: for `x > 0`, real
`τ` and every complex `μ`, `∫₀^∞ y^{−μ} J_μ(xy) K_{iτ}(y) dy
= 2^{−μ−1} π sech(πτ/2) (x² + 1)^{μ/2} P^{−μ}_{−1/2+iτ/2}(2x² + 1)` (Yakubovich (3.2), p. 76, at
`μ = 0`; (3.92), p. 93, corrected). -/
theorem associatedLegendreP_eq_integral_besselJ_mul_besselKIndex {x : ℝ} (hx : 0 < x) (τ : ℝ)
    (μ : ℂ) :
    ∫ y in Ioi (0 : ℝ), (y : ℂ) ^ (-μ) * besselJ μ (x * y) * (besselKIndex τ y : ℂ) =
      2 ^ (-μ - 1) * ((π / Real.cosh (π * τ / 2) : ℝ) : ℂ) * ((x ^ 2 + 1 : ℝ) : ℂ) ^ (μ / 2) *
        associatedLegendreP (-1 / 2 + τ / 2 * I) (-μ) (2 * x ^ 2 + 1 : ℝ) := by
  sorry

/-- README 5.1. **The composition with the Hankel and Kontorovich–Lebedev transforms**: if `g` is
integrable on `(1, ∞)`, then for every real `τ`
`𝓜g(τ/2) = 8π⁻¹ cosh(πτ/2) 𝓚[H₀[g(2y² + 1)]](τ)` (Yakubovich (3.1)–(3.2), pp. 75–76, and
Theorem 3.4, p. 91, in the variable `x = 2y² + 1`). -/
theorem mehlerFock_eq_kontorovichLebedev_hankelTransform {g : ℝ → ℂ}
    (hg : IntegrableOn g (Ioi 1)) (τ : ℝ) :
    mehlerFock g (τ / 2) =
      ((8 * Real.cosh (π * τ / 2) / π : ℝ) : ℂ) *
        kontorovichLebedev (hankelTransform 0 fun y => g (2 * y ^ 2 + 1)) τ := by
  sorry

end TauCetiRoadmap.MehlerFockAndOtherIndexTransforms
