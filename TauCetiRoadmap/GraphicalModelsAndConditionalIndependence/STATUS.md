<!--tauceti-status:v1 {"roadmap":"GraphicalModelsAndConditionalIndependence","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.3: define moussourisLaw on the binary four-cycle; prove it globally Markov and non-factorizing","state":"partial"},{"id":"Layer 4","remaining":"everything: acyclic digraphs (4.1), recursive factorization (4.2), d-separation and moralization (4.3), dagFactorizes_tfae (4.4)","state":"untouched"}],"readme_sha":"f0a2531abcd339dab2476bd7eabeebd3f1fb31c800ed7e26345b1ae43325be2e","roadmap":"GraphicalModelsAndConditionalIndependence","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: GraphicalModelsAndConditionalIndependence

This file documents the status of the GraphicalModelsAndConditionalIndependence roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The undirected theory is complete except for one counterexample. This covers the finite calculus of conditional independence and its agreement with Mathlib (Layer 1), the Markov properties and clique factorization (Layer 2), and the Hammersley–Clifford theorem with the positive-law equivalence (Layer 3). Moussouris' law has not landed, and the directed-acyclic-graph layer (Layer 4) has not begun.

### Named results

- **The Hammersley–Clifford theorem** — a positive law that is pairwise Markov for an undirected graph is a product of nonnegative functions of the graph's complete sets ([`IsPairwiseMarkov.factorizes_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/HammersleyClifford.html#SimpleGraph.IsPairwiseMarkov.factorizes_of_pos)). Evans's example shows that [positivity cannot be dropped](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/HammersleyClifford.html#TauCeti.GraphicalModel.exists_isPairwiseMarkov_and_not_factorizes).
- **The equivalence of the undirected Markov properties for positive laws** — factorization and the global, local and pairwise Markov properties coincide ([`markovProperties_tfae_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/HammersleyClifford.html#SimpleGraph.markovProperties_tfae_of_pos)). For every law, [factorization implies the global property](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Factorization.html#SimpleGraph.Factorizes.isGlobalMarkov), which implies the [local](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/UndirectedMarkov.html#SimpleGraph.IsGlobalMarkov.isLocalMarkov) and then the [pairwise](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/UndirectedMarkov.html#SimpleGraph.IsLocalMarkov.isPairwiseMarkov) one.
- **The Pearl–Paz theorem** — a positive pairwise Markov law is globally Markov ([`IsPairwiseMarkov.isGlobalMarkov_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/UndirectedMarkov.html#SimpleGraph.IsPairwiseMarkov.isGlobalMarkov_of_pos)). It rests on the intersection property, [`condIndep_union_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Intersection.html#TauCeti.GraphicalModel.condIndep_union_of_pos), which needs both positivity and disjointness.
- **The chain rule for conditional independence** — `A ⊥ (B ∪ D) | S` holds exactly when `A ⊥ B | S` and `A ⊥ D | S ∪ B`. This gives decomposition, weak union and contraction at once, for every law ([`condIndep_union_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/ChainRule.html#TauCeti.GraphicalModel.condIndep_union_iff)).
- **Agreement with Mathlib** — the finite margin identity for the point masses of a finite measure is Mathlib's `CondIndepFun` for the coordinate restrictions ([`condIndep_iff_condIndepFun`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeasureLaw.html#TauCeti.GraphicalModel.condIndep_iff_condIndepFun)).

### Notable definitions and infrastructure

- **Conditional independence by margins** — [`CondIndep`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/CondIndep.html#TauCeti.GraphicalModel.CondIndep) is the identity `p(x_S) p(x_{A∪B∪S}) = p(x_{A∪S}) p(x_{B∪S})` at every configuration. Its [factorization criterion](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/ChainRule.html#TauCeti.GraphicalModel.condIndep_iff_exists_eq_mul) characterises it, when the sets cover every variable, as a splitting `p = f · g` into functions of `A ∪ S` and of `B ∪ S`. This criterion is the step from factorization to the global property.
- **Clique factorization** — [`Factorizes`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Factorization.html#SimpleGraph.Factorizes) expresses a law as a product over complete sets. It is shown to be [equivalent to a product over maximal complete sets](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Factorization.html#SimpleGraph.factorizes_iff_exists_maximal), and it is stable under scaling and under adding edges.
- **Separation and the Markov properties** — [`IsVertexSetSeparator`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/SetSeparator.html#SimpleGraph.IsVertexSetSeparator) defines separation by walks. On top of it sit the pairwise, local and global Markov properties. Measure-level versions such as [`IsGlobalMarkovLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MarkovLaw.html#SimpleGraph.IsGlobalMarkovLaw) are shown to agree with the mass-function versions on finite state spaces.

### Roadmap coverage

Layers 1 and 2 are done. 1.2 is proved for finite measures rather than only probability measures, and 2.3 is proved in both its complete-set and maximal-set forms. Layer 3 is partial. 3.1 and 3.2 are proved, including the four-cycle Check showing that a positive law is not pairwise Markov ([`not_isPairwiseMarkov_cycleGraph_four`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/HammersleyClifford.html#TauCeti.GraphicalModel.not_isPairwiseMarkov_cycleGraph_four)). 3.3 is missing: there is no `moussourisLaw` in the tree. Layer 4 is untouched. A search finds no acyclic digraphs with parents and ancestors, no recursive factorization, no d-separation and no moral graph.

## The frontier

- **Moussouris' law (3.3)** — define `moussourisLaw` on the binary four-cycle and prove that it is globally Markov but does not factorize. Everything it needs, separation, the Markov properties and `Factorizes`, is in place.
- **Acyclic digraphs (4.1)** — define acyclicity, parents, descendants and ancestors for Mathlib's `Digraph`, with a topological order and the ancestral non-descendant set. Layer 4 does not depend on Layer 3, so this can start now.
- **Recursive factorization and the directed local property (4.2)** — define `DagFactorizes` by kernels and `IsDirectedLocalMarkov`. This needs 4.1.
- **d-separation and moralization (4.3)** — define open paths and `DSeparated`, and prove `dSeparated_iff_separates_moralGraphOn` for acyclic graphs. This needs 4.1 and the existing separation API.
- **The directed equivalence (4.4)** — prove `dagFactorizes_tfae` for probability laws without positivity. This needs 4.2, 4.3 and the existing `Factorizes.isGlobalMarkov`.
