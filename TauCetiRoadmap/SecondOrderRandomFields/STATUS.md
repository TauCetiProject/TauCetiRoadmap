<!--tauceti-status:v1 {"roadmap":"SecondOrderRandomFields","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 covariance kernels PSD, 1.3 stationarity notions, 1.4 stationary covariances, 1.5 mean-square continuity","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e30fbc7218395c032d4ef87ca0777f9bc551bc142ddcf202eb7fafd98fb2b61c","roadmap":"SecondOrderRandomFields","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SecondOrderRandomFields

This file documents the status of the SecondOrderRandomFields roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Gaussian fields with a prescribed mean and covariance kernel exist, and their law is unique. This is item 1.2 of Layer 1. The rest of Layer 1 is open, and nothing has landed for the spectral theory, isotropic correlations, Matérn, variogram, space–time or spherical layers.

### Named results

- **Existence of Gaussian fields with given mean and covariance**: for any index set `T`, mean `m : T → ℝ` and positive semidefinite kernel `C`, there is a probability measure on `T → ℝ` under which the coordinate process is Gaussian with mean `m` and covariance `C` ([`exists_isGaussianProcess_coord`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField.html#TauCeti.exists_isGaussianProcess_coord)).
- **Uniqueness of the Gaussian law**: two real Gaussian processes with almost everywhere measurable paths and the same means and covariances have the same law on `T → ℝ` ([`map_eq_of_isGaussianProcess`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField.html#TauCeti.map_eq_of_isGaussianProcess)).
- **Gaussian laws as projective limits**: the law of a real Gaussian process with almost everywhere measurable paths is the projective limit of the multivariate Gaussians with its means and covariance matrices ([`IsGaussianProcess.isProjectiveLimit_map_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/IsGaussianProcess.html#ProbabilityTheory.IsGaussianProcess.isProjectiveLimit_map_multivariateGaussian)).

### Notable definitions and infrastructure

- **The Gaussian projective family**: the finite-dimensional Gaussian laws with mean `m` and covariance parameter `C`, placed on ordinary function spaces so that Kolmogorov extension applies ([`gaussianProjectiveFamily`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Multivariate.html#TauCeti.Probability.gaussianProjectiveFamily)). When `C` is positive semidefinite the family is [consistent under restriction](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Multivariate.html#TauCeti.Probability.isProjectiveMeasureFamily_gaussianProjectiveFamily) and has the prescribed coordinate means and covariances. This is how the existence theorem is built: by Kolmogorov extension, not by the isonormal-process route the roadmap suggests.

### Roadmap coverage

Layer 1 is partial. Item 1.2 is done: existence and uniqueness of Gaussian fields. The following items have not landed: 1.1, positive semidefiniteness of covariance kernels; 1.3, the stationarity notions and their implications; 1.4, the elementary properties of stationary covariances, their identification with real positive definite functions, the continuity estimate and the closure properties; and 1.5, mean-square continuity. Layers 2–7 are untouched. These are spectral theory, Schoenberg's theorem on `ℝ^d`, the Matérn family, variograms and the Schoenberg–von Neumann theorem, space–time covariances, and correlations on spheres.

## The frontier

- **Stationary covariances are the positive definite functions (1.4)**: realizing any real positive definite function as the stationary covariance of a centred Gaussian field is now 1.2 applied to the kernel `C(s − t)`. It also needs the elementary properties in the other direction.
- **Covariance kernels are positive semidefinite (1.1)**: the variance-of-a-linear-combination argument; this is self-contained.
- **Stationarity (1.3)**: the three notions, the implications between them, and the equivalence of strict and second-order stationarity for Gaussian fields. That equivalence should follow from the uniqueness theorem applied to each finite-dimensional law.
- **Mean-square continuity (1.5)**: the covariance criterion and its stationary form. Together with 1.4, this is the prerequisite for the spectral measure in Layer 2.
- **The spectral measure of a stationary field (2.1)**: reading Tau Ceti's Bochner theorem for fields. It is blocked on 1.4 and 1.5, and opens Layers 3–7.
