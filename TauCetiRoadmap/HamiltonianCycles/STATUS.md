<!--tauceti-status:v1 {"roadmap":"HamiltonianCycles","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"c1573eded9cdae2e973a0e32baa1f8f3c6e371209ecd17970b7ec71f9dd6c2fe","roadmap":"HamiltonianCycles","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HamiltonianCycles

This file documents the status of the HamiltonianCycles roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. The necessary conditions now include the non-Hamiltonicity of the Petersen graph. The Bondy–Chvátal closure and every degree condition built on it are done, as are the Chvátal–Erdős theorem with its form for paths, and both of Rédei's theorems and Camion's theorem for tournaments. What remains is a few of the README's numerical checks, not milestones.

### Named results

- **The Chvátal–Erdős theorem** — a graph on at least three vertices whose independence number is at most its vertex connectivity is Hamiltonian. If the independence number is at most the connectivity plus one, the graph has a Hamiltonian path ([`exists_isHamiltonian_walk_of_indepNum_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/ChvatalErdos/Path.html#SimpleGraph.exists_isHamiltonian_walk_of_indepNum_le)). [`isHamiltonian_of_indepNum_le_vertexConnectivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/ChvatalErdos/Basic.html#SimpleGraph.isHamiltonian_of_indepNum_le_vertexConnectivity)
- **Rédei's parity theorem** — every finite tournament has an odd number of spanning paths, proved by Moon's mod-2 argument over principal minors of the dominance matrix. [`odd_card_isSpanningPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Tournament/Redei.html#Digraph.IsTournament.odd_card_isSpanningPath)
- **Camion's theorem** — a finite tournament on at least two vertices has a spanning cycle exactly when it is strongly connected. [`exists_isSpanningCycle_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Digraph/Tournament/Camion.html#Digraph.IsTournament.exists_isSpanningCycle_iff)
- **Chvátal's theorem and its sharpness** — a graph on at least three vertices whose degrees satisfy Chvátal's condition is Hamiltonian ([`isHamiltonian_of_chvatalCondition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Chvatal.html#SimpleGraph.isHamiltonian_of_chvatalCondition)). Every non-Hamiltonian graph has its degrees dominated by those of one of the extremal graphs `C(m, n)`. Ore's, Dirac's and Pósa's theorems, and the edge-count theorem, follow. [`exists_chvatalGraph_degree_majorizes`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Extremal.html#SimpleGraph.exists_chvatalGraph_degree_majorizes)
- **The Petersen graph is not Hamiltonian** — it is still 1-tough and has vertex connectivity three ([`vertexConnectivity_petersenGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Petersen/Connectivity.html#TauCeti.vertexConnectivity_petersenGraph)), so the toughness bound for Hamiltonian graphs has no converse. [`not_isHamiltonian_petersenGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Petersen/NonHamiltonian.html#TauCeti.not_isHamiltonian_petersenGraph)

### Notable definitions and infrastructure

- **The closure** — [`degreeClosure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Closure.html#SimpleGraph.degreeClosure) is the least degree-closed graph above `G`, and it is Hamiltonian exactly when `G` is ([`isHamiltonian_degreeClosure_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Closure.html#SimpleGraph.isHamiltonian_degreeClosure_iff)). This reduces each degree theorem to showing that a closure is complete.
- **Universal vertices and connectivity** — adding a universal vertex raises the vertex connectivity by exactly one ([`vertexConnectivity_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/UniversalVertex.html#SimpleGraph.IsUniversal.vertexConnectivity_eq)) and does not change the independence number. This is how the path form of Chvátal–Erdős is reduced to the cycle form.
- **Mod-2 determinant identities** — the digraph adjacency matrix, the equality of the determinant and the permanent in characteristic two ([`det_eq_permanent_of_charTwo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/CharTwo.html#Matrix.det_eq_permanent_of_charTwo)), and the complementary principal-minor expansion. These general matrix facts carry Moon's proof of Rédei's parity theorem.

### Roadmap coverage

All five layers are done. Layer 1 has toughness for cycles and paths, 2-connectivity, the unbalanced bipartite criterion, and the Petersen graph: it is not Hamiltonian, it has a Hamiltonian path, and every vertex-deleted subgraph is Hamiltonian. Layers 2 and 3 have the closure, Ore, Dirac, Chvátal, Pósa, Ore for paths, `C(m, n)` with majorisation, and both edge-count theorems. Layer 4 has the Chvátal–Erdős theorem and its form for paths. Layer 5 has tournaments, spanning paths and cycles, Rédei's existence and parity theorems, Moon's partition criterion for strong connectivity, and Camion's theorem. Some of the README's *Checks* are not established here: the Petersen graph's toughness of exactly `4/3`, and the explicit counts of tournaments on four and five vertices.

## The frontier

- **The Petersen graph's exact toughness** — only 1-toughness is proved ([`card_connectedComponent_petersenGraph_induce_compl_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamiltonian/Petersen/Basic.html#TauCeti.card_connectedComponent_petersenGraph_induce_compl_le)). The value `4/3` from the README's checks is not stated, and the index has no toughness invariant to state it with.
- **The Petersen graph's independence number** — the README's check that it is `4` should be an instance of Erdős–Ko–Rado in Kneser form ([`indepNum_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/ErdosKoRado.html#TauCeti.indepNum_kneserGraph)), but no statement for the Petersen graph itself was found.
- **Sharpness examples for Chvátal–Erdős** — the README's checks that `K_(m, m + 1)` and `K_(m, m + 2)` attain the bounds were not found in the index as standalone statements.
- **Small tournament counts** — the census of spanning paths over the 64 tournaments on four vertices and the 1024 on five, and the 15 spanning paths of the cyclic tournament on `ℤ/5`, are checks, not milestones. They were not found.
