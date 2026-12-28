<!--tauceti-status:v1 {"roadmap":"GrossZagierAndArithmeticHeights","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0a","remaining":"§0a.2 coarse X₀(N) point with its Artin and conjugation laws; §0a.1 conjugation square; §0a.3 optimal embeddings; §§0a.4–0a.5","state":"partial"},{"id":"Layer 0","remaining":"§0.1 relative/absolute field bookkeeping, §0.3 centre shift, §§0.5–0.8 conventions, §0.10 rescaling, §0.11 relative fields, §0.12 CM actions","state":"partial"},{"id":"Layer 1","remaining":"§§1.1–1.4; §1.5 for abelian varieties with number-field coefficients (elliptic case done)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"80deabe8300ec1a082a9dabaa5f2f75a52c309af29f28e675753169ee72b387d","roadmap":"GrossZagierAndArithmeticHeights","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: GrossZagierAndArithmeticHeights

This file documents the status of the GrossZagierAndArithmeticHeights roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening layers have begun, and each is partial. Layer 0a now has the Heegner cyclic pair as an algebraic isogeny, with its kernel, degree, isomorphism classes and stabiliser, but not yet as a point of X₀(N). Layer 0 has four of its twelve normalisations, and Layer 1 has rational Galois descent for elliptic curves only. The summit results of Layers 2–9 are not in the tree, and those layers are unassessed.

### Named results

- **Rational Galois descent for elliptic curves**: over a finite Galois extension L/K, base change identifies ℚ ⊗ E(K) with the Gal(L/K)-invariants of ℚ ⊗ E(L), and the normalised average is its inverse ([`baseChangeRatEquivInvariants`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/RationalDescent.html#WeierstrassCurve.Affine.Point.baseChangeRatEquivInvariants)). This is §1.5 in the elliptic case.
- **Uniqueness of the rational canonical height**: exactly one ℚ-quadratic form on ℚ ⊗ E(K) restricts to the x-height along P ↦ 1 ⊗ P ([`canonicalHeightRat_exists_unique`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.canonicalHeightRat_exists_unique)). It is positive definite only under a Northcott finiteness hypothesis.
- **The Heegner cyclic pair**: for ideals 𝔫J ⊆ J of a quadratic order O, the induced isogeny of Weierstrass curves realises ℂ/𝔫J → ℂ/J, and it is a Γ₀(N) structure exactly when O/𝔫 ≅ ℤ/N ([`isAddCyclic_ker_idealIsogeny_and_degree_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Pair.html#TauCeti.GlobalNumberFields.NumberFieldOrder.isAddCyclic_ker_idealIsogeny_and_degree_eq_iff)). On complex points, [a generator of exact order N spans its kernel](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Isogeny.html#TauCeti.GlobalNumberFields.NumberFieldOrder.exists_idealPointHom_ker_eq_zmultiples).
- **Classification of Heegner pairs**: two invertible pairs are isomorphic exactly when their source ideal classes and oriented level ideals agree, so the two primes over a split prime give distinct pairs ([`exists_idealIsogeny_iso_iff_of_isUnit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Pair.html#TauCeti.GlobalNumberFields.NumberFieldOrder.exists_idealIsogeny_iso_iff_of_isUnit)).
- **The stabiliser of a Heegner pair**: its automorphism group is O× ([`unitsEquivUnitsArrowEnd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Pair.html#TauCeti.GlobalNumberFields.NumberFieldOrder.unitsEquivUnitsArrowEnd)), and modulo ±1 it [has order #O×/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Pair.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_units_arrowEnd_quotient_zpowers_neg_one), which is the unit index of the Gross–Zagier constant.

### Notable definitions and infrastructure

- **The rational Mordell–Weil height** [`canonicalHeightRat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.canonicalHeightRat) is defined on the space where combinations of Heegner points will live. With the [normalised orbit average](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Trace.html#WeierstrassCurve.Affine.Point.average), it is what the character-weighted Heegner sums of later layers need.
- **CM curves with full endomorphism order.** For a proper ideal, [the endomorphism ring of its curve is the order](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Endomorphism.html#TauCeti.GlobalNumberFields.NumberFieldOrder.orderEquivHom), and [principal rescalings](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/Ideal/Homothety.html#TauCeti.GlobalNumberFields.NumberFieldOrder.idealHomothety) are all the isomorphisms between ideal curves. These give the full-order and change-of-representative statements of §0a.2.
- **The ring-class tower.** For orders O ⊆ O′, [restriction between ring class fields is extension of Picard classes](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Tower.html#TauCeti.ClassFieldTheory.restrictNormalHom_ringClassArtinEquiv), and [the relative Galois group is its kernel](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Tower.html#TauCeti.ClassFieldTheory.kerMapPicArtinEquiv).

### Roadmap coverage

**Layer 0a is partial.** §0a.1 is done, except that compatibility of restriction with complex conjugation is not stated as such. The dihedral relation on a single ring class field is there. In §0a.2 the [Heegner condition on level ideals](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/CyclicQuotient.html#TauCeti.QuadraticOrder.exists_nonempty_quotient_ringEquiv_zmod_iff) is done, and so are kernel, degree, full endomorphism order, principal change and stabiliser. Still missing are the coarse H_c-point on X₀(N), its Artin formula and its conjugation law. §§0a.3–0a.5 are not in the tree.

**Layer 0 is partial.** §§0.2, 0.4 and 0.9 are done. §0.1 is done apart from its relative-versus-absolute field bookkeeping, including the [regulator in the (O) normalisation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/Regulator/Normalization.html#WeierstrassCurve.Affine.abs_det_neronTatePairingOModTorsion_gram_eq_pow_mul_regulator). §0.3, §§0.5–0.8 and §§0.10–0.12 are open.

**Layer 1 is partial.** §1.5 holds for elliptic curves. Its abelian-variety form with number-field coefficients is open, and so are §§1.1–1.4.

**Layers 2–9 are unassessed.** Searches for a Gross–Zagier formula, Waldspurger's formula, Saito–Tunnell, the Manin constant, Faltings–Hriljac and optimal embeddings find nothing. Their subsidiary targets were not checked one by one.

## The frontier

- **The Heegner point on X₀(N) (§0a.2)**: descend the algebraic pair to a coarse H_c-rational point, then prove that Art(a) sends x_(b,𝔫) to x_(ba⁻¹,𝔫) and that conjugation sends it to x_(b̄,𝔫̄). The tree has a [Γ₀(N) moduli problem](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Gamma/Zero.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaZero). Whether its coarse space and the algebraicity of CM curves over H_c exist was not established here.
- **Optimal embeddings (§0a.3)**: match Γ₀(N)-classes of optimal embeddings O_c ↪ R₀(N) with the cyclic pairs. The classification of pairs and the stabiliser O× are now available on the pair side.
- **§1.5 for abelian varieties**: prove A(K) ⊗ ℚ ≅ (A(H) ⊗ ℚ)^G, together with its ⊗_M L form. The elliptic proof is the template.
- **The motivic and unitary centres (§0.3)**: prove λ′(1) = √N·L′(1)/π at a central zero. This needs only Γ_ℂ and differentiation.
- **The tower conjugation square (§0a.1)**: show that restriction from H_d to H_c commutes with the conjugation involutions. Both the tower square and the single-field dihedral relation are already in place.
