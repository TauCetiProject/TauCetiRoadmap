<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsSemiparametric","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"image, parametric and location paths (2.1–2.2); local asymptotic normality, contiguity and joint convergence along a path (2.3)","state":"partial"},{"id":"Layer 3","remaining":"chain rule and score operators (3.2); mean, quantile and median (3.3); efficient influence function of θ in semiparametric models (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the cross-fitting lemma (5.1), the one-step theorem with data splitting (5.2), adaptive estimation of a centre of symmetry (5.3)","state":"partial"},{"id":"Layer 6","remaining":"Bayesian ignorability (6.2), efficient influence function of a missing mean (6.4), cross-fitted estimation (6.5)","state":"partial"},{"id":"Layer 7","remaining":"Louis's formula (7.3); derivative of the EM map, fractions of missing information and the rate (7.4)","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"976e5ddca856973531d75b25902e7eb60ffb542c3043a6e5110d008a6aa6e92a","roadmap":"MathematicalStatisticsSemiparametric","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: MathematicalStatisticsSemiparametric

This file documents the status of the MathematicalStatisticsSemiparametric roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: Layer 1, the Hilbert geometry of scores, and Layer 8, multiple imputation. Layer 3 now has its core, influence functions and the canonical gradient, and least favourable submodels. Layers 2, 3, 5, 6 and 7 are partial. Nothing of Layer 4, regular estimators and the lower bounds, has begun.

### Named results

- **Characterisation of influence functions** — relative to a path family, a function is an influence function exactly when it projects onto the canonical gradient. So the canonical gradient is the only influence function in the tangent space, and every influence function's second-moment matrix dominates the efficient covariance ([`isInfluenceFunction_iff_starProjection`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/InfluenceFunction.html#TauCeti.isInfluenceFunction_iff_starProjection), [`posSemidef_gram_sub_efficientCovariance`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/InfluenceFunction.html#TauCeti.posSemidef_gram_sub_efficientCovariance)).
- **Double robustness of augmented inverse probability weighting** — suppose the response is missing at random. The augmented estimating function has mean `E Y` if the propensity is correct, or the regression is and the guessed propensity is bounded below, by the mixed-bias identity `E φ_{m,π} − E Y = E[(π₀ − π)(m₀ − m)/π]` ([`integral_aipwScore_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/AugmentedIPW.html#TauCeti.integral_aipwScore_eq)).
- **Fisher's identity** — under domination conditions, the gradient of the observed-data log-likelihood is the conditional expectation of the complete-data score. ([`hasGradientAt_obsLogLikelihood`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/FisherIdentity.html#MeasureTheory.Measure.hasGradientAt_obsLogLikelihood)).
- **Monotonicity of EM (Little–Rubin, Theorem 8.1)** — no EM step decreases the observed-data log-likelihood ([`obsLogLikelihood_le_of_isEMStep`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/EM.html#MeasureTheory.Measure.obsLogLikelihood_le_of_isEMStep)).
- **Rubin's combining rules, exact form** — take `D ≥ 2` imputations from the posterior predictive law. Rubin's total variance has the expectation of the mean-square error, `Var(θ | Y_obs) + D⁻¹ B_∞`, for scalar and vector estimands ([`integral_rubinTotalVariance`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/MultipleImputation/Basic.html#TauCeti.integral_rubinTotalVariance)).

### Notable definitions and infrastructure

- **Efficient scores and efficient information.** The efficient score is the residual after projecting onto the closed span of the nuisance scores. Every information bound in the roadmap is a norm computed from it, including the least favourable submodel inequality ([`efficientScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ScoreSpace.html#MeasureTheory.Measure.efficientScore), [`efficientInformation_le_norm_sq_add`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/LeastFavorable.html#MeasureTheory.Measure.efficientInformation_le_norm_sq_add)).
- **Path scores and path families.** A path has a score when it is differentiable in quadratic mean from the right. The scores of dominated paths through `P` are exactly the mean-zero `L²` functions. Path families supply the tangent spaces with respect to which every pathwise derivative is taken ([`HasPathScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/PathScore/Basic.html#MeasureTheory.Measure.HasPathScore), [`exists_hasPathScore_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ScoreRealization.html#MeasureTheory.Measure.exists_hasPathScore_iff), [`PathFamily`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ModelPaths.html#TauCeti.PathFamily)).
- **The observed-data density.** Under missingness at random, the observed law has a density with respect to a mixed reference measure, and it factors as a propensity term times the ignorable density. Likelihood ignorability rests on it ([`map_observe_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/ObservedLikelihood.html#TauCeti.map_observe_eq_withDensity)).

### Roadmap coverage

- **Done:** Layers 1 and 8.
- **Untouched:** Layer 4.
- **Layer 2 (partial).** 2.1 lacks parametric and location paths. 2.2 has bounded tilts, every `L²₀` function as a score, and product paths, but not image paths. 2.3 has path families but not local asymptotic normality along a path, contiguity or joint convergence.
- **Layer 3 (partial).** 3.1 and 3.5 are done. Still absent are 3.2 (the chain rule and score operators), 3.3 (the mean, quantile and median along tilts) and 3.4 (the efficient influence function of `θ`, symmetric location, partially linear regression).
- **Layer 5 (partial).** Only the partially linear identification of 5.4 is in.
- **Layer 6 (partial).** 6.1 and 6.3 are done. 6.2 has likelihood ignorability but not Bayesian ignorability. 6.4 and 6.5 are absent.
- **Layer 7 (partial).** 7.1 and 7.2 are done. Of 7.3, Fisher's identity is in, under domination hypotheses rather than `EMRegular`, but Louis's formula is not. 7.4 is absent.

## The frontier

- **The rest of Layer 3 (3.2–3.4).** Still to come: the chain rule, score operators, the mean, quantile and median along bounded tilts, and the efficient influence function of `θ`. Its prerequisites are in place, except the location paths that symmetric location needs.
- **The efficient influence function of a missing mean (6.4).** Still to come: the identification of `E Y` and the full-data paths along which its canonical gradient is computed. The canonical gradient itself now exists.
- **Image paths (2.2).** The information-loss lemma: the score of an image path is the conditional expectation of the original score. The conditional expectation operator it uses is already in place.
- **Louis's formula (7.3).** The observed information is the complete information minus the conditional covariance of the complete-data score. It gates all of 7.4: the derivative of the EM map, the fractions of missing information and the geometric rate.
- **Local asymptotic normality along a path (2.3), then Layer 4.** It waits on Le Cam's lemmas and local asymptotic normality within a set from MathematicalStatisticsAsymptotic. Regularity, the convolution bound, the one-step theorem (5.2) and adaptive estimation (5.3) all depend on it.
