<!--tauceti-status:v1 {"roadmap":"PoissonApproximation","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the distance bound 2p(1 − e^(−p)) between the Bernoulli law and Po(p), which waits on MarkovChainMixing 1.1","state":"partial"},{"id":"Layer 2","remaining":"the Stein characterization of Po(r) (2.1) and the bound |f_A(k)| ≤ min(1, r^(−1/2)) of 2.3","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"ab9b891a1a63bd6971b5d7270345250cdd92cf2aa39bf09f44770753196ca4ba","roadmap":"PoissonApproximation","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: PoissonApproximation

This file documents the status of the PoissonApproximation roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two foundational layers are each partly built. Layer 1 has the optimal Bernoulli–Poisson coupling but not the distance bound that follows from it. Layer 2 has the explicit Stein solution and its sharp increment bound, but not the Stein characterization or the bound on the solution's size. The general bounds for counts of events (Layer 3) and the classical applications (Layer 4) have not begun.

### Named results

- **The solution of the Poisson Stein equation.** For `r > 0` and every `A ⊆ ℕ`, Ross's explicit function `f_A` [satisfies](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.poissonSteinSolution_stein) `r f_A(k + 1) − k f_A(k) = 1_A(k) − Po(r)(A)` at every `k`, and it is [the unique solution vanishing at `0`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.eq_poissonSteinSolution_iff).
- **The Stein-factor bound on increments.** For every rate, set and `k`, `|f_A(k + 1) − f_A(k)| ≤ (1 − e^(−r))/r` ([`abs_poissonSteinSolution_succ_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.abs_poissonSteinSolution_succ_sub_le)). The bound is [attained by `A = {0}` at `k = 0`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.poissonSteinSolution_singleton_zero_one), and the factor `(1 − e^(−λ))/λ` in the Stein-method bounds of Layer 3 comes from it.
- **The optimal Bernoulli–Poisson coupling.** For `p ∈ [0, 1]` there is [a coupling of the Bernoulli law with mean `p` and `Po(p)`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.isCoupling_bernoulliPoissonCoupling) whose coordinates [differ with probability exactly `p(1 − e^(−p))`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling_setOf_ne). This is the one-coordinate step of the coupling proof of Le Cam's inequality.

### Notable definitions and infrastructure

- **The Poisson Stein solution.** [`poissonSteinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Stein.html#TauCeti.Probability.poissonSteinSolution) is the function `f_A` that the routes to the local dependence theorem and the monotone-coupling theorem substitute into the Stein equation, giving `ξ(W ∈ A) − Po(λ)(A)` as an expectation they can then bound.
- **Size-bias inequalities for the Poisson law.** These compare `Po(r)` on initial and final segments of `ℕ` with its shift, for example `r Po(r)({0, …, k − 1}) ≤ k Po(r)({1, …, k})` ([`coe_mul_poissonMeasure_real_Iio_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/SizeBias.html#TauCeti.Probability.coe_mul_poissonMeasure_real_Iio_le)). They landed with the Stein solution, as support for its increment bound.
- **The coupling itself.** [`bernoulliPoissonCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling) is the explicit measure on `ℕ × ℕ` of 1.1. Its product over coordinates is what the coupling route to 3.3 needs.

### Roadmap coverage

Layer 1 is partial. The coupling, its marginals and its off-diagonal mass are proved. The resulting bound of `2p(1 − e^(−p))` in total variation is not stated, because it needs the coupling characterization of total variation, which comes from MarkovChainMixing 1.1. Layer 2 is partial. The explicit solution and its uniqueness (2.2) are done, and so is the first bound of 2.3. The Stein characterization (2.1) and the bound `|f_A(k)| ≤ min(1, r^(−1/2))` are missing. Layers 3 and 4 are untouched: there is no local-dependence or monotone-coupling bound, and none of the birthday, matching or empty-box counts.

## The frontier

- **The local dependence theorem and the bound of Barbour and Hall (3.1, 3.2).** Both remain. The roadmap's route for 3.1 uses only 2.2, the increment bound of 2.3 and Tau Ceti's eventwise-to-`tvDist` doubling, all of which are now available. 3.2 is the case `Nᵢ = {i}`, and Le Cam's inequality follows from it in one step.
- **Monotone couplings (3.4).** This remains. Its route also needs only the Stein solution and the increment bound, so it is unblocked as well.
- **The rest of Layer 2 (2.1, second half of 2.3).** What remains is the characterization of `Po(r)` by `∫ (r f(k + 1) − k f(k)) dμ = 0` for bounded `f`, and the bound `|f_A(k)| ≤ min(1, r^(−1/2))`. No later layer's route uses either.
- **Fixed points of a uniform permutation (4.2).** The count `binom(n, j) · D(n − j)` and the distance bound `2^(n+1)/(n + 1)!` from `Po(1)` both remain. This section depends on no other layer.
- **Le Cam's inequality by coupling, and the Bernoulli–Poisson distance bound (3.3, 1.1).** Both are blocked on the half of MarkovChainMixing 1.1 saying that every coupling bounds total variation. Le Cam's inequality can instead come from 3.2.
