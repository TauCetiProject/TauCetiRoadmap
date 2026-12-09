<!--tauceti-status:v1 {"roadmap":"ReductiveGroupsPartIII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Chevalley restriction isomorphism, character separation of semisimple classes, finiteness for general reductive groups, the orthogonal outer quotient","state":"partial"},{"id":"Layer 1","remaining":"conjugacy quotients of inner forms, Weil-restriction and central-product injections","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Serre condition, Weil points, neatness, Weil points from the Serre condition, density of neat Weil points","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6610a52a8a1f2fed510914190b1216bb677a75648c3b6cfa224e2d538e2d13c4","roadmap":"ReductiveGroupsPartIII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ReductiveGroupsPartIII

This file documents the status of the ReductiveGroupsPartIII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. The general-statement parts of Layer 1's arithmetic descent (§§1.1–1.3) are proved. Layer 0 has the algebra of class functions and comodule characters, but not the Chevalley restriction isomorphism or character separation. Layer 3 has ℓ-units, ℓ-Weil numbers and the rigidity lemma, but not the Serre condition or Weil points. Layers 2, 4 and 5 have not begun.

### Named results

- **Rational descent from ℓ-adic embeddings** — a number field that embeds in `ℚ_ℓ` for all but finitely many primes ℓ is ℚ ([`finrank_eq_one_of_embeddings_padic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PadicEmbedding.html#TauCeti.finrank_eq_one_of_embeddings_padic)). It comes with a [pointwise form](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PadicEmbedding.html#AlgHom.exists_ofId_comp_eq_of_padic): an algebraic point that is `ℚ_ℓ`-rational for almost all ℓ is rational.
- **Jordan's covering lemma** — the conjugates of a finite-index subgroup cover the group only if the subgroup is everything ([`Subgroup.conjugatesOfSet_eq_univ_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/ConjugatesOfSet.html#Subgroup.conjugatesOfSet_eq_univ_iff)). This is the group theory behind the descent above.
- **Rigidity under finitely many morphisms** — take a reduced irreducible scheme mapping to a separated one, and a morphism that agrees with one of finitely many given morphisms at each point of a dense family. Then it equals one of them ([`exists_mem_eq_of_dense_iUnion_range_of_isSeparated'`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Separated.html#AlgebraicGeometry.exists_mem_eq_of_dense_iUnion_range_of_isSeparated')). This is §3.8.
- **Weyl invariants of the diagonal torus of `GL_N`** — over a domain they are exactly the symmetric Laurent polynomials ([`mem_weylInvariants_diagonalTorusCoordinateMap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/DiagonalTorus/WeylGroup.html#TauCeti.GeneralLinear.mem_weylInvariants_diagonalTorusCoordinateMap_iff)). This is the `GL_N` target of Chevalley restriction.
- **Characters are class functions** — the character of a finite free comodule, and every coefficient of its characteristic polynomial, is a regular class function ([`character_mem_classFunctions`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Hopf/ClassFunction/Character.html#TauCeti.Comodule.character_mem_classFunctions)). This is the easy half of §0.5.

### Notable definitions and infrastructure

- **Regular class functions** ([`classFunctions`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Hopf/ClassFunction/Basic.html#TauCeti.HopfAlgebra.classFunctions)) — the coordinate ring of the conjugacy quotient, defined as an equalizer. It has the full §0.1 interface: invariance under conjugation of points, functoriality, the commutative case and [flat base change](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Hopf/ClassFunction/BaseChange.html#TauCeti.HopfAlgebra.classFunctionsBaseChangeEquiv). The [Chevalley restriction map](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Hopf/ClassFunction/Restriction.html#BialgHom.classFunctionsRestrict) into Weyl-invariant functions on a closed diagonalizable subgroup is built on it.
- **ℓ-units** ([`IsPrimeUnit`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PrimeUnit.html#TauCeti.HopfAlgebra.IsPrimeUnit)) — rational points whose powers are relatively compact at every prime v ≠ ℓ. They are stable under morphisms, conjugation and powers, and are reflected by closed immersions; on `G_m` they are exactly ±ℓⁿ.
- **ℓ-Weil numbers** ([`IsPrimeWeilNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Prime.html#TauCeti.IsPrimeWeilNumber)) — they form a group with additive weights. The class is closed under Galois conjugation, and in a number field the unit condition is an S-unit condition. These are the eigenvalue conditions that ℓ-Weil points will need.

### Roadmap coverage

**Layer 0 is partial.** §0.1 is done. For §0.3, only the restriction map and the `GL_N` invariants exist. For §0.5, characters exist but do not yet separate classes. §0.6 is proved only for `GL_m` inside `GL_n`, for closed split tori, and through a torus with injective restriction. §0.7 is untouched.

**Layer 1 is partial.** §§1.1–1.3 are done in general. §1.3's application to conjugacy quotients waits on §0.6, and §§1.4–1.6 (inner forms, the Weil-restriction and central-product injections) are untouched.

**Layer 3 is partial.** §§3.2, 3.3 and 3.8 have landed. §3.2's criterion for tori, by valuations of character values, is not established here. §§3.1 and 3.4–3.7 are untouched.

**Layers 2, 4 and 5 are untouched.**

## The frontier

- **Chevalley restriction isomorphism (§0.3)** — the map from class functions to Weyl invariants exists. What remains is injectivity, using density of semisimple elements, and surjectivity, from the characters of simple representations. Surjectivity needs ReductiveGroups Layer 10B and SchemeKTheoryOperations §6.3.1.
- **Finiteness of the quotient map (§0.6)** — extend the `GL_n` and split-torus cases to a closed immersion of a general connected reductive group, by passing to a maximal torus over an algebraic closure and descending. This also completes §1.3's application to Frobenius quotient points.
- **Characters separate semisimple classes (§0.5)** — the converse direction remains. It follows once §0.3 shows the characters span the class functions.
- **Serre tori and ℓ-Weil points (§§3.1, 3.4, 3.6)** — define the Serre condition and Weil points, and prove that Weil points and ℓ-units agree on Serre tori. With ℓ-units and ℓ-Weil numbers in place, independence of the representation needs AdelicAlgebraicGroups §4.3.
- **Inner forms and quotient injections (§§1.4–1.6)** — none of this has started. It needs inner twists and Galois descent from EndoscopicTransferAndUnitaryTraceComparison §1.6.
