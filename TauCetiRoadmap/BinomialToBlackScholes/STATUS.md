<!--tauceti-status:v1 {"roadmap":"BinomialToBlackScholes","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"5198b2ca3e1d0ecd040ec82ad47ed398daaf9b1ba2eb445ba0404752dcab376a","roadmap":"BinomialToBlackScholes","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: BinomialToBlackScholes

This file documents the status of the BinomialToBlackScholes roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. The refined Cox-Ross-Rubinstein tree is in place with its log-return, the expansion of its risk-neutral probability is proved, and so is the convergence in law of its log-return to a Gaussian. Its prices converge to the Black–Scholes prices, both for bounded continuous payoffs and for the call. Nothing in the README's three layers remains open.

### Named results

- **Convergence of the call price to the Black–Scholes formula** — for `s, σ, K, T > 0` the tree prices of the call with strike `K` tend to `s Φ(d₊) − K e^(−rT) Φ(d₋)`. The proof goes through the put and put–call parity in the tree ([`tendsto_crrEuropeanPrice_call`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/EuropeanPrice.html#TauCeti.Finance.tendsto_crrEuropeanPrice_call), TauCeti#70068).
- **Convergence of prices for bounded payoffs** — for a payoff continuous on `(0, ∞)` and bounded there, the tree prices tend to the Black–Scholes risk-neutral price. This is proved for `s ≥ 0` and `σ ≠ 0`, slightly more than the README asks, and the put is a special case ([`tendsto_crrEuropeanPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/EuropeanPrice.html#TauCeti.Finance.tendsto_crrEuropeanPrice), [`tendsto_crrEuropeanPrice_put`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/EuropeanPrice.html#TauCeti.Finance.tendsto_crrEuropeanPrice_put)).
- **The log-return converges in law to a Gaussian** — for `σ ≠ 0` and `T ≥ 0`, the means of every bounded continuous function of the log-return, under the risk-neutral path measures, tend to their means under `N((r − σ²/2)T, σ²T)` ([`tendsto_integral_crrLogReturn`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/LogReturn.html#TauCeti.Finance.tendsto_integral_crrLogReturn)).
- **The third-order expansion of the risk-neutral probability** — `N√N (q_N − 1/2 − ((r − σ²/2)/(2σ))√(T/N))` tends to `(12r² − 4rσ² + σ⁴)T√T/(48σ)`, so there is no term of order `1/N` ([`tendsto_crrRiskNeutralProb`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_crrRiskNeutralProb)).
- **Put–call parity in the tree** — when the risk-neutral weight lies in `[0, 1]`, the tree call price minus the tree put price is exactly `s − K e^(−rT)` ([`crrEuropeanPrice_call_sub_put`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/EuropeanPrice.html#TauCeti.Finance.crrEuropeanPrice_call_sub_put)).

### Notable definitions and infrastructure

- **The tree's log-return** — [`crrLogReturn`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/LogReturn.html#TauCeti.Finance.crrLogReturn) equals `σ√(T/N)(2k − N)` on a path with `k` up moves. Its exact mean, variance and characteristic function under every path measure with up-probability in `[0, 1]` turn the price limits into a question about laws on `ℝ`.
- **The path measure as a product** — [`crrMeasure_eq_pi`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/CoxRossRubinstein.html#TauCeti.Finance.crrMeasure_eq_pi) identifies the measure with a product of two-point laws. This gives independence of the moves and the product formula for means.
- **The European tree price** — [`crrEuropeanPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/EuropeanPrice.html#TauCeti.Finance.crrEuropeanPrice) is the discounted mean of `h(S_N)` under the risk-neutral path measure. It is rewritten as a mean over the log-return and matched with [`riskNeutralPrice_eq_integral_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BlackScholes/Basic.html#TauCeti.BlackScholes.riskNeutralPrice_eq_integral_exp) on the Black–Scholes side.

### Roadmap coverage

All three layers are done.

- **Layer 1.** Milestone 1.1 has the tree's price and path measure, the log-return and its exact formula, the mean and variance, the mean-`S₀` identity under `q` ([`integral_crrPrice_crrRiskNeutralProb`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/LogReturn.html#TauCeti.Finance.integral_crrPrice_crrRiskNeutralProb)) and the European price. Milestone 1.2, the third-order expansion and its consequences for the mean and variance, is also proved.
- **Layer 2.** Milestone 2.1 is proved.
- **Layer 3.** Both 3.1 and 3.2 are proved. They hold under hypotheses at least as weak as the README's.

## The frontier

- **No open targets.** Every milestone of the README is proved. The items below are what the README names as outside its scope. A search of the tree index found none of them for the tree.
- **Convergence of the hedge ratio.** The hedge ratio of the tree should converge to the Black–Scholes delta. The delta itself is already available on the continuous side ([`deriv_callPrice_spot`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BlackScholes/Greeks.html#TauCeti.BlackScholes.deriv_callPrice_spot)).
- **Rates of convergence of option prices.** The expansion of `q_N` to third order is a natural starting point for these.
- **Convergence of the tree's price process to geometric Brownian motion.** This is the process-level strengthening of the convergence in law at the terminal time.
- **Other refinements and American options.** Examples are trees with a drift in `u` and `d`, and the American put. Both are named in the README as not treated here.
