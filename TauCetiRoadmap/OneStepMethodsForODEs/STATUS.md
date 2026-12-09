<!--tauceti-status:v1 {"roadmap":"OneStepMethodsForODEs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 explicit Lipschitz constant; 2.3 unique solvability and Lipschitz constant for implicit tableaux","state":"partial"},{"id":"Layer 3","remaining":"the six named methods and their defect and error bounds, Lipschitz data, Euler polygons, regularity of solutions","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"8cd7a94515d7bd9db9cd664f69f82abfdea11d6b2387e79bc88e1a92bac0d875","roadmap":"OneStepMethodsForODEs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: OneStepMethodsForODEs

This file documents the status of the OneStepMethodsForODEs roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the general theory of one-step methods, is done: discrete stability, the convergence theorem with the exact Grönwall constant, and convergence of every consistent method. Layer 2 has its definitions and the explicit case of stage solvability. Layer 3 has only its residual lemmas, and Layers 4 to 6 (order conditions, linear stability, structure preservation) have not begun.

### Named results

- **The convergence theorem** — if a curve's one-step defect is at most `C s^(p+1)` and the increment function is `L`-Lipschitz at the nodes, then on every mesh with steps in `[0, hmax]` the error at each node is at most `gronwallBound ‖y t₀ − y₀‖ L (C hmax^p) (t_n − t₀)`; a uniform-mesh corollary gives errors tending to zero ([`norm_sub_oneStepSeq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Convergence.html#TauCeti.norm_sub_oneStepSeq_le), [`exists_forall_norm_sub_oneStepSeq_uniform_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Convergence.html#TauCeti.exists_forall_norm_sub_oneStepSeq_uniform_le)).
- **Discrete stability of one-step methods** — two sequences satisfying the method's recursion up to small residuals stay within a Grönwall bound of each other, in any real normed space, with forms for perturbed steps and for increments Lipschitz only on a ball ([`norm_sub_le_gronwallBound_of_oneStep`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Stability.html#TauCeti.norm_sub_le_gronwallBound_of_oneStep)).
- **Consistency implies convergence** — a jointly continuous increment with `Φ t u 0 = f t u`, Lipschitz in the state for small steps, converges uniformly along every solution on `[a, b]` as the largest step goes to zero; examples show that neither consistency nor continuity in the step can be dropped ([`exists_forall_norm_sub_oneStepSeq_le_of_consistent`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Consistency.html#TauCeti.exists_forall_norm_sub_oneStepSeq_le_of_consistent)).
- **Unique solvability of explicit stage equations** — for a strictly lower-triangular tableau the stage equations have exactly one solution for every field, computed stage by stage ([`existsUnique_isStage_of_isExplicit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau.existsUnique_isStage_of_isExplicit)).
- **The midpoint and trapezoidal quadrature residuals** — if `w''` is `M`-Lipschitz, the midpoint rule misses `w (t + h) − w t` by at most `M h³/24` and the trapezoidal rule by at most `M h³/12` ([`norm_sub_sub_smul_apply_add_half_le_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Taylor/LipschitzDeriv.html#TauCeti.norm_sub_sub_smul_apply_add_half_le_of_lipschitzOnWith), [`norm_sub_sub_smul_add_le_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Taylor/LipschitzDeriv.html#TauCeti.norm_sub_sub_smul_add_le_of_lipschitzOnWith)).

### Notable definitions and infrastructure

- **Numerical solutions and the defect** — [`oneStepSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Basic.html#TauCeti.oneStepSeq) runs a method on a mesh with variable steps, and [`oneStepDefect`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Basic.html#TauCeti.oneStepDefect) measures, without dividing by the step, how far a curve is from satisfying one step.
- **Butcher tableaux** — [`ButcherTableau`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau) with its [`increment`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau.increment) turns any tableau, explicit or implicit, into a one-step method, so the Layer 1 theorems apply to Runge–Kutta methods once their Lipschitz constants are known.

### Roadmap coverage

Layer 1 is done: meshes, numerical solutions and the defect with their continuity (1.1, 1.2), discrete stability with its perturbed, initial-value and local forms (1.3), the convergence theorem with its uniform-mesh and perturbed corollaries (1.4), and consistency implies convergence (1.5). Layer 2 is partial: 2.1 is done but the explicit Lipschitz constant (2.2) and the solvability and Lipschitz constant of implicit methods (2.3) remain. Layer 3 is partial only through its residual lemmas: the Taylor residuals of 3.1 and the quadrature residuals of 3.2 are proved, but none of the six named methods is defined and no error bound or regularity result has landed. Layers 4, 5 and 6 are untouched.

## The frontier

- **The explicit Euler method (3.1)** — define the tableau and prove `explicitEuler_error_le`; the Taylor residual, 1.4 and 2.1 are all in place, so this is a short assembly.
- **Lipschitz constant of explicit methods (2.2)** — define `explicitLipschitzConst` and prove the bound on the increment by summing the nilpotent series in `|h| L |A|`; this is what lets the convergence theorem apply to any explicit Runge–Kutta method.
- **Heun and explicit midpoint defects (3.2)** — the quadrature residuals are ready; what remains is the two defect bounds, their global errors (which need 2.2), and the `C^(n+1)` regularity of solutions.
- **Implicit stages (2.3)** — unique solvability of the stage equations for `|h| L α < 1` on a complete space by the contraction principle, with the Lipschitz constant `L ∑|b i| / (1 − |h| L α)`; it is the prerequisite for the implicit Euler, implicit midpoint and trapezoidal methods of 3.3.
- **Order conditions (4.1)** — the eight conditions through order four and the notion of order; nothing in Layers 4 to 6 has started, and 4.2 onward also needs the regularity result of 3.2.
