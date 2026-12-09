<!--tauceti-status:v1 {"roadmap":"EtaleHomotopyTypes","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"homotopy pro-local systems and Isaksen's model structure; needs the pro-universe extension gap","state":"untouched"},{"id":"Layer 1","remaining":"coverings of pro-spaces and classifying pro-spaces","state":"untouched"},{"id":"Layer 2","remaining":"materialization, vanishing of profinite derived limits, relative monodromy","state":"untouched"},{"id":"Layer 3","remaining":"3.0b and all of 3.1-3.9d: rigid hypercovers, Et(X), its cohomology, product formulas, homotopy sequence","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"fea9cb870e7fce75e9de0614c18e2cb50c6934cfe5bd82c527b7b08b547e5787","roadmap":"EtaleHomotopyTypes","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EtaleHomotopyTypes

This file documents the status of the EtaleHomotopyTypes roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the groundwork exists so far. The profinite completion of a pro-group (§3.0a, the first item of Layer 3) has landed with its universal property, along with three of the pro-object facts the roadmap expects from AdicSpacesPartII. The homotopy theory of pro-spaces (Layer 0) has not begun, and neither has anything that depends on it: coverings, materialization, the rigid étale type, arithmetic mapping classes, Betti realization and p-completion.

### Named results

- **The universal property of profinite completion of pro-groups** — continuous homomorphisms from the completion of a pro-group G to a profinite group H correspond naturally to pro-group maps from G to the finite quotients of H ([`proGroupProfiniteCompletion.homProEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Completion.html#TauCeti.proGroupProfiniteCompletion.homProEquiv)). For a system of finite groups, the unit is an isomorphism ([`isIso_unit`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Completion.html#TauCeti.proGroupProfiniteCompletion.isIso_unit)).
- **Finite targets of cofiltered profinite limits** — a continuous homomorphism from a cofiltered limit of profinite groups to a finite group factors through some stage, without assuming surjective transitions or countable indices ([`ProfiniteGrp.exists_comp_eq_of_isLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/CofilteredLimit.html#ProfiniteGrp.exists_comp_eq_of_isLimit)).
- **Cofinal invariance of pro-objects** — restricting a presentation along an initial functor of index categories gives an isomorphic pro-object, naturally in the diagram ([`Pro.isIso_reindex`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Reindex.html#TauCeti.Pro.isIso_reindex)).
- **Cofinite directed presentations** — every small cofiltered category receives an initial functor from the opposite of a nonempty directed poset in which each element has only finitely many predecessors ([`IsCofiltered.exists_cofinite_directed`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Filtered/CofiniteDirected.html#TauCeti.IsCofiltered.exists_cofinite_directed)).
- **Level representations of composable chains** — every chain of n composable pro-morphisms is isomorphic to a chain of natural transformations over one index. This also holds over a cofinite directed index ([`Pro.exists_nonempty_iso_comp_lim`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/LevelRepresentation.html#TauCeti.Pro.exists_nonempty_iso_comp_lim), [cofinite form](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/LevelRepresentation.html#TauCeti.Pro.exists_cofinite_directed_nonempty_iso_comp_lim)).

### Notable definitions and infrastructure

- [`proGroupProfiniteCompletion`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Completion.html#TauCeti.proGroupProfiniteCompletion) is the limit in profinite groups of the completions of the stages, not the completion of the abstract limit. This is the object §3.6 needs in order to compare the raw fundamental pro-group with the étale fundamental group.
- [`ProfiniteGrp.toPro`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Pro.html#ProfiniteGrp.toPro) regards a profinite group as the pro-group of its finite quotients, functorially. This is how profinite targets enter pro-group Hom sets.
- [`FinsetWithGreatest`](https://taucetiproject.org/docs/TauCeti/Order/CofiniteDirected.html#TauCeti.FinsetWithGreatest), the finite subsets with a greatest element, is the cofinite directed index behind the reindexing theorem. §2.2's finite predecessor products need exactly this kind of index.

### Roadmap coverage

Layer 3 is partial: §3.0a appears complete (definition, functoriality, universal property, and the finite-system isomorphism), while §3.0b and §§3.1–3.9d (rigid covers and hypercovers, Et(X), its cohomology, product formulas and the homotopy sequence) are untouched. Layers 0, 1, 2, 4, 5 and 6 have nothing landed. Of the AdicSpacesPartII pro-object inputs, cofinal invariance and cofinite reindexing are in place, and level representations are in place for morphisms and composable chains. Universe extension and monomorphism presentations are missing.

## The frontier

- **§0.1 Homotopy pro-local systems** — the entry point of Layer 0, and nothing of it exists yet. It needs the pro-universe extension gap (a fully faithful comparison of Pro carriers under universe enlargement), which has not landed, together with AlgebraicTopology's direct local coefficients.
- **Level representations of finite loopless diagrams** — the gap asks for arbitrary finite diagrams without nonidentity endomorphisms, but only chains have landed. Layer 0's model structure lists this gap as an input.
- **§3.0b Induced maps of étale fundamental groups** — `fundamentalGroupMap` restated on the finite étale carrier. It has no dependency on Layers 0–2, and its continuity and functoriality are owned by EtaleCohomologyFoundations §F.0.2.
- **§2.2 Vanishing of profinite derived limits** — cofinite reindexing is now available for the finite predecessor products of the suggested route. It still needs nonabelian lim¹ from AlgebraicTopology Stage 8 and ProfiniteProPGroups Layer 0.
- **§0.2 Isaksen model structure** — blocked on §0.1, on Kan–Quillen properness (GeneralizedCohomology §G2.1) and on the simplicial Postnikov gaps in AlgebraicTopology.
