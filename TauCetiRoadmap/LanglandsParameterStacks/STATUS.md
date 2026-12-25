<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"condensed cocycles in 0.2, Par_P and finite wild ramification in 0.3, geometric degree and Tate character 0.4, classical admissible parameters 0.5, 0.8-0.9","state":"partial"},{"id":"Layer 1","remaining":"1.3 only for the discrete tame group; 1.13 abstract; 1.14-1.15 for units and GL(V); 1.1, 1.4-1.11, 1.16-1.18 and most of 1.2 and 1.12 remain","state":"partial"},{"id":"Layer 2","remaining":"2.2 beyond linearly reductive groups, 2.3-2.6 beyond GL_n, SR.6.3 identifications for 2.7 and 2.9; 2.8 and 2.10-2.16 remain","state":"partial"},{"id":"Layer 3","remaining":"3.7 done and 3.1 lacks the rational trace-determinant bijection; 3.2-3.6 and 3.8-3.9 remain","state":"partial"},{"id":"Layer 4","remaining":"groundwork only (comodule cohomology, dual Weyl modules for GL_n); good filtrations 4.1 onward not begun","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: monoidal pullback of representations of powers and retracts over linearly reductive coalgebras","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 now has the Weil-centre theorem and the relatively discrete coefficient algebra, but there are still no condensed L-parameters. Layers 1–3 have several milestones, mostly for GL_n, for units of a ring, for linearly reductive groups, or in functor-of-points form. Layers 4–6 have only groundwork, and no good filtration has been built.

### Named results

- **The local Weil group has trivial centre**: this follows from the slimness of the absolute Galois group of a nonarchimedean local field, proved with Artin–Schreier theory in characteristic p ([`center_weilGroup_eq_bot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Center.html#TauCeti.ClassFieldTheory.center_weilGroup_eq_bot)).
- **Semisimple equals completely reducible for GL_n**: a homomorphism ρ : G → GL_n(k) is a semisimple representation exactly when every parabolic containing its image has a Levi containing a conjugate of it ([`isSemisimpleRepresentation_ofGL_iff_exists_levi`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Semisimple.html#MonoidHom.isSemisimpleRepresentation_ofGL_iff_exists_levi)).
- **Unique closed orbits in quotient fibres**: let a linearly reductive group act on an affine scheme of finite type over an algebraically closed field. Then each fibre of X → X//G contains exactly one closed orbit ([`existsUnique_isClosed_orbit_subset_preimage_projection_of_isLinearlyReductive`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Quotient/ClosedOrbit.html#TauCeti.ComoduleAlgebra.AffineQuotient.existsUnique_isClosed_orbit_subset_preimage_projection_of_isLinearlyReductive)).
- **The tame Weil–Deligne correspondence**: for units of a ring, pairs (u, F) with F u F⁻¹ = u^q and u quasi-unipotent correspond to triples (u₀, F, N) with u₀ of finite order and N nilpotent. The correspondence is equivariant and natural in the ring ([`tamePairEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Tame.html#TauCeti.tamePairEquiv)).
- **The invariant-word algebra of a free group**: for a free group of finite rank, the invariant-word algebra is isomorphic to the gauge-invariant natural functions on its cocycles. This is §2.9's check for F_n ([`freeGroupEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/InvariantWord/Comparison.html#TauCeti.InvariantWordAlgebra.freeGroupEquiv)).

### Notable definitions and infrastructure

- **Relatively discrete coefficients.** Over a noetherian profinite ring R, the [relatively discrete condensed algebra](https://taucetiproject.org/docs/TauCeti/Condensed/RelativelyDiscrete.html#TauCeti.relativelyDiscrete) of A takes S to the continuous functions S → A with values in a finitely generated submodule. It [is the pushout A_disc ⊗_{R_disc} R](https://taucetiproject.org/docs/TauCeti/Condensed/RelativelyDiscrete.html#TauCeti.isPushout_relativelyDiscrete). Condensed L-parameters will be built on it.
- **Coordinates for cocycles.** The [twisted coordinate diagram](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/CoordinateDiagram.html#TauCeti.crossedCocycleFunctor.coordinateDiagram) over marked tuples has transition maps that evaluate words on the universal cocycle and commute with gauge coactions. Its colimit corepresents the cocycles of Γ. When a scheme represents the cocycles, the gauge-invariant functions on them [are the coaction invariants](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/InvariantWord/Coaction.html#TauCeti.InvariantWordAlgebra.cocycleInvariantsEquiv). Together these give §2.9's comparison map.
- **Deformations and tame cohomology.** For GL_n, first-order deformations of ρ are [classes in H¹(G, ad ρ)](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/FirstOrder.html#TauCeti.DualNumberDeformation.equivH1). Over a field, the discrete tame group has cohomology in degrees 0 to 2 only, with [Euler characteristic zero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Tame/Resolution.html#TauCeti.TameCohomology.finrank_H0_add_finrank_H2).

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.7 are done, along with the group theory of §0.3 and the abstract part of §§0.5–0.6. §0.2 has its coefficient algebra but no condensed cocycles. A search found no Weil-group geometric degree, no Tate character and no enhancement group S_ρ. That leaves §0.4 and §§0.8–0.9 untouched; only the discretized Weil group exists.

**Layer 1 is partial.** §1.3 holds for the discrete tame group over a field. §1.13 holds abstractly, and §§1.14–1.15 for units and GL(V) parameters. §1.12 has the nilpotent-cone ideal and injective Chevalley restriction for GL_n. §1.2 has its key clopen step. Nothing for §1.1, §§1.4–1.11 or §§1.16–1.18 is complete.

**Layer 2 is partial.** §2.1 has the affine quotient of a comodule algebra with its universal property, not yet applied to parameter pieces. §2.2 holds for linearly reductive groups. §§2.3–2.6 hold for GL_n with Q = 1. §§2.7 and 2.9 are done except for their identifications with SmoothRepresentationsOfLocalGroups SR.6.3 and IntegralHeckeAndGaloisDeterminants §0.7. §2.8 and §§2.10–2.16 are not done.

**Layer 3 is partial.** It has §3.7, and §3.1 has pseudocharacters and determinants but not the rational trace–determinant bijection.

**Layers 4–6 are untouched.** Groundwork includes comodule cohomology, dual Weyl modules for GL_n, monoidal pullback of representations of powers, and retracts over linearly reductive coalgebras.

## The frontier

- **Condensed L-parameters (§0.2).** The coefficients exist. Still needed: condensed crossed cocycles with gauge and restriction to wild inertia, and identify them with lifts to Ĥ(Λ) ⋊ Q. This blocks §0.3's finite-wild pieces, §0.4 and §1.1.
- **Finishing §§2.7 and 2.9.** Identify the coordinate diagram and the comparison map with SR.6.3's finite-wild free-word cocone and excursion algebra, and with the untwisted comparison for Q = 1.
- **Geometric reductivity beyond linearly reductive groups (§2.2).** Closed-orbit classification and separation of invariant closed subsets for reductive groups in characteristic ℓ. The geometric-reductivity lemmas exist only for GL_n.
- **Scheme-level monodromy (§§1.14–1.15).** Identify the nilpotent cone with the unipotent variety, and build the Ĥ-equivariant isomorphism with Par_WD. This needs §0.4 and §1.1.
- **Good filtrations (§4.1).** Layers 4–6 depend on these.
