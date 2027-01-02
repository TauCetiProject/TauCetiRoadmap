<!--tauceti-status:v1 {"roadmap":"SemiRiemannianFoundations","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"weak-metric criterion (§2.4); Hölder preservation and PDE comparison (§2.3); transport composition and dependence (§2.1); bundle pairing core (§2.2); model independence (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"locally Lipschitz flow (§3.2); affine naturality and connection families (§3.3); Lipschitz normal neighbourhoods and the C^{1,1} Gauss lemma (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Gauss, Codazzi and Ricci curvature equations at every signature, with the ε hypersurface formulas","state":"partial"},{"id":"Layer 5","remaining":"Jacobi fields, energy variations and index form for a general connection; operator Riccati identity","state":"untouched"}],"readme_sha":"51bbbae8b007d3bba1fe348d1792fae2f786d471b23076ae4d8f534d2f38eff6","roadmap":"SemiRiemannianFoundations","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: SemiRiemannianFoundations

This file documents the status of the SemiRiemannianFoundations roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline theorem, the Levi-Civita connection with regularity, is complete, and so is Layer 1. Layer 2's curvature theory is finished at every signature. Layer 3 reaches convex neighbourhoods and the smooth Gauss lemma, but the second and third headline theorems, the locally Lipschitz flow and the `C^{1,1}` Gauss lemma, are open. Layer 4 has its first-order immersion theory without the curvature equations. Layer 5 has not begun.

### Named results

- **The Levi-Civita theorem** — a strong nondegenerate metric of class `C^{l+1}` and any signature on a Banach manifold has a torsion-free, metric-compatible covariant derivative of class `C^l` ([`exists_leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.exists_leviCivitaConnection)), unique for any metric, strong or weak.
- **Whitehead's theorem** — for a `C¹` connection on a smooth Hausdorff manifold without boundary, every point has arbitrarily small convex normal neighbourhoods ([`exists_isConvexNormal_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Convex.html#CovariantDerivative.exists_isConvexNormal_subset)), in which the geodesic joining two points is unique and [depends `C^n` on its endpoints](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Convex.html#CovariantDerivative.IsConvexNormal.contMDiffOn_exp_smul_log) for a `C^n` connection.
- **The semi-Riemannian Gauss lemma** — for a `C²` Levi-Civita connection of any signature, `g(d(exp_p)_v v, d(exp_p)_v w) = g_p(v, w)` ([`apply_mfderivExp_radial`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Gauss.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLeviCivitaConnection.apply_mfderivExp_radial)), and on a normal neighbourhood [`dq = 2g(P, ·)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Gauss.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLeviCivitaConnection.mvfderiv_normalQuadratic).
- **Schur's theorem at every signature** — on a preconnected manifold of dimension at least three, pointwise constant sectional curvature on nondegenerate planes is constant ([`eq_of_forall_hasSectionalCurvatureAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Curvature/Schur.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsMetricCompatible.eq_of_forall_hasSectionalCurvatureAt)), via the [contracted Bianchi identity `2 div Ric = dS`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Curvature/ContractedBianchi.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsMetricCompatible.two_smul_divergenceBilinearTensor_ricciTensor_eq_mvfderiv_scalarCurvature).
- **The Gauss formula and Weingarten equation** — along a `C²` map with strong induced form, the ambient derivative of `df Y` is the induced derivative plus the second fundamental form ([`alongMap_mfderiv_eq_mfderiv_add_secondFundamentalForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Immersion/InducedConnection.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLeviCivitaConnection.alongMap_mfderiv_eq_mfderiv_add_secondFundamentalForm)), with the shape operator given by the [Weingarten equation](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Immersion/SecondFundamentalForm.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.apply_alongMap_mfderiv_of_eventually_mem).

### Notable definitions and infrastructure

- **Normal domains and the logarithm.** A [normal domain](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Normal.html#CovariantDerivative.IsNormalDomain) carries the exponential and its logarithm as an [open partial homeomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Normal.html#CovariantDerivative.IsNormalDomain.toOpenPartialHomeomorph).
- **The tangent–normal splitting of an immersion.** Where the induced form is strong, the ambient tangent space [splits orthogonally](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Immersion/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.isCompl_range_orthogonalNormalSpace) and the signatures add. Layer 4 is built on it.
- **Hölder classes and Lipschitz Christoffel symbols.** [`C^{n,α}_loc` metrics](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Holder.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLocallyCkHolder) are defined chartwise. For a `C^{1,1}` metric they give [locally Lipschitz Christoffel symbols](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Holder.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLocallyCkHolder.locallyLipschitzOn_christoffelSecondKindWithin_chartMetric), which are the input the Lipschitz flow needs.

### Roadmap coverage

- **Layer 1 is done.**
- **Layer 2 is partial, with most of it done.**
  - §2.5 is done, including the contracted Bianchi identity, Schur, and the conformal and product laws.
  - §2.6 is done. Semi-Riemannian warped products have their [Levi-Civita connection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/WarpedProd.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLeviCivitaConnection.tangentSpaceProdEquiv_cov_warpedProdTangentSpace_prodVectorField), curvature, Ricci and scalar curvature.
  - §2.2 now has pullback of metrics. The bundle-level pairing core is not established here.
  - §2.1 has local connection forms, parallel sections in a chart and metric preservation, but not transport with composition, reversal and smooth dependence.
  - §2.3 lacks preservation of Hölder classes under constructions and the comparison with the PDE roadmap. §2.4 lacks the weak-metric existence criterion. §2.7 lacks independence of the boundaryless model.
- **Layer 3 is partial.**
  - §3.1 is done.
  - §3.2 is done for `C¹` connections, but not for locally Lipschitz ones.
  - §3.3 has `C^n` regularity of the flow and exponential, but naturality under affine maps and dependence on connection families were not found.
  - §3.4 has normal domains, convex neighbourhoods and the smooth Gauss lemmas. It lacks bi-Lipschitz neighbourhoods for Lipschitz connections, the `C^{1,1}` Gauss lemma and the normal-coordinate vanishing of Christoffel symbols.
- **Layer 4 is partial.** It has the induced metric and connection, the second fundamental form, shape operator, normal connection, and the Gauss and Weingarten formulas. The Gauss, Codazzi and Ricci curvature equations and the `ε` hypersurface formulas were not found.
- **Layer 5 is untouched.** Beyond variation-field product rules, Jacobi fields, the index form and the Riccati identity exist only in the Riemannian setting.

## The frontier

- **The locally Lipschitz flow (§3.2).** Define locally Lipschitz chart coefficients intrinsically and extend uniqueness and the maximal flow to them. This completes the second headline theorem.
- **The `C^{1,1}` Gauss lemma (§3.4).** Prove the bi-Lipschitz normal neighbourhoods and that `q` is `C^{1,1}` with `dq = 2g(P, ·)`. This waits on the Lipschitz flow.
- **Gauss–Codazzi–Ricci at every signature (§4.1).** The second fundamental form, shape operator and normal connection are ready, so what remains is the curvature equations with the `ε` hypersurface formulas.
- **Jacobi fields of a connection (§5.1).** The exponential map, radial variation fields and the curvature theory they need are in place.
- **Finishing Layer 2.** This means the weak-metric criterion (§2.4), preservation of Hölder classes (§2.3), transport with composition and dependence on data (§2.1), and model independence for extensions (§2.7).
