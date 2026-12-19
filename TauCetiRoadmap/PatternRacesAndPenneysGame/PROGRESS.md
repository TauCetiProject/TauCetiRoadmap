# Progress log: PatternRacesAndPenneysGame

An append-only record of what landed on the PatternRacesAndPenneysGame roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"dab51ca2ff14088505e892e9c18ee496e39ee908","prs":[59463],"roadmap":"PatternRacesAndPenneysGame","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
## PatternRacesAndPenneysGame: 2026-12-14 to 2026-12-14 (`dab51ca` to `12b6876`)

The roadmap's first contribution sets up the correlation of two words and proves the one theorem of Layer 1 (TauCeti#59463). The [correlation](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation) `c(u, v)` adds up, over each overlap length `k` where the end of `u` matches the start of `v`, the [fair payoff](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.chainPayoff) of those `k` letters, which is the reciprocal of their probability. The theorem is [correlation with the end of a longer word](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.correlation_eq_of_isSuffix): if `u` is a suffix of `s`, and either `v` is no longer than `u` or `u` is not a factor of `v`, then `s` and `u` have the same correlation with `v`. Li's theorem will use this to replace the word observed when the race stops with the winning pattern.

The rest of the work is basic API: payoffs of empty, one-letter and concatenated words, the identity [payoff = 1/probability](https://taucetiproject.org/docs/TauCeti/Probability/PatternRace/Correlation.html#TauCeti.Probability.PatternRace.chainPayoff_eq_inv_prod), nonnegativity, the values of the correlation on one-letter words, and a few general lemmas about the last `n` entries of a list. Nothing probabilistic has landed yet. There is no race, no fair-game identity and no termination bound, so Li's system, Conway's formulas and Penney's game have not been started.
