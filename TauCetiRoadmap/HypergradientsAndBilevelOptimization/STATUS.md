<!--tauceti-status:v1 {"roadmap":"HypergradientsAndBilevelOptimization","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: the nondegenerate branch with its derivative and hypergradient (exists_branch_of_hessian_pos); quadratic growth and a critical section exist","state":"partial"},{"id":"Layer 2","remaining":"2.2 hypergradient at an approximate inner solution and 2.3 Lipschitz hypergradient","state":"partial"},{"id":"Layer 3","remaining":"3.2 unrolled error from 0; 3.3 at the hypergradient level; 3.5 assembled for strongly convex smooth losses","state":"partial"}],"readme_sha":"d7fa2f6429d9f9cc6c8dc8799277af4c2645d23dc72fe80065c23995357ba3bc","roadmap":"HypergradientsAndBilevelOptimization","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: HypergradientsAndBilevelOptimization

This file documents the status of the HypergradientsAndBilevelOptimization roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The exact hypergradients for fixed-point inner problems and for strongly convex inner problems are proved (1.1, 1.2). So are the contraction of the gradient step, unrolling from a fixed point, and DARTS' error bounds for general contraction families. All three layers are partial. Still open are the nondegenerate local branch (1.3), the approximate-solution and Lipschitz bounds of Layer 2 (2.2, 2.3), and the iterative-differentiation and truncated-Neumann hypergradient errors (3.2, 3.3).

### Named results

- **The fixed-point hypergradient** — when the inner solution is the fixed point of a uniform `q`-contraction, the outer objective has derivative `∂_λ E + ∂_w E (1 − ∂_w Φ)⁻¹ ∂_λ Φ`, and the inverse has norm at most `1/(1 − q)` ([`TauCeti.hasFDerivAt_comp_fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Contracting.html#TauCeti.hasFDerivAt_comp_fixedPointMap)).
- **The implicit hypergradient** — for `μ`-strongly convex slices, `λ ↦ E(λ, w(λ))` has derivative `∂_λ E − ∂_w E ∘ (∂²_ww g)⁻¹ ∘ ∂²_λw g` ([`TauCeti.hasFDerivAt_comp_argmin_of_strongConvexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#TauCeti.hasFDerivAt_comp_argmin_of_strongConvexOn)).
- **The gradient step is a contraction** — for a `μ`-strongly convex, `K`-smooth function, the step of size `η` has contraction constant `max |1 − ημ| |1 − ηK|`, for every `ηK < 2` ([`StrongConvexOn.contractingWith_gradientStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/StrongConvex.html#StrongConvexOn.contractingWith_gradientStep)).
- **Unrolling from a fixed point is the truncated Neumann series** — started at a fixed point, differentiating through `n` iterates gives the hypergradient with `(1 − ∂_w Φ)⁻¹` replaced by `Σ_{j<n} (∂_w Φ)^j` ([`Function.IsFixedPt.hasFDerivAt_comp_unrolled`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Unrolled.html#Function.IsFixedPt.hasFDerivAt_comp_unrolled)).
- **DARTS' error bounds** — for a family of `q`-contractions, the one-step architecture gradient is within `‖∂_w E‖ q ‖∂_λ Φ‖/(1 − q)` of the hypergradient ([`TauCeti.norm_fderiv_comp_apply_fixedPointMap_sub_fderiv_comp_fixedPointMap_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Darts.html#TauCeti.norm_fderiv_comp_apply_fixedPointMap_sub_fderiv_comp_fixedPointMap_le)). The first-order gradient is within the same bound without the factor `q` ([`TauCeti.norm_fderiv_comp_inl_sub_fderiv_comp_fixedPointMap_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Darts.html#TauCeti.norm_fderiv_comp_inl_sub_fderiv_comp_fixedPointMap_le)). Both are attained on DARTS' Figure 2 example.

### Notable definitions and infrastructure

- **The solution map of a family of contractions** ([`TauCeti.fixedPointMap`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Contracting.html#TauCeti.fixedPointMap)) is a genuine function, with no choice involved. For gradient steps, its value [is any local minimizer](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/GradientDescent/Parametric.html#TauCeti.fixedPointMap_gradientStep_slice_eq_of_isLocalMin).
- **The truncated Neumann hypergradient** ([`TauCeti.neumannHypergradient`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Unrolled.html#TauCeti.neumannHypergradient)), together with [`TauCeti.unrolled`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Unrolled.html#TauCeti.unrolled), is the common language of 3.2–3.5. With zero terms it is the first-order gradient, and with one term it is the one-step gradient.
- **Coercivity of the weight Hessian** ([`StrongConvexOn.le_spatialFDeriv_stationarityMap_self`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ImplicitFunction/Argmin.html#StrongConvexOn.le_spatialFDeriv_stationarityMap_self)) gives `μ‖v‖² ≤ ∂²_ww g v v` wherever the slice is strongly convex nearby. This includes approximate solutions, as 2.2 needs.

### Roadmap coverage

**Layer 1** is partial. Milestones 1.1 and 1.2 are proved, with their Checks. For 1.3 the tree has uniform quadratic growth near a nondegenerate critical point, a section of critical points for `C^{n+1}` families with invertible Hessian, and the tilted-double-well Checks. It has no theorem stating the branch together with its derivative `−(∂²_ww g)⁻¹ ∘ ∂²_λw g` and the hypergradient along it.

**Layer 2** is partial. Milestone 2.1 is proved, and its sharpness and `μ > 0` Checks are theorems. The tree has neither 2.2 nor 2.3.

**Layer 3** is partial. Milestones 3.1 and 3.4 are done. Milestone 3.5 is proved for general contraction families, with the gradient-step bridge in place, but not assembled as one theorem for strongly convex, smooth losses. For 3.3, the tree has the truncated-series bound for the derivative of the fixed point at an approximate point, but not the bound for the hypergradient. Milestone 3.2 is not proved.

## The frontier

- **DARTS for strongly convex losses (3.5).** Every ingredient is proved. What remains is to chain them into one statement for `C²` strongly convex, `K`-smooth training losses.
- **The truncated Neumann hypergradient error (3.3).** The bound for the derivative of the fixed point at a point `ρD`-close to `w(λ)` is proved. What remains is the split with `∂_λ E` and `∂_w E` that turns it into the bound `(c₁ + c₂ (1 − q^k)/(1 − q)) ρ + c₃ q^k` for `neumannHypergradient`.
- **Iterative differentiation from `0` (3.2).** `unrolled` and the discrete Grönwall recursion are available. What remains is the recursion for `‖w_t′ − w′‖` when the start is not a fixed point, and the three-term split of `F_t′ − F′`.
- **The local branch of a nondegenerate minimizer (1.3).** Quadratic growth and a critical section are in the tree. What remains is the branch with its derivative and hypergradient from the implicit function theorem applied to the stationarity map, as in the proof of 1.2.
- **The hypergradient at an approximate inner solution (2.2), then its Lipschitz bound (2.3).** Pointwise coercivity and the `1/μ` inverse bound are proved. 2.2 is the four-term decomposition with the resolvent identity, and 2.3 combines it with 2.1.
