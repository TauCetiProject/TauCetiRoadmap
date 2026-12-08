<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sym^j connection expansion of symbols, formal adjoints of general bundle operators, weighted-circle Bochner counterexample","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"full bundle and density Schwartz kernel theorem with proper support is not established in the supplied material","state":"partial"},{"id":"Layer 4","remaining":"atlas independence of patched global quantization; global principal-symbol exact sequence","state":"partial"},{"id":"Layer 5","remaining":"bundle Besov and Zygmund spaces; Haar averaging for group actions on bundles","state":"partial"},{"id":"Layer 6","remaining":"index independence of s and metric for P itself; nonlinear four-dimensional bootstrap example","state":"partial"},{"id":"Layer 7","remaining":"classical A^z for all real z and even-order bundle operators; equivariant product index; Green operator and comparison with K5a","state":"partial"},{"id":"Layer 8","remaining":"normalized pullback on H^2; resolvent and spectral-projection intertwining","state":"partial"},{"id":"Layer 9","remaining":"continuity and composition of pullback of distributional sections on bundles","state":"partial"}],"readme_sha":"1beba27726fd6066fb32d8e4bf4ab512b035dcd25c8d874b8fa6a144672b859b","roadmap":"PseudodifferentialOperators","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done, and the Euclidean theory of Layers 3–6 and 9 is essentially complete. On compact bases, elliptic operators between bundles are Fredholm, with a homotopy-invariant index, and L² forms have their Hodge–Kodaira decomposition. Not yet done: general classical powers A^z, the equivariant product index, atlas independence of the global calculus, and Layer 8 transplantation.

### Named results

- **The Hodge–Kodaira decomposition**: on a compact oriented Riemannian manifold, every L² form of positive degree is Dα + h + δβ with h weakly closed and coclosed ([`range_adjoint_weakCodifferential_sup_harmonicSpace_sup_range_adjoint_weakExtDeriv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/ClosedRange.html#TauCeti.L2Form.range_adjoint_weakCodifferential_sup_harmonicSpace_sup_range_adjoint_weakExtDeriv)).
- **The product index formula**: for elliptic classical P and Q of positive order with elliptic formal adjoints, the even-to-odd block of D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm with index ind P · ind Q ([`index_evenToOddPart_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum.html#TauCeti.IsSectionClassicalElliptic.index_evenToOddPart_gradedTensorSum_hermitianDilation)).
- **The index of an elliptic complex is its Euler characteristic**: a complex of classical operators of common positive order folds into one operator whose index is the alternating sum of the cohomology dimensions ([`index_sectionChartSobolevExtension_sum_comp_comp_add_sum_comp_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/GradedComplex.html#TauCeti.IsSectionClassicalElliptic.index_sectionChartSobolevExtension_sum_comp_comp_add_sum_comp_comp)).
- **Homotopy invariance of the index**: the index, and the equivariant index, is constant along a principal-symbol homotopy smooth in charts ([`index_sectionChartSobolevExtension_eq_of_contDiffOn_homotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Index.html#TauCeti.index_sectionChartSobolevExtension_eq_of_contDiffOn_homotopy)).
- **Distributional elliptic regularity on bundles**: on a σ-compact manifold, an elliptic classical operator of order m loses exactly m orders on distributional sections, on the local H^(s,p) scale for 1 < p < ∞ ([`isLocallyMemSobolevAt_extendBundleDistributionCLM_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/BesselPotential/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isLocallyMemSobolevAt_extendBundleDistributionCLM_iff)).

### Notable definitions and infrastructure

- **Classical pseudodifferential operators on bundles**: the class of the index theorems, closed under left inverses of elliptic members ([`mem_sectionClassicalPseudodifferentialOperators_of_comp_eq_id`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Inverse.html#TauCeti.IsSectionClassicalElliptic.mem_sectionClassicalPseudodifferentialOperators_of_comp_eq_id)) and containing elliptic operators of every real order on every bundle.
- **Bessel-potential spaces H^(s,p) of bundle sections**: for s > n/p they are closed under smooth bilinear products ([`memBesselPotential_ofSection_bilin_of_finrank_lt_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/Algebra.html#TauCeti.SquareChartPartition.memBesselPotential_ofSection_bilin_of_finrank_lt_mul)), the product estimate the nonlinear bootstrap needs.
- **Haar averaging of classical operators**: under a measure-preserving action of a compact group on a compact manifold, the average of a classical operator is classical ([`exists_mem_classicalPseudodifferentialOperators_apply_eq_integral_pushforwardOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/HaarAverage.html#TauCeti.exists_mem_classicalPseudodifferentialOperators_apply_eq_integral_pushforwardOperator)). So far this covers scalar operators only.

### Roadmap coverage

Layer 2 is done; the other eight layers are partial.

- **Layer 1** lacks the Sym^j∇^j connection expansion, general bundle formal adjoints and the weighted-circle Bochner counterexample.
- **Layers 3, 4 and 5** are essentially complete on ℝⁿ, including Calderón–Vaillancourt and Kato–Ponce. On bundles there are Kuranishi changes of chart and frame, chart symbols of compositions, and Sobolev-scale chart quantization. Missing: the bundle Schwartz kernel theorem with proper support, atlas independence, the global principal-symbol sequence, bundle Besov and Zygmund spaces, and averaging for group actions on bundles.
- **Layer 6** has Fredholm theory on compact bases, distributional elliptic regularity on bundles, and solvability of the transpose on H^(s,p). Not established: index independence of s and the metric for P itself, and the four-dimensional nonlinear bootstrap.
- **Layer 7** has index invariance under change of order, the graded product index formula, and the Euler-characteristic index of folded elliptic complexes. It has smooth Hodge decompositions for elliptic complexes, the L² Hodge–Kodaira decomposition, and classical powers of scalar Laplace-type operators. Missing: classical A^z for every real z and for even-order bundle operators, and the equivariant product index. Identification of the de Rham objects with K5a's is not established in the supplied material.
- **Layer 8** has Sunada isospectrality for weak H¹ eigenspaces and the self-adjoint H² realization of 1 − Δ. Missing: the normalized pullback on H² and the intertwining of resolvents and spectral projections.
- **Layer 9** is complete on ℝⁿ. On bundles it has tensor products, pushforward, the diagonal product and elliptic-test-operator characterizations of wave front sets; continuity and composition of bundle pullback are not established.

## The frontier

- **Classical elliptic powers**: Seeley's resolvent parametrix now acts on a bundle's Sobolev scale, and Hermitian positive symbols are parameter-elliptic on sectors. What remains is classicality of A^z, with principal symbol σ(A)^z, for every real z and for positive even-order bundle operators.
- **The equivariant product index**: carry the graded product formula to the quantized, equivariant external product; Haar averaging must first reach group actions on bundles.
- **Elliptic-complex Hodge theory**: the L² and smooth Hodge decompositions are in place; the Green operator on the kernel complement, finite cohomology for general complexes, and the comparison with K5a remain unestablished here.
- **Layer 8 transplantation**: the normalized pullback on H² and the intertwining of resolvents and spectral projections.
- **Global symbol calculus**: atlas independence of the patched quantization and the principal-symbol exact sequence on bundles.
