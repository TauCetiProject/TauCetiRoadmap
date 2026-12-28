<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsClebschGordan","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of the coefficients by the lowering recursion and the top values (§1.7), as a stated theorem","state":"partial"},{"id":"Layer 2","remaining":"the ₃F₂ form of the 3-j symbol and the explicit values for j₃ = 1 (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"the inverse Clebsch–Gordan series (§3.1); the product of spherical harmonics and Gaunt's integral (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the hypergeometric form of clebschGordan (§4.1)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"sixJ_eq_racahPolynomial, the ₄F₃ form of the 6-j symbol, Racah orthogonality","state":"partial"}],"readme_sha":"c915514d68447cba26630907b75bf1b567ceef47d16c7412ccf647c8abc380f2","roadmap":"SpecialFunctionsClebschGordan","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: SpecialFunctionsClebschGordan

This file documents the status of the SpecialFunctionsClebschGordan roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The coupling theory of SU(2) is proved. That covers the Clebsch–Gordan coefficients and the decomposition of the tensor product, the 3-j symbol, the Clebsch–Gordan series, and the full recoupling theory of the 6-j symbol up to the Biedenharn–Elliott identity. Layer 5 is done, and Layer 4 is done except for one hypergeometric statement. Layer 6 has only its definition and the Hahn limit. Layers 1–3 each lack a few targets.

### Named results

- **The recoupling theorem**: the inner product of the two coupled bases of three spins is (−1)^{j₁+j₂+j₃+J}√((2j₁₂+1)(2j₂₃+1)) times the 6-j symbol, Edmonds (6.1.5) ([`recouplingCoefficient_eq_sixJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SixJ.html#TauCeti.SU2.recouplingCoefficient_eq_sixJ)). [6-j orthogonality](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SixJ.html#TauCeti.SU2.sum_sixJ_mul_sixJ) and [the Racah sum rule](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SumRule.html#TauCeti.SU2.sum_sixJ_racah) follow from it.
- **The Biedenharn–Elliott identity**: a product of two 6-j symbols is a signed, weighted sum of products of three, DLMF 34.5.16 ([`sixJ_mul_sixJ_biedenharnElliott`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/BiedenharnElliott.html#TauCeti.SU2.sixJ_mul_sixJ_biedenharnElliott)). It is derived from [the pentagon of recouplings of four spins](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/Pentagon.html#TauCeti.SU2.recouplingCoefficient_pentagon).
- **Clebsch–Gordan coefficients are Hahn polynomials**: as a function of one magnetic number, the coefficient is an explicit factor times Q_n(x; a, b, N), at natural parameters a and b ([`clebschGordan_eq_hahn`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Hahn.html#TauCeti.SU2.clebschGordan_eq_hahn)).
- **The Clebsch–Gordan series**: a product of two SU(2) matrix elements expands in single matrix elements, with two Clebsch–Gordan coefficients as weights, Edmonds (4.3.1) ([`matrixElement_mul_matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Series.html#TauCeti.SU2.matrixElement_mul_matrixElement)). Through it come [the integral of three matrix elements](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Series.html#TauCeti.SU2.integral_matrixElement_mul_mul) as a product of two 3-j symbols, and the linearization of products of Legendre polynomials.
- **The Clebsch–Gordan decomposition**: the tensor product of spins j₁ and j₂ is unitarily equivalent to the Hilbert direct sum of the admissible spins ([`coupledEquiv_intertwines`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Decomposition.html#TauCeti.SU2.coupledEquiv_intertwines)).

### Notable definitions and infrastructure

- **The coupled basis** ([`coupledBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Coupling.html#TauCeti.SU2.coupledBasis)): an orthonormal basis of the tensor product whose coordinates are the Clebsch–Gordan coefficients. Its intertwining property and uniqueness are proved. All of Layers 3 and 5 is computed in it.
- **The Hahn and Racah polynomials** ([`hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn/Basic.html#TauCeti.hahn), [`racahPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.racahPolynomial)): total functions of a real variable. The Hahn polynomials have [orthogonality](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn/Orthogonality.html#TauCeti.sum_hahn_mul_hahn) for real α, β and [dual orthogonality](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn/DualOrthogonality.html#TauCeti.sum_degree_hahn_mul_hahn) for α, β > −1, and they are [limits of Racah polynomials](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.tendsto_racahPolynomial_hahn).
- **The three-term recursion of the 6-j symbol in j₃** ([`sixJRecursion_sixJDivTriangle_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SixJ/Recursion.html#TauCeti.SU2.sixJRecursion_sixJDivTriangle_eq_zero)): the natural input for matching the 6-j symbol against the Racah recurrence.

### Roadmap coverage

- **Layer 5** is done: definitions, the recoupling theorem with its 3-j corollaries, all the symmetries including both Regge symmetries, and the orthogonality, Racah and Biedenharn–Elliott sum rules.
- **Layer 4** is done except for the hypergeometric form of `clebschGordan` (§4.1), which waits on the ₃F₂ form of §2.4.
- **Layer 1** is done except for §1.7's uniqueness by recursion, a prose target with no Lean name that the tree does not state as a theorem.
- **Layer 2** lacks §2.4's ₃F₂ form and the explicit values for j₃ = 1.
- **Layer 3** lacks the inverse series (§3.1), and both the product of two spherical harmonics and Gaunt's integral (§3.3).
- **Layer 6** has its definition, the reflection and the §6.3 limit. It lacks `sixJ_eq_racahPolynomial`, the ₄F₃ form and Racah orthogonality.

## The frontier

- **6-j symbols as Racah polynomials (§6.1)**: `sixJ_eq_racahPolynomial` is not in the tree. One route matches the 6-j recursion in j₃ against the Racah recurrence. The other brings Racah's sum to balanced form by Whipple's transformation.
- **Racah orthogonality (§6.2)**: this follows once §6.1 is in. At integral parameters it is the 6-j orthogonality that is already proved, and it extends from there by rational identity, the same method that gave Hahn orthogonality.
- **The hypergeometric forms**: the ₃F₂ form of the 3-j symbol (§2.4), the hypergeometric form of `clebschGordan` (§4.1) and the ₄F₃ form of the 6-j symbol (§6.1). A terminating series is available as [`List.terminatingSum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Terminating/Basic.html#List.terminatingSum). What remains is reindexing Racah's sums into it.
- **The rest of Layer 3**: the inverse Clebsch–Gordan series should follow from the series by orthogonality. Gaunt's integral needs the spherical harmonics as SU(2) matrix elements, from SpecialFunctionsSU2MatrixElements §6.1. The index shows no spherical harmonics in the SU(2) development.
- **Small closures**: the j₃ = 1 values of the 3-j symbol (DLMF 34.3.2–34.3.3) come directly from Racah's formula. Uniqueness by recursion (§1.7) still needs to be stated as a theorem.
