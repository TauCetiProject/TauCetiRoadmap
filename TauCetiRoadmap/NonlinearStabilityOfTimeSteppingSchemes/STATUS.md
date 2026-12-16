<!--tauceti-status:v1 {"roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.1 the Shu–Osher theorem for convex functionals and 3.2 the barrier r ≤ s + 1 − p","state":"untouched"},{"id":"Layer 4","remaining":"4.2 G-stability implies A-stability; needs the stability region and IsAStable of linear multistep methods","state":"partial"}],"readme_sha":"884d0c36e7760373cadb94c2ea004f85d1baaaeab6284efb43e23ec062ea7622","roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: NonlinearStabilityOfTimeSteppingSchemes

This file documents the status of the NonlinearStabilityOfTimeSteppingSchemes roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (algebraic stability of Runge–Kutta methods) and Layer 2 (stage uniqueness and the stiff error bound for implicit Euler) are done. Layer 4 has its contractivity theorem for G-stable one-leg methods, but G-stability has not yet been shown to imply A-stability. Strong stability preservation (Layer 3) has not begun.

### Named results

- **Algebraic stability implies contractivity**: if a Runge–Kutta method has nonnegative weights and a positive semidefinite matrix `BA + AᵀB − bbᵀ`, then on every dissipative field, two steps of size `h ≥ 0` end no farther apart than they started ([norm_sub_le_of_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.norm_sub_le_of_isAlgebraicallyStable)).
- **The Burrage–Butcher theorem**: for pairwise distinct nodes, AN-stability and BN-stability (contractivity on dissipative fields over `ℂ`) are each equivalent to algebraic stability. A tableau with a repeated node shows that the hypothesis is needed ([isANStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isANStable_iff_isAlgebraicallyStable), [isBNStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isBNStable_iff_isAlgebraicallyStable)).
- **Uniqueness of the stage vector**: under a one-sided Lipschitz condition with constant `μ`, two stage vectors from the same data agree once `hμ` is below a constant `α` computed from `A⁻¹`. No Lipschitz constant of the field is needed ([isStage_unique](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.isStage_unique)).
- **B-convergence of the implicit Euler method**: on a one-sided Lipschitz field, the global error is controlled by products of the factors `(1 − h_k μ)⁻¹` and the local defects, with no dependence on the stiffness. On the Prothero–Robinson equation, the bound is attained ([implicitEuler_error_le_of_oneSidedLipschitz](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ImplicitEuler.html#TauCeti.implicitEuler_error_le_of_oneSidedLipschitz)).
- **Contractivity in the G-norm**: if a one-leg method is G-stable with `G`, then on a dissipative field the `G`-form of the difference of two solutions does not increase from one window to the next ([gNorm_le_of_isGStableWith](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.LinearMultistepMethod.gNorm_le_of_isGStableWith)).

### Notable definitions and infrastructure

- **The Gram step** ([Matrix.sum_mul_real_inner_nonneg](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/QuadraticForm.html#Matrix.sum_mul_real_inner_nonneg)) takes a nonnegative real quadratic form to families of vectors in any real inner product space. Layers 1, 2 and 4 all go through it, and so will the A-stability argument of 4.2.
- **The AN-stability function** `K(Z)` ([anStabilityFunction](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.anStabilityFunction)) satisfies an exact identity for `|K|²` in terms of the algebraic-stability matrix. That identity turns semidefiniteness into the bound `|K| ≤ 1`.
- **G-stability** ([IsGStableWith](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.LinearMultistepMethod.IsGStableWith)) is defined by positive definiteness of `G` and a scalar inequality. It is checked on the trapezoidal rule and on the two-step backward differentiation formula, and explicit Euler is shown to fail it for every `G`.

### Roadmap coverage

Layers 1 and 2 are done: 1.1–1.3, 2.1 and 2.2 are all proved. Two checks from the roadmap do not appear: the two-stage Gauss and Lobatto IIIC tableaux in Layer 1, and the Prothero–Robinson run with `λ = 9` in Layer 2. Layer 4 is partial. 4.1 is done, together with all three of its examples, but 4.2, that G-stability implies A-stability, has not landed. Layer 3 is untouched: a search of the library finds no Shu–Osher forms, no SSP coefficient and neither of 3.1 and 3.2.

## The frontier

- **G-stability implies A-stability** (4.2, `isAStable_of_isGStableWith`): the definition and the Gram step it needs are in place. What blocks it is that the library has no region of absolute stability and no `IsAStable` for linear multistep methods. It currently has only their order, consistency and zero-stability, so the definitions the roadmap copies from LinearMultistepMethods 5.2 have to arrive first.
- **The Shu–Osher theorem** (3.1): Shu–Osher forms, their stages, the condition `IsSSPWith r`, and the proof that no stage increases a convex functional when `0 ≤ h ≤ rτ`. It depends on nothing else in the roadmap and needs only Jensen's inequality.
- **The SSP coefficient barrier** (3.2): the bound `r ≤ s + 1 − p` for an `s`-stage method of linear order `p`, through the stability polynomial. It needs the definitions from 3.1.
- **Remaining checks**: the two-stage Gauss and Lobatto IIIC tableaux for Layer 1, and the unstable Prothero–Robinson case `λ = 9` for Layer 2, where the error bound holds with equality.
