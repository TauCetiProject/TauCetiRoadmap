# Roadmap: nonlinear stability of time-stepping schemes

**Summary.** Linear stability theory asks what a time-stepping scheme does to `y' = λ y`. This
roadmap develops the nonlinear counterpart, contractivity: when a differential equation does not
increase the distance between solutions, when does the scheme preserve that property, and what
does it give for the error on stiff problems, where every Lipschitz constant is huge. The setting
is a real inner product space, and a field `f(t, y)` is dissipative when
`⟨f(t, u) − f(t, v), u − v⟩ ≤ 0`, one-sided Lipschitz with constant `μ` when the right side is
`μ ‖u − v‖²`. Solutions of the stage equations and of the differential equation are hypotheses
throughout; none is constructed.

- *Algebraic stability.* A Runge–Kutta method with nonnegative weights whose matrix
  `M = BA + AᵀB − bbᵀ` is positive semidefinite is contractive: for every dissipative field and
  every step `h ≥ 0`, two steps differ by at most the difference of their starting values. For a
  method with pairwise distinct nodes this property on the complex plane is equivalent to
  algebraic stability, and so is AN-stability, the bound `|K(Z)| ≤ 1` for the linear equations
  `y' = λ(t) y` with `Re λ ≤ 0`.
- *Stiff convergence of the implicit Euler method.* For a field with one-sided Lipschitz constant
  `μ`, steps with `h_n ≥ 0` and `h_n μ < 1`, a sequence satisfying the implicit Euler equations
  and a solution with `M₂`-Lipschitz derivative, the global error is at most `∏ (1 − h_k μ)⁻¹`
  times the initial error plus `∑ M₂ h_k²/2 ∏ (1 − h_j μ)⁻¹`; no Lipschitz constant of the field
  enters.
- *Strong stability preservation.* If a forward Euler step of size `τ` does not increase a convex
  function, neither does any stage of an explicit method in Shu–Osher form with coefficient
  `r ≥ 0`, for `0 ≤ h ≤ r τ`; and an `s`-stage method with coefficient `r` whose stability
  polynomial agrees with `exp` to order `p ≥ 1` has `r ≤ s + 1 − p`.
- *G-stability.* A G-stable one-leg method is contractive in its G-norm on dissipative fields, and
  a G-stable method with at least one step is A-stable.

Layer 1 is the algebraic stability of Runge–Kutta methods, Layer 2 the uniqueness of stage
vectors and the stiff error bound of the implicit Euler method, Layer 3 strong stability
preservation, Layer 4 G-stability of one-leg methods. Layers 1, 2 and 4 pass from a quadratic
form on real vectors to the same form on vectors of an inner product space by the Schur product
theorem, which Mathlib supplies, and Layer 3 is independent of the others. The
roadmap builds on OneStepMethodsForODEs (Butcher tableaux, stage equations, meshes, and the
contractivity of the implicit Euler and implicit midpoint methods, whose dissipative case Layer 1
extends to every algebraically stable method) and on LinearMultistepMethods (linear multistep
methods and their A-stability, which Layer 4 derives from G-stability).

## Conventions

- `F` is a real inner product space with inner product `⟪u, v⟫_ℝ`; `ℂ` is a real inner product
  space with `⟪u, v⟫_ℝ = Re (conj u · v)`. A field is `f : ℝ → F → F`, time first.
- A Butcher tableau `T` with `s` stages, its stage equations `T.IsStage f t y h k`, and the mesh
  nodes `meshNode t₀ h n` are those of OneStepMethodsForODEs 2.1 and 1.1, copied verbatim. A step
  from `y` with stage vector `k` is `y + h • ∑ i, b i • k i`.
- A linear multistep method `m` with `k` steps, its polynomials `ρ`, `σ`, its region of absolute
  stability and `m.IsAStable` are those of LinearMultistepMethods 1.1 and 5.2, copied verbatim.
- Matrices act on column vectors; `B = diag(b)`, `𝟙` is the vector of ones.
- *The Gram step.* If a real matrix `N` indexed by a finite type has
  `0 ≤ ∑ i j, N i j ξ i ξ j` for all real `ξ` (`N` need not be symmetric), then
  `0 ≤ ∑ i j, N i j ⟪u i, u j⟫_ℝ` for every family `u` in a real inner product space. The
  symmetric part `(N + Nᵀ)/2` is positive semidefinite, the Gram matrix `Matrix.gram ℝ u` is
  positive semidefinite (`Matrix.posSemidef_gram`), so is their entrywise product
  (`Matrix.PosSemidef.hadamard`, the Schur product theorem), and the sum of its entries is
  nonnegative (`Matrix.PosSemidef.dotProduct_mulVec_nonneg` at `𝟙`); since the Gram matrix is
  symmetric, that sum is `∑ i j, N i j ⟪u i, u j⟫_ℝ`. For `ℂ` as a real inner product space and
  `N` positive semidefinite this is `Re (u* N u) ≥ 0`. The routes below cite this as the Gram
  step.

## Layer 1: algebraic stability of Runge–Kutta methods

### 1.1 Algebraic stability implies contractivity

Define `T.algStabMatrix = B A + Aᵀ B − b bᵀ`, with entries `b i A i j + b j A j i − b i b j`, and
`T.IsAlgebraicallyStable` as
`0 ≤ b i` for all `i` together with `T.algStabMatrix.PosSemidef`. Prove
`norm_sub_le_of_isAlgebraicallyStable`: if `T` is algebraically stable, `f` is dissipative
(`⟪f r u − f r v, u − v⟫_ℝ ≤ 0` for all `r`, `u`, `v`), `h ≥ 0`, and `k`, `k'` are stage vectors
from `y`, `y'` at the same `t` and `h`, then

    ‖(y + h • ∑ i, b i • k i) − (y' + h • ∑ i, b i • k' i)‖ ≤ ‖y − y'‖.

Route. Put `Δy = y − y'`, `Δk i = k i − k' i`, and `ΔY i = Δy + h ∑ j, A i j Δk j`, the difference
of the stage values, so that `Δk i = f r_i Y_i − f r_i Y'_i` with `r_i = t + c i h`. Expanding
`‖Δy + h ∑ b i Δk i‖²` and replacing `⟪Δk i, Δy⟫` by `⟪Δk i, ΔY i⟫ − h ∑ j A i j ⟪Δk i, Δk j⟫`
gives the identity

    ‖Δz‖² = ‖Δy‖² + 2 h ∑ i, b i ⟪Δk i, ΔY i⟫ − h² ∑ i j, M i j ⟪Δk i, Δk j⟫.

The middle sum is `≤ 0` by dissipativity and `b ≥ 0`, and the last sum is `≥ 0` by the Gram
step, since `Matrix.PosSemidef` gives `ξᵀ M ξ ≥ 0` for real `ξ`. (Dekker 1982, Section 2,
quotes the definitions and the equivalence with BN-stability from Burrage and Butcher 1979,
Theorems 2.2 and 3.3; the identity is the computation in the proof of Dekker's Lemma 4.1. Proved
here.)

**Checks.**

- `M` for the tableaux of OneStepMethodsForODEs: `implicitEuler` `(1)`; `implicitMidpoint` and
  the two-stage Gauss tableau `0`; `trapezoid` `diag(−1/4, 1/4)`, not semidefinite. The two-stage
  Radau IIA tableau `A = (5/12, −1/12; 3/4, 1/4)`, `b = (3/4, 1/4)` has
  `M = (1/16)(1, −1; −1, 1)`, and the two-stage Lobatto IIIC tableau
  `A = (1/2, −1/2; 1/2, 1/2)`, `b = (1/2, 1/2)` has `M = (1/4)(1, −1; −1, 1)`: both are
  algebraically stable.
- An explicit tableau has `A i i = 0`, so `M i i = −(b i)²`: it is algebraically stable only for
  `b = 0`.
- The trapezoidal rule is A-stable (OneStepMethodsForODEs 5.2) but not contractive: on `F = ℝ`
  take `f r u = λ(r) u` with `λ(t) = −6` and `λ(r) = 0` for `r ≠ t`, which is dissipative, and
  `h = 1`. Then `k 1 = −6 y`, `k 2 = 0`, and the step is `y − 3y = −2y`: two steps from `y` and
  `0` differ by `2 |y|`.
- `0 ≤ h` is needed: for `implicitEuler`, `f r u = −u` and `h = −1/2` the step is `2y`.

*Needs:* OneStepMethodsForODEs 2.1 (copied definitions); Mathlib `Matrix.PosSemidef` and the
Gram step (`Matrix.posSemidef_gram`, `Matrix.PosSemidef.hadamard`,
`Matrix.PosSemidef.dotProduct_mulVec_nonneg`).

### 1.2 AN-stability

For `z : Fin s → ℂ` let `Z = diag z` and define
`T.anStabilityFunction z = 1 + ∑ i, b i z i ((1 − A Z)⁻¹ 𝟙) i`, the factor by which one step
multiplies `y` for `y' = λ(t) y` on `ℂ` when `h λ(t + c i h) = z i`. Define `T.IsANStable`: for
every `z` with `Re (z i) ≤ 0` for all `i`, `z i = z j` whenever `c i = c j`, and
`det (1 − A Z) ≠ 0`, the bound `‖T.anStabilityFunction z‖ ≤ 1` holds. Prove:

- `isANStable_of_isAlgebraicallyStable`: an algebraically stable tableau is AN-stable;
- `isAlgebraicallyStable_of_isANStable`: if the nodes `c i` are pairwise distinct, an AN-stable
  tableau is algebraically stable.

Route. First item: put `u = (1 − A Z)⁻¹ 𝟙` and `w = Z u`, so `u = 𝟙 + A w` and `K = 1 + bᵀ w`.
Then `∑ b i Re (z i) |u i|² = Re ∑ b i conj (u i) w i = Re (bᵀ w) + (1/2) w* (BA + AᵀB) w`, and

    |K|² − 1 = 2 Re (bᵀ w) + |bᵀ w|² = 2 ∑ i, b i Re (z i) |u i|² − w* M w ≤ 0,

using `b ≥ 0` and that a real positive semidefinite matrix has `w* M w ≥ 0` for complex `w`
(apply the definition to the real and imaginary parts). The condition on equal nodes is not used.
Second item: `det (1 − A Z)` is continuous in `z` and equal to `1` at `z = 0`, so it does not
vanish for small `z`. With `z = −ε e_i`, `K = 1 − ε b i u i` and `u i → 1` as `ε → 0`, so `|K| ≤ 1`
for small `ε > 0` forces `b i ≥ 0`. With `z = i ε ξ` for real `ξ`, the Neumann series gives
`K = 1 + i ε bᵀ ξ − ε² ξᵀ B A ξ + O(ε³)`, where the terms of odd order are purely imaginary, so
`|K|² = 1 − ε² ξᵀ M ξ + O(ε⁴)`, and `|K| ≤ 1` for small `ε` forces `ξᵀ M ξ ≥ 0`. Distinct nodes
make the condition on equal nodes empty, so every such `z` is admissible. (Burrage and Butcher
1979 introduced AN-stability, BN-stability and algebraic stability, as Butcher 2006, page 3,
records; proved here.)

**Checks.**

- `implicitEuler`: `K(z) = 1/(1 − z)` for `z ≠ 1`. For `z = −1/3 + (2/5) i` it is
  `75/109 + (45/218) i`, of squared modulus `225/436`.
- The identity of the first item holds exactly for the tableaux of 1.1 at
  `z = (−1/3 + (2/5) i, −2 − (1/7) i)` (its first entry for one-stage tableaux); for
  `trapezoid`, `K(−6, 0) = −2`, the factor of the third Check of 1.1.
- Distinct nodes are needed in the second item: `A = 1` (the `2 × 2` identity), `b = (2, −1)`,
  `c = (1, 1)` has `K(z, z) = 1/(1 − z)`, so it is AN-stable, and it is not algebraically stable,
  since `b 2 < 0`.
- AN-stability with all `z i` equal to `z` is the bound `‖R z‖ ≤ 1` for the stability function of
  OneStepMethodsForODEs 5.1 at the points with `det (1 − z A) ≠ 0`. It does not give A-stability
  in the sense of OneStepMethodsForODEs 5.2: `A = diag(1, −1)`, `b = (1, 0)` has
  `M = diag(1, 0)` and is algebraically stable, while `det (1 − z A)` vanishes at `z = −1`.

*Needs:* 1.1 (definitions); Mathlib `Matrix.det_one_sub_mul_comm`, `Matrix.PosSemidef`.

### 1.3 BN-stability

Define `T.IsBNStable`: for every `f : ℝ → ℂ → ℂ` that is dissipative for the real inner product
of `ℂ`, every `t`, every `h ≥ 0`, and stage vectors `k`, `k'` from `y`, `y'`, the two steps differ
by at most `‖y − y'‖`. Prove `isBNStable_iff_isAlgebraicallyStable`: if the nodes are pairwise
distinct, `T.IsBNStable ↔ T.IsAlgebraicallyStable`.

Route. Algebraic stability gives BN-stability by 1.1 with `F = ℂ`. Conversely, let `z` satisfy
the hypotheses of AN-stability and define `λ (c i) = z i`, `λ r = 0` at other points (well defined
because the nodes are distinct), and `f r u = λ r · u`, which is dissipative since
`⟪λ (u − v), u − v⟫_ℝ = Re λ · |u − v|²`. With `t = 0`, `h = 1`, `y = 1`, the vector
`k = Z (1 − A Z)⁻¹ 𝟙` solves the stage equations `k = Z (𝟙 + A k)`, because
`(1 − Z A) Z = Z (1 − A Z)` and `det (1 − Z A) = det (1 − A Z) ≠ 0`; the step is
`T.anStabilityFunction z`. With `y' = 0` the vector `k' = 0` is a stage vector, so BN-stability
gives `‖K(z)‖ ≤ 1`. Hence `T` is AN-stable, and 1.2 gives algebraic stability. (Dekker 1982,
Theorem 2.1, quoting Burrage and Butcher 1979; proved here.)

**Checks.**

- Distinct nodes are needed: the tableau of the third Check of 1.2 is BN-stable, since both stages
  solve `k = f (t + h) (y + h k)`, which for a dissipative field has at most one solution
  (OneStepMethodsForODEs 6.1), so the step is the implicit Euler step, contractive by the same
  section; it is not algebraically stable.
- `trapezoid` has distinct nodes and is not algebraically stable; the third Check of 1.1 is a
  dissipative field on `ℝ ⊂ ℂ` on which it expands.

*Needs:* 1.1, 1.2; Mathlib `Matrix.det_one_sub_mul_comm`.

### Examples

The algebraic stability matrices of the implicit Euler, implicit midpoint, two-stage Gauss,
two-stage Radau IIA and two-stage Lobatto IIIC methods, and the expanding step of the trapezoidal
rule on a nonautonomous dissipative field.

### Dependencies

Layer 1 uses the copied definitions of OneStepMethodsForODEs 2.1, OneStepMethodsForODEs 5.1, 5.2
and 6.1 in Checks, and Mathlib's `Matrix.PosSemidef`, `Matrix.posSemidef_gram`,
`Matrix.PosSemidef.hadamard`, `Matrix.PosSemidef.dotProduct_mulVec_nonneg` and
`Matrix.det_one_sub_mul_comm`.

## Layer 2: stage equations and stiff convergence

### 2.1 Uniqueness of the stage vector

Prove `isStage_unique`: let `A` be invertible, `d i > 0` for all `i`, and `α` real with

    α ∑ i, d i ξ i² ≤ ∑ i j, d i (A⁻¹) i j ξ i ξ j    for all real ξ,

let `f` have one-sided Lipschitz constant `μ` (`⟪f r u − f r v, u − v⟫_ℝ ≤ μ ‖u − v‖²`), and let
`0 ≤ h` with `h μ < α`. Then two stage vectors `k`, `k'` from the same `y`, `t` and `h` are equal.

Route. For `h = 0` both are `i ↦ f t y`. For `h > 0` let `ΔY i = h ∑ j A i j (k j − k' j)` be the
difference of the stage values, so that `k − k' = h⁻¹ A⁻¹ ΔY` (`Matrix.nonsing_inv_mul`). The
hypothesis on `α` says that the quadratic form of `D A⁻¹ − α D` is nonnegative, so by the Gram
step `∑ i j, d i (A⁻¹) i j ⟪ΔY i, ΔY j⟫ ≥ α ∑ i, d i ‖ΔY i‖²`. The one-sided
Lipschitz condition at each stage gives
`∑ i, d i ⟪ΔY i, k i − k' i⟫ ≤ μ ∑ i, d i ‖ΔY i‖²`. Together,
`(α − h μ) ∑ i, d i ‖ΔY i‖² ≤ 0`, so `ΔY = 0`, the stage values agree, and so do `k` and `k'`.
(Dekker 1982, Lemma 4.2 and the remark after it, for `μ = 0`, with the condition written as
positive definiteness of `D^(1/2) A D^(−1/2) + D^(−1/2) Aᵀ D^(1/2)`; the statement with a
one-sided Lipschitz constant is proved here.)

**Checks.**

- `implicitEuler`: `A⁻¹ = (1)`, `d = 1`, `α = 1`: uniqueness for `h μ < 1`, as in
  OneStepMethodsForODEs 6.1. `implicitMidpoint`: `α = 2`, for `h μ < 2`.
- `h μ < α` is needed: for `implicitEuler`, `f r u = μ u` with `μ > 0` and `h μ = 1`, every
  `k` is a stage vector from `y = 0`.
- Two-stage Radau IIA: `A⁻¹ = (3/2, 1/2; −9/2, 5/2)`. With `d = b = (3/4, 1/4)` the best `α` is
  `1`; with `d = (1, 1)` it is `2 − √17/2 < 0`, so the weight matters.
- Two-stage Gauss with `d = (1, 1)`: the best `α` is `0`, and the theorem gives uniqueness only
  for `μ < 0`.

*Needs:* the Gram step; Mathlib `Matrix.nonsing_inv_mul`.

### 2.2 B-convergence of the implicit Euler method

Prove `implicitEuler_error_le_of_oneSidedLipschitz`: let `y` be a solution of `y' = f(t, y)` on
`[a, b]` (`IsIntegralCurveOn y f (Icc a b)`), with `r ↦ f r (y r)` `M₂`-Lipschitz on `[a, b]`, let
`f` have one-sided Lipschitz constant `μ`, let the steps satisfy `0 ≤ h n` and `h n μ < 1` for
`n < N`, with `meshNode a h N ≤ b`, and let `Y (n + 1) = Y n + h n • f (t_(n+1)) (Y (n + 1))` for
`n < N`, where `t_n = meshNode a h n`. Then for `n ≤ N`

    ‖y (t_n) − Y n‖ ≤ (∏ k < n, (1 − h k μ)⁻¹) ‖y a − Y 0‖
                       + ∑ k < n, (M₂ h_k² / 2) ∏ k ≤ j < n, (1 − h j μ)⁻¹.

For `μ ≤ 0` the products are at most `1`, and the bound is at most
`‖y a − Y 0‖ + M₂ hmax (t_n − a) / 2` when all steps are at most `hmax`.

Route. The nodes are nondecreasing and lie in `[a, b]`. At a step from `t` to `t + h` put
`δ = y (t + h) − y t − h y'(t + h)`; the function `s ↦ y s − s y'(t + h)` has derivative of norm at
most `M₂ (t + h − s)`, so `‖δ‖ ≤ M₂ h² / 2`
(`image_norm_le_of_norm_deriv_right_le_deriv_boundary`). Since
`y'(t + h) = f (t + h) (y (t + h))`, the error `e = y (t + h) − Y (n + 1)` satisfies
`e = (y t − Y n) + δ + h (f r (y (t + h)) − f r (Y (n + 1)))` with `r = t + h`;
taking the inner product with `e` and using `real_inner_le_norm` and the
one-sided Lipschitz condition, `(1 − h μ) ‖e‖ ≤ ‖y t − Y n‖ + ‖δ‖`. Induction on `n`, with
`(1 − h_n μ)⁻¹ ∏ k ≤ j < n = ∏ k ≤ j < n + 1`, gives the bound. (OneStepMethodsForODEs 6.1 is the
case `δ = 0` of the one-step estimate. Proved here.)

**Checks.**

- The Prothero–Robinson equation `y' = λ (y − t²) + 2t` on `ℝ`, `λ ≤ 0`, has the solution `y = t²`,
  one-sided Lipschitz constant `0` and `M₂ = 2`. From `Y 0 = 0` with `h = 1/10`, ten steps give the
  error `−1/10` for `λ = 0`, equal to the bound `10 h²`, and an error of size `1.0 · 10⁻⁷` for
  `λ = −10⁶`, inside the same bound. The bound of OneStepMethodsForODEs 3.3 needs `h L < 1`, here
  `h < 10⁻⁶`.
- The same equation with `λ = 9`, one-sided constant `μ = 9`, `h = 1/10`, ten steps: the error is
  `−111111111.1` and the bound is `h² ∑ k < 10, 10^(10 − k) = 111111111.1`, an equality.
- No step exists when `h μ = 1`, `f r u = μ u` and `Y n ≠ 0`: the equation reads
  `Y (n + 1) = Y n + Y (n + 1)`. The hypothesis `h n μ < 1` excludes it.

*Needs:* OneStepMethodsForODEs 1.1 (copied `meshNode`); Mathlib `IsIntegralCurveOn`,
`image_norm_le_of_norm_deriv_right_le_deriv_boundary`, `real_inner_le_norm`.

### Examples

The implicit Euler, implicit midpoint and two-stage Radau IIA stage equations, and the
Prothero–Robinson equation with `λ = 0`, `λ = −10⁶` and `λ = 9`.

### Dependencies

Layer 2 uses the Gram step, the copied definitions of OneStepMethodsForODEs 1.1 and 2.1,
OneStepMethodsForODEs 3.3 and 6.1 in Checks, and Mathlib's `Matrix.nonsing_inv_mul`,
`IsIntegralCurveOn`, `image_norm_le_of_norm_deriv_right_le_deriv_boundary` and
`real_inner_le_norm`.

## Layer 3: strong stability preservation

### 3.1 The Shu–Osher theorem

A `ShuOsherForm s` has coefficients `α i j`, `β i j` (used for `j ≤ i < s`). For a map
`F : V → V` on a real vector space, `m.IsStages F h u Y` says `Y 0 = u` and

    Y (i + 1) = ∑ j ≤ i, (α i j • Y j + (h β i j) • F (Y j))    for i < s;

the step of the method for `u' = F u` is `Y s`. `m.IsSSPWith r` says that for `i < s` the row
`α i 0, …, α i i` sums to `1` and `0 ≤ β i j`, `r β i j ≤ α i j` for `j ≤ i`. Prove
`convex_le_of_isSSPWith`: if `φ : V → ℝ` is convex, `φ (v + τ • F v) ≤ φ v` for all `v`,
`m.IsSSPWith r` with `r ≥ 0`, `0 ≤ h ≤ r τ`, and `m.IsStages F h u Y`, then `φ (Y i) ≤ φ u` for
every `i ≤ s`.

Route. If `h = 0`, every stage is a convex combination of earlier ones (`α ≥ r β ≥ 0`, rows sum to
`1`). If `h > 0`, then `r > 0` and `τ > 0`, and
`Y (i + 1) = ∑ j ≤ i, ((α i j − r β i j) • Y j + r β i j • (Y j + (h / r) • F (Y j)))` with
nonnegative weights summing to `1`. For `θ = h / (r τ) ∈ [0, 1]`,
`v + (h / r) • F v = (1 − θ) • v + θ • (v + τ • F v)`, so convexity gives
`φ (v + (h / r) • F v) ≤ φ v`. Jensen's inequality (`ConvexOn.map_sum_le`) and strong induction on
`i` finish. (Gottlieb, Shu and Tadmor 2001, Section 2.2, (2.9) and Lemma 2.1, for a norm,
attributed to Shu and Osher; Gottlieb 2005, Theorem 2.1. Proved here for a convex function.)

**Checks.**

- Forward Euler is `s = 1`, `α 0 0 = β 0 0 = 1`, `r = 1`. For `F u = −u` on `ℝ`, `φ = |·|` and
  `τ = 2`: `|u + τ F u| = |u|`; for `h = 3 > r τ` the step is `−2u`.
- The two-stage method `Y 1 = u + h F u`, `Y 2 = u/2 + (Y 1 + h F (Y 1))/2` (Heun's method) has
  `r = 1`; the three-stage method with rows `α = (1), (3/4, 1/4), (1/3, 0, 2/3)` and
  `β = (1), (0, 1/4), (0, 0, 2/3)` has `r = 1`.
- `r ≥ 0` is needed: `s = 1`, `α 0 0 = β 0 0 = 1` satisfies `IsSSPWith (−1)`; with `F = id` on `ℝ`,
  `φ = |·|`, `τ = −1` the hypothesis on forward Euler reads `|v − v| ≤ |v|`, `h = 1 ≤ r τ`, and the
  step is `2u`.

*Needs:* Mathlib `ConvexOn.map_sum_le`.

### 3.2 The barrier on the coefficient

Prove `le_of_coeff_eq_inv_factorial`: let `m.IsSSPWith r` and let `Y` be the stages in `ℝ[X]` for
`F q = X q`, `h = 1`, `u = 1`, so that `R = Y s` is the stability polynomial: for `y' = λ y` on
`ℝ` one step multiplies `u` by `R (h λ)`. If `p ≥ 1` and the coefficient of `X^q` in `R` is
`1 / q!` for every `q ≤ p`, then `r ≤ s + 1 − p`. No sign of `r` is assumed.

Route. Each stage has degree at most its index (`Polynomial.coeff_X_mul`,
`Polynomial.natDegree_le_iff_coeff_eq_zero`), so the coefficient `1/p! ≠ 0` forces `p ≤ s`, and
the claim holds for `r ≤ 0`. For `r > 0` write `W = 1 + X / r`. By induction each stage is
`∑ j ≤ i, q_(i,j) W^j` with `q_(i,j) ≥ 0` and `∑ j q_(i,j) = 1`, since
`α i j + β i j X = (α i j − r β i j) + r β i j W`. Then the coefficient of `X^q` in
`R = ∑ j ≤ s, q_j W^j` is `∑ q_j C(j, q) / r^q` (`Polynomial.coeff_X_add_one_pow`), so the
hypotheses at `q = p − 1` and `q = p` give `∑ q_j C(j, p − 1) = r^(p−1) / (p − 1)!` and
`p ∑ q_j C(j, p) = r^p / (p − 1)!`. Since `p C(j, p) = C(j, p − 1) (j − p + 1)`
(`Nat.choose_succ_right_eq`) and `j ≤ s`, `r^p ≤ (s − p + 1) r^(p−1)`, hence `r ≤ s − p + 1`.
(Gottlieb 2005, Section 2.3, states the bound `c ≤ m − p + 1` for `m`-stage methods of order `p`
with nonnegative coefficients and gives Kraaijevanger's optimal values in Table I; Gottlieb, Shu and
Tadmor 2001, Proposition 3.1, prove the case `p = s`. The proof for linear order is given here.)

**Checks.**

- `s` forward Euler steps of size `h / s` (`α i i = 1`, `β i i = 1/s`): `r = s`,
  `R = (1 + X/s)^s`, order `1`; equality.
- The `s`-stage method with `α i i = 1`, `β i i = 1/(s − 1)` for `i < s − 1` and last row
  `α = 1/s` at `j = 0`, `(s − 1)/s` at `j = s − 1`, `β = 1/s` at `j = s − 1`: `r = s − 1`, and
  `R = 1 + X + X²/2 + X³/12` for `s = 3`; order `2`, equality.
- Heun's method and the three-stage method of 3.1: `R = 1 + X + X²/2` and
  `1 + X + X²/2 + X³/6`, `r = 1 = s + 1 − p` in both.
- `p ≥ 1` is needed: `β = 0`, `α i i = 1` gives `R = 1`, whose coefficient of `X⁰` is `1/0!`, and
  `IsSSPWith r` for every `r`.

*Needs:* 3.1 (definitions); Mathlib `Polynomial.coeff_X_mul`,
`Polynomial.natDegree_le_iff_coeff_eq_zero`, `Polynomial.coeff_X_add_one_pow`,
`Nat.choose_succ_right_eq`.

### Examples

Forward Euler, Heun's method and the three-stage third-order method in Shu–Osher form, the
`s`-fold Euler method and the `s`-stage second-order method.

### Dependencies

Layer 3 uses only Mathlib: `ConvexOn.map_sum_le`, `Polynomial.coeff_X_mul`,
`Polynomial.natDegree_le_iff_coeff_eq_zero`, `Polynomial.coeff_X_add_one_pow` and
`Nat.choose_succ_right_eq`.

## Layer 4: G-stability of one-leg methods

### 4.1 Contractivity in the G-norm

The one-leg method of `m` advances by `∑ j, α j • Y (n + j) = h • f r (∑ j, β j • Y (n + j))`,
with `r` the time at which the field is evaluated. Define `m.IsGStableWith G` for a real `k × k`
matrix `G`: `G.PosDef`, and for all real `y 0, …, y k`

    ∑ i j, G i j y (i + 1) y (j + 1) − ∑ i j, G i j y i y j ≤ 2 (∑ j, β j y j) (∑ j, α j y j).

Prove `gNorm_le_of_isGStableWith`: if `m.IsGStableWith G`, `f` is dissipative, `h ≥ 0`, and `Y`,
`Y'` satisfy the one-leg equation at index `n` with the same `r` and `h`, then, with
`e_j = Y (n + j) − Y' (n + j)`,

    ∑ i j < k, G i j ⟪e (1 + i), e (1 + j)⟫ ≤ ∑ i j < k, G i j ⟪e i, e j⟫.

Route. The scalar inequality says that a real symmetric `(k + 1) × (k + 1)` matrix `S` is positive
semidefinite; by the Gram step, `∑ S i j ⟪e i, e j⟫ ≥ 0`, which is the inequality of the
definition with products replaced by inner products. Its right side is
`2 ⟪∑ β j e j, ∑ α j e j⟫ = 2 h ⟪Δσ, f r σ − f r σ'⟫ ≤ 0`, where `σ`, `σ'` are the two arguments
of the field and `Δσ = σ − σ'`. (Süli 2022, Section 5, (96) and Definition 17 with the argument
after it, for autonomous fields, a normalisation by `σ(1)²` and the window in the reverse order;
proved here.)

**Checks.**

- The trapezoidal rule `α = (−1, 1)`, `β = (1/2, 1/2)` with `G = (1)`: the two sides of the scalar
  inequality are equal. Its one-leg method is the implicit midpoint method, and 4.1 is the
  nonexpansiveness of OneStepMethodsForODEs 6.1.
- The two-step backward differentiation formula `α = (1/2, −2, 3/2)`, `β = (0, 0, 1)` with
  `G = (1/2, −1; −1, 5/2)` (the window `(y n, y (n + 1))`): the difference of the two sides is
  `(y 0 − 2 y 1 + y 2)² / 2 ≥ 0`, and `G` has eigenvalues `3/2 ± √2 > 0`.
- The explicit Euler method `α = (−1, 1)`, `β = (1, 0)` is not G-stable: at `y = (0, 1)` the
  inequality reads `G 0 0 ≤ 0`.

*Needs:* the Gram step; LinearMultistepMethods 1.1 (copied definitions).

### 4.2 G-stability implies A-stability

Prove `isAStable_of_isGStableWith`: if `k ≥ 1` and `m.IsGStableWith G`, then `m.IsAStable`.

Route. Write `Q(y) = yᵀ S y` for the difference of the two sides, a positive semidefinite form;
viewing `ℂ` as a real inner product space, the Gram step gives `∑ S i j ⟪v i, v j⟫_ℝ ≥ 0` for
complex `v`.
At `y = e_k`, `Q = 2 α_k β_k − G (k − 1) (k − 1) ≥ 0`, so `α_k β_k > 0`
(`Matrix.PosDef.diag_pos`) and `α_k − μ β_k ≠ 0` when `Re μ < 0`. Let `Re μ < 0` and let `ζ` be a
root of `ρ − μ σ` with `|ζ| ≥ 1`; put `v j = ζ^j` and `V = (v 0, …, v (k − 1)) ≠ 0`, so that the
new window is `ζ V`. The form evaluates to
`2 Re μ |σ(ζ)|² − (|ζ|² − 1) ∑ G i j ⟪V i, V j⟫_ℝ`, with the last sum positive. If `σ(ζ) ≠ 0` or
`|ζ| > 1` it is negative, a contradiction. Otherwise `ρ(ζ) = σ(ζ) = 0` and `|ζ| = 1`, the form
vanishes at `v`, and semidefiniteness gives `S v = 0`; reading `wᵀ S v = 0` at `w = e_0, …, e_k`
gives `u 0 = 0` and `ζ u (j − 1) = u j` for `u = G V`, so `u = 0` and `V = 0`, a contradiction.
(Dahlquist proved that G-stability and A-stability are equivalent, as Butcher 2006, page 3,
records; the direction stated here is proved here.)

**Checks.**

- The two-step backward differentiation formula is G-stable (4.1), and 4.2 gives its A-stability,
  LinearMultistepMethods 5.3.
- `k ≥ 1` is needed: `k = 0`, `α = β = 0`, and the empty `G` satisfy the definition, while
  `α 0 − μ β 0 = 0` for every `μ`, so no `μ` lies in the region.
- The explicit Euler method is not A-stable (LinearMultistepMethods 5.2), in agreement with the
  last Check of 4.1.

*Needs:* 4.1 (definition), the Gram step; LinearMultistepMethods 1.1, 5.2 (copied
definitions); Mathlib `Matrix.PosDef.diag_pos`.

### Examples

The trapezoidal rule and the two-step backward differentiation formula with their matrices `G`,
and the explicit Euler method.

### Dependencies

Layer 4 uses the Gram step, the copied definitions of LinearMultistepMethods 1.1 and 5.2,
OneStepMethodsForODEs 6.1 and LinearMultistepMethods 5.3 in Checks, and Mathlib's
`Matrix.PosDef.diag_pos`.

## Scope and ownership

Owned here: the algebraic stability matrix, algebraic stability, the AN-stability function,
AN-stability and BN-stability of Runge–Kutta methods, with 1.1–1.3; the uniqueness theorem 2.1
and the error bound 2.2 of the implicit Euler method; Shu–Osher forms, their stages and their
coefficient, with 3.1 and 3.2; G-stability of one-leg methods, with 4.1 and 4.2.

Stated by other roadmaps and not restated: the convergence theory of one-step methods, with the
discrete stability theorem, the convergence theorem with the Grönwall constant and convergence of
consistent methods, Runge–Kutta methods, their stability functions, A-stability and L-stability,
and the contractivity of the implicit Euler and implicit midpoint methods (OneStepMethodsForODEs);
linear multistep methods, zero-stability, Dahlquist's equivalence theorem, the barriers and
A-stability (LinearMultistepMethods). This roadmap copies the definitions named in the
Conventions and uses those two roadmaps' theorems only in Checks.

Not treated here: the existence of stage vectors (an algebraically stable method on a dissipative
field can have none), B-convergence of general Runge–Kutta methods, stage order and order
reduction, the converse of 4.2 (A-stability implies G-stability), contractivity in norms other
than inner product norms, SSP multistep methods, implicit SSP methods, the optimal SSP
coefficients of Kraaijevanger's table beyond the bound of 3.2, and total variation diminishing
spatial discretisations, and finite difference schemes for partial differential equations with
the Lax–Richtmyer theorem.

Related formal work. The Lean development lean-NASC of B. Braams
(<https://github.com/bjbraams/lean-NASC>, commit `a2d00bb9a`) proves, with no `sorry` in these
proofs, the statement of 1.1 for its own tableaux: in `NASC/StiffAndGeometric.lean`,
`NASC.RungeKuttaTableau.norm_update_sub_le_of_algebraicStability` bounds the difference of two
steps of a method with nonnegative weights and positive semidefinite `M` on a dissipative field in
a real inner product space by the difference of the starting values, with the stage values (not
the stage derivatives `k` used here) as unknowns of its stage equations; and in
`NASC/Support/LinearAlgebra.lean`, `NASC.sum_mul_real_inner_nonneg_of_posSemidef` is the Gram
step for a positive semidefinite matrix, proved through the matrix square root. The same file
defines A-stability of a rational function and of a linear multistep method and states Ehle's
theorem on Padé approximants and the second Dahlquist barrier with `sorry`. In
`NASC/FiniteDifferences.lean`, `NASC.shuOsher_nonneg` proves that the stages of an explicit
Shu–Osher form with nonnegative coefficients and `h q i j ≤ H p i j` stay in the nonnegative
orthant of `ℝⁿ` when every forward Euler step of size in `[0, H]` does: positivity preservation,
the counterpart of 3.1 for an invariant set in place of a convex function. lean-NASC has no
AN-, BN- or G-stability, no uniqueness of stage vectors under a one-sided Lipschitz condition
(its `NASC.RungeKuttaTableau.existsUnique_stages` is the contraction argument for a Lipschitz
field), no error bound on one-sided Lipschitz fields and no barrier on the coefficient of a
Shu–Osher form.

Layer 1 is for any later work on implicit Runge–Kutta methods for dissipative or stiff problems,
Layer 2 for error bounds that do not depend on the stiffness, Layer 3 for time discretisations of
semidiscrete hyperbolic problems, and Layer 4 for nonlinear stability of multistep methods.

## Exact supplier contracts

### From Mathlib

- `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`): Hermitian and
  `0 ≤ ∑ i j, star (x i) M i j x j` for finitely supported `x`.
- `Matrix.PosDef`, `Matrix.PosDef.diag_pos` (same file): positive definite matrices have positive
  diagonal entries.
- `Matrix.gram`, `Matrix.posSemidef_gram` (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean`):
  the Gram matrix `⟪v i, v j⟫` is positive semidefinite; `Matrix.PosSemidef.hadamard`
  (`Mathlib/Analysis/Matrix/Order.lean`): the entrywise product of positive semidefinite matrices
  is positive semidefinite; `Matrix.PosSemidef.dotProduct_mulVec_nonneg`
  (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`): `0 ≤ star x ⬝ᵥ M *ᵥ x`.
- `Matrix.det_one_sub_mul_comm` (`Mathlib/LinearAlgebra/Matrix/SchurComplement.lean`):
  `det (1 − A B) = det (1 − B A)`.
- `Matrix.nonsing_inv_mul` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`):
  `A⁻¹ * A = 1` when `det A` is a unit.
- `IsIntegralCurveOn` (`Mathlib/Analysis/ODE/Basic.lean`): `HasDerivWithinAt γ (v t (γ t)) s t`
  for `t ∈ s`.
- `image_norm_le_of_norm_deriv_right_le_deriv_boundary`
  (`Mathlib/Analysis/Calculus/MeanValue.lean`): the mean value inequality against a bounding
  function.
- `real_inner_le_norm` (`Mathlib/Analysis/InnerProductSpace/Basic.lean`):
  `⟪x, y⟫_ℝ ≤ ‖x‖ ‖y‖`.
- `ConvexOn.map_sum_le` (`Mathlib/Analysis/Convex/Jensen.lean`): Jensen's inequality for
  nonnegative weights summing to `1`.
- `Polynomial.coeff_X_mul` (`Mathlib/Algebra/Polynomial/Coeff.lean`): the coefficient of
  `X^(n+1)` in `X p` is that of `X^n` in `p`; `Polynomial.natDegree_le_iff_coeff_eq_zero`
  (`Mathlib/Algebra/Polynomial/Degree/Lemmas.lean`); `Polynomial.coeff_X_add_one_pow`
  (`Mathlib/Algebra/Polynomial/Coeff.lean`): the coefficient of `X^k` in `(X + 1)^n` is
  `C(n, k)`; `Nat.choose_succ_right_eq` (`Mathlib/Data/Nat/Choose/Basic.lean`):
  `C(n, k + 1) (k + 1) = C(n, k) (n − k)`.

### From Tau Ceti

Nothing is used: the pinned Tau Ceti has no Runge–Kutta, multistep or strong stability
preserving material; its ODE files (`TauCeti/Analysis/ODE/`) concern existence of solutions.

### From TauCetiRoadmap.OneStepMethodsForODEs

- 1.1 `meshNode`, 2.1 `ButcherTableau` and `ButcherTableau.IsStage`, copied verbatim.
- In Checks only: 3.3 (the defect bound of the implicit Euler method under `h L < 1`), 5.1 and 5.2
  (stability function and A-stability), 6.1 (contractivity and uniqueness for the implicit Euler
  and implicit midpoint methods).

### From TauCetiRoadmap.LinearMultistepMethods

- 1.1 `LinearMultistepMethod`, `rho`, `sigma`; 5.2 `stabilityRegion`, `IsAStable`, copied
  verbatim.
- In Checks only: 5.2 (explicit methods are not A-stable) and 5.3 (A-stability of the two-step
  backward differentiation formula).

## References

- J. C. Butcher, *Thirty years of G-stability*, slides, 2006,
  <https://www.math.auckland.ac.nz/~butcher/CONFERENCES/JAPAN/G-stability/G-stability.pdf>,
  page 3: Burrage and Butcher (SIAM J. Numer. Anal. 16 (1979), 46–57) introduced AN-stability,
  BN-stability and algebraic stability; Dahlquist's equivalence of A-stability and G-stability.
- K. Dekker, *On the iteration error in algebraically stable Runge–Kutta methods*, Report NW
  138/82, Mathematisch Centrum, Amsterdam, 1982, <https://ir.cwi.nl/pub/6716>: Section 2
  (definitions, Theorem 2.1), Lemmas 4.1 and 4.2, Examples 4.1 and 4.2.
- S. Gottlieb, C.-W. Shu and E. Tadmor, *Strong stability-preserving high-order time
  discretization methods*, SIAM Rev. **43** (2001), 89–112,
  <https://www.cfm.brown.edu/people/sg/SSPsiamreview.pdf>: Section 2.2, (2.9), Lemma 2.1,
  Proposition 3.1.
- S. Gottlieb, *On high order strong stability preserving Runge–Kutta and multi step time
  discretizations*, J. Sci. Comput. **25** (2005), 105–128, doi:10.1007/s10915-004-4635-5,
  <https://www.cfm.brown.edu/people/sg/SSPreviewJSC.pdf>: Theorem 2.1, Section 2.3 and Table I.
- E. Süli, *Numerical solution of ordinary differential equations*, lecture notes, Mathematical
  Institute, University of Oxford, version of 2 March 2022,
  <https://people.maths.ox.ac.uk/suli/nsodes.pdf>: Section 5, Definitions 15–17, (96), and Further
  Exercises 29 and 30.
