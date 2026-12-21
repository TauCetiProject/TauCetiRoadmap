<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsClebschGordan","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the unitary decomposition of the tensor product (§1.3); uniqueness by recursion (§1.7) as a stated theorem","state":"partial"},{"id":"Layer 2","remaining":"the ₃F₂ form and the explicit values for j₃ = 1 (§2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"clebschGordan_eq_hahn, hypergeometric form of the coefficient, Hahn orthogonality, dual orthogonality, reflection","state":"partial"},{"id":"Layer 5","remaining":"Regge symmetries of the 6-j symbol, 6-j orthogonality, the Racah sum rule, the Biedenharn–Elliott identity","state":"partial"},{"id":"Layer 6","remaining":"sixJ_eq_racahPolynomial, the ₄F₃ form of the 6-j symbol, Racah orthogonality","state":"partial"}],"readme_sha":"c915514d68447cba26630907b75bf1b567ceef47d16c7412ccf647c8abc380f2","roadmap":"SpecialFunctionsClebschGordan","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: SpecialFunctionsClebschGordan

This file documents the status of the SpecialFunctionsClebschGordan roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Clebsch–Gordan coefficients, the coupled basis with its intertwining property, the 3-j symbol and the recoupling theorem for the 6-j symbol are all proved. Each of Layers 1, 2, 4, 5 and 6 still has open targets. The largest are the 6-j sum rules and the identification of the coefficients with Hahn and Racah polynomials. Layer 3, on products of matrix elements, has not begun.

### Named results

- **The recoupling theorem** — the inner product of the two coupled bases of three spins is (−1)^{j₁+j₂+j₃+J}√((2j₁₂+1)(2j₂₃+1)) times the 6-j symbol, Edmonds (6.1.5) ([`recouplingCoefficient_eq_sixJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/SixJ.html#TauCeti.SU2.recouplingCoefficient_eq_sixJ)). It gives the four-3-j formula of DLMF 34.4.1 ([`sixJ_eq_sum_threeJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/ThreeJ.html#TauCeti.SU2.sixJ_eq_sum_threeJ)) and the 3-j-times-6-j identity of DLMF 34.5.23 ([`threeJ_mul_sixJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recoupling/ThreeJ.html#TauCeti.SU2.threeJ_mul_sixJ)).
- **The intertwining property of the coupled basis** — the coupled vectors transform under SU(2) as the standard basis of spin j ([`tprod_coupledVector`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Intertwining.html#TauCeti.SU2.tprod_coupledVector)). Any such family with a unit top vector and the Condon–Shortley phase is the coupled basis ([`eq_coupledVector_of_tprod`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Intertwining.html#TauCeti.SU2.eq_coupledVector_of_tprod)).
- **Orthogonality of the Clebsch–Gordan coefficients** — the coupling matrix is orthogonal, summed over product indices ([`sum_clebschGordan_mul_clebschGordan`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Orthogonality.html#TauCeti.SU2.sum_clebschGordan_mul_clebschGordan)) and over coupled states. The 3-j symbols inherit it ([`sum_threeJ_mul_threeJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Basic.html#TauCeti.SU2.sum_threeJ_mul_threeJ)).
- **Racah's single sum for the 3-j symbol** — DLMF 34.2.4 ([`threeJ_eq_racahSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Basic.html#TauCeti.SU2.threeJ_eq_racahSum)). Its consequences include both Regge symmetries ([`threeJ_regge_transpose`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Regge.html#TauCeti.SU2.threeJ_regge_transpose)) and the closed form of (l₁ l₂ l₃; 0 0 0), obtained through Dixon's identity ([`threeJ_zero_zero_zero_of_even`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Zero.html#TauCeti.SU2.threeJ_zero_zero_zero_of_even)).
- **Hahn polynomials as limits of Racah polynomials** — DLMF 18.26.10, for all real α, β and x ([`tendsto_racahPolynomial_hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.tendsto_racahPolynomial_hahn)).

### Notable definitions and infrastructure

- **The coupled basis** ([`coupledBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Coupling.html#TauCeti.SU2.coupledBasis)) — an orthonormal basis of the tensor product of two unitary models, with the Clebsch–Gordan coefficients as its coordinates. Together with the intertwining property, it is what Layer 3 expands simple tensors in.
- **The three-term recursion of the 6-j symbol in j₃** ([`sixJRecursion_sixJDivTriangle_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SixJ/Recursion.html#TauCeti.SU2.sixJRecursion_sixJDivTriangle_eq_zero)) — the Schulten–Gordon recursion, with the triangle coefficients that depend on j₃ divided out. It is the natural input for matching the 6-j symbol against the Racah polynomial's recurrence.
- **The Hahn and Racah polynomials** ([`hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn.html#TauCeti.hahn), [`racahPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.racahPolynomial)) — total functions of a real variable, given by terminating hypergeometric sums.

### Roadmap coverage

- **Layer 1** is done except for two targets. The unitary decomposition of the tensor product (§1.3) is not stated. Uniqueness by recursion (§1.7) is not stated either, although ladder lemmas proving its top-weight step are in place.
- **Layer 2** is done except for §2.4's ₃F₂ form and its explicit values for j₃ = 1. §2.1, including the Regge symmetries, is complete.
- **Layer 5** has its definitions, the recoupling theorem with both corollaries, the column and row symmetries and the vanishing-entry value. Still missing are the Regge symmetries of the 6-j symbol, 6-j orthogonality, the Racah sum rule and the Biedenharn–Elliott identity.
- **Layers 4 and 6** have their polynomials, and Layer 6 has the §6.3 limit. Missing are the identifications with the Clebsch–Gordan and 6-j symbols, the hypergeometric forms, Hahn orthogonality and dual orthogonality, Hahn reflection, and Racah orthogonality.
- **Layer 3** is untouched.

## The frontier

- **The decomposition of the tensor product (§1.3)** — the unitary map e_{j,m} ↦ w_{j,m} onto the orthogonal sum of spin-j models. Intertwining, orthonormality and completeness are all proved, so what remains is assembly through the unitary tensor product of continuous representations.
- **Products of matrix elements (Layer 3)** — the Clebsch–Gordan series, the integral of three matrix elements and the Legendre linearization. This layer was waiting on the intertwining property, which is now proved.
- **The 6-j sum rules (§5.4)** — orthogonality should follow from the recoupling theorem and the orthonormality of both coupled bases of three spins. The Racah sum rule compares two recouplings. Biedenharn–Elliott needs the pentagon of recouplings of four spins.
- **Coefficients as Hahn and Racah polynomials (§§4.1, 6.1)** — `clebschGordan_eq_hahn` and `sixJ_eq_racahPolynomial`. The 6-j recursion in j₃ makes the recurrence-matching route available on the Racah side. Hahn and Racah orthogonality then follow from §1.4 and §5.4.
- **The remaining symmetries and forms** — the Regge symmetries of the 6-j symbol (DLMF 34.5.9–34.5.10), the ₃F₂ form of the 3-j symbol and the j₃ = 1 values. Each is a substitution in Racah's formulas. The ₃F₂ form also needs the terminating series of SpecialFunctionsGeneralizedHypergeometric.
