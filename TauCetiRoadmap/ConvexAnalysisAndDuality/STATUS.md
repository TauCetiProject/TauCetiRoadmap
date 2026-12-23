<!--tauceti-status:v1 {"roadmap":"ConvexAnalysisAndDuality","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the line-free unbounded form of Minkowski's theorem (Schneider, Thm 1.4.3)","state":"partial"},{"id":"Layer 2","remaining":"recession functions and closed perspectives (2.4, 2.5); the polar-cone form of the bipolar theorem","state":"partial"},{"id":"Layer 3","remaining":"singleton-iff-differentiable and monotone gradients (3.3), Danskin (3.4), tangent-normal polarity and intersections (3.7), normal-cone nearest points","state":"partial"},{"id":"Layer 4","remaining":"strong convexity/Lipschitz-conjugate equivalence (4.2), Legendre functions (4.3), uniqueness of the potential, Mazur's theorem (4.5)","state":"partial"},{"id":"Layer 5","remaining":"relative-interior Fenchel-Rockafellar and the relative-interior conjugate of a sum (5.1)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"09a19da1020acfef7d6b0b3361d79a1acaf245276e2b692d3ccd62c82af71d96","roadmap":"ConvexAnalysisAndDuality","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ConvexAnalysisAndDuality

This file documents the status of the ConvexAnalysisAndDuality roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done apart from one prose target. Subgradient calculus is complete under both the continuity and the relative-interior qualifications, and the Karush–Kuhn–Tucker theorem, linear-programming duality and conic duality are proved. Layers 2–5 are each partial: recession functions, Danskin's theorem, tangent cones, Legendre functions, generic differentiability and relative-interior Fenchel–Rockafellar duality are still missing. Choquet theory (Layer 6) has not begun.

### Named results

- **Fenchel–Rockafellar duality** — under a continuity qualification, `⨅ x, f x + g (A x) = ⨆ u, -f⋆(-(u ∘ A)) - g⋆(u)`, and the dual is attained ([`fenchelRockafellar_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelRockafellar.html#TauCeti.fenchelRockafellar_of_continuousAt)).
- **The Karush–Kuhn–Tucker theorem** — under Slater's condition, every minimizer of a convex program in finite dimension with an affine equality constraint has multipliers ([`exists_kkt_of_slater`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KKT.html#ContinuousLinearMap.exists_kkt_of_slater)). Conversely, multipliers certify a minimizer with no qualification at all ([`isMinOn_of_kkt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KKT.html#ContinuousLinearMap.isMinOn_of_kkt)).
- **Linear-programming and conic duality** — a feasible linear program that is bounded below has optimal primal and dual solutions with equal values ([`Matrix.linearProgramming_duality`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LinearProgramming/Duality.html#Matrix.linearProgramming_duality)). Conic duality is proved for a closed convex cone in a real Hilbert space with constraints in finite dimension ([`conic_duality`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/ConicDuality.html#TauCeti.conic_duality)).
- **Rockafellar's monotonicity theorems** — on a Hilbert space, the subdifferentials of proper closed convex functions are maximal monotone, and they are exactly the maximal cyclically monotone sets ([`maximal_isCyclicallyMonotone_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/MaximalMonotone.html#TauCeti.maximal_isCyclicallyMonotone_iff)).
- **The Brøndsted–Rockafellar theorem** — on a Banach space, every `ε`-subgradient lies near an exact subgradient taken at a nearby point, so subgradients exist densely in the domain ([`exists_mem_subdifferential_near`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/BrondstedRockafellar.html#Convex.exists_mem_subdifferential_near)).

### Notable definitions and infrastructure

- **Subgradient calculus under both qualifications.** The sum rule holds under continuity ([`subdifferential_add_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Sum/Basic.html#TauCeti.subdifferential_add_of_continuousAt)). In finite dimension it also holds, with the chain rule through the adjoint, when relative interiors meet ([`subdifferential_comp_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Sum/Intrinsic.html#TauCeti.subdifferential_comp_of_intrinsicInterior)). Every optimality condition in Layer 5 is read off from these rules.
- **Infimal convolution and the conjugate of a sum.** The conjugate of an [infimal convolution](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/InfimalConvolution.html#TauCeti.infConv) is the sum of the conjugates. Dually, under the continuity qualification, the conjugate of a sum is the infimal convolution of the conjugates ([`fenchelConjugate_add_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Conjugate/Sum.html#TauCeti.fenchelConjugate_add_of_continuousAt)).
- **The `ε`-subdifferential** ([`epsSubdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Eps.html#TauCeti.epsSubdifferential)), together with an extended-real form of Ekeland's variational principle, is the approximate-optimality language behind Brøndsted–Rockafellar.

### Roadmap coverage

- **Layer 1** is done apart from Schneider's line-free unbounded form of Minkowski's theorem, a prose target. Minkowski–Carathéodory, Minkowski–Weyl and Farkas are all proved.
- **Layer 2** is partial.
  - Support functions, polars and infimal convolution (2.1–2.3) are done.
  - The polar-cone form of the bipolar theorem is missing.
  - Recession functions and closed perspectives (2.4, 2.5) have not begun. Only recession cones of sets and a one-variable recession constant exist.
- **Layer 3** is partial.
  - Done: 3.1, 3.2, 3.5 and 3.6, including the image rule for relative interiors.
  - 3.8 has Moreau's decomposition but not the normal-cone form of nearest points.
  - 3.3 has only the direction from differentiability to a singleton subdifferential. A Fréchet-subdifferential version of the equivalence exists elsewhere ([`ConvexOn.differentiableAt_iff_subsingleton_frechetSubdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential/Differentiability.html#ConvexOn.differentiableAt_iff_subsingleton_frechetSubdifferential)).
  - Monotone gradients (3.3), Danskin's theorem (3.4), and the tangent–normal polarity and intersection formulas (3.7) are absent.
- **Layer 4** is partial.
  - 4.1 and 4.6 are done.
  - 4.4 is done except uniqueness of the potential.
  - 4.2 has only a real-valued form of one direction.
  - Legendre type (4.3) and generic differentiability (4.5) are untouched.
- **Layer 5** is partial. 5.2, 5.3 and 5.4 are done. 5.1 lacks the relative-interior form of Fenchel–Rockafellar and of the conjugate of a sum.
- **Layer 6** is untouched.

## The frontier

- **Relative-interior Fenchel–Rockafellar and the conjugate of a sum** (5.1). The image rule, the relative-interior chain rule and the continuity-tier proofs are all in place. What remains is to run the value-function argument at a relative-interior point.
- **Tangent and normal cones** (3.7, 3.8). Three results remain:
  - polarity between `posTangentConeAt` and the normal cone, which needs the polar-cone bipolar theorem from 2.2;
  - the intersection formula for normal cones, now reachable through the relative-interior sum rule applied to indicators;
  - the normal-cone form of nearest points.
- **Differentiability and Danskin's theorem** (3.3, 3.4). Two parts of 3.3 remain for the roadmap's subdifferential: that a singleton subdifferential forces differentiability, and the monotone-gradient criterion. Danskin's formula for the subdifferential of a pointwise maximum is still to be proved.
- **Smooth conjugates and Legendre functions** (4.2, 4.3). Two things remain:
  - the Hilbert-space equivalence between strong convexity and a Lipschitz gradient of the conjugate;
  - the definitions and the duality of essential smoothness and essential strict convexity, which need 3.3.
- **Recession functions and perspectives** (2.4, 2.5) have not begun.
