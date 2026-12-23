<!--tauceti-status:v1 {"roadmap":"SpectralSequencesAndConvergencePartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the two spectral sequences of a general double complex and their convergence (1.2, 1.3); product-total forms of 1.3(c), 1.4 and 1.5","state":"partial"},{"id":"Layer 2","remaining":"horseshoe for complexes and relative horseshoe; complex forms of 2.2; Cartan–Eilenberg resolutions and hypercohomology spectral sequences (2.3–2.6)","state":"partial"},{"id":"Layer 3","remaining":"Grothendieck's criterion on D⁺ (3.1); the composite-functor spectral sequence of a complex, its low-degree sequences and naturality (3.2–3.4)","state":"partial"},{"id":"Layer 4","remaining":"Tor balance in a general monoidal abelian category; universal-coefficient, Künneth and change-of-rings spectral sequences (4.2–4.5)","state":"partial"},{"id":"Layer 5","remaining":"pairings of exact couples (5.1) and of double complexes (5.3); limit-page compatibility of filtered-complex pairings","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"b9f09b9f3829ef575634b4f1beaac70b9cc1742eca715fbf1f18af3024d96141","roadmap":"SpectralSequencesAndConvergencePartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SpectralSequencesAndConvergencePartII

This file documents the status of the SpectralSequencesAndConvergencePartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The corollaries of the double-complex layer are proved, but the two spectral sequences of a general double complex are not. Layer 2 now has the horseshoe for objects and Leray's acyclicity lemma, but no Cartan–Eilenberg resolutions or hypercohomology spectral sequences. Layers 3–5 have related results in the tree that realise only special cases or parts of their milestones, and Layer 6 has not begun.

### Named results

- **The acyclic assembly lemma**: a double complex with finite antidiagonals and exact columns or rows has an acyclic total complex, in any abelian category ([`acyclic_total_of_finite_antidiagonals`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/AcyclicAssembly.html#HomologicalComplex₂.acyclic_total_of_finite_antidiagonals)). It also holds for the direct-sum total in the half-plane case ([`acyclic_total_of_bounded`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Colimit.html#HomologicalComplex₂.acyclic_total_of_bounded)).
- **The comparison of totals**: a map that is a quasi-isomorphism on every column induces one on totals. This is proved for finite antidiagonals ([`quasiIso_total_map_of_finite_antidiagonals`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/MappingCone.html#HomologicalComplex₂.quasiIso_total_map_of_finite_antidiagonals)) and for direct-sum half-plane totals.
- **The horseshoe lemma for injective resolutions**: injective resolutions of the ends of a short exact sequence extend to a degreewise split resolution of the middle term ([`exists_injectiveResolution_horseshoe`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/Injective/Horseshoe.html#CategoryTheory.ShortComplex.ShortExact.exists_injectiveResolution_horseshoe)).
- **Leray's acyclicity lemma**: for a left exact functor `F`, a bounded-below complex of `F`-acyclic objects computes `RF` ([`isIso_rightDerivedFunctorPlusUnit_app_of_isRightAcyclic`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Acyclic.html#CategoryTheory.Functor.isIso_rightDerivedFunctorPlusUnit_app_of_isRightAcyclic)).
- **The balance of Tor over a commutative ring**: Tor computed by resolving the second variable agrees with Tor computed by resolving the first, in every degree ([`torIsoTor'`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/BalancedTor/Commutative.html#TauCeti.torIsoTor')). This is the module case of 4.1.

### Notable definitions and infrastructure

- **The product total complex** ([`totalProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Product.html#HomologicalComplex₂.totalProduct)) is the carrier that the product-total statements of 1.3–1.5 need.
- **Right acyclic objects** ([`IsRightAcyclic`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Acyclic.html#CategoryTheory.Functor.IsRightAcyclic)) are characterised by the vanishing of the classical `RⁿF`, and they are closed under extensions and retracts. Grothendieck's criterion in 3.1 is phrased in exactly these terms.
- **The comparison `Hⁿ(RF⁺(X[0])) ≅ RⁿF(X)`** ([`rightDerivedFunctorPlusHomologyIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Homology.html#CategoryTheory.Functor.rightDerivedFunctorPlusHomologyIso)) relates Mathlib's two right derived functors on objects, naturally in the object. This is 2.2(i), apart from its compatibility with natural transformations of `F`, which was not located.

### Roadmap coverage

**Layer 1 is partial.** 1.1 is done. 1.4 and 1.5 are done for finite antidiagonals and for the direct-sum half-plane case, but their product-total forms are missing. 1.2 and 1.3 have not been realised for general double complexes. The tree has spectral sequences only for first-quadrant homological `ℕ × ℕ` bicomplexes, including a [second page](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/Bicomplex/SecondPage.html#HomologicalComplex₂.columnFiltrationSpectralSequenceSecondPageXIso), and the README treats these as suppliers.

**Layer 2 is partial.** 2.1(a) and 2.2(v) are done. 2.2 is largely in place on objects: the comparison above, `R⁰F` and the [long exact sequence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/LongExactSequence.html#CategoryTheory.Functor.rightDerivedδ). Its forms for complexes were not located. 2.1(a′), 2.1(b) and 2.3–2.6 are open. The only Cartan–Eilenberg resolution is a [projective one for chain complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CartanEilenbergResolution.html#ChainComplex.cartanEilenbergResolution), which serves the Künneth spectral sequence.

**Layer 3 is partial, through variants.** `R(G ∘ F) ≅ RF ⋙ RG` [holds on unbounded derived categories](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Comp/Basic.html#CategoryTheory.Functor.rightDerivedFunctorCompIso) when `F` preserves K-injectives. A strongly convergent [spectral sequence `RᵖG(RᵠF(X)) ⇒`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Comp/SpectralSequence.html#CategoryTheory.Functor.rightDerivedCompSpectralSequence) exists for objects `X`. Grothendieck's criterion on `D⁺` and the sequence of a complex were not found.

**Layer 4 is partial.** It has Tor balance for modules, but not the general monoidal statement or the universal-coefficient and change-of-rings sequences. The README compares the existing Künneth spectral sequence against 4.3 rather than counting it as 4.3.

**Layer 5 is partial.** For submodule-filtered complexes, there are [products on every page](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/Filtered/Multiplicative.html#CochainComplex.SubmoduleFiltration.pageD_pageProduct) obeying the Leibniz rule and natural in filtered maps, but no limit-page statement. These are built on Tau Ceti's own model of the pages, and their identification with the roadmap's carrier is not established here. 5.1 and 5.3 are open.

**Layer 6 is untouched.**

## The frontier

- **Grothendieck's criterion (3.1)**: with Leray's lemma in place, the README's route is direct. Define the composition transformation on `D⁺`, then compare units at injective resolutions.
- **The two spectral sequences of a double complex (1.2, 1.3)**: filter the totals of a general cohomological double complex by columns and rows, identify the second pages, and prove convergence for finite antidiagonals and in the half-plane cases. The product-total forms of 1.3(c), 1.4 and 1.5 also need Part I's §§7.4–7.5.
- **Horseshoe for complexes and the relative horseshoe (2.1(a′), (b))**: these are the remaining inputs to injective Cartan–Eilenberg resolutions (2.3), and through them to both hypercohomology spectral sequences (2.4, 2.5).
- **Balancing Tor in a monoidal abelian category (4.1)**: the module case is done. The general statement, via `Tot(P ⊠ Q)`, remains.
- **The Bockstein exact couple (6.1)**: the [Bockstein map](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Decalage/Bockstein.html#CochainComplex.moduleCatBockstein) and its complex exist for complexes of modules. The couple, higher pages and limit page do not.
