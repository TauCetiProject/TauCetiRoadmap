<!--tauceti-status:v1 {"roadmap":"GradedPosetsAndGeometricLattices","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finrank grading of subspace lattices and its Gaussian rank-generating function; Stirling rank-generating function of Π_n; the §1.5 order isomorphisms","state":"partial"},{"id":"Layer 2","remaining":"finite semilattices as lattices; Finpartition/Setoid atomistic and upper semimodular; complete graphic matroid of e_i − e_j","state":"partial"},{"id":"Layer 3","remaining":"the §3.2 examples e(P ⊕ Q) = binomial · e(P) e(Q) and e(Fin 2 × Fin k) = catalan k","state":"partial"}],"readme_sha":"b529fa215f79d861525d3cfe52f65a3db0d0160a50ad8b9194709847bbaa597f","roadmap":"GradedPosetsAndGeometricLattices","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: GradedPosetsAndGeometricLattices

This file documents the status of the GradedPosetsAndGeometricLattices roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headline theorems of all three layers are in the tree: gradings from covers, the partition lattice, Rota's strict sign theorem, geometric lattices as lattices of flats, and Birkhoff's representation. Every layer is still partial, for examples and side results: subspace gradings, the partition lattice as a geometric lattice, the complete graphic matroid, and two linear-extension counts.

### Named results

- **Rota's sign theorem for geometric lattices**: in a graded, atomistic, upper semimodular, locally finite lattice, `(−1)^(ρ(t) − ρ(s)) μ(s, t) > 0` for all `s ≤ t`. This is more general than the roadmap's finite case ([`IncidenceAlgebra.neg_one_pow_mul_mu_pos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/GeometricLattice.html#IncidenceAlgebra.neg_one_pow_mul_mu_pos)).
- **Geometric lattices are lattices of flats**: a geometric lattice is order-isomorphic to the lattice of flats of a loopless matroid on its atoms, with `x` going to the atoms below it ([`TauCeti.orderIsoFlatAtomMatroid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Geometric.html#TauCeti.orderIsoFlatAtomMatroid)).
- **Birkhoff's representation of finitary distributive lattices**: a distributive lattice with a least element and finite principal ideals is the lattice of finite lower sets of its sup-irreducibles ([`TauCeti.orderIsoFiniteLowerSetsSupIrred`](https://taucetiproject.org/docs/TauCeti/Order/Birkhoff.html#TauCeti.orderIsoFiniteLowerSetsSupIrred)). Young's lattice is the case `ℕ × ℕ`.
- **The rank criterion for semimodularity**: a lattice graded by `ℕ` is upper semimodular exactly when its grade is submodular ([`TauCeti.isUpperModularLattice_iff_isSubmodular_grade`](https://taucetiproject.org/docs/TauCeti/Order/ModularLattice/Grade.html#TauCeti.isUpperModularLattice_iff_isSubmodular_grade)). It is modular exactly when `ρ(a ⊔ b) + ρ(a ⊓ b) = ρ(a) + ρ(b)`, and in this setting it is relatively complemented exactly when it is atomistic.
- **Linear extensions as maximal chains**: the linear extensions of a finite poset with `n` elements are counted by the chains of length `n` in its lattice of lower sets ([`TauCeti.natCard_linExt_eq_numChains`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/LowerSetChains.html#TauCeti.natCard_linExt_eq_numChains)).

### Notable definitions and infrastructure

- **The partition lattice**: `Finpartition s` is a bounded lattice whose covers merge two parts, graded by `#s − #parts` with rank `#s − 1`. It is order-isomorphic to the equivalence relations ([`Finpartition.equivSetoid`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Setoid.html#Finpartition.equivSetoid)), and its upper and lower intervals are again partition lattices or products of them.
- **Rank-generating functions** ([`TauCeti.rankGenFun`](https://taucetiproject.org/docs/TauCeti/Order/Grade/RankGenFun.html#TauCeti.rankGenFun)): they multiply over products and add over disjoint sums, with the expected shift for ordinal sums. Their values are known for chains and for Boolean lattices, and Young's box lattice `L(m, n)` gives the Gaussian polynomial.
- **Linear matroids** ([`TauCeti.linearMatroid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Linear/Basic.html#TauCeti.linearMatroid)): closure is span and rank is dimension. Flats are the preimages of subspaces, or of affine subspaces for the affine matroid.

### Roadmap coverage

Layer 1 is partial. §§1.1 and 1.2 are done. §1.3 is done except for the partition-lattice value `Σ S(n, n − k) X^k`. §1.5 is done apart from the two order isomorphisms for `P × (Q ⊕ R)` and `Q ⊕ R →o S`. In §1.4, lower-set lattices are done, but nothing grades `Submodule K V` by `finrank`. Layer 2 is partial. The §2.1 rank criteria and the grading of finite semimodular lattices are in, and §2.2 is done. In §2.3, intervals, atomistic flats, the matroid representation and the strict sign are in. Of the §2.3 standard examples, nothing shows that `Finpartition s` or `Setoid α` is atomistic or upper semimodular. §2.4 is done. Not found: §2.1's finite semilattices as lattices, and §2.5's linear matroid of the vectors `e_i − e_j`. The cycle-matroid comparison from MatroidKazhdanLusztigPolynomials is present, but the roadmap counts it separately. Layer 3 is partial. §3.1 is done, and §3.2 is done except for its examples.

## The frontier

- **The subspace lattice (§1.4)**: a `finrank` grading of `Submodule K V` and the Gaussian rank-generating function over a finite field. The subspace count it needs is already present ([`TauCeti.card_submodule_finrank_eq_gaussianBinomial`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/CardFinrank.html#TauCeti.card_submodule_finrank_eq_gaussianBinomial)).
- **The partition lattice as a geometric lattice (§§1.3, 2.3)**: atomistic and upper semimodular instances for `Finpartition s` and `Setoid α`, and the rank-generating function `Σ S(n, n − k) X^k`. That function follows from the grading and the Stirling count ([`Finset.card_finpartition_filter_card_parts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#Finset.card_finpartition_filter_card_parts)).
- **The complete graphic matroid (§2.5)**: the linear matroid of `e_i − e_j`, and the identification of its flats with set partitions, with rank `n − #π`. The linear-matroid API it needs has landed.
- **Linear-extension examples (§3.2)**: `e(P ⊕ Q) = (#P + #Q choose #P) e(P) e(Q)`, and `e(Fin 2 × Fin k)` equal to the `k`-th Catalan number.
- **Remaining small pieces (§§1.5, 2.1)**: the constructions that make finite semilattices with a top or bottom into lattices, and the order isomorphisms for `P × (Q ⊕ R)` and `(Q ⊕ R →o S)`.
