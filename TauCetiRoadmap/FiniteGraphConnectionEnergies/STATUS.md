<!--tauceti-status:v1 {"roadmap":"FiniteGraphConnectionEnergies","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 degree budget and §1.4 vanishing criteria (normal ⇔ parallel, Hermitian square ⇔ anti-parallel) with scalar Laplacian specialisation","state":"partial"},{"id":"Layer 2","remaining":"walk products and transport, kernel equivalences by evaluation at a base vertex, bipartite exchange","state":"untouched"}],"readme_sha":"b051cd74fada75481239b5c2c69d31d1e38533105d44629bdfb0ace693821155","roadmap":"FiniteGraphConnectionEnergies","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: FiniteGraphConnectionEnergies

This file documents the status of the FiniteGraphConnectionEnergies roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two defining identities of Layer 1 are proved: the self-commutator measures the connection energy, and the Hermitian defect of the square measures the opposite energy. They rest on a complete assembly and edge-transport layer. The rest of Layer 1 has not begun: the degree budget, the vanishing criteria and the scalar Laplacian comparison. Layer 2 (walk products, holonomy and the kernel equivalences) has not begun either.

### Named results

- **The self-commutator identity**: for a Hermitian field D and a link family A, the connection matrix H = Δ + A satisfies ‖HH∗ − H∗H‖² = 8E₋, so non-normality is exactly connection energy ([`IsLinkFamily.frobenius_norm_sq_connectionMatrix_mul_conjTranspose_sub_conjTranspose_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Defect.html#SimpleGraph.IsLinkFamily.frobenius_norm_sq_connectionMatrix_mul_conjTranspose_sub_conjTranspose_mul)).
- **The square-defect identity**: under the same hypotheses ‖H² − (H∗)²‖² = 8E₊, the opposite energy of the edge sums ([`IsLinkFamily.frobenius_norm_sq_connectionMatrix_sq_sub_conjTranspose_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Defect.html#SimpleGraph.IsLinkFamily.frobenius_norm_sq_connectionMatrix_sq_sub_conjTranspose_sq)). Both identities are stated for `RCLike` entries, which is more general than the README's complex entries.
- **Energies as edge sums**: each energy, defined as half a sum over ordered adjacent pairs, equals a sum over undirected edges with the orientation of each edge chosen freely ([`IsLinkFamily.connectionEnergy_eq_sum_edgeFinset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Defect.html#SimpleGraph.IsLinkFamily.connectionEnergy_eq_sum_edgeFinset), [`IsLinkFamily.oppositeEnergy_eq_sum_edgeFinset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Defect.html#SimpleGraph.IsLinkFamily.oppositeEnergy_eq_sum_edgeFinset)).

### Notable definitions and infrastructure

- **Link families and the connection matrix**: [`IsLinkFamily`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Basic.html#SimpleGraph.IsLinkFamily) gives the skew-Hermitian, edge-supported unitary links. [`connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Basic.html#TauCeti.connectionMatrix) flattens Δ + A and comes with block multiplication and adjoint formulas, so later block computations reduce to vertex and edge blocks.
- **Edge transport**: [`IsLinkFamily.transport`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Basic.html#SimpleGraph.IsLinkFamily.transport) is conjugation by a link, packaged as a real-linear isometric equivalence of Hermitian matrices whose inverse is transport along the reversed edge. This is the single-edge case of the walk transport that Layer 2 needs.
- **The connection and opposite energies**: [`connectionEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Defect.html#SimpleGraph.connectionEnergy) and [`oppositeEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ConnectionEnergy/Defect.html#SimpleGraph.oppositeEnergy), both proved nonnegative. That nonnegativity is what the vanishing criteria of §1.4 will use.

### Roadmap coverage

Layer 1 is partial. §1.1 (assembly and edge transport) and §1.2 (edge counting and the two factor-eight identities) are done. The tree index holds nothing for §1.3, the degree budget E₋ + E₊ = 2∑ deg(i)‖Dᵢ‖², or for §1.4, the equivalences "H normal ⇔ E₋ = 0 ⇔ parallel" and "H² Hermitian ⇔ E₊ = 0 ⇔ anti-parallel" together with the scalar Laplacian and signless Laplacian specialisation. Layer 2 is untouched: the index has no ordered walk products, signed transport, kernel-by-evaluation equivalences or bipartite exchange.

## The frontier

- **Vanishing criteria (§1.4)**: H is normal iff E₋ = 0 iff the field is parallel on every edge, and H² is Hermitian iff E₊ = 0 iff it is anti-parallel. The identities and nonnegativity are in place, so what remains is vanishing of each nonnegative edge summand and the adjoint of a square.
- **Degree budget (§1.3)**: E₋ + E₊ = 2∑ deg(i)‖Dᵢ‖² for arbitrary vertex matrices, by the parallelogram law on each edge and reindexing by endpoints. It needs only §1.2.
- **Scalar specialisation (§1.4)**: with one-dimensional fibres, E₋ = dᵀLd and E₊ = dᵀQd. This depends on GraphSpectra §1.1 supplying the Laplacian and signless Laplacian edge formulas.
- **Ordered walk products (§2.1)**: the walk product W(p), with its concatenation law, unitarity and the signed reversal formula, and the transports T(p) and S(p), all by induction on Mathlib walks.
- **Kernels by evaluation and bipartite exchange (§2.2–2.3)**: on a connected graph, real-linear equivalences from the two kernels to holonomy-fixed and twisted-holonomy-fixed Hermitian matrices at a base vertex, plus the colour-swap exchange of E₋ and E₊. This needs §1.4 and §2.1.
