<!--tauceti-status:v1 {"roadmap":"LovaszLocalLemma","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"consolidate the duplicate TwoColoring/TwoColouring statements of 3.1","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"c89d0489aa39593f913469714e858ccf5e6eff42920db75c8817d9eae157167f","roadmap":"LovaszLocalLemma","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: LovaszLocalLemma

This file documents the status of the LovaszLocalLemma roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved. That covers the local lemma in its general, lopsided and symmetric forms, the variable model, and all three applications: Property B for hypergraphs, the two satisfiability criteria and Spencer's bound for `R(k, k)`. What remains is tidying. One duplicate statement of Property B should be removed.

### Named results

- **The general Lovász local lemma**: if each event is independent of the events outside its neighbourhood, `P(Aᵢ) ≤ xᵢ ∏_{j ∈ Γ(i)} (1 − xⱼ)` and `xᵢ ≤ 1`, then with probability at least `∏ (1 − xᵢ)` no event occurs ([`prod_one_sub_le_measureReal_iInter_compl`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.prod_one_sub_le_measureReal_iInter_compl)). Its Erdős–Spencer lopsided form is [`prod_one_sub_le_measureReal_iInter_compl_of_lopsided`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/Basic.html#TauCeti.Probability.prod_one_sub_le_measureReal_iInter_compl_of_lopsided).
- **The symmetric local lemma**: if every event has probability at most `p` and at most `d` neighbours in a dependency digraph, and `e·p·(d + 1) ≤ 1`, then with positive probability no event occurs ([`measure_iInter_compl_pos_of_isDependencyDigraph`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.measure_iInter_compl_pos_of_isDependencyDigraph)). This is the form all three applications use.
- **Property B under a local condition**: a finite hypergraph whose edges have at least `k` vertices and each meet at most `d` others, with `2e(d + 1) ≤ 2^k`, has a two-colouring with no monochromatic edge ([`exists_two_coloring_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColoring.html#TauCeti.exists_two_coloring_of_card_nbhd_le)).
- **Satisfiability of formulas with sparse clause overlaps**: a CNF formula is satisfiable if every clause has at least `k` variables and shares a variable with at most `d` others, where `e(d + 1) ≤ 2^k` ([`satisfiable_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/LocalLemma.html#TauCeti.Propositional.satisfiable_of_card_nbhd_le)). The corollary for formulas with exactly `k` variables per clause and at most `t` occurrences per variable, with `e·k·t ≤ 2^k`, is [`satisfiable_of_card_occurrences_le`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/LocalLemma.html#TauCeti.Propositional.satisfiable_of_card_occurrences_le).
- **Spencer's lower bound for diagonal Ramsey numbers**: if `e · (binom(k, 2) · binom(n, k − 2) + 1) · 2 ≤ 2^binom(k, 2)`, then `n < R(k, k)` ([`lt_ramseyNumber_of_exp_mul_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/LocalLemma.html#TauCeti.lt_ramseyNumber_of_exp_mul_le)).

### Notable definitions and infrastructure

- **Dependency digraphs** ([`IsDependencyDigraph`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.IsDependencyDigraph)) require each event to be mutually independent of the σ-algebra of its non-neighbours. Every form of the lemma consumes this hypothesis.
- **The variable-sharing neighbourhood** ([`dependencyNbhd`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/VariableModel.html#TauCeti.Probability.dependencyNbhd)) is a [dependency digraph for events determined by independent variables](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/VariableModel.html#TauCeti.Probability.isDependencyDigraph_dependencyNbhd). All three applications instantiate it, with vertices, clause variables or edges of `K_n` as the variables.
- **Counting neighbours through shared elements** ([`Finset.card_filter_ne_and_not_disjoint_le`](https://taucetiproject.org/docs/TauCeti/Data/Finset/Card.html#Finset.card_filter_ne_and_not_disjoint_le)): if no element lies in more than `t` of the sets, at most `#(f a)·(t − 1)` others meet `f a`. This turns occurrence bounds into the degree bound the symmetric lemma needs.

### Roadmap coverage

All five layers are done. Layer 1 has the lopsided, general and symmetric lemmas (1.1–1.3). Layer 2 has the variable model (2.1). Layer 3 has the local-condition theorem and the [regular-hypergraph corollary](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColoring.html#TauCeti.exists_two_coloring_of_card_edges_le) for `k ≥ 9` (3.1–3.2). Layer 4 has both satisfiability criteria (4.1–4.2). Layer 5 has Spencer's criterion (5.1). The [finite Ramsey theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyProp_iff_ramseyNumber_le) that its route consumes is also in the tree. The only open item is housekeeping in Layer 3.

## The frontier

- **Consolidate the two Property B files**: the local-condition theorem still exists twice. It appears in `TwoColoring` and again in `TwoColouring` as [`Finset.exists_two_colouring_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColouring.html#Finset.exists_two_colouring_of_card_nbhd_le). One should be kept, with the other derived from it or removed.
- **Unify the fair-coin estimates**: the probability that uniform coordinates are constant on a finite set is proved separately for [infinite](https://taucetiproject.org/docs/TauCeti/Probability/ProductMeasure.html#TauCeti.infinitePi_uniformOn_univ_setOf_forall_eq_le) and [finite](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Finite/Basic.html#TauCeti.Probability.measureReal_pi_uniformOn_univ_bool_setOf_forall_eq_le) product measures. Whether one can be derived from the other is a clean-up question, not a mathematical gap.
- **Beyond the roadmap**: the asymptotic form of Spencer's bound, Shearer's region and the algorithmic local lemma are explicitly outside its scope. Any further work belongs to a new roadmap.
