<!--tauceti-status:v1 {"roadmap":"ArithmeticDirichletSeriesPartII","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the counting theorems delangeDirichlet (§4.2) and delangeDirichlet_positiveAbscissa (§4.3); §4.5 with the majorant's bound derived from a lower-order pole","state":"partial"},{"id":"Layer 5","remaining":"the divisor-sum count zetaPow_counting (§5.1), which needs §4.2","state":"partial"}],"readme_sha":"0f5a16c6b2f5db758d3b9929082683e8099bde5d62077dc8063b294b4641b7da","roadmap":"ArithmeticDirichletSeriesPartII","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: ArithmeticDirichletSeriesPartII

This file documents the status of the ArithmeticDirichletSeriesPartII roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 are done, so Delange's Tauberian theorem for poles of integer order is proved for Laplace transforms. Layers 4 and 5 are partial. The bridge, the finite-change theorem and a growth-bound form of the perturbation theorem exist, but no counting theorem for Dirichlet series has been proved yet, and so neither has the divisor-sum test.

### Named results

- **Delange's theorem** — if `α` is nonnegative and nondecreasing, and its Laplace transform satisfies the boundary condition at `a` for a pole of order `k + 1` with leading coefficient `A`, then `α(t)/(e^(at) tᵏ) → A/k!` ([`delangeLaplace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Unsmoothing.html#TauCeti.HigherPoleTauberian.delangeLaplace)).
- **Delange's smoothed limit** — under the same transform hypotheses, with nonnegativity almost everywhere and no monotonicity, the Delange-weighted squared-sinc smoothing tends to `A/k!` at every positive bandwidth. This is the analytic core of the proof ([`delangeSmoothedLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Smoothed/Limit.html#TauCeti.delangeSmoothedLimit)).
- **Monotone unsmoothing** — for nondecreasing `α`, smoothed limits at every bandwidth give a limit of `α(t)/(e^(at) tᵏ)` itself. This step uses no transform or boundary hypothesis ([`monotoneUnsmoothing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Unsmoothing.html#TauCeti.HigherPoleTauberian.monotoneUnsmoothing)).
- **The counting bridge** — at a point of absolute convergence with `Re s > 0`, the logarithmic counting function `S_c(eᵗ)` has ordinary Laplace transform `F(s)/s`. This is where the factor `1/a` in the counting theorems comes from ([`hasLaplace_logSummatory`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Summatory/Mellin.html#TauCeti.hasLaplace_logSummatory), with a [real-coefficient form](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Summatory/Mellin.html#TauCeti.hasLaplace_logSummatory_ofReal)).
- **A local pole is not enough** — the dyadic series has the correct simple pole at `1` but [fails the boundary condition](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.not_poleBoundary_inv_one_sub_cexp_log_two), and its count ratio `S_c(X)/X` [has no limit](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Dyadic.html#TauCeti.HigherPoleTauberian.not_tendsto_summatory_dyadicWeight_div).

### Notable definitions and infrastructure

- [`HasLaplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Basic.html#TauCeti.HasLaplace) and [`PoleBoundary`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.PoleBoundary) are the roadmap's two standing hypotheses: absolute convergence of the one-sided integral, and Delange's boundary condition on the open half-plane. `PoleBoundary` has a product rule under which pole orders add, and the counting theorems will consume it.
- The kernel [`squaredSinc`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/SquaredSinc.html#TauCeti.HigherPoleTauberian.squaredSinc) and the weight [`delangeWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/DelangeWeight.html#TauCeti.HigherPoleTauberian.delangeWeight) do the smoothing and the regularisation. The kernel's quantitative concentration and the weight's slow variation are what unsmoothing uses.
- The summatory perturbation API removes unwanted terms from a count. [Finitely many changed coefficients](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Summatory/Asymptotics.html#TauCeti.LSeries.tendsto_summatory_div_rpow_mul_log_pow_of_eventuallyEq) leave the normalised limit unchanged. So does a signed change [dominated by a majorant of lower logarithmic order](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Perturbation.html#TauCeti.tendsto_summatory_div_rpow_mul_log_pow_of_abs_sub_le).

### Roadmap coverage

Layers 0–3 are done. That covers both predicates and their calculus, the kernel and the weight, the boundary lemma and the smoothed limit, the complex Wiener–Ikehara variants of §2.2a, monotone unsmoothing and Delange's theorem. Layer 4 is partial. The Northcott instance, the §4.1 bridge and §4.4 (finitely many altered coefficients) are done. §4.5 exists only with the lower-order growth of the majorant as a hypothesis, not derived from a lower-order pole. Neither counting theorem, §4.2 or §4.3, has landed. Layer 5 is partial. The dyadic counterexample (§5.2), the series of `d_k` and the pole data for `ζ^(k+1)` are done, but the divisor-sum count `zetaPow_counting` is not.

## The frontier

- **Counting at abscissa one (`delangeDirichlet`, §4.2)** — apply Delange's theorem to `S_c(eᵗ)` through the bridge and division by `s`, then substitute `t = log X`. Every input is now proved.
- **Counting at a positive abscissa (`delangeDirichlet_positiveAbscissa`, §4.3)** — the same argument on `Re s > a`, which gives the extra factor `1/a`. Every input is proved.
- **The divisor-sum test (`zetaPow_counting`, §5.1)** — `∑_{n≤X} d_(k+1)(n)/(X (log X)ᵏ) → 1/k!`. The series and pole data are in place, so only §4.2 blocks it.
- **Lower-pole perturbation in the roadmap's form (§4.5)** — derive the majorant's bound `S_b(X) = O(X^a (log X)^l)` from its pole of order `l + 1` using §4.3, and feed it to the existing growth-bound theorem.
