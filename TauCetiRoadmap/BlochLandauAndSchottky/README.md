# Roadmap: the theorems of Bloch, Landau and Schottky through Ahlfors' lemma

**Summary.** This roadmap proves the classical theorems on the size of the image of a holomorphic
function, along the route Ahlfors opened in 1938: negative curvature controls holomorphic maps.
A conformal density on a plane set is a nonnegative function σ, read as the metric σ(z)|dz|; a
positive density of class C² has curvature −(Δ log σ)/σ². Ahlfors allowed densities that are only
continuous, provided every point where the density is positive carries a C² density touching it
from below with curvature at most −1 at that point. Such densities are called ultrahyperbolic.

The headline theorems are these.

* Ahlfors' lemma. An ultrahyperbolic density on the unit disc 𝔻 is at most the Poincaré density
  2/(1 − |z|²). If a holomorphic f maps 𝔻 into a set carrying an ultrahyperbolic density σ,
  then σ(f(z))|f′(z)| ≤ 2/(1 − |z|²) on 𝔻.
* Bloch's and Landau's theorems with Ahlfors' constants. Let f be holomorphic on 𝔻 with
  |f′(0)| = 1. For every R < √3/4, some open subset of 𝔻 is mapped injectively onto a disc of
  radius R. For every R < 1/2, the image f(𝔻) contains a disc of radius R.
* Schottky's theorem. For r < 1 and every C there is a bound M such that every holomorphic f
  on 𝔻 that omits 0 and 1 and has |f(0)| ≤ C satisfies |f(z)| ≤ M for |z| ≤ r.
* Montel's normality theorem. A sequence of holomorphic functions on a connected open set, all
  omitting 0 and 1, has a subsequence converging locally uniformly or tending to ∞ uniformly on
  compact sets.

The little and great Picard theorems follow from the last two and are already proved in a public
Lean development, so they are not targets here.

The roadmap rests on Mathlib's Laplacian and harmonic functions, and on Tau Ceti's Montel and
Hurwitz theorems, holomorphic logarithms on simply connected sets and the Laplacian of a
composite along a holomorphic curve.
It sits beside ConformalMappingPartII, which builds the holomorphic universal cover of a plane
domain omitting two points and its conformal radius; the routes here use no covering space.

Layer 1 proves the conformal change of the Laplacian and Ahlfors' lemma. Layer 2 applies the
lemma to two densities built from the image of f and obtains Bloch's and Landau's theorems.
Layer 3 derives Schottky's theorem from Landau's, then the
normality theorem from Schottky's.

## Conventions

* The unit disc is `ball (0 : ℂ) 1`. Holomorphy on a set is `DifferentiableOn ℂ`; the
  derivative is `deriv`.
* `Δ` is Mathlib's Laplacian on `ℂ` with its real inner product structure, so
  `Δ u = ∂²u/∂x² + ∂²u/∂y²` in the coordinates `z = x + iy`.
* A density is a function `σ : ℂ → ℝ`. A positive density that is C² near `z` has curvature at
  most `−1` at `z` exactly when `σ z ^ 2 ≤ Δ (fun w ↦ Real.log (σ w)) z`.
* `poincareDensity z = 2 / (1 - ‖z‖ ^ 2)`, the Poincaré density of the unit disc. It satisfies
  `Δ log poincareDensity = poincareDensity ^ 2` on the disc: curvature exactly −1.
* `IsUltrahyperbolicOn σ S`: `σ` is continuous and nonnegative on `S`, and every `z₀ ∈ S` with
  `σ z₀ > 0` has a supporting density `τ`: C² at `z₀`, with `0 < τ ≤ σ` near `z₀`,
  `τ z₀ = σ z₀`, and `τ z₀ ^ 2 ≤ Δ (log ∘ τ) z₀`. The supporting inequality is required on a
  whole neighbourhood of `z₀` in `ℂ`, also off `S`; this is harmless for the open sets used
  here. Ahlfors' word for such densities is "ultrahyperbolic".
* Omitting two values is stated pointwise: `f z ≠ a ∧ f z ≠ b` for every `z` of the domain.
* Tau Ceti's `TauCeti.hyperbolicLength`, in
  `TauCeti/Analysis/Complex/Conformal/Hyperbolic/Length.lean`, integrates the density
  `(1 - ‖z‖ ^ 2)⁻¹`, which is `poincareDensity z / 2` and has curvature −4. A length measured
  with `poincareDensity` is twice `hyperbolicLength`.

**Checks.**

* `Δ log (2/(1 − x² − y²)) = 4/(1 − x² − y²)²`, which is the square of the density. For the
  disc of radius `r` the density `2r/(r² − |z|²)` also has `Δ log = density²`.
* The density `1/(|w| log(C/|w|))` on `0 < |w| < C` has `Δ log = density²`: curvature −1.
* For `0 < k < 1` the density `(2/√k)/(1 − |z|²)` has `Δ log = 4/(1 − |z|²)² = k · density²`:
  curvature exactly `−k`. It exceeds the Poincaré density everywhere by the factor `1/√k > 1`, so
  it is not ultrahyperbolic, and the curvature bound in 1.2 cannot be weakened to `−k`.

## Layer 1: Ahlfors' lemma

The lemma compares an ultrahyperbolic density with the Poincaré density by the maximum principle
for the quotient of the two, applied on discs of radius below one.

### 1.1 The Laplacian of a composite with a holomorphic map

`laplacian_comp_of_analyticAt`: if `f` is analytic at `z` and `u : ℂ → ℝ` is C² at `f z`, then
`Δ (u ∘ f) z = ‖deriv f z‖ ^ 2 * Δ u (f z)`.

Route (Proved here). Apply Tau Ceti `TauCeti.JHolomorphic.laplacian_comp_eq_of_fderiv_comp_eq_neg`
with `V = ℂ`, `J x` the real-linear multiplication by `i` for every `x`, `ρ = u` and
`α x = −(fderiv ℝ u x).comp (J x)`. Its hypotheses hold: `f` is C² at `z`; the Cauchy–Riemann
equation `Df(y) i = i Df(y) 1` holds near `z`; `J x (J x v) = −v`; `α` is differentiable at
`f z` because `u` is C² there; and `(fderiv ℝ u x).comp (J x) = −α x` by definition. Since
`fderiv ℝ α p q = −D²u(p)(q, i·)`, with `v = f′(z)` (so `Df(z) 1 = v`, `Df(z) i = iv`) the lemma
gives `Δ (u ∘ f) z = D²u(v, v) + D²u(iv, iv)` at `f z`, using `D²u(v, −v) = −D²u(v, v)` and the
symmetry of `D²u`. If `v = 0` both sides vanish. Otherwise `v/|v|, iv/|v|` is an orthonormal basis
of `ℂ` over `ℝ`, and `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis` gives
`D²u(v, v) + D²u(iv, iv) = |v|² Δu(f z)`.

**Checks.**

* `u(w) = |w|²` (`Δu = 4`) and `f(z) = z²`: `u ∘ f = |z|⁴` has `Δ = 16|z|² = |2z|² · 4`.
* `u(w) = Re w` is harmonic and `Re(f)` is harmonic: both sides are `0`.
* `f(z) = 2z`, `u(w) = |w|²`: `u ∘ f = 4|z|²` has `Δ = 16 = |2|² · 4`.

*Needs:* Tau Ceti `TauCeti.JHolomorphic.laplacian_comp_eq_of_fderiv_comp_eq_neg`; Mathlib
`InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`.

### 1.2 Ahlfors' lemma on the disc

`ahlfors_lemma`: if `IsUltrahyperbolicOn σ (ball 0 1)`, then `σ z ≤ poincareDensity z` for every
`z` in the unit disc.

Route (Proved here; Ahlfors' argument as presented in Simonič, Theorem 8). Fix `0 < r < 1` and
put `μ_r(z) = 2r/(r² − |z|²)` on the open disc of radius `r`; by the Check of the Conventions,
`Δ log μ_r = μ_r²`. The quotient `u = σ/μ_r` is continuous and nonnegative on the closed disc
`|z| ≤ s` for every `s < r`, and `σ` is bounded on `|z| ≤ r` (continuity on a compact subset of
the unit disc) while `μ_r → ∞` at `|z| = r`; so `u` attains its maximum over `|z| < r` at some
`z₀`. If `σ(z₀) = 0` then `u ≡ 0`. Otherwise let `τ` support `σ` at `z₀`. Near `z₀`,
`log τ − log μ_r ≤ log σ − log μ_r ≤ log u(z₀)`, with equality at `z₀`, so the C² function
`v = log τ − log μ_r` has a local maximum at `z₀`. Its second derivatives along the directions `1`
and `i` are then nonpositive at `z₀` (each restriction `t ↦ v(z₀ + te)` has a local maximum at
`0`), so `Δ v(z₀) ≤ 0`, that is `Δ log τ (z₀) ≤ Δ log μ_r (z₀) = μ_r(z₀)²`. With
`τ(z₀)² ≤ Δ log τ (z₀)` this gives `σ(z₀) = τ(z₀) ≤ μ_r(z₀)`, so `u ≤ 1` on `|z| < r`. Letting
`r → 1` gives `σ(z) ≤ 2/(1 − |z|²)`.

**Checks.**

* `σ = poincareDensity` is ultrahyperbolic (it supports itself) and the inequality is equality.
* `σ ≡ 0` is ultrahyperbolic and the conclusion holds trivially.
* For holomorphic `g : 𝔻 → 𝔻`, the density `2|g′(z)|/(1 − |g(z)|²)` is ultrahyperbolic (1.3),
  and 1.2 is then the Schwarz–Pick inequality `|g′(z)| ≤ (1 − |g(z)|²)/(1 − |z|²)`, which Tau
  Ceti proves as `TauCeti.norm_deriv_div_one_sub_norm_sq_le`.

*Needs:* Mathlib `InnerProductSpace.laplacian_eq_iteratedFDeriv_complexPlane` (the Laplacian as
the sum of the second derivatives along `1` and `i`).

### 1.3 The Ahlfors–Schwarz lemma for maps

`ahlfors_schwarz`: let `IsUltrahyperbolicOn σ Ω` and let `f` be holomorphic on the unit disc with
`MapsTo f (ball 0 1) Ω`. Then `σ (f z) * ‖deriv f z‖ ≤ poincareDensity z` on the unit disc.

Route (Proved here; Simonič, the pullback paragraph before Theorem 8 and Theorem 8). Put
`λ(z) = σ(f(z)) |f′(z)|`. It is continuous and nonnegative on the disc. At a point `z₀` with
`λ(z₀) > 0` we have `f′(z₀) ≠ 0` and `σ(f(z₀)) > 0`; let `τ` support `σ` at `f(z₀)` and put
`τ̃(z) = τ(f(z)) |f′(z)|`. Near `z₀`, `f′ ≠ 0`, so `τ̃` is C² at `z₀`, and `0 < τ̃ ≤ λ` near `z₀`
by continuity of `f`, with equality at `z₀`. Write `log τ̃ = (log τ) ∘ f + log |f′|`. The second
term is harmonic near `z₀` (Mathlib `AnalyticAt.harmonicAt_log_norm`, since `f′` is analytic and
nonzero there), and 1.1 gives `Δ((log τ) ∘ f)(z₀) = |f′(z₀)|² Δ log τ (f(z₀))`. Hence
`Δ log τ̃ (z₀) ≥ |f′(z₀)|² τ(f(z₀))² = τ̃(z₀)²`. So `λ` is ultrahyperbolic on the disc, and 1.2
applies.

**Checks.**

* `Ω` the unit disc, `σ = poincareDensity` and `f(z) = z²`: the conclusion reads
  `2|z|·2/(1 − |z|⁴) ≤ 2/(1 − |z|²)`, i.e. `2|z| ≤ 1 + |z|²`, true.
* `f` constant: the left side is `0`.

*Needs:* Layer 1, the Laplacian of a composite with a holomorphic map; Layer 1, Ahlfors' lemma on
the disc; Mathlib `AnalyticAt.harmonicAt_log_norm`.

### Examples

* The Schwarz–Pick inequality as the case `Ω = 𝔻`, `σ = poincareDensity` of 1.3; Tau Ceti
  proves it as `TauCeti.norm_deriv_div_one_sub_norm_sq_le`.
* The punctured disc `0 < |w| < C` with the density `1/(|w| log(C/|w|))` of curvature −1: 1.3
  bounds `|f′(0)|` for maps of 𝔻 into it by `2|f(0)| log(C/|f(0)|)`.

### Dependencies

Mathlib's Laplacian and harmonic functions; Tau Ceti's Laplacian of a composite along a
`J`-holomorphic curve.

## Layer 2: the theorems of Bloch and Landau

Both theorems apply Layer 1 to a density that is large where the image of `f` is thin. The
constants are those of Ahlfors (1938), as presented in Simonič, §5.1.

### 2.1 Bloch's theorem

`bloch_theorem`: let `f` be holomorphic on the unit disc with `‖deriv f 0‖ = 1`. For every
`R < √3/4` there are an open `S ⊆ ball 0 1` and a centre `c` with `InjOn f S` and
`f '' S = ball c R`.

Route (Simonič, §5.1, after Ahlfors). First let `f` be holomorphic on a neighbourhood of the
closed disc with `|f′(0)| = 1`. For `z ∈ 𝔻` with `f′(z) ≠ 0` let `ρ(z)` be the supremum of the
radii `t` such that the local inverse of `f` sending `f(z)` to `z` continues holomorphically to
`D(f(z), t)` with values in `𝔻`; the continued inverse maps that disc onto an open set on which
`f` is injective, so `D(f(z), ρ(z))` is a schlicht disc. Put `ρ(z) = 0` where `f′(z) = 0`, and
let `b = sup ρ`, finite since `f(𝔻)` is bounded. Fix `A` with `A² > 3b`, let
`μ_A(ζ) = 2A/(A² − |ζ|²)` on `|ζ| < A` (so `Δ log μ_A = μ_A²`, by the first Check of the
Conventions), and put `λ(z) = A |f′(z)| / (√ρ(z) (A² − ρ(z)))` where `f′(z) ≠ 0`. Near a critical
point `z₁` of order `n ≥ 2` write `f = f(z₁) + φⁿ` with `φ` biholomorphic near `z₁` and
`φ(z₁) = 0`; then `ρ = |φ|ⁿ` nearby, and off `z₁`
`λ = A n |φ|^(n/2 − 1) |φ′| / (A² − |φ|ⁿ)`. At `z₁` put `λ(z₁)` equal to the limit of this
expression: `2 |φ′(z₁)| / A` when `n = 2` and `0` when `n ≥ 3`. With this value `λ` is continuous
at every critical point. When `n ≥ 3`, `λ(z₁) = 0` and no supporting density is needed at `z₁`.
When `n = 2`, `λ = μ_A(φ) |φ′|` on a whole neighbourhood of `z₁`, `z₁` included; this density
is C², positive, and by 1.1 and the harmonicity of `log |φ′|` its `Δ log` equals its square, so
it is its own supporting density at `z₁`. At a noncritical `z₀`, the obstruction on the circle
`|w − f(z₀)| = ρ(z₀)` is a value `w*` that is a critical value or a boundary value `f(s₀)` with
`|s₀| = 1`; for `z` near `z₀`, `ρ(z) ≤ |f(z) − w*|`. Since `x ↦ x (A² − x)²` is increasing on
`[0, A²/3]`, the density `A |f′(z)| / (√|f(z) − w*| (A² − |f(z) − w*|))` supports `λ` at `z₀`.
It equals `μ_A(ψ(z)) |ψ′(z)|`, where `ψ` is a holomorphic branch of `√(f − w*)` near `z₀`; by
1.1 and the harmonicity of `log |ψ′|`, its `Δ log` equals its square: curvature −1. Thus `λ` is
ultrahyperbolic and 1.2 at `0` gives `A ≤ 2 √ρ(0) (A² − ρ(0)) ≤ 2 √b (A² − b)`. Letting
`A² ↓ 3b` gives `3b ≤ 16 b³`, so `b ≥ √3/4`, and every `R < √3/4` is the radius of a schlicht
disc. For `f` only holomorphic on `𝔻`, apply this to `f_s(z) = f(sz)/s` with `s < 1`: a schlicht
disc of `f_s` of radius `R′` gives one of `f` of radius `sR′`, and `sR′ > R` for `s` and `R′`
close to `1` and `√3/4`.

**Checks.**

* `(A² − x)(A² − 3x)` is the derivative of `x (A² − x)²`; the equation `3b = 4b (2b)²` has the
  positive root `b = √3/4`.
* `A |v| / (√t (A² − t))` with `t = |w − w*|` is `μ_A(√(w − w*)) |d√(w − w*)/dw|`: both are
  `2A/(A² − t) · 1/(2√t)`.
* `f(z) = z`: the whole disc is a schlicht disc of radius `1 ≥ √3/4`.

*Needs:* Layer 1, the Laplacian of a composite with a holomorphic map; Layer 1, Ahlfors' lemma on
the disc; Mathlib `AnalyticAt.harmonicAt_log_norm`; Tau Ceti
`TauCeti.exists_differentiableOn_eqOn_exp_comp` (the square-root branch `ψ`, and the `n`-th root
that gives `φ`); Mathlib `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (the local form
`f − f(z₁) = (z − z₁)ⁿ g` with `g(z₁) ≠ 0` at a critical point), `HasStrictDerivAt.localInverse`
and `HasStrictDerivAt.to_localInverse` (the local inverse at a noncritical point); its
continuation along a disc is proved by the implementer.

### 2.2 Landau's theorem

`landau_theorem`: let `f` be holomorphic on the unit disc with `‖deriv f 0‖ = 1`. For every
`R < 1/2` there is `c` with `ball c R ⊆ f '' ball 0 1`.

Route (Simonič, Theorem 9 and its proof, after Ahlfors). Let `Ω = f(𝔻)`, open by the open
mapping theorem. If `Ω` contains discs of every radius there is nothing to prove; otherwise
`ℓ = sup_{w ∈ Ω} dist(w, ℂ \ Ω)` is finite and positive. Fix `C > e ℓ` and put
`σ(w) = 1/(δ(w) log(C/δ(w)))` with `δ(w) = dist(w, ℂ \ Ω)`; it is continuous and positive on
`Ω`. At `w₀ ∈ Ω` choose `s₀ ∉ Ω` with `|w₀ − s₀| = δ(w₀)`. Then `δ(w) ≤ |w − s₀|` and, as
`x ↦ x log(C/x)` is increasing on `(0, C/e)`, the density `1/(|w − s₀| log(C/|w − s₀|))`
supports `σ` at `w₀`. Its curvature is −1: with `t = |w − s₀|` and `L = log(C/t)`, `log t` and
`L` are harmonic off `s₀`, `Δ log L = −|∇L|²/L² = −1/(t² L²)`, so
`Δ log(1/(t L)) = 1/(t² L²)`, the square of the density. By 1.3 at `z = 0`,
`σ(f(0)) ≤ 2`, i.e. `δ₀ log(C/δ₀) ≥ 1/2` for `δ₀ = δ(f(0)) ≤ ℓ`, hence `ℓ log(C/ℓ) ≥ 1/2`.
Letting `C ↓ e ℓ` gives `ℓ ≥ 1/2`, so for `R < 1/2` some `w ∈ Ω` has `ball w R ⊆ Ω`.

**Checks.**

* The derivative of `x log(C/x)` is `log(C/x) − 1`, positive exactly for `x < C/e`.
* `f(z) = z`: the image is the unit disc itself, of radius `1 ≥ 1/2`.

*Needs:* Layer 1, the Ahlfors–Schwarz lemma for maps; Mathlib
`AnalyticOnNhd.is_constant_or_isOpen` and `DifferentiableOn.analyticOnNhd` (the open mapping
theorem).

### Examples

* For `f` holomorphic on a disc `D(a, s)` with `f′(a) ≠ 0`, rescaling `z ↦ (f(a + sz) − f(a))/
  (s f′(a))` gives image discs of every radius below `s |f′(a)|/2`.
* Bloch functions: if `f(𝔻)` contains no disc of radius `ρ`, then `(1 − |z|) |f′(z)| ≤ 2ρ` on
  `𝔻` (2.2 applied to the rescaling at `z` on the disc `D(z, 1 − |z|)`). Layer 3 uses this.

### Dependencies

Layer 1 only.

## Layer 3: Schottky and Montel

### 3.1 Schottky's theorem

`schottky`: for `r < 1` and any `C` there is `M` such that every `f` holomorphic on the unit disc,
omitting `0` and `1` there, with `‖f 0‖ ≤ C`, satisfies `‖f z‖ ≤ M` for `‖z‖ ≤ r`.

Route (Proved here; the statement is Simonič, Theorem 11, on the disc of radius `R`, which reduces
to this one by scaling). Put `C′ = max(C, 3/2)` and `a = f(0)`.

*Case `1/2 ≤ |a| ≤ C′`.* The disc is convex, hence simply connected (Tau Ceti
`Convex.isSimplyConnected`), so Tau Ceti `TauCeti.exists_differentiableOn_eqOn_exp_comp` gives a
holomorphic `L` with `exp ∘ L = f`; subtracting a multiple of `2πi`, `Im L(0) ∈ (−π, π]`. Put
`F = L/(2πi)`, so `f = exp(2πi F)`, and `|F(0)| ≤ κ = (log(2C′) + π)/(2π)`. Since `f ≠ 1`, `F`
takes no integer value, so `F` and `F − 1` have holomorphic square roots `s₁, s₂` (the same Tau
Ceti theorem, `s = exp(½ log)`). Put `G = s₁ − s₂`; then `G (s₁ + s₂) = F − (F − 1) = 1`, so
`G ≠ 0`, `1/G = s₁ + s₂`, and `G` has a holomorphic logarithm `H` with `Im H(0) ∈ (−π, π]`.
From `cosh H = (G + 1/G)/2 = s₁` we get `F = cosh² H`. For `n ≥ 1` and `m ∈ ℤ`
the value `h(n, m) = ± log(√n + √(n−1)) + iπm` has `cosh² h(n, m) = n`, so `H` omits every
`h(n, m)`: otherwise `f = exp(2πi n) = 1`. The real numbers `log(√n + √(n−1)) = arcosh √n`
increase from `0` with gaps
at most `log(1 + √2)` (the derivative `1/(2√t √(t−1))` of `arcosh √t` decreases), so every closed
disc of radius `h* = ½ √(log²(1 + √2) + π²) < 1.64` meets the set of all `h(n, m)`, and `H(𝔻)`
contains no disc of radius larger than `h*`. By the Bloch-function bound in the Examples of
Layer 2 (Landau's
theorem 2.2 rescaled; trivial where `H′(z) = 0`), `(1 − |z|) |H′(z)| ≤ 2h* < 4`, and integrating
along the radius, `|H(z)| ≤ |H(0)| + 4 log(1/(1 − r))` for `|z| ≤ r`. At the centre,
`|s₁(0)|, |s₂(0)| ≤ √(κ + 1)`, so `|G(0)|` and `|1/G(0)|` are at most `2 √(κ + 1)` and
`|H(0)| ≤ log(2 √(κ + 1)) + π`. Finally `|F| = |cosh H|² ≤ e^(2|H|)` and
`|f| = |exp(2πi F)| ≤ exp(2π |F|)`, which bounds `|f(z)|` on `|z| ≤ r` by
`M₀ = exp(2π exp(2 (log(2 √(κ + 1)) + π + 4 log(1/(1 − r)))))`, depending only on `r` and `C`.

*Case `|a| < 1/2`.* Then `1 − f` omits `0` and `1`, and `1/2 < |1 − a| < 3/2 ≤ C′`; the first
case bounds `|1 − f|` by `M₀`, so `|f| ≤ 1 + M₀`.

*Case `|a| > C′`* does not occur. So `M = 1 + M₀` works.

**Checks.**

* `f_N(z) = e^(Nz)` omits only `0`, has `|f_N(0)| = 1`, and `|f_N(1/2)| = e^(N/2)` is unbounded
  in `N`: omitting one value does not suffice.
* `cosh(log(√n + √(n−1))) = √n` for `n = 1, …, 7` and `cosh(h + iπ) = −cosh h`, exactly; the first
  gaps are `log(1 + √2) ≈ 0.8814`, `0.2648`, `0.1707`, and `h* ≈ 1.6314`.

*Needs:* Layer 2, Landau's theorem; Tau Ceti `TauCeti.exists_differentiableOn_eqOn_exp_comp`,
`Convex.isSimplyConnected`.

### 3.2 Montel's theorem for families omitting two values

`montel_omitting_two_values`: let `U` be open and preconnected and `f n` holomorphic on `U`,
omitting `0` and `1` there, for every `n`. Then some subsequence `f (φ n)` either converges
locally uniformly on `U` or satisfies: for every compact `K ⊆ U` and every `M`, eventually
`M ≤ ‖f (φ n) z‖` for all `z ∈ K`.

Route (Proved here; Simonič, Theorem 13; its proof argues on a disc about each point, and the
globalisation is written out here). If `U` is empty the first alternative holds. Otherwise fix
`z* ∈ U`.

*Boundedness spreads.* Suppose `|g_n(w)| ≤ C` for all `n` at some `w ∈ U`, where each `g_n` is
holomorphic on `U` and omits `0` and `1`. If `D(w, 2δ) ⊆ U`, then 3.1 applied to
`z ↦ g_n(w + 2δz)` with `r = 1/2` bounds all `g_n` on `D(w, δ)` by one constant. Hence the set
of points of `U` at which `(g_n)` is bounded is open, and it is closed in `U`: if `z₁ ∈ U` is a
limit of such points, choose `D(z₁, 3δ) ⊆ U` and such a point `w` with `|w − z₁| < δ`; then
`D(w, 2δ) ⊆ U` and `z₁ ∈ D(w, δ)`. As `U` is connected, the sequence is bounded at every point,
and then locally bounded on `U`.

*Case 1: `(f_n(z*))` has a bounded subsequence.* Along it the sequence is locally bounded on `U`,
and Tau Ceti `TauCeti.montel` gives a further subsequence converging locally uniformly.

*Case 2: `|f_n(z*)| → ∞` along a subsequence.* The functions `1/f_n` are holomorphic on `U` and
omit `0` and `1`, and `1/f_n(z*) → 0`. By Case 1 a further subsequence converges locally
uniformly to some `h`, holomorphic by Mathlib `TendstoLocallyUniformlyOn.differentiableOn`, with
`h(z*) = 0`. The `1/f_n` have no zeros, so by Tau Ceti `TauCeti.hurwitz` either `h` has no zero
on `U` or `h ≡ 0`; the first is excluded by `h(z*) = 0`. On a compact `K ⊆ U`, uniform
convergence of `1/f_n` to `0` gives `|f_n| ≥ M` on `K` eventually.

**Checks.**

* Connectedness is needed: on `U = D(0,1) ∪ D(3,1)` let `f_n = 2` on the first disc and `n + 2`
  on the second. They omit `0` and `1`; no subsequence converges at `3` or tends to `∞` at `0`.
* `f_n = n + 2` (constant): the second alternative. `f_n = 2 + 1/n`: the first, with limit `2`.
* `f_n(z) = e^(nz)` on the unit disc omits only `0`; it is bounded at points with `Re z < 0` and
  unbounded at points with `Re z > 0`, so neither alternative holds: omitting two values is
  needed.

*Needs:* Layer 3, Schottky's theorem; Tau Ceti `TauCeti.montel`, `TauCeti.hurwitz`; Mathlib
`TendstoLocallyUniformlyOn.differentiableOn`.

### Examples

* The little Picard theorem: if an entire `g` omits `0` and `1`, then 3.1 with `r = 1/2` and
  `C = |g(0)|`, applied to `z ↦ g(2Rz)`, bounds `g` on `|z| ≤ R` independently of `R`, so `g` is
  constant by Liouville's theorem. For `e^z` the omitted value `0` is therefore the only one.
* The great Picard theorem: if `f` is holomorphic on `0 < |z| < R` and omits `0` and `1`, apply
  3.2 to `z ↦ f(2^(−n) z)` on the annulus `R/4 < |z| < R`. A convergent subsequence bounds `f` on
  the circles `|z| = 2^(−n_k) R/2`, and the maximum modulus principle bounds it between them, so
  the singularity is removable; a divergent one does the same for `1/f`, so `f` has a pole or a
  removable singularity.

### Dependencies

Layer 2, Landau's theorem (through the Bloch-function bound); Tau Ceti's Montel and Hurwitz
theorems and holomorphic logarithms.

## Scope and ownership

Owned here: ultrahyperbolic densities and Ahlfors' lemma on the disc and for maps, Bloch's and
Landau's theorems with Ahlfors' constants `√3/4` and `1/2`, Schottky's theorem for every radius
`r < 1` and every bound `C` on `|f(0)|`, and the normality theorem for families omitting two
values.

Already in the libraries, and used rather than restated: the Schwarz lemma (Mathlib
`Complex.norm_deriv_le_one_of_mapsTo_ball`, which 1.2 generalises), the infinitesimal
Schwarz–Pick inequality (Tau Ceti `TauCeti.norm_deriv_div_one_sub_norm_sq_le`, which is the
Schwarz–Pick case of 1.3), Montel's theorem for locally bounded families (Tau Ceti
`TauCeti.montel`), Hurwitz's theorem (`TauCeti.hurwitz`), holomorphic logarithms on simply
connected sets, and the Laplacian of a composite along a holomorphic curve
(`TauCeti.JHolomorphic.laplacian_comp_eq_of_fderiv_comp_eq_neg`).

Left to other roadmaps. ConformalMappingPartII, Layer 1, builds the holomorphic universal cover
`PointedCover Ω a` of a connected open plane set omitting two points and the conformal radius
`R(Ω, a)`, and its §1.4 (extremality of the pointed cover) states `|φ′(0)| ≤ R(Ω, a)` for
holomorphic `φ : 𝔻 → Ω` with `φ(0) = a`. For `Ω = ℂ \ {0, 1}` that is Landau's theorem on the
radius of convergence of `a₀ + a₁ z + …` omitting `0` and `1`, in its sharp form; it is not
restated here. The routes here use neither the modular function nor any covering space. The
little and great Picard theorems are not targets (see the Examples of Layer 3 and the next
paragraph). Not treated: explicit hyperbolic metrics on the twice-punctured plane and the
sharp constants of Schottky's theorem, Zalcman's rescaling lemma and the spherical derivative,
meromorphic families and the meromorphic forms of Montel's and Picard's theorems, Julia's
refinement of the great Picard theorem, the exact values of the Bloch and Landau constants, and
Kobayashi hyperbolicity.

**Prior formalization.** Public formal developments prove some of these results or weaker forms
of them; none proves Ahlfors' lemma, the constants `√3/4` and `1/2`, Schottky's theorem for every
`r < 1` and every `C`, or the normality theorem for families omitting two values.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta, read at commit `841bf7f5f`),
  without `sorry` in the two files concerned. `MathlibExt/Analysis/Complex/Bloch.lean` proves
  `bloch`: for `f` holomorphic on the open unit disc with `deriv f 0 = 1` there is a schlicht disc
  `f '' V = ball w (1/128)` with `V` open and connected; 2.1 asks for every radius below `√3/4`.
  `MathlibExt/Analysis/Complex/GreatPicard.lean` proves `littlePicard` (a nonconstant entire
  function omits at most one value) and `greatPicard` (at an essential isolated singularity at
  most one value is taken only finitely often near the centre); its private lemmas include the
  omitted-value form (a function holomorphic on a punctured ball omitting two values has a limit
  or tends to `∞` in norm) and Schottky's bound for `|g(ζ₀)| ≤ 1` on the closed disc of half the
  radius, proved by the `cosh²`-grid argument of the route of 3.1 with Bloch's theorem in place of
  Landau's. The two Picard theorems are therefore not targets here.
- [math-proof/lemma](https://github.com/math-proof/lemma) (read at commit `eb705e14d`):
  `Lemma/Real/Complex/GreatPicard.lean` is a copy of the atlas-lean file above, credited to it.
- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Google DeepMind,
  read at commit `77fb06af3`): `FormalConjectures/Wikipedia/Bloch.lean` defines the Bloch radius
  and the Bloch, univalent Bloch and Landau constants as suprema, and states without proof the
  lower bounds `√3/4 + 2·10⁻⁴` (Chen and Gauthier) for the Bloch constant and `1/2 + 10⁻³³⁵`
  (Yanagihara) for the Landau constant, the upper bounds and the open exact values. Those lower
  bounds, if proved, imply 2.1 and 2.2, which are stated pointwise here without a constant
  defined by a supremum.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) by Bastiaan Braams (read at commit
  `a3d5c532c`): `CKMA/Analysis/Complex/PlaneApproximation.lean` states `CKMA.great_picard`, the
  infinitely-often form, without proof.
- [lean-CA](https://github.com/bjbraams/lean-CA) by Bastiaan Braams (read at commit `bf70bd0a6`)
  proves Montel's theorem for locally bounded families (`ComplexAnalysis/Montel.lean`) and
  defines the spherical derivative and the chordal metric; it has nothing on families omitting
  values.
- Outside Lean, the Isabelle/HOL theory `HOL-Complex_Analysis.Great_Picard`, ported by L. C.
  Paulson from J. Harrison's HOL Light, proves Schottky's theorem with an explicit bound for
  functions holomorphic on the closed unit disc, Landau's theorem on the radius of convergence,
  and the little and great Picard theorems.

## Exact supplier contracts

### From Mathlib

* `InnerProductSpace.laplacian_eq_iteratedFDeriv_complexPlane (f : ℂ → F) : Δ f = fun x ↦
  iteratedFDeriv ℝ 2 f x ![1, 1] + iteratedFDeriv ℝ 2 f x ![Complex.I, Complex.I]`
  (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`).
* `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis (f : E → F)
  (v : OrthonormalBasis ι ℝ E) : Δ f = fun x ↦ ∑ i, iteratedFDeriv ℝ 2 f x ![v i, v i]`, for a
  finite-dimensional real inner product space `E` (same file).
* `AnalyticAt.harmonicAt_log_norm`: `AnalyticAt ℂ f z → f z ≠ 0 →
  HarmonicAt (fun x ↦ Real.log ‖f x‖) z` (`Mathlib/Analysis/InnerProductSpace/Harmonic/
  Constructions.lean`).
* `TendstoLocallyUniformlyOn.differentiableOn`: a locally uniform limit on an open set of
  eventually holomorphic functions is holomorphic (`Mathlib/Analysis/Complex/
  LocallyUniformLimit.lean`).
* `Complex.norm_deriv_le_one_of_mapsTo_ball` (the Schwarz lemma; cited in Scope, not used).
* `AnalyticOnNhd.is_constant_or_isOpen`: for `g` analytic on a neighbourhood of each point of a
  preconnected `U`, either `g` is constant on `U` or `g '' s` is open for every open `s ⊆ U`
  (`Mathlib/Analysis/Complex/OpenMapping.lean`).
* `DifferentiableOn.analyticOnNhd`: holomorphic on an open set implies analytic there
  (`Mathlib/Analysis/Complex/CauchyIntegral.lean`).
* `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff`: an analytic `f` not eventually zero at
  `z₀` is `(z − z₀) ^ n • g z` near `z₀` with `g` analytic at `z₀` and `g z₀ ≠ 0`
  (`Mathlib/Analysis/Analytic/IsolatedZeros.lean`).
* `HasStrictDerivAt.localInverse`, `HasStrictDerivAt.to_localInverse`: for `HasStrictDerivAt f f' a`
  with `f' ≠ 0`, a local inverse with strict derivative `f'⁻¹` at `f a`
  (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/Deriv.lean`).

### From Tau Ceti

* `TauCeti.JHolomorphic.laplacian_comp_eq_of_fderiv_comp_eq_neg`
  (`TauCeti/Geometry/Symplectic/JHolomorphic/MaximumPrinciple.lean`): for `u : ℂ → V` C² at `z`
  with `fderiv ℝ u y I = J (u y) (fderiv ℝ u y 1)` near `z`, `ρ` C² at `u z`, `α` differentiable
  at `u z`, `J x ∘ J x = −1` and `(fderiv ℝ ρ x).comp (J x) = −α x` near `u z`:
  `Δ (ρ ∘ u) z = fderiv ℝ α (u z) (Du 1) (Du I) − fderiv ℝ α (u z) (Du I) (Du 1)` with
  `Du = fderiv ℝ u z`.
* `TauCeti.norm_deriv_div_one_sub_norm_sq_le`
  (`TauCeti/Analysis/Complex/Conformal/SchwarzPick/Derivative.lean`): for `f` holomorphic on the
  unit disc and mapping it into itself, `‖deriv f z‖ / (1 - ‖f z‖ ^ 2) ≤ 1 / (1 - ‖z‖ ^ 2)` on
  the disc (cited in Scope, in the Checks of 1.2 and in the Examples of Layer 1; not used in a
  route).
* `TauCeti.exists_differentiableOn_eqOn_exp_comp` (`TauCeti/Analysis/Complex/BranchLogRoot.lean`):
  on a simply connected open `U`, a holomorphic `g` with `0 ∉ g '' U` has a holomorphic `f` with
  `EqOn (exp ∘ f) g U`.
* `Convex.isSimplyConnected` (`TauCeti/Analysis/Convex/SimplyConnected.lean`): a nonempty convex
  set is simply connected.
* `TauCeti.montel` (`TauCeti/Analysis/Complex/Conformal/Montel/Basic.lean`): on open `Ω`, a
  sequence of holomorphic maps with `IsLocallyBoundedOn F Ω` into a proper space has a strictly
  increasing `φ` and a holomorphic `g` with `TendstoLocallyUniformlyOn (fun n ↦ F (φ n)) g atTop Ω`.
* `TauCeti.hurwitz` (`TauCeti/Analysis/Complex/Conformal/Hurwitz.lean`): on open preconnected `Ω`,
  a locally uniform limit `g` of eventually holomorphic functions that are frequently nowhere
  zero satisfies `(∀ z ∈ Ω, g z ≠ 0) ∨ (∀ z ∈ Ω, g z = 0)`.

## References

* L. V. Ahlfors, An extension of Schwarz's lemma, Trans. Amer. Math. Soc. 43 (1938), 359–364.
* A. Simonič, The Ahlfors lemma and Picard's theorems, arXiv:1506.07019v1 (2015): Theorem 8
  (Ahlfors' lemma), §5.1 (Bloch's theorem with `√3/4`), Theorem 9 (Landau's theorem with `1/2`),
  Theorem 11 (Schottky's theorem), Theorem 13 (normality theorem).
