<!--tauceti-status:v1 {"roadmap":"EigenvalueApproximationAndAdaptiveFiniteElements","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Boffi Prop. 7.4: eigenConverges_iff_tendsto_norm, with EigenConverges, discrete eigenbases and spanFirst","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"double-order eigenvalue bound, eigenvector error, and the Dirichlet Laplacian rates of 3.2","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"cell-mean guaranteed bound with oscillation and local Raviart–Thomas flux equilibration","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the piecewise linear obstacle problem (exists_obstacle_P1_rate)","state":"partial"}],"readme_sha":"03872d68023fdf92156356cb7f5dbebd9d7a2c8384789b2944022d9d40faf792","roadmap":"EigenvalueApproximationAndAdaptiveFiniteElements","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: EigenvalueApproximationAndAdaptiveFiniteElements

This file documents the status of the EigenvalueApproximationAndAdaptiveFiniteElements roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete yet. Four of the seven have their first headlines in the tree: solution maps and gaps (Layer 1), the Rayleigh quotient identity (Layer 3), Prager–Synge (Layer 5), and Falk's estimate with Γ-convergence of discretizations (Layer 7). Nothing has begun on the Babuška–Osborn theory (Layer 2), the residual estimator (Layer 4) or the adaptive loop (Layer 6).

### Named results

- **The Prager–Synge identity**: for the weak solution of `-Δu = f` in `H¹₀(Ω)` and any flux with `div σ = f`, `‖∇u - ∇u_h‖² + ‖∇u + σ‖² = ‖∇u_h + σ‖²`. As a consequence, the energy error is the least equilibrated bound `‖∇u_h + σ‖` ([`norm_sub_sq_add_norm_add_sq_eq_of_equilibrated`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/DirichletProblem/PragerSynge.html#TauCeti.PDE.norm_sub_sq_add_norm_add_sq_eq_of_equilibrated), [`isLeast_norm_gradient_add_of_equilibrated`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/DirichletProblem/PragerSynge.html#TauCeti.PDE.isLeast_norm_gradient_add_of_equilibrated)).
- **The Rayleigh quotient error is quadratic**: for a variational eigenvector `u` of eigenvalue `λ` and `‖j v‖ = 1`, `q(v) - λ = q(v - u) - λ ‖j(v - u)‖²`, so an `O(ε)` eigenvector error gives an `O(ε²)` eigenvalue error ([`rayleigh_error_eq_quadratic`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/RayleighQuotientError.html#TauCeti.CompactFormPair.rayleigh_error_eq_quadratic)).
- **Pointwise convergence of solution operators is norm convergence**: this is Boffi's Proposition 7.6, with the hypothesis placed on the discrete operators and compactness derived rather than assumed ([`tendsto_norm_of_tendsto_apply`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/SolutionOperatorConvergence.html#TauCeti.CompactFormPair.tendsto_norm_of_tendsto_apply)).
- **Falk's estimate**: an error bound for variational inequalities with possibly nonconforming discrete constraint sets, in the norm version and in the pivot-space version ([`falk_obstacle_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Falk.html#TauCeti.falk_obstacle_error_le), [`falk_obstacle_error_le_of_pivot`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Falk.html#TauCeti.falk_obstacle_error_le_of_pivot)).
- **Γ-convergence of conforming discretizations**: a functional restricted to an exhausting sequence of subspaces Γ-converges to the functional in the weak topology ([`tendstoGamma_piecewise_top_toWeakSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/WeakSpace/GammaConvergence.html#TauCeti.tendstoGamma_piecewise_top_toWeakSpace)).

### Notable definitions and infrastructure

- **Solution maps on closed subspaces**: these are carried as data by the predicate [`IsSolutionMap`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Variational/CompactFormPair/SolutionMap.html#TauCeti.CompactFormPair.IsSolutionMap), with [existence and uniqueness](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Variational/CompactFormPair/SolutionMap.html#TauCeti.CompactFormPair.existsUnique_isSolutionMap) for coercive pairs. They are compact, and [Céa quasi-optimal](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/SolutionOperatorConvergence.html#TauCeti.CompactFormPair.norm_solutionMap_sub_le_infDist) on every subspace. All of the operator-theoretic eigenvalue analysis rests on them.
- **The gap between subspaces in a normed space**: [`directedGap`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Submodule/DistanceGap.html#Submodule.directedGap) and [`gap`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Submodule/DistanceGap.html#Submodule.gap) are defined there. In an inner product space, the directed gap is [identified with the projection gap](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Gap/Distance.html#Submodule.directedGap_eq_directedProjectionGap). This is the measure that the Layer 2 and 3 rates are stated in.

### Roadmap coverage

- **Layer 1 (partial).** Done: 1.1 (solution maps) and 1.2 (the gap), plus the pointwise-suffices half of 1.3. Remaining: Boffi's Proposition 7.4, `eigenConverges_iff_tendsto_norm`, together with its vocabulary (`EigenConverges`, discrete eigenbases, `spanFirst`).
- **Layer 3 (partial).** Done: the Rayleigh identity. Remaining: the double-order eigenvalue bound, the eigenvector error, and all of 3.2 (rates for the Dirichlet Laplacian).
- **Layer 5 (partial).** Done: 5.1. Its guaranteed bound holds only for exactly equilibrated fluxes. Remaining: the cell-mean version of 5.2 and local flux equilibration.
- **Layer 7 (partial).** Done: both forms of Falk's estimate, Γ-convergence of conforming discretizations and the [convergence of almost minimizers](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/GammaConvergence.html#TauCeti.TendstoGamma.isMinOn_and_tendsto_of_almostMinimizer). Remaining: the piecewise linear obstacle problem.
- **Layers 2, 4 and 6 (untouched).** Searches for their targets and definitions found nothing in the tree, including the supporting lemmas for weighted-residual reliability and the abstract contraction.

## The frontier

- **Convergence is norm convergence (Boffi, Proposition 7.4).** First, define `EigenConverges`, `IsDiscreteEigenbasis` and `spanFirst`. Then prove the equivalence with `‖T - T_n‖ → 0`. The positivity of `T - T_n` follows from the energy identity for the Galerkin error, which is already proved. The min–max input comes from VariationalMethods §4.4.
- **The double order of eigenvalue convergence.** Prove `λ_n^{(k)} ≤ λ^{(k)} + C δ(E, V_n)²` under norm convergence. The gap and the Rayleigh identity are in place. The eigenvector error bound also needs the Layer 2 rate after complexification.
- **Guaranteed bound with cell means.** Extend the exact-equilibration bound with the `(h_K/π) ‖f - g‖_K` oscillation term. Local equilibration (`exists_equilibratedFlux`) needs the Raviart–Thomas spaces of MixedAndNonconformingFiniteElements.
- **The piecewise linear obstacle problem.** This is the last missing piece of Layer 7. It needs `obstacleSet`, `discreteObstacleSet` and the P1 interpolation rate from GalerkinMethodsAndLagrangeFiniteElements. Falk's estimate supplies the abstract step.
- **Babuška–Osborn theory (Layer 2).** Start with the absence of spurious modes, a statement about resolvent sets under norm convergence that needs no compactness. Multiplicity, the gap of generalized eigenspaces and the ascent-dependent rate follow from it.
