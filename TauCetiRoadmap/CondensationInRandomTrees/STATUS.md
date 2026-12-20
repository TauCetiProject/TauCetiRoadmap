<!--tauceti-status:v1 {"roadmap":"CondensationInRandomTrees","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 convolution identity and prefix formula; §1.2 regularly varying masses and tails; §1.3 local subexponentiality and Kesten's bound","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2965742f76c3ab95e4fd2dadecf5dc38dfde7ad0e75344e2a44cd2494e73e68a","roadmap":"CondensationInRandomTrees","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: CondensationInRandomTrees

This file documents the status of the CondensationInRandomTrees roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 exists so far: the law of an independent word conditioned on its sum, and the formula for its atoms. Layer 1 is partial. Layers 2 through 7 have not begun. That covers the local large deviation, deletion of the maximum, allocations, the local limit with an infinite outdegree, complete condensation, degree-count conditioning and the Cauchy boundary.

### Named results

- **The conditional atom formula**: under the law of n independent letters conditioned on their sum being k, a word of sum k has mass equal to the product of its letter masses divided by the atom of the sum at k, and every other word has mass zero. ([`sumCond_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_real_singleton))
- **Exchangeability of the conditioned word**: conditioning on the sum keeps the law invariant under every permutation of the coordinates. This is what lets the later deletion of the maximum place the removed letter uniformly. ([`sumCond_map_piCongrLeft`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_map_piCongrLeft))

### Notable definitions and infrastructure

- **The conditioned word law** [`sumCond`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond) and its normalising atom [`sumMass`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumMass). These are the objects that every estimate in Layers 2 and 5 is stated about. The law is a probability measure when the atom is positive and the zero measure exactly when the atom vanishes, which matches the roadmap's convention for null conditioning.
- **Point masses of conditional measures**, both on a single space with measurable singletons ([`cond_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/ConditionalProbability.html#ProbabilityTheory.cond_real_singleton)) and on finite products of σ-finite measures ([`cond_pi_real_singleton`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Pi/Cond.html#ProbabilityTheory.cond_pi_real_singleton)). These general lemmas reduce the word-level formula to arithmetic.

### Roadmap coverage

Layer 1 is partial. In §1.1, the conditional atom formula, permutation invariance and the probability-or-zero dichotomy are done. Two §1.1 identities are not yet established: the convolution identity for the sum atoms, and the prefix formula for the conditional probability of an initial segment. The index has nothing for §1.2 (the regularly varying mass hypothesis, tail asymptotics and the realisation of a prescribed mean) or for §1.3 (local subexponentiality and Kesten's bound). Layers 2–7 are untouched. The tree index holds none of their defining objects: no deletion map for the maximum or residual weight, no tree weights with tilt domain and capacity, no extended trees allowing infinite outdegree, no largest and second-largest degree of a plane tree, and no degree-count conditioning. The supplier side is partly in place: the index has the i.i.d. sum law with its convolution-power description, and simply generated laws on plane trees.

## The frontier

- **The rest of §1.1**: prove the convolution identity for the sum atoms and the prefix formula for the conditioned word, including the zero case when the prefix sum exceeds k. Both are finite computations on top of the atom formula already proved.
- **Regularly varying masses (§1.2)**: define the mass hypothesis with a measurable slowly varying correction. Then prove the tail asymptotic, the moment dichotomy and the construction of a law with any prescribed mean up to one. The index has a slowly-varying predicate in an unrelated analysis module, but nothing yet for masses on ℕ.
- **Local subexponentiality and Kesten's bound (§1.3)**: these depend on §1.2, and Layer 2's local large deviation needs them.
- **The residual word (§2.2)**: the swap-and-drop map and the exact identity for the residual mass on the event of a unique maximum. This needs only §1.1, so it can proceed alongside §1.2. The total-variation criterion of §2.3 then needs §1.2 as well, and the total-variation lemmas it relies on are already in the index.
