<!--tauceti-status:v1 {"roadmap":"ComplexComparisonPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer C-1","remaining":"general scheme analytification and universal property; closed quotients, fibre products, structure-sheaf coherence; non-affine stalk comparison; C-1.3, C-1.4","state":"partial"},{"id":"Layer C0","state":"untouched"},{"id":"Layer C1","remaining":"Frechet open mapping, Schwartz finiteness, Cartan A/B, Cartan-Serre finiteness, Serre on projective space, coherent GAGA","state":"partial"},{"id":"Layer C2","state":"untouched"},{"id":"Layer C3","state":"untouched"},{"id":"Layer C4","state":"untouched"},{"id":"Layer C5","remaining":"principal parts, differential operator analytification, holomorphic Poincare lemma, the de Rham comparison and everything after C5.1","state":"partial"},{"id":"Layer C6","state":"untouched"}],"readme_sha":"7828463f5eec772f968367045aaf206537d709e6540bf4cc32c742f78214e59d","roadmap":"ComplexComparisonPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ComplexComparisonPartII

This file documents the status of the ComplexComparisonPartII roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer C-1 is the only active layer. Complex analytic spaces with nilpotents exist, with open restriction and gluing. Affine analytification is in place, and the completed-stalk comparison now holds on affine charts, flatness included. Montel's theorem in several variables (C1) and the sheaf of differential operators on a scheme (C5) are isolated results from later layers. Coherent sheaves, GAGA, the image theorems, algebraic spaces and the étale comparison have not begun.

### Named results

- **The completed-stalk comparison (affine case)**: at a point of the analytic model of `Spec(ℂ[X]/I)`, the algebraic local ring and the analytic stalk [have isomorphic completions](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Completion.html#Ideal.adicCompletionStalkMapEquiv), and the stalk map is [faithfully flat](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Completion.html#Ideal.faithfullyFlat_stalkMap_toSpecQuotient). The flatness comes from a general criterion: a local map of Noetherian local rings that is [bijective on all jets is faithfully flat](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Flat/Basic.html#Module.FaithfullyFlat.of_bijective_quotientMap_maximalIdeal_pow).
- **The completed holomorphic stalk is a power series ring**: Taylor series identify the completion of the holomorphic germs at a point of `ℂⁿ` with [`ℂ⟦z₁,…,zₙ⟧`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Basic.html#TauCeti.holomorphicStructureSheaf.adicCompletionEquiv). On a closed analytic subspace, the [completed stalk](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Completion/Quotient.html#TauCeti.closedAnalyticSubspace.adicCompletionStalkEquiv) is power series modulo the Taylor expansions of the ideal, with nilpotents kept.
- **Complex points are the closed points (affine case)**: the analytic model of `Spec(ℂ[X]/I)` maps [onto the closed points](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.range_toSpecQuotient_base) of the scheme, and it does so [injectively](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.toSpecQuotient_base_injective).
- **Principal opens analytify to analytic opens**: the analytic model of `D(p)` is an open subspace, and it is [the pullback of `D(p) ⊆ Spec(ℂ[X]/I)`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/BasicOpen.html#Ideal.isPullback_toSpecQuotient_basicOpenProjection) along the comparison map.
- **Montel's theorem in several variables**: a [locally bounded sequence of holomorphic maps](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Basic.html#TauCeti.montel) on an open subset of a space such as `ℂⁿ` has a locally uniformly convergent subsequence with holomorphic limit.

### Notable definitions and infrastructure

- [`ComplexAnalyticSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Basic.html#TauCeti.ComplexAnalyticSpace) is the category the roadmap builds on. Its objects are locally ringed spaces over `Spec ℂ` that are locally modelled on `(V(J), 𝒪_U/J)`. Nilpotents are kept, and no Hausdorff condition is imposed. Complex manifolds belong to it, and spaces can be [restricted to opens](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/OpenSubspace.html#TauCeti.ComplexAnalyticSpace.restrict) and [glued](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Gluing.html#TauCeti.ComplexAnalyticSpace.GlueData.glued).
- [`Ideal.toComplexAnalyticSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.toComplexAnalyticSpace) is the affine chart of analytification: the analytic subspace cut out by `I`, with no radical taken. It comes with a [comparison map](https://taucetiproject.org/docs/TauCeti/Geometry/ComplexAnalyticSpace/Affine/Scheme.html#Ideal.toSpecQuotient) to `Spec(ℂ[X]/I)`, basic-open charts, and closed inclusions for larger ideals.
- The [sheaf of differential operators](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferentialOperator/Basic.html#AlgebraicGeometry.Scheme.sheafOfDifferentialOperators) `D_X` on a scheme is filtered by order, and its order-zero part is the structure sheaf. This is the scheme-level part of C5.1's operator interface.

### Roadmap coverage

- **C-1 is partial.**
  - C-1.1 has the local models and their category, open restriction and gluing, affine analytification with its closed-point comparison, and basic-open charts. It still lacks analytification of arbitrary schemes and its universal property, general closed quotients, fibre products, coherence of the structure sheaf, and the étale, smooth and properness comparisons.
  - C-1.2's `completedAnalyticStalkComparison` is proved on affine charts: the local homomorphism, the isomorphism on completions, and flatness. It still lacks the general-scheme case, exact analytification of coherent modules, and the whole algebraic-space quotient `complexSpaceAnalytification`.
  - C-1.3 and C-1.4 are untouched.
- **C1 is partial.** It has only C1.6's several-variable Montel theorem.
- **C5 is partial.** It has only `D_X` and its order filtration from C5.1.
- **C0, C2, C3, C4 and C6** are untouched.

## The frontier

- **Scheme analytification.** Affine charts, basic opens as pullbacks, and gluing of spaces and morphisms are all in place. What remains is to glue the affine models over an arbitrary affine cover, and then prove the universal property `Hom(A, X^an) ≃ Hom(A, X)` and functoriality.
- **Closed quotients and fibre products.** The only closed quotients so far are inclusions of affine models for larger polynomial ideals. Quotients by a general finitely generated ideal sheaf, and fibre products of analytic spaces, are still to be built.
- **Coherence and C0.** No coherence result for the holomorphic structure sheaf was found in the tree. It needs Oka coherence through RealAnalyticGeometry R3.2 item 0, and all of C0 waits on it, including exact analytification of coherent modules.
- **C1.6 functional analysis.** `frechetOpenMapping` and `schwartzFiniteness` do not depend on analytic spaces, so they can be done now. Montel exists in relative-compactness form, and as compactness of restriction on bounded holomorphic functions. It has not been stated as compactness of the restriction map between Fréchet spaces of holomorphic functions.
- **Principal parts.** C5.1's next algebraic step after `D_X`; the tree has none for differential operators.
