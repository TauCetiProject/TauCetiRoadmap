<!--tauceti-status:v1 {"roadmap":"WellQuasiOrdersAndKruskal","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.4: wellFounded_rewrites_of_isSimplification, termination of finite rule sets decreasing in a stable simplification ordering","state":"partial"},{"id":"Layer 4","remaining":"4.1–4.5: define RpoLT and LpoLT, prove them well-founded, and prove termination by each","state":"untouched"}],"readme_sha":"5d07ccf76e791d1fe2518c8f8b5ed0b9ce6b56789697e067a21dd3f8f22179b7","roadmap":"WellQuasiOrdersAndKruskal","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: WellQuasiOrdersAndKruskal

This file documents the status of the WellQuasiOrdersAndKruskal roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Plane trees, homeomorphic embedding and Kruskal's tree theorem are done, and so are Dershowitz's well-foundedness theorem for simplification orderings and the characterisation of termination by reduction orders. Dershowitz's termination theorem for finite rule sets over an arbitrary signature is still open, and the recursive and lexicographic path orders have not begun.

### Named results

- **Kruskal's tree theorem** — for a preorder on the labels, homeomorphic embedding is a well-quasi-order on labelled plane trees exactly when the order on the labels is one ([`PlaneTree.wellQuasiOrdered_embeds_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Kruskal.html#TauCeti.PlaneTree.wellQuasiOrdered_embeds_iff)).
- **Dershowitz's theorem** — over finitely many function symbols and variables, every strict order on terms that is monotone and has the subterm property is well-founded ([`wellFounded_of_isSimplification`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.wellFounded_of_isSimplification)).
- **Termination by reduction orders** — a set of rewrite rules terminates exactly when its rules decrease in some well-founded, monotone strict order on terms that is stable under substitution ([`wellFounded_rewrites_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.wellFounded_rewrites_iff)).
- **Embedding of term trees** — when the tree of one term embeds into the tree of another with equal labels, the terms are equal or ordered in every transitive monotone relation with the subterm property. This holds over any signature, and it is the key lemma that the finite-rule-set termination theorem will reuse ([`eq_or_rel_of_embeds_toPlaneTree`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#TauCeti.eq_or_rel_of_embeds_toPlaneTree)).

### Notable definitions and infrastructure

- **Homeomorphic embedding** — [`PlaneTree.Embeds`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/HomeomorphicEmbedding.html#TauCeti.PlaneTree.Embeds), on [plane trees](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree), is built from Higman's entrywise-sublist relation. It is a preorder when the label relation is, a partial order when the label relation is one, and it never increases size, so the minimal-bad-sequence argument can rank trees by size.
- **Terms as trees** — [`Term.toPlaneTree`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Simplification.html#FirstOrder.Language.Term.toPlaneTree) sends a first-order term to the plane tree labelled by its symbols and variables. This is how Kruskal's theorem reaches rewriting.
- **Rewriting** — the [one-step rewrite relation](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.Rewrites) is monotone and stable, and [composition of substitutions](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Substitution.html#FirstOrder.Language.Term.subst_subst) is available. When every variable on the right of a rule occurs on its left, a rewrite step [creates no variables](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.Rewrites.varFinset_subset) and [no new function symbols](https://taucetiproject.org/docs/TauCeti/ModelTheory/Term/Rewriting.html#TauCeti.Rewrites.functionsIn_subset).

### Roadmap coverage

Layers 1 (plane trees and homeomorphic embedding) and 2 (Kruskal's tree theorem) are done. Layer 3 is partial: 3.1 (monotone, stable and subterm-closed relations and rewriting), 3.2 (Dershowitz's theorem) and 3.3 (reduction orders) are proved, while 3.4, termination for a finite rule set that decreases in a stable simplification ordering, is not in the tree. Layer 4 (the recursive and lexicographic path orders) is untouched: the tree index holds no `RpoLT`, `LpoLT` or path-order declarations.

## The frontier

- **Dershowitz's termination theorem (3.4)** — `wellFounded_rewrites_of_isSimplification` remains. Two pieces are in place: the lemmas showing that rewrite steps create no new variables or symbols, given the variable condition, and the term-tree embedding lemma over an arbitrary signature. Two steps are left. First, derive the variable condition from irreflexivity, stability and the subterm property. Then run Kruskal's theorem on the finitely many labels that occur along an infinite rewrite sequence.
- **The two path orders (4.1)** — define `RpoLT` and `LpoLT` for a precedence on the function symbols. Then prove the variable condition, monotonicity, stability, the subterm property and monotonicity in the precedence. This needs only Mathlib's terms and multisets.
- **Well-foundedness of the path orders (4.2, 4.3)** — `wellFounded_rpoLT` and `wellFounded_lpoLT`, by the direct accessibility argument through `Relation.CutExpand` and `Pi.Lex`, not through Kruskal's theorem. These depend on 4.1.
- **Termination by path orders (4.4, 4.5)** — the rule-decrease theorems for each order. They follow the "if" direction of the reduction-order argument once 4.2 and 4.3 are in place, and include the associativity example that separates the two orders.
