<!--tauceti-status:v1 {"roadmap":"TopologicalSheafCohomology","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"connecting-map compatibility of the module-to-abelian comparison; shifts, cones, truncations and abelian hypercohomology in 0.2","state":"partial"},{"id":"Layer 1","remaining":"connecting maps, coproducts and Mayer-Vietoris in 1.3; d1 and convergence of the internal-degree sequence and all of the Čech-degree sequence in 1.4","state":"partial"},{"id":"Layer 2","state":"done"}],"readme_sha":"a9b059fd0718236f1b220ee4dda2398a325663f5e5f30ffc28dab231389db0fa","roadmap":"TopologicalSheafCohomology","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: TopologicalSheafCohomology

This file documents the status of the TopologicalSheafCohomology roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's finite-fiber stalk theorem is done. So are the end theorems of Layers 0 and 1: the module-to-abelian cohomology comparison on any space, the Čech/derived isomorphism on compact Hausdorff spaces, and its bounded-below hypercohomology form. The internal-degree spectral sequence now has its first page identified. Still open are the compatibilities of the comparisons with connecting maps, the convergence of the internal-degree sequence, and the whole of the Čech-degree spectral sequence.

### Named results

- **The finite-fiber stalk isomorphism**: for a closed map out of a Hausdorff space whose fiber over y is finite, the canonical map from (f_*F)_y to the product of the stalks over the fiber is an isomorphism. Proper maps are closed, so this proves the TS3.5 target with no hypothesis on the target space ([`isIso_fiberStalkMap`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/FiberStalk.html#TopCat.Presheaf.isIso_fiberStalkMap)).
- **Čech cohomology is derived cohomology on compact Hausdorff spaces**: on a compact normal space, the cover-colimit Čech cohomology of a sheaf of R-modules is naturally isomorphic to RⁿΓ_R. In degree zero it is the canonical map from global sections ([`cechCohomologyIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Cech.html#TauCeti.Topology.cechCohomologyIsoRightDerivedΓ)).
- **Čech hypercohomology is bounded-below derived cohomology**: on a compact normal space, the Čech hypercohomology of a complex of module sheaves that vanishes below a fixed bound is the cohomology of its native bounded-below derived global sections, naturally in the complex ([`cechHypercohomologyIsoRightDerivedΓPlus`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/Derived.html#TauCeti.Topology.cechHypercohomologyIsoRightDerivedΓPlus), TauCeti#54247).
- **The module-to-abelian comparison**: on any topological space, the abelian group underlying RⁿΓ_R(F) is naturally the Ext-based cohomology of the underlying abelian sheaf. The comparison respects the scalar action, restriction to opens and degree zero ([`moduleCohomologyForgetComparison`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Forget.html#TauCeti.Topology.moduleCohomologyForgetComparison)).
- **Leray covers**: on a compact normal space, a finite cover whose nonempty finite intersections carry no higher cohomology of the sheaf computes the derived groups with its own Čech complex ([`homologyCechComplexIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Leray/Derived.html#TauCeti.Topology.homologyCechComplexIsoRightDerivedΓ)).

### Notable definitions and infrastructure

- **Čech cohomology as a cover colimit** ([`cechCohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Colimit.html#TauCeti.Topology.cechCohomology)): the colimit over point-neighborhood covers on an arbitrary space. Its transition maps do not depend on the refinement function. Other roadmaps use it as the TS1.2 interface.
- **Čech hypercohomology** ([`cechHypercohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology.html#TauCeti.Topology.cechHypercohomology)): the cover colimit of total Čech cohomology of a presheaf of complexes. It commutes with shifts and inverts quasi-isomorphisms of bounded-below complexes. It has a long exact sequence for coefficient sequences that are short exact on total Čech complexes.
- **The internal-degree spectral sequence** ([`cechHypercohomologySpectralSequence`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/SpectralSequence.html#TauCeti.Topology.cechHypercohomologySpectralSequence)): the page-by-page colimit over covers of the spectral sequences of the internal-degree filtrations. Its first page is the Čech cohomology of the individual terms of the complex ([`cechHypercohomologySpectralSequenceFirstPageXIso`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/SpectralSequence.html#TauCeti.Topology.cechHypercohomologySpectralSequenceFirstPageXIso)).

### Roadmap coverage

**Layer 2 is done.**

**Layer 0 is partial.** §0.1 has the constant-ring adapter, flat extension of scalars, the acyclic-resolution comparison and the module-to-abelian isomorphism. The isomorphism's compatibility with connecting homomorphisms has not been found. In §0.2, Godement totals compute bounded-below derived sections. For a general functor, the bounded-below derived functor recovers the classical derived functors on a degree-zero object, compatibly with connecting maps. Shifts, cones, truncations and the comparison with abelian hypercohomology were not found in the tree.

**Layer 1 is partial.** §1.1 is done, ordered refinement maps and the change-of-order isomorphism included, except for the orientation-line restatement. §1.2 is done. §1.3 has the isomorphism, Leray covers and degree-zero normalization. It lacks agreement with derived connecting maps, finite coproducts and Mayer–Vietoris. §1.4 has the hypercohomology comparison and the internal-degree spectral sequence, whose first-page terms are identified. The first differential, strong convergence and the Čech-degree sequence are not established.

## The frontier

- **Finishing the internal-degree spectral sequence (§1.4)**: identify d₁ with the map induced by the complex's differential. Then prove strong convergence to Čech hypercohomology from the uniform lower bound. On a fixed cover the abutment is already total Čech cohomology ([`cechTotalSpectralObjectAbutmentIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Total/SpectralObject.html#TauCeti.CategoryTheory.cechTotalSpectralObjectAbutmentIso)).
- **Connecting maps for the comparisons**: show that the Čech and derived connecting maps correspond under the compact Hausdorff isomorphism and under the module-to-abelian comparison. Both long exact sequences exist as inputs.
- **The Čech-degree spectral sequence (§1.4)**: E₂^(p,q)=H^p(X;ℋ^q(F)), with refinement maps independent of the refinement from E₂ on. The vanishing of Čech hypercohomology for locally acyclic complexes is available for passing from cohomology presheaves to their sheafifications.
- **Shifts, cones and truncations for derived sections (§0.2)**: the native shift convention, cone triangles, the truncation comparison, and the comparison with underlying abelian hypercohomology.
- **Coproducts and Mayer–Vietoris for the Čech/derived comparison (§1.3)**: these compatibilities of the constructed map have not been found. Degree-one vanishing on disjoint unions of open pieces exists, but it does not settle them.
