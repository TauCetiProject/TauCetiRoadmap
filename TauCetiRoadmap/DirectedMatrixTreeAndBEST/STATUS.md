<!--tauceti-status:v1 {"roadmap":"DirectedMatrixTreeAndBEST","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"independence of the arborescence sum from the root for balanced weights (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the BEST count of Eulerian circuits and the count of de Bruijn sequences; last-exit arborescence and de Bruijn adjacency are in place","state":"partial"}],"readme_sha":"98df5144bca04a9b577adb5f25b3e25620cab9b63c90c0e6e799e583c1e26fec","roadmap":"DirectedMatrixTreeAndBEST","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: DirectedMatrixTreeAndBEST

This file documents the status of the DirectedMatrixTreeAndBEST roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The directed matrix-tree theorem, the Markov chain tree theorem and Euler's criterion for directed multigraphs are all proved, so Layers 1, 3 and 4 are done. Layer 2 lacks only the statement for balanced weights. The BEST theorem and the de Bruijn count in Layer 5 are not proved yet, though the first half of the BEST bijection and the de Bruijn adjacency computation are in place.

### Named results

- **The directed matrix-tree theorem (Tutte)**: over any commutative ring, deleting the row and column of `r` from the out-degree Laplacian leaves a matrix whose determinant is the weighted sum of the spanning arborescences converging to `r`. No connectivity is assumed ([`det_submatrix_outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/MatrixTree.html#TauCeti.det_submatrix_outLaplacian)).
- **The matrix-tree theorem, adjugate form**: every entry in column `j` of the adjugate of the out-degree Laplacian is the arborescence sum at `j`. So the vector of arborescence sums is a left null vector of the Laplacian ([`adjugate_outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/MatrixTree.html#TauCeti.adjugate_outLaplacian)).
- **The Markov chain tree theorem**: a vector is a stationary probability vector of an irreducible stochastic matrix exactly when it is the vector of arborescence sums divided by their total ([`stationary_iff_eq_arborescenceSum_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/MarkovChainTree.html#TauCeti.stationary_iff_eq_arborescenceSum_div)).
- **Euler's criterion for directed multigraphs (Good)**: on a nonempty vertex type, an arrow family has an Eulerian circuit exactly when every vertex has equal in-degree and out-degree and the vertices of positive out-degree are joined by zigzags ([`exists_isEulerianCircuit_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Eulerian/Criterion.html#TauCeti.exists_isEulerianCircuit_iff)).
- **The last-exit arborescence**: when every vertex has positive out-degree, the last exits of an Eulerian circuit form the unique arborescence converging to its starting vertex. This is the first half of the bijection behind the BEST theorem ([`existsUnique_isArborescence_and_isLastExit_of_outDegree_pos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Eulerian/LastExit.html#TauCeti.ArrowWalk.IsEulerianCircuit.existsUnique_isArborescence_and_isLastExit_of_outDegree_pos)).

### Notable definitions and infrastructure

- **Arborescences as parent functions.** A parent function fixing the root, whose iterates send every vertex to the root, is an arborescence ([`IsArborescence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Arborescence.html#TauCeti.IsArborescence)). The weighted [`arborescenceSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Arborescence.html#TauCeti.arborescenceSum) is the quantity every headline theorem computes. The parent-quiver comparison ties the definition to Mathlib's `Quiver.Arborescence` ([`isArborescence_iff_unique_parentQuiver_path`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/ParentQuiver.html#TauCeti.isArborescence_iff_unique_parentQuiver_path)).
- **The out-degree Laplacian** ([`TauCeti.outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/OutLaplacian.html#TauCeti.outLaplacian)) recovers `1 − P` for a stochastic matrix and the simple-graph Laplacian for an adjacency matrix. A second, parallel definition, [`Matrix.outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MatrixTree/OutLaplacian.html#Matrix.outLaplacian), carries a similar API, while the matrix-tree theorems are stated for the `TauCeti` one.
- **The positivity criterion**: for weights that are nonnegative off the diagonal, the arborescence sum at `r` is positive exactly when every vertex reaches `r` along positive arcs ([`arborescenceSum_pos_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Arborescence.html#TauCeti.arborescenceSum_pos_iff)). This is what makes the Markov chain formula well-defined.

### Roadmap coverage

- **Layers 1, 3 and 4 are done.** Layer 1 has the Laplacian, arborescences, the arborescence sum and their comparisons with Mathlib. Layer 3 has the Markov chain tree theorem; its generator form is only a remark in the README. Layer 4 has degrees, Eulerian circuits and Euler's criterion.
- **Layer 2 is done except for balanced weights.** The principal-minor form, the adjugate form and the diverging-arborescence form (2.3) are proved. The independence of the arborescence sum from the root for balanced weights is not. The symmetric case is deliberately left to GeometricTopology.
- **Layer 5 is partial.** It has the last-exit arborescence of an Eulerian circuit and the de Bruijn adjacency matrix, whose `n`th power is the all-ones matrix ([`adjacency_pow_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/DeBruijn.html#TauCeti.DeBruijn.adjacency_pow_length)). The BEST count and the de Bruijn sequence count are missing.

## The frontier

- **The BEST theorem (5.1).** The missing piece is the converse direction: for a given arborescence, count the circuits starting with a fixed arrow whose last exits are that arborescence, which is `(outdeg v − 1)!` orderings at each vertex. Combined with the landed last-exit uniqueness, this gives the count.
- **Balanced weights (2.3).** Show that the arborescence sum is independent of the root when in-weights equal out-weights, via `adj (Lᵀ) = (adj L)ᵀ` and the adjugate form already proved. The README's corollary that the circuit count does not depend on the first arrow needs this.
- **The de Bruijn count (5.2).** This needs a definition of de Bruijn sequences, the bijection with Eulerian circuits of the de Bruijn graph, and the reduced determinant `k^(k^(n−1) − n)`. All of these wait on 5.1. The landed de Bruijn graph uses words of length `n` as vertices, where the README uses length `n − 1`, so the indexing will need care.
- **One out-degree Laplacian.** The two parallel definitions should be merged into one before Layer 5 builds on either.
