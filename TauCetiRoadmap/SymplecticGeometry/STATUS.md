<!--tauceti-status:v1 {"roadmap":"SymplecticGeometry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"contact-line quotient-bundle calculus and exactly two coorientations","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the isotropic neighbourhood theorem for nontrivial contact lines and the twisted Legendrian neighbourhood theorem","state":"partial"},{"id":"Layer 6","remaining":"the DGFloer boundary sign adapter","state":"partial"}],"readme_sha":"c015579023636ce56caff392be469f90cc385cb26dbb373158f6825ca9ddc37a","roadmap":"SymplecticGeometry/ContactGeometry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rank-one coroot normalization and relative fixed-component and torus slice models","state":"partial"},{"id":"Layer 2","remaining":"general connected levels, equivariant Thom and Euler classes, localization and perfection","state":"partial"},{"id":"Layer 3","remaining":"torus and Kirwan convexity from the cross-section, the norm-square stratification, Kostant beyond U(n), word121 geometry","state":"partial"},{"id":"Layer 4","remaining":"level torus orbibundles, reduced-class variation and polynomial Duistermaat–Heckman densities","state":"partial"},{"id":"Layer 5","remaining":"Delzant uniqueness, the toric fibre theorem, labeled polytopes and weighted orbifold areas","state":"partial"}],"readme_sha":"15605e1cce0725c672db54d6623a291bff22766c834a4e0e0ba5e818cb80cfbd","roadmap":"SymplecticGeometry/ConvexityToric","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kodaira–Thurston non-Kähler conclusion and final Lie-subgroup matrix-model comparisons","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Lagrangian and coisotropic neighbourhoods, model form and connection independence","state":"partial"}],"readme_sha":"f7b30d951cc9f4718db96c103c5f5ca45c67e60f372834e727e7ea186cec06cf","roadmap":"SymplecticGeometry/CotangentLagrangian","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"R1","remaining":"cotangent rotations and cocycle integration without preconnectedness","state":"partial"},{"id":"R1a","remaining":"Hamiltonian path kernel, endpoint quotient topology and common-support sequence","state":"partial"},{"id":"R2","remaining":"stabilizer types versus chamber faces and Heisenberg model orbits","state":"partial"},{"id":"R2a","remaining":"CW model, integral topology, degenerate heights and remaining examples","state":"partial"},{"id":"R3","remaining":"local normal form for noncompact proper actions, normal-subgroup stages, locally free orbifolds and singular strata","state":"partial"},{"id":"R4","remaining":"non-invariant cotangent reduction with the Sternberg form and groupoid reduction","state":"partial"},{"id":"R5","remaining":"Sobolev and Coulomb slices, weak flat connections, holonomy and framed quotients","state":"partial"}],"readme_sha":"766ca5361362a37571c443103ae7e55d905e78479cdb68edaf40082acfc48f3b","roadmap":"SymplecticGeometry/HamiltonianReduction","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Williamson classification of Cartan subalgebras and invariance of type","state":"partial"},{"id":"Layer 2","remaining":"circle-family deck quotient, Chern-class comparison and uniqueness of global action–angle charts","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"periodic Kepler action flows and rank, and unconditional spherical-pendulum monodromy","state":"partial"},{"id":"Layer 5","remaining":"the area-preserving isotopy from a single map, density normalization, and the final theorem for a map","state":"partial"}],"readme_sha":"8d60563f358a94854ca3779726cdcded9a80bd50531bc0ea19db47f3a26cc636","roadmap":"SymplecticGeometry/IntegrableSystems","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: SymplecticGeometry

This file documents the status of the SymplecticGeometry roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several layers are done: cotangent phase space and correspondences, Lagrangian mechanics, and contact dynamics, normal forms, stability and symplectization. The annulus fixed-point theorem is proved for the endpoint of an area-preserving isotopy, but not yet for a single map. Every layer of reduction, convexity and toric geometry is still partial, and so are the neighbourhood theorems. Groupoid reduction has no established results in the available record.

### Named results

- **[The Poincaré–Birkhoff theorem for isotopies](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Annulus/Isotopy.html#TauCeti.exists_ne_fixedPoints_of_isotopy)**: the time-one map of a C³ area-preserving isotopy of the annulus that twists the boundary circles in opposite directions has two distinct fixed points.
- **[Duistermaat's criterion](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Liouville/Period/GlobalActionAngle.html#TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianTorusFibration.exists_injective_actionAngle_iff)**: characterizes the regular Lagrangian torus fibrations with global action–angle coordinates through globally exact period forms and the vanishing of the Lagrangian class.
- **[The Marsden–Weinstein–Meyer theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ReducedSpace.html#TauCeti.SmoothTwoForm.IsEquivariantMomentMap.existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback)**: at a regular moment value with a free, proper stabilizer action, the reduced space is smooth and carries a unique descended symplectic form.
- **[The Delzant construction](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Delzant/Quotient/Hamiltonian.html#TauCeti.Toric.IsDelzant.hamiltonianTorusData_delzantQuotientSymplecticForm)**: every Delzant polytope produces a symplectic manifold with a Hamiltonian torus action, and that manifold's [top Betti number is one](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Delzant/Quotient/Betti.html#TauCeti.Toric.IsDelzant.bettiNumber_delzantQuotient_two_mul_finrank). Uniqueness and classification are not established.
- **[The strict Legendrian neighbourhood theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/Legendrian/Neighborhood.html#TauCeti.SmoothEmbedding.exists_partialDiffeomorph_mpullback_eq_contactization)**: an embedded Legendrian has a neighbourhood on which the chosen contact form is exactly the one-jet model dz − λ.

### Notable definitions and infrastructure

- **Kirwan's principal cross-section.** The cross-section over the open Weyl chamber carries [Hamiltonian torus data](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/CrossSection/TorusAction.html#TauCeti.IsRootPlaneDecomposition.hamiltonianTorusData_crossSection), and its saturation [is G ×_T Y](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/Kirwan/Saturation.html#TauCeti.IsRootPlaneDecomposition.exists_diffeomorph_crossSection). It reduces nonabelian convexity to the torus case.
- **The orbit local model.** There is now a [tubular comparison](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Bundle/Induced/Tube.html#TauCeti.CotangentBundle.exists_partialDiffeomorph_eval₂_mfderiv_eq_balancedProductInducedForm) of the model G ×_K (𝔪* × V) with a neighbourhood of an orbit. A relative Moser theorem gives [equivariantly symplectomorphic orbit neighbourhoods](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/RelativeMoser/Orbit.html#TauCeti.SmoothTwoForm.exists_equivariant_partialDiffeomorph_mfderiv_eq) for compact groups. Together these are most of the Marle–Guillemin–Sternberg normal form.
- **The [first jets of a real line bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Contact/OneJet/Cartan.html#TauCeti.FirstJetBundle.isContactDistribution_cartanDistribution)** form a contact manifold whose Legendrian sections are exactly the first jets. It is the twisted model for Legendrians with a nontrivial contact line.

### Roadmap coverage

- **Done:** C1, C3, I3 and CG2–CG4.
- **IntegrableSystems, partial:**
  - I5 has the theorem for isotopies, but still needs the isotopy built from a single map and the density normalization.
  - I2 has Duistermaat's criterion and the Lagrangian class. It lacks the Chern-class comparison, uniqueness of global charts and the circle-family deck quotient.
  - I1 has nondegenerate points, but not Williamson's classification.
  - I4 lacks periodic Kepler flows and unconditional spherical-pendulum monodromy.
- **HamiltonianReduction, partial:** every layer is partial.
  - R2a has its Morse indices 2ℓ(w).
  - R3 gained symplectic orbit-type pieces and most of the local normal form. Singular and locally free reduction are unfinished.
  - R5 gained the central curvature class, the ineffective kernel and the finite-dimensional deformation count. Its Sobolev slices, holonomy and framed quotients are not established.
  - R1a, R4's groupoid reduction and R2's face types are open.
- **ConvexityToric, partial:** every layer is partial.
  - T3 has the principal cross-section, but not the Kirwan convexity theorem.
  - T5 has face preimages and moment-twist automorphisms, but not Delzant uniqueness.
  - T2 has a finite torus Borel construction, but not localization.
- **ContactGeometry, partial:**
  - CG1 lacks the contact-line quotient calculus.
  - CG5 lacks the line-valued isotropic and twisted Legendrian theorems. Germ theorems for hyperplane fields with prescribed first-order data are a step towards both.
  - CG6 lacks the Floer sign adapter.
- **CotangentLagrangian, partial:** C2 lacks the Kodaira–Thurston conclusion. C4 lacks the Lagrangian and coisotropic neighbourhood theorems.
- **Suspensions:** the block almost complex structure and the seam identities to every order exist. The periodic images and the horizontal-image theorem are not established.
- **Caveat:** the extraction is truncated, so some verdicts are carried forward.

## The frontier

- **The annulus theorem for a single map.** Construct an area-preserving isotopy from the identity to a boundary-preserving area-preserving diffeomorphism, and normalize an arbitrary area density.
- **Kirwan and torus convexity.** Feed the principal cross-section and the slice model into the local-to-global principle. Transport the norm-square gradient inequality to obtain the stratification.
- **The local normal form and singular reduction.** Extend the orbit relative Moser theorem from compact groups to proper actions, intertwine the moment maps, and assemble the strata of the singular quotient.
- **Delzant uniqueness.** Glue local equivariant models over faces using the moment-twist description of automorphisms, and prove the fibre theorem for toric manifolds.
- **Relative neighbourhood theorems.** Prove the line-valued isotropic and twisted Legendrian theorems in contact geometry, and Weinstein's Lagrangian neighbourhood theorem.
