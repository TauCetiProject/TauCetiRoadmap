import Mathlib

/-!
# Delaunay triangulations: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; the statements below are suggested
forms of its targets, not an exhaustive checklist. Every theorem is `sorry`; every definition has a
real body.

A triangulation of a finite point set `V` is a geometric simplicial complex whose vertex set is `V`
and whose underlying space is the convex hull of `V`. A simplex is Delaunay when some sphere
through its vertices has no point of `V` in its open ball, and strongly Delaunay when no point of
`V` other than its own vertices lies in the closed ball.

The headlines are: a strongly Delaunay simplex lies in every Delaunay triangulation
(`mem_faces_of_isStronglyDelaunay`); every finite point set has a triangulation
(`exists_isTriangulation`); in the plane, the Delaunay lemma (`isDelaunayTriangulation_tfae`), the
flip lemma (`exists_isFlip_of_not_isLocallyDelaunay`), the bound on Lawson flip sequences
(`lawsonFlip_chain_length_le`), existence and uniqueness of Delaunay triangulations
(`exists_isDelaunayTriangulation`, `eq_of_isDelaunayTriangulation`), and the optimality of the
angle vector (`isDelaunayTriangulation_of_angleVector_maximal`, `angleVector_lt_of_ne`). Every
headline theorem of the roadmap is statable at the pins and is stated here.
-/

noncomputable section

open Finset Geometry
open scoped EuclideanGeometry

namespace TauCetiRoadmap.DelaunayTriangulations

/-! ## Triangulations of a finite point set -/

section Triangulations

variable {F : Type*} [AddCommGroup F] [Module ℝ F]

/-- 0.1 A triangulation of a finite point set `V`: a simplicial complex whose vertex set is `V` and
whose underlying space is the convex hull of `V`. -/
structure IsTriangulation (T : SimplicialComplex ℝ F) (V : Finset F) : Prop where
  vertices_eq : T.vertices = (V : Set F)
  space_eq : T.space = convexHull ℝ (V : Set F)

end Triangulations

section Delaunay

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [DecidableEq E]

/-- 0.2 A finite set `σ ⊆ V` is Delaunay with respect to `V` when some sphere passes through every
point of `σ` and its open ball contains no point of `V`. -/
def IsDelaunay (V σ : Finset E) : Prop :=
  σ ⊆ V ∧ ∃ s : EuclideanGeometry.Sphere E, (σ : Set E) ⊆ Metric.sphere s.center s.radius ∧
    Disjoint (Metric.ball s.center s.radius) (V : Set E)

/-- 0.2 A finite set `σ ⊆ V` is strongly Delaunay with respect to `V` when some sphere passes
through every point of `σ` and the only points of `V` in its closed ball are those of `σ`. -/
def IsStronglyDelaunay (V σ : Finset E) : Prop :=
  σ ⊆ V ∧ ∃ s : EuclideanGeometry.Sphere E, (σ : Set E) ⊆ Metric.sphere s.center s.radius ∧
    (V : Set E) ∩ Metric.closedBall s.center s.radius ⊆ σ

/-- 0.3 A Delaunay triangulation of `V`: a triangulation of `V` all of whose faces are Delaunay. -/
def IsDelaunayTriangulation (T : SimplicialComplex ℝ E) (V : Finset E) : Prop :=
  IsTriangulation T V ∧ ∀ σ ∈ T.faces, IsDelaunay V σ

/-- 0.4 A set `e` (in practice an edge) is locally Delaunay in `T` when, for any two distinct
triangles `t₁`, `t₂` of `T` containing it, `e` is Delaunay with respect to the vertices of
`t₁ ∪ t₂`. An edge of fewer than two triangles is locally Delaunay. -/
def IsLocallyDelaunay (T : SimplicialComplex ℝ E) (e : Finset E) : Prop :=
  ∀ t₁ ∈ T.faces, ∀ t₂ ∈ T.faces, t₁.card = 3 → t₂.card = 3 → e ⊆ t₁ → e ⊆ t₂ → t₁ ≠ t₂ →
    IsDelaunay (t₁ ∪ t₂) e

/-- 0.5 `T'` is obtained from `T` by flipping the edge `{a, b}` of the triangles `{a, b, c}` and
`{a, b, d}`: these two triangles and the edge are replaced by `{a, c, d}`, `{b, c, d}` and
`{c, d}`. That `T'` is a simplicial complex is part of the data. -/
def IsFlip (T T' : SimplicialComplex ℝ E) (a b c d : E) : Prop :=
  ({a, b, c} : Finset E) ∈ T.faces ∧ ({a, b, d} : Finset E) ∈ T.faces ∧
    ({a, b, c} : Finset E).card = 3 ∧ ({a, b, d} : Finset E).card = 3 ∧ c ≠ d ∧
    T'.faces = (T.faces \ {{a, b}, {a, b, c}, {a, b, d}}) ∪ {{c, d}, {a, c, d}, {b, c, d}}

/-- 0.5 A Lawson flip: the flip of an edge that is not locally Delaunay. -/
def IsLawsonFlip (T T' : SimplicialComplex ℝ E) : Prop :=
  ∃ a b c d : E, IsFlip T T' a b c d ∧ ¬ IsLocallyDelaunay T {a, b}

/-- 0.6 The angle of the triangle `t` at its vertex `p`. For `t = {p, q, r}` with three distinct
points the double sum is `∠ q p r + ∠ r p q`, so the value is `∠ q p r`. -/
def cornerAngle (t : Finset E) (p : E) : ℝ :=
  (∑ q ∈ t.erase p, ∑ r ∈ (t.erase p).erase q, ∠ q p r) / 2

open Classical in
/-- 0.6 The triangles of `T` with vertices in `V`. -/
def triangles (V : Finset E) (T : SimplicialComplex ℝ E) : Finset (Finset E) :=
  V.powerset.filter fun t => t ∈ T.faces ∧ t.card = 3

/-- 0.6 The multiset of the angles of the triangles of `T`, three for each triangle. -/
def angleMultiset (V : Finset E) (T : SimplicialComplex ℝ E) : Multiset ℝ :=
  (triangles V T).val.bind fun t => t.val.map (cornerAngle t)

/-- 0.6 The angle vector of `T`: its angles listed in increasing order. -/
def angleVector (V : Finset E) (T : SimplicialComplex ℝ E) : List ℝ :=
  (angleMultiset V T).sort (· ≤ ·)

/-! ## Layer 1: empty spheres in any dimension -/

omit [DecidableEq E] in
/-- 1.1 The lifting criterion. `σ` is Delaunay with respect to `V` if and only if
`σ ⊆ V` and some affine function agrees with `‖·‖²` on `σ` and lies below it on `V`. -/
theorem isDelaunay_iff_exists_affineMap {V σ : Finset E} :
    IsDelaunay V σ ↔ σ ⊆ V ∧ ∃ L : E →ᵃ[ℝ] ℝ, (∀ v ∈ σ, L v = ‖v‖ ^ 2) ∧
      ∀ v ∈ V, L v ≤ ‖v‖ ^ 2 := by
  sorry

omit [DecidableEq E] in
/-- 1.1 The lifting criterion, strong form: the affine function lies strictly below `‖·‖²` at
the points of `V` outside `σ`. -/
theorem isStronglyDelaunay_iff_exists_affineMap {V σ : Finset E} :
    IsStronglyDelaunay V σ ↔ σ ⊆ V ∧ ∃ L : E →ᵃ[ℝ] ℝ, (∀ v ∈ σ, L v = ‖v‖ ^ 2) ∧
      ∀ v ∈ V, v ∉ σ → L v < ‖v‖ ^ 2 := by
  sorry

/-- 1.2 A strongly Delaunay set and a Delaunay set meet in the convex hull of their common
points. -/
theorem convexHull_inter_convexHull_of_isStronglyDelaunay {V σ τ : Finset E}
    (hσ : IsStronglyDelaunay V σ) (hτ : IsDelaunay V τ) :
    convexHull ℝ (σ : Set E) ∩ convexHull ℝ (τ : Set E) =
      convexHull ℝ ((σ ∩ τ : Finset E) : Set E) := by
  sorry

omit [DecidableEq E] in
/-- 1.3 Every Delaunay triangulation of `V` contains every nonempty, affinely independent, strongly
Delaunay set. -/
theorem mem_faces_of_isStronglyDelaunay {V σ : Finset E} {T : SimplicialComplex ℝ E}
    (hT : IsDelaunayTriangulation T V) (hσ : IsStronglyDelaunay V σ) (hne : σ.Nonempty)
    (hind : AffineIndependent ℝ ((↑) : σ → E)) :
    σ ∈ T.faces := by
  sorry

/-! ## Layer 2: triangulations and flips -/

/-- 2.1 Every finite point set in a real normed space has a triangulation. -/
theorem exists_isTriangulation {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (V : Finset F) : ∃ T : SimplicialComplex ℝ F, IsTriangulation T V := by
  sorry

/-- 2.2 The Delaunay lemma. For a triangulation of a finite set in a Euclidean plane, the
following are equivalent: it is a Delaunay triangulation; every triangle is Delaunay; every edge
is Delaunay; every edge is locally Delaunay. -/
theorem isDelaunayTriangulation_tfae (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V) :
    List.TFAE [IsDelaunayTriangulation T V,
      ∀ t ∈ T.faces, t.card = 3 → IsDelaunay V t,
      ∀ e ∈ T.faces, e.card = 2 → IsDelaunay V e,
      ∀ e ∈ T.faces, e.card = 2 → IsLocallyDelaunay T e] := by
  sorry

/-- 2.3 The flip lemma. In a Euclidean plane, an edge `{a, b}` of two triangles `{a, b, c}`,
`{a, b, d}` of a triangulation that is not locally Delaunay can be flipped; the result is a
triangulation of the same set in which the new edge `{c, d}` is locally Delaunay. -/
theorem exists_isFlip_of_not_isLocallyDelaunay (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {a b c d : E}
    (habc : ({a, b, c} : Finset E) ∈ T.faces) (habd : ({a, b, d} : Finset E) ∈ T.faces)
    (hc : ({a, b, c} : Finset E).card = 3) (hd : ({a, b, d} : Finset E).card = 3) (hcd : c ≠ d)
    (hnot : ¬ IsLocallyDelaunay T {a, b}) :
    ∃ T' : SimplicialComplex ℝ E, IsFlip T T' a b c d ∧ IsTriangulation T' V ∧
      IsLocallyDelaunay T' {c, d} := by
  sorry

/-- 2.4 Lawson flips terminate. In a Euclidean plane, a sequence of `m` Lawson flips starting from
a triangulation of `V` has `m ≤ (#V).choose 2`. -/
theorem lawsonFlip_chain_length_le (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T : ℕ → SimplicialComplex ℝ E} {m : ℕ} (h0 : IsTriangulation (T 0) V)
    (hstep : ∀ i < m, IsLawsonFlip (T i) (T (i + 1))) :
    m ≤ V.card.choose 2 := by
  sorry

omit [DecidableEq E] in
/-- 2.5 Every finite set in a Euclidean plane has a Delaunay triangulation. -/
theorem exists_isDelaunayTriangulation (hE : Module.finrank ℝ E = 2) (V : Finset E) :
    ∃ T : SimplicialComplex ℝ E, IsDelaunayTriangulation T V := by
  sorry

omit [DecidableEq E] in
/-- 2.6 Uniqueness. In a Euclidean plane, if no four points of `V` lie on a common sphere whose
open ball contains no point of `V`, then `V` has at most one Delaunay triangulation. -/
theorem eq_of_isDelaunayTriangulation (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T₁ T₂ : SimplicialComplex ℝ E} (h₁ : IsDelaunayTriangulation T₁ V)
    (h₂ : IsDelaunayTriangulation T₂ V) (hgen : ∀ q ⊆ V, q.card = 4 → ¬ IsDelaunay V q) :
    T₁ = T₂ := by
  sorry

/-! ## Layer 3: the angle optimality of Delaunay triangulations -/

/-- 3.1 A Lawson flip raises the smallest angle: some angle of the two old triangles is smaller
than every angle of the two new ones. -/
theorem exists_lt_cornerAngle_of_isFlip (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T T' : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {a b c d : E}
    (hf : IsFlip T T' a b c d) (hnot : ¬ IsLocallyDelaunay T {a, b}) :
    ∃ θ₀ ∈ ({a, b, c} : Finset E).val.map (cornerAngle {a, b, c}) +
        ({a, b, d} : Finset E).val.map (cornerAngle {a, b, d}),
      ∀ θ ∈ ({a, c, d} : Finset E).val.map (cornerAngle {a, c, d}) +
        ({b, c, d} : Finset E).val.map (cornerAngle {b, c, d}), θ₀ < θ := by
  sorry

/-- 3.2 A Lawson flip increases the angle vector lexicographically. -/
theorem angleVector_lt_of_isLawsonFlip (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T T' : SimplicialComplex ℝ E} (hT : IsTriangulation T V) (hf : IsLawsonFlip T T') :
    List.Lex (· < ·) (angleVector V T) (angleVector V T') := by
  sorry

/-- 3.3 A triangulation whose angle vector is lexicographically maximal is Delaunay. -/
theorem isDelaunayTriangulation_of_angleVector_maximal (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V)
    (hmax : ∀ T' : SimplicialComplex ℝ E, IsTriangulation T' V →
      ¬ List.Lex (· < ·) (angleVector V T) (angleVector V T')) :
    IsDelaunayTriangulation T V := by
  sorry

/-- 3.3 Some Delaunay triangulation has a lexicographically maximal angle vector. -/
theorem exists_isDelaunayTriangulation_angleVector_maximal (hE : Module.finrank ℝ E = 2)
    (V : Finset E) :
    ∃ T : SimplicialComplex ℝ E, IsDelaunayTriangulation T V ∧
      ∀ T' : SimplicialComplex ℝ E, IsTriangulation T' V →
        ¬ List.Lex (· < ·) (angleVector V T) (angleVector V T') := by
  sorry

/-- 3.4 If no four points of `V` lie on a common sphere whose open ball contains no point of `V`,
the angle vector of the Delaunay triangulation is lexicographically larger than that of every
other triangulation. -/
theorem angleVector_lt_of_ne (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {D T : SimplicialComplex ℝ E} (hD : IsDelaunayTriangulation D V) (hT : IsTriangulation T V)
    (hgen : ∀ q ⊆ V, q.card = 4 → ¬ IsDelaunay V q) (hne : T ≠ D) :
    List.Lex (· < ·) (angleVector V T) (angleVector V D) := by
  sorry

end Delaunay

end TauCetiRoadmap.DelaunayTriangulations
