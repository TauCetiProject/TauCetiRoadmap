<!--tauceti-status:v1 {"roadmap":"CondensationInRandomTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 regularly varying masses, tails, moments and prescribed means; §1.3 local subexponentiality and Kesten's bound","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2965742f76c3ab95e4fd2dadecf5dc38dfde7ad0e75344e2a44cd2494e73e68a","roadmap":"CondensationInRandomTrees","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: CondensationInRandomTrees

This file documents the status of the CondensationInRandomTrees roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.1 is complete: the law of an independent word conditioned on its sum, with its atom, convolution and prefix formulas. That is all of the roadmap's own mathematics so far. Layer 1 is partial, because §1.2 (from masses to tails) and §1.3 (local subexponentiality and Kesten's bound) have not begun, and Layers 2–7 are untouched.

### Named results

- **The conditional atom formula**: under the law of n independent letters conditioned on their sum being k, a word of sum k has mass equal to the product of its letter masses divided by the atom of the sum at k. Every other word has mass zero. ([`sumCond_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_real_singleton))
- **The prefix formula**: given that the word sums to k, an initial segment of length r and sum j ≤ k has probability equal to the product of its letter masses, times the atom of the remaining n − r letters at k − j, divided by the atom at k. When j > k the probability is zero. This is the exact identity that the deletion of the maximum and the cyclic-word arguments start from. ([`sumCond_real_take`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_real_take))
- **The convolution identity for sum atoms**: the atom of a sum of n + r letters at k is the sum over j ≤ k of the product of the n-letter atom at j and the r-letter atom at k − j. ([`sumMass_add`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumMass_add))
- **Exchangeability of the conditioned word**: conditioning on the sum keeps the law invariant under every permutation of coordinates. Because of this, the later deletion of the maximum can place the removed letter uniformly. ([`sumCond_map_piCongrLeft`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_map_piCongrLeft))

### Notable definitions and infrastructure

- **The conditioned word law** [`sumCond`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond) and its normalising atom [`sumMass`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumMass). Every estimate in Layers 2 and 5 is stated about these two objects. The law is a probability measure when the atom is positive and the zero measure exactly when the atom vanishes, which matches the roadmap's convention for null conditioning.
- **Regular variation of real functions**, available as a supplier for §1.2. The tree index has the uniform convergence theorem ([`IsRegularlyVarying.tendstoUniformlyOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Basic.html#TauCeti.IsRegularlyVarying.tendstoUniformlyOn)) and Potter's bounds ([`IsRegularlyVarying.potter_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Potter.html#TauCeti.IsRegularlyVarying.potter_bound)) for measurable regularly varying functions. These are the two tools §1.2 cites from Bingham–Goldie–Teugels. What is missing is the transfer to masses on ℕ, including the perturbations coming from floors.

### Roadmap coverage

Layer 1 is partial. §1.1 is done: the atom formula, the probability-or-zero dichotomy, permutation invariance, the convolution identity and the prefix formula are all proved. For §1.2 the tree index has nothing: no `MassRV` hypothesis, no tail asymptotic, no moment dichotomy and no realisation of a prescribed mean. For §1.3 it has no long-tailed or locally subexponential mass predicate and no Kesten bound. Layers 2–7 are untouched, and none of their defining objects are in the index. That means no linear-excess local estimate, no residual word, no allocation weights, no compact space of extended plane trees, no largest or second-largest degree of a plane tree, and no degree-count conditioning. Some of what the later layers rely on is supplied by other roadmaps: the i.i.d. sum law, simply generated laws, and tilted offspring laws with their means are in the index.

## The frontier

- **Regularly varying masses (§1.2)**: define `MassRV` and prove the following: eventual positivity, the uniform local ratio and the discrete Potter bounds, the tail asymptotic P(ξ > k) ∼ k pₖ/θ, the moment dichotomy, and the construction of a law with any prescribed mean up to one. The real-variable uniform convergence theorem and Potter's bounds are already available, so the remaining work is the passage to masses on ℕ.
- **Local subexponentiality and Kesten's bound (§1.3)**: the long-tailed and subexponential mass predicates, the middle-of-the-convolution criterion, the asymptotic qᵣ(k) ∼ r pₖ, and the bound uniform in r. These need §1.2 only for the claim that `MassRV` implies subexponentiality. The convolution identity they split is now proved.
- **The residual word (§2.2)**: the swap-and-drop map and the exact identity for the residual mass on the event of a unique maximum. This rests only on §1.1, which is now complete, so it can proceed alongside §§1.2–1.3.
- **The linear-excess local estimate (§2.1)**: the uniform estimate qₙ(s) ∼ n p_{⌊s−nm⌋} under the DDS comparison hypotheses. This is the first genuinely probabilistic estimate of the roadmap, and it depends on §§1.2–1.3.
