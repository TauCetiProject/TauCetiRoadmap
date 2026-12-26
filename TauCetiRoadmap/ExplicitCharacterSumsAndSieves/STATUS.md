<!--tauceti-status:v1 {"roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Lapkova's constants and rounded Frolenkov–Soundararajan forms (3.5) and the Frolenkov–Soundararajan bound for nonprincipal characters (3.6)","state":"partial"},{"id":"Layer 4","remaining":"the r = 2 moment refinement (4.1), Treviño's log(1.85A) energy bounds (4.2), and McGown's and Treviño's Burgess inequalities (4.4, 4.5)","state":"partial"},{"id":"Layer 5","remaining":"the diagonal bound from z = 3 (5.1), Büthe's weighted Brun–Titchmarsh and prime count (5.4), the assembled weighted large sieve (5.5), the rough count (5.6)","state":"partial"},{"id":"Layer 6","remaining":"declare the hypotheses 6.1 to 6.9; only MVDiagonalFiniteRange (6.10) is in the tree","state":"partial"}],"readme_sha":"5881e73a7eff3018efccc927168fd96c60558a161bd588bd1e89718fe76fc569","roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: ExplicitCharacterSumsAndSieves

This file documents the status of the ExplicitCharacterSumsAndSieves roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four main theorems are proved: Arias de Reyna's iterated van der Corput inequality, the classical explicit Pólya–Vinogradov inequality and Burgess's moment bound. Layers 0, 1 and 2 are complete, and Layers 3, 4 and 5 are partial. Büthe's weighted prime count, the fourth main theorem, has not landed, although the weighted sieves it rests on have. Of the Layer 6 hypotheses only Montgomery–Vaughan's diagonal range is declared.

### Named results

- **Burgess's moment bound**: for a nonprincipal `χ` modulo a prime `p`, `r ≥ 1` and real `B ≥ 0`, `Σ_x |Σ_{1≤b≤B} χ(x + b)|^{2r} ≤ (2r − 1)‼ B^r p + (2r − 1) B^{2r} √p`, without Treviño's hypothesis `r ≤ 9B`. It uses the Weil bound proved in the tree, not a hypothesis ([`burgess_moment_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/Moment.html#DirichletCharacter.burgess_moment_bound)).
- **The iterated van der Corput inequality**: for integers `H₁, …, H_d ≥ 1` summing to at most `Y`, `|Y⁻¹ Σ_{X<n≤X+Y} e(f(n))|` is at most `2 + 2√2` times the largest of `H_r^{−1/2^r}` and a `2^d`-th root of the averaged exponential sums of the `d`-fold differences of `f`. Nothing is assumed about the derivatives of `f` ([`norm_intervalExpSum_div_le_fwdDiffList`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/IteratedVanDerCorput.html#TauCeti.norm_intervalExpSum_div_le_fwdDiffList)).
- **The classical explicit Pólya–Vinogradov inequality**: every interval sum of a primitive nonprincipal character modulo `N` is below `(2/π)√N log(4N/π)`, slightly sharper than §3.2 asks ([`norm_intervalSum_lt_two_div_pi_mul_sqrt_mul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_intervalSum_lt_two_div_pi_mul_sqrt_mul_log)). It extends to every nonprincipal character with an extra factor `2^{ω(r)}`.
- **Pomerance's Pólya–Vinogradov inequalities**: the leading constant drops to `2/π²` for [even](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Pomerance.html#DirichletCharacter.Even.norm_intervalSum_lt_pomerance) and `1/(2π)` for [odd](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Pomerance.html#DirichletCharacter.Odd.norm_intervalSum_lt_pomerance) primitive characters, without the §6.1 hypothesis the roadmap expected.
- **Büthe's weighted Selberg sieve**: for a nonnegative absolutely continuous `f`, its sum over the members of a progression modulo `k` with no prime factor `p ≤ z`, `p ∤ k`, is at most `‖f‖₁/(k S_k(z)) + (‖f‖_∞ + ‖f′‖₁) H_k(z)²/S_k(z)²` ([`sum_filter_coprime_le_integral_div_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SelbergSieve/AbsolutelyContinuous.html#AbsolutelyContinuousOnInterval.sum_filter_coprime_le_integral_div_add)).

### Notable definitions and infrastructure

- **The interval exponential sum and the near-integer count**: [`intervalExpSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/Interval.html#TauCeti.intervalExpSum) and [`nearIntegerCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/NearIntegerCount.html#TauCeti.nearIntegerCount) are what every van der Corput statement and derivative test is stated for.
- **The maximal character interval sum**: [`maxIntervalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/IntervalSum.html#DirichletCharacter.maxIntervalSum) turns each Pólya–Vinogradov target into one inequality. The [`2^{ω(r)}` reduction](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/InducedSum.html#DirichletCharacter.maxIntervalSum_le_pow_mul_maxIntervalSum_primitiveCharacter) carries primitive bounds to every nonprincipal character.
- **The weight mass `H₁`**: [`selbergWeightMass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/SquarefreeTotientSum/WeightMass.html#TauCeti.selbergWeightMass) satisfies [`|H₁(z) − 15z/π²| ≤ 200√z`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/SquarefreeTotientSum/WeightMass.html#TauCeti.abs_selbergWeightMass_sub_le), and hence `H₁(z) ≤ 1.53z` beyond `10⁹`, which is the form §5.4 needs.

### Roadmap coverage

- **Layers 0, 1 and 2 are done.**
- **Layer 3 is partial.** §§3.1–3.4 are done. A search of the tree finds neither Lapkova's constants (§3.5) nor the Frolenkov–Soundararajan bound (§3.6).
- **Layer 4 is partial.** Done:
  - §4.1's degenerate-tuple count and moment bound;
  - the energy identities and McGown's bound for prime multipliers;
  - the amplification inequality of §4.3.

  Remaining: the `r = 2` refinement of §4.1, Treviño's `log(1.85A)` energy bounds, and §§4.4–4.5.
- **Layer 5 is partial.** Done:
  - Greaves's bound (§5.2);
  - all of §5.3: the remainder lemma, and the Selberg and Eratosthenes forms;
  - from §5.1, the weight-mass bound, `S(z) > log z` and the coprime comparison.

  Remaining: §5.1's diagonal bound `S(z) ≥ log z + 0.89` from `z = 3`, §5.4, the assembled §5.5 and §5.6. For §5.5 the tree already holds [Montgomery's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LargeSieve/ForbiddenResidues.html#TauCeti.prod_card_div_mul_norm_sum_sq_le_sum_units) with any number of forbidden classes.
- **Layer 6 is partial.** [`MVDiagonalFiniteRange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BrunTitchmarsh/Diagonal.html#TauCeti.MVDiagonalFiniteRange) is declared, with the content of §6.10. A search finds none of §§6.1–6.9.

## The frontier

- **Büthe's weighted Brun–Titchmarsh inequalities (§5.4)**: the weighted Selberg sieve and the `1.53z` bound for `H₁` are in. What remains is Büthe's functional `ρ_I(f)`, the passage to `lcm(k, 2)` and van Lint–Richert's choice of `z`. The modulus-one prime count `Σ_{p∈I} f(p) < 2‖f‖₁/log ρ_I(f)` also needs `ButheSmallRangeVerified` and `ButheMediumRangeVerified` declared.
- **The `r = 2` moment refinement (§4.1)**: McGown and Trudgian's bounds for `W₂(h)`, by the five-pattern case analysis for quadratic `χ` and the rearrangement count for higher order. The Weil bound it uses is already in the tree.
- **Treviño's energy bounds (§4.2)**: `V₂ ≤ 2AN(AN/p + log(1.85A))` and its companion. With the moment bound and amplification already in, these are the remaining analytic input to McGown's and Treviño's Burgess inequalities (§§4.4–4.5). Those also need the table hypotheses §§6.5–6.9 declared.
- **Lapkova's constants and Frolenkov–Soundararajan (§§3.5–3.6)**: the Fejér-smoothed argument for `q > 25`, which needs `LapkovaBound` and `LapkovaSmallModuliVerified` declared, and the smoothed Fourier bound for imprimitive characters.
- **The weighted arithmetic large sieve (§5.5)**: Montgomery's inequality is in. It remains to combine it with ExplicitZetaBounds §6.5 into `Z ≤ 1/L(Q)`, then derive the sifted form and the Ramaré–Viswanadham corollaries.
