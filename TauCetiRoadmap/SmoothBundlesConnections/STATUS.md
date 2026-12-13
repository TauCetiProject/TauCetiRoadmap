<!--tauceti-status:v1 {"roadmap":"SmoothBundlesConnections","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"path lifting for general Ehresmann connections and Ehresmann's fibration theorem (B1.5); explicit principal-bundle statement for G -\u003e G/K","state":"partial"},{"id":"Layer 2","remaining":"frame-bundle reductions; density of smooth sections in L2; operations on L2 sections (B2.3) and smooth densities (B2.4)","state":"partial"},{"id":"Layer 3","remaining":"the Atiyah sequence (B3.2); remaining parts of induced connections such as the frame-bundle description of Levi-Civita (B3.3)","state":"partial"},{"id":"Layer 4","remaining":"closed-manifold integration-by-parts formula; connection-preserving maps over base diffeomorphisms (B4.2)","state":"partial"},{"id":"Layer 5","remaining":"reconstruction from smooth transport (B5.1); holonomy groups, reduction theorem and flat classification (B5.2)","state":"partial"},{"id":"Layer 6","remaining":"integer-sheaf Cech comparisons (B6.1); first Chern class and circle-bundle classification, Chern-Weil, flat circle and torus bundles (B6.2-B6.6)","state":"partial"},{"id":"Layer 7","remaining":"the lens-space torsion test and p*Hopf holonomy computations; circle bundles and connections on the two-torus beyond flat trivial ones","state":"partial"}],"readme_sha":"fb13f623e2aff9874d01c11c86f35b96a01957eb45bd815ec569d76e932f65f2","roadmap":"SmoothBundlesConnections","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: SmoothBundlesConnections

This file documents the status of the SmoothBundlesConnections roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's quotient, classification and slice theorems are in place; only Ehresmann's fibration theorem is still missing there. Principal connections are much further along than the last snapshot recorded: existence, the affine structure, local potentials, gauge action, horizontal lifts and holonomy are all present. The Atiyah sequence, holonomy groups, flat classification, Chern–Weil theory for circle bundles and the lens-space acceptance test have not landed.

### Named results

- **The slice theorem** — every point of a proper action of a finite-dimensional Lie group has a linear slice, whose tube G ×_K V maps diffeomorphically onto a neighbourhood of the orbit ([`exists_isLinearSlice_of_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Slice/Linear.html#TauCeti.exists_isLinearSlice_of_finiteDimensional), [`exists_partialDiffeomorph_smul_of_eventually`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Slice/Tube.html#TauCeti.BalancedProduct.exists_partialDiffeomorph_smul_of_eventually)).
- **The quotient manifold theorem** — a smooth, free, proper action has a manifold orbit space of dimension dim M − dim G, with orbits forming a principal bundle ([`exists_orbitRelQuotient_isSubmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/GroupAction/Quotient.html#ProperSMul.exists_orbitRelQuotient_isSubmersion)).
- **The classification of principal bundles by nonabelian Čech H¹** — two bundles over one cover are isomorphic exactly when their cocycles have the same class ([`mk_coordChange_eq_mk_coordChange_iff_exists_equivariant`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Classification.html#TauCeti.NonabelianCechH1.mk_coordChange_eq_mk_coordChange_iff_exists_equivariant)).
- **Existence and uniqueness of horizontal lifts** — for a connection form on a bundle whose group is modelled on a complete space, paths lift uniquely and horizontally through any initial point ([`existsUnique_isHorizontalMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Horizontal/Lift.html#TauCeti.PrincipalBundle.IsConnectionForm.existsUnique_isHorizontalMap)), and transport around a loop is multiplication by the [holonomy](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy.html#TauCeti.PrincipalBundle.holonomy).
- **Chern's curvature integral for a Hermitian line** — over a closed oriented surface, curvature integrates to −2π times the sum of local degrees at a section's zeros ([`integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/HermitianLine/Degree.html#CovariantDerivative.IsHermitianLine.integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_sum_degree)).

### Notable definitions and infrastructure

- **The affine space of connections.** Connection forms exist over σ-compact bases ([`exists_isConnectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection.html#TauCeti.PrincipalBundle.exists_isConnectionForm)) and form an affine space over tensorial one-forms ([`isConnectionForm_iff_isAdTensorialForm_sub`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Affine.html#TauCeti.PrincipalBundle.IsConnectionForm.isConnectionForm_iff_isAdTensorialForm_sub)). This is the setting for curvature change, gauge orbits and deformation cohomology.
- **Induced covariant derivatives.** [`AssociatedBundle.covariantDerivative`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative.html#TauCeti.AssociatedBundle.covariantDerivative) connects principal connections to Mathlib's vector-bundle covariant derivatives, with local expressions, parallel invariant sections and induced curvature.
- **The Maurer–Cartan equation.** [`mextDeriv_leftMaurerCartanForm_apply`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/MaurerCartan/Equation.html#TauCeti.mextDeriv_leftMaurerCartanForm_apply) makes the trivial connection and pure-gauge potentials flat. B5's flat bundles will need this.

### Roadmap coverage

**Layer 1 is partial**:

- B1.0–B1.4 are done. B1.4 has the slice theorem, [invariant metrics for compact actions](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Invariant.html#TauCeti.exists_contMDiffRiemannianMetric_inner_mfderiv), and homogeneous spaces G/K as manifolds with [submersive projection](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Quotient.html#Subgroup.isSubmersion_quotientMk). I did not find a separate statement that G → G/K is a principal K-bundle.
- B1.5 has Ehresmann connections but no path lifting for general Ehresmann connections and no fibration theorem.

**Layer 2 is partial.** It has complexification, tensor and complex Hom bundles, Lᵖ sections, frame bundles, extension of structure group and ad(P). Density of smooth sections in L² was not found, and B2.3–B2.4 are unclear.

**Layers 3–5 are partial:**

- B3.1 is done, including local potentials that [glue uniquely](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/LocalPotential.html#TauCeti.PrincipalBundle.existsUnique_isConnectionForm_mpullback_eq). B3.3 is substantially there. B3.2 is absent.
- Most of B4.1 is in place, including [Bianchi](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Gauge/Bianchi.html#TauCeti.gaugeCovariantExtDeriv_gaugeCurvature). Most of B4.2 is too: the gauge action on connections and curvature, and stabilizers.
- B5.0 is done. B5.1 is absent. B5.2 has only the fact that a connection's [stabilizer centralizes its holonomy](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection/Holonomy.html#TauCeti.PrincipalBundle.IsConnectionForm.commute_holonomy_of_mem_gaugeStabilizer).

**Layer 6 is partial:**

- B6.0–B6.1 have good covers, [soft-sheaf acyclicity](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Soft.html#TopCat.Sheaf.IsSoft.subsingleton_H_of_pos), the [kernel of the exponential sequence](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sheaf/Smooth/Exponential.html#TauCeti.smoothSheafAddCommGroup.coeAddCircle_app_eq_zero_iff) and Čech acyclicity of smooth functions.
- Circle bundles on a good cover are [classified by transition classes](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothGoodCover/CircleBundle.html#TauCeti.SmoothGoodCover.transitionClass_mk_coordChange_eq_iff_exists_equivariant).
- B6.2–B6.6 have not landed as specified.

**Layer 7 is partial.** Flat connections on the trivial circle bundle over the torus are classified up to gauge; the lens-space torsion test is absent.

## The frontier

- **Ehresmann's fibration theorem (B1.5).** Horizontal lifts on maximal intervals for arbitrary Ehresmann connections, radial transport over coordinate balls, and the bundle charts for a proper surjective submersion.
- **The Atiyah sequence (B3.2).** Build TP/G, its exact sequence with ad(P) and TM, and the bracket defect of a splitting given by curvature. Connections and curvature are all in place.
- **Holonomy groups and flat connections (B5.2).** Based holonomy and its identities exist. What remains is the holonomy group, the reduction theorem, and the classification of flat connections by representations of π₁.
- **The first Chern class (B6.2).** Define c₁ through the exponential connecting map. Then prove ⟨c₁(Hopf), [ℂP¹]⟩ = 1 and the classification of circle bundles by H²(M; ℤ). The transition-class classification on good covers is the nearest supplier.
- **Reconstruction from transport (B5.1).** This is untouched, and Schreiber–Waldorf's dictionary needs B5.0's transport for smooth path families.
