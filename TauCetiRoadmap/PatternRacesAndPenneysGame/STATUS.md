<!--tauceti-status:v1 {"roadmap":"PatternRacesAndPenneysGame","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"race setup (i.i.d. letters, raceTime), the fair-game identity 2.1 and geometric termination 2.2","state":"untouched"},{"id":"Layer 3","remaining":"Li's linear system 3.1, after Layer 2","state":"untouched"},{"id":"Layer 4","remaining":"Conway's brackets 4.1 and the two-pattern race 4.2, after Layer 3","state":"untouched"},{"id":"Layer 5","remaining":"conwayReply and its margin 5.1 (needs only definitions), then the length-three table 5.2 and nontransitivity 5.3","state":"untouched"}],"readme_sha":"fa90b07386ed1c69f62b98854c54fff650a8ee89207890cd85a6cbee0d40b224","roadmap":"PatternRacesAndPenneysGame","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: PatternRacesAndPenneysGame

This file documents the status of the PatternRacesAndPenneysGame roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, on correlations of words, is done. Layers 2 to 5 have not been started: the race, its fair-game identity, Li's linear system, Conway's two-pattern formulas and Penney's game. None of the probabilistic setup exists yet: no i.i.d. letter draws, no race time, no winning events.

### Named results

- **Correlation with the end of a longer word** ([`correlation_eq_of_isSuffix`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation_eq_of_isSuffix)): if `u` is a suffix of `s`, and either `v` is no longer than `u` or `u` is not a factor of `v`, then `c(s, v) = c(u, v)`. This is the step in Li's theorem that turns the word observed when the race stops into the winning pattern.

### Notable definitions and infrastructure

- **The correlation of two words** ([`correlation`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation)): for each overlap length `k` where the last `k` letters of `u` are the first `k` letters of `v`, it adds the fair payoff of those letters. Its values on empty and one-letter words are worked out. Every later layer is stated in terms of this quantity.
- **The fair payoff of a chain of bets** ([`chainPayoff`](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.chainPayoff)): the product of the reciprocal letter probabilities. It is multiplicative under concatenation, and [equals one over the probability of the word](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.chainPayoff_eq_inv_prod). The identity `π_k μ{a_k} = π_{k−1}` in the fair-game argument will come from this.

### Roadmap coverage

Layer 1 (§1.1) is done. Layer 2 (the fair-game identity §2.1 and termination §2.2), Layer 3 (Li's system), Layer 4 (Conway's brackets and the two-pattern race) and Layer 5 (Conway's reply margin, the length-three table and nontransitivity) are untouched. A search of the current tree found no declarations for the race time, the i.i.d. letter hypothesis, the winning events, the fair coin or Conway's reply.

## The frontier

- **The margin of Conway's reply (§5.1).** This is the inequality `AA + BA − BB − AB ≥ 2^{m−3}` for fair-coin correlations of a binary word and its Conway reply. It needs only the definitions and Layer 1's correlation, so it can be done now, in parallel with the probability. The reply `conwayReply` itself still has to be defined.
- **The fair-game identity (§2.1).** This is `E[c(o(min(τ, n)), A_j)] = c(h, A_j) + E[min(τ, n)]`, proved by telescoping and independence of one draw from the past. It first needs the race setup from the Conventions: i.i.d. letters, the observed word, the race time, and measurability of `{τ > m}` for a countable family.
- **Termination with a geometric tail (§2.2).** This is `P(τ > j|A_i|) ≤ (1 − p)^j` and `E τ ≤ |A_i|/p`, by independent blocks of draws. It needs the same setup as §2.1, but not §2.1 itself.
- **Li's linear system (§3.1).** This combines §1.1, §2.1 and §2.2 through dominated and monotone convergence, and is blocked on Layer 2.
- **Conway's formulas and Penney's game (§§4.1–5.3).** These are downstream of Li's system. Nontransitivity also needs §5.1.
