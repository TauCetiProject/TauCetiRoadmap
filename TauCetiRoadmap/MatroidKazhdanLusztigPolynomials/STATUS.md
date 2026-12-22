<!--tauceti-status:v1 {"roadmap":"MatroidKazhdanLusztigPolynomials","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"named parallel relation and its laws, a simplification proved simple, nested minor-map comparisons","state":"partial"},{"id":"Layer 1","remaining":"the characteristic-polynomial cancellation (§1.1), existence exists_isKL, and lattice-isomorphism invariance","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"uniform matroids and recursion, braid characteristic product, braid recurrence, both generating functions, Stirling flat counts","state":"partial"}],"readme_sha":"7daf193fa674848dfe2014a0e4ca9314459c2aa04768fe1fb15d1273abc269ba","roadmap":"MatroidKazhdanLusztigPolynomials","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: MatroidKazhdanLusztigPolynomials

This file documents the status of the MatroidKazhdanLusztigPolynomials roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's ranked flat lattice, with its interval, direct-sum and representative-restriction comparisons, is in place. Uniqueness of the matroid Kazhdan–Lusztig family is proved, but its existence and the characteristic-polynomial cancellation behind it are not. Layer 2 has not begun, and Layer 3 has only the braid flat–partition isomorphism.

### Named results

- **Uniqueness of the matroid Kazhdan–Lusztig polynomial** — any two families satisfying the rank-zero normalization, the strict half-degree bound and the flat recursion agree on every finite loopless matroid ([`TauCeti.isKL_unique`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniqueness.html#TauCeti.isKL_unique)).
- **Upper semimodularity of the flat lattice** — if F ⊓ G is covered by F, then G is covered by F ⊔ G ([`Matroid.Flat.instIsUpperModularLattice`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Lattice.html#Matroid.Flat.instIsUpperModularLattice)). This is the hypothesis that Rota's sign theorem needs later.
- **Intervals of flats are flat lattices of minors** — [F, G] is order-isomorphic to the flats of (M↾G)／F via H ↦ H \ F, with ranks shifted by the rank of F ([`Matroid.Flat.iccOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Interval.html#Matroid.Flat.iccOrderIso)).
- **Braid-matroid flats are set partitions** — the flats of the cycle matroid of a complete graph correspond to vertex partitions ordered by refinement ([`Matroid.Flat.braidOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Graphic/Partition.html#Matroid.Flat.braidOrderIso)), and rank plus number of blocks equals the number of vertices.

### Notable definitions and infrastructure

- **The lattice of flats** [`Matroid.Flat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Lattice.html#Matroid.Flat) is a complete lattice graded by `(M.eRk F).toNat`, finite and locally finite for a finite matroid, and identified with the closed sets of the matroid closure operator. Every incidence-algebra and Möbius argument downstream runs on this carrier.
- **The direct-sum flat isomorphism** [`Matroid.Flat.sumOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Sum.html#Matroid.Flat.sumOrderIso) splits a flat of a binary sum into a pair of flats whose ranks add. It is the lattice input for the product formulas of Layer 2.
- **Restriction to representatives** [`Matroid.Flat.restrictOrderIsoOfRepresentatives`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Simplification.html#Matroid.Flat.restrictOrderIsoOfRepresentatives) is a rank-preserving flat-lattice isomorphism to the restriction onto any set that meets every nonloop parallel class. It is the comparison that simplification invariance will use.

### Roadmap coverage

Layer 0 is partial. The lattice, its grading, covers, upper semimodularity, local finiteness, interval minors, loopless contraction by a flat and the direct-sum isomorphism are all done. Still missing are a named parallel relation with its equivalence laws, a simplification construction proved simple, and the nested minor-map comparisons. Layer 1 is partial. The Whitney characteristic polynomial and its flat–Möbius form come from the supplier ([`Matroid.characteristicPolynomial_eq_sum_flats`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/CharacteristicPolynomial/Flats.html#Matroid.characteristicPolynomial_eq_sum_flats)), and the conditions [`TauCeti.IsKL`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniqueness.html#TauCeti.IsKL) have uniqueness. The cancellation identity of §1.1, existence and lattice-isomorphism invariance were not found. Layer 2 is untouched: there is no product formula for χ or P, no coefficient formulas and no inverse family. Layer 3 is partial. Only §3.3's flat–partition isomorphism with its rank/block count exists; the uniform matroids, the braid characteristic product, the recurrences and both generating functions are absent.

## The frontier

- **Characteristic-polynomial cancellation (§1.1)** — prove that Σ_F rev(χ_(M|F))·χ_(M/F) vanishes at positive rank. The flat lattice, interval minors and the flat–Möbius formula for χ are now all available.
- **Existence of the K–L family (§1.2)** — construct P by rank induction and prove `exists_isKL`, with invariance under ranked lattice isomorphism. This needs §1.1.
- **Parallel classes and simplification (§0.1)** — define parallelism on nonloops, choose representatives and prove the result simple. The flat-lattice comparison for any set of representatives is already proved.
- **Direct sums (§2.1)** — prove χ_(M₁⊕M₂) = χ_M₁·χ_M₂ from the Whitney formula and the new additive rank comparison, then P multiplicativity once existence and uniqueness are both in hand.
- **Braid characteristic product (§3.3)** — prove χ_(M_n) = ∏_(j<n)(t − j) on the partition flats already identified, then the restriction/contraction descriptions by block type.
