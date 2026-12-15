<!--tauceti-status:v1 {"roadmap":"GaussianFieldsSupremaAndExcursions","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Dudley's entropy bound, continuity from finite entropy, and the Hölder, logarithmic and spectral criteria","state":"untouched"},{"id":"Layer 3","remaining":"Borell–TIS for Gaussian vectors, countable index sets and continuous fields; exponential square integrability","state":"untouched"},{"id":"Layer 4","remaining":"Sudakov's minoration in covering form, the growth lemma, Fernique's theorem for stationary fields","state":"untouched"},{"id":"Layer 5","remaining":"Bulinskaya's lemma, Rice's formula, Kac's counting formula, the Kac–Rice metatheorem and its Gaussian form","state":"untouched"},{"id":"Layer 6","remaining":"the expected Gaussian determinant, one-dimensional excursion components, the mean Morse count on a box","state":"untouched"}],"readme_sha":"9810dee9064eae2d1b92be65fff62e0fdb7b6af884d63138f704acf43af802c5","roadmap":"GaussianFieldsSupremaAndExcursions","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: GaussianFieldsSupremaAndExcursions

This file documents the status of the GaussianFieldsSupremaAndExcursions roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the canonical pseudometric, covering numbers, metric entropy and the entropy integral are defined and have the properties the roadmap asks for. Layers 2–6 have not begun, so none of Dudley's bound, Borell–TIS, Fernique's theorem, Kac–Rice or the mean Morse count has landed yet.

### Named results

- **The canonical pseudometric** — for a second-order field, `d(s, t) = (E(f s − f t)²)^{1/2}` is [the `L²(P)` distance between `f s` and `f t`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/CanonicalDist.html#TauCeti.IsSecondOrderField.canonicalDist_eq_dist), so it obeys the [triangle inequality](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/CanonicalDist.html#TauCeti.IsSecondOrderField.canonicalDist_triangle), and when the means are equal [`d² = C(s, s) + C(t, t) − 2C(s, t)`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/CanonicalDist.html#TauCeti.IsSecondOrderField.canonicalDist_sq_of_integral_eq).
- **Finite entropy bounds the index set** — for a second-order field, a finite entropy integral up to half the diameter [forces a finite diameter](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.IsSecondOrderField.canonicalDiam_lt_top_of_entropyIntegral_lt_top) and finite covering numbers at every positive radius. This is the total boundedness that the continuity theorem of Layer 2 starts from.
- **Covering numbers in Mathlib's terms** — at nonnegative radii the canonical covering number [is Mathlib's `Metric.coveringNumber`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.IsSecondOrderField.canonicalCoveringNumber_eq_coveringNumber) for the canonical pseudometric, so Mathlib's packing comparisons apply to it. Dudley's bound needs exactly that comparison.

### Notable definitions and infrastructure

- **The canonical pseudometric space** — [`canonicalPseudoMetricSpace`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/CanonicalDist.html#TauCeti.IsSecondOrderField.canonicalPseudoMetricSpace) turns the index set of a second-order field into a pseudometric space, so Mathlib's metric machinery (covering, packing, total boundedness) applies to it.
- **Covering numbers and entropy** — [`canonicalCoveringNumber`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.canonicalCoveringNumber) takes values in `ℕ∞`, and [`sqrtEntropy`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.sqrtEntropy) is `⊤` exactly where the covering number is. This follows the roadmap's convention that `toNat` is never applied to `⊤`.
- **The entropy integral** — [`entropyIntegral`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.entropyIntegral) is a lower Lebesgue integral in `ℝ≥0∞`, together with the [canonical diameter](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MetricEntropy.html#TauCeti.canonicalDiam). It is the quantity every Layer 2 bound is stated in.

### Roadmap coverage

Layer 1 is done. Every property in the roadmap's two Layer 1 conjunctions is proved, as a separate lemma rather than the single bundled statement, along with the bridge to Mathlib's covering numbers and the value `⊤` at negative radii. The packing sandwich `D(2ε) ≤ N(ε) ≤ D(ε)` is reached through that bridge; the supplied material does not show it stated as a lemma of its own. The stationary form `d² = 2(C(0) − C(s − t))` is assigned to SecondOrderRandomFields and is not proved here. Layers 2 (Dudley and continuity), 3 (Borell–TIS), 4 (Sudakov, the growth lemma, Fernique), 5 (Bulinskaya, Rice, Kac–Rice) and 6 (Hermite determinants and the Morse count) are untouched.

## The frontier

- **Dudley's entropy bound** — bound the expected maximum over finite subsets, and the expected modulus of continuity, by the entropy integral. The only prerequisite outside this roadmap is the chaining inequality for sub-Gaussian processes from MathematicalStatisticsAsymptotic §3.3. The Gaussian increments are sub-Gaussian with parameter `d²`, via Mathlib's `mgf_gaussianReal`.
- **Borell–TIS for Gaussian vectors** — the finite-dimensional tail bound `exp(−u²/(2 max S_ii))`. It does not depend on Layer 2 but needs the Herbst argument of RandomMatrices §2.2.
- **Continuity from finite entropy** — a bounded, uniformly `d`-continuous modification. This follows from Dudley's bound together with the finite-diameter and finite-covering results already proved, plus the splitting off of the mean via [the variance-plus-mean decomposition of `d²`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/CanonicalDist.html#TauCeti.IsSecondOrderField.canonicalDist_sq_eq_variance_add).
- **The expected determinant of a Gaussian matrix** — the Hermite-polynomial identity of Layer 6.1 is a statement about random matrices alone, and looks startable before Layers 2–5.
