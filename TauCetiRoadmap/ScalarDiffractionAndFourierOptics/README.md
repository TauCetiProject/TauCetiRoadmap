# Roadmap: scalar diffraction and Fourier optics

**Summary.** Scalar diffraction theory describes a monochromatic wave `U(x) e^(−iωt)` in a
homogeneous medium by a complex amplitude `u` on `ℝ³` that solves the Helmholtz equation
`Δu + k²u = 0`, where `k` is the wave number. This roadmap proves the exact integral formulas of
the theory and the approximations of optics with explicit error bounds.

Headline theorems:

- **Helmholtz–Kirchhoff.** A solution in a bounded domain is determined inside by its boundary
  values and normal derivative: `u(x) = ∫ (Φ_k(x − y) ∂_ν u(y) − u(y) ∂_ν Φ_k(x − y)) dσ(y)`,
  where `Φ_k(x) = e^(ik|x|)/(4π|x|)` is the outgoing fundamental solution, for every complex `k`.
- **Rayleigh–Sommerfeld.** In a half-space, a solution that is continuous up to the boundary plane
  and satisfies the Sommerfeld radiation condition is the first Rayleigh–Sommerfeld integral of
  its values on the plane, `u(x) = ∫ z (1 − ikR) e^(ikR)/(2πR³) u(y) dy`, with `z` the height of
  `x` and `R = |x − y|`. Conversely, that integral of integrable data solves the equation, takes
  the data as boundary values and radiates when the data have bounded support.
- **Angular spectrum.** The same field is a superposition of plane waves,
  `u(x) = ∫ ĝ(ξ) e^(2πi⟨ξ, x⟩) e^(iγz) dξ` with `γ = √(k² − 4π²|ξ|²)`, propagating for
  `2π|ξ| ≤ k` and evanescent beyond. Its kernel form is Weyl's expansion of the spherical wave.
- **Fresnel and Fraunhofer.** For data supported in a disc of radius `ρ`, the field differs from
  the Fresnel integral by an explicit bound of order `1/z²` as the height `z` grows, and in a direction `θ` at distance
  `r ≥ 2ρ` from the far-field pattern `(k cos ϑ/(2πi)) (e^(ikr)/r) ∫ g(y) e^(−ik⟨θ, y⟩) dy`, where
  `ϑ` is the angle between `θ` and the normal, by at most `(8 + 10|k|ρ + k²ρ²) ‖g‖₁/(2πr²)`.
- **Airy pattern.** A circular aperture of radius `a` gives the far-field amplitude
  `πa² · 2J₁(t)/t` with `t = ka sin ϑ`, with the same error bound.

The proofs rest on Mathlib's divergence theorem on boxes, its Fourier transform, Gaussian integrals
and holomorphic functions, and on the half-space Poisson kernel of Tau Ceti: the Rayleigh–Sommerfeld
kernel is that Poisson kernel times `(1 − ikR) e^(ikR)`, so the case `k = 0` is the Poisson
integral, and the boundary values follow from Tau Ceti's theorem on the Poisson integral. The
Fourier transform of a radial function, from the roadmap on Bessel functions and motion groups,
turns the transform of a disc into `J₁`.

Layer 1 is the fundamental solution and the Helmholtz–Kirchhoff formula on an abstract domain that
satisfies the divergence theorem. Layer 2 is the half-space: the first Rayleigh–Sommerfeld
integral, its boundary values, the radiation condition and the representation theorem. Layer 3 is
Weyl's identity and the angular spectrum. Layer 4 gives the Fresnel and Fraunhofer approximations
with explicit errors and the Airy pattern.

## Conventions

- **Space.** `ℝ³` is `EuclideanSpace ℝ (Fin 3)`. A half-space is `{x | 0 < ⟪v, x⟫}` for a unit
  vector `v`, as in Tau Ceti's half-space Poisson kernel; `z = ⟪v, x⟫` is the height of `x`. Its
  boundary plane is the subtype `(ℝ ∙ v)ᗮ` with its Lebesgue measure (`volume`), and data `g` are
  functions on that subtype. For `x` in `ℝ³`, `x_∥ = x − ⟪v, x⟫ v` is its foot on the plane.
- **Wave number.** Layer 1 allows every complex `k`; Layers 2 and 4 every real `k`; Layer 3 needs
  `k ≥ 0`, for which the branch of `γ` below is chosen (see the Check of 3.1).
- **Kernels.** `Φ_k(x) = e^(ik‖x‖) · N(x)` with `N = TauCeti.newtonianKernel 3`, that is
  `N(x) = 1/(4π‖x‖)` for `x ≠ 0` and `N(0) = 0`. The Rayleigh–Sommerfeld kernel is
  `K_k(x, y) = P(x, y) (1 − ikR) e^(ikR)` with `R = ‖y − x‖` and
  `P = TauCeti.halfSpacePoissonKernel 3`, so `K_k(x, y) = z (1 − ikR) e^(ikR)/(2πR³)`. For `x` in
  the open half-space and `y` on the plane, `K_k(x, y) = −2 ∂_v Φ_k(x − y)`, the derivative taken in
  `x` along `v`.
- **Fourier transform.** On the plane, `𝓕g(ξ) = ∫ g(y) e^(−2πi⟪y, ξ⟫) dy` (Mathlib's `𝓕`).
  The axial wave number is `γ(k, s) = √(k² − s²)` for `s ≤ k` and `i √(s² − k²)` for `s > k`.
- **Integrals.** Bochner integrals; every statement that equates a field with an integral states
  the integrability it needs or derives it from its hypotheses. The Airy amplitude is
  `Λ(t) = 2J₁(t)/t` for `t ≠ 0` and `Λ(0) = 1`, with Mathlib's `Complex.besselJ 1`.
- **Normals.** In 1.2, `σ` is a finite measure carried by the boundary and `ν` a measurable field of
  vectors of length at most one; for a box they are the surface measure of the faces and the outer
  unit normal. `∂_ν f(y)` is `fderiv ℝ f y (ν y)`.

## Layer 1: the fundamental solution and the Helmholtz–Kirchhoff formula

### 1.1 The outgoing fundamental solution

**Definition** (`helmholtzKernel`): `Φ_k(x) = e^(ik‖x‖) N(x)`.

**Theorem** (`helmholtzKernel_helmholtz`). For every complex `k` and every `x ≠ 0`, `Φ_k` is
smooth near `x` and `ΔΦ_k(x) + k² Φ_k(x) = 0`.

Check: at `k = 0`, `Φ_0 = N` and the statement is the harmonicity of the Newtonian kernel off the
origin.

*Needs:* Tau Ceti `TauCeti.newtonianKernel_def`; Mathlib
`InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis`. Source for the statement:
Stamnes, §0.5.2, (0.5.33)–(0.5.35), whose Green's function is `G = −Φ_k`; Mansuripur, §3,
Eqs. (20)–(21), whose `G = e^(ikr)/r` is `4πΦ_k`. (Proved here.)

*Route.* With `n = 3` the volume of the unit ball is `4π/3`, so `newtonianKernel_def` gives
`N(x) = 1/(4π‖x‖)`. Off the origin `‖x‖` is smooth, hence so is `Φ_k(x) = f(‖x‖)` with
`f(r) = e^(ikr)/(4πr)`. For a radial function `f(‖x‖)` on `ℝ³` the coordinate formula for the
Laplacian gives `f″(r) + (2/r) f′(r) = (1/r) (r f)″(r)`; here `r f(r) = e^(ikr)/(4π)`, whose
second derivative is `−k² r f(r)`, so `ΔΦ_k = −k² Φ_k`.

### 1.2 The Helmholtz–Kirchhoff integral theorem

**Theorem** (`helmholtz_kirchhoff`). Let `Ω ⊆ ℝ³` be bounded and open, `U` open with
`closure Ω ⊆ U`, `σ` a finite measure with `σ((frontier Ω)ᶜ) = 0` and `ν` measurable with
`‖ν(y)‖ ≤ 1`, such that the divergence theorem holds in the form
`∫_Ω div F = ∫ ⟪F, ν⟫ dσ` for every `C¹` compactly supported vector field `F` on `ℝ³`. Let `k` be
complex and `u : ℝ³ → ℂ` be `C²` on `U` with `Δu + k²u = 0` in `Ω`. Then for every `x ∈ Ω`
`u(x) = ∫ (Φ_k(x − y) ∂_ν u(y) − u(y) ∂_{ν,y} Φ_k(x − y)) dσ(y)`.

Check: `k = 0` and `u ≡ 1` give Gauss's law `∫ ∂_{ν,y} N(x − y) dσ(y) = −1` for `x ∈ Ω`.

*Needs:* 1.1; Mathlib `Real.smoothTransition`, `exists_contMDiff_zero_iff_one_iff_of_isClosed`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`; Tau Ceti
`TauCeti.integral_eq_integral_Ioi_integral_toSphere`. Source for the statement: Bempp handbook,
Green's representation theorem; Mansuripur, §4, Eq. (22). (Proved here.)

*Route.* The divergence theorem is a hypothesis, applied to the real and imaginary parts of a
complex field separately. Put `φ(y) = Φ_k(x − y)` and `W = u ∇φ − φ ∇u` on `U \ {x}`. There `W` is
`C¹` and `div W = u Δφ − φ Δu = u(−k²φ) − φ(−k²u) = 0` on `Ω \ {x}` by 1.1.

Cut-offs. `closure Ω` is compact, so there is a bounded open `V` with
`closure Ω ⊆ V ⊆ closure V ⊆ U`; take `ψ` smooth with values in `[0, 1]`, equal to `1` on
`closure Ω` and to `0` off `V` (`exists_contMDiff_zero_iff_one_iff_of_isClosed` with the model
`𝓘(ℝ, ℝ³)`). Take `η(t) = smoothTransition(t − 1)`, which is `0` for `t ≤ 1` and `1` for `t ≥ 2`,
and `ε > 0` with `closedBall x (2ε) ⊆ Ω`; put `χ_ε(y) = η(‖y − x‖/ε)`. Then `F = χ_ε ψ W` is `C¹`
on `ℝ³` with compact support.

On the boundary `χ_ε = ψ = 1`, so the right side of the divergence theorem is
`∫ (u ∂_ν φ − φ ∂_ν u) dσ`. In `Ω`, `ψ = 1` and `div F = ⟪∇χ_ε, W⟫`, which vanishes off the shell
`ε ≤ ‖y − x‖ ≤ 2ε`. In polar coordinates `y = x + rω` (`integral_eq_integral_Ioi_integral_toSphere`)
`∇χ_ε = η′(r/ε) ω/ε` and `⟪∇φ, ω⟫ = f′(r)`, so the left side is
`∫_ε^{2ε} (η′(r/ε)/ε) ∫_S (r² f′(r) u(x + rω) − r² f(r) ∂_r u(x + rω)) dω dr`.
Here `r² f′(r) = (ikr − 1) e^(ikr)/(4π) → −1/(4π)` and `r² f(r) → 0`, `u` and `∇u` are continuous
at `x`, the sphere has measure `4π` and `∫_ε^{2ε} η′(r/ε)/ε dr = 1`. Hence the left side tends to
`−u(x)` as `ε → 0`, while the right side does not depend on `ε`. So
`∫ (u ∂_ν φ − φ ∂_ν u) dσ = −u(x)`, which is the claim.

The same argument without the cut-off at `x` gives Green's second identity
`∫ (w ∂_ν u − u ∂_ν w) dσ = 0` for `u` and `w` both `C²` on `U` with `Δu + k²u = Δw + k²w = 0` in
`Ω`; 2.4 uses it for `w(y) = Φ_k(x* − y)` with `x* ∉ closure Ω`.

### Examples

- `k = im` with `m > 0`: `Φ_k(x) = e^(−m‖x‖)/(4π‖x‖)` is the Yukawa potential, and 1.2 is the
  representation formula for `Δu = m²u`.
- On the ball `‖y‖ < 1` with surface measure and outer normal, the plane wave
  `u(y) = e^(ik⟪d, y⟫)`, `‖d‖ = 1`, is reproduced at the centre:
  `1 = ∫ (ik⟪d, y⟫ − (ik − 1)) (e^(ik)/(4π)) e^(ik⟪d, y⟫) dσ(y)`. By
  `∫_S e^(ik⟪d, ω⟫) dω = 4π sin k/k` (read as `4π` at `k = 0`, and likewise below) and its
  derivative in `k`, the two terms are
  `e^(ik) (cos k − sin k/k)` and `−(ik − 1) e^(ik) sin k/k`, whose sum is `e^(ik) e^(−ik) = 1`.

### Dependencies

Mathlib (calculus, cut-off functions), Tau Ceti (Newtonian kernel, polar coordinates).

## Layer 2: the first Rayleigh–Sommerfeld integral in a half-space

### 2.1 The Rayleigh–Sommerfeld integral solves the Helmholtz equation

**Definitions** (`rsKernel`, `rayleighSommerfeld`): `K_k(x, y)` as in the conventions, and
`RS_k g(x) = ∫ K_k(x, y) g(y) dy` over the plane.

**Theorem** (`rayleighSommerfeld_helmholtz`). For real `k` and integrable `g`, `RS_k g` is smooth
near every point `x` of the open half-space and `Δ RS_k g(x) + k² RS_k g(x) = 0`.

*Needs:* 1.1; Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`. Source: Stamnes, (0.1.18).
(Proved here.)

*Route.* For `y` on the plane, `‖x − y‖ ≥ ⟪v, x⟫ > 0`, and `K_k(·, y) = −2 ∂_v Φ_k(· − y)` (a
direct computation from `∂_v Φ_k(w) = −⟪v, w⟫ (1 − ik‖w‖) e^(ik‖w‖)/(4π‖w‖³)`). By 1.1 each
`K_k(·, y)` solves the Helmholtz equation in the open half-space, since derivatives commute with
`Δ + k²`. Fix `x₀` with height `z₀ > 0` and the ball `B` of radius `z₀/2` about it. On `B`,
`R ≥ z₀/2` and `z ≤ 2z₀`. Write `K_k(x, y) = z h(R)` with `h(s) = (s⁻³ − ik s⁻²) e^(iks)/(2π)`.
Every derivative of `h` is bounded on `[z₀/2, ∞)`, and the `j`-th derivative of `x ↦ R` is
bounded by `C R^(1−j) ≤ C′` there; by the chain and product rules every `x`-derivative of order
`j` of `K_k(x, y)` is bounded on `B` by a constant `C_j` independent of `y`. With `g`
integrable these bounds dominate, and `hasFDerivAt_integral_of_dominated_of_fderiv_le`, applied by
induction on `j`, gives that `RS_k g` is `C^j` on `B` for every `j`, with derivatives the integrals
of the derivatives of the kernel. Then `(Δ + k²) RS_k g(x) = ∫ (Δ + k²)K_k(x, y) g(y) dy = 0`.

### 2.2 Boundary values

**Theorem** (`tendsto_rayleighSommerfeld`). For real `k`, `g` integrable with `‖g‖ ≤ C`, and `ξ` a
point of the plane where `g` is continuous, `RS_k g(x) → g(ξ)` as `x → ξ` within the open
half-space.

Check: integrability is needed. For `k ≠ 0` and `g ≡ 1`, `|K_k(x, y)|` behaves like
`z|k|/(2π‖y‖²)` for large `y`, so the integral is not absolutely convergent, the Bochner integral is
`0` and `g(ξ) = 1`; the hypotheses exclude it. (For `k = 0`, `K_0 = P` is integrable and
`RS_0 1 = 1`.)

*Needs:* 2.1 (the kernel and the integral); Tau Ceti `TauCeti.tendsto_halfSpacePoissonIntegral`,
`TauCeti.integral_halfSpacePoissonKernel`. Source for the statement: Stamnes, (0.1.6) and (0.1.9),
where the field at `z = 0` is the data. (Proved here.)

*Route.* Write `K_k = P + D` with `D(x, y) = P(x, y) (f(R) − 1)`, `f(R) = (1 − ikR) e^(ikR)`. As
`f(0) = 1` and `f′(R) = k² R e^(ikR)`, `|f(R) − 1| ≤ k² R²/2`; also `|f(R) − 1| ≤ 2 + |k| R`.
The Poisson part `∫ P(x, y) g(y) dy` tends to `g(ξ)`: apply `tendsto_halfSpacePoissonIntegral` to
the real and imaginary parts of `g` (bounded, measurable, continuous at `ξ`), and recombine; the
integrals exist since `P(x, ·)` is integrable (`integral_halfSpacePoissonKernel`) and `g` bounded.
For the remainder, with `z = ⟪v, x⟫` and `w = y − x_∥`: on `‖w‖ ≤ 1`,
`|D| ≤ z k²/(4πR) ≤ z k²/(4π‖w‖)`, whose integral over the unit disc is `z k²/2`, so this part is
at most `C z k²/2`. On `‖w‖ > 1`, `R ≥ 1` and `|D| ≤ z (2 + |k| R)/(2πR³) ≤ z (2 + |k|)/(2π)`, so
that part is at most `z (2 + |k|) ‖g‖₁/(2π)`. Both tend to `0` as `x → ξ`, since `z → 0`.

### 2.3 The radiation condition

**Definition** (`IsRadiating`). `u` is radiating in the half-space (wave number `k`) if, as
`‖x‖ → ∞` within the open half-space (the filter `cocompact ⊓ 𝓟 {x | 0 < ⟪v, x⟫}`),
`u(x) = O(1/‖x‖)` and `∇u(x) − ik (x/‖x‖) u(x) = o(1/‖x‖)`, the second stated for the derivative
`fderiv ℝ u x` in operator norm. This is the gradient form of Sommerfeld's condition, uniform in the
direction; it controls the tangential derivatives as well as `∂_r u − iku`, which the route of 2.4
needs on the side faces of its boxes.

**Theorem** (`isRadiating_rayleighSommerfeld`). For real `k` and `g` integrable and vanishing
outside the disc `‖y‖ ≤ ρ`, `RS_k g` is radiating.

*Needs:* 2.1 (derivatives under the integral). Source for the radial form of the condition:
Mansuripur, §4, the paragraph before Eq. (23) (`ψ ~ f(θ, φ) e^(ikr)/r` and
`∂_n ψ ~ (ik − 1/r) ψ` on a far sphere). (Proved here.)

*Route.* Let `‖y‖ ≤ ρ` and `‖x‖ ≥ 2ρ + 1`, so `‖x‖/2 ≤ R ≤ 2‖x‖`. Write `K_k(x, y) = z h(R)` with
`h(s) = (s⁻³ − ik s⁻²) e^(iks)/(2π)`. Since `z ≤ R`, `|K_k| ≤ (1 + |k|R)/(2πR²)`, and with
`‖x‖ ≤ 2R` and `R ≥ 1`, `‖x‖ |K_k| ≤ (1 + |k|R)/(πR) ≤ (1 + |k|)/π`; integrating against `|g|`
gives the first condition.
For the gradient, with `ŵ = (x − y)/R`: `∇_x K_k = v h(R) + z h′(R) ŵ`, and
`h′(s) − ik h(s) = (−3 s⁻⁴ + 2ik s⁻³) e^(iks)/(2π)`. Hence
`∇_x K_k − ik x̂ K_k = v h(R) + z (h′ − ikh)(R) ŵ + ik z h(R) (ŵ − x̂)` with `x̂ = x/‖x‖`. The three
terms are bounded by `(1 + |k|R)/(2πR³)`, `(3 + 2|k|R)/(2πR³)` and
`|k| (1 + |k|R)/(2πR²) · 2ρ/‖x‖` (using `‖ŵ − x̂‖ ≤ 2‖y‖/‖x‖`), all `O(1/‖x‖²)` uniformly in `y`.
Integrating against `g` (2.1 gives the derivative of `RS_k g` as the integral of `∇_x K_k`) yields
`‖∇ RS_k g − ik x̂ RS_k g‖ ≤ C′ ‖g‖₁/‖x‖²`, which is `o(1/‖x‖)`.

### 2.4 The Rayleigh–Sommerfeld representation

**Theorem** (`eq_rayleighSommerfeld_of_isRadiating`). Let `k` be real and `u` be `C²` on the open
half-space, continuous on the closed half-space, a solution of `Δu + k²u = 0` in the open
half-space and radiating. Then for every `x` in the open half-space, `y ↦ K_k(x, y) u(y)` is
integrable on the plane and `u(x) = RS_k (u|plane)(x)`.

Check: the plane wave `u(x) = e^(ik⟪v, x⟫)` solves the equation and is continuous up to the plane
but is not radiating (`‖x‖ ‖u(x)‖` is unbounded). For `k ≠ 0` the conclusion fails for it: its
trace is `1`, `y ↦ K_k(x, y) · 1` is not integrable because `|K_k(x, y)|` behaves like
`z|k|/(2π‖y‖²)` for large `y` (Check of 2.2), so the Bochner integral is `0 ≠ e^(ikz) = u(x)`;
the hypothesis excludes it. For `k = 0` it is `u ≡ 1`, and the conclusion holds
(`∫ P(x, y) dy = 1`, `TauCeti.integral_halfSpacePoissonKernel`): being radiating is sufficient,
not necessary. At `k = 0`, 2.4 is the Poisson representation of harmonic functions that are
`O(1/‖x‖)` with gradient `o(1/‖x‖)`.

*Needs:* 1.1, 1.2 (and Green's second identity from its route), 2.1 (the kernel and the
integral), 2.3 (the radiation condition and the kernel bounds of its route); Mathlib
`integral_divergence_of_hasFDerivAt_off_countable_of_equiv`,
`tendsto_integral_of_dominated_convergence`. Source for the statement: Stamnes, (0.1.18);
Mansuripur, §5, Eq. (25), and Appendix J. (Proved here.)

*Route.* Fix `x` with height `z > 0`, `0 < δ < z/2`, an orthonormal basis `e₁, e₂, v`, and the open
box `B_L = {|y₁| < L, |y₂| < L, δ < y₃ < L}` in these coordinates, `L > ‖x‖ + 1`. The divergence
theorem on boxes (`integral_divergence_of_hasFDerivAt_off_countable_of_equiv`, transported by the
orthonormal coordinates) gives the hypothesis of 1.2 for `B_L` with the surface measure of its six
faces and the outer normal. With `U` the open half-space, 1.2 applies to `u` at `x`. Let
`x* = x − 2(z − δ) v`, the reflection of `x` in the plane `y₃ = δ`; its height `2δ − z` is below
`δ`, so `w(y) = Φ_k(x* − y)` is `C²` near `closure B_L` and solves the equation, and Green's second
identity applies to `u` and `w` on `B_L`. Subtracting, with `G(y) = Φ_k(x − y) − Φ_k(x* − y)`:
`u(x) = ∫_{∂B_L} (G ∂_ν u − u ∂_ν G) dσ`.

Bottom face `y₃ = δ`, `ν = −v`: there `G = 0` and
`−∂_ν G(y) = ∂_{y₃} G(y) = 2(z − δ)(1 − ikR) e^(ikR)/(4πR³) = K_k(x − δv, y − δv)`. So the bottom
face contributes `∫_{|y₁|, |y₂| < L} K_k(x − δv, y′) u(y′ + δv) dy′` over the plane.

Other faces: they lie in `{‖y‖ ≥ L}` inside the open half-space and have total area at most
`12 L²`. Write the integrand as `G (∂_ν u − ik⟪ŷ, ν⟫ u) − u (∂_ν G − ik⟪ŷ, ν⟫ G)`. As `x` and `x*`
are fixed, `|G| = O(1/L)` and `∂_ν G − ik⟪ŷ, ν⟫G = O(1/L²)` (the computation of 2.3 for each
kernel), while `u = O(1/L)` and `∂_ν u − ik⟪ŷ, ν⟫ u = o(1/L)` because `u` is radiating. So these
faces contribute `o(1/L²) · 12 L² + O(1/L³) · 12 L² → 0`.

`L → ∞`: on the plane `|K_k(x − δv, y′)| ≤ C₁/(1 + ‖y′‖²)` and `|u(y′ + δv)| ≤ C₂/(1 + ‖y′‖)`
(radiating far out, continuous on the compact rest of the closed half-space), uniformly in
`δ ∈ (0, z/2]`. The product is integrable, so dominated convergence gives
`u(x) = ∫ K_k(x − δv, y′) u(y′ + δv) dy′`. `δ → 0`: the integrand converges pointwise to
`K_k(x, y′) u(y′)` by continuity of `u` on the closed half-space, under the same integrable bound,
which also gives the integrability claim.

### Examples

- `k = 0`: `K_0 = P` and `RS_0 g` is the Poisson integral of `g`.
- For a point `x₀` with `⟪v, x₀⟫ < 0`, `u(x) = Φ_k(x − x₀)` satisfies the hypotheses of 2.4, so
  `Φ_k(x − x₀) = ∫ K_k(x, y) Φ_k(y − x₀) dy` in the open half-space.
- Disc on the axis: for `a > 0`, `g` the indicator of `‖y‖ ≤ a` and `x = z v`,
  `RS_k g(zv) = e^(ikz) − z e^(ik√(a² + z²))/√(a² + z²)`, from the primitive
  `−e^(ikR)/R` of `(1 − ikR) e^(ikR)/R²` in `R = √(r² + z²)`. It tends to `1 = g(0)` as `z → 0`
  (2.2) and, for `k ≠ 0`, behaves like `−(ika²/(2z)) e^(ikz)` as `z → ∞` (for `k = 0` it is
  `1 − z/√(a² + z²)`, of order `a²/(2z²)`).

### Dependencies

Layer 1; Tau Ceti (half-space Poisson kernel and its boundary values); Mathlib (divergence theorem
on boxes, dominated convergence).

## Layer 3: the angular spectrum

### 3.1 Weyl's identity for the Rayleigh–Sommerfeld kernel

**Definition** (`axialWavenumber`): `γ(k, s)` as in the conventions.

**Theorem** (`rsKernel_eq_integral`). Let `k ≥ 0`, `x` in the open half-space with height `z` and
`y` on the plane. Then `ξ ↦ e^(2πi⟪ξ, x − y⟫) e^(iγ(k, 2π‖ξ‖) z)` is integrable on the plane and
its integral is `K_k(x, y)`.

Check: `k ≥ 0` is needed. For `k < 0` no `s ≥ 0` satisfies `s ≤ k`, so `γ(k, s) = i√(s² − k²)`,
which is `0` for `s < |k|` (`Real.sqrt` of a negative number is `0`). At `w = 0` the integral is then
`(k²/2 + 1/z²)/(2π)`, a real number, while `K_k(x, y) = (1 − ikz) e^(ikz)/(2πz²)` is not real, e.g.
for `k = −2`, `z = 1`.

*Needs:* 2.1 (the kernel); Mathlib `fourier_gaussian_innerProductSpace'`, `integral_gaussian`,
`integral_image_eq_integral_abs_deriv_smul` (the substitutions of Step 0), `integral_integral_swap`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`DifferentiableOn.analyticOnNhd`, `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`,
`tendsto_integral_filter_of_dominated_convergence`. Source: Mansuripur, (J3) and Appendix E;
Stamnes, (0.1.16)–(0.1.17). Prior formalization: PaperLib's undifferentiated form, see Scope.
(Proved here.)

*Route.* Put `w = x_∥ − y` (so `⟪ξ, x − y⟫ = ⟪ξ, w⟫` for `ξ` in the plane), `R² = ‖w‖² + z²`,
`s = 2π‖ξ‖`.

Step 0 (three integrals). For `a > 0`, `b > 0`:
`∫_0^∞ t^(−1/2) e^(−a/t − bt) dt = √(π/b) e^(−2√(ab))`.
Proof: with `t = σ²` the left side is `2 e^(−2√(ab)) ∫_0^∞ e^(−(√b σ − √a/σ)²) dσ`; the substitution
`σ ↦ √a/(√b σ)` and averaging give `2J = ∫_0^∞ (1 + √a/(√b σ²)) e^(−(√b σ − √a/σ)²) dσ`, and
`τ = √b σ − √a/σ` maps `(0, ∞)` onto `ℝ` with `dτ = (√b + √a/σ²) dσ`, so
`2J = √π/√b`. Differentiating in `a` under the integral twice (dominated for `a` in compact
subsets of `(0, ∞)`):
`∫ t^(−3/2) e^(−a/t − bt) dt = √(π/a) e^(−2√(ab))` and
`∫ t^(−5/2) e^(−a/t − bt) dt = √π a^(−3/2) (1/2 + √(ab)) e^(−2√(ab))`.

Step 1 (Yukawa case). For real `m > 0`:
`∫ e^(2πi⟪ξ, w⟫) e^(−z√(s² + m²)) dξ = z (1 + mR) e^(−mR)/(2πR³)`. By Step 0 with `a = z²/4`,
`e^(−zσ) = (z/(2√π)) ∫_0^∞ t^(−3/2) e^(−z²/(4t) − σ²t) dt` for `σ > 0`. With
`σ² = s² + m²`, the Gaussian transform on the plane
`∫ e^(2πi⟪ξ, w⟫) e^(−4π²t‖ξ‖²) dξ = (4πt)⁻¹ e^(−‖w‖²/(4t))` (`fourier_gaussian_innerProductSpace'`)
and Fubini (the integrand is absolutely integrable in `(ξ, t)`) give
`(z/(8π^(3/2))) ∫ t^(−5/2) e^(−R²/(4t) − m²t) dt`, which Step 0 evaluates to the right side.

Step 2 (continuation). For `Re m > 0`, `m² ∉ (−∞, 0]`, hence `s² + m² ∉ (−∞, 0]` and the principal
square root is holomorphic in `m`. Since `Re √q ≥ √(Re q)` when `Re q ≥ 0`, on a compact set of `m`
with `|m| ≤ M` the integrand is bounded by `1` for `s ≤ M` and by `e^(−z√(s² − M²))` beyond, which
is integrable. So the left side of Step 1 is holomorphic on `{Re m > 0}`
(`hasDerivAt_integral_of_dominated_loc_of_deriv_le`), as is the right side, and they agree on
`(0, ∞)`; the identity theorem extends Step 1 to `Re m > 0`.

Step 3 (limit). Take `m = ε − ik`, `ε ↓ 0`. Then `s² + m² = s² − k² + ε² − 2iεk`, whose imaginary
part is `≤ 0` because `k ≥ 0`. For `s > k` the principal root tends to `√(s² − k²)`; for `s < k` it
tends to `−i√(k² − s²)` (approach from below the cut). In both cases `−z√(s² + m²) → iγ(k, s) z`,
and at `s = k` (a null set) it tends to `0`. The right side tends to `z (1 − ikR) e^(ikR)/(2πR³)`.
Domination uniform in `ε ∈ (0, 1]`: the integrand has modulus `e^(−z Re √(s² + m²)) ≤ 1`, and for
`s² ≥ 2k² + 1`, `Re(s² + m²) ≥ s² − k² ≥ s²/2`, so it is at most `e^(−zs/√2)`. This bound is
integrable on the plane; dominated convergence gives the identity, and the same bound gives the
integrability at `ε = 0`.

### 3.2 The angular-spectrum representation

**Theorem** (`rayleighSommerfeld_eq_angularSpectrum`). Let `k ≥ 0`, `g` integrable and `x` in the
open half-space with height `z`. Then `ξ ↦ 𝓕g(ξ) e^(2πi⟪ξ, x⟫) e^(iγ(k, 2π‖ξ‖) z)` is integrable
and its integral is `RS_k g(x)`.

*Needs:* 2.1 (the integral), 3.1; Mathlib `integral_integral_swap`. Source: Stamnes,
(0.1.15)–(0.1.18); Mansuripur, (J1)–(J5). (Proved here.)

*Route.* By 3.1, `RS_k g(x) = ∫_y g(y) ∫_ξ e^(2πi⟪ξ, x − y⟫) e^(iγz) dξ dy`. The modulus of the
integrand is `|g(y)| |e^(iγz)|`, and `|e^(iγz)|` is integrable in `ξ` by the bound of 3.1, Step 3
(at `ε = 0`). So the double integral is absolutely convergent and `integral_integral_swap` gives
`∫_ξ e^(2πi⟪ξ, x⟫) e^(iγz) ∫_y g(y) e^(−2πi⟪ξ, y⟫) dy dξ`, whose inner integral is `𝓕g(ξ)`. The
integrability of the outer integrand follows from `|𝓕g| ≤ ‖g‖₁`.

### Examples

- `k = 0`: `γ(0, s) = is`, and 3.2 is the Poisson semigroup
  `∫ 𝓕g(ξ) e^(2πi⟪ξ, x⟫) e^(−2π‖ξ‖z) dξ = ∫ P(x, y) g(y) dy`.
- At `w = 0`, 3.1 says `∫ e^(iγ(k, 2π‖ξ‖) z) dξ = (1 − ikz) e^(ikz)/(2πz²)`; for `k = 2`, `z = 1`
  the value is `0.22320653… + 0.27718283… i`.

### Dependencies

Layer 2 (kernel); Mathlib (Fourier transform, Gaussian integrals, holomorphic functions).

## Layer 4: Fresnel, Fraunhofer and Airy

### 4.1 The Fresnel approximation

**Theorem** (`norm_rayleighSommerfeld_sub_fresnel_le`). Let `k` be real, `g` integrable and zero
outside `‖y‖ ≤ ρ`, and `x` at height `z > 0` with `‖x_∥‖ ≤ ρ′`. With `D = ρ + ρ′`,
`‖RS_k g(x) − (k/(2πiz)) e^(ikz) ∫ g(y) e^(ik‖x_∥ − y‖²/(2z)) dy‖`
`≤ (‖g‖₁/(2π)) (1/z² + |k| D²/z³ + k² D⁴/(8z⁴))`.

Check: `k = 0` gives `|∫ P g| ≤ ‖g‖₁/(2πz²)`, the trivial bound `P ≤ 1/(2πz²)`.

*Needs:* 2.1 (the kernel and the integral); Mathlib `Real.norm_exp_I_mul_ofReal_sub_one_le`.
Source for the approximation: Stamnes, (0.2.1)–(0.2.9). (Proved here.)

*Route.* Let `d = ‖x_∥ − y‖ ≤ D` for `y` in the support, `R = √(z² + d²)` and
`φ = z + d²/(2z)`. Then `0 ≤ φ − R = (φ² − R²)/(φ + R) = (d⁴/(4z²))/(φ + R) ≤ d⁴/(8z³)`. Split
`K_k = z e^(ikR)/(2πR³) − ik z e^(ikR)/(2πR²)` and compare with
`F = −ik e^(ikφ)/(2πz) = (k/(2πiz)) e^(ikφ)`. The first term is at most `1/(2πz²)`. For the second,
`|z/R² − 1/z| = d²/(zR²) ≤ d²/z³` and `|e^(ikR) − e^(ikφ)| ≤ |k|(φ − R)`
(`Real.norm_exp_I_mul_ofReal_sub_one_le`), so
`|−ik z e^(ikR)/(2πR²) − F| ≤ (|k|/(2π)) (d²/z³ + |k| d⁴/(8z⁴))`. Integrate against `|g|`.

### 4.2 The Fraunhofer far field

**Theorem** (`norm_rayleighSommerfeld_sub_farField_le`). Let `k` be real, `ρ ≥ 0`, `g` integrable
and zero outside `‖y‖ ≤ ρ`, `θ` a unit vector with `⟪v, θ⟫ > 0`, and `r > 0` with `2ρ ≤ r`. Then
`‖RS_k g(rθ) − (k⟪v, θ⟫/(2πi)) (e^(ikr)/r) ∫ g(y) e^(−ik⟪θ, y⟫) dy‖`
`≤ (8 + 10|k|ρ + k²ρ²) ‖g‖₁/(2πr²)`.

Check: if `ρ = 0` then `g = 0` almost everywhere and both sides vanish.

*Needs:* 2.1 (the kernel and the integral); Mathlib `Real.norm_exp_I_mul_ofReal_sub_one_le`.
Source for the approximation: Stamnes, (0.2.10)–(0.2.13). (Proved here.)

*Route.* Let `‖y‖ ≤ ρ`, `s = ⟪θ, y⟫`, `R = ‖rθ − y‖`, `z = r⟪v, θ⟫ ≤ r`. Then
`R² = r² − 2rs + ‖y‖²` and `(r − s)² = r² − 2rs + s²`, so `R² − (r − s)² = ‖y‖² − s² ∈ [0, ρ²]`;
as `R ≥ r/2` and `r − s ≥ r/2`, `0 ≤ R − (r − s) ≤ ρ²/r`. The leading term is
`−ik z e^(ik(r − s))/(2πr²)`. Split `K_k` as in 4.1:
- `z e^(ikR)/(2πR³)` is at most `r/(2π(r/2)³) = 8/(2πr²)`;
- `|z/R² − z/r²| ≤ r |r² − R²|/(R²r²) ≤ r (2rρ + ρ²)/(r⁴/4) ≤ 10ρ/r²`, using `ρ ≤ r/2`;
- `z |e^(ikR) − e^(ik(r − s))|/r² ≤ r |k| ρ²/r/r² = |k| ρ²/r²`.
So `|K_k(rθ, y) − leading| ≤ (8 + 10|k|ρ + k²ρ²)/(2πr²)`; integrate against `|g|`.

### 4.3 The Airy pattern

**Definition** (`airyAmplitude`): `Λ(t)` as in the conventions.

**Theorem** (`norm_rayleighSommerfeld_disc_sub_airy_le`). Let `k` be real, `a ≥ 0`, `g` the
indicator of the disc `‖y‖ ≤ a`, `θ` a unit vector with `⟪v, θ⟫ > 0` and `r > 0` with `2a ≤ r`.
With `θ_∥ = θ − ⟪v, θ⟫ v`,
`‖RS_k g(rθ) − (k⟪v, θ⟫/(2πi)) (e^(ikr)/r) πa² Λ(ka‖θ_∥‖)‖ ≤ (8 + 10|k|a + k²a²) a²/(2r²)`.

Check: `Λ(0) = 1`, so on the axis the leading term is `−(ika²/(2r)) e^(ikr)`, for `k ≠ 0` the
large-`z` form of the exact axial field in the examples of Layer 2. The first dark ring is at the
first positive zero `3.8317…` of `J₁`.

*Needs:* 4.2; TauCetiRoadmap.SpecialFunctionsMotionGroupsBessel `fourier_radial`; Mathlib
`Complex.besselJ_def`, `stdOrthonormalBasis`, `LinearIsometryEquiv.measurePreserving`,
`MeasurePreserving.integral_comp'`, `hasDerivAt_tsum`; Tau Ceti `Complex.hasSum_regularizedHGFun`.
Source: Stamnes, (0.2.14)–(0.2.19). Prior formalization: PaperLib's disc transform, see Scope.
(Proved here.)

*Route.* `‖g‖₁ = πa²`, so 4.2 with `ρ = a` gives the bound once
`∫ g(y) e^(−ik⟪θ, y⟫) dy = πa² Λ(ka‖θ_∥‖)`. For `y` on the plane `⟪θ, y⟫ = ⟪θ_∥, y⟫`. If
`k θ_∥ = 0` both sides are `πa²`. Otherwise the left side is `𝓕g(η)` with `η = kθ_∥/(2π) ≠ 0`.
Transport the plane to `EuclideanSpace ℝ (Fin 2)` by the linear isometry
`(stdOrthonormalBasis ℝ (ℝ ∙ v)ᗮ).repr` (the plane has dimension `2`); it preserves the measure, the
norm and inner products, and maps the disc to the disc. `fourier_radial` at `n = 2` with `φ` the
indicator of `[0, a]` gives `𝓕g(η) = 2π ∫_0^a J₀(qr) r dr` with `q = 2π‖η‖ = |k| ‖θ_∥‖`.
From `Complex.besselJ_def` and the series `Complex.hasSum_regularizedHGFun`,
`t J₁(t) = ∑_m (−1)^m t^(2m+2)/(2^(2m+1) m! (m+1)!)`; differentiating termwise (`hasDerivAt_tsum`)
gives `(t J₁(t))′ = ∑_m (−1)^m t^(2m+1)/(2^(2m) m!²) = t J₀(t)`. Hence
`∫_0^a J₀(qr) r dr = a J₁(qa)/q` and `𝓕g(η) = 2πa J₁(qa)/q = πa² Λ(qa)`. Finally `Λ` is even
(`J₁` is odd), so `Λ(qa) = Λ(ka‖θ_∥‖)`.

### Examples

- On the axis with `k = 3`, `a = 1`, `z = 10`: the exact field is `−0.14407366… − 0.03876815… i`;
  the Fresnel term `e^(ikz)(1 − e^(ika²/(2z)))` is within `0.00498` of it, under the bound
  `0.00656` of 4.1 (`ρ′ = 0`, `‖g‖₁ = π`), and the Fraunhofer term `−(3i/20) e^(30i)` within
  `0.0162`, under the bound `0.235` of 4.2.
- Rectangular aperture `[−α, α] × [−β, β]` (in coordinates on the plane): by Fubini its far-field
  integral is `4αβ sinc(kα θ₁) sinc(kβ θ₂)`, with `sinc t = sin t/t` and `sinc 0 = 1`, and 4.2
  applies with `ρ = √(α² + β²)`.

### Dependencies

Layer 2 (the kernel); 4.3 also uses SpecialFunctionsMotionGroupsBessel 5.3 and Mathlib's Bessel
functions.

## Scope and ownership

**Owned here.** The outgoing fundamental solution of the Helmholtz operator on `ℝ³` and the
Helmholtz–Kirchhoff formula (Layer 1); the first Rayleigh–Sommerfeld integral of a half-space, its
regularity, boundary values and radiation, and the representation of radiating solutions
(Layer 2); Weyl's identity in derivative form and the angular spectrum (Layer 3); the Fresnel and
Fraunhofer approximations with explicit errors and the Airy pattern (Layer 4).

**Intended use.** These are the exact free-space propagation laws that Fourier optics starts from.
2.4 applied to `x ↦ RS_k g(x + z₁v)` (admissible by 2.1 and 2.3 after a translation) shows that
propagating data of bounded support to height `z₁` and then by `z₂` is propagation to `z₁ + z₂`;
3.2 identifies `e^(iγz)` as the transfer function of free space; 4.2 and 4.3 are the far-field and
circular-aperture formulas behind the resolution limit of diffraction-limited imaging.

**Used from other roadmaps.** SpecialFunctionsMotionGroupsBessel: the Fourier transform of radial
functions (5.3) in 4.3. SpecialFunctionsBessel owns the classical identities of `J_ν`; the one
identity used here, `(t J₁(t))′ = t J₀(t)`, is derived in the route of 4.3 from Mathlib's series.
GeometricMeasureTheory states the divergence theorem on Lipschitz domains (6.2), which supplies the
hypothesis of 1.2 for such domains; 1.2 itself only assumes it.
BoundaryIntegralEquationsAndBoundaryElements treats layer potentials of the Laplace equation and
leaves the Helmholtz equation out.

**Not treated.** The second Rayleigh–Sommerfeld integral (Neumann data) and Kirchhoff's
approximation as the mean of the two: the representation from normal derivatives needs decay of
`∂_v u` on the plane, which the radiation condition of 2.3 does not give. Babinet's principle
(linearity of `RS_k` in the data). Uniqueness for exterior problems and Rellich's lemma. Geometrical optics (rays, the short-wavelength limit). Vector
(electromagnetic) diffraction, Kirchhoff boundary conditions on screens, the Sommerfeld half-plane
and edge diffraction, stationary-phase asymptotics of the Fresnel integral, two-dimensional
problems with Hankel functions, and time-dependent waves.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0)
proves without `sorry`: the Helmholtz equation for the outgoing kernel
(`HelmholtzPDE.laplacian_helmholtzGreen3D_add_sq_mul`, real `k`, in
`PaperLib/Analysis/PDE/HelmholtzGreen.lean`, with its Sommerfeld condition
`HelmholtzPDE.isSommerfeldOutgoing3D_helmholtzGreen3D`, and `helmholtzKernel3D_pde` for complex `k`
in `PaperLib/Analysis/PDE/HelmholtzSurface.lean`), the case of 1.1; Weyl's identity for
`e^(ikR)/R` (`PaperLib.Fourier.weyl_spherical_wave_eq_integral`,
`PaperLib/Analysis/PDE/PlanarWaveScattering/WeylIdentity.lean`), whose `z`-derivative is 3.1, and
the two-dimensional analogue of 3.1 itself, the angular spectrum of the `z`-derivative of the
Hankel kernel (`Complex.weyl_hankelH1_zDeriv_integral`, `Complex.fourier_helmholtzNormalDerivKernel`,
`PaperLib/Analysis/SpecialFunctions/HankelHelmholtz/WeylIdentity.lean`), both proved by the
regularisation `k ↦ k + iε` and Gaussian integrals that the route of 3.1 also uses; the
Fourier transform of the disc through `J₁` (`MeasureTheory.fourier_uniformDisk2D_ne_zero`, with
`hasDerivAt_mul_besselJ_one` and `integral_mul_besselJ_zero`, in
`PaperLib/Analysis/Fourier/RadialAiry.lean`), the transform used in 4.3; Green's third identity for
the Laplace equation on smooth domains (`greenThirdIdentity_interior`,
`PaperLib/Geometry/SmoothBoundary/GreenRepresentation.lean`), the case `k = 0` of 1.2 on such
domains; exterior Helmholtz uniqueness under the Sommerfeld condition and a single-layer
representation (`TauCeti.eq_zero_of_exteriorHelmholtz_sommerfeld`,
`TauCeti.coltonKress_exteriorHelmholtz_singleLayer`,
`PaperLib/Analysis/RetardedLayerPotential/KirchhoffRepresentation.lean`), not used here; and the
one-dimensional Fresnel propagator with its angular-spectrum form
(`Complex.integral_fresnelKernel_convolution_eq_fourierInv`,
`PaperLib/Analysis/SpecialFunctions/FresnelFourier.lean`) and the two-dimensional paraxial Fresnel
integral as an `L²` Fourier multiplier (`MeasureTheory.fresnelIntegralOp2D_ae_eq_fresnelMultiplierCLM`,
`PaperLib/Analysis/Fourier/FresnelPropagator.lean`), relatives of 3.2 for the paraxial kernel.
PaperLib's `HelmholtzPDE.helmholtzGreen3D k x y` (real `k`) has the formula of our
`helmholtzKernel k (x − y)`; ours is a function of one point, for complex `k`, written with the
pinned Newtonian kernel. Its Sommerfeld predicate `HelmholtzPDE.IsSommerfeldOutgoing3D` is the radial
form on all of `ℝ³`; `IsRadiating` is the gradient form on a half-space. That library is not a dependency of Tau Ceti; 1.1 and 3.1 are restated here
because the routes of 1.2, 2.1 and 3.2 need them in this form. westurner/sustainablefactory
(commit `09a9b220`), `src/signals/Signals/Huygens.lean`, proves an algebraic bound on the phase
remainder between the Fresnel and Fraunhofer approximations
(`Signals.Huygens.fresnel_to_fraunhofer_remainder_bound`), not a bound on fields.
google-deepmind/formal-papers-2020 (commit `65ec228fe`, Apache-2.0),
`arxiv/2010.05978/Papers/arxiv_2010_05978/FresnelKernel.lean`, defines the paraxial Fresnel potential
of a planar aperture and proves the phase bound of the Fresnel approximation
(`Papers.arxiv_2010_05978.fresnelPhaseError_bound`), the inequality `0 ≤ φ − R ≤ d⁴/(8z³)` of the
route of 4.1 in other units; it does not compare the approximation with an exact field. The
Helmholtz–Kirchhoff formula, the Rayleigh–Sommerfeld integral and representation, the angular
spectrum of apertures and the error bounds of Layer 4 are not in these libraries, in pinned Mathlib
or in Tau Ceti.

## Exact supplier contracts

### From Mathlib

- `InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis`, the Laplacian as a sum of
  second derivatives in an orthonormal basis, `Mathlib/Analysis/InnerProductSpace/Laplacian.lean`.
- `Real.smoothTransition` (smooth, `0` on `(−∞, 0]`, `1` on `[1, ∞)`) and
  `exists_contMDiff_zero_iff_one_iff_of_isClosed` (disjoint closed `s`, `t`: a smooth `f` into
  `[0, 1]` with `f = 0` exactly on `s` and `f = 1` exactly on `t`),
  `Mathlib/Analysis/SpecialFunctions/SmoothTransition.lean`,
  `Mathlib/Geometry/Manifold/PartitionOfUnity.lean`.
- `integral_divergence_of_hasFDerivAt_off_countable_of_equiv` (divergence theorem on a box, through
  a continuous linear equivalence with `Fin (n + 1) → ℝ`),
  `Mathlib/MeasureTheory/Integral/DivergenceTheorem.lean`.
- `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
  `Mathlib/Analysis/Calculus/ParametricIntegral.lean`; `tendsto_integral_of_dominated_convergence`,
  `tendsto_integral_filter_of_dominated_convergence`,
  `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`.
- `integral_image_eq_integral_abs_deriv_smul` (one-dimensional change of variables for a map
  injective and differentiable on a measurable set),
  `Mathlib/MeasureTheory/Function/JacobianOneDim.lean`.
- `integral_integral_swap` (Fubini for an integrable function on a product),
  `Mathlib/MeasureTheory/Integral/Prod.lean`.
- `fourier_gaussian_innerProductSpace'` (`𝓕 (e^(−b‖x‖² + 2πi⟪w, x⟫))` for `0 < Re b`),
  `Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`; `integral_gaussian`,
  `Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean`.
- `DifferentiableOn.analyticOnNhd`, `Mathlib/Analysis/Complex/CauchyIntegral.lean`;
  `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`,
  `Mathlib/Analysis/Analytic/IsolatedZeros.lean`.
- `Real.norm_exp_I_mul_ofReal_sub_one_le : ‖exp (I * x) − 1‖ ≤ ‖x‖`.
- `Complex.besselJ_def :`
  `besselJ = fun a x ↦ (x / 2) ^ a * regularizedHGFun 0 {a + 1} (−(x / 2) ^ 2)`
  and `Complex.odd_besselJ`, `Mathlib/Analysis/SpecialFunctions/Bessel.lean`; `hasDerivAt_tsum`,
  `Mathlib/Analysis/Calculus/SmoothSeries.lean`.
- `stdOrthonormalBasis`, `OrthonormalBasis.repr`, `LinearIsometryEquiv.measurePreserving`,
  `MeasurePreserving.integral_comp'`.
- `intervalIntegral.integral_eq_sub_of_hasDerivAt` (fundamental theorem of calculus).

### From Tau Ceti

- `TauCeti.newtonianKernel (n) (x) : ℝ` with `TauCeti.newtonianKernel_def`
  (`((n (n − 2) vol(B₁))⁻¹ ‖x‖^(2 − n)`),
  `TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`.
- `TauCeti.halfSpacePoissonKernel (n) (v : {w // ‖w‖ = 1}) (x y) : ℝ`
  `= 2⟪v, x⟫ ((n vol(B₁))⁻¹ ‖y − x‖^(−n))`, with `TauCeti.halfSpacePoissonKernel_def`,
  `TauCeti/Analysis/PDE/GreenFunction/HalfSpace.lean`.
- `TauCeti.integral_halfSpacePoissonKernel (v) (hx : 0 < ⟪v, x⟫) :`
  `∫ y : (ℝ ∙ v)ᗮ, halfSpacePoissonKernel n v x y = 1` and
  `TauCeti.tendsto_halfSpacePoissonIntegral (v) (hg : AEStronglyMeasurable g) (hC : ∀ y, |g y| ≤ C)`
  `(hξ : ContinuousAt g ξ) :`
  `Tendsto (halfSpacePoissonIntegral v g) (𝓝[{x | 0 < ⟪v, x⟫}] ξ) (𝓝 (g ξ))`
  for real `g`, `TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`.
- `TauCeti.integral_eq_integral_Ioi_integral_toSphere (f) (hf : Integrable f μ) :`
  `∫ x, f x ∂μ = ∫ r in Ioi 0, r ^ (finrank ℝ E − 1) • ∫ u : sphere 0 1, f (r • u) ∂μ.toSphere`,
  `TauCeti/MeasureTheory/Constructions/HaarToSphere.lean`.
- `Complex.hasSum_regularizedHGFun (h : a.card ≤ b.card) (z) :`
  `HasSum (fun n ↦ regularizedHGFunCoeff a b n * z ^ n) (regularizedHGFun a b z)`,
  `TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric.lean`.

### From TauCetiRoadmap.SpecialFunctionsMotionGroupsBessel

- 5.3 `fourier_radial {n : ℕ} (hn : 1 ≤ n) (φ : ℝ → ℂ)`
  `(hφ : IntegrableOn (fun r ↦ φ r * r ^ (n − 1)) (Ioi 0)) {ξ} (hξ : ξ ≠ 0) :`
  `𝓕 (fun x ↦ φ ‖x‖) ξ = 2π ‖ξ‖^(1 − n/2) ∫ r in Ioi 0, φ r J_(n/2 − 1)(2π‖ξ‖r) r^(n/2)`, on
  `EuclideanSpace ℝ (Fin n)`.

## References

- J. J. Stamnes, PHYS 261 Physical Optics, lecture notes, Part 2, University of Bergen (2005),
  https://folk.uib.no/nfylk/PHYS261/phys261_Part_II.pdf: §0.1.1 (0.1.6)–(0.1.10), §0.1.2
  (0.1.15)–(0.1.18), §0.2.1–0.2.4 (0.2.1)–(0.2.19), §0.5.2 (0.5.33)–(0.5.35).
- M. Mansuripur, *A Tutorial on the Classical Theories of Electromagnetic Scattering and
  Diffraction*, arXiv:2009.06706v1 (2020), https://arxiv.org/abs/2009.06706:
  §3 Eqs. (20)–(21), §4 Eqs. (22)–(23), §5 Eq. (25), Appendix E, Appendix J (J1)–(J5).
- Bempp handbook, *Green's representation theorem*,
  https://bempp.com/handbook/theory/greens_representation.html.
