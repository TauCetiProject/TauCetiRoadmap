<!--tauceti-status:v1 {"roadmap":"MCMCAsymptoticVariance","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the pathwise remark of 2.4: centred sums equal u(ω 0) − u(ω n) almost surely when σ²(f) = 0","state":"done"},{"id":"Layer 3","remaining":"the spectral representation remark of 3.2","state":"done"},{"id":"Layer 4","remaining":"4.3: optimality of the Metropolis acceptance, a corollary of Peskun's theorem","state":"partial"}],"readme_sha":"480802b47aa986fdb12e14577791b10de0ecbf32ce9b89b035db31a3a6348417","roadmap":"MCMCAsymptoticVariance","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: MCMCAsymptoticVariance

This file documents the status of the MCMCAsymptoticVariance roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline theorems are now proved: the Poisson equation, the limit `Var(S_n)/n → σ²(f)` from every initial law, the spectral bound, and Peskun's theorem. Layers 1, 2 and 3 are complete apart from two remarks: the pathwise form of the vanishing criterion (2.4) and the spectral representation (3.2). Layer 4 lacks only the Metropolis optimality corollary of 4.3.

### Named results

- **The variance of the sums** — for an irreducible finite chain, periodic or not, `Var(S_n)/n → σ²(f)` from every initial law ([`tendsto_variance_sum_div`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/VarianceGrowth.html#ProbabilityTheory.Kernel.Invariant.tendsto_variance_sum_div)). A quantitative form gives an error of at most `C (1 + √n)`, uniformly in the initial law ([`exists_abs_variance_sum_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/VarianceGrowth.html#ProbabilityTheory.Kernel.Invariant.exists_abs_variance_sum_sub_le)).
- **Peskun's theorem** — if `π` is stationary for `κ₁`, `κ₂` is reversible with respect to `π` with `1 − P₂ + Π` invertible, and `κ₁` moves between distinct states at least as often as `κ₂`, then `σ²(κ₁, f) ≤ σ²(κ₂, f)` for every `f` ([`asymptoticVariance_le_of_offDiag_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_le_of_offDiag_le)).
- **The spectral bound** — `σ²(f) ≤ (2/γ − 1) Var_π f` for every stationary probability, reversible or not, irreducible or not ([`asymptoticVariance_le_two_div_spectralGap_sub_one_mul_variance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_le_two_div_spectralGap_sub_one_mul_variance)).
- **The autocovariance series** — for an irreducible aperiodic chain, `σ²(f) = Var_π f + 2 Σ_{k ≥ 1} Cov(f(X_0), f(X_k))` under the stationary path law ([`hasSum_covariance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Autocovariance.html#ProbabilityTheory.Kernel.Invariant.hasSum_covariance)). The [switching chain](https://taucetiproject.org/docs/TauCeti/Examples/Probability/MarkovChain/Autocovariance.html#TauCeti.Examples.Autocovariance.not_summable_covariance_switchingChain) shows that aperiodicity cannot be dropped.
- **The Poisson equation and the Poisson formula** — when `1 − P + Π` is invertible, the solutions of `g − P g = f − E_π f` are exactly `Z f + c` ([`sub_transitionMatrix_mulVec_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.sub_transitionMatrix_mulVec_eq_iff)). Each solution computes `σ²(f) = Σ_x π(x) (g(x)² − (P g)(x)²)` ([`asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq)).

### Notable definitions and infrastructure

- **The fundamental matrix** `Z = (1 − P + Π)⁻¹ − Π` ([`fundamentalMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.fundamentalMatrix)) is now also known as a limit. For irreducible chains it is the [Cesàro limit](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix/Series.html#ProbabilityTheory.Kernel.Invariant.tendsto_cesaro_fundamentalMatrix) of the partial sums of `Σ_t (P^t − Π)`. For aperiodic chains it is [the sum of the series](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix/Series.html#ProbabilityTheory.Kernel.Invariant.hasSum_fundamentalMatrix). These limits connect the algebraic definition to the chain's behaviour over time.
- **The asymptotic variance** `σ²(f) = 2 ⟨f̄, Z f̄⟩_π − Var_π f` ([`asymptoticVariance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance)) also equals `2 E(Z f) − Var_π f` through the Dirichlet form, for every stationary probability. That identity drives the spectral bound, the variational formula and Peskun's theorem. The row-variance form gives nonnegativity and the [vanishing criterion](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_eq_zero_iff): `σ²(f) = 0` exactly on coboundaries along transitions.
- **Covariances of the stationary chain**: `Cov(f(X_n), g(X_{n+k}))` is computed as `Σ_x π{x} f̄(x) (P^k ḡ)(x)` ([`covariance_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Autocovariance.html#ProbabilityTheory.Kernel.Invariant.covariance_markovChainLaw)). This turns the probabilistic series of 2.3 into a matrix series.

### Roadmap coverage

- **Layer 1 is done.** The fundamental matrix and its identities (1.1), both sum forms (1.2) and the Poisson equation (1.3) are all proved.
- **Layer 2 is done** except for one remark. The definition and Poisson formula (2.1), the variance of the sums (2.2), the autocovariance series (2.3) and the vanishing criterion (2.4) are proved. A search found no declaration for the pathwise consequence in 2.4, that the centred sums equal `u(ω 0) − u(ω n)` almost surely.
- **Layer 3 is done.** The Dirichlet-form identity, the spectral bound and the variational formula are proved. The spectral representation, which the README treats as a remark, is not.
- **Layer 4 is partial.** The ordering by Dirichlet forms (4.1) and Peskun's theorem (4.2) are proved. The Metropolis optimality corollary of 4.3 has not been found in the tree.

## The frontier

- **Metropolis optimality (4.3).** This is a short deduction from Peskun's theorem. Metropolis–Hastings kernels and a reversibility criterion are already in the tree ([`isReversible_metropolisHastings_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Metropolis/Hastings.html#ProbabilityTheory.Kernel.isReversible_metropolisHastings_iff)). What remains is the off-diagonal comparison `κ x {y} ≤ M x {y}` for reversible `κ` dominated by the proposal, followed by an application of 4.2.
- **The pathwise vanishing criterion (2.4).** When `σ²(f) = 0`, show that `S_n − n E_π f = u(ω 0) − u(ω n)` almost surely under the path law. The coboundary `u` is already provided by the vanishing criterion.
- **The spectral representation (3.2 remark).** For reversible chains, `σ²(f) = Σ (1 + l)/(1 − l) ⟨f, φ⟩_π²`, with equality in the spectral bound exactly for eigenfunctions of `1 − γ`. This needs the orthonormal eigenbasis of MarkovChainMixing 2.1.
