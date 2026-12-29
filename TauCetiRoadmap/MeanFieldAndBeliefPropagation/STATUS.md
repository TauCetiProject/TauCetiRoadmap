<!--tauceti-status:v1 {"roadmap":"MeanFieldAndBeliefPropagation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"elbo form of 1.1 (lawMeasure, productLaw) and optimality of the update; sweeps (1.2); Ising equations and Curie–Weiss limit (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"0682b4bf2113b397c8bfa1bbe7c27fdb5cb61a2b092b1e751f302d831350b2cf","roadmap":"MeanFieldAndBeliefPropagation","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MeanFieldAndBeliefPropagation

This file documents the status of the MeanFieldAndBeliefPropagation roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun. Part of Layer 1 is done: the coordinate update of naive mean field and its exact gain, proved for the finite mean-field free entropy. The evidence-lower-bound form, sweeps, the Ising equations and the Curie–Weiss limit are still open, and nothing has landed for the tree factorisation, belief propagation or the Bethe free entropy (Layers 2 and 3).

### Named results

- **The exact gain of a coordinate-ascent step** — if one factor of a product law is replaced by its CAVI update, the mean-field free entropy changes by an exact amount, provided the old factor sums to one ([`meanFieldFreeEntropy_caviUpdate_sub`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.meanFieldFreeEntropy_caviUpdate_sub)). This is the finite heart of 1.1. It is not yet stated for `elbo`, and the optimality of the update is not yet stated either.

### Notable definitions and infrastructure

- **The CAVI update** — the update at a vertex is the softmax of the expected log weights ([`caviCoord`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.caviCoord), [`expectedLog`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.expectedLog)), and [`caviUpdate`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.caviUpdate) replaces just that factor. The update is strictly positive, does not depend on the old factor and is idempotent. These are exactly the facts that sweeps (1.2) and the Ising fixed-point equations (1.3) will use.
- **The mean-field free entropy** — [`meanFieldFreeEntropy`](https://taucetiproject.org/docs/TauCeti/Probability/GraphicalModel/MeanField/Gain.html#TauCeti.GraphicalModel.meanFieldFreeEntropy) is the explicit sum the README's first claim of 1.1 says the evidence lower bound of a product law equals. A lemma identifying the two would carry everything proved here over to `elbo`.
- **The product simplex** — [`productSimplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.productSimplex), the families of probability vectors, one per variable. A CAVI step preserves it. Compactness of the single simplex is already available, as required by the limit-point argument of 1.2.

### Roadmap coverage

Layer 1 is partial. In 1.1, the definitions `expectedLog`, `caviCoord`, `caviUpdate` and `productSimplex` and the exact gain identity for the finite functional are done. Still missing from 1.1 are `lawMeasure`, `productLaw`, the formula equating `elbo` of a product law with the mean-field free entropy (the Lebesgue-decomposition step), and the statement that the update is the unique best replacement. Sections 1.2 (`caviSweep`: monotonicity, fixed points, limit points) and 1.3 (Ising equations, Curie–Weiss limit) have no declarations in the tree. Layers 2 and 3 are untouched: the index holds no tree factorisation, `bpStep`, `pairwiseLaw`, local polytope or `betheFreeEntropy`. Layer 2's suppliers are present: the global Markov property and `isGlobalMarkov_iff_forall_disjoint`.

## The frontier

- **The evidence-lower-bound form of 1.1** — define `lawMeasure` and `productLaw` and prove that `elbo (lawMeasure p) (productLaw q)` equals the mean-field free entropy for positive `p`. The Lebesgue decomposition at atoms is the only measure-theoretic step. After it, `elbo_caviUpdate_sub_elbo` follows from the gain already proved.
- **Optimality of the update** — show that every other probability vector at the vertex gives a free entropy no larger than the update does, with equality only at the update, via the nonnegativity of relative entropy against a positive vector.
- **Sweeps (1.2)** — define `caviSweep` and prove monotonicity, the bound by `log Z` (an `elbo_le_log` lemma for the evidence lower bound is in the tree), the fixed-point characterisation, and that limit points are fixed points.
- **The Ising mean-field equations and the Curie–Weiss limit (1.3)** — these need 1.2 and CurieWeissModel's limit of the free energy.
- **The division-free tree factorisation (2.1)** — this has no dependency on Layer 1 and opens Layers 2 and 3. Its suppliers, the global Markov property and its disjoint-sets form, are in place.
