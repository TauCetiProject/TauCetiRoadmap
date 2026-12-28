import Mathlib
import TauCeti.Analysis.Convex.Polyhedron.MinkowskiWeyl
import TauCeti.Analysis.Convex.Polyhedron.Face
import TauCeti.Analysis.Convex.MinkowskiCaratheodory

/-!
# Combinatorial convex polytopes: target statements

The roadmap is `README.md`. This file states its targets against the pinned Mathlib and Tau Ceti,
each with `sorry`; the Tau Ceti imports carry the face theory of convex polyhedra that 1.1 connects
to convex hulls of finite sets. A convex polytope is the convex hull of a finite set in a real
normed space; its faces are its exposed subsets (the empty set and the polytope itself
included), the dimension of a face is the dimension of its affine hull, and `faceNumber P k`
counts the nonempty `k`-dimensional
faces. The headlines are the Euler–Poincaré relation `IsConvexPolytope.euler_poincare`, the
Eulerian property of the face lattice `IsConvexPolytope.isEulerian_face`, Descartes' theorem
`IsConvexPolytope.sum_angleDefect_eq_four_pi`, the Dehn–Sommerville equations
`IsSimplicialPolytope.hVector_symm` and `IsSimplePolytope.dehnSommerville`, and McMullen's upper
bound theorem for simplicial polytopes `IsSimplicialPolytope.upperBound`.
-/

namespace TauCetiRoadmap.CombinatorialConvexPolytopes

open Set IncidenceAlgebra
open scoped Real EuclideanGeometry

noncomputable section

section Definitions

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 1.1 A convex polytope: the convex hull of a finite set. -/
def IsConvexPolytope (P : Set E) : Prop :=
  ∃ S : Set E, S.Finite ∧ convexHull ℝ S = P

/-- 1.1 The faces of `P`: its exposed subsets; `∅` and `P` are faces. -/
def faces (P : Set E) : Set (Set E) :=
  {F | IsExposed ℝ P F}

/-- 1.1 The dimension of a set: the dimension of its affine hull (`0` for `∅`). -/
def faceDim (F : Set E) : ℕ :=
  Module.finrank ℝ (vectorSpan ℝ F)

open Classical in
/-- 1.3 The rank of a face in the face lattice: `0` for `∅`, `dim F + 1` otherwise. -/
def faceRank (F : Set E) : ℕ :=
  if F.Nonempty then faceDim F + 1 else 0

/-- 1.1 The face number `f_k(P)`: the number of nonempty faces of `P` of dimension `k`. -/
def faceNumber (P : Set E) (k : ℕ) : ℕ :=
  {F ∈ faces P | F.Nonempty ∧ faceDim F = k}.ncard

/-- 1.1 A facet of `P`: a nonempty face of dimension one less than that of `P`. -/
def IsFacet (P F : Set E) : Prop :=
  F ∈ faces P ∧ F.Nonempty ∧ faceDim F + 1 = faceDim P

/-- 1.3 The face poset of `P`: its faces ordered by inclusion. -/
abbrev Face (P : Set E) : Type _ :=
  {F : Set E // F ∈ faces P}

/-- 3.1 A simplicial polytope: the vertices of every facet are affinely independent. -/
def IsSimplicialPolytope (P : Set E) : Prop :=
  IsConvexPolytope P ∧
    ∀ F, IsFacet P F → AffineIndependent ℝ ((↑) : F.extremePoints ℝ → E)

/-- 3.3 A simple polytope: every vertex lies in exactly `dim P` edges. -/
def IsSimplePolytope (P : Set E) : Prop :=
  IsConvexPolytope P ∧ ∀ v ∈ P.extremePoints ℝ,
    {G ∈ faces P | G.Nonempty ∧ faceDim G = 1 ∧ v ∈ G}.ncard = faceDim P

/-- 3.2 The `h`-vector: `h_k = ∑_{i ≤ k} (-1)^(k-i) C(d-i, k-i) f_{i-1}` with `d = dim P` and
`f_{-1} = 1`. -/
def hVector (P : Set E) (k : ℕ) : ℤ :=
  ∑ i ∈ Finset.range (k + 1), (-1) ^ (k - i) * ((faceDim P - i).choose (k - i) : ℤ) *
    (if i = 0 then 1 else (faceNumber P (i - 1) : ℤ))

/-- 3.4 A shelling of `P`: an enumeration of its facets without repetition in which each facet
meets every earlier facet inside a facet of itself that lies in an earlier facet. -/
def IsShelling (P : Set E) {m : ℕ} (F : Fin m → Set E) : Prop :=
  Function.Injective F ∧ (∀ j, IsFacet P (F j)) ∧ (∀ G, IsFacet P G → G ∈ range F) ∧
    ∀ i j : Fin m, i < j → ∃ l < j, F i ∩ F j ⊆ F l ∩ F j ∧ IsFacet (F j) (F l ∩ F j)

/-- 3.4 The size of the restriction set of the `j`-th facet of a facet enumeration: the vertices
`v` of `F j` whose opposite facet `conv (vert (F j) \ {v})` lies in an earlier facet. -/
def restrictionCard {m : ℕ} (F : Fin m → Set E) (j : Fin m) : ℕ :=
  {v ∈ (F j).extremePoints ℝ |
    ∃ i < j, convexHull ℝ ((F j).extremePoints ℝ \ {v}) ⊆ F i}.ncard

end Definitions

/-- 3.5 The moment curve `t ↦ (t, t², …, t^d)`. -/
def momentCurve (d : ℕ) (t : ℝ) : Fin d → ℝ :=
  fun i => t ^ (i.val + 1)

/-- 3.5 The cyclic polytope with parameter set `T`, the convex hull of the moment-curve points
of `T`. -/
def cyclicPolytope (d : ℕ) (T : Finset ℝ) : Set (Fin d → ℝ) :=
  convexHull ℝ (momentCurve d '' (T : Set ℝ))

section AngleDefinition

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- 2.4 The interior angle of a convex set `F` at a point `v`: the supremum of the angles
`∠ u v w` over points `u, w` of `F` other than `v`. -/
def interiorAngle (F : Set V) (v : V) : ℝ :=
  sSup ((fun p : V × V => ∠ p.1 v p.2) '' ((F \ {v}) ×ˢ (F \ {v})))

end AngleDefinition

section EulerianCopy

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]
  [BoundedOrder P] [GradeMinOrder ℕ P]

/-- 2.2 The predicate `IsEulerian` of EulerianPosetsAndCdIndex (Conventions, Eulerian), restated
verbatim with its section variables because a roadmap's module is not importable: a finite
bounded graded poset is Eulerian when `μ(s, t) = (-1)^(ρ(t) - ρ(s))` for all `s ≤ t`. -/
def IsEulerian : Prop :=
  ∀ s t : P, s ≤ t → mu ℤ s t = (-1) ^ (grade ℕ t - grade ℕ s)

end EulerianCopy

section Layer1

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {P : Set E}

/-- 1.1 The faces of a polytope: it is a convex polyhedron in the sense of Tau Ceti; its vertices
(extreme points) are finitely many, exposed, and span it; every face is the convex hull of the
vertices it contains; there are finitely many faces; and a face of a face is a face. -/
theorem IsConvexPolytope.faces_spec (hP : IsConvexPolytope P) :
    TauCeti.IsConvexPolyhedron P ∧ (P.extremePoints ℝ).Finite ∧
      P.exposedPoints ℝ = P.extremePoints ℝ ∧ convexHull ℝ (P.extremePoints ℝ) = P ∧
      (∀ F ∈ faces P, F = convexHull ℝ (F ∩ P.extremePoints ℝ)) ∧ (faces P).Finite ∧
      ∀ F ∈ faces P, ∀ G ∈ faces F, G ∈ faces P := by
  sorry

/-- 1.2 Vertex figures. Every vertex `v` is cut off from the other vertices by a hyperplane
`l = c`; for any such hyperplane the section `Q = P ∩ {l = c}` is a polytope, the faces of `P`
through `v` meet it in faces of `Q` of rank one less, and every face of `Q` arises from exactly
one face of `P` through `v`. -/
theorem IsConvexPolytope.vertexFigure_faces (hP : IsConvexPolytope P) {v : E}
    (hv : v ∈ P.extremePoints ℝ) :
    (∃ (l : StrongDual ℝ E) (c : ℝ), c < l v ∧ ∀ w ∈ P.extremePoints ℝ, w ≠ v → l w < c) ∧
      ∀ (l : StrongDual ℝ E) (c : ℝ), c < l v → (∀ w ∈ P.extremePoints ℝ, w ≠ v → l w < c) →
        IsConvexPolytope (P ∩ {x | l x = c}) ∧
        (∀ F ∈ faces P, v ∈ F →
          F ∩ {x | l x = c} ∈ faces (P ∩ {x | l x = c}) ∧
            faceRank (F ∩ {x | l x = c}) + 1 = faceRank F) ∧
        ∀ G ∈ faces (P ∩ {x | l x = c}),
          ∃! F, F ∈ faces P ∧ v ∈ F ∧ F ∩ {x | l x = c} = G := by
  sorry

/-- 1.3 The face poset of a polytope is graded by `faceRank` and has the diamond property:
a strict inclusion of faces raises the rank, a cover raises it by one, and an interval of length
two contains exactly two faces strictly inside. -/
theorem IsConvexPolytope.face_graded (hP : IsConvexPolytope P) :
    (∀ F G : Face P, F < G → faceRank F.1 < faceRank G.1) ∧
      (∀ F G : Face P, F ⋖ G → faceRank G.1 = faceRank F.1 + 1) ∧
      ∀ F G : Face P, F ≤ G → faceRank G.1 = faceRank F.1 + 2 →
        {H : Face P | F < H ∧ H < G}.ncard = 2 := by
  sorry

end Layer1

section Layer2

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {P : Set E}

/-- 2.1 The Euler–Poincaré relation: for a nonempty polytope of dimension `d`,
`f_0 - f_1 + ⋯ + (-1)^d f_d = 1`, where `f_d = 1` counts the polytope itself. -/
theorem IsConvexPolytope.euler_poincare (hP : IsConvexPolytope P) (hne : P.Nonempty) :
    ∑ k ∈ Finset.range (faceDim P + 1), (-1 : ℤ) ^ k * faceNumber P k = 1 := by
  sorry

/-- 2.2 The face lattice of a polytope is Eulerian: for any finiteness, bounded-order and grading
instances on the face poset whose grade is `faceRank`, the poset satisfies `IsEulerian`. -/
theorem IsConvexPolytope.isEulerian_face (hP : IsConvexPolytope P) [Fintype (Face P)]
    [DecidableEq (Face P)] [LocallyFiniteOrder (Face P)] [BoundedOrder (Face P)]
    [GradeMinOrder ℕ (Face P)] (hgrade : ∀ F : Face P, grade ℕ F = faceRank F.1) :
    IsEulerian (Face P) := by
  sorry

/-- 2.3 Face numbers of a `3`-polytope: `f₁ ≤ 3f₀ - 6`, `f₂ ≤ 2f₀ - 4`, `f₁ ≤ 3f₂ - 6` and
`f₀ ≤ 2f₂ - 4`, with `f₂ = 2f₀ - 4` exactly for simplicial and `f₀ = 2f₂ - 4` exactly for
simple polytopes. -/
theorem IsConvexPolytope.faceNumber_bounds_of_faceDim_eq_three (hP : IsConvexPolytope P)
    (h3 : faceDim P = 3) :
    (faceNumber P 1 : ℤ) ≤ 3 * faceNumber P 0 - 6 ∧
      (faceNumber P 2 : ℤ) ≤ 2 * faceNumber P 0 - 4 ∧
      (faceNumber P 1 : ℤ) ≤ 3 * faceNumber P 2 - 6 ∧
      (faceNumber P 0 : ℤ) ≤ 2 * faceNumber P 2 - 4 ∧
      ((faceNumber P 2 : ℤ) = 2 * faceNumber P 0 - 4 ↔ IsSimplicialPolytope P) ∧
      ((faceNumber P 0 : ℤ) = 2 * faceNumber P 2 - 4 ↔ IsSimplePolytope P) := by
  sorry

end Layer2

section Angles

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  {P : Set V}

/-- 2.4 The interior angles of a convex polygon with `n` vertices sum to `(n - 2) π`. -/
theorem IsConvexPolytope.sum_interiorAngle_of_faceDim_eq_two (hP : IsConvexPolytope P)
    (h2 : faceDim P = 2) :
    ∑ᶠ v ∈ P.extremePoints ℝ, interiorAngle P v = ((P.extremePoints ℝ).ncard - 2 : ℝ) * π := by
  sorry

/-- 2.5 Descartes' theorem: the angle defects `2π - ∑ (angles of the facets at v)` of the
vertices of a `3`-polytope sum to `4π`. -/
theorem IsConvexPolytope.sum_angleDefect_eq_four_pi (hP : IsConvexPolytope P)
    (h3 : faceDim P = 3) :
    ∑ᶠ v ∈ P.extremePoints ℝ,
      (2 * π - ∑ᶠ (F : Set V) (_ : IsFacet P F ∧ v ∈ F), interiorAngle F v) = 4 * π := by
  sorry

end Angles

section Layer3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {P : Set E}

/-- 3.1 In a simplicial polytope every proper face is a simplex whose faces are spanned by the
subsets of its vertices: the vertices of a proper face `F` are affinely independent, and every
set `S` of them spans a face of rank `|S|`. For facets of full-dimensional simplicial polytopes,
the face part is PaperLib's
`Convex.IsSimplicialPolytope.isFace_convexHull_of_subset_extremePoints_of_isFacet`. -/
theorem IsSimplicialPolytope.properFace_simplex (hP : IsSimplicialPolytope P) {F : Set E}
    (hF : F ∈ faces P) (hFP : F ≠ P) :
    AffineIndependent ℝ ((↑) : F.extremePoints ℝ → E) ∧
      ∀ S ⊆ F.extremePoints ℝ, convexHull ℝ S ∈ faces P ∧ faceRank (convexHull ℝ S) = S.ncard := by
  sorry

/-- 3.2 The Dehn–Sommerville equations for simplicial polytopes: `h_k = h_{d-k}` for
`k ≤ d = dim P`. -/
theorem IsSimplicialPolytope.hVector_symm (hP : IsSimplicialPolytope P) {k : ℕ}
    (hk : k ≤ faceDim P) :
    hVector P k = hVector P (faceDim P - k) := by
  sorry

/-- 3.3 The Dehn–Sommerville equations for simple polytopes (Pak's form): for `k ≤ d = dim P`,
`∑_{i=k}^{d} (-1)^i C(i, k) f_i = ∑_{i=d-k}^{d} (-1)^(d-i) C(i, d-k) f_i`. -/
theorem IsSimplePolytope.dehnSommerville (hP : IsSimplePolytope P) {k : ℕ}
    (hk : k ≤ faceDim P) :
    ∑ i ∈ Finset.Icc k (faceDim P), (-1 : ℤ) ^ i * (i.choose k : ℤ) * faceNumber P i =
      ∑ i ∈ Finset.Icc (faceDim P - k) (faceDim P),
        (-1 : ℤ) ^ (faceDim P - i) * (i.choose (faceDim P - k) : ℤ) * faceNumber P i := by
  sorry

/-- 3.4 Shellings of simplicial polytopes of dimension at least two. For every vertex `v` there
is a shelling in which the facets containing `v` come first; and for every shelling the number of
facets with restriction set of size `k` is `h_k`, for `k ≤ dim P`. -/
theorem IsSimplicialPolytope.shelling (hP : IsSimplicialPolytope P) (hd : 2 ≤ faceDim P) :
    (∀ v ∈ P.extremePoints ℝ, ∃ (m : ℕ) (F : Fin m → Set E) (s : ℕ),
        IsShelling P F ∧ ∀ j : Fin m, v ∈ F j ↔ j.val < s) ∧
      ∀ (m : ℕ) (F : Fin m → Set E), IsShelling P F → ∀ k ≤ faceDim P,
        hVector P k = ({j : Fin m | restrictionCard F j = k}.ncard : ℤ) := by
  sorry

/-- 3.5 Cyclic polytopes. If `T` has at least `d + 1` elements, and `d ≥ 2` or `T` has exactly
`d + 1` elements, the cyclic polytope is a simplicial `d`-polytope whose vertices are the
moment-curve points of `T`; it is neighbourly (every set of at most `d / 2` of them spans a face);
and its `h`-vector is `h_k = C(n - d - 1 + m, m)` with `n = |T|` and `m = min k (d - k)`. -/
theorem cyclicPolytope_spec {d : ℕ} {T : Finset ℝ} (hT : d + 1 ≤ T.card)
    (hd : 2 ≤ d ∨ T.card = d + 1) :
    IsSimplicialPolytope (cyclicPolytope d T) ∧ faceDim (cyclicPolytope d T) = d ∧
      (cyclicPolytope d T).extremePoints ℝ = momentCurve d '' (T : Set ℝ) ∧
      (∀ S ⊆ T, 2 * S.card ≤ d →
        convexHull ℝ (momentCurve d '' (S : Set ℝ)) ∈ faces (cyclicPolytope d T)) ∧
      ∀ k ≤ d, hVector (cyclicPolytope d T) k =
        ((T.card - d - 1 + min k (d - k)).choose (min k (d - k)) : ℤ) := by
  sorry

/-- 3.6 McMullen's upper bound theorem for simplicial polytopes: for a simplicial polytope of
dimension `d` with `n` vertices, `(k + 1) h_{k+1} ≤ (n - d + k) h_k` for `k < d`,
`h_k ≤ C(n - d - 1 + m, m)` with `m = min k (d - k)`, and every face number is at most that of
the cyclic polytope with `n` vertices in dimension `d`. -/
theorem IsSimplicialPolytope.upperBound (hP : IsSimplicialPolytope P) {d n : ℕ}
    (hd : faceDim P = d) (hn : (P.extremePoints ℝ).ncard = n) :
    (∀ k < d, ((k : ℤ) + 1) * hVector P (k + 1) ≤ ((n : ℤ) - d + k) * hVector P k) ∧
      (∀ k ≤ d, hVector P k ≤ ((n - d - 1 + min k (d - k)).choose (min k (d - k)) : ℤ)) ∧
      ∀ T : Finset ℝ, T.card = n → ∀ j, faceNumber P j ≤ faceNumber (cyclicPolytope d T) j := by
  sorry

end Layer3

end

end TauCetiRoadmap.CombinatorialConvexPolytopes
