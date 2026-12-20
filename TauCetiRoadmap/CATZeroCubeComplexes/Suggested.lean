import Mathlib
import TauCeti.GroupTheory.HaagerupProperty.Basic

/-!
# CAT(0) cube complexes: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; it is not an exhaustive checklist of the README's targets. Every definition
has a real body.

The vocabulary of cube complexes belongs to PolyhedralAndCubicalComplexesDictionary and that of
hyperbolic groups to CoarseGeometryOfGroupsDictionary and GromovHyperbolicGroups. The definitions
this file needs from them are copied verbatim into the marked sections below and are owned there;
README Layer 0 states them as this roadmap uses them, and this file changes none of them.

Hyperplanes of a CAT(0) cube complex are read through the halfspaces of its vertex graph, which
README 3.3 identifies with the halfspaces of its hyperplanes, and a convex subcomplex through its
vertex set, which spans it. The headline theorems stated here are, by README section:

* 1.2 convexity of halfspaces and the distance as a number of separating halfspaces; 1.3 the Helly
  property and the separation of disjoint nonempty convex sets;
* 3.3 the vertex graph of a CAT(0) cube complex is median; 4.1 every median graph is the vertex
  graph of a CAT(0) cube complex; 4.3 contractibility;
* 5.4 bounded hulls of quasiconvex vertex sets;
* 6.2 the graph of 0-cubes of a wallspace is median;
* 7.2 Roller's fixed point theorem; 7.3 the Haagerup property of groups acting properly; 7.4 a
  codimension-one subgroup gives an action without fixed point, and, for a finitely generated
  group, an action with an unbounded vertex orbit gives a codimension-one subgroup;
* 8.3 bounded packing in countable virtually nilpotent groups; 9.1 bounded packing of quasiconvex
  subgroups;
* 9.3 the Bergeron–Wise boundary criterion (in a weaker form); 9.4 the quasiconvex subgroups are
  those acting cocompactly on nonempty convex subcomplexes, and each has a superconvex core;
* 10.3 the Haagerup property of Coxeter groups.

## Not statable at the pins

* Sageev's hyperplane theorems and specialness (README 3.1–3.3: every hyperplane is embedded and
  two-sided with exactly two complementary components, and hyperplanes dual to two edges at a
  vertex cross iff the edges span a square) lack hyperplanes: the midcube complex and its
  components are defined in PolyhedralAndCubicalComplexesDictionary §8.1, and its `Suggested.lean`
  declares no hyperplane.
* The injectivity on fundamental groups of combinatorial local isometries and their lifts onto
  convex subcomplexes (README 5.3) lack local isometries and universal covers of cube complexes,
  which that file does not declare either.
* Sageev's dual cube complex as a CAT(0) cube complex with its induced actions (README 6.2), and the
  theorems about actions on it: the Hruska–Wise criteria for properness (README 8.2) and for local
  finiteness and finite dimension (README 8.3), Sageev's cocompactness (README 9.1), and the
  identification of the complex of the Bergeron–Wise criterion with a dual cube complex (README
  9.3). They lack the dual cube complex as a `CubeComplex`: a term of that structure carries the
  proofs of the gluing conditions, and building the cube completion of a median graph is itself the
  theorem of README 4.1.
-/

noncomputable section

open Set Filter Metric
open scoped ENNReal Pointwise

universe u v

namespace TauCetiRoadmap.CATZeroCubeComplexes

/-! ## Copied from PolyhedralAndCubicalComplexesDictionary

The definitions in this section are copied verbatim from the `Suggested.lean` of
PolyhedralAndCubicalComplexesDictionary, §§4.1, 5.2, 6.3, 7.1 and 7.2, and are owned there. The
section references in their docstrings are to that roadmap's README; this roadmap's README states
them in §§0.1–0.3. -/

section PolyhedralAndCubicalComplexesDictionary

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

/-- The dimension of a cube complex in `ℕ∞`: the supremum of the dimensions of its cubes, `0` for
the empty complex (README 2.1). -/
def dimension (X : CubeComplex.{u}) : ℕ∞ :=
  ⨆ i, (X.dim i : ℕ∞)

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

end CubeComplex

end PolyhedralAndCubicalComplexesDictionary

/-! ## Copied from CoarseGeometryOfGroupsDictionary and GromovHyperbolicGroups

The definitions in this section are copied verbatim from the `Suggested.lean` of
GromovHyperbolicGroups, which copies those owned by CoarseGeometryOfGroupsDictionary from it, and
are owned where their docstrings say. -/

section GromovHyperbolicGroups

variable {X : Type*} [PseudoMetricSpace X]

/-- CoarseGeometryOfGroupsDictionary §3.1 (copied): Gromov's inequality with constant `δ`, with
Mathlib's Gromov product, base point first. The name follows mathlib4#43723. -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ x y z w : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z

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

/-- CoarseGeometryOfGroupsDictionary §4.2 (copied). -/
def IsQuasiconvex {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) (K : ℝ) :
    Prop :=
  ∀ l : List (ι × Bool), P.IsGeodesic l → P.wordProd l ∈ H →
    ∀ k : ℕ, ∃ h ∈ H, (P.wordLength ((P.wordProd (l.take k))⁻¹ * h) : ℝ) ≤ K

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

/-- README Conventions: the word metric hyperbolicity of a generating family, the body of
`Group.Generators.IsHyperbolicWith` in mathlib4#44339. -/
def IsHyperbolicWithGenerators {G ι : Type*} [Group G] (P : Group.Generators G ι) (δ : ℝ) :
    Prop :=
  IsHyperbolicWith (WordMetric P) δ

/-- README 4.3 and Dictionary §4.3: the boundary of `G` for the word metric of `P`, at the base
point `1`. -/
abbrev WordBoundary {G ι : Type*} [Group G] (P : Group.Generators G ι) : Type _ :=
  GromovBoundary (WordMetric P) (1 : WordMetric P)

end GromovHyperbolicGroups

/-! ## Layer 1: Median graphs -/

section MedianGraphs

variable {V : Type*}

/-- README 1.1: the interval `I(x, y)`, the vertices on geodesics from `x` to `y`. -/
def interval (Γ : SimpleGraph V) (x y : V) : Set V :=
  {z | Γ.dist x z + Γ.dist z y = Γ.dist x y}

/-- README 1.1: a median graph, a connected simple graph in which any three vertices have exactly
one vertex in the intersection of their three pairwise intervals. -/
def IsMedianGraph (Γ : SimpleGraph V) : Prop :=
  Γ.Connected ∧ ∀ x y z : V, ∃! m, m ∈ interval Γ x y ∩ interval Γ y z ∩ interval Γ z x

/-- README Conventions: a convex set of vertices, containing the interval between any two of its
points. -/
def IsConvexSet (Γ : SimpleGraph V) (S : Set V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, interval Γ x y ⊆ S

/-- README 1.3: the convex hull of a set of vertices, the least convex set containing it. -/
def graphHull (Γ : SimpleGraph V) (S : Set V) : Set V :=
  ⋂₀ {C | IsConvexSet Γ C ∧ S ⊆ C}

/-- README 1.2: the halfspace `W(u, v)` of the vertices strictly closer to `u` than to `v`. -/
def halfspace (Γ : SimpleGraph V) (u v : V) : Set V :=
  {x | Γ.dist x u < Γ.dist x v}

/-- README 1.2: halfspaces of a median graph are convex. -/
theorem IsMedianGraph.isConvexSet_halfspace {Γ : SimpleGraph V} (hΓ : IsMedianGraph Γ) {u v : V}
    (huv : Γ.Adj u v) : IsConvexSet Γ (halfspace Γ u v) :=
  sorry

/-- README 1.2: the distance between two vertices of a median graph is the number of halfspaces
containing the first and not the second. -/
theorem IsMedianGraph.dist_eq_ncard_halfspaces {Γ : SimpleGraph V} (hΓ : IsMedianGraph Γ)
    (x y : V) :
    Γ.dist x y =
      {S : Set V | (∃ u v, Γ.Adj u v ∧ S = halfspace Γ u v) ∧ x ∈ S ∧ y ∉ S}.ncard :=
  sorry

/-- README 1.3: the Helly property. Finitely many pairwise intersecting convex sets of a median
graph have a common vertex. -/
theorem IsMedianGraph.helly {Γ : SimpleGraph V} (hΓ : IsMedianGraph Γ) {ι : Type*} [Finite ι]
    (C : ι → Set V) (hC : ∀ i, IsConvexSet Γ (C i)) (hCC : ∀ i j, (C i ∩ C j).Nonempty) :
    (⋂ i, C i).Nonempty :=
  sorry

/-- README 1.3 (Roller, Theorem 2.8): two disjoint nonempty convex sets of vertices of a median
graph are separated by a halfspace pair, the first lying in `W(u, v)` and the second in `W(v, u)`
for some edge `uv`. -/
theorem IsMedianGraph.exists_separating_halfspace {Γ : SimpleGraph V} (hΓ : IsMedianGraph Γ)
    {C D : Set V} (hC : IsConvexSet Γ C) (hD : IsConvexSet Γ D) (hCne : C.Nonempty)
    (hDne : D.Nonempty) (hCD : Disjoint C D) :
    ∃ u v, Γ.Adj u v ∧ C ⊆ halfspace Γ u v ∧ D ⊆ halfspace Γ v u :=
  sorry

end MedianGraphs

/-! ## Layers 3 to 5: CAT(0) cube complexes and median graphs -/

namespace CubeComplex

/-- README Conventions: the vertex graph `Γ(X)`, the 1-skeleton graph restricted to the vertices.
Its distance is the combinatorial distance. -/
def vertexGraph (X : CubeComplex.{u}) : SimpleGraph ({x | X.IsVertex x} : Set X.Space) :=
  X.oneSkeleton.induce {x | X.IsVertex x}

/-- README 3.3 (Chepoi, Roller, Theorem 10.3): the vertex graph of a CAT(0) cube complex, of any
dimension and not necessarily locally finite, is a median graph. -/
theorem IsCAT0.isMedianGraph_vertexGraph {X : CubeComplex.{u}} (hX : X.IsCAT0) :
    IsMedianGraph X.vertexGraph :=
  sorry

/-- README 4.3: a CAT(0) cube complex is contractible for the weak topology. -/
theorem IsCAT0.contractibleSpace {X : CubeComplex.{u}} (hX : X.IsCAT0) :
    ContractibleSpace X.Space :=
  sorry

/-- README 5.4: in a CAT(0) cube complex of dimension at most `D`, the convex hull of an
`R`-quasiconvex set of vertices lies in its `D * R`-neighbourhood. -/
theorem IsCAT0.exists_dist_le_of_mem_graphHull {X : CubeComplex.{u}} (hX : X.IsCAT0) {D R : ℕ}
    (hD : X.dimension ≤ D) (Y : Set ({x | X.IsVertex x} : Set X.Space))
    (hY : ∀ a ∈ Y, ∀ b ∈ Y, ∀ z ∈ interval X.vertexGraph a b, ∃ y ∈ Y,
      X.vertexGraph.dist z y ≤ R) :
    ∀ x ∈ graphHull X.vertexGraph Y, ∃ y ∈ Y, X.vertexGraph.dist x y ≤ D * R :=
  sorry

end CubeComplex

/-- README 4.1 (Roller, Theorem 10.3; Chepoi): every median graph is the vertex graph of a CAT(0)
cube complex, its cube completion. -/
theorem IsMedianGraph.exists_isCAT0 {V : Type u} {Γ : SimpleGraph V} (hΓ : IsMedianGraph Γ) :
    ∃ X : CubeComplex.{u}, X.IsCAT0 ∧ Nonempty (X.vertexGraph ≃g Γ) :=
  sorry

/-! ## Layer 6: Wallspaces and the dual cube complex -/

/-- README 6.1 (HW, §2.1 and Remark 2.3): a wallspace. Each wall `w` has two indexed closed
halfspaces `half w false` and `half w true` covering `X`; only finitely many walls separate two
points or betwixt one point; and two walls with the same pair of halfspaces, both pairs being
partitions, are equal. -/
structure Wallspace (X : Type u) where
  /-- The type indexing the walls. -/
  W : Type u
  /-- The two closed halfspaces of a wall. -/
  half : W → Bool → Set X
  /-- Condition (0): the two halfspaces of a wall cover `X`. -/
  union_eq (w : W) : half w false ∪ half w true = univ
  /-- Condition (1): finitely many walls separate two points. -/
  finite_separating (x y : X) :
    {w | x ∈ half w false \ half w true ∧ y ∈ half w true \ half w false}.Finite
  /-- Condition (2): finitely many walls betwixt a point. -/
  finite_betwixt (x : X) : {w | x ∈ half w false ∩ half w true}.Finite
  /-- Condition (3): no duplicate walls that are partitions. -/
  eq_of_partition (w w' : W) : half w false ∩ half w true = ∅ →
    half w' false ∩ half w' true = ∅ →
    ({half w false, half w true} : Set (Set X)) = {half w' false, half w' true} → w = w'

namespace Wallspace

variable {X : Type u} (S : Wallspace X)

/-- README 6.2 (HW, Construction 3.2): a 0-cube of the dual cube complex, an orientation `c`
choosing the halfspace `half w (c w)` of each wall, any two chosen halfspaces meeting, with every
point in all but finitely many chosen halfspaces. -/
def IsDualVertex (c : S.W → Bool) : Prop :=
  (∀ w w', (S.half w (c w) ∩ S.half w' (c w')).Nonempty) ∧
    ∀ x : X, {w | x ∉ S.half w (c w)}.Finite

/-- README 6.2: the graph of 0-cubes, two being adjacent when they differ on exactly one wall. -/
def dualGraph : SimpleGraph {c : S.W → Bool // S.IsDualVertex c} :=
  SimpleGraph.fromRel fun c c' => ∃! w, c.1 w ≠ c'.1 w

/-- README 6.2 (HW, Theorem 3.7 and Proposition 3.8; Nica, Proposition 4.5): the graph of 0-cubes
of a wallspace on a nonempty set is a median graph, the vertex graph of the dual cube complex. -/
theorem isMedianGraph_dualGraph [Nonempty X] : IsMedianGraph S.dualGraph :=
  sorry

end Wallspace

/-! ## Layer 7: Group actions -/

namespace CubeComplex

/-- README Conventions: a cubical action, all of whose values are combinatorial maps
(PolyhedralAndCubicalComplexesDictionary §7.4). -/
def IsCubicalAction (X : CubeComplex.{u}) {G : Type*} [Group G] (ρ : G →* Equiv.Perm X.Space) :
    Prop :=
  ∀ g, X.IsCombinatorialMap X (ρ g)

/-- README Conventions: a proper cubical action, for which only finitely many elements move a
vertex a bounded combinatorial distance. -/
def IsProperCubicalAction (X : CubeComplex.{u}) {G : Type*} [Group G]
    (ρ : G →* Equiv.Perm X.Space) : Prop :=
  ∀ x, X.IsVertex x → ∀ r : ℕ, {g | X.oneSkeleton.dist x (ρ g x) ≤ r}.Finite

/-- README Conventions: a cocompact cubical action, whose translates of one compact set cover the
space. -/
def IsCocompactCubicalAction (X : CubeComplex.{u}) {G : Type*} [Group G]
    (ρ : G →* Equiv.Perm X.Space) : Prop :=
  ∃ K : Set X.Space, IsCompact K ∧ ⋃ g, ρ g '' K = univ

/-- README 7.2 (Roller, Theorem 11.9): a cubical action on a CAT(0) cube complex with a bounded
vertex orbit has a fixed point. -/
theorem IsCAT0.exists_fixedPoint_of_bounded {X : CubeComplex.{u}} (hX : X.IsCAT0) {G : Type*}
    [Group G] (ρ : G →* Equiv.Perm X.Space) (hρ : X.IsCubicalAction ρ) {x : X.Space}
    (hx : X.IsVertex x) (hb : ∃ r : ℕ, ∀ g, X.oneSkeleton.dist x (ρ g x) ≤ r) :
    ∃ y, ∀ g, ρ g y = y :=
  sorry

/-- README 7.3 (proved there from the conditionally negative semidefinite kernel of Niblo–Reeves,
§3): a group acting properly on a CAT(0) cube complex has the Haagerup property. -/
theorem IsCAT0.hasHaagerupProperty {X : CubeComplex.{u}} (hX : X.IsCAT0) {G : Type*} [Group G]
    (ρ : G →* Equiv.Perm X.Space) (hρ : X.IsCubicalAction ρ) (hp : X.IsProperCubicalAction ρ) :
    TauCeti.HasHaagerupProperty G :=
  sorry

end CubeComplex

section Groups

variable {G : Type u} [Group G]

/-- README Conventions: a subset of `G` is `H`-finite if it lies in finitely many right cosets
`H f`. -/
def IsHFinite (H : Subgroup G) (S : Set G) : Prop :=
  ∃ F : Set G, F.Finite ∧ S ⊆ (H : Set G) * F

/-- README 7.4 (Roller §11, (End 1)–(End 3)): `H` has codimension one in `G` if some `H`-invariant
set `A` with `A g Δ A` `H`-finite for every `g` is `H`-proper: neither `A` nor its complement is
`H`-finite. -/
def IsCodimensionOne (H : Subgroup G) : Prop :=
  ∃ A : Set G, (∀ h ∈ H, ∀ a ∈ A, h * a ∈ A) ∧ (∀ g : G, IsHFinite H (symmDiff (A * {g}) A)) ∧
    ¬ IsHFinite H A ∧ ¬ IsHFinite H Aᶜ

/-- README 7.4 (Sageev; Roller, Theorem 11.5): a group with a codimension-one subgroup acts on a
CAT(0) cube complex without a fixed point. -/
theorem IsCodimensionOne.exists_cubicalAction {H : Subgroup G} (hH : IsCodimensionOne H) :
    ∃ (X : CubeComplex.{u}) (ρ : G →* Equiv.Perm X.Space),
      X.IsCAT0 ∧ X.IsCubicalAction ρ ∧ ¬ ∃ x, ∀ g, ρ g x = x :=
  sorry

/-- README 7.4 (Roller, Theorem 11.6, from (b) to (a)): a finitely generated group acting
cubically on a CAT(0) cube complex with an unbounded vertex orbit has a subgroup of codimension
one. -/
theorem CubeComplex.IsCAT0.exists_isCodimensionOne_of_unbounded [Group.FG G]
    {X : CubeComplex.{v}} (hX : X.IsCAT0) (ρ : G →* Equiv.Perm X.Space)
    (hρ : X.IsCubicalAction ρ) {x : X.Space} (hx : X.IsVertex x)
    (hu : ∀ r : ℕ, ∃ g, r < X.oneSkeleton.dist x (ρ g x)) :
    ∃ H : Subgroup G, IsCodimensionOne H :=
  sorry

/-! ## Layer 8: Walls in finitely generated groups -/

/-- README 8.1: the frontier of a subset of `G` in the Cayley graph of `P`, its elements with a
neighbour outside it. -/
def cayleyFrontier {ι : Type*} (P : Group.Generators G ι) (U : Set G) : Set G :=
  {g ∈ U | ∃ i, g * P.val i ∉ U ∨ g * (P.val i)⁻¹ ∉ U}

/-- README 8.1 (HW, Definition 2.10): an `H`-wall `{U, V}`. The pair covers `G` and is preserved
by `H`, an element possibly swapping `U` and `V`; `U ∩ V` is `H`-finite; and `U` and `V` have
frontiers finite modulo the subgroup of `H` preserving both. -/
def IsHWall {ι : Type*} (P : Group.Generators G ι) (H : Subgroup G) (U V : Set G) : Prop :=
  U ∪ V = univ ∧
    (∀ h ∈ H, (h • U = U ∧ h • V = V) ∨ (h • U = V ∧ h • V = U)) ∧
    IsHFinite H (U ∩ V) ∧
    IsHFinite (H ⊓ MulAction.stabilizer G U ⊓ MulAction.stabilizer G V) (cayleyFrontier P U) ∧
    IsHFinite (H ⊓ MulAction.stabilizer G U ⊓ MulAction.stabilizer G V) (cayleyFrontier P V)

/-- README 8.3 (HW, Definition 3.26; HW09, Definition 2.1, read without a metric): `H` has
bounded packing if for every finite `F ⊆ G` there is `M` such that every family of distinct left
cosets `gᵢH` with `gᵢ⁻¹gⱼ ∈ HFH` for `i ≠ j` has at most `M` members. For a proper left-invariant
metric on `G` this is bounded packing for that metric, the sets `F` ranging over its balls. -/
def HasBoundedPacking (H : Subgroup G) : Prop :=
  ∀ F : Set G, F.Finite → ∃ M : ℕ, ∀ s : Finset (G ⧸ H),
    (∀ a ∈ s, ∀ b ∈ s, a ≠ b → ∃ x y : G, (x : G ⧸ H) = a ∧ (y : G ⧸ H) = b ∧ x⁻¹ * y ∈ F) →
      s.card ≤ M

/-- README 8.3 (HW09, Theorem 2.12): every subgroup of a countable virtually nilpotent group has
bounded packing. -/
theorem hasBoundedPacking_of_nilpotent_finiteIndex [Countable G] (N : Subgroup G) [N.FiniteIndex]
    [Group.IsNilpotent N] (H : Subgroup G) : HasBoundedPacking H :=
  sorry

/-! ## Layer 9: Cubulating hyperbolic groups -/

/-- README 9.1 (HW09, Theorem 4.8): quasiconvex subgroups of hyperbolic groups have bounded
packing. -/
theorem IsQuasiconvex.hasBoundedPacking {n : ℕ} {P : Group.Generators G (Fin n)} {δ K : ℝ}
    (hG : IsHyperbolicWithGenerators P δ) {H : Subgroup G} (hH : IsQuasiconvex P H K) :
    HasBoundedPacking H :=
  sorry

/-- README Conventions: the limit set of a subset `S` of `G` in the boundary of `(G, d_P)`, the
classes of sequences of elements of `S` converging at infinity. -/
def setLimitSet {ι : Type*} (P : Group.Generators G ι) (S : Set G) : Set (WordBoundary P) :=
  {ξ | ∃ (x : ℕ → WordMetric P) (hx : ConvergesAtInfinity (1 : WordMetric P) x),
    (∀ n, (WordMetric.ofGroup P).symm (x n) ∈ S) ∧ GromovBoundary.mk x hx = ξ}

/-- README 9.3 (BW, Theorem 1.4, in the wall form its proof uses): if any two distinct boundary
points of a hyperbolic group are separated by the limit sets of the halfspaces of an `H`-wall for
some quasiconvex `H`, then the group acts properly and cocompactly on a CAT(0) cube complex. This is
a weaker form of the README statement, which identifies the complex as the dual of finitely many of
the given walls. -/
theorem bergeronWise {n : ℕ} (P : Group.Generators G (Fin n)) {δ : ℝ}
    (hG : IsHyperbolicWithGenerators P δ)
    (hsep : ∀ u v : WordBoundary P, u ≠ v → ∃ (H : Subgroup G) (K : ℝ) (U V : Set G),
      IsQuasiconvex P H K ∧ IsHWall P H U V ∧
        u ∈ setLimitSet P U \ setLimitSet P V ∧ v ∈ setLimitSet P V \ setLimitSet P U) :
    ∃ (X : CubeComplex.{u}) (ρ : G →* Equiv.Perm X.Space), X.IsCAT0 ∧ X.IsCubicalAction ρ ∧
      X.IsProperCubicalAction ρ ∧ X.IsCocompactCubicalAction ρ :=
  sorry

/-- README 9.4 (convex cores): let a hyperbolic group `G` act properly and cocompactly on a CAT(0)
cube complex `X`. A subgroup `H` is quasiconvex iff it acts cocompactly on a nonempty convex
subcomplex, given here by its vertex set `S`: convex in the vertex graph, `H`-invariant, and
contained in finitely many `H`-orbits. -/
theorem exists_isQuasiconvex_iff_exists_cocompact_convex {n : ℕ} (P : Group.Generators G (Fin n))
    {δ : ℝ} (hG : IsHyperbolicWithGenerators P δ) {X : CubeComplex.{v}} (hX : X.IsCAT0)
    (ρ : G →* Equiv.Perm X.Space) (hρ : X.IsCubicalAction ρ) (hp : X.IsProperCubicalAction ρ)
    (hc : X.IsCocompactCubicalAction ρ) (H : Subgroup G) :
    (∃ K, IsQuasiconvex P H K) ↔ ∃ S : Set X.Space, S.Nonempty ∧ S ⊆ {x | X.IsVertex x} ∧
      IsConvexSet X.vertexGraph {v | (v : X.Space) ∈ S} ∧ (∀ h ∈ H, ρ h '' S = S) ∧
      ∃ F : Set X.Space, F.Finite ∧ S ⊆ ⋃ h ∈ H, ρ h '' F :=
  sorry

/-- README 9.4 (AGM, Definition 5.12 and Lemma 5.13, under the proper cocompact action their proof
uses): a quasiconvex subgroup `H` of a hyperbolic group acting properly and cocompactly on a CAT(0)
cube complex has a superconvex core, a nonempty `H`-invariant convex vertex set `S`, contained in
finitely many `H`-orbits, that contains every bi-infinite combinatorial geodesic staying within
bounded distance of it. -/
theorem IsQuasiconvex.exists_superconvex_core {n : ℕ} {P : Group.Generators G (Fin n)} {δ K : ℝ}
    (hG : IsHyperbolicWithGenerators P δ) {H : Subgroup G} (hH : IsQuasiconvex P H K)
    {X : CubeComplex.{v}} (hX : X.IsCAT0) (ρ : G →* Equiv.Perm X.Space)
    (hρ : X.IsCubicalAction ρ) (hp : X.IsProperCubicalAction ρ)
    (hc : X.IsCocompactCubicalAction ρ) :
    ∃ S : Set X.Space, S.Nonempty ∧ S ⊆ {x | X.IsVertex x} ∧
      IsConvexSet X.vertexGraph {v | (v : X.Space) ∈ S} ∧ (∀ h ∈ H, ρ h '' S = S) ∧
      (∃ F : Set X.Space, F.Finite ∧ S ⊆ ⋃ h ∈ H, ρ h '' F) ∧
      ∀ γ : ℤ → ({x | X.IsVertex x} : Set X.Space),
        (∀ i j, X.vertexGraph.dist (γ i) (γ j) = (i - j).natAbs) →
        (∃ R : ℕ, ∀ i, ∃ y : ({x | X.IsVertex x} : Set X.Space), (y : X.Space) ∈ S ∧
          X.vertexGraph.dist (γ i) y ≤ R) →
        ∀ i, (γ i : X.Space) ∈ S :=
  sorry

end Groups

/-! ## Layer 10: Examples -/

/-- README 10.3 (Niblo–Reeves; Bożejko–Januszkiewicz–Spatzier): a finitely generated Coxeter group
acts properly on the cube complex dual to its reflection walls, so has the Haagerup property. -/
theorem hasHaagerupProperty_of_coxeterSystem {B W : Type*} [Finite B] [Group W]
    {M : CoxeterMatrix B} (cs : CoxeterSystem M W) : TauCeti.HasHaagerupProperty W :=
  sorry

end TauCetiRoadmap.CATZeroCubeComplexes
