<!--tauceti-status:v1 {"roadmap":"CrystallineCohomology","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CR.1","remaining":"fibre products of PD schemes, crystalline sites, crystals; curvature, de Rham complexes, tensor and Hom of connections; CR.1.4","state":"partial"},{"id":"Layer CR.2","state":"untouched"},{"id":"Layer CR.3","state":"untouched"},{"id":"Layer CR.4","remaining":"derived décalage, saturation and Cartier criterion; strictness of W(M), strict towers and adjunction; rest of CR.4.4; CR.4.5 onward","state":"partial"},{"id":"Layer CR.5","remaining":"prelog rings and log structures, independent of the crystalline layers","state":"untouched"},{"id":"Layer CR.6","remaining":"Hyodo-Kato complexes; only a scalar Witt-vector lemma for nilpotence of monodromy exists","state":"untouched"},{"id":"Layer CR.7","state":"untouched"}],"readme_sha":"6e7e53a56122cfd689dbc140d60e0f20214554199bf7c42a3df57b0510b8e46f","roadmap":"CrystallineCohomology","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: CrystallineCohomology

This file documents the status of the CrystallineCohomology roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the homological front half of the de Rham–Witt layer is in place. Dieudonné complexes, saturation, the Verschiebung, the finite quotients W_r(M) with their computation of cohomology modulo pʳ, the Bockstein comparison, the completion W(M) and strictness are all proved. CR.1 has begun at both ends: divided power schemes and the ordinary module connection. Crystalline sites, the Poincaré lemma, log structures, Hyodo–Kato theory and coefficients have not begun.

### Named results

- **The Bockstein comparison**: for a complex M with p-torsion-free terms, reduction gives a natural quasi-isomorphism from the normalized décalage modulo p to the cohomology of M/p with the Bockstein as differential. As a corollary, the décalage preserves quasi-isomorphisms modulo p (Bhatt–Lurie–Mathew, Proposition 2.4.5 and Corollary 2.4.6; [`quasiIso_quotSMulTopToBocksteinComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.html#CochainComplex.quasiIso_quotSMulTopToBocksteinComplex)).
- **The finite quotients compute cohomology modulo pʳ**: for a saturated Dieudonné complex M, [x] ↦ [Fʳx] is an isomorphism from W_r(M)ⁿ to Hⁿ(M/pʳM), natural in M (Bhatt–Lurie–Mathew, Proposition 2.7.1; [`verschiebungQuotientIsoHomology`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotientIsoHomology)).
- **W_1 detects isomorphisms**: a morphism of saturated Dieudonné complexes induces isomorphisms on every W_r once it does so on W_1, which is the same as being a quasi-isomorphism modulo p (Bhatt–Lurie–Mathew, Corollary 2.7.4; [`forall_isIso_verschiebungQuotientMap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.forall_isIso_verschiebungQuotientMap_iff)).
- **Strictness as separated completeness**: a saturated Dieudonné complex is strict exactly when every term is separated and complete for its Verschiebung filtration. In degree 0 this means p-torsion-free and p-adically complete with bijective Frobenius (Bhatt–Lurie–Mathew, Example 2.5.6; [`isStrict_iff_separated_complete`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict.html#TauCeti.DieudonneComplex.IsSaturated.isStrict_iff_separated_complete)).
- **The saturation criterion**: a Dieudonné complex with p-torsion-free terms is saturated exactly when its Frobenius, viewed as a cochain map into the normalized décalage, is an isomorphism ([`isSaturated_iff_isIso_toNormalizedDecalage`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Saturated.html#TauCeti.DieudonneComplex.isSaturated_iff_isIso_toNormalizedDecalage)).

### Notable definitions and infrastructure

- **Divided power schemes**: schemes with a quasi-coherent ideal sheaf carrying restriction-compatible divided powers ([`DividedPowerScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DividedPowerScheme/Basic.html#TauCeti.DividedPowerScheme)). They form a category over schemes and come with the basic-open formula γₙ(x/s) = γₙ(x)/sⁿ, a closed-fibre functor with the zero-ideal construction as its left adjoint, and restriction to open subschemes. These are the objects from which the crystalline site will be built.
- **The completion of a saturated Dieudonné complex**, W(M) = lim W_r(M), with levelwise Frobenius and Verschiebung and the natural map M → W(M) ([`IsSaturated.completion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Completion.html#TauCeti.DieudonneComplex.IsSaturated.completion)). Strictness is defined through this map.
- **Finite-length Witt operators**: the Frobenius W_{r+1}(R) → W_r(R) and Verschiebung W_r(R) → W_{r+1}(R) on truncated Witt vectors, with their projection identities ([`TruncatedWittVector.frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Frobenius.html#TruncatedWittVector.frobenius)). The Dieudonné algebras of CR.4.5 need these ring-level inputs.

### Roadmap coverage

**CR.4 is partial.**
- CR.4.1 is proved through the Bockstein comparison, including the cohomology of the décalage. The derived décalage, saturation by iterated décalage and the Cartier criterion remain.
- CR.4.2 is complete.
- CR.4.3 has the cohomology computation, the completion and strict complexes. It still lacks the proof that completions are strict, strict towers, the strict completion adjunction and the décalage fixed-point description.
- CR.4.4 has the finite Witt operators and ghost injectivity, but not the statements for reduced rings of characteristic p, Witt lifting or canonical divided powers on the Verschiebung ideal.
- CR.4.5 through CR.4.8 have not begun.

**CR.1 is partial.** CR.1.1 has divided power schemes, their morphisms, the affine and basic-open descriptions, thickenings and open restriction. It does not have fibre products of PD schemes, the p-nilpotence criterion for thickenings or the crystalline sites. CR.1.3 has the ordinary module connection. Crystals, curvature and de Rham complexes are absent.

**CR.2, CR.3, CR.5 (the log-algebra layer), CR.6 and CR.7 are untouched.** The only exception is a scalar Witt-vector lemma that serves CR.6's nilpotence argument.

## The frontier

- **Strict towers and the completion adjunction**: show that W(M) is strict, define strict Dieudonné towers, and prove that W_r(M) forms one and that the completion is adjoint to the inclusion of strict complexes.
- **Saturation and the Cartier criterion**: build Sat(M) by iterated décalage, then derive the Cartier criterion. The Bockstein comparison and its corollary are in hand. What remains is the saturation colimit and passing cohomology modulo p through it.
- **Crystalline sites**: construct fibre products of divided power schemes (affine-locally pushouts of PD rings, from DerivedDeRhamCohomology §PD.6), then the big and small crystalline sites with their Zariski topologies.
- **The rest of the Witt inputs**: injective Witt Frobenius and p-torsion-free W(R) for reduced R of characteristic p, then Witt lifting from a torsion-free Frobenius lift. Canonical divided powers on the Verschiebung ideal rely on DerivedDeRhamCohomology's PD foundations.
- **Connections, completed**: curvature, the de Rham complex of an integrable connection, and tensor, Hom and dual connections on the existing carrier.
