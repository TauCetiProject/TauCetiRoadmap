<!--tauceti-status:v1 {"roadmap":"SpectralSequencesAndConvergencePartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the two spectral sequences of a general double complex and their convergence (1.2, 1.3); product-total forms of 1.3(c), 1.4 and 1.5","state":"partial"},{"id":"Layer 2","remaining":"horseshoe for complexes and relative horseshoe; Cartan–Eilenberg resolutions and the resolution-based hypercohomology spectral sequences (2.3–2.6)","state":"partial"},{"id":"Layer 3","remaining":"naturality and Remarque 1 in 3.1; abutment of the composite spectral sequence via t on D⁺ (3.2); low-degree sequences and naturality (3.3); 3.4","state":"partial"},{"id":"Layer 4","remaining":"Tor balance in a monoidal abelian category; universal-coefficient, Künneth and change-of-rings spectral sequences (4.2–4.5)","state":"partial"},{"id":"Layer 5","remaining":"pairings of exact couples (5.1) and of double complexes (5.3); limit-page compatibility of filtered-complex pairings","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"b9f09b9f3829ef575634b4f1beaac70b9cc1742eca715fbf1f18af3024d96141","roadmap":"SpectralSequencesAndConvergencePartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SpectralSequencesAndConvergencePartII

This file documents the status of the SpectralSequencesAndConvergencePartII roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Grothendieck's criterion, the core of 3.1, is now proved on `D⁺`, and Layer 2's results on derived functors of objects and complexes are largely in place. The two spectral sequences of a general double complex, Cartan–Eilenberg resolutions and the Bockstein spectral sequence have not been built.

### Named results

- **Grothendieck's criterion for composite functors**: for additive `F` and left exact `G`, `R(F ⋙ G) ⟶ RF ⋙ RG` is an isomorphism on `D⁺` exactly when `F` sends injectives to `G`-acyclic objects ([`isIso_rightDerivedFunctorPlusCompTrans_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Comp/Basic.html#CategoryTheory.Functor.isIso_rightDerivedFunctorPlusCompTrans_iff)).
- **Leray's acyclicity lemma**: for a left exact `F`, a bounded-below complex of `F`-acyclic objects computes `RF` ([`isIso_rightDerivedFunctorPlusUnit_app_of_isRightAcyclic`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Acyclic.html#CategoryTheory.Functor.isIso_rightDerivedFunctorPlusUnit_app_of_isRightAcyclic)). It also holds for any [adapted class](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Basic.html#CategoryTheory.Functor.isIso_rightDerivedFunctorPlusUnit_app).
- **The acyclic assembly lemma**: a double complex with finite antidiagonals and exact columns or rows has an acyclic total complex ([`acyclic_total_of_finite_antidiagonals`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/AcyclicAssembly.html#HomologicalComplex₂.acyclic_total_of_finite_antidiagonals)). The comparison of totals is proved in the same settings.
- **The horseshoe lemma for injective resolutions**: injective resolutions of the ends of a short exact sequence extend to a degreewise split resolution of the middle ([`exists_injectiveResolution_horseshoe`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/Injective/Horseshoe.html#CategoryTheory.ShortComplex.ShortExact.exists_injectiveResolution_horseshoe)).
- **The balance of Tor over a commutative ring**: resolving either variable gives the same Tor ([`torIsoTor'`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/BalancedTor/Commutative.html#TauCeti.torIsoTor')).

### Notable definitions and infrastructure

- **Right acyclic objects** ([`IsRightAcyclic`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Acyclic.html#CategoryTheory.Functor.IsRightAcyclic)) are the objects on which the classical `RⁿF` vanish for `n > 0`. Both Leray's lemma and Grothendieck's criterion are phrased in terms of them.
- **The composition transformation** ([`rightDerivedFunctorPlusCompTrans`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Comp/Basic.html#CategoryTheory.Functor.rightDerivedFunctorPlusCompTrans)) is the `t` of 3.1. It is characterised by its compatibility with the units and commutes with shifts, so it is the map through which the abutment of 3.2 is meant to be identified.
- **The product total complex** ([`totalProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Product.html#HomologicalComplex₂.totalProduct)) is the object that the product-total statements of 1.3–1.5 are about.

### Roadmap coverage

**Layer 1 is partial.** 1.1 is done. 1.4 and 1.5 are done for finite antidiagonals and for direct-sum half-plane totals, but their product-total forms are not. 1.2 and 1.3 are open: the tree's bicomplex spectral sequences are for first-quadrant `ℕ × ℕ` bicomplexes only, with a [second page](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/Bicomplex/SecondPage.html#HomologicalComplex₂.columnFiltrationSpectralSequenceSecondPageXIso).

**Layer 2 is partial.** The following are done: 2.1(a), 2.2(v), the [comparison `Hⁿ(RF⁺(X[0])) ≅ RⁿF(X)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Homology.html#CategoryTheory.Functor.rightDerivedFunctorPlusHomologyIso) of 2.2(i) on objects, the vanishing and truncation statements of 2.2(iii) for complexes, and the long exact sequence of 2.2(iv) on objects. Not located are the compatibility of 2.2(i) with natural transformations and the long exact sequence for complexes. 2.1(a′), 2.1(b), 2.3, 2.4 and 2.6 are open. The tree does contain a [hypercohomology spectral sequence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/SpectralSequence.html#CategoryTheory.Functor.rightHyperderivedSpectralSequence) `RᵖG(Hᵠ(L)) ⇒ Hᵖ⁺ᵠ(RG(L))`, which converges strongly for bounded-below `L`. It is built from truncations rather than from Cartan–Eilenberg resolutions, and it is not established here as 2.5.

**Layer 3 is partial.** In 3.1, the criterion and the uniqueness of `t` are done. The embedding condition of Remarque 1, naturality in `F` and `G`, and the exact-left-adjoint case on `D⁺` are not; that case holds [on unbounded derived categories](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Comp/Basic.html#CategoryTheory.Functor.rightDerivedFunctorCompIsoOfAdjunction). For 3.2, a strongly convergent [composite spectral sequence of a complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Comp/SpectralSequence.html#CategoryTheory.Functor.rightDerivedFunctorCompSpectralSequence), `RᵖG(Hᵠ(RF(K))) ⇒ Hᵖ⁺ᵠ(RG(RF(K)))`, exists on the unbounded derived category, along with a [one-row degeneration](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Comp/OneRow.html#CategoryTheory.Functor.rightDerivedCompObjIsoOfOneRow). Its abutment has not been identified with `R(G ∘ F)` through `t`, and the acyclic-resolution and §D7.1 comparisons are missing. 3.3 and 3.4 were not located.

**Layer 4 is partial.** Tor balance is done for modules, but not in a monoidal abelian category. 4.2, 4.4 and 4.5 are open, and the README does not count the existing Künneth sequence as 4.3.

**Layer 5 is partial.** Submodule-filtered complexes carry [products on every page](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/Filtered/Multiplicative.html#CochainComplex.SubmoduleFiltration.pageD_pageProduct). There is no limit-page statement, and 5.1 and 5.3 are open.

**Layer 6 is untouched.**

## The frontier

- **The rest of 3.1**: deduce the exact-left-adjoint case on `D⁺` from the criterion, then prove naturality in `F` and `G` and Remarque 1's embedding condition.
- **Identify the abutment in 3.2**: the existing composite spectral sequence converges to `H(RG(RF(K)))`. Transporting it along `t⁻¹` to `Rⁿ(G ∘ F)(X)` on `D⁺` and proving independence from page 2 would leave mainly the comparisons with 2.5 and §D7.1.
- **The two spectral sequences of a double complex (1.2, 1.3)**: filter general cohomological totals by columns and rows, identify the second pages and prove convergence. The product-total forms also need Part I's §§7.4–7.5.
- **Horseshoe for complexes and the relative horseshoe (2.1(a′), (b))**: these are the remaining inputs to Cartan–Eilenberg resolutions (2.3), and through them to 2.4 and 2.5.
- **The Bockstein exact couple (6.1)**: the [Bockstein map](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Decalage/Bockstein.html#CochainComplex.moduleCatBockstein) exists for complexes of modules. The couple, the higher pages and the limit page do not.
