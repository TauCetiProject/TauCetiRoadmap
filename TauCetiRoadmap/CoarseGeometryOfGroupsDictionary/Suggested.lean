module

public import Mathlib.Combinatorics.SimpleGraph.Cayley
public import Mathlib.Combinatorics.SimpleGraph.Metric
public import Mathlib.Geometry.Group.WordMetric
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.GroupAction.SubMulAction.OfStabilizer
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Topology.Algebra.ConstMulAction
public import Mathlib.Topology.MetricSpace.GromovProduct
public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.MetricSpace.Thickening
public import TauCeti.Topology.MetricSpace.Length

/-!
# Coarse geometry of groups, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need, each with a real body.

The headline theorems stated here are:

* README 1.4: for every generating family of a group, the distance from `g` to `h` in the Cayley
  graph is the word length of `g⁻¹h`; and for a finite generating family `P` and any generating
  family `Q`, the `Q`-length is at most `max_i |P_i|_Q` times the `P`-length;
* README 2.2: on a nonempty proper pseudometric space, an isometric action is geometric exactly
  when it is properly discontinuous and cocompact;
* README 3.1: Gromov's inequality with constant `δ` at one base point gives it at every base point
  with constant `2δ`;
* README 3.3: in a geodesic space, `δ`-slim triangles (`δ ≥ 0`) give Gromov's inequality with
  constant `3δ`; in any pseudometric space, Gromov's inequality with constant `δ` gives `3δ`-slim
  geodesic triangles;
* README 4.2: in a `K`-quasiconvex subgroup `H`, every `h` is a product of at most `|h|_P`
  elements of `H` of `P`-length at most `2K + 1`;
* README 5.1: on a compact Hausdorff space, Bowditch's convergence property implies that the
  action on distinct triples is properly discontinuous, and, for an action by homeomorphisms,
  that the limit set is closed;
* README 5.3: if the stabiliser of a point is infinite and acts properly discontinuously on the
  complement of the point, it contains no loxodromic element.

Every headline theorem of the README is statable at the pins and stated here.

The definitions are the predicates these statements mention: cocompact, cobounded, metrically
proper and geometric actions (README 2.1, 2.2); Gromov and Rips hyperbolicity (README 3.1);
quasiconvexity of a subgroup for a generating family (README 4.2); the space of distinct triples,
convergence actions, collapsing sets, the convergence property and the limit set (README 5.1);
loxodromic elements (README 5.2); and parabolic points in the form of Blayac and Viaggi, through
Mathlib's action of a stabiliser on the complement of its point (README 5.3). Groups carry no
topology, so the properly discontinuous actions of `ProperlyDiscontinuousSMul` are those of
discrete groups.
-/

@[expose] public section

namespace TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

open Set Filter Metric TauCeti

noncomputable section

/-! ## Layer 1: Coarse maps, word metrics and ends -/

/-- 1.4 The word metric is the Cayley-graph distance: for every generating family `P` of `G`,
finite or not, the distance from `g` to `h` in the Cayley graph of the set of generators (edges
by right multiplication) is the word length of `g⁻¹h` (DK18, §7.9). The name is taken from the
Mathlib pull request adding `Geometry/Group/CayleySimpleGraph.lean`, whose `cayleySimpleGraph` of
`P` is this graph. -/
theorem dist_cayleySimpleGraph {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (g h : G) :
    (SimpleGraph.mulCayley (Set.range P.val)).dist g h = P.wordLength (g⁻¹ * h) := sorry

/-- 1.4 Change of generators: if the generating family `P` is finite, then for every generating
family `Q` the `Q`-length is at most `M = max_i |P_i|_Q` times the `P`-length, so the identity of
`G` is `M`-Lipschitz from the word metric of `P` to that of `Q` (DK18, Exercise 7.83). -/
theorem wordLength_le_iSup_mul_wordLength {G ι κ : Type*} [Group G] [Finite ι]
    (P : Group.Generators G ι) (Q : Group.Generators G κ) (g : G) :
    Q.wordLength g ≤ (⨆ i, Q.wordLength (P.val i)) * P.wordLength g := sorry

/-! ## Layer 2: Cocompact and geometric actions -/

/-- 2.1 An action of `G` on a topological space `X` is *cocompact* if `G · K = X` for some compact
`K ⊆ X` (DK18, §5.6). -/
def IsCocompactAction (G X : Type*) [SMul G X] [TopologicalSpace X] : Prop :=
  ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : G, ∃ k ∈ K, g • k = x

/-- 2.1 An action of `G` on a pseudometric space `X` is *cobounded* if `G · B = X` for some
bounded `B ⊆ X` (DK18, §5.6). -/
def IsCoboundedAction (G X : Type*) [SMul G X] [PseudoMetricSpace X] : Prop :=
  ∃ B : Set X, Bornology.IsBounded B ∧ ∀ x : X, ∃ g : G, ∃ b ∈ B, g • b = x

/-- 2.2 An action of `G` on a pseudometric space `X` is *metrically proper* if only finitely many
`g` move a bounded set `B` to meet itself (DK18, §5.6). -/
def IsMetricallyProperAction (G X : Type*) [SMul G X] [PseudoMetricSpace X] : Prop :=
  ∀ B : Set X, Bornology.IsBounded B → {g : G | ((g • ·) '' B ∩ B).Nonempty}.Finite

/-- 2.2 An action of `G` on a pseudometric space `X` is *geometric* if `X` is nonempty and the
action is isometric, metrically proper and cobounded (DK18, Definition 5.68, with metric
properness in place of proper discontinuity; the two can differ on spaces that are not proper, by
its Example 5.42). -/
def IsGeometricAction (G X : Type*) [SMul G X] [PseudoMetricSpace X] : Prop :=
  Nonempty X ∧ IsIsometricSMul G X ∧ IsMetricallyProperAction G X ∧ IsCoboundedAction G X

/-- 2.2 On a nonempty proper pseudometric space, an isometric action is geometric if and only if
it is properly discontinuous and cocompact (DK18, §5.6). -/
theorem isGeometricAction_iff {G X : Type*} [Group G] [PseudoMetricSpace X] [ProperSpace X]
    [Nonempty X] [MulAction G X] [IsIsometricSMul G X] :
    IsGeometricAction G X ↔ ProperlyDiscontinuousSMul G X ∧ IsCocompactAction G X := sorry

/-! ## Layer 3: Gromov hyperbolic spaces and their boundaries -/

/-- 3.1 A pseudometric space is *`δ`-hyperbolic* if Gromov's inequality
`(x|z)_w ≥ min((x|y)_w, (y|z)_w) − δ` holds for all `x, y, z, w`, with Mathlib's Gromov product,
base point first (DK18, Definition 11.24). The name and the argument order are taken from the
Mathlib pull request adding `Topology/MetricSpace/Hyperbolic.lean`. -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ x y z w : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z

/-- 3.1 A pseudometric space is *Rips `δ`-hyperbolic* if every geodesic triangle is `δ`-slim:
each side, the image of `[0, 1]` under a Tau Ceti geodesic segment, lies in the closed
`δ`-neighbourhood of the union of the other two (DK18, Definitions 11.1 and 11.2). Rotating the
triangle and reversing segments shows that the condition on the first side covers all three. -/
def IsRipsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ ⦃x y z : X⦄ ⦃γ₁ γ₂ γ₃ : ℝ → X⦄, IsGeodesicSegment γ₁ x y → IsGeodesicSegment γ₂ y z →
    IsGeodesicSegment γ₃ z x →
      γ₁ '' Icc 0 1 ⊆ cthickening δ (γ₂ '' Icc 0 1 ∪ γ₃ '' Icc 0 1)

/-- 3.1 One base point suffices: if Gromov's inequality with constant `δ` holds at one base point
`p` for all `x, y, z`, the space is `2δ`-hyperbolic (DK18, Exercise 11.23). -/
theorem isHyperbolicWith_two_mul_of_basepoint {X : Type*} [PseudoMetricSpace X] {δ : ℝ}
    (p : X)
    (h : ∀ x y z : X, min (gromovProduct p x y) (gromovProduct p y z) - δ ≤ gromovProduct p x z) :
    IsHyperbolicWith X (2 * δ) := sorry

/-- 3.3 In a geodesic pseudometric space, `δ`-slim geodesic triangles with `δ ≥ 0` give Gromov's
inequality with constant `3δ` (DK18, Lemma 11.27). -/
theorem isHyperbolicWith_three_mul {X : Type*} [PseudoMetricSpace X] [IsGeodesicSpace X]
    {δ : ℝ} (hδ : 0 ≤ δ) (h : IsRipsHyperbolicWith X δ) :
    IsHyperbolicWith X (3 * δ) := sorry

/-- 3.3 In a pseudometric space, Gromov's inequality with constant `δ` makes every geodesic
triangle `3δ`-slim. DK18, Lemma 11.28, states `2δ`, but its proof treats only one of the two
cases of Gromov's inequality. -/
theorem isRipsHyperbolicWith_three_mul {X : Type*} [PseudoMetricSpace X] {δ : ℝ}
    (h : IsHyperbolicWith X δ) : IsRipsHyperbolicWith X (3 * δ) := sorry

/-! ## Layer 4: Hyperbolic groups -/

/-- 4.2 A subgroup `H` is *`K`-quasiconvex* for the generating family `P` if, for every geodesic
word `l` whose product lies in `H`, every prefix product of `l` lies within word distance `K` of
`H` (DK18, Definition 11.47 and Remark 11.128, through the vertices of geodesics in a Cayley
graph). -/
def IsQuasiconvex {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) (K : ℝ) :
    Prop :=
  ∀ l : List (ι × Bool), P.IsGeodesic l → P.wordProd l ∈ H →
    ∀ k : ℕ, ∃ h ∈ H, (P.wordLength ((P.wordProd (l.take k))⁻¹ * h) : ℝ) ≤ K

/-- 4.2 Finite generation of quasiconvex subgroups: if `H` is `K`-quasiconvex for `P`, every
`h ∈ H` is a product of at most `|h|_P` elements of `H` of `P`-length at most `2K + 1`. For a
finite family `P` these elements form a finite generating set `T` of `H`, with
`|h|_T ≤ |h|_P ≤ (2K + 1)·|h|_T`. -/
theorem IsQuasiconvex.exists_prod_eq {G ι : Type*} [Group G] {P : Group.Generators G ι}
    {H : Subgroup G} {K : ℝ} (hH : IsQuasiconvex P H K) {h : G} (hh : h ∈ H) :
    ∃ l : List G, (∀ t ∈ l, t ∈ H ∧ (P.wordLength t : ℝ) ≤ 2 * K + 1) ∧ l.prod = h ∧
      l.length ≤ P.wordLength h := sorry

/-! ## Layer 5: Convergence actions -/

/-- 5.1 The space of distinct triples of `Y`: the injective maps `Fin 3 → Y`, a set preserved by
every action on `Y`. As a type it carries the subspace topology of the product `Y × Y × Y`. -/
def distinctTriples (G Y : Type*) [Group G] [MulAction G Y] : SubMulAction G (Fin 3 → Y) where
  carrier := {t | Function.Injective t}
  smul_mem' g _ ht := (MulAction.injective g).comp ht

/-- 5.1 An action of `G` on a topological space `Y` is a *convergence action* if the induced
action on the space of distinct triples is properly discontinuous (Bow99, §1; BV25,
Definition 6.7). -/
def IsConvergenceAction (G Y : Type*) [Group G] [MulAction G Y] [TopologicalSpace Y] : Prop :=
  ProperlyDiscontinuousSMul G (distinctTriples G Y)

/-- 5.1 A set `Φ ⊆ G` is *collapsing* for the pair `(a, b)` if for all compact `K ∌ a` and
`L ∌ b` only finitely many `γ ∈ Φ` have `γK ∩ L ≠ ∅` (Bow99, §1). -/
def IsCollapsing {G Y : Type*} [Group G] [MulAction G Y] [TopologicalSpace Y] (Φ : Set G)
    (a b : Y) : Prop :=
  ∀ K L : Set Y, IsCompact K → IsCompact L → a ∉ K → b ∉ L →
    {γ | γ ∈ Φ ∧ ((γ • ·) '' K ∩ L).Nonempty}.Finite

/-- 5.1 `G` has the *convergence property* on `Y` if every infinite subset of `G` contains an
infinite subset collapsing for some pair of points (Bow99, §1). -/
def HasConvergenceProperty (G Y : Type*) [Group G] [MulAction G Y] [TopologicalSpace Y] : Prop :=
  ∀ Φ : Set G, Φ.Infinite → ∃ Ψ ⊆ Φ, Ψ.Infinite ∧ ∃ a b : Y, IsCollapsing Ψ a b

/-- 5.1 The *limit set*: the points that are accumulation points of some orbit (Bow99, §2). -/
def limitSet (G Y : Type*) [Group G] [MulAction G Y] [TopologicalSpace Y] : Set Y :=
  {x | ∃ y : Y, AccPt x (𝓟 (MulAction.orbit G y))}

/-- 5.1 On a compact Hausdorff space, the convergence property makes an action a convergence
action (Bow99, Lemma 1.2, for actions by homeomorphisms). The maps `y ↦ γ • y` need not be
continuous: the proof uses only that `Y` is compact Hausdorff, hence regular. -/
theorem HasConvergenceProperty.isConvergenceAction {G Y : Type*} [Group G] [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [MulAction G Y]
    (h : HasConvergenceProperty G Y) : IsConvergenceAction G Y := sorry

/-- 5.1 On a compact Hausdorff space, the limit set of an action by homeomorphisms with the
convergence property is closed. When `Y` has at least three points, it is the closure of the set
of points `b` for which some infinite subset of `G` is collapsing for a pair `(a, b)`; with at most
two points `Y` is discrete and the limit set is empty. -/
theorem HasConvergenceProperty.isClosed_limitSet {G Y : Type*} [Group G] [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [MulAction G Y] [ContinuousConstSMul G Y]
    (h : HasConvergenceProperty G Y) : IsClosed (limitSet G Y) := sorry

/-- 5.2 An element `g` is *loxodromic* for the action on `Y` if it has infinite order and exactly
two fixed points (Bow99, §2). -/
def IsLoxodromic {G : Type*} (Y : Type*) [Group G] [MulAction G Y] (g : G) : Prop :=
  orderOf g = 0 ∧ ∃ a b : Y, a ≠ b ∧ MulAction.fixedBy Y g = {a, b}

/-- 5.3 A point `p` is *parabolic* in the form of Blayac and Viaggi if its stabiliser `G_p` is
infinite and acts properly discontinuously on `Y ∖ {p}`, Mathlib's `SubMulAction.ofStabilizer`
with the subspace topology (BV25, Definition 6.7). -/
def IsParabolicPoint (G : Type*) {Y : Type*} [Group G] [MulAction G Y] [TopologicalSpace Y]
    (p : Y) : Prop :=
  (MulAction.stabilizer G p : Set G).Infinite ∧
    ProperlyDiscontinuousSMul (MulAction.stabilizer G p) (SubMulAction.ofStabilizer G p)

/-- 5.3 A parabolic point in the form of Blayac and Viaggi is parabolic in Bowditch's form: its
stabiliser contains no loxodromic element. -/
theorem IsParabolicPoint.not_isLoxodromic {G Y : Type*} [Group G] [MulAction G Y]
    [TopologicalSpace Y] {p : Y} (hp : IsParabolicPoint G p) {g : G}
    (hg : g ∈ MulAction.stabilizer G p) : ¬ IsLoxodromic Y g := sorry

end

end TauCetiRoadmap.CoarseGeometryOfGroupsDictionary
