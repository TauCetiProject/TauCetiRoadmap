<!--tauceti-status:v1 {"roadmap":"LocalLimitTheorems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"5bfe220fba09f4cef26fe469cada185cb36a54b39f8e7bb7a0235ad29087f3d3","roadmap":"LocalLimitTheorems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LocalLimitTheorems

This file documents the status of the LocalLimitTheorems roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All five headline theorems are proved, and each holds in the form the README states, with no moment hypothesis where it asks for none. They are Gnedenko's two local limit theorems, the lattice theorem for real laws of any span, the local de Moivre–Laplace theorem and the smoothing condition.

### Named results

- **Gnedenko's lattice local limit theorem** — for independent identically distributed integer summands whose law has maximal span one, √n · P(Sₙ = k) minus the normal density at (k − nm)/√n tends to 0 uniformly in k; with an infinite second moment this says √n · P(Sₙ = k) → 0. A converse shows that the span hypothesis cannot be dropped: [`localLimit_lattice`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Lattice.html#TauCeti.Probability.localLimit_lattice), [`hasMaximalSpanOne_of_localLimit_lattice`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Lattice.html#TauCeti.Probability.hasMaximalSpanOne_of_localLimit_lattice).
- **The lattice local limit theorem for real lattice laws** — for real summands carried by b + hℤ with maximal span h, (√n/h) · P(Sₙ = nb + hk) approaches the normal density uniformly in k, with no moment assumed: [`localLimit_lattice_real`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/RealLattice.html#TauCeti.Probability.localLimit_lattice_real).
- **The local de Moivre–Laplace theorem** — for 0 < p < 1, the ratio of P(Bin(n, p) = k) to the normal density with mean np and variance np(1 − p) tends to 1 uniformly on |k − np| ≤ A√n: [`binomial_localLimit_ratio`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/DeMoivreLaplace.html#TauCeti.Probability.binomial_localLimit_ratio).
- **The smoothing condition** — some power |φ|^ν of the characteristic function is integrable if and only if some partial sum has a bounded density: [`exists_integrable_norm_charFun_pow_iff`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Smoothing.html#TauCeti.Probability.exists_integrable_norm_charFun_pow_iff).
- **Gnedenko's local limit theorem for densities** — under the smoothing condition, the normalized sums have densities given by Fourier inversion for n ≥ ν, and these converge uniformly to the normal density, or to 0 when the second moment is infinite: [`localLimit_density`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Density.html#TauCeti.Probability.localLimit_density).

### Notable definitions and infrastructure

- **Maximal span one** — a measure on ℤ is carried by no coset b + hℤ with h ≥ 2. This is the hypothesis of the lattice theorem. It is characterised by |φ(t)| < 1 away from 2πℤ, and real lattice laws reduce to it by an affine change of variable: [`HasMaximalSpanOne`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpan/One.html#MeasureTheory.Measure.HasMaximalSpanOne).
- **Cramér's condition** — the characteristic function stays below some constant c < 1 away from the origin. Its strong form, deduced from φ → 0 at infinity together with a Riemann–Lebesgue lemma for absolutely continuous laws, bounds the outer range in the density theorem: [`SatisfiesCramerCondition`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Cramer.html#MeasureTheory.Measure.SatisfiesCramerCondition), [`exists_lt_one_forall_norm_charFun_le_of_tendsto_cocompact`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Cramer.html#MeasureTheory.Measure.exists_lt_one_forall_norm_charFun_le_of_tendsto_cocompact).
- **The modulus estimate for an infinite second moment** — for a law on ℝ with infinite second moment, (1 − |φ(t)|²)/t² → ∞ as t → 0. This drives the moment-free case of both of Gnedenko's theorems: [`tendsto_one_sub_norm_charFun_sq_div_sq_atTop`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Modulus.html#TauCeti.tendsto_one_sub_norm_charFun_sq_div_sq_atTop).

### Roadmap coverage

All three layers are done. Layer 1 covers maximal span one, the characteristic-function criterion, inversion on the integers, Gnedenko's lattice theorem in both moment cases, and its form for real lattice laws of any span. The last of these is now moment-free, so the finite-variance restriction noted earlier no longer applies. Layer 2 holds the local de Moivre–Laplace theorem and the fair-coin corollary. Layer 3 holds the smoothing condition and Gnedenko's local limit theorem for densities, in both moment cases.

## The frontier

- **No roadmap milestone remains open.** Every target the README owns has a proved statement in the tree.
- **Downstream use: recurrence of the simple random walk.** The README names this as a consumer of the fair-coin corollary, through the divergence of ∑ P(S₂ₙ = 0). A search of the tree index found no recurrence theorem for the simple random walk. The README places recurrence theory outside this roadmap's scope, so this is work for a consuming roadmap, not a gap here.
