<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsSemiparametric","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"parametric paths (2.1); image paths (2.2); local asymptotic normality, contiguity and joint convergence along a path (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the mean, quantile and median along tilts (3.3); the efficient score of partially linear regression (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the cross-fitting lemma (5.1), the one-step theorem with data splitting (5.2), adaptive estimation of a centre of symmetry (5.3)","state":"partial"},{"id":"Layer 6","remaining":"efficient influence function of a missing mean (6.4), cross-fitted estimation (6.5)","state":"partial"},{"id":"Layer 7","remaining":"Louis's formula (7.3); derivative of the EM map, fractions of missing information and the rate (7.4)","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"976e5ddca856973531d75b25902e7eb60ffb542c3043a6e5110d008a6aa6e92a","roadmap":"MathematicalStatisticsSemiparametric","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: MathematicalStatisticsSemiparametric

This file documents the status of the MathematicalStatisticsSemiparametric roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: Layer 1, the Hilbert geometry of scores, and Layer 8, multiple imputation. Layer 3 is now mostly built: influence functions, both calculus rules, least favourable submodels, and the efficient influence function of `θ` in a semiparametric model. Layers 2, 3, 5, 6 and 7 are partial. Nothing of Layer 4, regular estimators and the lower bounds, has begun.

### Named results

- **The efficient influence function of `θ` (van der Vaart, Lemma 25.25)** — suppose each path has score `aᵀℓ̇ + g` with `g` a nuisance score, and moves the parameter with velocity `a`. If the efficient information `Ĩ` is positive definite, the parameter is pathwise differentiable with efficient influence function `Ĩ⁻¹ ℓ̃` and efficient covariance `Ĩ⁻¹` ([`efficientInfluence_semiparametric`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/SemiparametricInfluence.html#TauCeti.efficientInfluence_semiparametric)). Its first application, [symmetric location](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/SymmetricLocation.html#TauCeti.efficientScore_symmetricLocation), finds the ordinary location score already efficient.
- **Characterisation of influence functions** — relative to a path family, a function is an influence function exactly when it projects onto the canonical gradient ([`isInfluenceFunction_iff_starProjection`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/InfluenceFunction.html#TauCeti.isInfluenceFunction_iff_starProjection)).
- **Score operators (van der Vaart, Theorem 25.31)** — for paths indexed by a Hilbert space with scores `A b`, a parameter with derivative `⟪χ, b⟫` is pathwise differentiable exactly when `χ` lies in the range of `A†` ([`exists_hasPathwiseDerivative_iff_mem_range_adjoint`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/PathwiseCalculus.html#TauCeti.exists_hasPathwiseDerivative_iff_mem_range_adjoint)).
- **Double robustness of augmented inverse probability weighting** — with the response missing at random, the augmented estimating function has mean `E Y` if either the propensity or the regression is correct ([`integral_aipwScore_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/AugmentedIPW.html#TauCeti.integral_aipwScore_eq)).
- **Rubin's combining rules, exact form** — with `D ≥ 2` imputations from the posterior predictive law, Rubin's total variance has the expectation of the mean-square error, `Var(θ | Y_obs) + D⁻¹ B_∞`, for scalar and vector estimands ([`integral_rubinTotalVariance`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/MultipleImputation/Basic.html#TauCeti.integral_rubinTotalVariance)).

### Notable definitions and infrastructure

- **Efficient scores and information.** The efficient score is the residual after projecting onto the closed span of the nuisance scores. The adaptation criterion compares it with the ordinary information: `Ĩ = I` exactly when the scores are orthogonal to the nuisance set ([`efficientScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ScoreSpace.html#MeasureTheory.Measure.efficientScore), [`efficientInformationMatrix_eq_informationMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/ScoreSpace.html#MeasureTheory.Measure.efficientInformationMatrix_eq_informationMatrix_iff)).
- **Path scores and location paths.** A path has a score when it is differentiable in quadratic mean from the right, and the scores of dominated paths are exactly `L²₀(P)`. Translating any absolutely continuous density of finite Fisher information gives a path with score `-η'/η`, the Laplace density included ([`HasPathScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/PathScore/Basic.html#MeasureTheory.Measure.HasPathScore), [`hasPathScore_location`](https://taucetiproject.org/docs/TauCeti/Statistics/Semiparametric/PathScore/Location.html#TauCeti.hasPathScore_location)).
- **The observed-data density.** Under missingness at random, the observed law has a density that factors as a propensity term times the ignorable density. Both forms of ignorability rest on it ([`map_observe_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/ObservedLikelihood.html#TauCeti.map_observe_eq_withDensity)).

### Roadmap coverage

- **Done:** Layers 1 and 8.
- **Untouched:** Layer 4.
- **Layer 2 (partial).** 2.1 has location paths but not parametric paths. 2.2 has bounded tilts, every `L²₀` function as a score, and product paths, but not image paths. 2.3 has path families but not local asymptotic normality along a path, contiguity or joint convergence.
- **Layer 3 (partial).** 3.1, 3.2 and 3.5 are done. 3.4 has the general efficient influence function and symmetric location, but not the efficient score of partially linear regression. 3.3, the mean, quantile and median along tilts, is absent.
- **Layer 5 (partial).** Only the partially linear identification of 5.4 is in.
- **Layer 6 (partial).** 6.1, 6.3 and 6.2 are done, the last including [Bayesian ignorability](https://taucetiproject.org/docs/TauCeti/Statistics/MissingData/BayesianIgnorability.html#TauCeti.condDistrib_fst_ae_eq_ignorable). 6.4 and 6.5 are absent.
- **Layer 7 (partial).** 7.1 and 7.2 are done, including the monotonicity of EM. Of 7.3, Fisher's identity is in, under domination hypotheses rather than `EMRegular`, but Louis's formula is not. 7.4 is absent.

## The frontier

- **The mean, quantile and median (3.3).** What remains: derivatives of a mean and a quantile along bounded tilts, their canonical gradients, and the median model. The prerequisites are in place.
- **Partially linear regression's efficient score (3.4).** What remains: the efficient score `εV/σ²` and influence function `Q⁻¹Vε`. Identification and the general Lemma 25.25 are in.
- **Image paths (2.2).** What remains: the information-loss lemma, saying the score of an image path is the conditional expectation of the original score. It gates the efficient influence function of a missing mean (6.4) and, through it, cross-fitted estimation (6.5).
- **Louis's formula (7.3).** What remains: observed information equals complete information minus the conditional covariance of the complete-data score. It gates all of 7.4.
- **Local asymptotic normality along a path (2.3), then Layer 4.** This waits on Le Cam's lemmas and local asymptotic normality within a set from MathematicalStatisticsAsymptotic. Regularity, the convolution bound, the one-step theorem (5.2) and adaptive estimation (5.3) all depend on it.
