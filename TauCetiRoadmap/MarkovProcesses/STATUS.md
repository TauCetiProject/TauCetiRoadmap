<!--tauceti-status:v1 {"roadmap":"MarkovProcesses","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"EK 1.4.1 and 1.4.3, cores (1.2), full generator (1.3), positive Hille–Yosida (1.4), Trotter–Kurtz (1.5), relatively bounded perturbation (1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"50914995ed3a7bf20ec02f37a90000814c7f082f67feb91237abc9227ae2e726","roadmap":"MarkovProcesses","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: MarkovProcesses

This file documents the status of the MarkovProcesses roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The first item of §1.1 is proved: densely defined dissipative operators are closable, and the closure generates a contraction semigroup when one shift has dense range. The rest of Layer 1 is open, and nothing from Layers 2–12 (transition functions, Feller processes, martingale problems, convergence, PDMPs and their ergodicity) has landed.

### Named results

- **Generation from a dense range (EK Theorem 1.2.12)**: the closure of a densely defined dissipative operator generates a strongly continuous contraction semigroup once `λ − A` has dense range for one `λ > 0`; [`IsDissipative.exists_contractionSemigroup_generator_eq_closure_of_denseRange`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Generation/LumerPhillips.html#TauCeti.Semigroups.IsDissipative.exists_contractionSemigroup_generator_eq_closure_of_denseRange).
- **Closability of dissipative operators (EK Lemma 1.2.11)**: a densely defined dissipative operator is closable, even on an incomplete normed space, and its closure is dissipative; [`IsDissipative.isClosable`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Closure.html#TauCeti.Semigroups.IsDissipative.isClosable), [`IsDissipative.closure`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Closure.html#TauCeti.Semigroups.IsDissipative.closure).

### Notable definitions and infrastructure

- **Dissipative linear relations**: the multivalued operators of §1.1, a relation being dissipative when `‖λx − y‖ ≥ λ‖x‖` for every pair. It is stable under closure and agrees with the usual notion on graphs. It also has the vanishing of vertical pairs `(0, y)` with `y` in the closure of the domain, which EK 1.4.3 needs; [`IsDissipativeRel`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Dissipative/Relation.html#TauCeti.Semigroups.IsDissipativeRel).
- **The supplier semigroup theory**: Tau Ceti's Lumer–Phillips theorem, Trotter–Kato theorem on a fixed space and bounded perturbation theorem are in place. These are the tools §§1.1, 1.5 and 1.6 build on.

### Roadmap coverage

Layer 1 is partial. In §1.1 the single-valued generation theorem is done. Still missing are maximality of generators among dissipative relations (EK 1.4.1) and generation by the part `A₀` of a multivalued operator (EK 1.4.3). The tree has none of the following:

- the core criterion of §1.2 (the only core results are for Stone generators of unitary groups);
- the full generator and bp-closure of §1.3;
- the positive maximum principle and positive Hille–Yosida of §1.4;
- Trotter–Kurtz on varying spaces (§1.5);
- the relatively bounded perturbation theorem of §1.6.

Layers 2–12 are untouched: searches for sub-Markov transition semigroups, Markov families on `D`, Feller processes, jump generators, martingale-problem solutions, Lévy-type operators, Courrège's theorem and PDMPs found nothing. For Layer 12, the tree does have [Doeblin's bound](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Dobrushin.html#ProbabilityTheory.Kernel.tvToStationary_le_of_minorization), but only for a Markov kernel on a finite state space with a given invariant law. §12.1's Doeblin theorem on a general space, which concludes that the invariant law exists and is unique, is not there, and neither is Harris's theorem.

## The frontier

- **Finishing §1.1**: prove that the generator of a contraction semigroup is maximal among dissipative linear relations (EK 1.4.1), and that the part `A₀` generates on `cl D(A)` (EK 1.4.3). The dissipative-relation API and the Lumer–Phillips route are already in place.
- **Cores (§1.2)**: a subspace of `D(A)` is a core iff it is dense and `λ − A` restricted to it has dense range, and invariant dense subspaces are cores, for general contraction semigroups. The tree has this only for Stone generators.
- **Positive semigroups on `C₀(E)` (§1.4)**: the positive maximum principle, positive and Feller semigroups, and Hille–Yosida for positive semigroups. This needs §1.1, which is done for single-valued operators, and §1.3 for the conservativity condition through bp-closure.
- **Transition semigroups (§2.1)**: sub-Markov semigroups of kernels, which open Layer 2. The definition does not depend on the rest of Layer 1.
- **Doeblin and Harris for general kernels (§12.1)**: existence and uniqueness of the invariant law, with geometric convergence in total variation and in the weighted norm. Only the finite-state Doeblin bound with a given invariant law exists, so this can be started independently of the process layers.
