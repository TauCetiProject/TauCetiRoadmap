<!--tauceti-status:v1 {"roadmap":"BayesianInverseProblemsAndGaussianPriors","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Hilbert–Schmidt square root, Kakutani's dichotomy, the Feldman–Hájek dichotomy and criterion, and the shift, diagonal and dilation corollaries","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"Bayes' theorem for additive noise and its Gaussian-noise case (3.2)","state":"partial"},{"id":"Layer 4","remaining":"locally Lipschitz Hellinger dependence on the data (4.2) and the Gaussian-noise well-posedness of 4.3","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"5a561c8d6d8030050629f531cd0c1d03aa07006c7f5cd1146054846e0be202d3","roadmap":"BayesianInverseProblemsAndGaussianPriors","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: BayesianInverseProblemsAndGaussianPriors

This file documents the status of the BayesianInverseProblemsAndGaussianPriors roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's two ends have started. Douglas's lemma, one input to the Feldman–Hájek theorem, is done, and so are the definitions of the function-space posterior with its normalizability theorem. Nothing in this report establishes Feldman–Hájek itself, Bayes' theorem for additive noise, Hellinger stability, or any of the Karhunen–Loève and MAP layers. This is the roadmap's first report, so earlier work is judged only from what this report covers.

### Named results

- **Douglas's lemma**: for bounded operators `A`, `B` between Hilbert spaces, range inclusion, the adjoint bound `‖A† x‖ ≤ K ‖B† x‖` and factorization `A = B S` are equivalent, and exactly one factor `S` takes its values in `(ker B)ᗮ` ([`douglas_factorization`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/DouglasFactorization.html#ContinuousLinearMap.douglas_factorization)). The equivalence between range inclusion and factorization is proved more generally: `A` may act on a Banach space and land in a Hausdorff topological vector space ([`range_le_range_iff_exists_eq_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/DouglasFactorization.html#ContinuousLinearMap.range_le_range_iff_exists_eq_comp)).
- **Normalizability of the posterior**: if the prior has a Gaussian tail and the potential satisfies Stuart's lower bound `Φ(u; y) ≥ M(ε) - ε ‖u‖²`, then `0 < Z(y) < ∞` and the posterior is a probability measure ([`bayesPosterior_isProbabilityMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.bayesPosterior_isProbabilityMeasure)). By Fernique's theorem, this covers every Gaussian prior.
- **Expectations under Hellinger-close measures**: for `f` square-integrable under both measures, `‖E^μ f - E^{μ'} f‖ ≤ √(2 (E^μ ‖f‖² + E^{μ'} ‖f‖²) · sqHellinger μ μ')`. This is Stuart's Lemma 6.37 with the roadmap's normalization ([`norm_integral_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Expectation.html#TauCeti.norm_integral_sub_integral_le)).

### Notable definitions and infrastructure

- **The posterior** `Z(y)⁻¹ exp(-Φ(·; y)) μ₀` ([`bayesPosterior`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.bayesPosterior)), built on the [likelihood](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.likelihood) and the [evidence](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.evidence), all valued in `ℝ≥0∞`. If the evidence is infinite, the posterior is the zero measure. For a nonzero prior, the posterior is a probability measure exactly when the evidence is finite. It also agrees with Mathlib's exponentially tilted measure ([`bayesPosterior_eq_tilted`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Posterior.html#TauCeti.bayesPosterior_eq_tilted)), so the tilting API is available for the stability estimates.
- **Bounded lifts through injective maps**: closed-graph lemmas that produce a continuous factor through an injective continuous linear map between Banach spaces ([`exists_comp_eq_of_range_le_range`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Banach.html#ContinuousLinearMap.exists_comp_eq_of_range_le_range)). This is the analytic core of Douglas's lemma.

### Roadmap coverage

Layer 1 is partial. Of 1.2, Douglas's lemma is done. Not established here: the Hilbert–Schmidt square root of 1.1, Kakutani's dichotomy, the Feldman–Hájek dichotomy and criterion, and the corollaries of 1.3 (shifts, diagonal covariances, dilations). For Layer 2 (Karhunen–Loève truncation error, Gaussian coefficients, Mercer's theorem in the form used here, uniform convergence for fields), this report has no evidence either way. Layer 3 is partial: 3.1 is done, and Bayes' theorem for additive and Gaussian noise (3.2) has not landed. Layer 4 is partial: normalizability (4.1) and the expectation bound of 4.2 are done, while the locally Lipschitz Hellinger dependence of 4.2 and all of 4.3 remain. Layer 5 is untouched.

## The frontier

- **Local Lipschitz dependence on the data** (`sqHellinger_bayesPosterior_le`): bound `sqHellinger(μʸ, μʸ')` by `C(r) ‖y - y'‖²` under the lower bound (i) and the data-Lipschitz condition (iv). The posterior, the Gaussian-tail normalization and the Hellinger API it needs are all in place.
- **Bayes' theorem for additive noise** (`bayes_additiveNoise`): positivity of the evidence everywhere, finiteness almost everywhere, the density of the data law, and disintegration of the joint law, then the Gaussian-noise specialization. This needs Tonelli, translation invariance and Mathlib's `condDistrib_ae_eq_of_measure_eq_compProd`.
- **Kakutani's dichotomy** (`infinitePi_kakutani`): the second input to Feldman–Hájek, for infinite products whose factors are only absolutely continuous. It needs the data-processing and product rules for Hellinger affinity from MathematicalStatisticsNonparametric §1.1.
- **The Feldman–Hájek criterion** (`equivalent_iff_feldmanHajek`): now that Douglas's lemma is available, this waits on Kakutani's dichotomy and the Hilbert–Schmidt square root of 1.1.
- **Well-posedness for Gaussian priors** (4.3): verify conditions (i)–(iv) for the Gaussian potential, then combine them with 4.1, 4.2 and Fernique's theorem.
