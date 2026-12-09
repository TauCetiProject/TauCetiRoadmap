<!--tauceti-status:v1 {"roadmap":"ComplexComparisonPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer C-1","remaining":"gluing to general schemes, universal property, closed quotients and fibre products, structure-sheaf coherence, algebraic side of stalk comparison, C-1.3, C-1.4","state":"partial"},{"id":"Layer C0","state":"untouched"},{"id":"Layer C1","remaining":"Frechet open mapping, Schwartz finiteness, Cartan A/B, Cartan-Serre finiteness, Serre on projective space, coherent GAGA","state":"partial"},{"id":"Layer C2","state":"untouched"},{"id":"Layer C3","state":"untouched"},{"id":"Layer C4","state":"untouched"},{"id":"Layer C5","remaining":"principal parts, differential operator analytification, holomorphic Poincare lemma, the de Rham comparison and everything after C5.1","state":"partial"},{"id":"Layer C6","state":"untouched"}],"readme_sha":"ffc2ea9e3d24719487e5dff3773291c6d342afff1bff7d9e3b6140cd5f05636c","roadmap":"ComplexComparisonPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ComplexComparisonPartII

This file documents the status of the ComplexComparisonPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first layer, C-1, is underway. Complex analytic spaces with nilpotents are defined. The affine case of scheme analytification and the analytic side of the completed-stalk comparison are in. Two results from later layers have also landed: Montel's theorem in several variables (C1) and the sheaf of differential operators on a scheme (C5). Coherent sheaves, GAGA, the image theorems, algebraic spaces and the étale comparison have not begun.

### Named results

- **Complex points are the closed points (affine case)** — for a polynomial ideal `I`, the analytic model of `Spec(ℂ[X]/I)` maps [onto the closed points](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/AffineScheme.html#Ideal.range_toSpecQuotient_base) of the scheme, [injectively](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/AffineScheme.html#Ideal.toSpecQuotient_base_injective). Its points [match the complex points](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/AffineScheme.html#Ideal.toComplexAnalyticSpacePointEquiv) in universe `u`.
- **The completed holomorphic stalk is a power series ring** — at a point of `ℂⁿ`, Taylor series identify the completion of the ring of holomorphic germs with [`ℂ⟦z₁,…,zₙ⟧`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Basic.html#TauCeti.holomorphicStructureSheaf.adicCompletionEquiv). Taylor expansion is also [faithfully flat](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Basic.html#TauCeti.holomorphicStructureSheaf.taylorSeries_faithfullyFlat).
- **Completed stalks of analytic subspaces** — for a closed analytic subspace cut out by `J`, the [completed stalk](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Quotient.html#TauCeti.closedAnalyticSubspace.adicCompletionStalkEquiv) is power series modulo the Taylor expansions of `J`. No radical is taken, so nilpotent equations survive.
- **Complex manifolds are complex analytic spaces** — near each point, a finite-dimensional complex manifold without boundary is, [through its chart](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Manifold.html#TauCeti.holomorphicStructureSheaf.isComplexAnalyticSpace_toOver), isomorphic to an open subset of `ℂⁿ`.
- **Montel's theorem in several variables** — a [locally bounded sequence of holomorphic maps](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Basic.html#TauCeti.montel) on an open subset of a space such as `ℂⁿ` has a locally uniformly convergent subsequence. Its limit is holomorphic.

### Notable definitions and infrastructure

- [`ComplexAnalyticSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Basic.html#TauCeti.ComplexAnalyticSpace) is the category this roadmap is built on. Its objects are locally ringed spaces over `Spec ℂ` that are locally `(V(J), 𝒪_U/J)` for finitely generated ideals `J`; nilpotents are kept and no Hausdorff condition is imposed. [Open subspaces](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/OpenSubspace.html#TauCeti.ComplexAnalyticSpace.restrict) come with their lifting property.
- [`Ideal.toComplexAnalyticSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/AffineScheme.html#Ideal.toComplexAnalyticSpace) is the affine chart of analytification. It takes the analytic subspace cut out by `I` without taking its radical, together with the [comparison map](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/AffineScheme.html#Ideal.toSpecQuotient) to `Spec(ℂ[X]/I)`. General schemes will be analytified by gluing these charts.
- The [sheaf of differential operators](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferentialOperator/Basic.html#AlgebraicGeometry.Scheme.sheafOfDifferentialOperators) `D_X` lives on a scheme over `k`, filtered by order. Its order-zero part is [the structure sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferentialOperator/Basic.html#AlgebraicGeometry.Scheme.differentialOperatorsZeroIso), and [orders add under composition](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferentialOperator/Basic.html#AlgebraicGeometry.Scheme.mul_mem_differentialOperators). This is the scheme-level part of C5.1's algebraic operator interface.

### Roadmap coverage

**C-1** is partial. C-1.1 has the local models and the category of analytic spaces with open restriction. It also has the `n = 1` identification with [the holomorphic sheaf](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/HolomorphicSheaf.html#TauCeti.holomorphicStructureSheafIsoHolomorphicSheaf), affine analytification with its closed-point comparison, and the completed analytic stalks. Still missing from C-1.1 are:

- gluing to arbitrary schemes;
- the universal property;
- closed quotients and fibre products as an API;
- coherence of the structure sheaf;
- the étale and smooth comparisons.

C-1.2's completed-stalk comparison has its analytic half only. C-1.3 and C-1.4 are untouched.

**C1** is partial: in substance, only the several-variable Montel theorem of C1.6. **C5** is partial: only the sheaf `D_X` and its order filtration from C5.1's algebraic interface. **C0, C2, C3, C4 and C6** are untouched.

## The frontier

- **Scheme analytification.** `complexSchemeAnalytification` needs the affine models glued over arbitrary affine covers. It also needs the universal property `Hom(A, X^an) ≃ Hom(A, X)` and functoriality. That requires gluing, closed-quotient and fibre-product constructions for `ComplexAnalyticSpace`, none of which exist yet.
- **Completed-stalk comparison.** `completedAnalyticStalkComparison` still needs the algebraic side: the map from the algebraic local ring to the analytic stalk, its isomorphism on completions, and flatness. The analytic completions it targets are in place.
- **Coherence and C0.** The coherent-structure assertion for `ComplexAnalyticSpace` is still open; it needs Oka coherence through RealAnalyticGeometry R3.2 item 0. Every part of C0 waits on it.
- **C5.1 principal parts.** The all-order principal-parts modules `P^m` and their universal property are not yet there. The analytic comparison `DifferentialOperatorAnalytification` comes after them.
- **C1.6 functional analysis.** `frechetOpenMapping` and `schwartzFiniteness` do not depend on analytic spaces and can be done now. Montel's theorem has not yet been restated as compactness of the restriction map between Fréchet spaces.
