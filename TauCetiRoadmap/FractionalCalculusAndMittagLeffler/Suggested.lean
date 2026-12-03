module

public import Mathlib
public import TauCeti.Analysis.CompletelyMonotone.Basic
public import TauCeti.Analysis.CompletelyMonotone.Laplace.Representation
public import TauCeti.Analysis.CompletelyMonotone.Bernstein.HausdorffBernsteinWidder
public import TauCeti.Analysis.CompletelyMonotone.Bernstein.Power
public import TauCeti.Analysis.CompletelyMonotone.Composition
public import TauCeti.Analysis.CompletelyMonotone.Closure
public import TauCeti.Analysis.Contour.Residue.Cycle
public import TauCeti.Analysis.Contour.Winding.StarConvex

/-!
# Fractional calculus and Mittag-Leffler functions: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other headlines are
targets of the same standing, stated there in prose with their locators or proof routes, and are
not stated here.

The conventions of the README are used throughout. The Riemann–Liouville integral is Tau Ceti's
`fractionalIntegral` and the Laplace-transform predicate is Tau Ceti's `HasLaplace`; both are copied
verbatim below so that this file compiles against the pinned Tau Ceti, and an implementation uses
the Tau Ceti declarations. Orders are real, the base point is `0`, and statements about derivatives
are made at points `x > 0`. The Riemann–Liouville derivative uses the integer `⌊α⌋₊ + 1` and the
Caputo derivative subtracts the Taylor polynomial of degree `⌈α⌉₊ - 1`, so both are defined at every
order `α ≥ 0` without a case split. The Mittag-Leffler function has a real first parameter and a
complex second parameter, and its reciprocal-Gamma coefficients use Mathlib's `Complex.Gamma`, which
vanishes at the poles, so that `z ^ k / Complex.Gamma w` is the value `0` of `1/Γ` there. The
definitions carry no `sorry`. The implementation namespace of the README is `TauCeti`; the
prototypes live in this roadmap's namespace.

Prose targets of the README (no Lean name): the commutativity `I^μ I^ν = I^ν I^μ`; the power
rule `I^μ t^β = Γ(β + 1) / Γ(β + μ + 1) x^(β + μ)`; the complex Laplace transform `Γ(w) s^(-w)`
of `t^(w-1)` for `Re w, Re s > 0`; the Laplace rule for derivatives; the composition
`D^μ D^ν f = D^(μ+ν) f` for `f = I^(μ+ν) φ`; `I^α D^α f = f` for `f = I^α φ`; the Laplace rule
for the Riemann–Liouville derivative of order in `(0, 1)`; the identity
`E_α(λ t^α) = 1 + λ I^α[E_α(λ s^α)](t)`; the sum over roots of unity
`∑_{h<m} E_{α,β}(z e^{2πih/m}) = m E_{mα,β}(z^m)`; the solution of the Caputo initial value
problem of order `α ∈ (m - 1, m)` with `m` initial values; the mixture tool of complete
monotonicity (the negative derivative and the Laplace transform of a measure with finite moments
are Tau Ceti's); the continuous complete monotonicity on `(0, ∞)` of the relaxation
function `E_α(-λ t^α)`, `λ > 0`, for `0 < α ≤ 1`, with `0 < E_α(-x) ≤ 1`; the Laplace
transform of `E_α(-t^α)` on the whole half-plane `Re s > 0`; and the Stieltjes form
`∫₀^∞ K_α(r) / (s + r) dr = s^(α-1) / (s^α + 1)` of the spectral density.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Set Topology
open scoped Nat Real NNReal

namespace TauCetiRoadmap.FractionalCalculusAndMittagLeffler

/-! ## Definitions copied from Tau Ceti -/

section Copies

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Verbatim copy of Tau Ceti's definition `TauCeti.fractionalIntegral`, so that this file
compiles against the pinned Tau Ceti: the Riemann–Liouville fractional integral of order `μ`
(DLMF 2.6.33), `I^μ g(x) = Γ(μ)⁻¹ ∫₀^x (x - t)^(μ - 1) g(t) dt`. -/
def fractionalIntegral (μ : ℝ) (g : ℝ → E) (x : ℝ) : E :=
  (Real.Gamma μ)⁻¹ • ∫ t in (0 : ℝ)..x, (x - t) ^ (μ - 1) • g t

end Copies

section CopiesLaplace

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SMul ℂ E]

/-- Verbatim copy of Tau Ceti's definition `TauCeti.HasLaplace`, so that this file compiles
against the pinned Tau Ceti: `HasLaplace f s z μ` asserts that
`t ↦ Complex.exp (-s * t) • f t` is Bochner-integrable with respect to `μ` and has integral `z`.
With the default measure `volume.restrict (Ioi 0)`, this is the one-sided Laplace transform
`∫₀^∞ exp (-s t) • f t dt = z` at complex parameter `s`. -/
def HasLaplace (f : ℝ → E) (s : ℂ) (z : E) (μ : Measure ℝ := volume.restrict (Ioi 0)) : Prop :=
  Integrable (fun t : ℝ ↦ Complex.exp (-s * t) • f t) μ ∧
    ∫ t : ℝ, Complex.exp (-s * t) • f t ∂μ = z

end CopiesLaplace

/-! ## Layer 1: Riemann–Liouville integrals -/

section RiemannLiouvilleIntegral

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- 1.1 (Diethelm, Theorem 2.1, and its proof): for `μ > 0` and `f` integrable on `(0, T]`, the
integral defining `I^μ f x` converges absolutely for almost every `x ∈ (0, T]`, `I^μ f` is
integrable on `(0, T]`, and `‖I^μ f‖_{L¹(0,T)} ≤ T^μ / Γ(μ + 1) ‖f‖_{L¹(0,T)}`. -/
theorem integrableOn_fractionalIntegral {μ T : ℝ} (hμ : 0 < μ) {f : ℝ → E}
    (hf : IntegrableOn f (Ioc 0 T)) :
    (∀ᵐ x ∂(volume.restrict (Ioc 0 T)),
      IntervalIntegrable (fun t ↦ (x - t) ^ (μ - 1) • f t) volume 0 x) ∧
    IntegrableOn (fractionalIntegral μ f) (Ioc 0 T) ∧
    ∫ x in Ioc 0 T, ‖fractionalIntegral μ f x‖ ≤
      T ^ μ / Real.Gamma (μ + 1) * ∫ x in Ioc 0 T, ‖f x‖ := by
  sorry

/-- 1.1 (Diethelm, Theorem 2.2): the semigroup law `I^μ I^ν f = I^(μ+ν) f` almost everywhere on
`(0, T]`, for `μ, ν > 0` and `f` integrable on `(0, T]`. -/
theorem fractionalIntegral_fractionalIntegral_ae {μ ν T : ℝ} (hμ : 0 < μ) (hν : 0 < ν)
    {f : ℝ → E} (hf : IntegrableOn f (Ioc 0 T)) :
    ∀ᵐ x ∂(volume.restrict (Ioc 0 T)),
      fractionalIntegral μ (fractionalIntegral ν f) x = fractionalIntegral (μ + ν) f x := by
  sorry

/-- 1.1 (Diethelm, Theorem 2.2, second sentence): the semigroup law holds at every
`x ∈ (0, T]` when `μ + ν ≥ 1` or `f` is continuous on `[0, T]`. -/
theorem fractionalIntegral_fractionalIntegral {μ ν T : ℝ} (hμ : 0 < μ) (hν : 0 < ν)
    {f : ℝ → E} (hf : IntegrableOn f (Ioc 0 T)) (h : 1 ≤ μ + ν ∨ ContinuousOn f (Icc 0 T))
    {x : ℝ} (hx : x ∈ Ioc 0 T) :
    fractionalIntegral μ (fractionalIntegral ν f) x = fractionalIntegral (μ + ν) f x := by
  sorry

/-- 1.2: for `μ > 0` and `f` continuous on `[0, T]`, `I^μ f` is continuous on `[0, T]`, and
`‖I^μ f x‖ ≤ M x^μ / Γ(μ + 1)` on `[0, T]` whenever `‖f‖ ≤ M` there. -/
theorem continuousOn_fractionalIntegral {μ T : ℝ} (hμ : 0 < μ) {f : ℝ → E}
    (hf : ContinuousOn f (Icc 0 T)) :
    ContinuousOn (fractionalIntegral μ f) (Icc 0 T) ∧
    ∀ M : ℝ, (∀ t ∈ Icc 0 T, ‖f t‖ ≤ M) →
      ∀ x ∈ Icc 0 T, ‖fractionalIntegral μ f x‖ ≤ M * x ^ μ / Real.Gamma (μ + 1) := by
  sorry

/-- 1.3 (Diethelm, Theorem 7.1): for `α > 0` and `Re s > 0`, if `f` has Laplace transform `F`
at `s` (absolutely convergent), then `I^α f` has Laplace transform `s^(-α) F` at `s`. -/
theorem hasLaplace_fractionalIntegral {α : ℝ} (hα : 0 < α) {f : ℝ → ℂ} {s : ℂ}
    (hs : 0 < s.re) {F : ℂ} (hF : HasLaplace f s F) :
    HasLaplace (fractionalIntegral α f) s (s ^ (-(α : ℂ)) * F) := by
  sorry

end RiemannLiouvilleIntegral

/-! ## Layer 2: the Riemann–Liouville derivative -/

section RiemannLiouvilleDerivative

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The Riemann–Liouville derivative of order `α ≥ 0`, `D^α f = D^m I^(m - α) f` with
`m = ⌊α⌋₊ + 1` (Diethelm, Definition 2.2 and Lemma 2.11). For integer `α = n` it is
`D^(n+1) I^1 f`, which is the ordinary `n`-th derivative at `x > 0` of an `f` continuous on
`[0, ∞)` and of class `C^n` on `(0, ∞)`. -/
def riemannLiouvilleDeriv (α : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  iteratedDeriv (⌊α⌋₊ + 1) (fractionalIntegral (((⌊α⌋₊ + 1 : ℕ) : ℝ) - α) f) x

variable [CompleteSpace E]

/-- 2.1: at integer order the Riemann–Liouville derivative is the ordinary iterated
derivative. -/
theorem riemannLiouvilleDeriv_natCast (n : ℕ) {f : ℝ → E} (hf : ContinuousOn f (Ici 0))
    (hf' : ContDiffOn ℝ n f (Ioi 0)) {x : ℝ} (hx : 0 < x) :
    riemannLiouvilleDeriv n f x = iteratedDeriv n f x := by
  sorry

/-- 2.1 (Diethelm, Example 2.4): `D^α t^β = Γ(β + 1)/Γ(β + 1 - α) x^(β - α)` for `α ≥ 0`,
`β > -1`, `x > 0`, with the reciprocal Gamma function `0` at its poles. -/
theorem riemannLiouvilleDeriv_rpow {α β : ℝ} (hα : 0 ≤ α) (hβ : -1 < β) {x : ℝ} (hx : 0 < x) :
    riemannLiouvilleDeriv α (fun t : ℝ ↦ t ^ β) x =
      Real.Gamma (β + 1) * (Real.Gamma (β + 1 - α))⁻¹ * x ^ (β - α) := by
  sorry

/-- 2.2 (Diethelm, Theorem 2.14): the Riemann–Liouville derivative is a left inverse of the
Riemann–Liouville integral, `D^α I^α f = f` almost everywhere on `(0, T]`. -/
theorem riemannLiouvilleDeriv_fractionalIntegral {α T : ℝ} (hα : 0 < α) {f : ℝ → E}
    (hf : IntegrableOn f (Ioc 0 T)) :
    ∀ᵐ x ∂(volume.restrict (Ioc 0 T)),
      riemannLiouvilleDeriv α (fractionalIntegral α f) x = f x := by
  sorry

/-- 2.2 (Diethelm, Theorem 2.23): for `0 < α < 1`, `f` integrable on `(0, T]` and `I^(1 - α) f`
equal on `(0, T]` to a function `g` absolutely continuous on `[0, T]`,
`I^α D^α f = f - g(0) x^(α - 1) / Γ(α)` almost everywhere on `(0, T]`. -/
theorem fractionalIntegral_riemannLiouvilleDeriv {α T : ℝ} (hα : 0 < α) (hα1 : α < 1)
    {f g : ℝ → ℝ} (hf : IntegrableOn f (Ioc 0 T)) (hg : AbsolutelyContinuousOnInterval g 0 T)
    (hgf : EqOn g (fractionalIntegral (1 - α) f) (Ioc 0 T)) :
    ∀ᵐ x ∂(volume.restrict (Ioc 0 T)),
      fractionalIntegral α (riemannLiouvilleDeriv α f) x =
        f x - g 0 / Real.Gamma α * x ^ (α - 1) := by
  sorry

end RiemannLiouvilleDerivative

/-! ## Layer 3: the Caputo derivative -/

section Caputo

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The Caputo derivative of order `α ≥ 0`: the Riemann–Liouville derivative of `f` minus its
Taylor polynomial of degree `⌈α⌉₊ - 1` at `0`, with one-sided derivatives within `[0, ∞)`
(Diethelm, Definition 3.2). -/
def caputoDeriv (α : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  riemannLiouvilleDeriv α
    (fun t ↦ f t - ∑ k ∈ Finset.range ⌈α⌉₊, (t ^ k / (k ! : ℝ)) • iteratedDerivWithin k f (Ici 0) 0)
    x

variable [CompleteSpace E]

/-- 3.1 (Diethelm, Theorem 3.1): for `m - 1 < α < m` and `f` of class `C^m` on `[0, ∞)`,
`D_*^α f = I^(m - α) f^(m)` at every `x > 0`. -/
theorem caputoDeriv_eq_fractionalIntegral {α : ℝ} {m : ℕ} (hα : 0 < α) (hm : (m : ℝ) - 1 < α)
    (hm' : α < m) {f : ℝ → E} (hf : ContDiffOn ℝ m f (Ici 0)) {x : ℝ} (hx : 0 < x) :
    caputoDeriv α f x = fractionalIntegral (m - α) (iteratedDerivWithin m f (Ici 0)) x := by
  sorry

/-- 3.1 (Diethelm, Lemma 3.4): for `m - 1 < α ≤ m` and `f` of class `C^m` on `[0, ∞)`,
`D_*^α f x = D^α f x - ∑_{k<m} f^(k)(0) x^(k - α) / Γ(k - α + 1)` at every `x > 0`. -/
theorem caputoDeriv_eq_riemannLiouvilleDeriv_sub {α : ℝ} {m : ℕ} (hα : 0 ≤ α)
    (hm : (m : ℝ) - 1 < α) (hm' : α ≤ m) {f : ℝ → E} (hf : ContDiffOn ℝ m f (Ici 0)) {x : ℝ}
    (hx : 0 < x) :
    caputoDeriv α f x = riemannLiouvilleDeriv α f x -
      ∑ k ∈ Finset.range m,
        ((Real.Gamma (k - α + 1))⁻¹ * x ^ ((k : ℝ) - α)) • iteratedDerivWithin k f (Ici 0) 0 := by
  sorry

/-- 3.1 (Diethelm, Example 3.1): `D_*^α t^β = Γ(β + 1)/Γ(β + 1 - α) x^(β - α)` for
`β > ⌈α⌉₊ - 1`. -/
theorem caputoDeriv_rpow {α β : ℝ} (hα : 0 < α) (hβ : (⌈α⌉₊ : ℝ) - 1 < β) {x : ℝ} (hx : 0 < x) :
    caputoDeriv α (fun t : ℝ ↦ t ^ β) x =
      Real.Gamma (β + 1) * (Real.Gamma (β + 1 - α))⁻¹ * x ^ (β - α) := by
  sorry

/-- 3.2 (Diethelm, Theorem 3.7): for `f` continuous on `[0, ∞)` and `α > 0`,
`D_*^α I^α f = f` at every `x > 0`. -/
theorem caputoDeriv_fractionalIntegral {α : ℝ} (hα : 0 < α) {f : ℝ → E}
    (hf : ContinuousOn f (Ici 0)) {x : ℝ} (hx : 0 < x) :
    caputoDeriv α (fractionalIntegral α f) x = f x := by
  sorry

/-- 3.2 (Diethelm, Theorem 3.8): for `m - 1 < α ≤ m`, `α > 0` and `f` of class `C^m` on
`[0, ∞)`, `I^α D_*^α f = f - ∑_{k<m} f^(k)(0) x^k / k!` at every `x > 0`. -/
theorem fractionalIntegral_caputoDeriv {α : ℝ} {m : ℕ} (hα : 0 < α) (hm : (m : ℝ) - 1 < α)
    (hm' : α ≤ m) {f : ℝ → E} (hf : ContDiffOn ℝ m f (Ici 0)) {x : ℝ} (hx : 0 < x) :
    fractionalIntegral α (caputoDeriv α f) x =
      f x - ∑ k ∈ Finset.range m, (x ^ k / (k ! : ℝ)) • iteratedDerivWithin k f (Ici 0) 0 := by
  sorry

/-- 3.3 (Diethelm, Theorem 7.1; Gorenflo–Kilbas–Mainardi–Rogosin, (E.4.13)): for
`m - 1 < α ≤ m`, `α > 0`, `f` of class `C^m` on `[0, ∞)` with `e^(-σt) f^(k)` integrable on
`(0, ∞)` for `k ≤ m`, and `Re s > max 0 σ`,
`𝓛[D_*^α f](s) = s^α 𝓛f(s) - ∑_{k<m} s^(α-1-k) f^(k)(0)`. -/
theorem hasLaplace_caputoDeriv {α σ : ℝ} {m : ℕ} (hα : 0 < α) (hm : (m : ℝ) - 1 < α)
    (hm' : α ≤ m) {f : ℝ → ℂ} (hf : ContDiffOn ℝ m f (Ici 0))
    (hexp : ∀ k ≤ m,
      IntegrableOn (fun t ↦ Real.exp (-(σ * t)) * ‖iteratedDerivWithin k f (Ici 0) t‖) (Ioi 0))
    {s : ℂ} (hs : max 0 σ < s.re) {F : ℂ} (hF : HasLaplace f s F) :
    HasLaplace (caputoDeriv α f) s
      (s ^ (α : ℂ) * F -
        ∑ k ∈ Finset.range m, s ^ ((α : ℂ) - 1 - k) * iteratedDerivWithin k f (Ici 0) 0) := by
  sorry

end Caputo

/-! ## Layer 4: the Mittag-Leffler function -/

section MittagLeffler

/-- The two-parameter Mittag-Leffler function `E_{α,β}(z) = ∑ z^k / Γ(αk + β)`
(Gorenflo–Kilbas–Mainardi–Rogosin (4.1.1); DLMF 10.46.3). `E_{α,1}` is the one-parameter
function `E_α`. -/
def mittagLeffler (α : ℝ) (β z : ℂ) : ℂ :=
  ∑' k : ℕ, z ^ k / Complex.Gamma (α * k + β)

/-- 4.1 (Diethelm, Theorem 4.1): for `α > 0` and every complex `β` the series converges at every
`z`, and `E_{α,β}` is entire. -/
theorem differentiable_mittagLeffler {α : ℝ} (hα : 0 < α) (β : ℂ) :
    (∀ z : ℂ, HasSum (fun k : ℕ ↦ z ^ k / Complex.Gamma (α * k + β)) (mittagLeffler α β z)) ∧
    Differentiable ℂ (mittagLeffler α β) := by
  sorry

/-- 4.1 (Gorenflo–Kilbas–Mainardi–Rogosin (4.2.3)): `E_{α,β}(z) = 1/Γ(β) + z E_{α,α+β}(z)`. -/
theorem mittagLeffler_eq_inv_gamma_add_mul {α : ℝ} (hα : 0 < α) (β z : ℂ) :
    mittagLeffler α β z = (Complex.Gamma β)⁻¹ + z * mittagLeffler α (α + β) z := by
  sorry

/-- 4.1 (Gorenflo–Kilbas–Mainardi–Rogosin (4.2.4)):
`E_{α,β}(z) = β E_{α,β+1}(z) + α z E'_{α,β+1}(z)`. -/
theorem mittagLeffler_eq_mul_add_mul_deriv {α : ℝ} (hα : 0 < α) (β z : ℂ) :
    mittagLeffler α β z =
      β * mittagLeffler α (β + 1) z + α * z * deriv (mittagLeffler α (β + 1)) z := by
  sorry

/-- 4.1 (Gorenflo–Kilbas–Mainardi–Rogosin (4.3.1), `m = 1`): for `t > 0`,
`d/dt [t^(β-1) E_{α,β}(λ t^α)] = t^(β-2) E_{α,β-1}(λ t^α)`. -/
theorem hasDerivAt_rpow_mul_mittagLeffler {α : ℝ} (hα : 0 < α) (β c : ℂ) {t : ℝ} (ht : 0 < t) :
    HasDerivAt (fun t : ℝ ↦ (t : ℂ) ^ (β - 1) * mittagLeffler α β (c * ((t ^ α : ℝ) : ℂ)))
      ((t : ℂ) ^ (β - 2) * mittagLeffler α (β - 1) (c * ((t ^ α : ℝ) : ℂ))) t := by
  sorry

/-- 4.2 (order at most `1/α`, type at most `1`): for every `ε > 0` there is `C` with
`‖E_{α,β}(z)‖ ≤ C exp((1 + ε) ‖z‖^(1/α))` for all `z`. -/
theorem norm_mittagLeffler_le {α : ℝ} (hα : 0 < α) (β : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, ∀ z : ℂ, ‖mittagLeffler α β z‖ ≤ C * Real.exp ((1 + ε) * ‖z‖ ^ α⁻¹) := by
  sorry

/-- 4.2 (order at least `1/α`, type at least `1`): for every `ε > 0` and all large `r` some `z`
with `‖z‖ = r` has `‖E_{α,β}(z)‖ ≥ exp((1 - ε) r^(1/α))`. -/
theorem exists_norm_mittagLeffler_ge {α : ℝ} (hα : 0 < α) (β : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ r in atTop, ∃ z : ℂ, ‖z‖ = r ∧
      Real.exp ((1 - ε) * r ^ α⁻¹) ≤ ‖mittagLeffler α β z‖ := by
  sorry

/-- 4.3 (Gorenflo–Kilbas–Mainardi–Rogosin (4.10.1), with the half-plane corrected): for `α > 0`,
`Re β > 0` and `Re s > |λ|^(1/α)`, the Laplace transform of `t^(β-1) E_{α,β}(λ t^α)` is
`s^(α-β) / (s^α - λ)`. -/
theorem hasLaplace_rpow_mul_mittagLeffler {α : ℝ} (hα : 0 < α) {β : ℂ} (hβ : 0 < β.re) (c : ℂ)
    {s : ℂ} (hs : ‖c‖ ^ α⁻¹ < s.re) :
    HasLaplace (fun t : ℝ ↦ (t : ℂ) ^ (β - 1) * mittagLeffler α β (c * ((t ^ α : ℝ) : ℂ))) s
      (s ^ ((α : ℂ) - β) / (s ^ (α : ℂ) - c)) := by
  sorry

/-- 4.3 (Gorenflo–Kilbas–Mainardi–Rogosin (4.4.5), (4.10.8)): for `μ, α > 0`, `Re β > 0`, `x > 0`,
`I^μ[t^(β-1) E_{α,β}(λ t^α)](x) = x^(β+μ-1) E_{α,β+μ}(λ x^α)`. -/
theorem fractionalIntegral_rpow_mul_mittagLeffler {α μ : ℝ} (hα : 0 < α) (hμ : 0 < μ) {β : ℂ}
    (hβ : 0 < β.re) (c : ℂ) {x : ℝ} (hx : 0 < x) :
    fractionalIntegral μ
        (fun t : ℝ ↦ (t : ℂ) ^ (β - 1) * mittagLeffler α β (c * ((t ^ α : ℝ) : ℂ))) x =
      (x : ℂ) ^ (β + μ - 1) * mittagLeffler α (β + μ) (c * ((x ^ α : ℝ) : ℂ)) := by
  sorry

end MittagLeffler

/-! ## Layer 5: fractional relaxation and the Abel–Volterra equation -/

section Relaxation

/-- 5.1 (Diethelm, Theorem 4.3, for real `λ`): `t ↦ E_α(λ t^α)` is an eigenfunction of the
Caputo derivative, `D_*^α E_α(λ t^α) = λ E_α(λ x^α)` at every `x > 0`, for every `α > 0` and
complex `λ`. -/
theorem caputoDeriv_mittagLeffler {α : ℝ} (hα : 0 < α) (c : ℂ) {x : ℝ} (hx : 0 < x) :
    caputoDeriv α (fun t : ℝ ↦ mittagLeffler α 1 (c * ((t ^ α : ℝ) : ℂ))) x =
      c * mittagLeffler α 1 (c * ((x ^ α : ℝ) : ℂ)) := by
  sorry

/-- 5.2 (Gorenflo–Kilbas–Mainardi–Rogosin, Theorem 4.2; Hille–Tamarkin): for `α > 0`, complex
`λ` and `f` integrable on `(0, T]`, the function
`u(t) = f(t) + λ ∫₀^t (t - τ)^(α-1) E_{α,α}(λ (t - τ)^α) f(τ) dτ` is integrable on `(0, T]`, and
an integrable `v` satisfies `v = f + λ I^α v` almost everywhere on `(0, T]` exactly when `v = u`
almost everywhere there. -/
theorem abelVolterra_iff {α T : ℝ} (hα : 0 < α) (c : ℂ) {f : ℝ → ℂ}
    (hf : IntegrableOn f (Ioc 0 T)) :
    IntegrableOn (fun t : ℝ ↦ f t + c * ∫ τ in (0 : ℝ)..t,
        (((t - τ) ^ (α - 1) : ℝ) : ℂ) * mittagLeffler α α (c * (((t - τ) ^ α : ℝ) : ℂ)) * f τ)
      (Ioc 0 T) ∧
    ∀ v : ℝ → ℂ, IntegrableOn v (Ioc 0 T) →
      ((v =ᵐ[volume.restrict (Ioc 0 T)] fun t ↦ f t + c * fractionalIntegral α v t) ↔
        v =ᵐ[volume.restrict (Ioc 0 T)] fun t ↦ f t + c * ∫ τ in (0 : ℝ)..t,
          (((t - τ) ^ (α - 1) : ℝ) : ℂ) * mittagLeffler α α (c * (((t - τ) ^ α : ℝ) : ℂ)) *
            f τ) := by
  sorry

/-- 5.3 (Diethelm, Theorem 7.2, for real `λ`, and the display before (7.4)): for `0 < α < 1`,
complex `λ` and `q` continuous on `[0, T]`, a function `u` is continuous on `[0, T]`, has
`I^(1-α)(u - u(0))` differentiable on `(0, T)` and solves `D_*^α u = λ u + q` on `(0, T)`
exactly when `u(x) = u(0) E_α(λ x^α) + ∫₀^x (x - t)^(α-1) E_{α,α}(λ (x - t)^α) q(t) dt` on
`[0, T]`. -/
theorem caputo_relaxation_iff {α T : ℝ} (hα : 0 < α) (hα1 : α < 1) (c : ℂ) {q : ℝ → ℂ}
    (hq : ContinuousOn q (Icc 0 T)) {u : ℝ → ℂ} :
    (ContinuousOn u (Icc 0 T) ∧
      DifferentiableOn ℝ (fractionalIntegral (1 - α) (fun t ↦ u t - u 0)) (Ioo 0 T) ∧
      ∀ x ∈ Ioo 0 T, caputoDeriv α u x = c * u x + q x) ↔
    ∀ x ∈ Icc 0 T, u x = u 0 * mittagLeffler α 1 (c * ((x ^ α : ℝ) : ℂ)) +
      ∫ t in (0 : ℝ)..x,
        (((x - t) ^ (α - 1) : ℝ) : ℂ) * mittagLeffler α α (c * (((x - t) ^ α : ℝ) : ℂ)) * q t := by
  sorry

end Relaxation

/-! ## Layer 6: complete monotonicity -/

section CompleteMonotonicity

/-- 6.1 (Gorenflo–Kilbas–Mainardi–Rogosin, Proposition 3.23; Pollard): for `0 < α ≤ 1`,
`x ↦ E_α(-x)` is completely monotone on `[0, ∞)`, and it is the Laplace transform of a
probability measure on `[0, ∞)` whose `k`-th moment is `k! / Γ(αk + 1)`. -/
theorem isCompletelyMonotone_mittagLeffler_neg {α : ℝ} (hα : 0 < α) (hα1 : α ≤ 1) :
    TauCeti.IsCompletelyMonotone (fun x : ℝ ↦ (mittagLeffler α 1 (-(x : ℂ))).re) ∧
    ∃ μ : Measure ℝ≥0, IsProbabilityMeasure μ ∧
      TauCeti.RepresentsLaplace μ (fun x : ℝ ↦ (mittagLeffler α 1 (-(x : ℂ))).re) ∧
      ∀ k : ℕ, ∫ p, (p : ℝ) ^ k ∂μ = k ! / Real.Gamma (α * k + 1) := by
  sorry

/-- 6.2 (Gorenflo–Kilbas–Mainardi–Rogosin, §4.10.2): for `0 < α ≤ 1` and `β ≥ α`,
`x ↦ E_{α,β}(-x)` is completely monotone on `[0, ∞)`. -/
theorem isCompletelyMonotone_mittagLeffler_neg_of_le {α β : ℝ} (hα : 0 < α) (hα1 : α ≤ 1)
    (hαβ : α ≤ β) :
    TauCeti.IsCompletelyMonotone (fun x : ℝ ↦ (mittagLeffler α β (-(x : ℂ))).re) := by
  sorry

/-- 6.3 (Gorenflo–Kilbas–Mainardi–Rogosin (8.1.23)–(8.1.24), `k = 0`): for `0 < α < 1` and
`t > 0`, `E_α(-t^α) = ∫₀^∞ e^(-rt) K_α(r) dr` with the spectral density
`K_α(r) = r^(α-1) sin(απ) / (π (r^(2α) + 2 r^α cos(απ) + 1))`. -/
theorem mittagLeffler_neg_rpow_eq_integral {α : ℝ} (hα : 0 < α) (hα1 : α < 1) {t : ℝ}
    (ht : 0 < t) :
    (mittagLeffler α 1 (-((t ^ α : ℝ) : ℂ))).re =
      ∫ r in Ioi (0 : ℝ), Real.exp (-(r * t)) *
        (r ^ (α - 1) * Real.sin (α * π) /
          (π * (r ^ (2 * α) + 2 * r ^ α * Real.cos (α * π) + 1))) := by
  sorry

end CompleteMonotonicity

-- Supplier declarations used by the routes

-- Tau Ceti, complete monotonicity and Bernstein functions (Layer 6)
#check @TauCeti.IsCompletelyMonotone
#check @TauCeti.IsCompletelyMonotoneOnIoi
#check @TauCeti.IsContinuousCompletelyMonotoneOnIoi
#check @TauCeti.RepresentsLaplace
#check @TauCeti.hausdorff_bernstein_widder_existsUnique
#check @TauCeti.isBernsteinFunction_rpow
#check @TauCeti.isContinuousCompletelyMonotoneOnIoi_exp_neg_mul_rpow
#check @TauCeti.IsCompletelyMonotoneOnIoi.comp_isBernsteinFunction
#check @TauCeti.IsContinuousCompletelyMonotoneOnIoi.comp_isBernsteinFunction
#check @TauCeti.RepresentsLaplace.isContinuousCompletelyMonotoneOnIoi
#check @TauCeti.IsCompletelyMonotone.neg_derivWithin
#check @TauCeti.isCompletelyMonotone_laplaceTransform_of_moments
#check @TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq
#check @TauCeti.Contour.classicalResidueTheorem_nullHomologous
#check @TauCeti.Contour.isNullHomologous_of_starConvex

-- Mathlib, Gamma and Beta functions, Stirling's formula, Lebesgue differentiation, Taylor
#check @Complex.Gamma_neg_nat_eq_zero
#check @Complex.Gamma_mul_Gamma_eq_betaIntegral
#check @Real.convexOn_log_Gamma
#check @Stirling.factorial_isEquivalent_stirling
#check @Complex.integral_cpow_mul_exp_neg_mul_Ioi
#check @MeasureTheory.integral_Ioi_mul_deriv_eq_deriv_mul
#check @MeasureTheory.tendsto_zero_of_hasDerivAt_of_integrableOn_Ioi
#check @IntervalIntegrable.ae_hasDerivAt_integral
#check @AbsolutelyContinuousOnInterval.integral_deriv_eq_sub
#check @taylor_integral_remainder

end TauCetiRoadmap.FractionalCalculusAndMittagLeffler
