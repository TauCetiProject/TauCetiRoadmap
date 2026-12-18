<!--tauceti-status:v1 {"roadmap":"PropositionalSatisfiability","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Horn clauses (3.4): completeness of unit resolution for Horn sets and the least model","state":"partial"},{"id":"Layer 4","remaining":"trails, states and the nine rules (4.2), their invariants and DPLL correctness (4.3-4.4)","state":"partial"},{"id":"Layer 5","remaining":"everything beyond input derivations: the CDCL rules (5.1), implication trails and conflict analysis (5.2)","state":"partial"},{"id":"Layer 6","remaining":"UnitChain hints and the conflict-analysis corollary (6.1); DRAT proofs and their soundness (6.3)","state":"partial"}],"readme_sha":"4bcc12d7990491a46b8bf1c8ea1ca70cb57516b744e67a2daedd0462a9e8970c","roadmap":"PropositionalSatisfiability","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: PropositionalSatisfiability

This file documents the status of the PropositionalSatisfiability roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done, and so is resolution apart from Horn clauses: soundness, completeness and the subsumption theorem are all in place. Unit propagation (4.1) and the RUP and RAT tests of Layer 6 are established. The abstract DPLL systems, clause learning, conflict analysis and DRAT proofs have not begun.

### Named results

- **Refutational completeness of resolution**: a clause set over any type of variables is unsatisfiable exactly when it derives the empty clause, and its refutations can avoid tautologies altogether ([`not_satisfiable_iff_derivable_empty`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution/Completeness.html#TauCeti.Propositional.not_satisfiable_iff_derivable_empty), [`exists_isDerivation_of_not_satisfiable`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution/Completeness.html#TauCeti.Propositional.exists_isDerivation_of_not_satisfiable)).
- **Lee's subsumption theorem**: every non-tautological clause entailed by a clause set contains a clause derivable from it by resolution ([`exists_derivable_subset_of_entails`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution/Completeness.html#TauCeti.Propositional.exists_derivable_subset_of_entails)).
- **Compactness of propositional logic**: a clause set over any type of variables is satisfiable exactly when every finite subset is ([`satisfiable_iff_forall_finset`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Compactness.html#TauCeti.Propositional.satisfiable_iff_forall_finset)).
- **The Tseitin transformation**: its models are exactly the assignments that give every subformula its truth value and make the root true, and it has linear size, with at most three clauses per connective or constant plus the root, each of width at most three ([`models_tseitin_iff`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Tseitin.html#TauCeti.Propositional.PropForm.models_tseitin_iff), [`card_tseitin_le`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Tseitin.html#TauCeti.Propositional.PropForm.card_tseitin_le)).
- **RAT clause addition preserves satisfiability**: adding a clause that passes the resolution asymmetric tautology test on some literal keeps a satisfiable set satisfiable. Clauses with the RUP property and blocked clauses both pass the test ([`IsRAT.satisfiable_insert_iff`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution/AsymmetricTautology.html#TauCeti.Propositional.IsRAT.satisfiable_insert_iff)).

### Notable definitions and infrastructure

- **Unit propagation as a closure operator** ([`propagationClosure`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Propagation/Basic.html#TauCeti.Propositional.propagationClosure)): it is the least propagation-closed extension, independent of the order of steps and sound for models. It [matches unit derivability](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Propagation/Resolution.html#TauCeti.Propositional.propagated_iff_unitDerivable), which gives the trail semantics that the DPLL systems of 4.2 need.
- **Reverse unit propagation and input resolution** ([`IsRUP`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/ReverseUnitPropagation.html#TauCeti.Propositional.IsRUP), [`InputDerivable`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution/Basic.html#TauCeti.Propositional.InputDerivable)): RUP is sound, monotone on both sides, holds for subsumed clauses and tautologies, and is preserved along input derivations. These are the checking conditions a DRAT proof will use.
- **The bridge to Lean core's formulas** ([`sat_iff_models_ofStd`](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/StdCNF.html#TauCeti.Propositional.sat_iff_models_ofStd)): Lean core's satisfaction and unsatisfiability agree with those of the finite-set clause sets, and every finite clause set comes from a Lean core formula. Statements about Lean core's checker therefore transfer.

### Roadmap coverage

Layer 1 (clauses, restriction, compactness) is done. Layer 2 is done: negation normal form, the distributive translation, Tseitin with its size, width, variable and non-tautology facts, and Plaisted–Greenbaum with equisatisfiability and its `2s + 1` bound. Layer 3 is done except for 3.4: unit derivability and its embedding into resolution exist, but Horn completeness and the least model do not. Resolvents, Davis–Putnam elimination, soundness, completeness, the subsumption theorem, subsumed-clause deletion and the pigeonhole formulas are all proved. Layer 4 is partial. 4.1 is in place, although the general characterisation of unit-derivable clauses carries an extra non-membership hypothesis, and the refutation case is stated only without initial assumptions. States, rules and DPLL correctness (4.2–4.4) are untouched. Layer 5 is partial only in that input derivations and their embedding into resolution are defined. Clause-learning rules, implication trails and conflict analysis are untouched. Layer 6 is partial. 6.2 and 6.4 are done. 6.1 lacks only the `UnitChain` hints and the corollary for conflict analysis, which waits on 5.2. DRAT proofs (6.3) are untouched.

## The frontier

- **DRAT soundness (6.3)**: define proof steps, `applySteps` and `IsDRATProof`, then prove `satisfiable_applySteps`. The step lemmas already exist as RUP soundness and RAT satisfiability preservation, and the converse can now rest on refutational completeness.
- **Horn clauses (3.4)**: `Clause.IsHorn`, completeness of unit resolution for Horn sets, and the least model. `UnitDerivable` and the propagation closure are in place.
- **RUP hint chains (6.1)**: `UnitChain` and `isRUP_iff_exists_unitChain` for non-tautological clauses.
- **The abstract DPLL systems (4.2–4.4)**: trails, states, the nine rules, their invariants, and classical DPLL correctness. 4.1, their prerequisite, is done.
- **Implication trails and conflict analysis (5.2), then CDCL (5.1)**: reason trails, acyclicity of the implication graph, and `inputDerivable_of_analysis`. This depends on the trails of 4.2.
