<!--tauceti-status:v1 {"roadmap":"NashBlowups","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: functor of points and base change of the Grassmannian along a surjection; §0.7: glueing and the backward stalk criterion","state":"partial"},{"id":"Layer 1","remaining":"the Nash modification of a sheaf and its universal property, Plücker form, locality and base change (§§1.2-1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Nobile's theorem (§4.5), which needs the triviality criterion §2.5; the agreement bullet of §4.2","state":"partial"},{"id":"Layer 5","remaining":"the Nash-blowup form of the Duarte-Núñez-Betancourt theorem (§5.4), which needs the triviality criterion §2.5","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"027a4dc5613bab62138e2aba8239018d530f1398adc7bb3795aa71e19652734b","roadmap":"NashBlowups","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: NashBlowups

This file documents the status of the NashBlowups roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both smoothness criteria are proved in their differential form: in characteristic zero (Layer 4) and for normal schemes over a perfect field of prime characteristic (Layer 5). Most of Layer 0 is done. The Nash blowup itself does not exist yet. Layers 2, 3, 6 and 7 are untouched, so neither Nobile's theorem nor the Nash-blowup form of the Duarte–Núñez-Betancourt theorem can be stated.

### Named results

- **The theorem of Duarte and Núñez-Betancourt, differential form** — a normal scheme, locally of finite type and pure of dimension d over a perfect field of prime characteristic, is smooth exactly when its differentials admit a locally free quotient of rank d. This is the differential half of §5.4 ([`smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_isNormalScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/PerfectField.html#TauCeti.AlgebraicGeometry.smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_isNormalScheme)).
- **The differential smoothness criterion in characteristic zero** — the same equivalence for reduced schemes over any field of characteristic zero, with no algebraic closedness assumed; this is §4.4 ([`smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_charZero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/CharZero.html#TauCeti.AlgebraicGeometry.smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_charZero)).
- **Freeness of Frobenius from a quotient of the differentials** — let R be a normal local algebra over a perfect ring of characteristic p. If its differentials surject onto a free module of the generic rank, then its Frobenius is free; this is §5.3, proved at the level of rings ([`free_frobenius_of_kaehler_surjection`](https://taucetiproject.org/docs/TauCeti/RingTheory/Frobenius/KaehlerSurjection.html#TauCeti.free_frobenius_of_kaehler_surjection)).
- **Normality under separable base change** — a normal scheme stays normal after base change along any separable field extension, with no finiteness or Noetherian hypothesis ([`isNormalScheme_pullback_of_isTranscendentalSeparable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/Normal/TranscendentalSeparable.html#TauCeti.AlgebraicGeometry.isNormalScheme_pullback_of_isTranscendentalSeparable)).
- **Smoothness at closed points over a perfect field** — a scheme locally of finite type over a perfect field is smooth exactly when its local rings at closed points are regular. This is the last step of both criteria ([`smooth_iff_isRegularLocalRing_closedPoints`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/Regular/Locus.html#AlgebraicGeometry.Scheme.Hom.smooth_iff_isRegularLocalRing_closedPoints)).

### Notable definitions and infrastructure

- **Locally free quotients of the differentials** ([`HasLocallyFreeQuotientOfDifferentials`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/Basic.html#TauCeti.AlgebraicGeometry.HasLocallyFreeQuotientOfDifferentials)) is the hypothesis shared by both smoothness criteria and by the future triviality criterion §2.5. It has restriction to opens, uniqueness on reduced schemes with dense smooth locus, the forward stalk criterion and the local step of the backward one.
- **p-bases and differentials** — a family in a field of characteristic p is a p-basis exactly when its differentials form a basis, over any base whose image consists of p-th powers ([`isPBasis_iff_linearIndependent_and_span_D`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.isPBasis_iff_linearIndependent_and_span_D)). Over a perfect field this is the content of the generic Frobenius basis of §5.2, though the tree has nothing under the README's name for it.
- **The relative Grassmannian along a surjection** ([`grassmannianComap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Comap.html#AlgebraicGeometry.Scheme.Modules.Hom.grassmannianComap)) is a closed immersion of relative Grassmannians. It is built affine-locally, is compatible with composition, and is the embedding §0.4 asks for.

### Roadmap coverage

- **Layer 0 is partial.** §§0.1–0.3, 0.5 and 0.6 are done.
  - §0.4 has the closed immersion and its compatibility with composition. Two things are not established: its functor-of-points description, and base change along an arbitrary S′ → S.
  - §0.7 lacks glueing over an open cover and the assembled backward stalk criterion.
- **Layer 1 is partial.** The setting lemma (§1.1) is proved in its parts. The Nash modification of a sheaf (§§1.2–1.5) has not begun.
- **Layer 4 is partial.** §§4.1, 4.3 and 4.4 are done, as are the stable-annihilator statements of §4.2. Two pieces remain:
  - the agreement bullet of §4.2 is not established;
  - Nobile's theorem (§4.5) needs §2.5.
- **Layer 5 is partial.** §§5.1 and 5.3 are done, §5.2 in substance, and the differential form of §5.4. Only the Nash-blowup form of §5.4 remains, and it too needs §2.5.
- **Layers 2, 3, 6 and 7 are untouched.**

## The frontier

- **The rest of §0.7** — glueing local quotients over an open cover, using the uniqueness already proved, and with it the backward direction of the stalk criterion. The local step is already in.
- **The rest of §0.4** — the closed immersion's functor of points, meaning its image is the quotients that kill the kernel, and its compatibility with base change of the base scheme.
- **The Nash modification of a sheaf (§1.2)** — this needs the universal quotient of the relative Grassmannian and its representability over arbitrary schemes, and the tree index shows neither. Until they exist, nothing in Layers 1–3 can be built, and neither can the Nash-blowup forms in Layers 4–7.
- **Nobile's theorem and the Nash form of Duarte–Núñez-Betancourt (§§4.5, 5.4)** — both differential halves are proved. Each theorem now reduces to the triviality criterion §2.5 once the Nash blowup exists.
- **The agreement bullet of §4.2** — matching the Lie derivative with DiophantineApproximationAndTranscendence's field-level one; no main theorem depends on it.
