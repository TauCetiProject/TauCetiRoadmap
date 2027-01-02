module

public import Mathlib
public import TauCeti.MeasureTheory.MeasurableSpace.List
public import TauCeti.MeasureTheory.Constructions.RayMeasure
public import TauCeti.Combinatorics.Tree.Growth
public import TauCeti.Probability.GaltonWatson.Tree
public import TauCeti.Probability.GaltonWatson.Kernel

/-!
# Boundaries of locally finite trees

**This file is not the roadmap.** The README is the definitive specification.
Statements with `sorry` are proposed targets. The application to the BGW law
uses PercolationOnGaltonWatsonTrees §3.6. Its older, non-module prototype
cannot be imported by this module. The conclusion below uses the pinned law.
-/

public section

open MeasureTheory TauCeti Filter Topology
open scoped ENNReal NNReal

namespace TauCetiRoadmap.TreeBoundariesAndHausdorffDimension

noncomputable section

/-- Common space for the laws of rays of different trees. -/
abbrev R := ℕ → List ℕ

/-- The compact set of rays inside the ambient sequence space. -/
def boundary (T : LocallyFiniteTree) : Set R := {r | T.IsRay r}

/-- Ambient cylinder. Its trace on the boundary is the shadow of the word. -/
def cyl (x : List ℕ) : Set R := {r | r x.length = x}

/-- Natural logarithmic units for the dimension in the dyadic sequence metric. -/
def rayDim (s : Set R) : ℝ≥0∞ :=
  letI : MetricSpace R := PiNat.metricSpace (E := fun _ => List ℕ)
  ENNReal.ofReal (Real.log 2) * dimH s

/-- Least dimension in the sense of an infimum over Borel sets of full mass. -/
def lawDim (μ : Measure R) : ℝ≥0∞ :=
  ⨅ s : Set R, ⨅ (_ : MeasurableSet s), ⨅ (_ : μ s = 1), rayDim s

variable (T : LocallyFiniteTree)

/-- 1.1. The factor two removes the common initial coordinate on rays. -/
def naturalDistance (r s : R) : ℝ :=
  letI : MetricSpace R := PiNat.metricSpace (E := fun _ => List ℕ)
  (2 * dist r s) ^ (1 / Real.log 2 : ℝ)

/-- 1.1. Change of metric, with the original product topology. -/
theorem natural_metric :
    ∃ m : MetricSpace R, m.toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace R) ∧
      (letI := m
       IsUltrametricDist R ∧ (∀ r s : R, dist r s = naturalDistance r s) ∧
       ∀ A : Set R, dimH A = rayDim A) := by
  sorry

/-- 1.1. On rays the closed ball at the shifted dyadic radius fixes a whole prefix. -/
theorem cylinder_ball (r : R) (hr : r ∈ boundary T) (n : ℕ) :
    letI : MetricSpace R := PiNat.metricSpace (E := fun _ => List ℕ)
    boundary T ∩ cyl (r n) = boundary T ∩ Metric.closedBall r ((1 / 2 : ℝ) ^ (n + 1)) := by
  sorry

/-- 1.2. Compactness does not require a uniform offspring bound. -/
theorem compact_boundary : IsCompact (boundary T) := by
  sorry

/-- 1.2. Cylinder traces generate the measurable space of the subtype. -/
theorem traces :
    (inferInstance : MeasurableSpace (↥(boundary T))) =
      MeasurableSpace.generateFrom (Set.range fun x : List ℕ =>
        (Subtype.val : ↥(boundary T) → R) ⁻¹' cyl x) := by
  sorry

/-- 1.2. The joint graph of the ray relation is measurable. -/
theorem measurable_boundary :
    MeasurableSet {z : LocallyFiniteTree × R | z.2 ∈ boundary z.1} := by
  sorry

/-- 2.1. Canonical representatives fix the root and all off-tree coordinates. -/
def Normalized (f : List ℕ → ℝ≥0) : Prop :=
  T.IsFlow f ∧ T.strength f = 1 ∧ f [] = 1 ∧ ∀ x, ¬T.IsVertex x → f x = 0

/-- 2.1. Transport the pinned measure on zero-based slots to a sequence of addresses. -/
def fromFlow (f : List ℕ → ℝ≥0) : Measure R :=
  (rayMeasure (fun u => (f u : ℝ≥0∞))).map rayAddress

/-- 2.1. Validity, support and uniqueness on the common ambient space. -/
theorem law_of_flow (f : List ℕ → ℝ≥0) (hf : Normalized T f) :
    IsRayFlow (fun u => (f u : ℝ≥0∞)) ∧ IsProbabilityMeasure (fromFlow f) ∧
    fromFlow f (boundary T) = 1 ∧ (∀ x, fromFlow f (cyl x) = (f x : ℝ≥0∞)) ∧
    ∀ μ : Measure R, IsProbabilityMeasure μ → μ (boundary T) = 1 →
      (∀ x, μ (cyl x) = (f x : ℝ≥0∞)) → μ = fromFlow f := by
  sorry

/-- 2.1. The inverse construction has no infinite cylinder masses. -/
theorem flow_of_law (μ : Measure R) [IsProbabilityMeasure μ] (hμ : μ (boundary T) = 1) :
    Normalized T (fun x => (μ (cyl x)).toNNReal) := by
  sorry

/-- 2.1. The correspondence is affine. -/
theorem fromFlow_affine (f g : List ℕ → ℝ≥0) (hf : Normalized T f) (hg : Normalized T g)
    (a b : ℝ≥0) (hab : a + b = 1) :
    fromFlow (fun x => a * f x + b * g x) =
      (a : ℝ≥0∞) • fromFlow f + (b : ℝ≥0∞) • fromFlow g := by
  sorry

/-- 2.1. Descending cylinders determine each atom. -/
theorem atom (f : List ℕ → ℝ≥0) (hf : Normalized T f) (r : R) (hr : r ∈ boundary T) :
    Tendsto (fun n => (f (r n) : ℝ≥0∞)) atTop (𝓝 (fromFlow f {r})) := by
  sorry

/-- 2.1. Conditional mass of a descendant given its ancestor. -/
theorem conditional_mass (f : List ℕ → ℝ≥0) (hf : Normalized T f)
    (x y : List ℕ) (hxy : x <+: y) (hx : 0 < f x) :
    ProbabilityTheory.cond (fromFlow f) (cyl x) (cyl y) = (f y : ℝ≥0∞) / f x := by
  sorry

/-- 2.2. Varying both the tree and the flow gives a measurable family of laws. -/
theorem measurable_laws {A : Type*} [MeasurableSpace A]
    (t : A → LocallyFiniteTree) (μ : A → Measure R)
    (hp : ∀ a, IsProbabilityMeasure (μ a)) (hs : ∀ a, μ a (boundary (t a)) = 1)
    (hc : ∀ x, Measurable (fun a => μ a (cyl x))) :
    Measurable μ := by
  sorry

/-- 2.2. The law of a measurable family of normalized flows is a probability kernel. -/
theorem flow_kernel {A : Type*} [MeasurableSpace A] (t : A → LocallyFiniteTree)
    (f : A → List ℕ → ℝ≥0) (hf : ∀ a, Normalized (t a) (f a))
    (hm : ∀ x, Measurable (fun a => f a x)) :
    ∃ κ : ProbabilityTheory.Kernel A R, ProbabilityTheory.IsMarkovKernel κ ∧
      ∀ a, κ a = fromFlow (f a) := by
  sorry

/-- 3.1. The log is taken in the extended reals, including unbounded branching number. -/
theorem dimension :
    rayDim (boundary T) = (ENNReal.log T.branchingNumber).toENNReal := by
  sorry

/-- 3.2. The dimension is a measurable function of the tree. -/
theorem measurable_dimension : Measurable (fun t => rayDim (boundary t)) := by
  sorry

/-- 3.2. The BGW dimension on survival, including infinite offspring mean. -/
theorem bgw_dimension (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    ∀ᵐ t ∂ν.bgwLaw, ¬t.IsFinite →
      rayDim (boundary t) = (ENNReal.log ν.offspringMean).toENNReal := by
  sorry

/-- 3.3. Compare with the defining infimum in DimensionOfMeasuresAndDigitSets §2.1. -/
theorem lawDim_agreement (μ : Measure R) [IsProbabilityMeasure μ] :
    letI : MetricSpace R := PiNat.metricSpace (E := fun _ => List ℕ)
    lawDim μ = ENNReal.ofReal (Real.log 2) * ⨅ (A : Set R) (_ : μ Aᶜ = 0), dimH A := by
  sorry

/-- 3.3. Exact cylinder exponents in nats. Positivity is derived inside the proof. -/
theorem billingsley (μ : Measure R) [IsProbabilityMeasure μ] (hs : μ (boundary T) = 1)
    (h : ℝ≥0)
    (hl : ∀ᵐ r ∂μ, Tendsto
      (fun n : ℕ => -Real.log (μ (cyl (r n))).toReal / (n : ℝ)) atTop (𝓝 (h : ℝ))) :
    lawDim μ = h := by
  sorry

end

end TauCetiRoadmap.TreeBoundariesAndHausdorffDimension
