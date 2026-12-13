<!--tauceti-status:v1 {"roadmap":"GrossZagierAndArithmeticHeights","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0a","remaining":"the cyclic CM pair and its X₀(N) point (0a.2), optimal embeddings (0a.3), quaternionic CM points (0a.4), level triples (0a.5)","state":"partial"},{"id":"Layer 0","remaining":"§0.1 field bookkeeping, centre shift §0.3, conventions §§0.5–0.8, rescaling §0.10, relative fields §0.11, CM actions §0.12","state":"partial"},{"id":"Layer 1","remaining":"§§1.1–1.4; §1.5 for abelian varieties with number-field coefficients (elliptic case done)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"f1ecd8eee3c1969bb4104d053ec8baa040ef498c2cdafc7d4f21590b9953ce95","roadmap":"GrossZagierAndArithmeticHeights","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: GrossZagierAndArithmeticHeights

This file documents the status of the GrossZagierAndArithmeticHeights roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's opening layers are partial. Layer 0 has four of its twelve normalizations. Layer 1 has rational Galois descent for elliptic curves but not for abelian varieties. Layer 0a has its ring-class tower comparisons and the ideal-theoretic part of the Heegner condition. Nothing found in the tree realises the summit results of Layers 2–9, and their state is unassessed.

### Named results

- **Rational Galois descent for elliptic curves**: over a finite Galois extension L/K, base change identifies ℚ ⊗ E(K) with the Gal(L/K)-invariants of ℚ ⊗ E(L), and the normalised average is its inverse ([`baseChangeRatEquivInvariants`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/RationalDescent.html#WeierstrassCurve.Affine.Point.baseChangeRatEquivInvariants)). This is §1.5 in the elliptic case.
- **Uniqueness of the rational canonical height**: exactly one ℚ-quadratic form on ℚ ⊗ E(K) restricts to the x-height along P ↦ 1 ⊗ P ([`canonicalHeightRat_exists_unique`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.canonicalHeightRat_exists_unique)). It is positive definite only under a Northcott finiteness hypothesis.
- **The regulator in the (O) normalization**: the Gram determinant of the half polar form of h_(O) is 2^(−r) times the regulator ([`abs_det_neronTatePairingOModTorsion_gram_eq_pow_mul_regulator`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/Regulator/Normalization.html#WeierstrassCurve.Affine.abs_det_neronTatePairingOModTorsion_gram_eq_pow_mul_regulator)).
- **Height of a Galois average**: the average of a Galois orbit has the height of its trace divided by [L : K]² ([`canonicalHeightRat_average`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/GaloisAverage.html#WeierstrassCurve.Affine.canonicalHeightRat_average)).
- **The Heegner condition for level ideals**: the quadratic order of discriminant D has an ideal with residue ring ℤ/N exactly when D is a square modulo 4N ([`exists_nonempty_quotient_ringEquiv_zmod_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/CyclicQuotient.html#TauCeti.QuadraticOrder.exists_nonempty_quotient_ringEquiv_zmod_iff)). Such ideals are [in bijection with the roots of the defining quadratic modulo N](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/CyclicQuotient.html#QuadraticAlgebra.zmodRootEquivIdeal).

### Notable definitions and infrastructure

- **The rational Mordell–Weil height** [`canonicalHeightRat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.canonicalHeightRat) is defined on the space where Heegner-point combinations will live. It rests on a general [scalar extension of quadratic maps](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/LiftBaseChange.html#QuadraticMap.liftBaseChange).
- **The Galois action on points.** The [Galois representation on E(L)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Basic.html#WeierstrassCurve.Affine.Point.galoisRepresentation) and the [normalised average](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Trace.html#WeierstrassCurve.Affine.Point.average) of an orbit are what the character-weighted Heegner sums P⁰_χ of later layers need.
- **The ring-class tower.** For orders O ⊆ O′, [restriction between ring class fields is extension of Picard classes](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Tower.html#TauCeti.ClassFieldTheory.restrictNormalHom_ringClassArtinEquiv), and the [relative Galois group is the kernel of that extension](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Tower.html#TauCeti.ClassFieldTheory.kerMapPicArtinEquiv). These come from the class-field-theory supplier.

### Roadmap coverage

**Layer 0a is partial.** 0a.1 is realised in the tree: [the inclusion of ring class fields](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Field.html#TauCeti.ClassFieldTheory.ringClassField_le_ringClassField), the restriction formula, the relative Galois group and [surjectivity of extension of Picard classes](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Overorder.html#TauCeti.GlobalNumberFields.NumberFieldOrder.mapPic_ofLE_surjective). Its compatibility of restriction with complex conjugation was not found stated as such. Of 0a.2 only the condition on the level ideal is done. The cyclic CM pair and its X₀(N) point, the optimal embeddings of 0a.3, the quaternionic CM points of 0a.4 and the level triples of 0a.5 are not in the tree.

**Layer 0 is partial.** §§0.2, 0.4 and 0.9 are done; for 0.4 see [the unit index of a quadratic field](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Units.html#TauCeti.NumberField.Units.halfTorsionOrder_eq_of_finrank_eq_two). §0.1 is done apart from its relative-versus-absolute field bookkeeping. §0.3, §§0.5–0.8, §0.10, §0.11 and §0.12 are open.

**Layer 1 is partial.** §1.5 holds for elliptic curves. Its abelian-variety form, with number-field coefficients, is open. So are §§1.1–1.4.

**Layers 2–9 are unassessed.** Searches for their signature results (a Gross–Zagier formula, Waldspurger's formula, Saito–Tunnell, the Manin constant, Faltings–Hriljac) find nothing. Their many subsidiary targets were not checked one by one.

## The frontier

- **§1.5 for abelian varieties**: prove A(K) ⊗ ℚ ≅ (A(H) ⊗ ℚ)^G and its extension to ⊗_M L for a number field M in End⁰(A). The elliptic proof is the template. It needs the abelian-variety point interfaces and Mordell–Weil over H (HeightsRationalPointsAndObstructions §1.7), whose state is not established here.
- **The Heegner cyclic pair (§0a.2)**: build the isogeny ℂ/b → ℂ/𝔫⁻¹b, its cyclic kernel and its coarse H_c-point on X₀(N). The ideal side is done. The CM curves and moduli interfaces it needs (ImaginaryQuadraticClassNumber H3.1, ModularCurves) were not checked here. The optimal-embedding dictionary of §0a.3 follows it.
- **The motivic and unitary centres (§0.3)**: prove λ′(1) = √N·L′(1)/π at a central zero. It needs only Γ_ℂ and differentiation.
- **Rescaling identities (§0.10)**: the regulator part, a^r for a rank-r pairing scaled by a, is Gram-determinant linear algebra. The period and toric parts wait on §0.7's measure comparison.
- **Field bookkeeping for heights (§0.1 remainder, §0.11)**: compare relative and absolute heights across extensions. This needs a comparison of compatible places from HeightsRationalPointsAndObstructions.
