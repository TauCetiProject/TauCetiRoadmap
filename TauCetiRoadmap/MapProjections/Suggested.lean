module

public import Mathlib

/-!
# Map projections and cartography: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, the headline theorems of the README, together with the definitions their
statements need. The headlines are Menelaus's theorem that no piece of the sphere maps to a
strictly convex normed space preserving distances up to scale (`not_forall_dist_eq_mul_angle`),
the infinitesimal form, that no parametrization of a piece of the round sphere in a
three-dimensional space is conformal with constant factor
(`not_forall_inner_fderiv_eq_sq_mul_inner`), the conformality of Mercator's projection
(`norm_mercatorInv_and_inner_fderiv`) and its loxodromes (`loxodrome_iff`), Lambert's two
equal-area projections (`lambertCylInv_equalArea`, `lambertAzInv_equalArea`), Tissot's maximal
angular distortion (`isGreatest_abs_angle_sub_angle`), Milnor's lower bound for maps of a
spherical cap (`mul_le_mul_sin_of_biLipschitz`) and the optimality of the azimuthal equidistant
projection (`azimuthalEquidistant_bounds_and_isLeast`).

Points of the plane and of space are `EuclideanSpace ℝ (Fin 2)` and `EuclideanSpace ℝ (Fin 3)`;
the great-circle distance between unit vectors `x` and `y` is `InnerProductGeometry.angle x y`.
Every map projection is stated through its inverse, a parametrization of a piece of the sphere.
-/

@[expose] public section

noncomputable section

open Real Metric Set MeasureTheory InnerProductGeometry Module

namespace TauCetiRoadmap.MapProjections

/-! ## Layer 1: no perfect map -/

/-- 1.1 (Menelaus): let `E` be a real inner product space of rank at least three and `F` a
strictly convex real normed space. No map `f : E → F` multiplies great-circle distances by a
fixed `k > 0` on the part of the unit sphere inside a ball `ball p ε` around a unit vector `p`. -/
theorem not_forall_dist_eq_mul_angle {E F : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F] [StrictConvexSpace ℝ F]
    (hE : 3 ≤ Module.rank ℝ E) {p : E} (hp : ‖p‖ = 1) {ε k : ℝ} (hε : 0 < ε) (hk : 0 < k)
    (f : E → F) :
    ¬ ∀ x ∈ sphere (0 : E) 1 ∩ ball p ε, ∀ y ∈ sphere (0 : E) 1 ∩ ball p ε,
      dist (f x) (f y) = k * angle x y := by
  sorry

/-- 1.2 (no perfect map, infinitesimal form): let `W` be a two-dimensional and `E` a
three-dimensional real inner product space, `V ⊆ W` open and nonempty, and `ψ : W → E` of class
`C²` on `V` with values in the unit sphere. Then `ψ` is not conformal on `V` with a constant
factor: there is no `c > 0` with `⟪Dψ_y a, Dψ_y b⟫ = c² ⟪a, b⟫` for all `y ∈ V` and all `a, b`. -/
theorem not_forall_inner_fderiv_eq_sq_mul_inner {W E : Type*} [NormedAddCommGroup W]
    [InnerProductSpace ℝ W] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (hW : finrank ℝ W = 2) (hE : finrank ℝ E = 3) {V : Set W} (hV : IsOpen V)
    (hne : V.Nonempty) {ψ : W → E} (hψ : ContDiffOn ℝ 2 ψ V) (hS : ∀ y ∈ V, ‖ψ y‖ = 1)
    {c : ℝ} (hc : 0 < c) :
    ¬ ∀ y ∈ V, ∀ a b : W,
      inner ℝ (fderiv ℝ ψ y a) (fderiv ℝ ψ y b) = c ^ 2 * inner ℝ a b := by
  sorry

/-! ## Layer 2: Mercator's projection -/

/-- 2.1: the inverse Mercator projection `(x, y) ↦ (cos x sech y, sin x sech y, tanh y)`, from
the plane to the unit sphere of `ℝ³`; `x` is the longitude and `y` the Mercator ordinate. -/
def mercatorInv (w : EuclideanSpace ℝ (Fin 2)) : EuclideanSpace ℝ (Fin 3) :=
  !₂[cos (w 0) / cosh (w 1), sin (w 0) / cosh (w 1), tanh (w 1)]

/-- 2.1: the inverse Mercator projection takes values in the unit sphere and is conformal at
every point, with factor `sech y`: `⟪Dψ_w a, Dψ_w b⟫ = sech² (w 1) ⟪a, b⟫`. -/
theorem norm_mercatorInv_and_inner_fderiv (w : EuclideanSpace ℝ (Fin 2)) :
    ‖mercatorInv w‖ = 1 ∧ ∀ a b : EuclideanSpace ℝ (Fin 2),
      inner ℝ (fderiv ℝ mercatorInv w a) (fderiv ℝ mercatorInv w b) =
        (cosh (w 1))⁻¹ ^ 2 * inner ℝ a b := by
  sorry

/-- 2.2: Mercator's formula: the point of latitude `φ ∈ (-π/2, π/2)` and longitude `θ` has
Mercator ordinate `log (tan (π/4 + φ/2))`; and the inverse Mercator projection maps the strip
`-π ≤ x < π` bijectively onto the unit sphere minus the two poles `±e₂`. -/
theorem mercatorInv_latitude_and_bijOn :
    (∀ θ φ : ℝ, φ ∈ Ioo (-(π / 2)) (π / 2) →
      mercatorInv !₂[θ, log (tan (π / 4 + φ / 2))] = !₂[cos φ * cos θ, cos φ * sin θ, sin φ]) ∧
    BijOn mercatorInv {w | w 0 ∈ Ico (-π) π}
      (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 \
        {EuclideanSpace.single 2 1, -EuclideanSpace.single 2 1}) := by
  sorry

/-- 2.3: the unit vector at `x` tangent to the meridian and pointing north,
`(x₀² + x₁²)^(-1/2) (-x₂ x₀, -x₂ x₁, x₀² + x₁²)`; it is `0` at the poles. -/
def northward (x : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  (√(x 0 ^ 2 + x 1 ^ 2))⁻¹ • !₂[-(x 2 * x 0), -(x 2 * x 1), x 0 ^ 2 + x 1 ^ 2]

/-- 2.3 (loxodromes): let `c : ℝ → ℝ²` be `C¹` with nowhere-vanishing velocity. The curve
`mercatorInv ∘ c` on the sphere meets every meridian at the constant angle `β` if and only if
the velocity of `c` keeps a constant direction `u` with angle `β` to the `y`-axis; then `c` runs
along the straight line through `c 0` with direction `u`. -/
theorem loxodrome_iff {c : ℝ → EuclideanSpace ℝ (Fin 2)} (hc : ContDiff ℝ 1 c)
    (hc' : ∀ t, deriv c t ≠ 0) (β : ℝ) :
    (∀ t, angle (deriv (mercatorInv ∘ c) t) (northward (mercatorInv (c t))) = β) ↔
      ∃ u : EuclideanSpace ℝ (Fin 2), ‖u‖ = 1 ∧ angle u (EuclideanSpace.single 1 1) = β ∧
        (∀ t, deriv c t = ‖deriv c t‖ • u) ∧ ∀ t, ∃ r : ℝ, c t = c 0 + r • u := by
  sorry

/-! ## Layer 3: Lambert's equal-area projections -/

/-- 3.1: the inverse of Lambert's cylindrical equal-area projection,
`(x, z) ↦ (√(1 - z²) cos x, √(1 - z²) sin x, z)`. -/
def lambertCylInv (w : EuclideanSpace ℝ (Fin 2)) : EuclideanSpace ℝ (Fin 3) :=
  !₂[√(1 - w 1 ^ 2) * cos (w 0), √(1 - w 1 ^ 2) * sin (w 0), w 1]

/-- 3.1 (Lambert's cylindrical projection preserves area): on `|z| < 1` the map takes values in
the unit sphere and its Jacobian `normDet` is `1`; it maps the strip `[-π, π) × (-1, 1)` onto
the sphere minus the poles, and the two-dimensional Hausdorff measure of the image of every
measurable subset of that strip is its Lebesgue measure. -/
theorem lambertCylInv_equalArea :
    (∀ w : EuclideanSpace ℝ (Fin 2), w 1 ∈ Ioo (-1) 1 →
      ‖lambertCylInv w‖ = 1 ∧
        (fderiv ℝ lambertCylInv w : EuclideanSpace ℝ (Fin 2) →ₗ[ℝ]
          EuclideanSpace ℝ (Fin 3)).normDet = 1) ∧
    lambertCylInv '' {w | w 0 ∈ Ico (-π) π ∧ w 1 ∈ Ioo (-1) 1} =
      sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 \
        {EuclideanSpace.single 2 1, -EuclideanSpace.single 2 1} ∧
    ∀ s ⊆ {w : EuclideanSpace ℝ (Fin 2) | w 0 ∈ Ico (-π) π ∧ w 1 ∈ Ioo (-1) 1},
      MeasurableSet s → μHE[2] (lambertCylInv '' s) = volume s := by
  sorry

/-- 3.2: the inverse of Lambert's azimuthal equal-area projection centred at the north pole,
`w ↦ (√(1 - ‖w‖²/4) w, 1 - ‖w‖²/2)` on the disc `‖w‖ < 2`. -/
def lambertAzInv (w : EuclideanSpace ℝ (Fin 2)) : EuclideanSpace ℝ (Fin 3) :=
  !₂[√(1 - ‖w‖ ^ 2 / 4) * w 0, √(1 - ‖w‖ ^ 2 / 4) * w 1, 1 - ‖w‖ ^ 2 / 2]

/-- 3.2 (Lambert's azimuthal projection preserves area): on the disc `‖w‖ < 2` the map takes
values in the unit sphere with Jacobian `1`; it maps the disc of radius `r ≤ 2` onto the open
cap `x₂ > 1 - r²/2`; and it preserves the area of every measurable subset of the disc of
radius `2`. -/
theorem lambertAzInv_equalArea :
    (∀ w ∈ ball (0 : EuclideanSpace ℝ (Fin 2)) 2,
      ‖lambertAzInv w‖ = 1 ∧
        (fderiv ℝ lambertAzInv w : EuclideanSpace ℝ (Fin 2) →ₗ[ℝ]
          EuclideanSpace ℝ (Fin 3)).normDet = 1) ∧
    (∀ r : ℝ, 0 ≤ r → r ≤ 2 →
      lambertAzInv '' ball 0 r =
        {x ∈ sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 | 1 - r ^ 2 / 2 < x 2}) ∧
    ∀ s ⊆ ball (0 : EuclideanSpace ℝ (Fin 2)) 2,
      MeasurableSet s → μHE[2] (lambertAzInv '' s) = volume s := by
  sorry

/-! ## Layer 4: distortion -/

/-- 4.1 (Tissot): let `A : V → W` be an injective linear map from a two-dimensional real inner
product space, with singular values `a ≥ b > 0`. The largest change `|∠(Au, Av) - ∠(u, v)|` of
the angle between two nonzero vectors is `2 arcsin ((a - b) / (a + b))`. -/
theorem isGreatest_abs_angle_sub_angle {V W : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] [NormedAddCommGroup W]
    [InnerProductSpace ℝ W] [FiniteDimensional ℝ W] (hV : finrank ℝ V = 2) {A : V →ₗ[ℝ] W}
    (hA : Function.Injective A) :
    IsGreatest {δ | ∃ u v : V, u ≠ 0 ∧ v ≠ 0 ∧ δ = |angle (A u) (A v) - angle u v|}
      (2 * arcsin ((A.singularValues 0 - A.singularValues 1) /
        (A.singularValues 0 + A.singularValues 1))) := by
  sorry

/-- 4.2: the closed spherical cap of the unit sphere with centre `p` and angular radius `α`. -/
def closedCap {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (p : E) (α : ℝ) :
    Set E :=
  {x | ‖x‖ = 1 ∧ angle p x ≤ α}

/-- 4.2 (Milnor's lower bound): let `E` be a three-dimensional and `F` a two-dimensional real
inner product space, `p` a unit vector and `0 < α < π`. If `f : E → F` satisfies
`σ₁ ∠(x, y) ≤ ‖f x - f y‖ ≤ σ₂ ∠(x, y)` on the cap of radius `α` about `p`, with `σ₁ > 0`,
then `σ₁ α ≤ σ₂ sin α`. -/
theorem mul_le_mul_sin_of_biLipschitz {E F : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (hE : finrank ℝ E = 3) (hF : finrank ℝ F = 2) {p : E} (hp : ‖p‖ = 1) {α : ℝ}
    (hα : 0 < α) (hαπ : α < π) {f : E → F} {σ₁ σ₂ : ℝ} (hσ₁ : 0 < σ₁)
    (hf : ∀ x ∈ closedCap p α, ∀ y ∈ closedCap p α,
      σ₁ * angle x y ≤ dist (f x) (f y) ∧ dist (f x) (f y) ≤ σ₂ * angle x y) :
    σ₁ * α ≤ σ₂ * sin α := by
  sorry

/-- 4.3: the azimuthal equidistant projection centred at `p`, in the orthonormal frame `(u, v)`
of the tangent plane at `p`: the point at great-circle distance `ϑ` from `p` goes to the point at
distance `ϑ` from the origin, in its true direction, namely
`(ϑ / sin ϑ) (⟪x, u⟫, ⟪x, v⟫)` (with `ϑ / sin ϑ = 1` at `ϑ = 0`). -/
def azimuthalEquidistant {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (p u v x : E) : EuclideanSpace ℝ (Fin 2) :=
  (sinc (angle p x))⁻¹ • !₂[inner ℝ x u, inner ℝ x v]

/-- 4.3 (Milnor's theorem): let `E` be three-dimensional, `(p, u, v)` orthonormal and
`0 < α < π/2`. On the cap of radius `α` about `p` the azimuthal equidistant projection satisfies
`∠(x, y) ≤ ‖AE x - AE y‖ ≤ (α / sin α) ∠(x, y)`; and `α / sin α` is the least distortion ratio
`σ₂ / σ₁` of a map of this cap to the plane. -/
theorem azimuthalEquidistant_bounds_and_isLeast {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (hE : finrank ℝ E = 3) {p u v : E}
    (hpuv : Orthonormal ℝ ![p, u, v]) {α : ℝ} (hα : 0 < α) (hαπ : α < π / 2) :
    (∀ x ∈ closedCap p α, ∀ y ∈ closedCap p α,
      angle x y ≤ dist (azimuthalEquidistant p u v x) (azimuthalEquidistant p u v y) ∧
        dist (azimuthalEquidistant p u v x) (azimuthalEquidistant p u v y) ≤
          α / sin α * angle x y) ∧
    IsLeast {k : ℝ | ∃ f : E → EuclideanSpace ℝ (Fin 2), ∃ σ > 0,
        ∀ x ∈ closedCap p α, ∀ y ∈ closedCap p α,
          σ * angle x y ≤ dist (f x) (f y) ∧ dist (f x) (f y) ≤ k * σ * angle x y}
      (α / sin α) := by
  sorry

end TauCetiRoadmap.MapProjections
