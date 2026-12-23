<!--tauceti-status:v1 {"roadmap":"EntropySpeedAndLiouvillePropertyOfRandomWalks","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"markovChainLaw_mulWalk: path law of the right-multiplicative walk as ordered products of i.i.d. steps, time-n law μ^{*n}","state":"untouched"},{"id":"Layer 2","remaining":"Avez's spectral-radius lower bound (2.2) and the tail-entropy identity with tail triviality iff h = 0 (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"abb218c53c3e4333168c1c01f6aea3849acf6ad4a55330749390f09b3bdd5568","roadmap":"EntropySpeedAndLiouvillePropertyOfRandomWalks","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: EntropySpeedAndLiouvillePropertyOfRandomWalks

This file documents the status of the EntropySpeedAndLiouvillePropertyOfRandomWalks roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Avez entropy exists as a limit, so §2.1 is done. Everything else in the roadmap is still open: the walk's path law (§1.1), the rest of Layer 2, and Layers 3 to 6 (speed, harmonic functions and the path space, the Liouville criteria, free groups).

### Named results

- **Existence of the Avez entropy** — for a probability measure on a countable discrete left-cancellative monoid, `H(μ^{*n})/n` converges to its infimum `h(μ)`. The statement holds with no finiteness hypothesis on `H(μ)` ([tendsto_avezEntropy](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/AvezEntropy.html#MeasureTheory.Measure.tendsto_avezEntropy)).
- **Monotonicity of convolution-power entropy** — convolving on the left with a probability measure never lowers entropy, so `n ↦ H(μ^{*n})` is nondecreasing even when it is infinite ([monotone_countablePartitionEntropy_mconvolutionPower](https://taucetiproject.org/docs/TauCeti/InformationTheory/PartitionEntropy/Convolution.html#MeasureTheory.Measure.monotone_countablePartitionEntropy_mconvolutionPower)).
- **The step-entropy bound** — `h(μ) ≤ H(μ)` ([avezEntropy_le_countablePartitionEntropy](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/AvezEntropy.html#MeasureTheory.Measure.avezEntropy_le_countablePartitionEntropy)), with `h(μ) = ∞` exactly when `H(μ) = ∞` ([avezEntropy_eq_top_iff](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/AvezEntropy.html#MeasureTheory.Measure.avezEntropy_eq_top_iff)).

### Notable definitions and infrastructure

- **The Avez entropy** [avezEntropy](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/AvezEntropy.html#MeasureTheory.Measure.avezEntropy) is defined as the infimum over `n ≥ 1` of `H(μ^{*n})/n`, valued in `[0, ∞]`, on Mathlib-style measures. It is the quantity that §§2.2, 2.3, 3.2, 3.3 and 5.2 all speak about.
- **Fekete's lemma in `[0, ∞]`** [tendsto_div_ennreal_of_subadditive_of_le](https://taucetiproject.org/docs/TauCeti/Analysis/Subadditive.html#TauCeti.tendsto_div_ennreal_of_subadditive_of_le) allows an infinite first term. This is what removes the case split on `H(μ) < ∞`, and the same lemma will serve for the speed and the growth exponent.
- **The multiplicative walk kernel** [multiplicativeWalk](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RandomWalk.html#MeasureTheory.Measure.multiplicativeWalk) (the move from `a` to `a * b` with `b ∼ μ`) is already in Tau Ceti, as is the Kesten even-time limit [tendsto_returnProb_two_mul_rpow](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/SpectralRadius.html#TauCeti.tendsto_returnProb_two_mul_rpow). The first is the step kernel §1.1 needs and the second is the input §2.2 needs.

### Roadmap coverage

Layer 2 is partial. §2.1 is done: subadditivity, monotonicity, the limit and `h ≤ H(μ)` are all in the tree. Avez's lower bound (§2.2) and the tail identity with its zero-entropy criterion (§2.3) are absent. Layer 1 is untouched. The step kernel exists, but no theorem identifies the walk's path law with the product of independent steps, or its time-`n` law with `μ^{*n}` (§1.1, credited but still unproved here). Layers 3, 4, 5 and 6 are untouched. Searches for the speed, the growth exponent, pathwise entropy, harmonic functions of Markov kernels, the Liouville property, the lazy-walk comparisons and the free-group walk found nothing realising them.

## The frontier

- **Avez's lower bound (§2.2)** — prove `h(μ) ≥ 2 log (1/ρ)` for symmetric `μ`. The Kesten even-time limit is available. What remains is Jensen's inequality for `H(μ^{*n})` against `p_{2n}(1)` and a bridge from the measure `μ^{*n}` to the mass-function convolution powers `convPow`, which is §1.1(c).
- **The walk on path space (§1.1)** — prove that the Markov-chain law of the multiplicative walk is the image of independent steps under ordered products, and that its time-`n` law is the translate of `μ^{*n}`. Almost every later section depends on this.
- **Entropy and the tail (§2.3)** — prove `H(X_k | 𝒯) + k h = H(μ^{*k})` and that the tail is trivial exactly when `h = 0`. This needs §1.1 for the Markov property along the walk.
- **The speed (§3.1)** — prove the convergence of `E ℓ(X_n)/n`. The `[0, ∞]` Fekete lemma now covers the analytic step, and the statement is credited to PaperLib on the space of steps, so the transfer needs §1.1.
- **Harmonic functions and invariant events (§4.1)** — this is independent of the group layers, since it concerns any Markov kernel on a countable space, and it can start in parallel.
