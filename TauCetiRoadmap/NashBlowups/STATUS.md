<!--tauceti-status:v1 {"roadmap":"NashBlowups","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: the embedding of Gr_r(E) into S × Gr(r, n) through a free presentation","state":"partial"},{"id":"Layer 1","remaining":"§1.2 reducedness and the quotient L_F; universal property, Plücker form, locality and flat base change (§§1.3-1.5)","state":"partial"},{"id":"Layer 2","remaining":"the triviality criterion §2.5; setting preserved, universal property, locality and base change, iteration (§§2.3, 2.4, 2.6, 2.7)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Nobile's theorem (§4.5), which needs the triviality criterion §2.5; the agreement bullet of §4.2","state":"partial"},{"id":"Layer 5","remaining":"the Nash-blowup form of the Duarte-Núñez-Betancourt theorem (§5.4), which needs the triviality criterion §2.5","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"027a4dc5613bab62138e2aba8239018d530f1398adc7bb3795aa71e19652734b","roadmap":"NashBlowups","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: NashBlowups

This file documents the status of the NashBlowups roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both smoothness criteria hold in their differential form: in characteristic zero (Layer 4) and for normal schemes over a perfect field of prime characteristic (Layer 5). The Nash blowup is now constructed, and it is known to be a modification that does nothing to a smooth scheme. Still missing are the triviality criterion §2.5, which both Nash-blowup forms of the criteria need, and the universal properties. Layers 3, 6 and 7 are untouched.

### Named results

- **The Nash blowup is a modification** — for X pure of dimension d over a field with dense smooth locus, the projection from the Nash blowup is an isomorphism over the smooth locus and has dense preimage there. It also matches irreducible components bijectively ([`isModification_nashBlowupHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Basic.html#TauCeti.AlgebraicGeometry.isModification_nashBlowupHom)).
- **The Nash blowup of a smooth scheme** — a scheme smooth of relative dimension d over a ring is its own Nash blowup in dimension d, with Nash cotangent bundle the differentials. This is the corollary of §2.5 ([`isIso_nashBlowupHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Basic.html#TauCeti.AlgebraicGeometry.isIso_nashBlowupHom)).
- **The theorem of Duarte and Núñez-Betancourt, differential form** — a normal scheme, locally of finite type and pure of dimension d over a perfect field of prime characteristic, is smooth exactly when its differentials admit a locally free quotient of rank d ([`smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_isNormalScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/PerfectField.html#TauCeti.AlgebraicGeometry.smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_isNormalScheme)).
- **The differential smoothness criterion in characteristic zero** — the same equivalence for reduced schemes over any field of characteristic zero; this is §4.4 ([`smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_charZero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/CharZero.html#TauCeti.AlgebraicGeometry.smooth_iff_hasLocallyFreeQuotientOfDifferentials_of_charZero)).
- **Freeness of Frobenius from a quotient of the differentials** — for a normal local algebra over a perfect ring of characteristic p, a surjection of the differentials onto a free module of the generic rank makes Frobenius free. This is §5.3 at the level of rings ([`free_frobenius_of_kaehler_surjection`](https://taucetiproject.org/docs/TauCeti/RingTheory/Frobenius/KaehlerSurjection.html#TauCeti.free_frobenius_of_kaehler_surjection)).

### Notable definitions and infrastructure

- **The Nash blowup and its cotangent bundle** ([`nashBlowup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Basic.html#TauCeti.AlgebraicGeometry.nashBlowup), [`nashCotangent`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Basic.html#TauCeti.AlgebraicGeometry.nashCotangent)) — defined over an arbitrary base ring, with the rank-d quotient that is the identity over the smooth locus.
- **The Nash modification of a sheaf** ([`nashModification`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashModification/Basic.html#AlgebraicGeometry.Scheme.Modules.nashModification)) — the scheme-theoretic image of an open U in the relative Grassmannian. It is proper over X, an isomorphism over U and independent of the open, and the Nash blowup is its case of the differentials.
- **Locally free quotients of the differentials** ([`HasLocallyFreeQuotientOfDifferentials`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/Basic.html#TauCeti.AlgebraicGeometry.HasLocallyFreeQuotientOfDifferentials)) — the hypothesis of both criteria and of §2.5. It now has its full API, including glueing over open covers and the [stalk criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LocallyFreeQuotient/Glue.html#TauCeti.AlgebraicGeometry.hasLocallyFreeQuotientOfDifferentials_iff_forall_exists_surjective_stalk) in both directions.

### Roadmap coverage

- **Layer 0 is done except one bullet of §0.4.** The closed immersion of Grassmannians along a surjection now has its functor of points and its base change. The one gap is the embedding of Gr_r(E) into S × Gr(r, n) through a free presentation, not found in the tree index.
- **Layer 1 is partial.**
  - The setting §1.1 is done.
  - §1.2 is done except two bullets: reducedness and support of the Nash modification, and the universal quotient L_F for a general sheaf.
  - The universal property, Plücker form, locality and flat base change (§§1.3–1.5) have not begun.
- **Layer 2 is partial.** §§2.1 and 2.2 are done, as is the smooth corollary of §2.5. Still missing are the criterion of §2.5 itself and §§2.3, 2.4, 2.6 and 2.7.
- **Layers 4 and 5 are partial**, unchanged.
  - Nobile's theorem (§4.5) and the Nash form of §5.4 both need §2.5.
  - The agreement bullet of §4.2 is not established.
- **Layers 3, 6 and 7 are untouched.**

## The frontier

- **The triviality criterion (§2.5)** — the Nash blowup is an isomorphism exactly when the differentials have a locally free quotient of rank d. Only the smooth case is in. The README's route transports L along an isomorphic ν, and conversely turns the quotient into a section of the Grassmannian whose image is the blowup.
- **Nobile's theorem and the Nash form of Duarte–Núñez-Betancourt (§§4.5, 5.4)** — both differential halves are proved, so each follows directly once §2.5 lands.
- **Universal properties (§§1.3, 2.4)** — lifting a reduced scheme carrying a rank-r quotient into the Nash modification, and the isomorphism criterion for lifts.
- **The rest of Layers 1 and 2** — the Plücker form, locality and flat base change, field base change, the setting being preserved, and the Nash iteration §2.7. Layer 7 starts from the iteration.
- **The agreement bullet of §4.2** — the tree index has no `lieDerivativeOneForm` from DiophantineApproximationAndTranscendence to compare with. No main theorem depends on this bullet.
