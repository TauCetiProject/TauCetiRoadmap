<!--tauceti-status:v1 {"roadmap":"DoubleAffineHeckeAlgebras","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"normalized Y in the DAHA, Laurent polynomial representation, Y_i(1)=t^(1-i), braid-quotient equivalence, faithfulness and PBW basis","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"e57cef561ab6b35c131508a1ef0d20a00e353f006619492c805b0c1a7d7ff8b2","roadmap":"DoubleAffineHeckeAlgebras","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: DoubleAffineHeckeAlgebras

This file documents the status of the DoubleAffineHeckeAlgebras roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has begun. The double affine Hecke algebra of GL_N is defined by its cyclic presentation and has a universal property, and Cherednik's Y-elements commute in any group satisfying the cyclic extended affine braid relations. The polynomial representation, the PBW basis and everything in Layers 2 and 3 (nonsymmetric eigenfunctions, the comparison with Macdonald P-functions, evaluation duality, product formulas, alcove walks) have not begun.

### Named results

- **Commutativity of Cherednik's elements** — for elements T_i and π of a group satisfying the type-A braid relations and the cyclic rotation relations, the products Y_i = T_i⋯T_(N−1) π⁻¹ T_1⁻¹⋯T_(i−1)⁻¹ commute pairwise ([`CyclicBraidData.commute_Y`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/ExtendedAffine.html#TauCeti.CyclicBraidData.commute_Y)). These are the unnormalized Y's, with no powers of t.
- **The cross relation for Y** — Y_(i+1) = T_i⁻¹ Y_i T_i⁻¹, the group-level form of the roadmap's `Y_cross` before the factor of t ([`CyclicBraidData.Y_succ`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/ExtendedAffine.html#TauCeti.CyclicBraidData.Y_succ)). A companion lemma shows that T_j commutes with Y_i unless j is i or i−1 ([`CyclicBraidData.commute_T_Y`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/ExtendedAffine.html#TauCeti.CyclicBraidData.commute_T_Y)).

### Notable definitions and infrastructure

- **The double affine Hecke algebra of GL(n+1)** ([`DoubleAffineHeckeAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/Basic.html#TauCeti.DoubleAffineHeckeAlgebra)) is built over a commutative ring with units q and t from Laurent coordinates, finite Hecke generators and a rotation. All later constructions will live in this algebra.
- **Its universal property** ([`DoubleAffineHeckeAlgebra.lift`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/Basic.html#TauCeti.DoubleAffineHeckeAlgebra.lift)) says that units in any algebra satisfying the cyclic relations ([`CyclicData`](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/Basic.html#TauCeti.DoubleAffineHeckeAlgebra.CyclicData)) extend uniquely to an algebra map. This is the tool for building the polynomial representation and the anti-involution of Layer 3 by checking relations.
- **The cyclic braid data** ([`CyclicBraidData`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/ExtendedAffine.html#TauCeti.CyclicBraidData)) packages the extended affine braid relations of GL(n+1) in an arbitrary group. The Y-theory is proved once at this level, and a single instance will transport it to the algebra's units.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 has the algebra, its presentation and its universal property. It does not have the equivalence with the extended double affine braid quotient. §1.2 has Y-commutation and the cross relation in the abstract braid setting only. Still missing from §1.2:
  - the t-normalized Y_i inside the algebra;
  - the Laurent polynomial representation with the π-action f(x_2,…,x_N,q⁻¹x_1);
  - Y_i(1) = t^(1−i);
  - faithfulness and the PBW basis X^λ T_w Y^μ.

  The searches turned up Demazure–Lusztig operators on ordinary polynomials but no rotation action on Laurent polynomials.
- **Layers 2 and 3 are untouched.** The tree index has no nonsymmetric eigenfunctions E_a, no symmetrization to Macdonald P-functions, no evaluation duality, no principal specialization or Pieri rule for Macdonald polynomials and no alcove-walk expansion. The symmetrizer inputs that §2.2 consumes from the type-A Hecke algebra are present.

## The frontier

- **Y inside the algebra**: show that the units T_i and π of the double affine Hecke algebra form cyclic braid data, then define the normalized Y_i = t^(i−N)·(Cherednik's element). Commutativity and the cross relation `T_i⁻¹Y_iT_i⁻¹ = t⁻¹Y_(i+1)` then follow from the group-level results.
- **The Laurent polynomial representation**: build the action of the algebra on Laurent polynomials through the universal property, with the Demazure–Lusztig T-action and the q-twisted rotation, and verify Y_i(1) = t^(1−i) and the N=2 examples. Here the roadmap depends on the AffineHeckePolynomialRepresentations Laurent action (its §1.3).
- **Braid-quotient comparison**: prove that the cyclic presentation agrees with the extended double affine braid quotient. Keep the GL_N central lattice direction, and treat the N=2 relation π²T_1 = T_1π² correctly.
- **Faithfulness and PBW**: prove that the polynomial representation is faithful and that X^λ T_w Y^μ is a basis. Every Layer 2 construction depends on this.
- **Nonsymmetric eigenfunctions E_a**: the first Layer 2 target. It needs the polynomial representation, the Bruhat-order and source-weight adapters, and the intertwiner recurrences.
