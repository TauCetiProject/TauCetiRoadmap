import Mathlib

/-!
# The cotangent Laplacian of planar triangulations: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; the statements below are suggested
forms of its targets, not an exhaustive checklist. Every theorem is `sorry`; every definition has a
real body.

A triangulation of a finite set `V` of a Euclidean plane is a geometric simplicial complex with
vertex set `V` and underlying space the convex hull of `V`. A piecewise linear interpolant of
`f : E → ℝ` on `T` is a function that agrees, on the convex hull of every face, with an affine
function taking the values of `f` at the vertices of that face. Its Dirichlet energy is the
integral of the squared norm of its derivative over the convex hull of `V`, for the volume of the
inner product space. The cotangent weight of two points is half the sum, over the triangles
containing both, of the cotangents of the angles opposite them.

The headlines are: the cotangent formula for the energy (`dirichletEnergy_eq_sum_cotWeight`) and
its bilinear form (`integral_inner_gradient_eq_sum_mul_cotLaplacian`); the characterisation of
Delaunay triangulations by nonnegative interior weights
(`isDelaunayTriangulation_iff_cotWeight_nonneg`); the equality of the weights of any two
Delaunay triangulations of the same set (`cotWeight_eq_of_isDelaunayTriangulation`); the flip
comparison identity (`dirichletEnergy_sub_dirichletEnergy_of_isFlip`); Rippa's theorem, that flipping to a locally
Delaunay edge does not raise the energy (`dirichletEnergy_le_of_isFlip`), so that the energy is
least at every Delaunay triangulation (`exists_isDelaunayTriangulation_dirichletEnergy_le`,
`dirichletEnergy_le_of_isDelaunayTriangulation`); and the minimality of Musin's harmonic index at
every Delaunay triangulation, strict against triangulations that are not Delaunay
(`harmonicIndex_le_of_isDelaunayTriangulation`). Every headline theorem of the
roadmap is statable at the pins and is stated here.

The definitions `IsTriangulation`, `IsDelaunay`, `IsDelaunayTriangulation`, `IsLocallyDelaunay`,
`IsFlip`, `IsLawsonFlip` and `triangles` are the declarations of the same names of the roadmap
DelaunayTriangulations (§§0.1–0.6), repeated verbatim so that the statements elaborate.
-/

noncomputable section

open Finset Geometry MeasureTheory
open scoped EuclideanGeometry RealInnerProductSpace

namespace TauCetiRoadmap.CotangentLaplacianOfPlanarTriangulations

/-! ## Layer 0: triangulations, interpolants, energies and weights -/

section Triangulations

variable {F : Type*} [AddCommGroup F] [Module ℝ F]

/-- 0.1 `IsTriangulation` of the roadmap DelaunayTriangulations (§0.1), repeated so that the
statements elaborate. A triangulation of a finite point set `V`: a simplicial complex whose vertex
set is `V` and whose underlying space is the convex hull of `V`. -/
structure IsTriangulation (T : SimplicialComplex ℝ F) (V : Finset F) : Prop where
  vertices_eq : T.vertices = (V : Set F)
  space_eq : T.space = convexHull ℝ (V : Set F)

end Triangulations

section Delaunay

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [DecidableEq E]

/-- 0.1 `IsDelaunay` of the roadmap DelaunayTriangulations (§0.2), repeated so that the statements
elaborate. A finite set `σ ⊆ V` is Delaunay with respect to `V` when some sphere passes through
every point of `σ` and its open ball contains no point of `V`. -/
def IsDelaunay (V σ : Finset E) : Prop :=
  σ ⊆ V ∧ ∃ s : EuclideanGeometry.Sphere E, (σ : Set E) ⊆ Metric.sphere s.center s.radius ∧
    Disjoint (Metric.ball s.center s.radius) (V : Set E)

/-- 0.1 `IsDelaunayTriangulation` of the roadmap DelaunayTriangulations (§0.3), repeated so that the
statements elaborate. A triangulation of `V` all of whose faces are Delaunay. -/
def IsDelaunayTriangulation (T : SimplicialComplex ℝ E) (V : Finset E) : Prop :=
  IsTriangulation T V ∧ ∀ σ ∈ T.faces, IsDelaunay V σ

/-- 0.1 `IsLocallyDelaunay` of the roadmap DelaunayTriangulations (§0.4), repeated so that the
statements elaborate. For any two distinct triangles `t₁`, `t₂` of `T` containing `e`, `e` is
Delaunay with respect to the vertices of `t₁ ∪ t₂`. -/
def IsLocallyDelaunay (T : SimplicialComplex ℝ E) (e : Finset E) : Prop :=
  ∀ t₁ ∈ T.faces, ∀ t₂ ∈ T.faces, t₁.card = 3 → t₂.card = 3 → e ⊆ t₁ → e ⊆ t₂ → t₁ ≠ t₂ →
    IsDelaunay (t₁ ∪ t₂) e

/-- 0.1 `IsFlip` of the roadmap DelaunayTriangulations (§0.5), repeated so that the statements
elaborate. `T'` arises from `T` by replacing the triangles `{a, b, c}`, `{a, b, d}` and the edge
`{a, b}` by `{a, c, d}`, `{b, c, d}` and `{c, d}`. -/
def IsFlip (T T' : SimplicialComplex ℝ E) (a b c d : E) : Prop :=
  ({a, b, c} : Finset E) ∈ T.faces ∧ ({a, b, d} : Finset E) ∈ T.faces ∧
    ({a, b, c} : Finset E).card = 3 ∧ ({a, b, d} : Finset E).card = 3 ∧ c ≠ d ∧
    T'.faces = (T.faces \ {{a, b}, {a, b, c}, {a, b, d}}) ∪ {{c, d}, {a, c, d}, {b, c, d}}

/-- 0.1 `IsLawsonFlip` of the roadmap DelaunayTriangulations (§0.5), repeated so that the statements
elaborate. The flip of an edge that is not locally Delaunay. -/
def IsLawsonFlip (T T' : SimplicialComplex ℝ E) : Prop :=
  ∃ a b c d : E, IsFlip T T' a b c d ∧ ¬ IsLocallyDelaunay T {a, b}

open Classical in
/-- 0.1 `triangles` of the roadmap DelaunayTriangulations (§0.6), repeated so that the statements
elaborate. The triangles of `T` with vertices in `V`. -/
def triangles (V : Finset E) (T : SimplicialComplex ℝ E) : Finset (Finset E) :=
  V.powerset.filter fun t => t ∈ T.faces ∧ t.card = 3

end Delaunay

section Interpolant

variable {F : Type*} [AddCommGroup F] [Module ℝ F]

/-- 0.2 `g` is a piecewise linear interpolant of `f` on `T`: on the convex hull of every face `t`
of `T`, `g` agrees with an affine function equal to `f` at the points of `t`. -/
def IsPLInterpolant (T : SimplicialComplex ℝ F) (f g : F → ℝ) : Prop :=
  ∀ t ∈ T.faces, ∃ A : F →ᵃ[ℝ] ℝ, (∀ v ∈ t, A v = f v) ∧ ∀ x ∈ convexHull ℝ (t : Set F), g x = A x

end Interpolant

section Weights

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [DecidableEq E]

/-- 0.4 The cotangent weight of `a` and `b` in `T`: half the sum, over the triangles `t` of `T`
with vertices in `V` that contain `a` and `b`, of `cot ∠ a c b` for the points `c` of `t` other
than `a` and `b`. -/
def cotWeight (V : Finset E) (T : SimplicialComplex ℝ E) (a b : E) : ℝ :=
  (∑ t ∈ (triangles V T).filter (fun t => a ∈ t ∧ b ∈ t),
    ∑ c ∈ (t.erase a).erase b, Real.cot (∠ a c b)) / 2

/-- 0.4 The cotangent Laplacian of `f` at `a`: `∑ b ∈ V, w(a, b) (f a − f b)`. -/
def cotLaplacian (V : Finset E) (T : SimplicialComplex ℝ E) (f : E → ℝ) (a : E) : ℝ :=
  ∑ b ∈ V, cotWeight V T a b * (f a - f b)

end Weights

section Energy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- 0.3 The Dirichlet energy of `g` on `S`: the integral over `S` of `‖Dg(x)‖²`, for the volume
of the inner product space. -/
def dirichletEnergy (S : Set E) (g : E → ℝ) : ℝ :=
  ∫ x in S, ‖fderiv ℝ g x‖ ^ 2

/-- 0.5 Musin's harmonic index: the sum over the triangles `t` of `T` with vertices in `V` of the
sum of the squared side lengths of `t` divided by the area of `t`. -/
def harmonicIndex [DecidableEq E] (V : Finset E) (T : SimplicialComplex ℝ E) : ℝ :=
  ∑ t ∈ triangles V T,
    (∑ p ∈ t, ∑ q ∈ t, dist p q ^ 2) / (2 * (volume (convexHull ℝ (t : Set E))).toReal)

end Energy

/-! ## Layer 1: the energy of piecewise linear interpolants -/

section LayerOne

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] [DecidableEq E]

omit [DecidableEq E] in
/-- 1.1 The cotangent formula for one triangle: in a Euclidean plane, the energy of an affine
function `A` on the triangle with vertices `p`, `q`, `r` is half the sum over the sides of the
cotangent of the opposite angle times the squared difference of the values at the ends. -/
theorem dirichletEnergy_affineMap_triangle (hE : Module.finrank ℝ E = 2) (p q r : E)
    (A : E →ᵃ[ℝ] ℝ) :
    dirichletEnergy (convexHull ℝ {p, q, r}) A =
      (Real.cot (∠ q p r) * (A q - A r) ^ 2 + Real.cot (∠ p q r) * (A p - A r) ^ 2 +
        Real.cot (∠ p r q) * (A p - A q) ^ 2) / 2 := by
  sorry

/-- 1.2 The bilinear cotangent formula: for piecewise linear interpolants `g`, `k` of `f`, `h` on
a triangulation of `V` in a Euclidean plane, `∫ ⟪∇g, ∇k⟫` over the convex hull of `V` is
`∑ a ∈ V, h a · (L f)(a)` for the cotangent Laplacian `L`. -/
theorem integral_inner_gradient_eq_sum_mul_cotLaplacian (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {f h g k : E → ℝ}
    (hg : IsPLInterpolant T f g) (hk : IsPLInterpolant T h k) :
    ∫ x in convexHull ℝ (V : Set E), ⟪gradient g x, gradient k x⟫ =
      ∑ a ∈ V, h a * cotLaplacian V T f a := by
  sorry

/-- 1.3 The cotangent formula: on a triangulation of `V` in a Euclidean plane, the energy of a
piecewise linear interpolant of `f` is `(1/2) ∑ a ∈ V, ∑ b ∈ V, w(a, b) (f a − f b)²`. -/
theorem dirichletEnergy_eq_sum_cotWeight (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {f g : E → ℝ}
    (hg : IsPLInterpolant T f g) :
    dirichletEnergy (convexHull ℝ (V : Set E)) g =
      (∑ a ∈ V, ∑ b ∈ V, cotWeight V T a b * (f a - f b) ^ 2) / 2 := by
  sorry

end LayerOne

/-! ## Layer 2: the sign of the weights -/

section LayerTwo

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [DecidableEq E]

/-- 2.1 The hinge lemma: in a Euclidean plane, if `{a, b, c}` and `{a, b, d}` are distinct
triangles of a simplicial complex, then `c` and `d` lie strictly on opposite sides of the line
`ab`, and they are the only triangles of the complex containing `a` and `b`. -/
theorem sOppSide_and_eq_of_mem_faces (hE : Module.finrank ℝ E = 2) {T : SimplicialComplex ℝ E}
    {a b c d : E} (habc : ({a, b, c} : Finset E) ∈ T.faces)
    (habd : ({a, b, d} : Finset E) ∈ T.faces) (hc : ({a, b, c} : Finset E).card = 3)
    (hd : ({a, b, d} : Finset E).card = 3) (hcd : c ≠ d) :
    (line[ℝ, a, b]).SOppSide c d ∧
      ∀ t ∈ T.faces, t.card = 3 → a ∈ t → b ∈ t →
        t = ({a, b, c} : Finset E) ∨ t = ({a, b, d} : Finset E) := by
  sorry

/-- 2.2 The sign lemma: in a real inner product space, for `c` and `d` strictly on opposite sides
of the line `ab`, the following are equivalent: `cot ∠ a c b + cot ∠ a d b ≥ 0`;
`∠ a c b + ∠ a d b ≤ π`; `{a, b}` is Delaunay with respect to `{a, b, c, d}`. -/
theorem cot_add_cot_nonneg_tfae {a b c d : E}
    (hcd : (line[ℝ, a, b]).SOppSide c d) :
    List.TFAE [0 ≤ Real.cot (∠ a c b) + Real.cot (∠ a d b), ∠ a c b + ∠ a d b ≤ Real.pi,
      IsDelaunay {a, b, c, d} {a, b}] := by
  sorry

/-- 2.3 Nonnegative interior weights characterise Delaunay triangulations: a triangulation of
`V` in a Euclidean plane is Delaunay if and only if `w(a, b) ≥ 0` for every edge `{a, b}` of two
distinct triangles `{a, b, c}`, `{a, b, d}`. -/
theorem isDelaunayTriangulation_iff_cotWeight_nonneg (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V) :
    IsDelaunayTriangulation T V ↔
      ∀ a b c d : E, ({a, b, c} : Finset E) ∈ T.faces → ({a, b, d} : Finset E) ∈ T.faces →
        ({a, b, c} : Finset E).card = 3 → ({a, b, d} : Finset E).card = 3 → c ≠ d →
          0 ≤ cotWeight V T a b := by
  sorry

/-- 2.4 In a Euclidean plane, any two Delaunay triangulations of `V` have the same cotangent
weights, with no hypothesis on cocircular points of `V`. -/
theorem cotWeight_eq_of_isDelaunayTriangulation (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {D D' : SimplicialComplex ℝ E} (hD : IsDelaunayTriangulation D V)
    (hD' : IsDelaunayTriangulation D' V) :
    cotWeight V D = cotWeight V D' := by
  sorry

end LayerTwo

/-! ## Layer 3: Rippa's theorem -/

section LayerThree

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [DecidableEq E]

/-- 3.1 The chord criterion: in a real inner product space, if `a`, `b`, `c` are not collinear
and `x₀` lies in the open segments `(a, b)` and `(c, d)`, then `{c, d}` is Delaunay with respect
to `{a, b, c, d}` if and only if `|x₀c| |x₀d| ≤ |x₀a| |x₀b|`. -/
theorem isDelaunay_iff_mul_dist_le {a b c d x₀ : E}
    (habc : ¬ Collinear ℝ {a, b, c}) (hx₀ : x₀ ∈ openSegment ℝ a b ∩ openSegment ℝ c d) :
    IsDelaunay {a, b, c, d} {c, d} ↔ dist x₀ c * dist x₀ d ≤ dist x₀ a * dist x₀ b := by
  sorry

variable [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

/-- 3.2 The flip comparison identity: in a Euclidean plane, let `T` triangulate `V`, let `T'`
arise from `T` by flipping `{a, b}` to `{c, d}`, and let `x₀` lie in the open segments `(a, b)`
and `(c, d)`. For piecewise linear interpolants `g` on `T` and `g'` on `T'` of the same `f`, with
`r_p = |x₀p|` and `θ = ∠ a x₀ c`,
`E(g) − E(g') = (g x₀ − g' x₀)² (r_a + r_b) (r_c + r_d) (r_a r_b − r_c r_d) /
(2 sin θ · r_a r_b r_c r_d)`. -/
theorem dirichletEnergy_sub_dirichletEnergy_of_isFlip (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {T T' : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {a b c d : E}
    (hf : IsFlip T T' a b c d) {x₀ : E} (hx₀ : x₀ ∈ openSegment ℝ a b ∩ openSegment ℝ c d)
    {f g g' : E → ℝ} (hg : IsPLInterpolant T f g) (hg' : IsPLInterpolant T' f g') :
    dirichletEnergy (convexHull ℝ (V : Set E)) g - dirichletEnergy (convexHull ℝ (V : Set E)) g' =
      (g x₀ - g' x₀) ^ 2 * (dist x₀ a + dist x₀ b) * (dist x₀ c + dist x₀ d) *
          (dist x₀ a * dist x₀ b - dist x₀ c * dist x₀ d) /
        (2 * Real.sin (∠ a x₀ c) * dist x₀ a * dist x₀ b * dist x₀ c * dist x₀ d) := by
  sorry

/-- 3.3 Rippa's theorem: in a Euclidean plane, if `T'` arises from a triangulation `T` of `V` by
flipping `{a, b}` to `{c, d}` and `{c, d}` is locally Delaunay in `T'`, then the energy of the
piecewise linear interpolant of `f` on `T'` is at most that on `T`. -/
theorem dirichletEnergy_le_of_isFlip (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T T' : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {a b c d : E}
    (hf : IsFlip T T' a b c d) (hloc : IsLocallyDelaunay T' {c, d}) {f g g' : E → ℝ}
    (hg : IsPLInterpolant T f g) (hg' : IsPLInterpolant T' f g') :
    dirichletEnergy (convexHull ℝ (V : Set E)) g' ≤
      dirichletEnergy (convexHull ℝ (V : Set E)) g := by
  sorry

/-- 3.4 For every `f`, some Delaunay triangulation of `V` minimises the energy of the piecewise
linear interpolant of `f` over all triangulations of `V`. -/
theorem exists_isDelaunayTriangulation_dirichletEnergy_le (hE : Module.finrank ℝ E = 2)
    (V : Finset E) (f : E → ℝ) :
    ∃ D : SimplicialComplex ℝ E, IsDelaunayTriangulation D V ∧
      ∀ T : SimplicialComplex ℝ E, IsTriangulation T V → ∀ gD gT : E → ℝ,
        IsPLInterpolant D f gD → IsPLInterpolant T f gT →
          dirichletEnergy (convexHull ℝ (V : Set E)) gD ≤
            dirichletEnergy (convexHull ℝ (V : Set E)) gT := by
  sorry

/-- 3.5 In a Euclidean plane, every Delaunay triangulation of `V` minimises the energy of the
piecewise linear interpolant of every `f` over all triangulations of `V`. -/
theorem dirichletEnergy_le_of_isDelaunayTriangulation (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {D T : SimplicialComplex ℝ E} (hD : IsDelaunayTriangulation D V)
    (hT : IsTriangulation T V) {f gD gT : E → ℝ} (hgD : IsPLInterpolant D f gD)
    (hgT : IsPLInterpolant T f gT) :
    dirichletEnergy (convexHull ℝ (V : Set E)) gD ≤
      dirichletEnergy (convexHull ℝ (V : Set E)) gT := by
  sorry

end LayerThree

/-! ## Layer 4: the harmonic index -/

section LayerFour

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] [DecidableEq E]

/-- 4.1 The harmonic index of a triangulation of `V` in a Euclidean plane is four times the sum
over `x ∈ V` of the energies of the piecewise linear interpolants of the indicator of `x`. -/
theorem harmonicIndex_eq_four_mul_sum_dirichletEnergy (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {T : SimplicialComplex ℝ E} (hT : IsTriangulation T V) {g : E → E → ℝ}
    (hg : ∀ x ∈ V, IsPLInterpolant T (fun y => if y = x then 1 else 0) (g x)) :
    harmonicIndex V T = 4 * ∑ x ∈ V, dirichletEnergy (convexHull ℝ (V : Set E)) (g x) := by
  sorry

/-- 4.2 In a Euclidean plane, a Lawson flip strictly lowers the harmonic index. -/
theorem harmonicIndex_lt_of_isLawsonFlip (hE : Module.finrank ℝ E = 2) {V : Finset E}
    {T T' : SimplicialComplex ℝ E} (hT : IsTriangulation T V) (hf : IsLawsonFlip T T') :
    harmonicIndex V T' < harmonicIndex V T := by
  sorry

/-- 4.3 In a Euclidean plane, the harmonic index of a Delaunay triangulation of `V` is at most
that of every triangulation `T` of `V`, and strictly smaller when `T` is not Delaunay. -/
theorem harmonicIndex_le_of_isDelaunayTriangulation (hE : Module.finrank ℝ E = 2)
    {V : Finset E} {D T : SimplicialComplex ℝ E} (hD : IsDelaunayTriangulation D V)
    (hT : IsTriangulation T V) :
    harmonicIndex V D ≤ harmonicIndex V T ∧
      (¬ IsDelaunayTriangulation T V → harmonicIndex V D < harmonicIndex V T) := by
  sorry

end LayerFour

end TauCetiRoadmap.CotangentLaplacianOfPlanarTriangulations
