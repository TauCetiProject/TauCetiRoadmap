<!--tauceti-status:v1 {"roadmap":"DirectedMatrixTreeAndBEST","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"independence of the arborescence sum from the root for balanced weights (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"define IsDeBruijn, biject sequences with Eulerian circuits of the de Bruijn graph, and prove card_isDeBruijn; BEST and the de Bruijn circuit count are done","state":"partial"}],"readme_sha":"98df5144bca04a9b577adb5f25b3e25620cab9b63c90c0e6e799e583c1e26fec","roadmap":"DirectedMatrixTreeAndBEST","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: DirectedMatrixTreeAndBEST

This file documents the status of the DirectedMatrixTreeAndBEST roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the roadmap's five headline theorems are proved: the directed matrix-tree theorem, the Markov chain tree theorem, Euler's criterion for directed multigraphs and the BEST theorem. Layers 1, 3 and 4 are done. Layer 2 lacks only the statement for balanced weights. Layer 5 lacks only de Bruijn sequences themselves: the Eulerian circuits of the de Bruijn graph are counted, but sequences are not yet defined or matched with circuits.

### Named results

- **The directed matrix-tree theorem (Tutte)** — over any commutative ring, deleting the row and column of `r` from the out-degree Laplacian leaves a matrix whose determinant is the weighted sum of the spanning arborescences converging to `r`. No connectivity is assumed, and an adjugate form comes with it ([`det_submatrix_outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/MatrixTree.html#TauCeti.det_submatrix_outLaplacian)).
- **The Markov chain tree theorem** — a vector is a stationary probability vector of an irreducible stochastic matrix exactly when it is the vector of arborescence sums divided by their total ([`stationary_iff_eq_arborescenceSum_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/MarkovChainTree.html#TauCeti.stationary_iff_eq_arborescenceSum_div)).
- **Euler's criterion for directed multigraphs (Good)** — on a nonempty vertex type, an arrow family has an Eulerian circuit exactly when it is balanced and its vertices of positive out-degree are joined by zigzags ([`exists_isEulerianCircuit_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Eulerian/Criterion.html#TauCeti.exists_isEulerianCircuit_iff)).
- **The BEST theorem (van Aardenne-Ehrenfest and de Bruijn)** — in a finite balanced arrow family with positive out-degrees, the Eulerian circuits beginning with a given arrow out of `s` number the spanning arborescences converging to `s` times `∏ (outdeg v − 1)!`. Connectivity is not assumed, and a determinant form is also proved ([`card_isEulerianCircuit_head_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Eulerian/BEST.html#TauCeti.ArrowWalk.card_isEulerianCircuit_head_eq); TauCeti#54245).
- **The Eulerian circuits of the de Bruijn graph** — on words of length `n` over a nonempty `k`-letter alphabet, the reduced Laplacian has determinant `k^(k^n − n − 1)`, and the circuits counted with their starting vertex and first arrow number `(k!)^(k^n)` ([`card_sigma_isEulerianCircuit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/DeBruijn/Enumeration.html#TauCeti.DeBruijn.card_sigma_isEulerianCircuit)).

### Notable definitions and infrastructure

- **Arborescences as parent functions.** An arborescence is a parent function fixing the root whose iterates send every vertex to the root ([`IsArborescence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Arborescence.html#TauCeti.IsArborescence)). The weighted [`arborescenceSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Arborescence.html#TauCeti.arborescenceSum) is the quantity that every headline theorem computes.
- **The out-degree Laplacian** ([`TauCeti.outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedDigraph/OutLaplacian.html#TauCeti.outLaplacian)) specializes to `1 − P` for a stochastic matrix and to the simple-graph Laplacian. A parallel definition, [`Matrix.outLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MatrixTree/OutLaplacian.html#Matrix.outLaplacian), was recorded earlier, and nothing here shows that the two have been merged.
- **The last-exit bijection** ([`eulerianCircuitEquivLastExitOrders`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Eulerian/Bijection.html#TauCeti.ArrowWalk.eulerianCircuitEquivLastExitOrders)) matches the Eulerian circuits at `s` with departure orders at every vertex whose last departures form an arborescence toward `s`. It turns circuit counting into counting orderings.

### Roadmap coverage

- **Layers 1, 3 and 4 are done.** The generator form of the Markov chain theorem is only a remark in the README.
- **Layer 2 is done except for balanced weights.** The principal-minor, adjugate and diverging-arborescence forms are proved. The independence of the arborescence sum from the root when in-weights equal out-weights (2.3) is not. The symmetric case belongs to GeometricTopology.
- **Layer 5 is done except for the de Bruijn sequence count.** The BEST theorem (5.1) is proved with its determinant form and the count of all circuits at a root. For 5.2, the de Bruijn graph's reduced determinant and its circuit count are proved. `IsDeBruijn`, the bijection between circuits and sequences, and `card_isDeBruijn` are missing.

## The frontier

- **De Bruijn sequences (5.2).** Define `IsDeBruijn`, record the last letter of each arrow to biject Eulerian circuits with their first arrow onto sequences, and conclude `(k!)^(k^(n−1))`. Here the graph's vertices are words of length `n`, so the landed circuit count is the one for order `n + 1`, and the index shift needs care. The `k = 0` case, where the empty word is the answer, is not covered by the nonempty-alphabet statement.
- **Balanced weights (2.3).** Show that the arborescence sum does not depend on the root when the weights are balanced. The route is `adj (Lᵀ) = (adj L)ᵀ` applied to the adjugate form that is already proved.
- **Independence of the first arrow across roots.** The README's corollary that the BEST count does not depend on the first arrow needs 2.3 once different roots are compared.
- **One out-degree Laplacian.** Merge the two parallel definitions, unless that has already happened.
