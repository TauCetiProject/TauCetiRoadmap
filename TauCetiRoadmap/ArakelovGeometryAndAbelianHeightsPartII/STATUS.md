<!--tauceti-status:v1 {"roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"continuous hermitian line bundles (§0.1), the metrized Deligne pairing (§0.2), arithmetic volume and Siu (§0.3)","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"affine charts, M(ℤ) and seminorm-level fibres done; gluing U^an, path-connectedness, archimedean fibre (§2.1) and §§2.2–2.7 remain","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"e80246812f12e690f4e0748e7775029edbef3e6b29de89ec0ca11a0e4dd34287","roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ArakelovGeometryAndAbelianHeightsPartII

This file documents the status of the ArakelovGeometryAndAbelianHeightsPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All work so far is in Layer 2 §2.1. M(ℤ) is fully described. The affine charts of the Berkovich analytification exist with their topology and localization embeddings, and their fibres over points of the base are now identified at the level of seminorms. The global U^an has not been glued. Layer 2 beyond §2.1, the projective model case (Layer 0), adelic line bundles (Layer 1) and every later layer have not begun.

### Named results

- **Berkovich's description of M(ℤ)** — every point of the spectrum lies either on the archimedean branch |·|^t with t ∈ [0, 1], or on the p-adic branch for some prime p, and two branches meet only at the trivial point ([`exists_eq_archimedean_or_exists_eq_padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic), [`padic_eq_padic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.padic_eq_padic_iff)).
- **Path-connectedness of M(ℤ)** — every point is joined to the trivial absolute value along its own branch ([`instPathConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.instPathConnectedSpace)).
- **Local compactness of affine analytifications** — for a finitely generated k-algebra, the points bounded by r on a set of generators form a compact set. The analytification is therefore Hausdorff, locally compact and σ-compact ([`isCompact_setOf_forall_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.isCompact_setOf_forall_apply_le)).
- **Principal opens are open charts** — the analytification of A_f maps homeomorphically onto the open set of points that do not vanish at f ([`isOpenEmbedding_comap_of_isLocalization_away`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.isOpenEmbedding_comap_of_isLocalization_away)). This is the chart compatibility that gluing needs.
- **Fibres over a point of the base** — the multiplicative seminorms on A lying over p correspond bijectively and bicontinuously to those on ℋ(p) ⊗ A that restrict to the norm of the completed residue field ℋ(p) ([`residueFieldBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/BaseChange.html#MulRingSeminorm.residueFieldBaseChangeEquiv)).

### Notable definitions and infrastructure

- **The affine analytification** ([`AffineAnalytification`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification)) is the space of multiplicative seminorms on A that are bounded on k, with pointwise convergence. It comes with its structure map to M(k), its kernel map to Spec A and functoriality, and it supplies the charts from which U^an is to be glued.
- **Completed residue fields** ([`MulRingSeminorm.ResidueField`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.ResidueField)) give the README's H_v for every point of an affine chart. They have a universal property and a recognition criterion through dense quotients ([`residueFieldEquivOfDenseRange`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.residueFieldEquivOfDenseRange)), which lets a concrete complete field be identified with ℋ(p).
- **Gauss points** ([`gaussPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.gaussPoint)) of the analytic affine line exist over every nonarchimedean point of M(k), including each p-adic point of M(ℤ).

### Roadmap coverage

Layer 2 is partial, and only §2.1 has work. Done in §2.1: the description of M(ℤ), the affine charts with their topology, functoriality and localization embeddings, the check that (Spec k/k)^an is [homeomorphic to M(k)](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.spectrumHomeomorph), Gauss points on 𝔸¹, and the identification of the fibres of affine charts in terms of seminorms. Still open in §2.1:

- gluing the charts into U^an;
- path-connectedness beyond M(ℤ);
- packaging the fibre bijection as a homeomorphism with the analytification over ℋ(p);
- the archimedean fibre U(ℂ)/conjugation.

Sections 2.2–2.7 are untouched. Layers 0, 1 and 3–13 are also untouched. A search of the tree finds no hermitian or adelic line bundles on arithmetic varieties, no Deligne pairings, no arithmetic volumes, no admissible metrics and no Faltings heights.

## The frontier

- **Gluing the global analytification (§2.1)**: glue the affine charts along principal opens to get U^an for a flat quasi-projective U, then prove that it is Hausdorff, locally compact and path-connected. The localization homeomorphisms already supply the chart compatibilities. Path-connectedness is not yet proved for any chart other than M(ℤ).
- **Fibres of U^an as analytifications (§2.1)**: turn the seminorm bijection into a homeomorphism from the fibre of a chart over v ∈ M(k) onto the analytification of A ⊗ ℋ(v) over ℋ(v). Then identify the fibre over |·|_∞ with U(ℂ)/conjugation, for which nothing exists yet.
- **Metrized line bundles on U^an (§2.2)**: analytic arithmetic divisors, norm-equivariant Green functions and P̂ic(U^an). These depend on the glued U^an, but on Spec ℤ the branch coordinates of M(ℤ) already allow the check that a metric on O is a continuous positive function.
- **Continuous hermitian line bundles on projective arithmetic varieties (§0.1)**: the start of Layer 0. It has no internal prerequisite but needs the parent roadmap's arithmetic divisors and the model intersection inputs of HeightsRationalPointsAndObstructions §§5.17a–5.17f.
- **Model adelic divisors (§1.1)**: the colimit of arithmetic divisors with mixed coefficients over projective models. It depends on §0.1.
