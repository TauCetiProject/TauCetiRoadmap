<!--tauceti-status:v1 {"roadmap":"ContinuousTimeMarkovChains","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: a stochastic semigroup continuous at 0 is exp(tQ) for a unique Q-matrix","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.4: convergence exp(tQ)_ij → π_j for an irreducible Q-matrix","state":"partial"},{"id":"Layer 5","remaining":"5.2: Kolmogorov's cycle criterion for irreducible Metzler matrices","state":"partial"}],"readme_sha":"7dd605626effbf5b8b901b38fcf0daafd76fabdd8542231633d5ef02f8b02b4b","roadmap":"ContinuousTimeMarkovChains","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: ContinuousTimeMarkovChains

This file documents the status of the ContinuousTimeMarkovChains roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done: the positivity theorems for `exp(tB)` and `exp(tQ)`, and uniformization. Layers 2, 4 and 5 are each done except for one target. These are the identification of continuous stochastic semigroups with exponentials of Q-matrices, convergence to equilibrium, and Kolmogorov's cycle criterion.

### Named results

- **The positivity theorem for Metzler matrices** — `exp(tB)` has nonnegative entries for every `t ≥ 0` exactly when the off-diagonal entries of `B` are nonnegative ([`Matrix.exp_smul_nonneg_iff_isMetzler`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.exp_smul_nonneg_iff_isMetzler)). It follows that `exp(tQ)` is stochastic for every `t ≥ 0` exactly when `Q` is a Q-matrix ([`Matrix.exp_smul_mem_rowStochastic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.exp_smul_mem_rowStochastic_iff)).
- **The uniformization identity** — for every rate `r ≠ 0` and every real `t`, `exp(tQ)` is the Poisson mixture `Σₖ e^(−rt)(rt)ᵏ/k! · Kᵏ` of powers of `K = 1 + r⁻¹Q` ([`Matrix.hasSum_uniformized_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Uniformization.html#Matrix.hasSum_uniformized_pow)).
- **The stationary law of an irreducible Q-matrix** — on a nonempty set of states there is exactly one probability vector `π` with `πQ = 0` ([`Matrix.IsQMatrix.existsUnique_stationary`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/StationaryLaw.html#Matrix.IsQMatrix.existsUnique_stationary)), and its entries are [strictly positive](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/StationaryLaw.html#Matrix.IsQMatrix.pos_of_vecMul_eq_zero).
- **Uniqueness for the Kolmogorov equations** — a matrix function whose derivative within `[0, ∞)` is `P(t)Q` equals `P(0) exp(tQ)` for `t ≥ 0` ([`Matrix.eq_mul_exp_smul_of_hasDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Kolmogorov.html#Matrix.eq_mul_exp_smul_of_hasDerivWithinAt)). The backward equation has [the mirror statement](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Kolmogorov.html#Matrix.eq_exp_smul_mul_of_hasDerivWithinAt), and both allow an arbitrary initial value.
- **Detailed balance for the generator and the semigroup** — weights `π` satisfy `π_i q_ij = π_j q_ji` exactly when they satisfy the same equations for every `exp(tQ)` with `t ≥ 0`, without sign conditions on `π` ([`Matrix.detailedBalance_iff_forall_exp_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/DetailedBalance.html#Matrix.detailedBalance_iff_forall_exp_smul)).

### Notable definitions and infrastructure

- **Q-matrices** ([`Matrix.IsQMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.IsQMatrix)) are Metzler matrices with zero row sums. Together with [irreducible generators](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Communication.html#Matrix.IsIrreducibleGenerator), which ignore the diagonal, they are the standing hypotheses of every later layer.
- **The uniformized matrix** ([`Matrix.uniformized`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.uniformized)) is how discrete-time tools reach continuous time. It is stochastic exactly when the rates are dominated, it is irreducible exactly when `Q` is, and [its fixed row vectors are the stationary vectors of `Q`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.vecMul_uniformized_eq_self_iff). The stationary law is obtained through this matrix.
- **Detailed balance** ([`Matrix.HasDetailedBalance`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/DetailedBalance.html#Matrix.HasDetailedBalance)) is equivalent to the diagonal of the weights intertwining `Q` with its transpose. With the intertwining lemmas for exponentials, it is the language in which the cycle criterion can be stated.

### Roadmap coverage

Layers 1 and 3 are done (1.1–1.3, 3.1). Layer 2 is partial: 2.1, uniqueness for the forward and backward equations, is done; 2.2, continuous stochastic semigroups, is open. Layer 4 is partial. 4.1 (stationary vectors as fixed points of every `exp(tQ)`), 4.2 (positivity of transition probabilities, [`Matrix.IsMetzler.exp_smul_apply_pos_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.IsMetzler.exp_smul_apply_pos_iff)) and 4.3 (the stationary law) are done; 4.4, convergence to equilibrium, is open. Layer 5 is partial: 5.1, including the fact that weights in detailed balance are stationary, is done; 5.2, Kolmogorov's criterion, is open.

## The frontier

- **Convergence to equilibrium (4.4)**: prove `exp(tQ)_ij → π_j` for an irreducible Q-matrix, with no aperiodicity hypothesis. All of its inputs are in place: strict positivity of `exp(Q)` (4.2), the stationary law and its invariance under every `exp(tQ)` (4.1, 4.3). What remains is the contraction-of-spread argument.
- **Kolmogorov's cycle criterion (5.2)**: for an irreducible Metzler matrix, show that positive detailed-balance weights exist exactly when every closed walk has the same rate product as its reverse. It depends only on Layer 1, and the detailed-balance API of 5.1 is ready.
- **Continuous stochastic semigroups (2.2)**: show that a stochastic semigroup continuous at `0` is `exp(tQ)` for exactly one Q-matrix `Q`. The README routes the generator step through Tau Ceti's strongly continuous semigroups. What is new here is transporting matrices to that setting and recognising the generator as a Q-matrix through 1.3.
