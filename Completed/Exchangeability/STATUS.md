<!--tauceti-status:v1 {"roadmap":"Exchangeability","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08+00:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"778c68c43316cb08437ea5f96d30284c70140a43fbc83c1fb228589e1fd2b25a","roadmap":"Exchangeability","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: Exchangeability

This file documents the status of the Exchangeability roadmap up until `f4d86a5` (2026-12-25T16:43:08+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The de Finetti–Ryll-Nardzewski equivalence is proved by all three classical routes, and the roadmap reaches the Markov-chain and array representation theorems. The remaining work is to move symmetry-free results into general probability modules.

### Named results

- **The de Finetti–Ryll-Nardzewski equivalence** — for sequences with a.e.-measurable coordinates in a standard Borel space, invariance under increasing subsequences, exchangeability and the existence of a directing measure given which the sequence is i.i.d. are equivalent ([`deFinetti_RyllNardzewski_equivalence`](https://taucetiproject.org/docs/TauCeti/Probability/DeFinetti/Theorem.html#TauCeti.Probability.deFinetti_RyllNardzewski_equivalence)).
- **The Aldous–Hoover representation** — jointly and separately exchangeable arrays with a.e.-measurable entries in a standard Borel space are exactly the laws obtained by coding independent uniforms, with global noise in both cases, vertex and unordered-pair noise in the joint case, and row, column and cell noise in the separate case ([`jointlyExchangeable_iff_exists_map_jointArray_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Arrays/AldousHoover/Joint/Representation.html#TauCeti.Probability.jointlyExchangeable_iff_exists_map_jointArray_eq), [`separatelyExchangeable_iff_exists_map_separateArray_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Arrays/AldousHoover/Separate/Representation.html#TauCeti.Probability.separatelyExchangeable_iff_exists_map_separateArray_eq)).
- **The Diaconis–Freedman theorem** — a process that almost surely returns to its initial state infinitely often is Markov exchangeable exactly when it is a mixture of Markov chains ([`markovExchangeable_iff_mixedMarkovChain`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Recurrence/InitialState.html#TauCeti.Probability.markovExchangeable_iff_mixedMarkovChain)).
- **Finite de Finetti in total variation** — for a positive-length exchangeable `n`-prefix, the `m`-prefix law with `m ≤ n` is within `2 * choose m 2 / n` of the law of sampling with replacement from the random `n`-prefix, using the signed-measure norm convention ([`ExchangeableAt.etvDist_prefixLaw_sampleWithReplacement_le`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.etvDist_prefixLaw_sampleWithReplacement_le)).
- **The Hewitt–Savage zero-one law in ergodic form** — finitely supported coordinate permutations act ergodically on an i.i.d. product law ([`ergodicSMul_infinitePi_const`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/PathSpace/Exchangeable/Ergodic.html#TauCeti.Probability.ergodicSMul_infinitePi_const)).

### Notable definitions and infrastructure

- **The de Finetti barycenter** mixes i.i.d. path laws by integrating over a law of the product parameter. This map gives the affine correspondence with exchangeable path laws ([`deFinettiBarycenter`](https://taucetiproject.org/docs/TauCeti/Probability/Process/PathLaw/Mixture.html#MeasureTheory.Measure.deFinettiBarycenter), [`deFinettiEquiv`](https://taucetiproject.org/docs/TauCeti/Probability/DeFinetti/Correspondence.html#TauCeti.Probability.deFinettiEquiv)).
- **Conditional randomization** realizes conditionally independent variables by measurable functions of the conditioning variable and separate independent uniforms, supplying the coding step in both array representations ([`CondIndepFun.exists_independent_coding`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/ConditionalRandomization.html#ProbabilityTheory.CondIndepFun.exists_independent_coding)).

### Roadmap coverage

All nine layers are done. Layers 0–2 supply sequence laws, symmetry notions, product kernels, tails and shifts. Layers 3–7 cover L² averaging, reverse martingales and Koopman operators, the three routes to the conditional representation, and the public API for directing measures. Layer 8 includes the finite bounds, countable-index extension, affine and ergodic decomposition, Markov exchangeability and both array representations.

## The frontier

- **Recurrent Markov-chain excursions.** Move the theorem that successive excursions from the recurrent initial state are i.i.d. into general recurrence theory, alongside the excursion process and its law ([`conditionallyIIDWith_excursionProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Recurrence/Excursion.html#TauCeti.Probability.conditionallyIIDWith_excursionProcess)).
