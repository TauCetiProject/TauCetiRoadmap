<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b","ts":"2026-12-08T20:24:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"models along scalar extension (§0.2), field at infinity (§0.4), companion matrices (§0.5), σ = id and local frames","state":"partial"},{"id":"Layer 1","remaining":"rational difference connections and the generic fibre (§1.1), after the §0.2 models","state":"untouched"},{"id":"Layer 2","remaining":"the elliptic curve E_q (§2.1), constant systems (§2.3), regular singular reduction and category (§§2.4–2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4baa6e6e15f4ecc9d3bd95290c44b0f981869dd7531668907490943bcdeed95a","roadmap":"QDifferenceIsomonodromy","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `70d9711` (2026-12-08T20:24:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly built. Matrices, gauge and reversal, the abelian and exact structures, the skew Laurent picture and the cyclic vector theorem are all in place. The main gap is models along scalar extension (§0.2). Layer 2 has started: the theta-function material of §2.2 is nearly complete, but §2.1 and §§2.3–2.5 are not. Layer 1 and Layers 3–7 have not begun.

### Named results

- **The cyclic vector theorem** — a finite-dimensional difference module has a vector whose first `n` iterates under `Φ` form a basis ([`FrobeniusModuleCat.exists_cyclicVector`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/CyclicVector.html#TauCeti.FrobeniusModuleCat.exists_cyclicVector)). The vector is killed by [exactly the left multiples](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Presentation.html#TauCeti.FrobeniusModuleCat.smul_cyclicVector_eq_zero_iff) of a unique monic operator of degree `n` with nonzero constant term. The underlying linear algebra needs only that the first `n` powers of the shift are distinct ([`LinearEquiv.exists_cyclicVector_of_injective_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearEquiv/CyclicVector.html#LinearEquiv.exists_cyclicVector_of_injective_pow)).
- **Difference modules are skew Laurent modules** — difference modules over `(R, σ)` are equivalent to left modules over `R[Φ, Φ⁻¹; σ]` ([`FrobeniusModuleCat.skewLaurentEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent.html#TauCeti.FrobeniusModuleCat.skewLaurentEquivalence)).
- **Matrix systems are difference modules** — over a field, systems `σ(Y) = AY` with rectangular horizontal matrices as morphisms are equivalent to finite-dimensional difference modules ([`MatrixDifferenceSystem.finiteDimensionalEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.finiteDimensionalEquivalence)). Isomorphisms between systems are [exactly the gauge transforms](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Category.html#TauCeti.MatrixDifferenceSystem.isIso_iff_exists_inverse).
- **Reversal as a symmetric monoidal equivalence** — sending `(M, Φ)` over `σ` to `(M, Φ⁻¹)` over `σ⁻¹` is a [braided monoidal](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Reversal.html#TauCeti.FrobeniusModuleCat.instBraidedToRingHomRingEquivSymmReverse) equivalence that commutes with base change ([`FrobeniusModuleCat.reverseEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Reversal.html#TauCeti.FrobeniusModuleCat.reverseEquivalence)).
- **Jacobi's triple product for the multiplicative theta function** — `Θ_q(z) = Σ q^(m(m−1)/2) z^m` factors as a theta series times `∏(1 − qⁿ)` ([`multTheta_eq_qTheta_mul_tprod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MultiplicativeTheta.html#TauCeti.multTheta_eq_qTheta_mul_tprod)). Its zeros are [exactly the simple zeros `−q^ℤ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MultiplicativeTheta.html#TauCeti.multTheta_eq_zero_iff).

### Notable definitions and infrastructure

- **The system matrix of a basis** ([`FrobeniusModuleCat.systemMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Basic.html#TauCeti.FrobeniusModuleCat.systemMatrix)) is how later layers will pass between modules and rational matrices. It already computes direct sums, tensor products, duals and scalar change.
- **The q-character and q-logarithm** ([`qChar`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MultiplicativeTheta.html#TauCeti.qChar), [`qLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/MultiplicativeTheta.html#TauCeti.qLog)) are meromorphic on `ℂˣ` and solve `e_c(qz) = c e_c(z)` and `ℓ_q(qz) = ℓ_q(z) + 1`. They are the building blocks for the fundamental solutions of constant systems in §2.3.
- **The ramified germ field** ([`meromorphicGerms.Ramified`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/Ramification.html#TauCeti.meromorphicGerms.Ramified)) is the Galois extension `z = u^d` with deck group `μ_d`. It carries a compatible shift and matches the formal side under Laurent expansion. This is what §3.4's finite descent will use.

### Roadmap coverage

- **§0.3** is done except for local frames over a general ring and the explicit reversal formula for the `r`-shift.
- **§0.1** is done except for recovering modules with a linear automorphism at `σ = id`. The exact structure on finite projectives has now landed.
- **§0.5** has the skew Laurent equivalence, the cyclic vector theorem and the monic annihilator. It lacks the companion-matrix construction and the comparison of reversal with `j ↦ −j`, and the universal property of adjoining `Φ⁻¹` is not established here.
- **§0.4** has:
  - the shifts on rational functions, germs, Laurent series and the meromorphic function field of `ℂˣ`;
  - the constants theorem;
  - the analytic ramified extensions.

  Localization at infinity, its comparison with reversal, and continuity for the valuation topology are missing.
- **§0.2** has restriction of scalars with the rank formula and preservation of finite projectivity, but none of the models along scalar extension.
- **Layer 2** is partial. §2.2 lacks only the remark on elliptic freedom in fundamental solutions, and §§2.1, 2.3–2.5 are untouched.
- **Layer 1** and **Layers 3–7** are untouched.

## The frontier

- **Models along scalar extension (§0.2).** This is the categorical-pullback category of triples `(N, M, α)`, its functoriality along `R → S → T`, and the `ℂ[ε]/(ε²)` check. It is the main gap in Layer 0 and blocks §1.1.
- **Constant systems and their Jordan factors (§2.3).** Build `E_C` from `e_c` on eigenspaces and `exp(ℓ_q log C_u)` on the unipotent part. The theta-side inputs are now in place.
- **Finishing §0.5.** What remains is the companion-matrix construction and its inverse, the reversal comparison with `j ↦ −j`, and the restriction of the module equivalence to finite projective or finite-dimensional objects.
- **The multiplicative elliptic curve (§2.1).** This means the free, properly discontinuous `q^ℤ`-action, `E_q` as a complex torus, and the bundles `V_B`. It draws on ComplexManifolds and ComplexTori.
- **Rational difference connections (§1.1).** This is the first Layer 1 target, and it waits on the §0.2 models.
