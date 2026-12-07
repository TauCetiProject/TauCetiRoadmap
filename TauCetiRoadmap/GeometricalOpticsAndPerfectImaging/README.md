# Roadmap: geometrical optics and perfect imaging

**Summary.** In geometrical optics light travels along the rays of an index of refraction
`n : E → ℝ` on a real Hilbert space `E`: the curves that make the optical length
`∫ n(x(t)) ‖x′(t)‖ dt` stationary. This roadmap states the ray equation as the Euler–Lagrange
equation of that length, in a form that does not depend on the parametrization, and proves the
classical facts about families of rays and about instruments that image points sharply. Its
headline results are these.

- **Fermat's principle and the eikonal.** A curve with nowhere vanishing velocity that minimizes
  the optical length among nearby curves with the same endpoints is a ray (1.1). If `‖∇S‖ = n`,
  the integral curves of `∇S` are rays and their optical lengths are differences of `S` (1.2).
- **Normal congruences and the theorem of Malus and Dupin.** On a convex parameter set, a
  family of lines `P(u) + s T(u)` with unit directions has orthogonal surfaces (wavefronts) exactly
  when its Lagrange brackets `⟨∂ᵢT, ∂ⱼP⟩ − ⟨∂ⱼT, ∂ᵢP⟩` vanish (2.1). After refraction or
  reflection at any surface `G = 0` a family with a wavefront still has one, and the optical
  distance between the old and the new wavefront is the same along every ray (2.2).
- **Stigmatic interfaces.** Rays leaving a point or forming a parallel beam are refracted at a
  surface towards a single point `B` exactly when the surface lies on a level set of
  `n₁ ψ + n₂ ‖x − B‖`, a Cartesian oval (3.1). A sphere of radius `R` images the point at distance
  `(n′/n) R` from its centre sharply onto the point at distance `(n/n′) R`, for the whole zone of
  the sphere through which these rays really pass, with the sine relation (3.2).
- **Gradient-index instruments.** In a spherically symmetric medium every ray is plane and keeps
  Bouguer's invariant `r n sin α` (4.1). The Luneburg lens of radius `R`, `n = √(2 − r²/R²)`,
  focuses every parallel beam at the opposite point of its surface (4.2). Maxwell's fish-eye
  `n = n₀/(1 + r²/a²)` has explicit rays, the stereographic images of great circles (4.3), and
  every ray that runs for optical length `π n₀ a/2` without leaving to infinity ends at the
  conjugate point `−(a²/‖x₀‖²) x₀` of its starting point `x₀` (4.4); the conjugation preserves
  optical length (4.5).

The Euler–Lagrange equation of 1.1 comes from ClassicalCalculusOfVariations, whose action and
weak local minima are used with its definitions. Layer 1 fixes rays and the eikonal, Layer 2
treats families of lines, Layer 3 interfaces between homogeneous media, and Layer 4 media whose
index varies continuously.

## Conventions

- **Space.** `E` is a real Hilbert space (`InnerProductSpace ℝ E`, `CompleteSpace E`); families
  of lines are parametrized by an open set `U` of a real normed space `F`. Gradients are Mathlib's
  `gradient`, the Riesz representative of `fderiv`.
- **Optical length.** For an index `n : E → ℝ`, `opticalLagrangian n t y z = n y * ‖z‖` and
  `opticalLength n a b x = ∫ t in a..b, n (x t) * ‖deriv x t‖`. By definition this is
  `actionIntegral (opticalLagrangian n) a b x` of ClassicalCalculusOfVariations, whose
  `actionIntegral` and `IsWeakLocalMin` are copied verbatim.
- **Rays.** `IsRayOn n I x` says: at every `t ∈ I` the curve `x` has derivative `x′(t) ≠ 0`,
  and the optical direction vector `p(s) = (n(x s)/‖x′ s‖) x′ s` has derivative `‖x′(t)‖ ∇n(x(t))`
  at `t` within `I`. This is the Euler–Lagrange equation of the optical length. It is invariant
  under change of parameter. With Luneburg's parameter `‖x′‖ = n` it reads `x″ = n ∇n`; with
  the optical-length parameter `n ‖x′‖ = 1` it reads `(n² x′)′ = ∇n/n`.
- **Normal congruences.** `IsNormalCongruence U P T` says there is `σ : F → ℝ`, differentiable on
  `U`, such that `⟪T u, D(P + σ T)(u) v⟫ = 0` for all `u ∈ U`, `v ∈ F`: the surface
  `u ↦ P u + σ u T u` cuts every line of the family at a right angle (a wavefront).
- **Refraction.** At a point of a surface `G = 0` with normal `∇G`, a ray with unit direction `T`
  in index `n₁` continues with unit direction `T′` in index `n₂` when `n₂ T′ − n₁ T` is a multiple
  of `∇G` (the vector form of Snell's law; reflection is `n₁ = n₂` with `T′ ≠ T`).
- **Instruments.** `luneburgIndex R y` is `√(2 − ‖y‖²/R²)` for `‖y‖ ≤ R` and `1` outside;
  `fishEyeIndex n₀ a y = n₀ / (1 + ‖y‖²/a²)`. The fish-eye conjugation is
  `y ↦ −(a²/‖y‖²) y`, with Lean's `0` at `y = 0`.

## Layer 1: Fermat's principle and the eikonal

### 1.1 Fermat's principle

Prove `isRayOn_of_isWeakLocalMin`: let `Ω` be open, `n` of class `C¹` on `Ω`, and `x` of class
`C¹` with `x(t) ∈ Ω` and `x′(t) ≠ 0` for `t ∈ [a, b]`. If `x` is a weak local minimum of
`opticalLagrangian n` on `[a, b]`, then `IsRayOn n (Ioo a b) x`.

(Proved here.)

Route. Take `U = {(t, y, z) : y ∈ Ω, z ≠ 0}`, open. On `U`, `onJets (opticalLagrangian n)` is
`C¹`, since `n` is `C¹` on `Ω` and the norm is smooth off `0` (Mathlib `contDiffAt_norm`), and
the jets `(t, x t, x′ t)`, `t ∈ [a, b]`, lie in `U`. ClassicalCalculusOfVariations 1.3 gives, for
`t ∈ (a, b)`, the derivative `partialY` of `s ↦ partialZ (s, x s, x′ s)` at `t`. For `z ≠ 0`,
`partialZ (t, y, z) = n(y) ⟪z/‖z‖, ·⟫` and `partialY (t, y, z) = ‖z‖ Dn(y)`. Apply the linear
isometry `(InnerProductSpace.toDual ℝ E).symm`, which turns `⟪w, ·⟫` into `w` and `Dn(y)` into
`∇n(y)`; the two functions agree near `t` because `x′` is continuous and nonzero there. So
`p(s) = (n(x s)/‖x′ s‖) x′ s` has derivative `‖x′ t‖ ∇n(x t)` at `t`, hence within `(a, b)`. The
remaining clauses of `IsRayOn` hold because `x` is `C¹` with `x′ ≠ 0`.

*Needs:* ClassicalCalculusOfVariations 1.3 (`isExtremal_of_isWeakLocalMin`); Mathlib
`contDiffAt_norm`, `InnerProductSpace.toDual`, `gradient`.

### 1.2 Rays of an eikonal

Prove `isRayOn_and_opticalLength_eq_of_hasDerivAt_gradient`: let `S` be `C²` on an open `Ω` with
`∇S ≠ 0` there, and `n = ‖∇S‖` on `Ω`. If `a ≤ b`, `x(t) ∈ Ω` and `x` has derivative `∇S(x t)` at
every `t ∈ [a, b]`, then `IsRayOn n (Icc a b) x` and `opticalLength n a b x = S(x b) − S(x a)`.

Southall §42, p. 39, states the equality of optical lengths between wave-surfaces. (Proved here.)

Route. On `[a, b]`, `‖x′‖ = n(x)`, so `p = x′ = ∇S(x)` there; by the chain rule `p` has
derivative `H(x) ∇S(x)` within `[a, b]`, where `H(y)` is the second derivative of `S` read as an
operator on `E`. Near each `y ∈ Ω`, `n = ‖∇S‖` with `∇S ≠ 0`, so `∇n(y) = H(y) ∇S(y)/‖∇S(y)‖`:
the derivative of `‖∇S‖` in direction `v` is `⟪∇S, H v⟫/‖∇S‖`, and `H` is self-adjoint by
the symmetry of second derivatives (Mathlib `ContDiffAt.isSymmSndFDerivAt`). Hence
`‖x′‖ ∇n(x) = H(x) ∇S(x)`, the ray equation. For the length, `n(x t) ‖x′ t‖ = ‖∇S(x t)‖²` is the
derivative of `S ∘ x` at `t`, continuous on `[a, b]`; integrate
(`intervalIntegral.integral_congr`, `intervalIntegral.integral_eq_sub_of_hasDerivAt`).

**Checks.**
- `S(y) = c ⟪d, y⟫` with `‖d‖ = 1`, `c > 0`: `n = c`, the rays are the lines `x(t) = y₀ + c t d`,
  and the optical length over `[0, 1]` is `c · c = c²`, which is `S(x 1) − S(x 0)`.
- `S(y) = ‖y‖` on `y ≠ 0`: `n = 1`, rays `x(t) = (‖y₀‖ + t) y₀/‖y₀‖`, the rays from a point source.

*Needs:* Mathlib `ContDiffAt.isSymmSndFDerivAt`, `gradient`, `intervalIntegral.integral_congr`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`.

### Examples

- In a homogeneous medium (`n` constant and positive) `∇n = 0`, so the rays are the curves whose
  unit tangent `x′/‖x′‖` is constant: the straight lines traversed in one direction.
- The ray condition is unchanged by an increasing `C¹` change of parameter `t = φ(τ)` with
  `φ′ > 0`: `p` is unchanged, and both its derivative and `‖x′‖ ∇n(x)` are multiplied by `φ′`.

### Dependencies

1.1 needs ClassicalCalculusOfVariations 1.3; 1.2 needs Mathlib only.

## Layer 2: normal congruences and the theorem of Malus and Dupin

### 2.1 The criterion for a normal congruence

Prove `isNormalCongruence_iff`: let `U ⊆ F` be open and convex, `P` of class `C²` and `T` of
class `C¹` on `U`, `‖T u‖ = 1` on `U`. Then `IsNormalCongruence U P T` holds exactly when
`⟪DT(u) v, DP(u) w⟫ = ⟪DT(u) w, DP(u) v⟫` for all `u ∈ U` and `v, w ∈ F`.

Marle, Proposition 5.1 (for two parameters, locally). (Proved here.)

Route. Differentiating `⟪T, T⟫ = 1` gives `⟪T u, DT(u) v⟫ = 0`. Let `α(u) = ⟪T u, DP(u) ·⟫`, a
`C¹` map from `U` to the dual of `F`. For any differentiable `σ`,
`⟪T, D(P + σ T) v⟫ = α v + Dσ v`, so `IsNormalCongruence` says exactly `Dσ = −α` on `U`. Next,
`Dα(u)(w)(v) = ⟪DT(u) w, DP(u) v⟫ + ⟪T u, D²P(u)(w, v)⟫`, and the last term is symmetric in
`v, w` (`ContDiffAt.isSymmSndFDerivAt`), so the bracket condition says exactly that `Dα(u)` is
symmetric. If `Dσ = −α`, then `σ` is `C²` on `U` (`contDiffOn_succ_iff_fderiv_of_isOpen`), and
`Dα = −D²σ` is symmetric. Conversely, if `Dα` is symmetric, Mathlib's Poincaré lemma
`Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric` gives `f` with `Df = α` on `U`; take
`σ = −f`.

**Checks.**
- `P(u) = (u₁, u₂, 0)`, `T(u) = (u₁, u₂, 1)/√(1 + ‖u‖²)` (the rays through `(0, 0, −1)`): the
  bracket is `0`, and `σ(u) = 1 − √(1 + ‖u‖²)` gives the sphere of radius `1` about `(0, 0, −1)`.
- `P` the same, `T(u) = (−u₂, u₁, 1)/√(1 + ‖u‖²)`: the bracket
  `⟪∂₁T, ∂₂P⟫ − ⟪∂₂T, ∂₁P⟫` is `(‖u‖² + 2)/(1 + ‖u‖²)^{3/2}`, equal to `2` at `u = 0`, so this
  twisted family has no wavefront.
- With one parameter (`F = ℝ`) every family is normal: the bracket condition holds automatically,
  both sides being `v w ⟪DT(u) 1, DP(u) 1⟫`.

*Needs:* Mathlib `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric`,
`ContDiffAt.isSymmSndFDerivAt`, `contDiffOn_succ_iff_fderiv_of_isOpen`.

### 2.2 The theorem of Malus and Dupin

Prove `exists_wavefront_of_refraction`: on an open `U`, let `P`, `T`, `σ` be differentiable,
`‖T‖ = 1`, and `P + σ T` a wavefront of the lines `P + s T` (in index `n₁`). Let `s₀` be
differentiable with `G(X u) = 0` for `X = P + s₀ T`, `G` differentiable at each `X u`, and let `T′`
be differentiable with `‖T′‖ = 1` and `n₂ T′ − n₁ T` a multiple of `∇G(X)` at each `u`, where
`n₂ ≠ 0`. Then for `σ′ = −(n₁/n₂)(s₀ − σ)`, the surface `X + σ′ T′` is a wavefront of the lines
`X + s T′`, and `n₁ (s₀ − σ) + n₂ σ′` is constant (it is `0`): every ray takes the same optical
length from the old wavefront to the new one.

Marle, Propositions 4.1–4.2 and Theorem 6.1; Southall §§42–43, pp. 39–40. (Proved here.)

Route. As in 2.1, `⟪T, DT v⟫ = 0` and `⟪T′, DT′ v⟫ = 0`, and the wavefront hypothesis gives
`⟪T, DP v⟫ = −Dσ v`. Hence `⟪T, DX v⟫ = Ds₀ v − Dσ v`. Differentiating `G ∘ X = 0` on the open
set `U` gives `⟪∇G(X), DX v⟫ = 0`, so the vector Snell law gives
`n₂ ⟪T′, DX v⟫ = n₁ ⟪T, DX v⟫ = n₁ (Ds₀ − Dσ) v`. Therefore
`⟪T′, D(X + σ′ T′) v⟫ = ⟪T′, DX v⟫ + Dσ′ v = (n₁/n₂)(Ds₀ − Dσ) v − (n₁/n₂)(Ds₀ − Dσ) v = 0`.

**Checks.**
- Reflection of the rays through a point `A` in the ellipse with foci `A` and `B` (the Check of
  3.1): the incident wavefronts are spheres about `A`, the reflected ones spheres about `B`.
- The sign matters: replacing `σ′` by `+(n₁/n₂)(s₀ − σ)` destroys orthogonality whenever
  `n₁ ≠ 0` and `Ds₀ ≠ Dσ`.

*Needs:* Mathlib `gradient`, the chain rule for `fderiv`.

### Examples

- A plane wave (`F` the orthogonal complement of a unit vector `d`, `P(u) = u`, `T = d`, `σ = 0`)
  is a normal congruence; by 2.2 it stays normal after any number of refractions and
  reflections, each new wavefront at a constant optical distance from the last.
- In 2.1 with `F` of dimension `2` and `E` of dimension `3`, the bracket condition is the single
  equation `⟪∂₁T, ∂₂P⟫ = ⟪∂₂T, ∂₁P⟫` of Marle's Proposition 5.1.

### Dependencies

2.1 and 2.2 need Mathlib only.

## Layer 3: stigmatic interfaces

### 3.1 Cartesian ovals

Prove `exists_const_iff_stigmatic`: let `U` be open and preconnected, `X` differentiable on `U`,
`ψ` differentiable at each `X u`, `X u ≠ B`, and `n₁, n₂, ε` real. Then
`n₁ ψ(X u) + ε n₂ ‖X u − B‖` is constant on `U` exactly when
`⟪n₂ ε (B − X u)/‖B − X u‖ − n₁ ∇ψ(X u), DX(u) v⟫ = 0` for all `u ∈ U`, `v ∈ F`.

With `ψ(x) = ‖x − A‖` (rays from a point `A`, `T = ∇ψ`) or `ψ(x) = ⟪x, d⟫` (a parallel beam of
direction `d`) and `ε = 1`, where each `DX(u)` maps `F` onto the tangent hyperplane of the
surface, the right side says that at every point of the surface the refracted direction
`T′ = (B − X)/‖B − X‖` satisfies the vector Snell law: all rays are refracted to `B`. With
`ε = −1` they diverge as if from `B`. The surfaces are the Cartesian ovals; Forbes's remarks on
Maxwell's oval curves (Scientific Papers I, pp. 2–3) state that `m r + n r′` constant is the
condition for light from one focus to be refracted to the other. (Proved here.)

Route. Let `f(u) = n₁ ψ(X u) + ε n₂ ‖X u − B‖`. By the chain rule and the derivative
`⟪(y − B)/‖y − B‖, ·⟫` of `‖· − B‖` off `B`,
`Df(u) v = −⟪n₂ ε (B − X u)/‖B − X u‖ − n₁ ∇ψ(X u), DX(u) v⟫`. If `f` is constant on the open
set `U`, `Df = 0` there. Conversely, if `Df = 0` on the open preconnected `U`, `f` is constant
(Mathlib `IsOpen.exists_is_const_of_fderiv_eq_zero`).

**Checks.**
- Ellipse mirror (`n₁ = n₂ = 1`, `ε = 1`, `ψ = ‖· − A‖`): `x²/4 + y²/3 = 1`, foci
  `A = (−1, 0)`, `B = (1, 0)`. At `X = (1, 3/2)`, `‖X − A‖ + ‖X − B‖ = 5/2 + 3/2 = 4`,
  `T = (4/5, 3/5)`, `T′ = (0, −1)`, and `⟪T′ − T, (2, −1)⟫ = 0` for the tangent `(2, −1)`.
- Descartes' lens (`n₁ = 1`, `n₂ = 2`, `ψ(x) = x₁`, `B = 0`, `ε = 1`): the oval `x₁ + 2‖x‖ = 2`
  passes through `(2/3, 0)`, `(0, 1)` and `(−2, 0)`, an ellipse with focus `0` and eccentricity
  `1/2`. At `(0, 1)`, `n₂ T′ − n₁ T = 2 (0, −1) − (1, 0) = (−1, −2)`, a multiple of the normal
  `∇(x₁ + 2‖x‖) = (1, 2)`.
- Parabola mirror (`ψ(x) = ⟪x, d⟫`, `n₁ = n₂ = 1`, `ε = 1`): `⟪x, d⟫ + ‖x − B‖` constant, a
  paraboloid with focus `B` and axis `d`.

*Needs:* Mathlib `IsOpen.exists_is_const_of_fderiv_eq_zero`, `gradient`, the derivative of the
norm off `0`.

### 3.2 The aplanatic points of a sphere

Prove `aplanatic_points`: let `R, n, n′ > 0`, `‖e‖ = 1`, `Z = (n′/n) R e`, `Z′ = (n/n′) R e`,
and `‖x‖ = R`. With `T = (x − Z)/‖x − Z‖` and `T′ = (x − Z′)/‖x − Z′‖`:
- `n ‖x − Z‖ = n′ ‖x − Z′‖` (equal optical distances);
- `n′ T′ − n T = ((n′² − n²)/(n ‖x − Z‖)) x` (the vector Snell law at the normal `x`);
- `⟪x − Z, x⟫ > 0` and `⟪x − Z′, x⟫ > 0` exactly when `⟪x, e⟫ < R min(n/n′, n′/n)`;
- `n ‖T′ − ⟪T′, e⟫ e‖ = n′ ‖T − ⟪T, e⟫ e‖` (the sines of the inclinations to the axis are in the
  constant ratio `n′ : n`).

So the rays in the medium of index `n` inside the sphere along the lines through `Z` leave it along
the lines through `Z′`, for every point of the zone `⟪x, e⟫ < R min(n/n′, n′/n)`, where both lines
cross the sphere outwards.

Southall §207, pp. 290–292 (the "aplanatic" pair at `n′r/n` and `nr/n′`; the incidence point on
the greater portion cut off by the tangent cone). (Proved here.)

Route. `n² ‖x − Z‖² = n² R² − 2 n n′ R ⟪x, e⟫ + n′² R²` is symmetric in `n, n′`, which gives the
first clause. With `L = n ‖x − Z‖ = n′ ‖x − Z′‖` and `L > 0` (`x ≠ Z` unless `n = n′`; then at
`x = Z` the second and fourth clauses read `0 = 0`),
`n′ T′ − n T = ((n′² − n²) x − n′² Z′ + n² Z)/L` and `n′² Z′ = n n′ R e = n² Z`. For the third,
`⟪x − Z, x⟫ = R² − (n′/n) R ⟪x, e⟫` and `⟪x − Z′, x⟫ = R² − (n/n′) R ⟪x, e⟫`. For the fourth,
`Z` and `Z′` lie on the axis, so the components of `T`, `T′` orthogonal to `e` are those of `x`
divided by `‖x − Z‖` and `‖x − Z′‖`, and `n/‖x − Z′‖ = n′/‖x − Z‖` by the first clause.

**Checks.** `R = 1`, `n = 2`, `n′ = 1`, `e = (1, 0)`, so `Z = (1/2, 0)`, `Z′ = (2, 0)`:
- `x = (0, 1)`: `n ‖x − Z‖ = √5 = n′ ‖x − Z′‖`, `n′ T′ − n T = (0, −3)/√5 = (−3/√5) x`, both inner
  products equal `1` and `⟪x, e⟫ = 0 < 1/2`, and both sides of the sine relation are `2/√5`.
- `x = (1, 0)`: `⟪x − Z′, x⟫ = −1`, outside the zone (`⟪x, e⟫ = 1`); the identities still hold
  with multiplier `−3`. `x = (3/5, 4/5)` is also outside the zone (`3/5 ≥ 1/2`).
- `n = n′`: `Z = Z′ = R e` lies on the sphere and the refraction is trivial.

*Needs:* Mathlib inner product algebra only.

### Examples

- The oil-immersion front lens: glass of index `n = 3/2` inside, air `n′ = 1` outside. An object
  at distance `2R/3` from the centre has a sharp virtual image at distance `3R/2`, over the zone
  `⟪x, e⟫ < 2R/3`.
- By 2.2 applied to the rays from `A` in 3.1, the refracted wavefronts near the image are the
  spheres about `B`, at constant optical distance from the spheres about `A`.

### Dependencies

3.1 and 3.2 need Mathlib only.

## Layer 4: gradient-index instruments

### 4.1 Spherically symmetric media

Prove `radial_bouguer_and_planar`: let `n(y) = N(‖y‖²)` with `N` of class `C¹` on an open
`V ⊆ ℝ`, and let `x` be `C¹` with `‖x t‖² ∈ V`, `n(x t) > 0` and `IsRayOn n (Icc a b) x`. With
`p = (n(x)/‖x′‖) x′`, `‖x‖² ‖p‖² − ⟪x, p⟫²` is constant on `[a, b]`, and every `x t`, `t ∈ [a, b]`,
lies in the span of `x a` and `x′ a`.

In the plane of the ray `‖x‖² ‖p‖² − ⟪x, p⟫² = (r n sin α)²`, with `α` the angle between the ray
and the radius. Maxwell 1854, Lemma I (Scientific Papers I, pp. 76–77); Tyc et al., §2.1, eq. (1).
(Proved here.)

Route. Inside the open set where `‖y‖² ∈ V`, `∇n(y) = 2 N′(‖y‖²) y`, so on `[a, b]`,
`x′ = λ p` and `p′ = μ x` with `λ = ‖x′‖/n(x) > 0` and `μ = 2 ‖x′‖ N′(‖x‖²)`, both continuous.
The derivative of `‖x‖² ‖p‖² − ⟪x, p⟫²` is
`2λ⟪x, p⟫‖p‖² + 2μ‖x‖²⟪x, p⟫ − 2⟪x, p⟫(λ‖p‖² + μ‖x‖²) = 0` within `[a, b]`
(`constant_of_derivWithin_zero`). For the plane, let `π` be the orthogonal projection onto the
orthogonal complement of the finite-dimensional span `W` of `x a` and `x′ a`
(`Submodule.starProjection`). `f = (π x, π p)` has `f′ = (λ π p, μ π x)` within `[a, b]`, so
`‖f′‖ ≤ K ‖f‖` with `K` a bound for `|λ|, |μ|` on `[a, b]`, and `f(a) = 0`; Gronwall's inequality
(`norm_le_gronwallBound_of_norm_deriv_right_le`, `δ = ε = 0`) gives `f = 0`.

**Checks.**
- For `n = 1` the rays are lines, `p = u` is their unit direction, and the invariant
  `‖x‖² − ⟪x, u⟫²` is the squared distance from the centre to the line.
- On the unit circle, a ray of the fish-eye with `n₀ = 2`, `a = 1` (4.3), `p = x′` is orthogonal
  to `x` and the invariant is `1 · 1 − 0 = 1`, the value `r n sin α` with `r = n = sin α = 1`.

*Needs:* Mathlib `constant_of_derivWithin_zero`, `norm_le_gronwallBound_of_norm_deriv_right_le`,
`Submodule.starProjection`.

### 4.2 The Luneburg lens

Prove `luneburg_focus`: let `R > 0`, `‖p‖ = R`, `‖d‖ = 1`, `⟪p, d⟫ < 0`, and
`x(τ) = cos(τ/R) p + R sin(τ/R) d`. Then `‖x τ‖ < R` for `0 < τ < πR/2`, `x(πR/2) = R d`, and
`IsRayOn (luneburgIndex R) (Ioo 0 (π R/2)) x`. Moreover, if `y` is `C¹` with `y 0 = p`,
`y′(0) = d`, and on `(0, T)` `‖y‖ < R`, `‖y′‖ = luneburgIndex R (y)` and `y` is a ray, then
`T ≤ πR/2` and `y = x` on `[0, T]`.

So the parallel beam of direction `d`, entering where `⟪p, d⟫ < 0`, meets the surface again only
at `R d`. Tyc et al., §5, eq. (21) (`R = 1`; the rays are ellipses centred at `0`).
(Proved here.)

Route. `‖x τ‖² = R² + R sin(2τ/R) ⟪p, d⟫`, less than `R²` for `0 < τ < πR/2`. Inside the ball,
`n² = 2 − ‖y‖²/R² ≥ 1` and `∇n = −y/(R² n)`. From the formulas,
`‖x′‖² = 1 − sin(2τ/R) ⟪p, d⟫/R = n(x)²`, so `p = x′`, and `x″ = −x/R² = ‖x′‖ ∇n(x)`. For
uniqueness, on `(0, T)` the ray condition with `‖y′‖ = n(y) > 0` says `y″ = −y/R²`. `z = y − x`
has `z(0) = z′(0) = 0` and `z″ = −z/R²` on `(0, T)`, so `‖z‖²/R² + ‖z′‖²` is continuous on
`[0, T]` with derivative `0` on `(0, T)`, hence `0` (mean value theorem,
`exists_hasDerivAt_eq_slope`). If `T > πR/2`, then `‖y(πR/2)‖ = ‖R d‖ = R` contradicts
`‖y‖ < R`.

**Checks.**
- `R = 1`, `p = (−1, 0)`, `d = (3/5, 4/5)`: `‖x τ‖² = 1 − (3/5) sin 2τ`,
  `‖x′ τ‖² = 1 + (3/5) sin 2τ = 2 − ‖x τ‖²`, and `x(π/2) = (3/5, 4/5) = d`.
- `p = (0, 1)`, `d = (0, −1)`: the ray through the centre, `‖x τ‖² = 1 − sin 2τ`, ends at
  `(0, −1)`.
- `⟪p, d⟫ = 0` is excluded: then `‖x τ‖ = R` and the curve stays on the surface.

*Needs:* Mathlib `exists_hasDerivAt_eq_slope`.

### 4.3 The rays of Maxwell's fish-eye

Prove `fishEye_isRayOn`: let `a > 0` and let `(p, p₀)`, `(v, v₀)` be orthonormal in `E × ℝ`
(`‖p‖² + p₀² = ‖v‖² + v₀² = 1`, `⟪p, v⟫ + p₀ v₀ = 0`). With `h(s) = cos s p₀ + sin s v₀` and
`γ(s) = (a/(1 − h s)) (cos s p + sin s v)`:
- `IsRayOn (fishEyeIndex n₀ a) {s | h s < 1} γ`, and `n(γ s) ‖γ′ s‖ = n₀ a/2` where `h s < 1`;
- `γ π = −(a²/‖γ 0‖²) γ 0`;
- if `h < 1` on `[0, π]`, the optical length of `γ` over `[0, π]` is `π n₀ a/2`.

`γ` is the stereographic projection, from the pole `(0, 1)` of the sphere of radius `1` in
`E × ℝ` scaled by `a`, of the great circle `cos s (p, p₀) + sin s (v, v₀)`; `h s < 1` says the
circle is away from the pole. Maxwell 1854, statements (1)–(2) (Scientific Papers I, pp. 76–79);
Tyc et al., §5, eq. (20) (`n₀ = 2`, `a = 1`). (Proved here.)

Route. Write `Y = cos s p + sin s v`. Orthonormality gives `‖Y‖² = 1 − h²`, `⟪Y, Y′⟫ = −h h′`,
`‖Y′‖² = 1 − h′²`, `Y″ = −Y`, `h″ = −h`. Then `‖γ‖² = a²(1 + h)/(1 − h)`, so
`n(γ) = n₀ (1 − h)/2`; `γ′ = a (Y′(1 − h) + h′ Y)/(1 − h)²` with
`‖Y′(1 − h) + h′ Y‖ = 1 − h`, so `‖γ′‖ = a/(1 − h)` and `n(γ) ‖γ′‖ = n₀ a/2`. The optical
direction vector is `(n₀/2)(Y′(1 − h) + h′ Y)`, with derivative `−(n₀/2) Y`. Since
`∇n(y) = −2 n₀ a² y/(a² + ‖y‖²)²` and `a² + ‖γ‖² = 2a²/(1 − h)`,
`‖γ′‖ ∇n(γ) = −(n₀/2) Y` as well. At `s = π`, `γ π = −a p/(1 + p₀)` and
`γ 0 = a p/(1 − p₀)` with `‖γ 0‖² = a²(1 + p₀)/(1 − p₀)`; if `p = 0` both sides are `0`. The
length follows from the constant speed.

**Checks.**
- `a = 1`, `n₀ = 2`, `p = (1, 0)`, `v = (0, 1)`, `p₀ = v₀ = 0`: `γ` is the unit circle, `n = 1` on
  it, `n ‖γ′‖ = 1`, `γ π = (−1, 0) = −γ 0`, and the optical length over `[0, π]` is `π`.
- `p = (1, 0)`, `p₀ = 0`, `v = 0`, `v₀ = 1`: `γ(s) = (cos s/(1 − sin s), 0)`, the ray through the
  centre, which leaves to infinity at `s = π/2`; the formula `γ π = (−1, 0)` still holds, but `γ`
  is not a ray across `s = π/2`.

*Needs:* Mathlib derivative rules only.

### 4.4 Maxwell's fish-eye images perfectly

Prove `fishEye_perfect_imaging`: let `n₀, a > 0` and `L = π n₀ a/2`. If `y` satisfies
`IsRayOn (fishEyeIndex n₀ a) (Icc 0 L) y` and `n(y σ) ‖y′ σ‖ = 1` for `σ ∈ [0, L]`, then
`y L = −(a²/‖y 0‖²) y 0`.

Maxwell 1854, statement (2) and the conjugate point at distance `a²/OA` on the opposite side
(Scientific Papers I, pp. 76–79). (Proved here.)

Route. Let `x₀ = y 0`, `w = y′(0)`, `q = ‖x₀‖² + a²`, and
`p = (2a/q) x₀`, `p₀ = (‖x₀‖² − a²)/q`, `v = (n₀ a/2)((2a/q) w − (4a⟪x₀, w⟫/q²) x₀)`,
`v₀ = (n₀ a/2)(4a² ⟪x₀, w⟫/q²)`. Using `n(x₀) ‖w‖ = 1`, `(p, p₀)` and `(v, v₀)` are orthonormal,
and the curve `γ` of 4.3 has `γ 0 = x₀` and `γ′(0) = (n₀ a/2) w`; so `η(σ) = γ(2σ/(n₀ a))` has
`η 0 = y 0`, `η′(0) = y′(0)` and optical speed `1`. With the optical-length parameter a ray is a
solution of the first-order system `y′ = P/n(y)²`, `P′ = ∇n(y)/n(y)` for `P = n(y)² y′`, whose
field is smooth on `E × E` because `n > 0`. Let `s* ∈ (0, 2π)` be the parameter where the great
circle of 4.3 meets the pole, if it does, and `σ* = s* n₀ a/2` (`σ* = ∞` if it does not). On
every `[0, σ₁]` with `σ₁ ≤ L` and `σ₁ < σ*` the two solutions `(y, P)` and `(η, n(η)² η′)` stay
in the compact union of their images, on which the field is Lipschitz
(`ContDiff.locallyLipschitz`, `LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`), so they agree
(`ODE_solution_unique_of_mem_Icc_right`). If `σ* ≤ L`, then `‖y σ‖ = ‖η σ‖`, and
`‖γ‖² = a²(1 + h)/(1 − h)` tends to infinity as `σ → σ*`, against the boundedness of the
continuous `y` on `[0, σ*]`. Hence `h < 1` on `[0, π]`, `y = η` on `[0, L]`, and
`y L = γ π = −(a²/‖x₀‖²) x₀` by 4.3. At `x₀ = 0` the great circle passes through the pole at
`s = π`, so no such `y` exists.

**Checks.** `a = 1`, `n₀ = 2`, `x₀ = (1/2, 0)`, `w = (0, 5/8)` (`n(x₀) = 8/5`): `q = 5/4`,
`(p, p₀) = ((4/5, 0), −3/5)`, `(v, v₀) = ((0, 1), 0)`, and
`γ(s) = (cos s (4/5, 0) + sin s (0, 1))/(1 + (3/5) cos s)`, the circle of centre `(−3/4, 0)` and
radius `5/4`. Here `h ≤ 3/5`, `γ 0 = (1/2, 0)`, and `γ π = (−2, 0) = −x₀/‖x₀‖²`.

*Needs:* 4.3; Mathlib `ODE_solution_unique_of_mem_Icc_right`, `ContDiff.locallyLipschitz`,
`LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`.

### 4.5 The conjugation preserves optical length

Prove `opticalLength_fishEye_comp_conj`: let `a ≠ 0` and let `x` be differentiable with
`x t ≠ 0` at every `t` between `t₀` and `t₁`. Then the optical length in the fish-eye of
`t ↦ −(a²/‖x t‖²) x t` over `[t₀, t₁]` equals that of `x`.

This is Maxwell's theorem on equal optical lengths of conjugate curves, for the fish-eye.
(Proved here.)

Route. For `y ≠ 0` and `f(y) = −(a²/‖y‖²) y`,
`Df(y) v = −(a²/‖y‖²)(v − 2 ⟪y, v⟫ y/‖y‖²)`, a multiple of a reflection, so
`‖Df(y) v‖ = (a²/‖y‖²) ‖v‖`; and `n(f y) = n₀ ‖y‖²/(‖y‖² + a²)`. So
`n(f y) ‖Df(y) v‖ = n₀ a² ‖v‖/(a² + ‖y‖²) = n(y) ‖v‖`. The two integrands agree between `t₀` and
`t₁` (`intervalIntegral.integral_congr`).

**Checks.** `a = 1`, `n₀ = 2`, `y = (1, 2)`, `v = (3, −1)`: both sides equal `√10/3`. For `a = 0`
the statement fails: the conjugation is `0` and Lean's `x/0 = 0` makes `n ≡ n₀`.

*Needs:* Mathlib `intervalIntegral.integral_congr`.

### Examples

- With `n₀ = 2`, `a = 1` (Tyc's normalisation) every ray from `(1/2, 0)` except the one leaving
  along the positive first axis passes through `(−2, 0)` after optical length `π`; that one
  reaches infinity after optical length `π − 2 arctan(1/2) < π`. The unit circle is a ray through
  every pair of antipodal points of it.
- By 4.1, every ray of the fish-eye, and every ray of the Luneburg lens while it stays inside the
  open ball of radius `R`, is plane; 4.2 and 4.3 give these rays explicitly.

### Dependencies

4.1, 4.2, 4.3 and 4.5 need Mathlib only; 4.4 needs 4.3.

## Scope and ownership

Owned here: the parametrization-free ray equation of a Hilbert-space index and its derivation
from Fermat's principle (1.1), the eikonal (1.2), the criterion for normal congruences (2.1), the
theorem of Malus and Dupin for refraction and reflection at an arbitrary surface (2.2),
stigmatic interfaces and Cartesian ovals (3.1), the aplanatic points of the sphere (3.2), and the
instruments of Layer 4.

Used rather than restated: ClassicalCalculusOfVariations 1.3, the Euler–Lagrange equation for
weak local minima, with its `actionIntegral` and `IsWeakLocalMin` copied verbatim. The
conformality of the stereographic projection is in pinned Tau Ceti
(`TauCeti.inner_mfderiv_stereographic'_symm`, conformal factor `(4/(‖y‖² + 4))²`, the square of
the fish-eye index with `n₀ = 1`, `a = 2`, for `EuclideanSpace ℝ (Fin n)`); it is not restated,
and 4.3, stated on a Hilbert space, computes with the projection formula directly.

Not treated: Maxwell's general theorem on absolute instruments (Maxwell 1858; equal optical
lengths of conjugate curves for every perfect instrument), Carathéodory's theorem that a perfect
image of a region between homogeneous media is a similarity, the incompatibility of Herschel's
and Abbe's conditions, Huygens' principle and the contact geometry of wavefronts, caustics, and the
paraxial theory of lenses. The viscosity eikonal `‖∇u‖ = 1` of HamiltonJacobiAndConservationLaws
§4.7 is a different object (distance functions, not smooth wavefronts).

Prior formalisations. Snell's law at a plane interface as the stationarity condition of the
optical length (Fermat's principle), in both directions, is proved in the public Lean development
following-the-light (`Refraction.snell_of_fermat`, `Refraction.fermat_of_snell`,
`toolkits/Refraction.lean`); it is not a target here, and no route uses it. The same file
states the vector Snell law used in 2.2 with crossing conditions added (`Refraction.IsRefraction`)
and proves the constancy of `n sin θ` along rays of a stratified index
(`Refraction.ray_eq_tang_const`), the planar-layer analogue of 4.1. The focal properties
of conics, kept here only as Checks of 3.1, are proved in atlas-lean
(`EuclideanGeometry.ellipse_reflection_property`), in DeepMind's formal-papers (PaperLib,
`Dynamics.ellipseBilliardMap_focus_pos`) and in its 2023 collection
(`parabola_reflective_property`, `ellipse_reflective_property`). Refracting ovals for a negative
index are treated in the 2026 collection of formal-papers (arXiv:2603.10483). Tau Ceti's main
branch, not the pinned commit, has
`TauCeti.Manifold.hessian_mgradient_eq_zero_of_eventually_norm_sq_eq_const`, the constant-index
case of the Hessian identity in the route of 1.2, on Riemannian manifolds.

## Exact supplier contracts

### From Mathlib

- `gradient`, `InnerProductSpace.toDual`, `contDiffAt_norm`, `ContDiffAt.isSymmSndFDerivAt`,
  `contDiffOn_succ_iff_fderiv_of_isOpen` (1.1, 1.2, 2.1).
- `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric` (a closed `1`-form `ω` on an open convex
  set, `DifferentiableOn` with symmetric `fderiv ℝ ω a`, has a primitive `f` with
  `HasFDerivAt f (ω a) a`) (2.1).
- `IsOpen.exists_is_const_of_fderiv_eq_zero` (3.1).
- `intervalIntegral.integral_congr`, `intervalIntegral.integral_eq_sub_of_hasDerivAt` (1.2, 4.3,
  4.5).
- `constant_of_derivWithin_zero`, `norm_le_gronwallBound_of_norm_deriv_right_le`,
  `Submodule.starProjection` (4.1); `exists_hasDerivAt_eq_slope` (4.2).
- `ODE_solution_unique_of_mem_Icc_right`, `ContDiff.locallyLipschitz`,
  `LocallyLipschitzOn.exists_lipschitzOnWith_of_compact` (4.4).

### From Tau Ceti

- None of the statements or routes uses Tau Ceti.

### From TauCetiRoadmap.ClassicalCalculusOfVariations

- Conventions: `actionIntegral` and `IsWeakLocalMin`, copied verbatim, for `E` a real normed
  space.
- 1.3 `isExtremal_of_isWeakLocalMin`: if `L` is `C¹` on an open `U ⊆ ℝ × E × E` containing the
  jets `(t, y t, y′ t)`, `t ∈ [a, b]`, `y` is `C¹` and `IsWeakLocalMin L a b y`, then `y` is an
  extremal and, for `t ∈ (a, b)`, `s ↦ partialZ L s (y s) (y′ s)` has derivative
  `partialY L t (y t) (y′ t)` at `t` (used in 1.1).

## References

- C.-M. Marle, *A direct proof of Malus' theorem using the symplectic structure of the set of
  oriented straight lines*, arXiv:1409.0381v1 (2014): Definition 1.2, Propositions 4.1, 4.2, 5.1,
  Theorem 6.1.
- J. P. C. Southall, *The Principles and Methods of Geometrical Optics*, Macmillan, New York,
  1910: Art. 13, §§42–43, pp. 39–40 (the law of Malus); §§206–207, pp. 288–292 (Young's
  construction, the aplanatic points of a sphere).
- J. C. Maxwell, *On the description of oval curves, and those having a plurality of foci*, with
  remarks by J. D. Forbes, Proc. R. Soc. Edinburgh 2 (1846); Scientific Papers vol. I, pp. 1–3.
- J. C. Maxwell, solution of problem 2, Cambridge and Dublin Math. J. 8 (1854), p. 188;
  The Scientific Papers of James Clerk Maxwell, vol. I, Cambridge, 1890, pp. 76–79 (the fish-eye,
  Lemma I).
- J. C. Maxwell, *On the general laws of optical instruments*, Quart. J. Pure Appl. Math. 2
  (1858); Scientific Papers vol. I, pp. 271–285.
- T. Tyc, L. Herzánová, M. Šarbort, K. Bering, *Absolute instruments and perfect imaging in
  geometrical optics*, New J. Phys. 13 (2011), 115004, arXiv:1107.2524v1: §2.1, eq. (1); §5,
  eqs. (20), (21).
