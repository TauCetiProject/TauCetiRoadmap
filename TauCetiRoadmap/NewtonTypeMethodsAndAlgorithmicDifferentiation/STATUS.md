<!--tauceti-status:v1 {"roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"the affine-covariant local theorem with its uniqueness ball (2.2) and the Kantorovich a priori bound (2.3) are not established here","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"ae3bf34cc12ffa156ba5d605be7ac699100ac96e50ba33eaab8d88786b584d82","roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: NewtonTypeMethodsAndAlgorithmicDifferentiation

This file documents the status of the NewtonTypeMethodsAndAlgorithmicDifferentiation roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report, so the supplied evidence covers only one piece of work. That piece is §2.1 of the local Newton theory, superlinear convergence without a Lipschitz condition, which is now proved. No other layer can be judged from this material. The published documentation does list modules whose names match other layers (bisection, the secant method, the affine-covariant theorem, predictors, a register machine), but what they prove is not established here.

### Named results

- **Superlinearity of the Newton map at a nondegenerate zero**: if the derivative is continuous at a zero and invertible there, the Newton map's error is little-o of the current error as the point approaches the zero. No Lipschitz bound is needed ([`newtonMap_sub_isLittleO`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Superlinear.html#TauCeti.newtonMap_sub_isLittleO); Nocedal–Wright, Theorem 11.2).
- **Local superlinear convergence of Newton's method**: under the same hypotheses there is a ball around the zero from which every Newton sequence stays in the ball, converges to the zero, and converges superlinearly ([`newtonSeq_superlinear`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Superlinear.html#TauCeti.newtonSeq_superlinear)).

### Roadmap coverage

Layer 2 is partial. §2.1 is done. Neither the affine-covariant local theorem with its uniqueness ball (§2.2) nor the Kantorovich a priori bound with its invertibility radius (§2.3) is established by the supplied material. Layers 1 and 3–8 are unassessed: scalar root finding, damped and inexact Newton, Broyden, Gauss–Newton, continuation, register-machine differentiation and its cost model. Nothing for them appears in this window, and there is no earlier report to carry forward.

## The frontier

- **The affine-covariant local theorem (§2.2)**: quadratic convergence and uniqueness within radius `2 / ω` under the two-point condition, with no completeness. It drives Gauss–Newton (Layer 5) and the continuation corrector (Layer 6). A module with a matching name exists, but whether it proves the headline is not established here.
- **The Kantorovich a priori bound (§2.3)**: invertibility of the derivative within `1 / L` of the start, and the error bound `(L t⋆)^(2^k) / (L 2^k)`. It rests on the supplier's Newton–Kantorovich theorem.
- **Inexact Newton (§3.2)**: the one-step estimate and linear, superlinear and quadratic convergence under forcing terms. Its superlinear case has the same structure as the result just proved, with a residual term added.
- **A first assessment of Layers 1, 6 and 7**: documented modules for bisection, the secant method, predictors and a register machine need checking against the roadmap's headlines before those layers can be called done or partial.
