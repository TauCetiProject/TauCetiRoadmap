import Mathlib
import TauCeti.GroupTheory.Coxeter.Geometric.Integral
import TauCeti.GroupTheory.FreeGroup.ResiduallyP

/-!
# Right-angled Artin groups and special cube complexes: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable at the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need; every definition has a real body. It is not an
exhaustive checklist of the README's targets.

The vocabulary of other roadmaps is copied verbatim into the marked sections below, each with a
docstring naming its owner, and is owned there:

* `relators`, `RightAngledArtinGroup`, `of`, `coxeterMatrix` and `davisJanuszkiewicz` from
  RightAngledArtinGroups;
* cube complexes, nonpositive curvature and CAT(0) cube complexes from
  PolyhedralAndCubicalComplexesDictionary, cubical actions, intervals and convex sets of graphs
  from CATZeroCubeComplexes, as copied there;
* the profinite topology, separability of subsets and virtual retracts from
  ResidualFinitenessAndSubgroupSeparability; its `Subgroup.IsSeparable H` is by definition
  `IsSeparable (H : Set G)`, and the statements here use that form;
* hyperbolicity and quasiconvexity from GromovHyperbolicGroups, owned by
  CoarseGeometryOfGroupsDictionary.

PolyhedralAndCubicalComplexesDictionary §9.1 defines `A_Γ` in prose by the same relators as
RightAngledArtinGroups §1.1, so the two suppliers have one group, the `RightAngledArtinGroup Γ`
used here. Hyperplanes, and hence special cube complexes, have no Lean form in the copied
vocabulary of PolyhedralAndCubicalComplexesDictionary, which owns special and virtually
(compact) special groups (its §9.4) without a Lean form. The group-theoretic headline theorems
about these groups (README 2.2, 4.6, 6.2, 6.4, 6.5, 7.4 and 8.3) are therefore stated through
two group-theoretic stand-ins with names of their own: `IsVirtuallyConvexInRAAG`
(equivalent to virtually compact special by README 4.4) and `IsVirtuallyRAAGSubgroup`
(equivalent to virtually special by README 4.3). The new definitions are `cayleyGraph`,
`IsConvexSubgroup`, `RightAngledCoxeterGroup`, `graphProduct`, `IsVirtuallyConvexInRAAG`,
`IsVirtuallyRAAGSubgroup`, `IsLarge`, `rationalDerivedSubgroup`, `IsRFRS` and `IsVirtuallyRFRS`.

The headline theorems about cube complexes themselves are not statable at the pins and are not
stated here. Each needs the hyperplanes of a cube complex, and with them the pathologies and
special cube complexes (PolyhedralAndCubicalComplexesDictionary §§8.1–8.2 and 9.3), which have no
Lean form at the pins or in the copied vocabulary:

* the Salvetti characterization and the typing maps (README 4.3), and its consequence that the
  compact special groups are the convex subgroups of right-angled Artin groups on finite graphs
  (README 4.4), which also need the Salvetti complex as a cube complex and local isometries of
  cube complexes;
* the finite A-special and C-special covers (README 4.2) and the embedding of the universal cover
  of a compact C-special complex into the Davis complex (README 4.5), which also need finite
  coverings of cube complexes and the Davis complex as a cube complex;
* canonical completion and retraction (README 5.2, 5.3), which also need coverings of cube
  complexes and the special maps of README 5.1;
* the separability of hyperplane subgroups and hyperplane double cosets (README 6.3), which also
  needs regular neighbourhoods of hyperplanes, and of combinatorially quasiconvex subgroups of the
  fundamental group of a compact virtually special cube complex (README 6.2, third item);
* the converse criteria for a compact nonpositively curved cube complex (README 7.2) and the
  double coset criterion (README 7.3), whose conclusion is that a cube complex is virtually
  special.
-/

noncomputable section

open Set Metric Topology
open scoped Pointwise commutatorElement

universe u

namespace TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes

/-! ## Copied from RightAngledArtinGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
RightAngledArtinGroups, §§1.1 and 3.1, and are owned there. -/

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

/-- RightAngledArtinGroups §3.1 (copied): the Coxeter matrix of a graph, `2` at adjacent pairs
and `0` at other distinct pairs. -/
def coxeterMatrix (Γ : SimpleGraph V) [DecidableEq V] [DecidableRel Γ.Adj] :
    CoxeterMatrix V where
  M := Matrix.of fun v w ↦ if v = w then 1 else if Γ.Adj v w then 2 else 0
  isSymm := Matrix.IsSymm.ext fun v w ↦ by simp [eq_comm, Γ.adj_comm]
  diagonal v := by simp
  off_diagonal v w h := by
    simp only [Matrix.of_apply, h, ↓reduceIte]
    split_ifs <;> decide

/-- RightAngledArtinGroups §3.1 (copied): the graph of Davis and Januszkiewicz. -/
def davisJanuszkiewicz (Γ : SimpleGraph V) : SimpleGraph (V × Bool) where
  Adj x y := x.1 ≠ y.1 ∧ (x.2 = true → y.2 = true → Γ.Adj x.1 y.1)
  symm := ⟨fun _ _ h ↦ ⟨h.1.symm, fun hy hx ↦ (h.2 hx hy).symm⟩⟩
  loopless := ⟨fun _ h ↦ h.1 rfl⟩

end RightAngledArtinGroups

/-! ## Copied from PolyhedralAndCubicalComplexesDictionary and CATZeroCubeComplexes

The definitions in this section are copied verbatim from the `Suggested.lean` of
CATZeroCubeComplexes. Those up to `IsCAT0` are owned by PolyhedralAndCubicalComplexesDictionary,
§§4.1, 5.2, 6.3, 7.1 and 7.2, and the cubical actions, `interval` and `IsConvexSet` by
CATZeroCubeComplexes (its Conventions and §1.1). The section references in their docstrings are
to the owners' READMEs. -/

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
ResidualFinitenessAndSubgroupSeparability, §§1.1, 1.2 and 6.1, and are owned there. -/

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

/-- ResidualFinitenessAndSubgroupSeparability 6.1 (copied): a virtual retract, a retract of a
finite-index subgroup containing it. -/
def IsVirtualRetract (H : Subgroup G) : Prop :=
  ∃ K : Subgroup G, K.FiniteIndex ∧ H ≤ K ∧
    ∃ ρ : K →* K, (∀ k, ρ k ∈ H.subgroupOf K) ∧ ∀ h : K, h ∈ H.subgroupOf K → ρ h = h

end ResidualFinitenessAndSubgroupSeparability

/-! ## Copied from GromovHyperbolicGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
GromovHyperbolicGroups, which copies those owned by CoarseGeometryOfGroupsDictionary, and are
owned where their docstrings say. -/

section GromovHyperbolicGroups

/-- CoarseGeometryOfGroupsDictionary §3.1 (copied): Gromov's inequality with constant `δ`, with
Mathlib's Gromov product, base point first. -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ x y z w : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z

/-- CoarseGeometryOfGroupsDictionary §4.2 (copied). -/
def IsQuasiconvex {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) (K : ℝ) :
    Prop :=
  ∀ l : List (ι × Bool), P.IsGeodesic l → P.wordProd l ∈ H →
    ∀ k : ℕ, ∃ h ∈ H, (P.wordLength ((P.wordProd (l.take k))⁻¹ * h) : ℝ) ≤ K

/-- GromovHyperbolicGroups Conventions: the word metric hyperbolicity of a generating family. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  letI := P.normedGroup
  IsHyperbolicWith G δ

/-- GromovHyperbolicGroups Conventions: a hyperbolic group, one with a finite generating family
whose word metric is hyperbolic, the hyperbolic groups of CoarseGeometryOfGroupsDictionary §4.1. -/
class IsHyperbolicGroup (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWithGenerators :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), IsHyperbolicWithGenerators P δ

end GromovHyperbolicGroups

/-! ## New definitions -/

section Definitions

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

/-- README Conventions: the right-angled Coxeter group of a graph, Mathlib's Coxeter group of
`coxeterMatrix Γ`. -/
abbrev RightAngledCoxeterGroup (Γ : SimpleGraph V) [DecidableEq V] [DecidableRel Γ.Adj] :
    Type _ :=
  (coxeterMatrix Γ).Group

/-- README 2.3: the graph product of a family of groups `G v` over a graph, the free product of
the `G v` modulo the commutators of elements of adjacent vertex groups. -/
abbrev graphProduct (Γ : SimpleGraph V) (G : V → Type*) [∀ v, Group (G v)] : Type _ :=
  Monoid.CoprodI G ⧸ Subgroup.normalClosure
    {x | ∃ (v w : V) (a : G v) (b : G w), Γ.Adj v w ∧
      x = ⁅Monoid.CoprodI.of a, Monoid.CoprodI.of b⁆}

/-- README Conventions and 4.4: a group with a finite-index subgroup isomorphic to a convex
subgroup of a right-angled Artin group on a finite graph. This is a stand-in for virtually
compact special, which PolyhedralAndCubicalComplexesDictionary §9.4 owns; README 4.4 proves the
equivalence. -/
def IsVirtuallyConvexInRAAG (G : Type*) [Group G] : Prop :=
  ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧
    ∃ (n : ℕ) (Γ : SimpleGraph (Fin n)) (H : Subgroup (RightAngledArtinGroup Γ)),
      IsConvexSubgroup Γ H ∧ Nonempty (G₀ ≃* H)

/-- README Conventions and 4.3: a group with a finite-index subgroup isomorphic to a subgroup of
a right-angled Artin group, on a graph whose vertex type lies in the universe of the group. This
is a stand-in for virtually special, which PolyhedralAndCubicalComplexesDictionary §9.4 owns;
README 4.3 proves the equivalence. -/
def IsVirtuallyRAAGSubgroup (G : Type u) [Group G] : Prop :=
  ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧
    ∃ (V : Type u) (Γ : SimpleGraph V) (H : Subgroup (RightAngledArtinGroup Γ)),
      Nonempty (G₀ ≃* H)

/-- README Conventions: a large group, one with a finite-index subgroup mapping onto the free
group of rank two. -/
def IsLarge (G : Type*) [Group G] : Prop :=
  ∃ K : Subgroup G, K.FiniteIndex ∧ ∃ f : K →* FreeGroup (Fin 2), Function.Surjective f

/-- README Conventions: the rational derived subgroup `H_r^{(1)}` of a subgroup `H`, the
elements of `H` with a positive power in `[H, H]`: the preimage in `H` of the torsion of the
abelianization of `H`, as a subgroup of the ambient group. -/
def rationalDerivedSubgroup {G : Type*} [Group G] (H : Subgroup G) : Subgroup G :=
  ((CommGroup.torsion (Group.Abelianization H)).comap (Group.Abelianization.of (G := H))).map
    H.subtype

/-- README Conventions (Agol 2008, Definition 2.1): a residually finite rationally solvable group,
with a decreasing sequence of finite-index normal subgroups starting at the whole group, with
trivial intersection, each containing the rational derived subgroup of the previous one. -/
def IsRFRS (G : Type*) [Group G] : Prop :=
  ∃ Gs : ℕ → Subgroup G, Gs 0 = ⊤ ∧ Antitone Gs ∧ (∀ i, (Gs i).Normal ∧ (Gs i).FiniteIndex) ∧
    (⨅ i, Gs i) = ⊥ ∧ ∀ i, rationalDerivedSubgroup (Gs i) ≤ Gs (i + 1)

/-- README 8.3: a virtually RFRS group, one with a finite-index RFRS subgroup. -/
def IsVirtuallyRFRS (G : Type*) [Group G] : Prop :=
  ∃ K : Subgroup G, K.FiniteIndex ∧ IsRFRS K

end Definitions

/-! ## Layer 1: right-angled Artin groups -/

section Layer1

variable {V : Type*}

/-- README 1.2: standard subgroups intersect in the standard subgroup of the intersection. -/
theorem closure_image_of_inf_closure_image_of (Γ : SimpleGraph V) (T U : Set V) :
    Subgroup.closure (of Γ '' T) ⊓ Subgroup.closure (of Γ '' U) =
      Subgroup.closure (of Γ '' (T ∩ U)) := by
  sorry

/-- README 1.2: standard subgroups are convex. -/
theorem isConvexSubgroup_closure_image_of (Γ : SimpleGraph V) (T : Set V) :
    IsConvexSubgroup Γ (Subgroup.closure (of Γ '' T)) := by
  sorry

/-- README 1.3 (Servatius): the centralizer of a generator is the standard subgroup of its
star. -/
theorem centralizer_of (Γ : SimpleGraph V) (v : V) :
    Subgroup.centralizer ({of Γ v} : Set (RightAngledArtinGroup Γ)) =
      Subgroup.closure (of Γ '' {w | w = v ∨ Γ.Adj v w}) := by
  sorry

/-- README 1.3 (Servatius): the centre is the standard subgroup of the vertices adjacent to every
other vertex. -/
theorem center_eq (Γ : SimpleGraph V) :
    Subgroup.center (RightAngledArtinGroup Γ) =
      Subgroup.closure (of Γ '' {v | ∀ w, w ≠ v → Γ.Adj v w}) := by
  sorry

end Layer1

/-! ## Layer 2: right-angled Coxeter groups -/

section Layer2

variable {V : Type*} [DecidableEq V]

/-- README 2.1: a finitely generated right-angled Coxeter group is a subgroup of `GL(|V|, ℤ)`,
through Tau Ceti's integral reflection representation. -/
theorem exists_injective_rightAngledCoxeterGroup_toGL [Fintype V] (Γ : SimpleGraph V)
    [DecidableRel Γ.Adj] :
    ∃ ρ : RightAngledCoxeterGroup Γ →* Matrix.GeneralLinearGroup V ℤ, Function.Injective ρ := by
  sorry

/-- README 2.1: the commutator subgroup `W'_Γ` of a finitely generated right-angled Coxeter group
has finite index and is torsion-free. -/
theorem finiteIndex_and_isMulTorsionFree_commutator [Finite V] (Γ : SimpleGraph V)
    [DecidableRel Γ.Adj] :
    (commutator (RightAngledCoxeterGroup Γ)).FiniteIndex ∧
      IsMulTorsionFree (commutator (RightAngledCoxeterGroup Γ)) := by
  sorry

/-- README 2.2: finitely generated right-angled Coxeter groups are virtually compact special,
through the real moment-angle complex. -/
theorem isVirtuallyConvexInRAAG_rightAngledCoxeterGroup [Finite V] (Γ : SimpleGraph V)
    [DecidableRel Γ.Adj] :
    IsVirtuallyConvexInRAAG (RightAngledCoxeterGroup Γ) := by
  sorry

end Layer2

/-! ## Layer 3: residual properties of right-angled Artin groups -/

section Layer3

variable {V : Type*}

/-- README 3.1: right-angled Artin groups are residually torsion-free nilpotent. -/
theorem exists_normal_isNilpotent_isMulTorsionFree_notMem (Γ : SimpleGraph V)
    {g : RightAngledArtinGroup Γ} (hg : g ≠ 1) :
    ∃ (N : Subgroup (RightAngledArtinGroup Γ)) (_ : N.Normal), g ∉ N ∧
      Group.IsNilpotent (RightAngledArtinGroup Γ ⧸ N) ∧
      IsMulTorsionFree (RightAngledArtinGroup Γ ⧸ N) := by
  sorry

/-- README 3.1: right-angled Artin groups are locally indicable: every nontrivial finitely
generated subgroup maps onto `ℤ`. -/
theorem exists_surjective_multiplicativeInt (Γ : SimpleGraph V)
    {H : Subgroup (RightAngledArtinGroup Γ)} (hH : H.FG) (hne : H ≠ ⊥) :
    ∃ f : H →* Multiplicative ℤ, Function.Surjective f := by
  sorry

/-- README 3.2: right-angled Artin groups are bi-orderable. -/
theorem exists_biInvariant_strictTotalOrder (Γ : SimpleGraph V) :
    ∃ r : RightAngledArtinGroup Γ → RightAngledArtinGroup Γ → Prop,
      IsStrictTotalOrder (RightAngledArtinGroup Γ) r ∧
        ∀ a b c, r a b → r (c * a) (c * b) ∧ r (a * c) (b * c) := by
  sorry

/-- README 3.3: a right-angled Artin group on a finite graph is a subgroup of `GL(2|V|, ℤ)`,
through the Davis–Januszkiewicz embedding and README 2.1. -/
theorem exists_injective_toGL [Fintype V] [DecidableEq V] (Γ : SimpleGraph V) :
    ∃ ρ : RightAngledArtinGroup Γ →* Matrix.GeneralLinearGroup (V × Bool) ℤ,
      Function.Injective ρ := by
  sorry

/-- README 3.3: right-angled Artin groups are residually finite, for any graph. -/
theorem residuallyFinite (Γ : SimpleGraph V) :
    Group.ResiduallyFinite (RightAngledArtinGroup Γ) := by
  sorry

end Layer3

/-! ## Layers 4 and 6: virtually compact special groups and separability -/

section Layer4

/-- README 4.6 (HW08 Theorem 1.1, Theorem 4.4 and Lemma 4.5): virtually compact special groups
are linear over `ℤ`. -/
theorem IsVirtuallyConvexInRAAG.exists_injective_toGL {G : Type*} [Group G]
    (hG : IsVirtuallyConvexInRAAG G) :
    ∃ (n : ℕ) (ρ : G →* Matrix.GeneralLinearGroup (Fin n) ℤ), Function.Injective ρ := by
  sorry

/-- README 4.6: virtually compact special groups are residually finite. -/
theorem IsVirtuallyConvexInRAAG.residuallyFinite {G : Type*} [Group G]
    (hG : IsVirtuallyConvexInRAAG G) : Group.ResiduallyFinite G := by
  sorry

/-- README 4.6: virtually compact special groups are virtually torsion-free. -/
theorem IsVirtuallyConvexInRAAG.exists_finiteIndex_isMulTorsionFree {G : Type*} [Group G]
    (hG : IsVirtuallyConvexInRAAG G) :
    ∃ G₀ : Subgroup G, G₀.FiniteIndex ∧ IsMulTorsionFree G₀ := by
  sorry

variable {V : Type*}

/-- README 6.1: a convex subgroup of a right-angled Artin group on a finite graph is separable,
and its intersection with some finite-index subgroup is a virtual retract. -/
theorem IsConvexSubgroup.isSeparable_and_exists_isVirtualRetract [Finite V]
    {Γ : SimpleGraph V} {H : Subgroup (RightAngledArtinGroup Γ)} (hH : IsConvexSubgroup Γ H) :
    IsSeparable (H : Set (RightAngledArtinGroup Γ)) ∧
      ∃ G' : Subgroup (RightAngledArtinGroup Γ), G'.FiniteIndex ∧ IsVirtualRetract (H ⊓ G') := by
  sorry

/-- README 6.1 (HW08 Corollary 9.4): double cosets of standard subgroups are separable, for any
graph. -/
theorem isSeparable_closure_image_of_mul_closure_image_of (Γ : SimpleGraph V) (T U : Set V) :
    IsSeparable ((Subgroup.closure (of Γ '' T) : Set (RightAngledArtinGroup Γ)) *
      (Subgroup.closure (of Γ '' U) : Set (RightAngledArtinGroup Γ))) := by
  sorry

/-- README 6.2 (HW08 Theorem 1.3 and Corollary 7.4; AGM Theorem 3.28): in a hyperbolic
virtually compact special group every quasiconvex subgroup is separable. -/
theorem IsVirtuallyConvexInRAAG.isSeparable_of_isQuasiconvex {G : Type*} [Group G]
    [IsHyperbolicGroup G] (hG : IsVirtuallyConvexInRAAG G) {n : ℕ}
    (P : Group.Generators G (Fin n)) {H : Subgroup G} {K : ℝ} (hH : IsQuasiconvex P H K) :
    IsSeparable (H : Set G) := by
  sorry

/-- README 6.4: a hyperbolic virtually compact special group that is not virtually cyclic is
large. -/
theorem IsVirtuallyConvexInRAAG.isLarge {G : Type*} [Group G] [IsHyperbolicGroup G]
    (hG : IsVirtuallyConvexInRAAG G) (hne : ¬ Group.IsVirtuallyCyclic G) : IsLarge G := by
  sorry

/-- README 6.5 (Hag08 Lemma 4.23 and Corollary 4.24): a graph product of finite groups over a
finite graph is virtually compact special. -/
theorem isVirtuallyConvexInRAAG_graphProduct [Finite V] (Γ : SimpleGraph V) (G : V → Type*)
    [∀ v, Group (G v)] [∀ v, Finite (G v)] :
    IsVirtuallyConvexInRAAG (graphProduct Γ G) := by
  sorry

/-- README 6.5 (Hag08 Theorem B): in a graph product of finite groups over a finite graph, a
word-quasiconvex subgroup, one quasiconvex for the generating family of all elements of the vertex
groups, is separable. -/
theorem isSeparable_of_isQuasiconvex_graphProduct [Finite V] (Γ : SimpleGraph V) (G : V → Type*)
    [∀ v, Group (G v)] [∀ v, Finite (G v)] (P : Group.Generators (graphProduct Γ G) (Σ v, G v))
    (hP : ∀ i, P.val i = QuotientGroup.mk (Monoid.CoprodI.of i.2))
    {H : Subgroup (graphProduct Γ G)} {K : ℝ} (hH : IsQuasiconvex P H K) :
    IsSeparable (H : Set (graphProduct Γ G)) := by
  sorry

end Layer4

/-! ## Layer 7: the converse -/

/-- README 7.4 (AGM Remark 2.2, from HW08 Theorems 1.3 and 1.4): a hyperbolic group acting
properly and cocompactly on a CAT(0) cube complex is virtually compact special if and only if
every quasiconvex subgroup is separable. -/
theorem isVirtuallyConvexInRAAG_iff_forall_isSeparable {G : Type*} [Group G]
    [IsHyperbolicGroup G] (X : CubeComplex.{u}) (hX : X.IsCAT0) (ρ : G →* Equiv.Perm X.Space)
    (hρ : X.IsCubicalAction ρ) (hprop : X.IsProperCubicalAction ρ)
    (hcoc : X.IsCocompactCubicalAction ρ) :
    IsVirtuallyConvexInRAAG G ↔
      ∀ (n : ℕ) (P : Group.Generators G (Fin n)) (H : Subgroup G) (K : ℝ),
        IsQuasiconvex P H K → IsSeparable (H : Set G) := by
  sorry

/-- README 7.5 (Minasyan 2006, Corollary 2.7): in a hyperbolic group all of whose quasiconvex
subgroups are separable, the product of two quasiconvex subgroups is separable. -/
theorem isSeparable_mul_of_isQuasiconvex {G : Type*} [Group G] [IsHyperbolicGroup G]
    (hsep : ∀ (n : ℕ) (P : Group.Generators G (Fin n)) (H : Subgroup G) (K : ℝ),
      IsQuasiconvex P H K → IsSeparable (H : Set G))
    {n : ℕ} (P : Group.Generators G (Fin n)) {A B : Subgroup G} {KA KB : ℝ}
    (hA : IsQuasiconvex P A KA) (hB : IsQuasiconvex P B KB) :
    IsSeparable ((A : Set G) * (B : Set G)) := by
  sorry

/-! ## Layer 8: RFRS -/

section Layer8

variable {G : Type*} [Group G]

/-- README 8.1: RFRS groups are torsion-free. -/
theorem IsRFRS.isMulTorsionFree (hG : IsRFRS G) : IsMulTorsionFree G := by
  sorry

/-- README 8.1: subgroups of RFRS groups are RFRS. -/
theorem IsRFRS.subgroup (hG : IsRFRS G) (H : Subgroup G) : IsRFRS H := by
  sorry

/-- README 8.1 (Agol 2008, remark after Definition 2.1): the cofinal criterion, without
normality. -/
theorem isRFRS_of_antitone (Gs : ℕ → Subgroup G) (h0 : Gs 0 = ⊤) (hanti : Antitone Gs)
    (hfin : ∀ i, (Gs i).FiniteIndex) (hinf : ⨅ i, Gs i = ⊥)
    (hrat : ∀ i, rationalDerivedSubgroup (Gs i) ≤ Gs (i + 1)) : IsRFRS G := by
  sorry

/-- README 8.1: finite products of RFRS groups are RFRS. -/
theorem IsRFRS.prod {H : Type*} [Group H] (hG : IsRFRS G) (hH : IsRFRS H) : IsRFRS (G × H) := by
  sorry

/-- README 8.1 (Agol 2008, proof of Corollary 2.3): free products of RFRS groups are RFRS. -/
theorem IsRFRS.coprod {H : Type*} [Group H] (hG : IsRFRS G) (hH : IsRFRS H) :
    IsRFRS (Monoid.Coprod G H) := by
  sorry

/-- README 8.1: free groups on finite sets are RFRS, through their residual `2`-finiteness. -/
theorem isRFRS_freeGroup (X : Type*) [Finite X] : IsRFRS (FreeGroup X) := by
  sorry

/-- README 8.2 (Agol 2008, Theorem 2.2): the commutator subgroup of a finitely generated
right-angled Coxeter group, of finite index by README 2.1, is RFRS. -/
theorem isRFRS_commutator_rightAngledCoxeterGroup {V : Type*} [Finite V] [DecidableEq V]
    (Γ : SimpleGraph V) [DecidableRel Γ.Adj] :
    IsRFRS (commutator (RightAngledCoxeterGroup Γ)) := by
  sorry

/-- README 8.3 (Agol 2008, Corollary 2.3): right-angled Artin groups on finite graphs are
virtually RFRS. -/
theorem isVirtuallyRFRS_rightAngledArtinGroup {V : Type*} [Finite V] (Γ : SimpleGraph V) :
    IsVirtuallyRFRS (RightAngledArtinGroup Γ) := by
  sorry

/-- README 8.3: virtual RFRS passes to subgroups. -/
theorem IsVirtuallyRFRS.subgroup (hG : IsVirtuallyRFRS G) (H : Subgroup G) :
    IsVirtuallyRFRS H := by
  sorry

/-- README 8.3: virtual RFRS passes to finite-index overgroups. -/
theorem IsVirtuallyRFRS.of_finiteIndex {H : Subgroup G} [H.FiniteIndex]
    (hH : IsVirtuallyRFRS H) : IsVirtuallyRFRS G := by
  sorry

/-- README 8.3: virtually compact special groups are virtually RFRS, the group-theoretic input of
Agol's fibering criterion. -/
theorem IsVirtuallyConvexInRAAG.isVirtuallyRFRS (hG : IsVirtuallyConvexInRAAG G) :
    IsVirtuallyRFRS G := by
  sorry

/-- README 8.3: finitely generated virtually special groups are virtually RFRS. -/
theorem IsVirtuallyRAAGSubgroup.isVirtuallyRFRS {G : Type u} [Group G] [Group.FG G]
    (hG : IsVirtuallyRAAGSubgroup G) : IsVirtuallyRFRS G := by
  sorry

end Layer8

end TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes
