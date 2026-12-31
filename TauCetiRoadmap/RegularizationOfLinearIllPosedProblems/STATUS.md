<!--tauceti-status:v1 {"roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"aa71e5c29d3944fd52a36a36cf37227c28b4050966c0d051129421f1143abea8","roadmap":"RegularizationOfLinearIllPosedProblems","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: RegularizationOfLinearIllPosedProblems

This file documents the status of the RegularizationOfLinearIllPosedProblems roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers now have their targets proved: singular systems and Picard, the generalized inverse, regularization schemes with spectral filters, Tikhonov regularization with its rates and saturation, the Landweber iteration, and Bregman-distance variational regularization. Some statements landed under different names from the README's, and some in stronger forms. Nothing in the roadmap is left unbegun.

### Named results

- **Bakushinskii's theorem**: a regular parameter choice that ignores the noise level forces the range of `K` to be closed. So for an ill-posed equation, every convergent method must use `δ` ([`isClosed_range_of_isRegularParameterChoice`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/RegularizationScheme.html#TauCeti.isClosed_range_of_isRegularParameterChoice)).
- **Picard's criterion**: `K x = y` is solvable exactly when `y` is orthogonal to the kernel of `K*` and `∑ |⟪gᵢ, y⟫|² / σᵢ² < ∞` ([`IsSingularSystem.exists_eq_image_iff_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SingularSystem.html#TauCeti.IsSingularSystem.exists_eq_image_iff_picard)).
- **Tikhonov convergence rates under a source condition**: for `x = (K*K)^ν w` with `0 ≤ ν ≤ 1`, the exact-data error is at most `α^ν ‖w‖`, and an a priori choice of `α` gives the error `(3/2) ‖w‖^{1/(2ν+1)} δ^{2ν/(2ν+1)}`. No compactness is assumed ([`norm_tikhonov_sub_le_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/Rate.html#TauCeti.norm_tikhonov_sub_le_rpow)).
- **Saturation of Tikhonov regularization**: for a compact operator of infinite rank, an error of order `o(δ^{2/3})`, uniform over the noisy data, forces the solution to vanish ([`IsCompactOperator.eq_zero_of_isLittleO_tikhonov_noisy`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/NoisySaturation.html#IsCompactOperator.eq_zero_of_isLittleO_tikhonov_noisy)). It complements the exact-data form, where an error of `o(α)` forces `x = 0`.
- **Convergence of the Landweber iteration**: for every bounded `K` and every step size with `0 < a ‖K‖² < 2`, the Landweber operators form a regularization scheme ([`isRegularizationScheme_landweberFilter`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Landweber/Scheme.html#TauCeti.isRegularizationScheme_landweberFilter)). A priori stopping with `δ² m(δ) → 0` is regular on that whole range.

### Notable definitions and infrastructure

- **Regularization schemes and regular parameter choices** ([`IsRegularizationScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/RegularizationScheme.html#TauCeti.IsRegularizationScheme)) are stated along an arbitrary filter of parameters. The continuous Tikhonov parameter, the discrete Landweber index and the cut-off threshold therefore all fit one notion.
- **The generalized inverse** ([`generalizedInverse`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.generalizedInverse)) is a linear partial map, defined for every bounded `K` by its graph. Every scheme converges to it, and it is [continuous exactly when the range is closed](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/GeneralizedInverse.html#TauCeti.continuous_generalizedInverse_iff).
- **The spectral filter theorem** ([`IsSingularSystem.exists_spectralFilter`](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/SpectralFilter.html#TauCeti.IsSingularSystem.exists_spectralFilter)) turns bounded filter factors tending to `1` into a regularization scheme with an explicit norm bound. The spectral cut-off is one instance.

### Roadmap coverage

All six layers are done. Layers 1, 2 and 6 were already complete; Layer 6 includes the [Bregman error estimate](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Bregman.html#TauCeti.symmetricBregmanDist_add_le). This window finished the other three:
- **Layer 3** gained spectral filters and the cut-off (3.2).
- **Layer 4** gained the power source condition in singular coordinates, the fractional rates and saturation for noisy data (4.2).
- **Layer 5** gained the scheme property and a priori stopping (5.1).

Several statements landed in stronger forms than the README asks for:
- A priori and discrepancy stopping for Landweber hold for `a ‖K‖² < 2`, not just `≤ 1`.
- The Tikhonov rate admits `ν = 0`.
- Noisy saturation needs the error bound only on spheres of small radius.

The source-condition target landed as `inner_cfc_rpow_and_mem_orthogonal_ker` rather than under the README's name `inner_cfc_rpow`.

## The frontier

- **Matching `Suggested.lean` statement by statement**: every headline in `Suggested.lean` now has a counterpart in the tree. A few counterparts have different names or slightly different hypotheses, so one pass checking that each landed theorem implies the suggested statement as written would confirm the roadmap is formally complete.
- **Bayesian inverse problems with Gaussian priors**: the README names that roadmap's §5.3 as a consumer of the Tikhonov operator and its [variational characterization](https://taucetiproject.org/docs/TauCeti/Analysis/InverseProblems/Tikhonov/Basic.html#TauCeti.tikhonov_spec). Both are available here; whether that work has started is not assessed here.
- **Numerical methods for first-kind integral equations, and model reduction**: the README lists these downstream uses of Picard's criterion, the spectral filters, the discrepancy principle and the cut-off. Everything they need from this roadmap is now in place.
