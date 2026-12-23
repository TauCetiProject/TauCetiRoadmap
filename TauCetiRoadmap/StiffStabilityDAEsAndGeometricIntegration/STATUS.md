<!--tauceti-status:v1 {"roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"exact degrees and error constant of the Padé table, simple zeros, order-star bound, Ehle conjecture","state":"untouched"},{"id":"Layer 2","remaining":"Radau IA, Lobatto IIIB/IIIC tableaux and orders; stabNum/stabDen; stability functions of the six families","state":"untouched"},{"id":"Layer 3","remaining":"B-stability ⇒ AN-stability, AN ⇒ A-stability (3.2); algebraic stability of the families and Lobatto IIIA/IIIB not AN-stable (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Runge–Kutta convergence orders by R(∞) and existence of the numerical solution (5.1); multistep methods (5.3)","state":"partial"},{"id":"Layer 6","remaining":"fractional powers and smoothing (6.1); exponential Euler convergence in the fractional-power norm (6.2)","state":"untouched"},{"id":"Layer 7","remaining":"Gauss methods satisfy M = 0; irreducible symplectic methods satisfy M = 0 (7.1)","state":"partial"},{"id":"Layer 8","remaining":"Cauchy estimates, coefficient bounds, exponentially small local error, modified Hamiltonians and energy (8.2–8.5)","state":"partial"},{"id":"Layer 9","remaining":"the O(t³) local error of Strang splitting for C² fields (strangStep_sub_flow_isBigO)","state":"partial"}],"readme_sha":"aa5d859d61a0ed8b6c43ec8143e24c9ef6a24b38633128107cd1cdc30f572e2d","roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: StiffStabilityDAEsAndGeometricIntegration

This file documents the status of the StiffStabilityDAEsAndGeometricIntegration roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear DAE layer is done. Nonlinear stability, index-one problems, symplectic methods, backward error analysis and splitting are each partly done. The Padé and order-star layer, the implicit Runge–Kutta families and the parabolic exponential Euler method have not begun.

### Named results

- **Differentiation index equals nilpotency index** — for a pencil with a Weierstrass form, in particular a regular one, some level of the derivative array is admissible, and the least one is the nilpotency index of the nilpotent block ([`WeierstrassForm.diffIndex_eq_nilpotencyClass`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DAE/DifferentiationIndex.html#TauCeti.WeierstrassForm.diffIndex_eq_nilpotencyClass)).
- **The Weierstrass form and its invariance** — a regular pencil `λ B + A` is equivalent to `diag (1, N)`, `diag (C, 1)` with `N` nilpotent ([`nonempty_weierstrassForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeierstrassForm.html#TauCeti.nonempty_weierstrassForm)). The size and nilpotency index of `N` do not depend on the form ([`WeierstrassForm.q_eq_and_nilpotencyClass_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeierstrassForm.html#TauCeti.WeierstrassForm.q_eq_and_nilpotencyClass_eq)).
- **Divergence of the direct approach for `|R(∞)| > 1`** — on `y' = 1`, `0 = z − e^y`, under a nonvanishing condition on the one-step defect, the `z`-error at any `t ≠ 0` with `N` steps of size `t/N` tends to infinity (Hairer–Wanner, Theorem VI.1.1 (d); [`ButcherTableau.tendsto_daeTestZ_of_one_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/IndexOne/Divergence.html#TauCeti.ButcherTableau.tendsto_daeTestZ_of_one_lt)).
- **Runge–Kutta methods do not conserve the determinant** — for `n ≥ 3` and `∑ bᵢ = 1`, some step on `Y' = A₀ Y` with `A₀` trace-free changes `det Y` (Hairer–Lubich–Wanner, Theorem IV.3.3; [`ButcherTableau.exists_det_step_ne`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Determinant.html#TauCeti.ButcherTableau.exists_det_step_ne)).
- **The symmetric Baker–Campbell–Hausdorff formula to third order** — in a complete normed algebra, `e^{tA/2} e^{tB} e^{tA/2} = exp (t (A + B) + t³ D) + O(t⁵)` with `D = −[A, [A, B]]/24 + [B, [B, A]]/12` ([`exp_strang_sub_exp_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/BCH/Symmetric.html#TauCeti.exp_strang_sub_exp_isBigO)).

### Notable definitions and infrastructure

- The [stage equations of the direct approach](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/IndexOne/Basic.html#TauCeti.ButcherTableau.IsDAEStage) for `y' = f (y, z)`, `0 = g (y, z)` and the [value at infinity `R(∞)`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/IndexOne/Basic.html#TauCeti.ButcherTableau.stabilityAtInfinity) are the language of the index-one convergence theorem.
- The [coefficients of the modified equation](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ModifiedEquation.html#TauCeti.modifiedCoeff), with their recursion over compositions, carry the theorem that a method of order `p` has `f_2 = ⋯ = f_p = 0` ([`modifiedCoeff_eq_zero_of_eq_flowCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ModifiedEquation.html#TauCeti.modifiedCoeff_eq_zero_of_eq_flowCoeff)).
- The [first-order expansion of a Lipschitz flow](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/OfLipschitz.html#TauCeti.flowOfLipschitz_sub_sub_smul_isBigO) gives the [Lie–Trotter local error `O(t²)`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Geometric/Splitting.html#TauCeti.lieTrotter_sub_flow_isBigO) without smoothness. Its second-order analogue is what Strang splitting needs.

### Roadmap coverage

**Done.** Layer 4 is complete: 4.1, 4.2 and 4.3.

**Partial.**
- Layer 5 has 5.2 but not the convergence orders of 5.1 and not the multistep theorem 5.3. The tree holds no stiffly accurate predicate.
- Layer 7 has 7.2. The symplecticity condition of 7.1 is absent: there is no `M = 0` for Gauss and no necessity theorem.
- Layer 9 has 9.2 and, in 9.1, Lie–Trotter and the symmetry of the [Strang step](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Geometric/Splitting.html#TauCeti.strangStep), but not its `O(t³)` order.
- Layer 8 has 8.1. Searches found nothing for 8.2–8.5.
- Layer 3 has 3.3 and, through the sibling roadmap, BN-stability implies AN-stability, the small-argument criterion and the distinct-node equivalence of AN- and algebraic stability ([`isANStable_iff_isAlgebraicallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ANStability.html#TauCeti.ButcherTableau.isANStable_iff_isAlgebraicallyStable)). Still missing:
  - B-stability over all inner product spaces and AN implies A-stability;
  - for 3.4, everything beyond a two-stage Radau IIA example.

**Untouched.** Layers 1, 2 and 6. The tree has [Padé polynomials of `e^z`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade.html#TauCeti.padeNum) with their order condition and normalised uniqueness from MatrixFunctionsAndMatrixEquations. Searches found none of the following:
- exact degrees, error constants, order stars, `stabNum`;
- Radau IA and Lobatto IIIB/IIIC tableaux;
- fractional powers of semigroups.

## The frontier

- **Order of Strang splitting** (`strangStep_sub_flow_isBigO`): local error `O(t³)` for globally Lipschitz `C²` fields. This needs a second-order expansion of the flow, `φ_t y = y + t f + (t²/2) f′ f + O(t³)`, locally uniform in `y`.
- **Index-one convergence orders** (`exists_norm_daeRK_error_le`): `O(h^p)` in `y` and the reduced order in `z` according to `R(∞)`. The direct approach is defined. The stiffly accurate predicate, the existence of the numerical solution by the implicit function theorem and the error propagation remain.
- **Necessity of the symplecticity condition** (7.1): `M = 0` for the Gauss methods, and `M = 0` for irreducible symplectic methods. This needs the stage-weight notion of irreducibility and a tableau-level symplecticity predicate, neither of which is in the tree.
- **The rest of nonlinear stability**: B-stability implies AN-stability, and AN-stability implies A-stability under the invertibility of `1 − z A`. The tree has an A-stability predicate only for multistep methods. The algebraic stability of the Gauss, Radau and Lobatto IIIC families also remains.
- **The Padé table of the exponential** (Layer 1): exact degrees, the error constant and uniqueness up to `Q(0)`, leading to the order-star bound and the Ehle conjecture. The Padé polynomials it builds on are in the tree.
