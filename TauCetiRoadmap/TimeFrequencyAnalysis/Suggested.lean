module

import Mathlib.Algebra.Module.ZLattice.Covolume
import Mathlib.Analysis.Distribution.TemperedDistribution
import Mathlib.Analysis.Fourier.LpSpace
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Analysis.BoundedVariation.Perimeter
import TauCeti.Analysis.Distribution.SchwartzSpace.Gaussian
import TauCeti.Analysis.Fourier.LpSpace.PartialFourier
import TauCeti.Analysis.Fourier.STFT.Duality
import TauCeti.Analysis.Fourier.STFT.Feichtinger
import TauCeti.Analysis.Fourier.STFT.SchroedingerSchwartz
import TauCeti.Analysis.Fourier.STFT.TraceDefect
import TauCeti.Analysis.Fourier.STFT.Weyl.Basic
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.Fourier.HilbertBasis
import TauCeti.Analysis.SpecialFunctions.IncompleteGamma.Basic
import TauCeti.MeasureTheory.Function.Lp.Multiplication.Basic
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.Kernel.Unitary
import TauCeti.RepresentationTheory.Heisenberg.Schroedinger.Hermite.MatrixElement
import TauCeti.RepresentationTheory.Heisenberg.Schroedinger.Lp

/-!
# Euclidean time-frequency analysis: target signatures

README.md is the roadmap and the definitive specification. This file illustrates the headline
theorems against the pinned APIs. The coefficient, phase-space transforms, weak operator
predicates and Gaussian use Tau Ceti directly. Membership in S₀ can be read either on
`FeichtingerAlgebra` or by integrability of the Gaussian coefficient. The one-dimensional
Fock comparison uses the STFT, the entire representative and the Gaussian weight.
-/

open MeasureTheory InnerProductSpace TauCeti TauCeti.OperatorIdealFamily
open scoped ENNReal ComplexConjugate

namespace TauCetiRoadmap.TimeFrequencyAnalysis

noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

local notation "H" => Lp ℂ 2 (volume : Measure E)
local notation "K" => Lp ℂ 2 (volume : Measure (E × E))

open TauCeti.TimeFrequencyAnalysis (shift stft ambiguity wigner wignerL2 sigma
  phaseEuclidean symplecticFourier IsWeyl IsLocalization concentration unitGaussian)
attribute [local instance] TauCeti.trivialMulDistribMulAction

/-! ## Layer 1: The Euclidean L² STFT -/

/-- The pointwise analysis formula fixes the operator in both Moyal and reconstruction. -/
theorem exists_analysis_reconstruction :
    ∃ A : H → H →L[ℂ] K,
      (∀ g f, ⇑(A g f) =ᵐ[volume] stft g f) ∧
      (∀ h k g f, inner ℂ (A h k) (A g f) = inner ℂ k f * inner ℂ g h) ∧
      (∀ g k F, inner ℂ k ((A g).adjoint F) = ∫ z, conj (stft g k z) * F z) ∧
      (∀ g h f, (A h).adjoint (A g f) = inner ℂ g h • f) := sorry

/-! ## Layer 2: Ambiguity, Wigner and symplectic Fourier transforms -/

/-- §2.2. Reflection acts on classes by the volume-preserving change of variables. -/
def parity : H ≃ₗᵢ[ℂ] H := TauCeti.negLpₗᵢ ℂ

/-- The two midpoint integrals in terms of the same pointwise STFT. -/
theorem midpoint_stft (f g : H) (x ω : E) :
    ambiguity f g (x, ω) = (Real.fourierChar (inner ℝ x ω / 2) : ℂ) * stft g f (x, ω) ∧
    wigner f g (x, ω) = (2 : ℂ) ^ Module.finrank ℝ E *
      (Real.fourierChar (2 * inner ℝ x ω) : ℂ) * stft (parity g) f (x + x, ω + ω) := sorry

/-- Mixed Wigner orthogonality in signal and window order. -/
theorem inner_wignerL2 (k h f g : H) :
    inner ℂ (wignerL2 k h) (wignerL2 f g) = inner ℂ k f * inner ℂ g h := sorry

/-! ## Layer 3: Weyl quantization -/

/-- Wigner symbols quantize to rank-one operators. -/
theorem weyl_wignerL2 (u v : H) : IsWeyl (wignerL2 u v) (rankOne ℂ u v) := sorry

/-- §3.3. Inverse Fourier transform in the second variable on product L². -/
def inverseFourierSnd : K ≃ₗᵢ[ℂ] K := Lp.partialFourierInvSnd

/-- The unitary with the weak Weyl pairing has the prescribed midpoint kernel. -/
theorem weyl_plancherel :
    ∃ U : K ≃ₗᵢ[ℂ] SchattenClass ℂ 2 H H, ∀ a : K,
      IsWeyl a (U a).toContinuousLinearMap ∧
      ⇑((kernelUnitary ℂ volume volume).symm (U a)) =ᵐ[volume] fun z =>
        inverseFourierSnd a ((2 : ℝ)⁻¹ • (z.1 + z.2), z.1 - z.2) := sorry

/-! ## Layer 4: Localization and concentration -/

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

/-! ## Layer 6: Range and phase retrieval -/

/-- The column at `w` represents evaluation at `w` in the inherited range norm. -/
def stftKernel (g : H) (z w : E × E) : ℂ :=
  inner ℂ (shift z g) (shift w g) / (‖g‖ ^ 2 : ℝ)

/-- §6.1. The concrete integral determines the orthogonal projection, including its range. -/
theorem stft_projection (g : H) (hg : g ≠ 0) :
    ∃ P : K →L[ℂ] K, P.adjoint = P ∧ P.comp P = P ∧
      (∀ F : K, P F = F ↔ ∃ f : H, ⇑F =ᵐ[volume] stft g f) ∧
      ∀ F : K, (∀ z, Integrable (fun w => stftKernel g z w * F w)) ∧
        ⇑(P F) =ᵐ[volume] fun z => ∫ w, stftKernel g z w * F w := sorry

/-- §6.2. The mixed product has an ordinary integral transform at every point. -/
theorem symplecticFourier_mul_stft_conj_stft (f h g k : H) (z : E × E) :
    (∫ w, stft g f w * conj (stft k h w) * (Real.fourierChar (-sigma z w) : ℂ)) =
      ambiguity f h z * conj (ambiguity g k z) := sorry

/-- §6.3. Equality of centered self-coefficients detects the phase orbit, including zero. -/
theorem ambiguity_self_eq_iff (f h : H) :
    ambiguity f f = ambiguity h h ↔ ∃ c : ℂ, ‖c‖ = 1 ∧ h = c • f := sorry

/-- §6.3. Only ambiguity values on the nonzero set of the window are observed. -/
theorem norm_stft_eq_ae_iff (g f h : H) :
    (∀ᵐ z ∂volume, ‖stft g f z‖ = ‖stft g h z‖) ↔
      Set.EqOn (ambiguity f f) (ambiguity h h) {z | ambiguity g g z ≠ 0} := sorry

/-- §6.3. Density of the nonzero set suffices for recovery. -/
theorem phaseRetrieval_of_dense (g f h : H) (hg : Dense {z | ambiguity g g z ≠ 0})
    (he : ∀ᵐ z ∂volume, ‖stft g f z‖ = ‖stft g h z‖) :
    ∃ c : ℂ, ‖c‖ = 1 ∧ h = c • f := sorry

/-! ## Layers 7 and 8: The one-dimensional normalization and exact spectra -/

local notation "H₁" => Lp ℂ 2 (volume : Measure ℝ)
local notation "γ₁" => SchwartzMap.toLp (unitGaussian (E := ℝ)) 2 volume

/-- §7.1. The entire representative in the complex coordinate scaled by √π. -/
def gaussianBargmann (f : H₁) (ζ : ℂ) : ℂ :=
  let x := ζ.re / Real.sqrt Real.pi
  let ω := -ζ.im / Real.sqrt Real.pi
  Complex.exp (Real.pi * Complex.I * x * ω + (‖ζ‖ : ℂ) ^ 2 / 2) * stft γ₁ f (x, ω)

/-- Holomorphicity and the Fock norm in the concrete STFT coordinates. -/
theorem gaussianBargmann_isometry (f : H₁) :
    Differentiable ℂ (gaussianBargmann f) ∧
    (∫ ζ : ℂ, ‖gaussianBargmann f ζ‖ ^ 2 * Real.exp (-‖ζ‖ ^ 2) / Real.pi) = ‖f‖ ^ 2 := sorry

/-- §7.2. The first matrix index is the signal and the second the window. -/
theorem stft_twoPiHermiteFunctionLp (m n : ℕ) (x ω : ℝ) :
    stft (twoPiHermiteFunctionLp ℂ n) (twoPiHermiteFunctionLp ℂ m) (x, ω) =
      hermiteMatrixElement m n (-Real.sqrt (2 * Real.pi) * x)
        (-Real.sqrt (2 * Real.pi) * ω) 0 := sorry

/-- §7.3. Matrix elements of compression in the holomorphic model. -/
theorem gaussian_toeplitz {a : ℂ → ℂ} (ha : MemLp a ∞) {T : H₁ →L[ℂ] H₁}
    (hT : IsLocalization γ₁ γ₁
      (fun z => a (Real.sqrt Real.pi * ((z.1 : ℂ) - Complex.I * z.2))) T) (k f : H₁) :
    inner ℂ k (T f) = ∫ ζ : ℂ, a ζ * gaussianBargmann f ζ * conj (gaussianBargmann k ζ) *
      (Real.exp (-‖ζ‖ ^ 2) / Real.pi : ℝ) := sorry

/-- §8.1. Eigenvalue in the block of degree `n` in positive dimension `d`. -/
def radialEigenvalue (d n : ℕ) (a : ℝ → ℂ) : ℂ :=
  (∫ t in Set.Ioi (0 : ℝ), a t * (Real.exp (-t) : ℂ) * (t : ℂ) ^ (n + d - 1)) /
    (Nat.factorial (n + d - 1) : ℂ)

/-- §8.1. In one dimension each block has one Hermite vector. -/
theorem radial_hermite {a : ℝ → ℂ} (ha : Measurable a)
    (hb : ∃ C : ℝ, ∀ t ≥ 0, ‖a t‖ ≤ C) {T : H₁ →L[ℂ] H₁}
    (hT : IsLocalization γ₁ γ₁ (fun z => a (Real.pi * (z.1 ^ 2 + z.2 ^ 2))) T) (n : ℕ) :
    T (twoPiHermiteFunctionLp ℂ n) =
      radialEigenvalue 1 n a • twoPiHermiteFunctionLp ℂ n := sorry

/-- §8.2. The disk uses the Euclidean phase norm, even though the STFT takes a pair. -/
theorem disk_hermite (R : ℝ) (hR : 0 ≤ R) {T : H₁ →L[ℂ] H₁}
    (hT : IsLocalization γ₁ γ₁
      ({z : ℝ × ℝ | ‖WithLp.toLp 2 z‖ < R}.indicator fun _ => 1) T) (n : ℕ) :
    T (twoPiHermiteFunctionLp ℂ n) =
      (regularizedGamma (n + 1 : ℕ) (Real.pi * R ^ 2) : ℂ) • twoPiHermiteFunctionLp ℂ n := sorry

/-- §8.4. Regular openness rules out invisible slits. -/
theorem eq_disk_of_hermite_eigenvector {Ω : Set (ℝ × ℝ)} (hne : Ω.Nonempty)
    (hb : Bornology.IsBounded Ω) (ho : Ω = interior (closure Ω))
    (hc : IsConnected (closure Ω)ᶜ) {T : H₁ →L[ℂ] H₁}
    (hT : IsLocalization γ₁ γ₁ (Ω.indicator fun _ => 1) T)
    (n : ℕ) (c : ℂ) (he : T (twoPiHermiteFunctionLp ℂ n) = c • twoPiHermiteFunctionLp ℂ n) :
    ∃ R : ℝ, 0 < R ∧ Ω = {z | ‖WithLp.toLp 2 z‖ < R} := sorry

/-! ## Layer 9: Concentration -/

/-- Leakage from a phase region, as in §4.6. -/
def leakage (g : H) (Ω : Set (E × E)) : ℝ :=
  ∫ z in Ω, ∫ w in Ωᶜ, ‖stft g g (w - z)‖ ^ 2

/-- §9.1. Both threshold conventions count the eigenvalues of the actual concentration
operator, with multiplicity. -/
theorem abs_ncard_sub_volume_le {ι : Type*} (g : H) (hg : ‖g‖ = 1)
    (Ω : Set (E × E)) (ho : MeasurableSet Ω) (hf : volume Ω ≠ ∞)
    (b : HilbertBasis ι ℂ H) (r : ι → ℝ)
    (he : ∀ i, concentration g ho (b i) = (r i : ℂ) • b i)
    {t : ℝ} (ht : t ∈ Set.Ioo (0 : ℝ) 1) :
    ∀ s ∈ ({ {i | t < r i}, {i | t ≤ r i} } : Set (Set ι)), s.Finite ∧
      |(s.ncard : ℝ) - (volume Ω).toReal| ≤ leakage g Ω / min t (1 - t) := sorry

/-- §9.2. No boundary assumption enters the normalized defect limit. -/
theorem tendsto_leakage_div (g : H) (Ω : Set (E × E))
    (ho : MeasurableSet Ω) (hf : volume Ω ≠ ∞) :
    Filter.Tendsto (fun R : ℝ =>
      leakage g ((fun z => R • z) '' Ω) / R ^ (2 * Module.finrank ℝ E))
      Filter.atTop (nhds 0) := sorry

/-- §9.3. Both lengths and BV variation use the Hilbert product. -/
theorem two_mul_leakage_le (g : H) (Ω : Set (E × E))
    (ho : MeasurableSet Ω) (hf : volume Ω ≠ ∞)
    (hp : perimeter volume ⊤ ((WithLp.ofLp : WithLp 2 (E × E) → E × E) ⁻¹' Ω) ≠ ∞)
    (hi : Integrable (fun u => ‖WithLp.toLp 2 u‖ * ‖stft g g u‖ ^ 2)) :
    2 * leakage g Ω ≤
      (perimeter volume ⊤ ((WithLp.ofLp : WithLp 2 (E × E) → E × E) ⁻¹' Ω)).toReal *
        ∫ u, ‖WithLp.toLp 2 u‖ * ‖stft g g u‖ ^ 2 := sorry

/-- §9.4. A partial choice from a tied block is allowed. -/
def accumulated {ι : Type*} (g : H) (b : HilbertBasis ι ℂ H) (J : Finset ι) (z : E × E) : ℝ :=
  ∑ j ∈ J, ‖stft g (b j) z‖ ^ 2

/-- The L¹ error for every maximal selection includes a rounding term. -/
theorem accumulated_error {ι : Type*} (g : H) (hg : ‖g‖ = 1) (Ω : Set (E × E))
    (ho : MeasurableSet Ω) (hf : volume Ω ≠ ∞) {T : H →L[ℂ] H}
    (hT : IsLocalization g g (Ω.indicator fun _ => 1) T)
    (b : HilbertBasis ι ℂ H) (r : ι → ℝ) (he : ∀ j, T (b j) = (r j : ℂ) • b j)
    (J : Finset ι) (hJ : J.card = ⌈(volume Ω).toReal⌉₊)
    (hmax : ∀ i ∈ J, ∀ j ∉ J, r j ≤ r i) :
    let err := ∫ z, |accumulated g b J z - Ω.indicator (fun _ => (1 : ℝ)) z|
    err = (J.card : ℝ) + (volume Ω).toReal - 2 * ∑ i ∈ J, r i ∧
      leakage g Ω ≤ err ∧ err ≤ (J.card : ℝ) - (volume Ω).toReal + 2 * leakage g Ω := sorry

/-- §9.5. The first moment is necessary and sufficient for surface-order defect on balls. -/
theorem integrable_iff_leakage_ball_le (g : H) (hg : ‖g‖ = 1) (hd : 0 < Module.finrank ℝ E) :
    Integrable (fun u => ‖WithLp.toLp 2 u‖ * ‖stft g g u‖ ^ 2) ↔
      ∃ C : ℝ, ∀ R : ℝ, 1 ≤ R →
        leakage g {z | ‖WithLp.toLp 2 z‖ < R} ≤ C * R ^ (2 * Module.finrank ℝ E - 1) := sorry

/-! ## Layer 10: Distributional analysis and modulation spaces -/

open scoped SchwartzMap

/-- §10.1. Remove the centering phase from the Schwartz model. -/
def shiftSchwartz (z : E × E) (g : 𝓢(E, ℂ)) : 𝓢(E, ℂ) :=
  (Real.fourierChar (inner ℝ z.1 z.2 / 2) : ℂ) •
    (innerₗ E).schroedingerSchwartz (Circle.coeHom.compAddChar Real.fourierChar) ℂ
      (continuous_subtypeVal.comp Real.continuous_fourierChar)
      (fun s ↦ Circle.norm_coe (Real.fourierChar s))
      (fun _ ↦ continuous_id.inner continuous_const)
      ⟨1, Multiplicative.ofAdd (-z.1, z.2)⟩ g

/-- The test is conjugated because Mathlib distributions act linearly on tests. -/
def stftDistribution (g : 𝓢(E, ℂ)) (F : 𝓢'(E, ℂ)) (z : E × E) : ℂ :=
  F (SchwartzMap.conjCLM (shiftSchwartz z g))

theorem stftDistribution_toTemperedDistribution (g : 𝓢(E, ℂ)) (f : H) :
    stftDistribution g (Lp.toTemperedDistribution f) = stft (g.toLp 2 volume) f := sorry

/-- §10.1. The testing identity also fixes the order of the two windows. -/
theorem integral_stftDistribution (g h u : 𝓢(E, ℂ)) (F : 𝓢'(E, ℂ)) :
    let P := fun z ↦ stftDistribution g F z * conj (stft (h.toLp 2 volume) (u.toLp 2 volume) z)
    Integrable P ∧ (∫ z, P z) =
      inner ℂ (g.toLp 2 volume) (h.toLp 2 volume) * F (SchwartzMap.conjCLM u) := sorry

/-- §10.2. The inner exponent always measures position. -/
def mixedENorm (p q : ℝ≥0∞) (m : E × E → ℝ) (a : E × E → ℂ) : ℝ≥0∞ :=
  eLpNorm (fun ω ↦ eLpNorm (fun x ↦ m (x, ω) • a (x, ω)) p volume) q volume

/-- Polynomial moderation at a specified order, with no symmetry requirement on m. -/
def Moderate (s : ℝ) (m : E × E → ℝ) : Prop :=
  0 ≤ s ∧ Measurable m ∧ (∀ z, 0 < m z) ∧ ∃ C : ℝ, 0 < C ∧
    ∀ z w, m (z + w) ≤ C * (1 + ‖WithLp.toLp 2 w‖) ^ s * m z

/-- §10.3. Membership uses the normalized Gaussian. -/
def MemModulation (p q : ℝ≥0∞) (m : E × E → ℝ) (F : 𝓢'(E, ℂ)) : Prop :=
  mixedENorm p q m (stftDistribution (unitGaussian E) F) < ∞

theorem memModulation_iff {s : ℝ} {m : E × E → ℝ} (hm : Moderate s m)
    {p q : ℝ≥0∞} (hp : 1 ≤ p) (hq : 1 ≤ q)
    {g : 𝓢(E, ℂ)} (hg : g ≠ 0) (F : 𝓢'(E, ℂ)) :
    MemModulation p q m F ↔ mixedENorm p q m (stftDistribution g F) < ∞ := sorry

theorem stftDistribution_window_bounds {s : ℝ} {m : E × E → ℝ} (hm : Moderate s m)
    {p q : ℝ≥0∞} (hp : 1 ≤ p) (hq : 1 ≤ q) {g : 𝓢(E, ℂ)} (hg : g ≠ 0) :
    ∃ C : ℝ≥0∞, 0 < C ∧ C < ∞ ∧ ∀ F : 𝓢'(E, ℂ),
      let N := fun h ↦ mixedENorm p q m (stftDistribution h F)
      N g ≤ C * N (unitGaussian E) ∧ N (unitGaussian E) ≤ C * N g := sorry

/-- The endpoint identification uses the pinned carrier of Feichtinger's algebra. -/
theorem memModulation_one_one (F : 𝓢'(E, ℂ)) :
    MemModulation 1 1 1 F ↔
      ∃ f : TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra E,
        Lp.toTemperedDistribution f.toL2 = F := sorry

theorem memModulation_two_two (F : 𝓢'(E, ℂ)) :
    MemModulation 2 2 1 F ↔ ∃ f : H, Lp.toTemperedDistribution f = F := sorry

/-- §10.4. The conjugated factor is the dual element. -/
theorem modulation_pairing_integrable {s : ℝ} {m : E × E → ℝ} (hm : Moderate s m)
    {p q p' q' : ℝ≥0∞} [p.HolderConjugate p'] [q.HolderConjugate q']
    {F G : 𝓢'(E, ℂ)} (hF : MemModulation p q m F) (hG : MemModulation p' q' m⁻¹ G) :
    Integrable (fun z ↦ conj (stftDistribution (unitGaussian E) G z) *
      stftDistribution (unitGaussian E) F z) := sorry

/-- §10.5. Weighted analysis via the Gaussian pairing on the common dual. -/
def weightedStft (g : H) (F : 𝓢'(E, ℂ)) (z : E × E) : ℂ :=
  ∫ w, conj (stft (unitGaussian E |>.toLp 2 volume) (shift z g) w) *
    stftDistribution (unitGaussian E) F w

theorem memModulation_iff_weightedStft {s : ℝ} {m : E × E → ℝ} (hm : Moderate s m)
    {p q : ℝ≥0∞} (hp : 1 ≤ p) (hq : 1 ≤ q)
    {g : H} (hg : g ≠ 0) {F : 𝓢'(E, ℂ)} :
    let v := fun w : E × E ↦ (1 + ‖WithLp.toLp 2 w‖) ^ s
    MemModulation 1 1 v (Lp.toTemperedDistribution g) → MemModulation ∞ ∞ v⁻¹ F →
      (MemModulation p q m F ↔ mixedENorm p q m (weightedStft g F) < ∞) := sorry

/-! ## Layer 11: Frame operators on a lattice -/

section Families

variable {ι V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]

/-- The separate summability requirement excludes the zero value of a divergent tsum. -/
def HasBesselBound (u : ι → V) (B : ℝ) : Prop :=
  0 < B ∧ ∀ f, Summable (fun i ↦ ‖inner ℂ (u i) f‖ ^ 2) ∧
    ∑' i, ‖inner ℂ (u i) f‖ ^ 2 ≤ B * ‖f‖ ^ 2

def HasFrameBounds (u : ι → V) (A B : ℝ) : Prop :=
  0 < A ∧ A ≤ B ∧ HasBesselBound u B ∧
    ∀ f, A * ‖f‖ ^ 2 ≤ ∑' i, ‖inner ℂ (u i) f‖ ^ 2

def HasRieszBounds (u : ι → V) (A B : ℝ) : Prop :=
  0 < A ∧ A ≤ B ∧ ∀ (s : Finset ι) (c : ι → ℂ),
    ‖∑ i ∈ s, c i • u i‖ ^ 2 ∈
      Set.Icc (A * ∑ i ∈ s, ‖c i‖ ^ 2) (B * ∑ i ∈ s, ‖c i‖ ^ 2)

/-- Analysis by u followed by synthesis with v. -/
def Reconstructs (u v : ι → V) : Prop :=
  ∀ f, HasSum (fun i ↦ inner ℂ (u i) f • v i) f

/-- §11.1. Both maps are fixed by their coefficient formulas. -/
theorem exists_frameAnalysis [CompleteSpace V] {u : ι → V} {B : ℝ} (h : HasBesselBound u B) :
    ∃ C : V →L[ℂ] lp (fun _ : ι ↦ ℂ) 2, (∀ f i, C f i = inner ℂ (u i) f) ∧
      ∀ c, HasSum (fun i ↦ c i • u i) (C.adjoint c) := sorry

end Families

variable (Λ : Submodule ℤ (E × E))

/-- Each time-frequency shift is indexed by the lattice subtype. -/
def gabor (g : H) (l : Λ) : H := shift l.val g

/-- The commutation condition uses the alternating form in cycles. -/
def adjointPoints (Λ : Submodule ℤ (E × E)) : Set (E × E) :=
  {w | ∀ z ∈ Λ, Real.fourierChar (sigma z w) = 1}

variable [DiscreteTopology Λ] [IsZLattice ℝ Λ]

/-- §11.3. The inverse is tied to the frame operator by the unconditionally convergent sum. -/
theorem exists_canonicalDual {g : H} {A B : ℝ} (h : HasFrameBounds (gabor Λ g) A B) :
    ∃ S : H ≃L[ℂ] H, (∀ f, HasSum (fun l : Λ ↦ stft g f l.val • shift l.val g) (S f)) ∧
      Reconstructs (gabor Λ g) (gabor Λ (S.symm g)) := sorry

/-! ## Layer 12: Adjoint lattices, density and coefficient spaces -/

/-- §12.1. Both sums give the same operator, in vector norm on the left and
operator norm on the right. -/
theorem janssen (g h : TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra E) :
    ∃ S : H →L[ℂ] H,
      (∀ f, HasSum (fun l : Λ ↦ stft g.toL2 f l.val • shift l.val h.toL2) (S f)) ∧
      Summable (fun w : adjointPoints Λ ↦ ‖stft g.toL2 h.toL2 w.val‖) ∧
      HasSum (fun w : adjointPoints Λ ↦
        (((ZLattice.covolume Λ : ℂ)⁻¹ * stft g.toL2 h.toL2 w.val) •
          (shift w.val).toContinuousLinearMap)) S := sorry

/-- §12.2. The Wexler–Raz test applies to arbitrary Bessel windows. -/
theorem wexlerRaz {g h : H} {B D : ℝ} (hg : HasBesselBound (gabor Λ g) B)
    (hh : HasBesselBound (gabor Λ h) D) :
    Reconstructs (gabor Λ g) (gabor Λ h) ↔
      ∀ w ∈ adjointPoints Λ, stft g h w =
        ({(0 : E × E)} : Set (E × E)).indicator (fun _ ↦ (ZLattice.covolume Λ : ℂ)) w := sorry

/-- §12.3. Both coefficient spaces have counting measure. -/
theorem gabor_duality (g : H) (A B : ℝ) :
    HasFrameBounds (gabor Λ g) A B ↔
      HasRieszBounds (fun w : adjointPoints Λ ↦ shift w.val g)
        (ZLattice.covolume Λ * A) (ZLattice.covolume Λ * B) := sorry

theorem covolume_le_one_of_frame {g : H} {A B : ℝ}
    (hg : HasFrameBounds (gabor Λ g) A B) : ZLattice.covolume Λ ≤ 1 := sorry

/-- §12.4. Test a dual expansion on every Schwartz function. This part works on
arbitrary lattices and includes the infinite exponents. -/
theorem hasSum_distribution_gabor (g h : 𝓢(E, ℂ)) {B D : ℝ}
    (hg : HasBesselBound (gabor Λ (g.toLp 2 volume)) B)
    (hh : HasBesselBound (gabor Λ (h.toLp 2 volume)) D)
    (hd : Reconstructs (gabor Λ (g.toLp 2 volume)) (gabor Λ (h.toLp 2 volume)))
    (F : 𝓢'(E, ℂ)) (u : 𝓢(E, ℂ)) :
    HasSum (fun l : Λ ↦ stftDistribution g F l.val *
      conj (stft (h.toLp 2 volume) (u.toLp 2 volume) l.val)) (F (SchwartzMap.conjCLM u)) := sorry

/-! ## Layer 13: The Zak transform and Balian–Low on the integer lattice -/

section Line

local notation "Q" => Set.Ioc (0 : ℝ) 1
def cellMeasure : Measure ℝ := volume.restrict Q
local notation "Cell" => Lp ℂ 2 (cellMeasure.prod cellMeasure)

/-- On the line, the fibre Fourier coefficients uniquely determine the unitary. -/
def IsZak (Z : H₁ ≃ₗᵢ[ℂ] Cell) : Prop :=
  ∀ f, ∀ᵐ x ∂cellMeasure, MemLp (fun ω ↦ Z f (x, ω)) 2 cellMeasure ∧ ∀ k : ℤ,
    (∫ ω, Z f (x, ω) * (Real.fourierChar (-(k : ℝ) * ω) : ℂ) ∂cellMeasure) = f (x - k)

theorem existsUnique_zak : ∃! Z : H₁ ≃ₗᵢ[ℂ] Cell, IsZak Z := sorry

/-- The time index contributes the negative frequency character. -/
theorem zak_shift {Z : H₁ ≃ₗᵢ[ℂ] Cell} (hZ : IsZak Z) (f : H₁) (k l : ℤ) :
    ∀ᵐ z ∂cellMeasure.prod cellMeasure, Z (shift ((k : ℝ), (l : ℝ)) f) z =
      (Real.fourierChar (l * z.1 - k * z.2) : ℂ) * Z f z := sorry

theorem frame_iff_zak {Z : H₁ ≃ₗᵢ[ℂ] Cell} (hZ : IsZak Z) (g : H₁)
    {A B : ℝ} (hA : 0 < A) (hAB : A ≤ B) :
    HasFrameBounds (fun n : ℤ × ℤ ↦ shift ((n.1 : ℝ), (n.2 : ℝ)) g) A B ↔
      ∀ᵐ z ∂cellMeasure.prod cellMeasure, ‖Z g z‖ ^ 2 ∈ Set.Icc A B := sorry

/-- §13.3. The seam condition for continuous representatives forces a zero. -/
theorem zak_hasZero {F : ℝ × ℝ → ℂ} (hc : Continuous F)
    (hx : ∀ x ω, F (x + 1, ω) = (Real.fourierChar ω : ℂ) * F (x, ω))
    (hw : ∀ x ω, F (x, ω + 1) = F (x, ω)) :
    ∃ z ∈ Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1, F z = 0 := sorry

/-- §13.4. The critical orthonormal case in terms of the two second moments. -/
theorem balianLow (g : H₁) (b : HilbertBasis (ℤ × ℤ) ℂ H₁)
    (hb : ∀ n, b n = shift ((n.1 : ℝ), (n.2 : ℝ)) g) :
    ¬ (MemLp (fun t ↦ t • g t) 2 volume ∧
      MemLp (fun ξ ↦ ξ • (Lp.fourierTransformₗᵢ ℝ ℂ g) ξ) 2 volume) := sorry

end Line

end
end TauCetiRoadmap.TimeFrequencyAnalysis
