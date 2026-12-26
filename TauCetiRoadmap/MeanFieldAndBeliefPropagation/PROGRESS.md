# Progress log: MeanFieldAndBeliefPropagation

An append-only record of what landed on the MeanFieldAndBeliefPropagation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"db5becefae86571f6b7846182b730fcc34499ed4","prs":[64324],"roadmap":"MeanFieldAndBeliefPropagation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## MeanFieldAndBeliefPropagation: 2026-12-21 to 2026-12-21 (`db5bece` to `02914fb`)

The roadmap's first result is the exact gain of a coordinate-ascent step for naive mean field, in its finite form (TauCeti#64324). The [mean-field free entropy](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.meanFieldFreeEntropy) of a product of probability vectors is the product-weighted log target plus the entropies of the factors. Replacing the factor at one vertex by the [CAVI update](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.caviCoord), the softmax of the [expected log weights](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.expectedLog), changes it by an [exact amount](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.meanFieldFreeEntropy_caviUpdate_sub) whenever the old factor sums to one. Around this sit the expected facts: the update is a strictly positive probability vector, it ignores the old factor at its vertex, a repeated step at the same vertex does nothing, and [one step keeps the family](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.caviUpdate_mem_productSimplex) in the [product simplex](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.productSimplex).

Several parts of 1.1 are still to come. The gain is stated for the finite functional, not yet for the evidence lower bound of `productLaw q` against `lawMeasure p`, and neither of those measures has been defined. Nor does any declaration yet show that the update is the unique best replacement for the factor.
