<!--tauceti-status:v1 {"roadmap":"LovaszLocalLemma","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"consolidate the duplicate TwoColoring/TwoColouring statements of 3.1","state":"done"},{"id":"Layer 4","remaining":"satisfiable_of_card_nbhd_le (4.1) and satisfiable_of_card_occurrences_le (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"Spencer's criterion lt_ramseyNumber_of_exp_mul_le, via RamseyNumbers 1.1 and 1.2","state":"untouched"}],"readme_sha":"c89d0489aa39593f913469714e858ccf5e6eff42920db75c8817d9eae157167f","roadmap":"LovaszLocalLemma","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: LovaszLocalLemma

This file documents the status of the LovaszLocalLemma roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local lemma itself is done in its general, lopsided and symmetric forms. So is the variable model that turns independent random variables into a dependency digraph, and so is the hypergraph-colouring application (Layers 1–3). The satisfiability criteria (Layer 4) and Spencer's Ramsey bound (Layer 5) have not begun.

### Named results

- **The general Lovász local lemma** — if each event is independent of the events outside its neighbourhood and `P(Aᵢ) ≤ xᵢ ∏_{j ∈ Γ(i)} (1 − xⱼ)` with `xᵢ ≤ 1`, then with probability at least `∏ (1 − xᵢ)` no event occurs ([`prod_one_sub_le_measureReal_iInter_compl`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.prod_one_sub_le_measureReal_iInter_compl)).
- **The lopsided local lemma** — the same lower bound needs only the conditional bounds the proof uses, over intersections of complements of non-neighbours. This is the Erdős–Spencer form ([`prod_one_sub_le_measureReal_iInter_compl_of_lopsided`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/Basic.html#TauCeti.Probability.prod_one_sub_le_measureReal_iInter_compl_of_lopsided)).
- **The symmetric local lemma** — if every event has probability at most `p` and at most `d` neighbours in a dependency digraph, and `e·p·(d + 1) ≤ 1`, then with positive probability no event occurs ([`measure_iInter_compl_pos_of_isDependencyDigraph`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.measure_iInter_compl_pos_of_isDependencyDigraph); the lopsided variant is [`measure_iInter_compl_pos`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/Basic.html#TauCeti.Probability.measure_iInter_compl_pos)).
- **The dependency digraph of the variable model** — events determined by independent random variables are independent of all events with which they share no variable ([`isDependencyDigraph_dependencyNbhd`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/VariableModel.html#TauCeti.Probability.isDependencyDigraph_dependencyNbhd)). There are also forms for finite and infinite product measures.
- **Property B under a local condition** — a finite hypergraph whose edges have at least `k` vertices and each meet at most `d` others, with `2e(d + 1) ≤ 2^k`, has a two-colouring with no monochromatic edge ([`exists_two_coloring_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColoring.html#TauCeti.exists_two_coloring_of_card_nbhd_le)).

### Notable definitions and infrastructure

- **Dependency digraphs** ([`IsDependencyDigraph`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/DependencyDigraph.html#TauCeti.Probability.IsDependencyDigraph)) require mutual independence of each event from the σ-algebra of its non-neighbours. This is the hypothesis every form of the lemma consumes. Mutually independent events have every digraph as a dependency digraph, and the complete digraph is always one.
- **The variable-sharing neighbourhood** ([`dependencyNbhd`](https://taucetiproject.org/docs/TauCeti/Probability/LovaszLocalLemma/VariableModel.html#TauCeti.Probability.dependencyNbhd)) is the one structure that every application instantiates, with vertices, clause variables or Ramsey edges as the variables.
- **Fair-coin cylinder probabilities** ([`infinitePi_uniformOn_univ_setOf_forall_eq_le`](https://taucetiproject.org/docs/TauCeti/Probability/ProductMeasure.html#TauCeti.infinitePi_uniformOn_univ_setOf_forall_eq_le)) bound the probability that independent uniform coordinates are constant on a finite set. This is the per-event estimate that the colouring argument feeds to the symmetric lemma.

### Roadmap coverage

Layers 1, 2 and 3 are done:
- Layer 1: items 1.1 (lopsided), 1.2 (general, with the dependency-digraph definition) and 1.3 (symmetric).
- Layer 2: item 2.1, the variable model.
- Layer 3: item 3.1, the local condition, and item 3.2, the [regular-hypergraph corollary](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColoring.html#TauCeti.exists_two_coloring_of_card_edges_le) for `k ≥ 9`.

Layers 4 (satisfiability) and 5 (Spencer's criterion) are untouched.

## The frontier

- **Satisfiability with sparse clause overlaps (4.1)** — prove `satisfiable_of_card_nbhd_le`. This should be close to Layer 3: a clause is falsified with probability at most `2^(−k)`, and the variable model and symmetric lemma apply. Clauses that contain a literal and its negation need separate handling. The clause vocabulary is copied from PropositionalSatisfiability into `Suggested.lean`, so nothing external blocks it.
- **Few occurrences per variable (4.2)** — `satisfiable_of_card_occurrences_le` follows from 4.1 with `d = k(t − 1)`. This needs only the counting step and the empty-formula case.
- **Spencer's criterion for `R(k, k)` (5.1)** — prove `lt_ramseyNumber_of_exp_mul_le` by colouring the edges of `K_n` with fair coins and taking one event per `k`-set. The remaining work is the neighbour count `binom(k, 2)·binom(n, k − 2)` and the passage to `n < R(k, k)`. The latter consumes the finite Ramsey theorem of RamseyNumbers 1.2; whether that has landed is not established here.
- **Consolidate the two Property B files** — the local-condition theorem exists twice, in `TwoColoring` and in `TwoColouring` as a `Finset` lemma ([`Finset.exists_two_colouring_of_card_nbhd_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/TwoColouring.html#Finset.exists_two_colouring_of_card_nbhd_le), TauCeti#53009). One should be kept, and the fair-coin lemmas in the two probability files should be merged likewise.
