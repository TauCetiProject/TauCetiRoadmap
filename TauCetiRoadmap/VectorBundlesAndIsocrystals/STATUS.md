<!--tauceti-status:v1 {"roadmap":"VectorBundlesAndIsocrystals","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"Dieudonné–Manin decomposition and slope uniqueness, block slope API, tensor/dual slopes, Witt and mixed-char comparisons, division algebras, descent","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"71e369034c450658dbd0cac0a1e976437a7cbfcf78a6021f54ce3593039a7abf","roadmap":"VectorBundlesAndIsocrystals","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: VectorBundlesAndIsocrystals

This file documents the status of the VectorBundlesAndIsocrystals roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has started. Finite isocrystals form an abelian, rigid tensor category, Lang's theorem is proved, and in equal characteristic two clauses of Dieudonné–Manin are in: extensions split, and blocks of different slopes admit no nonzero maps. The classification itself is not yet proved. Layers 0 and 2–6, covering the relative curve, bundles, positive generation, geometric classification, Banach–Colmez spaces and families, are untouched.

### Named results

- **Lang's theorem for GLₙ**: over an algebraically closed field of characteristic p, with σ a positive power of Frobenius acting entrywise, every invertible matrix is B·σ(B)⁻¹ for an invertible B ([`Matrix.exists_isUnit_mul_map_iterateFrobenius_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsAlgClosed/FrobeniusFixedPoints.html#Matrix.exists_isUnit_mul_map_iterateFrobenius_eq)). A version for matrices over k⟦X⟧ is also proved ([`PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Matrix/Frobenius.html#PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq)).
- **Lang's lemma**: an injective σ-semilinear map on a finite-dimensional space over such a field has a basis of fixed vectors ([`LinearMap.exists_basis_isFixedPt_of_injective_iterateFrobenius`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsAlgClosed/FrobeniusFixedPoints.html#LinearMap.exists_basis_isFixedPt_of_injective_iterateFrobenius)).
- **Splitting of isocrystal extensions in equal characteristic**: over k((X)), with k algebraically closed and σ raising coefficients to a positive power p^f, every epimorphism of finite isocrystals splits ([`FiniteIsocrystal.isSplitEpi_of_epi`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/EqualCharacteristic.html#TauCeti.FiniteIsocrystal.isSplitEpi_of_epi)). It comes from a general criterion that asks every nonzero difference polynomial in σ to be surjective on the coefficient field ([`FiniteIsocrystal.isSplitEpi_of_surjective_sum_mul_iterate`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Splitting.html#TauCeti.FiniteIsocrystal.isSplitEpi_of_surjective_sum_mul_iterate)).
- **No maps between blocks of different slopes**: a linear map intertwining the Frobenii of D(s,r) and D(s′,r′) with s/r ≠ s′/r′ is zero, when σ preserves a valuation in which π is not a unit ([`eq_zero_of_intertwines_standardBlock`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/StandardBlock.html#TauCeti.eq_zero_of_intertwines_standardBlock)).
- **Rigidity of finite isocrystals**: the category is symmetric monoidal and rigid, and the dual of D is its linear dual with Frobenius ℓ ↦ σ ∘ ℓ ∘ Φ⁻¹ ([`FiniteIsocrystal.instRigidCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Dual.html#TauCeti.FiniteIsocrystal.instRigidCategory)).

### Notable definitions and infrastructure

- **The category of finite isocrystals** ([`FiniteIsocrystal`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Basic.html#TauCeti.FiniteIsocrystal)) is stated for any field L with an automorphism σ fixing E, so the equal- and mixed-characteristic cases share one framework. Its [abelian structure](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/Abelian.html#TauCeti.FiniteIsocrystal.instAbelian) computes kernels and cokernels on the underlying vector spaces. This is what lets the splitting theorem be stated as a statement about epimorphisms.
- **The standard blocks D(s,r)** ([`standardBlockFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/StandardBlock.html#TauCeti.standardBlockFrobenius)) are given as a cyclic σ-semilinear map on L^r with wrap π^s, shown to be bijective when π ≠ 0. These are the building blocks of the classification.
- **Coefficientwise Frobenius on Laurent series** ([`LaurentSeries.coefficientFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/CoefficientFrobenius.html#TauCeti.LaurentSeries.coefficientFrobenius)) is the σ of the equal-characteristic field L = k((π)), and it fixes the uniformizer.

### Roadmap coverage

Layer 1 is partial. The basic category target is largely in place: zero object, finite direct sums, tensor products, the endomorphism ring, and the abelian and rigid structure. The comparison with `WittVector.Isocrystal` for E = ℚ_p has not been seen. The standard blocks are defined, but the README's rank and slope API for them has not been seen. Of equal-characteristic Dieudonné–Manin, splitting and distinct-slope Hom vanishing are proved; the block decomposition, uniqueness of the slope multiset and simplicity of coprime blocks are not. Tensor and dual slope formulas are not proved. Nothing has landed on the mixed-characteristic supplier comparison, division endomorphism algebras, the Brauer invariant, coefficient extension or Galois descent. Layers 0, 2, 3, 4, 5 and 6 are untouched. The declaration record for this roadmap was partly truncated, so small supporting lemmas may exist beyond those named here.

## The frontier

- **Equal-characteristic Dieudonné–Manin** (`dieudonneManinEqualChar` in Suggested.lean): prove that every finite isocrystal over k((π)) is a sum of coprime cyclic blocks and that its slope multiset is unique. Lang's theorem over k⟦X⟧, splitting and Hom vanishing are already available as inputs.
- **Standard blocks as isocrystals**: bundle D(s,r) as an object of the isocrystal category, and prove Φ^r = π^s σ^r, its rank and slope, and the simplicity of coprime blocks. The existing simplicity criterion via Frobenius-stable subspaces is the natural route.
- **Tensor and dual slope calculus**: prove that tensor slopes add, that dual slopes negate, and the decomposition of D_a ⊗ D_b. This depends on the classification.
- **Division endomorphisms and the Brauer invariant**: show that End_Φ(D(s,r)) is a central division algebra of dimension r², and identify it with the cyclic algebra and its invariant. This uses the pinned `TauCeti.CrossedProduct` and the ClassFieldTheory local invariant.
- **Witt comparison and Layer 0**: compare with `WittVector.Isocrystal` for E = ℚ_p, and build the ramified Witt coefficient rings and the relative curve. Everything from Layer 2 onward waits on these.
