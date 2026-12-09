<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sym^j connection expansion of symbols; weighted-circle Bochner counterexample","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"density-twisted coefficient bundle and transpose comparisons for the bundle Schwartz kernel theorem","state":"partial"},{"id":"Layer 4","remaining":"atlas independence of patched global quantization; global principal-symbol exact sequence","state":"partial"},{"id":"Layer 5","remaining":"bundle Besov and Zygmund spaces; Haar averaging for group actions on bundles","state":"partial"},{"id":"Layer 6","remaining":"index independence of s and metric for P itself; nonlinear four-dimensional bootstrap example","state":"partial"},{"id":"Layer 7","remaining":"classical A^z for every real z with symbol sigma^z and for bundle operators; equivariant product index; K5a de Rham comparison","state":"partial"},{"id":"Layer 8","remaining":"normalized pullback on H^2; resolvent and spectral-projection intertwining","state":"partial"},{"id":"Layer 9","remaining":"continuity of pullback of distributional sections on bundles for fixed wave front cones","state":"partial"}],"readme_sha":"1beba27726fd6066fb32d8e4bf4ab512b035dcd25c8d874b8fa6a144672b859b","roadmap":"PseudodifferentialOperators","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done. The Euclidean theory of Layers 3–6 and 9 is essentially complete and largely carried to bundles. On compact bases there is Fredholm theory, Hodge theory for elliptic complexes and classical Green operators. Still open: classical A^z for every real z and for bundle operators, the equivariant product index, atlas independence of the global calculus, and the H² and spectral half of the Layer 8 transplantation.

### Named results

- **The Schwartz kernel theorem on vector bundles**: every continuous linear map from the bundle tests of W over N to functionals on the bundle tests of V over M is the operator of a unique kernel on V ⊠ W over M × N ([`existsUnique_externalTensorKernelOperator_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/SchwartzKernel.html#ContinuousLinearMap.existsUnique_externalTensorKernelOperator_eq)).
- **The Hodge–Kodaira decomposition**: on a compact oriented Riemannian manifold, every L² form of positive degree is Dα + h + δβ, with h weakly closed and coclosed ([`range_adjoint_weakCodifferential_sup_harmonicSpace_sup_range_adjoint_weakExtDeriv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/ClosedRange.html#TauCeti.L2Form.range_adjoint_weakCodifferential_sup_harmonicSpace_sup_range_adjoint_weakExtDeriv)).
- **The Green operator is pseudodifferential**: for a self-adjoint elliptic classical operator with compact resolvent on a compact manifold, the inverse on the kernel complement is classical, with principal symbol σ(P)⁻¹ ([`sectionClassicalPrincipalSymbol_comp_eq_id_and_comp_eq_id_of_toLp_eq_greenOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/Green.html#TauCeti.IsSectionClassicalElliptic.sectionClassicalPrincipalSymbol_comp_eq_id_and_comp_eq_id_of_toLp_eq_greenOperator)).
- **The product index formula**: for elliptic classical P and Q of positive order with elliptic formal adjoints, the even-to-odd block of D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm with index ind P · ind Q ([`index_evenToOddPart_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum.html#TauCeti.IsSectionClassicalElliptic.index_evenToOddPart_gradedTensorSum_hermitianDilation)).
- **Microlocal elliptic regularity on bundles**: for an elliptic classical operator P on a σ-compact manifold, distributional sections satisfy WF(u) ⊆ WF(Pu) ∪ Char(P), with Sobolev analogues ([`waveFrontSet_subset_waveFrontSet_extendBundleDistributionCLM_union`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/WaveFrontSet/BundleDistribution.html#TauCeti.BundleTest.waveFrontSet_subset_waveFrontSet_extendBundleDistributionCLM_union)).

### Notable definitions and infrastructure

- **Full symbols on bundles**: in suitable charts every classical operator between bundles has a full symbol, and full symbols compose and take formal adjoints. Two operators differ by a smoothing operator exactly when they share all full symbols ([`sub_mem_sectionSmoothingPseudodifferentialOperators_iff_forall_hasSectionChartFullSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/FullSymbol/Existence.html#TauCeti.sub_mem_sectionSmoothingPseudodifferentialOperators_iff_forall_hasSectionChartFullSymbol)).
- **Seeley's weakly parametric calculus**: the resolvent integral of an operator-valued parametrix is classical for full expansions ([`exists_classicalSymbol_balakrishnanIntegral_of_isDecayingAsymptoticSum_expansionRight`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Symbol/WeakParameter/Expansion/Basic.html#TauCeti.WeakParameterSymbol.exists_classicalSymbol_balakrishnanIntegral_of_isDecayingAsymptoticSum_expansionRight)). This makes the positive and negative powers of scalar Laplace-type operators classical.
- **The small-cone external product of symbols**: the cut-off block symbol of P, P*, Q and Q*, elliptic when they are ([`smallConeExternalProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Symbol/Classical/ExternalProduct.html#TauCeti.ClassicalSymbol.smallConeExternalProduct)). The equivariant product index must quantize it.

### Roadmap coverage

Layer 2 is done; the other eight layers are partial.

- **Layer 1** now has ∇* with the rough Laplacian as ∇†∇, and principal symbols of density transposes. It lacks the Sym^j∇^j connection expansion and the weighted-circle Bochner counterexample.
- **Layers 3, 4 and 5** are essentially complete on ℝⁿ. On bundles they now include the kernel theorem, full-symbol composition and adjoints, W^(k,p) elliptic regularity and the smoothing-operator characterization. Missing: the density-twisted coefficient form of the kernel theorem, atlas independence, the global principal-symbol sequence, bundle Besov and Zygmund spaces, and Haar averaging on bundles.
- **Layer 6** lacks index independence from s and the metric for P itself, and the nonlinear bootstrap.
- **Layer 7** has the graded product index, the Euler-characteristic index of complexes, and Green operators with smooth Hodge splittings. The complex de Rham results now include degrees 0 and m. Scalar Laplace-type powers are classical. Missing: A^z for every real z with symbol σ^z, powers of bundle operators, the equivariant product index, and the comparison with K5a's de Rham objects.
- **Layer 8** has Sunada isospectrality for weak H¹ eigenspaces, the H² realization of 1 − Δ, and normalized pullback preserving H¹.
- **Layer 9** is complete on ℝⁿ and now has wave front estimates for pseudodifferential operators on bundles. Continuity of pullback on bundles is not established.

## The frontier

- **Classical elliptic powers**: positive and negative powers of scalar Laplace-type operators are classical. It is not established here that this gives A^z for every real z with principal symbol σ(A)^z. On bundles, negative powers so far are only chart quantizations of Seeley's symbol.
- **The equivariant product index**: the block symbols and the Hermitian-dilation form of the graded tensor sum are in place. What remains is to quantize the equivariant external product and compare indices, which first needs Haar averaging on bundles.
- **Layer 8 transplantation**: the H² domain identification under normalized pullback, and the intertwining of resolvents and spectral projections.
- **Global symbol calculus**: atlas independence of the patched quantization, and the principal-symbol exact sequence on bundles.
- **Distribution operations on bundles**: the density-coefficient and transpose comparisons for the kernel theorem, and continuity of pullback for fixed wave front cones.
