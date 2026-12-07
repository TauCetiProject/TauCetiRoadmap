<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"models along scalar extension (§0.2), the field at infinity and ramified extensions (§0.4), skew Laurent operators and cyclic vectors (§0.5)","state":"partial"},{"id":"Layer 1","remaining":"rational difference connections and the generic fibre (§1.1), after the §0.2 models","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4baa6e6e15f4ecc9d3bd95290c44b0f981869dd7531668907490943bcdeed95a","roadmap":"QDifferenceIsomonodromy","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly built. Its matrix presentation, gauge and reversal theory (§0.3) is essentially complete, and the semilinear comparison (§0.1) and coefficient fields (§0.4) have much of their content. Models along scalar extension (§0.2) and skew Laurent operators with cyclic vectors (§0.5) are still open. Layers 1–7 have not begun.

### Named results

- **Matrix systems are difference modules** — over a field, systems `σ(Y) = AY` with rectangular horizontal matrices as morphisms form a category equivalent to finite-dimensional linearized modules ([`MatrixDifferenceSystem.finiteDimensionalEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.finiteDimensionalEquivalence)). Over a general ring, the realizations are [exactly the finite free modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.essImage_realization_iff).
- **Isomorphisms are gauge transforms** — an isomorphism of systems takes `A` to `σ(H)AH⁻¹`, so the core of the matrix category is the gauge groupoid ([`MatrixDifferenceSystem.isIso_iff_exists_inverse`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.isIso_iff_exists_inverse)). A change of basis satisfies the determinant rule `det A′ = σ(det G) det A / det G` ([`det_systemMatrix_mul_det_basis_toMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Basic.html#TauCeti.FrobeniusModuleCat.det_systemMatrix_mul_det_basis_toMatrix)).
- **Reversal as a symmetric monoidal equivalence** — sending `(M, Φ)` over `σ` to `(M, Φ⁻¹)` over `σ⁻¹` gives an equivalence of categories, inverse to reversal for `σ⁻¹`. It is [braided monoidal](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Reversal.html#TauCeti.FrobeniusModuleCat.instBraidedToRingHomRingEquivSymmReverse), commutes with base change, and sends system matrices to `σ⁻¹(A)⁻¹` ([`FrobeniusModuleCat.reverseEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Reversal.html#TauCeti.FrobeniusModuleCat.reverseEquivalence)).
- **Difference modules form an abelian category** — linearized modules are abelian whenever extension of scalars preserves finite limits, and in particular for every ring automorphism. The forgetful functor creates the relevant limits and all colimits ([`FrobeniusModuleCat` abelian instance](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Abelian.html#TauCeti.FrobeniusModuleCat.instAbelianOfPreservesFiniteLimitsModuleCatExtendScalars)).
- **Constants of the q-shift** — for a shift of infinite order, the fixed elements are exactly the constants. This holds for rational functions, for meromorphic germs at zero ([`meromorphicGerms.rescale_eq_self_iff_mem_range_algebraMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/Rescale.html#TauCeti.meromorphicGerms.rescale_eq_self_iff_mem_range_algebraMap)) and for Laurent series.

### Notable definitions and infrastructure

- **The system matrix of a basis** ([`FrobeniusModuleCat.systemMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Basic.html#TauCeti.FrobeniusModuleCat.systemMatrix)) is how every later layer will move between bundles and rational matrices. It already computes direct sums, tensor products, duals and scalar change.
- **The semilinear presentation** ([`FrobeniusModuleCat.frobeniusEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SemilinearEquiv.html#TauCeti.FrobeniusModuleCat.frobeniusEquiv)) turns the linearization over an automorphism into the invertible operator `Φ`. Horizontal maps are then exactly the maps that commute with `Φ`.
- **The q-shift on local coefficients** ([`meromorphicGerms.rescale`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/Rescale.html#TauCeti.meromorphicGerms.rescale), with [`RatFunc.rescale`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/Mobius.html#TauCeti.RatFunc.rescale)) gives the analytic field `K = ℂ({z})` its difference structure, compatibly with the rational embedding and with Laurent expansion into `K̂`.

### Roadmap coverage

- **§0.3** is done except for local frames over a general ring and the explicit reversal formula for the `r`-shift.
- **§0.1** has:
  - the semilinear comparison;
  - horizontal maps as maps commuting with `Φ`;
  - abelianness, and creation of limits and colimits by the forgetful functor;
  - the fully faithful embedding of finite isocrystals.

  The exact structure on finite projectives and the `σ = id` specialization are not established here.
- **§0.4** has the shifts on the rational, analytic-germ and formal fields, their compatibility, the constants theorem, and preservation of order. The field at infinity, its comparison with reversal, the meromorphic function field of `ℂˣ` and the ramified extensions `z = u^r` are missing.
- **§0.2** has only the matrix rule for scalar change and the compatibility of reversal with base change. The models along scalar extension are absent.
- **§0.5** and **Layers 1–7** are untouched.

## The frontier

- **Cyclic vectors (§0.5).** Build the skew Laurent ring `R[Φ, Φ⁻¹; σ]` and identify difference modules with its left modules. Then prove the cyclic vector theorem in positive rank over the rational, analytic and formal fields. The constants theorem it needs is now in place.
- **Finishing the coefficient fields (§0.4).** Still needed are localization at infinity and its comparison with reversal, the meromorphic function field of `ℂˣ`, continuity of the shift for the valuation topology, and the ramified extensions `z = u^r` with deck group `μ_r`. The last of these draws on FormalLaurentPuiseux.
- **Models along scalar extension (§0.2).** This means the categorical-pullback category of triples `(N, M, α)` with `α: f*N ≃ M`, its functoriality along `R → S → T`, and the `ℂ[ε]/(ε²)` check. Section 1.1 and the localization functors of §§1.6–1.8 consume this.
- **Rational difference connections (§1.1).** This is the first Layer 1 target: a bundle with a rational isomorphism to its `σ_q`-pullback, and its generic fibre. It waits on the §0.2 models.
- **Loose ends of §§0.1 and 0.3.** These are the exact structure on finite projective modules, recovery of modules with a linear automorphism at `σ = id`, local frames over a general ring, and the `cz^m ↦ c⁻¹r^m z^(−m)` reversal formula.
