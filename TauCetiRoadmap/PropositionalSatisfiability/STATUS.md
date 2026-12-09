<!--tauceti-status:v1 {"roadmap":"PropositionalSatisfiability","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the distributive translation toCNF, the Tseitin transformation and the Plaisted-Greenbaum transformation (2.2-2.4)","state":"partial"},{"id":"Layer 3","remaining":"Davis-Putnam elimination, refutational completeness and the subsumption theorem, unit resolution and Horn clauses (3.2-3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4bcc12d7990491a46b8bf1c8ea1ca70cb57516b744e67a2daedd0462a9e8970c","roadmap":"PropositionalSatisfiability","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PropositionalSatisfiability

This file documents the status of the PropositionalSatisfiability roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (clauses, models, restriction, compactness) is done. Layer 2 has formulas and negation normal form but none of the translations to conjunctive normal form. Layer 3 has the resolution calculus, its soundness and the pigeonhole formulas, but not completeness. Layers 4–6 (unit propagation, the DPLL and clause-learning systems, clausal proof systems) have not begun.

### Named results

- **Compactness of propositional logic**: a clause set over any type of variables is satisfiable if and only if every finite subset is, proved from the compactness of the space of assignments ([`satisfiable_iff_forall_finset`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Compactness.html#TauCeti.Propositional.satisfiable_iff_forall_finset)).
- **Soundness of resolution**: every clause derivable by resolution is entailed, so a clause set that derives the empty clause is unsatisfiable ([`Derivable.entails`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable.entails), [`not_satisfiable_of_derivable_empty`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.not_satisfiable_of_derivable_empty)).
- **The subsumption lemma for resolution**: if every clause of `S` has a subset in `T`, then every clause derivable from `S` has a subset derivable from `T`. This is the tool the roadmap uses to delete subsumed clauses ([`Derivable.exists_derivable_subset`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable.exists_derivable_subset)).
- **The splitting rule**: a formula is satisfiable exactly when its restriction by `l` or by `¬l` is. Unit clauses force the polarity, and pure literals can be deleted with their clauses ([`satisfiable_iff_restrict_or_restrict_negate`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Restriction.html#TauCeti.Propositional.satisfiable_iff_restrict_or_restrict_negate)).
- **Satisfiability of the pigeonhole formulas**: the formula for `m` pigeons and `n` holes is satisfiable exactly when `m ≤ n` ([`satisfiable_pigeonhole_iff`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Pigeonhole.html#TauCeti.Propositional.satisfiable_pigeonhole_iff)).

### Notable definitions and infrastructure

- **Resolution derivations**, as an inductive [predicate](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable), as trees and as [lists, most recent first](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.IsDerivation). The two size measures are compared in both directions: a tree with `m` nodes gives a list of length at most `m`, and a list of length `m` gives trees with at most `2^m − 1` nodes. The list form is the measure that downstream lower bounds will use.
- **Restriction by a set of literals** ([`CNF.restrict`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Restriction.html#TauCeti.Propositional.CNF.restrict)): when the literals are consistent, restricting tests for a model that makes them all true. This is the semantic step behind the splitting rule and, later, the DPLL invariants.
- **Propositional formulas with negation normal form** ([`PropForm.nnf`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Formula.html#TauCeti.Propositional.PropForm.nnf)): the normal form is equivalent to the formula and keeps its numbers of binary connectives and of atoms. There is also a bound on the number of subformulas, which the Tseitin size bound will need.

### Roadmap coverage

Layer 1 is done: the semantics of 1.1, including entailment as refutation and relabelling, the restriction and splitting results of 1.2, and the compactness theorem of 1.3. Layer 2 is partial: 2.1 (formulas, evaluation, subformulas, negation normal form) is done, while the distributive translation (2.2), the Tseitin transformation (2.3) and the Plaisted–Greenbaum transformation (2.4) are untouched. Layer 3 is partial: 3.1 (resolvents, derivations, soundness, cut, finiteness, subsumption lemma) and the satisfiability statement of 3.5 are done. Davis–Putnam elimination (3.2), completeness and the subsumption theorem (3.3), and unit resolution with Horn clauses (3.4) are not. Layers 4, 5 and 6 are untouched.

## The frontier

- **Davis–Putnam variable elimination (3.2)**: define `eliminate F v` and prove that its models are exactly the assignments that become models of `F` after updating `v`, and that its clauses are derivable from `F`. Everything it needs is in place.
- **Refutational completeness of resolution (3.3)**: prove that an unsatisfiable clause set derives the empty clause, by induction on the number of variables for finite sets using 3.2, then in general from compactness and the finiteness of derivations, both already proved. The subsumption theorem and tautology deletion come with it.
- **The Tseitin and Plaisted–Greenbaum transformations (2.3, 2.4)**: definitional clauses over subformula-named variables, the exact characterisation of models, and the `3s + 1` and `2s + 1` size bounds. The distributive translation of 2.2 is independent of these and also open.
- **Unit resolution and Horn clauses (3.4)**: completeness of unit resolution for Horn clause sets and the least model. This is a prerequisite for unit propagation (4.1) and the reverse unit propagation property of Layer 6.
- **The abstract DPLL systems (4.2–4.4)**: states, the nine rules and the structural invariants, then classical DPLL correctness and the `2^(n+1)` progress bound. They depend on 4.1 and therefore on 3.4.
