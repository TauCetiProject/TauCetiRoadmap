# Roadmap: ellipsoidal figures of equilibrium

**Summary.** A homogeneous mass of incompressible fluid, held together by its own Newtonian
gravity and rotating rigidly about a fixed axis, can take the shape of an ellipsoid. This
roadmap proves the classical theory of these figures from the potential of a solid ellipsoid. The
ellipsoid `E` has semi-axes `a₀, a₁, a₂ > 0` along the coordinate axes of `ℝ³`, unit density,
and rotation about the third axis; the rotation enters through one real number `w`, which stands
for `Ω²/(πGρ)`. The headline theorems are these.

- *The potential inside a homogeneous ellipsoid is quadratic.* At every point `x` of the closed
  solid ellipsoid, `∫_E dy/(4π‖x − y‖) = (I − A₀x₀² − A₁x₁² − A₂x₂²)/4`. The index symbols `Aᵢ`
  and the constant `I` are Carlson's symmetric elliptic integrals `R_D` and `R_F` of the squared
  semi-axes; the index symbols sum to `2`. Newton's theorem follows: a shell between two
  concentric ellipsoids, similar and similarly placed, has constant potential in its cavity.
- *Maclaurin's spheroids.* An oblate spheroid of meridional eccentricity `0 < e < 1` is a figure of
  equilibrium for exactly one rotation, `w = 2√(1 − e²)(3 − 2e²) arcsin e / e³ − 6(1 − e²)/e²`.
  This function of `e` increases strictly up to one eccentricity `e₀` and decreases strictly after
  it; `e₀` lies in `(0.92995, 0.92996)` and the largest value of `w` in `(0.44933, 0.44934)`.
- *Jacobi's ellipsoids.* An ellipsoid with `a₀ ≠ a₁` is a figure of equilibrium exactly when
  Jacobi's integral `∫₀^∞ u (a₀²a₁² − a₂²(a₀² + a₁² + u)) Δ(u)⁻³ du` vanishes, where
  `Δ(u)² = (a₀² + u)(a₁² + u)(a₂² + u)`, and then `w > 0`. For all `a₀, a₁ > 0` exactly one
  `a₂ > 0` makes it vanish, and that `a₂` is below `a₀a₁/√(a₀² + a₁²)`.
- *The bifurcation.* On the Maclaurin spheroids Jacobi's integral vanishes at exactly one
  eccentricity `e_b`, the root in `(0, 1)` of `arcsin e = e√(1 − e²)(3 + 10e²)/(3 + 8e² − 8e⁴)`,
  and `0.81267 < e_b < 0.81268`. Jacobi's ellipsoids with `a₁` close to `a₀` are close to the
  spheroid of eccentricity `e_b`: the triaxial family branches off the Maclaurin family there.

The roadmap runs on EllipticIntegrals: its Carlson integrals `R_F` and `R_D` (Convention 4,
pinned in Tau Ceti) define the index symbols, and its symmetry, homogeneity and elementary
evaluation of `R_C` (Milestone 6) give the spheroidal formulas and Newton's theorem. The Newtonian kernel is
Tau Ceti's; Mathlib supplies polar coordinates, Gaussian integrals and the calculus.

Layer 1 computes the potential of a homogeneous ellipsoid. Layer 2 states the equilibrium
condition and treats the spheroids of Maclaurin. Layer 3 treats Jacobi's ellipsoids and the
bifurcation; it uses Layers 1 and 2.

## Conventions

- `E³ = EuclideanSpace ℝ (Fin 3)` with coordinates `x 0, x 1, x 2`, written `x₀, x₁, x₂`.
  Semi-axes are `a : Fin 3 → ℝ`; every theorem about a general `a` assumes `0 < a i` for all
  `i`. Indices of `Fin 3` are added modulo `3`. `![R, R, c]` is the vector of semi-axes
  `(R, R, c)`.
- `solidEllipsoid a` is `{x | ∑ xᵢ²/aᵢ² ≤ 1}` and `ellipsoidSurface a` is `{x | ∑ xᵢ²/aᵢ² = 1}`;
  `t • a` is `(t a₀, t a₁, t a₂)`.
- The Newtonian kernel is Tau Ceti's `TauCeti.newtonianKernel 3`, which is `x ↦ 1/(4π‖x‖)`
  (`TauCeti.newtonianKernel_three`). `ellipsoidPotential a x` is `∫_E G(x − y) dy` over
  `solidEllipsoid a` with Lebesgue measure: the potential `U` of unit density, with `ΔU = −1`
  inside. The physical potential of density `ρ` is `Φ = −4πGρU`.
- `Δ(u) = √((a₀² + u)(a₁² + u)(a₂² + u))` for `u ≥ 0`. The index symbols and the constant of the
  interior potential are
  `indexSymbol a i = (2/3) a₀a₁a₂ Re R_D(a²ᵢ₊₁, a²ᵢ₊₂, aᵢ²)` and
  `potentialConstant a = 2 a₀a₁a₂ Re R_F(a₀², a₁², a₂²)`, written `Aᵢ` and `I`, with Tau Ceti's
  `Complex.carlsonRD` and `Complex.carlsonRF` at real arguments. Since `R_D(x, y, z)` is
  `(3/2) ∫₀^∞ (t + x)^(−1/2) (t + y)^(−1/2) (t + z)^(−3/2) dt` and `R_F(x, y, z)` is
  `(1/2) ∫₀^∞ (t + x)^(−1/2) (t + y)^(−1/2) (t + z)^(−1/2) dt`, with integrands that are real
  and positive at positive arguments,
  `Aᵢ = a₀a₁a₂ ∫₀^∞ du / ((aᵢ² + u) Δ(u))` and `I = a₀a₁a₂ ∫₀^∞ du / Δ(u)`.
  These are Lamb's `α₀, β₀, γ₀` and `χ₀` and Yoshida's `Aⱼ` and `A`.
- Rotation is about the `x₂`-axis. `IsRotatingEquilibrium a w` says that
  `4U(x) + (w/2)(x₀² + x₁²)` is constant on `ellipsoidSurface a`. In a frame rotating with
  angular velocity `Ω`, Euler's equations for the homogeneous fluid give
  `p/ρ = −Φ + Ω²(x₀² + x₁²)/2 + const`, which is `πGρ(4U + (w/2)(x₀² + x₁²)) + const` for
  `w = Ω²/(πGρ)`; the condition says that the free surface `p = 0` is the boundary. Only
  `w ≥ 0` is physical; the definition admits every real `w`.
- The spheroid of eccentricity `e` is `![R, R, R√(1 − e²)]` with `R > 0`; for `0 < e < 1` it is
  oblate. `maclaurinW e = 2√(1 − e²)(3 − 2e²) arcsin e / e³ − 6(1 − e²)/e²`; statements use it
  only for `0 < e < 1`.
- `jacobiDefect a = ∫₀^∞ u (a₀²a₁² − a₂²(a₀² + a₁² + u)) / Δ(u)³ du`, Lamb's integral (4) of Art.
  349. The integrand is continuous on `[0, ∞)` and `O(u^(−5/2))` at infinity, so it is integrable.
- `bifurcationEccentricity` is the infimum of the set of `e ∈ (0, 1)` with
  `jacobiDefect ![1, 1, √(1 − e²)] = 0`; 3.3 shows that this set is one point.

## Layer 1: the potential of a homogeneous ellipsoid

### 1.1 The index symbols

For `0 < aᵢ`,

```text
A₀ + A₁ + A₂ = 2                         (sum_indexSymbol)
a₀² A₀ + a₁² A₁ + a₂² A₂ = I             (sum_sq_mul_indexSymbol)
```

(DLMF 19.21.8 and 19.21.9, in the normalisation of the index symbols. Lamb, Art. 347, writes
the potential with `χ₀`, Yoshida (8) with `A = ∑ aⱼ² Aⱼ`.)

Route (proved here). By `Complex.carlsonRD_eq_integral` and `Complex.carlsonRF_def`, and
`Complex.ofReal_cpow` with `integral_complex_ofReal` at positive arguments, `Aᵢ` and `I` are
the real integrals of Conventions. On `(0, ∞)`, `Δ′(u)/Δ(u) = (1/2) ∑ 1/(aᵢ² + u)`. Hence
`∑ Aᵢ = a₀a₁a₂ ∫₀^∞ 2Δ′/Δ² du = a₀a₁a₂ [−2/Δ]₀^∞ = 2a₀a₁a₂/Δ(0) = 2`
(`integral_Ioi_of_hasDerivAt_of_tendsto`, with `Δ(0) = a₀a₁a₂` and `1/Δ → 0`). Next
`∑ aᵢ²/(aᵢ² + u) = 3 − u ∑ 1/(aᵢ² + u) = 3 − 2uΔ′/Δ`, and integration by parts
(`integral_Ioi_mul_deriv_eq_deriv_mul`, with `u/Δ(u) → 0` at `0` and at infinity) gives
`∫₀^∞ 2uΔ′/Δ² du = 2 ∫₀^∞ du/Δ`. So `∑ aᵢ²Aᵢ = a₀a₁a₂ (3 − 2) ∫₀^∞ du/Δ = I`.

**Checks.**

- The sphere `a = (r, r, r)`: `R_D(r², r², r²) = r⁻³` and `R_F(r², r², r²) = r⁻¹`
  (`Complex.carlsonRD_self`, `Complex.carlsonRF_self`), so `Aᵢ = 2/3`, `I = 2r²`, and both
  identities hold: `3 · 2/3 = 2`, `3r² · 2/3 = 2r²`.

*Needs:* Tau Ceti `Complex.carlsonRD_eq_integral`, `Complex.carlsonRF_def`; Mathlib
`Complex.ofReal_cpow`, `integral_complex_ofReal`,
`MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`,
`MeasureTheory.integral_Ioi_mul_deriv_eq_deriv_mul`.

### 1.2 The interior potential

For `0 < aᵢ` and every `x ∈ solidEllipsoid a`,

```text
∫_E 1/(4π‖x − y‖) dy = (I − A₀x₀² − A₁x₁² − A₂x₂²) / 4      (ellipsoidPotential_eq)
```

(Lamb, Art. 347, (2) and (4)–(6), p. 602, in astronomical units and with the sign reversed;
Kellogg, Ch. VII, §6, (36), pp. 192–194; Yoshida, (7)–(8).)

Route (proved here). Put `y = x + z` (translation invariance of Lebesgue measure,
`integral_add_right_eq_self`); the integrand is `1_E(x + z)/(4π‖z‖)`. The polar decomposition
`Measure.measurePreserving_homeomorphUnitSphereProd` writes `z = rθ` with `θ` in the unit sphere
`S` and `r > 0`, the measure being `σ ⊗ r² dr`, `σ = volume.toSphere`; by Tonelli the integral is
`∫_S ∫₀^∞ 1_E(x + rθ) r/(4π) dr dσ(θ)`. For fixed `θ` put `α = ∑ θᵢ²/aᵢ² > 0`,
`β = ∑ xᵢθᵢ/aᵢ²` and `γ = 1 − ∑ xᵢ²/aᵢ² ≥ 0`. Then `x + rθ ∈ E` exactly when
`αr² + 2βr − γ ≤ 0`; the roots of this quadratic are `(−β ± √(β² + αγ))/α`, the smaller one
is `≤ 0`, so for `r ≥ 0` the condition is `r ≤ ρ(θ) = (−β + √(β² + αγ))/α`, and the inner integral
is `ρ(θ)²/(8π)`. Volume is invariant under `z ↦ −z` and under each coordinate reflection, and
these commute with the polar decomposition, so `σ` is invariant under the corresponding maps of
`S`. Under `θ ↦ −θ`, `α` and `γ` stay and `β` changes sign, and
`ρ(θ)² + ρ(−θ)² = 2(2β² + αγ)/α²`; hence `∫ ρ² dσ = ∫ (2β²/α² + γ/α) dσ`. In
`β² = ∑ᵢⱼ xᵢxⱼθᵢθⱼ/(aᵢ²aⱼ²)` the terms with `i ≠ j` integrate to `0` against `1/α²`, by the
reflection of the coordinate `θⱼ`. So
`∫_E 1/(4π‖x − y‖) dy = (1/(8π)) (γ J + 2 ∑ xᵢ² Jᵢ / aᵢ⁴)` with `J = ∫ dσ/α` and
`Jᵢ = ∫ θᵢ²/α² dσ`.

It remains to show `J = 2πI` and `Jᵢ = π aᵢ²(I − aᵢ²Aᵢ)`. Let `Q(z) = ∑ zᵢ²/aᵢ²`. In polar
coordinates, `∫ e^(−Q(z)) ‖z‖⁻¹ dz = ∫_S ∫₀^∞ e^(−r²α) r dr dσ = J/2` and
`∫ zᵢ² e^(−Q(z)) ‖z‖⁻¹ dz = ∫_S ∫₀^∞ θᵢ² r³ e^(−r²α) dr dσ = Jᵢ/2`. On the other hand
`‖z‖⁻¹ = π^(−1/2) ∫₀^∞ s^(−1/2) e^(−s‖z‖²) ds` for `z ≠ 0`
(`integral_rpow_mul_exp_neg_mul_rpow` with `Real.Gamma_one_half_eq`); by Tonelli, the product
structure of volume on `E³`
(`EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`,
`MeasureTheory.integral_fintype_prod_eq_prod`) and the one-dimensional integrals
`∫ e^(−bt²) dt = √(π/b)` (`integral_gaussian`) and `∫ t² e^(−bt²) dt = √π/(2b^(3/2))`,
the two integrals are `π ∫₀^∞ s^(−1/2) ∏ⱼ (aⱼ⁻² + s)^(−1/2) ds` and
`(π/2) ∫₀^∞ s^(−1/2) (aᵢ⁻² + s)⁻¹ ∏ⱼ (aⱼ⁻² + s)^(−1/2) ds`. The substitution `s = 1/u`
(`MeasureTheory.integral_comp_rpow_Ioi` with `p = −1`) turns them into
`π a₀a₁a₂ ∫₀^∞ du/Δ(u) = πI` and
`(π/2) aᵢ² a₀a₁a₂ ∫₀^∞ u du/((aᵢ² + u)Δ(u)) = (π/2) aᵢ²(I − aᵢ²Aᵢ)`, using
`u/(aᵢ² + u) = 1 − aᵢ²/(aᵢ² + u)`. Substituting,
`(1/(8π))(2πIγ + 2π ∑ xᵢ²(I − aᵢ²Aᵢ)/aᵢ²) = (I − ∑ Aᵢxᵢ²)/4`, since `γ = 1 − ∑ xᵢ²/aᵢ²`.

**Checks.**

- The unit ball (`Aᵢ = 2/3`, `I = 2`, 1.1): the formula gives `(3 − ‖x‖²)/6`, the potential of
  the uniform ball, `11/24` at `‖x‖ = 1/2`.
- The hypothesis `x ∈ solidEllipsoid a` is needed: at `‖x‖ = 2` the potential of the unit ball
  is its volume `4π/3` times `1/(4π · 2)`, that is `1/6`, while the formula gives `−1/6`.

*Needs:* the integral forms of Conventions (1.1's first step); Tau Ceti
`TauCeti.newtonianKernel_three`; Mathlib `MeasureTheory.integral_add_right_eq_self`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`,
`MeasureTheory.Measure.toSphere`, `MeasureTheory.lintegral_prod`, `integral_gaussian`,
`integral_rpow_mul_exp_neg_mul_rpow`, `Real.Gamma_one_half_eq`,
`EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`,
`MeasureTheory.integral_fintype_prod_eq_prod`, `MeasureTheory.integral_comp_rpow_Ioi`.

### 1.3 Newton's theorem on homoeoids

For `0 < aᵢ`, `t ≥ 1` and every `x ∈ solidEllipsoid a`,

```text
∫_{E(t a) ∖ E(a)} 1/(4π‖x − y‖) dy = (t² − 1) I / 4      (integral_homoeoid)
```

so the shell between the similar ellipsoids `E(a)` and `E(ta)` has constant potential, and exerts
no force, in its cavity. (Kellogg, Ch. I, §9, p. 22, and Ch. VII, §6, p. 193 and Exercise 1, p.
195.)

Route (proved here). `E(a) ⊆ E(ta)` since `xᵢ²/(t²aᵢ²) ≤ xᵢ²/aᵢ²`, so `x ∈ E(ta)` and, the
kernel being locally integrable and `E(ta)` compact, `MeasureTheory.setIntegral_sdiff` writes the
left side as the difference of the potentials of `E(ta)` and `E(a)` at `x`. Apply 1.2 to both.
By `Complex.carlsonRD_ofReal_mul` with `l = t²` (EllipticIntegrals §6.2),
`R_D(t²x, t²y, t²z) = t⁻³ R_D(x, y, z)`, so `Aᵢ(ta) = Aᵢ(a)`; by `Complex.carlsonRF_ofReal_mul`,
`R_F` scales by `t⁻¹`, so `I(ta) = t²I(a)`. The quadratic terms cancel.

**Checks.**

- The unit ball and `t = 2`, at `x = 0`: `∫_{1 ≤ ‖y‖ ≤ 2} dy/(4π‖y‖) = ∫₁² r dr = 3/2`, and
  `(4 − 1) · 2/4 = 3/2`.
- The hypothesis `x ∈ solidEllipsoid a` is needed: for the same shell at `‖x‖ = 3/2` the
  potential is `(1/(4π)) (4π/3)(27/8 − 1)/(3/2) + ∫_{3/2}^2 r dr = 19/36 + 7/8 = 101/72`, not
  `3/2`.

*Needs:* 1.2; Tau Ceti `Complex.carlsonRD_ofReal_mul`, `Complex.carlsonRF_ofReal_mul`,
`TauCeti.locallyIntegrable_newtonianKernel`; Mathlib `MeasureTheory.setIntegral_sdiff`.

### Examples

- For the sphere of radius `r` the homoeoid of 1.3 is the spherical shell, whose constant inner
  potential is `(t² − 1) r²/2`.

### Dependencies

Tau Ceti's Carlson integrals with their integral forms and homogeneity, and its Newtonian kernel;
Mathlib's polar decomposition, Gaussian and Gamma integrals, Tonelli and improper integrals.

## Layer 2: rotating equilibria and Maclaurin's spheroids

### 2.1 The equilibrium conditions

For `0 < aᵢ` and real `w`,

```text
IsRotatingEquilibrium a w ↔
  (A₀ − w/2) a₀² = (A₁ − w/2) a₁²  ∧  (A₁ − w/2) a₁² = A₂ a₂²      (isRotatingEquilibrium_iff)
```

(Lamb, Art. 348, (5), p. 604; Yoshida, (10), with no ring.)

Route (proved here). On `ellipsoidSurface a ⊆ solidEllipsoid a`, 1.2 gives
`4U(x) + (w/2)(x₀² + x₁²) = I − ∑ cᵢxᵢ²` with `c₀ = A₀ − w/2`, `c₁ = A₁ − w/2`, `c₂ = A₂`. If
`cᵢaᵢ² = k` for all `i`, then `∑ cᵢxᵢ² = k ∑ xᵢ²/aᵢ² = k` on the surface. Conversely, at the
surface points `aᵢeᵢ` the value is `I − cᵢaᵢ²`, so equal values force equal `cᵢaᵢ²`.

When the conditions hold, the common value is `k = A₂a₂² > 0` and
`4U + (w/2)(x₀² + x₁²) − (I − k) = k(1 − ∑ xᵢ²/aᵢ²)`, which is positive inside: the pressure
is positive in the interior.

*Needs:* 1.2.

### 2.2 The index symbols of a spheroid

For `R > 0` and `0 < e < 1`, writing `s = √(1 − e²)` and `a = (R, R, Rs)`,

```text
A₀ = A₁ = s arcsin e / e³ − (1 − e²)/e²,   A₂ = 2/e² − 2 s arcsin e / e³,
I = 2R² s arcsin e / e                                                   (indexSymbol_spheroid)
```

(Lamb, Art. 347, (13)–(14), p. 603; Braviner–Ogilvie, (3).)

Route (proved here). `A₀ = A₁` by `Complex.carlsonRD_comm` (EllipticIntegrals §6.2), since `A₀`
uses `R_D(R², R²s², R²)` and `A₁` uses `R_D(R²s², R², R²)`. By `Complex.carlsonRF_comm_left`,
`Complex.carlsonRF_comm_right` and `Complex.carlsonRC_def`,
`R_F(R², R², R²s²) = R_C(R²s², R²)`, and `Complex.carlsonRC_ofReal_eq_arccos` (EllipticIntegrals
§6.4, for `0 ≤ R²s² < R²`) gives `arccos(s)/(Re)`; `Real.arccos_eq_arcsin` turns `arccos s`
into `arcsin e`. So `I = 2R³s arcsin(e)/(Re)`. Then 1.1 gives `2A₀ + A₂ = 2` and
`2R²A₀ + R²s²A₂ = I`, whence `A₀ = (I − 2R²s²)/(2R²e²)` and `A₂ = 2 − 2A₀`.

**Checks.**

- `e = 1/2`, `R = 1`: `A₀ = 2√3π/3 − 3`, `A₂ = 8 − 4√3π/3` and `I = √3π/3`; then
  `2A₀ + A₂ = 2` and `2A₀ + (3/4)A₂ = √3π/3` hold exactly.
- As `e → 0` the expansions are `A₀ = 2/3 − 2e²/15 + O(e⁴)` and `A₂ = 2/3 + 4e²/15 + O(e⁴)`,
  the sphere's values in the limit.

*Needs:* 1.1; Tau Ceti `Complex.carlsonRD_comm`, `Complex.carlsonRF_comm_left`,
`Complex.carlsonRF_comm_right`, `Complex.carlsonRC_def`, `Complex.carlsonRC_ofReal_eq_arccos`;
Mathlib `Real.arccos_eq_arcsin`.

### 2.3 Maclaurin's theorem

For `R > 0`, `0 < e < 1` and real `w`,

```text
IsRotatingEquilibrium ![R, R, R√(1 − e²)] w ↔ w = maclaurinW e
                                             (isRotatingEquilibrium_spheroid_iff)
```

with `maclaurinW e = 2√(1 − e²)(3 − 2e²) arcsin e / e³ − 6(1 − e²)/e²`. (Lamb, Art. 348, (6)–(8),
pp. 604–605, who writes `ζ = √(1 − e²)/e` and `ω²/(2πρ)` for `w/2`; Braviner–Ogilvie, (4).)

Route (proved here). In 2.1 the first condition holds for every `w` since `A₀ = A₁`; the second is
`(A₀ − w/2)R² = A₂R²(1 − e²)`, that is `w = 2(A₀ − (1 − e²)A₂)`. By 2.2 this is
`2((3 − 2e²) s arcsin e / e³ − 3(1 − e²)/e²) = maclaurinW e`.

**Checks.**

- `e = 1/2`: `maclaurinW(1/2) = 10√3π/3 − 18 = 0.1380…`, half of which is Lamb's tabulated
  `0.0690` at `e = 0.5`.
- `maclaurinW e = 8e²/15 + 8e⁴/105 + O(e⁶)` as `e → 0`.

*Needs:* 2.1, 2.2.

### 2.4 The fastest Maclaurin spheroid

There is `e₀` with `0.92995 < e₀ < 0.92996` such that `e₀` is the only `e ∈ (0, 1)` with
`arcsin e = e√(1 − e²)(9 − 2e²)/(9 − 8e²)`, `maclaurinW` is strictly increasing on `(0, e₀]`
and strictly decreasing on `[e₀, 1)`, and `0.44933 < maclaurinW e₀ < 0.44934`
(`exists_maclaurinW_max`).

(Lamb, Art. 348, pp. 605–606: the maximum `0.2247` of `ω²/(2πρ)` at `e = 0.9299`, and the remark
that a fuller investigation is needed to show that there is only one maximum; Braviner–Ogilvie,
p. 4: maximum of `Ω/√(πGρ)` about `0.6703` at `e ≈ 0.9300`.)

Route (proved here). Write `φ = arcsin e`, `s = √(1 − e²)`; `φ′ = 1/s` (`Real.hasDerivAt_arcsin`).
Differentiating, for `0 < e < 1`,
`maclaurinW′(e) = P(e)(φ − R(e))` with `P(e) = −2(9 − 8e²)/(e⁴s) < 0` and
`R(e) = e s (9 − 2e²)/(9 − 8e²)`. Let `h = φ − R`; then `h(e) → 0` as `e → 0` and
`h′(e) = 8e⁴(4e² − 3)/(s(9 − 8e²)²)`. So `h` is strictly decreasing on `(0, √3/2]`, hence
negative there, and strictly increasing on `[√3/2, 1)` with limit `π/2 > 0` at `1`, since
`R(e) → 0`. So `h` has exactly one zero `e₀ ∈ (√3/2, 1)`, `maclaurinW′ > 0` on `(0, e₀)` and
`< 0` on `(e₀, 1)`, and `strictMonoOn_of_deriv_pos`, `strictAntiOn_of_deriv_neg` give the
monotonicity. By interval arithmetic, `h(0.92995) < −9.8 · 10⁻⁶` and
`h(0.92996) > 7.4 · 10⁻⁶`, so `e₀` lies between them, and
`maclaurinW(0.92995) ∈ (0.4493314117, 0.4493314118)`. Then
`maclaurinW e₀ ≥ maclaurinW(0.92995) > 0.44933`, and on `[0.92995, e₀]`, `|P| < 15.2` and
`|h| ≤ |h(0.92995)| < 10⁻⁵`, so `maclaurinW e₀ ≤ maclaurinW(0.92995) + 1.6 · 10⁻⁹ < 0.44934`.

*Needs:* Mathlib `Real.hasDerivAt_arcsin`, `strictMonoOn_of_deriv_pos`,
`strictAntiOn_of_deriv_neg`.

### Examples

- The fastest spheroid: `e₀ = 0.9299556854…` and `maclaurinW e₀ = 0.4493314121…`, so
  `Ω/√(πGρ) = 0.67032…` there.
- The sphere is an equilibrium only without rotation: for `a = (R, R, R)`, 2.1 with `Aᵢ = 2/3`
  reads `(2/3 − w/2)R² = (2/3)R²`, so `w = 0`.
- A prolate spheroid rotating about its long axis is not an equilibrium with `w ≥ 0` (Lamb, Art.
  348, pp. 604–605): for `a = (2, 2, 5)` the second condition of 2.1 forces
  `w = 2(A₀ − (25/4)A₂) = −1.6489…`.

### Dependencies

Layer 1 (1.1 and 1.2); EllipticIntegrals §6.2 and §6.4 through their Tau Ceti declarations.

## Layer 3: Jacobi's ellipsoids and the bifurcation

### 3.1 The triaxial equilibrium condition

For `0 < aᵢ`, `a₀ ≠ a₁` and real `w`,

```text
IsRotatingEquilibrium a w ↔ jacobiDefect a = 0 ∧ w = 2(a₀²A₀ − a₁²A₁)/(a₀² − a₁²),
and 2(a₀²A₀ − a₁²A₁)/(a₀² − a₁²) > 0             (isRotatingEquilibrium_iff_jacobiDefect)
```

(Lamb, Art. 349, (1)–(5), p. 607; Yoshida, (11)–(13), with no ring.)

Route (proved here). Since `a₀² ≠ a₁²`, the first condition of 2.1 is
`w = 2(a₀²A₀ − a₁²A₁)/(a₀² − a₁²)`. With this `w`,
`(A₁ − w/2)a₁² = a₀²a₁²(A₁ − A₀)/(a₀² − a₁²)`, and by the integral forms and
`1/(a₁² + u) − 1/(a₀² + u) = (a₀² − a₁²)/((a₀² + u)(a₁² + u))`,
`(A₁ − A₀)/(a₀² − a₁²) = a₀a₁a₂ ∫₀^∞ du/((a₀² + u)(a₁² + u)Δ)`. So the second condition is
`a₀a₁a₂ ∫₀^∞ (a₀²a₁²/((a₀² + u)(a₁² + u)) − a₂²/(a₂² + u)) du/Δ = 0`; over the common
denominator the integrand is `u(a₀²a₁² − a₂²(a₀² + a₁² + u))/Δ³`, so the condition is
`a₀a₁a₂ jacobiDefect a = 0`. Positivity: `a₀²/(a₀² + u) − a₁²/(a₁² + u)` equals
`u(a₀² − a₁²)/((a₀² + u)(a₁² + u))`, so the value of `w` is
`2a₀a₁a₂ ∫₀^∞ u du/((a₀² + u)(a₁² + u)Δ) > 0`.

*Needs:* 2.1; the integral forms of Conventions.

### 3.2 Jacobi's existence theorem and Meyer's uniqueness

For `a₀, a₁ > 0` let `c₀ = a₀a₁/√(a₀² + a₁²)`. Then `c ↦ jacobiDefect (a₀, a₁, c)` is strictly
decreasing on `(0, c₀]`, negative for `c ≥ c₀`, and vanishes at some `c ∈ (0, c₀)`
(`jacobiDefect_existsUnique`). In particular there is exactly one `c > 0` at which it vanishes,
and `c < min(a₀, a₁)`.

(Lamb, Art. 349, p. 607: the sign argument for existence, and uniqueness, which Lamb attributes to
C. O. Meyer.)

Route (proved here). Put `x = c²`, `S = a₀² + a₁²`, `N = a₀²a₁² − x(S + u)`; the integrand is
`u N (a₀² + u)^(−3/2) (a₁² + u)^(−3/2) (x + u)^(−3/2)`. For `c ≥ c₀`, `xS ≥ a₀²a₁²` and
`N ≤ −xu < 0` for `u > 0`, so the integral is negative. For fixed `u > 0`,
`∂ₓ(N(x + u)^(−3/2)) = (x + u)^(−5/2) ((S + u)(x/2 − u) − (3/2)a₀²a₁²)`, and for
`0 < x ≤ a₀²a₁²/S` (so `x < S`) the bracket is at most
`a₀²a₁²/2 + u(x/2 − S) − (3/2)a₀²a₁² < 0`. So the integrand is strictly decreasing in `c` on
`(0, c₀]` for every `u > 0`, and so is the integral. As `c → 0⁺` the integrands increase to
`a₀²a₁² u^(−1/2) (a₀² + u)^(−3/2) (a₁² + u)^(−3/2)`, which is integrable and positive, so by
monotone convergence (`integral_tendsto_of_tendsto_of_monotone`, along a sequence) the integral
is positive for small `c`. The integral is continuous in `c > 0` by dominated convergence
(`continuous_of_dominated`; on `[c₁, c₀]` the integrand is bounded by a constant times
`u (1 + u) u^(−3/2) (a₀² + u)^(−3/2) (a₁² + u)^(−3/2)`), and `intermediate_value_Ioo` gives a
zero in `(0, c₀)`. Finally `c₀² = a₀²a₁²/(a₀² + a₁²) < min(a₀², a₁²)`.

*Needs:* Mathlib `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`,
`MeasureTheory.continuous_of_dominated`, `intermediate_value_Ioo`.

### 3.3 The bifurcation eccentricity

```text
0.81267 < e_b < 0.81268,
for e ∈ (0, 1):  arcsin e = e√(1 − e²)(3 + 10e²)/(3 + 8e² − 8e⁴) ↔ e = e_b,
for R > 0, e ∈ (0, 1):  jacobiDefect ![R, R, R√(1 − e²)] = 0 ↔ e = e_b,
0.3742 < maclaurinW e_b < 0.3743                 (bifurcationEccentricity_spec)
```

with `e_b = bifurcationEccentricity`. (Lamb, Art. 349, (6)–(7), p. 608: with `ζ = √(1 − e²)/e`,
`cot⁻¹ ζ = (13ζ + 3ζ³)/(3 + 14ζ² + 3ζ⁴)` has the single finite root `ζ = 0.7171`, `e = 0.8127`;
p. 607: Meyer's value `0.1871` of `ω²/(2πρ)` there, at `a = b = 1.7161c`; Yoshida, p. 1:
`e = 0.81267`.)

Route (proved here). Scaling: the substitution `u = R²v` (`integral_comp_mul_left_Ioi`) gives
`jacobiDefect (R, R, Rs) = R⁻¹ jacobiDefect (1, 1, s)`. For `R = 1`, `s = √(1 − e²)`, `q = s²`,
the substitution `v = √((q + u)/(1 + u))`, which maps `(0, ∞)` onto `(s, 1)`, turns the
integral into `(2/e⁵) ∫ₛ¹ (1 − v² − qe²/v²) √(1 − v²) dv`. With the antiderivatives
`−√(1 − v²)/v − arcsin v`, `(v√(1 − v²) + arcsin v)/2` and
`(arcsin v − v√(1 − v²)(1 − 2v²))/8` of `√(1 − v²)/v²`, `√(1 − v²)` and `v²√(1 − v²)`, and
`arcsin s = π/2 − arcsin e`, this is
`((3 + 8e² − 8e⁴) arcsin e − e s (3 + 10e²)) / (4e⁵)`. Since `3 + 8e² − 8e⁴ = 3 + 8e²s² > 0`,
the integral vanishes exactly when `hb(e) = arcsin e − e s(3 + 10e²)/(3 + 8e² − 8e⁴)` does.
Now `hb(e) → 0` as `e → 0`, `hb′(e) = 16e⁴(2e² − 1)(2e² + 1)/(s(3 + 8e² − 8e⁴)²)`, and
`hb → π/2` at `1`; as in 2.4, `hb` has exactly one zero in `(0, 1)`, in `(1/√2, 1)`, so the set
defining `bifurcationEccentricity` is that one point. By interval arithmetic,
`hb(0.81267) < −4.1 · 10⁻⁹ < 0 < 3.8 · 10⁻⁶ < hb(0.81268)`. By 2.4 `maclaurinW` is increasing on
`(0, e₀] ⊇ [0.81267, 0.81268]`, and by interval arithmetic
`maclaurinW(0.81267) > 0.374229` and `maclaurinW(0.81268) < 0.374239`.

**Checks.**

- Lamb's form is the same equation: with `ζ = s/e`, `(13ζ + 3ζ³)e⁴ = e s(3 + 10e²)`,
  `(3 + 14ζ² + 3ζ⁴)e⁴ = 3 + 8e² − 8e⁴` and `cot⁻¹ ζ = arcsin e`.

*Needs:* 2.4; Mathlib `MeasureTheory.integral_comp_mul_left_Ioi`, `Real.hasDerivAt_arcsin`,
`MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`.

### 3.4 Jacobi's ellipsoids branch off at `e_b`

For `R > 0` and `ε > 0` there is `δ > 0` such that, whenever `b, c > 0`, `|b − R| < δ` and
`jacobiDefect (R, b, c) = 0`, `|c − R√(1 − e_b²)| < ε` (`tendsto_jacobi_bifurcation`). With
3.1 and 3.2: the Jacobi ellipsoids `(R, b, c)`, `b ≠ R`, tend to the Maclaurin spheroid of
eccentricity `e_b` as `b → R`. (Lamb, Art. 349, pp. 607–608.)

Route (proved here). The substitution `u = R²v` gives
`jacobiDefect (R, b, c) = R⁻¹ jacobiDefect (1, b/R, c/R)`, so it suffices to treat `R = 1`. Let
`c_b = √(1 − e_b²)`; by 3.2 and 3.3 it is the only zero of `c ↦ jacobiDefect (1, 1, c)` for
`c > 0`, and it lies below `1/√2`. Shrink `ε` so that `0 < c_b − ε` and `c_b + ε < 1/√2`. By 3.2
for `(1, 1)`, the integral is positive at `c_b − ε` and negative at `c_b + ε`. The map
`(b, c) ↦ jacobiDefect (1, b, c)` is continuous on `(0, ∞)²` by dominated convergence, so there
is `δ > 0` such that for `|b − 1| < δ` both signs persist and `c_b + ε < c₀(1, b) = b/√(1 + b²)`.
For such `b`, by 3.2 for `(1, b)` the integral is strictly decreasing on `(0, c₀(1, b)]` and
negative beyond, so every zero `c > 0` lies in `(c_b − ε, c_b + ε)`.

*Needs:* 3.2, 3.3; Mathlib `MeasureTheory.continuous_of_dominated`.

### Examples

- The bifurcation: `e_b = 0.8126700106…`, `ζ = √(1 − e_b²)/e_b = 0.71705…`,
  `maclaurinW e_b = 0.3742296…` (Lamb's `0.1871` is half of it), and the bifurcating spheroid has
  `a₀/a₂ = 1/√(1 − e_b²) = 1.7161…`.
- `a₀ = a₁ = 1`: `c₀ = 1/√2 = 0.70710…`, and the zero of 3.2 is `c = 0.58272…`, which is
  `√(1 − e_b²)`. `a₀ = 3`, `a₁ = 2`: `c₀ = 1.66410…`, and the zero is `c = 1.39187…`; by 3.1 this
  Jacobi ellipsoid rotates with `w = 2(9A₀ − 4A₁)/5 > 0`.
- For `R = 1` the zeros of 3.4 are `c = 0.55187…` at `b = 0.9`, `0.57979…` at `b = 0.99` and
  `0.58243…` at `b = 0.999`.

### Dependencies

Layers 1 and 2: 2.1 for 3.1, 2.4 for 3.3; the integral forms of Conventions.

## Scope and ownership

This roadmap owns the potential of a homogeneous solid ellipsoid at interior points, Newton's
theorem on homoeoids, the equilibrium conditions of rigidly rotating homogeneous ellipsoids,
Maclaurin's spheroids with their maximal rotation, Jacobi's ellipsoids with existence and
uniqueness of the third axis, and the Maclaurin–Jacobi bifurcation.

Already in the libraries and not targets: Carlson's `R_F`, `R_D`, `R_C` with their integral forms,
symmetries, homogeneity, diagonal values and the elementary evaluation of `R_C` (Tau Ceti, the
declarations of EllipticIntegrals Convention 4 and Milestone 6, §§6.1–6.4); the Newtonian kernel
and its local integrability (Tau Ceti); polar coordinates, the Gaussian integral and the Gamma
integral (Mathlib).

- **EllipticIntegrals** owns the Carlson integrals; 1.1 is DLMF 19.21.8–19.21.9 in the
  normalisation of the index symbols, which EllipticIntegrals does not state. Its holomorphy,
  duplication and Legendre dictionary are not used.
- **NewtonianPotentialAndKelvinTransform** proves Newton's theorem for spherical shells and
  radial densities in every dimension; 1.3 is the ellipsoidal theorem in `ℝ³`, and that roadmap
  lists Newton's and Ivory's theorems on ellipsoidal shells as not treated there.
- **SelfGravitatingSphericalEquilibria** treats static spherical stars with a pressure law,
  through the mass function and a scalar virial identity; nothing of it is used here.
- **SpecialFunctionsLame** owns ellipsoidal coordinates and ellipsoidal harmonics, and leaves
  boundary-value problems in ellipsoidal geometry beyond it; this roadmap uses neither.

Not treated here: the exterior potential of an ellipsoid (Dirichlet's and Ivory's formulas,
Maclaurin's theorem on confocal ellipsoids); the stability of the figures (the secular
instability of the Maclaurin spheroids beyond `e_b` and the dynamical one beyond `e = 0.9529`);
angular momentum and energy along the sequences; Dedekind's and Riemann's ellipsoids; the tensor
virial theorem; Poincaré's pear-shaped figures; and compressible or tidally distorted figures.

**Prior formalization.** No public Lean development read states any target here; lean-codes
contains the identities of 1.1 for its own Carlson functions, as instances of general relations.

- [lean-codes](https://github.com/bjbraams/lean-codes) (B. Braams; Apache-2.0; read at commit
  d8d7311): `Carlson/Elliptic/Applications.lean` proves, for Carlson's Example 9.4-3, that
  `λ ↦ R_F(λ + α², λ + β², λ + γ²)` satisfies
  `√((λ + α²)(λ + β²)(λ + γ²)) dV/dλ = −1/2` (`Carlson.hasDerivAt_ellipsoid_potential`) and that
  `√λ R_F(λ + α², λ + β², λ + γ²) → 1` (`Carlson.tendsto_sqrt_mul_ellipsoid_potential`): the
  exterior potential of a charged conducting ellipsoid as a function of the ellipsoidal
  coordinate, in its own Carlson functions. Its `Carlson/Elliptic/ReductionRelations.lean` proves
  the contiguous relations of Carlson's general `R`-function; `Carlson.regR3_sum` and
  `Carlson.regR3_shift`, with `Carlson.regR3_closed`, at the parameters `(1/2, 1/2, 1/2)` and
  exponent `−3/2`, give the two identities of 1.1 for its own regularised `R`-function, which it
  does not state separately. It has no solid-ellipsoid potential, index symbols or rotating
  figures.
- [physlib](https://github.com/leanprover-community/physlib), atlas-lean (Meta), PDEAtlas and
  the collections lean-pool, math-proof/lemma, Math-Formalization and formal-conjectures contain
  no ellipsoid potential, homoeoid, Maclaurin spheroid or Jacobi ellipsoid; atlas-lean's
  `MathlibExt/Geometry/Euclidean/Ellipsoid.lean` defines ellipsoidal bodies as affine images of
  the ball, with no potential theory.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`
  (`MeasureTheory/Constructions/HaarToSphere.lean`): for an additive Haar measure `μ` on a
  finite-dimensional space, `homeomorphUnitSphereProd` carries `μ` on `{0}ᶜ` to
  `μ.toSphere ⊗ volumeIoiPow (dim − 1)`.
- `MeasureTheory.Measure.toSphere` (same file).
- `integral_gaussian` (`Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean`):
  `∫ exp(−b x²) = √(π/b)`.
- `integral_rpow_mul_exp_neg_mul_rpow` (`MeasureTheory/Integral/Gamma.lean`): for `p > 0`,
  `q > −1`, `b > 0`, `∫₀^∞ x^q exp(−b x^p) dx = b^(−(q + 1)/p) (1/p) Γ((q + 1)/p)`;
  `Real.Gamma_one_half_eq`: `Γ(1/2) = √π`.
- `MeasureTheory.integral_comp_rpow_Ioi`: for `p ≠ 0`,
  `∫₀^∞ |p| x^(p − 1) g(x^p) dx = ∫₀^∞ g(y) dy`.
- `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`
  (`MeasureTheory/Measure/Haar/InnerProductSpace.lean`);
  `MeasureTheory.integral_fintype_prod_eq_prod`
  (`MeasureTheory/Integral/Pi.lean`); `MeasureTheory.lintegral_prod` (Tonelli).
- `MeasureTheory.integral_add_right_eq_self`, for an additive right-invariant measure.
- `MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`,
  `MeasureTheory.integral_Ioi_mul_deriv_eq_deriv_mul`, `MeasureTheory.integral_comp_mul_left_Ioi`
  (`MeasureTheory/Integral/IntegralEqImproper.lean`): the fundamental theorem of calculus,
  integration by parts and scaling on `(a, ∞)`.
- `MeasureTheory.setIntegral_sdiff` (`MeasureTheory/Integral/Bochner/Set.lean`): for measurable
  `t ⊆ s` and `f` integrable on `s`, `∫_{s ∖ t} f = ∫_s f − ∫_t f`.
- `MeasureTheory.continuous_of_dominated`, `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`:
  dominated and monotone convergence.
- `Real.arccos_eq_arcsin` (for `0 ≤ x`, `arccos x = arcsin √(1 − x²)`), `Real.hasDerivAt_arcsin`,
  `strictMonoOn_of_deriv_pos`, `strictAntiOn_of_deriv_neg`, `intermediate_value_Ioo`,
  `Complex.ofReal_cpow` (for `0 ≤ x`), `integral_complex_ofReal`.

### From Tau Ceti

- `TauCeti.newtonianKernel`, `TauCeti.newtonianKernel_three`
  (`Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`): `G₃(x) = (4π‖x‖)⁻¹`;
  `TauCeti.locallyIntegrable_newtonianKernel` (`…/Euclidean/Distribution.lean`).
- `Complex.carlsonRF`, `Complex.carlsonRF_def`, `Complex.carlsonRF_comm_left`,
  `Complex.carlsonRF_comm_right`, `Complex.carlsonRF_ofReal_mul` (for `l > 0`,
  `R_F(lx, ly, lz) = l^(−1/2) R_F(x, y, z)`), `Complex.carlsonRF_self`, `Complex.carlsonRC_def`,
  `Complex.carlsonRC_ofReal_eq_arccos` (for real `0 ≤ x < y`,
  `R_C(x, y) = arccos(√(x/y))/√(y − x)`)
  (`Analysis/SpecialFunctions/EllipticIntegral/Carlson/Basic.lean`).
- `Complex.carlsonRD`, `Complex.carlsonRD_eq_integral`, `Complex.carlsonRD_comm` (symmetric in
  the first two arguments), `Complex.carlsonRD_ofReal_mul` (for `l > 0`,
  `R_D(lx, ly, lz) = l^(−3/2) R_D(x, y, z)`), `Complex.carlsonRD_self`
  (`Analysis/SpecialFunctions/EllipticIntegral/Carlson/RJ.lean`).

### From TauCetiRoadmap.EllipticIntegrals

Convention 4 and §§6.2, 6.3 and 6.4, through the Tau Ceti declarations listed above, which
realise them at the pin.

## References

- H. Lamb, *Hydrodynamics*, 3rd ed., Cambridge University Press, 1906, Chapter XII, Arts.
  347–349, pp. 602–608.
- O. D. Kellogg, *Foundations of Potential Theory*, Frederick Ungar Publishing Company, New
  York: Ch. I, §9, p. 22; Ch. VII, §6, pp. 192–195.
- S. Yoshida, *Bifurcation and stability of uniformly rotating homogeneous ellipsoids surrounded
  by a massive thin ring*, arXiv:2301.09793v1 (2023): §II, (7)–(13), and p. 1.
- H. J. Braviner and G. I. Ogilvie, *Tidal interactions of a Maclaurin spheroid. I: Properties of
  free oscillation modes*, arXiv:1404.2461v1 (2014): §2, (3)–(4), p. 4.
- NIST *Digital Library of Mathematical Functions*, Release 1.2.8 (2026-09-15), §19.21(ii),
  19.21.8 and 19.21.9, <https://dlmf.nist.gov/19.21>.
