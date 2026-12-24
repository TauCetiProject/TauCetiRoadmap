<!--tauceti-status:v1 {"roadmap":"HopfieldModelThermodynamics","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"hopfieldLaw, normalised gaussBinaryLaw, visibleField/visibleKernel, the hidden-side decomposition and the hidden marginal as convolution","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b47a5c34fe0999c585b877f47f6ce8fc7a9c8c52e49547cfb51a0b730d5b81c4","roadmap":"HopfieldModelThermodynamics","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HopfieldModelThermodynamics

This file documents the status of the HopfieldModelThermodynamics roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has started. The Gaussian–binary machine is defined, and the unnormalised Hubbard–Stratonovich identity is proved: the total weight, and the factorisation of the joint measure into visible weights followed by a hidden Gaussian kernel. The normalised statement, with the Hopfield law and the visible kernel, is still to come. The free energy, the large deviations of the overlaps and the Glauber dynamics (Layers 2–4) have not begun.

### Named results

- **The Hubbard–Stratonovich partition identity**: integrating the Gaussian–binary density over the binary visible and real hidden layers gives `(2π)^{P/2}` times the Hopfield partition function ([`integral_gaussBinaryWeight`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/GaussianBinary.html#TauCeti.Hopfield.integral_gaussBinaryWeight)).
- **The unnormalised Hubbard–Stratonovich decomposition**: the joint measure equals the visible Hopfield weights, times the free Gaussian mass, followed by independent unit-variance Gaussians centred at the hidden means ([`withDensity_gaussBinaryWeight`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/GaussianBinary.html#TauCeti.Hopfield.withDensity_gaussBinaryWeight)). This is the first clause of milestone 1.1 before normalisation.
- **Completing the square for the Gaussian on `ℝ^P`**: tilting the standard Gaussian density by `exp⟪a, z⟫` shifts its mean to `a` and multiplies its mass by `exp(‖a‖²/2)` ([`exp_neg_sum_sq_div_two_add_sum_mul_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Pi.html#TauCeti.Probability.exp_neg_sum_sq_div_two_add_sum_mul_eq)). This general lemma drives both results above.

### Notable definitions and infrastructure

- **The overlap and the partition function** ([`overlap`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/Basic.html#TauCeti.Hopfield.overlap), [`hopfieldPartition`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/Basic.html#TauCeti.Hopfield.hopfieldPartition)): the order parameter and normaliser that every later layer is stated in. The partition function includes the self-couplings, as the README's conventions require.
- **The Gaussian–binary machine and its hidden kernel** ([`gaussBinaryWeight`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/GaussianBinary.html#TauCeti.Hopfield.gaussBinaryWeight), [`hiddenKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/GaussianBinary.html#TauCeti.Hopfield.hiddenKernel)): the hidden kernel is a Markov kernel. The hidden means are identified as `√(βN)` times the overlaps ([`hiddenMean_eq_sqrt_mul_overlap`](https://taucetiproject.org/docs/TauCeti/Probability/Hopfield/GaussianBinary.html#TauCeti.Hopfield.hiddenMean_eq_sqrt_mul_overlap)), which links the machine to the overlap statistics of Layers 2–3.

### Roadmap coverage

Layer 1 is partial. The total-weight clause of `gaussBinaryLaw_hubbardStratonovich` is proved, and so is the first decomposition in unnormalised form. A search of the tree index finds no `hopfieldLaw`, `gaussBinaryLaw`, `visibleField` or `visibleKernel` in the Hopfield namespace. So the normalised statement, the decomposition read from the hidden side and the hidden marginal as a convolution are open, as are the Mattis-gauge examples. Layers 2, 3 and 4 are untouched. The index has no `columnFreq`, `pressureFunctional`, `overlapCumulant`, `overlapRate`, `hasLDP_overlap`, slow-mixing bound for the Hopfield law or real-coupling fast-mixing theorem. The general tools they rely on are present, including large-deviation principles, the contraction principle, the Curie–Weiss slow-mixing bound and path-coupling mixing bounds.

## The frontier

- **Finish the Hubbard–Stratonovich theorem (1.1)**: define `hopfieldLaw` through the Gibbs law and Hebbian energy. Then normalise the joint weight into `gaussBinaryLaw` and turn `withDensity_gaussBinaryWeight` into `gaussBinaryLaw = hopfieldLaw ⊗ₘ hiddenKernel`, using the energy identity of the Conventions.
- **The hidden-side decomposition**: define `visibleField` and `visibleKernel`, prove the joint law is its hidden marginal followed by the `tanh` visible kernel, and write the hidden marginal as `hiddenMean X + G`.
- **The free-energy sandwich (2.1)**: column-type frequencies, `pressureFunctional`, and the bounds of `(1/N) log Z_N` from below by `sup Φ` and from above by `max Φ + P log(N+1)/N`. This needs only `overlap` and `hopfieldPartition`, both now present, so it does not have to wait for the rest of 1.1.
- **The Curie–Weiss bound and Mattis states (2.2)**: these follow 2.1 through the concavity and Jensen route, using the Curie–Weiss pressure and spontaneous magnetisation.
- **Fast mixing under a Dobrushin-type condition (4.2)**: this is independent of Layers 1–3 and could be started now from the path-coupling mixing bound already in the tree.
