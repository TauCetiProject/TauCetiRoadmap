/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Fourier.AddCircle
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.Process.Filtration
public import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic
public import TauCeti.Analysis.Normed.Interpolation.RealMethod.SecondMean.Basic
public import TauCeti.Analysis.Normed.Module.RademacherSum.Moment
public import TauCeti.LinearAlgebra.Complex.Complexification
public import TauCeti.MeasureTheory.Function.Lorentz
public import TauCeti.MeasureTheory.Integral.UncenteredMaximalFunction
public import TauCeti.Probability.Distributions.Rademacher.Basic

/-!
# R-boundedness of operator families: target signatures

The README is the specification. The declarations below state the main targets
against the pinned dependencies. Finite tests record the law and the two moments.
The real and complex lattice statements use the models from TypeCotype §§2.5–2.6.
The short completed proofs check the interfaces used in the open targets.
The shared definitions reproduce the interfaces from RandomSums, TypeCotype and
HilbertTransformAndLittlewoodPaleyTheory. Use their library versions when implementing
the targets. No instance of a geometric property is inferred from a choice of field.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Metric
open scoped ENNReal NNReal Topology FourierTransform BigOperators ComplexConjugate
open ENNReal (ofReal)

namespace TauCetiRoadmap.RBoundedness

/-! ## Shared coefficient spaces and constants -/

section Shared
variable {𝕜 : Type*} [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
variable {Ω : Type*} [MeasurableSpace Ω]

/-- The period-one circle used to sample uniform complex phases. -/
abbrev Torus := AddCircle (1 : ℝ)

/-- Law of a uniform scalar on the complex unit circle. -/
def phaseLaw : Measure ℂ :=
  (AddCircle.haarAddCircle : Measure Torus).map (AddCircle.fourier 1)

/-- The phase law has mass one, as in the conventions of RandomSums. -/
theorem phaseLaw_probability : IsProbabilityMeasure phaseLaw := by
  exact (Measure.isProbabilityMeasure_map_iff
    (AddCircle.fourier (T := (1 : ℝ)) 1).continuous.measurable.aemeasurable).2 inferInstance

attribute [instance] phaseLaw_probability

/-- Invariance in distribution under multiplication by every scalar of modulus one. -/
def SymmetricLaw (𝕜 : Type*) [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] [MeasurableSpace E] (μ : Measure Ω) (Z : Ω → E) : Prop :=
  ∀ a : 𝕜, ‖a‖ = 1 → IdentDistrib (fun ω ↦ a • Z ω) Z μ μ

/-- Shape of the unit law. Theorems take probability mass one as a separate instance. -/
def IsUnitLaw (ν : Measure 𝕜) : Prop :=
  (∀ᵐ z ∂ν, ‖z‖ = 1) ∧ SymmetricLaw 𝕜 ν id

/-- The real projections of a standard scalar Gaussian with second moment one. -/
def IsStandardGaussianLaw (ν : Measure 𝕜) : Prop :=
  ∀ a : 𝕜, ν.map (fun z ↦ RCLike.re (a * z)) =
    gaussianReal 0 (‖a‖₊ ^ 2 / (1 + ‖(RCLike.I : 𝕜)‖₊))

/-- Finite linear combination of the vectors with the given scalar coefficients. -/
def synthesis {ι : Type*} [Fintype ι] (x : ι → X) (z : ι → 𝕜) : X :=
  ∑ i, z i • x i

/-- Lᵖ norm of the sum with independent scalar coefficients of common law ν. -/
def lawNorm {ι : Type*} [Fintype ι] (ν : Measure 𝕜) (p : ℝ≥0∞) (x : ι → X) : ℝ≥0∞ :=
  eLpNorm (synthesis x : (ι → 𝕜) → X) p (Measure.pi fun _ : ι ↦ ν)

/-- A uniform comparison of the q- and p-moments over all finite tuples in E. -/
def MomentBound (ν : Measure 𝕜) (E : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (q p : ℝ≥0∞) (K : ℝ≥0) : Prop :=
  ∀ n (x : Fin n → E), lawNorm ν q x ≤ K * lawNorm ν p x

/-- Optimal uniform bound for the q-moment by the p-moment of a real sign sum. -/
def bestSignConstant (q p : ℝ) : ℝ≥0 :=
  sInf {c : ℝ≥0 | ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (n : ℕ) (x : Fin n → E),
    TauCeti.rademacherMoment q x ≤ c * TauCeti.rademacherMoment p x}

end Shared

universe v
variable {𝕜 : Type*} [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜]
variable {X : Type v} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
variable {Y : Type*} [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]
variable {Z : Type*} [NormedAddCommGroup Z] [NormedSpace 𝕜 Z]
variable {Ω : Type*} [MeasurableSpace Ω]
variable {u g ν : Measure 𝕜} [IsProbabilityMeasure u] [IsProbabilityMeasure g]
  [IsProbabilityMeasure ν]
variable {p q r s : ℝ≥0∞} {A B : ℝ≥0} {n m : ℕ}

section Geometry
variable (X)
/-- The coefficient norm includes the maximum at infinity. -/
def seqNorm {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] (p : ℝ≥0∞) (x : ι → E) :=
  ofReal ‖WithLp.toLp p x‖

/-- Best type bound for exactly n vectors. -/
def typeAt (ν : Measure 𝕜) (p s : ℝ≥0∞) (n : ℕ) :=
  ⨆ x : Fin n → X, lawNorm ν s x / seqNorm p x

/-- Supremum of the cotype ratios for n vectors. This gives the best constant for
the standard laws at finite moments, and for unit laws also at infinity. -/
def cotypeAt (ν : Measure 𝕜) (q s : ℝ≥0∞) (n : ℕ) :=
  ⨆ x : Fin n → X, seqNorm q x / lawNorm ν s x

/-- Uniform type constant for the given law and moment. -/
def tau (ν : Measure 𝕜) (p s : ℝ≥0∞) := ⨆ n, typeAt X ν p s n

/-- Uniform cotype ratio, with the same moment restrictions as cotypeAt. -/
def cot (ν : Measure 𝕜) (q s : ℝ≥0∞) := ⨆ n, cotypeAt X ν q s n

/-- The cotype constant is finite at some finite exponent at least two. -/
def FiniteCotype (u : Measure 𝕜) :=
  ∃ q : ℝ≥0∞, 2 ≤ q ∧ q < ∞ ∧ cot X u q q < ∞

/-- An isomorphism onto a Hilbert space with distortion at most C. -/
def HilbertCopy (𝕜 : Type*) [RCLike 𝕜] [NormedSpace 𝕜 X] (C : ℝ≥0∞) : Prop :=
  ∃ (H : Type v) (_ : NormedAddCommGroup H) (_ : InnerProductSpace 𝕜 H) (_ : CompleteSpace H)
    (J : X ≃L[𝕜] H), ‖J.toContinuousLinearMap‖ₑ * ‖J.symm.toContinuousLinearMap‖ₑ ≤ C

/-- The Hölder conjugate for 1 ≤ p ≤ ∞, with one and infinity interchanged. -/
def partner (p : ℝ≥0∞) := (1 - p⁻¹)⁻¹

/-- Dual coefficient tests, also with a norming subspace. -/
def dualTest (ν : Measure 𝕜) (q : ℝ≥0∞) (J : Y →ₗᵢ[𝕜] StrongDual 𝕜 X) (x : Fin n → X) :=
  ⨆ (y : Fin n → Y) (_ : lawNorm ν q y ≤ 1), ‖∑ i, J (y i) (x i)‖ₑ

/-- The best constant comparing the norm of an n-term sum with its dual coefficient test. -/
def projectionAt (ν : Measure 𝕜) (p : ℝ≥0∞) (n : ℕ) :=
  ⨆ x : Fin n → X, lawNorm ν p x /
    dualTest X ν (partner p) (LinearIsometry.id : StrongDual 𝕜 X →ₗᵢ[𝕜] StrongDual 𝕜 X) x

/-- The supremum of the finite projection constants at moment p. -/
def kConst (ν : Measure 𝕜) (p : ℝ≥0∞) := ⨆ n, projectionAt X ν p n

/-- Two independent families, with no independence assumption on the products. -/
def doubleNorm (ν : Measure 𝕜) (p : ℝ≥0∞) (x : Fin m × Fin n → X) :=
  eLpNorm (fun z : (Fin m → 𝕜) × (Fin n → 𝕜) ↦
    ∑ i, ∑ j, (z.1 i * z.2 j) • x (i,j)) p
    ((Measure.pi fun _ ↦ ν).prod (Measure.pi fun _ ↦ ν))

/-- The mask class distinguishes full contraction from lower triangular truncation. -/
inductive Mask where
  | full
  | lower
  deriving DecidableEq

/-- A full mask has entries in the scalar unit ball. The lower triangular mask includes the
diagonal. -/
def Allowed (M : Mask) (a : Fin n × Fin n → 𝕜) : Prop :=
  match M with
  | .full => ∀ ij, ‖a ij‖ ≤ 1
  | .lower => ∀ ij, a ij = if ij.2 ≤ ij.1 then 1 else 0

/-- The best uniform multiplier bound on double sums for the specified class of masks. -/
def maskConst (M : Mask) (u : Measure 𝕜) (p : ℝ≥0∞) :=
  ⨆ (k : ℕ) (x : Fin k × Fin k → X) (a : Fin k × Fin k → 𝕜) (_ : Allowed M a),
    doubleNorm X u p (fun ij ↦ a ij • x ij) / doubleNorm X u p x

/-- Least factor αₚ⁺ bounding the independent-entry norm by the row-column product norm. -/
def plus (ν : Measure 𝕜) (p : ℝ≥0∞) :=
  ⨆ (k : ℕ) (l : ℕ) (x : Fin k × Fin l → X), lawNorm ν p x / doubleNorm X ν p x

/-- Least factor αₚ⁻ bounding the row-column product norm by the independent-entry norm. -/
def minus (ν : Measure 𝕜) (p : ℝ≥0∞) :=
  ⨆ (k : ℕ) (l : ℕ) (x : Fin k × Fin l → X), doubleNorm X ν p x / lawNorm ν p x

/-- The geometric mean of the two endpoint bounds with weights 1 − θ and θ. -/
def blend (θ : ℝ) (A B : ℝ≥0∞) := A ^ (1-θ) * B ^ θ

end Geometry

section Hilbert
/-- Differences on a finite filtered probability space, in the set-integral formulation. -/
def FiniteDifferences {N n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (μ : Measure (Fin N)) (F : Filtration ℕ (⊤ : MeasurableSpace (Fin N))) (p : ℝ)
    (d : Fin n → Fin N → E) : Prop :=
  ∀ j, AEStronglyMeasurable[F (j.val + 1)] (d j) μ ∧ MemLp (d j) (ENNReal.ofReal p) μ ∧
    ∀ A : Set (Fin N), MeasurableSet[F j.val] A → ∫ x in A, d j x ∂μ = 0

/-- Least phase-transform bound on finite probability spaces. UMDSpaces §1.1 compares finite
models with the optimal Walsh and general-filtration bounds. -/
def finiteTransformNorm (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] [NormedSpace ℝ E] (p : ℝ) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : ∀ (N n : ℕ) (μ : Measure (Fin N)) [IsProbabilityMeasure μ]
    (F : Filtration ℕ (⊤ : MeasurableSpace (Fin N))) (d : Fin n → Fin N → E),
    FiniteDifferences μ F p d → ∀ c : Fin n → 𝕜, (∀ j, ‖c j‖ = 1) →
    eLpNorm (fun x => ∑ j, c j • d j x) (ENNReal.ofReal p) μ ≤
      C * eLpNorm (fun x => ∑ j, d j x) (ENNReal.ofReal p) μ), (C : ℝ≥0∞)

/-- Two independently moving cutoffs of the Hilbert kernel. -/
def truncatedH {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : ℝ × ℝ) (f : ℝ → E) (x : ℝ) : E :=
  ∫ t in {t : ℝ | r.1 < |t| ∧ |t| < r.2}, (Real.pi * t)⁻¹ • f (x - t)

/-- Independent inner and outer truncations of the principal value. -/
def truncationLimit : Filter (ℝ × ℝ) := (𝓝[>] (0 : ℝ)) ×ˢ atTop

/-- Strong and pointwise principal values with a common operator bound. -/
def HilbertBound (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (p : ℝ) (C : ℝ≥0) : Prop :=
  ∀ f : ℝ → E, MemLp f (ENNReal.ofReal p) volume →
    ∃ g : ℝ → E, MemLp g (ENNReal.ofReal p) volume ∧
      eLpNorm g (ENNReal.ofReal p) volume ≤ C * eLpNorm f (ENNReal.ofReal p) volume ∧
      Tendsto (fun r => eLpNorm (fun x => truncatedH r f x - g x) (ENNReal.ofReal p) volume)
        truncationLimit (𝓝 0) ∧
      ∀ᵐ x ∂volume, Tendsto (fun r => truncatedH r f x) truncationLimit (𝓝 (g x))

/-- Least bound for the Hilbert transform of the given space. -/
def hilbertNorm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] (p : ℝ) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : HilbertBound E p C), (C : ℝ≥0∞)

end Hilbert

/-- Coordinate model with Euclidean norm and Lebesgue measure. -/
abbrev Euclid (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-! ## 1.1 Finite tests and the two moments -/

/-- The output exponent comes first. The supremum allows the same operator many times. -/
def familyBound (ν : Measure 𝕜) (p q : ℝ≥0∞) (S : Set (X →L[𝕜] Y)) :=
  ⨆ (k : ℕ) (T : Fin k → X →L[𝕜] Y) (_ : ∀ i, T i ∈ S) (x : Fin k → X),
    lawNorm ν p (fun i ↦ T i (x i)) / lawNorm ν q x

/-- Uniform operator bound, including the empty and unbounded cases. -/
def uniformBound (S : Set (X →L[𝕜] Y)) := ⨆ T ∈ S, ‖T‖ₑ

variable {S T : Set (X →L[𝕜] Y)}

omit [BorelSpace 𝕜] [IsProbabilityMeasure ν] in
/-- Taking the supremum recovers the simultaneous tests even at a zero denominator. -/
theorem familyBound_le_iff (hf : ∀ k (x : Fin k → X), lawNorm ν q x ≠ ∞) :
    familyBound ν p q S ≤ A ↔ ∀ (k : ℕ) (F : Fin k → X →L[𝕜] Y), (∀ i, F i ∈ S) →
      ∀ x : Fin k → X, lawNorm ν p (fun i ↦ F i (x i)) ≤ A * lawNorm ν q x := by
  simp only [familyBound, iSup_le_iff]
  exact forall_congr' fun k ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    forall_congr' fun x ↦ ENNReal.div_le_iff_le_mul (.inr ENNReal.coe_ne_top) (.inl (hf k x))

omit [BorelSpace 𝕜] [IsProbabilityMeasure ν] in
/-- Restriction to a subfamily decreases the optimal bound. -/
theorem familyBound_mono (h : S ⊆ T) : familyBound ν p q S ≤ familyBound ν p q T := by
  unfold familyBound
  exact iSup_mono fun _ ↦ iSup_mono fun F ↦ iSup_mono' fun hF ↦
    ⟨fun i ↦ h (hF i), le_rfl⟩

omit [BorelSpace 𝕜] [IsProbabilityMeasure ν] in
/-- The empty tuple makes no contribution, even when both norms vanish. -/
theorem familyBound_empty :
    familyBound ν p q (∅ : Set (X →L[𝕜] Y)) = 0 := by
  apply le_antisymm _ bot_le
  simp only [familyBound, iSup_le_iff]
  rintro (_ | k) F hF x
  · have hz : synthesis (𝕜 := 𝕜) (fun i ↦ F i (x i)) = 0 := by
      funext z
      simp [synthesis]
    simp [lawNorm, hz]
  · exact (hF 0).elim

/-- The law conditions used for results common to the two randomizations. -/
def Standard (ν : Measure 𝕜) := IsUnitLaw ν ∨ IsStandardGaussianLaw ν

/-- Finite tuples have finite moments, including the essential supremum for unit scalars. -/
theorem lawNorm_finite (h : Standard ν) (hq : 1 ≤ q) (hf : q < ∞ ∨ IsUnitLaw ν)
    (x : Fin n → X) : lawNorm ν q x ≠ ∞ := by sorry

/-- Extend the finite phase singleton rule from HilbertTransformAndLittlewoodPaleyTheory
§1.1 to the two scalar fields and the admissible Gaussian moments. -/
theorem singleton_bound (h : Standard ν) (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν) (F : X →L[𝕜] Y) :
    familyBound ν p p {F} = ‖F‖ₑ := by sorry

/-- Change moments on the output and input independently. -/
theorem change_moments (h : Standard ν) (hp : p ∈ Ico 1 ∞) (hq : q ∈ Ico 1 ∞)
    (hr : r ∈ Ico 1 ∞) (hs : s ∈ Ico 1 ∞)
    (hout : MomentBound ν Y p s A) (hin : MomentBound ν X r q B) :
    familyBound ν p q S ≤ A * familyBound ν s r S * B := by sorry

/-- The Gaussian bound is no larger than the sign or phase bound. -/
theorem compare_bounds (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    (hp : 1 ≤ p) (hf : p < ∞) (S : Set (X →L[𝕜] Y)) :
    uniformBound S ≤ familyBound g p p S ∧ familyBound g p p S ≤ familyBound u p p S := by sorry

/-- The real-law normalization agrees with Tau Ceti's finite sign moments. -/
theorem real_test {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (S : Set (E →L[ℝ] F)) {a : ℝ} (ha : 1 ≤ a) :
    familyBound TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) S ≤ A ↔
      ∀ (k : ℕ) (T : Fin k → E →L[ℝ] F) (x : Fin k → E), (∀ i, T i ∈ S) →
        TauCeti.rademacherMoment a (fun i ↦ T i (x i)) ≤ A * TauCeti.rademacherMoment a x := by sorry

/-- The torus model used in HilbertTransformAndLittlewoodPaleyTheory §1.1. -/
def steinhausMoment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (p : ℝ)
    {n : ℕ} (x : Fin n → E) : ℝ :=
  (eLpNorm (fun ω : Fin n → AddCircle (1 : ℝ) =>
    ∑ j, AddCircle.fourier (1 : ℤ) (ω j) • x j) (ENNReal.ofReal p) volume).toReal

/-- At equal finite moments the phase inequality is the supplier's unfolded RadBound. -/
theorem phase_test {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [NormedAddCommGroup F] [NormedSpace ℂ F] (S : Set (E →L[ℂ] F)) {a : ℝ} (ha : 1 ≤ a) :
    familyBound phaseLaw (ofReal a) (ofReal a) S ≤ A ↔
      ∀ (k : ℕ) (T : Fin k → E →L[ℂ] F) (x : Fin k → E), (∀ i, T i ∈ S) →
        steinhausMoment a (fun i ↦ T i (x i)) ≤ A * steinhausMoment a x := by sorry

/-! ## 1.2 Repetitions and diagonal operators -/

/-- It suffices to test injective tuples, with no change of constant. -/
theorem distinct_test (hu : IsUnitLaw u) (hp : 1 ≤ p) :
    familyBound u p p S ≤ A ↔ ∀ (k : ℕ) (F : Fin k → X →L[𝕜] Y), Function.Injective F →
      (∀ i, F i ∈ S) → ∀ x : Fin k → X,
        lawNorm u p (fun i ↦ F i (x i)) ≤ A * lawNorm u p x := by sorry

/-- For an enumerated family, the initial segments are sufficient. -/
theorem sequence_test (hu : IsUnitLaw u) (hp : 1 ≤ p)
    (F : ℕ → X →L[𝕜] Y) :
    familyBound u p p (range F) ≤ A ↔ ∀ k (x : Fin k → X),
      lawNorm u p (fun i ↦ F i.val (x i)) ≤ A * lawNorm u p x := by sorry

/-- R-bound of diagonal operators, tested directly on the two arrays of coefficients. -/
theorem diagonal_lift (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    (F : Fin m × Fin n → X →L[𝕜] Y) (hF : ∀ i, F i ∈ S) (x : Fin m × Fin n → X) :
    doubleNorm Y u p (fun i ↦ F i (x i)) ≤
      plus X u p * minus Y u p * familyBound u p p S * doubleNorm X u p x := by sorry

/-! ## 1.3 Closure, algebra and summable families -/

/-- Finite absolute convex combinations with coefficients in the scalar field. -/
def diskHull (𝕜 : Type*) [RCLike 𝕜] [NormedSpace 𝕜 Y] (D : Set Y) : Set Y :=
  {y | ∃ (k : ℕ) (b : Fin k → 𝕜) (z : Fin k → Y), (∀ i, z i ∈ D) ∧
    ∑ i, ‖b i‖ ≤ 1 ∧ y = ∑ i, b i • z i}

/-- Pointwise closed disk containment. Use the existing finite phase hull theorem in
HilbertTransformAndLittlewoodPaleyTheory §1.1 for that specialization. -/
theorem pointwise_hull (h : Standard ν) (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν)
    (hT : ∀ F ∈ T, ∀ x, F x ∈ closure (diskHull 𝕜 ((fun G : X →L[𝕜] Y ↦ G x) '' S))) :
    familyBound ν p p T ≤ familyBound ν p p S := by sorry

/-- The three estimates for union, Minkowski sum and composition. -/
theorem family_algebra (h : Standard ν) (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν)
    (S T : Set (X →L[𝕜] Y)) (U : Set (Y →L[𝕜] Z)) :
    familyBound ν p p (S ∪ T) ≤ familyBound ν p p S + familyBound ν p p T ∧
    familyBound ν p p (image2 (· + ·) S T) ≤ familyBound ν p p S + familyBound ν p p T ∧
    familyBound ν p p (image2 (fun G F ↦ G.comp F) U S) ≤
      familyBound ν p p U * familyBound ν p p S := by sorry

/-- A common bound for indexed families passes to their pointwise weak operator limit.
The hypothesis controls the entire range at each sufficiently late stage. -/
theorem weak_family_limit {ι J : Type*} {l : Filter ι} [l.NeBot] (h : Standard ν)
    (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν)
    (F : ι → J → X →L[𝕜] Y) (G : J → X →L[𝕜] Y)
    (hF : ∀ᶠ i in l, familyBound ν p p (range (F i)) ≤ A)
    (hw : ∀ j x (y : StrongDual 𝕜 Y), Tendsto (fun i ↦ y (F i j x)) l (𝓝 (y (G j x)))) :
    familyBound ν p p (range G) ≤ A := by sorry

/-- Weak operator closure realized by nets. -/
theorem weak_limit {ι : Type*} {l : Filter ι} [l.NeBot] (h : Standard ν)
    (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν) (F : ι → X →L[𝕜] Y) (hF : ∀ i, F i ∈ S)
    (G : X →L[𝕜] Y) (hw : ∀ x (y : StrongDual 𝕜 Y), Tendsto (fun i ↦ y (F i x)) l (𝓝 (y (G x)))) :
    familyBound ν p p (insert G S) = familyBound ν p p S := by sorry

/-- Weak-star limits tested only against the predual. -/
theorem weakStar_limit {ι : Type*} {l : Filter ι} [l.NeBot] (h : Standard ν)
    (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν) {S : Set (X →L[𝕜] StrongDual 𝕜 Y)}
    (F : ι → X →L[𝕜] StrongDual 𝕜 Y) (hF : ∀ i, F i ∈ S)
    (G : X →L[𝕜] StrongDual 𝕜 Y) (hw : ∀ x y, Tendsto (fun i ↦ F i x y) l (𝓝 (G x y))) :
    familyBound ν p p (insert G S) = familyBound ν p p S := by sorry

/-- Weak operator sums of families with a common parameter. -/
theorem family_series {ι : Type*} (h : Standard ν) (hp : 1 ≤ p) (hf : p < ∞ ∨ IsUnitLaw ν)
    (F : ℕ → ι → X →L[𝕜] Y) (G : ι → X →L[𝕜] Y)
    (hw : ∀ i x (y : StrongDual 𝕜 Y),
      Tendsto (fun n ↦ ∑ j ∈ Finset.range n, y (F j i x)) atTop (𝓝 (y (G i x)))) :
    familyBound ν p p (range G) ≤ ∑' j, familyBound ν p p (range (F j)) := by sorry

/-- A union estimate using type of the range and cotype of the domain. -/
theorem union_geometry (hu : IsUnitLaw u) (hp : p ∈ Icc 1 2) (hq : 2 ≤ q)
    (hr : r⁻¹ = p⁻¹ - q⁻¹) (F : ℕ → Set (X →L[𝕜] Y)) (a : ℕ → ℝ)
    (ha : ∀ i, familyBound u p p (F i) ≤ ofReal (a i)) :
    familyBound u p q (⋃ i, F i) ≤ tau Y u p p * cot X u q q * eLpNorm a r Measure.count := by sorry

/-- At cotype exponent q = ∞ the input still needs only the p-moment.
Use contraction on each block before summing its p-th power. -/
theorem union_geometry_top (hu : IsUnitLaw u) (hp : p ∈ Icc 1 2)
    (F : ℕ → Set (X →L[𝕜] Y)) (a : ℕ → ℝ)
    (ha : ∀ i, familyBound u p p (F i) ≤ ofReal (a i)) :
    familyBound u p p (⋃ i, F i) ≤ tau Y u p p * eLpNorm a p Measure.count := by sorry

/-! ## 2.1 Rank one tests for type and cotype -/

/-- Rank one operators with both factors in their closed unit balls. -/
def rankBall (𝕜 X Y : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    [NormedAddCommGroup Y] [NormedSpace 𝕜 Y] : Set (X →L[𝕜] Y) :=
  {T | ∃ (l : StrongDual 𝕜 X) (y : Y), ‖l‖ ≤ 1 ∧ ‖y‖ ≤ 1 ∧ T = l.smulRight y}

/-- The product estimate works for either law. -/
theorem type_cotype_bound (h : Standard ν) (S : Set (X →L[𝕜] Y)) :
    familyBound ν 2 2 S ≤ tau Y ν 2 2 * cot X ν 2 2 * uniformBound S := by sorry

/-- Keeping a single functional or a single output vector gives an exact constant. -/
theorem rank_one_tests (h : Standard ν) (l : StrongDual 𝕜 X) (hl : ‖l‖ = 1)
    (y : Y) (hy : ‖y‖ = 1) :
    familyBound ν 2 2 (l.smulRight '' closedBall (0 : Y) 1) = tau Y ν 2 2 ∧
    familyBound ν 2 2 ((fun f : StrongDual 𝕜 X ↦ f.smulRight y) '' closedBall 0 1) =
      cot X ν 2 2 := by sorry

/-- Characterization for nonzero spaces. -/
theorem uniform_criterion [Nontrivial X] [Nontrivial Y] (h : Standard ν) :
    (∀ S : Set (X →L[𝕜] Y), uniformBound S < ∞ → familyBound ν 2 2 S < ∞) ↔
      cot X ν 2 2 < ∞ ∧ tau Y ν 2 2 < ∞ := by sorry

/-- For Gaussian coefficients the full product is achieved as a supremum on rank one maps. -/
theorem gaussian_ball (hg : IsStandardGaussianLaw g) :
    familyBound g 2 2 (rankBall 𝕜 X Y) = tau Y g 2 2 * cot X g 2 2 ∧
    familyBound g 2 2 (closedBall (0 : X →L[𝕜] Y) 1) = tau Y g 2 2 * cot X g 2 2 := by sorry

/-- Characterization and quantitative Hilbertian distortion. -/
theorem hilbert_ball [CompleteSpace X] (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) :
    (familyBound u 2 2 (closedBall (0 : X →L[𝕜] X) 1) < ∞ ↔ HilbertCopy X 𝕜 ∞) ∧
    (familyBound g 2 2 (closedBall (0 : X →L[𝕜] X) 1) < ∞ →
      HilbertCopy X 𝕜 (familyBound g 2 2 (closedBall (0 : X →L[𝕜] X) 1))) := by sorry

/-- All translations on the real line, including their action at the essential supremum. -/
def translations (𝕜 X : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (p : ℝ≥0∞) [Fact (1 ≤ p)] : Set (Lp X p (volume : Measure ℝ) →L[𝕜] Lp X p (volume : Measure ℝ)) :=
  {T | ∃ t : ℝ, ∀ f, ∀ᵐ s ∂volume, T f s = f (t + s)}

/-- Both random tests for the translation group detect precisely the Hilbertian case. -/
theorem translation_criterion [Nontrivial X] [CompleteSpace X] [Fact (1 ≤ p)]
    (h : Standard ν) :
    familyBound ν 2 2 (translations 𝕜 X p) < ∞ ↔ p = 2 ∧ HilbertCopy X 𝕜 ∞ := by sorry

/-! ## 2.2 The obstruction from finite sup norms -/

/-- Coordinate functionals on the finite supremum space. -/
def coordinates (𝕜 : Type*) [RCLike 𝕜] (n : ℕ) : Set ((Fin n → 𝕜) →L[𝕜] 𝕜) :=
  range (fun i : Fin n ↦ (ContinuousLinearMap.proj i : (Fin n → 𝕜) →L[𝕜] 𝕜))

/-- Weighted finite coordinate sets have exactly the Euclidean bound. -/
theorem coordinate_bound (hu : IsUnitLaw u) (c : Fin n → 𝕜) :
    familyBound u 2 2 (range (fun i ↦ c i •
      (ContinuousLinearMap.proj i : (Fin n → 𝕜) →L[𝕜] 𝕜))) = seqNorm 2 c := by sorry

/-- Repeated coordinate choices are included in both Gaussian tests. -/
theorem coordinate_gaussian (hg : IsStandardGaussianLaw g) (hn : 2 ≤ n) :
    ofReal (Real.sqrt (n / (4 * Real.log (2 * n)))) ≤ familyBound g 2 2 (coordinates 𝕜 n) ∧
    familyBound g 2 2 (coordinates 𝕜 n) ≤ ofReal (Real.sqrt (10 * n / Real.log n)) := by sorry

/-- Finite cotype on the input suffices. The output has no cotype assumption. -/
theorem finite_cotype_comparison [CompleteSpace X] (hu : IsUnitLaw u)
    (hg : IsStandardGaussianLaw g) {a : ℝ} (ha : 2 ≤ a)
    (hc : cot X g (ofReal a) (ofReal a) ≤ A) (S : Set (X →L[𝕜] Y)) :
    eLpNorm id 1 g * familyBound u (ofReal a) (ofReal a) S ≤
      ofReal (12 * Real.sqrt (a * Real.log (80 * Real.sqrt a * A))) *
        familyBound g (ofReal a) (ofReal a) S := by sorry

/-- Testing only scalar-valued families detects finite cotype of the input. -/
theorem scalar_detection [CompleteSpace X] (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) :
    (∀ S : Set (X →L[𝕜] 𝕜), familyBound g 2 2 S < ∞ → familyBound u 2 2 S < ∞) ↔
      FiniteCotype X u := by sorry

/-! ## 2.3 Square functions and mixed norms -/

/-- Take the lattice supremum over the Euclidean coefficient ball, then its norm. -/
def squareNorm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E]
    (absX : X → E) (x : Fin n → X) :=
  ⨆ (y : E) (_ : IsLUB {v | ∃ b : Fin n → ℝ, seqNorm 2 b ≤ 1 ∧
    v = ∑ i, b i • absX (x i)} y), ‖y‖ₑ

/-- A constant for comparing a lattice square function to a random first moment. -/
def SquareComparison (u : Measure 𝕜) {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Lattice E] (absX : X → E) (C D : ℝ≥0∞) : Prop :=
  ∀ k (x : Fin k → X), squareNorm absX x ≤ C * lawNorm u 1 x ∧
    lawNorm u 1 x ≤ D * squareNorm absX x

/-- Coordinatewise ℓʳ norms, also for powers below one. -/
def powerSum {ι : Type*} [Fintype ι] (a : ℝ) (f : ι → Ω → 𝕜) (t : Ω) : ℝ≥0∞ :=
  (∑ i, ‖f i t‖ₑ ^ a) ^ a⁻¹

variable {Ω' : Type*} [MeasurableSpace Ω'] {μ : Measure Ω} {μ' : Measure Ω'}

/-- Simultaneous estimate for maps represented on measurable functions. -/
def PowerTest (μ : Measure Ω) (μ' : Measure Ω') (p q : ℝ≥0∞) (a : ℝ)
    (F : Set ((Ω → 𝕜) → Ω' → 𝕜)) (C : ℝ≥0) : Prop :=
  ∀ (k : ℕ) (T : Fin k → (Ω → 𝕜) → Ω' → 𝕜), (∀ i, T i ∈ F) →
    ∀ f : Fin k → Ω → 𝕜, (∀ i, MemLp (f i) p μ) →
      eLpNorm (powerSum a (fun i ↦ T i (f i))) q μ' ≤ C * eLpNorm (powerSum a f) p μ

/-- Mixed random and lattice estimates in scalar Lᵖ. -/
theorem mixed_square [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hu : IsUnitLaw u)
    (hp : p < ∞) (hq : q < ∞) (S : Set (Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ'))
    (ho : MomentBound u 𝕜 2 q A) (hi : MomentBound u 𝕜 p 2 B) :
    ∀ k (T : Fin k → Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ'), (∀ i, T i ∈ S) →
      ∀ f : Fin k → Lp 𝕜 p μ,
        eLpNorm (powerSum 2 (fun i ↦ ⇑(T i (f i)))) q μ' ≤
          A * familyBound u q p S * B * eLpNorm (powerSum 2 (fun i ↦ ⇑(f i))) p μ := by sorry

/-- Scalar moment comparisons turn the square bound into a mixed family estimate. -/
theorem mixed_of_square [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hu : IsUnitLaw u)
    (hp : p < ∞) (hq : q < ∞) (S : Set (Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ'))
    (ho : MomentBound u 𝕜 q 2 A) (hi : MomentBound u 𝕜 2 p B) {C : ℝ≥0}
    (h : ∀ k (T : Fin k → Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ'), (∀ i, T i ∈ S) →
      ∀ f : Fin k → Lp 𝕜 p μ,
        eLpNorm (powerSum 2 (fun i ↦ ⇑(T i (f i)))) q μ' ≤
          C * eLpNorm (powerSum 2 (fun i ↦ ⇑(f i))) p μ) :
    familyBound u q p S ≤ (A : ℝ≥0∞) * C * B := by sorry

/-- Transfer a family bound to square functions using just the two needed comparisons. -/
theorem square_estimate {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [Lattice F] (absX : X → E) (absY : Y → F)
    (hu : IsUnitLaw u) (hX : SquareComparison u absX ∞ A)
    (hY : SquareComparison u absY B ∞) (G : Fin n → X →L[𝕜] Y) (hG : ∀ i, G i ∈ S)
    (x : Fin n → X) :
    squareNorm absY (fun i ↦ G i (x i)) ≤ B * familyBound u 1 1 S * A * squareNorm absX x := by sorry

omit [BorelSpace 𝕜] [IsProbabilityMeasure u] in
/-- Converse using only the other two comparisons. -/
theorem of_square_estimate {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [Lattice F] (absX : X → E) (absY : Y → F)
    (hX : SquareComparison u absX A ∞) (hY : SquareComparison u absY ∞ B)
    {C : ℝ≥0} (hs : ∀ k (G : Fin k → X →L[𝕜] Y), (∀ i, G i ∈ S) →
      ∀ x : Fin k → X, squareNorm absY (fun i ↦ G i (x i)) ≤ C * squareNorm absX x) :
    familyBound u 1 1 S ≤ (B : ℝ≥0∞) * C * A := by
  let R : ℝ≥0 := B * C * A
  change familyBound u 1 1 S ≤ (R : ℝ≥0∞)
  simp only [familyBound, iSup_le_iff]
  intro k G hG x
  by_cases hx : lawNorm u 1 x = ∞
  · simp [hx]
  apply (ENNReal.div_le_iff_le_mul (.inr ENNReal.coe_ne_top) (.inl hx)).2
  calc
    _ ≤ (B : ℝ≥0∞) * squareNorm absY (fun i ↦ G i (x i)) := (hY k _).2
    _ ≤ (B : ℝ≥0∞) * (C * squareNorm absX x) := mul_le_mul_right (hs k G hG x) _
    _ ≤ (B : ℝ≥0∞) * (C * (A * lawNorm u 1 x)) :=
      mul_le_mul_right (mul_le_mul_right (hX k x).1 _) _
    _ = _ := by simp [R, mul_assoc]

/-- Least constant for simultaneous lattice square-function estimates. -/
def squareBound {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [Lattice F] (absX : X → E) (absY : Y → F)
    (S : Set (X →L[𝕜] Y)) :=
  ⨆ (k : ℕ) (T : Fin k → X →L[𝕜] Y) (_ : ∀ i, T i ∈ S) (x : Fin k → X),
    squareNorm absY (fun i ↦ T i (x i)) / squareNorm absX x

section Lattice
variable {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E] [IsOrderedAddMonoid E]
    [HasSolidNorm E] [IsOrderedModule ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [Lattice F] [IsOrderedAddMonoid F]
    [HasSolidNorm F] [IsOrderedModule ℝ F] [CompleteSpace F]

/-- The two implications use cotype on opposite sides. -/
theorem real_lattice_bounds {a : ℝ} (ha : 2 ≤ a) (S : Set (E →L[ℝ] F)) :
    let v := TauCeti.Probability.rademacherMeasure
    let C := ofReal (5 * Real.sqrt a) * bestSignConstant 2 1 * A
    let Q := squareBound (fun x : E ↦ |x|) (fun y : F ↦ |y|) S
    (cot E v (ofReal a) (ofReal a) ≤ A → Q ≤ C * familyBound v 1 1 S) ∧
    (cot F v (ofReal a) (ofReal a) ≤ A → familyBound v 1 1 S ≤ C * Q) := by sorry

/-- Support function of the coefficient unit ball, evaluated in the lattice order. -/
def LatticePower {ι : Type*} [Fintype ι] (a : ℝ) (x : ι → E) (y : E) :=
  IsLUB {v | ∃ b : ι → ℝ, seqNorm (if a = 1 then ∞ else ofReal (a/(a-1))) b ≤ 1 ∧ v = ∑ i, b i • x i} y

/-- A complex normed lattice with real part E. Completeness is assumed separately
in the Banach space theorems. The coordinates retain the
algebraic complexification. The norm on Z is specified by the lattice modulus. -/
structure LatticeComplexification (E Z : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Lattice E] [IsOrderedAddMonoid E] [HasSolidNorm E] [IsOrderedModule ℝ E]
    [NormedAddCommGroup Z] [NormedSpace ℂ Z] where
  coords : Z ≃ₗ[ℂ] TauCeti.Complexification E
  modulus : Z → E
  modulus_spec : ∀ z, LatticePower 2 ![(coords z).re, (coords z).im] (modulus z)
  norm_modulus : ∀ z, ‖modulus z‖ = ‖z‖

/-- The field change is made separately on the input and the output. -/
theorem complex_lattice_bounds {V W : Type*}
    [NormedAddCommGroup V] [NormedSpace ℂ V] [CompleteSpace V]
    [NormedAddCommGroup W] [NormedSpace ℂ W] [CompleteSpace W]
    (L : LatticeComplexification E V) (M : LatticeComplexification F W)
    {a : ℝ} (ha : 2 ≤ a) (S : Set (V →L[ℂ] W)) :
    let C := ofReal (5 * Real.pi ^ 2 / 4 * Real.sqrt a) * bestSignConstant 2 1 * A
    let Q := squareBound L.modulus M.modulus S
    (cot V phaseLaw (ofReal a) (ofReal a) ≤ A → Q ≤ C * familyBound phaseLaw 1 1 S) ∧
    (cot W phaseLaw (ofReal a) (ofReal a) ≤ A → familyBound phaseLaw 1 1 S ≤ C * Q) := by sorry

end Lattice

/-! ## 3.1 Duality and interpolation of families -/

/-- The family of transposes, using the continuous linear dual over the given field. -/
def adjoints (S : Set (X →L[𝕜] Y)) : Set (StrongDual 𝕜 Y →L[𝕜] StrongDual 𝕜 X) :=
  {G | ∃ T ∈ S, ∀ y x, G y x = y (T x)}

/-- The two inequalities pay for projections on different spaces. -/
theorem dual_estimates [CompleteSpace X] [CompleteSpace Y] (hu : IsUnitLaw u)
    (hp : p ∈ Ioo 1 ∞) (S : Set (X →L[𝕜] Y)) :
    familyBound u (partner p) (partner p) (adjoints S) ≤ kConst X u p * familyBound u p p S ∧
    familyBound u (partner p) (partner p) S ≤
      kConst Y u (partner p) * familyBound u p p (adjoints S) := by sorry

/-- Passing to the bidual preserves the optimal bound, also at one. -/
theorem bidual_bound [CompleteSpace X] [CompleteSpace Y] (hu : IsUnitLaw u)
    (hp : 1 ≤ p) (hf : p < ∞) (S : Set (X →L[𝕜] Y)) :
    familyBound u p p (adjoints (adjoints S)) = familyBound u p p S := by sorry

section Interpolation
variable {ι V W E F G H : Type*}
  [AddCommGroup V] [TopologicalSpace V] [ContinuousAdd V] [T1Space V]
  [AddCommGroup W] [TopologicalSpace W] [ContinuousAdd W] [T1Space W]
  [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup G] [NormedAddCommGroup H]
  [CompleteSpace E] [CompleteSpace F] [CompleteSpace G] [CompleteSpace H]
  {a b θ : ℝ}

/-- Exact complex interpolation for a family acting on the two sum spaces. -/
theorem complex_families [NormedSpace ℂ E] [NormedSpace ℂ F] [NormedSpace ℂ G] [NormedSpace ℂ H]
    [Module ℂ V] [Module ℂ W] (C : TauCeti.CompatibleCouple ℂ E F V)
    (D : TauCeti.CompatibleCouple ℂ G H W) (ht : θ ∈ Ioo 0 1) (ha : 1 < a) (hb : 1 < b)
    (L : ι → C.SumSpace →L[ℂ] D.SumSpace) (L₀ : ι → E →L[ℂ] G) (L₁ : ι → F →L[ℂ] H)
    (h₀ : ∀ i x, L i (C.fstToSum x) = D.fstToSum (L₀ i x))
    (h₁ : ∀ i x, L i (C.sndToSum x) = D.sndToSum (L₁ i x))
    (hE : kConst E phaseLaw (ofReal a) < ∞) (hF : kConst F phaseLaw (ofReal b) < ∞) :
    let P := ofReal (((1-θ)/a + θ/b)⁻¹)
    ∃ M : ι → C.ComplexMethodSpace θ →L[ℂ] D.ComplexMethodSpace θ,
      (∀ i x, TauCeti.CompatibleCouple.ComplexMethodSpace.toSum (M i x) =
        L i (TauCeti.CompatibleCouple.ComplexMethodSpace.toSum x)) ∧
      familyBound phaseLaw P P (range M) ≤
        blend θ (kConst E phaseLaw (ofReal a)) (kConst F phaseLaw (ofReal b)) *
        blend θ (familyBound phaseLaw (ofReal a) (ofReal a) (range L₀))
          (familyBound phaseLaw (ofReal b) (ofReal b) (range L₁)) := by sorry

/-- The second mean on its finite domain, realized isometrically on each side. -/
theorem real_families [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace 𝕜 G] [NormedSpace 𝕜 H]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [NormedSpace ℝ G] [NormedSpace ℝ H]
    [IsScalarTower ℝ 𝕜 E] [IsScalarTower ℝ 𝕜 F] [IsScalarTower ℝ 𝕜 G] [IsScalarTower ℝ 𝕜 H]
    [Module 𝕜 V] [Module 𝕜 W] (C : TauCeti.CompatibleCouple 𝕜 E F V)
    (D : TauCeti.CompatibleCouple 𝕜 G H W) (ht : θ ∈ Ioo 0 1) (ha : 1 < a) (hb : 1 < b)
    (L : ι → C.SumSpace →L[𝕜] D.SumSpace) (L₀ : ι → E →L[𝕜] G) (L₁ : ι → F →L[𝕜] H)
    (h₀ : ∀ i x, L i (C.fstToSum x) = D.fstToSum (L₀ i x))
    (h₁ : ∀ i x, L i (C.sndToSum x) = D.sndToSum (L₁ i x))
    (hu : IsUnitLaw u) (hE : kConst E u (ofReal a) < ∞) (hF : kConst F u (ofReal b) < ∞)
    (J : X →ₗ[𝕜] C.SumSpace) (K : Y →ₗ[𝕜] D.SumSpace)
    (hj : ∀ x, C.secondMean θ (ofReal a) (ofReal b) (J x) = ‖x‖ₑ)
    (hk : ∀ y, D.secondMean θ (ofReal a) (ofReal b) (K y) = ‖y‖ₑ)
    (hjonto : ∀ x, C.secondMean θ (ofReal a) (ofReal b) x < ∞ → ∃ z, J z = x)
    (hs : ∀ y, D.secondMean θ (ofReal a) (ofReal b) y < ∞ → ∃ z, K z = y) :
    let P := ofReal (((1-θ)/a + θ/b)⁻¹)
    ∃ M : ι → X →L[𝕜] Y, (∀ i x, K (M i x) = L i (J x)) ∧
      familyBound u P P (range M) ≤ blend θ (kConst E u (ofReal a)) (kConst F u (ofReal b)) *
        blend θ (familyBound u (ofReal a) (ofReal a) (range L₀))
          (familyBound u (ofReal b) (ofReal b) (range L₁)) := by sorry
end Interpolation

/-! ## 3.2 Diagonals and unconditional decompositions -/

/-- Conditional expectation onto the products of matching phases is contractive. -/
theorem diagonal_projection (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    (x : Fin n × Fin n → X) :
    lawNorm u p (fun i ↦ x (i,i)) ≤ doubleNorm X u p x := by sorry

/-- Products with a fixed sequence or with freely chosen middle factors. -/
def partialProducts (U : ℕ → X →L[𝕜] Y) (V : ℕ → Y →L[𝕜] Z) (D : ℕ → Set (Y →L[𝕜] Y)) :=
  {F : X →L[𝕜] Z | ∃ (k : ℕ) (T : Fin k → Y →L[𝕜] Y),
    (∀ i, T i ∈ D i.val) ∧ F = ∑ i, (V i.val).comp ((T i).comp (U i.val))}

/-- Triangular truncation suffices when the middle factors do not vary with the partial sum. -/
theorem unconditional_families (hu : IsUnitLaw u) (U : ℕ → X →L[𝕜] Y) (V : ℕ → Y →L[𝕜] Z)
    (hU : ∀ (k : ℕ) (x : X), lawNorm u 2 (fun i : Fin k ↦ U i.val x) ≤ A * ‖x‖ₑ)
    (hV : ∀ k (a : Fin k → 𝕜), (∀ i, ‖a i‖ = 1) → ‖∑ i, a i • V i.val‖₊ ≤ B)
    (T : ℕ → Y →L[𝕜] Y) (D : Set (Y →L[𝕜] Y)) :
    familyBound u 2 2 (range U) ≤ A ∧
    familyBound u 2 2 (partialProducts U V (fun i ↦ {T i})) ≤
      (A : ℝ≥0∞) * B * maskConst Y .lower u 2 * familyBound u 2 2 (range T) ∧
    familyBound u 2 2 (partialProducts U V (fun _ ↦ D)) ≤
      (A : ℝ≥0∞) * B * plus Y u 2 * minus Y u 2 * familyBound u 2 2 D := by sorry

/-! ## 3.3 Domination, extensions and averages -/

section LpOperators
variable [Fact (1 ≤ p)] [Fact (1 ≤ q)]

/-- Fibrewise unit disk multipliers on vector-valued Lᵖ. -/
theorem pointwise_multipliers (hu : IsUnitLaw u) (hp : p < ∞) :
    familyBound u p p {T : Lp X p μ →L[𝕜] Lp X p μ |
      ∃ m : Ω → 𝕜, AEStronglyMeasurable m μ ∧ (∀ᵐ t ∂μ, ‖m t‖ ≤ 1) ∧
        ∀ f, ∀ᵐ t ∂μ, T f t = m t • f t} ≤ 1 := by sorry

/-- For domination by a positive operator the scalar moment comparison suffices. -/
theorem dominated (hu : IsUnitLaw u) (hp : p < ∞) (hq : q < ∞)
    (U : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ')
    (hpos : ∀ f : Lp 𝕜 p μ, (∀ᵐ t ∂μ, f t = (‖f t‖ : 𝕜)) →
      ∀ᵐ t ∂μ', U f t = (‖U f t‖ : 𝕜))
    (h : MomentBound u 𝕜 q p A) :
    familyBound u q p {T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ' |
      ∀ f g : Lp 𝕜 p μ, (∀ᵐ t ∂μ, g t = (‖f t‖ : 𝕜)) →
        ∀ᵐ t ∂μ', ‖T f t‖ ≤ ‖U g t‖} ≤ A * ‖U‖ₑ := by sorry

/-- Hilbert-valued tensor extensions characterized on elementary tensors. -/
def tensorFamily (H : Type*) [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (S : Set (Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ')) :=
  {G : Lp H p μ →L[𝕜] Lp H q μ' | ∃ T ∈ S, ∀ (f : Lp 𝕜 p μ) (x : H) (g : Lp H p μ),
    (∀ᵐ t ∂μ, g t = f t • x) → ∀ᵐ t ∂μ', G g t = T f t • x}

/-- Gaussian synthesis uses the comparison on the iterated input spaces. -/
theorem tensor_bound (H : Type*) [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [CompleteSpace H]
    (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) (hp : p < ∞) (hq : q < ∞)
    (S : Set (Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ'))
    (h : ∀ k : ℕ, MomentBound g (Lp (Lp 𝕜 p μ) p (Measure.pi (fun _ : Fin k ↦ u))) q p A) :
    eLpNorm id q g * familyBound u q p (tensorFamily H S) ≤
      A * eLpNorm id p g * familyBound u q p S := by sorry

/-- Family of averages supported on their balls. -/
def ballAverages (𝕜 X : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    [NormedSpace ℝ X] (p : ℝ≥0∞) [Fact (1 ≤ p)] (d : ℕ) :=
  {T : Lp X p (volume : Measure (Euclid d)) →L[𝕜] Lp X p (volume : Measure (Euclid d)) |
    ∃ (z : Euclid d) (r : ℝ), 0 < r ∧ ∀ f, ∀ᵐ x ∂volume,
      T f x = (ball z r).indicator (fun _ ↦ ⨍ y in ball z r, f y) x}

/-- One-sided randomized UMD constant with the chosen coefficient law. -/
def randomizedUMD (u : Measure 𝕜) (E : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedSpace ℝ E] (a : ℝ) :=
  ⨅ (C : ℝ≥0) (_ : ∀ (N k : ℕ) (μ : Measure (Fin N)) [IsProbabilityMeasure μ]
    (F : Filtration ℕ (⊤ : MeasurableSpace (Fin N))) (d : Fin k → Fin N → E),
    FiniteDifferences μ F a d →
    eLpNorm (fun t ↦ lawNorm u (ofReal a) (fun j ↦ d j t)) (ofReal a) μ ≤
      C * eLpNorm (fun t ↦ ∑ j, d j t) (ofReal a) μ), (C : ℝ≥0∞)

/-- For the fixed law, one constant works for every exponent and every space in Type v. -/
theorem ball_bound (d : ℕ) (hd : 0 < d) :
    ∃ C : ℝ≥0, ∀ (E : Type v) [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedSpace ℝ E]
      [IsScalarTower ℝ 𝕜 E] [CompleteSpace E], IsUnitLaw u →
      ∀ (a : ℝ) [Fact (1 ≤ ofReal a)], 1 < a →
        familyBound u (ofReal a) (ofReal a) (ballAverages 𝕜 E (ofReal a) d) ≤
          C * randomizedUMD u E a := by sorry

/-- Put the sign estimate of UMDSpaces §6.1 and its phase extension in family-bound form. -/
theorem stein {ι : Type*} [LinearOrder ι] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X] [CompleteSpace X]
    (hu : IsUnitLaw u) (a : ℝ) [Fact (1 ≤ ofReal a)] (ha : 1 < a)
    (F : Filtration ι ‹MeasurableSpace Ω›) (hF : ∀ i, SigmaFinite (μ.trim (F.le i))) :
    familyBound u (ofReal a) (ofReal a)
      {T : Lp X (ofReal a) μ →L[𝕜] Lp X (ofReal a) μ | ∃ i, ∀ f,
        AEStronglyMeasurable[F i] (T f) μ ∧ ∀ s, MeasurableSet[F i] s → μ s < ∞ →
          ∫ x in s, T f x ∂μ = ∫ x in s, f x ∂μ} ≤ randomizedUMD u X a := by sorry
end LpOperators

/-! ## 4.1 Weighted extrapolation and radial kernels -/

/-- Uncentred maximal function in the convention of RealVariableHarmonicAnalysis. -/
def maximal {d : ℕ} (f : Euclid d → 𝕜) (x : Euclid d) :=
  TauCeti.uncenteredMaximalFunction volume f x

/-- A positive, locally integrable weight with bounded ball characteristic. -/
def Ap {d : ℕ} (a : ℝ) (w : Euclid d → ℝ≥0∞) (K : ℝ≥0) :=
  AEMeasurable w volume ∧ (∀ᵐ x ∂volume, 0 < w x) ∧
  ∀ (z : Euclid d) (r : ℝ), 0 < r → (∫⁻ x in ball z r, w x) < ∞ ∧
    (⨍⁻ x in ball z r, w x) * (⨍⁻ x in ball z r, w x ^ (-(a-1)⁻¹)) ^ (a-1) ≤ K

/-- An operation on representatives induces a map on the admissible classes. -/
def RespectsClasses {d : ℕ} (p : ℝ≥0∞) (μ : Measure (Euclid d))
    (T : (Euclid d → 𝕜) → Euclid d → 𝕜) :=
  ∀ f, MemLp f p μ → ∀ g, f =ᵐ[μ] g → T f =ᵐ[μ] T g

/-- Vector extrapolation for a family acting consistently on all its weighted domains. -/
theorem extrapolate {d : ℕ} (F : Set ((Euclid d → 𝕜) → Euclid d → 𝕜))
    {a b c : ℝ} (ha : 1 < a) (hb : 1 < b) (hc : 1 < c) (Φ : ℝ≥0 → ℝ≥0) (hm : Monotone Φ)
    (hclass : ∀ K w, Ap a w K → ∀ T ∈ F, RespectsClasses (ofReal a) (volume.withDensity w) T)
    (h : ∀ K w, Ap a w K → ∀ T ∈ F, ∀ f, MemLp f (ofReal a) (volume.withDensity w) →
      MemLp (T f) (ofReal a) (volume.withDensity w) ∧
      eLpNorm (T f) (ofReal a) (volume.withDensity w) ≤
        Φ K * eLpNorm f (ofReal a) (volume.withDensity w)) :
    ∃ Ψ : ℝ≥0 → ℝ≥0, Monotone Ψ ∧ ∀ K w, Ap b w K →
      let μ := volume.withDensity w
      (∀ T ∈ F, RespectsClasses (ofReal b) μ T) ∧
      (∀ T ∈ F, ∀ f, MemLp f (ofReal b) μ → MemLp (T f) (ofReal b) μ) ∧
      PowerTest μ μ (ofReal b) (ofReal b) c F (Ψ K) := by sorry

/-- Apply the vector maximal theorem of RealVariableHarmonicAnalysis §6.3 to dominated maps. -/
theorem maximal_domination (d : ℕ) {b c : ℝ} (hb : 1 < b) (hc : 1 < c) :
    ∃ Ψ : ℝ≥0 → ℝ≥0, Monotone Ψ ∧ ∀ K w, Ap b w K →
      let μ := volume.withDensity w
      PowerTest μ μ (ofReal b) (ofReal b) c
        {T : (Euclid d → 𝕜) → Euclid d → 𝕜 | ∀ f, MemLp f (ofReal b) μ →
          AEStronglyMeasurable (T f) μ ∧ ∀ᵐ x ∂μ, ‖T f x‖ₑ ≤ maximal f x} (Ψ K) := by sorry

/-- Unit integrable radial majorant, expressed using essential suprema. -/
def radialTest {d : ℕ} (k : Euclid d → 𝕜) :=
  Integrable k ∧ (∫⁻ x : Euclid d,
    essSup (fun y ↦ ‖k y‖ₑ) (volume.restrict {y | ‖x‖ ≤ ‖y‖})) ≤ 1

/-- The essential outer supremum gives the radial majorant used in
OperatorsOnBochnerSpaces §5.1. The value at the origin may be infinite. -/
theorem radial_envelope {d : ℕ} {k : Euclid d → 𝕜} (hk : radialTest k) :
    let ρ := fun r : ℝ ↦ essSup (fun y ↦ ‖k y‖ₑ) (volume.restrict {y | r ≤ ‖y‖})
    Measurable ρ ∧ Antitone ρ ∧ (∀ᵐ y ∂volume, ‖k y‖ₑ ≤ ρ ‖y‖) ∧
      (∫⁻ y : Euclid d, ρ ‖y‖) ≤ 1 := by sorry

/-- Apply the radial majorant estimate of OperatorsOnBochnerSpaces §5.1. -/
theorem radial_domination {d : ℕ} (k f : Euclid d → 𝕜)
    (hk : radialTest k) (hf : AEStronglyMeasurable f volume)
    (hm : ∀ᵐ x ∂volume, maximal f x < ∞) :
    ∀ᵐ x ∂volume, Integrable (fun y ↦ k y * f (x - y)) ∧
      ‖∫ y, k y * f (x - y)‖ₑ ≤ maximal f x := by sorry

/-- On weighted classes the convolution itself still uses Lebesgue measure. -/
def RadialConvolution {d : ℕ} (p : ℝ≥0∞) [Fact (1 ≤ p)] (μ : Measure (Euclid d))
    (k : Euclid d → 𝕜) (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 p μ) :=
  ∀ f : Lp 𝕜 p μ, ∀ᵐ x ∂μ, Integrable (fun y ↦ k y * f (x - y)) ∧
    T f x = ∫ y, k y * f (x - y)

/-- Every admissible kernel acts on the weighted space, with one family bound
for all weights of bounded characteristic. -/
theorem radial_family {d : ℕ} {b : ℝ} [Fact (1 ≤ ofReal b)]
    (hb : 1 < b) (hu : IsUnitLaw u) :
    ∃ Ψ : ℝ≥0 → ℝ≥0, Monotone Ψ ∧ ∀ K w, Ap b w K →
      let μ := volume.withDensity w
      (∀ k : Euclid d → 𝕜, radialTest k → ∃ T, RadialConvolution (ofReal b) μ k T) ∧
      familyBound u (ofReal b) (ofReal b)
        {T | ∃ k : Euclid d → 𝕜, radialTest k ∧ RadialConvolution (ofReal b) μ k T} ≤ Ψ K := by sorry

/-! ## 4.2 Weight selection by compact minimax -/

/-- No continuity in the maximizing variable. Only positive convex coefficients are needed. -/
theorem extended_minimax {V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] [TopologicalSpace W] [T2Space W]
    {D : Set V} {K : Set W} (hd : D.Nonempty) (hk : K.Nonempty)
    (hdc : Convex ℝ D) (hkc : Convex ℝ K) (hc : IsCompact K)
    (f : V → W → EReal) (hb : ∀ x ∈ D, ∀ y ∈ K, f x y ≠ ⊥)
    (hl : ∀ x ∈ D, LowerSemicontinuousOn (f x) K)
    (hx : ∀ x ∈ D, ∀ z ∈ D, ∀ y ∈ K, ∀ a b : ℝ, 0 < a → 0 < b → a+b = 1 →
      a * f x y + b * f z y ≤ f (a • x + b • z) y)
    (hy : ∀ x ∈ D, ∀ y ∈ K, ∀ z ∈ K, ∀ a b : ℝ, 0 < a → 0 < b → a+b = 1 →
      f x (a • y + b • z) ≤ a * f x y + b * f x z) :
    ∃ y ∈ K, (⨆ x ∈ D, f x y) = ⨆ x ∈ D, ⨅ z ∈ K, f x z := by sorry

/-- Positive homogeneity on representatives compatible with almost everywhere equality. -/
def Acts (μ : Measure Ω) (μ' : Measure Ω') (p q : ℝ≥0∞) (T : (Ω → 𝕜) → Ω' → 𝕜) :=
  ∀ f, MemLp f p μ → MemLp (T f) q μ' ∧
    (∀ g, f =ᵐ[μ] g → T f =ᵐ[μ'] T g) ∧
    (∀ a : ℝ, 0 ≤ a → T (fun x ↦ (a : 𝕜) * f x) =ᵐ[μ'] fun y ↦ (a : 𝕜) * T f y)

/-- A nonnegative measurable density of finite moment a. -/
def Weight (μ : Measure Ω) (a : ℝ) (w : Ω → ℝ≥0∞) :=
  AEMeasurable w μ ∧ eLpNorm w (ofReal a) μ < ∞

/-- Choose a single input weight for the entire family given an output weight. -/
def Direct (μ : Measure Ω) (μ' : Measure Ω') (b c a : ℝ)
    (F : Set ((Ω → 𝕜) → Ω' → 𝕜)) (C : ℝ≥0) :=
  ∀ w, Weight μ' (c/(c-a)) w → ∃ v, Weight μ (b/(b-a)) v ∧
    eLpNorm v (ofReal (b/(b-a))) μ ≤ eLpNorm w (ofReal (c/(c-a))) μ' ∧
    ∀ T ∈ F, ∀ f, MemLp f (ofReal b) μ →
      eLpNorm (T f) (ofReal a) (μ'.withDensity w) ≤ C * eLpNorm f (ofReal a) (μ.withDensity v)

/-- Choose an output weight for a prescribed input weight and use reciprocal densities. -/
def Inverse (μ : Measure Ω) (μ' : Measure Ω') (b c a : ℝ)
    (F : Set ((Ω → 𝕜) → Ω' → 𝕜)) (C : ℝ≥0) :=
  ∀ v, Weight μ (b/(a-b)) v → ∃ w, Weight μ' (c/(a-c)) w ∧
    eLpNorm w (ofReal (c/(a-c))) μ' ≤ eLpNorm v (ofReal (b/(a-b))) μ ∧
    ∀ T ∈ F, ∀ f, MemLp f (ofReal b) μ → eLpNorm f (ofReal a) (μ.withDensity v⁻¹) < ∞ →
      eLpNorm (T f) (ofReal a) (μ'.withDensity w⁻¹) ≤ C * eLpNorm f (ofReal a) (μ.withDensity v⁻¹)

/-- Same constant on both sides, including the quasi-Banach range. -/
theorem weight_selection {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    {F : Set ((Ω → 𝕜) → Ω' → 𝕜)} (hF : ∀ T ∈ F, Acts μ μ' (ofReal b) (ofReal c) T) :
    (a < min b c → (PowerTest μ μ' (ofReal b) (ofReal c) a F A ↔ Direct μ μ' b c a F A)) ∧
    (max b c < a → (PowerTest μ μ' (ofReal b) (ofReal c) a F A ↔ Inverse μ μ' b c a F A)) := by sorry

/-- Relative to any consistent choice of representatives, compare the optimal constants. -/
theorem weighted_square [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hu : IsUnitLaw u)
    (hp : 1 < p) (hq : 1 < q) (hpf : p < ∞) (hqf : q < ∞)
    (hside : 2 < min p q ∨ max p q < 2) (S : Set (Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ'))
    (F : (Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q μ') → (Ω → 𝕜) → Ω' → 𝕜)
    (hF : ∀ T ∈ S, ∀ f (hf : MemLp f p μ), F T f =ᵐ[μ'] T (hf.toLp f))
    {C D : ℝ≥0} (ha : MomentBound u 𝕜 2 q A) (hb : MomentBound u 𝕜 p 2 B)
    (hc : MomentBound u 𝕜 q 2 C) (hd : MomentBound u 𝕜 2 p D) :
    let K := ⨅ (L : ℝ≥0) (_ : if 2 < p then Direct μ μ' p.toReal q.toReal 2 (F '' S) L
                              else Inverse μ μ' p.toReal q.toReal 2 (F '' S) L), (L : ℝ≥0∞)
    K ≤ (A : ℝ≥0∞) * B * familyBound u q p S ∧
      familyBound u q p S ≤ (C : ℝ≥0∞) * D * K := by sorry

/-! ## 5.1 Orbit integrals and the two endpoints -/

section Means
variable [NormedSpace ℝ Y] [IsScalarTower ℝ 𝕜 Y] [CompleteSpace Y]

/-- Scalar tests of every orbit are measurable up to a null set. -/
def WeakMeasurable (μ : Measure Ω) (f : Ω → X →L[𝕜] Y) :=
  ∀ x (y : StrongDual 𝕜 Y), AEMeasurable (fun t ↦ y (f t x)) μ

omit [NormedSpace ℝ Y] [IsScalarTower ℝ 𝕜 Y] [CompleteSpace Y] in
/-- Strong measurability of each orbit suffices for scalar testing. -/
theorem weak_of_orbits (f : Ω → X →L[𝕜] Y) (h : ∀ x, AEStronglyMeasurable (fun t ↦ f t x) μ) :
    WeakMeasurable μ f := by
  intro x y
  exact (y.continuous.comp_aestronglyMeasurable (h x)).aemeasurable

/-- Every vector gives an orbit in the specified Bochner space. -/
def OrbitMem (μ : Measure Ω) (r : ℝ≥0∞) (f : Ω → X →L[𝕜] Y) :=
  ∀ x, MemLp (fun t ↦ f t x) r μ

/-- Norm of the map taking a vector to its orbit. -/
def orbitNorm (μ : Measure Ω) (r : ℝ≥0∞) (f : Ω → X →L[𝕜] Y) :=
  ⨆ x, ⨆ _ : ‖x‖ ≤ 1, eLpNorm (fun t ↦ f t x) r μ

/-- Scalar weights in the closed unit ball of Lᵖ. -/
def weights (𝕜 : Type*) [RCLike 𝕜] (μ : Measure Ω) (p : ℝ≥0∞) :=
  {φ : Ω → 𝕜 | MemLp φ p μ ∧ eLpNorm φ p μ ≤ 1}

/-- The weighted integral on each vector gives the indicated operator. -/
def Represents (μ : Measure Ω) (f : Ω → X →L[𝕜] Y) (φ : Ω → 𝕜) (T : X →L[𝕜] Y) :=
  ∀ x, Integrable (fun t ↦ φ t • f t x) μ ∧ T x = ∫ t, φ t • f t x ∂μ

/-- Operators represented by weights from a common set. -/
def means (μ : Measure Ω) (f : Ω → X →L[𝕜] Y) (D : Set (Ω → 𝕜)) :=
  {T | ∃ φ ∈ D, Represents μ f φ T}

omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] [IsScalarTower ℝ 𝕜 Y] [CompleteSpace Y] in
/-- Agreement on all orbit integrals determines the operator. -/
theorem represents_unique {f : Ω → X →L[𝕜] Y} {φ : Ω → 𝕜} {T U : X →L[𝕜] Y}
    (h : Represents μ f φ T) (k : Represents μ f φ U) : T = U := by
  ext x
  exact (h x).2.trans (k x).2.symm

/-- Closed graph for the orbit map, followed by Hölder. -/
theorem orbit_operator [CompleteSpace X] (hr : 1 ≤ r) {f : Ω → X →L[𝕜] Y} (hf : OrbitMem μ r f) :
    orbitNorm μ r f < ∞ ∧ ∀ φ, MemLp φ (partner r) μ →
      ∃ T, Represents μ f φ T ∧ ‖T‖ₑ ≤ orbitNorm μ r f * eLpNorm φ (partner r) μ := by sorry

/-- Every weight in the unit ball of L¹ gives an operator. Its whole family has
the original bound for signs, phases or Gaussians, with constant one. -/
theorem integral_means_l1 [CompleteSpace X] (h : Standard ν) (hp : 1 ≤ p)
    (hpf : p < ∞ ∨ IsUnitLaw ν) (f : Ω → X →L[𝕜] Y) (hf : OrbitMem μ ∞ f)
    (hs : ∀ᵐ t ∂μ, f t ∈ S) :
    (∀ φ ∈ weights 𝕜 μ 1, ∃ T, Represents μ f φ T) ∧
    familyBound ν p p (means μ f (weights 𝕜 μ 1)) ≤ familyBound ν p p S := by sorry

/-- For bounded weights, use integrable orbits or a common norm majorant. -/
theorem integral_endpoints [CompleteSpace X] (hu : IsUnitLaw u) (hp : 1 ≤ p) (hpf : p < ∞)
    (f : Ω → X →L[𝕜] Y) (hf : ∀ x, AEStronglyMeasurable (fun t ↦ f t x) μ) :
    (OrbitMem μ 1 f → MomentBound u Y p 1 A →
      familyBound u p p (means μ f (weights 𝕜 μ ∞)) ≤ A * orbitNorm μ 1 f) ∧
    (∀ g : Ω → ℝ, Integrable g μ → (∀ᵐ t ∂μ, ‖f t‖ ≤ g t) →
      familyBound u p p (means μ f (weights 𝕜 μ ∞)) ≤ eLpNorm g 1 μ) := by sorry

/-- The integrable derivative may depend on the vector. The primitive identity holds at every point. -/
theorem interval_range [CompleteSpace X] (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    (hA : MomentBound u Y p 1 A) {a b : ℝ} (hab : a < b) (f : ℝ → X →L[𝕜] Y)
    (h : ∀ x, ∃ (y : Y) (g : ℝ → Y), IntegrableOn g (Ioo a b) ∧
      ∀ t ∈ Ioo a b, f t x = y + ∫ s in Ioo a t, g s) :
    let m := volume.restrict (Ioo a b)
    ∃ (L : X →L[𝕜] Y) (D : X →L[𝕜] Lp Y 1 m), (∀ x, ∀ t ∈ Ioo a b,
      f t x = L x + ∫ s in Ioo a t, D x s) ∧
      familyBound u p p (f '' Ioo a b) ≤ ‖L‖ₑ + A * ‖D‖ₑ := by sorry

/-- A bound on the integral of the derivative norm controls the entire range. -/
theorem interval_range_majorant (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    {a b : ℝ} (hab : a < b) (f g : ℝ → X →L[𝕜] Y) (L : X →L[𝕜] Y)
    (h : ∀ x, IntegrableOn (fun s ↦ g s x) (Ioo a b) ∧
      ∀ t ∈ Ioo a b, f t x = L x + ∫ s in Ioo a t, g s x)
    (hG : IntegrableOn (fun s ↦ ‖g s‖) (Ioo a b)) :
    familyBound u p p (f '' Ioo a b) ≤ ‖L‖ₑ + ∫⁻ s in Ioo a b, ‖g s‖ₑ := by sorry

/-! ## 5.2 Integral means from type and cotype -/

/-- The strict gap and the norm-measurable cotype-two endpoint. -/
theorem norm_means [CompleteSpace X] (hu : IsUnitLaw u) (hp : p ∈ Icc 1 2)
    (hq : 2 ≤ q) (ht : tau Y u p p < ∞) (hc : cot X u q q < ∞)
    (hr : 1 ≤ r) (hrf : r < ∞) (hgap : p⁻¹ - q⁻¹ < r⁻¹ ∨ (p = 1 ∧ q = 2 ∧ r = 2)) :
    ∃ C : ℝ≥0, ∀ (Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω) (f : Ω → X →L[𝕜] Y),
      OrbitMem μ r f → MemLp (fun t ↦ ‖f t‖) r μ →
        familyBound u 2 2 (means μ f (weights 𝕜 μ (partner r))) ≤
          C * eLpNorm (fun t ↦ ‖f t‖) r μ := by sorry

/-- A common bound for all source spaces in Type v. -/
theorem strong_means (hu : IsUnitLaw u) (hp : p ∈ Ioc 1 2) (ht : tau Y u p p < ∞)
    (hr : (r = 2 ∧ p = 2) ∨ (1 < r ∧ r < p)) :
    ∃ C : ℝ≥0, ∀ (E : Type v) [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
      (Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω) (f : Ω → E →L[𝕜] Y),
      OrbitMem μ r f → familyBound u 2 2 (means μ f (weights 𝕜 μ (partner r))) ≤
        C * orbitNorm μ r f := by sorry

/-! ## 5.3 Critical Lorentz estimates -/

/-- Weights whose distribution functions are dominated at every positive level. -/
def tails (μ : Measure Ω) (ψ : Ω → 𝕜) :=
  {φ : Ω → 𝕜 | AEStronglyMeasurable φ μ ∧ ∀ t : ℝ, 0 < t →
    μ {x | t < ‖φ x‖} ≤ μ {x | t < ‖ψ x‖}}

/-- Minimize the candidate Lorentz exponents over the finite denominators. -/
def secondary (p q r : ℝ≥0∞) :=
  min (if q = ∞ then ∞ else partner r / q)
      (if partner p = ∞ then ∞ else partner r / partner p)

/-- At infinite primary exponent use the essential supremum. -/
def lorentz (μ : Measure Ω) (p s : ℝ≥0∞) (ψ : Ω → 𝕜) :=
  if p = ∞ then eLpNorm ψ ∞ μ else TauCeti.eLorentzNorm ψ p s μ

/-- At equality in the type and cotype gap, use a common distribution bound. -/
theorem critical_means [CompleteSpace X] (hu : IsUnitLaw u) (hp : p ∈ Icc 1 2)
    (hq : 2 ≤ q) (ht : tau Y u p p < ∞) (hc : cot X u q q < ∞)
    (hr : 1 ≤ r) (hgap : p⁻¹ - q⁻¹ = r⁻¹) :
    ∃ C : ℝ≥0, ∀ (Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω) (f : Ω → X →L[𝕜] Y),
      OrbitMem μ r f → MemLp (fun t ↦ ‖f t‖) r μ → ∀ ψ : Ω → 𝕜, AEStronglyMeasurable ψ μ →
        lorentz μ (partner r) (secondary p q r) ψ < ∞ →
        familyBound u 2 2 (means μ f (tails μ ψ)) ≤
          C * eLpNorm (fun t ↦ ‖f t‖) r μ * lorentz μ (partner r) (secondary p q r) ψ := by sorry

/-- One critical orbit estimate works for all source spaces in Type v. -/
theorem strong_critical (hu : IsUnitLaw u) (hp : p ∈ Ioc 1 2) (ht : tau Y u p p < ∞) :
    ∃ C : ℝ≥0, ∀ (E : Type v) [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
      (Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω) (f : Ω → E →L[𝕜] Y),
      OrbitMem μ p f → ∀ ψ : Ω → 𝕜, AEStronglyMeasurable ψ μ → lorentz μ (partner p) 1 ψ < ∞ →
        familyBound u 2 2 (means μ f (tails μ ψ)) ≤
          C * orbitNorm μ p f * lorentz μ (partner p) 1 ψ := by sorry
end Means

/-! ## 5.4 Holomorphic ranges -/

section Holomorphic
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

/-- Open sector of half-angle a about the positive real axis, excluding zero. -/
def sector (a : ℝ) := {z : ℂ | z ≠ 0 ∧ |z.arg| < a}
/-- The two boundary rays without their common vertex. -/
def rays (a : ℝ) := {z : ℂ | z ≠ 0 ∧ |z.arg| = a}
/-- Open horizontal strip of half-width a. -/
def strip (a : ℝ) := {z : ℂ | |z.im| < a}

/-- Phase bound at moment two for an image of the parameter set. -/
def analyticRange (f : ℂ → E →L[ℂ] F) (D : Set ℂ) :=
  familyBound phaseLaw 2 2 (f '' D)

/-- Loss for passing from boundary samples to the smaller domain. -/
def sampleCost (a b t : ℝ) :=
  ofReal (2 * Real.exp (t * Real.pi / (2*b)) *
    (1 + Real.tan (a * Real.pi / (2*b)) / Real.pi))

/-- On the outer rays require only strong continuity away from the vertex. -/
theorem sector_boundary {b : ℝ} (hb : b ∈ Ioo 0 Real.pi)
    (f : ℂ → E →L[ℂ] F) (h : DifferentiableOn ℂ f (sector b))
    (hcont : ∀ x, ContinuousOn (fun z ↦ f z x) (closure (sector b) \ {0}))
    (hbdd : uniformBound (f '' sector b) < ∞) :
    analyticRange f (sector b) = analyticRange f (rays b) := by sorry

/-- For interior rays, pull back to a strip by the exponential. No boundary
extension or limit at zero is required. The geometric ratio is t. -/
theorem sector_sampling {a b c t : ℝ} (hb : b ∈ Ioo 0 c) (hc : c < Real.pi)
    (f : ℂ → E →L[ℂ] F) (h : DifferentiableOn ℂ f (sector c))
    (hbdd : uniformBound (f '' sector c) < ∞) :
    analyticRange f (sector b) = analyticRange f (rays b) ∧
    (a ∈ Ioo 0 b → 1 < t →
      analyticRange f (sector a) ≤ sampleCost a b (Real.log t) *
        ⨆ z ∈ rays b, analyticRange f (range fun k : ℤ ↦ (t : ℂ)^k * z)) := by sorry

/-- Translated samples on the two lines control the smaller strip. -/
theorem strip_sampling {a b c t : ℝ} (hb : b ∈ Ioo 0 c)
    (f : ℂ → E →L[ℂ] F) (h : DifferentiableOn ℂ f (strip c))
    (hbdd : uniformBound (f '' strip c) < ∞) :
    analyticRange f (strip b) = analyticRange f {z | |z.im| = b} ∧
    (a ∈ Ioo 0 b → 0 < t →
      analyticRange f (strip a) ≤ sampleCost a b t *
        ⨆ z ∈ {z : ℂ | |z.im| = b}, analyticRange f (range fun k : ℤ ↦ k * (t : ℂ) + z)) := by sorry

/-- Strong continuity on the compact closure gives the uniform operator bound by the
uniform boundedness principle. Holomorphy gives equality of the two family bounds
by the maximum modulus principle applied to scalar pairings. -/
theorem maximum_boundary {D : Set ℂ} (ho : IsOpen D) (hc : IsCompact (closure D))
    (f : ℂ → E →L[ℂ] F) (h : DifferentiableOn ℂ f D)
    (hs : ∀ x, ContinuousOn (fun z ↦ f z x) (closure D))
    (hb : uniformBound (f '' closure D) < ∞) :
    analyticRange f (closure D) = analyticRange f (frontier D) := by sorry

/-- Local holomorphy gives a finite bound on compact subsets. -/
theorem compact_range {K D : Set ℂ} (ho : IsOpen D) (hc : IsCompact K) (hk : K ⊆ D)
    (f : ℂ → E →L[ℂ] F) (h : DifferentiableOn ℂ f D) : analyticRange f K < ∞ := by sorry
end Holomorphic

/-! ## 6.1 Interval multipliers and variation -/

section Multipliers

variable {V X Y : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
  [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
  [NormedAddCommGroup Y] [NormedSpace ℂ Y] [CompleteSpace Y]

/-- A jointly uniform essential bound and measurability on each vector. -/
def IsSymbol (m : V → X →L[ℂ] Y) : Prop :=
  (∃ B : ℝ, ∀ᵐ ξ ∂(volume : Measure V), ‖m ξ‖ ≤ B) ∧
  ∀ x, AEStronglyMeasurable (fun ξ => m ξ x) volume

/-- Bounded extension tested on the inverse Fourier image of integrable frequency data. -/
def MultiplierBound (p : ℝ≥0∞) (m : V → X →L[ℂ] Y) (C : ℝ≥0) : Prop :=
  IsSymbol m ∧ ∀ a : V → X, Integrable a → MemLp (𝓕⁻ a) p volume →
    Integrable (fun ξ => m ξ (a ξ)) ∧ MemLp (𝓕⁻ (fun ξ => m ξ (a ξ))) p volume ∧
    eLpNorm (𝓕⁻ (fun ξ => m ξ (a ξ))) p volume ≤ C * eLpNorm (𝓕⁻ a) p volume

/-- The extension norm in the extended nonnegative reals. -/
def multiplierNorm (p : ℝ≥0∞) (m : V → X →L[ℂ] Y) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : MultiplierBound p m C), (C : ℝ≥0∞)

/-- Multiplication by a scalar symbol on the specified target. -/
def scalarSymbol (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    (m : V → ℂ) (ξ : V) : X →L[ℂ] X := m ξ • ContinuousLinearMap.id ℂ X

/-- Agreement of a continuous multiplier with its inverse Fourier test data. -/
def RealizesMultiplier {p : ℝ≥0∞} [Fact (1 ≤ p)] (m : V → X →L[ℂ] Y)
    (T : Lp X p (volume : Measure V) →L[ℂ] Lp Y p (volume : Measure V)) : Prop :=
  ∀ a : V → X, Integrable a → ∀ h : MemLp (𝓕⁻ a) p volume,
    (T (h.toLp (𝓕⁻ a)) : V → Y) =ᵐ[volume] 𝓕⁻ (fun ξ => m ξ (a ξ))

/-- Existence of multipliers and a common phase bound for all their realizations. -/
def FamilyEstimate (p : ℝ≥0∞) [Fact (1 ≤ p)] (M : Set (V → X →L[ℂ] Y)) (K : ℝ≥0∞) :=
  (∀ m ∈ M, IsSymbol m ∧ ∃ T, RealizesMultiplier (p := p) m T) ∧
  familyBound phaseLaw p p {T | ∃ m ∈ M, RealizesMultiplier (p := p) m T} ≤ K

/-- Infimum of positive dilations of the disk containing the vector. -/
def gauge {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (D : Set E) (x : E) :=
  ⨅ (t : ℝ) (_ : 0 < t) (_ : ∃ y ∈ D, x = (t : ℂ) • y), ofReal t

/-- Sum of the uniform gauge and the supremum of finite increments in the gauge. -/
def lineVariation {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (D : Set E) (I : Set ℝ) (f : ℝ → E) :=
  (⨆ t ∈ I, gauge D (f t)) +
    ⨆ (k : ℕ) (z : ℕ → ℝ) (_ : Monotone z) (_ : ∀ i, z i ∈ I),
      ∑ i ∈ Finset.range k, gauge D (f (z (i+1)) - f (z i))

/-- Only countably many discontinuities relative to the set of finite variation. -/
theorem line_discontinuities {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {I : Set ℝ} {f : ℝ → E} (h : lineVariation (closedBall 0 1) I f < ∞) :
    {x ∈ I | ¬ ContinuousWithinAt f I x}.Countable := by sorry

/-- Variation of a scalar multiple is bounded by the product of the variations. -/
theorem line_product (I : Set ℝ) (D : Set (X →L[ℂ] Y)) (hd : diskHull ℂ D ⊆ D)
    (φ : ℝ → ℂ) (f : ℝ → X →L[ℂ] Y) :
    lineVariation D I (fun t ↦ φ t • f t) ≤
      lineVariation (closedBall 0 1) I φ * lineVariation D I f := by sorry

/-- The integral of the derivative norm controls the increment term. -/
theorem line_integral (a b : ℝ) (hab : a < b) (f : ℝ → X) (g : ℝ → X)
    (h : ∀ x ∈ Ioo a b, HasDerivAt f (g x) x) (hc : ContinuousOn g (Ioo a b)) :
    lineVariation (closedBall 0 1) (Ioo a b) f ≤
      (⨆ t ∈ Ioo a b, ‖f t‖ₑ) + ∫⁻ t in Ioo a b, ‖g t‖ₑ := by sorry

/-- An open dyadic interval on either side of the origin. -/
def band (I : Set ℝ) :=
  ∃ k : ℤ, I = Ioo (2^k) (2^(k+1)) ∨ I = Ioo (-(2^(k+1))) (-(2^k))

/-- Martingale transform constant for the complex scalar field. -/
def beta (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] (a : ℝ) :=
  finiteTransformNorm ℂ E a

variable {a : ℝ} [Fact (1 ≤ ofReal a)] {D : Set (X →L[ℂ] Y)} {d : ℕ}

/-- Simultaneous phase bound for Fourier projections onto intervals. -/
theorem interval_projections (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [CompleteSpace X] (ha : 1 < a) (hh : hilbertNorm X a < ∞) :
    FamilyEstimate (ofReal a)
      {m | ∃ I : Set ℝ, OrdConnected I ∧ m = scalarSymbol X (I.indicator fun _ ↦ 1)}
      (hilbertNorm X a) := by sorry

/-- Pass from projections to symbols of bounded variation on a single interval. -/
theorem interval_bv (ha : 1 < a) (hh : min (hilbertNorm X a) (hilbertNorm Y a) < ∞)
    (hd : diskHull ℂ D ⊆ D) (hr : familyBound phaseLaw (ofReal a) (ofReal a) D < ∞) (M : ℝ≥0) :
    FamilyEstimate (ofReal a)
      {m | ∃ (I : Set ℝ) (f : ℝ → X →L[ℂ] Y), OrdConnected I ∧
        m = I.indicator f ∧ lineVariation D I f ≤ M}
      (M * min (hilbertNorm X a) (hilbertNorm Y a) * familyBound phaseLaw (ofReal a) (ofReal a) D) := by sorry

/-! ## 6.2 Rectangles and the lower faces of a grid -/

/-- Cartesian product of the coordinate sets. -/
def box (I : Fin d → Set ℝ) : Set (Euclid d) := {ξ | ∀ i, ξ i ∈ I i}

/-- Coordinates with positive index are differenced. The others stay at their base point. -/
def corner {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (f : Euclid d → E)
    (z : Fin d → ℕ → ℝ) (j : Fin d → Fin (n+1)) :=
  ∑ A ∈ (Finset.univ.filter (fun i ↦ 0 < (j i).val)).powerset, (-1 : ℂ)^A.card •
    f (WithLp.toLp 2 fun i ↦ z i (if i ∈ A then (j i).val-1 else (j i).val))

/-- Supremum of gauge sums over grids, including the initial corner. -/
def gridVariation {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (D : Set E) (I : Fin d → Set ℝ) (f : Euclid d → E) :=
  ⨆ (n : ℕ) (z : Fin d → ℕ → ℝ) (_ : ∀ i, Monotone (z i)) (_ : ∀ i k, z i k ∈ I i),
    ∑ j : Fin d → Fin (n+1), gauge D (corner f z j)

/-- The discrete product rule controls variation in a disk gauge. -/
theorem grid_product (I : Fin d → Set ℝ) (hd : diskHull ℂ D ⊆ D)
    (φ : Euclid d → ℂ) (f : Euclid d → X →L[ℂ] Y) :
    gridVariation D I (fun t ↦ φ t • f t) ≤
      gridVariation (closedBall 0 1) I φ * gridVariation D I f := by sorry

/-- Grid variation of a scalar tensor factors into one-dimensional grid variations. -/
theorem grid_tensor (I : Fin d → Set ℝ) (φ : Fin d → ℝ → ℂ) :
    gridVariation (closedBall 0 1) I (fun t ↦ ∏ i, φ i (t i)) =
      ∏ i, gridVariation (closedBall 0 1) (fun _ : Fin 1 ↦ I i)
        (fun t ↦ φ i (t 0)) := by sorry

/-- Almost everywhere continuity on the box and grid variation at most M. -/
def GridTest (D : Set (X →L[ℂ] Y)) (I : Fin d → Set ℝ) (f : Euclid d → X →L[ℂ] Y) (M : ℝ≥0) :=
  (∀ᵐ ξ ∂volume.restrict (box I), ContinuousWithinAt f (box I) ξ) ∧ gridVariation D I f ≤ M

/-- The projection estimate for coordinate rectangles. -/
theorem rectangle_projections (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [CompleteSpace X] (ha : 1 < a) (hdim : 0 < d) (hh : hilbertNorm X a < ∞) :
    FamilyEstimate (ofReal a)
      {m | ∃ I : Fin d → Set ℝ, (∀ i, OrdConnected (I i)) ∧
        m = scalarSymbol X ((box I).indicator fun _ ↦ 1)} (hilbertNorm X a ^ d) := by sorry

/-- The multiplier estimate for a single box uses all lower faces of the grids. -/
theorem rectangle_bv (ha : 1 < a) (hdim : 0 < d)
    (hh : min (hilbertNorm X a) (hilbertNorm Y a) < ∞)
    (hd : diskHull ℂ D ⊆ D) (hc : IsClosed D) (hr : familyBound phaseLaw (ofReal a) (ofReal a) D < ∞)
    (M : ℝ≥0) :
    FamilyEstimate (ofReal a)
      {m | ∃ (I : Fin d → Set ℝ) (f : Euclid d → X →L[ℂ] Y), (∀ i, OrdConnected (I i)) ∧
        m = (box I).indicator f ∧ GridTest D I f M}
      (M * min (hilbertNorm X a) (hilbertNorm Y a) ^ d *
        familyBound phaseLaw (ofReal a) (ofReal a) D) := by sorry

/-- Only one differentiation per coordinate is used. -/
def Mixed {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (U : Set (Euclid d))
    (f : Euclid d → E) (g : Finset (Fin d) → Euclid d → E) :=
  g ∅ = f ∧ (∀ A, ContinuousOn (g A) U) ∧
    ∀ A i, i ∉ A → ∀ ξ ∈ U,
      HasDerivAt (fun t : ℝ ↦ g A (ξ + t • EuclideanSpace.single i (1 : ℝ))) (g (insert i A) ξ) 0

/-- Complement of the coordinate hyperplanes. -/
def offAxes (d : ℕ) : Set (Euclid d) := {ξ | ∀ i, ξ i ≠ 0}

/-- Each scaled mixed derivative belongs to the same set, including order zero. -/
def DerivativeTest (D : Set (X →L[ℂ] Y)) (f : Euclid d → X →L[ℂ] Y) :=
  ∃ g, Mixed (offAxes d) f g ∧ ∀ A, ∀ ξ ∈ offAxes d, (∏ i ∈ A, ξ i) • g A ξ ∈ D

/-- Put the active coordinates u into ξ. Inactive ones stay fixed. -/
def facePoint (A : Finset (Fin d)) (ξ : Euclid d) (u : A → ℝ) : Euclid d :=
  WithLp.toLp 2 fun i ↦ if hi : i ∈ A then u ⟨i, hi⟩ else ξ i

/-- Sum of mixed derivative integrals with a supremum over fixed coordinates. -/
def faceBound (D : Set (X →L[ℂ] Y)) (I : Fin d → Set ℝ)
    (g : Finset (Fin d) → Euclid d → X →L[ℂ] Y) :=
  ∑ A : Finset (Fin d), ⨆ ξ ∈ box I,
    ∫⁻ u in {u : A → ℝ | ∀ i, u i ∈ I i.val}, gauge D (g A (facePoint A ξ u))

/-- Bound each face integral by its volume times the uniform gauge. -/
def faceSup {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (D : Set E)
    (I : Fin d → Set ℝ) (g : Finset (Fin d) → Euclid d → E) :=
  ∑ A : Finset (Fin d), (∏ i ∈ A, volume (I i)) * ⨆ ξ ∈ box I, gauge D (g A ξ)

/-- Mixed Leibniz rule in the integral norm. -/
theorem face_product (hd : diskHull ℂ D ⊆ D) (hc : IsClosed D) (hb : uniformBound D < ∞)
    (I : Fin d → Set ℝ) (hi : ∀ i, OrdConnected (I i) ∧ IsOpen (I i))
    {f : Euclid d → X →L[ℂ] Y} {g : Finset (Fin d) → Euclid d → X →L[ℂ] Y}
    {φ : Euclid d → ℂ} {a : Finset (Fin d) → Euclid d → ℂ}
    (h : Mixed (box I) f g) (hφ : Mixed (box I) φ a) :
    ∃ b, Mixed (box I) (fun ξ ↦ φ ξ • f ξ) b ∧
      faceBound D I b ≤ faceSup (closedBall 0 1) I a * faceBound D I g := by sorry

/-- Factorization for separate scalar factors in the smooth face expression. -/
theorem face_tensor (I : Fin d → Set ℝ) (hi : ∀ i, (I i).Nonempty)
    (φ ψ : Fin d → ℝ → ℂ) :
    faceSup (closedBall 0 1) I (fun A ξ ↦ ∏ i, if i ∈ A then ψ i (ξ i) else φ i (ξ i)) =
      ∏ i, ((⨆ t ∈ I i, ‖φ i t‖ₑ) + volume (I i) * ⨆ t ∈ I i, ‖ψ i t‖ₑ) := by sorry

/-- Compare grid variation, integrals over faces and uniform derivative tests. -/
theorem face_estimates (hd : diskHull ℂ D ⊆ D) (hc : IsClosed D) (hb : uniformBound D < ∞)
    (I : Fin d → Set ℝ) (hi : ∀ i, OrdConnected (I i) ∧ IsOpen (I i))
    {f : Euclid d → X →L[ℂ] Y} {g : Finset (Fin d) → Euclid d → X →L[ℂ] Y}
    (h : Mixed (box I) f g) :
    gridVariation D I f ≤ faceBound D I g ∧
    faceBound D I g ≤ ∑ A : Finset (Fin d), (∏ i ∈ A, volume (I i)) *
      ⨆ ξ ∈ box I, gauge D (g A ξ) := by sorry

/-- Scaled derivative bounds imply a grid estimate on a frequency rectangle. -/
theorem variation_of_mixed (hd : diskHull ℂ D ⊆ D) (hc : IsClosed D) (hb : uniformBound D < ∞)
    (f : Euclid d → X →L[ℂ] Y) (h : DerivativeTest D f)
    (I : Fin d → Set ℝ) (hi : ∀ i, band (I i)) : GridTest D I f (2 ^ d) := by sorry

/-! ## 6.3 Dyadic multipliers and simultaneous estimates -/

/-- The two half-intervals of the normalized Haar step. -/
def haarStep (x : ℝ) : ℝ := if 0 ≤ x ∧ x < 1 / 2 then 1 else if 1 / 2 ≤ x ∧ x < 1 then -1 else 0

/-- Even autocorrelation of the Haar step. -/
def haarCorrelation (t : ℝ) : ℝ := ∫ u : ℝ, haarStep (t + u) * haarStep u

/-- Tensor of rescaled Haar autocorrelations on one orthant. -/
def blockKernel (k : Fin d → ℤ) (x : Euclid d) :=
  ∏ i, (2 : ℝ)^(k i + 1) * haarCorrelation ((2 : ℝ)^(k i + 1) * x i)

/-- Independent coordinate randomizations for a finite block of Haar convolutions. -/
theorem product_haar (ha : 1 < a) (hdim : 0 < d) (hx : finiteTransformNorm ℂ X a < ∞)
    (k : Fin d → Fin n → ℤ) (hk : ∀ i, Function.Injective (k i))
    (f : Euclid d → X) (hf : MemLp f (ofReal a) volume) :
    let μ := Measure.pi (fun _ : Fin d × Fin n ↦ phaseLaw)
    eLpNorm (fun z : (Fin d × Fin n → ℂ) × Euclid d ↦
      ∑ j : Fin d → Fin n, (∏ i, z.1 (i, j i)) •
        ∫ t : Euclid d, blockKernel (fun i ↦ k i (j i)) t • f (z.2 - t))
      (ofReal a) (μ.prod volume) ≤
        randomizedUMD phaseLaw X a ^ d * eLpNorm f (ofReal a) volume := by sorry

/-- Reciprocal frequency response on the normalized band. -/
def reciprocalHaar (t : ℝ) : ℝ :=
  (Real.pi * t / 2) ^ 2 / Real.sin (Real.pi * t / 2) ^ 4

/-- A one-band numerical estimate for the reciprocal and its derivative. -/
theorem haar_estimate :
    (⨆ t ∈ Icc (1/2 : ℝ) 1, ‖reciprocalHaar t‖ₑ) +
      (⨆ t ∈ Icc (1/2 : ℝ) 1, ‖deriv reciprocalHaar t‖ₑ) / 2 ≤ 6 := by sorry

/-- The one-dimensional multiplier constant before the variation factor. -/
def MarcCost (X Y : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [NormedAddCommGroup Y] [NormedSpace ℂ Y] (a : ℝ) :=
  100 * beta X a * beta Y a * min (hilbertNorm X a) (hilbertNorm Y a)

/-- Cost of converting between products and independent coefficient arrays. -/
def AlphaCost (X Y : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [NormedAddCommGroup Y] [NormedSpace ℂ Y] (a : ℝ) :=
  plus X phaseLaw (ofReal a) * minus Y phaseLaw (ofReal a)

/-- A common variation bound on the dyadic bands gives a line multiplier estimate. -/
theorem marcinkiewicz (ha : 1 < a) (hx : beta X a < ∞) (hy : beta Y a < ∞)
    (hd : diskHull ℂ D ⊆ D) (hr : familyBound phaseLaw (ofReal a) (ofReal a) D < ∞)
    {f : ℝ → X →L[ℂ] Y} (M : ℝ≥0) (h : ∀ I, band I → lineVariation D I f ≤ M) :
    multiplierNorm (ofReal a) f ≤ MarcCost X Y a * M *
      familyBound phaseLaw (ofReal a) (ofReal a) D := by sorry

/-- The rectangular estimate uses one array conversion per extra coordinate. -/
theorem product_marcinkiewicz (ha : 1 < a) (hdim : 0 < d) (hx : beta X a < ∞)
    (hy : beta Y a < ∞) (hα : d = 1 ∨ AlphaCost X Y a < ∞)
    (hd : diskHull ℂ D ⊆ D) (hc : IsClosed D) (hr : familyBound phaseLaw (ofReal a) (ofReal a) D < ∞)
    {f : Euclid d → X →L[ℂ] Y} (M : ℝ≥0) (h : ∀ I, (∀ i, band (I i)) → GridTest D I f M) :
    multiplierNorm (ofReal a) f ≤ MarcCost X Y a ^ d * AlphaCost X Y a ^ (d-1) *
      familyBound phaseLaw (ofReal a) (ofReal a) D * M := by sorry

/-- Mixed derivative criterion for symbols away from the coordinate hyperplanes. -/
theorem lizorkin (ha : 1 < a) (hdim : 0 < d) (hx : beta X a < ∞)
    (hy : beta Y a < ∞) (hα : d = 1 ∨ AlphaCost X Y a < ∞)
    (hr : familyBound phaseLaw (ofReal a) (ofReal a) D < ∞)
    {f : Euclid d → X →L[ℂ] Y} (h : DerivativeTest D f) :
    multiplierNorm (ofReal a) f ≤ (2 * MarcCost X Y a) ^ d * AlphaCost X Y a ^ (d-1) *
      familyBound phaseLaw (ofReal a) (ofReal a) D := by sorry

/-- A simultaneous estimate for a family of symbols. -/
theorem venni (ha : 1 < a) (hdim : 0 < d) (hx : beta X a < ∞)
    (hy : beta Y a < ∞) (hα : AlphaCost X Y a < ∞)
    (hr : familyBound phaseLaw (ofReal a) (ofReal a) D < ∞) :
    FamilyEstimate (ofReal a) {f : Euclid d → X →L[ℂ] Y | DerivativeTest D f}
      ((2 * MarcCost X Y a * AlphaCost X Y a) ^ d * familyBound phaseLaw (ofReal a) (ofReal a) D) := by sorry

/-! ## 6.4 Necessity of full contraction -/

/-- Normalized smooth scalar symbols for testing necessity of the array bound. -/
def SmoothTest (d : ℕ) (f : Euclid d → ℂ) :=
  ContDiff ℝ d f ∧ ∃ g, Mixed univ f g ∧ ∀ A ξ, ‖(∏ i ∈ A, ξ i) • g A ξ‖ ≤ 1

/-- The line family test and the single planar test force full array contraction. -/
theorem contraction_necessary (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [CompleteSpace X] (ha : 1 < a) (M : ℝ≥0) :
    (FamilyEstimate (ofReal a) (scalarSymbol X '' {f | SmoothTest 1 f}) M →
      maskConst X .full phaseLaw (ofReal a) ≤ 4 * (M : ℝ≥0∞)) ∧
    ((∀ f, SmoothTest 2 f → multiplierNorm (ofReal a) (scalarSymbol X f) ≤ M) →
      maskConst X .full phaseLaw (ofReal a) ≤ 16 * (M : ℝ≥0∞)) := by sorry

end Multipliers

/-! ## 7.1 Fractional differences on plump domains -/

variable {d : ℕ} {D : Set (Euclid d)} {R δ b t : ℝ}

/-- Interior balls with one fixed relative radius at every scale up to R. -/
def Plump (D : Set (Euclid d)) (R δ : ℝ) :=
  IsOpen D ∧ 0 < R ∧ δ ∈ Ioc 0 1 ∧ ∀ x ∈ D, ∀ ρ ∈ Ioc 0 R,
    ∃ z ∈ D, ball z (δ * ρ) ⊆ ball x ρ ∩ D

/-- Interior points where the mean oscillation from the given value tends to zero. -/
def LebesguePoints (D : Set (Euclid d)) (f : Euclid d → X) :=
  {x ∈ D | Tendsto (fun ρ : ℝ ↦ ⨍ y in ball x ρ, ‖f y - f x‖) (𝓝[>] 0) (𝓝 0)}

/-- Fractional difference seminorm on the product of the domain with itself. -/
def fractionalEnergy (D : Set (Euclid d)) (s : ℝ) (p : ℝ≥0∞) (f : Euclid d → X) : ℝ≥0∞ :=
  ∫⁻ x in D, ∫⁻ y in D,
    if x = y then 0 else ‖f x - f y‖ₑ ^ p.toReal / ‖x - y‖ₑ ^ ((d : ℝ) + s * p.toReal)

/-- Integrability and finite fractional energy on the domain. -/
def Sobolev (D : Set (Euclid d)) (b t : ℝ) (f : Euclid d → X) :=
  MemLp f (ofReal b) (volume.restrict D) ∧ fractionalEnergy D t (ofReal b) f < ∞

/-- Radius factor for the undifferentiated term. -/
def baseFactor (d : ℕ) (b R δ : ℝ) := ofReal ((R * δ) ^ (-(d : ℝ)/b))

/-- Radius and plumpness factor for the difference term. -/
def diffFactor (d : ℕ) (b t R δ : ℝ) :=
  ofReal (δ ^ (-2 * (d : ℝ)/b) * R ^ (t - (d : ℝ)/b))

/-- The kernels are fixed before choosing the Banach space, integrability or smoothness. -/
theorem kernels (d : ℕ) (hd : 0 < d) :
    ∃ (C : ℝ → ℝ≥0) (K : ℝ → ℝ → ℝ≥0), ∀ (D : Set (Euclid d)) (R δ : ℝ),
      Plump D R δ → ∀ x ∈ D,
      let m := volume.restrict D
      ∃ (G : Euclid d → ℝ) (H : Euclid d × Euclid d → ℝ), Measurable G ∧ Measurable H ∧
        ∀ b t : ℝ, (d : ℝ) < b → (d : ℝ)/b < t →
        eLpNorm G (partner (ofReal b)) m ≤ C b * baseFactor d b R δ ∧
        eLpNorm (fun z ↦ ‖z.1 - z.2‖ ^ (t + (d : ℝ)/b) * H z)
          (partner (ofReal b)) (m.prod m) ≤ K b t * diffFactor d b t R δ ∧
        ∀ (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
          (f : Euclid d → E), Sobolev D b t f → x ∈ LebesguePoints D f →
          f x = (∫ y, G y • f y ∂m) + ∫ z, H z • (f z.1 - f z.2) ∂m.prod m := by sorry

/-- Bound values at Lebesgue points by local size and fractional energy. -/
theorem sobolev_embedding (d : ℕ) (hd : 0 < d) (hb : (d : ℝ) < b)
    (ht : (d : ℝ)/b < t) :
    ∃ C : ℝ≥0, ∀ (D : Set (Euclid d)) (R δ : ℝ), Plump D R δ →
      ∀ (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
        (f : Euclid d → E), Sobolev D b t f →
          eLpNorm f ∞ (volume.restrict D) ≤
            C * (baseFactor d b R δ * eLpNorm f (ofReal b) (volume.restrict D) +
              diffFactor d b t R δ * fractionalEnergy D t (ofReal b) f ^ b⁻¹) := by sorry

/-! ## 7.2 R-bounded Sobolev ranges -/

/-- Use the two kernel estimates to control the operator range. -/
theorem sobolev_range [CompleteSpace X] [CompleteSpace Y] (hu : IsUnitLaw u)
    (hp : p ∈ Icc 1 2) (hq : 2 ≤ q) (hty : tau Y u p p < ∞) (hco : cot X u q q < ∞)
    (hd : 0 < d) (hb : (d : ℝ) < b) (ht : t ∈ Ioo ((d : ℝ)/b) 1)
    (hg : p⁻¹ - q⁻¹ < (ofReal b)⁻¹) :
    ∃ C : ℝ≥0, ∀ (D : Set (Euclid d)) (R δ : ℝ), Plump D R δ →
      ∀ f : Euclid d → X →L[𝕜] Y, Sobolev D b t f →
        familyBound u 2 2 (f '' LebesguePoints D f) ≤
          C * (baseFactor d b R δ * eLpNorm f (ofReal b) (volume.restrict D) +
            diffFactor d b t R δ * fractionalEnergy D t (ofReal b) f ^ b⁻¹) := by sorry

/-- Optimize the radius with one fixed plumpness fraction. The explicit range of δ
is also part of the hypothesis Plump at each radius. -/
theorem all_scales [CompleteSpace X] [CompleteSpace Y] (hu : IsUnitLaw u)
    (hp : p ∈ Icc 1 2) (hq : 2 ≤ q) (hty : tau Y u p p < ∞) (hco : cot X u q q < ∞)
    (hd : 0 < d) (hb : (d : ℝ) < b) (ht : t ∈ Ioo ((d : ℝ)/b) 1)
    (hg : p⁻¹ - q⁻¹ < (ofReal b)⁻¹) (hδ : δ ∈ Ioc 0 1) :
    ∃ C : ℝ≥0, ∀ D : Set (Euclid d), (∀ R : ℝ, 0 < R → Plump D R δ) →
      ∀ f : Euclid d → X →L[𝕜] Y, Sobolev D b t f →
        familyBound u 2 2 (f '' LebesguePoints D f) ≤
          C * blend ((d : ℝ)/(b*t)) (eLpNorm f (ofReal b) (volume.restrict D))
            (fractionalEnergy D t (ofReal b) f ^ b⁻¹) := by sorry

end TauCetiRoadmap.RBoundedness
