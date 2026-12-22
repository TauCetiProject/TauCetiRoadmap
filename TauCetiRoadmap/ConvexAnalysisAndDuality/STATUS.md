<!--tauceti-status:v1 {"roadmap":"ConvexAnalysisAndDuality","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the line-free unbounded form of Minkowski's theorem (Schneider, Thm 1.4.3)","state":"partial"},{"id":"Layer 2","remaining":"recession functions and closed perspectives (2.4, 2.5); the polar-cone form of the bipolar theorem","state":"partial"},{"id":"Layer 3","remaining":"differentiability iff singleton and monotone gradients, Danskin, ri chain rule and image rule, tangent-normal polarity, normal-cone nearest points","state":"partial"},{"id":"Layer 4","remaining":"the Hilbert-space strong convexity/Lipschitz-conjugate equivalence (4.2), Legendre functions, maximal and cyclic monotonicity, Mazur, Brøndsted–Rockafellar","state":"partial"},{"id":"Layer 5","remaining":"relative-interior Fenchel-Rockafellar, conjugate of a sum, KKT necessity under Slater, conic duality","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"09a19da1020acfef7d6b0b3361d79a1acaf245276e2b692d3ccd62c82af71d96","roadmap":"ConvexAnalysisAndDuality","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: ConvexAnalysisAndDuality

This file documents the status of the ConvexAnalysisAndDuality roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (convex sets and cones) is done except for the line-free unbounded form of Minkowski's theorem. Under the continuity qualification, the max formula, Fenchel–Rockafellar duality and the sum and chain rules are proved. The finite-dimensional relative-interior theory has subgradient existence and the sum rule, but not the chain rule or Fenchel–Rockafellar duality. Layers 2–5 are partial, and Choquet theory (Layer 6) has not begun.

### Named results

- **Fenchel–Rockafellar duality** — under a continuity qualification, `⨅ x, f x + g (A x) = ⨆ u, -f⋆(-(u ∘ A)) - g⋆(u)` with the dual attained ([`fenchelRockafellar_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelRockafellar.html#TauCeti.fenchelRockafellar_of_continuousAt)).
- **The Moreau–Rockafellar sum rule** — if `g` is continuous at a common point of the domains, the subdifferential of `f + g` is the sum of the subdifferentials ([`subdifferential_add_of_continuousAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Sum/Basic.html#TauCeti.subdifferential_add_of_continuousAt)). In finite dimension the same holds when the relative interiors of the domains meet ([`subdifferential_add_of_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Sum/Intrinsic.html#TauCeti.subdifferential_add_of_intrinsicInterior)).
- **The max formula** — on a real topological vector space, at a point of continuity, the directional derivative is the greatest value of a subgradient in that direction ([`isGreatest_dirDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/MaxFormula.html#TauCeti.isGreatest_dirDeriv)). In finite dimension, subgradients also exist at every relative-interior point of the domain ([`nonempty_subdifferential_of_mem_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Intrinsic.html#TauCeti.nonempty_subdifferential_of_mem_intrinsicInterior)).
- **The bipolar theorem and Moreau's decomposition** — the one-sided bipolar of a set is its closed convex hull with zero adjoined ([`convexPolar_flip_convexPolar`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polar/Bipolar.html#TauCeti.convexPolar_flip_convexPolar)). In a Hilbert space, every vector splits uniquely into orthogonal parts in a closed convex cone and its polar ([`exists_unique_moreau_decomposition`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/Moreau.html#TauCeti.exists_unique_moreau_decomposition)).
- **The Minkowski–Weyl theorem and linear-programming duality** — a convex polyhedron is a polytope plus a finitely generated cone ([`isConvexPolyhedron_iff_convexHull_add_hull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.html#TauCeti.isConvexPolyhedron_iff_convexHull_add_hull)). A feasible linear program that is bounded below has optimal primal and dual solutions with equal values ([`Matrix.linearProgramming_duality`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LinearProgramming/Duality.html#Matrix.linearProgramming_duality)).

### Notable definitions and infrastructure

- **Infimal convolution** ([`infConv`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/InfimalConvolution.html#TauCeti.infConv)) is convex, and its conjugate is the sum of the conjugates for any pairing ([`fenchelConjugate_infConv`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/InfimalConvolution.html#TauCeti.fenchelConjugate_infConv)).
- **Relative-interior regularity** of convex functions in finite dimension: they are locally bounded above ([`Convex.exists_eventually_le_real_of_mem_interior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/LocalUpperBound.html#Convex.exists_eventually_le_real_of_mem_interior)) and continuous relative to the affine span of the domain ([`continuousWithinAt_affineSpan_of_mem_intrinsicInterior`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Continuous.html#TauCeti.continuousWithinAt_affineSpan_of_mem_intrinsicInterior)). Every relative-interior qualification goes through them.
- **Strong convexity through subgradients**: a subgradient of a strongly convex function supports a paraboloid ([`strongConvex_add_inner_add_le_of_mem_subdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Strong/ConvexMinimizer.html#TauCeti.strongConvex_add_inner_add_le_of_mem_subdifferential)). This gives the minimizer theorem of 4.1 ([`strongConvex_minimizer_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Subdifferential/Strong/ConvexMinimizer.html#TauCeti.strongConvex_minimizer_spec)).

### Roadmap coverage

- **Layer 1** is done apart from Schneider's line-free unbounded form of Minkowski's theorem, a prose target.
- **Layer 2** is partial. Support functions, polars and infimal convolution (2.1–2.3) are done, except the polar-cone form of the bipolar theorem. Only a one-variable recession constant and recession cones of sets exist, so recession functions and perspectives (2.4, 2.5) have not begun.
- **Layer 3** is partial.
  - Done: 3.1, 3.2, 3.5, and Moreau's decomposition in 3.8.
  - 3.6 has the sum rule but not the chain rule or the relative interior of a linear image.
  - 3.3 has only the direction that a subdifferential is a singleton at points of differentiability.
  - 3.8's nearest-point characterisation is proved as a variational inequality, not in normal-cone form.
  - Danskin's theorem (3.4) and the tangent–normal polarity and intersection formulas (3.7) are absent.
- **Layer 4** is partial. 4.1 is done. For 4.2 there is only a real-valued form of one direction: the Legendre transform of a strongly convex function has a Lipschitz gradient ([`lipschitzWith_gradient_legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Strong.html#StrongConvexOn.lipschitzWith_gradient_legendreTransformToReal)). Sections 4.3–4.6 are untouched.
- **Layer 5** is partial. Linear programming (5.3) is done. 5.1 has the continuity form but not the relative-interior form or the conjugate of a sum. KKT (5.2) has sufficiency only, and conic duality (5.4) has not begun.
- **Layer 6** is untouched.

## The frontier

- **The relative-interior chain rule and the image rule** (3.6). What remains is `ri (L '' C) = L '' ri C` and the chain rule through the adjoint. Both gate the Euclidean form of Fenchel–Rockafellar.
- **The conjugate of a sum** (5.1). Infimal convolution and the continuity form of Fenchel–Rockafellar are both in place. The identity `(f + g)⋆ = infConv f⋆ g⋆` with attainment is the case `A = id` and has not been stated.
- **Tangent and normal cones** (3.7, 3.8). Normal cones and the indicator sum rule exist. Still missing are the polarity between Mathlib's `posTangentConeAt` and the normal cone, the intersection formula under the ri-qualification, and the normal-cone form of nearest points.
- **Differentiability and smooth conjugates** (3.3, 4.2): differentiability from a singleton subdifferential, monotone gradients, and the equivalence of strong convexity with a Lipschitz conjugate gradient.
- **KKT necessity under Slater and Danskin's theorem** (5.2, 3.4). Necessity needs Danskin, the 3.6 sum rule and the 5.1 duality argument.
