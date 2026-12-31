<!--tauceti-status:v1 {"roadmap":"SmoothBundlesConnections","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"orthonormal frames as the isometric frames; B2.2 density of smooth sections in L2 in the roadmap's form; B2.3 operations and B2.4 density measures","state":"partial"},{"id":"Layer 3","remaining":"connections as splittings of the Atiyah sequence and the bracket defect j(F) (B3.2); frame-bundle description of Levi-Civita (B3.3)","state":"partial"},{"id":"Layer 4","remaining":"closed-manifold integration-by-parts formula; connection-preserving maps over base diffeomorphisms (B4.2)","state":"partial"},{"id":"Layer 5","remaining":"immersed Lie topologies on holonomy groups, Ambrose-Singer and the holonomy reduction (B5.2); reconstruction from smooth transport (B5.1)","state":"partial"},{"id":"Layer 6","remaining":"first Chern class via the exponential connecting map and classification by H2(M;Z); Chern-Weil, flat circle and torus bundles (B6.2-B6.6)","state":"partial"},{"id":"Layer 7","remaining":"the lens-space torsion test and pullback-of-Hopf holonomy computations; torus circle bundles beyond flat trivial ones","state":"partial"}],"readme_sha":"fb13f623e2aff9874d01c11c86f35b96a01957eb45bd815ec569d76e932f65f2","roadmap":"SmoothBundlesConnections","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: SmoothBundlesConnections

This file documents the status of the SmoothBundlesConnections roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done now that Ehresmann's fibration theorem and the bundle G → G/K have landed. The Atiyah sequence and holonomy groups have begun, but only as far as exactness and abstract subgroups. Reconstruction from transport, the first Chern class of circle bundles and the lens-space test have not begun.

### Named results

- **Ehresmann's fibration theorem**: a proper smooth submersion onto a connected base is a smooth fibre bundle with any chosen fibre as model, and its charted total space is diffeomorphic to the source ([`exists_contMDiffFiberBundle_of_isProperMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Fibration.html#Manifold.IsSubmersion.exists_contMDiffFiberBundle_of_isProperMap)).
- **The quotient manifold theorem**: a smooth, free, proper action has a manifold orbit space of dimension dim M − dim G, and the orbits form a principal bundle ([`exists_orbitRelQuotient_isSubmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Quotient.html#ProperSMul.exists_orbitRelQuotient_isSubmersion)).
- **The classification of principal bundles by nonabelian Čech H¹**: two bundles over one cover are isomorphic exactly when their cocycles have the same class ([`mk_coordChange_eq_mk_coordChange_iff_exists_equivariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Classification.html#TauCeti.NonabelianCechH1.mk_coordChange_eq_mk_coordChange_iff_exists_equivariant)).
- **Flat connections and representations of π₁**: on a fixed bundle, a gauge class of flat connections is determined by the conjugacy class of its holonomy ([`flatModuliHolonomy_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Gauge.html#TauCeti.PrincipalBundle.flatModuliHolonomy_injective)). Conversely, every homomorphism π₁ → G is the holonomy of a flat connection ([`holonomy_flatConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Representation.html#MonoidHom.holonomy_flatConnection)).
- **Chern's curvature integral for a Hermitian line**: over a closed oriented surface, the curvature integrates to −2π times the sum of the local degrees at the zeros of a section ([`integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/HermitianLine/Degree.html#CovariantDerivative.IsHermitianLine.integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree)).

### Notable definitions and infrastructure

- **The Atiyah bundle.** [TP/G](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/AtiyahBundle/Basic.html#TauCeti.AtiyahBundle) is a smooth vector bundle whose sections are the invariant vector fields on P. It sits in a sequence ad(P) → TP/G → TB that is [exact in the middle](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/AtiyahBundle/Exact.html#TauCeti.AtiyahBundle.exact_adjointInclusion_anchor), with injection −V_ξ.
- **Horizontal lifts and holonomy groups.** Paths lift uniquely and horizontally ([`existsUnique_isHorizontalMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Horizontal/Lift.html#TauCeti.PrincipalBundle.IsConnectionForm.existsUnique_isHorizontalMap)). The resulting holonomies generate the [holonomy group](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Group.html#TauCeti.PrincipalBundle.holonomyGroup), which contains the restricted group as a normal subgroup. That restricted group is trivial for flat connections.
- **The Hopf principal circle bundle.** The [Hopf bundle](https://taucetiproject.org/docs/TauCeti/Topology/ComplexProjectiveSpace/Hopf/Principal.html#TauCeti.ComplexProjectiveSpace.hopfPrincipalBundle) is smooth over ℂPⁿ, with explicit sections and transitions. It is the test object for B6.2.

### Roadmap coverage

- **Layer 1 is done.** B1.0–B1.5 and the Hopf example are all in place. Only the ℝ × ℝ incomplete-transport check was not found.
- **Layer 2 is partial.**
  - It has complexification, Hom and tensor bundles, Lᵖ sections, frame bundles and ad(P).
  - The homeomorphism from orthonormal frames onto the isometric frames was not found.
  - Density of smooth sections in L² appears only through Sobolev work on closed manifolds.
  - The state of B2.3 and B2.4 is unclear.
- **Layer 3 is partial.**
  - B3.1 is done.
  - B3.2 has TP/G, its sections and exactness. The correspondence between connections and splittings is missing, and so is the bracket defect j(F).
  - B3.3 is substantially there, now including connections induced on direct summands. The frame-bundle description of Levi-Civita was not found.
- **Layer 4 is partial.** Most of B4.1–B4.2 is present. A closed-manifold integration-by-parts formula was not found, and neither were connection-preserving maps over base diffeomorphisms.
- **Layer 5 is partial.**
  - B5.0 is done.
  - B5.2 has the flat classification, abstract holonomy groups and the [countability of π₁ of a manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Topology.html#ModelWithCorners.countable_fundamentalGroup).
  - B5.1 has not begun.
- **Layers 6 and 7 are partial.**
  - Layer 6 has good covers, soft-sheaf acyclicity, the exponential sequence on stalks and the transition-class classification of circle bundles.
  - B6.2–B6.6 have not landed as specified.
  - Flat connections on the trivial torus circle bundle are classified. The lens-space torsion test is absent.

## The frontier

- **The Atiyah sequence (B3.2).** What remains is the correspondence between connections and smooth splittings s(X) = X^h, with ω(j ξ) = −ξ, and the bracket defect [s X, s Y] − s[X, Y] = j(F(X, Y)). An Ehresmann-level identity, [curvature as the failure of horizontal lifts to preserve brackets](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Curvature.html#TauCeti.IsEhresmannConnection.coe_curvature_eq_mlieBracket_horizontalLiftField_sub), is already available.
- **Holonomy as Lie groups (B5.2).** What remains is the immersed Lie-group topologies on H and H⁰, Ambrose–Singer, H⁰ as the identity component, the surjection π₁ → H/H⁰, and the holonomy reduction. LieGroups' `integralSubgroup`, the carrier the README names, was not found.
- **The first Chern class (B6.2).** This needs c₁ of a principal circle bundle through the exponential connecting map, the normalisation ⟨c₁(Hopf), [ℂP¹]⟩ = 1, and classification by H²(M; ℤ).
- **Reconstruction from transport (B5.1).** Nothing was found, not even the thin path groupoid.
- **The lens-space test (Layer 7).** This waits on B6.2 and on holonomy computations for pullbacks of the Hopf bundle.
