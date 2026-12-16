<!--tauceti-status:v1 {"roadmap":"BinomialToBlackScholes","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: copy crrPrice and crrMeasure; crrLogReturn = σh(2k − N) with its mean and variance; crrEuropeanPrice","state":"partial"},{"id":"Layer 2","remaining":"2.1: convergence in law of the log-return to N((r − σ²/2)T, σ²T)","state":"untouched"},{"id":"Layer 3","remaining":"3.1 bounded continuous payoffs and 3.2 the call via put–call parity in the tree","state":"untouched"}],"readme_sha":"5198b2ca3e1d0ecd040ec82ad47ed398daaf9b1ba2eb445ba0404752dcab376a","roadmap":"BinomialToBlackScholes","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: BinomialToBlackScholes

This file documents the status of the BinomialToBlackScholes roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The expansion of the risk-neutral probability (milestone 1.2) is proved, along with the limits of the log-return's mean and variance that it implies. The rest of Layer 1 is only partly there: the refined returns and the risk-neutral weight are defined, but the tree's prices, path measure, log-return and European price are not. Layers 2 (convergence in law) and 3 (convergence of prices) have not begun.

### Named results

- **The third-order expansion of the risk-neutral probability.** For `σ > 0` and `T > 0`, `N√N (q_N − 1/2 − ((r − σ²/2)/(2σ))√(T/N))` tends to `(12r² − 4rσ² + σ⁴)T√T/(48σ)`, so the expansion has no term of order `1/N` ([`tendsto_crrRiskNeutralProb`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_crrRiskNeutralProb), TauCeti#57868).
- **The limits of the log-return's mean and variance.** `N x_N(2q_N − 1) → (r − σ²/2)T` and `N x_N² · 4q_N(1 − q_N) → σ²T`. These are the mean and variance of the Gaussian limit in Layer 2 ([`tendsto_mul_two_mul_crrRiskNeutralProb_sub_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_mul_two_mul_crrRiskNeutralProb_sub_one), [`tendsto_mul_sq_mul_four_mul_crrRiskNeutralProb_mul_one_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_mul_sq_mul_four_mul_crrRiskNeutralProb_mul_one_sub)).
- **The small-time expansion for one period.** For a single period of length `t → 0+`, `(q − 1/2 − c₁√t)/(t√t)` tends to the same cubic coefficient. The statement for `N` periods follows from it by rescaling ([`tendsto_crrRiskNeutralProb_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_crrRiskNeutralProb_one)).

### Notable definitions and infrastructure

- **The refined tree's returns and risk-neutral weight.** These are the discounted returns [`crrUpReturn`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.crrUpReturn) and [`crrDownReturn`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.crrDownReturn) and the weight [`crrRiskNeutralProb`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.crrRiskNeutralProb). They come with the closed form `(B − d)/(u − d)`, the fact that `q_N ∈ (0, 1)` for large `N`, and the martingale identity `q(1 + b) + (1 − q)(1 + a) = 1`. Every later layer is stated in terms of these.

### Roadmap coverage

Layer 1 is partial. Milestone 1.2 is done. Of 1.1, the return and weight definitions and the martingale identity are in the tree index. Still missing are `crrPrice` and `crrMeasure` (to be copied from DiscreteTimeFinance; the tree index holds neither), `crrLogReturn` with its formula `σh(2k − N)`, the mean and variance of the log-return under `crrMeasure N p`, and `crrEuropeanPrice`. Layers 2 and 3 are untouched: the tree index has no convergence in law of the log-return and no convergence of tree prices. The Black–Scholes objects that Layer 3 targets, [`riskNeutralPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BlackScholes/Basic.html#TauCeti.BlackScholes.riskNeutralPrice) and [`callPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BlackScholes/Basic.html#TauCeti.BlackScholes.callPrice), are already in place, as is the Lindeberg–Feller theorem that Layer 2 relies on.

## The frontier

- **The tree and its log-return (1.1).** Copy `crrPrice` and `crrMeasure` from DiscreteTimeFinance 4.1. Define `crrLogReturn` and prove that it equals `σh(2k − N)` on a path with `k` up moves. Then compute its mean `N x(2p − 1)` and variance `N x² · 4p(1 − p)` under `crrMeasure N p`, and show that the discounted terminal price has mean `s` under `q`. The tree index holds no `crrPrice` or `crrMeasure` at all, so that DiscreteTimeFinance section is not available to copy from either.
- **The European tree price (1.1).** Define `crrEuropeanPrice`, the discounted mean of `h(S_N)` under `crrMeasure N q`. It depends only on the item above.
- **Convergence in law of the log-return (2.1).** Prove `tendsto_integral_crrLogReturn`. The limits of the mean and variance are proved, and Tau Ceti's [`HasLaw.tendstoInDistribution_sum_of_lindeberg`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Lindeberg.html#ProbabilityTheory.HasLaw.tendstoInDistribution_sum_of_lindeberg) is in place. What remains is to identify `crrMeasure N q_N` with a product of two-point laws for large `N`, and the shift argument with characteristic functions. It is blocked on 1.1.
- **Prices of bounded payoffs (3.1).** Prove `tendsto_crrEuropeanPrice` for payoffs that are continuous and bounded on `(0, ∞)`, which includes the put. It needs 2.1 and `crrEuropeanPrice`; the Black–Scholes side, including [`riskNeutralPrice_put`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BlackScholes/Basic.html#TauCeti.BlackScholes.riskNeutralPrice_put), already exists.
- **The call (3.2).** Prove `tendsto_crrEuropeanPrice_call` by way of the put and put–call parity in the tree, using [`putPrice_eq_callPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BlackScholes/Basic.html#TauCeti.BlackScholes.putPrice_eq_callPrice). It needs 3.1 and the mean-`s` identity of 1.1.
