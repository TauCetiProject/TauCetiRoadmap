<!--tauceti-status:v1 {"roadmap":"CrystallineCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CR.1","remaining":"curvature, de Rham complexes, tensor and Hom of connections; PD schemes, crystalline sites and crystals","state":"partial"},{"id":"Layer CR.2","state":"untouched"},{"id":"Layer CR.3","state":"untouched"},{"id":"Layer CR.4","remaining":"derived décalage, saturation and Cartier criterion; strict complexes and towers; rest of CR.4.4; CR.4.5 onward","state":"partial"},{"id":"Layer CR.5","remaining":"prelog rings and log structures, independent of the crystalline layers","state":"untouched"},{"id":"Layer CR.6","remaining":"Hyodo-Kato complexes; only a scalar Witt-vector lemma for nilpotence of monodromy exists","state":"untouched"},{"id":"Layer CR.7","state":"untouched"}],"readme_sha":"ad417816a8e3ec18f6613f3a16546bc521849099a749112e2a9edc221cdb67b6","roadmap":"CrystallineCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: CrystallineCohomology

This file documents the status of the CrystallineCohomology roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The homological front half of the de Rham–Witt layer is mostly in place. Dieudonné complexes, saturation, the Verschiebung and its finite quotients are done, along with their computation of cohomology modulo pʳ, the Bockstein comparison and the completion W(M). CR.4.4 has begun with finite-length Witt operators. Outside CR.4 there is only the ordinary connection carrier of CR.1.3. Crystalline sites, the Poincaré lemma, log structures, Hyodo–Kato theory and coefficients have not begun.

### Named results

- **The Bockstein comparison** — for a complex M with p-torsion-free terms, reduction gives a natural quasi-isomorphism from the normalized décalage modulo p to the cohomology of M/p with the Bockstein as differential. As a corollary, the décalage preserves quasi-isomorphisms modulo p (Bhatt–Lurie–Mathew, Proposition 2.4.5 and Corollary 2.4.6; [`quasiIso_quotSMulTopToBocksteinComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.html#CochainComplex.quasiIso_quotSMulTopToBocksteinComplex)).
- **The finite quotients compute cohomology modulo pʳ** — for a saturated Dieudonné complex M, [x] ↦ [Fʳx] is an isomorphism from W_r(M)ⁿ to Hⁿ(M/pʳM), natural in M (Bhatt–Lurie–Mathew, Proposition 2.7.1; [`verschiebungQuotientIsoHomology`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotientIsoHomology)).
- **W_1 detects isomorphisms** — a morphism of saturated Dieudonné complexes induces isomorphisms on every W_r once it does on W_1, equivalently once it is a quasi-isomorphism modulo p (Bhatt–Lurie–Mathew, Corollary 2.7.4; [`forall_isIso_verschiebungQuotientMap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.forall_isIso_verschiebungQuotientMap_iff)).
- **The saturation criterion** — a Dieudonné complex with p-torsion-free terms is saturated exactly when its Frobenius, viewed as a cochain map into the normalized décalage, is an isomorphism ([`isSaturated_iff_isIso_toNormalizedDecalage`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Saturated.html#TauCeti.DieudonneComplex.isSaturated_iff_isIso_toNormalizedDecalage)).
- **The cohomology of the décalage** — for a p-torsion-free complex M, the cohomology of the normalized décalage is Hⁿ(M) modulo its p-torsion ([`homologyNormalizedDecalageEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage.html#CochainComplex.homologyNormalizedDecalageEquiv)).

### Notable definitions and infrastructure

- **The completion of a saturated Dieudonné complex**, W(M) = lim W_r(M), with levelwise Frobenius and Verschiebung, functoriality, and the natural map M → W(M) whose kernel is the intersection of the Verschiebung filtration ([`IsSaturated.completion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Completion.html#TauCeti.DieudonneComplex.IsSaturated.completion)). In the roadmap, a strict Dieudonné complex is one for which this map is an isomorphism.
- **Finite-length Witt operators**: the Frobenius W_{r+1}(R) → W_r(R) and Verschiebung W_r(R) → W_{r+1}(R) on truncated Witt vectors, with their projection identities ([`TruncatedWittVector.frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Frobenius.html#TruncatedWittVector.frobenius)). These are the ring-level inputs the Dieudonné algebras of CR.4.5 need.
- **Module connections** relative to an arbitrary derivation, with horizontal maps and pullback along scalar extension ([`ModuleConnection`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Basic.html#TauCeti.ModuleConnection)). This is the shared carrier that CR.1.3 owns.

### Roadmap coverage

CR.4 is partial. In CR.4.1 everything through the Bockstein comparison is proved. The derived décalage, saturation by iterated décalage and the Cartier criterion remain. CR.4.2 is complete. CR.4.3 has the cohomology computation and the completion, but not strict complexes, strict towers, the strict completion adjunction or the décalage fixed-point description. CR.4.4 has the finite Witt operators and ghost injectivity. The reduced characteristic-p statements of that item are not established here, and Witt lifting, canonical divided powers on the Verschiebung ideal and perfectoid base change are absent. CR.4.5 through CR.4.8 have not begun. CR.1 is partial only in that the ordinary connection carrier of CR.1.3 exists; curvature, de Rham complexes, PD schemes, crystalline sites and crystals are absent. CR.2, CR.3, CR.5 (the log-algebra layer), CR.6 and CR.7 are untouched, apart from a scalar Witt-vector lemma that serves CR.6's nilpotence argument.

## The frontier

- **Strict Dieudonné complexes and towers** — define strictness through M → W(M), show completions are strict, and prove the strict completion adjunction. The derived-completion half uses DerivedModuleAlgebra's completion reflector.
- **Saturation and the Cartier criterion** — build Sat(M) by iterated décalage, then derive the Cartier criterion. The Bockstein comparison and its corollary are now in hand; what remains is the saturation colimit and passing cohomology modulo p through it.
- **The rest of the Witt inputs** — injective Witt Frobenius and p-torsion-free W(R) for reduced characteristic-p R, then Witt lifting from a torsion-free Frobenius lift. Canonical divided powers on the Verschiebung ideal rely on DerivedDeRhamCohomology's PD foundations.
- **Connections, completed** — curvature, the de Rham complex of an integrable connection, and tensor, Hom and dual connections on the existing carrier.
- **Prelog rings and log structures** — CR.5:log-algebra can proceed in parallel with the crystalline layers. Its first item uses the prelog category promised by DerivedDeRhamCohomology §6.20.
