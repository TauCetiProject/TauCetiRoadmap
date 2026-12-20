<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHighDimensional","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"row sums of an inverse (1.4), the binomial bound and nets of low-rank matrices (1.5)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"restricted eigenvalues from restricted isometry (3.4), random designs (3.5), support recovery (3.7), debiased estimation (3.8)","state":"partial"},{"id":"Layer 4","remaining":"Akaike's and Schwarz's criteria (4.2) and the upper bound for sparse regression (4.3)","state":"partial"},{"id":"Layer 5","remaining":"the matching rate for sparse regression (5.2, needs 4.3) and the minimax rate in the Gaussian sequence model (5.3)","state":"partial"},{"id":"Layer 6","remaining":"procedures and dependence (6.1), FDR control for Benjamini-Hochberg (6.2) and Benjamini-Yekutieli (6.3)","state":"untouched"},{"id":"Layer 7","remaining":"nuclear-norm trace regression (7.1), neighbourhood selection (7.3), the graphical lasso (7.4)","state":"partial"},{"id":"Layer 8","remaining":"the spiked sub-Gaussian ensemble (8.2) and high-dimensional limits of sample covariances (8.3)","state":"partial"}],"readme_sha":"15167aa44155c2354e86880f90a58046819150269006ec17a1508286ffe878d5","roadmap":"MathematicalStatisticsHighDimensional","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: MathematicalStatisticsHighDimensional

This file documents the status of the MathematicalStatisticsHighDimensional roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four main theorems are proved: exact recovery by basis pursuit for sub-Gaussian designs, and the lasso's compatibility rate with the probability of its noise event. The third, the sparse minimax rate, has its upper bound and the sparse-regression lower bound it rests on. Layer 2 is complete. Layers 1, 3, 4, 5, 7 and 8 are partial, and multiple testing (Layer 6), home of the fourth main theorem, has not begun.

### Named results

- **Exact recovery from sub-Gaussian designs**: suppose the design has independent sub-Gaussian entries of second moment 1 and `n ≥ Cs log(ep/s)`. Then with probability at least `1 - 2exp(-cn)` every `s`-sparse vector is the unique basis pursuit solution for its measurements. ([`basisPursuit_of_subgaussian`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/SubgaussianDesign.html#TauCeti.basisPursuit_of_subgaussian))
- **Stable recovery under restricted isometry**: for `δ < 4/√41`, the restricted isometry property of order `2s` gives `ℓ¹` and `ℓ²` error bounds for noisy `ℓ¹` minimisation. They are in terms of the best `s`-term approximation error and the noise level (Foucart–Rauhut, Thm 6.12). ([`stable_recovery_of_rip`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.stable_recovery_of_rip))
- **Lasso rates under compatibility**: on the noise event, every lasso solution has prediction error at most `9λ²|S|/(4φ)` and `ℓ¹` error at most `2λ|S|/φ`. For sub-Gaussian noise that event has probability at least `1 - 2e^{-t}`. ([`lasso_compatibility`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Lasso/Rates.html#TauCeti.lasso_compatibility), [`measure_lassoNoiseEvent_ge`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Lasso/NoiseEvent.html#TauCeti.measure_lassoNoiseEvent_ge))
- **The oracle inequality for penalized model selection**: with penalties dominating `κσ²(dim S_m + log(1/π_m))/n`, any measurable penalized selector has risk within a constant of the best bias–penalty trade-off plus `σ²/n` (Giraud, Thm 2.2). Explicitly, `κ ≥ 8` with constant 23 suffices. ([`penalized_model_selection`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/ModelSelection/Penalized.html#TauCeti.penalized_model_selection))
- **The minimax lower bound for sparse regression**: the bound is of order `σ²D log(p/(5D))`, scaled by the squared ratio of the design's norm bounds on `2D`-sparse vectors. It follows from Fano's and Le Cam's methods (Giraud, Thm 3.5, universal constant). ([`sparse_regression_lower`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Minimax/SparseRegression/Lower.html#TauCeti.sparse_regression_lower))

### Notable definitions and infrastructure

- **The compatibility constant and the restricted eigenvalue condition**: the two design constants behind every lasso rate, with `κ ≤ φ(S, L)`. ([`compatibilityConstant`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/RestrictedEigenvalue.html#Matrix.compatibilityConstant), [`HasRestrictedEigenvalue`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/RestrictedEigenvalue.html#Matrix.HasRestrictedEigenvalue))
- **The penalized criterion**: the normalised residual sum of squares of the least-squares fit in a model, plus its penalty. Its measurable minimiser is the estimator 4.3 must instantiate over column spans. ([`penalizedCriterion`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/ModelSelection/Penalized.html#TauCeti.penalizedCriterion))
- **Exponential moments of a projected Gaussian vector**: `E exp(t‖P_K ξ‖²)` is the chi-squared moment generating function `(1 - 2t)^{-dim K/2}`. It drives the oracle inequality. ([`lintegral_exp_mul_norm_starProjection_sq_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Projection.html#Submodule.lintegral_exp_mul_norm_starProjection_sq_stdGaussian))

### Roadmap coverage

- **Layer 2 is done.** The robust nullspace property, [its derivation from restricted isometry](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.hasRobustNullspace_of_rip) and stable recovery (2.3) are in the tree, though earlier reports called them missing.
- **Layer 1 is partial.** Row sums of an inverse (1.4), the binomial bound and nets of low-rank matrices (1.5) are absent.
- **Layer 3 is partial.** Sections 3.1–3.3 and 3.6 (orthogonal designs and soft thresholding) are done. Restricted eigenvalues from restricted isometry, random designs, support recovery and debiasing (3.4, 3.5, 3.7, 3.8) remain.
- **Layer 4 is partial.** Section 4.1 is done, but Akaike's and Schwarz's criteria (4.2) and the upper bound for sparse regression (4.3) are not.
- **Layer 5 is partial.** Section 5.1 and the lower bound of 5.2 are done. The matching rate of 5.2 and the sequence-model rate 5.3 remain.
- **Layers 7 and 8 are partial and unchanged.** Layer 7 has thresholded covariance estimation (7.2), and Layer 8 has [Davis–Kahan for the leading eigenvector](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeadingEigenvector/Perturbation.html#IsSelfAdjoint.leading_eigenvector_perturbation) (8.1).
- **Layer 6 is untouched.** Only the Benjamini–Hochberg count it consumes from Foundations is present.

## The frontier

- **The upper bound for sparse regression (4.3, then 5.2's matching rate).** This instantiates the oracle inequality over column spans with the subset weights `2^{-|m|-1}C(p, |m|)^{-1}`. It needs the binomial bound `log C(p, k) ≤ k log(ep/k)` of 1.5, which is not yet in place.
- **The minimax rate in the Gaussian sequence model (5.3).** When `25s ≤ p`, the lower bound is the sparse-regression lower bound at `X = I`. The regime `25s > p` needs an Assouad cube argument, and [Assouad's lemma for the minimax risk](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.minimaxRisk_ge_of_assouad) is available. The upper bound is done.
- **Restricted eigenvalues for random designs (3.4–3.5).** The block argument from restricted isometry of order `37|S|` to the restricted eigenvalue condition remains. Section 3.5 then follows from the sub-Gaussian restricted isometry theorem.
- **Benjamini–Hochberg (Layer 6).** Everything remains: false discovery proportions, step-up procedures, PRDS and WPRD, and the FDR bounds for Benjamini–Hochberg and Benjamini–Yekutieli.
- **The spiked ensemble (8.2) and nuclear-norm trace regression (7.1).** Both build on existing perturbation and concentration results; trace regression also needs the low-rank nets of 1.5.
