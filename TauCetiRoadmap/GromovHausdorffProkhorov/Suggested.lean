import Mathlib
import TauCeti.MeasureTheory.OptimalTransport.MetricMeasure.GromovProkhorov
import TauCeti.Topology.EMetricSpace.MetricCoupling
import TauCetiRoadmap.TopologicalDataAnalysis.Suggested

/-!
# Gromov–Hausdorff–Prokhorov spaces: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists and Checks are not restated.

A compact metric probability space is a nonempty compact metric type with its Borel σ-algebra
and a probability measure, kept on the whole carrier: no full-support assumption is made, and two
such spaces are identified only by a measure-preserving isometry of the whole carriers
(`AreMeasuredIsometric`). The cost of a common ambient space is the Hausdorff distance of the two
carriers plus the Lévy–Prokhorov distance of the two measures; the rooted cost adds the distance of
the roots. Common ambient spaces are Tau Ceti's metric couplings `TauCeti.IsMetricCoupling` on the
disjoint union, exactly as in `TauCeti.gromovProkhorovEDist`. Distances are computed in `ℝ≥0∞`
and their real versions are the `toReal` of these.

The class spaces `GHPSpace` and `RootedGHPSpace` follow Mathlib's `GromovHausdorff.GHSpace`: a class
is represented by a nonempty compact subset of `ℓ^∞(ℕ, ℝ)` carrying a probability measure (and a
root), so the class spaces live in `Type` and every compact metric probability space in every
universe has a class. Operations on classes (the distance, the forgetful maps, scaling, sampled
distance laws) are computed on the representative chosen by `Quotient.out`; each has a stated
computation rule on any presentation `toGHPSpace X μ` or `toRootedGHPSpace X x₀ μ`
(`dist_toGHPSpace`, `GHPSpace.toGHSpace_toGHPSpace`, `GHPSpace.scale_toGHPSpace`,
`GHPSpace.sampledDistanceLaw_toGHPSpace`, `dist_toRootedGHPSpace`,
`RootedGHPSpace.forgetRoot_toRootedGHPSpace`, `RootedGHPSpace.scale_toRootedGHPSpace`).

Suppliers used by the statements: Mathlib `GromovHausdorff.GHSpace`, `GromovHausdorff.ghDist`,
`NonemptyCompacts.kuratowskiEmbedding`, `Metric.hausdorffEDist`, `MeasureTheory.levyProkhorovEDist`,
`ProbabilityMeasure`, `ProbabilityMeasure.pi`, `IsTightMeasureSet`, `PolishSpace`; Tau Ceti
`TauCeti.IsMetricCoupling` (with `IsMetricCoupling.pseudoEMetricSpace`, `IsMetricCoupling.comp`,
`IsMetricCoupling.of_isometry`) and `TauCeti.gromovProkhorovEDist`; TopologicalDataAnalysis 5.4
`IsCorrespondence` and `distortion`, imported from that roadmap's `Suggested.lean`, whose
prototypes are stated for carriers in `Type`. The statements here that take carriers in an
arbitrary universe reach those prototypes through the Kuratowski copies
(`exists_isometryEquiv_kuratowskiMap`, `areMeasuredIsometric_map_kuratowskiMap`, `ghpEDist_congr`,
`rootedGHPEDist_congr`).

OptimalTransport §15.6 gives no named Lean predicate for convergence on the support quotient.
`TendstoMeasuredGHOnSupports` spells out its common-ambient condition for the comparisons in
Layer 6. The Gromov–Prokhorov comparison uses the pinned extended distance directly.
-/

noncomputable section

open MeasureTheory Metric Set Filter Topology TopologicalSpace
open scoped ENNReal NNReal BoundedContinuousFunction

namespace TauCetiRoadmap.GromovHausdorffProkhorov

universe u v w

/-- `ℓ^∞(ℕ, ℝ)`, the ambient space of Mathlib's Gromov–Hausdorff space. -/
local notation "ℓ_infty_ℝ" => lp (fun _ : ℕ ↦ ℝ) ∞

/-! ## Layer 1: compact metric probability spaces, common ambient spaces and gluing -/

section Layer1

variable {X : Type u} {Y : Type v} {Z : Type w}

/-- 1.1: `μ` on `X` and `ν` on `Y` are identified by a measure-preserving isometry of the whole
carriers (an isometric bijection `X ≃ᵢ Y` pushing `μ` to `ν`). Points outside the supports count. -/
def AreMeasuredIsometric [MetricSpace X] [MeasurableSpace X] [MetricSpace Y] [MeasurableSpace Y]
    (μ : Measure X) (ν : Measure Y) : Prop :=
  ∃ e : X ≃ᵢ Y, MeasurePreserving e μ ν

/-- 1.1: every space is measured-isometric to itself, by the identity. -/
theorem AreMeasuredIsometric.refl [MetricSpace X] [MeasurableSpace X] (μ : Measure X) :
    AreMeasuredIsometric μ μ :=
  ⟨IsometryEquiv.refl X, MeasurePreserving.id μ⟩

/-- 1.1: the inverse of a measure-preserving isometric bijection between Borel spaces preserves
the measures. -/
theorem measurePreserving_isometryEquiv_symm [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    [MetricSpace Y] [MeasurableSpace Y] [BorelSpace Y] {μ : Measure X} {ν : Measure Y}
    (e : X ≃ᵢ Y) (he : MeasurePreserving e μ ν) : MeasurePreserving e.symm ν μ := by
  refine ⟨e.symm.continuous.measurable, ?_⟩
  rw [← he.map_eq, Measure.map_map e.symm.continuous.measurable e.continuous.measurable]
  simp only [Function.comp_def, IsometryEquiv.symm_apply_apply, Measure.map_id']

/-- 1.1: for Borel spaces the relation is symmetric, by the inverse isometry. -/
theorem AreMeasuredIsometric.symm [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    [MetricSpace Y] [MeasurableSpace Y] [BorelSpace Y] {μ : Measure X} {ν : Measure Y}
    (h : AreMeasuredIsometric μ ν) : AreMeasuredIsometric ν μ :=
  let ⟨e, he⟩ := h
  ⟨e.symm, measurePreserving_isometryEquiv_symm e he⟩

/-- 1.1: the relation is transitive, by composing the isometries. -/
theorem AreMeasuredIsometric.trans [MetricSpace X] [MeasurableSpace X] [MetricSpace Y]
    [MeasurableSpace Y] [MetricSpace Z] [MeasurableSpace Z] {μ : Measure X} {ν : Measure Y}
    {ρ : Measure Z} (h : AreMeasuredIsometric μ ν) (h' : AreMeasuredIsometric ν ρ) :
    AreMeasuredIsometric μ ρ := by
  obtain ⟨e, he⟩ := h
  obtain ⟨e', he'⟩ := h'
  exact ⟨e.trans e', he'.comp he⟩

/-- 1.2: the Gromov–Hausdorff–Prokhorov cost of a metric coupling `f` of `X` and `Y`: in the
disjoint union glued by `f`, the Hausdorff distance between the two whole carriers plus the
Lévy–Prokhorov distance between the two measures. -/
def ghpCost [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y] [MeasurableSpace Y]
    {f : X → Y → ℝ≥0∞} (hf : TauCeti.IsMetricCoupling f) (μ : Measure X) (ν : Measure Y) :
    ℝ≥0∞ :=
  letI := hf.pseudoEMetricSpace
  hausdorffEDist (range (Sum.inl : X → X ⊕ Y)) (range Sum.inr) +
    levyProkhorovEDist (μ.map Sum.inl) (ν.map Sum.inr)

/-- 1.2: isometric embeddings into a common space bound the cost of the metric coupling they
induce by the cost computed in that space. -/
theorem ghpCost_of_isometry_le [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] [PseudoEMetricSpace Z] [MeasurableSpace Z] [OpensMeasurableSpace Z]
    {T : X → Z} {S : Y → Z} (hT : Isometry T) (hS : Isometry S) {μ : Measure X} {ν : Measure Y}
    (hTm : AEMeasurable T μ) (hSm : AEMeasurable S ν) :
    ghpCost (TauCeti.IsMetricCoupling.of_isometry hT hS) μ ν ≤
      hausdorffEDist (range T) (range S) + levyProkhorovEDist (μ.map T) (ν.map S) :=
  sorry

/-- 1.2: a finite metric coupling of two compact metric spaces is realized in a compact metric
space, in the universe of the two carriers, whose cost is at most that of the coupling. -/
theorem exists_compact_realization [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {f : X → Y → ℝ≥0∞} (hf : TauCeti.IsMetricCoupling f) (hfin : ∀ x y, f x y ≠ ∞)
    (μ : Measure X) (ν : Measure Y) :
    ∃ (W : Type (max u v)) (_ : MetricSpace W) (_ : CompactSpace W) (_ : MeasurableSpace W)
      (_ : BorelSpace W) (T : X → W) (S : Y → W), Isometry T ∧ Isometry S ∧
      (∀ x y, edist (T x) (S y) = f x y) ∧
      hausdorffEDist (range T) (range S) + levyProkhorovEDist (μ.map T) (ν.map S) ≤
        ghpCost hf μ ν :=
  sorry

/-- 1.3: gluing two metric couplings along the middle space adds their costs. -/
theorem ghpCost_comp_le [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] [OpensMeasurableSpace Y] [PseudoEMetricSpace Z] [MeasurableSpace Z]
    {f : X → Y → ℝ≥0∞} {g : Y → Z → ℝ≥0∞} (hf : TauCeti.IsMetricCoupling f)
    (hg : TauCeti.IsMetricCoupling g) (μ : Measure X) (ν : Measure Y) (ρ : Measure Z) :
    ghpCost (hf.comp hg) μ ρ ≤ ghpCost hf μ ν + ghpCost hg ν ρ :=
  sorry

/-- 1.4: a correspondence of distortion at most `2 η` gives the metric coupling
`x, y ↦ inf_{(x', y') ∈ C} d(x, x') + η + d(y', y)`. Its cross distances on `C` and the
Hausdorff distance between the two carriers are at most `η`. -/
theorem isMetricCoupling_of_isCorrespondence {X Y : Type} [MetricSpace X] [MetricSpace Y]
    {C : Set (X × Y)} (hC : TopologicalDataAnalysis.IsCorrespondence C) {η : ℝ≥0∞}
    (hη : TopologicalDataAnalysis.distortion C ≤ 2 * η) :
    ∃ (hf : TauCeti.IsMetricCoupling
      (fun (x : X) (y : Y) ↦ ⨅ (p : X × Y) (_ : p ∈ C), edist x p.1 + η + edist p.2 y)),
      @hausdorffEDist (X ⊕ Y) hf.pseudoEMetricSpace (range Sum.inl) (range Sum.inr) ≤ η :=
  sorry

/-- 1.4: conversely, the pairs at cross distance less than `r` form a correspondence of distortion
at most `2 r` as soon as the two carriers are at Hausdorff distance less than `r`. -/
theorem isCorrespondence_of_hausdorffEDist_lt {X Y : Type} [MetricSpace X] [MetricSpace Y]
    {f : X → Y → ℝ≥0∞} (hf : TauCeti.IsMetricCoupling f) {r : ℝ≥0∞}
    (h : @hausdorffEDist (X ⊕ Y) hf.pseudoEMetricSpace (range Sum.inl) (range Sum.inr) < r) :
    TopologicalDataAnalysis.IsCorrespondence {p : X × Y | f p.1 p.2 < r} ∧
      TopologicalDataAnalysis.distortion {p : X × Y | f p.1 p.2 < r} ≤ 2 * r :=
  sorry

end Layer1

/-! ## Layer 2: the unrooted distance -/

section Layer2

variable {X : Type u} {Y : Type v} {Z : Type w}

/-- 2.1: the Gromov–Hausdorff–Prokhorov distance, in `[0, ∞]`: the infimum of the costs of all
metric couplings. -/
def ghpEDist [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y] [MeasurableSpace Y]
    (μ : Measure X) (ν : Measure Y) : ℝ≥0∞ :=
  ⨅ (f : X → Y → ℝ≥0∞) (hf : TauCeti.IsMetricCoupling f), ghpCost hf μ ν

/-- 2.1: the real Gromov–Hausdorff–Prokhorov distance. -/
def ghpDist [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y] [MeasurableSpace Y]
    (μ : Measure X) (ν : Measure Y) : ℝ :=
  (ghpEDist μ ν).toReal

/-- 2.1: every common ambient space with measurable open sets gives an upper bound. -/
theorem ghpEDist_le_of_isometry [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] [PseudoEMetricSpace Z] [MeasurableSpace Z] [OpensMeasurableSpace Z]
    {T : X → Z} {S : Y → Z} (hT : Isometry T) (hS : Isometry S) {μ : Measure X} {ν : Measure Y}
    (hTm : AEMeasurable T μ) (hSm : AEMeasurable S ν) :
    ghpEDist μ ν ≤ hausdorffEDist (range T) (range S) + levyProkhorovEDist (μ.map T) (ν.map S) := by
  exact (iInf₂_le _ _).trans (ghpCost_of_isometry_le hT hS hTm hSm)

/-- 2.1: conversely, the distance is approached by compact common ambient spaces in the universe of
the two carriers. -/
theorem exists_isometry_of_ghpEDist_lt [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {μ : Measure X} {ν : Measure Y} {r : ℝ≥0∞} (h : ghpEDist μ ν < r) :
    ∃ (W : Type (max u v)) (_ : MetricSpace W) (_ : CompactSpace W) (_ : MeasurableSpace W)
      (_ : BorelSpace W) (T : X → W) (S : Y → W), Isometry T ∧ Isometry S ∧
      hausdorffEDist (range T) (range S) + levyProkhorovEDist (μ.map T) (ν.map S) < r :=
  sorry

/-- 2.1: on one carrier, the distance is at most the Lévy–Prokhorov distance. -/
theorem ghpEDist_le_levyProkhorovEDist [PseudoEMetricSpace X] [MeasurableSpace X]
    (μ ν : Measure X) : ghpEDist μ ν ≤ levyProkhorovEDist μ ν :=
  sorry

/-- 2.1: two compact metric probability spaces are at distance at most the larger diameter. -/
theorem ghpEDist_le_max_diam [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] :
    ghpEDist μ ν ≤ ENNReal.ofReal (max (diam (univ : Set X)) (diam (univ : Set Y))) :=
  sorry

/-- 2.1: the distance is symmetric. -/
theorem ghpEDist_comm [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) : ghpEDist μ ν = ghpEDist ν μ :=
  sorry

/-- 2.1: invariance: the distance depends only on the measured-isometry classes of the two
spaces, which may lie in other universes. -/
theorem ghpEDist_congr {X' : Type*} {Y' : Type*} [MetricSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace X'] [MeasurableSpace X'] [BorelSpace X'] [MetricSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] [MetricSpace Y'] [MeasurableSpace Y'] [BorelSpace Y']
    {μ : Measure X} {μ' : Measure X'} {ν : Measure Y} {ν' : Measure Y'}
    (hμ : AreMeasuredIsometric μ μ') (hν : AreMeasuredIsometric ν ν') :
    ghpEDist μ ν = ghpEDist μ' ν' :=
  sorry

/-- 2.2: the triangle inequality, through the gluing of 1.3. -/
theorem ghpEDist_triangle [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] [OpensMeasurableSpace Y] [PseudoEMetricSpace Z] [MeasurableSpace Z]
    (μ : Measure X) (ν : Measure Y) (ρ : Measure Z) :
    ghpEDist μ ρ ≤ ghpEDist μ ν + ghpEDist ν ρ :=
  sorry

/-- 2.3: **Separation.** Two compact metric probability spaces are at distance zero exactly when a
measure-preserving isometry of the whole carriers identifies them. -/
theorem ghpEDist_eq_zero_iff [MetricSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y] (μ : Measure X)
    (ν : Measure Y) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] :
    ghpEDist μ ν = 0 ↔ AreMeasuredIsometric μ ν :=
  sorry

/-- The Borel σ-algebra on a nonempty compact subset of `ℓ^∞(ℕ, ℝ)`. -/
instance instMeasurableSpaceNonemptyCompacts (K : NonemptyCompacts ℓ_infty_ℝ) :
    MeasurableSpace K :=
  borel K

/-- That σ-algebra is the Borel one, by definition. Instance search finds no `MeasurableSpace`
on these subtypes without the instance above. -/
instance (K : NonemptyCompacts ℓ_infty_ℝ) : BorelSpace K :=
  ⟨rfl⟩

/-- 2.4: a representative of a class: a nonempty compact subset of `ℓ^∞(ℕ, ℝ)` with a probability
measure on it. -/
abbrev GHPRep : Type :=
  Σ K : NonemptyCompacts ℓ_infty_ℝ, ProbabilityMeasure K

/-- 2.4: representatives are identified by measure-preserving isometries of the whole sets. -/
instance GHPRep.setoid : Setoid GHPRep where
  r p q := AreMeasuredIsometric (p.2 : Measure p.1) (q.2 : Measure q.1)
  iseqv := ⟨fun _ ↦ AreMeasuredIsometric.refl _, fun h ↦ h.symm, fun h h' ↦ h.trans h'⟩

/-- 2.4: the space of measure-preserving isometry classes of compact metric probability spaces. -/
def GHPSpace : Type :=
  Quotient GHPRep.setoid

/-- The isometric copy of a compact metric space given by the Kuratowski embedding. -/
def kuratowskiMap (X : Type u) [MetricSpace X] [CompactSpace X] [Nonempty X] :
    X → NonemptyCompacts.kuratowskiEmbedding X :=
  fun x ↦ ⟨kuratowskiEmbedding X x, mem_range_self x⟩

/-- 2.4: the Kuratowski map is an isometry of `X` onto its copy in `ℓ^∞(ℕ, ℝ)`, a carrier in
`Type`, pushing `μ` to its image. As a map it is `kuratowskiMap X` itself, so it also carries a root
`x₀` to `kuratowskiMap X x₀` (the rooted reduction of 5.4). -/
theorem exists_isometryEquiv_kuratowskiMap [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] (μ : Measure X) :
    ∃ e : X ≃ᵢ NonemptyCompacts.kuratowskiEmbedding X,
      ⇑e = kuratowskiMap X ∧ MeasurePreserving e μ (μ.map (kuratowskiMap X)) :=
  sorry

/-- 2.4: the Kuratowski map is a measured isometry of `(X, μ)` onto its copy. With
`ghpEDist_congr` and `rootedGHPEDist_congr` it transports spaces in any universe to the statements
of 1.4, 3.1 and 5.4 that take carriers in `Type` (used in 3.2, 3.5 and 5.4). -/
theorem areMeasuredIsometric_map_kuratowskiMap [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] (μ : Measure X) :
    AreMeasuredIsometric μ (μ.map (kuratowskiMap X)) :=
  let ⟨e, _, he⟩ := exists_isometryEquiv_kuratowskiMap μ
  ⟨e, he⟩

/-- 2.4: the class of a compact metric probability space. The Borel hypothesis makes the
Kuratowski map measurable, so that the measure is pushed forward as stated (without it,
`Measure.map` along a map that is not a.e.-measurable for the nonzero measure `μ` returns an
arbitrary Dirac mass). -/
def toGHPSpace (X : Type u) [MetricSpace X] [CompactSpace X] [Nonempty X] [MeasurableSpace X]
    [BorelSpace X] (μ : ProbabilityMeasure X) : GHPSpace :=
  Quotient.mk _ ⟨NonemptyCompacts.kuratowskiEmbedding X, μ.map (kuratowskiMap X)⟩

/-- 2.4: two spaces have the same class exactly when they are measured-isometric. -/
theorem toGHPSpace_eq_toGHPSpace_iff {X : Type u} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] {Y : Type v} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MeasurableSpace Y] [BorelSpace Y] (μ : ProbabilityMeasure X) (ν : ProbabilityMeasure Y) :
    toGHPSpace X μ = toGHPSpace Y ν ↔ AreMeasuredIsometric (μ : Measure X) (ν : Measure Y) :=
  sorry

/-- 2.4: the distance between two classes, computed on their chosen representatives. -/
def GHPSpace.dist (p q : GHPSpace) : ℝ :=
  ghpDist (p.out.2 : Measure p.out.1) (q.out.2 : Measure q.out.1)

/-- 2.4: a class is at distance `0` from itself (2.1, invariance and the coupling `edist`). -/
theorem GHPSpace.dist_self (p : GHPSpace) : GHPSpace.dist p p = 0 :=
  sorry

/-- 2.4: the distance of classes is symmetric (2.1). -/
theorem GHPSpace.dist_comm (p q : GHPSpace) : GHPSpace.dist p q = GHPSpace.dist q p :=
  sorry

/-- 2.4: the triangle inequality for classes (2.2). -/
theorem GHPSpace.dist_triangle (p q r : GHPSpace) :
    GHPSpace.dist p r ≤ GHPSpace.dist p q + GHPSpace.dist q r :=
  sorry

/-- 2.4: classes at distance `0` are equal (2.3). -/
theorem GHPSpace.eq_of_dist_eq_zero {p q : GHPSpace} (h : GHPSpace.dist p q = 0) : p = q :=
  sorry

/-- 2.4: the Gromov–Hausdorff–Prokhorov metric on classes. -/
instance : MetricSpace GHPSpace where
  dist := GHPSpace.dist
  dist_self := GHPSpace.dist_self
  dist_comm := GHPSpace.dist_comm
  dist_triangle := GHPSpace.dist_triangle
  eq_of_dist_eq_zero := GHPSpace.eq_of_dist_eq_zero

/-- 2.4: the distance of two classes is the distance of any representatives. -/
theorem dist_toGHPSpace {X : Type u} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] {Y : Type v} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MeasurableSpace Y] [BorelSpace Y] (μ : ProbabilityMeasure X) (ν : ProbabilityMeasure Y) :
    dist (toGHPSpace X μ) (toGHPSpace Y ν) = ghpDist (μ : Measure X) (ν : Measure Y) :=
  sorry

/-- 2.4: forgetting the measure. -/
def GHPSpace.toGHSpace (p : GHPSpace) : GromovHausdorff.GHSpace :=
  GromovHausdorff.toGHSpace p.out.1

/-- 2.4: forgetting the measure, computed on any presentation. -/
theorem GHPSpace.toGHSpace_toGHPSpace {X : Type u} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] (μ : ProbabilityMeasure X) :
    (toGHPSpace X μ).toGHSpace = GromovHausdorff.toGHSpace X :=
  sorry

end Layer2

/-! ## Layer 3: estimates -/

section Layer3

variable {X : Type u} {Y : Type v}

/-- 3.1: a correspondence of distortion at most `2 η` and a coupling of the measures giving mass
at most `ε` to its complement bound the distance by `η + max η ε`. -/
theorem ghpEDist_le_of_isCorrespondence {X Y : Type} [MetricSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [MeasurableSpace Y] [BorelSpace Y] {μ : Measure X}
    {ν : Measure Y} {C : Set (X × Y)} (hC : TopologicalDataAnalysis.IsCorrespondence C)
    {η ε : ℝ≥0∞} (hη : TopologicalDataAnalysis.distortion C ≤ 2 * η) {π : Measure (X × Y)}
    (hπ : TauCeti.IsCoupling π μ ν) (hε : π Cᶜ ≤ ε) :
    ghpEDist μ ν ≤ η + max η ε :=
  sorry

/-- 3.2: two parametrizations of compact metric probability spaces by one probability space, with
dense ranges and distances differing by at most `2 η`, give distance at most `2 η`. The carriers
are in any universe; the route composes `p` and `q` with the Kuratowski maps, applies 3.1 to the
copies, whose carriers are in `Type`, and transports back by `ghpEDist_congr`. -/
theorem ghpDist_le_of_denseRange [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {S : Type w} [MeasurableSpace S] (m : Measure S) [IsProbabilityMeasure m] {p : S → X}
    {q : S → Y} (hp : Measurable p) (hq : Measurable q) (hpd : DenseRange p)
    (hqd : DenseRange q) {η : ℝ}
    (hη : ∀ s t : S, |dist (p s) (p t) - dist (q s) (q t)| ≤ 2 * η) :
    ghpDist (m.map p) (m.map q) ≤ 2 * η :=
  sorry

/-- 3.3: a measurable map with distortion at most `2 δ`, `r`-dense image and pushed measure
within Lévy–Prokhorov distance `p` of `ν` gives distance at most `2 δ + r + p`. -/
theorem ghpEDist_le_of_approx [MetricSpace X] [MeasurableSpace X] [BorelSpace X] [MetricSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] {μ : Measure X} {ν : Measure Y} {f : X → Y}
    (hf : Measurable f) {δ r p : ℝ≥0∞}
    (hdis : ∀ x x', ENNReal.ofReal |dist x x' - dist (f x) (f x')| ≤ 2 * δ)
    (hdense : ∀ y, ∃ x, edist y (f x) ≤ r) (hprob : levyProkhorovEDist (μ.map f) ν ≤ p) :
    ghpEDist μ ν ≤ 2 * δ + r + p :=
  sorry

/-- 3.4: a finite `ε`-net carries a probability measure within distance `2 ε`. The net is not
assumed nonempty: `μ` is a probability measure, so `X` has a point, which is within `ε` of `s`. -/
theorem exists_finite_ghpEDist_le [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    (μ : Measure X) [IsProbabilityMeasure μ] {s : Finset X} {ε : ℝ}
    (hε : ∀ x : X, ∃ y ∈ s, dist x y ≤ ε) :
    ∃ ν : ProbabilityMeasure s, ghpEDist (ν : Measure s) μ ≤ 2 * ENNReal.ofReal ε :=
  sorry

/-- 3.4: on a fixed carrier, the class is `1`-Lipschitz in the measure. -/
theorem dist_toGHPSpace_le_levyProkhorovDist [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] (μ ν : ProbabilityMeasure X) :
    dist (toGHPSpace X μ) (toGHPSpace X ν) ≤ levyProkhorovDist (μ : Measure X) ν :=
  sorry

/-- 3.5: the Gromov–Hausdorff distance of the carriers is at most the distance. -/
theorem ghDist_le_ghpDist [MetricSpace X] [CompactSpace X] [Nonempty X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [CompactSpace Y] [Nonempty Y] [MeasurableSpace Y]
    [BorelSpace Y] (μ : Measure X) (ν : Measure Y) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] :
    GromovHausdorff.ghDist X Y ≤ ghpDist μ ν :=
  sorry

/-- 3.6: convergence of classes is realized in one compact ambient space: Hausdorff convergence of
the embedded carriers and weak convergence of the pushed measures. -/
theorem tendsto_toGHPSpace_iff {X : ℕ → Type u} [∀ n : ℕ, MetricSpace (X n)]
    [∀ n : ℕ, CompactSpace (X n)] [∀ n : ℕ, Nonempty (X n)] [∀ n : ℕ, MeasurableSpace (X n)]
    [∀ n : ℕ, BorelSpace (X n)] {Y : Type u} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MeasurableSpace Y] [BorelSpace Y] (μ : ∀ n : ℕ, ProbabilityMeasure (X n))
    (ν : ProbabilityMeasure Y) :
    Tendsto (fun n : ℕ ↦ toGHPSpace (X n) (μ n)) atTop (𝓝 (toGHPSpace Y ν)) ↔
      ∃ (W : Type u) (_ : MetricSpace W) (_ : CompactSpace W) (_ : MeasurableSpace W)
        (_ : BorelSpace W) (φ : ∀ n : ℕ, X n → W) (ψ : Y → W), (∀ n : ℕ, Isometry (φ n)) ∧
        Isometry ψ ∧ Tendsto (fun n : ℕ ↦ hausdorffDist (range (φ n)) (range ψ)) atTop (𝓝 0) ∧
        Tendsto (fun n : ℕ ↦ (μ n).map (φ n)) atTop (𝓝 (ν.map ψ)) :=
  sorry

/-- 3.7: the class with all distances multiplied by `|a|`, computed on the chosen representative by
the scaling of `ℓ^∞(ℕ, ℝ)`. -/
def GHPSpace.scale (a : ℝ) (p : GHPSpace) : GHPSpace :=
  Quotient.mk _ ⟨p.out.1.map (a • ·) (continuous_const_smul a),
    p.out.2.map fun x ↦ ⟨a • (x : ℓ_infty_ℝ), mem_image_of_mem _ x.2⟩⟩

/-- 3.7: scaling computed on any presentation: if `g` maps `X` onto `Y` and multiplies all
distances by `a ≥ 0`, the scaled class is the class of `(Y, g_* μ)`. For `a = 0`, `Y` is a point
and the scaled class is the one-point class. -/
theorem GHPSpace.scale_toGHPSpace {X : Type u} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] {Y : Type v} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MeasurableSpace Y] [BorelSpace Y] (μ : ProbabilityMeasure X) {a : ℝ} (ha : 0 ≤ a)
    {g : X → Y} (hg : Function.Surjective g)
    (hgd : ∀ x x', Dist.dist (g x) (g x') = a * Dist.dist x x') :
    (toGHPSpace X μ).scale a = toGHPSpace Y (μ.map g) :=
  sorry

/-- 3.7: scaling is Lipschitz in the space, with constant `max a 1`. -/
theorem GHPSpace.dist_scale_le {a : ℝ} (ha : 0 ≤ a) (p q : GHPSpace) :
    dist (p.scale a) (q.scale a) ≤ max a 1 * dist p q :=
  sorry

/-- 3.7: scaling is Lipschitz in the factor, with constant the diameter. -/
theorem GHPSpace.dist_scale_scale_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (p : GHPSpace) :
    dist (p.scale a) (p.scale b) ≤ |a - b| * diam (univ : Set p.out.1) :=
  sorry

end Layer3

/-! ## Layer 4: Polish structure -/

/-- 4.1: **Compactness criterion.** A set of classes whose carriers have uniformly bounded
diameters and uniformly bounded covering numbers is totally bounded. -/
theorem GHPSpace.totallyBounded {t : Set GHPSpace} {C : ℝ} {r : ℕ → ℝ} {N : ℕ → ℕ}
    (hr : Tendsto r atTop (𝓝 0))
    (hdiam : ∀ p : GHPSpace, p ∈ t → diam (univ : Set p.out.1) ≤ C)
    (hcov : ∀ (p : GHPSpace) (_ : p ∈ t) (n : ℕ), ∃ s : Finset p.out.1,
      s.card ≤ N n ∧ univ ⊆ ⋃ (x : p.out.1) (_ : x ∈ s), ball x (r n)) :
    TotallyBounded t :=
  sorry

/-- 4.1: forgetting the measure has compact preimages of compact sets. -/
theorem GHPSpace.isCompact_preimage_toGHSpace {A : Set GromovHausdorff.GHSpace}
    (hA : IsCompact A) : IsCompact (GHPSpace.toGHSpace ⁻¹' A) :=
  sorry

/-- 4.2: completeness. -/
theorem GHPSpace.completeSpace : CompleteSpace GHPSpace :=
  sorry

/-- 4.2 as an instance. Instance search does not find `CompleteSpace GHPSpace` without it. -/
instance : CompleteSpace GHPSpace :=
  GHPSpace.completeSpace

/-- 4.3: separability. -/
theorem GHPSpace.secondCountableTopology : SecondCountableTopology GHPSpace :=
  sorry

/-- 4.3 as an instance. Instance search finds neither `SecondCountableTopology GHPSpace` nor
`SeparableSpace GHPSpace` without it. -/
instance : SecondCountableTopology GHPSpace :=
  GHPSpace.secondCountableTopology

/-- 4.4: the space of classes is Polish. A check, not a target: instance search finds it from the
two instances above. -/
instance : PolishSpace GHPSpace :=
  inferInstance

/-! ## Layer 5: rooted spaces -/

section Layer5

variable {X : Type u} {Y : Type v} {Z : Type w}

/-- 5.1: the rooted distance: the infimum over metric couplings of the cross distance of the roots
plus the unrooted cost. -/
def rootedGHPEDist [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) (x₀ : X) (y₀ : Y) : ℝ≥0∞ :=
  ⨅ (f : X → Y → ℝ≥0∞) (hf : TauCeti.IsMetricCoupling f), f x₀ y₀ + ghpCost hf μ ν

/-- 5.1: the real rooted distance. -/
def rootedGHPDist [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) (x₀ : X) (y₀ : Y) : ℝ :=
  (rootedGHPEDist μ ν x₀ y₀).toReal

/-- 5.1: the rooted distance is symmetric, with the measures and roots swapped together. -/
theorem rootedGHPEDist_comm [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) (x₀ : X) (y₀ : Y) :
    rootedGHPEDist μ ν x₀ y₀ = rootedGHPEDist ν μ y₀ x₀ :=
  sorry

/-- 5.1: the rooted cost has a finite infimum for compact metric probability spaces. -/
theorem rootedGHPEDist_lt_top [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (x₀ : X) (y₀ : Y) :
    rootedGHPEDist μ ν x₀ y₀ < ⊤ :=
  sorry

/-- 5.1: on one carrier, the rooted distance is at most the distance of the roots plus the
Lévy–Prokhorov distance. -/
theorem rootedGHPEDist_le_edist_add [PseudoEMetricSpace X] [MeasurableSpace X]
    (μ ν : Measure X) (x₀ y₀ : X) :
    rootedGHPEDist μ ν x₀ y₀ ≤ edist x₀ y₀ + levyProkhorovEDist μ ν :=
  sorry

/-- 5.1: invariance: the rooted distance depends only on the classes of the two rooted spaces
under root-preserving measured isometries, which may change the universe. -/
theorem rootedGHPEDist_congr {X' : Type*} {Y' : Type*} [MetricSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace X'] [MeasurableSpace X'] [BorelSpace X'] [MetricSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] [MetricSpace Y'] [MeasurableSpace Y'] [BorelSpace Y']
    {μ : Measure X} {μ' : Measure X'} {ν : Measure Y} {ν' : Measure Y'} {x₀ : X} {x₀' : X'}
    {y₀ : Y} {y₀' : Y'} (hX : ∃ e : X ≃ᵢ X', MeasurePreserving e μ μ' ∧ e x₀ = x₀')
    (hY : ∃ e : Y ≃ᵢ Y', MeasurePreserving e ν ν' ∧ e y₀ = y₀') :
    rootedGHPEDist μ ν x₀ y₀ = rootedGHPEDist μ' ν' x₀' y₀' :=
  sorry

/-- 5.2: the rooted triangle inequality. -/
theorem rootedGHPEDist_triangle [PseudoEMetricSpace X] [MeasurableSpace X] [PseudoEMetricSpace Y]
    [MeasurableSpace Y] [OpensMeasurableSpace Y] [PseudoEMetricSpace Z] [MeasurableSpace Z]
    (μ : Measure X) (ν : Measure Y) (ρ : Measure Z) (x₀ : X) (y₀ : Y) (z₀ : Z) :
    rootedGHPEDist μ ρ x₀ z₀ ≤ rootedGHPEDist μ ν x₀ y₀ + rootedGHPEDist ν ρ y₀ z₀ :=
  sorry

/-- 5.2: rooted separation: distance zero exactly when a measure-preserving isometry of the whole
carriers sends root to root. -/
theorem rootedGHPEDist_eq_zero_iff [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    (μ : Measure X) (ν : Measure Y) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (x₀ : X) (y₀ : Y) :
    rootedGHPEDist μ ν x₀ y₀ = 0 ↔ ∃ e : X ≃ᵢ Y, MeasurePreserving e μ ν ∧ e x₀ = y₀ :=
  sorry

/-- 5.3: rooted representatives: a nonempty compact subset of `ℓ^∞(ℕ, ℝ)` with a root and a
probability measure. -/
abbrev RootedGHPRep : Type :=
  Σ K : NonemptyCompacts ℓ_infty_ℝ, K × ProbabilityMeasure K

/-- 5.3: rooted representatives are identified by root-preserving measured isometries. -/
instance RootedGHPRep.setoid : Setoid RootedGHPRep where
  r p q := ∃ e : p.1 ≃ᵢ q.1, MeasurePreserving e (p.2.2 : Measure p.1) (q.2.2 : Measure q.1) ∧
    e p.2.1 = q.2.1
  iseqv := ⟨fun _ ↦ ⟨IsometryEquiv.refl _, MeasurePreserving.id _, rfl⟩,
    fun ⟨e, he, hr⟩ ↦ ⟨e.symm, measurePreserving_isometryEquiv_symm e he, by rw [← hr]; simp⟩,
    fun ⟨e, he, hr⟩ ⟨e', he', hr'⟩ ↦ ⟨e.trans e', he'.comp he, by simp [hr, hr']⟩⟩

/-- 5.3: the space of rooted classes. -/
def RootedGHPSpace : Type :=
  Quotient RootedGHPRep.setoid

/-- 5.3: the rooted class of a compact metric probability space with a root (Borel, as for
`toGHPSpace`). -/
def toRootedGHPSpace (X : Type u) [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] (x₀ : X) (μ : ProbabilityMeasure X) : RootedGHPSpace :=
  Quotient.mk _ ⟨NonemptyCompacts.kuratowskiEmbedding X, kuratowskiMap X x₀, μ.map (kuratowskiMap X)⟩

/-- 5.3: the rooted distance between two classes, computed on their chosen representatives. -/
def RootedGHPSpace.dist (p q : RootedGHPSpace) : ℝ :=
  rootedGHPDist (p.out.2.2 : Measure p.out.1) (q.out.2.2 : Measure q.out.1) p.out.2.1 q.out.2.1

/-- 5.3: a rooted class is at rooted distance `0` from itself (5.1). -/
theorem RootedGHPSpace.dist_self (p : RootedGHPSpace) : RootedGHPSpace.dist p p = 0 :=
  sorry

/-- 5.3: the rooted distance of classes is symmetric (5.1). -/
theorem RootedGHPSpace.dist_comm (p q : RootedGHPSpace) :
    RootedGHPSpace.dist p q = RootedGHPSpace.dist q p :=
  sorry

/-- 5.3: the triangle inequality for rooted classes (5.2). -/
theorem RootedGHPSpace.dist_triangle (p q r : RootedGHPSpace) :
    RootedGHPSpace.dist p r ≤ RootedGHPSpace.dist p q + RootedGHPSpace.dist q r :=
  sorry

/-- 5.3: rooted classes at rooted distance `0` are equal (5.2). -/
theorem RootedGHPSpace.eq_of_dist_eq_zero {p q : RootedGHPSpace}
    (h : RootedGHPSpace.dist p q = 0) : p = q :=
  sorry

/-- 5.3: the rooted Gromov–Hausdorff–Prokhorov metric on rooted classes. -/
instance : MetricSpace RootedGHPSpace where
  dist := RootedGHPSpace.dist
  dist_self := RootedGHPSpace.dist_self
  dist_comm := RootedGHPSpace.dist_comm
  dist_triangle := RootedGHPSpace.dist_triangle
  eq_of_dist_eq_zero := RootedGHPSpace.eq_of_dist_eq_zero

/-- 5.3: the rooted distance of two classes is that of any representatives. -/
theorem dist_toRootedGHPSpace {X : Type u} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] {Y : Type v} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MeasurableSpace Y] [BorelSpace Y] (x₀ : X) (y₀ : Y) (μ : ProbabilityMeasure X)
    (ν : ProbabilityMeasure Y) :
    dist (toRootedGHPSpace X x₀ μ) (toRootedGHPSpace Y y₀ ν) =
      rootedGHPDist (μ : Measure X) (ν : Measure Y) x₀ y₀ :=
  sorry

/-- 5.3: forgetting the root. -/
def RootedGHPSpace.forgetRoot (p : RootedGHPSpace) : GHPSpace :=
  Quotient.mk _ ⟨p.out.1, p.out.2.2⟩

/-- 5.3: forgetting the root, computed on any presentation. -/
theorem RootedGHPSpace.forgetRoot_toRootedGHPSpace {X : Type u} [MetricSpace X] [CompactSpace X]
    [Nonempty X] [MeasurableSpace X] [BorelSpace X] (x₀ : X) (μ : ProbabilityMeasure X) :
    (toRootedGHPSpace X x₀ μ).forgetRoot = toGHPSpace X μ :=
  sorry

/-- 5.4: the rooted class with all distances multiplied by `|a|`, the root and the measure kept,
computed on the chosen representative by the scaling of `ℓ^∞(ℕ, ℝ)`. -/
def RootedGHPSpace.scale (a : ℝ) (p : RootedGHPSpace) : RootedGHPSpace :=
  Quotient.mk _ ⟨p.out.1.map (a • ·) (continuous_const_smul a),
    ⟨a • (p.out.2.1 : ℓ_infty_ℝ), mem_image_of_mem _ p.out.2.1.2⟩,
    p.out.2.2.map fun x ↦ ⟨a • (x : ℓ_infty_ℝ), mem_image_of_mem _ x.2⟩⟩

/-- 5.4: rooted scaling computed on any presentation, as `GHPSpace.scale_toGHPSpace`, the root
`x₀` being sent to `g x₀`. -/
theorem RootedGHPSpace.scale_toRootedGHPSpace {X : Type u} [MetricSpace X] [CompactSpace X]
    [Nonempty X] [MeasurableSpace X] [BorelSpace X] {Y : Type v} [MetricSpace Y] [CompactSpace Y]
    [Nonempty Y] [MeasurableSpace Y] [BorelSpace Y] (x₀ : X) (μ : ProbabilityMeasure X) {a : ℝ}
    (ha : 0 ≤ a) {g : X → Y} (hg : Function.Surjective g)
    (hgd : ∀ x x', Dist.dist (g x) (g x') = a * Dist.dist x x') :
    (toRootedGHPSpace X x₀ μ).scale a = toRootedGHPSpace Y (g x₀) (μ.map g) :=
  sorry

/-- 5.4: rooted scaling is Lipschitz in the space, with constant `max a 1`. -/
theorem RootedGHPSpace.dist_scale_le {a : ℝ} (ha : 0 ≤ a) (p q : RootedGHPSpace) :
    dist (p.scale a) (q.scale a) ≤ max a 1 * dist p q :=
  sorry

/-- 5.4: rooted scaling is Lipschitz in the factor, with constant `3/2` times the diameter. -/
theorem RootedGHPSpace.dist_scale_scale_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (p : RootedGHPSpace) :
    dist (p.scale a) (p.scale b) ≤ 3 / 2 * |a - b| * diam (univ : Set p.out.1) :=
  sorry

/-- 5.4: a correspondence containing the pair of roots, of distortion at most `2 η`, with a coupling
giving mass at most `ε` to its complement, bounds the rooted distance by `2 η + max η ε`. -/
theorem rootedGHPEDist_le_of_isCorrespondence {X Y : Type} [MetricSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [MeasurableSpace Y] [BorelSpace Y] {μ : Measure X}
    {ν : Measure Y} {x₀ : X} {y₀ : Y} {C : Set (X × Y)}
    (hC : TopologicalDataAnalysis.IsCorrespondence C) (hroot : (x₀, y₀) ∈ C) {η ε : ℝ≥0∞}
    (hη : TopologicalDataAnalysis.distortion C ≤ 2 * η) {π : Measure (X × Y)}
    (hπ : TauCeti.IsCoupling π μ ν) (hε : π Cᶜ ≤ ε) :
    rootedGHPEDist μ ν x₀ y₀ ≤ 2 * η + max η ε :=
  sorry

/-- 5.4: the rooted form of 3.3: a measurable map sending root to root, with distortion at most
`2 δ`, `r`-dense image and pushed measure within Lévy–Prokhorov distance `p` of `ν`, gives rooted
distance at most `3 δ + r + p` (the coupling of 3.3 puts the roots at cross distance `δ`). -/
theorem rootedGHPEDist_le_of_approx [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    [MetricSpace Y] [MeasurableSpace Y] [BorelSpace Y] {μ : Measure X} {ν : Measure Y}
    {x₀ : X} {y₀ : Y} {f : X → Y} (hf : Measurable f) (hroot : f x₀ = y₀) {δ r p : ℝ≥0∞}
    (hdis : ∀ x x', ENNReal.ofReal |dist x x' - dist (f x) (f x')| ≤ 2 * δ)
    (hdense : ∀ y, ∃ x, edist y (f x) ≤ r) (hprob : levyProkhorovEDist (μ.map f) ν ≤ p) :
    rootedGHPEDist μ ν x₀ y₀ ≤ 3 * δ + r + p :=
  sorry

/-- 5.4: the rooted form of 3.2: a common parameter of the two roots adds `η`. As in 3.2, the
route passes to the Kuratowski copies, which carry the roots along, applies
`rootedGHPEDist_le_of_isCorrespondence` there and transports back by `rootedGHPEDist_congr`. -/
theorem rootedGHPDist_le_of_denseRange [MetricSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {S : Type w} [MeasurableSpace S] (m : Measure S) [IsProbabilityMeasure m] {p : S → X}
    {q : S → Y} (hp : Measurable p) (hq : Measurable q) (hpd : DenseRange p)
    (hqd : DenseRange q) {η : ℝ}
    (hη : ∀ s t : S, |dist (p s) (p t) - dist (q s) (q t)| ≤ 2 * η)
    (s₀ : S) : rootedGHPDist (m.map p) (m.map q) (p s₀) (q s₀) ≤ 3 * η :=
  sorry

/-- 5.5: completeness of the rooted space. -/
theorem RootedGHPSpace.completeSpace : CompleteSpace RootedGHPSpace :=
  sorry

/-- 5.5 as an instance. Instance search does not find `CompleteSpace RootedGHPSpace` without
it. -/
instance : CompleteSpace RootedGHPSpace :=
  RootedGHPSpace.completeSpace

/-- 5.5: separability of the rooted space. -/
theorem RootedGHPSpace.secondCountableTopology : SecondCountableTopology RootedGHPSpace :=
  sorry

/-- 5.5 as an instance. Instance search does not find `SecondCountableTopology RootedGHPSpace`
without it. -/
instance : SecondCountableTopology RootedGHPSpace :=
  RootedGHPSpace.secondCountableTopology

/-- 5.5: the rooted space is Polish. A check, not a target: instance search finds it from the two
instances above. -/
instance : PolishSpace RootedGHPSpace :=
  inferInstance

/-- 5.5: forgetting root and measure has compact preimages of compact sets. -/
theorem RootedGHPSpace.isCompact_preimage_toGHSpace {A : Set GromovHausdorff.GHSpace}
    (hA : IsCompact A) :
    IsCompact ((fun p : RootedGHPSpace ↦ p.forgetRoot.toGHSpace) ⁻¹' A) :=
  sorry

/-- 5.5: uniform diameter and covering bounds on the carriers give relative compactness of the
rooted classes. -/
theorem RootedGHPSpace.isCompact_closure_of_covering {t : Set RootedGHPSpace} {C : ℝ}
    {r : ℕ → ℝ} {N : ℕ → ℕ} (hr : Tendsto r atTop (𝓝 0))
    (hdiam : ∀ p : RootedGHPSpace, p ∈ t → diam (univ : Set p.out.1) ≤ C)
    (hcov : ∀ (p : RootedGHPSpace) (_ : p ∈ t) (n : ℕ), ∃ s : Finset p.out.1,
      s.card ≤ N n ∧ univ ⊆ ⋃ (x : p.out.1) (_ : x ∈ s), ball x (r n)) :
    IsCompact (closure t) :=
  sorry

end Layer5

/-! ## Layer 6: comparisons -/

section Layer6

variable {X : Type u} {Y : Type v}

/-- 6.1: forgetting the measure is `1`-Lipschitz. -/
theorem GHPSpace.lipschitzWith_toGHSpace : LipschitzWith 1 GHPSpace.toGHSpace :=
  sorry

/-- 6.1: forgetting the root is `1`-Lipschitz. -/
theorem RootedGHPSpace.lipschitzWith_forgetRoot : LipschitzWith 1 RootedGHPSpace.forgetRoot :=
  sorry

/-- 6.2: a sanity check that the two distances share their metric couplings. The Gromov–Prokhorov
cost is the Lévy–Prokhorov term of the Gromov–Hausdorff–Prokhorov cost. -/
theorem gromovProkhorovEDist_le_ghpEDist [PseudoEMetricSpace X] [MeasurableSpace X]
    [PseudoEMetricSpace Y] [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) :
    TauCeti.gromovProkhorovEDist μ ν ≤ ghpEDist μ ν :=
  sorry

/-- 6.2: convergence of whole-carrier classes implies Gromov–Prokhorov convergence. -/
theorem tendsto_gromovProkhorovEDist_of_tendsto_toGHPSpace {X : ℕ → Type u}
    [∀ n : ℕ, MetricSpace (X n)] [∀ n : ℕ, CompactSpace (X n)] [∀ n : ℕ, Nonempty (X n)]
    [∀ n : ℕ, MeasurableSpace (X n)] [∀ n : ℕ, BorelSpace (X n)]
    {Y : Type v} [MetricSpace Y] [CompactSpace Y] [Nonempty Y] [MeasurableSpace Y] [BorelSpace Y]
    (μ : ∀ n : ℕ, ProbabilityMeasure (X n)) (ν : ProbabilityMeasure Y)
    (h : Tendsto (fun n : ℕ ↦ toGHPSpace (X n) (μ n)) atTop (𝓝 (toGHPSpace Y ν))) :
    Tendsto (fun n : ℕ ↦ TauCeti.gromovProkhorovEDist (μ n : Measure (X n)) (ν : Measure Y))
      atTop (𝓝 (0 : ℝ≥0∞)) :=
  sorry

/-- 6.3: the common-ambient condition of OptimalTransport §15.6, written out for compact
carriers. The embedded supports converge in Hausdorff distance and the pushed measures converge
weakly. -/
def TendstoMeasuredGHOnSupports {X : ℕ → Type u} [∀ n : ℕ, MetricSpace (X n)]
    [∀ n : ℕ, CompactSpace (X n)] [∀ n : ℕ, MeasurableSpace (X n)] [∀ n : ℕ, BorelSpace (X n)]
    {Y : Type u} [MetricSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    (μ : ∀ n : ℕ, ProbabilityMeasure (X n)) (ν : ProbabilityMeasure Y) : Prop :=
  ∃ (W : Type u) (_ : MetricSpace W) (_ : MeasurableSpace W) (_ : BorelSpace W)
    (φ : ∀ n : ℕ, X n → W) (ψ : Y → W), (∀ n : ℕ, Isometry (φ n)) ∧ Isometry ψ ∧
    Tendsto (fun n : ℕ ↦ hausdorffDist (φ n '' (μ n : Measure (X n)).support)
      (ψ '' (ν : Measure Y).support)) atTop (𝓝 (0 : ℝ)) ∧
    Tendsto (fun n : ℕ ↦ (μ n).map (φ n)) atTop (𝓝 (ν.map ψ))

/-- 6.3: for measures of full support, convergence of classes agrees with measured
Gromov–Hausdorff convergence on the support quotient. -/
theorem tendsto_toGHPSpace_iff_of_support_eq_univ {X : ℕ → Type u} [∀ n : ℕ, MetricSpace (X n)]
    [∀ n : ℕ, CompactSpace (X n)] [∀ n : ℕ, Nonempty (X n)] [∀ n : ℕ, MeasurableSpace (X n)]
    [∀ n : ℕ, BorelSpace (X n)] {Y : Type u} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MeasurableSpace Y] [BorelSpace Y] (μ : ∀ n : ℕ, ProbabilityMeasure (X n))
    (ν : ProbabilityMeasure Y) (hμ : ∀ n : ℕ, (μ n : Measure (X n)).support = univ)
    (hν : (ν : Measure Y).support = univ) :
    Tendsto (fun n : ℕ ↦ toGHPSpace (X n) (μ n)) atTop (𝓝 (toGHPSpace Y ν)) ↔
      TendstoMeasuredGHOnSupports μ ν :=
  sorry

/-- 6.3: convergence of whole-carrier classes need not give convergence of the supports.
A sequence of measures on a two-point carrier can lose one point of support at the limit. -/
theorem exists_tendsto_toGHPSpace_not_tendstoMeasuredGHOnSupports :
    ∃ (X : Type) (_ : MetricSpace X) (_ : CompactSpace X) (_ : Nonempty X)
      (_ : MeasurableSpace X) (_ : BorelSpace X) (μ : ℕ → ProbabilityMeasure X)
      (ν : ProbabilityMeasure X),
      Tendsto (fun n : ℕ ↦ toGHPSpace X (μ n)) atTop (𝓝 (toGHPSpace X ν)) ∧
      ¬ TendstoMeasuredGHOnSupports (X := fun _ : ℕ ↦ X) μ ν :=
  sorry

/-- 6.3: convergence on the support quotient need not give convergence to the prescribed
whole-carrier class. Dirac masses at the endpoint and midpoint of an interval give an example. -/
theorem exists_tendstoMeasuredGHOnSupports_not_tendsto_toGHPSpace :
    ∃ (X : Type) (_ : MetricSpace X) (_ : CompactSpace X) (_ : Nonempty X)
      (_ : MeasurableSpace X) (_ : BorelSpace X) (μ : ℕ → ProbabilityMeasure X)
      (ν : ProbabilityMeasure X),
      TendstoMeasuredGHOnSupports (X := fun _ : ℕ ↦ X) μ ν ∧
      ¬ Tendsto (fun n : ℕ ↦ toGHPSpace X (μ n)) atTop (𝓝 (toGHPSpace X ν)) :=
  sorry

/-- 6.3: along a convergent sequence realized as in 3.6, every point of the limit support is a
limit of points of the supports. The carriers `X n` are compact, so that each support carries
its measure and is nonempty. -/
theorem tendsto_infDist_support {X : ℕ → Type u} [∀ n, MetricSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, MeasurableSpace (X n)] [∀ n, BorelSpace (X n)]
    {Y W : Type u} [MetricSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] [MetricSpace W] [MeasurableSpace W] [BorelSpace W]
    (μ : ∀ n, ProbabilityMeasure (X n)) (ν : ProbabilityMeasure Y) {φ : ∀ n, X n → W}
    {ψ : Y → W} (hφ : ∀ n, Isometry (φ n)) (hψ : Isometry ψ)
    (hlim : Tendsto (fun n ↦ (μ n).map (φ n)) atTop (𝓝 (ν.map ψ))) {y : Y}
    (hy : y ∈ (ν : Measure Y).support) :
    Tendsto (fun n ↦ infDist (ψ y) (φ n '' (μ n : Measure (X n)).support)) atTop (𝓝 0) :=
  sorry

end Layer6

/-! ## Layer 7: measurability and random spaces -/

section Layer7

variable {X : Type u}

/-- 7.1: the Borel σ-algebra of the class space. Instance search finds no `MeasurableSpace
GHPSpace` without it. -/
instance : MeasurableSpace GHPSpace :=
  borel GHPSpace

/-- 7.1: that σ-algebra is the Borel one, by definition. -/
instance : BorelSpace GHPSpace :=
  ⟨rfl⟩

/-- 7.1: the Borel σ-algebra of the rooted class space. -/
instance : MeasurableSpace RootedGHPSpace :=
  borel RootedGHPSpace

/-- 7.1: that σ-algebra is the Borel one, by definition. -/
instance : BorelSpace RootedGHPSpace :=
  ⟨rfl⟩

/-- 7.1: on a fixed carrier, the class depends continuously on the measure; more generally so does
the class of the image of a measure under a fixed continuous map. -/
theorem continuous_toGHPSpace_map [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] {S : Type v} [TopologicalSpace S] [MeasurableSpace S]
    [OpensMeasurableSpace S] {f : S → X} (hf : Continuous f) :
    Continuous fun m : ProbabilityMeasure S ↦ toGHPSpace X (m.map f) :=
  sorry

/-- 7.1: on a fixed carrier, the rooted class depends continuously on the root and the measure. -/
theorem continuous_toRootedGHPSpace [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] :
    Continuous fun z : X × ProbabilityMeasure X ↦ toRootedGHPSpace X z.1 z.2 :=
  sorry

/-- 7.2: a family of laws of random classes is tight exactly when the laws of the underlying
compact metric spaces are tight. -/
theorem GHPSpace.isTightMeasureSet_iff {m : MeasurableSpace GromovHausdorff.GHSpace}
    [@BorelSpace GromovHausdorff.GHSpace _ m] (S : Set (Measure GHPSpace)) :
    IsTightMeasureSet S ↔
      IsTightMeasureSet ((fun P : Measure GHPSpace ↦ @Measure.map _ _ _ m GHPSpace.toGHSpace P)
        '' S) :=
  sorry

/-- 7.2: tightness of a family of measures on rooted classes is equivalent to tightness of the
pushed measures after forgetting both root and measure. -/
theorem RootedGHPSpace.isTightMeasureSet_iff {m : MeasurableSpace GromovHausdorff.GHSpace}
    [@BorelSpace GromovHausdorff.GHSpace _ m] (S : Set (Measure RootedGHPSpace)) :
    IsTightMeasureSet S ↔
      IsTightMeasureSet
        ((fun P : Measure RootedGHPSpace ↦
          @Measure.map _ _ _ m (GHPSpace.toGHSpace ∘ RootedGHPSpace.forgetRoot) P) '' S) :=
  sorry

/-- 7.3: the matrix of distances between `k` points. -/
def distanceMatrix {E : Type*} [PseudoMetricSpace E] (k : ℕ) (x : Fin k → E) :
    Fin k → Fin k → ℝ :=
  fun i j : Fin k ↦ dist (x i) (x j)

/-- 7.3: the law of the distance matrix of `k` independent points sampled from the measure,
computed on the chosen representative. -/
def GHPSpace.sampledDistanceLaw (k : ℕ) (p : GHPSpace) :
    ProbabilityMeasure (Fin k → Fin k → ℝ) :=
  (ProbabilityMeasure.pi fun _ : Fin k ↦ p.out.2).map (distanceMatrix k)

/-- 7.3: the sampled distance law of a class is that of any representative. -/
theorem GHPSpace.sampledDistanceLaw_toGHPSpace [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] (μ : ProbabilityMeasure X) (k : ℕ) :
    GHPSpace.sampledDistanceLaw k (toGHPSpace X μ) =
      (ProbabilityMeasure.pi fun _ : Fin k ↦ μ).map (distanceMatrix k) :=
  sorry

/-- 7.3: the sampled distance laws are continuous on the class space. -/
theorem GHPSpace.continuous_sampledDistanceLaw (k : ℕ) :
    Continuous (GHPSpace.sampledDistanceLaw k) :=
  sorry

/-- 7.3: for random classes converging in law, the annealed laws of the sampled distance matrices
converge. -/
theorem GHPSpace.tendsto_integral_sampledDistanceLaw (k : ℕ) {P : ℕ → ProbabilityMeasure GHPSpace}
    {P₀ : ProbabilityMeasure GHPSpace} (hP : Tendsto P atTop (𝓝 P₀))
    (g : (Fin k → Fin k → ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ p : GHPSpace,
        (∫ M : Fin k → Fin k → ℝ, g M ∂(GHPSpace.sampledDistanceLaw k p : Measure _))
        ∂(P n : Measure GHPSpace)) atTop
      (𝓝 (∫ p : GHPSpace,
        (∫ M : Fin k → Fin k → ℝ, g M ∂(GHPSpace.sampledDistanceLaw k p : Measure _))
        ∂(P₀ : Measure GHPSpace))) :=
  sorry

end Layer7

end TauCetiRoadmap.GromovHausdorffProkhorov
