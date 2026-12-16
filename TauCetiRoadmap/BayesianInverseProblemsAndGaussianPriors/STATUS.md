<!--tauceti-status:v1 {"roadmap":"BayesianInverseProblemsAndGaussianPriors","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"sqrtRange, Kakutani's dichotomy, the Feldman–Hájek dichotomy and criterion, and the shift, diagonal and dilation corollaries of 1.3","state":"partial"},{"id":"Layer 2","remaining":"truncation error, Gaussian coefficients, covariance kernel, Mercer's theorem in eigenbasis form, uniform convergence for fields","state":"untouched"},{"id":"Layer 3","remaining":"Bayes' theorem for additive noise and its Gaussian-noise case (3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"existence of MAP minimizers with compact embedding (5.1) and the linear Gaussian posterior (5.3)","state":"partial"}],"readme_sha":"5a561c8d6d8030050629f531cd0c1d03aa07006c7f5cd1146054846e0be202d3","roadmap":"BayesianInverseProblemsAndGaussianPriors","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: BayesianInverseProblemsAndGaussianPriors

This file documents the status of the BayesianInverseProblemsAndGaussianPriors roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, well-posedness of the posterior, is done. Layers 1, 3 and 5 are partial: Douglas's lemma and the Hilbert–Schmidt square root are in, as are the function-space posterior, finite-dimensional modes and the linear MAP estimator. The Feldman–Hájek theorem, Bayes' theorem for additive noise and the linear Gaussian posterior are not. Nothing from the Karhunen–Loève layer appears in the tree.

### Named results

- **Local Lipschitz dependence on the data**: if the prior has a Gaussian tail and the potential satisfies Stuart's lower bound and data-Lipschitz condition, then `sqHellinger(μʸ, μʸ') ≤ C(r) ‖y - y'‖²` for data in a ball of radius `r` (Stuart, Theorem 4.2) ([`sqHellinger_bayesPosterior_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Stability.html#TauCeti.sqHellinger_bayesPosterior_le)).
- **Well-posedness for a Gaussian prior and finite data**: with Gaussian noise and an observation map satisfying Stuart's growth and local Lipschitz conditions, the posterior is a probability measure and depends locally Lipschitz on the data (Stuart, Corollary 4.4) ([`bayesPosterior_gaussian_wellPosed`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/GaussianWellPosed.html#MeasureTheory.Measure.bayesPosterior_gaussian_wellPosed)).
- **Douglas's lemma**: for bounded operators between Hilbert spaces, range inclusion, the adjoint bound `‖A† x‖ ≤ K ‖B† x‖` and factorization `A = B S` are equivalent, and exactly one factor takes values in `(ker B)ᗮ` ([`douglas_factorization`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/DouglasFactorization.html#ContinuousLinearMap.douglas_factorization)).
- **Posterior modes are the MAP minimizers**: for a prior `N(m, C)` on `ℝⁿ` with `C` positive definite and a continuous potential, the posterior has density `k exp(-I)` and its modes are exactly the minimizers of `I(u) = ½ ⟪u - m, C⁻¹ (u - m)⟫ + Φ(u; y)` ([`bayesPosterior_isMode_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Mode.html#TauCeti.bayesPosterior_isMode_iff)).
- **The MAP estimator of a linear Gaussian problem**: for `C` and `Γ` positive definite, the generalized Tikhonov functional has exactly one minimizer, `K y` with `K` the Kalman gain ([`minimizer_generalizedTikhonov_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/LinearGaussianMAP.html#TauCeti.minimizer_generalizedTikhonov_iff)). For isotropic covariances, `K` is the [Tikhonov operator](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/LinearGaussianMAP.html#TauCeti.kalmanGain_smul_one_eq_tikhonov) with parameter `γ / c`.

### Notable definitions and infrastructure

- **The posterior** `Z(y)⁻¹ exp(-Φ(·; y)) μ₀` ([`bayesPosterior`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.bayesPosterior)) is valued in `ℝ≥0∞`. It is a probability measure as soon as the prior has a Gaussian tail and the potential satisfies Stuart's lower bound ([normalizability](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.bayesPosterior_isProbabilityMeasure)).
- **The Hilbert–Schmidt square root**: the square root of a positive operator has Hilbert–Schmidt energy equal to its trace norm in every Hilbert basis ([`hilbertSchmidtEnergy_cfc_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/TraceClass/Positive.html#ContinuousLinearMap.IsPositive.hilbertSchmidtEnergy_cfc_sqrt)), so for a trace-class covariance it is compact. This supplies the third Feldman–Hájek condition and the compact embedding that the infinite-dimensional MAP problem needs.
- **The Gaussian potential** `½ ⟪y - G u, Γ⁻¹ (y - G u)⟫` ([`gaussianPotential`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/LinearGaussianMAP.html#TauCeti.gaussianPotential)) links finite-data Gaussian noise to the general theory.

### Roadmap coverage

**Layer 4 is done.** Normalizability (4.1), the Hellinger bound for expectations and local Lipschitz dependence on the data (4.2), and the Gaussian-potential conditions with well-posedness (4.3) are all proved.

**Layer 1 is partial.** Done: the Hilbert–Schmidt square root of 1.1, and Douglas's lemma from 1.2. Searching the tree found nothing for any of the following: the range of the square root (`sqrtRange`), Kakutani's dichotomy, the Feldman–Hájek dichotomy and criterion, and the shift, diagonal and dilation corollaries of 1.3.

**Layer 3 is partial.** 3.1 is done. Bayes' theorem for additive noise and for Gaussian noise (3.2) has not landed.

**Layer 5 is partial.** Done: modes in finite dimension (5.2), the MAP minimizer `K y`, and the isotropic Kalman–Tikhonov identity. Missing: existence of minimizers for the MAP functional (5.1), and the linear Gaussian posterior that would make `K y` the posterior mean.

**Layer 2 is untouched.** The tree has nothing for the truncation error, the Gaussian coefficients, the covariance function, Mercer's theorem or uniform convergence. Nor does it have `centeredCovariance` or `IsEigenExpansion`, the carriers the layer takes from MathematicalStatisticsNonparametric.

## The frontier

- **Bayes' theorem for additive noise** (`bayes_additiveNoise`, then `bayes_gaussianNoise`). This needs the evidence bounds, the density of the data law and disintegration of the joint law; the Gaussian potential it specializes to exists.
- **The linear Gaussian posterior** (`bayesPosterior_linearGaussian`). This means identifying the posterior as `N(m₀ + K (y - A m₀), P⁺)`. Well-posedness, the expectation bound and the Kalman gain are already in place, so the remaining blocker is 3.2.
- **Existence of MAP minimizers** (`exists_minimizer_mapFunctional`). The weak-compactness argument for `½ ‖h‖² + Φ(J h)` with `J` compact; compactness of `C^{1/2}` is now available.
- **Kakutani's dichotomy** (`infinitePi_kakutani`). The [Hellinger affinity of infinite products](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Pi.html#TauCeti.hellingerAffinity_infinitePi) is known only when the factors agree outside a finite set of coordinates. The dichotomy still needs the data-processing limit for the divergent half and the `L¹` convergence of likelihood ratios for the convergent half.
- **The Feldman–Hájek criterion** (`equivalent_iff_feldmanHajek`). With Douglas's lemma and the Hilbert–Schmidt square root in place, this waits on Kakutani's dichotomy and on `sqrtRange`.
