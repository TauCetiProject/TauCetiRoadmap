<!--tauceti-status:v1 {"roadmap":"GaussianFieldsSupremaAndExcursions","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Hölder criterion and the spectral criterion of 2.3","state":"partial"},{"id":"Layer 3","remaining":"the median form of Borell–TIS in 3.2","state":"partial"},{"id":"Layer 4","remaining":"the growth lemma (4.2) and Fernique's theorem on compact abelian groups (4.3)","state":"partial"},{"id":"Layer 5","remaining":"Rice's formula (5.2), the fixed-level Kac–Rice metatheorem and the Gaussian Kac–Rice formula (5.4)","state":"partial"},{"id":"Layer 6","remaining":"the mean number of 1-D components, regularity of excursion sets and the mean Morse count on a box (6.3–6.4)","state":"partial"}],"readme_sha":"9810dee9064eae2d1b92be65fff62e0fdb7b6af884d63138f704acf43af802c5","roadmap":"GaussianFieldsSupremaAndExcursions","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: GaussianFieldsSupremaAndExcursions

This file documents the status of the GaussianFieldsSupremaAndExcursions roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done and the supremum layers nearly so: Layer 2 lacks only the Hölder and spectral criteria, Layer 3 only the median form of Borell–TIS. Layers 4–6 each have their opening theorems. Not yet begun: the growth lemma and Fernique's theorem, Rice's formula, the Gaussian Kac–Rice formula, and the mean Morse count.

### Named results

- **Dudley's entropy bound**: for a centred Gaussian field, the expected maximum over any finite set is at most a universal multiple of `∫_0^{diam T/2} H(ε)^{1/2} dε`, and the expected modulus over pairs at canonical distance at most `δ` is at most a multiple of `∫_0^δ H^{1/2}` ([`dudley_entropy_bound`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Dudley.html#TauCeti.dudley_entropy_bound)).
- **Continuity from finite entropy**: a Gaussian field with finite entropy integral up to half the diameter has a modification whose paths are bounded and uniformly continuous for the canonical pseudometric. The field need not be centred ([`exists_continuous_modification_of_entropyIntegral`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Continuity.html#ProbabilityTheory.IsGaussianProcess.exists_continuous_modification_of_entropyIntegral)). Its corollary [the logarithmic modulus criterion](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Continuity.html#ProbabilityTheory.IsGaussianProcess.exists_continuous_modification_of_logModulus) is stated for a bounded `T` in a finite-dimensional normed space.
- **The Borell–TIS inequality for continuous fields**: on a separable space, a centred Gaussian field with paths almost surely bounded above has an integrable supremum and bounded variances, and the supremum exceeds its mean by `u` with probability at most `exp(−u²/(2σ²))` ([`borell_tis_of_continuous`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/BorellTIS.html#ProbabilityTheory.IsGaussianProcess.borell_tis_of_continuous)).
- **The Kac–Rice upper bound**: if the weighted law of `F t` has a kernel `q t` with `v ↦ ∫_T q t v dt` continuous at `u`, the mean marked number of solutions of `F t = u` is at most `∫_T q t u dt`, and no majorant is needed ([`lintegral_encard_levelSet_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Excursion/KacRice/UpperBound.html#TauCeti.lintegral_encard_levelSet_le)).
- **The expected determinant of a Gaussian matrix**: `E det(Δ − xI) = (−1)ⁿ Hₙ(x)` when the centred Gaussian entries have covariance `ℰ − δδ` ([`integral_det_sub_smul_one`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/GaussianDeterminant.html#ProbabilityTheory.IsGaussianProcess.integral_det_sub_smul_one)).

### Notable definitions and infrastructure

- **Covering numbers and the entropy integral**: the [canonical covering number](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.canonicalCoveringNumber) and the [entropy integral](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.entropyIntegral). Dudley's and Sudakov's bounds and the continuity theorem are stated in terms of them.
- **Dudley for sub-Gaussian increments**: [the countable-pairs modulus bound](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Dudley.html#TauCeti.lintegral_iSup_enorm_sub_le_entropyIntegral_of_hasSubgaussianMGF) holds for any process whose increments are sub-Gaussian for the canonical distance. It drives continuity, and can drive the moduli estimates of 5.4.
- **Local Gaussian regression**: near a point where its value has nonsingular covariance, a smooth Gaussian field is [an independent Gaussian vector plus a field](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/LocalRegression.html#ProbabilityTheory.IsGaussianProcess.exists_isOpen_indepFun_apply_sub). This is the conditioning step of the Gaussian Kac–Rice formula.

### Roadmap coverage

Layer 1 is done.

Layer 2 is partial. Dudley's bound (2.1), continuity from finite entropy (2.2) and the logarithmic criterion are done. The tree index has neither the Hölder nor the spectral criterion of 2.3.

Layer 3 is partial: 3.1 and 3.3 are done, and 3.2 is done except for the median form `P(‖f‖ > m + σ_T r) ≤ 1 − Φ(r)`.

Layer 4 is partial. [Sudakov's minoration in covering form](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/SudakovMinoration.html#ProbabilityTheory.IsGaussianProcess.sudakov_minoration_coveringNumber) is done, and the growth lemma and Fernique's theorem are absent.

Layer 5 is partial. Done so far:

- upcrossings and Bulinskaya's lemma (5.1);
- Kac's counting formula and the Kac–Rice upper bound;
- an equality form [at an independent random level](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Excursion/KacRice/IndependentLevel.html#TauCeti.lintegral_encard_levelSet_eq_of_indepFun).

Absent are Rice's formula (5.2), the metatheorem's equality at a fixed level and the Gaussian form (5.4).

Layer 6 is partial: 6.1 and the deterministic component count of 6.2 are done. The mean number of components, the regularity of excursion sets and the Morse count with its means (6.3–6.4) are absent.

## The frontier

- **Rice's formula**: the dyadic grid count for a stationary Gaussian process on `ℝ`. With Bulinskaya's lemma and the component count already proved, it gives the mean number of components in 6.2.
- **The Gaussian Kac–Rice formula (5.4)**: the regression step is in place, and so are Borell–TIS, Dudley's modulus bound and the logarithmic entropy estimate, which give the moduli-of-continuity condition. What remains is the Bulinskaya-type regularity on `∂T` and `∂B`, the nondegeneracy of `det Df` at solutions, and the dyadic lower bound. The mean Morse count of 6.4 waits on this.
- **The Hölder and spectral criteria**: these need the Kolmogorov–Chentsov theorem on metric parameter spaces (StochasticCalculus §1.1). A search of the tree index finds only one-dimensional forms of that theorem. The spectral criterion then reduces to the Hölder one with `α = ε/2`.
- **The median form of Borell–TIS**: the README routes it through the concentration of Gaussian maxima about a median from GaussianIsoperimetryAndClusters §8.5.
- **The growth lemma and Fernique's theorem**: continuity from finite entropy is now proved, so the growth lemma (4.2) is the remaining prerequisite for Fernique's theorem (4.3).
