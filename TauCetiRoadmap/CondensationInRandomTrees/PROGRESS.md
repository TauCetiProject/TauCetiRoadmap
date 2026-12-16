# Progress log: CondensationInRandomTrees

An append-only record of what landed on the CondensationInRandomTrees roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"951e4bf29cb7a1876e419e92e7a65da23045aea5","prs":[60074],"roadmap":"CondensationInRandomTrees","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## CondensationInRandomTrees: 2026-12-15 to 2026-12-15 (`951e4bf` to `414a5ac`)

The roadmap's first piece of mathematics is the finite setup of §1.1: a word of n independent letters with offspring law μ, and the same word conditioned on its total. The law of the word is [`wordLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.wordLaw). The atom of its sum at k is [`sumMass`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumMass). The conditioned law is [`sumCond`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond). The main identity is the conditional atom formula, [`sumCond_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_real_singleton): at a word of sum k, the conditioned law gives the product of the letter masses divided by the sum's atom, and it gives zero to every other word. The conditioned law is also [invariant under permuting coordinates](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_map_piCongrLeft), and it is a probability measure when the atom is positive and the zero measure exactly when the atom vanishes (TauCeti#60074).

Two general point-mass formulas for conditional measures came with it. One is for a single space with measurable singletons ([`cond_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/ConditionalProbability.html#ProbabilityTheory.cond_real_singleton)). The other is for finite products of σ-finite measures ([`cond_pi_real_singleton`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Pi/Cond.html#ProbabilityTheory.cond_pi_real_singleton)).

§1.1 is not yet complete. Two identities are still missing: the convolution identity for the sum atoms, and the prefix formula that gives the conditional probability of an initial segment. Nothing from the tail estimates or local subexponentiality of §§1.2–1.3 has appeared yet, and neither has anything from the later layers.
