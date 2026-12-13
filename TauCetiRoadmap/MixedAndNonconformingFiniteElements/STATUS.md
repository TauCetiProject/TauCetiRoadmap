<!--tauceti-status:v1 {"roadmap":"MixedAndNonconformingFiniteElements","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9","ts":"2026-12-11T01:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the error bounds of 2.2 (including the conforming-kernel case and best approximation) and uniform quasi-optimality (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"normal traces of RT_k (4.1), degrees of freedom and the canonical interpolant (4.2), the Nédélec space and polynomial de Rham exactness (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"done"}],"readme_sha":"b0ab82cf1081eed0793b0b7871ee9f6fedc85036afb575696080bdf78e261cd2","roadmap":"MixedAndNonconformingFiniteElements","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9"}-->
# Status: MixedAndNonconformingFiniteElements

This file documents the status of the MixedAndNonconformingFiniteElements roadmap up until `0ad5689` (2026-12-11T01:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the continuous saddle-point theory (Layer 1), linear-quadratic optimal control (Layer 3), and the abstract discrete Poincaré inequality (Layer 8). Mixed Galerkin approximation has discrete well-posedness but no error bounds yet. The polynomial Raviart–Thomas space exists, with its dimension and its divergence. The mesh-based layers, which cover interior penalty, `H(div)` and Stokes, have not begun.

### Named results

- **The Babuška–Brezzi theorem**: for reflexive `V` and complete `Q`, a saddle-point problem has a unique solution for all data exactly when `a` satisfies the kernel conditions on `ker B` and `b` satisfies an inf-sup condition. A priori bounds on the solution come with it ([`TauCeti.existsUnique_isMixedSolution_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/SaddlePoint.html#TauCeti.existsUnique_isMixedSolution_iff)).
- **Discrete well-posedness of mixed problems**: for finite-dimensional `V_h` and `Q_h`, the discrete problem is uniquely solvable for all data exactly when `a` is inf-sup stable on the discrete kernel `K_h` and `b` satisfies the discrete inf-sup condition ([`TauCeti.existsUnique_isDiscreteMixedSolution_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/MixedGalerkin.html#TauCeti.existsUnique_isDiscreteMixedSolution_iff)).
- **The optimality system for linear-quadratic control**: without state constraints, an optimal pair has an adjoint state satisfying a variational inequality on the admissible controls. For `α ≥ 0` that system is also sufficient for optimality ([`TauCeti.exists_adjointState_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.html#TauCeti.exists_adjointState_of_isMinOn), [`TauCeti.isMinOn_of_adjointState`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.html#TauCeti.isMinOn_of_adjointState)).
- **The projection formula for box constraints**: in `L²`, the variational inequality on `[a, b]` is solved by pointwise clamping, following Lemma 1.12 of Hinze, Pinnau, Ulbrich and Ulbrich ([`MeasureTheory.L2.variationalInequality_box_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/BoxConstraint.html#MeasureTheory.L2.variationalInequality_box_iff)).
- **The discrete Poincaré inequality**: on a subcomplex with a commuting projection `π₀`, a continuous Poincaré constant `c_P` gives `‖v‖ ≤ c_P ‖π₀‖ ‖d v‖` (Arnold, Theorem 5.3) ([`TauCeti.norm_le_of_cochainProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/CochainProjection.html#TauCeti.norm_le_of_cochainProjection)).

### Notable definitions and infrastructure

- **The Raviart–Thomas space** `RT_k = P_k^d + x H_k` ([`TauCeti.raviartThomas`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/RaviartThomas.html#TauCeti.raviartThomas)). It has [dimension](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/RaviartThomas.html#TauCeti.finrank_raviartThomas) `d·C(k + d, d) + C(k + d − 1, d − 1)`. In characteristic zero, [the divergence maps it onto `P_k`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/RaviartThomas.html#TauCeti.map_polyDivergence_raviartThomas), with divergence-free part in `P_k^d`. This is the polynomial algebra that Layers 4.2 to 7 build on.
- **Inf-sup stability from a cochain projection** ([`TauCeti.infSup_flip_restrict_of_cochainProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/CochainProjection.html#TauCeti.infSup_flip_restrict_of_cochainProjection)). Under the hypotheses of the discrete Poincaré inequality, `b(v, q) = ⟪d v, q⟫` satisfies a discrete inf-sup condition. This is the route to the uniform inf-sup condition of 6.2 once a bounded commuting projection is available.
- **The saddle-point predicate** [`TauCeti.IsMixedSolution`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/SaddlePoint.html#TauCeti.IsMixedSolution) packages the two mixed equations. The discrete problem on `V_h × Q_h` is stated in the same shape.

### Roadmap coverage

Layers 1, 3 and 8 are done. In Layer 3 the existence theorem only needs a reflexive control space, which is weaker than the Hilbert space the roadmap asks for. In Layer 8 the inequality is abstract: nothing applies it to the `L²` de Rham complex. Layer 2 is partial: 2.1 is done, while the error bounds (2.2) and uniform quasi-optimality (2.3) are missing. Layer 4 is partial. In 4.1 the space, its dimension and its divergence are done, but normal traces are not. The degrees of freedom (4.2) and the Nédélec space with the polynomial de Rham complex (4.3) are untouched. Layers 5, 6 and 7 are untouched.

## The frontier

- **Mixed error bounds and quasi-optimality (2.2, 2.3)**: the bounds of Ern–Guermond Lemma 50.2, including the conforming-kernel case, and best approximation under the discrete constraint. Uniform quasi-optimality then follows. Discrete well-posedness and the lifting of Layer 1 are in place.
- **Normal traces and the Nédélec space (4.1, 4.3)**: the normal component of an `RT_k` field on a hyperplane has degree at most `k`. Then come `N_k`, its dimension, and exactness of `P_{k+1} → N_k → RT_k → P_k → 0`. All of this is polynomial algebra that can be done now, and exactness at `RT_k` can reuse the divergence result.
- **Raviart–Thomas degrees of freedom (4.2)**: unisolvence of the normal and cell moments, and the canonical interpolant with its commuting property. The commuting property needs the divergence theorem on a simplex, which waits on GeometricMeasureTheory §6.2.
- **`H(div)` and the mixed method for diffusion (Layer 6)**: the global Raviart–Thomas space, a bounded commuting projection, and the uniform discrete inf-sup condition. The cochain-projection inf-sup result reduces the last item to the projection bound. Applying it in the `L²` setting also needs SobolevDifferentialForms §7.4.
- **The interior penalty method and Stokes pairs (Layers 5, 7)**: neither has started. Both rest on the meshes, Lagrange spaces, the Strang lemma and the discrete trace inequality of GalerkinMethodsAndLagrangeFiniteElements.
