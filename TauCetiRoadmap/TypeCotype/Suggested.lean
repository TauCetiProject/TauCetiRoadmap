/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.Probability.IdentDistribIndep
public import Mathlib.Probability.Process.Filtration
public import TauCeti.Analysis.Fourier.FourierType.Torus
public import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic
public import TauCeti.Analysis.Normed.Interpolation.RealMethod.SecondMean.Basic
public import TauCeti.Analysis.Normed.Module.Complexification
public import TauCeti.Analysis.Normed.Module.FinitelyRepresentable.Basic
public import TauCeti.Analysis.Normed.Module.GaussianSum.Rademacher
public import TauCeti.Analysis.Normed.Module.RademacherSum.Moment
public import TauCeti.Analysis.Normed.Operator.AbsolutelySumming.Basic
public import TauCeti.Analysis.OperatorIdeal.Family.Schatten.Scale
public import TauCeti.MeasureTheory.Function.Lorentz
public import TauCeti.MeasureTheory.Function.Lp.Order
public import TauCeti.Probability.Distributions.Rademacher.Basic

/-!
# Type and cotype of Banach spaces — target signatures

The README is the specification. These signatures illustrate the proposed interfaces.
All headline theorems can be stated with the pinned versions of Mathlib and Tau Ceti.
Open proofs mark work to do. The proofs of `tau_le_iff`, `summing_le_iff` and `summing_diag`
check that the proposed constants give the intended finite tests.
The two exponents in the finite tests separate a sequence norm from a probability moment.
We use the existing second-moment predicates through equivalences in §1.1.

In §§2.6 and 7.3 the modulus of a complex vector belongs to the real lattice.
The algebraic coordinates use Tau Ceti's complexification. Its Taylor norm gives
the isometric identification on C(S) with the supremum norm.
In §8.1 the closed coefficient spans form a couple in L¹ of the fibre sum.
The real method uses the exact second mean on each sum space.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal NNReal Topology ComplexConjugate BigOperators
open ENNReal (ofReal)

namespace TauCetiRoadmap.TypeCotype

/-! ## Shared definitions

These local copies state exactly which coefficient laws, tests and closed spans the targets use.
Use the definitions supplied by RandomSums, OperatorsOnBochnerSpaces and UMDSpaces when
implementing these statements in the library.
-/

section RandomSums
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

/-- Optimal uniform bound for the q-moment by the p-moment of a real sign sum. -/
def bestSignConstant (q p : ℝ) : ℝ≥0 :=
  sInf {c : ℝ≥0 | ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (n : ℕ) (x : Fin n → E),
    TauCeti.rademacherMoment q x ≤ c * TauCeti.rademacherMoment p x}

/-- A uniform comparison of the q- and p-moments over all finite tuples in E. -/
def MomentBound (ν : Measure 𝕜) (E : Type*) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (q p : ℝ≥0∞) (K : ℝ≥0) : Prop :=
  ∀ n (x : Fin n → E), lawNorm ν q x ≤ K * lawNorm ν p x

/-- Closed linear span in Lᵖ of the functions ω ↦ aᵢ(ω) • x. -/
def firstChaos {ι : Type*} (μ : Measure Ω) (a : ι → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    Submodule 𝕜 (Lp X p μ) :=
  (Submodule.span 𝕜 {F : Lp X p μ | ∃ (i : ι) (x : X), ∀ᵐ ω ∂μ, F ω = a i ω • x}).topologicalClosure

variable {ι : Type*} {p : ℝ≥0∞}

/-- One coordinate multiplied by a fixed vector, viewed as an element of Lᵖ. -/
def chaosTerm {P : Measure Ω} {a : Ω → 𝕜} (ha : MemLp a p P) (x : X) : Lp X p P :=
  let L := (ContinuousLinearMap.id 𝕜 𝕜).smulRight x
  (L.comp_memLp' ha).toLp (L ∘ a)

/-- Unconditional convergence in Lᵖ of the coordinate expansion with coefficients x. -/
def HasChaosCoefficients (P : Measure Ω) (a : ι → Ω → 𝕜) (p : ℝ≥0∞) [Fact (1 ≤ p)]
    (F : Lp X p P) (x : ι → X) : Prop :=
  ∃ ha : ∀ i, MemLp (a i) p P, HasSum (fun i ↦ chaosTerm (ha i) (x i)) F

end RandomSums

section GaussianComplexification
variable {X : Type*} [NormedAddCommGroup X]

/-- The scalar Gaussian Lʳ norm for r > 0, with second moment one over either field. -/
def gaussianMoment (𝕜 : Type*) [RCLike 𝕜] (r : ℝ) : ℝ :=
  if Module.finrank ℝ 𝕜 = 1 then
    Real.sqrt 2 * (Real.Gamma ((r + 1) / 2) / Real.sqrt Real.pi) ^ r⁻¹
  else (Real.Gamma (1 + r / 2)) ^ r⁻¹

/-- The Gaussian Lᵖ norm of the pair of coordinates, normalized to preserve the norm on the real
subspace. -/
def gaussianPairNorm [NormedSpace ℝ X] (p : ℝ≥0∞) (z : TauCeti.Complexification X) : ℝ :=
  let γ := ProbabilityTheory.gaussianReal 0 1
  (eLpNorm (fun a : ℝ × ℝ => a.1 • z.re + a.2 • z.im) p (γ.prod γ)).toReal /
    gaussianMoment ℝ p.toReal

end GaussianComplexification

section CubeTests
variable {E Ω : Type*} [NormedAddCommGroup E]

/-- The uniform sign cube, with `true` representing +1. -/
abbrev Cube (n : ℕ) := Fin n → Bool

/-- The average of a vector-valued function over all sign choices. -/
def cubeMean {n : ℕ} {V : Type*} [AddCommMonoid V] [Module ℝ V] (f : Cube n → V) : V :=
  (Fintype.card (Cube n) : ℝ)⁻¹ • ∑ w, f w

/-- The Lᵖ norm for uniform probability on the cube, for finite p ≥ 1. -/
def cubeNorm {n : ℕ} {V : Type*} [Norm V] (p : ℝ) (f : Cube n → V) : ℝ :=
  (cubeMean (fun w => ‖f w‖ ^ p)) ^ (1 / p)

/-- An Lᵖ martingale difference sequence, tested on sets from the preceding filtration level. -/
def LpDifferences [m : MeasurableSpace Ω] [NormedSpace ℝ E] [CompleteSpace E] (μ : Measure Ω)
    (F : Filtration ℕ m) (p : ℝ) {n : ℕ} (d : Fin n → Ω → E) : Prop :=
  ∀ i, AEStronglyMeasurable[F (i.val + 1)] (d i) μ ∧ MemLp (d i) (ENNReal.ofReal p) μ ∧
    ∀ A : Set Ω, MeasurableSet[F i.val] A → μ A < ∞ → ∫ w in A, d i w ∂μ = 0

/-- The Lᵖ norm of the sum after adjoining independent signs on a separate cube. -/
def randomNorm [MeasurableSpace Ω] (μ : Measure Ω) (p : ℝ) {n : ℕ} (d : Fin n → Ω → E) : ℝ≥0∞ :=
  eLpNorm (fun w => cubeNorm p (fun r : Cube n => ∑ i, if r i then d i w else -d i w))
    (ENNReal.ofReal p) μ

/-- The randomized martingale inequality on finite probability spaces. `upper` selects the bound
on the randomized sum. -/
def RandomBound (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (upper : Bool) (p : ℝ) (C : ℝ≥0) : Prop :=
  ∀ (N : ℕ) (μ : Measure (Fin N)) [IsProbabilityMeasure μ]
    (F : Filtration ℕ (⊤ : MeasurableSpace (Fin N))) (n : ℕ) (d : Fin n → Fin N → E),
    LpDifferences μ F p d →
    let plain := eLpNorm (fun w => ∑ i, d i w) (ENNReal.ofReal p) μ
    let rand := randomNorm μ p d
    if upper then rand ≤ C * plain else plain ≤ C * rand

/-- The sign sum of a tuple evaluated at a vertex of the cube. -/
def radSum {n : ℕ} (x : Fin n → E) (w : Cube n) : E := ∑ i, if w i then x i else -x i

/-- The projection onto first-order Walsh characters. -/
def rademacherProj [NormedSpace ℝ E] {n : ℕ} (f : Cube n → E) : Cube n → E :=
  radSum (fun i => cubeMean (fun r : Cube n => if r i then f r else -f r))

end CubeTests

variable {𝕜 : Type*} [RCLike 𝕜] [MeasurableSpace 𝕜] [BorelSpace 𝕜]
universe v
variable (X : Type v) [NormedAddCommGroup X] [NormedSpace 𝕜 X]
variable {Y : Type*} [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]
variable {Ω : Type*} [MeasurableSpace Ω]
variable {u g ν : Measure 𝕜} [IsProbabilityMeasure u] [IsProbabilityMeasure g]
  [IsProbabilityMeasure ν]
variable {p q r s : ℝ≥0∞} {A B : ℝ≥0} {n m : ℕ}

/-! ## 1.1 Type and cotype at a prescribed moment -/

/-- The coefficient norm includes the maximum at infinity. -/
def seqNorm {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] (p : ℝ≥0∞) (x : ι → E) :=
  ofReal ‖WithLp.toLp p x‖

/-- Best type bound for exactly n vectors. -/
def typeAt (ν : Measure 𝕜) (p s : ℝ≥0∞) (n : ℕ) :=
  ⨆ x : Fin n → X, lawNorm ν s x / seqNorm p x

/-- Best cotype bound for exactly n vectors. -/
def cotypeAt (ν : Measure 𝕜) (q s : ℝ≥0∞) (n : ℕ) :=
  ⨆ x : Fin n → X, seqNorm q x / lawNorm ν s x

/-- Uniform type constant for the given law and moment. -/
def tau (ν : Measure 𝕜) (p s : ℝ≥0∞) := ⨆ n, typeAt X ν p s n

/-- Uniform cotype constant for the given law and moment. -/
def cot (ν : Measure 𝕜) (q s : ℝ≥0∞) := ⨆ n, cotypeAt X ν q s n

omit [BorelSpace 𝕜] [IsProbabilityMeasure ν] in
/-- The type supremum is bounded by `A` exactly when every finite tuple passes the test. -/
theorem tau_le_iff :
    tau X ν p s ≤ A ↔ ∀ (k : ℕ) (x : Fin k → X), lawNorm ν s x ≤ A * seqNorm p x := by
  simp only [tau, typeAt, iSup_le_iff]
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦
    ENNReal.div_le_iff_le_mul (.inr ENNReal.coe_ne_top) (.inl ENNReal.ofReal_ne_top)

/-- The finite moment prevents a zero cotype bound from multiplying an infinite moment. -/
theorem cot_le_iff (hq : 1 ≤ q) (hs : 1 ≤ s) (hν : MemLp id s ν) :
    cot X ν q s ≤ A ↔ ∀ (k : ℕ) (x : Fin k → X), seqNorm q x ≤ A * lawNorm ν s x := by sorry

/-- At moment two the finite tests recover the native real type and cotype predicates. -/
theorem real_tests (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (hp : 1 ≤ p) (hq : 1 ≤ q) (C : ℝ≥0) :
    (tau E TauCeti.Probability.rademacherMeasure p 2 ≤ C ↔ TauCeti.HasType E p C) ∧
    (cot E TauCeti.Probability.rademacherMeasure q 2 ≤ C ↔ TauCeti.HasCotype E q C) ∧
    (cot E (gaussianReal 0 1) q 2 ≤ C ↔ TauCeti.HasGaussianCotype E q C) := by sorry

/-- An embedding into Y transfers both estimates to X at a cost of at most the distortion. -/
theorem type_cotype_transport (hu : IsUnitLaw u) (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hs : 1 ≤ s) (T : X →L[𝕜] Y) (hT : ∀ x, ‖x‖₊ ≤ A * ‖T x‖₊) :
    tau X u p s ≤ A * ‖T‖ₑ * tau Y u p s ∧ cot X u q s ≤ A * ‖T‖ₑ * cot Y u q s := by sorry

/-- On a complex space, replacing phases by real signs increases either constant by at most a
factor π/2. -/
theorem realification (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E]
    (hp : 1 ≤ p) (hq : 1 ≤ q) (hs : 1 ≤ s) :
    let v := TauCeti.Probability.rademacherMeasure
    tau E phaseLaw p s ≤ tau E v p s ∧ tau E v p s ≤ ofReal (Real.pi / 2) * tau E phaseLaw p s ∧
    cot E phaseLaw q s ≤ cot E v q s ∧ cot E v q s ≤ ofReal (Real.pi / 2) * cot E phaseLaw q s := by sorry

/-- With matching moments, decreasing the type exponent or increasing the cotype exponent
preserves the bound. -/
theorem matched_constants (hu : IsUnitLaw u) (hp : 1 ≤ p) (hp₂ : p ≤ 2) (hq : 2 ≤ q)
    (hr : r ∈ Icc 1 p) (hs : q ≤ s) :
    tau X u r r ≤ tau X u p p ∧ cot X u s s ≤ cot X u q q := by sorry

/-- The sharp type-one and cotype-infinity constants for a nonzero space. -/
theorem unit_endpoints [Nontrivial X] (hu : IsUnitLaw u) :
    tau X u 1 1 = 1 ∧ cot X u ∞ 1 = 1 ∧ cot X u ∞ ∞ = 1 := by sorry

/-- Type p of X gives cotype p′ of its dual with the same bound, including p = 1. -/
theorem dual_cotype (hu : IsUnitLaw u) (hp : 1 ≤ p) (hp₂ : p ≤ 2)
    (h : p.HolderConjugate q) : cot (StrongDual 𝕜 X) u q q ≤ tau X u p p := by sorry

/-! ## 1.2 Bochner and mixed norms -/

/-- Passing to Lʳ(X) takes type p to min(p,r) and cotype q to max(q,r) at the indicated moments. -/
theorem bochner_geometry (hu : IsUnitLaw u) (μ : Measure Ω)
    [Fact (1 ≤ r)] (hr : r ≠ ∞) (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hs : r ≤ s) (hf : s ≠ ∞) {t : ℝ≥0∞} (ht : 1 ≤ t) (htr : t ≤ r) :
    tau (Lp X r μ) u (min p r) s ≤ tau X u p s ∧
    cot (Lp X r μ) u (max q r) t ≤ cot X u q t := by sorry

/-- At moment r, infinite-dimensional scalar Lʳ has the scalar constants in the admissible
ranges and infinite constants outside them. -/
theorem scalar_lp_constants (hu : IsUnitLaw u) (μ : Measure Ω) [Fact (1 ≤ r)]
    (hr : r ≠ ∞) (hμ : ¬FiniteDimensional 𝕜 (Lp 𝕜 r μ)) (hp : 1 ≤ p) (hq : 1 ≤ q) :
    tau (Lp 𝕜 r μ) u p r = (if p ≤ min r 2 then tau 𝕜 u p r else ∞) ∧
    cot (Lp 𝕜 r μ) u q r = (if max r 2 ≤ q then cot 𝕜 u q r else ∞) := by sorry

/-! ## 1.3 Distortion and coordinate spaces -/

/-- An embedding with scale b and distortion at most D. -/
def Embeds (𝕜 E F : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F] (D : ℝ) : Prop :=
  ∃ (T : E →L[𝕜] F) (b : ℝ), 0 < b ∧ ∀ x, b * ‖x‖ ≤ ‖T x‖ ∧ ‖T x‖ ≤ D * b * ‖x‖

/-- The distortion is fixed before the dimension is chosen. -/
def ContainsBlocks (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (D : ℝ) :=
  ∀ n : ℕ, Embeds 𝕜 (PiLp p (fun _ : Fin n ↦ 𝕜)) E D

/-- Sign patterns embed real ℓ¹ isometrically into ℓ∞. A grid of J phases gives complex
distortion at most sec(π/J). -/
theorem phase_grid (n J : ℕ) (hJ : 3 ≤ J) :
    Embeds ℝ (PiLp 1 (fun _ : Fin (n+1) ↦ ℝ)) (Fin (2^n) → ℝ) 1 ∧
    Embeds ℂ (PiLp 1 (fun _ : Fin (n+1) ↦ ℂ)) (Fin (J^n) → ℂ)
      (Real.cos (Real.pi / J))⁻¹ := by sorry

/-- Every finite-dimensional space embeds into a finite ℓ∞ space with distortion arbitrarily
close to one. -/
theorem finite_net [FiniteDimensional 𝕜 X] {D : ℝ} (hD : 1 < D) :
    ∃ k : ℕ, Embeds 𝕜 X (Fin k → 𝕜) D := by sorry

/-- Compute type on ℓ¹ₙ and cotype on ℓ∞ₙ and bound the type constant of ℓ∞ₙ on both sides. -/
theorem block_constants (hu : IsUnitLaw u) (hn : 0 < n) (hp : 1 ≤ p) (hp₂ : p ≤ 2)
    (hq : 2 ≤ q) :
    let E := PiLp 1 (fun _ : Fin n ↦ 𝕜)
    let F := Fin n → 𝕜
    let a := 1 - p.toReal⁻¹
    tau E u p p = (n : ℝ≥0∞) ^ a ∧
    cot F u q q = (n : ℝ≥0∞) ^ (q⁻¹).toReal ∧
    ofReal (((Nat.log 3 n : ℝ) + 1) ^ a / 2) ≤ tau F u p p ∧
    tau F u p p ≤ ofReal ((max (2 * Real.exp 1 * Real.log n) 2) ^ a) := by sorry

/-! ## 1.4 Symmetric summands and a preliminary converse -/

/-- Type p bounds the p-moment of a sum of independent symmetric vectors by the ℓᵖ norm of their
p-moments. -/
theorem independent_type [MeasurableSpace X] [BorelSpace X]
    (hu : IsUnitLaw u) (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Fin n → Ω → X)
    (hi : iIndepFun z μ) (hz : ∀ i, SymmetricLaw 𝕜 μ (z i))
    (hp : 1 ≤ p) (hp₂ : p ≤ 2) (hm : ∀ i, MemLp (z i) p μ) :
    eLpNorm (fun w ↦ ∑ i, z i w) p μ ≤
      tau X u p p * seqNorm p (fun i ↦ (eLpNorm (z i) p μ).toReal) := by sorry

/-- For independent symmetric summands, cotype q bounds the ℓ^q norm of the individual L^q norms
by the L^q norm of the sum. -/
theorem independent_cotype [MeasurableSpace X] [BorelSpace X]
    (hu : IsUnitLaw u) (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Fin n → Ω → X)
    (hi : iIndepFun z μ) (hz : ∀ i, SymmetricLaw 𝕜 μ (z i))
    (hq : 2 ≤ q) (hm : ∀ i, MemLp (z i) q μ) :
    seqNorm q (fun i ↦ (eLpNorm (z i) q μ).toReal) ≤
      cot X u q q * eLpNorm (fun w ↦ ∑ i, z i w) q μ := by sorry

/-- Compare type for symmetric coefficients with unit type using the first and p-th moments of
the law. -/
theorem symmetric_law (hu : IsUnitLaw u) (hν : SymmetricLaw 𝕜 ν id)
    (hp : 1 ≤ p) (hp₂ : p ≤ 2) (hm : MemLp id p ν)
    (hn : 0 < eLpNorm id 1 ν) :
    eLpNorm id 1 ν * tau X u p p ≤ tau X ν p p ∧
    tau X ν p p ≤ eLpNorm id p ν * tau X u p p := by sorry

/-- The cotype constant for a symmetric law times its scalar L^q norm is bounded by the unit
cotype constant. -/
theorem symmetric_cotype (hu : IsUnitLaw u) (hν : SymmetricLaw 𝕜 ν id)
    (hq : 2 ≤ q) (hm : MemLp id q ν) (hn : 0 < eLpNorm id 1 ν) :
    eLpNorm id q ν * cot X ν q q ≤ cot X u q q := by sorry

/-- One higher moment of the symmetric law recovers unit cotype at any prescribed larger
exponent. -/
theorem larger_cotype (hu : IsUnitLaw u) (hν : SymmetricLaw 𝕜 ν id)
    {a b : ℝ} (ha : 2 ≤ a) (hb : a < b)
    (hm : MemLp id (ofReal (3*b*a/(b-a))) ν) (hn : 0 < eLpNorm id 1 ν) :
    cot X u (ofReal b) (ofReal b) ≤ ofReal (2 * ((b+a)/(b-a)) ^ (1/b)) *
      eLpNorm id (ofReal (3*b*a/(b-a))) ν * cot X ν (ofReal a) (ofReal a) := by sorry

/-! ## 2.1 Summing operators with two exponents -/

section Summing
variable {X}

/-- The diagonal agrees with the existing absolutely summing gauge. -/
def summing (q p : ℝ≥0∞) [Fact (1 ≤ p)] (T : X →L[𝕜] Y) :=
  ⨆ (k : ℕ) (x : Fin k → X), seqNorm q (T ∘ x) / ofReal (TauCeti.weakLpNorm (𝕜 := 𝕜) p x)

omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] in
/-- At equal exponents the two-index constant agrees with Tau Ceti’s absolutely summing norm. -/
theorem summing_diag [Fact (1 ≤ p)] (T : X →L[𝕜] Y) :
    summing p p T = T.summingENorm p := by
  simp only [summing, ContinuousLinearMap.summingENorm_def, seqNorm, Function.comp_def,
    ofReal_norm]

omit [MeasurableSpace 𝕜] [BorelSpace 𝕜] in
/-- The summing supremum is bounded by `A` exactly when every finite tuple passes the weak ℓᵖ test. -/
theorem summing_le_iff [Fact (1 ≤ p)] (T : X →L[𝕜] Y) :
    summing q p T ≤ A ↔ ∀ (k : ℕ) (x : Fin k → X),
      seqNorm q (T ∘ x) ≤ A * ofReal (TauCeti.weakLpNorm (𝕜 := 𝕜) p x) := by
  simp only [summing, iSup_le_iff]
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦
    ENNReal.div_le_iff_le_mul (.inr ENNReal.coe_ne_top) (.inl ENNReal.ofReal_ne_top)

/-- Precomposition and postcomposition cost at most the product of the two operator norms. -/
theorem summing_comp [Fact (1 ≤ p)] (hq : 1 ≤ q)
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (T : X →L[𝕜] Y) (R : E →L[𝕜] X) (S : Y →L[𝕜] F) :
    summing q p (S.comp (T.comp R)) ≤ ‖S‖ₑ * summing q p T * ‖R‖ₑ := by sorry

/-- Cotype q of the range makes every bounded operator into it (q,1)-summing. -/
theorem summing_of_cotype (hu : IsUnitLaw u) (hq : 2 ≤ q) (hf : q ≠ ∞)
    (T : X →L[𝕜] Y) : summing q 1 T ≤ cot Y u q q * ‖T‖ₑ := by sorry

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [Nonempty K]

/-- Compute the weak tuple norm by point evaluation after an isometric embedding into C(K). -/
theorem weakLp_evaluation [Fact (1 ≤ p)] (J : X →ₗᵢ[𝕜] C(K, 𝕜)) (x : Fin n → X) :
    ofReal (TauCeti.weakLpNorm (𝕜 := 𝕜) p x) = ⨆ t : K, seqNorm p (fun i ↦ J (x i) t) := by sorry

/-! ## 2.2 Pisier’s factorization on C(K) -/

/-- For a positive exponent and a.e. strongly measurable input, the distribution
integral is the native Lorentz gauge divided by its first exponent. -/
abbrev tailIntegral {F : Type*} [TopologicalSpace F] [ENorm F]
    (μ : Measure Ω) (a : ℝ) (f : Ω → F) : ℝ≥0∞ :=
  TauCeti.eLorentzNorm f (ofReal a) 1 μ / ofReal a

/-- Distribution formula for both finite positive exponents, including those below one. -/
theorem lorentz_distribution {F : Type*} [TopologicalSpace F] [ContinuousENorm F]
    (μ : Measure Ω) {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (f : Ω → F) (hf : AEStronglyMeasurable f μ) :
    TauCeti.eLorentzNorm f (ofReal a) (ofReal b) μ ^ b =
      ofReal a * ∫⁻ t in Ioi (0 : ℝ), ofReal (t ^ (b - 1)) *
        μ {w | ofReal t < ‖f w‖ₑ} ^ (b / a) := by sorry

/-- At second exponent one the triangle inequality has constant one. -/
theorem lorentz_one_add_le {F : Type*} [TopologicalSpace F] [ESeminormedAddMonoid F]
    [ContinuousAdd F] (μ : Measure Ω) {a : ℝ} (ha : 1 ≤ a) (f g : Ω → F) :
    TauCeti.eLorentzNorm (f + g) (ofReal a) 1 μ ≤
      TauCeti.eLorentzNorm f (ofReal a) 1 μ + TauCeti.eLorentzNorm g (ofReal a) 1 μ := by sorry

/-- Sharp universal factor for the normalized Lorentz gauge on probability spaces, 1 ≤ a < b. -/
def lorentzEmbeddingConstant (a b : ℝ) : ℝ :=
  (a * (b - 1) / (b - a)) ^ (1 - 1 / b) / a

/-- On a probability space the normalized Lorentz (a,1) norm is controlled by the Lᵇ norm for b
> a. -/
theorem lorentz_one_le_lp {F : Type*} [TopologicalSpace F] [ContinuousENorm F]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {a b : ℝ} (ha : 1 ≤ a) (hb : a < b)
    (f : Ω → F) (hf : AEStronglyMeasurable f μ) :
    tailIntegral μ a f ≤ ofReal (lorentzEmbeddingConstant a b) * eLpNorm f (ofReal b) μ := by sorry

/-- The Hölder extremizer on the Lebesgue unit interval attains the universal factor. -/
theorem lorentz_one_le_lp_sharp {a b : ℝ} (ha : 1 ≤ a) (hb : a < b) :
    let μ := volume.restrict (Ioo (0 : ℝ) 1)
    let f := fun t : ℝ ↦ t ^ (-(a - 1) / (a * (b - 1)))
    let N := eLpNorm f (ofReal b) μ
    0 < N ∧ N < ∞ ∧ tailIntegral μ a f = ofReal (lorentzEmbeddingConstant a b) * N := by sorry

variable [MeasurableSpace K] [BorelSpace K]

/-- Pisier’s domination theorem for (a,1)-summing operators on C(K), with a regular probability
measure. -/
theorem pisier_domination (T : C(K, 𝕜) →L[𝕜] X) {a : ℝ} (ha : 1 ≤ a)
    (hT : summing (ofReal a) 1 T ≤ A) :
    ∃ μ : Measure K, IsProbabilityMeasure μ ∧ μ.Regular ∧
    ∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ ofReal (a ^ (1/a)) * A * tailIntegral μ a x := by sorry

/-- For a fixed measure and constant, Lorentz domination is equivalent to the mixed L¹ and
supremum estimate. -/
theorem mixed_iff_lorentz (T : C(K, 𝕜) →L[𝕜] X) {a : ℝ} (ha : 1 ≤ a)
    (μ : Measure K) [IsProbabilityMeasure μ] [μ.Regular] (C₀ : ℝ≥0) :
    (∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ C₀ * tailIntegral μ a x) ↔
    (∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ C₀ * eLpNorm x 1 μ ^ (1/a) * ‖x‖ₑ ^ (1 - 1/a)) := by sorry

/-- Domination by the normalized Lorentz (a,1) norm implies the (a,1)-summing estimate with the
same bound. -/
theorem summing_of_domination (T : C(K, 𝕜) →L[𝕜] X) {a : ℝ} (ha : 1 ≤ a)
    (μ : Measure K) [IsProbabilityMeasure μ] (h : ∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ A * tailIntegral μ a x) :
    summing (ofReal a) 1 T ≤ A := by sorry

/-- The best domination constant is attained by a regular probability measure. -/
theorem optimal_domination (T : C(K, 𝕜) →L[𝕜] X) {a : ℝ} (ha : 1 ≤ a)
    (hf : summing (ofReal a) 1 T < ∞) :
    ∃ (μ : Measure K) (C₀ : ℝ≥0), IsProbabilityMeasure μ ∧ μ.Regular ∧
      summing (ofReal a) 1 T ≤ C₀ ∧
      (C₀ : ℝ≥0∞) ≤ ofReal (a ^ (1/a)) * summing (ofReal a) 1 T ∧
      (∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ C₀ * tailIntegral μ a x) ∧
      ∀ (ρ : Measure K) (B : ℝ≥0), IsProbabilityMeasure ρ → ρ.Regular →
        (∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ B * tailIntegral ρ a x) → C₀ ≤ B := by sorry

/-- On a probability space the Lorentz class with indices a and 1 lies in L¹. Measure the linear factor with the
distribution integral, since the ambient L¹ norm on the submodule can be weaker. -/
theorem lorentz_factorization [CompleteSpace X] (T : C(K, 𝕜) →L[𝕜] X)
    {a : ℝ} (ha : 1 ≤ a) (μ : Measure K) [IsProbabilityMeasure μ] [μ.Regular]
    (h : ∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ A * tailIntegral μ a x) :
    ∃ L : Submodule 𝕜 (Lp 𝕜 1 μ),
      (∀ v : Lp 𝕜 1 μ, v ∈ L ↔ TauCeti.MemLorentz v (ofReal a) 1 μ) ∧
      ∃ (J : C(K, 𝕜) →ₗ[𝕜] L) (S : L →ₗ[𝕜] X),
        (∀ x, ∀ᵐ t ∂μ, (J x).val t = x t) ∧ S.comp J = T.toLinearMap ∧
        (∀ v, ‖S v‖ₑ ≤ A * tailIntegral μ a v.val) ∧
        ∀ v : L, ∀ ε : ℝ≥0∞, 0 < ε → ∃ x, tailIntegral μ a (v - J x).val < ε := by sorry

/-- Extend a dominated operator from C(K) to Lᵇ with the sharp Lorentz embedding factor. -/
theorem lorentz_extension [CompleteSpace X] (T : C(K, 𝕜) →L[𝕜] X)
    {a b : ℝ} (ha : 1 ≤ a) (hb : a < b) [Fact (1 ≤ ofReal b)]
    (μ : Measure K) [IsProbabilityMeasure μ] [μ.Regular]
    (h : ∀ x : C(K, 𝕜), ‖T x‖ₑ ≤ A * tailIntegral μ a x) :
    ∃ S : Lp 𝕜 (ofReal b) μ →L[𝕜] X, ‖S‖ₑ ≤ A * ofReal (lorentzEmbeddingConstant a b) ∧
      ∀ (x : C(K, 𝕜)) (v : Lp 𝕜 (ofReal b) μ), (∀ᵐ t ∂μ, v t = x t) → S v = T x := by sorry
end Summing

/-! ## 2.3 Function coefficients -/

/-- Integrate the a-th root of the largest coefficient tail at each threshold. -/
def jointTail (μ : Measure Ω) (a : ℝ) (f : Fin n → Ω → 𝕜) : ℝ≥0∞ :=
  ∫⁻ t in Ioi (0 : ℝ), (⨆ i, μ {w | t < ‖f i w‖}) ^ (1 / a)

/-- At a fixed sample point, take the q-moment norm of the unit sum with the sampled weights. -/
def weightedMoment (u : Measure 𝕜) (q : ℝ≥0∞) (f : Fin n → Ω → 𝕜) (x : Fin n → X) (w : Ω) :=
  (lawNorm u q (fun i ↦ f i w • x i)).toReal

/-- Bound the weighted moment by integrating the largest tail at each level. -/
theorem coefficient_tail (hu : IsUnitLaw u) (μ : Measure Ω) {a : ℝ} (ha : 2 ≤ a)
    (h : cot X u (ofReal a) (ofReal a) ≤ A) (f : Fin n → Ω → 𝕜)
    (hf : ∀ i, AEStronglyMeasurable (f i) μ) (x : Fin n → X) :
    eLpNorm (weightedMoment X u (ofReal a) f x) (ofReal a) μ ≤
      A * ofReal (a ^ (1/a)) * jointTail μ a f * lawNorm u (ofReal a) x := by sorry

/-- Apply the sharp probability embedding to the index weights before integrating in Ω. -/
theorem coefficient_lp (hu : IsUnitLaw u) (μ : Measure Ω) {a b : ℝ} (ha : 2 ≤ a) (hb : a < b)
    (h : cot X u (ofReal a) (ofReal a) ≤ A) (f : Fin n → Ω → 𝕜)
    (hf : ∀ i, MemLp (f i) (ofReal b) μ) (x : Fin n → X) :
    eLpNorm (weightedMoment X u (ofReal a) f x) (ofReal b) μ ≤
      A * ofReal (a ^ (1/a) * lorentzEmbeddingConstant a b) * (⨆ i, eLpNorm (f i) (ofReal b) μ) *
        lawNorm u (ofReal a) x := by sorry

/-- Testing the coefficient estimate on disjoint sets of equal positive finite measure recovers
cotype a. -/
theorem cotype_of_disjoint_tests (hu : IsUnitLaw u) (μ : Measure Ω) {a : ℝ} (ha : 2 ≤ a)
    (hμ : ∀ k : ℕ, ∃ (s : Fin k → Set Ω) (b : ℝ≥0∞), 0 < b ∧ b < ∞ ∧
      Pairwise (fun i j ↦ Disjoint (s i) (s j)) ∧ ∀ i, MeasurableSet (s i) ∧ μ (s i) = b)
    (h : ∀ (k : ℕ) (f : Fin k → Ω → 𝕜), (∀ i, TauCeti.MemLorentz (f i) (ofReal a) 1 μ) →
      ∀ x : Fin k → X, eLpNorm (weightedMoment X u (ofReal a) f x) (ofReal a) μ ≤
        A * jointTail μ a f * lawNorm u (ofReal a) x) :
    cot X u (ofReal a) (ofReal a) ≤ A := by sorry

/-! ## 2.4 Changing the law without changing the cotype -/

/-- The scalar law has finite moments of every positive finite order. -/
def AllMoments (ν : Measure 𝕜) := ∀ t : ℝ, 0 < t → MemLp id (ofReal t) ν

/-- The first comparison uses just one higher moment. -/
theorem sixfold_moment (hu : IsUnitLaw u) (hs : SymmetricLaw 𝕜 ν id)
    {a : ℝ} (ha : 2 ≤ a) (hm : MemLp id (ofReal (6*a)) ν) (hn : 0 < eLpNorm id 1 ν) :
    let b := ofReal a
    (cot X ν b b < ∞ ↔ cot X u b b < ∞) ∧
    ∀ C : ℝ≥0, cot X ν b b ≤ C → ∀ (k : ℕ) (x : Fin k → X),
      lawNorm ν b x ≤ 24 * C * eLpNorm id (ofReal (6*a)) ν ^ 2 * lawNorm u b x := by sorry

/-- For a symmetric law with all moments, compare its sums with unit sums using the better of
two upper bounds. -/
theorem comparable_law [Nontrivial X] (hu : IsUnitLaw u) (hs : SymmetricLaw 𝕜 ν id)
    (hm : AllMoments ν) (hn : 0 < eLpNorm id 1 ν) {a : ℝ} (ha : 2 ≤ a)
    (h : cot X ν (ofReal a) (ofReal a) ≤ A) (x : Fin n → X) :
    let M := eLpNorm id (ofReal (6*a)) ν
    eLpNorm id 1 ν * lawNorm u (ofReal a) x ≤ lawNorm ν (ofReal a) x ∧
    lawNorm ν (ofReal a) x ≤ min (24 * A * M ^ 2)
      (6 * eLpNorm id (ofReal (4*a * Real.log (32*A*M.toReal))) ν) * lawNorm u (ofReal a) x := by sorry

/-- The comparison of Gaussian sums with unit sums grows at most as the square root of the
logarithm of the Gaussian cotype bound at fixed exponent. -/
theorem gaussian_comparison (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    {a : ℝ} (ha : 2 ≤ a) (h : cot X g (ofReal a) (ofReal a) ≤ A) (x : Fin n → X) :
    lawNorm g (ofReal a) x ≤ ofReal (12 * Real.sqrt (a * Real.log (80 * Real.sqrt a * A))) *
      lawNorm u (ofReal a) x := by sorry

/-- Use a Gaussian moment change from s to one below one, and two changes at a
for the upper estimate. The three multipliers need not be the same. -/
theorem gaussian_comparison_moments (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    {a : ℝ} (ha : 2 ≤ a) (h : cot X g (ofReal a) (ofReal a) ≤ A)
    (hs : 0 < s) (hf : s < ∞) {D E : ℝ≥0}
    (hB : 1 ≤ B) (h₁ : MomentBound g X 1 s B)
    (h₂ : MomentBound g X s (ofReal a) D) (h₃ : MomentBound u X (ofReal a) s E)
    (x : Fin n → X) :
    eLpNorm id 1 g * lawNorm u s x ≤ B * lawNorm g s x ∧
    lawNorm g s x ≤ D * (E : ℝ≥0∞) * ofReal (12 * Real.sqrt (a * Real.log (80 * Real.sqrt a * A))) *
      lawNorm u s x := by sorry

/-! ## 2.5 Order estimates and concavity in Banach lattices -/

section Lattice
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E]
  [IsOrderedAddMonoid E] [HasSolidNorm E] [IsOrderedModule ℝ E] [CompleteSpace E]

/-- Support function of the coefficient unit ball, evaluated in the lattice order. -/
def LatticePower {ι : Type*} [Fintype ι] (a : ℝ) (x : ι → E) (y : E) :=
  IsLUB {v | ∃ b : ι → ℝ, seqNorm (if a = 1 then ∞ else ofReal (a/(a-1))) b ≤ 1 ∧ v = ∑ i, b i • x i} y

/-- Every finite family in a real Banach lattice has a unique lattice ℓᵃ sum for 1 ≤ a < ∞. -/
theorem exists_latticePower {ι : Type*} [Fintype ι] {a : ℝ} (ha : 1 ≤ a) (x : ι → E) :
    ∃! y, LatticePower a x y := by sorry

variable {S : Type*} [TopologicalSpace S] [CompactSpace S]

/-- A lattice homomorphism sends pointwise power sums to lattice power sums. -/
theorem continuousMap_latticePower {ι : Type*} [Fintype ι] {a : ℝ} (ha : 1 ≤ a)
    (J : C(S, ℝ) →L[ℝ] E) (hJ : ∀ f, J |f| = |J f|)
    (f : ι → C(S, ℝ)) (g : C(S, ℝ))
    (hg : ∀ t, g t = ‖WithLp.toLp (ofReal a) (fun i ↦ f i t)‖) :
    LatticePower a (fun i ↦ J (f i)) (J g) := by sorry

/-- The order form of Khintchine’s inequalities compares the lattice square function with the
sign average of order a. -/
theorem lattice_khintchine (x : Fin n → E) {a : ℝ} (ha : 1 ≤ a)
    {y z : E} (hy : LatticePower 2 x y)
    (hz : LatticePower a (fun w : Fin n → Bool ↦
      ((2:ℝ) ^ (-(n:ℝ)/a)) • ∑ i, if w i then x i else -x i) z) :
    y ≤ (bestSignConstant 2 a : ℝ) • z ∧ z ≤ (bestSignConstant a 2 : ℝ) • y := by sorry

/-- Cotype a implies lattice b-concavity for b > a with the Lorentz embedding factor. -/
theorem lattice_concavity {a b : ℝ} (ha : 2 ≤ a) (hb : a < b)
    (h : cot E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A)
    (x : Fin n → E) {y : E} (hy : LatticePower b x y) :
    seqNorm (ofReal b) x ≤ ofReal (a ^ (1/a) * lorentzEmbeddingConstant a b) * A * ‖y‖ₑ := by sorry

/-- Compare the norm of the lattice square function with the mean norm of the sign sum under
finite cotype. -/
theorem khintchine_maurey {a : ℝ} (ha : 2 ≤ a)
    (h : cot E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A)
    (x : Fin n → E) {y : E} (hy : LatticePower 2 x y) :
    let M := lawNorm TauCeti.Probability.rademacherMeasure 1 x
    ‖y‖ₑ ≤ bestSignConstant 2 1 * M ∧ M ≤ ofReal (5 * Real.sqrt a) * A * ‖y‖ₑ := by sorry

/-! ## 2.6 Complex Banach lattices and principal ideals -/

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

/-- Construct the lattice norm on a separate copy of the algebraic complexification. -/
theorem exists_latticeComplexification (F : Type v) [NormedAddCommGroup F] [NormedSpace ℝ F]
    [Lattice F] [IsOrderedAddMonoid F] [HasSolidNorm F] [IsOrderedModule ℝ F] [CompleteSpace F] :
    ∃ (Z : Type v) (_ : NormedAddCommGroup Z) (_ : NormedSpace ℂ Z) (_ : CompleteSpace Z),
      Nonempty (LatticeComplexification F Z) := by sorry

variable {Z : Type*} [NormedAddCommGroup Z] [NormedSpace ℂ Z] [CompleteSpace Z]

/-- The modulus extends real absolute value, is nonnegative and subadditive, scales by scalar
modulus and is 1-Lipschitz. -/
theorem lattice_modulus (L : LatticeComplexification E Z) :
    (∀ x : E, L.modulus (L.coords.symm (TauCeti.Complexification.ofReal x)) = |x|) ∧
    (∀ z, 0 ≤ L.modulus z) ∧
    (∀ (c : ℂ) z, L.modulus (c • z) = ‖c‖ • L.modulus z) ∧
    (∀ z w, L.modulus (z + w) ≤ L.modulus z + L.modulus w) ∧
    (∀ z w, ‖L.modulus z - L.modulus w‖ ≤ ‖z - w‖) := by sorry

/-- Compare the Taylor norm and the lattice norm before choosing a carrier for the latter. -/
theorem lattice_taylor_bounds (z : TauCeti.Complexification E) {u : E}
    (hu : LatticePower 2 ![z.re, z.im] u) :
    ‖z‖ ≤ ‖u‖ ∧ ‖u‖ ≤ Real.pi / 2 * ‖z‖ := by sorry

/-- The coordinate function on the circle in L¹ attains the factor π/2 between the lattice and
Taylor norms. -/
theorem lattice_taylor_sharp :
    let F := Lp ℝ 1 phaseLaw
    ∃ (z : TauCeti.Complexification F) (u : F), LatticePower 2 ![z.re, z.im] u ∧
      ‖u‖ = 1 ∧ ‖z‖ = 2 / Real.pi := by sorry

/-- With the supremum norm the Taylor complexification is isometric to complex C(S). -/
theorem complexification_continuousMap (S : Type*) [TopologicalSpace S] [CompactSpace S] :
    ∃ U : TauCeti.Complexification C(S, ℝ) ≃ₗᵢ[ℂ] C(S, ℂ),
      ∀ w t, U w t = (w.re t : ℂ) + Complex.I * (w.im t : ℂ) := by sorry

/-- Extend the real representation of a principal ideal. The last equivalence
computes its order-unit norm, while the operator norm uses the ambient space. -/
theorem complex_principal_ideal (L : LatticeComplexification E Z)
    {u : E} (hu : 0 < u) (J : C(S, ℝ) →L[ℝ] E) (hi : Function.Injective J)
    (hJ : ∀ f, J |f| = |J f|) (h₁ : J 1 = u)
    (hr : ∀ x : E, (∃ f, J f = x) ↔ ∃ r : ℝ, 0 ≤ r ∧ |x| ≤ r • u)
    (U : TauCeti.Complexification C(S, ℝ) ≃ₗᵢ[ℂ] C(S, ℂ))
    (hU : ∀ w t, U w t = (w.re t : ℂ) + Complex.I * (w.im t : ℂ)) :
    ∃ T : C(S, ℂ) →L[ℂ] Z, Function.Injective T ∧ ‖T‖ = ‖u‖ ∧
      (∀ w, L.coords (T (U w)) = J.complexify w) ∧
      (∀ f (g : C(S, ℝ)), (∀ t, g t = ‖f t‖) → L.modulus (T f) = J g) ∧
      (∀ z, (∃ f, T f = z) ↔ ∃ r : ℝ, 0 ≤ r ∧ L.modulus z ≤ r • u) ∧
      ∀ f (r : ℝ), 0 ≤ r → (L.modulus (T f) ≤ r • u ↔ ‖f‖ ≤ r) := by sorry

/-- Pointwise real signs on complex vectors, with the order bounds in the real part. -/
theorem complex_lattice_khintchine (L : LatticeComplexification E Z)
    (x : Fin n → Z) {a : ℝ} (ha : 1 ≤ a) {y z : E}
    (hy : LatticePower 2 (fun i ↦ L.modulus (x i)) y)
    (hz : LatticePower a (fun w : Cube n ↦
      ((2:ℝ) ^ (-(n:ℝ)/a)) • L.modulus (radSum x w)) z) :
    y ≤ (bestSignConstant 2 a : ℝ) • z ∧ z ≤ (bestSignConstant a 2 : ℝ) • y := by sorry

/-- Use the phase cotype constant directly on the complex principal ideal. -/
theorem complex_lattice_concavity (L : LatticeComplexification E Z) {a b : ℝ}
    (ha : 2 ≤ a) (hb : a < b) (h : cot Z phaseLaw (ofReal a) (ofReal a) ≤ A)
    (x : Fin n → Z) {y : E} (hy : LatticePower b (fun i ↦ L.modulus (x i)) y) :
    seqNorm (ofReal b) x ≤ ofReal (a ^ (1/a) * lorentzEmbeddingConstant a b) * A * ‖y‖ₑ := by sorry

/-- Phase cotype controls the mean norm of a real sign sum by the square function of the complex
moduli. -/
theorem complex_khintchine_maurey (L : LatticeComplexification E Z) {a : ℝ} (ha : 2 ≤ a)
    (h : cot Z phaseLaw (ofReal a) (ofReal a) ≤ A)
    (x : Fin n → Z) {y : E} (hy : LatticePower 2 (fun i ↦ L.modulus (x i)) y) :
    let M := lawNorm TauCeti.Probability.rademacherMeasure 1 x
    ‖y‖ₑ ≤ bestSignConstant 2 1 * M ∧ M ≤ ofReal (5 * Real.sqrt a) * A * ‖y‖ₑ := by sorry
end Lattice

/-! ## 3.1 Gaussian extremality for scalar synthesis -/

/-- Approximate a finite orthonormal system in L² by an orthonormal system of simple functions. -/
theorem simple_orthonormal (μ : Measure Ω) (f : Fin n → Lp 𝕜 2 μ) (hf : Orthonormal 𝕜 f)
    {δ : ℝ} (hd : 0 < δ) :
    ∃ b : Fin n → Lp 𝕜 2 μ, Orthonormal 𝕜 b ∧ ∀ i, ‖b i - f i‖ ≤ δ ∧
      ∃ s : Ω → 𝕜, Measurable s ∧ (range s).Finite ∧ (∀ᵐ w ∂μ, b i w = s w) := by sorry

/-- Upper and lower synthesis bounds can be used separately. -/
theorem gaussian_synthesis (hg : IsStandardGaussianLaw g) (μ : Measure Ω)
    (f : Fin n → Ω → 𝕜) (hf : ∀ i, MemLp (f i) 2 μ) (x : Fin n → X) :
    let S := fun w ↦ ∑ i, f i w • x i
    let N := fun a : Fin n → 𝕜 ↦ eLpNorm (fun w ↦ ∑ i, f i w * a i) 2 μ
    ((∀ a, N a ≤ A * seqNorm 2 a) →
      eLpNorm S 2 μ ≤ cot X g 2 2 * A * lawNorm g 2 x) ∧
    ((∀ a, B * seqNorm 2 a ≤ N a) →
      B * lawNorm g 2 x ≤ tau X g 2 2 * eLpNorm S 2 μ) := by sorry

/-- After independent randomization, bounds on individual L² norms suffice for both Gaussian
synthesis estimates. -/
theorem randomized_synthesis (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    (μ : Measure Ω) (f : Fin n → Ω → 𝕜) (hf : ∀ i, MemLp (f i) 2 μ)
    (hb : ∀ i, B ≤ eLpNorm (f i) 2 μ) (ha : ∀ i, eLpNorm (f i) 2 μ ≤ A)
    (x : Fin n → X) :
    let M := eLpNorm (weightedMoment X u 2 f x) 2 μ
    M ≤ cot X g 2 2 * A * lawNorm g 2 x ∧ B * lawNorm g 2 x ≤ tau X g 2 2 * M := by sorry

/-- At exponent two, compare Gaussian and unit sums and their cotype constants with a
square-root logarithmic factor. -/
theorem gaussian_two (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    (h : cot X g 2 2 ≤ A) (x : Fin n → X) :
    let C := ofReal (4 * Real.sqrt (Real.log (2 * A)))
    lawNorm g 2 x ≤ C * lawNorm u 2 x ∧ cot X g 2 2 ≤ cot X u 2 2 ∧
      cot X u 2 2 ≤ C * A := by sorry

/-! ## 3.2 A quadratic criterion and Maurey’s theorem -/

/-- A linear functional meets the prescribed lower and upper bounds exactly when every positive
linear relation respects those bounds. -/
theorem cone_sandwich {V I J : Type*} [AddCommGroup V] [Module ℝ V]
    (x : I → V) (y : J → V) (f : I → ℝ) (h : J → ℝ)
    (span : ∀ v : V, ∃ (a : I →₀ ℝ≥0) (b : J →₀ ℝ≥0),
      v = a.sum (fun i r ↦ (r : ℝ) • x i) - b.sum (fun j r ↦ (r : ℝ) • y j)) :
    (∃ T : V →ₗ[ℝ] ℝ, (∀ i, f i ≤ T (x i)) ∧ ∀ j, T (y j) ≤ h j) ↔
      ∀ (a : I →₀ ℝ≥0) (b : J →₀ ℝ≥0),
        a.sum (fun i r ↦ (r : ℝ) • x i) = b.sum (fun j r ↦ (r : ℝ) • y j) →
        a.sum (fun i r ↦ (r : ℝ) * f i) ≤ b.sum (fun j r ↦ (r : ℝ) * h j) := by sorry

/-- A witness in the universe of the domain suffices. -/
def Factors {X : Type v} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (T : X →L[𝕜] Y) (C : ℝ≥0∞) : Prop :=
  ∃ (H : Type v) (_ : NormedAddCommGroup H) (_ : InnerProductSpace 𝕜 H) (_ : CompleteSpace H)
    (R : X →L[𝕜] H) (S : H →L[𝕜] Y), S.comp R = T ∧ ‖S‖ₑ * ‖R‖ₑ ≤ C

/-- Hilbert factorization with cost at most C is equivalent to a quadratic test on pairs of
finite tuples. -/
theorem factors_iff [CompleteSpace Y] (T : X →L[𝕜] Y) (C : ℝ≥0) :
    Factors T C ↔ ∀ (k l : ℕ) (x : Fin k → X) (y : Fin l → X),
      (∀ f : StrongDual 𝕜 X, ∑ j, ‖f (y j)‖ ^ 2 ≤ ∑ i, ‖f (x i)‖ ^ 2) →
      seqNorm 2 (T ∘ y) ≤ C * seqNorm 2 x := by sorry

/-- Maurey’s theorem bounds the cost of Hilbert factorization by the operator norm times the
Gaussian type-two and cotype-two bounds. -/
theorem maurey [CompleteSpace Y] (T : X →L[𝕜] Y) (hg : IsStandardGaussianLaw g)
    (ht : tau X g 2 2 ≤ A) (hc : cot Y g 2 2 ≤ B) :
    Factors T (A * B * ‖T‖ₑ) := by sorry

/-- An isomorphism onto a Hilbert space with distortion at most C. -/
def HilbertCopy (𝕜 : Type*) [RCLike 𝕜] [NormedSpace 𝕜 X] (C : ℝ≥0∞) : Prop :=
  ∃ (H : Type v) (_ : NormedAddCommGroup H) (_ : InnerProductSpace 𝕜 H) (_ : CompleteSpace H)
    (J : X ≃L[𝕜] H), ‖J.toContinuousLinearMap‖ₑ * ‖J.symm.toContinuousLinearMap‖ₑ ≤ C

/-- Kwapień’s theorem characterizes Hilbert spaces up to isomorphism by type and cotype two. The
Gaussian constants bound the distortion. -/
theorem kwapien [CompleteSpace X] (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) :
    (tau X u 2 2 < ∞ ∧ cot X u 2 2 < ∞ ↔ HilbertCopy X 𝕜 ∞) ∧
    (tau X g 2 2 < ∞ → cot X g 2 2 < ∞ → HilbertCopy X 𝕜 (tau X g 2 2 * cot X g 2 2)) := by sorry

/-! ## 3.3 One-sided Fourier estimates -/

section Fourier
variable (E : Type v) [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- Lattice synthesis gives type p and torus coefficients give cotype p′, each with its own
Fourier bound. -/
theorem fourier_geometry (hp : 1 ≤ p) (hp₂ : p ≤ 2) (h : p.HolderConjugate q) (C : ℝ≥0) :
    (TauCeti.LatticeBound E (Fin 1) p q C → tau E phaseLaw p p ≤ C) ∧
    (TauCeti.TorusBound E (Fin 1) p q C → cot E phaseLaw q q ≤ C) := by sorry

/-- At exponent two each Fourier bound, including either direction of the polynomial estimate
alone, characterizes Hilbert spaces up to isomorphism. -/
theorem fourier_two :
    (HilbertCopy E ℂ ∞ ↔ ∃ C, TauCeti.FourierBound E (EuclideanSpace ℝ (Fin 1)) 2 2 C) ∧
    (HilbertCopy E ℂ ∞ ↔ ∃ C, TauCeti.LatticeBound E (Fin 1) 2 2 C) ∧
    (HilbertCopy E ℂ ∞ ↔ ∃ C, TauCeti.TorusBound E (Fin 1) 2 2 C) ∧
    (HilbertCopy E ℂ ∞ ↔ ∃ C : ℝ≥0, ∀ c : (Fin 1 → ℤ) →₀ E,
       eLpNorm c 2 Measure.count ≤ C *
         eLpNorm (fun t ↦ c.sum (fun k x ↦ UnitAddTorus.mFourier k t • x)) 2 volume) := by sorry
end Fourier

/-! ## 4.1 A strict gain at one length -/

/-- The type constant is finite at some exponent strictly above one. -/
def NontrivialType (u : Measure 𝕜) :=
  ∃ p : ℝ≥0∞, 1 < p ∧ p ≤ 2 ∧ tau X u p p < ∞

/-- The cotype constant is finite at some finite exponent at least two. -/
def FiniteCotype (u : Measure 𝕜) :=
  ∃ q : ℝ≥0∞, 2 ≤ q ∧ q < ∞ ∧ cot X u q q < ∞

/-- Control the second-moment constants at length n by type p and cotype q after a change of
moment. -/
theorem length_bounds (hu : IsUnitLaw u) (hp : 1 ≤ p) (hp₂ : p ≤ 2) (hq : 2 ≤ q)
    (hA : MomentBound u X 2 p A) (hB : MomentBound u X q 2 B) (hn : 0 < n) :
    (n : ℝ≥0∞) ^ (1/2 - (p⁻¹).toReal) * typeAt X u 2 2 n ≤ A * tau X u p p ∧
    (n : ℝ≥0∞) ^ ((q⁻¹).toReal - 1/2) * cotypeAt X u 2 2 n ≤ B * cot X u q q := by sorry

/-- Grouping a tuple into equal blocks makes both second-moment constants submultiplicative in
the length. -/
theorem block_product (hu : IsUnitLaw u) (n m : ℕ) :
    typeAt X u 2 2 (m*n) ≤ typeAt X u 2 2 m * typeAt X u 2 2 n ∧
    cotypeAt X u 2 2 (m*n) ≤ cotypeAt X u 2 2 m * cotypeAt X u 2 2 n := by sorry

/-- Weighted dyadic norm common to the two estimates. -/
def dyadic (a : ℝ) (b : ℕ → ℝ≥0∞) :=
  (∑' k : ℕ, (((2:ℝ≥0∞)^k) ^ (1/a - 1/2) * b (2^k)) ^ a) ^ (1/a)

/-- Weighted dyadic sums of the length-dependent constants control the full type and cotype
constants. -/
theorem dyadic_geometry (hu : IsUnitLaw u) {a b : ℝ} (ha : 1 < a) (ha₂ : a ≤ 2) (hb : 2 ≤ b) :
    tau X u (ofReal a) (ofReal a) ≤ ofReal (2 ^ (1/a)) * dyadic (a/(a-1)) (typeAt X u 2 2) ∧
    cot X u (ofReal b) (ofReal b) ≤ ofReal (3 ^ (1/b)) * dyadic b (cotypeAt X u 2 2) := by sorry

/-- A power saving over √n at one length gives a uniform power bound and quantitative dyadic
summability. -/
theorem submultiplicative_gain (f : ℕ → ℝ≥0∞) (hf : Monotone f)
    (hs : ∀ i j, f (i*j) ≤ f i * f j)
    (hb : ∀ i : ℕ, 0 < i → f i ≤ ofReal (Real.sqrt i))
    (hn : 2 ≤ n) {δ : ℝ} (hd : 0 < δ) (hd' : δ ≤ 1/2)
    (hn' : f n ≤ (n : ℝ≥0∞) ^ (1/2 - δ)) :
    (∀ i : ℕ, 0 < i → f i ≤ ofReal (Real.sqrt 2 * (n:ℝ)^δ * (i:ℝ)^(1/2 - δ))) ∧
    (∀ b : ℝ, 1/δ < b → dyadic b f < ∞) ∧
    ∀ b : ℝ, 2/δ ≤ b → dyadic b f ≤ ofReal (2 * (n:ℝ)^δ) := by sorry

/-- Nontrivial type and finite cotype are each detected by a strict gain over √n at a single
length. -/
theorem finite_test (hu : IsUnitLaw u) :
    (NontrivialType X u ↔ ∃ k : ℕ, typeAt X u 2 2 k < ofReal (Real.sqrt k)) ∧
    (FiniteCotype X u ↔ ∃ k : ℕ, cotypeAt X u 2 2 k < ofReal (Real.sqrt k)) := by sorry

/-! ## 4.2 Almost isometric copies and Maurey–Pisier -/

/-- Nearly maximal second-moment constants produce almost isometric copies of ℓ¹ₙ for type and
ℓ∞ₙ for cotype. -/
theorem near_extremizers (hu : IsUnitLaw u) (hn : 0 < n) {ε δ : ℝ}
    (he : ε ∈ Ioc 0 1) (hd : 0 < δ) :
    (δ ≤ (ε / (20*n))^(n+1) → ofReal (Real.sqrt ((1-δ)*n)) < typeAt X u 2 2 n →
      Embeds 𝕜 (PiLp 1 (fun _ : Fin n ↦ 𝕜)) X (1+ε)) ∧
    (δ ≤ (ε / (20*n))^(2*(n+1)) → ofReal (Real.sqrt (n/(1+δ))) < cotypeAt X u 2 2 n →
      Embeds 𝕜 (PiLp ∞ (fun _ : Fin n ↦ 𝕜)) X (1+ε)) := by sorry

/-- Excluding one almost isometric block gives an explicit range of type or cotype exponents
with constant at most five. -/
theorem missing_blocks (hu : IsUnitLaw u) (hn : 0 < n) {ε : ℝ} (he : ε ∈ Ioc 0 1) :
    (¬ Embeds 𝕜 (PiLp 1 (fun _ : Fin n ↦ 𝕜)) X (1+ε) →
      ∀ a ∈ Icc (1:ℝ) (1 + (ε/(50*n))^(n+1)), tau X u (ofReal a) (ofReal a) ≤ 5) ∧
    (¬ Embeds 𝕜 (PiLp ∞ (fun _ : Fin n ↦ 𝕜)) X (1+ε) →
      ∀ b : ℝ, (50*n/ε)^(2*(n+1)) ≤ b → cot X u (ofReal b) (ofReal b) ≤ 5) := by sorry

/-- The Maurey–Pisier theorem characterizes nontrivial type and finite cotype by the exclusion
of uniform ℓ¹ and ℓ∞ blocks, respectively. -/
theorem maurey_pisier (hu : IsUnitLaw u) {D : ℝ} (hD : 1 < D) :
    (NontrivialType X u ↔ ¬ ContainsBlocks 𝕜 X 1 D) ∧
    (FiniteCotype X u ↔ ¬ ContainsBlocks 𝕜 X ∞ D) := by sorry

/-- A space without finite cotype contains an almost isometric copy of every finite-dimensional
normed space over the same field. -/
theorem universal_blocks (hu : IsUnitLaw u) (h : ¬ FiniteCotype X u) [FiniteDimensional 𝕜 Y]
    {D : ℝ} (hD : 1 < D) : Embeds 𝕜 Y X D := by sorry

/-- Every normed space is finitely representable in a space without finite cotype. -/
theorem universal_representation (hu : IsUnitLaw u) (h : ¬ FiniteCotype X u) :
    TauCeti.FinitelyRepresentable 𝕜 Y X := by sorry

/-- At any one positive finite moment, domination of Gaussian sums by unit sums characterizes
finite cotype. -/
theorem cotype_iff_gaussian_bound (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g)
    (hp : 0 < p) (hf : p < ∞) :
    FiniteCotype X u ↔ ∃ C : ℝ≥0, ∀ (k : ℕ) (x : Fin k → X),
      lawNorm g p x ≤ C * lawNorm u p x := by sorry

/-! ## 4.3 A quantitative cotype exponent from type -/

/-- Zero padding allows equal block widths. -/
def blockMinimum (u : Measure 𝕜) (s : ℝ≥0∞) (n : ℕ) :=
  ⨆ (k : ℕ) (x : Fin n × Fin k → X),
    (⨅ i, lawNorm u s (fun j ↦ x (i,j))) / lawNorm u s x

/-- On a nonzero space the minimum block ratio starts at one and is nonincreasing in the number
of blocks. -/
theorem block_minimum_decreases [Nontrivial X] (hu : IsUnitLaw u) (hs : 1 ≤ s) (hf : s < ∞) :
    blockMinimum X u s 1 = 1 ∧ ∀ k : ℕ, 0 < k →
      blockMinimum X u s (k+1) ≤ blockMinimum X u s k := by sorry

/-- Grouping rows into blocks makes the minimum block ratio submultiplicative. -/
theorem block_minimum_mul (hu : IsUnitLaw u) (hs : 1 ≤ s) (hf : s < ∞) (hn : 0 < n) (hm : 0 < m) :
    blockMinimum X u s (m*n) ≤ blockMinimum X u s m * blockMinimum X u s n := by sorry

/-- The König–Tzafriri estimate gives an explicit cotype exponent from a type bound, with cotype
constant two over ℝ and three over ℂ. -/
theorem konig_tzafriri (hu : IsUnitLaw u) {a : ℝ} (ha : 1 < a) (ha₂ : a ≤ 2)
    (h : tau X u (ofReal a) (ofReal a) ≤ A) :
    let J : ℝ := if (RCLike.I : 𝕜) = 0 then 2 else 3
    let L : ℝ := if (RCLike.I : 𝕜) = 0 then 2 else 6
    let b := ofReal (2 + (L * A) ^ (a/(a-1)))
    cot X u b b ≤ ofReal J := by sorry

/-! ## 5.1 The exact norm and its norming subspaces -/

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

/-- Uniform boundedness of the first chaos projections at some exponent strictly between one and
infinity. -/
def KConvex (ν : Measure 𝕜) := ∃ p ∈ Ioo (1 : ℝ≥0∞) ∞, kConst X ν p < ∞

/-- The moment conditions on a probability measure supplied by the theorem context. -/
def NormalizedLaw (ν : Measure 𝕜) :=
  SymmetricLaw 𝕜 ν id ∧ AllMoments ν ∧ eLpNorm id 2 ν = 1

/-- An isometric norming subspace suffices for the dual test. Its conjugate projection constant
equals the primal one. -/
theorem norming_projection [CompleteSpace X] (hν : NormalizedLaw ν)
    (hp : p ∈ Ioo 1 ∞) (J : Y →ₗᵢ[𝕜] StrongDual 𝕜 X)
    (hJ : ∀ x, ‖x‖ₑ = ⨆ (y : Y) (_ : ‖y‖ ≤ 1), ‖J y x‖ₑ) (n : ℕ) :
    projectionAt X ν p n = projectionAt Y ν (partner p) n ∧
    ∀ x : Fin n → X, lawNorm ν p x ≤ projectionAt X ν p n * dualTest X ν (partner p) J x := by sorry

/-- The finite first chaos projection has norm exactly equal to the dual-test constant, on any
independent realization of the law. -/
theorem projection_norm [CompleteSpace X] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X]
    (hν : NormalizedLaw ν) (hp : p ∈ Ioo 1 ∞) [Fact (1 ≤ p)]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (a : Fin n → Ω → 𝕜)
    (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) ν μ) :
    ∃ P : Lp X p μ →L[𝕜] Lp X p μ, P.comp P = P ∧ P.toLinearMap.range = firstChaos μ a p ∧
      ‖P‖ₑ = projectionAt X ν p n ∧
      ∀ F, ∀ᵐ w ∂μ, P F w = ∑ i, a i w • (∫ t, conj (a i t) • F t ∂μ) := by sorry

/-- Identify the exact dual-test constant with the first Walsh projection of UMDSpaces. -/
theorem projectionAt_real_iff (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {a : ℝ} (ha : 1 < a) (n : ℕ) (C : ℝ≥0) :
    projectionAt E TauCeti.Probability.rademacherMeasure (ofReal a) n ≤ C ↔
      ∀ f : Cube n → E, cubeNorm a (rademacherProj f) ≤ C * cubeNorm a f := by sorry

/-- Changing the projection exponent costs the product of the primal and dual moment comparison
factors. -/
theorem k_change_moment (hu : IsUnitLaw u) (hp : p ∈ Ioo 1 ∞) (hq : q ∈ Ioo 1 ∞)
    (h : MomentBound u X p q A) (h' : MomentBound u (StrongDual 𝕜 X) (partner p) (partner q) B)
    (n : ℕ) : projectionAt X u p n ≤ A * B * projectionAt X u q n := by sorry

/-- The sign and phase projection constants on a complex space differ by at most a factor π²/4
in either direction. -/
theorem k_realification (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E]
    (hp : p ∈ Ioo 1 ∞) (n : ℕ) :
    let R := projectionAt E TauCeti.Probability.rademacherMeasure p n
    let C := projectionAt E phaseLaw p n
    R ≤ ofReal (Real.pi^2/4) * C ∧ C ≤ ofReal (Real.pi^2/4) * R := by sorry

/-- Transport the projection at each finite length. Gaussian normalization at the
same exponent makes the real-sign bound exact. -/
theorem projectionAt_complexification (E Z : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [NormedSpace ℂ Z] [CompleteSpace Z]
    (e : Z ≃ₗ[ℂ] TauCeti.Complexification E)
    (hr : ∀ x : E, ‖e.symm (TauCeti.Complexification.ofReal x)‖ = ‖x‖)
    (hc : ∀ z, max ‖(e z).re‖ ‖(e z).im‖ ≤ ‖z‖) (hp : p ∈ Ioo 1 ∞) (n : ℕ) :
    let R := projectionAt E TauCeti.Probability.rademacherMeasure p n
    let S := projectionAt Z TauCeti.Probability.rademacherMeasure p n
    let P := projectionAt Z phaseLaw p n
    R ≤ S ∧ S ≤ 2 * R ∧ P ≤ ofReal (Real.pi^2 / 2) * R ∧
      ((∀ z, ‖z‖ = gaussianPairNorm p (e z)) → S = R ∧ P ≤ ofReal (Real.pi^2 / 4) * R) := by sorry

/-- At the same exponent, Bochner Lᵖ preserves the projection constant whenever scalar Lᵖ is
nonzero. -/
theorem k_bochner [CompleteSpace X] (hu : IsUnitLaw u) (μ : Measure Ω)
    (hp : p ∈ Ioo 1 ∞) [Fact (1 ≤ p)] [Nontrivial (Lp 𝕜 p μ)] :
    kConst (Lp X p μ) u p = kConst X u p := by sorry

/-! ## 5.2 Complementation, dual type and the dual of the coefficient space -/

/-- Cotype q gives type q′ on the dual at a cost of the projection constant at q. -/
theorem dual_type (hu : IsUnitLaw u) (hq : 2 ≤ q) (hf : q < ∞) :
    tau (StrongDual 𝕜 X) u (partner q) (partner q) ≤ cot X u q q * kConst X u q := by sorry

/-- The diagonal function on the cube witnesses growth of the projection norm on ℓ¹. -/
theorem k_lower_l1 (hp : p ∈ Ioo 1 ∞) (n : ℕ) :
    ofReal (Real.sqrt n) ≤ bestSignConstant 2 1 *
      kConst (PiLp 1 (fun _ : Fin (2^n) ↦ ℝ)) TauCeti.Probability.rademacherMeasure p := by sorry

/-- Uniform first chaos bounds for the unit law imply both nontrivial type and finite cotype. -/
theorem type_of_k [CompleteSpace X] (hu : IsUnitLaw u) (hk : KConvex X u) :
    NontrivialType X u ∧ FiniteCotype X u := by sorry

/-- Uniform bounds on the finite projections give strong convergence over finite subsets. -/
theorem projection_limit [CompleteSpace X] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X]
    {ι : Type*} [Infinite ι] (hu : IsUnitLaw u) (hp : p ∈ Ioo 1 ∞) [Fact (1 ≤ p)]
    (hk : kConst X u p < ∞) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : ι → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) u μ) :
    ∃ P : Lp X p μ →L[𝕜] Lp X p μ, P.comp P = P ∧ P.toLinearMap.range = firstChaos μ a p ∧
      ‖P‖ₑ = kConst X u p ∧
      ∀ F, HasChaosCoefficients μ a p (P F) (fun i ↦ ∫ t, conj (a i t) • F t ∂μ) := by sorry

/-- The finite pairing uses just the projection norm at the given cardinality. -/
theorem finite_chaos_dual [CompleteSpace X] {ι : Type*} [Fintype ι] (hu : IsUnitLaw u)
    (hp : p ∈ Ioo 1 ∞) (h : p.HolderConjugate q) [Fact (1 ≤ p)] [Fact (1 ≤ q)]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : ι → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) u μ) :
    let V := firstChaos (X := X) μ a p
    let W := firstChaos (X := StrongDual 𝕜 X) μ (fun i w ↦ conj (a i w)) q
    ∃ J : W ≃L[𝕜] StrongDual 𝕜 V, (∀ G, ‖J G‖ ≤ ‖G‖) ∧
      (⨆ G : W, ‖G‖ₑ / ‖J G‖ₑ) = projectionAt X u p (Fintype.card ι) ∧
      ∀ (G : W) (F : V), J G F = ∫ w, G.val w (F.val w) ∂μ := by sorry

/-- Under a uniform projection bound, integration identifies the dual of the first chaos with
the conjugated dual-valued chaos. -/
theorem chaos_dual [CompleteSpace X] {ι : Type*} (hu : IsUnitLaw u)
    (hp : p ∈ Ioo 1 ∞) (h : p.HolderConjugate q) [Fact (1 ≤ p)] [Fact (1 ≤ q)]
    (hk : kConst X u p < ∞) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : ι → Ω → 𝕜) (hi : iIndepFun a μ) (ha : ∀ i, HasLaw (a i) u μ) :
    let V := firstChaos (X := X) μ a p
    let W := firstChaos (X := StrongDual 𝕜 X) μ (fun i w ↦ conj (a i w)) q
    ∃ J : W ≃L[𝕜] StrongDual 𝕜 V, (∀ G, ‖J G‖ ≤ ‖G‖) ∧
      (∀ G, ‖G‖ₑ ≤ kConst X u p * ‖J G‖ₑ) ∧
      ∀ (G : W) (F : V), J G F = ∫ w, G.val w (F.val w) ∂μ := by sorry

/-! ## 5.3 Normalized laws and Gaussian projections -/

/-- The first absolute moment of a normalized law gives a lower bound for its projection
constant. -/
theorem k_law_lower (hu : IsUnitLaw u) (hν : NormalizedLaw ν) (hp : p ∈ Ioo 1 ∞) :
    eLpNorm id 1 ν ^ 2 * kConst X u p ≤ kConst X ν p := by sorry

/-- Sum comparisons on the space and its dual give an upper bound for the projection constant of
the new law. -/
theorem k_law (hu : IsUnitLaw u) (hν : NormalizedLaw ν) (hp : p ∈ Ioo 1 ∞)
    (h : ∀ (k : ℕ) (x : Fin k → X), lawNorm ν p x ≤ A * lawNorm u p x)
    (h' : ∀ (k : ℕ) (y : Fin k → StrongDual 𝕜 X),
      lawNorm ν (partner p) y ≤ B * lawNorm u (partner p) y) :
    kConst X ν p ≤ A * B * kConst X u p := by sorry

/-- K-convexity is equivalent for the unit law and any normalized symmetric law with all
moments. -/
theorem k_iff_law [CompleteSpace X] (hu : IsUnitLaw u) (hν : NormalizedLaw ν) :
    KConvex X ν ↔ KConvex X u := by sorry

/-- Gaussian type two bounds the norm of the Gaussian first chaos projection on L². -/
theorem gaussian_projection [CompleteSpace X] (hg : IsStandardGaussianLaw g) :
    kConst X g 2 ≤ tau X g 2 2 := by sorry

/-- Gaussian type two bounds the sign projection on L² after division by the mean absolute value
of a standard real Gaussian. -/
theorem real_projection (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] :
    eLpNorm id 1 (gaussianReal 0 1) * kConst E TauCeti.Probability.rademacherMeasure 2 ≤
      tau E (gaussianReal 0 1) 2 2 := by sorry

/-! ## 6.1 Commuting projections and the Walsh resolvent -/


/-- A quantitative lower bound for the identity plus a convex combination of commuting projections. -/
theorem projection_gap {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {a : ℝ} (ha : 1 < a) (ha₂ : a ≤ 2) (hA : 1 ≤ A)
    (ht : tau E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A)
    (P : Fin m → E →L[ℝ] E) (hc : ∀ i j, (P i).comp (P j) = (P j).comp (P i))
    (hi : ∀ i, (P i).comp (P i) = P i) (hp : ∀ i, ‖P i‖ ≤ 1)
    (b : Fin m → ℝ≥0) (hb : ∑ i, b i = 1) (x : E) :
    ‖x‖ / (4 * (2 * (A:ℝ)) ^ (a/(a-1))) ≤ ‖x + ∑ i, (b i : ℝ) • P i x‖ := by sorry

section Walsh
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- A radial multiplier applied to a Walsh polynomial given by its coefficients. -/
def walsh (b : ℕ → ℂ) (x : Finset (Fin n) → E) (w : Cube n) :=
  ∑ s, (b s.card * ∏ i ∈ s, if w i then (1:ℂ) else -1) • x s

/-- Average over the coordinates in the given set while keeping all other signs fixed. -/
def eraseAverage (s : Finset (Fin n)) (f : Cube n → E) (w : Cube n) :=
  cubeMean (fun z : Cube n ↦ f (fun i ↦ if i ∈ s then z i else w i))

/-- Independent coordinate erasure realizes the multiplier exp(−tk) on Walsh degree k. -/
theorem walsh_semigroup (x : Finset (Fin n) → E) {t : ℝ} (ht : 0 ≤ t) :
    let r := Real.exp (-t)
    walsh (fun k ↦ (r:ℂ)^k) x = fun w ↦ ∑ s : Finset (Fin n),
      ((1-r)^s.card * r^(n-s.card)) • eraseAverage s (walsh 1 x) w := by sorry

/-- The dimension-independent constant in the imaginary-axis Walsh resolvent estimate for type a
with bound T. -/
def resolventConstant (a T : ℝ) := 4 * Real.pi * (2*T) ^ (a/(a-1))

/-- Bound the Walsh degree resolvent on the imaginary axis and outside a sector about the
positive real axis. -/
theorem walsh_resolvent [CompleteSpace E] {a : ℝ} (ha : 1 < a) (ha₂ : a ≤ 2) (hA : 1 ≤ A)
    (ht : tau E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A)
    (x : Finset (Fin n) → E) :
    let L := resolventConstant a A
    let θ := Real.arctan (2*L)
    let R := fun z : ℂ ↦ cubeNorm a (walsh (fun k ↦ (z-k)⁻¹) x)
    (∀ t : ℝ, t ≠ 0 → R (Complex.I*t) ≤ L/|t| * cubeNorm a (walsh 1 x)) ∧
    ∀ z : ℂ, z ≠ 0 → θ ≤ |z.arg| →
      R z ≤ 2*L/(Real.sin θ * ‖z‖) * cubeNorm a (walsh 1 x) := by sorry

/-! ## 6.2 Extracting the first degree -/

/-- Extend the Walsh semigroup bound to a complex sector by the squared resolvent. -/
theorem walsh_analytic [CompleteSpace E] {a : ℝ} (ha : 1 < a) (ha₂ : a ≤ 2) (hA : 1 ≤ A)
    (ht : tau E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A)
    (x : Finset (Fin n) → E) :
    let L := resolventConstant a A
    ∀ z : ℂ, |z.arg| < Real.pi/2 - Real.arctan (2*L) →
      cubeNorm a (walsh (fun k ↦ Complex.exp (-z*k)) x) ≤
        (Real.exp 1 + 1/Real.pi) * (4*L^2+1) * cubeNorm a (walsh 1 x) := by sorry
end Walsh

/-- A real type bound gives an explicit dimension-independent estimate for the first Walsh
projection. -/
theorem k_of_type (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {a : ℝ} (ha : 1 < a) (ha₂ : a ≤ 2) (hA : 1 ≤ A)
    (ht : tau E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A) :
    let L := resolventConstant a A
    kConst E TauCeti.Probability.rademacherMeasure (ofReal a) ≤
      ofReal (Real.exp (Real.pi*L) * (Real.exp 1 + 1/Real.pi) * (4*L^2+1)) := by sorry

/-- Pisier’s theorem identifies K-convexity with nontrivial type. Nontrivial type is invariant
under duality. -/
theorem pisier [CompleteSpace X] (hu : IsUnitLaw u) :
    (KConvex X u ↔ NontrivialType X u) ∧
    (NontrivialType (StrongDual 𝕜 X) u ↔ NontrivialType X u) := by sorry

/-! ## 7.1 Independent entries and products of independent families -/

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

/-- Full contraction dominates both one-sided comparisons and triangular truncation. The product
of the comparison constants bounds full contraction. -/
theorem mask_bounds (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞) :
    max (plus X u p) (minus X u p) ≤ maskConst X .full u p ∧
    maskConst X .full u p ≤ plus X u p * minus X u p ∧
    maskConst X .lower u p ≤ maskConst X .full u p := by sorry

/-- The p-moment norm of an array randomized by one independent coefficient family per
coordinate. -/
def productNorm (u : Measure 𝕜) (p : ℝ≥0∞) {d : ℕ} (x : (Fin d → Fin n) → X) :=
  eLpNorm (fun z : Fin d × Fin n → 𝕜 ↦ ∑ i, (∏ j, z (j,i j)) • x i) p
    (Measure.pi fun _ ↦ u)

/-- For d families each comparison with independent entries costs the corresponding two-family
constant to the power d − 1. -/
theorem higher_products (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    {d : ℕ} (hd : 2 ≤ d) (x : (Fin d → Fin n) → X) (a : (Fin d → Fin n) → 𝕜) :
    lawNorm u p x ≤ plus X u p ^ (d-1) * productNorm X u p x ∧
    productNorm X u p x ≤ minus X u p ^ (d-1) * lawNorm u p x ∧
    productNorm X u p (fun i ↦ a i • x i) ≤
      (plus X u p * minus X u p) ^ (d-1) * ‖a‖ₑ * productNorm X u p x := by sorry

/-- A fixed number of families suffices. The constants are uniform in the width. -/
theorem higher_products_iff (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    {d : ℕ} (hd : 2 ≤ d) :
    (maskConst X .full u p < ∞ ↔
      ∃ C : ℝ≥0, ∀ (k : ℕ) (x : (Fin d → Fin k) → X) (a : (Fin d → Fin k) → 𝕜),
        productNorm X u p (fun i ↦ a i • x i) ≤ C * ‖a‖ₑ * productNorm X u p x) ∧
    (maskConst X .full u p < ∞ ↔
      ∃ C : ℝ≥0, ∀ (k : ℕ) (x : (Fin d → Fin k) → X),
        lawNorm u p x ≤ C * productNorm X u p x ∧
        productNorm X u p x ≤ C * lawNorm u p x) := by sorry

/-- Changing the exponent for a double sum costs at most the square of the two-way moment
comparison factor. -/
theorem mask_change_moment (M : Mask) (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    (hq : 1 ≤ q) (hg : q < ∞) (hA : MomentBound u X p q A) (hB : MomentBound u X q p B) :
    maskConst X M u p ≤ (A * B : ℝ≥0∞)^2 * maskConst X M u q := by sorry

/-! ## 7.2 Stability, Stein’s inequality and a triangular obstruction -/

/-- At the same exponent, Bochner Lᵖ preserves both mask constants whenever the scalar Lᵖ space
is nonzero. -/
theorem mask_bochner (M : Mask) (hu : IsUnitLaw u) (μ : Measure Ω)
    [Fact (1 ≤ p)] (hf : p < ∞) [Nontrivial (Lp 𝕜 p μ)] :
    maskConst (Lp X p μ) M u p = maskConst X M u p := by sorry

/-- For K-convex X, each mask estimate passes to the dual at the conjugate exponent with two
projection factors. -/
theorem mask_dual [CompleteSpace X] (M : Mask) (hu : IsUnitLaw u) (hp : p ∈ Ioo 1 ∞)
    (hk : kConst X u p < ∞) :
    maskConst (StrongDual 𝕜 X) M u (partner p) ≤ kConst X u p ^ 2 * maskConst X M u p ∧
    (maskConst (StrongDual 𝕜 X) M u (partner p) < ∞ ↔ maskConst X M u p < ∞) := by sorry

/-- The upper randomized martingale inequality controls lower triangular truncation with the
same constant. -/
theorem triangular_umd [CompleteSpace X] [NormedSpace ℝ X] [IsScalarTower ℝ 𝕜 X]
    (hu : IsUnitLaw u) {a : ℝ} (ha : 1 < a) (h : RandomBound X true a A) :
    maskConst X .lower u (ofReal a) ≤ A := by sorry

/-- The discrete Hilbert transform on ℓ²(ℤ) converges absolutely at each coordinate and has norm
at most π. -/
theorem discrete_hilbert (x : ℤ → 𝕜) (hx : MemLp x 2 Measure.count) :
    (∀ i : ℤ, Summable (fun j : ℤ ↦ x j / ((i:𝕜) - j))) ∧
    eLpNorm (fun i : ℤ ↦ ∑' j : ℤ, x j / ((i:𝕜) - j)) 2 Measure.count ≤
      ofReal Real.pi * eLpNorm x 2 Measure.count := by sorry

/-- Operator norm obstruction, with the diagonal included. -/
theorem triangle_witness (𝕜 : Type*) [RCLike 𝕜] (hn : 0 < n) :
    let V := EuclideanSpace 𝕜 (Fin n)
    ∃ B T : V →L[𝕜] V, ‖B‖ ≤ Real.pi ∧ Real.log n - 1 ≤ ‖T‖ ∧
      ∀ i j, T (EuclideanSpace.single j 1) i =
        if j ≤ i then B (EuclideanSpace.single j 1) i else 0 := by sorry

/-- Triangular truncation has a logarithmic lower bound on both operator and trace norms in
dimension n. -/
theorem triangle_lower (hu : IsUnitLaw u) (hn : 0 < n) (hp : 1 ≤ p) (hf : p < ∞) :
    let V := EuclideanSpace 𝕜 (Fin n)
    let L := ofReal ((Real.log n - 1) / Real.pi)
    L ≤ maskConst (V →L[𝕜] V) .lower u p ∧
    L ≤ maskConst (TauCeti.SchattenClass 𝕜 1 V V) .lower u p := by sorry

/-- Bounded triangular truncation of double unit sums at one finite exponent forces finite
cotype. -/
theorem cotype_of_triangle (hu : IsUnitLaw u) (hp : 1 ≤ p) (hf : p < ∞)
    (h : maskConst X .lower u p < ∞) : FiniteCotype X u := by sorry

/-! ## 7.3 Gaussian products and the lattice criterion -/

/-- The second-moment norm of a diagonal sum with two independent copies of the coefficient
family. -/
def diagonalNorm (g : Measure 𝕜) (x : Fin n → X) :=
  eLpNorm (fun z : (Fin n → 𝕜) × (Fin n → 𝕜) ↦ ∑ i, (z.1 i * z.2 i) • x i) 2
    ((Measure.pi fun _ ↦ g).prod (Measure.pi fun _ ↦ g))

/-- Domination of diagonal Gaussian products by a single Gaussian sum characterizes finite
cotype. -/
theorem diagonal_iff (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) :
    FiniteCotype X u ↔ ∃ C : ℝ≥0, ∀ (k : ℕ) (x : Fin k → X),
      diagonalNorm X g x ≤ C * lawNorm g 2 x := by sorry

/-- Two-sided Gaussian product comparison at moment two characterizes Pisier’s contraction property. -/
theorem gaussian_products (hu : IsUnitLaw u) (hg : IsStandardGaussianLaw g) :
    maskConst X .full u 2 < ∞ ↔ plus X g 2 < ∞ ∧ minus X g 2 < ∞ := by sorry

/-- In a real Banach lattice, finite cotype bounds full contraction of double sign sums at every
finite exponent. -/
theorem lattice_contraction (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [Lattice E]
    [IsOrderedAddMonoid E] [HasSolidNorm E] [IsOrderedModule ℝ E] [CompleteSpace E]
    {a b : ℝ} (ha : 2 ≤ a) (hb : 1 ≤ b)
    (h : cot E TauCeti.Probability.rademacherMeasure (ofReal a) (ofReal a) ≤ A) :
    maskConst E .full TauCeti.Probability.rademacherMeasure (ofReal b) ≤
      6 * ((bestSignConstant 2 1 * bestSignConstant b (2*a) : ℝ≥0) : ℝ≥0∞)^2 * ofReal a * A := by sorry

/-- Pisier's estimate for complex masks with the phase cotype constant. -/
theorem complex_lattice_contraction {E Z : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Lattice E] [IsOrderedAddMonoid E] [HasSolidNorm E] [IsOrderedModule ℝ E] [CompleteSpace E]
    [NormedAddCommGroup Z] [NormedSpace ℂ Z] [CompleteSpace Z] (L : LatticeComplexification E Z)
    {a b : ℝ} (ha : 2 ≤ a) (hb : 1 ≤ b) (h : cot Z phaseLaw (ofReal a) (ofReal a) ≤ A) :
    maskConst Z .full phaseLaw (ofReal b) ≤
      6 * ((bestSignConstant 2 1 * bestSignConstant b (2*a) : ℝ≥0) : ℝ≥0∞)^2 * ofReal a * A := by sorry

/-! ## 8.1 Interpolation of type, coefficient spaces and multipliers -/

section Interpolation
variable {E F W V : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup W]
  [CompleteSpace E] [CompleteSpace F] [CompleteSpace W]
  [AddCommGroup V] [TopologicalSpace V] [ContinuousAdd V] [T1Space V]
  {a b θ : ℝ}

/-- The geometric mean of the two endpoint bounds with weights 1 − θ and θ. -/
def blend (θ : ℝ) (A B : ℝ≥0∞) := A ^ (1-θ) * B ^ θ

/-- The interpolated type, projection, cotype and mask estimates, with one projection factor for
cotype and two for masks. -/
def InterpolationBounds (E F W : Type*) [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedAddCommGroup W] [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace 𝕜 W]
    (u : Measure 𝕜) (θ : ℝ) (a b p : ℝ≥0∞) : Prop :=
  let K := blend θ (kConst E u a) (kConst F u b)
  (a ≤ 2 → b ≤ 2 → tau W u p p ≤ blend θ (tau E u a a) (tau F u b b)) ∧
  (1 < a → 1 < b → kConst W u p ≤ K) ∧
  (2 ≤ a → 2 ≤ b → K < ∞ → cot W u p p ≤ K * blend θ (cot E u a a) (cot F u b b)) ∧
  (1 < a → 1 < b → K < ∞ → ∀ M, maskConst W M u p ≤
    K^2 * blend θ (maskConst E M u a) (maskConst F M u b))

/-- Complex interpolation gives the four estimates for uniform phases at the interpolated
exponent. -/
theorem complex_interpolation [NormedSpace ℂ E] [NormedSpace ℂ F] [Module ℂ V]
    (C : TauCeti.CompatibleCouple ℂ E F V) (ht : θ ∈ Ioo 0 1) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    InterpolationBounds E F (C.ComplexMethodSpace θ) phaseLaw θ (ofReal a) (ofReal b)
      (ofReal (((1-θ)/a + θ/b)⁻¹)) := by sorry

/-- The four estimates hold on any isometric realization of the finite domain of the second
mean. -/
theorem real_interpolation [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace 𝕜 W] [Module 𝕜 V]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [IsScalarTower ℝ 𝕜 E] [IsScalarTower ℝ 𝕜 F]
    (hu : IsUnitLaw u) (C : TauCeti.CompatibleCouple 𝕜 E F V)
    (ht : θ ∈ Ioo 0 1) (ha : 1 ≤ a) (hb : 1 ≤ b) (J : W →ₗ[𝕜] C.SumSpace)
    (hj : ∀ x, C.secondMean θ (ofReal a) (ofReal b) (J x) = ‖x‖ₑ)
    (hs : ∀ y, C.secondMean θ (ofReal a) (ofReal b) y < ∞ → ∃ x, J x = y) :
    InterpolationBounds E F W u θ (ofReal a) (ofReal b)
      (ofReal (((1-θ)/a + θ/b)⁻¹)) := by sorry
variable {ι : Type*} {p₀ p₁ : ℝ≥0∞} [Fact (1 ≤ p₀)] [Fact (1 ≤ p₁)] [Fact (1 ≤ p)]

/-- Fubini restricts to the closed spans of products, with no independence assumption. -/
theorem firstChaos_prod [CompleteSpace X] {Ω' ι' : Type*} [MeasurableSpace Ω']
    (μ : Measure Ω) (μ' : Measure Ω') [SigmaFinite μ] [SigmaFinite μ'] (hp : p < ∞)
    (a : ι → Ω → 𝕜) (b : ι' → Ω' → 𝕜)
    (ha : ∀ i, MemLp (a i) p μ) (hb : ∀ j, MemLp (b j) p μ') :
    let V := firstChaos (X := X) μ' b p
    let W := firstChaos (X := X) (μ.prod μ') (fun ij : ι × ι' ↦
      fun st ↦ a ij.1 st.1 * b ij.2 st.2) p
    ∃ T : ↥(firstChaos (X := V) μ a p) ≃ₗᵢ[𝕜] W,
      ∀ x, ∀ᵐ s ∂μ, ∀ᵐ t ∂μ', (T x).val (s, t) = (x.val s).val t := by sorry

/-- Products of one coordinate from each of d independent families. -/
def coordinateProducts {d : ℕ} (z : Fin d × ι → Ω → 𝕜) (i : Fin d → ι) (w : Ω) : 𝕜 :=
  ∏ j, z (j, i j) w

/-- View the endpoint spans as subspaces of the same space of integrable functions. -/
abbrev SpanCouple [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [Module 𝕜 V]
    (C : TauCeti.CompatibleCouple 𝕜 E F V) (μ : Measure Ω) (z : ι → Ω → 𝕜)
    (a b : ℝ≥0∞) [Fact (1 ≤ a)] [Fact (1 ≤ b)] :=
  TauCeti.CompatibleCouple 𝕜 ↥(firstChaos (X := E) μ z a) ↥(firstChaos (X := F) μ z b)
    (Lp C.SumSpace 1 μ)

/-- The two embeddings of the span couple agree almost everywhere with the pointwise inclusions
into the fibre sum. -/
def IsSpanCouple [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [Module 𝕜 V]
    (C : TauCeti.CompatibleCouple 𝕜 E F V) (μ : Measure Ω) (z : ι → Ω → 𝕜)
    (D : SpanCouple C μ z p₀ p₁) : Prop :=
  (∀ x, ∀ᵐ w ∂μ, D.embed₀ x w = C.fstToSum (x.val w)) ∧
  (∀ y, ∀ᵐ w ∂μ, D.embed₁ y w = C.sndToSum (y.val w))

/-- On a probability space the endpoint spans form a compatible couple in L¹ of the fibre sum. -/
theorem exists_spanCouple [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [Module 𝕜 V]
    (C : TauCeti.CompatibleCouple 𝕜 E F V) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (z : ι → Ω → 𝕜) (a b : ℝ≥0∞) [Fact (1 ≤ a)] [Fact (1 ≤ b)] :
    ∃ D : SpanCouple C μ z a b, IsSpanCouple C μ z D := by sorry

open TauCeti.CompatibleCouple.ComplexMethodSpace in
/-- Complex interpolation embeds contractively into the span of d-fold products. The inverse has
norm at most Kᵈ when the interpolated projection bound K is finite. -/
theorem complex_span_interpolation [NormedSpace ℂ E] [NormedSpace ℂ F] [Module ℂ V]
    (C : TauCeti.CompatibleCouple ℂ E F V) (ht : θ ∈ Ioo 0 1)
    (h₀ : p₀ ∈ Ioo 1 ∞) (h₁ : p₁ ∈ Ioo 1 ∞) (hp : p ∈ Ioo 1 ∞)
    (he : p⁻¹ = ofReal (1-θ) / p₀ + ofReal θ / p₁)
    {d : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Fin d × ι → Ω → ℂ)
    (hi : iIndepFun z μ) (hz : ∀ i, HasLaw (z i) phaseLaw μ)
    (D : SpanCouple C μ (coordinateProducts z) p₀ p₁)
    (hD : IsSpanCouple C μ (coordinateProducts z) D) :
    let K := blend θ (kConst E phaseLaw p₀) (kConst F phaseLaw p₁)
    let R := firstChaos (X := C.ComplexMethodSpace θ) μ (coordinateProducts z) p
    ∃ T : D.ComplexMethodSpace θ →L[ℂ] R, Function.Injective T ∧
      (∀ x, ∀ᵐ w ∂μ, toSum ((T x).val w) = D.sumSpaceEmbed (toSum x) w) ∧
      (∀ x, ‖T x‖ ≤ ‖x‖) ∧
      (K < ∞ → Function.Surjective T ∧ ∀ x, ‖x‖ₑ ≤ K^d * ‖T x‖ₑ) := by sorry

/-- Use the finite domain of the second mean on the sum of the endpoint spans. -/
theorem real_span_interpolation [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace 𝕜 W] [Module 𝕜 V]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [IsScalarTower ℝ 𝕜 E] [IsScalarTower ℝ 𝕜 F]
    (hu : IsUnitLaw u) (C : TauCeti.CompatibleCouple 𝕜 E F V) (ht : θ ∈ Ioo 0 1)
    (h₀ : p₀ ∈ Ioo 1 ∞) (h₁ : p₁ ∈ Ioo 1 ∞) (hp : p ∈ Ioo 1 ∞)
    (he : p⁻¹ = ofReal (1-θ) / p₀ + ofReal θ / p₁)
    (J : W →ₗ[𝕜] C.SumSpace) (hj : ∀ x, C.secondMean θ p₀ p₁ (J x) = ‖x‖ₑ)
    (hs : ∀ y, C.secondMean θ p₀ p₁ y < ∞ → ∃ x, J x = y)
    {d : ℕ} (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Fin d × ι → Ω → 𝕜)
    (hi : iIndepFun z μ) (hz : ∀ i, HasLaw (z i) u μ)
    (D : SpanCouple C μ (coordinateProducts z) p₀ p₁)
    (hD : IsSpanCouple C μ (coordinateProducts z) D) :
    let K := blend θ (kConst E u p₀) (kConst F u p₁)
    let R := firstChaos (X := W) μ (coordinateProducts z) p
    let N := D.secondMean θ p₀ p₁
    (∀ y, N y < ∞ → ∃ x : R, (∀ᵐ w ∂μ, J (x.val w) = D.sumSpaceEmbed y w) ∧ ‖x‖ₑ ≤ N y) ∧
    (K < ∞ → ∀ x : R, ∃ y, (∀ᵐ w ∂μ, J (x.val w) = D.sumSpaceEmbed y w) ∧
      N y ≤ K^d * ‖x‖ₑ) := by sorry

end Interpolation

/-! ## 8.2 Schatten classes -/

section Schatten
variable {H G : Type*} [NormedAddCommGroup H] [NormedAddCommGroup G]
    [InnerProductSpace 𝕜 H] [InnerProductSpace 𝕜 G] [CompleteSpace H] [CompleteSpace G]
    [Fact (1 ≤ p)]

/-- At an even Schatten exponent p the scalar comparison from moment two to p bounds the
type-two constant. -/
theorem schatten_even (hu : IsUnitLaw u) (hn : 0 < n) (hp : p = (2*n : ℕ))
    (h : MomentBound u 𝕜 p 2 A) :
    tau (TauCeti.SchattenClass 𝕜 p H G) u 2 2 ≤ A := by sorry

/-- Type and cotype of the native rectangular Schatten class in the open exponent range. -/
theorem schatten_geometry (hu : IsUnitLaw u) (hp : 1 < p) (hf : p < ∞) :
    let S := TauCeti.SchattenClass 𝕜 p H G
    tau S u (min p 2) (min p 2) < ∞ ∧ cot S u (max p 2) (max p 2) < ∞ := by sorry

/-- With both Hilbert spaces infinite-dimensional, full contraction holds exactly at two and
triangular truncation exactly for 1 < p < ∞. -/
theorem schatten_masks (hH : ¬FiniteDimensional 𝕜 H) (hG : ¬FiniteDimensional 𝕜 G) (hu : IsUnitLaw u) :
    let S := TauCeti.SchattenClass 𝕜 p H G
    (maskConst S .full u 2 < ∞ ↔ p = 2) ∧
    (maskConst S .lower u 2 < ∞ ↔ 1 < p ∧ p < ∞) := by sorry
end Schatten

end TauCetiRoadmap.TypeCotype
