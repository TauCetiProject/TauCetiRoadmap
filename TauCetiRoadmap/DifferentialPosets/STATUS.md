<!--tauceti-status:v1 {"roadmap":"DifferentialPosets","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"rank levels and their finiteness, Hasse-walk counts from the bottom, and the two chain-count identities","state":"untouched"},{"id":"Layer 3","remaining":"monotonicity of rank sizes and the characteristic polynomial of two consecutive levels","state":"untouched"},{"id":"Layer 4","remaining":"products are differential, Young's lattice is 1-differential, and chains in it are counted by standard tableaux","state":"untouched"}],"readme_sha":"3cb07f73af87dd47d2c7acdf8e32ad18381e462aaa61c1198c2e5089249ec826","roadmap":"DifferentialPosets","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: DifferentialPosets

This file documents the status of the DifferentialPosets roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the definition, the uniqueness of common covers and Stanley's characterization by the commutation relation `DU − UD = r·I`. Layers 2 to 4 (rank levels, chain and walk counts, the two-level spectrum, products and Young's lattice) have not begun.

### Named results

- **Stanley's characterization of differential posets**: a graded poset with a least element and finite principal down-sets is `r`-differential if and only if the up and down operators on integer-valued functions satisfy `DU − UD = r·I`. Both directions are proved, and the converse recovers the cover-count axioms from the identity ([`isDifferential_iff_downOp_upOp_sub`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Operator.html#TauCeti.isDifferential_iff_downOp_upOp_sub)). The forward half is also stated separately as [`IsDifferential.downOp_upOp`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Operator.html#TauCeti.IsDifferential.downOp_upOp).
- **Uniqueness of common covers**: two distinct elements of a differential poset have at most one common lower cover ([`encard_commonLowerCovers_le_one`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Basic.html#TauCeti.IsDifferential.encard_commonLowerCovers_le_one)) and at most one common upper cover ([`encard_commonUpperCovers_le_one`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Basic.html#TauCeti.IsDifferential.encard_commonUpperCovers_le_one)).

### Notable definitions and infrastructure

- **Differential posets**: [`IsDifferential`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Basic.html#TauCeti.IsDifferential) states axioms (D1)–(D3) with `Set.encard` counts. Finiteness of the cover sets and natural-number forms of the cover counts are derived from it, so later layers can count with `ncard`.
- **The up and down operators**: [`upOp`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Operator.html#TauCeti.upOp) and [`downOp`](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Operator.html#TauCeti.downOp) act on all functions `P → ℤ` as finsums over covers. They come with linearity under finiteness of covers, values on basis vectors and at the bottom, order-dual symmetry, and the expansions of `DU` and `UD` through common covers. This is the operator calculus that the walk and chain counts of Layer 2 are meant to run on.

### Roadmap coverage

Layer 1 is done: both of its milestones, 1.1 and 1.2, are in the tree. Layers 2, 3 and 4 are untouched. The tree index has no rank levels, bottom chains, chain counts, Hasse-walk counts or two-level adjacency matrix. It has no product theorem for differential posets, and no proof that Young's lattice is `1`-differential.

## The frontier

- **Rank levels (2.1)**: define bottom chains and the levels `P_n`, and prove that each level is finite and that each element lies in exactly one level. Every later counting statement depends on this.
- **Hasse walks from the bottom (2.2)**: prove the normal-ordering identity `D Uᵏ δ_⊥ = r k Uᵏ⁻¹ δ_⊥` from the commutation relation, then the coefficient recursion giving `C(n + 2j, n) (2j − 1)!! rʲ e(t)` walks. This needs 2.1.
- **Products and Young's lattice (4.1, 4.2)**: these depend only on the definition, so they can proceed in parallel with Layer 2. Products of `r`- and `s`-differential posets are `(r + s)`-differential, and `YoungDiagram` is `1`-differential, using Tau Ceti's addable cells and corners.
- **The chain identities (2.3, 2.4)**: `∑ e(t)² = rⁿ n!` and the involution-type count of `∑ e(t)`. Both need 2.1 and the normal ordering of 2.2.
- **Rank growth and the two-level spectrum (Layer 3)**: injectivity of `U` between consecutive levels, then the characteristic polynomial of the two-level adjacency matrix through an explicit eigenbasis. This needs Layers 1 and 2.
