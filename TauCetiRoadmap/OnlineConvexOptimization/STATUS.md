<!--tauceti-status:v1 {"roadmap":"OnlineConvexOptimization","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2: Hedge's strategy is the unique minimizer of the entropic FTRL objective over the simplex","state":"partial"},{"id":"Layer 4","remaining":"Bregman divergences with the three-point identity and lower bound, then the mirror-descent regret bound","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"1a62fa3b6ce472eaca7a245b748a9d3bfa34b7e5f88dd13407c153f4cd161da3","roadmap":"OnlineConvexOptimization","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: OnlineConvexOptimization

This file documents the status of the OnlineConvexOptimization roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: regret and the projection inequality, online gradient descent, the online-to-batch conversion, and the lower bound. Follow the regularized leader has its regret bound but not its identification with Hedge. Mirror descent has not begun.

### Named results

- **The D G √T bound for online gradient descent** — with the constant step D/(G√T), projected gradient descent on a complete convex set has regret at most D G √T after T rounds; [`regret_ogd_le_mul_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/GradientDescent.html#TauCeti.OnlineConvexOptimization.regret_ogd_le_mul_sqrt). Companions give [(3/2) D G √T for steps that need no knowledge of the horizon](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/GradientDescent.html#TauCeti.OnlineConvexOptimization.regret_ogd_le_three_halves) and [G²(1 + log T)/(2α) for α-strongly convex losses](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/GradientDescent.html#TauCeti.OnlineConvexOptimization.regret_ogd_le_mul_one_add_log). The strongly convex case assumes the quadratic lower bound only at the comparator.
- **The regret bound of follow the regularized leader** — with a μ-strongly convex regularizer ψ, regret is at most (ψ u − ψ(x 0))/η + (η/(2μ)) ∑ ‖g t‖², with dual norms in a real normed space; [`regret_le_of_isFTRL`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/FollowTheRegularizedLeader.html#TauCeti.OnlineConvexOptimization.regret_le_of_isFTRL).
- **The online-to-batch conversion** — if each sample is independent of what the current play depends on, the expected risk of the weighted average of the plays exceeds the comparator's risk by at most the expected regret divided by the total weight; [`integral_risk_weightedAverage_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/OnlineToBatch.html#TauCeti.OnlineConvexOptimization.integral_risk_weightedAverage_le).
- **The lower bound for online linear optimization** — every deterministic strategy can be forced, by gradients of norm at most L, to regret at least L‖v − w‖√(T/8) against v or against w; [`exists_regret_ge`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/LowerBound.html#TauCeti.OnlineConvexOptimization.exists_regret_ge).
- **Khintchine's inequality for p = 1 with equal coefficients and Szarek's constant** — the mean of |ε₁ + ⋯ + εₙ| over all sign vectors is at least √(n/2), with equality at n = 2; [`sqrt_card_div_two_le_expect_abs_sum_units`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/RademacherSum/SimpleRandomWalk.html#TauCeti.sqrt_card_div_two_le_expect_abs_sum_units).

### Notable definitions and infrastructure

- **The metric projection** — [`metricProj`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/MetricProj.html#TauCeti.metricProj) chooses a nearest point when one exists. Its [projection inequality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/MetricProj.html#TauCeti.norm_metricProj_sub_sq_add_norm_sub_metricProj_sq_le) and [variational characterization](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/MetricProj.html#TauCeti.metricProj_eq_iff) give gradient descent its one-step inequality.
- **Regret and its linearization** — [`regret`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/Regret.html#TauCeti.OnlineConvexOptimization.regret) and [the reduction to linear losses with a modulus term](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/Regret.html#TauCeti.OnlineConvexOptimization.regret_le_sum_apply_sub_sub) are what every upper bound uses, both in inner product spaces and with continuous linear functionals.
- **Well-posedness of follow the regularized leader** — [`existsUnique_isFTRL`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/Online/FollowTheRegularizedLeader.html#TauCeti.OnlineConvexOptimization.existsUnique_isFTRL) shows that the iterates exist and are unique on a nonempty complete set when the regularizer is lower semicontinuous and strongly convex. The roadmap only remarked on this, and only in the compact case.

### Roadmap coverage

Layers 1, 2, 5 and 6 are done. That covers regret with its linearization, the projection inequality, online gradient descent under constant, non-increasing and strongly convex step schedules, the online-to-batch conversion, the random-walk estimate and the lower bound. Layer 3 is partial: 3.1 is proved, and 3.2 has not started. That section would show that Hedge's strategy is the unique minimizer of the entropic objective over the simplex. Layer 4 is untouched: no Bregman divergence and no mirror-descent bound have landed. The roadmap's worked examples are not established by the material here.

## The frontier

- **Bregman divergences (4.1)** — define the divergence, then prove the three-point identity and the lower bound (m/2)‖u − v‖² from Tau Ceti's first-order inequality for strong convexity. Nothing else in the roadmap is needed first.
- **The regret bound of mirror descent (4.2)** — the predicate for mirror-descent iterates and the bound B_ψ(u, x 0)/η + (η/(2μ)) ∑ ‖g t‖², assuming differentiability at the iterates. It needs 4.1, and it reuses the linearization that has already landed.
- **Hedge as entropic follow the regularized leader (3.2)** — show that Hedge against the payoffs −g is the unique minimizer of the negative entropy plus the cumulative linear loss over the simplex. The roadmap routes this through Tau Ceti's Fenchel–Young inequality for the relative-entropy integrand, with the simplex and Hedge restated from RegretMinimizationAndEquilibria.
