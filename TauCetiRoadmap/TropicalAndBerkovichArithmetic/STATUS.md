<!--tauceti-status:v1 {"roadmap":"TropicalAndBerkovichArithmetic","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.12 onward: Banach-ring category, nonemptiness, unit criterion, residue fields, affinoid domains, analytification, adic comparisons","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9e295b46af1a960caf775b3a6fe0711976c60efe7cef9577deed60f98f504113","roadmap":"TropicalAndBerkovichArithmetic","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: TropicalAndBerkovichArithmetic

This file documents the status of the TropicalAndBerkovichArithmetic roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The basic topology of the Berkovich spectrum M(A) of a normed commutative ring is in place. That is Layer 0's §§0.1–0.11, including the completion comparison. Nonemptiness, the unit criterion, the Banach-ring category and everything from affinoid algebras onward have not begun, and Layers 1–7 are untouched.

### Named results

- **Compactness of the Berkovich spectrum.** M(A) is a compact Hausdorff space for every normed commutative ring, with no completeness or nontriviality assumption. The proof embeds it as a closed subset of ∏ₐ[0,‖a‖] ([`TauCeti.Spectrum.instCompactSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instCompactSpace), [`TauCeti.Spectrum.instT2Space`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instT2Space)).
- **The completion comparison.** Restriction along A → Â is a homeomorphism M(Â) ≃ M(A), whose inverse extends a point by continuity ([`TauCeti.Spectrum.completionHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.completionHomeomorph)).
- **Bounded points are norm-dominated.** By the power trick, a multiplicative seminorm bounded by C‖·‖ along a ring map is already bounded by ‖·‖ ([`RingHom.isBoundedWrt_norm_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/IsBounded.html#RingHom.isBoundedWrt_norm_iff)). This identifies the norm-dominated presentation with the bounded-point convention of the sources.
- **The spectrum of a normed division ring is a point.** Its only point is the norm itself ([`TauCeti.Spectrum.eq_normPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.eq_normPoint)).
- **Equations for the evaluation image.** The image of M(A) in ℝ^A consists exactly of the functions that are unital, multiplicative, symmetric, subadditive and bounded by the norm ([`TauCeti.Spectrum.range_coe`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.range_coe)). This is the step that makes the image closed.

### Notable definitions and infrastructure

- **The Berkovich spectrum** ([`TauCeti.Spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum)). It is defined as a subtype of Mathlib's multiplicative seminorms, as the roadmap's conventions require, with the topology of pointwise convergence. All later layers' analytic spaces are built on this carrier.
- **Pullback along bounded ring maps** ([`TauCeti.Spectrum.comap`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.comap)). This makes M a contravariant functor to topological spaces, which is what affinoid functoriality and residue fields will use.
- **Extension of multiplicative seminorms to the completion** ([`MulRingSeminorm.completion`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm.html#MulRingSeminorm.completion)). This is the general tool behind the completion comparison, and the obvious route to nonemptiness for noncomplete rings.

### Roadmap coverage

In Layer 0, §§0.1–0.11 are done: the carrier, bounded versus dominated points, the topology, the evaluation embedding and its image, compactness with the completion comparison, Hausdorffness, pullback, and the norm point and its uniqueness. The norm point is constructed for rings whose norm is multiplicative with ‖1‖ = 1, and uniqueness is proved for normed division rings. §0.12 onward has not started. That covers the seminormed Banach-ring category, nonemptiness, the unit criterion, residue fields, affinoid algebras and domains, analytification, hybrid spaces and the adic comparisons. Layers 1 through 7 are untouched: discs and annuli, skeleta, metric-graph Riemann–Roch and specialization, tropicalization, faithful tropicalization, local heights and uniformization.

## The frontier

- **Existence of spectral points (§0.13).** The goal is to prove that M(A) is nonempty when ‖1‖ = 1. The intended route passes to the completion, where the completion comparison now applies. The complete case is still to be imported from AdicSpacesPartIII §R3.9.
- **Seminormed Banach rings (§0.12).** This needs separated completion, made universal for contractive maps, and the identification of the normalized spectrum with the native normed-ring carrier when ‖1‖ ≤ 1.
- **Units and spectral maximum (§0.14).** The unit criterion says that a is a unit exactly when x(a) > 0 at every point, and the spectral maximum says ρ(a) = maxₓ x(a). Both wait on §0.13, together with PerfectoidSpaces §P1.12 for the nonarchimedean unit case.
- **Completed residue fields (§0.15).** Its listed in-roadmap prerequisites, the carrier and pullback, have both landed. Only the affinoid comparison depends on AlgebraicModuliForArithmeticGeometry §7.10.2.
- **Affinoid algebras and analytification (§§0.17, 0.22).** These gate Layer 1's Gauss points and the analytic line. Through Layer 1's path metric they also gate the metric graphs of Layer 3, so nothing in Layers 1–3 can start without them.
