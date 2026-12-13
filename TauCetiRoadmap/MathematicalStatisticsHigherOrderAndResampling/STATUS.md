<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rest of 1.1 (TV bound, rational sup, invariance, jump bound); bounded Lipschitz distance (1.2); conditional convergence in law (1.3)","state":"partial"},{"id":"Layer 2","remaining":"Fourier–Stieltjes transforms; Esseen's inequality in characteristic-function form (2.2); Berry–Esseen and its sharpness (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"13c8d02e8935264612de859678b0e2e1c97c2dbda8dabeab261ec6b6c219b883","roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: MathematicalStatisticsHigherOrderAndResampling

This file documents the status of the MathematicalStatisticsHigherOrderAndResampling roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Pólya's theorem in Layer 1 is proved, and Layer 2 has its Pólya density and the real-variable half of Esseen's smoothing inequality. The rest of Layer 1 is open, as are the Fourier form of the smoothing inequality and Berry–Esseen. Nothing has landed for Layers 3–9: lattice laws, Edgeworth and saddlepoint expansions, the bootstrap and its relatives, second-order accuracy, and Čencov's theorem.

### Named results

- **Pólya's theorem**: if the limiting law on ℝ has a continuous distribution function, then weak convergence of probability measures along a countably generated filter is equivalent to convergence in the Kolmogorov distance ([`tendsto_kolmogorovDist_iff_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#MeasureTheory.ProbabilityMeasure.tendsto_kolmogorovDist_iff_tendsto)). The direction from Kolmogorov convergence to weak convergence holds for every limit ([`tendsto_of_tendsto_kolmogorovDist`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#MeasureTheory.ProbabilityMeasure.tendsto_of_tendsto_kolmogorovDist)).
- **Kolmogorov distance and pointwise convergence**: when the limit has a continuous distribution function, convergence in the Kolmogorov distance is the same as pointwise convergence of distribution functions ([`tendsto_kolmogorovDist_iff_forall_tendsto_cdf`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#ProbabilityTheory.tendsto_kolmogorovDist_iff_forall_tendsto_cdf)).
- **The Pólya density**: for `L > 0`, `(1 - cos Lx)/(πLx²)` is a probability density on ℝ whose characteristic function is the triangle `(1 - |t|/L)⁺`, and its mass outside `[-a, a]` is at most `4/(πLa)`. This is exactly the roadmap's 2.1 headline ([`polya_density_charFun_tail`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Polya.html#TauCeti.Probability.polya_density_charFun_tail)).
- **The smoothing lemma**: suppose `Δ` is bounded and `Δ + m·x` is monotone. If the convolution of `Δ` with the Pólya law of parameter `L` stays within `c` everywhere, then `|Δ| ≤ 2c + 24m/(πL)` ([`abs_le_of_abs_integral_polyaMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Smoothing.html#TauCeti.Probability.abs_le_of_abs_integral_polyaMeasure_le)). Its [form for distribution functions](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Smoothing.html#TauCeti.Probability.abs_cdf_sub_integral_Iic_le_of_abs_integral_polyaMeasure_le) takes `Δ(x) = cdf P x - ∫_{-∞}^x g` with `|g| ≤ m`. This is the concentration half of Esseen's inequality, and it carries the roadmap's constant `24/π`.

### Notable definitions and infrastructure

- **The finite-grid lemma**: against a law with continuous distribution function, agreement of distribution functions on finitely many points controls the whole Kolmogorov supremum ([`exists_finset_kolmogorovDist_le_add`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#ProbabilityTheory.exists_finset_kolmogorovDist_le_add)). It is the key step in proving Pólya's theorem, and it can be used on its own.
- **The Pólya law** as a probability measure ([`polyaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Polya.html#TauCeti.Probability.polyaMeasure)). It is invariant under `x ↦ -x` and has the tail bound above, which makes it the smoothing kernel for every quantitative bound in Layers 2 and 4.

### Roadmap coverage

Layer 1 is partial. In 1.1, Pólya's theorem is done, but the evidence shows nothing yet for the bound by half the total variation distance, the reduction to rational points, invariance, or the jump bound. Sections 1.2 (the bounded Lipschitz distance and its uniform modulus) and 1.3 (conditional convergence in law and its Kolmogorov form) are untouched. Layer 2 is partial. In 2.1, the Pólya density is done, but the Fourier–Stieltjes transform and its Hermite rule are not. In 2.2, only the real-variable smoothing lemma is in: the inequality with the characteristic-function integral over `[-T, T]` has not been proved. Section 2.3 (Berry–Esseen, its i.i.d. form and sharpness) is untouched. Layers 3–9 are untouched.

## The frontier

- **Esseen's smoothing inequality (2.2)**: the smoothing lemma already gives the bound once the Pólya-smoothed difference is controlled. What remains is to bound that smoothed difference by `π⁻¹ ∫_{-T}^{T} |charFun P - ĝ|/|t|`. This needs the Fourier–Stieltjes transform of 2.1 and the signed corollary of Tau Ceti's Fourier inversion theorem that the README describes.
- **Berry–Esseen (2.3)**: this follows from the smoothing inequality with `g = φ` and a third-order Taylor bound on characteristic functions. Its sharpness statement also needs the jump bound of 1.1.
- **The rest of 1.1**: the bound by half the total variation distance, the supremum over rational points, affine and monotone invariance, and the jump bound. Each has a short proof from Mathlib's `cdf`.
- **The bounded Lipschitz distance and conditional convergence (1.2, 1.3)**: this covers the definition and metric properties of the distance, the uniform modulus on ℝ, and the Kolmogorov form of the two modes of conditional convergence. Pólya's theorem, which 1.3 needs, is available.
- **Čencov's theorem (Layer 9)**: it does not depend on Layers 1–8, since it is finite-dimensional linear algebra on the probability simplices, so it can start at any time.
