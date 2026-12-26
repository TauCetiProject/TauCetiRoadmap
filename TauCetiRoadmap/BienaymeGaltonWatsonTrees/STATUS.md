<!--tauceti-status:v1 {"roadmap":"BienaymeGaltonWatsonTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"in 1.4: the ultrametric, continuity of rootDegree and child, measurability of vertexCount, density of finite trees","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.5: Kemperman's formula for general rotation-invariant functionals of the word, in expectation form","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the spine decomposition (5.1); the size-conditioned local limit theorem itself (5.4); the ratio limit (5.5)","state":"partial"}],"readme_sha":"013036f9ad5adf56f939bc3f8bbe25175acc6fcc9a058a0ff419d0d149f09b9a","roadmap":"BienaymeGaltonWatsonTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: BienaymeGaltonWatsonTrees

This file documents the status of the BienaymeGaltonWatsonTrees roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The codings (Layer 2) and weights and conditioning (Layer 4) are done, and the BGW law is done except for one form of Kemperman's formula. Kesten's theorem holds. What is left in Layer 5 is the final step of the size-conditioned local limit, the ratio limit for the size, and the spine decomposition. Layer 1 lacks a few topological facts.

### Named results

- **Kesten's theorem**: take an offspring law of mean m ≤ 1. The BGW tree conditioned to reach generation n converges in distribution to Kesten's tree, with no moment assumed beyond the mean ([`tendsto_integral_cond_survival`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Survival/LocalLimit.html#MeasureTheory.Measure.tendsto_integral_cond_survival)). The statement covers critical and subcritical laws together.
- **The size of a critical BGW tree**: for a critical law of span d and variance σ², n^(3/2)·P(|T| = n) → d/√(2πσ²) along n ≡ 1 (mod d). With infinite variance it reads P(|T| = n) = o(n^(−3/2)) ([`tendsto_bgwLaw_vertexCount`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/LocalLimit.html#MeasureTheory.Measure.tendsto_bgwLaw_vertexCount)).
- **Neveu's characterisation of the BGW law**: a measure on locally finite plane trees has the branching property for ν exactly when it is the BGW law of ν ([`isBGW_iff_eq_bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/BranchingProperty.html#MeasureTheory.Measure.isBGW_iff_eq_bgwLaw)).
- **Janson's limit of conditioned offspring numbers**: let ν be critical, not δ₁. Condition n offspring numbers to add up to n − 1. The first ℓ of them then converge jointly to independent numbers of law ν, without a variance assumption ([`tendsto_cond_offspring_prefix`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/OffspringSum/Conditioning.html#MeasureTheory.Measure.tendsto_cond_offspring_prefix)). The proof goes through the occupation frequencies and a subexponential lower bound.
- **Janson's fringe identity**: this is the expected number of fringe subtrees equal to s in the tree conditioned to have n vertices, with no moment assumption ([`lintegral_fringeCount`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/FringeSubtree.html#MeasureTheory.Measure.lintegral_fringeCount)).

### Notable definitions and infrastructure

- **The BGW law** ([`bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw)) is the image of an independent offspring field under pruning. Its generation sizes are the BGW process of PopulationDynamics, so that roadmap's extinction theory applies to the tree.
- **Kesten's tree** ([`kestenLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/KestenTree/Basic.html#MeasureTheory.Measure.kestenLaw)) now has the following:
  - size biasing on truncations and in grafting form ([`kestenLaw_graftSet`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Graft.html#MeasureTheory.Measure.kestenLaw_graftSet));
  - a single end when m ≤ 1;
  - generation sizes that form a process with size-biased immigration.

  Together with a [grafting criterion for convergence to it](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Graft.html#TauCeti.tendsto_integral_kestenLaw_iff_graftSet), this is what the local limits are measured against.
- **Janson's cylinder formula** ([`mul_sizeConditionedLaw_truncate_eq`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/CylinderFormula.html#MeasureTheory.Measure.mul_sizeConditionedLaw_truncate_eq)) gives the truncation probabilities of the size-conditioned tree in terms of conditioned offspring numbers. A [limit form](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/CylinderFormula.html#MeasureTheory.Measure.tendsto_sizeConditionedLaw_truncate) turns any limit of those numbers into a limit of the cylinders.

### Roadmap coverage

- **Layers 2 and 4 are done.** The last items were the bijection between unlabelled plane trees and Dyck words ([`equivDyckWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/DyckWord.html#TauCeti.PlaneTree.equivDyckWord)), the size asymptotics (4.5) and all four steps of 4.7. Those steps include the triangular-array local limit theorem.
- **Layer 3 is partial.** Kemperman's formula has its probabilistic form for trees and forests, and a combinatorial form with product weights. The expectation form for general rotation-invariant functionals of the word (3.5) is missing.
- **Layer 1 is partial.** 1.4 lacks the following:
  - the ultrametric;
  - the continuity of `rootDegree` and `child`;
  - the measurability of `vertexCount`;
  - the density of the finite trees.
- **Layer 5 is partial.**
  - 5.2 and 5.3 are done.
  - 5.1 lacks only the spine decomposition.
  - 5.4 has all its ingredients but not the theorem.
  - 5.5 has not begun.

## The frontier

- **Local limit of size-conditioned trees (5.4)**: the convergence of the size-conditioned law to Kesten's tree is not yet stated. The general route only needs three proved results combined through the truncation criterion: the cylinder limit, the limit of conditioned offspring numbers and Kesten's size-biasing formula. Under finite variance, the grafting form and the size asymptotics give a second route.
- **The ratio limit for the size (5.5)**: P(|T| = n + d)/P(|T| = n) → 1 has not begun. Its general route needs 5.4. Under finite variance it already follows from the size asymptotics.
- **The spine decomposition (5.1)**: the statement that the subtrees off the spine of Kesten's tree are independent BGW trees is missing for general ν. So far there are only its generation-size form and the left–right split for geometric offspring.
- **The rotation-weighted Kemperman formula (3.5)**: n·E[F; |F_r| = n] = r·E[F(ξ₁, …, ξₙ); S_n = n − r] for rotation-invariant F. Only the product-weight and counting forms exist.
- **Loose ends of the local topology (1.4)**: the four items listed under Layer 1 above.
