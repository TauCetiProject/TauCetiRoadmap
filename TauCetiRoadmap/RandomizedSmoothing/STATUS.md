<!--tauceti-status:v1 {"roadmap":"RandomizedSmoothing","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Gaussian shift inequality (1.2) and the Lipschitz bounds for the smoothed probit and smoothing (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"e59b91af4e3bb5eb8af363e175e75dd2db9c79fc5bce76468ca1f80ba51047a5","roadmap":"RandomizedSmoothing","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RandomizedSmoothing

This file documents the status of the RandomizedSmoothing roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation exists. Gaussian smoothing and its positivity trichotomy (item 1.1) are proved, so Layer 1 is partial. Nothing has landed yet for the shift inequality or the Lipschitz bounds (1.2–1.3), the certified radius, the Clopper–Pearson bounds, the mean-value bounds for the Gaussian cdf, or Monte Carlo certification.

### Named results

- **The positivity trichotomy** — a Gaussian-smoothed probability function is identically zero, identically one, or strictly between zero and one everywhere, according to whether the original function is zero almost everywhere, one almost everywhere, or neither ([`smooth_trichotomy`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/Basic.html#TauCeti.Probability.RandomizedSmoothing.smooth_trichotomy)).
- **Mutual absolute continuity of Gaussian and Lebesgue measure** — standard Gaussian measure and Lebesgue measure have the same null sets, and an affine change of variables with nonzero scalar part preserves Gaussian null sets ([`stdGaussian_absolutelyContinuous_volume`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/NullSets.html#TauCeti.Probability.stdGaussian_absolutelyContinuous_volume), [`quasiMeasurePreserving_add_smul_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/NullSets.html#TauCeti.Probability.quasiMeasurePreserving_add_smul_stdGaussian)).

### Notable definitions and infrastructure

- **Gaussian smoothing** ([`smooth`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/Basic.html#TauCeti.Probability.RandomizedSmoothing.smooth)) — the average of `f (x + σ z)` over standard Gaussian noise `z`. Its API covers values in the unit interval, monotonicity, translation, complements, dependence only on the almost-everywhere class, and the zero-noise case. Later layers will define class probabilities as smoothings of indicator functions, and these are the facts they will use.

### Roadmap coverage

Layer 1 is partial: item 1.1 is done, while the Gaussian shift inequality (1.2) and its Lipschitz consequences for the probit and for the smoothing (1.3) have not landed. Layers 2 through 5 are untouched. Those are the certified radius and its sharpness, the exact binomial confidence bounds, the mean-value bounds for `Φ`, and Monte Carlo certification. Layers 3 and 4 do not depend on Layer 1 and could start now.

## The frontier

- **The Gaussian shift inequality (1.2)** — among functions with values in `[0, 1]` and a given Gaussian mean, prove that a halfspace indicator loses the most mean under a translation, in both the lower and the upper form. Everything in Layer 2 depends on it. It needs the orthonormal-basis description of `stdGaussian`, which the roadmap takes from Mathlib.
- **Lipschitz bounds (1.3)** — prove that `Φ⁻¹ ∘ smooth σ f` is `σ⁻¹`-Lipschitz and that `smooth σ f` is `(σ√(2π))⁻¹`-Lipschitz with this sharp constant. Both follow from 1.2 together with the Gaussian quantile lemmas, and the trichotomy already supplies the hypothesis that the smoothing lies in `(0, 1)`.
- **Clopper–Pearson bounds (Layer 3)** — define the binomial tail and `cpLower` and prove their coverage, the Beta-quantile form and the all-successes closed form. This layer is independent of the Gaussian work. It relies only on the binomial tail and Beta cdf identities from StandardDistributions.
- **Mean-value bounds for `Φ` (Layer 4)** — prove the elementary two-sided bounds on `Φ b − Φ a` and the grid bounds for `Φ⁻¹` that follow from them. This layer is self-contained.
- **Cohen's certified radius (2.2)** — prove the headline soundness theorem. It waits on 1.2 and on the class-probability definitions of 2.1.
