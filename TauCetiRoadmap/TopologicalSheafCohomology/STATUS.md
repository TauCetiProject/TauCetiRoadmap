<!--tauceti-status:v1 {"roadmap":"TopologicalSheafCohomology","to_sha":"1fb0789b2d6f20cffded6f99a9f4739c45dbb791","ts":"2026-12-02T03:34:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"connecting-map compatibility of the module-to-abelian comparison; shifts, cones, truncations and abelian hypercohomology in 0.2","state":"partial"},{"id":"Layer 1","remaining":"connecting-map, coproduct and Mayer-Vietoris compatibility of the 1.3 isomorphism; general hypercohomology comparison and both spectral sequences of 1.4","state":"partial"},{"id":"Layer 2","state":"done"}],"readme_sha":"a9b059fd0718236f1b220ee4dda2398a325663f5e5f30ffc28dab231389db0fa","roadmap":"TopologicalSheafCohomology","to_sha":"1fb0789b2d6f20cffded6f99a9f4739c45dbb791"}-->
# Status: TopologicalSheafCohomology

This file documents the status of the TopologicalSheafCohomology roadmap up until `1fb0789` (2026-12-02T03:34:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's finite-fiber stalk theorem is done, and so are the end theorems of Layers 0 and 1: the module-to-abelian cohomology comparison on any space and the Čech/derived isomorphism on compact Hausdorff spaces. Their compatibility with connecting maps remains open. The bounded-below material is partial. Godement totals compute derived sections, and Čech hypercohomology exists with its flasque case, but the general hypercohomology comparison and both spectral sequences have not begun.

### Named results

- **The finite-fiber stalk isomorphism** — for a closed map out of a Hausdorff space whose fiber over y is finite, the canonical map from (f_*F)_y to the product of the stalks over the fiber is an isomorphism. Proper maps are closed, so this proves the TS3.5 target with no hypothesis on the target space ([`isIso_fiberStalkMap`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/FiberStalk.html#TopCat.Presheaf.isIso_fiberStalkMap)).
- **Čech cohomology is derived cohomology on compact Hausdorff spaces** — on a compact normal space, cover-colimit Čech cohomology of a sheaf of R-modules is naturally isomorphic to RⁿΓ_R, and in degree zero it is the canonical map from global sections ([`cechCohomologyIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Cech.html#TauCeti.Topology.cechCohomologyIsoRightDerivedΓ)).
- **Leray covers** — a finite cover of a compact normal space on whose nonempty finite intersections the sheaf has no higher cohomology computes the derived groups by its own Čech complex ([`homologyCechComplexIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Leray/Derived.html#TauCeti.Topology.homologyCechComplexIsoRightDerivedΓ)).
- **The module-to-abelian comparison** — on any topological space, the abelian group underlying RⁿΓ_R(F) is naturally the Ext-based cohomology of the underlying abelian sheaf. The isomorphism matches multiplication by r with the scalar endomorphism r, and it is compatible with restriction to opens and degree zero ([`moduleCohomologyForgetComparison`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Forget.html#TauCeti.Topology.moduleCohomologyForgetComparison)).
- **Bounded-below derived sections from Godement totals** — for a complex of module sheaves vanishing below a fixed bound b, the sections of the totalized Godement resolution compute the native bounded-below derived global sections, naturally in the complex ([`rightDerivedΓPlusIsoGodementTotalAt`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Godement/Total.html#TauCeti.Topology.rightDerivedΓPlusIsoGodementTotalAt)).

### Notable definitions and infrastructure

- **Čech cohomology as a cover colimit** ([`cechCohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Colimit.html#TauCeti.Topology.cechCohomology)) — the colimit over point-neighborhood covers on an arbitrary space, with refinement-independent transition maps. It is the TS1.2 interface consumed downstream.
- **Čech hypercohomology** ([`cechHypercohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology.html#TauCeti.Topology.cechHypercohomology)) — the cover colimit of total Čech cohomology of a presheaf of complexes, with refinement prisms and shift compatibility. On compact spaces it already agrees with section cohomology for flasque complexes, which makes it the carrier §1.4 needs.
- **Acyclic resolutions compute derived functors** ([`rightDerivedIsoOfResolution`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/AcyclicResolution.html#CategoryTheory.Functor.rightDerivedIsoOfResolution)) — a resolution by objects adapted to a functor computes its right derived functors. This lets the Godement sections compute RⁿΓ_R, the step that all of the comparisons above rely on.

### Roadmap coverage

**Layer 2 is done.** **Layer 0 is partial.** In §0.1 the constant-ring adapter, its stalk and restriction-of-scalars compatibilities, flat extension of scalars, the acyclic-resolution comparison and the module-to-abelian isomorphism are all in place. Compatibility with connecting homomorphisms is not established. In §0.2 the Godement-total computation of bounded-below derived sections is done. Comparisons for shifts, cones and truncations, and with abelian hypercohomology, are not. **Layer 1 is partial.** §§1.1–1.2 are done, including order-change and ordered refinement maps; the orientation-line form was not seen. §1.3 has the isomorphism, the Leray-cover statement and degree-zero normalization. It lacks agreement with derived connecting maps, finite coproducts and Mayer–Vietoris. §1.4 has the hypercohomology carrier and its flasque case only.

## The frontier

- **Connecting maps for the two comparisons** — show that the Čech long exact sequence's connecting map and the native derived one correspond under the compact Hausdorff isomorphism, and likewise under the module-to-abelian comparison. Then add the remaining §1.3 compatibilities: restriction, finite coproducts and Mayer–Vietoris.
- **Hypercohomology equals bounded-below derived sections (§1.4)** — extend the flasque case to every complex with a uniform lower bound, presumably by combining it with the Godement-total computation of §0.2.
- **The two hypercohomology spectral sequences (§1.4)** — the internal-degree and Čech-degree filtrations, their pagewise colimits over covers and strong convergence. None of this has started.
- **Shifts, cones and truncations for derived sections (§0.2)** — the native shift convention, cone triangles, truncation comparison and the comparison with underlying abelian hypercohomology.
- **Orientation-line form of the ordered complex (§1.1)** — a small remaining restatement. The order-change isomorphism it would repackage is already proved.
