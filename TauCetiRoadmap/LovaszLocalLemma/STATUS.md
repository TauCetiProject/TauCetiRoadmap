<!--tauceti-status:v1 {"roadmap":"LovaszLocalLemma","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"c89d0489aa39593f913469714e858ccf5e6eff42920db75c8817d9eae157167f","roadmap":"LovaszLocalLemma","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: LovaszLocalLemma

This file documents the status of the LovaszLocalLemma roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved. That covers the local lemma in its general, lopsided and symmetric forms, the variable model, and all three applications: Property B for hypergraphs, the two satisfiability criteria and Spencer's bound for `R(k, k)`. The housekeeping items named in the last report, a duplicate Property B statement and a duplicated fair-coin estimate, are no longer in the tree. The roadmap's warning example, that pairwise independence is not enough, is now formal too.

### Named results

- **The general Lovász local lemma**: if each event is independent of the events outside its neighbourhood, `P(Aᵢ) ≤ xᵢ ∏_{j ∈ Γ(i)} (1 − xⱼ)` and `xᵢ ≤ 1`, then with probability at least `∏ (1 − xᵢ)` no event occurs ([`prod_one_sub_le_measureReal_iInter_compl`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.prod_one_sub_le_measureReal_iInter_compl)). Its Erdős–Spencer lopsided form is [`prod_one_sub_le_measureReal_iInter_compl_of_lopsided`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/Basic.html#TauCeti.Probability.prod_one_sub_le_measureReal_iInter_compl_of_lopsided).
- **The symmetric local lemma**: if every event has probability at most `p` and at most `d` neighbours in a dependency digraph, and `e·p·(d + 1) ≤ 1`, then with positive probability no event occurs ([`measure_iInter_compl_pos_of_isDependencyDigraph`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.measure_iInter_compl_pos_of_isDependencyDigraph)). All three applications use this form.
- **Property B under a local condition**: a finite hypergraph whose edges have at least `k` vertices and each meet at most `d` others, with `2e(d + 1) ≤ 2^k`, has a two-colouring with no monochromatic edge ([`exists_two_coloring_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColoring.html#TauCeti.exists_two_coloring_of_card_nbhd_le)).
- **Satisfiability of formulas with sparse clause overlaps**: a CNF formula is satisfiable if every clause has at least `k` variables and shares a variable with at most `d` others, where `e(d + 1) ≤ 2^k` ([`satisfiable_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/LocalLemma.html#TauCeti.Propositional.satisfiable_of_card_nbhd_le)). Its corollary bounds occurrences per variable instead, with `e·k·t ≤ 2^k` ([`satisfiable_of_card_occurrences_le`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/LocalLemma.html#TauCeti.Propositional.satisfiable_of_card_occurrences_le)).
- **Spencer's lower bound for diagonal Ramsey numbers**: if `e · (binom(k, 2) · binom(n, k − 2) + 1) · 2 ≤ 2^binom(k, 2)`, then `n < R(k, k)` ([`lt_ramseyNumber_of_exp_mul_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/LocalLemma.html#TauCeti.lt_ramseyNumber_of_exp_mul_le)).

### Notable definitions and infrastructure

- **Dependency digraphs** ([`IsDependencyDigraph`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.IsDependencyDigraph)) require each event to be mutually independent of the σ-algebra of its non-neighbours. Every form of the lemma uses this hypothesis. The three parity events on two fair bits show that pairwise independence does not suffice: their [empty digraph is not a dependency digraph](https://taucetiproject.org/docs/TauCeti/Examples/Probability/LovaszLocalLemma.html#TauCeti.Examples.LovaszLocalLemma.not_isDependencyDigraph_parityEvent_empty), and the bound `1/8` the lemma would give [fails](https://taucetiproject.org/docs/TauCeti/Examples/Probability/LovaszLocalLemma.html#TauCeti.Examples.LovaszLocalLemma.measureReal_iInter_compl_parityEvent_lt_prod).
- **The variable-sharing neighbourhood** ([`dependencyNbhd`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/VariableModel.html#TauCeti.Probability.dependencyNbhd)) is a [dependency digraph for events determined by independent variables](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/VariableModel.html#TauCeti.Probability.isDependencyDigraph_dependencyNbhd). All three applications instantiate it, with vertices, clause variables or edges of `K_n` as the variables.
- **The equality case for independent events**: when the events are mutually independent, the probability that none occurs [is the product of the probabilities of their complements](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Basic.html#ProbabilityTheory.iIndepSet.measureReal_iInter_compl_eq_prod). This is the case in which the general lemma's bound is attained.

### Roadmap coverage

All five layers are done. Layer 1 has the lopsided, general and symmetric lemmas (1.1–1.3), and the pairwise-independence counterexample from its Examples. Layer 2 has the variable model (2.1). Layer 3 has the local-condition theorem and the [regular-hypergraph corollary](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColoring.html#TauCeti.exists_two_coloring_of_card_edges_le) for `k ≥ 9` (3.1–3.2). It now has a single statement of 3.1, since the parallel `TwoColouring` file is gone from the tree. Layer 4 has both satisfiability criteria (4.1–4.2). Layer 5 has Spencer's criterion (5.1), and the [finite Ramsey theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyProp_iff_ramseyNumber_le) that its route uses is in the tree.

## The frontier

- **Worked examples for the applications**: the README's examples for Layers 3 to 5 do not appear in the tree. These are the Fano plane, the cyclic-interval hypergraphs to which 3.2 applies, the all-sign-patterns unsatisfiable formula and the admissible ranges of `n` in Spencer's criterion. A search for them found nothing. They are illustrations, not milestones.
- **Beyond the roadmap**: the asymptotic form of Spencer's bound, Shearer's region and the optimality of `e`, and the algorithmic local lemma are explicitly outside the roadmap's scope. Any further work belongs to a new roadmap.
