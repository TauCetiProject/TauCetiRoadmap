/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Probability.Independence.Basic
public import Mathlib.Probability.ProductMeasure
public import Mathlib.MeasureTheory.Constructions.HaarToSphere
public import TauCeti.Analysis.Sobolev.BesselPotential.Duality
public import TauCeti.Analysis.Sobolev.BesselPotential.ImaginaryOrder
public import TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.BochnerDual
public import Mathlib.Probability.Process.Filtration
public import TauCeti.Analysis.Normed.Module.RademacherSum.Moment
public import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic
public import TauCeti.Analysis.Sobolev.GraphStep.Iterated
public import Mathlib.Analysis.Fourier.AddCircleMulti
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.LocallyConvex.AbsConvex
public import TauCeti.Analysis.Fourier.RieszTransform.Hilbert
public import TauCeti.Analysis.Sobolev.BesselPotential.Schwartz
public import TauCeti.Analysis.Sobolev.BesselPotential.Distribution
public import TauCeti.Analysis.OperatorIdeal.Family.Schatten.Scale
public import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
public import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap

/-!
# Hilbert transform and Littlewood–Paley theory

The README specifies the results. UMDSpaces §§1.1–1.2 identify the finite martingale tests with the UMD constants.
Inverse Fourier tests allow jumps in a multiplier symbol. A periodic symbol acts on the
constant mode unless the test is restricted to mean-zero functions.
Littlewood–Paley estimates are stated on finite frequency data and on Bochner spaces.
Mixed derivatives on Whitney cubes and inward differences on the lattice use a common
dyadic scale in all coordinates. The README also gives the scalar norm comparison with the
Schatten roadmap and derives triangular truncations from spectral transfer and diagonal pinching.
-/

public section
noncomputable section

open MeasureTheory Filter Set
open scoped ENNReal NNReal Topology FourierTransform SchwartzMap BigOperators

namespace TauCetiRoadmap.HilbertTransformAndLittlewoodPaleyTheory

abbrev Euclid (d : ℕ) := EuclideanSpace ℝ (Fin d)

variable {V X Y : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
  [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
  [NormedAddCommGroup Y] [NormedSpace ℂ Y] [CompleteSpace Y]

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

/-- The moment of a sum with independent uniform unit-circle phases. -/
def steinhausMoment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (p : ℝ)
    {n : ℕ} (x : Fin n → E) : ℝ :=
  (eLpNorm (fun ω : Fin n → AddCircle (1 : ℝ) =>
    ∑ j, AddCircle.fourier (1 : ℤ) (ω j) • x j) (ENNReal.ofReal p) volume).toReal

/-- Optimal one-sided randomization bound on finite probability tests with the chosen moment. -/
def finiteRandomNorm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (upper : Bool) (p : ℝ)
    (moment : {n : ℕ} → (Fin n → E) → ℝ := fun x => TauCeti.rademacherMoment p x) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : ∀ (N n : ℕ) (μ : Measure (Fin N)) [IsProbabilityMeasure μ]
    (F : Filtration ℕ (⊤ : MeasurableSpace (Fin N))) (d : Fin n → Fin N → E),
    FiniteDifferences μ F p d →
    let plain := eLpNorm (fun x => ∑ j, d j x) (ENNReal.ofReal p) μ
    let randomized := eLpNorm (fun x => moment (fun j => d j x))
      (ENNReal.ofReal p) μ
    if upper then randomized ≤ C * plain else plain ≤ C * randomized), (C : ℝ≥0∞)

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

/-- Finite Rademacher p-bound for complex operators, tested with independent uniform phases. -/
def RadBound (p : ℝ) (S : Set (X →L[ℂ] Y)) (C : ℝ≥0) : Prop :=
  ∀ (n : ℕ) (T : Fin n → X →L[ℂ] Y) (x : Fin n → X), (∀ j, T j ∈ S) →
    steinhausMoment p (fun j => T j (x j)) ≤ C * steinhausMoment p x

open scoped ComplexOrder in
/-- Pointwise closed absolutely convex hulls preserve a uniform finite-family phase bound. -/
theorem radBound_of_closedAbsConvexHull_image {p : ℝ} (hp : 1 ≤ p)
    {S T : Set (X →L[ℂ] Y)} {C : ℝ≥0} (hS : RadBound p S C)
    (hT : ∀ A ∈ T, ∀ x : X, A x ∈ closedAbsConvexHull ℂ ((fun B : X →L[ℂ] Y => B x) '' S)) :
    RadBound p T C := by sorry

/-- Clément–Prüss at strong (operator-norm) Lebesgue values, for Bochner-measurable symbols. -/
theorem radBound_le_multiplier {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {m : Euclid d → X →L[ℂ] Y} (hm : AEStronglyMeasurable m volume) {C : ℝ≥0}
    (h : MultiplierBound (ENNReal.ofReal p) m C) :
    RadBound p {T | ∃ ξ, Tendsto
      (fun r : ℝ => ⨍ y in Metric.ball ξ r, ‖m y - T‖) (𝓝[>] 0) (𝓝 0)} C := by sorry

/-- Two independently moving cutoffs of the Hilbert kernel. -/
def truncatedH {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : ℝ × ℝ) (f : ℝ → E) (x : ℝ) : E :=
  ∫ t in {t : ℝ | r.1 < |t| ∧ |t| < r.2}, (Real.pi * t)⁻¹ • f (x - t)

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

def hilbertNorm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] (p : ℝ) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : HilbertBound E p C), (C : ℝ≥0∞)

/-- The norm-limit hypothesis in Burkholder–Bourgain, before pointwise convergence is known. -/
def StrongHilbertBound (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (p : ℝ) (C : ℝ≥0) : Prop :=
  ∀ f : ℝ → E, MemLp f (ENNReal.ofReal p) volume → ∃ g : ℝ → E,
    MemLp g (ENNReal.ofReal p) volume ∧ eLpNorm g (ENNReal.ofReal p) volume ≤ C * eLpNorm f (ENNReal.ofReal p) volume ∧
    Tendsto (fun q => eLpNorm (fun x => truncatedH q f x - g x) (ENNReal.ofReal p) volume) truncationLimit (𝓝 0)

/-- Bounded norm convergence suffices for necessity. Almost everywhere convergence follows
for the same inputs and with the same bound. -/
theorem finiteTransformNorm_lt_top_iff_strongHilbertBound {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {p : ℝ} (hp : 1 < p) :
    (finiteTransformNorm ℝ E p < ∞ ↔ ∃ C, StrongHilbertBound E p C) ∧
      ∀ C, StrongHilbertBound E p C → HilbertBound E p C := by sorry

section RealTarget
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

theorem finiteTransformNorm_lt_top_iff_hilbertBound {p : ℝ} (hp : 1 < p) :
    finiteTransformNorm ℝ E p < ∞ ↔ ∃ C : ℝ≥0, HilbertBound E p C := by
  obtain ⟨hu, hpoint⟩ := finiteTransformNorm_lt_top_iff_strongHilbertBound (E := E) hp
  constructor
  · intro h
    obtain ⟨C, hC⟩ := hu.mp h
    exact ⟨C, hpoint C hC⟩
  · rintro ⟨C, hC⟩
    refine hu.mpr ⟨C, fun f hf => ?_⟩
    obtain ⟨g, hg, hb, hs, _⟩ := hC f hf
    exact ⟨g, hg, hb, hs⟩

/-- The Hilbert transform is bounded by the two one-sided real-sign constants. -/
theorem hilbertNorm_le_randomConstants {p : ℝ} (hp : 1 < p) :
    hilbertNorm E p ≤ 2 * finiteRandomNorm E false p * finiteRandomNorm E true p := by sorry

theorem beta_le_hilbertNorm_sq {p : ℝ} (hp : 1 < p) :
    finiteTransformNorm ℝ E p ≤ hilbertNorm E p ^ 2 := by sorry

end RealTarget

/-- Multiplication by a scalar symbol on the specified target. -/
def scalarSymbol (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    (m : V → ℂ) (ξ : V) : X →L[ℂ] X := m ξ • ContinuousLinearMap.id ℂ X

/-- The sign convention agrees with the existing Riesz symbol. -/
theorem line_multiplierNorm {p : ℝ} (hp : 1 < p) :
    multiplierNorm (ENNReal.ofReal p) (scalarSymbol X (TauCeti.rieszSymbol (1 : ℝ))) =
      hilbertNorm X p := by sorry

theorem riesz_multiplierNorm {p : ℝ} (hp : 1 < p) {v : V} (hv : ‖v‖ = 1) :
    multiplierNorm (ENNReal.ofReal p) (scalarSymbol X (TauCeti.rieszSymbol v)) =
      hilbertNorm X p := by sorry

/-- In every unit direction the regularized Riesz multiplier has the line Hilbert norm. -/
theorem regularized_riesz_multiplierNorm {p : ℝ} (hp : 1 < p) {v : V} (hv : ‖v‖ = 1)
    {t : ℝ} (ht : 0 ≤ t) :
    multiplierNorm (ENNReal.ofReal p) (scalarSymbol X
      (fun ξ => (‖ξ‖ / Real.sqrt (t + ‖ξ‖ ^ 2) : ℝ) • TauCeti.rieszSymbol v ξ)) =
      hilbertNorm X p := by sorry

/-- Action of a scalar multiplier on real Schwartz functions tensored with a vector.
For a conjugate-symmetric symbol these tests identify its real operator. -/
def RealizesRealScalarMultiplier {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {p : ℝ≥0∞} [Fact (1 ≤ p)] (m : V → ℂ)
    (T : Lp E p (volume : Measure V) →L[ℝ] Lp E p (volume : Measure V)) : Prop :=
  ∀ (φ : 𝓢(V, ℝ)) (u : E) (h : MemLp (fun x => φ x • u) p volume),
    (T (h.toLp _) : V → E) =ᵐ[volume] fun x =>
      (𝓕⁻ (fun ξ => m ξ * 𝓕 (fun y : V => (φ y : ℂ)) ξ) x).re • u

/-- Exact regularized Riesz norm on a real Banach space, including the unbounded case. -/
theorem real_regularized_riesz_multiplierNorm {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {p : ℝ} [Fact (1 ≤ ENNReal.ofReal p)] (hp : 1 < p)
    {v : V} (hv : ‖v‖ = 1) {t : ℝ} (ht : 0 ≤ t) :
    let P := ENNReal.ofReal p
    let m : V → ℂ := fun ξ => (‖ξ‖ / Real.sqrt (t + ‖ξ‖ ^ 2) : ℝ) • TauCeti.rieszSymbol v ξ
    (⨅ (T : Lp E P (volume : Measure V) →L[ℝ] Lp E P (volume : Measure V))
      (_ : RealizesRealScalarMultiplier m T), ‖T‖ₑ) = hilbertNorm E p := by sorry

/-! ### Operators defined by Euclidean symbols -/

def fourierCharacter (x ξ : V) : ℂ :=
  Complex.exp (-(2 * Real.pi * inner ℝ x ξ : ℝ) * Complex.I)

/-- Fourier transform of a finite complex measure written as w dμ. -/
def measureSymbol (μ : Measure V) (w : V → ℂ) (ξ : V) : ℂ :=
  ∫ x, fourierCharacter x ξ * w x ∂μ

theorem finiteMeasure_multiplier {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ∞)
    (μ : Measure V) [IsFiniteMeasure μ] {w : V → ℂ} (hw : Integrable w μ) :
    multiplierNorm p (scalarSymbol X (measureSymbol μ w)) ≤ ∫⁻ x, ‖w x‖ₑ ∂μ := by sorry

/-- At p=1 the representing measure has total variation equal to the multiplier norm. -/
theorem exists_measure_of_L1_multiplier [Nontrivial X] {m : V → ℂ}
    (hm : multiplierNorm 1 (scalarSymbol X m) < ∞) :
    ∃ (μ : Measure V) (_ : IsFiniteMeasure μ) (w : V → ℂ), Integrable w μ ∧
      (∀ᵐ x ∂μ, ‖w x‖ = 1) ∧ m =ᵐ[volume] measureSymbol μ w ∧
      μ univ = multiplierNorm 1 (scalarSymbol X m) := by sorry

theorem multiplierNorm_add {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ∞)
    (m n : V → X →L[ℂ] Y) :
    multiplierNorm p (m+n) ≤ multiplierNorm p m + multiplierNorm p n := by sorry

theorem multiplierNorm_comp {Z : Type*} [NormedAddCommGroup Z] [NormedSpace ℂ Z] [CompleteSpace Z]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ∞) (m : V → X →L[ℂ] Y) (n : V → Y →L[ℂ] Z)
    (hm : multiplierNorm p m < ∞) (hn : multiplierNorm p n < ∞) :
    multiplierNorm p (fun ξ => (n ξ).comp (m ξ)) ≤ multiplierNorm p n * multiplierNorm p m := by sorry

theorem multiplierNorm_invariances {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ∞)
    (m : V → X →L[ℂ] Y) (v : V) (A : V ≃L[ℝ] V) :
    multiplierNorm p (fun ξ => m (ξ-v)) = multiplierNorm p m ∧
    multiplierNorm p (fun ξ => fourierCharacter v ξ • m ξ) = multiplierNorm p m ∧
    multiplierNorm p (fun ξ => m (A ξ)) = multiplierNorm p m := by sorry

theorem multiplierNorm_reflectedAdjoint {p q : ℝ≥0∞} [p.HolderConjugate q]
    (hp : 1 < p) (hfin : p ≠ ∞) (m : V → X →L[ℂ] Y) (hm : AEStronglyMeasurable m volume) :
    multiplierNorm q (fun ξ => (ContinuousLinearMap.compL ℂ X Y ℂ).flip (m (-ξ))) =
      multiplierNorm p m := by sorry

theorem scalarMultiplierNorm_dual {p q : ℝ≥0∞} [p.HolderConjugate q]
    (hp : 1 < p) (hfin : p ≠ ∞) (m : V → ℂ) (hm : AEStronglyMeasurable m volume) :
    multiplierNorm q (scalarSymbol (StrongDual ℂ X) m) = multiplierNorm p (scalarSymbol X m) := by sorry

/-- Strong a.e. convergence is tested separately on each vector. -/
theorem multiplierNorm_le_liminf {p : ℝ≥0∞} (hp : 1 < p) (hfin : p ≠ ∞)
    {u : ℕ → V → X →L[ℂ] Y} {m : V → X →L[ℂ] Y}
    (hu : ∀ n, AEStronglyMeasurable (u n) volume) (hm : AEStronglyMeasurable m volume)
    (hl : ∀ x, ∀ᵐ ξ ∂volume, Tendsto (fun n => u n ξ x) atTop (𝓝 (m ξ x))) :
    multiplierNorm p m ≤ liminf (fun n => multiplierNorm p (u n)) atTop := by sorry

/-- A conjugate-symmetric scalar multiplier preserves the real form on the inverse Fourier core. -/
theorem multiplier_preserves_real_form (J : X →L[ℝ] X)
    (hJ : ∀ (c : ℂ) (x : X), J (c • x) = star c • J x)
    {m : V → ℂ} (hm : AEStronglyMeasurable m volume) (hb : ∃ C : ℝ, ∀ᵐ ξ ∂volume, ‖m ξ‖ ≤ C)
    (hs : ∀ᵐ ξ ∂volume, m (-ξ) = star (m ξ)) {a : V → X} (ha : Integrable a)
    (hreal : ∀ᵐ ξ ∂volume, a (-ξ) = J (a ξ)) (x : V) :
    J (𝓕⁻ (fun ξ => m ξ • a ξ) x) = 𝓕⁻ (fun ξ => m ξ • a ξ) x := by sorry

def truncatedHilbertSymbol (q : ℝ × ℝ) (ξ : ℝ) : ℂ :=
  ∫ t in {t : ℝ | q.1 < |t| ∧ |t| < q.2}, (Real.pi*t)⁻¹ • fourierCharacter t ξ

theorem truncatedHilbertSymbol_bound_limit {q : ℝ × ℝ} (hε : 0 < q.1) (hR : q.1 ≤ q.2) (ξ : ℝ) :
    ‖truncatedHilbertSymbol q ξ‖ ≤ 2 ∧
    Tendsto (fun r => truncatedHilbertSymbol r ξ) truncationLimit (𝓝 (TauCeti.rieszSymbol 1 ξ)) := by sorry

theorem hilbert_inverseFourier {a : ℝ → X} (ha : Integrable a) (x : ℝ) :
    (∀ q : ℝ × ℝ, 0 < q.1 → q.1 ≤ q.2 →
      truncatedH q (𝓕⁻ a) x = 𝓕⁻ (fun ξ => truncatedHilbertSymbol q ξ • a ξ) x) ∧
    Tendsto (fun q => truncatedH q (𝓕⁻ a) x) truncationLimit
      (𝓝 (𝓕⁻ (fun ξ => TauCeti.rieszSymbol (1 : ℝ) ξ • a ξ) x)) := by sorry

def intervalSymbol (a b : ℝ) : ℝ → ℂ := (Ico a b).indicator (fun _ => 1)

theorem intervalProjection_norm {p : ℝ} (hp : 1 < p) {a b : ℝ} (hab : a < b) :
    let M := fun (c d : ℝ) => multiplierNorm (ENNReal.ofReal p) (scalarSymbol X (intervalSymbol c d))
    M a b = M 0 1 ∧ M a b ≤ hilbertNorm X p ∧ hilbertNorm X p ≤ 2 * M a b := by sorry

/-- Spherical rotation formula for any two unit and test directions. -/
theorem directional_sign_average {d : ℕ} (hd : 0 < d) {ξ : Euclid d} (hξ : ξ ≠ 0) (v : Euclid d)
    (e : Euclid d) (he : ‖e‖ = 1) :
    let σ := (volume : Measure (Euclid d)).toSphere
    (∫ θ, (inner ℝ ξ (θ : Euclid d) / |inner ℝ ξ (θ : Euclid d)|) *
      inner ℝ v (θ : Euclid d) ∂σ) =
      (∫ θ, |inner ℝ e (θ : Euclid d)| ∂σ) * (inner ℝ ξ v / ‖ξ‖) := by sorry

/-- Two directional derivatives in that order. -/
def secondPartial {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {d : ℕ} (f : Euclid d → E) (v w x : Euclid d) : E :=
  (fderiv ℝ (fun y => (fderiv ℝ f y) v) x) w

/-- The Laplacian controls mixed second derivatives in any two directions on the Schwartz core. -/
theorem mixed_partial_le_laplacian {d : ℕ} {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) (f : 𝓢(Euclid d, X)) (v w : Euclid d) :
    let e := fun k : Fin d => EuclideanSpace.single k (1 : ℝ)
    eLpNorm (secondPartial f v w) (ENNReal.ofReal p) volume ≤
      hilbertNorm X p ^ 2 * ‖v‖ₑ * ‖w‖ₑ *
        eLpNorm (fun x => ∑ k, secondPartial f (e k) (e k) x) (ENNReal.ofReal p) volume := by sorry

abbrev Torus (d : ℕ) := Fin d → AddCircle (1 : ℝ)
abbrev Freq (d : ℕ) := Fin d → ℤ

/-- Character of the period-one product torus. -/
def character {d : ℕ} (k : Freq d) (x : Torus d) : ℂ :=
  ∏ j, AddCircle.fourier (k j) (x j)

def polynomial {d : ℕ} (s : Finset (Freq d)) (a : Freq d → X) (x : Torus d) : X :=
  ∑ k ∈ s, character k x • a k

/-- A torus multiplier tested on its Fourier polynomials. -/
def PeriodicBound {d : ℕ} (p : ℝ≥0∞) (m : Freq d → X →L[ℂ] Y)
    (meanZero : Bool) (C : ℝ≥0) : Prop :=
  ∀ (s : Finset (Freq d)) (a : Freq d → X), (meanZero = true → a 0 = 0 ∨ 0 ∉ s) →
    eLpNorm (polynomial s (fun k => m k (a k))) p volume ≤ C * eLpNorm (polynomial s a) p volume

def latticePoint {d : ℕ} (k : Freq d) : Euclid d := WithLp.toLp 2 (fun j => (k j : ℝ))

theorem restrict_multiplier {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {m : Euclid d → X →L[ℂ] Y} {C : ℝ≥0} (h : MultiplierBound (ENNReal.ofReal p) m C)
    (hk : ∀ (k : Freq d) (x : X), Tendsto
      (fun r : ℝ => ⨍ y in Metric.ball (latticePoint k) r, ‖m y x - m (latticePoint k) x‖)
      (𝓝[>] 0) (𝓝 0)) :
    PeriodicBound (ENNReal.ofReal p) (fun k => m (latticePoint k)) false C := by sorry

theorem extend_from_lattice {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {m : Euclid d → X →L[ℂ] Y} (hm : IsSymbol m) (hc : ContinuousOn m {0}ᶜ)
    {ε : ℕ → ℝ} (hε : ∀ n, 0 < ε n) (h0 : Tendsto ε atTop (𝓝 0)) {C : ℝ≥0}
    (h : ∀ n, PeriodicBound (ENNReal.ofReal p) (fun k => m (ε n • latticePoint k)) true C) :
    MultiplierBound (ENNReal.ofReal p) m C := by sorry

/-- Periodic Hilbert bounds include the option of testing only mean-zero polynomials. -/
def periodicHilbertNorm (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    (p : ℝ) (meanZero : Bool) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : PeriodicBound (ENNReal.ofReal p)
    (fun k : Freq 1 => scalarSymbol X (TauCeti.rieszSymbol (1 : ℝ)) (k 0 : ℝ)) meanZero C),
    (C : ℝ≥0∞)

theorem periodic_hilbert_norm {p : ℝ} (hp : 1 < p) (meanZero : Bool) :
    periodicHilbertNorm X p meanZero = hilbertNorm X p := by sorry

/-- A normalized random Fourier sum with one independent phase per band. -/
def randomBlockNorm {D : Type*} [MeasurableSpace D] (μ : Measure D) (p : ℝ)
    {n : ℕ} (f : Fin n → D → X) : ℝ≥0∞ :=
  eLpNorm (fun t => steinhausMoment p (fun j => f j t))
    (ENNReal.ofReal p) μ

/-- Both sides of a Littlewood–Paley inequality, without division by a possible zero norm. -/
def BlockEstimate (C plain randomized : ℝ≥0∞) : Prop :=
  plain ≤ C * randomized ∧ randomized ≤ C * plain

/-- The two open dyadic bands at a fixed scale. Boundaries are Lebesgue null. -/
def lineBand (b : Bool × ℤ) : Set ℝ :=
  {ξ | let t := if b.1 then ξ else -ξ
       (2 : ℝ) ^ b.2 < t ∧ t < (2 : ℝ) ^ (b.2 + 1)}

theorem sharp_line {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm ℝ X p < ∞) (n : ℕ)
    (b : Fin n → Bool × ℤ) (hb : Function.Injective b) (a : Fin n → ℝ → X)
    (ha : ∀ i, Integrable (a i)) (hs : ∀ i, ∀ᵐ ξ ∂volume, ξ ∉ lineBand (b i) → a i ξ = 0)
    (hLp : ∀ i, MemLp (𝓕⁻ (a i)) (ENNReal.ofReal p) volume) :
    BlockEstimate (40 * hilbertNorm X p * finiteTransformNorm ℂ X p)
      (eLpNorm (fun t => ∑ j, 𝓕⁻ (a j) t) (ENNReal.ofReal p) volume)
      (randomBlockNorm volume p (fun j => 𝓕⁻ (a j))) := by sorry

/-- An upper randomized projection estimate for either line decomposition implies UMD.
Test the hypothesis on one nondegenerate interval and apply the interval projection bound. -/
theorem line_LittlewoodPaley_upper_converse {ι : Type*} (bands : ι → Set ℝ)
    {i₀ : ι} {l r : ℝ} (hlr : l < r) (hband : bands i₀ =ᵐ[volume] Ico l r)
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0}
    (h : ∀ (n : ℕ) (b : Fin n → ι), Function.Injective b →
      ∀ a : ℝ → X, Integrable a → MemLp (𝓕⁻ a) (ENNReal.ofReal p) volume →
        randomBlockNorm volume p (fun i => 𝓕⁻ ((bands (b i)).indicator a)) ≤
          C * eLpNorm (𝓕⁻ a) (ENNReal.ofReal p) volume) :
    hilbertNorm X p ≤ 2 * (C : ℝ≥0∞) ∧ finiteTransformNorm ℝ X p < ∞ := by sorry

/-- The half-open Whitney cube of side length 2^k with lower corner 2^k j. -/
def whitneyCell {d : ℕ} (k : ℤ) (j : Fin d → ℤ) : Set (Euclid d) :=
  {ξ | ∀ i, (2 : ℝ)^k * (j i : ℝ) ≤ ξ i ∧ ξ i < (2 : ℝ)^k * ((j i : ℝ) + 1)}

def whitneyShape {d : ℕ} (j : Fin d → ℤ) : Prop :=
  (∀ i, -2 ≤ j i ∧ j i ≤ 1) ∧ ∃ i, j i = -2 ∨ j i = 1

def shell {d : ℕ} (k : ℤ) : Set (Euclid d) :=
  ⋃ (j : Fin d → ℤ) (_ : whitneyShape j), whitneyCell k j

theorem sharp_shells {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm ℝ X p < ∞)
    (n : ℕ) (k : Fin n → ℤ) (hk : Function.Injective k) (a : Fin n → Euclid d → X)
    (ha : ∀ i, Integrable (a i)) (hs : ∀ i, ∀ᵐ ξ ∂volume, ξ ∉ shell (k i) → a i ξ = 0)
    (hLp : ∀ i, MemLp (𝓕⁻ (a i)) (ENNReal.ofReal p) volume) :
    BlockEstimate (10 * 8^d * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p)
      (eLpNorm (fun t => ∑ j, 𝓕⁻ (a j) t) (ENNReal.ofReal p) volume)
      (randomBlockNorm volume p (fun j => 𝓕⁻ (a j))) := by sorry

/-- The individual cubes in a Whitney shell may carry different signs. -/
theorem sharp_cubes {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm ℝ X p < ∞)
    (n : ℕ) (k : Fin n → ℤ) (j : Fin n → Fin d → ℤ) (hj : ∀ i, whitneyShape (j i))
    (hinj : Function.Injective (fun i => (k i, j i))) (a : Fin n → Euclid d → X)
    (ha : ∀ i, Integrable (a i))
    (hs : ∀ i, ∀ᵐ ξ ∂volume, ξ ∉ whitneyCell (k i) (j i) → a i ξ = 0)
    (hLp : ∀ i, MemLp (𝓕⁻ (a i)) (ENNReal.ofReal p) volume) :
    BlockEstimate (10 * 8^d * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p)
      (eLpNorm (fun t => ∑ i, 𝓕⁻ (a i) t) (ENNReal.ofReal p) volume)
      (randomBlockNorm volume p (fun i => 𝓕⁻ (a i))) := by sorry

open scoped ContDiff in
/-- Smooth nonnegative dyadic partition, given on the frequency side. -/
def SmoothPartition (ψ : V → ℝ) : Prop :=
  ContDiff ℝ ∞ ψ ∧ (∀ ξ, 0 ≤ ψ ξ) ∧ (∀ ξ, ψ ξ ≠ 0 → 1/2 ≤ ‖ξ‖ ∧ ‖ξ‖ ≤ 2) ∧
  ∀ ξ ≠ 0, HasSum (fun k : ℤ => ψ (((2 : ℝ) ^ (-k)) • ξ)) 1

/-- Finite frequency data meeting precisely the occupied scales of a smooth partition. -/
theorem smooth_blocks {d : ℕ} (hd : 0 < d) (ψ : Euclid d → ℝ) (hψ : SmoothPartition ψ) :
    ∃ c : ℝ≥0, ∀ (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X],
      ∀ {p : ℝ}, 1 < p → finiteTransformNorm ℝ X p < ∞ → ∀ (n : ℕ) (k : Fin n → ℤ),
      Function.Injective k → ∀ a : Euclid d → X, Integrable a →
      MemLp (𝓕⁻ a) (ENNReal.ofReal p) volume →
      (∀ j ∉ Set.range k, ∀ᵐ ξ ∂volume, ψ (((2 : ℝ) ^ (-j)) • ξ) • a ξ = 0) →
      BlockEstimate (c * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p)
        (eLpNorm (𝓕⁻ a) (ENNReal.ofReal p) volume)
        (randomBlockNorm volume p (fun i => 𝓕⁻ (fun ξ => ψ (((2 : ℝ) ^ (-k i)) • ξ) • a ξ))) := by sorry

/-- A periodic shell has its own zero block, and half-open faces become integer conditions. -/
def torusShell {d : ℕ} (n : ℕ) (k : Freq d) : Prop :=
  if n = 0 then k = 0 else
    (∀ i, |k i| < (2 : ℤ)^n) ∧ ∃ i, (2 : ℤ)^(n-1) ≤ |k i|

/-- Randomized shell estimate on Fourier polynomials, with the constant mode included. -/
theorem periodic_shells {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm ℝ X p < ∞)
    (s : Finset (Freq d)) (a : Freq d → X) (n : ℕ)
    (hn : ∀ k ∈ s, ∃ i : Fin n, torusShell i.val k) :
    BlockEstimate (10 * 8^d * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p)
      (eLpNorm (polynomial s a) (ENNReal.ofReal p) volume)
      (randomBlockNorm volume p (fun i : Fin n =>
        polynomial s (fun k => (Set.indicator {l | torusShell i.val l} a) k))) := by sorry

/-- Positive and negative dyadic lattice bands on the circle, with zero kept separately. -/
def circleBand (k : ℤ) : ℤ := k.sign * (Nat.log 2 k.natAbs + 1 : ℕ)

/-- The mean-zero Haar function on the half-open unit interval. -/
def haarStep (x : ℝ) : ℝ := if 0 ≤ x ∧ x < 1 / 2 then 1 else if 1 / 2 ≤ x ∧ x < 1 then -1 else 0

def haarCorrelation (t : ℝ) : ℝ := ∫ u : ℝ, haarStep (t + u) * haarStep u

/-! ### Random dyadic shifts and continuous scale averages -/

/-- Convergence in Bochner norm and at almost every spatial point, along the same filter. -/
def StrongAndAELimit {ι D E : Type*} [MeasurableSpace D] [NormedAddCommGroup E]
    (μ : Measure D) (p : ℝ≥0∞) (l : Filter ι) (u : ι → D → E) (g : D → E) : Prop :=
  Tendsto (fun i => eLpNorm (fun x => u i x - g x) p μ) l (𝓝 0) ∧
    ∀ᵐ x ∂μ, Tendsto (fun i => u i x) l (𝓝 (g x))


/-- The left endpoint of the generation-j grid, modulo its side length. -/
def gridOffset (ω : ℤ → Bool) (j : ℤ) : ℝ :=
  ∑' n : ℕ, if ω (j + n + 1) then (2 : ℝ) ^ (-(j + n + 1)) else 0

theorem gridOffset_represents (b : ℤ → ℝ)
    (hb : ∀ j, ∃ n : ℤ, b j = b (j+1) + n * (2 : ℝ) ^ (-(j+1))) :
    ∃ ω, ∀ j, ∃ n : ℤ, b j = gridOffset ω j + n * (2 : ℝ) ^ (-j) := by sorry

/-- Independent fair digits give uniform translation in a single cell, at every scale. -/
theorem gridOffset_uniform (μ : Measure (ℤ → Bool)) [IsProbabilityMeasure μ]
    (hi : ProbabilityTheory.iIndepFun (fun j (ω : ℤ → Bool) => ω j) μ)
    (hb : ∀ j, μ {ω | ω j = true} = (2 : ℝ≥0∞)⁻¹) (j : ℤ) :
    Measure.map (fun ω => (2 : ℝ)^j * gridOffset ω j) μ =
      volume.restrict (Ico (0 : ℝ) 1) := by sorry

section Shift
variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedSpace 𝕜 E] [IsScalarTower ℝ 𝕜 E] [CompleteSpace E]

/-- A bounded combination of Haar functions at one generation of the unit interval. -/
def AdmissibleShift (k : ℝ → 𝕜) : Prop :=
  (∀ x, ‖k x‖ ≤ 1) ∧ ∃ (l : ℕ) (c : Fin (2^l) → 𝕜),
    ∀ x, k x = ∑ i, haarStep ((2 : ℝ)^l*x - i.val) • c i

def shiftPiece (k : ℝ → 𝕜) (a t : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  k ((x-a)/t) • (t⁻¹ • ∫ y in Ico a (a+t), haarStep ((y-a)/t) • f y)

def shiftGeneration (k : ℝ → 𝕜) (a t : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  shiftPiece k (a + (⌊(x-a)/t⌋ : ℝ)*t) t f x

def shiftPartial (k : ℝ → 𝕜) (b : ℤ → ℝ) (r : ℝ) (f : ℝ → E) (q : ℕ × ℕ) (x : ℝ) : E :=
  ∑ j ∈ Finset.Icc (-(q.1 : ℤ)) (q.2 : ℤ), shiftGeneration k (r * b j) (r * 2^(-j)) f x

def dyadicShift (k : ℝ → 𝕜) (b : ℤ → ℝ) (r : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  limUnder (atTop ×ˢ atTop : Filter (ℕ × ℕ)) (fun q => shiftPartial k b r f q x)

/-- Summability over intervals in norm and the two-ended, scale-ordered pointwise limit. -/
theorem dyadicShift_converges {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm 𝕜 E p < ∞)
    {k : ℝ → 𝕜} (hk : AdmissibleShift k) (ω : ℤ → Bool) {r : ℝ} (hr : 0 < r)
    {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) volume) :
    let b := gridOffset ω
    let g := dyadicShift k b r f
    MemLp g (ENNReal.ofReal p) volume ∧
      StrongAndAELimit volume (ENNReal.ofReal p) (atTop ×ˢ atTop) (shiftPartial k b r f) g ∧
      Tendsto (fun F : Finset (ℤ × ℤ) => eLpNorm (fun x => (∑ i ∈ F,
        let t := r * (2 : ℝ)^(-i.1)
        shiftPiece k (r * b i.1 + (i.2 : ℝ)*t) t f x) - g x) (ENNReal.ofReal p) volume)
        atTop (𝓝 0) := by sorry

variable [MeasurableSpace 𝕜] [BorelSpace 𝕜]

/-- Haar probability on the scalar unit sphere, characterized by rotation invariance.
This gives equiprobable signs over ℝ and Steinhaus variables over ℂ. -/
def IsPhaseLaw (ρ : Measure 𝕜) : Prop :=
  (∀ᵐ z ∂ρ, ‖z‖ = 1) ∧ ∀ c : 𝕜, ‖c‖ = 1 → MeasurePreserving (c * ·) ρ ρ

def phaseMoment (ρ : Measure 𝕜) [IsProbabilityMeasure ρ] (p : ℝ) {n : ℕ} (a : Fin n → E) : ℝ :=
  (eLpNorm (fun z : Fin n → 𝕜 => ∑ i, z i • a i) (ENNReal.ofReal p)
    (Measure.pi (fun _ => ρ))).toReal

theorem shiftGeneration_random_bounds {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm 𝕜 E p < ∞)
    {k : ℝ → 𝕜} (hk : AdmissibleShift k) (ρ : Measure 𝕜) [IsProbabilityMeasure ρ]
    (hρ : IsPhaseLaw ρ) (ω : ℤ → Bool) {r : ℝ} (hr : 0 < r)
    {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) volume)
    {n : ℕ} (j : Fin n → ℤ) (hj : Function.Injective j) :
    let u := fun i => shiftGeneration k (r * gridOffset ω (j i)) (r * 2^(-j i)) f
    let v := eLpNorm (fun x => phaseMoment ρ p (fun i => u i x)) (ENNReal.ofReal p) volume
    eLpNorm (fun x => ∑ i, u i x) (ENNReal.ofReal p) volume ≤
      finiteRandomNorm E false p (fun a => phaseMoment ρ p a) * v ∧
      v ≤ finiteRandomNorm E true p (fun a => phaseMoment ρ p a) *
        eLpNorm f (ENNReal.ofReal p) volume := by sorry

/-- Averages over shifts exist pointwise and in Lᵖ for every dilation probability. -/
theorem dyadicShift_average {p : ℝ} [Fact (1 ≤ ENNReal.ofReal p)] (hp : 1 < p)
    (hX : finiteTransformNorm 𝕜 E p < ∞)
    {k : ℝ → 𝕜} (hk : AdmissibleShift k) {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) volume)
    (μ : Measure (ℤ → Bool)) [IsProbabilityMeasure μ]
    (ν : Measure (Ico (1 : ℝ) 2)) [IsProbabilityMeasure ν] :
    let P := μ.prod ν
    let G := fun z : (ℤ → Bool) × Ico (1 : ℝ) 2 => dyadicShift k (gridOffset z.1) z.2 f
    (∀ᵐ x ∂volume, Integrable (fun z => G z x) P) ∧
      (∃ F : ((ℤ → Bool) × Ico (1 : ℝ) 2) → Lp E (ENNReal.ofReal p) (volume : Measure ℝ),
        Integrable F P ∧ ∀ᵐ z ∂P, (F z : ℝ → E) =ᵐ[volume] G z) ∧
      StrongAndAELimit volume (ENNReal.ofReal p) (atTop ×ˢ atTop)
        (fun q x => ∫ z, shiftPartial k (gridOffset z.1) z.2 f q x ∂P)
        (fun x => ∫ z, G z x ∂P) := by sorry

def shiftCorrelation (k : ℝ → 𝕜) (y : ℝ) : 𝕜 := ∫ u : ℝ, haarStep u • k (y+u)

def scaleConvolution (φ : ℝ → 𝕜) (t : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  ∫ u : ℝ, (t⁻¹ • φ (u/t)) • f (x-u)

def scaleAverage (φ : ℝ → 𝕜) (f : ℝ → E) (q : ℝ × ℝ) (x : ℝ) : E :=
  ∫ t in Ioc q.1 q.2, t⁻¹ • scaleConvolution φ t f x

/-- Averaging one generation only uses local integrability. -/
theorem shiftGeneration_average {k : ℝ → 𝕜} (hk : AdmissibleShift k)
    {f : ℝ → E} (hf : LocallyIntegrable f volume) {t : ℝ} (ht : 0 < t) (x : ℝ) :
    (∫ u in Ico (0 : ℝ) 1, shiftGeneration k (t*u) t f x) =
      scaleConvolution (shiftCorrelation k) t f x := by sorry

theorem scaleAverage_and_random_convolution {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm 𝕜 E p < ∞)
    {k : ℝ → 𝕜} (hk : AdmissibleShift k) (ρ : Measure 𝕜) [IsProbabilityMeasure ρ]
    (hρ : IsPhaseLaw ρ) {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) volume) :
    let φ := shiftCorrelation k
    let P := ENNReal.ofReal p
    ∃ g, MemLp g P volume ∧ StrongAndAELimit volume P truncationLimit (scaleAverage φ f) g ∧
      eLpNorm g P volume ≤ ENNReal.ofReal (Real.log 2) *
        finiteRandomNorm E false p (fun a => phaseMoment ρ p a) *
        finiteRandomNorm E true p (fun a => phaseMoment ρ p a) * eLpNorm f P volume ∧
      ∀ (n : ℕ) (j : Fin n → ℤ), Function.Injective j →
        eLpNorm (fun x => phaseMoment ρ p (fun i => scaleConvolution φ ((2 : ℝ)^j i) f x))
          P volume ≤ finiteRandomNorm E true p (fun a => phaseMoment ρ p a) * eLpNorm f P volume := by sorry
end Shift

/-- Both boundary errors disappear at small and at large scales, with no UMD assumption. -/
theorem convolution_boundary_limits {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {p : ℝ} (hp : 1 < p) {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) volume)
    {φ : ℝ → ℝ} (hφ : AEStronglyMeasurable φ volume)
    (hb : ∃ C : ℝ, ∀ᵐ x ∂volume, ‖φ x‖ ≤ C) (hs : ∀ᵐ x ∂volume, 1 < |x| → φ x = 0)
    (l : Filter ℝ) (hl : (l = 𝓝[>] 0 ∧ (∫ t, φ t) = 0) ∨ l = atTop) :
    StrongAndAELimit volume (ENNReal.ofReal p) l (fun t => scaleConvolution φ t f) 0 ∧
      StrongAndAELimit volume (ENNReal.ofReal p)
        ((Filter.comap Prod.fst l) ⊓ 𝓟 {q : ℝ × ℝ | 0 < q.1 ∧ q.1 ≤ q.2 ∧ q.2 ≤ 2*q.1})
        (scaleAverage φ f) 0 := by sorry

/-- The odd correlation of Petermichl's shift gives the same principal value at both ends. -/
theorem petermichl_representation {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {p : ℝ} (hp : 1 < p) {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) volume) :
    let φ := shiftCorrelation (fun x => haarStep (2*x) - haarStep (2*x-1))
    StrongAndAELimit volume (ENNReal.ofReal p) truncationLimit
      (fun q x => truncatedH q f x - (-8 / Real.pi) • scaleAverage φ f q x) 0 := by sorry

/-- Interior points of the Whitney cubes away from their finitely many coordinate cuts. -/
def mihlinRegularSet {d : ℕ} (cuts : ℤ → Freq d → Fin d → Finset ℝ) : Set (Euclid d) :=
  {ξ | ∃ k j, whitneyShape j ∧ ξ ∈ interior (whitneyCell k j) ∧ ∀ i, ξ i ∉ cuts k j i}

/-- Piecewise mixed derivatives and a single dyadic scale in all coordinates.
The family D is determined on the regular set by the coordinate derivative identities. -/
def MihlinBound {d : ℕ} (p : ℝ) (m : Euclid d → X →L[ℂ] Y) (B : ℝ≥0) : Prop :=
  IsSymbol m ∧ (∀ k j, whitneyShape j → ContinuousOn m (interior (whitneyCell k j))) ∧
  ∃ (cuts : ℤ → Freq d → Fin d → Finset ℝ)
    (D : Finset (Fin d) → Euclid d → X →L[ℂ] Y) (C : Finset (Fin d) → ℝ≥0),
    D ∅ = m ∧ (∑ A, C A) ≤ B ∧
    (∀ A, ContinuousOn (D A) (mihlinRegularSet cuts)) ∧
    (∀ A i, i ∉ A → ∀ ξ ∈ mihlinRegularSet cuts, HasDerivAt
      (fun t : ℝ => D A (ξ + t • EuclideanSpace.single i (1 : ℝ))) (D (insert i A) ξ) 0) ∧
    ∀ A (ξ : Euclid d), RadBound p {T | ∃ k : ℤ,
      let η := (2 : ℝ)^k • ξ
      η ∈ mihlinRegularSet cuts ∧ T = ‖WithLp.ofLp η‖ ^ A.card • D A η} (C A)

/-- The dimension and one-sided UMD factors before rounding the Whitney-cube count. -/
def mihlinConstant (d : ℕ) (X Y : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [NormedAddCommGroup Y] [NormedSpace ℂ Y] (p : ℝ) : ℝ≥0∞ :=
  (81 * 2^d * (2^d - 1) * 2^d : ℕ) * (min (hilbertNorm X p) (hilbertNorm Y p))^d *
    finiteRandomNorm X true p (fun x => steinhausMoment p x) *
    finiteRandomNorm (Y →L[ℂ] ℂ) true (p / (p - 1)) (fun x => steinhausMoment (p / (p - 1)) x)

/-- Localized estimate on the dilates of one Whitney shape, with one UMD endpoint. -/
theorem localized_mihlin {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (hU : finiteTransformNorm ℝ X p < ∞ ∨ finiteTransformNorm ℝ Y p < ∞)
    {m : Euclid d → X →L[ℂ] Y} {B : ℝ≥0} (hm : MihlinBound p m B)
    (j : Freq d) (hj : whitneyShape j) {n : ℕ} (k : Fin n → ℤ) (hk : Function.Injective k)
    (a : Fin n → Euclid d → X) (ha : ∀ i, Integrable (a i))
    (hf : ∀ i, MemLp (𝓕⁻ (a i)) (ENNReal.ofReal p) volume) :
    randomBlockNorm volume p (fun i => 𝓕⁻ ((whitneyCell (k i) j).indicator
      (fun ξ => m ξ (a i ξ)))) ≤
      2^d * min (hilbertNorm X p) (hilbertNorm Y p)^d * B *
        randomBlockNorm volume p (fun i => 𝓕⁻ (a i)) := by sorry

/-- Isotropic operator-valued Mihlin on arbitrary complex UMD spaces. -/
theorem isotropic_mihlin {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) (hY : finiteTransformNorm ℝ Y p < ∞)
    {m : Euclid d → X →L[ℂ] Y} {B : ℝ≥0} (hm : MihlinBound p m B) :
    multiplierNorm (ENNReal.ofReal p) m ≤ mihlinConstant d X Y p * B := by sorry

/-- The two Whitney shapes on the line give 324 with the one-sided martingale constants. -/
theorem line_mihlin {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) (hY : finiteTransformNorm ℝ Y p < ∞)
    {m : Euclid 1 → X →L[ℂ] Y} {B : ℝ≥0} (hm : MihlinBound p m B) :
    multiplierNorm (ENNReal.ofReal p) m ≤ 324 * min (hilbertNorm X p) (hilbertNorm Y p) *
      finiteRandomNorm X true p (fun x => steinhausMoment p x) *
      finiteRandomNorm (Y →L[ℂ] ℂ) true (p / (p - 1)) (fun x => steinhausMoment (p / (p - 1)) x) *
      B := by
  simpa [mihlinConstant] using isotropic_mihlin (d := 1) (by decide) hp hX hY hm

/-- The mixed derivatives with each coordinate used at most once bound homogeneous imaginary powers. -/
theorem imaginaryPower_mihlinBound {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p) (s : ℝ) :
    MihlinBound p (scalarSymbol X (fun ξ : Euclid d => (‖ξ‖ : ℂ) ^ (s * Complex.I)))
      ((‖s‖₊ + d)^d) := by sorry

/-- Move the selected coordinates of a lattice point one unit toward zero. -/
def inwardPoint {d : ℕ} (k : Freq d) (A : Finset (Fin d)) : Freq d :=
  fun i => if i ∈ A then k i - (k i).sign else k i

/-- Inclusion-exclusion for the commuting inward finite differences. -/
def inwardDifference {d : ℕ} (a : Freq d → X →L[ℂ] Y) (A : Finset (Fin d)) (k : Freq d) :
    X →L[ℂ] Y :=
  ∑ J ∈ A.powerset, ((-1 : ℝ)^J.card) • a (inwardPoint k J)

/-- At order zero the family contains every value, including the zero mode. -/
def LatticeMihlinBound {d : ℕ} (p : ℝ) (a : Freq d → X →L[ℂ] Y) (B : ℝ≥0) : Prop :=
  ∃ C : Finset (Fin d) → ℝ≥0, (∑ A, C A) ≤ B ∧
    ∀ A, RadBound p (Set.range fun k => ‖latticePoint k‖ ^ A.card • inwardDifference a A k) (C A)

/-- Multilinear interpolation on each unit lattice cube, written using its corners. -/
def hatExtension {d : ℕ} (a : Freq d → X →L[ℂ] Y) (ξ : Euclid d) : X →L[ℂ] Y :=
  ∑ A : Finset (Fin d), (∏ i : Fin d, if i ∈ A then Int.fract (ξ i) else 1 - Int.fract (ξ i)) •
    a (fun i => ⌊ξ i⌋ + if i ∈ A then 1 else 0)

omit [CompleteSpace X] [CompleteSpace Y] in
theorem hatExtension_latticePoint {d : ℕ} (a : Freq d → X →L[ℂ] Y) (k : Freq d) :
    hatExtension a (latticePoint k) = a k := by
  classical
  unfold hatExtension
  rw [Finset.sum_eq_single (∅ : Finset (Fin d))]
  · simp [latticePoint]
  · intro A _ hA
    obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.mp hA
    rw [Finset.prod_eq_zero (Finset.mem_univ i)]
    · exact zero_smul _ _
    · simp [hi, latticePoint]
  · simp

/-- Mixed derivatives of the tensor hat extension are controlled by inward mixed differences. -/
theorem hatExtension_mihlin {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {a : Freq d → X →L[ℂ] Y} {B : ℝ≥0} (ha : LatticeMihlinBound p a B) :
    Continuous (hatExtension a) ∧ MihlinBound p (hatExtension a) (2^d * B) := by sorry

/-- Full torus norm, with the lattice value at zero included. -/
def periodicMultiplierNorm {d : ℕ} (p : ℝ≥0∞) (a : Freq d → X →L[ℂ] Y)
    (meanZero : Bool := false) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : PeriodicBound p a meanZero C), (C : ℝ≥0∞)

/-- Continuity makes every lattice value admissible for Euclidean-to-torus restriction. -/
theorem restrict_continuous_norm {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {m : Euclid d → X →L[ℂ] Y} (hc : Continuous m) :
    periodicMultiplierNorm (ENNReal.ofReal p) (fun k => m (latticePoint k)) ≤
      multiplierNorm (ENNReal.ofReal p) m := by
  refine le_iInf fun C => le_iInf fun hm => ?_
  refine iInf_le_of_le C (iInf_le_of_le (restrict_multiplier hd hp hm ?_) le_rfl)
  intro k x
  let z := latticePoint k
  let g := fun y => ‖m y x - m z x‖
  have hg : Continuous g := (hc.clm_apply continuous_const |>.sub continuous_const).norm
  have hg0 : g z = 0 := by simp [g]
  change Tendsto (fun r : ℝ => ⨍ y in Metric.ball z r, g y) (𝓝[>] 0) (𝓝 0)
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨δ, hδ, hsmall⟩ := Metric.continuousAt_iff.mp hg.continuousAt ε hε
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hδ)]
    with r (hr : 0 < r) (hrδ : r < δ)
  have hpos := (Metric.measure_ball_pos (volume : Measure (Euclid d)) z hr).ne'
  have hfin : volume (Metric.ball z r) ≠ ∞ := measure_ball_lt_top.ne
  have hint : IntegrableOn g (Metric.ball z r) volume :=
    (hg.continuousOn.integrableOn_compact (isCompact_closedBall z r)).mono_set Metric.ball_subset_closedBall
  obtain ⟨y, hy, hav⟩ := exists_setAverage_le hpos hfin hint
  obtain ⟨v, _, hlow⟩ := exists_le_setAverage hpos hfin hint
  have hnonneg : 0 ≤ ⨍ y in Metric.ball z r, g y := (norm_nonneg _).trans hlow
  rw [Real.dist_eq, sub_zero, abs_of_nonneg hnonneg]
  apply hav.trans_lt
  apply (le_abs_self (g y)).trans_lt
  simpa only [Real.dist_eq, hg0, sub_zero] using
    hsmall (lt_trans (Metric.mem_ball.mp hy) hrδ)

theorem periodic_mihlin {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) (hY : finiteTransformNorm ℝ Y p < ∞)
    {a : Freq d → X →L[ℂ] Y} {B : ℝ≥0} (ha : LatticeMihlinBound p a B) :
    periodicMultiplierNorm (ENNReal.ofReal p) a ≤ mihlinConstant d X Y p * ((2^d * B : ℝ≥0) : ℝ≥0∞) := by
  obtain ⟨hc, hm⟩ := hatExtension_mihlin hd hp ha
  have hr := restrict_continuous_norm hd hp hc
  simp only [hatExtension_latticePoint] at hr
  exact hr.trans (isotropic_mihlin hd hp hX hY hm)

/-- R-bounded block coefficients map an X-valued torus polynomial to a Y-valued one. -/
theorem periodic_block_coefficients {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) (hY : finiteTransformNorm ℝ Y p < ∞)
    (T : ℤ → X →L[ℂ] Y) {B : ℝ≥0} (hT : RadBound p (Set.range T) B)
    (s : Finset (Freq 1)) (a : Freq 1 → X) :
    eLpNorm (polynomial s (fun k => T (circleBand (k 0)) (a k))) (ENNReal.ofReal p) volume ≤
      400 * min (hilbertNorm X p) (hilbertNorm Y p) * finiteTransformNorm ℂ X p *
        finiteTransformNorm ℂ Y p * B * eLpNorm (polynomial s a) (ENNReal.ofReal p) volume := by sorry

/-! ### Torus transference, Fourier series and adapted Hilbert transforms -/

def torusPoint {d : ℕ} (x : Euclid d) : Torus d := fun j => (x j : AddCircle (1 : ℝ))

theorem torusPolynomial_dense {d : ℕ} {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ∞)
    {f : Torus d → X} (hf : MemLp f p volume) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ (s : Finset (Freq d)) (a : Freq d → X),
      eLpNorm (fun x => f x - polynomial s a x) p volume < ε := by sorry

/-- Periodic averaging against a continuous window whose p-th power has integrable polynomial decay. -/
theorem periodic_window_limit {d : ℕ} {p : ℝ} (hp : 1 ≤ p)
    (φ : Euclid d → ℂ) (hφ : Continuous φ) {C : ℝ≥0} {δ : ℝ} (hδ : 0 < δ)
    (hdecay : ∀ x, ‖φ x‖ ^ p ≤ (C : ℝ) * (1 + ‖x‖) ^ (-(d : ℝ) - δ))
    {f : Torus d → X} (hf : MemLp f (ENNReal.ofReal p) volume) :
    Tendsto (fun ε : ℝ => ENNReal.ofReal (ε ^ ((d : ℝ)/p)) *
      eLpNorm (fun x : Euclid d => φ (ε • x) • f (torusPoint x)) (ENNReal.ofReal p) volume)
      (𝓝[>] 0) (𝓝 (eLpNorm φ (ENNReal.ofReal p) volume * eLpNorm f (ENNReal.ofReal p) volume)) := by sorry

theorem sampled_fourier_limit {d : ℕ} {p : ℝ} (hp : 1 ≤ p) (f : 𝓢(Euclid d, X)) :
    Tendsto (fun ε : ℝ => ENNReal.ofReal (ε ^ ((d : ℝ)*(1-1/p))) *
      eLpNorm (fun t : Torus d => ∑' k : Freq d, character k t • (𝓕 f) (ε • latticePoint k))
        (ENNReal.ofReal p) volume) (𝓝[>] 0) (𝓝 (eLpNorm f (ENNReal.ofReal p) volume)) := by sorry

/-- Pair a localized Euclidean multiplier with a dual window and then shrink the mesh. -/
theorem periodic_localization_pairing {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {m : Euclid d → X →L[ℂ] Y} {C : ℝ≥0} (hm : MultiplierBound (ENNReal.ofReal p) m C)
    (hk : ∀ (k : Freq d) (x : X), Tendsto (fun r : ℝ =>
      ⨍ y in Metric.ball (latticePoint k) r, ‖m y x - m (latticePoint k) x‖) (𝓝[>] 0) (𝓝 0))
    (φ ψ : 𝓢(Euclid d, ℂ)) (hr : ∀ x y, ‖x‖ = ‖y‖ → φ x = φ y ∧ ψ x = ψ y)
    (hn : ∫ x, φ x * ψ x = 1) (s t : Finset (Freq d)) (a : Freq d → X) (b : Freq d → StrongDual ℂ Y) :
    let data := fun (ε : ℝ) (ξ : Euclid d) => ∑ k ∈ s,
      ((ε^d)⁻¹ : ℝ) • ((𝓕 φ) (ε⁻¹ • (ξ - latticePoint k)) • a k)
    Tendsto (fun ε : ℝ => (ε^d : ℝ) • ∫ x : Euclid d, ψ (ε • x) *
      (polynomial t b (torusPoint x)) (𝓕⁻ (fun ξ => m ξ (data ε ξ)) x))
      (𝓝[>] 0) (𝓝 (∫ x, (polynomial t b x) (polynomial s (fun k => m (latticePoint k) (a k)) x))) := by sorry

theorem homogeneous_periodic_norms {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (m : Euclid d → X →L[ℂ] Y) (hc : ContinuousOn m {0}ᶜ)
    (hh : ∀ r : ℝ, 0 < r → ∀ ξ, m (r • ξ) = m ξ)
    (hzero : m 0 = ⨍ θ, m (θ : Euclid d) ∂(volume : Measure (Euclid d)).toSphere) :
    let P := ENNReal.ofReal p
    let a := fun k => m (latticePoint k)
    multiplierNorm P m = periodicMultiplierNorm P a false ∧
      periodicMultiplierNorm P a false = periodicMultiplierNorm P a true := by sorry

/-- The symmetric Nth Fourier projection on the period-one circle. -/
def symmetricPartialSum (N : ℕ) (f : Torus 1 → X) (x : Torus 1) : X :=
  ∑ j ∈ Finset.Icc (-(N : ℤ)) (N : ℤ), character (fun _ => j) x •
    UnitAddTorus.mFourierCoeff f (fun _ => j)

theorem partialSums_hilbert_iff {p : ℝ} (hp : 1 < p) :
    let P := ENNReal.ofReal p
    let h := periodicHilbertNorm X p false
    let M := ⨆ n : ℕ, periodicMultiplierNorm P (fun k : Freq 1 =>
      (if (k 0).natAbs ≤ n+1 then ContinuousLinearMap.id ℂ X else 0)) false
    (h < ∞ ↔ M < ∞) ∧ (M < ∞ ↔ ∀ f : Torus 1 → X, MemLp f P volume →
      Tendsto (fun n => eLpNorm (fun x => symmetricPartialSum n f x - f x) P volume) atTop (𝓝 0)) ∧
      h ≤ 2*(M+1) ∧ M ≤ h+1 := by sorry

theorem torusShear_measurePreserving {n : ℕ} (N : Fin n → ℤ) :
    MeasurePreserving (fun z : AddCircle (1 : ℝ) × Torus n => fun i => z.2 i + N i • z.1)
      volume (volume : Measure (Torus n)) := by sorry

/-- Frequencies of a martingale difference have their last nonzero coordinate at j. -/
def LastFrequency {n : ℕ} (j : Fin n) (k : Freq n) : Prop :=
  k j ≠ 0 ∧ ∀ i, j < i → k i = 0

theorem exists_separating_frequencies {n : ℕ} (s : Finset (Freq n)) (σ : Fin n → ℤ)
    (hs : ∀ i, |σ i| = 1) : ∃ N : Fin n → ℤ, (∀ i, N i ≠ 0) ∧ ∀ k ∈ s, ∀ j,
      LastFrequency j k → (∑ i, k i * N i).sign = σ j * (k j).sign := by sorry

theorem adapted_periodic_hilbert {p : ℝ} (hp : 1 < p) {n : ℕ} (s : Fin n → Finset (Freq n))
    (a : Fin n → Freq n → X) (ha : ∀ j, ∀ k ∈ s j, LastFrequency j k)
    (σ : Fin n → ℤ) (hs : ∀ i, |σ i| = 1) :
    eLpNorm (fun x => ∑ j, polynomial (s j) (fun k =>
      ((σ j : ℂ) * (-Complex.I) * ((k j).sign : ℂ)) • a j k) x) (ENNReal.ofReal p) volume ≤
      periodicHilbertNorm X p true *
        eLpNorm (fun x => ∑ j, polynomial (s j) (a j) x) (ENNReal.ofReal p) volume := by sorry

/-- The adapted estimate on the whole space, with the coordinate transforms determined by
their Fourier coefficients. Absence of later frequencies expresses adaptedness. -/
theorem adapted_periodic_hilbert_Lp {p : ℝ} (hp : 1 < p) (hH : periodicHilbertNorm X p true < ∞)
    {n : ℕ} (f : Fin n → Torus n → X) (hf : ∀ j, MemLp (f j) (ENNReal.ofReal p) volume)
    (had : ∀ j k, ¬ LastFrequency j k → UnitAddTorus.mFourierCoeff (f j) k = 0)
    (σ : Fin n → ℤ) (hs : ∀ i, |σ i| = 1) :
    ∃ g : Fin n → Torus n → X, (∀ j, MemLp (g j) (ENNReal.ofReal p) volume) ∧
      (∀ j k, UnitAddTorus.mFourierCoeff (g j) k =
        (-Complex.I * ((k j).sign : ℂ)) • UnitAddTorus.mFourierCoeff (f j) k) ∧
      eLpNorm (fun x => ∑ j, (σ j : ℂ) • g j x) (ENNReal.ofReal p) volume ≤
        periodicHilbertNorm X p true * eLpNorm (fun x => ∑ j, f j x) (ENNReal.ofReal p) volume := by sorry

theorem circle_harmonic_conjugate {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hfin : p ≠ ∞)
    (u : Lp ℝ p (volume : Measure (AddCircle (1 : ℝ)))) :
    ∃! v : Lp ℝ p (volume : Measure (AddCircle (1 : ℝ))),
      (∫ x, v x) = 0 ∧ ∀ k : ℤ, k < 0 →
        AddCircle.fourierCoeff (fun x => (u x : ℂ) + Complex.I * (v x : ℂ)) k = 0 := by sorry

def hilbertPolynomial {Z : Type*} [NormedAddCommGroup Z] [NormedSpace ℂ Z]
    (s : Finset (Freq 1)) (a : Freq 1 → Z) : Torus 1 → Z :=
  polynomial s (fun k => (-Complex.I * ((k 0).sign : ℂ)) • a k)

open scoped Pointwise in
/-- Cotlar's identity for any continuous bilinear product, on mean-zero polynomials. -/
theorem cotlar_bilinear {Z : Type*} [NormedAddCommGroup Z] [NormedSpace ℂ Z] [CompleteSpace Z]
    (B : X →L[ℂ] Y →L[ℂ] Z) (s t : Finset (Freq 1)) (a : Freq 1 → X) (b : Freq 1 → Y)
    (ha : a 0 = 0) (hb : b 0 = 0) (x : Torus 1) :
    let u := polynomial s a
    let v := polynomial t b
    let Hu := hilbertPolynomial s a
    let Hv := hilbertPolynomial t b
    B (Hu x) (Hv x) = B (u x) (v x) + hilbertPolynomial (s+t)
      (UnitAddTorus.mFourierCoeff (fun y => B (Hu y) (v y) + B (u y) (Hv y))) x := by sorry

theorem circle_signed_blocks {p : ℝ} (hp : 1 < p) (hX : finiteTransformNorm ℝ X p < ∞)
    (s : Finset (Freq 1)) (a : Freq 1 → X) {n : ℕ} (b : Fin n → ℤ) (hb : Function.Injective b)
    (hs : ∀ k ∈ s, circleBand (k 0) ∈ Set.range b) :
    BlockEstimate (40 * hilbertNorm X p * finiteTransformNorm ℂ X p)
      (eLpNorm (polynomial s a) (ENNReal.ofReal p) volume)
      (randomBlockNorm volume p (fun i => polynomial s (fun k => if circleBand (k 0) = b i then a k else 0))) := by sorry

/-! ### Rectangular localization and full Littlewood–Paley sums -/

def boxIndicator {d : ℕ} (a b : Euclid d) (ξ : Euclid d) : ℂ :=
  if ∀ i, a i ≤ ξ i ∧ ξ i < b i then 1 else 0

/-- Multiplying out the one-dimensional differences yields the corner modulation formula. -/
theorem rectangle_projection {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (a b : Euclid d) (hab : ∀ i, a i < b i) :
    (∀ᵐ ξ ∂volume, boxIndicator a b ξ = ∏ i,
      (Complex.I/2) * (TauCeti.rieszSymbol (1 : ℝ) (ξ i-a i) -
                        TauCeti.rieszSymbol (1 : ℝ) (ξ i-b i))) ∧
    multiplierNorm (ENNReal.ofReal p) (scalarSymbol X (boxIndicator a b)) ≤ hilbertNorm X p ^ d := by sorry

def facePoint {d : ℕ} (a : Euclid d) (l : ℝ) (A : Finset (Fin d)) (t : Fin d → ℝ) : Euclid d :=
  WithLp.toLp 2 (fun i => a i + if i ∈ A then l*t i else 0)

/-- Face integration on a cube. The one-variable primitives use traces from inside the cube,
so coordinate cuts can be split before applying the identity. -/
theorem cube_face_integral {d : ℕ} (a : Euclid d) {l : ℝ} (hl : 0 < l)
    (D : Finset (Fin d) → Euclid d → X) (hD : ∀ A, StronglyMeasurable (D A))
    (hb : ∀ A, ∃ M : ℝ, ∀ x : Euclid d, (∀ i, x i ∈ Icc (a i) (a i+l)) → ‖D A x‖ ≤ M)
    (hFTC : ∀ A i, i ∉ A → ∀ x : Euclid d, (∀ j, x j ∈ Icc (a j) (a j+l)) →
      let atCoord := fun y : ℝ => WithLp.toLp 2 (Function.update (WithLp.ofLp x) i y)
      D A x = D A (atCoord (a i)) + ∫ y in Icc (a i) (x i), D (insert i A) (atCoord y))
    {ξ : Euclid d} (hξ : ∀ i, ξ i ∈ Ico (a i) (a i+l)) :
    D ∅ ξ = ∑ A : Finset (Fin d), l^A.card •
      ∫ t in Icc (0 : Fin d → ℝ) 1,
        if ∀ i ∈ A, a i + l * t i ≤ ξ i then D A (facePoint a l A t) else 0 := by sorry

/-- Apply the face formula to a piecewise Mihlin symbol. The derivatives on a lower face
are traces from this cube, including when a neighbouring cube has different values. -/
theorem mihlin_cube_faces {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    {m : Euclid d → X →L[ℂ] Y} {B : ℝ≥0} (hm : MihlinBound p m B)
    (k : ℤ) (j : Freq d) (hj : whitneyShape j) :
    let l := (2 : ℝ)^k
    let a := l • latticePoint j
    let Q := whitneyCell k j
    ∃ (cuts : Fin d → Finset ℝ) (D : Finset (Fin d) → Euclid d → X →L[ℂ] Y),
      let R := {ξ : Euclid d | ξ ∈ interior Q ∧ ∀ i, ξ i ∉ cuts i}
      (∀ ξ ∈ R, D ∅ ξ = m ξ) ∧ (∀ A, ContinuousOn (D A) R) ∧
      (∀ A i, i ∉ A → ∀ ξ ∈ R, HasDerivAt (fun t : ℝ => D A (ξ+t • EuclideanSpace.single i (1 : ℝ)))
        (D (insert i A) ξ) 0) ∧
      (∀ A, ∀ᵐ t ∂volume.restrict (Icc (0 : Fin d → ℝ) 1),
        Tendsto (D A) (𝓝[R] (facePoint a l A t)) (𝓝 (D A (facePoint a l A t)))) ∧
      ∀ᵐ ξ ∂volume.restrict Q, m ξ = ∑ A : Finset (Fin d), l^A.card •
        ∫ t in Icc (0 : Fin d → ℝ) 1,
          if ∀ i ∈ A, a i + l*t i ≤ ξ i then D A (facePoint a l A t) else 0 := by sorry

def reciprocalHaar (t : ℝ) : ℝ := (Real.pi*t/2)^2 / Real.sin (Real.pi*t/2)^4

theorem reciprocalHaar_reference :
    (∀ t ∈ Icc (1/2 : ℝ) 1,
      𝓕 (fun x => (haarCorrelation x : ℂ)) t * (reciprocalHaar t : ℂ) = 1) ∧
    (∀ s ∈ Icc (1/2 : ℝ) 1, ∀ t ∈ Icc (1/2 : ℝ) 1,
      |reciprocalHaar s| + |deriv reciprocalHaar t| ≤ Real.pi^2/4 + 2*Real.pi) ∧
      Real.pi^2/4 + 2*Real.pi < 9 := by sorry

/-- The selected coordinate is fixed on the whole orbit of a Whitney shape. -/
def shapeReciprocal {d : ℕ} (j : Freq d) (i : Fin d) (ξ : Euclid d) : ℂ :=
  ∑' k : ℤ, (whitneyCell k j).indicator (fun η : Euclid d =>
    (reciprocalHaar (|η i| / (2 * (2 : ℝ)^k)) : ℂ)) ξ

theorem shapeReciprocal_mihlin {d : ℕ} {p : ℝ} (hp : 1 < p) (j : Freq d)
    (hj : whitneyShape j) (i : Fin d) (hi : j i = -2 ∨ j i = 1) :
    MihlinBound p (scalarSymbol X (shapeReciprocal j i)) 9 := by sorry

theorem coordinate_haar_convolution {d : ℕ} {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) (i : Fin d) {n : ℕ} (k : Fin n → ℤ)
    (hk : Function.Injective k) {f : Euclid d → X} (hf : MemLp f (ENNReal.ofReal p) volume) :
    randomBlockNorm volume p (fun j x => ∫ t : ℝ, ((2 : ℝ)^(k j+1) *
      haarCorrelation ((2 : ℝ)^(k j+1)*t)) • f (x - t • EuclideanSpace.single i (1 : ℝ))) ≤
      finiteRandomNorm X true p (fun a => steinhausMoment p a) * eLpNorm f (ENNReal.ofReal p) volume := by sorry

theorem localized_mihlin_reciprocal {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) {m : Euclid d → X →L[ℂ] Y} {B : ℝ≥0}
    (hm : MihlinBound p m B) (j : Freq d) (hj : whitneyShape j) (i : Fin d) (hi : j i = -2 ∨ j i = 1)
    (a : ℕ) {n : ℕ} (k : Fin n → ℤ) (hk : Function.Injective k)
    (g : Euclid d → X) (hg : Integrable g) (hf : MemLp (𝓕⁻ g) (ENNReal.ofReal p) volume) :
    randomBlockNorm volume p (fun r => 𝓕⁻ ((whitneyCell (k r) j).indicator
      (fun ξ => (shapeReciprocal j i ξ)^a • m ξ (g ξ)))) ≤
      9^(a+1) * 2^d * B * (min (hilbertNorm X p) (hilbertNorm Y p))^d *
        finiteRandomNorm X true p (fun x => steinhausMoment p x) *
          eLpNorm (𝓕⁻ g) (ENNReal.ofReal p) volume := by sorry

theorem exists_smoothPartition {d : ℕ} (hd : 0 < d) :
    ∃ ψ : Euclid d → ℝ, SmoothPartition ψ ∧ ∀ ξ, ψ (-ξ) = ψ ξ := by sorry

/-- Agreement of a continuous multiplier with its inverse Fourier test data. -/
def RealizesMultiplier {p : ℝ≥0∞} [Fact (1 ≤ p)] (m : V → X →L[ℂ] Y)
    (T : Lp X p (volume : Measure V) →L[ℂ] Lp Y p (volume : Measure V)) : Prop :=
  ∀ a : V → X, Integrable a → ∀ h : MemLp (𝓕⁻ a) p volume,
    (T (h.toLp (𝓕⁻ a)) : V → Y) =ᵐ[volume] 𝓕⁻ (fun ξ => m ξ (a ξ))

theorem existsUnique_multiplier_extension {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)
    {m : V → X →L[ℂ] Y} {C : ℝ≥0} (hm : MultiplierBound p m C) :
    ∃! T, RealizesMultiplier (p := p) m T ∧ ‖T‖ ≤ C := by sorry

/-- Unconditional summation of a family randomized by independent copies of one scalar law. -/
def PhaseSeriesEstimate {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (phase : AddCircle (1 : ℝ) → 𝕜) {ι D : Type*} [MeasurableSpace D] (μ : Measure D) (p : ℝ≥0∞)
    (C : ℝ≥0∞) (f : D → E) (u : ι → D → E) : Prop :=
  let P := (Measure.infinitePi (fun _ : ι => (volume : Measure (AddCircle (1 : ℝ))))).prod μ
  ∃ g : (ι → AddCircle (1 : ℝ)) × D → E, MemLp g p P ∧
    Tendsto (fun s : Finset ι => eLpNorm (fun z =>
      (∑ i ∈ s, phase (z.1 i) • u i z.2) - g z) p P) atTop (𝓝 0) ∧
    BlockEstimate C (eLpNorm f p μ) (eLpNorm g p P)

abbrev RandomSeriesEstimate {ι D : Type*} [MeasurableSpace D] (μ : Measure D) (p C : ℝ≥0∞)
    (f : D → X) (u : ι → D → X) : Prop :=
  PhaseSeriesEstimate (AddCircle.fourier (1 : ℤ)) μ p C f u

/-- Operators and convergence on the entire Bochner space for one family of cutoffs. -/
def LittlewoodPaleyEstimate (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    {ι : Type*} (p : ℝ≥0∞) [Fact (1 ≤ p)] (a : ι → V → ℂ) (C : ℝ≥0∞) : Prop :=
  ∃ Δ : ι → Lp X p (volume : Measure V) →L[ℂ] Lp X p (volume : Measure V),
    (∀ i, RealizesMultiplier (scalarSymbol X (a i)) (Δ i)) ∧
    ∀ f : Lp X p (volume : Measure V), RandomSeriesEstimate volume p C (f : V → X) (fun i => (Δ i f : V → X))

theorem line_LittlewoodPaley {p : ℝ} [Fact (1 ≤ ENNReal.ofReal p)] (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) :
    let C := 40 * hilbertNorm X p * finiteTransformNorm ℂ X p
    LittlewoodPaleyEstimate X (ENNReal.ofReal p)
      (fun b => (lineBand b).indicator (fun _ => (1 : ℂ))) C ∧
    LittlewoodPaleyEstimate X (ENNReal.ofReal p) (fun b : Option (Bool × ℕ) => match b with
      | none => intervalSymbol (-1) 1
      | some (s,k) => (lineBand (s,(k : ℤ))).indicator (fun _ => (1 : ℂ))) C := by sorry

theorem whitney_LittlewoodPaley {d : ℕ} (hd : 0 < d) {p : ℝ} [Fact (1 ≤ ENNReal.ofReal p)]
    (hp : 1 < p) (hX : finiteTransformNorm ℝ X p < ∞) :
    let C := 10 * 8^d * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p
    let P := ENNReal.ofReal p
    LittlewoodPaleyEstimate X P (fun z : ℤ × {j : Freq d // whitneyShape j} =>
      (whitneyCell z.1 z.2.val).indicator (fun _ => (1 : ℂ))) C ∧
    LittlewoodPaleyEstimate X P (fun k : ℤ => (shell (d := d) k).indicator (fun _ => (1 : ℂ))) C ∧
    LittlewoodPaleyEstimate X P (fun n : ℕ =>
      (if n = 0 then {ξ : Euclid d | ∀ i, ξ i ∈ Ico (-1 : ℝ) 1}
       else shell (d := d) ((n : ℤ)-1)).indicator (fun _ => (1 : ℂ))) C := by sorry

theorem smooth_LittlewoodPaley {d : ℕ} (hd : 0 < d) (ψ : Euclid d → ℝ) (hψ : SmoothPartition ψ) :
    ∃ c : ℝ≥0, ∀ (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X],
      ∀ (p : ℝ) [Fact (1 ≤ ENNReal.ofReal p)], 1 < p → finiteTransformNorm ℝ X p < ∞ →
        LittlewoodPaleyEstimate X (ENNReal.ofReal p) (fun k : ℤ => fun ξ : Euclid d =>
          (ψ ((2 : ℝ)^(-k) • ξ) : ℂ)) (c * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p) := by sorry

/-- The adjoint identification on the embedded Bochner dual. No reflexivity is required. -/
theorem multiplier_adjoint_pairing {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] [p.HolderConjugate q]
    (hp : 1 < p) (hfin : p ≠ ∞) (m : V → X →L[ℂ] Y) (hm : AEStronglyMeasurable m volume)
    (T : Lp X p (volume : Measure V) →L[ℂ] Lp Y p (volume : Measure V)) (hT : RealizesMultiplier m T)
    (U : Lp (StrongDual ℂ Y) q (volume : Measure V) →L[ℂ] Lp (StrongDual ℂ X) q (volume : Measure V))
    (hU : RealizesMultiplier (fun ξ => (ContinuousLinearMap.compL ℂ X Y ℂ).flip (m (-ξ))) U)
    (f : Lp X p (volume : Measure V)) (g : Lp (StrongDual ℂ Y) q (volume : Measure V)) :
    (∫ x, g x (T f x)) = ∫ x, (U g x) (f x) := by sorry

/-- Identify a real Fourier projection on scalar Schwartz functions tensored with a vector. -/
def RealLittlewoodPaleyEstimate (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {d : ℕ} {ι : Type*} (p : ℝ≥0∞) [Fact (1 ≤ p)] (a : ι → Euclid d → ℝ) (C : ℝ≥0∞) : Prop :=
  ∃ Δ : ι → Lp E p (volume : Measure (Euclid d)) →L[ℝ] Lp E p (volume : Measure (Euclid d)),
    (∀ i, RealizesRealScalarMultiplier (fun ξ => (a i ξ : ℂ)) (Δ i)) ∧
    ∀ f : Lp E p (volume : Measure (Euclid d)),
      PhaseSeriesEstimate (fun t => if (AddCircle.fourier (1 : ℤ) t).re < 0 then (-1 : ℝ) else 1)
        volume p C (f : Euclid d → E) (fun i => (Δ i f : Euclid d → E))

/-- Scalar Mihlin on a real UMD space, with the intrinsic real-sign constant. -/
theorem real_scalar_mihlin {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {d : ℕ} (hd : 0 < d) {p : ℝ} [Fact (1 ≤ ENNReal.ofReal p)] (hp : 1 < p)
    (hE : finiteTransformNorm ℝ E p < ∞) {m : Euclid d → ℂ} {B : ℝ≥0}
    (hm : MihlinBound p (scalarSymbol ℂ m) B) (hs : ∀ᵐ ξ ∂volume, m (-ξ) = star (m ξ)) :
    let P := ENNReal.ofReal p
    ∃ T : Lp E P (volume : Measure (Euclid d)) →L[ℝ] Lp E P (volume : Measure (Euclid d)),
      ‖T‖ₑ ≤ 100 * 8^d * hilbertNorm E p ^ d * finiteTransformNorm ℝ E p ^ 2 * B ∧
      RealizesRealScalarMultiplier m T := by sorry

/-- The symmetric shells, including the low cube, act on arbitrary real UMD spaces. -/
theorem real_shell_LittlewoodPaley {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {d : ℕ} (hd : 0 < d) {p : ℝ} [Fact (1 ≤ ENNReal.ofReal p)] (hp : 1 < p)
    (hE : finiteTransformNorm ℝ E p < ∞) :
    let C := 10 * 8^d * hilbertNorm E p ^ d * finiteTransformNorm ℝ E p
    RealLittlewoodPaleyEstimate E (ENNReal.ofReal p) (fun k : ℤ => (shell (d := d) k).indicator (fun _ => 1)) C ∧
    RealLittlewoodPaleyEstimate E (ENNReal.ofReal p) (fun n : ℕ =>
      (if n = 0 then {ξ : Euclid d | ∀ i, ξ i ∈ Ico (-1 : ℝ) 1}
       else shell (d := d) ((n : ℤ)-1)).indicator (fun _ => 1)) C := by sorry

theorem real_smooth_LittlewoodPaley {d : ℕ} (hd : 0 < d) (ψ : Euclid d → ℝ)
    (hψ : SmoothPartition ψ) (heven : ∀ ξ, ψ (-ξ) = ψ ξ) :
    ∃ c : ℝ≥0, ∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
      (p : ℝ) [Fact (1 ≤ ENNReal.ofReal p)], 1 < p → finiteTransformNorm ℝ E p < ∞ →
        RealLittlewoodPaleyEstimate E (ENNReal.ofReal p) (fun k : ℤ => fun ξ => ψ ((2 : ℝ)^(-k) • ξ))
          (c * hilbertNorm E p ^ d * finiteTransformNorm ℝ E p) := by sorry

/-- The nonzero points lie in a unique half-open Whitney cube, with finitely many shapes. -/
theorem whitney_partition {d : ℕ} (hd : 0 < d) :
    (∀ ξ : Euclid d, ξ ≠ 0 → ∃! z : ℤ × {j : Freq d // whitneyShape j},
      ξ ∈ whitneyCell z.1 z.2.val) ∧ Nat.card {j : Freq d // whitneyShape j} = 4^d - 2^d := by sorry

/-- Coordinate reflections and a common dyadic dilation preserve each valid bound. -/
theorem mihlin_change_coordinates {d : ℕ} {p : ℝ} (m : Euclid d → X →L[ℂ] Y)
    (j : ℤ) (σ : Fin d → ℝ) (hσ : ∀ i, |σ i| = 1) (B : ℝ≥0) :
    MihlinBound p (fun ξ : Euclid d => m (WithLp.toLp 2 (fun i => (2 : ℝ)^j * σ i * ξ i))) B ↔
      MihlinBound p m B := by sorry

theorem mihlin_add_comp {Z : Type*} [NormedAddCommGroup Z] [NormedSpace ℂ Z] [CompleteSpace Z]
    {d : ℕ} {p : ℝ} (hp : 1 ≤ p) {m n : Euclid d → X →L[ℂ] Y} {a : Euclid d → Y →L[ℂ] Z}
    {B D K : ℝ≥0} (hm : MihlinBound p m B) (hn : MihlinBound p n D) (ha : MihlinBound p a K) :
    MihlinBound p (fun ξ => m ξ + n ξ) (B+D) ∧
      MihlinBound p (fun ξ => (a ξ).comp (m ξ)) (K*B) := by sorry

/-- Scalar gluing takes a uniform bound for each derivative before summing over derivatives. -/
theorem mihlin_glue_scalar {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 ≤ p) (m : Euclid d → ℂ)
    (hm : IsSymbol (scalarSymbol X m)) (C : Finset (Fin d) → ℝ≥0)
    (h : ∀ k j, whitneyShape j →
      let Q := interior (whitneyCell k j)
      ContinuousOn m Q ∧ ∃ (cuts : Fin d → Finset ℝ) (D : Finset (Fin d) → Euclid d → ℂ),
        let R := {ξ : Euclid d | ξ ∈ Q ∧ ∀ i, ξ i ∉ cuts i}
        (∀ ξ ∈ R, D ∅ ξ = m ξ) ∧ (∀ A, ContinuousOn (D A) R) ∧
        (∀ A i, i ∉ A → ∀ ξ ∈ R, HasDerivAt (fun t : ℝ => D A (ξ+t • EuclideanSpace.single i (1 : ℝ)))
          (D (insert i A) ξ) 0) ∧ (∀ A ξ, ξ ∈ R → ‖WithLp.ofLp ξ‖^A.card * ‖D A ξ‖ ≤ C A)) :
    MihlinBound p (scalarSymbol X m) (∑ A, C A) := by sorry

/-- Completeness for multipliers between two different spaces, using Bochner-measurable symbols. -/
theorem multiplier_cauchy_complete {p : ℝ≥0∞} (hp : 1 < p) (hfin : p ≠ ∞)
    (u : ℕ → V → X →L[ℂ] Y) (hu : ∀ n, AEStronglyMeasurable (u n) volume)
    (hb : ∀ n, multiplierNorm p (u n) < ∞)
    (hc : Tendsto (fun z : ℕ × ℕ => multiplierNorm p (fun ξ => u z.1 ξ - u z.2 ξ)) (atTop ×ˢ atTop) (𝓝 0)) :
    ∃ m : V → X →L[ℂ] Y, AEStronglyMeasurable m volume ∧ multiplierNorm p m < ∞ ∧
      Tendsto (fun n => multiplierNorm p (fun ξ => u n ξ - m ξ)) atTop (𝓝 0) := by sorry

theorem reverse_transference_liminf {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (m : Euclid d → X →L[ℂ] Y) (hm : ContinuousOn m {0}ᶜ)
    {ε : ℕ → ℝ} (hε : ∀ n, 0 < ε n) (h0 : Tendsto ε atTop (𝓝 0)) :
    multiplierNorm (ENNReal.ofReal p) m ≤ liminf (fun n =>
      periodicMultiplierNorm (ENNReal.ofReal p) (fun k : Freq d => m (ε n • latticePoint k)) true) atTop := by sorry

/-- Project to the finite set of lattice frequencies in shell n, including the zero block. -/
def torusShellProjection {d : ℕ} (n : ℕ) (f : Torus d → X) (x : Torus d) : X := by
  classical
  exact ∑ j : Fin d → Fin (2*2^n+1),
    let k : Freq d := fun i => ((j i).val : ℤ) - 2^n
    if torusShell n k then character k x • UnitAddTorus.mFourierCoeff f k else 0

theorem torus_shell_series {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ X p < ∞) {f : Torus d → X} (hf : MemLp f (ENNReal.ofReal p) volume) :
    RandomSeriesEstimate volume (ENNReal.ofReal p)
      (10 * 8^d * hilbertNorm X p ^ d * finiteTransformNorm ℂ X p) f
      (fun n : ℕ => torusShellProjection n f) := by sorry

/-- Integer Sobolev membership and the distributional realization of the native Bessel space. -/
theorem weakSobolev_iff_bessel {d : ℕ} (hd : 0 < d) {p : ℝ} (hp : 1 < p)
    [Fact (1 ≤ ENNReal.ofReal p)] (hX : finiteTransformNorm ℝ X p < ∞) (k : ℕ)
    (f : Lp X (ENNReal.ofReal p) (volume : Measure (Euclid d))) :
    TauCeti.MemWkp k (ENNReal.ofReal p) ⊤ (f : Euclid d → X) ↔
      ∃ u : BesselPotentialSpace (Euclid d) X (k : ℝ) (ENNReal.ofReal p),
        u.toDistr = (f : TemperedDistribution (Euclid d) X) := by sorry

/-- In one dimension the even-order identity also holds for p = 1 and arbitrary targets. -/
theorem even_line_weakSobolev_iff_bessel {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)
    (k : ℕ) (f : Lp X p (volume : Measure (Euclid 1))) :
    TauCeti.MemWkp (2*k) p ⊤ (f : Euclid 1 → X) ↔
      ∃ u : BesselPotentialSpace (Euclid 1) X ((2*k : ℕ) : ℝ) p,
        u.toDistr = (f : TemperedDistribution (Euclid 1) X) := by sorry

/-- Seeley's identification preserves the underlying distribution and gives equivalent norms. -/
theorem seeley_interpolation {d : ℕ} (hd : 0 < d) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp : 1 < p) (hfin : p ≠ ∞) (hX : finiteTransformNorm ℝ X p.toReal < ∞)
    {s₀ s₁ θ : ℝ} (hθ : θ ∈ Ioo (0 : ℝ) 1) :
    let C := TauCeti.CompatibleCouple.besselPotentialSpace (Euclid d) X s₀ p s₁ p
    ∃ T : C.ComplexMethodSpace θ ≃L[ℂ] BesselPotentialSpace (Euclid d) X ((1-θ)*s₀ + θ*s₁) p,
      ∀ u, (T u).toDistr = C.sumSpaceEmbed (TauCeti.CompatibleCouple.ComplexMethodSpace.toSum u) := by sorry

/-- The weak Laplacian is tested against real scalar Schwartz functions. -/
def IsWeakLaplacian {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {d : ℕ} (f g : Euclid d → E) : Prop :=
  ∀ φ : 𝓢(Euclid d, ℝ), (∫ x, φ x • g x) =
    ∫ x, (∑ i : Fin d, secondPartial φ (EuclideanSpace.single i (1 : ℝ))
      (EuclideanSpace.single i (1 : ℝ)) x) • f x

/-- Mixed directional derivatives of a function with weak Laplacian in Lᵖ. -/
theorem weak_laplacian_mixed_partial {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {d : ℕ} {p : ℝ} (hp : 1 < p)
    (hX : finiteTransformNorm ℝ E p < ∞) {f g : Euclid d → E}
    (hf : MemLp f (ENNReal.ofReal p) volume) (hg : MemLp g (ENNReal.ofReal p) volume)
    (hfg : IsWeakLaplacian f g) (v w : Euclid d) :
    ∃ u : Euclid d → E, MemLp u (ENNReal.ofReal p) volume ∧
      (∀ φ : 𝓢(Euclid d, ℝ), (∫ x, φ x • u x) = ∫ x, secondPartial φ w v x • f x) ∧
      eLpNorm u (ENNReal.ofReal p) volume ≤
        hilbertNorm E p ^ 2 * ‖v‖ₑ * ‖w‖ₑ * eLpNorm g (ENNReal.ofReal p) volume := by sorry

/-- Transport the Bochner duality isometry through the two Bessel isometries. -/
theorem bessel_dual_representation {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] [q.HolderConjugate p]
    (hp : p ≠ ∞) (hX : TauCeti.HasRNPWith (StrongDual ℂ X) (volume : Measure V))
    (s : ℝ) (Λ : StrongDual ℂ (BesselPotentialSpace V X s p)) :
    ∃ w : BesselPotentialSpace V (StrongDual ℂ X) (-s) q,
      (∀ u, Λ u = ∫ x, (BesselPotentialSpace.toLpₗᵢ V (StrongDual ℂ X) (-s) q w) x
        ((BesselPotentialSpace.toLpₗᵢ V X s p u) x)) ∧ ‖w‖ = ‖Λ‖ := by
  let e := BesselPotentialSpace.toLpₗᵢ V X s p
  let e' := BesselPotentialSpace.toLpₗᵢ V (StrongDual ℂ X) (-s) q
  let de := TauCeti.bochnerDualEquivOfHasRNPWith ℂ X (volume : Measure V) p q hp hX
  let L := Λ.comp e.symm.toLinearIsometry.toContinuousLinearMap
  refine ⟨e'.symm (de.symm L), ?_, ?_⟩
  · intro u
    change Λ u = ∫ x, (e' (e'.symm (de.symm L))) x ((e u) x)
    rw [e'.apply_symm_apply]
    change Λ u = ∫ x, (TauCeti.bochnerDualEquivOfHasRNPWith ℂ X volume p q hp hX).symm L x ((e u) x)
    rw [TauCeti.integral_bochnerDualEquivOfHasRNPWith_symm_apply]
    simp [L]
  · rw [e'.symm.norm_map, de.symm.norm_map]
    apply le_antisymm
    · apply L.opNorm_le_bound (norm_nonneg _)
      intro f
      simpa [L] using Λ.le_opNorm (e.symm f)
    · apply Λ.opNorm_le_bound (norm_nonneg _)
      intro u
      simpa [L] using L.le_opNorm (e u)

/-- The closed half-plane estimate uses the dimension-dependent Mihlin growth. -/
theorem bessel_complex_orders {d : ℕ} (hd : 0 < d) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp : 1 < p) (hfin : p ≠ ∞) (hX : finiteTransformNorm ℝ X p.toReal < ∞) :
    let E := Lp X p (volume : Measure (Euclid d))
    ∃ (J : ℂ → E →L[ℂ] E) (C : ℝ≥0), (∀ z : ℂ, 0 ≤ z.re → ∀ f : E,
      (J z f : TemperedDistribution (Euclid d) X) =
        TemperedDistribution.fourierMultiplierCLM X (TauCeti.japaneseBracketCpow (-z))
          (f : TemperedDistribution (Euclid d) X)) ∧
      (∀ f : E, ContinuousOn (fun z => J z f) {z | 0 ≤ z.re} ∧
        DifferentiableOn ℂ (fun z => J z f) {z | 0 < z.re}) ∧
      (∀ z, 0 ≤ z.re → ‖J z‖ ≤ C * (1 + |z.im|)^d) := by sorry

/-- A comparison of graph and Bessel norms which preserves the underlying distribution. -/
def SobolevBesselEquiv (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    (d k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)] : Prop :=
  let S := TauCeti.sobolevGraph (volume : Measure (Euclid d)) ⊤ p X k
  ∃ T : S.Carrier ≃L[ℝ] BesselPotentialSpace (Euclid d) X (k : ℝ) p,
    ∀ w, ∃ f : Lp X p (volume : Measure (Euclid d)),
      (f : Euclid d → X) =ᵐ[volume] (S.value w : Euclid d → X) ∧
      (T w).toDistr = (f : TemperedDistribution (Euclid d) X)

theorem integer_sobolev_bessel_equiv {d : ℕ} (hd : 0 < d) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp : 1 < p) (hfin : p ≠ ∞) (hX : finiteTransformNorm ℝ X p.toReal < ∞) (k : ℕ) :
    SobolevBesselEquiv X d k p := by sorry

theorem even_line_sobolev_bessel_equiv {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞) (k : ℕ) :
    SobolevBesselEquiv X 1 (2*k) p := by sorry

theorem even_sobolev_bessel_inclusion {d : ℕ} (hd : 0 < d) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp : p ≠ ∞) (k : ℕ) :
    let S := TauCeti.sobolevGraph (volume : Measure (Euclid d)) ⊤ p X (2*k)
    ∃ T : S.Carrier →L[ℝ] BesselPotentialSpace (Euclid d) X ((2*k : ℕ) : ℝ) p,
      ∀ w, ∃ f : Lp X p (volume : Measure (Euclid d)),
        (f : Euclid d → X) =ᵐ[volume] (S.value w : Euclid d → X) ∧
        (T w).toDistr = (f : TemperedDistribution (Euclid d) X) := by sorry

/-- Sum over multi-indices, each counted once, with the physical Fourier normalization. -/
def sobolevTestSize {d : ℕ} (k : ℕ) (p : ℝ≥0∞) (f : 𝓢(Euclid d, X)) : ℝ≥0∞ :=
  ∑ α : Fin d → Fin (k+1), if (∑ i, (α i).val) ≤ k then
    eLpNorm (𝓕⁻ (fun ξ : Euclid d =>
      ((∏ i, (2*(Real.pi : ℂ)*Complex.I*(ξ i : ℂ))^(α i).val) • (𝓕 f) ξ : X))) p volume else 0

def besselTestSize {d : ℕ} (k : ℕ) (p : ℝ≥0∞) (f : 𝓢(Euclid d, X)) : ℝ≥0∞ :=
  eLpNorm (𝓕⁻ (fun ξ : Euclid d => (TauCeti.japaneseBracketCpow (k : ℂ) ((2*Real.pi) • ξ) • (𝓕 f) ξ : X))) p volume

/-- The two converse estimates. The constants for orders one and two use the sum norm above. -/
theorem sobolev_converse {d : ℕ} (hd : 0 < d) {k : ℕ} (hk : 0 < k) :
    ∃ c : ℝ≥0, (k ≤ 2 → c = 1) ∧
      ∀ (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
        (p : ℝ) (_ : 1 < p) (A : ℝ≥0), (∀ f : 𝓢(Euclid d, X),
        sobolevTestSize k (ENNReal.ofReal p) f ≤ A * besselTestSize k (ENNReal.ofReal p) f) →
        (Odd k → hilbertNorm X p ≤ c * (A : ℝ≥0∞)) ∧
        (Even k → 2 ≤ d → multiplierNorm (ENNReal.ofReal p) (scalarSymbol X
          (fun ξ : Euclid d => (TauCeti.rieszSymbol (EuclideanSpace.single ⟨0,hd⟩ (1 : ℝ)) ξ)^2)) ≤
            c * (A : ℝ≥0∞)) := by sorry

section Schatten
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
variable {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]

/-- Finite rectangular Schur sum, omitting all pairs with the same spectral value. -/
def spectralCorner {ι κ : Type*} (m : ℝ → ℂ) (a : ι → ℝ) (b : κ → ℝ)
    (P : ι → H →L[ℂ] H) (Q : κ → K →L[ℂ] K) (A : K →L[ℂ] H)
    (s : Finset ι) (t : Finset κ) : K →L[ℂ] H :=
  ∑ i ∈ s, ∑ j ∈ t, if a i = b j then 0 else
    m (a i - b j) • (P i).comp (A.comp (Q j))

/-- Spectral transfer between two finite families of orthogonal projections. -/
theorem spectral_schur_bound {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hfin : p ≠ ∞)
    (m : ℝ → ℂ) (hm : ContinuousOn m {0}ᶜ) {C : ℝ≥0}
    (h : MultiplierBound 2 (scalarSymbol (TauCeti.SchattenClass ℂ p K H) m) C)
    {ι κ : Type*} (a : ι → ℝ) (b : κ → ℝ)
    (P : ι → H →L[ℂ] H) (hP : ∀ i, IsStarProjection (P i))
    (horthP : ∀ i j, i ≠ j → P i * P j = 0)
    (Q : κ → K →L[ℂ] K) (hQ : ∀ i, IsStarProjection (Q i))
    (horthQ : ∀ i j, i ≠ j → Q i * Q j = 0)
    (A : K →L[ℂ] H) (hA : TauCeti.schattenGauge p A < ∞) (s : Finset ι) (t : Finset κ) :
    TauCeti.schattenGauge p (spectralCorner m a b P Q A s t) ≤
      2 * C * TauCeti.schattenGauge p A := by sorry

/-- Cotlar's dyadic Schatten bound after identifying the full and mean-zero norms. -/
theorem schatten_hilbert_dyadic (n : ℕ) (hn : 1 ≤ n) [Fact (1 ≤ ENNReal.ofReal ((2 : ℝ)^n))] :
    hilbertNorm (TauCeti.SchattenClass ℂ (ENNReal.ofReal ((2 : ℝ)^n)) H H) ((2 : ℝ)^n) ≤
      ENNReal.ofReal (Real.cot (Real.pi / (2 : ℝ)^(n+1))) := by sorry

/-- Schatten-norm convergence as the left and right finite sets increase independently. -/
theorem spectral_schur_countable {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hfin : p ≠ ∞)
    {ι κ : Type*} [Countable ι] [Countable κ] (a : ι → ℝ) (b : κ → ℝ)
    (P : ι → H →L[ℂ] H) (hP : ∀ i, IsStarProjection (P i))
    (horthP : ∀ i j, i ≠ j → P i * P j = 0) (hresP : ∀ x, HasSum (fun i => P i x) x)
    (Q : κ → K →L[ℂ] K) (hQ : ∀ i, IsStarProjection (Q i))
    (horthQ : ∀ i j, i ≠ j → Q i * Q j = 0) (hresQ : ∀ x, HasSum (fun i => Q i x) x)
    (m : ℝ → ℂ) (hm : ContinuousOn m {0}ᶜ) {C : ℝ≥0}
    (h : MultiplierBound 2 (scalarSymbol (TauCeti.SchattenClass ℂ p K H) m) C)
    (A : K →L[ℂ] H) (hA : TauCeti.schattenGauge p A < ∞) :
    ∃ B : K →L[ℂ] H, TauCeti.schattenGauge p B ≤ 2 * C * TauCeti.schattenGauge p A ∧
      Tendsto (fun st : Finset ι × Finset κ =>
        TauCeti.schattenGauge p (spectralCorner m a b P Q A st.1 st.2 - B)) atTop (𝓝 0) := by sorry

/-- Pinching onto matching spectral blocks costs at most the supremum of the weights. -/
theorem weighted_diagonal_pinching {p : ℝ≥0∞} [Fact (1 ≤ p)] (hfin : p ≠ ∞)
    {ι : Type*} [Countable ι] (P : ι → H →L[ℂ] H) (hP : ∀ i, IsStarProjection (P i))
    (horthP : ∀ i j, i ≠ j → P i * P j = 0)
    (Q : ι → K →L[ℂ] K) (hQ : ∀ i, IsStarProjection (Q i))
    (horthQ : ∀ i j, i ≠ j → Q i * Q j = 0) (b : ι → ℂ) {M : ℝ≥0} (hb : ∀ i, ‖b i‖ ≤ M)
    (A : K →L[ℂ] H) (hA : TauCeti.schattenGauge p A < ∞) :
    ∃ B : K →L[ℂ] H, TauCeti.schattenGauge p B ≤ M * TauCeti.schattenGauge p A ∧
      Tendsto (fun s : Finset ι =>
        TauCeti.schattenGauge p ((∑ i ∈ s, b i • (P i).comp (A.comp (Q i))) - B)) atTop (𝓝 0) := by sorry

/-- The line multiplier estimate needed for Schur–Mihlin. Time exponent two is fixed and
the constant is uniform over the Hilbert space and all spectral resolutions. -/
theorem schur_mihlin_time_two {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hfin : p ≠ ∞) :
    ∃ C : ℝ≥0, ∀ (H K : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
      [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
      (m : ℝ → ℂ) (B : ℝ≥0), MihlinBound 2 (scalarSymbol ℂ (fun ξ : Euclid 1 => m (ξ 0))) B →
      multiplierNorm 2 (scalarSymbol (TauCeti.SchattenClass ℂ p K H) m) ≤ C * (B : ℝ≥0∞) := by sorry

/-- Interpolation and duality between dyadic exponents. The smallest admissible n gives
the full-space cotangent estimate with the ceiling of log₂(max(p,p')). -/
theorem schatten_hilbert_cot {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hfin : p ≠ ∞)
    (n : ℕ) (hn : max p.toReal (p.toReal / (p.toReal-1)) ≤ (2 : ℝ)^n) :
    hilbertNorm (TauCeti.SchattenClass ℂ p H H) p.toReal ≤
      ENNReal.ofReal (Real.cot (Real.pi / (2 : ℝ)^(n+1))) := by sorry

/-- Lipschitz functional calculus bounds the Schatten norm of a quasicommutator. -/
theorem quasicommutator_lipschitz {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hfin : p ≠ ∞) :
    ∃ C : ℝ≥0, ∀ (H : Type*) (K : Type*)
      [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
      [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
      (L : ℝ≥0) (f : ℝ → ℝ) (_ : LipschitzWith L f)
      (A : H →L[ℂ] H) (B : K →L[ℂ] K) (V : K →L[ℂ] H),
      IsSelfAdjoint A → IsCompactOperator A → IsSelfAdjoint B → IsCompactOperator B →
      TauCeti.schattenGauge p (A.comp V - V.comp B) < ∞ →
      TauCeti.schattenGauge p ((cfc f A).comp V - V.comp (cfc f B)) ≤
        C * L * TauCeti.schattenGauge p (A.comp V - V.comp B) := by sorry

end Schatten

end TauCetiRoadmap.HilbertTransformAndLittlewoodPaleyTheory
