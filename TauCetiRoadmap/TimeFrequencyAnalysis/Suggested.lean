import TauCeti.Algebra.GroupAction.Trivial
import TauCeti.RepresentationTheory.Heisenberg.Schroedinger.Lp
import Mathlib.Analysis.Fourier.FourierTransform

import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# Euclidean short-time Fourier transform: suggested interfaces

README.md is the roadmap and definitive specification. These Lean signatures illustrate the
interface, not an exhaustive list of targets. The narrow shift adapter below is proved. The
later milestones are stated as predicates with explicit formulas; their proofs are future work.
-/

open MeasureTheory
open scoped ENNReal RealInnerProductSpace
attribute [local instance] TauCeti.trivialMulDistribMulAction

namespace TimeFrequencyAnalysisSuggested

noncomputable section

def positiveChar : AddChar ℝ ℂ where
  toFun s := (Real.fourierChar s : ℂ)
  map_zero_eq_one' := by simp
  map_add_eq_mul' x y := by simp [AddChar.map_add_eq_mul]

theorem norm_positiveChar (s : ℝ) : ‖positiveChar s‖ = 1 :=
  Circle.norm_coe _

theorem continuous_positiveChar : Continuous positiveChar :=
  continuous_subtypeVal.comp Real.continuous_fourierChar

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

abbrev Signal (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] :=
  Lp ℂ 2 (volume : Measure E)

theorem aestronglyMeasurable_modulation (ω : E) :
    AEStronglyMeasurable (fun t : E ↦ positiveChar ((innerₗ E) t ω))
      (volume : Measure E) := by
  change AEStronglyMeasurable (fun t : E ↦ positiveChar (inner ℝ t ω)) volume
  exact (continuous_positiveChar.comp (continuous_id.inner continuous_const)).aestronglyMeasurable

private def lift (z : E × E) : (innerₗ E).polarizedForm.bilinearFactorSet.Extension :=
  ⟨1, Multiplicative.ofAdd (-z.1, z.2)⟩

def shift (z : E × E) : Signal E →ₗ[ℂ] Signal E :=
  (innerₗ E).polarizedSchroedingerLp positiveChar ℂ (volume : Measure E) 2
    norm_positiveChar aestronglyMeasurable_modulation (lift z)

theorem coeFn_shift (z : E × E) (f : Signal E) :
    (shift z f : E → ℂ) =ᵐ[(volume : Measure E)]
      fun t ↦ Complex.exp (↑(2 * Real.pi * inner ℝ t z.2) * Complex.I) * f (t - z.1) := by
  refine (LinearMap.coeFn_polarizedSchroedingerLp (B := innerₗ E) (ψ := positiveChar)
    norm_positiveChar aestronglyMeasurable_modulation (lift z) f).trans
      (Filter.Eventually.of_forall ?_)
  intro t
  rw [LinearMap.polarizedSchroedinger_apply]
  change positiveChar (0 + inner ℝ t z.2) • f (t + -z.1) = _
  simp only [zero_add, smul_eq_mul, ← sub_eq_add_neg]
  rfl

theorem norm_shift (z : E × E) (f : Signal E) :
    ‖shift z f‖ = ‖f‖ :=
  LinearMap.norm_polarizedSchroedingerLp_apply (B := innerₗ E) (ψ := positiveChar)
    norm_positiveChar aestronglyMeasurable_modulation (lift z) f


end


noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

abbrev phaseVolume (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] : Measure (E × E) :=
  (volume : Measure E).prod volume

abbrev PhaseSignal (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] :=
  Lp ℂ 2 (phaseVolume E)

def stftValue (g f : Signal E) (z : E × E) : ℂ :=
  inner ℂ (shift z g) f

def covarianceStatement : Prop :=
  ∀ (g f : Signal E) (a b x ω : E),
    stftValue g (shift (a, b) f) (x, ω) =
      Complex.exp (-↑(2 * Real.pi * inner ℝ a (ω - b)) * Complex.I) *
        stftValue g f (x - a, ω - b)

def aeAnalysisStatement (A : Signal E → Signal E →L[ℂ] PhaseSignal E) : Prop :=
  ∀ (g f : Signal E), (A g f : E × E → ℂ) =ᵐ[phaseVolume E] stftValue g f

def crossMoyalStatement (A : Signal E → Signal E →L[ℂ] PhaseSignal E) : Prop :=
  ∀ (g f h k : Signal E),
    inner ℂ (A h k) (A g f) = inner ℂ k f * inner ℂ g h

def weakSynthesisStatement (A : Signal E → Signal E →L[ℂ] PhaseSignal E) : Prop :=
  ∀ (g k : Signal E) (F : PhaseSignal E),
    inner ℂ k ((A g).adjoint F) =
      ∫ z, star (stftValue g k z) * F z ∂phaseVolume E

def mixedReconstructionStatement (A : Signal E → Signal E →L[ℂ] PhaseSignal E) : Prop :=
  ∀ (g h f : Signal E), (A h).adjoint (A g f) = inner ℂ g h • f

end
end TimeFrequencyAnalysisSuggested
