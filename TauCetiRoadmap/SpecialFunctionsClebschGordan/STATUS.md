<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsClebschGordan","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the unitary decomposition of the tensor product (§1.3); uniqueness by recursion (§1.7) as a stated theorem","state":"partial"},{"id":"Layer 2","remaining":"the ₃F₂ form and the explicit values for j₃ = 1 (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"the inverse Clebsch–Gordan series (§3.1); the product of spherical harmonics and Gaunt's integral (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"clebschGordan_eq_hahn, the hypergeometric form of the coefficient, Hahn dual orthogonality","state":"partial"},{"id":"Layer 5","remaining":"the Regge symmetries of the 6-j symbol and the Biedenharn–Elliott identity","state":"partial"},{"id":"Layer 6","remaining":"sixJ_eq_racahPolynomial, the ₄F₃ form of the 6-j symbol, Racah orthogonality","state":"partial"}],"readme_sha":"c915514d68447cba26630907b75bf1b567ceef47d16c7412ccf647c8abc380f2","roadmap":"SpecialFunctionsClebschGordan","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: SpecialFunctionsClebschGordan

This file documents the status of the SpecialFunctionsClebschGordan roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core coupling theory is proved: Clebsch–Gordan coefficients, the coupled basis and its intertwining property, the 3-j symbol, the recoupling theorem, the Clebsch–Gordan series with the integral of three matrix elements, and 6-j orthogonality with the Racah sum rule. Every layer is partial. What remains is mainly the identification of the coupling coefficients with Hahn and Racah polynomials, the Biedenharn–Elliott identity, the hypergeometric forms, and a few statements in Layers 1 and 3.

### Named results

- **The recoupling theorem** — the inner product of the two coupled bases of three spins is (−1)^{j₁+j₂+j₃+J}√((2j₁₂+1)(2j₂₃+1)) times the 6-j symbol, Edmonds (6.1.5) ([`recouplingCoefficient_eq_sixJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SixJ.html#TauCeti.SU2.recouplingCoefficient_eq_sixJ)). Its consequences include [6-j orthogonality](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SixJ.html#TauCeti.SU2.sum_sixJ_mul_sixJ) and [the Racah sum rule](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SumRule.html#TauCeti.SU2.sum_sixJ_racah) (DLMF 34.5.14–34.5.15).
- **The Clebsch–Gordan series** — a product of two SU(2) matrix elements expands in single matrix elements with two Clebsch–Gordan coefficients as weights, Edmonds (4.3.1) ([`matrixElement_mul_matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Series.html#TauCeti.SU2.matrixElement_mul_matrixElement)). The same holds for characters, and it gives the linearization of products of Legendre polynomials ([`jacobi_mul_jacobi`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Series.html#TauCeti.SU2.jacobi_mul_jacobi)).
- **The integral of three matrix elements** — over Haar measure it equals a product of two 3-j symbols, Edmonds (4.6.2) ([`integral_matrixElement_mul_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Series.html#TauCeti.SU2.integral_matrixElement_mul_mul)). The Legendre version is ∫P_{l₁}P_{l₂}P_{l₃} = 2(l₁ l₂ l₃; 0 0 0)².
- **The intertwining property of the coupled basis** — the coupled vectors transform under SU(2) as the standard basis of spin j, and they are the only such family with this normalization and phase ([`tprod_coupledVector`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Intertwining.html#TauCeti.SU2.tprod_coupledVector), [`eq_coupledVector_of_tprod`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Intertwining.html#TauCeti.SU2.eq_coupledVector_of_tprod)).
- **Orthogonality of the Hahn polynomials** — proved for all real α, β with nonvanishing Pochhammer denominators, together with the explicit norm ([`sum_hahn_mul_hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn/Orthogonality.html#TauCeti.sum_hahn_mul_hahn)).

### Notable definitions and infrastructure

- **The coupled basis** ([`coupledBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Coupling.html#TauCeti.SU2.coupledBasis)) — an orthonormal basis of the tensor product of two unitary models, with the Clebsch–Gordan coefficients as its coordinates. All of Layer 3 is computed in it.
- **The three-term recursion of the 6-j symbol in j₃** ([`sixJRecursion_sixJDivTriangle_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SixJ/Recursion.html#TauCeti.SU2.sixJRecursion_sixJDivTriangle_eq_zero)) — the natural input for matching the 6-j symbol against the recurrence of the Racah polynomial.
- **The Hahn and Racah polynomials** ([`hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn/Basic.html#TauCeti.hahn), [`racahPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.racahPolynomial)) — total functions of a real variable, defined as terminating hypergeometric sums, with [the Hahn limit of the Racah polynomials](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.tendsto_racahPolynomial_hahn) (§6.3).

### Roadmap coverage

- **Layers 1 and 2** are done except for a few targets. Layer 1 lacks the unitary decomposition of the tensor product (§1.3) and uniqueness by recursion (§1.7) as a stated theorem. Layer 2 lacks §2.4's ₃F₂ form and the explicit values for j₃ = 1.
- **Layer 3** is done except for the inverse series of §3.1 and the spherical-harmonic product and Gaunt's integral of §3.3.
- **Layer 5** is done except for the Regge symmetries of the 6-j symbol and the Biedenharn–Elliott identity.
- **Layer 4** has Hahn orthogonality, the norm and the reflection. It lacks `clebschGordan_eq_hahn`, the hypergeometric form of the coefficient, and dual orthogonality.
- **Layer 6** has only its definition and the §6.3 limit. It lacks `sixJ_eq_racahPolynomial`, the ₄F₃ form, and Racah orthogonality.

## The frontier

- **The Biedenharn–Elliott identity (§5.4)** — the last 6-j sum rule. It needs coupled bases and recoupling coefficients for four spins, which the SU(2) development does not yet have. A pentagon identity exists for the quantum group's F-matrix ([`UqSl2.sixJ_pentagon`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/ClebschGordan/Pentagon.html#TauCeti.UqSl2.sixJ_pentagon)), but it is a different object.
- **Coefficients as Hahn and Racah polynomials (§§4.1, 6.1)** — `clebschGordan_eq_hahn` and `sixJ_eq_racahPolynomial` are not in the tree. Matching recurrences is the route available on the Racah side, through the 6-j recursion in j₃. Racah orthogonality would then follow from 6-j orthogonality, which is now proved.
- **The rest of Layer 3** — the inverse Clebsch–Gordan series should follow from the series by orthogonality. Gaunt's integral needs the spherical harmonics of SpecialFunctionsSU2MatrixElements as matrix elements.
- **The decomposition of the tensor product (§1.3)** — the unitary map e_{j,m} ↦ w_{j,m} onto the orthogonal sum of spin-j models. Its ingredients are proved, so what remains is assembly.
- **Remaining symmetries and hypergeometric forms** — the 6-j Regge symmetries (DLMF 34.5.9–34.5.10), Hahn dual orthogonality, the ₃F₂ form of the 3-j symbol, the ₄F₃ form of the 6-j symbol and the j₃ = 1 values. The hypergeometric forms need the terminating series of SpecialFunctionsGeneralizedHypergeometric.
