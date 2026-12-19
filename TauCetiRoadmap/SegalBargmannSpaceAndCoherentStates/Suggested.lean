import Mathlib
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.GeneratingFunction
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.Lp
import TauCeti.Probability.Distributions.Gaussian.ProperComplex.Basic

/-!
# The Segal–Bargmann space and coherent states: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the headline theorems of
the roadmap against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here.

The Gaussian measure `γ = π⁻¹ e^{-|ζ|²} dζ` on `ℂ` is Tau Ceti's standard proper complex
Gaussian law `TauCeti.Probability.properComplexGaussianScalar`, the Fock measure of
SpecialFunctionsAffineHeisenbergGroups (README 3.4). The Bargmann kernel
`π^{-1/4} exp(-ζ²/2 + √2 ζ u - u²/2)` is Tau Ceti's generating function
`TauCeti.coherentState ζ u` of the Hermite functions (the unnormalised coherent state);
`coherentState` in this file is the normalised coherent state, a vector of `L²(ℝ)`. Elements of
the Segal–Bargmann space enter as entire functions `G` with
`MemLp G 2 properComplexGaussianScalar`; the Hermite functions are Tau Ceti's
`TauCeti.hermiteFunctionLp` in complex `L²(ℝ)`. Inner products are conjugate-linear in the first
slot.
-/

noncomputable section

open MeasureTheory TauCeti.Probability
open scoped Real ComplexConjugate InnerProductSpace SchwartzMap

namespace TauCetiRoadmap.SegalBargmannSpaceAndCoherentStates

/-! ## Layer 1: point evaluations and Taylor coefficients -/

/-- 1.1 Taylor coefficients and the norm. An entire function `G = Σ aₙ ζⁿ`, `aₙ = G⁽ⁿ⁾(0)/n!`,
is square integrable for `γ` exactly when `Σ n! |aₙ|²` converges, and then
`∫ |G|² dγ = Σ n! |aₙ|²`. -/
theorem memLp_two_fockMeasure_iff {G : ℂ → ℂ} (hG : Differentiable ℂ G) :
    (MemLp G 2 properComplexGaussianScalar ↔
        Summable fun n : ℕ => (n.factorial : ℝ) * ‖iteratedDeriv n G 0 / n.factorial‖ ^ 2) ∧
      (MemLp G 2 properComplexGaussianScalar →
        HasSum (fun n : ℕ => (n.factorial : ℝ) * ‖iteratedDeriv n G 0 / n.factorial‖ ^ 2)
          (∫ ζ, ‖G ζ‖ ^ 2 ∂properComplexGaussianScalar)) := by
  sorry

open scoped Classical in
/-- 1.2 The reproducing kernel at `w`: the class in `L²(γ)` of `ζ ↦ exp (ζ conj w)`,
and `0` if that function is not square integrable (it is, by the route of 1.2). -/
def fockKernel (w : ℂ) : Lp ℂ 2 properComplexGaussianScalar :=
  if h : MemLp (fun ζ : ℂ => Complex.exp (ζ * conj w)) 2 properComplexGaussianScalar then
    h.toLp _
  else 0

/-- 1.2 The reproducing kernel and the sharp bound on point evaluations. Let `F ∈ L²(γ)`
agree almost everywhere with an entire function `G`. For every `w`, `G w = ⟪K_w, F⟫` with
`K_w(ζ) = exp (ζ conj w)`, `‖K_w‖ = exp (|w|²/2)`, so `|G w| ≤ exp (|w|²/2) ‖F‖`, with equality
exactly when `F` is a multiple of `K_w`. -/
theorem fockKernel_spec {F : Lp ℂ 2 properComplexGaussianScalar} {G : ℂ → ℂ}
    (hG : Differentiable ℂ G) (hFG : (F : ℂ → ℂ) =ᵐ[properComplexGaussianScalar] G) (w : ℂ) :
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
    (MemLp (fun ζ : ℂ => ζ * G ζ) 2 properComplexGaussianScalar ↔
        MemLp (deriv G) 2 properComplexGaussianScalar) ∧
      (MemLp (deriv G) 2 properComplexGaussianScalar →
        MemLp G 2 properComplexGaussianScalar ∧
          ∫ ζ, ‖ζ * G ζ‖ ^ 2 ∂properComplexGaussianScalar =
            ∫ ζ, ‖deriv G ζ‖ ^ 2 ∂properComplexGaussianScalar +
              ∫ ζ, ‖G ζ‖ ^ 2 ∂properComplexGaussianScalar) := by
  sorry

/-- 2.2 Creation and annihilation are adjoint. For entire `G`, `H` with `ζ G` and `H'` square
integrable, `⟪ζ G, H⟫ = ⟪G, H'⟫` in `L²(γ)`. -/
theorem integral_conj_mul_mul_eq_integral_conj_mul_deriv {G H : ℂ → ℂ}
    (hG : Differentiable ℂ G) (hH : Differentiable ℂ H)
    (hzG : MemLp (fun ζ : ℂ => ζ * G ζ) 2 properComplexGaussianScalar)
    (hH' : MemLp (deriv H) 2 properComplexGaussianScalar) :
    ∫ ζ, conj (ζ * G ζ) * H ζ ∂properComplexGaussianScalar =
      ∫ ζ, conj (G ζ) * deriv H ζ ∂properComplexGaussianScalar := by
  sorry

/-- 2.3 The adjoint of creation is the maximal annihilation operator. Let `H`, `K` be entire and
square integrable with `⟪ζⁿ⁺¹, H⟫ = ⟪ζⁿ, K⟫` for every `n`. Then `K = H'`; in particular `H'` is
square integrable. -/
theorem deriv_eq_of_forall_integral_conj_pow_mul {H K : ℂ → ℂ}
    (hH : Differentiable ℂ H) (hK : Differentiable ℂ K)
    (hH2 : MemLp H 2 properComplexGaussianScalar) (hK2 : MemLp K 2 properComplexGaussianScalar)
    (hHK : ∀ n : ℕ, ∫ ζ, conj (ζ ^ (n + 1)) * H ζ ∂properComplexGaussianScalar =
      ∫ ζ, conj (ζ ^ n) * K ζ ∂properComplexGaussianScalar) :
    deriv H = K := by
  sorry

/-! ## Layer 3: the Bargmann transform and coherent states -/

/-- 3.1 The Bargmann transform of a function on the line, `ζ ↦ ∫ G_ζ(u) f(u) du` with the
Bargmann kernel `G_ζ(u) = π^{-1/4} exp(-ζ²/2 + √2 ζ u - u²/2)`. -/
def bargmannTransform (f : ℝ → ℂ) (ζ : ℂ) : ℂ :=
  ∫ u, TauCeti.coherentState ζ u * f u

/-- 3.1 The normalised coherent state `ψ_α = e^{-|α|²/2} G_α`, that is
`ψ_α(u) = π^{-1/4} exp(-u²/2 + √2 α u - α²/2 - |α|²/2)`, as an element of complex `L²(ℝ)`. -/
def coherentState (α : ℂ) : Lp ℂ 2 (volume : Measure ℝ) :=
  ((TauCeti.memLp_two_coherentState α).const_mul (Real.exp (-(‖α‖ ^ 2 / 2)) : ℂ)).toLp _

/-- 3.1 The Bargmann transform is the coherent-state transform. For `f ∈ L²(ℝ)` and every `ζ` the
integral converges absolutely, `B f ζ = e^{|ζ|²/2} ⟪ψ_{conj ζ}, f⟫`, `|B f ζ| ≤ e^{|ζ|²/2} ‖f‖₂`,
and `B f` is entire. -/
theorem bargmannTransform_spec (f : Lp ℂ 2 (volume : Measure ℝ)) :
    (∀ ζ : ℂ, Integrable (fun u => TauCeti.coherentState ζ u * f u) volume) ∧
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
