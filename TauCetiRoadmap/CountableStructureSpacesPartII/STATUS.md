<!--tauceti-status:v1 {"roadmap":"CountableStructureSpacesPartII","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"2313ead52f79ef05ecf1924a27b5fdc8cf9280e1f7dc44bdeb8c81bf1e890c5a","roadmap":"CountableStructureSpacesPartII","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: CountableStructureSpacesPartII

This file documents the status of the CountableStructureSpacesPartII roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's milestones are proved. The first Friedman–Stanley theorem holds for graphs, linear orders and trees, and the Becker–Kechris universal embedding holds for arbitrary Borel S∞-spaces. All five characterisations of Borel completeness are proved, as are the consequences in Layer 6, up to placing E₀ strictly between smooth and Borel complete isomorphism. The latest work only revises the clique-tag gadget underneath the graph reduction.

### Named results

- **Graphs, linear orders and trees are Borel complete (Friedman–Stanley)** — isomorphism on every invariant Borel class of countable structures Borel reduces to isomorphism of [countable graphs](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/GraphClass.html#TauCeti.RelationalConfiguration.borelComplete_graphClass), of [countable linear orders](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnravelOrder.html#TauCeti.RelationalConfiguration.borelComplete_linearOrderClass) and of [countable trees](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnravelTree.html#TauCeti.RelationalConfiguration.borelComplete_treeClass).
- **The Becker–Kechris universal embedding** — every standard Borel space with a jointly measurable S∞-action embeds equivariantly and measurably into the codes of the universal language ([exists_measurableEmbedding_universalCode_of_measurableSMul₂](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.exists_measurableEmbedding_universalCode_of_measurableSMul₂)). So a class is Borel complete exactly when [it receives every Borel S∞-orbit relation](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/PermSpace.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_measurableSMul₂).
- **Borel complete isomorphism relations are not Borel** — for any Borel complete class, the set of isomorphic pairs is not measurable ([not_measurableSet_classIso_of_borelComplete](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/NotBorel.html#TauCeti.RelationalConfiguration.not_measurableSet_classIso_of_borelComplete)). It follows that Scott heights in such a class are unbounded below ω₁.
- **E₀ sits strictly between** — E₀ [reduces to every Borel complete class](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/EZero.html#TauCeti.RelationalConfiguration.borelReducible_eZero_of_borelComplete). At the other end, isomorphism of a single unary predicate [is smooth](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnaryPredicate.html#TauCeti.RelationalConfiguration.isSmooth_isoSetoid_unaryPredicateLanguage) and reduces to E₀, but E₀ does not reduce to it.
- **The Friedman–Stanley obstruction** — a class is not Borel complete if it carries a rank that is bounded on its analytic subsets and whose bounded pieces have Borel isomorphism relations ([not_borelComplete_of_rank_bounded](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/RankBounded.html#TauCeti.RelationalConfiguration.not_borelComplete_of_rank_bounded)).

### Notable definitions and infrastructure

- [BorelComplete](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.BorelComplete), with its transfer laws. A Borel complete class also [absorbs classes with function symbols](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Functional/BorelComplete.html#TauCeti.RelationalConfiguration.BorelComplete.borelReducible_functional), so nothing is lost by defining it for relational languages only.
- The [universal language](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.universalLanguage), with one relation symbol of each arity, and the [universal coding](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.universalCode) into it. This coding is how an orbit relation reaches the space of codes, and it is what the roadmap on universal G-spaces will consume.
- [Clique tags](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Clique/Tag.html#SimpleGraph.nonempty_iso_cliqueTag_iff), which erase vertex colours from a graph while keeping isomorphism type. Attaching a clique of size depending on the colour to each vertex turns colour-preserving isomorphism into plain graph isomorphism. This is the last step of the reduction to graphs.

### Roadmap coverage

All seven layers are done.

- **Layers 0–3:** the reducibility foundations, `BorelComplete` and the functional coding space, and Borel completeness of graphs, linear orders, trees, and trees given as cover graphs with a marked root.
- **Layer 4:** the universal embedding (4.2) is proved for arbitrary Borel S∞-spaces. Its name differs from the README's `exists_equivariant_measurableEmbedding_universal`.
- **Layer 5:** all five conditions are proved equivalent. Conditions (3) and (4) are [borelComplete_iff_forall_isoSetoid](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_isoSetoid) and [borelComplete_iff_forall_measurableSet](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_measurableSet).
- **Layer 6:** 6.1–6.5 are proved.

## The frontier

- **Nothing remains inside this roadmap.** Each milestone in the README has a corresponding proved declaration in the tree index.
- **Downstream: Borel completeness of algebraic classes.** The README hands the characterisations, the functional coding space and the obstruction lemma to a separate roadmap, for example for reduced abelian p-groups ranked by Ulm length. The non-Borel-completeness of countable torsion abelian groups belongs there, not here.
- **Downstream: universal G-spaces for closed subgroups of S∞.** This builds on the universal embedding, which now covers Borel actions as well as continuous ones.
