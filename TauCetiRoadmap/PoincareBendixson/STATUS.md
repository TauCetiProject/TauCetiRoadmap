<!--tauceti-status:v1 {"roadmap":"PoincareBendixson","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"real-time section 1.3: flows and semiflows, alpha(y) in omega(x), bounded curves in proper spaces, extending a semiflow to a flow","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"orbit types and no small returns (3.1); the Whitney-Bebutov theorem (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"two components, uniqueness and disc closures of sides in plane and sphere; sections are arcs (4.2), needs 3.2","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4e7638fa6fd424de58c4c18febba6ed2cdbb46e09b4061b1018111674da122d0","roadmap":"PoincareBendixson","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: PoincareBendixson

This file documents the status of the PoincareBendixson roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the eight layers have started. In Layer 1, limit sets over a general time monoid are largely done. Layer 4 has Jordan separation for the plane, the sphere and their open subsets. Chain transitivity, local sections, the crossing argument, the Poincaré–Bendixson theorems themselves and their applications have not begun.

### Named results

- **Jordan separation of the plane** ([`TauCeti.instHasJordanSeparationComplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Sides.html#TauCeti.instHasJordanSeparationComplex)) — the inside and the outside of a Jordan curve in `ℂ` are a pair of sides. The same holds in [every two-dimensional real normed space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Sides.html#TauCeti.hasJordanSeparation_of_finrank_eq_two).
- **Jordan separation of the 2-sphere** ([`TauCeti.hasJordanSeparation_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/SphereSeparation.html#TauCeti.hasJordanSeparation_sphere)) — every Jordan curve in the unit sphere of a three-dimensional inner product space has a pair of sides. The proof moves the curve to a great circle, whose [open hemispheres](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Hemisphere/Sides.html#TauCeti.isSidePair_setOf_inner_eq_zero) are the sides.
- **Connectedness of ω-limit sets** ([`Flow.isConnected_omegaLimit_of_hasBasis`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/OmegaLimit.html#Flow.isConnected_omegaLimit_of_hasBasis)) — an orbit that stays in a compact set has a connected limit set, provided the time filter has a basis of preconnected sets.
- **Compactness and attraction of limit sets** ([`TauCeti.isCompact_omegaLimit_of_eventually_mem`](https://taucetiproject.org/docs/TauCeti/Dynamics/OmegaLimit.html#TauCeti.isCompact_omegaLimit_of_eventually_mem)) — a trajectory that eventually stays in a compact set has a compact limit set inside it. That set is nonempty for a nontrivial filter, and the trajectory eventually enters every open neighbourhood of it.
- **Limit sets are mapped onto themselves** ([`Flow.image_omegaLimit_eq_of_eventually_mem`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/OmegaLimit.html#Flow.image_omegaLimit_eq_of_eventually_mem)) — under the same compactness, each time map carries the limit set onto itself whenever translation preserves the time filter.

### Notable definitions and infrastructure

- **Jordan separation** ([`TauCeti.HasJordanSeparation`](https://taucetiproject.org/docs/TauCeti/Topology/JordanCurve/Sides.html#TauCeti.HasJordanSeparation)) — the class that Layers 5–7 are written against. Because it [passes along open embeddings](https://taucetiproject.org/docs/TauCeti/Topology/JordanCurve/Sides.html#TauCeti.HasJordanSeparation.of_isOpenEmbedding), discs, annuli and the punctured plane inherit it from the plane and the sphere.
- **Pairs of sides** ([`TauCeti.IsSidePair`](https://taucetiproject.org/docs/TauCeti/Topology/JordanCurve/Sides.html#TauCeti.IsSidePair)) — sides of a curve need not be connected or unique. The key fact for trapping orbits is already in place: a [preconnected set missing the curve lies in one side](https://taucetiproject.org/docs/TauCeti/Topology/JordanCurve/Sides.html#TauCeti.IsSidePair.subset_or_subset).

### Roadmap coverage

**Layer 1 is partial.** The general-monoid statements of 1.1 and 1.2 are proved: compactness, attraction, surjectivity, convergent trajectories and connectedness, plus the fact that limit sets of points inside a limit set stay inside it. Translation invariance is proved for `atBot` on a group and for `atTop` on the nonnegative reals. The facts do not show the discrete-time instances, and the real-time section 1.3 has not started.

**Layer 4 is partial.** Section 4.1 has the class, the API for sides, transfer along open embeddings, and the instances for `ℂ`, the Euclidean plane, `S²` and open subsets. The sharper plane and sphere statements are missing: the sides as the two components of the complement, their uniqueness, and closures homeomorphic to a closed disc. Section 4.2 has not started.

**Layers 2, 3, 5, 6, 7 and 8 are untouched.** This is the roadmap's first report, so this judgement rests on this window's material alone.

## The frontier

- **Real-time limit sets (1.3)** — specialise Layer 1 to real flows and semiflows (ω- and α-limit sets) and prove `α(y) ⊆ ω(x)`. Also needed are the bounded-curve lemma in proper spaces and the extension of a semiflow on a compact invariant set to a flow. Nothing blocks this.
- **Internal chain transitivity (Layer 2)** — the definition, the metric form, and the theorem that a compactly confined ω-limit set is internally chain transitive. It needs only 1.1.
- **No small returns and the Whitney–Bebutov theorem (3.1–3.2)** — local sections through every non-fixed point. This is the main prerequisite for 4.2 and for all of Layer 5.
- **The rest of 4.1** — in the plane and on the sphere, the sides are the two components of the complement, are unique, and close up to discs. The README expects these to be transported from Tau Ceti's theorems for `ℂ` and from the Schoenflies theorem on the sphere.
- **Sections are arcs (4.2)** — on a surface, every section can be taken to be an open arc. This waits on 3.2.
