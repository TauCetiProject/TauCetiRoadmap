<!--tauceti-status:v1 {"roadmap":"KalmanFiltering","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the conditional laws of the filtered and predicted state given the observation window (§3.1–3.2)","state":"untouched"},{"id":"Layer 4","remaining":"the innovation sequence, its uncorrelatedness, and its independence and law in the Gaussian model","state":"untouched"},{"id":"Layer 5","remaining":"the filtered mean as conditional expectation (§5.1) and minimum mean squared error over measurable estimators (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"the smoother gain and backward recursion, orthogonality of the smoothing error, and the smoothed conditional law","state":"untouched"}],"readme_sha":"4c3878a62856314918dc1c8cd9a7dfa0b9432d1bc04b88914b1de2e08c0b863c","roadmap":"KalmanFiltering","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: KalmanFiltering

This file documents the status of the KalmanFiltering roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the covariance recursion as a matrix map, the state-space model with its Gaussian and second-order forms, and the orthogonality principle. In Layer 5 the second-order optimality theorem is proved, but the Gaussian ones are not. The conditional laws, the innovations and the smoother (Layers 3, 4 and 6) have not begun.

### Named results

- **The orthogonality principle** ([`IsSecondOrderModel.filtError_orthogonal`](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Orthogonality.html#TauCeti.StateSpaceModel.IsSecondOrderModel.filtError_orthogonal)) — in the second-order model, the filtering error is centred, uncorrelated with every observation so far, and has covariance `P(k|k)`. The prediction error has the [same property](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Orthogonality.html#TauCeti.StateSpaceModel.IsSecondOrderModel.predError_orthogonal) with covariance `P(k+1|k)`.
- **The filtered mean is the best affine estimator** ([`IsSecondOrderModel.lintegral_sq_error_filtMean_le_affine`](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/AffineEstimator.html#TauCeti.StateSpaceModel.IsSecondOrderModel.lintegral_sq_error_filtMean_le_affine)) — no affine function of the observations has a smaller mean squared error. That error [is the trace of the filtered covariance](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/AffineEstimator.html#TauCeti.StateSpaceModel.IsSecondOrderModel.lintegral_sq_error_filtMean_eq_trace), and no distributional assumption is needed.
- **Optimality of the Kalman gain** ([`Matrix.joseph_sub_measurementUpdate_posSemidef`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.joseph_sub_measurementUpdate_posSemidef)) — for every gain, the Joseph-form error covariance is at least the measurement update in the Loewner order. Equality holds [exactly at the Kalman gain](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.joseph_eq_measurementUpdate_iff).
- **Monotonicity of the Riccati map** ([`Matrix.riccatiMap_sub_posSemidef`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.riccatiMap_sub_posSemidef)) — when the observation noise is positive definite, ordered positive semidefinite covariances stay ordered after one Riccati step.
- **The information form of the update** ([`Matrix.inv_measurementUpdate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Riccati.html#Matrix.inv_measurementUpdate)) — when `P` and `R` are positive definite, the inverse of the updated covariance is `P⁻¹ + Cᵀ R⁻¹ C`.

### Notable definitions and infrastructure

- **The filter recursion** on the [state-space model](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel) consists of [predicted covariances](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel.predCov) and [filtered means](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/Recursion.html#TauCeti.StateSpaceModel.filtMean). The filtered mean is affine in the observations so far, and every later layer has to identify these objects with conditional laws and estimators.
- **The Gaussian and second-order models.** The [linear Gaussian model](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/GaussianModel.html#TauCeti.StateSpaceModel.IsLinearGaussianModel) is [a second-order model](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/GaussianModel.html#TauCeti.StateSpaceModel.IsLinearGaussianModel.isSecondOrderModel). In it, consecutive states and an observation window are [jointly Gaussian](https://taucetiproject.org/docs/TauCeti/Probability/KalmanFilter/GaussianModel.html#TauCeti.StateSpaceModel.IsLinearGaussianModel.hasGaussianLaw_state_state_succ_obsWindow). Together these are the inputs that the Layer 3 route needs.
- **Cross-covariance matrices** ([`TauCeti.HasCrossCov`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/CrossCovariance.html#TauCeti.HasCrossCov)) record the covariances of all inner-product projections of two random vectors in one matrix. They make the uncorrelatedness arguments of the orthogonality principle matrix computations.

### Roadmap coverage

- **Layers 1 and 2 are done.** Layer 2's §2.3–2.5 are now proved, including joint Gaussianity, the passage from the Gaussian to the second-order model, the positive semidefiniteness of `P₀`, `Q` and `R`, and both orthogonality statements.
- **Layer 5 is partial.** §5.2, the best affine estimator together with the trace formula, is done. §5.1 (the filtered mean as a conditional expectation) and §5.3 (minimum mean squared error over measurable estimators) are absent.
- **Layers 3, 4 and 6 are untouched.** The index holds no conditional-law statements for the state, no innovation sequence (only the matrix `innovationCov` of Layer 1), and no smoother gain or backward recursion.

## The frontier

- **The Kalman filter as a conditional law (§3.1–3.2).** Every ingredient of the README's route is in place: joint Gaussianity, the second-order structure and the orthogonality principle. What remains is to show that the filtering error is independent of the window with law `N(0, P(k|k))`, and then to identify `condDistrib` with `N(x̂(k|k), P(k|k))`, along with its one-step prediction analogue.
- **Innovations (Layer 4).** Define the innovation sequence and show that it determines the observation window. Then prove that the innovations are centred and uncorrelated with covariance `C P(k|k−1) Cᵀ + R`, which follows from the prediction-error orthogonality. In the Gaussian model they should also be independent with the stated law.
- **Gaussian optimality (§5.1, §5.3).** The filtered mean as the conditional expectation, and its minimality among all measurable estimators. Both need §3.1, in particular the independence of the filtering error from the window.
- **The Rauch–Tung–Striebel smoother (Layer 6).** The backward recursion of §6.1 needs only the filter recursion and could be defined now. The orthogonality of the smoothing error (§6.2) needs only Layer 2, while the smoothed conditional law (§6.3) follows the Layer 3 route.
