<!--tauceti-status:v1 {"roadmap":"CrystallineCohomology","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CR.1","remaining":"fibre products of PD schemes, crystalline sites, crystals; tensor, Hom and dual connections, stratifications; CR.1.4","state":"partial"},{"id":"Layer CR.2","state":"untouched"},{"id":"Layer CR.3","state":"untouched"},{"id":"Layer CR.4","remaining":"derived décalage, saturation, Cartier criterion; strict towers, p-completion of W(M), décalage fixed points; rest of CR.4.4; CR.4.5 onward","state":"partial"},{"id":"Layer CR.5","remaining":"étale log structures, associated log structures and charts; prelog rings come from DerivedDeRhamCohomology","state":"untouched"},{"id":"Layer CR.6","remaining":"Hyodo-Kato complexes; only a scalar Witt-vector lemma for nilpotence of monodromy exists","state":"untouched"},{"id":"Layer CR.7","state":"untouched"}],"readme_sha":"8e303c37c71f6dde1fb710c529529302730a3bb0e41b6fcc2429b87041cee642","roadmap":"CrystallineCohomology","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: CrystallineCohomology

This file documents the status of the CrystallineCohomology roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The homological part of the de Rham–Witt layer (CR.4.1–CR.4.3) is mostly in place. It runs from Dieudonné complexes and saturation through the finite quotients W_r(M) and the Bockstein comparison to the completion W(M), strict complexes and the strict completion adjunction. CR.1 has divided power schemes and connections with curvature and a de Rham complex. Crystalline sites, the Poincaré lemma, log structures, Hyodo–Kato theory and coefficients have not begun.

### Named results

- **The strict completion adjunction**: the completion W(M) of a saturated Dieudonné complex is strict, and completion is left adjoint to the inclusion of strict complexes into saturated ones (Bhatt–Lurie–Mathew, Corollaries 2.7.6 and 2.7.8; [`strictCompletionAdjunction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Completion.html#TauCeti.DieudonneComplex.strictCompletionAdjunction), [`isStrict_completion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Completion.html#TauCeti.DieudonneComplex.IsSaturated.isStrict_completion)).
- **The finite quotients compute cohomology modulo pʳ**: for saturated M, [x] ↦ [Fʳx] is a natural isomorphism from W_r(M)ⁿ to Hⁿ(M/pʳM). As a corollary, a morphism is an isomorphism on every W_r once it is one on W_1 (Bhatt–Lurie–Mathew, Proposition 2.7.1 and Corollary 2.7.4; [`verschiebungQuotientIsoHomology`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotientIsoHomology)).
- **The Bockstein comparison**: for a complex with p-torsion-free terms, reduction is a natural quasi-isomorphism from the décalage modulo p to the cohomology of M/p with the Bockstein differential (Bhatt–Lurie–Mathew, Proposition 2.4.5; [`quasiIso_quotSMulTopToBocksteinComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.html#CochainComplex.quasiIso_quotSMulTopToBocksteinComplex)).
- **Strictness as separated completeness**: a saturated complex is strict exactly when each term is separated and complete for its Verschiebung filtration. In degree 0 this recovers Example 2.5.6 ([`isStrict_iff_separated_complete`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Basic.html#TauCeti.DieudonneComplex.IsSaturated.isStrict_iff_separated_complete)).
- **The saturation criterion**: a Dieudonné complex with p-torsion-free terms is saturated exactly when its Frobenius, viewed as a map into the normalized décalage, is an isomorphism ([`isSaturated_iff_isIso_toNormalizedDecalage`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Saturated.html#TauCeti.DieudonneComplex.isSaturated_iff_isIso_toNormalizedDecalage)).

### Notable definitions and infrastructure

- **Divided power schemes**: schemes with a quasi-coherent ideal sheaf carrying restriction-compatible divided powers, together with morphisms, closed fibres, thickenings and open restriction ([`DividedPowerScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DividedPowerScheme/Basic.html#TauCeti.DividedPowerScheme)). The crystalline site will be built from these objects.
- **The de Rham complex of a connection**: module connections now have [curvature](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/DeRham.html#TauCeti.ModuleConnection.curvature) and an exterior derivative, and [the exterior derivative squares to zero exactly when the connection is integrable](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/DeRham.html#TauCeti.ModuleConnection.extDeriv_comp_extDeriv_eq_zero_iff). There is also a bracket form of flatness along derivations. This is the de Rham complex that CR.1.3 and the Poincaré lemma need.
- **Finite-length Witt operators**: Frobenius and Verschiebung on truncated Witt vectors, with their projection identities ([`TruncatedWittVector.frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Frobenius.html#TruncatedWittVector.frobenius)). These are the ring-level inputs for CR.4.4 and the Dieudonné algebras.

### Roadmap coverage

**CR.4 is partial.** CR.4.2 is complete.
- CR.4.1 is proved through the Bockstein comparison. The derived décalage, saturation by iterated décalage and the Cartier criterion are not found.
- CR.4.3 has the cohomology computation, completion, strictness and the strict completion adjunction. It lacks strict Dieudonné towers and their equivalence with strict complexes, the p-adic completeness and derived p-completion statements for W(M), and the décalage fixed-point description.
- CR.4.4 has the finite Witt operators and ghost injectivity, but not the statements for reduced rings of characteristic p, Witt lifting or the Verschiebung divided powers.
- CR.4.5–CR.4.8 have not begun.

**CR.1 is partial.**
- CR.1.1 has divided power schemes, but not their fibre products or the crystalline sites.
- CR.1.3 has connections, base change, curvature, integrability and the de Rham complex. Tensor, Hom and dual connections and stratifications were not found.
- Crystals (CR.1.2) and CR.1.4 have not begun.

**CR.2, CR.3, CR.5 (log-algebra), CR.6 and CR.7 are untouched.** The only exception is a scalar Witt-vector lemma for CR.6's nilpotence argument.

## The frontier

- **Strict towers and p-completion**: define strict Dieudonné towers, show that (W_r(M))_r is one, and prove the equivalence with strict complexes (Bhatt–Lurie–Mathew 2.6.2, 2.9.1–2.9.4). Then show that M/pʳ → W(M)/pʳ is a quasi-isomorphism and that W(M) is the derived p-completion, using DerivedModuleAlgebra's completion reflector.
- **Saturation and the Cartier criterion**: build Sat(M) by iterated décalage and pass cohomology modulo p through the colimit. With the Bockstein comparison already proved, this completes CR.4.1 and unlocks the Cartier-type case of CR.4.3.
- **Crystalline sites**: construct fibre products of divided power schemes, which are affine-locally pushouts of PD rings from DerivedDeRhamCohomology §PD.6. Then build the big and small crystalline sites.
- **The rest of the Witt inputs**: injective Witt Frobenius and p-torsion-free W(R) for reduced R of characteristic p, then Witt lifting. Canonical divided powers on the Verschiebung ideal depend on DerivedDeRhamCohomology's PD foundations.
- **Connections, completed**: tensor, Hom and dual connections on the existing carrier, and stratifications. Crystals will need these.
