<!--tauceti-status:v1 {"roadmap":"WellQuasiOrdersAndKruskal","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: homeomorphic embedding PlaneTree.Embeds and its preorder, size, antisymmetry and leaf/child API","state":"partial"},{"id":"Layer 2","remaining":"Kruskal's tree theorem PlaneTree.wellQuasiOrdered_embeds_iff","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"5d07ccf76e791d1fe2518c8f8b5ed0b9ce6b56789697e067a21dd3f8f22179b7","roadmap":"WellQuasiOrdersAndKruskal","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: WellQuasiOrdersAndKruskal

This file documents the status of the WellQuasiOrdersAndKruskal roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first step has landed: labelled plane trees and their basic API. Homeomorphic embedding, Kruskal's tree theorem, Dershowitz's theorems on simplification orderings, and the recursive and lexicographic path orders have not begun.

### Notable definitions and infrastructure

- **Plane trees** — [`PlaneTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree) is the nested inductive type of finite rooted trees whose nodes carry labels and whose children come in a fixed order. It is the object of Layers 1 and 2, and of the term-to-tree translation in Layer 3.
- **Size and recursion** — the [number of nodes](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.size), with [each child strictly smaller than its parent](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.size_lt_size_of_mem), together with a [recursion principle](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.rec') whose step at a node may use the result on every child. Size is the rank the minimal-bad-sequence argument for Kruskal's theorem will use.
- **Extensionality** — a tree is [determined by its root label and its ordered list of children](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.ext).

### Roadmap coverage

Layer 1 is partial. Step 1.1, plane trees with size, recursion on children and extensionality, is in place. Step 1.2, homeomorphic embedding `PlaneTree.Embeds` with its preorder, size and antisymmetry API, has not started. Layer 2 (Kruskal's tree theorem), Layer 3 (monotone, stable and subterm-closed relations, rewriting, Dershowitz's theorems and the characterisation of termination by reduction orders) and Layer 4 (the two path orders, their well-foundedness and the termination theorems) are untouched.

## The frontier

- **Homeomorphic embedding (1.2)** — define `PlaneTree.Embeds r` through Mathlib's `List.SublistForall₂`. Then prove that it is reflexive and transitive when `r` is, that it does not increase size, that it is antisymmetric for a partial order, and the leaf and child lemmas. Reflexivity and transitivity need the induction over child lists described in the README, not Mathlib's instances directly.
- **Kruskal's tree theorem (2.1)** — `PlaneTree.wellQuasiOrdered_embeds_iff`, by Nash-Williams' minimal bad sequence with size as rank, then Higman's lemma on the children. Blocked on 1.2.
- **Rewriting and reduction orders (3.1, 3.3)** — monotone, stable and subterm-closed relations, the rewrite relation, and the characterisation of termination by reduction orders. These need only Mathlib's first-order terms, so they can start now, alongside Layers 1–2.
- **Path orders (4.1–4.3)** — define `RpoLT` and `LpoLT` and prove both well-founded by the direct accessibility argument. Like 3.1, this does not depend on Kruskal's theorem and can start now.
- **Dershowitz's theorems (3.2, 3.4)** — well-foundedness of simplification orderings over finite signatures, and termination for finite rule sets. These need Kruskal's theorem and the term-to-tree translation.
