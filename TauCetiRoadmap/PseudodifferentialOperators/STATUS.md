<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sym^j connection expansion of symbols, formal adjoints of general bundle operators, weighted-circle Bochner counterexample","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"full bundle and density Schwartz kernel theorem with proper support is not established in the supplied material","state":"partial"},{"id":"Layer 4","remaining":"atlas independence of patched global quantization; global principal-symbol exact sequence","state":"partial"},{"id":"Layer 5","remaining":"bundle Besov and Zygmund spaces; equivariant averaging on manifolds","state":"partial"},{"id":"Layer 6","remaining":"index independence of s and metric for P itself; nonlinear four-dimensional bootstrap example","state":"partial"},{"id":"Layer 7","remaining":"classical A^z for all real z and even-order bundle operators; equivariant product index; de Rham Hodge decomposition","state":"partial"},{"id":"Layer 8","remaining":"normalized pullback on H^2; resolvent and spectral-projection intertwining","state":"partial"},{"id":"Layer 9","remaining":"continuity and composition of pullback of distributional sections on bundles","state":"partial"}],"readme_sha":"1beba27726fd6066fb32d8e4bf4ab512b035dcd25c8d874b8fa6a144672b859b","roadmap":"PseudodifferentialOperators","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done, and the Euclidean theory of Layers 3–6 and 9 is essentially complete. On compact bases, elliptic operators between bundles are Fredholm. Their index is invariant under homotopy and change of order, multiplies for the graded product model, and is the Euler characteristic for folded elliptic complexes. Not yet done: general classical powers A^z, the equivariant product index, Hodge theory for complexes, atlas independence, and Layer 8 transplantation.

### Named results

- **The product index formula**: for elliptic classical P and Q of positive order with elliptic formal adjoints, the even-to-odd block of D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm with index ind P · ind Q ([`index_evenToOddPart_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum.html#TauCeti.IsSectionClassicalElliptic.index_evenToOddPart_gradedTensorSum_hermitianDilation)).
- **The index of an elliptic complex is its Euler characteristic**: a complex of classical operators of common positive order folds into one operator, elliptic exactly when the complex is, whose index is the alternating sum of the cohomology dimensions ([`index_sectionChartSobolevExtension_sum_comp_comp_add_sum_comp_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/GradedComplex.html#TauCeti.IsSectionClassicalElliptic.index_sectionChartSobolevExtension_sum_comp_comp_add_sum_comp_comp)).
- **Homotopy invariance of the index**: the index, and the equivariant index, of an elliptic operator between bundles is constant along a principal-symbol homotopy smooth in charts ([`index_sectionChartSobolevExtension_eq_of_contDiffOn_homotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Index.html#TauCeti.index_sectionChartSobolevExtension_eq_of_contDiffOn_homotopy)).
- **Hörmander's product theorem for distributional sections** (Theorem 8.2.10): if S and T have no opposite covectors, their external tensor product pulls back along the diagonal, and the pullback is their product ([`mapCLM_bundlePullback_diagonalWithLp_externalTensorProduct_eq_bundleProduct`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/WaveFrontSet/Product/BundleDiagonal.html#TauCeti.BundleDistribution.mapCLM_bundlePullback_diagonalWithLp_externalTensorProduct_eq_bundleProduct)).
- **Distributional elliptic regularity**: on ℝⁿ, if P is properly supported with an elliptic classical symbol of order m and Pu is H^s near x, then u is H^(s+m) near x. Also on the H^(s,p), Besov and Hölder scales ([`IsElliptic.isLocallySobolevAt_of_quantizeDistribution`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/ProperSupport/EllipticRegularity.html#TauCeti.ClassicalSymbol.IsElliptic.isLocallySobolevAt_of_quantizeDistribution)).

### Notable definitions and infrastructure

- **Classical pseudodifferential operators on bundles over compact manifolds**: the class in which the index theorems are stated, closed under left inverses of elliptic members ([`mem_sectionClassicalPseudodifferentialOperators_of_comp_eq_id`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Inverse.html#TauCeti.IsSectionClassicalElliptic.mem_sectionClassicalPseudodifferentialOperators_of_comp_eq_id)).
- **The density transpose** of a continuous map between bundle tests ([`densityTranspose`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/Distribution/DensityTranspose.html#ContinuousLinearMap.densityTranspose)): every classical pseudodifferential operator has one, so it acts on distributional sections, extending its action on smooth sections.
- **Bessel-potential spaces H^(s,p) of bundle sections**: with metric duality and dense smooth sections; for s > n/p they are closed under smooth bilinear products ([`memBesselPotential_ofSection_bilin_of_finrank_lt_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/Algebra.html#TauCeti.SquareChartPartition.memBesselPotential_ofSection_bilin_of_finrank_lt_mul)), the product estimate the nonlinear bootstrap needs.

### Roadmap coverage

Layer 2 is done; the other eight layers are partial.

- **Layer 1** lacks the Sym^j∇^j connection expansion, general bundle formal adjoints and the weighted-circle Bochner counterexample.
- **Layers 3, 4 and 5** are essentially complete on ℝⁿ, including Calderón–Vaillancourt and Kato–Ponce. On bundles there are Kuranishi changes of chart and frame, an exact chart-symbol compatibility criterion and Sobolev-scale chart quantization. Missing: the bundle Schwartz kernel theorem with proper support, atlas independence, the global principal-symbol sequence, and bundle Besov and Zygmund spaces.
- **Layer 6** has Fredholm theory on compact bases, patching of local parametrices, and solvability of the transpose on H^(s,p) via the formal adjoint's smooth kernel. Not established: index independence of s and the metric for P itself, and the four-dimensional nonlinear bootstrap.
- **Layer 7** has index invariance under change of order, the graded product index formula, and the Euler-characteristic index of folded elliptic complexes. It has classical powers of both signs for scalar Laplace-type operators and invariant powers of invariant connection Laplacians. Missing: classical A^z for every real z and for even-order bundle operators, the equivariant product index, and the de Rham Hodge decomposition.
- **Layer 8** has Sunada isospectrality for weak H¹ eigenspaces and the self-adjoint H² realization of 1 − Δ with compact resolvent. Missing: the normalized pullback on H² and the intertwining of resolvents and spectral projections.
- **Layer 9** is complete on ℝⁿ. On bundles it has tensor products, pushforward, the diagonal product and elliptic-test-operator characterizations of wave front sets; continuity and composition of bundle pullback are not established.

## The frontier

- **The equivariant product index**: carry the graded product formula through the order normalizations and the cutoff symbol A_χ to the quantized, equivariant external product.
- **Classical elliptic powers**: extend classicality from scalar Laplace-type operators to every real z and to positive even-order bundle operators, with principal symbol σ(A)^z. A weakly parametric resolvent parametrix has begun.
- **Elliptic-complex Hodge theory**: with the Hodge Laplacian elliptic, what remains is the Green operator, the Hodge splitting and finite cohomology for the de Rham complex, and the comparison with K5a.
- **Layer 8 transplantation**: the normalized pullback on H² and the intertwining of resolvents and spectral projections.
- **Global symbol calculus**: atlas independence of the patched quantization and the principal-symbol exact sequence on bundles.
