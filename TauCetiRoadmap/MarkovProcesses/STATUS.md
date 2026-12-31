<!--tauceti-status:v1 {"roadmap":"MarkovProcesses","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cores (§1.2), full generator and bp-closure (§1.3), positive Hille–Yosida (§1.4), Trotter–Kurtz (§1.5), relatively bounded perturbation (§1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"527bac6ee04bda8db34aebcc0251f99487ab241072595f8c8bdf6dea777e74a0","roadmap":"MarkovProcesses","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: MarkovProcesses

This file documents the status of the MarkovProcesses roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first section of Layer 1, §1.1 on dissipative multivalued operators, is complete: single-valued generation from a dense range, maximality of generators, and generation by the part `A₀` of a multivalued operator. The rest of Layer 1 (§§1.2–1.6) is open, and nothing from Layers 2–12 has landed. Those layers cover transition functions, Feller processes, martingale problems, convergence, stationary laws and PDMPs.

### Named results

- **Generation by a dissipative linear relation (EK Theorem 1.4.3)** — if one positive shift of the closure of a dissipative multivalued `A` covers `cl D(A)`, the part `A₀` is single-valued and generates a strongly continuous contraction semigroup on `cl D(A)`; [`IsDissipativeRel.exists_contractionSemigroup_generator_graph_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Generation/Relation.html#TauCeti.Semigroups.IsDissipativeRel.exists_contractionSemigroup_generator_graph_eq).
- **Maximality of generators (EK Proposition 1.4.1)** — the generator of a strongly continuous contraction semigroup has no proper dissipative multivalued extension. This is a case of the maximality of every m-dissipative graph; [`ContractionSemigroup.maximal_isDissipativeRel_generator_graph`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Maximal.html#TauCeti.Semigroups.ContractionSemigroup.maximal_isDissipativeRel_generator_graph), [`IsMDissipative.maximal_isDissipativeRel_graph`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Maximal.html#TauCeti.Semigroups.IsMDissipative.maximal_isDissipativeRel_graph).
- **Generation from a dense range (EK Theorem 1.2.12)** — the closure of a densely defined dissipative operator generates a contraction semigroup once `λ − A` has dense range for one `λ > 0`; [`IsDissipative.exists_contractionSemigroup_generator_eq_closure_of_denseRange`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Generation/LumerPhillips.html#TauCeti.Semigroups.IsDissipative.exists_contractionSemigroup_generator_eq_closure_of_denseRange).
- **Closability of dissipative operators (EK Lemma 1.2.11)** — a densely defined dissipative operator is closable, even on an incomplete normed space, and its closure is dissipative; [`IsDissipative.isClosable`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Closure.html#TauCeti.Semigroups.IsDissipative.isClosable).

### Notable definitions and infrastructure

- **Dissipative linear relations** — the multivalued operators of §1.1. A relation is dissipative when `‖λx − y‖ ≥ λ‖x‖` for every pair, and the notion agrees with the usual one on graphs. Vertical pairs `(0, y)` with `y ∈ cl D(A)` vanish, which is why the part `A₀` is a genuine partial linear map ([`part_toLinearPMap_graph_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Part.html#TauCeti.Semigroups.IsDissipativeRel.part_toLinearPMap_graph_eq)). This is the language §§1.3–1.4 need for full generators and bp-closures; [`IsDissipativeRel`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Relation.html#TauCeti.Semigroups.IsDissipativeRel).
- **The supplier semigroup theory** — Tau Ceti's Lumer–Phillips theorem, Trotter–Kato theorem on a fixed space ([`tendstoUniformlyOn_realOperator_apply_of_tendsto_resolvent`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/TrotterKato.html#TauCeti.Semigroups.StronglyContinuousSemigroup.tendstoUniformlyOn_realOperator_apply_of_tendsto_resolvent)) and bounded perturbation theorem are in place. They are the starting points for §§1.5 and 1.6.

### Roadmap coverage

Layer 1 is partial. §1.1 is done. Searches of the tree found nothing for:

- general cores (§1.2), where the only core results are for Stone generators of unitary groups;
- measurable contraction semigroups, the full generator and the bp-closure (§1.3);
- the positive maximum principle and the Hille–Yosida theorem for positive semigroups (§1.4);
- Trotter–Kurtz on varying spaces (§1.5);
- the relatively bounded perturbation theorem (§1.6). Only the bounded case and Kato–Rellich, which is for self-adjoint operators, are present.

Layers 2–12 are untouched. Searches for sub-Markov transition semigroups on kernels, Feller semigroups, jump generators, martingale-problem solutions, Lévy-type generators, PDMPs and Harris's theorem found nothing. The nearest existing pieces are for finite state spaces and are not the roadmap's targets: the exponential of a Q-matrix, and [Doeblin's bound](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.tvToStationary_le_of_minorization) for a finite-state kernel with a given invariant law.

## The frontier

- **Cores (§1.2)** — prove that `D ⊆ D(A)` is a core iff it is dense and `λ − A|_D` has dense range, and that invariant dense subspaces are cores, for general contraction semigroups. With §1.1 done this is unblocked. The Stone-generator version is the only one in the tree.
- **The full generator (§1.3)** — measurable contraction semigroups on `B(E)` with pointwise integrals, the dissipativity and range of `Â`, and bp-closure. The dissipative-relation API is ready for it.
- **Positive semigroups on `C₀(E)` (§1.4)** — the positive maximum principle, positive and Feller semigroups, and the Hille–Yosida theorem for positive semigroups. Generation is available from §1.1. The conservativity criterion needs §1.3's bp-closure.
- **Transition semigroups (§2.1)** — sub-Markov semigroups of kernels and their cemetery extension, which open Layer 2. The definition can start now, but the statement that they form a measurable contraction semigroup needs §1.3.
- **Doeblin and Harris for general kernels (§12.1)** — existence and uniqueness of the invariant law, with geometric convergence in total variation and in the weighted norm. Only the finite-state bound exists, and this can proceed independently of the process layers.
