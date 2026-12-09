<!--tauceti-status:v1 {"roadmap":"HamiltonianCycles","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: 2-connectivity of Hamiltonian graphs, the unbalanced bipartite criterion, and the non-Hamiltonicity of the Petersen graph","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.4 Chvatal's extremal graphs C(m, n) with degree majorisation, and 3.5 the edge-count theorems","state":"partial"},{"id":"Layer 4","remaining":"the Chvatal-Erdos theorem and its Hamiltonian-path form","state":"untouched"},{"id":"Layer 5","remaining":"Redei's odd count of spanning paths, and Camion's theorem on strongly connected tournaments","state":"partial"}],"readme_sha":"c1573eded9cdae2e973a0e32baa1f8f3c6e371209ecd17970b7ec71f9dd6c2fe","roadmap":"HamiltonianCycles","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HamiltonianCycles

This file documents the status of the HamiltonianCycles roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Bondy–Chvátal closure (Layer 2) is complete. The degree conditions built on it are proved: Ore, Dirac, the path form of Ore, Chvátal and Pósa. Three parts are partial: Chvátal's extremal graphs and the edge-count theorem, the Petersen graph and 2-connectivity half of the necessary conditions, and the parity and spanning-cycle results on tournaments. The Chvátal–Erdős theorem (Layer 4) has not begun.

### Named results

- **Chvátal's theorem** — a graph on at least three vertices whose degrees satisfy Chvátal's condition is Hamiltonian. Pósa's theorem is derived from it in full. [`isHamiltonian_of_chvatalCondition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Chvatal.html#SimpleGraph.isHamiltonian_of_chvatalCondition)
- **The Bondy–Chvátal closure theorem** — a graph is Hamiltonian if and only if its closure is. It rests on the closure lemma: adding an edge between two vertices whose degrees sum to at least `n` does not change Hamiltonicity ([`isHamiltonian_sup_edge_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/DegreeSum.html#SimpleGraph.isHamiltonian_sup_edge_iff)). [`isHamiltonian_degreeClosure_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Closure.html#SimpleGraph.isHamiltonian_degreeClosure_iff)
- **Ore's theorem** — a graph on at least three vertices is Hamiltonian if every two distinct nonadjacent vertices have degree sum at least `n`. Dirac's theorem ([`isHamiltonian_of_dirac`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Closure.html#SimpleGraph.isHamiltonian_of_dirac)) is the special case of minimum degree at least `n/2`. [`isHamiltonian_of_ore`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Closure.html#SimpleGraph.isHamiltonian_of_ore)
- **The toughness bound** — deleting a nonempty set `S` from a Hamiltonian graph leaves at most `|S|` components, or at most `|S| + 1` when the graph has only a Hamiltonian path. [`card_connectedComponent_induce_compl_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Toughness.html#SimpleGraph.IsHamiltonian.card_connectedComponent_induce_compl_le)
- **Rédei's theorem, existence form** — every finite tournament has a spanning path. More generally, so does every finite digraph with an arc in at least one direction between any two distinct vertices ([`Digraph.exists_isSpanningPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Hamiltonian.html#Digraph.exists_isSpanningPath)). [`IsTournament.exists_isSpanningPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Tournament.html#Digraph.IsTournament.exists_isSpanningPath)

### Notable definitions and infrastructure

- **The closure** — [`degreeClosure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Closure.html#SimpleGraph.degreeClosure) is defined as an infimum of degree-closed graphs. It is shown to be the endpoint of every maximal sequence of one-edge additions, whatever their order. Each degree theorem then reduces to showing that a closure is complete.
- **Chvátal's condition in counting form** — [`ChvatalCondition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Chvatal.html#TauCeti.ChvatalCondition) is stated by counting vertices of low and high degree rather than by sorting a degree sequence. Its negation produces an explicit witness index ([`not_chvatalCondition_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Chvatal.html#TauCeti.not_chvatalCondition_iff)), which is the entry point for the degree-majorisation result of 3.4.
- **Spanning paths and cycles of digraphs** — [`IsSpanningPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Hamiltonian.html#Digraph.IsSpanningPath) is a list of all the vertices without repetition. [`IsSpanningCycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Hamiltonian.html#Digraph.IsSpanningCycle) is a cyclic permutation moving every vertex. Both follow the roadmap's conventions and are the objects that Rédei's parity statement and Camion's theorem are about.

### Roadmap coverage

Layer 2 is done: closure lemma, closure, order-independence and Hamiltonicity of the closure, with its corollary for a complete closure. Layer 3 is partial. Sections 3.1–3.3 are proved: Ore, Dirac, Ore for paths, Chvátal and Pósa. Section 3.4 (the graphs `C(m, n)`, their non-Hamiltonicity and degree majorisation) and section 3.5 (the edge-count theorems) have nothing yet. Layer 1 is partial. Section 1.1, both toughness inequalities, is proved. Section 1.2 has nothing yet: 2-connectivity of Hamiltonian graphs, the unbalanced bipartite criterion and the Petersen graph. Layer 5 is partial. Section 5.1 is done, and so is the existence half of 5.2. The odd number of spanning paths and Camion's theorem remain. Layer 4 is untouched.

## The frontier

- **Chvátal's extremal graphs and the edge-count theorem** — define `C(m, n)` and show it is not Hamiltonian, which follows from the toughness bound already in place. Then prove that every non-Hamiltonian graph is degree-majorised by some `C(m, n)`, starting from the witness given by the negated Chvátal condition. The edge-count theorems of 3.5 follow from that.
- **2-connectivity and unbalanced bipartite graphs** — both are short consequences of the toughness bound together with Tau Ceti's characterisation of 2-vertex-connectivity.
- **The Petersen graph** — prove it is not Hamiltonian, by a case analysis on the spokes a Hamilton cycle would use. Its toughness, connectivity and vertex-deleted checks are also needed.
- **Camion's theorem** — a tournament on at least two vertices has a spanning cycle exactly when it is strongly connected. The spanning-cycle notion is ready; the route is Moon's induction on cycle length.
- **Rédei's parity statement and the Chvátal–Erdős theorem** — the odd count of spanning paths needs Moon's mod-2 determinant argument, independent of everything here. Layer 4 is also independent and has not been started; it needs a longest-cycle argument against Tau Ceti's vertex connectivity.
