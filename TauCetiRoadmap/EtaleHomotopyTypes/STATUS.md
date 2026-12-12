<!--tauceti-status:v1 {"roadmap":"EtaleHomotopyTypes","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"homotopy pro-local systems and Isaksen's model structure; needs the pro-universe-extension comparison for simplicial sets","state":"untouched"},{"id":"Layer 1","remaining":"coverings of pro-spaces and classifying pro-spaces; the monomorphism-presentation input to §1.2 is in place","state":"untouched"},{"id":"Layer 2","remaining":"materialization, vanishing of profinite derived limits, relative monodromy","state":"untouched"},{"id":"Layer 3","remaining":"3.0b and all of 3.1-3.9d: rigid hypercovers, Et(X), its cohomology, product formulas, homotopy sequence","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"53344a48c92c86bd13a5e1ee660f6f30b3063d81f65358251616b68947ed7796","roadmap":"EtaleHomotopyTypes","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: EtaleHomotopyTypes

This file documents the status of the EtaleHomotopyTypes roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only groundwork exists. The profinite completion of a pro-group (§3.0a, the first item of Layer 3) is complete, and four of the five pro-object inputs the roadmap expects from AdicSpacesPartII are fully or partly in place. The homotopy theory of pro-spaces (Layer 0) has not begun, and neither has anything built on it: coverings, materialization, the rigid étale type, arithmetic mapping classes, Betti realization and p-completion.

### Named results

- **The universal property of profinite completion of pro-groups** — continuous homomorphisms from the completion of a pro-group G to a profinite group H correspond naturally to pro-group maps from G to the finite quotients of H ([`proGroupProfiniteCompletion.homProEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Completion.html#TauCeti.proGroupProfiniteCompletion.homProEquiv)). The key step is that a continuous homomorphism from a cofiltered limit of profinite groups to a finite group factors through some stage, with no surjectivity or countability assumptions ([`ProfiniteGrp.exists_comp_eq_of_isLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/CofilteredLimit.html#ProfiniteGrp.exists_comp_eq_of_isLimit)).
- **Injective presentations of pro-group monomorphisms** — a morphism of pro-groups is a monomorphism exactly when it is isomorphic to one induced by injective homomorphisms over a single small cofiltered index ([`Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/EpiMono.html#TauCeti.Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective)).
- **Level representations of composable chains** — every chain of n composable pro-morphisms is isomorphic to a chain of natural transformations over one index, which can also be taken cofinite directed ([`Pro.exists_nonempty_iso_comp_lim`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/LevelRepresentation.html#TauCeti.Pro.exists_nonempty_iso_comp_lim)).
- **Cofinal invariance of pro-objects** — restricting a presentation along an initial functor of index categories gives an isomorphic pro-object, naturally in the diagram ([`Pro.isIso_reindex`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Reindex.html#TauCeti.Pro.isIso_reindex)).
- **Cofinite directed presentations** — every small cofiltered category receives an initial functor from the opposite of a nonempty directed poset in which each element has only finitely many predecessors ([`IsCofiltered.exists_cofinite_directed`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Filtered/CofiniteDirected.html#TauCeti.IsCofiltered.exists_cofinite_directed)).

### Notable definitions and infrastructure

- [`proGroupProfiniteCompletion`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Completion.html#TauCeti.proGroupProfiniteCompletion) is the limit in profinite groups of the completions of the stages, not the completion of the abstract limit. This is the object §3.6 needs to compare the raw fundamental pro-group with the étale fundamental group.
- [`Functor.mapPro`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Map.html#CategoryTheory.Functor.mapPro) prolongs a functor to pro-objects. It is computed levelwise on presented pro-objects and is [fully faithful when the functor is](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Map.html#CategoryTheory.Functor.FullyFaithful.mapPro), which is the general mechanism a universe-enlargement comparison of Pro carriers would use.
- [`ProfiniteGrp.toPro`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Pro.html#ProfiniteGrp.toPro) regards a profinite group as the pro-group of its finite quotients, functorially. This is how profinite targets enter pro-group Hom sets.

### Roadmap coverage

Layer 3 is partial: §3.0a is complete (definition, functoriality, universal property, and the finite-system isomorphism), while §3.0b and §§3.1–3.9d (rigid covers and hypercovers, Et(X), its cohomology, product formulas and the homotopy sequence) are untouched. Layers 0, 1, 2, 4, 5 and 6 have nothing landed. Of the AdicSpacesPartII §R0.19.9 inputs, cofinal invariance, cofinite reindexing and monomorphism presentations are in place, and level representations exist for chains but not for general finite loopless diagrams. Universe extension is still missing, although the fully faithful prolongation of functors to pro-objects now exists.

## The frontier

- **§0.1 Homotopy pro-local systems** — the entry point of Layer 0, with nothing of it yet. It needs the pro-universe-extension gap: a fully faithful comparison of Pro carriers on simplicial sets under universe enlargement. The general prolongation is there, but the comparison itself has not been stated. It also needs AlgebraicTopology's direct local coefficients.
- **Level representations of finite loopless diagrams** — only chains have landed, and the gap asks for arbitrary finite diagrams without nonidentity endomorphisms. §§0.1, 0.2 and 1.2 list it as an input.
- **§3.0b Induced maps of étale fundamental groups** — `fundamentalGroupMap` on the finite étale carrier. It does not depend on Layers 0–2, and its continuity and functoriality are owned by EtaleCohomologyFoundations §F.0.2.
- **§2.2 Vanishing of profinite derived limits** — cofinite reindexing is available for the finite predecessor products of the suggested route. It still needs nonabelian lim¹ from AlgebraicTopology Stage 8 and ProfiniteProPGroups Layer 0.
- **§1.2 Covering associated to a sub-pro-group** — its monomorphism-presentation input has now landed, but it is blocked on §1.1 (coverings of pro-spaces) and on the model structure of §0.2.
