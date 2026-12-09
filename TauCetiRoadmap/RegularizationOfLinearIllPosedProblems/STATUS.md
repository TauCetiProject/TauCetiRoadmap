<!--tauceti-status:v1 {"roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"scheme property and a priori convergence (4.1), rates and saturation (4.2), Morozov's discrepancy principle (4.3)","state":"partial"},{"id":"Layer 5","remaining":"scheme property and a priori stopping (5.1), discrepancy stopping (5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"9bb85deb14ac6c0ac1c463a90318038fe7dc89a08810a90b5e4a620025d24f32","roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RegularizationOfLinearIllPosedProblems

This file documents the status of the RegularizationOfLinearIllPosedProblems roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (singular systems and Picard's criterion) is done. The operators and stability bounds for Tikhonov regularization (4.1) and the Landweber iteration (5.1) have landed, but no convergence statement has. The Moore–Penrose inverse (Layer 2), regularization schemes (Layer 3), Tikhonov rates and the discrepancy principle, Landweber discrepancy stopping, and Banach-space variational regularization (Layer 6) have not begun.

### Named results

- **Picard's criterion** — `K x = y` is solvable exactly when `y` is orthogonal to the kernel of `K*` and `∑ |⟪gᵢ, y⟫|² / σᵢ² < ∞`, and then [the Picard series](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_hasSum_picard) converges to the solution orthogonal to the kernel ([`IsSingularSystem.exists_eq_image_iff_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_eq_image_iff_picard)).
- **Singular systems of compact operators** — every compact operator has a singular system indexed by a countable set of vectors, with singular values tending to zero along the cofinite filter ([`IsCompactOperator.exists_isSingularSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#IsCompactOperator.exists_isSingularSystem)).
- **The variational characterization of Tikhonov regularization** — for `α > 0`, `α I + K*K` is invertible, and `R_α y` is both the unique solution of the regularized normal equation and the unique minimizer of `‖K x - y‖² + α ‖x‖²` ([`tikhonov_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.tikhonov_spec)).
- **The Tikhonov norm bounds** — `‖R_α‖ ≤ ‖K‖/α` and `‖R_α‖ ≤ 1/(2√α)`, the second independent of `K` ([`norm_tikhonov_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.norm_tikhonov_le)).
- **Landweber noise amplification** — for `0 ≤ a` and `a ‖K‖² ≤ 1`, the Landweber operators satisfy `‖R_m‖ ≤ √(a(m+1))` ([`norm_landweberFilter_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber.html#TauCeti.norm_landweberFilter_le)).

### Notable definitions and infrastructure

- **Singular systems** ([`IsSingularSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem)) use an unordered index type, so finite and infinite rank are handled together. They provide the coordinates for the [singular value expansion](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.hasSum_apply) and the [Tikhonov filter series](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.IsSingularSystem.hasSum_tikhonov), and they are what the spectral filters of 3.2 will need.
- **The Tikhonov operator** ([`tikhonov`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.tikhonov)) is `(α I + K*K)⁻¹ K*`, defined for every bounded `K`. Its invertibility for `α > 0` comes from a general fact that `α • 1 + T` is a unit for positive `T`.
- **The Landweber operators and iterates** ([`landweberFilter`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber.html#TauCeti.landweberFilter), [`landweberIterate`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber.html#TauCeti.landweberIterate)) are identified by [`landweberIterate_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber.html#TauCeti.landweberIterate_eq). An [accumulated-energy estimate](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber.html#TauCeti.norm_landweberStep_pow_apply_sq_add_sum_le) for the step `I - a K*K` supports the noise bound.

### Roadmap coverage

- **Done:** Layer 1. All of its headlines have landed: existence, the expansion, the adjoint and Gram systems (as two separate statements), finite rank, and Picard's criterion.
- **Partial:** Layers 4 and 5.
  - In 4.1, the operator, its variational characterization, the norm bounds and the filter form are done. The scheme property and a priori convergence are missing; 4.2 and 4.3 are untouched.
  - In 5.1, the operators, iterates, their identification and the noise bound are done. The scheme property and a priori stopping are missing; 5.2 is untouched.
- **Untouched:** Layers 2, 3 and 6.

## The frontier

- **The Moore–Penrose generalized inverse (Layer 2)** — least-squares solutions, the partial map `K†` with its closed graph, and boundedness exactly when the range is closed. Everything is open. For a compact operator, 2.3 can reuse Picard's criterion directly.
- **Regularization schemes and parameter choices (3.1)** — the definitions, the unboundedness of schemes and Bakushinskii's theorem. All of it depends on Layer 2, because a scheme converges to `K† y`.
- **Convergence of Tikhonov and Landweber** — the scheme property and a priori convergence for both. The operator-level estimates are in place, so what remains is mainly the definitions from Layers 2 and 3.
- **Spectral filters and the cut-off (3.2)** — the filter series can now be stated over the existing singular systems. Proving that it gives a regularization scheme still needs 3.1.
- **Bregman distances and the variational error estimate (Layer 6)** — this layer depends only on the convex-analysis suppliers, not on Layers 1–5, so it can be started at any time.
