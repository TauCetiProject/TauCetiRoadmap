<!--tauceti-status:v1 {"roadmap":"RiskMeasures","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"dual representation of Average Value at Risk as the greatest E_Q[−X] over Q with t·Q ≤ P (4.3)","state":"partial"},{"id":"Layer 5","remaining":"VaR and AVaR as risk measures on a finite set; zero-penalty measures of AVaR are those with t·Q ≤ P","state":"untouched"}],"readme_sha":"02b1f35419db07e1b81b923eb3e648ba5204f46cfdd534a037d69d61f1ce6945","roadmap":"RiskMeasures","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: RiskMeasures

This file documents the status of the RiskMeasures roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the axioms and acceptance sets, the dual representations on a finite set (now including the entropic risk measure), and Value at Risk. Layer 4 has Average Value at Risk with the Rockafellar–Uryasev formula and coherence, but not its dual representation. Layer 5, the finite-set synthesis, has not begun.

### Named results

- **The dual representation of convex risk measures** — on a finite scenario set, every convex risk measure equals the maximum, attained, of expected loss minus minimal penalty over all probability measures ([`isGreatest_sub_minimalPenalty`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.isGreatest_sub_minimalPenalty)).
- **The Artzner–Delbaen–Eber–Heath representation** — a coherent risk measure on a finite set is the maximum of expected losses over the probability measures of zero penalty ([`isGreatest_integral_of_isCoherent`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.isGreatest_integral_of_isCoherent)); conversely, the supremum of expected losses over any nonempty set of measures is coherent ([`isCoherent_sSup_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.isCoherent_sSup_integral)).
- **The entropic risk measure and relative entropy** — on a finite set with `β > 0`, `β⁻¹ log E_P[exp(−βX)]` is a convex risk measure, and `β` times its minimal penalty at `Q` is the relative entropy `klDiv Q P` ([`isConvex_entropicRisk_and_minimalPenalty_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/Entropic.html#TauCeti.Finance.isConvex_entropicRisk_and_minimalPenalty_eq)).
- **The Rockafellar–Uryasev formula** — for a law with integrable negative part and `0 < t < 1`, Average Value at Risk is the least value of `z + t⁻¹ E[(−X − z)⁺]`, the minimisers being exactly the interval from Value at Risk to minus the lower quantile ([`isLeast_averageValueAtRisk`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.isLeast_averageValueAtRisk)).
- **Value at Risk is not subadditive** — at every level strictly between 0 and 1, two positions on a four-point probability space have a sum carrying strictly more Value at Risk than the two separately ([`exists_valueAtRisk_add_gt`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/ValueAtRisk.html#TauCeti.Finance.exists_valueAtRisk_add_gt)).

### Notable definitions and infrastructure

- **The minimal penalty.** [`minimalPenalty`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.minimalPenalty) is the supremum in `EReal` of the expected losses of acceptable positions. It is the least penalty that represents the measure, takes only the values 0 and `+∞` for coherent measures, and is the language in which the entropic result and Layer 5 are stated.
- **Average Value at Risk of a law.** [`averageValueAtRisk`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.averageValueAtRisk) is the level-average of Value at Risk, identified with minus the average of the lower quantile and with Value at Risk plus `t⁻¹` times the expected loss beyond it. It is [coherent](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.averageValueAtRisk_coherent) for almost sure order on any probability space.
- **Acceptance sets and their risk measures.** [`acceptanceSet`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/Basic.html#TauCeti.Finance.acceptanceSet) and [`riskMeasureOf`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/Basic.html#TauCeti.Finance.riskMeasureOf) translate between capital requirements and sets of acceptable positions, with convexity and homogeneity read off the set.

### Roadmap coverage

Layers 1, 2 and 3 are done: every named milestone of 1.1–1.3, 2.1–2.3, 3.1 and 3.2 is in the tree. Layer 4 is partial: the definition, the Rockafellar–Uryasev formula (4.1) and coherence (4.2) are proved, but the index holds no dual representation of Average Value at Risk (4.3). Layer 5 is untouched: the index has no statement making Value at Risk or Average Value at Risk a risk measure in the sense of Layer 1, nor one describing the zero-penalty measures of Average Value at Risk.

## The frontier

- **Value at Risk and Average Value at Risk as risk measures on a finite set (5.1, first two parts).** Both are short corollaries, since pointwise order implies almost sure order: Value at Risk from its monetary properties, and Average Value at Risk for `t < 1` from coherence through Layer 1's criterion. The level `t = 1`, where it is `E_P[−X]`, uses [`averageValueAtRisk_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.averageValueAtRisk_one).
- **The dual representation of Average Value at Risk (4.3).** For an integrable position and `0 < t ≤ 1`, Average Value at Risk should be the greatest `E_Q[−X]` over `Q` with `t·Q ≤ P`. The upper bound comes from the Rockafellar–Uryasev formula; attainment needs an explicit tail density built with `withDensity`.
- **The zero-penalty measures of Average Value at Risk (5.1, third part).** These should be exactly the measures with `t·Q ≤ P`, so that the coherent representation of 2.2 becomes that of 4.3. It waits on 4.3.
