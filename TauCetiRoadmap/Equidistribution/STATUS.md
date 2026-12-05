<!--tauceti-status:v1 {"roadmap":"Equidistribution","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"equidistribution of the orbit on AddCircle T by rescaling ProbabilisticAndMetricNumberTheory 2.5","state":"untouched"},{"id":"Layer 3","remaining":"the full Lagrange characterization isBestApprox_iff and the three-consecutive-convergents form of Hurwitz","state":"partial"},{"id":"Layer 4","remaining":"gap lengths through the convergent denominators (4.4) and the golden rotation bound by phi squared (4.5)","state":"partial"}],"readme_sha":"827430f7628310644e995fef5d8c14927f2ec4070fe8bedd12d0fcdf7e41e397","roadmap":"Equidistribution","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: Equidistribution

This file documents the status of the Equidistribution roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The orbit layer is done. The three-gap theorem is proved in its sharp form, uniformly in α and with multiplicities. Most of the convergent theory is in, including the sharpness of Hurwitz's constant at the golden ratio. Still missing: the continued-fraction description of the gaps, the golden rotation, the converse half of Lagrange's theorem and the convergent form of Hurwitz. Equidistribution on a circle of arbitrary period has not begun.

### Named results

- **The three-gap theorem** — for every real α and every `N`, the points `{nα}`, `n < N`, cut `[0, 1)` into gaps of at most three distinct lengths ([`card_toFinset_gaps_le_three`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.card_toFinset_gaps_le_three)). In the sharp form, every gap is η⁺, η⁻ or η⁺ + η⁻ ([`gaps_toFinset_subset`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.gaps_toFinset_subset)).
- **The three-gap multiplicities** — the multiset of gaps is `#points − r⁺` copies of η⁺, `#points − r⁻` copies of η⁻ and the rest copies of their sum, where `r⁺` and `r⁻` are the first-return indices ([`gaps_eq_replicate_add`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.gaps_eq_replicate_add)).
- **Lagrange's best approximation property** — no integers `p`, `q` with `0 < |q| < qₙ₊₁` satisfy `|qξ − p| < |qₙξ − pₙ|` ([`abs_den_convergent_mul_sub_num_convergent_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/BestApproximation.html#Real.abs_den_convergent_mul_sub_num_convergent_le)).
- **Sharpness of Hurwitz's theorem at the golden ratio** — for every `c > √5`, only finitely many rationals `r` satisfy `|φ − r| < 1/(c · r.den²)` ([`finite_setOf_abs_goldenRatio_sub_lt_of_sqrt_five_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Hurwitz.html#TauCeti.finite_setOf_abs_goldenRatio_sub_lt_of_sqrt_five_lt)). Along the convergents of φ, `q|qφ − p|` tends to `1/√5` ([`tendsto_den_convergent_goldenRatio_mul_abs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#TauCeti.tendsto_den_convergent_goldenRatio_mul_abs)).
- **The rhythmic dichotomy** — the `ℕ`-orbit of a point of a circle is dense or finite, never both ([`denseRange_nsmul_xor_finite_range`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/Orbit.html#AddCircle.denseRange_nsmul_xor_finite_range)). For a rational point `qp` it has exactly `q.den` points ([`ncard_range_nsmul_coe_rat`](https://taucetiproject.org/docs/TauCeti/Algebra/AddCircle.html#AddCircle.ncard_range_nsmul_coe_rat)).

### Notable definitions and infrastructure

- **The gaps of the orbit** ([`gaps`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.gaps)) — the multiset of differences between the sorted points of [`orbitFract`](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/ThreeGap.html#TauCeti.Rotation.orbitFract), closed up by the wrap-around gap to `1`. Counting distinct points spares rational α a separate case.
- **The integer convergent data and signed error** ([`convDen`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.html#Real.convDen), [`convErr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.html#Real.convErr)) — the reduced `pₙ`, `qₙ` and `qₙξ − pₙ`, with the recurrences, the determinant identity, alternation, strict decrease and the bound `|qₙξ − pₙ| < 1/qₙ₊₁`. They live in `Real`, not the README's `ContFrac`.
- **The continued fraction of φ** ([`partDens_of_goldenRatio`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#TauCeti.partDens_of_goldenRatio)) — `[1; 1, 1, …]`, with convergent denominators `fib (n + 1)`, numerators `fib (n + 2)` and exact error `qφ − p = −ψⁿ⁺¹`.

### Roadmap coverage

**Layer 1** is done: density exactly at infinite order, the irrationality criterion, minimality of an irrational rotation, the orbit of a rational point as the `q.den`-torsion, and the dichotomy. **Layer 2** is untouched: no transfer of Weyl's theorem to a circle of period `T` appears. **Layer 3** is partial. The integer data (§3.1), the alternation and decay of the errors (§3.2) and the golden ratio's continued fraction with its Fibonacci convergents (§3.5, short of the limit `fib (n + 1)/fib n → φ`) are in. Of §3.3 only the forward direction of Lagrange's theorem is in, and of §3.4 only the sharpness at φ and the limit `1/√5`. **Layer 4** is partial: the point set and gaps (§4.1), the uniform three-gap theorem (§4.2) and the multiplicities (§4.3) are done, while the continued-fraction gap lengths (§4.4) and the golden rotation (§4.5) have not started.

## The frontier

- **Gap lengths from the continued fraction (§4.4)** — for `qₖ₊₁ < N ≤ qₖ₊₂`, identify η⁺, η⁻ and the return indices with `|qₖ₊₁α − pₖ₊₁|`, `|qₖα − pₖ| − m|qₖ₊₁α − pₖ₊₁|` and the convergent denominators, plus the separate `k = 0` statement. The ingredients are in place: the multiplicities, the convergent error API and the error recurrence `|qₙξ − pₙ| = aₙ₊₂|qₙ₊₁ξ − pₙ₊₁| + |qₙ₊₂ξ − pₙ₊₂|`.
- **Lagrange's characterization (§3.3)** — the iff that the best approximations of an irrational ξ are exactly the denominators `qₙ`. Only the direction "convergent denominators are best" is proved. The other direction goes through Legendre's theorem and the determinant identity.
- **Convergent form of Hurwitz (§3.4)** — among any three consecutive convergents of an irrational ξ, one has `qₖ|qₖξ − pₖ| < 1/√5`.
- **The golden rotation (§4.5)** — every gap of `{nφ}` is at most `φ²` times every other, for every `N ≥ 1`. It is blocked on §4.4. The continued fraction and exact errors of φ it consumes are done.
- **Equidistribution on `AddCircle T` (Layer 2)** — transfer the unit-circle Weyl theorem of ProbabilisticAndMetricNumberTheory §2.5 along rescaling. This depends on that roadmap's §§2.1, 2.3 and 2.5, whose status is not established here.
