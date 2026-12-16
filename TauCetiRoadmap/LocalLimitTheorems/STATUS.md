<!--tauceti-status:v1 {"roadmap":"LocalLimitTheorems","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5 for real lattice laws with an infinite second moment; only the square-integrable case is proved","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 Gnedenko's local limit theorem for densities","state":"partial"}],"readme_sha":"5bfe220fba09f4cef26fe469cada185cb36a54b39f8e7bb7a0235ad29087f3d3","roadmap":"LocalLimitTheorems","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: LocalLimitTheorems

This file documents the status of the LocalLimitTheorems roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Gnedenko's lattice local limit theorem is proved in full, with no moment hypothesis, and the de Moivre–Laplace layer is complete. Two theorems are still partial or missing. The real-lattice form of the lattice theorem is proved only with a finite variance. In the layer on densities the smoothing condition is proved, but Gnedenko's local limit theorem for densities is not.

### Named results

- **Gnedenko's lattice local limit theorem** — for independent identically distributed integer summands whose law has maximal span one, √n · P(Sₙ = k) − n_σ²((k − nm)/√n) → 0 uniformly in k. When the second moment is infinite this says √n · P(Sₙ = k) → 0 uniformly: [`localLimit_lattice`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Lattice.html#TauCeti.Probability.localLimit_lattice), with the two cases separately as [`localLimit_lattice_of_memLp`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Lattice.html#TauCeti.Probability.localLimit_lattice_of_memLp) and [`localLimit_lattice_of_not_memLp`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Lattice.html#TauCeti.Probability.localLimit_lattice_of_not_memLp).
- **The lattice local limit theorem for real lattice laws, finite variance** — for square-integrable real summands carried by b + hℤ and by no coset of larger span, (√n/h) · P(Sₙ = nb + hk) approaches the normal density uniformly in k: [`localLimit_lattice_real_of_memLp`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/RealLattice.html#TauCeti.Probability.localLimit_lattice_real_of_memLp).
- **The local de Moivre–Laplace theorem** — for 0 < p < 1, P(Bin(n, p) = k) divided by the normal density with mean np and variance np(1 − p) tends to 1 uniformly on |k − np| ≤ A√n: [`binomial_localLimit_ratio`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/DeMoivreLaplace.html#TauCeti.Probability.binomial_localLimit_ratio). The fair-coin corollary √(πn) · P(Bin(2n, 1/2) = n + kₙ) → exp(−x²/2) is [`tendsto_sqrt_mul_map_cast_binomial_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/DeMoivreLaplace.html#TauCeti.Probability.tendsto_sqrt_mul_map_cast_binomial_two_mul).
- **The smoothing condition** — some power |φ|^ν of the characteristic function of a summand is integrable if and only if some partial sum has a bounded measurable density: [`exists_integrable_norm_charFun_pow_iff`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Smoothing.html#TauCeti.Probability.exists_integrable_norm_charFun_pow_iff).
- **Fourier inversion on the integers** — the mass of a finite measure on ℤ at k is the k-th Fourier coefficient of its characteristic function over [−π, π]: [`measureReal_singleton_eq_integral_charFun_map_intCast`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Int.html#MeasureTheory.measureReal_singleton_eq_integral_charFun_map_intCast).

### Notable definitions and infrastructure

- **Maximal span one** — a measure on ℤ carried by no coset b + hℤ with h ≥ 2. This is the hypothesis of the lattice theorem. It comes with a characteristic-function criterion, |φ(t)| < 1 off 2πℤ, and the real-lattice form reaches it through the map x ↦ ⌊(x − b)/h⌋: [`HasMaximalSpanOne`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpanOne.html#MeasureTheory.Measure.HasMaximalSpanOne).
- **The modulus estimate for an infinite second moment** — for a probability law on ℝ with infinite second moment, (1 − |φ(t)|²)/t² → ∞ as t → 0. This drives the moment-free case of the lattice theorem, and it is stated for laws on the line, so the density theorem can use it: [`tendsto_one_sub_norm_charFun_sq_div_sq_atTop`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Modulus.html#TauCeti.tendsto_one_sub_norm_charFun_sq_div_sq_atTop).
- **Plancherel for characteristic functions** — a law with a square-integrable density has a square-integrable characteristic function. This is the converse direction of the smoothing condition: [`memLp_charFun_withDensity_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/WithDensity.html#MeasureTheory.memLp_charFun_withDensity_two).

### Roadmap coverage

Layer 2 is done: the local de Moivre–Laplace theorem (2.1) and the fair-coin corollary (2.2). Layer 1 is done except for one case of 1.5. Items 1.1–1.4 are proved, including Gnedenko's lattice theorem with and without a finite second moment. Item 1.5, real lattice laws of any span, is proved only for square-integrable summands. The roadmap states it with no moment hypothesis, and the infinite-second-moment case has not landed. Layer 3 is partial: the smoothing condition (3.1) is proved, and Gnedenko's local limit theorem for densities (3.2) is not.

## The frontier

- **Real lattice laws with an infinite second moment (rest of 1.5).** The statement still needed is that (√n/h) · P(Sₙ = nb + hk) → 0 uniformly in k when X 0 is not square integrable. The affine change of variable to integer summands, the floor map onto a law of maximal span one, and the integer case [`localLimit_lattice_of_not_memLp`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/Lattice.html#TauCeti.Probability.localLimit_lattice_of_not_memLp) are in place; what remains is to combine them into the moment-free `localLimit_lattice_real`.
- **Gnedenko's local limit theorem for densities (3.2).** Its prerequisite 3.1 is proved, and the window estimates of the lattice proof are stated for a general measurable function. Those estimates are dominated convergence on a central window and the bound for an infinite second moment. What remains:
  - show that the normalized sum has `charFunDensity` as its density for n ≥ ν;
  - bound |φ| by some η < 1 away from the origin, by the Riemann–Lebesgue lemma and the argument of 1.2 on the line;
  - assemble the uniform estimate in both moment cases.
