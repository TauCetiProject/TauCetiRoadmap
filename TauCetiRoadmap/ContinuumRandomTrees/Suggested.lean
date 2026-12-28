import Mathlib
import TauCeti.Topology.MetricSpace.Length
import TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested
import TauCetiRoadmap.GromovHausdorffProkhorov.Suggested

/-!
# Real trees and the Brownian continuum random tree: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, with `sorry` for the targets and real
bodies for the definitions. The README's remaining targets, API lists and Checks are not restated.

Conventions (README). Coding functions are elements of `C(I, ℝ)`, `I = [0, 1]`; `T_g` is the
separation quotient of `[0, 1]` for `d_g`, rooted at the class of `0`, with the image of Lebesgue
measure. A plane tree with distances multiplied by `a` is the separation quotient of its vertices
for `|a|` times the graph distance, rooted at `[]`, with the uniform measure. Classes live in
GromovHausdorffProkhorov's `RootedGHPSpace`. The CRT is `T_{2e}`, `e` the normalized excursion.

Suppliers used by the statements: BienaymeGaltonWatsonTrees (including its `commonPrefixLength`)
and GromovHausdorffProkhorov (including `RootedGHPSpace.scale`) (their `Suggested.lean` files,
imported), PopulationDynamics `offspringMean` (through
BienaymeGaltonWatsonTrees), Tau Ceti `TauCeti.IsGeodesicSpace`, and Mathlib (`Path`, `Isometry`,
`Metric.gromovProduct`, `SeparationQuotient`, `GromovHausdorff.ghDist`, `ContinuousMap`, `Measure.uniformOfFinset`,
`IsGaussianProcess` with `IsGaussianProcess.isProbabilityMeasure`, `covariance`, `gaussianPDFReal`,
`Measure.pi`, `cond`, `variance` with `memLp_two_of_variance_ne_zero`).

Proved declarations: `isPartialOrder_isAncestor`, `fourPointCondition_iff_gromovProduct`,
`codingDist_self`, `codingDist_comm`, `dist_codedTreeProj`, `dist_scaledVertex`,
`compactSpace_codedTree`, `lipschitzWith_codedTreeClass`,
`measurable_codedTreeClass`, `nil_mem_vertices`, `isProbabilityMeasure_uniformOfFinset_univ`,
`IsBrownianBridge.ae_subsingleton_argmin`,
`isRealTree_codedTree_two_smul_vervaat` and
the checks `IsBrownianBridge.isProbabilityMeasure` and
`memLp_of_variance_pos`, which show that the statements need no separate probability or
second-moment hypothesis. Every other theorem is a target.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set Metric
open scoped ENNReal NNReal BoundedContinuousFunction unitInterval

namespace TauCetiRoadmap.ContinuumRandomTrees

open TauCetiRoadmap.PopulationDynamics TauCetiRoadmap.BienaymeGaltonWatsonTrees
  TauCetiRoadmap.GromovHausdorffProkhorov

/-! ## Layer 1: real trees -/

section RealTrees

variable {T : Type*} [MetricSpace T]

/-- 1.1: **real trees** (Le Gall, Definition 2.1, without compactness): a nonempty metric space in
which any two points `a, b` are joined by a unique isometry `f : [0, d(a, b)] → T` from `a` to `b`,
and every injective path from `a` to `b` has the range of that isometry. -/
structure IsRealTree (T : Type*) [MetricSpace T] : Prop where
  nonempty : Nonempty T
  existsUnique_isometry (a b : T) :
    ∃! f : Icc (0 : ℝ) (dist a b) → T, Isometry f ∧ f ⟨0, left_mem_Icc.2 dist_nonneg⟩ = a ∧
      f ⟨dist a b, right_mem_Icc.2 dist_nonneg⟩ = b
  range_eq_of_injective (a b : T) (q : Path a b) (hq : Function.Injective q)
    (f : Icc (0 : ℝ) (dist a b) → T) (hf : Isometry f)
    (hf0 : f ⟨0, left_mem_Icc.2 dist_nonneg⟩ = a)
    (hf1 : f ⟨dist a b, right_mem_Icc.2 dist_nonneg⟩ = b) : range q = range f

/-- 1.1: the points between `a` and `b`; in a real tree, the segment `[[a, b]]`. -/
def treeSegment (a b : T) : Set T :=
  {x | dist a x + dist x b = dist a b}

/-- 1.1: in a real tree the range of the isometry from `a` to `b` is `treeSegment a b`. -/
theorem IsRealTree.range_eq_treeSegment (hT : IsRealTree T) {a b : T}
    {f : Icc (0 : ℝ) (dist a b) → T} (hf : Isometry f)
    (hf0 : f ⟨0, left_mem_Icc.2 dist_nonneg⟩ = a)
    (hf1 : f ⟨dist a b, right_mem_Icc.2 dist_nonneg⟩ = b) :
    range f = treeSegment a b :=
  sorry

/-- 1.2: `a` is an ancestor of `b` in the tree rooted at `ρ`: `a ∈ [[ρ, b]]`. -/
def IsAncestor (ρ a b : T) : Prop :=
  a ∈ treeSegment ρ b

/-- 1.2: the ancestor relation based at `ρ` is a partial order in any metric space. -/
theorem isPartialOrder_isAncestor (ρ : T) : IsPartialOrder T (IsAncestor ρ) where
  refl (a : T) := by
    change dist ρ a + dist a a = dist ρ a
    rw [dist_self, add_zero]
  trans (a b c : T) (hab : IsAncestor ρ a b) (hbc : IsAncestor ρ b c) := by
    change dist ρ a + dist a b = dist ρ b at hab
    change dist ρ b + dist b c = dist ρ c at hbc
    change dist ρ a + dist a c = dist ρ c
    linarith [dist_triangle ρ a c, dist_triangle a b c]
  antisymm {a b : T} (hab : IsAncestor ρ a b) (hba : IsAncestor ρ b a) := by
    change dist ρ a + dist a b = dist ρ b at hab
    change dist ρ b + dist b a = dist ρ a at hba
    rw [dist_comm b a] at hba
    exact eq_of_dist_eq_zero (by linarith)

/-- 1.2: most recent common ancestors: `[[ρ, a]] ∩ [[ρ, b]] = [[ρ, c]]` for a unique `c`. -/
theorem IsRealTree.existsUnique_treeSegment_inter (hT : IsRealTree T) (ρ a b : T) :
    ∃! c : T, treeSegment ρ a ∩ treeSegment ρ b = treeSegment ρ c :=
  sorry

/-- 1.3: the four-point condition (`0`-hyperbolicity). -/
def FourPointCondition (T : Type*) [MetricSpace T] : Prop :=
  ∀ x y z w : T, dist x y + dist z w ≤ max (dist x z + dist y w) (dist x w + dist y z)

/-- 1.3: the four-point condition in terms of Mathlib's Gromov product
`(u | v)_x = Metric.gromovProduct x u v`: for all `x, y, z, w`,
`(z | w)_x ≥ min ((y | z)_x, (y | w)_x)`. -/
theorem fourPointCondition_iff_gromovProduct :
    FourPointCondition T ↔ ∀ x y z w : T,
      min (Metric.gromovProduct x y z) (Metric.gromovProduct x y w) ≤
        Metric.gromovProduct x z w := by
  refine forall₄_congr fun x y z w ↦ ?_
  simp only [Metric.gromovProduct_eq, min_le_iff, le_max_iff]
  constructor
  · rintro (h | h)
    · right; linarith
    · left; linarith
  · rintro (h | h)
    · right; linarith
    · left; linarith

/-- 1.3: real trees satisfy the four-point condition. -/
theorem IsRealTree.fourPointCondition (hT : IsRealTree T) : FourPointCondition T :=
  sorry

/-- 1.3: **a nonempty geodesic metric space (Tau Ceti's `IsGeodesicSpace`) is a real tree exactly
when it satisfies the four-point condition.** -/
theorem isRealTree_iff_fourPointCondition [Nonempty T] [TauCeti.IsGeodesicSpace T] :
    IsRealTree T ↔ FourPointCondition T :=
  sorry

/-- 1.4: `S` is a segment from `x` to `y` in the sense of FreeGroupsAndLimitGroups 9.2 at
`Λ = ℝ`: the image of an isometry from `[0, d(x, y)]` sending `0` to `x` and `d(x, y)` to `y`. -/
def IsSegment (x y : T) (S : Set T) : Prop :=
  ∃ f : Icc (0 : ℝ) (dist x y) → T, Isometry f ∧ f ⟨0, left_mem_Icc.2 dist_nonneg⟩ = x ∧
    f ⟨dist x y, right_mem_Icc.2 dist_nonneg⟩ = y ∧ range f = S

/-- 1.4: **bridge with FreeGroupsAndLimitGroups 9.2**: a nonempty metric space is a real tree
exactly when, with `Λ = ℝ`, it is geodesic and satisfies the axioms (T2) and (T3) of a `Λ`-tree. -/
theorem isRealTree_iff_lambdaTree_axioms [Nonempty T] :
    IsRealTree T ↔ (∀ x y : T, ∃ S, IsSegment x y S) ∧
      (∀ (x y z : T) (S S' : Set T), IsSegment x y S → IsSegment y z S' → S ∩ S' = {y} →
        IsSegment x z (S ∪ S')) ∧
      (∀ (x y z : T) (S S' : Set T), IsSegment x y S → IsSegment x z S' →
        ∃ w, IsSegment x w (S ∩ S')) :=
  sorry

/-- 1.5: compact real trees form a closed subset of Mathlib's Gromov–Hausdorff space. -/
theorem isClosed_setOf_isRealTree_ghSpace :
    IsClosed {p : GromovHausdorff.GHSpace | IsRealTree p.Rep} :=
  sorry

/-- 1.5: rooted compact real trees with a probability measure form a closed subset of the rooted
Gromov–Hausdorff–Prokhorov space. -/
theorem isClosed_setOf_isRealTree_rootedGHPSpace :
    IsClosed {p : RootedGHPSpace | IsRealTree p.out.1} :=
  sorry

end RealTrees

/-! ## Layer 2: trees coded by continuous functions -/

section Coding

/-- 2.1: `m_g(s, t)`, the minimum of `g` between `s` and `t`. -/
def codingMin (g : C(I, ℝ)) (s t : I) : ℝ :=
  sInf (g '' Icc (min s t) (max s t))

/-- 2.1: `d_g(s, t) = g s + g t - 2 m_g(s, t)`. -/
def codingDist (g : C(I, ℝ)) (s t : I) : ℝ :=
  g s + g t - 2 * codingMin g s t

/-- 2.1: `d_g(s, s) = 0`, since the minimum of `g` on `[s, s]` is `g s`. -/
theorem codingDist_self (g : C(I, ℝ)) (s : I) : codingDist g s s = 0 := by
  simp [codingDist, codingMin]; ring

/-- 2.1: `d_g` is symmetric. Proved here: `[s ∧ t, s ∨ t]` does not depend on the order of `s`
and `t`. -/
theorem codingDist_comm (g : C(I, ℝ)) (s t : I) : codingDist g s t = codingDist g t s := by
  simp only [codingDist, codingMin, min_comm, max_comm]
  ring

/-- 2.1: the triangle inequality for `d_g` (Le Gall, §2.2, p. 272). -/
theorem codingDist_triangle (g : C(I, ℝ)) (s t u : I) :
    codingDist g s u ≤ codingDist g s t + codingDist g t u :=
  sorry

/-- 2.1: `[0, 1]` with the pseudometric `d_g` (a type synonym). -/
def CodingPseudo (_g : C(I, ℝ)) : Type :=
  I

instance (g : C(I, ℝ)) : PseudoMetricSpace (CodingPseudo g) where
  dist s t := codingDist g s t
  dist_self := codingDist_self g
  dist_comm := codingDist_comm g
  dist_triangle := codingDist_triangle g

/-- 2.1: **the tree `T_g` coded by `g`**: the separation quotient of `([0, 1], d_g)`. -/
def CodedTree (g : C(I, ℝ)) : Type :=
  SeparationQuotient (CodingPseudo g)

instance (g : C(I, ℝ)) : MetricSpace (CodedTree g) :=
  inferInstanceAs (MetricSpace (SeparationQuotient (CodingPseudo g)))

/-- 2.1: the canonical projection `p_g : [0, 1] → T_g`. -/
def CodedTree.proj (g : C(I, ℝ)) (s : I) : CodedTree g :=
  SeparationQuotient.mk (show CodingPseudo g from s)

/-- 2.1: the root `p_g(0)`. -/
def CodedTree.root (g : C(I, ℝ)) : CodedTree g :=
  CodedTree.proj g 0

instance (g : C(I, ℝ)) : Nonempty (CodedTree g) :=
  ⟨CodedTree.root g⟩

/-- 2.1: the projection is continuous (for the usual topology of `[0, 1]`). -/
theorem continuous_codedTreeProj (g : C(I, ℝ)) : Continuous (CodedTree.proj g) :=
  sorry

/-- 2.1: `T_g` is compact, as a continuous image of `[0, 1]`. Instance search does not find it:
`CodingPseudo g` carries the topology of `d_g`, not that of `[0, 1]`. -/
theorem compactSpace_codedTree (g : C(I, ℝ)) : CompactSpace (CodedTree g) :=
  Function.Surjective.compactSpace (continuous_codedTreeProj g)
    (SeparationQuotient.surjective_mk (X := CodingPseudo g))

instance (g : C(I, ℝ)) : CompactSpace (CodedTree g) :=
  compactSpace_codedTree g

instance (g : C(I, ℝ)) : MeasurableSpace (CodedTree g) :=
  borel _

instance (g : C(I, ℝ)) : BorelSpace (CodedTree g) :=
  ⟨rfl⟩

/-- 2.1: the mass measure: the image of Lebesgue measure on `[0, 1]` under `p_g`. -/
def CodedTree.mass (g : C(I, ℝ)) : ProbabilityMeasure (CodedTree g) :=
  ⟨(volume : Measure I).map (CodedTree.proj g),
    inferInstance⟩

/-- 2.1: the rooted class `(T_g, d_g, p_g(0), mass)` in `RootedGHPSpace`. -/
def codedTreeClass (g : C(I, ℝ)) : RootedGHPSpace :=
  toRootedGHPSpace (CodedTree g) (CodedTree.root g) (CodedTree.mass g)

/-- 2.1: distances in `T_g` are read from `g`, by definition. A check, not a target. -/
theorem dist_codedTreeProj (g : C(I, ℝ)) (s t : I) :
    dist (CodedTree.proj g s) (CodedTree.proj g t) = codingDist g s t :=
  rfl

/-- 2.2: **`T_g` is a real tree** (Le Gall, Theorem 2.2), for `g ≥ 0` with `g 0 = g 1 = 0`. The
hypotheses are those of Le Gall's theorem and of the README's route; the conclusion holds for every
continuous `g`. -/
theorem isRealTree_codedTree {g : C(I, ℝ)} (h0 : g 0 = 0) (h1 : g 1 = 0)
    (hnn : ∀ s : I, 0 ≤ g s) : IsRealTree (CodedTree g) :=
  sorry

/-- 2.2: the height of `p_g(s)` above the root is `g s`. -/
theorem dist_root_codedTreeProj {g : C(I, ℝ)} (h0 : g 0 = 0) (hnn : ∀ s, 0 ≤ g s) (s : I) :
    dist (CodedTree.root g) (CodedTree.proj g s) = g s :=
  sorry

/-- 2.3: **the Gromov–Hausdorff bound** (Le Gall, Lemma 2.4). -/
theorem ghDist_codedTree_le (g h : C(I, ℝ)) :
    GromovHausdorff.ghDist (CodedTree g) (CodedTree h) ≤ 2 * ‖g - h‖ :=
  sorry

/-- 2.3: **the rooted Gromov–Hausdorff–Prokhorov bound** from the common parametrization by
`[0, 1]` with Lebesgue measure. For excursions of duration one this is Abraham–Delmas–Hoscheit, (8). -/
theorem dist_codedTreeClass_le (g h : C(I, ℝ)) :
    dist (codedTreeClass g) (codedTreeClass h) ≤ 6 * ‖g - h‖ :=
  sorry

/-- 2.4: the coding map into the rooted class space is `6`-Lipschitz, by the bound of 2.3. -/
theorem lipschitzWith_codedTreeClass : LipschitzWith 6 codedTreeClass :=
  LipschitzWith.of_dist_le_mul fun (g h : C(I, ℝ)) ↦ by
    simpa only [NNReal.coe_ofNat, dist_eq_norm] using dist_codedTreeClass_le g h

/-- 2.4: hence it is Borel measurable. -/
theorem measurable_codedTreeClass : Measurable codedTreeClass :=
  lipschitzWith_codedTreeClass.continuous.measurable

/-- 2.4: multiplying the coding function by `a ≥ 0` scales the rooted class by `a`
(GromovHausdorffProkhorov's `RootedGHPSpace.scale_toRootedGHPSpace`, applied to the map
`p_g(s) ↦ p_{a g}(s)`); at `a = 0` both sides are the one-point class. -/
theorem codedTreeClass_smul {a : ℝ} (ha : 0 ≤ a) (g : C(I, ℝ)) :
    codedTreeClass (a • g) = (codedTreeClass g).scale a :=
  sorry

/-- 2.4: multiplying the coding function by `a ≥ 0` scales the unrooted class by `a`. -/
theorem forgetRoot_codedTreeClass_smul {a : ℝ} (ha : 0 ≤ a) (g : C(I, ℝ)) :
    (codedTreeClass (a • g)).forgetRoot = (codedTreeClass g).forgetRoot.scale a :=
  sorry

end Coding

/-! ## Layer 3: plane trees as coded trees -/

section PlaneTrees

/-- 3.1: the graph distance between the vertices with Ulam–Harris addresses `u` and `v`:
`|u| + |v| - 2 |u ∧ v|`, with `u ∧ v` the longest common prefix (the most recent common
ancestor), whose length is BienaymeGaltonWatsonTrees 2.3's `commonPrefixLength`. -/
def addressDist (u v : List ℕ) : ℕ :=
  u.length + v.length - 2 * commonPrefixLength u v

/-- 3.1: a vertex is at graph distance `0` from itself. -/
theorem addressDist_self (u : List ℕ) : addressDist u u = 0 :=
  sorry

/-- 3.1: the graph distance is symmetric. -/
theorem addressDist_comm (u v : List ℕ) : addressDist u v = addressDist v u :=
  sorry

/-- 3.1: the triangle inequality for the graph distance on words. -/
theorem addressDist_triangle (u v w : List ℕ) :
    addressDist u w ≤ addressDist u v + addressDist v w :=
  sorry

/-- 3.1: the vertices of a plane tree, as Ulam–Harris addresses. -/
abbrev TreeVertex (t : PlaneTree) : Type :=
  {u : List ℕ // u ∈ t.vertices}

/-- 3.1: the root `[]` is a vertex of every plane tree. Proved here: `vertices` lists the root
first. -/
theorem nil_mem_vertices (t : PlaneTree) : [] ∈ t.vertices := by
  cases t
  simp [PlaneTree.vertices]

instance (t : PlaneTree) : Nonempty (TreeVertex t) :=
  ⟨⟨[], nil_mem_vertices t⟩⟩

instance (t : PlaneTree) : MeasurableSpace (TreeVertex t) :=
  ⊤

/-- 3.1: the uniform measure on the vertices is a probability measure (proved here). Mathlib's
`Measure.uniformOfFinset` has no probability instance, so instance search does not find it. -/
theorem isProbabilityMeasure_uniformOfFinset_univ (t : PlaneTree) :
    IsProbabilityMeasure (Measure.uniformOfFinset (Finset.univ : Finset (TreeVertex t))) :=
  ⟨by rw [Measure.uniformOfFinset_apply]; simp [ENNReal.div_self]⟩

/-- 3.1: the vertices with `|a|` times the graph distance (a type synonym). -/
def ScaledVertexPseudo (t : PlaneTree) (_a : ℝ) : Type :=
  TreeVertex t

instance (t : PlaneTree) (a : ℝ) : Finite (ScaledVertexPseudo t a) :=
  inferInstanceAs (Finite (TreeVertex t))

instance (t : PlaneTree) (a : ℝ) : PseudoMetricSpace (ScaledVertexPseudo t a) where
  dist u v := |a| * addressDist (show TreeVertex t from u).1 (show TreeVertex t from v).1
  dist_self u := by simp [addressDist_self]
  dist_comm u v := by simp only [addressDist_comm]
  dist_triangle u v w := by
    show |a| * (addressDist _ _ : ℝ) ≤ |a| * (addressDist _ _ : ℝ) + |a| * (addressDist _ _ : ℝ)
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast addressDist_triangle _ _ _) (abs_nonneg a)

/-- 3.1: **the plane tree `t` with distances multiplied by `a`**: its vertices with `|a|` times
the graph distance; a single point when `a = 0`. -/
def scaledTree (t : PlaneTree) (a : ℝ) : Type :=
  SeparationQuotient (ScaledVertexPseudo t a)

instance (t : PlaneTree) (a : ℝ) : MetricSpace (scaledTree t a) :=
  inferInstanceAs (MetricSpace (SeparationQuotient (ScaledVertexPseudo t a)))

/-- 3.1: the vertex `u` as a point of the scaled tree. -/
def scaledVertex (t : PlaneTree) (a : ℝ) (u : TreeVertex t) : scaledTree t a :=
  SeparationQuotient.mk (show ScaledVertexPseudo t a from u)

/-- 3.1: the root `[]`. -/
def scaledRoot (t : PlaneTree) (a : ℝ) : scaledTree t a :=
  scaledVertex t a ⟨[], nil_mem_vertices t⟩

instance (t : PlaneTree) (a : ℝ) : Nonempty (scaledTree t a) :=
  ⟨scaledRoot t a⟩

instance (t : PlaneTree) (a : ℝ) : Finite (scaledTree t a) :=
  Finite.of_surjective (fun u : ScaledVertexPseudo t a ↦ SeparationQuotient.mk u)
    SeparationQuotient.surjective_mk

instance (t : PlaneTree) (a : ℝ) : CompactSpace (scaledTree t a) :=
  Finite.compactSpace

instance (t : PlaneTree) (a : ℝ) : MeasurableSpace (scaledTree t a) :=
  borel _

instance (t : PlaneTree) (a : ℝ) : BorelSpace (scaledTree t a) :=
  ⟨rfl⟩

/-- 3.1: the uniform probability measure on the vertices. -/
def uniformVertex (t : PlaneTree) (a : ℝ) : ProbabilityMeasure (scaledTree t a) :=
  haveI := isProbabilityMeasure_uniformOfFinset_univ t
  ⟨(Measure.uniformOfFinset Finset.univ).map (scaledVertex t a), inferInstance⟩

/-- 3.1: the rooted class of `(t, a · d_gr, [], uniform)`. -/
def scaledTreeClass (t : PlaneTree) (a : ℝ) : RootedGHPSpace :=
  toRootedGHPSpace (scaledTree t a) (scaledRoot t a) (uniformVertex t a)

/-- 3.1: distances in the scaled tree are `|a|` times graph distances, by definition. A check, not a
target. -/
theorem dist_scaledVertex (t : PlaneTree) (a : ℝ) (u v : TreeVertex t) :
    dist (scaledVertex t a u) (scaledVertex t a v) = |a| * addressDist u.1 v.1 :=
  rfl

/-- 3.2: **the discrete tree against the tree coded by its contour**: with distances multiplied by
`a ≥ 0`, the uniform measure on the `n` vertices and the mass measure of `T_{a C}`, the rooted
distance is at most `2 a + 1 / n`. -/
theorem dist_scaledTreeClass_codedTreeClass_le (t : PlaneTree) {a : ℝ} (ha : 0 ≤ a) :
    dist (scaledTreeClass t a) (codedTreeClass (a • t.contourFunction)) ≤
      2 * a + 1 / t.size :=
  sorry

end PlaneTrees

/-! ## Layer 4: the Vervaat transform, the Brownian excursion and the CRT -/

section Brownian

/-- 4.1: `g` with its linear drift removed: `s ↦ g s - s (g 1 - g 0)`, equal at `0` and `1`. -/
def driftCorrected (g : C(I, ℝ)) : C(I, ℝ) :=
  ⟨fun s ↦ g s - (s : ℝ) * (g 1 - g 0), by fun_prop⟩

/-- 4.1: the first time at which `f` attains its minimum. -/
def firstArgmin (f : C(I, ℝ)) : I :=
  sInf {s | ∀ t, f s ≤ f t}

/-- 4.1: the values of the cyclic shift of `g` by `u`. -/
def cyclicShiftFun (g : C(I, ℝ)) (u t : I) : ℝ :=
  driftCorrected g (projIcc 0 1 zero_le_one (Int.fract ((u : ℝ) + t))) - driftCorrected g u

/-- 4.1: the cyclic shift is continuous, because the drift-corrected path takes the same value at
`0` and `1`. -/
theorem continuous_cyclicShiftFun (g : C(I, ℝ)) (u : I) : Continuous (cyclicShiftFun g u) :=
  sorry

/-- 4.1: the cyclic shift `t ↦ ĝ({u + t}) - ĝ(u)` of the drift-corrected path `ĝ`. -/
def cyclicShift (g : C(I, ℝ)) (u : I) : C(I, ℝ) :=
  ⟨cyclicShiftFun g u, continuous_cyclicShiftFun g u⟩

/-- 4.1: **the continuous Vervaat transform**: the cyclic shift to the first minimum of the
drift-corrected path. -/
def vervaat (g : C(I, ℝ)) : C(I, ℝ) :=
  cyclicShift g (firstArgmin (driftCorrected g))

/-- 4.1: the first minimum time is a Borel function of the path, since
`firstArgmin f ≤ r ↔ min_{[0, r]} f = min_{[0, 1]} f`. -/
theorem measurable_firstArgmin : Measurable firstArgmin :=
  sorry

/-- 4.1: the Vervaat transform is Borel measurable on all of `C([0, 1])`. -/
theorem measurable_vervaat : Measurable vervaat :=
  sorry

/-- 4.1: the Vervaat transform is a nonnegative path vanishing at `0` and `1`. -/
theorem vervaat_nonneg_zero_one (g : C(I, ℝ)) :
    (∀ t, 0 ≤ vervaat g t) ∧ vervaat g 0 = 0 ∧ vervaat g 1 = 0 :=
  sorry

/-- 4.1: the linear interpolation on `[0, 1]` of `f 0, …, f n`, run at speed `n`. -/
def interpolate (n : ℕ) (f : ℕ → ℝ) : C(I, ℝ) where
  toFun s := ∑ k ∈ Finset.range (n + 1), f k * max 0 (1 - |(n : ℝ) * s - k|)
  continuous_toFun := continuous_finsetSum _ fun _ _ ↦ by fun_prop

/-- 4.1: BienaymeGaltonWatsonTrees' contour function is the interpolation of the contour sequence. -/
theorem contourFunction_eq_interpolate (t : PlaneTree) :
    t.contourFunction = interpolate (2 * (t.size - 1)) fun k ↦ (t.contour.getD k 0 : ℝ) :=
  sorry

/-- 4.1: **the discrete and the continuous Vervaat transforms**: for a word `w` of length `n` with
`w.sum + 1 = n` (so `n ≥ 1`), the Vervaat transform of its interpolated Łukasiewicz path, divided by
`c > 0`, is the interpolated path of the word rotated at `vervaatIndex w % n`
(BienaymeGaltonWatsonTrees 2.5), plus `t / c`. -/
theorem vervaat_interpolate_lukasiewiczPath {w : List ℕ}
    (hsum : w.sum + 1 = w.length) {c : ℝ} (hc : 0 < c) :
    vervaat (interpolate w.length fun k ↦ (lukasiewiczPath w k : ℝ) / c) =
      interpolate w.length
          (fun k ↦ (lukasiewiczPath (w.rotate (vervaatIndex w % w.length)) k : ℝ) / c) +
        c⁻¹ • (⟨fun t : I ↦ (t : ℝ), continuous_subtype_val⟩ : C(I, ℝ)) :=
  sorry

/-- 4.1: **continuity of the Vervaat transform at paths with a unique minimum** (Vervaat, p. 144). -/
theorem continuousAt_vervaat {g : C(I, ℝ)} (hg : g 0 = g 1)
    (hmin : {s : I | (s : ℝ) < 1 ∧ ∀ t, g s ≤ g t}.Subsingleton) : ContinuousAt vervaat g :=
  sorry

/-- Hypothesis form, in Mathlib's vocabulary, of StochasticCalculus 1.4's standard Brownian bridge
on `[0, 1]`: a centred Gaussian process with continuous paths and covariance `s ∧ t - s t`. This is
an abbreviation for this file's statements, not a definition asked of this roadmap. It does not
ask for `IsProbabilityMeasure P`, which a Gaussian process already gives
(`IsBrownianBridge.isProbabilityMeasure`). -/
abbrev IsBrownianBridge {Ω : Type*} [MeasurableSpace Ω] (b : Ω → C(I, ℝ)) (P : Measure Ω) :
    Prop :=
  IsGaussianProcess (fun (t : I) ω ↦ b ω t) P ∧
    (∀ t : I, ∫ ω, b ω t ∂P = 0) ∧
    ∀ s t : I, cov[fun ω ↦ b ω s, fun ω ↦ b ω t; P] = min (s : ℝ) t - s * t

/-- 4.2: **a Brownian bridge exists**: some measure on `C([0, 1])`, a probability measure by
`IsBrownianBridge.isProbabilityMeasure`, makes the coordinate process a Brownian bridge. Route: the
image of StochasticCalculus 1.2's Wiener measure (`exists_wienerMeasure`) under
`ω ↦ (t ↦ ω t - t ω 1)` on `[0, 1]`, a centred Gaussian process with covariance `s ∧ t - s t`. -/
theorem exists_isBrownianBridge :
    ∃ P : Measure C(I, ℝ), IsBrownianBridge (fun ω : C(I, ℝ) ↦ ω) P :=
  sorry

section Bridge

variable {Ω : Type*} [MeasurableSpace Ω] {b : Ω → C(I, ℝ)} {P : Measure Ω}

/-- The law of a Brownian bridge lives on a probability space: Mathlib's
`IsGaussianProcess.isProbabilityMeasure`. A check that the abbreviation needs no separate
probability hypothesis, not a target. -/
theorem IsBrownianBridge.isProbabilityMeasure (hb : IsBrownianBridge b P) :
    IsProbabilityMeasure P :=
  hb.1.isProbabilityMeasure

/-- 4.2: the bridge is an almost everywhere measurable random path: its evaluations are, and the
Borel σ-algebra of `C([0, 1])` is generated by countably many evaluations. -/
theorem IsBrownianBridge.aemeasurable (hb : IsBrownianBridge b P) : AEMeasurable b P :=
  sorry

/-- 4.2: **the Brownian bridge attains its minimum at a unique time** on `[0, 1]` almost surely. -/
theorem IsBrownianBridge.ae_existsUnique_argmin (hb : IsBrownianBridge b P) :
    ∀ᵐ ω : Ω ∂P, ∃! s : I, ∀ t : I, b ω s ≤ b ω t :=
  sorry

/-- 4.2: restricting the unique minimum to `[0, 1)` gives the condition for Vervaat continuity. -/
theorem IsBrownianBridge.ae_subsingleton_argmin (hb : IsBrownianBridge b P) :
    ∀ᵐ ω : Ω ∂P, {s : I | (s : ℝ) < 1 ∧ ∀ t : I, b ω s ≤ b ω t}.Subsingleton := by
  filter_upwards [hb.ae_existsUnique_argmin] with ω hω
  exact fun _ hs _ ht ↦ hω.unique hs.2 ht.2

/-- 4.2: the Vervaat transform of the bridge is almost surely positive on `(0, 1)`. -/
theorem IsBrownianBridge.ae_pos_vervaat (hb : IsBrownianBridge b P) :
    ∀ᵐ ω ∂P, ∀ t : I, 0 < (t : ℝ) → (t : ℝ) < 1 → 0 < vervaat (b ω) t :=
  sorry

/-- 4.2: the Brownian transition density `p_t(x, y)`, Mathlib's Gaussian density of mean `x` and
variance `t`, used at `t > 0`. -/
def heatKernel (t x y : ℝ) : ℝ :=
  gaussianPDFReal x t.toNNReal y

/-- 4.2: the path `f` stopped at time `a`: `t ↦ f (t ∧ a)`. -/
def stopAt (a : I) (f : C(I, ℝ)) : C(I, ℝ) :=
  f.comp ⟨fun t ↦ min t a, continuous_id.min continuous_const⟩

/-- Hypothesis form, in Mathlib's vocabulary, of standard Brownian motion on `[0, 1]`
(StochasticCalculus 1.2): a centred Gaussian process with continuous paths and covariance `s ∧ t`.
Mathlib's `IsGaussianProcess.isPreBrownianReal_of_covariance` is the same characterization for
processes indexed by `ℝ≥0`. An abbreviation for this file's statements, like `IsBrownianBridge`;
as there, `IsProbabilityMeasure P'` follows from the Gaussian clause. -/
abbrev IsBrownianOnUnit {Ω' : Type*} [MeasurableSpace Ω'] (B : Ω' → C(I, ℝ)) (P' : Measure Ω') :
    Prop :=
  IsGaussianProcess (fun (t : I) ω ↦ B ω t) P' ∧
    (∀ t : I, ∫ ω, B ω t ∂P' = 0) ∧
    ∀ s t : I, cov[fun ω ↦ B ω s, fun ω ↦ B ω t; P'] = min (s : ℝ) t

/-- 4.2: **the bridge before time `a < 1`**: the law of the bridge stopped at `a` is the law of
Brownian motion stopped at `a` with density `p_{1-a}(B_a, 0) / p_1(0, 0)`. Proved from the
covariance, on cylinder functions and then by measure extension; a conditional endpoint kernel
determines the bridge only for almost every endpoint, so it does not give this identity. -/
theorem IsBrownianBridge.map_stopAt_eq_withDensity {Ω' : Type*} [MeasurableSpace Ω']
    {B : Ω' → C(I, ℝ)} {P' : Measure Ω'} (hb : IsBrownianBridge b P)
    (hB : IsBrownianOnUnit B P') {a : I} (ha : (a : ℝ) < 1) :
    P.map (fun ω ↦ stopAt a (b ω)) =
      (P'.map (fun ω ↦ stopAt a (B ω))).withDensity
        fun f ↦ ENNReal.ofReal (heatKernel (1 - (a : ℝ)) (f a) 0 / heatKernel 1 0 0) :=
  sorry

end Bridge

/-- 4.3: the density `p*_t(x, y) = p_t(x, y) - p_t(x, -y)` of Brownian motion killed at `0`. -/
def killedHeatKernel (t x y : ℝ) : ℝ :=
  heatKernel t x y - heatKernel t x (-y)

/-- 4.3: `q_t(x) = x (2π t³)^(-1/2) exp(-x² / 2t)`; for `x > 0` it is the density at `t` of the
hitting time of `0` by Brownian motion started at `x` (it is negative for `x < 0`). -/
def hittingDensity (t x : ℝ) : ℝ :=
  x / Real.sqrt (2 * Real.pi * t ^ 3) * Real.exp (-x ^ 2 / (2 * t))

/-- 4.3: the density of `(e(t_0), …, e(t_p))` under the normalized excursion law (Le Gall–Miermont,
(1)). -/
def excursionDensity {p : ℕ} (t x : Fin (p + 1) → ℝ) : ℝ :=
  2 * Real.sqrt (2 * Real.pi) * hittingDensity (t 0) (x 0) *
    (∏ i : Fin p, killedHeatKernel (t i.succ - t i.castSucc) (x i.castSucc) (x i.succ)) *
    hittingDensity (1 - t (Fin.last p)) (x (Fin.last p))

/-- 4.3: **`e` is a normalized Brownian excursion under `P`**: its marginals at times
`0 < t_0 < ⋯ < t_p < 1` have the density `excursionDensity` on `(0, ∞)^(p+1)`. -/
def IsNormalizedExcursion {Ω : Type*} [MeasurableSpace Ω] (e : Ω → C(I, ℝ)) (P : Measure Ω) :
    Prop :=
  ∀ (p : ℕ) (t : Fin (p + 1) → I), StrictMono t → 0 < (t 0 : ℝ) → (t (Fin.last p) : ℝ) < 1 →
    P.map (fun ω i ↦ e ω (t i)) =
      (volume.restrict (univ.pi fun _ ↦ Ioi (0 : ℝ))).withDensity
        fun x ↦ ENNReal.ofReal (excursionDensity (fun i ↦ (t i : ℝ)) x)

/-- 4.3: the marginals determine the law on `C([0, 1])`. No probability hypothesis is needed:
`P` and `P'` are probability measures because the one-time marginal has total mass `1` and `e`,
`e'` are almost everywhere measurable. That measurability follows from the marginal conditions
(a nonzero law without atoms is not a junk value of `Measure.map`); `hm` and `hm'` keep the
statement independent of that convention. -/
theorem IsNormalizedExcursion.map_eq {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {e : Ω → C(I, ℝ)} {e' : Ω' → C(I, ℝ)} {P : Measure Ω} {P' : Measure Ω'}
    (he : IsNormalizedExcursion e P)
    (he' : IsNormalizedExcursion e' P') (hm : AEMeasurable e P) (hm' : AEMeasurable e' P') :
    P.map e = P'.map e' :=
  sorry

/-- 4.4: **the Brownian continuum random tree** coded by `e`: the rooted class of `T_{2e}`. -/
def crtClass (e : C(I, ℝ)) : RootedGHPSpace :=
  codedTreeClass (2 • e)

/-- 4.4: twice the Vervaat transform of any continuous path codes a real tree. -/
theorem isRealTree_codedTree_two_smul_vervaat (g : C(I, ℝ)) :
    IsRealTree (CodedTree (2 • vervaat g)) := by
  obtain ⟨hnn, h0, h1⟩ := vervaat_nonneg_zero_one g
  refine isRealTree_codedTree (g := 2 • vervaat g) ?_ ?_ ?_
  · simp only [two_nsmul, ContinuousMap.add_apply, h0, add_zero]
  · simp only [two_nsmul, ContinuousMap.add_apply, h1, add_zero]
  · exact fun (t : I) ↦ by
      simpa only [two_nsmul, ContinuousMap.add_apply] using add_nonneg (hnn t) (hnn t)

end Brownian

/-! ## Layer 5: invariance principles and Aldous's theorem -/

section Invariance

variable {Ω : Type*} [MeasurableSpace Ω] {b : Ω → C(I, ℝ)} {P : Measure Ω}

/-- 5.5: **Vervaat's theorem**: the Vervaat transform of the Brownian bridge is a normalized
Brownian excursion. -/
theorem IsBrownianBridge.isNormalizedExcursion_vervaat (hb : IsBrownianBridge b P) :
    IsNormalizedExcursion (fun ω : Ω ↦ vervaat (b ω)) P :=
  sorry

variable {ν : Measure ℕ} [IsProbabilityMeasure ν]

/-- The standard deviation `σ` of the offspring law. -/
local notation "σ_ν" => Real.sqrt (Var[fun k : ℕ ↦ (k : ℝ); ν])

/-- A positive variance forces a finite second moment: without `MemLp … 2` the real variance is the
junk value `0` (Mathlib's `memLp_two_of_variance_ne_zero`). So the statements of Layer 5 assume
`0 < Var[…]` and no separate `MemLp` hypothesis. A check, not a target. -/
theorem memLp_of_variance_pos (hσ : 0 < Var[fun k : ℕ ↦ (k : ℝ); ν]) :
    MemLp (fun k : ℕ ↦ (k : ℝ)) 2 ν :=
  memLp_two_of_variance_ne_zero measurable_from_nat.aestronglyMeasurable hσ.ne'

/-- 5.3: the height `H_k` read from the Łukasiewicz path of `w` (Le Gall, (1)): the number of
`j < k` at which the path is at its minimum over `[j, k]`. On the word of a tree or of a forest it
is the height function, by BienaymeGaltonWatsonTrees' `PlaneTree.heights_getD_eq` and
`PlaneForest.heights_getD_eq`. -/
def walkHeight (w : List ℕ) (k : ℕ) : ℕ :=
  ((Finset.range k).filter fun j ↦
    ∀ l ∈ Finset.Icc j k, lukasiewiczPath w j ≤ lukasiewiczPath w l).card

/-- 5.3: the running minimum `I_k = min_{j ≤ k} W_j` of the Łukasiewicz path of `w`. -/
def walkInf (w : List ℕ) (k : ℕ) : ℤ :=
  (Finset.range (k + 1)).inf' ⟨0, by simp⟩ fun j ↦ lukasiewiczPath w j

/-- 5.3, step 1: **the walk–height estimate for a forest**: under `A n` independent offspring
numbers, `max_{k ≤ A n} |H_k - (2/σ²)(W_k - I_k)| / √n → 0` in probability. The route stays in
the uniform topology: an estimate at fixed times, Donsker's theorem in `C`, and a modulus bound
for the discrete height process. -/
theorem tendsto_walkHeight_sub_forest (hcrit : offspringMean ν = 1)
    (hσ : 0 < Var[fun k : ℕ ↦ (k : ℝ); ν])
    (A : ℕ) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (Measure.pi fun _ : Fin (A * n) ↦ ν) {x | ∃ k ≤ A * n,
        ε * Real.sqrt n < |(walkHeight (List.ofFn x) k : ℝ) -
          2 / Var[fun k : ℕ ↦ (k : ℝ); ν] *
            (lukasiewiczPath (List.ofFn x) k - walkInf (List.ofFn x) k)|})
      atTop (𝓝 0) :=
  sorry

/-- 5.3: **the walk–height estimate for a tree conditioned to have at least `n` vertices**: under
`n` independent offspring numbers conditioned on `ζ₁ ≥ n` (the path stays `≥ 0` before time `n`),
`max_{k < n} |H_k - (2/σ²) W_k| / √n → 0` in probability. -/
theorem tendsto_walkHeight_sub_survival (hcrit : offspringMean ν = 1)
    (hσ : 0 < Var[fun k : ℕ ↦ (k : ℝ); ν])
    {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ ((Measure.pi fun _ : Fin n ↦ ν)[|{x | ∀ k < n,
        0 ≤ lukasiewiczPath (List.ofFn x) k}]) {x | ∃ k < n, ε * Real.sqrt n <
          |(walkHeight (List.ofFn x) k : ℝ) -
            2 / Var[fun k : ℕ ↦ (k : ℝ); ν] * lukasiewiczPath (List.ofFn x) k|})
      atTop (𝓝 0) :=
  sorry

-- The standing hypotheses of 5.1–5.4: `ν` critical, of finite variance `σ² > 0` (finiteness
-- follows from `hσ`, by `memLp_of_variance_pos`) and span `1`, and `b` a Brownian bridge.
variable (hcrit : offspringMean ν = 1)
  (hσ : 0 < Var[fun k : ℕ ↦ (k : ℝ); ν]) (hspan : offspringSpan ν = 1)
  (hb : IsBrownianBridge b P)
include hcrit hσ hspan hb

/-- 5.1: **the Łukasiewicz bridge converges to the Brownian bridge** (Liggett): `n` independent
offspring numbers conditioned on adding up to `n - 1`, with path rescaled by `σ √n`. -/
theorem tendsto_lukasiewiczBridge (F : C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x : Fin n → ℕ, F (interpolate n fun k : ℕ ↦
        (lukasiewiczPath (List.ofFn x) k : ℝ) / (σ_ν * Real.sqrt n))
          ∂(Measure.pi fun _ : Fin n ↦ ν)[|{x : Fin n → ℕ | (∑ i : Fin n, x i) + 1 = n}])
      atTop (𝓝 (∫ ω : Ω, F (b ω) ∂P)) :=
  sorry

/-- 5.2: **the Łukasiewicz path of the size-conditioned tree converges to the normalized
excursion** `V(b)`. -/
theorem tendsto_lukasiewicz_sizeConditionedLaw (F : C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ t, F (interpolate n fun k ↦
        (lukasiewiczPath t.degrees k : ℝ) / (σ_ν * Real.sqrt n)) ∂sizeConditionedLaw ν n)
      atTop (𝓝 (∫ ω, F (vervaat (b ω)) ∂P)) :=
  sorry

/-- 5.3: **joint convergence of the Łukasiewicz path, the height function and the contour
function**: `(W/(σ√n), H/√n, C/√n) → (e, (2/σ) e, (2/σ) e)` with `e = V(b)`. -/
theorem tendsto_lukasiewicz_height_contour (F : C(I, ℝ) × C(I, ℝ) × C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ t, F (interpolate n (fun k ↦
          (lukasiewiczPath t.degrees k : ℝ) / (σ_ν * Real.sqrt n)),
        interpolate n (fun k ↦ (t.heights.getD k 0 : ℝ) / Real.sqrt n),
        (Real.sqrt n)⁻¹ • t.contourFunction) ∂sizeConditionedLaw ν n)
      atTop (𝓝 (∫ ω, F (vervaat (b ω), (2 / σ_ν) • vervaat (b ω), (2 / σ_ν) • vervaat (b ω)) ∂P)) :=
  sorry

/-- 5.4: **Aldous's theorem**: the size-conditioned critical tree with distances multiplied by
`n^(-1/2)`, rooted, with the uniform measure on its vertices, converges in distribution in the
rooted Gromov–Hausdorff–Prokhorov space to `(2/σ) T_e = T_{(2/σ) e}`. -/
theorem tendsto_scaledTreeClass_sizeConditionedLaw (F : RootedGHPSpace →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ t, F (scaledTreeClass t (Real.sqrt n)⁻¹) ∂sizeConditionedLaw ν n)
      atTop (𝓝 (∫ ω, F (codedTreeClass ((2 / σ_ν) • vervaat (b ω))) ∂P)) :=
  sorry

end Invariance

end TauCetiRoadmap.ContinuumRandomTrees
