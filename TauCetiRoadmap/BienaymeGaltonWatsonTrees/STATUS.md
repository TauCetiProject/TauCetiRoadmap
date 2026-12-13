<!--tauceti-status:v1 {"roadmap":"BienaymeGaltonWatsonTrees","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finite plane trees (1.1), the bridges (1.2), truncation and toLocallyFinite (1.3), and the truncation criterion and continuity results of the local topology (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"013036f9ad5adf56f939bc3f8bbe25175acc6fcc9a058a0ff419d0d149f09b9a","roadmap":"BienaymeGaltonWatsonTrees","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: BienaymeGaltonWatsonTrees

This file documents the status of the BienaymeGaltonWatsonTrees roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The intrinsic part of the locally finite trees is done: target 1.3, apart from its links to finite trees, and the Polish structure from 1.4. Finite plane trees, the bridges, the truncation description of the local topology and everything from the codings onward (Layers 2–5) have not begun.

### Named results

- **The branching recursion for generation sizes**: generation n + 1 of a tree is the disjoint union of generation n of the root's subtrees, so its size is their sum ([`generationSize_succ`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.generationSize_succ)). This is the identity that will connect the tree with the BGW process of PopulationDynamics.
- **The branching recursion for the number of vertices**: a tree has one vertex more than the subtrees of its root's children together, counted in ℕ∞ ([`vertexCount_eq_one_add_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.vertexCount_eq_one_add_sum)).
- **Finiteness through extinction**: a locally finite tree is finite exactly when some generation is empty ([`isFinite_iff_exists_generationSize_eq_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.isFinite_iff_exists_generationSize_eq_zero)). Its number of vertices is the sum of its generation sizes ([`vertexCount_eq_tsum_generationSize`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.vertexCount_eq_tsum_generationSize)). Together these will turn the extinction probability into the probability that the BGW tree is finite.
- **The space of trees is Polish**: with the topology of pointwise convergence of degrees, the locally finite plane trees form a closed subset of the countable product of copies of ℕ ([`polishSpace`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.polishSpace)).

### Notable definitions and infrastructure

- **Locally finite plane trees** as canonical Ulam–Harris degree functions ([`LocallyFiniteTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree)). The vertices are the addresses whose every letter lies between 1 and the degree of the prefix before it. Their basic structure is established: the vertex set is closed under prefixes, each generation is finite, the index 0 is never a child, and the complete b-ary tree has bⁿ vertices in generation n.
- **Pruning** ([`prune`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.prune)) sends any degree function to the canonical one on its addresses, and it is the identity on trees. Pushing the independent offspring field forward along `prune` is how Layer 3 defines the BGW law.
- **The subtree at a child of the root** ([`child`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/LocallyFinite.html#TauCeti.LocallyFiniteTree.child)). It is the one-vertex tree when that child is absent. This is the decomposition that the branching property of 3.2 is stated in.

### Roadmap coverage

Layer 1 is partial. 1.3 is done except for the parts that refer to finite plane trees: the truncation `truncate h T`, the embedding `toLocallyFinite` and its partial inverse. 1.4 has only the Polish instance and the closedness of the canonical degree functions. The convergence criterion through truncations, the ultrametric, the countable clopen base and the continuity of the tree functionals are missing. Nothing of 1.1 (the finite `PlaneTree` with size, vertices, fringe subtrees and grafting) or of 1.2 (the bridges with ordered trees) has been established for this roadmap. Layers 2 (codings and the cycle lemma), 3 (the BGW law), 4 (weights and conditioning) and 5 (Kesten's tree and the local limits) are untouched.

## The frontier

- **Finite plane trees (1.1)**: the rose-tree type with size, height, depth-first vertex list, degrees, generation sizes, fringe subtrees and grafting, with their recursions. Almost every remaining target depends on it, including the rest of 1.3, all of Layer 2 and the cylinder formula of 3.1.
- **Truncations and the bridge to finite trees (rest of 1.3)**: `truncate h T`, the embedding `toLocallyFinite` with range the finite trees, and the fact that trees with the same truncations at every height are equal. Needs 1.1.
- **The local topology through truncations (rest of 1.4)**: `T_n → T` exactly when every truncation eventually stabilises, together with the continuity of `rootDegree`, `generationSize n` and `child j`. Needs the truncations above, and is the prerequisite for the convergence criterion of 5.2.
- **The BGW law (3.1)**: define `bgwLaw ν` as the image of the product measure under `prune`, and show that `prune` is measurable and the result is a probability measure. These steps need only what is already here. The cylinder formula for truncations waits on 1.1.
- **The Łukasiewicz coding (2.1)**: the characterisation of depth-first degree words of forests by their path first reaching −r. Needs 1.1.
