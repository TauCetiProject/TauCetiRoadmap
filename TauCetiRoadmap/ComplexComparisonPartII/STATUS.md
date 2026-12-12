<!--tauceti-status:v1 {"roadmap":"ComplexComparisonPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer C-1","remaining":"scheme analytification over general covers and its universal property, closed quotients, fibre products, structure-sheaf coherence, algebraic stalk side, C-1.3, C-1.4","state":"partial"},{"id":"Layer C0","state":"untouched"},{"id":"Layer C1","remaining":"Frechet open mapping, Schwartz finiteness, Cartan A/B, Cartan-Serre finiteness, Serre on projective space, coherent GAGA","state":"partial"},{"id":"Layer C2","state":"untouched"},{"id":"Layer C3","state":"untouched"},{"id":"Layer C4","state":"untouched"},{"id":"Layer C5","remaining":"principal parts, differential operator analytification, holomorphic Poincare lemma, the de Rham comparison and everything after C5.1","state":"partial"},{"id":"Layer C6","state":"untouched"}],"readme_sha":"59fb3c382d4fa236ebd52d996f5a5d13b46a0ee6313e143c69730ae5c3c6d113","roadmap":"ComplexComparisonPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ComplexComparisonPartII

This file documents the status of the ComplexComparisonPartII roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer C-1 is the only active layer. Complex analytic spaces with nilpotents are defined, and so are open restriction and gluing. Affine analytification works, with basic opens, and the analytic half of the completed-stalk comparison is in place. Two isolated results from later layers have landed: Montel's theorem in several variables (C1) and the sheaf of differential operators on a scheme (C5). Coherent sheaves, GAGA, the image theorems, algebraic spaces and the étale comparison have not begun.

### Named results

- **Complex points are the closed points (affine case)** — for a polynomial ideal `I`, the analytic model of `Spec(ℂ[X]/I)` maps [onto the closed points](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.range_toSpecQuotient_base) of the scheme, and it does so [injectively](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.toSpecQuotient_base_injective).
- **Principal opens analytify to analytic opens** — the analytic model of `D(p)` is an open subspace of the model of `I`, and it is [the pullback of `D(p) ⊆ Spec(ℂ[X]/I)`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/BasicOpen.html#Ideal.isPullback_toSpecQuotient_basicOpenProjection) along the comparison map.
- **The completed holomorphic stalk is a power series ring** — Taylor series identify the completion of the holomorphic germs at a point of `ℂⁿ` with [`ℂ⟦z₁,…,zₙ⟧`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Basic.html#TauCeti.holomorphicStructureSheaf.adicCompletionEquiv). On a closed analytic subspace, the [completed stalk](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Quotient.html#TauCeti.closedAnalyticSubspace.adicCompletionStalkEquiv) is power series modulo the Taylor expansions of the ideal, with nilpotents kept.
- **Complex manifolds are complex analytic spaces** — near each point, a finite-dimensional complex manifold without boundary is, [through its chart](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Manifold.html#TauCeti.holomorphicStructureSheaf.isComplexAnalyticSpace_toOver), isomorphic to an open subset of `ℂⁿ`.
- **Montel's theorem in several variables** — a [locally bounded sequence of holomorphic maps](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Basic.html#TauCeti.montel) on an open subset of a space such as `ℂⁿ` has a locally uniformly convergent subsequence with holomorphic limit.

### Notable definitions and infrastructure

- [`ComplexAnalyticSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Basic.html#TauCeti.ComplexAnalyticSpace) is the category the roadmap builds on. Its objects are locally ringed spaces over `Spec ℂ` that are locally of the form `(V(J), 𝒪_U/J)`; nilpotents are kept and no Hausdorff condition is imposed. Spaces can be [restricted to opens](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/OpenSubspace.html#TauCeti.ComplexAnalyticSpace.restrict). They can also be [glued from glue data](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Gluing.html#TauCeti.ComplexAnalyticSpace.GlueData.glued), with the universal property for maps out of the result. This gluing is what will assemble scheme analytification from affine charts.
- [`Ideal.toComplexAnalyticSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.toComplexAnalyticSpace) is the affine chart of analytification. It is the analytic subspace cut out by `I`, with no radical taken. It comes with its [comparison map](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.toSpecQuotient) to `Spec(ℂ[X]/I)`, basic-open charts, and closed inclusions between charts for larger ideals.
- The [sheaf of differential operators](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferentialOperator/Basic.html#AlgebraicGeometry.Scheme.sheafOfDifferentialOperators) `D_X` on a scheme over `k` is filtered by order. Its order-zero part is [the structure sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferentialOperator/Basic.html#AlgebraicGeometry.Scheme.differentialOperatorsZeroIso). This is the scheme-level part of C5.1's algebraic operator interface.

### Roadmap coverage

- **C-1 is partial.** C-1.1 now has:
  - the local models and their category;
  - open restriction and open gluing, including gluing of morphisms;
  - the `n = 1` identification with the holomorphic sheaf;
  - affine analytification with its closed-point comparison and basic-open charts;
  - inclusions of affine models for larger ideals.

  Still missing from C-1.1 are:
  - analytification of arbitrary schemes and its universal property;
  - general closed quotients and fibre products;
  - coherence of the structure sheaf;
  - the étale, smooth and properness comparisons.

  C-1.2 has only the analytic half of the completed-stalk comparison. C-1.3 and C-1.4 are untouched.
- **C1 is partial**, with only the several-variable Montel theorem of C1.6.
- **C5 is partial**, with only `D_X` and its order filtration from C5.1. Principal parts come next.
- **C0, C2, C3, C4 and C6** are untouched.

## The frontier

- **Scheme analytification.** The ingredients for `complexSchemeAnalytification` are now in place: affine charts, their basic opens as pullbacks, and gluing of analytic spaces and morphisms. What remains is to glue the affine models over an arbitrary affine cover, and to prove the universal property `Hom(A, X^an) ≃ Hom(A, X)` and functoriality.
- **Closed quotients and fibre products.** Only inclusions of affine models for larger polynomial ideals exist. Quotients by a general finitely generated ideal sheaf and fibre products of analytic spaces are still to be built.
- **Completed-stalk comparison.** `completedAnalyticStalkComparison` still needs its algebraic side: the map from the algebraic local ring to the analytic stalk, its isomorphism on completions, and flatness.
- **Coherence and C0.** Coherence of the structure sheaf is open. It needs Oka coherence through RealAnalyticGeometry R3.2 item 0, and all of C0 waits on it.
- **C1.6 functional analysis.** `frechetOpenMapping` and `schwartzFiniteness` do not depend on analytic spaces, so they can be done now. Montel has not yet been restated as compactness of the restriction map between Fréchet spaces.
