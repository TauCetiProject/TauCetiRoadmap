<!--tauceti-status:v1 {"roadmap":"DynamicalDegreesOfRationalMaps","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the normalization lift of §1.4: f̃ = ν⁻¹ ∘ f ∘ ν, its graph mapping onto Γ_f, and compatibility with iteration","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"05fbdf62e094360895d8e1499618d2e72de3874441fd5ac3704d87a037b40b5c","roadmap":"DynamicalDegreesOfRationalMaps","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: DynamicalDegreesOfRationalMaps

This file documents the status of the DynamicalDegreesOfRationalMaps roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, covering the function fields, topological degree and graphs of dominant rational maps, is done except for the lift of a map to the normalization (§1.4). Layers 2 to 6 have not begun: there are no higher-dimensional intersection numbers, Hodge-type inequalities, degrees or dynamical degrees yet.

### Named results

- **The graph theorem** — for a rational map between proper schemes over a field, the graph is integral of the dimension of the source. Its first projection is proper and an isomorphism over the domain of definition, and its second projection is surjective when the map is dominant. This is the roadmap's acceptance statement [`graph_isIntegral_and_projections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Basic.html#AlgebraicGeometry.Scheme.RationalMap.graph_isIntegral_and_projections). When e(f) ≠ 0 the [second projection is an alteration](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Alteration.html#AlgebraicGeometry.Scheme.RationalMap.isAlteration_graphSnd) of degree e(f).
- **Invariance of the topological degree under extension of the field** — if X and Y stay integral after base change along K'/K, then e(f_{K'}) = e(f), in every dimension ([`topologicalDegree_eq_of_isPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/BaseChange/TopologicalDegree.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree_eq_of_isPullback)).
- **Topological degree one characterizes birational maps** — a dominant rational map of integral separated schemes has e(f) = 1 exactly when it is the rational map of a partial isomorphism ([`topologicalDegree_eq_one_iff_exists_partialIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/TopologicalDegree/Birationality.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree_eq_one_iff_exists_partialIso)).
- **Varieties up to dominant rational maps are their function fields** — the function-field functor from integral schemes of finite type with dominant rational maps is [fully faithful](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/FunctionField/Category.html#TauCeti.AlgebraicGeometry.DominantRationalMapCat.fullyFaithfulFunctionFieldFunctor), with [essential image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/FunctionField/Category.html#TauCeti.AlgebraicGeometry.DominantRationalMapCat.essImage_functionFieldFunctor) the finitely generated field extensions.
- **Multiplicativity of the topological degree** — e(g ∘ f) = e(f)·e(g) for dominant rational maps ([`topologicalDegree_comp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/TopologicalDegree/Basic.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree_comp)), and e(f) is positive exactly when source and target have the same dimension.

### Notable definitions and infrastructure

- **The topological degree** [`topologicalDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/TopologicalDegree/Basic.html#AlgebraicGeometry.Scheme.RationalMap.topologicalDegree) is the dimension of K(X) over f\*K(Y) and counts inseparable degree. It agrees with the rank of a finite flat morphism and is the value λ_d is meant to take.
- **The graph** [`graph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Basic.html#AlgebraicGeometry.Scheme.RationalMap.graph) is the scheme-theoretic image of the map on its domain and does not depend on the representative. Over a separated base it is [isomorphic to the graph closure in X ×_S Y](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/Graph/Basic.html#AlgebraicGeometry.Scheme.RationalMap.graphIsoGraphClosure), so it is the Γ_f ⊆ X ×_K Y on which the degrees of Layer 4 are to be intersection numbers.
- **The correspondence of a composite** [`compositeCorrespondence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Birational/CompositeCorrespondence/Basic.html#AlgebraicGeometry.Scheme.RationalMap.compositeCorrespondence) maps birationally onto the graphs of f and g ∘ f, and with degree e(f) onto the graph of g. It is the geometric input to sub-multiplicativity.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.3 are proved: pullback of function fields and determination of a map by it, finiteness, multiplicativity, birationality, the graph with its projections and the inverse of a birational map, and the correspondence of a composite. In §1.4 the base-changed map is characterized, its graph is the base change of the graph, and e(f_{K'}) = e(f) is proved in every dimension. Only the normalization lift is missing. Layers 2 (intersection numbers), 3 (positivity), 4 (degrees), 5 (dynamical degrees and entropy) and 6 (projective and affine space) are untouched. The curve-level intersection numbers and nef classes in the library come from supplier roadmaps, not from these layers.

## The frontier

- **The normalization lift** — define f̃ = ν⁻¹ ∘ f ∘ ν on the normalization, show that ν × ν maps its graph properly and birationally onto Γ_f, and show that lifting commutes with iteration. This is the last item of Layer 1.
- **The component formula** — the first item of Layer 2. It writes an intersection number on a closed subscheme as the length-weighted sum over its top-dimensional components, and it rests on the numerical intersection in every dimension supplied by CyclotomicClassGroupsAndStickelberger §4.3.
- **Real intersection forms and nef real classes** — §2.3, the symmetric multilinear extension to Pic(X) ⊗ ℝ. Every later inequality and the definition of a real polarization use it.
- **Mixed degrees on the graph** — §4.1, defining deg_k(f; L, M) as an intersection number on Γ_f. The graph side is ready, but it waits on Layer 2's intersection numbers.
- **Siu and Khovanskii–Teissier over an arbitrary field** — Layer 3's summit, blocked on Layer 2 and on the reduction to an algebraically closed field in §2.4.
