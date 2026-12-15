<!--tauceti-status:v1 {"roadmap":"PeriodicNonnegativeMatrices","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: the period equals the gcd of the cycle lengths (period_eq_setGcd_cycleLengths); bounds, 1.1, 1.3 and 1.4 are done","state":"partial"},{"id":"Layer 2","remaining":"2.1 diagonal similarity of A and ζA with rotation of root multiplicities; 2.2 the d simple peripheral eigenvalues","state":"untouched"},{"id":"Layer 3","remaining":"3.1 period of a connected graph (2 if bipartite, else 1) and 3.2 −r is an eigenvalue iff a connected graph is bipartite","state":"partial"}],"readme_sha":"480ad7188b175e9a48b08bd065df91772de03d7fd123ef9fb01d8581fe1b1322","roadmap":"PeriodicNonnegativeMatrices","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: PeriodicNonnegativeMatrices

This file documents the status of the PeriodicNonnegativeMatrices roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorial layer is nearly complete. The period is defined and proved to be a class invariant, its cyclic classes exist and are unique, and it characterizes primitivity. The only Layer 1 statement still missing is that the period is the gcd of the cycle lengths. In the graph layer the symmetric-spectrum characterization of bipartite graphs is proved. The peripheral spectrum (Layer 2) has not begun, and neither have the period of a connected graph and its `−r` eigenvalue.

### Named results

- **The cyclic classes of an irreducible matrix**: an irreducible matrix of period `d` has a surjective labelling by `ZMod d` that goes up by one along every positive entry, unique up to translation ([`Matrix.exists_cyclicClasses`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/CyclicClasses.html#Matrix.exists_cyclicClasses)). Such a labelling by `ZMod m` exists exactly when `m` divides the period ([`Matrix.dvd_period_iff_exists_forall_eq_add_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/CyclicClasses.html#Matrix.dvd_period_iff_exists_forall_eq_add_one)).
- **The primitive blocks of `A ^ d`**: for an irreducible matrix of period `d`, the power `A ^ d` vanishes between different cyclic classes and is primitive on each one ([`Matrix.pow_period_block`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/CyclicClasses.html#Matrix.pow_period_block)).
- **Primitivity is period one**: a matrix is primitive exactly when it is irreducible and some index (equivalently every index) has period one ([`Matrix.isPrimitive_iff_period_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.isPrimitive_iff_period_eq_one)).
- **The period of an irreducible matrix**: all indices of an irreducible matrix have the same period ([`Matrix.period_eq_period_of_isIrreducible`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.period_eq_period_of_isIrreducible)), and that period lies between `1` and the number of indices ([`Matrix.period_mem_Icc`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.period_mem_Icc)).
- **The spectral characterization of bipartite graphs**: a finite graph is bipartite if and only if `μ` and `−μ` have the same multiplicity as roots of its adjacency characteristic polynomial, with no connectedness assumption ([`SimpleGraph.isBipartite_iff_rootMultiplicity_neg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BipartiteSpectrum.html#SimpleGraph.isBipartite_iff_rootMultiplicity_neg)).

### Notable definitions and infrastructure

- **The period of an index** ([`Matrix.period`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.period)): the gcd of the return lengths `k ≥ 1` with `0 < (A ^ k) i i`, and `0` when there are none. Every later statement of the roadmap is phrased through it.
- **Negation and root multiplicities**: when a characteristic polynomial splits, it is unchanged by negating the matrix exactly when opposite roots have equal multiplicity ([`Matrix.charpoly_neg_eq_iff_rootMultiplicity_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Neg.html#Matrix.charpoly_neg_eq_iff_rootMultiplicity_neg)). It is the `d = 2` case of what 2.1 needs.
- **Irreducibility of adjacency matrices**: a characterization of when a graph's adjacency matrix is irreducible on at least two vertices ([`SimpleGraph.isIrreducible_adjMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Irreducible.html#SimpleGraph.isIrreducible_adjMatrix_iff)), the first step towards 3.1 and 3.2.

### Roadmap coverage

Layer 1 is partial. Sections 1.1, 1.3 and 1.4 are done, as are the bounds `1 ≤ d ≤ n` of 1.2. What remains is the first statement of 1.2, that the period equals the gcd of the cycle lengths; the walk lemmas it rests on exist. Layer 2 is untouched: the tree index holds neither the diagonal similarity of `A` and `ζA` nor the peripheral spectrum. Layer 3 is partial: 3.3 is done, while 3.1 (the period of a connected graph is 2 or 1) and 3.2 (`−r` is an eigenvalue exactly for connected bipartite graphs) were not found.

## The frontier

- **The period as the gcd of the cycle lengths (1.2)**: what remains is to combine the closed-walk description of return lengths ([`Matrix.succ_mem_returnLengths_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.succ_mem_returnLengths_iff)) with the cycle decomposition of walks ([`TauCeti.ArrowWalk.dvd_length_of_dvd_cycle_lengths`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/ClosedWalkLengths.html#TauCeti.ArrowWalk.dvd_length_of_dvd_cycle_lengths)). That would give `period A i` as the gcd of the lengths of injective cycles.
- **Rotation of the spectrum (2.1)**: the cyclic labelling now exists, so the diagonal matrix `D j = ζ ^ (−c j)` conjugating `A` to `ζA` can be built. The consequence for root multiplicities under `μ ↦ ζμ` would follow.
- **The peripheral spectrum (2.2)**: the `d` simple eigenvalues of modulus `r`. This needs 2.1 together with Tau Ceti's subinvariance theorem and the simplicity of the Perron root.
- **The period of a connected graph (3.1)**: the period is 2 for bipartite graphs and 1 otherwise. Irreducibility of the adjacency matrix and the period itself are available, so what remains is the parity argument with closed walks.
- **The eigenvalue `−r` (3.2)**: a connected graph is bipartite exactly when minus its Perron root is an adjacency eigenvalue. This depends on 3.1's irreducibility step and the equality case of the triangle inequality.
