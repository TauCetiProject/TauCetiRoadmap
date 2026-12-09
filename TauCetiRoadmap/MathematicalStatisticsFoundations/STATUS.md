<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsFoundations","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"surjectivity of the mean map (3.5), maximum likelihood (3.6), conditional families (3.7), Pitman-Koopman-Darmois (3.8)","state":"partial"},{"id":"Layer 4","remaining":"UMVU property of U-statistics (4.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"interval tests (6.5), UMPU tests and Neyman structure (6.6), conditional tests with a nuisance parameter (6.7)","state":"partial"},{"id":"Layer 7","remaining":"Strassen's dilation theorem and Blackwell's comparison of experiments (7.5)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"9.2, 9.6, sparsity and restricted isometry in 9.3, the rest of 9.5, and the 9.1 sample mean","state":"partial"}],"readme_sha":"b2853bdec2aec8918e68dad6b3e80fbaf2f4b3bbcdf3e6b3d7b7caa2619e2967","roadmap":"MathematicalStatisticsFoundations","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: MathematicalStatisticsFoundations

This file documents the status of the MathematicalStatisticsFoundations roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headlines are proved: Lehmann–Scheffé and Neyman–Pearson. Layers 1 (experiments, densities and tests), 2 (sufficiency and completeness) and 5 (order statistics and Gaussian samples) are done. Layers 3, 4, 6, 7 and 9 are partial, and Layer 8 (convergence) has not begun. Maximum likelihood in exponential families and Blackwell's comparison of experiments are the headlines still to come.

### Named results

- **The Lehmann–Scheffé theorem**: if `T` is complete and sufficient, a square-integrable unbiased estimator of the form `r(T)` is UMVU, and it is the Rao–Blackwellization of every other square-integrable unbiased estimator ([`isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/RaoBlackwell.html#TauCeti.isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic)).
- **The Neyman–Pearson lemma**: for a probability `P₀`, a finite measure `P₁` and `α ∈ (0, 1]`, some likelihood-ratio test of size exactly `α` is most powerful at level `α` ([`exists_neyman_pearson_test`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/NeymanPearson.html#TauCeti.exists_neyman_pearson_test)). Every most powerful test agrees with it off the boundary `{f₁ = k f₀}` ([`ae_eq_of_most_powerful`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/NeymanPearson.html#TauCeti.ae_eq_of_most_powerful)).
- **The Neyman–Fisher factorization theorem**: on a standard Borel space, a statistic is sufficient for a dominated family exactly when its densities factor as `g θ (T x) · h x` ([`isSufficientStatistic_iff_exists_factorization`](https://taucetiproject.org/docs/TauCeti/Statistics/Sufficiency/Factorization.html#TauCeti.isSufficientStatistic_iff_exists_factorization)).
- **Basu's theorem**: a boundedly complete sufficient statistic is independent of every ancillary statistic under every law of the family. The family need not be dominated ([`indepFun_of_isSufficientStatistic_of_isBoundedlyCompleteStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Ancillary/Basu.html#TauCeti.indepFun_of_isSufficientStatistic_of_isBoundedlyCompleteStatistic)).
- **The James–Stein theorem**: for `X ~ N(θ, I)` with `p ≥ 3`, shrinking by `1 - (p - 2)/‖X‖²` gives risk strictly below `p` ([`james_stein_risk_eq_and_lt`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/JamesStein.html#TauCeti.james_stein_risk_eq_and_lt)).

### Notable definitions and infrastructure

- **Sufficient statistics in kernel form** ([`IsSufficientStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Sufficiency/Basic.html#TauCeti.IsSufficientStatistic)): one parameter-free Markov kernel disintegrates every joint law of `(T, X)`. The disintegration identities underneath it carry Rao–Blackwell, Basu and the conditional-expectation characterization of sufficiency, and they are what Neyman structure and Blackwell's theorem will use.
- **Randomized tests** ([`IsStatisticalTest`](https://taucetiproject.org/docs/TauCeti/Statistics/Experiments/Tests.html#TauCeti.IsStatisticalTest)): `[0, 1]`-valued rejection probabilities with power, level, and UMP and UMPU tests. All of Layer 6 is stated in these terms.
- **Natural exponential families** ([`exponentialFamilyMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.exponentialFamilyMeasure)): the log partition function is analytic, the mean map is injective, and the natural statistic is [complete](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Completeness.html#TauCeti.isCompleteStatistic_exponentialFamilyMeasure). This is the setting of the maximum likelihood headline.

### Roadmap coverage

- **Done:** Layers 1, 2 and 5. Layer 2 covers sufficiency and minimal sufficiency, bounded completeness, ancillarity, factorization, Basu, and symmetric completeness with U-statistics.
- **Layer 3:** 3.1–3.4 are done. Of 3.5 the mean map is analytic and injective, but it is not shown to map onto the interior of the convex hull of the support. Maximum likelihood (3.6), conditional families (3.7) and Pitman–Koopman–Darmois (3.8) are open.
- **Layer 4:** done except that U-statistics are not yet shown to be UMVU (part of 4.2).
- **Layer 6:** threshold tests, Neyman–Pearson in all its forms, Karlin–Rubin with essential completeness, least favorable mixtures, and maximal invariants are in (6.1–6.4, 6.8). Interval tests (6.5), UMPU tests and Neyman structure (6.6), and conditional tests (6.7) are open.
- **Layer 7:** 7.1–7.4 are done, including equivariant averaging and Blyth's method. The comparison of experiments (7.5) is open.
- **Layer 9:** has the empirical distribution function and sample quantile of 9.1, the Bayesian and Monte Carlo objects of 9.4, the Benjamini–Hochberg count and kernel density estimator of 9.3, and simple random sampling from 9.5. The sample mean of 9.1 is not established here. 9.2, 9.6, sparsity and restricted isometry, and the rest of 9.5 are missing.
- **Untouched:** Layer 8.

## The frontier

- **Maximum likelihood in exponential families (3.5–3.6)**: the remaining analytic headline. What remains is the existence of a maximizer for `t` in the interior of the convex hull (lower semicontinuity and coercivity), non-existence outside it (by separation), and from these the surjectivity of the mean map.
- **Neyman structure and UMPU tests (6.6)**: bounded completeness and sufficiency are now in place, so Neyman structure is within reach. The two-sided UMPU test also needs differentiation of the power function under the integral. Interval tests (6.5) first need interval weights built from the quantile.
- **UMVU U-statistics (4.2)**: Lehmann–Scheffé and symmetric completeness are both proved. The missing step is averaging an unbiased estimator over the permutations of the sample.
- **Blackwell's comparison of experiments (7.5)**: factorization and garblings are in. Strassen's dilation theorem is the real prerequisite and has not started.
- **Layer 8 adapters and boundedness in probability**: independent of Layers 2–7, and needed by the later statistics roadmaps and the sequence forms of Layer 9. Nothing has started.
