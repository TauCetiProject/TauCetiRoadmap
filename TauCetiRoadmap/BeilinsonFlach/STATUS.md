<!--tauceti-status:v1 {"roadmap":"BeilinsonFlach","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral Clebsch-Gordan maps; extension of the §0.1 operations to locally free sheaves; all of §0.2 (TSym-coefficient cohomology) and §0.3 (finite-polynomial syntomic)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"daeb3a27ebc3493ac03b8ae0bc6906c76970b2cb115d8538f4d74a4105ec72b3","roadmap":"BeilinsonFlach","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: BeilinsonFlach

This file documents the status of the BeilinsonFlach roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of Layer 0, the linear algebra of symmetric tensors, has begun, and it is partial. Some of its operations exist for free modules and over rational bases. Everything geometric has not begun: cohomology with coefficients, the Eisenstein and Rankin–Eisenstein classes, the regulator calculation, the Beilinson–Flach classes and both reciprocity laws (Layers 0.2–7).

### Named results

- **The rational comparison of divided powers with Sym** — over a rational algebra, the divided-power algebra is the symmetric algebra, with γₙ(m) corresponding to mⁿ/n!. The comparison respects degree, maps of the module and extension of scalars ([`dividedPowerAlgebraEquivSymmetricAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RationalComparison.html#TauCeti.dividedPowerAlgebraEquivSymmetricAlgebra)).
- **Roby's map as normalized symmetrization** — over a rational base, the map from divided powers to tensor powers is the Sym comparison followed by full symmetrization. This is exactly where the factorials of the roadmap's normalization check come from ([`symmetricPowerToTensorPower_comp_dividedPowerEquivSymmetricPower`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RationalComparison.html#TauCeti.symmetricPowerToTensorPower_comp_dividedPowerEquivSymmetricPower)).
- **Compatibility of the two coproducts** — Roby's comparison carries the divided-power coproduct to the block-splitting coproduct on symmetric tensors of a free module ([`symmetricTensorsCoproduct_symmetricTensorMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Coproduct.html#TauCeti.TensorPower.symmetricTensorsCoproduct_symmetricTensorMap)).
- **Determinant duality in rank two** — for a free rank-two module, wedging slots identifies degree-k symmetric tensors with linear maps from Symᵏ to the k-th power of the determinant line ([`symmetricDeterminantPairingEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorPower/DeterminantPairing.html#TensorPower.symmetricDeterminantPairingEquiv)).

### Notable definitions and infrastructure

- **The bidegree coproduct on divided powers** ([`homogeneousCoproduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Coproduct.html#TauCeti.DividedPowerAlgebra.homogeneousCoproduct)) is defined as the map representing the polynomial law x ↦ γ_a(x) ⊗ γ_b(x). Its formulas therefore follow from Roby's representability theorem rather than from coordinates, and they hold over any base. It is the coproduct the Clebsch–Gordan maps are to be built from.
- **The pointwise tensor product of polynomial laws** ([`PolynomialLaw.tmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/TensorProduct.html#PolynomialLaw.tmul)) adds degrees of homogeneity. It is the tool for identifying maps out of divided powers by the laws they represent.
- **Roby's equivalence with symmetric tensors** for free modules ([`symmetricTensorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/SymmetricTensor.html#DividedPowerAlgebra.symmetricTensorEquiv)) is the supplier-side carrier these operations are transported through, as the roadmap requires.

### Roadmap coverage

Layer 0 is partial. In §0.1, the coproduct, the determinant pairing and the rational Sym comparison exist as linear algebra on modules (free, or over ℚ). The following are not in the tree:

- the integral Clebsch–Gordan maps CG^[k,k′,j];
- the explicit basis formula and composition with multiplication;
- the extension to finite locally free modules and coefficient sheaves;
- compatibility with connection and Frobenius.

The Clebsch–Gordan declarations in the tree belong to sl₂ and quantum-group representation theory, not to this integral TSym map. §0.2 (Kuga–Sato and Lieberman projectors, cohomology with TSym coefficients) and §0.3 (finite-polynomial syntomic cohomology) have nothing in the tree. Layers 1 through 7 are untouched: searches for Beilinson's Eisenstein symbol, elliptic polylogarithm sheaves, Rankin–Eisenstein or Beilinson–Flach classes, the classical Rankin L-function in the roadmap's normalization and the Hida p-adic L-function find nothing.

## The frontier

- **Integral Clebsch–Gordan maps** — construct CG^[k,k′,j] from TSym^(k+k′−2j) into TSym^k ⊗ TSym^k′ ⊗ det^(−j) using the new coproduct and determinant pairing, with the full KLZ15 Definition 5.1.1 normalization, its basis formula and its Sym comparison after rationalization.
- **From free modules to locally free sheaves** — extend the Roby equivalence, coproduct, pairing and rational comparison to finite locally free modules and to coefficient sheaves by localization and descent. Prove compatibility with multiplication, the coproduct and base change.
- **Coproduct as an algebra map** — the tree has no statement that the new coproduct is compatible with the multiplication of divided powers. The roadmap's composition-with-multiplication statements need it.
- **Cohomology with TSym coefficients (§0.2)** — the Lieberman/Kuga–Sato projector realization and the coefficient regulator comparisons. These wait on the motivic, étale and syntomic suppliers named in the README.
