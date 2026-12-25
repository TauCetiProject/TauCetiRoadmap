<!--tauceti-status:v1 {"roadmap":"HypergradientsAndBilevelOptimization","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: the local branch of a nondegenerate minimizer, with its derivative, hypergradient and local uniqueness (uniform quadratic growth is done)","state":"partial"},{"id":"Layer 2","remaining":"2.2 hypergradient at an approximate inner solution and 2.3 Lipschitz hypergradient","state":"partial"},{"id":"Layer 3","remaining":"3.2 unrolled error, 3.3 truncated Neumann error, 3.4 unrolling from a fixed point, 3.5 DARTS bounds; unrolled and neumannHypergradient undefined","state":"partial"}],"readme_sha":"d7fa2f6429d9f9cc6c8dc8799277af4c2645d23dc72fe80065c23995357ba3bc","roadmap":"HypergradientsAndBilevelOptimization","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: HypergradientsAndBilevelOptimization

This file documents the status of the HypergradientsAndBilevelOptimization roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The exact hypergradients for both fixed-point inner problems (1.1) and strongly convex inner problems (1.2) are proved. Every layer is now partial. Still open are the nondegenerate local branch (1.3), the two hypergradient error bounds of Layer 2, and the iterative, Neumann and DARTS approximations of Layer 3.

### Named results

- **The fixed-point hypergradient** — when the inner solution is the fixed point of a uniform contraction, the outer objective has derivative `∂_λ E + ∂_w E (1 − ∂_w Φ)⁻¹ ∂_λ Φ`, where the inverse has norm at most `1/(1 − q)` ([`TauCeti.hasFDerivAt_comp_fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#TauCeti.hasFDerivAt_comp_fixedPointMap)).
- **The derivative of a strongly convex minimizer** — if the slices are `μ`-strongly convex near the parameter and the stationarity map is differentiable at the minimizer, the minimizer has derivative `−(∂²_ww g)⁻¹ ∘ ∂²_λw g` ([`TauCeti.hasFDerivAt_argmin_of_strongConvexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#TauCeti.hasFDerivAt_argmin_of_strongConvexOn)).
- **The implicit hypergradient** — under the same hypotheses, `λ ↦ E(λ, w(λ))` has derivative `∂_λ E − ∂_w E ∘ (∂²_ww g)⁻¹ ∘ ∂²_λw g` ([`TauCeti.hasFDerivAt_comp_argmin_of_strongConvexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#TauCeti.hasFDerivAt_comp_argmin_of_strongConvexOn)).
- **Lipschitz dependence of the minimizer** — if the weight derivatives vary `C`-Lipschitzly in the parameter, the minimizer of a `μ`-strongly convex family is `C/μ`-Lipschitz ([`TauCeti.norm_argmin_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Function/ParametricMinimizer.html#TauCeti.norm_argmin_sub_le)).
- **The gradient step is a contraction** — for a `μ`-strongly convex `K`-smooth function, the step of size `η` is a contraction with constant `max |1 − ημ| |1 − ηK|` for every `ηK < 2`. This is the full range of step sizes ([`StrongConvexOn.contractingWith_gradientStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/StrongConvex.html#StrongConvexOn.contractingWith_gradientStep)).

### Notable definitions and infrastructure

- **The solution map of a family of contractions** ([`TauCeti.fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Contracting.html#TauCeti.fixedPointMap)) is a genuine function with no choice involved. The iterative-differentiation and DARTS bounds of Layer 3 are stated against it.
- **Coercivity of the weight Hessian** ([`StrongConvexOn.le_spatialFDeriv_stationarityMap_self`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#StrongConvexOn.le_spatialFDeriv_stationarityMap_self)) gives `μ‖v‖² ≤ ∂²_ww g v v` at any point where the slice is strongly convex nearby, not only at the minimizer, and [the `1/μ` inverse bound](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#StrongConvexOn.norm_inverse_spatialFDeriv_stationarityMap_le) follows from it. This is the pointwise estimate that 2.2 needs at an approximate solution.
- **Uniform quadratic growth near a nondegenerate critical point** ([`ContDiffAt.exists_eventually_quadratic_growth_of_fderiv_fderiv_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LocalExtr/UniformQuadraticGrowth.html#ContDiffAt.exists_eventually_quadratic_growth_of_fderiv_fderiv_pos)): for a `C²` family in finite dimension whose Hessian at `(λ₀, w₀)` is positive definite, nearby critical points satisfy a quadratic growth bound with a uniform constant. This is the growth clause of 1.3.

### Roadmap coverage

Layer 1 is done except for 1.3. Milestones 1.1 and 1.2 are proved in full, and 1.2 only needs the stationarity map to be differentiable at the point, which `C²` implies. For 1.3 the tree has the uniform quadratic growth, but not the branch `exists_branch_of_hessian_pos` with its derivative, its hypergradient and its local uniqueness. Layer 2 is partial: 2.1 is done, and the tree has no `norm_implicitHypergradient_sub_le` (2.2) and no `norm_hypergradient_sub_le` (2.3). Layer 3 is partial: 3.1 is done. For 3.2, the recursion lemma is in place as a [discrete Grönwall inequality](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Discrete.html#TauCeti.discrete_gronwall_mul_add_pow_mul), and so is the linearized fixed-point equation `D = ∂₁Φ + ∂₂Φ ∘ D`. The tree has no `unrolled`, no `neumannHypergradient` and no DARTS bound, so 3.2–3.5 are not proved.

## The frontier

- **The local branch of a nondegenerate minimizer (1.3).** The uniform quadratic growth is in the tree. What remains is to apply the implicit function theorem to [`TauCeti.stationarityMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#TauCeti.stationarityMap), giving the branch, its derivative, its hypergradient and local uniqueness, much as in the proof of 1.2.
- **Unrolling from a fixed point (3.4).** The definitions `unrolled` and `neumannHypergradient` have to be introduced. After that, the claim is an induction on the chain rule that uses only 1.1.
- **Iterative differentiation error (3.2).** The Grönwall recursion and the linearized fixed-point equation are available. What remains is `unrolled`, the recursion for `‖w_t′ − w′‖`, and the three-term splitting of `F_t′ − F′`.
- **The hypergradient at an approximate inner solution (2.2), then its Lipschitz bound (2.3).** Pointwise coercivity and the `1/μ` inverse bound are proved, so 2.2 is the four-term decomposition with the resolvent identity. 2.3 then combines 2.1, which is done, with that decomposition.
- **The truncated Neumann series and DARTS (3.3, 3.5).** 3.5 now has the contraction of 3.1. Both are waiting on the definition `neumannHypergradient`, and 3.5 also needs 3.4.
