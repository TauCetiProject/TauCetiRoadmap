<!--tauceti-status:v1 {"roadmap":"EigenvalueApproximationAndAdaptiveFiniteElements","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Boffi Prop. 7.4: eigenConverges_iff_tendsto_norm, with EigenConverges, discrete eigenbases and spanFirst","state":"partial"},{"id":"Layer 2","remaining":"all of 2.2: clusterSpace, the gap of generalized eigenspaces, the ascent-dependent eigenvalue rate and the arithmetic mean","state":"partial"},{"id":"Layer 3","remaining":"double-order eigenvalue bound, eigenvector error, and the Dirichlet Laplacian rates of 3.2","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"cell-mean guaranteed bound with oscillation and local Raviart–Thomas flux equilibration","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the piecewise linear obstacle problem (exists_obstacle_P1_rate)","state":"partial"}],"readme_sha":"03872d68023fdf92156356cb7f5dbebd9d7a2c8384789b2944022d9d40faf792","roadmap":"EigenvalueApproximationAndAdaptiveFiniteElements","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: EigenvalueApproximationAndAdaptiveFiniteElements

This file documents the status of the EigenvalueApproximationAndAdaptiveFiniteElements roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete yet. Five of the seven have headline results in the tree. The newest is the qualitative Babuška–Osborn theory of Layer 2: no spurious modes, and conservation of algebraic multiplicity. The others are solution maps and gaps (Layer 1), the Rayleigh identity (Layer 3), Prager–Synge (Layer 5), and Falk's estimate with Γ-convergence (Layer 7). The residual estimator (Layer 4) and the adaptive loop (Layer 6) have not begun.

### Named results

- **Conservation of algebraic multiplicity**: let `μ ≠ 0` be the only spectral value of a compact operator `T` in a closed disc. Every operator near `T` in norm then has finitely many spectral values in the open disc, whose generalized eigenspaces have total dimension equal to that of `μ`. The nearby operators need not be compact (Boffi, Theorem 9.1; [`eventually_sum_finrank_maxGenEigenspace_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/SpectralProjection.html#IsCompactOperator.eventually_sum_finrank_maxGenEigenspace_eq)).
- **No spurious modes**: a compact subset of the resolvent set lies in the resolvent sets of all nearby elements. No compactness is used ([`eventually_subset_resolventSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Spectrum.html#IsCompact.eventually_subset_resolventSet)).
- **The Prager–Synge identity**: for the weak solution of `-Δu = f` in `H¹₀(Ω)` and any flux with `div σ = f`, `‖∇u - ∇u_h‖² + ‖∇u + σ‖² = ‖∇u_h + σ‖²`. Hence the energy error is the least equilibrated bound ([`norm_sub_sq_add_norm_add_sq_eq_of_equilibrated`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/DirichletProblem/PragerSynge.html#TauCeti.PDE.norm_sub_sq_add_norm_add_sq_eq_of_equilibrated)).
- **The Rayleigh quotient error is quadratic**: `q(v) - λ = q(v - u) - λ ‖j(v - u)‖²` for an eigenvector `u` and `‖j v‖ = 1` ([`rayleigh_error_eq_quadratic`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/RayleighQuotientError.html#TauCeti.CompactFormPair.rayleigh_error_eq_quadratic)).
- **Pointwise convergence of solution operators is norm convergence**: this is Boffi's Proposition 7.6, with the hypothesis on the discrete operators. It rests on a Loewner-order lemma for positive operators dominated by a compact one ([`tendsto_norm_of_tendsto_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Variational/CompactFormPair/NormConvergence.html#TauCeti.CompactFormPair.tendsto_norm_of_tendsto_apply)).

### Notable definitions and infrastructure

- **Solution maps on closed subspaces**: [`IsSolutionMap`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Variational/CompactFormPair/SolutionMap.html#TauCeti.CompactFormPair.IsSolutionMap) comes with existence and uniqueness, compactness and Céa quasi-optimality. The error operator `j ∘ (S₀ - S)` is [positive](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Variational/CompactFormPair/NormConvergence.html#TauCeti.CompactFormPair.IsSolutionMap.isPositive_inclusion_comp_sub). All of the symmetric eigenvalue analysis rests on these maps.
- **Riesz idempotents of a disc**: the [Riesz idempotent of the spectrum inside a circle](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/HolomorphicFunctionalCalculus/Riesz/Continuity.html#TauCeti.rieszIdempotent_spectrumBallClopens) depends continuously on the operator, and its range is stable up to isomorphism. For a compact operator, the range at a nonzero point is the [generalized eigenspace](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/SpectralProjection.html#IsCompactOperator.range_rieszIdempotent_eq_maxGenEigenspace). This is the projection the Layer 2.2 rates are about.
- **The gap between subspaces**: [`directedGap`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Submodule/DistanceGap.html#Submodule.directedGap) is defined in normed spaces and agrees with the [projection gap](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Gap/Distance.html#Submodule.directedGap_eq_directedProjectionGap) in inner product spaces.

### Roadmap coverage

- **Layer 1 (partial).** Done: 1.1, 1.2, and the pointwise-suffices half of 1.3. Remaining: Boffi's Proposition 7.4 with `EigenConverges`, discrete eigenbases and `spanFirst`. None of these is in the tree.
- **Layer 2 (partial).** Done: all of 2.1. Remaining: all of 2.2. No `clusterSpace`, eigenspace-gap bound, ascent rate or arithmetic-mean bound is in the tree.
- **Layer 3 (partial).** Done: the Rayleigh identity. Remaining: the double-order bound, the eigenvector error, and all of 3.2.
- **Layer 5 (partial).** Done: 5.1, for exactly equilibrated fluxes. Remaining: the cell-mean bound of 5.2 and local equilibration.
- **Layer 7 (partial).** Done: both forms of Falk's estimate, [Γ-convergence of conforming discretizations](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/WeakSpace/GammaConvergence.html#TauCeti.tendstoGamma_piecewise_top_toWeakSpace), and convergence of almost minimizers. Remaining: the P1 obstacle problem.
- **Layers 4 and 6 (untouched).** Searches for residual indicators, data oscillation, the weighted-residual lemma, Dörfler marking and approximation classes found nothing in the tree.

## The frontier

- **Convergence is norm convergence (Boffi, Proposition 7.4).** This needs the definitions `EigenConverges`, `IsDiscreteEigenbasis` and `spanFirst`, then the equivalence with `‖T - T_n‖ → 0`. The positivity of the error operator is now proved. The min–max input comes from VariationalMethods §4.4.
- **Babuška–Osborn rates (Layer 2.2).** Define `clusterSpace` as the range of the Riesz idempotent of the disc, which is already available. Then prove the gap bound for generalized eigenspaces, the ascent-dependent eigenvalue rate, and the arithmetic-mean bound.
- **The double order of eigenvalue convergence.** The target is `λ_n^{(k)} ≤ λ^{(k)} + C δ(E, V_n)²`, given the gap and the Rayleigh identity. The eigenvector error also needs Layer 2.2 after complexification.
- **Guaranteed bound with cell means.** This adds the oscillation term to the exact-equilibration bound. Local equilibration needs the Raviart–Thomas spaces of MixedAndNonconformingFiniteElements.
- **The piecewise linear obstacle problem.** This is the last piece of Layer 7. It needs `obstacleSet`, `discreteObstacleSet` and the P1 interpolation rate from GalerkinMethodsAndLagrangeFiniteElements.
