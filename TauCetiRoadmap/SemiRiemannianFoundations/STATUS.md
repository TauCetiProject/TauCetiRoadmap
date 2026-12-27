<!--tauceti-status:v1 {"roadmap":"SemiRiemannianFoundations","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"parallel transport (§2.1); pullback (§2.2); Hölder preservation (§2.3); weak criterion (§2.4); sectional curvature, contracted Bianchi (§2.5); warped connections (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"locally Lipschitz flow (§3.2); naturality and connection families (§3.3); normal neighbourhoods and Gauss lemmas (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"51bbbae8b007d3bba1fe348d1792fae2f786d471b23076ae4d8f534d2f38eff6","roadmap":"SemiRiemannianFoundations","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: SemiRiemannianFoundations

This file documents the status of the SemiRiemannianFoundations roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline theorem, the Levi-Civita connection with regularity, is complete, and so is Layer 1. Layers 2 and 3 are partial. Layer 3 now has the geodesic flow and exponential map of a `C¹` connection, but not yet the locally Lipschitz flow the second headline theorem asks for. Nothing has landed for normal neighbourhoods, the third headline theorem, or Layers 4 and 5.

### Named results

- **The Levi-Civita theorem** — a strong nondegenerate metric of class `C^{l+1}` and any signature on a Banach manifold has a torsion-free, metric-compatible covariant derivative of class `C^l` ([`exists_leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.exists_leviCivitaConnection)). For any metric, strong or weak, it is unique on fields differentiable at the base point ([`leviCivitaConnection_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection_unique)).
- **The geodesic flow of a connection** — a `C¹` connection on a smooth Hausdorff manifold has unique [maximal geodesics](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Maximal.html#CovariantDerivative.maximalGeodesic) with an open flow domain and an exponential map. For a `C^n` connection, the flow and the exponential map are `C^n` ([`contMDiffOn_exp_tangentBundle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Exponential.html#CovariantDerivative.contMDiffOn_exp_tangentBundle)).
- **The vacuum Einstein equations at every signature** — in dimension `d ≠ 2`, `G + Λg = 0` is equivalent to `Ric = (2Λ/(d − 2))g` ([`einsteinTensor_add_smul_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Curvature/Einstein.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.einsteinTensor_add_smul_eq_zero_iff)). This sits on pair interchange and the skew symmetries of `g(R(·,·)·,·)`, stated for smooth connections in finite dimensions.
- **Pregeodesics are reparametrized geodesics** — a `C²` curve with nowhere-zero velocity and `∇_{γ'}γ' = fγ'` becomes a geodesic after an increasing `C²` change of parameter ([`exists_isGeodesicOn_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongCurve/Pregeodesic.html#CovariantDerivative.IsPregeodesicOn.exists_isGeodesicOn_comp)).
- **The conformal connection formula** — for a strong `C^k` metric, `k ≥ 1`, the Levi-Civita connection of `e^{2u}g` is `∇^g_v Y + du(v)Y + du(Y)v − g(Y, v) g^♯(du)` ([`chartLeviCivitaConnection_conformal_apply`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Conformal.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.chartLeviCivitaConnection_conformal_apply)).

### Notable definitions and infrastructure

- **The graded metric carrier with strongness.** The [nondegenerate metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric) of class `C^k` has a [strongness predicate](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Musical.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsStrong).
- **Hölder classes and Lipschitz Christoffel symbols.** [`C^{n,α}_loc` metrics](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Holder.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLocallyCkHolder) are defined chartwise. For a `C^{1,1}` metric they give [locally Lipschitz Christoffel symbols](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Holder.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLocallyCkHolder.locallyLipschitzOn_christoffelSecondKindWithin_chartMetric), the coefficients the low-regularity flow will need.
- **Local connection forms.** In a trivialization a connection is [`d + A`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LocalForm/Basic.html#Bundle.Trivialization.HasLocalConnectionForm). Its curvature is [`dA + A ∧ A`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LocalForm/Curvature.html#Bundle.Trivialization.HasLocalConnectionForm.snd_curvature_eq), and the form changes by the gauge law.

### Roadmap coverage

- **Layer 1 is done.** With [openness of signature classes](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Hermitian/Signature/Continuity.html#ContinuousLinearMap.isOpen_setOf_nondegenerate_sigPos_sigNeg_toBilinForm), §1.1 is complete; §1.2 already was.
- **Layer 2 is partial.**
  - §2.7 is done except for independence of the boundaryless model.
  - §2.4 lacks the weak-metric criterion and compatibility with products, scaling and lowering regularity.
  - §2.1 has local connection forms, the gauge law and the local curvature formula, but no parallel transport by the Banach ODE.
  - §2.5 has the pairing symmetries, a symmetric Ricci tensor, scalar curvature, the Einstein tensor, the vacuum equations and the constant-curvature contractions. It lacks sectional curvature of nondegenerate planes, the contracted Bianchi identity, Schur and the conformal and product laws.
  - §2.2 lacks pullback and the bundle-level pairing core, §2.3 lacks preservation under constructions and the PDE comparison, and §2.6 has only the warped metric.
- **Layer 3 is partial.**
  - §3.1 is done: endpoints, inextendibility, reduction to `(−1, 1)` and [piecewise `C¹` reparametrizations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PiecewisePath/Reparametrization.html#TauCeti.Manifold.IsPiecewiseC1Reparam) are all in the tree.
  - §3.2 has Peano existence, the spray, maximal geodesics, the flow and the exponential map, but for `C¹` connections, not locally Lipschitz ones.
  - §3.3 has `C^n` regularity of the flow and the exponential map. Naturality under affine maps and dependence on connection families were not found.
  - §3.4 has only a star-shaped exponential domain.
- **Layers 4 and 5 are untouched.**

## The frontier

- **The locally Lipschitz flow (§3.2).** Define locally Lipschitz chart coefficients intrinsically, then extend uniqueness and the maximal flow from `C¹` connections to them. This completes the second headline theorem, and the `C^{1,1}` Christoffel input is already there.
- **Normal neighbourhoods and the Gauss lemma (§3.4).** The exponential map is `C^n` with [differential the identity at the origin](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Geodesic/Exponential.html#CovariantDerivative.hasMFDerivAt_exp_zero), so normal neighbourhoods and the semi-Riemannian Gauss lemma are within reach. The `C^{1,1}` radial Gauss lemma, the third headline theorem, waits on the Lipschitz flow.
- **The rest of §2.5.** Sectional curvature of nondegenerate planes, the contracted Bianchi identity (which needs LVF6's divergence), Schur, and the conformal and product change laws.
- **Parallel transport and warped connections (§2.1, §2.6).** Transport by the linear Banach ODE, and the warped-product connection and curvature at every signature.
- **Finishing §2.2–§2.4.** Pullback of metrics, the weak-metric representation criterion, and preservation of Hölder classes.
