<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rest of 1.1 (TV bound, rational sup, invariance, jump bound); bounded Lipschitz distance (1.2); conditional convergence in law (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"cb275d908d9cd05067f609e53bf0ba4e0f6da87a822376f310569bd7aabd1332","roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: MathematicalStatisticsHigherOrderAndResampling

This file documents the status of the MathematicalStatisticsHigherOrderAndResampling roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started in Layer 1, and Pólya's theorem is proved. The rest of Layer 1 (the bounded Lipschitz distance, random laws and conditional convergence) is open, and nothing has landed for Layers 2–9: smoothing and Berry–Esseen, lattice laws and Cramér's condition, Edgeworth and saddlepoint expansions, the bootstrap and its relatives, second-order accuracy, and Čencov's theorem.

### Named results

- **Pólya's theorem**: if the limiting law on ℝ has a continuous distribution function, then weak convergence of probability measures along a countably generated filter is equivalent to convergence in the Kolmogorov distance, that is, uniform convergence of distribution functions ([`tendsto_kolmogorovDist_iff_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#MeasureTheory.ProbabilityMeasure.tendsto_kolmogorovDist_iff_tendsto)). The direction from Kolmogorov convergence to weak convergence holds for every limit ([`tendsto_of_tendsto_kolmogorovDist`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#MeasureTheory.ProbabilityMeasure.tendsto_of_tendsto_kolmogorovDist)).
- **Kolmogorov distance and pointwise convergence**: against a limit with continuous distribution function, convergence in the Kolmogorov distance is the same as pointwise convergence of distribution functions ([`tendsto_kolmogorovDist_iff_forall_tendsto_cdf`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#ProbabilityTheory.tendsto_kolmogorovDist_iff_forall_tendsto_cdf)).

### Notable definitions and infrastructure

- **The finite-grid lemma**: for a law with continuous distribution function and any ε > 0, there are finitely many points such that agreement of distribution functions to within δ on those points gives a Kolmogorov distance of at most δ + ε ([`exists_finset_kolmogorovDist_le_add`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#ProbabilityTheory.exists_finset_kolmogorovDist_le_add)). It is the key step of van der Vaart's proof of Pólya's theorem, and it is stated as a separate result so that it can be used on its own.

### Roadmap coverage

Layer 1 is partial. In 1.1, Pólya's theorem is done, but the evidence shows nothing yet for the bound by total variation, the reduction to rational points with the measurability it gives, invariance under increasing homeomorphisms, or the jump bound. The Kolmogorov distance itself belongs to ArithmeticStatisticsPartVIII, so this roadmap builds on it rather than defining it. Sections 1.2 (the bounded Lipschitz distance and its uniform modulus) and 1.3 (random laws, the two modes of conditional convergence, and their Kolmogorov form) are untouched. Layers 2–9 are untouched.

## The frontier

- **The rest of 1.1**: the bound by half the total variation distance, the supremum over rational points, affine and monotone invariance, and the jump bound. The README gives a short proof for each, from Mathlib's `cdf` and Tau Ceti's left-limit lemma.
- **The bounded Lipschitz distance (1.2)**: its definition, its metric properties, and the uniform modulus on ℝ that turns small Kolmogorov distance into small bounded Lipschitz distance. Metrization of weak convergence is already supplied by Tau Ceti and does not need to be proved here.
- **Kolmogorov form of conditional convergence (1.3)**: define convergence in law in outer probability and outer almost surely, then prove that they agree with their Kolmogorov versions. This needs Pólya's theorem, which is now available, and the modulus from 1.2.
- **Esseen's smoothing inequality and Berry–Esseen (Layer 2)**: the Pólya density and Fourier–Stieltjes transforms come first, then the smoothing inequality from which every quantitative bound in Layers 2 and 4 follows.
- **Čencov's theorem (Layer 9)**: it is independent of Layers 1–8, being finite-dimensional linear algebra on the probability simplices, so it can start at any time.
