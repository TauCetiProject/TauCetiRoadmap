<!--tauceti-status:v1 {"roadmap":"SpectralSparsification","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cut comparison under ε-approximation (1.2) and the effective-resistance bounds (1.3)","state":"partial"},{"id":"Layer 2","remaining":"resistance through any grounding (2.1) and the sampling theorem (2.2), which needs RandomMatrices' matrix Bernstein inequality","state":"untouched"},{"id":"Layer 3","remaining":"linear-size isotropic reweighting (3.5) and twice-Ramanujan network sparsifiers (3.6)","state":"partial"}],"readme_sha":"78c23f1f609fbb16d66618dc168b87cb660bab98e646af214e9634b3997e3849","roadmap":"SpectralSparsification","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: SpectralSparsification

This file documents the status of the SpectralSparsification roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In Layer 3, the Batson–Spielman–Srivastava barrier machinery is complete up to and including the joint barrier step. Neither twice-Ramanujan theorem is proved yet. Layer 1 has its definitions, network reweighting and `ε`-approximation, but not the comparisons of cuts and effective resistances. Layer 2, the effective-resistance sampling theorem, has not begun.

### Named results

- **Moving both barriers** — for vectors in isotropic position and a matrix strictly between barriers `l` and `u`, if the potentials satisfy the BSS budget inequality, then some vector `vᵢ` and some `t > 0` let both barriers advance with neither potential rising. This is BSS Lemma 3.5, the step the linear-size construction iterates ([`Matrix.exists_barrier_step`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.exists_barrier_step)).
- **The lower costs of an isotropic family** — the lower barrier costs of an isotropic family sum to at least `1/δ − Φ_l(A)`. This is BSS Claim 3.6, the estimate that makes the joint step possible ([`Matrix.le_sum_lowerBarrierCost`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.le_sum_lowerBarrierCost)). Its upper counterpart is `Σᵢ U_A(vᵢ) ≤ 1/δ + Φ^u(A)` ([`Matrix.sum_upperBarrierCost_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.sum_upperBarrierCost_le)).
- **The upper and lower barrier shifts** — a single rank-one update moves one barrier by `δ` without raising its potential: the upper one when `t U_A(v) ≤ 1` (for every real `t`), the lower one when `Φ_l(A) ≤ 1/δ`, `t ≥ 0` and `t L_A(v) ≥ 1`. These are BSS Lemmas 3.3 and 3.4 ([`Matrix.upperPotential_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.upperPotential_add_le), [`Matrix.lowerPotential_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.lowerPotential_add_le)).
- **Weighted trace Cauchy–Schwarz** — for real positive semidefinite `P` and any square `N`, `tr (P N)² ≤ tr P · tr (Nᴴ P N)` ([`Matrix.PosSemidef.sq_trace_mul_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Trace.html#Matrix.PosSemidef.sq_trace_mul_le)).
- **The trace form of the Sherman–Morrison formula** — `tr (A + u vᵀ)⁻¹ = tr A⁻¹ − vᵀ A⁻² u / (1 + vᵀ A⁻¹ u)`. This is the computation behind both barrier shifts ([`Matrix.trace_inv_add_vecMulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement.html#Matrix.trace_inv_add_vecMulVec)).

### Notable definitions and infrastructure

- **The barrier potentials and costs** — `Φ^u(A) = tr (u I − A)⁻¹` and `Φ_l(A) = tr (A − l I)⁻¹`, with the costs `U_A(v)` and `L_A(v)` that decide which vector to add ([`Matrix.upperPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.upperPotential), [`Matrix.lowerPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.lowerPotential)). They carry the whole deterministic construction.
- **Spectral approximation of networks** — `H` is an `ε`-approximation of `N` when `(1 − ε) L_N ⪯ L_H ⪯ (1 + ε) L_N` ([`TauCeti.SpectralSparsification.IsApprox`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SpectralSparsification/Network.html#TauCeti.SpectralSparsification.IsApprox)). Together with reweighting on unordered pairs ([`TauCeti.ElectricalNetwork.reweight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Basic.html#TauCeti.ElectricalNetwork.reweight)), this is the language Layers 1 and 2 and theorem 3.6 are stated in. So far only uniform rescaling is shown to give an approximation.
- **Isotropic averaging** — for `Σᵢ vᵢ vᵢᵀ = I`, `Σᵢ vᵢᵀ X vᵢ = tr X` ([`Matrix.sum_dotProduct_mulVec_eq_trace`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/DotProduct.html#Matrix.sum_dotProduct_mulVec_eq_trace)). This identity turns statements about single vectors into statements about traces.

### Roadmap coverage

Layer 3 is partial. 3.1 through 3.4 (potentials and costs, the upper, lower and joint barrier steps) are done; 3.5 (linear-size reweighting in isotropic position) and 3.6 (twice-Ramanujan sparsifiers of networks) are not. Layer 1 is partial. 1.1 is in place: `IsApprox` and the reweighting exist, the latter in the electrical-network library. A search of the tree index finds nothing for 1.2 (cuts) or 1.3 (effective resistances). Layer 2 is untouched. Neither the grounding-independent resistance formula (2.1) nor the sampling theorem (2.2) appears in the index, although the invertibility of the grounded Laplacian on a connected network, step 1 of 2.1, is already supplied by the electrical-network library.

## The frontier

- **Linear-size reweighting in isotropic position (3.5)** — run the joint step `⌈dn⌉` times from `A = 0` with the route's explicit parameters, and show `u_Q/l_Q ≤ κ_d`. Every ingredient it needs is now proved.
- **Cuts under approximation (1.2)** — evaluate the two Loewner inequalities of `IsApprox` at the indicator of `S`, whose Laplacian form is the cut weight. Nothing blocks it.
- **Effective resistances under approximation (1.3)** — compare Dirichlet energies function by function, using Dirichlet's principle from ElectricalNetworksAndRandomWalks. The first step is showing that `H` is connected.
- **Twice-Ramanujan sparsifiers of networks (3.6)** — whiten the edge vectors by the nonzero spectrum of `L_N` and apply 3.5. This waits on 3.5.
- **The sampling theorem (2.1, 2.2)** — the grounded formula for resistance comes first. The theorem then consumes the matrix Bernstein inequality of RandomMatrices 2.6, and no `matrix_bernstein` appears in the tree index, so that prerequisite looks open.
