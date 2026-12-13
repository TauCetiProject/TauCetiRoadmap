<!--tauceti-status:v1 {"roadmap":"PropositionalSatisfiability","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Tseitin size bound card_tseitin_le and variable/non-tautology facts (2.3), and the Plaisted-Greenbaum transformation (2.4)","state":"partial"},{"id":"Layer 3","remaining":"refutational completeness and the subsumption theorem (3.3); Horn completeness and least models for unit resolution (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"RUP subset/tautology cases and hint chains (6.1), the IsRAT predicate (6.2), DRAT soundness (6.3), comparison with Std.Sat.CNF (6.4)","state":"partial"}],"readme_sha":"4bcc12d7990491a46b8bf1c8ea1ca70cb57516b744e67a2daedd0462a9e8970c","roadmap":"PropositionalSatisfiability","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: PropositionalSatisfiability

This file documents the status of the PropositionalSatisfiability roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done except for the Tseitin size bounds and the Plaisted–Greenbaum transformation. Layer 3 has soundness, Davis–Putnam elimination and the pigeonhole formulas, but not refutational completeness. Layer 6 has started with reverse unit propagation, blocked clauses and the satisfiability-preservation lemma behind RAT. Layers 4 and 5 (unit propagation, the DPLL systems, clause learning) have not begun.

### Named results

- **Compactness of propositional logic**: a clause set over any type of variables is satisfiable exactly when every finite subset is ([`satisfiable_iff_forall_finset`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Compactness.html#TauCeti.Propositional.satisfiable_iff_forall_finset)).
- **Soundness of resolution**: every clause derivable by resolution is entailed, so deriving the empty clause proves unsatisfiability ([`Derivable.entails`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable.entails)).
- **Correctness of the Tseitin transformation**: the models of the definitional clauses with the root asserted are exactly the assignments that give each subformula its truth value and make the formula true. So the transformation preserves satisfiability, and models are unique on subformulas ([`models_tseitin_iff`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Tseitin.html#TauCeti.Propositional.PropForm.models_tseitin_iff), [`satisfiable_tseitin_iff`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Tseitin.html#TauCeti.Propositional.PropForm.satisfiable_tseitin_iff)).
- **Davis–Putnam variable elimination**: eliminating a variable yields a clause set whose models are the assignments that become models of the original set after resetting that variable. Its clauses are all derivable by resolution ([`models_eliminate_iff`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/DavisPutnam.html#TauCeti.Propositional.models_eliminate_iff), [`derivable_of_mem_eliminate`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/DavisPutnam.html#TauCeti.Propositional.CNF.derivable_of_mem_eliminate)).
- **Satisfiability-preserving clause addition**: if `l ∈ C` and every resolvent of `C` on `l` with a clause of `S` is entailed by `S`, then any model of `S` either models `insert C S` or does so after flipping `l`. This is the core of RAT and blocked-clause addition ([`models_insert_or_models_update`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Clause.html#TauCeti.Propositional.models_insert_or_models_update)).

### Notable definitions and infrastructure

- **Resolution derivations**, as an inductive [predicate](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable) and as [lists, most recent first](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.IsDerivation), with size comparisons in both directions and the subsumption lemma.
- **Unit derivability and reverse unit propagation** ([`UnitDerivable`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/UnitResolution.html#TauCeti.Propositional.UnitDerivable), [`IsRUP`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/ReverseUnitPropagation.html#TauCeti.Propositional.IsRUP)): unit derivations embed into resolution, and the RUP property is sound and monotone. Horn completeness (3.4) and the DRAT checker semantics of Layer 6 will both be built on these.
- **Blocked clauses** ([`Clause.IsBlocked`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Blocked.html#TauCeti.Propositional.Clause.IsBlocked)): pure literals and the three extension clauses for a fresh conjunction variable are blocked. This is the extension rule of 6.2, and [the models after extension are characterised](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Clause.html#TauCeti.Propositional.models_conjunction_extension).

### Roadmap coverage

Layer 1 (1.1–1.3) is done. In Layer 2, formulas and negation normal form (2.1) and the distributive translation (2.2) are done. The Tseitin transformation (2.3) is done except for `card_tseitin_le` (the `3s + 1` clause and three-literal bounds) and the facts that its variables are subformulas and its clauses non-tautological. Plaisted–Greenbaum (2.4) is untouched. In Layer 3, resolvents and derivations (3.1), Davis–Putnam elimination (3.2) and the pigeonhole formulas (3.5) are done. Completeness and the subsumption theorem (3.3) are untouched. Unit resolution (3.4) has the definition and its embedding into resolution but no Horn results. Layers 4 and 5 are untouched. Layer 6 is partial. 6.1 has `IsRUP` with soundness and monotonicity, but not the subset and tautology cases, `InputDerivable.isRUP`, or hint chains. 6.2 has the entailment-form lemma, blocked clauses, pure literals and extension, but no `IsRAT` definition. 6.3 and 6.4 are untouched.

## The frontier

- **Refutational completeness of resolution (3.3)**: prove `not_satisfiable_iff_derivable_empty`, by induction on the number of variables for finite sets via elimination, then in general by compactness and the finiteness of derivations. Every ingredient is now in place. The subsumption theorem and tautology deletion follow.
- **Tseitin size bounds and Plaisted–Greenbaum (2.3, 2.4)**: `card_tseitin_le` and the variable and non-tautology facts. Then `plaistedGreenbaum`, which is the polarity-`true` half of the existing definitional clauses, with its `2s + 1` bound.
- **Horn clauses (3.4)**: completeness of unit resolution for Horn sets and the least model, building on the existing `UnitDerivable`.
- **Unit propagation (4.1) and the rest of 6.1–6.2**: the propagation closure and its equivalence with unit derivability, the `IsRAT` predicate (its key lemma is already proved), and RUP hint chains. `InputDerivable.isRUP` waits on 5.2.
- **The abstract DPLL systems (4.2–4.4)**: states, the nine rules, invariants and classical DPLL correctness. These depend on 4.1.
