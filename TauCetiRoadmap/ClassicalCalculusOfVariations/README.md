# Roadmap: classical calculus of variations in one variable

**Summary.** This roadmap formalizes the classical necessary and sufficient conditions for local
minima of an action `J(y) = ∫ₐᵇ L(x, y(x), y′(x)) dx` over real curves `y` on an interval `[a, b]`
with both endpoints fixed. The Lagrangian `L(x, y, z)` is a real function of three real variables,
of class `C¹`, `C²` or `C³` jointly as each theorem states. A weak local minimum is tested against
`C¹` curves close to `y` in value and slope; a strong local minimum against piecewise `C¹` curves
close in value only.

The headline theorems are these.

- **The Euler–Lagrange equation in du Bois-Reymond's form.** For `C¹` data, a `C¹` weak local
  minimum satisfies `L_z(x, y, y′) = c + ∫ₐˣ L_y(t, y, y′) dt` on `[a, b]`; in particular
  `x ↦ L_z(x, y(x), y′(x))` is differentiable on `(a, b)` with derivative `L_y`, with no second
  derivative of `y` assumed. A piecewise `C¹` strong local minimum satisfies the same identity on
  every open piece, with one constant.
- **Legendre's condition.** For `a < b` and `C²` data, along a `C¹` weak local minimum
  `L_zz(x, y(x), y′(x)) ≥ 0` at every `x ∈ [a, b]`.
- **Jacobi's sufficient condition.** For a `C³` Lagrangian, a `C²` extremal with `L_zz > 0` along
  it on `[a, b]` and no point of `(a, b]` conjugate to `a` (for the accessory equation
  `(P h′)′ = Q h`) is a strict weak local minimum.
- **Weierstrass' conditions.** For `C¹` data, along a piecewise `C¹` strong local minimum the excess
  `L(x, y, w) − L(x, y, y′) − (w − y′) L_z(x, y, y′)` is nonnegative for every slope `w` at every
  point of an open piece, and at every corner both `L_z` and `y′ L_z − L` take equal values on the
  two one-sided slopes (the Weierstrass–Erdmann conditions).
- **The isoperimetric rule.** A `C¹` weak local minimum of `J` among curves with a prescribed value
  of a second action `∫ M(x, y, y′) dx` (`L`, `M` of class `C¹`) is an extremal of `μ L + ν M` for
  some `(μ, ν) ≠ (0, 0)`; if `y` is not an extremal of `M`, one may take `μ = 1`.

The source is Liberzon's *Calculus of Variations and Optimal Control Theory*, Chapter 2 and §3.1.
The routes use Tau Ceti's du Bois-Reymond lemma, its linear ODE solutions (the Dyson series) and
Mathlib's differentiation under the integral, integration by parts and Lagrange multipliers.

Layer 1 is first-order theory for weak minima. Layer 2 is second-order theory: the second
variation, Legendre's condition, and Jacobi's sufficient condition in three steps (coercivity from
a positive solution of the accessory equation, existence of such a solution, the sufficiency
theorem). Layer 3 treats strong minima over piecewise `C¹` curves.

## Conventions

- A Lagrangian is `L : ℝ → ℝ → ℝ → ℝ`, written `L(x, y, z)` with `y` the value and `z` the slope.
  `onJets L` is `L` read on `ℝ × ℝ × ℝ`, and "`L` is `Cᵏ`" means `ContDiff ℝ k (onJets L)`.
  `partialY L` and `partialZ L` are the partial derivatives `L_y` and `L_z` (Mathlib `deriv` in
  one variable); `L_yy`, `L_yz`, `L_zz` are `partialY (partialY L)`, `partialZ (partialY L)`,
  `partialZ (partialZ L)`. "Along `y`" means evaluated at `(x, y(x), y′(x))`.
- A curve is a function `ℝ → ℝ` and `y′` is Mathlib's `deriv y`. "`C¹`" means `C¹` on all of `ℝ`.
  A function that is `C¹` on `[a, b]` with one-sided derivatives at the ends extends to a `C¹`
  function on `ℝ` by its tangent lines at `a` and `b`, and every quantity below depends only on
  values and slopes on `[a, b]`; so the convention loses nothing.
- `actionIntegral L a b y = ∫ x in a..b, L x (y x) (deriv y x)` is the action `J(y)`.
  `firstVariation L a b y η = ∫ₐᵇ (L_y η + L_z η′)` and
  `secondVariation L a b y η = ∫ₐᵇ (L_yy η² + 2 L_yz η η′ + L_zz η′²)`, coefficients along `y`.
  The second variation is the second derivative of `α ↦ J(y + α η)` at `0`; Liberzon's `δ²J` is
  half of it.
- `IsExtremal L a b y`: there is `c` with `L_z(x, y(x), y′(x)) = c + ∫ₐˣ L_y(t, y(t), y′(t)) dt`
  for every `x ∈ [a, b]`. For `a > b` the condition is empty.
- `IsWeakLocalMin L a b y`: there is `ε > 0` such that `J(y) ≤ J(z)` for every `C¹` curve `z` with
  `z(a) = y(a)`, `z(b) = y(b)` and `|z(x) − y(x)| < ε`, `|z′(x) − y′(x)| < ε` for all `x ∈ [a, b]`.
  `IsStrictWeakLocalMin` asks `J(y) < J(z)` for those `z` that differ from `y` somewhere on
  `[a, b]`. `IsConstrainedWeakLocalMin L M a b y` asks `J(y) ≤ J(z)` only for those `z` with
  `actionIntegral M a b z = actionIntegral M a b y`.
- Piecewise `C¹`. `IsC1OnPartition z t` for `t : Fin (n + 1) → ℝ` says that `t` is strictly
  increasing and `z` is `C¹` on each closed piece `[t_i, t_{i+1}]` (Mathlib `ContDiffOn` on
  `Icc`, so with one-sided derivatives at the ends of the piece). `IsPiecewiseC1On z a b` says
  this holds for some partition with `t_0 = a` and `t_n = b`; then `a ≤ b`. For such `z` and a
  continuous `L`, the integrand `x ↦ L(x, z(x), z′(x))` is almost everywhere strongly measurable for
  Lebesgue measure restricted to `[a, b]` (`z` is continuous on `[a, b]`, and `deriv z` is measurable
  by Mathlib `measurable_deriv`; off `[a, b]` the curve `z` is arbitrary) and bounded on `[a, b]`:
  on an open piece `z′` is the derivative of `z` on the closed piece,
  which is continuous there, and at the finitely many partition points `deriv z` is `0` or the
  common value of the one-sided derivatives. So the action of a piecewise `C¹` curve is a genuine
  integral, whatever `deriv` returns at the corners.
- `IsStrongLocalMin L a b y`: there is `ε > 0` such that `J(y) ≤ J(z)` for every piecewise `C¹`
  curve `z` on `[a, b]` with `z(a) = y(a)`, `z(b) = y(b)` and `|z(x) − y(x)| < ε` on `[a, b]`.
- At a partition point `c`, the one-sided slopes are `p⁻ = derivWithin y (Iic c) c` and
  `p⁺ = derivWithin y (Ici c) c`.
- Along a curve `y`, the accessory coefficients are `P(x) = L_zz(x, y(x), y′(x))` (`accessoryP`)
  and `Q(x) = L_yy(x, y(x), y′(x)) − d/dx L_yz(x, y(x), y′(x))` (`accessoryQ`); these are twice
  Liberzon's `P` and `Q`. `IsAccessorySolutionOn L y s h` says that for each `x ∈ s` the function
  `t ↦ P(t) h′(t)` has derivative `Q(x) h(x)` at `x` within `s`. For `a < c`,
  `IsConjugatePoint L y a c` says that some `C¹` solution `h` on `[a, c]` has `h(a) = h(c) = 0`
  and is not identically zero on `[a, c]`.
- `excess L x y z w = L(x, y, w) − L(x, y, z) − (w − z) L_z(x, y, z)` is the Weierstrass excess
  function.

## Layer 1: the first variation and the Euler–Lagrange equation

### 1.1 The first variation

`hasDerivAt_actionIntegral_add_smul`. For a `C¹` Lagrangian and `C¹` curves `y`, `η`, the function
`α ↦ J(y + α η)` has derivative `firstVariation L a b y η` at `α = 0`. No order between `a` and
`b` is needed.

Source: Liberzon §2.3.1, (2.12)–(2.14), p. 29. (Proved here.)

Route. For `x` between `a` and `b` and `|α| < 1` put
`F(α, x) = L(x, y(x) + α η(x), y′(x) + α η′(x))`. By the chain rule its `α`-derivative is
`L_y η + L_z η′` evaluated at `(x, y + α η, y′ + α η′)`. The points
`(x, y(x) + α η(x), y′(x) + α η′(x))` with `x ∈ [min a b, max a b]`, `|α| ≤ 1` form a compact
set (continuous image of a compact set) on which `L_y` and `L_z` are bounded, so the
`α`-derivative is bounded by a constant. Every `F(α, ·)` is continuous. Mathlib's
`intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le` with the constant bound gives
the derivative at `0`. The derivative of `y + α η` is `y′ + α η′` because both are differentiable.

*Needs:* Mathlib `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

### 1.2 The du Bois-Reymond form of the Euler–Lagrange equation

`firstVariation_eq_zero_iff_isExtremal`. Let `a ≤ b`, `L` be `C¹` and `y` be `C¹`. Then
`firstVariation L a b y η = 0` for every `C¹` curve `η` with `η(a) = η(b) = 0` if and only if `y`
is an extremal, that is, `L_z(x, y(x), y′(x)) = c + ∫ₐˣ L_y(t, y(t), y′(t)) dt` on `[a, b]` for
some constant `c`.

Source: Liberzon §2.3.3, (2.22)–(2.23) and Lemma 2.2, pp. 32–33; Lemma 2.2 is an exercise there,
and its content is Tau Ceti's du Bois-Reymond lemma. (Proved here.)

Route. Write `A(x) = L_y(x, y(x), y′(x))`, `B(x) = L_z(x, y(x), y′(x))`, both continuous on `ℝ`,
and `F(x) = ∫ₐˣ A`, which has derivative `A` everywhere (Mathlib
`intervalIntegral.integral_hasDerivAt_right`). For a `C¹` `η` with `η(a) = η(b) = 0`, integration
by parts (Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul` with `u = F`, `v = η`) gives
`∫ₐᵇ A η = F(b) η(b) − F(a) η(a) − ∫ₐᵇ F η′ = −∫ₐᵇ F η′`, so
`firstVariation L a b y η = ∫ₐᵇ (B − F) η′`.
- *Only if.* Every smooth `ψ` with `tsupport ψ ⊆ (a, b)` is `C¹` and vanishes at `a` and `b`, and
  `∫ₐᵇ (B − F) ψ′ = ∫ ψ′ (B − F)` over `ℝ` since `ψ′` vanishes off `(a, b)`. So
  `∫ ψ′ • (B − F) = 0` for all such `ψ`, and Tau Ceti's
  `ContinuousOn.exists_eqOn_const_Ioo_of_integral_deriv_smul_eq_zero` gives a constant `c` with
  `B − F = c` on `(a, b)`. If `a < b`, continuity of `B − F` extends this to `[a, b]`; if `a = b`,
  take `c = B(a)`, since `F(a) = 0`.
- *If.* If `B = c + F` on `[a, b]`, then `∫ₐᵇ (B − F) η′ = c (η(b) − η(a)) = 0` (Mathlib
  `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le` for `η`).

**Checks.**
- The hypothesis `a ≤ b` is needed. For `a = 1`, `b = 0`, `L = z²/2` and `y(x) = x²`, the set
  `[a, b]` is empty, so `y` is an extremal; but `η(x) = x(1 − x)` vanishes at both ends and
  `firstVariation L 1 0 y η = ∫₁⁰ 2x (1 − 2x) dx = 1/3 ≠ 0`.
- For the length `L = √(1 + z²)`, `L_y = 0` and `L_z = z/√(1 + z²)`, so a `C¹` curve is an
  extremal exactly when `y′` is constant on `[a, b]` (Liberzon Example 2.2).

*Needs:* Mathlib `intervalIntegral.integral_hasDerivAt_right`,
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`; Tau Ceti
`ContinuousOn.exists_eqOn_const_Ioo_of_integral_deriv_smul_eq_zero`.

### 1.3 The Euler–Lagrange equation for weak minima

`isExtremal_of_isWeakLocalMin`. If `L` is `C¹`, `y` is `C¹` and `y` is a weak local minimum, then
`y` is an extremal, and for every `x ∈ (a, b)` the function `t ↦ L_z(t, y(t), y′(t))` has
derivative `L_y(x, y(x), y′(x))` at `x`.

Source: Liberzon §2.3.3, from (2.22) to (2.23), p. 33. (Proved here.)

Route. If `a > b`, both conclusions are empty. Let `a ≤ b`, and let `η` be `C¹` with
`η(a) = η(b) = 0`. Since `η` and `η′` are bounded on `[a, b]`, for `|α|` small the curve
`y + α η` is a competitor in the definition of the weak local minimum, so `α ↦ J(y + α η)` has a
local minimum at `0`. By 1.1 and Mathlib's `IsLocalMin.hasDerivAt_eq_zero`,
`firstVariation L a b y η = 0`. By 1.2, `y` is an extremal. On `(a, b)`,
`L_z(t, y(t), y′(t)) = c + ∫ₐᵗ L_y` holds on a neighbourhood of `x`, and the right side has
derivative `L_y(x, y(x), y′(x))` at `x` (Mathlib `intervalIntegral.integral_hasDerivAt_right`).

**Checks.**
- An extremal need not be a weak local minimum (Liberzon Example 2.3): for `L = y z²` on `[0, 1]`,
  `y = 0` is an extremal (`L_y = z² = 0` and `L_z = 2 y z = 0` along it), and for
  `η(x) = sin(π x)`, `J(α η) = α³ ∫₀¹ sin(π x) π² cos²(π x) dx = 2π α³/3`, which is negative for
  every `α < 0`.

*Needs:* 1.1, 1.2; Mathlib `IsLocalMin.hasDerivAt_eq_zero`,
`intervalIntegral.integral_hasDerivAt_right`.

### 1.4 The isoperimetric multiplier rule

`exists_multipliers_isExtremal_of_isConstrainedWeakLocalMin`. Let `L` and `M` be `C¹`, `y` be
`C¹`, and let `y` be a weak local minimum of the action of `L` among the curves with the same
endpoints and the same action of `M`. Then there are `μ`, `ν`, not both zero, such that `y` is an
extremal of `μ L + ν M`.

Source: Liberzon §2.5.1, pp. 42–44: the statement with the abnormal multiplier is on p. 43, and its
proof is Exercise 2.9 there (a two-parameter family of curves and the inverse function theorem);
the proof below is written out in full. (Proved here.)

Route. If `a > b`, take `(μ, ν) = (1, 0)`: the extremal condition is empty. Let `a ≤ b`. Call `η`
admissible if it is `C¹` and `η(a) = η(b) = 0`, and write `δJ(η)` and `δC(η)` for the first
variations of the actions of `L` and of `M` at `y`.
- *Degenerate case.* If `δC(η) = 0` for every admissible `η`, then 1.2 applied to `M` makes `y` an
  extremal of `M`, which is the claim with `(μ, ν) = (0, 1)`.
- *Two-parameter family.* Otherwise fix an admissible `η₂` with `δC(η₂) ≠ 0`, and let `η₁` be any
  admissible curve. For `α = (α₁, α₂) ∈ ℝ²` put `y_α = y + α₁ η₁ + α₂ η₂`,
  `f(α) = actionIntegral M a b y_α` and `φ(α) = actionIntegral L a b y_α`. As in 1.1, Mathlib's
  `intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le` (the integrand is `C¹` in `α`,
  with derivative bounded on `[min a b, max a b] × {|α| ≤ 1}` by compactness) shows that `f` has at
  every `α` the derivative `v ↦ v₁ δC_α(η₁) + v₂ δC_α(η₂)`, the first variations at `y_α`. These
  are continuous in `α` (continuity of an integral of a jointly continuous integrand over a compact
  interval), so `f` is `C¹` by Mathlib's `contDiff_one_iff_hasFDerivAt`, hence strictly
  differentiable at `0` (`ContDiffAt.hasStrictFDerivAt`); likewise `φ`. For `α` small, `y_α` is a
  competitor whenever `f(α) = f(0)`, so `φ` has a local minimum at `0` on `{f = f(0)}`. Mathlib's
  `IsLocalExtrOn.exists_multipliers_of_hasStrictFDerivAt_1d` gives `(s, r) ≠ (0, 0)` with
  `s δC(ηᵢ) + r δJ(ηᵢ) = 0` for `i = 1, 2`.
- *One multiplier.* If `r = 0`, then `s ≠ 0` and `s δC(η₂) = 0`, a contradiction. So `r ≠ 0`, and
  with `λ = s/r`, `δJ(ηᵢ) = −λ δC(ηᵢ)`. From `i = 2`, `λ = −δJ(η₂)/δC(η₂)`, which does not depend on
  `η₁`. Hence `δJ(η) + λ δC(η) = 0` for every admissible `η`. The first variation of `L + λ M` is
  `δJ + λ δC` (the partial derivatives of `L + λ M` are the sums, both being differentiable), so
  1.2 makes `y` an extremal of `L + λ M`: the claim with `(μ, ν) = (1, λ)`.

The last sentence of the Summary follows: if `μ = 0`, then `ν ≠ 0` and `y` is an extremal of
`ν M`, hence of `M` (divide `c` and the identity by `ν`); so if `y` is not an extremal of `M`, then
`μ ≠ 0` and one divides by `μ`.

**Checks.**
- The abnormal case occurs (Liberzon p. 43). On `[0, 1]` let `M = √(1 + z²)`, prescribe
  `∫₀¹ M = 1` and `y(0) = y(1) = 0`, and let `L = y`. A `C¹` curve with these endpoints has
  `∫₀¹ √(1 + z′²) ≥ 1`, with equality only if `z′ = 0` on `[0, 1]`, so `y = 0` is the only
  competitor on `[0, 1]` and is a constrained weak local minimum. Along `y = 0`, `L_y = 1`,
  `L_z = 0`, `M_y = 0`, `M_z = 0`, so the extremal condition for `μ L + ν M` reads
  `0 = c + μ x` on `[0, 1]`, which forces `μ = 0`.

*Needs:* 1.1, 1.2; Mathlib `intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le`,
`contDiff_one_iff_hasFDerivAt`, `ContDiffAt.hasStrictFDerivAt`,
`IsLocalExtrOn.exists_multipliers_of_hasStrictFDerivAt_1d`.

### Examples

- `L = z² − y²` on `[0, T]`: `L_y = −2y`, `L_z = 2z`, so `y = 0` is an extremal for every `T`.
  Layer 2 decides for which `T` it is a minimum.

### Dependencies

1.2 uses Tau Ceti's du Bois-Reymond lemma; 1.3 uses 1.1 and 1.2; 1.4 uses 1.1, 1.2 and Mathlib's
Lagrange multiplier theorem.

## Layer 2: second variation, Legendre's condition and Jacobi's condition

### 2.1 The second variation

`hasDerivAt_firstVariation_add_smul`. For a `C²` Lagrangian and `C¹` curves `y`, `η`, the function
`α ↦ firstVariation L a b (y + α η) η` has derivative `secondVariation L a b y η` at `0`.

Source: Liberzon §2.6.1, (2.57), p. 47 (there with `L ∈ C³` and the factor `1/2`). (Proved here.)

Route. As in 1.1, with integrand `L_y η + L_z η′` at `(x, y + α η, y′ + α η′)`, whose
`α`-derivative is `L_yy η² + (∂_z L_y + ∂_y L_z) η η′ + L_zz η′²` and is bounded on the same compact
set. The mixed partials agree because `L` is `C²` (Mathlib `ContDiffAt.isSymmSndFDerivAt`), which
gives the coefficient `2 L_yz`.

*Needs:* Mathlib `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`ContDiffAt.isSymmSndFDerivAt`.

### 2.2 Legendre's necessary condition

`partialZZ_nonneg_of_isWeakLocalMin`. Let `a < b`, `L` be `C²`, `y` be `C¹` and a weak local
minimum. Then `L_zz(x, y(x), y′(x)) ≥ 0` for every `x ∈ [a, b]`.

Source: Liberzon §2.6.1, (2.61)–(2.62), pp. 48–50; the proof below uses a rescaled bump in place
of the pulse of Liberzon's Figure 2.12, and works with the unreduced second variation, so `y` need
not be `C²`. (Proved here.)

Route.
- *Second-order condition.* Let `η` be `C¹` with `η(a) = η(b) = 0` and `g(α) = J(y + α η)`. By 1.1
  applied to `y + α η` (note `y + (α + β) η = (y + α η) + β η`), `g` is differentiable everywhere
  with `g′(α) = firstVariation L a b (y + α η) η`; by 2.1, `g′` has derivative
  `s = secondVariation L a b y η` at `0`; by 1.3 (or Mathlib's `IsLocalMin.hasDerivAt_eq_zero`),
  `g′(0) = 0`. If `s < 0`, then `g′(α)/α → s` gives `r > 0` with `g′ < 0` on `(0, r)`, so `g` is
  strictly decreasing on `[0, r)` (Mathlib `strictAntiOn_of_deriv_neg`) and `g(α) < g(0)` for small
  `α > 0`, against the local minimum (for small `α`, `y + α η` is a competitor). So `s ≥ 0`.
- *Localisation.* Suppose `L_zz(x₀, y(x₀), y′(x₀)) < 0` for some `x₀ ∈ [a, b]`. The function
  `R(x) = L_zz(x, y(x), y′(x))` is continuous and `a < b`, so there is `x̄ ∈ (a, b)` with
  `R(x̄) < 0`. Let `φ(s) = (1 − s²)²` for `|s| ≤ 1` and `φ(s) = 0` otherwise: `φ` is `C¹`, and
  `k = ∫ φ′² > 0`. For `0 < ε < min(x̄ − a, b − x̄)` put `η_ε(x) = ε φ((x − x̄)/ε)`; it is `C¹`,
  vanishes outside `(a, b)`, and `η_ε′(x) = φ′((x − x̄)/ε)`. Substituting `x = x̄ + ε s`,
  `secondVariation L a b y η_ε = ε ∫₋₁¹ (ε² L_yy φ² + 2 ε L_yz φ φ′ + L_zz φ′²) ds`, the
  coefficients at `x̄ + ε s` along `y`. The coefficients are bounded on `[a, b]` and `R` is
  continuous at `x̄`, so the integral tends to `R(x̄) k < 0` as `ε → 0`. Hence
  `secondVariation L a b y η_ε < 0` for small `ε`, against the second-order condition.

**Checks.**
- `a < b` is needed. For `a = b` and `L = −z²`, every action is `0`, so every `C¹` curve is a weak
  local minimum, while `L_zz = −2 < 0` at `x = a`.
- For `L = z²(1 − z²)` on `[0, 1]` and `y = 0` (Liberzon Exercise 2.2), `L_zz = 2 − 12 z²` equals
  `2 > 0` along `y`; Legendre's condition holds, and 2.5 shows that `y = 0` is a weak local
  minimum.

*Needs:* 1.1, 1.3, 2.1; Mathlib `strictAntiOn_of_deriv_neg`.

### 2.3 Coercivity from a positive accessory solution

`exists_pos_mul_le_secondVariation`. Let `a ≤ b`, `L` be `C³`, `y` be `C²`, `P > 0` on `[a, b]`,
and let `v` be a `C¹` solution of the accessory equation on `[a, b]` with `v > 0` on `[a, b]`.
Then there is `c > 0` with `c ∫ₐᵇ η′² ≤ secondVariation L a b y η` for every `C¹` `η` with
`η(a) = η(b) = 0`.

Source: Liberzon §2.6.2, (2.58)–(2.67) and (2.70)–(2.71), pp. 47–54: the square completion with
`w = −P v′/v` and the bound `∫ η² ≤ ((b − a)²/2) ∫ η′²`. Liberzon obtains the uniform bound (2.70)
by perturbing `P` to `P − δ` and appealing to continuous dependence; the route below obtains it
directly from the variation-of-constants formula. (Proved here.)

Route. If `a = b` both sides are `0`. Let `a < b`, and let `η` be `C¹` with `η(a) = η(b) = 0`.
- *Reduction.* Since `L` is `C³` and `y` is `C²`, `x ↦ L_yz(x, y(x), y′(x))` is `C¹`. Integration
  by parts of `∫ 2 L_yz η η′ = ∫ L_yz (η²)′` (boundary terms vanish) gives
  `secondVariation L a b y η = ∫ₐᵇ (P η′² + Q η²)`. Here `P` and `Q` are continuous on `ℝ`.
- *Square completion.* Put `g = v′/v`, continuous on `[a, b]`. For `x ∈ [a, b]`,
  `(P v′ η²/v)′ = (P v′)′ η²/v + P v′ (2 η η′ v − η² v′)/v² = Q η² + 2 P g η η′ − P g² η²`
  (derivative within `[a, b]`, using the accessory equation), and
  `P (η′ − g η)² = P η′² − 2 P g η η′ + P g² η²`. Adding,
  `P η′² + Q η² = P (η′ − g η)² + (P v′ η²/v)′`. The last term integrates to `0` over `[a, b]`
  since `η(a) = η(b) = 0` (Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`; the
  derivative within `[a, b]` is a derivative at interior points). So
  `secondVariation L a b y η = ∫ₐᵇ P f²` with `f = η′ − g η`.
- *Inverting `f`.* `(η/v)′ = f/v`, so `η(x) = v(x) ∫ₐˣ f/v`. With `V = max v`, `m = min v`,
  `p₀ = min P` and `G = max |g|` over `[a, b]` (all attained, `m, p₀ > 0`), Cauchy–Schwarz
  (Mathlib `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg` with `p = q = 2`) gives
  `|η(x)| ≤ (V/m) (b − a)^{1/2} (∫ₐᵇ f²)^{1/2}`, so `∫ η² ≤ (V/m)² (b − a)² ∫ f²`. From
  `η′ = f + g η`, `∫ η′² ≤ 2 ∫ f² + 2 G² ∫ η² ≤ K ∫ f²` with `K = 2 + 2 G² (V/m)² (b − a)²`.
- *Conclusion.* `secondVariation L a b y η ≥ p₀ ∫ f² ≥ (p₀/K) ∫ η′²`; take `c = p₀/K`.

**Checks.**
- For `L = z² − y²`, `P = 2` and `Q = −2`, and for `0 < T < π` the function `v(x) = cos(x − T/2)`
  solves `(2 v′)′ = −2 v` and is positive on `[0, T]`.

*Needs:* Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`,
`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

### 2.4 No conjugate point gives a positive accessory solution

`exists_pos_isAccessorySolutionOn`. Let `L` be `C³`, `y` be `C²`, `P > 0` on `[a, b]`, and
suppose no `c ∈ (a, b]` is conjugate to `a`. Then the accessory equation has a `C¹` solution on
`[a, b]` that is positive on `[a, b]`.

Source: Liberzon §2.6.2, p. 53: "make `v(a)` very small but positive" and continuity with respect to
initial conditions; by linearity of the accessory equation that continuity is the explicit
combination below. (Proved here.)

Route. If `b ≤ a`, then `[a, b]` has at most one point, every function has every derivative within
it, and `v = 1` works. Let `a < b`.
- *Solutions.* Let `π(t)` be the nearest point of `[a, b]` to `t`, `P̃ = P ∘ π`, `Q̃ = Q ∘ π`:
  continuous on `ℝ`, `P̃ > 0`. The linear system `u′ = p/P̃`, `p′ = Q̃ u`, that is
  `Y′ = M(t) Y` with
  `M(t) = [[0, 1/P̃(t)], [Q̃(t), 0]]` continuous, has for each `Y₀ ∈ ℝ²` the solution
  `t ↦ Γ(t) Y₀` on `ℝ` given by Tau Ceti's left Dyson series
  (`TauCeti.hasDerivAt_dysonSeriesLeft_apply`, applied from `t = a` after the shift `t ↦ t − a`).
  Its first component `u` is `C¹` (`u′ = p/P̃` is continuous), `P u′ = p` on `[a, b]`, and `p` has
  derivative `Q u` there, so `u` solves the accessory equation on `[a, b]`.
- *The solution `h` with `h(a) = 0`, `(P h′)(a) = 1`.* Then `h′(a) = 1/P(a) > 0`, so `h > 0` on
  some `(a, a + r)`. If `h(c) = 0` for some `c ∈ (a, b]`, `h` restricted to `[a, c]` (derivatives
  within `[a, b]` restrict to `[a, c]`) would make `c` conjugate to `a`, as `h ≠ 0` near `a`. So `h`
  has no zero in `(a, b]`, and by the intermediate value theorem `h > 0` on `(a, b]`.
- *The solution `k` with `k(a) = 1`, `(P k′)(a) = 0`,* and `v = h + ε k`, again a `C¹` solution.
  Choose `r ∈ (0, b − a)` with `k ≥ 1/2` on `[a, a + r]`. On `[a, a + r]`, `v ≥ ε/2 > 0`. On
  `[a + r, b]`, `h ≥ m > 0` and `|k| ≤ K`, so `v ≥ m − ε K > 0` once `ε < m/K`.

**Checks.**
- For `L = z² − y²` on `[0, T]` (`P = 2`, `Q = −2`), the solution with `h(0) = 0`, `2 h′(0) = 1` is
  `h(x) = sin(x)/2`, so the points conjugate to `0` are `π, 2π, …`; for `T < π` none lies in
  `(0, T]`, and for `T ≥ π` the point `π` does.

*Needs:* Tau Ceti `TauCeti.hasDerivAt_dysonSeriesLeft_apply`; Mathlib
`intermediate_value_Icc`.

### 2.5 Jacobi's sufficient condition

`isStrictWeakLocalMin_of_no_conjugatePoint`. Let `L` be `C³`, `y` be `C²` and an extremal, with
`P > 0` on `[a, b]` and no `c ∈ (a, b]` conjugate to `a`. Then `y` is a strict weak local minimum.

Source: Liberzon §2.6.2, the sufficient condition on p. 53 and its proof on pp. 53–54, which rests
on Exercise 2.12 for the remainder; the route below replaces the remainder estimate by uniform
continuity of the second derivatives of `L` and a monotonicity argument. (Proved here.)

Route. If a competitor `z` differs from `y` at some `x ∈ [a, b]` while `z(a) = y(a)` and
`z(b) = y(b)`, then `a < b`; so assume `a < b`. By 2.4 and 2.3 there is `c₀ > 0` with
`secondVariation L a b y η ≥ c₀ ∫ₐᵇ η′²` for every `C¹` `η` vanishing at `a` and `b`.
- *Uniform continuity.* Let `R` bound `|y|` and `|y′|` on `[a, b]`, and
  `K = [a, b] × [−R − 1, R + 1]²`. The functions `L_yy`, `L_yz`, `L_zz` are uniformly continuous on
  the compact `K` (Mathlib `IsCompact.uniformContinuousOn_of_continuous`). Put
  `θ = c₀/(4 (1 + (b − a)²))` and choose `ε ∈ (0, 1]` such that these functions move by at most `θ`
  between points of `K` at distance less than `2ε`.
- *Second derivative along the segment.* Let `z` be a competitor for this `ε` that differs from `y`
  on `[a, b]`, `η = z − y` and `G(s) = J(y + s η)`. By 1.1 and 2.1 applied at `y + s η`, `G` is
  differentiable with `G′(s) = firstVariation L a b (y + s η) η`, and `G′` is differentiable with
  `G″(s) = secondVariation L a b (y + s η) η`. Since `y` is an extremal, 1.2 gives `G′(0) = 0`.
  For `s ∈ [0, 1]` the points `(x, y + s η, y′ + s η′)` lie in `K`, within `2ε` of
  `(x, y, y′)`, so `G″(s) ≥ G″(0) − θ ∫ (η² + 2 |η η′| + η′²) ≥ G″(0) − 2θ ∫ (η² + η′²)`. From
  `η(x) = ∫ₐˣ η′` and Cauchy–Schwarz (as in 2.3), `∫ₐᵇ η² ≤ (b − a)² ∫ₐᵇ η′²`. Hence
  `G″(s) ≥ (c₀ − 2θ (1 + (b − a)²)) ∫ η′² = (c₀/2) ∫ₐᵇ η′²`.
- *Strictness.* `∫ₐᵇ η′² > 0`: otherwise the continuous `η′` vanishes on `[a, b]` and
  `η = η(a) = 0` there, against the choice of `z`. So `G″ > 0` on `[0, 1]`; `G′` is strictly
  increasing on `[0, 1]` (Mathlib `strictMonoOn_of_deriv_pos`), so `G′ > G′(0) = 0` on `(0, 1]`,
  `G` is strictly increasing on `[0, 1]`, and `J(z) = G(1) > G(0) = J(y)`.

**Checks.**
- `L = z² − y²` on `[0, T]`, `y = 0`. For `0 < T < π` the hypotheses hold (`P = 2`; 2.4's Check),
  so `y = 0` is a strict weak local minimum. For `T = π` the point `π` is conjugate to `0` and the
  conclusion fails: `z = α sin x` is a competitor for small `α ≠ 0` and
  `J(α sin) = α² ∫₀^π (cos² x − sin² x) dx = 0`. For `T > π`, `y = 0` is not even a weak local
  minimum: `J(α sin(π x/T)) = α² (π² − T²)/(2T) < 0`. In Liberzon's normalisation this Lagrangian
  has `P = 1`, `Q = −1`, the case of his Riccati example `w′ = w² + 1` (§2.6.2, p. 51), whose
  solutions cannot exist on an interval of length `π` or more.
- Weak is not strong. For `L = z²(1 − z²)` on `[0, 1]` and `y = 0`: `L_y = 0` and `L_z = 0` along
  `y`, `P = 2`, `Q = 0`, the accessory solutions are the linear functions, and no point of `(0, 1]`
  is conjugate to `0`, so `y = 0` is a strict weak local minimum. It is not a strong local minimum,
  by 3.2: `excess L x 0 0 2 = 4 · (1 − 4) = −12 < 0`.

*Needs:* 1.1, 1.2, 2.1, 2.3, 2.4; Mathlib `IsCompact.uniformContinuousOn_of_continuous`,
`strictMonoOn_of_deriv_pos`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

### Examples

- `L = z² − y²` on `[0, T]` (Checks of 2.3, 2.4, 2.5): the threshold `T = π` is the first point
  conjugate to `0`.

### Dependencies

2.1 uses Mathlib only; 2.2 uses 1.1, 1.3 and 2.1; 2.3 uses Mathlib only; 2.4 uses Tau Ceti's Dyson
series; 2.5 uses 1.1, 1.2, 2.1, 2.3 and 2.4.

## Layer 3: strong minima and broken extremals

### 3.1 The integrated Euler–Lagrange equation for broken strong minima

`exists_partialZ_eq_of_isStrongLocalMin`. Let `L` be `C¹`, `y` be `C¹` on each piece of a
partition `t` of `[a, b]`, and a strong local minimum. Then there is `c` such that
`L_z(x, y(x), y′(x)) = c + ∫ₐˣ L_y(s, y(s), y′(s)) ds` for every `x` in every open piece
`(t_i, t_{i+1})`.

Source: Liberzon §3.1.1, p. 58, and footnote 2 on p. 33, where the generalisation of Lemma 2.2 to
piecewise continuous functions is indicated; Tau Ceti's almost-everywhere du Bois-Reymond lemma
supplies it. (Proved here.)

Route. If `n = 0` there is no open piece. Let `n ≥ 1`, so `a < b`. Let `ψ` be smooth with
`tsupport ψ ⊆ (a, b)`. For every `α`, `y + α ψ` is `C¹` on the pieces of `t`, so it is piecewise
`C¹` on `[a, b]` with the same endpoints, and `|α ψ| < ε` for small `α`; so `α ↦ J(y + α ψ)` has a
local minimum at `0`.
- *Differentiation.* At every `x ∈ [a, b]` other than the partition points, `y` is differentiable
  and `deriv (y + α ψ) x = y′(x) + α ψ′(x)`; at a partition point where `y` is not differentiable
  the two sides may differ, but these are finitely many points and Mathlib's lemma
  below asks for the derivative only almost everywhere. `y′` is bounded on `[a, b]` (Conventions),
  so as in 1.1 the `α`-derivative `L_y ψ + L_z ψ′` of the integrand is bounded by a constant on
  `[a, b] × [−1, 1]` off the partition points; the integrands are almost everywhere strongly
  measurable on `[a, b]` (Conventions). Mathlib's
  `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le` and
  `IsLocalMin.hasDerivAt_eq_zero` give `∫ₐᵇ (A ψ + B ψ′) = 0` with `A`, `B` as in 1.2.
- *Integration by parts.* `F(x) = ∫ₐˣ A` is continuous, and differentiable with derivative `A` at
  every point of an open piece, where `A` is continuous. On each piece
  `∫ (A ψ + F ψ′) = F ψ |` between its ends (Mathlib
  `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le` for `F ψ`); summing over the pieces
  (`intervalIntegral.integral_add_adjacent_intervals`), the end terms telescope to
  `F(b) ψ(b) − F(a) ψ(a) = 0`. Hence `∫ ψ′ (B − F) = 0`.
- *Constancy.* `B − F` is bounded and measurable on `(a, b)`, hence locally integrable there, and
  Tau Ceti's
  `MeasureTheory.LocallyIntegrableOn.exists_ae_eq_const_Ioo_of_integral_deriv_smul_eq_zero`
  gives `c` with `B − F = c` almost everywhere on `(a, b)`. On each open piece `B − F` is
  continuous, and a continuous function equal to `c` almost everywhere on an open interval equals
  `c` there (Mathlib `MeasureTheory.Measure.eqOn_open_of_ae_eq`).

*Needs:* Mathlib `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`IsLocalMin.hasDerivAt_eq_zero`, `measurable_deriv`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`,
`intervalIntegral.integral_add_adjacent_intervals`, `MeasureTheory.Measure.eqOn_open_of_ae_eq`; Tau Ceti
`MeasureTheory.LocallyIntegrableOn.exists_ae_eq_const_Ioo_of_integral_deriv_smul_eq_zero`.

### 3.2 The Weierstrass necessary condition

`excess_nonneg_of_isStrongLocalMin`. Under the hypotheses of 3.1, `excess L x (y x) (y′ x) w ≥ 0`
for every `w ∈ ℝ` and every `x` in an open piece `(t_i, t_{i+1})`.

Source: Liberzon §3.1.2, (3.6)–(3.16), pp. 61–64. (Proved here, following that proof; the
derivative of the second part is organised through one parameter `β` below.)

Route. Fix `x̄ ∈ (t_i, t_{i+1})`, `w`, and `d ∈ (x̄, t_{i+1})`. On `[x̄, d]`, `y` is `C¹` and by
3.1 `L_z(x, y, y′) = c + ∫ₐˣ L_y` holds on a neighbourhood of `[x̄, d]`, so `x ↦ L_z(x, y, y′)` is
`C¹` there with derivative `L_y(x, y, y′)`. For `0 < ε < d − x̄` put
`β(ε) = (y(x̄) + w ε − y(x̄ + ε))/(d − x̄ − ε)` and let `y_ε` equal `y` outside `[x̄, d]`,
`y(x̄) + w (x − x̄)` on `[x̄, x̄ + ε]`, and `y(x) + β(ε) (d − x)` on `[x̄ + ε, d]` (Liberzon (3.8)).
- *Competitor.* `y_ε` is continuous, `C¹` on the pieces of `t` refined by `x̄ < x̄ + ε < d`, has the
  endpoints of `y`, and `sup |y_ε − y| → 0` as `ε → 0⁺` since `β(ε) → 0` and `y` is continuous at
  `x̄`. So `D(ε) = J(y_ε) − J(y) ≥ 0` for small `ε > 0`, and `D(0) = 0` with `y₀ = y`.
- *Right derivative.* `D(ε) = D₁(ε) + D₂(ε)` with
  `D₁(ε) = ∫ x in x̄..x̄+ε, (L(x, y(x̄) + w (x − x̄), w) − L(x, y, y′))` and
  `D₂(ε) = ∫ x in x̄+ε..d, (L(x, y + β(ε) (d − x), y′ − β(ε)) − L(x, y, y′))`. `D₁` has
  right derivative `L(x̄, y(x̄), w) − L(x̄, y(x̄), y′(x̄))` at `0` (continuous integrand). `β` is
  differentiable at `0` with `β(0) = 0` and `β′(0) = (w − y′(x̄))/(d − x̄)`; the integrand of `D₂`
  is `β(ε) ((d − x) L_y − L_z) + o(ε)` uniformly in `x ∈ [x̄, d]` (uniform continuity of `L_y`,
  `L_z` on a compact set), and shortening the interval by `ε` changes the integral by `O(ε²)`
  since the integrand is `O(ε)`. So the right derivative of `D₂` at `0` is
  `β′(0) ∫ x in x̄..d, ((d − x) L_y − L_z)`, and integrating `(d − x) L_y = (d − x) (L_z)′` by parts
  gives `∫ x in x̄..d, ((d − x) L_y − L_z) = −(d − x̄) L_z(x̄, y(x̄), y′(x̄))`. Altogether
  `D′(0⁺) = L(x̄, y(x̄), w) − L(x̄, y(x̄), y′(x̄)) − (w − y′(x̄)) L_z(x̄, y(x̄), y′(x̄))`,
  the excess.
- Since `D ≥ 0 = D(0)` to the right of `0`, `D′(0⁺) ≥ 0`.

**Checks.**
- Liberzon Example 3.1: `L = y² (z − 1)²` on `[−1, 1]`, `y(−1) = 0`, `y(1) = 1`. The excess is
  `y² (w − z)² ≥ 0`. The broken curve `y = 0` on `[−1, 0]`, `y = x` on `[0, 1]` has `J = 0 ≤ J(z)`
  for every competitor, so it is a strong local minimum with partition `(−1, 0, 1)`.

*Needs:* 3.1; Mathlib `IsCompact.uniformContinuousOn_of_continuous`,
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`.

### 3.3 The Weierstrass–Erdmann corner conditions

`corner_conditions_of_isStrongLocalMin`. Under the hypotheses of 3.1, at every interior partition
point `c = t_j` (`0 < j < n`), with one-sided slopes `p⁻` and `p⁺`,
`L_z(c, y(c), p⁻) = L_z(c, y(c), p⁺)` and
`p⁻ L_z(c, y(c), p⁻) − L(c, y(c), p⁻) = p⁺ L_z(c, y(c), p⁺) − L(c, y(c), p⁺)`.

Source: Liberzon §3.1.1, pp. 57–61, for the statement; the proof below is the one suggested by
Liberzon Exercise 3.3 (p. 64), from 3.1 and 3.2, written out in full. (Proved here.)

Route.
- *One-sided slopes.* `y` is `C¹` on `[t_{j−1}, c]`, so its derivative within that piece is
  continuous there; at `c` it equals `p⁻ = derivWithin y (Iic c) c` (the two sets agree near `c`
  on the left), and at points of the open piece it equals `y′`. So `y′(x) → p⁻` as `x → c⁻`, and
  likewise `y′(x) → p⁺` as `x → c⁺`.
- *First condition.* By 3.1, `L_z(x, y(x), y′(x)) = c₀ + ∫ₐˣ L_y` on both adjacent open pieces.
  Letting `x → c` from each side, continuity of `L_z`, of `y` and of the integral gives
  `L_z(c, y(c), p⁻) = c₀ + ∫ₐᶜ L_y = L_z(c, y(c), p⁺)`. Call this value `m`.
- *Second condition.* By 3.2 and the same limits (the excess is continuous in its first three
  arguments), `excess L c (y c) p⁻ w ≥ 0` and `excess L c (y c) p⁺ w ≥ 0` for every `w`. Take
  `w = p⁺` in the first and `w = p⁻` in the second:
  `L(p⁺) − L(p⁻) − (p⁺ − p⁻) m ≥ 0` and `L(p⁻) − L(p⁺) − (p⁻ − p⁺) m ≥ 0` (arguments `c`, `y(c)`
  omitted). The two left sides add to `0`, so both vanish, and the first gives
  `p⁺ m − L(p⁺) = p⁻ m − L(p⁻)`.

**Checks.**
- In the example of 3.2's Check, at the corner `0`: `p⁻ = 0`, `p⁺ = 1`, `L_z = 2 y² (z − 1) = 0`
  and `z L_z − L = y² (z − 1)(z + 1) = 0` at `y = 0` on both sides.

*Needs:* 3.1, 3.2.

### Examples

- Checks of 3.2 and 3.3: a broken extremal that is a global minimum, with both corner conditions
  and the Weierstrass condition holding.
- Check of 2.5: `L = z²(1 − z²)`, where the Weierstrass condition fails along a strict weak local
  minimum.

### Dependencies

3.1 uses Tau Ceti's almost-everywhere du Bois-Reymond lemma; 3.2 uses 3.1; 3.3 uses 3.1 and 3.2.

## Scope and ownership

**Owned here.** The first variation of a `C¹` Lagrangian along `C¹` curves, the du Bois-Reymond
form of the Euler–Lagrange equation for `C¹` curves and its necessity for weak minima, and the
isoperimetric rule with an abnormal multiplier (Layer 1); the second variation, Legendre's
condition for `C¹` weak minima on `[a, b]`, coercivity from a positive accessory solution, the
positive accessory solution in the absence of conjugate points, and Jacobi's sufficient condition
(Layer 2); the integrated Euler–Lagrange equation, the Weierstrass condition and the
Weierstrass–Erdmann corner conditions for piecewise `C¹` strong minima (Layer 3). Everything is
for one unknown real function of one real variable.

**Already in the libraries, used and not restated.** The du Bois-Reymond lemma on an interval, in
its continuous and almost-everywhere forms (Tau Ceti `Analysis/Distribution/DuBoisReymond`), whose
zeroth-order form is Mathlib's fundamental lemma; solutions of linear equations with continuous
coefficients by the Dyson series (Tau Ceti `Analysis/ODE/DysonSeries`); differentiation under the
integral sign, integration by parts and the Lagrange multiplier theorem in Banach spaces
(Mathlib).

**Boundaries with other roadmaps.**
- VariationalMethods (on main) works with abstract energies on Banach and Hilbert spaces: the direct
  method, first variations and normal cones, and the restricted Euler–Lagrange equation on spheres.
  Nothing here is a case of its statements, which concern Fréchet derivatives of abstract
  functionals, not integral functionals of curves.
- SymplecticGeometry/IntegrableSystems (on main) §3.2 asks for the first-variation formula for
  smooth variations of curves in a manifold `Q`, with the endpoint term, and the equivalence, for
  `C²` curves, between the Euler–Lagrange equations and stationarity under fixed-endpoint
  variations. Targets 1.1 and 1.2 are the one-dimensional versions for `C¹` curves and `C¹`
  Lagrangians, in du Bois-Reymond's integrated form; no second derivative of the curve appears.
- LocalVariationalFieldTheory (on main) treats Lagrangians on jet bundles over manifolds, the
  Euler operator and Noether's theorems; it compares its one-dimensional case with
  IntegrableSystems.
- OptimalControlAndHamiltonJacobi (on main) Layer 6 states Pontryagin's maximum principle, in the
  form that an optimal control minimizes `u ↦ p(f(y, u)) + L(y, u)` at almost every time, for
  optimal controls of the fixed-time problem with free final state, measurable with values in a
  compact set. The Weierstrass condition 3.2 has the form of such a minimum condition for
  `y′ = u`, but it concerns local strong minima with both endpoints fixed, over piecewise `C¹`
  curves and all slopes `w ∈ ℝ`, so neither statement contains the other.
- RiemannianGeometry (on main) R3 owns Jacobi fields, index forms and conjugate points along
  geodesics, with the geodesic analogues of 2.5 (a segment with no conjugate point in `(a, b]` is
  strictly locally minimizing) and of the necessity of Jacobi's condition. Its statements concern
  length and energy of curves in a Riemannian manifold; the accessory equation here is the scalar
  equation of a one-dimensional variational problem with a general Lagrangian, and neither
  roadmap's statements contain the other's.
- RegularSturmLiouvilleProblems studies `−(p u′)′ + q u = λ r u` with `p > 0` on a compact interval
  through Prüfer angles: zeros of solutions, Sturm's comparison theorem, oscillation and the
  eigenfunction expansion. The accessory equation `(P h′)′ = Q h` has this form with `λ = 0`; 2.4
  here uses only existence of solutions and the intermediate value theorem, and no statement of
  that roadmap is used or restated.

**Not treated.** Necessity of Jacobi's condition (Liberzon states it on p. 53 without proof, and
calls the theory of conjugate points "outside the scope" of his book); Weierstrass' sufficient
condition for strong minima through fields of extremals; Hilbert's regularity theorem (a `C¹`
extremal with `L_zz > 0` is `C²`); variable endpoints and transversality (Liberzon §2.3.5 and
Exercise 2.6); the Hamiltonian formalism and Noether's theorem (IntegrableSystems Layer 3 owns
particle mechanics); several unknown functions and non-integral constraints (Liberzon §2.5.2,
stated there without proof); existence of minimizers (VariationalMethods owns the direct method);
the solution of the classical problems of Dido, the catenary and the brachistochrone (Liberzon
§2.1); the brachistochrone Lagrangian `√((1 + z²)/y)` is not defined on all of `ℝ³`.

**Prior formalization.** Public Lean developments contain related results. Among those read, none
has conjugate points, Jacobi's sufficient condition, the Weierstrass necessary condition or the
Weierstrass–Erdmann conditions; each Euler–Lagrange or Legendre statement found is for smooth or
`C²` curves, and the first-variation statements are for smooth or `C²` variations or take a
domination bound as a hypothesis.

- [physlib](https://github.com/leanprover-community/physlib) (Apache-2.0; read at commit
  32583ed): `Physlib/ClassicalMechanics/Lagrangian/FirstVariation.lean`
  (`LagrangianSystem.hasDerivAt_action_variation`) and `Lagrangian/CriticalPoint.lean`
  (`LagrangianSystem.isCriticalPoint_iff_eulerLagrange`) prove the first variation and the
  equivalence of stationarity with the Euler–Lagrange equations for smooth curves in a normed
  space and a smooth Lagrangian; `Physlib/Mathematics/VariationalCalculus/Interval.lean`
  (`eqOn_Icc_zero_of_integral_contDiff_smul_eq_zero`) proves the fundamental lemma on `[a, b]`.
  These are the smooth cases of 1.1 and 1.2.
- [PDEAtlas](https://github.com/lean-dojo/PDEAtlas) (lean-dojo, Apache-2.0; read at commit bf55108),
  in
  `PDE/CalculusOfVariations/`: `ClassicalCurve.lean` (`eulerLagrange_of_curveAction_min`) proves the
  Euler–Lagrange equation for a `C²` curve in a Hilbert space minimizing the action of a Lagrangian
  `L(Ẋ, X)` without explicit time among `C²` curves with its endpoints, a case of 1.3 for `C²`
  curves, autonomous Lagrangians and global minima;
  `SecondVariation/Legendre.lean` (`lagrangian_hessian_rankOne_nonneg_of_isLocalMin`) proves the
  Legendre–Hadamard condition at interior points of a bounded open set in `ℝⁿ` for a `C²` map that
  minimizes along every compactly supported smooth direction, which for `n = 1` is 2.2 at interior
  points for `C²` curves; `FirstVariation/CompactDomain.lean` (`hasDerivAt_lagrangianAction`)
  differentiates the action along `C²` variations of `C²` maps;
  `FirstVariation/UniformLocalMinimizer.lean` (`IsC1LocalMinimizer.classicalEulerLagrange_eq_zero`)
  proves the Euler–Lagrange system at interior points for a `C²` map that is a local minimizer
  among `C²` perturbations small in value and first derivative, which for `n = 1` is the
  differentiated form of 1.3 for `C²` curves; `Constraints/Multiplier.lean` normalizes Mathlib's
  multipliers on a Banach space; `SlopeField/Basic.lean` proves Weierstrass' field-theoretic
  sufficiency (`IsEikonal.integral_le_of_weierstrassExcess_nonneg`) with the eikonal of a slope
  field as a hypothesis, and records that Jacobi's condition, which would supply such a field, is
  not formalized there; field theory is not treated here.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) by Bastiaan Braams (Apache-2.0; read at commit
  a3d5c53): `CKMA/Analysis/Variational/EulerLagrange.lean` (`CKMA.hasDerivAt_variationalAction`,
  `CKMA.integral_firstVariation_eq_zero`) differentiates an integral action along a variation under
  a domination hypothesis and shows that the first variation vanishes at a local minimizer, a
  version of 1.1 and of the first step of 1.3.
- [LeanPool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit c948577d), file by
  Bibek Nagpal `LeanPool/NanofluidFormal/Upstream/PiconeInequality.lean`
  (`ODE.integral_quadratic_nonneg`): Picone's inequality, `∫ₐᵇ (P G′² − Q G²) ≥ 0` for `C¹` `G`
  vanishing at `a` and `b` when `(P φ′)′ + Q φ = 0` has a solution positive on `(a, b)`. With the
  sign of `Q` reversed this is the nonnegative form of 2.3, without the coercivity constant.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f99a5a5dc):
  `WantedExt/Analysis/EulerLagrangeWanted.lean` states the Euler–Lagrange equation as a wanted
  theorem, without proof;
  `v1/Atlas/IntroductionToPartialDifferentialEquations/code/CM17/Lagrangian.lean`
  (`CM17Lagrangian.euler_lagrange_equation`) states that a `C²` scalar field on `ℝ¹⁺ⁿ` is
  stationary for a `C²` Lagrangian density if and only if it solves the Euler–Lagrange equation,
  with several auxiliary lemmas left as `sorry`.

## Exact supplier contracts

### From Mathlib

- `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`
  (`Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean`): `F x` a.e. strongly measurable on
  `Ι a b` for `x` near `x₀`, `F x₀` interval integrable, `F′ x₀` a.e. strongly measurable,
  `‖F′ x t‖ ≤ bound t` for `x` in a neighbourhood `s` of `x₀`, `bound` interval integrable, and
  `HasDerivAt (F · t) (F′ x t) x` on `s`: then `x ↦ ∫ₐᵇ F x` has derivative `∫ₐᵇ F′ x₀` at `x₀`.
- `intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le` (same file): the same with a
  parameter in a normed space and Fréchet derivatives.
- `intervalIntegral.integral_hasDerivAt_right`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`): for `f` interval
  integrable on `a..b`, strongly measurable at `b` and continuous at `b`, `u ↦ ∫ₐᵘ f` has
  derivative `f b` at `b`.
- `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le` (same file): `a ≤ b`, `f` continuous on
  `[a, b]` with derivative `f′` on `(a, b)`, `f′` interval integrable: `∫ₐᵇ f′ = f b − f a`.
- `intervalIntegral.integral_add_adjacent_intervals`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`).
- `intervalIntegral.integral_mul_deriv_eq_deriv_mul`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/IntegrationByParts.lean`): derivatives of `u`,
  `v` on `uIcc a b`, `u′`, `v′` interval integrable: `∫ u v′ = u b v b − u a v a − ∫ u′ v`.
- `IsLocalMin.hasDerivAt_eq_zero` (`Mathlib/Analysis/Calculus/LocalExtr/Basic.lean`).
- `IsLocalExtrOn.exists_multipliers_of_hasStrictFDerivAt_1d`
  (`Mathlib/Analysis/Calculus/LagrangeMultipliers.lean`): a local extremum of `φ` on
  `{f = f x₀}` with `f`, `φ` strictly differentiable at `x₀` (complete space) gives
  `(a, b) ≠ 0` with `a • f′ + b • φ′ = 0`.
- `contDiff_one_iff_hasFDerivAt` (`Mathlib/Analysis/Calculus/ContDiff/Defs.lean`);
  `ContDiffAt.hasStrictFDerivAt` (`Mathlib/Analysis/Calculus/ContDiff/RCLike.lean`, `n ≠ 0`).
- `ContDiffAt.isSymmSndFDerivAt` (`Mathlib/Analysis/Calculus/FDeriv/Symmetric.lean`,
  `minSmoothness 𝕜 2 ≤ n`).
- `strictMonoOn_of_deriv_pos`, `strictAntiOn_of_deriv_neg`
  (`Mathlib/Analysis/Calculus/Deriv/MeanValue.lean`): convex `D`, continuous on `D`, derivative of
  constant sign on `interior D`.
- `IsCompact.uniformContinuousOn_of_continuous` (`Mathlib/Topology/UniformSpace/HeineCantor.lean`);
  `intermediate_value_Icc`; `measurable_deriv`
  (`Mathlib/Analysis/Calculus/FDeriv/Measurable.lean`, for every `f : 𝕜 → F`, `F` complete).
- In the statements: `ContDiff`, `ContDiffOn`, `deriv`, `derivWithin`, `HasDerivAt`,
  `HasDerivWithinAt`, interval integrals.

### From Tau Ceti

- `ContinuousOn.exists_eqOn_const_Ioo_of_integral_deriv_smul_eq_zero`
  (`TauCeti/Analysis/Distribution/DuBoisReymond.lean`): `f` continuous on `Ioo a b` with
  `∫ deriv ψ • f = 0` for every smooth `ψ` with `tsupport ψ ⊆ Ioo a b` is constant on `Ioo a b`.
- `MeasureTheory.LocallyIntegrableOn.exists_ae_eq_const_Ioo_of_integral_deriv_smul_eq_zero`
  (same file): the same for `f` locally integrable on `Ioo a b`, with `f` almost everywhere
  constant on `Ioo a b`.
- `TauCeti.hasDerivAt_dysonSeriesLeft_apply` (`TauCeti/Analysis/ODE/DysonSeries.lean`): for
  `M : ℝ → X →L[ℝ] X` continuous and `x : X`, `t ↦ dysonSeriesLeft M t x` has derivative
  `M t (dysonSeriesLeft M t x)` at every `t`.

## References

- D. Liberzon, *Calculus of Variations and Optimal Control Theory: A Concise Introduction*,
  Princeton University Press, 2012; the author's preliminary copy of August 9, 2011,
  <http://liberzon.csl.illinois.edu/teaching/cvoc.pdf>. Used: §2.2, pp. 26–28 (weak and strong
  extrema, Exercise 2.2); §2.3, pp. 28–36 ((2.12)–(2.23), Lemmas 2.1–2.2, Examples 2.2–2.3);
  §2.5.1, pp. 42–44 (the multiplier rule and Exercise 2.9); §2.6, pp. 46–54 ((2.56)–(2.71));
  §3.1, pp. 57–65 ((3.1)–(3.16), Example 3.1, Exercises 3.1 and 3.3). Page numbers are those printed
  in that copy.
