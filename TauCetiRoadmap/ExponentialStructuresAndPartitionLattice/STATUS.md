<!--tauceti-status:v1 {"roadmap":"ExponentialStructuresAndPartitionLattice","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: a product of partition lattices determines the multiset of its factors","state":"partial"},{"id":"Layer 2","remaining":"§2.3 (Bell form, exponential series E_F, Theorem 5.1.11, E_μ = log) and the lower-interval sums of §2.4","state":"partial"},{"id":"Layer 3","remaining":"types, Lemma 5.5.3, Theorem 5.5.4, Corollary 5.5.5, and r-partitions as an exponential structure with their types","state":"partial"},{"id":"Layer 4","remaining":"the 2-partition by irreducible components, the count of line-sum matrices, Propositions 5.5.8 and 5.5.10 with corollaries","state":"partial"}],"readme_sha":"95d243715c24c29de3dd6c7377d27f5a55913f0652c82eb22cea9949d56770b5","roadmap":"ExponentialStructuresAndPartitionLattice","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: ExponentialStructuresAndPartitionLattice

This file documents the status of the ExponentialStructuresAndPartitionLattice roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several pieces are done: the interval decomposition of the partition lattice, the relabelling and finite-product facts, and the algebra of multiplicative sequences (the composition law, units and inverses), along with the composition monoid of power series. All four layers are partial. Not yet in the tree are the uniqueness of factors (§1.3), every generating-function theorem (Theorem 5.1.11, Theorem 5.5.4, Proposition 5.5.8), the types of an exponential structure, and the proof that r-partitions form one.

### Named results

- **The interval decomposition of the partition lattice.** For finite partitions `P ≤ Q`, the interval `[P, Q]` is the product, over the parts of `Q`, of the partition lattices of the sets of parts of `P` below each one. This is proved for partitions of an element of any modular lattice ([`Finpartition.iccOrderIso`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Icc.html#Finpartition.iccOrderIso)).
- **The composition law (Lemma 5.1.10).** The convolution of a sequence multiplicative with `f` and one multiplicative with `g` is multiplicative, with an explicit function given by a sum over set partitions ([`IsMultiplicativeWith.mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MultiplicativeSequence.html#TauCeti.PartitionIncidence.IsMultiplicativeWith.mul)). From it follow the unit criterion, `f(1)` invertible ([`isUnit_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MultiplicativeSequence.html#TauCeti.PartitionIncidence.IsMultiplicativeWith.isUnit_iff)), and Proposition 5.1.12, which says that inverses of multiplicative sequences are multiplicative ([`IsMultiplicative.of_mul_eq_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MultiplicativeSequence.html#TauCeti.PartitionIncidence.IsMultiplicative.of_mul_eq_one)).
- **Units of the composition monoid.** A power series with zero constant term is invertible under composition exactly when its linear coefficient is a unit ([`FormalSubstitution.isUnit_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coordinate/FormalSubstitution.html#TauCeti.FormalSubstitution.isUnit_iff)).
- **Minimal r-partitions.** The minimal `(r + 1)`-partitions of `α` correspond to the families of `r` permutations of `α`, so there are `(#α)!^{r−1}` minimal r-partitions ([`RPartition.natCard_isMin`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RPartition/Minimal.html#TauCeti.RPartition.natCard_isMin)).
- **Irreducible components of a line-sum matrix.** When all line sums equal `r ≠ 0`, every row lies in exactly one irreducible component. These components are the connected components of the bipartite graph of nonzero entries ([`isIrreducibleLineSumComponent_iff_exists_supp_eq`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/LineSumComponent.html#Matrix.isIrreducibleLineSumComponent_iff_exists_supp_eq)).

### Notable definitions and infrastructure

- **Exponential structures** ([`IsExponentialStructure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialStructure.html#TauCeti.IsExponentialStructure)). These come with their denominators `M(n)` and with the criterion that only the product decomposition of lower sets needs to be checked ([`isExponentialStructure_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialStructure.html#TauCeti.isExponentialStructure_iff)). The partition lattices are an instance.
- **r-partitions** ([`RPartition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RPartition/Basic.html#TauCeti.RPartition)). These are the balanced partitions of `Fin r × α`, with slice partitions, upper intervals and lower intervals that are products over the blocks. They are what Example 5.5.2(d) and Layer 4's 2-partition need.
- **Relabelling partition lattices** ([`Finpartition.congr`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Equiv.html#Finpartition.congr)). A bijection of finsets gives an isomorphism of their partition lattices that preserves block types. This is what lets sums over `Π(s)` be read as sums over `Π_{#s}`.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done, including the relabelling isomorphism. §1.2 is done: intervals and minimal elements of finite products, and chain lengths both for products and for `Π(s)` ([`IsMaxChain.ncard_eq_sum_add_one`](https://taucetiproject.org/docs/TauCeti/Order/Grade/MaxChain.html#IsMaxChain.ncard_eq_sum_add_one)). No single statement combines them for `∏ Π_{b_j}`. §1.3 is missing; only its one-factor case is proved ([`OrderIso.card_eq_of_finpartition`](https://taucetiproject.org/docs/TauCeti/Order/Partition/MaxChain.html#OrderIso.card_eq_of_finpartition)).
- **Layer 2 is partial.** §§2.1 and 2.2 are done. §2.3 (the Bell form, the exponential series `E_F`, Theorem 5.1.11, `E_μ = log`) and §2.4 (lower-interval sums and Bell matrices) have no declarations in the tree.
- **Layer 3 is partial.** In §3.1, the axioms, denominators, the reading of (E3), the partition-lattice instance and the copy of `Π_n` above each minimal element are in place. Types are not. §3.2 has not begun. §3.3 has its basic API and the count of minimal elements. It still lacks the proof that r-partitions form an exponential structure, and their types.
- **Layer 4 is partial.** §4.1 is done except for the 2-partition by irreducible components and the finite set of line-sum matrices with its count. §§4.2–4.3 have not begun.

## The frontier

- **Theorem 5.1.11.** Define `E_F` and prove `E_{FG} = E_G(E_F)`, starting from the Bell form of the composition law. The composition law and the composition monoid are both ready. What is still needed is the Faà di Bruno formula of BellPolynomialsAndRiordanArrays §5.1.
- **r-partitions form an exponential structure (Example 5.5.2(d)).** Upper intervals, lower intervals and minimal elements are proved. What remains is to check the criterion of §3.1 and the maximal-chain axiom, and then to identify the denominator with the count already proved.
- **Products of partition lattices determine their factors (§1.3).** This is the rank-counting argument. Only the one-factor case is proved. The types of §3.1 wait on it.
- **Types and Theorem 5.5.4 (§§3.1–3.2).** The type `λ(π)`, Lemma 5.5.3 and the compositional formula weighted by `M(n)`. Blocked on §1.3.
- **The 2-partition of a line-sum matrix and Proposition 5.5.8.** With r-partitions now defined, the 2-partition of §4.1 can be built. Proposition 5.5.8 then waits on Corollary 5.5.5.
