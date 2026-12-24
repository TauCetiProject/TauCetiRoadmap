<!--tauceti-status:v1 {"roadmap":"PatternRacesAndPenneysGame","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"termination 2.2: the geometric tail P(τ \u003e j|A_i|) ≤ (1 − p)^j, τ \u003c ∞ a.s. and E τ ≤ |A_i|/p","state":"partial"},{"id":"Layer 3","remaining":"the winning events FirstWins and Li's linear system 3.1, after 2.2","state":"untouched"},{"id":"Layer 4","remaining":"Conway's brackets 4.1 and the two-pattern race 4.2, after Layer 3","state":"untouched"},{"id":"Layer 5","remaining":"the length-three table 5.2 and nontransitivity 5.3, both after 4.2","state":"partial"}],"readme_sha":"fa90b07386ed1c69f62b98854c54fff650a8ee89207890cd85a6cbee0d40b224","roadmap":"PatternRacesAndPenneysGame","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: PatternRacesAndPenneysGame

This file documents the status of the PatternRacesAndPenneysGame roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 on correlations is done. Layer 2 has the race and its fair-game identity but not termination. Layer 5 has the combinatorial margin of Conway's reply but none of its probabilistic statements. Li's linear system (Layer 3) and the two-pattern formulas (Layer 4) have not begun, and both wait on termination.

### Named results

- **The fair-game identity** ([`integral_correlation_stopped`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.integral_correlation_stopped)) — take i.i.d. letters, a countable family of patterns, and a target pattern whose letters have positive probability and which is not a suffix of the history. Then the expected correlation of the word seen at `min(τ, n)` with the target equals its correlation with the history plus `E[min(τ, n)]`. The proof uses no optional stopping theorem.
- **The margin of Conway's reply** ([`conwayReply_margin`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/ConwayReply.html#TauCeti.Probability.PatternRace.conwayReply_margin)) — for a binary word `A` of length `m ≥ 3` and its reply `B`, the fair-coin correlations satisfy `AA + BA − BB − AB ≥ 2^{m−3}`. This is the inequality that will make the reply win more than half the time.
- **Correlation with the end of a longer word** ([`correlation_eq_of_isSuffix`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation_eq_of_isSuffix)) — if `u` is a suffix of `s`, and either `v` is no longer than `u` or `u` is not a factor of `v`, then `c(s, v) = c(u, v)`. Li's theorem uses this to replace the word seen at the stopping time with the winning pattern.

### Notable definitions and infrastructure

- **The correlation of two words** ([`correlation`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation)): over each overlap length where the end of `u` matches the start of `v`, it adds the [fair payoff](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.chainPayoff) of the overlap. It is now bounded by the [sum of the payoffs of the prefixes of `v`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation_le_sum_chainPayoff_take), which is the domination the limit in Li's theorem needs.
- **The race time** ([`raceTime`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.raceTime)): the first draw `n ≥ 1` after which some pattern ends the [observed word](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.observed), valued in `ℕ∞`. For a countable family it comes with [measurability of `{τ > m}`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.measurableSet_lt_raceTime) and with the fact that a race that ends is [won by some pattern](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.exists_isSuffix_observed_raceTime).
- **I.i.d. letters** ([`IsIIDLetters`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.IsIIDLetters)): the standing hypothesis on the draws. The coordinates of the [infinite product measure](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Race.html#TauCeti.Probability.PatternRace.isIIDLetters_infinitePi) satisfy it, which is the realisation §4.1 calls for.

### Roadmap coverage

Layer 1 (§1.1) is done. Layer 2 is partial: §2.1 is proved, and §2.2, the geometric tail bound with almost-sure termination and `E τ ≤ |A_i|/p`, is missing. Layer 5 is partial: [Conway's reply](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/ConwayReply.html#TauCeti.Probability.PatternRace.conwayReply) and its margin §5.1 are proved, while the length-three table §5.2 and nontransitivity §5.3 are missing. Layers 3 and 4 are untouched. A search of the tree found nothing for termination, the winning events `FirstWins`, Li's system, Conway's brackets, the two-pattern race, a named `fairCoin` or either Penney theorem. The fair-coin lemmas that exist are stated for the uniform law on `Bool`.

## The frontier

- **Termination with a geometric tail (§2.2).** What remains is `P(τ > j|A_i|) ≤ (1 − p)^j`, then `τ < ∞` almost surely and `E τ ≤ |A_i|/p`, by independent blocks of draws. The race setup it needs is all in place.
- **The winning events and Li's linear system (§3.1).** This needs `FirstWins` with its disjointness, `Σ q_i = 1`, and the limit `n → ∞` in the fair-game identity by dominated and monotone convergence. It is blocked on §2.2. The domination bound and the suffix lemma §1.1 already exist.
- **Conway's brackets and the two-pattern race (§§4.1–4.2).** These are algebra on top of §3.1, using the product-measure realisation that already exists.
- **Penney's game (§§5.2–5.3).** Nontransitivity follows from §4.2 with the empty history together with the margin, which is already proved. The length-three table needs §4.2 and the 56 fair-coin correlation computations.
