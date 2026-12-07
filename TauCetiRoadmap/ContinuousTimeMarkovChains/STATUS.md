<!--tauceti-status:v1 {"roadmap":"ContinuousTimeMarkovChains","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"uniqueness for the forward and backward equations; continuous stochastic semigroups are exp(tQ) for a unique Q-matrix","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.1 stationary vectors (row form), 4.3 the unique positive stationary law, 4.4 convergence to equilibrium","state":"partial"},{"id":"Layer 5","remaining":"detailed balance for Q versus exp(tQ), and Kolmogorov's cycle criterion","state":"untouched"}],"readme_sha":"7dd605626effbf5b8b901b38fcf0daafd76fabdd8542231633d5ef02f8b02b4b","roadmap":"ContinuousTimeMarkovChains","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ContinuousTimeMarkovChains

This file documents the status of the ContinuousTimeMarkovChains roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Q-matrices, Metzler matrices and the sign of the exponential) and Layer 3 (uniformization) are done. Layer 4 is partial: positivity of transition probabilities is proved, but stationary vectors, the stationary law and convergence to equilibrium are not. Layer 2 (the Kolmogorov equations and transition semigroups) and Layer 5 (detailed balance and Kolmogorov's criterion) have not begun.

### Named results

- **The positivity theorem for Metzler matrices**: for a real square matrix `B`, `exp(tB)` has nonnegative entries for every `t ≥ 0` exactly when the off-diagonal entries of `B` are nonnegative ([`Matrix.exp_smul_nonneg_iff_isMetzler`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.exp_smul_nonneg_iff_isMetzler)).
- **Stochastic exponentials characterise Q-matrices**: `exp(tQ)` is a stochastic matrix for every `t ≥ 0` exactly when `Q` is a Q-matrix ([`Matrix.exp_smul_mem_rowStochastic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.exp_smul_mem_rowStochastic_iff)).
- **The uniformization identity**: for every rate `r ≠ 0` and every real time `t`, `exp(tQ)` is the sum of the Poisson-weighted series `Σₖ e^(−rt)(rt)ᵏ/k! · Kᵏ` with `K = 1 + r⁻¹Q` ([`Matrix.hasSum_uniformized_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Uniformization.html#Matrix.hasSum_uniformized_pow)). There is also an entrywise form.
- **Positivity of transition probabilities**: for a Metzler `B` and `t > 0`, the entry `exp(tB)_ij` is positive exactly when `i` leads to `j`. With no periodicity phenomenon, an irreducible chain has a strictly positive transition matrix at every positive time ([`Matrix.IsMetzler.exp_smul_apply_pos_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Metzler.html#Matrix.IsMetzler.exp_smul_apply_pos_iff)).
- **Irreducible generators and irreducible uniformized matrices**: for a Q-matrix `Q` and a rate `r` dominating the total jump rates, `Q` is an irreducible generator exactly when `1 + r⁻¹Q` is irreducible in Mathlib's sense. This is the bridge to Perron–Frobenius ([`Matrix.IsQMatrix.isIrreducible_one_add_inv_smul_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Communication.html#Matrix.IsQMatrix.isIrreducible_one_add_inv_smul_iff)).

### Notable definitions and infrastructure

- **Q-matrices** ([`Matrix.IsQMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.IsQMatrix)) are defined as Metzler matrices with zero row sums, alongside [`Matrix.IsMetzler`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.IsMetzler). This is the common hypothesis of every later layer.
- **Communication** ([`Matrix.LeadsTo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Communication.html#Matrix.LeadsTo) and [`Matrix.IsIrreducibleGenerator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Communication.html#Matrix.IsIrreducibleGenerator)) ignores the diagonal and is invariant under positive scaling, transposition and shifts by the identity. For nonnegative matrices it is matched to [positive entries of powers](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Communication.html#Matrix.leadsTo_iff_exists_pow_apply_pos). This lets the irreducibility hypotheses of Layers 4 and 5 be stated on `Q` itself.
- **The uniformized matrix** ([`Matrix.uniformized`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.uniformized)) is [stochastic exactly when](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Metzler.html#Matrix.uniformized_mem_rowStochastic_iff) `Q` is a Q-matrix with total rates at most `r`. This is how the discrete-time theory, and the stationary-law route of 4.3, reach continuous time.

### Roadmap coverage

Layers 1 and 3 are done: 1.1–1.3 and 3.1, including the one-state and cycle-through-every-state facts of 1.1. Of the README's worked examples, only the two-state matrix `[[−2, 2], [1, −1]]` is visibly formalised; the absorbing, cycle and non-Metzler examples are not established here. Layer 4 is partial. 4.2 is done, including positive diagonal entries. 4.1 is open: only a column-vector analogue exists, saying that a vector killed by a matrix is fixed by its exponential. 4.3 and 4.4 are untouched. Layers 2 and 5 are untouched.

## The frontier

- **Stationary vectors (4.1)**: prove that `πQ = 0` exactly when `π exp(tQ) = π` for every `t ≥ 0`, for row vectors. The easy direction is the row-vector form of the existing column-vector lemma; the converse needs the right derivative at `0`.
- **The stationary law (4.3)**: show that an irreducible Q-matrix on a nonempty state space has exactly one stationary probability vector, and that it is strictly positive. Stochasticity and irreducibility of `K` are both in place. What remains is 4.1 and the Perron–Frobenius step, which the README routes through Tau Ceti's `Matrix.IsIrreducible.exists_mulVec_eq_smul`.
- **Convergence to equilibrium (4.4)**: show `exp(tQ)_ij → π_j` without aperiodicity. The positivity input from 4.2 is done; this waits on 4.1 for the sandwich argument.
- **The Kolmogorov equations and semigroups (Layer 2)**: prove uniqueness for the forward and backward equations, and that every continuous stochastic semigroup is `exp(tQ)` for a unique Q-matrix. The README draws the generator step from Tau Ceti's strongly continuous semigroups. Layer 1's 1.3, which this needs, is done.
- **Detailed balance and Kolmogorov's criterion (Layer 5)**: prove that detailed balance for `Q` is equivalent to detailed balance for every `exp(tQ)`, and the cycle criterion for irreducible Metzler matrices. It depends only on Layer 1, so it can start now.
