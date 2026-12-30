<!--tauceti-status:v1 {"roadmap":"WellQuasiOrdersAndKruskal","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"only the illustrative mixing counterexample (two rules, one per path order, cycling on f(g(a), a)) is unformalised","state":"done"}],"readme_sha":"5d07ccf76e791d1fe2518c8f8b5ed0b9ce6b56789697e067a21dd3f8f22179b7","roadmap":"WellQuasiOrdersAndKruskal","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: WellQuasiOrdersAndKruskal

This file documents the status of the WellQuasiOrdersAndKruskal roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved:
- Kruskal's tree theorem;
- Dershowitz's well-foundedness and termination theorems;
- the characterisation of termination by reduction orders;
- the recursive and lexicographic path orders, with their well-foundedness and termination theorems.

Most of the README's worked examples are now theorems too. The one illustration still missing is the counterexample showing that the two path orders cannot be mixed.

### Named results

- **Kruskal's tree theorem** — for a preorder on the labels, homeomorphic embedding is a well-quasi-order on labelled plane trees exactly when the order on the labels is one ([`PlaneTree.wellQuasiOrdered_embeds_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Kruskal.html#TauCeti.PlaneTree.wellQuasiOrdered_embeds_iff)).
- **Dershowitz's theorem** — over finitely many function symbols and variables, every monotone strict order on terms with the subterm property is well-founded ([`wellFounded_of_isSimplification`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.wellFounded_of_isSimplification)). Its termination form covers finite rule sets over any signature ([`wellFounded_rewrites_of_isSimplification`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.wellFounded_rewrites_of_isSimplification)).
- **Termination by reduction orders** — a set of rules terminates exactly when its rules decrease in some well-founded, monotone strict order on terms that is stable under substitution ([`wellFounded_rewrites_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.wellFounded_rewrites_iff)).
- **Well-foundedness of the path orders** — for a well-founded precedence, the recursive and lexicographic path orders are well-founded over any signature and any type of variables ([`wellFounded_rpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rpoLT), [`wellFounded_lpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_lpoLT)). Without a well-founded precedence this [fails](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.not_wellFounded_rpoLT), even when there are no variables.
- **Termination of Ackermann's function** — with successor below Ackermann, the three defining rules decrease in the lexicographic path order, so rewriting by them terminates ([`wellFounded_rewrites_ackermannRule`](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rewrites_ackermannRule)). The recursive path order orients only the zero rule ([`AckermannRule.rpoLT_iff`](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/PathOrder.html#TauCeti.AckermannRule.rpoLT_iff)). The Knuth–Bendix free-group rules [terminate](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rewrites_freeGroupRule) by the same order.

### Notable definitions and infrastructure

- **Terms as trees** — [`Term.toPlaneTree`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#FirstOrder.Language.Term.toPlaneTree) reads a first-order term as a labelled plane tree. This is how Kruskal's theorem reaches rewriting: an embedding of one term's tree into another's makes the terms [equal or ordered](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.eq_or_rel_of_embeds_toPlaneTree).
- **The two path orders** — the [recursive path order](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.RpoLT), in the variant where only syntactically equal arguments cancel, and the [lexicographic path order](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.LpoLT). Exact criteria for comparing two applications ([`rpoLT_func_func_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.rpoLT_func_func_iff), [`lpoLT_func_func_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.lpoLT_func_func_iff)) reduce termination proofs of concrete systems to checking each rule.
- **The sum interpretation** — reading each symbol of arity n as `v₁ + ⋯ + vₙ + 1` on the [natural numbers](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/Interpretation.html#TauCeti.sumSuccStructure) gives a stable, monotone, well-founded order with the subterm property. Any rule set decreasing in it [terminates](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/Interpretation.html#TauCeti.wellFounded_rewrites_of_sumInterpLT). It is the simplest of Dershowitz's polynomial interpretations.

### Roadmap coverage

All four layers are done:
- Layer 1, plane trees and homeomorphic embedding;
- Layer 2, Kruskal's tree theorem, now including its bad-sequence check: for one-label trees with at most `i + 3` nodes at index `i`, the [longest bad sequence has five terms](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/Tree/HomeomorphicEmbedding.html#TauCeti.Examples.HomeomorphicEmbedding.isGreatest_badLengths_three);
- Layer 3, simplification orderings, reduction orders and Dershowitz's termination theorem, with its interpretation example;
- Layer 4, the path orders with every milestone from 4.1 to 4.5.

Layer 4 also has the checks that separate the two orders. Associativity [decreases lexicographically](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Associativity.html#TauCeti.lpoLT_assoc) but [never recursively](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Associativity.html#TauCeti.not_rpoLT_assoc). Distribution of a unary symbol over a binary one [decreases](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/PathOrder.html#TauCeti.rpoLT_distrib) in the recursive order exactly in the direction the README predicts.

## The frontier

- **The mixing counterexample** — the README's two-rule system rewrites `f(g(a), a)` back to itself, with one rule decreasing in each path order. It shows that the two orders cannot be combined. A search of the tree index found nothing that realises it. It is a check, not a milestone.
- **Distributivity as a terminating system** — the decrease [`rpoLT_distrib`](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/Term/PathOrder.html#TauCeti.rpoLT_distrib) is proved. No separate theorem states that the one-rule system terminates, though that should follow directly from [`wellFounded_rewrites_of_rpoLT`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/PathOrder.html#TauCeti.wellFounded_rewrites_of_rpoLT).
- **Beyond scope** — the README explicitly excludes transitivity of the path orders, quasi-precedences, the Knuth–Bendix order and Kruskal's theorem for infinite trees. Further work here would need a new or extended roadmap.
