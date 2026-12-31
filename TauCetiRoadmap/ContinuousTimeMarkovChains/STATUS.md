<!--tauceti-status:v1 {"roadmap":"ContinuousTimeMarkovChains","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: a stochastic semigroup continuous at 0 is exp(tQ) for a unique Q-matrix","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.2: Kolmogorov's cycle criterion for irreducible Metzler matrices","state":"partial"}],"readme_sha":"7dd605626effbf5b8b901b38fcf0daafd76fabdd8542231633d5ef02f8b02b4b","roadmap":"ContinuousTimeMarkovChains","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: ContinuousTimeMarkovChains

This file documents the status of the ContinuousTimeMarkovChains roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 4 are done. They cover the positivity theorems for `exp(tB)` and `exp(tQ)`, uniformization, and the full equilibrium theory of an irreducible Q-matrix, including convergence to the stationary law. Layers 2 and 5 are each done except for one target: the identification of continuous stochastic semigroups with exponentials of Q-matrices, and Kolmogorov's cycle criterion.

### Named results

- **Convergence to equilibrium** — for an irreducible Q-matrix and a stationary vector `π` summing to one, `exp(tQ)_ij → π_j` as `t → ∞`, with no aperiodicity hypothesis ([`Matrix.IsQMatrix.tendsto_exp_smul_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Equilibrium.html#Matrix.IsQMatrix.tendsto_exp_smul_apply)).
- **The stationary law of an irreducible Q-matrix** — on a nonempty set of states there is exactly one probability vector `π` with `πQ = 0` ([`Matrix.IsQMatrix.existsUnique_stationary`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/StationaryLaw.html#Matrix.IsQMatrix.existsUnique_stationary)). Its entries are strictly positive, and [the Markov chain tree theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/StationaryLaw.html#Matrix.IsQMatrix.stationary_iff_eq_arborescenceSum_div) expresses it through arborescence sums.
- **The positivity theorem for Metzler matrices** — `exp(tB)` has nonnegative entries for every `t ≥ 0` exactly when the off-diagonal entries of `B` are nonnegative ([`Matrix.exp_smul_nonneg_iff_isMetzler`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.exp_smul_nonneg_iff_isMetzler)). Hence `exp(tQ)` is stochastic for all `t ≥ 0` exactly when `Q` is a Q-matrix ([`Matrix.exp_smul_mem_rowStochastic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.exp_smul_mem_rowStochastic_iff)).
- **The uniformization identity** — for every rate `r ≠ 0`, `exp(tQ)` is the Poisson mixture `Σₖ e^(−rt)(rt)ᵏ/k! · Kᵏ` of powers of `K = 1 + r⁻¹Q` ([`Matrix.hasSum_uniformized_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Uniformization.html#Matrix.hasSum_uniformized_pow)).
- **Uniqueness for the Kolmogorov equations** — a matrix function whose derivative within `[0, ∞)` is `P(t)Q` equals `P(0) exp(tQ)` for `t ≥ 0` ([`Matrix.eq_mul_exp_smul_of_hasDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Kolmogorov.html#Matrix.eq_mul_exp_smul_of_hasDerivWithinAt)). The backward equation has [the mirror statement](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Kolmogorov.html#Matrix.eq_exp_smul_mul_of_hasDerivWithinAt).

### Notable definitions and infrastructure

- **Q-matrices** ([`Matrix.IsQMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.IsQMatrix)) are Metzler matrices with zero row sums. Together with [irreducible generators](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Communication.html#Matrix.IsIrreducibleGenerator), defined through the leads-to relation, they are the standing hypotheses of every later layer.
- **The uniformized matrix** ([`Matrix.uniformized`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.uniformized)) is how discrete-time tools reach continuous time. Its fixed row vectors are the stationary vectors of `Q`, and the stationary law is obtained through it.
- **Detailed balance** ([`Matrix.HasDetailedBalance`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/DetailedBalance.html#Matrix.HasDetailedBalance)) holds for `Q` exactly when it holds for every `exp(tQ)` with `t ≥ 0` ([`Matrix.detailedBalance_iff_forall_exp_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/DetailedBalance.html#Matrix.detailedBalance_iff_forall_exp_smul)). This is the language in which the cycle criterion would be stated.

### Roadmap coverage

Layers 1, 3 and 4 are done. Layer 1 covers 1.1–1.3 and Layer 3 covers 3.1. Layer 4 covers 4.1–4.4: stationary vectors, positivity of transition probabilities, the stationary law and convergence to it. The two-state generator is worked out completely as an example, including its closed-form exponential and its limit. Layer 2 is partial. 2.1, uniqueness for the forward and backward equations, is done. 2.2, the identification of continuous stochastic semigroups, has nothing in the tree. Layer 5 is partial. 5.1 is done, including the fact that weights in detailed balance are stationary. 5.2, Kolmogorov's criterion, has nothing in the tree.

## The frontier

- **Kolmogorov's cycle criterion (5.2)**: for an irreducible Metzler matrix, show that positive detailed-balance weights exist exactly when every closed walk has the same rate product as its reverse. It needs only Layer 1 and the detailed-balance API of 5.1, both of which are in place. The proof is combinatorial: build the weights as products of rates along chains from a base state.
- **Continuous stochastic semigroups (2.2)**: show that a stochastic semigroup continuous at `0` is `exp(tQ)` for exactly one Q-matrix `Q`. The README routes the generator step through Tau Ceti's strongly continuous semigroups. The new work is moving matrices into that operator setting and recognising the generator as a Q-matrix through 1.3.
