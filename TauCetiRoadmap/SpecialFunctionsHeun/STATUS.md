<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHeun","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the converse of Fuchs' theorem, three-point rigidity (1.2), reduction of four-point Fuchsian equations to Heun's","state":"partial"},{"id":"Layer 2","remaining":"the 192 automorphisms (2.3), generation of all 24 homographies, the Weierstrass form","state":"partial"},{"id":"Layer 3","remaining":"sharp radius and coefficient ratio of Hl (3.1), expressions from all 24 homographies (3.3), the boundary circle, connection coefficients","state":"partial"},{"id":"Layer 4","remaining":"that a solution Frobenius at 0, 1 and a has the polynomial-type form (first half of 4.3)","state":"partial"},{"id":"Layer 5","remaining":"the equivalences and four classes of 5.1, Heun polynomials as Heun functions, the eigenvalues (5.2), continued fraction, series expansions","state":"partial"},{"id":"Layer 6","remaining":"Pochhammer-loop orthogonality and normalization (6.1), double orthogonality (6.2), loop integral equations, kernels (6.4)","state":"partial"},{"id":"Layer 7","remaining":"singular-point classification (7.1), convergence of the equation's coefficients (7.2), further confluences, the irregular point at infinity","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"ce401af3e143da3ba7120b57f0db157e29e4ac3d3712bd97768c562e026a4900","roadmap":"SpecialFunctionsHeun","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: SpecialFunctionsHeun

This file documents the status of the SpecialFunctionsHeun roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The reductions to the Gauss function (Layer 8) are done. The local Heun function, its polynomial cases, Fuchs' theorem, the normal forms, the confluence limit, and the orthogonality and integral equations of Heun functions on [0, 1] are proved. Layers 1–7 are all partial; none is untouched.

### Named results

- **The local Heun function**: for a ≠ 0 and γ ∉ {0, −1, −2, …}, the series given by DLMF's three-term recurrence solves Heun's equation on ‖z‖ < min(1, ‖a‖) away from 0 ([`heunLocal_isHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.heunLocal_isHeunSolutionOn)), and it is the unique one analytic at 0 with value 1.
- **Fuchs' theorem in partial fractions**: if the coefficients of w″ + f w′ + g w = 0 have poles of order at most 1 and 2 on a finite set A, and ∞ is at worst regular singular, then f and g are sums of principal parts over A ([`fuchsian_partial_fractions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/Fuchsian.html#TauCeti.fuchsian_partial_fractions)).
- **The Heun polynomial criterion**: Hl terminates exactly when α or β is −n and q is an eigenvalue of the tridiagonal matrix Mₙ ([`heunLocal_polynomial_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunLocal_polynomial_iff)). Under sign conditions they are real and simple ([`heunPolyMatrix_eigenvalues_real_of_one_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunPolyMatrix_eigenvalues_real_of_one_lt)).
- **Orthogonality of Heun functions on [0, 1]**: for ‖a‖ > 1, Re γ > 0 and Re δ > 0, the Heun functions of two distinct (0, 1)-eigenvalues are orthogonal for the weight t^{γ−1}(1 − t)^{δ−1}(a − t)^{ε−1} ([`heun_orthogonal_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Orthogonality.html#TauCeti.heun_orthogonal_Icc)).
- **The quadratic and cubic reductions to Gauss's function**: DLMF 31.7.2–31.7.4, for example Hl(2, αβ; α, β, γ, α + β − 2γ + 1; z) = F(α/2, β/2; γ; 1 − (1 − z)²) ([`heunLocal_two_eq_ordinaryHypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Hypergeometric.html#TauCeti.heunLocal_two_eq_ordinaryHypergeometric)).

### Notable definitions and infrastructure

- **(0, 1)-eigenvalues** ([`IsHeunEigenvalue01`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Function.html#TauCeti.IsHeunEigenvalue01)): q is one when Hl continues analytically to ‖z‖ < ‖a‖, that is, when Hl is also analytic at 1.
- **The Lagrange identity for Heun's operator** ([`hasDerivAt_ofReal_cpow_mul_one_sub_cpow_mul_const_sub_cpow_mul_wronskian`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Orthogonality.html#TauCeti.hasDerivAt_ofReal_cpow_mul_one_sub_cpow_mul_const_sub_cpow_mul_wronskian)): ρ(g Df − f Dg) is the derivative of p(g f′ − g′ f). Orthogonality and the integral equations of DLMF 31.10 ([`heun_integral_equation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/IntegralEquation.html#TauCeti.heun_integral_equation)) both follow from it.
- **Pulling back Gauss's equation along an entire map** ([`isHeunSolutionOn_ordinaryHypergeometric_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Hypergeometric.html#TauCeti.isHeunSolutionOn_ordinaryHypergeometric_comp)). Each reduction of Layer 8 then comes down to choosing a polynomial map.

### Roadmap coverage

- **Layer 8 is done.**
- **Layer 1 is partial.** 1.4, both normal forms, is done. 1.1 has Fuchs' theorem and the general Fuchs relation, but not the converse. 1.3 lacks the reduction of four-point Fuchsian equations to Heun's. 1.2, three-point rigidity, is untouched.
- **Layer 4 is partial.** 4.1 and 4.2 are done. 4.3 has the reduction of each of the eight classes to the polynomial problem ([`exists_isHeunSolutionOn_fHomotopicComp_eval_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.exists_isHeunSolutionOn_fHomotopicComp_eval_iff)) and the exponent at ∞. Still missing is the statement that a solution Frobenius at 0, 1 and a must take that form.
- **Layer 6 is partial.** 6.1 and 6.3 are done on segments, including the integral equation κ Hl = ∫ρ Hl K near 0, but not on Pochhammer loops, and the normalization θ_m is missing. 6.2 (double orthogonality) and 6.4 (kernels) are untouched.
- **Layer 5 is partial.** Only the definition of (0, 1)-eigenvalues and the continuation of the Heun function are in; the equivalences of 5.1 and all of 5.2–5.4 are not.
- **Layers 2, 3 and 7 are partial, as before.** Layer 2 lacks the 192 automorphisms and the Weierstrass form. Layer 3 lacks the sharp radius, the boundary circle and the connection coefficients. Layer 7 has the confluence limit but not the singularity classification or the irregular point.

## The frontier

- **Double orthogonality of Heun polynomials** (6.2): its ingredients, 4.1–4.2 and the Lagrange identity, are in; the two-variable argument remains.
- **The sharp radius and coefficient ratio** (rest of 3.1): the radius is 1 or at least ‖a‖, and cⱼ₊₁/cⱼ → 1 or 1/a. Only the bound min(1, ‖a‖) is proved ([`le_radius_heunLocalSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.le_radius_heunLocalSeries)). These need recurrence asymptotics from AsymptoticExpansions and gate 3.4, 3.5 and 5.1.
- **Heun functions beyond the definition** (5.1): the four classes for other pairs of singular points, and the fact that every Heun polynomial is a Heun function. The characterization by B(q) = 0 waits on 3.5.
- **Three-point rigidity and the converse of Fuchs' theorem** (1.1–1.2): the partial-fraction form is in place, and so is Riemann's equation with its Möbius invariance ([`riemannEquation_comp_moebius_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Papperitz.html#TauCeti.riemannEquation_comp_moebius_iff)). The equation's determination by its exponents remains.
- **The 192 automorphisms** (2.2–2.3, then 3.3): show that the proved homographies generate all 24, then compose with the group of order 8.
