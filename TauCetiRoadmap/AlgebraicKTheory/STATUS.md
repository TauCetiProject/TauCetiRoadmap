<!--tauceti-status:v1 {"roadmap":"AlgebraicKTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"GL∞ and E∞ commuting with filtered colimits of rings","state":"partial"},{"id":"Layer 2","remaining":"K₁ and filtered colimits; the comparison K₁ᴮ(Proj R) ≅ K₁(R) of 2.2","state":"partial"},{"id":"Layer 3","remaining":"K₀(R,I) = K₀(T_I) with Weibel's presentation, the five-term ring sequence, the ℤ-versus-ℂ unitization comparison","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"matsumoto and kTwo_finiteField (K₂ of 𝔽_q lying in the diagonal subgroup)","state":"partial"},{"id":"Layer 6","remaining":"exactness at K₀(D); δ's lift formula, Morita and product compatibility, sign under swapping legs","state":"partial"},{"id":"Layer 7","remaining":"clutching and glued bundles (7.1); kZero_arithmeticSquare and kZero_cuspSquare (7.2)","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"71b5024f0ff411695b02f74beb386a1a138047a6fdbcdb4629ecfd11b3f292e1","roadmap":"AlgebraicKTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: AlgebraicKTheory

This file documents the status of the AlgebraicKTheory roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 4 and 8 are done. Milnor's patching theorem is proved, and three of the four interior Mayer–Vietoris exactness statements hold. Still open are Matsumoto's theorem, K₂ of finite fields, the relative K₀(R, I) sequence for rings, and both Layer 7 calculations. No layer is untouched.

### Named results

- **Milnor's patching theorem** — when one leg of A₁ → Q ← A₂ is surjective, [extension of scalars is an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Patching.html#RingHom.milnor_patching) between finitely generated projective modules over the fibre product and patching triples (P₁, P₂, α).
- **The Kervaire–Steinberg theorem** — for every ring, [St(R) → E(R) is the universal central extension](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/UniversalCentralExtension.html#TauCeti.steinberg_universalCentralExtension) of the perfect group E(R).
- **Vaserstein's theorem for function rings** — for compact normal X and s ≥ 1, [C(X, ℂ) has stable range at most s](https://taucetiproject.org/docs/TauCeti/RingTheory/StableRange/ContinuousMap.html#TauCeti.hasStableRangeLE_continuousMap_complex_iff) exactly when X has covering dimension at most 2s − 1. The [real case](https://taucetiproject.org/docs/TauCeti/RingTheory/StableRange/ContinuousMap.html#TauCeti.hasStableRangeLE_continuousMap_real_iff) is also proved.
- **Bass–Vaserstein stability** — over a ring of stable range at most s, every invertible matrix is [elementary times a size-s block](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stability/Surjective.html#TauCeti.surjective_stability), so [K₁(R) ≅ GLₙ(R)/Eₙ(R)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stability.html#TauCeti.AlgebraicK1.quotientFinElementarySubgroupEquiv) for n ≥ s + 1.
- **K₁ of a division ring** — the [Dieudonné determinant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.html#TauCeti.dieudonne_determinant) gives [K₁(D) ≅ Dˣ/[Dˣ, Dˣ]](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.html#TauCeti.kOne_divisionRing), and hence K₁(F) = Fˣ for fields.

### Notable definitions and infrastructure

- [`RingHom.milnorBoundary`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary.html#RingHom.milnorBoundary) — the boundary K₁(Q) → K₀(D) of a Milnor square, [δ([u]) = [M(u)] − n[D]](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/MilnorBoundary.html#RingHom.milnorBoundary_mk). It links the K₁ and K₀ halves of Mayer–Vietoris, and the Layer 7 torsion classes are its values.
- [`TauCeti.KZero.map`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Map.html#TauCeti.KZero.map) — K₀ along a ring homomorphism, built from extension of scalars on finite projectives. Through it, K₀ becomes functorial and compatible with products and matrix rings, which the K₀ half of Mayer–Vietoris needs.
- [`TauCeti.idealAlgebraicK1`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stable/Ideal.html#TauCeti.idealAlgebraicK1) — relative K₁(R, I), the congruence subgroup modulo relative elementary matrices. It is the target of the [connecting map from K₂(R/I)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Boundary.html#TauCeti.AlgebraicK2.quotientBoundary), and the relative sequence is exact at K₂(R/I) and K₁(R, I).

### Roadmap coverage

- **Done:**
  - Layer 0: K₀ with its induced maps, products, Morita, idempotents and both halves of the Möbius example.
  - Layer 4: the stability theorems, Bass's bounds, Jacobson-radical invariance, covering dimension and Vaserstein's theorems.
  - Layer 8: the stable component group with its surjection from K₁; the identity component of GLₙ(A) as [products of exponentials](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/IdentityComponent.html#Matrix.GeneralLinearGroup.mem_connectedComponentOfOne_iff_exists_prod_exp), lifting along surjections.
- **Partial:**
  - Layers 1 and 2: corner embeddings, the finitary-automorphism comparison and Morita invariance of K₁ are in. Not established are compatibility of GL∞, E∞ and K₁ with filtered colimits of rings, and the comparison K₁ᴮ(Proj R) ≅ K₁(R) of 2.2.
  - Layer 3: relative K₁ (3.1) is done. The categorical boundary and its exactness (3.3) are done, and so is relative K₀ of unitizations. Missing are K₀(R, I) as K₀(T_I), the five-term ring sequence, and the ℤ-versus-ℂ unitization comparison.
  - Layer 5: 5.1 is done. 5.2 lacks Matsumoto's theorem and K₂ of finite fields.
  - Layer 6: patching and δ are done. Missing are exactness at K₀(D), δ's lift formula, its Morita and product compatibility, and its sign under swapping the legs.
  - Layer 7: only functions on a pushout of compact spaces and the K₁ cokernels of the two squares are in.

## The frontier

- **Exactness at K₀(D)** — the last interior statement of 6.4: a class of K₀(D) dying in K₀(A₁) × K₀(A₂) is a boundary. It unlocks the next two targets.
- **`kZero_arithmeticSquare` and `kZero_cuspSquare`** — the K₁ cokernels are computed for [ℤ → 𝔽₅ ← ℤ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Pullback/Cokernel.html#TauCeti.AlgebraicK1.quotientMayerVietorisRangeEquivZModFive) and the [cusp square](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Pullback/Cokernel.html#TauCeti.AlgebraicK1.quotientMayerVietorisRangeEquivCusp). What remains is to assemble K₀(D) ≅ ℤ ⊕ ℤ/2 and ℤ ⊕ 𝔽₅ using exactness at K₀(D).
- **K₂ of finite fields** — symbols already [vanish over 𝔽_q](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteField.html#TauCeti.AlgebraicK2.symbolSubgroup_eq_bot_of_finite), and injectivity of St(𝔽_q) → GL(𝔽_q) is [reduced to K₂ lying in the diagonal subgroup](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/FiniteField.html#TauCeti.SteinbergGroup.toStableGL_injective_iff_ker_le_diagonalSubgroup_of_finite). That containment is the missing step.
- **Matsumoto's theorem** — the [symbol homomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Matsumoto.html#TauCeti.SymbolGroup.toAlgebraicK2) to K₂ exists, and its image is the symbol subgroup. Injectivity, and surjectivity onto K₂(F) for a field, are open.
- **Relative K₀(R, I) and the five-term sequence** — the categorical boundary is [exact at K₁ᴮ(D)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Relative/Boundary.html#TauCeti.RelativeK0.exact_bassK1Map_boundary) and [at K₀(T)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Relative/Boundary.html#TauCeti.RelativeK0.exact_boundary_toSplitK0). What remains is to specialise it to the ideal functor T_I and identify K₀(R, I).
