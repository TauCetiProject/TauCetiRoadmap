# Progress log: PrimeProductIntervals

An append-only record of what landed on the PrimeProductIntervals roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5248417a03a03feba1659fcd080b9287d656bdc1","prs":[60449],"roadmap":"PrimeProductIntervals","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
## PrimeProductIntervals: 2026-12-15 to 2026-12-16 (`5248417` to `ec0b239`)

The first work on this roadmap carries out its middle step, the incidence bound that turns "many good starts" into "many distinct products" (TauCeti#60449). For a pair of positive factors p and q, the set of starts t at which p lies in (t, ut] and q lies in (x/t, ux/t] is defined as [`pairStarts`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.pairStarts), and [`mem_pairStarts`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.mem_pairStarts) checks that clearing denominators gives the intersection of three intervals. With u = 1 + d, each such set has length at most d·b ([`volume_pairStarts_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.volume_pairStarts_le)), so integrating the indicators of any finite family of pairs over the starts gives at most d·b times the number of pairs ([`lintegral_sum_indicator_pairStarts_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.lintegral_sum_indicator_pairStarts_le)). These are stated for d ≥ 0 and need no positivity hypothesis on b, so they are slightly more general than the README's statement.

To count products instead of pairs, a new number-theoretic lemma [`Nat.injOn_mul_of_prime_of_le`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Prime/Finset.html#Nat.injOn_mul_of_prime_of_le) shows that (p, q) ↦ pq is injective on pairs with p prime and 0 < q ≤ p. That covers the balanced bands q < √x < p. With this, Layer 2 is complete. Nothing yet addresses the exceptional-start estimate or the reciprocal change of variables in Layer 1, or the two-scale and global theorems in Layer 3.
