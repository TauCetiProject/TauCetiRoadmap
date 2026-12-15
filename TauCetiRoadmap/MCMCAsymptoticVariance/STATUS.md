<!--tauceti-status:v1 {"roadmap":"MCMCAsymptoticVariance","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: Z as a Cesàro or convergent sum of P^t − Π","state":"partial"},{"id":"Layer 2","remaining":"2.2 Var(S_n)/n → σ²(f), 2.3 autocovariances, 2.4 when σ²(f) = 0","state":"partial"},{"id":"Layer 3","remaining":"the spectral representation remark of 3.2","state":"done"},{"id":"Layer 4","remaining":"4.3: Metropolis optimality","state":"partial"}],"readme_sha":"480802b47aa986fdb12e14577791b10de0ecbf32ce9b89b035db31a3a6348417","roadmap":"MCMCAsymptoticVariance","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: MCMCAsymptoticVariance

This file documents the status of the MCMCAsymptoticVariance roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headline theorems are proved: the Poisson equation, the spectral bound and Peskun's theorem. They rest on the algebraic core of Layers 1 and 2 and on the Dirichlet-form layer. The probabilistic half has not begun: the sum formula for the fundamental matrix, the limit `Var(S_n)/n → σ²(f)`, autocovariances and the vanishing criterion.

### Named results

- **Peskun's theorem.** If `π` is stationary for `κ₁`, `κ₂` is reversible with respect to `π` with `1 − P₂ + Π` invertible (for instance irreducible), and `κ₁` moves between distinct states at least as often as `κ₂`, then `σ²(κ₁, f) ≤ σ²(κ₂, f)` for every `f`. It follows from the ordering by Dirichlet forms ([`asymptoticVariance_le_of_offDiag_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_le_of_offDiag_le), [`asymptoticVariance_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_le_of_dirichletForm_le)).
- **The spectral bound.** `σ²(f) ≤ (2/γ − 1) Var_π f` for every stationary probability, reversible or not, irreducible or not ([`asymptoticVariance_le_two_div_spectralGap_sub_one_mul_variance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_le_two_div_spectralGap_sub_one_mul_variance)).
- **The variational formula.** For a reversible chain with `1 − P + Π` invertible, `(σ²(f) + Var_π f)/2` is the maximum of `2 ⟨f̄, g⟩_π − E(g)` over all `g`, and the Poisson solution `Z f` attains it ([`IsReversible.isGreatest_range_two_mul_sum_sub_dirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.IsReversible.isGreatest_range_two_mul_sum_sub_dirichletForm)).
- **The asymptotic variance through the Dirichlet form.** `σ²(f) = 2 E(Z f) − Var_π f` for every stationary probability, including the case where `1 − P + Π` is singular ([`asymptoticVariance_eq_two_mul_dirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_eq_two_mul_dirichletForm)).
- **The Poisson equation and the Poisson formula.** When `1 − P + Π` is invertible, the solutions of `g − P g = f − E_π f` are exactly `Z f + c` ([`sub_transitionMatrix_mulVec_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.sub_transitionMatrix_mulVec_eq_iff)), and every solution computes `σ²(f) = Σ_x π(x) (g(x)² − (P g)(x)²)` ([`asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq)).

### Notable definitions and infrastructure

- **The fundamental matrix** `Z = (1 − P + Π)⁻¹ − Π` has the inverse identities `(1 − P) Z = Z (1 − P) = 1 − Π`. Where `1 − P + Π` is singular it sends every function to a constant, which lets the Layer 3 identities hold without an irreducibility hypothesis ([`fundamentalMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.fundamentalMatrix)).
- **The asymptotic variance** is defined as `σ²(f) = 2 ⟨f̄, Z f̄⟩_π − Var_π f`. It comes with the row-variance form that gives `σ²(f) ≥ 0` and with the lazy chain value ([`asymptoticVariance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance)).
- **Transition and stationary matrices** are real matrices attached to kernels, satisfying `P Π = Π P = Π Π = Π`. ([`transitionMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#ProbabilityTheory.Kernel.transitionMatrix), [`stationaryMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#MeasureTheory.Measure.stationaryMatrix)).

### Roadmap coverage

Layer 3 is done: 3.1, 3.2 and 3.3 are proved in the generality the README asks for. The only gap is the spectral representation of `σ²(f)` through an eigenbasis, which 3.2 records as a remark rather than a target. Layer 4 is partial: 4.1 and 4.2 are proved, but 4.3, the Metropolis optimality corollary, has not landed, although the README also phrases it as a remark. Layers 1 and 2 are partial. 1.1, 1.3 and 2.1 are done, but 1.2 (the fundamental matrix as a Cesàro or convergent sum), 2.2 (the variance of the sums), 2.3 (autocovariances) and 2.4 (when `σ²(f)` vanishes) have not landed.

## The frontier

- **The variance of the sums (2.2).** Prove `Var(S_n)/n → σ²(f)` under the path law from every initial law, with no aperiodicity assumption. The Poisson solution and the Poisson formula supply the martingale decomposition. The outside input is the Cesàro convergence of occupation frequencies from MarkovChainsAndRenewal.
- **When the asymptotic variance vanishes (2.4).** Show that `σ²(f) = 0` exactly when `f̄` is a coboundary along the transitions. The row-variance form already does most of the work.
- **Metropolis optimality (4.3).** This is a short consequence of Peskun's theorem. It needs the Metropolis–Hastings kernel and its stationarity from MathematicalStatisticsFoundations 9.4.
- **The fundamental matrix as a sum (1.2).** Prove the Cesàro limit for every irreducible chain and `Σ_t (P^t − Π) = Z` for aperiodic ones. This depends on convergence results from MarkovChainsAndRenewal and is the prerequisite for the autocovariance series (2.3).
- **The spectral representation (3.2 remark).** For irreducible reversible chains, prove `σ²(f) = Σ (1 + l)/(1 − l) ⟨f, φ⟩_π²` over the non-unit eigenvalues, with its equality case. This needs the orthonormal eigenbasis of MarkovChainMixing 2.1.
