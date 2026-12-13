<!--tauceti-status:v1 {"roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: the B-convergence error bound for the implicit Euler method on one-sided Lipschitz fields","state":"partial"},{"id":"Layer 3","remaining":"3.1 the Shu–Osher theorem for convex functionals and 3.2 the barrier r ≤ s + 1 − p","state":"untouched"},{"id":"Layer 4","remaining":"4.1 G-norm contractivity of G-stable one-leg methods and 4.2 G-stability implies A-stability","state":"untouched"}],"readme_sha":"884d0c36e7760373cadb94c2ea004f85d1baaaeab6284efb43e23ec062ea7622","roadmap":"NonlinearStabilityOfTimeSteppingSchemes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: NonlinearStabilityOfTimeSteppingSchemes

This file documents the status of the NonlinearStabilityOfTimeSteppingSchemes roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the algebraic stability of Runge–Kutta methods, is done: contractivity and its equivalence with AN- and BN-stability for distinct nodes are all in place. Layer 2 is half done, with the uniqueness of stage vectors proved but the stiff error bound for implicit Euler still missing. Nothing has landed yet for strong stability preservation (Layer 3) or for G-stability (Layer 4).

### Named results

- **Algebraic stability implies contractivity**: if a Runge–Kutta method has nonnegative weights and a positive semidefinite matrix `BA + AᵀB − bbᵀ`, then for every dissipative field and every step `h ≥ 0`, two steps differ by at most the difference of their starting values ([norm_sub_le_of_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.norm_sub_le_of_isAlgebraicallyStable)).
- **The Burrage–Butcher theorem on AN-stability**: for a tableau with pairwise distinct nodes, the bound `|K(Z)| ≤ 1` for linear equations `y' = λ(t) y` with `Re λ ≤ 0` holds exactly when the method is algebraically stable ([isANStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isANStable_iff_isAlgebraicallyStable)). Two implicit Euler stages at the same node, with weights 2 and −1, form a tableau that is AN-stable but not algebraically stable, so the hypothesis on the nodes cannot be dropped.
- **The Burrage–Butcher theorem on BN-stability**: for pairwise distinct nodes, contractivity on dissipative fields over `ℂ` is equivalent to algebraic stability. The proof passes through Dekker's implication from BN-stability to AN-stability ([isBNStable_iff_isAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isBNStable_iff_isAlgebraicallyStable)).
- **Uniqueness of the stage vector under a one-sided Lipschitz condition**: if a weighted quadratic form of `A⁻¹` is bounded below by `α`, then two stage vectors from the same data coincide whenever `hμ < α`. No Lipschitz constant of the field enters ([isStage_unique](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.isStage_unique)).
- **The trapezoidal rule is not contractive**: the trapezoidal rule is A-stable, yet on a dissipative nonautonomous field on `ℝ` two unit steps from 1 and 0 end 2 apart ([trapezoid_not_contractive](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/ODE/RungeKutta/AlgebraicStability.html#TauCeti.Examples.ButcherTableau.trapezoid_not_contractive)).

### Notable definitions and infrastructure

- **Algebraic stability** ([IsAlgebraicallyStable](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.IsAlgebraicallyStable)) is checked on concrete tableaux through its quadratic-form characterisation, which reduces each example to a small matrix computation.
- **The AN-stability function** `K(Z) = 1 + bᵀZ(1 − AZ)⁻¹𝟙` ([anStabilityFunction](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.anStabilityFunction)) comes with an exact identity for `‖K‖²` in terms of the algebraic-stability matrix. That identity is what turns semidefiniteness into the bound `|K| ≤ 1`.
- **The Gram step** ([Matrix.sum_mul_real_inner_nonneg](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/QuadraticForm.html#Matrix.sum_mul_real_inner_nonneg)) passes a nonnegative real quadratic form to families of vectors in any real inner product space. It is shared by Layers 1, 2 and 4, so it is already available for G-stability.

### Roadmap coverage

Layer 1 is done: 1.1, 1.2 and 1.3 are all proved, with the implicit Euler, implicit midpoint, Radau IIA, trapezoidal and explicit-tableau checks. The two-stage Gauss and Lobatto IIIC examples from the roadmap do not appear in the supplied material. Layer 2 is partial: 2.1 is done, but 2.2, the B-convergence bound for implicit Euler, has not landed. Layers 3 (the Shu–Osher theorem and the coefficient barrier) and 4 (G-norm contractivity and G-stability implying A-stability) are untouched.

## The frontier

- **B-convergence of the implicit Euler method** (2.2, `implicitEuler_error_le_of_oneSidedLipschitz`): what remains is the global error bound with the factors `∏ (1 − h_k μ)⁻¹` on one-sided Lipschitz fields. The mesh nodes it uses are already in the library, so this is the nearest open target.
- **The Shu–Osher theorem** (3.1): this needs Shu–Osher forms, the `IsSSPWith` condition, and the proof that each stage does not increase a convex functional when `0 ≤ h ≤ rτ`. It is independent of everything else in the roadmap and needs only Jensen's inequality.
- **The SSP coefficient barrier** (3.2): the bound `r ≤ s + 1 − p` for an `s`-stage method of linear order `p`, proved through the stability polynomial. It needs the definitions from 3.1.
- **Contractivity in the G-norm** (4.1): what remains is the definition of G-stability for one-leg methods and the contractivity theorem. The Gram step it needs is already proved.
- **G-stability implies A-stability** (4.2): this needs 4.1 and the stability region and A-stability of linear multistep methods, which the roadmap copies from LinearMultistepMethods 5.2.
