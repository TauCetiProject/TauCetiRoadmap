<!--tauceti-status:v1 {"roadmap":"AlgebraicCodingTheory","to_sha":"29f3df25f8ea30b06c34d3f8eeb97136f1b83b55","ts":"2026-12-18T01:53:49+00:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"f3f8f4e96171ea5820772e5277f713dea1f51bb8abf1102f2fcc2d96eae22511","roadmap":"AlgebraicCodingTheory","to_sha":"29f3df25f8ea30b06c34d3f8eeb97136f1b83b55"}-->
# Status: AlgebraicCodingTheory

This file documents the status of the AlgebraicCodingTheory roadmap up until `29f3df2` (2026-12-18T01:53:49+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete through the discriminant-gluing comparison. The extended binary Golay code gives the same even unimodular lattice by Construction A and by gluing `2ℤ²⁴` along the code.

### Named results

- **The MacWilliams identity** — for a linear code `C` over a field of order `q`, the division-free identity `#C · W_{C⊥}(X,Y) = W_C(X+(q−1)Y,X−Y)` recovers the dual weight enumerator by polynomial substitution. [`Submodule.natCard_mul_weightEnumerator_euclideanDual`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/MacWilliams/Basic.html#Submodule.natCard_mul_weightEnumerator_euclideanDual)
- **The length of a binary Type II code** — a doubly even, Euclidean self-dual binary code has length divisible by eight. [`TauCeti.BinaryCode.IsTypeII.eight_dvd_card`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/Binary/TypeII.html#TauCeti.BinaryCode.IsTypeII.eight_dvd_card)
- **The extended binary Golay weight enumerator** — the explicit `[24,12,8]` code has enumerator `X^24 + 759 X^16 Y^8 + 2576 X^12 Y^12 + 759 X^8 Y^16 + Y^24`. [`TauCeti.BinaryGolay.weightEnumerator_code`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/Binary/Golay/Basic.html#TauCeti.BinaryGolay.weightEnumerator_code)
- **The Type II criterion for Construction A** — over `ℤ/2^r` with `r ≥ 1`, a self-orthogonal code gives an even unimodular lattice exactly when the code is Type II. [`TauCeti.ConstructionA.isEven_and_isUnimodular_integralLattice_iff_isTypeII`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Even.html#TauCeti.ConstructionA.isEven_and_isUnimodular_integralLattice_iff_isTypeII)
- **The discriminant of Construction A as an orthogonal quotient** — for a self-orthogonal additive code over `ℤ/m`, the lattice’s discriminant bilinear module is isometric to `C⊥/C` with its induced pairing. [`TauCeti.ConstructionA.discriminantBilinearOrthogonalQuotientIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Code/OrthogonalQuotient.html#TauCeti.ConstructionA.discriminantBilinearOrthogonalQuotientIsometry)

### Notable definitions and infrastructure

- **The homogeneous weight enumerator** counts words by Hamming weight in a single polynomial over `ℤ`, so the same construction serves linear and additive codes and multiplies under direct sum. [`Set.weightEnumerator`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/InformationTheory/Coding/Weight/Enumerator.html#Set.weightEnumerator)
- **The rational Construction A model** takes the integer vectors reducing into the code and scales the dot product by `1/m`, so the dual lattice and the construction from the dual code are literally equal in the same ambient space. [`TauCeti.ConstructionA.lattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/ConstructionA/Basic.html#TauCeti.ConstructionA.lattice)

### Roadmap coverage

All seven layers are done. Layers 1 and 2 cover matrix presentations, code operations, Hamming data and Euclidean, Hermitian and additive duality. Layers 3 and 4 cover the enumerator transforms and the binary Type II symmetries. Layer 5 verifies the tetracode, hexacode and both extended Golay codes from explicit matrices. Layers 6 and 7 cover the Construction A criteria, the quadratic gluing comparison for even modulus and isotropic codes, and the Lagrangian checks in the `A₂` and `D₄` discriminant groups.

## The frontier

The verified discriminant subgroups are available for downstream lattice constructions. There are no open milestones in this roadmap.
