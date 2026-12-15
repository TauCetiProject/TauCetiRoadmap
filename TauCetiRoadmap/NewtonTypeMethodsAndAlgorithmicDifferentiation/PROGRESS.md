# Progress log: NewtonTypeMethodsAndAlgorithmicDifferentiation

An append-only record of what landed on the NewtonTypeMethodsAndAlgorithmicDifferentiation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1d03530e0cc537d21343c78575f51a470ed32fb1","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#14304"],"roadmap":"NewtonTypeMethodsAndAlgorithmicDifferentiation","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
## NewtonTypeMethodsAndAlgorithmicDifferentiation: 2026-12-09 to 2026-12-09 (`1d03530` to `e84b508`)

The first section of the local Newton theory landed: superlinear convergence of Newton's method at a nondegenerate zero, with no Lipschitz condition on the derivative (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/14304). Only continuity of the derivative at the zero and invertibility there are assumed, in a complete space. The one-step statement, [`newtonMap_sub_isLittleO`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Superlinear.html#TauCeti.newtonMap_sub_isLittleO), says the Newton map's error is little-o of the current error as the point approaches the zero. The sequence version, [`newtonSeq_superlinear`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Superlinear.html#TauCeti.newtonSeq_superlinear), gives a ball from which every Newton sequence stays in the ball, converges to the zero, and converges superlinearly. This is Nocedal–Wright's Theorem 11.2 and completes §2.1 of the roadmap. The trade is a weaker rate: quadratic convergence still needs a Lipschitz derivative and remains the supplier roadmap's theorem.
