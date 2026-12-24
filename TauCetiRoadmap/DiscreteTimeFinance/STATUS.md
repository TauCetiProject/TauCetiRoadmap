<!--tauceti-status:v1 {"roadmap":"DiscreteTimeFinance","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the second fundamental theorem (2.2) and the branching bound for complete markets (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"02cf58d3229ca1a7bec2a862001913fb1153c80448ac410353cbb70c2bae0cd7","roadmap":"DiscreteTimeFinance","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DiscreteTimeFinance

This file documents the status of the DiscreteTimeFinance roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. It sets up the market, defines martingale measures, prices attainable claims, reduces Tau Ceti's one-stock market to discounted prices and proves the first fundamental theorem. Layer 2 has only its definitions, without the second fundamental theorem. Superhedging, the Cox–Ross–Rubinstein tree and American claims (Layers 3 to 5) have not begun.

### Named results

- **The first fundamental theorem of asset pricing**: on a finite sample space, with null points and an arbitrary filtration allowed, the market has no arbitrage if and only if an equivalent martingale measure exists ([`noArbitrage_iff_nonempty_equivMartingaleMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/FundamentalTheorem.html#TauCeti.Finance.noArbitrage_iff_nonempty_equivMartingaleMeasures)).
- **Existence of an equivalent martingale measure**: this is the hard direction. Positive weights orthogonal to the gains at the charged points become a combination of Dirac masses under which the stopped prices are a martingale ([`nonempty_equivMartingaleMeasures_of_noArbitrage`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/FundamentalTheorem.html#TauCeti.Finance.nonempty_equivMartingaleMeasures_of_noArbitrage)).
- **Pricing attainable claims**: under every absolutely continuous martingale measure, a replicable claim has mean equal to its initial capital and conditional expectations equal to its running gains. Neither no arbitrage nor equivalence is assumed ([`integral_eq_and_condExp_eq_of_attainable`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/MartingaleMeasure.html#TauCeti.Finance.integral_eq_and_condExp_eq_of_attainable)).
- **The one-stock reduction**: for a positive bond, no arbitrage for the discounted price `S / β` is equivalent to the absence of self-financing arbitrage in Tau Ceti's undiscounted market ([`noArbitrage_div_iff_forall_isSelfFinancing`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/OneStock.html#TauCeti.Finance.noArbitrage_div_iff_forall_isSelfFinancing)).

### Notable definitions and infrastructure

- **Discounted gains and no arbitrage**: [`gains`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.gains) is built coordinatewise from Tau Ceti's elementary integral, so the per-asset martingale results can be summed. [`NoArbitrage`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Basic.html#TauCeti.Finance.NoArbitrage) depends only on the null sets of the reference measure, which lets a constructed equivalent measure stand in for it.
- **Martingale measures**: [`martingaleMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/MartingaleMeasure.html#TauCeti.Finance.martingaleMeasures) and [`equivMartingaleMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/MartingaleMeasure.html#TauCeti.Finance.equivMartingaleMeasures) stop the prices at the horizon and are shown to be convex. Superhedging duality and the second fundamental theorem will both be stated over these sets.
- **Complete markets and atoms**: [`IsCompleteMarket`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/DiscreteTime/Completeness.html#TauCeti.Finance.IsCompleteMarket) asks for replication from a constant capital and depends only on null sets. The roadmap's `atomOf` is realised by measurable atoms: on a finite space they are measurable ([`measurableSet_measurableAtom_of_finite`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/MeasurableSpace/Atom.html#TauCeti.measurableSet_measurableAtom_of_finite)), and every measurable function is constant on them. That is the linear algebra on charged atoms that 2.2 and 2.3 need.

### Roadmap coverage

Layer 1 is done: items 1.1 to 1.5 are all proved. Only the three checks of 1.1 are recorded as named examples; the checks of 1.2 to 1.5 are not. Layer 2 is partial. 2.1 is done: complete markets are defined, measurable atoms do the job of `atomOf`, and the two-point market whose state-dependent capital would suffice but whose constant capital does not is proved. The second fundamental theorem (2.2) and the branching bound (2.3) remain. Layers 3, 4 and 5 are untouched. The index holds risk-neutral weights for a Cox–Ross–Rubinstein tree with volatility scaling, from the binomial-tree library. They are not the tree of 4.1, which has its own path space, filtration and price.

## The frontier

- **The second fundamental theorem (2.2)**: prove that, without arbitrage, the market is complete iff the equivalent martingale measures agree on `ℱ T`. All its prerequisites (1.2 to 1.4, 2.1) are now in place.
- **Branching of complete markets (2.3)**: show that each atom of `ℱ t` has at most `d + 1` charged children in `ℱ (t + 1)`. It needs only 1.3, 1.4 and 2.1, so it can proceed alongside 2.2.
- **Superhedging (3.1–3.3)**: define superhedging prices, then prove the duality with the martingale-measure means and the price interval. The definition can start now, and the duality's inputs from Layer 1 are available.
- **The Cox–Ross–Rubinstein tree (4.1–4.3)**: define the path space, filtration and price, then prove the criterion that there is no arbitrage iff `a < 0 < b`, and that the martingale measure is unique. Only Layer 1 is needed.
- **The optional decomposition (3.5) and American claims (Layer 5)**: according to the roadmap, both depend only on Layer 1, which is done, together with 2.1 for Layer 5. Layer 5 also needs the Snell envelope from the OptimalStopping roadmap.
