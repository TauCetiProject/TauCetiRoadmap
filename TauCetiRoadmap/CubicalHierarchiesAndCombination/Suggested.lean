import Mathlib
import TauCeti.Combinatorics.Graph.Serre.Convex.Basic
import TauCeti.GroupTheory.GTree.Basic
import TauCeti.GroupTheory.TrivialIntersection

/-!
# Cubical hierarchies and combination theorems: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable at the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the definitions they need; every definition has a real body.

A graph of groups structure on a subgroup `H` of `G` (README 2.1) is a `Splitting G H`: an action
of `H` without inversions on a tree (Tau Ceti's `TauCeti.GTree`) with finitely many orbits of
vertices and darts, and a chosen vertex over each vertex of the quotient graph. Its vertex groups
are the stabilizers of the chosen vertices and its edge groups the stabilizers of all darts, as
subgroups of `G`; Tau Ceti's structure theorem (`TauCeti/GroupTheory/GTree/QuotientGraphOfGroups`)
identifies `H` with the fundamental group of the quotient graph of groups. A `Hierarchy G H`
(README 2.2) is a finite tree of splittings: a leaf, or a splitting of `H` with a hierarchy of
each vertex group. Hierarchies of groups are faithful by construction.

The vocabulary of other roadmaps is copied into the marked sections below, the bodies verbatim,
each with a docstring naming its owner, and is owned there; README Layer 0 states what this roadmap
uses of it:

* `relators`, `RightAngledArtinGroup` and `of` from RightAngledArtinGroups;
* cube complexes, nonpositive curvature and CAT(0) cube complexes from
  PolyhedralAndCubicalComplexesDictionary, and cubical actions, intervals and convex sets of graphs
  from CATZeroCubeComplexes, as copied there;
* the profinite topology and separability from ResidualFinitenessAndSubgroupSeparability; a
  subgroup is separable when its carrier is, and the statements below say so through
  `IsSeparable (H : Set G)`;
* hyperbolicity from CoarseGeometryOfGroupsDictionary as copied in GromovHyperbolicGroups, and
  undistorted and almost malnormal subgroups from GromovHyperbolicGroups;
* `cayleyGraph`, `IsConvexSubgroup` and `IsVirtuallyConvexInRAAG` from
  RightAngledArtinGroupsAndSpecialCubeComplexes.

Malnormal subgroups are Tau Ceti's `TauCeti.IsTISubgroup`. Virtually compact special groups are
stated through RightAngledArtinGroupsAndSpecialCubeComplexes's stand-in `IsVirtuallyConvexInRAAG`
(equivalent by README 0.9). In a hyperbolic group quasiconvex subgroups are the undistorted ones
(README 0.1), so quasiconvexity is stated as `IsUndistorted`. A relatively hyperbolic structure
`(G, P)` on a hyperbolic group is stated in its equivalent form (README 0.5): a finite almost
malnormal family of quasiconvex subgroups.

Two headline theorems are not statable at the pins:

* the Haglund–Wise combination theorem (README 7.7), with its form for actions with torsion (7.8)
  and its consequence that a compact nonpositively curved cube complex with hyperbolic fundamental
  group and separable hyperplane subgroups is virtually special (7.9): hyperplanes of cube
  complexes, their carriers and the complex cut along a hyperplane have no Lean form in the copied
  vocabulary; their group-theoretic consequences appear here through Layers 8 to 10;
* the cubulation of uniform lattices in `Isom(ℍⁿ)` with many totally geodesic hyperplanes
  (README 10.2): neither pinned library has hyperbolic `n`-space, its isometry group or its totally
  geodesic hyperplanes.

Graphs and hierarchies of spaces (README Layer 1) are stated in the README against GraphsOfSpaces
and are not repeated here.
-/
noncomputable section

open Set Metric Topology
open scoped Pointwise commutatorElement

universe u

namespace TauCetiRoadmap.CubicalHierarchiesAndCombination

/-! ## Copied from RightAngledArtinGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
RightAngledArtinGroups, §1.1, and are owned there. -/

section RightAngledArtinGroups

variable {V : Type*}

/-- RightAngledArtinGroups §1.1 (copied): the relators, the commutators of adjacent
generators. -/
def relators (Γ : SimpleGraph V) : Set (FreeGroup V) :=
  {r | ∃ v w, Γ.Adj v w ∧ r = ⁅FreeGroup.of v, FreeGroup.of w⁆}

/-- RightAngledArtinGroups §1.1 (copied): the right-angled Artin group of a graph. -/
abbrev RightAngledArtinGroup (Γ : SimpleGraph V) : Type _ :=
  PresentedGroup (relators Γ)

/-- RightAngledArtinGroups §1.1 (copied): the generator of a vertex. -/
def of (Γ : SimpleGraph V) (v : V) : RightAngledArtinGroup Γ :=
  PresentedGroup.of v


end RightAngledArtinGroups

/-! ## Copied from PolyhedralAndCubicalComplexesDictionary and CATZeroCubeComplexes

The definitions in this section are copied verbatim from the `Suggested.lean` of
CATZeroCubeComplexes. Those up to `IsCAT0` are owned by
PolyhedralAndCubicalComplexesDictionary, §§4.1, 5.2, 6.3, 7.1 and 7.2,
and the cubical actions, `interval` and `IsConvexSet` by CATZeroCubeComplexes (its Conventions
and §1.1). The section references in their docstrings are to the owners' READMEs. -/

section CubeComplexes

/-- The unit cube `[0,1]^k` in `EuclideanSpace ℝ (Fin k)` (README 4.1). -/
def unitCube (k : ℕ) : Set (EuclideanSpace ℝ (Fin k)) :=
  {x | ∀ i, x i ∈ Set.Icc (0 : ℝ) 1}

/-- The face of the unit cube `[0,1]^k` cut out by `f` (README 4.1): a coordinate `i` with
`f i = some b` is fixed, at `1` when `b` is `true` and at `0` when it is `false`, and a coordinate
with `f i = none` is free. Every nonempty face of the cube is `cubeFace f` for exactly one `f`. -/
def cubeFace {k : ℕ} (f : Fin k → Option Bool) : Set (unitCube k) :=
  {x | ∀ i b, f i = some b → x.1 i = if b then 1 else 0}

/-- The relative interior of `cubeFace f` (README 1.2): its points whose free coordinates lie in
the open interval `(0,1)`. The relative interiors of the faces partition the cube. -/
def cubeFaceInterior {k : ℕ} (f : Fin k → Option Bool) : Set (unitCube k) :=
  {x | x ∈ cubeFace f ∧ ∀ i, f i = none → x.1 i ∈ Set.Ioo (0 : ℝ) 1}

/-- A cube complex (README 2.1 and 4.1): unit cubes `[0,1]^(dim i)` indexed by a type `Index` of
any universe, with no finiteness or dimension bound, and an equivalence relation `rel` on the
disjoint union of the cubes such that (a) no two distinct points of the relative interior of one
face of one cube are identified, and (b) two identified points of the relative interiors of faces
`F` and `F'` are matched by an isometry `h : F ≃ᵢ F'` along which every point of `F` is identified
with its image. Two different faces of one cube may be glued, as in the one-square torus. -/
structure CubeComplex where
  /-- The type indexing the cubes. -/
  Index : Type u
  /-- The dimension of each cube. -/
  dim : Index → ℕ
  /-- The gluing relation on the disjoint union of the cubes. -/
  rel : Setoid (Σ i : Index, unitCube (dim i))
  /-- Condition (a) of README 2.1: the quotient map is injective on the relative interior of every
  face of every cube. -/
  injOn_cubeFaceInterior (i : Index) (f : Fin (dim i) → Option Bool) (x y : unitCube (dim i)) :
    x ∈ cubeFaceInterior f → y ∈ cubeFaceInterior f → rel ⟨i, x⟩ ⟨i, y⟩ → x = y
  /-- Condition (b) of README 2.1: identified points of the relative interiors of two faces are
  matched by an isometry of the faces that commutes with the quotient map. -/
  exists_isometryEquiv (i j : Index) (f : Fin (dim i) → Option Bool)
    (g : Fin (dim j) → Option Bool) (x : cubeFace f) (y : cubeFace g) :
    x.1 ∈ cubeFaceInterior f → y.1 ∈ cubeFaceInterior g → rel ⟨i, x.1⟩ ⟨j, y.1⟩ →
      ∃ h : cubeFace f ≃ᵢ cubeFace g, h x = y ∧ ∀ z : cubeFace f, rel ⟨i, z.1⟩ ⟨j, (h z).1⟩

namespace CubeComplex

/-- The space of a cube complex: the quotient of the disjoint union of its cubes by the gluing
relation, with the quotient topology, which is the weak topology of README 2.2. -/
abbrev Space (X : CubeComplex.{u}) : Type u :=
  Quotient X.rel

/-- The quotient map `p` from the disjoint union of the cubes onto the space (README 2.1). -/
abbrev proj (X : CubeComplex.{u}) : (Σ i : X.Index, unitCube (X.dim i)) → X.Space :=
  Quotient.mk X.rel

/-- A vertex of a cube complex: the image of a vertex of one of its cubes, a point of the cube all
of whose coordinates are `0` or `1` (README 3.1, 4.1). -/
def IsVertex (X : CubeComplex.{u}) (x : X.Space) : Prop :=
  ∃ (i : X.Index) (c : unitCube (X.dim i)), (∀ l, c.1 l = 0 ∨ c.1 l = 1) ∧ X.proj ⟨i, c⟩ = x

/-- The simple graph of the 1-skeleton on the points of a cube complex (README 4.1, 7.3): two
distinct points are adjacent when they are the images of two vertices of one cube that differ in
exactly one coordinate, the two ends of an edge. Points that are not vertices are isolated. Loops
and multiple edges of the 1-skeleton graph are forgotten, which changes no distance. -/
def oneSkeleton (X : CubeComplex.{u}) : SimpleGraph X.Space :=
  SimpleGraph.fromRel fun x y => ∃ (i : X.Index) (a b : unitCube (X.dim i)),
    (∀ l, a.1 l = 0 ∨ a.1 l = 1) ∧ (∀ l, b.1 l = 0 ∨ b.1 l = 1) ∧
    (∃ l, a.1 l ≠ b.1 l ∧ ∀ l', l' ≠ l → a.1 l' = b.1 l') ∧
    X.proj ⟨i, a⟩ = x ∧ X.proj ⟨i, b⟩ = y

/-- A corner simplex of a cube complex (README 5.2): a cube `idx`, a vertex of that cube, given by
its coordinates (`true` for `1`, `false` for `0`), and a set `dirs` of coordinate directions,
standing for the face of the cube through the vertex whose free coordinates are those in `dirs`.
When `dirs` is nonempty it is the simplex of the vertex link at the image of the vertex spanned by
the edges of that face at the vertex; when `dirs` is a singleton it is a germ. -/
structure Corner (X : CubeComplex.{u}) where
  /-- The cube. -/
  idx : X.Index
  /-- The coordinates of the vertex. -/
  vertex : Fin (X.dim idx) → Bool
  /-- The free directions of the face. -/
  dirs : Finset (Fin (X.dim idx))

/-- The face of the cube of a corner, as a `cubeFace`: free in the directions `dirs`, equal to the
vertex in the others. -/
def Corner.face {X : CubeComplex.{u}} (a : X.Corner) : Fin (X.dim a.idx) → Option Bool :=
  fun l => if l ∈ a.dirs then none else some (a.vertex l)

/-- The germ of a corner in the direction `l`: the edge of its cube at its vertex in the direction
`l`, a vertex of the vertex link (README 5.2). -/
def Corner.germ {X : CubeComplex.{u}} (a : X.Corner) (l : Fin (X.dim a.idx)) : X.Corner :=
  ⟨a.idx, a.vertex, {l}⟩

/-- Two corner simplices are the same simplex of the vertex link (README 5.2): an isometry
between their faces carries the vertex of the first to the vertex of the second, and every point
of the first face is identified with its image. Such an isometry is the canonical isometry of
README 2.1. -/
def CornerRel (X : CubeComplex.{u}) (a b : X.Corner) : Prop :=
  ∃ h : cubeFace a.face ≃ᵢ cubeFace b.face,
    (∀ z : cubeFace a.face, (∀ l, z.1.1 l = if a.vertex l then 1 else 0) →
      ∀ l, (h z).1.1 l = if b.vertex l then 1 else 0) ∧
    ∀ z : cubeFace a.face, X.rel ⟨a.idx, z.1⟩ ⟨b.idx, (h z).1⟩

/-- The corner simplex `b` has, up to `CornerRel`, exactly the germs in `A`: every germ of `b` is
the same germ as a member of `A`, and every member of `A` the same germ as a germ of `b`. -/
def SpansGerms (X : CubeComplex.{u}) (b : X.Corner) (A : Set X.Corner) : Prop :=
  (∀ l ∈ b.dirs, ∃ e ∈ A, X.CornerRel (b.germ l) e) ∧
    ∀ e ∈ A, ∃ l ∈ b.dirs, X.CornerRel (b.germ l) e

/-- A combinatorial map of cube complexes (README 6.3): a map of the spaces that carries every
cube of `X` by an isometry onto a face of a cube of `Y`, compatibly with the quotient maps. The
face need not be a cube of the index family of `Y`. -/
def IsCombinatorialMap (X : CubeComplex.{u}) (Y : CubeComplex.{v}) (f : X.Space → Y.Space) :
    Prop :=
  ∀ i : X.Index, ∃ (j : Y.Index) (G : Fin (Y.dim j) → Option Bool)
    (g : unitCube (X.dim i) ≃ᵢ cubeFace G),
      ∀ z : unitCube (X.dim i), f (X.proj ⟨i, z⟩) = Y.proj ⟨j, (g z).1⟩

/-- A nonpositively curved cube complex (README 7.1): every vertex link is simplicial and flag.
Read through corners, this says: the germs of a corner in two distinct directions are distinct
germs; two corner simplices with the same germs are the same simplex; and a finite nonempty set
of germs any two of which are germs of one corner simplex is the set of germs of a corner
simplex. -/
def IsNonpositivelyCurved (X : CubeComplex.{u}) : Prop :=
  (∀ (a : X.Corner) (l l' : Fin (X.dim a.idx)), l ≠ l' → ¬ X.CornerRel (a.germ l) (a.germ l')) ∧
  (∀ a b : X.Corner, a.dirs.Nonempty →
    X.SpansGerms b {e | ∃ l ∈ a.dirs, e = a.germ l} → X.CornerRel a b) ∧
  ∀ A : Finset X.Corner, A.Nonempty → (∀ e ∈ A, e.dirs.card = 1) →
    (∀ e ∈ A, ∀ e' ∈ A, ∃ b : X.Corner, X.SpansGerms b {e, e'}) →
      ∃ b : X.Corner, X.SpansGerms b ↑A

/-- A CAT(0) cube complex (README 7.2): a nonpositively curved cube complex that is simply
connected for the weak topology. Mathlib's `SimplyConnectedSpace` includes nonemptiness and
path-connectedness; no local finiteness or finite dimension is assumed. -/
def IsCAT0 (X : CubeComplex.{u}) : Prop :=
  X.IsNonpositivelyCurved ∧ SimplyConnectedSpace X.Space

/-- CATZeroCubeComplexes Conventions: a cubical action, all of whose values are combinatorial
maps (PolyhedralAndCubicalComplexesDictionary §7.4). -/
def IsCubicalAction (X : CubeComplex.{u}) {G : Type*} [Group G] (ρ : G →* Equiv.Perm X.Space) :
    Prop :=
  ∀ g, X.IsCombinatorialMap X (ρ g)

/-- CATZeroCubeComplexes Conventions: a proper cubical action, for which only finitely many
elements move a vertex a bounded combinatorial distance. -/
def IsProperCubicalAction (X : CubeComplex.{u}) {G : Type*} [Group G]
    (ρ : G →* Equiv.Perm X.Space) : Prop :=
  ∀ x, X.IsVertex x → ∀ r : ℕ, {g | X.oneSkeleton.dist x (ρ g x) ≤ r}.Finite

/-- CATZeroCubeComplexes Conventions: a cocompact cubical action, whose translates of one compact
set cover the space. -/
def IsCocompactCubicalAction (X : CubeComplex.{u}) {G : Type*} [Group G]
    (ρ : G →* Equiv.Perm X.Space) : Prop :=
  ∃ K : Set X.Space, IsCompact K ∧ ⋃ g, ρ g '' K = univ

end CubeComplex

variable {V : Type*}

/-- CATZeroCubeComplexes 1.1 (copied): the interval `I(x, y)`, the vertices on geodesics from `x`
to `y`. -/
def interval (Γ : SimpleGraph V) (x y : V) : Set V :=
  {z | Γ.dist x z + Γ.dist z y = Γ.dist x y}

/-- CATZeroCubeComplexes Conventions (copied): a convex set of vertices, containing the interval
between any two of its points. -/
def IsConvexSet (Γ : SimpleGraph V) (S : Set V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, interval Γ x y ⊆ S

end CubeComplexes

/-! ## Copied from ResidualFinitenessAndSubgroupSeparability

The definitions in this section are copied verbatim from the `Suggested.lean` of
ResidualFinitenessAndSubgroupSeparability, §§1.1 and 1.2, and are owned there. -/

section ResidualFinitenessAndSubgroupSeparability

variable {G : Type*} [Group G]

/-- ResidualFinitenessAndSubgroupSeparability 1.1 (copied): the profinite topology, generated by
the left cosets of the finite-index subgroups. It is a definition, never an instance. -/
@[instance_reducible]
def profiniteTopology (G : Type*) [Group G] : TopologicalSpace G :=
  TopologicalSpace.generateFrom
    {S | ∃ (K : Subgroup G) (g : G), K.FiniteIndex ∧ S = g • (K : Set G)}

/-- ResidualFinitenessAndSubgroupSeparability 1.2 (copied): a subset is separable when it is
closed in the profinite topology. -/
def IsSeparable (S : Set G) : Prop := IsClosed[profiniteTopology G] S

end ResidualFinitenessAndSubgroupSeparability

/-! ## Copied from GromovHyperbolicGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
GromovHyperbolicGroups. The first three are owned by
CoarseGeometryOfGroupsDictionary, as their docstrings say; `IsUndistorted` and
`IsAlmostMalnormal` are owned by GromovHyperbolicGroups (§§1.5, 9.1). -/

section GromovHyperbolicGroups

/-- CoarseGeometryOfGroupsDictionary §3.1 (copied): Gromov's inequality with constant `δ`, with
Mathlib's Gromov product, base point first. The name follows `Metric.IsHyperbolicWith`, the name
proposed for Mathlib (absent at the pin). -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ x y z w : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z

/-- GromovHyperbolicGroups Conventions and CoarseGeometryOfGroupsDictionary §1.4: the group `G`
with the word metric `d_P(g, h) = |g⁻¹h|_P` of the generating family `P`, a type synonym of `G`
carrying Mathlib's `Group.Generators.normedGroup`, so that no word metric is an instance on `G`
itself. -/
def WordMetric {G ι : Type*} [Group G] (_P : Group.Generators G ι) : Type _ := G

/-- The word metric of `P` on its type synonym. -/
instance {G ι : Type*} [Group G] (P : Group.Generators G ι) : NormedGroup (WordMetric P) :=
  P.normedGroup

/-- GromovHyperbolicGroups Conventions: the word metric hyperbolicity of a generating family, the
body proposed for Mathlib's `Group.Generators.IsHyperbolicWith`. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  IsHyperbolicWith (WordMetric P) δ

/-- GromovHyperbolicGroups Conventions: a hyperbolic group, the class proposed for Mathlib as
`Group.IsHyperbolic` and the hyperbolic groups of CoarseGeometryOfGroupsDictionary §4.1. -/
class IsHyperbolicGroup (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWithGenerators :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), IsHyperbolicWithGenerators P δ


/-- GromovHyperbolicGroups 1.5 (copied): `H` is finitely generated and undistorted in `G`. -/
def IsUndistorted {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  ∃ (n m : ℕ) (P : Group.Generators G (Fin n)) (T : Group.Generators H (Fin m)) (L C : ℝ),
    ∀ h : H, (T.wordLength h : ℝ) ≤ L * P.wordLength (h : G) + C

/-- GromovHyperbolicGroups 9.1 (copied): `H` is almost malnormal if `H ∩ gHg⁻¹` is finite for
`g ∉ H`. -/
def IsAlmostMalnormal {G : Type*} [Group G] (H : Subgroup G) : Prop :=
  ∀ g : G, g ∉ H → Finite ↥(H ⊓ H.map (MulAut.conj g).toMonoidHom)

end GromovHyperbolicGroups

/-! ## Copied from RightAngledArtinGroupsAndSpecialCubeComplexes

The definitions in this section are copied verbatim from the `Suggested.lean` of
RightAngledArtinGroupsAndSpecialCubeComplexes, its Conventions and
§§1.1, 1.4 and 4.4, and are owned there. The section references in their docstrings are to that
README. -/

section RightAngledArtinGroupsAndSpecialCubeComplexes

variable {V : Type*}

/-- README Conventions: the Cayley graph of `A_Γ` for its standard generators, in which `g` and
`g * (of Γ v) ^ (± 1)` are adjacent. It is the vertex graph of the universal cover of the
Salvetti complex (README 1.1). -/
def cayleyGraph (Γ : SimpleGraph V) : SimpleGraph (RightAngledArtinGroup Γ) :=
  SimpleGraph.mulCayley (Set.range (of Γ))

/-- README Conventions and 1.4: a convex subgroup of `A_Γ`, one preserving a nonempty convex set
of vertices of the Cayley graph that lies in finitely many of its right cosets. For finite `Γ`
this says that `H` acts cocompactly on a nonempty convex subcomplex of the universal cover of the
Salvetti complex. -/
def IsConvexSubgroup (Γ : SimpleGraph V) (H : Subgroup (RightAngledArtinGroup Γ)) : Prop :=
  ∃ E : Set (RightAngledArtinGroup Γ), E.Nonempty ∧ IsConvexSet (cayleyGraph Γ) E ∧
    (∀ h ∈ H, ∀ e ∈ E, h * e ∈ E) ∧
    ∃ F : Set (RightAngledArtinGroup Γ), F.Finite ∧ E ⊆ (H : Set (RightAngledArtinGroup Γ)) * F

/-- README Conventions and 4.4: a group with a finite-index subgroup isomorphic to a convex
subgroup of a right-angled Artin group on a finite graph. This is a stand-in for virtually
compact special, which PolyhedralAndCubicalComplexesDictionary §9.4 owns; README 4.4 proves the
equivalence. -/
def IsVirtuallyConvexInRAAG (G : Type*) [Group G] : Prop :=
  ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧
    ∃ (n : ℕ) (Γ : SimpleGraph (Fin n)) (H : Subgroup (RightAngledArtinGroup Γ)),
      IsConvexSubgroup Γ H ∧ Nonempty (G₀ ≃* H)

end RightAngledArtinGroupsAndSpecialCubeComplexes

/-! ## New definitions -/

section Definitions

variable {G : Type u} [Group G]

/-- README Conventions: `G` is virtually torsion-free, with a torsion-free subgroup of finite
index. -/
def IsVirtuallyTorsionFree (G : Type*) [Group G] : Prop :=
  ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧ IsMulTorsionFree G₀

variable (G) in
/-- README 2.1: a graph of groups structure on the subgroup `H` of `G`, as an action of `H`
without inversions on a tree with finitely many orbits of vertices and of darts, together with a
vertex over each vertex of the quotient graph. -/
structure Splitting (H : Subgroup G) where
  /-- The Bass–Serre tree of the splitting. -/
  tree : TauCeti.GTree.{u, u} H
  /-- The quotient graph has finitely many vertices. -/
  finite_quotient_V : Finite tree.quotient.V
  /-- The quotient graph has finitely many darts. -/
  finite_quotient_E : Finite tree.quotient.E
  /-- The chosen vertex over each vertex of the quotient graph. -/
  vertexRep : tree.quotient.V → tree.V
  /-- The chosen vertex lies over its vertex of the quotient graph. -/
  quotientMap_vertexRep : ∀ b, tree.quotientMap.mapV (vertexRep b) = b

namespace Splitting

variable {H : Subgroup G} (S : Splitting G H)

/-- README 2.1: the vertex group at a vertex of the quotient graph, the stabilizer of the chosen
vertex, as a subgroup of `G`. -/
def vertexSubgroup (b : S.tree.quotient.V) : Subgroup G :=
  (MulAction.stabilizer H (S.vertexRep b)).map H.subtype

/-- README 2.1: the edge group of a dart of the tree, its stabilizer, as a subgroup of `G`. The
edge groups of all darts form finitely many `H`-conjugacy classes. -/
def edgeSubgroup (e : S.tree.E) : Subgroup G :=
  (MulAction.stabilizer H e).map H.subtype

end Splitting

variable (G) in
/-- README 2.2: a hierarchy of the subgroup `H` of `G`: either a leaf, or a splitting of `H`
together with a hierarchy of each of its vertex groups. -/
inductive Hierarchy : Subgroup G → Type (u + 1)
  /-- The degenerate hierarchy of length `0`. -/
  | leaf (H : Subgroup G) : Hierarchy H
  /-- A splitting of `H` and a hierarchy of each vertex group. -/
  | node {H : Subgroup G} (S : Splitting G H)
      (sub : ∀ b : S.tree.quotient.V, Hierarchy (S.vertexSubgroup b)) : Hierarchy H

namespace Hierarchy

/-- README 2.2: the edge groups of all the splittings of a hierarchy, as subgroups of `G`. -/
def edgeSubgroups : {H : Subgroup G} → Hierarchy G H → Set (Subgroup G)
  | _, leaf _ => ∅
  | _, node S sub => Set.range S.edgeSubgroup ∪ ⋃ b, (sub b).edgeSubgroups

/-- README 2.2: the groups of a hierarchy at all levels: `H` itself and the groups of the
hierarchies of its vertex groups. -/
def levelSubgroups : {H : Subgroup G} → Hierarchy G H → Set (Subgroup G)
  | H, leaf _ => {H}
  | H, node _ sub => insert H (⋃ b, (sub b).levelSubgroups)

/-- README 2.2: the terminal groups of a hierarchy, the groups at its leaves. -/
def terminalSubgroups : {H : Subgroup G} → Hierarchy G H → Set (Subgroup G)
  | H, leaf _ => {H}
  | _, node _ sub => ⋃ b, (sub b).terminalSubgroups

/-- README 2.3: the hierarchy terminates in the family `P`: every terminal group is conjugate in
`G` to a member of `P`. -/
def TerminatesIn {H : Subgroup G} (𝓗 : Hierarchy G H) (P : Set (Subgroup G)) : Prop :=
  ∀ T ∈ 𝓗.terminalSubgroups, ∃ Q ∈ P, ∃ g : G, T = Q.map (MulAut.conj g).toMonoidHom

/-- README 4.1: a quasiconvex hierarchy: `G` is finitely generated and every edge group is
undistorted in `G`. README 4.2 proves this equivalent to AGM's Definition 3.9 (each edge group
undistorted in the group it splits). -/
def IsQuasiconvex {H : Subgroup G} (𝓗 : Hierarchy G H) : Prop :=
  Group.FG G ∧ ∀ K ∈ 𝓗.edgeSubgroups, IsUndistorted K

/-- README 4.1: a malnormal hierarchy: every edge group is malnormal in `G`. -/
def IsMalnormal {H : Subgroup G} (𝓗 : Hierarchy G H) : Prop :=
  ∀ K ∈ 𝓗.edgeSubgroups, TauCeti.IsTISubgroup K

/-- README 4.1: an almost malnormal hierarchy: every edge group is almost malnormal in `G`. -/
def IsAlmostMalnormal {H : Subgroup G} (𝓗 : Hierarchy G H) : Prop :=
  ∀ K ∈ 𝓗.edgeSubgroups, CubicalHierarchiesAndCombination.IsAlmostMalnormal K

/-- README 4.1: a locally almost malnormal hierarchy (Wise's condition): every edge group of a
splitting of `H` is almost malnormal in `H`. -/
def IsLocallyAlmostMalnormal : {H : Subgroup G} → Hierarchy G H → Prop
  | _, leaf _ => True
  | H, node S sub =>
      (∀ e, CubicalHierarchiesAndCombination.IsAlmostMalnormal ((S.edgeSubgroup e).subgroupOf H)) ∧
        ∀ b, (sub b).IsLocallyAlmostMalnormal

/-- README 5.1 (AGM, Definition 3.31): the hierarchy is fully `P`-elliptic for the family `P`. At
the splitting of each group `L` of the hierarchy, every `G`-conjugate of a member of `P` contained
in `L` fixes a vertex of the tree of the splitting (`P`-ellipticity), and every `G`-conjugate of a
member of `P` meets each edge group of the splitting in a finite group or lies in it. -/
def IsFullyElliptic {ι : Type*} (P : ι → Subgroup G) : {H : Subgroup G} → Hierarchy G H → Prop
  | _, leaf _ => True
  | H, node S sub =>
      (∀ i (g : G), (P i).map (MulAut.conj g).toMonoidHom ≤ H →
        S.tree.IsEllipticSubgroup (((P i).map (MulAut.conj g).toMonoidHom).subgroupOf H)) ∧
      (∀ i (g : G) (e : S.tree.E),
        Finite ↥((P i).map (MulAut.conj g).toMonoidHom ⊓ S.edgeSubgroup e) ∨
          (P i).map (MulAut.conj g).toMonoidHom ≤ S.edgeSubgroup e) ∧
      ∀ b, (sub b).IsFullyElliptic P

end Hierarchy

/-- README 6.7 (Bigdely–Wise 2013, Definition 0.1, for hyperbolic vertex groups): `K` is tamely
generated with respect to the splitting `S` of `G`. It preserves a nonempty convex set `T'` of
vertices of the tree, the vertex set of a subtree, with finitely many `K`-orbits of vertices and
of darts joining two of its vertices, and for each vertex `w ∈ T'` the stabilizer `K_w` is
undistorted (for hyperbolic vertex groups, quasiconvex) in the stabilizer `G_w`. -/
def Splitting.IsTamelyGenerated (S : Splitting G ⊤) (K : Subgroup G) : Prop :=
  ∃ T' : Set S.tree.V, T'.Nonempty ∧ S.tree.IsConvex T' ∧
    (∀ g : (⊤ : Subgroup G), (g : G) ∈ K → ∀ v ∈ T', g • v ∈ T') ∧
    (∃ F : Finset S.tree.V, ∀ v ∈ T', ∃ g : (⊤ : Subgroup G), (g : G) ∈ K ∧ ∃ w ∈ F, v = g • w) ∧
    (∃ F : Finset S.tree.E, ∀ e : S.tree.E, S.tree.src e ∈ T' → S.tree.tgt e ∈ T' →
      ∃ g : (⊤ : Subgroup G), (g : G) ∈ K ∧ ∃ d ∈ F, e = g • d) ∧
    ∀ w ∈ T', IsUndistorted ((K ⊓ (MulAction.stabilizer (⊤ : Subgroup G) w).map
      (⊤ : Subgroup G).subtype).subgroupOf
        ((MulAction.stabilizer (⊤ : Subgroup G) w).map (⊤ : Subgroup G).subtype))

variable (G) in
/-- README 6.4: the class QVH (Agol 2013, Definition 2.6; AGM, Definition 10.1, both citing Wise,
Definition 11.5), relative to an ambient group: the smallest family of hyperbolic subgroups of `G`
that contains the trivial group, contains `H` whenever `H` is hyperbolic and splits as a finite
graph of groups with vertex groups in the family and edge groups undistorted in `H`, and contains
every hyperbolic subgroup containing a member of the family with finite index. Every derivation of
membership stays among subgroups, so `IsQVH G ⊤` is membership of `G` in QVH. The weak class
(`IsWeakQVH`) drops the hyperbolicity requirements; the two agree on hyperbolic groups
(`isQVH_iff_isWeakQVH`). -/
inductive IsQVH : Subgroup G → Prop
  /-- The trivial group. -/
  | bot : IsQVH ⊥
  /-- A hyperbolic group splitting over undistorted edge groups with vertex groups in QVH. -/
  | split {H : Subgroup G} (hH : IsHyperbolicGroup H) (S : Splitting G H)
      (hS : ∀ e, IsUndistorted ((S.edgeSubgroup e).subgroupOf H))
      (hv : ∀ b, IsQVH (S.vertexSubgroup b)) : IsQVH H
  /-- A hyperbolic group containing a group in QVH with finite index. -/
  | of_le {H H' : Subgroup G} (hH' : IsHyperbolicGroup H') (hle : H ≤ H')
      (hidx : H.relIndex H' ≠ 0) (h : IsQVH H) : IsQVH H'

variable (G) in
/-- README 6.4: the weak class QVH, this roadmap's variant, relative to an ambient group: the
smallest family of subgroups of `G` closed under the operations defining `IsQVH`, without the
requirement that its members be hyperbolic. It contains `ℤ²`. -/
inductive IsWeakQVH : Subgroup G → Prop
  /-- The trivial group. -/
  | bot : IsWeakQVH ⊥
  /-- A group splitting over undistorted edge groups with vertex groups in the class. -/
  | split {H : Subgroup G} (S : Splitting G H)
      (hS : ∀ e, IsUndistorted ((S.edgeSubgroup e).subgroupOf H))
      (hv : ∀ b, IsWeakQVH (S.vertexSubgroup b)) : IsWeakQVH H
  /-- A group containing a member of the class with finite index. -/
  | of_le {H H' : Subgroup G} (hle : H ≤ H') (hidx : H.relIndex H' ≠ 0) (h : IsWeakQVH H) :
      IsWeakQVH H'

end Definitions

/-! ## Layers 2 to 4: hierarchies, induced hierarchies and malnormality -/

section Layer2to4

variable {G : Type u} [Group G]

/-- README 3.2 (AGM, Corollary 3.19): a hierarchy of `G` induces a hierarchy of each normal
subgroup of finite index `G₀`, each of whose edge groups and terminal groups is the intersection
with `G₀` of a conjugate of an edge group, respectively a terminal group, of the given hierarchy.
The length and the groups at each level, which README 3.2 also describes, are not recorded. -/
theorem Hierarchy.exists_induced (𝓗 : Hierarchy G ⊤) (G₀ : Subgroup G) [G₀.Normal]
    [G₀.FiniteIndex] :
    ∃ 𝓗₀ : Hierarchy G₀ ⊤,
      (∀ K₀ ∈ 𝓗₀.edgeSubgroups, ∃ K ∈ 𝓗.edgeSubgroups, ∃ g : G,
        K₀ = (K.map (MulAut.conj g).toMonoidHom).subgroupOf G₀) ∧
      (∀ T₀ ∈ 𝓗₀.terminalSubgroups, ∃ T ∈ 𝓗.terminalSubgroups, ∃ g : G,
        T₀ = (T.map (MulAut.conj g).toMonoidHom).subgroupOf G₀) := by
  sorry

/-- README 4.2 (AGM, Corollary 3.21): every group at every level of a quasiconvex hierarchy is
undistorted in `G`. -/
theorem Hierarchy.IsQuasiconvex.isUndistorted {𝓗 : Hierarchy G ⊤} (h𝓗 : 𝓗.IsQuasiconvex)
    {H : Subgroup G} (hH : H ∈ 𝓗.levelSubgroups) : IsUndistorted H := by
  sorry

/-- README 4.3 (Haglund–Wise 2012, Lemma 9.1): a separable quasiconvex subgroup of a hyperbolic
group is almost malnormal in some finite-index subgroup containing it. -/
theorem exists_finiteIndex_isAlmostMalnormal_subgroupOf [IsHyperbolicGroup G] {H : Subgroup G}
    (hH : IsUndistorted H) (hsep : IsSeparable (H : Set G)) :
    ∃ K : Subgroup G, K.FiniteIndex ∧ H ≤ K ∧ IsAlmostMalnormal (H.subgroupOf K) := by
  sorry

/-- README 4.3 (AGM, Proposition 3.27): in a virtually torsion-free hyperbolic group a separable
quasiconvex subgroup is virtually malnormal. -/
theorem exists_finiteIndex_isTISubgroup_subgroupOf [IsHyperbolicGroup G]
    (hG : IsVirtuallyTorsionFree G) {H : Subgroup G} (hH : IsUndistorted H)
    (hsep : IsSeparable (H : Set G)) :
    ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧ TauCeti.IsTISubgroup (H.subgroupOf G₀) := by
  sorry

/-- README 4.3 (AGM, Corollary 3.29): in a hyperbolic virtually compact special group every
quasiconvex subgroup is virtually malnormal. -/
theorem IsVirtuallyConvexInRAAG.exists_finiteIndex_isTISubgroup_subgroupOf [IsHyperbolicGroup G]
    (hG : IsVirtuallyConvexInRAAG G) {H : Subgroup G} (hH : IsUndistorted H) :
    ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧ TauCeti.IsTISubgroup (H.subgroupOf G₀) := by
  sorry

/-- README 4.4 (AGM, proof of Theorem 3.30, in the form used in the proofs of AGM Theorem 10.2
and Agol 2013, Theorem A.42): for a quasiconvex hierarchy of a hyperbolic virtually torsion-free
group whose edge groups are separable, there is a normal subgroup of finite index `G₀` such that,
for every finite-index `G' ≤ G₀`, the intersection with `G'` of every conjugate of every edge group
is malnormal in `G'`. -/
theorem Hierarchy.exists_isTISubgroup_induced [IsHyperbolicGroup G]
    (hG : IsVirtuallyTorsionFree G) (𝓗 : Hierarchy G ⊤) (h𝓗 : 𝓗.IsQuasiconvex)
    (hsep : ∀ K ∈ 𝓗.edgeSubgroups, IsSeparable (K : Set G)) :
    ∃ G₀ : Subgroup G, G₀.Normal ∧ G₀.FiniteIndex ∧
      ∀ G' : Subgroup G, G' ≤ G₀ → G'.FiniteIndex → ∀ K ∈ 𝓗.edgeSubgroups, ∀ g : G,
        TauCeti.IsTISubgroup ((K.map (MulAut.conj g).toMonoidHom).subgroupOf G') := by
  sorry

/-- README 4.4 (AGM, Theorem 3.30): for a quasiconvex hierarchy of a hyperbolic virtually compact
special group there is a normal subgroup of finite index `G₀` such that, for every finite-index
`G' ≤ G₀`, the intersection with `G'` of every conjugate of every edge group is malnormal in `G'`.
With `Hierarchy.exists_induced`, the induced hierarchy of every normal finite-index `G' ≤ G₀` is
malnormal. -/
theorem IsVirtuallyConvexInRAAG.exists_isTISubgroup_induced [IsHyperbolicGroup G]
    (hG : IsVirtuallyConvexInRAAG G) (𝓗 : Hierarchy G ⊤) (h𝓗 : 𝓗.IsQuasiconvex) :
    ∃ G₀ : Subgroup G, G₀.Normal ∧ G₀.FiniteIndex ∧
      ∀ G' : Subgroup G, G' ≤ G₀ → G'.FiniteIndex → ∀ K ∈ 𝓗.edgeSubgroups, ∀ g : G,
        TauCeti.IsTISubgroup ((K.map (MulAut.conj g).toMonoidHom).subgroupOf G') := by
  sorry

end Layer2to4

/-! ## Layer 5: fully P-elliptic hierarchies -/

section Layer5

variable {G : Type u} [Group G]

/-- README 5.3 (AGM, Theorem 3.33): let `G` be hyperbolic and virtually compact special and `P` a
finite family of subgroups with `(G, P)` relatively hyperbolic, in the form README 0.5 gives it
for hyperbolic `G`: the members are quasiconvex and form an almost malnormal collection. If `G`
has a quasiconvex fully `P`-elliptic hierarchy terminating in `P`, there is a normal subgroup of
finite index `G₀` such that every
normal finite-index `G' ≤ G₀` has a hierarchy, each of whose edge groups is the intersection with
`G'` of a conjugate of an edge group of the given one (as the induced hierarchy's are), which is
quasiconvex, malnormal, fully elliptic for the family `P'` of the groups `gPg⁻¹ ∩ G'` and
terminates in `P'`. -/
theorem IsVirtuallyConvexInRAAG.exists_isFullyElliptic_induced [IsHyperbolicGroup G]
    (hG : IsVirtuallyConvexInRAAG G) {ι : Type*} [Finite ι] (P : ι → Subgroup G)
    (hPq : ∀ i, IsUndistorted (P i))
    (hPm : ∀ i j (g : G), (i ≠ j ∨ g ∉ P i) →
      Finite ↥(P i ⊓ (P j).map (MulAut.conj g).toMonoidHom))
    (𝓗 : Hierarchy G ⊤) (hqc : 𝓗.IsQuasiconvex) (hell : 𝓗.IsFullyElliptic P)
    (hterm : 𝓗.TerminatesIn (Set.range P)) :
    ∃ G₀ : Subgroup G, G₀.Normal ∧ G₀.FiniteIndex ∧
      ∀ G' : Subgroup G, G' ≤ G₀ → G'.Normal → G'.FiniteIndex →
        ∃ 𝓗' : Hierarchy G' ⊤,
          (∀ K' ∈ 𝓗'.edgeSubgroups, ∃ K ∈ 𝓗.edgeSubgroups, ∃ g : G,
            K' = (K.map (MulAut.conj g).toMonoidHom).subgroupOf G') ∧
          𝓗'.IsQuasiconvex ∧ 𝓗'.IsMalnormal ∧
          𝓗'.IsFullyElliptic
            (fun x : ι × G => ((P x.1).map (MulAut.conj x.2).toMonoidHom).subgroupOf G') ∧
          𝓗'.TerminatesIn (Set.range
            fun x : ι × G => ((P x.1).map (MulAut.conj x.2).toMonoidHom).subgroupOf G') := by
  sorry

end Layer5

/-! ## Layer 6: hyperbolicity of hierarchies, QVH, virtual torsion-freeness and quasiconvexity in
splittings -/

section Layer6

variable {G : Type u} [Group G]

/-- README 6.3: a group with a quasiconvex locally almost malnormal hierarchy whose terminal
groups are hyperbolic is hyperbolic. -/
theorem Hierarchy.isHyperbolicGroup {𝓗 : Hierarchy G ⊤} (hqc : 𝓗.IsQuasiconvex)
    (hmal : 𝓗.IsLocallyAlmostMalnormal)
    (hterm : ∀ T ∈ 𝓗.terminalSubgroups, IsHyperbolicGroup T) : IsHyperbolicGroup G := by
  sorry

/-- README 6.5 (AGM, Lemma 10.6): a finite graph of groups with finite edge groups and virtually
torsion-free vertex groups has virtually torsion-free fundamental group. -/
theorem Splitting.isVirtuallyTorsionFree (S : Splitting G ⊤)
    (hE : ∀ e, Finite (S.edgeSubgroup e))
    (hV : ∀ b, IsVirtuallyTorsionFree (S.vertexSubgroup b)) : IsVirtuallyTorsionFree G := by
  sorry

/-- README 6.4: a hyperbolic group is in QVH exactly when it is in the weak class, built by the
same operations without requiring hyperbolicity at the intermediate steps. -/
theorem isQVH_iff_isWeakQVH [IsHyperbolicGroup G] : IsQVH G ⊤ ↔ IsWeakQVH G ⊤ := by
  sorry

/-- README 6.4 (Agol 2013, Lemma 2.8): an extension of a group in QVH by a finite group is in
QVH. -/
theorem IsQVH.of_surjective {G' : Type u} [Group G'] (hG : IsQVH G ⊤) (φ : G' →* G)
    (hφ : Function.Surjective φ) (hK : Finite φ.ker) : IsQVH G' ⊤ := by
  sorry

/-- README 6.7 (Bigdely–Wise 2013, Theorem 4.12, hyperbolic case): let a hyperbolic group split as
a finite graph of groups with undistorted edge groups, in which distinct darts with a common
terminal vertex have stabilizers with finite intersection (the edge groups at each vertex form an
almost malnormal collection in the vertex group). Then every tamely generated subgroup is
undistorted, that is, quasiconvex. -/
theorem Splitting.IsTamelyGenerated.isUndistorted [IsHyperbolicGroup G] {S : Splitting G ⊤}
    (hund : ∀ e, IsUndistorted (S.edgeSubgroup e))
    (hcoll : ∀ e e' : S.tree.E, S.tree.tgt e = S.tree.tgt e' → e ≠ e' →
      Finite ↥(S.edgeSubgroup e ⊓ S.edgeSubgroup e'))
    {K : Subgroup G} (hK : S.IsTamelyGenerated K) : IsUndistorted K := by
  sorry

end Layer6

/-! ## Layers 8 and 9: Hsu–Wise, malnormal special combination and the MQH theorem -/

section Layer8to9

variable {G : Type u} [Group G]

/-- README 8.9 (Hsu–Wise 2015, Main Theorem 8.1, hyperbolic case, through README 8.8): a hyperbolic
group splitting as a finite graph of groups with undistorted edge groups, in which distinct darts
with a common terminal vertex have stabilizers with finite intersection (which makes each edge
group almost malnormal in `G`, README 8.8), and with virtually compact special vertex groups, acts
properly and cocompactly on a CAT(0) cube complex. -/
theorem Splitting.exists_cubeComplex [IsHyperbolicGroup G] (S : Splitting G ⊤)
    (hund : ∀ e, IsUndistorted (S.edgeSubgroup e))
    (hcoll : ∀ e e' : S.tree.E, S.tree.tgt e = S.tree.tgt e' → e ≠ e' →
      Finite ↥(S.edgeSubgroup e ⊓ S.edgeSubgroup e'))
    (hV : ∀ b, IsVirtuallyConvexInRAAG (S.vertexSubgroup b)) :
    ∃ (X : CubeComplex.{u}) (ρ : G →* Equiv.Perm X.Space), X.IsCAT0 ∧ X.IsCubicalAction ρ ∧
      X.IsProperCubicalAction ρ ∧ X.IsCocompactCubicalAction ρ := by
  sorry

/-- README 9.1 (Wise, Theorem 11.3, for finite graphs of groups): a hyperbolic group splitting as
a finite graph of groups with undistorted almost malnormal edge groups and virtually compact
special vertex groups is virtually compact special. -/
theorem Splitting.isVirtuallyConvexInRAAG [IsHyperbolicGroup G] (S : Splitting G ⊤)
    (hund : ∀ e, IsUndistorted (S.edgeSubgroup e))
    (hmal : ∀ e, IsAlmostMalnormal (S.edgeSubgroup e))
    (hV : ∀ b, IsVirtuallyConvexInRAAG (S.vertexSubgroup b)) : IsVirtuallyConvexInRAAG G := by
  sorry

/-- README 9.1 (AGM, Theorem 6.2, the malnormal special combination theorem): the form of
`Splitting.isVirtuallyConvexInRAAG` with malnormal edge groups. -/
theorem Splitting.isVirtuallyConvexInRAAG_of_isTISubgroup [IsHyperbolicGroup G]
    (S : Splitting G ⊤) (hund : ∀ e, IsUndistorted (S.edgeSubgroup e))
    (hmal : ∀ e, TauCeti.IsTISubgroup (S.edgeSubgroup e))
    (hV : ∀ b, IsVirtuallyConvexInRAAG (S.vertexSubgroup b)) : IsVirtuallyConvexInRAAG G := by
  sorry

/-- README 9.2 (Wise, Theorem 11.2, the malnormal quasiconvex hierarchy theorem, in its local
almost malnormal form): a hyperbolic group with a quasiconvex locally almost malnormal hierarchy
whose terminal groups are virtually compact special is virtually compact special. -/
theorem Hierarchy.isVirtuallyConvexInRAAG [IsHyperbolicGroup G] {𝓗 : Hierarchy G ⊤}
    (hqc : 𝓗.IsQuasiconvex) (hmal : 𝓗.IsLocallyAlmostMalnormal)
    (hterm : ∀ T ∈ 𝓗.terminalSubgroups, IsVirtuallyConvexInRAAG T) :
    IsVirtuallyConvexInRAAG G := by
  sorry

/-- README 9.2 (AGM, Theorem 6.1, the malnormal quasiconvex hierarchy theorem as AGM use it): a
hyperbolic group with a malnormal quasiconvex hierarchy terminating in virtually compact special
groups is virtually compact special. -/
theorem Hierarchy.isVirtuallyConvexInRAAG_of_isMalnormal [IsHyperbolicGroup G]
    {𝓗 : Hierarchy G ⊤} (hqc : 𝓗.IsQuasiconvex) (hmal : 𝓗.IsMalnormal)
    (hterm : ∀ T ∈ 𝓗.terminalSubgroups, IsVirtuallyConvexInRAAG T) :
    IsVirtuallyConvexInRAAG G := by
  sorry

/-- README 9.3: a group with a quasiconvex locally almost malnormal hierarchy terminating in
finite groups (Wise's class MQH) is hyperbolic and virtually compact special. -/
theorem Hierarchy.isHyperbolicGroup_and_isVirtuallyConvexInRAAG {𝓗 : Hierarchy G ⊤}
    (hqc : 𝓗.IsQuasiconvex) (hmal : 𝓗.IsLocallyAlmostMalnormal)
    (hterm : ∀ T ∈ 𝓗.terminalSubgroups, Finite T) :
    IsHyperbolicGroup G ∧ IsVirtuallyConvexInRAAG G := by
  sorry

end Layer8to9

/-! ## Layer 10: examples and applications -/

section Layer10

variable {G : Type u} [Group G]

/-- README 10.1 (Hsu–Wise 2015, Corollary B): an amalgam of two free groups of finite rank along a
finitely generated subgroup malnormal in both factors, given as a splitting whose quotient graph has
two vertices and one geometric edge (two darts), acts properly and cocompactly on a CAT(0) cube
complex and is virtually compact special. -/
theorem Splitting.exists_cubeComplex_and_isVirtuallyConvexInRAAG_of_free (S : Splitting G ⊤)
    (hV : Nat.card S.tree.quotient.V = 2) (hE : Nat.card S.tree.quotient.E = 2)
    (hfree : ∀ b, ∃ n : ℕ, Nonempty (S.vertexSubgroup b ≃* FreeGroup (Fin n)))
    (hfg : ∀ e, (S.edgeSubgroup e).FG)
    (hmal : ∀ e, TauCeti.IsTISubgroup ((S.edgeSubgroup e).subgroupOf
      ((MulAction.stabilizer (⊤ : Subgroup G) (S.tree.tgt e)).map (⊤ : Subgroup G).subtype))) :
    (∃ (X : CubeComplex.{u}) (ρ : G →* Equiv.Perm X.Space), X.IsCAT0 ∧ X.IsCubicalAction ρ ∧
      X.IsProperCubicalAction ρ ∧ X.IsCocompactCubicalAction ρ) ∧ IsVirtuallyConvexInRAAG G := by
  sorry

/-- README 10.1 (Hsu–Wise 2015, Corollary C): a hyperbolic group splitting as an amalgam or an HNN
extension (a quotient graph with one geometric edge) along an infinite cyclic subgroup malnormal
in `G`, whose vertex groups act properly and cocompactly on CAT(0) cube complexes, acts properly
and cocompactly on a CAT(0) cube complex. -/
theorem Splitting.exists_cubeComplex_of_isCyclic [IsHyperbolicGroup G] (S : Splitting G ⊤)
    (hE : Nat.card S.tree.quotient.E = 2)
    (hcyc : ∀ e, IsCyclic ↥(S.edgeSubgroup e) ∧ Infinite ↥(S.edgeSubgroup e))
    (hmal : ∀ e, TauCeti.IsTISubgroup (S.edgeSubgroup e))
    (hV : ∀ b, ∃ (Y : CubeComplex.{u}) (σ : S.vertexSubgroup b →* Equiv.Perm Y.Space),
      Y.IsCAT0 ∧ Y.IsCubicalAction σ ∧ Y.IsProperCubicalAction σ ∧ Y.IsCocompactCubicalAction σ) :
    ∃ (X : CubeComplex.{u}) (ρ : G →* Equiv.Perm X.Space), X.IsCAT0 ∧ X.IsCubicalAction ρ ∧
      X.IsProperCubicalAction ρ ∧ X.IsCocompactCubicalAction ρ := by
  sorry

end Layer10

end TauCetiRoadmap.CubicalHierarchiesAndCombination
