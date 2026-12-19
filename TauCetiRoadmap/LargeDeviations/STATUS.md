<!--tauceti-status:v1 {"roadmap":"LargeDeviations","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 scaling, total mass and normalization of a principle; 1.4 ball criterion deriving lower semicontinuity of the rate","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Dawson–Gärtner for sequence spaces (3.3)","state":"partial"},{"id":"Layer 4","remaining":"differentiability of logMGF (4.1), Cramér on ℝ beyond Gaussian laws (4.3), Cramér in finite dimension (4.4), the Cramér–Chernoff limit (4.5)","state":"partial"},{"id":"Layer 5","remaining":"exposed points and the lower bound (5.2); steepness, Rockafellar's lemma and the full Gärtner–Ellis theorem (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2b451aa7f5f0b1490317b41b9073cf034e404d22d82394dedb67df2ba399eeaa","roadmap":"LargeDeviations","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: LargeDeviations

This file documents the status of the LargeDeviations roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done. Layers 1 and 3 each lack only one or two items. Cramér's theorem has its rate function and Chernoff's bound, but the theorem itself is proved only for Gaussian laws. The Gärtner–Ellis upper bound is proved, but the rest of Layer 5 is not. Sanov's theorem has not begun.

### Named results

- **The Gärtner–Ellis upper bound**: suppose the normalized log-moment generating functions of probability measures on a finite-dimensional inner product space converge to `Λ`, with `0` interior to `{Λ < ⊤}`. Then `Λ` is convex and nowhere `⊥`, its Legendre transform is a good rate, and closed sets obey the upper bound with it ([`gartnerEllis_upperBound`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/GartnerEllis.html#TauCeti.Probability.gartnerEllis_upperBound)).
- **Bryc's inverse Varadhan lemma**: take an exponentially tight family whose normalized exponential moments converge to `Λ f` for every bounded continuous `f`. It satisfies the principle with the good rate `I x = sup_f (f x − Λ f)`, on completely regular spaces whose open sets are measurable ([`IsExponentiallyTight.hasLDP_brycRate`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Bryc.html#TauCeti.Probability.IsExponentiallyTight.hasLDP_brycRate)).
- **Varadhan's lemma**: under a large deviation principle, `ε log ∫ exp (φ/ε) dμ` tends to `sup (φ − I)`. This holds for bounded continuous `φ`, and for unbounded `φ` under the tail or moment condition ([`HasLDP.tendsto_coe_mul_log_lintegral_exp`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.HasLDP.tendsto_coe_mul_log_lintegral_exp)).
- **The Laplace principle equivalence**: on a pseudo-extended-metric space with a good rate, the Laplace principle holds exactly when the large deviation principle does ([`laplacePrinciple_iff_hasLDP`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.laplacePrinciple_iff_hasLDP)).
- **The contraction principle, in both directions**: a principle with a good rate passes to continuous images ([`HasLDP.map`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Contraction.html#TauCeti.Probability.HasLDP.map)). Conversely, for an exponentially tight family, a principle for its images pulls back along a continuous injection ([`IsExponentiallyTight.hasLDP_of_map`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/InverseContraction.html#TauCeti.Probability.IsExponentiallyTight.hasLDP_of_map)).

### Notable definitions and infrastructure

- **Weak plus tight is full.** An exponentially tight family satisfying the weak principle [satisfies the full principle](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Weak.html#TauCeti.Probability.HasWeakLDP.hasLDP) with a good rate. This is the last step of every classical theorem here.
- **Upper bounds from exponential moments.** The [exponential Chebyshev bound](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/ExponentialChebyshev.html#TauCeti.Probability.limsup_log_measure_le_of_lintegral_exp) handles compact sets. In finite dimension, [exponential tightness](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/GartnerEllis.html#TauCeti.Probability.isExponentiallyTight_of_limsup_lintegral_exp_inner_le) follows from moment rates that are finite near `0`. Together they give the [closed-set bound with the Legendre rate](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/GartnerEllis.html#TauCeti.Probability.limsup_coe_mul_log_measure_le_legendreRate_of_isClosed) from a `limsup` bound alone.
- **The Cramér rate.** The extended-real [`logMGF`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#MeasureTheory.Measure.logMGF) and its Legendre transform give a convex, lower semicontinuous rate that vanishes at the mean. It is good in finite dimension when exponential moments are finite near zero.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 1** is done except for two items. The first is the ball criterion of 1.4: a [local criterion](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Weak.html#TauCeti.Probability.hasWeakLDP_of_forall_nhds) exists, but it assumes lower semicontinuity of the rate instead of deriving it. The second is the scaling, total-mass and normalization item that the README now lists in 1.2. Almost-sure convergence to the zeros of the rate, the other new item, [is proved](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/RateFunction.html#TauCeti.Probability.HasLDP.ae_tendsto_of_hasLaw).
- **Layer 3** is done except Dawson–Gärtner (3.3).
- **Layer 4** is partial. 4.1 is done except the differentiability of `logMGF`, and [Chernoff's bound](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Chernoff.html#MeasureTheory.Measure.log_sampleMeanLaw_Ici_le) (4.2) is done. 4.3 is proved only for [Gaussian laws](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Gaussian.html#ProbabilityTheory.iIndepFun.hasLDP_map_sum_range_div_of_hasLaw_gaussianReal), and 4.4 and 4.5 have not landed.
- **Layer 5** is partial: 5.1 is done, and 5.2 and 5.3 are not. The tree index has no exposed points of functions and no steepness predicate.
- **Layer 6** is untouched. The tree index has no empirical laws, method of types or Sanov principle.

## The frontier

- **The Gärtner–Ellis lower bound (5.2)**: this needs the predicate for exposed points and the tilting argument. Both of its prerequisites are in place: decay off the zeros of a good rate (1.2) and the upper bound 5.1, applied to the tilted family.
- **Cramér's theorem in finite dimension (4.4)**: for sample means the log-moments [scale exactly](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#MeasureTheory.Measure.logMGF_sampleMeanLaw_smul). The Gärtner–Ellis tightness and closed-set lemmas should therefore give the upper half, though it is not yet stated. The tilting lower bound and the differentiability of `logMGF` (4.1) remain.
- **Cramér's theorem on `ℝ` (4.3)** for every law: the upper bound needs Chernoff's bound together with its mirror image. The lower bound needs tilting, the weak law and truncation. The Cramér–Chernoff limit (4.5) follows from it.
- **Sanov's theorem for a finite alphabet (6.1)**: the largest-term principle it needs is done, but the method of types has not begun.
- **Scaling and normalization (1.2)**: what remains is rescaling a principle by masses `cₙ` and the total-mass limit for a general principle. The total-mass limit exists only [under the Laplace principle](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.LaplacePrinciple.tendsto_log_measure_univ).
