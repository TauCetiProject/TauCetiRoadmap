<!--tauceti-status:v1 {"roadmap":"BienaymeGaltonWatsonTrees","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"013036f9ad5adf56f939bc3f8bbe25175acc6fcc9a058a0ff419d0d149f09b9a","roadmap":"BienaymeGaltonWatsonTrees","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: BienaymeGaltonWatsonTrees

This file documents the status of the BienaymeGaltonWatsonTrees roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. The summit is now proved: the local limit of size-conditioned critical trees, with no moment assumed beyond the mean. The ratio limit for the size and the spine decomposition of Kesten's tree are proved as well, and so are the topological facts and the rotation-weighted Kemperman formula that the previous snapshot listed as missing.

### Named results

- **The local limit of size-conditioned critical trees** — for a critical offspring law other than δ₁, of span d, the BGW tree conditioned to have n vertices converges in distribution to Kesten's tree along n ≡ 1 (mod d), assuming nothing beyond the mean ([`tendsto_integral_sizeConditionedLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SizeConditionedLimit.html#MeasureTheory.Measure.tendsto_integral_sizeConditionedLaw)).
- **Kesten's theorem** — for an offspring law of mean m ≤ 1, the BGW tree conditioned to reach generation n converges in distribution to Kesten's tree ([`tendsto_integral_cond_survival`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Survival/LocalLimit.html#MeasureTheory.Measure.tendsto_integral_cond_survival)).
- **The spine decomposition of Kesten's tree** — the tree is a spine of independent size-biased steps, with independent BGW trees attached at the children off the spine ([`map_prune_spinalDegrees_spinalLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/KestenTree/Basic.html#MeasureTheory.Measure.map_prune_spinalDegrees_spinalLaw)).
- **The ratio limit for the size** — for a critical law of span d other than δ₁, P(|T| = n + d)/P(|T| = n) → 1, with no variance assumed ([`tendsto_bgwLaw_vertexCount_ratio`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/RatioLimit.html#MeasureTheory.Measure.tendsto_bgwLaw_vertexCount_ratio)).
- **The size of a critical BGW tree** — n^(3/2)·P(|T| = n) → d/√(2πσ²) along n ≡ 1 (mod d) ([`tendsto_bgwLaw_vertexCount`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/LocalLimit/Basic.html#MeasureTheory.Measure.tendsto_bgwLaw_vertexCount)).

### Notable definitions and infrastructure

- **The BGW law** ([`bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw)) is the image of an independent offspring field under pruning. Neveu's characterisation identifies it as the only law with the branching property ([`isBGW_iff_eq_bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/BranchingProperty.html#MeasureTheory.Measure.isBGW_iff_eq_bgwLaw)).
- **Kesten's tree** ([`kestenLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/KestenTree/Basic.html#MeasureTheory.Measure.kestenLaw)) has size biasing, a single end when m ≤ 1, and an explicit description through [`spineGraft`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Spine.html#TauCeti.spineGraft). That description is what a downstream user of 5.1 needs.
- **Janson's limit of conditioned offspring numbers** ([`tendsto_cond_offspring_prefix`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/OffspringSum/Conditioning.html#MeasureTheory.Measure.tendsto_cond_offspring_prefix)) needs no variance. Combined with the cylinder formula, it is what lets the local limit avoid any moment assumption.

### Roadmap coverage

- **Layer 1 is done.** Its last gaps were in 1.4, and they closed in this window:
  - the local ultrametric, which is complete and induces the local topology ([`metricSpace`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Ultrametric.html#TauCeti.LocallyFiniteTree.metricSpace));
  - the continuity of the root degree and of the subtrees;
  - the countability and density of the finite trees.

  The measurability of the vertex count was already in the index.
- **Layer 2 is done**, as before, down to the Dyck-word bijection.
- **Layer 3 is done.** The rotation-weighted Kemperman formula of 3.5 ([`natCast_mul_setLIntegral_bgwForestLaw_degrees`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Forest.html#MeasureTheory.Measure.natCast_mul_setLIntegral_bgwForestLaw_degrees)) was the last missing piece.
- **Layer 4 is done.** Its Cayley-tree example also landed: the uniformly labelled Poisson tree is the uniform rooted labelled tree.
- **Layer 5 is done.** 5.1's spine decomposition, the theorem of 5.4 and the ratio limit of 5.5 all landed in this window.

## The frontier

- **The finite-variance route to 5.4**: the README asks for both routes to be written out. The general route, Janson's, is proved. The grafting route has its pieces in place: the graft-set limits ([`tendsto_sizeConditionedLaw_range_graft_of_offspringMean_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SpatialMarkov.html#MeasureTheory.Measure.tendsto_sizeConditionedLaw_range_graft_of_offspringMean_eq_one)) and the [grafting criterion for convergence to Kesten's tree](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Graft.html#TauCeti.tendsto_integral_kestenLaw_iff_graftSet). The index does not show them combined into a separate proof of the convergence.
- **The uniform plane tree's local limit, as an example**: the README's example is the limiting spine with independent geometric numbers of children on each side. The general theorem and the geometric left–right split of spine steps give it, but it is not stated as one result. Only the root-degree form is there.
- **Downstream work**: the roadmap's own targets are met. The README directs scaling limits, planar maps and random walks on BGW trees to other roadmaps built on Layers 1–4 and 5.1.
