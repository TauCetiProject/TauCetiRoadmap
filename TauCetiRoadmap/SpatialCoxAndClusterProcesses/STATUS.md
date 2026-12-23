<!--tauceti-status:v1 {"roadmap":"SpatialCoxAndClusterProcesses","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Cox property on windows, the Poisson kernel and joint-law form, Laplace functional, identifiability, product densities","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"moments of the shot-noise field, shot-noise Cox product densities and Laplace functional, the stationary case","state":"untouched"},{"id":"Layer 5","remaining":"Neyman–Scott product densities, Poisson cluster processes, the Thomas process, the planar lens and Matérn pair correlation","state":"partial"}],"readme_sha":"0856ee66436931f59448146bba4228a9b62e0e4e0f8d3b050d7794bfef6cb110","roadmap":"SpatialCoxAndClusterProcesses","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SpatialCoxAndClusterProcesses

This file documents the status of the SpatialCoxAndClusterProcesses roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just started, and from the far end. The Thomas and Matérn cluster kernels and their convolution identities are proved, which covers part of Layer 5. Nothing has landed for Cox processes themselves: the window form, product densities, random-field and log-Gaussian directors, shot-noise fields and Neyman–Scott processes are all still open. A search of the tree index finds no Cox, shot-noise, Neyman–Scott or Poisson-cluster declarations beyond the kernel module.

### Named results

- **Convolution of Thomas kernels** — ∫ k(x − z)k(y − z) dz for the N(0, σ² I) density k is the N(0, 2σ² I) density at x − y. This is the factor in the Thomas pair correlation ([`lintegral_thomasKernel_mul`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.lintegral_thomasKernel_mul)).
- **Convolution of Matérn cluster kernels** — for the uniform density on a ball of radius R, the same convolution is the volume of the lens B(x, R) ∩ B(y, R) divided by |B(0, R)|² ([`lintegral_maternClusterKernel_mul`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.lintegral_maternClusterKernel_mul)).

### Notable definitions and infrastructure

- **The Thomas kernel** — the Gaussian scatter density of the Thomas process, with total mass one for σ ≠ 0 and an identification with the heat kernel at time σ²/2. The identification lets heat-kernel facts be reused ([`thomasKernel`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.thomasKernel), [`thomasKernel_eq_heatKernel`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.thomasKernel_eq_heatKernel)).
- **The Matérn cluster kernel** — the uniform density on a ball, measurable and of total mass one for R > 0 ([`maternClusterKernel`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Cox/ClusterKernels.html#TauCeti.Probability.maternClusterKernel)).

### Roadmap coverage

Layers 1–4 are untouched. That covers the Cox property on windows with the Poisson kernel, the Laplace functional, identifiability, product densities, thinning and stationarity (Layer 1), the reweighted, χ², two-phase and mixed Poisson directors (Layer 2), log-Gaussian Cox processes (Layer 3), and the shot-noise field and its Cox processes (Layer 4). Layer 5 is partial. Of 5.3 and 5.4, the kernel definitions and the two convolution identities are done. Still open are the Neyman–Scott product densities (5.1), Poisson cluster processes and random cluster sizes (5.2), the second product density of the Thomas process, the planar lens formula and the Matérn pair correlation.

## The frontier

- **The planar lens** (`volume_ball_inter_ball_two`) — the area 2R² arccos(r/(2R)) − (r/2)√(4R² − r²) of the intersection of two discs at distance r < 2R. It needs only plane geometry and `Real.arccos`, so it is the nearest target. The tree has lemmas about ball intersections, but none computing this area.
- **The Cox property on windows and the Poisson kernel** (1.1) — `IsCoxOnWindows`, the Poisson kernel and the joint-law form, from which the rest of the roadmap follows. The carriers [`PointMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/PointMeasure/Basic.html#TauCeti.PointMeasure), [`LocallyFiniteMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/Basic.html#TauCeti.LocallyFiniteMeasure) and [`IsPoissonPointProcess`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/PointProcess.html#TauCeti.Probability.IsPoissonPointProcess) are present.
- **Product densities of a Cox process** (1.2) — the theorem that 𝔼 ∏ᵢ Z(xᵢ) is the nth product density. Possible blocker: no `factorialMomentMeasure` or point-process `IsProductDensity` from SpatialPointProcessFoundations §4.2 turned up in the tree index under those names, so the supplier contract may not be met yet.
- **Moments of the shot-noise field** (4.1) — the first, second and all-order moments through the Campbell formula and the multivariate Mecke equation. This is the analytic input for every cluster model in Layers 4 and 5.
- **The Thomas and Matérn cluster processes** (5.1, 5.3, 5.4) — the Neyman–Scott product densities, then the Thomas second product density and the Matérn pair correlation, which combine the convolutions already proved with Layers 1 and 4.
