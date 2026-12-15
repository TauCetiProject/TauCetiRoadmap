<!--tauceti-status:v1 {"roadmap":"CountableStructureSpacesPartII","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"2313ead52f79ef05ecf1924a27b5fdc8cf9280e1f7dc44bdeb8c81bf1e890c5a","roadmap":"CountableStructureSpacesPartII","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: CountableStructureSpacesPartII

This file documents the status of the CountableStructureSpacesPartII roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's milestones are now proved. The first Friedman–Stanley theorem holds for graphs, linear orders and trees, and the Becker–Kechris universal embedding holds for arbitrary Borel S∞-spaces. All five characterisations of Borel completeness are proved, and so are the consequences of Layer 6, through to the placement of E₀ between smooth and Borel complete isomorphism.

### Named results

- **Graphs, linear orders and trees are Borel complete (Friedman–Stanley)** — isomorphism on every invariant Borel class of countable structures Borel reduces to isomorphism of [countable graphs](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/GraphClass.html#TauCeti.RelationalConfiguration.borelComplete_graphClass), [countable linear orders](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnravelOrder.html#TauCeti.RelationalConfiguration.borelComplete_linearOrderClass) and [countable trees](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnravelTree.html#TauCeti.RelationalConfiguration.borelComplete_treeClass).
- **The Becker–Kechris universal embedding** — every standard Borel space with a jointly measurable S∞-action embeds equivariantly and measurably into the codes of the universal language ([exists_measurableEmbedding_universalCode_of_measurableSMul₂](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.exists_measurableEmbedding_universalCode_of_measurableSMul₂)). As a result, a class is Borel complete exactly when [it receives every Borel S∞-orbit relation](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/PermSpace.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_measurableSMul₂).
- **Borel complete isomorphism relations are not Borel** — for any Borel complete class, the set of isomorphic pairs is not measurable ([not_measurableSet_classIso_of_borelComplete](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/NotBorel.html#TauCeti.RelationalConfiguration.not_measurableSet_classIso_of_borelComplete)). It follows that Scott heights in such a class are unbounded below ω₁ and that the relation does not reduce to E₀.
- **E₀ sits strictly between** — E₀ [reduces to every Borel complete class](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/EZero.html#TauCeti.RelationalConfiguration.borelReducible_eZero_of_borelComplete). At the other end, isomorphism of one unary predicate [is smooth](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnaryPredicate.html#TauCeti.RelationalConfiguration.isSmooth_isoSetoid_unaryPredicateLanguage) and reduces to E₀, but E₀ does not reduce to it.
- **The Friedman–Stanley obstruction** — a class carrying a rank that is bounded on its analytic subsets, and whose bounded pieces have Borel isomorphism relations, is not Borel complete ([not_borelComplete_of_rank_bounded](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/RankBounded.html#TauCeti.RelationalConfiguration.not_borelComplete_of_rank_bounded)).

### Notable definitions and infrastructure

- [BorelComplete](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.BorelComplete), with its transfer laws. A Borel complete class also [absorbs classes with function symbols](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Functional/BorelComplete.html#TauCeti.RelationalConfiguration.BorelComplete.borelReducible_functional), so restricting the definition to relational languages loses nothing.
- The [universal language](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.universalLanguage), with one relation symbol of each arity, and the [universal coding](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.universalCode) into it. Through this coding, an orbit relation reaches the space of codes, which is what the roadmap on universal G-spaces is to consume.
- [Scott height at most ω in unary languages](https://taucetiproject.org/docs/TauCeti/ModelTheory/Scott/Unary.html#TauCeti.scottHeight_le_omega0_of_unary), for structures of any cardinality. It holds because tuples of the same atomic type are automorphic. This is the bounded-rank side of the comparison.

### Roadmap coverage

All seven layers are done:

- **Layers 0–3:** the reducibility foundations, `BorelComplete` with the functional coding space, and Borel completeness of graphs, linear orders, trees and marked cover-graph trees.
- **Layer 4:** the universal embedding (4.2) is proved for arbitrary Borel S∞-spaces, under a different name from the README's `exists_equivariant_measurableEmbedding_universal`.
- **Layer 5:** all five conditions are proved equivalent. Conditions (3) and (4) are [borelComplete_iff_forall_isoSetoid](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_isoSetoid) and [borelComplete_iff_forall_measurableSet](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_measurableSet), and the function-symbol form of (3) is also in place.
- **Layer 6:** 6.1–6.5 are proved.

## The frontier

- **Nothing remains inside this roadmap.** Each milestone in the README has a corresponding proved declaration in the tree.
- **Downstream: Borel completeness of algebraic classes.** The README hands the characterisations, the functional coding space and the obstruction lemma to a separate roadmap. For example, that roadmap could use them on reduced abelian p-groups with the Ulm length. The non-Borel-completeness of countable torsion abelian groups belongs there, not here.
- **Downstream: universal G-spaces for closed subgroups of S∞.** This consumes the universal embedding, now available for Borel actions and not only continuous ones.
