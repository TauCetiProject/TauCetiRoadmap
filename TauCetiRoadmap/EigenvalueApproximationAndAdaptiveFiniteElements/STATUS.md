<!--tauceti-status:v1 {"roadmap":"EigenvalueApproximationAndAdaptiveFiniteElements","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Boffi Prop. 7.4: eigenConverges_iff_tendsto_norm, with EigenConverges, discrete eigenbases and spanFirst","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"all of 3.2: eigenvalue and H¹/L² eigenfunction rates for the Dirichlet Laplacian with Lagrange elements","state":"partial"},{"id":"Layer 4","remaining":"weighted-residual lemma, residual indicator and data oscillation, reliability and local efficiency; only the residual error representation is in","state":"partial"},{"id":"Layer 5","remaining":"local Raviart–Thomas flux equilibration (exists_equilibratedFlux)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the piecewise linear obstacle problem (exists_obstacle_P1_rate)","state":"partial"}],"readme_sha":"03872d68023fdf92156356cb7f5dbebd9d7a2c8384789b2944022d9d40faf792","roadmap":"EigenvalueApproximationAndAdaptiveFiniteElements","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: EigenvalueApproximationAndAdaptiveFiniteElements

This file documents the status of the EigenvalueApproximationAndAdaptiveFiniteElements roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Babuška–Osborn theory of Layer 2 is complete. So is the abstract symmetric theory of 3.1: the double order of eigenvalues, the eigenvector error and the Rayleigh identity. Layers 1, 5 and 7 each lack one headline. Layer 4 has only the residual representation of the error, the Dirichlet Laplacian rates of 3.2 have not begun, and the adaptive loop of Layer 6 is untouched.

### Named results

- **The double order of eigenvalue convergence** — under norm convergence of the solution operators, `λ_n^{(k)} ≤ λ^{(k)} + C δ(E, V_n)²` eventually, with `E` the eigenspace of `λ^{(k)}` (Boffi, Theorem 9.12; [`rayleighMinMax_le_add_sq_directedGap`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/DoubleOrder.html#TauCeti.CompactFormPair.rayleighMinMax_le_add_sq_directedGap)).
- **The eigenvector error of a Galerkin method** — each eigenvector of a cluster is approximated by the span of the matching discrete eigenvectors to within `C δ(E, V_n) ‖u‖` (Boffi, Theorem 9.13; [`exists_mem_span_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/EigenvectorError.html#TauCeti.CompactFormPair.exists_mem_span_norm_sub_le)).
- **The eigenvalue error and the ascent** — for a norm-convergent approximation of a compact operator on a complex Banach space, an eigenvalue `μ ≠ 0` of ascent `α` is approximated to order `‖(T - T_n)|_{G_μ}‖^{1/α}`. The [weighted arithmetic mean](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/SpectralApproximation.html#IsCompactOperator.exists_eventually_norm_sub_inv_finrank_mul_finsum_le) of the nearby eigenvalues converges to first order (Boffi, Theorems 9.5 and 9.7; [`exists_eventually_norm_sub_le_rpow_inv`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/SpectralApproximation.html#IsCompactOperator.exists_eventually_norm_sub_le_rpow_inv)).
- **Conservation of algebraic multiplicity** — near an isolated nonzero eigenvalue `μ` of a compact `T`, every operator close to `T` in norm has finitely many eigenvalues in the disc, and their generalized eigenspaces have total dimension equal to that of `μ`. The nearby operators need not be compact (Boffi, Theorem 9.1; [`eventually_sum_finrank_maxGenEigenspace_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/SpectralProjection.html#IsCompactOperator.eventually_sum_finrank_maxGenEigenspace_eq)).
- **The guaranteed upper bound with cell means** — if `div σ` has the cell means of `f`, the energy error is bounded by the flux defect plus a `h_K/π` oscillation term, with no unknown constant. It extends the [Prager–Synge identity](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/DirichletProblem/PragerSynge.html#TauCeti.PDE.norm_sub_sq_add_norm_add_sq_eq_of_equilibrated) (Ern–Guermond II, Lemma 52.13; [`norm_gradient_sub_le_of_cellMeans`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/EquilibratedFlux.html#TauCeti.SimplicialMesh.norm_gradient_sub_le_of_cellMeans)).

### Notable definitions and infrastructure

- **Solution maps on closed subspaces.** [`IsSolutionMap`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Variational/CompactFormPair/SolutionMap.html#TauCeti.CompactFormPair.IsSolutionMap) comes with existence, uniqueness, compactness and Céa's lemma. Norm convergence of the solution operators in `L(H)` [gives norm convergence of the maps into `V`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/SolutionOperatorConvergence.html#TauCeti.CompactFormPair.tendsto_solutionMap_of_tendsto_norm).
- **Cluster spaces.** The [cluster space](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/ClusterSpace.html#ContinuousLinearMap.clusterSpace) collects the generalized eigenspaces for the spectral values in a region. It is identified with the range of a Riesz idempotent, and that identification is what turns the continuity of Riesz idempotents into the [gap bound for generalized eigenspaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/SpectralProjection.html#IsCompactOperator.exists_eventually_gap_maxGenEigenspace_clusterSpace_le).
- **Green's formula on a mesh.** [Green's formula on a simplicial mesh](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Green.html#TauCeti.SimplicialMesh.sum_setIntegral_trace_fderiv_mul_eq_sub) for Sobolev test functions yields the [residual representation of the Galerkin error](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Residual/Representation.html#TauCeti.SimplicialMesh.energyFormH1_sub_eq_sum_sub_of_ae_eq_polynomialEvalₗ), the starting point for residual reliability.

### Roadmap coverage

- **Layer 2 (done).** No spurious modes, conservation of multiplicity, the gap of generalized eigenspaces, the ascent rate and the arithmetic mean are all in the tree.
- **Layer 1 (partial).** 1.1, 1.2 and Boffi's Proposition 7.6 are done, and so is [convergence of the Ritz values under norm convergence](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Eigenvalue/RitzValueConvergence.html#TauCeti.CompactFormPair.tendsto_rayleighMinMax_of_tendsto_norm). The tree has no `EigenConverges`, discrete eigenbases or `spanFirst`, and so no Proposition 7.4.
- **Layer 3 (partial).** 3.1 is done. Nothing of 3.2, the Dirichlet Laplacian with Lagrange elements, is in the tree.
- **Layer 5 (partial).** Prager–Synge and the cell-mean guaranteed bound are done. Local Raviart–Thomas flux equilibration is missing.
- **Layer 7 (partial).** Both forms of Falk's estimate, Γ-convergence of conforming discretizations and almost minimizers are done. The piecewise linear obstacle problem is missing.
- **Layer 4 (partial).** Only groundwork is in: Green's formula and the residual representation. The weighted-residual lemma, `residualIndicatorSq`, `dataOsc`, reliability and efficiency are not in the tree.
- **Layer 6 (untouched).** No contraction lemma, Dörfler marking or approximation class is in the tree.

## The frontier

- **Residual reliability and efficiency (4.2).** The error representation is in place. What remains is the weighted-residual lemma of 4.1, the indicator with facet jumps and data oscillation, and the two bounds. These need the Scott–Zhang and discrete trace estimates of GalerkinMethodsAndLagrangeFiniteElements.
- **Convergence is norm convergence (Boffi, Proposition 7.4).** Define `EigenConverges`, `IsDiscreteEigenbasis` and `spanFirst`, then prove the equivalence with `‖T - T_n‖ → 0`. Ritz-value convergence is already proved.
- **Dirichlet eigenvalue rates for Lagrange elements (3.2).** The rates `h^{2s}` for eigenvalues and `h^s` and `h^{s+1}` for eigenfunctions follow from 3.1 once `δ(E, V_n) ≤ C h^s` is derived from Scott–Zhang. The `L²` rate also needs the Aubin–Nitsche bound.
- **Local flux equilibration (5.2).** This needs a Raviart–Thomas flux whose divergence matches the `P_l` moments of `f`, together with its local efficiency bound over vertex patches.
- **The piecewise linear obstacle problem (7.1).** It needs `obstacleSet`, `discreteObstacleSet` and the P1 interpolation rate.
