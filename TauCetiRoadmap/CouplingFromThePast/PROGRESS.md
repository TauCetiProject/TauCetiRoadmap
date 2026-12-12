# Progress log: CouplingFromThePast

An append-only record of what landed on the CouplingFromThePast roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"84c03e18e1a5e4f34ef7b965941fc4ae055f8d03","prs":[52949],"roadmap":"CouplingFromThePast","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## CouplingFromThePast: 2026-12-04 to 2026-12-05 (`84c03e1` to `2b41f50`)

The first work on coupling from the past is the probabilistic engine behind almost-sure coalescence, proved for an abstract random time rather than for the coalescence time itself (TauCeti#52949). For any time whose tail probabilities are submultiplicative, [a geometric tail bound](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/GeometricTail.html#MeasureTheory.Measure.measureReal_natCast_mul_lt_le_pow_of_submultiplicative) says that the probability of exceeding `m t` is at most the `m`-th power of the probability of exceeding `t`, and [a finiteness criterion](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/GeometricTail.html#MeasureTheory.Measure.ae_lt_top_iff_of_submultiplicative_tail) says that such a time is almost surely finite exactly when it stays below some finite bound with positive probability. These are the two consequences that Layer 2 of the roadmap draws from submultiplicativity.

What is not there yet is everything specific to random maps: the backward and forward compositions of Layer 1, the coalescence times themselves and the proof that their tails really are submultiplicative, and Propp and Wilson's exactness theorem. Applying the new lemmas to the backward coalescence time waits on those definitions.
