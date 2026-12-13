<!--tauceti-status:v1 {"roadmap":"PerfectAndChordalGraphs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"perfect elimination orderings and the Fulkerson-Gross theorem (1.4)","state":"partial"},{"id":"Layer 2","remaining":"every chordal graph is perfect (2.2), which waits on 1.4","state":"partial"},{"id":"Layer 3","remaining":"interval graphs: chordality of intersection graphs of order-connected sets and comparability of their complements (3.3)","state":"partial"},{"id":"Layer 4","remaining":"the replication lemma, the perfect graph theorem and Lovász's alpha-omega characterization","state":"untouched"}],"readme_sha":"8e9549d7fe89b770475b6866eb8fb849e489b75710c150db3a3d884b8ae872e1","roadmap":"PerfectAndChordalGraphs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PerfectAndChordalGraphs

This file documents the status of the PerfectAndChordalGraphs roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two Dirac theorems on chordal graphs are proved, and so is the perfection of comparability graphs and of their complements. Each of Layers 1–3 still lacks one major result: perfect elimination orderings, the perfection of chordal graphs, and interval graphs. Layer 4, the perfect graph theorem, has not been started.

### Named results

- **Dirac's separator theorem**: a graph is chordal exactly when every minimal separator of two of its vertices is a clique ([`isChordal_iff_forall_isMinimalSeparator_isClique`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Separator.html#SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique)).
- **Dirac's simplicial vertex theorem**: a finite chordal graph that is not complete has two distinct nonadjacent simplicial vertices, and so every finite nonempty chordal graph has one ([`IsChordal.exists_isSimplicial_not_adj`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Simplicial.html#SimpleGraph.IsChordal.exists_isSimplicial_not_adj)).
- **Comparability graphs are perfect**: a graph whose edges are the comparable pairs of a strict partial order has chromatic number equal to clique number on every finite induced subgraph ([`IsComparabilityGraph.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Comparability.html#SimpleGraph.IsComparabilityGraph.isPerfect)).
- **Complements of comparability graphs are perfect**: the result the roadmap attributes to Dilworth, here proved before and independently of the perfect graph theorem ([`IsComparabilityGraph.isPerfect_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Comparability.html#SimpleGraph.IsComparabilityGraph.isPerfect_compl)).
- **Perfection of cycles**: a cycle graph is perfect exactly when it is even or has at most three vertices, so the odd cycles from five vertices up are the basic imperfect graphs ([`isPerfect_cycleGraph_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.isPerfect_cycleGraph_iff)).

### Notable definitions and infrastructure

- **Minimal separators**: [`IsMinimalSeparator`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/Separator.html#SimpleGraph.IsMinimalSeparator) is minimality for a fixed pair of vertices, and [a minimal separator lying inside the neighbourhood of one endpoint](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/Separator.html#SimpleGraph.exists_isMinimalSeparator_subset_neighborSet) is constructed directly rather than chosen by finiteness. Both Dirac theorems are stated in these terms.
- **Chordless walks**: shortest walks are chordless, reachable vertices are joined by chordless paths, and [a chordless cycle is an induced cycle graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/Chord.html#SimpleGraph.Walk.IsChordless.cycleGraph_isIndContained). Together these connect the induced-subgraph definition of [`IsChordal`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Basic.html#SimpleGraph.IsChordal) to the usual statement about chords.
- **Perfection through finite induced subgraphs**: [`IsPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.IsPerfect), closed under induced subgraphs and isomorphism, together with the characterization by colourability with ω colours. This is the only part of Layer 2 that Layer 4 needs.

### Roadmap coverage

Layers 1, 2 and 3 are partial and Layer 4 is untouched. In Layer 1, the definitions of chordal graphs, simplicial vertices and separators (1.1), Dirac's separator theorem (1.2) and the simplicial vertex theorem (1.3) are proved. Perfect elimination orderings are neither defined nor characterized, so the Fulkerson-Gross theorem (1.4) remains. In Layer 2, perfection is defined with its basic closure properties (2.1), but the perfection of chordal graphs (2.2) is open. In Layer 3, comparability graphs (3.1) and the perfection of both them and their complements (3.2) are done, and interval graphs (3.3) are not begun. Nothing from Layer 4 has landed: no replication lemma, no perfect graph theorem, and no Lovász characterization.

## The frontier

- **Perfect elimination orderings (1.4)**: define them and prove the Fulkerson-Gross theorem, that a finite graph is chordal exactly when it has a perfect elimination ordering. The converse direction is an induction that removes a simplicial vertex, and the simplicial vertex theorem it needs is already in place.
- **Chordal graphs are perfect (2.2)**: colour greedily along a perfect elimination ordering. This is blocked only on 1.4.
- **Interval graphs (3.3)**: define intersection graphs, then prove that order-connected families in a linear order give chordal graphs whose complements are comparability graphs. The definitions it needs from Layers 1 and 3 exist. Perfection then follows from 2.2.
- **The replication lemma and the perfect graph theorem (4.1–4.2)**: these need only the definition of perfection, which exists, so they can start now and do not depend on the other open items.
- **Lovász's characterization (4.3)**: a graph is perfect exactly when every finite set s satisfies #s ≤ α(G[s])·ω(G[s]), by Gasparian's rank argument. It also needs only Layer 2's definition.
