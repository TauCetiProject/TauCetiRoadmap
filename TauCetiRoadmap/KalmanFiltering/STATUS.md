<!--tauceti-status:v1 {"roadmap":"KalmanFiltering","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Gaussian and second-order models (§2.3–2.4) and the orthogonality principle (§2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4c3878a62856314918dc1c8cd9a7dfa0b9432d1bc04b88914b1de2e08c0b863c","roadmap":"KalmanFiltering","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: KalmanFiltering

This file documents the status of the KalmanFiltering roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the covariance recursion has been studied as a map of matrices, with completion of the square, positivity, monotonicity and the information form. Layer 2 is half done. The state-space model and the filter recursion exist, but the Gaussian model, the second-order model and the orthogonality principle do not. Layers 3 to 6 have not begun. These are the conditional laws, the innovations, optimality and the smoother.

### Named results

- **Optimality of the Kalman gain** ([`Matrix.joseph_sub_measurementUpdate_posSemidef`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.joseph_sub_measurementUpdate_posSemidef)) — when the prior covariance is positive semidefinite and the observation noise is positive definite, the Joseph-form error covariance of every gain is at least the measurement update in the Loewner order. Equality holds [exactly at the Kalman gain](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.joseph_eq_measurementUpdate_iff).
- **Completion of the square** ([`Matrix.joseph_eq_measurementUpdate_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.joseph_eq_measurementUpdate_add)) — the Joseph form of a gain `K` equals the measurement update plus `(K − K*) S (K − K*)ᵀ`. This needs only symmetric `P` and `R` and an invertible innovation covariance `S`.
- **Monotonicity of the Riccati map** ([`Matrix.riccatiMap_sub_posSemidef`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.riccatiMap_sub_posSemidef)) — when the observation noise is positive definite, ordered positive semidefinite covariances stay ordered after one Riccati step. This is the induction step behind comparison arguments for the Riccati equation.
- **The information form of the update** ([`Matrix.inv_measurementUpdate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.inv_measurementUpdate)) — when `P` and `R` are positive definite, the inverse of the updated covariance is `P⁻¹ + Cᵀ R⁻¹ C`, by the Woodbury identity. The filtered mean has [a matching information form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.inv_measurementUpdate_mulVec_add_kalmanGain).
- **The single-step filter as Gaussian conditioning** ([`Matrix.gaussianCondCov_fromBlocks_innovationCov`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/MeasurementUpdate.html#Matrix.gaussianCondCov_fromBlocks_innovationCov)) — when the innovation covariance is positive definite, the measurement update is the conditional covariance of a state given one noisy observation of it.

### Notable definitions and infrastructure

- **The Riccati map** ([`Matrix.riccatiMap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.riccatiMap)) is the measurement update followed by the time update. It is stated as pure matrix algebra, so control-theory work can use it without any probability.
- **The state-space model** ([`TauCeti.StateSpaceModel`](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel)) bundles time-varying `A`, `C`, `Q` and `R` with an initial mean and covariance, and builds no hypotheses in. Every probabilistic layer will be stated against it.
- **The filter recursion**: [predicted covariances](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel.predCov) and [filtered means](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel.filtMean) along an observation sequence. The filtered mean at time `k` is proved to be [affine in the observations up to `k`](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel.exists_affineMap_filtMean) and to depend on no later observation. These are the objects that Layers 3 to 6 must identify with conditional laws and estimators.

### Roadmap coverage

- **Layer 1 is done.** It covers §1.1 to §1.5, including the Schur-complement comparison with Tau Ceti's Gaussian conditional covariance and the positive-definite strengthenings.
- **Layer 2 is partial.** §2.1 (model data) and §2.2 (the recursion) are proved. This includes the positivity of predicted and filtered covariances, and positive definiteness of the predicted covariance from time 1 on when the process noise is positive definite. §2.3 (the Gaussian model), §2.4 (the second-order model) and §2.5 (the orthogonality principle) are absent.
- **Layers 3, 4, 5 and 6 are untouched.**

## The frontier

- **The Gaussian and second-order models (§2.3–2.4)** — define `IsLinearGaussianModel` and `IsSecondOrderModel` with the observation window. Then prove that the state together with a window of observations is jointly Gaussian, and that the Gaussian model is a second-order model.
- **The orthogonality principle (§2.5)** — the filtering and prediction errors are centred, uncorrelated with past observations and have the recursion's covariances. This is proved by induction using the gain identity `K S = P Cᵀ`, which is [already available](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.kalmanGain_mul_innovationCov). It is the prerequisite for everything below and needs §2.4.
- **Innovations (Layer 4)** — define the innovation sequence, show that it determines the observation window, and prove that the innovations are uncorrelated and, in the Gaussian model, independent with the stated law. This needs §2.3–2.5.
- **The Kalman filter as a conditional law (Layer 3), then optimality (Layer 5)** — identify `condDistrib` of the state given the window with the filtered and predicted Gaussians. Then derive the conditional-expectation and minimum-mean-squared-error statements, and the best-affine-estimator bound in the second-order model. This needs §2.3–2.5.
- **The Rauch–Tung–Striebel smoother (Layer 6)** — the backward recursion of §6.1 depends only on §2.2 and could be defined now. The orthogonality and conditional-law statements wait on §2.4–2.5.
