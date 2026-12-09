<!--tauceti-status:v1 {"roadmap":"MCMCAsymptoticVariance","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: the Cesàro limit of the partial sums of P^t − Π to Z, and the series for aperiodic chains","state":"partial"},{"id":"Layer 2","remaining":"2.2 Var(S_n)/n → σ²(f), 2.3 the autocovariance series, 2.4 the characterisation of σ²(f) = 0","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"3aa5d859e0480e3d3fae9b7c543cf61e72fd2aeb48d6401eb29f8d7fa4557dcd","roadmap":"MCMCAsymptoticVariance","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: MCMCAsymptoticVariance

This file documents the status of the MCMCAsymptoticVariance roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core is in place: the fundamental matrix, the Poisson equation and the definition of the asymptotic variance with its Poisson formula (1.1, 1.3 and 2.1). The probabilistic statements of Layers 1 and 2 have not landed: the series for `Z`, the limit of `Var(S_n)/n`, the autocovariances and the vanishing criterion. The Dirichlet-form and comparison layers (3 and 4) have not begun.

### Named results

- **The Poisson formula** — for a stationary probability `π` with `1 − P + Π` invertible, any solution `g` of `g − P g = f − E_π f` gives `σ²(f) = Σ_x π(x) (g(x)² − (P g)(x)²)`, so the right side does not depend on which solution is chosen ([`asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq)).
- **The Poisson equation** — when `1 − P + Π` is invertible, the solutions of `g − P g = f − E_π f` are exactly the functions `Z f + c` with `c` constant ([`sub_transitionMatrix_mulVec_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.sub_transitionMatrix_mulVec_eq_iff)).
- **Solvability of the Poisson equation** — `g − P g = h` has a solution exactly when `h` has `π`-mean zero ([`exists_sub_transitionMatrix_mulVec_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PoissonEquation.html#ProbabilityTheory.Kernel.exists_sub_transitionMatrix_mulVec_eq_iff)).
- **Invertibility of `1 − P + Π`** — for an irreducible Markov kernel and a nonzero finite measure, this matrix is invertible, which turns every hypothesis above into plain irreducibility ([`isUnit_one_sub_transitionMatrix_add_stationaryMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.isUnit_one_sub_transitionMatrix_add_stationaryMatrix)).
- **The maximum principle** — the functions fixed by the transition matrix of an irreducible chain on a finite state space are exactly the constants ([`transitionMatrix_mulVec_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.transitionMatrix_mulVec_eq_self_iff)).

### Notable definitions and infrastructure

- **The fundamental matrix** `Z = (1 − P + Π)⁻¹ − Π`, with its two-sided inverse identities `(1 − P) Z = Z (1 − P) = 1 − Π`, zero row sums and `π Z = 0`, and the junk value `−Π` where the matrix is singular, as the README's conventions prescribe ([`fundamentalMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/FundamentalMatrix.html#ProbabilityTheory.Kernel.fundamentalMatrix)).
- **The asymptotic variance** `σ²(f) = 2 ⟨f̄, Z f̄⟩_π − Var_π f`, together with the Aldous–Fill quadratic form, the row-variance form that gives `σ²(f) ≥ 0`, and the lazy chain value `2 σ²(f) + Var_π f` ([`asymptoticVariance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/AsymptoticVariance.html#ProbabilityTheory.Kernel.asymptoticVariance)).
- **Transition and stationary matrices** as real matrices tied to kernels: composition is matrix multiplication, invariance of `π` is a fixed row vector, `P Π = Π P = Π Π = Π` and `(P − Π)^t = P^t − Π`. This is the dictionary that every later matrix argument uses ([`transitionMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#ProbabilityTheory.Kernel.transitionMatrix), [`stationaryMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#MeasureTheory.Measure.stationaryMatrix)).

### Roadmap coverage

Layer 1 is partial: 1.1 (the fundamental matrix and its API) and 1.3 (the Poisson equation) are done, while 1.2, the Cesàro limit `Σ_{t<n} (1 − t/n)(P^t − Π) → Z` and the series for aperiodic chains, has not landed. Layer 2 is partial: 2.1 is done in full, including the quadratic form, the Poisson formula, invariance under constants, scaling, nonnegativity and the lazy chain. Nothing from 2.2 (the variance of the sums), 2.3 (autocovariances) or 2.4 (vanishing) has landed. Layers 3 and 4 are untouched.

## The frontier

- **The variance of the sums (2.2)** — prove `Var(S_n)/n → σ²(f)` under `markovChainLaw ν κ` from every initial law, with no aperiodicity assumption. The Poisson solution `Z f` and the Poisson formula supply the martingale decomposition; the Cesàro convergence of occupation frequencies from MarkovChainsAndRenewal is the outside input.
- **When the asymptotic variance vanishes (2.4)** — `σ²(f) = 0` exactly when `f̄` is a coboundary along the transitions. The row-variance form of the Poisson formula already does most of the work; what remains is positivity of `π` for irreducible chains and the pathwise consequence.
- **The Dirichlet form of the Poisson solution (3.1)** — `σ²(f) = 2 E(Z f) − Var_π f`, for every chain with stationary law `π`, including the singular case. This needs the Dirichlet form of MarkovChainMixing 2.4 with matching normalizations, and it opens the spectral bound (3.2) and the variational formula (3.3).
- **The fundamental matrix as a sum (1.2)** — the Cesàro limit for every irreducible chain and `Σ_t (P^t − Π) = Z` for aperiodic ones. This depends on MarkovChainsAndRenewal 2.3, 2.4, 3.2 and 3.5, and it is the prerequisite for the autocovariance series (2.3).
- **Peskun's theorem (4.2)** — reachable only after 3.1 and 3.3, through the Dirichlet-form ordering of 4.1.
