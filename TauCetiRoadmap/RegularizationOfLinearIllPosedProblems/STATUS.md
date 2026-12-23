<!--tauceti-status:v1 {"roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"spectral filters and the spectral cut-off for operators with a singular system (3.2)","state":"partial"},{"id":"Layer 4","remaining":"source conditions in singular coordinates, rates under (K*K)^ν for 0 \u003c ν ≤ 1, and saturation for noisy data (4.2)","state":"partial"},{"id":"Layer 5","remaining":"scheme property for 0 \u003c a‖K‖² \u003c 2 and a priori stopping with δ²m(δ) → 0 (5.1)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"aa71e5c29d3944fd52a36a36cf37227c28b4050966c0d051129421f1143abea8","roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: RegularizationOfLinearIllPosedProblems

This file documents the status of the RegularizationOfLinearIllPosedProblems roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Singular systems (Layer 1), the Moore–Penrose generalized inverse (Layer 2) and Bregman-distance variational regularization (Layer 6) are done. Regularization schemes have their general theory, including Bakushinskii's theorem, and Tikhonov regularization is a scheme with a regular a priori choice. Still to do: spectral filters, Landweber as a scheme, and the fractional Tikhonov rates and noisy-data saturation.

### Named results

- **Bakushinskii's theorem** — a regular parameter choice that ignores the noise level forces the range of `K` to be closed, so an ill-posed equation has no convergent method that does not use `δ` ([`isClosed_range_of_isRegularParameterChoice`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/RegularizationScheme.html#TauCeti.isClosed_range_of_isRegularParameterChoice)).
- **Boundedness of the generalized inverse** — `K†` is a closed operator, continuous on its domain exactly when the range of `K` is closed ([`continuous_generalizedInverse_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.continuous_generalizedInverse_iff)). A compact operator has closed range only in finite rank ([`isClosed_range_iff_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/ClosedRange.html#IsCompactOperator.isClosed_range_iff_finiteDimensional)), so for compact operators of infinite rank `K†` is unbounded.
- **Picard's criterion** — `K x = y` is solvable exactly when `y` is orthogonal to the kernel of `K*` and `∑ |⟪gᵢ, y⟫|² / σᵢ² < ∞` ([`IsSingularSystem.exists_eq_image_iff_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_eq_image_iff_picard)). The same condition describes the domain of `K†`, which the Picard series then computes ([`hasSum_generalizedInverse`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Picard.html#TauCeti.IsSingularSystem.hasSum_generalizedInverse)).
- **Convergence of Tikhonov regularization** — for every bounded `K`, `R_α y → K† y` as `α → 0⁺` on the domain of `K†` ([`isRegularizationScheme_tikhonov`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/Scheme.html#TauCeti.isRegularizationScheme_tikhonov)), and any choice with `α(δ) → 0` and `δ²/α(δ) → 0` is regular. Morozov's [discrepancy principle](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Morozov.html#TauCeti.exists_morozov_parameter) and the [`O(α)` converse with saturation](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/Saturation.html#TauCeti.isBigO_tikhonov_sub_iff) complete the Tikhonov picture apart from fractional rates.
- **The Bregman error estimate** — for a minimizer of `½ ‖K u - fᵟ‖² + α J u` with convex `J` and the source condition `K* v ∈ ∂J(u†)`, the symmetric Bregman distance to `u†` plus the scaled residual is at most `δ² / (2α) + α ‖v‖² / 2` ([`symmetricBregmanDist_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Bregman.html#TauCeti.symmetricBregmanDist_add_le)).

### Notable definitions and infrastructure

- **Regularization schemes and regular parameter choices** ([`IsRegularizationScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/RegularizationScheme.html#TauCeti.IsRegularizationScheme), [`IsRegularParameterChoice`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/RegularizationScheme.html#TauCeti.IsRegularParameterChoice)) are stated along an arbitrary filter of parameters, so the continuous Tikhonov parameter and the discrete Landweber index fit the same notion. The [a priori choice theorem](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/RegularizationScheme.html#TauCeti.IsRegularizationScheme.isRegularParameterChoice) reduces regularity of a choice to one noise bound, as the Landweber stopping rule will need.
- **The generalized inverse** ([`generalizedInverse`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.generalizedInverse)) is a linear partial map defined for every bounded `K` by its graph, and every scheme converges to it.
- **Singular systems** ([`IsSingularSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem)) use an unordered index type, so finite and infinite rank are handled together. [Every compact operator has one](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#IsCompactOperator.exists_isSingularSystem). The spectral filters of 3.2 will be built on them.

### Roadmap coverage

- **Done:** Layers 1, 2 and 6.
- **Partial:** Layer 3 has all of 3.1 but neither spectral filters nor the spectral cut-off (3.2). Layer 4 has 4.1 and 4.3 in full, and in 4.2 the converse at `ν = 1` and exact-data saturation. It lacks the source condition in singular coordinates, the rates `α^ν` and `δ^{2ν/(2ν+1)}`, and saturation for noisy data. Layer 5 has its operators, the noise bound and discrepancy stopping (5.2), but not the scheme property or a priori stopping (5.1).

## The frontier

- **Landweber as a regularization scheme (5.1)** — prove that the Landweber operators form a scheme as `m → ∞` for `0 < a ‖K‖² < 2`, and that `m(δ) → ∞` with `δ² m(δ) → 0` is regular. The second follows from the a priori choice theorem and the existing noise bound once the first is in. The existing strong convergence of `(I - aK*K)^n` assumes `a ‖K‖² ≤ 1`.
- **Spectral filters and the cut-off (3.2)** — the general filter theorem for an operator with a singular system, and truncated singular value decomposition as a scheme with `‖R τ‖ = 1/σ_{i₀}`. The definitions of 3.1 are now available.
- **Tikhonov rates under `(K*K)^ν` source conditions (4.2)** — `⟪eᵢ, (K*K)^ν w⟫ = σᵢ^{2ν} ⟪eᵢ, w⟫`, then the bounds `α^ν ‖w‖` and `(3/2) ‖w‖^{1/(2ν+1)} δ^{2ν/(2ν+1)}` for `0 < ν ≤ 1`, which need the functional calculus of `K*K`.
- **Saturation for noisy data (4.2)** — an error `o(δ^{2/3})` over all data forces `x = 0`, for compact `K` of infinite rank.
