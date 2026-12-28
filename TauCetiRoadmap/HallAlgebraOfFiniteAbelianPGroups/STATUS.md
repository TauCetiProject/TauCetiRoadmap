<!--tauceti-status:v1 {"roadmap":"HallAlgebraOfFiniteAbelianPGroups","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"associativity of Hall numbers (hallCoeff_assoc), by counting chains of subgroups of prescribed types","state":"partial"},{"id":"Layer 2","remaining":"the count of subgroups of type ν in A_λ and the vertical-strip formula for G^λ_{μ(1^m)}(p)","state":"untouched"},{"id":"Layer 3","remaining":"the Hall product, unitriangularity of column products, and Steinitz's theorem","state":"untouched"},{"id":"Layer 4","remaining":"existence and uniqueness of Hall polynomials","state":"untouched"}],"readme_sha":"4a12e29f82cc3bf8267deae8b71ebea976a9f1943c2c87b0f4737d6552e80274","roadmap":"HallAlgebraOfFiniteAbelianPGroups","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: HallAlgebraOfFiniteAbelianPGroups

This file documents the status of the HallAlgebraOfFiniteAbelianPGroups roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Hall numbers are defined and their symmetry is proved for every finite abelian group, which is half of Layer 1. Associativity, the rest of Layer 1, is open. The explicit counts (Layer 2), the Hall product and Steinitz's theorem (Layer 3) and Hall polynomials (Layer 4) have not begun.

### Named results

**Symmetry of Hall numbers.** In a finite abelian group G, the number of subgroups H with `G/H ≅ A` and `H ≅ B` equals the number with `G/H ≅ B` and `H ≅ A`. This is [`hallNumber_comm`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/HallNumber.html#TauCeti.hallNumber_comm), and its specialisation to partition classes is `G^λ_{μν}(p) = G^λ_{νμ}(p)` ([`hallCoeff_comm`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/HallNumber.html#TauCeti.hallCoeff_comm)).

**Duality of subgroups and quotients.** For a finite abelian group G and a subgroup H, the characters trivial on H form a group isomorphic to G/H, and the character group modulo them is isomorphic to H ([`nonempty_subgroupOrderIsoSubgroupMonoidHom_mulEquiv_quotient`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Duality.html#CommGroup.nonempty_subgroupOrderIsoSubgroupMonoidHom_mulEquiv_quotient), [`nonempty_quotient_subgroupOrderIsoSubgroupMonoidHom_mulEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Duality.html#CommGroup.nonempty_quotient_subgroupOrderIsoSubgroupMonoidHom_mulEquiv)). Together these are the engine of the symmetry proof.

### Notable definitions and infrastructure

- **Hall numbers and Hall coefficients.** [`hallNumber`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/HallNumber.html#TauCeti.hallNumber) counts the subgroups of an arbitrary additive group with a prescribed quotient type and subgroup type. Its value depends only on the isomorphism types of the three groups. [`hallCoeff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/HallNumber.html#TauCeti.hallCoeff) is Macdonald's `G^λ_{μν}(p)` on the standard representatives. Every later layer is stated in terms of these.
- **Classification of finite abelian p-groups.** The classification step that associativity needs is already in the tree: every finite abelian p-group is isomorphic to the representative of exactly one partition class ([`existsUnique_nonempty_addEquiv_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass.html#TauCeti.FinAbPGroupClass.existsUnique_nonempty_addEquiv_toGroup)).
- **Counting embeddings.** The tree also counts the injective homomorphisms from a representative `A_λ` into a finite abelian group ([`natCard_injective_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/AutCount.html#TauCeti.FinAbPGroupClass.natCard_injective_toGroup)), and with it `|Aut A_λ|`. The route for the subgroup count of §2.1 starts from exactly this ratio.

### Roadmap coverage

Layer 1 is partial. Symmetry (§1.1) is done for all finite abelian groups. Associativity of Hall numbers (§1.2, `hallCoeff_assoc`) is not in the tree. Layers 2, 3 and 4 are untouched. A search of the tree index finds no subgroup-of-type count, no count of elementary abelian subgroups with given cotype, no Hall product or column products, no Steinitz map and no Hall polynomial.

## The frontier

- **Associativity of Hall numbers (§1.2).** Both sides of the identity count the chains `K ≤ L ≤ A_λ` of prescribed types. The classification of finite abelian p-groups and isomorphism invariance of Hall numbers are both in place, so what remains is the chain-counting bijection through the correspondence theorem.
- **Subgroups of a given type (§2.1).** The count is `|Inj(A_ν, A_λ)| / |Aut(A_ν)|`. Both factors are already counted, so what remains is the orbit argument and the regrouping of the product into Gaussian binomials read off the conjugate partitions.
- **Elementary abelian subgroups with given cotype (§2.2).** This is the vertical-strip vanishing and the `p⁻¹`-Gaussian product formula. It needs the classification step, and nothing towards it has landed.
- **Unitriangularity of column products and Steinitz's theorem (§§3.1–3.2).** These need both halves of Layer 1, so they wait on associativity.
- **Hall polynomials (§4.1).** These need §§1.2, 2.2 and 3.1.
