<!--tauceti-status:v1 {"roadmap":"GaussianComparisonInequalities","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Gordon's inequality for tails (3.1) and for expectations (3.2)","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"toMatrix and the bounds 5.1-5.3; 5.1 needs only 2.2, while 5.2 and 5.3 wait on Gordon's 3.2","state":"untouched"}],"readme_sha":"2d6021b908b021e5520b0c63346470fe23cbff917feff01c51ba4933a541d38f","roadmap":"GaussianComparisonInequalities","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: GaussianComparisonInequalities

This file documents the status of the GaussianComparisonInequalities roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the five layers are done: Gaussian interpolation (Layer 1), Slepian's lemma with the Sudakov–Fernique inequality (Layer 2), and Sudakov's minoration (Layer 4). Gordon's min–max comparison (Layer 3) and the Gaussian-matrix bounds (Layer 5) have not begun.

### Named results

- **Slepian's lemma** — if two centred Gaussian vectors have equal variances and the increments of the first are dominated by those of the second, then for every real `τ` the probability that some coordinate of the first reaches `τ` is at most the same probability for the second ([`slepian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Slepian.html#TauCeti.Probability.slepian), TauCeti#57215).
- **The Sudakov–Fernique inequality** — if the increments `S i i + S j j − 2 S i j` of `N(0, S)` are at most those of `N(0, T)`, then the expected maximum under `N(0, S)` is at most the one under `N(0, T)`, with no hypothesis on the variances ([`Matrix.PosSemidef.sudakov_fernique`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SudakovFernique.html#Matrix.PosSemidef.sudakov_fernique)).
- **Sudakov's minoration** — a centred Gaussian vector whose increments are all at least `ε²` has expected maximum at least `c ε √(log n)` for an absolute constant `c` ([`Matrix.PosSemidef.sudakov_minoration`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SudakovMinoration.html#Matrix.PosSemidef.sudakov_minoration)).
- **The Gaussian comparison principle** — for positive semidefinite `S`, `T` and a `C²` function `f` with bounded second derivative, `∑ᵢⱼ (S − T)ᵢⱼ ∂ᵢ∂ⱼ f ≥ 0` everywhere implies `∫ f dN(0, T) ≤ ∫ f dN(0, S)`. Every comparison inequality in the roadmap runs through this principle ([`integral_le_integral_multivariateGaussian_of_sum_nonneg`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Interpolation.html#TauCeti.Probability.integral_le_integral_multivariateGaussian_of_sum_nonneg)).
- **The Gaussian interpolation formula** — `s ↦ ∫ f dN(0, sS + (1 − s)T)` has derivative `(1/2) ∑ᵢⱼ (S − T)ᵢⱼ ∫ ∂ᵢ∂ⱼ f` on `(0, 1)`, singular covariances included ([`hasDerivAt_integral_multivariateGaussian_interpolate`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Interpolation.html#TauCeti.Probability.hasDerivAt_integral_multivariateGaussian_interpolate)).

### Notable definitions and infrastructure

- **Smoothed tail indicators.** Products of smooth transition functions converge pointwise to the [indicator of an intersection of superlevel sets](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SmoothTransition.html#Real.smoothTransition.tendsto_prod_indicator), and their integrals converge to its measure. A [sign lemma](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Slepian.html#TauCeti.Probability.sum_sum_mul_iteratedFDeriv_two_prod_smoothTransition_nonneg) shows that these products meet the hypothesis of the comparison principle. This is the cutoff machinery that Gordon's tail inequality will also need.
- **The soft maximum** `β⁻¹ log ∑ e^(β xᵢ)` ([`softMaximum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.html#TauCeti.softMaximum)). It is a smooth stand-in for the maximum, with a bounded Hessian, and it turns comparisons of expectations of smooth functions into comparisons of expected maxima. The operator-norm bound will need the same step.
- **Expected maxima of independent Gaussians.** Two or more independent standard Gaussians have expected maximum [at least `1/√π`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Maximum.html#TauCeti.Probability.inv_sqrt_pi_le_integral_sup'_stdGaussian), and `n` of them have expected maximum [at least `√(log n)/110`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Maximum.html#TauCeti.Probability.sqrt_log_card_div_le_integral_sup'_stdGaussian). The minoration reduces to these bounds.

### Roadmap coverage

Layers 1, 2 and 4 are done. Layer 1 has the interpolation formula (1.1) and the comparison principle (1.2), Layer 2 has Slepian's lemma (2.1) and the Sudakov–Fernique inequality (2.2), and Layer 4 has Sudakov's minoration (4.1). Layers 3 and 5 are untouched. A search of the current tree finds neither Gordon's inequality (3.1, 3.2) nor the Gaussian-matrix `toMatrix`, the operator-norm bound, the Gaussian-width bound or the smallest-singular-value bound (5.1–5.3).

## The frontier

- **Gaussian operator norm `E‖G‖ ≤ √m + √n` (5.1)** — remains, together with the definition `toMatrix`. Its only roadmap prerequisite is 2.2, which is proved. What is left is to compare `⟨G u, v⟩` with `⟨g, u⟩ + ⟨h, v⟩` on finite subsets of the spheres, exhaust the spheres, and use the chi-mean bound `aₖ ≤ √k`.
- **Gordon's inequality for tails (3.1)** — remains. It reuses the smoothed-indicator machinery built for Slepian's lemma, now applied to the cutoff `∏ᵤ (1 − ∏ₜ h)`. That cutoff needs its own sign analysis: mixed partials are nonpositive within a row and nonnegative across rows.
- **Gordon's inequality for expectations (3.2)** — follows from 3.1 by the layer-cake formula, so it is blocked on 3.1.
- **The Gaussian-width bound (5.2)** — the bound `aₘ − w(K) ≤ E inf_{u ∈ K} ‖G u‖` is blocked on 3.2.
- **The smallest singular value (5.3)** — blocked on 5.2. It also needs the roadmap's own proof that `aₖ − √k` is nondecreasing for `k ≥ 1`, which neither source supplies.
