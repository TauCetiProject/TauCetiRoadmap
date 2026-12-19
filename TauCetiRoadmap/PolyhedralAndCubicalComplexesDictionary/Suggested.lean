module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Combinatorics.SimpleGraph.Metric
public import Mathlib.Order.CompletePartialOrder

/-!
# Polyhedral and cubical complexes, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems on cube complexes against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the definitions their statements need: cube complexes (README 4.1) as unit cubes glued by an
equivalence relation subject to conditions (a) and (b) of README 2.1, their vertex links read
through corners (README 5.2), combinatorial maps (README 6.3), nonpositive curvature and CAT(0)
cube complexes (README 7.1, 7.2), the ℓ¹ and ℓ² string pseudometrics and the combinatorial
distance (README 7.3), and property FW_n (README 7.4).

Conventions (README, "Conventions"): cubes are the unit cubes `[0,1]^k` in
`EuclideanSpace ℝ (Fin k)`; a cube complex carries the weak topology, the quotient topology of its
cubes; the cube complexes over which property FW_n quantifies are indexed by types of the
universe of the group.

## Not statable at the pins

* The length structure of the string pseudometric (README 2.2) and the barycentric subdivision,
  Hausdorffness and CW structure of the weak topology (README 3.2, 3.3) are statements about
  complexes of convex cells of every curvature κ. For κ ≠ 0 the model spaces are missing:
  Mathlib's spheres carry the chordal metric, not the angle metric, and neither library has the
  hyperboloid distance in every dimension. Stating them for κ = 0 alone would narrow them.
* The theorem that the Salvetti complex of a simple graph is a nonpositively curved special cube
  complex with fundamental group the right-angled Artin group (README 9.2, 9.3) lacks the Salvetti
  complex as a `CubeComplex`: a term of that structure carries proofs of conditions (a) and (b),
  which for the Salvetti gluing are the first API item of README 9.2, a construction that is
  itself a theorem. Its specialness needs in addition the hyperplanes of README Layer 8.

The theorem on attaching 2-cells to a space along loops at a point, from which README 9.2 computes
the fundamental group of a Salvetti complex, is general algebraic topology: it is stated in
AlgebraicTopology §1.7, not here.
-/

@[expose] public section

noncomputable section

open scoped ENNReal

universe u v

namespace TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

/-! ## Layer 4: Cube complexes -/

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

/-! ## Layer 5: Links -/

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

/-! ## Layer 6: Combinatorial maps and immersions -/

/-- A combinatorial map of cube complexes (README 6.3): a map of the spaces that carries every
cube of `X` by an isometry onto a face of a cube of `Y`, compatibly with the quotient maps. The
face need not be a cube of the index family of `Y`. -/
def IsCombinatorialMap (X : CubeComplex.{u}) (Y : CubeComplex.{v}) (f : X.Space → Y.Space) :
    Prop :=
  ∀ i : X.Index, ∃ (j : Y.Index) (G : Fin (Y.dim j) → Option Bool)
    (g : unitCube (X.dim i) ≃ᵢ cubeFace G),
      ∀ z : unitCube (X.dim i), f (X.proj ⟨i, z⟩) = Y.proj ⟨j, (g z).1⟩

/-! ## Layer 7: Cubical nonpositive curvature -/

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

/-- A string from `x` to `y` in a cube complex (README 2.2): a list of pairs `(aₖ, bₖ)` of points
of cubes with `p a₁ = x`, `p bₖ = p aₖ₊₁` and `p bₘ = y`; the empty list is a string from `x` to
itself. -/
def IsString (X : CubeComplex.{u}) :
    List (Σ i : X.Index, unitCube (X.dim i) × unitCube (X.dim i)) → X.Space → X.Space → Prop
  | [], x, y => x = y
  | s :: l, x, y => X.proj ⟨s.1, s.2.1⟩ = x ∧ IsString X l (X.proj ⟨s.1, s.2.2⟩) y

/-- The string pseudometric of a cube complex built from a distance `d k` on each cube `[0,1]^k`
(README 2.2, 7.3): the infimum, over the strings from `x` to `y`, of the sums of the distances
`d (aₖ, bₖ)`, and `∞` when there is no string. -/
def stringDist (X : CubeComplex.{u}) (d : ∀ k, unitCube k → unitCube k → ℝ≥0∞)
    (x y : X.Space) : ℝ≥0∞ :=
  ⨅ (l : List (Σ i : X.Index, unitCube (X.dim i) × unitCube (X.dim i))) (_ : X.IsString l x y),
    (l.map fun s => d (X.dim s.1) s.2.1 s.2.2).sum

/-- The ℓ² string pseudometric `d₂` of a cube complex (README 7.3): the string pseudometric of the
Euclidean distance on the cubes. -/
def ell2Dist (X : CubeComplex.{u}) : X.Space → X.Space → ℝ≥0∞ :=
  X.stringDist fun _ a b => edist a b

/-- The ℓ¹ string pseudometric `d₁` of a cube complex (README 7.3): the string pseudometric of the
ℓ¹ distance `Σ |aₗ − bₗ|` on the cubes. -/
def ell1Dist (X : CubeComplex.{u}) : X.Space → X.Space → ℝ≥0∞ :=
  X.stringDist fun k a b => ENNReal.ofReal (∑ l : Fin k, |a.1 l - b.1 l|)

/-- README 7.3: on the vertices of a cube complex the ℓ¹ string pseudometric is the combinatorial
distance, the extended distance of the 1-skeleton, which is `∞` between vertices joined by no
edge path. -/
theorem ell1Dist_eq_edist_oneSkeleton (X : CubeComplex.{u}) {x y : X.Space} (hx : X.IsVertex x)
    (hy : X.IsVertex y) : X.ell1Dist x y = (X.oneSkeleton.edist x y : ℝ≥0∞) :=
  sorry

/-- README 7.3: the ℓ² string pseudometric is at most the ℓ¹ string pseudometric. -/
theorem ell2Dist_le_ell1Dist (X : CubeComplex.{u}) (x y : X.Space) :
    X.ell2Dist x y ≤ X.ell1Dist x y :=
  sorry

/-- README 7.3: in a cube complex of dimension at most `n`, for `n ≥ 1`, the ℓ¹ string
pseudometric is at most `√n` times the ℓ² string pseudometric. -/
theorem ell1Dist_le_sqrt_mul_ell2Dist (X : CubeComplex.{u}) {n : ℕ} (hn : 1 ≤ n)
    (hX : X.dimension ≤ n) (x y : X.Space) :
    X.ell1Dist x y ≤ ENNReal.ofReal (Real.sqrt n) * X.ell2Dist x y :=
  sorry

end CubeComplex

/-- Property FW_n (README 7.4; Mun25, Definition 1.1): every cubical action of `G` on an
`n`-dimensional CAT(0) cube complex indexed by a type of the universe of `G` has a fixed point. A
cubical action is a homomorphism `ρ : G →* Equiv.Perm X.Space` all of whose values are
combinatorial maps; since `ρ g⁻¹` is the inverse of `ρ g`, every `ρ g` is then an automorphism
(README 6.3). A fixed point is a point of the space, not necessarily a vertex. -/
def HasPropertyFW (G : Type u) [Group G] (n : ℕ) : Prop :=
  ∀ X : CubeComplex.{u}, X.IsCAT0 → X.dimension = n →
    ∀ ρ : G →* Equiv.Perm X.Space, (∀ g, X.IsCombinatorialMap X (ρ g)) → ∃ x, ∀ g, ρ g x = x

/-- README 7.4: property FW of order `n + 1` implies property FW of order `n`. -/
theorem HasPropertyFW.of_succ {G : Type u} [Group G] {n : ℕ} (h : HasPropertyFW G (n + 1)) :
    HasPropertyFW G n :=
  sorry

end TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary
