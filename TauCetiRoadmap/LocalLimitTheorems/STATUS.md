<!--tauceti-status:v1 {"roadmap":"LocalLimitTheorems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4 Gnedenko's lattice local limit theorem (finite and infinite second moment) and 1.5 its form for real lattice laws of any span","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"5bfe220fba09f4cef26fe469cada185cb36a54b39f8e7bb7a0235ad29087f3d3","roadmap":"LocalLimitTheorems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LocalLimitTheorems

This file documents the status of the LocalLimitTheorems roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groundwork for Gnedenko's lattice local limit theorem is in place: integer laws of maximal span one, their characterization by the characteristic function, and Fourier inversion on the integers (steps 1.1–1.3). None of the roadmap's five headline theorems is proved yet, and Layers 2 and 3 have not begun.

### Named results

- **Fourier inversion on the integers** — the mass of a finite measure on ℤ at k is the k-th Fourier coefficient of its characteristic function over [−π, π] (Durrett, Exercise 3.3.2): [`measureReal_singleton_eq_integral_charFun_map_intCast`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Int.html#MeasureTheory.measureReal_singleton_eq_integral_charFun_map_intCast).
- **Inversion for independent integer sums** — for independent summands distributed as X 0, P(Sₙ = k) = (2π)⁻¹ ∫_{−π}^{π} exp(−itk) φ(t)ⁿ dt, the starting identity of the proof of the lattice theorem: [`iIndepFun.measureReal_sum_range_eq_integral_charFun_pow`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/IntInversion.html#ProbabilityTheory.iIndepFun.measureReal_sum_range_eq_integral_charFun_pow).
- **The characteristic-function criterion for maximal span one** — a probability law on ℤ has maximal span one if and only if |φ(t)| < 1 at every t outside 2πℤ, the integer case of Durrett's Theorem 3.5.2: [`hasMaximalSpanOne_iff_norm_charFun_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/CharFun.html#MeasureTheory.Measure.hasMaximalSpanOne_iff_norm_charFun_lt_one).

### Notable definitions and infrastructure

- **Maximal span one** — a measure on ℤ gives positive mass to the complement of every coset b + hℤ with h ≥ 2. Equivalently the differences of its atoms generate ℤ, so it excludes the Rademacher law and point masses, and a law with this property and finite second moment has positive variance, the nondegeneracy the Taylor step of the lattice theorem needs: [`HasMaximalSpanOne`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpanOne.html#MeasureTheory.Measure.HasMaximalSpanOne).
- **Uniform separation from modulus one** — for every δ > 0 the characteristic function of such a law is bounded by some η < 1 on δ ≤ |t| ≤ π, which is exactly what makes the outer piece of the inversion integral decay like √n ηⁿ: [`exists_lt_one_forall_norm_charFun_le_of_le_abs`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/CharFun.html#MeasureTheory.Measure.HasMaximalSpanOne.exists_lt_one_forall_norm_charFun_le_of_le_abs).
- **The Bernoulli case** — a two-point law on ℤ has maximal span one exactly when its atoms are consecutive and 0 < p < 1, the fact Layer 2 will feed into the lattice theorem: [`hasMaximalSpanOne_bernoulliMeasure_iff`](https://taucetiproject.org/docs/TauCeti/Probability/LocalLimit/MaximalSpanOne.html#MeasureTheory.Measure.hasMaximalSpanOne_bernoulliMeasure_iff).

### Roadmap coverage

Layer 1 is partial: 1.1 (maximal span one, its characterization by differences, never a point mass, positive variance), 1.2 (the characteristic-function criterion) and 1.3 (inversion on the integers) are done, while 1.4, Gnedenko's lattice local limit theorem, and 1.5, its form for real lattice laws of any span, are not. Layer 2 (the local de Moivre–Laplace theorem and the fair-coin corollary) and Layer 3 (the smoothing condition and the local limit theorem for densities) are untouched.

## The frontier

- **Gnedenko's lattice local limit theorem (1.4).** All its listed prerequisites are now proved; what remains is the analytic estimate: compare ψ(u/√n)ⁿ with exp(−σ²u²/2) on |u| ≤ A by the characteristic-function step of the central limit theorem, on A ≤ |u| ≤ δ√n by the Taylor bound |ψ(v)| ≤ exp(−σ²v²/4), and on the outer range by the separation bound above, and then treat the infinite-second-moment case through Fatou's lemma applied to the symmetrized law.
- **Real lattice laws of any span (1.5).** An affine change of variable Y = (X − b)/h reducing to 1.4; blocked only on 1.4.
- **The local de Moivre–Laplace theorem (2.1).** Apply 1.4 to Bernoulli summands on an infinite product space and rescale the normal density on the window |k − np| ≤ A√n; the maximal-span-one input for Bernoulli laws is already proved. Blocked on 1.4 unless the Stirling route is taken instead.
- **The smoothing condition (3.1).** Independent of Layer 1: the forward direction comes from Tau Ceti's inversion theorem for laws with integrable characteristic function, the converse from Plancherel's theorem. Nothing has landed.
- **Gnedenko's local limit theorem for densities (3.2).** Follows 3.1, repeating on the line the arguments of 1.2 and of the infinite-moment case of 1.4, with the Riemann–Lebesgue lemma supplying the bound away from one at infinity.
