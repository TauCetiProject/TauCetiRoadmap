<!--tauceti-status:v1 {"roadmap":"RealZerosOfRandomPolynomials","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Edelman–Kostlan formulas 1.1 and 1.2; blocked on the Gaussian Kac–Rice formula of GaussianFieldsSupremaAndExcursions §5.4","state":"untouched"},{"id":"Layer 2","remaining":"Kac's formula (2.1) and the limit of E Nₙ − (2/π) log n (2.2); needs 1.1","state":"untouched"},{"id":"Layer 3","remaining":"Kostlan's √n (3.1) and the Shub–Smale theorem (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"constant zero density of random trigonometric sums (4.1); needs 1.1","state":"untouched"},{"id":"Layer 5","remaining":"Gaussian random power series (5.2) and the zero densities of 5.3 and 5.4","state":"partial"}],"readme_sha":"a29b6aff46bbab59c316a2f214189bfba5c396b261b120caf20caf0d45a4a0e3","roadmap":"RealZerosOfRandomPolynomials","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: RealZerosOfRandomPolynomials

This file documents the status of the RealZerosOfRandomPolynomials roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One milestone is proved: §5.1, the closure of Gaussian processes under almost sure limits, at the base of Layer 5. Gaussian random power series and their zero densities (the rest of Layer 5) have not begun. Neither have Layers 1–4, which all rest on the Gaussian Kac–Rice formula.

### Named results

- **Almost sure limits of Gaussian processes are Gaussian.** If Gaussian processes `X N` converge almost surely to `Y t` at every index `t`, then `Y` is a Gaussian process. No centring or nondegeneracy is required ([`isGaussianProcess_of_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.isGaussianProcess_of_ae_tendsto)). The vector form is [`hasGaussianLaw_of_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.hasGaussianLaw_of_ae_tendsto).
- **Limits of real Gaussian laws are Gaussian.** If the characteristic functions of `N(mₙ, vₙ)` converge pointwise to that of a measure `μ`, then the means and variances converge and `μ` is the Gaussian law with the limiting parameters ([`exists_tendsto_and_eq_gaussianReal_of_tendsto_charFun`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.exists_tendsto_and_eq_gaussianReal_of_tendsto_charFun)).

### Notable definitions and infrastructure

- **Bounded means from converging characters.** If `exp(i u mₙ)` converges for every `u` to a continuous limit equal to `1` at `0`, then `mₙ` is eventually bounded ([`exists_eventually_abs_le_of_tendsto_cexp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/CharacterLimit.html#TauCeti.exists_eventually_abs_le_of_tendsto_cexp)). This lemma is how the means are pinned down in the limit theorem.

### Roadmap coverage

Layer 5 is partial. §5.1 is done. §5.2 (almost sure convergence, Gaussianity and covariance of `∑ a k tᵏ`) is still open, and so are §5.3 (intensity `1/(π(1 − t²))` for standard normal coefficients) and §5.4 (constant intensity `1/π` for variances `1/k!`). Layers 1–4 are untouched. I searched the tree index for the Edelman–Kostlan formulas in one variable and for systems (`zeroGram`, `zeroIntensity`, `fubiniStudyPullback`), Kac's formula and its asymptotics (`kacIntensity`, `kacConstant`), Kostlan polynomials, the Shub–Smale theorem and random trigonometric sums. None of them is there. The Wishart determinant moments and the Gaussian regression residual that the routes use do exist: [`integral_rpow_det_nonsingularWishartMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wishart/Determinant.html#TauCeti.Probability.integral_rpow_det_nonsingularWishartMeasure) and [`indepFun_iff_covariance_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/IsGaussianProcess.html#ProbabilityTheory.IsGaussianProcess.indepFun_iff_covariance_eq_zero).

## The frontier

- **Gaussian random power series (§5.2).** This needs almost sure absolute convergence of `∑ a k tᵏ` on `|t| < R`, Gaussianity of the sum, and the covariance `∑ c k (s t)ᵏ`. §5.1 supplies the passage to the limit, so nothing in the roadmap blocks this step.
- **The Edelman–Kostlan formula in one variable (§1.1).** This is the key to Layers 2–4. It is blocked on the supplier's Gaussian Kac–Rice formula with marks (GaussianFieldsSupremaAndExcursions §5.4, `lintegral_encard_levelSet_gaussian`), which does not appear in the tree index.
- **Random trigonometric sums and Kostlan's `√n` (§§4.1, 3.1).** Once §1.1 holds, each of these is a short covariance computation.
- **Kac's formula and its logarithmic asymptotics (§§2.1–2.2).** These need §1.1 for the formula, then a dominated-convergence argument for `Eₙ − (2/π) log n → kacConstant`.
- **The Edelman–Kostlan formula for systems and the Shub–Smale theorem (§§1.2, 3.2).** These need the same supplier formula plus its coordinate-derivative conventions (§6.3 there). The Wishart moments they also use are already in place.
