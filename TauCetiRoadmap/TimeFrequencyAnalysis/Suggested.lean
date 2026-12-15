module

import Mathlib.Analysis.Fourier.LpSpace
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Analysis.Distribution.SchwartzSpace.Gaussian
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace
import TauCeti.MeasureTheory.Function.Lp.CompMeasurePreserving.Equiv
import TauCeti.MeasureTheory.Function.Lp.Curry
import TauCeti.MeasureTheory.Function.Lp.LinearIsometry
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.Kernel.Unitary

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

/-- §2.2. Reflection acts on classes by the volume-preserving change of variables. -/
def parity : H ≃ₗᵢ[ℂ] H :=
  Lp.compMeasurePreservingₗᵢEquiv ℂ (Measure.measurePreserving_neg volume)
    (Measure.measurePreserving_neg volume) (Filter.Eventually.of_forall neg_neg)

/-- §2.2. Fix the Fourier sign before passing to L² classes. -/
def wigner (f g : H) (z : E × E) : ℂ :=
  ∫ t : E, f (z.1 + (2 : ℝ)⁻¹ • t) * conj (g (z.1 - (2 : ℝ)⁻¹ • t)) *
    (Real.fourierChar (-inner ℝ t z.2) : ℂ)

theorem memLp_ambiguity (f g : H) : MemLp (ambiguity f g) 2 := sorry

theorem memLp_wigner (f g : H) : MemLp (wigner f g) 2 := sorry

def wignerL2 (f g : H) : K := (memLp_wigner f g).toLp _

/-- §2.3. The argument order in the symplectic character. -/
def sigma (z w : E × E) : ℝ := inner ℝ z.2 w.1 - inner ℝ z.1 w.2

/-- Use the Euclidean product only for those operations that require an inner product. -/
def phaseEuclidean : K ≃ₗᵢ[ℂ] Lp ℂ 2 (volume : Measure (WithLp 2 (E × E))) :=
  Lp.compMeasurePreservingₗᵢEquiv ℂ (WithLp.volume_preserving_ofLp E E)
    (WithLp.volume_preserving_toLp E E) (Filter.Eventually.of_forall fun _ => rfl)

/-- §2.3. Pull back the ordinary transform along (x, ω) ↦ (ω, −x). -/
def symplecticFourier : K ≃ₗᵢ[ℂ] K :=
  let neg := Measure.measurePreserving_neg (volume : Measure E)
  let keep := MeasurePreserving.id (volume : Measure E)
  let rotate : K ≃ₗᵢ[ℂ] K := Lp.compMeasurePreservingₗᵢEquiv ℂ
    ((keep.prod neg).comp Measure.measurePreserving_swap)
    (Measure.measurePreserving_swap.comp (keep.prod neg))
    (Filter.Eventually.of_forall fun z => by rcases z with ⟨x, y⟩; simp [Prod.map])
  phaseEuclidean.trans ((Lp.fourierTransformₗᵢ (WithLp 2 (E × E)) ℂ).trans
    (phaseEuclidean.symm.trans rotate))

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

/-- §3.3. Inverse Fourier transform in the second variable on product L². -/
def inverseFourierSnd : K ≃ₗᵢ[ℂ] K :=
  let curry := Lp.curryEquiv ℂ ℂ (volume : Measure E) (volume : Measure E)
    (p := 2) ENNReal.ofNat_ne_top
  curry.trans (((Lp.fourierTransformₗᵢ E ℂ).symm.compLpₗᵢ 2 volume).trans curry.symm)

/-- §3.3. The geometric step uses midpoint and difference, in that order. -/
def midpointPullback : K ≃ₗᵢ[ℂ] K := by sorry

theorem coeFn_midpointPullback (a : K) :
    ⇑(midpointPullback a) =ᵐ[volume] fun z =>
      a ((2 : ℝ)⁻¹ • (z.1 + z.2), z.1 - z.2) := sorry

def weylUnitary : K ≃ₗᵢ[ℂ] SchattenClass ℂ 2 H H :=
  inverseFourierSnd.trans (midpointPullback.trans (kernelUnitary ℂ volume volume))

theorem weylUnitary_apply (a : K) : (weylUnitary a).toContinuousLinearMap = weyl a := sorry

/-- §4.6. The counting step includes both endpoints and needs only a summable defect. -/
theorem transition_count {ι : Type*} (r : ι → ℝ) (hr : ∀ i, r i ∈ Set.Icc (0 : ℝ) 1)
    (hs : Summable fun i => r i * (1 - r i)) {δ : ℝ} (hδ : 0 < δ) (hhalf : δ ≤ 1 / 2) :
    {i | r i ∈ Set.Icc δ (1 - δ)}.Finite ∧
    ({i | r i ∈ Set.Icc δ (1 - δ)}.ncard : ℝ) ≤
      (∑' i, r i * (1 - r i)) / (δ * (1 - δ)) := sorry

/-- §5.1. Normalize the bundled Schwartz Gaussian before passing to L². -/
def unitGaussian : SchwartzMap E ℂ :=
  (((2 : ℝ) ^ ((Module.finrank ℝ E : ℝ) / 4) : ℝ) : ℂ) •
    SchwartzMap.gaussian (b := Real.pi) (by simpa using Real.pi_pos)

/-- §5.6. The coefficient in the unit Wigner window. Its modulus equals the STFT modulus. -/
def symbolCoefficient (a : K) :=
  let g : H := (unitGaussian (E := E)).toLp 2 volume
  ambiguity (phaseEuclidean a) (phaseEuclidean (wignerL2 g g))

theorem weyl_trace_of_integrable_ambiguity (a : K) (hV : Integrable (symbolCoefficient a)) :
    Integrable (⇑a) ∧ ∃ T : ((traceClass ℂ).operatorGauge H H).Carrier,
      T.toContinuousLinearMap = weyl a ∧ ‖T‖ ≤ (∫ z, ‖symbolCoefficient a z‖) ∧
      traceClassTraceCLM ℂ H T = ∫ z, a z := sorry

end
end TauCetiRoadmap.TimeFrequencyAnalysis
