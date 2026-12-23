<!--tauceti-status:v1 {"roadmap":"CopulasAndDependenceBounds","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 (W is a copula exactly when d ≤ 2) and §1.3 (pointwise sharpness of W in every dimension)","state":"partial"},{"id":"Layer 2","remaining":"all of §2.1–§2.5: existence, converse, uniqueness for continuous margins, monotone invariance, comonotonicity TFAE; only the definitions exist","state":"untouched"},{"id":"Layer 3","remaining":"Hoeffding's covariance identity (§3.1) and the PQD independence criterion (§3.2)","state":"untouched"}],"readme_sha":"f3628a5f28a313793c99b856ee5896b77b398a17d141a0ce805dff6b372a9327","roadmap":"CopulasAndDependenceBounds","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: CopulasAndDependenceBounds

This file documents the status of the CopulasAndDependenceBounds roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Fréchet–Hoeffding bounds and their attainment (§1.1) are proved for any number of real coordinates and arbitrary margins. The rest of Layer 1, the dimension dichotomy and pointwise sharpness of the lower bound, is still open. Sklar's theorem (Layer 2) has its definitions but none of its theorems, and Hoeffding's covariance identity (Layer 3) has not begun.

### Named results

- **The Fréchet–Hoeffding bounds**: for every law on `ℝ^d` with margins `F_i`, the joint distribution function satisfies `max(∑ F_i(x_i) − (d − 1), 0) ≤ H(x) ≤ min_i F_i(x_i)`. No continuity is assumed. See [`frechetHoeffding_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#MeasureTheory.Measure.frechetHoeffding_bounds).
- **Attainment of the bounds**: the comonotone law of any margins has exactly those margins and distribution function `min_i F_i(x_i)`, and in two coordinates the countermonotone pair `(Q₁(U), Q₂(1 − U))` has distribution function `max(F₁ + F₂ − 1, 0)`. See [`frechetHoeffding_attained`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.frechetHoeffding_attained).
- **The first Bonferroni lower bound**: `μ(⋂ s_i) ≥ ∑ μ(s_i) − (d − 1) μ(univ)` for a finite measure and finitely many sets. It drives the lower bound and is useful on its own. See [`sum_measureReal_sub_le_measureReal_iInter`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Real.html#MeasureTheory.Measure.sum_measureReal_sub_le_measureReal_iInter).

### Notable definitions and infrastructure

- **Copulas and Sklar's identity.** [`IsCopula`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.IsCopula) treats a copula as a measure on `ℝ^d` with uniform margins on `[0, 1]`. [`IsCopulaOf`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.IsCopulaOf) is the identity `H(x) = C(F₁(x₁), …, F_d(x_d))`. Every statement of Layer 2 is phrased in these two notions.
- **The comonotone law.** [`comonotoneLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/Basic.html#TauCeti.comonotoneLaw) reads every coordinate's quantile function off one uniform variable. With uniform margins it is a copula, and a copula of its own law. In two coordinates it agrees with the existing monotone quantile coupling ([`map_comonotoneLaw_fin_two`](https://taucetiproject.org/docs/TauCeti/Probability/Copula/QuantileCoupling.html#MeasureTheory.Measure.map_comonotoneLaw_fin_two)). It is the object that §2.5's characterisation of comonotonicity needs.

### Roadmap coverage

Layer 1 is partial. §1.1 is done. Searches for §1.2 (`exists_isCopula_eq_frechetLower_iff`, the lower bound is a copula exactly when `d ≤ 2`) and §1.3 (`exists_isCopula_real_Iic_eq_frechetLower`, some copula attains `W` at each point in every dimension) found nothing in the tree. In particular, nothing yet packages the countermonotone law as a copula. Layer 2 is untouched as far as its targets go. Its definitions are in place, but searches found no existence (§2.1), converse (§2.2), uniqueness for continuous margins (§2.3), invariance under monotone maps (§2.4) or comonotonicity equivalence (§2.5). Layer 3 is untouched: searches found no Hoeffding covariance identity and no PQD independence criterion. The only covariance result nearby is a covariance expansion, [`covariance_eq_integral_mul_add`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Covariance/Basic.html#TauCeti.covariance_eq_integral_mul_add).

## The frontier

- **The lower bound in dimension at most two (§1.2).** Exhibit copulas whose distribution function is `W` for `d = 0, 1, 2`. The two-coordinate case is the countermonotone law, whose distribution function is already computed. Then give the three-event contradiction for `d ≥ 3`.
- **Sklar's converse (§2.2).** Push a copula forward along the quantile functions. Inverse transform sampling and the Galois property, the same tools §1.1 used, should give `IsCopulaOf C ν` directly. It is the nearest Layer 2 target.
- **Existence of a copula (§2.1).** Build the distributional transform with one auxiliary uniform variable. The null-plateau argument for laws with atoms is the main new work.
- **Hoeffding's covariance identity (§3.1).** This is independent of Layers 1 and 2. It needs Fubini over an independent copy and the reduction to measurable versions, and the PQD independence criterion (§3.2) follows from it. It is also what MathematicalStatisticsAsymptotic's L-statistics layer is waiting on.
- **Pointwise sharpness of `W` (§1.3).** The fractional-part construction on the circle covers every dimension. It needs only `Int.fract` and the uniformity of translated fractional parts.
