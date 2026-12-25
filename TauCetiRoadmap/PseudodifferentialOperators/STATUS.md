<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"§7.2: show D's even-to-odd approximants satisfy the comparison criterion, equating D's equivariant index with that of the quantized A_χ","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"e69dd2c2575133e490da5d421773fce6edc532ef334ac2fda8095da0a4a0a499","roadmap":"PseudodifferentialOperators","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Eight of the nine layers are done. They run from the symbol calculus through Fredholm and index theory on compact bundles to the wave front calculus. Layer 7 is done except for one step of the equivariant product index: comparing the product operator D with the quantized cut-off symbol A_χ.

### Named results

- **Classical powers of positive elliptic operators** — on a compact manifold, take an elliptic classical operator of positive order whose L² realization is self-adjoint, strictly positive and has compact resolvent. Then every real power is classical, and its principal symbol is the same power of the principal symbol. This holds for scalars and on Hermitian bundles ([`exists_mem_sectionClassicalPseudodifferentialOperators_negPow`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/WeakParameter/ClassicalOperator.html#TauCeti.IsSectionClassicalElliptic.exists_mem_sectionClassicalPseudodifferentialOperators_negPow)).
- **Fredholm theory on the L^p Sobolev scales** — on a compact manifold, an elliptic classical operator between bundles is Fredholm on the Bessel-potential spaces H^(s,p) of distributional sections for 1 < p < ∞, and its index depends on neither s nor p ([`isFredholm_besselPotentialSectionPseudodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/BesselPotential/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isFredholm_besselPotentialSectionPseudodifferentialCLM)).
- **Homotopy invariance of the equivariant index** — for a compact group, the equivariant index of an elliptic operator between bundles stays constant along continuous homotopies of invariant, invertible principal symbols, as in Atiyah–Singer (6.2) ([`sectionChartSobolevEquivariantIndex_eq_of_continuous_homotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/ContinuousHomotopy.html#TauCeti.sectionChartSobolevEquivariantIndex_eq_of_continuous_homotopy)).
- **The equivariant product index** — for elliptic P and Q between Hermitian bundles, D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm on its graph space, and the equivariant index of its even-to-odd block is the product of the indices of P and Q ([`evenToOddEquivariantIndex_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum/Equivariant.html#TauCeti.IsSectionClassicalElliptic.evenToOddEquivariantIndex_gradedTensorSum_hermitianDilation)).
- **Hodge theory of the complexified de Rham complex** — in degrees strictly between 0 and the dimension, cohomology is isomorphic to the finite-dimensional space of harmonic sections ([`complexifiedDeRhamCohomologySuccEquivHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/DeRham/Hodge/Cohomology.html#TauCeti.complexifiedDeRhamCohomologySuccEquivHarmonic)). The Green operator is classical of order −2 in every degree.

### Notable definitions and infrastructure

- **Operators as patched quantizations.** On a compact manifold, the classical operators between bundles are spans of chart quantizations modulo smoothing operators ([`sectionClassicalPseudodifferentialOperators_eq_span_sectionChartQuantization_sup`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/PatchedQuantization.html#TauCeti.sectionClassicalPseudodifferentialOperators_eq_span_sectionChartQuantization_sup)). This lets global questions be settled chart by chart.
- **Complex powers.** A self-adjoint operator with compact resolvent has complex powers of both signs. The positive ones are the inverses of the negative ones ([`posCpow`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Power/Complex.html#LinearPMap.posCpow)). They satisfy the semigroup law and agree with the spectral powers at real exponents.
- **The product block, ready for comparison.** D's even-to-odd block is a norm limit of classical operators ([`exists_blockLinearMap_mem_sectionClassicalPseudodifferentialOperators_norm_sub_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Sobolev/ProductChart/BlockApproximation.html#TauCeti.exists_blockLinearMap_mem_sectionClassicalPseudodifferentialOperators_norm_sub_lt)). Read on L² sections, it has domain H¹(M × N). Its equivariant index can be computed between sections of the orthogonal sum bundles ([`exists_hermitianSum_equivariantIndex_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum/HermitianSum.html#TauCeti.IsSectionClassicalElliptic.exists_hermitianSum_equivariantIndex_eq)), which is the setting of the comparison criterion ([`exists_pos_equivariantIndex_eq_sectionChartSobolevEquivariantIndex_of_re_inner_uncut_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/ExternalProduct.html#TauCeti.exists_pos_equivariantIndex_eq_sectionChartSobolevEquivariantIndex_of_re_inner_uncut_pos)).

### Roadmap coverage

Layers 1 through 6, 8 and 9 are done. They include Peetre's theorem in jet form, the Schwartz kernel theorem on bundles, Sunada's theorem for the H² Laplacian and Hörmander's pullback theorem for wave front sets. Layer 7 is partial, with §7.1 and §7.3 done. Most of §7.2 is proved:

- the equivariant index and its homotopy invariance;
- both order normalizations, which preserve the index;
- the cut-off symbol A_χ with its equivariant quantization;
- the graph space of D as H¹(M × N);
- the product formula for the index;
- global classical approximants of the even-to-odd block, now placed on the same bundle sections as the comparison criterion.

What remains is the theorem that the even-to-odd index of D equals that of the quantized A_χ.

## The frontier

- **Comparison of D with the quantized A_χ.** All the parts are now on the same Hilbert spaces: the approximants, the description of the block on L² sections of the orthogonal sum bundles, and a criterion. That criterion says that Haar-averaged norm approximations positive relative to the uncut product symbol have the index of the quantized A_χ. The tree does not yet contain a theorem showing that D's approximants meet the positivity hypothesis, or one concluding the equality of indices for D itself. This equality is the last milestone of the roadmap.
