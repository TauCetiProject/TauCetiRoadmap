<!--tauceti-status:v1 {"roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Checks only: the Prothero–Robinson case λ = 9","state":"done"},{"id":"Layer 3","remaining":"Checks only: the stability polynomial of the three-stage third-order method, and Heun's method examples, absent from the current index","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"884d0c36e7760373cadb94c2ea004f85d1baaaeab6284efb43e23ec062ea7622","roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: NonlinearStabilityOfTimeSteppingSchemes

This file documents the status of the NonlinearStabilityOfTimeSteppingSchemes roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six of the roadmap's theorems are proved, so all four layers are done. They are algebraic stability of Runge–Kutta methods, stiff convergence of implicit Euler, strong stability preservation, and G-stability of one-leg methods. Nearly every worked Check from the README is now in the library too. The exceptions are one Prothero–Robinson computation and one stability polynomial.

### Named results

- **The Burrage–Butcher theorem**: for pairwise distinct nodes, AN-stability and BN-stability are each equivalent to algebraic stability. A tableau with a repeated node shows that the hypothesis is needed ([isANStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isANStable_iff_isAlgebraicallyStable), [isBNStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isBNStable_iff_isAlgebraicallyStable)).
- **B-convergence of the implicit Euler method**: on a one-sided Lipschitz field, the global error is bounded by products of the factors `(1 − h_k μ)⁻¹` and the local defects, independently of the stiffness ([implicitEuler_error_le_of_oneSidedLipschitz](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Implicit/Euler.html#TauCeti.implicitEuler_error_le_of_oneSidedLipschitz)).
- **The Shu–Osher theorem**: suppose forward Euler steps of size `τ` do not increase a convex function. Then no stage of an explicit Shu–Osher method with coefficient `r ≥ 0` increases it for `0 ≤ h ≤ rτ` ([convex_le_of_isSSPWith](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ShuOsher.html#TauCeti.ShuOsherForm.convex_le_of_isSSPWith)).
- **The SSP coefficient barrier**: an `s`-stage method whose stability polynomial agrees with `exp` to order `p ≥ 1` has coefficient `r ≤ s + 1 − p` ([le_of_coeff_eq_inv_factorial](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ShuOsher.html#TauCeti.ShuOsherForm.le_of_coeff_eq_inv_factorial)). It is sharp for `p = 1` and `p = 2`: `s` Euler substeps attain [`r = s`](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/ODE/RungeKutta/ShuOsher/Sharpness.html#TauCeti.Examples.ShuOsherForm.le_of_eulerSubsteps_isSSPWith), and an `s`-stage second-order method attains `r = s − 1`.
- **G-stability implies A-stability**: a linear multistep method with at least one step that is G-stable for some `G` is A-stable. This is one direction of Dahlquist's equivalence ([isAStable_of_isGStableWith](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.LinearMultistepMethod.isAStable_of_isGStableWith)).

### Notable definitions and infrastructure

- **The Gram step** ([Matrix.sum_mul_real_inner_nonneg](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/QuadraticForm.html#Matrix.sum_mul_real_inner_nonneg)) carries a nonnegative real quadratic form over to families of vectors in a real inner product space. Layers 1, 2 and 4 all pass through it.
- **Shu–Osher forms and their canonical stages** ([ShuOsherForm.stages](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ShuOsher.html#TauCeti.ShuOsherForm.stages)) make the stages a function of the field, the step and the starting value. Run over `ℝ[X]`, the same stages give the stability polynomial, so one definition serves both the convexity theorem and the barrier.
- **The region of absolute stability** ([stabilityRegion](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/AStability/Basic.html#TauCeti.LinearMultistepMethod.stabilityRegion)) states A-stability of a linear multistep method.

### Roadmap coverage

All four layers are done as theorems:

- **Layer 1** has [contractivity of algebraically stable methods](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.norm_sub_le_of_isAlgebraicallyStable) and the Burrage–Butcher theorem (1.1–1.3).
- **Layer 2** has [stage uniqueness](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.isStage_unique) and the implicit Euler error bound (2.1, 2.2).
- **Layer 3** has the Shu–Osher theorem and the barrier (3.1, 3.2).
- **Layer 4** has [contractivity in the G-norm](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.LinearMultistepMethod.gNorm_le_of_isGStableWith) and G-stability implies A-stability (4.1, 4.2).

Layers 1 and 4 have all the Checks the earlier reports tracked. The Layer 1 set now includes the two-stage Gauss and Lobatto IIIC tableaux. Layer 2 has the stage-uniqueness constants for all four tableaux and the counterexample at `hμ = 1`. It lacks only the Prothero–Robinson case `λ = 9`. Layer 3 has both equality families. It lacks the stability polynomial of the three-stage third-order method. Its Heun's-method examples, reported earlier, are also not in the current index.

## The frontier

- **The Prothero–Robinson case `λ = 9`** (Layer 2): ten implicit Euler steps with `h = 1/10` and one-sided constant `μ = 9`. The README expects the error `−111111111.1` to equal the bound, an equality case for an unstable field. The field, its exact solution and the `κ ≤ 0` cases are already [in the examples](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/ODE/RungeKutta/Implicit/Euler.html#TauCeti.Examples.ImplicitEuler.protheroRobinson).
- **The stability polynomial of the three-stage third-order method** (Layer 3): the computation `R = 1 + X + X²/2 + X³/6`, which shows the method has order 3 and so attains the barrier with `r = 1`. The method and [its coefficient `1`](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/ODE/RungeKutta/ShuOsher/Basic.html#TauCeti.Examples.ShuOsherForm.sspRK3_isSSPWith_one) are proved.
- **Heun's method as an SSP example** (Layer 3): a search of the current index does not find its coefficient `1`, its stability polynomial `1 + X + X²/2` or its attaining the barrier, though an earlier report recorded them. They may have been lost when the examples were reorganised, and may need restoring.
