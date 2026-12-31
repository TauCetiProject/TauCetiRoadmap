/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import TauCeti.Analysis.Fourier.FourierType.Basic
public import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic
public import TauCeti.Analysis.Normed.Interpolation.RealMethod.Basic
public import TauCeti.Analysis.Normed.Module.Complexification
public import TauCeti.Analysis.Sobolev.GraphStep.Basic

/-!
# Operators on Bochner spaces: suggested target signatures

Selected interfaces for the main results in `README.md`, which gives the full specification.
Proofs marked `sorry` are roadmap targets. The README gives the Bochner interpolation isometries,
the second mean norms, the RNP difference-quotient and curve criteria, and fractional Sobolev
interpolation using Tau Ceti's interpolation spaces, `HasRNP` and `MemW1pLoc`.
-/

@[expose] public section

noncomputable section

open Filter MeasureTheory Set TopologicalSpace
open scoped ENNReal NNReal Topology FourierTransform SchwartzMap ContDiff BigOperators

namespace TauCetiRoadmap.OperatorsOnBochnerSpaces

universe u

variable {𝕜 : Type*} [RCLike 𝕜]
variable {S R : Type*} [MeasurableSpace S] [MeasurableSpace R] {μ : Measure S} {ν : Measure R}
variable {X Y : Type*} [NormedAddCommGroup X] [NormedAddCommGroup Y]

/-! ## Extensions from scalar-valued functions -/

section Extensions

variable [NormedSpace 𝕜 X] [CompleteSpace X] {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]

/-- Agreement on each elementary tensor. At finite source exponent their span is dense. -/
def ExtendsOnTensors (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν)
    (U : Lp X p μ →L[𝕜] Lp X q ν) : Prop :=
  ∀ (φ : Lp 𝕜 p μ) (x : X),
    U ((ContinuousLinearMap.toSpanSingleton 𝕜 x).compLp φ) =
      (ContinuousLinearMap.toSpanSingleton 𝕜 x).compLp (T φ)

/-- Scalar operators act on the algebraic span of Bochner tensors even when the action is unbounded. -/
theorem tensorSpan_action (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν) :
    let t := fun z : Lp 𝕜 p μ × X => (ContinuousLinearMap.toSpanSingleton 𝕜 z.2).compLp z.1
    let B := Submodule.span 𝕜 (Set.range t)
    (p ≠ ⊤ → Dense (B : Set (Lp X p μ))) ∧
      ∃ U : B →ₗ[𝕜] Lp X q ν, ∀ φ x,
        U ⟨t (φ,x), Submodule.subset_span ⟨(φ,x), rfl⟩⟩ =
          (ContinuousLinearMap.toSpanSingleton 𝕜 x).compLp (T φ) := by
  sorry

/-- Positivity on the real cone, also for a complex scalar operator. -/
def PositiveOnLp (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν) : Prop :=
  ∀ φ, (∀ᵐ s ∂μ, ∃ a : ℝ, 0 ≤ a ∧ φ s = (a : 𝕜)) →
    ∀ᵐ t ∂ν, ∃ a : ℝ, 0 ≤ a ∧ (T φ) t = (a : 𝕜)

/-- Every bounded operator from scalar L¹ extends with the same norm on a nonzero fibre.
At infinity a scalar operator taking values on sigma-finite supports retains that property. -/
theorem exists_l1_tensor_extension (T : Lp 𝕜 1 μ →L[𝕜] Lp 𝕜 q ν) :
    ∃ U : Lp X 1 μ →L[𝕜] Lp X q ν, ExtendsOnTensors T U ∧ ‖U‖ ≤ ‖T‖ ∧
      (Nontrivial X → ‖U‖ = ‖T‖) ∧
      ((∀ φ, AEFinStronglyMeasurable (T φ) ν) → ∀ f, AEFinStronglyMeasurable (U f) ν) := by
  sorry

/-- §2.1. Domination and the norm of the positive extension. The scalar upper
endpoint hypothesis gives the support convention on an arbitrary output measure. -/
theorem exists_positive_extension (hp : p ≠ ⊤) (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν)
    (hT : PositiveOnLp T) (hσ : q = ⊤ → ∀ φ, AEFinStronglyMeasurable (T φ) ν) :
    ∃ U : Lp X p μ →L[𝕜] Lp X q ν, ExtendsOnTensors T U ∧ ‖U‖ ≤ ‖T‖ ∧
      (Nontrivial X → ‖U‖ = ‖T‖) ∧ (∀ f, AEFinStronglyMeasurable (U f) ν) ∧
      ∀ (f : Lp X p μ) (g : Lp 𝕜 p μ), (∀ᵐ s ∂μ, g s = (‖f s‖ : 𝕜)) →
        ∀ᵐ t ∂ν, ‖(U f) t‖ ≤ RCLike.re ((T g) t) := by
  sorry

/-- §2.4. The constant records the distortion of the isomorphism onto a subspace
of the quotient. A unit vector gives the reverse norm bound. -/
theorem exists_subquotient_extension (hp : p ≠ ⊤)
    (N : Submodule 𝕜 (Lp 𝕜 p ν)) [IsClosed (N : Set (Lp 𝕜 p ν))]
    (V : Submodule 𝕜 ((Lp 𝕜 p ν) ⧸ N)) (J : X ≃L[𝕜] V) (K L : ℝ≥0)
    (hJ : ∀ x, ‖(J x).1‖ ≤ K * ‖x‖) (hinv : ∀ v : V, ‖J.symm v‖ ≤ L * ‖v.1‖)
    (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 p μ) :
    ∃ U : Lp X p μ →L[𝕜] Lp X p μ, ExtendsOnTensors T U ∧
      ‖U‖ ≤ K * L * ‖T‖ ∧
      (Nontrivial X → ‖T‖ ≤ ‖U‖) := by
  sorry

/-- A positive scalar majorant for a series gives a bounded vector-valued sum
and convergence against Bochner integrable dual tests. -/
theorem bounded_positive_series [NormedSpace ℝ X] (g : ℕ → Lp ℝ ⊤ μ)
    (v : ℕ → X) (G : Lp ℝ ⊤ μ) (C : ℝ≥0) (hv : ∀ n, ‖v n‖ ≤ C)
    (h : ∀ᵐ s ∂μ, (∀ n, 0 ≤ g n s) ∧ HasSum (fun n => g n s) (G s)) :
    ∃ F : Lp X ⊤ μ, (∀ᵐ s ∂μ, HasSum (fun n => g n s • v n) (F s)) ∧ ‖F‖ ≤ C * ‖G‖ ∧
      ∀ φ : Lp (StrongDual ℝ X) 1 μ,
        Tendsto (fun N => ∫ s, (φ s) (∑ n ∈ Finset.range N, g n s • v n) ∂μ)
          atTop (𝓝 (∫ s, (φ s) (F s) ∂μ)) := by
  sorry

/-- §2.6. The preadjoint determines the images of countable partitions.
`HasSum` is pointwise outside one null set for each partition. -/
theorem existsUnique_adjoint_extension [SigmaFinite μ] [SigmaFinite ν] {r : ℝ≥0∞}
    [Fact (1 ≤ r)] (hqr : r⁻¹ + q⁻¹ = 1)
    (T : Lp 𝕜 ⊤ μ →L[𝕜] Lp 𝕜 q ν) (V : Lp 𝕜 r ν →L[𝕜] Lp 𝕜 1 μ)
    (hadj : ∀ (f : Lp 𝕜 ⊤ μ) (g : Lp 𝕜 r ν),
      ∫ t, (T f) t * g t ∂ν = ∫ s, f s * (V g) s ∂μ)
    (hpos : 1 < r → PositiveOnLp T) :
    ∃! U : Lp X ⊤ μ →L[𝕜] Lp X q ν, ExtendsOnTensors T U ∧ ‖U‖ ≤ ‖T‖ ∧ (Nontrivial X → ‖U‖ = ‖T‖) ∧
      ∀ (A : ℕ → Set S) (hA : ∀ n, MeasurableSet (A n)) (hfin : ∀ n, μ (A n) ≠ ⊤)
        (_ : Pairwise (fun i j => Disjoint (A i) (A j))) (x : ℕ → X) (f : Lp X ⊤ μ),
        (∀ᵐ s ∂μ, HasSum (fun n => (A n).indicator (fun _ => x n) s) (f s)) →
        ∀ᵐ t ∂ν, HasSum (fun n => (T (indicatorConstLp ⊤ (hA n) (hfin n) (1 : 𝕜))) t • x n)
          ((U f) t) := by
  sorry

/-- The Lʳ norm of a standard scalar Gaussian, with second moment one. -/
def gaussianMoment (𝕜 : Type*) [RCLike 𝕜] (r : ℝ) : ℝ :=
  if Module.finrank ℝ 𝕜 = 1 then
    Real.sqrt 2 * (Real.Gamma ((r + 1) / 2) / Real.sqrt Real.pi) ^ r⁻¹
  else (Real.Gamma (1 + r / 2)) ^ r⁻¹

/-- §2.3. Paley–Marcinkiewicz–Zygmund, including the norm-one comparison at p ≤ q. -/
theorem exists_hilbert_extension {H : Type*} [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    [CompleteSpace H] (hp : p ≠ ⊤) (hq : q ≠ ⊤) (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν) :
    ∃ U : Lp H p μ →L[𝕜] Lp H q ν, ExtendsOnTensors T U ∧
      ‖U‖ ≤ max 1 (gaussianMoment 𝕜 p.toReal / gaussianMoment 𝕜 q.toReal) * ‖T‖ ∧
      (Nontrivial H → ‖T‖ ≤ ‖U‖) := by
  sorry

end Extensions

section ExtensionGeometry

/-- A positive scalar majorant bounds the tensor extension on every Banach fibre. -/
theorem exists_extension_of_positive_majorant [NormedSpace 𝕜 X] [CompleteSpace X]
    {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hp : p ≠ ⊤)
    (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν) (D : Lp ℝ p μ →L[ℝ] Lp ℝ q ν)
    (hpos : PositiveOnLp D) (hσ : q = ⊤ → ∀ g, AEFinStronglyMeasurable (D g) ν)
    (hdom : ∀ (φ : Lp 𝕜 p μ) (g : Lp ℝ p μ), (∀ᵐ s ∂μ, g s = ‖φ s‖) →
      ∀ᵐ t ∂ν, ‖(T φ) t‖ ≤ (D g) t) :
    ∃ U : Lp X p μ →L[𝕜] Lp X q ν, ExtendsOnTensors T U ∧ ‖U‖ ≤ ‖D‖ ∧
      (∀ f, AEFinStronglyMeasurable (U f) ν) ∧
      ∀ (f : Lp X p μ) (g : Lp ℝ p μ), (∀ᵐ s ∂μ, g s = ‖f s‖) →
        ∀ᵐ t ∂ν, ‖(U f) t‖ ≤ (D g) t := by
  sorry

/-- An ℓ¹-valued extension supplies a positive scalar majorant of the same or smaller norm. -/
theorem exists_positive_majorant_of_l1_extension {p q : ℝ≥0∞}
    [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hp : p ≠ ⊤) (hq : q ≠ ⊤)
    (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν)
    (U : Lp (Lp 𝕜 1 (Measure.count : Measure ℕ)) p μ →L[𝕜]
      Lp (Lp 𝕜 1 (Measure.count : Measure ℕ)) q ν) (hU : ExtendsOnTensors T U) :
    ∃ D : Lp ℝ p μ →L[ℝ] Lp ℝ q ν, PositiveOnLp D ∧ ‖D‖ ≤ ‖U‖ ∧
      ∀ (f : Lp 𝕜 p μ) (g : Lp ℝ p μ), (∀ᵐ s ∂μ, g s = ‖f s‖) →
        ∀ᵐ t ∂ν, ‖(T f) t‖ ≤ (D g) t := by
  sorry

/-- Isometric copies of both the function and sequence spaces over the same scalar field. -/
theorem exists_interval_lp_isometries {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]
    (h : (p ≤ q ∧ q ≤ 2) ∨ (q = 2 ∧ p ≠ ⊤)) :
    let m := (volume : Measure ℝ).restrict (Ioo 0 1)
    Nonempty (Lp 𝕜 q m →ₗᵢ[𝕜] Lp 𝕜 p m) ∧
      Nonempty (Lp 𝕜 q (Measure.count : Measure ℕ) →ₗᵢ[𝕜] Lp 𝕜 p m) := by
  sorry

/-- The normalized real Gaussian moment on the native algebraic complexification. -/
def gaussianPairNorm [NormedSpace ℝ X] (p : ℝ≥0∞) (z : TauCeti.Complexification X) : ℝ :=
  let γ := ProbabilityTheory.gaussianReal 0 1
  (eLpNorm (fun a : ℝ × ℝ => a.1 • z.re + a.2 • z.im) p (γ.prod γ)).toReal /
    gaussianMoment ℝ p.toReal

/-- The moment norm extends the real norm. The coordinate bounds give product completeness. -/
theorem gaussianPairNorm_isNorm [NormedSpace ℝ X] [CompleteSpace X] {p : ℝ≥0∞}
    (hp : 1 ≤ p) (hfin : p ≠ ⊤) :
    ∃ N : AddGroupNorm (TauCeti.Complexification X),
      (∀ z, N z = gaussianPairNorm p z) ∧ (∀ (c : ℂ) z, N (c • z) = ‖c‖ * N z) ∧
      (∀ x : X, N (TauCeti.Complexification.ofReal x) = ‖x‖) ∧
      (∀ z, max ‖z.re‖ ‖z.im‖ ≤ N z ∧ N z ≤ ‖z.re‖ + ‖z.im‖) ∧
      @CompleteSpace _ N.toNormedAddCommGroup.toMetricSpace.toPseudoMetricSpace.toUniformSpace := by
  sorry

/-- Complexifying a real operator on a closed real subspace, including the mean-zero source.
The two coordinates are represented in the corresponding Gaussian Bochner norms. -/
theorem gaussianComplexify_lp_norm [NormedSpace ℝ X] [NormedSpace ℝ Y] [CompleteSpace X]
    [CompleteSpace Y] [SigmaFinite μ] [SigmaFinite ν] {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤)
    (M : Submodule ℝ (Lp X p μ)) (hM : IsClosed (M : Set (Lp X p μ)))
    (T : M →L[ℝ] Lp Y p ν) :
    IsLeast {C : ℝ≥0 | ∀ f g : M,
      (eLpNorm (fun t => gaussianPairNorm p ⟨(T f) t, (T g) t⟩) p ν).toReal ≤
        C * (eLpNorm (fun s => gaussianPairNorm p ⟨f.val s, g.val s⟩) p μ).toReal} ‖T‖₊ := by
  sorry

/-- A closed Bochner subspace described by its two real coordinates admits the
coordinatewise complex extension with its Gaussian fibre norm. -/
theorem gaussianComplexify_bochner [NormedSpace ℝ X] [NormedSpace ℝ Y] [CompleteSpace X] [CompleteSpace Y]
    [SigmaFinite μ] [SigmaFinite ν] {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤)
    {A B : Type*} [NormedAddCommGroup A] [NormedSpace ℂ A] [CompleteSpace A]
    [NormedAddCommGroup B] [NormedSpace ℂ B] [CompleteSpace B]
    (j : A ≃ₗ[ℂ] TauCeti.Complexification X) (k : B ≃ₗ[ℂ] TauCeti.Complexification Y)
    (hj : ∀ z, ‖z‖ = gaussianPairNorm p (j z)) (hk : ∀ z, ‖z‖ = gaussianPairNorm p (k z))
    {M N : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M] [CompleteSpace M]
    [NormedAddCommGroup N] [NormedSpace ℂ N] [CompleteSpace N]
    (i : M →ₗᵢ[ℝ] Lp X p μ) (l : N →ₗᵢ[ℂ] Lp A p μ)
    (hMl : ∀ (u : Lp A p μ) (f g : Lp X p μ), (∀ᵐ s ∂μ, j (u s) = ⟨f s,g s⟩) →
      (u ∈ Set.range l ↔ f ∈ Set.range i ∧ g ∈ Set.range i))
    (T : M →L[ℝ] Lp Y p ν) :
    ∃ U : N →L[ℂ] Lp B p ν, ‖U‖ = ‖T‖ ∧ ∀ u : N,
      ∃ f g : M, (∀ᵐ s ∂μ, j ((l u) s) = ⟨(i f) s,(i g) s⟩) ∧
        ∀ᵐ t ∂ν, k ((U u) t) = ⟨(T f) t,(T g) t⟩ := by
  sorry

end ExtensionGeometry

section GaussianSpan
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {p : ℝ≥0∞}
  [Fact (1 ≤ p)] [IsProbabilityMeasure P]

/-- A standard real or circular complex Gaussian sequence spans an isometric copy of ℓ². -/
theorem gaussianSpan_isometry (hp : p ≠ ⊤) (g : ℕ → Lp 𝕜 p P)
    (hindep : ProbabilityTheory.iIndepFun (fun n => (g n : Ω → 𝕜)) P)
    (hlaw : ∀ n, Measure.map (fun z => RCLike.re (g n z)) P =
      ProbabilityTheory.gaussianReal 0 (if RCLike.im (RCLike.I : 𝕜) = 0 then 1 else 1/2))
    (hcomplex : RCLike.im (RCLike.I : 𝕜) ≠ 0 → ∀ n,
      Measure.map (fun z => (RCLike.re (g n z), RCLike.im (g n z))) P =
        (ProbabilityTheory.gaussianReal 0 (1/2)).prod (ProbabilityTheory.gaussianReal 0 (1/2))) :
    let c := gaussianMoment 𝕜 p.toReal
    (∀ (I : Finset ℕ) (a : ℕ → 𝕜),
      ‖∑ j ∈ I, a j • g j‖ = c * Real.sqrt (∑ j ∈ I, ‖a j‖ ^ 2)) ∧
    ∃ J : Lp 𝕜 2 (Measure.count : Measure ℕ) →ₗᵢ[𝕜] Lp 𝕜 p P,
      Set.range (fun u => J u) = closure (Submodule.span 𝕜 (Set.range g) : Set (Lp 𝕜 p P)) ∧
      ∀ j : ℕ, J (indicatorConstLp (μ := Measure.count) 2 (measurableSet_singleton j)
        (by simp) (1 : 𝕜)) = c⁻¹ • g j := by
  sorry

end GaussianSpan

/-! ## Interpolation of operators on a sum of a.e. classes -/

/-- On a sigma-finite space an equivalent finite measure metrizes local convergence in measure. -/
theorem tendstoInMeasure_iff_on_finite_sets [SigmaFinite μ] {κ : Measure S} [IsFiniteMeasure κ]
    (hμκ : μ ≪ κ) (hκμ : κ ≪ μ) {ι : Type*} {l : Filter ι} {f : ι → S → X} {g : S → X} :
    TendstoInMeasure κ f l g ↔
      ∀ A : Set S, MeasurableSet A → μ A < ⊤ → TendstoInMeasure (μ.restrict A) f l g := by
  sorry

/-- Strong measurability with sigma-finite support. At infinity, intersection
with native Lp is the support condition of BochnerSpaces §3.1. -/
def supported (𝕜 X : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (μ : Measure S) : Submodule 𝕜 (S →ₘ[μ] X) where
  carrier := {f | AEFinStronglyMeasurable (f : S → X) μ}
  zero_mem' := by
    obtain ⟨g, hg, h⟩ := aefinStronglyMeasurable_zero (α := S) (β := X) μ
    exact ⟨g, hg, AEEqFun.coeFn_zero.trans h⟩
  add_mem' {f g} hf hg := by
    obtain ⟨k, hk, h⟩ := AEFinStronglyMeasurable.add hf hg
    exact ⟨k, hk, (AEEqFun.coeFn_add f g).trans h⟩
  smul_mem' c f hf := by
    obtain ⟨k, hk, h⟩ := AEFinStronglyMeasurable.const_smul hf c
    exact ⟨k, hk, (AEEqFun.coeFn_smul c f).trans h⟩

abbrev endpoint (𝕜 X : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (p : ℝ≥0∞) (μ : Measure S) := Lp.LpSubmodule 𝕜 X p μ ⊓ supported 𝕜 X μ

abbrev sumDomain (𝕜 X : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (p r : ℝ≥0∞) (μ : Measure S) := endpoint 𝕜 X p μ ⊔ endpoint 𝕜 X r μ

/-- §3.1. Riesz–Thorin for the given linear map on the endpoint sum. The
reciprocal-exponent equations also handle equal and infinite exponents. -/
theorem rieszThorin [NormedSpace ℂ X] [NormedSpace ℂ Y] [CompleteSpace X] [CompleteSpace Y]
    {p₀ p₁ p q₀ q₁ q : ℝ≥0∞} (hp₀ : 1 ≤ p₀) (hp₁ : 1 ≤ p₁)
    (hq₀ : 1 ≤ q₀) (hq₁ : 1 ≤ q₁) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    (hp : (p⁻¹).toReal = (1 - θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal) (hp' : 1 ≤ p)
    (hq : (q⁻¹).toReal = (1 - θ) * (q₀⁻¹).toReal + θ * (q₁⁻¹).toReal) (hq' : 1 ≤ q)
    (T : sumDomain ℂ X p₀ p₁ μ →ₗ[ℂ] supported ℂ Y ν) (M₀ M₁ : ℝ≥0)
    (h₀ : ∀ f : endpoint ℂ X p₀ μ, eLpNorm (T ⟨f.1, Submodule.mem_sup_left f.2⟩).1 q₀ ν ≤ M₀ * eLpNorm f.1 p₀ μ)
    (h₁ : ∀ f : endpoint ℂ X p₁ μ, eLpNorm (T ⟨f.1, Submodule.mem_sup_right f.2⟩).1 q₁ ν ≤ M₁ * eLpNorm f.1 p₁ μ) :
    ∀ f : endpoint ℂ X p μ, ∃ hf : f.1 ∈ sumDomain ℂ X p₀ p₁ μ,
      eLpNorm (T ⟨f.1, hf⟩).1 q ν ≤ (M₀ : ℝ≥0∞) ^ (1 - θ) * (M₁ : ℝ≥0∞) ^ θ * eLpNorm f.1 p μ := by
  sorry

/-- The mixed Clarkson bound for the sum-and-difference operator above exponent two. -/
theorem clarkson_mixed_ge_two {p : ℝ≥0∞} (hp : 2 ≤ p) (hfin : p ≠ ⊤) (f g : Lp 𝕜 p μ) :
    let r := p.toReal
    let q := r / (r - 1)
    ‖f + g‖ ^ r + ‖f - g‖ ^ r ≤ 2 * (‖f‖ ^ q + ‖g‖ ^ q) ^ (r / q) := by
  sorry

/-- §§3.2–3.3. Approximate an element of the endpoint intersection by the same
finite simple function in the common ambient space. The upper error stays bounded
when the upper exponent is infinity, which is enough for both interpolated norms. -/
theorem exists_common_simple_approximation {Z : Type*} [NormedAddCommGroup Z]
    [NormedSpace 𝕜 X] [NormedSpace 𝕜 Y] [NormedSpace 𝕜 Z] [CompleteSpace X] [CompleteSpace Y]
    (i₀ : X →L[𝕜] Z) (i₁ : Y →L[𝕜] Z) (h₀ : Function.Injective i₀) (h₁ : Function.Injective i₁)
    {p₀ p₁ : ℝ≥0∞} (hp₀ : 1 ≤ p₀) (hfin : p₀ ≠ ⊤) (hle : p₀ ≤ p₁)
    (f₀ : Lp X p₀ μ) (f₁ : Lp Y p₁ μ) (hc : (i₀ ∘ f₀) =ᵐ[μ] (i₁ ∘ f₁)) :
    ∃ (u : ℕ → SimpleFunc S X) (v : ℕ → SimpleFunc S Y) (C : ℝ≥0),
      (∀ n s, i₀ (u n s) = i₁ (v n s)) ∧ (∀ n, μ (Function.support (u n)) < ⊤) ∧
      Tendsto (fun n => eLpNorm (fun s => u n s - f₀ s) p₀ μ) atTop (𝓝 0) ∧
      ∀ n, eLpNorm (fun s => v n s - f₁ s) p₁ μ ≤ C := by
  sorry

/-- For finite positive p, a bound on the weak Lᵖ gauge in terms of strict superlevel sets.
At infinity use the essential supremum. -/
def WeakBound {Z : Type*} [NormedAddCommGroup Z] (f : S →ₘ[μ] Z) (p B : ℝ≥0∞) : Prop :=
  if p = ⊤ then eLpNorm f ⊤ μ ≤ B
  else ∀ t : ℝ≥0∞, t * μ {s | t < ‖f s‖ₑ} ^ (p⁻¹).toReal ≤ B

/-- §4.1. The projected and excess moments at each height give both endpoint
bounds for weak input and the two layer-cake identities for strong input. -/
theorem radialClipping_moments {s p r : ℝ} (hs : 0 < s) (hsp : s < p) (hpr : p < r)
    (f : S →ₘ[μ] X) :
    let q := ENNReal.ofReal p
    let a := Real.Gamma (s + 1) * Real.Gamma (p - s) / Real.Gamma p
    let b := r / (r - p)
    let excess := fun t : ℝ => ∫⁻ x, ENNReal.ofReal ((max (‖f x‖ - t) 0) ^ s) ∂μ
    let clipped := fun t : ℝ => ∫⁻ x, ENNReal.ofReal ((min ‖f x‖ t) ^ r) ∂μ
    (∀ B : ℝ≥0, WeakBound f q B → ∀ t : ℝ, 0 < t →
      excess t ≤ ENNReal.ofReal (a * t ^ (s - p)) * (B : ℝ≥0∞) ^ p ∧
      clipped t ≤ ENNReal.ofReal (b * t ^ (r - p)) * (B : ℝ≥0∞) ^ p) ∧
    (MemLp f q μ →
      (∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (p * t ^ (p - s - 1)) * excess t) =
        ENNReal.ofReal a * eLpNorm f q μ ^ p ∧
      (∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (p * t ^ (p - r - 1)) * clipped t) =
        ENNReal.ofReal b * eLpNorm f q μ ^ p) := by
  sorry

/-- The common norm bound for the strong and weak conclusions in §4.1. -/
def marcinkiewiczBound (s p : ℝ) (r : ℝ≥0∞) (θ : ℝ) (As Ar : ℝ≥0) : ℝ≥0∞ :=
  let K := if r = ⊤ then Real.Gamma (p - s) * Real.Gamma (s + 1) / Real.Gamma p
    else
      let v := r.toReal
      (Real.Gamma (p - s + 1) * Real.Gamma (s + 1) / Real.Gamma p) ^ ((v - p) / (v - s)) *
        v ^ ((p - s) / (v - s)) * ((v - s) / ((v - p) * (p - s)))
  ENNReal.ofReal (K ^ (1 / p) * ((As : ℝ) / (1 - θ)) ^ (1 - θ) * ((Ar : ℝ) / θ) ^ θ)

/-- §4.1. Both estimates concern the same subadditive operator on the sum.
A finite weak bound suffices for an input to belong to its domain. -/
theorem marcinkiewicz [NormedSpace ℝ X] [NormedSpace ℝ Y]
    {s p : ℝ} {r : ℝ≥0∞} (hs : 0 < s) (hsp : s < p) (hpr : ENNReal.ofReal p < r)
    {θ : ℝ} (hθ : θ ∈ Ioo 0 1) (hp : 1 / p = (1 - θ) / s + θ * (r⁻¹).toReal)
    (T : sumDomain ℝ X (ENNReal.ofReal s) r μ → supported ℝ Y ν) (As Ar : ℝ≥0)
    (hsub : ∀ f g, ∀ᵐ t ∂ν, ‖(T (f + g)).1 t‖ ≤ ‖(T f).1 t‖ + ‖(T g).1 t‖)
    (hsT : ∀ f : endpoint ℝ X (ENNReal.ofReal s) μ, WeakBound (T ⟨f.1, Submodule.mem_sup_left f.2⟩).1
      (ENNReal.ofReal s) (As * eLpNorm f.1 (ENNReal.ofReal s) μ))
    (hrT : ∀ f : endpoint ℝ X r μ, WeakBound (T ⟨f.1, Submodule.mem_sup_right f.2⟩).1 r (Ar * eLpNorm f.1 r μ)) :
    let q := ENNReal.ofReal p
    let C := marcinkiewiczBound s p r θ As Ar
    (∀ f : S →ₘ[μ] X, MemLp f q μ → ∃ hf : f ∈ sumDomain ℝ X (ENNReal.ofReal s) r μ,
      eLpNorm (T ⟨f, hf⟩).1 q ν ≤ C * eLpNorm f q μ) ∧
    (∀ (f : S →ₘ[μ] X) (B : ℝ≥0), WeakBound f q B → ∃ hf : f ∈ sumDomain ℝ X (ENNReal.ofReal s) r μ,
      WeakBound (T ⟨f, hf⟩).1 q (C * B)) := by
  sorry

/-! ## Convolution and Schwartz regularization -/

abbrev Euclid (d : ℕ) := EuclideanSpace ℝ (Fin d)

section Convolution

variable {d : ℕ} [NormedSpace 𝕜 X] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X] [CompleteSpace X]

/-- A common upper bound on the uncentred ball averages of the norm at x. -/
def BallAverageBound (f : Euclid d → X) (x : Euclid d) (M : ℝ≥0∞) : Prop :=
  ∀ y r, x ∈ Metric.ball y r →
    (∫⁻ z in Metric.ball y r, ‖f z‖ₑ) ≤ M * volume (Metric.ball y r)

def dilateKernel (φ : Euclid d → 𝕜) (ε : ℝ) (y : Euclid d) : 𝕜 :=
  (ε ^ d)⁻¹ • φ (ε⁻¹ • y)

/-- Average oscillation on centred balls, at a prescribed value of a representative. -/
def BallLebesgueValue {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (f : E → X) (x : E) (v : X) : Prop :=
  Tendsto (fun r : ℝ => ⨍ y in Metric.ball x r, ‖f y - v‖) (𝓝[>] 0) (𝓝 0)

/-- A decreasing integrable radial weight is a mixture of ball indicators up to null sets. -/
theorem radial_lintegral_eq_ball_mixture (hd : 0 < d) {ρ : ℝ → ℝ≥0∞}
    (hρ : Measurable ρ) (hr : AntitoneOn ρ (Ici 0)) (hi : (∫⁻ y : Euclid d, ρ ‖y‖) < ⊤) :
    ∃ r : ℝ → ℝ, Measurable r ∧ (∀ t, 0 ≤ r t) ∧ ∀ g : Euclid d → ℝ≥0∞, Measurable g →
      (∫⁻ y, ρ ‖y‖ * g y) = ∫⁻ t in Ioi (0 : ℝ), ∫⁻ y in Metric.ball 0 (r t), g y := by
  sorry

/-- §5.1. Maximal majorization at each point, with constant equal to the L¹
mass of the decreasing radial majorant. Infinite values at the origin are allowed. -/
theorem dilation_lintegral_le {f : Euclid d → X} (hf : LocallyIntegrable f volume)
    {φ : Euclid d → 𝕜} (hφ : Integrable φ) {ρ : ℝ → ℝ≥0∞} (hρ : Measurable ρ)
    (hanti : AntitoneOn ρ (Ici 0)) (hmass : (∫⁻ y : Euclid d, ρ ‖y‖) < ⊤)
    (hmajor : ∀ᵐ y, ‖φ y‖ₑ ≤ ρ ‖y‖) {x : Euclid d} {M : ℝ≥0∞} (hM : BallAverageBound f x M)
    {ε : ℝ} (hε : 0 < ε) :
    (∫⁻ y, ‖dilateKernel φ ε y‖ₑ * ‖f (x - y)‖ₑ) ≤ (∫⁻ y : Euclid d, ρ ‖y‖) * M := by
  sorry

/-- §5.1. The representative fixes the value at this particular Lebesgue point. -/
theorem convolution_tendsto_at_lebesguePoint {f : Euclid d → X} (hf : LocallyIntegrable f volume)
    {φ : Euclid d → 𝕜} (hφ : Integrable φ) {x : Euclid d}
    (hx : Tendsto (fun r : ℝ => ⨍ y in Metric.ball x r, ‖f y - f x‖) (𝓝[>] 0) (𝓝 0))
    (hkernel : (HasCompactSupport φ ∧ ∃ K : ℝ, ∀ y, ‖φ y‖ ≤ K) ∨
      ∃ (ρ : ℝ → ℝ≥0∞) (M : ℝ≥0), Measurable ρ ∧ AntitoneOn ρ (Ici 0) ∧
        (∫⁻ y : Euclid d, ρ ‖y‖) < ⊤ ∧ (∀ᵐ y, ‖φ y‖ₑ ≤ ρ ‖y‖) ∧ BallAverageBound f x M) :
    Tendsto (fun ε : ℝ => ∫ y, dilateKernel φ ε y • f (x - y)) (𝓝[>] 0) (𝓝 ((∫ y, φ y) • f x)) := by
  sorry

end Convolution

section MaximalEstimates
variable {d : ℕ}

/-- The exact triple-cover constant for every finite family of balls. -/
theorem finite_triple_ball_selection {ι : Type*} (I : Finset ι) (c : ι → Euclid d)
    (r : ι → ℝ) (hr : ∀ i ∈ I, 0 < r i) :
    ∃ J ⊆ I, (J : Set ι).PairwiseDisjoint (fun i => Metric.ball (c i) (r i)) ∧
      ∀ i ∈ I, ∃ j ∈ J, Metric.ball (c i) (r i) ⊆ Metric.ball (c j) (3 * r j) := by
  sorry

/-- Weighted uncentred weak and strong maximal estimates, using the least ball-average
bounds to identify the native uncentred operator on both the input and the weight. -/
theorem weighted_uncentered_maximal (hd : 0 < d) {f : Euclid d → X} {w : Euclid d → ℝ}
    (hf : AEStronglyMeasurable f volume) (hw : Measurable w) (hpos : 0 ≤ w)
    (Mf Mw : Euclid d → ℝ≥0∞)
    (hMf : ∀ x, IsLeast {B | BallAverageBound f x B} (Mf x))
    (hMw : ∀ x, IsLeast {B | BallAverageBound w x B} (Mw x)) :
    let νw := (volume : Measure (Euclid d)).withDensity (fun x => ENNReal.ofReal (w x))
    let νMw := (volume : Measure (Euclid d)).withDensity Mw
    (∀ t : ℝ≥0, 0 < t → t * νw {x | (t : ℝ≥0∞) < Mf x} ≤
      (3 : ℝ≥0∞) ^ d * eLpNorm f 1 νMw) ∧
    (∀ p : ℝ≥0∞, 1 < p → eLpNorm Mf p νw ≤
      (if p = ⊤ then 1 else ENNReal.ofReal ((3 : ℝ) ^ ((d : ℝ) / p.toReal) *
        (p.toReal / (p.toReal - 1)))) * eLpNorm f p νMw) := by
  sorry

/-- A weak bound on the pointwise limsup extends a.e. convergence from a dense subspace.
The directed countable index includes sequences and joint limits of pairs of indices. -/
theorem ae_limit_of_dense_weak_limsup {ι : Type*} [Nonempty ι] [Countable ι] [SemilatticeSup ι]
    [NormedSpace 𝕜 X] [NormedSpace 𝕜 Y] [CompleteSpace Y] {p : ℝ≥0∞}
    (hp : 1 ≤ p) (hfin : p ≠ ⊤) (C : ℝ≥0) (T : ι → X →ₗ[𝕜] (S →ₘ[μ] Y))
    (hlim : ∀ x : X, ∀ t : ℝ≥0, 0 < t →
      (t : ℝ≥0∞) ^ p.toReal *
        μ {s | (t : ℝ≥0∞) < limsup (fun i => ‖(T i x) s‖ₑ) atTop} ≤
        ((C : ℝ≥0∞) * ‖x‖ₑ) ^ p.toReal)
    (D : Submodule 𝕜 X) (hD : Dense (D : Set X))
    (hconv : ∀ x ∈ D, ∀ᵐ s ∂μ, ∃ y : Y, Tendsto (fun i => (T i x) s) atTop (𝓝 y)) :
    ∃! U : X →ₗ[𝕜] (S →ₘ[μ] Y), ∀ x, WeakBound (U x) p (C * ‖x‖ₑ) ∧
      ∀ᵐ s ∂μ, Tendsto (fun i => (T i x) s) atTop (𝓝 ((U x) s)) := by
  sorry
end MaximalEstimates

section Tempered

variable {d : ℕ} [NormedSpace ℂ X] [CompleteSpace X]

/-- §5.2. The translated reflected test is y ↦ g (x - y). -/
def schwartzConvolution (u : 𝓢'(Euclid d, X)) (g : 𝓢(Euclid d, ℂ)) (x : Euclid d) : X :=
  u (SchwartzMap.compSubConstCLM ℂ x
    (SchwartzMap.compCLMOfContinuousLinearEquiv ℂ (ContinuousLinearEquiv.neg ℝ (M := Euclid d)) g))

/-- §5.2. Smoothness and polynomial growth of every derivative. -/
theorem schwartzConvolution_hasTemperateGrowth (u : 𝓢'(Euclid d, X)) (g : 𝓢(Euclid d, ℂ)) :
    (schwartzConvolution u g).HasTemperateGrowth := by
  sorry

open LineDeriv in
/-- Differentiation in x applies the same directional derivatives to the kernel. -/
theorem iteratedFDeriv_schwartzConvolution (u : 𝓢'(Euclid d, X)) (g : 𝓢(Euclid d, ℂ))
    {n : ℕ} (v : Fin n → Euclid d) (x : Euclid d) :
    iteratedFDeriv ℝ n (schwartzConvolution u g) x v = schwartzConvolution u (∂^{v} g) x := by
  sorry

/-- §5.2. The distribution represented by the smooth convolution acts on a test
by first convolving the test with the reflected kernel. -/
theorem schwartzConvolution_pairing (u : 𝓢'(Euclid d, X)) (g φ : 𝓢(Euclid d, ℂ)) :
    let reflected := SchwartzMap.compCLMOfContinuousLinearEquiv ℂ
      (ContinuousLinearEquiv.neg ℝ (M := Euclid d)) g
    (∫ x, φ x • schwartzConvolution u g x) =
      u (SchwartzMap.convolution (ContinuousLinearMap.lsmul ℂ ℂ) reflected φ) := by
  sorry

/-- §5.2. The same sequence converges on every Schwartz test. -/
theorem exists_compactSmooth_tendsto_tempered (u : 𝓢'(Euclid d, X)) :
    ∃ f : ℕ → Euclid d → X, (∀ n, ContDiff ℝ ∞ (f n) ∧ HasCompactSupport (f n)) ∧
      ∀ φ : 𝓢(Euclid d, ℂ), Tendsto (fun n => ∫ x, φ x • f n x) atTop (𝓝 (u φ)) := by
  sorry

end Tempered

/-! ## Fourier type -/

section Fourier

variable [NormedSpace ℂ X] [CompleteSpace X] {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]

/-- Tau Ceti's Fourier bound on Euclidean space of dimension `d`. -/
abbrev FourierBound (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    (d : ℕ) (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)] (A : ℝ≥0) : Prop :=
  TauCeti.FourierBound X (Euclid d) p q A

/-- Agreement on scalar tensors determines the integral transform on all of L¹ ∩ Lᵖ. -/
theorem fourier_agrees_of_extendsOnTensors {d : ℕ} (hfin : p ≠ ⊤)
    (T : Lp ℂ p (volume : Measure (Euclid d)) →L[ℂ] Lp ℂ q (volume : Measure (Euclid d)))
    (U : Lp X p (volume : Measure (Euclid d)) →L[ℂ] Lp X q (volume : Measure (Euclid d)))
    (hT : ∀ φ : Lp ℂ p (volume : Measure (Euclid d)), Integrable (φ : Euclid d → ℂ) →
      (T φ : Euclid d → ℂ) =ᵐ[volume] 𝓕 (φ : Euclid d → ℂ)) (hU : ExtendsOnTensors T U) :
    ∀ f : Lp X p (volume : Measure (Euclid d)), Integrable (f : Euclid d → X) →
      (U f : Euclid d → X) =ᵐ[volume] 𝓕 (f : Euclid d → X) := by
  sorry

/-- An integrable transform recovers the prescribed value at every Lebesgue point. -/
theorem fourierInv_fourier_at_lebesgueValue {d : ℕ} {f : Euclid d → X}
    (hf : Integrable f) (hg : Integrable (𝓕 f)) {x : Euclid d} {v : X}
    (hx : BallLebesgueValue f x v) : 𝓕⁻ (𝓕 f) x = v := by
  sorry

/-- Finite sums of compactly supported scalar smooth functions times vectors approximate
simultaneously in both finite Lᵖ norms. -/
theorem compactSmooth_dense_two_exponents {d : ℕ} {a b : ℝ≥0∞}
    (ha : 1 ≤ a) (hb : 1 ≤ b) (ha' : a ≠ ⊤) (hb' : b ≠ ⊤) {f : Euclid d → X}
    (hfa : MemLp f a volume) (hfb : MemLp f b volume) :
    ∃ φ : ℕ → 𝓢(Euclid d, X), (∀ n, HasCompactSupport (φ n) ∧
      ∃ (m : ℕ) (ψ : Fin m → 𝓢(Euclid d, ℂ)) (v : Fin m → X),
        (∀ j, HasCompactSupport (ψ j)) ∧ ∀ x, φ n x = ∑ j, ψ j x • v j) ∧
      Tendsto (fun n => eLpNorm (fun x => φ n x - f x) a volume) atTop (𝓝 0) ∧
      Tendsto (fun n => eLpNorm (fun x => φ n x - f x) b volume) atTop (𝓝 0) := by
  sorry

/-- Interpolation with the L¹ endpoint lowers the Fourier exponent on a fixed fibre. -/
theorem fourierBound_lowerExponent {d : ℕ} {a b : ℝ≥0∞} [Fact (1 ≤ a)] [Fact (1 ≤ b)]
    (hp : 1 < p) (h₂ : p ≤ 2) (hpq : p⁻¹ + q⁻¹ = 1) (ha : a ≤ p)
    (hab : a⁻¹ + b⁻¹ = 1) {A : ℝ≥0} (h : FourierBound X d p q A) :
    FourierBound X d a b (A ^ (q.toReal * (b⁻¹).toReal)) := by
  sorry

/-- The finite-coordinate obstruction and the mixed-norm estimate give the Fourier
range of every infinite-dimensional scalar Lʳ fibre, including r = ∞. -/
theorem fourierBound_lp_iff {d : ℕ} (hd : 0 < d) {r : ℝ≥0∞} [Fact (1 ≤ r)]
    (hp : 1 < p) (h₂ : p ≤ 2) (hpq : p⁻¹ + q⁻¹ = 1)
    (hdim : ¬ Module.Finite ℂ (Lp ℂ r μ)) :
    (∃ A, FourierBound (Lp ℂ r μ) d p q A) ↔ p ≤ r ∧ r ≤ q := by
  sorry

/-- §7.1. Existence in dimension one is equivalent to existence in any positive
dimension. Written for each bound, the two implications also give the norm comparison. -/
theorem fourierBound_dimension {d : ℕ} (hd : 0 < d) (hp : p ≤ 2) (hpq : p⁻¹ + q⁻¹ = 1)
    (A : ℝ≥0) :
    (FourierBound X 1 p q A → FourierBound X d p q (A ^ d)) ∧
    (FourierBound X d p q A → FourierBound X 1 p q
      (A * Real.toNNReal (((q.toReal ^ (q⁻¹).toReal) / (p.toReal ^ (p⁻¹).toReal))
        ^ (((d : ℝ) - 1) / 2)))) := by
  sorry

/-- §7.2. Testing all bounds gives equality of the optimal constants of X and its dual. -/
theorem fourierBound_strongDual {d : ℕ} (hd : 0 < d) (hp : p ≤ 2)
    (hpq : p⁻¹ + q⁻¹ = 1) (A : ℝ≥0) :
    FourierBound X d p q A ↔ FourierBound (StrongDual ℂ X) d p q A := by
  sorry

def TorusBound (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    (d : ℕ) (p q : ℝ≥0∞) (A : ℝ≥0) : Prop :=
  ∀ f : UnitAddTorus (Fin d) → X, MemLp f p volume →
    eLpNorm (UnitAddTorus.mFourierCoeff f) q Measure.count ≤ A * eLpNorm f p volume

/-- Scalar Fourier coefficients on the torus with normalized Haar measure satisfy Hausdorff–Young
with constant one, including the L¹ and Parseval endpoints. -/
theorem torusBound_scalar {d : ℕ} (hp : p ≤ 2) (hpq : p⁻¹ + q⁻¹ = 1) :
    TorusBound ℂ d p q 1 := by
  sorry

def LatticeBound (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    (d : ℕ) (p q : ℝ≥0∞) (A : ℝ≥0) : Prop :=
  ∀ c : (Fin d → ℤ) →₀ X,
    eLpNorm (fun t => c.sum (fun n x => UnitAddTorus.mFourier n t • x)) q volume ≤
      A * eLpNorm c p Measure.count

/-- The periodic sum of powers of sinc in the torus comparison. -/
def sincLower (r : ℝ) : ℝ :=
  ⨅ t : Set.Icc (0 : ℝ) 1, ∑' m : ℤ, |Real.sinc (Real.pi * ((t : ℝ) + m))| ^ r

/-- §7.2. Quantitative comparison with the normalized Haar measure on the unit torus. -/
theorem fourierBound_torus_comparison {d : ℕ} (hd : 0 < d) (hp₁ : 1 < p) (hp₂ : p ≤ 2)
    (hpq : p⁻¹ + q⁻¹ = 1) (A : ℝ≥0) :
    (TorusBound X d p q A → FourierBound X d p q A) ∧
    (FourierBound X d p q A → TorusBound X d p q
      (A * Real.toNNReal ((sincLower q.toReal) ^ (-(d : ℝ) / q.toReal)))) := by
  sorry

/-- §7.2. Analysis and synthesis have conjugate exponents. -/
theorem fourierBound_torus_lattice {d : ℕ} (hd : 0 < d) (hp₁ : 1 < p) (hp₂ : p ≤ 2)
    (hpq : p⁻¹ + q⁻¹ = 1) :
    ((∃ A, FourierBound X d p q A) ↔ ∃ A, TorusBound X d p q A) ∧
    ((∃ A, FourierBound X d p q A) ↔ ∃ A, LatticeBound X d p q A) ∧
    (∀ A, TorusBound X d p q A ↔ LatticeBound (StrongDual ℂ X) d p q A) ∧
    (∀ A, LatticeBound X d p q A ↔ TorusBound (StrongDual ℂ X) d p q A) := by
  sorry

end Fourier

section Peetre

open TauCeti.CompatibleCouple

/-- §7.3. Peetre's real-to-complex and complex-to-real embeddings are the identity in
the sum space. The second real-method exponent is the conjugate of the first. -/
theorem peetre_embeddings {X₀ X₁ V : Type*}
    [NormedAddCommGroup X₀] [NormedSpace ℂ X₀] [CompleteSpace X₀]
    [NormedAddCommGroup X₁] [NormedSpace ℂ X₁] [CompleteSpace X₁]
    [AddCommGroup V] [Module ℂ V] [TopologicalSpace V] [ContinuousAdd V] [T1Space V]
    (C : TauCeti.CompatibleCouple ℂ X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    {p₀ p₁ p q₀ q₁ q : ℝ≥0∞} [Fact (1 ≤ p₀)] [Fact (1 ≤ p₁)] [Fact (1 ≤ p)]
    [Fact (1 ≤ q₀)] [Fact (1 ≤ q₁)] [Fact (1 ≤ q)]
    (hp₀ : p₀ ≤ 2) (hp₁ : p₁ ≤ 2) (h₀ : p₀.HolderConjugate q₀)
    (h₁ : p₁.HolderConjugate q₁) (hq : p.HolderConjugate q)
    (hp : (p⁻¹).toReal = (1 - θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal)
    {A₀ A₁ : ℝ≥0} (hX₀ : TauCeti.FourierBound X₀ ℝ p₀ q₀ A₀)
    (hX₁ : TauCeti.FourierBound X₁ ℝ p₁ q₁ A₁) :
    ∃ (i : C.KMethodSpace θ p →L[ℂ] C.ComplexMethodSpace θ)
      (j : C.ComplexMethodSpace θ →L[ℂ] C.KMethodSpace θ q),
      (∀ x, ComplexMethodSpace.toSum (i x) = KMethodSpace.toSum x) ∧
      (∀ y, KMethodSpace.toSum (j y) = ComplexMethodSpace.toSum y) := by sorry

end Peetre

section FourierCores
variable {d : ℕ} [NormedSpace ℂ X] [CompleteSpace X]

/-- Joint approximation in Lᵖ and in the transported L¹ norm of the inverse Fourier image. -/
theorem fourierGraph_approximation (hd : 0 < d) {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ⊤)
    {f g : Euclid d → X} (hf : MemLp f p volume) (hg : Integrable g) (hfg : f =ᵐ[volume] 𝓕⁻ g) :
    let D : Set (Euclid d → X) := {u | ContDiff ℝ ∞ u ∧ HasCompactSupport u}
    let D₀ := {u ∈ D | 0 ∉ tsupport u}
    let approximates := fun A : Set (Euclid d → X) => ∃ u v : ℕ → Euclid d → X,
      (∀ n, u n ∈ A ∧ Integrable (v n) ∧ u n =ᵐ[volume] 𝓕⁻ (v n)) ∧
      Tendsto (fun n => eLpNorm (u n - f) p volume) atTop (𝓝 0) ∧
      Tendsto (fun n => eLpNorm (v n - g) 1 volume) atTop (𝓝 0)
    approximates D ∧ approximates ((fun u => 𝓕⁻ u) '' D) ∧
      (1 < p → approximates ((fun u => 𝓕⁻ u) '' D₀)) := by
  sorry

/-- The periodic sinc sum has its minimum at the half-period for every real r ≥ 2. -/
theorem sincLower_eq_half_period {r : ℝ} (hr : 2 ≤ r) :
    sincLower r = ∑' m : ℤ, |Real.sinc (Real.pi * (1 / 2 + (m : ℝ)))| ^ r := by
  sorry

end FourierCores

section FourierCubes
variable {d : ℕ} [NormedSpace ℂ X] [CompleteSpace X]

/-- Transference on finitely many scaled lattice cubes, with both constants. -/
theorem fourier_cube_transference (hd : 0 < d) {p q : ℝ≥0∞} (hp : 1 < p) (h₂ : p ≤ 2)
    (hpq : p⁻¹ + q⁻¹ = 1) {a : ℝ} (ha : 0 < a) (c : (Fin d → ℤ) →₀ X) :
    let f := fun t : Euclid d => c.sum (fun k x =>
      Set.indicator {u : Euclid d | ∀ j, (u j)/a + k j ∈ Icc (0 : ℝ) 1}
        (fun _ => (a ^ (-(d : ℝ) / p.toReal) : ℝ) • x) t)
    let P := fun t : UnitAddTorus (Fin d) => c.sum (fun k x => UnitAddTorus.mFourier k t • x)
    ENNReal.ofReal ((sincLower q.toReal) ^ ((d : ℝ) / q.toReal)) * eLpNorm P q volume ≤
      eLpNorm (𝓕 f) q volume ∧ eLpNorm (𝓕 f) q volume ≤ eLpNorm P q volume := by
  sorry

end FourierCubes

/-! ## Sobolev spaces and differentiability -/

section Sobolev

variable {d : ℕ} [NormedSpace ℝ X]

/-- The distributional derivative in the constant directions v. Taking coordinate
vectors with multiplicities represents a multi-index, including the empty one. -/
def HasWeakPartialOn [CompleteSpace X] (D : Set (Euclid d)) {n : ℕ} (v : Fin n → Euclid d)
    (f g : Euclid d → X) : Prop :=
  LocallyIntegrableOn f D volume ∧ LocallyIntegrableOn g D volume ∧
    ∀ φ : Euclid d → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ D →
      (∫ x in D, φ x • g x) =
        ((-1 : ℝ) ^ n) • ∫ x in D, (iteratedFDeriv ℝ n φ x v) • f x

variable [CompleteSpace X]

/-- On the whole space, compactly supported tests and Schwartz tests detect the same
individual weak derivative, even when intermediate derivatives are unavailable. -/
theorem hasWeakPartialOn_univ_iff_schwartz {p : ℝ≥0∞} (hp : 1 ≤ p) {n : ℕ}
    (v : Fin n → Euclid d) {f g : Euclid d → X} (hf : MemLp f p volume) (hg : MemLp g p volume) :
    HasWeakPartialOn univ v f g ↔ ∀ φ : 𝓢(Euclid d, ℝ),
      (∫ x, φ x • g x) = ((-1 : ℝ) ^ n) • ∫ x, (iteratedFDeriv ℝ n φ x v) • f x := by
  sorry

/-- The multi-index criterion for the global graph space in §6.1. -/
def MemSobolev (D : Set (Euclid d)) (k : ℕ) (p : ℝ≥0∞) (f : Euclid d → X) : Prop :=
  MemLp f p (volume.restrict D) ∧ ∀ n ≤ k, ∀ v : Fin n → Euclid d,
    ∃ g, MemLp g p (volume.restrict D) ∧ HasWeakPartialOn D v f g

abbrev sobolevBaseLp (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X]
    (D : Opens (Euclid d)) (p : ℝ≥0∞) [Fact (1 ≤ p)] :=
  ContinuousLinearMap.id ℝ (Lp X p ((volume : Measure (Euclid d)).restrict (D : Set (Euclid d))))

/-- A stage in the iterated weak-derivative graph. The top field takes values
in X at order zero and in successive spaces of continuous linear maps thereafter. -/
structure SobolevGraphStage (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X]
    (D : Opens (Euclid d)) (p : ℝ≥0∞) [Fact (1 ≤ p)] where
  Carrier : Type u
  TopField : Type u
  [carrierGroup : NormedAddCommGroup Carrier]
  [carrierModule : NormedSpace ℝ Carrier]
  [carrierComplete : CompleteSpace Carrier]
  [topGroup : NormedAddCommGroup TopField]
  [topModule : NormedSpace ℝ TopField]
  [topComplete : CompleteSpace TopField]
  value : Carrier →L[ℝ] Lp X p (volume.restrict (D : Set (Euclid d)))
  highest : Carrier →L[ℝ] Lp TopField p (volume.restrict (D : Set (Euclid d)))

attribute [instance] SobolevGraphStage.carrierGroup SobolevGraphStage.carrierModule
  SobolevGraphStage.carrierComplete SobolevGraphStage.topGroup SobolevGraphStage.topModule
  SobolevGraphStage.topComplete

/-- Adjoin a weak derivative of the highest field and keep the underlying function. -/
def SobolevGraphStage.next {D : Opens (Euclid d)} {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (A : SobolevGraphStage X D p) : SobolevGraphStage X D p where
  Carrier := TauCeti.WeakDerivStep volume D p A.highest
  TopField := Euclid d →L[ℝ] A.TopField
  value := A.value.comp (TauCeti.WeakDerivStep.prevL A.highest)
  highest := TauCeti.WeakDerivStep.weakFDerivL A.highest

def sobolevGraph (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    (D : Opens (Euclid d)) (p : ℝ≥0∞) [Fact (1 ≤ p)] : ℕ → SobolevGraphStage X D p
  | 0 => { Carrier := Lp X p (volume.restrict (D : Set (Euclid d))), TopField := X,
           value := sobolevBaseLp X D p, highest := sobolevBaseLp X D p }
  | k + 1 => (sobolevGraph X D p k).next

/-- Ordered coordinate words index the multi-indices of order at most k exactly once. -/
abbrev CoordinateWord (d k : ℕ) := (n : Fin (k + 1)) × {i : Fin n.val → Fin d // Monotone i}

/-- The graph realizes precisely the functions with all weak partials through order k. -/
theorem memSobolev_iff_graph {p : ℝ≥0∞} [Fact (1 ≤ p)] (D : Opens (Euclid d)) (k : ℕ)
    (f : Lp X p (volume.restrict (D : Set (Euclid d)))) :
    MemSobolev (D : Set (Euclid d)) k p f ↔
      ∃! u : (sobolevGraph X D p k).Carrier, (sobolevGraph X D p k).value u = f := by
  sorry

open scoped Classical in
/-- Weak coordinate derivatives are linear over the scalar field of the fibre.
Their joint image is closed and the sum of their norms, including order zero, gives
an equivalent norm on the graph. -/
theorem sobolevGraph_coordinateNorm [NormedSpace 𝕜 X] [IsScalarTower ℝ 𝕜 X]
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (D : Opens (Euclid d)) (k : ℕ) :
    let G := sobolevGraph X D p k
    ∃ h𝕜 : NormedSpace 𝕜 G.Carrier,
      IsScalarTower ℝ 𝕜 G.Carrier ∧
      (∀ (c : 𝕜) (u : G.Carrier), G.value (c • u) = c • G.value u) ∧
      ∃ P : CoordinateWord d k → G.Carrier →L[𝕜] Lp X p (volume.restrict (D : Set (Euclid d))),
        (∀ u a, HasWeakPartialOn (D : Set (Euclid d))
          (fun j => EuclideanSpace.single (a.2.1 j) (1 : ℝ)) (G.value u) (P a u)) ∧
        IsClosed (Set.range (fun u : G.Carrier => fun a => P a u)) ∧
        ∃ A B : ℝ≥0, ∀ u, ‖u‖ ≤ A * ∑ a, ‖P a u‖ ∧ (∑ a, ‖P a u‖) ≤ B * ‖u‖ := by
  sorry

/-- A finite sum of constant-coefficient directional derivatives. A family of
operators can share its list of derivatives by giving missing terms coefficient zero. -/
def differentialSum {N : ℕ} (n : Fin N → ℕ) (v : (j : Fin N) → Fin (n j) → Euclid d)
    (c : Fin N → 𝕜) {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedSpace 𝕜 F]
    (f : Euclid d → F) (x : Euclid d) : F :=
  ∑ j, c j • iteratedFDeriv ℝ (n j) f x (v j)

/-- §5.4. Simultaneous graph approximation assumes only the specified weak
combinations of derivatives belong to Lᵖ. -/
theorem exists_graph_approximation [NormedSpace 𝕜 X] [IsScalarTower ℝ 𝕜 X]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ⊤) {m N : ℕ}
    (n : Fin N → ℕ) (v : (j : Fin N) → Fin (n j) → Euclid d) (c : Fin m → Fin N → 𝕜)
    {f : Euclid d → X} {g : Fin m → Euclid d → X} (hf : MemLp f p volume)
    (hg : ∀ i, MemLp (g i) p volume)
    (hw : ∀ i (φ : Euclid d → 𝕜), ContDiff ℝ ∞ φ → HasCompactSupport φ →
      (∫ x, φ x • g i x) = ∫ x, differentialSum n v (fun j => (-1) ^ n j * c i j) φ x • f x) :
    ∃ u : ℕ → Euclid d → X, (∀ k, ContDiff ℝ ∞ (u k) ∧ HasCompactSupport (u k)) ∧
      Tendsto (fun k => eLpNorm (u k - f) p volume) atTop (𝓝 0) ∧
      ∀ i, Tendsto (fun k => eLpNorm (differentialSum n v (c i) (u k) - g i) p volume)
        atTop (𝓝 0) := by
  sorry

/-- On the whole space the higher-order graph has a dense smooth compactly supported core. -/
theorem sobolevGraph_dense_compactSmooth {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤) (k : ℕ) :
    let G := sobolevGraph X (⊤ : Opens (Euclid d)) p k
    Dense {u : G.Carrier | ∃ φ : Euclid d → X, ContDiff ℝ ∞ φ ∧ HasCompactSupport φ ∧
      (G.value u : Euclid d → X) =ᵐ[volume] φ} := by
  sorry

/-- §6.2. A single directional weak derivative controls its difference quotients,
including at p = 1 and p = ∞. -/
theorem differenceQuotient_le {p : ℝ≥0∞} (hp : 1 ≤ p) (v : Euclid d) {t : ℝ} (ht : t ≠ 0)
    {f g : Euclid d → X} (hf : MemLp f p volume) (hg : MemLp g p volume)
    (hweak : TauCeti.HasWeakLineDerivOn volume ⊤ f g v) :
    eLpNorm (fun x => t⁻¹ • (f (x + t • v) - f x)) p volume ≤ eLpNorm g p volume := by
  sorry

/-- The p-th power of the fractional Sobolev seminorm, with zero on the diagonal. -/
def fractionalEnergy (D : Set (Euclid d)) (s : ℝ) (p : ℝ≥0∞) (f : Euclid d → X) : ℝ≥0∞ :=
  ∫⁻ x in D, ∫⁻ y in D,
    if x = y then 0 else ‖f x - f y‖ₑ ^ p.toReal / ‖x - y‖ₑ ^ ((d : ℝ) + s * p.toReal)

/-- The finite-energy subspace on an open set is complete for its inhomogeneous norm. -/
theorem fractionalSobolev_complete [NormedSpace 𝕜 X] (D : Opens (Euclid d)) {s : ℝ}
    (hs : s ∈ Ioo 0 1) {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤) :
    let μD := (volume : Measure (Euclid d)).restrict (D : Set (Euclid d))
    ∃ W : Submodule 𝕜 (Lp X p μD),
      (∀ f : Lp X p μD, f ∈ W ↔ fractionalEnergy (D : Set (Euclid d)) s p f < ⊤) ∧
      ∃ N : AddGroupNorm W,
        (∀ (c : 𝕜) u, N (c • u) = ‖c‖ * N u) ∧
        (∀ u : W, ENNReal.ofReal (N u) =
          ‖u.1‖ₑ + fractionalEnergy (D : Set (Euclid d)) s p u.1 ^ (1 / p.toReal)) ∧
        @CompleteSpace W N.toNormedAddCommGroup.toMetricSpace.toPseudoMetricSpace.toUniformSpace := by
  sorry

/-- §6.3. This identity also holds for p = 1 and is the translation estimate
used in identifying the fractional space with the real interpolation space. -/
theorem fractionalEnergy_eq_translation {s : ℝ} (hs : s ∈ Ioo 0 1) {p : ℝ≥0∞}
    (hp : 1 ≤ p) (hp' : p ≠ ⊤) {f : Euclid d → X} (hf : MemLp f p volume) :
    fractionalEnergy univ s p f = ∫⁻ h : Euclid d,
      if h = 0 then 0 else eLpNorm (fun x => f (x + h) - f x) p volume ^ p.toReal /
        ‖h‖ₑ ^ ((d : ℝ) + s * p.toReal) := by
  sorry

end Sobolev

/-- A fine family of uncentred intervals covers a set of finite measure up to an
arbitrarily small error by a finite disjoint subfamily. -/
theorem exists_finset_disjoint_balls {ι : Type*} (c : ι → ℝ) (r : ι → ℝ) {s : Set ℝ}
    (hs : volume s < ⊤)
    (hf : ∀ x ∈ s, ∀ δ : ℝ, 0 < δ → ∃ i, r i < δ ∧ x ∈ Metric.ball (c i) (r i))
    {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ F : Finset ι, (F : Set ι).PairwiseDisjoint (fun i => Metric.ball (c i) (r i)) ∧
      volume (s \ ⋃ i ∈ F, Metric.ball (c i) (r i)) < ε := by
  sorry

section SobolevConsequences
variable {d : ℕ} [NormedSpace ℝ X] [CompleteSpace X]

/-- Interval increments determine a unique operator. Its norm is the best Lipschitz constant. -/
theorem lipschitz_interval_increment_operator {a b : ℝ} (hab : a < b) (f : ℝ → X)
    {K : ℝ≥0} (hLip : LipschitzOnWith K f (Icc a b)) :
    let m := (volume : Measure ℝ).restrict (Ioc a b)
    let increments := fun T : Lp ℝ 1 m →L[ℝ] X => ∀ s ∈ Icc a b, ∀ t ∈ Icc s b,
      T (indicatorConstLp (μ := m) 1 measurableSet_Ioc (measure_ne_top m (Ioc s t)) (1 : ℝ)) = f t - f s
    (∃! T, increments T) ∧ ∀ T, increments T →
      IsLeast {k : ℝ≥0 | LipschitzOnWith k f (Icc a b)} ‖T‖₊ := by
  sorry

/-- The absolutely continuous variation clock has a Lipschitz inverse and makes the curve Lipschitz. -/
theorem ac_variation_reparametrization (f : ℝ → X) (hf : AbsolutelyContinuousOnInterval f 0 1) :
    let V := variationOnFromTo f (Icc (0 : ℝ) 1) 0
    let h := fun t => (V t + t) / (V 1 + 1)
    StrictMonoOn h (Icc 0 1) ∧
      ∃ g : ℝ → ℝ, MapsTo h (Icc 0 1) (Icc 0 1) ∧ MapsTo g (Icc 0 1) (Icc 0 1) ∧
        LeftInvOn g h (Icc 0 1) ∧ RightInvOn g h (Icc 0 1) ∧
        LipschitzOnWith (V 1 + 1).toNNReal g (Icc 0 1) ∧
        LipschitzOnWith (V 1 + 1).toNNReal (f ∘ g) (Icc 0 1) := by
  sorry

/-- The Stieltjes measure of the constant extension has absolutely continuous variation. -/
theorem variation_incrementVectorMeasure_absolutelyContinuous {X : Type*} [NormedAddCommGroup X]
    [NormedSpace ℝ X] [CompleteSpace X] {a b : ℝ} (hab : a ≤ b) {f : ℝ → X}
    (hf : AbsolutelyContinuousOnInterval f a b) :
    let F : ℝ → X := fun t => f (max a (min b t))
    ∃ hF : BoundedVariationOn F univ, hF.vectorMeasure.variation ≪ volume.restrict (Icc a b) := by
  sorry

end SobolevConsequences

/-! ## Conditional expectations -/

section ConditionalExpectation

variable {Ω : Type*} {mΩ m : MeasurableSpace Ω} {P : Measure[mΩ] Ω} [NormedSpace ℝ X]

def RelativelyIntegrable (m : MeasurableSpace Ω) (f : Ω → X) (P : Measure[mΩ] Ω) : Prop :=
  ∃ A : ℕ → Set Ω, (∀ n, MeasurableSet[m] (A n)) ∧ (⋃ n, A n) = univ ∧
    ∀ n, IntegrableOn f (A n) P

/-- A conditioning-measurable representative has sigma-finite support for the
trimmed measure. Equality with the representative is taken in the ambient measure. -/
def IsRelativeCondExp [CompleteSpace X] (hm : m ≤ mΩ) (f g : Ω → X) (P : Measure[mΩ] Ω) : Prop :=
  (∃ g₀ : Ω → X, FinStronglyMeasurable g₀ (P.trim hm) ∧ g =ᵐ[P] g₀) ∧
  ∀ A : Set Ω, MeasurableSet[m] A → IntegrableOn f A P → IntegrableOn g A P →
    (∫ x in A, g x ∂P) = ∫ x in A, f x ∂P

variable [CompleteSpace X]

/-- §1.1. Uniqueness on arbitrary measures and inheritance of local integrability. -/
theorem relativeCondExp_unique (hm : m ≤ mΩ) {f g g' : Ω → X}
    (hf : RelativelyIntegrable m f P) (hg : IsRelativeCondExp hm f g P)
    (hg' : IsRelativeCondExp hm f g' P) :
    g =ᵐ[P] g' ∧ ∀ A : Set Ω, MeasurableSet[m] A → IntegrableOn f A P → IntegrableOn g A P := by
  sorry

/-- §1.2. Finite integrable pieces agree with native conditional expectations
after extension by zero. The unrestricted event identity uses the same relation. -/
theorem exists_relativeCondExp (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)]
    {f : Ω → X} (hf : RelativelyIntegrable m f P) :
    ∃ g : Ω → X, IsRelativeCondExp hm f g P ∧ ∀ A : Set Ω, MeasurableSet[m] A →
      IsRelativeCondExp hm (A.indicator f) (A.indicator g) P ∧
      (IntegrableOn f A P → A.indicator g =ᵐ[P] P[A.indicator f | m]) := by
  sorry

/-- On a countable partition the relative expectation is the average on each cell.
An infinite-measure cell must have input integral zero. -/
theorem relativeCondExp_on_countable_partition {ι : Type*} [Countable ι] (cell : Ω → ι)
    (hm : MeasurableSpace.comap cell ⊤ ≤ mΩ) {f g : Ω → X}
    (hf : ∀ i, IntegrableOn f (cell ⁻¹' {i}) P) :
    let A := fun i : ι => cell ⁻¹' {i}
    IsRelativeCondExp hm f g P ↔
      (∀ i, P (A i) = ⊤ → (∫ x in A i, f x ∂P) = 0) ∧
      g =ᵐ[P] fun x => ⨍ y in A (cell x), f y ∂P := by
  sorry

/-- §1.2. The contraction extends to Lᵖ even on an infinite ambient measure. -/
theorem relativeCondExp_eLpNorm_le (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ⊤) {f g : Ω → X}
    (hf : MemLp f p P) (hg : IsRelativeCondExp hm f g P) :
    eLpNorm g p P ≤ eLpNorm f p P := by
  sorry

/-- §1.4. Independence is from the joint information in the input and the
conditioning sigma-algebra. The input may be only relatively integrable. -/
theorem relativeCondExp_sup_of_indep [IsProbabilityMeasure P]
    {mG : MeasurableSpace Ω} (hm : m ≤ mΩ) (hG : mG ≤ mΩ)
    (f f₀ g : Ω → X) (hf₀ : StronglyMeasurable[mΩ] f₀) (hf : f =ᵐ[P] f₀)
    (hint : RelativelyIntegrable m f P)
    (hind : ProbabilityTheory.Indep mG (MeasurableSpace.comap f₀ (borel X) ⊔ m) P)
    (hg : IsRelativeCondExp hm f g P) :
    IsRelativeCondExp (sup_le hm hG) f g P := by
  sorry

end ConditionalExpectation

section ConditionalIdentities
variable {Ω : Type*} {mΩ m : MeasurableSpace Ω} {P : Measure[mΩ] Ω}
  [NormedSpace ℝ X] [CompleteSpace X]

/-- It suffices to test all measurable subsets of the pieces of one common exhaustion. -/
theorem relativeCondExp_iff_on_cover (hm : m ≤ mΩ) {f g : Ω → X}
    (hg : ∃ g₀ : Ω → X, FinStronglyMeasurable g₀ (P.trim hm) ∧ g =ᵐ[P] g₀)
    (A : ℕ → Set Ω) (hA : ∀ n, MeasurableSet[m] (A n)) (hc : ⋃ n, A n = univ)
    (hint : ∀ n, IntegrableOn f (A n) P ∧ IntegrableOn g (A n) P) :
    IsRelativeCondExp hm f g P ↔ ∀ n B, MeasurableSet[m] B → B ⊆ A n →
      (∫ x in B, g x ∂P) = ∫ x in B, f x ∂P := by
  sorry

/-- Order is inherited whenever both relative expectations exist, on arbitrary measures. -/
theorem relativeCondExp_mono (hm : m ≤ mΩ) {f h g k : Ω → ℝ}
    (hf : RelativelyIntegrable m f P) (hh : RelativelyIntegrable m h P)
    (hg : IsRelativeCondExp hm f g P) (hk : IsRelativeCondExp hm h k P) (hle : f ≤ᵐ[P] h) :
    g ≤ᵐ[P] k := by
  sorry

/-- Monotone convergence on a conditioning exhaustion. -/
theorem relativeCondExp_monotone_limit (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)]
    {f g : ℕ → Ω → ℝ} {F G : Ω → ℝ} (hint : RelativelyIntegrable m F P)
    (hseq : ∀ n, RelativelyIntegrable m (f n) P) (hg : ∀ n, IsRelativeCondExp hm (f n) (g n) P)
    (hG : IsRelativeCondExp hm F G P) (hpos : 0 ≤ᵐ[P] f 0)
    (hlim : ∀ᵐ x ∂P, Monotone (fun n => f n x) ∧ Tendsto (fun n => f n x) atTop (𝓝 (F x))) :
    ∀ᵐ x ∂P, Monotone (fun n => g n x) ∧ Tendsto (fun n => g n x) atTop (𝓝 (G x)) := by
  sorry

/-- Jensen on each finite conditioning piece works also for convex functions nonzero at zero. -/
theorem relativeCondExp_jensen (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)] (φ : X → ℝ)
    (hc : ConvexOn ℝ univ φ) (hl : LowerSemicontinuous φ) {f g : Ω → X} {k : Ω → ℝ}
    (hf : RelativelyIntegrable m f P) (hi : RelativelyIntegrable m (φ ∘ f) P)
    (hg : IsRelativeCondExp hm f g P) (hk : IsRelativeCondExp hm (φ ∘ f) k P) :
    (φ ∘ g) ≤ᵐ[P] k := by
  sorry

/-- Taking out an unbounded measurable factor of a bounded bilinear map. -/
theorem relativeCondExp_bilin [NormedSpace ℝ Y] [CompleteSpace Y] {Z : Type*}
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] [CompleteSpace Z]
    (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)] (B : Y →L[ℝ] X →L[ℝ] Z)
    {a : Ω → Y} (ha : AEStronglyMeasurable[m] a P) {f g : Ω → X}
    (hf : RelativelyIntegrable m f P) (hg : IsRelativeCondExp hm f g P) :
    RelativelyIntegrable m (fun x => B (a x) (f x)) P ∧
      IsRelativeCondExp hm (fun x => B (a x) (f x)) (fun x => B (a x) (g x)) P := by
  sorry

/-- Tower property on the conditioning sets that integrate the original function. -/
theorem relativeCondExp_tower {m₀ : MeasurableSpace Ω} (h₀ : m₀ ≤ m) (hm : m ≤ mΩ)
    [SigmaFinite (P.trim (h₀.trans hm))] {f g k : Ω → X} (hf : RelativelyIntegrable m₀ f P)
    (hg : IsRelativeCondExp hm f g P) (hk : IsRelativeCondExp (h₀.trans hm) f k P) :
    RelativelyIntegrable m₀ g P ∧ IsRelativeCondExp (h₀.trans hm) g k P := by
  sorry

/-- Each coordinate conditions to the mean if the coordinate/mean joint laws agree.
Exchangeability of the finite sample implies that hypothesis. -/
theorem relativeCondExp_sampleMean [IsProbabilityMeasure P] {n : ℕ} (ξ : Fin (n+1) → Ω → X)
    (hξ : ∀ j, StronglyMeasurable[mΩ] (ξ j)) :
    let M := fun x => ((n+1 : ℕ) : ℝ)⁻¹ • ∑ j, ξ j x
    let mM := MeasurableSpace.comap M (borel X)
    let law := fun j => @Measure.map Ω (X × X) mΩ (borel _) (fun x => (ξ j x, M x)) P
    ∀ (hmM : mM ≤ mΩ), RelativelyIntegrable mM (ξ 0) P →
      (∀ j, law j = law 0) →
      ∀ j, RelativelyIntegrable mM (ξ j) P ∧ IsRelativeCondExp hmM (ξ j) M P := by
  sorry

/-- Uniform tails and concentration on a set measurable for every conditioning algebra. -/
theorem relativeCondExp_uniform_integrability {ι : Type*} (hm : m ≤ mΩ)
    [SigmaFinite (P.trim hm)] (F : ι → MeasurableSpace Ω) (hF : ∀ i, F i ≤ mΩ)
    (hcommon : ∀ i, m ≤ F i) {p : ℝ≥0∞} (hp : 1 ≤ p) (hfin : p ≠ ⊤)
    {f : Ω → X} {g : ι → Ω → X} (hf : MemLp f p P) (hg : ∀ i, IsRelativeCondExp (hF i) f (g i) P)
    {ε : ℝ≥0∞} (hε : 0 < ε) :
    (∃ K : ℕ, ∀ i, ∫⁻ x in {x | (K : ℝ≥0∞) ≤ ‖g i x‖ₑ ^ p.toReal},
      ‖g i x‖ₑ ^ p.toReal ∂P < ε) ∧
    ∃ B, MeasurableSet[m] B ∧ P B < ⊤ ∧ ∀ i, ∫⁻ x in Bᶜ, ‖g i x‖ₑ ^ p.toReal ∂P < ε := by
  sorry

end ConditionalIdentities

section ConditionalLimits
variable {Ω : Type*} {mΩ m : MeasurableSpace Ω} {P : Measure[mΩ] Ω}
  [NormedSpace ℝ X] [CompleteSpace X]

/-- The norm inequality on any trim on which both local expectations exist. -/
theorem relativeCondExp_norm_le (hm : m ≤ mΩ) {f g : Ω → X} {k : Ω → ℝ}
    (hf : RelativelyIntegrable m f P) (hg : IsRelativeCondExp hm f g P)
    (hk : IsRelativeCondExp hm (fun x => ‖f x‖) k P) : ∀ᵐ x ∂P, ‖g x‖ ≤ k x := by
  sorry

/-- Conditional Fatou, using extended nonnegative norms so the output lower limit may be infinite. -/
theorem relativeCondExp_fatou (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)] {f g : ℕ → Ω → ℝ}
    {F G : Ω → ℝ} (hf : ∀ n, RelativelyIntegrable m (f n) P) (hF : RelativelyIntegrable m F P)
    (hg : ∀ n, IsRelativeCondExp hm (f n) (g n) P) (hG : IsRelativeCondExp hm F G P)
    (hp : ∀ n, 0 ≤ᵐ[P] f n) (hpos : 0 ≤ᵐ[P] F)
    (he : ∀ᵐ x ∂P, ‖F x‖ₑ = liminf (fun n => ‖f n x‖ₑ) atTop) :
    ∀ᵐ x ∂P, ENNReal.ofReal (G x) ≤ liminf (fun n => ENNReal.ofReal (g n x)) atTop := by
  sorry

/-- Conditional dominated convergence also asserts existence of the expectations involved. -/
theorem relativeCondExp_dominated (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)] {f : ℕ → Ω → X}
    {F : Ω → X} {H : Ω → ℝ} (hH : RelativelyIntegrable m H P)
    (hf : ∀ n, AEStronglyMeasurable (f n) P) (hF : AEStronglyMeasurable F P)
    (hdom : ∀ n, ∀ᵐ x ∂P, ‖f n x‖ ≤ H x) (hlim : ∀ᵐ x ∂P, Tendsto (fun n => f n x) atTop (𝓝 (F x))) :
    ∃ (g : ℕ → Ω → X) (G : Ω → X) (k : ℕ → Ω → ℝ), IsRelativeCondExp hm F G P ∧
      (∀ n, IsRelativeCondExp hm (f n) (g n) P ∧ IsRelativeCondExp hm (fun x => ‖f n x - F x‖) (k n) P) ∧
      ∀ᵐ x ∂P, Tendsto (fun n => k n x) atTop (𝓝 0) ∧ Tendsto (fun n => g n x) atTop (𝓝 (G x)) := by
  sorry

/-- Integrability on an event of both mixed pairings is enough to condition both factors. -/
theorem relativeCondExp_mixed_integrals [NormedSpace ℝ Y] [CompleteSpace Y] {Z : Type*}
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] [CompleteSpace Z]
    (hm : m ≤ mΩ) [SigmaFinite (P.trim hm)] (B : X →L[ℝ] Y →L[ℝ] Z)
    {f u : Ω → X} {h v : Ω → Y} (hf : RelativelyIntegrable m f P) (hh : RelativelyIntegrable m h P)
    (hu : IsRelativeCondExp hm f u P) (hv : IsRelativeCondExp hm h v P) {A : Set Ω}
    (hA : MeasurableSet[m] A) (h₁ : IntegrableOn (fun x => B (f x) (v x)) A P)
    (h₂ : IntegrableOn (fun x => B (u x) (h x)) A P) :
    IntegrableOn (fun x => B (u x) (v x)) A P ∧
      (∫ x in A, B (f x) (v x) ∂P) = ∫ x in A, B (u x) (v x) ∂P ∧
      (∫ x in A, B (u x) (h x) ∂P) = ∫ x in A, B (u x) (v x) ∂P := by
  sorry

end ConditionalLimits

end TauCetiRoadmap.OperatorsOnBochnerSpaces
