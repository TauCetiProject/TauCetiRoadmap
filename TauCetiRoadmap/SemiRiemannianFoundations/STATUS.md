<!--tauceti-status:v1 {"roadmap":"SemiRiemannianFoundations","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"a packaged openness statement for signature classes in §1.1; local constancy of the negative index is in place","state":"partial"},{"id":"Layer 2","remaining":"§2.1 bundle calculus, §2.3 Hölder classes, §2.5 curvature; weak criterion and Lipschitz Christoffel field (§2.4); pullback (§2.2); warped connections (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"rest of §3.1 curve interface; geodesic predicate, maximal flow and exponential (§3.2), regularity (§3.3), normal domains (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"51bbbae8b007d3bba1fe348d1792fae2f786d471b23076ae4d8f534d2f38eff6","roadmap":"SemiRiemannianFoundations","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: SemiRiemannianFoundations

This file documents the status of the SemiRiemannianFoundations roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first of the three headline theorems is complete: the Levi-Civita connection of a strong metric on a Banach manifold exists with the expected regularity and is unique, and it now has its conformal-change formula. Layers 1–3 are each partial. Layer 2 is the most advanced, but its bundle calculus, Hölder classes and curvature sections have not begun. Layers 4 and 5 are untouched, and so are the geodesic-flow theorem and the radial Gauss lemma.

### Named results

- **The Levi-Civita theorem with regularity** — a strong symmetric nondegenerate metric of class `C^{l+1}` and any signature, on a manifold modelled on a Banach space, possibly with boundary or corners, has a torsion-free, metric-compatible covariant derivative of class `C^l` ([`exists_leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.exists_leviCivitaConnection)).
- **Uniqueness of the Levi-Civita connection** — for a metric of any regularity, strong or weak, on a manifold modelled on any normed space, two torsion-free compatible covariant derivatives agree on every vector field differentiable at the base point ([`leviCivitaConnection_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection_unique)).
- **The conformal connection formula** — for a strong `C^k` metric of any signature, `k ≥ 1`, and `u` of class `C^k`, the Levi-Civita connection of `e^{2u} g` is `∇^g_v Y + du(v) Y + du(Y) v − g(Y, v) g^♯(du)` ([`chartLeviCivitaConnection_conformal_apply`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Conformal.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.chartLeviCivitaConnection_conformal_apply)).
- **The null-hyperplane signature rule** — the kernel of a nonzero covector `ξ` is degenerate exactly when `ξ^♯` is null, and then both inertia indices drop by one ([`sigPos_sigNeg_restrict_ker_of_null`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/NullHyperplane.html#LinearMap.BilinForm.sigPos_sigNeg_restrict_ker_of_null)).
- **Second-countable reduction for inextendibility** — a connected, second-countable, boundaryless finite-dimensional manifold is inextendible exactly when it has no extension into a second-countable target ([`isInextendible_iff_forall_secondCountable`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Extension.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.isInextendible_iff_forall_secondCountable)).

### Notable definitions and infrastructure

- **The graded metric carrier with strongness.** The [nondegenerate metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric) of class `C^k` has a [strongness predicate](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Musical.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsStrong). Strongness is an open condition on Banach models, and a strong metric's inverse has the metric's regularity, which is what the existence proof uses.
- **Christoffel symbols within the model range.** [These symbols](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Christoffel/Within.html#TauCeti.Manifold.christoffelSecondKindWithin) are taken relative to `range I`, which lets the [chart connection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.chartLeviCivitaConnection) be built on manifolds with boundary or corners.
- **Constructions on metrics.** [Orthogonal](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/WarpedProd.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.prodTangentSpace) and [warped products](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/WarpedProd.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.warpedProdTangentSpace), [conformal change](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Conformal.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.conformal) and restriction to open sets all work at regularity `C^k`, preserve strongness and track the signature.

### Roadmap coverage

- **Layer 1 is partial, with one piece left.** §1.2 is complete. In §1.1 the vector characters, the scaling and orthogonal-sum laws, and [Sylvester's normal form in a basis](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Real.html#LinearMap.BilinForm.exists_basis_toMatrix_eq_diagonal_ite_lt_sigNeg) are all in the tree; earlier reports listed the normal form as missing. For openness of signature classes, the tree has [local constancy of the negative index](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Hermitian/Signature/Continuity.html#ContinuousLinearMap.eventually_sigNeg_toBilinForm_eq_of_continuousAt) near a symmetric nondegenerate form. No packaged openness statement was found.
- **Layer 2 is partial.**
  - **§2.2** has the carrier, lowering of order, strongness and its openness, products, conformal change, restriction and the signature checks. It lacks pullback and the bundle-level pairing core.
  - **§2.4** has existence, regularity, uniqueness and the conformal formula. Naturality of Levi-Civita connections under restriction and local isometries is in the tree. Still missing: the weak-metric existence criterion, compatibility with products, scaling and lowering regularity, and the Lipschitz Christoffel field.
  - **§2.6** has only the warped metric itself.
  - **§2.7** is done except for independence of the boundaryless model.
  - **§2.1, §2.3 and §2.5 have not begun**, apart from chart formulas.
- **Layer 3 is partial.** §3.1 has the interval reparametrization and the bi-Lipschitz chain rule. §3.2–§3.4 have not begun.
- **Layers 4 and 5 are untouched.**

## The frontier

- **The rest of §2.4.** This means the representation criterion for weak metrics, plus compatibility of the connection with products, constant scaling and lowering regularity.
- **Hölder classes and Lipschitz Christoffel symbols (§2.3, end of §2.4).** Define `C^{k,α}_loc` and prove that a strong `C^{1,1}` metric has a locally Lipschitz Christoffel field. The geodesic flow needs that field as input.
- **§2.1, local Banach bundle calculus.** Curvature as a continuous multilinear tensor, change-of-trivialization formulas, and parallel transport by the linear Banach ODE. The curvature identities of §2.5, including the conformal curvature laws, and the warped-product connection of §2.6 depend on it.
- **Finishing §1.1 and §2.2.** What remains is a packaged openness statement for signature classes, pullback along local diffeomorphisms and the bundle-level pairing core.
- **The one geodesic flow (§3.1–§3.2).** §3.1 needs local absolute continuity through charts and arc-length normalization. §3.2 then needs the geodesic predicate, the Picard–Lindelöf maximal flow and the exponential map, which together make up the second headline theorem.
