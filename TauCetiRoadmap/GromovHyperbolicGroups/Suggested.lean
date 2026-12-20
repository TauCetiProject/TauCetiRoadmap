import Mathlib
import TauCeti.Topology.MetricSpace.Length
import TauCeti.GroupTheory.TrivialIntersection
import TauCeti.GroupTheory.Amenable.FreeGroup
import TauCeti.GroupTheory.SurfaceGroup.Basic
import TauCeti.AlgebraicTopology.SimplicialComplex.CechRips.Basic
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Distance
import TauCeti.RepresentationTheory.Homological.FinitenessConditions.Basic
import TauCeti.GroupTheory.GraphOfGroups.Presentation
import TauCeti.Combinatorics.Graph.Serre.SpanningTree

/-!
# Gromov hyperbolic groups: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need; it is not an exhaustive checklist of the README's targets. Every definition
has a real body.

The vocabulary (quasi-isometries, geometric actions, Gromov and Rips hyperbolicity, the Gromov
boundary, hyperbolic groups, quasiconvex subgroups, convergence actions) belongs to
CoarseGeometryOfGroupsDictionary. The definitions below that it owns are copied from it verbatim
or, where its `Suggested.lean` states none, from its README in the form described there; each such
docstring names the owning section. As in the Dictionary's conventions, the word metric of a
generating family `P` lives on a type synonym of `G`, here `WordMetric P`, and is never an instance
on `G` itself. The names `IsHyperbolicWithGenerators` and `IsHyperbolicGroup` stand for
`Group.Generators.IsHyperbolicWith` and `Group.IsHyperbolic`, the names proposed for Mathlib (absent
at the pin), with the same bodies.

The boundary is the sequential Gromov boundary at a base point. Its topology is stated through
visual metrics (README 4.2): `IsVisualMetric` pins the two-sided bound, and the theorems quantify
over all visual metrics. By that bound the identity between two visual metrics is Hölder in both
directions, so all of them induce one topology. Actions of a group on the boundary of one of its
word metrics are stated as existence of an action compatible with left multiplication on
representing sequences.

The headline theorems stated here are, by README section:

* 1.2 the Švarc–Milnor lemma for coarsely geodesic spaces; 1.3 the Cayley graph as a proper
  geodesic space;
* 2.1 the comparison of `d(p, [x, y])` with `(x|y)_p`; 2.4 the hyperbolicity of `ℍ` and `ℍⁿ`;
* 3.2 the Morse lemma; 3.3 quasi-isometry invariance of hyperbolicity; 3.4 local geodesics and the
  local-to-global principle;
* 4.1 rays reach every boundary point; 4.2 existence of visual metrics and compactness of the
  boundary; 4.3 boundary extension of quasi-isometries; 4.4 elements of infinite order; 4.5 the
  boundaries of free groups, of the upper half-plane and upper half-space, and of surface groups;
* 5.1 independence of the generating family; 5.2 Dehn presentations and finite presentability,
  and the converse that a linear isoperimetric inequality gives hyperbolicity with a uniform
  constant; 5.3 the word and conjugacy problems; 5.4 contractibility of the Rips complex, type
  `FP_∞`, and type `FL` in the torsion-free case; 5.5 finitely many conjugacy classes of finite
  subgroups;
* 6.1 undistorted cyclic subgroups; 6.2 centralizers and `ℤ²`; 6.3 `E(g)`; 6.4 nonamenability;
* 7.1 the uniform convergence action on the boundary; 7.2 infinite subgroups and the Tits
  alternative; 7.6 Bowditch's characterization, with the space identified with the boundary;
* 8.1 quasiconvex iff undistorted; 8.2 intersections and limit sets; 8.3 commensurators; 8.4
  nowhere density;
* 9.2 finite height and width;
* 10.1 Gitik's ping-pong; 10.2 free products of conjugates of torsion-free subgroups;
* 11.1 quasi-isometrically embedded vertex groups of finite graphs of groups; 11.5 Bestvina–Feighn
  for almost malnormal amalgams; 11.6 Mitra's height criterion for amalgams and HNN extensions.

Headline theorems of the README that are not statable at the pins, and are not stated here:

* the compactness of the bordification `X ∪ ∂X` (README 4.1): its topology is
  CoarseGeometryOfGroupsDictionary §3.2's and has no definition at the pins; the compactness of
  `∂X` is stated through visual metrics;
* the malnormal core and the induced peripheral structure (README 9.4): the malnormal core is a
  finite family of subgroups chosen, up to conjugacy, among commensurators of minimal infinite
  intersections of conjugates; it has no definition at the pins, and its construction is not a
  simple definition;
* the Bestvina–Feighn theorem for finite graphs of groups whose hallways flare (README 11.3–11.4):
  hallways live in the vertex and edge spaces of the Cayley realization of README 1.3, which has
  no definition at the pins.
-/

noncomputable section

open Set Filter Metric TauCeti Topology
open scoped Pointwise ENNReal

universe u v w₁ w₂

namespace TauCetiRoadmap.GromovHyperbolicGroups

/-! ## Vocabulary copied from CoarseGeometryOfGroupsDictionary -/

section Dictionary

variable {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]

/-- CoarseGeometryOfGroupsDictionary §1.2: `f` is `(L, C)`-coarse Lipschitz. -/
def IsCoarseLipschitz (f : X → Y) (L C : ℝ) : Prop :=
  ∀ x x' : X, dist (f x) (f x') ≤ L * dist x x' + C

/-- CoarseGeometryOfGroupsDictionary §1.2: `f` is an `(L, C)`-quasi-isometric embedding. -/
def IsQuasiIsometricEmbedding (f : X → Y) (L C : ℝ) : Prop :=
  IsCoarseLipschitz f L C ∧ ∀ x x' : X, L⁻¹ * dist x x' - C ≤ dist (f x) (f x')

/-- CoarseGeometryOfGroupsDictionary §1.2: `f` is an `(L, C)`-quasi-isometry: it is
`(L, C)`-coarse Lipschitz with an `(L, C)`-coarse Lipschitz `C`-coarse inverse. -/
def IsQuasiIsometry (f : X → Y) (L C : ℝ) : Prop :=
  IsCoarseLipschitz f L C ∧ ∃ g : Y → X, IsCoarseLipschitz g L C ∧
    (∀ x, dist (g (f x)) x ≤ C) ∧ ∀ y, dist (f (g y)) y ≤ C

/-- CoarseGeometryOfGroupsDictionary §2.1 (copied). -/
def IsCocompactAction (G X : Type*) [SMul G X] [TopologicalSpace X] : Prop :=
  ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : G, ∃ k ∈ K, g • k = x

/-- CoarseGeometryOfGroupsDictionary §2.1 (copied). -/
def IsCoboundedAction (G X : Type*) [SMul G X] [PseudoMetricSpace X] : Prop :=
  ∃ B : Set X, Bornology.IsBounded B ∧ ∀ x : X, ∃ g : G, ∃ b ∈ B, g • b = x

/-- CoarseGeometryOfGroupsDictionary §2.2 (copied). -/
def IsMetricallyProperAction (G X : Type*) [SMul G X] [PseudoMetricSpace X] : Prop :=
  ∀ B : Set X, Bornology.IsBounded B → {g : G | ((g • ·) '' B ∩ B).Nonempty}.Finite

/-- CoarseGeometryOfGroupsDictionary §2.2 (copied): nonempty, isometric, metrically proper and
cobounded. -/
def IsGeometricAction (G X : Type*) [SMul G X] [PseudoMetricSpace X] : Prop :=
  Nonempty X ∧ IsIsometricSMul G X ∧ IsMetricallyProperAction G X ∧ IsCoboundedAction G X

/-- CoarseGeometryOfGroupsDictionary §3.1 (copied): Gromov's inequality with constant `δ`, with
Mathlib's Gromov product, base point first. The name follows `Metric.IsHyperbolicWith`, the name
proposed for Mathlib (absent at the pin). -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ x y z w : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z

/-- CoarseGeometryOfGroupsDictionary §3.1 (copied): geodesic triangles are `δ`-slim. -/
def IsRipsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ ⦃x y z : X⦄ ⦃γ₁ γ₂ γ₃ : ℝ → X⦄, IsGeodesicSegment γ₁ x y → IsGeodesicSegment γ₂ y z →
    IsGeodesicSegment γ₃ z x →
      γ₁ '' Icc 0 1 ⊆ cthickening δ (γ₂ '' Icc 0 1 ∪ γ₃ '' Icc 0 1)

/-- CoarseGeometryOfGroupsDictionary §3.2: a sequence converges at infinity if
`(x_m|x_n)_p → ∞` as `m, n → ∞`. -/
def ConvergesAtInfinity (p : X) (x : ℕ → X) : Prop :=
  Tendsto (fun mn : ℕ × ℕ => gromovProduct p (x mn.1) (x mn.2)) atTop atTop

/-- CoarseGeometryOfGroupsDictionary §3.2: equivalence of sequences converging at infinity,
`(x_n|y_n)_p → ∞`. -/
def BoundaryRel (p : X) (x y : {x : ℕ → X // ConvergesAtInfinity p x}) : Prop :=
  Tendsto (fun n => gromovProduct p (x.1 n) (y.1 n)) atTop atTop

/-- CoarseGeometryOfGroupsDictionary §3.2: the sequential Gromov boundary at the base point `p`.
For Gromov hyperbolic `X` the relation is an equivalence relation, and this is its quotient. -/
def GromovBoundary (X : Type*) [PseudoMetricSpace X] (p : X) : Type _ :=
  Quot (BoundaryRel p)

/-- The boundary point represented by a sequence converging at infinity. -/
def GromovBoundary.mk {p : X} (x : ℕ → X) (hx : ConvergesAtInfinity p x) : GromovBoundary X p :=
  Quot.mk _ ⟨x, hx⟩

/-- CoarseGeometryOfGroupsDictionary §3.2: the extended Gromov product of two boundary points,
the infimum over representatives of `liminf (x_n|y_n)_p`. -/
def boundaryGromovProduct (p : X) (ξ η : GromovBoundary X p) : ℝ≥0∞ :=
  ⨅ (x : {x : ℕ → X // ConvergesAtInfinity p x}) (_ : Quot.mk _ x = ξ)
    (y : {x : ℕ → X // ConvergesAtInfinity p x}) (_ : Quot.mk _ y = η),
      liminf (fun n => ENNReal.ofReal (gromovProduct p (x.1 n) (y.1 n))) atTop

/-- CoarseGeometryOfGroupsDictionary §4.2 (copied). -/
def IsQuasiconvex {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) (K : ℝ) :
    Prop :=
  ∀ l : List (ι × Bool), P.IsGeodesic l → P.wordProd l ∈ H →
    ∀ k : ℕ, ∃ h ∈ H, (P.wordLength ((P.wordProd (l.take k))⁻¹ * h) : ℝ) ≤ K

/-- CoarseGeometryOfGroupsDictionary §5.1 (copied). -/
def distinctTriples (G Y : Type*) [Group G] [MulAction G Y] : SubMulAction G (Fin 3 → Y) where
  carrier := {t | Function.Injective t}
  smul_mem' g _ ht := (MulAction.injective g).comp ht

/-- CoarseGeometryOfGroupsDictionary §5.1 (copied). -/
def IsConvergenceAction (G Y : Type*) [Group G] [MulAction G Y] [TopologicalSpace Y] : Prop :=
  ProperlyDiscontinuousSMul G (distinctTriples G Y)

/-- CoarseGeometryOfGroupsDictionary §5.2 (copied). -/
def IsLoxodromic {G : Type*} (Y : Type*) [Group G] [MulAction G Y] (g : G) : Prop :=
  orderOf g = 0 ∧ ∃ a b : Y, a ≠ b ∧ MulAction.fixedBy Y g = {a, b}

end Dictionary

/-! ## Definitions owned here -/

section Defs

variable {X : Type*} [PseudoMetricSpace X]

/-- README Conventions and CoarseGeometryOfGroupsDictionary §1.4: the group `G` with the word
metric `d_P(g, h) = |g⁻¹h|_P` of the generating family `P`, a type synonym of `G` carrying Mathlib's
`Group.Generators.normedGroup`, so that no word metric is an instance on `G` itself. -/
def WordMetric {G ι : Type*} [Group G] (_P : Group.Generators G ι) : Type _ := G

/-- The word metric of `P` on its type synonym. -/
instance {G ι : Type*} [Group G] (P : Group.Generators G ι) : NormedGroup (WordMetric P) :=
  P.normedGroup

/-- The identification of `G` with its word-metric synonym `WordMetric P`, as groups. -/
def WordMetric.ofGroup {G ι : Type*} [Group G] (P : Group.Generators G ι) : G ≃* WordMetric P :=
  MulEquiv.refl G

/-- README Conventions: the word metric hyperbolicity of a generating family, the body proposed for
Mathlib's `Group.Generators.IsHyperbolicWith`. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  IsHyperbolicWith (WordMetric P) δ

/-- README Conventions: a hyperbolic group, the class proposed for Mathlib as `Group.IsHyperbolic`
and the hyperbolic groups of CoarseGeometryOfGroupsDictionary §4.1. -/
class IsHyperbolicGroup (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWithGenerators :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), IsHyperbolicWithGenerators P δ

/-- README 4.3 and Dictionary §4.3: the boundary of `G` for the word metric of `P`, at the base
point `1`. -/
abbrev WordBoundary {G ι : Type*} [Group G] (P : Group.Generators G ι) : Type _ :=
  GromovBoundary (WordMetric P) (1 : WordMetric P)

/-- README 4.2: the weight `e^{−εt}` of an extended Gromov product `t ∈ [0, ∞]`, with value `0`
at `t = ∞`. -/
def visualWeight (ε : ℝ) (t : ℝ≥0∞) : ℝ :=
  if t = ⊤ then 0 else Real.exp (-ε * t.toReal)

/-- README 4.2: a metric on the boundary is a visual metric with parameter `ε` if
`k e^{−ε(ξ|η)_p} ≤ ρ(ξ, η) ≤ e^{−ε(ξ|η)_p}` for some `k > 0`. -/
def IsVisualMetric (p : X) (ε : ℝ) (m : MetricSpace (GromovBoundary X p)) : Prop :=
  ∃ k > 0, ∀ ξ η : GromovBoundary X p,
    k * visualWeight ε (boundaryGromovProduct p ξ η) ≤ m.dist ξ η ∧
      m.dist ξ η ≤ visualWeight ε (boundaryGromovProduct p ξ η)

/-- README 4.2 for word metrics: a visual metric on the boundary of `(G, d_P)`. -/
def IsWordVisualMetric {G ι : Type*} [Group G] (P : Group.Generators G ι) (ε : ℝ)
    (m : MetricSpace (WordBoundary P)) : Prop :=
  IsVisualMetric (1 : WordMetric P) ε m

/-- README 1.1: the Rips graph of `X` at scale `r`, adjacency being distance at most `r`. -/
def ripsGraph (X : Type*) [PseudoMetricSpace X] (r : ℝ) : SimpleGraph X :=
  SimpleGraph.fromRel fun x y => dist x y ≤ r

/-- README 1.1: `X` is `(r, L, C)`-coarsely geodesic: any two points are joined by an `r`-chain of
length at most `L·d(x, y) + C`. -/
def IsCoarselyGeodesic (X : Type*) [PseudoMetricSpace X] (r L C : ℝ) : Prop :=
  ∀ x y : X, ∃ w : (ripsGraph X r).Walk x y, (w.length : ℝ) ≤ L * dist x y + C

/-- README 1.5: `H` is finitely generated and undistorted in `G`. -/
def IsUndistorted {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  ∃ (n m : ℕ) (P : Group.Generators G (Fin n)) (T : Group.Generators H (Fin m)) (L C : ℝ),
    ∀ h : H, (T.wordLength h : ℝ) ≤ L * P.wordLength (h : G) + C

/-- README 3.4: `c` is a `k`-local geodesic on `[a, b]`. -/
def IsLocalGeodesic (c : ℝ → X) (a b k : ℝ) : Prop :=
  ∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |s - t| ≤ k → dist (c s) (c t) = |s - t|

/-- README 7.1: a uniform convergence action, a convergence action that is cocompact on distinct
triples (DK18, Definition 11.131). -/
def IsUniformConvergenceAction (G Y : Type*) [Group G] [MulAction G Y] [TopologicalSpace Y] :
    Prop :=
  IsConvergenceAction G Y ∧ IsCocompactAction G (distinctTriples G Y)

/-- README 7.3 and 8.2: the limit set of `H` in the boundary of `(G, d_P)`, the classes of
sequences of elements of `H` converging at infinity. README 7.3 proves that it is the Dictionary's
`limitSet` for the action of `H`. -/
def subgroupLimitSet {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) :
    Set (WordBoundary P) :=
  {ξ | ∃ (x : ℕ → WordMetric P) (hx : ConvergesAtInfinity (1 : WordMetric P) x),
    (∀ n, (WordMetric.ofGroup P).symm (x n) ∈ H) ∧ GromovBoundary.mk x hx = ξ}

/-- README 9.1: `H` is almost malnormal if `H ∩ gHg⁻¹` is finite for `g ∉ H`. -/
def IsAlmostMalnormal {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  ∀ g : G, g ∉ H → Finite ↥(H ⊓ H.map (MulAut.conj g).toMonoidHom)

open scoped Classical in
/-- README 9.1: the height of `H` (GMRS, Definition 0.2): `0` for finite `H`, otherwise the
supremum of the `n` for which `n` essentially distinct conjugates have infinite intersection. -/
def height {G : Type*} [Group G] (H : Subgroup G) : ℕ∞ :=
  if Finite H then 0 else
    ⨆ (n : ℕ) (g : Fin n → G) (_ : Pairwise fun i j => (g i)⁻¹ * g j ∉ H)
      (_ : Infinite ↥(⨅ i, H.map (MulAut.conj (g i)).toMonoidHom)), (n : ℕ∞)

open scoped Classical in
/-- README 9.1: the width of `H` (GMRS, Definition 0.3): `0` for finite `H`, otherwise the
supremum of the `n` for which `n` essentially distinct conjugates pairwise meet in infinite
subgroups. -/
def width {G : Type*} [Group G] (H : Subgroup G) : ℕ∞ :=
  if Finite H then 0 else
    ⨆ (n : ℕ) (g : Fin n → G) (_ : Pairwise fun i j => (g i)⁻¹ * g j ∉ H)
      (_ : ∀ i j, Infinite ↥(H.map (MulAut.conj (g i)).toMonoidHom ⊓
        H.map (MulAut.conj (g j)).toMonoidHom)), (n : ℕ∞)

/-- README 5.2: a Dehn presentation: every nontrivial element of the kernel has, in its reduced
word, a subword `u` such that `u ++ v` is a cyclic permutation of the reduced word of a relator or
its inverse, with `v` shorter than `u`. -/
def IsDehnPresentation {G ι : Type*} [Group G] [DecidableEq ι] (P : Group.Presentation G ι) :
    Prop :=
  ∀ w : FreeGroup ι, w ≠ 1 → w ∈ P.toGenerators.lift.ker →
    ∃ r ∈ P.rel, ∃ e : Bool, ∃ k : ℕ, ∃ u v : List (ι × Bool),
      (cond e r r⁻¹).toWord.rotate k = u ++ v ∧ v.length < u.length ∧ u <:+: w.toWord

end Defs

/-! ## Layer 1 -/

/-- README 1.2, the Švarc–Milnor lemma: a group acting geometrically on a coarsely geodesic space
is finitely generated, and every orbit map is a quasi-isometry for every finite word metric
(DK18, Theorem 8.37, for proper geodesic spaces). -/
theorem isQuasiIsometry_orbit_of_isGeometricAction {G X : Type*} [Group G] [PseudoMetricSpace X]
    [MulAction G X] {r L C : ℝ} (hX : IsCoarselyGeodesic X r L C) (h : IsGeometricAction G X) :
    Group.FG G ∧ ∀ {n : ℕ} (P : Group.Generators G (Fin n)) (x : X),
      ∃ L C : ℝ, IsQuasiIsometry (fun g : WordMetric P => (WordMetric.ofGroup P).symm g • x) L C :=
  sorry

/-- README 1.3: for a finite generating family `P`, the Cayley realization is a proper geodesic
metric space with a geometric action of `G`, containing `(G, d_P)` equivariantly and isometrically
as a `½`-dense subset. -/
theorem exists_cayleyRealization {G : Type u} [Group G] {n : ℕ} (P : Group.Generators G (Fin n)) :
    ∃ (Y : Type u) (_ : MetricSpace Y) (_ : MulAction G Y) (v : G → Y),
      IsGeodesicSpace Y ∧ ProperSpace Y ∧ IsGeometricAction G Y ∧
      (∀ g h : G, dist (v g) (v h) = (P.wordLength (g⁻¹ * h) : ℝ)) ∧
      (∀ g h : G, v (g * h) = g • v h) ∧
      ∀ y : Y, ∃ g : G, dist (v g) y ≤ 1 / 2 := sorry

/-! ## Layer 2 -/

/-- README 2.1: in a Rips `δ`-hyperbolic geodesic space with `δ ≥ 0`,
`d(p, [x, y]) ≤ (x|y)_p + 2δ` (DK18, Lemma 11.22). -/
theorem infDist_geodesic_le {X : Type*} [PseudoMetricSpace X] [IsGeodesicSpace X] {δ : ℝ}
    (hδ : 0 ≤ δ) (hX : IsRipsHyperbolicWith X δ) {x y : X} {γ : ℝ → X}
    (hγ : IsGeodesicSegment γ x y) (p : X) :
    infDist p (γ '' Icc 0 1) ≤ gromovProduct p x y + 2 * δ := sorry

/-- README 2.4: Mathlib's upper half-plane is a geodesic space. -/
theorem isGeodesicSpace_upperHalfPlane : IsGeodesicSpace UpperHalfPlane := sorry

/-- README 2.4: the upper half-plane satisfies Gromov's inequality with constant `log 24`, by
comparing the distance with `log(max(p.im, q.im, |p.re − q.re|)² / (p.im · q.im))`. -/
theorem isHyperbolicWith_upperHalfPlane : IsHyperbolicWith UpperHalfPlane (Real.log 24) := sorry

/-- README 2.4: Tau Ceti's upper half-space model of `ℍⁿ⁺¹` has `3 log 24`-slim triangles. -/
theorem isRipsHyperbolicWith_upperHalfSpace (n : ℕ) :
    IsRipsHyperbolicWith (UpperHalfSpace (EuclideanSpace ℝ (Fin n))) (3 * Real.log 24) := sorry

/-! ## Layer 3 -/

/-- README 3.2, the Morse lemma: quasi-geodesic segments in Rips `δ`-hyperbolic geodesic spaces
are uniformly Hausdorff close to geodesics with the same endpoints (DK18, Theorem 11.40). -/
theorem morse_lemma (δ L C : ℝ) : ∃ D : ℝ, ∀ (X : Type u) [PseudoMetricSpace X]
    [IsGeodesicSpace X], IsRipsHyperbolicWith X δ → ∀ (a b : ℝ) (c : Icc a b → X),
      IsQuasiIsometricEmbedding c L C → ∀ (hab : a ≤ b) (γ : ℝ → X),
        IsGeodesicSegment γ (c ⟨a, left_mem_Icc.2 hab⟩) (c ⟨b, right_mem_Icc.2 hab⟩) →
          hausdorffEDist (range c) (γ '' Icc 0 1) ≤ ENNReal.ofReal D := sorry

/-- README 3.3: a geodesic space quasi-isometrically embedded in a hyperbolic geodesic space is
hyperbolic, with a constant depending only on the constants (DK18, Corollary 11.43). The
multiplicative constant is at least `1`, as in CoarseGeometryOfGroupsDictionary §1.2. -/
theorem isHyperbolicWith_of_isQuasiIsometricEmbedding (δ L C : ℝ) (hL : 1 ≤ L) : ∃ δ' : ℝ,
    ∀ (X : Type u) (Y : Type v) [PseudoMetricSpace X] [PseudoMetricSpace Y] [IsGeodesicSpace X]
      [IsGeodesicSpace Y] (f : X → Y), IsHyperbolicWith Y δ → IsQuasiIsometricEmbedding f L C →
        IsHyperbolicWith X δ' := sorry

/-- README 3.4: for `δ ≥ 0` and `k > 8δ`, a `k`-local geodesic in a Rips `δ`-hyperbolic geodesic
space is a `((k + 4δ)/(k − 4δ), 2δ)`-quasi-geodesic (BH III.H.1.13). -/
theorem IsLocalGeodesic.isQuasiIsometricEmbedding {X : Type*} [PseudoMetricSpace X]
    [IsGeodesicSpace X] {δ k a b : ℝ} (hδ : 0 ≤ δ) (hX : IsRipsHyperbolicWith X δ)
    (hk : 8 * δ < k) {c : ℝ → X} (hc : IsLocalGeodesic c a b k) :
    IsQuasiIsometricEmbedding (fun t : Icc a b => c t) ((k + 4 * δ) / (k - 4 * δ)) (2 * δ) :=
  sorry

/-- README 3.4, the local-to-global principle: for all `δ`, `L ≥ 1` and `C ≥ 0` there are `k`,
`L'` and `C'` such that every `k`-local `(L, C)`-quasi-geodesic in a Rips `δ`-hyperbolic geodesic
space is an `(L', C')`-quasi-geodesic (Gromov, 7.2.B; Coornaert–Delzant–Papadopoulos,
Chapitre 3, Théorème 1.4). -/
theorem exists_isQuasiIsometricEmbedding_of_local (δ L C : ℝ) (hL : 1 ≤ L) (hC : 0 ≤ C) :
    ∃ k L' C' : ℝ, ∀ (X : Type u) [PseudoMetricSpace X] [IsGeodesicSpace X],
      IsRipsHyperbolicWith X δ → ∀ (a b : ℝ) (c : Icc a b → X),
        (∀ s t : Icc a b, |(s : ℝ) - t| ≤ k →
          dist (c s) (c t) ≤ L * |(s : ℝ) - t| + C ∧
            L⁻¹ * |(s : ℝ) - t| - C ≤ dist (c s) (c t)) →
        IsQuasiIsometricEmbedding c L' C' := sorry

/-! ## Layer 4 -/

section Boundary

variable {X : Type*} [PseudoMetricSpace X] [ProperSpace X] [IsGeodesicSpace X]

/-- README 4.1: in a proper geodesic Gromov hyperbolic space every boundary point is the class of
`n ↦ ρ n` for a geodesic ray `ρ` from the base point (DK18, Lemmas 11.74 and 11.103). -/
theorem exists_geodesicRay_mk {δ : ℝ} (hX : IsHyperbolicWith X δ) (p : X)
    (ξ : GromovBoundary X p) : ∃ ρ : ℝ → X, ρ 0 = p ∧
      (∀ s ≥ (0 : ℝ), ∀ t ≥ (0 : ℝ), dist (ρ s) (ρ t) = |s - t|) ∧
        ∃ h : ConvergesAtInfinity p (fun n : ℕ => ρ n), GromovBoundary.mk _ h = ξ := sorry

/-- README 4.2: visual metrics exist for small parameters (BH III.H.3.21). -/
theorem exists_isVisualMetric {δ : ℝ} (hX : IsHyperbolicWith X δ) (p : X) :
    ∃ ε₀ > 0, ∀ ε, 0 < ε → ε ≤ ε₀ → ∃ m : MetricSpace (GromovBoundary X p),
      IsVisualMetric p ε m := sorry

/-- README 4.2: the boundary is compact for every visual metric (DK18, Theorem 11.104). -/
theorem compactSpace_gromovBoundary {δ : ℝ} (hX : IsHyperbolicWith X δ) (p : X) {ε : ℝ}
    (hε : 0 < ε) [m : MetricSpace (GromovBoundary X p)] (hm : IsVisualMetric p ε m) :
    CompactSpace (GromovBoundary X p) := sorry

/-- README 4.3: a quasi-isometry of proper geodesic hyperbolic spaces induces a bijection of
boundaries, sending the class of `(x_n)` to the class of `(f x_n)`, which is a homeomorphism for
all visual metrics (DK18, Theorem 11.108). -/
theorem exists_boundaryEquiv_of_isQuasiIsometry {Y : Type*} [PseudoMetricSpace Y] [ProperSpace Y]
    [IsGeodesicSpace Y] {δ L C : ℝ} (hX : IsHyperbolicWith X δ) (hY : IsHyperbolicWith Y δ)
    {f : X → Y} (hf : IsQuasiIsometry f L C) (p : X) :
    ∃ F : GromovBoundary X p ≃ GromovBoundary Y (f p),
      (∀ (x : ℕ → X) (hx : ConvergesAtInfinity p x), ∃ hfx : ConvergesAtInfinity (f p) (f ∘ x),
        F (GromovBoundary.mk x hx) = GromovBoundary.mk _ hfx) ∧
      ∀ (εX εY : ℝ) (mX : MetricSpace (GromovBoundary X p))
        (mY : MetricSpace (GromovBoundary Y (f p))), 0 < εX → 0 < εY →
        IsVisualMetric p εX mX → IsVisualMetric (f p) εY mY →
          Continuous[mX.toUniformSpace.toTopologicalSpace, mY.toUniformSpace.toTopologicalSpace] F ∧
            Continuous[mY.toUniformSpace.toTopologicalSpace, mX.toUniformSpace.toTopologicalSpace]
              F.symm := sorry

end Boundary

/-- README 4.5: the boundary of a free group of rank `k ≥ 2` is a Cantor set, for every finite
generating family and every visual metric. -/
theorem nonempty_homeomorph_wordBoundary_freeGroup {k n : ℕ} (hk : 2 ≤ k)
    (P : Group.Generators (FreeGroup (Fin k)) (Fin n)) {ε : ℝ} (hε : 0 < ε)
    [m : MetricSpace (WordBoundary P)] (hm : IsWordVisualMetric P ε m) :
    Nonempty (WordBoundary P ≃ₜ (ℕ → Bool)) := sorry

/-- README 4.5: the boundary of Mathlib's upper half-plane is the one-point compactification of
`ℝ`, homeomorphically for every visual metric. -/
theorem nonempty_homeomorph_gromovBoundary_upperHalfPlane (p : UpperHalfPlane) {ε : ℝ}
    (hε : 0 < ε) [m : MetricSpace (GromovBoundary UpperHalfPlane p)]
    (hm : IsVisualMetric p ε m) :
    Nonempty (GromovBoundary UpperHalfPlane p ≃ₜ OnePoint ℝ) := sorry

/-- README 4.5: the boundary of Tau Ceti's upper half-space model of `ℍⁿ⁺¹` is the one-point
compactification of `ℝⁿ`, homeomorphically for every visual metric; with Mathlib's
`onePointEquivSphereOfFinrankEq` this is `∂ℍⁿ⁺¹ ≃ₜ Sⁿ`. -/
theorem nonempty_homeomorph_gromovBoundary_upperHalfSpace (n : ℕ)
    (p : UpperHalfSpace (EuclideanSpace ℝ (Fin n))) {ε : ℝ} (hε : 0 < ε)
    [m : MetricSpace (GromovBoundary (UpperHalfSpace (EuclideanSpace ℝ (Fin n))) p)]
    (hm : IsVisualMetric p ε m) :
    Nonempty (GromovBoundary (UpperHalfSpace (EuclideanSpace ℝ (Fin n))) p ≃ₜ
      OnePoint (EuclideanSpace ℝ (Fin n))) := sorry

/-- README 4.5: for `g ≥ 2`, the fundamental group of the closed orientable surface of genus `g`
is hyperbolic with boundary a circle. -/
theorem surfaceGroup_isHyperbolicGroup_and_boundary {g : ℕ} (hg : 2 ≤ g) :
    IsHyperbolicGroup (SurfaceGroup.Orientable g 0) ∧
      ∀ {n : ℕ} (P : Group.Generators (SurfaceGroup.Orientable g 0) (Fin n)) {ε : ℝ}, 0 < ε →
        ∀ [m : MetricSpace (WordBoundary P)], IsWordVisualMetric P ε m →
          Nonempty (WordBoundary P ≃ₜ Circle) := sorry

section HyperbolicGroups

variable {G : Type*} [Group G]

/-- README 4.4: an infinite hyperbolic group has an element of infinite order (Cannon's cone
types; Ghys–de la Harpe, Chapitre 8, §3). -/
theorem exists_orderOf_eq_zero [IsHyperbolicGroup G] [Infinite G] : ∃ g : G, orderOf g = 0 :=
  sorry

/-! ## Layer 5 -/

/-- README 5.1: hyperbolicity does not depend on the finite generating family. -/
theorem isHyperbolicGroup_iff {ι : Type*} [Finite ι] (P : Group.Generators G ι) :
    IsHyperbolicGroup G ↔ ∃ δ : ℝ, IsHyperbolicWithGenerators P δ := sorry

/-- README 5.1: a group acting geometrically on a geodesic Gromov hyperbolic space is
hyperbolic. -/
theorem isHyperbolicGroup_of_isGeometricAction {X : Type*} [PseudoMetricSpace X]
    [IsGeodesicSpace X] [MulAction G X] (h : IsGeometricAction G X) {δ : ℝ}
    (hX : IsHyperbolicWith X δ) : IsHyperbolicGroup G := sorry

/-- README 5.2: a hyperbolic group has a finite Dehn presentation (DK18, Lemma 11.150). -/
theorem exists_isDehnPresentation [IsHyperbolicGroup G] :
    ∃ (n : ℕ) (P : Group.Presentation G (Fin n)), P.rel.Finite ∧ IsDehnPresentation P := sorry

/-- README 5.2: hyperbolic groups are finitely presented (DK18, Corollary 11.148), by the finite
Dehn presentation of `exists_isDehnPresentation`. -/
theorem IsHyperbolicGroup.isFinitelyPresented [IsHyperbolicGroup G] :
    Group.IsFinitelyPresented G := by
  obtain ⟨n, P, hP, -⟩ := exists_isDehnPresentation (G := G)
  exact P.isFinitelyPresented hP

/-- README 5.2, the converse (BH III.H.2.9): for natural numbers `K` and `M` there is `δ` such that,
for every presentation on finitely many generators whose relators have length at most `M` and in
which every element `w` of the kernel is a product of at most `K·|w|` conjugates of relators and
their inverses, the word metric of the generators satisfies Gromov's inequality with constant
`δ`. -/
theorem exists_isHyperbolicWithGenerators_of_area_le (K M : ℕ) :
    ∃ δ : ℝ, ∀ (H : Type u) [Group H] (n : ℕ) (P : Group.Presentation H (Fin n)),
      (∀ r ∈ P.rel, r.norm ≤ M) →
      (∀ w ∈ P.toGenerators.lift.ker, ∃ l : List (FreeGroup (Fin n) × FreeGroup (Fin n)),
        l.length ≤ K * w.norm ∧ (∀ p ∈ l, p.2 ∈ P.rel ∨ p.2⁻¹ ∈ P.rel) ∧
          (l.map fun p => p.1 * p.2 * p.1⁻¹).prod = w) →
      IsHyperbolicWithGenerators P.toGenerators δ := sorry

/-- README 5.3: the word problem is solvable (DK18, Theorem 11.213). -/
theorem computablePred_wordProd_eq_one [IsHyperbolicGroup G] {n : ℕ}
    (P : Group.Generators G (Fin n)) :
    ComputablePred fun w : List (Fin n × Bool) => P.wordProd w = 1 := sorry

/-- README 5.3: the conjugacy problem is solvable (DK18, Theorem 11.213). -/
theorem computablePred_isConj [IsHyperbolicGroup G] {n : ℕ} (P : Group.Generators G (Fin n)) :
    ComputablePred fun uv : List (Fin n × Bool) × List (Fin n × Bool) =>
      IsConj (P.wordProd uv.1) (P.wordProd uv.2) := sorry

/-- README 5.4: the Rips complex at a large scale, Tau Ceti's `ripsComplex` of the word metric
with faces of diameter at most `d`, has contractible geometric realization (BH III.Γ.3.23;
DK18, Theorem 11.211). The hypothesis is the Rips constant of the Cayley realization (README 1.3),
stated here through `(G, d_P)` with the constant of README 1.3's transfer. -/
theorem contractibleSpace_ripsComplex {G : Type u} [Group G] {n : ℕ}
    (P : Group.Generators G (Fin n)) {δ : ℝ} (hδ : 0 ≤ δ) (hP : IsHyperbolicWithGenerators P δ)
    {d : ℝ} (hd : 12 * (δ + 3) + 2 ≤ d) :
    ContractibleSpace (AbstractSimplicialComplex.Realization
      (PreAbstractSimplicialComplex.toAbstractSimplicialComplex (WordMetric P)
        (ripsComplex (fun g : WordMetric P => g) (d / 2)) fun _ =>
          singleton_mem_ripsComplex.2 (by linarith))) := sorry

/-- README 5.4: a hyperbolic group is of type `FP_∞` over `ℤ`, through the cellular chains of a
contractible Rips complex with finite stabilizers and finitely many orbits of cells. -/
theorem isOfTypeFPn_top_of_isHyperbolicGroup {G : Type} [Group G] [IsHyperbolicGroup G] :
    IsOfTypeFPn ℤ G ⊤ := sorry

/-- README 5.4: a torsion-free hyperbolic group acts freely on its Rips complex, so it is of type
`FL` over every commutative ring. -/
theorem isOfTypeFL_of_isMulTorsionFree {G : Type} [Group G] [IsHyperbolicGroup G]
    [IsMulTorsionFree G] (R : Type) [CommRing R] : IsOfTypeFL R G := sorry

/-- README 5.5: a hyperbolic group has finitely many conjugacy classes of finite subgroups
(DK18, Theorem 11.212). -/
theorem finite_conjClasses_finite_subgroups [IsHyperbolicGroup G] :
    ∃ S : Finset (Subgroup G), ∀ K : Subgroup G, Finite K →
      ∃ L ∈ S, ∃ g : G, K = L.map (MulAut.conj g).toMonoidHom := sorry

/-! ## Layer 6 -/

/-- README 6.1: an element of infinite order generates an undistorted subgroup. -/
theorem isUndistorted_zpowers [IsHyperbolicGroup G] {g : G} (hg : orderOf g = 0) :
    IsUndistorted (Subgroup.zpowers g) := sorry

/-- README 6.2: centralizers of elements of infinite order are virtually cyclic. -/
theorem isVirtuallyCyclic_centralizer [IsHyperbolicGroup G] {g : G} (hg : orderOf g = 0) :
    Group.IsVirtuallyCyclic (Subgroup.centralizer {g}) := sorry

/-- README 6.2: a hyperbolic group contains no copy of `ℤ²`. -/
theorem not_exists_injective_int_prod_int [IsHyperbolicGroup G] :
    ¬ ∃ φ : Multiplicative (ℤ × ℤ) →* G, Function.Injective φ := sorry

/-- README 6.3: for `g` of infinite order, `E(g)`, the commensurator of `⟨g⟩`, is virtually cyclic
and almost malnormal. -/
theorem elementarySubgroup_isVirtuallyCyclic_and_isAlmostMalnormal [IsHyperbolicGroup G] {g : G}
    (hg : orderOf g = 0) :
    Group.IsVirtuallyCyclic (Subgroup.Commensurable.commensurator (Subgroup.zpowers g)) ∧
      IsAlmostMalnormal (Subgroup.Commensurable.commensurator (Subgroup.zpowers g)) := sorry

/-- README 7.2: every infinite subgroup of a hyperbolic group contains an element of infinite
order. -/
theorem exists_mem_orderOf_eq_zero [IsHyperbolicGroup G] (H : Subgroup G) [Infinite H] :
    ∃ g ∈ H, orderOf g = 0 := sorry

/-- README 7.2, the Tits alternative: every subgroup is finite, virtually infinite cyclic, or
contains a free group of rank two. -/
theorem tits_alternative [IsHyperbolicGroup G] (H : Subgroup G) :
    Finite H ∨ Group.IsVirtuallyCyclic H ∨
      ∃ φ : FreeGroup (Fin 2) →* H, Function.Injective φ := sorry

/-- README 6.4: a non-elementary hyperbolic group is not amenable as a discrete group. -/
theorem not_amenable [IsHyperbolicGroup G] [TopologicalSpace G] [DiscreteTopology G]
    (hG : ¬ Group.IsVirtuallyCyclic G) : ¬ Amenable G := sorry

/-! ## Layer 7 -/

/-- README 7.1 (Freden, Tukia; DK18, Corollary 11.133): a non-elementary hyperbolic group acts
on its boundary, compatibly with left multiplication on representing sequences, as a uniform
convergence group for every visual metric. -/
theorem exists_isUniformConvergenceAction [IsHyperbolicGroup G] (hG : ¬ Group.IsVirtuallyCyclic G)
    {n : ℕ} (P : Group.Generators G (Fin n)) :
    ∃ _ : MulAction G (WordBoundary P),
      (∀ (g : G) (x : ℕ → WordMetric P) (hx : ConvergesAtInfinity (1 : WordMetric P) x),
        ∃ hgx : ConvergesAtInfinity (1 : WordMetric P) (fun k => WordMetric.ofGroup P g * x k),
          g • (GromovBoundary.mk x hx : WordBoundary P) = GromovBoundary.mk _ hgx) ∧
      ∀ {ε : ℝ} [m : MetricSpace (WordBoundary P)], 0 < ε → IsWordVisualMetric P ε m →
        IsUniformConvergenceAction G (WordBoundary P) := sorry

end HyperbolicGroups

/-- README 7.6, Bowditch's characterization (Bowditch 1998, Theorem 0.1; DK18, Theorem 11.134): a
group acting faithfully as a uniform convergence group on a perfect compact metrizable space `Y`
with more than one point is hyperbolic and not virtually cyclic, and `Y` is equivariantly
homeomorphic to its boundary, for every finite generating family and every visual metric. -/
theorem isHyperbolicGroup_of_isUniformConvergenceAction {G Y : Type*} [Group G]
    [TopologicalSpace Y] [CompactSpace Y] [TopologicalSpace.MetrizableSpace Y] [PerfectSpace Y]
    [Nontrivial Y] [MulAction G Y] [ContinuousConstSMul G Y] [FaithfulSMul G Y]
    (h : IsUniformConvergenceAction G Y) :
    IsHyperbolicGroup G ∧ ¬ Group.IsVirtuallyCyclic G ∧
      ∀ {n : ℕ} (P : Group.Generators G (Fin n)) {ε : ℝ} [m : MetricSpace (WordBoundary P)],
        0 < ε → IsWordVisualMetric P ε m →
          ∃ _ : MulAction G (WordBoundary P),
            (∀ (g : G) (x : ℕ → WordMetric P) (hx : ConvergesAtInfinity (1 : WordMetric P) x),
              ∃ hgx : ConvergesAtInfinity (1 : WordMetric P)
                  (fun k => WordMetric.ofGroup P g * x k),
                g • (GromovBoundary.mk x hx : WordBoundary P) = GromovBoundary.mk _ hgx) ∧
            ∃ e : Y ≃ₜ WordBoundary P, ∀ (g : G) (y : Y), e (g • y) = g • e y := sorry

/-! ## Layer 8 -/

section Quasiconvex

variable {G : Type*} [Group G] [IsHyperbolicGroup G] {n : ℕ} (P : Group.Generators G (Fin n))

/-- README 8.1: a subgroup of a hyperbolic group is quasiconvex iff it is finitely generated and
undistorted. -/
theorem exists_isQuasiconvex_iff_isUndistorted (H : Subgroup G) :
    (∃ K, IsQuasiconvex P H K) ↔ IsUndistorted H := sorry

/-- README 8.2: intersections of quasiconvex subgroups are quasiconvex (GMRS, Lemma 2.7). -/
theorem IsQuasiconvex.inf {H H' : Subgroup G} {K K' : ℝ} (hH : IsQuasiconvex P H K)
    (hH' : IsQuasiconvex P H' K') : ∃ K'', IsQuasiconvex P (H ⊓ H') K'' := sorry

/-- README 8.2: `Λ(H ∩ H') = ΛH ∩ ΛH'` for quasiconvex `H, H'` (GMRS, Lemma 2.6). -/
theorem subgroupLimitSet_inf {H H' : Subgroup G} {K K' : ℝ} (hH : IsQuasiconvex P H K)
    (hH' : IsQuasiconvex P H' K') :
    subgroupLimitSet P (H ⊓ H') = subgroupLimitSet P H ∩ subgroupLimitSet P H' := sorry

/-- README 8.3: an infinite quasiconvex subgroup has finite index in its commensurator
(GMRS, Lemma 2.9; Kapovich–Short). -/
theorem finiteIndex_commensurator {H : Subgroup G} {K : ℝ} (hH : IsQuasiconvex P H K)
    (hinf : Infinite H) :
    (H.subgroupOf (Subgroup.Commensurable.commensurator H)).FiniteIndex := sorry

/-- README 8.4: in a non-elementary hyperbolic group, the limit set of a quasiconvex subgroup of
infinite index is nowhere dense for every visual metric (Halder–Sardar, Lemma 4.2). -/
theorem isNowhereDense_subgroupLimitSet (hG : ¬ Group.IsVirtuallyCyclic G) {H : Subgroup G}
    {K : ℝ} (hH : IsQuasiconvex P H K) (hi : H.index = 0) {ε : ℝ} (hε : 0 < ε)
    [m : MetricSpace (WordBoundary P)] (hm : IsWordVisualMetric P ε m) :
    IsNowhereDense (subgroupLimitSet P H) := sorry

/-! ## Layer 9 -/

/-- README 9.2: quasiconvex subgroups have finite height and finite width (GMRS, Theorem 2.2 and
Main Theorem). -/
theorem height_lt_top_and_width_lt_top {H : Subgroup G} {K : ℝ} (hH : IsQuasiconvex P H K) :
    height H < ⊤ ∧ width H < ⊤ := sorry

/-! ## Layer 10 -/

/-- README 10.1, Gitik's ping-pong (Gitik, Theorem 1): there is `C`, depending on `P`, `δ` and
`K`, such that for `K`-quasiconvex `A, B` with `L = A ∩ B` and subgroups `A₁ ≤ A`, `B₁ ≤ B` with
`A₁ ∩ B₁ = L` whose elements of length at most `C` lie in `L`, no alternating product of elements
of `A₁ ∖ L` and `B₁ ∖ L` lies in `L` (the natural map `A₁ ∗_L B₁ → G` is injective), and
`⟨A₁, B₁⟩` is quasiconvex when `A₁` and `B₁` are. -/
theorem gitik_ping_pong {δ : ℝ} (hδ : IsHyperbolicWithGenerators P δ) (K : ℝ) :
    ∃ C : ℝ, ∀ A B A₁ B₁ : Subgroup G, IsQuasiconvex P A K → IsQuasiconvex P B K →
      A₁ ≤ A → B₁ ≤ B → A₁ ⊓ B₁ = A ⊓ B →
      (∀ x : G, (x ∈ A₁ ∨ x ∈ B₁) → (P.wordLength x : ℝ) ≤ C → x ∈ A ⊓ B) →
      (∀ l : List G, l ≠ [] → (∀ x ∈ l, (x ∈ A₁ ∨ x ∈ B₁) ∧ x ∉ A ⊓ B) →
        l.IsChain (fun x y => (x ∈ A₁ ∧ y ∈ B₁) ∨ (x ∈ B₁ ∧ y ∈ A₁)) → l.prod ∉ A ⊓ B) ∧
      ((∃ K₁, IsQuasiconvex P A₁ K₁) → (∃ K₂, IsQuasiconvex P B₁ K₂) →
        ∃ K', IsQuasiconvex P (A₁ ⊔ B₁) K') := sorry

/-- README 10.2, the ping-pong step in the proof of Agol's Lemma 4.1, for torsion-free subgroups:
in a non-elementary hyperbolic group, which may have torsion, given torsion-free quasiconvex
subgroups `H₀, …, Hₘ` of infinite index and a finite `F` disjoint from `H₀`, some conjugates
`gᵢHᵢgᵢ⁻¹` (with `g₀ = 1`) generate a quasiconvex subgroup disjoint from `F` which is their free
product. -/
theorem exists_conj_free_product (hG : ¬ Group.IsVirtuallyCyclic G) {m : ℕ}
    (H : Fin (m + 1) → Subgroup G) (hqc : ∀ i, ∃ K, IsQuasiconvex P (H i) K)
    (hi : ∀ i, (H i).index = 0) (htf : ∀ i, IsMulTorsionFree (H i)) (F : Finset G)
    (hF : ∀ f ∈ F, f ∉ H 0) :
    ∃ g : Fin (m + 1) → G, g 0 = 1 ∧
      (∃ K, IsQuasiconvex P (⨆ i, (H i).map (MulAut.conj (g i)).toMonoidHom) K) ∧
      (∀ f ∈ F, f ∉ ⨆ i, (H i).map (MulAut.conj (g i)).toMonoidHom) ∧
      Function.Injective (Monoid.CoprodI.lift
        (fun i => ((H i).map (MulAut.conj (g i)).toMonoidHom).subtype)) := sorry

end Quasiconvex

/-! ## Layer 11 -/

/-- README 11.1 (AGM16, Lemma 3.20): let `G` be the fundamental group of a finite graph of groups
`𝔸` over a Serre graph `Γ`, read through a spanning tree `T` as Tau Ceti's `π₁(𝔸, T)`. If `G` is
finitely generated and every edge group is undistorted in `G`, every vertex group is undistorted
in `G`. -/
theorem isUndistorted_range_of_of_isUndistorted_edge {Γ : SerreGraph.{u, v}} [Finite Γ.V]
    [Finite Γ.E] (𝔸 : GraphOfGroups.{u, v, w₁, w₂} Γ) (T : Γ.SpanningTree)
    [Group.FG (GraphOfGroups.π₁Tree 𝔸 T.darts)]
    (h : ∀ e : Γ.E, IsUndistorted
      ((GraphOfGroups.π₁Tree.of (𝔸 := 𝔸) T.darts (Γ.tgt e)).comp (𝔸.ω e)).range)
    (a : Γ.V) : IsUndistorted (GraphOfGroups.π₁Tree.of (𝔸 := 𝔸) T.darts a).range := sorry

section Combination

variable {C : Type*} [Group C] {A : Bool → Type*} [∀ i, Group (A i)] (φ : ∀ i, C →* A i)

/-- README 11.5 (Bestvina–Feighn, Corollary 7; Kapovich 2001): an amalgam of hyperbolic groups
along a subgroup quasiconvex in both factors and almost malnormal in one is hyperbolic. -/
theorem isHyperbolicGroup_pushoutI_of_isAlmostMalnormal [∀ i, IsHyperbolicGroup (A i)]
    (hφ : ∀ i, Function.Injective (φ i))
    (hqc : ∀ i, ∃ (n : ℕ) (P : Group.Generators (A i) (Fin n)) (K : ℝ),
      IsQuasiconvex P (φ i).range K)
    (hmal : IsAlmostMalnormal (φ true).range) : IsHyperbolicGroup (Monoid.PushoutI φ) := sorry

/-- README 11.6 (Mitra, Theorem 4.6), for an amalgam: in a hyperbolic amalgam of hyperbolic groups
along a hyperbolic subgroup whose inclusions are undistorted, the edge group is quasiconvex iff it
has finite height. -/
theorem exists_isQuasiconvex_base_iff_height_lt_top [IsHyperbolicGroup (Monoid.PushoutI φ)]
    [IsHyperbolicGroup C] [∀ i, IsHyperbolicGroup (A i)] (hφ : ∀ i, Function.Injective (φ i))
    (hund : ∀ i, IsUndistorted (φ i).range) :
    (∃ (n : ℕ) (P : Group.Generators (Monoid.PushoutI φ) (Fin n)) (K : ℝ),
      IsQuasiconvex P (Monoid.PushoutI.base φ).range K) ↔
      height (Monoid.PushoutI.base φ).range < ⊤ := sorry

end Combination

/-- README 11.6 (Mitra, Theorem 4.6), for an HNN extension `A ∗_C` with stable letter conjugating
`C` to `D = ψ(C)`: if the extension is hyperbolic, `A` and `C` are hyperbolic and `C` and `D` are
undistorted in `A`, the edge group is quasiconvex iff it has finite height. -/
theorem exists_isQuasiconvex_hnn_iff_height_lt_top {A : Type*} [Group A] {C D : Subgroup A}
    (ψ : C ≃* D) [IsHyperbolicGroup (HNNExtension A C D ψ)] [IsHyperbolicGroup A]
    [IsHyperbolicGroup C] (hC : IsUndistorted C) (hD : IsUndistorted D) :
    (∃ (n : ℕ) (P : Group.Generators (HNNExtension A C D ψ) (Fin n)) (K : ℝ),
      IsQuasiconvex P (C.map (HNNExtension.of (φ := ψ))) K) ↔
      height (C.map (HNNExtension.of (φ := ψ))) < ⊤ := sorry

end TauCetiRoadmap.GromovHyperbolicGroups
