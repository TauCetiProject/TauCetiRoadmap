import Mathlib
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.Lp

/-!
# The Segal–Bargmann space and coherent states: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the headline theorems of
the roadmap against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here.

The Gaussian measure `fockMeasure = π⁻¹ e^{-|ζ|²} dζ` on `ℂ` and the Bargmann kernel
`bargmannKernel ζ u = π^{-1/4} exp(-ζ²/2 + √2 ζ u - u²/2)` are copied verbatim from
SpecialFunctionsAffineHeisenbergGroups (README 3.4), because a roadmap's file does not import
another roadmap's module. Elements of the Segal–Bargmann space enter as entire functions `G`
with `MemLp G 2 fockMeasure`; the Hermite functions are Tau Ceti's `TauCeti.hermiteFunctionLp`
in complex `L²(ℝ)`. Inner products are conjugate-linear in the first slot.
-/

noncomputable section

open MeasureTheory
open scoped Real ComplexConjugate InnerProductSpace SchwartzMap

namespace TauCetiRoadmap.SegalBargmannSpaceAndCoherentStates

/-! ## Conventions -/

/-- Conventions. The Fock measure `π⁻¹ e^{-|ζ|²} dζ` (copied verbatim from
SpecialFunctionsAffineHeisenbergGroups 3.4). -/
def fockMeasure : Measure ℂ :=
  volume.withDensity fun ζ => ENNReal.ofReal (π⁻¹ * Real.exp (-‖ζ‖ ^ 2))

/-- Conventions. The Bargmann kernel `π^{-1/4} exp(-ζ²/2 + √2 ζ u - u²/2)` (copied verbatim
from SpecialFunctionsAffineHeisenbergGroups 3.4). -/
def bargmannKernel (ζ : ℂ) (u : ℝ) : ℂ :=
  ((π ^ (-(1 / 4 : ℝ)) : ℝ) : ℂ) *
    Complex.exp (-ζ ^ 2 / 2 + (Real.sqrt 2 : ℂ) * ζ * u - (u : ℂ) ^ 2 / 2)

/-! ## Layer 1: point evaluations and Taylor coefficients -/

/-- 1.1 Taylor coefficients and the norm. An entire function `G = Σ aₙ ζⁿ`, `aₙ = G⁽ⁿ⁾(0)/n!`,
is square integrable for `fockMeasure` exactly when `Σ n! |aₙ|²` converges, and then
`∫ |G|² dfockMeasure = Σ n! |aₙ|²`. -/
theorem memLp_two_fockMeasure_iff {G : ℂ → ℂ} (hG : Differentiable ℂ G) :
    (MemLp G 2 fockMeasure ↔
        Summable fun n : ℕ => (n.factorial : ℝ) * ‖iteratedDeriv n G 0 / n.factorial‖ ^ 2) ∧
      (MemLp G 2 fockMeasure →
        HasSum (fun n : ℕ => (n.factorial : ℝ) * ‖iteratedDeriv n G 0 / n.factorial‖ ^ 2)
          (∫ ζ, ‖G ζ‖ ^ 2 ∂fockMeasure)) := by
  sorry

open scoped Classical in
/-- 1.2 The reproducing kernel at `w`: the class in `L²(fockMeasure)` of `ζ ↦ exp (ζ conj w)`,
and `0` if that function is not square integrable (it is, by the route of 1.2). -/
def fockKernel (w : ℂ) : Lp ℂ 2 fockMeasure :=
  if h : MemLp (fun ζ : ℂ => Complex.exp (ζ * conj w)) 2 fockMeasure then h.toLp _ else 0

/-- 1.2 The reproducing kernel and the sharp bound on point evaluations. Let `F ∈ L²(fockMeasure)`
agree almost everywhere with an entire function `G`. For every `w`, `G w = ⟪K_w, F⟫` with
`K_w(ζ) = exp (ζ conj w)`, `‖K_w‖ = exp (|w|²/2)`, so `|G w| ≤ exp (|w|²/2) ‖F‖`, with equality
exactly when `F` is a multiple of `K_w`. -/
theorem fockKernel_spec {F : Lp ℂ 2 fockMeasure} {G : ℂ → ℂ} (hG : Differentiable ℂ G)
    (hFG : (F : ℂ → ℂ) =ᵐ[fockMeasure] G) (w : ℂ) :
    ⟪fockKernel w, F⟫_ℂ = G w ∧
      ‖fockKernel w‖ = Real.exp (‖w‖ ^ 2 / 2) ∧
      ‖G w‖ ≤ Real.exp (‖w‖ ^ 2 / 2) * ‖F‖ ∧
      (‖G w‖ = Real.exp (‖w‖ ^ 2 / 2) * ‖F‖ ↔ ∃ c : ℂ, F = c • fockKernel w) := by
  sorry

/-! ## Layer 2: creation and annihilation -/

/-- 2.1 The common domain of creation and annihilation. For an entire `G`, `ζ G` is square
integrable exactly when `G'` is; then `G` is square integrable and
`‖ζ G‖² = ‖G'‖² + ‖G‖²`. -/
theorem memLp_mul_iff_memLp_deriv {G : ℂ → ℂ} (hG : Differentiable ℂ G) :
    (MemLp (fun ζ : ℂ => ζ * G ζ) 2 fockMeasure ↔ MemLp (deriv G) 2 fockMeasure) ∧
      (MemLp (deriv G) 2 fockMeasure →
        MemLp G 2 fockMeasure ∧
          ∫ ζ, ‖ζ * G ζ‖ ^ 2 ∂fockMeasure =
            ∫ ζ, ‖deriv G ζ‖ ^ 2 ∂fockMeasure + ∫ ζ, ‖G ζ‖ ^ 2 ∂fockMeasure) := by
  sorry

/-- 2.2 Creation and annihilation are adjoint. For entire `G`, `H` with `ζ G` and `H'` square
integrable, `⟪ζ G, H⟫ = ⟪G, H'⟫` in `L²(fockMeasure)`. -/
theorem integral_conj_mul_mul_eq_integral_conj_mul_deriv {G H : ℂ → ℂ}
    (hG : Differentiable ℂ G) (hH : Differentiable ℂ H)
    (hzG : MemLp (fun ζ : ℂ => ζ * G ζ) 2 fockMeasure) (hH' : MemLp (deriv H) 2 fockMeasure) :
    ∫ ζ, conj (ζ * G ζ) * H ζ ∂fockMeasure = ∫ ζ, conj (G ζ) * deriv H ζ ∂fockMeasure := by
  sorry

/-- 2.3 The adjoint of creation is the maximal annihilation operator. Let `H`, `K` be entire and
square integrable with `⟪ζⁿ⁺¹, H⟫ = ⟪ζⁿ, K⟫` for every `n`. Then `K = H'`; in particular `H'` is
square integrable. -/
theorem deriv_eq_of_forall_integral_conj_pow_mul {H K : ℂ → ℂ}
    (hH : Differentiable ℂ H) (hK : Differentiable ℂ K)
    (hH2 : MemLp H 2 fockMeasure) (hK2 : MemLp K 2 fockMeasure)
    (hHK : ∀ n : ℕ, ∫ ζ, conj (ζ ^ (n + 1)) * H ζ ∂fockMeasure =
      ∫ ζ, conj (ζ ^ n) * K ζ ∂fockMeasure) :
    deriv H = K := by
  sorry

/-! ## Layer 3: the Bargmann transform and coherent states -/

/-- 3.1 The Bargmann transform of a function on the line, `ζ ↦ ∫ bargmannKernel ζ u f(u) du`. -/
def bargmannTransform (f : ℝ → ℂ) (ζ : ℂ) : ℂ :=
  ∫ u, bargmannKernel ζ u * f u

open scoped Classical in
/-- 3.1 The coherent state `ψ_α = e^{-|α|²/2} bargmannKernel α ·`, that is
`ψ_α(u) = π^{-1/4} exp(-u²/2 + √2 α u - α²/2 - |α|²/2)`, as an element of complex `L²(ℝ)`, and
`0` if that function is not square integrable (it is, by the route of 3.1). -/
def coherentState (α : ℂ) : Lp ℂ 2 (volume : Measure ℝ) :=
  if h : MemLp (fun u : ℝ => (Real.exp (-(‖α‖ ^ 2 / 2)) : ℂ) * bargmannKernel α u) 2 volume then
    h.toLp _
  else 0

/-- 3.1 The Bargmann transform is the coherent-state transform. For `f ∈ L²(ℝ)` and every `ζ` the
integral converges absolutely, `B f ζ = e^{|ζ|²/2} ⟪ψ_{conj ζ}, f⟫`, `|B f ζ| ≤ e^{|ζ|²/2} ‖f‖₂`,
and `B f` is entire. -/
theorem bargmannTransform_spec (f : Lp ℂ 2 (volume : Measure ℝ)) :
    (∀ ζ : ℂ, Integrable (fun u => bargmannKernel ζ u * f u) volume) ∧
      (∀ ζ : ℂ, bargmannTransform f ζ =
        (Real.exp (‖ζ‖ ^ 2 / 2) : ℂ) * ⟪coherentState (conj ζ), f⟫_ℂ) ∧
      (∀ ζ : ℂ, ‖bargmannTransform f ζ‖ ≤ Real.exp (‖ζ‖ ^ 2 / 2) * ‖f‖) ∧
      Differentiable ℂ (bargmannTransform f) := by
  sorry

/-- 3.2 Coherent states in the Hermite basis. `ψ_α = Σ e^{-|α|²/2} αⁿ/√(n!) hₙ` in `L²(ℝ)`;
`‖ψ_α‖ = 1`; the number distribution `|⟪hₙ, ψ_α⟫|² = e^{-|α|²} |α|²ⁿ/n!` is Poisson with mean
`|α|²`; and `⟪ψ_α, ψ_β⟫ = exp (-|α|²/2 - |β|²/2 + conj α β)`. -/
theorem hasSum_coherentState (α : ℂ) :
    HasSum (fun n : ℕ => ((Real.exp (-(‖α‖ ^ 2 / 2)) / Real.sqrt n.factorial : ℝ) * α ^ n) •
        TauCeti.hermiteFunctionLp ℂ n) (coherentState α) ∧
      ‖coherentState α‖ = 1 ∧
      (∀ n : ℕ, ‖⟪TauCeti.hermiteFunctionLp ℂ n, coherentState α⟫_ℂ‖ ^ 2 =
        Real.exp (-‖α‖ ^ 2) * ‖α‖ ^ (2 * n) / n.factorial) ∧
      ∀ β : ℂ, ⟪coherentState α, coherentState β⟫_ℂ =
        Complex.exp (-((‖α‖ ^ 2 / 2 + ‖β‖ ^ 2 / 2 : ℝ) : ℂ) + conj α * β) := by
  sorry

/-- 3.3 The resolution of the identity. For `f, g ∈ L²(ℝ)` the function
`α ↦ ⟪f, ψ_α⟫ ⟪ψ_α, g⟫` is Lebesgue integrable on `ℂ` and `⟪f, g⟫ = π⁻¹ ∫ ⟪f, ψ_α⟫ ⟪ψ_α, g⟫ dα`. -/
theorem inner_eq_integral_coherentState (f g : Lp ℂ 2 (volume : Measure ℝ)) :
    Integrable (fun α : ℂ => ⟪f, coherentState α⟫_ℂ * ⟪coherentState α, g⟫_ℂ) volume ∧
      ⟪f, g⟫_ℂ =
        ((π⁻¹ : ℝ) : ℂ) * ∫ α : ℂ, ⟪f, coherentState α⟫_ℂ * ⟪coherentState α, g⟫_ℂ := by
  sorry

/-- 3.4 The Bargmann transform intertwines the ladder operators. For a complex Schwartz function
`ψ`, the transform of the annihilation `(u ψ + ψ')/√2` is the derivative of `B ψ`, and the
transform of the creation `(u ψ - ψ')/√2` is `ζ B ψ`. -/
theorem bargmannTransform_ladder (ψ : 𝓢(ℝ, ℂ)) :
    bargmannTransform (fun u => ((Real.sqrt 2)⁻¹ : ℂ) * ((u : ℂ) * ψ u + deriv ψ u)) =
        deriv (bargmannTransform ψ) ∧
      bargmannTransform (fun u => ((Real.sqrt 2)⁻¹ : ℂ) * ((u : ℂ) * ψ u - deriv ψ u)) =
        fun ζ => ζ * bargmannTransform ψ ζ := by
  sorry

/-- 3.5 The oscillator dynamics in the Bargmann picture. For real `t` let `U` be a bounded
operator on `L²(ℝ)` with `U hₙ = e^{-it(n+½)} hₙ` for every `n` (that is, `U = e^{-itH}`). Then
`B (U f) ζ = e^{-it/2} B f (e^{-it} ζ)` for every `f` and `ζ`, and
`U ψ_α = e^{-it/2} ψ_{e^{-it} α}`. -/
theorem bargmannTransform_evolution (t : ℝ)
    (U : Lp ℂ 2 (volume : Measure ℝ) →L[ℂ] Lp ℂ 2 (volume : Measure ℝ))
    (hU : ∀ n : ℕ, U (TauCeti.hermiteFunctionLp ℂ n) =
      Complex.exp (-(Complex.I * (t * (n + 1 / 2) : ℝ))) • TauCeti.hermiteFunctionLp ℂ n) :
    (∀ (f : Lp ℂ 2 (volume : Measure ℝ)) (ζ : ℂ), bargmannTransform (U f) ζ =
        Complex.exp (-(Complex.I * (t / 2 : ℝ))) *
          bargmannTransform f (Complex.exp (-(Complex.I * t)) * ζ)) ∧
      ∀ α : ℂ, U (coherentState α) =
        Complex.exp (-(Complex.I * (t / 2 : ℝ))) •
          coherentState (Complex.exp (-(Complex.I * t)) * α) := by
  sorry

end TauCetiRoadmap.SegalBargmannSpaceAndCoherentStates
