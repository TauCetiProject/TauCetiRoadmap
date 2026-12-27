<!--tauceti-status:v1 {"roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"continuous hermitian line bundles (§0.1), the metrized Deligne pairing (§0.2), arithmetic volume and Siu (§0.3)","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"§2.1: Hausdorff, locally compact, path-connected (X/k)^an and fibres beyond affine charts; §§2.2–2.7 untouched","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"e80246812f12e690f4e0748e7775029edbef3e6b29de89ec0ca11a0e4dd34287","roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: ArakelovGeometryAndAbelianHeightsPartII

This file documents the status of the ArakelovGeometryAndAbelianHeightsPartII roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All work so far is in Layer 2 §2.1, and most of that section is now in place. The Berkovich analytification (X/k)^an exists for schemes, with affine charts as open embeddings, functoriality and the structure map to M(k). M(ℤ) is fully described, and on affine charts the fibres over the base are identified, including the archimedean one. Two things in §2.1 are still open: the topological properties of the global space, and fibre statements beyond affine charts. Sections 2.2–2.7 and every other layer have not begun.

### Named results

- **Berkovich's description of M(ℤ)** — every point of the spectrum lies on the archimedean branch |·|^t with t ∈ [0, 1] or on the p-adic branch for some prime p, two branches meet only at the trivial point, and so M(ℤ) is [path-connected](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.instPathConnectedSpace) ([`exists_eq_archimedean_or_exists_eq_padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic)).
- **Affine charts of the scheme analytification** — the analytification of Spec A is homeomorphic to the space of multiplicative seminorms on A bounded on k ([`specHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SchemeAnalytification.html#TauCeti.SchemeAnalytification.specHomeomorph)), and an open immersion Spec A → X gives an open embedding onto the points over its image ([`isOpenEmbedding_affineChart`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SchemeAnalytification.html#TauCeti.SchemeAnalytification.isOpenEmbedding_affineChart)).
- **Local compactness of affine analytifications** — for a finitely generated k-algebra, the points bounded by r on a set of generators form a compact set, so each affine chart is Hausdorff, locally compact and σ-compact ([`isCompact_setOf_forall_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.isCompact_setOf_forall_apply_le)).
- **Fibres over a point of the base** — the fibre of (Spec A/k)^an over v ∈ M(k) is homeomorphic, naturally in A, to the analytification of ℋ(v) ⊗ A over ℋ(v), with completed residue fields matched isometrically ([`fiberHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.fiberHomeomorph)).
- **The archimedean fibre** — over |·|_∞ the fibre of (Spec A/ℤ)^an is the space of complex points of Spec A modulo complex conjugation ([`archimedeanFiberHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/ArchimedeanFiber.html#TauCeti.AffineAnalytification.archimedeanFiberHomeomorph)).

### Notable definitions and infrastructure

- **The scheme analytification** ([`SchemeAnalytification`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SchemeAnalytification.html#TauCeti.SchemeAnalytification)) is the README's U^an, made intrinsically from pairs of a point x and a multiplicative seminorm on κ(x). Its topology makes every |f| continuous, and [morphisms over k](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SchemeAnalytification.html#TauCeti.SchemeAnalytification.map) induce continuous maps. The Green functions and metrics of §2.2 are to live on it.
- **The affine analytification** ([`AffineAnalytification`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification)) supplies the charts. It comes with localization embeddings for principal opens and [Gauss points](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.gaussPoint) on 𝔸¹ over every nonarchimedean point of M(k).
- **Completed residue fields** ([`MulRingSeminorm.ResidueField`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.ResidueField)) give the README's H_v. A recognition criterion through dense quotients lets a concrete complete field be identified with ℋ(v), and this is what the fibre theorems use.

### Roadmap coverage

Layer 2 is partial, with work only in §2.1. The following parts of §2.1 are done:

- the space (X/k)^an with its structure map to M(k) and functoriality;
- the affine charts and the fact that they are open embeddings;
- the checks that (Spec ℤ/ℤ)^an is M(ℤ) and that (Spec k/k)^an is a point;
- Gauss points on 𝔸¹;
- the fibre over v ∈ M(k) and the archimedean fibre U(ℂ)/conjugation, both for affine charts.

Two parts of §2.1 remain:

- Hausdorffness, local compactness and path-connectedness of (X/k)^an. The tree has no such instances; path-connectedness is proved only for M(ℤ).
- The fibre identifications for non-affine X.

Sections 2.2–2.7 are untouched, and so are Layers 0, 1 and 3–13. The tree's hermitian bundles live over Spec O_K, in the parent roadmap; a search finds no hermitian line bundles on projective arithmetic varieties, no adelic divisors, no Deligne pairings, no arithmetic volumes, no admissible metrics and no Faltings heights.

## The frontier

- **Topology of (X/k)^an (§2.1)**: prove that the scheme analytification is Hausdorff (for separated X), locally compact and path-connected. The open affine charts already give the local statements for Hausdorffness and local compactness. Path-connectedness has nothing beyond M(ℤ).
- **Fibres of the global analytification (§2.1)**: carry the fibre homeomorphism over v ∈ M(k), and the archimedean fibre U(ℂ)/conjugation, from affine charts to (X/k)^an through the open chart embeddings.
- **Metrized line bundles on U^an (§2.2)**: analytic arithmetic divisors, norm-equivariant Green functions and P̂ic(U^an). The space U^an these need now exists. On Spec ℤ, the branch coordinates of M(ℤ) already allow the check that a metric on O is a continuous positive function.
- **Continuous hermitian line bundles on projective arithmetic varieties (§0.1)**: the start of Layer 0. It has no internal prerequisite, but it needs the parent roadmap's arithmetic divisors and the model intersection inputs of HeightsRationalPointsAndObstructions §§5.17a–5.17f.
- **Model adelic divisors (§1.1)**: the colimit of arithmetic divisors with mixed coefficients over projective models. It depends on §0.1.
