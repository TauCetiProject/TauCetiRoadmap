<!--tauceti-status:v1 {"roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"scheme property and a priori convergence (4.1); rates, the O(α) converse and saturation (4.2)","state":"partial"},{"id":"Layer 5","remaining":"scheme property and a priori stopping (5.1), discrepancy stopping (5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"aa71e5c29d3944fd52a36a36cf37227c28b4050966c0d051129421f1143abea8","roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: RegularizationOfLinearIllPosedProblems

This file documents the status of the RegularizationOfLinearIllPosedProblems roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (singular systems and Picard's criterion) is done, and so is Morozov's discrepancy principle (4.3), which supplies the roadmap's first convergence results. The operators and stability bounds for Tikhonov regularization (4.1) and the Landweber iteration (5.1) are in place, but neither has been shown to be a regularization scheme. The Moore–Penrose inverse (Layer 2), regularization schemes (Layer 3), Tikhonov rates and saturation (4.2), Landweber discrepancy stopping (5.2) and Banach-space variational regularization (Layer 6) have not begun.

### Named results

- **Picard's criterion** — `K x = y` is solvable exactly when `y` is orthogonal to the kernel of `K*` and `∑ |⟪gᵢ, y⟫|² / σᵢ² < ∞`, and then [the Picard series](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_hasSum_picard) converges to the solution orthogonal to the kernel ([`IsSingularSystem.exists_eq_image_iff_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_eq_image_iff_picard)).
- **Singular systems of compact operators** — every compact operator has a singular system indexed by a countable set of vectors, with singular values tending to zero along the cofinite filter ([`IsCompactOperator.exists_isSingularSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#IsCompactOperator.exists_isSingularSystem)).
- **Morozov's discrepancy principle** — for dense range and `0 < δ < ‖y‖`, the minimum norm solution with discrepancy `δ` is the Tikhonov solution `R_α y` for some `α > 0` with residual exactly `δ`, and `α (‖y‖ - δ) ≤ ‖K‖² δ` ([`exists_morozov_parameter`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.exists_morozov_parameter)). These solutions [converge to `x†`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.tendsto_isMinNormDiscrepancySolution) uniformly over the data when `x†` is orthogonal to the kernel, and at the [rate `2√(‖z‖δ)`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.norm_sub_le_of_isMinNormDiscrepancySolution) when `x† = K* z`.
- **The variational characterization of Tikhonov regularization** — for `α > 0`, `α I + K*K` is invertible, and `R_α y` is both the unique solution of the regularized normal equation and the unique minimizer of `‖K x - y‖² + α ‖x‖²` ([`tikhonov_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.tikhonov_spec)).
- **The Tikhonov and Landweber stability bounds** — `‖R_α‖ ≤ ‖K‖/α` and `‖R_α‖ ≤ 1/(2√α)` for Tikhonov ([`norm_tikhonov_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.norm_tikhonov_le)), and `‖R_m‖ ≤ √(a(m+1))` for Landweber when `0 ≤ a` and `a ‖K‖² ≤ 1` ([`norm_landweberFilter_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber.html#TauCeti.norm_landweberFilter_le)).

### Notable definitions and infrastructure

- **Singular systems** ([`IsSingularSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem)) use an unordered index type, so finite and infinite rank are handled together. They provide the coordinates for the singular value expansion and the [Tikhonov filter series](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.IsSingularSystem.hasSum_tikhonov), and they are what the spectral filters of 3.2 will need.
- **The Tikhonov operator** ([`tikhonov`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.tikhonov)) is `(α I + K*K)⁻¹ K*`, defined for every bounded `K`. It is now [continuous in `α > 0`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov.html#TauCeti.continuousOn_tikhonov), which drives the parameter search in Morozov's principle.
- **Minimum norm solutions with discrepancy** ([`IsMinNormDiscrepancySolution`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.IsMinNormDiscrepancySolution)) are a parameter-free notion of regularized solution. They [exist uniquely](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.existsUnique_isMinNormDiscrepancySolution) whenever some element meets the discrepancy bound.

### Roadmap coverage

- **Done:** Layer 1, all headlines, including existence, the expansion, the adjoint and Gram systems, finite rank and Picard's criterion.
- **Partial:** Layers 4 and 5. In Layer 4, section 4.3 is done. In 4.1, the operator, its variational characterization, the norm bounds and the filter form are done, but the scheme property and a priori convergence are missing. Section 4.2 is untouched. In Layer 5, 5.1 has the operators, the iterates, their identification and the noise bound, but lacks the scheme property and a priori stopping. Section 5.2 is untouched.
- **Untouched:** Layers 2, 3 and 6.

## The frontier

- **The Moore–Penrose generalized inverse (Layer 2)** — least-squares solutions, the partial map `K†` with its closed graph, and boundedness exactly when the range is closed. Everything is open. For a compact operator, 2.3 can reuse Picard's criterion directly.
- **Regularization schemes and parameter choices (3.1)** — the definitions, the unboundedness of schemes and Bakushinskii's theorem. All of it depends on Layer 2, because a scheme converges to `K† y`.
- **Convergence of Tikhonov and Landweber** — the scheme property and a priori convergence for both. The operator-level estimates are in place, so what remains is mainly the definitions from Layers 2 and 3.
- **Tikhonov rates, the converse and saturation (4.2)** — the source-condition rates `α^ν` and `δ^{2ν/(2ν+1)}`, the characterization of `O(α)` by `x† ∈ R(K*K)`, and saturation. The roadmap builds them on 4.1, Layer 3 and the functional calculus for `(K*K)^ν`.
- **Bregman distances and the variational error estimate (Layer 6)** — this layer depends only on the convex-analysis suppliers, not on Layers 1–5, so it can be started at any time.
