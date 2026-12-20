<!--tauceti-status:v1 {"roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"continuous hermitian line bundles (§0.1), the metrized Deligne pairing (§0.2), arithmetic volume and Siu (§0.3)","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"affine charts and M(ℤ) done; gluing U^an, path-connectedness, fibres over M(k) (§2.1) and §§2.2–2.7 remain","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"f1d3e2a70242e64b1d064d3732de8a355ac89653d1f289fa6595a72624bd837c","roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: ArakelovGeometryAndAbelianHeightsPartII

This file documents the status of the ArakelovGeometryAndAbelianHeightsPartII roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All work so far is in Layer 2 §2.1. The Berkovich spectrum M(ℤ) is fully described, and the analytification of affine schemes over a seminormed base has been built, with its topology, functoriality and localization charts. The global analytification U^an has not been glued. Layer 2 beyond §2.1, the projective model case (Layer 0), adelic line bundles (Layer 1) and every later layer have not begun.

### Named results

- **Berkovich's description of M(ℤ)**: every point of the spectrum lies either on the archimedean branch |·|^t with t ∈ [0, 1], or on the p-adic branch for some prime p, whose points send n to c^{v_p(n)} with c ∈ [0, 1]. Any two branches meet only at the trivial point ([`exists_eq_archimedean_or_exists_eq_padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic), [`padic_eq_padic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.padic_eq_padic_iff)).
- **Path-connectedness of M(ℤ)**: every point is joined to the trivial absolute value along its own branch ([`instPathConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.instPathConnectedSpace)).
- **The analytification of the base is its spectrum**: (Spec k/k)^an is homeomorphic to M(k), so (Spec ℤ/ℤ)^an is the star of segments above. Over a normed field, Spec K analytifies to a single point ([`spectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.spectrumHomeomorph)).
- **Local compactness of affine analytifications**: for a finitely generated k-algebra, the points bounded by r on a set of generators form a compact set. The analytification is therefore Hausdorff, locally compact and σ-compact ([`isCompact_setOf_forall_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.isCompact_setOf_forall_apply_le)).
- **Principal opens are open charts**: the analytification of a localization A_f maps homeomorphically onto the open set of points that do not vanish at f ([`isOpenEmbedding_comap_of_isLocalization_away`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.isOpenEmbedding_comap_of_isLocalization_away)). This is the compatibility the gluing of §2.1 needs.

### Notable definitions and infrastructure

- **The affine analytification** ([`AffineAnalytification`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification)) is the space of multiplicative seminorms on A that are bounded on k, with the topology of pointwise convergence. It comes with the structure map to M(k), the kernel map to Spec A and functoriality in A. These are the charts from which U^an is to be glued.
- **Gauss points** ([`gaussPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Analytification.html#TauCeti.AffineAnalytification.gaussPoint)) of the analytic affine line exist over every nonarchimedean point of M(k), and the p-adic branches of M(ℤ) are nonarchimedean. Together these supply the README's Gauss points of 𝔸¹_ℤ over each |·|_p.
- **The archimedean and p-adic branches** of M(ℤ) ([`archimedean`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.archimedean), [`padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.padic)) are continuous, injectively parametrised paths. They give the coordinates in which the norm-equivariant Green functions of §2.2 and the Spec ℤ checks of §2.3 are written.

### Roadmap coverage

Layer 2 is partial, and only §2.1 has work. M(ℤ) is described, and the affine charts of the analytification exist together with their topology and localization embeddings. Two of the §2.1 checks, the one about (Spec k/k)^an and the one about Gauss points on 𝔸¹, are in place. Several parts of §2.1 remain open:

- gluing these charts into U^an for quasi-projective U;
- path-connectedness of U^an;
- identifying the fibres over M(k) with analytifications over completed residue fields;
- the archimedean fibre U(ℂ)/conjugation.

Sections 2.2–2.7 are untouched: metrized line bundles, injectivity of analytification, density of divisorial points, detecting effectivity, canonical measures and canonical metrics. Layers 0, 1 and 3–13 are untouched. A search of the tree finds no hermitian or adelic line bundles, Deligne pairings, arithmetic volumes or admissible metrics.

## The frontier

- **Gluing the global analytification (§2.1)**: glue the affine charts along principal opens to obtain U^an for a flat quasi-projective U. Then prove that U^an is Hausdorff, locally compact and path-connected. The localization homeomorphisms already give the chart compatibilities. Path-connectedness has not yet been proved even for affine charts other than M(ℤ).
- **Fibres of U^an over M(k) (§2.1)**: identify the fibre over a point v with the analytification over its completed residue field, and the archimedean fibre with U(ℂ)/conjugation. Completed residue fields of multiplicative seminorms already exist ([`MulRingSeminorm.ResidueField`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/ResidueField.html#MulRingSeminorm.ResidueField)), but nothing relates them to the analytification yet.
- **Metrized line bundles on U^an (§2.2)**: analytic arithmetic divisors, norm-equivariant Green functions and P̂ic(U^an). These depend on the glued U^an. On Spec ℤ, the branch coordinates already allow the check that a metric on O is a continuous positive function on M(ℤ).
- **Continuous hermitian line bundles on projective arithmetic varieties (§0.1)**: the start of Layer 0, with no internal prerequisite. It does need the parent roadmap's §§1.1–1.15 and the model intersection inputs of HeightsRationalPointsAndObstructions §§5.17a–5.17f.
- **Model adelic divisors (§1.1)**: the colimit of mixed-coefficient arithmetic divisors over projective models, which depends on §0.1.
