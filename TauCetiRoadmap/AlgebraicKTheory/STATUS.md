<!--tauceti-status:v1 {"roadmap":"AlgebraicKTheory","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"GL∞ and E∞ commuting with filtered colimits of rings (GLₙ at each finite size is done)","state":"partial"},{"id":"Layer 2","remaining":"K₁ commuting with filtered colimits of rings","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"δ(z) = β in K(S²) for the degree-one clutching function; comparison with Hermitian bundles (HilbertModules H5)","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"1e8296f6be4a54c11a4f6b73bcddd43c8bcfb0e0f665f3338125f1f4e8b45e4a","roadmap":"AlgebraicKTheory","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: AlgebraicKTheory

This file documents the status of the AlgebraicKTheory roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 3, 4, 5, 6 and 8 are done. Milnor patching, the full Mayer–Vietoris sequence, Matsumoto's theorem and K₂(𝔽_q) = 0 are all proved. Two things remain partial. Layers 1 and 2 lack the filtered-colimit statements for GL∞, E∞ and K₁. Layer 7 has clutched bundles over pushouts but not the sphere calculation δ(z) = β.

### Named results

- **Milnor's patching theorem**: when one leg of A₁ → Q ← A₂ is surjective, [extension of scalars is an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Patching.html#RingHom.milnor_patching) between finitely generated projective modules over the fibre product and patching triples (P₁, P₂, α).
- **The Mayer–Vietoris sequence of a Milnor square**: K₁(D) → K₁(A₁)⊕K₁(A₂) → K₁(Q) → K₀(D) → K₀(A₁)⊕K₀(A₂) → K₀(Q) is exact at all four interior terms. The last of these to be proved was [exactness at K₀(D)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary/Exact.html#RingHom.ker_prod_map_eq_range_milnorBoundary).
- **Matsumoto's theorem**: for a field F, [the symbol map is an isomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Matsumoto/Isomorphism.html#TauCeti.SymbolGroup.equivAlgebraicK2) from the group presented by bimultiplicative symbols with {a, 1 − a} = 0 onto K₂(F). Earlier reports wrongly listed its injectivity as open.
- **Steinberg's theorem K₂(𝔽_q) = 0**: for a finite field, [St(F) → GL(F) is injective](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteField.html#TauCeti.kTwo_finiteField). It extends to all finite semisimple rings, and from it follows K₁(ℤ, nℤ) = 0 for squarefree n > 2.
- **Vaserstein's theorem for function rings**: for compact normal X and s ≥ 1, [C(X, ℂ) has stable range at most s](https://taucetiproject.org/docs/TauCeti/RingTheory/StableRange/ContinuousMap.html#TauCeti.hasStableRangeLE_continuousMap_complex_iff) exactly when X has covering dimension at most 2s − 1. The real case is proved too.

### Notable definitions and infrastructure

- [`RingHom.milnorBoundary`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary.html#RingHom.milnorBoundary): the boundary K₁(Q) → K₀(D), δ([u]) = [M(u)] − n[D]. It has a matrix formula through the Milnor idempotent and changes sign when the legs are swapped. It is natural in squares and commutes [with matrix Morita invariance](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary/Matrix.html#TauCeti.KZero.map_pullbackMatrixEquiv_matrixEquiv_milnorBoundary) and with products.
- [`ClutchingFrames`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Pushout/Basic.html#TauCeti.ClutchingFrames): presents a vector bundle over a pushout of compact Hausdorff spaces as glued from two trivial bundles along u ∈ GLₙ(C(S)). Such bundles exist and are unique. Their [section modules are the patched modules](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Pushout/Section.html#TauCeti.ClutchingFrames.sectionsEquiv), and δ[u] is the class of the section module minus n. Through this, Milnor patching can be read as gluing bundles.
- [`TauCeti.KZero.Relative`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative): the relative group K₀(f), with its five-term sequence for R → R/I. It is now [identified with Weibel's short-exact-sequence presentation](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative.equivRelativeExactK0), and K₀(ℤ, 5ℤ) ≅ ℤ/2 is computed explicitly.

### Roadmap coverage

- **Done:**
  - Layer 0: K₀, idempotents, Morita invariance, and the Möbius and sphere examples.
  - Layer 3: relative K₁, the relative triple group and its comparison with Weibel's presentation, and unitizations.
  - Layer 4: the stability theorems, Bass's bounds, covering dimension and Vaserstein's theorems.
  - Layer 5: the [Kervaire–Steinberg theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/UniversalCentralExtension.html#TauCeti.steinberg_universalCentralExtension), K₂ with its relative sequence, Matsumoto's theorem, K₂(𝔽_q) = 0 and [K₂(ℤ) ≅ ℤ/2](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Matsumoto/Sign.html#TauCeti.AlgebraicK2.intEquiv).
  - Layer 6: patching, δ with its formulas and listed compatibilities, and all four exactness statements.
  - Layer 8: the stable component group and the identity component of GLₙ(A).
- **Partial:**
  - Layers 1 and 2 have everything except the filtered-colimit statements for GL∞, E∞ and K₁. GLₙ at each finite size, St and K₂ already commute with directed colimits.
  - In Layer 7, item 7.2 is done: [K₀ of the arithmetic square](https://taucetiproject.org/docs/TauCeti/Examples/Algebra/Category/ModuleCat/FiniteProjective/KZero/ArithmeticSquare.html#TauCeti.kZero_arithmeticSquare) is ℤ ⊕ ℤ/2 and K₀ of the cusp is ℤ ⊕ k. Item 7.1 has function rings on pushouts, Tietze surjectivity, and clutched bundles with their sections and boundary. The S² calculation and the Hermitian-bundle comparison are still missing.

## The frontier

- **δ(z) = β on the two-sphere (7.1)**: what remains is to compute δ of the degree-one clutching function on the ordered disks as β = [L] − 1 in K(S²), with −β after swapping the disks. The roadmap takes K(S²) ≅ ℤ[β]/(β²) from TopologicalKTheory T4.
- **Hermitian bundles and metric independence (7.1)**: the bundle-to-module passage now goes through continuous sections. What remains is the roadmap's comparison with HilbertModules H5's finite-rank Hermitian bundles, and independence of the choice of metric.
- **Filtered colimits for GL∞, E∞ and K₁ (1.2, 2.1)**: for GL∞, only the statement that a class killed in a directed colimit dies at some stage is in. The surjectivity half, and the statements for E∞ and K₁, remain.
- **δ under filtered colimits of squares (6.3)**: the prose of 6.3 also asks for this. A search of the tree finds no such statement, though the milestone list of 6.3 does not require it.
