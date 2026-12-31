<!--tauceti-status:v1 {"roadmap":"TopologicalKTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
# Status: TopologicalKTheory

This file documents the status of the TopologicalKTheory roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** T1, the bundle category, is done apart from Schubert cells and stable classification. The K⁰ ring of T2.0 is done except for the compact comparison and K_c. T3 has excision and the nonpositive long exact sequence. T4 has its clutching and spectral groundwork, but Bott periodicity is not proved. T6 is partial; T5 and T7 are untouched.

### Named results

- **Classification by the infinite Grassmannian**: over a paracompact base, homotopy classes of maps X → Gr_k(𝕜^∞) correspond bijectively to isomorphism classes of rank-k bundles ([`classificationEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Grassmannian/Infinite/Classification.html#TauCeti.infiniteGrassmannian.classificationEquiv)).
- **The realification–complexification identities**: complexification after realification is 1 + conjugation on complex K⁰ ([`complexify_realify`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Conjugate.html#TauCeti.TopologicalKZero.complexify_realify)), and realification after complexification is multiplication by two on real K⁰ ([`realify_complexify`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Complexification.html#TauCeti.TopologicalKZero.realify_complexify)).
- **K(X, Y) as reduced K⁰ of the quotient**: for a closed subspace Y of a compact Hausdorff X, pullback along the collapse identifies K(X, Y) with Kred(X/Y) ([`addEquivReducedQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Relative/Excision.html#TauCeti.RelativeTopologicalKZero.addEquivReducedQuotient)).
- **The long exact sequence of a triple**: for closed Z ⊆ Y ⊆ X in a compact Hausdorff space, the sequence of the groups K⁻ⁿ is exact at every term, with natural connecting maps ([`exact_connecting_mapOfSubset`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Relative/LongExact.html#TauCeti.RelativeTopologicalKNeg.exact_connecting_mapOfSubset)).
- **Bundles over X × S² are clutched**: every bundle over X × S² comes from an automorphism over X × S¹ of a bundle pulled back from X ([`exists_sliceIso_eq_refl_and_nonempty_sphereClutchingFunctor_obj_iso`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/Clutching/Sphere.html#TauCeti.FiniteRankAtlas.exists_sliceIso_eq_refl_and_nonempty_sphereClutchingFunctor_obj_iso)). Over a compact base such clutching functions are [homotopic to Laurent polynomials](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/Laurent/Approximation.html#TauCeti.FiniteRankAtlas.exists_laurentHom_finiteRankAtlasHomotopic).

### Notable definitions and infrastructure

- **Topological K⁰ as a pre-λ ring** ([`TopologicalKZero`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Basic.html#TauCeti.TopologicalKZero)): the split Grothendieck ring of real or complex bundles, homotopy invariant, with duality, conjugation, realification and complexification. The [exterior pre-λ structure](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/ExteriorPower.html#TauCeti.TopologicalKZero.exteriorLambda) sends [E] to the classes of its exterior powers, and its Adams operations satisfy ψᵏ[L] = [L]ᵏ on line bundles. Over a compact normal base, [Swan's theorem](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/Section/SerreSwan.html#TauCeti.FiniteRankAtlas.serreSwanEquivalence) identifies K⁰ with the projective K₀ of C(X).
- **The spectral projector of a bundle endomorphism** ([`spectralProjector`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/SpectralProjector/Basic.html#TauCeti.FiniteRankAtlas.spectralProjector)): the fibrewise Riesz idempotent for a set whose frontier avoids the eigenvalues. It is natural under pullback and yields the [spectral splitting](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/SpectralProjector/Splitting.html#TauCeti.FiniteRankAtlas.spectralSplitting) that T4 uses to extract the bundles V_d.
- **G-vector bundles** ([`EquivariantFiniteRankAtlas`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/Equivariant/Basic.html#TauCeti.EquivariantFiniteRankAtlas)): a symmetric monoidal category with pullbacks and restriction along group homomorphisms. Over a point its ring is [the representation ring](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/Equivariant/Point.html#TauCeti.EquivariantFiniteRankAtlas.splitK0PointEquiv), naturally in G.

### Roadmap coverage

- **T1.1 and T1.4 are done, and T1.3 is done except for homotopies between metric choices.** T1.4 now has [clutching over pushouts](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Atlas/Clutching/Existence.html#TauCeti.FiniteRankAtlas.clutchingEquivalence) along closed embeddings, up to homotopy and change of trivialization.
- **T1.2 is nearly done.** Exterior powers now exist on variable-rank atlases; Hom bundles exist only on constant-rank cores.
- **T1.5 and T1.6 are partial.** The unstable classification and Stiefel fibrations are done; Schubert cells, the CW structure and ℤ × BU, ℤ × BO are not.
- **T2 is partial.** T2.0 and T2.2 are done except for the compact comparison and K_c. T2.3 has λ_t, the λʲ and their sum law, but not the duality Λʲ(E*) ≅ Λ^(r−j)E ⊗ det E* or the special identities. T2.1's comparison with [X, BU × ℤ] and T2.5's Adams ring endomorphisms are not done.
- **T3 is partial.** T3.1 and the excision and exactness parts of T3.4 are done, in nonpositive degrees modelled on cubes. T3.4 still lacks wedge additivity, Mayer–Vietoris and the compactly supported versions. T3.2's complexes, T3.3's compact support and T3.5's products are untouched.
- **T4 is partial.** Items 1, 2 and 4 are in place, and item 3 exists for matrices. Items 5–8 are not, so neither the product theorem nor K(S²) ≅ ℤ[β]/(β²) is proved.
- **T6 is partial.** T6.1 is in place. T6.2 has the monoidal G-bundle category and natural K_G(pt) ≅ R(G), but no equivariant homotopy invariance.
- **T5 and T7 are untouched.**

## The frontier

- **The Möbius reduction and the bundles V_d (T4.5–T4.6)**: reduce linear clutching pencils to invertible leading coefficient, split them spectrally, prove L ⊕ L ≅ L² ⊕ 1, and show the class of V_d is independent of choices.
- **Bott periodicity (T4.7)**: build the inverse of K(X) ⊕ K(X) → K(X × S²) from the V_d and deduce K(S²) ≅ ℤ[β]/(β²).
- **Positive degrees and Mayer–Vietoris (T3.4, T4.8)**: wedge additivity and Mayer–Vietoris can be built from the excision now in place. Positive degrees wait on periodicity.
- **Compact support and relative complexes (T3.2–T3.3)**: define K_c through the one-point compactification and the complex model exact on Y. T5's Thom isomorphism needs K_c.
- **Equivariant K-theory on a general base (T6.2)**: prove equivariant homotopy invariance for K_G(X) of compact G-spaces.
