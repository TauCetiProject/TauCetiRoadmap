<!--tauceti-status:v1 {"roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the surjective and several-level cases of 2.1 (disjoint saturated chains) and Stanley's criterion 2.2","state":"partial"},{"id":"Layer 3","remaining":"H_R and Proctor structures as sl2-triples (3.1), Proctor's criterion (3.3), the tensor-sum product (3.4) and the chain structure (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the explicit sl2 structure on L(m, n) (4.3), its Peck property (4.4) and Sylvester's theorem (4.5)","state":"partial"}],"readme_sha":"f0205fe23aed175d88d828d3eb8b8a870c19e008c6e8ff53bc1e5131a7dde2d7","roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: PeckOrdersAndGaussianUnimodality

This file documents the status of the PeckOrdersAndGaussianUnimodality roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Peck orders have the Sperner property. Each of the other three layers is partial. Layer 2 has the adjacent-level order matching, Layer 3 has the sl₂ bijectivity theorem, and Layer 4 has Young's lattice with its rank-generating function. None of the three summits is proved yet: Stanley's criterion, Proctor's criterion and Sylvester's theorem.

### Named results

- **The rank-generating function of Young's lattice** — summing `t^|λ|` over the partitions in an `m × n` box gives the Gaussian polynomial `[m+n m]`, so the rank numbers of `L(m, n)` are its coefficients ([`TauCeti.YoungBox.sum_X_pow_grade_eq_gaussianPoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/RankGeneratingFunction.html#TauCeti.YoungBox.sum_X_pow_grade_eq_gaussianPoly); coefficientwise, [`TauCeti.YoungBox.card_filter_grade_eq_coeff_gaussianPoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/RankGeneratingFunction.html#TauCeti.YoungBox.card_filter_grade_eq_coeff_gaussianPoly)).
- **The bijectivity theorem for sl₂** — if `H, E, F` satisfy the sl₂ relations, then `E^k` maps the `(−k)`-eigenspace of `H` bijectively onto the `k`-eigenspace, without appeal to complete reducibility ([`TauCeti.Sl2.bijOn_e_pow_eigenspace_neg`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Lefschetz.html#TauCeti.Sl2.bijOn_e_pow_eigenspace_neg)).
- **The Sperner property of Peck orders** — in a Peck order of total rank `R`, no antichain is larger than the middle level `R/2` ([`TauCeti.IsPeck.card_le_of_isAntichain`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Basic.html#TauCeti.IsPeck.card_le_of_isAntichain)).
- **Symmetric chain decompositions give Peck orders** — a finite graded order with a symmetric chain decomposition of total rank `R` is Peck. This links the roadmap to its combinatorial sibling ([`Finpartition.IsSymmetricChainDecomposition.isPeck`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Basic.html#Finpartition.IsSymmetricChainDecomposition.isPeck)).
- **Order matchings from injective raising operators** — if an order-raising operator is injective on level `i`, then level `i` matches into distinct covers in level `i + 1`. This is the injective, adjacent-level case of 2.1 ([`LinearMap.exists_embedding_grade_add_one_of_injective`](https://taucetiproject.org/docs/TauCeti/Order/Grade/AdjacentMatching.html#LinearMap.exists_embedding_grade_add_one_of_injective)).

### Notable definitions and infrastructure

- **Young's lattice `L(m, n)`.** It is modelled as antitone sequences of parts, ordered pointwise. It is a distributive lattice graded by the number of boxes, its covers are [exactly the additions of one box](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Basic.html#TauCeti.YoungBox.covBy_iff_exists_addCell), and it has explicit add-box and remove-box operations. These operations are what the raising and lowering operators of 4.3 will be built from ([`TauCeti.YoungBox`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Basic.html#TauCeti.YoungBox)).
- **Distinct representatives for linearly independent supports.** A linearly independent family of finitely supported vectors has a system of distinct representatives for its supports. This turns linear injectivity into combinatorial matchings ([`LinearIndependent.exists_injective_mem_support`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hall/SupportMatching.html#LinearIndependent.exists_injective_mem_support)).
- **Gradings of products and chains.** A product of two naturally graded orders is graded by the sum of the grades ([`Prod.gradeOrder`](https://taucetiproject.org/docs/TauCeti/Order/Grade.html#Prod.gradeOrder)), and finite chains are graded by their value ([`Fin.gradeMinOrder`](https://taucetiproject.org/docs/TauCeti/Order/Grade.html#Fin.gradeMinOrder)). These are the gradings that 3.4 and 3.5 need.

### Roadmap coverage

**Layer 1 is done.** The Peck predicate, the Sperner property (1.2) and the roadmap's chain check are all proved.

**Layers 2, 3 and 4 are partial.**
- **Layer 2** has only the injective, adjacent-level case of 2.1. Stanley's criterion (2.2) is not proved.
- **Layer 3** has the bijectivity theorem (3.2) and the gradings on `α × β` and `Fin (t + 1)`. Not yet landed: the operator `H_R` and Proctor structures as sl₂-triples (3.1), Proctor's criterion (3.3), the tensor-sum construction (3.4) and the Proctor structure on chains (3.5).
- **Layer 4** has Young's lattice with its grading, covers and total rank `mn` (4.1), and its rank-generating function (4.2). Not yet landed: the explicit sl₂ structure (4.3), the Peck property of `L(m, n)` (4.4) and Sylvester's theorem (4.5).

## The frontier

- **The explicit sl₂ structure on `L(m, n)` (4.3)** — define the weighted add-box operator `U` and the remove-box operator `D`, then prove `UD − DU = H_{mn}` by the content identity `∑_addable − ∑_removable (n − k)(m + k) = mn − 2|λ|`. The box API is in place. Stating the result needs the definition of a Proctor structure from 3.1.
- **Proctor structures are sl₂-triples (3.1)** — define `H_R` and the order-raising and order-lowering predicates, then check the three commutation relations. Nothing earlier is needed.
- **Disjoint saturated chains (2.1)** — the surjective adjacent-level matching, and disjoint saturated chains across several levels, via Cauchy–Binet on minors.
- **Stanley's and Proctor's criteria (2.2, 3.3)** — 2.2 needs all of 2.1. With 3.1 and the bijectivity theorem, it then gives 3.3, which in turn unlocks the Peck property of `L(m, n)` (4.4).
- **Sylvester's theorem (4.5)** — the symmetry and unimodality of the coefficients of `[n k]`. The rank-generating function is already in place, so 4.5 waits only on 4.4.
