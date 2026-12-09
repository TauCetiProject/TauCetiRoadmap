<!--tauceti-status:v1 {"roadmap":"LargeDeviations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"decay off the zeros (1.2); largest term, uniqueness and exponential tightness (1.3–1.5) not established here","state":"partial"},{"id":"Layer 2","remaining":"tail form of Varadhan's lemma, Laplace equivalence (2.3), exponential tilting (2.4), Bryc's lemma (2.5)","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"74753b301a251108d88f25a86f4031ab33828b5bc81d9b8254c6be4169e94cfa","roadmap":"LargeDeviations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LargeDeviations

This file documents the status of the LargeDeviations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory is under way in Layers 1 and 2. Varadhan's lemma for bounded continuous functions and the exponential Chebyshev bound on compact sets are proved, and so are the main consequences of the two bounds for the rate function. Nothing in the supplied material shows how far the transformations of Layer 3 or the three classical theorems (Cramér, Gärtner–Ellis, Sanov) have got. This is the roadmap's first report, so earlier work is visible only through declarations that recent changes touched.

### Named results

- **Varadhan's lemma, bounded form** — a large deviation principle at an inverse speed tending to zero implies the Laplace principle with the same rate, for every bounded continuous function ([`HasLDP.laplacePrinciple`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.HasLDP.laplacePrinciple)). Its lower and upper halves hold separately for lower semicontinuous functions and for upper semicontinuous functions bounded above.
- **The exponential Chebyshev upper bound on compact sets** — bounds on the exponential moments of a family of continuous functions give an upper bound on every compact set, the upper half that Cramér's, Gärtner and Ellis's and Sanov's theorems share ([`limsup_log_measure_le_of_lintegral_exp`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/ExponentialChebyshev.html#TauCeti.Probability.limsup_log_measure_le_of_lintegral_exp)).
- **The moment condition** — a finite exponential moment of `γφ` for some `γ > 1` forces Varadhan's tail condition ([`tendsto_limsup_log_setLIntegral_exp_of_moment`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.tendsto_limsup_log_setLIntegral_exp_of_moment)).
- **The limit on continuity sets** — when the infima of the rate over the interior and the closure of a set agree, the normalized log-measure of the set converges to minus that infimum ([`HasLDP.tendsto_log_measure`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/RateFunction.html#TauCeti.Probability.HasLDP.tendsto_log_measure)).
- **Normalization of the rate function** — for families of probability measures the rate has infimum zero ([`HasLDP.iInf_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/RateFunction.html#TauCeti.Probability.HasLDP.iInf_eq_zero)), and a good rate [has a zero](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/RateFunction.html#TauCeti.Probability.HasLDP.exists_eq_zero).

### Notable definitions and infrastructure

- **The Laplace principle** ([`LaplacePrinciple`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.LaplacePrinciple)) is the target of Varadhan's lemma and one side of the equivalence in 2.3. The implementation works along a filter at an inverse speed `ε`, not along sequences at a speed `a` as in the README. The Chebyshev bound is also stated in the README's speed form.
- **Attainment for good rate functions**: a good rate [attains its minimum on every nonempty closed set](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Basic.html#TauCeti.Probability.IsGoodRateFunction.exists_isMinOn), so it is [bounded away from zero](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Basic.html#TauCeti.Probability.IsGoodRateFunction.biInf_pos) on a closed set that misses its zeros. The same holds [on fibres](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Contraction.html#TauCeti.Probability.IsGoodRateFunction.exists_eq_contractedRate) where the infimum is finite, which the contraction principle needs.
- **A local criterion for the weak principle** ([`hasWeakLDP_of_forall_nhds`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Weak.html#TauCeti.Probability.hasWeakLDP_of_forall_nhds)) builds the weak principle from neighbourhood asymptotics, the neighbourhood form of the ball criterion in 1.4.

### Roadmap coverage

Layers 1 and 2 are partial. In Layer 1, 1.1 is done and 1.2 has normalization and the continuity-set limit, but the decay bound off the zeros is not yet stated as a theorem. Whether the largest-term principle (1.3), uniqueness (1.4) and the exponential-tightness results (1.5) are in place is not established here. Layer 2 has 2.1, plus 2.2 in its bounded form with the moment condition. The tail form of 2.2, the Laplace equivalence (2.3), tilting (2.4) and Bryc's lemma (2.5) have not been seen. Layers 3–6 are unassessed. A contraction file with fibrewise attainment exists, but the supplied material does not show whether the goodness of the image rate, exponential equivalence, Dawson–Gärtner or any classical theorem has been proved.

## The frontier

- **Exponential decay off the zeros (1.2)**: the positive infimum on closed sets without zeros is proved. What remains is to combine it with the upper bound to get `(a n)⁻¹ log μₙ(F) ≤ −c` eventually.
- **Varadhan's lemma, tail form (2.2)**: run the slab upper bound on `{φ ≤ M}` and use the tail condition on `{φ ≥ M}`. The moment condition is ready to feed it, and goodness of the rate is needed to control `sup (φ − I)`.
- **The Laplace principle equivalence (2.3)**: the converse direction on pseudometric spaces, using Lipschitz approximations of indicators. The forward direction is Varadhan's lemma, now proved.
- **Exponential tilting (2.4)**: the denominator is Varadhan's lemma. The numerator reuses the slab and lower-bound arguments restricted to a set.
- **Cramér's theorem (Layer 4)**: its upper bound on compact sets is now an instance of 2.1. It also needs the largest-term principle and exponential tightness (1.3–1.5), whose state is not established here.
