<!--tauceti-status:v1 {"roadmap":"AlgebraicKTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"GL∞ and E∞ commuting with filtered colimits of rings (GLₙ at each finite size is done)","state":"partial"},{"id":"Layer 2","remaining":"K₁ commuting with filtered colimits of rings","state":"partial"},{"id":"Layer 3","remaining":"a stated agreement of K₀(T) with Weibel's short-exact-sequence presentation (the triangular relation is proved)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"injectivity in Matsumoto's theorem; K₂(𝔽_q) = 0 (the kernel of St(𝔽_q) → GL(𝔽_q) lying in the diagonal subgroup)","state":"partial"},{"id":"Layer 6","remaining":"compatibility of the Milnor boundary δ with Morita equivalence and with products","state":"partial"},{"id":"Layer 7","remaining":"clutching and glued vector bundles over pushouts of compact spaces (7.1); 7.2 is done","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"1e8296f6be4a54c11a4f6b73bcddd43c8bcfb0e0f665f3338125f1f4e8b45e4a","roadmap":"AlgebraicKTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: AlgebraicKTheory

This file documents the status of the AlgebraicKTheory roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 4 and 8 are done. Milnor patching and the full Mayer–Vietoris sequence of a Milnor square are proved, and so are both of the roadmap's K₀ calculations, for the arithmetic square and the cusp. Still open: the compatibility of the boundary with Morita equivalence and with products, glued vector bundles, the injectivity half of Matsumoto's theorem, filtered colimits for the stable groups, and one comparison in Layer 3.

### Named results

- **Milnor's patching theorem**: when one leg of A₁ → Q ← A₂ is surjective, [extension of scalars is an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Patching.html#RingHom.milnor_patching) between finitely generated projective modules over the fibre product and patching triples (P₁, P₂, α).
- **The Mayer–Vietoris sequence of a Milnor square**: K₁(D) → K₁(A₁)⊕K₁(A₂) → K₁(Q) → K₀(D) → K₀(A₁)⊕K₀(A₂) → K₀(Q) is exact at all four interior terms whenever one leg is surjective. The last term to be proved was [exactness at K₀(D)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary/Exact.html#RingHom.ker_prod_map_eq_range_milnorBoundary).
- **K₀ of the arithmetic square and of the cusp**: for pairs of integers congruent modulo 5, [K₀ is ℤ ⊕ ℤ/2](https://taucetiproject.org/docs/TauCeti/Examples/Algebra/Category/ModuleCat/FiniteProjective/KZero/ArithmeticSquare.html#TauCeti.kZero_arithmeticSquare). For the cusp k[X², X³], [K₀ is ℤ ⊕ k](https://taucetiproject.org/docs/TauCeti/Examples/Algebra/Category/ModuleCat/FiniteProjective/KZero/CuspSquare.html#TauCeti.kZero_cuspSquare), and the line patched by 1 + bX gives the class (0, b).
- **The Kervaire–Steinberg theorem**: for every ring, [St(R) → E(R) is the universal central extension](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/UniversalCentralExtension.html#TauCeti.steinberg_universalCentralExtension) of the perfect group E(R).
- **Vaserstein's theorem for function rings**: for compact normal X and s ≥ 1, [C(X, ℂ) has stable range at most s](https://taucetiproject.org/docs/TauCeti/RingTheory/StableRange/ContinuousMap.html#TauCeti.hasStableRangeLE_continuousMap_complex_iff) exactly when X has covering dimension at most 2s − 1. The real case is proved too.

### Notable definitions and infrastructure

- [`RingHom.milnorBoundary`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary.html#RingHom.milnorBoundary): the boundary K₁(Q) → K₀(D), δ([u]) = [M(u)] − n[D]. It also has a [matrix formula](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary/Exact.html#RingHom.milnorBoundary_mkOfFintype_eq_sub) through the [Milnor idempotent](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorSquare/Idempotent.html#RingHom.milnorIdempotent), and [changes sign when the legs are swapped](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary/Comm.html#TauCeti.KZero.map_pullbackComm_milnorBoundary). Concrete torsion classes are computed from it.
- [`TauCeti.KZero.Relative`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative): the relative group K₀(f) of a ring homomorphism. It comes with a five-term exact sequence for R → R/I, and its boundary is compared with the Milnor boundary of the self-pullback. One result is [K₀(ℤ, 5ℤ) ≅ ℤ/2](https://taucetiproject.org/docs/TauCeti/Examples/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.Examples.KZeroRelative.exists_equiv_zmod_two).
- [`bassK1Equiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/BassK1.html#TauCeti.FiniteProjectiveRight.bassK1Equiv): the isomorphism K₁ᴮ(Proj R) ≅ K₁(R), natural in the ring. Through it, categorical statements about automorphisms of projectives can be read in matrix K₁.

### Roadmap coverage

- **Done:** Layer 0 (K₀, functoriality, idempotents, Morita invariance, the Möbius and sphere examples); Layer 4 (stability theorems, Bass's bounds, Vaserstein's theorems); Layer 8 (the stable component group and the identity component of GLₙ(A)).
- **Partial:**
  - Layers 1 and 2 have everything except the filtered-colimit statements for GL∞, E∞ and K₁. GLₙ is handled at each finite size, and [K₁(D) ≅ Dˣ/[Dˣ, Dˣ]](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.html#TauCeti.kOne_divisionRing) holds for division rings.
  - Layer 3 lacks only a stated agreement of K₀(T) with Weibel's short-exact-sequence presentation. The triangular relation it rests on is proved.
  - In Layer 5, 5.1 is done. In 5.2 the symbol map onto K₂(F) is surjective for fields, but its injectivity and K₂(𝔽_q) = 0 are not proved.
  - Layer 6 has patching, δ with its module and matrix formulas, the sign under swapping legs, and all four exactness statements. Only δ's compatibility with Morita equivalence and products remains.
  - In Layer 7, item 7.2 is done. Of 7.1, only functions on a pushout of compact spaces are in. Glued bundles and clutching are not.

## The frontier

- **δ under Morita equivalence and products**: this is the last item of 6.3. A search of the tree finds no such statement for the Milnor boundary.
- **K₂ of finite fields**: [symbols vanish over 𝔽_q](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteField.html#TauCeti.AlgebraicK2.symbolSubgroup_eq_bot_of_finite), and [injectivity of St(𝔽_q) → GL(𝔽_q) reduces to the kernel lying in the diagonal subgroup](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteField.html#TauCeti.SteinbergGroup.toStableGL_injective_iff_ker_le_diagonalSubgroup_of_finite). That containment, and hence K₂(𝔽_q) = 0, is not yet proved.
- **Matsumoto's theorem**: the [symbol homomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Matsumoto.html#TauCeti.SymbolGroup.toAlgebraicK2) onto K₂(F) still has to be shown injective.
- **Filtered colimits for GL∞, E∞ and K₁**: for GL∞, only the statement that a class killed in the colimit dies at some stage is in, and only for directed systems. The analogous statements for St and K₂ are in. The surjectivity half for GL∞, and the statements for E∞ and K₁, remain.
- **Glued bundles and clutching (7.1)**: what remains is to identify patched projectives over C(X) ×_{C(S)} C(Y) with glued vector bundles, and to compute δ(z) = β in K(S²). This waits on the HilbertModules and TopologicalKTheory inputs the roadmap names.
