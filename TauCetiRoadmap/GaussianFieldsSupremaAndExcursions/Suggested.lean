module

public import Mathlib
public import TauCeti.MeasureTheory.Function.AreaFormula.Multiplicity

/-!
# Gaussian fields: suprema, continuity and excursion sets: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The bullets of the README without a
Lean name are definitions given in prose, results supplied by Mathlib, Tau Ceti or other
roadmaps, or facts about a single definition; they are targets of the same standing, stated in
prose.

Conventions, as in the README. A random field is `f : T → Ω → ℝ` (or with values in a
Euclidean space) on one probability space. Expected suprema over an index set that need not be
countable are suprema of expected maxima over finite subsets; suprema of real families appear
only together with a `BddAbove` hypothesis or conclusion. Covering numbers take values in `ℕ∞`
and entropy integrals in `ℝ≥0∞`. Counts of points are `Set.encard` and their expectations are
lower Lebesgue integrals. The Euler characteristic of an excursion set of a box is the
Morse-theoretic count `morseEulerCount`.

Definitions owned by other roadmaps of the spatial-statistics family are verbatim local copies
of their `Suggested.lean` definitions, each with a docstring naming owner and section:
`IsSecondOrderField`, `IsSecondOrderStationary`, `stationaryCov` and `IsMeanSquareContinuous`
(SecondOrderRandomFields §§1.1, 1.3, 1.5), and `Eucl`, `unitBallVolume`, `steinerPolynomial`
and `intrinsicVolume` (IntegralGeometryOfConvexBodies, its Conventions and §§1.1–1.2). The
implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set Polynomial
open scoped ENNReal NNReal Pointwise

namespace TauCetiRoadmap.GaussianFieldsSupremaAndExcursions

/-! ## Local copies of vocabulary owned elsewhere -/

section LocalCopies

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- Local copy of SecondOrderRandomFields §1.1 (`IsSecondOrderField`): every `Z t` is square
integrable. -/
def IsSecondOrderField (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ t, MemLp (Z t) 2 P

variable {G : Type*} [AddCommGroup G]

/-- Local copy of SecondOrderRandomFields §1.3 (`IsSecondOrderStationary`): second order, with
constant mean and covariance invariant under translation of both arguments. -/
def IsSecondOrderStationary (Z : G → Ω → ℝ) (P : Measure Ω) : Prop :=
  IsSecondOrderField Z P ∧ (∀ s t, P[Z s] = P[Z t]) ∧
    ∀ s t h, cov[Z (s + h), Z (t + h); P] = cov[Z s, Z t; P]

/-- Local copy of SecondOrderRandomFields §1.3 (`stationaryCov`): the stationary covariance
`C(h) = Cov(Z(h), Z(0))`. -/
def stationaryCov (Z : G → Ω → ℝ) (P : Measure Ω) (h : G) : ℝ :=
  cov[Z h, Z 0; P]

/-- Local copy of SecondOrderRandomFields §1.5 (`IsMeanSquareContinuous`):
`E (Z t − Z s)² → 0` as `t → s`, for every `s`. -/
def IsMeanSquareContinuous [TopologicalSpace T] (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ s, Tendsto (fun t ↦ ∫ ω, (Z t ω - Z s ω) ^ 2 ∂P) (𝓝 s) (𝓝 0)

/-- Local copy of IntegralGeometryOfConvexBodies, Conventions (`Eucl`): the model Euclidean
space `ℝ^d`. -/
abbrev Eucl (d : ℕ) := EuclideanSpace ℝ (Fin d)

open Metric in
/-- Local copy of IntegralGeometryOfConvexBodies §1.1 (`unitBallVolume`): `κ j`, the volume of
the closed unit ball of `ℝ^j`. -/
def unitBallVolume (j : ℕ) : ℝ :=
  volume.real (closedBall (0 : Eucl j) 1)

variable {d : ℕ} in
open Metric in
/-- Local copy of IntegralGeometryOfConvexBodies §1.2 (`steinerPolynomial`): the polynomial of
degree at most `d` interpolating `ε ↦ V_d(K + ε B^d)` at `ε = 0, 1, …, d`. -/
def steinerPolynomial (K : Set (Eucl d)) : ℝ[X] :=
  Lagrange.interpolate (Finset.range (d + 1)) (fun i : ℕ ↦ (i : ℝ))
    (fun i ↦ volume.real (K + closedBall (0 : Eucl d) (i : ℝ)))

variable {d : ℕ} in
/-- Local copy of IntegralGeometryOfConvexBodies §1.2 (`intrinsicVolume`): the intrinsic volume
`V_j(K)`, the coefficient of `ε^{d-j}` in the Steiner polynomial divided by `κ_{d-j}`, and `0`
for `j > d`. -/
def intrinsicVolume (j : ℕ) (K : Set (Eucl d)) : ℝ :=
  if j ≤ d then (steinerPolynomial K).coeff (d - j) / unitBallVolume (d - j) else 0

end LocalCopies

/-! ## Layer 1: the canonical metric and metric entropy -/

-- Consumed in this layer (supplied by Mathlib and Tau Ceti).
#check @ProbabilityTheory.IsGaussianProcess
#check @MeasureTheory.eLpNorm_add_le
#check @Metric.coveringNumber
#check @Metric.packingNumber
#check @Metric.coveringNumber_le_packingNumber
#check @Metric.packingNumber_two_mul_le_externalCoveringNumber
#check @Metric.externalCoveringNumber_le_coveringNumber
#check @Real.log

section Layer1

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- 1.1. The **canonical pseudometric** `d(s, t) = (E (f s − f t)²)^{1/2}` of a field. -/
def canonicalDist (f : T → Ω → ℝ) (P : Measure Ω) (s t : T) : ℝ :=
  Real.sqrt (∫ ω, (f s ω - f t ω) ^ 2 ∂P)

/-- 1.1. **The canonical pseudometric**: for a second-order field, `d` is a pseudometric, and
for a centred one `d(s, t)² = C(s, s) + C(t, t) − 2 C(s, t)`. -/
theorem canonicalDist_properties {P : Measure Ω} [IsProbabilityMeasure P] {f : T → Ω → ℝ}
    (hf : IsSecondOrderField f P) :
    (∀ s t, 0 ≤ canonicalDist f P s t) ∧ (∀ t, canonicalDist f P t t = 0) ∧
      (∀ s t, canonicalDist f P s t = canonicalDist f P t s) ∧
      (∀ r s t, canonicalDist f P r t ≤ canonicalDist f P r s + canonicalDist f P s t) ∧
      ((∀ t, P[f t] = 0) → ∀ s t, canonicalDist f P s t ^ 2 =
        cov[f s, f s; P] + cov[f t, f t; P] - 2 * cov[f s, f t; P]) := by
  sorry

/-- 1.2. The **covering number** `N(ε)`: the least number of closed `d`-balls of radius `ε`,
centred in `T`, that cover `T`; `⊤` when there is no finite cover. -/
def canonicalCoveringNumber (f : T → Ω → ℝ) (P : Measure Ω) (ε : ℝ) : ℕ∞ :=
  ⨅ (C : Finset T) (_ : ∀ t, ∃ c ∈ C, canonicalDist f P t c ≤ ε), (C.card : ℕ∞)

/-- 1.2. The square root of the metric entropy, `H(ε)^{1/2} = (log N(ε))^{1/2}`, with value `∞`
when `N(ε) = ∞`. -/
def sqrtEntropy (f : T → Ω → ℝ) (P : Measure Ω) (ε : ℝ) : ℝ≥0∞ :=
  if canonicalCoveringNumber f P ε = ⊤ then ⊤
  else ENNReal.ofReal (Real.sqrt (Real.log (canonicalCoveringNumber f P ε).toNat))

/-- 1.2. The diameter of `T` for the canonical pseudometric, in `[0, ∞]`. -/
def canonicalDiam (f : T → Ω → ℝ) (P : Measure Ω) : ℝ≥0∞ :=
  ⨆ (s : T) (t : T), ENNReal.ofReal (canonicalDist f P s t)

/-- 1.2. The **entropy integral** `∫_0^δ H(ε)^{1/2} dε`, for `δ ∈ [0, ∞]`. -/
def entropyIntegral (f : T → Ω → ℝ) (P : Measure Ω) (δ : ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ ε in {ε : ℝ | 0 < ε ∧ ENNReal.ofReal ε ≤ δ}, sqrtEntropy f P ε

/-- 1.2. **Covering numbers and the entropy integral**: `N` is antitone; `N(ε) = 1` once
`ε ≥ diam T` for nonempty `T`; for a second-order field, a finite entropy integral forces a
finite diameter and finite covering numbers at every positive radius; and the entropy integral
does not grow beyond the diameter. -/
theorem canonicalCoveringNumber_properties (f : T → Ω → ℝ) (P : Measure Ω) :
    Antitone (canonicalCoveringNumber f P) ∧
      (∀ ε : ℝ, Nonempty T → 0 ≤ ε → canonicalDiam f P ≤ ENNReal.ofReal ε →
        canonicalCoveringNumber f P ε = 1) ∧
      (IsSecondOrderField f P → entropyIntegral f P (canonicalDiam f P / 2) < ⊤ →
        canonicalDiam f P < ⊤ ∧ ∀ ε : ℝ, 0 < ε → canonicalCoveringNumber f P ε < ⊤) ∧
      ∀ δ, canonicalDiam f P ≤ δ →
        entropyIntegral f P δ = entropyIntegral f P (canonicalDiam f P) := by
  sorry

end Layer1

/-! ## Layer 2: Dudley's bound and sample continuity -/

-- Consumed in this layer (supplied by Mathlib and Tau Ceti).
#check @ProbabilityTheory.mgf_gaussianReal
#check @ProbabilityTheory.HasSubgaussianMGF
#check @Finset.sup'
#check @HolderOnWith
#check @Real.rpow
#check @MeasureTheory.charFun

section Layer2

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- 2.1. **Dudley's entropy bound**: there is a universal constant `K` such that, for every
centred Gaussian field, `E sup_T f ≤ K ∫_0^{diam(T)/2} H(ε)^{1/2} dε` and
`E sup_{d(s,t) ≤ δ} |f t − f s| ≤ K ∫_0^δ H(ε)^{1/2} dε`, both suprema taken over finite
subsets. -/
theorem dudley_entropy_bound :
    ∃ K : ℝ, 0 < K ∧ ∀ (Ω T : Type*) [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] (f : T → Ω → ℝ), IsGaussianProcess f P → (∀ t, P[f t] = 0) →
      (∀ (F : Finset T) (hF : F.Nonempty),
        ENNReal.ofReal (∫ ω, F.sup' hF (fun t ↦ f t ω) ∂P) ≤
          ENNReal.ofReal K * entropyIntegral f P (canonicalDiam f P / 2)) ∧
      ∀ (δ : ℝ), 0 < δ → ∀ (F : Finset (T × T)) (hF : F.Nonempty),
        (∀ p ∈ F, canonicalDist f P p.1 p.2 ≤ δ) →
        ENNReal.ofReal (∫ ω, F.sup' hF (fun p ↦ |f p.2 ω - f p.1 ω|) ∂P) ≤
          ENNReal.ofReal K * entropyIntegral f P (ENNReal.ofReal δ) := by
  sorry

/-- 2.2. **Continuity from finite entropy**: if the entropy integral is finite, the Gaussian
field has a modification whose paths are bounded and uniformly continuous for `d`. -/
theorem exists_continuous_modification_of_entropyIntegral {P : Measure Ω}
    [IsProbabilityMeasure P] {f : T → Ω → ℝ} (hf : IsGaussianProcess f P)
    (hH : entropyIntegral f P (canonicalDiam f P / 2) < ⊤) :
    ∃ f' : T → Ω → ℝ, (∀ t, Measurable (f' t)) ∧ (∀ t, f' t =ᵐ[P] f t) ∧
      ∀ ω, (∃ M, ∀ t, |f' t ω| ≤ M) ∧
        ∀ η > 0, ∃ δ > 0, ∀ s t, canonicalDist f P s t < δ → |f' s ω - f' t ω| < η := by
  sorry

/-- 2.3. **Hölder continuity**: a centred Gaussian field on `ℝ^N` with
`d(s, t) ≤ C ‖s − t‖^α` has a modification whose paths are `γ`-Hölder on every ball, for every
`γ < α`. -/
theorem exists_holder_modification {N : ℕ} {P : Measure Ω} [IsProbabilityMeasure P]
    {f : Eucl N → Ω → ℝ} (hf : IsGaussianProcess f P) (hc : ∀ t, P[f t] = 0) {C α : ℝ}
    (hα : 0 < α) (hd : ∀ s t, canonicalDist f P s t ≤ C * dist s t ^ α) :
    ∃ f' : Eucl N → Ω → ℝ, (∀ t, Measurable (f' t)) ∧ (∀ t, f' t =ᵐ[P] f t) ∧
      ∀ ω, ∀ γ : ℝ≥0, (γ : ℝ) < α → ∀ R : ℝ, ∃ K : ℝ≥0,
        HolderOnWith K γ (fun t ↦ f' t ω) (Metric.closedBall 0 R) := by
  sorry

/-- 2.3. **The logarithmic modulus criterion**: a centred Gaussian field on a compact
`T ⊆ ℝ^N` with `E |f s − f t|² ≤ C |log |s − t||^{-1-α}` for `|s − t| < η ≤ 1` has a
modification with continuous paths on `T`. -/
theorem exists_continuous_modification_of_logModulus {N : ℕ} {T : Set (Eucl N)}
    (hT : IsCompact T) {P : Measure Ω} [IsProbabilityMeasure P] {f : Eucl N → Ω → ℝ}
    (hf : IsGaussianProcess f P) (hc : ∀ t, P[f t] = 0) {C α η : ℝ} (hC : 0 < C)
    (hα : 0 < α) (hη : 0 < η) (hη₁ : η ≤ 1)
    (hmod : ∀ s ∈ T, ∀ t ∈ T, dist s t < η →
      ∫ ω, (f s ω - f t ω) ^ 2 ∂P ≤ C * |Real.log (dist s t)| ^ (-1 - α)) :
    ∃ f' : Eucl N → Ω → ℝ, (∀ t, Measurable (f' t)) ∧ (∀ t ∈ T, f' t =ᵐ[P] f t) ∧
      ∀ ω, ContinuousOn (fun t ↦ f' t ω) T := by
  sorry

/-- 2.3. **The spectral criterion**: a centred stationary Gaussian field on `ℝ^d` whose spectral
measure has a finite moment of order `ε ∈ (0, 2]` has a modification whose paths are `γ`-Hölder
on every ball for every `γ < ε/2`, in particular continuous. -/
theorem exists_holder_modification_of_spectralMoment {d : ℕ} {P : Measure Ω}
    [IsProbabilityMeasure P] {f : Eucl d → Ω → ℝ} (hf : IsGaussianProcess f P)
    (hc : ∀ t, P[f t] = 0) (hstat : IsSecondOrderStationary f P) (F : Measure (Eucl d))
    [IsFiniteMeasure F] (hF : ∀ h, charFun F h = (stationaryCov f P h : ℂ)) {ε : ℝ}
    (hε : 0 < ε) (hε₂ : ε ≤ 2) (hmom : Integrable (fun x ↦ ‖x‖ ^ ε) F) :
    ∃ f' : Eucl d → Ω → ℝ, (∀ t, Measurable (f' t)) ∧ (∀ t, f' t =ᵐ[P] f t) ∧
      ∀ ω, ∀ γ : ℝ≥0, (γ : ℝ) < ε / 2 → ∀ R : ℝ, ∃ K : ℝ≥0,
        HolderOnWith K γ (fun t ↦ f' t ω) (Metric.closedBall 0 R) := by
  sorry

end Layer2

/-! ## Layer 3: the Borell–TIS inequality -/

-- Consumed in this layer (supplied by Mathlib and Tau Ceti).
#check @ProbabilityTheory.multivariateGaussian
#check @ProbabilityTheory.gaussianReal
#check @ProbabilityTheory.IsGaussian.exists_integrable_exp_sq

section Layer3

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- 3.1. **Borell–TIS for Gaussian vectors**: for a centred Gaussian vector with covariance
`S`, the maximum exceeds its mean by more than `u > 0` with probability at most
`exp(−u² / (2 max_i S_ii))`. -/
theorem borell_tis_finite {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (S : Matrix ι ι ℝ) (hS : S.PosSemidef) {u : ℝ} (hu : 0 < u) :
    multivariateGaussian 0 S {x | u < Finset.univ.sup' Finset.univ_nonempty (fun i ↦ x i) -
        ∫ y, Finset.univ.sup' Finset.univ_nonempty (fun i ↦ y i) ∂multivariateGaussian 0 S} ≤
      ENNReal.ofReal (Real.exp (-u ^ 2 / (2 * ⨆ i, S i i))) := by
  sorry

/-- 3.2. **The Borell–TIS inequality**: for a centred Gaussian field on a countable set, almost
surely bounded above, `‖f‖ = sup_T f` is integrable, the variances are bounded,
`P(‖f‖ − E‖f‖ > u) ≤ exp(−u² / (2σ_T²))` with `σ_T² = sup_T E f(t)²`, and for every median `m`
of `‖f‖`, `P(‖f‖ > m + σ_T r) ≤ 1 − Φ(r)`. -/
theorem borell_tis [Countable T] [Nonempty T] {P : Measure Ω} [IsProbabilityMeasure P]
    {f : T → Ω → ℝ} (hf : IsGaussianProcess f P) (hc : ∀ t, P[f t] = 0)
    (hbdd : ∀ᵐ ω ∂P, BddAbove (range fun t ↦ f t ω)) :
    Integrable (fun ω ↦ ⨆ t, f t ω) P ∧ BddAbove (range fun t ↦ ∫ ω, f t ω ^ 2 ∂P) ∧
      (∀ u : ℝ, 0 < u →
        P {ω | u < (⨆ t, f t ω) - ∫ ω', (⨆ t, f t ω') ∂P} ≤
          ENNReal.ofReal (Real.exp (-u ^ 2 / (2 * ⨆ t, ∫ ω, f t ω ^ 2 ∂P)))) ∧
      ∀ m : ℝ, 2⁻¹ ≤ P {ω | (⨆ t, f t ω) ≤ m} → ∀ r : ℝ, 0 ≤ r →
        P {ω | m + Real.sqrt (⨆ t, ∫ ω, f t ω ^ 2 ∂P) * r < ⨆ t, f t ω} ≤
          ENNReal.ofReal (1 - cdf (gaussianReal 0 1) r) := by
  sorry

/-- 3.3. **Borell–TIS for continuous fields**: on a separable topological space, a centred
Gaussian field with continuous paths, almost surely bounded above, has an integrable supremum
with the Gaussian tail bound of 3.2. -/
theorem borell_tis_of_continuous [TopologicalSpace T] [TopologicalSpace.SeparableSpace T]
    [Nonempty T] {P : Measure Ω} [IsProbabilityMeasure P] {f : T → Ω → ℝ}
    (hf : IsGaussianProcess f P) (hc : ∀ t, P[f t] = 0) (hcont : ∀ ω, Continuous fun t ↦ f t ω)
    (hbdd : ∀ᵐ ω ∂P, BddAbove (range fun t ↦ f t ω)) :
    Integrable (fun ω ↦ ⨆ t, f t ω) P ∧ BddAbove (range fun t ↦ ∫ ω, f t ω ^ 2 ∂P) ∧
      ∀ u : ℝ, 0 < u →
        P {ω | u < (⨆ t, f t ω) - ∫ ω', (⨆ t, f t ω') ∂P} ≤
          ENNReal.ofReal (Real.exp (-u ^ 2 / (2 * ⨆ t, ∫ ω, f t ω ^ 2 ∂P))) := by
  sorry

/-- 3.3. **Exponential square integrability**: the supremum of `|f|` of a centred Gaussian field
on a countable set, when almost surely finite, has `E exp(α ‖f‖²) < ∞` for some `α > 0`. -/
theorem integrable_exp_sq_iSup_abs [Countable T] [Nonempty T] {P : Measure Ω}
    [IsProbabilityMeasure P] {f : T → Ω → ℝ} (hf : IsGaussianProcess f P)
    (hc : ∀ t, P[f t] = 0) (hbdd : ∀ᵐ ω ∂P, BddAbove (range fun t ↦ |f t ω|)) :
    ∃ α : ℝ, 0 < α ∧ Integrable (fun ω ↦ Real.exp (α * (⨆ t, |f t ω|) ^ 2)) P := by
  sorry

end Layer3

/-! ## Layer 4: lower bounds and Fernique's theorem -/

section Layer4

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 4.1. **Sudakov's minoration in covering-number form**: there is a universal `c > 0` with
`c ε H(ε)^{1/2} ≤ sup_F E max_F f` for every centred Gaussian field and every `ε > 0`, the
supremum over finite nonempty `F ⊆ T`. -/
theorem sudakov_minoration_coveringNumber :
    ∃ c : ℝ, 0 < c ∧ ∀ (Ω T : Type*) [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] (f : T → Ω → ℝ), IsGaussianProcess f P → (∀ t, P[f t] = 0) →
      ∀ ε : ℝ, 0 < ε →
        ENNReal.ofReal (c * ε) * sqrtEntropy f P ε ≤
          ⨆ (F : Finset T) (hF : F.Nonempty),
            ENNReal.ofReal (∫ ω, F.sup' hF (fun t ↦ f t ω) ∂P) := by
  sorry

/-- 4.2. **The growth lemma**: there are universal `c, C > 0` such that if `t₁, …, t_M` are
pairwise at canonical distance at least `a` and each `H i` is a finite nonempty set within
`a / C` of `t i`, then the expected maximum over the union exceeds `c a √(log M)` plus the least
expected maximum over a single `H i`. -/
theorem integral_sup'_biUnion_ge :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ (Ω T : Type*) [MeasurableSpace Ω] [DecidableEq T]
      (P : Measure Ω) [IsProbabilityMeasure P] (f : T → Ω → ℝ), IsGaussianProcess f P →
      (∀ t, P[f t] = 0) → ∀ (a : ℝ), 0 < a → ∀ (M : ℕ) (hM : 0 < M) (t : Fin M → T)
      (H : Fin M → Finset T) (hH : ∀ i, (H i).Nonempty)
      (hU : (Finset.univ.biUnion H).Nonempty),
      (∀ i j, i ≠ j → a ≤ canonicalDist f P (t i) (t j)) →
      (∀ i, ∀ s ∈ H i, canonicalDist f P s (t i) ≤ a / C) →
      c * a * Real.sqrt (Real.log M) +
          (Finset.univ.inf' (Finset.univ_nonempty_iff.2 ⟨⟨0, hM⟩⟩)
            fun i ↦ ∫ ω, (H i).sup' (hH i) (fun s ↦ f s ω) ∂P) ≤
        ∫ ω, (Finset.univ.biUnion H).sup' hU (fun s ↦ f s ω) ∂P := by
  sorry

/-- 4.3. **Fernique's theorem**: for a centred, mean-square continuous, second-order stationary
Gaussian field on a compact abelian group, sample continuity, sample boundedness, and
finiteness of the entropy integral are equivalent. -/
theorem fernique_stationary_tfae {G : Type*} [AddCommGroup G] [TopologicalSpace G]
    [IsTopologicalAddGroup G] [CompactSpace G] {P : Measure Ω} [IsProbabilityMeasure P]
    {f : G → Ω → ℝ} (hf : IsGaussianProcess f P) (hc : ∀ t, P[f t] = 0)
    (hms : IsMeanSquareContinuous f P) (hstat : IsSecondOrderStationary f P) :
    List.TFAE [∃ f' : G → Ω → ℝ, (∀ t, Measurable (f' t)) ∧ (∀ t, f' t =ᵐ[P] f t) ∧
        ∀ ω, Continuous fun t ↦ f' t ω,
      ∃ f' : G → Ω → ℝ, (∀ t, Measurable (f' t)) ∧ (∀ t, f' t =ᵐ[P] f t) ∧
        ∀ ω, ∃ M, ∀ t, |f' t ω| ≤ M,
      entropyIntegral f P (canonicalDiam f P / 2) < ⊤] := by
  sorry

end Layer4

/-! ## Layer 5: level crossings and the Kac–Rice formula -/

-- Consumed in this layer (supplied by Mathlib and Tau Ceti).
#check @LipschitzWith.lintegral_normDet_fderiv_eq_lintegral_encard
#check @LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum
#check @ProbabilityTheory.HasLaw
#check @ProbabilityTheory.IndepFun
#check @MeasureTheory.Measure.hausdorffMeasure
#check @dimH
#check @Matrix.PosDef
#check @Set.encard

section Layer5

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 5.1. The **upcrossings** of the level `u` by `g` in `[0, T]`: points `t` with `g t = u` such
that `g < u` just before `t` and `g > u` just after `t`. -/
def upcrossings (g : ℝ → ℝ) (u T : ℝ) : Set ℝ :=
  {t ∈ Icc 0 T | g t = u ∧ ∃ ε > 0, (∀ s ∈ Ioo (t - ε) t, g s < u) ∧ ∀ s ∈ Ioo t (t + ε), u < g s}

/-- 5.1. **Bulinskaya's lemma**: a process with `C¹` paths whose one-dimensional laws have
densities bounded by a constant `M` has, almost surely, no point of `[a, b]` at which it equals
`u` with vanishing derivative. -/
theorem measure_exists_eq_and_deriv_eq_zero {P : Measure Ω} [IsProbabilityMeasure P]
    {f : ℝ → Ω → ℝ} (hm : ∀ t, Measurable (f t)) (hC1 : ∀ ω, ContDiff ℝ 1 fun t ↦ f t ω)
    {M : ℝ≥0∞} (hM : M ≠ ⊤) (hdens : ∀ t, P.map (f t) ≤ M • volume) (u a b : ℝ) :
    P {ω | ∃ t ∈ Icc a b, f t ω = u ∧ deriv (fun s ↦ f s ω) t = 0} = 0 := by
  sorry

/-- 5.2. **Rice's formula**: for a centred stationary Gaussian process on `ℝ` with unit variance,
continuously differentiable paths and second spectral moment `λ₂ = Var f'(0)`, the expected
number of upcrossings of `u` in `[0, T]` is `T λ₂^{1/2} e^{-u²/2} / (2π)`, and the expected
number of points of `[0, T]` at level `u` is twice that. -/
theorem rice_formula {P : Measure Ω} [IsProbabilityMeasure P] {f : ℝ → Ω → ℝ}
    (hf : IsGaussianProcess f P) (hstat : IsSecondOrderStationary f P) (hc : ∀ t, P[f t] = 0)
    (hvar : Var[f 0; P] = 1) (hC1 : ∀ ω, ContDiff ℝ 1 fun t ↦ f t ω) (u T : ℝ) :
    ∫⁻ ω, (upcrossings (fun t ↦ f t ω) u T).encard ∂P =
        ENNReal.ofReal (T * Real.sqrt (Var[fun ω ↦ deriv (fun t ↦ f t ω) 0; P]) /
          (2 * Real.pi) * Real.exp (-u ^ 2 / 2)) ∧
      ∫⁻ ω, ({t ∈ Icc 0 T | f t ω = u}.encard : ℝ≥0∞) ∂P =
        ENNReal.ofReal (T * Real.sqrt (Var[fun ω ↦ deriv (fun t ↦ f t ω) 0; P]) /
          Real.pi * Real.exp (-u ^ 2 / 2)) := by
  sorry

/-- 5.3. The matrix of first partial derivatives `(∂ⱼ Fᵢ(t))ᵢⱼ` of `F : ℝⁿ → ℝⁿ` at `t`. -/
def derivMatrix {n : ℕ} (F : Eucl n → Eucl n) (t : Eucl n) : Fin n → Fin n → ℝ :=
  fun i j ↦ fderiv ℝ F t (EuclideanSpace.single j 1) i

/-- 5.3. **Kac's counting formula**: for a `C¹` map `F : ℝⁿ → ℝⁿ`, a continuous mark `g`, a
compact `T` and an open `B`, if every solution of `F t = u` in `T` lies in the interior, has its
mark off the frontier of `B` and a nonsingular derivative, then the solutions are finitely many
and, for every small `ε > 0`, their number with mark in `B` is
`∫_T δ_ε(F t − u) 1_B(g t) |det DF(t)| dt`, with `δ_ε` the normalized indicator of the ball
`B(0, ε)`. -/
theorem integral_bump_eq_ncard_levelSet {n K : ℕ} {F : Eucl n → Eucl n}
    {g : Eucl n → (Fin K → ℝ)} {T : Set (Eucl n)} (hT : IsCompact T) {B : Set (Fin K → ℝ)}
    (hB : IsOpen B) {u : Eucl n} (hF : ContDiff ℝ 1 F) (hg : Continuous g)
    (hreg : ∀ t ∈ T, F t = u →
      t ∈ interior T ∧ g t ∉ frontier B ∧ (Matrix.of (derivMatrix F t)).det ≠ 0) :
    {t ∈ T | F t = u}.Finite ∧ ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      ∫ t in T, (volume.real (Metric.ball u ε))⁻¹ *
          (Metric.ball u ε).indicator (fun _ ↦ (1 : ℝ)) (F t) *
          B.indicator (fun _ ↦ (1 : ℝ)) (g t) * |(Matrix.of (derivMatrix F t)).det| =
        ({t ∈ T | F t = u ∧ g t ∈ B}.ncard : ℝ) := by
  sorry

/-- 5.3. **The Kac–Rice upper bound** with marks: let `F : ℝⁿ → ℝⁿ` have `C¹` paths and the
mark field `g` continuous paths, let `T` be compact and `B` an open set of marks. Suppose that
almost surely every solution of `F t = u` in `T` is interior, has a nonsingular derivative and has
its mark off the frontier of `B`; that the weighted law of `F t` has the kernel `q t`, that is
`E[φ(F t) |det DF(t)| 1_B(g t)] = ∫ φ(v) q t v dv` for all measurable `φ ≥ 0`; and that
`v ↦ ∫_T q t v dt` is continuous at `u`. Then the expected number of solutions of `F t = u` in
`T` with mark in `B` is at most `∫_T q t u dt`. -/
theorem lintegral_encard_levelSet_le {P : Measure Ω} [IsProbabilityMeasure P] {n K : ℕ}
    {F : Eucl n → Ω → Eucl n} {g : Eucl n → Ω → (Fin K → ℝ)}
    (hFm : Measurable (Function.uncurry F)) (hgm : Measurable (Function.uncurry g))
    (hC1 : ∀ ω, ContDiff ℝ 1 (fun t ↦ F t ω)) (hgc : ∀ ω, Continuous fun t ↦ g t ω)
    {T : Set (Eucl n)} (hT : IsCompact T) {B : Set (Fin K → ℝ)} (hB : IsOpen B) (u : Eucl n)
    (hreg : ∀ᵐ ω ∂P, ∀ t ∈ T, F t ω = u → t ∈ interior T ∧ g t ω ∉ frontier B ∧
      (Matrix.of (derivMatrix (fun s ↦ F s ω) t)).det ≠ 0)
    (q : Eucl n → Eucl n → ℝ≥0∞) (hq : Measurable (Function.uncurry q))
    (hlaw : ∀ t ∈ T, ∀ φ : Eucl n → ℝ≥0∞, Measurable φ →
      ∫⁻ ω, φ (F t ω) * ENNReal.ofReal |(Matrix.of (derivMatrix (fun s ↦ F s ω) t)).det| *
          B.indicator (fun _ ↦ (1 : ℝ≥0∞)) (g t ω) ∂P =
        ∫⁻ v, φ v * q t v)
    (hcont : ContinuousAt (fun v ↦ ∫⁻ t in T, q t v) u) :
    ∫⁻ ω, ({t ∈ T | F t ω = u ∧ g t ω ∈ B}.encard : ℝ≥0∞) ∂P ≤ ∫⁻ t in T, q t u := by
  sorry

/-- 5.3. **The Kac–Rice metatheorem** with marks: under the hypotheses of
`lintegral_encard_levelSet_le`, if moreover the counts at levels near `u` have an integrable
majorant, the expected number of solutions of `F t = u` in `T` with mark in `B` is
`∫_T q t u dt`. -/
theorem lintegral_encard_levelSet {P : Measure Ω} [IsProbabilityMeasure P] {n K : ℕ}
    {F : Eucl n → Ω → Eucl n} {g : Eucl n → Ω → (Fin K → ℝ)}
    (hFm : Measurable (Function.uncurry F)) (hgm : Measurable (Function.uncurry g))
    (hC1 : ∀ ω, ContDiff ℝ 1 (fun t ↦ F t ω)) (hgc : ∀ ω, Continuous fun t ↦ g t ω)
    {T : Set (Eucl n)} (hT : IsCompact T) {B : Set (Fin K → ℝ)} (hB : IsOpen B) (u : Eucl n)
    (hreg : ∀ᵐ ω ∂P, ∀ t ∈ T, F t ω = u → t ∈ interior T ∧ g t ω ∉ frontier B ∧
      (Matrix.of (derivMatrix (fun s ↦ F s ω) t)).det ≠ 0)
    (q : Eucl n → Eucl n → ℝ≥0∞) (hq : Measurable (Function.uncurry q))
    (hlaw : ∀ t ∈ T, ∀ φ : Eucl n → ℝ≥0∞, Measurable φ →
      ∫⁻ ω, φ (F t ω) * ENNReal.ofReal |(Matrix.of (derivMatrix (fun s ↦ F s ω) t)).det| *
          B.indicator (fun _ ↦ (1 : ℝ≥0∞)) (g t ω) ∂P =
        ∫⁻ v, φ v * q t v)
    (hdom : ∃ (δ : ℝ) (M : Ω → ℝ≥0∞), 0 < δ ∧ Measurable M ∧ (∫⁻ ω, M ω ∂P) < ⊤ ∧
      ∀ᵐ ω ∂P, ∀ v ∈ Metric.ball u δ, ({t ∈ T | F t ω = v ∧ g t ω ∈ B}.encard : ℝ≥0∞) ≤ M ω)
    (hcont : ContinuousAt (fun v ↦ ∫⁻ t in T, q t v) u) :
    ∫⁻ ω, ({t ∈ T | F t ω = u ∧ g t ω ∈ B}.encard : ℝ≥0∞) ∂P = ∫⁻ t in T, q t u := by
  sorry

/-- 5.4. **The Gaussian Kac–Rice formula** with marks: let `f` on `ℝⁿ` with values in `ℝⁿ` have
`C¹` paths with derivative matrix `Df(t) = Φ (Y t)` for an injective linear `Φ` from `ℝ^D` and a
field `Y` with values in `ℝ^D`, and let the mark field `g` with values in `ℝ^K` have continuous
paths. Let `(f, Y, g)` be a centred Gaussian field with a nondegenerate joint law of
`(f t, Y t, g t)` at every `t ∈ T`, and with the logarithmic modulus bound on the increments of
`Y` and `g`. Let `T` be compact with `H^{n-1}(∂T) < ∞` and `B` open with
`dim_H ∂B ≤ D + K − 1`. With `p t` the continuous density of `f t` and `R t` the regression of
`W t = (Y t, g t)` on `f t`, the expected number of `t ∈ T` with `f t = u` and `W t ∈ B` is
`∫_T p_t(u) E[|det Φ(A)| 1_B(A, y)] dt` for `(A, y) = W t − R t (f t − u)`, whose law is the
conditional law of `W t` given `f t = u`. -/
theorem lintegral_encard_levelSet_gaussian {P : Measure Ω} [IsProbabilityMeasure P] {n D K : ℕ}
    {f : Eucl n → Ω → Eucl n} {Y : Eucl n → Ω → (Fin D → ℝ)} {g : Eucl n → Ω → (Fin K → ℝ)}
    (Φ : (Fin D → ℝ) →ₗ[ℝ] (Fin n → Fin n → ℝ)) (hΦ : Function.Injective Φ)
    (hY : ∀ t ω, derivMatrix (fun s ↦ f s ω) t = Φ (Y t ω))
    (hfm : Measurable (Function.uncurry f)) (hYm : Measurable (Function.uncurry Y))
    (hgm : Measurable (Function.uncurry g))
    (hC1 : ∀ ω, ContDiff ℝ 1 (fun t ↦ f t ω)) (hgc : ∀ ω, Continuous fun t ↦ g t ω)
    {T : Set (Eucl n)} (hT : IsCompact T) (hTb : μH[n - 1] (frontier T) < ⊤)
    {B : Set ((Fin D → ℝ) × (Fin K → ℝ))} (hB : IsOpen B)
    (hBb : dimH (frontier B) ≤ (D + K - 1 : ℕ)) (u : Eucl n)
    (hG : IsGaussianProcess (fun t ω ↦ (f t ω, (Y t ω, g t ω))) P)
    (hcent : ∀ t, ∫ ω, (f t ω, (Y t ω, g t ω)) ∂P = 0)
    (hnd : ∀ t ∈ T, (Matrix.of fun a b : Fin n ⊕ Fin D ⊕ Fin K ↦
      cov[fun ω ↦ Sum.elim (f t ω ·) (Sum.elim (Y t ω) (g t ω)) a,
        fun ω ↦ Sum.elim (f t ω ·) (Sum.elim (Y t ω) (g t ω)) b; P]).PosDef)
    (hmod : ∃ C α η : ℝ, 0 < C ∧ 0 < α ∧ 0 < η ∧ η ≤ 1 ∧ ∀ s ∈ T, ∀ t ∈ T, dist s t < η →
      (∀ d, ∫ ω, (Y s ω d - Y t ω d) ^ 2 ∂P ≤ C * |Real.log (dist s t)| ^ (-1 - α)) ∧
      ∀ k, ∫ ω, (g s ω k - g t ω k) ^ 2 ∂P ≤ C * |Real.log (dist s t)| ^ (-1 - α))
    (p : Eucl n → Eucl n → ℝ≥0∞) (hpc : ∀ t ∈ T, Continuous (p t))
    (hp : ∀ t ∈ T, HasLaw (f t) (volume.withDensity (p t)) P)
    (R : Eucl n → Eucl n →L[ℝ] ((Fin D → ℝ) × (Fin K → ℝ)))
    (hR : ∀ t ∈ T, IndepFun (fun ω ↦ (Y t ω, g t ω) - R t (f t ω)) (f t) P) :
    ∫⁻ ω, ({t ∈ T | f t ω = u ∧ (Y t ω, g t ω) ∈ B}.encard : ℝ≥0∞) ∂P =
      ∫⁻ t in T, p t u * ∫⁻ ω,
        (let W := (Y t ω, g t ω) - R t (f t ω - u)
         ENNReal.ofReal |(Matrix.of (Φ W.1)).det| * B.indicator (fun _ ↦ (1 : ℝ≥0∞)) W) ∂P := by
  sorry

end Layer5

/-! ## Layer 6: excursion sets and their Morse count -/

-- Consumed in this layer (supplied by Mathlib and Tau Ceti).
#check @Polynomial.hermite
#check @Matrix.charpoly
#check @connectedComponentIn

section Layer6

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 6.1. **Gaussian random matrices and Hermite polynomials**: if the entries of a random
`n × n` matrix `Δ` are jointly Gaussian and centred with `E Δᵢⱼ Δₖₗ = ℰ(i, j, k, l) − δᵢⱼ δₖₗ`
for a function `ℰ` symmetric in its four arguments, then `det(Δ − x I)` is integrable and
`E det(Δ − x I) = (−1)ⁿ Hₙ(x)`, with `Hₙ` the probabilists' Hermite polynomial. -/
theorem integral_det_sub_smul_one {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ}
    (Δ : Ω → Matrix (Fin n) (Fin n) ℝ)
    (hΔ : IsGaussianProcess (fun (ij : Fin n × Fin n) ω ↦ Δ ω ij.1 ij.2) P)
    (hc : ∀ i j, ∫ ω, Δ ω i j ∂P = 0) (E : Fin n → Fin n → Fin n → Fin n → ℝ)
    (hE : ∀ i j k l, E i j k l = E j i k l ∧ E i j k l = E k l i j ∧ E i j k l = E i k j l)
    (hcov : ∀ i j k l, cov[fun ω ↦ Δ ω i j, fun ω ↦ Δ ω k l; P] =
      E i j k l - if i = j ∧ k = l then 1 else 0) (x : ℝ) :
    Integrable (fun ω ↦ (Δ ω - x • 1).det) P ∧
      ∫ ω, (Δ ω - x • 1).det ∂P = (-1) ^ n * aeval x (hermite n) := by
  sorry

/-- 6.2. The connected components of the excursion set `{t ∈ [0, L] : g t ≥ u}`. -/
def excursionComponents (g : ℝ → ℝ) (u L : ℝ) : Set (Set ℝ) :=
  {c | ∃ t ∈ {t ∈ Icc 0 L | u ≤ g t}, c = connectedComponentIn {t ∈ Icc 0 L | u ≤ g t} t}

/-- 6.2. **Components and upcrossings**: for a `C¹` function on `ℝ` with `g 0 ≠ u` and no point
of `[0, L]` at level `u` with vanishing derivative, the excursion set above `u` in `[0, L]` has
`1_{g 0 ≥ u}` plus the number of upcrossings of `u` in `[0, L]` connected components. -/
theorem encard_excursionComponents_eq {g : ℝ → ℝ} (hg : ContDiff ℝ 1 g) {u L : ℝ} (hL : 0 ≤ L)
    (h0 : g 0 ≠ u) (hreg : ∀ t ∈ Icc 0 L, g t = u → deriv g t ≠ 0) :
    (excursionComponents g u L).encard =
      (if u ≤ g 0 then 1 else 0) + (upcrossings g u L).encard := by
  sorry

/-- 6.2. **The mean number of components on an interval**: for a centred stationary Gaussian
process on `ℝ` with variance `σ² > 0`, `C¹` paths and second spectral moment `λ₂`, the expected
number of components of `{t ∈ [0, L] : f t ≥ u}` is `Ψ(u/σ) + e^{-u²/(2σ²)} L λ₂^{1/2} / (2πσ)`,
where `Ψ` is the standard Gaussian tail. -/
theorem lintegral_encard_excursionComponents {P : Measure Ω} [IsProbabilityMeasure P]
    {f : ℝ → Ω → ℝ} (hf : IsGaussianProcess f P) (hstat : IsSecondOrderStationary f P)
    (hc : ∀ t, P[f t] = 0) {σ : ℝ} (hσ : 0 < σ) (hvar : Var[f 0; P] = σ ^ 2)
    (hC1 : ∀ ω, ContDiff ℝ 1 fun t ↦ f t ω) (u : ℝ) {L : ℝ} (hL : 0 ≤ L) :
    ∫⁻ ω, (excursionComponents (fun t ↦ f t ω) u L).encard ∂P =
      ENNReal.ofReal ((gaussianReal 0 1).real (Ici (u / σ)) +
        Real.exp (-u ^ 2 / (2 * σ ^ 2)) * L *
          Real.sqrt (Var[fun ω ↦ deriv (fun t ↦ f t ω) 0; P]) / (2 * Real.pi * σ)) := by
  sorry

variable {n : ℕ}

/-- 6.3. Differentiation along the `i`th coordinate direction. -/
def coordDeriv (i : Fin n) (g : Eucl n → ℝ) (t : Eucl n) : ℝ :=
  fderiv ℝ g t (EuclideanSpace.single i 1)

/-- 6.3. The gradient and the upper-triangular entries of the Hessian, each entry listed once. -/
def gradientHessian (g : Eucl n → ℝ) (t : Eucl n) :
    Fin n ⊕ {ij : Fin n × Fin n // ij.1 ≤ ij.2} → ℝ :=
  Sum.elim (fun i ↦ coordDeriv i g t) (fun ij ↦ coordDeriv ij.1.1 (coordDeriv ij.1.2 g) t)

/-- 6.3. The **index** of a real square matrix: the number of negative real roots of its
characteristic polynomial, counted with multiplicity. For a symmetric matrix this is the number
of negative eigenvalues. -/
def negIndex {ι : Type*} [Fintype ι] [DecidableEq ι] (H : Matrix ι ι ℝ) : ℕ :=
  (H.charpoly.roots.filter (· < 0)).card

/-- 6.3. The open face of the box `∏ᵢ [0, Lᵢ]` with free coordinates `S`, the other coordinates
fixed at `Lᵢ` where `ε i` holds and at `0` otherwise. -/
def boxFace (L : Fin n → ℝ) (S : Finset (Fin n)) (ε : {i // i ∉ S} → Bool) : Set (Eucl n) :=
  {t | (∀ i ∈ S, 0 < t i ∧ t i < L i) ∧ ∀ i : {i // i ∉ S}, t i = if ε i then L i else 0}

/-- 6.3. The number of points of the face `(S, ε)` at which `g ≥ u`, the derivatives along the
face vanish, the outward normal derivatives are positive, and the Hessian along the face has
index `k`. -/
def criticalCount (g : Eucl n → ℝ) (u : ℝ) (L : Fin n → ℝ) (S : Finset (Fin n))
    (ε : {i // i ∉ S} → Bool) (k : ℕ) : ℕ∞ :=
  {t | t ∈ boxFace L S ε ∧ u ≤ g t ∧ (∀ i ∈ S, coordDeriv i g t = 0) ∧
    (∀ i : {i // i ∉ S}, if ε i then 0 < coordDeriv i g t else coordDeriv i g t < 0) ∧
    negIndex (Matrix.of fun i j : S ↦ coordDeriv i (coordDeriv j g) t) = k}.encard

/-- 6.3. The **Morse count** of the excursion set `{g ≥ u}` of the box `∏ᵢ [0, Lᵢ]`:
the sum over faces `J` and over the critical points of `g` on `J` counted by `criticalCount`
of `(−1)^{dim J − index}`. -/
def morseEulerCount (g : Eucl n → ℝ) (u : ℝ) (L : Fin n → ℝ) : ℤ :=
  ∑ S : Finset (Fin n), ∑ ε : {i // i ∉ S} → Bool, ∑ k ∈ Finset.range (S.card + 1),
    (-1) ^ (S.card - k) * ((criticalCount g u L S ε k).toNat : ℤ)

/-- 6.3. The **Euler characteristic densities**: `ρ₀(x) = Ψ(x)` and
`ρ_k(x) = (2π)^{-(k+1)/2} H_{k-1}(x) e^{-x²/2}` for `k ≥ 1`. -/
def eulerCharDensity (k : ℕ) (x : ℝ) : ℝ :=
  if k = 0 then (gaussianReal 0 1).real (Ici x)
  else (2 * Real.pi) ^ (-((k : ℝ) + 1) / 2) * aeval x (hermite (k - 1)) * Real.exp (-x ^ 2 / 2)

/-- 6.3. **Regularity of Gaussian excursion sets**: for a centred stationary Gaussian field with
`C²` paths, positive variance, a non-degenerate joint law of first and second derivatives and a
logarithmic modulus bound on the second derivatives, almost surely every critical point of the
restriction of a path to a face of the box has a level different from `u`, a nonsingular Hessian
along the face and nonzero normal derivatives. -/
theorem ae_morse_boxFace {P : Measure Ω} [IsProbabilityMeasure P]
    {f : Eucl n → Ω → ℝ} (hf : IsGaussianProcess f P) (hfm : Measurable (Function.uncurry f))
    (hc : ∀ t, P[f t] = 0) (hstat : IsSecondOrderStationary f P)
    (hC2 : ∀ ω, ContDiff ℝ 2 (fun t ↦ f t ω)) (hvar : 0 < Var[f 0; P])
    (hnd : ∀ t : Eucl n, (Matrix.of fun a b ↦
      cov[fun ω ↦ gradientHessian (fun s ↦ f s ω) t a,
        fun ω ↦ gradientHessian (fun s ↦ f s ω) t b; P]).PosDef)
    (hH : ∃ C α η : ℝ, 0 < C ∧ 0 < α ∧ 0 < η ∧ η ≤ 1 ∧ ∀ i j (s t : Eucl n), dist s t < η →
      (∫ ω, (coordDeriv i (coordDeriv j (fun v ↦ f v ω)) s -
        coordDeriv i (coordDeriv j (fun v ↦ f v ω)) t) ^ 2 ∂P) ≤
          C * |Real.log (dist s t)| ^ (-1 - α))
    (u : ℝ) (L : Fin n → ℝ) :
    ∀ᵐ ω ∂P, ∀ (S : Finset (Fin n)) (ε : {i // i ∉ S} → Bool), ∀ t ∈ boxFace L S ε,
      (∀ i ∈ S, coordDeriv i (fun s ↦ f s ω) t = 0) → f t ω ≠ u ∧
        (Matrix.of fun i j : S ↦ coordDeriv i (coordDeriv j (fun s ↦ f s ω)) t).det ≠ 0 ∧
        ∀ i : {i // i ∉ S}, coordDeriv i (fun s ↦ f s ω) t ≠ 0 := by
  sorry

/-- 6.4. **The interior term**: under the hypotheses of `ae_morse_boxFace`, with nondegeneracy of
the joint law of the value, the gradient and the Hessian entries on and above the diagonal, the
expected numbers of interior critical points of index `k` above `u` are finite, and their
alternating sum is
`|T| (det Λ)^{1/2} / ((2π)^{(n+1)/2} σⁿ) H_{n-1}(u/σ) e^{-u²/(2σ²)}`, with `Λ` the covariance
matrix of the gradient and `|T| = ∏ᵢ Lᵢ`. -/
theorem lintegral_criticalCount_interior {P : Measure Ω} [IsProbabilityMeasure P] (hn : 0 < n)
    {f : Eucl n → Ω → ℝ} (hf : IsGaussianProcess f P) (hfm : Measurable (Function.uncurry f))
    (hc : ∀ t, P[f t] = 0) (hstat : IsSecondOrderStationary f P)
    (hC2 : ∀ ω, ContDiff ℝ 2 (fun t ↦ f t ω)) {σ : ℝ} (hσ : 0 < σ)
    (hvar : Var[f 0; P] = σ ^ 2)
    (hnd : ∀ t : Eucl n, (Matrix.of fun a b ↦
      cov[fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) a,
        fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) b;
          P]).PosDef)
    (hH : ∃ C α η : ℝ, 0 < C ∧ 0 < α ∧ 0 < η ∧ η ≤ 1 ∧ ∀ i j (s t : Eucl n), dist s t < η →
      (∫ ω, (coordDeriv i (coordDeriv j (fun v ↦ f v ω)) s -
        coordDeriv i (coordDeriv j (fun v ↦ f v ω)) t) ^ 2 ∂P) ≤
          C * |Real.log (dist s t)| ^ (-1 - α))
    (u : ℝ) (L : Fin n → ℝ) (hL : ∀ i, 0 < L i) :
    let ε₀ : {i // i ∉ (Finset.univ : Finset (Fin n))} → Bool :=
      fun i ↦ (i.2 (Finset.mem_univ i.1)).elim
    (∀ k, ∫⁻ ω, (criticalCount (fun s ↦ f s ω) u L Finset.univ ε₀ k : ℝ≥0∞) ∂P < ⊤) ∧
      ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ (n - k) *
          (∫⁻ ω, (criticalCount (fun s ↦ f s ω) u L Finset.univ ε₀ k : ℝ≥0∞) ∂P).toReal =
        (∏ i, L i) * Real.sqrt (Matrix.of fun i j ↦
            cov[fun ω ↦ coordDeriv i (fun s ↦ f s ω) 0,
              fun ω ↦ coordDeriv j (fun s ↦ f s ω) 0; P]).det /
          ((2 * Real.pi) ^ (((n : ℝ) + 1) / 2) * σ ^ n) *
          aeval (u / σ) (hermite (n - 1)) * Real.exp (-u ^ 2 / (2 * σ ^ 2)) := by
  sorry

/-- 6.4. **The mean Morse count on a box**: under the hypotheses of
`lintegral_criticalCount_interior`, the Morse count of the excursion set above `u` of
`∏ᵢ [0, Lᵢ]` is integrable with mean
`Ψ(u/σ) + e^{-u²/(2σ²)} ∑_{S ≠ ∅} (∏_{i ∈ S} Lᵢ) (det Λ_S)^{1/2} H_{|S|-1}(u/σ) /
((2π)^{(|S|+1)/2} σ^{|S|})`, with `Λ_S` the covariance matrix of the derivatives along `S`. -/
theorem integral_morseEulerCount_box {P : Measure Ω} [IsProbabilityMeasure P]
    {f : Eucl n → Ω → ℝ} (hf : IsGaussianProcess f P) (hfm : Measurable (Function.uncurry f))
    (hc : ∀ t, P[f t] = 0) (hstat : IsSecondOrderStationary f P)
    (hC2 : ∀ ω, ContDiff ℝ 2 (fun t ↦ f t ω)) {σ : ℝ} (hσ : 0 < σ)
    (hvar : Var[f 0; P] = σ ^ 2)
    (hnd : ∀ t : Eucl n, (Matrix.of fun a b ↦
      cov[fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) a,
        fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) b;
          P]).PosDef)
    (hH : ∃ C α η : ℝ, 0 < C ∧ 0 < α ∧ 0 < η ∧ η ≤ 1 ∧ ∀ i j (s t : Eucl n), dist s t < η →
      (∫ ω, (coordDeriv i (coordDeriv j (fun v ↦ f v ω)) s -
        coordDeriv i (coordDeriv j (fun v ↦ f v ω)) t) ^ 2 ∂P) ≤
          C * |Real.log (dist s t)| ^ (-1 - α))
    (u : ℝ) (L : Fin n → ℝ) (hL : ∀ i, 0 < L i) :
    Integrable (fun ω ↦ (morseEulerCount (fun s ↦ f s ω) u L : ℝ)) P ∧
      ∫ ω, (morseEulerCount (fun s ↦ f s ω) u L : ℝ) ∂P =
        (gaussianReal 0 1).real (Ici (u / σ)) + Real.exp (-u ^ 2 / (2 * σ ^ 2)) *
          ∑ S ∈ Finset.univ.filter (fun S : Finset (Fin n) ↦ S.Nonempty),
            (∏ i ∈ S, L i) * Real.sqrt (Matrix.of fun i j : S ↦
                cov[fun ω ↦ coordDeriv i (fun s ↦ f s ω) 0,
                  fun ω ↦ coordDeriv j (fun s ↦ f s ω) 0; P]).det *
              aeval (u / σ) (hermite (S.card - 1)) /
              ((2 * Real.pi) ^ (((S.card : ℝ) + 1) / 2) * σ ^ S.card) := by
  sorry

/-- 6.4. **The isotropic box in intrinsic volumes**: for an isotropic field with coordinate
derivative variance `λ₂`, the mean Morse count of the excursion set of the box `R = ∏ᵢ [0, Lᵢ]`
is `∑_{k=0}^{n} V_k(R) λ₂^{k/2} σ^{-k} ρ_k(u/σ)`. -/
theorem integral_morseEulerCount_box_isotropic {P : Measure Ω} [IsProbabilityMeasure P]
    {f : Eucl n → Ω → ℝ} (hf : IsGaussianProcess f P)
    (hfm : Measurable (Function.uncurry f)) (hc : ∀ t, P[f t] = 0)
    (hC2 : ∀ ω, ContDiff ℝ 2 (fun t ↦ f t ω))
    (hiso : ∃ K : ℝ → ℝ, ∀ s t, cov[f s, f t; P] = K (dist s t))
    {σ lambda₂ : ℝ} (hσ : 0 < σ) (hvar : Var[f 0; P] = σ ^ 2)
    (hLambda : ∀ i, Var[fun ω ↦ coordDeriv i (fun s ↦ f s ω) 0; P] = lambda₂)
    (hnd : ∀ t : Eucl n, (Matrix.of fun a b ↦
      cov[fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) a,
        fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) b;
          P]).PosDef)
    (hH : ∃ C α η : ℝ, 0 < C ∧ 0 < α ∧ 0 < η ∧ η ≤ 1 ∧ ∀ i j (s t : Eucl n), dist s t < η →
      (∫ ω, (coordDeriv i (coordDeriv j (fun v ↦ f v ω)) s -
        coordDeriv i (coordDeriv j (fun v ↦ f v ω)) t) ^ 2 ∂P) ≤
          C * |Real.log (dist s t)| ^ (-1 - α))
    (u : ℝ) (L : Fin n → ℝ) (hL : ∀ i, 0 < L i) :
    Integrable (fun ω ↦ (morseEulerCount (fun s ↦ f s ω) u L : ℝ)) P ∧
      ∫ ω, (morseEulerCount (fun s ↦ f s ω) u L : ℝ) ∂P =
        ∑ k ∈ Finset.range (n + 1),
          intrinsicVolume k {t : Eucl n | ∀ i, t i ∈ Icc 0 (L i)} *
            lambda₂ ^ ((k : ℝ) / 2) / σ ^ k * eulerCharDensity k (u / σ) := by
  sorry

/-- 6.4. **The isotropic cube**: on `[0, L]ⁿ` the mean Morse count is
`Ψ(u/σ) + e^{-u²/(2σ²)} ∑_{k=1}^{n} (n choose k) L^k λ₂^{k/2} H_{k-1}(u/σ) /
((2π)^{(k+1)/2} σ^k)`. -/
theorem integral_morseEulerCount_cube {P : Measure Ω} [IsProbabilityMeasure P]
    {f : Eucl n → Ω → ℝ} (hf : IsGaussianProcess f P) (hfm : Measurable (Function.uncurry f))
    (hc : ∀ t, P[f t] = 0) (hC2 : ∀ ω, ContDiff ℝ 2 (fun t ↦ f t ω))
    (hiso : ∃ K : ℝ → ℝ, ∀ s t, cov[f s, f t; P] = K (dist s t))
    {σ lambda₂ L : ℝ} (hσ : 0 < σ) (hL : 0 < L) (hvar : Var[f 0; P] = σ ^ 2)
    (hLambda : ∀ i, Var[fun ω ↦ coordDeriv i (fun s ↦ f s ω) 0; P] = lambda₂)
    (hnd : ∀ t : Eucl n, (Matrix.of fun a b ↦
      cov[fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) a,
        fun ω ↦ Sum.elim (fun _ : Unit ↦ f t ω) (gradientHessian (fun s ↦ f s ω) t) b;
          P]).PosDef)
    (hH : ∃ C α η : ℝ, 0 < C ∧ 0 < α ∧ 0 < η ∧ η ≤ 1 ∧ ∀ i j (s t : Eucl n), dist s t < η →
      (∫ ω, (coordDeriv i (coordDeriv j (fun v ↦ f v ω)) s -
        coordDeriv i (coordDeriv j (fun v ↦ f v ω)) t) ^ 2 ∂P) ≤
          C * |Real.log (dist s t)| ^ (-1 - α))
    (u : ℝ) :
    Integrable (fun ω ↦ (morseEulerCount (fun s ↦ f s ω) u (fun _ ↦ L) : ℝ)) P ∧
      ∫ ω, (morseEulerCount (fun s ↦ f s ω) u (fun _ ↦ L) : ℝ) ∂P =
        (gaussianReal 0 1).real (Ici (u / σ)) + Real.exp (-u ^ 2 / (2 * σ ^ 2)) *
          ∑ k ∈ Finset.Icc 1 n,
            ((n.choose k : ℝ) * L ^ k * lambda₂ ^ ((k : ℝ) / 2) *
              aeval (u / σ) (hermite (k - 1))) /
            ((2 * Real.pi) ^ (((k : ℝ) + 1) / 2) * σ ^ k) := by
  sorry

end Layer6

end TauCetiRoadmap.GaussianFieldsSupremaAndExcursions
