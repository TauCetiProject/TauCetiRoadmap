<!--tauceti-status:v1 {"roadmap":"EinsteinConstraintEquations","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"L and Δ_L on manifolds with Weitzenböck, covariance and ellipticity; York's decomposition; the Lichnerowicz–York system","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"0c5efa189ed31bad8e095b9a8a809093b4d92ea23effc7e6e80f1b57e673cd87","roadmap":"EinsteinConstraintEquations","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: EinsteinConstraintEquations

This file documents the status of the EinsteinConstraintEquations roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One milestone has landed: the classification of conformal Killing fields on Euclidean space, which is the last bullet of §2.1. It makes Layer 2 partial. The geometric half of the conformal method has not begun: operators on manifolds, York's decomposition and the Lichnerowicz–York system. Neither have initial data sets and KIDs (Layer 1), the semilinear tools, or any CMC, AE, time-symmetric, gluing or matter theory.

### Named results

- **Classification of Euclidean conformal Killing fields** — in dimension `n ≥ 3`, a `C³` field with `LX = 0` is exactly `a + Ax + cx + 2⟨b, x⟩x − |x|²b` with `A` skew ([`forall_conformalKillingOperator_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.forall_conformalKillingOperator_eq_zero_iff)). A local version holds on connected open sets ([`forall_mem_conformalKillingOperator_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.forall_mem_conformalKillingOperator_eq_zero_iff)).
- **Dimension of the conformal algebra** — on Euclidean space of dimension `n ≥ 3`, the smooth conformal Killing fields form a space of dimension `(n + 1)(n + 2)/2`, which is §1.3's bound for KIDs ([`finrank_conformalKillingFields`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.finrank_conformalKillingFields)).
- **No decaying conformal Killing fields** — in dimension at least three, a conformal Killing field tending to `0` at infinity vanishes ([`eq_zero_of_conformalKillingOperator_eq_zero_of_tendsto_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.eq_zero_of_conformalKillingOperator_eq_zero_of_tendsto_zero)). This is the injectivity that Layer 5 needs for the vector Laplacian on AE manifolds.
- **Planar conformal Killing fields are holomorphic** — for `X : ℂ → ℂ` real differentiable at `z`, `LX = 0` at `z` exactly when `X` is complex differentiable there ([`conformalKillingOperator_eq_zero_iff_differentiableAt_complex`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.conformalKillingOperator_eq_zero_iff_differentiableAt_complex)). This is why the classification needs `n ≥ 3`.

### Notable definitions and infrastructure

- **The flat conformal Killing operator** — [`conformalKillingOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.conformalKillingOperator) is `DX + (DX)† − (2/n)(div X)·id` on a real inner product space, shown to be self-adjoint and trace-free. It plays the role of the README's `flatConfKilling`, under the name `conformalKillingOperator` rather than the suggested one.
- **The vanishing Hessian of the conformal factor** — if the symmetric part of `DX` is `f·id`, then `Hess f = 0` in dimension at least three ([`fderiv_gradient_eq_zero_of_inner_fderiv_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Conformal/KillingField.html#TauCeti.fderiv_gradient_eq_zero_of_inner_fderiv_add)). This is the step that forces conformal Killing fields to be polynomial.

### Roadmap coverage

Layer 2 is partial. In §2.1 only the Euclidean classification is done. The rest of §2.1 remains: the operator `L` and the vector Laplacian on a Riemannian manifold, the Weitzenböck formula, conformal covariance and ellipticity. §2.2 (York's decomposition) and §2.3 (the Lichnerowicz–York system) have not begun. Layers 1 and 3–11 are untouched. A search of the tree found no initial data sets, constraint map or KIDs, and no monotone iteration or Lichnerowicz operator. It also found no flat vector Laplacian and no Brill–Lindquist data. For Layer 8, Tau Ceti already has the Schwarzschild exterior as a spacetime and the mass of a conformally flat end ([`tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.html#TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow)), but no time-symmetric data built from them.

## The frontier

- **Euclidean static potentials (§9.1)** — prove that a `C²` function with `Hess N = (ΔN)⟨·, ·⟩` on a connected open set is affine. The new vanishing-Hessian argument and the vector-polynomial lemma are the natural tools. This needs nothing from Layers 1 or 2.
- **The flat vector Laplacian and its homogeneous solutions (§5.2)** — define `Δ_L = div L` on Euclidean space using the new operator, then prove there is no nonzero homogeneous solution of degree strictly between `2 − n` and `0`.
- **Monotone iteration (§3.1)** — a self-contained order-and-compactness statement in metric spaces with a closed order. It has no geometric prerequisites and is shared with the parabolic roadmaps.
- **Brill–Lindquist and Schwarzschild data (§8.2–8.3)** — define the conformal factor `1 + Σ m_i/(2|x − x_i|^{n−2})`, prove it is harmonic off the poles, and compute the mass at infinity from the existing conformally flat flux limit. The masses of the inner ends need the inversion argument.
- **Conformal Killing fields on manifolds (§2.1)** — `L`, `Δ_L`, the Weitzenböck formula and conformal covariance for a Riemannian metric. This waits on Tau Ceti's divergence and Killing-field API and is the gate to §2.2–§2.3 and Layer 4.
