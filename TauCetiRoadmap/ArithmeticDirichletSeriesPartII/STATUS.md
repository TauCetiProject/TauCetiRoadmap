<!--tauceti-status:v1 {"roadmap":"ArithmeticDirichletSeriesPartII","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"monotoneUnsmoothing (§3.1) and delangeLaplace (§3.2)","state":"untouched"},{"id":"Layer 4","remaining":"delangeDirichlet, delangeDirichlet_positiveAbscissa, finiteChange_asymptotic, lowerPole_perturbation","state":"partial"},{"id":"Layer 5","remaining":"the divisor-sum count zetaPow_counting (§5.1)","state":"partial"}],"readme_sha":"0f5a16c6b2f5db758d3b9929082683e8099bde5d62077dc8063b294b4641b7da","roadmap":"ArithmeticDirichletSeriesPartII","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: ArithmeticDirichletSeriesPartII

This file documents the status of the ArithmeticDirichletSeriesPartII roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–2 are done, through the smoothed limit, the analytic core of Delange's argument. Layer 3, which removes the smoothing and states Delange's theorem, has not begun. Layers 4 and 5 are partial. The Dirichlet-series bridge and the dyadic counterexample are complete, but no counting theorem has been proved, so no asymptotic for a pole of higher order exists yet.

### Named results

- **Delange's smoothed limit** — if a function that is nonnegative almost everywhere has a Laplace transform satisfying the boundary condition at `a` for a pole of order `k + 1` with coefficient `A`, then its Delange-weighted squared-sinc smoothing is integrable at every centre and tends to `A/k!` for each positive bandwidth. Its input is the locally integrable boundary trace of the regularised remainder ([`delangeSmoothedLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Smoothed/Limit.html#TauCeti.delangeSmoothedLimit), [`regularizedBoundaryL1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Regularized.html#TauCeti.HigherPoleTauberian.regularizedBoundaryL1)).
- **The counting bridge** — at a point of absolute convergence with `Re s > 0`, the logarithmic counting function `S_c(eᵗ)` has the ordinary Laplace transform `F(s)/s`, which is where the factor `1/a` of the counting theorems comes from ([`hasLaplace_logSummatory`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/SummatoryMellin.html#TauCeti.hasLaplace_logSummatory)).
- **A local pole is not enough** — the dyadic series `∑ 2^j · 2^(−js)` has the right simple pole at `1`, but it [fails the boundary condition](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.not_poleBoundary_inv_one_sub_cexp_log_two), and its count ratio `S_c(X)/X` [has no limit](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Dyadic.html#TauCeti.HigherPoleTauberian.not_tendsto_summatory_dyadicWeight_div). Along `c · 2^j` it tends to `2^(m+1)/c`.
- **Smoothed and interval Wiener–Ikehara for complex coefficients** — at a simple pole at `1` with continuous boundary data, a Chebyshev bound gives the [smoothed asymptotic](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/WienerIkehara/Smoothed.html#TauCeti.LSeries.wienerIkehara_smoothed), and a nonnegative majorant gives the [interval form](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/WienerIkehara/Smoothed.html#TauCeti.LSeries.wienerIkehara_interval).
- **The Dirichlet series of the divisor functions** — for `Re s > 1`, the series of `d_k` sums to `ζ(s)^k` ([`LSeriesHasSum_zeta_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Zeta/Pow.html#ArithmeticFunction.LSeriesHasSum_zeta_pow)). Together with [`poleBoundary_riemannZeta_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.poleBoundary_riemannZeta_pow), this supplies every analytic input of the divisor-sum test.

### Notable definitions and infrastructure

- [`HasLaplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Basic.html#TauCeti.HasLaplace) packages absolute convergence with the value of the ordinary one-sided integral. Its API covers the rule for the transform of a derivative, the [derivative of a transform](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Basic.html#TauCeti.hasLaplace_neg_smul_deriv), the model transform of `e^(at) t^k`, and the [reading of a transform on a vertical line as a Fourier integral](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Fourier.html#TauCeti.HasLaplace.fourierIntegral_probChar_eq). Those are the tools Layers 2 and 4 needed.
- [`PoleBoundary`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.PoleBoundary) is Delange's boundary hypothesis, imposed only on the open half-plane. It comes with a product rule under which pole orders add, which is what the counting and perturbation theorems will consume.
- The kernel [`squaredSinc`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/SquaredSinc.html#TauCeti.HigherPoleTauberian.squaredSinc) and the weight [`delangeWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/DelangeWeight.html#TauCeti.HigherPoleTauberian.delangeWeight) supply the smoothing and the regularisation, and the smoothed limit is built from them. Monotone unsmoothing will reuse the kernel's concentration and the weight's slow variation.

### Roadmap coverage

Layers 0, 1 and 2 are done: both predicates and the derivative rule, the kernel and the weight, the boundary lemma, the smoothed limit, and the complex Wiener–Ikehara variants of §2.2a. The smoothed limit is stated with nonnegativity almost everywhere and no monotonicity hypothesis. Layer 3 is untouched, both the monotone unsmoothing and Delange's theorem itself. Layer 4 is partial: the Northcott instance and the §4.1 bridge have landed, but neither counting theorem (§4.2, §4.3) and neither perturbation theorem (§4.4, §4.5) has. Layer 5 is partial: §5.2 (the dyadic counterexample) is complete, and of §5.1 the series of `d_k` and the pole data for `ζ^(k+1)` are done, but the divisor-sum count `zetaPow_counting` is not.

## The frontier

- **Monotone unsmoothing (§3.1)** — pass from the smoothed limit to `α(t)/(e^(at) tᵏ) → C` for nondecreasing `α`, and derive the growth bound along the way. All its inputs are now present.
- **Delange's theorem (§3.2)** — combine `delangeSmoothedLimit` with §3.1 to get `α(t)/(e^(at) tᵏ) → A/k!`. Only §3.1 blocks it.
- **Finitely many altered coefficients (§4.4)** — this depends only on the summatory API, so it can be done now, independently of Layer 3.
- **The counting theorems (§4.2, §4.3)** — formal consequences of Delange's theorem and the §4.1 bridge, which is now proved. The lower-pole perturbation (§4.5) follows from §4.3.
- **The divisor-sum test (`zetaPow_counting`, §5.1)** — all of its analytic inputs are proved, so it needs only §4.2 and §4.4.
