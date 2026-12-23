<!--tauceti-status:v1 {"roadmap":"GrowthFragmentationSpinesAndIntrinsicArea","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the family moment bound, sharp moments of the limit A and the zero event, and the diffuse intrinsic area measure (§§3.1, 3.2, 3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"bfef6fd9ebe62fb90f5ae97785c0f14a175749c6228cedad1b907244bacb93f3","roadmap":"GrowthFragmentationSpinesAndIntrinsicArea","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: GrowthFragmentationSpinesAndIntrinsicArea

This file documents the status of the GrowthFragmentationSpinesAndIntrinsicArea roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the measure-theoretic core of Layer 3 is in place: the extension of flows on the Ulam–Harris tree to finite measures on rays (§3.3). The rest of the roadmap has not begun. No spine, no martingale limit, no area measure and no conditional law has landed. The tree index holds no growth-fragmentation cell system for these layers to build on.

### Named results

- **Flows are exactly cylinder masses** — a family of masses on words is a flow (finite at the root, zero on words containing zero, additive over children) if and only if a unique finite measure on rays realises it on every cylinder. This is the roadmap's `extend_flow` ([`isRayFlow_iff_existsUnique`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.isRayFlow_iff_existsUnique)).
- **Measurability of the extension** — the measure on rays depends measurably on the whole array of masses, for the product σ-algebra on masses and the Giry σ-algebra on measures. This is what lets a random flow, such as the subtree areas, give a random measure ([`measurable_rayMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.measurable_rayMeasure)).
- **Determination by cylinders** — a finite measure on rays is determined by its cylinder masses ([`measure_ext_of_rayCylinder`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.measure_ext_of_rayCylinder)).

### Notable definitions and infrastructure

- **The ray extension** [`rayMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.rayMeasure) is total. It is the measure with the given cylinder masses when the input is a [flow](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.IsRayFlow), and zero otherwise. This is the `boundary` map that §3.4 needs.
- **Ray cylinders** [`rayCylinder`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.rayCylinder) form a π-system that [generates the product σ-algebra](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/RayMeasure.html#TauCeti.measurableSpace_pi_eq_generateFrom_rayCylinder) on $\mathbb N^{\mathbb N}$. Addresses use the roadmap's letter convention, with slot $i$ read as letter $i+1$ and a zero letter giving an empty cylinder. This fixes the boundary that Layers 3–5 share.

### Roadmap coverage

Layer 3 is partial. §3.3, the measurable extension from cylinders, is done. §3.1 (the endpoint moment of one family), §3.2 (sharp moments, the limit $A$ and the zero event) and §3.4 (the intrinsic area measure and its diffuseness) are not established. Layers 1, 2, 4, 5 and 6 are untouched: the tree index has nothing for the marked system, the spine's joint law, area bias, the profile, the observed-past projections or the triangulation constants.

## The frontier

- **Intrinsic area measure (§3.4)** — apply the ray extension to the subtree limits $A_u$, then prove that the result has mass $A$, sits on positive cells and has no atoms. This needs the subtree limits and their smoothing identity from §3.2.
- **Sharp moments of the area limit (§§3.1–3.2)** — the family moment bound $\mathbb E_1 J^p<\infty$ for $1\le p\le\gamma/\beta$, then convergence of $Z_n(\beta)$ to $A$ with moments finite exactly below $\gamma/\beta$. This is blocked on the GrowthFragmentations cell system and generation martingales, and nothing for them appears in the tree index.
- **The marked system and the exterior density (§§1.1–1.2)** — build the biased choice law on whole cells and prove `lift_spine` and `cone_density`. This needs the same cell system and BranchingRandomWalks' family spine.
- **The Esscher path law and one switch (§2.1)** — the tilted path law and the exponential switching time. Its suppliers are PositiveSelfSimilarMarkovProcesses and the Lévy compensation formula.
