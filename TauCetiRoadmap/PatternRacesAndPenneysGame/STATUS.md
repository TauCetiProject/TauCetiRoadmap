<!--tauceti-status:v1 {"roadmap":"PatternRacesAndPenneysGame","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"fa90b07386ed1c69f62b98854c54fff650a8ee89207890cd85a6cbee0d40b224","roadmap":"PatternRacesAndPenneysGame","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: PatternRacesAndPenneysGame

This file documents the status of the PatternRacesAndPenneysGame roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are proved, from correlations to Penney's game. That includes all three headline theorems: Li's linear system, Conway's two-pattern formulas from any history, and Penney's game for a fair coin, with the length-three table and nontransitivity in every length at least three. What remains lies outside the roadmap's stated scope.

### Named results

- **Li's linear system** ([`li_race_system`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/LiSystem.html#TauCeti.Probability.PatternRace.li_race_system)) — take finitely many patterns, at least one, none a factor of another and none a suffix of the history `h`, whose letters have positive probability. Then the winning probabilities `q_i` sum to one, and for every `j` the mean race length is `Σ_i q_i c(A_i, A_j) − c(h, A_j)`.
- **Conway's formulas for two patterns** ([`measureReal_firstWins_pair_one_mul_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/TwoPatterns.html#TauCeti.Probability.PatternRace.measureReal_firstWins_pair_one_mul_eq)) — from the empty history, the odds that `B` comes before `A` are `AA − AB` to `BB − BA`. Closed forms for the [winning probability](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/TwoPatterns.html#TauCeti.Probability.PatternRace.measureReal_firstWins_pair_zero) and the [mean length](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/TwoPatterns.html#TauCeti.Probability.PatternRace.toReal_lintegral_raceTime_pair) hold from any history.
- **Penney's nontransitivity** ([`penney_nontransitive`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Penney.html#TauCeti.Probability.PatternRace.penney_nontransitive)) — for a fair coin, Conway's reply to any binary word of length at least three comes first with probability greater than `1/2`. So no such word beats every other.
- **Penney's game in length three** ([`penney_length_three`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Penney.html#TauCeti.Probability.PatternRace.penney_length_three)) — Conway's reply is the unique best reply among words of length three. It wins with probability `7/8`, `3/4` or `2/3`, according to the word.
- **The fair-game identity** ([`integral_correlation_stopped`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.integral_correlation_stopped)) — at time `min(τ, n)`, the expected correlation of the observed word with the target is its correlation with the history plus `E[min(τ, n)]`. This is proved without an optional stopping theorem, and everything above rests on it.

### Notable definitions and infrastructure

- **The correlation of two words** ([`correlation`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation)) — the money a team of fair gamblers holds. Every formula of the roadmap is expressed through it. Under the uniform law it [reduces to a sum of powers of the alphabet size](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation_uniformOn_univ), which turns Penney's statements into arithmetic.
- **The race and its winners** ([`raceTime`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.raceTime), [`firstWins`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Winner.html#TauCeti.Probability.PatternRace.firstWins)) — `raceTime` is the first draw at which some pattern ends the observed word, and `firstWins` is the event that a given pattern does. For a countable family both are measurable, and the winning events are disjoint when no pattern is a suffix of another.
- **Termination** ([`ae_raceTime_ne_top`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Termination.html#TauCeti.Probability.PatternRace.ae_raceTime_ne_top)) — the race ends almost surely, with a [geometric tail](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Termination.html#TauCeti.Probability.PatternRace.measure_lt_raceTime_le_pow) and a mean of at most `|A_i|/p`. This is what lets the fair-game identity pass to the limit.

### Roadmap coverage

All layers are done.

- **Layer 1** (§1.1) is done.
- **Layer 2** is done: the fair-game identity §2.1 and termination §2.2.
- **Layer 3** (§3.1, Li's system) is done.
- **Layer 4** is done.
  - §4.1 appears as two lemmas, [`AB < AA`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/TwoPatterns.html#TauCeti.Probability.PatternRace.correlation_lt_correlation_self) and [`1 + BA ≤ AA`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/LiSystem.html#TauCeti.Probability.PatternRace.one_add_correlation_le_correlation_self), which cover all four inequalities by symmetry. There is no single `conway_brackets_pos`.
  - §4.2 is proved from any history.
- **Layer 5** is done: the margin §5.1, the table §5.2 and nontransitivity §5.3.

The roadmap's fair coin is the uniform law on `Bool`, not a named `fairCoin`. The worked checks and negative controls are recorded as examples, among them the biased coin for which Conway's reply to `HHH` wins only `271/1000`.

## The frontier

- **Nothing remains on the roadmap as written.** Every numbered statement has a proved counterpart in the tree.
- **Optimal replies beyond length three.** The README sets aside the optimal reply in Penney's game for lengths at least four, and biased coins beyond the single negative control.
- **Uniqueness of the solution of Li's system** for three or more patterns is explicitly not treated. For two patterns it follows from the positive denominator, which is proved.
- **The single-pattern theory beyond the mean** is out of scope: generating functions, higher moments and tail asymptotics. The mean itself, `c(w, w) − c(h, w)`, is [proved](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/LiSystem.html#TauCeti.Probability.PatternRace.toReal_lintegral_raceTime_single).
