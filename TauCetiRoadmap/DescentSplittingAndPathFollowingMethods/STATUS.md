<!--tauceti-status:v1 {"roadmap":"DescentSplittingAndPathFollowingMethods","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"BFGS convergence to the minimizer under Assumption 6.1 (Theorem 6.5) and superlinear convergence via the Dennis–Moré condition (Theorem 6.6)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"weak convergence of the PDHG iterates to a saddle point (pdhg_weakTendsto)","state":"partial"},{"id":"Layer 8","remaining":"the Newton decrement results (8.4), the approximate-centering gap (8.6) and short-step path following (8.7)","state":"partial"}],"readme_sha":"c75326eefbc8e3a8b61a4ad264883e0d3cf804069ee3c8b6af80bd9ebb82f7ff","roadmap":"DescentSplittingAndPathFollowingMethods","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: DescentSplittingAndPathFollowingMethods

This file documents the status of the DescentSplittingAndPathFollowingMethods roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the eight layers are done: line searches, trust regions, lower complexity bounds, monotone operators and resolvents, and fixed-point and splitting iterations. Three are partial. For BFGS, the convergence theorems themselves are still missing. For the primal–dual hybrid gradient method, the gap bound is proved but weak convergence is not. For path following, everything from the Newton decrement onward has not begun.

### Named results

- **The Douglas–Rachford algorithm**: for two maximal monotone operators whose sum has a zero, the relaxed Douglas–Rachford sequence converges weakly, and its shadow converges weakly to a zero of the sum ([`douglasRachford_weakTendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/DouglasRachford.html#Maximal.douglasRachford_weakTendsto); Bauschke–Combettes, Theorem 26.11). The [proximal-point](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ProximalPoint.html#Maximal.proximalPoint_weakTendsto) and [forward–backward](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ForwardBackward.html#Maximal.forwardBackward_weakTendsto) theorems sit beside it.
- **Minty's theorem**: in a real Hilbert space, a monotone graph is maximal exactly when Id + Γ is onto ([`maximal_isMonotoneSet_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Minty.html#TauCeti.maximal_isMonotoneSet_iff); Bauschke–Combettes, Theorem 21.1).
- **The ergodic gap bound for PDHG**: when τσ‖K‖² ≤ 1, the saddle-function gap at the averaged primal–dual iterates is at most (‖x − x⁰‖²/τ + ‖y − y⁰‖²/σ)/k ([`pdhg_gap_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PrimalDualHybridGradient.html#TauCeti.pdhg_gap_le); Chambolle–Pock, Theorem 5.1, with h = 0).
- **Nesterov's lower bound for strongly convex functions**: on ℓ², some smooth μ-strongly convex function with L-Lipschitz gradient keeps every span method at a distance from its minimizer of order qᵏR, with q = (√κ − 1)/(√κ + 1) ([`exists_lowerBound_strongConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/StrongConvexLowerBound.html#TauCeti.exists_lowerBound_strongConvex); Nesterov, Theorem 2.1.13). Its smooth convex companion is [`exists_lowerBound_smoothConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LowerComplexityBound.html#TauCeti.exists_lowerBound_smoothConvex).
- **Global convergence of trust-region methods**: for 0 < η < 1/4, with bounded model Hessians and a fixed fraction of the Cauchy decrease, ∇f(xₖ) → 0 along every run ([`IsTrustRegionRun.tendsto_norm_gradient`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/TrustRegion/Convergence.html#TauCeti.IsTrustRegionRun.tendsto_norm_gradient); Nocedal–Wright, Theorem 4.6).

### Notable definitions and infrastructure

- **Resolvents of monotone graphs.** For a maximal monotone graph, the [`resolvent`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Resolvent.html#TauCeti.resolvent) is everywhere defined and firmly nonexpansive. [Proximal maps are exactly the resolvents of subdifferential graphs](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/ProximalMap/Basic.html#TauCeti.resolvent_subdifferential_eq_prox). This lets the splitting theorems of Layer 6 apply directly to proximal algorithms, and it is what PDHG is built from.
- **BFGS runs.** [`IsBFGSRun`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/BFGS.html#TauCeti.IsBFGSRun) is Algorithm 6.1 written as a predicate on sequences. Its matrices stay positive definite along a run. Under bounded curvature ratios, a run [comes arbitrarily close to stationarity](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/BFGS.html#TauCeti.IsBFGSRun.frequently_norm_gradient_lt), by the trace–log-determinant argument. The convergence theorems of Layer 3 will be stated against this predicate.
- **Self-concordant barriers.** [`IsSelfConcordantBarrier`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Barrier/Basic.html#TauCeti.IsSelfConcordantBarrier) comes with its calculus, the logarithmic barrier of a polyhedron and the barrier inequality. It also gives the [gap on the central path](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Barrier/Basic.html#TauCeti.centralPath_gap): a minimizer of t·c + F is within ν/t of optimal.

### Roadmap coverage

**Done.** Layers 1, 2, 4, 5 and 6 are done:
- Layer 4 has both of Nesterov's lower bounds.
- Layer 5 has the single list of [equivalent characterizations of firm nonexpansiveness](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/FirmlyNonexpansive.html#TauCeti.firmlyNonexpansiveOn_tfae), Minty's theorem, resolvents and their converse, and the identification of proximal maps with resolvents. The last of these is in the tree index, although earlier reports listed it as missing.
- Layer 6 has Fejér monotonicity, the Krasnosel'skiĭ–Mann theorem and all three splitting theorems.

**Partial.** Layers 3, 7 and 8 are partial:
- Layer 3 has 3.1 and, in 3.2, positive definiteness along a run, the liminf form of stationarity, and the unit step under the Dennis–Moré condition. It lacks two headlines of 3.2: convergence to the minimizer on a strongly convex level set (`IsBFGSRun.tendsto_isMin`), and superlinear convergence from Assumption 6.2 (`IsBFGSRun.superlinear`).
- Layer 7 has the ergodic gap bound, but not weak convergence (`pdhg_weakTendsto`).
- Layer 8 has 8.1–8.3, 8.5 and the central-path half of 8.6. It lacks 8.4, the approximate-centering gap and 8.7.

## The frontier

- **Weak convergence of PDHG (Layer 7)**: what remains is to show that PDHG is the proximal-point iteration in the primal–dual metric and to conclude by Fejér monotonicity. The [Fejér theorem for a coercive metric](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/WeakSpace/FejerMonotone.html#IsCoercive.exists_weakTendsto_of_fejer) and the [metric's quadratic form](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/PrimalDualHybridGradient.html#TauCeti.pdhgNormSq) are already in place. Coercivity needs τσ‖K‖² < 1.
- **Global convergence of BFGS (3.2, Theorem 6.5)**: the liminf statement holds under bounded curvature ratios. Two steps remain: deriving those bounds from the strongly convex level-set assumption, and upgrading the result to convergence of the iterates to the minimizer.
- **Superlinear convergence of BFGS (3.2, Theorem 6.6)**: the [unit step along a run](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/BFGS.html#TauCeti.IsBFGSRun.eventually_isWolfeStep_one_and_superlinear) is proved with the Dennis–Moré condition as a hypothesis. What remains is to prove that BFGS satisfies that condition under a Hessian that is Lipschitz at x⋆.
- **Newton decrement and short-step path following (8.4, 8.6, 8.7)**: the tree index has no Newton decrement and no dual local norm. The small-decrement theorems, the approximate-centering gap and `pathFollowingSeq_spec` all depend on them.
