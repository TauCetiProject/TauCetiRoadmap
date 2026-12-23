import Mathlib
import TauCeti.Analysis.MellinTransform.FractionalIntegral
import TauCeti.Analysis.Calculus.WeylFractionalIntegral

/-!
# Fractional integrals and Abel integral equations: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

Orders `α` are complex, data take values in a complex Banach space (complete, so that Bochner
integrals are not the junk value `0` of an incomplete space), and complex powers of positive
reals are Mathlib's `cpow` of `((x : ℝ) : ℂ)`, which is the principal power through the real
logarithm. `Complex.Gamma` vanishes at its poles, so the operators of order `0, -1, -2, …` defined
by the integral formulas are the junk value `0`. Every headline about an integral operator assumes
`0 < α.re`, except fractional integration by parts (4.2), which is Fubini's theorem and holds for
every complex `α`; the Erdélyi–Kober operator of every complex order is the separate definition
`erdelyiKober`. Statements are almost everywhere on the interval or at points `x > a`; the values
of the operators to the left of the base point are never used.

The Riemann–Liouville integral of real order with base point `0` is Tau Ceti's
`TauCeti.fractionalIntegral`, and the Weyl integral of real order is Tau Ceti's
`TauCeti.weylFractionalIntegral`; the two bridges of 1.1 and 4.1 identify them with the
complex-order operators owned here. The theorems here contain special cases that their owners
keep: `riemannLiouvilleIntegral_sub_cpow` contains Tau Ceti's `TauCeti.fractionalIntegral_rpow`,
and `weylIntegral_weylIntegral` contains Tau Ceti's
`TauCeti.weylFractionalIntegral_weylFractionalIntegral`. Supplier declarations named in the README
are checked with `#check` in the layer that uses them; the Tau Ceti modules used only in routes
(the Mellin convolution theorem, uniqueness of Mellin transforms on a line, the complex Beta
integral, Young's inequality and the fundamental theorem of calculus for absolutely continuous
functions with finite-dimensional values) are named by path in the README and not imported.

Two bridges (`riemannLiouvilleIntegral_ofReal_zero_eq_fractionalIntegral` and
`weylIntegral_ofReal_eq_weylFractionalIntegral`), the two substitution identities of 6.1 and the
Weyl form of the Abel transform (`euclideanAbelTransform_eq_weylIntegralSq`) are short API lemmas
(a change of variables, `Complex.ofReal_cpow` and `Γ(1/2) = √π`); they are kept as the interface
through which the rest of the roadmap and its consumers use Tau Ceti's real-order operators, the
Riemann–Liouville and Weyl theory, and the quadratic operators.

Prose targets of the README, not stated here: the reflection identity, the right-sided semigroup
law and commutativity (1.2; substitutions and corollaries of stated headlines); the right-sided
derivative and its laws, and the bridge with the real-order derivative of
FractionalCalculusAndMittagLeffler §2.1 (2.1; reflection, and a two-line comparison of
definitions); uniqueness for Abel's equation, its classical form at `α = 1/2` and
the right-sided equation (3.1; corollaries of 2.1 and of the explicit solution); divergence of the
Weyl integral, the inversion `x ↦ 1/x`, the exponential pair, composition with powers and
fractional integration by parts on an interval (4.1–4.2; one- and two-step substitutions and a
corollary of the half-line identity); injectivity of the Weyl integral and the bound on `X²_c` (5.1;
from uniqueness of Mellin transforms, MellinTransformOnWeightedSpaces §4.3 and Young's
inequality); the semigroup laws
of the quadratic operators, the right Erdélyi–Kober composition and power pair, the values at
orders `0` and `-m` and entireness in `α` (6.1–6.2; substitutions and one-step consequences of the
definition); convergence of the Abel transform and its further pairs (7.1; from 4.1 and 6.1).
-/

noncomputable section

open MeasureTheory Set Filter Complex
open scoped ENNReal Topology ContDiff Real

namespace TauCetiRoadmap.FractionalIntegralsAndAbelIntegralEquations

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-! ## Layer 1: Riemann–Liouville integrals on an interval -/

/-- README 1.1. The left Riemann–Liouville integral of complex order `α` with base point `a`,
`I^α_{a+} f(x) = Γ(α)⁻¹ ∫_a^x (x - y)^(α-1) f(y) dy`. -/
def riemannLiouvilleIntegral (α : ℂ) (a : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  (Complex.Gamma α)⁻¹ • ∫ y in a..x, ((x - y : ℝ) : ℂ) ^ (α - 1) • f y

/-- README 1.1. The right Riemann–Liouville integral of complex order `α` with end point `b`,
`I^α_{b-} f(x) = Γ(α)⁻¹ ∫_x^b (y - x)^(α-1) f(y) dy`. -/
def riemannLiouvilleIntegralRight (α : ℂ) (b : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  (Complex.Gamma α)⁻¹ • ∫ y in x..b, ((y - x : ℝ) : ℂ) ^ (α - 1) • f y

/-- README 1.1. At real order and base point `0`, the operator is Tau Ceti's
`TauCeti.fractionalIntegral` at every `x ≥ 0`. -/
theorem riemannLiouvilleIntegral_ofReal_zero_eq_fractionalIntegral (μ : ℝ) (f : ℝ → E)
    {x : ℝ} (hx : 0 ≤ x) :
    riemannLiouvilleIntegral (μ : ℂ) 0 f x = TauCeti.fractionalIntegral μ f x := by
  sorry

/-- README 1.1. For `0 < Re α`, `1 ≤ p ≤ ∞` and `f ∈ L^p(a, b)`: the defining integral converges
absolutely at almost every `x ∈ (a, b)`, `I^α_{a+} f ∈ L^p(a, b)`, and Young's bound holds with
the constant `(b - a)^{Re α} / (Re α |Γ(α)|)`. -/
theorem memLp_riemannLiouvilleIntegral {α : ℂ} (hα : 0 < α.re) {a b : ℝ} {p : ℝ≥0∞}
    (hp : 1 ≤ p) {f : ℝ → E} (hf : MemLp f p (volume.restrict (Ioo a b))) :
    (∀ᵐ x ∂volume.restrict (Ioo a b),
        IntegrableOn (fun y ↦ ((x - y : ℝ) : ℂ) ^ (α - 1) • f y) (Ioo a x)) ∧
      MemLp (riemannLiouvilleIntegral α a f) p (volume.restrict (Ioo a b)) ∧
      eLpNorm (riemannLiouvilleIntegral α a f) p (volume.restrict (Ioo a b)) ≤
        ENNReal.ofReal ((b - a) ^ α.re / (α.re * ‖Complex.Gamma α‖)) *
          eLpNorm f p (volume.restrict (Ioo a b)) := by
  sorry

/-- README 1.2. The power rule `I^α_{a+} (y - a)^(β-1) = Γ(β)/Γ(α+β) (x - a)^(α+β-1)`. -/
theorem riemannLiouvilleIntegral_sub_cpow {α β : ℂ} (hα : 0 < α.re) (hβ : 0 < β.re)
    {a x : ℝ} (hx : a < x) :
    riemannLiouvilleIntegral α a (fun y ↦ ((y - a : ℝ) : ℂ) ^ (β - 1)) x =
      Complex.Gamma β / Complex.Gamma (α + β) * ((x - a : ℝ) : ℂ) ^ (α + β - 1) := by
  sorry

/-- README 1.2. The semigroup law almost everywhere on `(a, b)` for integrable data. -/
theorem riemannLiouvilleIntegral_riemannLiouvilleIntegral_ae {α β : ℂ} (hα : 0 < α.re)
    (hβ : 0 < β.re) {a b : ℝ} {f : ℝ → E} (hf : IntegrableOn f (Ioo a b)) :
    riemannLiouvilleIntegral α a (riemannLiouvilleIntegral β a f)
      =ᵐ[volume.restrict (Ioo a b)] riemannLiouvilleIntegral (α + β) a f := by
  sorry

/-- README 1.2. The semigroup law at every point when `Re α + Re β ≥ 1`. -/
theorem riemannLiouvilleIntegral_riemannLiouvilleIntegral_of_one_le {α β : ℂ}
    (hα : 0 < α.re) (hβ : 0 < β.re) (h1 : 1 ≤ α.re + β.re) {a x : ℝ} (hax : a ≤ x)
    {f : ℝ → E} (hf : IntegrableOn f (Ioo a x)) :
    riemannLiouvilleIntegral α a (riemannLiouvilleIntegral β a f) x =
      riemannLiouvilleIntegral (α + β) a f x := by
  sorry

#check @Complex.Gamma_mul_Gamma_eq_betaIntegral
#check @TauCeti.fractionalIntegral_rpow

/-! ## Layer 2: The Riemann–Liouville derivative of complex order -/

/-- README 2.1. The left Riemann–Liouville derivative of complex order `α` with base point `a`,
`D^α_{a+} f = (d/dx)^{m+1} I^{m+1-α}_{a+} f` with `m = ⌊Re α⌋₊`. -/
def riemannLiouvilleDerivFrom (α : ℂ) (a : ℝ) (f : ℝ → E) : ℝ → E :=
  iteratedDeriv (⌊α.re⌋₊ + 1) (riemannLiouvilleIntegral (((⌊α.re⌋₊ + 1 : ℕ) : ℂ) - α) a f)

/-- README 2.1. The power rule `D^α_{a+} (y - a)^β = Γ(β+1)/Γ(β+1-α) (x - a)^(β-α)` for
`Re β > -1`, with `Γ⁻¹ = 0` at the poles. -/
theorem riemannLiouvilleDerivFrom_sub_cpow {α β : ℂ} (hβ : -1 < β.re) {a x : ℝ} (hx : a < x) :
    riemannLiouvilleDerivFrom α a (fun y ↦ ((y - a : ℝ) : ℂ) ^ β) x =
      Complex.Gamma (β + 1) / Complex.Gamma (β + 1 - α) * ((x - a : ℝ) : ℂ) ^ (β - α) := by
  sorry

/-- README 2.1. The derivative is a left inverse of the integral almost everywhere. -/
theorem riemannLiouvilleDerivFrom_riemannLiouvilleIntegral {α : ℂ} (hα : 0 < α.re) {a b : ℝ}
    {f : ℝ → E} (hf : IntegrableOn f (Ioo a b)) :
    riemannLiouvilleDerivFrom α a (riemannLiouvilleIntegral α a f)
      =ᵐ[volume.restrict (Ioo a b)] f := by
  sorry

/-- README 2.1. Injectivity of `I^β_{a+}` on `L¹(a, b)`. -/
theorem ae_eq_zero_of_riemannLiouvilleIntegral {β : ℂ} (hβ : 0 < β.re) {a b : ℝ} {u : ℝ → E}
    (hu : IntegrableOn u (Ioo a b))
    (hz : riemannLiouvilleIntegral β a u =ᵐ[volume.restrict (Ioo a b)] 0) :
    u =ᵐ[volume.restrict (Ioo a b)] 0 := by
  sorry

/-- README 2.2. Marchaud's form of the derivative of a `C¹` function for `0 < Re α < 1`. -/
theorem riemannLiouvilleDerivFrom_eq_marchaud {α : ℂ} (hα0 : 0 < α.re) (hα1 : α.re < 1)
    {a b : ℝ} {φ : ℝ → ℂ} (hφ : ContDiffOn ℝ 1 φ (Icc a b)) {x : ℝ} (hx : x ∈ Ioo a b) :
    riemannLiouvilleDerivFrom α a φ x =
      φ x / (Complex.Gamma (1 - α) * ((x - a : ℝ) : ℂ) ^ α) +
        α / Complex.Gamma (1 - α) *
          ∫ y in a..x, (φ x - φ y) / ((x - y : ℝ) : ℂ) ^ (1 + α) := by
  sorry

/-! ## Layer 3: Abel's integral equation -/

/-- README 3.1. The explicit solution of `I^α_{a+} f = φ` for absolutely continuous `φ`,
`Γ(1-α)⁻¹ [(x - a)^(-α) φ(a) + ∫_a^x (x - y)^(-α) φ'(y) dy]`. -/
def abelSolution (α : ℂ) (a : ℝ) (φ : ℝ → ℂ) (x : ℝ) : ℂ :=
  (Complex.Gamma (1 - α))⁻¹ *
    (((x - a : ℝ) : ℂ) ^ (-α) * φ a + ∫ y in a..x, ((x - y : ℝ) : ℂ) ^ (-α) * deriv φ y)

/-- README 3.1. Solvability of Abel's equation in `L¹(a, b)` for `0 < Re α < 1`. -/
theorem exists_riemannLiouvilleIntegral_eq_iff {α : ℂ} (hα0 : 0 < α.re) (hα1 : α.re < 1)
    {a b : ℝ} {φ : ℝ → ℂ} (hφ : IntegrableOn φ (Ioo a b)) :
    (∃ f, IntegrableOn f (Ioo a b) ∧
        riemannLiouvilleIntegral α a f =ᵐ[volume.restrict (Ioo a b)] φ) ↔
      ∃ g : ℝ → ℂ, AbsolutelyContinuousOnInterval g a b ∧ g a = 0 ∧
        g =ᵐ[volume.restrict (Ioo a b)] riemannLiouvilleIntegral (1 - α) a φ := by
  sorry

/-- README 3.1. For absolutely continuous `φ`, `abelSolution α a φ` is integrable on `(a, b)`
and solves `I^α_{a+} f = φ` there. -/
theorem integrableOn_abelSolution_and_riemannLiouvilleIntegral {α : ℂ} (hα0 : 0 < α.re)
    (hα1 : α.re < 1) {a b : ℝ} {φ : ℝ → ℂ} (hφ : AbsolutelyContinuousOnInterval φ a b) :
    IntegrableOn (abelSolution α a φ) (Ioo a b) ∧
      riemannLiouvilleIntegral α a (abelSolution α a φ) =ᵐ[volume.restrict (Ioo a b)] φ := by
  sorry

/-- README 3.1. The composition `I^α D^α φ = φ - g(a) (x - a)^(α-1)/Γ(α)`, written with an
absolutely continuous representative `g` of `I^{1-α} φ`. -/
theorem riemannLiouvilleIntegral_deriv_ae_eq {α : ℂ} (hα0 : 0 < α.re) (hα1 : α.re < 1)
    {a b : ℝ} {φ g : ℝ → ℂ} (hφ : IntegrableOn φ (Ioo a b))
    (hg : AbsolutelyContinuousOnInterval g a b)
    (heq : g =ᵐ[volume.restrict (Ioo a b)] riemannLiouvilleIntegral (1 - α) a φ) :
    riemannLiouvilleIntegral α a (deriv g) =ᵐ[volume.restrict (Ioo a b)]
      fun x ↦ φ x - g a / Complex.Gamma α * ((x - a : ℝ) : ℂ) ^ (α - 1) := by
  sorry

#check @AbsolutelyContinuousOnInterval.integral_deriv_eq_sub

/-! ## Layer 4: The Weyl integral on the half-line -/

/-- README 4.1. The Weyl (right-sided Liouville) integral of complex order `α`,
`I^α_- f(x) = Γ(α)⁻¹ ∫_0^∞ t^(α-1) f(x + t) dt`. -/
def weylIntegral (α : ℂ) (f : ℝ → E) (x : ℝ) : E :=
  (Complex.Gamma α)⁻¹ • ∫ t in Ioi (0 : ℝ), ((t : ℝ) : ℂ) ^ (α - 1) • f (x + t)

/-- README 4.1. At real order the operator is Tau Ceti's `TauCeti.weylFractionalIntegral`. -/
theorem weylIntegral_ofReal_eq_weylFractionalIntegral (a : ℝ) (f : ℝ → E) (c : ℝ) :
    weylIntegral (a : ℂ) f c = TauCeti.weylFractionalIntegral a f c := by
  sorry

/-- README 4.1. Convergence: if `∫_a^∞ |f(y)| y^{Re α - 1} dy < ∞` with `a > 0`, the integral
defining `I^α_- f(x)` converges absolutely for almost every `x > a`. -/
theorem ae_integrableOn_weylIntegrand {α : ℂ} (hα : 0 < α.re) {a : ℝ} (ha : 0 < a)
    {f : ℝ → E} (hf : IntegrableOn (fun y ↦ y ^ (α.re - 1) • f y) (Ioi a)) :
    ∀ᵐ x ∂volume.restrict (Ioi a),
      IntegrableOn (fun t : ℝ ↦ ((t : ℝ) : ℂ) ^ (α - 1) • f (x + t)) (Ioi 0) := by
  sorry

/-- README 4.1. The semigroup law at a point `x` where `I^{Re α + Re β}_- |f|(x)` is finite. -/
theorem weylIntegral_weylIntegral {α β : ℂ} (hα : 0 < α.re) (hβ : 0 < β.re) {x : ℝ}
    {f : ℝ → E} (hm : AEStronglyMeasurable f)
    (hf : IntegrableOn (fun t ↦ t ^ (α.re + β.re - 1) * ‖f (x + t)‖) (Ioi 0)) :
    weylIntegral α (weylIntegral β f) x = weylIntegral (α + β) f x := by
  sorry

/-- README 4.2. Fractional integration by parts on the half-line,
`∫_0^∞ f I^α_+ φ = ∫_0^∞ φ I^α_- f`, under absolute convergence of the double integral, for every
complex `α` (the identity is Fubini's theorem; at the poles of `Γ` both sides are `0`). -/
theorem integral_mul_riemannLiouvilleIntegral_eq_integral_mul_weylIntegral {α : ℂ}
    {f φ : ℝ → ℂ} (hfm : AEStronglyMeasurable f) (hφm : AEStronglyMeasurable φ)
    (h : IntegrableOn (fun p : ℝ × ℝ ↦ ‖f p.1‖ * (p.1 - p.2) ^ (α.re - 1) * ‖φ p.2‖)
      {p | 0 < p.2 ∧ p.2 < p.1}) :
    ∫ x in Ioi 0, f x * riemannLiouvilleIntegral α 0 φ x =
      ∫ x in Ioi 0, φ x * weylIntegral α f x := by
  sorry

/-- README 4.2. The power pair `I^α_- y^(-μ) = Γ(μ-α)/Γ(μ) x^(α-μ)` for `0 < Re α < Re μ`. -/
theorem weylIntegral_cpow_neg {α μ : ℂ} (hα : 0 < α.re) (hαμ : α.re < μ.re) {x : ℝ}
    (hx : 0 < x) :
    weylIntegral α (fun y ↦ ((y : ℝ) : ℂ) ^ (-μ)) x =
      Complex.Gamma (μ - α) / Complex.Gamma μ * ((x : ℝ) : ℂ) ^ (α - μ) := by
  sorry

#check @TauCeti.eqOn_of_eqOn_weylFractionalIntegral
#check @TauCeti.exists_weylFractionalIntegral_eqOn

/-! ## Layer 5: Mellin transforms of fractional integrals -/

/-- README 5.1. `mellin (I^α_+ f) s = Γ(1-α-s)/Γ(1-s) · mellin f (s+α)` for
`Re s + Re α < 1` and `f ∈ X_{Re s + Re α}`. -/
theorem hasMellin_riemannLiouvilleIntegral {α s : ℂ} (hα : 0 < α.re)
    (hs : s.re + α.re < 1) {f : ℝ → ℂ} (hf : MellinConvergent f (s + α)) :
    HasMellin (riemannLiouvilleIntegral α 0 f) s
      (Complex.Gamma (1 - α - s) / Complex.Gamma (1 - s) * mellin f (s + α)) := by
  sorry

/-- README 5.1. `mellin (I^α_- f) s = Γ(s)/Γ(s+α) · mellin f (s+α)` for `Re s > 0` and
`f ∈ X_{Re s + Re α}`. -/
theorem hasMellin_weylIntegral {α s : ℂ} (hα : 0 < α.re) (hs : 0 < s.re) {f : ℝ → ℂ}
    (hf : MellinConvergent f (s + α)) :
    HasMellin (weylIntegral α f) s
      (Complex.Gamma s / Complex.Gamma (s + α) * mellin f (s + α)) := by
  sorry

#check @mellin_cpow_smul
#check @mellin_comp_inv

/-! ## Layer 6: Erdélyi–Kober operators -/

/-- README 6.1. The left Erdélyi–Kober integral
`I^α_η f(t) = 2 t^{-2α-2η} Γ(α)⁻¹ ∫_0^t (t² - r²)^(α-1) r^(2η+1) f(r) dr`. -/
def erdelyiKoberIntegral (α η : ℂ) (f : ℝ → E) (t : ℝ) : E :=
  (2 * ((t : ℝ) : ℂ) ^ (-2 * α - 2 * η) / Complex.Gamma α) •
    ∫ r in Ioo 0 t, (((t ^ 2 - r ^ 2 : ℝ) : ℂ) ^ (α - 1) * ((r : ℝ) : ℂ) ^ (2 * η + 1)) • f r

/-- README 6.1. The right Erdélyi–Kober integral
`K^α_η f(t) = 2 t^{2η} Γ(α)⁻¹ ∫_t^∞ (r² - t²)^(α-1) r^(-2α-2η+1) f(r) dr`. -/
def erdelyiKoberIntegralRight (α η : ℂ) (f : ℝ → E) (t : ℝ) : E :=
  (2 * ((t : ℝ) : ℂ) ^ (2 * η) / Complex.Gamma α) •
    ∫ r in Ioi t, (((r ^ 2 - t ^ 2 : ℝ) : ℂ) ^ (α - 1) * ((r : ℝ) : ℂ) ^ (-2 * α - 2 * η + 1)) •
      f r

/-- README 6.1. The quadratic left operator
`I^α_{+,2} f(t) = 2 Γ(α)⁻¹ ∫_0^t (t² - r²)^(α-1) f(r) r dr`. -/
def riemannLiouvilleIntegralSq (α : ℂ) (f : ℝ → E) (t : ℝ) : E :=
  (2 / Complex.Gamma α) •
    ∫ r in Ioo 0 t, (((t ^ 2 - r ^ 2 : ℝ) : ℂ) ^ (α - 1) * (r : ℂ)) • f r

/-- README 6.1. The quadratic right operator
`I^α_{-,2} f(t) = 2 Γ(α)⁻¹ ∫_t^∞ (r² - t²)^(α-1) f(r) r dr`. -/
def weylIntegralSq (α : ℂ) (f : ℝ → E) (t : ℝ) : E :=
  (2 / Complex.Gamma α) •
    ∫ r in Ioi t, (((r ^ 2 - t ^ 2 : ℝ) : ℂ) ^ (α - 1) * (r : ℂ)) • f r

/-- README 6.1. `I^α_{+,2} f(t) = I^α_+ (f ∘ √·)(t²)` for `t > 0`. -/
theorem riemannLiouvilleIntegralSq_eq_riemannLiouvilleIntegral_comp_sqrt (α : ℂ) (f : ℝ → E)
    {t : ℝ} (ht : 0 < t) :
    riemannLiouvilleIntegralSq α f t =
      riemannLiouvilleIntegral α 0 (fun u ↦ f (Real.sqrt u)) (t ^ 2) := by
  sorry

/-- README 6.1. `I^α_{-,2} f(t) = I^α_- (f ∘ √·)(t²)` for `t > 0`. -/
theorem weylIntegralSq_eq_weylIntegral_comp_sqrt (α : ℂ) (f : ℝ → E) {t : ℝ} (ht : 0 < t) :
    weylIntegralSq α f t = weylIntegral α (fun u ↦ f (Real.sqrt u)) (t ^ 2) := by
  sorry

/-- README 6.1. The power pair
`I^α_η r^λ = Γ(η + λ/2 + 1)/Γ(η + λ/2 + 1 + α) t^λ` for `Re (η + λ/2) > -1`. -/
theorem erdelyiKoberIntegral_cpow {α η lam : ℂ} (hα : 0 < α.re)
    (hηl : -1 < (η + lam / 2).re) {t : ℝ} (ht : 0 < t) :
    erdelyiKoberIntegral α η (fun r ↦ ((r : ℝ) : ℂ) ^ lam) t =
      Complex.Gamma (η + lam / 2 + 1) / Complex.Gamma (η + lam / 2 + 1 + α) *
        ((t : ℝ) : ℂ) ^ lam := by
  sorry

/-- README 6.1. The composition law `I^β_{η+α} I^α_η f = I^{α+β}_η f` for continuous `f` with
compact support in `(0, ∞)`. -/
theorem erdelyiKoberIntegral_erdelyiKoberIntegral {α β η : ℂ} (hα : 0 < α.re)
    (hβ : 0 < β.re) {f : ℝ → E} (hfC : Continuous f) (hc : HasCompactSupport f)
    (hs : tsupport f ⊆ Ioi 0) {t : ℝ} (ht : 0 < t) :
    erdelyiKoberIntegral β (η + α) (erdelyiKoberIntegral α η f) t =
      erdelyiKoberIntegral (α + β) η f t := by
  sorry

/-- README 6.2. The Erdélyi–Kober operator of every complex order `α`, by the recursion
`I^α_η f = t^{-2(α+η)} D^m t^{2(α+m+η)} I^{α+m}_η f` with `D = (2t)⁻¹ d/dt` and
`m = ⌊-Re α⌋₊ + 1`, so that `Re (α + m) > 0`. -/
def erdelyiKober (α η : ℂ) (f : ℝ → E) (t : ℝ) : E :=
  ((t : ℝ) : ℂ) ^ (-2 * (α + η)) •
    ((fun g : ℝ → E ↦ fun s : ℝ ↦ ((2 * s)⁻¹ : ℝ) • deriv g s)^[⌊-α.re⌋₊ + 1]
      (fun s : ℝ ↦ ((s : ℝ) : ℂ) ^ (2 * (α + ((⌊-α.re⌋₊ + 1 : ℕ) : ℂ) + η)) •
        erdelyiKoberIntegral (α + ((⌊-α.re⌋₊ + 1 : ℕ) : ℂ)) η f s)) t

/-- README 6.2. For `Re α > 0` the operator of every order agrees with the integral. -/
theorem erdelyiKober_eq_erdelyiKoberIntegral {α η : ℂ} (hα : 0 < α.re) {f : ℝ → E}
    (hf : ContDiff ℝ ∞ f) (hc : HasCompactSupport f) (hs : tsupport f ⊆ Ioi 0) {t : ℝ}
    (ht : 0 < t) :
    erdelyiKober α η f t = erdelyiKoberIntegral α η f t := by
  sorry

/-- README 6.2. The inverse of `I^α_η` is `I^{-α}_{η+α}`. -/
theorem erdelyiKober_neg_erdelyiKoberIntegral {α η : ℂ} (hα : 0 < α.re) {f : ℝ → E}
    (hf : ContDiff ℝ ∞ f) (hc : HasCompactSupport f) (hs : tsupport f ⊆ Ioi 0) {t : ℝ}
    (ht : 0 < t) :
    erdelyiKober (-α) (η + α) (erdelyiKoberIntegral α η f) t = f t := by
  sorry

/-! ## Layer 7: The Abel transform -/

/-- README 7.1. The Abel transform of a radial profile,
`A f(x) = 2 ∫_x^∞ f(r) r (r² - x²)^(-1/2) dr`. -/
def euclideanAbelTransform {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] (f : ℝ → F)
    (x : ℝ) : F :=
  (2 : ℝ) • ∫ r in Ioi x, (r * (r ^ 2 - x ^ 2) ^ (-(1 / 2 : ℝ))) • f r

/-- README 7.1. `A f = √π I^{1/2}_{-,2} f` on `(0, ∞)`; an interface lemma (the definition of
`I^{1/2}_{-,2}` and `Γ(1/2) = √π`). -/
theorem euclideanAbelTransform_eq_weylIntegralSq (f : ℝ → E) {x : ℝ} (hx : 0 < x) :
    euclideanAbelTransform f x = ((Real.sqrt π : ℝ) : ℂ) • weylIntegralSq (1 / 2) f x := by
  sorry

/-- README 7.1. The Gaussian pair `A [e^{-π r²}] = e^{-π x²}`. -/
theorem euclideanAbelTransform_gaussian {x : ℝ} (hx : 0 < x) :
    euclideanAbelTransform (fun r ↦ Real.exp (-(π * r ^ 2))) x = Real.exp (-(π * x ^ 2)) := by
  sorry

/-- README 7.1. The disc pair `A [1_{[0,a)}] = 2 (a² - x²)^{1/2}` (zero for `x ≥ a`). -/
theorem euclideanAbelTransform_indicator {a x : ℝ} (ha : 0 ≤ a) (hx : 0 < x) :
    euclideanAbelTransform ((Ico 0 a).indicator (fun _ ↦ (1 : ℝ))) x =
      2 * Real.sqrt (a ^ 2 - x ^ 2) := by
  sorry

/-- README 7.2. Inversion: for `r f(r)` integrable on `(0, ∞)`,
`d/dr ∫_r^∞ x (x² - r²)^(-1/2) A f(x) dx = -π r f(r)` at almost every `r > 0`. -/
theorem ae_hasDerivAt_euclideanAbelTransform_inversion {f : ℝ → E}
    (hf : IntegrableOn (fun r ↦ r • f r) (Ioi 0)) :
    ∀ᵐ r ∂volume.restrict (Ioi 0),
      HasDerivAt
        (fun r ↦ ∫ x in Ioi r, (x / Real.sqrt (x ^ 2 - r ^ 2)) • euclideanAbelTransform f x)
        ((-(π * r)) • f r) r := by
  sorry

/-- README 7.2. The derivative form of the inversion,
`f(r) = -π⁻¹ ∫_r^∞ (A f)'(x) (x² - r²)^(-1/2) dx`, for `C¹` data with compact support. -/
theorem euclideanAbelTransform_inversion_deriv {f : ℝ → ℂ} (hf : ContDiff ℝ 1 f)
    (hc : HasCompactSupport f) {r : ℝ} (hr : 0 < r) :
    f r = -(π⁻¹ : ℂ) *
      ∫ x in Ioi r, deriv (euclideanAbelTransform f) x / Real.sqrt (x ^ 2 - r ^ 2) := by
  sorry

#check @IntervalIntegrable.ae_hasDerivAt_integral

end TauCetiRoadmap.FractionalIntegralsAndAbelIntegralEquations
