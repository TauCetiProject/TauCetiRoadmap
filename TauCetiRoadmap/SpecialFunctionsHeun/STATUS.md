<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHeun","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fuchs' theorem in partial fractions, the general Fuchs relation, three-point rigidity, reduction of four-point equations, the normal form","state":"partial"},{"id":"Layer 2","remaining":"the 192 automorphisms (2.3), generation of all 24 homographies, the Weierstrass form","state":"partial"},{"id":"Layer 3","remaining":"sharp radius and coefficient ratio of Hl (3.1), expressions from all 24 homographies (3.3), the boundary circle, connection coefficients","state":"partial"},{"id":"Layer 4","remaining":"the eight classes (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"singular-point classification (7.1), convergence of the equation's coefficients (7.2), further confluences, the irregular point at infinity","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"ce401af3e143da3ba7120b57f0db157e29e4ac3d3712bd97768c562e026a4900","roadmap":"SpecialFunctionsHeun","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: SpecialFunctionsHeun

This file documents the status of the SpecialFunctionsHeun roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The reductions to the Gauss function (Layer 8) are done. The local Heun function `Hl`, its polynomial cases with real simple eigenvalues, and the confluence limit are proved. Layers 1, 2, 3, 4 and 7 are partial, and Heun functions and orthogonality (Layers 5 and 6) have not begun.

### Named results

- **The local Heun function**: for a ≠ 0 and γ ∉ {0, −1, −2, …}, the series given by DLMF's three-term recurrence solves Heun's equation on ‖z‖ < min(1, ‖a‖) away from 0 ([`heunLocal_isHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.heunLocal_isHeunSolutionOn)). It is the only solution there that is analytic at 0 with value 1 ([`heunLocal_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.heunLocal_unique)).
- **The Heun polynomial criterion**: `Hl` terminates exactly when α or β is −n and q is an eigenvalue of the tridiagonal matrix Mₙ ([`heunLocal_polynomial_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunLocal_polynomial_iff)).
- **Reality and simplicity of the polynomial eigenvalues**: for real a < 0 with γ, β > 0, or for real a > 1 with δ, β > 0, det(q − Mₙ) has n + 1 real simple roots and no others ([`heunPolyMatrix_eigenvalues_real_of_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunPolyMatrix_eigenvalues_real_of_neg), [`heunPolyMatrix_eigenvalues_real_of_one_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunPolyMatrix_eigenvalues_real_of_one_lt)).
- **The quadratic and cubic reductions to Gauss's function**: these are DLMF 31.7.2–31.7.4, for example Hl(2, αβ; α, β, γ, α + β − 2γ + 1; z) = F(α/2, β/2; γ; 1 − (1 − z)²) ([`heunLocal_two_eq_ordinaryHypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Hypergeometric.html#TauCeti.heunLocal_two_eq_ordinaryHypergeometric)). The cubic reductions are at a = 4 and a = e^{iπ/3}.
- **The confluence limit**: as ‖aₙ‖ → ∞ with scaled parameters, `Hl` tends locally uniformly on the unit disc to the local solution of the confluent Heun equation ([`tendstoLocallyUniformlyOn_heunLocal_confluent`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/ConfluenceLimit.html#TauCeti.tendstoLocallyUniformlyOn_heunLocal_confluent)).

### Notable definitions and infrastructure

- **Heun's equation as a predicate** ([`IsHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Basic.html#TauCeti.IsHeunSolutionOn)), with the fifth exponent ε fixed by the Fuchs relation.
- **Jacobi matrices and three-term recurrences.** A Hermitian Jacobi matrix with nonzero off-diagonal entries has simple eigenvalues ([`Matrix.IsHermitian.eigenvalues₀_strictAnti_of_jacobiMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Jacobi.html#Matrix.IsHermitian.eigenvalues₀_strictAnti_of_jacobiMatrix)), and the zeros of the recurrence polynomials are real and simple. Together with the matrix Mₙ ([`heunPolyMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunPolyMatrix)), this carries the polynomial eigenvalue problem.
- **Pulling back Gauss's equation along an entire map** ([`isHeunSolutionOn_ordinaryHypergeometric_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Hypergeometric.html#TauCeti.isHeunSolutionOn_ordinaryHypergeometric_comp)). Each reduction then comes down to choosing a polynomial map.

### Roadmap coverage

- **Layer 8 is done.** The degenerate cases a = 1 and ε = 0 (8.1) and all three reductions of 8.2, with their extensions, are proved.
- **Layer 4 is partial.** 4.1 and 4.2 are done. 4.3, the eight classes, is untouched.
- **Layer 3 is partial.** 3.1 is done except the sharp radius (1 or at least ‖a‖) and the coefficient-ratio limit. 3.2 is done. 3.3 has its two named identities, under z ↦ z/a and z ↦ z/(z − 1), but not the expressions from all 24 homographies. 3.4 (the boundary circle) and 3.5 (connection coefficients) are untouched.
- **Layer 7 is partial.** The confluent local solution and the confluence limit of 7.2 are in. Still missing are 7.2's statement that the equation's coefficients converge, the singularity classification of 7.1, and all of 7.3 and 7.4.
- **Layer 2 is partial.** 2.1 is done, including the group of order 8. 2.2 has its generating homographies but not the statement that they generate all 24. 2.3, the 192 automorphisms, is untouched. 2.4 has the trigonometric, Jacobi and Lamé forms but not the Weierstrass form.
- **Layer 1 is partial.** Only the accessory-parameter identity and the Heun-specific Fuchs relation are proved. Fuchs' theorem, the general Fuchs relation, three-point rigidity, the four-point reduction and the normal form are missing.
- **Layers 5 and 6 are untouched.**

## The frontier

- **The eight classes** (4.3): Frobenius solutions at 0, 1 and a of the form z^{σ₁}(z − 1)^{σ₂}(z − a)^{σ₃}p(z), carried to the polynomial problem of 4.1 by the F-homotopic maps. Both ingredients exist.
- **The sharp radius and coefficient ratio** (rest of 3.1): the radius is 1 or at least ‖a‖, and cⱼ₊₁/cⱼ tends to 1 or 1/a. They need recurrence asymptotics from AsymptoticExpansions and gate Layer 5 and 3.4.
- **The remaining equivalent expressions and the 192 automorphisms** (3.3, 2.2, 2.3): first show that the homographies already proved generate all 24, then write down the class of `Hl`.
- **The confluent equations' singular points** (7.1, then 7.4): exponents and ranks at 0, 1 and ∞ for the four confluent equations, and the asymptotic solutions at the irregular point. Formal solutions at a rank-one irregular singularity already exist in Tau Ceti ([`rankOneOperator_mk_rankOneCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/FormalSolution.html#TauCeti.rankOneOperator_mk_rankOneCoeff)).
- **Three-point rigidity** (1.2): its supplier, Riemann's equation with its Möbius invariance, is in the tree ([`riemannEquation_comp_moebius_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Papperitz.html#TauCeti.riemannEquation_comp_moebius_iff)). What remains is the general Fuchsian equation of 1.1 and its determination by exponents.
