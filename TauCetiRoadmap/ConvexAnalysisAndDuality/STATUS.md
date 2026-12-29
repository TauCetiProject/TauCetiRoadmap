<!--tauceti-status:v1 {"roadmap":"ConvexAnalysisAndDuality","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Danskin's theorem (3.4) for smooth families over a compact parameter set; only the maximum-of-linear-functions case is proved","state":"partial"},{"id":"Layer 4","remaining":"functions of Legendre type (4.3): essential smoothness, steepness, strict-smooth duality and the Legendre bijection","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the cone over K, Choquet simplices and the Choquet-Meyer theorem (6.2)","state":"partial"}],"readme_sha":"09a19da1020acfef7d6b0b3361d79a1acaf245276e2b692d3ccd62c82af71d96","roadmap":"ConvexAnalysisAndDuality","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: ConvexAnalysisAndDuality

This file documents the status of the ConvexAnalysisAndDuality roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Convex sets and cones (Layer 1), operations on convex functions (Layer 2) and duality (Layer 5) are done. Three gaps remain in the other layers. Danskin's theorem is proved only for maxima of linear functions. Functions of Legendre type have not begun. Choquet simplices and the Choquet–Meyer theorem have not begun either.

### Named results

- **Fenchel–Rockafellar duality** — the primal value `⨅ x, f x + g (A x)` equals the dual value, and the dual is attained. This holds under a continuity qualification ([`fenchelRockafellar_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelRockafellar.html#TauCeti.fenchelRockafellar_of_continuousAt)). It also holds under the relative-interior qualification, from a Hilbert space into a finite-dimensional one ([`fenchelRockafellar_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelRockafellar/Intrinsic.html#Convex.fenchelRockafellar_of_intrinsicInterior)).
- **Choquet's theorem** — every point of a compact metrizable set in a space whose continuous linear functionals separate points is the barycenter of a probability measure carried by the extreme points ([`exists_probabilityMeasure_barycenter_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Choquet/Basic.html#IsCompact.exists_probabilityMeasure_barycenter_extremePoints)). In the convex case, the measures maximal in the Choquet order are exactly those carried by the extreme points ([`isChoquetMaximal_iff_measure_notMem_extremePoints_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Choquet/Maximal.html#TauCeti.isChoquetMaximal_iff_measure_notMem_extremePoints_eq_zero)).
- **The Karush–Kuhn–Tucker theorem** — under Slater's condition, every minimizer of a finite-dimensional convex program with an affine equality constraint has multipliers ([`exists_kkt_of_slater`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KKT.html#ContinuousLinearMap.exists_kkt_of_slater)).
- **Rockafellar's monotonicity theorems** — on a Hilbert space, the subdifferentials of proper closed convex functions are exactly the maximal cyclically monotone sets ([`maximal_isCyclicallyMonotone_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/MaximalMonotone.html#TauCeti.maximal_isCyclicallyMonotone_iff)). On a Banach space, the subdifferential determines the function up to a constant ([`exists_eq_add_const_of_subdifferential_subset`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Uniqueness.html#Convex.exists_eq_add_const_of_subdifferential_subset)).
- **Mazur's theorem** — a convex function continuous on an open subset of a separable space is Gâteaux differentiable off a meagre set ([`isMeagre_setOf_not_exists_forall_hasLineDerivAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/GenericDifferentiability.html#ConvexOn.isMeagre_setOf_not_exists_forall_hasLineDerivAt)). With a separable dual, the same holds for Fréchet differentiability ([`isMeagre_setOf_not_differentiableAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/GenericDifferentiability.html#ConvexOn.isMeagre_setOf_not_differentiableAt)).

### Notable definitions and infrastructure

- **Subgradient calculus under both qualifications.** The sum and chain rules hold under continuity and, in finite dimension, when relative interiors meet ([`subdifferential_comp_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Sum/Intrinsic.html#TauCeti.subdifferential_comp_of_intrinsicInterior)). From these rules come the optimality conditions of Layer 5 and the normal cone of an intersection.
- **The closed perspective as a support function.** The support function of the epigraph of `f⋆` is the greatest lower semicontinuous function below `t * f (t⁻¹ • x)` for `t > 0` ([`isGreatest_supportFunction_epigraph_fenchelConjugate`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction/Epigraph.html#TauCeti.isGreatest_supportFunction_epigraph_fenchelConjugate)). This realises 2.5 without a separately named `perspective`.
- **The Choquet order** ([`ChoquetLE`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Choquet/Order.html#TauCeti.ChoquetLE)). It comes with Mokobodzki's criterion for maximality, which is the input Simon's route to the Choquet–Meyer theorem needs.

### Roadmap coverage

- **Layers 1, 2 and 5 are done.** Layer 1 closes with [Minkowski's theorem for closed line-free convex sets](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MinkowskiCaratheodory.html#Convex.convexHull_extremePoints_union_extremeRays). Layer 2 closes with the [bipolar theorem for cones](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polar/Cone.html#TauCeti.convexPolar_flip_convexPolar_of_smul_mem) and the closed perspective.
- **Layer 3** is done except for Danskin's theorem (3.4).
  - Tangent–normal polarity and the intersection formula (3.7) are now proved.
  - For Danskin's theorem, only the case of a maximum of linear functions is in place: the [subdifferential of a support function](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/SupportFunction.html#TauCeti.subdifferential_flip_supportFunction_eq_convexHull) is the convex hull of the active points.
- **Layer 4** is done except for functions of Legendre type (4.3), which are untouched. 4.1, 4.2, 4.4, 4.5 and 4.6 are proved.
- **Layer 6** is partial. Choquet's theorem and the characterisation of maximal measures are done. The cone over `K`, Choquet simplices and the Choquet–Meyer theorem have not begun.

## The frontier

- **Danskin's theorem** (3.4). This is the subdifferential of `x ↦ ⨆ t ∈ K, φ x t` for a jointly continuous family that is smooth in `x`, over a compact `K`. The support-function case and the max formula are in place. What remains is the directional derivative of the maximum over the active set.
- **Choquet simplices and the Choquet–Meyer theorem** (6.2). The Choquet order, Mokobodzki's criterion and the identification of maximal measures are done. Still to come are `coneOver K`, `IsChoquetSimplex`, and the equivalence between the lattice property and unique maximal representing measures.
- **Functions of Legendre type** (4.3). The prerequisites in 3.2 and 3.3 are done. What remains is:
  - essential smoothness and essential strict convexity;
  - the steepness characterisation;
  - the strict–smooth duality under conjugation;
  - the Legendre bijection of gradients.
