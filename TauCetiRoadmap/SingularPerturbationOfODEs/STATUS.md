<!--tauceti-status:v1 {"roadmap":"SingularPerturbationOfODEs","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 uniform exponential bounds on compact families and §1.3 decay for slowly varying fast systems","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"555e51cc585cc049011a4e9eef18b2a3e6370b53bad86f0594e96cd44a36149d","roadmap":"SingularPerturbationOfODEs","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: SingularPerturbationOfODEs

This file documents the status of the SingularPerturbationOfODEs roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one of Layer 1's three linear estimates has been proved: bounded perturbations (§1.2). The uniform bound on compact families and the slowly varying estimate are still open. Nothing for Tikhonov's theorem, slow manifolds or boundary value problems has landed, and the library has no modules yet under the suggested homes `ODE/SingularPerturbation/` and `ODE/BoundaryLayer/`.

### Named results

- **Perturbation of an exponential bound** — if `‖exp (sA)‖ ≤ C e^{−γs}` for `s ≥ 0`, then `‖exp (s(A + D))‖ ≤ C e^{(−γ + C‖D‖)s}`. So stability survives any perturbation with `C‖D‖ < γ`, and the rate degrades only linearly in `‖D‖`. This is the roadmap's §1.2 headline in exactly its stated form. [`norm_exp_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/Perturbation.html#TauCeti.norm_exp_add_le)
- **Perturbation of a propagator bound** — the time-dependent version for `z' = (A + D(t)) z` on `[s, t]`, with `D` integrable and bounded by `δ` almost everywhere, and the decay of `exp (σA)` assumed only for `σ ≤ t − s`. This is the local exponential stability that the proofs of Tikhonov's theorem (§2.1) and of slow manifold existence (§3.2) use. [`norm_propagator_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/Perturbation.html#TauCeti.norm_propagator_add_le)

### Roadmap coverage

Layer 1 is partial. §1.2 is done in both its constant and time-dependent forms. §1.1 (uniform exponential bounds for continuous families of stable maps on a compact set) and §1.3 (decay at rate `γ/ε` for `ε z' = A(t) z + r(t)` below an explicit `ε` threshold) are not yet established. Layers 2, 3 and 4 are untouched: none of the initial value theory, slow manifolds or boundary value problems has begun.

## The frontier

- **Uniform stability on compact sets** (§1.1) — the compactness and semigroup argument that turns pointwise stability of `A x` into one pair `C`, `γ` for all `x ∈ K`. It needs only Mathlib's operator exponential, and Layer 2's piecewise argument cannot start without it.
- **Decay for slowly varying systems** (§1.3) — freeze the coefficient at the final time and absorb the Lipschitz error. The roadmap routes this through Tau Ceti's Dyson-series propagator, with `A` first extended from `[a, b]` to all of `ℝ`. The Markus–Yamabe checks in the README pin down the constants. Layer 3's Lyapunov–Perron contraction rests on this bound.
- **Comparison principle for `ε u'' + a u' + b u`** (§4.1) — Layer 4 is independent of Layers 1–3, so the comparison principle, the `ε`-uniform stability estimates and existence and uniqueness can proceed in parallel now.
- **Tikhonov's theorem** (§2.1) — the first summit. It needs §1.1 together with the time-dependent perturbation bound that has now landed, plus the implicit function theorem for the critical manifold and a Grönwall comparison for the slow component.
- **The invariance equation** (§3.1) — the characterization `ε Dk · f = g` of invariant graphs. Its proof uses Picard–Lindelöf and Grönwall on `slowFastField`, and it does not wait on the Layer 1 estimates.
