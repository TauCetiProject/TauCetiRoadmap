<!--tauceti-status:v1 {"roadmap":"GraphicalModelsAndConditionalIndependence","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"everything: acyclic digraphs (4.1), recursive factorization (4.2), d-separation and moralization (4.3), dagFactorizes_tfae (4.4)","state":"untouched"}],"readme_sha":"f0a2531abcd339dab2476bd7eabeebd3f1fb31c800ed7e26345b1ae43325be2e","roadmap":"GraphicalModelsAndConditionalIndependence","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: GraphicalModelsAndConditionalIndependence

This file documents the status of the GraphicalModelsAndConditionalIndependence roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The undirected theory is complete. It covers the finite calculus of conditional independence and its agreement with Mathlib (Layer 1), the Markov properties and clique factorization (Layer 2), and the Hammersley–Clifford theorem together with Moussouris' counterexample (Layer 3). The directed-acyclic-graph layer (Layer 4) has not begun.

### Named results

- **The Hammersley–Clifford theorem** — a positive law that is pairwise Markov for an undirected graph is a product of nonnegative functions of the graph's complete sets ([`IsPairwiseMarkov.factorizes_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/HammersleyClifford.html#SimpleGraph.IsPairwiseMarkov.factorizes_of_pos)). For positive laws, factorization and the global, local and pairwise Markov properties are therefore [equivalent](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/HammersleyClifford.html#SimpleGraph.markovProperties_tfae_of_pos).
- **Moussouris' counterexample** — on the binary four-cycle, the law with mass one on the eight monotone configurations is [globally Markov](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Moussouris.html#TauCeti.GraphicalModel.isGlobalMarkov_moussourisLaw) but [does not factorize](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Moussouris.html#TauCeti.GraphicalModel.not_factorizes_moussourisLaw). Without positivity, even the global Markov property does not give the Hammersley–Clifford conclusion.
- **The Pearl–Paz theorem** — a positive pairwise Markov law is globally Markov ([`IsPairwiseMarkov.isGlobalMarkov_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/UndirectedMarkov.html#SimpleGraph.IsPairwiseMarkov.isGlobalMarkov_of_pos)). It rests on the intersection property, [`condIndep_union_of_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Intersection.html#TauCeti.GraphicalModel.condIndep_union_of_pos), which needs both positivity and disjointness.
- **The chain rule for conditional independence** — `A ⊥ (B ∪ D) | S` holds exactly when `A ⊥ B | S` and `A ⊥ D | S ∪ B`. This gives decomposition, weak union and contraction at once, for every law ([`condIndep_union_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/ChainRule.html#TauCeti.GraphicalModel.condIndep_union_iff)).
- **Agreement with Mathlib** — for the point masses of a finite measure, the finite margin identity is Mathlib's `CondIndepFun` for the coordinate restrictions ([`condIndep_iff_condIndepFun`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeasureLaw.html#TauCeti.GraphicalModel.condIndep_iff_condIndepFun)).

### Notable definitions and infrastructure

- **Conditional independence by margins** — [`CondIndep`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/CondIndep.html#TauCeti.GraphicalModel.CondIndep) is the identity `p(x_S) p(x_{A∪B∪S}) = p(x_{A∪S}) p(x_{B∪S})` at every configuration. When the sets cover every variable, its [factorization criterion](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/ChainRule.html#TauCeti.GraphicalModel.condIndep_iff_exists_eq_mul) turns it into a splitting `p = f · g`, and this criterion is how factorization yields the global property.
- **Clique factorization** — [`Factorizes`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Factorization.html#SimpleGraph.Factorizes) expresses a law as a product over complete sets, and is [equivalent to a product over maximal complete sets](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Factorization.html#SimpleGraph.factorizes_iff_exists_maximal). Layer 4's route from recursive factorization to the directed global property is meant to pass through it.
- **Separation by walks** — [`IsVertexSetSeparator`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/SetSeparator.html#SimpleGraph.IsVertexSetSeparator) carries the global Markov property. It is the separation notion 4.3 needs in moral graphs.

### Roadmap coverage

Layers 1, 2 and 3 are done. 1.2 is proved for finite measures rather than only probability measures. 2.3 is proved in both its complete-set and maximal-set forms. 3.3 now has its full Checks, including the list of the eight configurations of positive mass and the conditional independences `{0} ⊥ {2} | {1, 3}` and `{1} ⊥ {3} | {0, 2}`. Layer 4 is untouched. A search of the tree finds no acyclicity, parents, ancestors or descendants for digraphs, no recursive factorization, no d-separation and no moral graph.

## The frontier

- **Acyclic digraphs (4.1)** — define acyclicity, parents, descendants and ancestors for Mathlib's `Digraph`, and prove the topological order and that the non-descendant set is ancestral. Nothing blocks this: Layer 4 does not depend on Layer 3.
- **Recursive factorization and the directed local property (4.2)** — define `DagFactorizes` by kernels and `IsDirectedLocalMarkov`. This needs 4.1.
- **d-separation and moralization (4.3)** — define open paths and `DSeparated`, and prove `dSeparated_iff_separates_moralGraphOn` for acyclic graphs. This needs 4.1 and the existing separation API.
- **The directed equivalence (4.4)** — prove `dagFactorizes_tfae` for probability laws without positivity. This needs 4.2, 4.3 and the existing [`Factorizes.isGlobalMarkov`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/Factorization.html#SimpleGraph.Factorizes.isGlobalMarkov).
