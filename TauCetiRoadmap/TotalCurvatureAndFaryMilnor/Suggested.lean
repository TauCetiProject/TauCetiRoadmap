import Mathlib
import TauCeti.KnotTheory.InscribedPolygon
import TauCeti.Probability.Distributions.Uniform.Sphere.Basic

/-!
# Total curvature and the Fáry–Milnor theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the headline theorems of the
roadmap against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need; every definition has a real body. Every target of the README is stated
here.

Polygons are Mathlib's `Polygon E n` in a real inner product space `E`, read cyclically: the
vertex after `i` is `finRotate n i` and the vertex before it is `(finRotate n).symm i`. Polygonal
knots are Tau Ceti's `TauCeti.SimplePolygon ℝ E`, with Tau Ceti's combinatorial equivalence
(Δ-moves, subdivisions and relabellings); a polygonal knot is trivial when it is combinatorially
equivalent to a simple polygon with three vertices. Directions are averaged with Tau Ceti's
uniform law `TauCeti.Probability.uniformSphereMeasure E` on the unit sphere. Closed curves are
`L`-periodic maps `ℝ → E`; a smooth knot is a Tau Ceti `SmoothEmbedding` of the circle, read
through `Circle.exp` as a `2π`-periodic map.
-/

noncomputable section

open MeasureTheory Metric Set Filter
open scoped Real InnerProductSpace Manifold ContDiff

namespace TauCetiRoadmap.TotalCurvatureAndFaryMilnor

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}

/-! ## Layer 1: total curvature of polygons -/

/-- 1.1. The turning angle of a closed polygon at vertex `i`: the unoriented angle in `[0, π]`
between the incoming edge vector `p i - p (i - 1)` and the outgoing edge vector
`p (i + 1) - p i`, indices modulo `n`. -/
def turningAngle (p : Polygon E n) (i : Fin n) : ℝ :=
  InnerProductGeometry.angle (p i - p ((finRotate n).symm i)) (p (finRotate n i) - p i)

/-- 1.1. The total curvature of a closed polygon: the sum of its turning angles. -/
def totalCurvature (p : Polygon E n) : ℝ :=
  ∑ i, turningAngle p i

/-- 1.1. **Inserting a vertex does not decrease total curvature** (Milnor's lemma). If a closed
polygon has nondegenerate edges and stays so after a vertex `c` is inserted after vertex `i`, its
total curvature is at most that of the new polygon. -/
theorem totalCurvature_le_insertVertex (p : Polygon E n) (hp : p.HasNondegenerateEdges)
    (i : Fin n) (c : E) (hc : (p.insertVertex i c).HasNondegenerateEdges) :
    totalCurvature p ≤ totalCurvature (p.insertVertex i c) := by
  sorry

/-- 1.2. **Fáry's angle inequality.** For a closed polygon with nondegenerate edges and a point
`o` off the polygon, the sum of the angles `∠ p i o p (i + 1)` subtended at `o` by the edges is at
most the total curvature. -/
theorem sum_angle_le_totalCurvature (p : Polygon E n) (hp : p.HasNondegenerateEdges) (o : E)
    (ho : o ∉ p.boundary ℝ) :
    ∑ i, EuclideanGeometry.angle (p i) o (p (finRotate n i)) ≤ totalCurvature p := by
  sorry

/-- 1.3. **The DNA inequality for polygons.** A closed polygon with nondegenerate edges and at
least one vertex, whose vertices lie in the closed unit ball, has perimeter strictly less than
its total curvature. -/
theorem perimeter_lt_totalCurvature [NeZero n] (p : Polygon E n) (hp : p.HasNondegenerateEdges)
    (hball : ∀ i, ‖p i‖ ≤ 1) :
    ∑ i, dist (p i) (p (finRotate n i)) < totalCurvature p := by
  sorry

/-! ## Layer 2: height functions and projections -/

/-- 2.1. The number of strict local maxima of the height `x ↦ ⟪u, x⟫` along a closed polygon:
the vertices strictly higher than both cyclic neighbours. -/
def heightMaxCount (p : Polygon E n) (u : E) : ℕ :=
  (Finset.univ.filter fun i : Fin n =>
    ⟪u, p ((finRotate n).symm i)⟫_ℝ < ⟪u, p i⟫_ℝ ∧ ⟪u, p (finRotate n i)⟫_ℝ < ⟪u, p i⟫_ℝ).card

/-- 2.2. A closed polygon is **convex and planar** when its vertices lie in an affine plane and,
for every edge, all vertices lie in one closed half-plane of that plane bounded by the line of
the edge. -/
def IsConvexPlanar (p : Polygon E n) : Prop :=
  ∃ A : AffineSubspace ℝ E, Module.finrank ℝ A.direction = 2 ∧ (∀ j, p j ∈ A) ∧
    ∀ i, ∃ w ∈ A.direction, w ≠ 0 ∧ ⟪w, p (finRotate n i) - p i⟫_ℝ = 0 ∧
      ∀ j, 0 ≤ ⟪w, p j - p i⟫_ℝ

/-- 2.1. **Milnor's formula.** The total curvature of a closed polygon with nondegenerate edges
is `2π` times the mean number of strict local maxima of the height in a uniformly random unit
direction. -/
theorem totalCurvature_eq_two_pi_mul_integral_heightMaxCount [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (p : Polygon E n)
    (hp : p.HasNondegenerateEdges) :
    totalCurvature p =
      2 * π * ∫ u, (heightMaxCount p (u : E) : ℝ) ∂TauCeti.Probability.uniformSphereMeasure E := by
  sorry

/-- 2.2. **Fenchel's theorem for polygons, with its equality case.** A closed polygon with at
least one vertex and nondegenerate edges has total curvature at least `2π`; a simple closed
polygon has total curvature exactly `2π` if and only if it is convex and planar. -/
theorem two_pi_le_totalCurvature_and_eq_iff [NeZero n] (p : Polygon E n)
    (hp : p.HasNondegenerateEdges) :
    2 * π ≤ totalCurvature p ∧
      (p.IsSimple ℝ → (totalCurvature p = 2 * π ↔ IsConvexPlanar p)) := by
  sorry

/-- 2.3. **Fáry's projection formula.** In dimension at least two, the total curvature of a
closed polygon with nondegenerate edges is the mean, over a uniformly random unit vector `u`, of
the total curvature of its orthogonal projection onto the hyperplane `u⊥`. -/
theorem totalCurvature_eq_integral_totalCurvature_map_starProjection [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (hE : 2 ≤ Module.finrank ℝ E) (p : Polygon E n)
    (hp : p.HasNondegenerateEdges) :
    totalCurvature p =
      ∫ u, totalCurvature (p.map (ℝ ∙ (u : E))ᗮ.starProjection)
        ∂TauCeti.Probability.uniformSphereMeasure E := by
  sorry

/-! ## Layer 3: polygonal knots -/

/-- 3.1. **Milnor's unknotting criterion.** If the vertices of a polygonal knot have pairwise
distinct heights in a direction `u` and the height has a single strict local maximum along the
polygon, the knot is trivial: it is combinatorially equivalent to a triangle. -/
theorem exists_combinatoriallyEquivalent_triangle_of_heightMaxCount_eq_one
    (p : TauCeti.SimplePolygon ℝ E) (u : E)
    (hu : Function.Injective fun i => ⟪u, p.toPolygon i⟫_ℝ)
    (h : heightMaxCount p.toPolygon u = 1) :
    ∃ q : TauCeti.SimplePolygon ℝ E, q.numVertices = 3 ∧
      TauCeti.SimplePolygon.CombinatoriallyEquivalent p q := by
  sorry

/-- 3.2. **The Fáry–Milnor theorem for polygonal knots.** In a finite-dimensional space, a
polygonal knot of total curvature less than `4π` is trivial: it is combinatorially equivalent to
a triangle. -/
theorem exists_combinatoriallyEquivalent_triangle_of_totalCurvature_lt
    [FiniteDimensional ℝ E] (p : TauCeti.SimplePolygon ℝ E)
    (h : totalCurvature p.toPolygon < 4 * π) :
    ∃ q : TauCeti.SimplePolygon ℝ E, q.numVertices = 3 ∧
      TauCeti.SimplePolygon.CombinatoriallyEquivalent p q := by
  sorry

/-! ## Layer 4: closed curves -/

/-- 4.1. The unit tangent `γ' / ‖γ'‖` of a curve `γ : ℝ → E`. -/
def unitTangent (γ : ℝ → E) (t : ℝ) : E :=
  ‖deriv γ t‖⁻¹ • deriv γ t

/-- 4.1. The total curvature of an `L`-periodic curve over one period: the integral of the speed
of its unit tangent, `∫₀^L ‖T'(t)‖ dt`, which is `∫ κ ds` for a regular `C²` curve. -/
def curveTotalCurvature (γ : ℝ → E) (L : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..L, ‖deriv (unitTangent γ) t‖

/-- 4.1. **The hemisphere lemma.** A closed continuous curve on the unit sphere whose length (the
variation on `[a, b]`) is less than `2π` lies in an open hemisphere. -/
theorem exists_forall_inner_pos_of_eVariationOn_lt (γ : ℝ → E) {a b : ℝ}
    (hγ : ContinuousOn γ (Icc a b)) (hab : γ a = γ b) (hS : ∀ t ∈ Icc a b, ‖γ t‖ = 1)
    (hlen : eVariationOn γ (Icc a b) < ENNReal.ofReal (2 * π)) :
    ∃ z : E, ∀ t ∈ Icc a b, 0 < ⟪z, γ t⟫_ℝ := by
  sorry

/-- 4.2. **Inscribed polygons have less total curvature.** For a regular `C²` closed curve of
period `L`, every closed polygon with nondegenerate edges whose vertices are the points at
increasing times in one period has total curvature at most that of the curve. -/
theorem totalCurvature_le_curveTotalCurvature [NeZero n] {γ : ℝ → E} {L : ℝ}
    (hγ : ContDiff ℝ 2 γ) (hper : Function.Periodic γ L) (hreg : ∀ t, deriv γ t ≠ 0)
    {t : Fin n → ℝ} (ht : StrictMono t) (htL : ∀ i, t i < t 0 + L)
    (hp : (⟨fun i => γ (t i)⟩ : Polygon E n).HasNondegenerateEdges) :
    totalCurvature (⟨fun i => γ (t i)⟩ : Polygon E n) ≤ curveTotalCurvature γ L := by
  sorry

/-- 4.3. **Milnor's total curvature is the integral of curvature.** For a regular `C²` closed
curve of positive period `L`, the total curvatures of the inscribed polygons with `m` equally
spaced vertices converge to `∫₀^L κ ds`. -/
theorem tendsto_totalCurvature_inscribed {γ : ℝ → E} {L : ℝ} (hL : 0 < L)
    (hγ : ContDiff ℝ 2 γ) (hper : Function.Periodic γ L) (hreg : ∀ t, deriv γ t ≠ 0) :
    Tendsto (fun m => totalCurvature (Polygon.inscribed γ L m)) atTop
      (nhds (curveTotalCurvature γ L)) := by
  sorry

/-- 4.4. **The Fáry–Milnor theorem for smooth knots.** In a finite-dimensional space, a `C^k`
embedding `K` of the circle, `k ≥ 2`, whose total curvature (read through `Circle.exp`) is less
than `4π` is unknotted: some ambient isotopy carries its image onto a triangle. -/
theorem exists_ambientIsotopy_image_eq_triangle_of_curveTotalCurvature_lt
    [FiniteDimensional ℝ E] {k : ℕ∞ω}
    (K : TauCeti.SmoothEmbedding (𝓡 1) 𝓘(ℝ, E) k Circle E) (hk : 2 ≤ k)
    (h : curveTotalCurvature (K ∘ Circle.exp) (2 * π) < 4 * π) :
    ∃ Φ : TauCeti.AmbientIsotopy E, ∃ q : TauCeti.SimplePolygon ℝ E, q.numVertices = 3 ∧
      Φ.final '' Set.range K = q.toPolygon.boundary ℝ := by
  sorry

end TauCetiRoadmap.TotalCurvatureAndFaryMilnor
