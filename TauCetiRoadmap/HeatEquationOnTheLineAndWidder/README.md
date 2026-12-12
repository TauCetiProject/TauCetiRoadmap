# Roadmap: the heat equation on the line, Tychonoff's uniqueness class and Widder's theorems

**Summary.** The Cauchy problem for the heat equation `∂ₜu = ∂ₓ²u` on the line has many
solutions with the same initial values; which one is "the" solution depends on a growth or sign
condition. This roadmap proves the classical answers on `ℝ`. Its objects are Gauss–Weierstrass
integrals `∫ K_t(x − y) dν(y)` of functions and measures of Gaussian growth, with
`K_t(x) = (4πt)^(−1/2) exp(−x²/(4t))`, the heat polynomials, and the Appell transform
`K_t(x) u(−1/t, x/t)`.

The headline theorems are these.

- *Tychonoff's theorem.* A subsolution on `(0, T) × ℝ` (differentiable in time and `C²` in space
  at each point) that is continuous on `[0, T) × ℝ`, is bounded above by `C exp(a x²)` and is
  `≤ 0` at time `0` is `≤ 0` everywhere. So in the class
  `|u| ≤ C exp(a x²)` a solution is determined by its initial values, and for `a > 0` it is the
  Gauss–Weierstrass integral of each earlier slice over time steps shorter than `1/(4a)`.
  Tychonoff's series `Σ φ⁽ᵏ⁾(t) x²ᵏ/(2k)!`, with `φ(t) = exp(−1/t²)` for `t > 0` and `0` for
  `t ≤ 0`, is a smooth solution on `ℝ²` that vanishes for `t ≤ 0` and is not identically zero.
- *Widder's theorems.* A nonnegative solution on `(0, T) × ℝ` of class `C²` there is the
  Gauss–Weierstrass integral of exactly one measure `ν` with `∫ exp(−c y²) dν < ∞` for every
  `c > 1/(4T)`. If it is moreover continuous on `[0, T) × ℝ`, it is the Gauss–Weierstrass integral
  of its initial values; in particular a nonnegative solution with zero initial values vanishes.
- *Ancient solutions.* A nonnegative solution on `(−∞, 0) × ℝ` of class `C²` there is
  `∫ exp(xz + tz²) dα(z)` for exactly one measure `α`. A solution there of class `C²` that is
  bounded below and bounded above on one time slice is constant.

Tau Ceti supplies the heat kernel, the Gauss–Weierstrass integral of a function (its Cauchy heat
potential), and the maximum principle on bounded cylinders; the PDE roadmap treats bounded and
uniformly continuous data and the heat semigroup. Nothing here needs boundedness: every theorem
is about data or solutions of Gaussian growth, or about nonnegative ones.

Layer 1 proves that Gauss–Weierstrass integrals of data of Gaussian growth solve the equation for
a time that depends on the growth rate. Layer 2 proves Tychonoff's comparison principle, the
representation in his class, and his example. Layer 3 proves Widder's two theorems, using Layers 1
and 2. Layer 4 proves that the Appell transform maps solutions to solutions, the properties of the
heat polynomials, and Widder's representation of nonnegative ancient solutions with its Liouville
corollary, using Layer 3.

## Conventions

- Functions on space-time are written time first: `u : ℝ → ℝ → ℝ`, with `u t` the slice at time
  `t`, as in Tau Ceti's parabolic maximum principles.
- `IsHeatSolutionOn u S`: at every point `(t, x)` of `S`, `s ↦ u s x` is differentiable at `t`,
  `u t` is of class `C²` at `x`, and `∂ₜu(t, x) = ∂ₓ²u(t, x)`, the second derivative written
  `iteratedDeriv 2 (u t) x`. Theorems that need more regularity state it separately, as
  `ContDiffOn ℝ 2 (Function.uncurry u) S` (joint `C²` on an open set).
- `K_t(x)` is Tau Ceti's `TauCeti.heatKernel t x` on `ℝ`, `(4πt)^(−1/2) exp(−x²/(4t))`, the kernel
  of `∂ₜ = ∂ₓ²` (not of `∂ₜ = ½∂ₓ²`). Its values for `t ≤ 0` carry no meaning and no statement uses
  them.
- For a function `g`, the Gauss–Weierstrass integral is Tau Ceti's
  `TauCeti.heatCauchyPotential g t x`; it equals `∫ K_t(x − y) g(y) dy` for `t > 0` and `g x` for
  `t ≤ 0`. For a measure `ν` on `ℝ`, `gaussWeierstrass ν t x = ∫ K_t(x − y) dν(y)` (a Bochner
  integral, so its value is `0` where the integrand is not integrable; every statement assumes
  the integrability that excludes this).
- `tychonoffProfile t = exp(−1/t²)` for `t > 0` and `0` for `t ≤ 0`;
  `tychonoffSolution t x = Σₖ φ⁽ᵏ⁾(t) x²ᵏ/(2k)!` with `φ = tychonoffProfile`, a `tsum`.
- `appellTransform u t x = K_t(x) u(−1/t, x/t)`.
- `heatPolynomial n t x = Σ_{k ≤ n/2} n!/(k!(n − 2k)!) xⁿ⁻²ᵏ tᵏ`, so `v₂ = x² + 2t`,
  `v₃ = x³ + 6xt`, `v₄ = x⁴ + 12x²t + 12t²`. `Heₙ` is Mathlib's probabilists' `Polynomial.hermite n`
  (`He₂ = X² − 1`).
- Measures are on the Borel σ-algebra of `ℝ`; `dy` is Lebesgue measure.

## Layer 1: Gauss–Weierstrass integrals of growing data

### 1.1 Measures of Gaussian growth

Prove `gaussWeierstrass_isHeatSolutionOn`: let `c > 0` and let `ν` be a measure with
`y ↦ exp(−c y²)` integrable for `ν`. Then `u = gaussWeierstrass ν` is smooth on
`(0, 1/(4c)) × ℝ`, solves the heat equation there, and for `0 < t < 1/(4c)` and all `x`

    0 ≤ u(t, x) ≤ (4πt)^(−1/2) (∫ exp(−c y²) dν(y)) exp(c x²/(1 − 4ct)).

Route. (Proved here; the case `dν = |g(y)| dy` is the existence theorem of Angenent's notes.) For
`0 < 4ct < 1` the quadratic `y ↦ −(x − y)²/(4t) + c y²` is concave with maximum `c x²/(1 − 4ct)`,
attained at `y = x/(1 − 4ct)`; hence `K_t(x − y) ≤ (4πt)^(−1/2) exp(−c y²) exp(c x²/(1 − 4ct))`,
which gives integrability and the bound, and `TauCeti.heatKernel_pos` gives `u ≥ 0`. On a compact
box `[t₁, t₂] × [−L, L]` with `0 < t₁ ≤ t₂ < 1/(4c)`, every partial derivative `∂ₜʲ∂ₓᵐ K_t(x − y)`
is a polynomial in `t^(−1/2)` and `x − y` times `K_t(x − y)`, hence bounded by
`C (1 + |y|)^N exp(−(x − y)²/(4t₂)) ≤ C' exp(−c y²)`, because `1/(4t₂) > c`. Differentiation under
the integral (Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`) gives smoothness, and the
equation follows from the kernel's own equation (`TauCeti.hasDerivAt_heatKernel`,
`TauCeti.laplacian_heatKernel`, with Mathlib's `InnerProductSpace.laplacian_eq_iteratedDeriv_real`
on `ℝ`).

**Checks.**

- `ν = δ₀`: `u = K_t(x)`, and the bound reads `K_t(x) ≤ (4πt)^(−1/2) exp(c x²/(1 − 4ct))`.
- `dν = exp(a y²) dy` with `0 < a < c`: `u(t, x) = (1 − 4at)^(−1/2) exp(a x²/(1 − 4at))`
  (completing the square), defined for `t < 1/(4a)` and blowing up at `t = 1/(4a)`; the
  hypothesis holds for every `c > a`, and the theorem's interval `(0, 1/(4c))` stays below the
  blow-up time.

*Needs:* Tau Ceti `TauCeti.heatKernel`, `TauCeti.heatKernel_pos`, `TauCeti.hasDerivAt_heatKernel`,
`TauCeti.laplacian_heatKernel`; Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
`InnerProductSpace.laplacian_eq_iteratedDeriv_real`.

### 1.2 Continuous data of Gaussian growth

Prove `heatCauchyPotential_isHeatSolutionOn`: let `c > 0` and let `g` be continuous with
`y ↦ exp(−c y²) g(y)` integrable. Then `u = TauCeti.heatCauchyPotential g` is smooth and solves
the heat equation on `(0, 1/(4c)) × ℝ`, is jointly continuous on `[0, 1/(4c)) × ℝ` (where
`u(0, ·) = g`), and for `0 < t < 1/(4c)`

    |u(t, x)| ≤ (4πt)^(−1/2) (∫ exp(−c y²) |g(y)| dy) exp(c x²/(1 − 4ct)).

Route. (Angenent, existence theorem, items 1–3, there on `ℝⁿ`.) Write `g = g⁺ − g⁻` and
`ν± = g± dy`; both satisfy the hypothesis of 1.1. For `t > 0`,
`u(t, x) = (K_t ⋆ g)(x) = ∫ K_t(x − y) g(y) dy` (`TauCeti.heatCauchyPotential_eq_convolution`,
`TauCeti.heatKernel_neg`), which is `gaussWeierstrass ν⁺ − gaussWeierstrass ν⁻`; 1.1 gives
smoothness, the equation, and the bound applied to `|g| dy`. At `t = 0`, `u(0, ·) = g`
(`TauCeti.heatCauchyPotential_zero`). Continuity at `(0, x₀)`: with
`u(t, x) − g(x₀) = ∫ K_t(x − y)(g(y) − g(x₀)) dy` (`TauCeti.integral_heatKernel`), split the
integral at `|y − x₀| = δ`. Inside, continuity of `g` at `x₀` and mass one bound it by
`sup_{|y−x₀|≤δ} |g(y) − g(x₀)|`. Outside, for `|x − x₀| ≤ δ/2` and `8ct < 1`,
`K_t(x − y) ≤ (4πt)^(−1/2) exp(−δ²/(32t)) exp(−(x − y)²/(8t))`, and
`exp(−(x − y)²/(8t)) ≤ exp(−c y²) exp(c x²/(1 − 8ct))` by the maximum of 1.1 with `2t` in place of
`t`; the factor `t^(−1/2) exp(−δ²/(32t))` tends to `0`, so the outside part tends to `0`.

**Checks.**

- `g(y) = exp(a y²)`, `0 < a < c`: `u = (1 − 4at)^(−1/2) exp(a x²/(1 − 4at))`, continuous at `t = 0`
  with value `exp(a x²)`.
- `g(y) = y`: `u(t, x) = x` for `t ≥ 0`, every `c > 0` applies, and `u` solves the equation for all
  `t > 0`.

*Needs:* 1.1; Tau Ceti `TauCeti.heatCauchyPotential`, `TauCeti.heatCauchyPotential_zero`,
`TauCeti.heatCauchyPotential_eq_convolution`, `TauCeti.heatKernel_neg`,
`TauCeti.integral_heatKernel`.

### Examples

The Gaussian `exp(a y²)` and its explicit solution `(1 − 4at)^(−1/2) exp(a x²/(1 − 4at))`, which
exists exactly for `t < 1/(4a)`; the point mass at `0`, whose integral is the kernel.

### Dependencies

Tau Ceti's heat kernel and Cauchy heat potential; Mathlib's differentiation under the integral
sign and the Laplacian on `ℝ`.

## Layer 2: Tychonoff's uniqueness class and its sharpness

### 2.1 Tychonoff's comparison principle

Prove `tychonoff_comparison`: let `u` be continuous on `[0, T) × ℝ`, differentiable in time and of
class `C²` in space at every point of `(0, T) × ℝ`, with `∂ₜu ≤ ∂ₓ²u` there,
`u(t, x) ≤ C exp(a x²)` for `0 < t < T`, and `u(0, ·) ≤ 0`. Then `u ≤ 0` on `[0, T) × ℝ`.

Route. (Angenent, maximum principle theorem; Tychonoff 1935.) Pick `b > max(a, 0)` and
`T_b = 1/(4b)`; the function `ψ(t, x) = (4π(T_b − t))^(−1/2) exp(x²/(4(T_b − t)))` solves the heat
equation for `t < T_b` and satisfies `ψ(t, x) ≥ (4πT_b)^(−1/2) exp(b x²)`. Fix `τ < T` with
`τ ≤ T_b/2` and `ε > 0`. Then `v = u − εψ` is a subsolution on `(0, τ) × ℝ`, is `≤ 0` at time `0`,
and is `< 0` for `|x| ≥ R` and `0 ≤ t ≤ τ` once `R` is large, since `C exp(a x²)` is eventually
smaller than `ε (4πT_b)^(−1/2) exp(b x²)` (at `t = 0` use `u(0, ·) ≤ 0`). The maximum principle on
the cylinder `[0, τ] × [−R, R]` (`TauCeti.le_of_deriv_le_laplacian_le_parabolicBoundary`, with
`m = 0`, after `InnerProductSpace.laplacian_eq_iteratedDeriv_real`) gives `v ≤ 0` there; letting
`R → ∞` and then `ε → 0` gives `u ≤ 0` on `[0, τ] × ℝ`. The hypotheses hold again for `u(τ + ·, ·)`
on `[0, T − τ)`, with the same `C`, `a`, so finitely many steps of length `T_b/2` cover `[0, T)`.

- Applied to `u₁ − u₂` and `u₂ − u₁`: two solutions in the class `|u| ≤ C exp(a x²)`, continuous on
  `[0, T) × ℝ`, with the same initial values, agree on `[0, T) × ℝ`.

**Checks.**

- The barrier: `ψ_t = ψ_xx` for `t < T_b` (direct differentiation).
- The growth condition cannot be dropped: `tychonoffSolution` (2.3) and `0` are two solutions on
  `[0, 1) × ℝ`, continuous there, both `0` at time `0`; since `tychonoffSolution t 0 > 0` for
  `t > 0`, `tychonoffSolution` satisfies no bound `C exp(a x²)` on `(0, 1) × ℝ`.

*Needs:* Tau Ceti `TauCeti.le_of_deriv_le_laplacian_le_parabolicBoundary`; Mathlib
`InnerProductSpace.laplacian_eq_iteratedDeriv_real`.

### 2.2 Representation in Tychonoff's class

Prove `eq_heatCauchyPotential_of_growth`: let `a > 0`, let `u` be continuous on `[0, T) × ℝ`,
`IsHeatSolutionOn u ((0, T) × ℝ)`, and `|u(t, x)| ≤ C exp(a x²)` on `[0, T) × ℝ`. If
`0 ≤ s < t < T` and `t − s < 1/(4a)`, then
`u(t, x) = TauCeti.heatCauchyPotential (u s) (t − s) x`, that is
`u(t, x) = ∫ K_(t−s)(x − y) u(s, y) dy`.

Route. (Proved here from 1.2 and 2.1.) Choose `c` with `a < c` and `t − s < 1/(4c)`. The datum
`g = u(s, ·)` is continuous and `exp(−c y²) g(y)` is integrable, so 1.2 applies to
`w = TauCeti.heatCauchyPotential g` on `[0, 1/(4c))`. From `|g(y)| ≤ C exp(a y²)` and the
Gaussian integral `∫ K_τ(x − y) exp(a y²) dy = (1 − 4aτ)^(−1/2) exp(a x²/(1 − 4aτ))` for
`4aτ < 1` (completing the square, Mathlib `integral_gaussian`),
`|w(τ, x)| ≤ C (1 − 4aτ)^(−1/2) exp(a x²/(1 − 4aτ))`. Pick `T'` with `t − s < T'`,
`T' ≤ min(T − s, 1/(4c))`; on `[0, T') × ℝ` the difference `d(τ, x) = u(s + τ, x) − w(τ, x)` is
continuous, solves the equation pointwise, is `0` at `τ = 0`, and
`|d| ≤ C' exp(a' x²)` with `a' = a/(1 − 4aT')`. Then 2.1 for `d` and `−d` gives `d = 0`, and
`τ = t − s` gives the claim.

**Checks.**

- The step bound `t − s < 1/(4a)` cannot be dropped. With `z = a(1 + i)`, the real part of
  `(1 − 4zt)^(−1/2) exp(z x²/(1 − 4zt))` (principal root; `1 − 4zt` stays off `(−∞, 0]` for `t ≥ 0`)
  is continuous on `[0, ∞) × ℝ` and solves the equation for `t > 0`. The real part of the exponent
  is `a(1 − 8at)/((1 − 4at)² + 16a²t²)` times `x²`, at most `a x²`, and `|1 − 4zt|² ≥ 1/2`, so
  `|u| ≤ 2^(1/4) exp(a x²)` for all `t ≥ 0` (for `a = 1/3` the exponent's coefficient is
  `(3 − 8t)/(32t² − 24t + 9)`, maximal `1/3` at `t = 0`). The initial value `exp(a y²) cos(a y²)` is
  not integrable against `K_τ(x − ·)` for `τ ≥ 1/(4a)`, so for such steps the Bochner integral is
  `0` while `u` is not identically `0`.
- `u(t, x) = x² + 2t` is in the class for every `a > 0`, and
  `∫ K_τ(x − y)(y² + 2s) dy = x² + 2s + 2τ`.

*Needs:* 1.2, 2.1; Tau Ceti `TauCeti.heatCauchyPotential_zero`; Mathlib `integral_gaussian`.

### 2.3 Tychonoff's example

Prove `tychonoff_nonuniqueness`: for all `t`, `x` the series
`Σₖ φ⁽ᵏ⁾(t) x²ᵏ/(2k)!` with `φ = tychonoffProfile` converges; its sum `tychonoffSolution` is
smooth on `ℝ²` and solves the heat equation everywhere; it is `0` for `t ≤ 0`; and
`tychonoffSolution t 0 = exp(−1/t²)` for `t > 0`.

Route. (Angenent, *The Tychonov solution*, equations (1)–(3); Tychonoff 1935.) Gevrey bound: for
`t > 0`, `ζ ↦ exp(−ζ^(−2))` is holomorphic on the disc `|ζ − t| < t`; on the circle
`ζ = t(1 + w/2)`, `|w| = 1`, the number `(1 + w/2)^(−2)` has modulus `≥ 4/9` and argument at most
`π/3`, so `Re ζ^(−2) ≥ 2/(9t²)`. Cauchy's estimate gives
`|φ⁽ᵏ⁾(t)| ≤ k! (2/t)ᵏ exp(−2/(9t²))`, and maximizing over `t`,
`|φ⁽ᵏ⁾(t)| ≤ k! 2ᵏ (9k/(4e))^(k/2) ≤ C Aᵏ k^(3k/2)` for all `t > 0`. The same bound shows that every
derivative tends to `0` as `t → 0⁺`, so `φ` is smooth on `ℝ` with `φ⁽ᵏ⁾ = 0` on `(−∞, 0]`. Since
`(2k)! ≥ (2k/e)^(2k)`, the terms `φ⁽ᵏ⁺ʲ⁾(t) x^(2k−m)/(2k − m)!` of every termwise partial derivative
`∂ₜʲ∂ₓᵐ` are bounded on `ℝ × [−L, L]` by a summable sequence; with a smooth cutoff in `x`, Mathlib's
`contDiff_tsum` gives smoothness and termwise differentiation. Then
`∂ₜ u = Σₖ φ⁽ᵏ⁺¹⁾ x²ᵏ/(2k)!` and `∂ₓ²u = Σ_{k≥1} φ⁽ᵏ⁾ x^(2k−2)/(2k − 2)!`, the same series. For
`t ≤ 0` every term is `0`; at `x = 0` only the term `k = 0` survives.

**Checks.**

- The termwise identity: the coefficient of `x²ᵏ` in `∂ₓ²` of `Σ φ⁽ᵏ⁾ x²ᵏ/(2k)!` is
  `φ⁽ᵏ⁺¹⁾/(2k)!`, the coefficient in `∂ₜ`.

*Needs:* Mathlib `contDiff_tsum`, Cauchy's estimate for holomorphic functions
(`Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`), `Nat.factorial`.

### Examples

`x² + 2t` and `exp(x + t)` are in Tychonoff's class; the complex Gaussian of 2.2 is in the class
for all `t ≥ 0` but its initial value has a divergent Gauss–Weierstrass integral at times
`≥ 1/(4a)`; Tychonoff's solution is outside every class `C exp(a x²)`.

### Dependencies

Layer 1; Tau Ceti's maximum principle on bounded cylinders and Cauchy heat potential; Mathlib's
Gaussian integral, `contDiff_tsum` and Cauchy estimates.

## Layer 3: Widder's theorems on nonnegative solutions

### 3.1 Nonnegative solutions are determined by their initial values

Prove `eq_heatCauchyPotential_of_nonneg`: let `T > 0` and let `u` be continuous on `[0, T) × ℝ`,
of class `C²` on `(0, T) × ℝ`, a solution there, and `u ≥ 0` on `(0, T) × ℝ`. Then
`y ↦ exp(−c y²) u(0, y)` is integrable for every `c > 1/(4T)`, and
`u(t, x) = TauCeti.heatCauchyPotential (u 0) t x` for `0 < t < T`.

- With `u(0, ·) = 0`: a nonnegative solution with zero initial values is `0` (Widder 1944).

Route. (Widder 1944, recalled in Eldredge–Saloff-Coste, introduction; the route is proved here
from 1.2 and 2.1.)

*Step A (lower bound).* For a function `h ≥ 0` with the hypotheses of the theorem on `[0, T')` and
`0 ≤ r < t < T'`: `∫ K_(t−r)(x − y) h(r, y) dy ≤ h(t, x)`. Let `χ_R` be continuous, `0 ≤ χ_R ≤ 1`,
`1` on `[−R, R]`, `0` outside `[−R − 1, R + 1]`. The datum `χ_R h(r, ·)` is continuous with compact
support, so by 1.2 (for every `c`) its potential `w_R` solves the equation on `(0, ∞) × ℝ`, is
continuous on `[0, ∞) × ℝ`, and `|w_R| ≤ max χ_R h(r, ·)` (`TauCeti.norm_heatCauchyPotential_le`).
On `[0, T' − r)` the function `w_R(τ, x) − h(r + τ, x)` satisfies 2.1 with `a = 0` (it is
`≤ max χ_R h(r, ·)` because `h ≥ 0`) and is `≤ 0` at `τ = 0`, so `w_R(t − r, x) ≤ h(t, x)`. Monotone
convergence as `R → ∞` gives the claim.

*Step B.* Apply Step A to `u` with `r = 0`: for `t < T`, `∫ K_t(x − y) u(0, y) dy ≤ u(t, x) < ∞`.
For `c > 1/(4T)` pick `t` with `1/(4c) < t < T`; then `exp(−c y²) ≤ (4πt)^(1/2) K_t(y)`, so
`exp(−c y²) u(0, y)` is integrable. Fix `T' < T` and choose `c > 1/(4T)` with `1/(4c) > T'`; by 1.2,
`h = u − TauCeti.heatCauchyPotential (u 0)` is continuous on `[0, T') × ℝ`, of class `C²` on
`(0, T') × ℝ`, a solution there, `0` at time `0`, and `h ≥ 0` by Step A.

*Step C.* Let `H(τ, x) = ∫₀^τ h(r, x) dr`. Then `H ≥ 0`, `H(0, ·) = 0`, `H` is continuous, and
`∂_τ H = h(τ, ·)` (fundamental theorem of calculus). For `0 < ε < τ`, differentiation under the
integral and the equation give `∂ₓ²∫_ε^τ h dr = ∫_ε^τ ∂_r h dr = h(τ, ·) − h(ε, ·)`; as `ε → 0`
these converge to `H(τ, ·)` and to `h(τ, ·)` locally uniformly in `x` (uniform continuity of `h`
on compact sets of `[0, T') × ℝ`), so `H(τ, ·)` is `C²` with `∂ₓ²H = h(τ, ·) = ∂_τ H ≥ 0` (Mathlib
`hasDerivAt_of_tendstoUniformlyOn`, twice; the first derivatives converge locally uniformly
too, since by Taylor's formula `F'(x) = F(x + 1) − F(x) − ∫₀¹ (1 − σ) F''(x + σ) dσ` for each
`F = ∫_ε^τ h dr`). In particular `H(τ, ·)` is convex.

*Step D (Tychonoff bound for `H`).* Fix `0 < τ₀ < t < T'`. For `0 ≤ r ≤ τ ≤ τ₀`,
`K_(t−r)(y) ≥ (4πt)^(−1/2) exp(−y²/(4(t − τ₀)))`; integrating Step A for `h` (at `x = 0`) over
`r ∈ [0, τ]` and using Tonelli,
`∫ exp(−y²/(4(t − τ₀))) H(τ, y) dy ≤ (4πt)^(1/2) t h(t, 0)`. Convexity gives
`H(τ, x) ≤ ½ ∫_(x−1)^(x+1) H(τ, y) dy` (average of `H(τ, x − s)` and `H(τ, x + s)` over
`s ∈ [0, 1]`), hence `H(τ, x) ≤ C exp((|x| + 1)²/(4(t − τ₀))) ≤ C' exp(x²/(2(t − τ₀)))` on
`[0, τ₀] × ℝ`. Now 2.1 applies to `H` on `[0, τ₀)`, so `H ≤ 0`, hence `H = 0` and `h = ∂_τ H = 0`
on `(0, τ₀)`. Since `τ₀ < T' < T` are arbitrary, `u(t, ·) = TauCeti.heatCauchyPotential (u 0) t`
for `0 < t < T`.

**Checks.**

- Nonnegativity cannot be dropped: `tychonoffSolution` (2.3) is continuous on `[0, 1) × ℝ`,
  smooth, `0` at time `0`, and not identically `0`; by this theorem it takes negative values.
- `u(t, x) = K_(t+1)(x)` is nonnegative and continuous on `[0, ∞) × ℝ`, and
  `∫ K_t(x − y) K_1(y) dy = K_(t+1)(x)` (`TauCeti.heatKernel_convolution_heatKernel`).
- The exponent is exact: `u = (1 − 4at)^(−1/2) exp(a x²/(1 − 4at))` on `[0, T)`, `T = 1/(4a)`, has
  `u(0, y) = exp(a y²)`, and `exp(−c y²) exp(a y²)` is integrable exactly when `c > a = 1/(4T)`.

*Needs:* 1.2, 2.1; Tau Ceti `TauCeti.norm_heatCauchyPotential_le`,
`TauCeti.heatCauchyPotential_eq_convolution`, `TauCeti.heatKernel_convolution_heatKernel`;
Mathlib `MeasureTheory.lintegral_iSup` (monotone convergence),
`intervalIntegral.integral_hasDerivAt_right`, `hasDerivAt_of_tendstoUniformlyOn`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `ConvexOn`.

### 3.2 Widder's representation theorem

Prove `widder_representation`: let `T > 0` and let `u ≥ 0` be of class `C²` on `(0, T) × ℝ` and a
solution there. Then there is exactly one measure `ν` such that `y ↦ exp(−c y²)` is
`ν`-integrable for every `c > 1/(4T)` and `u(t, x) = gaussWeierstrass ν t x` for `0 < t < T`.

- Conversely, by 1.1 every such `ν` gives a nonnegative smooth solution on `(0, T) × ℝ`.

Route. (Widder 1944; Eldredge–Saloff-Coste, introduction, equation (1.3), and the opening of
Section 7, for `ℝⁿ` and `T = ∞`; proved here from 3.1.) *Representation from later slices.* For
`0 < δ < T`, 3.1 applied to `u(δ + ·, ·)` on `[0, T − δ)` gives
`u(t, x) = ∫ K_(t−δ)(x − y) u(δ, y) dy` for `δ < t < T`, and `exp(−c y²) u(δ, y)` integrable for
`c > 1/(4(T − δ))`. *Compactness.* Fix `c₀` with `1/(4T) < c₀` and put
`ρ_δ = exp(−c₀ y²) u(δ, y) dy`. Fix `t₀` with `1/(4c₀) < t₀ < T`. For `δ < (t₀ − 1/(4c₀))/2`,
`u(t₀, 0) = ∫ K_(t₀−δ)(y) u(δ, y) dy ≥ (4πt₀)^(−1/2) ∫ exp(−y²/(4(t₀ − δ))) u(δ, y) dy`, and
`c₀ − 1/(4(t₀ − δ)) ≥ η > 0` with `η` independent of `δ`; so `ρ_δ(ℝ) ≤ (4πt₀)^(1/2) u(t₀, 0)` and
`ρ_δ({|y| > R}) ≤ (4πt₀)^(1/2) u(t₀, 0) exp(−ηR²)`; Prokhorov's theorem (Mathlib
`isCompact_setOfPred_finiteMeasure_mass_le_compl_isCompact_le`) gives `δₙ → 0` with
`ρ_(δₙ) → ρ` weakly. Put `ν = exp(c₀ y²) ρ`. *Passage to the limit.* For `0 < t < 1/(4c₀)`, the
functions `y ↦ K_(t−δ)(x − y) exp(c₀ y²)` are bounded, continuous and converge uniformly on `ℝ` to
`K_t(x − y) exp(c₀ y²)` as `δ → 0`, since `1/(4t) > c₀` makes them all tend to `0` at infinity
uniformly; so `u(t, x) = gaussWeierstrass ν t x` for `t < 1/(4c₀)`. For larger `t < T`, use the
first step at `δ = s < 1/(4c₀)`, Tonelli and `TauCeti.heatKernel_convolution_heatKernel`:
`∫ K_(t−s)(x − y) ∫ K_s(y − z) dν(z) dy = ∫ K_t(x − z) dν(z)`. *Integrability.* For
`c > 1/(4T)` pick `t < T` with `1/(4t) < c`; then `exp(−c z²) ≤ C K_t(z)` and
`∫ K_t(z) dν(z) = u(t, 0) < ∞`. *Uniqueness.* If `ν'` also represents `u`, then for continuous `φ`
with compact support, Fubini gives `∫ φ(x) u(t, x) dx = ∫ (K_t ⋆ φ) dν`; as `t → 0`,
`K_t ⋆ φ → φ` pointwise with `|K_t ⋆ φ(z)| ≤ C exp(−c z²)` for some `c > 1/(4T)` and all small `t`,
so `∫ φ dν = ∫ φ dν'`. Then the finite measures `exp(−c y²) ν` and `exp(−c y²) ν'` agree on all
compactly supported continuous functions, hence (multiplying a bounded continuous function by
cutoffs `χ_R` and letting `R → ∞` by dominated convergence) on all bounded continuous functions,
and are equal; so `ν = ν'`.

**Checks.**

- `u = K_t(x)`: `ν = δ₀`. `u = exp(x + t)`: `ν = exp(y) dy`, since
  `∫ K_t(x − y) exp(y) dy = exp(x + t)`, and `exp(−c y²) exp(y)` is integrable for every `c > 0`.
- Uniqueness needs the integrability clause: the measure `exp(exp(y²)) dy` makes every integral
  `∫ K_t(x − y) dν(y)` diverge, so its Bochner integral is `0`; it would "represent" `u = 0` next
  to `ν = 0` without the clause.
- `u = (1 − 4at)^(−1/2) exp(a x²/(1 − 4at))` on `(0, 1/(4a))`: `ν = exp(a y²) dy`, integrable
  against `exp(−c y²)` exactly for `c > a`.

*Needs:* 1.1, 3.1; Tau Ceti `TauCeti.heatKernel_convolution_heatKernel`; Mathlib
`isCompact_setOfPred_finiteMeasure_mass_le_compl_isCompact_le`,
`MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`, `Measure.withDensity`,
`MeasureTheory.integral_integral_swap`.

### Examples

`K_t(x)` with `ν = δ₀`, `exp(x + t)` with `ν = exp(y) dy`, `exp(t) cosh(x)` with
`ν = cosh(y) dy`, and the explicit
Gaussians `(1 − 4at)^(−1/2) exp(a x²/(1 − 4at))` with `ν = exp(a y²) dy`.

### Dependencies

Layers 1 and 2; Tau Ceti's semigroup identity of the kernel and the maximum bound of the Cauchy
potential; Mathlib's Prokhorov theorem, uniqueness of finite measures from integrals of continuous
functions, monotone convergence and Fubini.

## Layer 4: the Appell transform, heat polynomials and ancient solutions

### 4.1 The Appell transform

Prove `appellTransform_isHeatSolutionOn`: let `S` be open, `u` of class `C²` on `S` and a solution
there. Then `appellTransform u` is of class `C²` and a solution on
`{(t, x) : t > 0, (−1/t, x/t) ∈ S}`.

Route. (Appell's transformation, in the form of Güngör, Example 2.4, equation (2.24) with
`y = 0`; the computation is done here.) The map `(t, x) ↦ (−1/t, x/t)` is smooth on `t > 0` and
`K` is smooth there, so `v = K · (u ∘ that map)` is `C²`. With `w(t, x) = u(−1/t, x/t)`:
`w_t = t^(−2)(u_t − x u_x)`, `w_x = u_x/t`, `w_xx = u_xx/t²`, and `K_t = (x²/(4t²) − 1/(2t))K`,
`K_x = −(x/(2t))K`, `K_xx = (x²/(4t²) − 1/(2t))K`. Hence
`v_t − v_xx = K(w_t + (x/t) w_x − w_xx) = K t^(−2)(u_t − u_xx) = 0`, the derivatives of `u` taken at
`(−1/t, x/t)`.

**Checks.**

- `u = 1` on `ℝ²`: `appellTransform u = K_t(x)` on `t > 0`.
- `u = exp(bx + b²t)`: `appellTransform u (t, x) = K_t(x − 2b)`, since
  `−x²/(4t) + bx/t − b²/t = −(x − 2b)²/(4t)`.
- `u = x³ + 6xt`, `x⁴ + 12x²t + 12t²` and `K_(t+5)(x)`: the identity
  `t²(v_t − v_xx)/K = (u_t − u_xx)(−1/t, x/t)` checked by computer algebra, and for a general `u`.

*Needs:* Tau Ceti `TauCeti.heatKernel`, `TauCeti.contDiff_heatKernel`,
`TauCeti.hasDerivAt_heatKernel`, `TauCeti.laplacian_heatKernel`; Mathlib `ContDiffOn.comp`,
`InnerProductSpace.laplacian_eq_iteratedDeriv_real`.

### 4.2 Heat polynomials

Prove `heatPolynomial_properties`: every `vₙ` solves the heat equation on `ℝ²`; for `t ≥ 0`,
`TauCeti.heatCauchyPotential (y ↦ yⁿ) t x = vₙ(t, x)`; for all real `t`, `x`, `z`,
`Σₙ vₙ(t, x) zⁿ/n! = exp(xz + tz²)`; and `vₙ(−1/2, x) = Heₙ(x)`.

Route. (Güngör, Section 4.2, for the formula and the first two items; proved here.) *Equation.* The
coefficient of `x^(n−2k) t^(k−1)` in `∂ₜvₙ` is `k · n!/(k!(n − 2k)!)`, and in `∂ₓ²vₙ` it is
`n!/((k − 1)!(n − 2k + 2)!) · (n − 2k + 2)(n − 2k + 1)`, the same number. *Generating function.*
`exp(xz) exp(tz²) = Σ_j (xz)ʲ/j! · Σ_k (tz²)ᵏ/k!`, and the Cauchy product of these absolutely
convergent series collects `Σ_(j+2k=n) xʲtᵏ/(j! k!) = vₙ/n!` in front of `zⁿ` (Mathlib
`Real.exp_add`, `NormedSpace.exp_eq_tsum`,
`tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm`). *Moments.* For `t > 0`, `y ↦ K_t(x − y)`
is the density of `gaussianReal x (2t)`, whose moment generating function is `exp(xz + tz²)`
(Mathlib `mgf_gaussianReal`). Since `∫ K_t(x − y) exp(|z y|) dy < ∞`, the series `Σₙ zⁿ yⁿ/n!` may
be integrated termwise, so `Σₙ (∫ K_t(x − y) yⁿ dy) zⁿ/n! = exp(xz + tz²) = Σₙ vₙ(t, x) zⁿ/n!` for
all real `z`; comparing coefficients of the two power series gives the moments, and
`TauCeti.heatCauchyPotential_eq_convolution` identifies the potential with the integral. At `t = 0`
both sides are `xⁿ`. *Hermite.* At `t = −1/2` the generating function is `exp(xz − z²/2)`, which is
Tau Ceti's `Polynomial.hasSum_hermite_generating_function` (at real `x` and `z`); uniqueness of
power series coefficients gives `vₙ(−1/2, x) = Heₙ(x)`.

**Checks.**

- `v₂(−1/2, x) = x² − 1 = He₂(x)`, `v₄(−1/2, x) = x⁴ − 6x² + 3 = He₄(x)`. The plausible variants
  differ: the physicists' `H₂ = 4x² − 2` is not `v₂(−1/2, x)`, and the normalization
  `Hₙ(x) = uₙ(x, −1)` written in Güngör's survey gives `v₂(−1, x) = x² − 2`, which is not `He₂`.
- For `n ≤ 8`, `∫ K_t(x − y) yⁿ dy = vₙ(t, x)`, `vₙ(−1/2, ·) = Heₙ`, `∂ₜvₙ = ∂ₓ²vₙ`, and the first
  ten coefficients of `exp(xz + tz²)` are `vₙ/n!`, checked by computer algebra.

*Needs:* Mathlib `Polynomial.hermite`, `Polynomial.aeval`, `mgf_gaussianReal`,
`gaussianPDFReal`, `Real.exp_add`, `HasFPowerSeriesAt.eq_formalMultilinearSeries`; Tau Ceti
`Polynomial.hasSum_hermite_generating_function`, `TauCeti.heatCauchyPotential_eq_convolution`,
`TauCeti.heatCauchyPotential_zero`.

### 4.3 Nonnegative ancient solutions

Prove `widder_ancient_representation`: let `u ≥ 0` be of class `C²` on `(−∞, 0) × ℝ` and a solution
there. Then there is exactly one measure `α` such that `z ↦ exp(xz + tz²)` is `α`-integrable for all
`t < 0` and `x`, and `u(t, x) = ∫ exp(xz + tz²) dα(z)` for all `t < 0` and `x`.

Route. (Widder 1963, as recalled by Lin–Zhang after their Theorem 1.1, on
`ℝⁿ × (−∞, 0]`; proved here from 3.2 and 4.1, with the open half-line.) *Existence.* By 4.1 with
`S = (−∞, 0) × ℝ`, `w = appellTransform u` is a nonnegative `C²` solution on `(0, ∞) × ℝ`. For each
`n ≥ 1`, 3.2 on `(0, n)` gives a measure `νₙ`; the uniqueness in 3.2 on `(0, n)` shows that `ν_m`
restricts to the representation on `(0, n)` for `m ≥ n`, so all `νₙ` are one `ν` with
`∫ exp(−c y²) dν < ∞` for every `c > 0`. For `t < 0` put `s = −1/t`, `ξ = s x`; then
`u(t, x) = w(s, ξ)/K_s(ξ) = ∫ exp(ξ y/(2s) − y²/(4s)) dν(y) = ∫ exp(xy/2 + ty²/4) dν(y)`. Let `α` be
the image of `ν` under `y ↦ y/2`; then `u(t, x) = ∫ exp(xz + tz²) dα(z)`, and integrability follows
from `exp(xz + tz²) ≤ C exp(−c (2z)²)` for `c < −t/4`. *Uniqueness.* If `α'` also represents `u`,
then at `t = −1` the finite measures `exp(−z²) α` and `exp(−z²) α'` have the same moment generating
function `x ↦ u(−1, x)`, finite on all of `ℝ`; `TauCeti.Measure.ext_of_mgf` gives equality, so
`α = α'`.

**Checks.**

- `u = exp(x + t)`: `α = δ₁`. `u = 1`: `α = δ₀`. `u = exp(t) cosh(x)`: `α = (δ₁ + δ₋₁)/2`.
- The change of variables: `K_s(ξ − y)/K_s(ξ)` at `s = −1/t`, `ξ = −x/t` is
  `exp(xy/2 + ty²/4)`, checked by computer algebra.

*Needs:* 3.2, 4.1; Tau Ceti `TauCeti.Measure.ext_of_mgf`; Mathlib `Measure.map`,
`Measure.withDensity`, `ProbabilityTheory.mgf`.

### 4.4 A Liouville theorem for ancient solutions

Prove `ancient_eq_const_of_bddAbove_slice`: let `u` be of class `C²` on `(−∞, 0) × ℝ`, a solution
there, with `u ≥ −B` there, and `u(t₀, x) ≤ M` for some `t₀ < 0` and all `x`. Then `u` is constant
on `(−∞, 0) × ℝ`.

Route. (Proved here from 4.3.) `u + B` is a nonnegative `C²` solution, so by 4.3
`u + B = ∫ exp(xz + tz²) dα(z)`. At `t₀`, `∫ exp(xz) exp(t₀ z²) dα(z) ≤ M + B` for all `x`. On
`z > 0`, `exp(xz) ↑ ∞` as `x → ∞`, so by monotone convergence `α((0, ∞)) = 0`; likewise
`α((−∞, 0)) = 0` with `x → −∞`. Hence `α = α({0}) δ₀` and `u = α({0}) − B`.

**Checks.**

- The slice bound cannot be dropped: `exp(x + t) ≥ 0` is unbounded on every slice and not constant.
- The lower bound cannot be dropped: `tychonoffSolution(t − t₀, x)` with `t₀ < 0` is a smooth
  ancient solution, `0` on the slice `t₀` (so bounded there), and not constant; by the theorem it
  is unbounded below on `(−∞, 0) × ℝ`.

*Needs:* 4.3; Mathlib `MeasureTheory.lintegral_iSup`.

### Examples

`exp(x + t)` and `exp(t) cosh(x)` with their measures `δ₁` and `(δ₁ + δ₋₁)/2`; the heat polynomials
`x² + 2t`, `x³ + 6xt`; the Appell images `K_t(x)` of `1` and `K_t(x − 2b)` of `exp(bx + b²t)`.

### Dependencies

Layer 3 (3.2) for 4.3 and 4.4; Tau Ceti's heat kernel, Cauchy heat potential, Hermite generating
function and determinacy from the moment generating function; Mathlib's Gaussian law and its
moment generating function.

## Scope and ownership

This roadmap owns, on the line: the Gauss–Weierstrass integral of measures and functions of
Gaussian growth (Layer 1), Tychonoff's comparison principle, representation and example (Layer 2),
Widder's uniqueness and representation theorems (Layer 3), and the Appell transform, the heat
polynomials and the representation and Liouville theorem for ancient solutions (Layer 4). Each is
stated in one space dimension; the higher-dimensional forms (Aronson's extension of Widder's
theorem, Tychonoff in `ℝⁿ`) are not treated here.

Already in the libraries or on main, and therefore not targets:

- the heat kernel, its mass, positivity, semigroup identity and equation, the Cauchy heat potential
  of a function, its initial values, and its theory for bounded, Hölder and uniformly continuous
  data (Tau Ceti `Analysis/PDE/HeatKernel`);
- the maximum principle on bounded cylinders and the comparison and uniqueness principles on the
  whole space for solutions with bounded difference (Tau Ceti
  `Analysis/PDE/MaximumPrinciple/Parabolic`); 2.1 extends the latter, on the line, from bounded
  differences to Tychonoff's class;
- the heat semigroup on `Lᵖ` and on bounded uniformly continuous functions, uniqueness among
  bounded solutions with uniformly continuous initial values, and the ill-posedness of the
  backward problem (PDE, Layer 6, Sections 6.3, 6.6 and 6.7); there also the comparison
  principle for bounded solutions of variable-coefficient equations (6.5) and weighted classes
  `u/w` for weights whose logarithm has bounded derivatives (6.9), which admit `exp(c|x|)` and
  exclude `exp(x²)`;
- the probabilists' Hermite polynomials (Mathlib) and their generating function (Tau Ceti), used in
  4.2.

FinancialMathematics, Section 4.2, uses Tychonoff's solution in a Check to show that the
Black–Scholes uniqueness class cannot be dropped; 2.3 is that solution as a theorem.

**Prior formalization.** The repository
[atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; Apache-2.0 with a
notice that the code is not intended for training machine-learning models; read at commit
841bf7f5f) has a theory of the heat equation on the line `uₜ = ν uₓₓ` in
`MathlibExt/Analysis/PDE`. Relevant here:

- `HeatWholeLine.lean`: comparison for subsolutions on `[0, T] × ℝ` with a one-sided bound
  `M exp(c|x|)` uniform on the strip (`nonpos_of_heat_subsolution_of_le_exp`), and uniqueness in
  that class (`eq_of_heat_equation`); this is 2.1 for the smaller class `exp(c|x|)`, and its
  header states that no quadratic-exponential theorem is asserted.
- `HeatKernelExponentialGrowth.lean` and `HeatKernelUniqueness.lean`: the heat convolution of
  continuous data with `|f| ≤ M exp(c|x|)` is smooth for `t > 0`, solves the equation, attains its
  initial values (`heatSolution_contDiffOn_of_exp_growth`,
  `heatSolution_tendsto_zero_of_exp_growth`), and is the only solution in that class
  (`eq_heatSolution_of_exp_growth`): 1.2 and 2.2 for data of exponential, not Gaussian, growth.
- `v1/Atlas/IntroductionToPartialDifferentialEquations/code/CM5/HeatFundamental.lean`: the
  Cauchy problem `uₜ = D Δu` on `ℝⁿ` for continuous data with `|g(x)| ≤ a exp(b|x|²)`. Proved
  there: the convolution tends to `g(x)` as `t → 0⁺` at each `x`
  (`heat_cauchy_initial_condition`), and on each `[0, T']` with `T' < 1/(4Db)` it is bounded by
  some `A exp(B|x|²)` (`heat_cauchy_growth_bound`). Smoothness and the equation on
  `(0, 1/(4Db)) × ℝⁿ` (`cauchy_solution_smooth`, `heat_cauchy_solves_heat`) rest on lemmas left
  as `sorry`, and uniqueness in the Gaussian class (`heat_cauchy_uniqueness`) is stated with
  `sorry`. This is the setting of 1.2 and 2.2 with a pointwise growth bound in place of
  integrability; the joint continuity at `t = 0`, the explicit bound of 1.2, the comparison
  principle 2.1 and the representation 2.2 are not proved there. The collection
  [lemma](https://github.com/math-proof/lemma) (commit eb705e1) carries a copy of the proved part
  of this file.

Yongxi Lin's fork of Mathlib (`CoolRmal/mathlib4`, file `Mathlib/tychonov_counterexample.lean`,
commit c68bf62, announced on the Lean Zulip in October 2025) defines Tychonoff's series for the
profile `exp(−t^(−α))`, `α > 1`, proves the Cauchy estimate for the profile, and states that the
sum is a classical solution on `(0, ∞) × ℝ`, with two `sorry`s left (local uniform summation of
tails, and the smoothness of locally uniformly convergent series). It does not treat `t ≤ 0` or
joint smoothness on `ℝ²`, which 2.3 asks for. LeanPool's
[lean-pool](https://github.com/LeanPool/lean-pool) (commit 6b2b998),
`LeanPool/MathFin/Probability/Gaussian/FeynmanKacHeatEquation.lean`, proves the equation
`∂ₜ = ½∂ₓ²` for the Gaussian convolution of continuous data with `|h(z)| ≤ exp(z)`.

M. Cipollina's [SpinGlass](https://github.com/or4nge19/SpinGlass) (Apache-2.0, commit dc1d382),
`Common/Mathlib/Probability/Distributions/Gaussian/HeatSemigroup.lean`, proves the Gaussian heat
semigroup `𝔼 H(x + g√s)` on functions with `|H| ≤ C exp(c|x|)`: semigroup property, joint
continuity, and the equation `∂ₛ = ½∂ₓ²`. W. Sun's [PDE](https://github.com/weiran-sun/PDE)
(Apache-2.0, commit 0ab5d79), `PDE/Basics/Heat`, has the kernel on the line, the maximum principle
on an interval and the initial limit for bounded data. In none of the repositories read
(besides these, MCMC, physlib, cslib, lean-CA, lean-CKMA, lean-NASC, formal-conjectures and
Math-Formalization) is there a proof of the comparison principle or the representation in the
class `C exp(a x²)`, of Tychonoff's example on `ℝ²`, of Widder's theorems, of the Appell
transform, of the heat polynomials or of the representation of ancient solutions. An implementer
may reuse the growth estimates of atlas-lean for Layer 1 and the Cauchy estimate of Lin's file
for 2.3. Nothing in this roadmap was taken from these repositories.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/InnerProductSpace/Laplacian.lean`:
  `InnerProductSpace.laplacian_eq_iteratedDeriv_real` (`Δ f e = iteratedDeriv 2 f e` on `ℝ`). Used
  in 1.1, 2.1, 4.1.
- `Mathlib/Analysis/Calculus/ParametricIntegral.lean`:
  `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (differentiation under the integral with an
  integrable dominating function). Used in 1.1, 3.1.
- `Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean`: `integral_gaussian`
  (`∫ exp(−b x²) = √(π/b)`). Used in 2.2.
- `Mathlib/Analysis/Calculus/SmoothSeries.lean`: `contDiff_tsum` (smoothness of a series with
  summable bounds on all iterated derivatives). Used in 2.3.
- `Mathlib/Analysis/Calculus/UniformLimitsDeriv.lean`: `hasDerivAt_of_tendstoUniformlyOn`. Used in
  3.1.
- `Mathlib/MeasureTheory/Measure/Prokhorov.lean`:
  `isCompact_setOfPred_finiteMeasure_mass_le_compl_isCompact_le` (finite measures of mass at most
  `C` giving mass at most `uₙ → 0` to `Kₙᶜ`, `Kₙ` compact, form a compact set). Used in 3.2.
- `Mathlib/MeasureTheory/Measure/HasOuterApproxClosed.lean`:
  `ext_of_forall_integral_eq_of_IsFiniteMeasure` (finite measures with equal integrals of bounded
  continuous functions are equal). Used in 3.2.
- `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `gaussianPDFReal`, `mgf_gaussianReal`
  (the moment generating function `exp(μt + vt²/2)`). Used in 4.2.
- `Mathlib/RingTheory/Polynomial/Hermite/Basic.lean`: `Polynomial.hermite`. Used in 4.2.

### From Tau Ceti

- `TauCeti/Analysis/PDE/HeatKernel/Basic.lean`: `TauCeti.heatKernel`
  (`(4πt)^(−n/2) exp(−‖x‖²/(4t))`), `TauCeti.heatKernel_pos` (`t > 0`), `TauCeti.heatKernel_neg`,
  `TauCeti.contDiff_heatKernel`, `TauCeti.integral_heatKernel` (`t > 0`),
  `TauCeti.laplacian_heatKernel`, `TauCeti.hasDerivAt_heatKernel` (`t > 0`),
  `TauCeti.heatKernel_convolution_heatKernel` (`t, s > 0`).
- `TauCeti/Analysis/PDE/HeatKernel/CauchyPotential.lean`: `TauCeti.heatCauchyPotential`,
  `TauCeti.heatCauchyPotential_zero` (`F` complete), `TauCeti.heatCauchyPotential_eq_convolution`
  (`t > 0`), `TauCeti.norm_heatCauchyPotential_le` (`‖g‖ ≤ M` everywhere).
- `TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Basic.lean`:
  `TauCeti.le_of_deriv_le_laplacian_le_parabolicBoundary` (`K` compact; continuity on
  `[0, T] × K`, `C²` in space and differentiable in time on `(0, T) × interior K`, `∂ₜu ≤ Δu`
  there, `u ≤ m` on the bottom and the lateral side; conclusion `u ≤ m` on `[0, T] × K`). Used in
  2.1.
- `TauCeti/RingTheory/Polynomial/Hermite/GeneratingFunction.lean`:
  `Polynomial.hasSum_hermite_generating_function` (complex `x`, `t`:
  `Σ Heₙ(x) tⁿ/n! = exp(xt − t²/2)`). Used in 4.2.
- `TauCeti/Probability/Moments/Determinacy.lean`: `TauCeti.Measure.ext_of_mgf` (`ν` finite, `0`
  interior to the integrable-exponential set of `μ`, moment generating functions equal near `0`).
  Used in 4.3.

## References

- S. Angenent, *The heat equation — existence and uniqueness* and *The Tychonov solution*, lecture
  notes for Math 819, University of Wisconsin, 2016,
  `https://people.math.wisc.edu/~angenent/819.2016f/heatequationExistence.html` and
  `heatequationTychonov.html` in the same directory.
- N. Eldredge and L. Saloff-Coste, *Widder's representation theorem for symmetric local Dirichlet
  spaces*, arXiv:1204.1926.
- F. Güngör, *Equivalence and symmetries for linear parabolic equations and applications
  revisited*, arXiv:1501.01481 (Example 2.4 and Section 4.2).
- F. Lin and Q. S. Zhang, *On ancient solutions of the heat equation*, arXiv:1712.04091.
- A. Tychonoff, *Théorèmes d'unicité pour l'équation de la chaleur*, Mat. Sb. 42 (1935), 199–216.
- D. V. Widder, *Positive temperatures on an infinite rod*, Trans. Amer. Math. Soc. 55 (1944),
  85–95.
- D. V. Widder, *The role of the Appell transformation in the theory of heat conduction*, Trans.
  Amer. Math. Soc. 109 (1963), 121–134.
