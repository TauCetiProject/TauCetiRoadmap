<!--tauceti-status:v1 {"roadmap":"AlgebraicCodingTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"f3f8f4e96171ea5820772e5277f713dea1f51bb8abf1102f2fcc2d96eae22511","roadmap":"AlgebraicCodingTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: AlgebraicCodingTheory

This file documents the status of the AlgebraicCodingTheory roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All seven layers have their milestones proved, including the end-to-end acceptance test. The extended binary Golay code is built from its displayed matrix and verified. Its even unimodular lattice arises both as Construction A and as the gluing of `2ℤ²⁴` along the code, through the general discriminant API. What remains is polish of the general API, not open targets.

### Named results

- **The MacWilliams identity** — for a linear code `C` over a finite field with `q` elements, `#C · W_{C⊥}(X, Y) = W_C(X + (q - 1)Y, X - Y)` in `ℤ[X, Y]`. It is proved by Poisson summation over the code rather than through theta series ([`Submodule.natCard_mul_weightEnumerator_euclideanDual`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/MacWilliams/Basic.html#Submodule.natCard_mul_weightEnumerator_euclideanDual)).
- **Type II lengths are divisible by eight** — a doubly even, Euclidean self-dual binary code has length `≡ 0 (mod 8)` ([`TauCeti.BinaryCode.IsTypeII.eight_dvd_card`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Binary/TypeII.html#TauCeti.BinaryCode.IsTypeII.eight_dvd_card)).
- **The extended binary Golay code** — the row space of `[I₁₂ | B]` is a doubly even [self-dual](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Binary/Golay/Basic.html#TauCeti.BinaryGolay.isSelfDual_code) `[24, 12, 8]` code with enumerator `X^24 + 759 X^16 Y^8 + 2576 X^12 Y^12 + 759 X^8 Y^16 + Y^24` ([`TauCeti.BinaryGolay.weightEnumerator_code`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Binary/Golay/Basic.html#TauCeti.BinaryGolay.weightEnumerator_code)). Gluing `2ℤ²⁴` along it gives an [even](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Code/Golay.html#TauCeti.BinaryGolay.isEven_ofIsotropicSubgroup_codeInZeroLatticeDiscriminantGroup) [unimodular](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Code/Golay.html#TauCeti.BinaryGolay.isUnimodular_ofIsotropicSubgroup_codeInZeroLatticeDiscriminantGroup) lattice whose roots form [twenty-four orthogonal copies of `A₁`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Golay/Roots.html#TauCeti.BinaryGolay.rootLatticeIsometry).
- **Ebeling's Construction A criterion** — over `ℤ/2^r` with `r ≥ 1`, a self-orthogonal code has an even unimodular Construction A lattice exactly when it is Type II. The binary case is Ebeling's Proposition 1.3 ([`TauCeti.ConstructionA.isEven_and_isUnimodular_integralLattice_iff_isTypeII`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Even.html#TauCeti.ConstructionA.isEven_and_isUnimodular_integralLattice_iff_isTypeII)).
- **The discriminant module of Construction A is `C⊥/C`** — for a self-orthogonal additive code over `ℤ/m`, the discriminant bilinear module of `P_m(C)` is the orthogonal quotient `C⊥/C`, with a quadratic version for even `m` ([`TauCeti.ConstructionA.discriminantBilinearOrthogonalQuotientIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Code/OrthogonalQuotient.html#TauCeti.ConstructionA.discriminantBilinearOrthogonalQuotientIsometry)). Consequently gluing along a code gives a unimodular lattice [exactly when the code is Lagrangian](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Code/Quadratic.html#TauCeti.ConstructionA.isUnimodular_ofIsotropicSubgroup_codeInZeroLatticeDiscriminantGroup_iff).

### Notable definitions and infrastructure

- **The weight enumerator** — `W_C(X, Y)` with integer coefficients, defined for any set of words. MacWilliams, the named-code computations and the Type II symmetries are all statements about this one polynomial. Its product formula under direct sums covers additive and linear codes alike ([`Set.weightEnumerator`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Weight/Enumerator.html#Set.weightEnumerator)).
- **The Construction A lattice** — the integer vectors of `ℚ^ι` that reduce into a code over `ℤ/m`, with the dot product divided by `m` ([`TauCeti.ConstructionA.lattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Basic.html#TauCeti.ConstructionA.lattice)). Keeping every dual carrier in one rational space makes `P_m(C)^∨ = P_m(C^⊥)` a literal equality.
- **Matrix tests for generated codes** — the code checked by a matrix is [the Euclidean dual of the code its rows generate](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/GeneratorParityCheck.html#Matrix.checkedBy_eq_euclideanDual_generatedBy). A generated code is [self-orthogonal exactly when `G Gᵀ = 0`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/GeneratorParityCheck.html#Matrix.generatedBy_isSelfOrthogonal_iff_mul_transpose_eq_zero), and enough independent orthogonal rows make it [self-dual](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/GeneratorParityCheck.html#Matrix.generatedBy_isSelfDual_of_mul_transpose_eq_zero_and_card_le). Together these turn the self-duality of a named code into a finite matrix computation, which is how both Golay codes are checked.

### Roadmap coverage

All seven layers are done. Layers 1 and 2 cover:

- matrix presentations and systematic form;
- puncturing, shortening, direct sums and equivalences, for additive as well as linear codes;
- minimum distance with the README's nonzero hypotheses;
- Euclidean, Hermitian and finite-bilinear-alphabet duality.

Layers 3 and 4 have MacWilliams in all its forms and the Type II theory. Layer 5 verifies the tetracode, the hexacode and both Golay codes. Layers 6 and 7 hold every Construction A criterion, the discriminant formula, naturality under relabelling and signed coordinate changes, the `A₂` and `D₄` Lagrangian checks and the Golay acceptance test.

## The frontier

- **Nothing remains within scope.** Every milestone the README lists is proved. The README excludes decoding, cyclic and Reed-Solomon codes, theta series, glue tables and the Mathieu groups, so further work here would be API polish or new roadmap material.
- **Downstream use of the named lattices** — the Golay lattice and the `A₂` and `D₄` Lagrangians are packaged as input for explicit lattice constructions. Whether another roadmap uses them is outside this one.
