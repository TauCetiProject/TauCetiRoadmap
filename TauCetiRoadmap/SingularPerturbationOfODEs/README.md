# Roadmap: Singular perturbation of ordinary differential equations

**Summary.** This roadmap builds the rigorous theory of ordinary differential equations with a
small parameter `ε > 0` multiplying a highest derivative: systems `x' = f (x, y, ε)`,
`ε y' = g (x, y, ε)` with a slow variable `x` and a fast variable `y`, and two-point boundary
value problems `ε u'' + a u' + b u = f` on `[0, 1]`.

- Linear fast dynamics: uniform exponential bounds for compact families of stable linear maps,
  their persistence under bounded perturbations, and the decay at rate `γ / ε` of slowly varying
  fast systems `ε z' = A(t) z + r(t)` when `ε` is below an explicit threshold.
- Initial value problems: Tikhonov's theorem (the slow component converges to the solution of
  the reduced problem `x' = f (x, h x, 0)` on the critical manifold `g (x, h x, 0) = 0`, the fast
  component after an initial layer), the first-order composite approximation with error `O(ε)`,
  the O'Malley–Vasil'eva expansion to every order, and the Riccati and Chang transformations that
  decouple linear systems.
- Slow manifolds: the invariance equation `ε Dk · f = g`, existence and uniqueness of an
  attracting slow manifold `y = k x` within `O(ε)` of the critical manifold, its smoothness, its
  first correction `h₁ = B⁻¹ (Dh · f − ∂_ε g)` and its expansion, exponential attraction and
  tracking of nearby solutions by solutions on the manifold, and Fenichel's theorem for a
  compact attracting critical manifold.
- Boundary value problems: the comparison principle and `ε`-uniform stability estimates, existence
  and uniqueness, the elementary layer with an explicit error bound, the outer coefficients and
  the first-order composite approximation with the layer at `x = 0` when `a > 0`, matched
  expansions to every order, and the Kellogg–Tsan derivative bounds with the S-decomposition.

The roadmap is a synthesis of several sources: Verhulst (*Methods and Applications of Singular
Perturbations*, Chapter 8) and O'Malley (*Singular Perturbation Methods for Ordinary Differential
Equations*, Chapters 2–3) for initial and boundary value problems, Shchepakina, Sobolev and
Mortell (*Singular Perturbations*, Chapters 2 and 9) for slow integral manifolds, Kuehn
(*Multiple Time Scale Dynamics*, Chapter 3) for Fenichel theory, Roos, Stynes and Tobiska
(*Robust Numerical Methods for Singularly Perturbed Differential Equations*, Part I, §1.1) for the
comparison principle and derivative bounds, and Holmes (*Introduction to Perturbation Methods*,
Chapter 2) and Lagerstrom (*Matched Asymptotic Expansions*) for matching. The layers follow
proof dependency: the linear estimates of Layer 1 drive both the initial value theory of Layer 2
and the slow manifolds of Layer 3; Layer 4 uses only the comparison principle it proves first.

The nearest roadmaps and library areas are these.
[LinearSystemsAndControl](../LinearSystemsAndControl/README.md) owns Hurwitz matrices and the
equivalence of the Hurwitz property with the decay of the matrix exponential (§5.1); the
stability hypotheses here are written as that decay and Layer 1 consumes the equivalence.
[AsymptoticExpansions](../AsymptoticExpansions/README.md) owns the Liouville–Green theorem for
`w'' = (u² f + g) w` (§11), the other classical route to equations with a large parameter; nothing
passes between the two roadmaps. TurningPointsAndUniformAiryExpansions owns
Liouville–Green approximation through a turning point;
[PeriodicAveragingForODEs](../PeriodicAveragingForODEs/README.md) owns first-order averaging, the
other standard multiple-scale reduction;
[LyapunovStabilityOfODEs](../LyapunovStabilityOfODEs/README.md) owns stability of equilibria
from the linearization, which the routes here reprove in the uniform form they need instead of
consuming it; and StiffStabilityDAEsAndGeometricIntegration treats the numerical side of the
same index-one reduction. No target here is owned by any of them.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. The six other headlines
of this README are targets of the same standing, stated in prose with their proof routes: five
are corollaries of Lean-named headlines (the initial-layer estimate, the invariance of
`y = −L x`, repelling manifolds, the dissipative bound and the derivative bounds of every order)
and one is not a single formal statement (the matching principle).

Suggested home: `TauCeti/Analysis/ODE/SingularPerturbation/` for Layers 1–3 and
`TauCeti/Analysis/ODE/BoundaryLayer/` for Layer 4.

## How to read the build

Layer 1 proves the linear estimates on the fast variable; it uses Mathlib's operator exponential,
Grönwall's inequality and the propagators of Tau Ceti. Layer 2 proves the initial value theory
from Layer 1. Layer 3 constructs slow manifolds by a Lyapunov–Perron contraction built on the
propagator bound of §1.3, and uses Layer 2 only for its Checks. Layer 4 is independent of
Layers 1–3. Each subsection has bold headlines, with a Lean name where `Suggested.lean` states
them, a locator with its printed page or a proof route, and a *Needs:* line; each layer ends with
**Checks.** and *Dependencies*.

## Conventions

- **Spaces.** The slow variable lies in a finite-dimensional real normed space `E` and the fast
  variable in `F`. Linear maps are continuous linear maps, `F →L[ℝ] F`, with the operator norm;
  `NormedSpace.exp` is the operator exponential.
- **Systems.** The vector fields are `f : E × F × ℝ → E` and `g : E × F × ℝ → F`, with the small
  parameter as last argument, defined for all real `ε`. The system `x' = f`, `ε y' = g` is the
  field `slowFastField f g ε` on `E × F`; its solutions on an interval are `IsIntegralCurveOn`
  curves with one-sided derivatives at the ends. Every statement takes `ε > 0`: Lean's
  `ε⁻¹ = 0` at `ε = 0` would make the field at `ε = 0` the junk `(f, 0)`.
- **Critical manifold.** A function `h : E → F` with `g (x, h x, 0) = 0`; its fast Jacobian is
  `fastJacobian g h x`, the derivative in `y` of `g (x, ·, 0)` at `h x`, written `B x` in prose.
- **Stability.** A linear map `A` is stable when `exp (s A) → 0` as `s → ∞`, written
  `Tendsto (fun s => exp (s • A)) atTop (𝓝 0)`. For matrices this is the Hurwitz property of
  LinearSystemsAndControl (§5.1, all eigenvalues in the open left half-plane). Quantitative
  statements use explicit bounds `‖exp (s • A)‖ ≤ C e^{−γ s}` for `s ≥ 0`.
- **Global hypotheses.** `GlobalSlowFastHyp r f g h` collects the hypotheses of the global slow
  manifold theorems: `f`, `g`, `h` are `Cʳ`; `f` and the derivatives of orders `1` to `r` of `f`
  and `g` are bounded at the points with `ε ∈ [0, 1]`; `h` is a critical manifold; and the fast
  Jacobians satisfy one uniform bound `‖exp (s • B x)‖ ≤ C e^{−γ s}`. Bounds on the derivatives
  of `h` follow from `Dh = −B⁻¹ ∂ₓ g` and `‖B⁻¹‖ ≤ C/γ`, inductively for higher derivatives.
  This is Shchepakina–Sobolev–Mortell's condition (I), p. 27, with their eigenvalue condition (II)
  replaced by the exponential bound (equivalent for bounded uniformly continuous `B`, by §1.1 on
  the closure of its range). Local statements reduce to them by a cut-off (§3.5).
- **Boundary value problems.** Coefficients `a b f : ℝ → ℝ` are globally defined; a solution is
  a globally `C²` function `u` with `bvpOperator ε a b u x = f x` on `[0, 1]`, where
  `bvpOperator ε a b u = ε u'' + a u' + b u` is written with `iteratedDeriv 2` and `deriv`. The
  boundary values are `u 0 = A₀` and `u 1 = A₁`. The convection coefficient is positive, so the
  layer sits at `x = 0`; the case `a < 0` follows by `x ↦ 1 − x`.
- **Sign conventions of the sources.** O'Malley writes boundary value problems as here; Roos,
  Stynes and Tobiska write `−ε u'' + b u' + c u = f` with `b > 0` and the layer at `x = 1`, which
  `x ↦ 1 − x` and a change of sign turn into this form with `a = b`, `b = −c`. Kuehn writes the
  fast variable first; the sources agree after renaming.
- **Namespace.** Implementations live in `TauCeti`; the prototypes in `Suggested.lean` live in
  `TauCetiRoadmap.SingularPerturbationOfODEs`.

## Layer 1: linear fast dynamics

### 1.1 Uniform exponential bounds

- **Uniform stability on compact sets** (`exists_uniform_exp_bound`): if `A : X → F →L[ℝ] F` is
  continuous on a compact set `K` of a topological space and every `A x` with `x ∈ K` is stable,
  then there are `C` and `γ > 0` with `‖exp (s • A x)‖ ≤ C e^{−γ s}` for all `x ∈ K` and
  `s ≥ 0`. This is the uniform spectral hypothesis of Shchepakina–Sobolev–Mortell, condition (II),
  §2.1, p. 27, and of Verhulst, Theorem 8.2, p. 104, in the form the estimates use.

*Proof route.* For each `x ∈ K` choose `s_x` with `‖exp (s_x • A x)‖ < 1/2`; the condition is open
in `x` because `A ↦ exp (s • A)` is continuous, so finitely many neighbourhoods `Uᵢ`, with times
`sᵢ`, cover `K`, and `‖exp (sᵢ • A x)‖ ≤ 1/2` for every `x ∈ Uᵢ ∩ K`. Let `s* = max sᵢ` and
`M = sup {‖exp (σ • A x)‖ : x ∈ K, 0 ≤ σ ≤ s*}`, finite by compactness and continuity. For
`x ∈ Uᵢ ∩ K` write `s = n sᵢ + σ` with `0 ≤ σ < sᵢ`; the semigroup law
`exp ((s + s') • A) = exp (s • A) exp (s' • A)` gives `‖exp (s • A x)‖ ≤ 2^{−n} M`, hence the
bound with `C = 2M` and `γ = log 2 / s*`.

*Needs:* Mathlib `NormedSpace.exp` and its continuity, `NormedSpace.exp_add_of_commute`.

### 1.2 Bounded perturbations

- **Perturbation of an exponential bound** (`norm_exp_add_le`): if
  `‖exp (s • A)‖ ≤ C e^{−γ s}` for `s ≥ 0`, then
  `‖exp (s • (A + D))‖ ≤ C e^{(−γ + C ‖D‖) s}` for `s ≥ 0`.

*Proof route.* Variation of constants:
`exp (s (A + D)) = exp (s A) + ∫₀ˢ exp ((s − σ) A) D exp (σ (A + D)) dσ`, so
`φ(s) = e^{γ s} ‖exp (s (A + D))‖` satisfies `φ(s) ≤ C + C ‖D‖ ∫₀ˢ φ`, and Grönwall's inequality
gives `φ(s) ≤ C e^{C ‖D‖ s}`. The same argument, word for word, bounds the propagator of
`z' = (A + D(t)) z` with `‖D(t)‖ ≤ δ`; this is the local exponential stability of a stable
equilibrium used in §§2.1 and 3.2. Tau Ceti's
`ContinuousLinearMap.norm_le_of_isIntegralCurveOn_of_bounded` is a near neighbour (decay for
`y' = A y + N y` with small Lipschitz `N`), but it assumes a bounded solution and a dichotomy
projection and gives a different constant, so it is not used here.

*Needs:* Tau Ceti `TauCeti.le_mul_exp_of_le_add_mul_integral` (Grönwall); Mathlib
`hasDerivAt_exp_smul_const`.

### 1.3 Slowly varying fast systems

- **Decay for slowly varying systems** (`norm_le_of_slowlyVarying`): let `A t` be defined on
  `[a, b]` with `‖exp (s • A t)‖ ≤ C e^{−2 γ s}` for `s ≥ 0`, `‖A t − A t'‖ ≤ q |t − t'|`, `γ > 0`,
  and `ε C q ≤ γ² / 2`; let `r` be continuous with `‖r t‖ ≤ ρ`. Every solution of
  `ε z' = A t z + r t` on `[a, b]` satisfies, for `a ≤ s ≤ t ≤ b`,
  `‖z t‖ ≤ 2 C e^{−γ (t − s)/ε} ‖z s‖ + 2 C ρ / γ`.

This is an adaptation, with explicit constants, of Shchepakina–Sobolev–Mortell, Lemma 2, §9.2,
p. 193 (bounded Lipschitz `A(t)` with eigenvalues of real part at most `−2γ` give a propagator
bound `K e^{−γ (t − s)/ε}` for small `ε`).

*Proof route.* For `r = 0`, freeze the coefficient at the final time `t`:
`z(t) = exp (((t − s)/ε) A t) z(s) + ε⁻¹ ∫ₛᵗ exp (((t − σ)/ε) A t) (A σ − A t) z(σ) dσ`. With
`w(σ) = e^{γ (σ − s)/ε} ‖z σ‖` and `M` its maximum on `[s, t]`, the kernel bound
`C e^{−2γ (t − σ)/ε} q (t − σ)` and `ε⁻¹ ∫₀^∞ e^{−γ u/ε} u du = ε / γ²` give
`w(t) ≤ C ‖z s‖ + (ε C q / γ²) M ≤ C ‖z s‖ + M / 2`; applied at every point of `[s, t]` this
gives `M ≤ 2 C ‖z s‖`. For general `r`, write `z` as the homogeneous solution plus
`ε⁻¹ ∫ₛᵗ U(t, σ) r σ dσ`, with the propagator `U` bounded by the case `r = 0`, and integrate.

*Needs:* Tau Ceti `TauCeti.dysonSeriesLeft` and `TauCeti.hasDerivAt_dysonSeriesLeft_apply` (the
propagator of a linear system with coefficients continuous on `ℝ`); `A` is given on `[a, b]` only,
so it is first extended to `ℝ` by `Set.IccExtend`, and the solutions agree on `[a, b]` by
`ODE_solution_unique_of_mem_Icc`.

**Checks.**

- Markus–Yamabe family
  `A t = [[−1 + (3/2) cos² t, 1 − (3/2) cos t sin t], [−1 − (3/2) sin t cos t, −1 + (3/2) sin² t]]`:
  its eigenvalues are `(−1 ± i √7)/4` for every `t`.
- Same family, negative control for the threshold on `ε` in §1.3: `z' = A t z` has the solution
  `e^{t/2} (−cos t, sin t)`, so at `ε = 1`, `γ = 1/16` the claimed bound fails at `t = 4` by the
  factor `2.356`.
- Same family: `A t` is conjugate to `A 0` by a rotation, and `q = 3/2`.
- Same family: with `γ = 1/16` the best constant is `C = 2.013405` (rounded up; the supremum
  `2.0134045` is attained at `s ≈ 1.9966`), so the
  threshold is `ε = γ² /(2 C q) = 0.000647`.
- Same family at that threshold: the supremum over all initial values and over `t ∈ [0, 0.2]` of
  the ratio of `‖z t‖` to `2 C e^{−γ t/ε} ‖z 0‖` is `0.44416`, attained at `t ≈ 0.001173`.
- Same family with the forcing `r t = (cos 40t, 1)`, `ρ = √2`, at the same `ε`: the ratio of
  `‖z t‖` to the full bound of §1.3 on `[0, 0.2]` stays below `0.090` for the initial values
  `(0, 0)`, `(1, −1)` and `(3, 2)` (maximum `0.08935`, for `(3, 2)` at `t ≈ 0.00165`).
- `A = [[−1, 10], [0, −1]]`, which is not normal: the best `C` for the rate `γ = 1/2` is
  `sup_s e^{−s/2} (√(100 s² + 4) + 10 s)/2 = 7.37603`, attained at `s ≈ 1.990`.
- Same `A` with `D = [[0, 0], [0.01, 0]]`: the ratio of `‖exp (s • (A + D))‖` to the bound of §1.2
  stays below `0.923` on `[0, 40]`.
- Same `A`, negative control: `D = [[0, 0], [0.1, 0]]` already gives the eigenvalue `0`, so the
  rate in §1.2 cannot be independent of `‖D‖`.

### Dependencies

§1.1 and §1.2 are independent; §1.3 uses neither.

## Layer 2: initial value problems

### 2.1 Tikhonov's theorem

- **Tikhonov's theorem** (`tikhonov`): let `f`, `g` be `C¹`, `h` continuous on an open set `U`
  with `g (x, h x, 0) = 0` and `fastJacobian g h x` stable for `x ∈ U`; let `T ≥ 0` and let `x₀`
  solve the reduced problem `x₀' = f (x₀, h x₀, 0)` on `[0, T]` inside `U` with `x₀ 0 = ξ` (so
  `ξ ∈ U`), and let the layer solution `Y' = g (ξ, Y, 0)`, `Y 0 = η` tend to `h ξ`. Then for
  small `ε` the solution from `(ξ, η)` exists on `[0, T]`, and as `ε → 0` its slow component
  converges to `x₀` uniformly on `[0, T]` and its fast component converges to `h ∘ x₀` uniformly
  on `[d, T]` for every `d > 0`.
  This is an adaptation of Verhulst, Theorem 8.1, §8.2, p. 99, which assumes smooth data and the
  existence of the solution and gives the limits on `[0, L]` and `[d, L]`; the existence for
  small `ε`, the uniformity and the `C¹` hypothesis come from the proof route (compare O'Malley,
  §2D, pp. 46–55, for smooth data).

*Proof route.* By the implicit function theorem `h` is `C¹` on `U` (a continuous root with
invertible `B x` is the implicit branch). Stability of `B ξ` and §1.2 make `h ξ` exponentially
stable for the layer problem, so `Y` enters a small ball around `h ξ` at a finite fast time `τ₁`
and stays; on `[0, ε τ₁]` the full solution stays within `O(ε)` of `(ξ, Y(t/ε))` by Grönwall in
the fast time. After that, the deviation `w = y − h (x)` satisfies `ε w' = B (x t) w + r` with
`r = O(ε) + o(‖w‖)`. Under `C¹` data `t ↦ B (x t)` is only continuous, so §1.3, which needs a
Lipschitz coefficient, is not used; instead the time-dependent form of §1.2 is applied piecewise.
By §1.1 on a compact neighbourhood of `x₀([0, T])` there are uniform `C`, `γ`; `x` is Lipschitz in
`t` uniformly in `ε`, and `B` is uniformly continuous there, so `[ε τ₁, T]` splits into finitely
many intervals, their number independent of `ε`, on each of which `B (x t)` stays within
`γ/(4C)` of a constant stable map. With `‖w‖` small the `o(‖w‖)` term adds at most `γ/(4C)`, and
§1.2 bounds the propagator on each interval by `C e^{−γ s/2}` in the fast time `s`; the factor `C`
per interval is absorbed by `e^{−γ ℓ/(2ε)}` for small `ε`, so `w` stays small and decays to
`O(ε)`. The slow component then differs from `x₀` by a Grönwall estimate
(`dist_le_of_approx_trajectories_ODE`). Existence on `[0, T]` follows from the a priori bounds and
local existence. (In §2.2, with `C²` data, `B (x t)` is Lipschitz and §1.3 applies directly.)

*Needs:* §§1.1–1.2; Mathlib `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt`,
`dist_le_of_approx_trajectories_ODE`.

### 2.2 The first-order composite approximation

- **Composite approximation** (`norm_sub_composite_le`): under the hypotheses of §2.1 with `f`, `g`
  of class `C²`, there are `K` and `ε₀ > 0` such that for `0 < ε < ε₀` every solution from
  `(ξ, η)` on `[0, T]` satisfies `‖x t − x₀ t‖ ≤ K ε` and
  `‖y t − h (x₀ t) − (Y (t/ε) − h ξ)‖ ≤ K ε` for `t ∈ [0, T]`. This is the case `m = 0` of
  Verhulst, Theorem 8.2, §8.3, p. 104, adapted to `C²` data; the sources (Verhulst; O'Malley, §2E,
  pp. 56–58, a proof outline) assume smooth data, and the proof route below uses only two
  derivatives.

Target in prose: the **initial-layer estimate** `‖y t − h (x₀ t)‖ ≤ K (ε + e^{−c t/ε})` on
`[0, T]` for some `c > 0`, which follows from the composite approximation and the exponential
convergence `‖Y τ − h ξ‖ ≤ K e^{−c τ}` of the layer solution (§1.2).

*Proof route.* Insert the composite into the system; its residual is `O(ε)` uniformly in `t`,
because the layer term decays exponentially in `t/ε` and `x₀` differs from `ξ` by `O(t)`. The
error then satisfies a slowly varying fast system with `O(ε)` forcing, handled by §1.3 with
`ρ = O(ε)`, coupled to a slow equation handled by Grönwall.

*Needs:* §§1.2–1.3, §2.1.

### 2.3 The O'Malley–Vasil'eva expansion

- **Expansion to every order** (`exists_vasilieva_expansion`): under the hypotheses of §2.1 with
  smooth `f`, `g`, for every `m` there are outer terms `a n t`, `b n t` and initial-layer terms
  `α n τ`, `β n τ` with `a 0 = x₀`, `b 0 = h ∘ x₀`, `α 0 = 0`, `β 0 τ = Y τ − h ξ` and
  `‖α n τ‖ + ‖β n τ‖ ≤ K e^{−c τ}` for `n ≤ m`, such that for small `ε` every solution from
  `(ξ, η)` satisfies
  `‖x t − ∑_{n ≤ m} εⁿ (a n t + α n (t/ε))‖ ≤ K εᵐ⁺¹` and the same bound for `y` with `b`, `β`
  on `[0, T]` (Verhulst, Theorem 8.2, §8.3, p. 104; construction pp. 103–104). The exponential
  bound on the layer terms is an addition, and it holds for O'Malley's normalization of the
  initial values (§2D, pp. 49–51), not for the one printed by Verhulst on p. 104, whose slow
  layer terms tend to constants; see the proof route.

*Proof route.* The outer terms solve linear inhomogeneous systems along `x₀` (for `b n`,
algebraic equations with the invertible `B (x₀ t)`); the layer terms solve linear systems with
the coefficient of the layer solution, whose decay follows from §1.2. The slow layer terms are
fixed by decay at infinity, `α n τ = −∫_τ^∞ (dα n/dσ) dσ`, the fast ones by `β n 0 = −b n 0`, and
the outer terms take the initial values `a n 0 = −α n 0` for `n ≥ 1` (O'Malley, §2D,
pp. 49–51, where `X₁(0) = −ξ₀(0)`). Verhulst, p. 104, normalizes instead by `a n 0 = 0` and
`α n 0 = 0`; his `α n` then tend to constants, not to `0`, and do not satisfy the exponential
bound of the headline (for `x' = y`, `ε y' = −y` from `(0, 1)` they give `α 1 τ = 1 − e^{−τ}`,
while the headline needs `a 1 = 1`, `α 1 τ = −e^{−τ}`). The remainder is estimated as in §2.2
with `ρ = O(εᵐ⁺¹)`.

*Needs:* §§1.2–1.3, §2.2.

### 2.4 Linear systems: Riccati and Chang transformations

For constant coefficients `x' = A x + B y`, `ε y' = C x + D y` with `A : E →L[ℝ] E`,
`B : F →L[ℝ] E`, `C : E →L[ℝ] F` and `D : F →L[ℝ] F` invertible. O'Malley assumes `D` stable and
time-dependent coefficients; the algebra needs only `D` invertible, so both headlines are
adaptations to constant coefficients.

- **The Riccati equation** (`exists_riccati_solution`): there are `ε₀ > 0` and `L` on
  `(−ε₀, ε₀)` with `D L − ε L A + ε L B L − C = 0`, `L 0 = D⁻¹ C` and
  `L' 0 = D⁻¹ L₀ (A − B L₀)` (O'Malley, §2B, pp. 30–31, with `L̇ = 0`).
- **Chang's transformation** (`chang_decoupling`): there are `ε₀ > 0`, `L` as in the Riccati
  headline (the Riccati equation on `(−ε₀, ε₀)`, `L 0 = D⁻¹ C`, the same `L' 0`) and `H` with
  `−H (D + ε L B) + ε (A − B L) H − B = 0` on `(−ε₀, ε₀)`, `H 0 = −B D⁻¹` and
  `H' 0 = (−H₀ L₀ B + (A − B L₀) H₀) D⁻¹`, such that for `0 < ε < ε₀`, along every solution,
  `v = y + L x` and `u = x + ε H v` satisfy `u' = (A − B L) u` and `ε v' = (D + ε L B) v`
  (O'Malley, §2B, pp. 35–36, with `Ḣ = 0`).

Target in prose: the graph `y = −L ε x` is invariant (it is `v = 0`), and if `D` is stable then
so is `D + ε L ε B` for small `ε` (§1.2), so `v` is a purely fast decaying component.

*Proof route.* Both equations are `Φ(ε, L) = 0` with `∂_L Φ(0, L₀) = (L ↦ D L)` invertible,
resp. `∂_H Ψ(0, H₀) = (H ↦ −H D)` invertible; the implicit function theorem gives smooth
solutions, and differentiating `Φ(ε, L ε) = 0` and `Ψ(ε, H ε) = 0` at `0` gives `L' 0` and
`H' 0`. The decoupled equations are
the computation on O'Malley, p. 30 (for `v`) and pp. 35–36 (for `u`).

*Needs:* Mathlib `HasStrictFDerivAt.implicitFunction`, `ContinuousLinearMap.inverse`.

**Checks.**

- O'Malley, p. 31, Exercise 1, `x' = x − 2y`, `ε y' = 3x − 4y`: the Riccati equation is
  `2 ε L² + (4 + ε) L + 3 = 0`.
- Same system: its small root is `L = −3/4 − 3ε/32 − 3ε²/64 + O(ε³)`.
- Same system: `L' 0 = −3/32`, equal to `D⁻¹ L₀ (A − B L₀)` with `L₀ = −3/4`.
- Same system at `ε = 1/100`: `L = −0.750942215516…`.
- Same system at `ε = 1/100`: the decoupled rates `A − B L = −0.501884431…` and
  `(D + ε L B)/ε = −398.498115568…` are the eigenvalues of `[[1, −2], [300, −400]]`.
- Same system: `H = −1/2 − ε/4 + O(ε²)`, and `H' 0 = −1/4` agrees with
  `(−H₀ L₀ B + (A − B L₀) H₀) D⁻¹`.
- Same system: at `ε = 1/10` the decoupled equations of `chang_decoupling` hold exactly.
- Same system, negative control: with `H 0 = −1/2` in place of `H ε` the slow equation fails at
  `ε = 1/10`, with defect `0.0775 x − 0.1020 y`.
- Same system with `x 0 = 1`, `y 0 = 0`: `x₀ t = e^{−t/2}`, `h x = 3x/4` and
  `Y τ = (3/4)(1 − e^{−4τ})`.
- Same data: the slow error of §2.2 divided by `ε` has supremum over `[0, 1]` equal to `0.3708`
  at `ε = 0.01` (at `t ≈ 0.015`) and `0.3744` at `ε = 0.001` (at `t ≈ 0.0021`).
- Same data: the fast error of §2.2 divided by `ε` has supremum over `[0, 1]` equal to `0.3701`
  at `ε = 0.01` (at `t ≈ 0.020`) and `0.3743` at `ε = 0.001` (at `t ≈ 0.0026`); the same values
  are the suprema over `[0, T]` for every `T ≥ 0.02`.
- O'Malley, pp. 52–53: for `x' = y x`, `ε y' = y − y³`, `x 0 = 1`, `y 0 = 1/2`, with `h = 1` and
  `x₀ t = e^t`, the ratio `(x(1) − e)/ε` is `−1.0801, −1.0999, −1.1019` at
  `ε = 0.1, 0.01, 0.001`.
- Same system: that ratio tends to `e log(2/3) = −1.10217`.
- Same system, negative control for the basin hypothesis of §2.1: from `y 0 = 0` the fast
  component stays `0` and `x(1) = 1`, not `e`.
- Same system: from `y 0 = −1/2` the solution follows the other stable root `y = −1`, and
  `x(1) → e^{−1}`.
- Verhulst, Example 8.6, p. 102, negative control for letting `η` depend on `ε`:
  `ε y' = −y + y² + 2ε y²` from `y 0 = 1 − ε`, above the equilibrium `1/(1 + 2ε)`, blows up at
  `t = ε log(k / (k − 1/(1 − ε)))`, `k = 1 + 2ε`, that is at `0.2603` for `ε = 0.1` and `0.04635`
  for `ε = 0.01`.
- `x' = y`, `ε y' = −y` from `(0, 1)`: the solution is `x = ε (1 − e^{−t/ε})`, `y = e^{−t/ε}`, so
  the expansion of §2.3 with `m = 1` has `a 1 = 1` and `α 1 τ = −e^{−τ}`, with `a 1 0 = −α 1 0`.
- Same system, negative control for the initial values of the layer terms: `α 1 0 = 0` gives
  `α 1 τ = 1 − e^{−τ}`, which tends to `1`, not to `0`.
- `slowFastField`: its second component at `(x, y)` is `ε⁻¹ • g (x, y, ε)`.
- `slowFastField`: for the linear example it is the matrix `[[1, −2], [3/ε, −4/ε]]`.
- `slowFastField`, negative control: at `ε = 0` it is the junk `(f, 0)`, not the reduced
  problem, which is why every statement takes `ε > 0`.
- `fastJacobian`: it is `−4` for the linear example.
- `fastJacobian`: it is `−1` for `g = x² − y` (the Kuehn example of Layer 3).
- `fastJacobian`: for `g = y − y³` it is `1 − 3y²`, that is `−2` at the root `h = 1`.
- `fastJacobian`, negative control: for the same `g` it is `+1` at the root `h = 0`, which is not
  stable, so §2.1 does not apply there.

### Dependencies

§2.1 uses Layer 1; §2.2 uses §2.1; §2.3 uses §2.2; §2.4 is independent.

## Layer 3: slow manifolds

### 3.1 Invariant graphs

`IsInvariantGraph v k` says that every solution of `p' = v p` on an interval `[a, b]` with
`a ≤ 0 ≤ b` that starts on the graph `y = k x` at time `0` stays on it.

- **The invariance equation** (`isInvariantGraph_slowFastField_iff`): for `C¹` data, a `C¹` graph
  `k` and `ε > 0`, `k` is invariant under `slowFastField f g ε` if and only if
  `ε Dk(x) f (x, k x, ε) = g (x, k x, ε)` for every `x` (Shchepakina–Sobolev–Mortell,
  Definition 4 and (2.4), §2.1, pp. 25–26).

*Proof route.* If `k` is invariant, a local solution through `(x, k x)` (Picard–Lindelöf) stays
on the graph, and differentiating `y = k x` at time `0` gives the equation. Conversely, along a
solution the deviation `w = y − k x` satisfies
`w' = ε⁻¹ (g (x, y) − g (x, k x)) − Dk(x) (f (x, y) − f (x, k x))` by the equation, which is
bounded by `L ‖w‖` on the compact image, so `w = 0` by Grönwall forwards and backwards.

*Needs:* Mathlib `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt`,
`ODE_solution_unique_of_mem_Icc`.

### 3.2 Existence, uniqueness and smoothness

- **Existence and uniqueness** (`exists_slowManifold`): under `GlobalSlowFastHyp 2 f g h` there
  are `ρ₀ > 0`, `ε₀ > 0` and `K` such that for `0 < ε < ε₀` there is a continuous invariant graph
  `k` with `‖k x − h x‖ ≤ K ε` for all `x`, and any two invariant graphs within `ρ₀` of `h` are
  equal. Existence is Shchepakina–Sobolev–Mortell, Proposition 1, §2.1, p. 27, and Theorem 4,
  §9.2, p. 197. They state uniqueness only for the fixed point of the Lyapunov–Perron map in the
  class of graphs within `ε D₀` of the root with Lipschitz constant `ε Δ₀` (p. 196); uniqueness
  among all functions within `ρ₀`, possibly discontinuous, is an adaptation proved by the route
  below.
- **Smoothness** (`contDiff_of_isInvariantGraph`): under `GlobalSlowFastHyp (r + 2) f g h`,
  invariant graphs within `ρ₀` of `h` are `Cʳ` for small `ε` (Shchepakina–Sobolev–Mortell,
  §9.2, p. 197, the smoothness statement after Theorem 4, stated there without proof for the
  constructed manifold; the route transfers it to every such graph by uniqueness).

*Proof route.* The steps are taken in this order.

1. *Construction.* In the variables `x` and `w = y − h x` the fast equation reads
   `ε w' = B x w + N(x, w, ε)` with `N` of size `O(ε + ‖w‖²)`. A cut-off of `N` outside the tube
   `‖w‖ ≤ 3ρ₀` changes nothing inside it. The field is globally Lipschitz for fixed `ε > 0`, so
   solutions exist for all time (Tau Ceti `ODE.globalSolution`). For a bounded Lipschitz
   candidate graph `p`, the Lyapunov–Perron map
   `T p (x) = ε⁻¹ ∫_{−∞}^0 U(0, σ) N(x(σ), p(x(σ)), ε) dσ`, along the slow flow
   `x' = f (x, h x + p x, ε)` and with the propagator `U` of `ε w' = B (x σ) w` bounded by §1.3,
   is a contraction on the graphs of size at most `ε D₀` and Lipschitz constant at most `ε Δ₀`,
   for small `ε` (Shchepakina–Sobolev–Mortell, Lemma 3, (9.29)–(9.31), p. 195, and
   (9.32)–(9.36), p. 196). Its fixed point gives the invariant graph `k*`, within `K ε` of `h`.
2. *Tracking and attraction for `k*`.* The graph `k*` is only Lipschitz (constant `ε Δ₀`), so
   `y − k* x` is not differentiated; the estimates are for differences of two solutions in the
   variables `(x, y − h x)`, which are differentiable since `h` is `C²`. For a solution `γ`
   starting within `3ρ₀` of `k*`, the initial point of a solution `γ̃` on the graph of `k*` is the
   fixed point of a Lyapunov–Perron map in forward time (the asymptotic phase): the difference
   `γ − γ̃` solves a slowly varying fast system along `γ̃`, with propagator bounded by §1.3, plus
   slow terms of small Lipschitz constant, and the map is a contraction on differences decaying
   like `e^{−c t/ε}`. This gives `‖γ t − γ̃ t‖ ≤ N e^{−c t/ε} ‖y 0 − k* (x 0)‖`, and then
   `‖y t − k* (x t)‖ ≤ ‖y t − ỹ t‖ + ‖k* (x̃ t) − k* (x t)‖ ≤ (1 + ε Δ₀) N e^{−c t/ε} δ`; in
   particular the solution stays in the tube.
3. *Uniqueness.* Let `k` be invariant within `ρ₀` of `h`, and take `ε` with `K ε ≤ ρ₀`. The
   backward orbit of a point `(x, k x)` exists for all time and, by invariance on every
   `[a, 0]`, stays on the graph of `k`, hence within `2ρ₀` of `k*`. Step 2 applied from time
   `−T` gives `‖k x − k* x‖ ≤ N e^{−c T/ε} 2ρ₀` for every `T`, so `k = k*`. No regularity of `k`
   is used.
4. *Smoothness*, and the headlines of §§3.3–3.4 for every invariant graph within `ρ₀`, are then
   statements about `k*`. Smoothness follows by the fibre contraction for the derivatives up to
   order `r`, which needs the `r + 2` bounded derivatives.

*Needs:* §§1.1–1.3, §3.1; Tau Ceti `ODE.globalSolution`, `ODE.hasDerivAt_globalSolution`, and
the constant-coefficient Lyapunov–Perron construction
`ContinuousLinearMap.lyapunovPerronSolution` with
`ContinuousLinearMap.isIntegralCurveOn_lyapunovPerronSolution` as the template for the
contraction.

### 3.3 The correction and the expansion

`slowManifoldCorrection f g h x` is `h₁ x = B⁻¹ (Dh(x) f (x, h x, 0) − ∂_ε g (x, h x, 0))`, with
`B = fastJacobian g h x`.

- **First correction** (`norm_sub_slowManifoldCorrection_le`): under `GlobalSlowFastHyp 4 f g h`,
  invariant graphs `k` within `ρ₀` of `h` satisfy `‖k x − h x − ε h₁ x‖ ≤ K ε²` for all `x` and
  small `ε`.
- **Expansion to every order** (`exists_slowManifold_expansion`): if `GlobalSlowFastHyp r f g h`
  holds for every `r`, then for every `m` there are `hs n` with `hs 0 = h`, `hs 1 = h₁` and
  `‖k x − ∑_{n ≤ m} εⁿ hs n x‖ ≤ K εᵐ⁺¹` for invariant graphs `k` within `ρ₀` of `h`
  (Shchepakina–Sobolev–Mortell, §9.3, pp. 197–198).

*Proof route.* Substituting `k = h + ε h₁ + …` into the invariance equation and equating the
coefficient of `ε` gives `Dh · f = B h₁ + ∂_ε g`, that is `h₁`; higher coefficients solve
`B hₙ = (known terms)`. The justification follows Shchepakina–Sobolev–Mortell, §9.3: in the
variable `y − ∑_{n ≤ m} εⁿ hs n` the system again satisfies the hypotheses of §3.2 with a
nonlinearity of size `O(εᵐ⁺¹)`, so its slow manifold has that size; uniqueness (§3.2)
identifies it with `k`.

*Needs:* §3.2.

### 3.4 Attractivity and tracking

- **Attractivity** (`norm_sub_invariantGraph_le`): under `GlobalSlowFastHyp 2 f g h` there are
  `ρ₀`, `ε₀`, `N` and `c > 0` such that for `0 < ε < ε₀`, every invariant graph `k` within `ρ₀`
  of `h`, and every solution on `[0, T]` that starts within `2ρ₀` of the graph,
  `‖y t − k (x t)‖ ≤ N e^{−c t/ε} ‖y 0 − k (x 0)‖` on `[0, T]` (Shchepakina–Sobolev–Mortell,
  §2.2, pp. 27–28, the exponential attractivity stated before (2.7); the proof for a scalar fast
  variable is on p. 188).
- **Tracking** (`exists_tracking`): under `GlobalSlowFastHyp 2 f g h` there are `ρ₀`, `ε₀`, `N`
  and `c > 0` such that for `0 < ε < ε₀`, every invariant graph `k` within `ρ₀` of `h`, and every
  solution on `[0, T]` that starts within `ρ₀` of the graph, with initial distance
  `δ = ‖y 0 − k (x 0)‖`, there is a solution `v` of the reduced flow `v' = f (v, k v, ε)` on the
  graph with `‖x t − v t‖ ≤ ε N e^{−c t/ε} δ` and `‖y t − k (v t)‖ ≤ N e^{−c t/ε} δ` on `[0, T]`
  (Shchepakina–Sobolev–Mortell, (2.7)–(2.8), §2.2, pp. 27–28).

*Proof route.* By uniqueness (§3.2, step 3) `k = k*`, and both headlines are step 2 of §3.2,
with `v = x̃`: the point `v 0` is the asymptotic phase. The factor `ε` in the slow estimate comes
from integrating the slow equation for `x − x̃`, forced by a difference that decays on the time
scale `ε`, from `∞`.

*Needs:* §1.3, §3.2.

### 3.5 Fenichel's theorem for a compact attracting manifold

- **Locally invariant slow manifolds** (`exists_locallyInvariant_slowManifold`): let `f`, `g` be
  `C^{r+2}` with `r ≥ 1`, `h` be `C^{r+2}` on an open set `U` with `g (x, h x, 0) = 0` and
  `fastJacobian g h x` stable on `U`, and `K ⊆ U` compact. For small `ε` there is a `Cʳ` graph
  `k` with `‖k x − h x‖ ≤ K₀ ε` on `K` and `ε Dk(x) f (x, k x, ε) = g (x, k x, ε)` for `x ∈ K`
  (Kuehn, Theorem 3.1.4, (F1), (F2) and (F4), §3.1, p. 55; background in Verhulst, §8.5,
  pp. 108–109). Kuehn's version needs only `Cʳ` data, `r < ∞`; the extra two derivatives here are
  those of the route through §3.2. The hypothesis `r ≥ 1` is not Kuehn's: it makes `Dk` in the
  invariance equation meaningful, which for `r = 0` would be Lean's junk derivative.

Target in prose: **repelling slow manifolds**: if every `fastJacobian g h x` is anti-stable
(`−B x` stable), the same statements hold with `t ↦ −t`, which turns the system into one with
`f` and `g` replaced by `−f` and `−g`; that system has the stable fast Jacobians `−B x` and the
same invariance equation, hence the same invariant graphs (Kuehn, Definition 3.1.3, p. 55).

*Proof route.* By §1.1 the fast Jacobians satisfy `‖exp (s • B x)‖ ≤ C e^{−γ s}` uniformly on a
compact neighbourhood `K'` of `K` in `U`. Take bump functions `χ ≤ χ₁` of `x`, `χ = 1` near `K`,
`χ₁ = 1` on the support of `χ` and supported in `K'`, set `h̄ = χ₁ h`, and cut off in the fast
direction too: `ψ` is a bump function of `w = y − h̄ x`, equal to `1` for `‖w‖ ≤ ρ` and supported
in `‖w‖ ≤ 2ρ`. Put `f̄ = χ ψ f` and `ḡ = χ ψ g + (1 − χ ψ) (−γ) (y − h̄ x)`, so the constant map
far from `K` is `B̄ = −γ`, a negative multiple of the identity. Then `ḡ (x, h̄ x, 0) = 0`
everywhere, and since `ψ = 1` near `w = 0` the fast Jacobian is `χ B x − (1 − χ) γ`, which
commutes with its second part, so `‖exp (s • (χ B x − (1 − χ) γ))‖ ≤ C e^{−γ s}`; a general
constant `B̄` would not do, since a convex combination of two stable maps need not be stable. The
support of `χ ψ` is compact in `(x, y)`, `y − h̄ x` is bounded on it, and the derivatives of
`y − h̄ x` of every order `≥ 1` are bounded everywhere; so for `ε ∈ [0, 1]` the field `f̄` and
the derivatives of orders `1` to `r + 2` of `f̄` and `ḡ` are bounded. Thus
`GlobalSlowFastHyp (r + 2)` holds for the modified system (compare Shchepakina–Sobolev–Mortell,
Remark 2.1, p. 27). Apply §§3.1–3.2: for small `ε` the `Cʳ` invariant graph `k` lies within `ρ`
of `h̄`, where `ψ = 1`, so at the points `(x, k x)` with `x ∈ K` the modified and the original
fields agree, and `k` satisfies the original invariance equation on `K`, where `h̄ = h`.
Uniqueness is lost (Verhulst, Example 8.7, p. 110), since the slow manifold depends on the
cut-off outside `K`.

*Needs:* §1.1, §§3.1–3.2; Mathlib `exists_contDiff_tsupport_subset`.

**Checks.**

- Kuehn, Example 3.1.6, pp. 56–58, in slow–fast form `x' = −x`, `ε y' = x² − y`: the graph
  `y = x²/(1 − 2ε)` satisfies the invariance equation exactly.
- Same example: `slowManifoldCorrection` gives `h₁ = 2x²`, the coefficient of `ε` in
  `x²/(1 − 2ε) = x² + 2ε x² + …`.
- Same example, negative control: the critical manifold `y = x²` has the defect `−2ε x²` and is
  not invariant.
- Shchepakina–Sobolev–Mortell, Example 1, pp. 28–31: for `x₁' = x₂`, `x₂' = y`,
  `ε y' = −y + 2x₂ − 4(1 + 2ε) x₁` the graph `y = −4x₁ + 2x₂` is exactly invariant.
- Same example: `slowManifoldCorrection` gives `h₁ = 0`.
- Same example, negative control: dropping the term `∂_ε g` from `slowManifoldCorrection` gives
  `8x₁`.
- `x' = 1`, `ε y' = −y + sin x`: the slow manifold is `(sin x − ε cos x)/(1 + ε²)`.
- Same example: its distance from `sin x` is `ε/√(1 + ε²)`, that is `0.0995037` at `ε = 0.1`.
- Same example: `slowManifoldCorrection` gives `h₁ = −cos x`.
- Same example, negative control for strengthening uniqueness in §3.2: the other invariant graphs
  differ by `c e^{−x/ε}`, `c ≠ 0`, which is unbounded, so uniqueness holds only within `ρ₀`.
- Verhulst, Example 8.7, p. 110: for `x' = x²`, `ε y' = −y` every `y = c e^{1/(ε x)}` is
  invariant on `x > 0`.
- Same example, negative control for uniqueness in §3.5: with `c = ε e^{−1/ε}` that graph is
  within `ε` of `h = 0` on `[1, 2]`, as is `y = 0`.
- The linear example of §2.4: `slowManifoldCorrection` gives `h₁ x = 3x/32`, matching
  `L' 0 = −3/32`.
- `IsInvariantGraph`: for the field `v = 0` every graph is invariant, since solutions are
  constant.
- `IsInvariantGraph`: for `x' = 1`, `ε y' = −y + sin x` the translates of the slow manifold by
  `c e^{−x/ε}` are invariant as well.
- `GlobalSlowFastHyp`: it holds for every `r` for `x' = 1`, `ε y' = −y + sin x`, `h = sin`.
- `GlobalSlowFastHyp`, negative control: it fails for the Kuehn example, where the slow field
  `−x` is unbounded, so that example falls under §3.5 and not §3.2.
- `GlobalSlowFastHyp`: the bounds are required only for `ε ∈ [0, 1]`; it holds for every `r` for
  `x' = 1`, `ε y' = −y + ε sin x`, `h = 0`, whereas bounds over all real `ε` would exclude this
  example, whose derivative `∂ₓ g = ε cos x` is unbounded in `ε`.
- `GlobalSlowFastHyp`, negative control: it fails for `x' = 1`, `ε y' = y − sin x`, whose fast
  Jacobian `+1` is not stable.

### Dependencies

§3.1 is independent of Layers 1–2; §3.2 uses Layer 1 and §3.1, and proves the attraction to the
constructed manifold before uniqueness; §§3.3–3.4 use §3.2, through uniqueness; §3.5 uses §1.1
and §3.2.

## Layer 4: two-point boundary value problems

### 4.1 Comparison principle and stability

- **Comparison principle** (`nonneg_of_bvpOperator_nonpos`): for `ε > 0`, continuous `a`, `b`
  with `b ≤ 0` on `[0, 1]`, a `C²` function `u` with `bvpOperator ε a b u ≤ 0` on `[0, 1]`,
  `u 0 ≥ 0` and `u 1 ≥ 0` is nonnegative on `[0, 1]` (Roos–Stynes–Tobiska, Lemma 1.1, Part I,
  §1.1, p. 10, after the change of sign of the Conventions).
- **Convection stability** (`abs_le_of_convection`): if moreover `a ≥ α > 0` on `[0, 1]` and
  `|bvpOperator ε a b w| ≤ R` there, then `|w x| ≤ max (|w 0|, |w 1|) + R (1 − x)/α` on `[0, 1]`,
  for every `ε > 0`. This adapts Roos–Stynes–Tobiska, (1.7), §1.1.2, p. 16, which treats zero
  boundary values with the barrier `‖L v‖ (1 + x)/β`.
- **Stability for small `ε`** (`abs_le_of_convection_of_small`): if `a ≥ α > 0` and `|b| ≤ B` on
  `[0, 1]`, with no sign on `b`, and `ε ≤ α² / (2 (B + 1)²)`, then
  `|w x| ≤ e^{(B+1)/α} (max (|w 0|, |w 1|) + 2R)` on `[0, 1]`. The idea is after
  Roos–Stynes–Tobiska, Remark 1.6, §1.1.2, p. 17, which says only that a sign condition can be
  arranged for small `ε` by an exponential change of variable; the threshold and the constants
  are those of the proof route.

Target in prose: **stability for a dissipative zeroth-order term**: if `b ≤ −β < 0` on `[0, 1]`
and `a` is any continuous function, then `|w x| ≤ max (|w 0|, |w 1|) + R/β` for every `ε > 0`
(the constant barrier in the comparison principle).

*Proof route.* Comparison: suppose `u` has a negative minimum; with `φ(x) = e^{μ} − e^{μ x}` and
`μ > sup |a| / ε` one has `bvpOperator φ < 0`, and `u + δ φ` has a negative interior minimum for
small `δ > 0`, where `u'' ≥ 0`, `u' = 0`, `b u ≥ 0` contradict `bvpOperator (u + δ φ) < 0`.
Convection: compare `±w` with the barrier `max (|w 0|, |w 1|) + R (1 − x)/α`, whose image is at
most `−R`. Small `ε`: write `w = e^{−k x} v` with `k = (B + 1)/α`; then `v` solves an equation
with zeroth-order coefficient `ε k² − a k + b ≤ −1/2` and right side `e^{k x} bvpOperator w`, and
the constant barrier gives the bound.

*Needs:* Mathlib `IsLocalMin.deriv_eq_zero` and the second-derivative test.

### 4.2 Existence and uniqueness

- **Existence and uniqueness** (`exists_bvp_solution_and_unique`): for `ε > 0`, continuous `a`,
  `b`, `f` with `a ≥ α > 0` and `|b| ≤ B` on `[0, 1]`, and `ε ≤ α² / (2 (B + 1)²)` (the
  hypotheses of `abs_le_of_convection_of_small`), the problem `bvpOperator ε a b u = f` on
  `[0, 1]`, `u 0 = A₀`, `u 1 = A₁` has a `C²` solution, and any two `C²` solutions agree on
  `[0, 1]`. This adapts Roos–Stynes–Tobiska, Part I, the remark after Lemma 1.1, p. 10 (and
  p. 11), where uniqueness, and with it existence, follow from the comparison principle under
  the sign condition `b ≤ 0` of the present notation; here that condition is replaced by the
  smallness of `ε`, through §4.1.

*Proof route.* Uniqueness: the difference `w` of two solutions has `bvpOperator ε a b w = 0` on
`[0, 1]` and zero boundary values, so `abs_le_of_convection_of_small` with `R = 0` gives `w = 0`
there. Existence by shooting: the equation is the linear system
`(u, u', 1)' = M(t) (u, u', 1)` on `ℝ³`, with `M` continuous on `ℝ` (its last row zero and the
forcing `f/ε` in the entry of `u''` against the constant component), whose solutions for all
`t ∈ ℝ` are given by the Dyson series propagator of Tau Ceti. Let `p` be the solution of the
equation with `p 0 = A₀`, `p' 0 = 0`, and `φ` the solution of the homogeneous equation with
`φ 0 = 0`, `φ' 0 = 1`. Then `φ 1 ≠ 0`, since otherwise uniqueness would give `φ = 0` on
`[0, 1]`, against `φ' 0 = 1`; and `u = p + ((A₁ − p 1)/φ 1) φ` is the solution. It is `C²` on
`ℝ`, because `u'' = (f − a u' − b u)/ε` is continuous.

*Needs:* §4.1; Tau Ceti `TauCeti.dysonSeriesLeft` and `TauCeti.hasDerivAt_dysonSeriesLeft_apply`.

### 4.3 The elementary layer

- **Elementary layer with explicit error** (`abs_sub_elementaryComposite_le`): for
  `ε u'' + u' = f` with `f` of class `C¹`, `|f'| ≤ M` on `[0, 1]`, and `u₀ x = A₁ − ∫ₓ¹ f`, every
  `C²` solution satisfies `|u x − u₀ x − (A₀ − u₀ 0) e^{−x/ε}| ≤ ε (M + |A₀ − u₀ 0|)` on `[0, 1]`,
  for every `ε > 0`.

This is an adaptation of the case `m = 0` of Roos–Stynes–Tobiska, Theorem 1.4, §1.1.1,
pp. 14–15, to `a = 1`, `b = 0`, with explicit constants valid for every `ε > 0`.

*Proof route.* The error `e` satisfies `bvpOperator e = −ε f'`, `e 0 = 0` and
`e 1 = −(A₀ − u₀ 0) e^{−1/ε}`; convection stability (§4.1 with `α = 1`, `R = ε M`) and
`e^{−1/ε} < ε` give the bound.

*Needs:* §4.1.

### 4.4 Outer coefficients and matched expansions

`outerCoeff a b f β k` is the `k`-th outer coefficient `u_k`:
`u₀ x = e^{∫ₓ¹ b/a} β − ∫ₓ¹ e^{∫ₓʳ b/a} f(r)/a(r) dr` and
`u_{k+1} x = ∫ₓ¹ e^{∫ₓʳ b/a} u_k''(r)/a(r) dr` (O'Malley, §3A, p. 93).

- **The outer recursion** (`outerCoeff_spec`): for smooth `a`, `b`, `f` with `a > 0` on `[0, 1]`,
  each `u_k` is smooth on `[0, 1]`, `a u₀' + b u₀ = f`, `a u_k' + b u_k = −u_{k−1}''` for
  `k ≥ 1`, `u₀ 1 = β` and `u_k 1 = 0` for `k ≥ 1` (O'Malley, §3A, p. 93).
- **First-order composite** (`abs_sub_firstOrderComposite_le`): for `C²` data with `a ≥ α > 0` on
  `[0, 1]`, there are `K` and `ε₀ > 0` such that for `0 < ε < ε₀` every solution satisfies
  `|u x − u₀ x − (A₀ − u₀ 0) e^{−a(0) x/ε}| ≤ K ε` on `[0, 1]`, with `u₀ = outerCoeff a b f A₁ 0`
  (O'Malley, §3A, pp. 93–98, for smooth data; Holmes, §2.2, (2.16), p. 63, for an example).
  The `C²` data class and the sign-free `b` (Roos–Stynes–Tobiska assume `c ≥ 0`, that is `b ≤ 0`)
  are adaptations through §4.1 for small `ε`.
- **Matched expansion** (`exists_matched_expansion`): for smooth data with `a ≥ α > 0` and every
  `m`, there are inner terms `v k ξ` with `v 0 ξ = (A₀ − u₀ 0) e^{−a(0) ξ}` and
  `|v k ξ| ≤ K e^{−α ξ/2}` for `ξ ≥ 0`, `k ≤ m`, such that for small `ε` every solution satisfies
  `|u x − ∑_{k ≤ m} εᵏ (u_k x + v k (x/ε))| ≤ K εᵐ⁺¹` on `[0, 1]`. This adapts
  Roos–Stynes–Tobiska, Theorem 1.4, §1.1.1, pp. 14–15 (reflected; they assume `b ≤ 0` in the
  present notation and sufficiently smooth data), to bounded `b` of either sign through the
  small-`ε` stability of §4.1; compare O'Malley, §3A, pp. 94–98.

Target in prose: the **matching principle** for this problem: the inner expansion in
`ξ = x/ε` and the outer expansion agree in an overlap `ε ≪ x ≪ 1`. At first order this is
Holmes's matching condition `lim_{ξ→∞} U₀(ξ) = u₀ 0` ((2.14), §2.2, p. 62); for `n` terms, the
`n`-term inner expansion of the `n`-term outer expansion equals the `n`-term outer expansion of
the `n`-term inner expansion, the generalization to `n` terms of Van Dyke's rule as Holmes
states it for two terms (p. 67, and Exercise 2.12, pp. 72–73); matching in an intermediate
variable is Lagerstrom's intermediate matching lemma (Chapter I, (4.6), p. 24). For this linear
problem it is the statement that `u₀ x + (A₀ − u₀ 0) e^{−a(0) x/ε}` is the composite
`outer + inner − common part`.

*Proof route.* The recursion is differentiation under the integral. For the composite and the
expansion, the inner terms solve `v_k'' + a(0) v_k' = (known)`, determined by decay at infinity
and `v_k 0 = −u_k 0`. Truncating after `m` inner terms leaves a residual of order `εᵐ` only: in
the inner variable the operator is `ε⁻¹ (d²/dξ² + a(εξ) d/dξ) + b(εξ)`, and the Taylor remainder
of `a(εξ)` costs a factor `ε⁻¹` (for `m = 0`, `a = 1 + x`, `b = f = 0`, the residual of
`c e^{−x/ε}` is `−c ξ e^{−ξ}`, of order `1`). So, as in Roos–Stynes–Tobiska, proof of
Theorem 1.4, p. 15, insert the expansion with one more inner term `v (m + 1)`; its residual is
`O(εᵐ⁺¹)` in the sup norm and its boundary errors are `O(e^{−α/(2ε)})`, stability (§4.1)
converts these into `O(εᵐ⁺¹)`, and the extra term, of size `εᵐ⁺¹`, is removed by the triangle
inequality. For the `C²` case of the first-order composite, `v 1` needs only `a ∈ C²` and
`u₀ ∈ C³`, which `C²` data give.

*Needs:* §4.1.

### 4.5 Derivative bounds

- **Kellogg–Tsan bounds** (`abs_deriv_le_kelloggTsan`): for `C²` data with `a > α > 0` on
  `[0, 1]`, there are `K` and `ε₀ > 0` such that for `0 < ε < ε₀` every solution satisfies
  `|u' x| ≤ K (1 + ε⁻¹ e^{−α x/ε})` and `|u'' x| ≤ K (1 + ε⁻² e^{−α x/ε})` on `[0, 1]`.
  This adapts Roos–Stynes–Tobiska, Lemma 1.8, §1.1.3, p. 21, which assumes `b ≤ 0` in the present
  notation and sufficiently smooth data and prints the proof for `i = 1` only; here `b` is
  bounded of either sign, through §4.1 for small `ε`, and the data are `C²`.
- **S-decomposition** (`exists_sDecomposition`): for smooth data with `a > α > 0` and every `q`,
  each solution splits on `[0, 1]` as `u = S + E` with smooth `S`, `E` on `ℝ`,
  `bvpOperator S = f`, `bvpOperator E = 0`, `|S⁽ˡ⁾| ≤ K` and
  `|E⁽ˡ⁾ x| ≤ K ε⁻ˡ e^{−α x/ε}` for `l ≤ q`. This adapts Roos–Stynes–Tobiska, Lemma 1.9, §1.1.3,
  p. 23 (`b ≤ 0` there) to bounded `b` of either sign. In `Suggested.lean` the layer part is
  named `Eₗ`.

Target in prose: the **derivative bounds of every order**
`|u⁽ⁱ⁾ x| ≤ K (1 + ε⁻ⁱ e^{−α x/ε})` for `i ≤ q` under smooth data, immediate from the
S-decomposition.

*Proof route.* Kellogg–Tsan: with `B(x) = ∫₀ˣ a` and `h = f − b u`, integrate `ε u'' + a u' = h`
by the integrating factor `e^{B/ε}`; the bound `|u| ≤ K` (§4.1) bounds `h`, the particular
part of `u'` is `O(1)` and the constant of integration is `O(ε⁻¹)` (Roos–Stynes–Tobiska,
pp. 21–22). For `u''` differentiate the equation once and repeat with the strict gap `a > α`,
which absorbs the factor `x/ε`. S-decomposition: as on Roos–Stynes–Tobiska, p. 23, from §4.4,
with `S` and `E` extended to `ℝ` as solutions of the equation.

*Needs:* §4.1, §4.4.

**Checks.**

- Holmes, §2.2, pp. 58–69: for `ε u'' + 2u' + 2u = 0`, `u 0 = 0`, `u 1 = 1`, `outerCoeff` gives
  `u₀ = e^{1−x}`.
- Same problem: `outerCoeff` gives `u₁ = (1 − x) e^{1−x}/2`.
- Same problem: `outerCoeff` gives `u₂ = (x² − 6x + 5) e^{1−x}/8`.
- Same problem: `u₀`, `u₁`, `u₂` satisfy the recursion of `outerCoeff_spec` exactly.
- Same problem: the error of the composite `e^{1−x} − e^{1−2x/ε}` divided by `ε` is
  `0.862, 1.273, 1.347` at `ε = 0.1, 0.01, 0.001`.
- Same problem: the second inner term is `v₁ ξ = −(e/2) e^{−2ξ} − ξ e^{1−2ξ}`.
- Same problem: the two-term expansion has error divided by `ε²` equal to `0.971, 1.569, 1.680`
  at `ε = 0.1, 0.01, 0.001`.
- Residual of a truncated expansion, the reason for the extra inner term in §4.4: for
  `ε u'' + (1 + x) u'` the residual of `c e^{−x/ε}` is `−c ξ e^{−ξ}`, `ξ = x/ε`, of order `1`.
- Same problem, negative control: the integrating factor `e^{∫ b}` in place of `e^{∫ b/a}` gives
  `e^{2(1−x)}`, which does not solve `2u' + 2u = 0`.
- `outerCoeff` with variable coefficients `a = 1 + x`, `b = x`, `f = 1`, `β = 2`: by quadrature
  `a u₀' + b u₀ − f` vanishes at `x = 0, 0.3, 0.8` to 30 digits.
- Same data: `u₀ 1 = 2`.
- Same data, negative control: with the integrating factor `e^{∫ b}` the residual at `x = 0.3` is
  `−0.2373`.
- Elementary layer with `f = cos π x`, `A₀ = 1`, `A₁ = 2`, `M = π`: the error divided by the bound
  `ε (π + 1)` is `0.388, 0.478, 0.483` at `ε = 0.1, 0.01, 0.001`.
- Elementary layer, degenerate case `f = 0`, `A₀ = 0`, `A₁ = 1`: the error is
  `(1 − e^{−x/ε})/(e^{1/ε} − 1)`, with maximum `e^{−1/ε}` at `x = 1`, below the bound `ε` at
  `ε = 1` (`0.3679`) and `ε = 0.5` (`0.1353`).
- Elementary layer, negative control: putting the layer at `x = 1` gives an error `0.990` at
  `x = 1/2`, `ε = 0.01`.
- `bvpOperator`: `e^{−x/ε}` lies in the kernel of `ε u'' + u'`.
- `bvpOperator`, negative control: `e^{(x−1)/ε}`, a layer at the wrong end, has image
  `2 e^{(x−1)/ε}/ε` under `ε u'' + u'`.
- `bvpOperator`: on the constant function `1` it is `b`.
- `bvpOperator`: the exact Holmes solution `(e^{λ₊ x} − e^{λ₋ x})/(e^{λ₊} − e^{λ₋})`,
  `ε λ± = −1 ± √(1 − 2ε)`, is in the kernel of `ε u'' + 2u' + 2u`.
- Same solution: at `x = 1/2`, `ε = 0.01` it is `1.65289008`, against `e^{1/2} = 1.64872127`.
- Comparison principle, negative control for `b ≤ 0`: with `b = ε π² > 0` and `a = 0`,
  `u = −sin π x` has `bvpOperator u = 0` and zero boundary values but is negative inside.
- Small-`ε` stability, negative control for the threshold: `u'' + u' + (π² + 1/4) u = 0` has the
  solution `e^{−x/2} sin π x` with zero boundary values, so at `ε = 1`, above the threshold
  `α² / (2 (B + 1)²) = 0.004044` for `α = 1`, `B = π² + 1/4`, no stability bound holds.
- Existence and uniqueness, negative control for the threshold: in the same example the problem
  with `f = 0` and zero boundary values has the two solutions `0` and `e^{−x/2} sin π x`, so the
  uniqueness half of `exists_bvp_solution_and_unique` fails above the threshold.
- Existence and uniqueness for the Holmes problem `ε u'' + 2u' + 2u = 0`, `u 0 = 0`, `u 1 = 1`:
  the threshold for `α = B = 2` is `2/9`, and for every `ε ≤ 2/9` the solution is the exact
  solution of the `bvpOperator` Check above.
- Convection stability for `ε u'' + u' = 1`, `u 0 = u 1 = 0`: the maximum of `|u x| / (1 − x)` is
  `0.418` at `ε = 1`, against the bound `R / α = 1`.
- Same problem: that maximum is `1.000` at `ε = 0.01`, so the bound is sharp as `ε → 0`.
- Kellogg–Tsan for the Holmes example with `α = 1 < 2`: the ratio of `|u'|` to its bound has
  maximum `5.36` at `ε = 0.01` and `5.43` at `ε = 0.001`.
- Same example: `ε u'(0) = 5.4338` at `ε = 0.001`, close to `2e = 5.4366`.
- Same example: the ratio of `|u''|` to its bound has maximum `10.82` at `ε = 0.01` and `10.87` at
  `ε = 0.001`.
- Same example, negative control for the rate: with `3 > a = 2` the maximal ratio of `|u'|` to
  `1 + ε⁻¹ e^{−3x/ε}` grows like `ε^{−1/3}`: `27.9` at `ε = 10⁻³`, `286.8` at `ε = 10⁻⁶`.

### Dependencies

§4.1 comes first; §4.2 uses §4.1; §§4.3–4.5 use §4.1, and §4.5 uses §4.4.

## Downstream consumers

- Geometric singular perturbation theory beyond the attracting case (saddle-type slow manifolds,
  fibre foliations, the exchange lemma, canards and relaxation oscillations) starts from
  §§3.1–3.5.
- Model reduction in chemical kinetics and control (quasi-steady state, high-gain feedback,
  Shchepakina–Sobolev–Mortell, §5.5) uses Layer 2 and §3.4.
- Error analysis of numerical methods on layer-adapted meshes uses §4.5.
- Higher-order and resonant averaging, and multiple-scale methods, use the same uniform
  Grönwall-type estimates as Layer 1.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the definitions `slowFastField`, `fastJacobian`, `IsInvariantGraph`, `slowManifoldCorrection`,
  `GlobalSlowFastHyp`, `bvpOperator` and `outerCoeff`;
- the linear estimates of Layer 1 for operator families and slowly varying systems;
- Tikhonov's theorem, the composite approximation, the O'Malley–Vasil'eva expansion and the
  Riccati and Chang transformations (Layer 2);
- the invariance equation, the existence, uniqueness, smoothness, expansion and tracking of
  attracting slow manifolds, and Fenichel's theorem for a compact attracting critical manifold
  (Layer 3);
- the comparison principle and stability estimates for `ε u'' + a u' + b u`, existence and
  uniqueness, the elementary layer, outer coefficients, composite and matched expansions, the
  matching principle for this problem, and the Kellogg–Tsan bounds with the S-decomposition
  (Layer 4).

**Not owned here.**

- [LinearSystemsAndControl](../LinearSystemsAndControl/README.md) owns Hurwitz matrices, the
  equivalence with the decay of the matrix exponential (§5.1) and the Lyapunov equation (§5.2);
  the operator form used here is stated through the decay and not redefined.
- [AsymptoticExpansions](../AsymptoticExpansions/README.md) owns the Liouville–Green (WKB) theorem
  for equations with a large parameter (§11); TurningPointsAndUniformAiryExpansions owns its
  extension through turning points. Turning points of `ε u'' + a u' + b u = f`, where `a`
  vanishes, are in *Beyond this roadmap*.
- [PeriodicAveragingForODEs](../PeriodicAveragingForODEs/README.md) owns first-order periodic
  averaging; nothing about averaging is stated here.
- [LyapunovStabilityOfODEs](../LyapunovStabilityOfODEs/README.md) owns Lyapunov stability and
  stability from the linearization; the routes here use only the quantitative estimates of
  Layer 1.
- Formalized in Tau Ceti and not restated: global solutions of Lipschitz systems, the Dyson
  series propagator, Grönwall's inequality, and the Lyapunov–Perron construction of stable
  manifolds of hyperbolic equilibria (`TauCeti/Analysis/ODE/`). Comparison theorems for scalar
  first-order equations, Green's functions, second-order equations `w'' = q w` and linear
  boundary value problems on intervals under a disjointness hypothesis are also formalized in
  Tau Ceti; none of them has the small parameter, the convection hypothesis or the
  `ε`-uniform estimates of Layer 4, and §4.2 does not restate them.

## Exact supplier contracts

### From Mathlib

- `NormedSpace.exp`, `NormedSpace.exp_add_of_commute` and `hasDerivAt_exp_smul_const`
  (`Mathlib/Analysis/Normed/Algebra/Exponential.lean`,
  `Mathlib/Analysis/SpecialFunctions/Exponential.lean`): the operator exponential. Used in
  Layer 1.
- `IsIntegralCurveOn` (`Mathlib/Analysis/ODE/Basic.lean`): solutions on
  intervals, with one-sided derivatives at the ends.
- `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt`, `ODE_solution_unique_of_mem_Icc`
  (`Mathlib/Analysis/ODE/ExistUnique.lean`) and `dist_le_of_approx_trajectories_ODE`
  (`Mathlib/Analysis/ODE/Gronwall.lean`): local existence, uniqueness and the Grönwall estimate for
  approximate solutions. Used in §§2.1 and 3.1.
- `HasStrictFDerivAt.implicitFunction` (`Mathlib/Analysis/Calculus/Implicit.lean`) and
  `ContinuousLinearMap.inverse`: the implicit function theorem, used in §2.4.
- `exists_contDiff_tsupport_subset`
  (`Mathlib/Analysis/Calculus/BumpFunction/FiniteDimension.lean`): smooth cut-offs, used in §3.5.
- `IsLocalMin.deriv_eq_zero` (`Mathlib/Analysis/Calculus/LocalExtr/Basic.lean`): Fermat's rule,
  used in the comparison principle of §4.1.

### From Tau Ceti

All at the pinned commit and imported by `Suggested.lean`.

- `TauCeti.dysonSeriesLeft` and `TauCeti.hasDerivAt_dysonSeriesLeft_apply`
  (`TauCeti/Analysis/ODE/DysonSeries.lean`): the propagator of `w' = M(t) w` for continuous `M`.
  Used in §§1.3 and 4.2.
- `TauCeti.le_mul_exp_of_le_add_mul_integral` (`TauCeti/Analysis/ODE/Gronwall.lean`): Grönwall's
  inequality `φ t ≤ c + K ∫ₐᵗ φ ⇒ φ t ≤ c e^{K (t − a)}`. Used in §§1.2, 3.1.
- `ODE.globalSolution` and `ODE.hasDerivAt_globalSolution`
  (`TauCeti/Analysis/ODE/GlobalSolution.lean`): global solutions of globally Lipschitz autonomous
  systems. Used in §§3.2 and 3.4.
- `ContinuousLinearMap.lyapunovPerronSolution` and
  `ContinuousLinearMap.isIntegralCurveOn_lyapunovPerronSolution`
  (`TauCeti/Analysis/ODE/LyapunovPerron/Basic.lean`): the Lyapunov–Perron solution of
  `X' = A X + N(X)` under an exponential dichotomy of `A` and a small Lipschitz `N`. Used in §3.2
  as the template of the contraction; the variable-coefficient version is built there.

### From other roadmaps

- [LinearSystemsAndControl](../LinearSystemsAndControl/README.md): §5.1, the equivalence of the
  Hurwitz property of a real matrix with `exp (t A) → 0`, consumed in the Conventions and §1.1 to
  read the stability hypotheses as eigenvalue conditions (through a basis of `F`).

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0,
  commit f2c08ab; design ideas and provenance): its synopsis file SYNOPSIS50.md lists the material
  as entries 50.58 (Tikhonov theorem), 50.59 (initial-layer estimate), 50.60 (Fenichel
  persistence), 50.61 (stable fibres and tracking), 50.62 (elementary boundary layer), 50.63
  (residual control by comparison), 50.69 (matching principle and composite expansion) and 50.70
  (location of boundary layers); none of them is formalized there. Coverage here: 50.58 (§2.1),
  50.59 (§2.2), 50.60 (§3.5, attracting case), 50.61 (§3.4, attracting directions; fibre
  foliations are in *Beyond this roadmap*), 50.62 (§4.3), 50.63 (§4.1), 50.69 (§4.4) and 50.70
  (§§4.2, 4.4; turning points are in *Beyond this roadmap*).

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Normally hyperbolic manifolds of saddle type**: persistence of slow manifolds with both
  attracting and repelling fast directions, their stable and unstable manifolds and fibre
  foliations (Kuehn, Theorem 3.1.4, (F3), (F5)–(F6) and the stable and unstable manifolds stated
  after it, p. 55; Fenichel fibres, Theorem 2.4.2, (R1)–(R3), pp. 48–49).
- **Loss of normal hyperbolicity**: fold points (Kuehn, §4.2, p. 77), relaxation oscillations
  (§5.2, p. 95), the blow-up method (Chapter 7, p. 159 onwards) and canards (Chapter 8, p. 197
  onwards; canard explosion, §8.4, p. 210); and the exchange lemma (§§6.3–6.4, pp. 124 and 129).
- **Turning points**: `ε u'' + a u' + b u = f` with `a` vanishing in `[0, 1]`, with interior
  layers (O'Malley, §3E, p. 126; Roos–Stynes–Tobiska, §1.2, p. 25).
- **Infinite time intervals**: Hoppensteadt's extension of Tikhonov's theorem to `t ∈ [0, ∞)`
  under asymptotic stability of the reduced problem (O'Malley, §2D, p. 52).
- **Nonlinear boundary value problems**: quasilinear problems (O'Malley, §3F, pp. 135–138, and
  §3H, pp. 140–148), angular solutions (§3I, pp. 149–151), shocks, transition and corner layers
  (§3M, pp. 164–172) and semilinear problems (§3P, p. 189 onwards).
- **Other perturbation methods** of the same synopsis chapter: regular parameter dependence
  (50.57), second-order averaging (50.65), the Poincaré–Lindstedt method (50.67) and the method of
  multiple scales (50.71).

## References

- M. H. Holmes, *Introduction to Perturbation Methods*, 2nd ed., Texts in Applied Mathematics 20,
  Springer, New York, 2013. Used: §2.2, pp. 58–69 (matching condition (2.14), p. 62; composite
  (2.16), p. 63; Van Dyke's rule, p. 67; two-term composite, p. 68); Exercise 2.12, pp. 72–73.
- C. Kuehn, *Multiple Time Scale Dynamics*, Applied Mathematical Sciences 191, Springer, Cham,
  2015. Used: Theorem 2.4.2, pp. 48–49; Definitions 3.1.1 and 3.1.3, pp. 54–55; Theorem 3.1.4,
  p. 55; Example 3.1.6, pp. 56–58; §4.2, p. 77; §5.2, p. 95; §§6.3–6.4, pp. 124, 129; Chapter 7,
  p. 159; Chapter 8, pp. 197, 210.
- P. A. Lagerstrom, *Matched Asymptotic Expansions: Ideas and Techniques*, Applied Mathematical
  Sciences 76, Springer, New York, 1988. Used: Chapter I, the intermediate matching lemma,
  (4.6), p. 24.
- R. E. O'Malley, Jr., *Singular Perturbation Methods for Ordinary Differential Equations*,
  Applied Mathematical Sciences 89, Springer, New York, 1991. Used: §2B, pp. 29–36 (Riccati
  equation, pp. 30–31; Exercise 1, p. 31); §2D, pp. 46–55 (initial values of the layer terms,
  pp. 49–51; examples, pp. 52–53); §2E, pp. 56–58; §3A, pp. 93–98; §3E, p. 126; §3F,
  pp. 135–138; §3H, pp. 140–148; §3I, pp. 149–151; §3M, pp. 164–172; §3P, p. 189.
- H.-G. Roos, M. Stynes and L. Tobiska, *Robust Numerical Methods for Singularly Perturbed
  Differential Equations*, 2nd ed., Springer Series in Computational Mathematics 24, Springer,
  Berlin, 2008. Used: Part I, §1.1, Lemma 1.1 and the remark after it, pp. 10–11;
  Theorem 1.4, pp. 14–15; (1.7), p. 16; Remark 1.6, p. 17; Lemma 1.8, pp. 21–22; Lemma 1.9,
  p. 23; §1.2, p. 25.
- E. Shchepakina, V. Sobolev and M. P. Mortell, *Singular Perturbations: Introduction to System
  Order Reduction Methods with Applications*, Lecture Notes in Mathematics 2114, Springer, Cham,
  2014. Used: §2.1, pp. 25–27 (Definition 4, (2.4), Proposition 1, Remark 2.1); §2.2, pp. 27–31
  ((2.7)–(2.8), Example 1); attractivity for a scalar fast variable, p. 188; §9.2, pp. 188–197
  (Lemma 2, p. 193; Lemma 3, p. 195; contraction and uniqueness of the fixed point, p. 196;
  Theorem 4 and the smoothness statement, p. 197); §9.3, pp. 197–198.
- F. Verhulst, *Methods and Applications of Singular Perturbations*, Texts in Applied Mathematics
  50, Springer, New York, 2005. Used: Theorem 8.1, p. 99; Example 8.6, p. 102; Theorem 8.2,
  pp. 103–104; §8.5, pp. 108–109 (background); Example 8.7, p. 110.
