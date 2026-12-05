<!--tauceti-status:v1 {"roadmap":"CrystallineCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CR.1","remaining":"curvature, de Rham complexes, tensor and Hom of connections; PD schemes, crystalline sites and crystals","state":"partial"},{"id":"Layer CR.2","state":"untouched"},{"id":"Layer CR.3","state":"untouched"},{"id":"Layer CR.4","remaining":"rest of CR.4.1 (colimits, Bockstein, saturation, Cartier criterion), strict completion in CR.4.3, then CR.4.4 onward","state":"partial"},{"id":"Layer CR.5","remaining":"prelog rings and log structures, independent of the crystalline layers","state":"untouched"},{"id":"Layer CR.6","remaining":"Hyodo-Kato complexes; only a scalar Witt-vector lemma for nilpotence of monodromy exists","state":"untouched"},{"id":"Layer CR.7","state":"untouched"}],"readme_sha":"830eb9f9458fc4f771a600dcb4b89859b196bebd2f7cc294fa24c9c707a26059","roadmap":"CrystallineCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: CrystallineCohomology

This file documents the status of the CrystallineCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The homological start of the de Rham–Witt layer is in place. Dieudonné complexes, saturation, the Verschiebung, the finite quotients W_r(M) and their computation of cohomology modulo pʳ are proved, which covers most of CR.4.1, all of CR.4.2 and the opening of CR.4.3. Outside CR.4 there is only the ordinary connection carrier of CR.1.3. Crystalline sites, the Poincaré lemma, log structures, Hyodo–Kato theory and coefficients have not begun, and none of the roadmap's end theorems is yet in reach.

### Named results

- **The finite quotients compute cohomology modulo pʳ** — for a saturated Dieudonné complex M, [x] ↦ [Fʳx] is an isomorphism from W_r(M)ⁿ to Hⁿ(M/pʳM), natural in M (Bhatt–Lurie–Mathew, Proposition 2.7.1; [`verschiebungQuotientIsoHomology`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotientIsoHomology)).
- **W_1 detects isomorphisms** — a morphism of saturated Dieudonné complexes induces isomorphisms on every W_r as soon as it does on W_1, equivalently as soon as it is a quasi-isomorphism modulo p (Bhatt–Lurie–Mathew, Corollary 2.7.4; [`forall_isIso_verschiebungQuotientMap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.forall_isIso_verschiebungQuotientMap_iff)).
- **The cohomology of the décalage** — for a p-torsion-free complex M, the cohomology of the normalized décalage is Hⁿ(M) modulo its p-torsion, induced by regarding a cocycle of M as a cocycle of E_p(M) ([`homologyNormalizedDecalageEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage.html#CochainComplex.homologyNormalizedDecalageEquiv)).
- **The saturation criterion** — a Dieudonné complex with p-torsion-free terms is saturated exactly when its Frobenius, viewed as a cochain map into the normalized décalage, is an isomorphism ([`isSaturated_iff_isIso_toNormalizedDecalage`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Saturated.html#TauCeti.DieudonneComplex.isSaturated_iff_isIso_toNormalizedDecalage)).
- **The Verschiebung identities** — on a saturated complex the Verschiebung, characterised by F(Vx) = px, satisfies FV = VF = p, FdV = d and Vd = p·dV, and morphisms commute with it ([`IsSaturated.V`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Saturated.html#TauCeti.DieudonneComplex.IsSaturated.V)).

### Notable definitions and infrastructure

- **The finite Verschiebung quotients** W_r(M) = M/(im Vʳ + im dVʳ), with restriction, Frobenius and Verschiebung maps between levels ([`verschiebungQuotient`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Quotient.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotient)). The strict completion W(M) = lim W_r(M) of CR.4.3 is built from these quotients.
- **The classical décalage** η_f C inside the localization C[1/f], identified with the normalized décalage by multiplication by fⁿ in degree n ([`localizedDecalage`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Decalage/Localization.html#CochainComplex.localizedDecalage)). It gives the roadmap's η_p presentation of E_p, and works for a general element f.
- **Module connections** relative to an arbitrary derivation, with horizontal maps and pullback along scalar extension ([`ModuleConnection`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Basic.html#TauCeti.ModuleConnection)). This is the shared carrier that CR.1.3 owns and that other roadmaps' connection theories are meant to specialize.

### Roadmap coverage

CR.4 is partial. CR.4.1 has the décalage with its cohomology and η_p presentation, Dieudonné complexes, saturation and the Verschiebung identities. It still lacks commutation with filtered colimits, the Bockstein reduction, the derived décalage, the saturation functor and the Cartier criterion. CR.4.2 appears complete. CR.4.3 has its first item, the computation of cohomology modulo pʳ with its corollaries, but not completion, strict complexes, towers or the décalage fixed-point description. CR.4.4 through CR.4.8 have not begun. CR.1 is partial in the narrow sense that the ordinary connection carrier of CR.1.3 exists with horizontal maps and base change. Its curvature, de Rham complex, tensor and Hom constructions, PD schemes, crystalline sites and crystals are absent. CR.2, CR.3, CR.5 (including the log-algebra layer), CR.6 and CR.7 are untouched. The one exception is a Witt-vector scalar lemma that serves CR.6's nilpotence argument without proving any CR.6 item.

## The frontier

- **Strict completion** — CR.4.3 can now build W(M) = lim W_r(M), define strict Dieudonné complexes and towers, and prove the completion adjunction. These rest directly on the cohomology computation and the W_1 criterion now in place.
- **The rest of CR.4.1** — the Bockstein reduction, derived décalage and filtered colimits, then saturation by iterated décalage and the Cartier criterion. These are elementary given the existing décalage API.
- **Connections, completed** — curvature, the de Rham complex of an integrable connection, and tensor, Hom and dual connections on the new carrier. ComplexComparisonPartII and FormalConnectionsOpers consume these operations.
- **The Dieudonné–Manin decomposition** — the roadmap's target file states it on isocrystals over an algebraically closed field, independent of everything above. It remains an isolated headline open to anyone.
- **Prelog rings and log structures** — CR.5:log-algebra can proceed in parallel with the crystalline layers. Its first item uses the prelog category promised by DerivedDeRhamCohomology §6.20, and CR.1's PD schemes likewise wait on that roadmap's PD foundations.
