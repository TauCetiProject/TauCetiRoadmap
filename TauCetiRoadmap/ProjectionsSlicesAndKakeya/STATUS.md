<!--tauceti-status:v1 {"roadmap":"ProjectionsSlicesAndKakeya","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"define Riesz capacity (1.1) and prove the capacitary description of dimension for compact sets (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"Kaufman's theorem for capacities (2.3), Marstrand's projection theorem (2.4), and the Gamma closed form of C_α","state":"partial"},{"id":"Layer 3","remaining":"Mattila's inequality (3.1), then Kaufman's and Marstrand's positive-length theorems and the Favard-length bound","state":"untouched"},{"id":"Layer 4","remaining":"Marstrand's slicing theorem for measures with a power bound on balls (4.1)","state":"untouched"},{"id":"Layer 5","remaining":"the Besicovitch set, the Minkowski-form Kakeya bound, the 1 + dim E bound and Davies' theorem","state":"untouched"}],"readme_sha":"e2c354abf0547d9f55c7b26f6fd13e6db1f4a51ed0900c16ee2a9aecb83deac6","roadmap":"ProjectionsSlicesAndKakeya","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ProjectionsSlicesAndKakeya

This file documents the status of the ProjectionsSlicesAndKakeya roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The averaging identity for energies has been proved. It is the analytic core of the projection theorems below dimension one, and it rests on the projection onto lines and its elementary properties. Riesz capacity, the projection theorems themselves, positive-length projections, slicing and Kakeya sets have not begun.

### Named results

- **The averaging identity for energies**: for every s-finite measure `μ` on the plane and every real `α`, the `α`-energies of the projected measures `μ.map (proj θ)`, integrated over `θ ∈ [0, π)`, equal `C_α = ∫ |cos θ|^(−α)` times the `α`-energy of `μ`. This is roadmap item 2.2 in full generality ([`setLIntegral_energy_map_planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_energy_map_planeLineProj)).
- **Finiteness of the averaging constant**: `C_α` is finite exactly when `α < 1`. This is the threshold that makes Kaufman's theorem work below dimension one and fail at `α = 1` ([`setLIntegral_abs_cos_rpow_lt_top_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_abs_cos_rpow_lt_top_iff)).
- **The trivial projection bound**: projecting onto a line never raises Hausdorff dimension, and never above `1` ([`dimH_image_planeLineProj_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.dimH_image_planeLineProj_le)). This bound is the upper half of Marstrand's projection theorem, and it holds in every direction.

### Notable definitions and infrastructure

- **The projection onto the line in direction `θ`**, [`planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.planeLineProj), is the inner product with `(cos θ, sin θ)`. It comes with the polar formula, the reflection `θ ↦ θ + π` (which lets almost-every statements move between `ℝ` and `[0, π)`), and joint continuity in direction and point. Layers 2, 3 and 5 all use it.
- **Rotation-invariance of the kernel average**: the integral of `|cos(θ − φ)|^(−α)` over `[0, π)` does not depend on `φ` ([`setLIntegral_abs_cos_sub_rpow`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_abs_cos_sub_rpow)). This is the step that reduces the averaging identity to a single constant.

### Roadmap coverage

Layer 2 is partial. Item 2.1 (the projections) is done. Item 2.2 is done except for its supplementary bullet, the Gamma-function closed form of `C_α` and the limit `C_α (1 − α) → 2`; only finiteness for `α < 1` has been proved. Kaufman's theorem for capacities (2.3) and Marstrand's projection theorem (2.4) have not been started, because they need capacity. Layer 1 (Riesz capacity and capacitary dimension) has not been started. Neither have Layer 3 (Mattila's inequality and the positive-length theorems), Layer 4 (Marstrand's slicing theorem for Frostman measures) or Layer 5 (the Besicovitch set, the Minkowski-form Kakeya bound and Davies' theorem).

## The frontier

- **Riesz capacity (1.1)**: define `capacity s A` from the energy integral, and prove monotonicity and the reduction to compact sets. Kaufman's theorem (2.3) and Mattila's inequality (3.1) are both waiting on this definition.
- **Kaufman's and Marstrand's projection theorems (2.3, 2.4)**: the averaging identity and the finiteness of `C_α` are already in place, so 2.3 needs only 1.1. Marstrand's theorem also needs capacitary dimension (1.2), which consumes FractalGeometry's Frostman lemma and energy criterion. This report does not establish whether those are available.
- **Marstrand's slicing theorem for Frostman measures (4.1)**: this layer is independent of everything else in the roadmap and needs only Mathlib's Hausdorff measures, so it can be started now.
- **A Besicovitch set of zero area and the Minkowski-form Kakeya bound (5.1, 5.2)**: both use Mathlib only and do not depend on the earlier layers. Davies' theorem (5.4) must wait for 2.4.
- **Mattila's inequality (3.1)**: this needs only the definition of capacity together with the projection layer that now exists. It is the gateway to the positive-length theorems and the Favard-length bound (3.2–3.4).
