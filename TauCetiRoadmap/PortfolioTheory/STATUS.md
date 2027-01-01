<!--tauceti-status:v1 {"roadmap":"PortfolioTheory","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the horse race (1.4), Kelly's criterion (1.5), and log-optimality as the largest ordinary growth rate (1.6)","state":"partial"},{"id":"Layer 2","remaining":"the asymptotic optimality principle (2.1) and Breiman's theorem (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"Cover's bound crpWealth ≤ (n + m − 1 choose m − 1) · universalWealth (3.2)","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"3aba7f706eda93a54c8a5919e975aca4e4b1680875b9dca7a5a7e8889e156627","roadmap":"PortfolioTheory","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: PortfolioTheory

This file documents the status of the PortfolioTheory roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The mean–variance frontier of Layer 4 is done, and the core of Layer 1 is in: the Kuhn–Tucker conditions, existence, and uniqueness of the log-optimal return. Layer 3 has the universal portfolio and its wealth identity but not Cover's bound. Nothing has landed for Layer 2, the asymptotic optimality of log-optimal investment.

### Named results

- **The Kuhn–Tucker conditions for log-optimality** — when the price relatives are nonnegative and their total is almost surely positive, a portfolio is log-optimal exactly when every asset's expected score is at most one, with equality for each asset the portfolio holds ([`isLogOptimal_iff_score_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/LogOptimal.html#TauCeti.Finance.isLogOptimal_iff_score_le_one)).
- **Existence and uniqueness of the log-optimal return** — under the same hypotheses a log-optimal portfolio exists ([`exists_isLogOptimal`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/LogOptimal.html#TauCeti.Finance.exists_isLogOptimal)), and any two have almost surely equal returns, though the portfolios themselves need not agree ([`ae_eq_of_isLogOptimal`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/LogOptimal.html#TauCeti.Finance.ae_eq_of_isLogOptimal)).
- **Cover's Lemma 1** — for a nonempty set of assets and a market sequence that is nonnegative in the periods considered, investing in the universal portfolio period by period turns initial wealth one into the average constant rebalanced wealth ([`prod_universalPortfolio_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/Universal.html#TauCeti.prod_universalPortfolio_eq)).
- **The characterization of frontier portfolios** — for a positive semidefinite covariance matrix, a portfolio of mean r has least variance exactly when the covariance applied to it is a combination of the constant vector and the mean vector, with short sales allowed and no invertibility assumed ([`isFrontier_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.isFrontier_iff)).
- **The two-fund theorem** — affine combinations of frontier portfolios are frontier portfolios for the matching combination of means, for any matrix ([`isFrontier_affineCombination`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.isFrontier_affineCombination)).

### Notable definitions and infrastructure

- **The expected score in the extended nonnegative reals** — `E[X_j / ⟨b, X⟩]` taken as a lower integral, so that a portfolio ruined with positive probability while some unheld asset pays has infinite score instead of slipping through on a junk value ([`score`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/LogOptimal.html#TauCeti.Finance.score)). Together with the [relative growth rate](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/LogOptimal.html#TauCeti.Finance.relGrowthRate), which needs no integrability assumption on the market, it is the language every statement of Layers 1 and 2 is written in.
- **The universal portfolio** — the wealth-weighted average of all constant rebalanced portfolios under the uniform Dirichlet law on the simplex ([`universalPortfolio`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/Universal.html#TauCeti.universalPortfolio)), with its wealth [`universalWealth`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/Universal.html#TauCeti.universalWealth); these are the objects Cover's bound compares.
- **Equality-constrained quadratic minimization** — minimizers of a quadratic function on an affine subspace, for any square matrix over a linearly ordered field ([`Matrix.isMinOn_dotProduct_mulVec_sub_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EqualityConstrained.html#Matrix.isMinOn_dotProduct_mulVec_sub_iff)), which underlies the frontier characterization and is usable outside finance.

### Roadmap coverage

Layer 4 (4.1 to 4.4) is done, including the explicit nondegenerate frontier for a positive definite covariance. Layer 1 is partial: growth rates and log-optimality (1.1), the Kuhn–Tucker conditions (1.2), and existence and uniqueness (1.3) are proved, while searching the documented declarations finds no horse race (1.4), no Kelly growth function (1.5), and no characterization of log-optimality by the ordinary growth rate (1.6), although that growth rate is defined. Layer 3 is partial: 3.1 is done, with the simplex membership proved as `universalPortfolio_mem_simplex`, while Cover's bound (3.2) is not found. Layer 2 is untouched: no wealth process for strategies, supermartingale for the wealth ratio, or Breiman theorem appears.

## The frontier

- **Cover's bound (3.2)** — prove that constant rebalanced wealth is at most `(n + m − 1 choose m − 1)` times the universal wealth; every definition it compares is in place, and the remaining work is the Blum–Kalai scaling argument against the Dirichlet density.
- **The asymptotic optimality principle (2.1)** — define the wealth of a strategy and prove that the wealth ratio against a strategy satisfying the conditional Kuhn–Tucker conditions is a nonnegative supermartingale, with its almost sure consequences; it needs only the portfolios of 1.1, which are now available.
- **Breiman's theorem (2.2)** — for independent, identically distributed markets, the constant log-optimal portfolio is asymptotically optimal and grows at its growth rate; it depends on 2.1, and the one-period inputs from 1.1 and 1.2 are proved.
- **The horse race and Kelly's criterion (1.4, 1.5)** — the race follows from the Kuhn–Tucker conditions now proved, and Kelly's closed form is a one-variable concavity argument.
- **Log-optimality as the largest growth rate (1.6)** — restate log-optimality through the ordinary growth rate when `log ∑_j X_j` is integrable; the definitions are in place.
