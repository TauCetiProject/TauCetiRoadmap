<!--tauceti-status:v1 {"roadmap":"CopulasAndDependenceBounds","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: some copula attains W at each point of the cube, in every dimension (fractional-part construction)","state":"partial"},{"id":"Layer 2","remaining":"all of §2.1–§2.5: existence, converse, uniqueness for continuous margins, monotone invariance, comonotonicity TFAE; only the definitions exist","state":"untouched"},{"id":"Layer 3","state":"done"}],"readme_sha":"f3628a5f28a313793c99b856ee5896b77b398a17d141a0ce805dff6b372a9327","roadmap":"CopulasAndDependenceBounds","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: CopulasAndDependenceBounds

This file documents the status of the CopulasAndDependenceBounds roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: Hoeffding's covariance identity and the independence criterion for uncorrelated quadrant-dependent variables are both proved. Layer 1 is done apart from §1.3, the pointwise sharpness of the lower bound in every dimension. Sklar's theorem (Layer 2) has its definitions but none of its theorems.

### Named results

- **The Fréchet–Hoeffding bounds**: for every law on `ℝ^d` with margins `F_i`, the joint distribution function satisfies `max(∑ F_i(x_i) − (d − 1), 0) ≤ H(x) ≤ min_i F_i(x_i)`, with no continuity assumption. See [`frechetHoeffding_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#MeasureTheory.Measure.frechetHoeffding_bounds).
- **Attainment of the bounds**: the comonotone law of any margins has distribution function `min_i F_i(x_i)`, and in two coordinates the countermonotone law has distribution function `max(F₁ + F₂ − 1, 0)`. See [`frechetHoeffding_attained`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.frechetHoeffding_attained).
- **The dimension dichotomy for the lower bound**: some copula has distribution function `W` on the cube exactly when `d ≤ 2`. For `d ≥ 3`, no measure at all has distribution function `W` on the cube ([`exists_measureReal_Iic_ne_frechetLower`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/FrechetLower.html#MeasureTheory.Measure.exists_measureReal_Iic_ne_frechetLower)). See [`exists_isCopula_eq_frechetLower_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/FrechetLower.html#TauCeti.exists_isCopula_eq_frechetLower_iff).
- **Hoeffding's covariance identity**: if `X`, `Y` and `XY` are integrable, then `H(x, y) − F(x)G(y)` is integrable on the plane and integrates to `Cov(X, Y)`. See [`hoeffding_covariance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Covariance/Hoeffding.html#TauCeti.hoeffding_covariance).
- **Uncorrelated PQD variables are independent**: positively quadrant dependent real variables with integrable product and zero covariance are independent. See [`indepFun_of_pqd_of_covariance_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Covariance/Quadrant.html#MeasureTheory.Integrable.indepFun_of_pqd_of_covariance_eq_zero).

### Notable definitions and infrastructure

- **Copulas and Sklar's identity.** [`IsCopula`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.IsCopula) treats a copula as a measure on `ℝ^d` with uniform margins on `[0, 1]`. [`IsCopulaOf`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.IsCopulaOf) is the identity `H(x) = C(F₁(x₁), …, F_d(x_d))`. Every Layer 2 statement is phrased in these two notions. Copulas can be reindexed along any map of coordinates ([`IsCopula.map_comp`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.IsCopula.map_comp)).
- **The comonotone and countermonotone laws.** [`comonotoneLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.comonotoneLaw) reads every coordinate's quantile off one uniform variable. [`countermonotoneLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#MeasureTheory.Measure.countermonotoneLaw) does the same with the quantiles at `t` and `1 − t`. Both have their margins computed, and with uniform margins both are copulas. These are the witnesses for attainment, and the comonotone law is the object that §2.5 characterises.
- **Signed layer cake.** Integrating differences of threshold indicators recovers a function ([`integral_integral_indicator_Iio_sub_indicator_Iio_zero`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/LayerCake.html#MeasureTheory.Integrable.integral_integral_indicator_Iio_sub_indicator_Iio_zero)) or a product of two functions. This is the Fubini step behind Hoeffding's identity.

### Roadmap coverage

Layer 1 is partial. §1.1 and §1.2 are done. §1.3 is missing: searching the tree for a theorem that some copula attains `W` at each single point of the cube in every dimension, or for the fractional-part construction, found nothing. Layer 2 is untouched as far as its theorems go: searches found no existence (§2.1), converse (§2.2), uniqueness for continuous margins (§2.3), monotone invariance (§2.4) or comonotonicity equivalence (§2.5). Only the definitions above exist. Layer 3 is done: both §3.1 and §3.2 are proved.

## The frontier

- **Sklar's converse (§2.2).** Push a copula forward along the quantile functions and check `IsCopulaOf`. Inverse transform sampling and the Galois property of the quantile are already used in §1.1 and suffice. This is the nearest Layer 2 target.
- **Pointwise sharpness of `W` (§1.3).** Build the copula from translated fractional parts of one uniform variable on the circle. It needs only `Int.fract` and the uniformity of translated fractional parts, and it closes Layer 1.
- **Existence of a copula (§2.1).** Build the distributional transform with one auxiliary uniform variable. The main new work is the null-plateau argument for margins with atoms.
- **Uniqueness for continuous margins (§2.3).** Its key step is that two finite measures on `ℝ^d` that agree on all orthants are equal. §2.5's step (a) ⇒ (b) reuses that step, so §2.3 should come first.
- **Monotone invariance and comonotonicity (§2.4, §2.5).** §2.4 uses the Lipschitz bound for copulas, and §2.5 needs §2.3's orthant uniqueness on top of §1.1.
