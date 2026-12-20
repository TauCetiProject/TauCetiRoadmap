<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"classical fractional powers A^(-τ), 0\u003cτ\u003c1, of general positive elliptic operators (scalar and bundle); global D_ε approximation of D and comparison with quantized A_χ","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"e69dd2c2575133e490da5d421773fce6edc532ef334ac2fda8095da0a4a0a499","roadmap":"PseudodifferentialOperators","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Eight of the nine layers are done, from the symbol calculus through Fredholm and index theory on compact bundles to the wave front calculus. Layer 7 is partial. Classical powers are proved for Laplace-type operators, and for general positive elliptic operators only on the condition that the fractional powers are classical. The equivariant product index is proved for the graded operator, but not compared with the quantized cut-off symbol.

### Named results

- **Fredholm theory on the L^p Sobolev scales** — on a compact manifold, an elliptic classical operator between bundles is Fredholm on the Bessel-potential spaces H^(s,p) of distributional sections for 1 < p < ∞, and its index depends on neither s nor p ([`isFredholm_besselPotentialSectionPseudodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/BesselPotential/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isFredholm_besselPotentialSectionPseudodifferentialCLM)).
- **Homotopy invariance of the equivariant index** — for a compact group, the equivariant index of an elliptic operator between bundles is constant along continuous homotopies of invariant, invertible principal symbols, as in Atiyah–Singer (6.2) ([`sectionChartSobolevEquivariantIndex_eq_of_continuous_homotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/ContinuousHomotopy.html#TauCeti.sectionChartSobolevEquivariantIndex_eq_of_continuous_homotopy)).
- **The equivariant product index** — for elliptic P and Q between Hermitian bundles, D_P ⊗ 1 + Γ ⊗ D_Q is Fredholm on its graph space, and the equivariant index of its even-to-odd block is the product of the indices of P and Q ([`evenToOddEquivariantIndex_gradedTensorSum_hermitianDilation`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/GradedTensorSum/Equivariant.html#TauCeti.IsSectionClassicalElliptic.evenToOddEquivariantIndex_gradedTensorSum_hermitianDilation)).
- **Classical powers of Laplace-type operators on bundles** — on a compact manifold, both the negative powers ([`exists_mem_sectionClassicalPseudodifferentialOperators_negPow_sectionChartSobolevRealization`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/ClassicalOperator.html#TauCeti.exists_mem_sectionClassicalPseudodifferentialOperators_negPow_sectionChartSobolevRealization)) and the positive powers ([`exists_mem_sectionClassicalPseudodifferentialOperators_posPow_sectionChartSobolevRealization`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/PositivePower/Classical.html#TauCeti.exists_mem_sectionClassicalPseudodifferentialOperators_posPow_sectionChartSobolevRealization)) of a Laplace-type operator on a real vector bundle are classical, with principal symbols computed from the metric.
- **Hodge theory of the complexified de Rham complex** — in degrees strictly between 0 and the dimension, the Green operator is classical of order −2. In the same degrees, cohomology is isomorphic to the finite-dimensional space of harmonic sections ([`complexifiedDeRhamCohomologySuccEquivHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/DeRham/Hodge/Cohomology.html#TauCeti.complexifiedDeRhamCohomologySuccEquivHarmonic)).

### Notable definitions and infrastructure

- **The full-symbol quotient.** On bundles, operators modulo order −∞ are compatible families of full symbols modulo smoothing families ([`sectionPatchedQuantizationQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/FullSymbol/Quotient.html#TauCeti.sectionPatchedQuantizationQuotientEquiv)). Formal adjoints are patched quantizations of weighted adjoint symbols.
- **The weakly parametric calculus.** The Balakrishnan integrals of truncated resolvent parametrices are classical symbols up to any order ([`exists_classicalSymbol_forall_balakrishnanIntegral_eq_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Symbol/WeakParameter/NegativePower.html#TauCeti.WeakParameterSymbol.exists_classicalSymbol_forall_balakrishnanIntegral_eq_sub)). The patched parametrices now act on the Sobolev scale, for scalars and on bundles, and the scalar negative powers are expressed through them. This is the intended route to the fractional powers.
- **The reduction of powers to fractional powers.** If A^(−τ) is classical for every 0 < τ < 1, then every real power of a positive elliptic classical operator is classical. This holds for scalars and, in both directions, on bundles ([`exists_mem_sectionClassicalPseudodifferentialOperators_posPow_of_forall_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Power/Classical.html#TauCeti.exists_mem_sectionClassicalPseudodifferentialOperators_posPow_of_forall_lt_one)).

### Roadmap coverage

Layers 1 through 6, 8 and 9 are done. They include Peetre's theorem in jet form, the Schwartz kernel theorem on bundles, Sunada's theorem for the H² Laplacian and Hörmander's pullback theorem for wave front sets. Layer 7 is partial. In §7.1, spectral powers with their Sobolev domains and invariance, and classical powers of Laplace-type operators, are in place. For general operators, classicality is proved only on the condition that the fractional negative powers are classical. §7.3's elliptic complexes were already in place, and the de Rham complex now has its Hodge theory in the calculus. In §7.2 the following are proved:

- the equivariant Fredholm index and its homotopy invariance;
- equivariant quantization of invariant symbols;
- both order normalizations;
- the cut-off symbols A_χ with their jointly smooth homotopies;
- truncation of the smoothing residuals;
- the Euclidean chart estimates for each factor;
- multiplicativity for the graded operator.

The global approximation D_ε → D and the comparison with the quantized A_χ are absent.

## The frontier

- **Fractional powers of general scalar elliptic operators.** It remains to show that A^(−τ), 0 < τ < 1, is classical for every strictly positive, self-adjoint elliptic classical operator. The parametrix representation and the classical Balakrishnan integrals are in place. What is missing is the agreement modulo remainders that the reduction takes as input ([`exists_mem_classicalPseudodifferentialOperators_negPow_of_eq_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/Power/Remainder.html#TauCeti.IsClassicalElliptic.exists_mem_classicalPseudodifferentialOperators_negPow_of_eq_sub)).
- **Fractional powers on bundles beyond the Laplace type.** The same agreement must be proved to feed the bundle reduction ([`exists_mem_sectionClassicalPseudodifferentialOperators_negPow_of_eq_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/ClassicalOperator.html#TauCeti.IsSectionClassicalElliptic.exists_mem_sectionClassicalPseudodifferentialOperators_negPow_of_eq_sub)). So far it is established only for Laplace-type operators.
- **The global approximants D_ε.** The chart estimates and truncated smoothing residuals still have to be patched into global operators on the product manifold. They must then be averaged over G × H, with D_ε → D in the H¹ → L² norm.
- **Comparison with the quantized A_χ.** It remains to connect the even-to-odd block of D_ε to the equivariant quantization of A_χ by an elliptic Fredholm path, using the homotopy invariance above.
