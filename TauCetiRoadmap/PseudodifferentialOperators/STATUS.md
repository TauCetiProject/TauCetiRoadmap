<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sym^j connection expansion of symbols; weighted-circle Bochner counterexample","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"transpose comparison for the bundle Schwartz kernel theorem","state":"partial"},{"id":"Layer 4","remaining":"independence of the patched global quantization from the atlas; global principal-symbol exact sequence","state":"partial"},{"id":"Layer 5","remaining":"Haar averaging for fibrewise-linear group actions on bundles","state":"partial"},{"id":"Layer 6","remaining":"index independence of s and metric for P itself; nonlinear four-dimensional bootstrap beyond continuity","state":"partial"},{"id":"Layer 7","remaining":"classical A^z with symbol sigma^z for general positive elliptic and bundle operators; equivariant product index; K5a de Rham comparison","state":"partial"},{"id":"Layer 8","remaining":"normalized pullback on H^2; resolvent and spectral-projection intertwining","state":"partial"},{"id":"Layer 9","remaining":"continuity of pullback of distributional sections on bundles for fixed wave front cones","state":"partial"}],"readme_sha":"1beba27726fd6066fb32d8e4bf4ab512b035dcd25c8d874b8fa6a144672b859b","roadmap":"PseudodifferentialOperators","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done. The Euclidean theory of Layers 3–6 and 9 is essentially complete and largely carried to bundles; compact bases have Fredholm theory, Hodge theory and classical Green operators. Still open: classical A^z beyond scalar Laplace-type operators, the equivariant product index, atlas independence, the nonlinear bootstrap beyond continuity, and the H² and spectral half of Layer 8.

### Named results

- **The Schwartz kernel theorem on vector bundles** — distributional sections of V ⊠ Hom(W, |Λ|_N) over M × N correspond exactly to continuous linear maps from the tests of W to the distributional sections of V ([`sectionKernelOperatorEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Section/SchwartzKernel/KernelOperator.html#TauCeti.BundleDistribution.sectionKernelOperatorEquiv)).
- **The Hodge–Kodaira decomposition** — on a compact oriented Riemannian manifold, every L² form of positive degree is Dα + h + δβ, with h weakly closed and coclosed ([`range_adjoint_weakCodifferential_sup_harmonicSpace_sup_range_adjoint_weakExtDeriv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/ClosedRange.html#TauCeti.L2Form.range_adjoint_weakCodifferential_sup_harmonicSpace_sup_range_adjoint_weakExtDeriv)).
- **Green operators are pseudodifferential** — the group inverse of a formally self-adjoint elliptic classical operator on a compact manifold is classical, as is the Green operator of an elliptic complex ([`groupInverse_mem_sectionClassicalPseudodifferentialOperators`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/Green.html#TauCeti.IsSectionClassicalElliptic.groupInverse_mem_sectionClassicalPseudodifferentialOperators)).
- **The Schauder theorem for distributional sections** — an elliptic classical operator of integer order m between bundles loses exactly its order on the local C^(k,α) scale, 0 < α < 1 ([`isLocallyCkHolderAt_extendBundleDistributionCLM_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Besov/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isLocallyCkHolderAt_extendBundleDistributionCLM_iff)).
- **The product index formula** — for elliptic classical P and Q of positive order with elliptic formal adjoints, the even-to-odd block of D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm with index ind P · ind Q ([`index_evenToOddPart_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum.html#TauCeti.IsSectionClassicalElliptic.index_evenToOddPart_gradedTensorSum_hermitianDilation)).

### Notable definitions and infrastructure

- **The full-symbol quotient on bundles** — for charts and frames in which every operator has a full symbol, operators modulo order −∞ are exactly compatible families of full symbols modulo smoothing families, and composition is chartwise composition of symbols ([`sectionPatchedQuantizationQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/FullSymbol/Quotient.html#TauCeti.sectionPatchedQuantizationQuotientEquiv)).
- **Seeley's weakly parametric calculus** — the resolvent integral of an operator-valued parametrix is classical for full expansions ([`exists_classicalSymbol_balakrishnanIntegral_of_isDecayingAsymptoticSum_expansionRight`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Symbol/WeakParameter/Expansion/Basic.html#TauCeti.WeakParameterSymbol.exists_classicalSymbol_balakrishnanIntegral_of_isDecayingAsymptoticSum_expansionRight)). It makes the powers of scalar Laplace-type operators classical.
- **Real powers of positive bundle symbols** — positive Hermitian homogeneous symbols have real powers that are again smooth homogeneous symbols ([`sectionSymbolRpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Rpow.html#TauCeti.sectionSymbolRpow)). They supply the principal symbol σ^z that bundle powers need.

### Roadmap coverage

Layer 2 is done; the other eight layers are partial.

- **Layer 1** lacks the Sym^j∇^j connection expansion and the weighted-circle Bochner counterexample.
- **Layer 3** has the kernel theorem with the density-twisted coefficient bundle, and support and proper support of kernels; the transpose comparison is missing.
- **Layer 4** has full-symbol composition and adjoints on bundles, the fixed-chart quotient and square partitions. Missing: atlas independence and the global principal-symbol exact sequence.
- **Layer 5** has bundle Besov mapping and the Hölder–Zygmund identification for 0 < α < 1. Haar averaging covers only scalar operators.
- **Layer 6** lacks index independence from s and the metric for P itself; the nonlinear bootstrap reaches only continuity.
- **Layer 7** has the graded product index, Green operators for complexes, classical scalar Laplace-type powers, and the complexified de Rham cohomology identified with complex de Rham cohomology. Missing: A^z for general positive elliptic and bundle operators, the equivariant product index, and the comparison with K5a's Hodge objects.
- **Layer 8** has Sunada isospectrality for weak H¹ eigenspaces, the H² realization of 1 − Δ, and normalized pullback preserving H¹.
- **Layer 9** is complete on ℝⁿ, with wave front estimates on bundles; continuity of pullback on bundles is not established.

## The frontier

- **Nonlinear bootstrap** — W^(1,3) solutions of Df = Q(f,f) on a compact four-manifold are continuous; iterating to smoothness remains.
- **Classical elliptic powers** — A^z classical with symbol σ^z for general positive elliptic operators and on bundles. The weakly parametric parametrix on bundles and the symbol powers are in place.
- **Global symbol calculus** — independence of the patched quantization from the atlas, and the principal-symbol exact sequence on bundles.
- **The equivariant product index** — quantize the equivariant small-cone external product and compare indices; this needs Haar averaging on bundles first.
- **Layer 8 transplantation** — the H² domain identification under normalized pullback, and the intertwining of resolvents and spectral projections.
