<!--tauceti-status:v1 {"roadmap":"SpectralSparsification","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"the joint barrier step (3.4), linear-size isotropic reweighting (3.5) and twice-Ramanujan network sparsifiers (3.6)","state":"partial"}],"readme_sha":"78c23f1f609fbb16d66618dc168b87cb660bab98e646af214e9634b3997e3849","roadmap":"SpectralSparsification","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SpectralSparsification

This file documents the status of the SpectralSparsification roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In Layer 3, the barrier potentials and the single-step upper and lower barrier shifts of Batson, Spielman and Srivastava are proved. The joint barrier step and both twice-Ramanujan theorems have not begun. This is the roadmap's first report, and the supplied material says nothing about Layers 1 and 2, so their state is not established here.

### Named results

- **The upper barrier shift** — if `u I − A` is positive definite and `δ > 0`, then adding `t v vᵀ` with `t U_A(v) ≤ 1` keeps `(u + δ) I − (A + t v vᵀ)` positive definite without raising the upper potential. This is BSS Lemma 3.3, here for every real `t`, not only positive ones ([`Matrix.upperPotential_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.upperPotential_add_le)).
- **The lower barrier shift** — if `A − l I` is positive definite, `Φ_l(A) ≤ 1/δ`, `t ≥ 0` and `t L_A(v) ≥ 1`, then the lower barrier can move to `l + δ` without raising the lower potential. This is BSS Lemma 3.4 ([`Matrix.lowerPotential_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.lowerPotential_add_le)).
- **The trace form of the Sherman–Morrison formula** — `tr (A + u vᵀ)⁻¹ = tr A⁻¹ − vᵀ A⁻² u / (1 + vᵀ A⁻¹ u)`. This is the computation behind both shifts ([`Matrix.trace_inv_add_vecMulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement.html#Matrix.trace_inv_add_vecMulVec)), with a companion for rank-one downdates ([`Matrix.trace_inv_sub_smul_vecMulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SchurComplement.html#Matrix.trace_inv_sub_smul_vecMulVec)).
- **Positive definiteness under rank-one downdates** — for real positive definite `M`, the matrix `M − t v vᵀ` is positive definite exactly when `t vᵀ M⁻¹ v < 1` ([`Matrix.PosDef.sub_smul_vecMulVec_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/RankOne.html#Matrix.PosDef.sub_smul_vecMulVec_iff)).

### Notable definitions and infrastructure

- **The barrier potentials** — `Φ^u(A) = tr (u I − A)⁻¹` and `Φ_l(A) = tr (A − l I)⁻¹` ([`Matrix.upperPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.upperPotential), [`Matrix.lowerPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.lowerPotential)). Results on their positivity and strict monotonicity in the barrier, and the fact that [a bounded lower potential keeps the spectrum at least `l + δ`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.posSemidef_sub_add_smul_one_of_lowerPotential_le), are the estimates the joint step will use.
- **The barrier costs** — `U_A(v)` and `L_A(v)` ([`Matrix.upperBarrierCost`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.upperBarrierCost), [`Matrix.lowerBarrierCost`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BarrierPotential.html#Matrix.lowerBarrierCost)). These are the quantities the joint step compares when it chooses a vector.

### Roadmap coverage

Layer 3 is partial: 3.1 (the potentials and costs), 3.2 (the upper shift) and 3.3 (the lower shift) are done, and 3.4 (the joint step), 3.5 (linear-size reweighting in isotropic position) and 3.6 (twice-Ramanujan sparsifiers of networks) are untouched. Layers 1 (approximation, cuts and effective resistances) and 2 (grounding-independent effective resistance and the Spielman–Srivastava sampling theorem) are unassessed. Nothing for them landed in this window, and no earlier report records their state.

## The frontier

- **The joint barrier step (3.4)** — prove `exists_barrier_step`. Isotropy gives `Σᵢ vᵢᵀ X vᵢ = tr X`, and with it `Σᵢ U_A(vᵢ) ≤ 1/δ_U + ε_U`. BSS Claim 3.6, a Cauchy–Schwarz estimate in the eigenvalues, gives `Σᵢ L_A(vᵢ) ≥ 1/δ_L − ε_L`. Some `vᵢ` then has `L_A(vᵢ) ≥ U_A(vᵢ) > 0`, and the two shifts now in place finish the step with `t = 1/U_A(vᵢ)`.
- **Linear-size reweighting in isotropic position (3.5)** — iterate the joint step `⌈dn⌉` times from `A = 0` with the explicit parameters of the route, and check that `u_Q/l_Q ≤ κ_d`. This waits on 3.4.
- **Twice-Ramanujan sparsifiers of networks (3.6)** — whiten the edge vectors by the nonzero part of the Laplacian's spectrum and apply 3.5. This needs 3.5 and the network reweighting of 1.1, whose status is not established here.
- **Layers 1 and 2** — approximation with its preservation of cuts and resistances, and the sampling theorem, which consumes the matrix Bernstein inequality from RandomMatrices. The next report should establish what, if anything, already exists for them.
