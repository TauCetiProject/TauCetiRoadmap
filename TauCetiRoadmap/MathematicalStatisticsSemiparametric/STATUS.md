<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsSemiparametric","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"parametric paths (2.1); local asymptotic normality, contiguity and joint convergence along a path (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the median model (3.3); the efficient score of partially linear regression (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the one-step theorem with data splitting (5.2); adaptive estimation of a centre of symmetry (5.3)","state":"partial"},{"id":"Layer 6","remaining":"paths, scores and efficient influence function of a missing mean (6.4); cross-fitted estimation (6.5)","state":"partial"},{"id":"Layer 7","remaining":"Louis's formula (7.3); derivative of the EM map, fractions of missing information and the rate (7.4)","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"976e5ddca856973531d75b25902e7eb60ffb542c3043a6e5110d008a6aa6e92a","roadmap":"MathematicalStatisticsSemiparametric","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: MathematicalStatisticsSemiparametric

This file documents the status of the MathematicalStatisticsSemiparametric roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: Layer 1, the Hilbert geometry of scores, and Layer 8, multiple imputation. Layers 2, 3, 5, 6 and 7 are partial. Layer 3 lacks only the median model and partially linear regression's efficient score. Nothing of Layer 4, regular estimators and the lower bounds, has begun.

### Named results

- **The efficient influence function of `θ` (van der Vaart, Lemma 25.25)** — if each path has score `aᵀℓ̇ + g`, with `g` a nuisance score, and moves the parameter with velocity `a`, and the efficient information `Ĩ` is positive definite, then the efficient influence function is `Ĩ⁻¹ ℓ̃` ([`efficientInfluence_semiparametric`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/SemiparametricInfluence.html#TauCeti.efficientInfluence_semiparametric)).
- **The information-loss lemma (van der Vaart, Lemma 25.34)** — the score of an image path is the conditional expectation of the original score given the map. Every missing-data tangent space is built on it ([`hasPathScore_map`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/PathScore/Map.html#MeasureTheory.Measure.hasPathScore_map)).
- **The canonical gradient of a quantile** — in the nonparametric model, for a law whose density is continuous and positive at `q = P.quantile p`, the canonical gradient is `(p − 1{x ≤ q})/f(q)` ([`efficientInfluence_quantile_tiltPath`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/QuantileFunctional.html#MeasureTheory.Measure.efficientInfluence_quantile_tiltPath)). The mean's canonical gradient, [`f − P f`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/MeanFunctional.html#MeasureTheory.Measure.efficientInfluence_integral_tiltPath), is also proved.
- **The cross-fitting lemma** — given per-fold conditions on the fitted nuisance, a cross-fitted average is asymptotically linear with the influence function at the true nuisance ([`crossFittedAverage_asymptotically_linear`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/CrossFitting.html#TauCeti.crossFittedAverage_asymptotically_linear)).
- **Double robustness of augmented inverse probability weighting** — when the response is missing at random, the augmented estimating function has mean `E Y` if either the propensity or the regression is correct ([`integral_aipwScore_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/AugmentedIPW.html#TauCeti.integral_aipwScore_eq)).

### Notable definitions and infrastructure

- **Efficient scores and information.** The efficient score is the residual left after projecting onto the closed span of the nuisance scores. The adaptation criterion says that `Ĩ = I` exactly when the scores are orthogonal to the nuisance set ([`efficientScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ScoreSpace.html#MeasureTheory.Measure.efficientScore), [`efficientInformationMatrix_eq_informationMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ScoreSpace.html#MeasureTheory.Measure.efficientInformationMatrix_eq_informationMatrix_iff)).
- **Path scores and the nonparametric path family.** A path has a score when it is differentiable in quadratic mean from the right ([`HasPathScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/PathScore/Basic.html#MeasureTheory.Measure.HasPathScore)). The bounded tilts in all bounded mean-zero directions form a path family whose [tangent space is all of `L²₀(P)`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ModelPaths.html#TauCeti.PathFamily.toSubmodule_tangentSpace_nonparametricTilts).
- **The observed-data density.** Under missingness at random, the observed law has a density that factors as a propensity term times the ignorable density. ([`map_observe_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/ObservedLikelihood.html#TauCeti.map_observe_eq_withDensity)).

### Roadmap coverage

- **Done:** Layer 1, and Layer 8 through [Rubin's combining rules](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/MultipleImputation/Basic.html#TauCeti.integral_rubinTotalVariance) for scalar and vector estimands.
- **Untouched:** Layer 4.
- **Layer 2 (partial).** 2.2 is done, now that image paths are in. 2.1 has location paths but not parametric paths. 2.3 has path families, but not local asymptotic normality along a path, contiguity or joint convergence.
- **Layer 3 (partial).** 3.1, 3.2 and 3.5 are done. 3.3 has the mean and the quantile but not the median model. 3.4 has the general efficient influence function and symmetric location, but not partially linear regression's efficient score.
- **Layer 5 (partial).** 5.1, sample splitting and the cross-fitting lemma, and the identification of 5.4 are in. The one-step theorem (5.2) and adaptive estimation (5.3) are absent.
- **Layer 6 (partial).** 6.1, 6.2 and 6.3 are done. Of 6.4, identification of the missing mean is in, but the paths, scores and efficient influence function are not. 6.5 is absent.
- **Layer 7 (partial).** 7.1 and 7.2 are done. Of 7.3, Fisher's identity is in, under domination hypotheses, but Louis's formula is not. 7.4 is absent.

## The frontier

- **The efficient influence function of a missing mean (6.4), then cross-fitted estimation (6.5).** What remains: the paths `marPath` and their observed scores, the derivative of the identified mean, the density of the observed scores, and the influence function `m₀(X) + R(Y − m₀(X))/π₀(X) − μ`. Identification, the information-loss lemma and the cross-fitting lemma are in.
- **The median model (3.3).** What remains: the median as pathwise differentiable along bounded continuous tilts, with information bound `4 f(m)²`. The quantile derivative it uses is in.
- **Partially linear regression's efficient score (3.4).** What remains: the efficient score `εV/σ²` and the influence function `Q⁻¹Vε`.
- **Louis's formula (7.3).** What remains: the identity that observed information equals complete information minus the conditional covariance of the complete-data score. It gates 7.4.
- **Parametric paths and local asymptotic normality along a path (2.1, 2.3), then Layer 4.** These wait on quadratic-mean differentiability, Le Cam's lemmas and local asymptotic normality within a set, all from MathematicalStatisticsAsymptotic. Regularity, the convolution bound, the one-step theorem (5.2) and adaptive estimation (5.3) all depend on them.
