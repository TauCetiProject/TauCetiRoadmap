<!--tauceti-status:v1 {"roadmap":"SmoothBundlesConnections","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"orthonormal frames as the isometric frames; B2.2 density of smooth sections in L2 in the roadmap's form; B2.3 operations and B2.4 density measures","state":"partial"},{"id":"Layer 3","remaining":"the bracket defect [sX,sY]-s[X,Y]=j(F) and the horizontal-field identity (B3.2); frame-bundle description of Levi-Civita (B3.3)","state":"partial"},{"id":"Layer 4","remaining":"closed-manifold integration-by-parts formula; connection-preserving maps over base diffeomorphisms (B4.2)","state":"partial"},{"id":"Layer 5","remaining":"Lie-group topologies on H and H0 via the arcwise subgroup theorem, Ambrose-Singer and the holonomy reduction (B5.2); reconstruction from smooth transport (B5.1)","state":"partial"},{"id":"Layer 6","remaining":"lattice local systems and affine torus bundles (B6.6); the lens-space checks of B6.4-B6.5","state":"partial"},{"id":"Layer 7","remaining":"the lens-space torsion test and holonomy of pullbacks of the Hopf bundle; Hopf curvature and Ambrose-Singer checks","state":"partial"}],"readme_sha":"fb13f623e2aff9874d01c11c86f35b96a01957eb45bd815ec569d76e932f65f2","roadmap":"SmoothBundlesConnections","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: SmoothBundlesConnections

This file documents the status of the SmoothBundlesConnections roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Connections now correspond to splittings of the Atiyah sequence, and the circle-bundle theory of Layer 6 is further along than earlier reports said: the first Chern class classifies circle bundles over compact manifolds. Holonomy groups still lack their Lie-group topologies and Ambrose–Singer. Reconstruction from transport, lattice torus bundles and the lens-space test have not begun.

### Named results

- **Ehresmann's fibration theorem**: a proper smooth submersion onto a connected base is a smooth fibre bundle with any chosen fibre as model ([`exists_contMDiffFiberBundle_of_isProperMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Submersion/EhresmannConnection/Fibration.html#Manifold.IsSubmersion.exists_contMDiffFiberBundle_of_isProperMap)).
- **The classification of principal bundles by nonabelian Čech H¹**: two bundles over one cover are isomorphic exactly when their cocycles have the same class ([`mk_coordChange_eq_mk_coordChange_iff_exists_equivariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Classification.html#TauCeti.NonabelianCechH1.mk_coordChange_eq_mk_coordChange_iff_exists_equivariant)).
- **Connections as splittings of the Atiyah sequence**: connection forms correspond bijectively to the smooth right inverses of the anchor TP/G → TB ([`connectionFormSplittingEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/AtiyahBundle/Splitting.html#TauCeti.AtiyahBundle.connectionFormSplittingEquiv)).
- **Flat connections and representations of π₁**: on a fixed bundle, the gauge class of a flat connection is determined by the conjugacy class of its holonomy ([`flatModuliHolonomy_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Gauge.html#TauCeti.PrincipalBundle.flatModuliHolonomy_injective)), and every homomorphism π₁ → G is [the holonomy of a flat connection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Representation.html#MonoidHom.holonomy_flatConnection).
- **The arcwise-connected subgroup theorem** (Kobayashi–Nomizu, Appendix 4): a subgroup of a finite-dimensional Lie group whose elements are joined to the identity by piecewise C¹ arcs inside it is an immersed Lie subgroup, whether or not it is closed ([`isImmersedLieSubgroup_of_forall_exists_isPiecewiseContMDiffOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Immersed/Arcwise.html#TauCeti.Lie.isImmersedLieSubgroup_of_forall_exists_isPiecewiseContMDiffOn)).

### Notable definitions and infrastructure

- **The Atiyah bundle.** [TP/G](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/AtiyahBundle/Basic.html#TauCeti.AtiyahBundle) is a smooth vector bundle whose sections are the invariant vector fields on P. It sits in a sequence ad(P) → TP/G → TB that is [exact](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/AtiyahBundle/Exact.html#TauCeti.AtiyahBundle.exact_adjointInclusion_anchor), with injection j(ξ) = −V_ξ. This is where the bracket defect j(F) is to be stated.
- **Parallel transport and holonomy groups.** Paths lift uniquely and horizontally ([`existsUnique_isHorizontalMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Horizontal/Lift.html#TauCeti.PrincipalBundle.IsConnectionForm.existsUnique_isHorizontalMap)). Transport is natural under bundle maps, and for flat connections it is invariant under homotopy. The resulting holonomies generate the [holonomy group](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy/Group.html#TauCeti.PrincipalBundle.holonomyGroup), which contains the restricted group as a normal subgroup.
- **The Hopf bundle with its connection.** The smooth [Hopf bundle](https://taucetiproject.org/docs/TauCeti/Topology/ComplexProjectiveSpace/Hopf/Principal.html#TauCeti.ComplexProjectiveSpace.hopfPrincipalBundle) over ℂPⁿ now carries the [connection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Hopf/Connection.html#TauCeti.ComplexProjectiveSpace.hopfConnectionForm) A_z(v) = Im⟨z, v⟩. It is the test object for B3.2, B5.2 and B6.2.

### Roadmap coverage

- **Layer 1 is done.**
- **Layers 2–4 are partial.**
  - In Layer 2, the homeomorphism from orthonormal frames onto the isometric frames was not found. Neither was density of smooth sections in L² in the roadmap's form, and B2.3–B2.4 remain unclear.
  - In Layer 3, B3.1 is done. B3.2 now has the splitting correspondence but lacks the bracket defect [sX, sY] − s[X, Y] = j(F(X, Y)). The frame-bundle description of Levi-Civita in B3.3 was not found.
  - In Layer 4, a closed-manifold integration-by-parts formula and connection-preserving maps over base diffeomorphisms were not found.
- **Layer 5 is partial.** B5.0 is done. B5.2 has the flat classification, abstract holonomy groups, countability of π₁ and now the arcwise subgroup theorem. B5.1 has not begun.
- **Layer 6 is partial.**
  - B6.0–B6.1 have good covers, sheaf acyclicity and the transition-class classification.
  - For B6.2, two circle bundles over a compact manifold [have the same transition class exactly when they have the same c₁](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothGoodCover/CircleBundle/FirstChernClass.html#TauCeti.circleBundleTransitionClass_eq_iff_lineFirstChernClass_eq), and [every integral class](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Hopf/IntegralClass.html#TauCeti.ComplexProjectiveSpace.eventually_exists_singularCohomologyMap_hopfLineFirstChernClass_eq) comes from ℂPⁿ.
  - [Rank-one Chern–Weil](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/FirstChernClass.html#TauCeti.PrincipalBundle.IsConnectionForm.areaHom_curvaturePairing_groupLieAlgebraWeight) (B6.3) is proved. For B6.4 there is a [criterion for flat connections](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/FirstChernClass.html#TauCeti.PrincipalBundle.IsConnectionForm.exists_gaugeCurvature_eq_zero_iff). For B6.5, flat circle connections modulo gauge are [closed one-forms modulo logarithmic derivatives](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/AtiyahBott/Circle/Bundle.html#TauCeti.flatModuliCircleEquivClosedFormsQuotient).
  - B6.6 was not found.
- **Layer 7 is partial.** The Hopf and torus examples are largely in place, but the lens-space torsion test is absent.

## The frontier

- **Holonomy as Lie groups (B5.2).** The arcwise subgroup theorem still has to be applied to H⁰ and H. After that come Ambrose–Singer, H⁰ as the identity component, the surjection π₁ → H/H⁰, and the holonomy reduction. The README's carrier, LieGroups' `integralSubgroup`, was not found. The theorem works with `LieSubalgebra.integralLeafSubgroup` instead.
- **The bracket defect (B3.2).** What remains is [sX, sY] − s[X, Y] = j(F(X, Y)) for the splittings that now exist, together with the horizontal-field identity and the Hopf check. The curvature of the Hopf connection has not been computed.
- **The lens-space test (Layer 7).** The c₁ machinery over compact manifolds and Tau Ceti's `LensSpace` with its fundamental group are available. Nothing has been found yet for the CW structure on L(n,1), the Bockstein comparison, or the flat connection on p*Hopf with holonomy ζ.
- **Reconstruction from transport (B5.1).** Nothing was found, not even the thin path groupoid.
- **Lattice local systems and affine torus bundles (B6.6).** Nothing matching was found.
