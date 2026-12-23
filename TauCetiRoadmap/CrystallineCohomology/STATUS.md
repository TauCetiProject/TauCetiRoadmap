<!--tauceti-status:v1 {"roadmap":"CrystallineCohomology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CR.1","remaining":"fibre products of PD schemes, crystalline sites, crystals; Hom and dual connections, PD stratifications; CR.1.4","state":"partial"},{"id":"Layer CR.2","state":"untouched"},{"id":"Layer CR.3","state":"untouched"},{"id":"Layer CR.4","remaining":"derived décalage, saturation, Cartier criterion; strict towers, p-completion of W(M); injective Witt Frobenius, Witt lifting; CR.4.5 onward","state":"partial"},{"id":"Layer CR.5","remaining":"monoids, prelog rings, log structures and charts on schemes, log smoothness; then the log crystalline theory","state":"untouched"},{"id":"Layer CR.6","remaining":"Hyodo-Kato complexes with Frobenius and monodromy and the comparison; only the linear-algebra nilpotence of monodromy is proved","state":"partial"},{"id":"Layer CR.7","state":"untouched"}],"readme_sha":"34aae9e62d2cafbd26939c7113dce64a2f7052f056139dc5f46394573a1d72cb","roadmap":"CrystallineCohomology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: CrystallineCohomology

This file documents the status of the CrystallineCohomology roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the homological part of the de Rham–Witt layer (CR.4.1–CR.4.3) is in place. It runs from Dieudonné complexes through the finite quotients W_r(M) and the Bockstein comparison to strict completion. CR.1 has divided power schemes and a well-developed theory of connections, and CR.6 has the linear-algebra form of nilpotence of monodromy. Crystalline sites, crystals, the Poincaré lemma, log structures, Hyodo–Kato complexes and coefficients have not begun.

### Named results

- **The strict completion adjunction**: the completion W(M) of a saturated Dieudonné complex is strict, and completion is left adjoint to the inclusion of strict complexes into saturated ones (Bhatt–Lurie–Mathew, Corollaries 2.7.6 and 2.7.8; [`strictCompletionAdjunction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Completion.html#TauCeti.DieudonneComplex.strictCompletionAdjunction), [`isStrict_completion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Completion.html#TauCeti.DieudonneComplex.IsSaturated.isStrict_completion)).
- **The finite quotients compute cohomology modulo pʳ**: for saturated M, [x] ↦ [Fʳx] is a natural isomorphism from W_r(M)ⁿ to Hⁿ(M/pʳM). It follows that a morphism is an isomorphism on every W_r once it is one on W_1 (Proposition 2.7.1 and Corollary 2.7.4; [`verschiebungQuotientIsoHomology`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotientIsoHomology)).
- **The Bockstein comparison**: for a complex with p-torsion-free terms, reduction gives a natural quasi-isomorphism from the décalage modulo p to the cohomology of M/p with the Bockstein differential (Proposition 2.4.5; [`quasiIso_quotSMulTopToBocksteinComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.html#CochainComplex.quasiIso_quotSMulTopToBocksteinComplex)).
- **Strictness as separated completeness**: a saturated complex is strict exactly when each of its terms is separated and complete for its Verschiebung filtration. In degree 0 this recovers Example 2.5.6 ([`isStrict_iff_separated_complete`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Basic.html#TauCeti.DieudonneComplex.IsSaturated.isStrict_iff_separated_complete)).
- **Nilpotence of Hyodo–Kato monodromy, linear-algebra form**: on a finite-dimensional space with invertible semilinear Frobenius φ and monodromy N satisfying Nφ = pφN, N is nilpotent of order at most the dimension ([`pow_finrank_eq_zero_of_isocrystal_monodromy`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/Monodromy/Basic.html#TauCeti.pow_finrank_eq_zero_of_isocrystal_monodromy)). Applying it to Hyodo–Kato cohomology waits on the complexes.

### Notable definitions and infrastructure

- **Divided power schemes**: schemes with a quasi-coherent ideal sheaf carrying divided powers compatible with restriction, together with their morphisms, closed fibres, thickenings and open restriction ([`DividedPowerScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DividedPowerScheme/Basic.html#TauCeti.DividedPowerScheme)).
- **Connections and their de Rham complex**: module connections have curvature and an exterior derivative, and [the derivative squares to zero exactly when the connection is integrable](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/DeRham.html#TauCeti.ModuleConnection.extDeriv_comp_extDeriv_eq_zero_iff). There are [tensor product connections](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/TensorProduct.html#TauCeti.ModuleConnection.tensor), which preserve integrability, and the [p-curvature](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature) along a derivation. Crystals and the Poincaré lemma build on these.
- **Witt-vector inputs**: [Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Frobenius.html#TruncatedWittVector.frobenius) and Verschiebung on truncated Witt vectors with their projection identities, together with the fact that [p is a nonzerodivisor in W(R) exactly when R is reduced](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Units.html#WittVector.p_mem_nonZeroDivisors_iff_isReduced), for R of characteristic p. These are ring-level inputs for CR.4.4 and the Dieudonné algebras.

### Roadmap coverage

**CR.4 is partial.** CR.4.2 is complete. CR.4.1 has the saturation criterion, the décalage cohomology and the Bockstein comparison. It lacks the derived décalage, saturation by iterated décalage and the Cartier criterion. CR.4.3 has the cohomology computation, completion, strictness and the strict completion adjunction. It lacks strict Dieudonné towers, the p-adic and derived p-completion statements for W(M), and the décalage fixed-point description. CR.4.4 has the finite Witt operators, ghost injectivity and p-torsion-freeness of W(R) for reduced R. Injectivity of Witt Frobenius, Witt lifting and divided powers on the Verschiebung ideal were not found. CR.4.5–CR.4.8 have not begun.

**CR.1 is partial.** CR.1.1 has divided power schemes but not their fibre products or the crystalline sites. CR.1.3 has connections, base change, curvature, the de Rham complex, tensor products and p-curvature, but Hom and dual connections and PD stratifications were not found. Crystals (CR.1.2) and evaluation on Witt vectors (CR.1.4) have not begun.

**CR.6 is partial** only through the linear-algebra nilpotence of monodromy and a scalar Witt-vector lemma. Hyodo–Kato complexes, their Frobenius and monodromy, and the comparison theorem have not begun.

**CR.2, CR.3, CR.5 and CR.7 are untouched.** Nothing realising log structures on schemes, charts or log smoothness was found.

## The frontier

- **Strict towers and p-completion**: define strict Dieudonné towers, show that (W_r(M))_r is one, and prove the equivalence with strict complexes (Bhatt–Lurie–Mathew 2.6.2, 2.9.1–2.9.4). Then prove that W(M) is the derived p-completion of M.
- **Saturation and the Cartier criterion**: build Sat(M) by iterated décalage and pass cohomology modulo p through the colimit. With the Bockstein comparison already in place, this completes CR.4.1 and unlocks the Cartier-type case of CR.4.3.
- **Crystalline sites**: construct fibre products of divided power schemes, which are affine-locally pushouts of PD rings from DerivedDeRhamCohomology §PD.6, then the big and small crystalline sites.
- **Connections, completed**: Hom and dual connections next to the existing tensor products, then PD stratifications. Crystals need these.
- **The rest of the Witt inputs**: injective Witt Frobenius for reduced R of characteristic p, then Witt lifting. Canonical divided powers on the Verschiebung ideal depend on DerivedDeRhamCohomology's PD foundations.
