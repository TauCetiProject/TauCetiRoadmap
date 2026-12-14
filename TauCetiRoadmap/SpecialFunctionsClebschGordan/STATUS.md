<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsClebschGordan","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 intertwining property, unitary decomposition, uniqueness of the coupled basis; §1.7 uniqueness by recursion","state":"partial"},{"id":"Layer 2","remaining":"Regge symmetries (§2.1); the ₃F₂ form and the explicit values for j₃ = 1 (§2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"clebschGordan_eq_hahn, hypergeometric form of the coefficient, Hahn orthogonality, dual orthogonality, reflection","state":"partial"},{"id":"Layer 5","remaining":"recoupling theorem and its corollaries (§5.2), Regge symmetries, 6-j orthogonality, Racah sum rule, Biedenharn–Elliott identity","state":"partial"},{"id":"Layer 6","remaining":"sixJ_eq_racahPolynomial, the ₄F₃ form of the 6-j symbol, Racah orthogonality","state":"partial"}],"readme_sha":"c915514d68447cba26630907b75bf1b567ceef47d16c7412ccf647c8abc380f2","roadmap":"SpecialFunctionsClebschGordan","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: SpecialFunctionsClebschGordan

This file documents the status of the SpecialFunctionsClebschGordan roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The coefficient side of Layer 1 is done and the 3-j symbol of Layer 2 is largely done. The 6-j symbol, the Hahn polynomials and the Racah polynomials are defined, and the Racah-to-Hahn limit is proved. What is missing throughout is the representation theory: the intertwining property of the coupled basis, the recoupling theorem, and everything in Layer 3 on products of matrix elements.

### Named results

- **Orthogonality of the Clebsch–Gordan coefficients** — the coupling matrix is orthogonal: the coefficients are orthonormal summed over product indices ([`sum_clebschGordan_mul_clebschGordan`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Orthogonality.html#TauCeti.SU2.sum_clebschGordan_mul_clebschGordan)) and summed over all admissible coupled states ([`sum_clebschGordan_mul_clebschGordan_right`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Orthogonality.html#TauCeti.SU2.sum_clebschGordan_mul_clebschGordan_right)).
- **Agreement with DLMF Chapter 34** — the Clebsch–Gordan coefficient is a signed multiple √(2j+1) of the 3-j symbol, as in DLMF 34.1.1 ([`clebschGordan_eq_threeJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Basic.html#TauCeti.SU2.clebschGordan_eq_threeJ)), and the 3-j symbol is Racah's single sum of DLMF 34.2.4 ([`threeJ_eq_racahSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Basic.html#TauCeti.SU2.threeJ_eq_racahSum)).
- **Orthogonality of the 3-j symbols** — Edmonds (3.7.7)–(3.7.8), with the weight 2j₃ + 1 ([`sum_threeJ_mul_threeJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Basic.html#TauCeti.SU2.sum_threeJ_mul_threeJ), [`sum_threeJ_mul_threeJ_right`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Basic.html#TauCeti.SU2.sum_threeJ_mul_threeJ_right)).
- **The 3-j symbol with vanishing magnetic numbers** — (l₁ l₂ l₃; 0 0 0) vanishes for an odd sum and has Edmonds's closed factorial form for an even sum, obtained by evaluating Racah's sum with Dixon's identity ([`threeJ_zero_zero_zero_of_even`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/ThreeJ/Zero.html#TauCeti.SU2.threeJ_zero_zero_zero_of_even)).
- **Hahn polynomials as limits of Racah polynomials** — R_n(λ(x); α, β, −N−1, δ) → Q_n(x; α, β, N) as δ → ∞, for all real α, β and x, which is DLMF 18.26.10 and all of §6.3 ([`tendsto_racahPolynomial_hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.tendsto_racahPolynomial_hahn)).

### Notable definitions and infrastructure

- **The coupled basis** ([`coupledBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Coupling.html#TauCeti.SU2.coupledBasis)) — the coupled vectors form an orthonormal basis of the tensor product of two unitary models, with the Clebsch–Gordan coefficients as coordinates. The intertwining property, and through it Layer 3, will attach to it.
- **The 6-j symbol and the recoupling coefficient** ([`sixJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SixJ.html#TauCeti.SU2.sixJ), [`recouplingCoefficient`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SixJ.html#TauCeti.SU2.recouplingCoefficient)) — Racah's formula on one side and the inner product of the two coupled bases of three spins on the other. The recoupling theorem will equate them.
- **The Hahn and Racah polynomials** ([`hahn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hahn.html#TauCeti.hahn), [`racahPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Racah.html#TauCeti.racahPolynomial)) — total functions of a real variable given by terminating hypergeometric sums, with their values at degree zero and one and at the origin, and the reflection of the Racah polynomial that makes it a function of λ(y).

### Roadmap coverage

- **Layer 1** is partial. §§1.1, 1.2 and 1.4–1.6 are done, as are both recursions of §1.7. In §1.3 the coupled vector, orthonormality, completeness and the Condon–Shortley phase are done. The intertwining property, the unitary decomposition of the tensor product, uniqueness of the coupled basis, and uniqueness by recursion remain.
- **Layer 2** is partial. §§2.2 and 2.3 are done. §2.1 is done except for the Regge symmetries. §2.4 has both recursions, DLMF 34.3.13–34.3.14, but not the ₃F₂ form or the explicit values for j₃ = 1.
- **Layers 4, 5 and 6** are partial at the level of definitions. Layer 4 has `hahn` only: identification with the Clebsch–Gordan coefficients, orthogonality, dual orthogonality and reflection remain. Layer 5 has §5.1, the column and row symmetries of §5.3 (not Regge), and the vanishing-entry value of §5.4. The recoupling theorem and the sum rules remain. Layer 6 has the definition and the §6.3 limit. The identification with the 6-j symbol, the ₄F₃ form and orthogonality remain.
- **Layer 3** is untouched.

## The frontier

- **The rest of Layer 2** — the Regge symmetries, the ₃F₂ form and the j₃ = 1 values. Each is a substitution in Racah's single-sum form, which is now proved. The ₃F₂ form also needs the terminating series of SpecialFunctionsGeneralizedHypergeometric.
- **The intertwining property (§1.3)** — that the coupled vectors transform under SU(2) as the standard basis of spin j. It needs the raising and lowering operators of SpecialFunctionsSU2MatrixElements and Tau Ceti's tensor product of continuous representations. It unlocks the unitary decomposition, uniqueness of the coupled basis and all of Layer 3.
- **The recoupling theorem (§5.2)** — that the recoupling coefficient is (−1)^{j₁+j₂+j₃+J}√((2j₁₂+1)(2j₂₃+1)) times the 6-j symbol. After it come the four-3-j formula, the 3-j-times-6-j identity, and then orthogonality, the Racah sum rule and Biedenharn–Elliott. The roadmap's route to independence of M goes through the intertwining property.
- **Coefficients as Hahn and Racah polynomials (§§4.1, 6.1)** — `clebschGordan_eq_hahn` and `sixJ_eq_racahPolynomial`, via the Sheppard and Whipple transformations or by matching three-term recurrences. Orthogonality of both families then follows by polynomial identity from §1.4 and §5.4.
- **Products of matrix elements (Layer 3)** — the Clebsch–Gordan series, the integral of three matrix elements and the Legendre formulas. These wait on the intertwining property.
