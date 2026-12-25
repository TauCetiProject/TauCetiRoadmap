<!--tauceti-status:v1 {"roadmap":"DoubleAffineHeckeAlgebras","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Laurent polynomial representation, Y_i(1)=t^(1-i), braid-quotient equivalence, faithfulness and PBW basis","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"e57cef561ab6b35c131508a1ef0d20a00e353f006619492c805b0c1a7d7ff8b2","roadmap":"DoubleAffineHeckeAlgebras","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: DoubleAffineHeckeAlgebras

This file documents the status of the DoubleAffineHeckeAlgebras roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic side of Layer 1 is in place. The double affine Hecke algebra of GL_N is defined by its cyclic presentation, has a universal property, and contains the normalized Cherednik elements Y_i, which are proved to commute. Nothing that acts on polynomials exists yet: the Laurent polynomial representation, the PBW basis and all of Layers 2 and 3 have not begun.

### Named results

- **Commutativity of the Y-elements** — inside the double affine Hecke algebra, the normalized elements Y_i = t^(i−N) T_i⋯T_(N−1) π⁻¹ T_1⁻¹⋯T_(i−1)⁻¹ commute pairwise ([`CyclicData.Y_commute`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/YElements.html#TauCeti.DoubleAffineHeckeAlgebra.CyclicData.Y_commute)). This is the relation-dependent heart of §1.2. It is deduced from the group-level statement for [any elements satisfying the cyclic braid relations](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/ExtendedAffine.html#TauCeti.CyclicBraidData.commute_Y).
- **The cross relation** — T_i⁻¹ Y_i T_i⁻¹ = t⁻¹ Y_(i+1), with the roadmap's power of t ([`CyclicData.Y_cross`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/YElements.html#TauCeti.DoubleAffineHeckeAlgebra.CyclicData.Y_cross)).
- **Distant commutation** — T_j commutes with Y_i unless j = i or j + 1 = i ([`CyclicData.commute_T_Y`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/YElements.html#TauCeti.DoubleAffineHeckeAlgebra.CyclicData.commute_T_Y)).

### Notable definitions and infrastructure

- **The double affine Hecke algebra of GL(n+1)** ([`DoubleAffineHeckeAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/Basic.html#TauCeti.DoubleAffineHeckeAlgebra)) is built over a commutative ring with units q and t from Laurent coordinates, finite Hecke generators and a rotation π.
- **Its universal property** ([`DoubleAffineHeckeAlgebra.lift`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/Basic.html#TauCeti.DoubleAffineHeckeAlgebra.lift)) extends units satisfying the cyclic relations in any algebra uniquely to an algebra map. It [sends Y-elements to Y-elements](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/YElements.html#TauCeti.DoubleAffineHeckeAlgebra.lift_Y). This is how the polynomial representation and the Layer 3 anti-involution are meant to be built, by checking relations only.
- **The bridge to braid groups** ([`CyclicData.toCyclicBraidData`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/YElements.html#TauCeti.DoubleAffineHeckeAlgebra.CyclicData.toCyclicBraidData)) shows that the units T_i and π satisfy the extended affine braid relations of GL(n+1). Braid-level identities can therefore be proved once and transported into the algebra.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 has the algebra, its presentation and its universal property, but not the equivalence with the extended double affine braid quotient. §1.2 has the normalized Y_i with commutation, the cross relation and distant commutation. It still lacks:
  - the Laurent polynomial representation with π acting by f(x_2,…,x_N,q⁻¹x_1);
  - the evaluation Y_i(1) = t^(1−i);
  - faithfulness and the PBW basis X^λ T_w Y^μ.

  The supplier side has moved forward. The tree index now holds Laurent Demazure–Lusztig operators satisfying the Hecke relations, and a [Laurent representation](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Polynomial.html#TauCeti.TypeAHeckeAlgebra.laurentRepresentation) of the finite type-A Hecke algebra. A search found no q-twisted rotation of Laurent polynomials and no action of the double affine algebra.
- **Layers 2 and 3 are untouched.** Searches of the tree index found no nonsymmetric eigenfunctions E_a or intertwiner recurrences, no symmetrization to Macdonald P-functions, no evaluation duality, no principal evaluation, Pieri rule or Hall norm for Macdonald polynomials, and no alcove-walk expansion. The finite Hecke symmetrizer inputs that §2.2 consumes, `parabolicEigenSum` and its quasi-idempotence, are present.

## The frontier

- **The Laurent polynomial representation**: define the q-twisted rotation on Laurent polynomials in N variables. Check the cyclic relations against the existing Laurent Demazure–Lusztig action, and apply the universal property.
- **Y_i(1) = t^(1−i)**: once the representation exists, compute it from the explicit Y-formula. The README's N=2 example Y_1(1)=1, Y_2(1)=t⁻¹ fixes the normalization.
- **Braid-quotient comparison**: prove that the cyclic presentation agrees with the extended double affine braid quotient. Keep the GL_N central lattice direction, and treat the N=2 relation π²T_1 = T_1π² correctly.
- **Faithfulness and PBW**: prove that the polynomial representation is faithful and that X^λ T_w Y^μ is a basis. Every construction in Layer 2 depends on this.
- **Nonsymmetric eigenfunctions E_a**: the first Layer 2 target. It needs the polynomial representation, the Bruhat-order and source-weight adapters, and the intertwiner recurrences.
