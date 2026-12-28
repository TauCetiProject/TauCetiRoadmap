<!--tauceti-status:v1 {"roadmap":"ExponentialStructuresAndPartitionLattice","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bundled relabelling isomorphism of §1.1, the finite-product facts of §1.2, and the uniqueness of factors of §1.3","state":"partial"},{"id":"Layer 2","remaining":"multiplicativity of the convolution, the unit criterion, Proposition 5.1.12, Theorem 5.1.11 and the lower-interval sums of §2.4","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the 2-partition of irreducible components, the count of line-sum matrices, and Propositions 5.5.8 and 5.5.10 with their corollaries","state":"partial"}],"readme_sha":"95d243715c24c29de3dd6c7377d27f5a55913f0652c82eb22cea9949d56770b5","roadmap":"ExponentialStructuresAndPartitionLattice","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: ExponentialStructuresAndPartitionLattice

This file documents the status of the ExponentialStructuresAndPartitionLattice roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The interval decomposition of the partition lattice, the composition monoid of power series and the component theory of line-sum matrices are in place. The other parts of Layers 1, 2 and 4 are partial: multiplicative sequences are defined and determined by their values, but there is no composition law yet. Layer 3, exponential structures, has not begun, and neither has any of the roadmap's generating-function theorems (Theorem 5.1.11, Theorem 5.5.4, Proposition 5.5.8).

### Named results

- **The interval decomposition of the partition lattice** — for finite partitions `P ≤ Q`, the interval `[P, Q]` is order-isomorphic to the product, over the parts of `Q`, of the partitions of the set of parts of `P` below each one, with a bijection between the corresponding blocks. It is proved for partitions of an element of any modular lattice ([`Finpartition.iccOrderIso`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Icc.html#Finpartition.iccOrderIso)).
- **Existence and uniqueness of multiplicative sequences** — every `f : ℕ → R` determines exactly one sequence of incidence functions on the `Π_n` that is multiplicative with it. Two multiplicative sequences agreeing at `(⊥, ⊤)` for `n ≥ 1` are equal ([`existsUnique_isMultiplicativeWith`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MultiplicativeSequence.html#TauCeti.PartitionIncidence.existsUnique_isMultiplicativeWith)).
- **Units of the composition monoid** — a power series with zero constant term is invertible under composition exactly when its linear coefficient is a unit ([`FormalSubstitution.isUnit_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coordinate/FormalSubstitution.html#TauCeti.FormalSubstitution.isUnit_iff)). The group of units is the group of formal coordinates ([`equivUnitsFormalSubstitution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coordinate/FormalSubstitution.html#TauCeti.FormalCoordinate.equivUnitsFormalSubstitution)).
- **Irreducible components of a line-sum matrix** — when all line sums equal `r ≠ 0`, every row lies in exactly one irreducible component. These components are the connected components of the bipartite graph of nonzero entries ([`isIrreducibleLineSumComponent_iff_exists_supp_eq`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/LineSumComponent.html#Matrix.isIrreducibleLineSumComponent_iff_exists_supp_eq)).

### Notable definitions and infrastructure

- **Coarsening along a partition of the parts** ([`Finpartition.coarsen`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Coarsen.html#Finpartition.coarsen)) — the coarsenings of `P` are exactly the partitions it refines, ordered as the partitions of its set of parts. This is the upper-interval half of the decomposition in a form that can be counted with.
- **Partition incidence sequences** ([`PartitionIncidence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MultiplicativeSequence.html#TauCeti.PartitionIncidence)) — the ring of sequences of incidence functions on the lattices `Π_n`, with componentwise convolution. Layer 2's convolution theorem will be stated in it.
- **The composition monoid** ([`FormalSubstitution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coordinate/FormalSubstitution.html#TauCeti.FormalSubstitution)) — series with zero constant term under `φ * ψ = φ(ψ)`, with base change, ready to be the target of the exponential-series map `F ↦ E_F`.

### Roadmap coverage

- **Layer 1 is partial.** The interval decomposition of §1.1 is done. Still missing are the bundled relabelling isomorphism `Π(s) ≃o Π(s.map e)` and all of §1.2 (intervals, minimal elements and maximal chains of finite products) and §1.3 (a product of partition lattices determines its factors).
- **Layer 2 is partial.** §2.2 is done. In §2.1 the definitions, existence and uniqueness, and the zeta and identity sequences are done. So is the value of a convolution at `(⊥, ⊤)` as a sum over set partitions ([`mul_apply_bot_top_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MultiplicativeSequence.html#TauCeti.PartitionIncidence.IsMultiplicativeWith.mul_apply_bot_top_eq_sum)). Not yet proved are that the convolution is multiplicative, the unit criterion and Proposition 5.1.12. Nothing from §2.3 or §2.4 is in the tree: no exponential series, no lower-interval sums.
- **Layer 3 is untouched.** The tree has no exponential structures, types, denominators or r-partitions.
- **Layer 4 is partial.** §4.1 is done except for two things: the 2-partition of a matrix by its irreducible components, which needs the r-partitions of Layer 3, and the finite set of line-sum matrices with its count. §§4.2–4.3 have not begun.

## The frontier

- **The composition law (Lemma 5.1.10)** — the value at `(⊥, ⊤)` is proved. What remains is that `FG` is multiplicative on every interval, by factoring the sum through the interval decomposition. The unit criterion and Proposition 5.1.12 follow from it. This step also needs the relabelling of §1.1, `Π(s) ≃o Π_{#s}`.
- **Relabelling and finite products (§1.1, §1.2)** — the bundled `Finpartition` relabelling isomorphism, the coordinatewise isomorphisms of intervals of products, the count of minimal elements of a product, and the length of maximal chains of `∏ Π_{b_j}`.
- **Theorem 5.1.11** — the exponential series `E_F` and `E_{FG} = E_G(E_F)`. The composition monoid is ready. The proof needs the composition law above and the Faà di Bruno formula of BellPolynomialsAndRiordanArrays §5.1.
- **Products of partition lattices determine their factors (§1.3)** — the rank-counting argument. It is a prerequisite for the types of Layer 3.
- **Exponential structures and r-partitions (Layer 3)** — the axioms, types and Theorem 5.5.4. They are blocked on §§1.2–1.3, and Layer 4's 2-partition and Proposition 5.5.8 are blocked on them in turn.
