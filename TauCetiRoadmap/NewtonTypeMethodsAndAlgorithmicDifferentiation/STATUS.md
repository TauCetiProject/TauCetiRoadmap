<!--tauceti-status:v1 {"roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Newton–Kantorovich a priori bound (§2.3); the supplier's Newton–Kantorovich theorem is not in the index","state":"partial"},{"id":"Layer 3","remaining":"inexact Newton quadratic convergence (inexactNewton_quadratic) and the weighted-norm theorem for any forcing bound below 1 (inexactNewton_weighted)","state":"partial"},{"id":"Layer 4","remaining":"superlinear convergence (broydenSeq_superlinear), via the supplier's Dennis–Moré characterization","state":"partial"},{"id":"Layer 5","remaining":"quadratic convergence for compatible problems (gaussNewtonSeq_quadratic)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ae3bf34cc12ffa156ba5d605be7ac699100ac96e50ba33eaab8d88786b584d82","roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: NewtonTypeMethodsAndAlgorithmicDifferentiation

This file documents the status of the NewtonTypeMethodsAndAlgorithmicDifferentiation roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Scalar root finding, continuation and register-machine differentiation (Layers 1, 6 and 7) are done. Each of the four layers of Newton-type methods (Layers 2–5) has its central theorem but is missing one or two rate or bound results. The complexity of derivative evaluation (Layer 8) has not begun.

### Named results

- **The golden-ratio order of the secant method**: near a simple zero of a C² function, the secant errors decay like `E^(p^n)` with `p = (1 + √5)/2` ([`secantSeq_error_le_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Secant.html#TauCeti.secantSeq_error_le_rpow); Gautschi, Theorem 4.5.2).
- **The affine-covariant local Newton theorem**: under a two-point Lipschitz condition measured relative to the current derivative, Newton's method converges quadratically and the zero is unique in its ball ([`newtonSeq_affineCovariant`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/AffineCovariant.html#TauCeti.newtonSeq_affineCovariant); Deuflhard–Hohmann, Theorem 4.10).
- **Global convergence of the damped Newton method**: if the level set of ‖f‖² is compact and the derivative is invertible on it, damped Newton sequences exist, stay in that set, and have only zeros as cluster points ([`dampedNewton_global`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/DampedNewton.html#TauCeti.dampedNewton_global); Stoer–Bulirsch, Theorem 5.4.2.5).
- **Local linear convergence of Broyden's method**: for every rate `r < 1`, starting close enough to a nondegenerate zero with an initial matrix close enough to the derivative there gives q-linear convergence at rate `r`, with every update invertible ([`broydenSeq_linear`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Broyden/Convergence.html#TauCeti.broydenSeq_linear); Kelley, Theorem 7.2.3).
- **Reverse mode computes the gradient**: on a register machine with overwriting, the reverse sweep seeded with a unit vector returns the gradient of that output register ([`runAdjoint_single_eq_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/AlgorithmicDifferentiation/RegisterMachine.html#TauCeti.AlgorithmicDifferentiation.runAdjoint_single_eq_fderiv)). The forward sweep is likewise [shown to compute the derivative](https://taucetiproject.org/docs/TauCeti/Analysis/AlgorithmicDifferentiation/RegisterMachine.html#TauCeti.AlgorithmicDifferentiation.runTangent_eq_fderiv).

### Notable definitions and infrastructure

- **Broyden's update** ([`broydenUpdate`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Broyden/Basic.html#TauCeti.broydenUpdate)) is the rank-one secant correction of a continuous linear map. It satisfies the secant equation and has the least-change property, and a Sherman–Morrison criterion decides when it is invertible. Bounded deterioration and the convergence theory rest on it.
- **Programs on a register file** ([`ElementalStep`](https://taucetiproject.org/docs/TauCeti/Analysis/AlgorithmicDifferentiation/RegisterMachine.html#TauCeti.AlgorithmicDifferentiation.ElementalStep)): each step is an elemental function with an open domain and a derivative, so the tangent and adjoint sweeps use only that data. Layer 8's cost model would count work over these same traces.
- **The reciprocal condition number** ([`invCond`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/ConditionNumber.html#TauCeti.invCond)) and the Newton direction, which is zero where the derivative is singular. Together they make the damped Newton acceptance test meaningful at every point.

### Roadmap coverage

Layers 1, 6 and 7 are done. Layer 1 has the bisection invariant, [convergence of bisection](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Bisection.html#TauCeti.NewtonTypeMethodsAndAlgorithmicDifferentiation.exists_bisection_root), and secant uniqueness, convergence, error recursion and golden-ratio order. Layer 6 has the classical and tangent predictors and [Newton from the predicted point](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Predictor.html#TauCeti.tendsto_newtonSeq_predictor). Layer 7 has smoothness of programs and the forward and reverse sweeps.

The rest is partial or untouched:

- **Layer 2** is done except §2.3, the Newton–Kantorovich a priori bound.
- **Layer 3** has all of §3.1, plus the one-step estimate and linear and superlinear convergence of inexact Newton. Quadratic convergence and the weighted-norm theorem for any forcing bound below 1 remain.
- **Layer 4** lacks only superlinear convergence.
- **Layer 5** has the fixed-point characterization, the one-step estimate, [local convergence](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/GaussNewton.html#TauCeti.gaussNewtonSeq_tendsto) and uniqueness. Quadratic convergence for compatible problems remains.
- **Layer 8** is untouched. The index holds no cost model, no tangent or gradient work bounds and no Jacobian compression.

## The frontier

- **Gauss–Newton for compatible problems**: quadratic convergence when `f(x⋆) = 0`. The README derives it from the one-step estimate and local convergence with `κ⋆ = 0`, and both are now proved.
- **Inexact Newton, quadratic and weighted**: `inexactNewton_quadratic` for forcing terms `η_k ≤ c‖f(x_k)‖`, and `inexactNewton_weighted` for any forcing bound below 1. The one-step estimate they build on is in place.
- **Superlinear convergence of Broyden's method**: the planned route goes through the supplier's Dennis–Moré characterization. The index holds no Dennis–Moré theorem, so that prerequisite appears to be missing.
- **The Newton–Kantorovich a priori bound (§2.3)**: invertibility of the derivative within `1/L` of the start, and the error bound `(L t⋆)^(2^k) / (L 2^k)`. It depends on the supplier's Newton–Kantorovich theorem and `kantorovichRadius`, and the index holds neither.
- **Layer 8, the cost model**: the four-component work vector, the tangent bounds, the cheap gradient principle and its sharpness, and Jacobian compression by column colouring. All are unstarted, though Layer 7 already provides the programs they would count.
