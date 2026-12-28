<!--tauceti-status:v1 {"roadmap":"ProjectionsSlicesAndKakeya","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Gamma closed form of C_α in 2.2 and the limit C_α(1 − α) → 2","state":"partial"},{"id":"Layer 3","remaining":"Mattila's inequality (3.1), then the positive-length theorems and the Favard-length bound","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Besicovitch set, the Minkowski-form Kakeya bound, the 1 + dim E bound and Davies' theorem","state":"untouched"}],"readme_sha":"e2c354abf0547d9f55c7b26f6fd13e6db1f4a51ed0900c16ee2a9aecb83deac6","roadmap":"ProjectionsSlicesAndKakeya","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: ProjectionsSlicesAndKakeya

This file documents the status of the ProjectionsSlicesAndKakeya roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The theory of projections below dimension one is complete through Marstrand's projection theorem. So are Riesz capacity with its capacitary description of dimension, and Marstrand's slicing theorem. In Layer 2 only the Gamma-function closed form of the averaging constant is open. Positive-length projections (Layer 3) and Kakeya sets (Layer 5) have not begun.

### Named results

- **Marstrand's projection theorem**: in almost every direction, a compact plane set `K` projects onto a set of Hausdorff dimension `min(dim K, 1)`. This is roadmap item 2.4, stated for compact sets as the roadmap plans ([`ae_dimH_image_planeLineProj_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Dimension.html#TauCeti.ae_dimH_image_planeLineProj_eq)).
- **The capacitary dimension theorem**: the Hausdorff dimension of a compact subset of a finite-dimensional real normed space is the supremum of the exponents `s` at which its `s`-capacity is nonzero ([`dimH_eq_iSup_capacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Capacity.html#TauCeti.dimH_eq_iSup_capacity)). The lower half also holds for σ-compact sets, closed sets for instance ([`IsSigmaCompact.capacity_ne_zero_of_lt_dimH`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Capacity.html#IsSigmaCompact.capacity_ne_zero_of_lt_dimH)).
- **Kaufman's projection theorem for capacities**: if `α < 1` and a plane set has positive `α`-capacity, then so does its projection in almost every direction ([`ae_capacity_image_planeLineProj_ne_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Capacity.html#TauCeti.ae_capacity_image_planeLineProj_ne_zero)).
- **Marstrand's slicing theorem**: suppose a measure on the line gives each ball of radius `r` mass at most `C r^α`. Then almost every slice of a set `F` by a coordinate hyperplane has dimension at most `dim F − α`. This holds in Euclidean space of every dimension ([`ae_dimH_inter_preimage_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Coarea/Eilenberg.html#TauCeti.ae_dimH_inter_preimage_le)), and it comes from a form of Eilenberg's inequality for targets with such a power bound on balls.
- **The averaging identity for energies**: integrate the `α`-energies of the projections of an s-finite plane measure over `[0, π)`. The result is `C_α = ∫ |cos θ|^(−α)` times the measure's energy ([`setLIntegral_energy_map_planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_energy_map_planeLineProj)), and `C_α` is [finite exactly when `α < 1`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_abs_cos_rpow_lt_top_iff).

### Notable definitions and infrastructure

- **Riesz capacity**, [`capacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity), is the supremum of the inverse energies of the probability measures a set carries. It has [inner regularity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity_eq_iSup_isCompact) in second-countable completely metrizable spaces, which reduces every projection theorem to compact sets.
- **The projection onto the line in direction `θ`**, [`planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.planeLineProj). It has the polar formula and the reflection under `θ ↦ θ + π`. Also proved is the bound that a projection [never has dimension above `min(dim A, 1)`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.dimH_image_planeLineProj_le), which is the easy half of Marstrand's theorem.
- **Frostman's lemma for compact sets** ([`exists_frostman_measure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Frostman.html#TauCeti.exists_frostman_measure)). It is the input from FractalGeometry that the capacitary dimension theorem needed, and it is now in the tree.

### Roadmap coverage

Layers 1 and 4 are done: both capacity items, including the reduction to compact sets, and the slicing theorem, in more generality than the roadmap asks. Layer 2 is partial: 2.1, 2.3 and 2.4 are done, and 2.2 is done apart from the closed form `C_α = √π Γ((1 − α)/2) / Γ(1 − α/2)` and the limit `C_α(1 − α) → 2`. The tree has a Gamma closed form for `∫₀^π sin^m θ` ([`integral_sin_pow_mul_Gamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Integrals/Trigonometric/CosPow.html#TauCeti.integral_sin_pow_mul_Gamma)), but nothing connects it to `C_α`. Layer 3 is untouched: a search of the index found no form of Mattila's inequality, no positive-length theorem and no Favard-length bound. Layer 5 is untouched too. The index has no plane Besicovitch set, Kakeya thickening bound or Davies theorem; the only Kakeya results it holds are over finite fields.

## The frontier

- **Mattila's inequality (3.1)**: capacity, energy and the projections are all available, and nothing upstream blocks it. Kaufman's and Marstrand's positive-length theorems and the Favard-length bound (3.2–3.4) follow from it.
- **The `1 + dim E` bound and Davies' theorem (5.3, 5.4)**: these waited on Marstrand's projection theorem, which is now proved, and the slicing input they need is also present.
- **A Besicovitch set of zero area and the Minkowski-form Kakeya bound (5.1, 5.2)**: these use only Mathlib and do not depend on the earlier layers.
- **The closed form of `C_α`**: the Gamma-function formula and the limit `C_α(1 − α) → 2`, the last open part of 2.2.
