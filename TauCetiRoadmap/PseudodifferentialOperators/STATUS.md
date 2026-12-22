<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"§7.2: global approximants D_ε of the product operator D and the equality of its even-to-odd index with that of the quantized A_χ","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"e69dd2c2575133e490da5d421773fce6edc532ef334ac2fda8095da0a4a0a499","roadmap":"PseudodifferentialOperators","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Eight of the nine layers are done, from the symbol calculus through Fredholm and index theory on compact bundles to the wave front calculus. Layer 7 is done except for one step of the equivariant product index. Powers of positive elliptic operators and the elliptic complexes are complete. What is missing is the comparison of the product operator D with the quantized cut-off symbol A_χ.

### Named results

- **Classical powers of positive elliptic operators** — on a compact manifold, if an elliptic classical operator of positive order has a self-adjoint, strictly positive L² realization with compact resolvent, then every real power is classical, with principal symbol the same power of the principal symbol. This holds for scalars and on Hermitian bundles ([`exists_mem_sectionClassicalPseudodifferentialOperators_negPow`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/WeakParameter/ClassicalOperator.html#TauCeti.IsSectionClassicalElliptic.exists_mem_sectionClassicalPseudodifferentialOperators_negPow), [`exists_mem_sectionClassicalPseudodifferentialOperators_posPow`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/WeakParameter/ClassicalOperator.html#TauCeti.IsSectionClassicalElliptic.exists_mem_sectionClassicalPseudodifferentialOperators_posPow)).
- **Fredholm theory on the L^p Sobolev scales** — on a compact manifold, an elliptic classical operator between bundles is Fredholm on the Bessel-potential spaces H^(s,p) of distributional sections for 1 < p < ∞, and its index depends on neither s nor p ([`isFredholm_besselPotentialSectionPseudodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/BesselPotential/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isFredholm_besselPotentialSectionPseudodifferentialCLM)).
- **Homotopy invariance of the equivariant index** — for a compact group, the equivariant index of an elliptic operator between bundles is constant along continuous homotopies of invariant, invertible principal symbols, as in Atiyah–Singer (6.2) ([`sectionChartSobolevEquivariantIndex_eq_of_continuous_homotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/ContinuousHomotopy.html#TauCeti.sectionChartSobolevEquivariantIndex_eq_of_continuous_homotopy)).
- **The equivariant product index** — for elliptic P and Q between Hermitian bundles, D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm on its graph space, and the equivariant index of its even-to-odd block is the product of the indices of P and Q ([`evenToOddEquivariantIndex_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum/Equivariant.html#TauCeti.IsSectionClassicalElliptic.evenToOddEquivariantIndex_gradedTensorSum_hermitianDilation)).
- **Hodge theory of the complexified de Rham complex** — in degrees strictly between 0 and the dimension, cohomology is isomorphic to the finite-dimensional space of harmonic sections ([`complexifiedDeRhamCohomologySuccEquivHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/DeRham/Hodge/Cohomology.html#TauCeti.complexifiedDeRhamCohomologySuccEquivHarmonic)). The Green operator is classical of order −2 in every degree, including functions and top forms.

### Notable definitions and infrastructure

- **Operators as patched quantizations.** On a compact manifold, the classical operators between bundles are spans of chart quantizations modulo smoothing operators ([`sectionClassicalPseudodifferentialOperators_eq_span_sectionChartQuantization_sup`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/PatchedQuantization.html#TauCeti.sectionClassicalPseudodifferentialOperators_eq_span_sectionChartQuantization_sup)). With the full-symbol quotient, this lets global questions be settled chart by chart.
- **Complex powers by Seeley's contour.** A strictly positive operator with compact resolvent has complex powers A^(−s) given by Seeley's contour integral of the resolvent ([`negCpow_eq_integral_Ioi_add_circleIntegral_resolvent`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Power/Contour.html#LinearPMap.negCpow_eq_integral_Ioi_add_circleIntegral_resolvent)). These powers satisfy the semigroup law and agree with the spectral powers at real exponents.
- **The comparison criterion for the product index.** Suppose norm approximations of an operator are positive relative to the uncut external product symbol. Then the operator has the equivariant index of the quantized A_χ ([`exists_pos_equivariantIndex_eq_sectionChartSobolevEquivariantIndex_of_re_inner_uncut_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/ExternalProduct.html#TauCeti.exists_pos_equivariantIndex_eq_sectionChartSobolevEquivariantIndex_of_re_inner_uncut_pos)). This is the form in which the last step of §7.2 is meant to be closed.

### Roadmap coverage

Layers 1 through 6, 8 and 9 are done. They include Peetre's theorem in jet form, the Schwartz kernel theorem on bundles, Sunada's theorem for the H² Laplacian and Hörmander's pullback theorem for wave front sets. Layer 7 is partial. §7.1 is done: spectral and complex powers, their Sobolev domains and invariance, and classicality of every real power of a positive elliptic operator, for scalars and on bundles. §7.3 is done. In §7.2 the following are proved:

- the equivariant index and its homotopy invariance;
- both order normalizations, each preserving the index and the second one now classical;
- the cut-off symbol A_χ and its equivariant quantization;
- the graph-norm comparison of D with H¹(M × N);
- product-chart approximations of the chart terms, close in norm, classical and positive relative to the uncut block;
- truncated smoothing residuals;
- multiplicativity for the graded operator.

The step that remains is to build global approximants of D and to conclude that the index of its even-to-odd block equals that of the quantized A_χ.

## The frontier

- **Comparison of D with the quantized A_χ.** The chart approximations of P ⊗ 1 and 1 ⊗ Q, with the truncated residuals, still have to be patched into global approximants D_ε of D on M × N, averaged over G × H and shown to converge in the H¹ → L² norm. They must then be checked against the comparison criterion above. No theorem yet states that the even-to-odd index of D equals the equivariant index of the quantized A_χ.
