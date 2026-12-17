<!--tauceti-status:v1 {"roadmap":"LyapunovStabilityOfODEs","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: origin of x' = a x Lyapunov stable iff a ≤ 0","state":"partial"},{"id":"Layer 2","remaining":"invariance and compact maximality of completeOrbitSet (2.1); the ω-limit set of a bounded solution (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c49e6753f12e9f7733ad223366910dff33f13075c322c947834198dae938127f","roadmap":"LyapunovStabilityOfODEs","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: LyapunovStabilityOfODEs

This file documents the status of the LyapunovStabilityOfODEs roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is in place: forward solutions, the four stability notions (each of which requires solutions to exist), their hierarchy, the scalar linear criteria for asymptotic and exponential stability, and now a description of instability. The scalar criterion for plain Lyapunov stability is the one result of Layer 1 still missing. Layer 2 has only its first definition. None of the headline theorems has been started: Lyapunov's direct method, LaSalle's principle, Chetaev's theorem and the indirect method.

### Named results

- **Stability of the scalar linear field**: on a nontrivial real normed space, the origin of `x' = a x` is exponentially stable exactly when `a < 0` ([`isExponentiallyStable_const_smul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Linear.html#TauCeti.isExponentiallyStable_const_smul_iff)). The same holds for asymptotic stability ([`isAsymptoticallyStable_const_smul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Linear.html#TauCeti.isAsymptoticallyStable_const_smul_iff)).
- **Instability as escape**: a point is not Lyapunov stable exactly when there is a fixed `ε > 0` such that, arbitrarily close to the point, some starting points have no forward solution or have one that reaches distance `ε` at a positive time ([`not_isLyapunovStable_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.not_isLyapunovStable_iff)).
- **Uniqueness of forward solutions**: two forward solutions from the same point agree at all nonnegative times if the field is `C¹` at the points the first one visits ([`eqOn_of_mem_forwardSolutions_of_contDiffAt`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt)). There is also a locally Lipschitz version.
- **The hierarchy of stability notions**: exponential stability implies asymptotic stability ([`IsExponentiallyStable.isAsymptoticallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.IsExponentiallyStable.isAsymptoticallyStable)), and so does global asymptotic stability. Each of them implies Lyapunov stability.

### Notable definitions and infrastructure

- **Forward solutions** ([`forwardSolutions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.forwardSolutions)): the curves that solve `x' = f(x)` on `[0, ∞)`. Every stability notion quantifies over them, and they can be restarted at later times.
- **Existence from an a priori bound** ([`ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/APrioriBound.html#ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact)): suppose a `C¹` field on a Banach space has a compact set containing every solution from a given point on every bounded interval. Then a solution exists on `[0, ∞)`. Backward and two-sided versions sit beside it. This is the existence half of the PopulationDynamics 2.1 contract, which earlier reports listed as missing, and the Lyapunov arguments of 3.1, 3.4 and 5.2 need it.
- **Complete orbits inside a set** ([`completeOrbitSet`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/CompleteOrbit.html#TauCeti.completeOrbitSet)): the points on a solution that is defined for all real times and stays in the set. LaSalle's principle will be stated as attraction to this set. So far only containment and monotonicity are proved.

### Roadmap coverage

**Layer 1** is partial.
- 1.1, 1.3 and 1.4 are done.
- 1.2 has its definition, the fact that a stable point is an equilibrium, and the escape characterisation of instability. That characterisation keeps "no forward solution" as a separate case. It does not fold that case into escape, as the roadmap's `C¹` statement does.
- What remains in 1.2 is that the origin of `x' = a x` is stable exactly when `a ≤ 0`. A search of the library finds no such result.

**Layer 2** is partial. 2.1 has its definition, containment and monotonicity. Invariance, and maximality when `S` is compact, have not landed. Nothing in the library gives 2.2 for forward solutions, though it has general results on ω-limit sets of flows and curves, including the intersection-of-closures description that 2.2's route uses.

**Layers 3, 4 and 5** are untouched. The library has nothing under the roadmap's names for Lyapunov's theorems, LaSalle's principle, Barbashin–Krasovskii, Chetaev or the linearization theorems.

## The frontier

- **ω-limit sets of bounded solutions (2.2)**: prove that the ω-limit set is nonempty and compact, that it consists of complete orbits, and that the solution eventually stays within every `ε` of it. Uniqueness is proved here, and existence from a compact bound is now in the library, so the remaining work is the Picard–Lindelöf continuity argument. This is the key input to 3.2–3.4.
- **Lyapunov's stability theorem (3.1)**: its prerequisites are all available, so the antitone `V ∘ γ` argument together with existence from a compact bound should give it. It is the first headline theorem within reach.
- **Chetaev's instability theorem (4.1)**: needs only 1.2 and calculus, not Layer 2. The new escape characterisation gives it the statement it must prove, so it can proceed in parallel with Layer 2.
- **Finish 1.2**: prove that the origin of `x' = a x` is stable exactly when `a ≤ 0`. Optionally, sharpen the instability characterisation for `C¹` fields so that its "no forward solution" case becomes escape.
- **Finish 2.1**: prove that `completeOrbitSet` is invariant for a `C¹` field and is the largest invariant subset when `S` is compact. The second needs the global existence theorem, which is now available.
