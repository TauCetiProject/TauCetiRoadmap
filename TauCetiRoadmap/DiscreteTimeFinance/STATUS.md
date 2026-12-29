<!--tauceti-status:v1 {"roadmap":"DiscreteTimeFinance","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the second fundamental theorem (2.2) and the branching bound for complete markets (2.3)","state":"partial"},{"id":"Layer 3","remaining":"superhedging duality (3.2), the price interval (3.3), arbitrage-free prices (3.4) and the optional decomposition (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the no-arbitrage criterion a \u003c 0 \u003c b (4.2) and the unique martingale measure of the tree (4.3)","state":"partial"},{"id":"Layer 5","remaining":"the seller's price of an American claim in a complete market (5.2)","state":"partial"}],"readme_sha":"02cf58d3229ca1a7bec2a862001913fb1153c80448ac410353cbb70c2bae0cd7","roadmap":"DiscreteTimeFinance","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: DiscreteTimeFinance

This file documents the status of the DiscreteTimeFinance roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, including the first fundamental theorem. Every later layer has its definitions, and Layer 5 also has the American call. None of the other headline theorems after Layer 1 has been proved: the second fundamental theorem, superhedging duality, the optional decomposition, the Cox–Ross–Rubinstein criterion and the American seller's price are all open.

### Named results

- **The first fundamental theorem of asset pricing**: on a finite sample space, with null points and an arbitrary filtration allowed, the market has no arbitrage if and only if an equivalent martingale measure exists ([`noArbitrage_iff_nonempty_equivMartingaleMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/FundamentalTheorem.html#TauCeti.Finance.noArbitrage_iff_nonempty_equivMartingaleMeasures)).
- **The American call is worth the European call**: with a positive, nondecreasing, deterministic numéraire and a nonnegative strike, the Snell envelope of the discounted call payoff under a martingale measure is the conditional expectation of the terminal payoff at every date, so early exercise never pays ([`snellEnvelope_call_eq_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/AmericanCall.html#MeasureTheory.Martingale.snellEnvelope_call_eq_condExp)).
- **Pricing attainable claims**: under every absolutely continuous martingale measure, a replicable claim has mean equal to its initial capital and conditional expectations equal to its running gains. Neither no arbitrage nor equivalence is assumed ([`integral_eq_and_condExp_eq_of_attainable`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/MartingaleMeasure.html#TauCeti.Finance.integral_eq_and_condExp_eq_of_attainable)).
- **The one-stock reduction**: for a positive bond, no arbitrage for the discounted price `S / β` is equivalent to the absence of self-financing arbitrage in Tau Ceti's undiscounted market ([`noArbitrage_div_iff_forall_isSelfFinancing`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/OneStock.html#TauCeti.Finance.noArbitrage_div_iff_forall_isSelfFinancing)).

### Notable definitions and infrastructure

- **Martingale measures**: [`martingaleMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/MartingaleMeasure.html#TauCeti.Finance.martingaleMeasures) and [`equivMartingaleMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/MartingaleMeasure.html#TauCeti.Finance.equivMartingaleMeasures) are defined for the prices stopped at the horizon, and both sets are convex. The second fundamental theorem, the duality and the price interval are all stated over these sets.
- **Superhedging prices**: [`superhedgingPrices`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Superhedging.html#TauCeti.Finance.superhedgingPrices) and its American counterpart [`americanSuperhedgingPrices`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Superhedging.html#TauCeti.Finance.americanSuperhedgingPrices) are upward closed and depend only on null sets. An American superhedge also superhedges the terminal payoff. These are the sets whose least elements 3.2 and 5.2 identify, and the trinomial call's superhedging set `[1/2, ∞)` is already proved.
- **The Cox–Ross–Rubinstein tree**: a path space of moves, the filtration of the moves so far, the price [`crrPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/CoxRossRubinstein.html#TauCeti.Finance.crrPrice) and the path measure [`crrMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/CoxRossRubinstein.html#TauCeti.Finance.crrMeasure). The path measure is identified as a product measure, and the mean of the price is computed ([`integral_crrPrice`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/CoxRossRubinstein.html#TauCeti.Finance.integral_crrPrice)). These are the inputs for 4.2.

### Roadmap coverage

**Layer 1** is done: items 1.1 to 1.5 are proved.

**Layers 2 to 5** are all partial:

- **Layer 2**: 2.1 is done. The second fundamental theorem (2.2) and the branching bound (2.3) remain; the index holds nothing for either.
- **Layer 3**: 3.1 is done, with both of its checks. Superhedging duality (3.2), the price interval (3.3), arbitrage-free prices (3.4) and the optional decomposition (3.5) remain.
- **Layer 4**: the definitions of 4.1 are done. The numerical checks of 4.1 are not recorded as examples. The no-arbitrage criterion (4.2) and the uniqueness of the martingale measure (4.3) remain.
- **Layer 5**: 5.1 is done, resting on the Snell envelope and first meeting time from the OptimalStopping work, and 5.3 is done. The seller's price in a complete market (5.2) remains, and the American trinomial check of 5.1 is not recorded.

## The frontier

- **Superhedging duality (3.2)**: prove that the least superhedging price exists and is the largest mean over the martingale measures, and the supremum over the equivalent ones. The definition, the weak-duality input from 1.3 and the theorem of the alternative named in the README are all in place. The price interval (3.3) and arbitrage-free prices (3.4) follow it.
- **The Cox–Ross–Rubinstein criterion (4.2) and its unique martingale measure (4.3)**: show that `crrMeasure` at `q = −a/(b − a)` is a martingale measure, which is the step past the mean computation now in hand. Then prove no arbitrage iff `a < 0 < b`, and uniqueness for `a ≠ −1`.
- **The second fundamental theorem (2.2) and branching (2.3)**: all their prerequisites (1.2 to 1.4, 2.1) are in place, and the two can proceed in parallel.
- **The American seller's price (5.2)**: show that the least American superhedging price in a complete market is the mean of the Snell envelope under the martingale measure, attained at the first meeting time. The definitions, the Snell envelope's supermartingale property and minimality, and the optimality of the first meeting time are all in the index. The step through completeness uses only 2.1, not 2.2.
- **The optional decomposition (3.5)**: it needs only Layer 1 and the theorem of the alternative, by the pasting argument the README spells out.
