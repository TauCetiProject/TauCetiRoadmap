module

import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Geometry.Euclidean.Angle.Unoriented.TriangleInequality
import Mathlib.Geometry.Manifold.MFDeriv.Defs
import Mathlib.Geometry.Manifold.VectorBundle.Hom
import Mathlib.Geometry.Manifold.VectorBundle.Riemannian
import Mathlib.Geometry.Manifold.VectorField.LieBracket
import Mathlib.MeasureTheory.Function.StronglyMeasurable.AEStronglyMeasurable
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Order.Filter.CountableInter
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.EMetricSpace.Lipschitz
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.MetricSpace.Isometry
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.Thickening
import TauCeti.Topology.EMetricSpace.MetricCoupling
import TauCeti.Topology.MetricSpace.Length

/-!
# Length spaces and pointed limits, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti APIs, each with `sorry`, together with the few definitions
they need, each with a real body. The README's other targets, API lists and Checks are not restated.

Headline theorems stated here:

* uniqueness of proper pointed Gromov–Hausdorff limits (README 1.3), and its consequence for
  tangent cones: a proper limit of the rescalings as the scale tends to `0⁺` is the unique tangent
  cone (README 2.2);
* the ball criterion for pointed limits that are length spaces (README 1.4);
* the capped pointed distance satisfies the triangle inequality and its convergence to `0` is
  pointed Gromov–Hausdorff convergence (README 1.5);
* along every ultrafilter `𝒰` on every index type, `lim_𝒰 d(x i, x' i)` is a pseudometric on the
  bounded families of a family of pointed pseudometric spaces, whose metric quotient, the
  ultralimit, is complete when the spaces are complete for `𝒰`-almost all `i` or `𝒰` is
  countably incomplete; and a proper pointed Gromov–Hausdorff limit along a filter is the
  ultralimit along every countably incomplete ultrafilter finer than the filter (README 1.7);
* the cone formula is a metric on the Euclidean cone `C(Z)` of every metric space `Z`, proper
  exactly when `Z` is compact (README 3.1–3.2), and the cone over the unit sphere `S^(n−1)` of
  `ℝⁿ` with its angle metric is `ℝⁿ`, through `[r, u] ↦ r·u` (README 3.1);
* a pointed metric space is isometric to the cone `C(Z)` of some metric space `Z`, its base point
  going to the vertex, exactly when it has maps `δ c`, `c ≥ 0`, that multiply the inner product at
  the base point by `c` (README 3.2); and an ultralimit of cones `C(Z i)` is the cone over the
  ultralimit of the spaces `(Z i, min(π, d))` (README 3.6);
* the Carnot–Carathéodory distance of a sub-Riemannian structure on a Hausdorff finite-dimensional
  manifold is positive between distinct points, bracket-generating or not (README 5.3), and the
  Rashevskii–Chow theorem (README 5.4).

Headline theorem not statable at the pins:

* *Finite piecewise Riemannian complexes* (README 4.3): on a connected finite simplicial complex
  every piecewise Riemannian metric gives a compact geodesic metric inducing the topology of the
  realization, and any two are bi-Lipschitz equivalent. Tau Ceti's realization
  `AbstractSimplicialComplex.Realization` carries only its weak topology: the pins have no
  Riemannian metric on the closed simplices of a realization (a smooth family of inner products on
  the tangent space of each affine simplex, compatible on faces) and no simplexwise `C¹` path in a
  realization with its length. The length pseudometric of README 4.2 is built from these, and
  writing them out is the content of README 4.1–4.2, not a simple definition.

Conventions. Pointed convergence is along a filter on the index type; the approximating spaces and
the limits are metric spaces in arbitrary universes. Rescalings are indexed by the scale factor
`c = t⁻¹ > 0`, so the tangent cones of README 2.2, taken as `t → 0⁺`, are limits as `c → ∞`. The
Euclidean cone is carried by the vertex (`none`) together with `(0, ∞) × Z`. It carries no
`MetricSpace` instance: that the cone formula is a metric is the theorem
`exists_metricSpace_euclideanCone`, so a statement about `C(Z)` as a metric space quantifies over a
metric structure on `EuclideanCone Z` whose distance is `coneDist`, as
`properSpace_euclideanCone_iff` does, or is stated with `coneDist` itself, as
`exists_equiv_euclideanCone_angleSphere` and `exists_crossSection_iff` are. Ultralimits are
treated in the same way: the bounded families `BoundedFamily 𝒰 X p` (and, for spaces without base
points, the families `PartialFamily 𝒰 Z` defined for `𝒰`-almost all `i`) carry no pseudometric
instance; that `lim_𝒰 d(x i, x' i)` is a pseudometric is the theorem
`exists_pseudoMetricSpace_boundedFamily`, and a statement about the ultralimit quantifies over a
pseudometric on the families whose distance is that limit (Mathlib `limUnder`) and is made on its
`SeparationQuotient`. Admissible curves of a sub-Riemannian structure are
parametrised by `[0, 1]`; an affine reparametrisation changes neither admissibility nor length, so
the infimum is that of README 5.3.
-/

noncomputable section

open Metric Filter Set Topology Bundle Manifold MeasureTheory
open scoped ENNReal NNReal ContDiff Real

namespace TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

universe u v w

/-! ## Layer 1: Pointed Gromov–Hausdorff convergence -/

section Layer1

/-- 1.1: `f` is an `(R, ε)`-approximation from `(X, p)` to `(Y, q)`: it sends `p` to `q`, its
distortion on the closed ball `B̄(p, R)` is at most `ε`, and every point of `B̄(q, R − ε)` lies in
the closed `ε`-thickening of the image of `B̄(p, R)`. The values of `f` off `B̄(p, R)` play no
role. -/
def IsPointedApprox {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y] (p : X) (q : Y)
    (R ε : ℝ) (f : X → Y) : Prop :=
  f p = q ∧
    (∀ x ∈ closedBall p R, ∀ x' ∈ closedBall p R, |dist (f x) (f x') - dist x x'| ≤ ε) ∧
    closedBall q (R - ε) ⊆ cthickening ε (f '' closedBall p R)

/-- 1.1: a family of pointed metric spaces `(X i, p i)` converges to `(Y, q)` along the filter `l`
in the pointed Gromov–Hausdorff sense if for all `R > 0` and `ε > 0`, for `l`-eventually every
`i`, there is an `(R, ε)`-approximation from `(X i, p i)` to `(Y, q)` (Gigli–Mondino–Savaré,
Definition 3.24, without its measure clause). -/
def PointedGHConverges {ι : Type*} (l : Filter ι) (X : ι → Type u) [∀ i, MetricSpace (X i)]
    (p : ∀ i, X i) (Y : Type v) [MetricSpace Y] (q : Y) : Prop :=
  ∀ R > 0, ∀ ε > 0, ∀ᶠ i in l, ∃ f : X i → Y, IsPointedApprox (p i) q R ε f

/-- 1.3, uniqueness of proper limits: if a family of pointed metric spaces converges along a
nontrivial filter to two proper pointed metric spaces, the two limits are isometric by an isometry
that matches the base points. -/
theorem PointedGHConverges.exists_isometryEquiv {ι : Type*} {l : Filter ι} [l.NeBot]
    {X : ι → Type u} [∀ i, MetricSpace (X i)] {p : ∀ i, X i}
    {Y : Type v} [MetricSpace Y] [ProperSpace Y] {q : Y}
    {Y' : Type w} [MetricSpace Y'] [ProperSpace Y'] {q' : Y'}
    (h : PointedGHConverges l X p Y q) (h' : PointedGHConverges l X p Y' q') :
    ∃ e : Y ≃ᵢ Y', e q = q' := by
  sorry

/-- 1.4, the ball criterion: when the limit `Y` is a length space, `(X i, p i)` converges to
`(Y, q)` exactly when, for every `D > 0`, the closed balls `B̄(p i, D)` with the restricted metrics,
pointed at `p i`, converge to the closed ball `B̄(q, D)` pointed at `q`. Only the length structure
of the limit is assumed. -/
theorem pointedGHConverges_iff_closedBall {ι : Type*} {l : Filter ι}
    {X : ι → Type u} [∀ i, MetricSpace (X i)] {p : ∀ i, X i}
    {Y : Type v} [MetricSpace Y] [TauCeti.IsLengthSpace Y] {q : Y} :
    PointedGHConverges l X p Y q ↔
      ∀ (D : ℝ) (hD : 0 < D),
        PointedGHConverges l (fun i => ↥(closedBall (p i) D))
          (fun i => ⟨p i, mem_closedBall_self hD.le⟩) ↥(closedBall q D)
          ⟨q, mem_closedBall_self hD.le⟩ := by
  sorry

/-- 1.5: `ε` is admissible for the capped pointed distance between `(X, p)` and `(Y, q)` if
`0 < ε < 1/2` and some metric coupling `φ` of `X` with `Y` (cross distances extending both metrics
to an extended pseudometric on `X ⊕ Y`) has `φ p q ≤ ε`, puts every point of `X` at distance less
than `1/ε` from `p` at cross distance less than `ε` from some point of `Y`, and every point of `Y`
at distance less than `1/ε` from `q` at cross distance less than `ε` from some point of `X`
(Sun–Zhang, Definition 2.1). -/
def IsCappedAdmissible {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y] (p : X) (q : Y)
    (ε : ℝ) : Prop :=
  0 < ε ∧ ε < 1 / 2 ∧
    ∃ φ : X → Y → ℝ≥0∞, TauCeti.IsMetricCoupling φ ∧ φ p q ≤ ENNReal.ofReal ε ∧
      (∀ x, dist x p < 1 / ε → ∃ y, φ x y < ENNReal.ofReal ε) ∧
      (∀ y, dist y q < 1 / ε → ∃ x, φ x y < ENNReal.ofReal ε)

/-- 1.5: the capped pointed distance, the minimum of `1/2` and the infimum of the admissible `ε`;
it is `1/2` when no `ε` is admissible. -/
def cappedPointedDist {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y] (p : X) (q : Y) :
    ℝ :=
  sInf (insert (1 / 2) {ε | IsCappedAdmissible p q ε})

/-- 1.5: the capped pointed distance satisfies the triangle inequality, for all pointed metric
spaces. -/
theorem cappedPointedDist_triangle {X : Type u} {Y : Type v} {Z : Type w} [MetricSpace X]
    [MetricSpace Y] [MetricSpace Z] (p : X) (q : Y) (r : Z) :
    cappedPointedDist p r ≤ cappedPointedDist p q + cappedPointedDist q r := by
  sorry

/-- 1.5: convergence for the capped pointed distance is pointed Gromov–Hausdorff convergence. -/
theorem pointedGHConverges_iff_tendsto_cappedPointedDist {ι : Type*} {l : Filter ι}
    {X : ι → Type u} [∀ i, MetricSpace (X i)] {p : ∀ i, X i} {Y : Type v} [MetricSpace Y] {q : Y} :
    PointedGHConverges l X p Y q ↔ Tendsto (fun i => cappedPointedDist (p i) q) l (𝓝 0) := by
  sorry

/-- 1.7: the bounded families of pointed pseudometric spaces `(X i, p i)` along an ultrafilter `𝒰`:
the families `x`, `x i ∈ X i` for every `i`, such that for some `R`, `d(x i, p i) ≤ R` for
`𝒰`-almost all `i`. The ultralimit is the metric quotient (`SeparationQuotient`) of this type for
the pseudometric `lim_𝒰 d(x i, x' i)`. -/
def BoundedFamily {I : Type*} (𝒰 : Ultrafilter I) (X : I → Type u) [∀ i, PseudoMetricSpace (X i)]
    (p : ∀ i, X i) : Type _ :=
  {x : ∀ i, X i // ∃ R : ℝ, ∀ᶠ i in (𝒰 : Filter I), dist (x i) (p i) ≤ R}

/-- 1.7: along every ultrafilter `𝒰`, principal or not, on every index type, the limit along `𝒰`
of `d(x i, x' i)` is a pseudometric on the bounded families. -/
theorem exists_pseudoMetricSpace_boundedFamily {I : Type*} (𝒰 : Ultrafilter I) (X : I → Type u)
    [∀ i, PseudoMetricSpace (X i)] (p : ∀ i, X i) :
    ∃ m : PseudoMetricSpace (BoundedFamily 𝒰 X p), ∀ x y : BoundedFamily 𝒰 X p,
      m.dist x y = limUnder (𝒰 : Filter I) (fun i => dist (x.1 i) (y.1 i)) := by
  sorry

/-- 1.7, completeness: the ultralimit is complete if `X i` is complete for `𝒰`-almost all `i`, and
for arbitrary `X i` if `𝒰` is countably incomplete (not a `CountableInterFilter`), for instance a
non-principal ultrafilter on `ℕ` (Kleiner–Leeb, Lemma 2.4.2). The statement holds for every
pseudometric on the bounded families whose distance is the limit along `𝒰`; one exists by
`exists_pseudoMetricSpace_boundedFamily`. -/
theorem completeSpace_separationQuotient_boundedFamily {I : Type*} (𝒰 : Ultrafilter I)
    {X : I → Type u} [∀ i, PseudoMetricSpace (X i)] (p : ∀ i, X i)
    [PseudoMetricSpace (BoundedFamily 𝒰 X p)]
    (hd : ∀ x y : BoundedFamily 𝒰 X p,
      dist x y = limUnder (𝒰 : Filter I) (fun i => dist (x.1 i) (y.1 i)))
    (h : (∀ᶠ i in (𝒰 : Filter I), CompleteSpace (X i)) ∨ ¬ CountableInterFilter (𝒰 : Filter I)) :
    CompleteSpace (SeparationQuotient (BoundedFamily 𝒰 X p)) := by
  sorry

/-- 1.7, comparison (ii): if `(X i, p i)` converges in the pointed Gromov–Hausdorff sense along a
filter `l` to a proper pointed space `(Y, q)`, then along every countably incomplete ultrafilter
`𝒰` finer than `l` the ultralimit is isometric to `Y` by an isometry sending the class of `p` to
`q`. The statement holds for every pseudometric on the bounded families whose distance is the limit
along `𝒰`. -/
theorem PointedGHConverges.exists_isometryEquiv_ultralimit {I : Type*} {l : Filter I}
    {X : I → Type u} [∀ i, MetricSpace (X i)] {p : ∀ i, X i}
    {Y : Type v} [MetricSpace Y] [ProperSpace Y] {q : Y} (h : PointedGHConverges l X p Y q)
    (𝒰 : Ultrafilter I) (hl : (𝒰 : Filter I) ≤ l) (h𝒰 : ¬ CountableInterFilter (𝒰 : Filter I))
    [PseudoMetricSpace (BoundedFamily 𝒰 X p)]
    (hd : ∀ x y : BoundedFamily 𝒰 X p,
      dist x y = limUnder (𝒰 : Filter I) (fun i => dist (x.1 i) (y.1 i))) :
    ∃ e : SeparationQuotient (BoundedFamily 𝒰 X p) ≃ᵢ Y,
      e (SeparationQuotient.mk ⟨p, 0, by simp⟩) = q := by
  sorry

/-- 1.7, spaces without base points: the families `z` of points `z i ∈ Z i` defined for
`𝒰`-almost all `i`, written as families of optional points that are `some` on a set of `𝒰`. Some
of the `Z i` may be empty. -/
def PartialFamily {I : Type*} (𝒰 : Ultrafilter I) (Z : I → Type u) : Type _ :=
  {z : ∀ i, Option (Z i) // ∀ᶠ i in (𝒰 : Filter I), (z i).isSome}

end Layer1

/-! ## Layer 2: Rescaled spaces, tangent cones and asymptotic cones -/

section Layer2

/-- 2.1: the rescaled space `(X, c·d)` for a scale factor `c > 0`: a copy of `X`, whose point
`⟨x⟩` stands for `x`. -/
structure Rescaled (c : {c : ℝ // 0 < c}) (X : Type u) where
  /-- The point of `X` that a point of the rescaled space stands for. -/
  val : X

/-- 2.1: the metric `c·d` on the rescaled space. -/
instance Rescaled.instMetricSpace (c : {c : ℝ // 0 < c}) (X : Type u) [MetricSpace X] :
    MetricSpace (Rescaled c X) where
  dist a b := c.1 * dist a.val b.val
  dist_self a := by simp
  dist_comm a b := by rw [dist_comm]
  dist_triangle a b d := by
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left (dist_triangle a.val b.val d.val) c.2.le
  eq_of_dist_eq_zero {a b} h := by
    cases a; cases b
    congr
    exact dist_eq_zero.1 ((mul_eq_zero.1 h).resolve_left c.2.ne')

/-- 2.2: `(Y, y)` is a tangent cone of `X` at `x`: `Y` is proper and, for some scale factors
`c n → ∞` (that is, `t n = (c n)⁻¹ → 0⁺`), the rescalings `(X, c n · d, x)` converge to `(Y, y)` in
the pointed Gromov–Hausdorff sense. -/
def IsTangentCone {X : Type u} [MetricSpace X] (x : X) {Y : Type v} [MetricSpace Y] (y : Y) :
    Prop :=
  ProperSpace Y ∧ ∃ c : ℕ → {c : ℝ // 0 < c}, Tendsto (fun n => (c n : ℝ)) atTop atTop ∧
    PointedGHConverges atTop (fun n => Rescaled (c n) X) (fun _ => ⟨x⟩) Y y

/-- 2.2: if the rescalings `(X, c·d, x)` converge to a proper pointed space `(Y, y)` as `c → ∞`
(as `t = c⁻¹ → 0⁺`), then `(Y, y)` is a tangent cone of `X` at `x` and every tangent cone of `X`
at `x` is pointed-isometric to it: `(Y, y)` is the unique tangent cone. -/
theorem isTangentCone_unique_of_tendsto {X : Type u} [MetricSpace X] {x : X}
    {Y : Type v} [MetricSpace Y] [ProperSpace Y] {y : Y}
    (h : PointedGHConverges (comap Subtype.val atTop) (fun c : {c : ℝ // 0 < c} => Rescaled c X)
      (fun _ => ⟨x⟩) Y y) :
    IsTangentCone x y ∧
      ∀ (Y' : Type w) [MetricSpace Y'] (y' : Y'), IsTangentCone x y' → ∃ e : Y ≃ᵢ Y', e y = y' := by
  sorry

end Layer2

/-! ## Layer 3: The Euclidean cone over a metric space -/

section Layer3

/-- 3.1: the carrier of the Euclidean cone `C(Z)`: the vertex `o` (`none`) together with the
points `[r, z]`, `r > 0`, `z ∈ Z`. -/
def EuclideanCone (Z : Type u) : Type u := Option ({r : ℝ // 0 < r} × Z)

/-- 3.1: the cone distance: `d(o, o) = 0`, `d(o, [r, z]) = r`, and
`d([r, z], [s, w])² = r² + s² − 2rs·cos(min(π, d_Z(z, w)))`. -/
def coneDist {Z : Type u} [MetricSpace Z] : EuclideanCone Z → EuclideanCone Z → ℝ
  | none, none => 0
  | none, some b => b.1.1
  | some a, none => a.1.1
  | some a, some b =>
      √(a.1.1 ^ 2 + b.1.1 ^ 2 - 2 * a.1.1 * b.1.1 * Real.cos (min Real.pi (dist a.2 b.2)))

/-- 3.1: for every metric space `Z`, the cone distance is a metric on `C(Z)`: there is a metric
space structure on `EuclideanCone Z` whose distance is `coneDist`. -/
theorem exists_metricSpace_euclideanCone (Z : Type u) [MetricSpace Z] :
    ∃ m : MetricSpace (EuclideanCone Z), ∀ a b : EuclideanCone Z, m.dist a b = coneDist a b := by
  sorry

/-- 3.1: the unit sphere `S^(n−1)` of `ℝⁿ` with its angle metric: a copy of
`Metric.sphere (0 : EuclideanSpace ℝ (Fin n)) 1`, whose point `⟨u⟩` stands for the unit vector
`u`. -/
structure AngleSphere (n : ℕ) where
  /-- The unit vector that a point of the angle sphere stands for. -/
  val : sphere (0 : EuclideanSpace ℝ (Fin n)) 1

/-- 3.1: the angle metric `d(u, v) = InnerProductGeometry.angle u v = arccos ⟨u, v⟩` on the unit
sphere, not the chordal metric `‖u − v‖` of `Metric.sphere`; two unit vectors at angle `0` are
equal. -/
instance AngleSphere.instMetricSpace (n : ℕ) : MetricSpace (AngleSphere n) where
  dist a b := InnerProductGeometry.angle (a.val : EuclideanSpace ℝ (Fin n)) b.val
  dist_self a := InnerProductGeometry.angle_self (ne_zero_of_mem_unit_sphere a.val)
  dist_comm a b := InnerProductGeometry.angle_comm _ _
  dist_triangle a b c := InnerProductGeometry.angle_le_angle_add_angle _ _ _
  eq_of_dist_eq_zero {a b} h := by
    obtain ⟨⟨u, hu⟩⟩ := a
    obtain ⟨⟨v, hv⟩⟩ := b
    have huv : u = v := InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq h <| by
      rw [mem_sphere_zero_iff_norm.1 hu, mem_sphere_zero_iff_norm.1 hv]
    subst huv
    rfl

/-- 3.1: the cone over the angle sphere `S^(n−1)` is `ℝⁿ`, for every `n` (for `n = 0` both are a
point): the map sending the vertex to `0` and `[r, u]` to `r·u` is a bijection onto `ℝⁿ` that
carries the cone distance to the Euclidean distance, since `‖r·u − s·v‖² = r² + s² − 2rs⟨u, v⟩`
and angles lie in `[0, π]`. -/
theorem exists_equiv_euclideanCone_angleSphere (n : ℕ) :
    ∃ e : EuclideanCone (AngleSphere n) ≃ EuclideanSpace ℝ (Fin n),
      e none = 0 ∧
        (∀ (r : {r : ℝ // 0 < r}) (u : AngleSphere n),
          e (some (r, u)) = (r : ℝ) • (u.val : EuclideanSpace ℝ (Fin n))) ∧
        ∀ a b, dist (e a) (e b) = coneDist a b := by
  sorry

/-- 3.2, recognition from dilations: a pointed metric space `(Y, y)` has a cross-section, a metric
space `Z` all of whose distances are at most `π` with a bijection of `C(Z)` onto `Y` that sends the
vertex to `y` and carries the cone distance to the distance of `Y`, exactly when there are maps
`δ c : Y → Y`, one for every `c ≥ 0`, with `⟪δ c x, x'⟫ = c ⟪x, x'⟫` for the inner product at `y`,
`⟪x, x'⟫ = (d(x, y)² + d(x', y)² − d(x, x')²)/2`. The cross-section can be taken in the universe
of `Y`: the unit sphere about `y` with the metric `arccos ⟪u, u'⟫` is one. -/
theorem exists_crossSection_iff (Y : Type u) [MetricSpace Y] (y : Y) :
    (∃ (Z : Type u) (_ : MetricSpace Z), (∀ z w : Z, dist z w ≤ Real.pi) ∧
      ∃ e : EuclideanCone Z ≃ Y, e none = y ∧ ∀ a b, dist (e a) (e b) = coneDist a b) ↔
      ∃ δ : ℝ≥0 → Y → Y, ∀ (c : ℝ≥0) (x x' : Y),
        (dist (δ c x) y ^ 2 + dist x' y ^ 2 - dist (δ c x) x' ^ 2) / 2 =
          (c : ℝ) * ((dist x y ^ 2 + dist x' y ^ 2 - dist x x' ^ 2) / 2) := by
  sorry

/-- 3.2: `C(Z)` with the cone distance is proper exactly when `Z` is compact. The statement holds
for every metric space structure on `EuclideanCone Z` whose distance is `coneDist`; such a structure
exists by `exists_metricSpace_euclideanCone`. -/
theorem properSpace_euclideanCone_iff (Z : Type u) [MetricSpace Z] [MetricSpace (EuclideanCone Z)]
    (h : ∀ a b : EuclideanCone Z, dist a b = coneDist a b) :
    ProperSpace (EuclideanCone Z) ↔ CompactSpace Z := by
  sorry

/-- 3.6, ultralimits of cones: for metric spaces `Z i`, some of which may be empty, and every
ultrafilter `𝒰`, the ultralimit of the cones `(C(Z i), o)` is the cone over the ultralimit `Z_𝒰` of
the spaces `(Z i, min(π, d))`, whose points are the classes of the families defined for
`𝒰`-almost all `i`: there is a bijection of `C(Z_𝒰)` onto the ultralimit of the cones that sends
the vertex to the class of the vertices and carries the cone distance to the distance of the
ultralimit. The statement holds for all metric structures on the `C(Z i)` whose distance is
`coneDist` and all pseudometrics on the two types of families whose distances are the limits
along `𝒰`. -/
theorem exists_equiv_euclideanCone_ultralimit {I : Type*} (𝒰 : Ultrafilter I) (Z : I → Type u)
    [∀ i, MetricSpace (Z i)] [∀ i, MetricSpace (EuclideanCone (Z i))]
    (hC : ∀ i (a b : EuclideanCone (Z i)), dist a b = coneDist a b)
    [PseudoMetricSpace (PartialFamily 𝒰 Z)]
    (hZ : ∀ z w : PartialFamily 𝒰 Z, dist z w = limUnder (𝒰 : Filter I)
      (fun i => (Option.map₂ (fun a b => min Real.pi (dist a b)) (z.1 i) (w.1 i)).getD 0))
    [PseudoMetricSpace (BoundedFamily 𝒰 (fun i => EuclideanCone (Z i)) (fun _ => none))]
    (hd : ∀ x y : BoundedFamily 𝒰 (fun i => EuclideanCone (Z i)) (fun _ => none),
      dist x y = limUnder (𝒰 : Filter I) (fun i => dist (x.1 i) (y.1 i))) :
    ∃ e : EuclideanCone (SeparationQuotient (PartialFamily 𝒰 Z)) ≃
        SeparationQuotient (BoundedFamily 𝒰 (fun i => EuclideanCone (Z i)) (fun _ => none)),
      e none = SeparationQuotient.mk ⟨fun _ => none, 0, .of_forall fun _ => (dist_self _).le⟩ ∧
        ∀ a b, dist (e a) (e b) = coneDist a b := by
  sorry

end Layer3

/-! ## Layer 5: Bracket-generating families and Carnot–Carathéodory distances -/

section Layer5

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  {U : M → Type*} [TopologicalSpace (TotalSpace F U)] [∀ x, TopologicalSpace (U x)]
  [∀ x, AddCommGroup (U x)] [∀ x, Module ℝ (U x)] [FiberBundle F U] [VectorBundle ℝ F U]

/-- 5.1: the iterated brackets of a family `𝒳` of vector fields: `iteratedBrackets 𝒳 j` is the set
of brackets of length `j + 1`, those of length `1` being the fields of `𝒳` and those of length
`j + 2` the brackets `[X, Y]` with `X ∈ 𝒳` and `Y` of length `j + 1`. -/
def iteratedBrackets (I : ModelWithCorners ℝ E H) {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] (𝒳 : Set (Π x : M, TangentSpace I x)) : ℕ → Set (Π x : M, TangentSpace I x)
  | 0 => 𝒳
  | j + 1 => {Z | ∃ X ∈ 𝒳, ∃ Y ∈ iteratedBrackets I 𝒳 j, Z = VectorField.mlieBracket I X Y}

/-- 5.1: a family of vector fields is bracket-generating (satisfies Hörmander's condition) if at
every point `q` the values at `q` of its iterated brackets span the tangent space `T_q M`. -/
def IsBracketGenerating (I : ModelWithCorners ℝ E H) {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] (𝒳 : Set (Π x : M, TangentSpace I x)) : Prop :=
  ∀ q : M, Submodule.span ℝ {v : TangentSpace I q | ∃ j, ∃ X ∈ iteratedBrackets I 𝒳 j, X q = v} = ⊤

variable (I M F U) in
/-- 5.2: a sub-Riemannian structure on `M`: a smooth fibre inner product on the vector bundle `U`
and a smooth morphism of vector bundles `anchor : U → TM` over the identity, fibrewise linear
(Agrachev–Barilari–Boscain, Definition 3.2 (i)–(ii)). -/
structure SubRiemannianStructure [IsManifold I ∞ M] [ContMDiffVectorBundle ∞ F U I] where
  /-- The smooth fibre inner product on `U`. -/
  metric : ContMDiffRiemannianMetric I ∞ F U
  /-- The bundle map `U → TM`, fibre by fibre. -/
  anchor : ∀ x : M, U x →L[ℝ] TangentSpace I x
  /-- The bundle map is smooth. -/
  contMDiff_anchor :
    ContMDiff I (I.prod 𝓘(ℝ, F →L[ℝ] E)) ∞ (fun x => TotalSpace.mk' (F →L[ℝ] E) x (anchor x))

namespace SubRiemannianStructure

variable [IsManifold I ∞ M] [ContMDiffVectorBundle ∞ F U I]

/-- 5.2: the horizontal vector fields `x ↦ anchor x (σ x)` for the smooth sections `σ` of `U`. -/
def horizontalFields (S : SubRiemannianStructure I M F U) : Set (Π x : M, TangentSpace I x) :=
  {X | ∃ σ : Π x, U x, ContMDiff I (I.prod 𝓘(ℝ, F)) ∞ (fun x => TotalSpace.mk' F x (σ x)) ∧
    ∀ x, X x = S.anchor x (σ x)}

/-- 5.3: a curve `γ` on `[0, 1]` with a control `u`, `u t ∈ U (γ t)`, is admissible if `γ` is
Lipschitz in charts (every `t` has a neighbourhood in `[0, 1]` that `γ` maps into the chart at
`γ t`, on which `γ` read in that chart is Lipschitz), the control is measurable and essentially
bounded for the fibre metric, and `γ̇ t = anchor (γ t) (u t)` for almost every `t`
(Agrachev–Barilari–Boscain, Definition 3.4). -/
def IsAdmissible (S : SubRiemannianStructure I M F U) (γ : ℝ → M) (u : ∀ t, U (γ t)) : Prop :=
  (∀ t ∈ Icc (0 : ℝ) 1, ∃ s ∈ 𝓝[Icc (0 : ℝ) 1] t, MapsTo γ s (chartAt H (γ t)).source ∧
      ∃ K : ℝ≥0, LipschitzOnWith K (extChartAt I (γ t) ∘ γ) s) ∧
    AEStronglyMeasurable (fun t => TotalSpace.mk' F (γ t) (u t)) (volume.restrict (Icc 0 1)) ∧
    (∃ C : ℝ, ∀ᵐ t ∂(volume.restrict (Icc (0 : ℝ) 1)), S.metric.inner (γ t) (u t) (u t) ≤ C) ∧
    ∀ᵐ t ∂(volume.restrict (Icc (0 : ℝ) 1)),
      HasMFDerivWithinAt 𝓘(ℝ, ℝ) I γ (Icc 0 1) t ((1 : ℝ →L[ℝ] ℝ).smulRight (S.anchor (γ t) (u t)))

/-- 5.3: the Carnot–Carathéodory distance, the infimum of `∫₀¹ |u t| dt` over the admissible pairs
`(γ, u)` from `x` to `y`, with values in `[0, ∞]` (`∞` when no admissible curve joins them). -/
def ccEDist (S : SubRiemannianStructure I M F U) (x y : M) : ℝ≥0∞ :=
  ⨅ (γ : ℝ → M) (u : ∀ t, U (γ t)) (_ : S.IsAdmissible γ u) (_ : γ 0 = x) (_ : γ 1 = y),
    ∫⁻ t in Icc (0 : ℝ) 1, ENNReal.ofReal √(S.metric.inner (γ t) (u t) (u t))

/-- 5.3: on a Hausdorff finite-dimensional manifold, for a bundle `U` of finite rank, the
Carnot–Carathéodory distance is positive between distinct points, without bracket generation
(Agrachev–Barilari–Boscain, Lemma 3.36 and Step 3 of the proof of Theorem 3.31). -/
theorem ccEDist_pos [T2Space M] [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    (S : SubRiemannianStructure I M F U) {x y : M} (hxy : x ≠ y) : 0 < S.ccEDist x y := by
  sorry

/-- 5.4, the Rashevskii–Chow theorem: on a connected, Hausdorff, boundaryless smooth manifold of
finite dimension, for a bracket-generating sub-Riemannian structure on a bundle of finite rank, the
Carnot–Carathéodory distance is finite and its balls about each point form a basis of the
neighbourhoods of that point: it induces the manifold topology (Agrachev–Barilari–Boscain,
Theorem 3.31). -/
theorem rashevskii_chow [T2Space M] [ConnectedSpace M] [FiniteDimensional ℝ E]
    [FiniteDimensional ℝ F] [I.Boundaryless] (S : SubRiemannianStructure I M F U)
    (hS : IsBracketGenerating I S.horizontalFields) :
    (∀ x y, S.ccEDist x y ≠ ⊤) ∧
      ∀ x, (𝓝 x).HasBasis (fun ε : ℝ≥0∞ => 0 < ε) (fun ε => {y | S.ccEDist x y < ε}) := by
  sorry

end SubRiemannianStructure

end Layer5

end TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary
