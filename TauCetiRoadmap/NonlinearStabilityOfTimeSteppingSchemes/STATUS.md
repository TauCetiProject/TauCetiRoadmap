<!--tauceti-status:v1 {"roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Checks only: the two-stage Gauss and Lobatto IIIC tableaux","state":"done"},{"id":"Layer 2","remaining":"Checks only: the Prothero–Robinson case λ = 9 and the stage-uniqueness constants α of 2.1 with the hμ = α counterexample","state":"done"},{"id":"Layer 3","remaining":"Checks only: the s-fold Euler and s-stage second-order equality cases, and the stability polynomial of the three-stage method","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"884d0c36e7760373cadb94c2ea004f85d1baaaeab6284efb43e23ec062ea7622","roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: NonlinearStabilityOfTimeSteppingSchemes

This file documents the status of the NonlinearStabilityOfTimeSteppingSchemes roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six of the roadmap's theorems are proved, so all four layers are done: algebraic stability of Runge–Kutta methods, stiff convergence of implicit Euler, strong stability preservation, and G-stability of one-leg methods. What remains is a handful of Checks, worked examples the README asks for that have not appeared.

### Named results

- **The Burrage–Butcher theorem**: for pairwise distinct nodes, AN-stability and BN-stability are each equivalent to algebraic stability. A tableau with a repeated node shows that the hypothesis is needed ([isANStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isANStable_iff_isAlgebraicallyStable), [isBNStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isBNStable_iff_isAlgebraicallyStable)).
- **B-convergence of the implicit Euler method**: on a one-sided Lipschitz field, the global error is bounded by products of the factors `(1 − h_k μ)⁻¹` and the local defects, independently of the stiffness ([implicitEuler_error_le_of_oneSidedLipschitz](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ImplicitEuler.html#TauCeti.implicitEuler_error_le_of_oneSidedLipschitz)).
- **The Shu–Osher theorem**: if forward Euler steps of size `τ` do not increase a convex function, then no stage of an explicit Shu–Osher method with coefficient `r ≥ 0` increases it for `0 ≤ h ≤ rτ` ([convex_le_of_isSSPWith](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ShuOsher.html#TauCeti.ShuOsherForm.convex_le_of_isSSPWith)).
- **The SSP coefficient barrier**: an `s`-stage method whose stability polynomial agrees with `exp` to order `p ≥ 1` has coefficient `r ≤ s + 1 − p`, with no sign assumed on `r` ([le_of_coeff_eq_inv_factorial](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ShuOsher.html#TauCeti.ShuOsherForm.le_of_coeff_eq_inv_factorial)).
- **G-stability implies A-stability**: a linear multistep method with at least one step that is G-stable for some `G` is A-stable. This is one direction of Dahlquist's equivalence ([isAStable_of_isGStableWith](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.LinearMultistepMethod.isAStable_of_isGStableWith)).

### Notable definitions and infrastructure

- **The Gram step** ([Matrix.sum_mul_real_inner_nonneg](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/QuadraticForm.html#Matrix.sum_mul_real_inner_nonneg)) carries a nonnegative real quadratic form over to families of vectors in a real inner product space. Layers 1, 2 and 4 all pass through it. Its strict form for positive definite matrices ([Matrix.PosDef.sum_mul_inner_pos](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/QuadraticBounds.html#Matrix.PosDef.sum_mul_inner_pos)) supplies the positivity that the A-stability argument needs.
- **Shu–Osher forms and their canonical stages** ([ShuOsherForm.stages](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ShuOsher.html#TauCeti.ShuOsherForm.stages)) make the stages a function of the field, the step and the starting value. Run on `F q = X q` over `ℝ[X]`, the same stages produce the stability polynomial, so one definition serves both the convexity theorem and the barrier.
- **The region of absolute stability** ([stabilityRegion](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/AStability.html#TauCeti.LinearMultistepMethod.stabilityRegion)) consists of the `μ` for which `α_k − μβ_k ≠ 0` and every root of `ρ − μσ` lies in the open unit disc. A-stability of a linear multistep method is stated through it.

### Roadmap coverage

All four layers are done as theorems. Layer 1 has [contractivity of algebraically stable methods](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.norm_sub_le_of_isAlgebraicallyStable) and the Burrage–Butcher theorem (1.1–1.3). Layer 2 has stage uniqueness and the implicit Euler error bound (2.1, 2.2). Layer 3 has the Shu–Osher theorem and the barrier (3.1, 3.2). Layer 4 has contractivity in the G-norm and G-stability implies A-stability (4.1, 4.2). Layer 4 has all of its Checks. The other layers each lack some:

- **Layer 1:** the two-stage Gauss and Lobatto IIIC tableaux.
- **Layer 2:** the Prothero–Robinson case `λ = 9`, and the 2.1 Checks, namely the constants `α` for implicit Euler, implicit midpoint, Radau IIA and Gauss, and the necessity of `hμ < α`.
- **Layer 3:** the `s`-fold Euler method, the `s`-stage second-order method, and the stability polynomial of the three-stage third-order method.

A search of the library finds none of these.

## The frontier

- **The Layer 3 equality checks**: the `s`-fold Euler method with `r = s` and order 1, and the `s`-stage second-order method with `r = s − 1`, both attaining `r = s + 1 − p`. Also the computation `R = 1 + X + X²/2 + X³/6` for the three-stage third-order method, whose coefficient `1` is already proved. Only the definitions of Layer 3 are needed.
- **The Layer 2 Checks**: the Prothero–Robinson case `λ = 9`, where the README expects the implicit Euler error bound to hold with equality. Also the worked constants `α` for stage uniqueness, `1` for implicit Euler, `2` for implicit midpoint, the two weightings of Radau IIA and `0` for two-stage Gauss, and the counterexample at `hμ = 1`.
- **The two-stage Gauss and Lobatto IIIC tableaux** (Layer 1): their algebraic-stability matrices and algebraic stability, alongside the implicit Euler, implicit midpoint and Radau IIA checks already present.
