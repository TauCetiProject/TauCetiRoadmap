<!--tauceti-status:v1 {"roadmap":"NashBlowups","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: functor of points and base change of the Grassmannian along a surjection; §0.7: glueing and the backward stalk criterion","state":"partial"},{"id":"Layer 1","remaining":"the Nash modification of a sheaf and its universal property, Plücker form, locality and base change (§§1.2-1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Nobile's theorem (§4.5), which needs the triviality criterion §2.5; the agreement bullet of §4.2","state":"partial"},{"id":"Layer 5","remaining":"the generic Frobenius basis (§5.2), Frobenius freeness (§5.3) and the Duarte-Núñez-Betancourt theorem (§5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"027a4dc5613bab62138e2aba8239018d530f1398adc7bb3795aa71e19652734b","roadmap":"NashBlowups","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: NashBlowups

This file documents the status of the NashBlowups roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The characteristic-zero smoothness criterion of Layer 4 is proved in its differential form, and most of Layer 0 is done, including normality under arbitrary separable base change. Layer 5 has its first step. Nothing that mentions the Nash blowup itself exists yet, so Layers 2, 3, 6 and 7 are untouched and Nobile's theorem cannot yet be stated.

### Named results

- **The differential smoothness criterion in characteristic zero** — a reduced scheme, locally of finite type and pure of dimension d over a field of characteristic zero, is smooth exactly when its differentials admit a locally free quotient of rank d; this is §4.4, with no algebraic closedness assumed ([`smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_charZero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/CharZero.html#TauCeti.AlgebraicGeometry.smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_charZero)).
- **Normality under separable base change** — a normal scheme stays normal after base change along any separable field extension, not necessarily algebraic or finitely generated, and with no Noetherian hypothesis ([`isNormalScheme_pullback_of_isTranscendentalSeparable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/Normal/TranscendentalSeparable.html#TauCeti.AlgebraicGeometry.isNormalScheme_pullback_of_isTranscendentalSeparable)).
- **Smoothness at closed points over a perfect field** — a scheme locally of finite type over a perfect field is smooth exactly when its local rings at closed points are regular, the last step of both smoothness criteria ([`smooth_iff_isRegularLocalRing_closedPoints`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/Regular/Locus.html#AlgebraicGeometry.Scheme.Hom.smooth_iff_isRegularLocalRing_closedPoints)).
- **Dense smooth locus and geometric reducedness** — a reduced scheme over a field has dense smooth locus if and only if it is geometrically reduced, the first part of the setting lemma ([`dense_smoothLocus_iff_geometricallyReduced`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/Locus/Dense.html#AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_iff_geometricallyReduced)).
- **Operators separating the p-monomials** — in characteristic p, coordinates with dual derivations give p-th-power-linear operators picking out each monomial x^α with exponents below p, the first step towards Frobenius freeness in §5.1 ([`exists_pMonomialOperators`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PMonomialOperator.html#TauCeti.exists_pMonomialOperators)).

### Notable definitions and infrastructure

- **Locally free quotients of the differentials** ([`HasLocallyFreeQuotientOfDifferentials`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient.html#TauCeti.AlgebraicGeometry.HasLocallyFreeQuotientOfDifferentials)) is the shared hypothesis of the triviality criterion and of both smoothness criteria. It now has uniqueness on open subschemes, quotients induced from affine surjections, and the local step of the backward stalk criterion.
- **The relative Grassmannian along a surjection** ([`grassmannianComap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Comap.html#AlgebraicGeometry.Scheme.Modules.Hom.grassmannianComap)) is a closed immersion of relative Grassmannians, built affine-locally. Through a surjection from a free module onto Ω_{X/k}, it embeds the Grassmannian of quotients of the differentials in a product with a classical Grassmannian.
- **Geometric normality** ([`Algebra.IsGeometricallyNormal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Normal/GeometricallyNormal.html#Algebra.IsGeometricallyNormal)) asks for K ⊗ A to be normal for every field extension K. Separable extensions satisfy it, and that is the form in which §6.3 will use separable base change.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.3, 0.5 and 0.6 are done. In §0.4 the closed immersion exists, but its functor-of-points description and its compatibility with base change are not established. §0.7 lacks the glueing bullet and the assembled backward stalk criterion. Layer 1 is partial: the setting lemma (§1.1) is proved in its parts, and the Nash modification of a sheaf (§§1.2–1.5) is not begun. Layer 4 is partial: §§4.1, 4.3 and 4.4 are done, as are the stable-annihilator statements of §4.2, though its agreement bullet with the field-level Lie derivative is not established here. Nobile's theorem (§4.5) needs the triviality criterion of Layer 2. Layer 5 is partial, with §5.1 done and §§5.2–5.4 open. Layers 2, 3, 6 and 7 are untouched.

## The frontier

- **Frobenius freeness and the theorem of Duarte and Núñez-Betancourt in differential form (§§5.2–5.4)** — what remains is the generic Frobenius basis, freeness of the Frobenius pushforward at closed points of normal schemes, and the assembly through §0.5. The README routes these through the p-basis converse of DerivedDeRhamCohomology §0.23 and the converse of Kunz's theorem from EnhancedDerivedSheaves §E1.6.
- **The rest of §0.7** — glueing local quotients over an open cover, using the uniqueness already proved, and with it the backward direction of the stalk criterion. The local step is in.
- **The rest of §0.4** — the description of the closed immersion's image as the quotients killing the kernel, and compatibility with base change and composition.
- **The Nash modification of a sheaf (§1.2)** — this needs the universal quotient of the relative Grassmannian and its universal property over arbitrary schemes, which the supplied material does not show as available. Until it exists, every construction of Layers 1–3 and the Nash-blowup forms of Layers 4–7 cannot be stated.
- **Nobile's theorem (§4.5)** — its differential half is proved, so it reduces to the triviality criterion §2.5 once the Nash blowup exists.
