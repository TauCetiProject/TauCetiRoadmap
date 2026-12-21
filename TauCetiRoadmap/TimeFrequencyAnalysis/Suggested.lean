module

import Mathlib.Analysis.Fourier.LpSpace
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Analysis.Distribution.SchwartzSpace.Gaussian
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace
import TauCeti.MeasureTheory.Function.Lp.CompMeasurePreserving.Equiv
import TauCeti.MeasureTheory.Function.Lp.Curry
import TauCeti.MeasureTheory.Function.Lp.LinearIsometry
import TauCeti.MeasureTheory.Function.Lp.Multiplication.Basic
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.Kernel.Unitary
import TauCeti.RepresentationTheory.Heisenberg.Schroedinger.Lp

/-!
# Euclidean time-frequency analysis: target signatures

README.md is the roadmap and the definitive specification. This file illustrates the headline
theorems against the pinned APIs. The STFT is expressed using the polarized representation.
The Banach space S₀ with its own norm has no bundled carrier here. We express completeness
by closedness of the coefficient range in L¹, and membership by integrability. The bundled
S₀ synthesis and product maps of §§5.3–5.4 require that normed carrier.
-/

open MeasureTheory InnerProductSpace TauCeti TauCeti.OperatorIdealFamily
open scoped ENNReal ComplexConjugate

namespace TauCetiRoadmap.TimeFrequencyAnalysis

noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

local notation "H" => Lp ℂ 2 (volume : Measure E)
local notation "K" => Lp ℂ 2 (volume : Measure (E × E))

local notation "χ" => Circle.coeHom.compAddChar Real.fourierChar
attribute [local instance] TauCeti.trivialMulDistribMulAction

/-! ## Layer 1: The Euclidean L² STFT -/

/-- Modulation after translation, in the coordinates of the polarized representation. -/
def shift (z : E × E) : H →ₗᵢ[ℂ] H where
  toLinearMap := (innerₗ E).polarizedSchroedingerLp χ ℂ volume 2
    (fun s ↦ (Circle.norm_coe (Real.fourierChar s) : ‖χ s‖ = 1))
    (fun ω ↦ (continuous_subtypeVal.comp (Real.continuous_fourierChar.comp
      (continuous_id.inner (continuous_const (y := ω))))).aestronglyMeasurable)
    ⟨1, Multiplicative.ofAdd (-z.1, z.2)⟩
  norm_map' := LinearMap.norm_polarizedSchroedingerLp_apply (B := innerₗ E) (ψ := χ) _ _ _

/-- The first argument is the analysis window. -/
def stft (g f : H) (z : E × E) : ℂ := inner ℂ (shift z g) f

/-- Translating and modulating the signal introduces a phase in the coefficient. -/
theorem stft_shift (g f : H) (z w : E × E) :
    stft g (shift z f) w =
      (Real.fourierChar (-inner ℝ z.1 (w - z).2) : ℂ) * stft g f (w - z) := sorry

/-- The continuous coefficient is square integrable for product volume. -/
theorem memLp_stft (g f : H) : MemLp (stft g f) 2 := sorry

/-- Mixed-window Moyal with the conjugated coefficient on the left. -/
theorem integral_inner_stft (h k g f : H) :
    (∫ z, conj (stft h k z) * stft g f z) = inner ℂ k f * inner ℂ g h := sorry

/-- The pointwise analysis formula fixes the operator in both Moyal and reconstruction. -/
theorem exists_analysis_reconstruction :
    ∃ A : H → H →L[ℂ] K,
      (∀ g f, ⇑(A g f) =ᵐ[volume] stft g f) ∧
      (∀ h k g f, inner ℂ (A h k) (A g f) = inner ℂ k f * inner ℂ g h) ∧
      (∀ g k F, inner ℂ k ((A g).adjoint F) = ∫ z, conj (stft g k z) * F z) ∧
      (∀ g h f, (A h).adjoint (A g f) = inner ℂ g h • f) := sorry

/-! ## Layer 2: Ambiguity, Wigner and symplectic Fourier transforms -/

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

/-- The two midpoint integrals in terms of the same pointwise STFT. -/
theorem midpoint_stft (f g : H) (x ω : E) :
    ambiguity f g (x, ω) = (Real.fourierChar (inner ℝ x ω / 2) : ℂ) * stft g f (x, ω) ∧
    wigner f g (x, ω) = (2 : ℂ) ^ Module.finrank ℝ E *
      (Real.fourierChar (2 * inner ℝ x ω) : ℂ) * stft (parity g) f (x + x, ω + ω) := sorry

/-- The ambiguity function defines an L² class. -/
theorem memLp_ambiguity (f g : H) : MemLp (ambiguity f g) 2 := sorry

/-- The Wigner distribution defines an L² class. -/
theorem memLp_wigner (f g : H) : MemLp (wigner f g) 2 := sorry

/-- Bundle the midpoint integral for the weak Weyl pairing. -/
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

/-- The unitary agrees with the integral on the common domain. -/
theorem coeFn_symplecticFourier (a : K) (ha : Integrable (⇑a)) :
    ⇑(symplecticFourier a) =ᵐ[volume] fun z =>
      ∫ w, a w * (Real.fourierChar (-sigma z w) : ℂ) := sorry

/-- Symplectic Fourier duality for arbitrary L² inputs. -/
theorem symplecticFourier_wigner (f g : H) :
    symplecticFourier (wignerL2 f g) = (memLp_ambiguity f g).toLp _ := sorry

/-- Mixed Wigner orthogonality in signal and window order. -/
theorem inner_wignerL2 (k h f g : H) :
    inner ℂ (wignerL2 k h) (wignerL2 f g) = inner ℂ k f * inner ℂ g h := sorry

/-! ## Layer 3: Weyl quantization -/

/-- The weak pairing determines the operator without a choice of kernel. -/
def IsWeyl (a : K) (T : H →L[ℂ] H) : Prop :=
  ∀ k f, inner ℂ k (T f) = inner ℂ (wignerL2 k f) a

/-- Existence and uniqueness at the bounded-operator level. -/
theorem exists_weyl (a : K) : ∃! T : H →L[ℂ] H, IsWeyl a T := sorry

/-- Wigner symbols quantize to rank-one operators. -/
theorem weyl_wignerL2 (u v : H) : IsWeyl (wignerL2 u v) (rankOne ℂ u v) := sorry

/-- §3.3. Inverse Fourier transform in the second variable on product L². -/
def inverseFourierSnd : K ≃ₗᵢ[ℂ] K :=
  let curry := Lp.curryEquiv ℂ ℂ (volume : Measure E) (volume : Measure E)
    (p := 2) ENNReal.ofNat_ne_top
  curry.trans (((Lp.fourierTransformₗᵢ E ℂ).symm.compLpₗᵢ 2 volume).trans curry.symm)

/-- The unitary with the weak Weyl pairing has the prescribed midpoint kernel. -/
theorem weyl_plancherel :
    ∃ U : K ≃ₗᵢ[ℂ] SchattenClass ℂ 2 H H, ∀ a : K,
      IsWeyl a (U a).toContinuousLinearMap ∧
      ⇑((kernelUnitary ℂ volume volume).symm (U a)) =ᵐ[volume] fun z =>
        inverseFourierSnd a ((2 : ℝ)⁻¹ • (z.1 + z.2), z.1 - z.2) := sorry

/-! ## Layer 4: Localization and concentration -/

/-- The common weak formula for the two mask classes. -/
def IsLocalization (g h : H) (m : E × E → ℂ) (T : H →L[ℂ] H) : Prop :=
  ∀ k f, inner ℂ k (T f) = ∫ z, m z * stft g f z * conj (stft h k z)

/-- Analysis and synthesis with a bounded mask realize the weak formula. -/
theorem localization {A : H → H →L[ℂ] K}
    (hA : ∀ g f, ⇑(A g f) =ᵐ[volume] stft g f)
    (g h : H) (m : Lp ℂ ∞ (volume : Measure (E × E))) :
    let T := (A h).adjoint ∘L Lp.multiplicationOperator m ∘L A g
    IsLocalization g h m T ∧ ‖T‖ ≤ ‖m‖ * ‖g‖ * ‖h‖ := sorry

/-- The mixed-window symbol uses the synthesis window first. -/
theorem localization_weyl (g h : SchwartzMap E ℂ) (m : SchwartzMap (WithLp 2 (E × E)) ℂ) :
    ∃ (a : K) (T : H →L[ℂ] H),
      IsLocalization (g.toLp 2 volume) (h.toLp 2 volume) (fun z => m (WithLp.toLp 2 z)) T ∧
      IsWeyl a T ∧ ⇑a =ᵐ[volume] fun z =>
        ∫ w : E × E, m (WithLp.toLp 2 w) * wigner (h.toLp 2 volume) (g.toLp 2 volume) (z - w) := sorry

/-- Trace class and trace for a complex integrable mask. -/
theorem localization_trace (g h : H) (m : Lp ℂ 1 (volume : Measure (E × E))) :
    ∃ R : E × E → ((traceClass ℂ).operatorGauge H H).Carrier,
      (∀ z, (R z).toContinuousLinearMap = rankOne ℂ (shift z h) (shift z g)) ∧
      Integrable (fun z => m z • R z) ∧
      let T := ∫ z, m z • R z
      IsLocalization g h m T.toContinuousLinearMap ∧ ‖T‖ ≤ ‖m‖ * ‖g‖ * ‖h‖ ∧
      traceClassTraceCLM ℂ H T = inner ℂ g h * ∫ z, m z := sorry

/-- Berezin convolution with the reflected mixed kernel at both endpoints. -/
theorem berezin_localization {g h : H} {m : E × E → ℂ} {T : H →L[ℂ] H}
    (hm : Integrable m ∨ MemLp m ∞) (hT : IsLocalization g h m T)
    (u : H) (hu : ‖u‖ = 1) (z : E × E) :
    inner ℂ (shift z u) (T (shift z u)) =
      ∫ w, m w * (stft g u (w - z) * conj (stft h u (w - z))) := sorry

/-- The defect, leakage and inclusive eigenvalue count use the same operator and basis. -/
theorem concentration_defect (g : H) (hg : ‖g‖ = 1) (Ω : Set (E × E))
    (hΩ : MeasurableSet Ω) (hfin : volume Ω ≠ ∞) :
    ∃ T : H →L[ℂ] H, IsLocalization g g (Ω.indicator fun _ => 1) T ∧
      T ∈ ((traceClass ℂ).operatorGauge H H).finiteSubmodule ∧
      T.trace = (volume Ω).toReal ∧
      ∃ (ι : Set H) (b : HilbertBasis ι ℂ H) (r : ι → ℝ),
        (∀ i, T (b i) = (r i : ℂ) • b i ∧ r i ∈ Set.Icc (0 : ℝ) 1) ∧
        HasSum r (volume Ω).toReal ∧
        let D := (T - T.comp T).trace.re
        HasSum (fun i => r i * (1 - r i)) D ∧
        D = (∫ z in Ω, ∫ w in Ωᶜ, ‖stft g g (w - z)‖ ^ 2) ∧
        ∀ δ : ℝ, 0 < δ → δ ≤ 1 / 2 →
          {i | r i ∈ Set.Icc δ (1 - δ)}.Finite ∧
          ({i | r i ∈ Set.Icc δ (1 - δ)}.ncard : ℝ) ≤ D / (δ * (1 - δ)) := sorry

/-! ## Layer 5: Feichtinger’s algebra -/

/-- §5.1. Normalize the bundled Schwartz Gaussian before passing to L². -/
def unitGaussian : SchwartzMap E ℂ :=
  (((2 : ℝ) ^ ((Module.finrank ℝ E : ℝ) / 4) : ℝ) : ℂ) •
    SchwartzMap.gaussian (b := Real.pi) (by simpa using Real.pi_pos)

/-- The Gaussian coefficient image is complete in the L¹ norm. -/
theorem closed_stft_range :
    IsClosed {F : Lp ℂ 1 (volume : Measure (E × E)) |
      ∃ f : H, ⇑F =ᵐ[volume] stft ((unitGaussian (E := E)).toLp 2 volume) f} := sorry

/-- Nonzero inputs and a nonzero reference window with integrable self-coefficient. -/
theorem integrable_stft_iff (f g γ : H)
    (hf : f ≠ 0) (hg : g ≠ 0) (hγ : γ ≠ 0) (hself : Integrable (stft γ γ)) :
    Integrable (stft g f) ↔ Integrable (stft γ f) ∧ Integrable (stft γ g) := sorry

/-- The two estimates comparing a nonzero S₀ window with the unit Gaussian. -/
theorem window_bounds (f g : H) (hg : g ≠ 0) :
    let γ : H := (unitGaussian (E := E)).toLp 2 volume
    let N := fun u v : H => ∫ z, ‖stft u v z‖
    Integrable (stft γ f) → Integrable (stft γ g) →
      Integrable (stft g f) ∧ N g f ≤ N γ g * N γ f ∧ ‖g‖ ^ 2 * N γ f ≤ N γ g * N g f := sorry

/-- Trace class for S₀ symbols, with the coefficient estimate in the Wigner window. -/
theorem weyl_trace (a : K) :
    let g : H := (unitGaussian (E := E)).toLp 2 volume
    let V := stft (phaseEuclidean (wignerL2 g g)) (phaseEuclidean a)
    Integrable V → Integrable (⇑a) ∧ ∃ T : ((traceClass ℂ).operatorGauge H H).Carrier,
      IsWeyl a T.toContinuousLinearMap ∧ ‖T‖ ≤ (∫ z, ‖V z‖) ∧
      traceClassTraceCLM ℂ H T = ∫ z, a z := sorry

end
end TauCetiRoadmap.TimeFrequencyAnalysis
