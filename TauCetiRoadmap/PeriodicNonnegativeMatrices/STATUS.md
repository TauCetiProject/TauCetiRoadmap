<!--tauceti-status:v1 {"roadmap":"PeriodicNonnegativeMatrices","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"period of an index (1.1) not seen; closed-walk/cycle-length divisibility for walks exists but is not yet tied to Matrix.toQuiver","state":"unassessed"},{"id":"Layer 2","remaining":"diagonal similarity of A and ζA (2.1) and the peripheral spectrum (2.2); both need the cyclic classes of 1.3","state":"unassessed"},{"id":"Layer 3","remaining":"3.1 period of a connected graph and 3.2 the eigenvalue −r of connected bipartite graphs","state":"partial"}],"readme_sha":"480ad7188b175e9a48b08bd065df91772de03d7fd123ef9fb01d8581fe1b1322","roadmap":"PeriodicNonnegativeMatrices","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: PeriodicNonnegativeMatrices

This file documents the status of the PeriodicNonnegativeMatrices roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The last headline of the roadmap, that a finite graph is bipartite exactly when its adjacency spectrum is symmetric with multiplicities, is proved. The rest of the graph layer, the period of a matrix index and its cyclic classes, and the whole peripheral spectrum are not established by the material available to this report.

### Named results

- **The spectral characterization of bipartite graphs** — a finite simple graph is bipartite if and only if `μ` and `−μ` have the same multiplicity as roots of its real adjacency characteristic polynomial, for every `μ`, with no connectedness assumption ([`SimpleGraph.isBipartite_iff_rootMultiplicity_neg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BipartiteSpectrum.html#SimpleGraph.isBipartite_iff_rootMultiplicity_neg)).
- **Bipartite graphs have sign-symmetric characteristic polynomials** — the adjacency matrix of a bipartite graph and its negative share a characteristic polynomial over every commutative ring ([`SimpleGraph.IsBipartite.charpoly_neg_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BipartiteSpectrum.html#SimpleGraph.IsBipartite.charpoly_neg_adjMatrix)), and in characteristic zero this property characterizes bipartite graphs ([`SimpleGraph.isBipartite_iff_charpoly_neg_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BipartiteSpectrum.html#SimpleGraph.isBipartite_iff_charpoly_neg_adjMatrix)).

### Notable definitions and infrastructure

- **Negation and root multiplicities** — when a matrix's characteristic polynomial splits, it is unchanged by negating the matrix exactly when opposite roots have equal multiplicity ([`Matrix.charpoly_neg_eq_iff_rootMultiplicity_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Neg.html#Matrix.charpoly_neg_eq_iff_rootMultiplicity_neg)). This general lemma turns a characteristic-polynomial identity into a statement about the spectrum. Layer 2's rotation of the spectrum needs the same translation for the rotation by `exp(2πi/d)`.
- **Cycle lengths control closed-walk lengths** — in a directed network, a number dividing every cycle length divides every closed walk length ([`TauCeti.ArrowWalk.dvd_length_of_dvd_cycle_lengths`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/ClosedWalkLengths.html#TauCeti.ArrowWalk.dvd_length_of_dvd_cycle_lengths)), and a directed cycle gives an injective cyclic vertex family in the roadmap's `finRotate` form ([`TauCeti.ArrowWalk.IsCycle.exists_injective_finRotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/ClosedWalkLengths.html#TauCeti.ArrowWalk.IsCycle.exists_injective_finRotate)). Together these are the combinatorial core of the route to 1.2, though they are stated for walks rather than for the quiver of a matrix.

### Roadmap coverage

Layer 3 is partial: 3.3, the symmetric-spectrum characterization, is done; 3.1 (the period of a connected graph is 2 or 1) and 3.2 (`−r` is an eigenvalue exactly for connected bipartite graphs) are not among the recorded declarations. Layers 1 and 2 are unassessed. The supplied facts cover a single window and no earlier report exists. They contain no definition of the period of a matrix index, no cyclic labelling and no diagonal similarity, but they cannot rule out work that landed before the window. The walk lemmas above point toward 1.2 without proving any Layer 1 milestone.

## The frontier

- **The period of an index (1.1)** — define `period A i` as the `Nat.setGcd` of the return times and prove it is constant on an irreducible matrix. Neither appears in the supplied material, and nothing else in Layers 1 and 2 can be stated without it.
- **Period as gcd of cycle lengths, and its bounds (1.2)** — transfer the new closed-walk lemmas from walks in a network to paths in `Matrix.toQuiver A` and conclude `1 ≤ period A i ≤ card n`.
- **Cyclic classes and primitivity (1.3, 1.4)** — the labelling by `ZMod d`, its uniqueness up to translation, the divisor characterization, primitivity as period one, and the primitive blocks of `A ^ d`; these depend on 1.1–1.2 and on Tau Ceti's Frobenius-number lemmas.
- **The period of a connected graph and the eigenvalue `−r` (3.1, 3.2)** — the remaining graph statements; 3.1 needs only the period of 1.1, and 3.2 needs 3.1 with Tau Ceti's subinvariance theorem.
- **Rotation and peripheral spectrum (2.1, 2.2)** — the diagonal similarity of `A` and `ζA`, then the `d` simple peripheral eigenvalues, both waiting on the cyclic classes of 1.3.
