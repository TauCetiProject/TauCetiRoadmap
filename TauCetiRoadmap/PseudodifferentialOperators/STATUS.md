<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"e69dd2c2575133e490da5d421773fce6edc532ef334ac2fda8095da0a4a0a499","roadmap":"PseudodifferentialOperators","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers are done. They run from Peetre's theorem and the symbol calculus through Fredholm and index theory on compact bundles, elliptic powers and the equivariant product index, to the wave front calculus. Microlocal elliptic regularity now also holds on bundles. What is still open is generality, not milestones: the product index is stated only for factors of order one.

### Named results

- **The equivariant product index** — let P be G-equivariant and Q H-equivariant, both elliptic of order one between Hermitian bundles over compact manifolds. Then any G × H-equivariant elliptic operator on the product whose principal symbol is the cut-off external product A_χ has index ind P ⊠ ind Q in the representation ring of G × H ([`sectionChartSobolevEquivariantIndex_eq_contRepRingExternalTensor`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/Multiplicative.html#TauCeti.IsSectionClassicalElliptic.sectionChartSobolevEquivariantIndex_eq_contRepRingExternalTensor)).
- **Classical powers of positive elliptic operators** — take an elliptic classical operator of positive order on a compact manifold whose L² realization is self-adjoint, strictly positive and has compact resolvent. Every real power of it is classical, and its principal symbol is the same power of the principal symbol. This holds for scalars and on Hermitian bundles ([`exists_mem_sectionClassicalPseudodifferentialOperators_negPow`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/WeakParameter/ClassicalOperator.html#TauCeti.IsSectionClassicalElliptic.exists_mem_sectionClassicalPseudodifferentialOperators_negPow)).
- **Fredholm theory on the L^p Sobolev scales** — an elliptic classical operator between bundles over a compact manifold is Fredholm on the Bessel-potential spaces H^(s,p), for 1 < p < ∞. Its index depends on neither s nor p ([`isFredholm_besselPotentialSectionPseudodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/BesselPotential/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isFredholm_besselPotentialSectionPseudodifferentialCLM)).
- **Microlocal elliptic regularity on bundles** — for a distributional section u of a complex bundle, WF(u) ⊆ WF(Pu) ∪ Char(P), and an elliptic P leaves the wave front set unchanged. Both have Sobolev versions with the expected order shift ([`waveFrontSet_extendComplexCLM_subset_union_sectionClassicalCharacteristicSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/WaveFrontSet/ComplexLinear.html#TauCeti.BundleTest.waveFrontSet_extendComplexCLM_subset_union_sectionClassicalCharacteristicSet)).
- **Hodge theory of the complexified de Rham complex** — in degrees strictly between 0 and the dimension, cohomology is isomorphic to the finite-dimensional space of harmonic sections ([`complexifiedDeRhamCohomologySuccEquivHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/DeRham/Hodge/Cohomology.html#TauCeti.complexifiedDeRhamCohomologySuccEquivHarmonic)).

### Notable definitions and infrastructure

- **Operators as patched quantizations.** On a compact manifold, the classical operators between bundles are spans of chart quantizations modulo smoothing operators ([`sectionClassicalPseudodifferentialOperators_eq_span_sectionChartQuantization_sup`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/PatchedQuantization.html#TauCeti.sectionClassicalPseudodifferentialOperators_eq_span_sectionChartQuantization_sup)). This lets global questions be settled chart by chart.
- **The Fréchet space of operators.** On a compact manifold, the classical operators of a fixed order form a complete space ([`instCompleteSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Topology/Compact.html#TauCeti.sectionClassicalPseudodifferentialOperators.instCompleteSpace)). Composition, formal adjoints, transposes and the actions on H^(s,p) and Besov spaces are continuous in it. Elliptic operators form an open set, and the index is locally constant on H^(s,p) ([`isLocallyConstant_index_besselPotentialSectionPseudodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Topology/FunctionSpaces.html#TauCeti.sectionClassicalPseudodifferentialOperators.isLocallyConstant_index_besselPotentialSectionPseudodifferentialCLM)). Deformation arguments for the index rest on this.
- **The essential norm on L².** The distance from an order-zero operator to the compact operators is the size of its principal symbol ([`infDist_sectionLpExtension_compactOperator_le_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/L2/EssentialNorm.html#TauCeti.infDist_sectionLpExtension_compactOperator_le_iff)). So such an operator is compact exactly when its symbol vanishes.

### Roadmap coverage

Layers 1 through 9 are all done.

- **Layers 1–4** give Peetre's theorem in jet form and the classical symbol calculus with Borel summation. The adjoint and coordinate-change expansions are now complete ([`isUniformAsymptoticSum_uniformAdjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Adjoint/Uniform/Symbol.html#TauCeti.Symbol.isUniformAsymptoticSum_uniformAdjoint)). They also give properly supported quantization on bundles and the Schwartz kernel theorem.
- **Layer 5** gives the mapping theorems on the Sobolev, H^(s,p), Besov and Hölder scales, with order-reducing groups that make these spaces isomorphic across s.
- **Layer 6** gives parametrices, interior regularity and Fredholm theory.
- **Layer 7** covers powers (§7.1), the equivariant index with its homotopy invariance and product formula (§7.2), and elliptic complexes with Hodge theory (§7.3).
- **Layer 8** gives Sunada's theorem for the H² Laplacian.
- **Layer 9** gives the wave front calculus with Hörmander's pullback and product criteria. Its elliptic regularity and pseudolocality now hold on bundles too.

## The frontier

- **The product index for factors of any order.** The product theorem asks for P and Q of order one. Two order normalizations from §7.2, both known to preserve the equivariant index, would reduce the general case to that one. A search of the tree finds no theorem that states the product formula for factors of arbitrary order, so what remains looks like packaging.
- **Downstream use by IndexTheory.** The README hands the conversion of the explicit §7.2 symbol homotopies into K-theory and product equalities to the IndexTheory roadmap (I2/I4), not to this one.
