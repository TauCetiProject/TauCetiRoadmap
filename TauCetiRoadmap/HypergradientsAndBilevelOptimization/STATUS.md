<!--tauceti-status:v1 {"roadmap":"HypergradientsAndBilevelOptimization","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 strongly convex argmin derivative (stationarityMap, implicitHypergradient) and 1.3 local branch of a nondegenerate minimizer","state":"partial"},{"id":"Layer 2","remaining":"2.1 Lipschitz argmin, 2.2 hypergradient at an approximate solution, 2.3 Lipschitz hypergradient; all need 1.2","state":"untouched"},{"id":"Layer 3","remaining":"3.1 full-range gradient-step contraction, 3.2 unrolled error, 3.3 truncated Neumann error, 3.4 unrolling from a fixed point, 3.5 DARTS bounds","state":"untouched"}],"readme_sha":"d7fa2f6429d9f9cc6c8dc8799277af4c2645d23dc72fe80065c23995357ba3bc","roadmap":"HypergradientsAndBilevelOptimization","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: HypergradientsAndBilevelOptimization

This file documents the status of the HypergradientsAndBilevelOptimization roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The exact hypergradient for fixed-point inner problems (milestone 1.1) is proved. Nothing else in the roadmap is proved yet: the strongly convex and nondegenerate inner problems of Layer 1, the Lipschitz bounds of Layer 2, and the approximation error bounds of Layer 3 have not begun.

### Named results

- **Differentiability of a parametrized fixed point.** If every slice of the family is a `q`-contraction and the family is differentiable at the fixed point, then the solution map is differentiable there, and its derivative is `(1 − ∂_w Φ)⁻¹ ∘ ∂_λ Φ` ([`TauCeti.hasFDerivAt_fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#TauCeti.hasFDerivAt_fixedPointMap)).
- **The fixed-point hypergradient.** The outer objective along the inner solution has derivative `∂_λ E + ∂_w E (1 − ∂_w Φ)⁻¹ ∂_λ Φ` ([`TauCeti.hasFDerivAt_comp_fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#TauCeti.hasFDerivAt_comp_fixedPointMap)).
- **The adjoint form.** Any solution `v` of `v ∘ (1 − ∂_w Φ) = ∂_w E` gives the hypergradient as `∂_λ E + v ∘ ∂_λ Φ`. This is the form used by implicit-differentiation solvers ([`TauCeti.hasFDerivAt_comp_fixedPointMap_of_comp_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#TauCeti.hasFDerivAt_comp_fixedPointMap_of_comp_eq)).
- **The amplification bound.** The inverse of the identity minus the weight derivative has norm at most `1/(1 − q)`, so the fixed point's sensitivity is at most `‖∂_λ Φ‖/(1 − q)` ([`ContractingWith.norm_inverse_one_sub_spatialFDeriv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#ContractingWith.norm_inverse_one_sub_spatialFDeriv_le), [`TauCeti.norm_fderiv_fixedPointMap_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#TauCeti.norm_fderiv_fixedPointMap_le)).

### Notable definitions and infrastructure

- **The solution map of a family of contractions** ([`TauCeti.fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Contracting.html#TauCeti.fixedPointMap)) sends each hyperparameter to the Banach fixed point of its slice, so it is a genuine function with no choice involved. Layer 3's iterative differentiation (3.2) and DARTS bounds (3.5) are stated against it.
- **A Neumann-type bound for operators** ([`ContinuousLinearMap.norm_inverse_one_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Spectrum.html#ContinuousLinearMap.norm_inverse_one_sub_le)): the inverse of the identity minus a contraction has norm at most `1/(1 − q)`. The truncated Neumann bound (3.3) will reuse it.

### Roadmap coverage

Layer 1 is partial. Milestone 1.1 is done in full: the invertibility and norm bound, the derivative of the fixed point, and the hypergradient in direct and adjoint form. The tree index has no strongly convex argmin derivative (`hasFDerivAt_argmin_of_strongConvexOn`, with `stationarityMap` and `implicitHypergradient`) for 1.2, and no local branch of a nondegenerate minimizer (`exists_branch_of_hessian_pos`) for 1.3. Layers 2 and 3 are untouched. I searched the tree index for each of their named results (the Lipschitz argmin bound, both hypergradient error bounds, `unrolled`, `neumannHypergradient`, the DARTS bounds) and found none. Tau Ceti already has a Lipschitz bound for the gradient step of a strongly convex function, but only for step sizes with `h(m + L) ≤ 2` ([`StrongConvexOn.lipschitzWith_sub_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cocoercive.html#StrongConvexOn.lipschitzWith_sub_smul)). That is the restricted range of 3.1, not the full range `αK < 2` that 3.1 asks for.

## The frontier

- **Unrolled differentiation from a fixed point (3.4).** The derivative of the `t`-th iterate started at a fixed point is the `t`-term Neumann sum. The proof is an induction on the chain rule and needs only 1.1, which is in place. The definitions `unrolled` and `neumannHypergradient` still have to be introduced.
- **Iterative differentiation error (3.2).** The bound `(c₁ + c₃) qᵗ + c₂ t q^(t−1)` builds on the fixed-point derivative and the `1/(1 − q)` bound, both now available. The remaining work is the recursion lemma for `u_k ≤ q u_(k−1) + τ_(k−1)` and the three-term splitting.
- **Strongly convex inner problems (1.2).** This needs a coercivity step, showing that the Hessian of a `μ`-strongly convex `C²` function satisfies `H v v ≥ μ‖v‖²`, followed by Lax–Milgram and the implicit function theorem applied to `stationarityMap`. All of Layer 2 depends on it.
- **The gradient step as a contraction on the full range (3.1).** The existing bound covers only `h(m + L) ≤ 2`. The roadmap's constant `max |1 − αμ| |1 − αK|` for every `αK < 2` still needs the cocoercivity argument it describes. This step is a prerequisite for 3.5.
- **The local branch of a nondegenerate minimizer (1.3).** The second-order sufficient condition it relies on, [`TauCeti.NonlinearProgramming.exists_quadratic_growth_of_lagrangianHessian_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/NonlinearProgramming/SecondOrderSufficient.html#TauCeti.NonlinearProgramming.exists_quadratic_growth_of_lagrangianHessian_pos), is in the tree. The branch, its derivative and its quadratic growth are not.
