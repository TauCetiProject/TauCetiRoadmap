<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id (§0.1), model comparisons for tensor/dual/determinant and the ℂ[ε]/(ε²) check (§0.2), local frames and r-shift reversal (§0.3), valuation continuity","state":"partial"},{"id":"Layer 1","remaining":"rational difference connections and the generic fibre (§1.1)","state":"untouched"},{"id":"Layer 2","remaining":"constant systems E_C (§2.3), bundles V_B (§2.1), assembled regular singular reduction and the §2.5 equivalence","state":"partial"},{"id":"Layer 3","remaining":"module slopes and slope filtration (§§3.1–3.3), rational slopes and the pure Ext¹ formula (§3.5), Laurent models (§3.6)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e53a932f2cf9397bf4007250197d7b6a95abcbb84bc274e3a015597dec1e4ea0","roadmap":"QDifferenceIsomonodromy","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete, and only a few comparison and side statements are missing. Layer 2 has theta functions, regular singularity and both halves of the constant reduction, but not constant fundamental solutions or the regular singular equivalence. Layer 3 now has the `Ext¹` comparison and the cohomology of every integral slope, but slopes of modules are not yet defined. Layer 1 and Layers 4–7 have not begun.

### Named results

- **The cyclic vector theorem** — a finite-dimensional difference module has a vector whose first `n` iterates under `Φ` form a basis ([`FrobeniusModuleCat.exists_cyclicVector`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/CyclicVector.html#TauCeti.FrobeniusModuleCat.exists_cyclicVector)). Cyclic modules are [isomorphic to companion systems](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Companion.html#TauCeti.FrobeniusModuleCat.ofCompanionIso).
- **Matrix systems are difference modules** — over a field, systems `σ(Y) = AY` with horizontal matrices as morphisms are equivalent to finite-dimensional difference modules, and the isomorphisms are the gauge transforms ([`MatrixDifferenceSystem.finiteDimensionalEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.finiteDimensionalEquivalence)).
- **Convergent constant reduction** — a contracting, nonresonant analytic system `F` with invertible `F(0)` admits a convergent gauge from the constant system `F(0)`, unique given its initial value ([`AnalyticAt.exists_comp_mul_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DilationEquation/ConstantReduction.html#AnalyticAt.exists_comp_mul_mul_eq_mul)).
- **`Ext¹` as difference cohomology** — for `N` projective over the base, `Ext¹(N, M)` is the first difference cohomology of `N^∨ ⊗ M` ([`FrobeniusModuleCat.extOneAddEquivDualTensor`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Ext/Basic.html#TauCeti.FrobeniusModuleCat.extOneAddEquivDualTensor)). Classes are given by splitting cocycles, and they vanish [exactly on split sequences](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Cohomology/Extension.html#TauCeti.FrobeniusModuleCat.mk_splittingCocycle_eq_zero_iff).
- **Cohomology at integral slopes** — for `z^d C` on meromorphic germs:
  - at negative slope the normalized operator is injective, with [cokernel of dimension `d` times the rank](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/NegativeSlope.html#TauCeti.meromorphicGerms.finrank_quotient_range_rescaleSubMonomial);
  - at positive slope it is [bijective](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/PositiveSlope.html#TauCeti.meromorphicGerms.monomialMulRescaleSub_bijective);
  - at slope zero it has [Euler characteristic zero](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ZeroSlope.html#TauCeti.meromorphicGerms.finrank_ker_eq_finrank_quotient_range_rescaleSubMonomial_zero), computed from the resonant degrees.

### Notable definitions and infrastructure

- **Regular singularity** ([`FrobeniusModuleCat.IsRegularSingular`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular.html#TauCeti.FrobeniusModuleCat.IsRegularSingular)) means having a stable holomorphic lattice. It is equivalent to the gauge-theoretic condition and closed under the usual operations, so it is the category in which the §2.5 equivalence will live.
- **Galois descent for difference modules** ([`FrobeniusModuleCat.GaloisDescentData`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/GaloisDescent.html#TauCeti.FrobeniusModuleCat.GaloisDescentData)) passes from a ramified module with a commuting semilinear action to its invariants. Rational slopes will use it.
- **Newton slope multiplicities of skew Laurent operators** ([`SkewMonoidAlgebra.newtonSlopeMultiplicity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/SkewLaurent.html#SkewMonoidAlgebra.newtonSlopeMultiplicity)) are additive under products and unchanged by units. This is the operator-level input for the module slopes of §3.1.

### Roadmap coverage

- **Layer 0** is partial but close to done.
  - §0.5 is now complete. Reversal [matches `j ↦ −j`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Reversal.html#TauCeti.FrobeniusModuleCat.reverseSkewLaurentIso), and the universal property of adjoining `Φ⁻¹` is [in the tree](https://taucetiproject.org/docs/TauCeti/Algebra/SkewMonoidAlgebra/Laurent/Basic.html#RingHom.existsUnique_skewLaurent_extension).
  - Still missing:
    - the `σ = id` case (§0.1);
    - model comparisons for tensor, dual and determinant, and the `ℂ[ε]/(ε²)` check (§0.2);
    - local frames over a general ring and the `r`-shift reversal formula (§0.3);
    - continuity for the valuation topology, which is not stated separately (§0.4).
- **Layer 2** is partial.
  - §2.2 is essentially done.
  - §2.1 has the torus and its function field but not the bundles `V_B`.
  - §2.4 has the shearing and nonresonant reduction, but not the assembled reduction with Jordan blocks.
  - §2.5 has the classification of horizontal maps but not the equivalence.
  - §2.3 is untouched.
- **Layer 3** is partial.
  - §3.5 has the resolution, the `Ext¹` comparison with cocycles and Baer sums, and every integral slope analytically. Rational slopes and the pure `Hom`/`Ext¹` formula are missing.
  - §3.4 has basic descent only.
  - §3.1 has operator-level multiplicities only.
  - §§3.2–3.3 and 3.6–3.8 are untouched.
- **Layer 1** and **Layers 4–7** are untouched.

## The frontier

- **Slopes of modules (§3.1).** Use the operator multiplicities to define `r_M(μ)` for a cyclic presentation. Then prove independence of the presentation, `Σ r_M(μ) = rank M` and the degree formula. The slope filtration of §3.2 and the pure `Ext¹` formula wait on this.
- **Assembling regular singular reduction (§§2.4–2.5).** Combine shearing with the nonresonant reduction to gauge every regular singular module to a constant system, including Jordan blocks. Then prove the equivalence with constant systems under Laurent morphisms.
- **Constant systems and their Jordan factors (§2.3).** Build `E_C` from `e_c` and `exp(ℓ_q log C_u)`. The theta-side inputs are all present.
- **Rational slopes in §3.5.** Pass from the integral computations to slope `a/r` by ramification and descent. Both ingredients are in place.
- **Rational difference connections (§1.1).** The §0.2 models exist. The vector-bundle and curve suppliers named in the README are still needed.
