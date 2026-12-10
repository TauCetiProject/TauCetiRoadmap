<!--tauceti-status:v1 {"roadmap":"TopologicalSheafCohomology","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"connecting-map compatibility of the module-to-abelian comparison; shifts, cones, truncations and abelian hypercohomology in 0.2","state":"partial"},{"id":"Layer 1","remaining":"connecting-map, coproduct and Mayer-Vietoris compatibility in 1.3; E1 and convergence of the internal-degree sequence and the whole Čech-degree sequence in 1.4","state":"partial"},{"id":"Layer 2","state":"done"}],"readme_sha":"a9b059fd0718236f1b220ee4dda2398a325663f5e5f30ffc28dab231389db0fa","roadmap":"TopologicalSheafCohomology","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: TopologicalSheafCohomology

This file documents the status of the TopologicalSheafCohomology roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's finite-fiber stalk theorem is done. The end theorems of Layers 0 and 1 are also done: the module-to-abelian cohomology comparison on any space, the Čech/derived isomorphism on compact Hausdorff spaces, and now its bounded-below hypercohomology form. Still open are the compatibilities of these comparisons with connecting maps, the convergence of the internal-degree spectral sequence, and the whole of the Čech-degree spectral sequence.

### Named results

- **The finite-fiber stalk isomorphism** — for a closed map out of a Hausdorff space whose fiber over y is finite, the canonical map from (f_*F)_y to the product of the stalks over the fiber is an isomorphism. Proper maps are closed, so this proves the TS3.5 target with no hypothesis on the target space ([`isIso_fiberStalkMap`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/FiberStalk.html#TopCat.Presheaf.isIso_fiberStalkMap)).
- **Čech cohomology is derived cohomology on compact Hausdorff spaces** — on a compact normal space, the cover-colimit Čech cohomology of a sheaf of R-modules is naturally isomorphic to RⁿΓ_R. In degree zero it is the canonical map from global sections ([`cechCohomologyIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Cech.html#TauCeti.Topology.cechCohomologyIsoRightDerivedΓ)).
- **Čech hypercohomology is bounded-below derived cohomology** — on a compact normal space, the Čech hypercohomology of a complex of module sheaves vanishing below a fixed bound is the cohomology of its native bounded-below derived global sections, naturally in the complex ([`cechHypercohomologyIsoRightDerivedΓPlus`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/Derived.html#TauCeti.Topology.cechHypercohomologyIsoRightDerivedΓPlus), TauCeti#54247).
- **The module-to-abelian comparison** — on any topological space, the abelian group underlying RⁿΓ_R(F) is naturally the Ext-based cohomology of the underlying abelian sheaf. The isomorphism matches multiplication by r with the scalar endomorphism r, and it is compatible with restriction to opens and with degree zero ([`moduleCohomologyForgetComparison`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/Forget.html#TauCeti.Topology.moduleCohomologyForgetComparison)).
- **Leray covers** — on a compact normal space, a finite cover whose nonempty finite intersections carry no higher cohomology of the sheaf computes the derived groups with its own Čech complex ([`homologyCechComplexIsoRightDerivedΓ`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Leray/Derived.html#TauCeti.Topology.homologyCechComplexIsoRightDerivedΓ)).

### Notable definitions and infrastructure

- **Čech cohomology as a cover colimit** ([`cechCohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Colimit.html#TauCeti.Topology.cechCohomology)) — the colimit over point-neighborhood covers on an arbitrary space, with transition maps that do not depend on the refinement function. Other roadmaps consume it as the TS1.2 interface.
- **Čech hypercohomology** ([`cechHypercohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology.html#TauCeti.Topology.cechHypercohomology)) — the cover colimit of total Čech cohomology of a presheaf of complexes. It commutes with shifts, inverts quasi-isomorphisms of bounded-below complexes, and has a long exact sequence for coefficient sequences that are short exact on total Čech complexes.
- **The internal-degree spectral sequence** ([`cechHypercohomologySpectralSequence`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Hypercohomology/SpectralSequence.html#TauCeti.Topology.cechHypercohomologySpectralSequence)) — the page-by-page colimit over covers of the spectral sequences of the internal-degree filtrations, with refinement maps independent of the refinement function.

### Roadmap coverage

**Layer 2 is done.** **Layer 0 is partial.** §0.1 has the constant-ring adapter and its compatibilities, flat extension of scalars, the acyclic-resolution comparison and the module-to-abelian isomorphism. Its compatibility with connecting homomorphisms is not established. In §0.2, Godement totals compute bounded-below derived sections. For a general functor, the bounded-below derived functor on a degree-zero object recovers the classical derived functors, compatibly with connecting maps. Shifts, cones, truncations and the comparison with abelian hypercohomology have not been seen. **Layer 1 is partial.** §§1.1–1.2 are done, except that the orientation-line form was not seen. §1.3 has the isomorphism, Leray covers and degree-zero normalization. It lacks agreement with derived connecting maps, finite coproducts and Mayer–Vietoris. §1.4 has the hypercohomology comparison and the internal-degree spectral sequence as a construction. The E₁ identification and strong convergence of that sequence are not established, and the Čech-degree sequence has not begun.

## The frontier

- **Connecting maps for the comparisons** — show that the Čech and derived connecting maps correspond under the compact Hausdorff isomorphism and under the module-to-abelian comparison. The general long exact sequence of derived functors and the Čech hypercohomology long exact sequence are now available as inputs.
- **E₁ and convergence of the internal-degree spectral sequence (§1.4)** — identify E₁^(p,q) with Čech^q(X;F^p), and prove strong convergence to hypercohomology using the uniform lower bound.
- **The Čech-degree spectral sequence (§1.4)** — E₂^(p,q)=H^p(X;ℋ^q(F)), with refinement-independence from E₂ onwards. The vanishing of Čech hypercohomology for locally acyclic complexes is already available for the passage from cohomology presheaves to their sheafifications.
- **Shifts, cones and truncations for derived sections (§0.2)** — the native shift convention, cone triangles, the truncation comparison, and the comparison with underlying abelian hypercohomology.
- **Orientation-line form of the ordered complex (§1.1)** — a small restatement of the order-change isomorphism, which is already proved.
