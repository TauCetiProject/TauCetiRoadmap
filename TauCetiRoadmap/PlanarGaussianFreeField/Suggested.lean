module

public import Mathlib
public import TauCeti.Analysis.Complex.Conformal.RiemannMapping.Normalization
public import TauCeti.Analysis.PDE.GreenFunction.Planar
public import TauCeti.Analysis.Sobolev.D1p0.Basic

/-!
# The planar Dirichlet Gaussian free field

**This file is not the roadmap.** The README is the definitive specification.
These suggested interfaces illustrate the targets. Theorems with `sorry` are targets.
The Green kernel
specializes CapacityAndFinePotentialTheory §2.1 to complex coordinates and
multiplies by 2π. The radius uses ClassicalArithmeticCompletion §6.20.
The implementation should reuse the supplier constructions via these adapters.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Metric Filter Topology
open scoped Distributions ENNReal NNReal RealInnerProductSpace Classical

namespace TauCetiRoadmap.PlanarGaussianFreeField

/-- §1.1. Open carrier, agreeing with D under the standing openness assumption. -/
def domain (D : Set ℂ) : Opens ℂ := ⟨interior D, isOpen_interior⟩

/-- §1.1. Real smooth tests. -/
abbrev Test (D : Set ℂ) := 𝓓(domain D, ℝ)

/-- §2.1. Real distributions. -/
abbrev Dist (D : Set ℂ) := 𝓓'(domain D, ℝ)

/-- §2.1. Cylinder σ-algebra. -/
instance distMeasurableSpace (D : Set ℂ) : MeasurableSpace (Dist D) :=
  MeasurableSpace.comap (fun T : Dist D => fun f : Test D => T f) MeasurableSpace.pi

/-- §1.1. Normalized Dirichlet product. -/
def energy (D : Set ℂ) (f g : Test D) : ℝ :=
  (2 * Real.pi)⁻¹ * ∫ z : ℂ, ⟪gradient (⇑f) z, gradient (⇑g) z⟫

/-- §1.1. Squared dual norm with infinite values retained. -/
def dualSq (D : Set ℂ) (L : Test D → ℝ) : ℝ≥0∞ :=
  ⨆ (f : Test D) (_ : energy D f f ≤ 1), ENNReal.ofReal ((L f) ^ 2)

/-- §1.1. Finite-energy linear charges, including test densities and circle probabilities. -/
abbrev Charge (D : Set ℂ) := {L : Test D →ₗ[ℝ] ℝ // dualSq D L < ⊤}

/-- §1.1. Polarization on the finite part. -/
def dualCov (D : Set ℂ) (L M : Test D → ℝ) : ℝ :=
  ((dualSq D (L + M)).toReal - (dualSq D (L - M)).toReal) / 4

/-- §1.1. Integration against a test density. -/
def density (D : Set ℂ) (φ : Test D) (f : Test D) : ℝ := ∫ z : ℂ, φ z * f z

/-- §1.2. The planar fundamental solution at unit logarithmic strength. -/
def pole (z : ℂ) : EReal := if z = 0 then ⊤ else ((-Real.log ‖z‖ : ℝ) : EReal)

/-- §1.2. The greatest harmonic minorant of the pole, in complex coordinates. -/
def minorant (D : Set ℂ) (z w : ℂ) : EReal :=
  ⨆ (u : ℂ → ℝ) (_ : InnerProductSpace.HarmonicOnNhd u D ∧
    ∀ y ∈ D, (u y : EReal) ≤ pole (y - z)), (u w : EReal)

/-- §1.2. CapacityAndFinePotentialTheory §2.1 in the unit-log convention. -/
def kernel (D : Set ℂ) (z w : ℂ) : ℝ≥0∞ :=
  (pole (z - w) - minorant D z w).toENNReal

/-- §1.2. Real representative, used off the diagonal or under diffuse products. -/
def green (D : Set ℂ) (z w : ℂ) : ℝ := (kernel D z w).toReal

/-- §1.3. Radius of ClassicalArithmeticCompletion §6.20, extracted from the normalized map. -/
def crad (D : Set ℂ) (z : ℂ) : ℝ :=
  if h : IsOpen D ∧ IsSimplyConnected D ∧ D ≠ univ ∧ z ∈ D then
    ‖deriv (TauCeti.exists_isNormalizedRiemannMapOn h.1 h.2.1 h.2.2.1 h.2.2.2).choose z‖⁻¹
  else 0

/-- §2.1. Measurable random distribution with the specified joint test laws. -/
structure IsGFF {Ω : Type*} [MeasurableSpace Ω] (D : Set ℂ) (P : Measure Ω)
    (h : Ω → Dist D) : Prop where
  measurable : Measurable h
  gaussian : IsGaussianProcess (fun f : Test D => fun ω => h ω f) P
  centered : ∀ f : Test D, ∫ ω, h ω f ∂P = 0
  covariance : ∀ f g : Test D, ProbabilityTheory.covariance (fun ω => h ω f)
    (fun ω => h ω g) P = dualCov D (density D f) (density D g)

/-- §2.2. Evaluation of the isonormal process on a smooth Dirichlet vector. -/
def coeff (D : Set ℂ) (T : Dist D) (f : Test D) : ℝ :=
  -(2 * Real.pi)⁻¹ * T (LineDeriv.laplacianCLM ℝ ℂ (Test D) f)

/-- §2.2. The mean-square extension on the *given* field, by its distances to all tests. -/
def IsPairing {Ω : Type*} [MeasurableSpace Ω] (D : Set ℂ) (P : Measure Ω)
    (h : Ω → Dist D) (L : Test D → ℝ) (X : Ω → ℝ) : Prop :=
  IsLinearMap ℝ L ∧ Measurable X ∧ MemLp X 2 P ∧ dualSq D L < ⊤ ∧
    ∀ f : Test D, ∫ ω, (X ω - coeff D (h ω) f) ^ 2 ∂P =
      (dualSq D (L - energy D f)).toReal

/-- §2.3. Orthonormality and Parseval on the dense test space. -/
def IsDirichletBasis (D : Set ℂ) (e : ℕ → Test D) : Prop :=
  (∀ i j, energy D (e i) (e j) = if i = j then 1 else 0) ∧
  ∀ f : Test D, HasSum (fun j => (energy D f (e j)) ^ 2) (energy D f f)

/-- §3.2. Pullback along ψ from U onto D, specified using pushforward of test densities. -/
def IsPullback (U D : Set ℂ) (ψ : ℂ → ℂ) (T : Dist D) (S : Dist U) : Prop :=
  ∀ f : Test U, ∃ g : Test D, (∀ z ∈ U, g (ψ z) * ‖deriv ψ z‖ ^ 2 = f z) ∧ S f = T g

/-- §4.1. Admissible interior circles. -/
def valid (D : Set ℂ) (z : ℂ) (r : ℝ) : Prop := 0 < r ∧ closedBall z r ⊆ D

/-- §4.1. Uniform average of a test. -/
def circle (D : Set ℂ) (z : ℂ) (r : ℝ) (f : Test D) : ℝ := Real.circleAverage f z r

/-- §4.2. One regular version, set to zero outside the admissible parameter set. -/
structure IsCircleAverage {Ω : Type*} [MeasurableSpace Ω] (D : Set ℂ) (P : Measure Ω)
    (h : Ω → Dist D) (H : Ω → ℂ → ℝ → ℝ) : Prop where
  measurable : Measurable (fun p : Ω × ℂ × ℝ => H p.1 p.2.1 p.2.2)
  outside : ∀ ω z r, ¬valid D z r → H ω z r = 0
  pairing : ∀ z r, valid D z r → IsPairing D P h (circle D z r) (fun ω => H ω z r)
  regular : ∀ᵐ ω ∂P, ∀ K : Set (ℂ × ℝ), IsCompact K → (∀ p ∈ K, valid D p.1 p.2) →
    ∀ a : ℝ≥0, 0 < a → a < 1 / 2 → ∃ C : ℝ≥0, HolderOnWith C a
      (fun p : ℂ × ℝ => H ω p.1 p.2) K

variable {D U : Set ℂ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {h : Ω → Dist D} {H : Ω → ℂ → ℝ → ℝ} {e : ℕ → Test D}

/-- §1.1. Smooth tests embed isometrically via the rescaled gradient. -/
def embed (D : Set ℂ) (f : Test D) : TauCeti.D1p0 volume (domain D) 2 :=
  (Real.sqrt (2 * Real.pi))⁻¹ • TauCeti.D1p0.ofTestFunctionₗ volume (domain D) 2 f

/-- §1.1. Dual representation and norm. -/
theorem exists_representative (L : Charge D) :
    ∃! v : TauCeti.D1p0 volume (domain D) 2,
      (∀ f, L.val f = ⟪v, embed D f⟫) ∧ ‖v‖ ^ 2 = (dualSq D L.val).toReal := by sorry

/-- §1.1. L² data restrict to finite-energy charges. -/
theorem finite_density (ho : IsOpen D) (hb : Bornology.IsBounded D)
    {g : ℂ → ℝ} (hg : MemLp g 2 (volume.restrict D)) :
    dualSq D (fun f => ∫ z in D, g z * f z) < ⊤ := by sorry

/-- §1.2. Positive measure acting by integration. -/
def against (D : Set ℂ) (μ : Measure ℂ) (f : Test D) : ℝ := ∫ z, f z ∂μ

/-- §1.2. Identification of Green energy including infinite values. -/
theorem measure_energy (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (μ : Measure ℂ) [IsFiniteMeasure μ] (hs : μ Dᶜ = 0) :
    dualSq D (against D μ) = ∫⁻ z, ∫⁻ w, kernel D z w ∂μ ∂μ := by sorry

/-- §1.2. Normalization on the unit disk. -/
theorem green_disk {z w : ℂ} (hz : ‖z‖ < 1) (hw : ‖w‖ < 1) (hne : z ≠ w) :
    green (ball 0 1) z w = 2 * Real.pi * TauCeti.planarGreenKernel z w := by sorry

/-- §1.3. The harmonic correction is finite on D × D, including the diagonal. -/
def regularPart (D : Set ℂ) (z w : ℂ) : ℝ :=
  -(minorant D z w).toReal

/-- §1.3. Regularity and harmonicity of the correction. -/
theorem regularPart_smooth (ho : IsOpen D) (hb : Bornology.IsBounded D) :
    ContDiffOn ℝ ⊤ (Function.uncurry (regularPart D)) (D ×ˢ D) ∧
    ∀ z ∈ D, InnerProductSpace.HarmonicOnNhd (regularPart D z) D := by sorry

/-- §1.3. The diagonal regular part is the log conformal radius in a simply connected domain. -/
theorem regularPart_diag (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hc : IsSimplyConnected D) {z : ℂ} (hz : z ∈ D) :
    regularPart D z z = Real.log (crad D z) := by sorry

/-- §1.3. Bounds at interior points. -/
theorem crad_bounds (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hc : IsSimplyConnected D) {z : ℂ} (hz : z ∈ D) :
    0 < crad D z ∧ crad D z ≤ Metric.diam D := by sorry

/-- §1.3. The zero extension can be used in a density on the ambient plane. -/
theorem crad_measurable (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hc : IsSimplyConnected D) : Measurable (crad D) := by sorry

/-- §1.3. Radius change between charts. -/
theorem crad_map (ho : IsOpen D) (hb : Bornology.IsBounded D) (hc : IsSimplyConnected D)
    (hu : IsOpen U) (hu' : Bornology.IsBounded U) (hu'' : IsSimplyConnected U)
    {ψ : ℂ → ℂ} (hd : DifferentiableOn ℂ ψ U) (hj : BijOn ψ U D) {z : ℂ} (hz : z ∈ U) :
    crad D (ψ z) = ‖deriv ψ z‖ * crad U z := by sorry

/-- §2.1. A continuous linear map on L² densities has a random distribution version. -/
theorem realize_distribution (ho : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P] (A : Lp ℝ 2 (volume.restrict D) →L[ℝ] Lp ℝ 2 P) :
    ∃ T : Ω → Dist D, Measurable T ∧ ∀ f : Test D,
      ∃ hf : MemLp (⇑f) 2 (volume.restrict D), (fun ω => T ω f) =ᵐ[P] A (hf.toLp f) := by sorry

/-- §2.1. Existence and uniqueness of the distribution-valued law. -/
theorem existsUnique_law (ho : IsOpen D) (hb : Bornology.IsBounded D) :
    ∃! μ : Measure (Dist D), IsProbabilityMeasure μ ∧ IsGFF D μ id := by sorry

/-- §2.1. Covariance on signed tests. -/
theorem test_cov (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (f g : Test D) :
    covariance (fun ω => h ω f) (fun ω => h ω g) P =
      ∫ z in D, ∫ w in D, f z * g w * green D z w := by sorry

/-- §2.2. Simultaneous construction of all coordinates as functions of the field. -/
theorem exists_pairings (ho : IsOpen D) (hb : Bornology.IsBounded D) :
    ∃ F : Charge D → Dist D → ℝ, (∀ L, Measurable (F L)) ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {h : Ω → Dist D},
      IsGFF D P h → IsGaussianProcess (fun L => F L ∘ h) P ∧
      (∀ L, IsPairing D P h L.val (F L ∘ h)) ∧ (∀ L, ∫ ω, F L (h ω) ∂P = 0) ∧
      ∀ L M, covariance (F L ∘ h) (F M ∘ h) P = dualCov D L.val M.val := by sorry

/-- §2.2. Uniqueness at any fixed charge. -/
theorem pairing_unique (ho : IsOpen D) (hb : Bornology.IsBounded D) (hh : IsGFF D P h)
    {L : Test D → ℝ} {X Y : Ω → ℝ} (hX : IsPairing D P h L X) (hY : IsPairing D P h L Y) :
    X =ᵐ[P] Y := by sorry

/-- §2.3. A smooth basis when the space is infinite dimensional. -/
theorem exists_basis (ho : IsOpen D) (hne : D.Nonempty) :
    ∃ e : ℕ → Test D, IsDirichletBasis D e := by sorry

/-- §2.3. The Gaussian coordinates reconstruct the random distribution. -/
theorem basis_expansion (ho : IsOpen D) (hb : Bornology.IsBounded D) (hh : IsGFF D P h)
    (he : IsDirichletBasis D e) :
    iIndepFun (fun j ω => coeff D (h ω) (e j)) P ∧
    (∀ j, HasLaw (fun ω => coeff D (h ω) (e j)) (gaussianReal 0 1) P) ∧
    (∀ L : Charge D, HasSum (fun j => (L.val (e j)) ^ 2) (dualSq D L.val).toReal) ∧
    (∀ (L : Test D → ℝ) (X : Ω → ℝ), IsPairing D P h L X →
      let S := fun (n : ℕ) ω => ∑ j ∈ Finset.range n, coeff D (h ω) (e j) * L (e j)
      Tendsto (fun n => eLpNorm (S n - X) 2 P) atTop (𝓝 0) ∧
        ∀ᵐ ω ∂P, Tendsto (fun n => S n ω) atTop (𝓝 (X ω))) ∧
    ∃ R : (ℕ → ℝ) → Dist D, Measurable R ∧
      ∀ᵐ ω ∂P, R (fun j => coeff D (h ω) (e j)) = h ω := by sorry

/-- §3.1. Inclusion of tests from U into D for U ⊆ D. -/
def incl (_hs : U ⊆ D) : Test U →L[ℝ] Test D := TestFunction.monoCLM ℝ

/-- Check that the Mathlib map is on its inclusion branch. -/
theorem incl_apply (hs : U ⊆ D) (f : Test U) : (⇑(incl hs f) : ℂ → ℝ) = ⇑f := by
  have hle : domain U ≤ domain D := interior_mono hs
  rw [incl, TestFunction.monoCLM_apply, ite_eq_left ⟨le_rfl, hle⟩]

/-- §3.1. One extractor for every realization. The pairing controls tests crossing ∂U. -/
theorem markov (ho : IsOpen D) (hb : Bornology.IsBounded D) (hu : IsOpen U) (hs : U ⊆ D) :
    ∃ F : Dist D → Dist D, Measurable F ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {h : Ω → Dist D}, IsGFF D P h →
      let X := fun ω => (F (h ω)).comp (incl hs)
      IsGFF U P X ∧
      (∀ f : Test D, IsPairing U P X (fun g => ∫ z in U, f z * g z)
        (fun ω => F (h ω) f)) ∧
      IndepFun (F ∘ h) (fun ω => h ω - F (h ω)) P ∧
      (∀ᵐ ω ∂P, ∀ f : Test D, tsupport (⇑f) ⊆ D \ closure U → F (h ω) f = 0) ∧
      ∀ᵐ ω ∂P, ∃ u : ℂ → ℝ, InnerProductSpace.HarmonicOnNhd u U ∧
        ∀ f : Test U, (h ω - F (h ω)) (incl hs f) = ∫ z in U, u z * f z := by sorry

/-- §3.2. Measurable pullback and basis transport on the same field. -/
theorem pullback (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hu : IsOpen U) (hu' : Bornology.IsBounded U)
    {ψ : ℂ → ℂ} (hd : DifferentiableOn ℂ ψ U) (hj : BijOn ψ U D) :
    ∃ F : Dist D → Dist U, Measurable F ∧ (∀ T, IsPullback U D ψ T (F T)) ∧
      (∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {h : Ω → Dist D},
        IsGFF D P h → IsGFF U P (F ∘ h)) ∧
      ∀ e : ℕ → Test D, IsDirichletBasis D e →
        ∃ b : ℕ → Test U, IsDirichletBasis U b ∧
          (∀ j z, z ∈ U → b j z = e j (ψ z)) ∧
          ∀ j T, coeff U (F T) (b j) = coeff D T (e j) := by sorry

/-- §3.2. The defining relation determines the pullback. -/
theorem pullback_unique (ho : IsOpen D) (hu : IsOpen U)
    {ψ : ℂ → ℂ} (hd : DifferentiableOn ℂ ψ U) (hj : BijOn ψ U D)
    {T : Dist D} {S S' : Dist U} (hS : IsPullback U D ψ T S) (hS' : IsPullback U D ψ T S') :
    S = S' := by sorry

/-- §3.2. The identity chart preserves the distribution. -/
theorem pullback_id (T : Dist D) : IsPullback D D id T T := by
  intro f
  refine ⟨f, ?_, rfl⟩
  intro z _
  simp

/-- §3.2. Test-density Jacobians compose in the reverse direction to pullback. -/
theorem pullback_comp {V : Set ℂ} (ho : IsOpen D) (hu : IsOpen U) (hv : IsOpen V)
    {ψ φ : ℂ → ℂ} (hd : DifferentiableOn ℂ ψ U) (hj : BijOn ψ U D)
    (hd' : DifferentiableOn ℂ φ V) (hj' : BijOn φ V U)
    {T : Dist D} {S : Dist U} {R : Dist V} (hS : IsPullback U D ψ T S)
    (hR : IsPullback V U φ S R) : IsPullback V D (ψ ∘ φ) T R := by sorry

/-- §4.1. Circle probabilities have finite energy. -/
theorem finite_circle (ho : IsOpen D) (hb : Bornology.IsBounded D) {z : ℂ} {r : ℝ}
    (hr : valid D z r) : dualSq D (circle D z r) < ⊤ := by sorry

/-- §4.1. Before selecting a continuous version, the two charges determine this covariance. -/
theorem pairing_circle_cov (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) {z w : ℂ} {r s : ℝ} (hr : valid D z r) (hs : valid D w s)
    {X Y : Ω → ℝ} (hX : IsPairing D P h (circle D z r) X)
    (hY : IsPairing D P h (circle D w s) Y) :
    covariance X Y P = regularPart D z w -
      Real.circleAverage (fun a => Real.log (max s ‖a - w‖)) z r := by sorry

/-- §4.1. Mixed covariance including coincident and intersecting circles. -/
theorem circle_cov (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H)
    {z w : ℂ} {r s : ℝ} (hr : valid D z r) (hs : valid D w s) :
    covariance (fun ω => H ω z r) (fun ω => H ω w s) P =
      Real.circleAverage (fun a => Real.circleAverage (green D a) w s) z r := by sorry

/-- §4.1. Disjoint interiors, allowing external tangency. -/
theorem circle_cov_disjoint (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H)
    {z w : ℂ} {r s : ℝ} (hr : valid D z r) (hs : valid D w s) (hsep : r + s ≤ dist z w) :
    covariance (fun ω => H ω z r) (fun ω => H ω w s) P = green D z w := by sorry

/-- §4.1. Covariance around a common center. -/
theorem circle_cov_center (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hd : IsSimplyConnected D) (hh : IsGFF D P h) (hc : IsCircleAverage D P h H)
    {z : ℂ} {r s : ℝ} (hr : valid D z r) (hs : valid D z s) :
    covariance (fun ω => H ω z r) (fun ω => H ω z s) P =
      Real.log (crad D z / max r s) := by sorry

/-- §4.1. Bounds also valid for circles that intersect. -/
theorem circle_bounds (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H)
    {z w : ℂ} {r s : ℝ} (hr : valid D z r) (hs : valid D w s) :
    let m := max (max r s) (dist z w)
    covariance (fun ω => H ω z r) (fun ω => H ω w s) P ∈
      Icc (regularPart D z w - Real.log (3 * m)) (regularPart D z w - Real.log m) := by sorry

/-- §4.2. One jointly measurable choice on the canonical sample space. -/
theorem exists_circleAverage (ho : IsOpen D) (hb : Bornology.IsBounded D) :
    ∃ A : Dist D → ℂ → ℝ → ℝ, Measurable (fun p : Dist D × ℂ × ℝ => A p.1 p.2.1 p.2.2) ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {h : Ω → Dist D},
        IsGFF D P h → IsCircleAverage D P h (A ∘ h) := by sorry

/-- §4.2. Simultaneous equality of the regular versions, including the zero convention. -/
theorem circle_indistinguishable (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H) {K : Ω → ℂ → ℝ → ℝ}
    (hk : IsCircleAverage D P h K) : H =ᵐ[P] K := by sorry

/-- §4.2. One Gaussian family for circles and distribution evaluations. -/
theorem circle_gaussian (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H) :
    IsGaussianProcess (Sum.elim (fun f : Test D => fun ω => h ω f)
      (fun p : ℂ × ℝ => fun ω => H ω p.1 p.2)) P := by sorry

/-- §4.3. Brownian motion in log scale. -/
theorem circle_brownian (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H) {z : ℂ} {r : ℝ} (hr : valid D z r) :
    let B := fun (t : ℝ≥0) ω => H ω z (r * Real.exp (-(t : ℝ))) - H ω z r
    IsBrownianReal B P ∧
      IndepFun (fun ω t => B t ω)
        (fun ω (s : {s : ℝ // valid D z s ∧ r ≤ s}) => H ω z s.val) P := by sorry

/-- §4.4. Finite projection and independent residual. -/
theorem circle_projection (ho : IsOpen D) (hb : Bornology.IsBounded D)
    (hh : IsGFF D P h) (hc : IsCircleAverage D P h H) (he : IsDirichletBasis D e)
    {z : ℂ} {r : ℝ} (hr : valid D z r) (n : ℕ) :
    (∀ j, covariance (fun ω => H ω z r) (fun ω => coeff D (h ω) (e j)) P =
      circle D z r (e j)) ∧
    let Y := fun ω => H ω z r - ∑ j ∈ Finset.range n, coeff D (h ω) (e j) * circle D z r (e j)
    (∑ j ∈ Finset.range n, (circle D z r (e j)) ^ 2) ≤ variance (fun ω => H ω z r) P ∧
    IndepFun Y (fun ω (i : Fin n) => coeff D (h ω) (e i.val)) P ∧
      HasLaw Y (gaussianReal 0 (variance (fun ω => H ω z r) P -
        ∑ j ∈ Finset.range n, (circle D z r (e j)) ^ 2).toNNReal) P := by sorry

/-- §4.4. Projection coefficients converge locally uniformly as the circle shrinks. -/
theorem circle_uniform (f : Test D) {K : Set ℂ} (hk : IsCompact K) (hs : K ⊆ D) :
    TendstoUniformlyOn (fun (r : ℝ) z => circle D z r f) (⇑f) (𝓝[>] 0) K := by sorry

end TauCetiRoadmap.PlanarGaussianFreeField
