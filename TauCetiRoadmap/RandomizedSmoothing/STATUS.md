<!--tauceti-status:v1 {"roadmap":"RandomizedSmoothing","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"e59b91af4e3bb5eb8af363e175e75dd2db9c79fc5bce76468ca1f80ba51047a5","roadmap":"RandomizedSmoothing","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: RandomizedSmoothing

This file documents the status of the RandomizedSmoothing roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All five layers have landed: Gaussian smoothing and the shift inequality, Cohen's certified radius with its sharpness, the exact Clopper–Pearson bounds, the mean-value bounds for `Φ`, and the guarantee for Monte Carlo certification. One small qualification: the limits of the procedure (5.3) are stated as bounds on the Clopper–Pearson bound, not on the procedure's output.

### Named results

- **Cohen's certified radius** — if class `A` has probability at least `p_A` under Gaussian noise of scale `σ`, and every other class has probability at most `p_B`, then the smoothed classifier predicts `A` on the open ball of radius `(σ/2)(Φ⁻¹ p_A − Φ⁻¹ p_B)`. No hypothesis on the true probabilities is needed ([`smoothCertified_of_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/CertifiedRadius.html#TauCeti.Probability.RandomizedSmoothing.smoothCertified_of_bounds)).
- **Sharpness of Cohen's radius** — beyond that radius, some slab classifier with the same class probabilities is not certified, provided there are at least `2 + ⌈(1 − p_A − p_B)/p_B⌉` classes. That number of classes is also shown to be necessary ([`exists_classifier_not_certified`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/Sharpness.html#TauCeti.Probability.RandomizedSmoothing.exists_classifier_not_certified)).
- **The Gaussian shift inequality** — among `[0, 1]`-valued functions with a given standard Gaussian mean, a half-space indicator loses the most mean under translation. The proof goes through a finite-dimensional Cameron–Martin formula. Its consequences are that the smoothed probit is `1/σ`-Lipschitz and the smoothing is `(σ√(2π))⁻¹`-Lipschitz, both with sharp constants ([`cdf_gaussianReal_sub_norm_le_integral_comp_add_right`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/ShiftInequality.html#TauCeti.Probability.cdf_gaussianReal_sub_norm_le_integral_comp_add_right), [`isLeast_lipschitzWith_smooth`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/Lipschitz.html#TauCeti.Probability.RandomizedSmoothing.isLeast_lipschitzWith_smooth)).
- **Coverage of the Clopper–Pearson bound** — under `Bin(N, p)`, the lower bound exceeds `p` with probability at most `α`. The bound is identified with the `α`-quantile of `Beta(k, N − k + 1)` ([`binomial_real_lt_cpLower_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/ClopperPearson.html#TauCeti.Probability.RandomizedSmoothing.binomial_real_lt_cpLower_le), [`cpLower_eq_quantile_betaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/ClopperPearson.html#TauCeti.Probability.RandomizedSmoothing.cpLower_eq_quantile_betaMeasure)).
- **The Monte Carlo certification guarantee** — with `N` independent Gaussian samples, the certification procedure returns a false certificate with probability at most `α`. This still holds when the class is selected from a separate, independent sample ([`measureReal_certifyFailure_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/MonteCarlo.html#TauCeti.Probability.RandomizedSmoothing.measureReal_certifyFailure_le), [`measureReal_prod_certifyFailure_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/MonteCarlo.html#TauCeti.Probability.RandomizedSmoothing.measureReal_prod_certifyFailure_le)).

### Notable definitions and infrastructure

- **Gaussian smoothing** ([`smooth`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/Basic.html#TauCeti.Probability.RandomizedSmoothing.smooth)) — the average of `f (x + σ z)` over standard Gaussian noise. Its positivity trichotomy ([`smooth_trichotomy`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/Basic.html#TauCeti.Probability.RandomizedSmoothing.smooth_trichotomy)) supplies the hypothesis that the smoothing lies in `(0, 1)`, which is what the probit statements need.
- **Class probabilities and certification** ([`classProb`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/CertifiedRadius.html#TauCeti.Probability.RandomizedSmoothing.classProb), [`SmoothCertified`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/CertifiedRadius.html#TauCeti.Probability.RandomizedSmoothing.SmoothCertified)) — each class probability is the smoothing of the indicator of a decision region. This lets the shift inequality apply directly to classifiers.
- **The hit count** ([`hitCount`](https://taucetiproject.org/docs/TauCeti/Probability/RandomizedSmoothing/MonteCarlo.html#TauCeti.Probability.RandomizedSmoothing.hitCount)) — it is shown to have law `Bin(N, P_A(x))`, and this is the link between the Gaussian half and the statistical half of the roadmap.

### Roadmap coverage

All five layers are done. Layer 1 has smoothing, the trichotomy, both forms of the shift inequality with their equality cases, and the sharp Lipschitz bounds. Layer 2 has class probabilities, Cohen's theorem with its one-sided form, sharpness with the class count, and the exact radius of half-space classifiers. Layer 3 has the tail, `cpLower`, coverage, the Beta-quantile and all-successes closed forms, upper-bound coverage, and lower bounds from a single tail evaluation. Layer 4 is proved for every Gaussian law to the right of its mean, not only the standard one. Layer 5 has the hit-count law and the guarantee with and without selection. The limits of 5.3 appear as the bound `cpLower α N k ≤ α^(1/N)` and the matching comparison of quantiles.

## The frontier

- **No roadmap target remains open.** The README lists no downstream consumers yet, so there is no next target inside this roadmap.
- **Limits of the procedure (5.3), restated** — an optional corollary would state the bound on returned radii directly for the certification procedure, as `σ Φ⁻¹ (α^(1/N))`, with nothing returned when `α^(1/N) ≤ 1/2`. All the ingredients are already in place.
