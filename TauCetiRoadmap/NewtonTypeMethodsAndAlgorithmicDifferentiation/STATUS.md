<!--tauceti-status:v1 {"roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"superlinear convergence (broydenSeq_superlinear), via the supplier's Dennis–Moré characterization, which the index does not hold","state":"partial"},{"id":"Layer 5","remaining":"quadratic convergence for compatible problems (gaussNewtonSeq_quadratic)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"ae3bf34cc12ffa156ba5d605be7ac699100ac96e50ba33eaab8d88786b584d82","roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: NewtonTypeMethodsAndAlgorithmicDifferentiation

This file documents the status of the NewtonTypeMethodsAndAlgorithmicDifferentiation roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the eight layers are done: scalar root finding, the local Newton theory, globalized and inexact Newton, continuation, register-machine differentiation, and the complexity of derivative evaluation. Two layers each lack one rate theorem: superlinear convergence of Broyden's method, and quadratic convergence of Gauss–Newton for compatible problems.

### Named results

- **The golden-ratio order of the secant method** — near a simple zero of a C² function, the secant errors decay like `E^(p^n)` with `p = (1 + √5)/2` ([`secantSeq_error_le_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Secant.html#TauCeti.secantSeq_error_le_rpow); Gautschi, Theorem 4.5.2).
- **Ciarlet's a priori Newton–Kantorovich estimate** — under the Kantorovich hypotheses the derivative is invertible within `1/L` of the start, and the Newton error at step `k` is at most `(L t⋆)^(2^k) / (L 2^k)` ([`newtonKantorovich_apriori`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.newtonKantorovich_apriori); Ciarlet, Theorem 7.7-3).
- **Global convergence of the damped Newton method** — if the level set of ‖f‖² is compact and the derivative is invertible on it, damped Newton sequences exist, stay in that set, and have only zeros as cluster points ([`dampedNewton_global`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/DampedNewton.html#TauCeti.dampedNewton_global); Stoer–Bulirsch, Theorem 5.4.2.5).
- **Reverse mode computes the gradient** — on a register machine with overwriting, the reverse sweep seeded with a unit vector returns the gradient of that output register ([`runAdjoint_single_eq_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/AlgorithmicDifferentiation/RegisterMachine.html#TauCeti.AlgorithmicDifferentiation.runAdjoint_single_eq_fderiv)).
- **The cheap gradient principle** — with admissible runtime weights, evaluating a program together with its gradient costs at most four evaluations, and a single multiplication shows the bound is sharp ([`runtime_workGradient_le`](https://taucetiproject.org/docs/TauCeti/Analysis/AlgorithmicDifferentiation/Cost.html#TauCeti.AlgorithmicDifferentiation.runtime_workGradient_le); Griewank–Walther, Rule 8).

### Notable definitions and infrastructure

- **Broyden's update** ([`broydenUpdate`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Broyden/Basic.html#TauCeti.broydenUpdate)) is the rank-one secant correction of a continuous linear map. It has the least-change property, and a Sherman–Morrison criterion decides when it is invertible. Bounded deterioration and local linear convergence rest on it, and so would the missing superlinear theorem.
- **Programs on a register file** ([`ElementalStep`](https://taucetiproject.org/docs/TauCeti/Analysis/AlgorithmicDifferentiation/RegisterMachine.html#TauCeti.AlgorithmicDifferentiation.ElementalStep)) are made of steps that each carry an elemental function, its open domain and its derivative. The tangent and adjoint sweeps use only that data, and the cost model counts work over traces of the same elementals.
- **The column intersection graph** ([`columnGraph`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ColumnCompression.html#Matrix.columnGraph)) joins columns that share a nonzero row. A colouring of it gives a seed matrix that [recovers every nonzero entry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ColumnCompression.html#Matrix.mul_colourSeed_apply) of the compressed Jacobian.

### Roadmap coverage

Layers 1, 2, 3, 6, 7 and 8 are done. Layer 2 now includes §2.3, the a priori bound. In Layer 3, [quadratic convergence of inexact Newton](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/InexactNewton.html#TauCeti.inexactNewton_quadratic) and [convergence for any forcing bound below 1 in the weighted norm](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/InexactNewton.html#TauCeti.inexactNewton_weighted) are both in the index. The previous snapshot had listed them as missing. Layer 8 has the cost model, boundedness of additive tasks, the tangent, gradient and vector-mode bounds with their sharpness, and column compression with the row bound. Layer 4 is done except superlinear convergence. Layer 5 is done except quadratic convergence for compatible problems.

## The frontier

- **Gauss–Newton for compatible problems** — quadratic convergence when `f(x⋆) = 0`. The index holds no `gaussNewtonSeq_quadratic`. The README derives it from the [one-step estimate](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/GaussNewton.html#TauCeti.norm_gaussNewtonMap_sub_le) and [local convergence](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/GaussNewton.html#TauCeti.gaussNewtonSeq_tendsto) with incompatibility constant zero, and both are proved.
- **Superlinear convergence of Broyden's method** — `broydenSeq_superlinear` is not in the index. The planned route goes through the supplier's Dennis–Moré characterization, and searching the index for it finds nothing. That prerequisite still appears to be missing.
