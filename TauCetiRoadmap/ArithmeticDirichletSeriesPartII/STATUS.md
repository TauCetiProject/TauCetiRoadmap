<!--tauceti-status:v1 {"roadmap":"ArithmeticDirichletSeriesPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.5 with the majorant's bound derived from a lower-order pole via §4.3; optionally a named §4.2 corollary (the a = 1 case of §4.3)","state":"partial"},{"id":"Layer 5","state":"done"}],"readme_sha":"e3e80a38436f387e96009f34985d6cf6273bbebe87c845639f5c89becf956470","roadmap":"ArithmeticDirichletSeriesPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: ArithmeticDirichletSeriesPartII

This file documents the status of the ArithmeticDirichletSeriesPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 and Layer 5 are done. That includes Delange's theorem for poles of integer order, both zeta checks and the dyadic counterexample. Layer 4 is done except for the lower-pole perturbation theorem in the roadmap's form. Its counting theorem at a positive abscissa is proved, and it covers abscissa one as a special case.

### Named results

- **Delange's theorem** — if `α` is nonnegative and nondecreasing, and its Laplace transform satisfies the boundary condition at `a` for a pole of order `k + 1` with leading coefficient `A`, then `α(t)/(e^(at) tᵏ) → A/k!` ([`delangeLaplace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Unsmoothing.html#TauCeti.HigherPoleTauberian.delangeLaplace)).
- **Delange's counting theorem** — let `a > 0`, and let the coefficients be eventually nonnegative, with a Dirichlet series that converges on `Re s > a` and satisfies the boundary condition at `a`. Then the count `S_c(X)` has the asymptotic of §4.3 at the scale `X^a (log X)ᵏ`. The README asks for nonnegativity at every index, so the hypothesis is weaker than required ([`delangeDirichlet_positiveAbscissa`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Dirichlet.html#TauCeti.HigherPoleTauberian.delangeDirichlet_positiveAbscissa)).
- **The divisor-sum count** — `∑_{n≤X} d_(k+1)(n) / (X (log X)ᵏ) → 1/k!`, the test of the factorial normalisation on powers of `ζ` ([`tendsto_sum_Ioc_zeta_pow_succ_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/DivisorSum.html#ArithmeticFunction.tendsto_sum_Ioc_zeta_pow_succ_div)). Earlier reports listed it as missing. It is in the tree under this name rather than as `zetaPow_counting`.
- **Delange's smoothed limit** — under the same transform hypotheses, with nonnegativity almost everywhere and without monotonicity, the Delange-weighted squared-sinc smoothing tends to `A/k!` at every positive bandwidth. This is the analytic core of the proof ([`delangeSmoothedLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Smoothed/Limit.html#TauCeti.delangeSmoothedLimit)).
- **The boundary hypothesis is needed, and so is every bandwidth** — the dyadic series has the right simple pole at `1` but [fails the boundary condition](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.not_poleBoundary_inv_one_sub_cexp_log_two), and its count ratio [has no limit](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Dyadic.html#TauCeti.HigherPoleTauberian.not_tendsto_summatory_dyadicWeight_div). Separately, smoothed limits at all bandwidths up to any fixed bound [do not determine](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/Bandwidth.html#TauCeti.HigherPoleTauberian.exists_not_tendsto_of_bounded_bandwidth) the limit of a monotone function.

### Notable definitions and infrastructure

- [`HasLaplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Basic.html#TauCeti.HasLaplace) and [`PoleBoundary`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.html#TauCeti.HigherPoleTauberian.PoleBoundary) are the two standing hypotheses: absolute convergence of the one-sided integral, and Delange's boundary condition on the open half-plane. Under the product rule for `PoleBoundary`, pole orders add, and the powers of `ζ` get their pole data from it.
- The counting bridge [`hasLaplace_logSummatory`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Summatory/Mellin.html#TauCeti.hasLaplace_logSummatory) holds for coefficients of any sign. At a point of absolute convergence with `Re s > 0`, it gives the logarithmic count `S_c(eᵗ)` the transform `F(s)/s`, and this is where the factor `1/a` in the counting theorem comes from.
- The summatory perturbation API discards unwanted terms. [Arbitrary changes below a cutoff](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Summatory/Asymptotics.html#TauCeti.LSeries.tendsto_summatory_div_rpow_mul_log_pow_ite_lt_iff) leave the normalised limit unchanged, and so does a signed change [dominated by a majorant of lower logarithmic order](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Perturbation.html#TauCeti.tendsto_summatory_div_rpow_mul_log_pow_of_abs_sub_le).

### Roadmap coverage

Layers 0–3 are done. They cover both predicates and their calculus, Landau's theorem, the kernel and the weight, the smoothed limit, the complex Wiener–Ikehara variants of §2.2a, monotone unsmoothing with its bandwidth check, and Delange's theorem. Layer 4 is partial. The Northcott instance, the bridge (§4.1, §4.1a), the counting theorem at a positive abscissa (§4.3) and the finite-change theorem (§4.4) are done. Counting at abscissa one (§4.2) is the case `a = 1` of §4.3, but it has no separately named declaration. §4.5 exists only in a weaker form, which assumes the majorant's lower-order growth instead of deriving it from a lower-order pole. Layer 5 is done. It has the series of `d_k`, the pole data of `ζ^(k+1)`, the divisor-sum count and the dyadic counterexample.

## The frontier

- **Lower-pole perturbation in the roadmap's form (§4.5)** — apply the counting theorem at a positive abscissa to the majorant `b`, which gives `S_b(X) = O(X^a (log X)^l)` from its pole of order `l + 1`. Then pass that bound to the existing growth-bound theorem. Every input is now proved.
- **Counting at abscissa one as a named statement (§4.2)** — state `delangeDirichlet` as the `a = 1` specialisation, with the constant `A/k!`. This is a corollary, not new mathematics.
- **Downstream uses** — the README's consumers are Wood's totally real counts, which need §4.2, §4.4 and §4.5, and renewal-equation orbit counts, which need Delange's theorem with `k = 0`. These are applications outside this roadmap's own milestones.
