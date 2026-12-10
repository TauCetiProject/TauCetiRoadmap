<!--tauceti-status:v1 {"roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the surjective and several-level cases of 2.1 (disjoint saturated chains) and Stanley's criterion 2.2","state":"partial"},{"id":"Layer 3","remaining":"the operator H_R and Proctor structures as sl2-triples (3.1), Proctor's criterion (3.3), products (3.4) and chains (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"f0205fe23aed175d88d828d3eb8b8a870c19e008c6e8ff53bc1e5131a7dde2d7","roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: PeckOrdersAndGaussianUnimodality

This file documents the status of the PeckOrdersAndGaussianUnimodality roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Peck orders have the Sperner property. Layers 2 and 3 each have their key ingredient, the adjacent-level order matching and the sl₂ bijectivity theorem, but neither Stanley's nor Proctor's criterion is proved. Nothing on Young's lattice or Sylvester's theorem has started.

### Named results

- **The bijectivity theorem for sl₂** — if `H, E, F` satisfy the sl₂ relations, then `E^k` maps the `(−k)`-eigenspace of `H` bijectively onto the `k`-eigenspace, with no appeal to complete reducibility ([`TauCeti.Sl2.bijOn_e_pow_eigenspace_neg`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Lefschetz.html#TauCeti.Sl2.bijOn_e_pow_eigenspace_neg); for `F^k` in the other direction, [`TauCeti.Sl2.bijOn_f_pow_eigenspace`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Lefschetz.html#TauCeti.Sl2.bijOn_f_pow_eigenspace)).
- **The Sperner property of Peck orders** — in a Peck order of total rank `R`, no antichain is larger than the middle level `R/2` ([`TauCeti.IsPeck.card_le_of_isAntichain`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Basic.html#TauCeti.IsPeck.card_le_of_isAntichain)), and the middle level is a largest level ([`TauCeti.IsPeck.card_filter_grade_eq_le_card_filter_grade_eq_half`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Basic.html#TauCeti.IsPeck.card_filter_grade_eq_le_card_filter_grade_eq_half)).
- **Symmetric chain decompositions give Peck orders** — a finite graded order with a symmetric chain decomposition of total rank `R` is Peck. This connects the roadmap to the combinatorial results of its sibling on symmetric chain decompositions ([`Finpartition.IsSymmetricChainDecomposition.isPeck`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Basic.html#Finpartition.IsSymmetricChainDecomposition.isPeck)).
- **Order matchings from injective raising operators** — if an order-raising operator is injective on level `i`, then each element of level `i` can be matched to a distinct element covering it. This is the injective, adjacent-level case of 2.1 ([`LinearMap.exists_embedding_grade_add_one_of_injective`](https://taucetiproject.org/docs/TauCeti/Order/Grade/AdjacentMatching.html#LinearMap.exists_embedding_grade_add_one_of_injective)).

### Notable definitions and infrastructure

- **Distinct representatives for linearly independent supports.** A linearly independent family of finitely supported vectors has a system of distinct representatives for its supports. This Hall-type fact turns linear-algebraic injectivity into combinatorial matchings, and the surjective and several-level cases of 2.1 should need it too ([`LinearIndependent.exists_injective_mem_support`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hall/SupportMatching.html#LinearIndependent.exists_injective_mem_support)).
- **Grading of finite products.** A finite product of naturally graded orders is graded by the sum of its coordinate grades ([`Pi.gradeOrder`](https://taucetiproject.org/docs/TauCeti/Order/Grade.html#Pi.gradeOrder)). The binary `α × β` instance that 3.4 asks for is not established here.
- **Finitely many nonzero eigenspaces.** Along an injective family of scalars, all but finitely many eigenspaces of an endomorphism vanish. This provides the downward induction on weight in the sl₂ argument ([`Module.End.eventually_cofinite_eigenspace_eq_bot`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Finite.html#Module.End.eventually_cofinite_eigenspace_eq_bot)).

### Roadmap coverage

**Layer 1 is done.** The Peck predicate exists, and both its Sperner consequence (1.2) and the bound of every level by the middle one are proved.

**Layers 2 and 3 are partial.** Layer 2 has only the injective, adjacent-level case of 2.1. Stanley's criterion (2.2) is not proved. Layer 3 has the bijectivity theorem (3.2). The operator `H_R`, Proctor structures as sl₂-triples (3.1), Proctor's criterion (3.3), products (3.4) and chains (3.5) have not landed.

**Layer 4 is untouched**: Young's lattice, its rank-generating function, its sl₂ structure and Sylvester's theorem.

## The frontier

- **Disjoint saturated chains (2.1)** — the surjective adjacent-level matching, and `Nᵢ` (or `N_j`) disjoint saturated chains when `U^{j−i}` is injective (or surjective) across several levels. The roadmap's route is Cauchy–Binet on minors. The matching from linearly independent supports is the likely tool.
- **Stanley's criterion (2.2)** — needs all of 2.1. It must derive rank symmetry, rank unimodality and the strongly Sperner bound from the bijections `U^{R−2i} : V_i → V_{R−i}`.
- **Proctor structures are sl₂-triples (3.1)** — define `H_R` and the order-raising and order-lowering predicates, then check the three commutation relations. This needs nothing earlier and, combined with the bijectivity theorem and 2.2, gives Proctor's criterion (3.3).
- **Chains and products (3.5, 3.4)** — the explicit Proctor structure on `Fin (t + 1)`, the grading on `α × β`, and the tensor-sum construction. Both depend on 3.3.
- **Young's lattice `L(m, n)` (4.1–4.2)** — the type, its grading and cover description, and the identification of its rank numbers with Gaussian coefficients. This has no prerequisite in this roadmap and could start now. It draws on the Gaussian polynomial of *Arithmetic statistics, Part IV*.
