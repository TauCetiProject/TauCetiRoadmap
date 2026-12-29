<!--tauceti-status:v1 {"roadmap":"CrystallineCohomology","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CR.1","remaining":"fibre products of PD schemes, crystalline sites, crystals; PD stratifications and the PD de Rham complex; CR.1.4","state":"partial"},{"id":"Layer CR.2","state":"untouched"},{"id":"Layer CR.3","state":"untouched"},{"id":"Layer CR.4","remaining":"derived décalage, Cartier criterion; strict towers, p-completion of W(M); divided powers on the Verschiebung ideal; CR.4.5 onward","state":"partial"},{"id":"Layer CR.5","remaining":"monoids, log structures and charts on schemes, log smoothness; then the log crystalline theory","state":"untouched"},{"id":"Layer CR.6","remaining":"Hyodo-Kato complexes with Frobenius and monodromy and the comparison; only the linear-algebra nilpotence of monodromy is proved","state":"partial"},{"id":"Layer CR.7","state":"untouched"}],"readme_sha":"34aae9e62d2cafbd26939c7113dce64a2f7052f056139dc5f46394573a1d72cb","roadmap":"CrystallineCohomology","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: CrystallineCohomology

This file documents the status of the CrystallineCohomology roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The homological core of the de Rham–Witt layer is mostly in place. CR.4.1–CR.4.3 run from Dieudonné complexes through saturation, the finite quotients W_r(M) and the Bockstein comparison to strict completion, and CR.4.4 has its Witt-vector inputs apart from divided powers. CR.1 has divided power schemes and a full linear theory of connections, and CR.6 has the linear-algebra form of nilpotence of monodromy. Nothing has begun on crystalline sites, crystals, the Poincaré lemma, log structures, Hyodo–Kato complexes or coefficients.

### Named results

- **The saturation adjunction**: every Dieudonné complex M has a saturation Sat(M), built from the colimit of iterated décalages of its p-torsion-free quotient, and saturation is left adjoint to the inclusion of saturated complexes (Bhatt–Lurie–Mathew, Proposition 2.3.1 and Corollary 2.3.2; [`saturationAdjunction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Saturation.html#TauCeti.DieudonneComplex.saturationAdjunction)).
- **The strict completion adjunction**: the completion W(M) of a saturated complex is strict, and completion is left adjoint to the inclusion of strict complexes into saturated ones (Corollaries 2.7.6 and 2.7.8; [`strictCompletionAdjunction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Strict/Completion.html#TauCeti.DieudonneComplex.strictCompletionAdjunction)).
- **The finite quotients compute cohomology modulo pʳ**: for saturated M, [x] ↦ [Fʳx] is a natural isomorphism W_r(M)ⁿ ≅ Hⁿ(M/pʳM) (Proposition 2.7.1; [`verschiebungQuotientIsoHomology`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DieudonneComplex/Verschiebung/Cohomology.html#TauCeti.DieudonneComplex.IsSaturated.verschiebungQuotientIsoHomology)).
- **The Bockstein comparison**: for a complex with p-torsion-free terms, the décalage modulo p is naturally quasi-isomorphic to the cohomology of M/p with its Bockstein differential (Proposition 2.4.5; [`quasiIso_quotSMulTopToBocksteinComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.html#CochainComplex.quasiIso_quotSMulTopToBocksteinComplex)).
- **Witt lifting**: suppose A is p-torsion-free with a Frobenius lift φ, and p is a nonzerodivisor in W(R), as it is for reduced R. Then every ring map A → R lifts uniquely to a φ-equivariant map A → W(R) (Proposition 3.6.2; [`existsUnique_constantCoeff_comp_eq_and_frobenius_comp_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Frobenius/Equivariant.html#TauCeti.WittVector.existsUnique_constantCoeff_comp_eq_and_frobenius_comp_eq)).

### Notable definitions and infrastructure

- **Divided power schemes**: schemes with a quasi-coherent ideal sheaf whose divided powers are compatible with restriction, with morphisms, closed fibres, thickenings and open restriction ([`DividedPowerScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DividedPowerScheme/Basic.html#TauCeti.DividedPowerScheme)). Crystalline sites will be built from these.
- **Connections, linearly complete**: module connections have curvature, a de Rham complex, tensor products, p-curvature and base change. They now also have the [Hom connection](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Hom.html#TauCeti.ModuleConnection.hom) and the dual connection, each characterised by making evaluation horizontal. Crystals and their linear algebra need exactly this.
- **Frobenius on line bundles**: when p vanishes on S, [pulling back along the absolute Frobenius is the p-th tensor power](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor/Frobenius.html#TauCeti.AlgebraicGeometry.LineBundleClass.pullback_frobenius) on line bundles. This is the input to F(c₁(L)) = p·c₁(L) in CR.3.4.

### Roadmap coverage

**CR.4 is partial.** CR.4.2 is complete. CR.4.1 now has saturation by iterated décalage alongside the saturation criterion and the Bockstein comparison. It lacks only the derived décalage Lη_p and the Cartier criterion. CR.4.3 has the cohomology computation, completion, strictness and the strict completion adjunction. Not found: strict Dieudonné towers, p-adic completeness of W(M)ⁿ and the quasi-isomorphisms M/pʳ → W(M)/pʳ, W(M) as derived p-completion, and the décalage fixed-point description. CR.4.4 has finite Witt operators, ghost injectivity, p-torsion-freeness of W(R), injective Witt Frobenius and Witt lifting. Canonical divided powers on the Verschiebung ideal were not found, and the perfectoid finite base-change item is not established here. CR.4.5–CR.4.8 have not begun.

**CR.1 is partial.** CR.1.1 has divided power schemes but not their fibre products or the crystalline sites. CR.1.3 has connections with Hom and duals but no PD stratifications or PD de Rham complex. Crystals (CR.1.2) and evaluation on Witt vectors (CR.1.4) have not begun.

**CR.6 is partial**, but only through the linear-algebra nilpotence of monodromy. **CR.2, CR.3, CR.5 and CR.7 are untouched.** The δ_log-rings and prelog pushouts in the tree come from the prismatic side and are not Kato's log structures on schemes.

## The frontier

- **The Cartier criterion**: show that M/p → Sat(M)/p is a quasi-isomorphism for M of Cartier type. Saturation and the Bockstein comparison are both in place. The remaining step passes cohomology modulo p through the décalage colimit, and the filtered-colimit lemmas for complexes have just landed. This unlocks the Cartier-type case of CR.4.3.
- **Strict towers and p-completion**: define strict Dieudonné towers, show that (W_r(M))_r is one, and prove the equivalence with strict complexes (2.6.2, 2.9.1–2.9.4). Then prove that W(M) is the derived p-completion of M.
- **Divided powers on the Verschiebung ideal**: the identity V(x)^(k+1) = p^k·V(x^(k+1)) is in place. The structure itself depends on DerivedDeRhamCohomology's PD foundations and opens CR.4.5.
- **Crystalline sites**: construct fibre products of divided power schemes, which are affine-locally pushouts of PD rings (DerivedDeRhamCohomology §PD.6), then the big and small crystalline sites.
- **PD stratifications**: the last piece of CR.1.3 before crystals, now that Hom and dual connections exist.
