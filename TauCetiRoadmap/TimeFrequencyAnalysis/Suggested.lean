module

import Mathlib.Analysis.Fourier.FourierTransform
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Analysis.OperatorIdeal.Family.Schatten.Scale
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace

/-!
# Euclidean time-frequency analysis: suggested interfaces

README.md is the definitive specification. These are illustrative signatures, not an exhaustive
checklist. The worked examples in the README use the STFT API directly. The interfaces below
start with the midpoint integrals and use the library's operator ideals.
-/

open MeasureTheory InnerProductSpace TauCeti TauCeti.OperatorIdealFamily
open scoped ENNReal ComplexConjugate

namespace TauCetiRoadmap.TimeFrequencyAnalysis

noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

local notation "H" => Lp ℂ 2 (volume : Measure E)
local notation "K" => Lp ℂ 2 (volume : Measure (E × E))

/-- §2.1. The centered coefficient, with the signal first. -/
def ambiguity (f g : H) (z : E × E) : ℂ :=
  ∫ t : E, f (t + (2 : ℝ)⁻¹ • z.1) * conj (g (t - (2 : ℝ)⁻¹ • z.1)) *
    (Real.fourierChar (-inner ℝ t z.2) : ℂ)

/-- §2.2. Fix the Fourier sign before passing to L² classes. -/
def wigner (f g : H) (z : E × E) : ℂ :=
  ∫ t : E, f (z.1 + (2 : ℝ)⁻¹ • t) * conj (g (z.1 - (2 : ℝ)⁻¹ • t)) *
    (Real.fourierChar (-inner ℝ t z.2) : ℂ)

theorem memLp_ambiguity (f g : H) : MemLp (ambiguity f g) 2 := sorry

theorem memLp_wigner (f g : H) : MemLp (wigner f g) 2 := sorry

def wignerL2 (f g : H) : K := (memLp_wigner f g).toLp _

/-- §2.3. The argument order in the symplectic character. -/
def sigma (z w : E × E) : ℝ := inner ℝ z.2 w.1 - inner ℝ z.1 w.2

def symplecticFourier : K ≃ₗᵢ[ℂ] K := by sorry

theorem coeFn_symplecticFourier (a : K) (ha : Integrable (⇑a)) :
    ⇑(symplecticFourier a) =ᵐ[volume] fun z =>
      ∫ w, a w * (Real.fourierChar (-sigma z w) : ℂ) := sorry

theorem symplecticFourier_wigner (f g : H) :
    symplecticFourier (wignerL2 f g) = (memLp_ambiguity f g).toLp _ := sorry

theorem inner_wignerL2 (k h f g : H) :
    inner ℂ (wignerL2 k h) (wignerL2 f g) = inner ℂ k f * inner ℂ g h := sorry

/-- §§3.1–3.2. Weyl quantization as a map into bounded operators. -/
def weyl : K →L[ℂ] H →L[ℂ] H := by sorry

theorem inner_weyl (a : K) (k f : H) :
    inner ℂ k (weyl a f) = inner ℂ (wignerL2 k f) a := sorry

theorem weyl_wignerL2 (u v : H) :
    weyl (wignerL2 u v) = rankOne ℂ u v := sorry

/-- §3.3. The Hilbert–Schmidt correspondence must realize the same operator. -/
theorem exists_weyl_unitary :
    ∃ U : K ≃ₗᵢ[ℂ] SchattenClass ℂ 2 H H,
      ∀ a : K, (U a).toContinuousLinearMap = weyl a := sorry

/-- §4.6. The counting step includes both endpoints and needs only a summable defect. -/
theorem transition_count {ι : Type*} (r : ι → ℝ) (hr : ∀ i, r i ∈ Set.Icc (0 : ℝ) 1)
    (hs : Summable fun i => r i * (1 - r i)) {δ : ℝ} (hδ : 0 < δ) (hhalf : δ ≤ 1 / 2) :
    {i | r i ∈ Set.Icc δ (1 - δ)}.Finite ∧
    ({i | r i ∈ Set.Icc δ (1 - δ)}.ncard : ℝ) ≤
      (∑' i, r i * (1 - r i)) / (δ * (1 - δ)) := sorry

/-- §5.6. Transport product measure to Euclidean phase space before applying §2.1. -/
def phaseEuclidean (a : K) : Lp ℂ 2 (volume : Measure (WithLp 2 (E × E))) :=
  Lp.compMeasurePreserving _ (WithLp.volume_preserving_ofLp E E) a

/-- The coefficient norm in the Wigner window, using |ambiguity| = |STFT|. -/
def symbolCoefficient (a : K) (g : H) :=
  ambiguity (phaseEuclidean a) (phaseEuclidean (wignerL2 g g))

theorem weyl_trace_of_integrable_ambiguity
    (a : K) (g : H) (hg : ‖g‖ = 1)
    (hgauss : ∀ᵐ t ∂(volume : Measure E), g t =
      ((2 : ℝ) ^ ((Module.finrank ℝ E : ℝ) / 4) * Real.exp (-Real.pi * ‖t‖ ^ 2) : ℝ))
    (ha : Integrable (⇑a)) (hV : Integrable (symbolCoefficient a g)) :
    ∃ T : ((traceClass ℂ).operatorGauge H H).Carrier, T.toContinuousLinearMap = weyl a ∧
      ‖T‖ ≤ (∫ z, ‖symbolCoefficient a g z‖) ∧
      traceClassTraceCLM ℂ H T = ∫ z, a z := sorry

end
end TauCetiRoadmap.TimeFrequencyAnalysis
