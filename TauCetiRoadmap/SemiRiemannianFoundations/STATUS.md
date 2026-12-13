<!--tauceti-status:v1 {"roadmap":"SemiRiemannianFoundations","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1's diagonal normal form from Sylvester's law and openness of signature classes","state":"partial"},{"id":"Layer 2","remaining":"§2.1 bundle calculus, §2.3 Hölder classes, §2.5 curvature; conformal connection formula and weak criterion (§2.4); pullback (§2.2); warped connections (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"rest of §3.1 curve interface; geodesic predicate, maximal flow and exponential (§3.2), regularity (§3.3), normal domains (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"420dee7b207a331fde76be9e15a4520cd5a90bccf309d14ab36867a02992c560","roadmap":"SemiRiemannianFoundations","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SemiRiemannianFoundations

This file documents the status of the SemiRiemannianFoundations roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first of the three headline theorems is now complete: the Levi-Civita connection of a strong metric on a Banach manifold exists with the expected regularity and is unique. Layers 1–3 are each partial. Layer 2 is the most advanced: its carrier, constructions and extension theory are largely in place. Layers 4 and 5 have not begun, and neither the geodesic-flow theorem nor the radial Gauss lemma has started.

### Named results

- **The Levi-Civita theorem with regularity** — a strong symmetric nondegenerate metric of class `C^{l+1}` and any signature, on a manifold modelled on a Banach space, possibly with boundary or corners, has a torsion-free, metric-compatible covariant derivative of class `C^l` ([`exists_leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.exists_leviCivitaConnection)).
- **Uniqueness of the Levi-Civita connection** — for a metric of any regularity, strong or weak, on a manifold modelled on any normed space, two torsion-free compatible covariant derivatives agree on every vector field differentiable at the base point ([`leviCivitaConnection_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection_unique)).
- **Second-countable reduction for inextendibility** — a connected, second-countable, boundaryless finite-dimensional manifold is inextendible exactly when it has no extension into a second-countable target ([`isInextendible_iff_forall_secondCountable`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Extension.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.isInextendible_iff_forall_secondCountable)).
- **The null-hyperplane signature rule** — the kernel of a nonzero covector `ξ` is degenerate exactly when `ξ^♯` is null, and in that case both inertia indices drop by one ([`sigPos_sigNeg_restrict_ker_of_null`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/NullHyperplane.html#LinearMap.BilinForm.sigPos_sigNeg_restrict_ker_of_null)).
- **Isotropy of indefinite forms** — a nondegenerate symmetric real form in finite dimensions has a null vector exactly when both of its inertia indices are positive ([`exists_isNull_iff_of_isSymm_of_nondegenerate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/CausalCharacter.html#LinearMap.BilinForm.exists_isNull_iff_of_isSymm_of_nondegenerate)).

### Notable definitions and infrastructure

- **The graded metric carrier with strongness.** The [nondegenerate metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric) of class `C^k` has a [strongness predicate](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Musical.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsStrong). Strongness is an open condition on Banach models, and a strong metric's inverse has the metric's regularity, which is what the existence proof uses.
- **Christoffel symbols within the model range.** [These symbols](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Christoffel/Within.html#TauCeti.Manifold.christoffelSecondKindWithin) are taken relative to `range I`. Working within that set lets the [chart connection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Strong.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.chartLeviCivitaConnection) be built on manifolds with boundary or corners.
- **Constructions on metrics.** [Orthogonal](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/WarpedProd.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.prodTangentSpace) and [warped products](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/WarpedProd.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.warpedProdTangentSpace), [conformal change](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Conformal.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.conformal) and restriction to open sets all work at regularity `C^k`, preserve strongness and track the signature.

### Roadmap coverage

- **Layer 1 is partial.** §1.2 is complete. In §1.1:
  - The vector characters are in place.
  - The scaling and orthogonal-sum laws are available for metrics at each point, through the rescaling and product signature theorems.
  - The diagonal normal form from Sylvester's law and the openness of signature classes are not established.
- **Layer 2 is partial.**
  - **§2.2** has the carrier, lowering of order, strongness and its openness, products, conformal change and restriction, and the Minkowski, index-two, split and weak `ℓ²` checks. It lacks pullback, the bundle-level pairing core and finite-dimensional openness of signature classes.
  - **§2.4** has existence, regularity and uniqueness. It lacks the conformal connection formula, the weak-metric existence criterion and the compatibility laws.
  - **§2.6** has only the warped metric itself, with a nowhere-vanishing warping function.
  - **§2.7** is done except for independence of the boundaryless model.
  - **§2.1, §2.3 and §2.5 are untouched**, apart from tangent-bundle chart formulas.
- **Layer 3 is partial.** §3.1 has the interval reparametrization and the bi-Lipschitz chain rule. §3.2–§3.4 are untouched.
- **Layers 4 and 5 are untouched.**

## The frontier

- **The rest of §2.4.** Now that conformal change and existence are both in place, the conformal connection formula `ĝ.∇_X Y = g.∇_X Y + du(X)Y + du(Y)X − g(X,Y) g.sharp(du)` is within reach. Also remaining are the representation criterion for weak metrics and compatibility with restriction, products and scaling.
- **Hölder classes and Lipschitz Christoffel symbols (§2.3, end of §2.4).** This means defining `C^{k,α}_loc` and proving that a strong `C^{1,1}` metric has a locally Lipschitz Christoffel field. That field is the input the geodesic flow needs.
- **§2.1, local Banach bundle calculus.** What remains is curvature as a continuous multilinear tensor, change-of-trivialization formulas and parallel transport by the linear Banach ODE. §2.5's curvature identities and §2.6's warped-product connection and curvature both depend on it.
- **Finishing §1.1 and §2.2.** Still missing are the diagonal normal form, the openness of signature classes, pullback along local diffeomorphisms and the bundle-level pairing core.
- **The one geodesic flow (§3.1–§3.2).** §3.1 needs local absolute continuity through charts and arc-length normalization. §3.2 then needs the geodesic predicate and the Picard–Lindelöf maximal flow and exponential map, which make up the second headline theorem.
