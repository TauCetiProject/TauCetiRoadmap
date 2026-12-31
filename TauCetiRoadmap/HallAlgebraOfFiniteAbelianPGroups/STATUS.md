<!--tauceti-status:v1 {"roadmap":"HallAlgebraOfFiniteAbelianPGroups","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"4a12e29f82cc3bf8267deae8b71ebea976a9f1943c2c87b0f4737d6552e80274","roadmap":"HallAlgebraOfFiniteAbelianPGroups","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: HallAlgebraOfFiniteAbelianPGroups

This file documents the status of the HallAlgebraOfFiniteAbelianPGroups roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved. Hall numbers are symmetric and associative, and both explicit counts are in place. The Hall algebra is a commutative graded ring, which Steinitz's theorem identifies with the polynomial ring over ℤ in the elementary classes. Hall polynomials exist and are unique.

### Named results

**Steinitz's theorem.** For a prime p, sending X_r to the class `u_{(1^{r+1})}` of the elementary abelian group of rank r + 1 gives a bijective, multiplicative map from ℤ[X_0, X_1, …] to the Hall algebra ([`steinitzMap_bijective_mul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Steinitz.html#TauCeti.steinitzMap_bijective_mul)). It is also stated as a ring isomorphism that respects the grading when X_r has weight r + 1 ([`mvPolynomialEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Steinitz.html#TauCeti.PGroupHallAlgebra.mvPolynomialEquiv)).

**Existence and uniqueness of Hall polynomials.** For all classes λ, μ, ν there is exactly one integer polynomial whose value at every prime p is `G^λ_{μν}(p)` ([`existsUnique_hallPolynomial`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Polynomial.html#TauCeti.existsUnique_hallPolynomial)). The resulting polynomials are symmetric and associative.

**Hall numbers with elementary abelian subgroup type.** `G^λ_{μ(1^m)}(p)` is nonzero exactly when λ/μ is a vertical strip of m cells. In that case it equals `p^{n(λ)−n(μ)−m(m−1)/2}` times a product of Gaussian binomials at p⁻¹ ([`hallCoeff_columnClass`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Column.html#TauCeti.hallCoeff_columnClass)).

**Symmetry and associativity of Hall numbers.** Exchanging subgroup type and quotient type does not change the count in any finite abelian group, a fact proved by character duality ([`hallNumber_comm`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallNumber_comm)). The Hall numbers satisfy the associativity identity because both sides count chains of subgroups ([`hallCoeff_assoc`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Number.html#TauCeti.hallCoeff_assoc)).

**Subgroups of a given type.** The group of type λ has `Π_i p^{(λ'_i − ν'_i) ν'_{i+1}} [λ'_i − ν'_{i+1}; ν'_i − ν'_{i+1}]_p` subgroups of type ν, and it has one exactly when ν ⊆ λ ([`natCard_addSubgroup_addEquiv_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/TypeCount.html#TauCeti.FinAbPGroupClass.natCard_addSubgroup_addEquiv_toGroup)).

### Notable definitions and infrastructure

- **The Hall algebra as a ring.** [`PGroupHallAlgebra`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Ring.html#TauCeti.PGroupHallAlgebra) is the free abelian group on the classes. It carries a commutative ring structure whose structure constants are the Hall numbers, and it is graded by size. Its degree-n part is free both on the classes `u_λ` and on the column products `e_λ`. This turns Steinitz's theorem into a statement about rings, from which the Hall algebra is a unique factorization domain.
- **Unitriangularity and its inversion.** The column product `e_λ` is `u_λ` plus classes of the same size dominated by λ ([`elementaryProduct_unitriangular`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/Hall/Algebra.html#TauCeti.elementaryProduct_unitriangular)). A general lemma says that a unitriangular map between free modules is bijective ([`bijective_of_isUnit_of_lt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Finsupp/Unitriangular.html#Finsupp.bijective_of_isUnit_of_lt)). Together they give the bijectivity in Steinitz's theorem and the polynomial inverse used for Hall polynomials.
- **Counting subspaces against a flag.** Over a finite field there is a count of the subspaces with prescribed intersections with a descending chain ([`natCard_submodule_finrank_inf_flag`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/Flag/InfCard.html#TauCeti.natCard_submodule_finrank_inf_flag)). Applied to the socle flag of the group of type λ, it gives the elementary Hall formula.

### Roadmap coverage

All four layers are done. Layer 1 has symmetry (§1.1) and associativity (§1.2). Layer 2 has the count of subgroups of a given type (§2.1) and the vertical-strip support and closed formula for `G^λ_{μ(1^m)}(p)` (§2.2). Layer 3 has the Hall product with unitriangular column products (§3.1) and Steinitz's theorem (§3.2). Layer 4 has the existence and uniqueness of Hall polynomials (§4.1). The README's checks and examples are formalized as theorems, among them the degree-2 and degree-3 Steinitz matrices, `u_{(1)} u_{(2)} = u_{(3)} + p u_{(2,1)}` and `g^{(2,2)}_{(2)(2)} = X² + X`.

## The frontier

- **No in-scope milestone remains.** Every Lean target the README names is in the tree.
- **Beyond the roadmap's scope.** The README sets aside several natural continuations as "not treated here". One is the isomorphism of the Hall algebra with symmetric functions, sending `u_λ` to a multiple of a Hall–Littlewood polynomial. Hall–Littlewood polynomials already exist in the tree ([`hallLittlewood`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/HallLittlewood.html#TauCeti.hallLittlewood)), under another roadmap's ownership. Another is the degree and leading coefficient of Hall polynomials in terms of Littlewood–Richardson coefficients. A search of the tree for Hall-polynomial results found nothing on degrees.
