<!--tauceti-status:v1 {"roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the min(N, csc) bound of 3.1, the classical inequality 3.2, Pomerance's Lemma 3, and 3.4 to 3.6","state":"partial"},{"id":"Layer 4","remaining":"Burgess's moment bound (4.1), Treviño's log(1.85A) energy bounds, and McGown's and Treviño's inequalities (4.4, 4.5)","state":"partial"},{"id":"Layer 5","remaining":"the Selberg diagonal sums of 5.1 through the rough-number counts of 5.6","state":"untouched"},{"id":"Layer 6","remaining":"declare the named computational hypotheses 6.1 to 6.10","state":"untouched"}],"readme_sha":"5881e73a7eff3018efccc927168fd96c60558a161bd588bd1e89718fe76fc569","roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: ExplicitCharacterSumsAndSieves

This file documents the status of the ExplicitCharacterSumsAndSieves roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first of the four main theorems is proved: Arias de Reyna's iterated van der Corput inequality. Layers 0, 1 and 2 are complete. The Pólya–Vinogradov and Burgess layers are partial. Their supporting lemmas, the energy count and the amplification inequality are in, but none of their headline inequalities is. Büthe's weighted prime count, the rest of the sieve layer and the named computational hypotheses have not begun.

### Named results

- **The iterated van der Corput inequality** — for integers `H₁, …, H_d ≥ 1` summing to at most `Y`, `|Y⁻¹ Σ_{X<n≤X+Y} e(f(n))|` is at most `2 + 2√2` times the largest of `H_r^{−1/2^r}` and a `2^d`-th root of the averaged exponential sums of the `d`-fold differences of `f`. Nothing is assumed about the derivatives of `f` ([`norm_intervalExpSum_div_le_fwdDiffList`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/IteratedVanDerCorput.html#TauCeti.norm_intervalExpSum_div_le_fwdDiffList)).
- **The second derivative test for near-integer points** — if `L ≤ |f″| ≤ cL` on `[a, a + N]` and `cNL ≥ 1`, at most `3((3c)^{1/3} N L^{1/3} + (12c)^{1/2} N δ^{1/2}) + 1` integers there have `f(n)` within `δ` of an integer. This is slightly sharper than the `6(… + 1)` of §2.3. It comes from [Huxley's reduction](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/SecondDerivativeCount.html#TauCeti.nearIntegerCount_le_div_add_sum_nearIntegerCount) ([`nearIntegerCount_le_of_contDiffOn_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/SecondDerivativeCount.html#TauCeti.nearIntegerCount_le_of_contDiffOn_two)).
- **Burgess's amplification inequality** — a character interval sum is bounded by `H⁻¹ V₁^{1−1/r} V₂^{1/(2r)} W^{1/(2r)}` plus `2/H` times bounds for short interval sums. It allows any set of units modulo any `q` ([`norm_intervalSum_le_of_forall_norm_intervalSum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/Amplification.html#DirichletCharacter.norm_intervalSum_le_of_forall_norm_intervalSum_le)).
- **McGown's energy bound for prime multipliers** — modulo a prime with `2AN ≤ p`, the multiplicative energy of the primes up to `A` against an interval of length `N` is at most `π(A)N + 2N Σ_a (π(a) − 1)/a + 2 Σ_a (π(a) − 1)` ([`burgessEnergy_primesLE_le_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/MultiplicativeEnergy.html#TauCeti.burgessEnergy_primesLE_le_of_prime)).
- **Pomerance's trigonometric lemmas** — [Lemma 2](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/LogSeries.html#Real.neg_log_two_sub_two_div_lt_sum_Icc_cos_mul_div) keeps `Σ_{j≤n} cos(jx)/j` above `−log 2 − 2/n`. [Lemma 4](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/LogSeries.html#Real.sum_abs_sub_sum_Icc_sin_mul_div_lt) bounds the summed tails of the sawtooth series at the points `2πa/q`.

### Notable definitions and infrastructure

- **The interval exponential sum and the near-integer count** — [`intervalExpSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/Interval.html#TauCeti.intervalExpSum) and [`nearIntegerCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/NearIntegerCount.html#TauCeti.nearIntegerCount) carry every van der Corput and derivative-test statement.
- **The maximal character interval sum and its reduction to the conductor** — [`maxIntervalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/IntervalSum.html#DirichletCharacter.maxIntervalSum) `M_χ` turns each Pólya–Vinogradov target into a single inequality. It is at most `2^{ω(r)}` times the primitive character's maximum ([`maxIntervalSum_le_pow_mul_maxIntervalSum_primitiveCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/InducedSum.html#DirichletCharacter.maxIntervalSum_le_pow_mul_maxIntervalSum_primitiveCharacter)).
- **The real-part van der Corput bound** — [`norm_sum_Ioc_floor_div_sq_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/VanDerCorput.html#TauCeti.norm_sum_Ioc_floor_div_sq_le) keeps the signed real part of the weighted lag sum, as §0.3 asks.

### Roadmap coverage

- **Layers 0, 1 and 2 are done.** The previous report listed two Layer 0 items as missing. Both are in the tree: the real-part bound of §0.3 above, and the reduction to the primitive character of §0.6 ([the divisor-sum identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/InducedSum.html#DirichletCharacter.intervalSum_changeLevel_eq_sum_divisors) and the `2^{ω(r)}` bound).
- **Layer 3 is partial.** It has:
  - the parity expansions of §3.1;
  - Lemmas 2 and 4 of §3.3, with the series closed forms;
  - a [cosecant-sum bound](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Cosecant/Basic.html#Real.sum_inv_sin_pi_mul_div_lt) `Σ 1/sin(πb/q) < (2q/π) log(4q/π)`, sharper than the one §3.2 needs.

  Missing are the `min(N, 1/sin(πb/q))` bound of §3.1, the assembled classical inequality of §3.2, Lemma 3, and §§3.4–3.6. A weaker [Pólya–Vinogradov bound `√q(1 + log q)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_sum_Icc_le) exists, without the roadmap's constant `2/π`.
- **Layer 4 is partial.** It has the energy count and McGown's bound (§4.2), and amplification (§4.3). Still missing: Burgess's moment bound (§4.1), Treviño's `log(1.85A)` energy bounds, and McGown's and Treviño's inequalities (§§4.4–4.5).
- **Layers 5 and 6 are untouched.** The tree has no `selbergDiagonal`, no Büthe sieve and no declared Layer 6 hypothesis.

## The frontier

- **The classical Pólya–Vinogradov inequality (§3.2)** — what remains is the `min(N, csc)` bound from the Gauss-sum expansion of §3.1. Then it can be combined with the cosecant-sum bound and the primitive reduction, which are both in.
- **Pomerance's inequality (§3.4)** — needs:
  - Lemma 3, through the Fourier series of `|sin|`;
  - the Landau–Bateman and odd-character arguments;
  - Lapkova's §3.5;
  - `LapkovaSmallModuliVerified` (§6.1), which must first be declared as a hypothesis.
- **Treviño's energy bounds (§4.2)** — `V₂ ≤ 2AN(AN/p + log(1.85A))` and its companion need his explicit `Σ φ(d)/d` estimates.
- **Burgess's moment bound (§4.1)** — the degenerate-tuple count `(2r − 1)!! H^r` and Weil's bound from CharacterSumsOverFiniteFields. With it, amplification gives McGown's and Treviño's inequalities.
- **The sieve layer (§5.1 onward)** — define the Selberg diagonal sums and prove the coprime comparison `S_k(z) ≥ (φ(k)/k) S(z)` and the weight-mass bound. Büthe's sieve also needs the hypotheses of §§6.2–6.3 declared.
