<!--tauceti-status:v1 {"roadmap":"MixedAndNonconformingFiniteElements","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the energy and L² rates exists_sipg_energy_rate and exists_sipg_L2_rate, starting from consistency for the weak solution","state":"partial"},{"id":"Layer 6","remaining":"uniformly bounded commuting projections (6.2), hence the uniform discrete inf-sup condition and the mixed diffusion rates (6.3)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"done"}],"readme_sha":"b0ab82cf1081eed0793b0b7871ee9f6fedc85036afb575696080bdf78e261cd2","roadmap":"MixedAndNonconformingFiniteElements","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: MixedAndNonconformingFiniteElements

This file documents the status of the MixedAndNonconformingFiniteElements roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five layers are done: saddle-point problems, mixed Galerkin approximation, linear-quadratic control, polynomial vector fields and the discrete Poincaré inequality (Layers 1–4 and 8). Interior penalty is well posed but has no rates. The mixed method for diffusion has `H(div)` conformity and exact discrete divergence, but it still lacks the bounded commuting projection, the uniform inf-sup condition and the error rates. Stokes has not begun.

### Named results

- **The Babuška–Brezzi theorem**: for reflexive `V` and complete `Q`, a saddle-point problem has a unique solution for all data exactly when `a` satisfies the kernel conditions on `ker B` and `b` satisfies an inf-sup condition ([`TauCeti.existsUnique_isMixedSolution_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/SaddlePoint.html#TauCeti.existsUnique_isMixedSolution_iff)).
- **Uniform quasi-optimality of mixed Galerkin methods**: if the discrete inf-sup constants stay above `α₀, β₀ > 0`, then `‖u − u_h‖ + ‖p − p_h‖` is bounded by a fixed multiple of the best-approximation errors (Ern–Guermond, Corollary 50.5) ([`TauCeti.exists_mixed_quasi_optimal_constant`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Mixed/Basic.html#TauCeti.exists_mixed_quasi_optimal_constant)).
- **Exactness of the polynomial de Rham complex**: in three variables over a field of characteristic zero, `P_{k+1} → N_k → RT_k → P_k → 0` is exact under gradient, curl and divergence ([`TauCeti.polynomial_deRham_exact`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Nedelec.html#TauCeti.polynomial_deRham_exact)).
- **The commuting property of the Raviart–Thomas interpolant**: for a `C¹` field on a simplex, the divergence of its canonical interpolant is the `L²` projection of `div u` onto `P_k` (Ern–Guermond, Lemma 16.2) ([`Affine.Simplex.setIntegral_polyDivergence_raviartThomasInterpolant_mul`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/Commuting.html#Affine.Simplex.setIntegral_polyDivergence_raviartThomasInterpolant_mul)).
- **`H(div)` conformity of the global Raviart–Thomas space**: a field that agrees on each cell with a member of the global space has the broken divergence as its weak divergence on the mesh domain ([`TauCeti.SimplicialMesh.hasWeakDivergenceOn_of_mem_rtFamilies`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/HDivConformity.html#TauCeti.SimplicialMesh.hasWeakDivergenceOn_of_mem_rtFamilies)).

### Notable definitions and infrastructure

- **The local and global Raviart–Thomas spaces.** The local space is [`TauCeti.raviartThomas`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/RaviartThomas.html#TauCeti.raviartThomas), `RT_k = P_k^d + x H_k`. The global space is [`TauCeti.SimplicialMesh.rtFamilies`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/Space.html#TauCeti.SimplicialMesh.rtFamilies). It is also [realised inside `L²`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/CommutingProjection.html#TauCeti.SimplicialMesh.rtFamiliesL2), together with the graph of its divergence, which is where the commuting projection of 6.2 has to live.
- **The inf-sup toolkit for 6.2.** Weak divergence has a [bounded linear right inverse on `L²`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/WeakDeriv/Divergence/Lifting.html#TauCeti.exists_hasWeakDivergenceOn_of_measure_ne_top) on every open set of finite measure. A commuting projection [yields the discrete inf-sup test](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/CommutingProjection.html#TauCeti.SimplicialMesh.raviartThomas_infSup_of_commutingProjection), and a [correction lemma](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/CommutingProjection.html#TauCeti.SimplicialMesh.exists_commutingProjection_of_mul_norm_le) builds such projections from approximations that preserve the divergence graph.
- **The interior penalty error machinery.** The [Strang estimate](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/InteriorPenalty/Error.html#TauCeti.SimplicialMesh.sipgErrorSq_le), the [cellwise approximation in the augmented norm](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/BrokenPolynomial/Approximation.html#TauCeti.exists_polynomial_sipg_approximation) and [facet error bounds](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/BrokenPolynomial/FacetError.html#TauCeti.SimplicialMesh.sum_avgNormalDeriv_error_le) are the pieces the energy rate of 5.2 is reduced to.

### Roadmap coverage

**Done:**

- **Layers 1, 2, 3 and 4.** Layer 4 is done now that the commuting property and its [mesh form](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/Commuting.html#TauCeti.SimplicialMesh.starProjection_eq_polyDivergence_raviartThomasInterpolant) are proved. Two parallel versions of mixed quasi-optimality remain in the tree.
- **Layer 8.** It now includes Arnold's Theorem 5.4: a bounded cochain projection [makes the discrete mixed Hodge Laplacian stable](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Mixed/HodgeLaplacian.html#TauCeti.infSup_restrict_mixedHodgeForm_of_cochainProjection). Both this and the discrete Poincaré inequality are still abstract and are not applied to the `L²` de Rham complex.

**Partial:**

- **Layer 5.** Section 5.1 is complete with [well-posedness](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/InteriorPenalty/Basic.html#TauCeti.SimplicialMesh.existsUnique_isSipgSolution). In 5.2, neither the energy rate nor the `L²` rate is stated.
- **Layer 6.** Section 6.1 is done. In 6.2, the bounded commuting projections and the uniform inf-sup condition are missing, though the reductions to them are in place. Section 6.3 has exact discrete divergence but no rates.

**Untouched:**

- **Layer 7.** No continuous Stokes inf-sup condition, MINI pair or Taylor–Hood pair appears in the tree.

## The frontier

- **Bounded commuting projections (6.2)**: construct, on a shape-regular family, approximations into the global `RT_k` and broken `P_k` that preserve the divergence graph and have uniform bounds. The correction lemma and the commuting-projection inf-sup test, together with the bounded `H(div)` lifting, then give the uniform inf-sup condition. The canonical interpolant needs continuous fields, so it cannot serve as the `L²`-bounded projection directly.
- **Mixed diffusion rates (6.3)**: these follow from the uniform inf-sup condition, Layer 2 with a conforming discrete kernel, and approximation by the projection and by the broken `L²` projection.
- **Interior penalty rates (5.2)**: prove consistency for the weak solution of `-Δu = f`. Then combine the Strang estimate, the facet error bounds and the cellwise approximation over a shape-regular family. The `L²` rate also needs the `H²` regularity hypothesis.
- **The discrete Poincaré inequality for de Rham (Layer 8)**: apply the abstract results to the `L²` de Rham complex. This needs the Poincaré inequality of SobolevDifferentialForms §7.4.
- **Stokes pairs (Layer 7)**: the layer starts from the continuous inf-sup condition, that the divergence maps `H¹₀` onto mean-zero `L²` on a bounded connected Lipschitz domain.
