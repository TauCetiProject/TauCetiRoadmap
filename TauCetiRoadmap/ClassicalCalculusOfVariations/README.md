# Roadmap: classical calculus of variations for curves in a normed space

**Summary.** This roadmap formalizes the classical necessary and sufficient conditions for local
minima of an action `J(y) = ∫ₐᵇ L(x, y(x), y′(x)) dx` over curves `y : ℝ → E` on an interval
`[a, b]` with both endpoints fixed, where `E` is a real normed space (for several unknowns,
`E = ℝⁿ`). The Lagrangian `L(x, y, z)` is a real function on `ℝ × E × E`, of class `C¹`, `C²` or
`C³` jointly on an open set containing the jets `(x, y(x), y′(x))` of the curve, as each theorem
states; Lagrangians with a singular locus, such as the brachistochrone's, are covered. A weak local
minimum is tested against `C¹` curves close to `y` in value and slope; a strong local minimum
against piecewise `C¹` curves close in value only. The second-order sufficiency theory (Jacobi's
condition) is stated for one unknown, `E = ℝ`.

The headline theorems are these.

- **The Euler–Lagrange equation in du Bois-Reymond's form.** For `C¹` data, a `C¹` weak local
  minimum satisfies `L_z(x, y, y′) = c + ∫ₐˣ L_y(t, y, y′) dt` on `[a, b]`, an identity of
  continuous linear functionals on `E`; in particular `x ↦ L_z(x, y(x), y′(x))` is differentiable
  on `(a, b)` with derivative `L_y`, with no second derivative of `y` assumed. A piecewise `C¹`
  strong local minimum satisfies the same identity on every open piece, with one constant.
- **Legendre's condition.** For `a < b` and `C²` data, along a `C¹` weak local minimum
  `L_zz(x, y(x), y′(x))(e, e) ≥ 0` for every `e ∈ E` at every `x ∈ [a, b]`.
- **Jacobi's sufficient condition.** For one unknown, a Lagrangian of class `C³`, a `C²` extremal
  with `L_zz > 0` along it on `[a, b]` and no point of `(a, b]` conjugate to `a` (for the accessory
  equation `(P h′)′ = Q h`) is a strict weak local minimum.
- **Weierstrass' conditions.** For `C¹` data, along a piecewise `C¹` strong local minimum the excess
  `L(x, y, w) − L(x, y, y′) − L_z(x, y, y′)(w − y′)` is nonnegative for every slope `w ∈ E` at
  every point of an open piece, and at every corner both `L_z` and `L_z(p) p − L` take equal values
  on the two one-sided slopes `p` (the Weierstrass–Erdmann conditions).
- **The isoperimetric rule.** A `C¹` weak local minimum of `J` among curves with a prescribed value
  of a second action `∫ M(x, y, y′) dx` (`L`, `M` of class `C¹`) is an extremal of `μ L + ν M` for
  some `(μ, ν) ≠ (0, 0)`; if `y` is not an extremal of `M`, one may take `μ = 1`.

The routes use Tau Ceti's du Bois-Reymond lemma, its linear ODE solutions (the Dyson series) and
Mathlib's differentiation under the integral, integration by parts and Lagrange multipliers.

Layer 1 is first-order theory for weak minima. Layer 2 is second-order theory: the second
variation, Legendre's condition, and, for `E = ℝ`, Jacobi's sufficient condition in three steps
(coercivity from a positive solution of the accessory equation, existence of such a solution, the
sufficiency theorem). Layer 3 treats strong minima over piecewise `C¹` curves.

The statements use Tau Ceti's action functional and its notion of a piecewise `C¹` curve. Tau
Ceti also proves the first-variation formula along `C²` variations and Hamilton's principle for `C²`
curves along which the Lagrangian is `C²` (stationarity under fixed-endpoint variations is
equivalent to the differentiated Euler–Lagrange equations), in a normed space and on a manifold: the
first-variation part of SymplecticGeometry/IntegrableSystems §3.2. Layer 1 extends that first-order
theory to `C¹` curves and Lagrangians that are `C¹` on an open set of jets, in du Bois-Reymond's
integrated form, and Layers 2 and 3 go beyond it. The Legendre and Weierstrass conditions here are
classical analogues, for curves with fixed endpoints and `y′ = u`, of the minimum condition in
Pontryagin's principle in OptimalControlAndHamiltonJacobi Layer 6.

## Conventions

- `E` is a real normed space, with no completeness or finite dimension assumed. A Lagrangian is
  `L : ℝ → E × E → ℝ`, the shape that Tau Ceti's action takes, written `L(x, y, z)` for
  `L x (y, z)`, with `y` the value and `z` the slope. `Function.uncurry L` is `L` read on
  `ℝ × E × E` (with the max norm of the product), and "`L` is `Cᵏ` on `U`" means
  `ContDiffOn ℝ k (Function.uncurry L) U`. In Layers 1 and 2, `U ⊆ ℝ × E × E` is open and contains
  the jet `(x, y(x), y′(x))` of the curve `y` under study for every `x ∈ [a, b]` (for every `x`
  between `a` and `b` in 1.1 and 2.1). In Layer 3, the set is `V × E = {(x, y, z) : (x, y) ∈ V}` for
  an open `V ⊆ ℝ × E` containing the graph `(x, y(x))`, `x ∈ [a, b]`, since slopes are not
  controlled there.
- `partialY L x y z` and `partialZ L x y z` are the partial Fréchet derivatives `L_y` and `L_z`,
  elements of the dual `StrongDual ℝ E` (Mathlib `fderiv` in one argument). Where
  `Function.uncurry L` is differentiable at `p`,
  `fderiv ℝ (Function.uncurry L) p (0, u, v) = L_y(u) + L_z(v)` (chain rule for the affine maps
  `w ↦ (x, w, z)` and `w ↦ (x, y, w)`). `D²L(p)` is `fderiv ℝ (fderiv ℝ (Function.uncurry L)) p`, a
  bilinear form applied as `D²L(p) v₁ v₂`; `L_zz(e, e)` means `D²L(p) (0, 0, e) (0, 0, e)`. "Along
  `y`" means evaluated at `(x, y(x), y′(x))`.
- A curve is a function `ℝ → E` and `y′` is Mathlib's `deriv y`. "`C¹`" means `C¹` on all of `ℝ`.
  A function that is `C¹` on `[a, b]` with one-sided derivatives at the ends extends to a `C¹`
  function on `ℝ` by its tangent lines at `a` and `b`, and every quantity below depends only on
  values and slopes on `[a, b]`; so the convention loses nothing.
- The action `J(y)` is Tau Ceti's
  `TauCeti.lagrangianAction L y a b = ∫ x in a..b, L x (y x, deriv y x)`.
  `firstVariation L a b y η = ∫ₐᵇ (L_y(η) + L_z(η′))` and
  `secondVariation L a b y η = ∫ₐᵇ D²L (0, η, η′) (0, η, η′)`, with `L_y`, `L_z`, `D²L` along `y`.
  The second variation is the second derivative of `α ↦ J(y + α η)` at `0`; Liberzon's `δ²J` is
  half of it. For `E = ℝ` and `L` of class `C²`, the symmetry of `D²L` (Mathlib
  `ContDiffAt.isSymmSndFDerivAt`) turns the integrand into `L_yy η² + 2 L_yz η η′ + L_zz η′²`.
- `IsExtremal L a b y`: there is `c ∈ StrongDual ℝ E` with
  `L_z(x, y(x), y′(x)) = c + ∫ₐˣ L_y(t, y(t), y′(t)) dt` for every `x ∈ [a, b]` (a Bochner integral
  in the dual, which is complete). For `a > b` the condition is empty.
- `IsWeakLocalMin L a b y`: there is `ε > 0` such that `J(y) ≤ J(z)` for every `C¹` curve `z` with
  `z(a) = y(a)`, `z(b) = y(b)` and `‖z(x) − y(x)‖ < ε`, `‖z′(x) − y′(x)‖ < ε` for all
  `x ∈ [a, b]`. `IsStrictWeakLocalMin` asks `J(y) < J(z)` for those `z` that differ from `y`
  somewhere on `[a, b]`. `IsConstrainedWeakLocalMin L M a b y` asks `J(y) ≤ J(z)` only for those
  `z` with `TauCeti.lagrangianAction M z a b = TauCeti.lagrangianAction M y a b`.
- Piecewise `C¹`. `IsC1OnPartition z t` for `t : Fin (n + 1) → ℝ` says that `t` is strictly
  increasing and `z` is `C¹` on each closed piece `[t_i, t_{i+1}]` (Mathlib `ContDiffOn` on `Icc`,
  so with one-sided derivatives at the ends of the piece). A curve is piecewise `C¹` on `[a, b]` in
  Tau Ceti's sense, `TauCeti.IsPiecewiseC1On z a b`, if it is continuous on the closed interval
  between `a` and `b` and, for some finite set of breakpoints strictly between them, `C¹` on every
  closed subinterval whose interior contains no breakpoint. For `a ≤ b` this holds exactly when
  `IsC1OnPartition z t` for some partition with `t_0 = a` and `t_n = b`. Given the breakpoints, list
  them with `a` and `b` in increasing order (`n = 0` if `a = b`). Given `t`, `z` is continuous on
  `[a, b]` (the union of the closed pieces if `n ≥ 1`, a point if `n = 0`), and the breakpoints
  `t_1, …, t_{n−1}` work: a closed subinterval `[c, d]` of `[a, b]` with `c < d` whose interior
  avoids them lies in one piece (take the last `t_i ≤ c`; then `d ≤ t_{i+1}`), and one with `c ≥ d`
  has at most one point. On an open piece `z′` equals the derivative of `z` within the closed piece,
  which is continuous on the closed piece. So the slopes of `z` on the open pieces lie in a compact
  set, and if `L` is continuous on `V × E` and the graph of `z` over `[a, b]` lies in `V`, the
  integrand `x ↦ L(x, z(x), z′(x))` is bounded on `[a, b]` and, off the finitely many partition
  points, equal to a function continuous on each open piece, hence almost everywhere strongly
  measurable for Lebesgue measure restricted to `[a, b]`. So the action of such a curve is a genuine
  integral, whatever `deriv` returns at the corners.
- `IsStrongLocalMin L a b y`: there is `ε > 0` such that `J(y) ≤ J(z)` for every piecewise `C¹`
  curve `z` on `[a, b]` with `z(a) = y(a)`, `z(b) = y(b)` and `‖z(x) − y(x)‖ < ε` on `[a, b]`.
- At a partition point `c`, the one-sided slopes are `p⁻ = derivWithin y (Iic c) c` and
  `p⁺ = derivWithin y (Ici c) c`.
- For `E = ℝ`, along a curve `y`, the accessory coefficients are
  `P(x) = D²L (0, 0, 1) (0, 0, 1) = L_zz` (`accessoryP`) and
  `Q(x) = D²L (0, 1, 0) (0, 1, 0) − d/dx D²L (0, 1, 0) (0, 0, 1) = L_yy − d/dx L_yz`
  (`accessoryQ`), with `D²L` along `y`; these are twice Liberzon's `P` and `Q`.
  `IsAccessorySolutionOn L y s h` says that for each `x ∈ s` the function `t ↦ P(t) h′(t)` has
  derivative `Q(x) h(x)` at `x` within `s`. For `a < c`, `IsConjugatePoint L y a c` says that some
  `C¹` solution `h` on `[a, c]` has `h(a) = h(c) = 0` and is not identically zero on `[a, c]`.
- `excess L x y z w = L(x, y, w) − L(x, y, z) − L_z(x, y, z)(w − z)` is the Weierstrass excess
  function.

## Layer 1: the first variation and the Euler–Lagrange equation

### 1.1 The first variation

`hasDerivAt_lagrangianAction_add_smul_of_contDiffOn`. Let `L` be `C¹` on an open `U` containing the
jets of `y` at every `x` between `a` and `b`, and let `y`, `η` be `C¹`. Then `α ↦ J(y + α η)` has
derivative `firstVariation L a b y η` at `α = 0`. No order between `a` and `b` is needed.

Source: Liberzon §2.3.1, (2.12)–(2.14), p. 29, and (2.21), p. 32, for several unknowns. (Proved
here.)

Route. Write `I = [min a b, max a b]` and `j(x) = (x, y(x), y′(x))`. The set `j(I)` is compact
(continuous image of a compact set) and contained in `U`, so some thickening of radius `δ₀ > 0` lies
in `U` (Mathlib `IsCompact.exists_thickening_subset_open`). Let `B` bound `‖η‖` and `‖η′‖` on `I`
and `r = δ₀/(2B + 1)`. For `x ∈ I` and `|α| ≤ r` put
`F(α, x) = L(x, y(x) + α η(x), y′(x) + α η′(x))`; the point lies within `δ₀` of `j(x)`, so in `U`,
where `Function.uncurry L` is differentiable with continuous derivative (Mathlib
`ContDiffOn.continuousOn_fderiv_of_isOpen`). By the chain rule `∂F/∂α = L_y(η) + L_z(η′)` evaluated
at `(x, y + α η, y′ + α η′)`. These points form the compact image of `[−r, r] × I`, on which the
derivative of `Function.uncurry L` is bounded, so `|∂F/∂α|` is bounded by a constant on
`(−r, r) × I`. Every `F(α, ·)` is continuous on `I`. Mathlib's
`intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`, with the neighbourhood
`(−r, r)` of `0` and the constant bound, gives the derivative at `0`. The derivative of `y + α η` is
`y′ + α η′` because both are differentiable.

**Checks.**
- `E = ℝ²`, `L = sin(y₁) z₂ + y₂² z₁² + x y₁ z₁ z₂`, `y = (x², sin x)`, `η = (x(1 − x), x³)`: a
  central difference of `α ↦ J(y + α η)` at `0` agrees with `firstVariation` to `10⁻⁶` on
  `[0, 1.3]`, on `[1.3, 0]` and on `[0.7, 0.7]`.
- The regularity on `U` is needed. For `E = ℝ`, `L = |z|`, `y = 0` and `η = sin(π x)` on `[0, 1]`,
  `J(α η) = 2 |α|`, which is not differentiable at `0`; `L` is not differentiable at any jet of
  `y`.

*Needs:* Mathlib `IsCompact.exists_thickening_subset_open`,
`ContDiffOn.continuousOn_fderiv_of_isOpen`,
`intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

### 1.2 The du Bois-Reymond form of the Euler–Lagrange equation

`firstVariation_eq_zero_iff_isExtremal`. Let `a ≤ b`, `L` be `C¹` on an open `U` containing the
jets of `y` on `[a, b]`, and `y` be `C¹`. Then `firstVariation L a b y η = 0` for every `C¹` curve
`η` with `η(a) = η(b) = 0` if and only if `y` is an extremal, that is,
`L_z(x, y(x), y′(x)) = c + ∫ₐˣ L_y(t, y(t), y′(t)) dt` on `[a, b]` for some `c ∈ StrongDual ℝ E`.

Source: Liberzon §2.3.3, (2.21)–(2.23) and Lemma 2.2, pp. 32–33; Lemma 2.2 is an exercise there,
and its content is Tau Ceti's du Bois-Reymond lemma. (Proved here.)

Route. Write `A(x) = L_y(x, y(x), y′(x))` and `B(x) = L_z(x, y(x), y′(x))`, functions
`ℝ → StrongDual ℝ E`. As in 1.1 they are continuous at every point of `[a, b]` (the jets lie in the
open `U`, where the derivative of `Function.uncurry L` is continuous); off `[a, b]` they play no
role. Put `F(x) = ∫ₐˣ A`, continuous on `[a, b]` with derivative `A(x)` at every `x ∈ [a, b]`
(Mathlib `intervalIntegral.integral_hasDerivAt_right`). For a `C¹` `η` with `η(a) = η(b) = 0`, the
scalar function `x ↦ F(x)(η(x))` has derivative `A(x)(η(x)) + F(x)(η′(x))` on `[a, b]` (Mathlib
`HasDerivAt.clm_apply`), so by the fundamental theorem of calculus (Mathlib
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`)
`∫ₐᵇ (A(η) + F(η′)) = F(b)(η(b)) − F(a)(η(a)) = 0`, and
`firstVariation L a b y η = ∫ₐᵇ (B − F)(η′)`.
- *Only if.* Let `ψ` be smooth with `tsupport ψ ⊆ (a, b)` and `e ∈ E`. Then `η = ψ e` is `C¹`,
  vanishes at `a` and `b`, and `η′ = ψ′ e`, so `0 = ∫ₐᵇ ψ′ (B − F)(e)`. The dual-valued function
  `ψ′ • (B − F)` vanishes off a compact subset of `(a, b)` and is continuous on `[a, b]`, so it is
  integrable on `ℝ`, and `(∫ ψ′ • (B − F))(e) = ∫ₐᵇ ψ′ (B − F)(e) = 0` (Mathlib
  `ContinuousLinearMap.integral_apply`). As `e` is arbitrary, `∫ ψ′ • (B − F) = 0` in the dual,
  which is complete, and Tau Ceti's
  `ContinuousOn.exists_eqOn_const_Ioo_of_integral_deriv_smul_eq_zero` gives `c` with `B − F = c`
  on `(a, b)`. If `a < b`, continuity of `B − F` on `[a, b]` extends this to `[a, b]`; if `a = b`,
  take `c = B(a)`, since `F(a) = 0`.
- *If.* If `B = c + F` on `[a, b]`, then `∫ₐᵇ (B − F)(η′) = ∫ₐᵇ c(η′) = c(η(b) − η(a)) = 0` (the
  fundamental theorem of calculus for the scalar function `c ∘ η`).

**Checks.**
- `E = ℝ²`, `L = (z₁² + z₂²)/2 + y₁ y₂`, `y = (eˣ, eˣ)` on `[0, 1]`: `L_z − ∫₀ˣ L_y = (1, 1)` is
  constant, and the first variation in the direction `(x sin(π x), x (1 − x)²)` vanishes. For the
  non-extremal `y = (x, 0)` and the direction `(0, x (1 − x))` it is `1/12 ≠ 0`.
- The hypothesis `a ≤ b` is needed. For `E = ℝ`, `a = 1`, `b = 0`, `L = z²/2` and `y(x) = x²`, the
  set `[a, b]` is empty, so `y` is an extremal; but `η(x) = x(1 − x)` vanishes at both ends and
  `firstVariation L 1 0 y η = ∫₁⁰ 2x (1 − 2x) dx = 1/3 ≠ 0`.
- For the length `L = √(1 + ‖z‖²)` on `E = ℝⁿ` with the Euclidean norm, `L_y = 0` and
  `L_z(v) = ⟨z, v⟩/√(1 + ‖z‖²)`, so a `C¹` curve is an extremal exactly when `y′` is constant on
  `[a, b]` (Liberzon Example 2.2 for `n = 1`).

*Needs:* Mathlib `intervalIntegral.integral_hasDerivAt_right`, `HasDerivAt.clm_apply`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`, `ContinuousLinearMap.integral_apply`; Tau
Ceti `ContinuousOn.exists_eqOn_const_Ioo_of_integral_deriv_smul_eq_zero`.

### 1.3 The Euler–Lagrange equation for weak minima

`isExtremal_of_isWeakLocalMin`. If `L` is `C¹` on an open `U` containing the jets of `y` on
`[a, b]`, `y` is `C¹` and `y` is a weak local minimum, then `y` is an extremal, and for every
`x ∈ (a, b)` the function `t ↦ L_z(t, y(t), y′(t))` has derivative `L_y(x, y(x), y′(x))` at `x`.

Source: Liberzon §2.3.3, from (2.22) to (2.23), p. 33. (Proved here.)

Route. If `a > b`, both conclusions are empty. Let `a ≤ b`, and let `η` be `C¹` with
`η(a) = η(b) = 0`. Since `η` and `η′` are bounded on `[a, b]`, for `|α|` small the curve
`y + α η` is a competitor in the definition of the weak local minimum, so `α ↦ J(y + α η)` has a
local minimum at `0`. By 1.1 and Mathlib's `IsLocalMin.hasDerivAt_eq_zero`,
`firstVariation L a b y η = 0`. By 1.2, `y` is an extremal. On `(a, b)`,
`L_z(t, y(t), y′(t)) = c + ∫ₐᵗ L_y` holds on a neighbourhood of `x`, and the right side has
derivative `L_y(x, y(x), y′(x))` at `x` (Mathlib `intervalIntegral.integral_hasDerivAt_right`,
`L_y` along `y` being continuous at `x`).

**Checks.**
- An extremal need not be a weak local minimum (Liberzon Example 2.3): for `E = ℝ`, `L = y z²` on
  `[0, 1]`, `y = 0` is an extremal (`L_y = z² = 0` and `L_z = 2 y z = 0` along it), and for
  `η(x) = sin(π x)`, `J(α η) = α³ ∫₀¹ sin(π x) π² cos²(π x) dx = 2π α³/3`, which is negative for
  every `α < 0`.
- For the non-extremal `y = (x, 0)` of 1.2's Check, the competitor `(x, −0.05 x (1 − x))` lowers
  the action from `1/2` to `0.49625`, as the conclusion requires.

*Needs:* 1.1, 1.2; Mathlib `IsLocalMin.hasDerivAt_eq_zero`,
`intervalIntegral.integral_hasDerivAt_right`.

### 1.4 The isoperimetric multiplier rule

`exists_multipliers_isExtremal_of_isConstrainedWeakLocalMin`. Let `L` and `M` be `C¹` on an open
`U` containing the jets of `y` on `[a, b]`, `y` be `C¹`, and let `y` be a weak local minimum of the
action of `L` among the curves with the same endpoints and the same action of `M`. Then there are
`μ`, `ν`, not both zero, such that `y` is an extremal of `μ L + ν M`.

Source: Liberzon §2.5.1, pp. 42–44: the statement with the abnormal multiplier is on p. 43, and its
proof is Exercise 2.9 there (a two-parameter family of curves and the inverse function theorem);
the proof below is written out in full. (Proved here.)

Route. If `a > b`, take `(μ, ν) = (1, 0)`: the extremal condition is empty. Let `a ≤ b`. Call `η`
admissible if it is `C¹` and `η(a) = η(b) = 0`, and write `δJ(η)` and `δC(η)` for the first
variations of the actions of `L` and of `M` at `y`.
- *Degenerate case.* If `δC(η) = 0` for every admissible `η`, then 1.2 applied to `M` makes `y` an
  extremal of `M`, which is the claim with `(μ, ν) = (0, 1)` (the partial derivatives of
  `0 · L + 1 · M` are those of `M` at the jets of `y`, where `L` is differentiable).
- *Two-parameter family.* Otherwise fix an admissible `η₂` with `δC(η₂) ≠ 0`, and let `η₁` be any
  admissible curve. For `α = (α₁, α₂) ∈ ℝ²` put `y_α = y + α₁ η₁ + α₂ η₂`,
  `f(α) = TauCeti.lagrangianAction M y_α a b` and `φ(α) = TauCeti.lagrangianAction L y_α a b`. As in
  1.1 there is `r > 0` such that the jets of `y_α` on `[a, b]` lie in `U` for `‖α‖ < 2r`, and the
  derivative in `α` of the integrand is bounded on `[a, b] × {‖α‖ ≤ r}` (a compact image). Mathlib's
  `intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le`, applied at each `α` of the ball
  `‖α‖ < r` with the domination on that ball, shows that `f` has at each such `α` the derivative
  `v ↦ v₁ δC_α(η₁) + v₂ δC_α(η₂)`, the first variations at `y_α`. These are continuous in `α` on the
  ball (continuity of an integral of a jointly continuous integrand over a compact interval), so `f`
  is strictly differentiable at `0` (Mathlib `hasStrictFDerivAt_of_hasFDerivAt_of_continuousAt`);
  likewise `φ`. For `α` small, `y_α` is a competitor whenever `f(α) = f(0)`, so `φ` has a local
  minimum at `0` on `{f = f(0)}`. Mathlib's
  `IsLocalExtrOn.exists_multipliers_of_hasStrictFDerivAt_1d` gives `(s, r') ≠ (0, 0)` with
  `s δC(ηᵢ) + r′ δJ(ηᵢ) = 0` for `i = 1, 2`.
- *One multiplier.* If `r′ = 0`, then `s ≠ 0` and `s δC(η₂) = 0`, a contradiction. So `r′ ≠ 0`, and
  with `λ = s/r′`, `δJ(ηᵢ) = −λ δC(ηᵢ)`. From `i = 2`, `λ = −δJ(η₂)/δC(η₂)`, which does not depend
  on `η₁`. Hence `δJ(η) + λ δC(η) = 0` for every admissible `η`. The first variation of `L + λ M` is
  `δJ + λ δC` (the partial derivatives of `L + λ M` at the jets of `y` are the sums, both being
  differentiable there), and `L + λ M` is `C¹` on `U`, so 1.2 makes `y` an extremal of `L + λ M`:
  the claim with `(μ, ν) = (1, λ)`.

The last sentence of the Summary follows: if `μ = 0`, then `ν ≠ 0` and `y` is an extremal of
`ν M`, hence of `M` (divide `c` and the identity by `ν`); so if `y` is not an extremal of `M`, then
`μ ≠ 0` and one divides by `μ`.

**Checks.**
- The abnormal case occurs (Liberzon p. 43). For `E = ℝ` on `[0, 1]` let `M = √(1 + z²)`, prescribe
  `∫₀¹ M = 1` and `y(0) = y(1) = 0`, and let `L = y`. A `C¹` curve with these endpoints has
  `∫₀¹ √(1 + z′²) ≥ 1`, with equality only if `z′ = 0` on `[0, 1]`, so `y = 0` is the only
  competitor on `[0, 1]` and is a constrained weak local minimum. Along `y = 0`, `L_y = 1`,
  `L_z = 0`, `M_y = 0`, `M_z = 0`, so the extremal condition for `μ L + ν M` reads
  `0 = c + μ x` on `[0, 1]`, which forces `μ = 0`. For `E = ℝ²`, `L = y₁ + 3 y₂` and
  `M = √(1 + ‖z‖²)` the same argument gives `(μ, 3μ) x + c = 0`, again forcing `μ = 0`.
- A normal case: `E = ℝ²`, `L = ‖z‖²/2`, `M = y₁`, `y = (3 x (1 − x), 0)` on `[0, 1]`. The
  Euler–Lagrange equation of `L + λ M` reads `y₁″ = λ`, so `λ = −6`.

*Needs:* 1.1, 1.2; Mathlib `intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le`,
`hasStrictFDerivAt_of_hasFDerivAt_of_continuousAt`,
`IsLocalExtrOn.exists_multipliers_of_hasStrictFDerivAt_1d`.

### Examples

- `L = z² − y²` on `[0, T]` with `E = ℝ`: `L_y = −2y`, `L_z = 2z`, so `y = 0` is an extremal for
  every `T`. Layer 2 decides for which `T` it is a minimum.
- The hyperbolic length `L = √(1 + z²)/y` with `E = ℝ` and `U = ℝ × (0, ∞) × ℝ`, and the
  brachistochrone `L = √((1 + z²)/y)` on the same `U`, are smooth on `U` and singular at `y = 0`.
  1.1–1.3 apply to curves positive on `[a, b]`. For `x₀ ∈ ℝ`, `R > 0` and
  `[a, b] ⊆ (x₀ − R, x₀ + R)`, the semicircle `y = √(R² − (x − x₀)²)` (extended by tangent lines)
  is an extremal of the hyperbolic length on `[a, b]`; the parabola `1 − x²/2` on `[0, 1]` is not.

### Dependencies

1.1 uses Mathlib only; 1.2 uses Tau Ceti's du Bois-Reymond lemma; 1.3 uses 1.1 and 1.2; 1.4 uses
1.1, 1.2 and Mathlib's Lagrange multiplier theorem.

## Layer 2: second variation, Legendre's condition and Jacobi's condition

### 2.1 The second variation

`hasDerivAt_firstVariation_add_smul`. Let `L` be `C²` on an open `U` containing the jets of `y` at
every `x` between `a` and `b`, and let `y`, `η` be `C¹`. Then
`α ↦ firstVariation L a b (y + α η) η` has derivative `secondVariation L a b y η` at `0`.

Source: Liberzon §2.6.1, (2.57), p. 47 (there with `L ∈ C³`, one unknown and the factor `1/2`).
(Proved here.)

Route. As in 1.1, with `r` such that the jets `j_α(x) = (x, y + α η, y′ + α η′)` lie in `U` for `x`
between `a` and `b` and `|α| ≤ r`. With `v(x) = (0, η(x), η′(x))`, the integrand of
`firstVariation L a b (y + α η) η` is `fderiv ℝ (Function.uncurry L) (j_α(x)) (v(x))` (Conventions).
Since `fderiv ℝ (Function.uncurry L)` is differentiable on `U` with continuous derivative `D²L` (`L`
is `C²` on the open `U`), its `α`-derivative is `D²L (j_α(x)) (v(x)) (v(x))`, the derivative of
`α ↦ fderiv ℝ (Function.uncurry L) (j_α(x))` in the direction `v(x)`, applied to `v(x)`. It is
bounded on the compact image of `[−r, r] × I`, and 1.1's lemma gives the derivative at `0`. No
symmetry of `D²L` is used.

**Checks.**
- `E = ℝ²`, `L = y₁ z₂ + y₂² z₁² + cos(y₁) z₂²`, `y = (x², sin x)`, `η = (x(1 − x), x³)`: a central
  difference agrees with `secondVariation` to `10⁻⁶` on `[0, 1.1]` and on `[1.1, 0]`. Summing only
  the terms `i ≤ j` of the Hessian, that is, counting each mixed term once, gives a different
  value.

*Needs:* Mathlib `ContDiffOn.continuousOn_fderiv_of_isOpen`,
`intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

### 2.2 Legendre's necessary condition

`fderiv_fderiv_nonneg_of_isWeakLocalMin`. Let `a < b`, `L` be `C²` on an open `U` containing the
jets of `y` on `[a, b]`, and `y` be `C¹` and a weak local minimum. Then
`L_zz(x, y(x), y′(x))(e, e) ≥ 0` for every `e ∈ E` and every `x ∈ [a, b]`.

Source: Liberzon §2.6.1, (2.61)–(2.62), pp. 48–50, where for several unknowns the condition is
that the matrix `L_zz` is positive semidefinite (p. 50); the proof below uses a rescaled bump in
place of the pulse of Liberzon's Figure 2.12, and works with the unreduced second variation, so `y`
need not be `C²`. (Proved here.)

Route.
- *Second-order condition.* Let `η` be `C¹` with `η(a) = η(b) = 0` and `g(α) = J(y + α η)`. Take
  `r` as in 2.1. For `|α| < r`, 1.1 applied to `y + α η` (note `y + (α + β) η = (y + α η) + β η`,
  and the jets of `y + α η` lie in `U`) shows that `g` is differentiable at `α` with
  `g′(α) = firstVariation L a b (y + α η) η`; by 2.1, `g′` has derivative
  `s = secondVariation L a b y η` at `0`; by 1.3 (or Mathlib's `IsLocalMin.hasDerivAt_eq_zero`),
  `g′(0) = 0`. If `s < 0`, then `g′(α)/α → s` gives `r₁ ∈ (0, r)` with `g′ < 0` on `(0, r₁)`, so
  `g` is strictly decreasing on `[0, r₁)` (Mathlib `strictAntiOn_of_deriv_neg`) and `g(α) < g(0)`
  for small `α > 0`, against the local minimum (for small `α`, `y + α η` is a competitor). So
  `s ≥ 0`.
- *Localisation.* Suppose `R(x₀) < 0` for some `x₀ ∈ [a, b]` and `e ∈ E`, where
  `R(x) = D²L (j(x)) (0, 0, e) (0, 0, e)` along `y`. `R` is continuous on `[a, b]` and `a < b`, so
  there is `x̄ ∈ (a, b)` with `R(x̄) < 0`. Let `φ(s) = (1 − s²)²` for `|s| ≤ 1` and `φ(s) = 0`
  otherwise: `φ` is `C¹`, and `k = ∫ φ′² > 0`. For `0 < ε < min(x̄ − a, b − x̄)` put
  `η_ε(x) = ε φ((x − x̄)/ε) e`; it is `C¹`, vanishes outside `(a, b)`, and
  `η_ε′(x) = φ′((x − x̄)/ε) e`. Expanding `D²L (0, η_ε, η_ε′) (0, η_ε, η_ε′)` by bilinearity and
  substituting `x = x̄ + ε s`, `secondVariation L a b y η_ε = ε ∫₋₁¹ (ε² φ² R₁ + ε φ φ′ R₂ + φ′² R)
  ds` with `R₁ = D²L (0, e, 0) (0, e, 0)`, `R₂ = D²L (0, e, 0) (0, 0, e) + D²L (0, 0, e) (0, e, 0)`
  and `R` at `x̄ + ε s` along `y`. These are bounded on `[a, b]` and `R` is continuous at `x̄`, so
  the integral tends to `R(x̄) k < 0` as `ε → 0`. Hence `secondVariation L a b y η_ε < 0` for small
  `ε`, against the second-order condition.

**Checks.**
- `a < b` is needed. For `a = b`, `E = ℝ` and `L = −z²`, every action is `0`, so every `C¹` curve is
  a weak local minimum, while `L_zz(1, 1) = −2 < 0` at `x = a`.
- For `E = ℝ²` and `L = z₁² + z₂² + 3 z₁ z₂`, `L_zz(e, e) = −2` for `e = (1, −1)`, so `y = 0` is not
  a weak local minimum on `[0, 1]`: the competitor `(β, −β)` with `β` a bump of height `10⁻³` and
  width `0.2` at `1/2` has negative action. For `L = z₁² + z₂² + z₁ z₂` the matrix of `L_zz` has
  eigenvalues `1` and `3`.
- For `E = ℝ`, `L = z²(1 − z²)` on `[0, 1]` and `y = 0` (Liberzon Exercise 2.2),
  `L_zz(1, 1) = 2 − 12 z²` equals `2 > 0` along `y`; Legendre's condition holds, and 2.5 shows that
  `y = 0` is a weak local minimum.

*Needs:* 1.1, 1.3, 2.1; Mathlib `strictAntiOn_of_deriv_neg`.

### 2.3 Coercivity from a positive accessory solution

`exists_pos_mul_le_secondVariation`. Let `E = ℝ`, `a ≤ b`, `L` be `C³` on an open `U` containing
the jets of `y` on `[a, b]`, `y` be `C²`, `P > 0` on `[a, b]`, and let `v` be a `C¹` solution of
the accessory equation on `[a, b]` with `v > 0` on `[a, b]`. Then there is `c > 0` with
`c ∫ₐᵇ η′² ≤ secondVariation L a b y η` for every `C¹` `η` with `η(a) = η(b) = 0`.

Source: Liberzon §2.6.2, (2.58)–(2.67) and (2.70)–(2.71), pp. 47–54: the square completion with
`w = −P v′/v` and the bound `∫ η² ≤ ((b − a)²/2) ∫ η′²`. Liberzon obtains the uniform bound (2.70)
by perturbing `P` to `P − δ` and appealing to continuous dependence; the route below obtains it
directly from the variation-of-constants formula. (Proved here.)

Route. If `a = b` both sides are `0`. Let `a < b`, and let `η` be `C¹` with `η(a) = η(b) = 0`.
- *Reduction.* The set `{x : j(x) ∈ U}` is open and contains `[a, b]`; on it `D²L` along `y` is
  `C¹`, since `L` is `C³` on `U` and `y` is `C²`. So `P`, `Q` and `x ↦ L_yz` along `y` are
  continuous on `[a, b]`, and `deriv` in `accessoryQ` is a genuine derivative there. By the symmetry
  of `D²L` (Conventions), `secondVariation L a b y η = ∫ₐᵇ (L_yy η² + 2 L_yz η η′ + L_zz η′²)`, and
  integration by parts of `∫ 2 L_yz η η′ = ∫ L_yz (η²)′` (boundary terms vanish) gives
  `secondVariation L a b y η = ∫ₐᵇ (P η′² + Q η²)`.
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

*Needs:* Mathlib `ContDiffAt.isSymmSndFDerivAt`,
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`,
`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

### 2.4 No conjugate point gives a positive accessory solution

`exists_pos_isAccessorySolutionOn`. Let `E = ℝ`, `L` be `C³` on an open `U` containing the jets
of `y` on `[a, b]`, `y` be `C²`, `P > 0` on `[a, b]`, and suppose no `c ∈ (a, b]` is conjugate to
`a`. Then the accessory equation has a `C¹` solution on `[a, b]` that is positive on `[a, b]`.

Source: Liberzon §2.6.2, p. 53: "make `v(a)` very small but positive" and continuity with respect to
initial conditions; by linearity of the accessory equation that continuity is the explicit
combination below. (Proved here.)

Route. If `b ≤ a`, then `[a, b]` has at most one point, every function has every derivative within
it, and `v = 1` works. Let `a < b`.
- *Solutions.* Let `π(t)` be the nearest point of `[a, b]` to `t`, `P̃ = P ∘ π`, `Q̃ = Q ∘ π`:
  continuous on `ℝ` (2.3's Reduction), `P̃ > 0`. The linear system `u′ = p/P̃`, `p′ = Q̃ u`, that is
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

`isStrictWeakLocalMin_of_no_conjugatePoint`. Let `E = ℝ`, `L` be `C³` on an open `U` containing
the jets of `y` on `[a, b]`, `y` be `C²` and an extremal, with `P > 0` on `[a, b]` and no
`c ∈ (a, b]` conjugate to `a`. Then `y` is a strict weak local minimum.

Source: Liberzon §2.6.2, the sufficient condition on p. 53 and its proof on pp. 53–54, which rests
on Exercise 2.12 for the remainder; the route below replaces the remainder estimate by uniform
continuity of the second derivative of `L` and a monotonicity argument. (Proved here.)

Route. If a competitor `z` differs from `y` at some `x ∈ [a, b]` while `z(a) = y(a)` and
`z(b) = y(b)`, then `a < b`; so assume `a < b`. By 2.4 and 2.3 there is `c₀ > 0` with
`secondVariation L a b y η ≥ c₀ ∫ₐᵇ η′²` for every `C¹` `η` vanishing at `a` and `b`.
- *Uniform continuity.* The jets `j([a, b])` form a compact subset of the open `U`, so for some
  `δ₀ > 0` its closed `δ₀`-thickening `K` is a compact subset of `U` (Mathlib
  `IsCompact.exists_cthickening_subset_open`, `IsCompact.cthickening` in `ℝ³`). The map `D²L`,
  valued in bilinear forms, is uniformly continuous on `K` (Mathlib
  `IsCompact.uniformContinuousOn_of_continuous`). Put `θ = c₀/(2 (1 + (b − a)²))` and choose
  `ε ∈ (0, δ₀)` such that `‖D²L(p) − D²L(q)‖ ≤ θ` for `p, q ∈ K` at distance less than `ε`.
- *Second derivative along the segment.* Let `z` be a competitor for this `ε` that differs from `y`
  on `[a, b]`, `η = z − y` and `G(s) = J(y + s η)`. For `s ∈ [0, 1]` and `x ∈ [a, b]` the jet
  `(x, y + s η, y′ + s η′)` lies within `ε` of `j(x)`, so in `K`. By 1.1 and 2.1 applied at
  `y + s η`, `G` is differentiable on a neighbourhood of `[0, 1]` with
  `G′(s) = firstVariation L a b (y + s η) η`, and `G′` is differentiable there with
  `G″(s) = secondVariation L a b (y + s η) η`. Since `y` is an extremal, 1.2 gives `G′(0) = 0`.
  With `v = (0, η, η′)`, `‖v‖² ≤ η² + η′²`, so
  `G″(s) ≥ G″(0) − θ ∫ (η² + η′²)`. From `η(x) = ∫ₐˣ η′` and Cauchy–Schwarz (as in 2.3),
  `∫ₐᵇ η² ≤ (b − a)² ∫ₐᵇ η′²`. Hence `G″(s) ≥ (c₀ − θ (1 + (b − a)²)) ∫ η′² = (c₀/2) ∫ₐᵇ η′²`.
- *Strictness.* `∫ₐᵇ η′² > 0`: otherwise the continuous `η′` vanishes on `[a, b]` and
  `η = η(a) = 0` there, against the choice of `z`. So `G″ > 0` on `[0, 1]`; `G′` is strictly
  increasing on `[0, 1]` (Mathlib `strictMonoOn_of_deriv_pos`), so `G′ > G′(0) = 0` on `(0, 1]`,
  `G` is strictly increasing on `[0, 1]`, and `J(z) = G(1) > G(0) = J(y)`.

**Checks.**
- `L = z² − y²` on `[0, T]`, `y = 0`. For `0 < T < π` the hypotheses hold (`P = 2`; 2.4's Check),
  so `y = 0` is a strict weak local minimum. For `T = π` the point `π` is conjugate to `0` and the
  conclusion fails: `z = α sin x` is a competitor for small `α ≠ 0` and
  `J(α sin) = α² ∫₀^π (cos² x − sin² x) dx = 0`. For `T > π`, `y = 0` is not even a weak local
  minimum: `J(α sin(π x/T)) = α² (π² − T²)/(2T) < 0` for `α ≠ 0`. In Liberzon's normalisation this
  Lagrangian has `P = 1`, `Q = −1`, the case of his Riccati example `w′ = w² + 1` (§2.6.2, p. 51),
  whose solutions cannot exist on a closed interval of length `π` or more.
- Weak is not strong. For `L = z²(1 − z²)` on `[0, 1]` and `y = 0`: `L_y = 0` and `L_z = 0` along
  `y`, `P = 2`, `Q = 0`, the accessory solutions are the linear functions, and no point of `(0, 1]`
  is conjugate to `0`, so `y = 0` is a strict weak local minimum. It is not a strong local minimum,
  by 3.2: `excess L x 0 0 2 = 4 · (1 − 4) = −12 < 0`.

*Needs:* 1.1, 1.2, 2.1, 2.3, 2.4; Mathlib `IsCompact.exists_cthickening_subset_open`,
`IsCompact.cthickening`, `IsCompact.uniformContinuousOn_of_continuous`,
`strictMonoOn_of_deriv_pos`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

### Examples

- `L = z² − y²` on `[0, T]` (Checks of 2.3, 2.4, 2.5): the threshold `T = π` is the first point
  conjugate to `0`.

### Dependencies

2.1 uses Mathlib only; 2.2 uses 1.1, 1.3 and 2.1; 2.3 uses Mathlib only; 2.4 uses Tau Ceti's Dyson
series; 2.5 uses 1.1, 1.2, 2.1, 2.3 and 2.4.

## Layer 3: strong minima and broken extremals

Throughout, `V ⊆ ℝ × E` is open, contains `(x, y(x))` for `x ∈ [a, b]`, and `L` is `C¹` on
`V × E`. A partition point `t_i` and the derivative of `y` within a closed piece are as in the
Conventions; `y′_i` denotes the derivative of `y` within `[t_i, t_{i+1}]`, continuous there, and
`K = ⋃ᵢ {(x, y(x), y′_i(x)) : x ∈ [t_i, t_{i+1}]}` is a compact subset of `V × E` containing the
jets of `y` on the open pieces.

### 3.1 The integrated Euler–Lagrange equation for broken strong minima

`exists_partialZ_eq_of_isStrongLocalMin`. Let `L` be `C¹` on `V × E`, `y` be `C¹` on each piece of
a partition `t` of `[a, b]`, and a strong local minimum. Then there is `c ∈ StrongDual ℝ E` such
that `L_z(x, y(x), y′(x)) = c + ∫ₐˣ L_y(s, y(s), y′(s)) ds` for every `x` in every open piece
`(t_i, t_{i+1})`.

Source: Liberzon §3.1.1, p. 58, and footnote 2 on p. 33, where the generalisation of Lemma 2.2 to
piecewise continuous functions is indicated; Tau Ceti's almost-everywhere du Bois-Reymond lemma
supplies it. (Proved here.)

Route. If `n = 0` there is no open piece. Let `n ≥ 1`, so `a < b`. Let `ψ` be smooth with
`tsupport ψ ⊆ (a, b)` and `e ∈ E`. For every `α`, `y + α ψ e` is `C¹` on the pieces of `t`, so it
is piecewise `C¹` on `[a, b]` (Conventions; Tau Ceti `TauCeti.IsPiecewiseC1On.of_breakpoints`)
with the same endpoints, and `‖α ψ e‖ < ε` for small `α`; so
`α ↦ J(y + α ψ e)` has a local minimum at `0`.
- *Differentiation.* At every `x ∈ [a, b]` other than the partition points, `y` is differentiable
  and `deriv (y + α ψ e) x = y′(x) + α ψ′(x) e`; at a partition point where `y` is not
  differentiable the two sides may differ, but these are finitely many points and Mathlib's lemma
  below asks for the derivative only almost everywhere. The points
  `(x, y(x) + α ψ(x) e, y′_i(x) + α ψ′(x) e)` for `x` in a closed piece and `|α| ≤ r` form a compact
  set, which lies in `V × E` for small `r > 0` (as in 1.1, from the compactness of `K`), so the
  `α`-derivative `L_y(ψ e) + L_z(ψ′ e)` of the integrand is bounded by a constant on
  `[a, b] × (−r, r)` off the partition points; the integrands are almost everywhere strongly
  measurable on `[a, b]` (Conventions). Mathlib's
  `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le` and
  `IsLocalMin.hasDerivAt_eq_zero` give `∫ₐᵇ (A(ψ e) + B(ψ′ e)) = 0` with `A`, `B` as in 1.2.
- *Integration by parts.* `F(x) = ∫ₐˣ A` is continuous, and differentiable with derivative `A` at
  every point of an open piece, where `A` is continuous. On each piece
  `∫ (A(ψ e) + F(ψ′ e))` is the difference of `F(·)(ψ(·) e)` between its ends (Mathlib
  `HasDerivAt.clm_apply`, `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`); summing over the
  pieces (`intervalIntegral.integral_add_adjacent_intervals`), the end terms telescope to
  `F(b)(ψ(b) e) − F(a)(ψ(a) e) = 0`. Hence `∫ₐᵇ ψ′ (B − F)(e) = 0`.
- *Constancy.* `B − F` is bounded and almost everywhere strongly measurable on `(a, b)`, hence
  locally integrable there, and as in 1.2 (Mathlib `ContinuousLinearMap.integral_apply`, `e`
  arbitrary) `∫ ψ′ • (B − F) = 0` in the dual. Tau Ceti's
  `MeasureTheory.LocallyIntegrableOn.exists_ae_eq_const_Ioo_of_integral_deriv_smul_eq_zero`
  gives `c` with `B − F = c` almost everywhere on `(a, b)`. On each open piece `B − F` is
  continuous, and a continuous function equal to `c` almost everywhere on an open interval equals
  `c` there (Mathlib `MeasureTheory.Measure.eqOn_open_of_ae_eq`).

*Needs:* Mathlib `intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`IsLocalMin.hasDerivAt_eq_zero`, `HasDerivAt.clm_apply`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`,
`intervalIntegral.integral_add_adjacent_intervals`, `ContinuousLinearMap.integral_apply`,
`MeasureTheory.Measure.eqOn_open_of_ae_eq`; Tau Ceti
`MeasureTheory.LocallyIntegrableOn.exists_ae_eq_const_Ioo_of_integral_deriv_smul_eq_zero`,
`TauCeti.IsPiecewiseC1On.of_breakpoints`.

### 3.2 The Weierstrass necessary condition

`excess_nonneg_of_isStrongLocalMin`. Under the hypotheses of 3.1, `excess L x (y x) (y′ x) w ≥ 0`
for every `w ∈ E` and every `x` in an open piece `(t_i, t_{i+1})`.

Source: Liberzon §3.1.2, (3.6)–(3.16), pp. 61–64, where the excess is written for several degrees
of freedom (p. 61). (Proved here, following that proof; the derivative of the second part is
organised through one parameter `β` below.)

Route. Fix `x̄ ∈ (t_i, t_{i+1})`, `w ∈ E`, and `d ∈ (x̄, t_{i+1})`. On `[x̄, d]`, `y` is `C¹` and by
3.1 `L_z(x, y, y′) = c + ∫ₐˣ L_y` holds on a neighbourhood of `[x̄, d]`, so for each `u ∈ E` the
scalar function `x ↦ L_z(x, y, y′)(u)` is `C¹` there with derivative `L_y(x, y, y′)(u)`. For
`0 < ε < d − x̄` put `β(ε) = (y(x̄) + ε w − y(x̄ + ε))/(d − x̄ − ε) ∈ E` and let `y_ε` equal `y`
outside `[x̄, d]`, `y(x̄) + (x − x̄) w` on `[x̄, x̄ + ε]`, and `y(x) + (d − x) β(ε)` on
`[x̄ + ε, d]` (Liberzon (3.8)).
- *Competitor.* `y_ε` is continuous and `C¹` on the pieces of `t` refined by `x̄ < x̄ + ε < d`, so
  piecewise `C¹` on `[a, b]` (Conventions); it has the endpoints of `y`, and `sup ‖y_ε − y‖ → 0` as
  `ε → 0⁺` since `β(ε) → 0` and `y` is continuous at `x̄`; so for small `ε` its graph lies in `V`.
  So `D(ε) = J(y_ε) − J(y) ≥ 0` for small `ε > 0`, and `D(0) = 0` with `y₀ = y`.
- *Right derivative.* `D(ε) = D₁(ε) + D₂(ε)` with
  `D₁(ε) = ∫ x in x̄..x̄+ε, (L(x, y(x̄) + (x − x̄) w, w) − L(x, y, y′))` and
  `D₂(ε) = ∫ x in x̄+ε..d, (L(x, y + (d − x) β(ε), y′ − β(ε)) − L(x, y, y′))`. `D₁` has right
  derivative `L(x̄, y(x̄), w) − L(x̄, y(x̄), y′(x̄))` at `0` (the integrand is continuous at `x̄`,
  since `(x̄, y(x̄), w) ∈ V × E`). `β` is differentiable at `0` with `β(0) = 0` and
  `β′(0) = (w − y′(x̄))/(d − x̄)`. The derivative of `Function.uncurry L` is uniformly continuous
  near the compact set of jets of `y` on `[x̄, d]` (Mathlib
  `IsCompact.uniformContinuousAt_of_continuousAt`, which needs no local compactness of `E`), so by
  the mean value inequality (Mathlib `Convex.norm_image_sub_le_of_norm_fderiv_le'`) the integrand of
  `D₂` is `L_y((d − x) β(ε)) − L_z(β(ε)) + o(ε)` uniformly in `x ∈ [x̄, d]`, and shortening the
  interval by `ε` changes the integral by `O(ε²)` since the integrand is `O(ε)`. So the right
  derivative of `D₂` at `0` is `∫ x in x̄..d, ((d − x) L_y(u) − L_z(u))` with `u = β′(0)`, and
  integrating `(d − x) L_y(u) = (d − x) (L_z(u))′` by parts gives
  `∫ x in x̄..d, ((d − x) L_y(u) − L_z(u)) = −(d − x̄) L_z(x̄, y(x̄), y′(x̄))(u)`. Altogether
  `D′(0⁺) = L(x̄, y(x̄), w) − L(x̄, y(x̄), y′(x̄)) − L_z(x̄, y(x̄), y′(x̄))(w − y′(x̄))`, the
  excess.
- Since `D ≥ 0 = D(0)` to the right of `0`, `D′(0⁺) ≥ 0`.

**Checks.**
- Liberzon Example 3.1, `E = ℝ`: `L = y² (z − 1)²` on `[−1, 1]`, `y(−1) = 0`, `y(1) = 1`. The excess
  is `y² (w − z)² ≥ 0`. The broken curve `y = 0` on `[−1, 0]`, `y = x` on `[0, 1]` has
  `J = 0 ≤ J(z)` for every competitor, so it is a strong local minimum with partition `(−1, 0, 1)`.
- `E = ℝ²`, `L = (‖z‖² − 1)² + z₁ + 2 z₂` (Euclidean norm) on `[−1, 1]`, from `(−1, 0)` to `(0, 1)`:
  the broken curve with slope `(1, 0)` on `[−1, 0]` and `(0, 1)` on `[0, 1]` is a global minimum,
  since `z₁ + 2 z₂` integrates to a constant fixed by the endpoints and `(‖z‖² − 1)² ≥ 0`. At both
  slopes the excess is `(‖w‖² − 1)² ≥ 0`.
- `E = ℝ²`, `L = ‖z‖² (1 − ‖z‖²)`, `y = 0`: `excess L x 0 0 (2, 0) = −12`, and the sawtooth with
  slopes `±(2, 0)` has action `−12` on `[0, 1]`, however small its amplitude.

*Needs:* 3.1; Mathlib `IsCompact.uniformContinuousAt_of_continuousAt`,
`Convex.norm_image_sub_le_of_norm_fderiv_le'`,
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`.

### 3.3 The Weierstrass–Erdmann corner conditions

`corner_conditions_of_isStrongLocalMin`. Under the hypotheses of 3.1, at every interior partition
point `c = t_j` (`0 < j < n`), with one-sided slopes `p⁻` and `p⁺`,
`L_z(c, y(c), p⁻) = L_z(c, y(c), p⁺)` and
`L_z(c, y(c), p⁻)(p⁻) − L(c, y(c), p⁻) = L_z(c, y(c), p⁺)(p⁺) − L(c, y(c), p⁺)`.

Source: Liberzon §3.1.1, pp. 57–61, for the statement; the proof below is the one suggested by
Liberzon Exercise 3.3 (p. 64), from 3.1 and 3.2, written out in full. (Proved here.)

Route.
- *One-sided slopes.* `y` is `C¹` on `[t_{j−1}, c]`, so its derivative within that piece is
  continuous there; at `c` it equals `p⁻ = derivWithin y (Iic c) c` (the two sets agree near `c`
  on the left), and at points of the open piece it equals `y′`. So `y′(x) → p⁻` as `x → c⁻`, and
  likewise `y′(x) → p⁺` as `x → c⁺`.
- *First condition.* By 3.1, `L_z(x, y(x), y′(x)) = c₀ + ∫ₐˣ L_y` on both adjacent open pieces.
  Letting `x → c` from each side, continuity of `L_z` on `V × E`, of `y` and of the integral gives
  `L_z(c, y(c), p⁻) = c₀ + ∫ₐᶜ L_y = L_z(c, y(c), p⁺)`. Call this functional `m`.
- *Second condition.* By 3.2 and the same limits (the excess is continuous in its first three
  arguments on `V × E`), `excess L c (y c) p⁻ w ≥ 0` and `excess L c (y c) p⁺ w ≥ 0` for every
  `w ∈ E`. Take `w = p⁺` in the first and `w = p⁻` in the second:
  `L(p⁺) − L(p⁻) − m(p⁺ − p⁻) ≥ 0` and `L(p⁻) − L(p⁺) − m(p⁻ − p⁺) ≥ 0` (arguments `c`, `y(c)`
  omitted). The two left sides add to `0` by linearity of `m`, so both vanish, and the first gives
  `m(p⁺) − L(p⁺) = m(p⁻) − L(p⁻)`, which is the second condition since
  `m = L_z(c, y(c), p⁻) = L_z(c, y(c), p⁺)`.

**Checks.**
- In the first example of 3.2's Check, at the corner `0`: `p⁻ = 0`, `p⁺ = 1`,
  `L_z = 2 y² (z − 1) = 0` and `L_z(z) z − L = y² (z − 1)(z + 1) = 0` at `y = 0` on both sides.
- In the second, at the corner `0`: `p⁻ = (1, 0)`, `p⁺ = (0, 1)`, `L_z = (1, 2)` on both sides and
  `L_z(p) p − L = 0` on both sides.
- The second condition does not follow from the first: for `E = ℝ` and `L = z³`, the slopes `−1`
  and `1` have `L_z = 3` on both sides but `L_z(p) p − L = −2` and `2`; correspondingly the excess
  at `p = 1` is `w³ − 3 w + 2 = (w − 1)² (w + 2)`, negative at `w = −3`, so no such corner occurs
  at a strong minimum.

*Needs:* 3.1, 3.2.

### Examples

- Checks of 3.2 and 3.3: broken extremals that are global minima, with both corner conditions
  and the Weierstrass condition holding, one with nonzero momentum for `E = ℝ²`.
- Check of 2.5: `L = z²(1 − z²)`, where the Weierstrass condition fails along a strict weak local
  minimum.

### Dependencies

3.1 uses Tau Ceti's almost-everywhere du Bois-Reymond lemma and its piecewise `C¹` curves; 3.2 uses
3.1; 3.3 uses 3.1 and 3.2.

## Scope and ownership

**Owned here.** For curves in a real normed space and Lagrangians regular on an open set of jets:
the first variation, the du Bois-Reymond form of the Euler–Lagrange equation for `C¹` curves and
its necessity for weak minima, and the isoperimetric rule with an abnormal multiplier (Layer 1);
the second variation and Legendre's condition for `C¹` weak minima on `[a, b]` (2.1, 2.2); the
integrated Euler–Lagrange equation, the Weierstrass condition and the Weierstrass–Erdmann corner
conditions for piecewise `C¹` strong minima (Layer 3). For one unknown (`E = ℝ`): coercivity from a
positive accessory solution, the positive accessory solution in the absence of conjugate points,
and Jacobi's sufficient condition (2.3–2.5).

**Jacobi's condition for several unknowns is not treated.** For `E = ℝⁿ` the scalar routes of
2.3–2.5 do not carry over as they stand. The second variation is
`∫ (⟨P η′, η′⟩ + 2 ⟨C η, η′⟩ + ⟨R η, η⟩)` with `P = L_zz`, `C = L_zy` and `R = L_yy` matrices along
`y`, and `C` need not be symmetric, so integration by parts removes only its symmetric part and
the accessory equation is `(P η′ + C η)′ = Cᵀ η′ + R η`; it reduces to Liberzon's
`(P V′)′ = Q V` (p. 54) only when `C` is symmetric. The sufficiency proof needs a matrix solution
`V` of that equation that is invertible on `[a, b]`, with `Vᵀ (P V′ + C V)` symmetric so that the
Riccati substitution `W = −(P V′ + C V) V⁻¹` gives a symmetric `W` and the square completion of 2.3;
conjugate points are the zeros of `det V` for the solution with `V(a) = 0`, `P V′(a) = I`; and 2.4
needs a perturbation argument for that determinant in place of the intermediate value theorem.

**Already in the libraries, used and not restated.** The du Bois-Reymond lemma on an interval, in
its continuous and almost-everywhere forms for functions valued in a Banach space (Tau Ceti
`Analysis/Distribution/DuBoisReymond`), whose zeroth-order form is Mathlib's fundamental lemma;
solutions of linear equations with continuous coefficients by the Dyson series (Tau Ceti
`Analysis/ODE/DysonSeries`); differentiation under the integral sign, integration by parts and the
Lagrange multiplier theorem in Banach spaces (Mathlib). The statements here are made on Tau Ceti's
action `TauCeti.lagrangianAction` and its piecewise `C¹` curves `TauCeti.IsPiecewiseC1On` (Tau Ceti
`Geometry/Symplectic/Hamiltonian/LagrangianAction`, `Analysis/Calculus/ContDiff/PiecewiseC1On`). The
same Tau Ceti file proves the first variation along `C²` variations
(`TauCeti.hasDerivAt_lagrangianAction`) and Hamilton's principle
(`TauCeti.isActionStationary_iff_eulerLagrange`): for `C²` curves `y` and `η`, 1.1 follows from the
first, applied to the variation `α ↦ y + αη`, whose integrand, the derivative of `L(x, ·, ·)` at
`(y(x), y′(x))` applied to `(η(x), η′(x))`, is `L_y(η) + L_z(η′)`; and the differentiated equation
in the second conclusion of 1.3 is, after unfolding `partialY` and `partialZ`, the Euler–Lagrange
equation of the second, which assumes a `C²` curve along which `L` is `C²`. The targets here assume
only `C¹` curves and Lagrangians that are `C¹` (Layer 1) on an open set of jets, and 1.2 and 1.3
state the integrated form, so no target as stated is a case of these theorems.

**Boundaries with other roadmaps.**
- VariationalMethods (on main) works with abstract energies on Banach and Hilbert spaces: the direct
  method, first variations and normal cones, and the restricted Euler–Lagrange equation on spheres.
  Nothing here is a case of its statements, which concern Fréchet derivatives of abstract
  functionals, not integral functionals of curves.
- SymplecticGeometry/IntegrableSystems (on main) §3.2 asks for the first-variation formula for
  smooth variations of curves in a manifold `Q`, with the endpoint term, and the equivalence, for
  `C²` curves, between the Euler–Lagrange equations and stationarity under fixed-endpoint
  variations. Tau Ceti proves both, in a normed space
  (`Geometry/Symplectic/Hamiltonian/LagrangianAction`) and on a manifold (the `FirstVariation` and
  `Manifold` files of the folder of the same name). For fixed-endpoint variations `y + αη`, 1.1 and
  1.2 extend the stationarity half to `C¹` curves and Lagrangians `C¹` on an open set of jets, in
  du Bois-Reymond's integrated form; the endpoint term, general variations and the manifold are
  not treated here.
- LocalVariationalFieldTheory (on main) treats Lagrangians on jet bundles over manifolds, the
  Euler operator and Noether's theorems; it compares its one-dimensional case with
  IntegrableSystems.
- OptimalControlAndHamiltonJacobi (on main) Layer 6 states Pontryagin's maximum principle, in the
  form that an optimal control minimizes `u ↦ p(f(y, u)) + L(y, u)` at almost every time, for
  optimal controls of the fixed-time problem with free final state, measurable with values in a
  compact set. The Weierstrass condition 3.2 has the form of such a minimum condition for
  `y′ = u`, but it concerns local strong minima with both endpoints fixed, over piecewise `C¹`
  curves and all slopes `w ∈ E`, so neither statement contains the other; 3.2 and 3.3 are
  classical analogues of that layer's conditions.
- RiemannianGeometry (on main) R3 owns Jacobi fields, index forms and conjugate points along
  geodesics, with the geodesic analogues of 2.5 (a segment with no conjugate point in `(a, b]` is
  strictly locally minimizing) and of the necessity of Jacobi's condition. Its statements concern
  length and energy of curves in a Riemannian manifold; the accessory equation here is the scalar
  equation of a variational problem with one unknown and a general Lagrangian, and neither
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
particle mechanics); non-integral constraints (Liberzon §2.5.2, stated there without proof);
existence of minimizers (VariationalMethods owns the direct method); the solution of the classical
problems of Dido, the catenary and the brachistochrone (Liberzon §2.1).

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
- `hasStrictFDerivAt_of_hasFDerivAt_of_continuousAt`
  (`Mathlib/Analysis/Calculus/MeanValue.lean`): `HasFDerivAt f (f′ y) y` for `y` near `x` and `f′`
  continuous at `x` give `HasStrictFDerivAt f (f′ x) x`.
- `ContDiffOn.continuousOn_fderiv_of_isOpen` (`Mathlib/Analysis/Calculus/ContDiff/Defs.lean`):
  `ContDiffOn 𝕜 n f s`, `s` open, `1 ≤ n` give `ContinuousOn (fderiv 𝕜 f) s`.
- `HasDerivAt.clm_apply` (`Mathlib/Analysis/Calculus/Deriv/Mul.lean`): the derivative of
  `t ↦ c t (u t)` is `c′ (u t) + c t u′`.
- `ContinuousLinearMap.integral_apply`
  (`Mathlib/MeasureTheory/Integral/Bochner/ContinuousLinearMap.lean`): for integrable
  `φ : X → H →L[𝕜] E`, `(∫ φ) v = ∫ φ x v`.
- `Convex.norm_image_sub_le_of_norm_fderiv_le'` (`Mathlib/Analysis/Calculus/MeanValue.lean`):
  `‖fderiv f − φ‖ ≤ C` on a convex `s` gives `‖f y − f x − φ (y − x)‖ ≤ C ‖y − x‖` on `s`.
- `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): Hölder's inequality for nonnegative
  functions; Cauchy–Schwarz with `p = q = 2`.
- `MeasureTheory.Measure.eqOn_open_of_ae_eq` (`Mathlib/MeasureTheory/Measure/OpenPos.lean`): two
  functions continuous on an open set and almost everywhere equal there are equal there.
- `ContDiffAt.isSymmSndFDerivAt` (`Mathlib/Analysis/Calculus/FDeriv/Symmetric.lean`,
  `minSmoothness 𝕜 2 ≤ n`).
- `strictMonoOn_of_deriv_pos`, `strictAntiOn_of_deriv_neg`
  (`Mathlib/Analysis/Calculus/Deriv/MeanValue.lean`): convex `D`, continuous on `D`, derivative of
  constant sign on `interior D`.
- `IsCompact.uniformContinuousOn_of_continuous` and
  `IsCompact.uniformContinuousAt_of_continuousAt`
  (`Mathlib/Topology/UniformSpace/HeineCantor.lean`): the second gives uniform continuity of a
  function continuous at each point of a compact set `s` for pairs whose first point lies in `s`.
- `IsCompact.exists_thickening_subset_open`, `IsCompact.exists_cthickening_subset_open`,
  `IsCompact.cthickening` (`Mathlib/Topology/MetricSpace/Thickening.lean`);
  `intermediate_value_Icc`.
- In the statements: `ContDiff`, `ContDiffOn`, `fderiv`, `StrongDual`, `deriv`, `derivWithin`,
  `HasDerivAt`, `HasDerivWithinAt`, interval integrals.

### From Tau Ceti

- `TauCeti.lagrangianAction` (`TauCeti/Geometry/Symplectic/Hamiltonian/LagrangianAction.lean`):
  for `L : ℝ → E × E → ℝ` and `q : ℝ → E`,
  `TauCeti.lagrangianAction L q a b = ∫ t in a..b, L t (q t, deriv q t)`; the action in every
  statement.
- `TauCeti.IsPiecewiseC1On` (`TauCeti/Analysis/Calculus/ContDiff/PiecewiseC1On.lean`): `γ` is
  continuous on `uIcc a b`, and for some finite `p ⊆ Ioo (min a b) (max a b)`, `γ` is `C¹` on
  every `Icc c d ⊆ uIcc a b` with `Ioo c d` disjoint from `p`; the competitors of
  `IsStrongLocalMin`.
- `TauCeti.IsPiecewiseC1On.of_breakpoints` (same file): continuity on `uIcc a b`, a finite
  breakpoint set in `Ioo (min a b) (max a b)` and `C¹` on every breakpoint-free closed
  subinterval give `TauCeti.IsPiecewiseC1On γ a b`.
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

The statements are located in Liberzon, Chapter 2 and §3.1.

- D. Liberzon, *Calculus of Variations and Optimal Control Theory: A Concise Introduction*,
  Princeton University Press, 2012; the author's preliminary copy of August 9, 2011,
  <http://liberzon.csl.illinois.edu/teaching/cvoc.pdf>. Used: §2.2, pp. 26–28 (weak and strong
  extrema, Exercise 2.2); §2.3, pp. 28–36 ((2.12)–(2.23), Lemmas 2.1–2.2, Examples 2.2–2.3);
  §2.5.1, pp. 42–44 (the multiplier rule and Exercise 2.9); §2.6, pp. 46–54 ((2.56)–(2.71));
  §3.1, pp. 57–65 ((3.1)–(3.16), Example 3.1, Exercises 3.1 and 3.3). Page numbers are those printed
  in that copy.
- P. D. Loewen, *IV. The Second Variation*, lecture notes for UBC Mathematics 402, 2026,
  <https://personal.math.ubc.ca/~loew/m402/04-var2.pdf>: Theorem B.2 (Legendre's condition), p. 3.
