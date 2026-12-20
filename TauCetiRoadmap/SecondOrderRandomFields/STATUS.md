<!--tauceti-status:v1 {"roadmap":"SecondOrderRandomFields","to_sha":"af5c453a910c9a717bada81ff43655a135771029","ts":"2026-12-11T03:44:10Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5 stationary mean-square criterion; 1.1 covariance kernel PSD for general second-order fields (only the stationary case is evidenced)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"classes Φ_d and Ω_d, Schoenberg's theorem on ℝ^d, lower bounds, Gaussian-mixture and CM criteria for Φ_∞, Pólya and truncated powers","state":"partial"},{"id":"Layer 4","remaining":"Matérn spectral density, Φ_∞ membership, Gaussian limit, complete monotonicity, and 4.2 smoothness","state":"partial"},{"id":"Layer 5","remaining":"5.1 semivariogram properties, the Lévy–Khintchine form of 5.2, and realization as a Gaussian field","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Schoenberg's theorem on spheres (7.1), strict positive definiteness (7.2), Euclidean-to-sphere results (7.4)","state":"partial"}],"readme_sha":"e30fbc7218395c032d4ef87ca0777f9bc551bc142ddcf202eb7fafd98fb2b61c","roadmap":"SecondOrderRandomFields","to_sha":"af5c453a910c9a717bada81ff43655a135771029"}-->
# Status: SecondOrderRandomFields

This file documents the status of the SecondOrderRandomFields roadmap up until `af5c453` (2026-12-11T03:44:10Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6, space–time covariances, is done. Layer 1 is done apart from two items. Variograms, the Matérn family and correlations on spheres have their definitions and first theorems, and isotropic correlations have one supporting result. Spectral theory, Layer 2, has not begun.

### Named results

- **The Cressie–Huang criterion**: a continuous integrable real function on `ℝ^d × ℝ` is positive definite exactly when, for almost every spatial frequency `ω`, its spatial Fourier transform agrees almost everywhere with a continuous positive definite function of the time lag ([`isPositiveDefiniteSub_iff_ae_spatialFourier`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/SpaceTime.html#TauCeti.isPositiveDefiniteSub_iff_ae_spatialFourier)).
- **Gneiting's nonseparable covariances**: for `φ` completely monotone and `ψ` with completely monotone derivative, `σ² ψ(u²)^{−d/2} φ(‖h‖²/ψ(u²))` is a valid space–time covariance ([[`isPositiveDefiniteSub_gneiting`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/SpaceTime.html#TauCeti.isPositiveDefiniteSub_gneiting)).
- **Stationary covariances are the positive definite functions**: every real positive definite function on an additive group is the stationary covariance of a centred Gaussian field ([`exists_isGaussianProcess_stationaryCov`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Stationary.html#TauCeti.exists_isGaussianProcess_stationaryCov)). Conversely, every stationary covariance is even, bounded by `C(0)` and positive definite.
- **Schoenberg's theorem for conditionally negative definite functions**: an even real `γ` on an additive group is conditionally negative definite exactly when `e^{−tγ}` is positive definite for every `t > 0` ([`isCondNegDef_iff_forall_isPositiveDefiniteSub_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CondNegDef.html#TauCeti.isCondNegDef_iff_forall_isPositiveDefiniteSub_exp)).
- **Existence and uniqueness of Gaussian fields**: every positive semidefinite kernel is the covariance of a Gaussian field, and that field's law is fixed by its mean and covariance ([`exists_isGaussianProcess_coord`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField.html#TauCeti.exists_isGaussianProcess_coord)).

### Notable definitions and infrastructure

- **Stationarity**: strict, second-order and intrinsic stationarity, with the stationary covariance and the semivariogram ([`IsSecondOrderStationary`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Stationary.html#TauCeti.IsSecondOrderStationary)). They let every later layer state its results about positive definite functions and read them back for fields.
- **The Matérn correlation** ([`maternCorrelation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Matern.html#TauCeti.maternCorrelation)): it has exponential-times-polynomial closed forms at half-integer orders and a recurrence in the order.
- **Correlations on spheres**: the classes `Ψ_d` of `ψ` whose kernel `ψ(arccos ⟪x, y⟫)` is positive semidefinite on `S^d`, their strict versions, and their intersections over all dimensions ([`sphereClass`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Sphere.html#TauCeti.sphereClass)).

### Roadmap coverage

- **Layer 6** is done: the Cressie–Huang criterion, the damping criterion, Gneiting's construction and his family.
- **Layer 1** is done except for two items. Items 1.2–1.4 are proved: the stationarity implications, the identification of stationary covariances, the continuity estimate and mixtures. Closure under composition is proved only for additive equivalences. For 1.1, positive semidefiniteness of the covariance matrix is proved only for stationary fields, and the general statement for second-order fields is not established here. For 1.5, mean-square continuity and its covariance criterion are proved, but the stationary form is missing.
- **Layer 5** is partial: conditional negative definiteness, Schoenberg's equivalence and the power variograms `‖h‖^α` for `0 ≤ α ≤ 2`. The 5.1 properties of semivariograms, the Lévy–Khintchine form and realization are missing.
- **Layer 4** is partial: the Matérn correlation and its half-integer forms. Its spectral density, `Φ_∞` membership, Gaussian limit, complete monotonicity and all of 4.2 are missing.
- **Layer 7** is partial: the classes `Ψ_d` and the closure properties of 7.3. Sections 7.1, 7.2 and 7.4 are missing.
- **Layer 3** is partial in a weak sense. A completely monotone function of `‖x‖²` is positive definite on every inner product space, which is the analytic core of 3.3's sufficient condition, and the exponential covariance follows. The classes `Φ_d`, `Ω_d` and Schoenberg's theorem on `ℝ^d` are absent.
- **Layer 2** is untouched. A Fourier positivity criterion for continuous integrable functions sits nearby but is not a Layer 2 milestone.

## The frontier

- **Finish Layer 1**: the stationary form of the mean-square criterion, that `C` is continuous at `0` if and only if the field is mean-square continuous, and that `C` is then continuous everywhere. Also positive semidefiniteness of covariance kernels for general second-order fields.
- **The spectral measure of a stationary field (2.1)**: Tau Ceti's Bochner theorem applied to a mean-square continuous stationary covariance. It needs only the stationary 1.5 above, and it opens 2.2, 2.3 and Layer 3.
- **The rest of the Schoenberg–von Neumann theorem (5.2, 5.1)**: the Lévy–Khintchine form (c), realizing semivariograms as Gaussian fields through 1.2, and the semivariogram properties of 5.1.
- **The Matérn spectral density (4.1)**: the Gamma mixture of Gaussians evaluated by the `K_ν` integral from AnalyticNumberTheoryPartI. Matérn's membership in `Φ_∞`, its Gaussian limit and the Matérn part of 7.4 all wait on it.
- **Schoenberg's theorem on spheres (7.1)**: the Gegenbauer expansion of `Ψ_d` and the power-series form of `Ψ_∞`. It needs the addition theorem and the Funk–Hecke formula from SpecialFunctionsHigherSpheres, and it gates 7.2 and 7.4.
