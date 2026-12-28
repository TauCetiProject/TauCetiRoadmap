<!--tauceti-status:v1 {"roadmap":"SpatialCoxAndClusterProcesses","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Cox property on windows, the Poisson kernel and joint-law form, Laplace functional, identifiability, product densities","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"moments of the spatial shot-noise field, shot-noise Cox product densities and Laplace functional, the stationary case","state":"untouched"},{"id":"Layer 5","remaining":"Neyman–Scott product densities, Poisson cluster processes, the Thomas second product density, the Matérn cluster pair correlation","state":"partial"}],"readme_sha":"0856ee66436931f59448146bba4228a9b62e0e4e0f8d3b050d7794bfef6cb110","roadmap":"SpatialCoxAndClusterProcesses","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: SpatialCoxAndClusterProcesses

This file documents the status of the SpatialCoxAndClusterProcesses roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the analytic end of Layer 5 is done: the Thomas and Matérn cluster kernels, their convolution identities and the planar lens area. Layers 1–4 have not begun. The tree index has no Cox, shot-noise-field, Neyman–Scott or Poisson-cluster declarations, so no point process yet uses these kernels.

### Named results

- **The planar lens** — two discs of radius R whose centres are a distance r apart meet in area 2R² arccos(r/(2R)) − (r/2)√(4R² − r²) when r < 2R, and are disjoint otherwise ([`volume_ball_inter_ball_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/Lens.html#TauCeti.volume_ball_inter_ball_two); also for any two-dimensional real inner product space, [`volume_ball_inter_ball_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/Lens.html#TauCeti.volume_ball_inter_ball_of_finrank_eq_two)).
- **Convolution of Matérn cluster kernels** — for the uniform density on a ball of radius R, ∫ k(x − z)k(y − z) dz is |B(x, R) ∩ B(y, R)|/|B(0, R)|². With the lens this gives the planar Matérn convolution in closed form ([`lintegral_maternClusterKernel_mul`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.lintegral_maternClusterKernel_mul)).
- **Convolution of Thomas kernels** — for the N(0, σ² I) density k, the same convolution is the N(0, 2σ² I) density at x − y. This is the factor in the Thomas pair correlation ([`lintegral_thomasKernel_mul`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.lintegral_thomasKernel_mul)).
- **The area of a circular segment** — the part of a planar disc of radius R lying beyond height t along a unit vector has area R² arccos(t/R) − t√(R² − t²). The lens is two of these ([`volume_ball_inter_setOf_lt_inner_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/Lens.html#TauCeti.volume_ball_inter_setOf_lt_inner_of_finrank_eq_two)).

### Notable definitions and infrastructure

- **The Thomas kernel** — the Gaussian scatter density of the Thomas process. It has total mass one for σ ≠ 0 and is identified with the heat kernel at time σ²/2, so heat-kernel facts can be reused ([`thomasKernel`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.thomasKernel), [`thomasKernel_eq_heatKernel`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.thomasKernel_eq_heatKernel)).
- **The Matérn cluster kernel** — the uniform density on a ball, measurable and of total mass one for R > 0 ([`maternClusterKernel`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.maternClusterKernel)).
- **The semicircle integral** — a closed form for ∫ √(R² − t²) dt between arbitrary real endpoints. It is the calculus behind the segment and lens areas ([`integral_sqrt_const_sq_sub_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Integrals/Sqrt/Semicircle.html#TauCeti.integral_sqrt_const_sq_sub_sq)).

### Roadmap coverage

Layers 1–4 are untouched. That leaves open the Cox property on windows with the Poisson kernel, the Laplace functional, identifiability, product densities, thinning and stationarity (Layer 1), the random-field directors (Layer 2), log-Gaussian Cox processes (Layer 3), and the spatial shot-noise field with its Cox processes (Layer 4). The tree's `markedShotNoise` is a time-indexed shot noise with its Campbell formula, not the field `shotNoiseField` of 4.1. Layer 5 is partial. The kernel definitions, the two convolutions and the planar lens of 5.3 and 5.4 are proved. Still open are the Neyman–Scott product densities (5.1), Poisson cluster processes and random cluster sizes (5.2), the Thomas second product density, and the Matérn cluster pair correlation.

## The frontier

- **The Cox property on windows and the Poisson kernel** (1.1) — `IsCoxOnWindows`, the Poisson kernel and the joint-law form, from which everything else follows. The carriers [`PointMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/PointMeasure/Basic.html#TauCeti.PointMeasure), [`LocallyFiniteMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/Basic.html#TauCeti.LocallyFiniteMeasure) and [`IsPoissonPointProcess`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/PointProcess.html#TauCeti.Probability.IsPoissonPointProcess) are present.
- **Product densities of a Cox process** (1.2) — that 𝔼 ∏ᵢ Z(xᵢ) is the nth product density. The earlier worry about the supplier no longer applies: the tree now has [`factorialMomentMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/FactorialMoment.html#MeasureTheory.Measure.factorialMomentMeasure) and [`IsProductDensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/FactorialMoment.html#MeasureTheory.Measure.IsProductDensity) for random measures. What remains is 1.1 itself.
- **Moments of the shot-noise field** (4.1) — the first, second and all-order moments of the spatial field through the Campbell formula and the multivariate Mecke equation, whose Poisson form is in the tree. This is the analytic input for Layers 4 and 5.
- **The Matérn cluster pair correlation** (5.4) — g(h) = 1 + |B(0, R) ∩ B(h, R)|/(κ|B(0, R)|²). The convolution and lens are done, so this needs only the Neyman–Scott product densities of 5.1, which need 4.2.
- **The Thomas process** (5.3) — the second product density (ακ)²(1 + exp(−‖x − y‖²/(4σ²))/(κ(4πσ²)^(d/2))), which also waits on 5.1 now that the convolution is proved.
