<!--tauceti-status:v1 {"roadmap":"SmoothBundlesConnections","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bundle charts and FiberBundle structure for Ehresmann's fibration theorem (B1.5); explicit principal-bundle statement for G -\u003e G/K","state":"partial"},{"id":"Layer 2","remaining":"orthonormal frames as the isometric frames; density of smooth sections in L2; operations on L2 sections (B2.3) and density measures (B2.4)","state":"partial"},{"id":"Layer 3","remaining":"the Atiyah sequence (B3.2); remaining parts of induced connections such as the frame-bundle description of Levi-Civita (B3.3)","state":"partial"},{"id":"Layer 4","remaining":"closed-manifold integration-by-parts formula; connection-preserving maps over base diffeomorphisms (B4.2)","state":"partial"},{"id":"Layer 5","remaining":"reconstruction from smooth transport (B5.1); holonomy groups and the reduction theorem (B5.2)","state":"partial"},{"id":"Layer 6","remaining":"first Chern class via the exponential connecting map and circle-bundle classification by H2(M;Z); Chern-Weil, flat circle and torus bundles (B6.2-B6.6)","state":"partial"},{"id":"Layer 7","remaining":"the lens-space torsion test and p*Hopf holonomy computations; circle bundles and connections on the two-torus beyond flat trivial ones","state":"partial"}],"readme_sha":"fb13f623e2aff9874d01c11c86f35b96a01957eb45bd815ec569d76e932f65f2","roadmap":"SmoothBundlesConnections","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SmoothBundlesConnections

This file documents the status of the SmoothBundlesConnections roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 lacks only Ehresmann's fibration theorem, whose fibre transport is now in place, and an explicit G → G/K bundle statement. Principal connections, their gauge action and holonomy are well developed, and flat connections are classified by holonomy. The Atiyah sequence, holonomy groups, reconstruction from transport, the first Chern class of circle bundles and the lens-space test have not landed.

### Named results

- **The quotient manifold theorem**: a smooth, free, proper action has a manifold orbit space of dimension dim M − dim G, and the orbits form a principal bundle ([`exists_orbitRelQuotient_isSubmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Quotient.html#ProperSMul.exists_orbitRelQuotient_isSubmersion)). It rests on the slice theorem for proper actions ([`exists_isLinearSlice_of_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Slice/Linear.html#TauCeti.exists_isLinearSlice_of_finiteDimensional)).
- **The classification of principal bundles by nonabelian Čech H¹**: two bundles over one cover are isomorphic exactly when their cocycles have the same class ([`mk_coordChange_eq_mk_coordChange_iff_exists_equivariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Classification.html#TauCeti.NonabelianCechH1.mk_coordChange_eq_mk_coordChange_iff_exists_equivariant)).
- **Flat connections and representations of π₁**: on a fixed bundle, a gauge class of flat connections is determined by the conjugacy class of its holonomy ([`flatModuliHolonomy_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Gauge.html#TauCeti.PrincipalBundle.flatModuliHolonomy_injective)). Conversely, every homomorphism ρ : π₁ → G arises as the holonomy of the flat connection on the bundle built from ρ ([`holonomy_flatConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Representation.html#MonoidHom.holonomy_flatConnection)).
- **Fibre transport for proper submersions**: for a proper submersion onto a connected base, any fibre is carried onto any other by a diffeomorphism of the total space ([`exists_diffeomorph_image_preimage_singleton_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Flow.html#Manifold.IsSubmersion.exists_diffeomorph_image_preimage_singleton_eq)).
- **Chern's curvature integral for a Hermitian line**: over a closed oriented surface, the curvature integrates to −2π times the sum of the local degrees at the zeros of a section ([`integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/HermitianLine/Degree.html#CovariantDerivative.IsHermitianLine.integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree)).

### Notable definitions and infrastructure

- **The affine space of connections.** Connection forms exist over σ-compact bases ([`exists_isConnectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection.html#TauCeti.PrincipalBundle.exists_isConnectionForm)) and form an affine space over tensorial one-forms, the setting for gauge orbits and flat moduli.
- **Horizontal lifts and holonomy.** For a structure group modelled on a complete space, paths lift uniquely and horizontally ([`existsUnique_isHorizontalMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Horizontal/Lift.html#TauCeti.PrincipalBundle.IsConnectionForm.existsUnique_isHorizontalMap)), and transport around a loop is multiplication by the [holonomy](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy.html#TauCeti.PrincipalBundle.holonomy). For flat connections, the total space with its leaf topology covers the base.
- **The Hopf principal circle bundle.** The [Hopf bundle](https://taucetiproject.org/docs/TauCeti/Topology/ComplexProjectiveSpace/Hopf/Principal.html#TauCeti.ComplexProjectiveSpace.hopfPrincipalBundle) is smooth over ℂPⁿ, with explicit sections and transitions. It is the test object for B6.2 and the lens-space computation.

### Roadmap coverage

- **Layer 1 is partial.**
  - B1.0–B1.4 are done, and the Hopf example is done.
  - B1.5 has Ehresmann connections, their restrictions, horizontal lifts of vector fields and fibre transport over proper maps.
  - The bundle charts and the fibre-bundle structure of Ehresmann's fibration theorem were not found.
  - No separate statement that G → G/K is a principal K-bundle was found.
- **Layer 2 is partial.**
  - It has complexification, Hom bundles, Lᵖ sections, frame bundles and ad(P).
  - The homeomorphism from orthonormal frames onto the isometric frames was not found, and neither was density of smooth sections in L².
  - The state of B2.3 and B2.4 is unclear.
- **Layers 3 and 4 are partial.**
  - B3.1 is done and B3.3 is substantially there.
  - B3.2, the Atiyah sequence, is absent.
  - Most of B4.1 and B4.2 is present.
- **Layer 5 is partial.**
  - B5.0 is done.
  - B5.2 now has the classification of flat connections by holonomy and stabilizers as centralizers.
  - Holonomy groups and the reduction theorem were not found.
  - B5.1 is absent.
- **Layer 6 is partial.**
  - B6.0–B6.1 have good covers, soft-sheaf acyclicity, the exponential sequence on stalks and the classification of circle bundles on a good cover by transition classes.
  - B6.2's first Chern class via the exponential connecting map, and B6.3–B6.6, have not landed as specified.
- **Layer 7 is partial.**
  - Flat connections on the trivial circle bundle over the torus are classified up to gauge.
  - The lens-space torsion test is absent.

## The frontier

- **Ehresmann's fibration theorem (B1.5).** What remains is local product charts over coordinate balls, built by radial transport, and the assembled `FiberBundle` structure with its total-space diffeomorphism.
- **The first Chern class (B6.2).** This needs c₁ of a principal circle bundle defined through the exponential connecting map, the normalisation ⟨c₁(Hopf), [ℂP¹]⟩ = 1, and classification by H²(M; ℤ). The smooth Hopf bundle and its cocycle are now available.
- **Holonomy groups and the reduction theorem (B5.2).** Flat classification is in place, but the holonomy group, the restricted holonomy group and the reduction to the holonomy bundle are not.
- **The Atiyah sequence (B3.2).** What remains is TP/G, its exact sequence with ad(P) and TM, and the curvature as the bracket defect of a splitting.
- **Reconstruction from transport (B5.1).** This is untouched.
