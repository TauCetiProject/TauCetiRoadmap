<!--tauceti-status:v1 {"roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"closed graph and boundedness iff closed range (2.2); Picard series, compact closed range, finite-dimensional agreement (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"scheme property and a priori convergence (4.1); rates under (K*K)^ν source conditions and noisy-data saturation (4.2)","state":"partial"},{"id":"Layer 5","remaining":"scheme property for 0 \u003c a‖K‖² \u003c 2 and a priori stopping (5.1)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"aa71e5c29d3944fd52a36a36cf37227c28b4050966c0d051129421f1143abea8","roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: RegularizationOfLinearIllPosedProblems

This file documents the status of the RegularizationOfLinearIllPosedProblems roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: singular systems with Picard's criterion (Layer 1), and Bregman-distance variational regularization (Layer 6). The Moore–Penrose inverse has its least-squares theory (2.1) but not boundedness. Each of the two methods has a discrepancy principle and Tikhonov has saturation, but neither is yet a regularization scheme. Regularization schemes (Layer 3) have not begun.

### Named results

- **Picard's criterion** — `K x = y` is solvable exactly when `y` is orthogonal to the kernel of `K*` and `∑ |⟪gᵢ, y⟫|² / σᵢ² < ∞`, and then the Picard series converges to the solution orthogonal to the kernel ([`IsSingularSystem.exists_eq_image_iff_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_eq_image_iff_picard)).
- **Least-squares solutions and the generalized inverse** — least-squares solutions of `K x = y` exist exactly for `y ∈ R(K) + R(K)⊥`. They are then the solutions of the normal equation `K*K x = K* y`, they form the coset `K† y + ker K` ([`isLeastSquaresSolution_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.isLeastSquaresSolution_iff)), and `K† y` is the unique one of least norm ([`generalizedInverse_isMinimalNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.generalizedInverse_isMinimalNorm)).
- **Discrepancy principles for Tikhonov and Landweber** — for Tikhonov, Morozov's principle realizes the minimum-norm solution with discrepancy `δ` as `R_α y`, with residual exactly `δ` and `α (‖y‖ - δ) ≤ ‖K‖² δ` ([`exists_morozov_parameter`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.exists_morozov_parameter)). For Landweber with `γ > 1`, stopping at the first iterate whose residual is at most `γδ` gives convergence to `x†` ([`exists_landweber_discrepancy_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber/Discrepancy.html#TauCeti.exists_landweber_discrepancy_tendsto)).
- **The converse and saturation of Tikhonov regularization** — the exact-data error `‖R_α K x - x‖` is `O(α)` exactly when `x ∈ R(K*K)` ([`isBigO_tikhonov_sub_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/Saturation.html#TauCeti.isBigO_tikhonov_sub_iff)), and `o(α)` only for `x = 0` ([`eq_zero_of_isLittleO_tikhonov_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/Saturation.html#TauCeti.eq_zero_of_isLittleO_tikhonov_sub)).
- **The Bregman error estimate** — take a minimizer `u_α` of `½ ‖K u - fᵟ‖² + α J u` with convex `J`, under the source condition `K* v ∈ ∂J(u†)`. Its symmetric Bregman distance to `u†`, plus the scaled residual, is at most `δ² / (2α) + α ‖v‖² / 2` ([`symmetricBregmanDist_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Bregman.html#TauCeti.symmetricBregmanDist_add_le)).

### Notable definitions and infrastructure

- **Singular systems** ([`IsSingularSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem)) use an unordered index type, so finite and infinite rank are handled together; [every compact operator has one](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#IsCompactOperator.exists_isSingularSystem). The compact case of 2.3 and the spectral filters of 3.2 will need them.
- **The generalized inverse** ([`generalizedInverse`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.generalizedInverse)) is a linear partial map defined by its graph `{(K x + z, x)}`, for every bounded `K`. Every regularization scheme of Layer 3 converges to it.
- **Bregman distances** ([`bregmanDist`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Bregman.html#TauCeti.bregmanDist), [`symmetricBregmanDist`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Bregman.html#TauCeti.symmetricBregmanDist)) are defined for `EReal`-valued `J` and arbitrary subgradients. With the [adjoint functional](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Adjoint/Functional.html#TauCeti.adjointFunctional) `⟪v, K ·⟫`, they let source conditions be stated on a Banach space.

### Roadmap coverage

- **Done:** Layer 1; Layer 6, including the source and optimality conditions and the quadratic case.
- **Partial:** Layer 2 has all of 2.1, but not the closed graph or boundedness (2.2), nor the compact and finite-dimensional cases (2.3). Layer 4 has 4.3 and the operator-level part of 4.1. In 4.2 it has the converse at `ν = 1` and saturation for exact data. It lacks the scheme property and a priori convergence (4.1), and the rates under `(K*K)^ν` source conditions and saturation for noisy data (4.2). Layer 5 has 5.2 and the operator-level part of 5.1, including strong convergence of `(I - aK*K)^n` off the kernel for `a ‖K‖² ≤ 1`. It lacks the scheme property and a priori stopping.
- **Untouched:** Layer 3.

## The frontier

- **Closed graph and boundedness of `K†` (2.2)** — prove that the graph is closed, and that `K†` is continuous exactly when the range is closed.
- **Regularization schemes and parameter choices (3.1)** — the definitions, error splitting, unboundedness and Bakushinskii's theorem. Nothing blocks this now that `K†` exists.
- **Tikhonov and Landweber as schemes** — the scheme property and a priori parameter choices for both. They need the definitions of 3.1. For Landweber, the README asks for `0 < a ‖K‖² < 2`, beyond the `a ‖K‖² ≤ 1` of the current estimates.
- **The compact and finite-dimensional generalized inverse (2.3)** — `K† y` as the Picard series, closed range of a compact operator exactly in finite rank, and agreement with [`LinearMap.moorePenroseInverse`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/MoorePenrose.html#LinearMap.moorePenroseInverse).
- **Tikhonov rates for `0 < ν ≤ 1` and noisy saturation (4.2)** — the bounds `α^ν ‖w‖` and `δ^{2ν/(2ν+1)}` for `x† = (K*K)^ν w`, which need the functional calculus of `K*K`, and the `o(δ^{2/3})` saturation for compact operators of infinite rank.
