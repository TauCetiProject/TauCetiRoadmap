<!--tauceti-status:v1 {"roadmap":"SemiRiemannianFoundations","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"a packaged openness statement for signature classes in §1.1; local constancy of the negative index is in place","state":"partial"},{"id":"Layer 2","remaining":"§2.1 bundle calculus, §2.5 curvature; weak criterion and product/scaling compatibility (§2.4); pullback (§2.2); Hölder preservation (§2.3); §2.6 connections","state":"partial"},{"id":"Layer 3","remaining":"Peano existence, spray, maximal flow and exponential for a connection (§3.2); regularity (§3.3); normal domains and Gauss lemmas (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"51bbbae8b007d3bba1fe348d1792fae2f786d471b23076ae4d8f534d2f38eff6","roadmap":"SemiRiemannianFoundations","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: SemiRiemannianFoundations

This file documents the status of the SemiRiemannianFoundations roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline theorem is complete: the Levi-Civita connection of a strong metric on a Banach manifold exists with the expected regularity and is unique. Layers 1–3 are partial. Layer 3 has its curve interface and the geodesic predicate, but no geodesic flow or exponential map yet. Layers 4 and 5 are untouched, as are the second and third headline theorems.

### Named results

- **The Levi-Civita theorem with regularity** — a strong nondegenerate metric of class `C^{l+1}` and any signature, on a Banach manifold possibly with boundary or corners, has a torsion-free, metric-compatible covariant derivative of class `C^l` ([`exists_leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.exists_leviCivitaConnection)).
- **Uniqueness of the Levi-Civita connection** — for a metric of any regularity, strong or weak, two torsion-free compatible covariant derivatives agree on every vector field differentiable at the base point ([`leviCivitaConnection_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection_unique)).
- **Lipschitz Christoffel symbols of a `C^{1,1}` metric** — for a strong metric of class `C^{1,1}_loc` on a Banach manifold, the chart Christoffel symbols are locally Lipschitz. This is the geodesic flow's coefficient hypothesis ([`locallyLipschitzOn_christoffelSecondKindWithin_chartMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Holder.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLocallyCkHolder.locallyLipschitzOn_christoffelSecondKindWithin_chartMetric)).
- **Pregeodesics are reparametrized geodesics** — a `C²` curve with nowhere-zero velocity and `∇_{γ'}γ' = fγ'` becomes a geodesic of the same connection after an increasing `C²` change of parameter ([`exists_isGeodesicOn_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongCurve/Pregeodesic.html#CovariantDerivative.IsPregeodesicOn.exists_isGeodesicOn_comp)).
- **The conformal connection formula** — for a strong `C^k` metric, `k ≥ 1`, the Levi-Civita connection of `e^{2u} g` is `∇^g_v Y + du(v) Y + du(Y) v − g(Y, v) g^♯(du)` ([`chartLeviCivitaConnection_conformal_apply`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Conformal.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.chartLeviCivitaConnection_conformal_apply)).

### Notable definitions and infrastructure

- **The graded metric carrier with strongness.** The [nondegenerate metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric) of class `C^k` has a [strongness predicate](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Musical.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsStrong). A strong metric's inverse has the metric's regularity, which the existence proof uses.
- **Hölder classes of metrics.** [`C^{n,α}_loc`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Holder.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLocallyCkHolder) is defined chartwise, independently of chart and trivialization. It carries hypotheses such as `C^{1,1}` to the connection and the flow.
- **A geodesic predicate for any connection.** [`IsGeodesicOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongCurve/Geodesic.html#CovariantDerivative.IsGeodesicOn) is defined for every connection on the tangent bundle, with the Riemannian geodesics as its Levi-Civita case.

### Roadmap coverage

- **Layer 1 is partial, with one piece left.** §1.2 is complete. §1.1 lacks only a packaged openness statement for signature classes; the tree has [local constancy of the negative index](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Hermitian/Signature/Continuity.html#ContinuousLinearMap.eventually_sigNeg_toBilinForm_eq_of_continuousAt).
- **Layer 2 is partial.**
  - **§2.3** has the definition, chart independence, the comparisons with `C^{n+1}` and `C^n`, and the checks. It lacks preservation under the constructions of §2.2 and the comparison with PDE §1.7.
  - **§2.4** has existence, regularity, uniqueness, the conformal formula, naturality under restriction and local isometries, and the Lipschitz and Hölder Christoffel field. Still missing: the weak-metric criterion, and compatibility with products, scaling and lowering regularity.
  - **§2.2** lacks pullback and the bundle-level pairing core.
  - **§2.6** has only the warped metric.
  - **§2.7** is done except for independence of the boundaryless model.
  - **§2.1 and §2.5 have not begun**, apart from chart formulas.
- **Layer 3 is partial.**
  - **§3.1** is essentially done. It has local absolute continuity and local Lipschitz continuity through charts, with chart independence, oriented changes of parameter, and arc length in a normed space. No packaged piecewise-`C¹` reparametrization class was found.
  - **§3.2** has the geodesic and pregeodesic predicates, the chart equation, the Riemannian comparison, the pregeodesic reparametrization and constancy of `g(γ', γ')`. It has no Peano existence, spray, maximal flow or exponential map for a general connection.
  - **§3.3 and §3.4 have not begun.**
- **Layers 4 and 5 are untouched.**

## The frontier

- **The one geodesic flow (§3.2).** What remains: intrinsic locally Lipschitz coefficient fields, Peano existence, the spray of a connection, and Picard–Lindelöf maximal geodesics with their open flow domain and exponential map. This is the second headline theorem; the Lipschitz Christoffel field of a `C^{1,1}` metric now supplies its input.
- **The rest of §2.4.** The representation criterion for weak metrics, and compatibility of the connection with products, constant scaling and lowering regularity.
- **§2.1, local Banach bundle calculus.** Curvature as a continuous multilinear tensor, change-of-trivialization formulas, and parallel transport by the linear Banach ODE. §2.5's curvature identities and §2.6's warped-product connection depend on it.
- **Finishing §1.1, §2.2 and §2.3.** The pieces are a packaged openness statement for signature classes, pullback along local diffeomorphisms, the bundle-level pairing core, preservation of Hölder classes under constructions, and the comparison with PDE §1.7.
- **Regularity, normal domains and the radial Gauss lemma (§3.3–§3.4).** These wait on the flow of §3.2, and include the third headline theorem.
