<!--tauceti-status:v1 {"roadmap":"NashBlowups","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.6: locality and field base change of the Nash blowup; §2.4 exists only as the general Nash-modification lift","state":"partial"},{"id":"Layer 3","remaining":"§3.2 the Nash blowup as the blowup of an ideal, and §3.3 hypersurfaces via the Jacobian ideal","state":"partial"},{"id":"Layer 4","remaining":"the agreement bullet of §4.2, whose comparison lieDerivativeOneForm is not in the tree","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"purity and dense smooth locus in §6.1; universal property, locality and separable base change, and isomorphism criteria (§§6.2-6.4)","state":"partial"},{"id":"Layer 7","remaining":"the normalized iteration (§7.1), open subschemes propagating (§7.2) and the never-resolves principle (§7.3)","state":"partial"}],"readme_sha":"027a4dc5613bab62138e2aba8239018d530f1398adc7bb3795aa71e19652734b","roadmap":"NashBlowups","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: NashBlowups

This file documents the status of the NashBlowups roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two theorems the roadmap is built around are proved: Nobile's theorem in characteristic zero, and the theorem of Duarte and Núñez-Betancourt for normal schemes over a perfect field. Both rest on the triviality criterion for the Nash blowup. Layers 0, 1 and 5 are done. The Nash iteration and the normalized Nash blowup are defined, but the normalized iteration and the never-resolves principle have not begun. The blowup descriptions of §§3.2–3.3 are also open.

### Named results

- **Nobile's theorem** — a scheme locally of finite type and pure of dimension d over a field of characteristic zero is smooth exactly when its Nash blowup is an isomorphism. No algebraic closedness is assumed ([`isIso_nashBlowupHom_iff_smooth_of_charZero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Trivial.html#TauCeti.AlgebraicGeometry.isIso_nashBlowupHom_iff_smooth_of_charZero)).
- **The theorem of Duarte and Núñez-Betancourt** — the same equivalence for normal schemes over a perfect field. ([`isIso_nashBlowupHom_iff_smooth_of_isNormalScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Trivial.html#TauCeti.AlgebraicGeometry.isIso_nashBlowupHom_iff_smooth_of_isNormalScheme)).
- **The triviality criterion** — for a reduced scheme pure of dimension d with dense smooth locus, the Nash blowup is trivial exactly when the differentials admit a locally free quotient of rank d. This is §2.5 ([`isIso_nashBlowupHom_iff_of_isPureDimensional`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Trivial.html#TauCeti.AlgebraicGeometry.isIso_nashBlowupHom_iff_of_isPureDimensional)).
- **The Nash blowup is the closure of the graph of the Gauss map** — given functions whose differentials generate Ω, for instance coordinates of an embedding in affine space, the Nash blowup is the closure of the graph of the Gauss map in X times a Grassmannian. Its cotangent bundle is the pulled-back universal quotient ([`nashBlowupIsoGraphClosure`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/GaussMap.html#TauCeti.AlgebraicGeometry.nashBlowupIsoGraphClosure)).
- **The universal property of the Nash modification** — a reduced scheme over X with dense preimage of U, carrying a locally free rank-r quotient of the pulled-back sheaf, maps uniquely to the Nash modification ([`existsUnique_comp_nashModificationToBase_eq_of_dense`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashModification/UniversalProperty.html#AlgebraicGeometry.Scheme.Modules.existsUnique_comp_nashModificationToBase_eq_of_dense)).

### Notable definitions and infrastructure

- **The Nash modification of a sheaf** ([`nashModification`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashModification/Basic.html#AlgebraicGeometry.Scheme.Modules.nashModification)) — the general construction of which the Nash blowup is the case of the differentials. It now has its universal quotient, the [Plücker form](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashModification/Plucker.html#AlgebraicGeometry.Scheme.Modules.nashModificationPluckerIso), locality on the base and [flat base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashModification/BaseChange.html#AlgebraicGeometry.Scheme.Modules.nashModificationBaseChangeIso).
- **The Nash iteration** ([`nashIterate`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Iterate.html#TauCeti.AlgebraicGeometry.nashIterate), [`NashIterationResolves`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Iterate.html#TauCeti.AlgebraicGeometry.NashIterationResolves)) — the iterates stay in the setting, are proper modifications of X, and stop changing once one is smooth.
- **The normalized Nash blowup** ([`normalizedNashBlowup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NashBlowup/Normalized.html#TauCeti.AlgebraicGeometry.normalizedNashBlowup)) — the normalization of X* in its generic residue fields. Over a field it is finite over X*, and it is a modification of X that is an isomorphism over the smooth locus.

### Roadmap coverage

- **Layers 0, 1 and 5 are done.**
  - The last bullet of §0.4 is realised by [the closed immersion of G(r, F) into X ×_S G(r, E)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Comap/Pullback.html#AlgebraicGeometry.Scheme.Modules.Hom.grassmannianToPullback) for a quotient F of a pulled-back sheaf.
  - In Layer 1, the universal quotient, the universal property, the Plücker form, locality and flat base change are all in. Reducedness comes from the general fact that images of reduced schemes are reduced.
- **Layer 2 is done except §2.6.** Locality and field base change of the Nash blowup are not stated. The §2.4 lift is available only as the general Nash-modification lift.
- **Layer 3 is partial.** The Gauss map description §3.1 is done; the blowup description §3.2 and hypersurfaces §3.3 were not found in the tree index.
- **Layer 4 is done except the agreement bullet of §4.2.** The tree index has no `lieDerivativeOneForm` to compare with.
- **Layer 6 is partial.** Most of §6.1 is in. Purity and dense smooth locus of the normalized blowup are not stated, and §§6.2–6.4 are not found.
- **Layer 7 is partial.** Only the Nash-iteration half of §7.1 is in.

## The frontier

- **The isomorphism criterion for the normalized blowup (§6.4)** — the normalized Nash blowup is trivial exactly when X is normal and its Nash blowup is trivial. Its smoothness corollaries would follow at once; only the smooth case is proved.
- **The normalized iteration (§7.1)** — define it and prove it stabilises at smooth schemes. It needs the rest of §6.1, so that each normalized blowup is again in the setting.
- **Locality and field base change of the Nash blowup (§2.6)** — the Nash-modification versions are in. What remains is to compare differentials and smooth loci along opens and field extensions.
- **The Nash blowup as a blowup (§§3.2–3.3)** — the Plücker form the route uses is in, but nothing relating X* to the blowup of an ideal sheaf has landed.
- **Open subschemes propagate and the never-resolves principle (§§7.2–7.3)** — these need §2.6, the universal property and base change of the normalized blowup (§§6.2–6.3), and §7.1.
