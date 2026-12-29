<!--tauceti-status:v1 {"roadmap":"WellQuasiOrdersAndKruskal","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"5d07ccf76e791d1fe2518c8f8b5ed0b9ce6b56789697e067a21dd3f8f22179b7","roadmap":"WellQuasiOrdersAndKruskal","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: WellQuasiOrdersAndKruskal

This file documents the status of the WellQuasiOrdersAndKruskal roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved:
- Kruskal's tree theorem;
- Dershowitz's well-foundedness and termination theorems for simplification orderings;
- the characterisation of termination by reduction orders;
- the recursive and lexicographic path orders, with their well-foundedness and termination theorems.

What is not formalised is only illustrative: a few of the README's worked examples, and the transitivity of the path orders, which the README explicitly leaves out.

### Named results

- **Kruskal's tree theorem** — for a preorder on the labels, homeomorphic embedding is a well-quasi-order on labelled plane trees exactly when the order on the labels is one ([`PlaneTree.wellQuasiOrdered_embeds_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Kruskal.html#TauCeti.PlaneTree.wellQuasiOrdered_embeds_iff)).
- **Dershowitz's theorem** — over finitely many function symbols and variables, every monotone strict order on terms with the subterm property is well-founded ([`wellFounded_of_isSimplification`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.wellFounded_of_isSimplification)).
- **Dershowitz's termination theorem** — a finite set of rules terminates if every rule decreases in a stable, monotone strict order with the subterm property, whatever the signature and the variables ([`wellFounded_rewrites_of_isSimplification`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.wellFounded_rewrites_of_isSimplification)).
- **Termination by reduction orders** — a set of rules terminates exactly when its rules decrease in some well-founded, monotone strict order on terms that is stable under substitution ([`wellFounded_rewrites_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.wellFounded_rewrites_iff)).
- **Well-foundedness of the path orders** — for a well-founded precedence, the recursive and lexicographic path orders are well-founded over any signature and any type of variables ([`wellFounded_rpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rpoLT), [`wellFounded_lpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_lpoLT)). So any rule set, finite or not, whose rules all decrease in one of them terminates ([`wellFounded_rewrites_of_rpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rewrites_of_rpoLT), [`wellFounded_rewrites_of_lpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rewrites_of_lpoLT)).

### Notable definitions and infrastructure

- **Terms as trees** — [`Term.toPlaneTree`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#FirstOrder.Language.Term.toPlaneTree) reads a first-order term as a plane tree labelled by its symbols and variables. This is how Kruskal's theorem reaches rewriting. The [key lemma](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.eq_or_rel_of_embeds_toPlaneTree) says that an embedding of one term's tree into another's makes the terms equal or ordered in any transitive, monotone relation with the subterm property.
- **The two path orders** — the [recursive path order](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.RpoLT), in the variant where only syntactically equal arguments cancel, and the [lexicographic path order](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.LpoLT), for a strict precedence. Both are monotone, stable and grow with the precedence, and both have the subterm property and the variable condition. Together they make termination proofs of concrete systems a matter of checking rule by rule.
- **The Dershowitz–Manna extension of a relation** — [`Multiset.DershowitzManna`](https://taucetiproject.org/docs/TauCeti/Data/Multiset/DershowitzManna.html#Multiset.DershowitzManna) is defined for an arbitrary relation, not just a preorder. It [preserves well-foundedness](https://taucetiproject.org/docs/TauCeti/Data/Multiset/DershowitzManna.html#WellFounded.dershowitzManna) and, more finely, accessibility. This accessibility argument carries the well-foundedness proof of the recursive path order.

### Roadmap coverage

Layers 1 (plane trees and homeomorphic embedding) and 2 (Kruskal's tree theorem) are done.

Layer 3 is done:
- 3.1, monotone, stable and subterm-closed relations and rewriting;
- 3.2, Dershowitz's theorem;
- 3.3, reduction orders;
- 3.4, Dershowitz's termination theorem, including the derivation of the variable condition from stability and the subterm property ([`IsStableTermRel.varFinset_subset_of_rel`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.IsStableTermRel.varFinset_subset_of_rel)).

Layer 4 is done: 4.1 through 4.5 are all in the tree. So is the associativity check that separates the two orders: right association [decreases in the lexicographic path order](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Associativity.html#TauCeti.lpoLT_assoc), and [no recursive path order](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Associativity.html#TauCeti.not_rpoLT_assoc) orients it when the binary symbol does not precede itself.

## The frontier

- **Worked termination examples** — the README's examples are not formalised as theorems: Ackermann's function under the lexicographic path order, the Knuth–Bendix free-group rules, and the distributivity rule `g(f(x, y)) → f(g(x), g(y))` under the recursive path order. A search of the tree index found none of them. They are illustrations, not milestones, and each should now reduce to checking rule decreases against the existing path-order API.
- **The mixing counterexample** — the README's two-rule system, one rule decreasing in each path order, rewrites a term back to itself. It shows that the two orders cannot be combined. It is a check, not a target, and no declaration realises it.
- **Beyond scope** — transitivity of the path orders, quasi-precedences, the Knuth–Bendix order and Kruskal's theorem for infinite trees are explicitly excluded by the README. Any further work here would need a new or extended roadmap.
