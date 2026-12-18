import Mathlib
import TauCeti.GroupTheory.GTree.Basic
import TauCeti.GroupTheory.TrivialIntersection
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Covolume
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.FinTwo
import TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested

/-!
# Cubulated hyperbolic groups are virtually special: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. This file
states some of its headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need; every definition has a real body. It is not an
exhaustive checklist of the README's targets.

Vocabulary owned elsewhere:

* CoarseGeometryOfGroupsDictionary (on main) is imported, for `IsHyperbolicWith`.
* The following roadmaps are open pull requests and are not imported; the definitions used here
  are copied verbatim into marked sections whose docstrings name the owner and the pull request:
  RightAngledArtinGroups (#6806), PolyhedralAndCubicalComplexesDictionary (#6414) and
  CATZeroCubeComplexes (#7208) for cube complexes and cubical actions,
  ResidualFinitenessAndSubgroupSeparability (#7164) for separability, GromovHyperbolicGroups
  (#7168) for hyperbolic groups and undistorted subgroups, RightAngledArtinGroupsAndSpecialCubeComplexes
  (#7239) for `IsVirtuallyConvexInRAAG`, largeness and RFRS, RelativelyHyperbolicGroupsAndDehnFilling
  (#7204) for fillings, and CubicalHierarchiesAndCombination (#7241) for splittings, hierarchies
  and the class QVH. Two bodies are changed, as their docstrings say: the namespace of
  `IsSeparable` in `Subgroup.IsSeparable`, and parentheses in `IsRFRS`.

Virtually compact special groups are stated through the stand-in `IsVirtuallyConvexInRAAG` of
RightAngledArtinGroupsAndSpecialCubeComplexes (equivalent by its §4.4). In a hyperbolic group the
quasiconvex subgroups are the undistorted ones (GromovHyperbolicGroups §8.1), so quasiconvexity is
stated as `IsUndistorted`. For a hyperbolic group, a finite family of subgroups makes it
relatively hyperbolic exactly when the family is an almost malnormal family of quasiconvex
subgroups (RelativelyHyperbolicGroupsAndDehnFilling §5.2); the malnormal special quotient theorem
is stated with that hypothesis. Cocompact Kleinian groups are Tau Ceti's
`Subgroup.IsCofiniteKleinian` without parabolic elements
(`Matrix.ProjectiveSpecialLinearGroup.IsParabolic`), and the closed hyperbolic 3-manifold groups
the torsion-free ones (`Subgroup.IsTorsionFreeKleinian`).

Hyperplanes of cube complexes, boundary patterns and orbicomplexes have no Lean form in the copied
vocabulary, so README Layers 1–3, 8, 10, 11 and 13.1 are not stated here; their group-theoretic
conclusions are.
-/

noncomputable section

open Set Metric Topology MeasureTheory
open scoped Pointwise commutatorElement MatrixGroups

universe u v

namespace TauCetiRoadmap.CubulatedHyperbolicGroupsAreVirtuallySpecial

open TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

/-! ## Copied from RightAngledArtinGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
RightAngledArtinGroups (TauCetiRoadmap PR #6806), §1.1, and are owned there. -/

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
CATZeroCubeComplexes (TauCetiRoadmap PR #7208). Those up to `IsCAT0` are owned by
PolyhedralAndCubicalComplexesDictionary (TauCetiRoadmap PR #6414), §§4.1, 5.2, 6.3, 7.1 and 7.2,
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

The definitions in this section are copied from the `Suggested.lean` of
ResidualFinitenessAndSubgroupSeparability (TauCetiRoadmap PR #7164), §§1.1 and 1.2, and are
owned there. -/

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

/-- ResidualFinitenessAndSubgroupSeparability 1.2 (copied, with the namespace of `IsSeparable` in
the body changed to this file's): a subgroup is separable when its carrier is. -/
def _root_.Subgroup.IsSeparable (H : Subgroup G) : Prop :=
  TauCetiRoadmap.CubulatedHyperbolicGroupsAreVirtuallySpecial.IsSeparable (H : Set G)

end ResidualFinitenessAndSubgroupSeparability

/-! ## Copied from GromovHyperbolicGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
GromovHyperbolicGroups (TauCetiRoadmap PR #7168), and are owned there (§§1.5, 9.1 and its
Conventions). The body of `IsHyperbolicWithGenerators` names the Dictionary's `IsHyperbolicWith`,
which is imported. -/

section GromovHyperbolicGroups

/-- GromovHyperbolicGroups Conventions: the word metric hyperbolicity of a generating family, the
body of `Group.Generators.IsHyperbolicWith` in mathlib4#44339. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  letI := P.normedGroup
  IsHyperbolicWith G δ

/-- GromovHyperbolicGroups Conventions: a hyperbolic group, the class `Group.IsHyperbolic` of
mathlib4#44339 and the hyperbolic groups of CoarseGeometryOfGroupsDictionary §4.1. -/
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

The definitions in this section are copied from the `Suggested.lean` of
RightAngledArtinGroupsAndSpecialCubeComplexes (TauCetiRoadmap PR #7239), its Conventions and
§§1.1, 1.4, 4.4 and 8.3, and are owned there. All are verbatim except `IsRFRS`, whose last two
conjuncts are parenthesised: in the original, `⨅ i, Gs i = ⊥ ∧ ∀ i, …` parses as an infimum over
`i` of the conjunction, which forces every `Gs i`, `Gs 0 = ⊤` included, to be `⊥`. -/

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
trivial intersection, each containing the rational derived subgroup of the previous one. (Copied
with the parentheses around `⨅ i, Gs i = ⊥` added.) -/
def IsRFRS (G : Type*) [Group G] : Prop :=
  ∃ Gs : ℕ → Subgroup G, Gs 0 = ⊤ ∧ Antitone Gs ∧ (∀ i, (Gs i).Normal ∧ (Gs i).FiniteIndex) ∧
    (⨅ i, Gs i) = ⊥ ∧ ∀ i, rationalDerivedSubgroup (Gs i) ≤ Gs (i + 1)

/-- README 8.3: a virtually RFRS group, one with a finite-index RFRS subgroup. -/
def IsVirtuallyRFRS (G : Type*) [Group G] : Prop :=
  ∃ K : Subgroup G, K.FiniteIndex ∧ IsRFRS K

end RightAngledArtinGroupsAndSpecialCubeComplexes

/-! ## Copied from RelativelyHyperbolicGroupsAndDehnFilling

The definitions in this section are copied verbatim from the `Suggested.lean` of
RelativelyHyperbolicGroupsAndDehnFilling (TauCetiRoadmap PR #7204), §1.3, and are owned
there. -/

section RelativelyHyperbolicGroupsAndDehnFilling

variable {G : Type u} [Group G] {ι : Type*}

/-- README 1.3: the filling kernel `K(N) = ⟪⋃ N i⟫` of a family of filling kernels. -/
def fillingKernel (N : ι → Subgroup G) : Subgroup G :=
  Subgroup.normalClosure (⋃ i, (N i : Set G))

instance (N : ι → Subgroup G) : (fillingKernel N).Normal :=
  inferInstanceAs (Subgroup.normalClosure _).Normal

/-- README 1.3: `N` is a family of filling kernels for `P`: `N i` is a normal subgroup of `P i`. -/
def IsFillingKernels (P N : ι → Subgroup G) : Prop :=
  ∀ i, N i ≤ P i ∧ ((N i).subgroupOf (P i)).Normal

end RelativelyHyperbolicGroupsAndDehnFilling

/-! ## Copied from CubicalHierarchiesAndCombination

The definitions in this section are copied verbatim from the `Suggested.lean` of
CubicalHierarchiesAndCombination (TauCetiRoadmap PR #7241), §§2.1–2.3, 4.1 and 6.4, and are owned
there. The section references in their docstrings are to that README. -/

section CubicalHierarchiesAndCombination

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

/-- README 2.2: the terminal groups of a hierarchy, the groups at its leaves. -/
def terminalSubgroups : {H : Subgroup G} → Hierarchy G H → Set (Subgroup G)
  | H, leaf _ => {H}
  | _, node _ sub => ⋃ b, (sub b).terminalSubgroups

/-- README 4.1: a quasiconvex hierarchy: `G` is finitely generated and every edge group is
undistorted in `G`. README 4.1 proves this equivalent to AGM's Definition 3.9 (each edge group
undistorted in the group it splits). -/
def IsQuasiconvex {H : Subgroup G} (𝓗 : Hierarchy G H) : Prop :=
  Group.FG G ∧ ∀ K ∈ 𝓗.edgeSubgroups, IsUndistorted K

end Hierarchy

variable (G) in
/-- README 6.4: the class QVH (Agol 2013, Definition 2.6; AGM, Definition 10.1), relative to an
ambient group: the smallest family of hyperbolic subgroups of `G` that contains the trivial group,
contains `H` whenever `H` is hyperbolic and splits as a finite graph of groups with vertex groups
in the family and edge groups undistorted in `H`, and contains every hyperbolic subgroup
containing a member of the family with finite index. Every derivation of membership stays among
subgroups, so `IsQVH G ⊤` is membership of `G` in Agol's class. Wise's class (`IsWiseQVH`) drops
the hyperbolicity requirements; the two agree on hyperbolic groups (`isQVH_iff_isWiseQVH`). -/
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

end CubicalHierarchiesAndCombination

/-! ## Layer 5: the malnormal special quotient theorem -/

section Layer5

variable {G : Type u} [Group G] {ι : Type*} [Finite ι]

/-- README 5.2, the malnormal special quotient theorem in the form of AGM, Theorem 2.7: for a
hyperbolic virtually compact special group and an almost malnormal finite family of quasiconvex
subgroups (equivalently, a relatively hyperbolic structure), there are finite-index normal
subgroups `Ṗ i` of the `P i` such that every filling with kernels `N i ≤ Ṗ i` and hyperbolic
virtually compact special quotients `P i / N i` is hyperbolic and virtually compact special. -/
theorem exists_msqt [IsHyperbolicGroup G] (hG : IsVirtuallyConvexInRAAG G) (P : ι → Subgroup G)
    (hqc : ∀ i, IsUndistorted (P i))
    (hmal : ∀ i j (g : G), (i ≠ j ∨ g ∉ P i) →
      Finite ↥(P i ⊓ (P j).map (MulAut.conj g).toMonoidHom)) :
    ∃ Pdot : ι → Subgroup G,
      (∀ i, Pdot i ≤ P i ∧ ((Pdot i).subgroupOf (P i)).Normal ∧
        ((Pdot i).subgroupOf (P i)).FiniteIndex) ∧
      ∀ N : ι → Subgroup G, ∀ hN : IsFillingKernels P N, (∀ i, N i ≤ Pdot i) →
        (∀ i, letI := (hN i).2
          IsHyperbolicGroup (↥(P i) ⧸ (N i).subgroupOf (P i)) ∧
            IsVirtuallyConvexInRAAG (↥(P i) ⧸ (N i).subgroupOf (P i))) →
        IsHyperbolicGroup (G ⧸ fillingKernel N) ∧
          IsVirtuallyConvexInRAAG (G ⧸ fillingKernel N) := sorry

/-- README 5.2, AGM, Corollary 2.8: the peripherally finite case of `exists_msqt`, where every
`N i` has finite index in `P i`. -/
theorem exists_msqt_of_finiteIndex [IsHyperbolicGroup G] (hG : IsVirtuallyConvexInRAAG G)
    (P : ι → Subgroup G) (hqc : ∀ i, IsUndistorted (P i))
    (hmal : ∀ i j (g : G), (i ≠ j ∨ g ∉ P i) →
      Finite ↥(P i ⊓ (P j).map (MulAut.conj g).toMonoidHom)) :
    ∃ Pdot : ι → Subgroup G,
      (∀ i, Pdot i ≤ P i ∧ ((Pdot i).subgroupOf (P i)).Normal ∧
        ((Pdot i).subgroupOf (P i)).FiniteIndex) ∧
      ∀ N : ι → Subgroup G, IsFillingKernels P N → (∀ i, N i ≤ Pdot i) →
        (∀ i, ((N i).subgroupOf (P i)).FiniteIndex) →
        IsHyperbolicGroup (G ⧸ fillingKernel N) ∧
          IsVirtuallyConvexInRAAG (G ⧸ fillingKernel N) := sorry

/-- README 5.2, Agol, Theorem A.8 (Wise, Theorem 12.3): for an almost malnormal finite family of
quasiconvex subgroups `H i` of a hyperbolic virtually compact special group there are finite-index
normal subgroups `Hdot i` such that killing any finite-index subgroups `H' i ≤ Hdot i` gives a
hyperbolic virtually compact special group. -/
theorem exists_quotient_isVirtuallyConvexInRAAG [IsHyperbolicGroup G]
    (hG : IsVirtuallyConvexInRAAG G) (H : ι → Subgroup G) (hqc : ∀ i, IsUndistorted (H i))
    (hmal : ∀ i j (g : G), (i ≠ j ∨ g ∉ H i) →
      Finite ↥(H i ⊓ (H j).map (MulAut.conj g).toMonoidHom)) :
    ∃ Hdot : ι → Subgroup G,
      (∀ i, Hdot i ≤ H i ∧ ((Hdot i).subgroupOf (H i)).Normal ∧
        ((Hdot i).subgroupOf (H i)).FiniteIndex) ∧
      ∀ H' : ι → Subgroup G, (∀ i, H' i ≤ Hdot i ∧ ((H' i).subgroupOf (H i)).FiniteIndex) →
        IsHyperbolicGroup (G ⧸ Subgroup.normalClosure (⋃ i, (H' i : Set G))) ∧
          IsVirtuallyConvexInRAAG (G ⧸ Subgroup.normalClosure (⋃ i, (H' i : Set G))) := sorry

end Layer5

/-! ## Layer 6: the quasiconvex hierarchy theorem -/

section Layer6

variable {G : Type u} [Group G]

/-- README 6.3, AGM, Proposition 10.7: a hyperbolic group splitting as a finite graph of groups
with undistorted edge groups and virtually compact special vertex groups is virtually
torsion-free (AGM state it for one-edge splittings). -/
theorem Splitting.isVirtuallyTorsionFree_of_isUndistorted [IsHyperbolicGroup G]
    (S : Splitting G ⊤) (he : ∀ e, IsUndistorted (S.edgeSubgroup e))
    (hv : ∀ b, IsVirtuallyConvexInRAAG (S.vertexSubgroup b)) : IsVirtuallyTorsionFree G := sorry

/-- README 6.4 and 6.5, Agol, Theorem A.41 for finite graphs of groups: a hyperbolic group
splitting as a finite graph of groups with undistorted (quasiconvex) edge groups and virtually
compact special vertex groups is virtually compact special. No malnormality is assumed. -/
theorem Splitting.isVirtuallyConvexInRAAG_of_isUndistorted [IsHyperbolicGroup G]
    (S : Splitting G ⊤) (he : ∀ e, IsUndistorted (S.edgeSubgroup e))
    (hv : ∀ b, IsVirtuallyConvexInRAAG (S.vertexSubgroup b)) : IsVirtuallyConvexInRAAG G := sorry

/-- README 6.5, the quasiconvex hierarchy theorem (Wise, Theorem 13.3; AGM, Theorem 10.2; Agol,
Theorem A.42): a hyperbolic group is virtually compact special if and only if it is in QVH. -/
theorem isVirtuallyConvexInRAAG_iff_isQVH [IsHyperbolicGroup G] :
    IsVirtuallyConvexInRAAG G ↔ IsQVH G ⊤ := sorry

/-- README 6.5: a hyperbolic group with a quasiconvex hierarchy whose terminal groups are
virtually compact special is virtually compact special. -/
theorem Hierarchy.isVirtuallyConvexInRAAG_of_isQuasiconvex [IsHyperbolicGroup G]
    {𝓗 : Hierarchy G ⊤} (hqc : 𝓗.IsQuasiconvex)
    (hterm : ∀ T ∈ 𝓗.terminalSubgroups, IsVirtuallyConvexInRAAG T) :
    IsVirtuallyConvexInRAAG G := sorry

end Layer6

/-! ## Layer 7: weak separation -/

section Layer7

variable {G : Type u} [Group G]

/-- README 7.1, Agol, Theorem A.1, strengthened: for a quasiconvex virtually compact special
subgroup `H` of a hyperbolic group, a finite set `E` outside `H` and a finite set `F`, there is a
hyperbolic quotient in which `H` has finite image avoiding the image of `E`, injective on `F`. -/
theorem exists_hyperbolic_quotient_finite_image [IsHyperbolicGroup G] {H : Subgroup G}
    (hH : IsUndistorted H) (hHs : IsVirtuallyConvexInRAAG H) (E F : Finset G)
    (hE : ∀ g ∈ E, g ∉ H) :
    ∃ (Q : Type u) (_ : Group Q) (φ : G →* Q), Function.Surjective φ ∧ IsHyperbolicGroup Q ∧
      Finite ↥(H.map φ) ∧ (∀ g ∈ E, φ g ∉ H.map φ) ∧ Set.InjOn φ (F : Set G) := sorry

end Layer7

/-! ## Layer 9: invariant colouring measures -/

section Layer9

/-- README 9.1, Agol, Theorem 5.2: a group acting on a countable graph of degree at most `k`
with finitely many orbits of edges preserves a Borel probability measure on the maps to
`Fin (k + 1)` for which almost every map is a proper colouring. -/
theorem exists_invariant_colouring_measure {V : Type*} [Countable V] (Γ : SimpleGraph V)
    {Q : Type*} [Group Q] [MulAction Q V]
    (hinv : ∀ (q : Q) (x y : V), Γ.Adj (q • x) (q • y) ↔ Γ.Adj x y) (k : ℕ)
    (hdeg : ∀ (x : V) (s : Finset V), (∀ y ∈ s, Γ.Adj x y) → s.card ≤ k)
    (hfin : ∃ F : Finset (Sym2 V), ∀ e ∈ Γ.edgeSet, ∃ q : Q, ∃ f ∈ F, Sym2.map (q • ·) f = e) :
    ∃ μ : ProbabilityMeasure (V → Fin (k + 1)),
      (∀ q : Q, (μ : Measure (V → Fin (k + 1))).map (fun c x => c (q⁻¹ • x)) = μ) ∧
      ∀ᵐ c ∂(μ : Measure (V → Fin (k + 1))), ∀ x y, Γ.Adj x y → c x ≠ c y := sorry

end Layer9

/-! ## Layer 10: the gluing equations -/

section Layer10

/-- README 10.3, the integer lemma: a homogeneous integer linear system with a nonzero
nonnegative real solution has a nonzero solution in natural numbers. -/
theorem exists_nat_solution {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ)
    (hx0 : 0 ≤ x) (hx : x ≠ 0) (hAx : (A.map (Int.cast : ℤ → ℝ)).mulVec x = 0) :
    ∃ z : Fin n → ℕ, z ≠ 0 ∧ A.mulVec (fun j => (z j : ℤ)) = 0 := sorry

end Layer10

/-! ## Layer 12: Agol's theorem -/

section Layer12

variable {G : Type u} [Group G]

/-- README 12.1, Agol, Theorem 1.1: a hyperbolic group acting properly and cocompactly on a CAT(0)
cube complex is virtually compact special. -/
theorem isVirtuallyConvexInRAAG_of_isProperCubicalAction [IsHyperbolicGroup G]
    (X : CubeComplex.{v}) (hX : X.IsCAT0) (ρ : G →* Equiv.Perm X.Space) (hρ : X.IsCubicalAction ρ)
    (hp : X.IsProperCubicalAction ρ) (hc : X.IsCocompactCubicalAction ρ) :
    IsVirtuallyConvexInRAAG G := sorry

/-- README 12.2, Agol, Corollary 1.2, with virtual RFRS: a hyperbolic group acting properly and
cocompactly on a CAT(0) cube complex is linear over `ℤ`, has all quasiconvex subgroups separable,
is large unless virtually cyclic, and is virtually RFRS. -/
theorem linear_and_qcerf_and_large_of_isProperCubicalAction [IsHyperbolicGroup G]
    (X : CubeComplex.{v}) (hX : X.IsCAT0) (ρ : G →* Equiv.Perm X.Space) (hρ : X.IsCubicalAction ρ)
    (hp : X.IsProperCubicalAction ρ) (hc : X.IsCocompactCubicalAction ρ) :
    (∃ (n : ℕ) (σ : G →* Matrix.GeneralLinearGroup (Fin n) ℤ), Function.Injective σ) ∧
      (∀ H : Subgroup G, IsUndistorted H → H.IsSeparable) ∧
      (¬ Group.IsVirtuallyCyclic G → IsLarge G) ∧ IsVirtuallyRFRS G := sorry

/-- README 12.2: for a hyperbolic group, being virtually compact special is equivalent to acting
properly and cocompactly on a CAT(0) cube complex. -/
theorem isVirtuallyConvexInRAAG_iff_exists_isProperCubicalAction [IsHyperbolicGroup G] :
    IsVirtuallyConvexInRAAG G ↔
      ∃ (X : CubeComplex.{u}) (ρ : G →* Equiv.Perm X.Space), X.IsCAT0 ∧ X.IsCubicalAction ρ ∧
        X.IsProperCubicalAction ρ ∧ X.IsCocompactCubicalAction ρ := sorry

end Layer12

/-! ## Layer 13: cocompact actions with quasiconvex cell stabilisers -/

section Layer13

variable {G : Type u} [Group G]

/-- README 13.4, Groves–Manning, Theorem D: a hyperbolic group acting cocompactly on a CAT(0)
cube complex, with the stabiliser of every point undistorted and virtually compact special, is
virtually compact special. The stabiliser of a point has finite index in the stabiliser of the
cube containing it in its interior, so the hypothesis is GM18's on cell stabilisers. -/
theorem isVirtuallyConvexInRAAG_of_isCocompactCubicalAction [IsHyperbolicGroup G]
    (X : CubeComplex.{v}) (hX : X.IsCAT0) (ρ : G →* Equiv.Perm X.Space) (hρ : X.IsCubicalAction ρ)
    (hc : X.IsCocompactCubicalAction ρ)
    (hstab : ∀ x : X.Space,
      IsUndistorted ((MulAction.stabilizer (Equiv.Perm X.Space) x).comap ρ) ∧
        IsVirtuallyConvexInRAAG ((MulAction.stabilizer (Equiv.Perm X.Space) x).comap ρ)) :
    IsVirtuallyConvexInRAAG G := sorry

end Layer13

/-! ## Layer 14: applications -/

section Layer14

open Matrix

/-- README 14.1, Bergeron–Wise, Theorem 5.3 (Agol, Theorem 9.3): the fundamental group of a
closed hyperbolic 3-manifold, a torsion-free lattice in `PSL(2, ℂ)` without parabolic elements,
acts freely, properly and cocompactly on a CAT(0) cube complex. -/
theorem exists_free_cocompact_cubical_action (Γ : Subgroup PSL(2, ℂ))
    (hΓ : Γ.IsCofiniteKleinian) (htf : Γ.IsTorsionFreeKleinian)
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g) :
    ∃ (X : CubeComplex.{0}) (ρ : Γ →* Equiv.Perm X.Space), X.IsCAT0 ∧ X.IsCubicalAction ρ ∧
      X.IsProperCubicalAction ρ ∧ X.IsCocompactCubicalAction ρ ∧
      ∀ (g : Γ) (x : X.Space), ρ g x = x → g = 1 := sorry

/-- README 14.1: a cocompact Kleinian group, torsion allowed, is hyperbolic, virtually compact
special, linear over `ℤ`, large and virtually RFRS, and its quasiconvex (equivalently,
geometrically finite) subgroups are separable. -/
theorem cocompact_kleinian_isVirtuallyConvexInRAAG (Γ : Subgroup PSL(2, ℂ))
    (hΓ : Γ.IsCofiniteKleinian) (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g) :
    IsHyperbolicGroup Γ ∧ IsVirtuallyConvexInRAAG Γ ∧
      (∃ (n : ℕ) (σ : Γ →* Matrix.GeneralLinearGroup (Fin n) ℤ), Function.Injective σ) ∧
      IsLarge Γ ∧ IsVirtuallyRFRS Γ ∧ ∀ H : Subgroup Γ, IsUndistorted H → H.IsSeparable := sorry

/-- README 14.2: a hyperbolic Coxeter group with finitely many generators is virtually compact
special. -/
theorem CoxeterSystem.isVirtuallyConvexInRAAG {B W : Type*} [Group W] [Finite B]
    {M : CoxeterMatrix B} (cs : CoxeterSystem M W) [IsHyperbolicGroup W] :
    IsVirtuallyConvexInRAAG W := sorry

end Layer14

end TauCetiRoadmap.CubulatedHyperbolicGroupsAreVirtuallySpecial
