<!--tauceti-status:v1 {"roadmap":"TopologicalSheafCohomology","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"connecting-map compatibility of the module-to-abelian comparison; shift, cone and truncation compatibilities of bounded-below derived sections in 0.2","state":"partial"},{"id":"Layer 1","remaining":"connecting maps, coproducts and Mayer-Vietoris in 1.3; convergence of the internal-degree sequence and all of the Čech-degree sequence in 1.4","state":"partial"},{"id":"Layer 2","state":"done"}],"readme_sha":"a9b059fd0718236f1b220ee4dda2398a325663f5e5f30ffc28dab231389db0fa","roadmap":"TopologicalSheafCohomology","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: TopologicalSheafCohomology

This file documents the status of the TopologicalSheafCohomology roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three end theorems are done: Layer 2's finite-fiber stalk theorem, the module-to-abelian comparisons of Layer 0 in both their ordinary and bounded-below forms, and Layer 1's Čech/derived isomorphisms for sheaves and for bounded-below complexes on compact Hausdorff spaces. In the internal-degree spectral sequence the first page and its differential are identified. Still open: compatibility of the comparisons with connecting maps, convergence of that spectral sequence, and all of the Čech-degree spectral sequence.

### Named results

- **The finite-fiber stalk isomorphism**: for a closed map out of a Hausdorff space whose fiber over y is finite, the canonical map from (f_*F)_y to the product of the stalks over the fiber is an isomorphism. Proper maps are closed, so this proves the TS3.5 target with no hypothesis on the target space ([`isIso_fiberStalkMap`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/FiberStalk.html#TopCat.Presheaf.isIso_fiberStalkMap)).
- **Čech cohomology is derived cohomology on compact Hausdorff spaces**: on a compact normal space, the cover-colimit Čech cohomology of a sheaf of R-modules is naturally isomorphic to RⁿΓ_R, and in degree zero the isomorphism is the canonical map from global sections ([`cechCohomologyIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Cech.html#TauCeti.Topology.cechCohomologyIsoRightDerivedΓ)).
- **Čech hypercohomology is bounded-below derived cohomology**: on a compact normal space, the Čech hypercohomology of a complex of module sheaves that vanishes below a fixed bound is the cohomology of its native bounded-below derived global sections, naturally in the complex ([`cechHypercohomologyIsoRightDerivedΓPlus`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/Derived.html#TauCeti.Topology.cechHypercohomologyIsoRightDerivedΓPlus)).
- **The module-to-abelian comparison**: on any topological space, the abelian group underlying RⁿΓ_R(F) is naturally the Ext-based cohomology of the underlying abelian sheaf, compatibly with scalars, open restriction and degree zero ([`moduleCohomologyForgetComparison`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Forget.html#TauCeti.Topology.moduleCohomologyForgetComparison)). Its bounded-below form holds in the derived category: forgetting scalars from the derived global sections of a bounded-below complex of module sheaves gives the derived global sections of the underlying abelian complex ([`moduleRightDerivedΓPlusForgetComparison`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Forget/Plus.html#TauCeti.Topology.moduleRightDerivedΓPlusForgetComparison), https://git.taucetiproject.org/taucetiproject/tauceti/pulls/20147).
- **Leray's acyclicity lemma**: for any left exact functor, a bounded-below complex of acyclic objects computes the bounded-below right derived functor ([`isIso_rightDerivedFunctorPlusUnith_app_of_isRightAcyclic`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Plus/Acyclic.html#CategoryTheory.Functor.isIso_rightDerivedFunctorPlusUnith_app_of_isRightAcyclic)). It applies to flasque resolutions.

### Notable definitions and infrastructure

- **Čech cohomology as a cover colimit** ([`cechCohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Colimit.html#TauCeti.Topology.cechCohomology)): the colimit over point-neighborhood covers of an arbitrary space, with transition maps that do not depend on the refinement function.
- **The internal-degree spectral sequence** ([`cechHypercohomologySpectralSequence`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/SpectralSequence.html#TauCeti.Topology.cechHypercohomologySpectralSequence)): the page-by-page colimit over covers of the spectral sequences of the internal-degree filtrations. Its first page is the Čech cohomology of the terms of the complex, and its first differential is induced by the complex's differential ([`cechHypercohomologySpectralSequence_page_two_d_eq`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/SpectralSequence.html#TauCeti.Topology.cechHypercohomologySpectralSequence_page_two_d_eq)).
- **Bounded-below derived functors along exact functors** ([`mapDerivedCategoryPlus`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/ExactFunctor.html#CategoryTheory.Functor.mapDerivedCategoryPlus)): an exact functor induces a functor on bounded-below derived categories that commutes with taking homology. Composing with it commutes with deriving, which is how scalars are forgotten in derived global sections.

### Roadmap coverage

**Layer 2 is done.**

**Layer 0 is partial.** §0.1 has the constant-ring adapter, flat extension of scalars, the acyclic-resolution comparison and the module-to-abelian isomorphism. A search of the tree found no proof that this isomorphism respects connecting homomorphisms. §0.2 has bounded-below derived sections computed by Godement totals and by flasque complexes, the degree-zero recovery of the classical derived functors, and now the bounded-below module-to-abelian comparison. Explicit shift, cone and truncation compatibilities of derived sections were not found.

**Layer 1 is partial.** §1.1 is done except for the orientation-line restatement, and §1.2 is done. §1.3 has the isomorphism, Leray covers and degree-zero normalization. It lacks agreement with derived connecting maps, finite coproducts and Mayer–Vietoris. §1.4 has the hypercohomology comparison and the internal-degree spectral sequence with E₁ and d₁ identified. Strong convergence and the Čech-degree sequence are not established.

## The frontier

- **Convergence of the internal-degree spectral sequence (§1.4)**: prove strong convergence to Čech hypercohomology from the uniform lower bound. With d₁ identified, this is what remains of the first sequence. On a fixed cover the abutment is already total Čech cohomology ([`cechTotalSpectralObjectAbutmentIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Total/SpectralObject.html#TauCeti.CategoryTheory.cechTotalSpectralObjectAbutmentIso)).
- **Connecting maps for the comparisons**: show that the connecting maps correspond under the compact Hausdorff Čech/derived isomorphism and under the module-to-abelian comparison. Both long exact sequences already exist on each side.
- **The Čech-degree spectral sequence (§1.4)**: E₂^(p,q)=H^p(X;ℋ^q(F)), with refinement maps independent of the refinement function from E₂ on. The tree has a fixed-cover Čech-to-cohomology spectral sequence for a single abelian sheaf, but not this hypercohomology version. Vanishing for locally acyclic complexes is available for the passage to sheafified cohomology.
- **Coproducts and Mayer–Vietoris for the Čech/derived comparison (§1.3)**: neither compatibility of the constructed map has been found.
- **Shifts, cones and truncations for bounded-below derived sections (§0.2)**: no explicit comparison statements were found for Γ_R.
