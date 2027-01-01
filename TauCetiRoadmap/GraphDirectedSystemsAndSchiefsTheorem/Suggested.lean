import Mathlib
import TauCeti.Topology.MetricSpace.Closeds
import TauCeti.Topology.MetricSpace.HausdorffDistance
import TauCeti.Topology.MetricSpace.IteratedFunctionSystem.Basic
import TauCeti.Topology.MetricSpace.IteratedFunctionSystem.Similarity.Basic

/-!
# Graph-directed systems and Schief's theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need. The headlines are Schief's theorem (`IFS.tfae_openSetCondition`: for
similarities of a finite-dimensional real normed space, the open set condition, the strong open
set condition and positive Hausdorff measure in the similarity dimension are equivalent) with its
corollary on self-similar sets of positive volume
(`IFS.closure_interior_eq_of_hausdorffMeasure_pos`), and the theorem of Mauldin and Williams on
graph-directed systems: the exponent at which the spectral radius of the weighted incidence matrix
equals one (`GraphIFS.strictAnti_perronRoot`), and the Hausdorff dimension and measure of the
invariant sets of a strongly connected system (`GraphIFS.hausdorffMeasure_lt_top`,
`GraphIFS.hausdorffMeasure_pos_of_openSetCondition`).
Two supporting results on a single system are stated with them: the Hausdorff measure of a
subset of an attractor is bounded by every cover (`IFS.hausdorffMeasure_le_tsum`), and images of
the attractor under incomparable words overlap in null sets
(`IFS.hausdorffMeasure_inter_wordMap_eq_zero`).

The existence and uniqueness of the invariant family of sets of a graph-directed system
(`GraphIFS.existsUnique_isAttractor`) is a consequence of Mathlib's contraction mapping theorem
and Tau Ceti's Hausdorff-distance bound for Lipschitz images; it is a target whose proof is
supplied here in full.

Iterated function systems, their attractors, similarity systems and the maps of words are Tau
Ceti's `TauCeti.IFS`, `TauCeti.IFS.IsAttractor`, `TauCeti.IFS.IsSimilarity` and
`TauCeti.IFS.wordMap`. The open set condition `IFS.OpenSetCondition` has the body of
FractalGeometry 4.4, copied verbatim and stated on Tau Ceti's `TauCeti.IFS`, because a roadmap's
file cannot import another roadmap's module.
-/

open MeasureTheory Metric Set Filter TopologicalSpace
open scoped ENNReal NNReal Topology

namespace TauCetiRoadmap.GraphDirectedSystemsAndSchiefsTheorem

open TauCeti

/-! ## Layer 1: Hausdorff measure on a self-similar set -/

namespace IFS

variable {ι : Type*} {X : Type*} [MetricSpace X]

/-- 1.1 (body copied verbatim from FractalGeometry 4.4, stated on Tau Ceti's `TauCeti.IFS`): the
open set condition: a nonempty open set mapped into itself by every map of the system, with
pairwise disjoint images (Hutchinson 1981, 5.2(1)). -/
def OpenSetCondition (F : IFS ι X) : Prop :=
  ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ (∀ i, F i '' U ⊆ U) ∧
    Pairwise fun i j => Disjoint (F i '' U) (F j '' U)

/-- 1.2: for every iterated function system of a metric space and every attractor `K`, at the
exponent `s` with `∑ i, ratio i ^ s = 1`, the `s`-dimensional Hausdorff measure of every subset
of `K` is at most the sum of `(diam tₙ)^s` over every countable cover `(tₙ)` of it, with no bound
on the diameters (empty sets contributing `0`). -/
theorem hausdorffMeasure_le_tsum [MeasurableSpace X] [BorelSpace X] [Fintype ι] (F : IFS ι X)
    {K : Set X} (hK : F.IsAttractor K) {s : ℝ} (hs : ∑ i, (F.ratio i : ℝ) ^ s = 1) {A : Set X}
    (hAK : A ⊆ K) (t : ℕ → Set X) (hAt : A ⊆ ⋃ n, t n) :
    μH[s] A ≤ ∑' n, ⨆ _ : (t n).Nonempty, ediam (t n) ^ s := by
  sorry

/-- 1.3: for every iterated function system of a metric space, an attractor `K` and the exponent
`s` with `∑ i, ratio i ^ s = 1`, the images of `K` under two words neither of which is a prefix of
the other meet in a set of `s`-dimensional Hausdorff measure zero (Bishop and Peres,
Proposition 2.1.3(iii), for similarities). -/
theorem hausdorffMeasure_inter_wordMap_eq_zero [MeasurableSpace X] [BorelSpace X] [Fintype ι]
    (F : IFS ι X) {K : Set X} (hK : F.IsAttractor K) {s : ℝ}
    (hs : ∑ i, (F.ratio i : ℝ) ^ s = 1) {σ τ : List ι} (hστ : ¬ σ <+: τ) (hτσ : ¬ τ <+: σ) :
    μH[s] (F.wordMap σ '' K ∩ F.wordMap τ '' K) = 0 := by
  sorry

/-! ## Layer 2: Schief's theorem -/

/-- 2.1: the strong open set condition for `F` and a set `K` (in use, its attractor): an open set
that meets `K`, is mapped into itself by every map of the system, and has pairwise disjoint
images. -/
def StrongOpenSetCondition (F : IFS ι X) (K : Set X) : Prop :=
  ∃ U : Set X, IsOpen U ∧ (U ∩ K).Nonempty ∧ (∀ i, F i '' U ⊆ U) ∧
    Pairwise fun i j => Disjoint (F i '' U) (F j '' U)

end IFS

/-- 2.1: Schief's theorem. For finitely many similarities of a finite-dimensional real normed
space with an attractor `K` and the similarity dimension `s`, the open set condition, the
strong open set condition and `0 < μH[s] K` are equivalent (Schief 1994; Bishop and Peres,
Theorem 9.6.1). -/
theorem IFS.tfae_openSetCondition {ι : Type*} [Fintype ι] {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (F : IFS ι E)
    (hF : F.IsSimilarity) {K : Set E} (hK : F.IsAttractor K) {s : ℝ}
    (hs : ∑ i, (F.ratio i : ℝ) ^ s = 1) :
    List.TFAE [IFS.OpenSetCondition F, IFS.StrongOpenSetCondition F K, 0 < μH[s] K] := by
  sorry

/-- 2.2: a self-similar set of positive volume has nonempty interior. For finitely many
similarities of a finite-dimensional real normed space `E` of dimension `n` with
`∑ i, ratio i ^ n = 1`, an attractor of positive `n`-dimensional Hausdorff measure is the closure
of its interior (Bishop and Peres, Corollary 9.6.2). -/
theorem IFS.closure_interior_eq_of_hausdorffMeasure_pos {ι : Type*} [Fintype ι] {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E]
    [BorelSpace E] (F : IFS ι E) (hF : F.IsSimilarity) {K : Set E} (hK : F.IsAttractor K)
    (hs : ∑ i, (F.ratio i : ℝ) ^ (Module.finrank ℝ E : ℝ) = 1)
    (hpos : 0 < μH[Module.finrank ℝ E] K) : closure (interior K) = K := by
  sorry

/-! ## Layer 3: Graph-directed systems -/

/-- 3.1: a graph-directed system on a metric space `X`: a directed multigraph with vertex type `V`
and edge type `ι` (each edge `e` runs from `src e` to `tgt e`), and for each edge a map
`toFun e : X → X` with a Lipschitz bound `ratio e ∈ (0, 1)`. The map of an edge `e` carries the set
of its target vertex into the set of its source vertex. -/
structure GraphIFS (V : Type*) (ι : Type*) (X : Type*) [MetricSpace X] where
  /-- The source vertex of each edge. -/
  src : ι → V
  /-- The target vertex of each edge. -/
  tgt : ι → V
  /-- The map of each edge. -/
  toFun : ι → X → X
  /-- The prescribed contraction ratios. -/
  ratio : ι → ℝ≥0
  /-- Every ratio is positive. -/
  ratio_pos : ∀ e, 0 < ratio e
  /-- Every ratio is less than one. -/
  ratio_lt_one : ∀ e, ratio e < 1
  /-- Each map is Lipschitz with its prescribed ratio. -/
  lipschitz : ∀ e, LipschitzWith (ratio e) (toFun e)

namespace GraphIFS

variable {V ι X : Type*} [MetricSpace X]

/-- 3.1: a graph-directed system is used as the family of its maps. -/
instance : CoeFun (GraphIFS V ι X) fun _ => ι → X → X := ⟨GraphIFS.toFun⟩

/-- 3.1: an attractor of `G` is a family of nonempty compact sets `K v`, one for each vertex, with
`K v = ⋃ {G e '' K (tgt e) | src e = v}` for every vertex `v`. -/
def IsAttractor (G : GraphIFS V ι X) (K : V → Set X) : Prop :=
  ∀ v, IsCompact (K v) ∧ (K v).Nonempty ∧ ⋃ (e : ι) (_ : G.src e = v), G e '' K (G.tgt e) = K v

/-- 3.1: the maps are similarities with exactly the prescribed ratios. -/
def IsSimilarity (G : GraphIFS V ι X) : Prop :=
  ∀ e x y, dist (G e x) (G e y) = G.ratio e * dist x y

/-- 3.2: on a nonempty complete metric space, a graph-directed system with finitely many edges in
which every vertex is the source of an edge has exactly one attractor (Mauldin and Williams 1988,
Theorem 1, there for similarities of `ℝᵐ` and cycle products below `1`; here for Lipschitz maps
with ratios in `(0, 1)`). A consequence of Mathlib's contraction mapping theorem and Tau Ceti's
`LipschitzWith.hausdorffEDist_image_le`; a target whose proof is supplied here. -/
theorem existsUnique_isAttractor [CompleteSpace X] [Nonempty X] [Finite ι] (G : GraphIFS V ι X)
    (hsrc : ∀ v, ∃ e, G.src e = v) : ∃! K : V → Set X, G.IsAttractor K := by
  have : Finite V := Finite.of_surjective G.src hsrc
  have : Fintype V := Fintype.ofFinite V
  have : Inhabited X := Classical.inhabited_of_nonempty ‹_›
  -- The largest ratio `r < 1` (zero for an empty edge type).
  set r : ℝ≥0 := ⨆ e, G.ratio e
  have hr : ∀ e, G.ratio e ≤ r := fun e => le_ciSup (Set.finite_range _).bddAbove e
  have hr1 : r < 1 := by
    cases isEmpty_or_nonempty ι
    · simp [r]
    · obtain ⟨e, he⟩ := exists_eq_ciSup_of_finite (f := G.ratio)
      exact lt_of_eq_of_lt he.symm (G.ratio_lt_one e)
  -- The operator on families of nonempty compact sets, a contraction with constant `r`.
  let S : (V → NonemptyCompacts X) → V → NonemptyCompacts X := fun M v =>
    ⟨⟨⋃ (e : ι) (_ : G.src e = v), G e '' M (G.tgt e), isCompact_iUnion fun e =>
      isCompact_iUnion fun _ => (M _).isCompact.image (G.lipschitz e).continuous⟩, by
      obtain ⟨e, he⟩ := hsrc v
      exact nonempty_iUnion.2 ⟨e, nonempty_iUnion.2 ⟨he, (M _).nonempty.image _⟩⟩⟩
  have hS : ContractingWith r S := ⟨hr1, fun M N => by
    refine edist_pi_le_iff.2 fun v => ?_
    simp only [NonemptyCompacts.edist_eq, S]
    refine hausdorffEDist_iUnion_le.trans (iSup_le fun e => hausdorffEDist_iUnion_le.trans
      (iSup_le fun _ =>
        ((G.lipschitz e).hausdorffEDist_image_le (G.ratio_pos e).ne' _ _).trans ?_))
    rw [← NonemptyCompacts.edist_eq]
    exact mul_le_mul' (ENNReal.coe_le_coe.2 (hr e)) (edist_le_pi_edist M N _)⟩
  -- Its fixed points are exactly the attractors.
  have hfix : ∀ M, Function.IsFixedPt S M ↔ G.IsAttractor fun v => M v := fun M => by
    refine ⟨fun h v => ⟨(M v).isCompact, (M v).nonempty, ?_⟩, fun h => funext fun v =>
      NonemptyCompacts.ext ((h v).2.2)⟩
    exact congrArg (fun N : V → NonemptyCompacts X => (N v : Set X)) h
  refine ⟨fun v => ContractingWith.fixedPoint S hS v,
    (hfix _).1 (ContractingWith.fixedPoint_isFixedPt hS), fun K hK => ?_⟩
  let M : V → NonemptyCompacts X := fun v => ⟨⟨K v, (hK v).1⟩, (hK v).2.1⟩
  have := ContractingWith.fixedPoint_unique' hS ((hfix M).2 hK)
    (ContractingWith.fixedPoint_isFixedPt hS)
  funext v
  exact congrArg (fun N : V → NonemptyCompacts X => (N v : Set X)) this

/-! ## Layer 4: The weighted incidence matrix -/

/-- 4.1: the weighted incidence matrix at the exponent `β`: its `(v, w)` entry is the sum of
`ratio e ^ β` over the edges `e` from `v` to `w` (Mauldin and Williams 1988, (5)). -/
noncomputable def weightMatrix [DecidableEq V] [Fintype ι] (G : GraphIFS V ι X) (β : ℝ) :
    Matrix V V ℝ :=
  fun v w => ∑ e with G.src e = v ∧ G.tgt e = w, (G.ratio e : ℝ) ^ β

/-- 4.1: the graph is strongly connected: the matrix of edge counts, `weightMatrix 0`, is
irreducible, that is, any vertex is joined to any vertex by a path of positive length. -/
def IsStronglyConnected [DecidableEq V] [Fintype ι] (G : GraphIFS V ι X) : Prop :=
  (G.weightMatrix 0).IsIrreducible

/-- 4.1: the Perron root at the exponent `β`: the spectral radius of the weighted incidence
matrix, viewed as a complex matrix (Mauldin and Williams 1988, `Φ(β)`). -/
noncomputable def perronRoot [Fintype V] [DecidableEq V] [Fintype ι] (G : GraphIFS V ι X)
    (β : ℝ) : ℝ :=
  (spectralRadius ℂ ((G.weightMatrix β).map (↑) : Matrix V V ℂ)).toReal

/-- 4.2: for a graph with a nonempty finite vertex set and finitely many edges in which every
vertex is the source of an edge (strong connectivity is not assumed), the Perron root is strictly
decreasing and continuous in the exponent, is at least one at exponent zero, and equals one at
exactly one exponent (Mauldin and Williams 1988, Theorem 2, there for graphs with one edge per
ordered pair and cycle products below `1`; the proof is replaced by a Perron–Frobenius argument). -/
theorem strictAnti_perronRoot [Fintype V] [DecidableEq V] [Nonempty V] [Fintype ι]
    (G : GraphIFS V ι X) (hsrc : ∀ v, ∃ e, G.src e = v) :
    StrictAnti G.perronRoot ∧ Continuous G.perronRoot ∧ 1 ≤ G.perronRoot 0 ∧
      ∃! s : ℝ, G.perronRoot s = 1 := by
  sorry

/-! ## Layer 5: Dimension of graph-directed sets -/

/-- 5.1: the upper bound. For a strongly connected graph with finitely many vertices and edges
and arbitrary maps with Lipschitz bounds `ratio e` on a metric space, every set of the attractor
has finite `s`-dimensional Hausdorff measure at the exponent `s` where the Perron root is one
(Mauldin and Williams 1988, (69)–(71), for similarities). -/
theorem hausdorffMeasure_lt_top [MeasurableSpace X] [BorelSpace X] [Fintype V] [DecidableEq V]
    [Fintype ι] (G : GraphIFS V ι X) (hG : G.IsStronglyConnected) {K : V → Set X}
    (hK : G.IsAttractor K) {s : ℝ} (hs : G.perronRoot s = 1) (v : V) :
    μH[s] (K v) < ∞ := by
  sorry

/-- 5.2: the graph-directed open set condition: an open nonempty set `U v` for each vertex, with
`G e '' U (tgt e) ⊆ U (src e)` for every edge, and disjoint images for distinct edges with the
same source. -/
def OpenSetCondition (G : GraphIFS V ι X) : Prop :=
  ∃ U : V → Set X, (∀ v, IsOpen (U v) ∧ (U v).Nonempty) ∧
    (∀ e, G e '' U (G.tgt e) ⊆ U (G.src e)) ∧
    ∀ e e', e ≠ e' → G.src e = G.src e' →
      Disjoint (G e '' U (G.tgt e)) (G e' '' U (G.tgt e'))

end GraphIFS

/-- 5.2: the theorem of Mauldin and Williams. For a strongly connected graph-directed system of
similarities of a finite-dimensional real normed space satisfying the open set condition, with
finitely many vertices and edges, every set of the attractor has positive `s`-dimensional
Hausdorff measure (finite by 5.1) and Hausdorff dimension `s`, where `s` is the exponent at which
the Perron root is one (Mauldin and Williams 1988, Theorem 3 and Lemma V). -/
theorem GraphIFS.hausdorffMeasure_pos_of_openSetCondition {V ι : Type*} [Fintype V]
    [DecidableEq V] [Fintype ι] {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (G : GraphIFS V ι E)
    (hF : G.IsSimilarity) (hG : G.IsStronglyConnected) (hO : G.OpenSetCondition)
    {K : V → Set E} (hK : G.IsAttractor K) {s : ℝ} (hs : G.perronRoot s = 1) (v : V) :
    0 < μH[s] (K v) ∧ dimH (K v) = ENNReal.ofReal s := by
  sorry

end TauCetiRoadmap.GraphDirectedSystemsAndSchiefsTheorem
