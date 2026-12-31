<!--tauceti-status:v1 {"roadmap":"Exchangeability","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"778c68c43316cb08437ea5f96d30284c70140a43fbc83c1fb228589e1fd2b25a","roadmap":"Exchangeability","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: Exchangeability

This file documents the status of the Exchangeability roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The de Finetti–Ryll-Nardzewski summit is reached by all three classical routes, and Layer 8 has every representation theorem it names, through Aldous–Hoover for jointly exchangeable arrays. What remains is the README's parallel ongoing goal of moving general infrastructure out of the exchangeability namespace, which is well advanced.

### Named results

- **The Aldous–Hoover theorem for jointly exchangeable arrays** — an array with a.e.-measurable entries in a standard Borel space is jointly exchangeable exactly when its law is that of a measurable coding `F(U, U_i, U_j, U_{ij})` of independent uniform global, vertex and edge noise, with one edge variable per unordered pair ([`jointlyExchangeable_iff_exists_map_jointArray_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Arrays/AldousHoover/Joint/Representation.html#TauCeti.Probability.jointlyExchangeable_iff_exists_map_jointArray_eq)). The [separately exchangeable analogue](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Arrays/AldousHoover/Separate/Representation.html#TauCeti.Probability.separatelyExchangeable_iff_exists_map_separateArray_eq), with row, column and cell noise, is proved too.

- **The Diaconis–Freedman theorem** — a process that almost surely returns to its initial state infinitely often is Markov exchangeable if and only if it is a mixture of Markov chains ([`markovExchangeable_iff_mixedMarkovChain`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Recurrence/InitialState.html#TauCeti.Probability.markovExchangeable_iff_mixedMarkovChain)). Behind it sits the classical fact that [the excursions of a recurrent Markov chain are i.i.d.](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/Recurrence/Excursion.html#TauCeti.Probability.conditionallyIIDWith_excursionProcess)

- **The de Finetti–Ryll-Nardzewski equivalence** — for a process with a.e.-measurable coordinates in a standard Borel space, contractability is equivalent to exchangeability and to conditional i.i.d.-ness. The two-way forms, such as [contractable iff conditionally i.i.d.](https://taucetiproject.org/docs/TauCeti/Probability/DeFinetti/Theorem.html#TauCeti.Probability.contractable_iff_conditionallyIID), hold under any finite measure ([`deFinetti_RyllNardzewski_equivalence`](https://taucetiproject.org/docs/TauCeti/Probability/DeFinetti/Theorem.html#TauCeti.Probability.deFinetti_RyllNardzewski_equivalence)).

- **The finite de Finetti theorem, total-variation form** — if the `n`-prefix is exchangeable, its `m`-marginal is within `2 * choose m 2 / n` of the with-replacement sample, in Mathlib's signed-measure-norm total variation, the convention the README asked any such corollary to name ([`ExchangeableAt.etvDist_prefixLaw_sampleWithReplacement_le`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.etvDist_prefixLaw_sampleWithReplacement_le)).

- **The Hewitt–Savage zero-one law in ergodic form** — finitely supported permutations of time act ergodically on an i.i.d. product law ([`ergodicSMul_infinitePi_const`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/PathSpace/Exchangeable/Ergodic.html#TauCeti.Probability.ergodicSMul_infinitePi_const)).

### Notable definitions and infrastructure

- **Conditional independence as a functional representation** realizes conditionally independent variables as measurable codings of the conditioning variable and separate uniform noises. It mentions no exchangeability, and both Aldous–Hoover proofs turn on it ([`CondIndepFun.exists_independent_coding`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/ConditionalRandomization.html#ProbabilityTheory.CondIndepFun.exists_independent_coding)).

- **The de Finetti barycenter** is the path law `∫ P^{⊗ℕ} dπ(P)` of a mixing law, in a general path-law module. Through [the de Finetti correspondence](https://taucetiproject.org/docs/TauCeti/Probability/DeFinetti/Correspondence.html#TauCeti.Probability.deFinettiEquiv), mixing laws correspond bijectively and affinely to exchangeable path laws, which makes the extreme-point and ergodic characterizations of product laws statable ([`deFinettiBarycenter`](https://taucetiproject.org/docs/TauCeti/Probability/Process/PathLaw/Mixture.html#MeasureTheory.Measure.deFinettiBarycenter)).

- **Block averages in a general process module.** A [block average](https://taucetiproject.org/docs/TauCeti/Probability/Process/BlockAverage/Basic.html#TauCeti.Probability.blockAverage) is the empirical mean over any finite selection of coordinates, and every route to de Finetti is phrased through it. Its L² theory is now sharp: for a contractable square-integrable sequence, [two disjoint block averages are at squared L² distance exactly](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/L2/BlockAverages.html#TauCeti.Probability.Contractable.integral_sq_blockAverage_sub_of_disjoint) `(v - c)/n + (v - c)/m`, and overlapping injective blocks are at most that far apart.

### Roadmap coverage

All nine layers are done. Layers 0–7 cover the finite-marginal and product-kernel foundations, tails and shifts, the L², reverse-martingale and Koopman routes, directing measures and the public sequence API. Layer 2 also compares the σ-algebras: [every shift-invariant event is exchangeable](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/PathSpace/Exchangeable/Sigma.html#TauCeti.Probability.invariants_shift_le_exchangeableSigma), strictly so for `Bool`-valued paths, and for a contractable law the three σ-algebras agree up to null sets. Every Layer 3 milestone now exists under the README's own name, including the two-window identity for disjoint blocks. Layer 8 has every item it names: the finite de Finetti bounds with the total-variation corollary, de Finetti for other countable index types, the affine and ergodic decomposition of exchangeable laws, Markov exchangeability through Diaconis–Freedman, and Aldous–Hoover in both its separate and joint forms.

## The frontier

- **Moving general infrastructure to general homes.** This is the README's parallel ongoing goal. Path laws, joint path laws, tails, block averages, i.i.d. and Markov-chain mixtures, product kernels and conditional randomization already live in general process, kernel and measure-theory modules. Some symmetry-free material is still in the exchangeability directory, such as the theorem that the excursions of a recurrent Markov chain are i.i.d. The supplied material does not establish how much of the rest should move.
