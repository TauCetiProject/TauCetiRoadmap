<!--tauceti-status:v1 {"roadmap":"LyapunovStabilityOfODEs","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: origin of x' = a x stable iff a ≤ 0, and instability characterised by solutions leaving an ε-ball","state":"partial"},{"id":"Layer 2","remaining":"invariance and compact maximality of completeOrbitSet (2.1); the ω-limit set of a bounded solution (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c49e6753f12e9f7733ad223366910dff33f13075c322c947834198dae938127f","roadmap":"LyapunovStabilityOfODEs","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: LyapunovStabilityOfODEs

This file documents the status of the LyapunovStabilityOfODEs roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definitions are in place: forward solutions and the four notions of stability, with existence of solutions built into each. Layer 1 is done apart from two results of its 1.2. Layer 2 has only its first definition, and none of the four headline theorems has started: Lyapunov's direct method, LaSalle's principle, Chetaev's theorem and the indirect method.

### Named results

- **Stability of the scalar linear field**: for `x' = a x` on a nontrivial real normed space, the origin is exponentially stable exactly when `a < 0` ([`isExponentiallyStable_const_smul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Linear.html#TauCeti.isExponentiallyStable_const_smul_iff)), and the same holds for asymptotic stability ([`isAsymptoticallyStable_const_smul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Linear.html#TauCeti.isAsymptoticallyStable_const_smul_iff)).
- **Uniqueness of forward solutions**: two forward solutions from one point agree at all nonnegative times if the field is `C¹` at the points the first one visits ([`eqOn_of_mem_forwardSolutions_of_contDiffAt`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt)). There is also a locally Lipschitz version ([`eqOn_of_mem_forwardSolutions_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.eqOn_of_mem_forwardSolutions_of_lipschitzOnWith)). This half of the roadmap's PopulationDynamics 2.1 contract is now proved here.
- **The hierarchy of stability notions**: exponential stability implies asymptotic stability ([`IsExponentiallyStable.isAsymptoticallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.IsExponentiallyStable.isAsymptoticallyStable)), and so does global asymptotic stability ([`IsGloballyAsymptoticallyStable.isAsymptoticallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.IsGloballyAsymptoticallyStable.isAsymptoticallyStable)). Each of these implies Lyapunov stability.

### Notable definitions and infrastructure

- **Forward solutions** ([`forwardSolutions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.forwardSolutions)): the curves that solve `x' = f(x)` on `[0, ∞)` from a given point. Every stability notion quantifies over them, and they can be restarted at later times, which is what the Lyapunov arguments of Layer 3 will use.
- **Asymptotic and exponential stability** ([`IsAsymptoticallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.IsAsymptoticallyStable), [`IsExponentiallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/Basic.html#TauCeti.IsExponentiallyStable)): each requires forward solutions to exist from every nearby point, so a field with finite-time blow-up is never stable. These are the conclusions of the direct and indirect methods.
- **Complete orbits inside a set** ([`completeOrbitSet`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LyapunovStability/CompleteOrbit.html#TauCeti.completeOrbitSet)): the points that lie on a solution defined for all real times and staying in the set. LaSalle's principle will be stated as attraction to this set. So far only containment and monotonicity are proved.

### Roadmap coverage

**Layer 1** is partial.
- 1.1 is done.
- 1.3 and 1.4 are done, including the `a < 0` criterion for the scalar field.
- In 1.2, the definition of Lyapunov stability and the fact that a stable point is an equilibrium exist in the library, but these files do not show when they landed. Two results of 1.2 have not landed: that `x' = a x` has the origin stable exactly when `a ≤ 0`, and the characterisation of instability by solutions that move away.

**Layer 2** is partial. 2.1 has its definition, containment and monotonicity, but not invariance or maximality for compact sets. 2.2, the ω-limit set of a bounded solution, is untouched.

**Layers 3, 4 and 5** are untouched.

## The frontier

- **ω-limit sets of bounded solutions (2.2)**: show that the ω-limit set is nonempty and compact, that it is made of complete orbits, and that the solution is eventually within every `ε` of it. This is the key input for 3.2–3.4. It needs the local Lipschitz flow from Mathlib's Picard–Lindelöf and the uniqueness result already proved here.
- **Existence of forward solutions from a compact bound**: the remaining half of the PopulationDynamics 2.1 contract. Each Lyapunov argument in 3.1, 3.4 and 5.2 needs it to produce the forward solution its stability notion demands. It has not appeared in this roadmap's files.
- **Lyapunov's stability theorem (3.1)**: once existence is available, this follows from the antitone `V ∘ γ` argument. It is the first headline theorem within reach.
- **Chetaev's instability theorem (4.1)**: needs only Layer 1's 1.2 and Mathlib calculus, not Layer 2, so it can proceed in parallel.
- **Finish 1.2 and 2.1**: the scalar criterion `a ≤ 0` for Lyapunov stability, the instability characterisation, and invariance of `completeOrbitSet` for a `C¹` field.
