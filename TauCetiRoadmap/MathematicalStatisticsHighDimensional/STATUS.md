<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHighDimensional","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"row sums of an inverse (1.4), nets of low-rank matrices and the binomial bound (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the robust nullspace property, its derivation from restricted isometry, and stable recovery (2.3)","state":"partial"},{"id":"Layer 3","remaining":"restricted eigenvalues from restricted isometry, random designs, orthogonal designs, support recovery, debiasing (3.4-3.8)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the lower bound for sparse regression (5.2) and the sparse minimax rate in the sequence model (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"nuclear-norm trace regression (7.1), neighbourhood selection (7.3), the graphical lasso (7.4)","state":"partial"},{"id":"Layer 8","remaining":"the spiked sub-Gaussian ensemble (8.2) and high-dimensional limits of sample covariances (8.3)","state":"partial"}],"readme_sha":"e5f5f08c77258a6db91d47459a41dc9d42206a9deaf973b01f575df8fba7a04f","roadmap":"MathematicalStatisticsHighDimensional","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: MathematicalStatisticsHighDimensional

This file documents the status of the MathematicalStatisticsHighDimensional roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four main theorems are proved: exact recovery by basis pursuit for sub-Gaussian designs, and the lasso's compatibility rate together with the probability of its noise event. The upper half of the third, the sparse minimax rate, is also proved. Layers 2, 3 and 5 have most or some of their sections, Layers 1, 7 and 8 are partial as before, and model selection and multiple testing (Layers 4 and 6) have not begun.

### Named results

- **Exact recovery from sub-Gaussian designs.** Take a design with independent entries, each sub-Gaussian with proxy `K²` and of second moment 1, and `n ≥ Cs log(ep/s)`. With probability at least `1 - 2exp(-cn)`, every `s`-sparse vector is the unique basis pursuit solution for its measurements. It comes from the [restricted isometry property of such designs](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/SubgaussianDesign.html#TauCeti.rip_of_subgaussian) through the restricted nullspace property. ([`basisPursuit_of_subgaussian`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/SubgaussianDesign.html#TauCeti.basisPursuit_of_subgaussian))
- **Lasso rates under compatibility.** If `β` vanishes off `S` and `φ(S, 3) > 0`, then on the noise event every lasso solution has prediction error at most `9λ²|S|/(4φ)` and `ℓ¹` error at most `2λ|S|/φ`. ([`lasso_compatibility`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Lasso/Rates.html#TauCeti.lasso_compatibility))
- **The probability of the noise event.** Suppose the noise coordinates are independent and sub-Gaussian with proxy `σ²`, and the columns satisfy `‖X_j‖²/n ≤ b`. At `λ = 2σ√(2b(log p + t)/n)`, the noise event has probability at least `1 - 2e^{-t}`. ([`measure_lassoNoiseEvent_ge`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Lasso/NoiseEvent.html#TauCeti.measure_lassoNoiseEvent_ge))
- **Soft thresholding with known sparsity.** In the Gaussian sequence model over `s`-sparse vectors, with `2s ≤ p`, the threshold `σ√(2 log(p/s))` has risk at most `2σ²s(1 + log(p/s))`. This is Johnstone (8.44), the upper bound of the sparse minimax rate. ([`softThreshold_sparse_risk_le`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Minimax/SoftThreshold.html#TauCeti.softThreshold_sparse_risk_le))
- **Davis–Kahan for the leading eigenvector.** Let a self-adjoint operator have spectral gap `ν`, and let a perturbation `P` satisfy `‖P‖ < ν/2`. Then the leading eigenvector moves by at most `√2‖(I - θθᵀ)Pθ‖/(ν - 2‖P‖)`. ([`leading_eigenvector_perturbation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeadingEigenvector/Perturbation.html#IsSelfAdjoint.leading_eigenvector_perturbation))

### Notable definitions and infrastructure

- **The compatibility constant and the restricted eigenvalue condition.** These are Layer 3's two design constants, with `κ ≤ φ(S, L)` proved. 3.4 and 3.5 must establish them for random designs. ([`compatibilityConstant`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/RestrictedEigenvalue.html#Matrix.compatibilityConstant), [`HasRestrictedEigenvalue`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/RestrictedEigenvalue.html#Matrix.HasRestrictedEigenvalue))
- **The Gaussian location experiment.** This is the Markov kernel `θ ↦ N(θ, σ²I)`, which together with the set of `s`-sparse vectors gives the setting where Layer 5's minimax risks will be stated. ([`gaussianLocationKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Location.html#TauCeti.gaussianLocationKernel))
- **Wainwright's low-rank decomposition.** It splits a perturbation of a rank-`r` matrix into a part of rank at most `2r` and a two-sided orthogonal part, on which the nuclear norm is additive. ([`exists_lowRank_decomposition`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Nuclear.html#Matrix.exists_lowRank_decomposition))

### Roadmap coverage

- **Layer 1 is partial.** Sections 1.1–1.3 are essentially complete. Row sums of an inverse (1.4) and nets of low-rank matrices (1.5) were not established here, and neither was a stand-alone binomial bound.
- **Layer 2 is partial.** 2.1, 2.2 and 2.4 are done. Of 2.3, only the block estimates from Foucart–Rauhut's Thm 6.13 exist. The robust nullspace property and stable recovery do not.
- **Layer 3 is partial.** 3.1–3.3 are done. Sections 3.4–3.8 remain: restricted eigenvalues from restricted isometry, random designs, orthogonal designs, support recovery and debiasing.
- **Layer 5 is partial.** 5.1 is done. The lower bound for sparse regression (5.2) and the sequence-model minimax rate (5.3) remain.
- **Layers 7 and 8 are partial, unchanged.** Layer 7 has 7.2, and Layer 8 has 8.1.
- **Layers 4 and 6 are untouched.**

## The frontier

- **Restricted eigenvalues for random designs (3.4–3.5).** The block argument from restricted isometry of order `37|S|` to `HasRestrictedEigenvalue X S 3 κ₀` remains. With it, 3.5 becomes the newly available sub-Gaussian restricted isometry theorem at `δ = 1/2` plus a union over supports.
- **Stable recovery (2.3).** The block lemmas of Thm 6.13 are in place. What remains is the `ℓ²`-robust nullspace property, its derivation from restricted isometry with `δ < 4/√41`, and the stable recovery bounds.
- **The sparse minimax lower bound (5.2–5.3).** The upper bound is done. The lower bound needs Fano's, Le Cam's and Assouad's methods from MathematicalStatisticsNonparametric. The matching rate of 5.2 also needs model selection from Layer 4.
- **The spiked ensemble (8.2).** What remains is Bernstein's inequality for `ξᵢ² - 1`, a net bound for the cross term, and the assembly on top of Davis–Kahan and covariance concentration. Nuclear-norm trace regression (7.1) is in a similar position and also needs the low-rank nets of 1.5.
- **Model selection and Benjamini–Hochberg (Layers 4 and 6).** Neither has started, and Layer 6 carries the fourth main theorem.
