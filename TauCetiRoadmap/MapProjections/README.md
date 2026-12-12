# Roadmap: map projections and cartography

**Summary.** A map projection is a homeomorphism between a piece of the round sphere and a piece
of the plane. This roadmap builds the classical theory of such maps on the unit sphere of `ℝ³`:
what no map can do, the explicit projections of Mercator and Lambert with the property each one
preserves, and two sharp measures of how much a map must distort. Mercator's and Lambert's
projections are given by explicit formulas for their inverses.

Headline theorems:

- **No perfect map.** If `E` is a real inner product space of dimension at least three and `F` a
  strictly convex normed space, no map from an open piece of the unit sphere of `E` to `F`
  multiplies all great-circle distances by one constant `k > 0` (Menelaus). Infinitesimally: a
  `C²` parametrization of an open piece of the unit sphere in a three-dimensional space cannot
  have first fundamental form `c²` times the Euclidean one with `c > 0` constant.
- **Mercator.** The map `(x, y) ↦ (cos x sech y, sin x sech y, tanh y)` is conformal with factor
  `sech y`; the parallel of latitude `φ` sits at height `log tan(π/4 + φ/2)`; and a curve on the
  sphere crosses all meridians at one fixed angle (a loxodrome) exactly when its Mercator image
  is a straight line run in a constant direction.
- **Lambert.** The cylindrical map `(x, z) ↦ (√(1 − z²) cos x, √(1 − z²) sin x, z)` and the
  azimuthal map `w ↦ (√(1 − ‖w‖²/4) w, 1 − ‖w‖²/2)` preserve area: the two-dimensional
  Hausdorff measure of the image of a measurable set is its Lebesgue measure.
- **Tissot and Milnor.** An injective linear map of the plane with singular values `a ≥ b > 0`
  changes the angle between two directions by at most `2 arcsin((a − b)/(a + b))`, and this is
  attained. If a map `f` of the closed cap of angular radius `α ∈ (0, π)` to the plane satisfies
  `σ₁ d(x, y) ≤ ‖f x − f y‖ ≤ σ₂ d(x, y)` with `σ₁ > 0`, then `σ₂/σ₁ ≥ α / sin α`; for
  `α < π/2` the azimuthal equidistant projection attains this ratio, so `α / sin α` is the least
  possible distortion.

The roadmap rests on Mathlib's Euclidean spaces, angles, strictly convex spaces, singular values
and Hausdorff measure, and on Tau Ceti's area formula, Banach indicatrix formula and invariance of
domain. The conformality of stereographic projection is already in Tau Ceti and is used, not
restated. RiemannianGeometry and its Surfaces part own the intrinsic geometry of abstract
surfaces; this roadmap works with explicit maps between the sphere in `ℝ³` and the plane.

Layer 1 proves the two impossibility theorems. Layer 2 treats Mercator's projection and its
loxodromes. Layer 3 treats Lambert's two equal-area projections. Layer 4 is about distortion:
Tissot's angular distortion of a linear map, Milnor's lower bound for maps of a cap, and the
azimuthal equidistant projection that attains it.

## Conventions

- `E²` is `EuclideanSpace ℝ (Fin 2)` with coordinates `w 0`, `w 1`, written `(x, y)` or
  `(x, z)`; `E³` is `EuclideanSpace ℝ (Fin 3)` with coordinates `x 0`, `x 1`, `x 2`. `S²` is the
  unit sphere of `E³`, and the north and south poles are `±e₂`, where `e₂` is
  `EuclideanSpace.single 2 1`. In 2.3, `e₁` is `EuclideanSpace.single 1 1`, the direction of the
  `y`-axis of the plane.
- The great-circle distance between unit vectors `x`, `y` of an inner product space is
  `d(x, y) = angle x y = arccos ⟪x, y⟫ ∈ [0, π]` (Mathlib's `InnerProductGeometry.angle`). The
  radius of the sphere is `1`; a sphere of radius `R` multiplies every length by `R`.
- A map projection is stated through its inverse, a parametrization `ψ` of a piece of the
  sphere. Its derivative is `fderiv ℝ ψ w`, and `⟪Dψ_w a, Dψ_w b⟫` is its first fundamental form.
  `ψ` is conformal at `w` with factor `μ > 0` when this form is `μ²⟪a, b⟫` (Mathlib's
  `ConformalAt` is the same notion without the factor), and preserves area at `w` when the
  Jacobian `(fderiv ℝ ψ w).normDet` (Mathlib's `LinearMap.normDet`, the square root of the Gram
  determinant) is `1`.
- Area on the sphere is the two-dimensional Hausdorff measure `μHE[2]` of `E³` (Mathlib's
  `MeasureTheory.Measure.euclideanHausdorffMeasure`, normalised so that it is Lebesgue measure on
  planes); area in the plane is `volume`.
- `sech y = (cosh y)⁻¹`. `sinc` is Mathlib's `Real.sinc`, `sinc t = sin t / t` with `sinc 0 = 1`.
  The closed cap of angular radius `α` about a unit vector `p` is
  `closedCap p α = {x | ‖x‖ = 1 ∧ angle p x ≤ α}`.
- Lean traps: `√t = 0` for `t < 0`, so the Lambert maps are stated only where the radicand is
  nonnegative; `(sinc t)⁻¹` is `0` at `t = π`, outside every cap used; `angle x 0 = π/2`, which no
  statement meets because every velocity in 2.3 is nonzero.

## Layer 1: no perfect map

### 1.1 Menelaus: no map preserves distances up to scale

**Theorem** (`not_forall_dist_eq_mul_angle`). Let `E` be a real inner product space with
`Module.rank ℝ E ≥ 3`, `F` a strictly convex real normed space, `p` a unit vector of `E`, `ε > 0`
and `k > 0`. There is no map `f : E → F` with `‖f x − f y‖ = k d(x, y)` for all `x`, `y` in
`S ∩ ball p ε`, where `S` is the unit sphere of `E`.

The statement is Menelaus's (Spherics, Proposition 27: the arc joining the midpoints of two sides
of a spherical triangle is longer than half the third side), as recalled by Miyachi, Ohshika and
Papadopoulos, §2, Propositions 2.1 and 2.3. (Proved here.)

*Needs:* Mathlib `eq_midpoint_of_dist_eq_half`, `InnerProductGeometry.angle`,
`Real.arccos_lt_arccos`, `Orthonormal`, `Submodule.orthogonal` (to choose two orthonormal
vectors orthogonal to `p`).

*Route.* Since the rank of `E` is at least three, the orthogonal complement of `ℝ p` contains
orthonormal `u`, `v`. Put `g(t) = arccos(cos² t)`. For `0 < s ≤ π` let

```
B = cos s · p + sin s · u,       C = cos s · p + sin s · v,
M = cos(s/2) · p + sin(s/2) · u, M' = cos(s/2) · p + sin(s/2) · v.
```

All are unit vectors, and from the inner products `d(p, B) = s`, `d(p, M) = d(M, B) = s/2`
(`⟪M, B⟫ = cos(s/2)`), `d(B, C) = g(s)`, `d(M, M') = g(s/2)`, and likewise for `C`, `M'`. Each
point lies within `2 sin(s/2)` of `p` in norm, so for `s` small all five lie in `S ∩ ball p ε`.
If `f` existed, `‖f p − f M‖ = ‖f M − f B‖ = ks/2 = ‖f p − f B‖/2`, so `f M` is the midpoint of
`f p` and `f B` by strict convexity (`eq_midpoint_of_dist_eq_half`); likewise `f M'` is the
midpoint of `f p` and `f C`. Hence `f M − f M' = (f B − f C)/2` and
`k g(s/2) = ‖f M − f M'‖ = ‖f B − f C‖/2 = k g(s)/2`, that is `g(s) = 2 g(s/2)`. But for
`t = s/2 ∈ (0, π/2]`, with `c = cos t`,

```
cos g(2t) − cos(2 g(t)) = (2c² − 1)² − (2c⁴ − 1) = 2 (1 − c²)² > 0,
```

and both `g(2t)` and `2 g(t)` lie in `[0, π]` (since `cos² t ≥ 0`, `g(t) ≤ π/2`), where `cos` is
strictly decreasing; so `g(2t) < 2 g(t)`, a contradiction.

**Checks.**
- The rank hypothesis is needed: on the unit circle of `ℝ²` (rank two), the map sending `x` to
  its argument in `(−π, π]`, measured from `e₀`, satisfies `|arg x − arg y| = d(x, y)` on the
  arc `d(x, e₀) < π/2`, so the conclusion fails.
- Strict convexity is needed: every separable metric space embeds isometrically in
  `ℓ^∞(ℕ)` (Fréchet's embedding `x ↦ (d(x, xₙ) − d(x₀, xₙ))ₙ` for a dense sequence `xₙ`), so
  some `f` into `ℓ^∞` satisfies the identity with `k = 1`; the midpoint step is what fails there.
- `k > 0` is needed: a constant map satisfies the identity with `k = 0`.
- At `s = 1`: `g(1) = arccos(cos² 1) ≈ 1.27456` and `g(1/2) ≈ 0.69172 > 0.63728 = g(1)/2`.

### 1.2 Euler: no conformal parametrization with constant factor

**Theorem** (`not_forall_inner_fderiv_eq_sq_mul_inner`). Let `W` be a two-dimensional and `E` a
three-dimensional real inner product space, `V ⊆ W` open and nonempty, `ψ : W → E` of class `C²`
on `V` with `‖ψ y‖ = 1` for `y ∈ V`, and `c > 0`. It is not true that
`⟪Dψ_y a, Dψ_y b⟫ = c² ⟪a, b⟫` for all `y ∈ V` and all `a, b ∈ W`.

Euler's memoir of 1777 shows that a piece of the sphere has no "perfect" map to the plane;
Miyachi, Ohshika and Papadopoulos, §2, point out that this is not the metric statement 1.1. The
theorem above is the infinitesimal statement. (Proved here.)

*Needs:* Mathlib `ContDiffOn`, `fderiv`, symmetry of second derivatives
(`ContDiffAt.isSymmSndFDerivAt`), the mean value theorem on convex sets.

*Route.* Fix `y₀ ∈ V`, an orthonormal basis `e₁, e₂` of `W` and a closed square `Q ⊆ V` about `y₀`
with sides parallel to `e₁`, `e₂`; write `ψᵢ`, `ψᵢⱼ` for first and second partial derivatives,
which exist and are continuous on `Q`, with `ψᵢⱼ = ψⱼᵢ`. From `⟪ψᵢ, ψⱼ⟫ = c² δᵢⱼ` (constant),
differentiation gives `⟪ψᵢₖ, ψⱼ⟫ + ⟪ψᵢ, ψⱼₖ⟫ = 0` for all `i, j, k`, and the usual cyclic
combination of these three identities gives `⟪ψᵢⱼ, ψₖ⟫ = 0`. From `‖ψ‖² = 1`,
`⟪ψᵢ, ψ⟫ = 0`, and differentiating again `⟪ψᵢⱼ, ψ⟫ = −⟪ψᵢ, ψⱼ⟫ = −c² δᵢⱼ`. Since
`ψ₁/c, ψ₂/c, ψ` are orthonormal in the three-dimensional `E`, they form a basis, and reading off
coordinates gives `ψ₁₂ = 0` and `ψ₁₁ = −c² ψ` on `Q`. From `ψ₁₂ = 0` and the mean value theorem
along the sides of `Q`, `ψ(s, t) − ψ(s, t₀) − ψ(s₀, t) + ψ(s₀, t₀) = 0` on `Q`, so
`ψ(s, t) = A(s) + B(t)` with `A`, `B` of class `C²`. Then `A″(s) = ψ₁₁ = −c² (A(s) + B(t))`, so
`B(t) = −A″(s)/c² − A(s)` does not depend on `t`, and `ψ₂ = B′ = 0`, contradicting
`‖ψ₂‖ = c > 0`.

**Checks.**
- The dimension of `E` matters: in `ℝ⁴` the Clifford torus
  `ψ(x, y) = (cos x, sin x, cos y, sin y)/√2` takes values in the unit sphere and has
  `⟪Dψ a, Dψ b⟫ = ½ ⟪a, b⟫`, a flat conformal parametrization with `c = 1/√2`.
- `c > 0` is needed: a constant `ψ` satisfies the identity with `c = 0`.
- By 2.1 the Mercator parametrization is conformal with factor `sech y`, which is not constant
  on any open set, as 1.2 requires.

### Examples

- A parametrization of a piece of the sphere that is both conformal with factor `μ(y)` and
  area-preserving has `μ(y)² = (fderiv ℝ ψ y).normDet = 1`, so it is conformal with the constant
  factor `1`, which 1.2 excludes: no map projection is both conformal and equal-area.
- The gnomonic (central) projection `x ↦ (x 0, x 1)/x 2` of the open northern hemisphere has the
  inverse `w ↦ (w, 1)/√(1 + ‖w‖²)`, and `⟪n, (w, 1)⟫ = 0` describes the trace of the great circle
  `⟪n, x⟫ = 0`: a line when `(n 0, n 1) ≠ 0`. So the gnomonic map sends great-circle arcs to
  segments. It is not conformal: at `w = (1, 0)` its inverse has first fundamental form
  `diag(1/4, 1/2)`.

### Dependencies

Mathlib only (inner product spaces, angles, strict convexity, `C²` calculus).

## Layer 2: Mercator's projection

### 2.1 Mercator's projection is conformal

**Definition** (`mercatorInv`). `mercatorInv (x, y) = (cos x sech y, sin x sech y, tanh y)`.

**Theorem** (`norm_mercatorInv_and_inner_fderiv`). For every `w = (x, y)`,
`‖mercatorInv w‖ = 1`, and for all `a, b ∈ E²`,
`⟪D mercatorInv_w a, D mercatorInv_w b⟫ = sech² y · ⟪a, b⟫`.

Snyder, (7-1)–(7-2), p. 41 (the projection), p. 38 (conformal). (Proved here.)

*Needs:* Mathlib `Real.cosh_sq`, derivatives of `cos`, `sin`, `cosh`, `tanh`
(`Real.tanh_eq_sinh_div_cosh`), `HasFDerivAt` for maps into `EuclideanSpace`
(`EuclideanSpace` coordinates, `hasFDerivAt_pi`).

*Route.* `sech² y + tanh² y = 1` gives the norm. The partial derivatives are
`ψₓ = sech y · (−sin x, cos x, 0)` and `ψ_y = sech y · (−cos x tanh y, −sin x tanh y, sech y)`,
so `‖ψₓ‖² = sech² y`, `‖ψ_y‖² = sech² y (tanh² y + sech² y) = sech² y` and `⟪ψₓ, ψ_y⟫ = 0`;
bilinearity gives the identity for all `a`, `b`.

### 2.2 Mercator's formula and the strip

**Theorem** (`mercatorInv_latitude_and_bijOn`). (a) For `φ ∈ (−π/2, π/2)` and every `θ`,
`mercatorInv (θ, log tan(π/4 + φ/2)) = (cos φ cos θ, cos φ sin θ, sin φ)`: the point of latitude
`φ` and longitude `θ`. (b) `mercatorInv` maps the strip `{w | −π ≤ w 0 < π}` bijectively onto
`S² ∖ {e₂, −e₂}`.

Snyder, (7-2), p. 41. (Proved here.)

*Needs:* 2.1's definition; Mathlib `Real.tan_eq_sin_div_cos`, `Real.exp_log`,
`Real.tanh_eq_sinh_div_cosh`, `Real.arctanh` or the inverse of `tanh` through `Real.log`,
`Complex.arg` for the longitude.

*Route.* (a) For `|φ| < π/2`, `π/4 + φ/2 ∈ (0, π/2)` and
`tan(π/4 + φ/2) = (1 + sin φ)/cos φ > 0`. With `y` its logarithm,
`e^(−y) = cos φ/(1 + sin φ) = (1 − sin φ)/cos φ`, so `cosh y = 1/cos φ` and
`sinh y = sin φ/cos φ`; hence `sech y = cos φ` and `tanh y = sin φ`. (b) The third coordinate
`tanh y ∈ (−1, 1)` excludes the poles. Injectivity: `tanh` is injective, so the third coordinate
determines `y`; then `(cos x, sin x)` is determined, and so is `x ∈ [−π, π)`. Surjectivity: for
`q ∈ S²` off the poles, `q 2 ∈ (−1, 1)`; take `y = artanh(q 2)`, so that
`(q 0, q 1)` has norm `√(1 − q 2²) = sech y > 0`, and let `x ∈ [−π, π)` be its argument.

### 2.3 Loxodromes

**Definition** (`northward`). For `q ∈ E³`, `northward q` is
`(q 0² + q 1²)^(−1/2) · (−q 2 · q 0, −q 2 · q 1, q 0² + q 1²)`: at a point of the sphere off the
poles, the unit tangent vector to the meridian pointing north. It is `0` at the poles.

**Theorem** (`loxodrome_iff`). Let `c : ℝ → E²` be `C¹` with `c′(t) ≠ 0` for all `t`, and
`γ = mercatorInv ∘ c`. For every real `β`, the curve `γ` meets the meridians at the constant
angle `β`, that is `angle (γ′(t)) (northward (γ t)) = β` for all `t`, if and only if there is a
unit vector `u` with `angle u e₁ = β` and `c′(t) = ‖c′(t)‖ u` for all `t`; and then
`c(t) = c(0) + r(t) u` for some real `r(t)`, so `c` runs along a straight line.

Snyder, p. 38 (rhumb lines are straight on Mercator's map). (Proved here.)

*Needs:* 2.1; Mathlib `fderiv_comp`/`HasFDerivAt.comp_hasDerivAt`,
`InnerProductGeometry.angle_smul_left_of_pos`, `angle_smul_right_of_pos`,
`isPreconnected_univ`, `IsPreconnected.image`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`.

*Route.* By 2.1, `γ′(t) = D mercatorInv_(c t) (c′(t))`. A direct computation at `w = (x, y)`
gives `D mercatorInv_w e₁ = ψ_y = sech y · northward (mercatorInv w)`. Since `D mercatorInv_w`
multiplies inner products by `sech² y > 0`, it preserves angles between nonzero vectors, so
`angle (γ′ t) (northward (γ t)) = angle (c′ t) e₁`. If this is `β` for all `t`, the unit vector
`d(t) = c′(t)/‖c′(t)‖` has `d(t) 1 = cos β`, hence `d(t) 0 = ± sin β`: `d` takes values in the
set `{(sin β, cos β), (−sin β, cos β)}`, which has at most two points. `d` is continuous and `ℝ` is
connected, so `d` is constant, `= u`, and `angle u e₁ = β`. Conversely `c′ = ‖c′‖ u` gives
`angle (c′ t) e₁ = angle u e₁ = β`. Finally `c(t) − c(0) = ∫₀ᵗ c′ = (∫₀ᵗ ‖c′‖) u`.

**Checks.**
- The derivative factor is not dropped: the meridian `c(t) = (0, t)` has `β = 0`, and its image
  `t ↦ (sech t, 0, tanh t)` has velocity `sech t · (−tanh t, 0, sech t) = sech t · northward`;
  the parallel `c(t) = (t, 0)` has `β = π/2`.
- Reversing direction changes `β` to `π − β`: `c(t) = (0, −t)` runs south, `β = π`.

### Examples

- Length of a loxodrome: for `c(t) = (t sin β, t cos β)` with `cos β ≠ 0`, the speed of `γ` is
  `sech(t cos β)`, so the length from `t = 0` to `t = T` is `|gd(T cos β)| / |cos β|`, where
  `gd y = arctan(sinh y)` is the latitude of height `y`: the latitude difference divided by
  `|cos β|`. For `β = 0.7`, `T = 2` this is about `1.49597`.
- Stereographic projection from the north pole to the equatorial plane has inverse
  `w ↦ (2w, ‖w‖² − 1)/(‖w‖² + 1)`, conformal with factor `2/(1 + ‖w‖²)` (Tau Ceti's
  stereographic computation, see Scope). Substituting it in `⟪n, x⟫ = d` gives
  `(n 2 − d) ‖w‖² + 2 (n 0 w 0 + n 1 w 1) − (n 2 + d) = 0`: circles on the sphere go to circles,
  or to lines when the circle passes through the north pole (`n 2 = d`).

### Dependencies

Mathlib only; 2.3 uses 2.1.

## Layer 3: Lambert's equal-area projections

### 3.1 The cylindrical equal-area projection

**Definition** (`lambertCylInv`).
`lambertCylInv (x, z) = (√(1 − z²) cos x, √(1 − z²) sin x, z)`.

**Theorem** (`lambertCylInv_equalArea`). (a) For every `w = (x, z)` with `|z| < 1`,
`‖lambertCylInv w‖ = 1` and `(fderiv ℝ lambertCylInv w).normDet = 1`. (b) The image of the strip
`T = {w | −π ≤ w 0 < π, −1 < w 1 < 1}` is `S² ∖ {e₂, −e₂}`. (c) For every measurable `s ⊆ T`,
`μHE[2] (lambertCylInv '' s) = volume s`.

Snyder, (10-1)–(10-2), p. 77, with the equator as standard parallel. (Proved here.)

*Needs:* Tau Ceti `MeasureTheory.lintegral_normDet_fderiv_eq_euclideanHausdorffMeasure_image`
(area formula); Mathlib `LinearMap.normDet`, `Real.sqrt` derivative (`Real.hasDerivAt_sqrt`),
`MeasureTheory.setLIntegral_const`.

*Route.* (a) `(1 − z²) + z² = 1` gives the norm. The partial derivatives are
`ψₓ = √(1 − z²) (−sin x, cos x, 0)` and `ψ_z = (−z cos x/√(1 − z²), −z sin x/√(1 − z²), 1)`,
with `‖ψₓ‖² = 1 − z²`, `‖ψ_z‖² = 1/(1 − z²)` and `⟪ψₓ, ψ_z⟫ = 0`; the Gram determinant is `1`,
and `normDet` is its square root. (b) As in 2.2(b), with `z = q 2` and `√(1 − z²)` the norm of
`(q 0, q 1)`. (c) `lambertCylInv` is injective on `T` (the third coordinate gives `z`, then
`(cos x, sin x)` gives `x ∈ [−π, π)`), differentiable on `T` with injective derivative (its
`normDet` is not `0`), so the area formula gives
`μHE[2] (lambertCylInv '' s) = ∫⁻ w in s, ofReal 1 = volume s`.

**Checks.**
- The map is not conformal: `‖ψₓ‖² = 1 − z²` and `‖ψ_z‖² = 1/(1 − z²)` differ for `z ≠ 0`.
- The degenerate edge is excluded: at `z = ±1` the map is constant in `x` and not differentiable
  in `z`; (a) is stated for `|z| < 1` only.

### 3.2 The azimuthal equal-area projection

**Definition** (`lambertAzInv`).
`lambertAzInv w = (√(1 − ‖w‖²/4) w 0, √(1 − ‖w‖²/4) w 1, 1 − ‖w‖²/2)`.

**Theorem** (`lambertAzInv_equalArea`). (a) For `‖w‖ < 2`, `‖lambertAzInv w‖ = 1` and
`(fderiv ℝ lambertAzInv w).normDet = 1`. (b) For `0 ≤ r ≤ 2`, `lambertAzInv` maps the open disc
`ball 0 r` onto the open cap `{q ∈ S² | q 2 > 1 − r²/2}`. (c) For every measurable
`s ⊆ ball 0 2`, `μHE[2] (lambertAzInv '' s) = volume s`.

Snyder, (24-1), p. 185: the point at angular distance `ϑ` from the centre goes to distance
`2 sin(ϑ/2)`. (Proved here.)

*Needs:* Tau Ceti `MeasureTheory.lintegral_normDet_fderiv_eq_euclideanHausdorffMeasure_image`;
Mathlib `LinearMap.normDet`, `HasFDerivAt` of `‖w‖²` (`hasStrictFDerivAt_norm_sq`).

*Route.* Put `ρ = ‖w‖ < 2`. (a) `ρ²(1 − ρ²/4) + (1 − ρ²/2)² = 1`. In an orthonormal frame
`(ŵ, ŵ⊥)` at `w ≠ 0`, the radial derivative is
`((1 − ρ²/2)/√(1 − ρ²/4)) ŵ − ρ e₂` (squared norm `1/(1 − ρ²/4)`), the tangential one is
`√(1 − ρ²/4) ŵ⊥` (squared norm `1 − ρ²/4`), and they are orthogonal; so the Gram determinant
is `1`. At `w = 0` the derivative is `a ↦ (a 0, a 1, 0)`, an isometry. (b) If `ρ < r` the third
coordinate is `1 − ρ²/2 > 1 − r²/2`. Conversely, for `q ∈ S²` with `q 2 > 1 − r²/2 ≥ −1`, put
`w = (q 0, q 1)/√((1 + q 2)/2)`; then `‖w‖² = 2(1 − q 2) < r²` and `lambertAzInv w = q`.
(c) `lambertAzInv` is injective on `ball 0 2`: the third coordinate gives `ρ`, and for `ρ < 2`
the factor `√(1 − ρ²/4)` is positive. The area formula applies as in 3.1.

### Examples

- Archimedes's hat-box theorem for caps: by 3.2(b),(c) with `r² = 2h`, the cap `q 2 > 1 − h`
  (`0 < h ≤ 2`) has area `volume (ball 0 √(2h)) = 2πh`; for `h = 2`, `S²` minus a point has area
  `4π`.
- For zones: by 3.1(c) with `s = [−π, π) × (a, b)` (`−1 ≤ a ≤ b ≤ 1`), the zone `a < q 2 < b` has
  area `2π (b − a)`.

### Dependencies

Tau Ceti's area formula; Mathlib's Hausdorff and Lebesgue measures.

## Layer 4: distortion

### 4.1 Tissot's maximal angular distortion

**Theorem** (`isGreatest_abs_angle_sub_angle`). Let `V`, `W` be finite-dimensional real inner
product spaces with `dim V = 2`, and `A : V → W` an injective linear map with singular values
`a = A.singularValues 0 ≥ b = A.singularValues 1 > 0`. Then the set of numbers
`|angle (A u) (A v) − angle u v|` over nonzero `u, v ∈ V` has greatest element
`ω = 2 arcsin((a − b)/(a + b))`.

Snyder, (4-1), p. 21 (Tissot's formula `sin(ω/2) = (a − b)/(a + b)` for the maximum angular
deformation). (Proved here.)

*Needs:* Tau Ceti `LinearMap.rightSingularBasis`, `LinearMap.orthonormal_leftSingularVector`,
`LinearMap.apply_rightSingularBasis` (the singular system); Mathlib `LinearMap.singularValues`,
`InnerProductGeometry.angle`, `Real.arctan`, `Real.arcsin`.

*Route.* In the right singular basis `(v₀, v₁)` of `V` and the orthonormal left singular vectors
`(u₀, u₁)` of `A(V)`, `A` is `diag(a, b)`; both identifications are isometries, so angles may be
computed in `ℝ²`. Write `u = (cos s, sin s)`; then `A u` has direction `θ(s)`, the continuous
lift of the argument of `(a cos s, b sin s)` with `θ(0) = 0`; it is odd, increasing, and
`θ(s + π) = θ(s) + π`. Put `δ(s) = s − θ(s)` and `k = b/a ∈ (0, 1]`. For `T = tan s > 0`,
`tan δ = (1 − k) T/(1 + k T²) ≤ (1 − k)/(2√k)`, with equality at `T = 1/√k`, and
`(1 − k)/(2√k)` is the tangent of `arcsin((1 − k)/(1 + k)) = ω/2`; with oddness and
`π`-periodicity, `|δ| ≤ ω/2` everywhere. The unoriented angle between directions `s`, `t` is
`F(t − s)`, where `F(x)` is the distance from `x` to `2πℤ`, a `1`-Lipschitz function. So
`|angle (A u) (A v) − angle u v| = |F(θ(t) − θ(s)) − F(t − s)| ≤ |δ(t) − δ(s)| ≤ ω`. Equality: for
`s₀ = arctan(1/√k) ∈ (0, π/2)`, the directions `−s₀` and `s₀` have angle `2s₀ ∈ (0, π)` and
images at angle `2θ(s₀) = 2s₀ − ω ∈ [0, π)`, a change of exactly `ω`.

**Checks.**
- For `a = 2`, `b = 1`: `ω = 2 arcsin(1/3) ≈ 0.67967`, attained at `s₀ = arctan √2`.
- A conformal map (`a = b`) has `ω = 0`; the bound uses the singular values, not the norms of
  `A v₀`, `A v₁` for an arbitrary orthonormal basis (for `A = [[1, 1], [0, 1]]` the columns have
  norms `1` and `√2`, but the singular values are `(1 + √5)/2` and `(√5 − 1)/2`, giving
  `ω = 2 arcsin(1/√5) ≈ 0.92730`).

### 4.2 Milnor's lower bound

**Definition** (`closedCap`). `closedCap p α = {x | ‖x‖ = 1 ∧ angle p x ≤ α}`.

**Theorem** (`mul_le_mul_sin_of_biLipschitz`). Let `E` be a three-dimensional and `F` a
two-dimensional real inner product space, `p ∈ E` a unit vector, `0 < α < π`, and `f : E → F`.
If `σ₁ > 0` and `σ₁ d(x, y) ≤ ‖f x − f y‖ ≤ σ₂ d(x, y)` for all `x, y ∈ closedCap p α`, then
`σ₁ α ≤ σ₂ sin α`.

Milnor's lower bound, as stated by Kloeckner (Lemma 3.1 and Theorem 3.2, case `κ = 0`, `ρ = 1`,
`n = 2`) and Petrunin (§1). The proof below follows Kloeckner's Lemma 3.1 with a topological
argument in place of his integral over directions. (Proved here.)

*Needs:* Tau Ceti `IsOpen.image_of_continuousOn_of_injOn` (invariance of domain),
`ContinuousOn.eVariationOn_eq_lintegral_encard` (Banach indicatrix),
`TauCeti.euclideanHausdorffMeasure_sphere`;
Mathlib `InnerProductSpace.volume_ball`, `LipschitzOnWith.comp_eVariationOn_le`, `EuclideanSpace`
charts on the sphere (`EuclideanSpace.instChartedSpaceSphere`), `IsCompact.image_of_continuousOn`,
`IsPreconnected` of balls and rays.

*Route.* Write `D = closedCap p α`, `U = {x ∈ S | d(p, x) < α}` and `r = σ₁ α`, `q₀ = f p`.
1. Choose orthonormal `u, v ⊥ p` and put `c(θ) = cos α · p + sin α (cos θ u + sin θ v)`; since
   `dim E = 3`, `c` maps `[0, 2π]` onto the boundary circle `{x ∈ S | d(p, x) = α}`.
2. `d(c θ, c θ′) ≤ sin α · |θ − θ′|`: with `δ = |θ − θ′| ≤ π`, the function
   `h(δ) = cos² α + sin² α cos δ − cos(δ sin α)` has `h(0) = 0` and
   `h′(δ) = sin α (sin(δ sin α) − sin α sin δ) ≥ 0`, because `sin` is concave on `[0, π]`; for
   `π < δ ≤ 2π` replace `δ` by `2π − δ`. Hence `f ∘ c` is `σ₂ sin α`-Lipschitz on `[0, 2π]`
   (note `σ₂ ≥ σ₁ > 0`, from two distinct points of `D`), and
   `eVariationOn (f ∘ c) [0, 2π] ≤ 2π σ₂ sin α`.
3. `f` is injective and continuous on `D`. `U` is open in the sphere, a two-dimensional manifold,
   and `dim F = 2`, so `f '' U` is open in `F` by invariance of domain.
4. The open ball `B(q₀, r)` lies in `f '' U`. `B ∩ f '' U` is open in `B` and contains `q₀`. It is
   closed in `B`: if `f(xₙ) → y ∈ B` with `xₙ ∈ U`, a subsequence of `xₙ` converges to some
   `x ∈ D` (compact), `f x = y`, and `x ∉ ∂D` because `‖f x − q₀‖ ≥ σ₁ α = r` there. `B` is
   connected.
5. Let `π(y) = q₀ + r (y − q₀)/‖y − q₀‖`. On `{‖y − q₀‖ ≥ r}` it is `1`-Lipschitz:
   `‖y − z‖² − ‖π y − π z‖² = (‖y‖ − ‖z‖)² + 2(‖y‖‖z‖ − r²)(1 − cos ∠) ≥ 0` (norms taken from
   `q₀`). `f(∂D)` lies in this set, so `eVariationOn (π ∘ f ∘ c) ≤ eVariationOn (f ∘ c)`.
6. `π ∘ f ∘ c` covers the circle `sphere q₀ r`. Otherwise it misses some `q`; then the ray `R`
   from `q₀` through `q` meets no point of `f(∂D)` (inside `B` by step 4's distance bound,
   outside `B` because such points project to `q`). `R ∩ f '' U` contains `q₀`, is open in `R`,
   and is closed in `R` because `R ∩ closure (f '' U) ⊆ R ∩ f '' D = R ∩ f '' U`. As `R` is
   connected, `R ⊆ f '' D`, which is bounded: a contradiction.
7. By the Banach indicatrix formula, the variation of a continuous closed curve covering
   `sphere q₀ r` is at least `μHE[1] (sphere q₀ r) = 2π r`. Steps 2, 5 and 7 give
   `2π σ₁ α ≤ 2π σ₂ sin α`.

**Checks.**
- The bound is not empty: `σ₂ ≥ σ₁ α / sin α > σ₁` for every `α ∈ (0, π)`, since `sin α < α`.
- The bound is attained: by 4.3, for `α < π/2` the azimuthal equidistant projection has
  `σ₁ = 1` and `σ₂ = α / sin α`.

### 4.3 The azimuthal equidistant projection attains Milnor's bound

**Definition** (`azimuthalEquidistant`). For `p, u, v ∈ E`,
`azimuthalEquidistant p u v x = (sinc (angle p x))⁻¹ · (⟪x, u⟫, ⟪x, v⟫)`. When `(p, u, v)` is
orthonormal and `x` a unit vector at angle `ϑ < π` from `p`, it is the point at distance `ϑ` from
the origin in the direction of the projection of `x` to the plane of `u`, `v`.

**Theorem** (`azimuthalEquidistant_bounds_and_isLeast`). Let `E` be three-dimensional, `(p, u, v)`
orthonormal and `0 < α < π/2`, and write `AE` for `azimuthalEquidistant p u v`. (a) For
`x, y ∈ closedCap p α`, `d(x, y) ≤ ‖AE x − AE y‖ ≤ (α / sin α) d(x, y)`. (b) `α / sin α` is the
least real `k` for which some `f : E → E²` and `σ > 0` satisfy
`σ d(x, y) ≤ ‖f x − f y‖ ≤ k σ d(x, y)` on `closedCap p α`.

Snyder, (25-1), p. 195 (the projection); Kloeckner, Theorem 3.2 with `κ = 0`, and Petrunin, §1
(optimality). (Proved here.)

*Needs:* 4.2; Mathlib `Real.sinc`, `InnerProductGeometry.angle_le_angle_add_angle`,
`norm_image_sub_le_of_norm_deriv_le_segment'`, `HasStrictFDerivAt.to_localInverse`.

*Route.* Let `X(w) = cos ‖w‖ · p + sinc ‖w‖ · (w 0 · u + w 1 · v)` (the exponential map at `p`).
Both `cos ‖w‖` and `sinc ‖w‖` are power series in `‖w‖²`, so `X` is smooth. At `w = ρ ŵ ≠ 0`
the derivative sends `ŵ` to a unit vector and `ŵ⊥` to `sinc ρ` times a unit vector orthogonal to
it; at `0` it is an isometry. So `sinc ‖w‖ ‖a‖ ≤ ‖DX_w a‖ ≤ ‖a‖`. For `‖w‖ < π`, `X w` is a unit
vector with `d(p, X w) = ‖w‖` and `AE (X w) = w`; for a unit `x` with `d(p, x) < π`,
`X (AE x) = x` (write `x = cos ϑ p + sin ϑ ŵ` with `ŵ` a unit vector of the plane of `u`, `v`).
Lemma: for a `C¹` curve `γ : [0, 1] → S`, `d(γ 0, γ 1) ≤ ∫₀¹ ‖γ′‖`; indeed
`d(x, y) = 2 arcsin(‖x − y‖/2)`, and summing over a fine partition with the triangle inequality
for angles and `arcsin z / z → 1` gives the bound up to a factor `1 + ε` for every `ε > 0`.
(a), lower bound: for `a = AE x`, `b = AE y` in the disc of radius `α`, the curve
`t ↦ X(a + t(b − a))` joins `x` to `y` with speed at most `‖b − a‖`, so `d(x, y) ≤ ‖a − b‖`.
(a), upper bound: if `ϑ = d(x, y) > 0`, the arc
`γ(t) = (sin((1 − t)ϑ) x + sin(tϑ) y)/sin ϑ` has speed `ϑ`, and
`⟪p, γ t⟫ ≥ cos α (sin((1 − t)ϑ) + sin(tϑ))/sin ϑ ≥ cos α` because `cos α > 0` and
`sin a + sin b ≥ sin(a + b)` for `a, b ≥ 0`, `a + b ≤ π`; so `γ` stays in the cap. `AE ∘ γ` is
the local inverse of `X` along `γ`, hence differentiable with
`‖(AE ∘ γ)′‖ ≤ ϑ / sinc(d(p, γ t)) ≤ ϑ α / sin α` (`sinc` is decreasing on `[0, π]`), and the
mean value inequality gives the bound. (b): `AE` with `σ = 1` shows `α / sin α` is in the set; for
any `k` in it, 4.2 with `σ₁ = σ`, `σ₂ = kσ` gives `σ α ≤ k σ sin α`.

**Checks.**
- At `α = 1` the optimal ratio is `1/sin 1 ≈ 1.18840`; pairs of nearby boundary points realise
  the upper constant (the boundary circle of length `2π sin α` goes to a circle of length `2πα`),
  and pairs on a radius realise the lower one.
- `AE p = 0`, and a point at distance `ϑ` along the great circle through `p` and `u` goes to
  `(ϑ, 0)`.

### Examples

- For small caps the optimal distortion is `α / sin α = 1 + α²/6 + O(α⁴)`, so every map of a
  cap of angular radius `0.1` (about `640 km` on the Earth) has
  `σ₂/σ₁ ≥ 0.1/sin 0.1 ≈ 1.00167`.

### Dependencies

4.2: Tau Ceti's invariance of domain and Banach indicatrix formula, Mathlib's sphere charts and
variation. 4.3: 4.2.

## Scope and ownership

**Owned here.** The impossibility theorems of Menelaus (metric, up to scale) and Euler
(infinitesimal) for the round sphere (Layer 1); the conformality of Mercator's projection,
Mercator's latitude formula and the characterisation of loxodromes (Layer 2); Lambert's
cylindrical and azimuthal equal-area projections as area-preserving maps for the Hausdorff
measure (Layer 3); Tissot's maximal angular distortion, Milnor's lower bound for maps of a cap,
and the optimality of the azimuthal equidistant projection (Layer 4).

**Already in the library.** Tau Ceti proves that inverse stereographic projection is conformal
with factor `(4/(‖w‖² + 4))²` in its normalisation (`TauCeti.inner_fderiv_stereoInvFunAux`,
`TauCeti.inner_mfderiv_stereographic'_symm`), which is the factor `(2/(1 + ‖y‖²))²` for the
projection onto the equatorial plane; no target restates it. The principal directions of Tissot's
indicatrix are the singular system of the derivative (Mathlib `LinearMap.singularValues`, Tau
Ceti `LinearMap.rightSingularBasis`), and the area factor `ab` is
`LinearMap.normDet_eq_prod_singularValues`. In the abstract setting, a local Riemannian isometry
preserves sectional curvature (`TauCeti.IsLocalRiemannianIsometry.sectionalCurvature_mfderiv`) and
the round sphere has constant curvature `1` (`TauCeti.hasConstantSectionalCurvature_sphere`).
These are stated for smooth maps between manifolds; 1.2 is the corresponding elementary statement
for `C²` parametrizations into a three-dimensional space, without curvature.

**Neighbouring roadmaps.** RiemannianGeometry and RiemannianGeometry/Surfaces own the intrinsic
geometry of abstract surfaces (exponential map, Jacobi fields, Gauss–Bonnet); nothing here uses or
restates them. DifferentialGeometry owns forms and integration on manifolds.

**Not treated.** Uniqueness of the optimal map in Milnor's theorem, the azimuthal equidistant
upper bound for `π/2 ≤ α < π` (where the cap is not geodesically convex and the arc argument of
4.3 fails), Beltrami's theorem on geodesic maps, Chebyshev's theorem on conformal maps of least
scale variation, projections of the ellipsoid, and conic projections.

**Prior formalization.** hiloopai/silmaril-lean (commit `19c8a53df`, MIT),
`Silmaril/Science/Geodesy/Projections/Thms.lean`, proves in longitude–latitude coordinates that
Mercator's differential scales the spherical metric by `sec² φ`
(`Silmaril.Science.Geodesy.Projections.mercator_tangent_inner`) and that the Lambert cylindrical
map has Jacobian equal to the spherical area density `R² cos φ`
(`Silmaril.Science.Geodesy.Projections.lambert_jacobian`); the coordinate forms of 2.1 and of
3.1(a), without the embedded sphere, the Hausdorff measure or loxodromes.
google-deepmind/formal-papers (`formal-papers-2022`, commit `8ef8ddd10`, Apache-2.0),
`arxiv/2204.11187/.../SecantIntegrals.lean`, proves the one-variable ODE characterisation of
Mercator's ordinate (`Papers.arxiv_2204_11187.mercator_conformal_ode`); `formal-papers-2023`
(commit `b3424c5cd`, Apache-2.0), `arxiv/2305.07873/.../SphericalProjections.lean`, proves that
the curve `θ ↦ (cos θ sech θ, sin θ sech θ, tanh θ)`, our `mercatorInv (θ, θ)`, meets every
meridian at the angle `π/4` (`Papers.arxiv_2305_07873.sphericalSpiral_meridian_angle`): one
loxodrome of 2.3. Archimedes's hat-box
theorem, obtained above as an Example, is proved in LeanPool (commit `6b508831f`, Apache-2.0,
`LiebThirring.unitSphereMeasure_inner_uniform`) and in PaperLib (commit `91adefe64`,
`PaperLib.MeasureTheory.sphereSurfaceMeasure3_cap`). None of these libraries is a dependency of
Tau Ceti, and no route here uses them.

## Exact supplier contracts

### From Mathlib

- `InnerProductGeometry.angle x y = arccos (⟪x, y⟫ / (‖x‖ ‖y‖))`, and
  `InnerProductGeometry.angle_le_angle_add_angle (x y z)`,
  `Mathlib/Geometry/Euclidean/Angle/Unoriented/Basic.lean` and `.../TriangleInequality.lean`.
- `eq_midpoint_of_dist_eq_half` (`StrictConvexSpace ℝ E`, a normed torsor),
  `Mathlib/Analysis/Convex/StrictConvexBetween.lean`.
- `MeasureTheory.Measure.euclideanHausdorffMeasure` (`μHE[d]`),
  `Mathlib/Geometry/Euclidean/Volume/Measure.lean`.
- `LinearMap.normDet`, `LinearMap.normDet_eq_prod_singularValues` (finite-dimensional source and
  target), `Mathlib/Analysis/InnerProductSpace/NormDet.lean`; `LinearMap.singularValues`,
  `Mathlib/Analysis/InnerProductSpace/SingularValues.lean`.
- `LipschitzOnWith.comp_eVariationOn_le` (`LipschitzOnWith C f t`, `MapsTo g s t`),
  `Mathlib/Topology/EMetricSpace/BoundedVariation.lean`.
- `Real.sinc`, `Mathlib/Analysis/SpecialFunctions/Trigonometric/Sinc.lean`.
- `InnerProductSpace.volume_ball`: the volume of a ball in a finite-dimensional inner product
  space (`π r²` in dimension two), `Mathlib/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean`.
- `ConformalAt` (cited in Conventions only), `Mathlib/Analysis/Calculus/Conformal/NormedSpace.lean`.

### From Tau Ceti

- `MeasureTheory.lintegral_normDet_fderiv_eq_euclideanHausdorffMeasure_image`: for `f : U → V`
  between finite-dimensional inner product spaces, injective on a measurable `s`, differentiable
  on `s` with injective derivatives, `∫⁻ x in s, ofReal (fderiv ℝ f x).normDet =
  μHE[finrank ℝ U] (f '' s)`; `TauCeti/MeasureTheory/Function/AreaFormula/Basic.lean`.
- `ContinuousOn.eVariationOn_eq_lintegral_encard`: for `γ` continuous on `[a, b]` with values in a
  finite-dimensional inner product space, its variation is `∫⁻ y, encard (fibre) ∂μHE[1]`;
  `TauCeti/MeasureTheory/Function/AreaFormula/Curve.lean`.
- `TauCeti.euclideanHausdorffMeasure_sphere`: `μHE[n − 1] (sphere c r) = n · volume (ball 0 1) ·
  rⁿ⁻¹` for `r > 0`; `TauCeti/Geometry/Euclidean/Volume/Sphere.lean`.
- `IsOpen.image_of_continuousOn_of_injOn`: a map continuous and injective on an open set between
  boundaryless manifolds charted on spaces of equal finite dimension has open image;
  `TauCeti/AlgebraicTopology/Singular/InvarianceOfDomain.lean`.
- `LinearMap.rightSingularBasis`, `LinearMap.leftSingularVector`,
  `LinearMap.apply_rightSingularBasis`, `LinearMap.orthonormal_leftSingularVector`;
  `TauCeti/Analysis/InnerProductSpace/SingularValues.lean`.
- Cited in Scope only: `TauCeti.inner_fderiv_stereoInvFunAux`,
  `TauCeti.inner_mfderiv_stereographic'_symm`, `TauCeti.hasConstantSectionalCurvature_sphere`,
  `TauCeti.IsLocalRiemannianIsometry.sectionalCurvature_mfderiv`.

## References

- J. P. Snyder, *Map Projections — A Working Manual*, U.S. Geological Survey Professional Paper
  1395, 1987: (4-1) p. 21; Mercator pp. 38, 41, (7-1)–(7-2); cylindrical equal-area p. 77,
  (10-1)–(10-2); Lambert azimuthal equal-area p. 185, (24-1); azimuthal equidistant p. 195,
  (25-1).
- H. Miyachi, K. Ohshika, A. Papadopoulos, *On the Marinus–Ptolemy and Delisle–Euler conical
  maps*, arXiv:2503.22694v2, §2, Propositions 2.1–2.3.
- B. R. Kloeckner, *Curvatures and anisometry of maps*, arXiv:1403.4197v1, Lemma 3.1 and
  Theorem 3.2.
- A. Petrunin, *Milnor's cartography problem*, arXiv:2608.20265v2, §1.
- J. Milnor, *A problem in cartography*, Amer. Math. Monthly 76 (1969), 1101–1112 (cited
  through Kloeckner and Petrunin).
- L. Euler, *De repraesentatione superficiei sphaericae super plano*, Acta Academiae Scientiarum
  Imperialis Petropolitanae 1777 (historical reference).
