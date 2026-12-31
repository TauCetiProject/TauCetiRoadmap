<!--tauceti-status:v1 {"roadmap":"ProjectionsSlicesAndKakeya","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"e2c354abf0547d9f55c7b26f6fd13e6db1f4a51ed0900c16ee2a9aecb83deac6","roadmap":"ProjectionsSlicesAndKakeya","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ProjectionsSlicesAndKakeya

This file documents the status of the ProjectionsSlicesAndKakeya roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done: capacity, the projection theorems in both regimes, the slicing theorem, and the Besicovitch and Kakeya results. Several hold more generally than the roadmap asked, for σ-compact rather than compact sets. All that is left from the README is two of its illustrative examples.

### Named results

- **Marstrand's projection theorem** — a σ-compact plane set `K`, a closed one for instance, projects in almost every direction onto a set of Hausdorff dimension `min(dim K, 1)` ([`ae_dimH_image_planeLineProj_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Dimension.html#TauCeti.ae_dimH_image_planeLineProj_eq)). The roadmap asked only for compact sets.
- **Kaufman's projection theorem for length** — a plane set of nonzero `1`-capacity has projections of positive length in almost every direction ([`ae_volume_image_planeLineProj_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Length.html#TauCeti.ae_volume_image_planeLineProj_pos)). Marstrand's version for σ-compact sets of dimension above one ([`IsSigmaCompact.ae_volume_image_planeLineProj_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Length.html#IsSigmaCompact.ae_volume_image_planeLineProj_pos)) follows from it. Both rest on [Mattila's inequality](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Length.html#TauCeti.setLIntegral_inv_volume_image_planeLineProj_le).
- **Marstrand's slicing theorem** — if a measure on the line gives balls of radius `r` mass at most `C r^α`, then almost every coordinate slice of a set `F` has dimension at most `dim F − α`. It is proved in Euclidean space of every dimension ([`ae_dimH_inter_preimage_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Coarea/Eilenberg.html#TauCeti.ae_dimH_inter_preimage_le)).
- **Besicovitch's theorem** — some compact plane set of zero area contains a unit segment in every direction ([`exists_isCompact_volume_eq_zero_segment`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/BesicovitchSet.html#TauCeti.exists_isCompact_volume_eq_zero_segment)).
- **Davies' theorem** — every closed plane set containing a segment in every direction has Hausdorff dimension `2` ([`dimH_eq_two_of_segment_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/KakeyaDimension.html#TauCeti.dimH_eq_two_of_segment_subset)). It is the special case of the [bound `1 + dim E ≤ dim K`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/KakeyaDimension.html#TauCeti.one_add_dimH_le_dimH_of_segment_subset) for segments in a set `E` of directions, and that bound comes from point–line duality.

### Notable definitions and infrastructure

- **Riesz capacity**, [`capacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity), is the supremum of the inverse energies of the probability measures a set carries. Its [inner regularity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity_eq_iSup_isCompact) reduces every projection theorem to compact sets. The [capacitary description of dimension](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Capacity.html#TauCeti.dimH_eq_iSup_capacity) turns capacity statements into dimension statements.
- **The averaging identity for energies** ([`setLIntegral_energy_map_planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_energy_map_planeLineProj)) relates the energies of a measure's projections to the measure's own energy. Its constant has the [Gamma closed form](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/AveragingConstant.html#TauCeti.setLIntegral_abs_cos_rpow_eq_ofReal_Gamma) `√π Γ((1 − α)/2) / Γ(1 − α/2)`.
- **The plane Radon transform**, [`planeRadon`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Radon.html#TauCeti.planeRadon), integrates a density over lines. It gives the densities of projected measures and expresses the `1`-energy through projections, and it is what made the disk's `1`-capacity, [exactly `2r/π`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Disk.html#TauCeti.capacity_one_closedBall), computable.

### Roadmap coverage

All five layers are done, and every numbered milestone is in the tree.

- Layers 1 and 4 (capacity and the slicing theorem) were already done.
- Layer 2 is done now that the closed form of `C_α` and the [limit `C_α(1 − α) → 2`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/AveragingConstant.html#TauCeti.tendsto_setLIntegral_abs_cos_rpow_mul_one_sub) are in.
- Layer 3 is done: Mattila's inequality, the positive-length theorems of Kaufman and Marstrand, and [Mattila's Favard-length bound](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Length.html#TauCeti.pi_sq_mul_capacity_le_setLIntegral_volume_image_planeLineProj). Its four-corner Cantor set and Cantor dust checks are also proved.
- Layer 5 is done: the Besicovitch set, the [Minkowski-form Kakeya bound](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/KakeyaSet.html#TauCeti.ofReal_one_div_eight_mul_log_le_volume_thickening), the `1 + dim E` bound and Davies' theorem. The layer's extreme example, a compact set of zero area and dimension `2` containing a unit segment in every direction, is also proved.

## The frontier

- **The Sierpiński triangle's slices (Layer 4 example)**: what remains is that almost every vertical slice has dimension `1/2`. A search of the index found the triangle's dimension but nothing about its slices.
- **The Cantor function's graph (Layer 2 example)**: the index has no statement about the projections of this graph.
- **Borel and analytic sets**: the README places Marstrand's theorems for these outside the roadmap, because they need Frostman's lemma beyond compact sets. The tree reaches σ-compact sets.
