<!--tauceti-status:v1 {"roadmap":"MixedAndNonconformingFiniteElements","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Raviart–Thomas degrees of freedom (4.2): divergence theorem on a simplex, unisolvence of the moments, and the canonical interpolant","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"done"}],"readme_sha":"b0ab82cf1081eed0793b0b7871ee9f6fedc85036afb575696080bdf78e261cd2","roadmap":"MixedAndNonconformingFiniteElements","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: MixedAndNonconformingFiniteElements

This file documents the status of the MixedAndNonconformingFiniteElements roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract theory is finished. That covers the continuous and discrete saddle-point problems (Layers 1 and 2), linear-quadratic control (Layer 3) and the discrete Poincaré inequality (Layer 8). The polynomial layer is done apart from the Raviart–Thomas degrees of freedom: the Raviart–Thomas and Nédélec spaces are in place, and the de Rham complex built from them is exact. Nothing has begun in the mesh-based layers, which cover interior penalty, `H(div)` and Stokes.

### Named results

- **The Babuška–Brezzi theorem**: for reflexive `V` and complete `Q`, a saddle-point problem has a unique solution for all data exactly when `a` satisfies the kernel conditions on `ker B` and `b` satisfies an inf-sup condition. A priori bounds come with it ([`TauCeti.existsUnique_isMixedSolution_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/SaddlePoint.html#TauCeti.existsUnique_isMixedSolution_iff)).
- **Uniform quasi-optimality of mixed Galerkin methods**: if the discrete inf-sup constants stay above `α₀, β₀ > 0`, then `‖u − u_h‖ + ‖p − p_h‖` is bounded by a fixed multiple of the best-approximation errors in `V_h` and `Q_h` (Ern–Guermond, Corollary 50.5) ([`TauCeti.exists_mixed_quasi_optimal_constant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Mixed/Basic.html#TauCeti.exists_mixed_quasi_optimal_constant)).
- **Exactness of the polynomial de Rham complex**: in three variables over a field of characteristic zero, `P_{k+1} → N_k → RT_k → P_k → 0` is exact under gradient, curl and divergence, and the gradient's kernel is the constants ([`TauCeti.polynomial_deRham_exact`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Nedelec.html#TauCeti.polynomial_deRham_exact)).
- **The optimality system for linear-quadratic control**: without state constraints, an optimal pair has an adjoint state satisfying a variational inequality on the admissible controls. For `α ≥ 0` that system is also sufficient ([`TauCeti.exists_adjointState_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.html#TauCeti.exists_adjointState_of_isMinOn)).
- **The discrete Poincaré inequality**: on a subcomplex with a commuting projection `π₀`, a Poincaré constant `c_P` gives `‖v‖ ≤ c_P ‖π₀‖ ‖d v‖` (Arnold, Theorem 5.3) ([`TauCeti.norm_le_of_cochainProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/CochainProjection.html#TauCeti.norm_le_of_cochainProjection)).

### Notable definitions and infrastructure

- **The Raviart–Thomas space** `RT_k = P_k^d + x H_k` ([`TauCeti.raviartThomas`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/RaviartThomas.html#TauCeti.raviartThomas)). Its dimension, its divergence onto `P_k` and its [normal traces on hyperplanes](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RaviartThomasTrace.html#TauCeti.exists_normalComp_eq_of_mem_raviartThomas) are all proved. Normal continuity across facets, which the global space of Layer 6 needs, can be stated using these traces.
- **The Nédélec space** `N_k = P_k³ + S_{k+1}` ([`TauCeti.nedelec`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Nedelec.html#TauCeti.nedelec)). Its dimension is `(k + 1)(k + 3)(k + 4)/2`, and the curl maps it onto the divergence-free part of `RT_k`. Together these make it the edge-element space for any later `H(curl)` work.
- **Inf-sup stability from a cochain projection** ([`TauCeti.infSup_flip_restrict_of_cochainProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/CochainProjection.html#TauCeti.infSup_flip_restrict_of_cochainProjection)). This reduces the uniform discrete inf-sup condition of 6.2 to the existence of a bounded commuting projection.

### Roadmap coverage

Layers 1, 2, 3 and 8 are done. Layer 2's [error bounds](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Mixed/Basic.html#TauCeti.norm_sub_le_of_isDiscreteMixedSolution) are in the tree, including the conforming-kernel case and best approximation under the discrete constraint, although the previous snapshot listed them as missing. Uniform quasi-optimality completes the layer; it exists in two parallel versions, one in `Mixed/Basic` and one in `Mixed/QuasiOptimality`. In Layer 3 the control space only needs to be reflexive. In Layer 8 the inequality is abstract and is not yet applied to the `L²` de Rham complex. Layer 4 is partial: 4.1 and 4.3 are done, and 4.2 (degrees of freedom, unisolvence, the canonical interpolant and the divergence theorem on a simplex) is untouched. Layers 5, 6 and 7 are untouched.

## The frontier

- **Raviart–Thomas degrees of freedom (4.2)**: unisolvence of the facet and cell moments, and the canonical interpolant with its commuting property. Unisolvence is linear algebra on top of the dimension count and the normal traces that are now in place. The commuting property needs the divergence theorem on a simplex, which in turn depends on GeometricMeasureTheory §6.2.
- **`H(div)` conformity and the global Raviart–Thomas space (6.1)**: the weak divergence `HasWeakDivergenceOn` exists in Tau Ceti, but nothing defines the global space `rtFamilies` or proves its conformity. Cellwise integration by parts again needs the divergence theorem on a simplex.
- **Bounded commuting projection and the uniform inf-sup condition (6.2, 6.3)**: once the projection exists, the cochain-projection inf-sup result gives the discrete inf-sup condition. The mixed diffusion rates then follow from Layer 2.
- **The interior penalty method and Stokes pairs (Layers 5, 7)**: neither has started. Both rest on the meshes, the Strang lemma and the discrete trace inequality of GalerkinMethodsAndLagrangeFiniteElements.
- **Consolidating mixed quasi-optimality**: the two parallel versions of the uniform bound should be merged into one.
