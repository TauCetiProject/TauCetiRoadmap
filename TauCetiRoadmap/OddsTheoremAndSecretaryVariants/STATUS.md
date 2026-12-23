<!--tauceti-status:v1 {"roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"everything: the rule from a fixed index, the odds theorem over all stopping times, the (n/(n+1))^n \u003e 1/e bound and its sharpness","state":"untouched"},{"id":"Layer 2","remaining":"relative ranks of i.i.d. atomless qualities are IsRelativeRanks; the postdoc and best-or-worst optimal values","state":"untouched"},{"id":"Layer 3","remaining":"3.2: the extremal laws attaining (n/(n+1))^n, which reduces to the odds theorem 1.2","state":"partial"}],"readme_sha":"00cce6b35aaa9fd2e923b6c456671b51ba9490a0a644bec6e7402d1beddb4072","roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: OddsTheoremAndSecretaryVariants

This file documents the status of the OddsTheoremAndSecretaryVariants roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One of the roadmap's three families has started: the lower bound for choosing the maximum with full information (3.1) is proved. Its sharpness (3.2) is still open. Bruss's odds theorem (Layer 1) and the rank-based variants (Layer 2) have not begun.

### Named results

- **The Allaart–Islas lower bound for full information** — for `n + 1` independent real observations whose laws have no atoms, some stopping time of the natural filtration selects the largest with probability at least `(n/(n+1))^n`; the proof uses a single threshold level instead of the paper's reduction to two-point laws ([`exists_stoppingTime_pow_le_bestChoice`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/FullInformation.html#TauCeti.exists_stoppingTime_pow_le_bestChoice)).

### Notable definitions and infrastructure

- **The arithmetic–geometric mean inequality for products of `1 + r i`** — if each `r i ≥ −1` and the `r i` sum to at most `x`, the product of the `1 + r i` is at most `(1 + x/#s)^#s`. The Layer 3 lower bound rests on this step, and the odds theorem's lower bound (1.3) needs the same step ([`Real.prod_one_add_le_one_add_div_card_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/ProdOneAdd.html#Real.prod_one_add_le_one_add_div_card_pow)).
- The supplier side from OptimalStopping is in place: the value theorem for the finite-horizon Snell envelope, [`isGreatest_integral_stoppedValue`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Optimality.html#TauCeti.isGreatest_integral_stoppedValue), which 1.2, 2.2 and 2.3 use, and the predicate [`IsRelativeRanks`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/RelativeRanks.html#TauCeti.IsRelativeRanks), which 2.1 is meant to establish.

### Roadmap coverage

Layer 3 is partial: 3.1 is done, and 3.2, the explicit extremal laws for which no stopping time beats `(n/(n+1))^n`, remains. Layers 1 and 2 are untouched. The tree index has nothing for the last-success reward, `oneSuccessProb`, the odds threshold, the rule from a fixed index, the odds theorem, its lower bound or its sharpness. It also has nothing for `countAbove`, the relative-rank filtration of i.i.d. qualities, or the postdoc and best-or-worst values.

## The frontier

- **The rule from a fixed index (1.1)** — define the last-success reward, `oneSuccessProb` and the odds threshold, and show that stopping on the first success from trial `k` wins with probability `oneSuccessProb p k n`. It needs only Mathlib, and everything in Layer 1 starts here.
- **Bruss's odds theorem over all stopping times (1.2)** — the optimality statement for a filtration with independent future trials. It needs 1.1, and its backward induction runs through OptimalStopping's Snell-envelope value theorem, which is already available.
- **The odds lower bound and its sharpness (1.3, 1.4)** — `(n/(n+1))^n > 1/e` when the odds sum to at least one, attained at `p ≡ 1/(n+1)`. The arithmetic–geometric mean step is already there.
- **Sharpness of the full-information bound (3.2)** — the explicit mixture laws with value exactly `(n/(n+1))^n`. This is blocked on 1.2, to which it reduces.
- **Independence and uniformity of relative ranks (2.1)** — show that i.i.d. qualities without atoms give `IsRelativeRanks`. This opens the postdoc (2.2) and best-or-worst (2.3) problems.
