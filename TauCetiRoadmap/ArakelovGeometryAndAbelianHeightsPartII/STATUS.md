<!--tauceti-status:v1 {"roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"continuous hermitian line bundles (§0.1), the metrized Deligne pairing (§0.2), arithmetic volume and Siu (§0.3)","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"M(ℤ) is described; the scheme analytification U^an (§2.1) and §§2.2–2.7 (metrized bundles, density, effectivity, measures, canonical metrics) remain","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"f1d3e2a70242e64b1d064d3732de8a355ac89653d1f289fa6595a72624bd837c","roadmap":"ArakelovGeometryAndAbelianHeightsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArakelovGeometryAndAbelianHeightsPartII

This file documents the status of the ArakelovGeometryAndAbelianHeightsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work so far is in Layer 2: a full description of M(ℤ), the Berkovich spectrum of the integers, which is the base space for the global analytification. Nothing has landed for the projective model case (Layer 0), adelic line bundles (Layer 1), intersection theory, volumes or heights (Layers 3–6), admissible metrics (Layers 7–9), or any of the three main theorems (Layers 10–13).

### Named results

- **Berkovich's description of M(ℤ)**: every point of the spectrum lies either on the archimedean branch, made of the powers |·|^t with t ∈ [0, 1], or on the p-adic branch for some prime p, whose points send n to c^{v_p(n)} with c ∈ [0, 1] ([`exists_eq_archimedean_or_exists_eq_padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic)).
- **The branches meet only at the trivial point**: the archimedean branch meets each p-adic branch only there, and so do two distinct p-adic branches. Together with injectivity of each parametrisation, this makes the picture of M(ℤ) as a star of segments exact ([`archimedean_eq_padic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.archimedean_eq_padic_iff), [`padic_eq_padic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.padic_eq_padic_iff)).
- **Path-connectedness of M(ℤ)**: every point is joined to the trivial absolute value along its own branch ([`instPathConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.instPathConnectedSpace)).

### Notable definitions and infrastructure

- **The archimedean and p-adic branches** ([`archimedean`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.archimedean), [`padic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.padic)) are continuous paths out of the [trivial point](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.trivial). The p-adic branch is parametrised by its value c at p, so its far endpoint c = 0 (the reduction mod p) is included. For c = p^{−t} it [agrees with the t-th power of the p-adic absolute value](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.html#TauCeti.Spectrum.Int.padic_apply_eq_padicNorm_rpow), so it matches the roadmap's |·|_p^t with 0 < t ≤ ∞. These coordinates are what §2.2's norm-equivariant Green functions and the Spec ℤ checks of §2.3 are written in.
- **Powers of a multiplicative seminorm** ([`MulRingSeminorm.rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/Rpow.html#MulRingSeminorm.rpow)) give the f^t operation for t ∈ [0, 1], with t = 0 giving the indicator of the complement of the kernel. This is the rescaling |·| ↦ |·|^a used along the archimedean ray in §7.6 and §10.14.

### Roadmap coverage

Layer 2 is partial. The spectrum M(ℤ) is described completely, which covers the base-space check of §2.1. The scheme analytification U^an itself has not been built: the gluing of seminorm charts, its map to M(k), its fibres and its topology are all missing. The same goes for the metrized line bundles and analytic divisors of §2.2, injectivity of analytification (§2.3), density of divisorial points (§2.4), detecting effectivity by Green functions (§2.5), canonical measures (§2.6) and canonical metrics over trivially valued fields (§2.7). Layers 0, 1 and 3–13 are untouched.

## The frontier

- **Global Berkovich analytification (§2.1)**: build U^an over (ℤ, |·|_∞) or a trivially valued field by gluing multiplicative-seminorm charts. Then prove that it is Hausdorff, locally compact and path-connected, and that the fibre over each point of M(k) is the analytification over the completed residue field. Identifying (Spec ℤ/ℤ)^an with the M(ℤ) now described should then be immediate. This needs the spectra, completions, residue fields and hybrid spaces of TropicalAndBerkovichArithmetic §§0.1, 0.12, 0.15, 0.22 and 0.23.
- **Metrized line bundles on U^an (§2.2)**: analytic arithmetic divisors, norm-equivariant Green functions and P̂ic(U^an). These depend on §2.1. On Spec ℤ, the branch parametrisation already available is the natural setting for the check that a metric on O is a continuous positive function on M(ℤ).
- **Continuous hermitian line bundles on projective arithmetic varieties (§0.1)**: this is the start of Layer 0 and has no internal prerequisite. It does need the parent roadmap's §§1.1–1.15 and the model intersection inputs of HeightsRationalPointsAndObstructions §§5.17a–5.17f.
- **Model adelic divisors (§1.1)**: the colimit of mixed-coefficient arithmetic divisors over projective models, which depends on §0.1.
