<!--tauceti-status:v1 {"roadmap":"Equidistribution","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668","ts":"2026-12-07T16:53:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the limit fib (n + 1) / fib n → φ of §3.5, via GenContFract.of_convergence","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"827430f7628310644e995fef5d8c14927f2ec4070fe8bedd12d0fcdf7e41e397","roadmap":"Equidistribution","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668"}-->
# Status: Equidistribution

This file documents the status of the Equidistribution roadmap up until `9f054df` (2026-12-07T16:53:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached. The orbit layer, equidistribution on a circle of any period and the whole three-gap layer are done, including the gap lengths read off the continued fraction and the golden rotation. Layer 3 is done except for one limit in the golden-ratio section, `Fₙ₊₁/Fₙ → φ`, which no report records.

### Named results

- **The three-gap theorem through the continued fraction** — for every real α, the first `N` points `{nα}` cut the circle into gaps of [at most three lengths](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.card_toFinset_gaps_le_three). When `qₖ₊₁ < N ≤ qₖ₊₂`, these lengths are [`|qₖ₊₁α − pₖ₊₁|`, `|qₖα − pₖ| − m|qₖ₊₁α − pₖ₊₁|` and their sum](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap/ContFract.html#TauCeti.Rotation.gaps_toFinset_subset_of_convDen_lt), with [explicit multiplicities](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap/ContFract.html#TauCeti.Rotation.gaps_eq_replicate_of_convDen_lt).
- **The golden rotation is the most even rhythm** — for `α = φ`, [every gap is at most `φ²` times every other](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap/Golden.html#TauCeti.Rotation.gaps_goldenRatio_le_sq_mul), and there are [exactly two gap lengths](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap/Golden.html#TauCeti.Rotation.card_toFinset_gaps_goldenRatio_eq_two_iff) precisely when `N ≥ 2` is a Fibonacci number.
- **Lagrange's characterization of best approximations** — a positive `q` is a best approximation of the second kind of `ξ` exactly when it is a convergent denominator `qₙ` ([`isBestApprox_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/BestApproximation.html#Real.isBestApprox_iff)).
- **Hurwitz's theorem, convergent form and sharpness** — among any three consecutive convergents of a real `ξ`, one has [`qₖ|qₖξ − pₖ| < 1/√5`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Hurwitz.html#Real.exists_convDen_mul_abs_convErr_lt_inv_sqrt_five), and at the golden ratio [no constant above `√5` works](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Hurwitz.html#TauCeti.finite_setOf_abs_goldenRatio_sub_lt_of_sqrt_five_lt).
- **Weyl's theorem on a circle of any period** — on `AddCircle T`, the empirical measures of the multiples of a point of infinite order [converge weakly to the Haar probability measure](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/Equidistribution.html#TauCeti.Rotation.tendsto_empiricalMeasure_nsmul).

### Notable definitions and infrastructure

- **The gaps of the orbit** ([`gaps`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.gaps)) — the multiset of arcs between the sorted points `{nα}`, closed up by the wrap-around gap. Because it counts distinct points, rational α needs no separate case anywhere in Layer 4.
- **The integer convergent data and signed error** ([`convDen`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.html#Real.convDen), [`convErr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.html#Real.convErr)) — the reduced `qₙ` and `qₙξ − pₙ`, which live in `Real` rather than the README's `ContFrac`. The fact that two consecutive pairs `(qₙ, pₙ)` [form a basis of `ℤ²`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.html#Real.exists_eq_mul_convDen_add_mul_convDen) underlies both Lagrange's converse and the continued-fraction gap lengths.
- **Explicit continued fractions** — φ is [`[1; 1, 1, …]`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#TauCeti.partDens_of_goldenRatio) with Fibonacci convergents and [exact errors `−ψⁿ⁺¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#Real.convErr_goldenRatio), and `√2` is [`[1; 2, 2, …]`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/SqrtTwo.html#TauCeti.partDens_of_sqrt_two). These feed the golden rotation and the README's worked checks.

### Roadmap coverage

**Layers 1, 2 and 4 are done.** Layer 1 covers density exactly at infinite order, minimality, the `q.den` points of a rational orbit and the [dense-or-finite dichotomy](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/Orbit.html#AddCircle.denseRange_nsmul_xor_finite_range). Layer 2 has both the bridge between the two kinds of empirical measure (§2.1) and the equidistribution theorem (§2.2). Layer 4 has all of §§4.1–4.5, including the separate `N ≤ q₁` case of §4.4. **Layer 3 is partial only in §3.5**: the integer data, alternation and decay, both directions of Lagrange, the convergent form of Hurwitz with its sharpness at φ, and the continued fraction of φ are in, but the limit `fib (n + 1) / fib n → φ` is not established in any report.

## The frontier

- **The Fibonacci ratio limit (§3.5)** — prove `(fib (n + 1) : ℝ) / fib n → φ` as a consumer of `GenContFract.of_convergence` and the Fibonacci convergents of φ that are already in place. This is the last open item. It has no blocker, and nothing else in the roadmap waits on it.
