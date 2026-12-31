<!--tauceti-status:v1 {"roadmap":"HallAlgebraOfFiniteAbelianPGroups","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the closed formula for G^λ_{μ(1^m)}(p) in Gaussian binomials at p⁻¹ (hallCoeff_columnClass); the vertical-strip support is done","state":"partial"},{"id":"Layer 3","remaining":"Steinitz's theorem: the map from ℤ[X_0, X_1, …] to the Hall algebra is bijective and multiplicative (steinitzMap_bijective_mul)","state":"partial"},{"id":"Layer 4","remaining":"existence and uniqueness of Hall polynomials (existsUnique_hallPolynomial), which needs the §2.2 formula","state":"untouched"}],"readme_sha":"4a12e29f82cc3bf8267deae8b71ebea976a9f1943c2c87b0f4737d6552e80274","roadmap":"HallAlgebraOfFiniteAbelianPGroups","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: HallAlgebraOfFiniteAbelianPGroups

This file documents the status of the HallAlgebraOfFiniteAbelianPGroups roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Hall numbers are symmetric and associative. Layers 2 and 3 are each half done: the subgroup count by type, the support of the elementary Hall coefficients, the Hall product and the unitriangularity of column products are proved. The explicit elementary formula, Steinitz's theorem and Hall polynomials (Layer 4) are not.

### Named results

**Symmetry of Hall numbers.** In any finite abelian group, exchanging the subgroup type and the quotient type leaves the count of subgroups unchanged, proved by character duality ([`hallNumber_comm`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallNumber_comm); on partition classes, [`hallCoeff_comm`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallCoeff_comm)).

**Associativity of Hall numbers.** For a prime p, `Σ_β G^β_{μν}(p) G^λ_{βρ}(p) = Σ_γ G^λ_{μγ}(p) G^γ_{νρ}(p)`, because both sides count chains of subgroups of prescribed types ([`hallCoeff_assoc`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallCoeff_assoc)). The group-level form holds for any commutative group with finitely many subgroups ([`finsum_hallNumber_quotient_eq_finsum_hallNumber`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.finsum_hallNumber_quotient_eq_finsum_hallNumber)).

**Subgroups of a given type.** The group of type λ has `Π_i p^{(λ'_i − ν'_i) ν'_{i+1}} [λ'_i − ν'_{i+1}; ν'_i − ν'_{i+1}]_p` subgroups of type ν, and it has one exactly when ν ⊆ λ ([`natCard_addSubgroup_addEquiv_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/TypeCount.html#TauCeti.FinAbPGroupClass.natCard_addSubgroup_addEquiv_toGroup), [`natCard_addSubgroup_addEquiv_toGroup_pos_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/TypeCount.html#TauCeti.FinAbPGroupClass.natCard_addSubgroup_addEquiv_toGroup_pos_iff)).

**Support of the elementary Hall coefficients.** `G^λ_{μ(1^m)}(p)` is nonzero exactly when λ/μ is a vertical strip of m cells ([`hallCoeff_columnClass_pos_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Column.html#TauCeti.hallCoeff_columnClass_pos_iff)).

**Unitriangularity of column products.** The ordered product of the elementary classes `u_{(1^{λ'_j})}` along the columns of λ is `u_λ` with coefficient 1, plus classes of size `|λ|` dominated by λ ([`elementaryProduct_unitriangular`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Algebra.html#TauCeti.elementaryProduct_unitriangular)). This is the triangularity that Steinitz's theorem rests on.

### Notable definitions and infrastructure

- **Hall numbers and Hall coefficients.** [`hallNumber`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallNumber) counts the subgroups of any additive group with prescribed quotient and subgroup types. [`hallCoeff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallCoeff) is Macdonald's `G^λ_{μν}(p)` on the standard representatives. Correspondence theorems for the Hall numbers of a subgroup and of a quotient make the chain-counting arguments possible.
- **The Hall product.** [`hallMul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Algebra.html#TauCeti.hallMul) is the ℤ-bilinear product on finitely supported functions of classes, proved commutative ([`hallMul_comm`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Algebra.html#TauCeti.hallMul_comm)) and associative ([`hallMul_assoc`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Algebra.html#TauCeti.hallMul_assoc)), with the trivial class as a unit. These are lemmas about the bilinear map; no ring structure on the Hall algebra was found in the tree.
- **The cotype criterion.** The type of the quotient by a subgroup R is read off the indices of the intersections of R with `p^j G` ([`nonempty_quotient_addEquiv_toGroup_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass/Quotient.html#TauCeti.FinAbPGroupClass.nonempty_quotient_addEquiv_toGroup_iff)). This is the first step of the route to the §2.2 formula.

### Roadmap coverage

Layer 1 is done: symmetry (§1.1) and associativity (§1.2). Layer 2 is partial. The count of subgroups of a given type (§2.1) is done. For §2.2 the vertical-strip vanishing is done, but the closed formula `p^{n(λ)−n(μ)−n((1^m))} Π_j [λ'_j − λ'_{j+1}; λ'_j − μ'_j]_{p⁻¹}` (`hallCoeff_columnClass`) is not in the tree. Layer 3 is partial: the Hall product and its unitriangularity (§3.1) are done, but Steinitz's theorem (§3.2) is not. A search for `steinitzMap` and `steinitzMap_bijective_mul`, and for any Steinitz statement about Hall algebras, found nothing. Layer 4 is untouched: no Hall polynomial (`existsUnique_hallPolynomial`) is in the tree.

## The frontier

- **The elementary Hall coefficient formula (§2.2).** The support and the cotype criterion are in place. What remains is to count the subspaces of the socle with prescribed intersections with the flag `K ∩ p^i A_λ`, projection by projection, and then to rewrite the Gaussian binomials at `p⁻¹`.
- **Steinitz's theorem (§3.2).** Commutativity, associativity, the unit and unitriangularity are all proved. What remains is to define the map from the polynomial ring in the variables `X_r`, show that it is multiplicative, and show that it is bijective degree by degree from the unitriangular matrix.
- **Hall polynomials (§4.1).** §§1.2 and 3.1 are in place, so this waits only on the §2.2 formula, through the polynomiality of `G^β_{μ(1^r)}(p)`.
