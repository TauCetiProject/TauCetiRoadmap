/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.Fourier.AddCircle
public import Mathlib.Analysis.Complex.Poisson
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.MeasureTheory.Function.ConvergenceInDistribution
public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
public import Mathlib.MeasureTheory.Measure.Tight
public import Mathlib.MeasureTheory.VectorMeasure.Integral
public import Mathlib.Probability.IdentDistribIndep
public import Mathlib.Probability.Independence.Integration
public import Mathlib.Topology.ContinuousMap.ZeroAtInfty
public import TauCeti.Analysis.Fourier.BooleanCube.Noise.Basic
public import TauCeti.Analysis.Normed.Module.GaussianSum.Comparison
public import TauCeti.Analysis.Normed.Module.RademacherSum.Kahane
public import TauCeti.Probability.Distributions.Gaussian.ComplexScalar
public import TauCeti.Probability.Distributions.Rademacher.Basic

/-!
# Random sums in Banach spaces — target signatures

The README is the roadmap. All its main results can be stated at the pinned versions.
These signatures give the proposed formulations. Open proof bodies mark work to do.
Independent coefficients use a product law. Finite duality uses the actual joint law.
The closed coefficient span lives in Bochner Lᵖ.
Sections 1.1–1.3 cover joint laws and Sidon comparison. Sections 2.1–2.4 cover
sharp comparisons, Gaussian covariance, hypercontractivity and moment transfer.
Sections 3.1–3.3 treat tails, Itô–Nisio convergence and the c₀ criterion.
Sections 4.1–4.2 give indexed coefficient expansions, diagonal maps, Bochner
interchange, square functions and finite duality.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped BigOperators ENNReal NNReal Topology ComplexConjugate ZeroAtInfty

namespace TauCetiRoadmap.RandomSums

/-! ## 1.1 Independent symmetric summands -/

/-- The additive circle of period one, with frequencies indexed by the integers. -/
abbrev Torus := AddCircle (1 : ℝ)

/-- Haar measure on the complex unit circle, viewed as a law on ℂ. -/
def phaseLaw : Measure ℂ :=
  (AddCircle.haarAddCircle : Measure Torus).map (AddCircle.fourier 1)

variable {𝕜 : Type*} [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
variable {Ω : Type*} [MeasurableSpace Ω]

/-- Invariance under every scalar of norm one, including real signs on restriction of scalars. -/
def SymmetricLaw (𝕜 : Type*) [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] [MeasurableSpace E] (μ : Measure Ω) (Z : Ω → E) : Prop :=
  ∀ a : 𝕜, ‖a‖ = 1 → IdentDistrib (fun ω ↦ a • Z ω) Z μ μ

/-- A law supported on the unit scalars and invariant under their multiplication. -/
def IsUnitLaw (ν : Measure 𝕜) : Prop :=
  (∀ᵐ z ∂ν, ‖z‖ = 1) ∧ SymmetricLaw 𝕜 ν id

/-- Real projections of the matching standard law have variance |a|² in ℝ and |a|²/2 in ℂ. -/
def IsStandardGaussianLaw (ν : Measure 𝕜) : Prop :=
  ∀ a : 𝕜, ν.map (fun z ↦ RCLike.re (a * z)) =
    gaussianReal 0 (‖a‖₊ ^ 2 / (1 + ‖(RCLike.I : 𝕜)‖₊))

/-- The symmetric sign law and Haar phase law are invariant probability laws on the unit scalars. -/
theorem unit_laws : IsUnitLaw TauCeti.Probability.rademacherMeasure ∧ IsUnitLaw phaseLaw := by
  sorry

/-- Both the real and circular Gaussian laws have the required real projections. -/
theorem gaussian_laws : IsStandardGaussianLaw (gaussianReal 0 1) ∧
    IsStandardGaussianLaw TauCeti.Probability.properComplexGaussianScalar := by
  sorry

/-- The first Fourier character pushes normalized Haar measure to a probability law. -/
theorem phaseLaw_probability : IsProbabilityMeasure phaseLaw := by
  exact (Measure.isProbabilityMeasure_map_iff
    (AddCircle.fourier (T := (1 : ℝ)) 1).continuous.measurable.aemeasurable).2 inferInstance

attribute [instance] phaseLaw_probability

/-- The finite sum of vectors xᵢ with scalar coefficients zᵢ. -/
def synthesis {ι : Type*} [Fintype ι] (x : ι → X) (z : ι → 𝕜) : X :=
  ∑ i, z i • x i

/-- The norm of a finite coefficient sum on the given joint realization. -/
def jointSumNorm {ι : Type*} [Fintype ι] (μ : Measure Ω) (a : ι → Ω → 𝕜)
    (p : ℝ≥0∞) (x : ι → X) : ℝ≥0∞ :=
  eLpNorm (fun ω ↦ synthesis x (fun i ↦ a i ω)) p μ

/-- The extended Lᵖ norm of the finite coefficient sum on its scalar product law. -/
def lawNorm {ι : Type*} [Fintype ι] (ν : Measure 𝕜) (p : ℝ≥0∞) (x : ι → X) : ℝ≥0∞ :=
  eLpNorm (synthesis x : (ι → 𝕜) → X) p (Measure.pi fun _ : ι ↦ ν)

/-- Independent coordinates with a common law give the product-model sum norm. -/
theorem lawNorm_of_independent {ι : Type*} [Fintype ι] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (a : ι → Ω → 𝕜)
    (ha : iIndepFun a μ) (hlaw : ∀ i, HasLaw (a i) ν μ) (p : ℝ≥0∞) (x : ι → X) :
    eLpNorm (fun ω ↦ ∑ i, a i ω • x i) p μ = lawNorm ν p x := by
  sorry

section Symmetry
variable [MeasurableSpace X] [BorelSpace X]

/-- The multiplier vector may have any law on unit scalars independent of the summand vector. -/
theorem randomize_joint {ι : Type*} [Fintype ι] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ι → Ω → X) (hZ : ∀ i, AEStronglyMeasurable (Z i) μ)
    (hi : iIndepFun Z μ) (hs : ∀ i, SymmetricLaw 𝕜 μ (Z i))
    (u : ι → Ω → 𝕜) (hu : ∀ i, AEMeasurable (u i) μ) (hunit : ∀ i, ∀ᵐ ω ∂μ, ‖u i ω‖ = 1)
    (hind : IndepFun (fun ω i ↦ u i ω) (fun ω i ↦ Z i ω) μ) :
    IdentDistrib (fun ω i ↦ u i ω • Z i ω) (fun ω i ↦ Z i ω) μ μ := by
  sorry

/-- A field-symmetric scalar has the law of its modulus times an independent Haar unit. -/
theorem polar_law (μ : Measure Ω) [IsProbabilityMeasure μ] (a : Ω → 𝕜)
    (ha : AEStronglyMeasurable a μ) (hs : SymmetricLaw 𝕜 μ a)
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hu : IsUnitLaw ν) :
    IdentDistrib (fun t : Ω × 𝕜 ↦ (‖a t.1‖ : 𝕜) * t.2) a (μ.prod ν) μ := by
  sorry

/-- Adding independent sign-symmetric noise cannot decrease an Lᵖ norm for p ≥ 1. -/
theorem delete_symmetric_noise (μ : Measure Ω) [IsProbabilityMeasure μ] (Y Z : Ω → X)
    (hY : AEStronglyMeasurable Y μ) (hZ : AEStronglyMeasurable Z μ) (hi : IndepFun Y Z μ)
    (hs : IdentDistrib (fun ω ↦ -Z ω) Z μ μ) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    eLpNorm Y p μ ≤ eLpNorm (fun ω ↦ Y ω + Z ω) p μ := by
  sorry

/-- The first coordinate can have an arbitrary distribution. -/
theorem contraction_except_one {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : Fin (n+1) → Ω → X) (p : ℝ≥0∞) (hp : 1 ≤ p)
    (hZ : ∀ i, AEStronglyMeasurable (Z i) μ) (hi : iIndepFun Z μ)
    (hs : ∀ i : Fin n, SymmetricLaw 𝕜 μ (Z i.succ))
    (a : Fin (n+1) → 𝕜) (ha : ∀ i, ‖a i‖ ≤ 1) :
    eLpNorm (fun ω ↦ ∑ i, a i • Z i ω) p μ ≤ eLpNorm (fun ω ↦ ∑ i, Z i ω) p μ := by
  sorry

/-- The π/2 complex contraction estimate allows one summand of arbitrary law. -/
theorem complex_contraction_except_one {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [MeasurableSpace E] [BorelSpace E] {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : Fin (n+1) → Ω → E) (p : ℝ≥0∞) (hp : 1 ≤ p) (hZ : ∀ i, AEStronglyMeasurable (Z i) μ)
    (hi : iIndepFun Z μ) (hs : ∀ i : Fin n, IdentDistrib (fun ω ↦ -Z i.succ ω) (Z i.succ) μ μ)
    (a : Fin (n+1) → ℂ) (ha : ∀ i, ‖a i‖ ≤ 1) :
    eLpNorm (fun ω ↦ ∑ i, a i • Z i ω) p μ ≤
      ENNReal.ofReal (Real.pi / 2) * eLpNorm (fun ω ↦ ∑ i, Z i ω) p μ := by
  sorry
end Symmetry

/-- Abel summation and Lévy's maximal inequality compare strict tails of a contracted sum. -/
theorem contraction_tail {n : ℕ} [MeasurableSpace X] [BorelSpace X]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : Fin n → Ω → X)
    (hZ : ∀ i, AEStronglyMeasurable (Z i) μ) (hi : iIndepFun Z μ)
    (hs : ∀ i, SymmetricLaw 𝕜 μ (Z i)) (a : Fin n → 𝕜) (ha : ∀ i, ‖a i‖ ≤ 1)
    (t : ℝ) (ht : 0 ≤ t) :
    μ {ω | t < ‖∑ i, a i • Z i ω‖} ≤ 2 * μ {ω | t < ‖∑ i, Z i ω‖} := by
  sorry

/-! ## 1.2 Riesz products and the Sidon constant -/

/-- Synthesis of a finite tuple with coefficients in a continuous scalar family. -/
def continuousFamilySum {K ι E : Type*} [TopologicalSpace K] [NormedAddCommGroup E] [NormedSpace ℂ E]
    (φ : ι → C(K, ℂ)) {n : ℕ} (k : Fin n → ι) (x : Fin n → E) (t : K) : E :=
  ∑ i, φ (k i) t • x i

/-- The trigonometric polynomial with frequencies k and vector coefficients x. -/
abbrev trigSum {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {n : ℕ}
    (k : Fin n → ℤ) (x : Fin n → E) (t : Torus) : E :=
  continuousFamilySum (AddCircle.fourier (T := 1)) k x t

/-- The coefficient ℓ¹ norm of a polynomial supported in Λ is bounded by C times its uniform norm. -/
def FamilySidonBound {K ι : Type*} [TopologicalSpace K] [CompactSpace K]
    (φ : ι → C(K, ℂ)) (Λ : Set ι) (C : ℝ≥0) : Prop :=
  ∀ (n : ℕ) (k : Fin n → ι), Function.Injective k → (∀ i, k i ∈ Λ) → ∀ a : Fin n → ℂ,
    ∑ i, ‖a i‖₊ ≤ C * ‖∑ i, a i • φ (k i)‖₊

/-- The Sidon bound for the integer characters of the circle. -/
abbrev SidonBound (Λ : Set ℤ) (C : ℝ≥0) : Prop :=
  FamilySidonBound (AddCircle.fourier (T := 1)) Λ C

/-- A subset of integer frequencies inherits the same Sidon bound. -/
theorem SidonBound.mono {Λ Γ : Set ℤ} {C : ℝ≥0} (h : SidonBound Γ C) (hΛ : Λ ⊆ Γ) :
    SidonBound Λ C :=
  fun n k hk hmem ↦ h n k hk (fun i ↦ hΛ (hmem i))

/-- On a compact Hausdorff space, Sidon interpolation uses only the continuity of the scalar functions. -/
theorem familySidon_iff_interpolates {K ι : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [MeasurableSpace K] [BorelSpace K] (φ : ι → C(K, ℂ)) (Λ : Set ι) (C : ℝ≥0) :
    FamilySidonBound φ Λ C ↔ ∀ u : Λ → ℂ, (∀ i, ‖u i‖ ≤ 1) → ∃ μ : VectorMeasure K ℂ,
      μ.variation.Regular ∧ μ.variation univ ≤ C ∧ ∀ i : Λ,
        (∫ᵛ t, φ i.val t ∂[ContinuousLinearMap.mul ℝ ℂ; μ]) = u i := by
  sorry

/-- The circle Sidon bound is equivalent to interpolation by measures of bounded total variation. -/
theorem sidon_iff_interpolates (Λ : Set ℤ) (C : ℝ≥0) :
    SidonBound Λ C ↔ ∀ u : Λ → ℂ, (∀ i, ‖u i‖ ≤ 1) → ∃ μ : VectorMeasure Torus ℂ,
      μ.variation.Regular ∧ μ.variation univ ≤ C ∧ ∀ i : Λ,
        (∫ᵛ t, AddCircle.fourier i.val t ∂[ContinuousLinearMap.mul ℝ ℂ; μ]) = u i := by
  exact familySidon_iff_interpolates (AddCircle.fourier (T := 1)) Λ C

/-- The finite Riesz product with positive frequencies and prescribed phases. -/
def rieszProduct {n : ℕ} (k : Fin n → ℕ) (u : Fin n → Circle) (t : Torus) : ℂ :=
  ∏ i, (1 + (((u i : ℂ) * AddCircle.fourier (k i : ℤ) t).re : ℂ))

/-- A large ratio gap isolates the selected frequencies and localizes the remaining spectrum. -/
theorem rieszProduct_spectrum {n : ℕ} (k : Fin n → ℕ) (u : Fin n → Circle)
    {A B : ℝ} (hA : 1 < A) (hB : max 3 ((2*A-1)/(A-1)) ≤ B)
    (hpos : ∀ i, 0 < k i) (hgap : ∀ i j : Fin n, j.val = i.val+1 → B * k i ≤ k j) :
    let R := rieszProduct k u
    AddCircle.fourierCoeff R 0 = 1 ∧
    (∀ i, AddCircle.fourierCoeff R (k i) = (u i : ℂ)/2 ∧
      AddCircle.fourierCoeff R (-(k i : ℤ)) = conj (u i : ℂ)/2) ∧
    ∀ m : ℤ, m ≠ 0 → AddCircle.fourierCoeff R m ≠ 0 →
      ∃ i, (k i : ℝ)/A < |(m : ℝ)| ∧ |(m : ℝ)| < A * k i := by
  sorry

/-- Splitting a lacunary sequence into r sufficiently sparse subsequences gives Sidon bound 2r. -/
theorem lacunary_sidon (k : ℕ → ℕ) {A : ℝ} (hA : 1 < A) (hpos : ∀ j, 0 < k j)
    (hk : ∀ j, A * (k j : ℝ) ≤ k (j+1)) (r : ℕ) (hr : 0 < r)
    (hgap : max 3 ((2*A-1)/(A-1)) ≤ A^r) :
    SidonBound (range (fun j ↦ (k j : ℤ))) (2*r) := by
  sorry

/-- The powers of two admit Sidon bound four. -/
theorem dyadic_sidon : SidonBound (range (fun j : ℕ ↦ ((2 ^ j : ℕ) : ℤ))) 4 := by
  have hgap (j : ℕ) : (2 : ℝ) * ((2 ^ j : ℕ) : ℝ) ≤ ((2 ^ (j+1) : ℕ) : ℝ) := by
    norm_num [pow_succ, mul_comm]
  convert lacunary_sidon (fun j ↦ 2^j) (A := 2) (by norm_num) (fun j ↦ by positivity)
    hgap 2 (by decide) (by norm_num) using 1
  norm_num

/-! ## 1.3 Pisier’s comparison -/

/-- On a compact abelian group, translation of continuous characters gives both norm comparisons. -/
theorem character_sidon_comparison {G ι E : Type*} [AddCommGroup G] [TopologicalSpace G]
    [IsTopologicalAddGroup G] [CompactSpace G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
    [NormedAddCommGroup E] [NormedSpace ℂ E] (m : Measure G) [m.IsAddHaarMeasure] [IsProbabilityMeasure m]
    (χ : ι → C(G, ℂ)) (hunit : ∀ i t, ‖χ i t‖ = 1) (hmul : ∀ i s t, χ i (s + t) = χ i s * χ i t)
    {Λ : Set ι} {C : ℝ≥0} (hC : FamilySidonBound χ Λ C) {n : ℕ} (k : Fin n → ι)
    (hi : Function.Injective k) (hk : ∀ i, k i ∈ Λ) (x : Fin n → E) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    let T := eLpNorm (continuousFamilySum χ k x) p m
    lawNorm phaseLaw p x ≤ C * T ∧ T ≤ C * lawNorm phaseLaw p x := by
  sorry

/-- Integer frequencies on the circle specialize the compact-group comparison. -/
theorem pisier_sidon {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {Λ : Set ℤ} {C : ℝ≥0} (hC : SidonBound Λ C) {n : ℕ} (k : Fin n → ℤ)
    (hi : Function.Injective k) (hk : ∀ i, k i ∈ Λ) (x : Fin n → E) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    let T := eLpNorm (trigSum k x) p AddCircle.haarAddCircle
    lawNorm phaseLaw p x ≤ C * T ∧ T ≤ C * lawNorm phaseLaw p x := by
  apply character_sidon_comparison AddCircle.haarAddCircle (AddCircle.fourier (T := 1)) ?_ ?_ hC k hi hk x p hp
  · intro i t
    exact Circle.norm_coe _
  · intro i s t
    simp only [AddCircle.fourier_apply, zsmul_add, AddCircle.toCircle_add, Circle.coe_mul]

/-! ## 2.1 Comparing signs, phases and Gaussians -/

/-- Each coordinate retains its own mean modulus and its own almost sure upper bound. -/
theorem compare_moduli {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : Fin n → Ω → 𝕜) (hi : iIndepFun a μ) (hs : ∀ i, SymmetricLaw 𝕜 μ (a i))
    (p : ℝ≥0∞) (hp : 1 ≤ p) (ha : ∀ i, MemLp (a i) p μ)
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hu : IsUnitLaw ν) (x : Fin n → X)
    (m M : Fin n → ℝ≥0) (hm : ∀ i, (m i : ℝ) ≤ ∫ ω, ‖a i ω‖ ∂μ) :
    lawNorm ν p (fun i ↦ ((m i : ℝ) : 𝕜) • x i) ≤ jointSumNorm μ a p x ∧
    ((∀ i, ∀ᵐ ω ∂μ, ‖a i ω‖ ≤ M i) →
      jointSumNorm μ a p x ≤ lawNorm ν p (fun i ↦ ((M i : ℝ) : 𝕜) • x i)) := by
  sorry

section Mixed
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {n : ℕ}

/-- Real signs and circular phases compare in both directions with the factor π/2. -/
theorem signs_phases (p : ℝ≥0∞) (hp : 1 ≤ p) (x : Fin n → E) :
    let R := lawNorm TauCeti.Probability.rademacherMeasure p x
    let U := lawNorm phaseLaw p x
    ENNReal.ofReal (2 / Real.pi) * R ≤ U ∧ U ≤ ENNReal.ofReal (Real.pi / 2) * R := by
  sorry

/-- Replacing real Gaussians by circular ones changes finite Lᵖ norms by at most √2. -/
theorem real_complex_gaussian (p : ℝ≥0∞) (hp : 1 ≤ p) (hf : p ≠ ∞) (x : Fin n → E) :
    let G := lawNorm (gaussianReal 0 1) p x
    let Γ := lawNorm TauCeti.Probability.properComplexGaussianScalar p x
    G ≤ ENNReal.ofReal (Real.sqrt 2) * Γ ∧ Γ ≤ ENNReal.ofReal (Real.sqrt 2) * G := by
  sorry
end Mixed

/-- Best universal lower and upper multipliers relative to real signs.
At infinity the lower multiplier is the essential supremum of the radius. -/
theorem circular_vs_signs (ν : Measure ℂ) [IsProbabilityMeasure ν] (hν : SymmetricLaw ℂ ν id)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (hmem : MemLp (id : ℂ → ℂ) p ν) (c C : ℝ≥0) :
    let M := eLpNorm (id : ℂ → ℂ) ∞ ν
    let m := ∫ z, ‖z‖ ∂ν
    ((∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] (n : ℕ) (x : Fin n → E),
      c * lawNorm TauCeti.Probability.rademacherMeasure p x ≤ lawNorm ν p x) ↔
        (c : ℝ≥0∞) ≤ if p = ∞ then M else ENNReal.ofReal (2 * m / Real.pi)) ∧
    ((∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] (n : ℕ) (x : Fin n → E),
      lawNorm ν p x ≤ C * lawNorm TauCeti.Probability.rademacherMeasure p x) ↔
        ENNReal.ofReal (Real.pi / 2) * M ≤ C) := by
  sorry

/-- At infinity a bounded circular law gives the phase norm times the essential supremum of its radius. -/
theorem circular_sup {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (ν : Measure ℂ) [IsProbabilityMeasure ν] (hν : SymmetricLaw ℂ ν id)
    (hb : MemLp (id : ℂ → ℂ) ∞ ν) {n : ℕ} (x : Fin n → E) :
    lawNorm ν ∞ x = eLpNorm (id : ℂ → ℂ) ∞ ν * lawNorm phaseLaw ∞ x := by
  sorry

/-- Both real-to-circular Gaussian comparison constants are optimal at each fixed exponent. -/
theorem gaussian_comparison_optimal (p : ℝ≥0∞) (hp : 1 ≤ p) (hf : p ≠ ∞) (c C : ℝ≥0) :
    let g := gaussianReal 0 1
    let γ := TauCeti.Probability.properComplexGaussianScalar
    ((∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] (n : ℕ) (x : Fin n → E),
      c * lawNorm g p x ≤ lawNorm γ p x) ↔ (c : ℝ) ≤ (Real.sqrt 2)⁻¹) ∧
    ((∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] (n : ℕ) (x : Fin n → E),
      lawNorm γ p x ≤ C * lawNorm g p x) ↔ Real.sqrt 2 ≤ (C : ℝ)) := by
  sorry

/-- For matching signs or phases, the scalar essential supremum is the ℓ¹ norm. -/
theorem scalar_unit_sup {n : ℕ} (u : Measure 𝕜) [IsProbabilityMeasure u]
    (hu : IsUnitLaw u) (x : Fin n → 𝕜) :
    lawNorm u ∞ x = ∑ i, (‖x i‖₊ : ℝ≥0∞) := by
  sorry

/-! ## 2.2 Gaussian covariance domination -/

/-- Orthogonal or unitary changes of coordinates preserve the joint standard Gaussian law. -/
theorem gaussian_isometry_law {n : ℕ} (g : Measure 𝕜) [IsProbabilityMeasure g]
    (hg : IsStandardGaussianLaw g)
    (U : EuclideanSpace 𝕜 (Fin n) ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 (Fin n)) :
    let P := Measure.pi fun _ : Fin n ↦ g
    IdentDistrib (fun z : Fin n → 𝕜 ↦ fun i ↦ U (WithLp.toLp 2 z) i) id P P := by
  sorry

/-- The larger Gaussian covariance assigns less mass to each symmetric convex Borel set. -/
theorem gaussian_covariance_set [MeasurableSpace X] [BorelSpace X] {m n : ℕ}
    (g : Measure 𝕜) [IsProbabilityMeasure g] (hg : IsStandardGaussianLaw g)
    (x : Fin m → X) (y : Fin n → X)
    (h : ∀ f : StrongDual 𝕜 X, ∑ i, ‖f (x i)‖ ^ 2 ≤ ∑ j, ‖f (y j)‖ ^ 2)
    [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X] (C : Set X) (hC : MeasurableSet C)
    (hconv : Convex ℝ C) (hsym : ∀ z ∈ C, -z ∈ C) :
    (Measure.pi fun _ : Fin n ↦ g) (synthesis y ⁻¹' C) ≤
      (Measure.pi fun _ : Fin m ↦ g) (synthesis x ⁻¹' C) := by
  sorry

/-- Comparing probabilities of norm balls controls every positive finite Gaussian moment. -/
theorem gaussian_covariance {m n : ℕ} (g : Measure 𝕜) [IsProbabilityMeasure g]
    (hg : IsStandardGaussianLaw g) (p : ℝ≥0∞) (hp : 0 < p) (hf : p ≠ ∞)
    (x : Fin m → X) (y : Fin n → X)
    (h : ∀ f : StrongDual 𝕜 X, ∑ i, ‖f (x i)‖ ^ 2 ≤ ∑ j, ‖f (y j)‖ ^ 2) :
    lawNorm g p x ≤ lawNorm g p y := by
  sorry

/-- The Hilbert operator norm bounds the effect of a matrix on Gaussian sum norms. -/
theorem gaussian_matrix {m n : ℕ} (g : Measure 𝕜) [IsProbabilityMeasure g]
    (hg : IsStandardGaussianLaw g) (p : ℝ≥0∞) (hp : 0 < p) (hf : p ≠ ∞)
    (A : EuclideanSpace 𝕜 (Fin n) →L[𝕜] EuclideanSpace 𝕜 (Fin m)) (x : Fin n → X) :
    lawNorm g p (fun i ↦ ∑ j, A (EuclideanSpace.single j 1) i • x j) ≤ ‖A‖₊ * lawNorm g p x := by
  sorry

open scoped MatrixOrder Matrix.Norms.L2Operator in
/-- A contraction intertwines the positive square roots of its two defect operators. -/
theorem defect_sqrt_intertwines {m n : ℕ} (T : Matrix (Fin m) (Fin n) 𝕜) (hT : ‖T‖ ≤ 1) :
    T * CFC.sqrt (1 - T.conjTranspose * T) = CFC.sqrt (1 - T * T.conjTranspose) * T := by
  sorry

/-- A reusable specialization of the native real comparison theorem. -/
theorem real_gaussian_covariance_eq {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {m n : ℕ} (x : Fin m → E) (y : Fin n → E)
    (h : ∀ f : StrongDual ℝ E, ∑ i, |f (x i)| ^ 2 = ∑ j, |f (y j)| ^ 2) :
    TauCeti.gaussianSecondMoment x = TauCeti.gaussianSecondMoment y :=
  le_antisymm (TauCeti.gaussianSecondMoment_le_of_weakTwo_le x y fun f ↦ (h f).le)
    (TauCeti.gaussianSecondMoment_le_of_weakTwo_le y x fun f ↦ (h f).ge)

/-! ## 2.3 The cube and the circle -/

/-- The p-th moment norm of x plus an independent fair sign times y for p > 0. -/
def twoPointMoment {E : Type*} [NormedAddCommGroup E] (p : ℝ) (x y : E) : ℝ :=
  ((‖x+y‖ ^ p + ‖x-y‖ ^ p) / 2) ^ (1 / p)

/-- The sharp two-point norm inequality is equivalent to the two scalar conditions on its radius. -/
theorem bonami_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
    {p q ρ : ℝ} (hp : 1 ≤ p) (hq : p ≤ q) (hρ : 0 ≤ ρ) :
    (∀ x y : E, twoPointMoment q x (ρ • y) ≤ twoPointMoment p x y) ↔
      ρ ≤ 1 ∧ ρ ^ 2 * (q-1) ≤ p-1 := by
  sorry

/-- The scalar noise kernel averages a vector-valued function on the finite Boolean cube. -/
def cubeNoise {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}
    (ρ : ℝ) (f : (Fin n → ZMod 2) → E) (s : Fin n → ZMod 2) : E :=
  ∑ t, TauCeti.noiseKernel ρ s t • f t

/-- Scalar noise applied to the pointwise norm dominates vector-valued cube noise. -/
theorem norm_cubeNoise_le {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}
    {ρ : ℝ} (hρ : |ρ| ≤ 1) (f : (Fin n → ZMod 2) → E) (s : Fin n → ZMod 2) :
    ‖cubeNoise ρ f s‖ ≤ TauCeti.noise ρ (fun t ↦ ‖f t‖) s := by
  rw [cubeNoise, TauCeti.noise_def]
  refine (norm_sum_le _ _).trans_eq ?_
  simp only [norm_smul, Real.norm_eq_abs, abs_of_nonneg (TauCeti.noiseKernel_nonneg hρ _ _)]

/-- The scalar noise threshold is also necessary and sufficient on a nonzero normed target. -/
theorem cube_hypercontractive_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Nontrivial E] {n : ℕ} (hn : 0 < n) {p q ρ : ℝ} (hp : 1 ≤ p) (hq : p ≤ q)
    (hρ : ρ ∈ Icc 0 1) :
    (∀ f : (Fin n → ZMod 2) → E,
      TauCeti.cubeNorm q (fun t ↦ ‖cubeNoise ρ f t‖) ≤ TauCeti.cubeNorm p (fun t ↦ ‖f t‖)) ↔
      ρ ^ 2 * (q-1) ≤ p-1 := by
  sorry

/-- Weissler's circle entropy bound for the Poisson generator with Fourier symbol |n|. -/
theorem poisson_logSobolev (v : Torus → ℝ) (hv : MemLp v 2 AddCircle.haarAddCircle)
    (hpos : ∀ᵐ t ∂AddCircle.haarAddCircle, 0 ≤ v t)
    (henergy : Summable (fun n : ℤ ↦ |(n : ℝ)| * ‖AddCircle.fourierCoeff (fun t ↦ (v t : ℂ)) n‖ ^ 2)) :
    let P : Measure Torus := AddCircle.haarAddCircle
    let mass := ∫ t, v t ^ 2 ∂P
    Integrable (fun t ↦ v t ^ 2 * Real.log (v t ^ 2)) P ∧
      (∫ t, v t ^ 2 * Real.log (v t ^ 2) ∂P) - mass * Real.log mass ≤
        2 * ∑' n : ℤ, |(n : ℝ)| * ‖AddCircle.fourierCoeff (fun t ↦ (v t : ℂ)) n‖ ^ 2 := by
  sorry

/-- The Poisson integral in the open disk, with its identity boundary operator at radius one. -/
def poissonDilation {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (ρ : ℝ) (f : Torus → E) (t : Torus) : E :=
  if ρ = 1 then f t else
    ∫ s : Torus, poissonKernel 0 ((ρ : ℂ) * AddCircle.fourier 1 t) (AddCircle.fourier 1 s) • f s
      ∂AddCircle.haarAddCircle

/-- Positivity and a real-line test give the sharp Poisson threshold on each nonzero Banach space. -/
theorem poisson_hypercontractive_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [Nontrivial E] {p q ρ : ℝ} (hp : 1 ≤ p) (hq : p ≤ q) (hρ : ρ ∈ Icc 0 1) :
    (∀ f : Torus → E, MemLp f (ENNReal.ofReal p) AddCircle.haarAddCircle →
      MemLp (poissonDilation ρ f) (ENNReal.ofReal q) AddCircle.haarAddCircle ∧
      eLpNorm (poissonDilation ρ f) (ENNReal.ofReal q) AddCircle.haarAddCircle ≤
        eLpNorm f (ENNReal.ofReal p) AddCircle.haarAddCircle) ↔ ρ ^ 2 * (q-1) ≤ p-1 := by
  sorry

/-- Testing an affine function on one complex line makes the dilation radius necessary. -/
theorem phase_affine_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [Nontrivial E]
    {p q ρ : ℝ} (hp : 0 < p) (hpq : p ≤ q) (hρ : 0 ≤ ρ) :
    (∀ x y : E, eLpNorm (fun z : ℂ ↦ x + ((ρ : ℂ) * z) • y) (ENNReal.ofReal q) phaseLaw ≤
      eLpNorm (fun z : ℂ ↦ x + z • y) (ENNReal.ofReal p) phaseLaw) ↔ ρ ^ 2 * q ≤ p := by
  sorry

/-- The one-variable affine phase estimate holds for every pair of positive exponents p < q. -/
theorem phase_affine {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {p q ρ : ℝ} (hp : 0 < p) (hq : p < q) (hρ : ρ ∈ Icc 0 (Real.sqrt (p/q))) (x y : E) :
    eLpNorm (fun z : ℂ ↦ x + ((ρ : ℂ) * z) • y) (ENNReal.ofReal q) phaseLaw ≤
      eLpNorm (fun z : ℂ ↦ x + z • y) (ENNReal.ofReal p) phaseLaw := by
  by_cases hn : Nontrivial E
  · let := hn
    have hq0 := hp.trans hq
    have hsq := sq_le_sq' ((neg_nonpos.mpr (Real.sqrt_nonneg _)).trans hρ.1) hρ.2
    rw [Real.sq_sqrt (div_nonneg hp.le hq0.le)] at hsq
    exact ((phase_affine_iff (E := E) hp hq.le hρ.1).2 ((le_div_iff₀ hq0).mp hsq)) x y
  · have : Subsingleton E := not_nontrivial_iff_subsingleton.mp hn
    simp [Subsingleton.elim x (0 : E), Subsingleton.elim y (0 : E)]

/-- Independent Haar phases have moment comparison factor √(q/p) for 0 < p ≤ q. -/
theorem phase_moment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {n : ℕ}
    {p q : ℝ} (hp : 0 < p) (hq : p ≤ q) (x : Fin n → E) :
    lawNorm phaseLaw (ENNReal.ofReal q) x ≤
      ENNReal.ofReal (Real.sqrt (q/p)) * lawNorm phaseLaw (ENNReal.ofReal p) x := by
  sorry

/-! ## 2.4 Moment comparison and Gaussian limits -/

/-- Cube hypercontractivity bounds moments of real-sign sums for 1 < p ≤ q. -/
theorem sign_moment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}
    {p q : ℝ} (hp : 1 < p) (hq : p ≤ q) (x : Fin n → E) :
    TauCeti.rademacherMoment q x ≤ Real.sqrt ((q-1)/(p-1)) * TauCeti.rademacherMoment p x := by
  sorry

/-- Two equal vectors attain the optimal sign moment ratio throughout this exponent range. -/
theorem sign_moment_sharp_low {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}
    {p q : ℝ} (hp : 0 < p) (hp1 : p ≤ 1) (hpq : p ≤ q) (hq2 : q ≤ 2) (x : Fin n → E) :
    TauCeti.rademacherMoment q x ≤ (2 : ℝ) ^ (1 / p - 1 / q) * TauCeti.rademacherMoment p x := by
  sorry

/-- The fourth power of the sign fourth-moment norm is at most three times that of its second-moment norm. -/
theorem sign_moment_four_two {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}
    (x : Fin n → E) :
    TauCeti.rademacherMoment 4 x ^ 4 ≤ 3 * TauCeti.rademacherMoment 2 x ^ 4 := by
  sorry

/-- Every finite tuple lies in a finite-dimensional span, realizable in the first universe. -/
def bestSignConstant (q p : ℝ) : ℝ≥0 :=
  sInf {c : ℝ≥0 | ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (n : ℕ) (x : Fin n → E),
    TauCeti.rademacherMoment q x ≤ c * TauCeti.rademacherMoment p x}

/-- The two equal vectors witness the best low-exponent sign constants. -/
theorem bestSignConstant_low_eq {p q : ℝ} (hp : 0 < p) (hp1 : p ≤ 1) (hpq : p ≤ q) (hq2 : q ≤ 2) :
    (bestSignConstant q p : ℝ) = (2 : ℝ) ^ (1 / p - 1 / q) := by
  sorry

/-- Equal normalized coefficients of increasing length witness the sharp fourth moment. -/
theorem bestSignConstant_four_two : (bestSignConstant 4 2 : ℝ) ^ 4 = 3 := by
  sorry

/-- The hypercontractive sign bound is asymptotically sharp as the lower exponent diverges. -/
theorem bestSignConstant_asymptotic (p q : ℕ → ℝ) (hp : Tendsto p atTop atTop)
    (hpq : ∀ j, p j ≤ q j) :
    Tendsto (fun j ↦ Real.sqrt ((p j-1)/(q j-1)) * (bestSignConstant (q j) (p j) : ℝ))
      atTop (𝓝 1) := by
  sorry

/-- Normalized independent blocks of signs or phases recover every positive finite Gaussian
moment. -/
theorem block_moment_limit {n : ℕ} (u g : Measure 𝕜) [IsProbabilityMeasure u]
    [IsProbabilityMeasure g] (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    (p : ℝ≥0∞) (hp : 0 < p) (hf : p ≠ ∞) (x : Fin n → X) :
    Tendsto (fun k : ℕ ↦ lawNorm u p (fun ij : Fin n × Fin (k+1) ↦
      (((Real.sqrt (k+1 : ℝ))⁻¹ : ℝ) : 𝕜) • x ij.1)) atTop (𝓝 (lawNorm g p x)) := by
  sorry

/-- A unit-law moment bound in a fixed space transfers with its constant to the matching Gaussian law. -/
theorem gaussian_moment_transfer (u g : Measure 𝕜) [IsProbabilityMeasure u] [IsProbabilityMeasure g]
    (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) {p q : ℝ≥0∞}
    (hp : 0 < p) (hpq : p ≤ q) (hq : q ≠ ∞) (K : ℝ≥0)
    (hK : ∀ n (x : Fin n → X), lawNorm u q x ≤ K * lawNorm u p x) :
    ∀ n (x : Fin n → X), lawNorm g q x ≤ K * lawNorm g p x := by
  sorry

/-- A single finite comparison constant works for every space over the given scalar field. -/
theorem gaussian_moment_bound (p q : ℝ≥0∞) (hp : 0 < p) (hpq : p ≤ q) (hq : q ≠ ∞) :
    ∃ K : ℝ≥0, ∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
      (g : Measure 𝕜) [IsProbabilityMeasure g], IsStandardGaussianLaw g →
      ∀ (n : ℕ) (x : Fin n → E), lawNorm g q x ≤ K * lawNorm g p x := by
  sorry

/-- A symmetric convex set has at least the inradius times perimeter product
of a strip of the same standard Gaussian mass. -/
theorem gaussian_width_perimeter {n : ℕ} (C : Set (EuclideanSpace ℝ (Fin n)))
    (hc : IsClosed C) (hv : Convex ℝ C) (hs : ∀ z ∈ C, -z ∈ C) (a : ℝ) (ha : 0 < a) :
    let μ := stdGaussian (EuclideanSpace ℝ (Fin n))
    μ C = gaussianReal 0 1 (Icc (-a) a) →
      ∃ w d : ℝ, 0 < w ∧ IsGreatest {r : ℝ | Metric.closedBall 0 r ⊆ C} w ∧
        Tendsto (fun h : ℝ ↦ ((μ (Metric.cthickening h C)).toReal - (μ C).toReal) / h)
          (𝓝[>] (0 : ℝ)) (𝓝 d) ∧
        Real.sqrt (2 / Real.pi) * a * Real.exp (-(a ^ 2) / 2) ≤ w * d := by
  sorry

/-- The Gaussian S-inequality compares dilates of a symmetric convex body and an equal-mass strip. -/
theorem gaussian_strip_dilation {n : ℕ} (C : Set (EuclideanSpace ℝ (Fin n)))
    (hc : IsClosed C) (hv : Convex ℝ C) (hs : ∀ z ∈ C, -z ∈ C)
    (f : StrongDual ℝ (EuclideanSpace ℝ (Fin n))) :
    let μ := stdGaussian (EuclideanSpace ℝ (Fin n))
    let strip := {z | |f z| ≤ 1}
    μ C = μ strip →
      (∀ t : ℝ, 1 ≤ t → μ ((fun z ↦ t • z) '' strip) ≤ μ ((fun z ↦ t • z) '' C)) ∧
      (∀ t ∈ Ioo (0 : ℝ) 1, μ ((fun z ↦ t • z) '' C) ≤ μ ((fun z ↦ t • z) '' strip)) := by
  sorry

/-- For real standard Gaussians the optimal positive-moment ratio is attained on one real line. -/
theorem real_gaussian_moment_sharp {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {n : ℕ} (x : Fin n → E) {p q : ℝ≥0∞} (hp : 0 < p) (hpq : p ≤ q) (hq : q ≠ ∞) :
    let g := gaussianReal 0 1
    eLpNorm (id : ℝ → ℝ) p g * lawNorm g q x ≤
      eLpNorm (id : ℝ → ℝ) q g * lawNorm g p x := by
  sorry

/-- An admissible moment ratio on a fixed space, including ratios at different outer exponents. -/
def MomentBound (ν : Measure 𝕜) (E : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (q p : ℝ≥0∞) (K : ℝ≥0) : Prop :=
  ∀ n (x : Fin n → E), lawNorm ν q x ≤ K * lawNorm ν p x

/-- Moment multipliers of X are preserved in an Lˢ space with nonzero scalar part. -/
theorem momentBound_bochner_iff
    {A : Type*} [MeasurableSpace A] (μ : Measure A) (ν : Measure 𝕜) [IsProbabilityMeasure ν]
    {p s q : ℝ≥0∞} [Fact (1 ≤ s)] [Nontrivial (Lp 𝕜 s μ)] (hp : 0 < p) (hps : p ≤ s)
    (hsq : s ≤ q) (hq : q ≠ ∞) (hν : MemLp (id : 𝕜 → 𝕜) q ν) (K : ℝ≥0) :
    MomentBound ν (Lp X s μ) q p K ↔ MomentBound ν X q p K := by
  sorry

/-- A nonzero inner-product space and its scalar field admit the same moment multipliers for a given law. -/
theorem momentBound_innerProduct_iff
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [Nontrivial H]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] {p q : ℝ≥0∞} (hp : 0 < p) (hpq : p ≤ q)
    (hq : q ≠ ∞) (hν : MemLp (id : 𝕜 → 𝕜) q ν) (K : ℝ≥0) :
    MomentBound ν H q p K ↔ MomentBound ν 𝕜 q p K := by
  sorry

/-- A nonzero real normed space has exactly the same admissible Gaussian moment constants as one scalar. -/
theorem real_gaussian_moment_bound_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Nontrivial E] {p q : ℝ≥0∞} (hp : 0 < p) (hpq : p ≤ q) (hq : q ≠ ∞) (K : ℝ≥0) :
    let g := gaussianReal 0 1
    MomentBound g E q p K ↔ eLpNorm (id : ℝ → ℝ) q g ≤ K * eLpNorm (id : ℝ → ℝ) p g := by
  sorry

/-! ## 3.1 Exponential and small-probability estimates -/

/-- A geometric series bounds the exponential square moment in terms of the second moment. -/
theorem exponential_square_bound {n : ℕ} (ν : Measure 𝕜) [IsProbabilityMeasure ν]
    (hν : IsUnitLaw ν ∨ IsStandardGaussianLaw ν) (x : Fin n → X) {δ : ℝ} (hδ : 0 ≤ δ)
    (hsmall : 2 * Real.exp 1 * δ * (lawNorm ν 2 x).toReal ^ 2 < 1) :
    let P := Measure.pi fun _ : Fin n ↦ ν
    let F := fun z : Fin n → 𝕜 ↦ Real.exp (δ * ‖synthesis x z‖ ^ 2)
    Integrable F P ∧ ∫ z, F z ∂P ≤ (1 - 2 * Real.exp 1 * δ * (lawNorm ν 2 x).toReal ^ 2)⁻¹ := by
  sorry

/-- Haar phases satisfy the sharper exponential estimate obtained from their positive moment ratio. -/
theorem phase_exponential_square_bound {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {n : ℕ} (x : Fin n → E) {δ : ℝ} (hδ : 0 ≤ δ)
    (hsmall : Real.exp 1 * δ * (lawNorm phaseLaw 2 x).toReal ^ 2 < 1) :
    let P := Measure.pi fun _ : Fin n ↦ phaseLaw
    let F := fun z : Fin n → ℂ ↦ Real.exp (δ * ‖synthesis x z‖ ^ 2)
    Integrable F P ∧ ∫ z, F z ∂P ≤ (1 - Real.exp 1 * δ * (lawNorm phaseLaw 2 x).toReal ^ 2)⁻¹ := by
  sorry

/-- The Laplace transform for a single real Gaussian bounds every finite Gaussian sum of the same second moment. -/
theorem gaussian_exponential_square_sharp {n : ℕ} (g : Measure 𝕜) [IsProbabilityMeasure g]
    (hg : IsStandardGaussianLaw g) (x : Fin n → X) {δ : ℝ} (hδ : 0 ≤ δ)
    (hsmall : 2 * δ * (lawNorm g 2 x).toReal ^ 2 < 1) :
    let P := Measure.pi fun _ : Fin n ↦ g
    let F := fun z : Fin n → 𝕜 ↦ Real.exp (δ * ‖synthesis x z‖ ^ 2)
    Integrable F P ∧ ∫ z, F z ∂P ≤ (Real.sqrt (1 - 2 * δ * (lawNorm g 2 x).toReal ^ 2))⁻¹ := by
  sorry

/-- A strict probability tail and a doubled-moment bound control the smaller moment. -/
theorem small_tail_moment {E : Type*} [NormedAddCommGroup E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : Ω → E) {q K d η : ℝ} (hq : 0 < q) (hK : 1 ≤ K) (hd : 0 < d) (hη : 0 ≤ η)
    (hZ : MemLp Z (ENNReal.ofReal (2*q)) μ)
    (hKK : (eLpNorm Z (ENNReal.ofReal (2*q)) μ).toReal ≤ K * (eLpNorm Z (ENNReal.ofReal q) μ).toReal)
    (htail : μ.real {ω | d < ‖Z ω‖} ≤ η) (hsmall : K ^ q * Real.sqrt η < 1) :
    (eLpNorm Z (ENNReal.ofReal q) μ).toReal ≤ d / (1 - K ^ q * Real.sqrt η) ^ (1/q) := by
  sorry

/-! ## 3.2 Tightness and the Itô–Nisio theorem -/

/-- The sum of the first n random variables, starting at index zero. -/
def partialSum {E : Type*} [AddCommMonoid E] (Z : ℕ → Ω → E) (n : ℕ) (ω : Ω) : E :=
  ∑ i ∈ Finset.range n, Z i ω

section Convergence
variable {E : Type*} [NormedAddCommGroup E] [MeasurableSpace E] [BorelSpace E]

/-- An a.e. strongly measurable map into a complete metric space has tight law under a
finite measure. -/
theorem tight_law {Y : Type*} [MetricSpace Y] [CompleteSpace Y] [MeasurableSpace Y]
    [BorelSpace Y] (μ : Measure Ω) [IsFiniteMeasure μ]
    (Z : Ω → Y) (hZ : AEStronglyMeasurable Z μ) : IsTightMeasureSet {μ.map Z} := by
  sorry

/-- Uniformly tight laws on one probability space give uniformly tight pairwise differences. -/
theorem tight_differences {ι : Type*} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ι → Ω → E) (hZ : ∀ i, AEStronglyMeasurable (Z i) μ)
    (ht : IsTightMeasureSet (range (fun i ↦ μ.map (Z i)))) :
    IsTightMeasureSet (range (fun ij : ι × ι ↦ μ.map (fun ω ↦ Z ij.1 ω - Z ij.2 ω))) := by
  sorry

/-- Testing each functional against one specified vector limit detects almost sure norm convergence. -/
theorem ito_nisio [NormedSpace ℝ E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ℕ → Ω → E) (hZ : ∀ j, AEStronglyMeasurable (Z j) μ) (hi : iIndepFun Z μ)
    (hs : ∀ j, IdentDistrib (fun ω ↦ -Z j ω) (Z j) μ μ) (S : Ω → E) (hS : AEStronglyMeasurable S μ) :
    let s := partialSum Z
    let normAE := ∀ᵐ ω ∂μ, Tendsto (fun n ↦ s n ω) atTop (𝓝 (S ω))
    (normAE ↔ TendstoInMeasure μ s atTop S) ∧
    (normAE ↔ ∀ f : StrongDual ℝ E, ∀ᵐ ω ∂μ,
      Tendsto (fun n ↦ f (s n ω)) atTop (𝓝 (f (S ω)))) ∧
    (normAE ↔ ∀ f : StrongDual ℝ E, TendstoInMeasure μ (fun n ω ↦ f (s n ω)) atTop (f ∘ S)) := by
  sorry

/-- Weak convergence of the partial-sum laws produces an almost sure limit on the original space. -/
theorem ito_nisio_of_tendstoInDistribution [NormedSpace ℝ E] [CompleteSpace E]
    {Ω' : Type*} [MeasurableSpace Ω'] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (P : Measure Ω') [IsProbabilityMeasure P] (Z : ℕ → Ω → E)
    (hZ : ∀ j, AEStronglyMeasurable (Z j) μ) (hi : iIndepFun Z μ)
    (Y : Ω' → E) (hY : AEStronglyMeasurable Y P)
    (hc : TendstoInDistribution (partialSum Z) atTop Y (fun _ ↦ μ) P) :
    ∃ S : Ω → E, StronglyMeasurable S ∧ IdentDistrib S Y μ P ∧
      ∀ᵐ ω ∂μ, Tendsto (fun n ↦ partialSum Z n ω) atTop (𝓝 (S ω)) := by
  sorry

/-- For independent symmetric sums converging in probability, bounded p-moments give Lᵖ
convergence. -/
theorem ito_nisio_lp [NormedSpace ℝ E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ℕ → Ω → E) (hZ : ∀ j, AEStronglyMeasurable (Z j) μ) (hi : iIndepFun Z μ)
    (hs : ∀ j, IdentDistrib (fun ω ↦ -Z j ω) (Z j) μ μ) (S : Ω → E) (hS : AEStronglyMeasurable S μ)
    (hc : TendstoInMeasure μ (partialSum Z) atTop S)
    (p : ℝ≥0∞) (hp : 0 < p) (hf : p ≠ ∞) (hbd : (⨆ n, eLpNorm (partialSum Z n) p μ) < ∞) :
    MemLp S p μ ∧ Tendsto (fun n ↦ eLpNorm (fun ω ↦ partialSum Z n ω - S ω) p μ) atTop (𝓝 0) := by
  sorry

/-- Reflecting an initial segment preserves the prescribed weak scalar limit law. -/
theorem reflected_limit_law [NormedSpace ℝ E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ℕ → Ω → E) (hZ : ∀ j, AEStronglyMeasurable (Z j) μ) (hi : iIndepFun Z μ)
    (hs : ∀ j, IdentDistrib (fun ω ↦ -Z j ω) (Z j) μ μ) (S : Ω → E) (hS : AEStronglyMeasurable S μ)
    (hc : ∀ f : StrongDual ℝ E, TendstoInMeasure μ (fun n ω ↦ f (partialSum Z n ω)) atTop (f ∘ S))
    (n : ℕ) : IdentDistrib (fun ω ↦ S ω - (2 : ℝ) • partialSum Z n ω) S μ μ := by
  sorry

/-! ## 3.3 Random series in Lᵖ and the c₀ criterion -/

/-- A common ball leaves arbitrarily little mass outside it for each member of the family. -/
def BoundedInProbability {ι : Type*} (μ : Measure Ω) (Z : ι → Ω → E) : Prop :=
  ∀ ε : ℝ≥0, 0 < ε → ∃ R : ℝ, 0 < R ∧ ∀ n, μ {ω | R < ‖Z n ω‖} < ε

/-- Convergence in measure on a finite measure space bounds the whole sequence in probability. -/
theorem boundedInProbability_of_tendstoInMeasure (μ : Measure Ω) [IsFiniteMeasure μ]
    (Z : ℕ → Ω → E) (S : Ω → E) (hZ : ∀ n, AEStronglyMeasurable (Z n) μ)
    (hS : AEStronglyMeasurable S μ) (hc : TendstoInMeasure μ Z atTop S) :
    BoundedInProbability μ Z := by
  sorry

/-- Independent symmetric partial sums are bounded in probability iff almost surely bounded. -/
theorem partialSums_bounded_iff [NormedSpace ℝ E] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ℕ → Ω → E) (hZ : ∀ j, AEStronglyMeasurable (Z j) μ) (hi : iIndepFun Z μ)
    (hs : ∀ j, IdentDistrib (fun ω ↦ -Z j ω) (Z j) μ μ) :
    BoundedInProbability μ (partialSum Z) ↔ ∀ᵐ ω ∂μ, ∃ M : ℝ, ∀ n, ‖partialSum Z n ω‖ ≤ M := by
  sorry

/-- There is a bounded-below linear embedding of c₀ into the space. -/
def ContainsC0 (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E] : Prop :=
  ∃ (T : C₀(ℕ, 𝕜) →L[𝕜] E) (c : ℝ), 0 < c ∧ ∀ u, c * ‖u‖ ≤ ‖T u‖

/-- Without a copy of c₀, boundedness in probability forces almost sure convergence of
symmetric independent sums. -/
theorem hoffmannJorgensen_kwapien [NormedSpace 𝕜 E] [CompleteSpace E]
    (hX : ¬ ContainsC0 𝕜 E) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Z : ℕ → Ω → E) (hZ : ∀ j, AEStronglyMeasurable (Z j) μ) (hi : iIndepFun Z μ)
    (hs : ∀ j, IdentDistrib (fun ω ↦ -Z j ω) (Z j) μ μ)
    (hbd : BoundedInProbability μ (partialSum Z)) :
    ∃ S : Ω → E, StronglyMeasurable S ∧ ∀ᵐ ω ∂μ,
      Tendsto (fun n ↦ partialSum Z n ω) atTop (𝓝 (S ω)) := by
  sorry

/-- Almost surely bounded series with independent uniform units detect copies of c₀. -/
theorem noC0_iff_unit_test [CompleteSpace X] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hν : IsUnitLaw ν)
    (a : ℕ → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) ν μ) :
    (¬ ContainsC0 𝕜 X) ↔ ∀ x : ℕ → X,
      (∀ᵐ ω ∂μ, ∃ M : ℝ, ∀ n, ‖partialSum (fun i t ↦ a i t • x i) n ω‖ ≤ M) →
        Tendsto x atTop (𝓝 0) := by
  sorry

/-- Real signs suffice to test for copies of c₀ even over the complex field. -/
theorem noC0_iff_sign_test [CompleteSpace X] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (r : ℕ → Ω → ℝ) (hi : iIndepFun r μ) (hr : ∀ i, HasLaw (r i) TauCeti.Probability.rademacherMeasure μ) :
    (¬ ContainsC0 𝕜 X) ↔ ∀ x : ℕ → X,
      (∀ᵐ ω ∂μ, ∃ M : ℝ, ∀ n, ‖partialSum (fun i t ↦ (r i t : 𝕜) • x i) n ω‖ ≤ M) →
        Tendsto x atTop (𝓝 0) := by
  sorry

/-- A fixed model carrying independent fair signs already tests the converse. -/
theorem noC0_iff_bounded_series_converge [NormedSpace 𝕜 E] [CompleteSpace E]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (r : ℕ → Ω → ℝ) (hi : iIndepFun r μ)
    (hr : ∀ i, HasLaw (r i) TauCeti.Probability.rademacherMeasure μ) :
    (¬ ContainsC0 𝕜 E) ↔ ∀ Z : ℕ → Ω → E, (∀ j, AEStronglyMeasurable (Z j) μ) → iIndepFun Z μ →
      (∀ j, IdentDistrib (fun ω ↦ -Z j ω) (Z j) μ μ) →
      (∀ᵐ ω ∂μ, ∃ M : ℝ, ∀ n, ‖partialSum Z n ω‖ ≤ M) →
      ∃ S : Ω → E, StronglyMeasurable S ∧ ∀ᵐ ω ∂μ, Tendsto (fun n ↦ partialSum Z n ω) atTop (𝓝 (S ω)) := by
  sorry

/-- For unit or Gaussian series, convergence in probability gives convergence in all finite
positive moments. -/
theorem chaos_series_moments (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hν : IsUnitLaw ν ∨ IsStandardGaussianLaw ν)
    (a : ℕ → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) ν μ)
    (x : ℕ → X) (S : Ω → X) (hS : AEStronglyMeasurable S μ) :
    let s := partialSum (fun i t ↦ a i t • x i)
    let inLp := fun p : ℝ≥0∞ ↦ MemLp S p μ ∧
      Tendsto (fun n ↦ eLpNorm (fun ω ↦ s n ω - S ω) p μ) atTop (𝓝 0)
    let inProb := TendstoInMeasure μ s atTop S
    ((∀ᵐ ω ∂μ, Tendsto (fun n ↦ s n ω) atTop (𝓝 (S ω))) ↔ inProb) ∧
    (inProb ↔ ∃ p : ℝ≥0∞, 0 < p ∧ p ≠ ∞ ∧ inLp p) ∧
    (inProb ↔ ∀ p : ℝ≥0∞, 0 < p → p ≠ ∞ → inLp p) := by
  sorry

/-- A convergent Gaussian series satisfies the exponential square bound of the matching real
scalar model. -/
theorem gaussian_series_exp (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hg : IsStandardGaussianLaw ν)
    (a : ℕ → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) ν μ)
    (x : ℕ → X) (S : Ω → X) (hS : AEStronglyMeasurable S μ)
    (hc : TendstoInMeasure μ (partialSum (fun i t ↦ a i t • x i)) atTop S)
    {δ : ℝ} (hδ : 0 ≤ δ) (hsmall : 2 * δ * (eLpNorm S 2 μ).toReal ^ 2 < 1) :
    Integrable (fun ω ↦ Real.exp (δ * ‖S ω‖ ^ 2)) μ ∧
      ∫ ω, Real.exp (δ * ‖S ω‖ ^ 2) ∂μ ≤ (Real.sqrt (1 - 2 * δ * (eLpNorm S 2 μ).toReal ^ 2))⁻¹ := by
  sorry

/-- Weak scalar variances determine the exact exponential-square integrability radius in both fields. -/
theorem gaussian_series_exp_iff (μ : Measure Ω) [IsProbabilityMeasure μ]
    (g : Measure 𝕜) [IsProbabilityMeasure g] (hg : IsStandardGaussianLaw g)
    (a : ℕ → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) g μ)
    (x : ℕ → X) (S : Ω → X) (hS : AEStronglyMeasurable S μ)
    (hc : TendstoInMeasure μ (partialSum (fun i t ↦ a i t • x i)) atTop S) {δ : ℝ} (hδ : 0 ≤ δ) :
    Integrable (fun ω ↦ Real.exp (δ * ‖S ω‖ ^ 2)) μ ↔
      ∃ V : ℝ, 0 ≤ V ∧ 2 * δ * V < 1 + ‖(RCLike.I : 𝕜)‖ ∧
        ∀ f : StrongDual 𝕜 X, ‖f‖ ≤ 1 → (∫ ω, ‖f (S ω)‖ ^ 2 ∂μ) ≤ V := by
  sorry

/-- Absence of c₀ characterizes when bounded Gaussian Lᵖ truncations converge. -/
theorem noC0_iff_gaussian_truncations [CompleteSpace X] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (g : Measure 𝕜) [IsProbabilityMeasure g] (hg : IsStandardGaussianLaw g)
    (a : ℕ → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) g μ)
    (p : ℝ≥0∞) (hp : 0 < p) (hf : p ≠ ∞) :
    (¬ ContainsC0 𝕜 X) ↔ ∀ x : ℕ → X,
      let s := partialSum (fun i t ↦ a i t • x i)
      (⨆ n, eLpNorm (s n) p μ) < ∞ → ∃ S : Ω → X, MemLp S p μ ∧
        Tendsto (fun n ↦ eLpNorm (fun ω ↦ s n ω - S ω) p μ) atTop (𝓝 0) := by
  sorry

/-- On a base supporting a nonzero finite measure set, finite-exponent Bochner Lᵖ contains c₀ exactly when X does. -/
theorem containsC0_lp_iff [CompleteSpace X] (μ : Measure Ω) (p : ℝ≥0∞) [Fact (1 ≤ p)]
    (hp : p ≠ ∞) (hμ : ∃ A : Set Ω, MeasurableSet A ∧ 0 < μ A ∧ μ A ≠ ∞) :
    ContainsC0 𝕜 (Lp X p μ) ↔ ContainsC0 𝕜 X := by
  sorry

/-- A convergent sign or phase series has finite exponential square moments of every order. -/
theorem unit_series_exp_all (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hν : IsUnitLaw ν)
    (a : ℕ → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) ν μ)
    (x : ℕ → X) (S : Ω → X) (hS : AEStronglyMeasurable S μ)
    (hc : TendstoInMeasure μ (partialSum (fun i t ↦ a i t • x i)) atTop S) (δ : ℝ) :
    Integrable (fun ω ↦ Real.exp (δ * ‖S ω‖ ^ 2)) μ := by
  sorry

end Convergence

/-! ## 4.1 Completion and square functions -/

/-- The closed span in Bochner Lᵖ of the scalar coordinates multiplied by vectors. -/
def firstChaos {ι : Type*} (μ : Measure Ω) (a : ι → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    Submodule 𝕜 (Lp X p μ) :=
  (Submodule.span 𝕜 {F : Lp X p μ | ∃ (i : ι) (x : X), ∀ᵐ ω ∂μ, F ω = a i ω • x}).topologicalClosure

section Coefficients
variable {ι : Type*} {p : ℝ≥0∞}

/-- Multiply the scalar coordinate by a fixed vector in Bochner Lᵖ. -/
def chaosTerm {P : Measure Ω} {a : Ω → 𝕜} (ha : MemLp a p P) (x : X) : Lp X p P :=
  let L := (ContinuousLinearMap.id 𝕜 𝕜).smulRight x
  (L.comp_memLp' ha).toLp (L ∘ a)

/-- Unconditional summation of the coefficient family over the finite subsets of the index type. -/
def HasChaosCoefficients (P : Measure Ω) (a : ι → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)]
    (F : Lp X p P) (x : ι → X) : Prop :=
  ∃ ha : ∀ i, MemLp (a i) p P, HasSum (fun i ↦ chaosTerm (ha i) (x i)) F

/-- Ordered convergence already suffices for independent centered coordinates on ℕ. -/
theorem hasChaosCoefficients_nat_iff (P : Measure Ω) [IsProbabilityMeasure P]
    (a : ℕ → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] (ha : ∀ i, MemLp (a i) p P)
    (hi : iIndepFun a P) (hmean : ∀ i, ∫ ω, a i ω ∂P = 0)
    (F : Lp X p P) (x : ℕ → X) :
    HasChaosCoefficients P a p F x ↔
      Tendsto (fun n ↦ eLpNorm (fun ω ↦ partialSum (fun j t ↦ a j t • x j) n ω - F ω) p P)
        atTop (𝓝 0) := by
  sorry

/-- Membership in the closed span is equivalent to a unique unconditional coefficient expansion. -/
theorem mem_firstChaos_iff [CompleteSpace X] (P : Measure Ω) [IsProbabilityMeasure P]
    (a : ι → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] (ha : ∀ i, MemLp (a i) p P)
    (hi : iIndepFun a P) (hmean : ∀ i, ∫ ω, a i ω ∂P = 0)
    (hpos : ∀ i, 0 < eLpNorm (a i) p P) (F : Lp X p P) :
    F ∈ firstChaos P a p ↔ ∃! x : ι → X, HasChaosCoefficients P a p F x := by
  sorry

/-- Arbitrary indices and centered independent coordinates, with their own marginal norms. -/
theorem firstChaos_coordinates [CompleteSpace X]
    (P : Measure Ω) [IsProbabilityMeasure P]
    (a : ι → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] (ha : ∀ i, MemLp (a i) p P)
    (hi : iIndepFun a P) (hmean : ∀ i, ∫ ω, a i ω ∂P = 0)
    (hpos : ∀ i, 0 < eLpNorm (a i) p P) :
    let V := firstChaos (X := X) P a p
    ∃ c : ι → (V →L[𝕜] X),
      (∀ i, (‖c i‖₊ : ℝ≥0∞) * eLpNorm (a i) p P ≤ 1) ∧
      ∀ F : V,
        (∀ x : ι → X, HasChaosCoefficients P a p F.val x ↔ x = fun i ↦ c i F) ∧
        {i | c i F ≠ 0}.Countable ∧
        let N := fun t : Finset ι ↦ ‖∑ i ∈ t, chaosTerm (ha i) (c i F)‖₊
        Monotone N ∧ (⨆ t, N t) = ‖F‖₊ := by
  sorry

/-- A finite diagonal estimate descends to the closed spans, even for dependent systems. -/
theorem firstChaos_diagonal_iff {Y : Type*} [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]
    [CompleteSpace Y] {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω) (Q : Measure Ω')
    (a : ι → Ω → 𝕜) (b : ι → Ω' → 𝕜) (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)]
    (ha : ∀ i, MemLp (a i) p P) (hb : ∀ i, MemLp (b i) q Q)
    (T : ι → X →L[𝕜] Y) (K : ℝ≥0) :
    (∀ (t : Finset ι) (x : ι → X),
      ‖∑ i ∈ t, chaosTerm (hb i) (T i (x i))‖₊ ≤ K * ‖∑ i ∈ t, chaosTerm (ha i) (x i)‖₊) ↔
    ∃! U : firstChaos (X := X) P a p →L[𝕜] firstChaos (X := Y) Q b q,
      ‖U‖₊ ≤ K ∧ ∀ i x F, F.val = chaosTerm (ha i) x → (U F).val = chaosTerm (hb i) (T i x) := by
  sorry

/-- A two-sided finite moment estimate preserves coefficients on the entire span. -/
theorem firstChaos_changeExponent [CompleteSpace X] (P : Measure Ω) [IsProbabilityMeasure P]
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (a : ι → Ω → 𝕜) (hi : iIndepFun a P)
    (ha : ∀ i, HasLaw (a i) ν P) (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)]
    (hp : MemLp (id : 𝕜 → 𝕜) p ν) (hq : MemLp (id : 𝕜 → 𝕜) q ν)
    (A B : ℝ≥0) (hA : MomentBound ν X q p A) (hB : MomentBound ν X p q B) :
    ∃ T : firstChaos (X := X) P a p ≃L[𝕜] firstChaos (X := X) P a q,
      ‖T.toContinuousLinearMap‖₊ ≤ A ∧ ‖T.symm.toContinuousLinearMap‖₊ ≤ B ∧
      ∀ F (x : ι → X),
        HasChaosCoefficients P a p F.val x ↔ HasChaosCoefficients P a q (T F).val x := by
  sorry

/-- An equivalence matching the marginal laws of independent families gives an isometry. -/
theorem firstChaos_changeRealization [CompleteSpace X] {Ω' κ : Type*} [MeasurableSpace Ω']
    (P : Measure Ω) [IsProbabilityMeasure P] (Q : Measure Ω') [IsProbabilityMeasure Q]
    (a : ι → Ω → 𝕜) (b : κ → Ω' → 𝕜) (hi : iIndepFun a P) (hj : iIndepFun b Q)
    (e : ι ≃ κ) (he : ∀ i, IdentDistrib (a i) (b (e i)) P Q)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (ha : ∀ i, MemLp (a i) p P) :
    ∃ T : firstChaos (X := X) P a p ≃ₗᵢ[𝕜] firstChaos (X := X) Q b p,
      ∀ F (x : ι → X), HasChaosCoefficients P a p F.val x ↔
        HasChaosCoefficients Q b p (T F).val (x ∘ e.symm) := by
  sorry

/-- The Gaussian-to-unit inclusion compares distinct realizations of the two families. -/
theorem firstChaos_gaussianToUnit [CompleteSpace X] {Ω' : Type*} [MeasurableSpace Ω']
    (μ : Measure Ω) [IsProbabilityMeasure μ] (P : Measure Ω') [IsProbabilityMeasure P]
    (g u : Measure 𝕜) [IsProbabilityMeasure g] [IsProbabilityMeasure u]
    (hg : IsStandardGaussianLaw g) (hu : IsUnitLaw u)
    (a : ι → Ω → 𝕜) (b : ι → Ω' → 𝕜) (hi : iIndepFun a μ) (hj : iIndepFun b P)
    (ha : ∀ i, HasLaw (a i) g μ) (hb : ∀ i, HasLaw (b i) u P)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : p ≠ ∞) :
    ∃ T : firstChaos (X := X) μ a p →L[𝕜] firstChaos (X := X) P b p,
      Function.Injective T ∧ ‖T‖₊ ≤ (Real.toNNReal (∫ z, ‖z‖ ∂g))⁻¹ ∧
      ∀ (F : firstChaos (X := X) μ a p) (x : ι → X),
        HasChaosCoefficients μ a p F.val x ↔ HasChaosCoefficients P b p (T F).val x := by
  sorry

/-- A uniform norm bound for the coefficient-preserving map from circular Gaussians
to real signs on complex spaces is admissible exactly from √π onwards. -/
theorem firstChaos_gaussianToRealSign_iff (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : p ≠ ∞)
    (K : ℝ≥0) :
    (∀ (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
      (I Ω₁ Ω₂ : Type*) [MeasurableSpace Ω₁] [MeasurableSpace Ω₂]
      (P : Measure Ω₁) [IsProbabilityMeasure P] (Q : Measure Ω₂) [IsProbabilityMeasure Q]
      (g : I → Ω₁ → ℂ) (r : I → Ω₂ → ℝ),
      iIndepFun g P → iIndepFun r Q →
      (∀ i, HasLaw (g i) TauCeti.Probability.properComplexGaussianScalar P) →
      (∀ i, HasLaw (r i) TauCeti.Probability.rademacherMeasure Q) →
      let b := fun i ω ↦ (r i ω : ℂ)
      ∃ T : firstChaos (X := E) P g p →L[ℂ] firstChaos (X := E) Q b p,
        Function.Injective T ∧ ‖T‖₊ ≤ K ∧
        ∀ F (x : I → E), HasChaosCoefficients P g p F.val x ↔
          HasChaosCoefficients Q b p (T F).val x) ↔ Real.sqrt Real.pi ≤ (K : ℝ) := by
  sorry

/-- The pointwise map on closed spans. Only comparison on X enters the hypothesis. -/
theorem firstChaos_bochner_equiv [CompleteSpace X] {A : Type*} [MeasurableSpace A] (μ : Measure A)
    (P : Measure Ω) [IsProbabilityMeasure P] (a : ι → Ω → 𝕜)
    (p s : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ s)] (hp : p ≠ ∞) (hs : s ≠ ∞)
    (ha : ∀ i, MemLp (a i) (max p s) P) (K : ℝ≥0) (hK : 1 ≤ K)
    (hcmp : ∀ (t : Finset ι) (x : ι → X),
      let Z := fun ω ↦ ∑ i ∈ t, a i ω • x i
      eLpNorm Z (max p s) P ≤ K * eLpNorm Z (min p s) P) :
    ∃ T : firstChaos (X := Lp X s μ) P a p ≃L[𝕜] Lp (firstChaos (X := X) P a p) s μ,
      ‖T.toContinuousLinearMap‖₊ ≤ K ∧ ‖T.symm.toContinuousLinearMap‖₊ ≤ K ∧
      (p ≤ s → ‖T.toContinuousLinearMap‖₊ ≤ 1) ∧
      (s ≤ p → ‖T.symm.toContinuousLinearMap‖₊ ≤ 1) ∧
      ∀ (i : ι) (x : Lp X s μ) F, (∀ᵐ ω ∂P, F.val ω = a i ω • x) →
        ∀ᵐ t ∂μ, ∀ᵐ ω ∂P, ((T F t).val ω) = a i ω • x t := by
  sorry

/-- Scalar square function in the base Lˢ space. -/
def squareFunctionNorm {A : Type*} [MeasurableSpace A] (μ : Measure A) (s : ℝ≥0∞)
    {n : ℕ} (x : Fin n → Lp 𝕜 s μ) : ℝ≥0∞ :=
  eLpNorm (fun t ↦ Real.sqrt (∑ i, ‖x i t‖ ^ 2)) s μ

/-- Only scalar moment multipliers enter the square-function estimates. -/
theorem square_function_bounds {A : Type*} [MeasurableSpace A] (μ : Measure A)
    {p s : ℝ≥0∞} (hp : 0 < p) (hpf : p ≠ ∞) [Fact (1 ≤ s)] (hsf : s ≠ ∞)
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hν : IsUnitLaw ν ∨ IsStandardGaussianLaw ν)
    {a b : ℝ≥0} (ha : MomentBound ν 𝕜 2 (min p s) a)
    (hb : MomentBound ν 𝕜 (max p s) 2 b) {n : ℕ} (x : Fin n → Lp 𝕜 s μ) :
    squareFunctionNorm μ s x ≤ a * lawNorm ν p x ∧
      lawNorm ν p x ≤ b * squareFunctionNorm μ s x := by
  sorry

/-- Each scalar condition is separately necessary for the corresponding uniform estimate. -/
theorem square_function_bounds_iff {p s : ℝ≥0∞}
    (hp : 0 < p) (hpf : p ≠ ∞) [Fact (1 ≤ s)] (hsf : s ≠ ∞)
    (ν : Measure 𝕜) [IsProbabilityMeasure ν] (hν : IsUnitLaw ν ∨ IsStandardGaussianLaw ν)
    (a b : ℝ≥0) :
    ((∀ (A : Type*) [MeasurableSpace A] (μ : Measure A) (n : ℕ) (x : Fin n → Lp 𝕜 s μ),
        squareFunctionNorm μ s x ≤ a * lawNorm ν p x) ↔ MomentBound ν 𝕜 2 (min p s) a) ∧
    ((∀ (A : Type*) [MeasurableSpace A] (μ : Measure A) (n : ℕ) (x : Fin n → Lp 𝕜 s μ),
        lawNorm ν p x ≤ b * squareFunctionNorm μ s x) ↔ MomentBound ν 𝕜 (max p s) 2 b) := by
  sorry

/-- Each coordinate of the ℓ²-valued representative is specified up to its own null set. -/
theorem firstChaos_square_equiv {A : Type*} [MeasurableSpace A] (μ : Measure A)
    (P : Measure Ω) [IsProbabilityMeasure P] (ν : Measure 𝕜) [IsProbabilityMeasure ν]
    (hν : IsUnitLaw ν ∨ IsStandardGaussianLaw ν) (ξ : ι → Ω → 𝕜)
    (hi : iIndepFun ξ P) (hξ : ∀ i, HasLaw (ξ i) ν P)
    (p s : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ s)] (hpf : p ≠ ∞) (hsf : s ≠ ∞)
    {a b : ℝ≥0} (ha : MomentBound ν 𝕜 2 (min p s) a)
    (hb : MomentBound ν 𝕜 (max p s) 2 b) :
    ∃ T : firstChaos (X := Lp 𝕜 s μ) P ξ p ≃L[𝕜] Lp (lp (fun _ : ι ↦ 𝕜) 2) s μ,
      ‖T.toContinuousLinearMap‖₊ ≤ a ∧ ‖T.symm.toContinuousLinearMap‖₊ ≤ b ∧
      ∀ F (x : ι → Lp 𝕜 s μ),
        HasChaosCoefficients P ξ p F.val x ↔ ∀ i, ∀ᵐ t ∂μ, ((T F) t) i = x i t := by
  sorry

end Coefficients

/-! ## 4.2 The dual and bidual of a finite coefficient space -/

/-- A finite scalar family and its conjugate-exponent biorthogonal tests on one measure space. -/
def BiorthogonalAt {n : ℕ} (μ : Measure Ω) (a b : Fin n → Ω → 𝕜) (p : ℝ≥0∞) : Prop :=
  (∀ i, MemLp (a i) p μ) ∧ (∀ j, MemLp (b j) p.conjExponent μ) ∧
    ∀ i j, (∫ ω, a i ω * conj (b j ω) ∂μ) = if i = j then 1 else 0

/-- A finite family of scalar Lᵖ classes is linearly independent exactly when bounded functions recover its coefficients. -/
theorem linearIndependent_iff_bounded_biorthogonal {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : Fin n → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] (ha : ∀ i, MemLp (a i) p μ) :
    LinearIndependent 𝕜 (fun i ↦ (ha i).toLp (a i)) ↔
      ∃ b : Fin n → Ω → 𝕜, (∀ j, MemLp (b j) ∞ μ) ∧ BiorthogonalAt μ a b p := by
  sorry

/-- The supremum of the absolute coefficient pairing on the unit ball of the joint sum norm. -/
def jointDualNorm {n : ℕ} (μ : Measure Ω) (a : Fin n → Ω → 𝕜) (p : ℝ≥0∞)
    (f : Fin n → StrongDual 𝕜 X) : ℝ≥0∞ :=
  ⨆ (x : Fin n → X) (_ : jointSumNorm μ a p x ≤ 1), (‖∑ i, f i (x i)‖₊ : ℝ≥0∞)

/-- Centered independent normalized coordinates form their own tests at conjugate exponents. -/
theorem biorthogonal_of_independent {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : Fin n → Ω → 𝕜) (hi : iIndepFun a μ) (p : ℝ≥0∞) (hp : 1 ≤ p)
    (ha : ∀ i, MemLp (a i) p μ) (hb : ∀ i, MemLp (a i) p.conjExponent μ)
    (hm : ∀ i, ∫ ω, a i ω ∂μ = 0) (hv : ∀ i, ∫ ω, ‖a i ω‖ ^ 2 ∂μ = 1) :
    BiorthogonalAt μ a a p := by
  sorry

/-- The norm of a finite coefficient functional is the infimum over its Bochner moment representatives. -/
theorem finite_dual_quotient {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a b : Fin n → Ω → 𝕜)
    (p : ℝ≥0∞) (hp : 1 ≤ p) (f : Fin n → StrongDual 𝕜 X) :
    BiorthogonalAt μ a b p → jointDualNorm μ a p f =
      ⨅ (F : Ω → StrongDual 𝕜 X) (_ : MemLp F p.conjExponent μ)
        (_ : ∀ i, ∫ ω, a i ω • F ω ∂μ = f i), eLpNorm F p.conjExponent μ := by
  sorry

/-- The normalized phase is bounded even when a Gaussian itself is unbounded. -/
def endpointRepresentative (ν : Measure 𝕜) (z : 𝕜) : 𝕜 :=
  z / ((‖z‖ * ∫ w, ‖w‖ ∂ν : ℝ) : 𝕜)

/-- Normalized phases give norm-minimizing L∞ tests for nonzero centered L¹
coordinates under pairwise independence. -/
theorem endpoint_biorthogonal {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : Fin n → Ω → 𝕜) (hi : Pairwise fun i j ↦ IndepFun (a i) (a j) μ)
    (ha : ∀ i, Integrable (a i) μ) (hc : ∀ i, ∫ ω, a i ω ∂μ = 0)
    (hp : ∀ i, 0 < ∫ ω, ‖a i ω‖ ∂μ) :
    let b := fun i ω ↦ endpointRepresentative (μ.map (a i)) (a i ω)
    BiorthogonalAt μ a b 1 ∧ ∀ i, eLpNorm (a i) 1 μ * eLpNorm (b i) ∞ μ = 1 := by
  sorry

/-- The finite coefficient norm on bidual vectors agrees with the bidual norm under evaluation. -/
theorem finite_bidual_norm {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a b : Fin n → Ω → 𝕜) (p : ℝ≥0∞) (hp : 1 ≤ p) (hab : BiorthogonalAt μ a b p)
    (z : Fin n → StrongDual 𝕜 (StrongDual 𝕜 X)) :
    jointSumNorm μ a p z =
      ⨆ (f : Fin n → StrongDual 𝕜 X) (_ : jointDualNorm μ a p f ≤ 1), (‖∑ i, z i (f i)‖₊ : ℝ≥0∞) := by
  sorry

/-- The two dual carriers are coefficient tuples, with their norms given by the joint sum and its dual. -/
theorem finite_dual_coordinates {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a b : Fin n → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] (hab : BiorthogonalAt μ a b p) :
    let V := firstChaos (X := X) μ a p
    -- Supply the dual instances locally so Lean can infer the bidual topology.
    let _ : NormedAddCommGroup (StrongDual 𝕜 V) := inferInstance
    let _ : NormedSpace 𝕜 (StrongDual 𝕜 V) := inferInstance
    ∃ (A : StrongDual 𝕜 V ≃L[𝕜] (Fin n → StrongDual 𝕜 X))
      (B : StrongDual 𝕜 (StrongDual 𝕜 V) ≃L[𝕜] (Fin n → StrongDual 𝕜 (StrongDual 𝕜 X))),
      (∀ L, (‖L‖₊ : ℝ≥0∞) = jointDualNorm μ a p (A L)) ∧
      (∀ L (x : Fin n → X) (F : V), (∀ᵐ ω ∂μ, F.val ω = ∑ i, a i ω • x i) →
        L F = ∑ i, A L i (x i)) ∧
      (∀ z, (‖z‖₊ : ℝ≥0∞) = jointSumNorm μ a p (B z)) ∧
      ∀ (z : StrongDual 𝕜 (StrongDual 𝕜 V)) L, z L = ∑ i, B z i (A L i) := by
  sorry

/-- A biorthogonal finite system gives a bounded projection, including the two endpoints. -/
theorem finite_biorthogonal_projection {n : ℕ} [CompleteSpace X] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (a b : Fin n → Ω → 𝕜)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (hab : BiorthogonalAt μ a b p) :
    ∃ P : Lp X p μ →L[𝕜] Lp X p μ, P.comp P = P ∧ P.toLinearMap.range = firstChaos μ a p ∧
      (‖P‖₊ : ℝ≥0∞) ≤ ∑ i, eLpNorm (a i) p μ * eLpNorm (b i) p.conjExponent μ ∧
      ∀ F, ∀ᵐ ω ∂μ, P F ω = ∑ i, a i ω • (∫ t, conj (b i t) • F t ∂μ) := by
  sorry

/-- Independent uniform scalar units are biorthogonal, including at the two conjugate endpoints. -/
theorem unit_biorthogonal {n : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ]
    (u : Measure 𝕜) [IsProbabilityMeasure u] (hu : IsUnitLaw u) (ξ : Fin n → Ω → 𝕜)
    (hi : iIndepFun ξ μ) (hξ : ∀ i, HasLaw (ξ i) u μ) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    BiorthogonalAt μ ξ ξ p := by
  sorry

/-- The Rademacher projection is the matching-unit case of the biorthogonal projection. -/
theorem finite_unit_projection {n : ℕ} [CompleteSpace X] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (u : Measure 𝕜) [IsProbabilityMeasure u]
    (hu : IsUnitLaw u) (ξ : Fin n → Ω → 𝕜) (hi : iIndepFun ξ μ) (hξ : ∀ i, HasLaw (ξ i) u μ)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    ∃ P : Lp X p μ →L[𝕜] Lp X p μ, P.comp P = P ∧ P.toLinearMap.range = firstChaos μ ξ p ∧
      ∀ F, ∀ᵐ ω ∂μ, P F ω = ∑ i, ξ i ω • (∫ t, conj (ξ i t) • F t ∂μ) := by
  obtain ⟨P, hid, hrange, _, hformula⟩ :=
    finite_biorthogonal_projection (X := X) μ ξ ξ p (unit_biorthogonal μ u hu ξ hi hξ p Fact.out)
  exact ⟨P, hid, hrange, hformula⟩

end TauCetiRoadmap.RandomSums
