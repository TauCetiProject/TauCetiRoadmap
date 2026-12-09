<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHighDimensional","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"row sums of an inverse (1.4), nets of low-rank matrices and the binomial bound (1.5)","state":"partial"},{"id":"Layer 2","remaining":"robust nullspace property and stable recovery (2.3), restricted isometry of sub-Gaussian designs and exact recovery (2.4)","state":"partial"},{"id":"Layer 3","remaining":"rates on the noise event, noise-event probability, restricted eigenvalues, random designs, soft thresholding, support recovery, debiasing (3.2-3.8)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"nuclear-norm trace regression (7.1), neighbourhood selection (7.3), the graphical lasso (7.4)","state":"partial"},{"id":"Layer 8","remaining":"the spiked sub-Gaussian ensemble (8.2) and high-dimensional limits of sample covariances (8.3)","state":"partial"}],"readme_sha":"2f65bd9e96d7d037c19e8e97b067d6278a0c667b58de7c5934dfff89d6b054c1","roadmap":"MathematicalStatisticsHighDimensional","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MathematicalStatisticsHighDimensional

This file documents the status of the MathematicalStatisticsHighDimensional roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems is proved yet. Layer 1 is mostly built. Each of Layers 2, 3, 7 and 8 has its first section, with exact recovery, lasso optimality, thresholded covariance estimation and Davis–Kahan. Layers 4 to 6 have not begun: model selection, minimax rates and multiple testing.

### Named results

- **Davis–Kahan for the leading eigenvector.** A perturbation `P` of a self-adjoint operator with spectral gap `ν` and `‖P‖ < ν/2` has a leading eigenvector within `√2‖(I - θθᵀ)Pθ‖/(ν - 2‖P‖)` of the original. Wainwright has `2` in place of `√2`. ([`leading_eigenvector_perturbation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeadingEigenvector/Perturbation.html#IsSelfAdjoint.leading_eigenvector_perturbation))
- **Exact recovery by basis pursuit.** A design has the restricted nullspace property for `S` exactly when every vector supported in `S` is the unique `ℓ¹`-minimal solution for its measurements. ([`hasRestrictedNullspace_iff_basisPursuit`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Nullspace.html#Matrix.hasRestrictedNullspace_iff_basisPursuit))
- **Restricted isometry implies restricted nullspace.** If `n^{-1/2}X` has restricted isometry constant `δ < 1/3` at order `2s`, then `X` has the restricted nullspace property for every `S` with at most `s` elements. This is Wainwright's Prop 7.11. ([`hasRestrictedNullspace_of_rip`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/RestrictedIsometry.html#Matrix.hasRestrictedNullspace_of_rip))
- **Thresholded covariance estimation.** For independent sub-Gaussian observations, hard-thresholding the sample covariance at `13121c√(log p/n)` gives an operator-norm error of at most twice the threshold times the row sparsity. The failure probability is at most `2p^(-1/6560)`. ([`hardThreshold_covariance_prob`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/CovarianceThresholding.html#ProbabilityTheory.iIndepFun.hardThreshold_covariance_prob))
- **Optimality conditions for the lasso.** For `λ ≥ 0`, `β̂` is a lasso solution exactly when `Xᵀ(y - Xβ̂)/n` equals `λ sign β̂ⱼ` on the support and has absolute value at most `λ` off it. ([`isLassoSolution_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Lasso/Basic.html#TauCeti.isLassoSolution_iff))

### Notable definitions and infrastructure

- **Sub-Gaussian random vectors.** A random vector qualifies when every linear form `⟪u, x⟫` is sub-Gaussian with proxy `c‖u‖²`. It is the row hypothesis behind [operator-norm concentration of sample covariances](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/OperatorNormConcentration.html#TauCeti.norm_sampleCovariance_sub_le) and the future spiked ensemble. ([`IsSubgaussianVector`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGaussian/Vector.html#TauCeti.IsSubgaussianVector))
- **Wainwright's low-rank decomposition.** A perturbation `Δ` of a rank-`r` matrix splits into a part of rank at most `2r` and a two-sided orthogonal part, on which the nuclear norm is additive. With trace duality, this is the deterministic core of trace regression. ([`exists_lowRank_decomposition`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Nuclear.html#Matrix.exists_lowRank_decomposition))
- **The lasso objective and its solutions.** The objective is `‖y - Xβ‖²/(2n) + λ‖β‖₁`, and its minimisers exist for every `λ ≥ 0`. All of them share the same fit and the same `ℓ¹` norm, and each satisfies the variational inequality that Layer 3's rates will use. ([`IsLassoSolution`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Lasso/Basic.html#TauCeti.IsLassoSolution))

### Roadmap coverage

**Layer 1 is partial.**

- Sections 1.1–1.3 are essentially complete: the Gaussian proxy, linear forms, the maximal inequality, chi-squared tails, sub-exponential products, and entrywise and operator-norm sample-covariance concentration.
- In 1.4, entrywise domination, the Schur tests, trace duality, orthogonal additivity and the low-rank decomposition are proved. Row sums of an inverse were not established here.
- In 1.5, the sparse packing is proved. Low-rank nets and the binomial bound were not established here.

**Layers 2, 3, 7 and 8 are each partial, with their first section done.**

- Layer 2 has 2.1–2.2. Stable recovery (2.3) and sub-Gaussian designs (2.4) remain.
- Layer 3 has 3.1. Sections 3.2–3.8 remain.
- Layer 7 has 7.2 in both its deterministic and probabilistic forms. Trace regression, neighbourhood selection and the graphical lasso remain.
- Layer 8 has 8.1. The spiked ensemble and the high-dimensional limits remain.

**Layers 4, 5 and 6 are untouched.** For Layer 5, a lemma sending a sparse packing through a design to distinct regression means already exists. It prepares the Fano lower bound but is not a milestone.

## The frontier

- **Lasso rates on the noise event (3.2–3.3).** The slow rate, the cone condition, the compatibility and restricted-eigenvalue rates, and the probability of the noise event remain. Its ingredients are in place, so this is the nearest route to the second main theorem.
- **Restricted isometry of sub-Gaussian designs (2.4).** This needs the singular-value bound of RandomMatrices §2.4 on column submatrices and a union bound over supports. The binomial bound of 1.5 is still missing for that union bound. This would complete the first main theorem.
- **The spiked ensemble (8.2).** Davis–Kahan and operator-norm covariance concentration are done. What remains is Bernstein's inequality for `ξᵢ² - 1`, a net bound for the cross term, and the assembly.
- **Nuclear-norm trace regression (7.1).** The deterministic theorem now needs only the variational inequality for a nuclear penalty on top of the decomposition and trace duality. The Gaussian-ensemble restricted isometry also needs the missing low-rank nets of 1.5.
- **Layers 4–6.** Model selection, sparse minimax rates and Benjamini–Hochberg have not started. The lower bounds depend on MathematicalStatisticsNonparametric supplying Fano's and Le Cam's methods.
