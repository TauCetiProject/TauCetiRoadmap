# Roadmap: the Newtonian potential and the Kelvin transform

**Summary.** This roadmap develops the classical potential theory of harmonic functions in
`ℝⁿ` that sits on top of the fundamental solution: the Kelvin transform, isolated singularities,
behaviour at infinity, Newton's theorems on spherical mass distributions, Gauss's law, and the
multipole expansion. The Newtonian kernel is `Gₙ(x) = (n(n − 2)ωₙ)⁻¹ ‖x‖^(2 − n)` with `ωₙ` the
volume of the unit ball, and every theorem outside Layer 1 assumes `n ≥ 3`; Layer 5 is in `ℝ³`.
The headline theorems are:

- the Kelvin transform `K[u](x) = ‖x‖^(2 − n) u(x/‖x‖²)` satisfies `Δ K[u] = K[‖·‖⁴ Δu]` at every
  `x ≠ 0` where `u` is `C²` at the inverse point, so `K[u]` is harmonic at `x` exactly when `u`
  is harmonic at `x/‖x‖²`, in every dimension;
- Bôcher's theorem: a function harmonic on a punctured neighbourhood of `a` and positive near
  `a` is `v + b‖x − a‖^(2 − n)` with `v` harmonic across `a` and `b ≥ 0`; and a function
  harmonic outside a ball and bounded below or above there tends to a constant `c` at infinity
  with `u − c = O(‖x‖^(2 − n))`;
- Newton's shell theorem: the surface integral of `Gₙ(x − Rθ)` over the unit sphere is
  `max(‖x‖, R)^(2 − n)/(n − 2)` for every `x` and `R ≥ 0`, so a uniform shell acts outside as
  a point mass at its centre and its potential is constant inside; and Gauss's law, that the
  outward flux of the gradient of the potential of a `C¹` compactly supported density through a
  sphere is minus the mass inside it;
- the exterior multipole expansion in `ℝ³`: for an integrable density vanishing outside the
  ball of radius `a`, the potential at `‖x‖ > a` is the convergent sum over `l` of
  `‖x‖^(−(l + 1))/(4π)` times the moment `∫ ρ(y) ‖y‖ˡ Pₗ(cos γ) dy`, with `γ` the angle between
  `x` and `y`.

The roadmap builds on Tau Ceti's Newtonian kernel with its flux and Poisson's equation, the
Poisson integral and Dirichlet problem on balls, the mean-value property on spheres, Harnack's
inequality and the comparison principle for subharmonic functions, all pinned in Tau Ceti; on
Mathlib's inversion and polar decomposition of Lebesgue measure; and, for
Layer 5, on SpecialFunctionsLegendre, whose generating function of the Legendre polynomials
is the input of the multipole expansion.

Layer 1 is the Kelvin transform. Layer 2 treats isolated singularities: removability, Bôcher's
theorem and the positive harmonic functions on `ℝⁿ ∖ {0}`. Layer 3 transports Layer 2 to
infinity through Layer 1: the limit at infinity and the exterior Dirichlet problem. Layer 4 is
independent of Layers 1–3: Newton's theorems and Gauss's law. Layer 5 is the multipole
expansion.

## Conventions

- `E = EuclideanSpace ℝ (Fin n)`. The Newtonian kernel is `TauCeti.newtonianKernel n`, written
  `Gₙ`, with `Gₙ(x) = (n(n − 2)ωₙ)⁻¹ ‖x‖^(2 − n)`, a real power (`Real.rpow`), and
  `ωₙ = volume (ball 0 1)`; in `ℝ³` it is `1/(4π‖x‖)` (`TauCeti.newtonianKernel_three`). At
  `x = 0` its value is `0` (the real power `0^p` with `p ≠ 0`); no statement depends on that
  value except 4.1 at `x = 0`, `R = 0`, where both sides are `0`.
- The inversion in the unit sphere is `x* = EuclideanGeometry.inversion 0 1 x = ‖x‖⁻² x` (and
  `0* = 0`). The Kelvin transform is `kelvinTransform n u x = ‖x‖^(2 − n) u(x*)` (1.1).
- Harmonicity is Mathlib's `HarmonicAt` (`C²` at the point and `Δu = 0` near it) and
  `HarmonicOnNhd u s` (harmonic at every point of `s`); `Δ` is Mathlib's `Laplacian.laplacian`.
- The surface measure on the unit sphere is Mathlib's `volume.toSphere`, of total mass `n ωₙ`
  (`MeasureTheory.Measure.toSphere_real_apply_univ`); the sphere of radius `R` about `c` is
  parametrized as
  `c + Rθ`, so its area element is `R^(n − 1)` times this measure. "Outward flux" of a `C¹`
  function `u` through that sphere means `R^(n − 1) ∫ Du(c + Rθ) θ dσ(θ)`, as in Tau Ceti's
  `integral_fderiv_newtonianKernel_sub_sphere_normal`.
- `Pₗ` is the Legendre polynomial, `Pₗ(t)` being Mathlib's `Polynomial.shiftedLegendre l`, mapped
  to `ℝ` and evaluated at `(1 − t)/2`, as in SpecialFunctionsLegendre (Conventions).
- The potential of a density `ρ` is `∫ Gₙ(x − y) ρ(y) dy`, which is the convolution
  `(Gₙ ⋆ ρ)(x)` of Mathlib.

## Layer 1: the Kelvin transform

### 1.1 The Laplacian of the Kelvin transform

Definition `kelvinTransform n u x = ‖x‖^(2 − n) u(x*)`. For every `n`, `x ≠ 0` and `u : E → ℝ`
that is `C²` at `x*` (`ContDiffAt ℝ 2 u x*`),

```text
Δ(K[u])(x) = K[‖·‖⁴ Δu](x) = ‖x‖^(−2 − n) (Δu)(x*)       (laplacian_kelvinTransform)
```

(Axler–Bourdon–Ramey, Proposition 4.6, p. 62, for `u` of class `C²` on an open subset of
`ℝⁿ ∖ {0}`; Kellogg, Ch. IX, §2, pp. 231–232, in `ℝ³`.) The source proves it for homogeneous
polynomials and passes to `C²` functions by local density of polynomials in the `C²` norm. Route
here, a direct computation: write `K[u] = p · (u ∘ ι)` with `p(x) = ‖x‖^(2 − n)` and `ι` the
inversion. Then `Δ(fg) = fΔg + 2⟨∇f, ∇g⟩ + gΔf`, `Δp = 0` away from `0` (Tau Ceti's
`laplacian_newtonianKernel`, up to the constant; or directly for `n = 1, 2`), and
`∇p(x) = (2 − n)‖x‖^(−n) x`. Mathlib's `hasFDerivAt_inversion` gives
`Dι(x) = ‖x‖⁻²(I − 2x̂x̂ᵀ)`, `x̂ = x/‖x‖`, a multiple of a reflection, so
`Σᵢ D²u(ι x)(Dι eᵢ, Dι eᵢ) = ‖x‖⁻⁴ Δu(ι x)` for an orthonormal basis `eᵢ`, and
`Dι(x) x = −‖x‖⁻² x`. Componentwise `Δ(xⱼ ‖x‖⁻²) = −2(n − 2) xⱼ ‖x‖⁻⁴`, so by the chain rule
`Δ(u ∘ ι)(x) = ‖x‖⁻⁴ Δu(ι x) − 2(n − 2)‖x‖⁻⁴ Du(ι x) x`. The cross term
`2⟨∇p, ∇(u ∘ ι)⟩ = 2(2 − n)‖x‖^(−n) Du(ι x)(Dι(x) x) = 2(n − 2)‖x‖^(−n − 2) Du(ι x) x` cancels
`p` times the first-order term, leaving `‖x‖^(2 − n) ‖x‖⁻⁴ Δu(ι x)`, which is the right side since
`‖x*‖ = ‖x‖⁻¹`. The function `K[u]` is `C²` near `x` because `u` is `C²` near `x*` and `p`, `ι`
are smooth away from `0`.

**Checks.**

- Exact symbolic check for `n = 1, …, 5` with `u = eˣ¹(x_n³ + 2)` and
  `u = x₁⁴x_n + sin(x₁ + 3x_n)`, at the point with coordinates `(k + 2)/(k + 3)`: both sides agree.
- `u = x₁x₂` (harmonic) for `n = 3, 4, 5`: `K[u]` is harmonic, while `u ∘ ι` without the factor
  `‖x‖^(2 − n)` is not; for `n = 2` both are harmonic (Axler–Bourdon–Ramey, p. 61).
- The Poisson kernel `P(x, ζ) = (1 − ‖x‖²)/‖x − ζ‖ⁿ` satisfies `P(x, ζ) = −‖x‖^(2 − n) P(x*, ζ)`
  (Axler–Bourdon–Ramey, (4.3)); checked exactly for `n = 2, 3, 4` at a rational point.

*Needs:* Mathlib `EuclideanGeometry.inversion`, `EuclideanGeometry.hasFDerivAt_inversion`,
`Laplacian.laplacian`; Tau Ceti `TauCeti.laplacian_newtonianKernel`,
`EuclideanGeometry.contDiffAt_inversion` (the inversion is smooth away from its centre).

### 1.2 The Kelvin transform preserves harmonicity

For every `n` and `x ≠ 0`, `K[u]` is harmonic at `x` if and only if `u` is harmonic at `x*`
(`harmonicAt_kelvinTransform_iff`). (Axler–Bourdon–Ramey, Theorem 4.7, p. 63.)

Route: if `u` is harmonic at `x*`, it is `C²` near `x*` with `Δu = 0` there, so by 1.1 at every
point near `x` (where the inverse point is near `x*`) `Δ K[u] = 0`, and `K[u]` is `C²` near `x`.
Conversely, `K[K[u]] = u` on `E ∖ {0}`, since `ι ∘ ι = id` (Mathlib's `inversion_inversion`) and
`‖y‖^(2 − n) ‖y*‖^(2 − n) = 1` for `y ≠ 0`; harmonicity is local, so the first half applied to
`K[u]` at `x*` gives the converse.

*Needs:* 1.1; Mathlib `EuclideanGeometry.inversion_inversion`.

### Examples

- `K[1] = ‖x‖^(2 − n)` and `K[‖·‖^(2 − n)] = 1` on `E ∖ {0}`: the constant and the kernel are
  exchanged.

### Dependencies

Mathlib's inversion and Laplacian; Tau Ceti's Newtonian kernel (for `Δ‖x‖^(2 − n) = 0`).

## Layer 2: isolated singularities

Throughout `n ≥ 3`. A function `u` is harmonic on a punctured neighbourhood of `a` when `Ω` is a
neighbourhood of `a` (`Ω ∈ 𝓝 a`) and `HarmonicOnNhd u (Ω ∖ {a})`.

### 2.1 Removable singularities

If `Ω ∈ 𝓝 a`, `u` is harmonic on `Ω ∖ {a}` and `‖x − a‖^(n − 2) u(x) → 0` as `x → a`, `x ≠ a`,
then there is `v` harmonic on `Ω` with `v = u` on `Ω ∖ {a}`
(`exists_harmonicOnNhd_eqOn_of_tendsto`). (Axler–Bourdon–Ramey, Exercise 2(a) of Chapter 2,
p. 42, as an exercise; proved here, following their proof of Theorem 2.3, p. 32, for bounded
`u`.)

Route (proved here). Choose `r > 0` with `closedBall a r ⊆ Ω`. Tau Ceti's
`exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` gives `P` harmonic on
`ball a r`, continuous on `closedBall a r`, equal to `u` on `sphere a r`; let `M` bound `|P|`
there. For `ε > 0` let `w = u − P + ε(‖x − a‖^(2 − n) − r^(2 − n))`, harmonic on the punctured
ball, continuous up to `sphere a r`, where it vanishes. By the hypothesis there is `δ₀ > 0` with
`|u(x)| ≤ (ε/2)‖x − a‖^(2 − n)` for `0 < ‖x − a‖ ≤ δ₀`; for `δ ≤ δ₀` small enough that
`(ε/2)δ^(2 − n) ≥ M + εr^(2 − n)`, `w ≥ 0` on `sphere a δ`. On the annulus
`δ < ‖x − a‖ < r`, `−w` is harmonic, hence subharmonic (Tau Ceti's
`InnerProductSpace.HarmonicOnNhd.subharmonicOn`), and `≤ 0` on the frontier, so `w ≥ 0` there by
`TauCeti.SubharmonicOn.le_of_le_frontier`. Every point of the punctured ball lies in such an
annulus, so `u − P ≥ −ε(‖x − a‖^(2 − n) − r^(2 − n))` there; let `ε → 0`, and repeat with `−u`:
`u = P` on the punctured ball. Put `v = P` on `ball a r` and `v = u` elsewhere; `v` agrees
with `P` near `a` and with `u` near every other point of `Ω`.

**Checks.**

- The hypothesis cannot be weakened to `O(‖x − a‖^(2 − n))`: `u = ‖x‖^(2 − n)` has
  `‖x‖^(n − 2) u = 1` and no harmonic extension across `0` (it is unbounded near `0`, while a
  harmonic extension would be continuous there; also its average over `ball 0 r` is
  `(n/2) r^(2 − n)`, which depends on `r`).
- `u(x) = x₁‖x‖⁻ⁿ` (a derivative of `Gₙ`, harmonic on `E ∖ {0}`) has
  `‖x‖^(n − 2) |u| = |x₁|/‖x‖²` unbounded near `0`: the hypothesis fails, as it must.

*Needs:* Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`,
`InnerProductSpace.HarmonicOnNhd.subharmonicOn`, `TauCeti.SubharmonicOn.le_of_le_frontier`,
`TauCeti.harmonicOnNhd_newtonianKernel_sub`.

### 2.2 Bôcher's theorem

If `Ω ∈ 𝓝 a`, `u` is harmonic on `Ω ∖ {a}` and `u > 0` on a punctured neighbourhood of `a`, there
are `v` harmonic on `Ω` and `b ≥ 0` with `u(x) = v(x) + b‖x − a‖^(2 − n)` for every
`x ∈ Ω ∖ {a}` (`bocher`). (Axler–Bourdon–Ramey, Theorem 9.9, p. 197, for open `Ω`; Theorem 3.9,
p. 50, on the unit ball.)

Route. Translate and dilate (Tau Ceti's `harmonicAt_comp_homothety_right_iff`) so that `a = 0`
and `u > 0` harmonic on `B ∖ {0}` with `B` the open unit ball, `closedBall 0 1` inside the
translated and dilated `Ω`. Then follow Axler–Bourdon–Ramey's proof of Theorem 3.9, through
Lemmas 3.10–3.12 (pp. 51–53): (3.10) the spherical mean `A[u](x) = ⨍ u(‖x‖ζ) dσ(ζ)` of a
function harmonic on `B ∖ {0}` is `α + β‖x‖^(2 − n)`; the source differentiates the mean in the
radius and uses the divergence theorem on an annulus, which Mathlib lacks; instead pair `u`
with radial test functions `ψ(‖x‖)`, `ψ ∈ C_c^∞((0, 1))`, using Tau Ceti's
`InnerProductSpace.HarmonicOnNhd.integral_laplacian_smul_eq_zero` and Mathlib's polar
decomposition `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`: this gives
`∫₀¹ f(r)(r^(n − 1) ψ′(r))′ dr = 0` for `f(r) = ∫ u(rζ) dσ(ζ)`, which is smooth on `(0, 1)`, so
`(r^(n − 1) f′)′ = 0` and `f = α′ + β′ r^(2 − n)`; (3.11) Harnack's inequality on the compact
`sphere 0 ½` inside the connected `B ∖ {0}` (Tau Ceti's `IsCompact.harnack_inequality`), applied
to dilates, gives `c > 0` with `c u(y) < u(x)` for `0 < ‖x‖ = ‖y‖ ≤ ½`; (3.12) a positive
harmonic `w` on `B ∖ {0}` tending to `0` at the unit sphere equals `b(‖x‖^(2 − n) − 1)`, by
iterating the minimum principle on `w − tA[w]`. Apply 3.12 to
`w = u − P[u] + ‖x‖^(2 − n) − 1`, with `P[u]` the Poisson solution on `B` with data `u` on the
sphere, which is positive by the minimum principle; positivity of `u` near `0` forces `b ≥ 0`.
The passage from the dilated ball back to `Ω` is the last step of the proof of 3.9 (p. 54): `v` is
`u − b‖x − a‖^(2 − n)` on `Ω ∖ {a}` and the harmonic extension near `a`.

**Checks.**

- `u = 1 + ‖x‖^(2 − n)`: `v = 1`, `b = 1`.
- Without positivity the conclusion fails in two ways: `u = −‖x‖^(2 − n)` has the form with
  `b = −1 < 0`, and `u = x₁‖x‖⁻ⁿ` (harmonic on `E ∖ {0}`) has no such form for any `b`, since
  `u − b‖x‖^(2 − n)` is unbounded near `0` along `x = (t, 0, …, 0)`, `t → 0⁻`, for every real
  `b` (it is `−|t|^(1 − n) − b|t|^(2 − n)`, of order `|t|^(1 − n)`).

*Needs:* Tau Ceti `TauCeti.harmonicAt_comp_homothety_right_iff`,
`TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`,
`IsCompact.harnack_inequality`, `InnerProductSpace.HarmonicOnNhd.integral_laplacian_smul_eq_zero`,
`InnerProductSpace.HarmonicOnNhd.subharmonicOn`, `TauCeti.SubharmonicOn.le_of_le_frontier`;
Mathlib `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`.

### 2.3 Positive harmonic functions on the punctured space

If `u` is harmonic and positive on `E ∖ {0}`, there are `α, β ≥ 0` with
`u(x) = α + β‖x‖^(2 − n)` for `x ≠ 0` (`eq_add_mul_norm_rpow_of_harmonicOnNhd_compl_zero`).
(Axler–Bourdon–Ramey, Corollary 3.14, p. 54.)

Route. By 2.2 with `Ω = E`, `u = v + β‖x‖^(2 − n)` on `E ∖ {0}`, `v` harmonic on `E`, `β ≥ 0`.
Since `u > 0` and `β‖x‖^(2 − n) → 0` at infinity, `liminf v ≥ 0` at infinity, so for every
`ε > 0` and large `R`, `v ≥ −ε` on `sphere 0 R` and hence on `ball 0 R` by the comparison
principle (`TauCeti.SubharmonicOn.le_of_le_frontier` applied to `−v`): `v ≥ 0`. A nonnegative
harmonic function on `E` is constant: the pinned Harnack inequality
`InnerProductSpace.HarmonicOnNhd.le_three_pow_mul_of_nonneg` applied to `v − inf v ≥ 0` on
`ball 0 (4r)` for `r > ‖x‖` gives `v(x) − inf v ≤ 3ⁿ (v(y) − inf v)` for all `y` in `ball 0 r`;
taking the infimum over `y` and `r → ∞` gives `v(x) = inf v`. Put `α = v`.

**Checks.**

- `n = 3`, `u = 2 + 3/‖x‖`: `α = 2`, `β = 3`.
- The positivity is needed: `u = 1 − ‖x‖^(2 − n)` is harmonic on `E ∖ {0}` with `β = −1`.

*Needs:* 2.2; Tau Ceti `InnerProductSpace.HarmonicOnNhd.le_three_pow_mul_of_nonneg`,
`TauCeti.SubharmonicOn.le_of_le_frontier`, `InnerProductSpace.HarmonicOnNhd.subharmonicOn`.

### Examples

- `u(x) = ‖x − a‖^(2 − n) + ‖x − a′‖^(2 − n)` with `a ≠ a′`, on a ball `Ω` about `a` not containing
  `a′`: `b = 1`,
  `v = ‖x − a′‖^(2 − n)`.

### Dependencies

Tau Ceti's Poisson integral on balls, comparison principle, Harnack inequalities, weak
harmonicity and invariance of harmonicity under homotheties; Mathlib's polar decomposition. No
dependence on Layer 1.

## Layer 3: harmonic functions near infinity

Throughout `n ≥ 3`.

### 3.1 The limit at infinity

If `u` is harmonic on `{x | R < ‖x‖}` and bounded below or bounded above there, then there is
`c` with `u(x) → c` as `x → ∞`, and `|u(x) − c| ≤ C‖x‖^(2 − n)` for some `C` and all large `‖x‖`
(`exists_tendsto_cocompact_of_bddBelow_or_bddAbove`). (Axler–Bourdon–Ramey, Theorem 4.10,
(b) ⇒ (c) ⇒ (d), p. 65, and Theorem 4.8, p. 64.)

Route. Replacing `u` by `−u`, assume `u ≥ m` for `‖x‖ > R`, and replacing `R` by `max R 1`,
assume `R > 0`. Then `w = u − m + 1 > 0` is harmonic on `{‖x‖ > R}`, so by 1.2 `K[w]` is positive
and harmonic on `ball 0 R⁻¹ ∖ {0}`. By 2.2 `K[w](y) = h(y) + b‖y‖^(2 − n)` there with `h`
harmonic on `ball 0 R⁻¹`. Applying `K` again (1.2, `K[‖·‖^(2 − n)] = 1`),
`w(x) = ‖x‖^(2 − n) h(x*) + b` for `‖x‖ > R`. With `c = m − 1 + b` and `C` the maximum of `|h|`
on `closedBall 0 (2R)⁻¹`, `|u(x) − c| ≤ C‖x‖^(2 − n)` for `‖x‖ ≥ 2R`, and `u → c`.

**Checks.**

- `u = 1 + ‖x‖^(2 − n)` on `{‖x‖ > 0}`: `c = 1`, `C = 1`.
- `u = x₁` is harmonic and neither bounded below nor above outside any ball, and has no limit.

*Needs:* 1.2; 2.2.

### 3.2 The exterior Dirichlet problem

For `f` continuous on the unit sphere, call `u` a solution of the exterior problem if `u` is
harmonic on `{‖x‖ > 1}`, continuous on `{‖x‖ ≥ 1}`, equal to `f` on the sphere and tends to `0`
at infinity (`IsExteriorDirichletSolution`). A solution exists, and two solutions agree on
`{‖x‖ ≥ 1}` (`exteriorDirichlet`). (Axler–Bourdon–Ramey, Theorem 4.11, p. 66, where tending to
`0` at infinity is harmonicity at infinity by Theorem 4.8.)

Route. Existence: Tau Ceti's `exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`
gives `v` harmonic on the unit ball, continuous on the closed ball, `v = f` on the sphere; put
`u = K[v]`. By 1.2 `u` is harmonic on `{‖x‖ > 1}`; it is continuous on `{‖x‖ ≥ 1}` since `v` is
continuous on the closed ball; `u = v = f` on the sphere, where `x* = x`; and
`|u(x)| ≤ ‖x‖^(2 − n) max |v| → 0`. Uniqueness: the difference `w` of two solutions is harmonic
on `{‖x‖ > 1}`, continuous on `{‖x‖ ≥ 1}`, zero on the sphere and tends to `0`; given `ε > 0`
take `R` with `|w| ≤ ε` on `{‖x‖ ≥ R}`, and the comparison principle on the annulus
`1 < ‖x‖ < R` (`TauCeti.SubharmonicOn.le_of_le_frontier` for `w` and `−w`) gives `|w| ≤ ε` there.

**Checks.**

- `f = 1`: `u = ‖x‖^(2 − n)`.
- Without the condition at infinity uniqueness fails: `1 − ‖x‖^(2 − n)` and `0` are both
  harmonic on `{‖x‖ > 1}`, continuous up to the sphere and zero on it (Axler–Bourdon–Ramey, the
  remark after Theorem 4.11).

*Needs:* 1.2; Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`,
`TauCeti.SubharmonicOn.le_of_le_frontier`, `InnerProductSpace.HarmonicOnNhd.subharmonicOn`.

### Examples

- For `u = ‖x − a‖^(2 − n)` with `a ≠ 0`, harmonic on `{‖x‖ > ‖a‖}`: `c = 0` in 3.1.

### Dependencies

Layers 1 and 2; Tau Ceti's Poisson integral on balls and comparison principle.

## Layer 4: Newton's theorems and Gauss's law

Throughout `n ≥ 3`; `σ` is `volume.toSphere`.

### 4.1 Newton's shell theorem

For every `x ∈ E` and `R ≥ 0`,

```text
∫ Gₙ(x − Rθ) dσ(θ) = max(‖x‖, R)^(2 − n) / (n − 2)    (integral_newtonianKernel_sub_smul_sphere)
```

Since `σ` has mass `n ωₙ`, the right side is `σ(S) Gₙ` evaluated at radius `max(‖x‖, R)`: outside
the shell its potential is that of the point mass `σ(S)` at the centre, and inside it is constant.
(Kellogg, Ch. I, §4, pp. 6–7, for the attraction of a uniform spherical shell in `ℝ³`; proved
here in every dimension `n ≥ 3`. The case `n = 3`, `‖x‖ ≠ R > 0` is proved in PDEAtlas; see
*Prior formalization*.)

Route (proved here). `R = 0`: the integrand is the constant `Gₙ(x)`, and
`σ(S)(n(n − 2)ωₙ)⁻¹ = (n − 2)⁻¹` (for `x = 0` both sides are `0`). `‖x‖ > R > 0`:
`y ↦ Gₙ(x − y) = Gₙ(y − x)` is harmonic on a neighbourhood of `closedBall 0 R` (Tau Ceti's
`harmonicOnNhd_newtonianKernel_sub`), and the mean-value property on spheres
(`InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq`) gives `σ(S) Gₙ(x)`. `‖x‖ < R`: for unit
`θ` and `x = ‖x‖e` with `‖e‖ = 1`, `‖x − Rθ‖² = ‖x‖² + R² − 2‖x‖R⟪e, θ⟫ = ‖‖x‖θ − Re‖²`, so the
integral is `∫ Gₙ(‖x‖θ − Re) dσ(θ)`, the mean of `y ↦ Gₙ(y − Re)`, harmonic near
`closedBall 0 ‖x‖`, which is `σ(S) Gₙ(Re)` (for `x = 0` the integrand is constant). `‖x‖ = R > 0`:
for `0 < t < 1` the previous case gives `∫ Gₙ(tx − Rθ) dσ = R^(2 − n)/(n − 2)`; as `t → 1⁻` the
integrands converge to `Gₙ(x − Rθ)` for `θ ≠ x/R`, a `σ`-null set, so by Fatou's lemma
`Gₙ(x − R·)` is integrable; and `‖x − Rθ‖ ≤ (1 − t)R + ‖tx − Rθ‖ ≤ 2‖tx − Rθ‖` gives the
domination `Gₙ(tx − Rθ) ≤ 2^(n − 2) Gₙ(x − Rθ)`, so the integrals converge to the integral at
`t = 1`.

**Checks.**

- Exact values of the left side, reduced to `|S^(n − 2)| ∫₋₁¹ F(t)(1 − t²)^((n − 3)/2) dt` and
  computed in sympy (residues for `n = 4`), for `n = 3, 4, 5` and
  `(‖x‖, R) = (½, 1), (2, 1), (1, 1), (0, 3/2), (5/3, 0)`; for example `n = 4`, `(2, 1)`: `1/8`;
  `n = 5`, `(½, 1)`: `1/3`.
- `n = 3`: `σ(S) = 4π`, and the identity reads `∫ dσ(θ)/(4π‖x − Rθ‖) = 1/max(‖x‖, R)`.
- The hypothesis `R ≥ 0` is needed: for `R = −1`, `x = 0` the left side is `1/(n − 2)` and the
  right side is `0^(2 − n)/(n − 2) = 0`.

*Needs:* Tau Ceti `TauCeti.harmonicOnNhd_newtonianKernel_sub`,
`InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq`, `TauCeti.newtonianKernel_def`; Mathlib
`MeasureTheory.Measure.toSphere_real_apply_univ`.

### 4.2 Newton's theorem for radial densities

For `g : ℝ → ℝ` with `y ↦ g(‖y‖)` integrable on `E` and every `x`,

```text
∫ Gₙ(x − y) g(‖y‖) dy = ∫ (n(n − 2)ωₙ)⁻¹ max(‖x‖, ‖y‖)^(2 − n) g(‖y‖) dy
```

(`integral_newtonianKernel_mul_radial`). Equivalently the potential at `x` is
`Gₙ(x) ∫_{‖y‖ ≤ ‖x‖} g(‖y‖) dy + ∫_{‖y‖ > ‖x‖} Gₙ(y) g(‖y‖) dy` for `x ≠ 0`: the mass inside the
sphere through `x` acts as a point mass at the centre and the mass outside contributes a
constant. (Kellogg, Ch. I, §4, pp. 7–8, the homogeneous solid sphere in `ℝ³`; proved here.)

Route (proved here). At `x = 0` the two integrands coincide. For `x ≠ 0` the right integrand is
bounded by `(n(n − 2)ωₙ)⁻¹ ‖x‖^(2 − n) |g(‖y‖)|`, hence integrable. Mathlib's polar
decomposition `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` writes both
integrals as
iterated integrals over `r > 0` (with `r^(n − 1) dr`) and `θ ∈ S` (with `σ`); the inner
integrals are equal by 4.1 at radius `r`, since `σ(S)(n(n − 2)ωₙ)⁻¹ = (n − 2)⁻¹`. The same
computation with `|g|` (Tonelli) shows that the left integrand is integrable as well.

**Checks.**

- The uniform ball: `g = 1` on `[0, 1]`, `0` beyond. For `n = 3` the potential is
  `(3 − ‖x‖²)/6` for `‖x‖ ≤ 1` and `1/(3‖x‖)` outside (as in the PDE roadmap's Check of 3.4); for
  `n = 5`, `1/6 − ‖x‖²/10` and `‖x‖⁻³/15`. Exact values at `‖x‖ = ½, 2`: `11/24`, `1/6`
  (`n = 3`) and `17/120`, `1/120` (`n = 5`). In general the inside value is
  `1/(2(n − 2)) − ‖x‖²/(2n)`.

*Needs:* 4.1; Mathlib `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`,
`MeasureTheory.integral_prod`, `MeasureTheory.Measure.toSphere_real_apply_univ`.

### 4.3 Gauss's law on spheres

For `ρ : E → ℝ` of class `C¹` with compact support, `u = Gₙ ⋆ ρ`, `c ∈ E` and `R > 0`,

```text
R^(n − 1) ∫ Du(c + Rθ) θ dσ(θ) = −∫_{ball c R} ρ    (flux_newtonianKernel_convolution_sphere)
```

(Kellogg, Ch. II, §7, pp. 42–43, Gauss's theorem (11), in `ℝ³` for surfaces meeting no masses,
with the extension to surfaces through bounded densities discussed there; proved here for
spheres, which may meet the support of `ρ`.)

Route (proved here). `u` is `C¹` (Tau Ceti's `contDiff_newtonianKernel_convolution`; the
hypothesis that `ρ` is `C¹` is that of this pinned lemma, and the rest of the route uses only
that `ρ` is integrable with compact support), so
`m(R) = ∫ u(c + Rθ) dσ(θ)` has derivative `∫ Du(c + Rθ) θ dσ(θ)` by differentiation under the
integral over the compact sphere. By Fubini, `m(R) = ∫ ρ(y) ∫ Gₙ(c + Rθ − y) dσ(θ) dy`; the
double integral converges absolutely because 4.1 bounds the inner integral of `|ρ(y)|` times
the kernel by `|ρ(y)| R^(2 − n)/(n − 2)`. By 4.1 at `x = y − c` (`Gₙ` is even),
`m(R) = (n − 2)⁻¹ ∫ ρ(y) max(‖y − c‖, R)^(2 − n) dy`. For `‖y − c‖ ≠ R` the derivative in `R` of
`max(‖y − c‖, R)^(2 − n)` is `(2 − n)R^(1 − n)` if `‖y − c‖ < R` and `0` if `‖y − c‖ > R`; the
sphere `‖y − c‖ = R` is Lebesgue-null, and on `[R/2, 2R]` these functions of `R` are Lipschitz
with constant `(n − 2)(R/2)^(1 − n)`, so differentiation under the integral
(`hasDerivAt_integral_of_dominated_loc_of_lip`) gives `m′(R) = −R^(1 − n) ∫_{ball c R} ρ`.

**Checks.**

- The point mass: Tau Ceti's `integral_fderiv_newtonianKernel_sub_sphere_normal` is the same
  identity for `ρ` replaced by a unit mass at the centre, with flux `−1`.
- `n = 3`, `ρ(y) = (1 − ‖y‖²)²` on the unit ball and `0` outside (a `C¹` density with compact
  support), `c = 0`: from 4.2 the potential is radial, and the flux `4πR² u′(R)` equals minus
  the mass `4π ∫₀ᴿ (1 − s²)² s² ds` exactly at `R = ½` (both `−407π/3360`), `R = 9/10` and
  `R = 2` (both `−32π/105`, the total mass).

*Needs:* 4.1; Tau Ceti `TauCeti.contDiff_newtonianKernel_convolution`; Mathlib
`MeasureTheory.integral_prod`, `hasDerivAt_integral_of_dominated_loc_of_lip`.

### Examples

- A uniform spherical shell exerts no force inside: the gradient of
  `x ↦ ∫ Gₙ(x − Rθ) dσ(θ)` vanishes on `ball 0 R` by 4.1.

### Dependencies

Tau Ceti's Newtonian kernel, its potential and the mean-value property on spheres; Mathlib's
polar decomposition, Fubini and differentiation under the integral. No dependence on Layers 1–3.

## Layer 5: the multipole expansion in ℝ³

### 5.1 The exterior multipole expansion

Let `ρ : ℝ³ → ℝ` be integrable with `ρ(y) = 0` whenever `‖y‖ > a`. For every `x` with
`‖x‖ > a`,

```text
∫ ρ(y)/(4π‖x − y‖) dy = Σₗ (4π)⁻¹ ‖x‖^(−(l + 1)) ∫ ρ(y) ‖y‖ˡ Pₗ(⟪x, y⟫/(‖x‖ ‖y‖)) dy
```

as a convergent series (`HasSum`; `hasSum_multipole`), the left side being
`∫ G₃(x − y) ρ(y) dy`. (Kellogg, Ch. V, §2, p. 124, and §7, Theorem V, p. 143, for continuous or
piecewise continuous densities; at `y = 0` the junk value `Pₗ(0)` multiplies `0ˡ`, which is `0`
for `l ≥ 1` and gives the correct `ρ(0)` for `l = 0`.)

Route. For `y ≠ 0` with `‖y‖ ≤ a < ‖x‖` put `t = ⟪x, y⟫/(‖x‖ ‖y‖) ∈ [−1, 1]` and
`h = ‖y‖/‖x‖ < 1`, so that `‖x − y‖ = ‖x‖(1 − 2th + h²)^(1/2)`. For `−1 < t < 1`
SpecialFunctionsLegendre 2.3 (`hasSum_ferrersP_nat_mul_pow`) with 2.1
(`ferrersP_nat_eq_shiftedLegendre`) gives `(1 − 2th + h²)^(−1/2) = Σₗ Pₗ(t) hˡ`; the points with
`t = ±1` form a line through `0`, a null set. The terms are dominated by
`|ρ(y)| (max(a, 0)/‖x‖)ˡ/(4π‖x‖)`, summable and integrable, because `|Pₗ(t)| ≤ 1` on `[−1, 1]`.
That bound is SpecialFunctionsLegendre 2.2, a README item without a Lean statement there; a
short proof, as an alternative route: with `t = cos γ`,
`1 − 2th + h² = (1 − he^{iγ})(1 − he^{−iγ})`, and expanding both
factors `(1 − z)^(−1/2) = Σ aⱼ zʲ`, `aⱼ = C(2j, j)/4ʲ ≥ 0`, gives
`Pₗ(cos γ) = Σ_{j + k = l} aⱼ aₖ e^{i(j − k)γ}`, so `|Pₗ(cos γ)| ≤ Σ_{j + k = l} aⱼ aₖ = Pₗ(1) = 1`.
Integrate termwise (`MeasureTheory.hasSum_integral_of_dominated_convergence`).

**Checks.**

- `Pₗ(t)`, defined through `shiftedLegendre l` at `(1 − t)/2`, agrees with the Legendre
  polynomial for `l ≤ 6`; evaluating at `(1 + t)/2` instead gives `Pₗ(−t)` (for `l = 1`, `−t`).
- The kernel series at `x = (0, 0, 2)`, `y = (½, 0, 0)`, where `t = 0`:
  `½ Σₖ P₂ₖ(0) 4^(−2k) = ½ (1 + 1/16)^(−1/2) = 2/√17 = 1/‖x − y‖`.
- A dipole of masses `±1` at `(0, 0, ±d)` and `x` on the positive third axis at distance
  `r > d`: the series reproduces `(1/(r − d) − 1/(r + d))/(4π)` to order `(d/r)⁹`, with only odd
  `l` present.
- The Laplace-type form of `Pₗ(cos γ)` above, with coefficients summing to `1`, checked for
  `l ≤ 6`.
- A radial `ρ` has vanishing moments for `l ≥ 1` (integrate `Pₗ(⟪x̂, θ⟫)` over the sphere), and
  the series reduces to `M/(4π‖x‖)`, `M = ∫ ρ`, in agreement with 4.2.

*Needs:* SpecialFunctionsLegendre 2.1, 2.2 (the bound `|Pₗ| ≤ 1`) and 2.3; Tau Ceti
`TauCeti.newtonianKernel_three`;
Mathlib `Polynomial.shiftedLegendre`, `MeasureTheory.hasSum_integral_of_dominated_convergence`.

### Examples

- The monopole and dipole terms: `l = 0` gives `M/(4π‖x‖)` and `l = 1` gives
  `⟪x, p⟫/(4π‖x‖³)` with `p = ∫ y ρ(y) dy`.

### Dependencies

SpecialFunctionsLegendre (its 2.1, 2.2 and 2.3); Tau Ceti's three-dimensional Newtonian kernel. No
dependence on Layers 1–4.

## Scope and ownership

This roadmap owns the Kelvin transform of functions on Euclidean space and its harmonicity,
removable isolated singularities under `o(‖x − a‖^(2 − n))` growth, Bôcher's theorem, the positive
harmonic functions on `ℝⁿ ∖ {0}`, the limit at infinity of harmonic functions bounded on one
side, the exterior Dirichlet problem for the unit sphere, Newton's shell theorem and its radial
form, Gauss's law on spheres, and the exterior multipole expansion in `ℝ³`.

Already in the libraries and not targets: the Newtonian kernel with its harmonicity, flux,
distributional Laplacian, Poisson's equation for `C²` compactly supported densities and the
decay and uniqueness of the potential (Tau Ceti); the Poisson integral and the Dirichlet problem
on balls, the mean-value property on spheres and balls, Harnack's inequality, the strong
maximum principle and the comparison principle for subharmonic functions (Tau Ceti); the
inversion in a sphere with its derivative, and the polar decomposition of Lebesgue measure
(Mathlib).

- **PDE** owns, in Layer 3, the Newtonian potential theorem in every dimension (3.4), Liouville's
  theorem for bounded harmonic functions in every dimension and the analyticity of harmonic
  functions (3.1), the Green representation on balls and regular boundary points (3.4). None of
  them is restated; this roadmap uses only pinned Tau Ceti declarations, and
  its Liouville step for nonnegative functions (in 2.3) is a short consequence of the pinned
  Harnack inequality, written into the route.
- **SpecialFunctionsLegendre** owns the Legendre polynomials and functions, their generating
  functions (2.3), the bound `|Pₙ| ≤ 1` (2.2) and the spherical harmonics with their addition
  theorem (3.2). 5.1 uses 2.1 and 2.3 and states the expansion in Legendre polynomials only; the
  expansion in spherical harmonics, which the addition theorem would give, is not treated here.
- **PositiveMass**, §1.4 and §3.2, treats Kelvin removability on the harmonically flat ends of
  asymptotically flat manifolds; this roadmap states the Euclidean theorems only.
- **Hyperfunctions** owns, in its harmonic Runge step, the Newton potential of a compactly
  supported distribution in `ℝ^(2n)` and its exterior multipole expansion; 5.1 is in `ℝ³`, for
  integrable densities, with Legendre polynomials.
- **CoulombAndRieszGases** consumes 4.1 (Newton's shell theorem) in its §1.1 (spatial means and
  ball smearing of the Coulomb kernel) and §1.5 (Newton's theorem for radial measures); it treats
  the planar logarithmic case itself.

Not treated here: the planar case (logarithmic kernel) of Layers 2–4, the generalized Liouville
and Bôcher theorems (Axler–Bourdon–Ramey, Theorems 9.10–9.11), Earnshaw's theorem, Newton's and
Ivory's theorems on ellipsoidal shells, capacity, and the expansion of the potential of a
density in spherical harmonics.

**Prior formalization.** The public Lean developments read prove none of the targets as stated;
PDEAtlas proves the three-dimensional case of 4.1 off the shell itself.

- [PDEAtlas](https://github.com/lean-dojo/PDEAtlas) (lean-dojo; Apache-2.0; read at commit
  c38a48d; its `PDE/` sources are free of `sorry`):
  `PDE/Hyperbolic/Models/Wave/Strichartz/NewtonShell.lean` proves that the average of `‖y‖⁻¹` over
  the sphere of radius `t > 0` about `x ∈ ℝ³` is `‖x‖⁻¹` for `t < ‖x‖` (mean value) and `t⁻¹` for
  `‖x‖ < t` (by inversion), which is 4.1 for `n = 3`, `‖x‖ ≠ R > 0`, in the normalisation of the
  averaged sphere measure. The library also proves Liouville's theorem for bounded harmonic
  functions, Green's identities on balls, the radial derivative of spherical means and the flux
  normalisation of the fundamental solution. It has no Kelvin transform of functions, isolated
  singularity theorem, Gauss law for densities or multipole expansion.
- [physlib](https://github.com/leanprover-community/physlib) (Apache-2.0; read at commit d7b2585):
  `PhyslibAlpha/ClassicalMechanics/NewtonianPotential/NewtonPotential.lean` (D. Leonforte) defines
  the Newtonian potential `−G ∫ ρ(y)/‖x − y‖ dy` of a Schwartz density on `Space 3`, proves that
  it is bounded and proves Poisson's equation in the weak (distributional) form;
  `PhyslibAlpha/SpaceAndTime/Space/Surfaces/SphericalShell.lean` defines the surface measure and
  distribution of the unit sphere. There is no shell theorem, Gauss law for densities, Kelvin
  transform, isolated-singularity theorem or multipole expansion.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta; licence in its repository;
  read at commit 451f9c6): in `v1/Atlas/IntroductionToPartialDifferentialEquations/code/CM9/`
  the Kelvin reflection `x ↦ p + R²(x − p)/‖x − p‖²` of points is used to build the Green
  function of a ball in `ℝ³`, and `PoissonHarnackLiouville.lean` states Liouville's theorem for
  harmonic functions bounded on one side (some supporting statements there are `sorry`);
  `PhyslibExt/EarthScience/UniformSpherePotential.lean` takes the interior and exterior
  potentials of a uniform ball as given formulas and checks that they match at the surface;
  `MathlibExt/Analysis/Distribution/NewtonPotential.lean` and `FundamentalSolutionLaplacian.lean`
  prove that `‖y‖⁻¹` is harmonic on punctured `ℝ³` and give a tempered fundamental solution of the
  three-dimensional Laplacian. The Kelvin transform of functions is not there.
  [math-proof/lemma](https://github.com/math-proof/lemma) (read at commit eb705e1) carries a
  restructured copy of the atlas-lean `CM9` file, with the Kelvin reflection of points and the
  ball Green and Poisson kernel lemmas but without the Liouville theorem.
- [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (B. Braams; Apache-2.0; read at commit
  621d29d) proves the generating function of the Legendre polynomials
  (`DLMF.OrthogonalPolynomials.legendre_generating_function`, for `|x| ≤ 1`) and DLMF 14.7.19
  (`ferrersP_generating`), which an implementer of 5.1 may reuse.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) (B. Braams; read at commit a3d5c53):
  `CKMA/Analysis/Potential/Capacity.lean` states Newtonian capacity, equilibrium measures and
  Wiener's criterion, with an extended-real Newtonian potential of a measure; none of the
  statements here.
- The `CaffarelliKohnNirenberg` files of [lean-pool](https://github.com/LeanPool/lean-pool)
  (read at commit 6b2b998) prove estimates for the Newtonian kernel in `ℝ³` and its derivatives;
  none of the statements here. The repositories lean-CA, lean-NASC, cslib, cslib-frontier,
  formal-conjectures, Math-Formalization, MCMC and SpinGlass have no material on these
  subjects.

## Exact supplier contracts

### From Mathlib

- `EuclideanGeometry.inversion c R x = (R/dist x c)² • (x − c) + c`, with
  `EuclideanGeometry.inversion_inversion (c) (hR : R ≠ 0) (x)` and
  `EuclideanGeometry.hasFDerivAt_inversion (hx : x ≠ c)`, the derivative being
  `(R/dist x c)²` times the reflection in the hyperplane orthogonal to `x − c`
  (`Mathlib/Geometry/Euclidean/Inversion/Basic.lean`, `…/Inversion/Calculus.lean`).
- `Laplacian.laplacian` (notation `Δ`), `InnerProductSpace.HarmonicAt`,
  `InnerProductSpace.HarmonicOnNhd` (`Mathlib/Analysis/InnerProductSpace/Harmonic/Basic.lean`).
- `MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.toSphere_real_apply_univ` (total mass
  `dim E · μ(ball 0 1)`) and `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`
  (Lebesgue
  measure on `E ∖ {0}` is `σ ⊗ r^(dim E − 1) dr`), for an additive Haar measure on a
  finite-dimensional space (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`).
- `MeasureTheory.integral_prod`, `hasDerivAt_integral_of_dominated_loc_of_lip`,
  `MeasureTheory.hasSum_integral_of_dominated_convergence`.
- `Polynomial.shiftedLegendre` (`Mathlib/RingTheory/Polynomial/ShiftedLegendre.lean`).

### From Tau Ceti

- `TauCeti.newtonianKernel n x = (n(n − 2) volume.real (ball 0 1))⁻¹ * ‖x‖ ^ (2 − n)`
  (`TauCeti.newtonianKernel_def`), `TauCeti.newtonianKernel_three` (`(4π‖x‖)⁻¹`),
  `TauCeti.laplacian_newtonianKernel` (`ΔGₙ = 0` off `0`),
  `TauCeti.harmonicOnNhd_newtonianKernel_sub n a` (harmonic on `{a}ᶜ`)
  (`Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`).
- `TauCeti.contDiff_newtonianKernel_convolution`, for `f` of class `C^k` with compact support
  (`Analysis/PDE/FundamentalSolution/Euclidean/Potential.lean`), and
  `TauCeti.integral_fderiv_newtonianKernel_sub_sphere_normal`, for `n ≠ 0`, `n ≠ 2`, `r > 0`
  (`…/Euclidean/Flux.lean`).
- `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`, for `g` continuous
  on `sphere c r` (`Analysis/PDE/PoissonIntegral/Ball.lean`).
- `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq`, for `u` harmonic on
  `closedBall x₀ R` and `R ≥ 0` (`Analysis/InnerProductSpace/Harmonic/MeanValue/Basic.lean`).
- `InnerProductSpace.HarmonicOnNhd.le_three_pow_mul_of_nonneg` (harmonic and nonnegative on
  `ball c (4r)`) and `IsCompact.harnack_inequality`, for compact `K` inside a preconnected
  open `U` (`Analysis/PDE/Harnack/Basic.lean`).
- `TauCeti.SubharmonicOn.le_of_le_frontier` (bounded open `U`, `[Nontrivial E]`, continuity on the
  closure) and `InnerProductSpace.HarmonicOnNhd.subharmonicOn`
  (`Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`).
- `InnerProductSpace.HarmonicOnNhd.integral_laplacian_smul_eq_zero` (a harmonic function on an
  open set is weakly harmonic; `Analysis/Sobolev/WeakDeriv/Laplacian.lean`).
- `TauCeti.harmonicAt_comp_homothety_right_iff (a) (c) (hc : c ≠ 0)`
  (`Analysis/InnerProductSpace/Harmonic/Dilation.lean`).
- `EuclideanGeometry.contDiffAt_inversion (hx : x ≠ c)`, at every order
  (`Geometry/Euclidean/Inversion.lean`).

### From TauCetiRoadmap.SpecialFunctionsLegendre

- 2.1 `ferrersP_nat_eq_shiftedLegendre (n) (hz₁ : 1 − z ∈ slitPlane) (hz₂ : 1 + z ∈ slitPlane)`:
  `𝖯_n(z) = legP n z`, with `legP n z` Mathlib's `shiftedLegendre n` mapped to `ℂ` at
  `(1 − z)/2`.
- 2.2, the bound `|Pₙ(t)| ≤ 1` for `−1 ≤ t ≤ 1` (stated in that README; no Lean statement).
- 2.3 `hasSum_ferrersP_nat_mul_pow (hx₀ : −1 < x) (hx₁ : x < 1) (hh : ‖h‖ < 1)`:
  `Σ 𝖯_n(x) hⁿ = (1 − 2xh + h²)^(−1/2)`.

## References

- S. Axler, P. Bourdon, W. Ramey, *Harmonic Function Theory*, 2nd ed., Graduate Texts in
  Mathematics 137, Springer, 2001; the authors' free PDF at `axler.net/HFT.pdf`: Theorem 2.3 and
  Exercise 2 of Chapter 2 (pp. 32, 42), Theorem 3.9, Lemmas 3.10–3.12 and Corollary 3.14
  (pp. 50–54), Proposition 4.6 and Theorems 4.7, 4.8, 4.10, 4.11 (pp. 62–66), Theorem 9.9
  (p. 197).
- O. D. Kellogg, *Foundations of Potential Theory*, Springer, 1929 (reprinted by Ungar and
  Dover; open at archive.org): Ch. I, §4 (pp. 4–8); Ch. II, §7 (pp. 42–44); Ch. V, §§2–3, 7
  (pp. 124–125, 143); Ch. IX, §2 (pp. 231–232).
