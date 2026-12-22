# Roadmap: descent, splitting and path-following methods

**Summary.** This roadmap builds the convergence theory of the main iterative methods of
continuous optimization that go beyond plain gradient steps and local Newton theory:
- line searches: the existence of steps satisfying the Wolfe conditions, Zoutendijk's theorem and
  convergence of the gradient to zero for directions bounded away from orthogonality;
- trust-region methods: the decrease achieved by the Cauchy point and the global convergence of
  the basic trust-region algorithm, with a liminf result when every improvement is accepted and a
  limit result when acceptance needs a fixed fraction of the predicted decrease;
- quasi-Newton methods with a line search: acceptance of the unit step near a nondegenerate
  minimizer, positive definiteness along a BFGS run, global convergence of BFGS on a strongly
  convex level set, and its superlinear convergence;
- lower complexity bounds for first-order methods that move in the span of the gradients seen so
  far, for smooth convex functions in finite dimension and for strongly convex functions on ℓ²;
- monotone operators in Hilbert space: firm nonexpansiveness, Minty's theorem, resolvents and
  their identification with proximal maps;
- fixed-point and splitting iterations: Fejér monotonicity, the Krasnosel'skiĭ–Mann iteration, the
  proximal-point algorithm, forward–backward and Douglas–Rachford splitting, and the ergodic rate
  and weak convergence of the primal–dual hybrid gradient method;
- self-concordant barriers with a barrier parameter, the central path, and the short-step
  path-following method with an explicit iteration bound.

It consumes the BFGS update and the Dennis–Moré characterization of
NewtonAndQuasiNewtonMethods, the proximal map and accelerated rates of FirstOrderOptimization,
the monotonicity notions of ConvexAnalysisAndDuality and the self-concordance theory and damped
Newton method of InteriorPointMethods, and the descent lemma of SpectralSteepestDescent;
NonlinearProgrammingOptimality owns the optimality conditions that the methods target. Its
results are used by numerical methods for optimal control, inverse problems and imaging,
statistical estimation and machine learning, and by the analysis of interior-point solvers.
The material is a synthesis of Nocedal–Wright, Nesterov, Bauschke–Combettes, Chambolle–Pock and
Boumal (see [References](#references)). Headlines that restate a source result cite a theorem,
definition or equation number with its printed page; corollaries and adaptations carry a proof
route.

Suggested.lean states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the headlines without a Lean name are
targets of the same standing, stated in prose.

Suggested home: TauCeti/Analysis/Optimization/ for Layers 1–4 and 8 and
TauCeti/Analysis/MonotoneOperator/ for Layers 5–7.

## How to read the build

Layers 1 and 2 are the two globalization strategies for smooth minimization in a real Hilbert
space. Both rest on a one-step decrease estimate (Armijo with the curvature condition in 1.2, the
Cauchy decrease in 2.1) summed over the run against a lower bound of `f`. Layer 3 adds the local
theory: 3.1 is the bridge from a Dennis–Moré type condition on the directions to acceptance of the
unit step, and 3.2 applies it to BFGS. Layer 4 is independent of Layers 1–3 and gives the
matching lower bounds for first-order span methods.

Layers 5–7 are the monotone-operator side. Layer 5 builds resolvents of maximal monotone graphs,
and Layer 6 proves weak convergence of the classical splitting iterations through one engine, the
Fejér monotonicity lemma 6.1 applied to an averaged map. Layer 7 is the primal–dual hybrid
gradient method, whose rate is an inequality between saddle-function values and whose convergence
is again 6.1, in a metric twisted by `K`.

Layer 8 extends the self-concordance theory of InteriorPointMethods by the barrier parameter `ν`:
barrier calculus (8.1–8.2), the barrier inequality 8.3, minimizers and the full Newton step from
a small Newton decrement (8.4), central points and their gaps (8.5–8.6), and the short-step
method (8.7).

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Spaces.** Layers 1, 2 and 5–7 work in a real Hilbert space `E` with Mathlib's `gradient`
  (notation `∇ f`) and Hessian `fderiv ℝ (∇ f)`. BFGS runs live on `EuclideanSpace ℝ ι`, whose
  vectors are moved to `ι → ℝ` by `WithLp.toLp` and `.ofLp` so that the matrix update `bfgsUpdate`
  applies; a matrix acts on vectors by `Matrix.toEuclideanCLM`. Layer 8 works in a
  finite-dimensional normed space with the iterated `fderiv` of InteriorPointMethods.
- **Methods are predicates or maps.** Line-search and trust-region runs are predicates on
  sequences (`IsWolfeStep`, `IsTrustRegionRun`, `IsBFGSRun`), and their theorems quantify over
  every sequence satisfying them; PDHG and path following are iterates of explicit step maps
  (`pdhgSeq`, `pathFollowingSeq`). A first-order method in Layer 4 is any sequence satisfying
  `IsSpanFirstOrder`, so the lower bounds hold for every span method at once.
- **Weak convergence** is `WeakTendsto x z`: convergence of `toWeakSpace ℝ E ∘ x` to
  `toWeakSpace ℝ E z` in Mathlib's weak topology `WeakSpace ℝ E`. In a Hilbert space this is the
  convergence of every pairing ⟨y, xₙ⟩ (Riesz). Strong convergence of the splitting iterations is
  not claimed and fails in infinite dimension.
- **Monotone operators are graphs** `Γ : Set (E × E)`; monotonicity is `IsMonotoneSet (innerₗ E)`
  and maximality is Mathlib's `Maximal`. The zeros of `Γ` are the `z` with (z, 0) ∈ Γ.
- **Extended values.** Proper convex functions take values in `EReal` with the
  `ClosedProperConvex` convention of FirstOrderOptimization; conjugates are Tau Ceti's
  `fenchelConjugate`. Every `EReal` statement is an upper bound written with `+`, and the PDHG
  gap is stated only for `x ∈ dom g` and `y ∈ dom f⋆`.
- **Rates.** Superlinear convergence is ‖x (k + 1) - x⋆‖ / ‖x k - x⋆‖ → 0. A divergent series of
  nonnegative terms is `¬ Summable`. A liminf of zero is `∃ᶠ k in atTop, ‖∇ f (x k)‖ < ε` for
  every `ε > 0`.
- **Junk values.** `x / 0 = 0`; `ContinuousLinearMap.inverse` is `0` off invertible maps; `√` is
  `0` on negative reals; `resolvent` and `prox` return their argument where no unique point exists.
  The Cauchy bound has an explicit case for `B = 0` rather than ‖g‖ / 0 = 0. Every theorem
  carries the hypothesis that keeps it off these values: a nonvanishing gradient for runs that
  stop at stationary points, `c ≠ 0` for path following, and `0 ≤ ν` where a barrier parameter is
  added or square-rooted.

## Layer 1: line searches

### 1.1 Wolfe steps

`IsWolfeStep f c₁ c₂ x p α` says `α > 0`, sufficient decrease f(x + αp) ≤ f(x) + c₁α⟨∇f(x), p⟩
and the curvature condition c₂⟨∇f(x), p⟩ ≤ ⟨∇f(x + αp), p⟩ (Nocedal–Wright (3.6), p. 34);
`IsStrongWolfeStep` replaces the curvature condition by the two-sided bound (3.7), p. 34.

- **Strong Wolfe steps exist** (`exists_Ioo_isStrongWolfeStep`): for `f` of class C¹, a descent
  direction `p`, `f` bounded below on the ray and 0 < c₁ < c₂ < 1, some open interval of steps
  satisfies the strong Wolfe conditions. Nocedal–Wright, Lemma 3.1, p. 35.
- **Strong Wolfe implies Wolfe** (`IsStrongWolfeStep.isWolfeStep`), along a descent direction;
  proved in Suggested.lean.

*Needs:* Mathlib `gradient`, the intermediate and mean value theorems on the ray.

**Checks.**
- For f(x) = x² at x = 1, p = −1, c₁ = 0.1, c₂ = 0.9 the strong Wolfe steps are exactly
  [0.1, 1.8]: sufficient decrease gives α ≤ 1.8 and the curvature bound gives |1 − α| ≤ 0.9.
- (negative control) For p = +1 at the same point sufficient decrease reads
  (1 + α)² ≤ 1 + 2c₁α, that is α ≤ 2c₁ − 2, so no step satisfies it for any c₁ ≤ 1, in
  particular for every c₁ in the range 0 < c₁ < 1 of the headline: the descent hypothesis cannot
  be dropped.

### 1.2 Zoutendijk's theorem

- **Zoutendijk** (`summable_zoutendijk`): if 0 < c₁, c₂ < 1, `f` is bounded below, `f` is
  differentiable with `∇ f` Lipschitz on an open set containing the initial sublevel set, every
  `p k` is a descent direction and every step is a Wolfe step, then
  ∑ ⟨∇f(xₖ), pₖ⟩² / ‖pₖ‖² < ∞. Nocedal–Wright, Theorem 3.2, p. 38; the proof gives the
  one-step decrease f(xₖ₊₁) ≤ f(xₖ) - c₁(1 - c₂)/L · ⟨∇f(xₖ), pₖ⟩²/‖pₖ‖², and the iterates
  stay in the sublevel set by sufficient decrease. The source's c₁ < c₂ is needed only for the
  existence of Wolfe steps (1.1), not by the proof, and is not a hypothesis.
- **Angle condition** (`tendsto_gradient_of_angle`): under the same hypotheses, if
  δ‖∇f(xₖ)‖‖pₖ‖ ≤ −⟨∇f(xₖ), pₖ⟩ with `δ > 0`, then ∇f(xₖ) → 0. Nocedal–Wright
  (3.17)–(3.18), p. 39. Route: the summand of 1.2 is at least δ²‖∇f(xₖ)‖².
- **Quasi-Newton directions** (`div_opNorm_mul_le_neg_inner`): if B p = −g and
  m‖v‖² ≤ ⟨Bv, v⟩ with `m ≥ 0`, then (m/‖B‖)‖g‖‖p‖ ≤ −⟨g, p⟩. With m = ‖B⁻¹‖⁻¹ this is the
  angle bound cos θ ≥ 1/M of Nocedal–Wright (3.19), p. 40, for ‖B‖‖B⁻¹‖ ≤ M.

*Needs:* 1.1; Mathlib `LipschitzOnWith` and Cauchy–Schwarz.

**Checks.**
- On f(x) = ½xᵀAx with A = diag(1, 10), steepest descent with exact line search from (10, 1) has
  cos θₖ = 1, and ‖∇f(xₖ)‖ falls by the factor (κ − 1)/(κ + 1) = 9/11 = 0.8182 per step.
- (negative control) For f = ½‖x‖² on ℝ² from (1, 0), with R the rotation by π/2, the descent
  directions pₖ = −∇f(xₖ) + (k + 1)R∇f(xₖ) and the exact steps αₖ = 1/(1 + (k + 1)²), which
  are Wolfe steps for c₁ ≤ 1/2 and every c₂ ∈ (0, 1), satisfy the hypotheses of
  `summable_zoutendijk`; cos θₖ = 1/√(1 + (k + 1)²) → 0 and ‖∇f(xₖ)‖ decreases to 0.5216.
  The angle hypothesis of `tendsto_gradient_of_angle` is what turns summability into
  convergence.
- (negative control) `m ≥ 0` is needed in `div_opNorm_mul_le_neg_inner`: for B = diag(2, −1),
  m = −1 and p = (0, 1) the left side is −0.5 and the right side is −1.

## Layer 2: trust regions

### 2.1 The Cauchy point

trModel g B p = ⟨g, p⟩ + ⟨p, Bp⟩/2 is the model (4.2) without its constant term;
`cauchyPoint g B Δ` is the minimizer of the model along −g within radius Δ (Nocedal–Wright
(4.11)–(4.12), p. 72), and `cauchyBound g B Δ` is ‖g‖/2 · min(Δ, ‖g‖/‖B‖), read as ‖g‖Δ/2 at B = 0.
No symmetry of `B` is needed.

- **Cauchy decrease** (`trModel_cauchyPoint_le`): for Δ > 0 the Cauchy point lies in the trust
  region and trModel g B (cauchyPoint g B Δ) ≤ −cauchyBound g B Δ. Nocedal–Wright, Lemma 4.3,
  p. 78; Boumal, Lemma 6.15, p. 130, states the same step with the constant 1/2 in a Riemannian
  setting.
- **Exact minimizers** (`trModel_le_of_isMinOn`): a minimizer of the model over the closed ball
  satisfies (4.20) with `c₁ = 1`; proved in Suggested.lean from the Cauchy decrease.

*Needs:* minimization of a one-variable quadratic on an interval; Cauchy–Schwarz and the
operator norm.

**Checks.**
- Indefinite B: for g = (1, 0), B = diag(−1, 2) and Δ = 1, ⟨g, Bg⟩ = −1 ≤ 0, the Cauchy point is
  (−1, 0) on the boundary, the model value is −1.5 and the bound is ½ · min(1, ½) = 0.25.
- Equality: in dimension one with g = 1, B = 1 and Δ = 2 the step fraction is ½, the Cauchy point
  is −1, and the model value −0.5 equals −cauchyBound = −½ · min(2, 1).
- B = 0: for g = (3, 4) and Δ = 1 the Cauchy point is −(0.6, 0.8), the model value is −5 and the
  bound is ‖g‖Δ/2 = 2.5.
- At g = 0 the Cauchy point is 0 and both sides vanish.
- (negative control) Without the case split, Lean's ‖g‖/0 = 0 would make the bound 0 at B = 0, and
  (4.20) would then admit the zero step, which makes no progress.

### 2.2 Global convergence

`trRatio` is the ratio (4.4), p. 68, of actual to predicted reduction, and
`IsTrustRegionRun` is a run of Nocedal–Wright, Algorithm 4.1, p. 69, with threshold η, radius
bound Δmax, steps ‖pₖ‖ ≤ γΔₖ and model decrease at least c₁ · `cauchyBound` (4.20), p. 77.

- **η = 0** (`IsTrustRegionRun.frequently_norm_gradient_lt`): with c₁ > 0, ‖Bₖ‖ ≤ β, f bounded
  below on the initial sublevel set S, ∇f Lipschitz and f differentiable on the R₀-thickening of
  S, and no gradient zero along the run, liminf ‖∇f(xₖ)‖ = 0. Nocedal–Wright, Theorem 4.5, p. 80.
- **0 < η < 1/4** (`IsTrustRegionRun.tendsto_norm_gradient`): under the same hypotheses
  ∇f(xₖ) → 0. Nocedal–Wright, Theorem 4.6, p. 82.

The source's γ ≥ 1 and c₁ ≤ 1 serve only to give Δ̄ ≤ ε/β in the proof of Theorem 4.5 (p. 81),
and putting ε/β into the minimum that defines Δ̄ removes both; a run with γ ≤ 0 cannot meet
(4.20).

*Needs:* 2.1; the descent lemma of
[SpectralSteepestDescent](../SpectralSteepestDescent/README.md) §5.1, applied to f and to −f on
the segments [xₖ, xₖ + pₖ] inside the R₀-thickening, for the two-sided Taylor bound
|f(xₖ + pₖ) − f(xₖ) − ⟪∇f(xₖ), pₖ⟫| ≤ (K/2)‖pₖ‖²; `Metric.thickening`.

**Checks.**
- For f(x) = x²/2 on ℝ with Bₖ = 2, Cauchy steps, η = 0.1, c₁ = γ = 1, Δ₀ = 1, Δmax = 10 and
  x₀ = 1: while |xₖ| ≤ 2Δₖ the Cauchy step is pₖ = −xₖ/2, with predicted reduction xₖ²/4, actual
  reduction 3xₖ²/8 and ratio 3/2; since ‖pₖ‖ < Δₖ the radius stays 1, every step is accepted, and
  xₖ = ∇f(xₖ) = 2⁻ᵏ → 0.
- (negative control) For f(x) = −x on ℝ, which is unbounded below, with Bₖ = 0, every Cauchy
  step is accepted with ratio 1 and ‖∇f(xₖ)‖ = 1 for every k: the lower bound on f is needed.

## Layer 3: quasi-Newton methods with a line search

### 3.1 The unit step

- **Unit step and superlinear rate** (`eventually_isWolfeStep_one_and_superlinear`): in finite
  dimension, for f of class C², xₖ₊₁ = xₖ + αₖ pₖ with pₖ ≠ 0, xₖ → x⋆, ∇f(x⋆) = 0,
  positive definite Hessian at x⋆ and ‖∇f(xₖ) + ∇²f(xₖ)pₖ‖/‖pₖ‖ → 0 (3.35), the unit step is
  eventually a Wolfe step for any c₁ < 1/2 and c₂ > 0; and if αₖ = 1 eventually, the convergence
  is superlinear. Nocedal–Wright, Theorem 3.6, p. 46, printed with c₁ ≤ 1/2; at c₁ = 1/2 part (i)
  fails (Checks), so the statement uses c₁ < 1/2.

The Wolfe property of the actual steps is not a hypothesis: part (i) concerns the unit step only,
and part (ii) assumes αₖ = 1.

*Needs:* 1.1; Mathlib `ContDiff` and Taylor's theorem of order 2 in finite dimension.

**Checks.**
- For f(x) = x²/2 + x³ and the Newton direction p = −f′(x)/f″(x), sufficient decrease at α = 1
  with c₁ = 1/2 fails for every x < 0 near 0: the excess f(x + p) − f(x) − ½f′(x)p is 5.36·10⁻³
  at x = −0.1, 1.10·10⁻⁶ at x = −0.01 and 1.0·10⁻¹² at x = −10⁻⁴. A sequence xₖ → 0⁻ with
  these directions satisfies every other hypothesis, so c₁ = 1/2 falsifies part (i).
- The same function refutes the printed c₁ ≤ 1/2 under the source's own hypotheses: from
  x₀ = −0.01 the steps αₖ = 1/2 along the Newton direction are Wolfe steps for c₁ = 1/2 and
  c₂ = 0.9 (x₁ = −0.00484), the iterates stay negative and tend to 0, and the unit step is never
  admissible.
- At c₁ = 0.49 the unit step is accepted at x = −10⁻³ and x = −10⁻⁴, as part (i) predicts.

### 3.2 BFGS runs

bfgsDirection B g = −B⁻¹g, and `IsBFGSRun f c₁ c₂ x B α` is a run of Nocedal–Wright,
Algorithm 6.1, p. 140: B₀ positive definite, Wolfe steps along `bfgsDirection`, and the update
`bfgsUpdate` along sₖ = xₖ₊₁ − xₖ and yₖ = ∇f(xₖ₊₁) − ∇f(xₖ).

- **The run is well defined** (`IsBFGSRun.posDef`): for c₂ < 1 and no gradient zero along the
  run, every Bₖ is positive definite and sₖᵀyₖ > 0. Route: the direction is a descent
  direction, the curvature condition gives yₖᵀsₖ ≥ (c₂ − 1)αₖ∇f(xₖ)ᵀpₖ > 0, and
  NewtonAndQuasiNewtonMethods 3.2 gives positive definiteness of the update (Nocedal–Wright
  (6.8), p. 138).
- **Global convergence** (`IsBFGSRun.tendsto_isMin`): for c₁ > 0, c₂ < 1, f of class C², a
  convex initial sublevel set on which m‖z‖² ≤ ⟨∇²f(y)z, z⟩ ≤ M‖z‖² with m > 0 (Assumption 6.1,
  p. 153), the iterates converge to the global minimizer of f. Nocedal–Wright, Theorem 6.5,
  p. 154.
- **Superlinear convergence** (`IsBFGSRun.superlinear`): if xₖ → x⋆ with ∇f(x⋆) = 0, positive
  definite Hessian at x⋆ that is Lipschitz at x⋆ (Assumption 6.2, p. 156), and
  ∑‖xₖ − x⋆‖ < ∞ (6.52), p. 156, then the Dennis–Moré condition
  ‖(Bₖ − ∇²f(x⋆))sₖ‖/‖sₖ‖ → 0 holds, the unit step is eventually a Wolfe step for c₁ < 1/2 and
  0 < c₂ < 1, and if αₖ = 1 eventually the convergence is superlinear. Nocedal–Wright,
  Theorem 6.6, p. 158; the Dennis–Moré condition is the last display of its proof, p. 160, and
  the unit step follows by 3.1. The Dennis–Moré characterization itself is
  NewtonAndQuasiNewtonMethods 4.1 and is not restated.

The hypothesis ∇f(x⋆) = 0 with a positive definite Hessian is implicit in the source, whose proof
uses the square root of ∇²f(x⋆).

*Needs:* 1.1, 3.1; NewtonAndQuasiNewtonMethods §§3.1–3.2, §4.1; Mathlib `Matrix.PosDef`,
`Matrix.toEuclideanCLM`.

**Checks.**
- Let f(x) = ½xᵀAx − bᵀx + ∑ log cosh xᵢ on ℝ⁴, with A tridiagonal (2 on the diagonal, −1 beside
  it) and b = (1, 1, 1, 1); its minimizer is x⋆ = (0.6758, 0.9404, 0.9404, 0.6758). BFGS from
  x₀ = (3, 3, 3, 3) and B₀ = I, taking at each step the first of α = 1, ½, ¼, … that is a Wolfe step
  for c₁ = 10⁻⁴ and c₂ = 0.9, keeps Bₖ positive definite and sₖᵀyₖ > 0, takes α₀ = ½ and then unit
  steps, and reaches ‖∇f‖ < 10⁻⁸ after 9 steps; the ratios ‖xₖ₊₁ − x⋆‖/‖xₖ − x⋆‖ of the last
  four steps are 0.168, 0.0285, 0.0511, 0.00224.
- (negative control) Without the curvature condition, a step with yₖᵀsₖ < 0 (a backtracking
  step on a nonconvex f) gives an indefinite update by NewtonAndQuasiNewtonMethods 3.2, so c₂ < 1
  with the curvature condition is what keeps the run defined.

## Layer 4: lower complexity bounds

### 4.1 The chain quadratic and the span lemma

`IsSpanFirstOrder f x` says that xₖ − x₀ lies in the span of ∇f(x₀), …, ∇f(xₖ₋₁)
(Nesterov, Assumption 2.1.4, p. 69). `chainQuadratic n k L` is Nesterov's function
L/4 · (½(x₀² + (x₀ − x₁)² + … + (xₖ₋₂ − xₖ₋₁)² + xₖ₋₁²) − x₀) with coordinates read by
`chainCoord`, and `chainMinimizer n k` has coordinates 1 − (i + 1)/(k + 1) for i < k and 0 after.

- **The chain quadratic** (`chainQuadratic_spec`): for 1 ≤ k ≤ n it is smooth and convex with
  L-Lipschitz gradient, `chainMinimizer n k` minimizes it with value L/8(−1 + 1/(k + 1)), and
  ‖`chainMinimizer n k`‖² ≤ (k + 1)/3. Nesterov, §2.1.2, pp. 69–70.
- **The span lemma** (`chainCoord_eq_zero_of_isSpanFirstOrder`): a span method started at 0 on any
  chain quadratic has xₖ supported in the first k coordinates. Nesterov, Lemma 2.1.5, p. 71.

*Needs:* Mathlib `Submodule.span`, `EuclideanSpace`, and the gradient of a quadratic form.

**Checks.**
- For L = 2 and (n, k) = (5, 1), (5, 2), (7, 3), (9, 4) the gradient vanishes at the minimizer to
  10⁻¹⁶, the values are −0.125, −0.1667, −0.1875, −0.2 = L/8(−1 + 1/(k + 1)), the squared norms
  0.25, 0.556, 0.875, 1.2 are below (k + 1)/3, and the largest Hessian eigenvalue is below L.
- ‖`chainMinimizer n k`‖² = k(2k + 1)/(6(k + 1)), which is at most (k + 1)/3.

### 4.2 The lower bounds

Both bounds prescribe the distance R = ‖x₀ − x⋆‖ > 0 between the start and the minimizer;
without it a function minimized at x₀ would satisfy them with both sides 0 (Checks).

- **Smooth convex functions** (`exists_lowerBound_smoothConvex`): for 2k + 1 ≤ n, every x₀ and
  every R > 0 there are a smooth convex f on `EuclideanSpace ℝ (Fin n)` with L-Lipschitz gradient
  and a minimizer x⋆ with ‖x₀ − x⋆‖ = R such that every span method from x₀ satisfies
  f(xₖ) − f(x⋆) ≥ 3LR²/(32(k + 1)²) and ‖xₖ − x⋆‖² ≥ R²/8. Nesterov, Theorem 2.1.7, p. 71, with
  the witness s²f₂ₖ₊₁((· − x₀)/s) for the s > 0 that puts its minimizer at distance R; the
  rescaling keeps convexity, the Lipschitz constant of the gradient and both sides of each bound
  up to the common factor s². The source's k ≥ 1 is not needed: at k = 0 the witness f₁ gives the
  bound (Checks). The quantifiers are ∀k ∃f.
- **Strongly convex functions on ℓ²** (`exists_lowerBound_strongConvex`): for 0 < μ ≤ L, every
  x₀ ∈ ℓ² and every R > 0 there are a smooth μ-strongly convex f with L-Lipschitz gradient and a
  minimizer x⋆ with ‖x₀ − x⋆‖ = R such that every span method from x₀ satisfies, for every k and
  q = (√(L/μ) − 1)/(√(L/μ) + 1), ‖xₖ − x⋆‖² ≥ q²ᵏR² and f(xₖ) − f(x⋆) ≥ μ/2 · q²ᵏR². Nesterov,
  Theorem 2.1.13, p. 79, stated there for L/μ > 1, with the same rescaling; at L = μ, q = 0 and
  f = μ/2 · ‖· − x⋆‖² with any x⋆ at distance R is a witness (at k = 0 both bounds are equalities,
  after it they are 0). The quantifiers are ∃f ∀k, and the space is `lp (fun _ : ℕ => ℝ) 2`.
- **Optimality of accelerated methods**, stated in prose: the constant-momentum accelerated rate
  (1 − 1/√κ)ᵏ of FirstOrderOptimization 4.3, at g = 0, matches the second bound up to the
  constant in the exponent, and the 1/k² rate of FirstOrderOptimization 4.2 matches the first up
  to a constant factor. Chambolle–Pock, Theorem 4.4, p. 187, restates the function-value part of
  the second bound; their Theorem 4.3, p. 187, is a bound of the same order as the first, for
  k < n, with another constant and no distance part.

*Needs:* 4.1 for the first bound and its ℓ² analogue for the second; FirstOrderOptimization
§§4.2–4.3 for the prose statement only.

**Checks.**
- With L = 1, n = 2k + 1 and x₀ = 0, the best span point for k = 0, …, 5 has gaps 0.0625, 0.03125,
  0.0208, 0.0156, 0.0125, 0.0104 against the bounds 0.0234, 0.0205, 0.0159, 0.0128, 0.0107,
  0.0092, and squared distances 0.25, 0.375, 0.528, 0.688, 0.85, 1.01 against 0.031, 0.109,
  0.191, 0.273, 0.356, 0.439.
- The ℓ² witness truncated to 400 coordinates with μ = 1 has minimizer coordinates q, q², q³, …:
  1/3, 1/9, 1/27, 1/81 for L = 4 and 2/3, 4/9, 8/27, 16/81 for L = 25, and Hessian norm at most L.
- (negative control) Without the prescribed distance both statements are empty: f = 0 with
  x⋆ = x₀ satisfies the inequalities of the first with both sides 0, and f = μ/2 · ‖· − x₀‖² with
  x⋆ = x₀ those of the second.
- (negative control) Conjugate gradients is a span method and reaches the minimizer of a
  quadratic on ℝⁿ within n steps (Chambolle–Pock, p. 187), so no quadratic witness serves for
  k ≥ n; the witness f₂ₖ₊₁ uses 2k + 1 coordinates.

## Layer 5: monotone operators and resolvents

### 5.1 Firm nonexpansiveness

`FirmlyNonexpansiveOn T D` is ‖Tx − Ty‖² + ‖(x − Tx) − (y − Ty)‖² ≤ ‖x − y‖² on D
(Bauschke–Combettes, Definition 4.1(i), p. 69).

- **Characterizations** (`firmlyNonexpansiveOn_tfae`): T is firmly nonexpansive on D iff Id − T is,
  iff 2T − Id is nonexpansive on D, iff ‖Tx − Ty‖² ≤ ⟨x − y, Tx − Ty⟩, iff
  0 ≤ ⟨Tx − Ty, (Id − T)x − (Id − T)y⟩. Bauschke–Combettes, Proposition 4.4(i)–(v), p. 70.

*Needs:* the polarization identities of a real inner product space.

**Checks.**
- The rotation by π/2 in ℝ² is nonexpansive but not firmly nonexpansive: ⟨x − y, R(x − y)⟩ = 0
  while ‖R(x − y)‖² > 0.
- The projection onto a closed convex set is firmly nonexpansive (FirstOrderOptimization 3.1),
  and so is ½(Id + R) for the rotation R.

### 5.2 Minty's theorem and resolvents

`resolvent Γ γ z`, written J(γΓ)z, is the unique x with (x, γ⁻¹(z − x)) ∈ Γ when there is one,
and z otherwise (Bauschke–Combettes, Proposition 23.2(ii), p. 393).

- **Resolvent membership** (`resolvent_mem`): where the defining point is unique, the resolvent is
  that point; proved in Suggested.lean.
- **Minty** (`maximal_isMonotoneSet_iff`): a monotone graph is maximal iff for every z some x has
  (x, z − x) ∈ Γ, that is ran(Id + Γ) = E. Bauschke–Combettes, Theorem 21.1, p. 369.
- **Resolvents of maximal monotone graphs** (`resolvent_spec`): for γ > 0 the defining point
  exists and is unique for every z, and the resolvent is firmly nonexpansive on E.
  Bauschke–Combettes, Corollary 23.11(i), p. 396. Route: Minty applied to γΓ for existence, and
  monotonicity with 5.1 for uniqueness and firmness.
- **Every firmly nonexpansive map is a resolvent** (`maximal_graph_resolvent_eq`): for T firmly
  nonexpansive on E the graph {(Tz, z − Tz) | z ∈ E} is maximal monotone with resolvent T at
  γ = 1.
  Bauschke–Combettes, Proposition 23.8 and Corollary 23.9, pp. 395–396.
- **Proximal maps are resolvents** (`resolvent_subdifferential_eq_prox`): for g closed proper
  convex and η > 0 the resolvent of the subdifferential graph is `prox g η`.
  Bauschke–Combettes, Example 23.3, p. 394. Route: existence and uniqueness of the proximal point
  and its subdifferential characterization, FirstOrderOptimization 3.2.

*Needs:* 5.1; ConvexAnalysisAndDuality §4.4; FirstOrderOptimization §3.2; Tau Ceti
`subdifferential`; Mathlib `Maximal`.

**Checks.**
- For the rotation graph {(x, Rx)} in ℝ² the resolvent is (I + γR)⁻¹, and Minty holds because
  I + γR is invertible; the graph is maximal monotone but not a subdifferential, since R is not
  symmetric.
- For Γ = {(x, x)} the resolvent is z/(1 + γ), and for the subdifferential of |x| it is soft
  thresholding at γ.
- (negative control) For the monotone graph {(0, 0)} the range of Id + Γ is {0}, so the graph is
  not maximal and its resolvent returns z off 0.

## Layer 6: fixed-point and splitting iterations

### 6.1 Fejér monotonicity

- **Fejér monotone sequences** (`exists_weakTendsto_of_fejer`): a sequence Fejér monotone with
  respect to a nonempty C whose weak sequential cluster points all lie in C converges weakly to a
  point of C. Bauschke–Combettes, Theorem 5.5, p. 92, via Lemma 2.47, p. 38.

*Needs:* Mathlib `WeakSpace`, `toWeakSpace`, and the weak sequential compactness of bounded
sets in a Hilbert space.

**Checks.**
- An orthonormal sequence in ℓ² is Fejér monotone with respect to {0} and converges weakly but not
  strongly (Bauschke–Combettes, Example 5.6, p. 92).
- (negative control) For C empty Fejér monotonicity is vacuous and xₙ = n·e₁ has no weak cluster
  point, so the nonemptiness of C cannot be dropped.

### 6.2 Iterations

- **Krasnosel'skiĭ–Mann** (`krasnoselskiiMann`): for T nonexpansive from a closed convex D to
  itself with a fixed point, θₙ ∈ [0, 1] with ∑θₙ(1 − θₙ) = ∞ and x₀ ∈ D, the iteration
  xₙ₊₁ = xₙ + θₙ(Txₙ − xₙ) is Fejér monotone with respect to the fixed points,
  Txₙ − xₙ → 0, and xₙ converges weakly to a fixed point. Bauschke–Combettes, Theorem 5.15,
  pp. 96–97.
- **Proximal point** (`proximalPoint_weakTendsto`): for Γ maximal monotone with a zero and
  γₙ > 0 with ∑γₙ² = ∞, the iteration xₙ₊₁ = J(γₙΓ)xₙ converges weakly to a zero.
  Bauschke–Combettes, Theorem 23.41(i), p. 406.
- **Forward–backward** (`forwardBackward_weakTendsto`): for Γ maximal monotone, C β-cocoercive,
  0 < γ < 2β, δ = 2 − γ/(2β), θₙ ∈ [0, δ] with ∑θₙ(δ − θₙ) = ∞ and a zero of Γ + C, the
  iteration xₙ₊₁ = xₙ + θₙ(J(γΓ)(xₙ − γCxₙ) − xₙ) converges weakly to a zero of Γ + C,
  and Cxₙ → Cz for every zero z. Bauschke–Combettes, Theorem 26.14(i)–(ii), p. 478. This is the
  operator form; the function-value rate of proximal gradient descent is FirstOrderOptimization
  3.4.
- **Douglas–Rachford** (`douglasRachford_weakTendsto`): for A, B maximal monotone with a zero of
  A + B, γ > 0 and θₙ ∈ [0, 2] with ∑θₙ(2 − θₙ) = ∞, the sequence
  yₙ₊₁ = yₙ + θₙ(J(γA)(2J(γB)yₙ − yₙ) − J(γB)yₙ) converges weakly to some ȳ,
  J(γB)ȳ is a zero of A + B, the shadows J(γB)yₙ and J(γA)(2J(γB)yₙ − yₙ) approach each
  other, and J(γB)yₙ converges weakly to J(γB)ȳ. Bauschke–Combettes, Theorem 26.11(i)–(iii),
  p. 473.

*Needs:* 5.1, 5.2, 6.1.

**Checks.**
- For the rotation R of ℝ² by π/2 (fixed point 0) the Picard iteration θₙ = 1 keeps ‖xₙ‖ = 1,
  while θₙ = 1/2 gives ‖xₙ‖ = (1/√2)ⁿ → 0: the divergence hypothesis excludes
  θₙ = 1, and it is needed.
- The proximal-point iteration on the rotation graph with γ = 1 is xₙ₊₁ = (I + R)⁻¹xₙ, and
  (I + R)⁻¹ is 1/√2 times a rotation, so ‖xₙ‖ = (1/√2)ⁿ‖x₀‖ → 0; for Γ the subdifferential graph of
  g it is proximal minimization, by 5.2.
- In one dimension, forward–backward with A the normal cone of [1, ∞), C = Id, γ = 1.5 and θ = 1
  from x₀ = 5 converges to the zero 1. Douglas–Rachford for the same pair with γ = 1 and θ = 1 from
  y₀ = 4 has yₙ → 2 = ȳ and shadows J(γB)yₙ = yₙ/2 → 1 = J(γB)ȳ.

## Layer 7: the primal–dual hybrid gradient method

saddleLagrangian K f g x y = ⟨y, Kx⟩ + g(x) − f⋆(y) (Chambolle–Pock (3.12), p. 178) with
f⋆ = `fenchelConjugate (innerₗ Y) f`; `IsSaddlePoint` is the saddle-point property; `pdhgStep` is
x⁺ = prox(τg)(x − τK*y), y⁺ = prox(σf⋆)(y + σK(2x⁺ − x)) (Algorithm 6, p. 212), where prox(ηh)
is `prox h η`, and `pdhgSeq` is its iterates.

- **Ergodic gap** (`pdhg_gap_le`): for f and g closed proper convex, τ, σ > 0 with τσ‖K‖² ≤ 1,
  k ≥ 1, x ∈ dom g and y ∈ dom f⋆, the averages X̄ₖ, Ȳₖ of the iterates 1, …, k satisfy
  L(X̄ₖ, y) ≤ L(x, Ȳₖ) + (‖x − x⁰‖²/τ + ‖y − y⁰‖²/σ)/k. Chambolle–Pock, Theorem 5.1, (5.10),
  pp. 213–214, with h = 0, so that (5.9) reads τσ‖K‖² ≤ 1.
- **Weak convergence** (`pdhg_weakTendsto`): if moreover τσ‖K‖² < 1 and a saddle point exists,
  the iterates converge weakly to a saddle point. Chambolle–Pock, Theorem 5.1, last sentence,
  p. 214. Route: PDHG is the proximal-point algorithm for the monotone operator (3.15) in the
  form (5.5), p. 212, with the metric M of (5.7), p. 213, which is positive definite for
  τσ‖K‖² < 1; then 6.1. (The journal numbers Algorithm 7 as (5.6) and M as (5.7); the authors'
  preprint on HAL numbers M as (5.6) and the three-term problem as (5.7).)

*Needs:* 5.2, 6.1; FirstOrderOptimization §3.2; ConvexAnalysisAndDuality §4.4; Tau Ceti
`fenchelConjugate`; Mathlib `ContinuousLinearMap.adjoint`.

**Checks.**
- In one dimension let f(u) = u²/2, g(x) = (x − 1)²/2, K = 2, τ = 0.2 and σ = 1.25 (so
  τσ‖K‖² = 1). Then f⋆(y) = y²/2, the step is x⁺ = (x − 0.4y + 0.2)/1.2 and
  y⁺ = (y + 2.5(2x⁺ − x))/2.25, and L(x, y) = 2xy + (x − 1)²/2 − y²/2. From (3, −2), for
  k = 1, …, 199 and the test pairs (0, 0), (1, 0), (1, 2), (−1, −1), the left side minus the right
  side of the gap bound is at most −0.356 (at k = 199 and (0, 0)).
- (negative control) The averages run over the iterates 1, …, k. From (100, 100) at k = 1 and the
  test pair (70, 140), the average over the iterate 0 alone exceeds the bound by 5940
  (L(100, 140) − L(70, 100) = 11720 against 5780), while the stated average, the first iterate
  (50.17, 44.81), stays below it by 7975.

## Layer 8: self-concordant barriers and short-step path following

### 8.1 Barriers

`IsSelfConcordantBarrier F U ν` is self-concordance (`SelfConcordantOn`, InteriorPointMethods 2.1)
with DF(x)[v]² ≤ ν D²F(x)[v, v] (Nesterov, Definition 5.3.2, p. 369, in the form (5.3.6)). The
blow-up at the frontier is not part of the definition; theorems that need it assume it.

- **The logarithm** (`isSelfConcordantBarrier_neg_log`): −log is a 1-barrier for (0, ∞). Nesterov,
  Example 5.3.1, item 3, p. 370.
- **Linear functions are not barriers** (`not_isSelfConcordantBarrier_id`), for any ν; proved in
  Suggested.lean. Nesterov, Example 5.3.1, item 1, p. 370.

*Needs:* InteriorPointMethods §2.1.

### 8.2 Barrier calculus

- **Sums** (`IsSelfConcordantBarrier.add`): for 0 ≤ ν₁ and 0 ≤ ν₂, F₁ + F₂ is a (ν₁ + ν₂)-barrier on
  U₁ ∩ U₂. Nesterov, Theorem 5.3.2, p. 371. Route: InteriorPointMethods 2.3 for self-concordance,
  Cauchy–Schwarz for the parameter.
- **Affine substitution** (`IsSelfConcordantBarrier.comp_affine`): y ↦ F(Ay + b) is a ν-barrier on
  {y | Ay + b ∈ U}. Nesterov, Theorem 5.3.3, p. 371. Route: InteriorPointMethods 2.2.
- **Polyhedra** (`isSelfConcordantBarrier_logBarrier`): the logarithmic barrier of m strict linear
  inequalities is an m-barrier on their solution set, with `logBarrier` and `strictFeasibleSet` of
  InteriorPointMethods 1.1. Route: the three results above.

*Needs:* 8.1; InteriorPointMethods §§1.1, 2.2–2.4.

**Checks.**
- On (0, 1), F(x) = −log x − log(1 − x) has F′²/F″ = (1 − 2x)²/(x² + (1 − x)²) < 1, with
  supremum 1 approached at the endpoints, and F‴² ≤ 4F″³, since with a = 1/x and b = 1/(1 − x)
  one has |F‴| ≤ 2(a³ + b³) and (a³ + b³)² ≤ (a² + b²)³; so it is a 1-barrier, while the sum
  rule gives only ν = 2.
- (negative control) The constant 0 on ℝ satisfies the barrier inequality with ν = −1, and
  0 + (−log) is not a 0-barrier, so the hypotheses 0 ≤ νᵢ of the sum rule are needed.

### 8.3 The barrier inequality

- **Barrier inequality** (`IsSelfConcordantBarrier.fderiv_sub_lt`): for ν > 0 and x, y ∈ U,
  DF(x)[y − x] < ν. Nesterov, Theorem 5.3.7(1), (5.3.10), p. 375.

*Needs:* 8.1; the one-variable inequality φ′ ≥ φ²/ν along the segment from x to y.

**Checks.**
- For F = −log x − log(1 − x) with ν = 2: at x = 0.07 and y = 0.005, F′(x)(y − x) = 0.859 < 2;
  the supremum over (0, 1)² is 1, approached as y → 0 and x → 0 and not attained.
- (negative control) A constant function on E satisfies the definition with ν = 0 and makes the
  strict inequality fail at y = x, so ν > 0 is needed.

### 8.4 Small Newton decrement

- **Existence of the minimizer** (`existsUnique_isMinOn_of_newtonDecrement_lt_one`): in finite
  dimension, a self-concordant f tending to +∞ at the frontier of U, with positive definite
  Hessian on U and λ(x) < 1 at some x ∈ U, has a unique minimizer on U. Nesterov, Theorem 5.1.13,
  p. 347, with M = 1. The accompanying bound on f(x) − f⋆ is InteriorPointMethods 3.5.
- **The full Newton step** (`newtonMap_mem_and_newtonDecrement_le`): under the same hypotheses, if
  λ(x) < 1 the Newton point x₊ = `newtonMap (fderiv ℝ f) x` lies in U and
  λ(x₊) ≤ (λ(x)/(1 − λ(x)))². Nesterov, Theorem 5.2.2, (5.2.6), p. 356, with M = 1. Route: the
  Dikin ellipsoid, InteriorPointMethods 3.4, and the Hessian comparison 3.2 there.

*Needs:* InteriorPointMethods §§3.2, 3.4, 3.5, 4.1; compactness of closed bounded sets in
finite dimension.

**Checks.**
- For f(x) = x − log x on (0, ∞), λ(x) = |x − 1| and x₊ = 2x − x², so λ(x₊) = λ(x)²; at x = 0.6,
  λ = 0.4, λ(x₊) = 0.16 ≤ (0.4/0.6)² = 0.444.
- For f = 3x − log x − log(1 − x) at x = 0.3, λ = 0.302 and λ(x₊) = 0.0705 ≤ 0.187.
- (negative control) Without the blow-up at the frontier the Newton point can leave U: f(x) =
  x − log x on U = (0, 1/2) at x = 0.45 has λ = 0.55 and x₊ = 0.6975 ∉ U.

### 8.5 Central points

- **Central points exist** (`existsUnique_isMinOn_linear_add`): in finite dimension, for F
  continuous and strictly convex on a bounded nonempty U and tending to +∞ at the frontier, and
  any functional c and t ∈ ℝ, the function x ↦ t·c(x) + F(x) has a unique minimizer on U. Nesterov
  (5.3.19)–(5.3.21), p. 379; t = 0 gives the analytic center of Definition 5.3.3, p. 377.

*Needs:* Mathlib `StrictConvexOn`, `Bornology.IsBounded`, and compactness in finite
dimension.

**Checks.**
- On (0, 1) with F = −log x − log(1 − x) and c(x) = x the central point is the root of
  t − 1/x + 1/(1 − x) = 0: x⋆(1) = (3 − √5)/2 = 0.381966, x⋆(10) = 0.0901, x⋆(100) = 0.0099.
- (negative control) On U = (0, ∞) with F = −log x and t = −1 the function −x − log x has no
  minimizer, so boundedness of U is needed.

### 8.6 Gaps

λ[g](x) is the Newton decrement `newtonDecrement` of g at x (InteriorPointMethods 3.5).

- **On the central path** (`centralPath_gap`): for a ν-barrier with 0 ≤ ν, t > 0 and x⋆(t) a
  minimizer of t·c + F on U, c(x⋆(t)) − c(y) ≤ ν/t for every y ∈ U. Nesterov, Theorem 5.3.10,
  (5.3.23), p. 379.
- **Under approximate centering** (`approxCentering_gap`): if moreover F tends to +∞ at the
  frontier, its Hessian is positive definite on U, and λ[tc + F](x) ≤ β < 1 at x ∈ U, then
  c(x) − c(y) ≤ (ν + (β + √ν)β/(1 − β))/t for every y ∈ U. Nesterov, Theorem 5.3.10, (5.3.24),
  p. 379.

The source states both against the optimal value c⋆; the form for every y ∈ U avoids an infimum.

*Needs:* 8.1, 8.3, 8.4; InteriorPointMethods §§3.4–3.5.

**Checks.**
- In the example of 8.5, x⋆(t) ≤ 2/t: 0.382 ≤ 2, 0.0901 ≤ 0.2, 0.0099 ≤ 0.02.
- (negative control) In the zero space every F is a barrier for any ν; with ν < −β²/(1 − β) the
  bound of `approxCentering_gap` is negative, so 0 ≤ ν is needed there.

### 8.7 Short-step path following

`dualLocalNorm` is ‖s‖⋆(x) = √(s[D²F(x)⁻¹s]) for a functional s. `centeringRadius τ` is
β(τ) = τ²(1 + τ + τ/(1 + τ + τ²)) (Nesterov, Lemma 5.2.2, p. 359). `pathFollowingStep F c γ` is the
step (5.3.25), p. 380: t₊ = t + γ/‖c‖⋆(x), then a damped Newton step for t₊c + F with damping
1/(1 + ξ), ξ = λ²/(1 + λ); `pathFollowingSeq` iterates it from (0, x₀) as in scheme (5.3.29),
p. 381.

- **The Newton decrement is a dual norm** (`newtonDecrement_eq_dualLocalNorm`): λ[F](x) is the dual
  local norm of DF(x); proved in Suggested.lean by unfolding.
- **Short-step path following** (`pathFollowingSeq_spec`): in finite dimension, for a ν-barrier F
  tending to +∞ at the frontier with positive definite Hessian, an analytic center x̄, c ≠ 0,
  0 < τ ≤ 1/2, β = β(τ), γ = τ − β and x₀ ∈ U with λ[F](x₀) ≤ β, every iterate k ≥ 1 lies in U,
  satisfies λ[tₖc + F](xₖ) ≤ β, has tₖ ≥ γ(1 − 2β)/((1 − β)‖c‖⋆(x̄)) · (1 + γ/(β + √ν))ᵏ⁻¹,
  and has c(xₖ) − c(y) ≤ (ν + (β + √ν)β/(1 − β))/tₖ for every y ∈ U. Nesterov, Theorem 5.3.11,
  p. 381, with the explicit bounds of its proof, p. 382; Lemma 5.2.2 (keeping β), Lemma 5.3.2
  (‖c‖⋆(x) ≤ (β + √ν)/t, (5.3.27), p. 380) and 8.6.
- **Iteration count**, stated in prose: with τ = 0.29, β ≈ 0.126 and γ ≈ 0.164 ((5.3.28), p. 380)
  the gap is at most ε once k − 1 ≥ (1 + (β + √ν)/γ) · ln(C(1 − β)‖c‖⋆(x̄)/(γ(1 − 2β)ε)) with
  C = ν + (β + √ν)β/(1 − β), since ln(1 + a) ≥ a/(1 + a); the leading term is
  6.11 √ν ln(ν‖c‖⋆(x̄)/ε) (p. 382).

*Needs:* 8.1–8.6; InteriorPointMethods §§3.2, 3.4, 4.1, 4.3.

**Checks.**
- β(0.29) = 0.126238, γ = 0.163762 and 1/γ = 6.1064 < 6.11; at τ = 1/2, β = 0.4464, γ = 0.0536 and
  1 − 2β = 0.1071 > 0.
- On (0, 1) with F = −log x − log(1 − x), ν = 2, c(x) = x, x̄ = x₀ = 1/2, for k ≤ 79 and
  τ ∈ {0.29, 1/2} every iterate stays in (0, 1), λ[tₖc + F](xₖ) ≤ β, tₖ is above the lower
  bound and the gap is below its bound; at τ = 0.29, t₁ = 0.463 ≥ 0.396 and t₄₀ = 850.8 ≥ 20.4.
- (negative control) The start condition λ_F(x₀) ≤ β is needed: on the same example with
  τ = 0.29 and x₀ = 0.9, λ_F(x₀) = 0.883 > β, and after one step t₁ = 1.648, x₁ = 0.832 and
  λ[t₁c + F](x₁) = 1.054 > β = 0.126.
- At c = 0 the conclusions hold trivially: the step γ/‖c‖⋆(x) is Lean's γ/0 = 0, so t stays 0,
  the t and gap bounds read 0 ≤ 0, and the scheme is the damped Newton method on F, which keeps
  λ_F(xₖ) ≤ β by Lemma 5.2.2 with γ = 0 (on the same example, over τ ∈ {0.02, 0.1, 0.29, 1/2},
  starts with λ_F(x₀) ≤ β and k ≤ 200, the largest λ_F(xₖ) − β is −4.2·10⁻⁴). The hypothesis
  c ≠ 0 keeps the scheme off that junk value (Conventions) and is not needed for truth.

The display for t₁ on p. 382 writes t₁ = γ/‖c‖⋆(x₀) in one chain with the upper bound
‖c‖⋆(x₀) ≤ (1 − r₀)⁻¹‖c‖⋆(x̄) ≤ (1 − β)/(1 − 2β) · ‖c‖⋆(x̄); read literally it bounds t₁ above.
The headline uses the lower bound for t₁ that follows from it and that the next line of the
proof uses.

## Downstream consumers

Numerical optimal control and PDE-constrained optimization use the line-search and trust-region
theory of Layers 1–2 and BFGS of Layer 3; imaging, inverse problems and sparse statistical
estimation use the proximal and splitting iterations of Layers 5–7; the complexity theory of
first-order methods uses the lower bounds of Layer 4 to certify optimality of accelerated rates;
linear, quadratic and semidefinite programming solvers use the barrier calculus and the
short-step bound of Layer 8.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Line searches.** Existence of strong Wolfe steps, Zoutendijk's theorem, the angle condition
   and the quasi-Newton angle bound (1.1–1.2).
2. **Trust regions.** Cauchy decrease and the convergence theorems for η = 0 and 0 < η < 1/4
   (2.1–2.2).
3. **Quasi-Newton.** Acceptance of the unit step, positive definiteness along a BFGS run, global
   and superlinear convergence of BFGS (3.1–3.2).
4. **Lower bounds.** The chain quadratic, the span lemma and the two lower bounds (4.1–4.2).
5. **Monotone operators.** Firm nonexpansiveness, Minty's theorem, resolvents, the converse, and
   proximal maps as resolvents (5.1–5.2).
6. **Splitting.** Fejér monotonicity, Krasnosel'skiĭ–Mann, proximal point, forward–backward and
   Douglas–Rachford (6.1–6.2).
7. **PDHG.** The ergodic gap and weak convergence (Layer 7).
8. **Path following.** Barrier examples and calculus, the barrier inequality, minimizers and the
   full Newton step, central points, gaps and the short-step method (8.1–8.7).

Ownership boundaries.
- NewtonAndQuasiNewtonMethods owns the BFGS and DFP updates with hereditary positive
  definiteness (3.1), the Dennis–Moré characterization (4.1) and quadratic termination; it
  excludes line searches, trust regions and global and superlinear BFGS, which this roadmap owns.
- FirstOrderOptimization owns smoothness inequalities, gradient descent rates, projections, the
  proximal map with its existence, firm nonexpansiveness and subdifferential characterization,
  proximal gradient function-value rates, and accelerated methods; it excludes line searches,
  primal–dual methods, splitting other than forward–backward function values, and lower
  complexity bounds, which this roadmap owns.
- ConvexAnalysisAndDuality owns monotone and cyclically monotone sets and the maximal monotonicity
  of subdifferentials (4.4); Minty's theorem, resolvents, the proximal-point algorithm and
  Douglas–Rachford are outside it and are owned here.
- InteriorPointMethods owns self-concordance, its calculus, the local norm, the Newton decrement
  with the suboptimality bound, the damped Newton method with its two phases, and the m/t bound
  for central points of the logarithmic barrier of convex constraints (its 1.2). Barrier
  parameters, the existence of central points, the full Newton step and short-step path
  following are outside it and are owned here; 8.6 is the bound ν/t for a general ν-barrier and
  a linear objective and does not restate its 1.2.
- NonlinearProgrammingOptimality owns the Karush–Kuhn–Tucker theory; nothing of it is consumed.
- ManifoldOptimization, O4.2–O4.5, states Armijo descent, the Cauchy point and trust-region
  complexity on Riemannian manifolds; this roadmap proves the Euclidean statements directly and
  consumes nothing from it.
- [VariationalAnalysisAndMetricRegularity](../VariationalAnalysisAndMetricRegularity/README.md),
  §2.4, owns Moreau envelopes and proximal maps under epi-convergence; there is no overlap.
- [KrylovMethodsAndOrthogonalPolynomials](../KrylovMethodsAndOrthogonalPolynomials/README.md),
  §§4.1 and 4.4, owns lower bounds for Krylov methods on quadratics: for each k a quadratic of
  dimension k + 1 with spectrum in [α, β] on which every iterate in x₀ + Kₖ, conjugate gradients
  and the heavy-ball method included, has error at least qᵏ‖e₀‖ in the energy norm (∀k ∃A). The
  span-method bounds of 4.2 are different statements (the smooth convex bound, and one strongly
  convex function on ℓ² for all k at once, ∃f ∀k); neither roadmap consumes the other.

## Exact supplier contracts

### From SpectralSteepestDescent

[SpectralSteepestDescent](../SpectralSteepestDescent/README.md), used with its hypotheses:
- §5.1: the descent lemma on a real normed space: for f differentiable on the segment [x, x + h]
  with ‖f′(y) − f′(x)‖ ≤ L‖y − x‖ there, f(x + h) ≤ f(x) + f′(x)h + (L/2)‖h‖². Used by 2.2, for f
  and −f, with ‖f′(y) − f′(x)‖ = ‖∇f(y) − ∇f(x)‖ by the Riesz isometry.

### From NewtonAndQuasiNewtonMethods

[NewtonAndQuasiNewtonMethods](../NewtonAndQuasiNewtonMethods/README.md), used with its hypotheses:
- §3.1: the update `bfgsUpdate` (local copy). §3.2: hereditary positive definiteness: for B
  positive definite and sᵀy ≠ 0, the update is positive definite iff sᵀy > 0. Used by 3.2.
- §4.1: the Dennis–Moré characterization on a finite-dimensional space, for f : E → E with
  Gâteaux derivatives on an open convex D ∋ x⋆, f′ continuous at x⋆ with f′(x⋆) invertible, and
  the unit-step iteration xₖ₊₁ = xₖ − Bₖ⁻¹f(xₖ) in D with invertible Bₖ, xₖ → x⋆ and
  xₖ ≠ x⋆ eventually. Cited by 3.2 (for f = ∇f along unit steps) and not restated.
- §1.1: the Newton map `newtonMap` (local copy, through InteriorPointMethods 4.1).

### From FirstOrderOptimization

[FirstOrderOptimization](../FirstOrderOptimization/README.md), used with its hypotheses:
- §3.2: `ClosedProperConvex` and `prox` (local copies); for g closed proper convex and η > 0, the
  proximal point exists and is unique and p = prox g η x iff η⁻¹(x − p) is a subgradient of g at p.
  Used by 5.2 and Layer 7.
- §3.1: firm nonexpansiveness of the projection onto a closed convex set. Used in the Checks of
  5.1.
- §§4.2–4.3: the 1/k² rate of the accelerated method and the constant-momentum rate
  (1 − 1/√κ)ᵏ for μ-strongly convex f with K-smooth gradient. Used by the prose optimality
  statement of 4.2.

### From ConvexAnalysisAndDuality

[ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md), used with its hypotheses:
- §4.4: `IsMonotoneSet` (local copy) and maximal monotonicity of the subdifferential graph of a
  proper closed convex function on a Hilbert space. Used by 5.2 to apply Layer 6 to
  subdifferentials, and by the route of the weak-convergence headline of Layer 7.

### From InteriorPointMethods

[InteriorPointMethods](../InteriorPointMethods/README.md), used with its hypotheses:
- §1.1: `logBarrier` and `strictFeasibleSet` (local copies). §2.1: `SelfConcordantOn` (local
  copy). §§2.2–2.4: self-concordance under affine substitution and of weighted sums and of the
  polyhedral logarithmic barrier, with its blow-up at the frontier. Used by 8.2.
- §§3.2, 3.4: the Hessian comparison and the Dikin ellipsoid. Used by 8.4, 8.6 and 8.7.
- §3.5: `newtonDecrement` (local copy) and f(x) − f(y) ≤ −λ − log(1 − λ) for λ < 1 with positive
  definite Hessian. Used by 8.4.
- §4.1: `newtonMap` (local copy); §4.3: the two phases of the damped Newton method, which supply
  a start x₀ with λ[F](x₀) ≤ β for 8.7.

### From Mathlib

- **Calculus:** `gradient`, `fderiv`, `ContDiff`, `ContDiffOn`, `DifferentiableOn`,
  `LipschitzWith`, `LipschitzOnWith`, `ConvexOn`, `StrongConvexOn`, `StrictConvexOn`.
- **Linear algebra:** `ContinuousLinearMap.inverse`, `ContinuousLinearMap.adjoint`,
  `Matrix.PosDef`, `Matrix.toEuclideanCLM`, `WithLp.toLp`, `Submodule.span`, `innerₗ`.
- **Spaces and order:** `EuclideanSpace`, `lp`, `Metric.thickening`, `Metric.closedBall`,
  `Bornology.IsBounded`, `Maximal`, `List.TFAE`, `IsMinOn`, `Summable`, `WeakSpace`,
  `toWeakSpace`.

### From Tau Ceti

- `subdifferential` (TauCeti/Analysis/Convex/Subdifferential/Basic.lean) and `fenchelConjugate`
  (TauCeti/Analysis/Convex/Conjugate.lean), for the inner-product pairing `innerₗ`.

## Beyond this roadmap

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Further line-search and trust-region theory**: the Moré–Thuente line search, the dogleg and
  Steihaug–CG steps with their fraction of Cauchy decrease, exact trust-region subproblems
  (Moré–Sorensen), second-order convergence of trust-region methods, and nonmonotone searches.
- **Quasi-Newton beyond BFGS**: global convergence of the Broyden class, limited-memory BFGS, and
  BFGS on nonconvex functions.
- **Further splitting**: strong convergence under uniform monotonicity, linear rates, ADMM,
  Tseng's forward–backward–forward, three-operator splitting, and accelerated and preconditioned
  PDHG (Chambolle–Pock, Algorithms 8–9).
- **Further interior-point theory**: long-step and predictor–corrector methods, finding the
  analytic center from an arbitrary start, universal barriers, self-scaled cones and primal–dual
  methods for semidefinite programming.
- **Lower bounds beyond span methods**: resisting oracles for general deterministic methods,
  nonsmooth lower bounds and lower bounds for stochastic oracles.

## Prior formalization

lean-NASC (https://github.com/bjbraams/lean-NASC) at commit 8efdbf7, module
NASC/Optimization.lean, states analogues of
several targets here with sorry and proves none of them: Wolfe-step summability with a global
Lipschitz gradient (NASC.summable_wolfe_gradient_sq, the counterpart of 1.2), a Dennis–Moré
equivalence for minimization (NASC.tendsto_error_ratio_iff_dennisMore), a first-order lower bound
for span methods (NASC.exists_firstOrder_lowerBound, the counterpart of the first bound of 4.2),
weak convergence of the Krasnosel'skiĭ–Mann iteration (NASC.exists_weakLimit_krasnoselskiiMann),
a self-concordant Newton step (NASC.newton_mem_and_decrement_le_of_selfConcordance, the
counterpart of 8.4) and a PDHG gap bound for finite-valued g and f⋆
(NASC.primalDualHybridGradient_gap_le). The proved gradient-descent rate of that module belongs to
FirstOrderOptimization.

## References

The locators refer to these editions; page numbers are printed page numbers.

- H. H. Bauschke and P. L. Combettes, *Convex Analysis and Monotone Operator Theory in Hilbert
  Spaces*, 2nd ed., CMS Books in Mathematics, Springer, 2017.
- N. Boumal, *An Introduction to Optimization on Smooth Manifolds*, Cambridge University Press,
  2023.
- A. Chambolle and T. Pock, An introduction to continuous optimization for imaging, *Acta
  Numerica* 25 (2016), 161–319; display numbers and pages are those of the journal version.
- Yu. Nesterov, *Lectures on Convex Optimization*, 2nd ed., Springer Optimization and Its
  Applications 137, Springer, 2018.
- J. Nocedal and S. J. Wright, *Numerical Optimization*, 2nd ed., Springer, 2006.
