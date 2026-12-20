<!--tauceti-status:v1 {"roadmap":"ProjectionsSlicesAndKakeya","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the capacitary dimension theorem (1.2), which needs Frostman's lemma for compact sets","state":"partial"},{"id":"Layer 2","remaining":"Marstrand's projection theorem (2.4), and the Gamma closed form of C_α with the limit C_α(1 − α) → 2","state":"partial"},{"id":"Layer 3","remaining":"Mattila's inequality (3.1), then the positive-length theorems and the Favard-length bound","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Besicovitch set, the Minkowski-form Kakeya bound, the 1 + dim E bound and Davies' theorem","state":"untouched"}],"readme_sha":"e2c354abf0547d9f55c7b26f6fd13e6db1f4a51ed0900c16ee2a9aecb83deac6","roadmap":"ProjectionsSlicesAndKakeya","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: ProjectionsSlicesAndKakeya

This file documents the status of the ProjectionsSlicesAndKakeya roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Riesz capacity is defined, Kaufman's projection theorem for capacities is proved, and Marstrand's slicing theorem (Layer 4) is done, in more generality than the roadmap asks for. Not yet done are the capacitary description of dimension and, because it depends on that, Marstrand's projection theorem. Positive-length projections and Kakeya sets have not begun.

### Named results

- **Kaufman's projection theorem for capacities**: if `α < 1` and a plane set has positive `α`-capacity, then almost every projection of it onto a line has positive `α`-capacity. This is roadmap item 2.3 ([`ae_capacity_image_planeLineProj_ne_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Capacity.html#TauCeti.ae_capacity_image_planeLineProj_ne_zero)). Its measure-level form says that projections of a measure of finite `α`-energy have finite energy in almost every direction ([`ae_energy_map_planeLineProj_lt_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.ae_energy_map_planeLineProj_lt_top)).
- **Marstrand's slicing theorem**: suppose a measure on the line gives each ball of radius `r` mass at most `C r^α`. Then for almost every `x`, the slice of any set `F` by the coordinate hyperplane at `x` has dimension at most `dim F − α`. This holds in Euclidean space of every dimension ([`ae_dimH_inter_preimage_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Coarea/Eilenberg.html#TauCeti.ae_dimH_inter_preimage_le)). It is a special case of a statement for Lipschitz maps into metric spaces ([`LipschitzOnWith.ae_dimH_inter_preimage_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Coarea/Eilenberg.html#LipschitzOnWith.ae_dimH_inter_preimage_le)).
- **The averaging identity for energies**: integrate the `α`-energies of the projections of an s-finite plane measure over the directions in `[0, π)`. The result is `C_α = ∫ |cos θ|^(−α)` times the measure's energy ([`setLIntegral_energy_map_planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_energy_map_planeLineProj)). The constant is [finite exactly when `α < 1`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_abs_cos_rpow_lt_top_iff).
- **Eilenberg's inequality for targets with a power bound on balls**: suppose the target measure gives each ball of radius `r` mass at most `C r^α`. Then the fibre measures of a `K`-Lipschitz map integrate to at most `C K^α μH[α + t] A` ([`lintegral_hausdorffMeasure_inter_preimage_le_of_measure_closedBall_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Coarea/Eilenberg.html#LipschitzOnWith.lintegral_hausdorffMeasure_inter_preimage_le_of_measure_closedBall_le)). The slicing theorem comes from this.

### Notable definitions and infrastructure

- **Riesz capacity**, [`capacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity), is the supremum of the inverse `s`-energies ([`energy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.energy)) of the probability measures a set carries. Monotonicity, positivity through a measure of finite energy, and the vanishing on countable sets are proved. So is [inner regularity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity_eq_iSup_isCompact) in second-countable completely metrizable spaces, which lets every projection theorem reduce to compact sets.
- **The projection onto the line in direction `θ`**, [`planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.planeLineProj). It has the polar formula, reflection under `θ ↦ θ + π`, and the bound that projection [never raises dimension above `min(dim A, 1)`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.dimH_image_planeLineProj_le).

### Roadmap coverage

Layer 4 is done: item 4.1 is proved for any measure with a power bound on balls, in every dimension.

Layer 1 is partial. Item 1.1 is done, including the reduction to compact sets. The capacitary dimension theorem (1.2) is not in the tree.

Layer 2 is partial:

- Items 2.1 and 2.3 are done.
- Item 2.2 is done except for the Gamma-function closed form of `C_α` and the limit `C_α(1 − α) → 2`.
- Marstrand's projection theorem (2.4) is missing.

Layer 3 (Mattila's inequality and the positive-length theorems) is untouched. So is Layer 5 (the Besicovitch set, the Kakeya bound and Davies' theorem).

## The frontier

- **Capacitary dimension (1.2)**: the energy criterion is in the tree ([`hausdorffMeasure_eq_top_of_energy_ne_top`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Energy.html#TauCeti.hausdorffMeasure_eq_top_of_energy_ne_top)). So is the shell estimate, that a power bound on balls gives finite `t`-energy for `t < s` ([`lintegral_lintegral_edist_rpow_neg_ne_top`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Energy.html#TauCeti.lintegral_lintegral_edist_rpow_neg_ne_top)). The missing input is Frostman's lemma for compact sets (FractalGeometry 3.2), and a search of the index found nothing that provides it.
- **Marstrand's projection theorem (2.4)**: with Kaufman's theorem in place, only 1.2 is needed.
- **Mattila's inequality (3.1)**: capacity, energy and the projections are all available, so nothing upstream blocks it. It leads to Kaufman's and Marstrand's positive-length theorems and the Favard-length bound (3.2–3.4).
- **A Besicovitch set of zero area and the Minkowski-form Kakeya bound (5.1, 5.2)**: these use only Mathlib and are independent of the earlier layers. The `1 + dim E` bound and Davies' theorem (5.3, 5.4) wait on 2.4. The slicing input they need is already present.
- **The closed form of `C_α`**: the Gamma-function formula and the limit `C_α(1 − α) → 2`, the last open part of 2.2.
