<!--tauceti-status:v1 {"roadmap":"SingularPerturbationOfODEs","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Tikhonov's theorem, the first-order composite approximation and the O'Malley–Vasil'eva expansion (§§2.1–2.3)","state":"partial"},{"id":"Layer 3","remaining":"GlobalSlowFastHyp and slowManifoldCorrection; slow manifold existence, uniqueness, smoothness, expansion, tracking and Fenichel's theorem (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","remaining":"the matched expansion to every order (§4.4) and the S-decomposition (§4.5)","state":"partial"}],"readme_sha":"555e51cc585cc049011a4e9eef18b2a3e6370b53bad86f0594e96cd44a36149d","roadmap":"SingularPerturbationOfODEs","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: SingularPerturbationOfODEs

This file documents the status of the SingularPerturbationOfODEs roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the linear fast dynamics, is done. Layer 4 has its first-order theory, from the comparison principle through the first-order composite approximation and the Kellogg–Tsan bounds; only the expansions to every order and the S-decomposition are missing. Layers 2 and 3 have their entry points: Chang's transformation, the invariance equation and the smooth critical manifold. Their summits have not begun: Tikhonov's theorem, slow manifold existence and Fenichel's theorem.

### Named results

- **The first-order composite approximation for the boundary value problem**: for `ε u'' + a u' + b u = f` with `a ≥ α > 0`, the reduced solution plus the layer `(A₀ − u₀ 0) e^{−a(0) x/ε}` is within `O(ε)` of the solution. It is proved for `C¹` data rather than the README's `C²`. [`abs_sub_firstOrderComposite_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/BoundaryLayer/Composite.html#TauCeti.abs_sub_firstOrderComposite_le)
- **The Kellogg–Tsan bounds**: the derivatives `u'` and `u''` of the solution are bounded by a constant plus a layer term concentrated at `x = 0`. They need only data with bounded first derivatives. [`abs_deriv_le_kelloggTsan`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/BoundaryLayer/KelloggTsan.html#TauCeti.abs_deriv_le_kelloggTsan)
- **Decay for slowly varying fast systems**: if each `A t` satisfies `‖exp (σ A t)‖ ≤ C e^{−2γσ}`, `A` is `q`-Lipschitz and `ε C q ≤ γ²/2`, then solutions of `ε z' = A(t) z + r(t)` decay at rate `γ/ε`, up to a term proportional to the size of the forcing. [`norm_le_of_slowlyVarying`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/SlowlyVarying.html#TauCeti.norm_le_of_slowlyVarying)
- **Chang's transformation**: for `x' = A x + B y`, `ε y' = C x + D y` with `D` only invertible, smooth families `L ε` and `H ε` decouple every solution into a slow part, `u' = (A − B L) u`, and a fast part, `ε v' = (D + ε L B) v`. [`chang_decoupling`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/Chang.html#TauCeti.chang_decoupling)
- **Existence and uniqueness for the boundary value problem**: for `a ≥ α > 0`, `b ≤ B` and `ε ≤ α²/(2(B + 1)²)`, the Dirichlet problem on `[0, 1]` has exactly one `C²` solution. [`exists_bvp_solution_and_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SecondOrder/Existence.html#TauCeti.exists_bvp_solution_and_unique)

### Notable definitions and infrastructure

- **The outer coefficients** [`outerCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/BoundaryLayer/OuterExpansion.html#TauCeti.outerCoeff) are defined by variation of constants. They satisfy [the outer recursion](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/BoundaryLayer/OuterExpansion.html#TauCeti.outerCoeff_spec) for smooth data with `a ≠ 0`; they are the outer half of the matched expansion.
- **The fast Jacobian and the critical manifold**: [`fastJacobian`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/CriticalManifold.html#TauCeti.fastJacobian), and the theorem that a continuous root `h` with stable fast Jacobians is [as smooth as `g`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/CriticalManifold.html#TauCeti.contDiffOn_of_tendsto_exp_smul_fastJacobian). With the [bound on `Dh`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/CriticalManifold.html#TauCeti.norm_fderiv_le_of_norm_exp_smul_fastJacobian_le) that comes from `‖B⁻¹‖ ≤ C/γ`, this supplies the first step of Tikhonov's proof route and part of what `GlobalSlowFastHyp` will need.
- **The slow–fast field and the invariance equation**: [`slowFastField`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/InvariantGraph.html#TauCeti.slowFastField) and [the criterion `ε Dk · f = g`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/SingularPerturbation/InvariantGraph.html#LocallyLipschitz.isInvariantGraph_slowFastField_iff) for invariant graphs. The criterion is proved for locally Lipschitz data, and §§3.2–3.5 will be stated in this language.

### Roadmap coverage

- **Layer 1** is done: there are [uniform bounds on compact sets](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/UniformDecay.html#IsCompact.exists_norm_exp_smul_le), [bounded perturbations](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/Perturbation.html#TauCeti.norm_exp_add_le) in constant- and time-dependent form, and the slowly varying estimate.
- **Layer 2** is partial. §2.4, the Riccati and Chang transformations, is done, and so is the critical-manifold step of §2.1. Tikhonov's theorem, the composite approximation and the O'Malley–Vasil'eva expansion (§§2.1–2.3) are not in the tree.
- **Layer 3** is partial. §3.1 is done, and §§3.2–3.5 have not begun. Neither `GlobalSlowFastHyp` nor `slowManifoldCorrection` exists.
- **Layer 4** is partial. §§4.1–4.3 are done. In §4.4 the outer recursion and the first-order composite are done, and the matched expansion to every order is not. In §4.5 the Kellogg–Tsan bounds are done, and the S-decomposition is not.

## The frontier

- **Tikhonov's theorem** (§2.1): Layer 1 and the smooth implicit branch `h` are in place. What remains is the piecewise frozen-Jacobian argument, Grönwall for the slow component, and existence on `[0, T]` for small `ε`.
- **The matched expansion** (§4.4): the outer coefficients and their recursion are in. What remains is the inner terms `v_k`, fixed by decay at infinity, and the stability argument with one extra inner term.
- **The S-decomposition** (§4.5): this follows from the matched expansion, so it waits on the previous item.
- **Existence and uniqueness of slow manifolds** (§3.2): §1.3 and the bound on `Dh` are now available. This still needs `GlobalSlowFastHyp` and a variable-coefficient Lyapunov–Perron contraction, modelled on Tau Ceti's constant-coefficient one. The correction, tracking and Fenichel's theorem (§§3.3–3.5) all wait on it.
- **The initial value composite and the O'Malley–Vasil'eva expansion** (§§2.2–2.3): both wait on Tikhonov's theorem. The slowly varying estimate they also need has now landed.
