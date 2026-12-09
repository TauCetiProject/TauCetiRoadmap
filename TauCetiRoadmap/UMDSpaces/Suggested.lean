/-
Copyright (c) 2026 Emiel Lorist. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Probability.Independence.Basic
public import Mathlib.Probability.Process.Filtration
public import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic
public import TauCeti.Analysis.Normed.Interpolation.RealMethod.SecondMean
public import TauCeti.Analysis.Normed.Module.FinitelyRepresentable
public import TauCeti.Analysis.SpecialFunctions.Pow.Burkholder
public import TauCeti.MeasureTheory.Function.ConditionalExpectation.Relative

/-!
# UMD spaces: target signatures

The README is the roadmap. These are suggested forms for selected targets.
The worked deductions show how the library lemmas and proposed statements compose.

Finite sign cubes fix the sample universe for the optimal constants. The transfer theorem
relates them to set-integral tests on any σ-finite filtration. On the interval the Haar
expansion includes the mean. The complex interpolation estimate uses Calderón’s space, and
the real estimate tests finite sign transforms in the Lions–Peetre second mean norm.
The transform and subordination targets use finite paths. For integer time,
BanachValuedMartingales §6.1 supplies the transform domain and backward
limit used in README §§3.2 and 5.1.
-/

public section
noncomputable section

open MeasureTheory Set Filter
open scoped ENNReal NNReal BigOperators Topology

namespace TauCetiRoadmap.UMDSpaces

variable {𝕜 E G Ω : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-! ## Layer 1: Finite tests for unconditional martingale differences -/

/-- Binary paths of length n, including the empty path. -/
abbrev Cube (n : ℕ) := Fin n → Bool

/-- Average with respect to the uniform probability on a finite sign cube. -/
def cubeMean {n : ℕ} {V : Type*} [AddCommMonoid V] [Module ℝ V] (f : Cube n → V) : V :=
  (Fintype.card (Cube n) : ℝ)⁻¹ • ∑ w, f w

/-- The probability-normalized pth moment of the norm on a sign cube. -/
def cubeNorm {n : ℕ} {V : Type*} [Norm V] (p : ℝ) (f : Cube n → V) : ℝ :=
  (cubeMean (fun w => ‖f w‖ ^ p)) ^ (1 / p)

/-- The amplitude at level i can see only the preceding coordinates. -/
def walshDiff {n : ℕ} (a : (i : Fin n) → Cube i.val → E) (i : Fin n) (w : Cube n) : E :=
  let v := a i (fun j => w ⟨j.val, j.isLt.trans i.isLt⟩)
  if w i then v else -v

/-- A uniform bound on every finite Walsh transform with deterministic scalar phases. -/
def CubeBound (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : ℝ) (C : ℝ≥0) : Prop :=
  ∀ (n : ℕ) (a : (i : Fin n) → Cube i.val → E) (c : Fin n → 𝕜), (∀ i, ‖c i‖ = 1) →
    cubeNorm p (fun w => ∑ i, c i • walshDiff a i w) ≤
      C * cubeNorm p (fun w => ∑ i, walshDiff a i w)

/-- The least admissible Walsh bound, with value ∞ when there is no finite bound. -/
def beta (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E] (p : ℝ) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : CubeBound 𝕜 E p C), (C : ℝ≥0∞)

/-- Every exponent strictly between one and infinity has a finite Walsh bound. -/
def IsUMD (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E] : Prop :=
  ∀ p : ℝ, 1 < p → ∃ C : ℝ≥0, CubeBound 𝕜 E p C

/-- An admissible bound dominates the optimal constant. -/
theorem beta_le_of_cubeBound {p : ℝ} {C : ℝ≥0} (h : CubeBound 𝕜 E p C) :
    beta 𝕜 E p ≤ C :=
  iInf_le_of_le C (iInf_le_of_le h le_rfl)

/-- At a finite exponent above one the least finite bound is attained. -/
theorem cubeBound_iff_beta_le {p : ℝ} (hp : 1 < p) (C : ℝ≥0) :
    CubeBound 𝕜 E p C ↔ beta 𝕜 E p ≤ C := by sorry

/-- Extrapolation compares the optimal Walsh bounds at two exponents. -/
theorem change_exponent {p q : ℝ} (hp : 1 < p) (hq : 1 < q) :
    beta 𝕜 E p ≤ ENNReal.ofReal (8 * (3 * Real.exp 1 + 1) *
      (p / q + Real.conjExponent p / Real.conjExponent q)) * beta 𝕜 E q := by sorry

/-- A single finite bound characterizes UMD. -/
theorem isUMD_iff_one_exponent {q : ℝ} (hq : 1 < q) :
    IsUMD 𝕜 E ↔ ∃ C : ℝ≥0, CubeBound 𝕜 E q C := by sorry

/-- The kth difference runs from F k to F (k+1). The integral test is local at time k. -/
def LpDifferences [m : MeasurableSpace Ω] [NormedSpace ℝ E] [CompleteSpace E] (μ : Measure Ω)
    (F : Filtration ℕ m) (p : ℝ) {n : ℕ} (d : Fin n → Ω → E) : Prop :=
  ∀ i, AEStronglyMeasurable[F (i.val + 1)] (d i) μ ∧ MemLp (d i) (ENNReal.ofReal p) μ ∧
    ∀ A : Set Ω, MeasurableSet[F i.val] A → μ A < ∞ → ∫ w in A, d i w ∂μ = 0

/-- Transfer to arbitrary sample spaces, with precisely the dyadic bound. -/
theorem signed_sum_le [NormedSpace ℝ E] [CompleteSpace E] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 E p C) {n : ℕ}
    (d : Fin n → Ω → E) (hd : LpDifferences μ F p d) (c : Fin n → 𝕜)
    (hc : ∀ i, ‖c i‖ ≤ 1) :
    eLpNorm (fun w => ∑ i, c i • d i w) (ENNReal.ofReal p) μ ≤
      C * eLpNorm (fun w => ∑ i, d i w) (ENNReal.ofReal p) μ := by sorry

/-- Randomize a finite sequence on an independent sign cube. -/
def randomNorm [MeasurableSpace Ω] (μ : Measure Ω) (p : ℝ) {n : ℕ} (d : Fin n → Ω → E) : ℝ≥0∞ :=
  eLpNorm (fun w => cubeNorm p (fun r : Cube n => ∑ i, if r i then d i w else -d i w))
    (ENNReal.ofReal p) μ

/-- One-sided bounds are tested on general filtrations. A finite initial event can be normalized
to a probability. Probability tests can in turn be approximated by finite filtrations. -/
def RandomBound (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (upper : Bool) (p : ℝ) (C : ℝ≥0) : Prop :=
  ∀ (N : ℕ) (μ : Measure (Fin N)) [IsProbabilityMeasure μ]
    (F : Filtration ℕ (⊤ : MeasurableSpace (Fin N))) (n : ℕ) (d : Fin n → Fin N → E),
    LpDifferences μ F p d →
    let plain := eLpNorm (fun w => ∑ i, d i w) (ENNReal.ofReal p) μ
    let rand := randomNorm μ p d
    if upper then rand ≤ C * plain else plain ≤ C * rand

/-- The optimal upper or lower estimate for independent sign randomization. -/
def betaRandom (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (upper : Bool) (p : ℝ) :
    ℝ≥0∞ := ⨅ (C : ℝ≥0) (_ : RandomBound E upper p C), (C : ℝ≥0∞)

/-- Upper and lower randomized bounds at one exponent characterize UMD. -/
theorem randomized_iff [NormedSpace ℝ E] [CompleteSpace E] {p : ℝ} (hp : 1 < p) :
    IsUMD 𝕜 E ↔ (∃ A : ℝ≥0, RandomBound E true p A) ∧
      (∃ B : ℝ≥0, RandomBound E false p B) := by sorry

/-- Each one-sided randomized bound transfers to σ-finite filtrations with its constant. -/
theorem random_transfer [NormedSpace ℝ E] [CompleteSpace E] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F] {p : ℝ} (hp : 1 < p)
    {upper : Bool} {C : ℝ≥0} (hC : RandomBound E upper p C)
    {n : ℕ} (d : Fin n → Ω → E) (hd : LpDifferences μ F p d) :
    let plain := eLpNorm (fun w => ∑ i, d i w) (ENNReal.ofReal p) μ
    let rand := randomNorm μ p d
    if upper then rand ≤ C * plain else plain ≤ C * rand := by sorry

/-- Complex phases cost at most π/2 times the real-sign bound. -/
theorem beta_restrictScalars (X : Type*) [NormedAddCommGroup X] [NormedSpace ℂ X]
    [NormedSpace ℝ X] [IsScalarTower ℝ ℂ X] {p : ℝ} (hp : 1 < p) :
    beta ℝ X p ≤ beta ℂ X p ∧ beta ℂ X p ≤ ENNReal.ofReal (Real.pi / 2) * beta ℝ X p := by sorry

/-! ## Layer 2: Unconditional decompositions and the Haar system -/

/-- Pairwise disjoint continuous linear projections of arbitrary rank. -/
structure ProjectionFamily (ι 𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] where
  proj : ι → E →L[𝕜] E
  idem : ∀ i x, proj i (proj i x) = proj i x
  disjoint : ∀ i j, i ≠ j → ∀ x, proj i (proj j x) = 0

/-- The projection series converges unconditionally to each vector. -/
def ProjectionFamily.Unconditional {ι : Type*} (D : ProjectionFamily ι 𝕜 E) : Prop :=
  ∀ x, HasSum (fun i => D.proj i x) x

/-- Density and uniform finite coefficient estimates characterize unconditional decompositions. -/
theorem projection_multiplier_criterion {ι : Type*} [CompleteSpace E] (D : ProjectionFamily ι 𝕜 E) :
    D.Unconditional ↔ Dense {z | ∃ (s : Finset ι) (x : E), z = ∑ i ∈ s, D.proj i x} ∧
      ∃ C : ℝ≥0, ∀ (s : Finset ι) (x : E) (a : ι → 𝕜), (∀ i, ‖a i‖ ≤ 1) →
        ‖∑ i ∈ s, a i • D.proj i x‖ ≤ C * ‖∑ i ∈ s, D.proj i x‖ := by sorry

/-- Primal randomized upper and lower tests characterize unconditionality. -/
theorem projection_random_criterion {ι : Type*} [CompleteSpace E] (D : ProjectionFamily ι 𝕜 E)
    (hD : Dense {z | ∃ (s : Finset ι) (x : E), z = ∑ i ∈ s, D.proj i x})
    {p : ℝ} (hp : 1 ≤ p) :
    D.Unconditional ↔ ∃ A B : ℝ≥0, ∀ x : E,
      (∀ (n : ℕ) (j : Fin n ↪ ι), cubeNorm p (fun r : Cube n =>
        ∑ i, if r i then D.proj (j i) x else -D.proj (j i) x) ≤ A * ‖x‖) ∧
      ‖x‖ₑ ≤ B * ⨆ (n : ℕ) (j : Fin n ↪ ι), ENNReal.ofReal (cubeNorm p (fun r : Cube n =>
        ∑ i, if r i then D.proj (j i) x else -D.proj (j i) x)) := by sorry

/-- Four sequence tests for unconditional summability in a Banach space. -/
theorem unconditional_series [CompleteSpace E] (x : ℕ → E) :
    (Summable x ↔ ∀ a : ℕ → 𝕜, (∀ i, ‖a i‖ ≤ 1) → Summable (fun i => a i • x i)) ∧
    (Summable x ↔ ∀ a : ℕ → Bool, ∃ z, Tendsto (fun n => ∑ i ∈ Finset.range n,
      if a i then x i else 0) atTop (𝓝 z)) ∧
    (Summable x ↔ ∀ a : ℕ → Bool, ∃ z, Tendsto (fun n => ∑ i ∈ Finset.range n,
      if a i then x i else -x i) atTop (𝓝 z)) ∧
    (Summable x ↔ ∀ π : ℕ ≃ ℕ, ∃ z, Tendsto (fun n => ∑ i ∈ Finset.range n, x (π i))
      atTop (𝓝 z)) := by sorry

/-- A bounded multiplier of an unconditional decomposition sums to a bounded operator. -/
theorem projection_multiplier {ι : Type*} [CompleteSpace E] (D : ProjectionFamily ι 𝕜 E)
    (hD : D.Unconditional) (C : ℝ≥0)
    (hc : ∀ (s : Finset ι) (x : E) (c : ι → 𝕜), (∀ i, ‖c i‖ = 1) →
      ‖∑ i ∈ s, c i • D.proj i x‖ ≤ C * ‖∑ i ∈ s, D.proj i x‖)
    (a : ι → 𝕜) (M : ℝ≥0) (ha : ∀ i, ‖a i‖ ≤ M) :
    ∃ T : E →L[𝕜] E, ‖T‖ ≤ C * M ∧ ∀ x, HasSum (fun i => a i • D.proj i x) (T x) := by sorry

/-- The dual test uses the maximum over the cube at the endpoint p = 1. -/
def dualCubeNorm {n : ℕ} {V : Type*} [SeminormedAddCommGroup V] (p : ℝ) (f : Cube n → V) : ℝ :=
  if p = 1 then (Finset.univ.sup (fun w : Cube n => ‖f w‖₊) : ℝ≥0) else cubeNorm (Real.conjExponent p) f

/-- Paired primal and adjoint random upper bounds detect an unconditional Schauder decomposition. -/
theorem schauder_dual_random_test [CompleteSpace E] (D : ProjectionFamily ℕ 𝕜 E)
    (hs : ∀ x, Tendsto (fun n => ∑ i ∈ Finset.range n, D.proj i x) atTop (𝓝 x))
    {p : ℝ} (hp : 1 ≤ p) : D.Unconditional ↔
    ∃ C : ℝ≥0, ∀ n : ℕ, (∀ x : E, cubeNorm p (fun r : Cube n =>
      ∑ i : Fin n, if r i then D.proj i.val x else -D.proj i.val x) ≤
      C * ‖∑ i : Fin n, D.proj i.val x‖) ∧ (∀ y : StrongDual 𝕜 E,
        dualCubeNorm p (fun r : Cube n => ∑ i : Fin n,
          if r i then y.comp (D.proj i.val) else -y.comp (D.proj i.val)) ≤
          C * ‖∑ i : Fin n, y.comp (D.proj i.val)‖) := by sorry

/-- The half-open interval [a,a+l) carries the cancellative Haar projection for l>0. -/
def haarPiece [NormedSpace ℝ E] (a l : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  let mid := a + l / 2
  let v := l⁻¹ • ((∫ t in Ico a mid, f t) - ∫ t in Ico mid (a + l), f t)
  if x ∈ Ico a mid then v else if x ∈ Ico mid (a + l) then -v else 0

/-- The cancellative projection on interval j of generation k of the shifted grid. -/
def gridPiece [NormedSpace ℝ E] (b : ℤ → ℝ) (i : ℤ × ℤ) (f : ℝ → E) : ℝ → E :=
  let l := (2 : ℝ) ^ (-i.1)
  haarPiece (b i.1 + (i.2 : ℝ) * l) l f

/-- Adjacent generations of the translated grids are nested. -/
def IsDyadicOffset (b : ℤ → ℝ) : Prop :=
  ∀ k, ∃ z : ℤ, b k = b (k+1) + (z : ℝ) * (2 : ℝ) ^ (-(k+1))

/-- Finitely many cancellative projections of f approximate f on every dyadic grid on ℝ. -/
theorem haar_approximation [NormedSpace ℝ E] [CompleteSpace E] (b : ℤ → ℝ) (hb : IsDyadicOffset b)
    {p : ℝ} (hp : 1 < p) (f : ℝ → E) (hf : MemLp f (ENNReal.ofReal p) volume)
    (ε : ℝ≥0) (hε : 0 < ε) : ∃ s : Finset (ℤ × ℤ),
    eLpNorm (fun x => f x - ∑ i ∈ s, gridPiece b i f x) (ENNReal.ofReal p) volume < ε := by sorry

/-- The mean and the interval Haar projections approximate in Lᵖ, including L¹. -/
theorem unit_haar_approximation [NormedSpace ℝ E] [CompleteSpace E] {p : ℝ} (hp : 1 ≤ p)
    (f : ℝ → E) (hf : MemLp f (ENNReal.ofReal p) (volume.restrict (Ico 0 1)))
    (ε : ℝ≥0) (hε : 0 < ε) : ∃ s : Finset (ℕ × ℕ), (∀ ij ∈ s, ij.2 < 2 ^ ij.1) ∧
    eLpNorm (fun x => f x - ((∫ t in Ico (0 : ℝ) 1, f t) +
      ∑ ij ∈ s, gridPiece (fun _ => 0) ((ij.1 : ℤ), (ij.2 : ℤ)) f x))
      (ENNReal.ofReal p) (volume.restrict (Ico 0 1)) < ε := by sorry

/-- Signed Haar projections on any compatible grid on the line recover the Walsh bound. -/
theorem haar_bound_iff [NormedSpace ℝ E] [CompleteSpace E] (b : ℤ → ℝ) (hb : IsDyadicOffset b)
    {p : ℝ} (hp : 1 < p) (C : ℝ≥0) : CubeBound 𝕜 E p C ↔
    ∀ (f : ℝ → E), MemLp f (ENNReal.ofReal p) volume → ∀ (s : Finset (ℤ × ℤ)) (c : ℤ × ℤ → 𝕜),
      (∀ i, ‖c i‖ ≤ 1) → eLpNorm (fun x => ∑ i ∈ s, c i • gridPiece b i f x)
        (ENNReal.ofReal p) volume ≤ C * eLpNorm f (ENNReal.ofReal p) volume := by sorry

/-- The noncancellative root and the cancellative intervals on [0,1). -/
theorem unit_haar_bound_iff [NormedSpace ℝ E] [CompleteSpace E] {p : ℝ} (hp : 1 < p) (C : ℝ≥0) :
    CubeBound 𝕜 E p C ↔ ∀ (f : ℝ → E), MemLp f (ENNReal.ofReal p) (volume.restrict (Ico 0 1)) →
      ∀ (s : Finset (ℕ × ℕ)) (c : ℕ × ℕ → 𝕜) (c₀ : 𝕜), (∀ ij ∈ s, ij.2 < 2 ^ ij.1) →
      (∀ ij, ‖c ij‖ ≤ 1) → ‖c₀‖ ≤ 1 →
      eLpNorm (fun x => c₀ • (∫ t in Ico (0 : ℝ) 1, f t) +
        ∑ ij ∈ s, c ij • gridPiece (fun _ => 0) ((ij.1 : ℤ), (ij.2 : ℤ)) f x)
        (ENNReal.ofReal p) (volume.restrict (Ico 0 1)) ≤
      C * eLpNorm f (ENNReal.ofReal p) (volume.restrict (Ico 0 1)) := by sorry

/-! ## Layer 3: Burkholder functions and Hilbert-space subordination -/

/-- Real concavity along each diagonal direction determined by a scalar phase. -/
def ZigzagConcave (𝕜 : Type*) [RCLike 𝕜] [NormedSpace 𝕜 E] [NormedSpace ℝ E] (U : E → E → ℝ) : Prop :=
  ∀ (x y : E) (c : 𝕜), ‖c‖ = 1 → ConcaveOn ℝ univ (fun z => U (x+z) (y+c • z))

/-- Local lower bounds give the continuity needed by the midpoint Jensen theorem. -/
theorem continuous_of_midpoint_concave [NormedSpace ℝ E] (u : E → ℝ)
    (hloc : ∀ x : E, ∃ b : ℝ, ∀ᶠ z in 𝓝 x, b ≤ u z)
    (hmid : ∀ x y, (u x + u y) / 2 ≤ u (midpoint ℝ x y)) : Continuous u := by sorry

/-- Finite centered Jensen tests characterize zigzag concavity. -/
theorem zigzag_iff_jensen [NormedSpace ℝ E] (U : E → E → ℝ) :
    ZigzagConcave 𝕜 U ↔ ∀ (n : ℕ) (t : Fin n → ℝ) (z : Fin n → E),
      (∀ i, 0 ≤ t i) → ∑ i, t i = 1 → ∑ i, t i • z i = 0 →
      ∀ (x y : E) (c : 𝕜), ‖c‖ = 1 → ∑ i, t i * U (x+z i) (y+c • z i) ≤ U x y := by sorry

/-- A phase-invariant homogeneous Burkholder majorant characterizes an admissible bound. -/
theorem burkholder_certificate [NormedSpace ℝ E] {p : ℝ} (hp : 1 < p)
    (C : ℝ≥0) : CubeBound 𝕜 E p C ↔ ∃ U : E → E → ℝ, ZigzagConcave 𝕜 U ∧ U 0 0 = 0 ∧
      (∀ x y, ‖y‖ ^ p - (C : ℝ) ^ p * ‖x‖ ^ p ≤ U x y) ∧
      (∀ (a : 𝕜) (x y : E), U (a • x) (a • y) = ‖a‖ ^ p * U x y) ∧
      (∀ (a b : 𝕜), ‖a‖ = 1 → ‖b‖ = 1 → ∀ x y, U (a • x) (b • y) = U x y) := by sorry

/-- The larger of p and its Hölder conjugate. -/
def pStar (p : ℝ) : ℝ := max p (Real.conjExponent p)

/-- Concavity and reciprocity of the scalar majorant force b ≥ p−1. -/
theorem scalar_lower_from_concave {p b : ℝ} (hp : 1 < p) (hb : 0 ≤ b) (w : ℝ → ℝ)
    (hw : ConcaveOn ℝ univ w)
    (hdom : ∀ t : ℝ, |(1+t)/2| ^ p - b ^ p * |(1-t)/2| ^ p ≤ w t)
    (hs : ∀ t : ℝ, t ≠ 0 → w t = |t| ^ p * w t⁻¹) : p - 1 ≤ b := by sorry

/-- The radial Burkholder majorant, using the library’s scalar power function above two. -/
def burkholderU (p x y : ℝ) : ℝ :=
  if 2 ≤ p then
    -((p - 1) ^ (p - 1) / p ^ (p - 2) * TauCeti.burkholderPhi p x y)
  else
    p * (1 - 1 / pStar p) ^ (p-1) * (y - (pStar p - 1) * x) * (x+y) ^ (p-1)

/-- Osękowski’s two radial kernels with interface at x+y = 1. -/
def osekKernel (p x y : ℝ) : ℝ :=
  if p < 2 then (if x+y < 1 then y^2 - x^2 else 1 - 2*x)
  else if x+y ≤ 1 then 0 else (y-1)^2 - x^2

/-- Normalization of the radial kernel integral for p ≠ 2. -/
def osekFactor (p : ℝ) : ℝ :=
  if p < 2 then p ^ (3-p) * (2-p) / 2 else p ^ (3-p) * (p-1) ^ p * (p-2) / 2

/-- The diagonal-touch argument also applies without a second derivative. -/
theorem derivative_at_contact {w f : ℝ → ℝ} {a D : ℝ} (hw : ConcaveOn ℝ univ w)
    (h : ∀ t, f t ≤ w t) (ha : f a = w a) (hf : HasDerivAt f D a) : HasDerivAt w D a := by sorry

/-- The scaled radial kernel integrates to the Burkholder function. -/
theorem osekowski_integral {p : ℝ} (hp : 1 < p) (hne : p ≠ 2) {x y : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    burkholderU p x y = osekFactor p * ∫ t in Ioi (0 : ℝ), t^(p-1) * osekKernel p (x/t) (y/t) := by sorry

/-- Absolute convergence and a pth-power bound justify integrating the kernel against paths. -/
theorem osekowski_absolute {p : ℝ} (hp : 1 < p) (hne : p ≠ 2) :
    ∃ C : ℝ≥0, ∀ x y : ℝ, 0 ≤ x → 0 ≤ y →
      IntegrableOn (fun t : ℝ => t^(p-1) * osekKernel p (x/t) (y/t)) (Ioi 0) ∧
      (∫ t in Ioi (0 : ℝ), |t^(p-1) * osekKernel p (x/t) (y/t)|) ≤ C * (x^p+y^p) := by sorry

/-- Scalar majorization below two. -/
theorem burkholder_majorizes_lt_two {p : ℝ} (hp : 1 < p) (h₂ : p < 2) {x y : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    y^p - (pStar p - 1)^p * x^p ≤ burkholderU p x y := by sorry

/-- Scalar majorization from the library power inequality at and above two. -/
theorem burkholder_majorizes_ge_two {p : ℝ} (h₂ : 2 ≤ p) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    y^p - (pStar p - 1)^p * x^p ≤ burkholderU p x y := by
  have hc : Real.conjExponent p ≤ p := by
    rw [Real.conjExponent, div_le_iff₀ (by linarith : 0 < p - 1)]
    nlinarith [mul_nonneg (by linarith : 0 ≤ p) (by linarith : 0 ≤ p - 2)]
  rw [pStar, max_eq_left hc, burkholderU, ite_eq_left h₂]
  linarith only [TauCeti.mul_burkholderPhi_le h₂ hx hy]

/-- The radial function majorizes the difference of pth powers at every exponent. -/
theorem burkholder_majorizes {p : ℝ} (hp : 1 < p) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    y^p - (pStar p - 1)^p * x^p ≤ burkholderU p x y := by
  rcases lt_or_ge p 2 with h | h
  · exact burkholder_majorizes_lt_two hp h hx hy
  · exact burkholder_majorizes_ge_two h hx hy

section Hilbert

variable {H K : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup K] [InnerProductSpace ℝ K]

/-- A supporting slope in each Hilbert variable, with a choice at the interface. -/
def osekSlope (p : ℝ) (x : H) (y : K) : H × K :=
  if p < 2 then
    (if ‖x‖+‖y‖ < 1 then ((-2 : ℝ) • x, (2 : ℝ) • y) else ((-2 / ‖x‖ : ℝ) • x, 0))
  else if ‖x‖+‖y‖ ≤ 1 then (0,0) else
    ((-2 : ℝ) • x, (2 - 2 / ‖y‖ : ℝ) • y)

/-- The kernel admits an affine upper bound along subordinate Hilbert increments. -/
theorem osekowski_support {p : ℝ} (hp : 1 < p) (hne : p ≠ 2) (x v : H) (y w : K)
    (hw : ‖w‖ ≤ ‖v‖) :
    osekKernel p ‖x+v‖ ‖y+w‖ ≤ osekKernel p ‖x‖ ‖y‖ +
      inner ℝ (osekSlope p x y).1 v + inner ℝ (osekSlope p x y).2 w := by sorry

/-- The sharp Hilbert inequality compares terminal values when each jump, including the initial
value, is subordinate. -/
theorem differential_subordination [CompleteSpace H] [CompleteSpace K] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F] {p : ℝ} (hp : 1 < p)
    {n : ℕ} (d : Fin n → Ω → H) (e : Fin n → Ω → K)
    (hd : LpDifferences μ F p d) (he : LpDifferences μ F p e)
    (x : Ω → H) (y : Ω → K) (hx : AEStronglyMeasurable[F 0] x μ) (hxₚ : MemLp x (ENNReal.ofReal p) μ)
    (hy : AEStronglyMeasurable[F 0] y μ) (hyₚ : MemLp y (ENNReal.ofReal p) μ)
    (h₀ : ∀ᵐ w ∂μ, ‖y w‖ ≤ ‖x w‖) (hstep : ∀ i, ∀ᵐ w ∂μ, ‖e i w‖ ≤ ‖d i w‖) :
    eLpNorm (fun w => y w + ∑ i, e i w) (ENNReal.ofReal p) μ ≤
      ENNReal.ofReal (pStar p - 1) * eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ := by sorry

/-- The Hilbert square function and the terminal norm bound each other with factor p★−1. -/
theorem hilbert_square_function [CompleteSpace H] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    {p : ℝ} (hp : 1 < p) {n : ℕ} (d : Fin n → Ω → H) (hd : LpDifferences μ F p d)
    (x : Ω → H) (hx : AEStronglyMeasurable[F 0] x μ) (hxp : MemLp x (ENNReal.ofReal p) μ) :
    let b := ENNReal.ofReal (pStar p - 1)
    let terminal := eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ
    let square := eLpNorm (fun w => Real.sqrt (‖x w‖^2 + ∑ i, ‖d i w‖^2)) (ENNReal.ofReal p) μ
    square ≤ b * terminal ∧ terminal ≤ b * square := by sorry

end Hilbert

/-- A nonzero real or complex Hilbert space has UMD constant p★−1. -/
theorem beta_hilbert (𝕜 H : Type*) [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    [CompleteSpace H] [Nontrivial H] {p : ℝ} (hp : 1 < p) :
    beta 𝕜 H p = ENNReal.ofReal (pStar p - 1) := by sorry

/-- At exponent three the real scalar constant equals two. -/
theorem beta_scalar_three : beta ℝ ℝ 3 = 2 := by
  rw [beta_hilbert ℝ ℝ (by norm_num : (1 : ℝ) < 3)]
  norm_num [pStar, Real.conjExponent]

/-! ## Layer 4: Stability and reflexivity of UMD spaces -/

/-- The dual at the conjugate exponent has the same UMD constant. -/
theorem beta_dual [CompleteSpace E] {p : ℝ} (hp : 1 < p) :
    beta 𝕜 (StrongDual 𝕜 E) (Real.conjExponent p) = beta 𝕜 E p := by sorry

/-- Finite representability can only decrease the optimal constant. -/
theorem beta_finitelyRepresentable [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    (h : TauCeti.FinitelyRepresentable 𝕜 E G) {p : ℝ} (hp : 1 < p) :
    beta 𝕜 E p ≤ beta 𝕜 G p := by sorry

/-- Both one-sided estimates pass through finite representability with the same bound. -/
theorem randomBound_finitelyRepresentable [NormedSpace ℝ E] [IsScalarTower ℝ 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G] [NormedSpace ℝ G] [IsScalarTower ℝ 𝕜 G] [CompleteSpace G]
    (h : TauCeti.FinitelyRepresentable 𝕜 E G) {p : ℝ} (hp : 1 < p) {upper : Bool} {C : ℝ≥0}
    (hC : RandomBound G upper p C) : RandomBound E upper p C := by sorry

/-- A subspace inherits each upper bound of its ambient space. -/
theorem beta_subspace [CompleteSpace E] (S : Submodule 𝕜 E) {p : ℝ} (hp : 1 < p) :
    beta 𝕜 S p ≤ beta 𝕜 E p :=
  beta_finitelyRepresentable (S.subtypeₗᵢ.finitelyRepresentable) hp

/-- Passing to a quotient by a closed subspace preserves every admissible bound. -/
theorem beta_quotient [CompleteSpace E] (S : Submodule 𝕜 E) [IsClosed (S : Set E)] {p : ℝ} (hp : 1 < p) :
    beta 𝕜 (E ⧸ S) p ≤ beta 𝕜 E p := by sorry

/-- At the matching exponent the direct sum constant is the supremum of the fibre constants. -/
theorem beta_lp_sum {ι : Type*} (X : ι → Type*) [∀ i, NormedAddCommGroup (X i)]
    [∀ i, NormedSpace 𝕜 (X i)] [∀ i, CompleteSpace (X i)] {p : ℝ} (hp : 1 < p)
    [Fact (1 ≤ ENNReal.ofReal p)] :
    beta 𝕜 (lp X (ENNReal.ofReal p)) p = ⨆ i, beta 𝕜 (X i) p := by sorry

/-- A Bochner space at the matching exponent has the same constant as its fibre. -/
theorem beta_bochner [CompleteSpace E] [MeasurableSpace Ω] (μ : Measure Ω)
    (hμ : ∃ A : Set Ω, MeasurableSet A ∧ 0 < μ A ∧ μ A < ∞)
    {p : ℝ} (hp : 1 < p) [Fact (1 ≤ ENNReal.ofReal p)] :
    beta 𝕜 (Lp E (ENNReal.ofReal p) μ) p = beta 𝕜 E p := by sorry

/-- Matching-exponent Bochner spaces also preserve each one-sided randomized constant. -/
theorem betaRandom_bochner [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace Ω] (μ : Measure Ω)
    (hμ : ∃ A : Set Ω, MeasurableSet A ∧ 0 < μ A ∧ μ A < ∞)
    {p : ℝ} (hp : 1 < p) [Fact (1 ≤ ENNReal.ofReal p)] (upper : Bool) :
    betaRandom (Lp E (ENNReal.ofReal p) μ) upper p = betaRandom E upper p := by sorry

/-- Log-convexity of the UMD bound on Calderón's complex interpolation space. -/
theorem beta_complexMethodSpace_le {X₀ X₁ V : Type*}
    [NormedAddCommGroup X₀] [NormedSpace ℂ X₀] [CompleteSpace X₀]
    [NormedAddCommGroup X₁] [NormedSpace ℂ X₁] [CompleteSpace X₁]
    [AddCommGroup V] [Module ℂ V] [TopologicalSpace V] [ContinuousAdd V] [T1Space V]
    (C : TauCeti.CompatibleCouple ℂ X₀ X₁ V) {θ p₀ p₁ p : ℝ} (hθ : θ ∈ Ioo 0 1)
    (hp₀ : 1 < p₀) (hp₁ : 1 < p₁) (hp : 1 / p = (1 - θ) / p₀ + θ / p₁) :
    beta ℂ (C.ComplexMethodSpace θ) p ≤ beta ℂ X₀ p₀ ^ (1 - θ) * beta ℂ X₁ p₁ ^ θ := by sorry

/-- Every finite sign transform in the second mean norm has the geometric-mean endpoint bound. -/
theorem walshBound_secondMean {X₀ X₁ V : Type*}
    [NormedAddCommGroup X₀] [NormedSpace 𝕜 X₀] [NormedSpace ℝ X₀] [IsScalarTower ℝ 𝕜 X₀]
    [CompleteSpace X₀] [NormedAddCommGroup X₁] [NormedSpace 𝕜 X₁] [NormedSpace ℝ X₁]
    [IsScalarTower ℝ 𝕜 X₁] [CompleteSpace X₁]
    [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [ContinuousAdd V] [T1Space V]
    (C : TauCeti.CompatibleCouple 𝕜 X₀ X₁ V) {θ p₀ p₁ p : ℝ} (hθ : θ ∈ Ioo 0 1)
    (hp₀ : 1 < p₀) (hp₁ : 1 < p₁) (hp : 1 / p = (1 - θ) / p₀ + θ / p₁)
    {n : ℕ} (a : (i : Fin n) → Cube i.val → C.SumSpace)
    (ha : ∀ i w, C.secondMean θ (ENNReal.ofReal p₀) (ENNReal.ofReal p₁) (a i w) < ∞)
    (c : Fin n → 𝕜) (hc : ∀ i, ‖c i‖ = 1) :
    let M := C.secondMean θ (ENNReal.ofReal p₀) (ENNReal.ofReal p₁)
    let moment := fun (x : Cube n → C.SumSpace) => (∑ w, M (x w) ^ p) ^ (1 / p)
    moment (fun w => ∑ i, c i • walshDiff a i w) ≤
      beta 𝕜 X₀ p₀ ^ (1 - θ) * beta 𝕜 X₁ p₁ ^ θ * moment (fun w => ∑ i, walshDiff a i w) := by sorry

/-- Hilbert-valued Lᑫ has the sharp Hilbert UMD constant for q between 2 and p. -/
theorem beta_hilbertLp_between (𝕜 H : Type*) [RCLike 𝕜] [NormedAddCommGroup H]
    [InnerProductSpace 𝕜 H] [CompleteSpace H] [Nontrivial H] [MeasurableSpace Ω] (μ : Measure Ω)
    (hμ : ∃ A : Set Ω, MeasurableSet A ∧ 0 < μ A ∧ μ A < ∞)
    {p q : ℝ} (hp : 1 < p) (hq : min 2 p ≤ q ∧ q ≤ max 2 p)
    [Fact (1 ≤ ENNReal.ofReal q)] :
    beta 𝕜 (Lp H (ENNReal.ofReal q) μ) p =
      ENNReal.ofReal (pStar p - 1) := by sorry

/-- Logarithmic bounds in every positive dimension, and the direct comparison with ℓᵖ. -/
theorem linfty_growth {p : ℝ} (hp : 1 < p) {N : ℕ} (hN : 1 ≤ N) :
    let b := beta 𝕜 (Fin N → 𝕜) p
    ENNReal.ofReal (max (pStar p - 1) ((Nat.log 2 N : ℝ) / 2)) ≤ b ∧
      b ≤ ENNReal.ofReal (min ((N : ℝ) ^ (1 / p) * (pStar p - 1))
        (200 * pStar p * max 1 (Nat.clog 2 N : ℝ))) := by sorry

/-- Each one-sided randomized constant grows at least as the square root of the binary logarithm. -/
theorem linfty_random_growth (𝕜 : Type*) [RCLike 𝕜] {p : ℝ} (hp : 1 < p) :
    ∃ c : ℝ, 0 < c ∧ ∀ N : ℕ, 1 ≤ N → ∀ upper : Bool,
      ENNReal.ofReal (c * Real.sqrt (Nat.log 2 N)) ≤ betaRandom (Fin N → 𝕜) upper p := by sorry

/-- Real ℓ¹ has the lower randomized estimate at all exponents above one and fails UMD. -/
theorem lower_random_l1 {p : ℝ} (hp : 1 < p) :
    (∃ C : ℝ≥0, RandomBound (lp (fun _ : ℕ => ℝ) 1) false p C) ∧
      ¬ IsUMD ℝ (lp (fun _ : ℕ => ℝ) 1) := by sorry

/-- Finite-dimensional subspaces of real L¹ admit arbitrarily small distortion into real ℓ¹. -/
theorem L1_finitelyRepresentable_l1 [MeasurableSpace Ω] (μ : Measure Ω) :
    TauCeti.FinitelyRepresentable ℝ (Lp ℝ 1 μ) (lp (fun _ : ℕ => ℝ) 1) := by sorry

/-- Every real L¹ inherits each admissible lower randomized bound of real ℓ¹. -/
theorem lower_random_L1 [MeasurableSpace Ω] (μ : Measure Ω) {p : ℝ} (hp : 1 < p)
    {C : ℝ≥0} (hC : RandomBound (lp (fun _ : ℕ => ℝ) 1) false p C) :
    RandomBound (Lp ℝ 1 μ) false p C :=
  randomBound_finitelyRepresentable (L1_finitelyRepresentable_l1 μ) hp hC

/-- Finite closed-ball data in the dual admit simultaneous exact interpolation up to ε in norm. -/
theorem helly_finite {n : ℕ} (u : Fin n → StrongDual 𝕜 E) (v : Fin n → 𝕜) (M : ℝ≥0) :
    (∀ ε : ℝ, 0 < ε → ∃ x : E, ‖x‖ ≤ M + ε ∧ ∀ i, u i x = v i) ↔
      ∀ a : Fin n → 𝕜, ‖∑ i, a i * v i‖ ≤ M * ‖∑ i, a i • u i‖ := by sorry

/-- James’s triangular pairing criterion uses sequences in the two closed unit balls. -/
theorem james_triangular [CompleteSpace E] :
    ¬ Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 E) ↔
      ∃ (θ : ℝ) (x : ℕ → E) (u : ℕ → StrongDual 𝕜 E), 0 < θ ∧ θ < 1 / 2 ∧
        (∀ i, ‖x i‖ ≤ 1 ∧ ‖u i‖ ≤ 1) ∧
        ∀ i j, u i (x j) = if i ≤ j then (θ : 𝕜) else 0 := by sorry

/-- Nonreflexivity is equivalent to uniform separation of initial and tail convex hulls. -/
theorem james_separated_hulls [CompleteSpace E] [NormedSpace ℝ E] :
    ¬ Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 E) ↔
      ∃ (θ : ℝ) (x : ℕ → E), 0 < θ ∧ (∀ i, ‖x i‖ ≤ 1) ∧ ∀ k : ℕ,
        ∀ a ∈ convexHull ℝ (x '' Iic k), ∀ b ∈ convexHull ℝ (x '' Ioi k), θ ≤ dist a b := by sorry

/-- Nonreflexivity gives bounded binary martingales of every depth with jumps bounded below. -/
theorem nonreflexive_jumps [CompleteSpace E]
    (h : ¬ Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 E)) :
    ∃ θ : ℝ, 0 < θ ∧ ∀ n : ℕ, ∃ (x : E) (a : (i : Fin n) → Cube i.val → E),
      (∀ k ≤ n, ∀ w : Cube n, ‖x + ∑ i : Fin n, if i.val < k then walshDiff a i w else 0‖ ≤ 1) ∧
        ∀ i w, θ ≤ ‖walshDiff a i w‖ := by sorry

/-- The upper randomized estimate at one exponent rules out the nonreflexive trees. -/
theorem reflexive_of_upper_random [NormedSpace ℝ E] [IsScalarTower ℝ 𝕜 E] [CompleteSpace E]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : RandomBound E true p C) :
    Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 E) := by sorry

/-- Every Banach space finitely representable in a space with the upper estimate is reflexive. -/
theorem superreflexive_of_upper_random [NormedSpace ℝ E] [IsScalarTower ℝ 𝕜 E] [CompleteSpace E]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : RandomBound E true p C)
    [NormedAddCommGroup G] [NormedSpace 𝕜 G] [CompleteSpace G]
    (hG : TauCeti.FinitelyRepresentable 𝕜 G E) :
    Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 G) := by
  let : NormedSpace ℝ G := NormedSpace.restrictScalars ℝ 𝕜 G
  exact reflexive_of_upper_random hp (randomBound_finitelyRepresentable hG hp hC)

/-- In particular, UMD spaces are superreflexive. -/
theorem superreflexive_of_umd [CompleteSpace E] (h : IsUMD 𝕜 E)
    [NormedAddCommGroup G] [NormedSpace 𝕜 G] [CompleteSpace G] (hG : TauCeti.FinitelyRepresentable 𝕜 G E) :
    Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 G) := by
  let : NormedSpace ℝ E := NormedSpace.restrictScalars ℝ 𝕜 E
  have hp : (1 : ℝ) < 2 := by norm_num
  obtain ⟨⟨C, hC⟩, _⟩ := (randomized_iff hp).1 h
  exact superreflexive_of_upper_random hp hC hG

/-- A nontrivial martingale cotype tested on binary differences already excludes the James trees. -/
theorem reflexive_of_cube_cotype [CompleteSpace E] {q : ℝ} (hq : 2 ≤ q) {K : ℝ≥0}
    (h : ∀ (n : ℕ) (a : (i : Fin n) → Cube i.val → E),
      (∑ i, (cubeNorm q (walshDiff a i)) ^ q) ^ (1 / q) ≤
        K * cubeNorm q (fun w => ∑ i, walshDiff a i w)) :
    Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 E) := by sorry

/-! ## Layer 5: Tangency and decoupling -/

/-- Conditional equality in law on a past event. Products below carry the product σ-algebra. -/
def TangentAt [m : MeasurableSpace Ω] {V : Type*} [MeasurableSpace V]
    (μ : Measure Ω) (F : Filtration ℕ m) (k : ℕ) (d e : Ω → V) : Prop :=
  ∀ A : Set Ω, MeasurableSet[F k] A → ∀ B : Set V, MeasurableSet B →
    μ (A ∩ d ⁻¹' B) = μ (A ∩ e ⁻¹' B)

/-- Conditional equality in law is symmetric. -/
theorem TangentAt.symm [m : MeasurableSpace Ω] {V : Type*} [MeasurableSpace V]
    {μ : Measure Ω} {F : Filtration ℕ m} {k : ℕ} {d e : Ω → V} (h : TangentAt μ F k d e) :
    TangentAt μ F k e d := fun A hA B hB => (h A hA B hB).symm

/-- A measurable substitution with a past-measurable parameter preserves tangency. -/
theorem tangent_predictable_map [m : MeasurableSpace Ω] {V W Z : Type*}
    [MeasurableSpace V] [MeasurableSpace W] [MeasurableSpace Z]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F] (k : ℕ)
    (d e : Ω → V) (hd : AEMeasurable d μ) (he : AEMeasurable e μ) (ht : TangentAt μ F k d e)
    (v : Ω → W) (hv : Measurable[F k] v) (g : V × W → Z) (hg : Measurable g) :
    TangentAt μ F k (fun w => g (d w, v w)) (fun w => g (e w, v w)) := by sorry

/-- Predictable scalar contractions preserve the finite Walsh bound, including the initial term. -/
theorem predictable_scalar_transform [NormedSpace ℝ E] [CompleteSpace E]
    [m : MeasurableSpace Ω] (μ : Measure Ω) (F : Filtration ℕ m)
    [SigmaFiniteFiltration μ F] {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 E p C)
    {n : ℕ} (d : Fin n → Ω → E) (hd : LpDifferences μ F p d) (x : Ω → E)
    (hx : AEStronglyMeasurable[F 0] x μ) (hxp : MemLp x (ENNReal.ofReal p) μ)
    (c₀ : 𝕜) (h₀ : ‖c₀‖ ≤ 1) (c : Fin n → Ω → 𝕜)
    (hc : ∀ i, AEStronglyMeasurable[F i.val] (c i) μ ∧ ∀ᵐ w ∂μ, ‖c i w‖ ≤ 1) :
    eLpNorm (fun w => c₀ • x w + ∑ i, c i w • d i w) (ENNReal.ofReal p) μ ≤
      C * eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ := by sorry

/-- A conditionally exchangeable pair admits a transformed terminal comparison with one UMD factor. -/
theorem tangent_transform [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace E] [BorelSpace E]
    [m : MeasurableSpace Ω] (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 E p C) {n : ℕ}
    (d e : Fin n → Ω → E) (hd : LpDifferences μ F p d) (he : LpDifferences μ F p e)
    (hs : ∀ i, TangentAt μ F i.val (fun w => (d i w,e i w)) (fun w => (e i w,d i w)))
    (x : Ω → E) (hx : AEStronglyMeasurable[F 0] x μ) (hxp : MemLp x (ENNReal.ofReal p) μ)
    (c₀ : 𝕜) (h₀ : ‖c₀‖ ≤ 1) (c : Fin n → Ω → 𝕜)
    (hc : ∀ i, AEStronglyMeasurable[F i.val] (c i) μ ∧ ∀ᵐ w ∂μ, ‖c i w‖ ≤ 1) :
    eLpNorm (fun w => c₀ • x w + ∑ i, c i w • e i w) (ENNReal.ofReal p) μ ≤
      C * eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ := by sorry

/-- Unit coefficients and interchange of the pair give both terminal inequalities. -/
theorem tangent_terminal_comparison [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace E] [BorelSpace E]
    [m : MeasurableSpace Ω] (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 E p C) {n : ℕ}
    (d e : Fin n → Ω → E) (hd : LpDifferences μ F p d) (he : LpDifferences μ F p e)
    (hs : ∀ i, TangentAt μ F i.val (fun w => (d i w,e i w)) (fun w => (e i w,d i w)))
    (x : Ω → E) (hx : AEStronglyMeasurable[F 0] x μ) (hxp : MemLp x (ENNReal.ofReal p) μ) :
    (eLpNorm (fun w => x w + ∑ i, e i w) (ENNReal.ofReal p) μ ≤
      C * eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ) ∧
    (eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ ≤
      C * eLpNorm (fun w => x w + ∑ i, e i w) (ENNReal.ofReal p) μ) := by
  have hc : ∀ i : Fin n, AEStronglyMeasurable[F i.val] (fun _ : Ω => (1 : 𝕜)) μ ∧
      ∀ᵐ _w ∂μ, ‖(1 : 𝕜)‖ ≤ 1 := fun _ =>
    ⟨aestronglyMeasurable_const, Filter.Eventually.of_forall (fun _ => by simp)⟩
  constructor
  · simpa only [one_smul] using
      (tangent_transform μ F hp hC d e hd he hs x hx hxp 1 (by simp) (fun _ _ => 1) hc)
  · simpa only [one_smul] using
      (tangent_transform μ F hp hC e d he hd (fun i => (hs i).symm) x hx hxp
        1 (by simp) (fun _ _ => 1) hc)

/-- Equality of the conditional marginal laws suffices for comparison with two UMD factors. -/
theorem tangent_marginals [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace E] [BorelSpace E]
    [m : MeasurableSpace Ω] (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 E p C) {n : ℕ}
    (d e : Fin n → Ω → E) (hd : LpDifferences μ F p d) (he : LpDifferences μ F p e)
    (ht : ∀ i, TangentAt μ F i.val (d i) (e i)) (x : Ω → E)
    (hx : AEStronglyMeasurable[F 0] x μ) (hxp : MemLp x (ENNReal.ofReal p) μ) :
    eLpNorm (fun w => x w + ∑ i, e i w) (ENNReal.ofReal p) μ ≤ (C : ℝ≥0∞)^2 *
      eLpNorm (fun w => x w + ∑ i, d i w) (ENNReal.ofReal p) μ := by sorry

/-- At each time the cells partition the sample space and the next partition refines it. -/
structure AtomTree (ι Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω) where
  level : ι → ℤ
  cell : ι → Set Ω
  measurable : ∀ i, MeasurableSet (cell i)
  mass : ∀ i, 0 < μ (cell i) ∧ μ (cell i) < ∞
  partition : ∀ k x, ∃! i, level i = k ∧ x ∈ cell i
  parent : ∀ i, ∃ j, level j + 1 = level i ∧ cell i ⊆ cell j

/-- Independent sampling on each cell compares the two finite sums in both directions. -/
theorem atomic_decoupling [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace Ω]
    {ι T : Type*} [Countable ι] [MeasurableSpace T] (μ : Measure Ω) (ν : Measure T)
    [IsProbabilityMeasure ν] (A : AtomTree ι Ω μ) (y : ι → T → Ω)
    (hy : ∀ i, Measurable (y i)) (ind : ProbabilityTheory.iIndepFun y ν)
    (law : ∀ i, ν.map (y i) = (μ (A.cell i))⁻¹ • μ.restrict (A.cell i))
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 E p C)
    (φ : ι → Ω → E) (hφ : ∀ i, MemLp (φ i) (ENNReal.ofReal p) μ ∧ Function.support (φ i) ⊆ A.cell i ∧
      (∫ x, φ i x ∂μ) = 0 ∧ ∀ j, A.level j = A.level i + 1 → A.cell j ⊆ A.cell i →
        ∀ x ∈ A.cell j, ∀ z ∈ A.cell j, φ i x = φ i z)
    (c : ι → 𝕜) (hc : ∀ i, ‖c i‖ = 1) (s : Finset ι) :
    let a := eLpNorm (fun w => ∑ i ∈ s, φ i w) (ENNReal.ofReal p) μ
    let b := eLpNorm (fun w : Ω × T => ∑ i ∈ s, (A.cell i).indicator
      (fun _ => c i • φ i (y i w.2)) w.1) (ENNReal.ofReal p) (μ.prod ν)
    a ≤ C * b ∧ b ≤ C * a := by sorry

/-- Both coefficients may depend on the past of both copies. Only the output space has a UMD bound. -/
theorem decouple_independent [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace E] [BorelSpace E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] [NormedSpace 𝕜 G] [CompleteSpace G]
    [m : MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (F : Filtration ℕ m)
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : CubeBound 𝕜 G p C) {n : ℕ}
    (ξ : Fin n → Ω → E) (hξ : ∀ i, StronglyMeasurable[F (i.val+1)] (ξ i) ∧
      MemLp (ξ i) (ENNReal.ofReal p) μ ∧ (∫ w, ξ i w ∂μ) = 0 ∧
      ProbabilityTheory.Indep (MeasurableSpace.comap (ξ i) inferInstance) (F i.val) μ)
    (v : Fin n → Ω × Ω → E →L[𝕜] G)
    (hv : ∀ i, (∀ z, AEStronglyMeasurable[(F i.val).prod (F i.val)] (fun w => v i w z) (μ.prod μ)) ∧
      ∃ B : ℝ≥0, ∀ z, ∀ᵐ w ∂μ.prod μ, ‖v i w z‖ ≤ B * ‖z‖) :
    let a := eLpNorm (fun w : Ω × Ω => ∑ i, v i w (ξ i w.1)) (ENNReal.ofReal p) (μ.prod μ)
    let b := eLpNorm (fun w : Ω × Ω => ∑ i, v i w (ξ i w.2)) (ENNReal.ofReal p) (μ.prod μ)
    a ≤ C * b ∧ b ≤ C * a := by sorry

/-! ## Layer 6: Stein’s inequality, type and cotype, and iterated mixed norms -/

/-- Randomized conditional expectations satisfy Stein’s inequality with the upper randomized bound. -/
theorem stein [NormedSpace ℝ E] [CompleteSpace E] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F]
    {p : ℝ} (hp : 1 < p) {C : ℝ≥0} (hC : RandomBound E true p C)
    {n : ℕ} (f g : Fin n → Ω → E) (hf : ∀ i, MemLp (f i) (ENNReal.ofReal p) μ)
    (hg : ∀ i, TauCeti.IsRelativeCondExp (F.le i.val) μ (f i) (g i)) :
    randomNorm μ p g ≤ C * randomNorm μ p f := by sorry

/-- The signed sum of a deterministic family on the finite cube. -/
def radSum {n : ℕ} (x : Fin n → E) (w : Cube n) : E := ∑ i, if w i then x i else -x i

/-- The projection onto first-order Walsh characters. -/
def rademacherProj [NormedSpace ℝ E] {n : ℕ} (f : Cube n → E) : Cube n → E :=
  radSum (fun i => cubeMean (fun r : Cube n => if r i then f r else -f r))

/-- The upper randomized martingale bound controls the first-order projection at every depth. -/
theorem rademacher_projection_le [NormedSpace ℝ E] [CompleteSpace E] {p : ℝ} (hp : 1 < p)
    {C : ℝ≥0} (hC : RandomBound E true p C) {n : ℕ} (f : Cube n → E) :
    cubeNorm p (rademacherProj f) ≤ C * cubeNorm p f := by sorry

/-- Rademacher type measured with the sth moment of the signed sum. -/
def RadType (E : Type*) [NormedAddCommGroup E] (s : ℝ) (T : ℝ≥0) : Prop :=
  ∀ n (x : Fin n → E), cubeNorm s (radSum x) ≤ T * (∑ i, ‖x i‖ ^ s) ^ (1 / s)

/-- Rademacher cotype measured with the sth moment of the signed sum. -/
def RadCotype (E : Type*) [NormedAddCommGroup E] (s : ℝ) (K : ℝ≥0) : Prop :=
  ∀ n (x : Fin n → E), (∑ i, ‖x i‖ ^ s) ^ (1 / s) ≤ K * cubeNorm s (radSum x)

/-- Missing one finite real ℓ¹ block at distortion arbitrarily close to one forces type above one. -/
theorem type_of_missing_l1_block [NormedSpace ℝ E] {m : ℕ} (hm : 2 ≤ m)
    (h : ¬ TauCeti.FinitelyRepresentable ℝ (PiLp 1 (fun _ : Fin m => ℝ)) E) :
    ∃ (s : ℝ) (T : ℝ≥0), 1 < s ∧ s ≤ 2 ∧ RadType E s T := by sorry

/-- Dual type gives the conjugate cotype with the same constant in the matching moments. -/
theorem cotype_of_dual_type {s : ℝ} (hs : 1 < s) (hs₂ : s ≤ 2) {T : ℝ≥0}
    (h : RadType (StrongDual 𝕜 E) s T) : RadCotype E (Real.conjExponent s) T := by sorry

/-- UMD gives Rademacher type above one and finite Rademacher cotype. -/
theorem umd_type_cotype_exponents [CompleteSpace E] (h : IsUMD 𝕜 E) :
    (∃ (s : ℝ) (T : ℝ≥0), 1 < s ∧ s ≤ 2 ∧ RadType E s T) ∧
    (∃ (q : ℝ) (K : ℝ≥0), 2 ≤ q ∧ RadCotype E q K) := by sorry

/-- The lower randomized estimate transfers type to martingale differences with the product constant. -/
theorem type_to_martingale [NormedSpace ℝ E] [CompleteSpace E] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F] {s : ℝ} (hs : 1 < s)
    (hs' : s ≤ 2) {B T : ℝ≥0} (hB : RandomBound E false s B) (hT : RadType E s T)
    {n : ℕ} (d : Fin n → Ω → E) (hd : LpDifferences μ F s d) :
    eLpNorm (fun w => ∑ i, d i w) (ENNReal.ofReal s) μ ≤ (B * T : ℝ≥0) *
      eLpNorm (fun w => (∑ i, ‖d i w‖ ^ s) ^ (1 / s)) (ENNReal.ofReal s) μ := by sorry

/-- The upper randomized estimate transfers cotype to martingale differences with the product constant. -/
theorem cotype_to_martingale [NormedSpace ℝ E] [CompleteSpace E] [m : MeasurableSpace Ω]
    (μ : Measure Ω) (F : Filtration ℕ m) [SigmaFiniteFiltration μ F] {s : ℝ} (hs : 2 ≤ s)
    {A K : ℝ≥0} (hA : RandomBound E true s A) (hK : RadCotype E s K)
    {n : ℕ} (d : Fin n → Ω → E) (hd : LpDifferences μ F s d) :
    eLpNorm (fun w => (∑ i, ‖d i w‖ ^ s) ^ (1 / s)) (ENNReal.ofReal s) μ ≤
      (A * K : ℝ≥0) * eLpNorm (fun w => ∑ i, d i w) (ENNReal.ofReal s) μ := by sorry

/-- Coordinatewise domination of scalar coefficients implies domination of norms. -/
def OneUnconditional {ι : Type*} (𝕜 : Type*) [RCLike 𝕜] [NormedSpace 𝕜 E] (x : ι → E) : Prop :=
  ∀ (s : Finset ι) (a b : ι → 𝕜), (∀ i ∈ s, ‖a i‖ ≤ ‖b i‖) →
    ‖∑ i ∈ s, a i • x i‖ ≤ ‖∑ i ∈ s, b i • x i‖

/-- Distinct vectors of the specified coordinate family may be tested in any order. -/
def steinFamilyConstant {ι : Type*} (𝕜 : Type*) [RCLike 𝕜] [NormedSpace 𝕜 E]
    (x : ι → E) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : ∀ (M : ℕ) (μ : Measure (Fin M)) [IsProbabilityMeasure μ]
    (F : Filtration ℕ (⊤ : MeasurableSpace (Fin M))) (n : ℕ) (j : Fin n ↪ ι) (a : Fin n → Fin M → 𝕜),
    eLpNorm (fun w => ∑ i, (μ[a i | F i.val]) w • x (j i)) 1 μ ≤
      C * eLpNorm (fun w => ∑ i, a i w • x (j i)) ∞ μ), (C : ℝ≥0∞)

/-- The upper randomized UMD bound controls the Stein constant of a 1-unconditional family. -/
theorem steinFamily_le {ι : Type*} [NormedSpace ℝ E] [CompleteSpace E] (x : ι → E)
    (hx : OneUnconditional 𝕜 x) {p : ℝ} (hp : 1 < p) :
    steinFamilyConstant 𝕜 x ≤ betaRandom E true p := by sorry

/-- The Stein constant of a tensor coordinate family dominates the product of the two constants. -/
theorem steinFamily_tensor [NormedSpace ℝ E] [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {Z : Type*} [NormedAddCommGroup Z] [NormedSpace 𝕜 Z] {m n : ℕ}
    (x : Fin m → E) (hx : OneUnconditional 𝕜 x) (y : Fin n → G) (z : Fin m × Fin n → Z)
    (hz : ∀ a : Fin m × Fin n → 𝕜, ‖∑ ij, a ij • z ij‖ =
      ‖∑ i, ‖∑ j, a (i,j) • y j‖ • x i‖) :
    steinFamilyConstant 𝕜 x * steinFamilyConstant 𝕜 y ≤ steinFamilyConstant 𝕜 z := by sorry

/-- The unnormalized two-coordinate ℓˢ norm for 1 ≤ s ≤ ∞. -/
def pairGauge (s : ℝ≥0∞) (x y : ℝ) : ℝ :=
  if s = ∞ then max |x| |y| else (|x| ^ s.toReal + |y| ^ s.toReal) ^ (1 / s.toReal)

/-- Norm of the projection which averages the first coordinate on a two-point probability space. -/
def qiuConstant (p q : ℝ≥0∞) : ℝ≥0∞ :=
  ⨅ (C : ℝ≥0) (_ : ∀ a b c d : ℝ,
    pairGauge p (pairGauge q ((a+c)/2) b) (pairGauge q ((a+c)/2) d) ≤
      C * pairGauge p (pairGauge q a b) (pairGauge q c d)), (C : ℝ≥0∞)

/-- The two-coordinate projection has norm one exactly on the diagonal of exponents. -/
theorem qiu_projection (p q : ℝ≥0∞) (hp : 1 ≤ p) (hq : 1 ≤ q) :
    (1 < qiuConstant p q ↔ p ≠ q) ∧ (p = q → qiuConstant p q = 1) := by sorry

/-- Exact projection norms at the outer endpoint ∞. -/
theorem qiu_endpoint {q : ℝ} (hq : 1 < q) :
    qiuConstant ∞ (ENNReal.ofReal q) = ENNReal.ofReal
      ((1 + ((2 : ℝ) ^ Real.conjExponent q - 1) ^ (1-q)) ^ (1/q)) ∧
    qiuConstant ∞ 1 = 3/2 := by sorry

/-- The first mixed block has Stein constant at least the two-point projection norm. -/
theorem qiu_first_block (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)] :
    let coord (ij : Fin 2 × Fin 2) : PiLp p (fun _ : Fin 2 => PiLp q (fun _ : Fin 2 => 𝕜)) :=
      WithLp.toLp p (fun i => WithLp.toLp q (fun j => if (i,j) = ij then 1 else 0))
    qiuConstant p q ≤ steinFamilyConstant 𝕜 coord := by sorry

/-- The two-point iterates satisfy lower and upper exponential bounds. Their reflexive sum
has endpoint type and cotype, and fails UMD for distinct inner exponents. -/
theorem qiu_growth (X : ℕ → Type*) [∀ k, NormedAddCommGroup (X k)]
    [∀ k, NormedSpace 𝕜 (X k)] [∀ k, NormedSpace ℝ (X k)] [∀ k, CompleteSpace (X k)] {p q r : ℝ}
    (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    [Fact (1 ≤ ENNReal.ofReal p)] [Fact (1 ≤ ENNReal.ofReal q)]
    (h₀ : Nonempty (X 0 ≃ₗᵢ[𝕜] 𝕜))
    (hstep : ∀ k, Nonempty (X (k+1) ≃ₗᵢ[𝕜]
      PiLp (ENNReal.ofReal p) (fun _ : Fin 2 => PiLp (ENNReal.ofReal q) (fun _ : Fin 2 => X k)))) :
    (∀ k, qiuConstant (ENNReal.ofReal p) (ENNReal.ofReal q) ^ k ≤ betaRandom (X k) true r ∧
      betaRandom (X k) true r ≤ beta 𝕜 (X k) r ∧
      beta 𝕜 (X k) r ≤ ENNReal.ofReal ((2 : ℝ) ^ ((k : ℝ) * |1 / p - 1 / q|)) *
        beta 𝕜 (lp (fun _ : ℕ => 𝕜) (ENNReal.ofReal p)) r) ∧
      (p ≠ q → ¬ IsUMD 𝕜 (lp X (ENNReal.ofReal p))) ∧
      Function.Surjective (NormedSpace.inclusionInDoubleDual 𝕜 (lp X (ENNReal.ofReal p))) ∧
      (∃ T, RadType (lp X (ENNReal.ofReal p)) (min 2 (min p q)) T) ∧
      (∃ K, RadCotype (lp X (ENNReal.ofReal p)) (max 2 (max p q)) K) := by sorry

end TauCetiRoadmap.UMDSpaces
