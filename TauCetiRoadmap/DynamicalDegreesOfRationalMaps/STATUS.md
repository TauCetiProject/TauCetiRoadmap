<!--tauceti-status:v1 {"roadmap":"DynamicalDegreesOfRationalMaps","to_sha":"759adc0d1492c0df6b270bb4bf3de2269ed7ae7a","ts":"2026-12-02T23:32:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the normalization lift of 1.4 and e(f_K') = e(f) when dim X = dim Y","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3e9454430eecbb750864a8fd1a14db7861d970952d5d2fb4d5a426c69a951d34","roadmap":"DynamicalDegreesOfRationalMaps","to_sha":"759adc0d1492c0df6b270bb4bf3de2269ed7ae7a"}-->
# Status: DynamicalDegreesOfRationalMaps

This file documents the status of the DynamicalDegreesOfRationalMaps roadmap up until `759adc0` (2026-12-02T23:32:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the function fields, topological degree and graphs of dominant rational maps, is done except for two items of §1.4: the lift to the normalization and the invariance of the topological degree under extension of the field in equal dimension. Layers 2 to 6 have not begun: there are no higher-dimensional intersection numbers, Hodge-type inequalities, degrees or dynamical degrees yet.

### Named results

- **The graph theorem** — for a rational map between proper schemes over a field, the graph is integral of the dimension of the source, its first projection is proper and an isomorphism over the domain of definition, and its second projection is surjective when the map is dominant; this is the roadmap's acceptance statement [`graph_isIntegral_and_projections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Basic.html#AlgebraicGeometry.Scheme.RationalMap.graph_isIntegral_and_projections).
- **The second projection is an alteration** — when the topological degree e(f) is nonzero, the projection of the graph to the target is proper, generically finite and of degree e(f) ([`isAlteration_graphSnd`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Alteration.html#AlgebraicGeometry.Scheme.RationalMap.isAlteration_graphSnd)).
- **Topological degree one characterizes birational maps** — a dominant rational map of integral separated schemes has e(f) = 1 exactly when it is the rational map of a partial isomorphism ([`topologicalDegree_eq_one_iff_exists_partialIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/TopologicalDegree/Birationality.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree_eq_one_iff_exists_partialIso)).
- **Varieties up to dominant rational maps are their function fields** — the function-field functor from integral schemes of finite type with dominant rational maps is [fully faithful](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/FunctionField/Category.html#TauCeti.AlgebraicGeometry.DominantRationalMapCat.fullyFaithfulFunctionFieldFunctor), with [essential image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/FunctionField/Category.html#TauCeti.AlgebraicGeometry.DominantRationalMapCat.essImage_functionFieldFunctor) the finitely generated field extensions.
- **Multiplicativity of the topological degree** — e(g ∘ f) = e(f)·e(g) for dominant rational maps ([`topologicalDegree_comp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/TopologicalDegree/Basic.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree_comp)), with e(f) positive exactly when source and target have the same dimension.

### Notable definitions and infrastructure

- **The topological degree** [`topologicalDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/TopologicalDegree/Basic.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree), the dimension of K(X) over f\*K(Y), counting inseparable degree; it agrees with the rank of a finite flat morphism and is the value λ_d is meant to take.
- **The graph** [`graph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Basic.html#AlgebraicGeometry.Scheme.RationalMap.graph), the scheme-theoretic image of the map on its domain, independent of the representative; the degrees of Layer 4 are to be intersection numbers on it.
- **The correspondence of a composite** [`compositeCorrespondence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/CompositeCorrespondence/Basic.html#AlgebraicGeometry.Scheme.RationalMap.compositeCorrespondence), which maps birationally onto the graphs of f and g ∘ f and with degree e(f) onto the graph of g: the geometric input to sub-multiplicativity.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.3 are proved: pullback, determination and its categorical form, finiteness, multiplicativity, birationality, agreement with the rank, the graph with its projections and the inverse of a birational map, and the correspondence of a composite with all three projection statements. In §1.4 the base change of a rational map is characterized, compatible with composition and dominance, and its graph is the base change of the graph; e(f_{K'}) = e(f) is proved only when the dimensions differ, and the normalization lift is absent. Layers 2 (intersection numbers), 3 (positivity), 4 (degrees), 5 (dynamical degrees and entropy) and 6 (projective and affine space) are untouched; the curve-level intersection numbers and nef classes in the library come from supplier roadmaps, not from these layers.

## The frontier

- **Topological degree under field extension, equal dimension** — prove e(f_{K'}) = e(f) when dim X = dim Y, by the free-basis argument of §1.4 through the function field of the base change; the unequal-dimension case is done.
- **The normalization lift** — define f̃ = ν⁻¹ ∘ f ∘ ν on the normalization, show ν × ν maps its graph properly and birationally onto Γ_f, and that lifting commutes with iteration.
- **The component formula** — the first item of Layer 2, writing an intersection number on a closed subscheme as the length-weighted sum over its top-dimensional components; it rests on the numerical intersection in every dimension supplied by CyclotomicClassGroupsAndStickelberger §4.3.
- **Real intersection forms and nef real classes** — §2.3, the symmetric multilinear extension to Pic(X) ⊗ ℝ that every later inequality and the definition of a real polarization use.
- **Siu and Khovanskii–Teissier over an arbitrary field** — Layer 3's summit, blocked on Layer 2 and on the reduction to an algebraically closed field of §2.4.
