module

public import Mathlib
public import TauCeti.MeasureTheory.MeasurableSpace.Selection
public import TauCeti.MeasureTheory.Measure.Atom

/-!
# Random closed sets and Boolean models: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other headlines are
targets of the same standing, stated there in prose.

The conventions of the README are used throughout. Closed sets are Mathlib's
`TopologicalSpace.Closeds`. Mathlib gives this type the Hausdorff extended metric when the base
space is metric, which is not the Fell topology; the Fell topology `fellTopology` and the Fell
σ-algebra `fellMeasurableSpace` are therefore definitions, and the σ-algebra is a local
instance. Grains are `TopologicalSpace.NonemptyCompacts (Eucl d)` with the Borel σ-algebra of
Mathlib's topology there, which is that of the Hausdorff metric, also a local instance.
Probabilities of events are read as real numbers through `ENNReal.toReal`, which is harmless for
probability measures; quantities that can be infinite, such as mean volumes, are lower Lebesgue
integrals. Signed functionals are integrated as Bochner integrals; a theorem that integrates one
asserts its integrability as a conclusion, except the mean intrinsic volumes of convex grains in
Layer 6, whose integrability is a conclusion of `IsBooleanModel.sphericalContact`.

Local copies, each with a docstring naming its owner and section, all in this roadmap's
namespace: `outerLimit`, `innerLimit` and `TendstoPK` from VariationalAnalysisAndMetricRegularity
§1.1; `supportFunction` from ConvexAnalysisAndDuality §2.1 (in the namespace
`ConvexAnalysisAndDuality`, as MeanWidthAndCauchyFormulas copies it) and `realSupportFunction`
from MeanWidthAndCauchyFormulas §1.1; `IsPoissonRandomMeasure` from SpatialPointProcessFoundations
§5.1; `Eucl`, `unitBallVolume`, `kinematicConst`, `steinerPolynomial`, `intrinsicVolume`,
`IsConvexValuation`, `IsHausdorffContinuous`, `IsPolyconvex`, `inclusionExclusion`,
`convexRingExtension`, `convexRingIndex` and `unitCube` from the open roadmap
IntegralGeometryOfConvexBodies, Conventions and §§1.1, 1.2, 2.1, 2.2, 2.3 and 3.2. The marking
theorem of SpatialPointProcessFoundations §6.2 enters only through the proof route of
`isBooleanModel_of_iIndep`.

Bold headlines of the README not stated here, each for the reason given: the unbiased estimation
of the specific intrinsic volumes (5.3), the invertibility of a triangular matrix with diagonal
`V_d(W)` read off `isotropic_mean_formula`.

The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Metric Set Filter Topology TopologicalSpace Polynomial
open Function
open scoped ENNReal NNReal Pointwise RealInnerProductSpace

namespace TauCetiRoadmap.RandomClosedSetsAndBooleanModels

attribute [local instance] Classical.propDecidable

/-! ## Local copies of vocabulary owned elsewhere -/

section VariationalCopies

variable {X : Type*} [TopologicalSpace X]

/-- Local copy of VariationalAnalysisAndMetricRegularity §1.1: the outer limit of a sequence of
sets, the points every neighbourhood of which meets `C n` for infinitely many `n`. -/
def outerLimit (C : ℕ → Set X) : Set X :=
  {x | ∀ U ∈ 𝓝 x, ∃ᶠ n in atTop, (C n ∩ U).Nonempty}

/-- Local copy of VariationalAnalysisAndMetricRegularity §1.1: the inner limit of a sequence of
sets, the points every neighbourhood of which meets `C n` for all large `n`. -/
def innerLimit (C : ℕ → Set X) : Set X :=
  {x | ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, (C n ∩ U).Nonempty}

/-- Local copy of VariationalAnalysisAndMetricRegularity §1.1: Painlevé–Kuratowski convergence
of `C` to `D`, the outer limit is contained in `D` and `D` in the inner limit. -/
def TendstoPK (C : ℕ → Set X) (D : Set X) : Prop :=
  outerLimit C ⊆ D ∧ D ⊆ innerLimit C

end VariationalCopies

namespace ConvexAnalysisAndDuality

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- Local copy of `ConvexAnalysisAndDuality` §2.1: the support function
`σ_C(y) = ⨆ x ∈ C, B x y`, equal to `⊥` for empty `C`. -/
def supportFunction (B : E →ₗ[ℝ] F →ₗ[ℝ] ℝ) (C : Set E) (y : F) : EReal :=
  ⨆ x ∈ C, (B x y : EReal)

end ConvexAnalysisAndDuality

section MeanWidthCopies

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Local copy of `MeanWidthAndCauchyFormulas` §1.1: the real support function
`h_K(u) = sup_{x ∈ K} ⟪x, u⟫`, the real value of the support function of
ConvexAnalysisAndDuality §2.1 for the inner product pairing. -/
def realSupportFunction (K : Set E) (u : E) : ℝ :=
  (ConvexAnalysisAndDuality.supportFunction (innerₗ E) K u).toReal

end MeanWidthCopies

section PoissonCopy

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §5.1 (there a copy of
`TauCeti.Probability.IsPoissonRandomMeasure` of the Tau Ceti library at commit `d395922`): a
measurable random measure with independent Poisson counts on disjoint measurable sets of finite
intensity and almost surely infinite counts on measurable sets of infinite intensity. No topology
or simplicity assumption is imposed. -/
def IsPoissonRandomMeasure (P : Measure Ω) (N : Ω → Measure X) (Λ : Measure X) : Prop :=
  Measurable N ∧
    (∀ (n : ℕ) (A : Fin n → Set X), (∀ i, MeasurableSet (A i) ∧ Λ (A i) < ∞) →
      Pairwise (Disjoint on A) →
        iIndepFun (fun i ω => N ω (A i)) P ∧
          ∀ i, HasLaw (fun ω => N ω (A i))
            ((poissonMeasure (Λ (A i)).toNNReal).map (Nat.cast : ℕ → ℝ≥0∞)) P)
    ∧ ∀ A, MeasurableSet A → Λ A = ∞ → ∀ᵐ ω ∂P, N ω A = ∞

end PoissonCopy

/-- Local copy of IntegralGeometryOfConvexBodies (Conventions): the model Euclidean space
`ℝ^d`. -/
abbrev Eucl (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Local copy of IntegralGeometryOfConvexBodies §1.1: `κ j`, the volume of the closed unit ball
of `ℝ^j`. -/
def unitBallVolume (j : ℕ) : ℝ :=
  volume.real (closedBall (0 : Eucl j) 1)

/-- Local copy of IntegralGeometryOfConvexBodies §1.1: the constant `c^r_s = r! κ_r / (s! κ_s)`. -/
def kinematicConst (r s : ℕ) : ℝ :=
  (r.factorial * unitBallVolume r) / (s.factorial * unitBallVolume s)

section IntegralGeometryCopies

variable {d : ℕ}

/-- Local copy of IntegralGeometryOfConvexBodies §1.2: the polynomial of degree at most `d`
interpolating `ε ↦ V_d(K + ε B^d)` at `ε = 0, 1, …, d`. -/
def steinerPolynomial (K : Set (Eucl d)) : ℝ[X] :=
  Lagrange.interpolate (Finset.range (d + 1)) (fun i : ℕ ↦ (i : ℝ))
    (fun i ↦ volume.real (K + closedBall (0 : Eucl d) (i : ℝ)))

/-- Local copy of IntegralGeometryOfConvexBodies §1.2: the **intrinsic volume** `V_j(K)`, the
coefficient of `ε^{d-j}` in the Steiner polynomial divided by `κ_{d-j}`, and `0` for `j > d`. -/
def intrinsicVolume (j : ℕ) (K : Set (Eucl d)) : ℝ :=
  if j ≤ d then (steinerPolynomial K).coeff (d - j) / unitBallVolume (d - j) else 0

/-- Local copy of IntegralGeometryOfConvexBodies §2.1: `φ` is **additive** on compact convex
sets. -/
def IsConvexValuation (φ : Set (Eucl d) → ℝ) : Prop :=
  ∀ K M, IsCompact K → Convex ℝ K → IsCompact M → Convex ℝ M → Convex ℝ (K ∪ M) →
    φ (K ∪ M) + φ (K ∩ M) = φ K + φ M

/-- Local copy of IntegralGeometryOfConvexBodies §2.1: `φ` is **continuous** on nonempty compact
convex sets for the Hausdorff metric. -/
def IsHausdorffContinuous (φ : Set (Eucl d) → ℝ) : Prop :=
  Continuous fun K : ConvexBody (Eucl d) ↦ φ (K : Set (Eucl d))

/-- Local copy of IntegralGeometryOfConvexBodies §2.2: a **polyconvex set**, a finite union of
compact convex sets. -/
def IsPolyconvex (K : Set (Eucl d)) : Prop :=
  ∃ (m : ℕ) (C : Fin m → Set (Eucl d)), (∀ i, IsCompact (C i) ∧ Convex ℝ (C i)) ∧ K = ⋃ i, C i

/-- Local copy of IntegralGeometryOfConvexBodies §2.2: the inclusion–exclusion sum
`∑_{∅ ≠ v ⊆ {1,…,m}} (-1)^{|v|-1} φ(⋂_{i ∈ v} C_i)`. -/
def inclusionExclusion (φ : Set (Eucl d) → ℝ) {m : ℕ} (C : Fin m → Set (Eucl d)) : ℝ :=
  ∑ v ∈ (Finset.univ : Finset (Finset (Fin m))) with v.Nonempty,
    (-1) ^ (v.card + 1) * φ (⋂ i ∈ v, C i)

/-- Local copy of IntegralGeometryOfConvexBodies §2.2: the **additive extension** of `φ` to the
convex ring, and `0` off the convex ring. -/
def convexRingExtension (φ : Set (Eucl d) → ℝ) (K : Set (Eucl d)) : ℝ :=
  if h : IsPolyconvex K then inclusionExclusion φ h.choose_spec.choose else 0

/-- Local copy of IntegralGeometryOfConvexBodies §2.3: the least number of nonempty compact
convex sets whose union is `K`; it is `0` for the empty set, and `0` off the convex ring. -/
def convexRingIndex (K : Set (Eucl d)) : ℕ :=
  sInf {m | ∃ C : Fin m → Set (Eucl d),
    (∀ i, IsCompact (C i) ∧ Convex ℝ (C i) ∧ (C i).Nonempty) ∧ K = ⋃ i, C i}

/-- Local copy of IntegralGeometryOfConvexBodies §3.2: the unit cube `[0, 1]^d`. -/
def unitCube (d : ℕ) : Set (Eucl d) :=
  {x | ∀ i, x.ofLp i ∈ Icc (0 : ℝ) 1}

end IntegralGeometryCopies

/-! ## Layer 1: the Fell topology and random closed sets -/

section Layer1

variable {E : Type*} [TopologicalSpace E]

/-- 1.1: the **Fell topology** (hit-and-miss topology) on the closed sets, generated by the sets
of closed sets missing a compact set and by the sets of closed sets hitting an open set. -/
@[instance_reducible]
def fellTopology : TopologicalSpace (Closeds E) :=
  TopologicalSpace.generateFrom
    ({A | ∃ C : Set E, IsCompact C ∧ A = {F : Closeds E | (F : Set E) ∩ C = ∅}} ∪
      {A | ∃ U : Set E, IsOpen U ∧ A = {F : Closeds E | ((F : Set E) ∩ U).Nonempty}})

/-- 1.2: the **Fell σ-algebra**, generated by the sets of closed sets missing a compact set. -/
@[reducible]
def fellMeasurableSpace : MeasurableSpace (Closeds E) :=
  MeasurableSpace.generateFrom
    {A | ∃ C : Set E, IsCompact C ∧ A = {F : Closeds E | (F : Set E) ∩ C = ∅}}

attribute [local instance] fellMeasurableSpace

/-- 1.1: for a locally compact, second-countable Hausdorff space, the Fell topology is compact,
Hausdorff and second countable. -/
theorem compactSpace_t2Space_secondCountable_fell [LocallyCompactSpace E] [T2Space E]
    [SecondCountableTopology E] :
    @CompactSpace (Closeds E) fellTopology ∧ @T2Space (Closeds E) fellTopology ∧
      @SecondCountableTopology (Closeds E) fellTopology := by
  sorry

/-- 1.1: in a locally compact space, a sequence of closed sets converges in the Fell topology
if and only if it converges in the sense of Painlevé–Kuratowski. -/
theorem tendsto_fell_iff [LocallyCompactSpace E] {F : ℕ → Closeds E} {F₀ : Closeds E} :
    Tendsto F atTop (@nhds _ fellTopology F₀) ↔ TendstoPK (fun n ↦ (F n : Set E)) F₀ := by
  sorry

/-- 1.2: the Fell σ-algebra is the Borel σ-algebra of the Fell topology, and it is generated by
the sets of closed sets hitting an open set. -/
theorem fellMeasurableSpace_eq [LocallyCompactSpace E] [T2Space E] [SecondCountableTopology E] :
    (fellMeasurableSpace : MeasurableSpace (Closeds E)) = @borel _ fellTopology ∧
      (fellMeasurableSpace : MeasurableSpace (Closeds E)) =
        MeasurableSpace.generateFrom
          {A | ∃ U : Set E, IsOpen U ∧ A = {F : Closeds E | ((F : Set E) ∩ U).Nonempty}} := by
  sorry

/-- 1.2: the Borel σ-algebra of the Hausdorff metric on the nonempty compact sets. -/
@[reducible]
def compactsMeasurableSpace (X : Type*) [EMetricSpace X] :
    MeasurableSpace (NonemptyCompacts X) :=
  borel (NonemptyCompacts X)

attribute [local instance] compactsMeasurableSpace

/-- 1.2: the nonempty compact sets, with the Borel σ-algebra of the Hausdorff metric, embed
measurably into the closed sets with the Fell σ-algebra; in particular they form a measurable
set of closed sets. -/
theorem measurableEmbedding_toCloseds {X : Type*} [MetricSpace X] [ProperSpace X] :
    MeasurableEmbedding (NonemptyCompacts.toCloseds : NonemptyCompacts X → Closeds X) := by
  sorry

/-- 1.3: union, intersection, boundary, closure of the complement and the image under a
homeomorphism are measurable operations on closed sets. -/
theorem measurable_operations [LocallyCompactSpace E] [T2Space E] [SecondCountableTopology E] :
    Measurable (fun p : Closeds E × Closeds E ↦ p.1 ⊔ p.2) ∧
      Measurable (fun p : Closeds E × Closeds E ↦ p.1 ⊓ p.2) ∧
      Measurable (fun F : Closeds E ↦ (⟨frontier (F : Set E), isClosed_frontier⟩ : Closeds E)) ∧
      Measurable (fun F : Closeds E ↦ Closeds.closure ((F : Set E)ᶜ)) ∧
      ∀ h : E ≃ₜ E, Measurable (fun F : Closeds E ↦ F.preimage h.symm.continuous) := by
  sorry

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 1.3: in `ℝ^d`, the closure of `α Z` for every real `α`, the closure of `Z + Z'`, the closed
convex hull and the parallel sets `Z + ε B^d` are measurable operations on closed sets. -/
theorem measurable_euclidean_operations :
    (∀ α : ℝ, Measurable fun F : Closeds (Eucl d) ↦ Closeds.closure (α • (F : Set (Eucl d)))) ∧
      Measurable (fun p : Closeds (Eucl d) × Closeds (Eucl d) ↦
        Closeds.closure ((p.1 : Set (Eucl d)) + (p.2 : Set (Eucl d)))) ∧
      Measurable (fun F : Closeds (Eucl d) ↦ Closeds.closure (convexHull ℝ (F : Set (Eucl d)))) ∧
      ∀ ε : ℝ, Measurable fun F : Closeds (Eucl d) ↦
        Closeds.closure ((F : Set (Eucl d)) + closedBall (0 : Eucl d) ε) := by
  sorry

/-- 1.4: a random closed set of `ℝ^d` is **stationary** when its law is invariant under every
translation; `(Z ω).preimage (continuous_sub_right x)` is `Z ω + x`. -/
def IsStationary (P : Measure Ω) (Z : Ω → Closeds (Eucl d)) : Prop :=
  ∀ x : Eucl d, P.map (fun ω ↦ (Z ω).preimage (continuous_sub_right x)) = P.map Z

/-- 1.4: a random closed set of `ℝ^d` is **isotropic** when its law is invariant under every
linear isometry; `(Z ω).preimage f.symm.continuous` is `f '' Z ω`. -/
def IsIsotropic (P : Measure Ω) (Z : Ω → Closeds (Eucl d)) : Prop :=
  ∀ f : Eucl d ≃ₗᵢ[ℝ] Eucl d, P.map (fun ω ↦ (Z ω).preimage f.symm.continuous) = P.map Z

/-- 1.4: a stationary random closed set that is almost surely convex is almost surely `∅` or the
whole space. -/
theorem ae_eq_empty_or_eq_univ_of_convex {P : Measure Ω} [IsProbabilityMeasure P]
    {Z : Ω → Closeds (Eucl d)} (hZ : Measurable Z) (hs : IsStationary P Z)
    (hconv : ∀ᵐ ω ∂P, Convex ℝ (Z ω : Set (Eucl d))) :
    ∀ᵐ ω ∂P, (Z ω : Set (Eucl d)) = ∅ ∨ (Z ω : Set (Eucl d)) = univ := by
  sorry

/-- 1.4: in `ℝ^d` with `d ≥ 1`, a stationary random closed set is almost surely empty or
unbounded. -/
theorem ae_eq_empty_or_not_isBounded (hd : 1 ≤ d) {P : Measure Ω} [IsProbabilityMeasure P]
    {Z : Ω → Closeds (Eucl d)} (hZ : Measurable Z) (hs : IsStationary P Z) :
    ∀ᵐ ω ∂P, (Z ω : Set (Eucl d)) = ∅ ∨ ¬ Bornology.IsBounded (Z ω : Set (Eucl d)) := by
  sorry

end Layer1

attribute [local instance] fellMeasurableSpace compactsMeasurableSpace

/-! ## Layer 2: capacity functionals and the Choquet–Matheron theorem -/

section Layer2

variable {E : Type*} [TopologicalSpace E] {Ω : Type*} [MeasurableSpace Ω]

/-- 2.1: the **capacity functional** `T(C) = P(Z ∩ C ≠ ∅)` of a random closed set. -/
def capacity (P : Measure Ω) (Z : Ω → Closeds E) (C : Set E) : ℝ :=
  (P {ω | ((Z ω : Set E) ∩ C).Nonempty}).toReal

/-- 2.1: the successive differences `S_0(C_0) = 1 - T(C_0)` and
`S_k(C_0; C_1, …, C_k) = S_{k-1}(C_0; C_1, …, C_{k-1}) - S_{k-1}(C_0 ∪ C_k; C_1, …, C_{k-1})`. -/
def succDiff (T : Set E → ℝ) : (k : ℕ) → Set E → (Fin k → Set E) → ℝ
  | 0, C₀, _ => 1 - T C₀
  | k + 1, C₀, C => succDiff T k C₀ (Fin.init C) - succDiff T k (C₀ ∪ C (Fin.last k)) (Fin.init C)

/-- 2.1: the successive differences of a capacity functional are the probabilities that `Z`
misses `C₀` and hits each `C i`. -/
theorem succDiff_eq {P : Measure Ω} [IsProbabilityMeasure P] {Z : Ω → Closeds E}
    (hZ : Measurable Z) (k : ℕ) (C₀ : Set E) (C : Fin k → Set E) (hC₀ : IsCompact C₀)
    (hC : ∀ i, IsCompact (C i)) :
    succDiff (capacity P Z) k C₀ C = (P {ω | (Z ω : Set E) ∩ C₀ = ∅ ∧
      ∀ i, ((Z ω : Set E) ∩ C i).Nonempty}).toReal := by
  sorry

/-- 2.1: in a Hausdorff space, a capacity functional takes values in `[0, 1]`, vanishes at `∅`,
is upper semicontinuous along decreasing sequences of compact sets, and is completely
alternating. -/
theorem capacity_properties [T2Space E] {P : Measure Ω} [IsProbabilityMeasure P] {Z : Ω → Closeds E}
    (hZ : Measurable Z) :
    (∀ C, 0 ≤ capacity P Z C ∧ capacity P Z C ≤ 1) ∧ capacity P Z ∅ = 0 ∧
      (∀ C : ℕ → Set E, (∀ n, IsCompact (C n)) → Antitone C →
        Tendsto (fun n ↦ capacity P Z (C n)) atTop (𝓝 (capacity P Z (⋂ n, C n)))) ∧
      ∀ k (C₀ : Set E) (C : Fin k → Set E), IsCompact C₀ → (∀ i, IsCompact (C i)) →
        0 ≤ succDiff (capacity P Z) k C₀ C := by
  sorry

/-- 2.2: the capacity functional on compact sets determines the law of a random closed set. -/
theorem map_eq_of_capacity_eq {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω}
    {P' : Measure Ω'} [IsProbabilityMeasure P] [IsProbabilityMeasure P'] {Z : Ω → Closeds E}
    {Z' : Ω' → Closeds E} (hZ : Measurable Z) (hZ' : Measurable Z')
    (h : ∀ C, IsCompact C → capacity P Z C = capacity P' Z' C) : P.map Z = P'.map Z' := by
  sorry

/-- 2.2, **Choquet–Matheron theorem**: in a locally compact, second-countable Hausdorff space, a
functional on compact sets that vanishes at `∅`, is upper semicontinuous along decreasing
sequences and is completely alternating is the capacity functional of a unique law on the closed
sets. The bounds `0 ≤ T ≤ 1` on compact sets follow from complete alternation. -/
theorem existsUnique_law_of_capacity [LocallyCompactSpace E] [T2Space E]
    [SecondCountableTopology E] (T : Set E → ℝ) (hT0 : T ∅ = 0)
    (husc : ∀ C : ℕ → Set E, (∀ n, IsCompact (C n)) → Antitone C →
      Tendsto (fun n ↦ T (C n)) atTop (𝓝 (T (⋂ n, C n))))
    (halt : ∀ k (C₀ : Set E) (C : Fin k → Set E), IsCompact C₀ → (∀ i, IsCompact (C i)) →
      0 ≤ succDiff T k C₀ C) :
    ∃! Q : Measure (Closeds E), IsProbabilityMeasure Q ∧
      ∀ C, IsCompact C → (Q {F | ((F : Set E) ∩ C).Nonempty}).toReal = T C := by
  sorry

end Layer2

section Layer2Euclidean

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 2.3: a random closed set of `ℝ^d` is stationary if and only if its capacity functional is
translation invariant on compact sets, and isotropic if and only if it is invariant under linear
isometries. -/
theorem isStationary_iff_and_isIsotropic_iff {P : Measure Ω} [IsProbabilityMeasure P]
    {Z : Ω → Closeds (Eucl d)} (hZ : Measurable Z) :
    (IsStationary P Z ↔ ∀ (x : Eucl d) (C : Set (Eucl d)), IsCompact C →
      capacity P Z ((· + x) '' C) = capacity P Z C) ∧
    (IsIsotropic P Z ↔ ∀ (f : Eucl d ≃ₗᵢ[ℝ] Eucl d) (C : Set (Eucl d)), IsCompact C →
      capacity P Z (f '' C) = capacity P Z C) := by
  sorry

/-- 2.3: a random closed set of `ℝ^d` is almost surely convex if and only if its capacity
functional is additive on compact convex sets. -/
theorem ae_convex_iff_capacity {P : Measure Ω} [IsProbabilityMeasure P]
    {Z : Ω → Closeds (Eucl d)} (hZ : Measurable Z) :
    (∀ᵐ ω ∂P, Convex ℝ (Z ω : Set (Eucl d))) ↔
      ∀ K K' : Set (Eucl d), IsCompact K → Convex ℝ K → IsCompact K' → Convex ℝ K' →
        Convex ℝ (K ∪ K') →
          capacity P Z (K ∪ K') + capacity P Z (K ∩ K') = capacity P Z K + capacity P Z K' := by
  sorry

end Layer2Euclidean

/-! ## Layer 3: selections and the selection expectation -/

section Layer3

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 3.1: the **integrable selections** of a set-valued map: integrable maps that lie in the set
almost surely. -/
def integrableSelections (P : Measure Ω) (X : Ω → Set (Eucl d)) : Set (Ω → Eucl d) :=
  {ξ | Integrable ξ P ∧ ∀ᵐ ω ∂P, ξ ω ∈ X ω}

/-- 3.1: a set-valued map is **integrably bounded** when `E sup_{x ∈ X} ‖x‖ < ∞`. -/
def IsIntegrablyBounded (P : Measure Ω) (X : Ω → Set (Eucl d)) : Prop :=
  ∫⁻ ω, ⨆ x ∈ X ω, ‖x‖ₑ ∂P < ∞

/-- 3.2: the **selection expectation**, the closure of the set of expectations of the integrable
selections. -/
def selectionExpectation (P : Measure Ω) (X : Ω → Set (Eucl d)) : Set (Eucl d) :=
  closure ((fun ξ : Ω → Eucl d ↦ ∫ ω, ξ ω ∂P) '' integrableSelections P X)

/-- 3.1, **fundamental selection theorem**: an almost surely nonempty, integrably bounded random
closed set has a measurable integrable selection. -/
theorem exists_measurable_mem_integrableSelections {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Ω → Closeds (Eucl d)} (hX : Measurable X)
    (hne : ∀ᵐ ω ∂P, (X ω : Set (Eucl d)).Nonempty)
    (hb : IsIntegrablyBounded P fun ω ↦ (X ω : Set (Eucl d))) :
    ∃ ξ : Ω → Eucl d, Measurable ξ ∧ ξ ∈ integrableSelections P fun ω ↦ (X ω : Set (Eucl d)) := by
  sorry

/-- 3.2, **Lyapunov's convexity theorem**: for a finite measure without atoms (no set is a
`MeasureTheory.Measure.IsAtom`, as in SchattenClassesAndSchurMultipliers §7.1), the set of
integrals of an integrable vector-valued function over measurable sets is convex and compact. -/
theorem convex_and_isCompact_setIntegral_range {P : Measure Ω} [IsFiniteMeasure P]
    (hP : ∀ A, ¬ P.IsAtom A) {f : Ω → Eucl d} (hf : Integrable f P) :
    Convex ℝ {x | ∃ A, MeasurableSet A ∧ ∫ ω in A, f ω ∂P = x} ∧
      IsCompact {x | ∃ A, MeasurableSet A ∧ ∫ ω in A, f ω ∂P = x} := by
  sorry

/-- 3.3: the selection expectation of an almost surely nonempty, integrably bounded random closed
set is nonempty and compact, and its support function is the mean support function. -/
theorem selectionExpectation_spec {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Ω → Closeds (Eucl d)} (hX : Measurable X)
    (hne : ∀ᵐ ω ∂P, (X ω : Set (Eucl d)).Nonempty)
    (hb : IsIntegrablyBounded P fun ω ↦ (X ω : Set (Eucl d))) :
    (selectionExpectation P fun ω ↦ (X ω : Set (Eucl d))).Nonempty ∧
      IsCompact (selectionExpectation P fun ω ↦ (X ω : Set (Eucl d))) ∧
      ∀ u : Eucl d,
        Integrable (fun ω ↦ realSupportFunction (X ω : Set (Eucl d)) u) P ∧
          realSupportFunction (selectionExpectation P fun ω ↦ (X ω : Set (Eucl d))) u =
            ∫ ω, realSupportFunction (X ω : Set (Eucl d)) u ∂P := by
  sorry

/-- 3.3: if the random set is almost surely convex, or the probability measure has no atoms, the
selection expectation is convex and is the unique nonempty compact convex set whose support
function is the mean support function. -/
theorem convex_selectionExpectation {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Ω → Closeds (Eucl d)} (hX : Measurable X)
    (hne : ∀ᵐ ω ∂P, (X ω : Set (Eucl d)).Nonempty)
    (hb : IsIntegrablyBounded P fun ω ↦ (X ω : Set (Eucl d)))
    (h : (∀ᵐ ω ∂P, Convex ℝ (X ω : Set (Eucl d))) ∨ ∀ A, ¬ P.IsAtom A) :
    Convex ℝ (selectionExpectation P fun ω ↦ (X ω : Set (Eucl d))) ∧
      ∀ K : Set (Eucl d), IsCompact K → Convex ℝ K → K.Nonempty →
        (∀ u : Eucl d, realSupportFunction K u =
          ∫ ω, realSupportFunction (X ω : Set (Eucl d)) u ∂P) →
        K = selectionExpectation P fun ω ↦ (X ω : Set (Eucl d)) := by
  sorry

end Layer3

/-! ## Layer 4: the Boolean model -/

section Layer4

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 4.1: the germ–grain measure `∑_{n < κ} δ_{(X n, G n)}` of an enumerated germ–grain
process. -/
def germGrainMeasure (κ : Ω → ℕ∞) (X : Ω → ℕ → Eucl d) (G : Ω → ℕ → NonemptyCompacts (Eucl d))
    (ω : Ω) : Measure (Eucl d × NonemptyCompacts (Eucl d)) :=
  Measure.sum fun n : ℕ ↦ if (n : ℕ∞) < κ ω then Measure.dirac (X ω n, G ω n) else 0

/-- 4.1: the union set `⋃_{n < κ} (X n + G n)` of an enumerated germ–grain process. -/
def booleanSet (κ : Ω → ℕ∞) (X : Ω → ℕ → Eucl d) (G : Ω → ℕ → NonemptyCompacts (Eucl d))
    (ω : Ω) : Set (Eucl d) :=
  ⋃ n : ℕ, ⋃ (_ : (n : ℕ∞) < κ ω), X ω n +ᵥ (G ω n : Set (Eucl d))

/-- 4.1: the closure of the union set, as a closed set; it agrees with the union set almost
surely for a Boolean model. -/
def booleanClosed (κ : Ω → ℕ∞) (X : Ω → ℕ → Eucl d) (G : Ω → ℕ → NonemptyCompacts (Eucl d))
    (ω : Ω) : Closeds (Eucl d) :=
  Closeds.closure (booleanSet κ X G ω)

/-- 4.1: a **Boolean model** with intensity `γ` and grain law `Q`: the germ–grain measure is a
Poisson random measure with intensity `γ λ_d ⊗ Q`, and the grains have finite mean parallel
volumes. -/
structure IsBooleanModel (P : Measure Ω) [IsProbabilityMeasure P] (κ : Ω → ℕ∞)
    (X : Ω → ℕ → Eucl d) (G : Ω → ℕ → NonemptyCompacts (Eucl d)) (γ : ℝ)
    (Q : Measure (NonemptyCompacts (Eucl d))) : Prop where
  intensity_pos : 0 < γ
  isProbabilityMeasure_grain : IsProbabilityMeasure Q
  measurable_count : Measurable κ
  measurable_germ : ∀ n, Measurable fun ω ↦ X ω n
  measurable_grain : ∀ n, Measurable fun ω ↦ G ω n
  poisson : IsPoissonRandomMeasure P (germGrainMeasure κ X G)
    ((ENNReal.ofReal γ • (volume : Measure (Eucl d))).prod Q)
  meanVolume_lt_top : ∀ C : Set (Eucl d), IsCompact C →
    ∫⁻ K, volume ((K : Set (Eucl d)) + C) ∂Q < ∞

/-- 4.1: a law on grains is **isotropic** when it is invariant under every linear isometry. -/
def IsIsotropicGrainLaw (Q : Measure (NonemptyCompacts (Eucl d))) : Prop :=
  ∀ f : Eucl d ≃ₗᵢ[ℝ] Eucl d, Q.map (fun K ↦ K.map f f.continuous) = Q

variable {P : Measure Ω} [IsProbabilityMeasure P] {κ : Ω → ℕ∞} {X : Ω → ℕ → Eucl d}
  {G : Ω → ℕ → NonemptyCompacts (Eucl d)} {γ : ℝ} {Q : Measure (NonemptyCompacts (Eucl d))}

/-- 4.1: stationary Poisson germs with independent identically distributed grains, independent
of the germs, form a Boolean model. -/
theorem isBooleanModel_of_iIndep [IsProbabilityMeasure Q] (hγ : 0 < γ)
    (hκ : Measurable κ) (hX : ∀ n, Measurable fun ω ↦ X ω n)
    (hG : ∀ n, Measurable fun ω ↦ G ω n)
    (hN : IsPoissonRandomMeasure P
      (fun ω ↦ Measure.sum fun n : ℕ ↦ if (n : ℕ∞) < κ ω then Measure.dirac (X ω n) else 0)
      (ENNReal.ofReal γ • (volume : Measure (Eucl d))))
    (hind : P.map (fun ω ↦ ((κ ω, X ω), G ω)) =
      (P.map fun ω ↦ (κ ω, X ω)).prod (Measure.infinitePi fun _ : ℕ ↦ Q))
    (hQ : ∀ C : Set (Eucl d), IsCompact C → ∫⁻ K, volume ((K : Set (Eucl d)) + C) ∂Q < ∞) :
    IsBooleanModel P κ X G γ Q := by
  sorry

/-- 4.1: the union set of a Boolean model is almost surely closed, its closure is a random closed
set, and it is stationary. -/
theorem IsBooleanModel.isClosed_measurable_isStationary (h : IsBooleanModel P κ X G γ Q) :
    (∀ᵐ ω ∂P, IsClosed (booleanSet κ X G ω)) ∧ Measurable (booleanClosed κ X G) ∧
      IsStationary P (booleanClosed κ X G) := by
  sorry

/-- 4.1: a Boolean model with an isotropic grain law is isotropic. -/
theorem IsBooleanModel.isIsotropic (h : IsBooleanModel P κ X G γ Q)
    (hiso : IsIsotropicGrainLaw Q) : IsIsotropic P (booleanClosed κ X G) := by
  sorry

/-- 4.2: the number of grains hitting a compact set `C` is Poisson with the finite mean
`γ E V_d(Ξ₀ - C)`. -/
theorem IsBooleanModel.hasLaw_hitCount (h : IsBooleanModel P κ X G γ Q) {C : Set (Eucl d)}
    (hC : IsCompact C) :
    ENNReal.ofReal γ * ∫⁻ K, volume ((K : Set (Eucl d)) - C) ∂Q < ∞ ∧
      HasLaw (fun ω ↦ germGrainMeasure κ X G ω
          {p | ((p.1 +ᵥ (p.2 : Set (Eucl d))) ∩ C).Nonempty})
        ((poissonMeasure (ENNReal.ofReal γ * ∫⁻ K, volume ((K : Set (Eucl d)) - C) ∂Q).toNNReal).map
          (Nat.cast : ℕ → ℝ≥0∞)) P := by
  sorry

/-- 4.2: the capacity functional of a Boolean model, `T(C) = 1 - exp(-γ E V_d(Ξ₀ - C))`. -/
theorem IsBooleanModel.capacity_eq (h : IsBooleanModel P κ X G γ Q) {C : Set (Eucl d)}
    (hC : IsCompact C) :
    capacity P (booleanClosed κ X G) C =
      1 - Real.exp (-(γ * (∫⁻ K, volume ((K : Set (Eucl d)) - C) ∂Q).toReal)) := by
  sorry

/-- 4.2: the volume fraction `P(x ∈ Ξ) = 1 - exp(-γ E V_d(Ξ₀))`, for every point `x`. -/
theorem IsBooleanModel.volumeFraction (h : IsBooleanModel P κ X G γ Q) (x : Eucl d) :
    (P {ω | x ∈ (booleanClosed κ X G ω : Set (Eucl d))}).toReal =
      1 - Real.exp (-(γ * (∫⁻ K, volume (K : Set (Eucl d)) ∂Q).toReal)) := by
  sorry

/-- 4.3: the covariance of a Boolean model,
`P(x ∈ Ξ, y ∈ Ξ) = 2p - 1 + (1 - p)^2 exp(γ E V_d(Ξ₀ ∩ (Ξ₀ + x - y)))`. -/
theorem IsBooleanModel.covariance (h : IsBooleanModel P κ X G γ Q) (x y : Eucl d) :
    (P {ω | x ∈ (booleanClosed κ X G ω : Set (Eucl d)) ∧
        y ∈ (booleanClosed κ X G ω : Set (Eucl d))}).toReal =
      2 * (1 - Real.exp (-(γ * (∫⁻ K, volume (K : Set (Eucl d)) ∂Q).toReal))) - 1 +
        Real.exp (-(γ * (∫⁻ K, volume (K : Set (Eucl d)) ∂Q).toReal)) ^ 2 *
          Real.exp (γ * (∫⁻ K, volume ((K : Set (Eucl d)) ∩ ((x - y) +ᵥ (K : Set (Eucl d))))
            ∂Q).toReal) := by
  sorry

/-- 4.3: the contact distribution function of a Boolean model for a compact structuring element
`B`, at every real `r`: the volume fraction is below `1`, and
`1 - P(0 ∉ Ξ + r B) / P(0 ∉ Ξ) = 1 - exp(-γ [E V_d(Ξ₀ + r B) - E V_d(Ξ₀)])`. -/
theorem IsBooleanModel.contactDistribution (h : IsBooleanModel P κ X G γ Q) {B : Set (Eucl d)}
    (hB : IsCompact B) (r : ℝ) :
    (P {ω | (0 : Eucl d) ∈ (booleanClosed κ X G ω : Set (Eucl d))}).toReal < 1 ∧
      1 - (P {ω | (0 : Eucl d) ∉ (booleanClosed κ X G ω : Set (Eucl d)) + r • B}).toReal /
          (P {ω | (0 : Eucl d) ∉ (booleanClosed κ X G ω : Set (Eucl d))}).toReal =
        1 - Real.exp (-(γ * ((∫⁻ K, volume ((K : Set (Eucl d)) + r • B) ∂Q).toReal -
          (∫⁻ K, volume (K : Set (Eucl d)) ∂Q).toReal))) := by
  sorry

/-- 4.4: the capacity functional of a Boolean model determines its intensity and the law of its
grains centred by any measurable centre map. -/
theorem IsBooleanModel.identifiable {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    [IsProbabilityMeasure P'] {κ' : Ω' → ℕ∞} {X' : Ω' → ℕ → Eucl d}
    {G' : Ω' → ℕ → NonemptyCompacts (Eucl d)} {γ' : ℝ} {Q' : Measure (NonemptyCompacts (Eucl d))}
    (h : IsBooleanModel P κ X G γ Q) (h' : IsBooleanModel P' κ' X' G' γ' Q')
    {c : NonemptyCompacts (Eucl d) → Eucl d} (hcm : Measurable c)
    (hc : ∀ K x, c (K.map (· + x) (continuous_add_const x)) = c K + x)
    (hT : ∀ C, IsCompact C →
      capacity P (booleanClosed κ X G) C = capacity P' (booleanClosed κ' X' G') C) :
    γ = γ' ∧ Q.map (fun K ↦ K.map (· - c K) (continuous_sub_right (c K))) =
      Q'.map (fun K ↦ K.map (· - c K) (continuous_sub_right (c K))) := by
  sorry

/-- 4.5: for convex isotropic grains and a compact convex `C`, the mean intrinsic volumes of the
grain are finite and
`-log(1 - T(C)) = γ ∑_k c^k_0 c^{d-k}_d E V_k(Ξ₀) V_{d-k}(C)`. -/
theorem IsBooleanModel.capacity_of_convex_isotropic (h : IsBooleanModel P κ X G γ Q)
    (hconv : ∀ᵐ K : NonemptyCompacts (Eucl d) ∂Q, Convex ℝ (K : Set (Eucl d)))
    (hiso : IsIsotropicGrainLaw Q)
    {C : Set (Eucl d)} (hC : IsCompact C) (hCc : Convex ℝ C) :
    (∀ k, Integrable (fun K : NonemptyCompacts (Eucl d) ↦ intrinsicVolume k (K : Set (Eucl d)))
      Q) ∧
      -Real.log (1 - capacity P (booleanClosed κ X G) C) =
        γ * ∑ k ∈ Finset.range (d + 1), kinematicConst k 0 * kinematicConst (d - k) d *
          (∫ K, intrinsicVolume k (K : Set (Eucl d)) ∂Q) * intrinsicVolume (d - k) C := by
  sorry

/-- 4.5: for convex grains, the spherical contact distribution function is
`1 - exp(-γ ∑_{j < d} r^{d-j} κ_{d-j} E V_j(Ξ₀))`, with finite mean intrinsic volumes. -/
theorem IsBooleanModel.sphericalContact (h : IsBooleanModel P κ X G γ Q)
    (hconv : ∀ᵐ K : NonemptyCompacts (Eucl d) ∂Q, Convex ℝ (K : Set (Eucl d))) {r : ℝ}
    (hr : 0 ≤ r) :
    (∀ j, Integrable (fun K : NonemptyCompacts (Eucl d) ↦ intrinsicVolume j (K : Set (Eucl d)))
      Q) ∧
      1 - (P {ω | (0 : Eucl d) ∉ (booleanClosed κ X G ω : Set (Eucl d)) +
            closedBall (0 : Eucl d) r}).toReal /
          (P {ω | (0 : Eucl d) ∉ (booleanClosed κ X G ω : Set (Eucl d))}).toReal =
        1 - Real.exp (-(γ * ∑ j ∈ Finset.range d, r ^ (d - j) * unitBallVolume (d - j) *
          ∫ K, intrinsicVolume j (K : Set (Eucl d)) ∂Q)) := by
  sorry

end Layer4

/-! ## Layer 5: standard random sets and specific intrinsic volumes -/

section Layer5

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- 5.1: the additive extension of a continuous valuation, restricted to a compact convex window,
and the convex ring index are measurable on the closed sets, and the locally polyconvex closed
sets form a measurable set. -/
theorem measurable_convexRingExtension {φ : Set (Eucl d) → ℝ} (hval : IsConvexValuation φ)
    (hcont : IsHausdorffContinuous φ) (hφ0 : φ ∅ = 0) {W : Set (Eucl d)} (hW : IsCompact W)
    (hWc : Convex ℝ W) :
    Measurable (fun F : Closeds (Eucl d) ↦ convexRingExtension φ ((F : Set (Eucl d)) ∩ W)) ∧
      Measurable (fun F : Closeds (Eucl d) ↦ convexRingIndex ((F : Set (Eucl d)) ∩ W)) ∧
      MeasurableSet {F : Closeds (Eucl d) | ∀ K, IsCompact K → Convex ℝ K →
        IsPolyconvex ((F : Set (Eucl d)) ∩ K)} := by
  sorry

/-- 5.2: a **standard random set**: a stationary random closed set that is almost surely locally
polyconvex, with `E 2^{N(Z ∩ [0,1]^d)} < ∞`. -/
def IsStandardRandomSet (P : Measure Ω) (Z : Ω → Closeds (Eucl d)) : Prop :=
  Measurable Z ∧ IsStationary P Z ∧
    (∀ᵐ ω ∂P, ∀ K, IsCompact K → Convex ℝ K → IsPolyconvex ((Z ω : Set (Eucl d)) ∩ K)) ∧
    ∫⁻ ω, (2 : ℝ≥0∞) ^ convexRingIndex ((Z ω : Set (Eucl d)) ∩ unitCube d) ∂P < ∞

/-- 5.2: the **specific intrinsic volume** `V̄_j(Z) = lim_{r → ∞} E V_j(Z ∩ r B^d) / V_d(r B^d)`,
as a limit along balls; `specificIntrinsicVolume_tendsto` shows that it exists for standard
random sets and does not depend on the window. -/
def specificIntrinsicVolume (P : Measure Ω) (Z : Ω → Closeds (Eucl d)) (j : ℕ) : ℝ :=
  limUnder atTop fun r : ℝ ↦
    (∫ ω, convexRingExtension (intrinsicVolume j) ((Z ω : Set (Eucl d)) ∩ closedBall 0 r) ∂P) /
      volume.real (closedBall (0 : Eucl d) r)

variable {P : Measure Ω} [IsProbabilityMeasure P] {Z : Ω → Closeds (Eucl d)}

/-- 5.2: for a standard random set and a compact convex window `W` of positive volume, the
intrinsic volumes of `Z ∩ r W` are integrable and `E V_j(Z ∩ r W) / V_d(r W)` tends to
`V̄_j(Z)`. -/
theorem specificIntrinsicVolume_tendsto (hZ : IsStandardRandomSet P Z) {W : Set (Eucl d)}
    (hW : IsCompact W) (hWc : Convex ℝ W) (hWpos : 0 < volume.real W) (j : ℕ) :
    (∀ r : ℝ, Integrable
      (fun ω ↦ convexRingExtension (intrinsicVolume j) ((Z ω : Set (Eucl d)) ∩ r • W)) P) ∧
      Tendsto (fun r : ℝ ↦
          (∫ ω, convexRingExtension (intrinsicVolume j) ((Z ω : Set (Eucl d)) ∩ r • W) ∂P) /
            volume.real (r • W)) atTop (𝓝 (specificIntrinsicVolume P Z j)) := by
  sorry

/-- 5.2: the specific volume of a stationary random closed set that is almost surely locally
polyconvex is its volume fraction; the moment condition of a standard random set is not needed. -/
theorem specificIntrinsicVolume_top (hZ : Measurable Z) (hs : IsStationary P Z)
    (hpoly : ∀ᵐ ω ∂P, ∀ K, IsCompact K → Convex ℝ K → IsPolyconvex ((Z ω : Set (Eucl d)) ∩ K))
    (x : Eucl d) :
    specificIntrinsicVolume P Z d = (P {ω | x ∈ (Z ω : Set (Eucl d))}).toReal := by
  sorry

/-- 5.3, **principal kinematic formula for isotropic standard random sets**: for a compact
convex window `W`,
`E V_j(Z ∩ W) = ∑_{k=j}^{d} c^k_j c^{d-k+j}_d V̄_k(Z) V_{d-k+j}(W)`. -/
theorem isotropic_mean_formula (hZ : IsStandardRandomSet P Z) (hiso : IsIsotropic P Z)
    {W : Set (Eucl d)} (hW : IsCompact W) (hWc : Convex ℝ W) (j : ℕ) :
    Integrable (fun ω ↦ convexRingExtension (intrinsicVolume j) ((Z ω : Set (Eucl d)) ∩ W)) P ∧
      ∫ ω, convexRingExtension (intrinsicVolume j) ((Z ω : Set (Eucl d)) ∩ W) ∂P =
        ∑ k ∈ Finset.Icc j d, kinematicConst k j * kinematicConst (d - k + j) d *
          specificIntrinsicVolume P Z k * intrinsicVolume (d - k + j) W := by
  sorry

/-- 5.4, **Crofton formula for isotropic standard random sets**: the section of `Z` by an affine
`k`-flat, pulled back to `ℝ^k`, is an isotropic standard random set with
`V̄_j(Z ∩ E) = c^k_j c^{d-k+j}_d V̄_{d-k+j}(Z)`, for every `j`. -/
theorem section_formula (hZ : IsStandardRandomSet P Z) (hiso : IsIsotropic P Z) {k : ℕ}
    (e : Eucl k →ᵃⁱ[ℝ] Eucl d) (j : ℕ) :
    IsStandardRandomSet P (fun ω ↦ (Z ω).preimage e.continuous) ∧
      IsIsotropic P (fun ω ↦ (Z ω).preimage e.continuous) ∧
      specificIntrinsicVolume P (fun ω ↦ (Z ω).preimage e.continuous) j =
        kinematicConst k j * kinematicConst (d - k + j) d *
          specificIntrinsicVolume P Z (d - k + j) := by
  sorry

/-- 5.4, **fundamental equations of stereology**: for an isotropic standard random set in
`ℝ³` and a plane section, `V_V = A_A`, `S_V = (4/π) L_A` and `M_V = 2π χ_A`, written with
`V = V_3`, `S = 2 V_2`, `M = π V_1` in space and `A = V_2`, `L = 2 V_1`, `χ = V_0` in the
plane. -/
theorem stereology {Z : Ω → Closeds (Eucl 3)} (hZ : IsStandardRandomSet P Z)
    (hiso : IsIsotropic P Z) (e : Eucl 2 →ᵃⁱ[ℝ] Eucl 3) :
    specificIntrinsicVolume P Z 3 =
        specificIntrinsicVolume P (fun ω ↦ (Z ω).preimage e.continuous) 2 ∧
      2 * specificIntrinsicVolume P Z 2 =
        4 / Real.pi * (2 * specificIntrinsicVolume P (fun ω ↦ (Z ω).preimage e.continuous) 1) ∧
      Real.pi * specificIntrinsicVolume P Z 1 =
        2 * Real.pi * specificIntrinsicVolume P (fun ω ↦ (Z ω).preimage e.continuous) 0 := by
  sorry

end Layer5

/-! ## Layer 6: mean values of Boolean models with convex grains -/

section Layer6

variable {d : ℕ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {κ : Ω → ℕ∞} {X : Ω → ℕ → Eucl d} {G : Ω → ℕ → NonemptyCompacts (Eucl d)} {γ : ℝ}
  {Q : Measure (NonemptyCompacts (Eucl d))}

/-- 6.1: a Boolean model with convex grains is a standard random set. -/
theorem IsBooleanModel.isStandardRandomSet (h : IsBooleanModel P κ X G γ Q)
    (hconv : ∀ᵐ K : NonemptyCompacts (Eucl d) ∂Q, Convex ℝ (K : Set (Eucl d))) :
    IsStandardRandomSet P (booleanClosed κ X G) := by
  sorry

/-- 6.2: for a Boolean model with convex grains in `ℝ^d`, `d ≥ 1`,
`V̄_d(Ξ) = 1 - e^{-γ E V_d(Ξ₀)}` and `V̄_{d-1}(Ξ) = γ E V_{d-1}(Ξ₀) e^{-γ E V_d(Ξ₀)}`. -/
theorem IsBooleanModel.specificIntrinsicVolume_top_and_sub_one (hd : 1 ≤ d)
    (h : IsBooleanModel P κ X G γ Q)
    (hconv : ∀ᵐ K : NonemptyCompacts (Eucl d) ∂Q, Convex ℝ (K : Set (Eucl d))) :
    specificIntrinsicVolume P (booleanClosed κ X G) d =
        1 - Real.exp (-(γ * ∫ K, intrinsicVolume d (K : Set (Eucl d)) ∂Q)) ∧
      specificIntrinsicVolume P (booleanClosed κ X G) (d - 1) =
        γ * (∫ K, intrinsicVolume (d - 1) (K : Set (Eucl d)) ∂Q) *
          Real.exp (-(γ * ∫ K, intrinsicVolume d (K : Set (Eucl d)) ∂Q)) := by
  sorry

/-- 6.3, **Miles' formulas in the plane**: for a planar Boolean model with convex isotropic
grains, with `m_j = E V_j(Ξ₀)`,
`V̄_2 = 1 - e^{-γ m_2}`, `V̄_1 = γ m_1 e^{-γ m_2}` and `V̄_0 = e^{-γ m_2} (γ - γ² m_1² / π)`. -/
theorem IsBooleanModel.miles_plane {X : Ω → ℕ → Eucl 2} {G : Ω → ℕ → NonemptyCompacts (Eucl 2)}
    {Q : Measure (NonemptyCompacts (Eucl 2))} (h : IsBooleanModel P κ X G γ Q)
    (hconv : ∀ᵐ K : NonemptyCompacts (Eucl 2) ∂Q, Convex ℝ (K : Set (Eucl 2)))
    (hiso : IsIsotropicGrainLaw Q) :
    specificIntrinsicVolume P (booleanClosed κ X G) 2 =
        1 - Real.exp (-(γ * ∫ K, intrinsicVolume 2 (K : Set (Eucl 2)) ∂Q)) ∧
      specificIntrinsicVolume P (booleanClosed κ X G) 1 =
        γ * (∫ K, intrinsicVolume 1 (K : Set (Eucl 2)) ∂Q) *
          Real.exp (-(γ * ∫ K, intrinsicVolume 2 (K : Set (Eucl 2)) ∂Q)) ∧
      specificIntrinsicVolume P (booleanClosed κ X G) 0 =
        Real.exp (-(γ * ∫ K, intrinsicVolume 2 (K : Set (Eucl 2)) ∂Q)) *
          (γ - γ ^ 2 * (∫ K, intrinsicVolume 1 (K : Set (Eucl 2)) ∂Q) ^ 2 / Real.pi) := by
  sorry

/-- 6.3, **Miles' formulas in space**: for a Boolean model in `ℝ³` with convex isotropic grains,
with `m_j = E V_j(Ξ₀)`, `V̄_3 = 1 - e^{-γ m_3}`, `V̄_2 = γ m_2 e^{-γ m_3}`,
`V̄_1 = e^{-γ m_3} (γ m_1 - (π/8) γ² m_2²)` and
`V̄_0 = e^{-γ m_3} (γ - γ² m_1 m_2 / 2 + (π/48) γ³ m_2³)`. -/
theorem IsBooleanModel.miles_space {X : Ω → ℕ → Eucl 3} {G : Ω → ℕ → NonemptyCompacts (Eucl 3)}
    {Q : Measure (NonemptyCompacts (Eucl 3))} (h : IsBooleanModel P κ X G γ Q)
    (hconv : ∀ᵐ K : NonemptyCompacts (Eucl 3) ∂Q, Convex ℝ (K : Set (Eucl 3)))
    (hiso : IsIsotropicGrainLaw Q) :
    specificIntrinsicVolume P (booleanClosed κ X G) 3 =
        1 - Real.exp (-(γ * ∫ K, intrinsicVolume 3 (K : Set (Eucl 3)) ∂Q)) ∧
      specificIntrinsicVolume P (booleanClosed κ X G) 2 =
        γ * (∫ K, intrinsicVolume 2 (K : Set (Eucl 3)) ∂Q) *
          Real.exp (-(γ * ∫ K, intrinsicVolume 3 (K : Set (Eucl 3)) ∂Q)) ∧
      specificIntrinsicVolume P (booleanClosed κ X G) 1 =
        Real.exp (-(γ * ∫ K, intrinsicVolume 3 (K : Set (Eucl 3)) ∂Q)) *
          (γ * (∫ K, intrinsicVolume 1 (K : Set (Eucl 3)) ∂Q) -
            Real.pi / 8 * γ ^ 2 * (∫ K, intrinsicVolume 2 (K : Set (Eucl 3)) ∂Q) ^ 2) ∧
      specificIntrinsicVolume P (booleanClosed κ X G) 0 =
        Real.exp (-(γ * ∫ K, intrinsicVolume 3 (K : Set (Eucl 3)) ∂Q)) *
          (γ - γ ^ 2 * (∫ K, intrinsicVolume 1 (K : Set (Eucl 3)) ∂Q) *
              (∫ K, intrinsicVolume 2 (K : Set (Eucl 3)) ∂Q) / 2 +
            Real.pi / 48 * γ ^ 3 * (∫ K, intrinsicVolume 2 (K : Set (Eucl 3)) ∂Q) ^ 3) := by
  sorry

end Layer6

-- Route tools named in the README (proof routes and supplier contracts), pinned here so that a
-- rename at a later pin fails in this file rather than leaving a stale name in the README.

#check @TauCeti.exists_measurable_forall_mem
#check @MeasureTheory.ext_of_generate_finite
#check @ProbabilityTheory.condDistrib_ae_eq_of_measure_eq_compProd
#check @MeasureTheory.Measure.IsAtom
#check @geometric_hahn_banach_point_open
#check @Convex.interior_closure_eq_interior_of_nonempty_interior
#check @Convex.interior_nonempty_iff_affineSpan_eq_top
#check @TopologicalSpace.NonemptyCompacts.toCloseds
#check @TopologicalSpace.Closeds.preimage
#check @TopologicalSpace.Closeds.closure

end TauCetiRoadmap.RandomClosedSetsAndBooleanModels
