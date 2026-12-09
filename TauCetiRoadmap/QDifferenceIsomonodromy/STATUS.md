<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"model comparisons for tensor/dual/determinant and the ℂ[ε]/(ε²) check (§0.2), valuation continuity (§0.4), reversal vs j ↦ −j (§0.5), σ = id","state":"partial"},{"id":"Layer 1","remaining":"rational difference connections and the generic fibre (§1.1), now unblocked by the §0.2 models","state":"untouched"},{"id":"Layer 2","remaining":"constant systems E_C (§2.3), bundles V_B (§2.1), assembled regular singular reduction and the §2.5 equivalence","state":"partial"},{"id":"Layer 3","remaining":"Newton polygons and slope filtration (§§3.1–3.3), Ext¹ comparison and rational slopes (§3.5), Laurent models (§3.6)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4baa6e6e15f4ecc9d3bd95290c44b0f981869dd7531668907490943bcdeed95a","roadmap":"QDifferenceIsomonodromy","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete, short of the comparisons for the new scalar-extension models and a few side statements. Layer 2 is well under way: theta functions, the elliptic quotient as a torus, regular singularity, convergent constant reduction and maps between constant systems are in, but constant fundamental solutions (§2.3) and the regular singular equivalence are not. Layer 3 has begun with descent and integral-slope cohomology. Layer 1 and Layers 4–7 have not begun.

### Named results

- **The cyclic vector theorem** — a finite-dimensional difference module has a vector whose first `n` iterates under `Φ` form a basis ([`FrobeniusModuleCat.exists_cyclicVector`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/CyclicVector.html#TauCeti.FrobeniusModuleCat.exists_cyclicVector)). Every cyclic module is now [isomorphic to a companion system](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Companion.html#TauCeti.FrobeniusModuleCat.ofCompanionIso).
- **Matrix systems are difference modules** — over a field, systems `σ(Y) = AY` with horizontal matrices as morphisms are equivalent to finite-dimensional difference modules, with gauge transforms as isomorphisms ([`MatrixDifferenceSystem.finiteDimensionalEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.finiteDimensionalEquivalence)).
- **Convergent constant reduction** — a contracting, nonresonant analytic system `F` with invertible `F(0)` admits a convergent gauge from the constant system `F(0)`, unique given its initial value ([`AnalyticAt.exists_comp_mul_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DilationEquation/ConstantReduction.html#AnalyticAt.exists_comp_mul_mul_eq_mul)). A [shearing gauge](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/Shearing.html#Matrix.GeneralLinearGroup.exists_shear_forall_charpoly_roots_norm_mem_Ioc) first moves the eigenvalues into `‖q‖ < ‖a‖ ≤ 1`.
- **Horizontal maps between constant systems** — these are exactly finite Laurent sums `Σ Hₘ zᵐ` with `qᵐHₘC = DHₘ` ([`meromorphicGerms.horizontalLaurentEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ConstantSystem.html#TauCeti.meromorphicGerms.horizontalLaurentEquiv)). They are [constant](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ConstantSystem.html#TauCeti.meromorphicGerms.horizontal_iff_existsUnique_constantMatrix) when both spectra lie in the fundamental annulus.
- **Cohomology at negative integral slope** — for the system `z^d C` the normalized difference operator on meromorphic germs is injective, and its cokernel has dimension `d` times the rank ([`meromorphicGerms.finrank_quotient_range_rescaleSubMonomial`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/NegativeSlope.html#TauCeti.meromorphicGerms.finrank_quotient_range_rescaleSubMonomial)).

### Notable definitions and infrastructure

- **Regular singularity** ([`FrobeniusModuleCat.IsRegularSingular`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular.html#TauCeti.FrobeniusModuleCat.IsRegularSingular)) is defined as having a stable holomorphic lattice. It is proved equivalent to the gauge-theoretic condition, and it is closed under the usual operations.
- **Models along scalar extension** ([`FrobeniusModuleCat.ScalarExtensionModel`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/ExtendScalars/Model.html#TauCeti.FrobeniusModuleCat.ScalarExtensionModel)) are triples `(N, M, α: f*N ≃ M)` with composition and base change. They give §1.1 its generic-fibre language and §3.6 its Laurent models.
- **Galois descent for difference modules** ([`FrobeniusModuleCat.GaloisDescentData`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/GaloisDescent.html#TauCeti.FrobeniusModuleCat.GaloisDescentData)) descends a module with a commuting semilinear action to its invariants, together with its maps. With the [ramified germ field](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/Ramification.html#TauCeti.meromorphicGerms.Ramified), this is what rational slopes will use.

### Roadmap coverage

- **Layer 0** is partial but close to done.
  - §0.1 lacks only the `σ = id` case.
  - §0.3 lacks local frames over a general ring and the explicit reversal formula for the `r`-shift.
  - §0.5 lacks the comparison of reversal with `j ↦ −j`, and the universal property of adjoining `Φ⁻¹` is not established here.
  - §0.2 has the models with composition and base change. Their comparisons with sums, tensor, dual and determinant, and the `ℂ[ε]/(ε²)` check, are not established here.
  - §0.4 now has the field at infinity. Continuity for the valuation topology is still missing.
- **Layer 2** is partial.
  - §2.2 is essentially done.
  - §2.1 has the torus and the function field `ℳ(E_q) ≅ ℳ(ℂˣ)^(σ_q)`, but not the bundles `V_B`.
  - §2.4 has every ingredient, but the assembled reduction of a regular singular module to a constant one, with Jordan blocks, is not stated.
  - §2.5 has the morphism classification but not the equivalence.
  - §2.3 is untouched.
- **Layer 3** is partial.
  - §3.4 has the basic descent, but not its compatibility with tensor products, exact sequences and slope filtrations.
  - §3.5 has the augmented complex, negative integral slope in the analytic case, and formal vanishing for `X^d C`.
  - §§3.1–3.3 and 3.6–3.8 are untouched.
- **Layer 1** and **Layers 4–7** are untouched.

## The frontier

- **Assembling regular singular reduction (§§2.4–2.5).** Combine shearing with the nonresonant reduction to gauge every regular singular module to a constant system, including Jordan blocks. Then prove that constant systems with Laurent morphisms are equivalent to the regular singular category.
- **Constant systems and their Jordan factors (§2.3).** Build `E_C` from `e_c` and `exp(ℓ_q log C_u)`. The theta-side inputs are all present.
- **From the complex to `Ext¹` (§3.5).** Still missing:
  - the comparison of `Ext¹_D` with `Γ¹` and with extensions, using the resolution that has already landed;
  - analytic positive slope;
  - rational slopes, by descent;
  - the `Hom`/`Ext¹` formula between pure modules.
- **Newton polygons (§3.1).** Slopes are not yet defined. The cyclic presentations they start from are in place.
- **Rational difference connections (§1.1).** The §0.2 models it waited on now exist. It still needs the vector-bundle and curve suppliers named in the README.
