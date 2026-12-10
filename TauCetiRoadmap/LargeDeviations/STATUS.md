<!--tauceti-status:v1 {"roadmap":"LargeDeviations","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"decay off the zeros (1.2); largest term (1.3), uniqueness and ball criterion (1.4), compact-to-closed and weak-plus-tight (1.5) not established here","state":"partial"},{"id":"Layer 2","remaining":"Bryc's inverse Varadhan lemma (2.5)","state":"partial"},{"id":"Layer 3","remaining":"goodness of the image rate (3.1), exponential equivalence (3.2) and Dawson–Gärtner (3.3) not established here","state":"partial"},{"id":"Layer 4","remaining":"differentiability of logMGF, the Cramér–Chernoff limit, Cramér's theorem on ℝ (4.3) and in finite dimension (4.4)","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"74753b301a251108d88f25a86f4031ab33828b5bc81d9b8254c6be4169e94cfa","roadmap":"LargeDeviations","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: LargeDeviations

This file documents the status of the LargeDeviations roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, which relates the principle to exponential moments, is done except for Bryc's lemma. Cramér's theorem has its rate function and Chernoff's bound but not the theorem itself. Layers 1 and 3 are partial. Nothing in the supplied material shows work on the Gärtner–Ellis or Sanov theorems.

### Named results

- **Varadhan's lemma** — under a large deviation principle, `ε log ∫ exp (φ/ε) dμ` tends to `sup (φ − I)`. This is proved for bounded continuous `φ` ([`HasLDP.laplacePrinciple`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.HasLDP.laplacePrinciple)), for continuous `φ` under the tail condition ([`HasLDP.tendsto_coe_mul_log_lintegral_exp`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.HasLDP.tendsto_coe_mul_log_lintegral_exp)), and under the moment condition ([`HasLDP.tendsto_coe_mul_log_lintegral_exp_of_moment`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.HasLDP.tendsto_coe_mul_log_lintegral_exp_of_moment)).
- **The Laplace principle equivalence** — on a pseudo-extended-metric space, with a good rate and an inverse speed tending to zero, the Laplace principle holds exactly when the large deviation principle does ([`laplacePrinciple_iff_hasLDP`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.laplacePrinciple_iff_hasLDP)).
- **Exponential tilting** — tilting a family by `F` gives a principle with rate `I − F + sup (F − I)`, assuming `I` is finite somewhere ([`HasLDP.tilted`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Tilted.html#TauCeti.Probability.HasLDP.tilted)).
- **The inverse contraction principle** — if an exponentially tight family has images under a continuous injection that satisfy a principle with rate `J`, then the family satisfies the principle with the good rate `J ∘ f` ([`IsExponentiallyTight.hasLDP_of_map`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/InverseContraction.html#TauCeti.Probability.IsExponentiallyTight.hasLDP_of_map)).
- **Chernoff's bound** — on the real line, for `x` at least the mean, `(n+1)⁻¹ log P(X̄ₙ ≥ x)` is at most minus the Cramér rate at `x`, for every `n` and not only in the limit ([`log_sampleMeanLaw_Ici_le`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Chernoff.html#MeasureTheory.Measure.log_sampleMeanLaw_Ici_le)).

### Notable definitions and infrastructure

- **The Cramér rate.** The extended-real [`logMGF`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#MeasureTheory.Measure.logMGF) and its Legendre transform [`legendreRate`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#TauCeti.Probability.legendreRate) give a convex, lower semicontinuous rate that vanishes at the mean. In finite dimension it is [good](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#MeasureTheory.Measure.isGoodRateFunction_legendreRate_logMGF) when exponential moments are finite near zero. Together with the exact scaling identity [`logMGF_sampleMeanLaw_smul`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#MeasureTheory.Measure.logMGF_sampleMeanLaw_smul), this is everything Layer 4 asks of 4.1 except differentiability.
- **The exponential Chebyshev upper bound on compact sets** ([`limsup_log_measure_le_of_lintegral_exp`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/ExponentialChebyshev.html#TauCeti.Probability.limsup_log_measure_le_of_lintegral_exp)) turns bounds on exponential moments into compact upper bounds. It is the shared upper half of Cramér's theorem in finite dimension, of Gärtner and Ellis's theorem, of Sanov's theorem and of Bryc's lemma.
- **Polish spaces force tightness.** A principle on a Polish space [is exponentially tight](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Polish.html#TauCeti.Probability.HasLDP.isExponentiallyTight), along any filter coarser than the cofinite one. This supplies the tightness hypothesis that inverse contraction and the transfer results of Layer 3 consume.

### Roadmap coverage

- **Layer 2** has 2.1–2.4 done: the Chebyshev bound, every form of Varadhan's lemma, the Laplace equivalence and tilting. Bryc's lemma (2.5) remains.
- **Layer 1** is partial. 1.1 is done. 1.2 has normalization and the continuity-set limit, but not decay off the zeros. 1.5 has its Polish-space converse. The largest-term principle (1.3), uniqueness and the ball criterion (1.4), and the compact-to-closed and weak-plus-tight results of 1.5 are not established here.
- **Layer 3** is partial. Inverse contraction is done. Goodness of the image rate, exponential equivalence and Dawson–Gärtner are not established here. A module on exponential equivalence exists, but the supplied material does not show what it proves.
- **Layer 4** is partial. 4.1 is done except differentiability, and 4.2 has Chernoff's bound but not the Cramér–Chernoff limit. 4.3 and 4.4 have not landed.
- **Layers 5 and 6** are unassessed.

## The frontier

- **Cramér's theorem on `ℝ` (4.3)**: the upper bound needs Chernoff's bound and its mirror image. When the mean is not finite it needs the Markov step, which [`sampleMeanLaw_Ici_mul_le`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Chernoff.html#MeasureTheory.Measure.sampleMeanLaw_Ici_mul_le) supplies without integrability. The lower bound, by tilting, the weak law and truncation, is still to do. The Cramér–Chernoff limit of 4.2 then follows.
- **Bryc's lemma (2.5)**: the last item in Layer 2. Its upper bound is the Chebyshev bound, which is done. It also uses the weak-plus-tight passage of 1.5, which is not established here.
- **Cramér's theorem in finite dimension (4.4)**: the compact upper bound is the Chebyshev bound fed by `logMGF_sampleMeanLaw_smul`. Exponential tightness, via coordinatewise Chernoff, and 4.3 remain.
- **Exponential decay off the zeros (1.2)**: the positive infimum on closed sets without zeros is proved. What remains is to combine it with the upper bound.
- **The rest of Layer 3**: goodness of the image rate under contraction, transfer along exponential equivalence, and Dawson–Gärtner for sequence spaces.
