<!--tauceti-status:v1 {"roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"simple zeros of the Padé polynomials, the order-star bound p ≤ 2k₁ + 2, and the Ehle conjecture (1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"Radau IA, Lobatto IIIB/IIIC tableaux and orders (2.1); stability functions of the six families as Padé approximants with A-/L-stability (2.3)","state":"partial"},{"id":"Layer 3","remaining":"B-stability ⇒ AN-stability and AN ⇒ A-stability (3.2); algebraic stability of Radau IA/IIA and Lobatto IIIC; Lobatto IIIA/IIIB not AN-stable (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Runge–Kutta convergence orders by R(∞) and existence of the numerical solution (5.1); multistep methods (5.3)","state":"partial"},{"id":"Layer 6","remaining":"fractional powers and smoothing (6.1); exponential Euler convergence in the fractional-power norm (6.2)","state":"untouched"},{"id":"Layer 7","remaining":"irreducible symplectic methods satisfy M = 0 (7.1)","state":"partial"},{"id":"Layer 8","remaining":"Benettin–Giorgilli bounds, exponentially small local error, modified Hamiltonians and energy conservation (8.3–8.5)","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"aa5d859d61a0ed8b6c43ec8143e24c9ef6a24b38633128107cd1cdc30f572e2d","roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: StiffStabilityDAEsAndGeometricIntegration

This file documents the status of the StiffStabilityDAEsAndGeometricIntegration roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: linear constant-coefficient DAEs and splitting methods. Six layers are partly done: the Padé table, the implicit families, nonlinear stability, index-one problems, symplectic methods and backward error analysis. The parabolic exponential Euler method has not begun.

### Named results

- **Differentiation index equals nilpotency index** — for a pencil with a Weierstrass form, the least admissible level of the derivative array is the nilpotency index of the nilpotent block ([`WeierstrassForm.diffIndex_eq_nilpotencyClass`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DAE/DifferentiationIndex.html#TauCeti.WeierstrassForm.diffIndex_eq_nilpotencyClass)).
- **The Gauss methods are algebraically stable** — their algebraic-stability matrix vanishes and their weights are nonnegative ([`gauss_algStabMatrix_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation/Gauss.html#TauCeti.gauss_algStabMatrix_eq_zero), [`gauss_isAlgebraicallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation/Gauss.html#TauCeti.gauss_isAlgebraicallyStable)).
- **Second-order accuracy of Strang splitting** — for globally Lipschitz fields that are `C²` at `y`, the Strang step differs from the exact flow by `O(t³)` ([`strangStep_sub_flow_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Geometric/Splitting.html#TauCeti.strangStep_sub_flow_isBigO)).
- **Degrees, error constant and uniqueness of the Padé table of `e^z`** — `p_km` and `q_km` have exact degrees `k` and `m`, and the remainder starts at order `k + m + 1` with an explicit nonzero constant ([`expPade_degrees_and_error`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/Error.html#TauCeti.expPade_degrees_and_error)). Any approximating pair of those degrees is the Padé pair scaled by `Q(0)` ([`eq_smul_expPade_of_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/Error.html#TauCeti.eq_smul_expPade_of_isBigO)).
- **Runge–Kutta methods do not conserve the determinant** — for `n ≥ 3` and `∑ bᵢ = 1`, some step on `Y' = A₀ Y` with `A₀` trace-free changes `det Y` (Hairer–Lubich–Wanner, Theorem IV.3.3; [`ButcherTableau.exists_det_step_ne`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Determinant.html#TauCeti.ButcherTableau.exists_det_step_ne)).

### Notable definitions and infrastructure

- The [polynomial numerator](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Stability/Polynomial.html#TauCeti.ButcherTableau.stabNum) and [denominator](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Stability/Polynomial.html#TauCeti.ButcherTableau.stabDen) of the stability function have degree at most `s` and take the value `1` at `0`. Together with Padé uniqueness, they are the route to the stability functions of the six families.
- The [Cauchy estimates for Runge–Kutta methods](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/CauchyEstimates.html#TauCeti.ButcherTableau.exists_rk_taylorCoeff_bound) and the recursion for the [coefficients of the modified equation](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ModifiedEquation.html#TauCeti.modifiedCoeff) are the two inputs of the Benettin–Giorgilli bounds.
- The [stage equations of the direct approach](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/IndexOne/Basic.html#TauCeti.ButcherTableau.IsDAEStage) and the [value at infinity `R(∞)`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/IndexOne/Basic.html#TauCeti.ButcherTableau.stabilityAtInfinity) are the language of the index-one convergence theorem.

### Roadmap coverage

- **Done.**
  - Layer 4: the Weierstrass form, its invariance, the algebraic part and the differentiation index.
  - Layer 9: Lie–Trotter, Strang order and symmetry, and the [symmetric BCH formula to third order](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/BCH/Symmetric.html#TauCeti.exp_strang_sub_exp_isBigO).
- **Partial.**
  - Layer 1 has 1.1. Searches found nothing for the simple zeros, order stars or the Ehle conjecture of 1.2–1.3.
  - Layer 2 has 2.2. Searches found neither the Radau IA and Lobatto IIIB/IIIC tableaux of 2.1 nor any family's stability function as a Padé approximant (2.3).
  - Layer 3 has 3.3, and the sibling roadmap supplies the distinct-node equivalence of AN- and algebraic stability. Of 3.4 only the Gauss case is proved. There is no B-stability predicate over all inner product spaces, and no theorem that AN-stability implies A-stability.
  - Layer 5 has the divergence theorem 5.2. The convergence orders of 5.1 and the multistep theorem 5.3 are missing.
  - Layer 7 has 7.2 and `M = 0` for Gauss. Necessity for irreducible symplectic methods is missing.
  - Layer 8 has 8.1 and 8.2. Searches found nothing for 8.3–8.5.
- **Untouched.** Layer 6. The tree has no fractional powers of semigroups and no parabolic error bound.

## The frontier

- **Stability functions of the families** (2.3): show that `stabNum / stabDen` approximates `e^z` to the method's order, then apply Padé uniqueness. Gauss is nearest, since its collocation tableau and `B(2s)` are in place. A-stability also needs the Ehle conjecture of 1.3.
- **Benettin–Giorgilli bounds** (`norm_modifiedCoeff_le`, 8.3): bound the modified coefficients `f_j` by `ln 2 · η M (η M j / R)^{j−1}`. The modified-equation recursion and the Cauchy estimates are both proved, so this target is unblocked. The exponentially small local error of 8.4 builds on it.
- **Necessity of the symplecticity condition** (`algStabMatrix_eq_zero_of_isSymplectic`, 7.1): an irreducible symplectic method has `M = 0`. It needs the stage-weight notion of irreducibility and a tableau-level symplecticity predicate. Searches found neither.
- **The rest of nonlinear stability** (3.2, 3.4): B-stability implies AN-stability, and AN-stability implies A-stability. Algebraic stability of Radau IA, Radau IIA and Lobatto IIIC is also open, as is the failure of AN-stability for Lobatto IIIA and IIIB. The Radau and Lobatto tableaux themselves are not yet defined.
- **Index-one convergence orders** (`exists_norm_daeRK_error_le`, 5.1): `O(h^p)` in `y` and the reduced order in `z` according to `R(∞)`. Still needed are the stiffly accurate predicate, existence of the numerical solution by the implicit function theorem, and error propagation.
