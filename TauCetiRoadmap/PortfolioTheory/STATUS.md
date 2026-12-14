<!--tauceti-status:v1 {"roadmap":"PortfolioTheory","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"everything: growth rates, the Kuhn–Tucker conditions, existence and uniqueness, the horse race, Kelly's criterion","state":"untouched"},{"id":"Layer 2","remaining":"the asymptotic optimality principle and Breiman's theorem; needs Layer 1","state":"untouched"},{"id":"Layer 3","remaining":"constant rebalanced portfolios, the universal portfolio's wealth identity and Cover's bound","state":"untouched"},{"id":"Layer 4","state":"done"}],"readme_sha":"3aba7f706eda93a54c8a5919e975aca4e4b1680875b9dca7a5a7e8889e156627","roadmap":"PortfolioTheory","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: PortfolioTheory

This file documents the status of the PortfolioTheory roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, the mean–variance frontier, is done, with every milestone the roadmap sets for it. Nothing has landed for Layers 1 to 3: no log-optimal portfolios, no asymptotic optimality, no universal portfolio.

### Named results

- **The characterization of frontier portfolios** — for a positive semidefinite covariance matrix, a portfolio of mean r has least variance among portfolios of mean r exactly when the covariance applied to it is a combination of the constant vector and the mean vector; short sales are allowed and the covariance need not be invertible ([`isFrontier_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.isFrontier_iff)).
- **Existence of frontier portfolios** — for a positive semidefinite covariance matrix, a frontier portfolio of mean r exists as soon as some portfolio has mean r ([`exists_isFrontier`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.exists_isFrontier)).
- **The two-fund theorem** — every affine combination of two frontier portfolios is a frontier portfolio for the corresponding combination of their means ([`isFrontier_affineCombination`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.isFrontier_affineCombination)).
- **The nondegenerate frontier** — when the covariance is positive definite and the means are not all equal, the frontier portfolio of each mean is given explicitly through the inverse covariance, with its variance, so it is unique and affine in the mean ([`isFrontier_iff_eq_and_variance_of_posDef`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.isFrontier_iff_eq_and_variance_of_posDef), with uniqueness also as [`IsFrontier.eq_of_posDef`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.IsFrontier.eq_of_posDef)).

### Notable definitions and infrastructure

- **Equality-constrained quadratic minimization** — the minimizers of `v ↦ vᵀKv − 2vᵀk` on an affine subspace, characterized for any square matrix over a linearly ordered field by a condition along the directions of the subspace ([`Matrix.isMinOn_dotProduct_mulVec_sub_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EqualityConstrained.html#Matrix.isMinOn_dotProduct_mulVec_sub_iff)). It underlies the frontier characterization for an arbitrary matrix ([`isFrontier_iff_forall`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/Portfolio/MeanVariance.html#TauCeti.Finance.isFrontier_iff_forall)) and is usable outside finance.
- **The strict Cauchy–Schwarz inequality for a positive definite matrix** — strict for linearly independent vectors ([`Matrix.PosDef.star_dotProduct_mulVec_mul_lt`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/CauchySchwarz.html#Matrix.PosDef.star_dotProduct_mulVec_mul_lt)), the ingredient the roadmap uses to show the determinant of the nondegenerate frontier is positive.

### Roadmap coverage

Layer 4 (4.1 to 4.4) is done. Layers 1, 2 and 3 are untouched: searching the documented declarations finds no growth rates, log-optimality, scores, horse race, Kelly growth, wealth processes, constant rebalanced portfolios or universal portfolio. Since Layer 4 uses no other layer, its completion does not advance them; the probability simplex and Dirichlet laws they rely on are prerequisites the roadmap lists as already available.

## The frontier

- **Growth rates and log-optimality (1.1)** — define the relative and ordinary growth rates, admissibility and log-optimality over the portfolio simplex; every later result of Layers 1 and 2 is stated in these terms.
- **The Kuhn–Tucker conditions (1.2)** — prove that a portfolio is log-optimal exactly when every asset's expected score is at most one, with the score taken in the extended nonnegative reals so that portfolios ruined with positive probability are detected; depends on 1.1.
- **Constant rebalanced and universal portfolios (3.1)** — define them and prove the wealth identity for the universal portfolio; this needs only the definition of portfolios from 1.1 and the Dirichlet law with all parameters one, so it can proceed alongside Layer 1.
- **Cover's bound (3.2)** — the universal portfolio's wealth is at least `1 / (n + m − 1 choose m − 1)` times that of every constant rebalanced portfolio; depends on 3.1.
- **Asymptotic optimality and Breiman's theorem (Layer 2)** — the supermartingale property of the wealth ratio and its almost sure consequences; blocked on the Kuhn–Tucker conditions of 1.2.
