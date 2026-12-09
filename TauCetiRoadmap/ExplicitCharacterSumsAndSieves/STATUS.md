<!--tauceti-status:v1 {"roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the real-part van der Corput bound (0.3) and the reduction to the primitive character (0.6)","state":"partial"},{"id":"Layer 1","remaining":"the iterated van der Corput inequality, from ExplicitZetaBounds 4.2","state":"untouched"},{"id":"Layer 2","remaining":"Huxley's reduction and the second derivative test (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the min(N, csc) bound of 3.1, the classical inequality 3.2, Pomerance's Lemma 3, and 3.4 to 3.6","state":"partial"},{"id":"Layer 4","remaining":"Burgess's moment bound, Treviño's log(1.85A) energy bounds, amplification, and McGown's and Treviño's inequalities","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"declare the named computational hypotheses 6.1 to 6.10","state":"untouched"}],"readme_sha":"0658b1b9dad7823701352670b55dc67ba49fd071760693e370e89e814c6206f5","roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ExplicitCharacterSumsAndSieves

This file documents the status of the ExplicitCharacterSumsAndSieves roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has landed yet: the iterated van der Corput inequality, the explicit Pólya–Vinogradov inequalities, Burgess's moment bound and Büthe's weighted prime count. Work has started on four fronts. Most of the carriers are in place. The first derivative test for near-integer points is proved, and so are two of Pomerance's trigonometric lemmas and McGown's multiplicative energy bound. The iterated van der Corput inequality and the sieve layer have not begun.

### Named results

- **The first derivative test for near-integer points** — if `λ ≤ |f′| ≤ cλ` on `[a, a + N]`, at most `2cNλ + 4cNδ + 2δ/λ + 1` integers there have `f(n)` within `δ` of an integer, the bound §2.2 asks for ([`nearIntegerCount_le_of_contDiffOn`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/FirstDerivativeCount.html#TauCeti.nearIntegerCount_le_of_contDiffOn)).
- **The Fejér-kernel reduction of near-integer counts** — with `H ≤ ⌊1/(8δ)⌋ + 1`, the count is at most `4N/H` plus a weighted sum of the exponential sums of `hf`, `h ≤ H`. This turns exponential-sum bounds into point counts ([`nearIntegerCount_le_sum_norm_intervalExpSum_of_le_floor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/FourierCount.html#TauCeti.nearIntegerCount_le_sum_norm_intervalExpSum_of_le_floor)).
- **Pomerance's Lemma 2** — for every real `x` and `n ≥ 1`, `Σ_{j ≤ n} cos(jx)/j > −log 2 − 2/n` ([`Real.neg_log_two_sub_two_div_lt_sum_Icc_cos_mul_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/LogSeries.html#Real.neg_log_two_sub_two_div_lt_sum_Icc_cos_mul_div)).
- **Pomerance's Lemma 4** — the tails of the sawtooth series after `n` terms, at the points `2πa/q` with `1 ≤ a < q`, have absolute values summing to less than `(2q/π) log(4q/π)/(n + 1)` ([`Real.sum_abs_sub_sum_Icc_sin_mul_div_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/LogSeries.html#Real.sum_abs_sub_sum_Icc_sin_mul_div_lt)). It rests on the closed form of the [sawtooth series](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Complex/Log/UnitCircle.html#Real.tendsto_sum_Icc_sin_mul_div).
- **McGown's energy bound for prime multipliers** — the multiplicative energy of the primes up to `A` against an interval of length `N` modulo a prime is at most `π(A)N + 2N Σ_a (π(a) − 1)/a + 2 Σ_a (π(a) − 1)`, McGown's Lemma A.7 ([`burgessEnergy_primesLE_le_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/MultiplicativeEnergy.html#TauCeti.burgessEnergy_primesLE_le_of_prime)).

### Notable definitions and infrastructure

- **The interval exponential sum and the near-integer count** — [`intervalExpSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/Interval.html#TauCeti.intervalExpSum) and [`nearIntegerCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/NearIntegerCount.html#TauCeti.nearIntegerCount) follow the README's conventions and come with their invariance under integer shifts and negation. Every later derivative test is stated in terms of them.
- **The maximal character interval sum** — [`maxIntervalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/IntervalSum.html#DirichletCharacter.maxIntervalSum) `M_χ` is a finite maximum that bounds every interval sum of a nonprincipal character. This makes each Pólya–Vinogradov target a single inequality. For an even character, `M_χ` is [twice the largest initial sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/IntervalSum.html#DirichletCharacter.Even.maxIntervalSum_eq_two_mul_sup').
- **The parity expansions in Gauss sums** — an interval sum of an even or odd primitive character, multiplied by the Gauss sum of the inverse, becomes a [cosine](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/TrigonometricSum.html#DirichletCharacter.Even.intervalSum_mul_gaussSum_eq_sum_re) or [sine](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/TrigonometricSum.html#DirichletCharacter.Odd.intervalSum_mul_gaussSum_eq_I_mul_sum_im) sum. These are the forms Pomerance's argument starts from.

### Roadmap coverage

Four layers are partial.

- **Layer 0** has §0.1, §0.2, §0.4 and §0.5. It lacks the real-part van der Corput bound (§0.3) and the reduction to the primitive character (§0.6).
- **Layer 2** has the exponential-sum reduction (§2.1) and the first derivative test (§2.2). Huxley's reduction and the second derivative test (§2.3) remain.
- **Layer 3** has the parity forms of §3.1, and from §3.3 the closed forms, tail bounds and Lemmas 2 and 4. Still missing:
  - the `min(N, 1/sin(πb/q))` bound of §3.1;
  - the classical inequality (§3.2);
  - Lemma 3;
  - everything from §3.4 on.
- **Layer 4** has only part of §4.2: the energy as a count of quadruples and McGown's prime-multiplier bound. Treviño's `log(1.85A)` bounds, Burgess's moment bound and §§4.3–4.5 are missing.

Three layers are untouched: the iterated van der Corput inequality (Layer 1), the sieve bounds (Layer 5) and the named computational hypotheses (Layer 6).

## The frontier

- **The second derivative test (§2.3)** — Huxley's gap-counting reduction, then the first derivative test applied to each `Δ_h f` with `2δ`. Everything it uses has landed.
- **The classical Pólya–Vinogradov inequality (§3.2)** — remaining:
  - the cosecant-sum bound `Σ 1/sin(πb/q) < (2q/π)(log q + log(4/π) + π²/(12q²))`;
  - the `min(N, csc)` bound of §3.1;
  - for non-primitive characters, the reduction of §0.6.
- **Pomerance's inequality (§3.4)** — remaining:
  - Lemma 3, through the Fourier series of `|sin|`;
  - the Landau–Bateman and odd-character arguments;
  - Lapkova's §3.5 for small odd conductors;
  - `LapkovaSmallModuliVerified` (§6.1), which must first be declared as a hypothesis.
- **Treviño's energy bounds and Burgess's moment bound (§§4.1–4.2)** — Treviño's `V₂ ≤ 2AN(AN/p + log(1.85A))` needs his explicit `Σ φ(d)/d` estimates. The moment bound needs Weil's bound from CharacterSumsOverFiniteFields.
- **The iterated van der Corput inequality (Layer 1) and §0.3** — both start from the normalised van der Corput inequality of ExplicitZetaBounds §4.2.
