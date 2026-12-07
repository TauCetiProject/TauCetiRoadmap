<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sym^j connection expansion of symbols, formal adjoints of general bundle operators, weighted-circle Bochner counterexample","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"full bundle and density Schwartz kernel theorem with proper support is not established in the supplied material","state":"partial"},{"id":"Layer 4","remaining":"atlas independence of patched global quantization; global principal-symbol exact sequence","state":"partial"},{"id":"Layer 5","remaining":"bundle Besov and Zygmund spaces; operator mapping on compact bundles; equivariant averaging on manifolds","state":"partial"},{"id":"Layer 6","remaining":"index independence of s and metric; nonlinear four-dimensional bootstrap example","state":"partial"},{"id":"Layer 7","remaining":"A^z classical for all real z and even-order bundle operators; assembled product index; elliptic-complex Hodge theory","state":"partial"},{"id":"Layer 8","remaining":"scalar Laplacian H^2 realization, normalized pullback on H^2, resolvent and spectral-projection intertwining","state":"partial"},{"id":"Layer 9","remaining":"continuity and composition of pullback of distributional sections on bundles","state":"partial"}],"readme_sha":"1beba27726fd6066fb32d8e4bf4ab512b035dcd25c8d874b8fa6a144672b859b","roadmap":"PseudodifferentialOperators","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done, and the Euclidean theory of Layers 3–6 and 9 is essentially complete. On bundles over compact manifolds, elliptic operators are Fredholm, and their index is invariant under change of order and under smooth symbol homotopies. Hörmander's product of distributional sections is also proved. Not yet established: classical complex powers A^z, the assembled product index, atlas independence of the global quantization, and the principal-symbol sequence.

### Named results

- **Homotopy invariance of the index**: on a compact manifold, the index of an elliptic classical operator between bundles is constant along a homotopy of principal symbols that is jointly smooth in the parameter when read in charts. The equivariant index is constant as well ([`index_sectionChartSobolevExtension_eq_of_contDiffOn_homotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Index.html#TauCeti.index_sectionChartSobolevExtension_eq_of_contDiffOn_homotopy)).
- **Invariance of the index under change of order**: composing an elliptic classical operator between bundles with A^(±σ) leaves its index unchanged, where A is a strictly positive elliptic realization with compact resolvent ([`exists_index_sectionChartSobolevExtension_comp_negPow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Power/Index.html#TauCeti.IsSectionClassicalElliptic.exists_index_sectionChartSobolevExtension_comp_negPow_eq)).
- **Hörmander's product theorem for distributional sections** (Theorem 8.2.10): when S and T have no opposite covectors, their external tensor product pulls back along the diagonal, and the pullback is their product ([`mapCLM_bundlePullback_diagonalWithLp_externalTensorProduct_eq_bundleProduct`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/WaveFrontSet/Product/BundleDiagonal.html#TauCeti.BundleDistribution.mapCLM_bundlePullback_diagonalWithLp_externalTensorProduct_eq_bundleProduct)).
- **Distributional elliptic regularity**: on ℝⁿ, if a properly supported operator P has an elliptic classical symbol of order m, then Pu ∈ H^s near x forces u ∈ H^(s+m) near x. The same holds on the H^(s,p), Besov and Hölder scales ([`IsElliptic.isLocallySobolevAt_of_quantizeDistribution`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/ProperSupport/EllipticRegularity.html#TauCeti.ClassicalSymbol.IsElliptic.isLocallySobolevAt_of_quantizeDistribution)).
- **The Calderón–Vaillancourt theorem**: an order-zero symbol with estimates uniform in x is bounded on L²(ℝⁿ), with the norm controlled by finitely many derivatives. It is also bounded on Lᵖ for 1 < p < ∞ ([`exists_quantizeUniformOrderZeroLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/CalderonVaillancourt.html#TauCeti.Symbol.exists_quantizeUniformOrderZeroLp)).

### Notable definitions and infrastructure

- **Classical pseudodifferential operators on bundles over compact manifolds**: the class in which the index theorems are stated. It is closed under left inverses of elliptic members ([`mem_sectionClassicalPseudodifferentialOperators_of_comp_eq_id`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Inverse.html#TauCeti.IsSectionClassicalElliptic.mem_sectionClassicalPseudodifferentialOperators_of_comp_eq_id)), and its operators of order −∞ are exactly those whose chart symbols are smoothing.
- **Compatibility of chart symbols**: two chart symbols are compatible exactly when one is the complete Kuranishi change of coordinates and frames of the other ([`isSectionChartSymbolCompatible_iff_forall_isAsymptoticSum_frameChange_kuranishiTerm`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/FullSymbol.html#TauCeti.isSectionChartSymbolCompatible_iff_forall_isAsymptoticSum_frameChange_kuranishiTerm)). This is the local input for atlas independence.
- **Bessel-potential spaces H^(s,p) of bundle sections**: they have metric duality ([`exists_besselPotentialDualEquiv_of_contMDiffRiemannianMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/BundleDistribution/MetricDuality.html#TauCeti.SquareChartPartition.exists_besselPotentialDualEquiv_of_contMDiffRiemannianMetric)) and density of smooth sections. Operators on the p = 2 scale interpolate.

### Roadmap coverage

Layer 2 is done; the other eight layers are partial.

- **Layer 1** lacks the Sym^j∇^j connection expansion, formal adjoints of general bundle operators and the weighted-circle Bochner counterexample.
- **Layers 3, 4 and 5** are essentially complete on ℝⁿ, now including the Kato–Ponce fractional Leibniz rule. On bundles, chart quantizations are related by Kuranishi's expansion, with an exact compatibility criterion. Still missing are atlas independence of the patched quantization, the global principal-symbol sequence, and bundle Besov and Zygmund spaces.
- **Layer 6** has Fredholm theory on compact bases with homotopy invariance for smooth symbol families. Index independence of s and the metric and the nonlinear bootstrap example are not established here.
- **Layer 7** has index invariance under change of order, Seeley's resolvent parametrix, and classical negative powers for scalar Laplace-type operators. It also has the graded kernel product formula, H¹ density of pure tensors on products, and abstract Hilbert-complex Hodge theory. The product index itself is not yet assembled.
- **Layer 8** has Sunada isospectrality for weak H¹ eigenspaces, but not the H² realization or resolvent intertwining.
- **Layer 9** is complete on ℝⁿ. On bundles it has tensor products, pushforward, the normal topology and the diagonal product. Continuity and composition theorems for bundle pullback are not established in the supplied material.

## The frontier

- **The product index**: realize D = D_P ⊗ 1 + Γ ⊗ D_Q on the product H¹ domain, prove that it is Fredholm, and compare it with classical product operators. The density, eigensection and kernel-dimension ingredients are in place.
- **Classical elliptic powers**: extend the negative powers from scalar Laplace-type operators to every real z and to positive even-order operators on bundles, with principal symbol σ(A)^z.
- **Global symbol calculus**: atlas independence of the patched quantization and the principal-symbol exact sequence on bundles. The compatibility criterion they rest on is proved.
- **Remaining Fredholm theory**: index independence of s and of the metric, and the four-dimensional nonlinear bootstrap.
- **Elliptic-complex Hodge theory**: apply the abstract Hilbert-complex decomposition to de Rham and other elliptic complexes on compact bases.
