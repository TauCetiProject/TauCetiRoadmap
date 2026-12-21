<!--tauceti-status:v1 {"roadmap":"AlgebraicCodingTheory","to_sha":"352ad0f9ef3c32897803a9a5485c3d714919d2a0","ts":"2026-12-20T11:11:30+00:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"f3f8f4e96171ea5820772e5277f713dea1f51bb8abf1102f2fcc2d96eae22511","roadmap":"AlgebraicCodingTheory","to_sha":"352ad0f9ef3c32897803a9a5485c3d714919d2a0"}-->
# Status: AlgebraicCodingTheory

This file documents the status of the AlgebraicCodingTheory roadmap up until `352ad0f` (2026-12-20T11:11:30+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All seven layers are complete, including the end-to-end construction of the even unimodular lattice from the extended binary Golay code, both by Construction A and by gluing along an explicit isotropic discriminant subgroup. Every milestone of the roadmap has been proved.

### Named results

- **The MacWilliams identity** — for a linear code over a finite field of order `q`, Poisson summation gives `#C · W_{C⊥}(X,Y) = W_C(X+(q−1)Y,X−Y)` in `ℤ[X,Y]` ([`Submodule.natCard_mul_weightEnumerator_euclideanDual`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/MacWilliams/Basic.html#Submodule.natCard_mul_weightEnumerator_euclideanDual)).
- **Type II lengths are divisible by eight** — every doubly even Euclidean self-dual binary code has length divisible by eight ([`TauCeti.BinaryCode.IsTypeII.eight_dvd_card`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/Binary/TypeII.html#TauCeti.BinaryCode.IsTypeII.eight_dvd_card)).
- **The extended binary Golay code** — the explicit systematic generator gives a doubly even, [self-dual](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Binary/Golay/Basic.html#TauCeti.BinaryGolay.isSelfDual_code) `[24,12,8]` code with weight enumerator `X²⁴ + 759X¹⁶Y⁸ + 2576X¹²Y¹² + 759X⁸Y¹⁶ + Y²⁴` ([`TauCeti.BinaryGolay.weightEnumerator_code`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/Binary/Golay/Basic.html#TauCeti.BinaryGolay.weightEnumerator_code)).
- **Ebeling's Construction A criterion** — for a self-orthogonal code over `ℤ/2ʳ`, with `r ≥ 1`, the resulting lattice is even and unimodular exactly when the code is Type II, extending the binary criterion of Ebeling's Proposition 1.3 ([`TauCeti.ConstructionA.isEven_and_isUnimodular_integralLattice_iff_isTypeII`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Even.html#TauCeti.ConstructionA.isEven_and_isUnimodular_integralLattice_iff_isTypeII)).
- **The discriminant module of Construction A** — for a self-orthogonal additive code over `ℤ/m`, the discriminant bilinear module of `P_m(C)` is isometric to `C⊥/C`, with a quadratic version when `m` is even and the code is quadratic-isotropic ([`TauCeti.ConstructionA.discriminantBilinearOrthogonalQuotientIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Code/OrthogonalQuotient.html#TauCeti.ConstructionA.discriminantBilinearOrthogonalQuotientIsometry)).

### Notable definitions and infrastructure

- **The weight enumerator** — the homogeneous polynomial `W_C(X,Y)` over `ℤ` is defined for sets of words and supports both the MacWilliams transform and the direct-sum product for additive and linear codes ([`Set.weightEnumerator`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/Weight/Enumerator.html#Set.weightEnumerator)).
- **The Construction A carrier** — the integer vectors in `ℚ^ι` reducing into `C`, equipped with the dot product divided by `m`, allow the dual-carrier identity `P_m(C)^∨ = P_m(C⊥)` to hold literally in one rational space ([`TauCeti.ConstructionA.lattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Basic.html#TauCeti.ConstructionA.lattice)).
- **Gram-matrix tests for generated codes** — the criterion `GGᵀ = 0` characterizes self-orthogonality and allows self-duality to be verified by a matrix computation once the rank is half the length ([`Matrix.generatedBy_isSelfOrthogonal_iff_mul_transpose_eq_zero`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/GeneratorParityCheck.html#Matrix.generatedBy_isSelfOrthogonal_iff_mul_transpose_eq_zero)).

### Roadmap coverage

All seven layers are done. Layers 1–2 cover matrix presentations, systematic form, code operations and equivalences, minimum distance with the required nonzero hypotheses, Euclidean and Hermitian duality, and duality for finite bilinear alphabets. Layers 3–4 establish the weight-enumerator theory, MacWilliams in its polynomial, normalized and coefficient forms, and the Type II theory. Layer 5 verifies the tetracode, hexacode and both extended Golay codes from explicit matrices. Layers 6–7 establish the Construction A criteria and naturality, the discriminant quotient formula, the `A₂` and `D₄` Lagrangian checks and the Golay gluing acceptance test.

## The frontier

- **Roadmap completion** — every specified milestone is proved. Further work within the scope of this roadmap consists of maintaining and refining the general APIs. The named codes and discriminant Lagrangians are available for downstream explicit lattice constructions.
