<!--tauceti-status:v1 {"roadmap":"SingularPerturbationOfODEs","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 decay for slowly varying fast systems ε z' = A(t) z + r(t)","state":"partial"},{"id":"Layer 2","remaining":"fastJacobian, Tikhonov's theorem, the first-order composite approximation and the O'Malley–Vasil'eva expansion (§§2.1–2.3)","state":"partial"},{"id":"Layer 3","remaining":"GlobalSlowFastHyp and slowManifoldCorrection; slow manifold existence, uniqueness, smoothness, expansion, tracking and Fenichel's theorem (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","remaining":"outerCoeff, the first-order composite and matched expansions (§4.4); Kellogg–Tsan bounds and the S-decomposition (§4.5)","state":"partial"}],"readme_sha":"555e51cc585cc049011a4e9eef18b2a3e6370b53bad86f0594e96cd44a36149d","roadmap":"SingularPerturbationOfODEs","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: SingularPerturbationOfODEs

This file documents the status of the SingularPerturbationOfODEs roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers have started, and none is finished. Layer 4's foundations are done: the comparison principle, stability, existence and uniqueness, and the elementary layer. Layer 1 lacks only the slowly varying estimate. Layers 2 and 3 each have their algebraic or local entry point, Chang's transformation and the invariance equation. The summits have not begun: Tikhonov's theorem, slow manifold existence and Fenichel's theorem, matched expansions and the Kellogg–Tsan bounds.

### Named results

- **Chang's transformation**: for `x' = A x + B y`, `ε y' = C x + D y` with `D` invertible, smooth families `L ε`, `H ε` near `ε = 0` decouple every solution into a slow part with `u' = (A − B L) u` and a fast part with `ε v' = (D + ε L B) v`. [`chang_decoupling`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/Chang.html#TauCeti.chang_decoupling)
- **The invariance equation**: the graph `y = k x` of a `C¹` map is invariant under `x' = f`, `ε y' = g` if and only if `ε Dk(x) f (x, k x, ε) = g (x, k x, ε)`. It is proved for locally Lipschitz `f`, `g` on complete spaces, which is more general than the README's `C¹` data. [`isInvariantGraph_slowFastField_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/InvariantGraph.html#LocallyLipschitz.isInvariantGraph_slowFastField_iff)
- **The minimum principle for `ε u'' + a u' + b u`**: with `b ≤ 0` and `a` bounded, a supersolution that is nonnegative at both ends is nonnegative throughout. It holds on any interval. [`nonneg_of_bvpOperator_nonpos`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SecondOrder/Comparison.html#TauCeti.nonneg_of_bvpOperator_nonpos)
- **Existence and uniqueness for the boundary value problem**: for `a ≥ α > 0`, `b ≤ B` and `ε ≤ α²/(2(B + 1)²)`, the Dirichlet problem on `[0, 1]` has exactly one `C²` solution. It is proved by shooting. [`exists_bvp_solution_and_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SecondOrder/Existence.html#TauCeti.exists_bvp_solution_and_unique)
- **Uniform stability on compact sets**: pointwise decay of `exp (s • A x)` over a continuous family on a compact set gives one rate `γ > 0` and one prefactor `C` for all parameters. [`IsCompact.exists_norm_exp_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/UniformDecay.html#IsCompact.exists_norm_exp_smul_le)

### Notable definitions and infrastructure

- **The boundary value operator** [`bvpOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SecondOrder/Operator.html#TauCeti.bvpOperator), with the [exponential change of variable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SecondOrder/Operator.html#TauCeti.bvpOperator_exp_mul). The change of variable removes the sign condition on `b` for small `ε`, and every later Layer 4 estimate goes through it.
- **The slow–fast field and invariant graphs**: [`slowFastField`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/InvariantGraph.html#TauCeti.slowFastField) and [`IsInvariantGraph`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/InvariantGraph.html#TauCeti.IsInvariantGraph). With the tangency criterion for invariant graphs, they are the language §§3.2–3.5 will be stated in.
- **A regular-perturbation lemma**: an equation `T x + ε R(ε, x) = T x₀` with `T` invertible has a solution branch through `x₀` with an explicit first derivative. [`exists_hasStrictDerivAt_apply_add_smul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/RegularPerturbation.html#ContinuousLinearEquiv.exists_hasStrictDerivAt_apply_add_smul_eq) This is how the Riccati and Chang equations are solved.

### Roadmap coverage

All four layers are partial.

- **Layer 1.** §1.1 is done, and so is §1.2, both as [`norm_exp_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/Perturbation.html#TauCeti.norm_exp_add_le) and in its time-dependent propagator form. §1.3, decay for slowly varying fast systems, is not in the tree.
- **Layer 2.** §2.4 is done: [the Riccati equation](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/Chang.html#TauCeti.exists_riccati_solution) and Chang's transformation. Tikhonov's theorem, the composite approximation and the O'Malley–Vasil'eva expansion (§§2.1–2.3) are absent, and so is `fastJacobian`.
- **Layer 3.** §3.1 is done. §§3.2–3.5 have not begun: existence, uniqueness and smoothness, the correction and expansion, attractivity and tracking, and Fenichel's theorem. Neither `GlobalSlowFastHyp` nor `slowManifoldCorrection` exists yet.
- **Layer 4.** §§4.1–4.3 are done, including the dissipative bound that the README gives as a prose target and [the elementary layer](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/BoundaryLayer/Elementary.html#TauCeti.abs_sub_elementaryComposite_le). The small-`ε` bound needs only `b ≤ B`, not `|b| ≤ B`. §4.4 (`outerCoeff`, the first-order composite, matched expansions) and §4.5 (Kellogg–Tsan, the S-decomposition) are untouched.

## The frontier

- **Decay for slowly varying systems** (§1.3): this is the last piece of Layer 1. It needs the frozen-coefficient argument on the Dyson-series propagator, with `A` extended from `[a, b]` to `ℝ`. The composite approximation (§2.2) and the Lyapunov–Perron contraction (§3.2) both wait on it.
- **Outer coefficients and the first-order composite** (§4.4): define `outerCoeff` and prove its recursion. The composite estimate then needs only the small-`ε` stability bound, which is already in place.
- **Tikhonov's theorem** (§2.1): both Layer 1 inputs it uses, §1.1 and the time-dependent form of §1.2, are now proved. What remains is to define `fastJacobian`, get the implicit branch `h`, and carry out the piecewise frozen-Jacobian argument with Grönwall for the slow component.
- **Kellogg–Tsan bounds** (§4.5): the integrating-factor argument needs only the uniform bound `|u| ≤ K` from §4.1. The S-decomposition must wait for §4.4.
- **Existence and uniqueness of slow manifolds** (§3.2): this needs `GlobalSlowFastHyp`, §1.3, and a variable-coefficient Lyapunov–Perron contraction modelled on Tau Ceti's constant-coefficient one.
