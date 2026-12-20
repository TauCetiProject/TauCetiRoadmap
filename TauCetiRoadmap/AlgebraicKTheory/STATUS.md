<!--tauceti-status:v1 {"roadmap":"AlgebraicKTheory","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"GL∞ and E∞ commuting with filtered colimits of rings (GLₙ at each finite size is done)","state":"partial"},{"id":"Layer 2","remaining":"K₁ commuting with filtered colimits of rings","state":"partial"},{"id":"Layer 3","remaining":"a stated agreement of K₀(T) with Weibel's short-exact-sequence presentation (the triangular relation is proved)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"injectivity in Matsumoto's theorem; kTwo_finiteField as a stated result (both ingredients are in)","state":"partial"},{"id":"Layer 6","remaining":"exactness at K₀(D); δ's lift formula, Morita and product compatibility, sign under swapping legs","state":"partial"},{"id":"Layer 7","remaining":"clutching and glued bundles (7.1); kZero_arithmeticSquare and kZero_cuspSquare (7.2)","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"1e8296f6be4a54c11a4f6b73bcddd43c8bcfb0e0f665f3338125f1f4e8b45e4a","roadmap":"AlgebraicKTheory","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: AlgebraicKTheory

This file documents the status of the AlgebraicKTheory roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 4 and 8 are done. Layer 3 is done except for one comparison: it now has relative K₀ of a ring homomorphism, the five-term sequence for an ideal and the scalar-ring comparisons for unitizations. Milnor patching is proved, as are three of the four interior Mayer–Vietoris exactness statements. Still open are exactness at K₀(D), the injectivity half of Matsumoto's theorem, filtered colimits for the stable groups and both Layer 7 calculations.

### Named results

- **Milnor's patching theorem**: when one leg of A₁ → Q ← A₂ is surjective, [extension of scalars is an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Patching.html#RingHom.milnor_patching) between finitely generated projective modules over the fibre product and patching triples (P₁, P₂, α).
- **The relative K₀ exact sequence**: for a surjection R → R/I, the sequence K₁(R) → K₁(R/I) → K₀(R, I) → K₀(R) → K₀(R/I) is exact at its three interior terms. Its boundary is [exact at K₁(R/I)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative.exact_algebraicK1Map_boundary), and with it K₀(ℤ, 5ℤ) is shown to have order two.
- **The Kervaire–Steinberg theorem**: for every ring, [St(R) → E(R) is the universal central extension](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/UniversalCentralExtension.html#TauCeti.steinberg_universalCentralExtension) of the perfect group E(R).
- **Vaserstein's theorem for function rings**: for compact normal X and s ≥ 1, [C(X, ℂ) has stable range at most s](https://taucetiproject.org/docs/TauCeti/RingTheory/StableRange/ContinuousMap.html#TauCeti.hasStableRangeLE_continuousMap_complex_iff) exactly when X has covering dimension at most 2s − 1. The real case is proved too.
- **K₁ of a division ring**: the [Dieudonné determinant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.html#TauCeti.dieudonne_determinant) gives [K₁(D) ≅ Dˣ/[Dˣ, Dˣ]](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.html#TauCeti.kOne_divisionRing), and therefore K₁(F) = Fˣ for every field F.

### Notable definitions and infrastructure

- [`RingHom.milnorBoundary`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary.html#RingHom.milnorBoundary): the boundary K₁(Q) → K₀(D) of a Milnor square, δ([u]) = [M(u)] − n[D]. It links the K₁ and K₀ halves of Mayer–Vietoris, and the torsion classes of Layer 7 are its values.
- [`TauCeti.KZero.Relative`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative): the relative group K₀(f) of a ring homomorphism, the triple group of extension of scalars. Its [boundary](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Relative.html#TauCeti.KZero.Relative.boundary) is computed on matrices, and it is natural in commuting squares of rings, so relative calculations reduce to units.
- [`bassK1Equiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/BassK1.html#TauCeti.FiniteProjectiveRight.bassK1Equiv): the isomorphism K₁ᴮ(Proj R) ≅ K₁(R), now natural in the ring. Through it, categorical statements about automorphism classes, such as the [split-exact relation](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/BassK1.html#CategoryTheory.ShortComplex.Splitting.bassK1_eq_add), can be read in matrix K₁.

### Roadmap coverage

- **Done:**
  - Layer 0: K₀ with its functoriality, idempotents, Morita invariance and the Möbius and sphere examples.
  - Layer 4: the stability theorems, Bass's bounds and Vaserstein's theorems.
  - Layer 8: the stable component group, and the identity component of GLₙ(A) as products of exponentials.
- **Partial:**
  - Layers 1 and 2: everything is in except the filtered-colimit statements for GL∞, E∞ and K₁. GLₙ is handled at each finite size, and the split-exact relation of 2.2 is in.
  - Layer 3: relative K₁, the categorical boundary with its equality criterion, fullness of reduction mod I, the five-term sequence and both unitization comparisons are in. The [K₀ isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Unitization.html#TauCeti.relativeKZero.mapScalars_bijective) and the [K₁ surjection](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/RelativeK1.html#TauCeti.relativeAlgebraicK1.mapScalars_surjective) hold for any algebra map R → S. What remains is a stated agreement with Weibel's short-exact-sequence presentation. The triangular relation it rests on is proved.
  - Layer 5: 5.1 is done. In 5.2 the symbol map is [surjective for fields](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Matsumoto/Surjectivity.html#TauCeti.SymbolGroup.toAlgebraicK2_surjective), but its injectivity and the K₂(𝔽_q) = 0 statement are missing.
  - Layer 6: patching and δ are in. Missing are exactness at K₀(D), δ's lift formula, its compatibility with Morita equivalence and products, and its sign under swapping the legs.
  - Layer 7: only functions on a pushout of compact spaces and the K₁ cokernels of the two squares are in.

## The frontier

- **Exactness at K₀(D)**: the last interior statement of 6.4 still has to be proved: a class of K₀(D) that dies in K₀(A₁) × K₀(A₂) is a boundary. The Layer 7 values depend on it.
- **K₂ of finite fields**: the symbol map is surjective onto K₂(F) for fields, and [symbols vanish over 𝔽_q](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteField.html#TauCeti.AlgebraicK2.symbolSubgroup_eq_bot_of_finite). K₂(𝔽_q) = 0 appears to follow directly, but it is not yet stated as injectivity of St(𝔽_q) → GL(𝔽_q).
- **`kZero_arithmeticSquare` and `kZero_cuspSquare`**: the K₁ cokernels are computed, for example [for ℤ → 𝔽₅ ← ℤ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Pullback/Cokernel.html#TauCeti.AlgebraicK1.quotientMayerVietorisRangeEquivZModFive). Assembling K₀(D) ≅ ℤ ⊕ ℤ/2 needs exactness at K₀(D).
- **Filtered colimits for GL∞, E∞ and K₁**: GLₙ is [done at each finite size](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FilteredColimits.html#TauCeti.preservesFilteredColimits_generalLinearGroupFunctor). For GL∞, only the statement that a class killed in the colimit dies at some stage is in, and only for directed systems. The surjectivity half, and the statements for E∞ and K₁, remain.
- **Matsumoto's theorem**: the [symbol homomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Matsumoto.html#TauCeti.SymbolGroup.toAlgebraicK2) onto K₂(F) still has to be shown injective.
