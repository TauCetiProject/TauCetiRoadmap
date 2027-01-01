module

import Mathlib.Analysis.Fourier.LpSpace
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Analysis.BoundedVariation.Perimeter
import TauCeti.Analysis.Distribution.SchwartzSpace.Gaussian
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.Fourier.HilbertBasis
import TauCeti.Analysis.SpecialFunctions.IncompleteGamma.Basic
import TauCeti.MeasureTheory.Function.Lp.CompMeasurePreserving.Equiv
import TauCeti.MeasureTheory.Function.Lp.Curry
import TauCeti.MeasureTheory.Function.Lp.LinearIsometry
import TauCeti.MeasureTheory.Function.Lp.Multiplication.Basic
import TauCeti.MeasureTheory.Function.Lp.Operator.Integral.Kernel.Unitary
import TauCeti.RepresentationTheory.Heisenberg.Schroedinger.Hermite.MatrixElement
import TauCeti.RepresentationTheory.Heisenberg.Schroedinger.Lp

/-!
# Euclidean time-frequency analysis: target signatures

README.md is the roadmap and the definitive specification. This file illustrates the headline
theorems against the pinned APIs. The STFT is expressed using the polarized representation.
The Banach space S₀ with its own norm has no bundled carrier here. We express completeness
by closedness of the coefficient range in L¹, and membership by integrability. The bundled
S₀ synthesis and product maps of §§5.3–5.4 require that normed carrier.
The Hermite comparison uses the pinned matrix elements. The pin predates the completed
Segal–Bargmann equivalence, so the one-dimensional signatures use the actual STFT,
the entire representative and the Gaussian weight.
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

/-- §9.1. The count uses individual basis indices, with multiplicity. -/
theorem abs_ncard_sub_volume_le {ι : Type*} {r : ι → ℝ} {v : ℝ}
    (hr : ∀ i, r i ∈ Set.Icc (0 : ℝ) 1) (hs : HasSum r v)
    {t : ℝ} (ht : t ∈ Set.Ioo (0 : ℝ) 1) :
    {i | t < r i}.Finite ∧ |({i | t < r i}.ncard : ℝ) - v| ≤
      (∑' i, r i * (1 - r i)) / min t (1 - t) := sorry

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

end
end TauCetiRoadmap.TimeFrequencyAnalysis
