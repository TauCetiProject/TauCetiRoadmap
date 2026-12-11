<!--tauceti-status:v1 {"roadmap":"DiscreteTimeFinance","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9","ts":"2026-12-11T01:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"martingale measures (1.2), pricing of attainable claims (1.3), the first fundamental theorem (1.4), the one-stock reduction (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"02cf58d3229ca1a7bec2a862001913fb1153c80448ac410353cbb70c2bae0cd7","roadmap":"DiscreteTimeFinance","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9"}-->
# Status: DiscreteTimeFinance

This file documents the status of the DiscreteTimeFinance roadmap up until `0ad5689` (2026-12-11T01:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations of Layer 1 are in place: discounted gains for `d` assets and the no-arbitrage predicate, with their basic API and the roadmap's sanity-check markets. Martingale measures, the first fundamental theorem and all of Layers 2 to 5 have not begun.

### Notable definitions and infrastructure

- **Discounted gains** — [`gains`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.gains) is the gains of `d`-asset holdings, defined coordinatewise through Tau Ceti's elementary integral and identified with the discrete stochastic integral ([`gains_eq_sum`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.gains_eq_sum)). Because each coordinate is the existing integral ([`gains_one_asset`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.gains_one_asset)), the per-asset conditional-expectation theorems of the finance library can be summed to give the pricing of attainable claims in 1.3; linearity in the holdings gives the subspace of attainable gains that the route to 1.4 uses.
- **No arbitrage** — [`NoArbitrage`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.NoArbitrage) is stated through Tau Ceti's arbitrage predicate and allows null points and an arbitrary filtration. Its characterisation as "every almost surely nonnegative attainable gain vanishes almost surely" ([`noArbitrage_iff_ae_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.noArbitrage_iff_ae_eq_zero)) is the form the Stiemke argument for the first fundamental theorem needs.
- **Invariance under equivalent measures** — [`noArbitrage_iff_of_absolutelyContinuous`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.noArbitrage_iff_of_absolutelyContinuous) shows no arbitrage depends only on the null sets of the reference measure, which is what lets a constructed equivalent measure stand in for it.

### Roadmap coverage

Layer 1 is partial: 1.1 (gains and no arbitrage) is done, together with its three checks, namely the two-point markets with and without arbitrage and the three-point market with a null state. The definitions of martingale measures (1.2), the pricing of attainable claims (1.3), the first fundamental theorem (1.4) and the reduction of Tau Ceti's one-stock market (1.5) remain. Layers 2 (completeness), 3 (superhedging and the optional decomposition), 4 (the Cox–Ross–Rubinstein tree) and 5 (American claims) are untouched.

## The frontier

- **Martingale measures (1.2)** — define the absolutely continuous and equivalent martingale measures of the stopped price process; definitions only, and every later theorem is stated through them.
- **The one-stock reduction (1.5)** — show that no arbitrage for the discounted one-stock market matches Tau Ceti's self-financing no-arbitrage; it needs only 1.1 and existing finance-library lemmas, so it can be done now.
- **Pricing attainable claims (1.3)** — prove that a replicable claim has mean equal to its initial capital, and conditional expectations equal to its running gains, under every absolutely continuous martingale measure; it needs 1.2, then sums the per-asset results through `gains_one_asset`.
- **The first fundamental theorem (1.4)** — no arbitrage iff an equivalent martingale measure exists; needs 1.2 and 1.3, with the hard direction going through Tau Ceti's Stiemke lemma applied to the subspace of attainable gains.
- **Layers 2 to 5** — the definitions of complete markets (2.1), superhedging prices (3.1) and the tree (4.1) need only 1.1 and could start now. The second fundamental theorem, superhedging duality and the optional decomposition wait on 1.4; the tree's no-arbitrage criterion needs 1.3; Layer 5 also uses the Snell envelope from the OptimalStopping roadmap.
