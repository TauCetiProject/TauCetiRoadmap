<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHeun","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the converse of Fuchs' theorem (link to solutions), reduction of four-point Fuchsian equations to Heun's (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the 192 automorphisms (2.3), generation of all 24 homographies, the Weierstrass form","state":"partial"},{"id":"Layer 3","remaining":"expressions from the remaining homographies (3.3), the boundary circle (3.4), connection coefficients (3.5)","state":"partial"},{"id":"Layer 4","remaining":"that a solution Frobenius at 0, 1 and a has the polynomial-type form (first half of 4.3)","state":"partial"},{"id":"Layer 5","remaining":"the equivalences and four classes of 5.1, Heun polynomials as Heun functions, the eigenvalues (5.2), continued fraction, series expansions","state":"partial"},{"id":"Layer 6","remaining":"Pochhammer-loop versions of 6.1–6.3, the normalization θ_m, kernels (6.4)","state":"partial"},{"id":"Layer 7","remaining":"singular-point classification (7.1), convergence of the equation's coefficients (7.2), further confluences, the irregular point at infinity","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"ce401af3e143da3ba7120b57f0db157e29e4ac3d3712bd97768c562e026a4900","roadmap":"SpecialFunctionsHeun","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SpecialFunctionsHeun

This file documents the status of the SpecialFunctionsHeun roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 8, the reductions to Gauss's function, is done. So are the local solution at 0, three-point rigidity, the Heun polynomial theory of 4.1–4.2, and both single and double orthogonality on real segments. Layers 1–7 are all partial; none is untouched.

### Named results

- **The local Heun function and its radius**: for a ≠ 0 and γ ∉ {0, −1, −2, …}, the series given by DLMF's three-term recurrence solves Heun's equation on ‖z‖ < min(1, ‖a‖) away from 0 ([`heunLocal_isHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.heunLocal_isHeunSolutionOn)). Its radius is 1 or at least ‖a‖ ([`radius_heunLocalSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/CoefficientRatio.html#TauCeti.radius_heunLocalSeries)).
- **Fuchs' theorem in partial fractions**: if the coefficients of w″ + f w′ + g w = 0 have poles of order at most 1 and 2 on a finite set A, and ∞ is at worst regular singular, then f and g are sums of principal parts over A ([`fuchsian_partial_fractions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/Fuchsian.html#TauCeti.fuchsian_partial_fractions)).
- **Three-point rigidity**: a Fuchsian equation with three singular points is determined by its exponents and is Riemann's equation ([`Ne.fuchsian_three_points_iff_riemannEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/Fuchsian/Exponents.html#Ne.fuchsian_three_points_iff_riemannEquation)). Its solutions therefore reduce to the hypergeometric equation in a Möbius variable ([`fuchsian_iff_hypergeometricEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/Fuchsian/ThreePoints.html#TauCeti.fuchsian_iff_hypergeometricEquation)).
- **The Heun polynomial criterion**: Hl terminates exactly when α or β is −n and q is an eigenvalue of the tridiagonal matrix Mₙ ([`heunLocal_polynomial_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunLocal_polynomial_iff)). Under the roadmap's sign conditions the eigenvalues are real and simple.
- **Double orthogonality of Heun polynomials**: for distinct pairs (n, q), the products w(s)w(t) are orthogonal on (0, 1) × (1, a) for the weight (t − s)ρ(s)ρ(t) ([`heunPoly_double_orthogonal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/DoubleOrthogonality.html#TauCeti.heunPoly_double_orthogonal)).

### Notable definitions and infrastructure

- **The Poincaré–Perron theorem** for second-order recurrences ([`tendsto_succ_div_of_recurrence`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/DifferenceEquation/PoincarePerron.html#TauCeti.tendsto_succ_div_of_recurrence)). It gives the coefficient ratio of Hl, which tends to 1 or 1/a, and hence the sharp radius.
- **The Lagrange identity for Heun's operator** ([`hasDerivAt_ofReal_cpow_mul_one_sub_cpow_mul_const_sub_cpow_mul_wronskian`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Orthogonality.html#TauCeti.hasDerivAt_ofReal_cpow_mul_one_sub_cpow_mul_const_sub_cpow_mul_wronskian)). Orthogonality, double orthogonality and the integral equations of DLMF 31.10 all follow from it through Green's identities on [0, 1] and between 1 and a.
- **Pulling back Gauss's equation along an entire map** ([`isHeunSolutionOn_ordinaryHypergeometric_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Hypergeometric.html#TauCeti.isHeunSolutionOn_ordinaryHypergeometric_comp)). Each reduction of Layer 8 comes down to choosing a polynomial map.

### Roadmap coverage

- **Layer 8 is done**, including the quadratic and cubic reductions ([`heunLocal_two_eq_ordinaryHypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Hypergeometric.html#TauCeti.heunLocal_two_eq_ordinaryHypergeometric)).
- **Layer 1 is partial.** 1.2 and 1.4 are done. 1.1 lacks the converse of Fuchs' theorem, the link from the partial-fraction form to solutions. 1.3 lacks the reduction of four-point Fuchsian equations to Heun's.
- **Layer 3 is partial.** 3.1 and 3.2 are done. 3.3 has only the expressions under z ↦ z/a and z ↦ z/(z − 1). The boundary circle (3.4) and the connection coefficients (3.5) are untouched.
- **Layer 6 is partial.** On real segments, orthogonality (6.1), double orthogonality (6.2) and the integral equations (6.3) are proved ([`heun_orthogonal_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Orthogonality.html#TauCeti.heun_orthogonal_Icc)). The Pochhammer-loop versions, the normalization θ_m and the kernels of 6.4 are missing.
- **Layers 2, 4, 5 and 7 are partial, as before.** Layer 2 lacks the 192 automorphisms and the Weierstrass form. Layer 4 lacks the statement that a solution Frobenius at 0, 1 and a has polynomial type (first half of 4.3). Layer 5 has only the definition of (0, 1)-eigenvalues and the continuation of the Heun function. Layer 7 has the confluent local solution and the confluence limit, but not the singularity classification, the convergence of coefficients, the further confluences or the irregular point.

## The frontier

- **Connection coefficients and the boundary circle** (3.5, 3.4): 3.1 was the prerequisite and is now complete. What remains is to write Hl = A(q)f₁ + B(q)f₂ on (0, 1) and characterize (0, 1)-eigenvalues by B(q) = 0. Both need AsymptoticExpansions (§10.2 and §13.6).
- **Heun functions beyond the definition** (5.1): the four classes for other pairs of singular points, and the fact that every Heun polynomial is a Heun function. That terminating Hl is entire ([`differentiable_heunLocal_of_eval_charpoly_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.differentiable_heunLocal_of_eval_charpoly_eq_zero)) is in, but the statement itself is not. The equivalences wait on 3.5.
- **The converse of Fuchs' theorem and the four-point reduction** (1.1, 1.3): the partial-fraction data and the exponents at each point are in place. The converse still has to be connected to solutions through AsymptoticExpansions §10.3.
- **Pochhammer-loop forms of Layer 6**: orthogonality, double orthogonality and the integral equations for complex parameters, together with the normalization θ_m and the kernels of 6.4.
- **The 192 automorphisms** (2.2–2.3, then 3.3): show that the proved homographies generate all 24, then compose with the group of order 8.
