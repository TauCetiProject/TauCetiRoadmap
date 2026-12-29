<!--tauceti-status:v1 {"roadmap":"RiskMeasures","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the entropic risk measure: convexity and minimal penalty equal to relative entropy divided by β (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"dual representation of Average Value at Risk as the greatest E_Q[−X] over Q with t·Q ≤ P (4.3)","state":"partial"},{"id":"Layer 5","remaining":"VaR and AVaR as risk measures on a finite set; zero-penalty measures of AVaR are those with t·Q ≤ P","state":"untouched"}],"readme_sha":"02b1f35419db07e1b81b923eb3e648ba5204f46cfdd534a037d69d61f1ce6945","roadmap":"RiskMeasures","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RiskMeasures

This file documents the status of the RiskMeasures roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done: the axioms and acceptance sets, and Value at Risk. Two layers are partial. Layer 2 has the convex and coherent dual representations on a finite set, but not the entropic risk measure. Layer 4 has Average Value at Risk with the Rockafellar–Uryasev formula and coherence, but not its dual representation. Layer 5, the finite-set synthesis, has not begun.

### Named results

- **The dual representation of convex risk measures** — on a finite scenario set, every convex risk measure equals the maximum, attained, of expected loss minus minimal penalty over all probability measures ([`isGreatest_sub_minimalPenalty`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.isGreatest_sub_minimalPenalty)).
- **The Artzner–Delbaen–Eber–Heath representation** — a coherent risk measure on a finite set is the maximum of expected losses over the probability measures of zero penalty ([`isGreatest_integral_of_isCoherent`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.isGreatest_integral_of_isCoherent)). Conversely, the supremum of expected losses over any nonempty set of measures is coherent ([`isCoherent_sSup_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.isCoherent_sSup_integral)).
- **The Rockafellar–Uryasev formula** — for a law with integrable negative part and `0 < t < 1`, Average Value at Risk is the least value of `z + t⁻¹ E[(−X − z)⁺]`, and the minimisers are exactly the interval from Value at Risk to minus the lower quantile ([`isLeast_averageValueAtRisk`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.isLeast_averageValueAtRisk)).
- **Coherence of Average Value at Risk** — on any probability space and for `0 < t < 1`, Average Value at Risk of measurable positions with integrable negative part is antitone for almost sure order, cash invariant, positively homogeneous and subadditive ([`averageValueAtRisk_coherent`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.averageValueAtRisk_coherent)).
- **Value at Risk is not subadditive** — at every level strictly between 0 and 1, there are two positions on a four-point probability space whose sum carries strictly more Value at Risk than the two separately ([`exists_valueAtRisk_add_gt`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/ValueAtRisk.html#TauCeti.Finance.exists_valueAtRisk_add_gt)).

### Notable definitions and infrastructure

- **The minimal penalty.** [`minimalPenalty`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/MinimalPenalty.html#TauCeti.Finance.minimalPenalty) is the supremum in `EReal` of the expected losses of acceptable positions. It is shown to be the least penalty that represents the measure, and for coherent measures it takes only the values 0 and `+∞`. The entropic risk measure (2.3) and Layer 5 are stated in its terms.
- **Average Value at Risk of a law.** [`averageValueAtRisk`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.averageValueAtRisk) is the level-average of Value at Risk. It is identified with minus the average of the lower quantile, and with Value at Risk plus `t⁻¹` times the expected loss beyond it.
- **Acceptance sets and their risk measures.** [`acceptanceSet`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/Basic.html#TauCeti.Finance.acceptanceSet) and [`riskMeasureOf`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/Basic.html#TauCeti.Finance.riskMeasureOf) translate between capital requirements and sets of acceptable positions. Convexity and homogeneity are read off the set.

### Roadmap coverage

Layers 1 and 3 are done: every named milestone of 1.1–1.3, 3.1 and 3.2 is in the tree. Layer 2 is partial. The minimal penalty and the convex dual representation (2.1) are proved, as are both directions of the coherent representation (2.2). The entropic risk measure (2.3) is absent from the tree. Layer 4 is partial. The definition and the Rockafellar–Uryasev formula (4.1) are proved, and so is coherence (4.2). The dual representation of Average Value at Risk (4.3) is not in the tree. Layer 5 is untouched: the index has no statement making Value at Risk or Average Value at Risk a risk measure in the sense of Layer 1.

## The frontier

- **Value at Risk and Average Value at Risk as risk measures on a finite set (5.1, first two parts).** Both are now short corollaries, since pointwise order implies almost sure order. For Value at Risk this follows from its monetary properties. For Average Value at Risk with `t < 1` it follows from coherence, which upgrades through Layer 1's criterion. The level `t = 1`, where Average Value at Risk is `E_P[−X]`, needs [`averageValueAtRisk_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/RiskMeasure/AverageValueAtRisk.html#TauCeti.Finance.averageValueAtRisk_one).
- **The dual representation of Average Value at Risk (4.3).** What remains is to show that, for an integrable position and `0 < t ≤ 1`, Average Value at Risk is the greatest `E_Q[−X]` over `Q` with `t·Q ≤ P`. The upper bound comes from the Rockafellar–Uryasev formula; attainment needs an explicit tail density.
- **The entropic risk measure (2.3).** Still to do are defining `β⁻¹ log E_P[exp(−βX)]`, proving it convex, and identifying `β` times its minimal penalty with relative entropy. The README routes this through Tau Ceti's Donsker–Varadhan formula and the new characterisation of the minimal penalty as a supremum over all positions.
- **The zero-penalty measures of Average Value at Risk (5.1, third part).** This is the statement that these measures are exactly those with `t·Q ≤ P`. It waits on 4.3.
