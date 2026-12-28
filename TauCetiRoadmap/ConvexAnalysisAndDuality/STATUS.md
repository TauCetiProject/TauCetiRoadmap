<!--tauceti-status:v1 {"roadmap":"ConvexAnalysisAndDuality","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the line-free unbounded form of Minkowski's theorem (Schneider, Thm 1.4.3)","state":"partial"},{"id":"Layer 2","remaining":"perspectives and the closed perspective (2.5); the polar-cone form of the bipolar theorem","state":"partial"},{"id":"Layer 3","remaining":"Danskin's theorem (3.4); tangent-normal polarity and the normal cone of an intersection (3.7)","state":"partial"},{"id":"Layer 4","remaining":"strong convexity/Lipschitz-conjugate equivalence (4.2), Legendre functions (4.3), uniqueness of the potential, Mazur's theorem (4.5)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Choquet simplices and the Choquet-Meyer theorem (6.2); maximal measures in the Choquet order","state":"partial"}],"readme_sha":"09a19da1020acfef7d6b0b3361d79a1acaf245276e2b692d3ccd62c82af71d96","roadmap":"ConvexAnalysisAndDuality","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: ConvexAnalysisAndDuality

This file documents the status of the ConvexAnalysisAndDuality roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Duality (Layer 5) is done: Fenchel–Rockafellar duality holds under both qualifications, and the Karush–Kuhn–Tucker theorem, linear-programming duality and conic duality are proved. Choquet's theorem has opened Layer 6. Layers 1–4 and 6 are each partial. The main gaps are perspectives, Danskin's theorem, tangent–normal polarity, Legendre functions, generic differentiability and Choquet simplices.

### Named results

- **Fenchel–Rockafellar duality** — the primal value `⨅ x, f x + g (A x)` equals the dual value, and the dual is attained. This holds under a continuity qualification ([`fenchelRockafellar_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelRockafellar.html#TauCeti.fenchelRockafellar_of_continuousAt)). It also holds under the relative-interior qualification, from a real Hilbert space into a finite-dimensional one ([`fenchelRockafellar_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelRockafellar/Intrinsic.html#Convex.fenchelRockafellar_of_intrinsicInterior)).
- **Choquet's theorem** — in a space whose continuous linear functionals separate points, every point of a compact metrizable set is the barycenter of a probability measure carried by the extreme points. Those extreme points form a `G_δ` ([`exists_probabilityMeasure_barycenter_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Choquet/Basic.html#IsCompact.exists_probabilityMeasure_barycenter_extremePoints)).
- **The Karush–Kuhn–Tucker theorem** — under Slater's condition, every minimizer of a finite-dimensional convex program with an affine equality constraint has multipliers ([`exists_kkt_of_slater`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KKT.html#ContinuousLinearMap.exists_kkt_of_slater)).
- **Linear-programming and conic duality** — a feasible linear program that is bounded below has optimal primal and dual solutions with equal values ([`Matrix.linearProgramming_duality`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LinearProgramming/Duality.html#Matrix.linearProgramming_duality)). Conic duality holds for a closed convex cone in a Hilbert space ([`conic_duality`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/ConicDuality.html#TauCeti.conic_duality)).
- **Rockafellar's monotonicity theorems** — on a Hilbert space, the subdifferentials of proper closed convex functions are exactly the maximal cyclically monotone sets ([`maximal_isCyclicallyMonotone_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/MaximalMonotone.html#TauCeti.maximal_isCyclicallyMonotone_iff)).

### Notable definitions and infrastructure

- **Subgradient calculus under both qualifications.** The sum and chain rules hold under continuity and, in finite dimension, when relative interiors meet ([`subdifferential_comp_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Sum/Intrinsic.html#TauCeti.subdifferential_comp_of_intrinsicInterior)). The optimality conditions of Layer 5 are read off from these rules.
- **The conjugate of a sum.** Under either qualification it is the infimal convolution of the conjugates ([`fenchelConjugate_add_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Conjugate/Sum.html#Convex.fenchelConjugate_add_of_intrinsicInterior)).
- **The recession function** ([`recessionFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Recession/Function.html#TauCeti.recessionFunction)). It is the limit of slopes along rays and the support function of the domain of the conjugate. Its positivity decides boundedness of sublevel sets in finite dimension, and it is the ingredient the closed perspective needs.

### Roadmap coverage

- **Layer 5** is done.
- **Layer 1** is done apart from Schneider's line-free unbounded form of Minkowski's theorem, a prose target.
- **Layer 2** is partial.
  - Support functions, polars, infimal convolution and recession functions (2.1–2.4) are done.
  - Perspectives (2.5) and the polar-cone form of the bipolar theorem are missing.
- **Layer 3** is partial.
  - Done: 3.1–3.3, 3.5, 3.6 and 3.8. In 3.3, singleton subdifferentials characterise differentiability, the gradient is continuous where it exists, and convexity is monotonicity of the gradient. In 3.8, normal vectors are displacements from nearest points.
  - Danskin's theorem (3.4) is absent for the convex subdifferential.
  - Tangent–normal polarity and the intersection formula (3.7) are absent.
- **Layer 4** is partial.
  - 4.1 and 4.6 are done.
  - 4.4 is done, including the one-dimensional case, except uniqueness of the potential.
  - 4.2 has only real-valued and smooth forms.
  - Legendre type (4.3) and generic differentiability (4.5) are untouched.
- **Layer 6** is partial. Choquet's theorem (6.1) is done. The characterisation of measures maximal in the Choquet order, Choquet simplices and the Choquet–Meyer theorem (6.2) have not begun.

## The frontier

- **Tangent and normal cones** (3.7). Polarity between `posTangentConeAt` and the normal cone needs the polar-cone bipolar theorem from 2.2. The intersection formula for normal cones should follow from the relative-interior sum rule applied to indicators.
- **Perspectives** (2.5). The prerequisite from 2.4 is now in place: the recession function and the fact that its epigraph is the recession cone of the epigraph. What remains is the definition and its closedness and convexity.
- **Choquet simplices** (6.2). Choquet's theorem supplies the existence half. Still to come are the definitions of the cone over `K` and of a Choquet simplex, the maximal-measure characterisation, and the Choquet–Meyer uniqueness theorem.
- **Danskin's theorem** (3.4). The subdifferential of a pointwise maximum over a compact set is still to be computed. A max rule for Clarke's generalized gradient exists elsewhere ([`clarkeSubdiff_iSup_eq_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Max.html#TauCeti.clarkeSubdiff_iSup_eq_convexHull)), but the roadmap's statement is not it.
- **Smooth conjugates, Legendre functions and Mazur's theorem** (4.2, 4.3, 4.5). Four things remain:
  - the Hilbert-space equivalence between strong convexity and a Lipschitz gradient of the conjugate;
  - essential smoothness and strict convexity and their duality, which are now unblocked because 3.3 is done;
  - uniqueness of the potential;
  - generic differentiability.
