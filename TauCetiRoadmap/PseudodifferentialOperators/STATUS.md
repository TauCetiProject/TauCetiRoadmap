<!--tauceti-status:v1 {"roadmap":"PseudodifferentialOperators","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"e69dd2c2575133e490da5d421773fce6edc532ef334ac2fda8095da0a4a0a499","roadmap":"PseudodifferentialOperators","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: PseudodifferentialOperators

This file documents the status of the PseudodifferentialOperators roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers are done, and nothing the README asks for is known to be missing. What remains is one possible corner of the product index and the hand-off to downstream roadmaps.

### Named results

- **The equivariant product index** — let P be G-equivariant and Q H-equivariant, both elliptic of any real orders between Hermitian bundles over compact manifolds. A G × H-equivariant elliptic operator on the product whose principal symbol is a positive multiple of the cut-off external product of their symbols has index ind P ⊠ ind Q in the representation ring of G × H ([`sectionEquivariantIndex_eq_contRepRingExternalTensor`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/Multiplicative/RealOrder.html#TauCeti.IsSectionClassicalElliptic.sectionEquivariantIndex_eq_contRepRingExternalTensor)). When both manifolds have dimension zero, a separate theorem gives the formula for orders ≥ 0 ([`sectionChartSobolevEquivariantIndex_eq_contRepRingExternalTensor_of_dim_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/EquivariantIndex/DimensionZero.html#TauCeti.IsSectionClassicalElliptic.sectionChartSobolevEquivariantIndex_eq_contRepRingExternalTensor_of_dim_eq_zero)).
- **Classical powers of positive elliptic operators** — take an elliptic classical operator of positive order on a compact manifold whose L² realization is self-adjoint, strictly positive and has compact resolvent. Every real power of it is classical, with principal symbol the same power of the principal symbol ([`exists_mem_sectionClassicalPseudodifferentialOperators_negPow`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/ResolventParametrix/WeakParameter/ClassicalOperator.html#TauCeti.IsSectionClassicalElliptic.exists_mem_sectionClassicalPseudodifferentialOperators_negPow)).
- **Fredholm theory on every function-space scale** — an elliptic classical operator between bundles over a compact manifold is Fredholm on H^(s,p) for 1 < p < ∞, with index independent of s and p ([`isFredholm_besselPotentialSectionPseudodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/BesselPotential/BundleDistribution.html#TauCeti.IsSectionClassicalElliptic.isFredholm_besselPotentialSectionPseudodifferentialCLM)). It is also Fredholm on the Hölder and Besov scales, where the index, counted over ℝ, is twice the smooth index.
- **Microlocal elliptic regularity on bundles** — for a distributional section u of a complex bundle, WF(u) ⊆ WF(Pu) ∪ Char(P), with Sobolev versions that shift the order ([`waveFrontSet_extendComplexCLM_subset_union_sectionClassicalCharacteristicSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/WaveFrontSet/ComplexLinear.html#TauCeti.BundleTest.waveFrontSet_extendComplexCLM_subset_union_sectionClassicalCharacteristicSet)). The same holds for operators without proper support acting on compactly supported sections.
- **Hodge theory of the complexified de Rham complex** — in degrees strictly between 0 and the dimension, cohomology is isomorphic to the finite-dimensional space of harmonic sections ([`complexifiedDeRhamCohomologySuccEquivHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Elliptic/DeRham/Hodge/Cohomology.html#TauCeti.complexifiedDeRhamCohomologySuccEquivHarmonic)).

### Notable definitions and infrastructure

- **The full symbol algebra.** This is the algebra of classical operators of all real orders modulo order −∞ ([`SectionClassicalFullSymbolAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/FilteredAlgebra.html#TauCeti.SectionClassicalFullSymbolAlgebra)). Exponent classes grade it by ℝ/ℤ, and elliptic operators are its units. It carries the principal symbol exact sequence.
- **Real operators through conjugation.** Conjugation P ↦ conj ∘ P ∘ conj preserves the classical operators and ellipticity, and its fixed points are exactly the complexifications of real operators ([`intrinsicConj_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/Complexification/Conjugation.html#ContMDiffSection.intrinsicConj_eq_self_iff)). As the README's conventions require, real elliptic operators therefore have real parametrices.
- **The Fréchet space of operators.** On a compact manifold, the classical operators of a fixed order form a complete space ([`instCompleteSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Topology/Compact.html#TauCeti.sectionClassicalPseudodifferentialOperators.instCompleteSpace)). Near an elliptic operator, the kernel and cokernel dimensions can only drop and the index is constant ([`eventually_index_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Topology/Elliptic.html#TauCeti.sectionClassicalPseudodifferentialOperators.eventually_index_eq)).

### Roadmap coverage

Layers 1 through 9 are all done.

- **Layers 1–4** give Peetre's theorem in jet form, the classical symbol calculus with Borel summation and complete expansions, and properly supported quantization on bundles. They also give the full symbol algebra, the Schwartz kernel theorem (now also for complex vector bundles), and the recovery of real operators by conjugation.
- **Layer 5** gives the mapping theorems on the Sobolev, H^(s,p), Besov and Hölder scales, with order-reducing isomorphisms, embeddings into C^(k,α), and Rellich compactness for W^(m,p) sections.
- **Layer 6** gives parametrices, interior regularity with Schauder estimates, Fredholm theory and pseudodifferential generalized inverses.
- **Layer 7** covers powers through the weakly parameter-dependent calculus. That calculus now has a class of operators on manifolds that is local and invariant under diffeomorphisms (§7.1). Layer 7 also covers the equivariant index with its homotopy invariance and product formula (§7.2), and elliptic complexes with Hodge theory (§7.3).
- **Layer 8** gives Sunada's theorem for the H² Laplacian.
- **Layer 9** gives the wave front calculus and identifies its two definitions. It also gives Hörmander's pullback, product and pushforward theorems for complex bundles, the spaces 𝓓'_Γ, elliptic regularity and renormalized extensions.

## The frontier

- **Two zero-dimensional factors of negative order.** The dimension-zero product theorem is stated for orders ≥ 0, and the summary of the real-order theorem does not settle whether it covers dimension zero. No other theorem in the tree treats this case. On ℝ⁰ every properly supported operator is classical of every order ([`mem_sectionClassicalPseudodifferentialOperators_of_dim_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Pseudodifferential/Manifold/VectorBundle/Basic.html#TauCeti.mem_sectionClassicalPseudodifferentialOperators_of_dim_eq_zero)), so the case probably reduces to the order-≥ 0 theorem, but no theorem says so.
- **Downstream use by IndexTheory.** The README assigns to the IndexTheory roadmap (I2/I4), not this one, the task of turning the explicit §7.2 symbol homotopies into K-theory and product equalities.
