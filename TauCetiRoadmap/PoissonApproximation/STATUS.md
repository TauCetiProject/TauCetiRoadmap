<!--tauceti-status:v1 {"roadmap":"PoissonApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the distance bound 2p(1 − e^(−p)) between the Bernoulli law and Po(p), which waits on MarkovChainMixing 1.1","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"86c3b0c876b5923916c89937ce79cc174f160af91338adcbc502d6c2977f5ce5","roadmap":"PoissonApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: PoissonApproximation

This file documents the status of the PoissonApproximation roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first piece of Layer 1 exists so far: the optimal coupling of a Bernoulli law with the Poisson law of the same mean, without the distance bound that follows from it. The Stein equation (Layer 2), the general bounds for counts of events (Layer 3) and the classical applications (Layer 4) have not begun.

### Named results

- **The optimal Bernoulli–Poisson coupling.** For `p ∈ [0, 1]` there is a coupling of the Bernoulli law with mean `p` on `{0, 1}` and `Po(p)` ([`isCoupling_bernoulliPoissonCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.isCoupling_bernoulliPoissonCoupling)) under which the two coordinates differ with probability exactly `p(1 − e^(−p))` ([`bernoulliPoissonCoupling_setOf_ne`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling_setOf_ne)). This is the one-coordinate ingredient of the coupling proof of Le Cam's inequality.

### Notable definitions and infrastructure

- **The coupling itself.** [`bernoulliPoissonCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling) is the explicit measure on `ℕ × ℕ` described in 1.1. Its product over the coordinates is what 3.3 will need.
- **A Poisson law dominates its zero atom.** A point mass `max(1 − r, 0)` at zero lies below `Po(r)` ([`smul_dirac_zero_le_poissonMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Basic.html#TauCeti.Probability.smul_dirac_zero_le_poissonMeasure)). This is the measure form of `1 − r ≤ e^(−r)`, and it is what keeps the coupling's masses nonnegative.

### Roadmap coverage

Layer 1 is partial. The coupling, its marginals and its off-diagonal mass are proved, but the consequence that the Bernoulli law and `Po(p)` are within `2p(1 − e^(−p))` in total variation is not stated. That step goes through the coupling characterization of total variation, which this roadmap takes from MarkovChainMixing 1.1. Layers 2, 3 and 4 are untouched: no Stein solution, no local-dependence or monotone-coupling bound, and none of the birthday, matching or empty-box counts.

## The frontier

- **The Stein equation for the Poisson law (Layer 2).** The characterization 2.1, the explicit solution 2.2 and the two bounds on it in 2.3 all remain. This layer depends on no other layer, needing only Mathlib's Poisson masses and Tau Ceti's size-bias identity, and it unblocks both 3.1 and 3.4.
- **Fixed points of a uniform permutation (4.2).** The count `binom(n, j) · D(n − j)` of permutations with `j` fixed points and the bound `2^(n+1)/(n + 1)!` from `Po(1)` both remain. This section depends on no other layer and could be done now.
- **The local dependence theorem and the bound of Barbour and Hall (3.1, 3.2).** Both remain and both wait on Layer 2. The bound of Barbour and Hall is the case `Nᵢ = {i}`, and it gives Le Cam's inequality in one step.
- **Le Cam's inequality by coupling (3.3).** What remains is to take the product of the Bernoulli–Poisson couplings over the coordinates and compare the two coordinate sums. The final step needs the half of MarkovChainMixing 1.1 saying that every coupling bounds total variation, and that roadmap is still open. Alternatively, the inequality follows from 3.2 once that is proved.
- **The Bernoulli–Poisson distance bound (1.1).** `tvDist ≤ 2p(1 − e^(−p))` for the coupled pair is blocked on the same MarkovChainMixing statement, `isLeast_measureReal_ne_of_isCoupling`.
