<!--tauceti-status:v1 {"roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Lapkova's constants and rounded Frolenkov–Soundararajan forms (3.5) and the Frolenkov–Soundararajan bound for nonprincipal characters (3.6)","state":"partial"},{"id":"Layer 4","remaining":"Burgess's moment bound itself (needs Weil's bound), Treviño's log(1.85A) energy bounds, and McGown's and Treviño's inequalities (4.4, 4.5)","state":"partial"},{"id":"Layer 5","remaining":"the weight mass H₁ of 5.1, Büthe's weighted sieves and Brun–Titchmarsh (5.3, 5.4), the assembled weighted large sieve (5.5) and the rough-number count (5.6)","state":"partial"},{"id":"Layer 6","remaining":"declare the named computational hypotheses 6.1 to 6.10","state":"untouched"}],"readme_sha":"5881e73a7eff3018efccc927168fd96c60558a161bd588bd1e89718fe76fc569","roadmap":"ExplicitCharacterSumsAndSieves","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ExplicitCharacterSumsAndSieves

This file documents the status of the ExplicitCharacterSumsAndSieves roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four main theorems are proved: Arias de Reyna's iterated van der Corput inequality and the classical explicit Pólya–Vinogradov inequality. Pomerance's sharper constants are also proved. Layers 0, 1 and 2 are complete. Layers 3, 4 and 5 are partial: Burgess's moment bound and Büthe's weighted prime count, the other two main theorems, have not landed. None of the Layer 6 computational hypotheses is declared.

### Named results

- **The iterated van der Corput inequality**: for integers `H₁, …, H_d ≥ 1` summing to at most `Y`, `|Y⁻¹ Σ_{X<n≤X+Y} e(f(n))|` is at most `2 + 2√2` times the largest of `H_r^{−1/2^r}` and a `2^d`-th root of the averaged exponential sums of the `d`-fold differences of `f`. Nothing is assumed about the derivatives of `f` ([`norm_intervalExpSum_div_le_fwdDiffList`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/IteratedVanDerCorput.html#TauCeti.norm_intervalExpSum_div_le_fwdDiffList)).
- **The classical explicit Pólya–Vinogradov inequality**: every interval sum of a primitive nonprincipal character modulo `N` is below `(2/π)√N log(4N/π)`. This is sharper than §3.2's form, which adds `π²/(12q²)` inside the logarithmic factor ([`norm_intervalSum_lt_two_div_pi_mul_sqrt_mul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_intervalSum_lt_two_div_pi_mul_sqrt_mul_log)). For an arbitrary nonprincipal character there is a [version with conductor `c`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.maxIntervalSum_lt_pow_mul) and an extra factor `2^{ω(r)}`.
- **Pomerance's Pólya–Vinogradov inequalities**: the leading constant drops to `2/π²` for [even characters](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Pomerance.html#DirichletCharacter.Even.norm_intervalSum_lt_pomerance), where the `√q` coefficient also improves from `3/2` to `4/π`, and to `1/(2π)` for [odd characters](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Pomerance.html#DirichletCharacter.Odd.norm_intervalSum_lt_pomerance) at every level. Neither takes the §6.1 hypothesis the roadmap expected, which is not declared in the tree.
- **Burgess's amplification inequality**: a character interval sum is bounded through the multiplicative energy of a set of multipliers and the `2r`-th moment of short sums. It allows any set of units modulo any `q` ([`norm_intervalSum_le_of_forall_norm_intervalSum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/Amplification.html#DirichletCharacter.norm_intervalSum_le_of_forall_norm_intervalSum_le)).
- **Greaves's lower bound for Selberg's density sum**: the divisors `d ≤ z^{s/2}` of `P(z)` carry at least the proportion `1 − exp(−((s/2) log(s/(2B)) − s/2 + B))` of the Euler product ([`one_sub_exp_mul_prod_primesBelow_inv_le_sum_divisors_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SelbergSieve/DensitySum.html#TauCeti.one_sub_exp_mul_prod_primesBelow_inv_le_sum_divisors_prod)).

### Notable definitions and infrastructure

- **The interval exponential sum and the near-integer count**: [`intervalExpSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/Interval.html#TauCeti.intervalExpSum) and [`nearIntegerCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/NearIntegerCount.html#TauCeti.nearIntegerCount) are the objects that every van der Corput statement and derivative test is stated for.
- **The maximal character interval sum and its reduction to the conductor**: [`maxIntervalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/IntervalSum.html#DirichletCharacter.maxIntervalSum) `M_χ` turns each Pólya–Vinogradov target into a single inequality, and the [`2^{ω(r)}` reduction](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/InducedSum.html#DirichletCharacter.maxIntervalSum_le_pow_mul_maxIntervalSum_primitiveCharacter) carries primitive bounds to every nonprincipal character.
- **Degenerate tuples**: [`burgessDegenerateTuples`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/DegenerateTuples.html#TauCeti.burgessDegenerateTuples) has its [`(2r − 1)‼ |α|^r` count](https://taucetiproject.org/docs/TauCeti/NumberTheory/Burgess/DegenerateTuples.html#TauCeti.card_burgessDegenerateTuples_le) for every `d ≠ 1`, including odd `d ≤ r`. This is the combinatorial half of Burgess's moment bound.

### Roadmap coverage

- **Layers 0, 1 and 2 are done.** They include the [second derivative test](https://taucetiproject.org/docs/TauCeti/NumberTheory/ExponentialSum/SecondDerivativeCount.html#TauCeti.nearIntegerCount_le_of_contDiffOn_two) in a form slightly sharper than §2.3.
- **Layer 3 is partial.**
  - Done: §§3.1–3.4, the Gauss-sum expansion with its `min(N, csc)` bound, the classical inequality, Pomerance's Lemmas 2–4 and his inequalities.
  - Remaining: Lapkova's constants (§3.5) and the Frolenkov–Soundararajan bound (§3.6). A search of the tree finds neither.
- **Layer 4 is partial.**
  - Done: the energy count, McGown's bound for prime multipliers, amplification, and the degenerate-tuple count of §4.1.
  - Remaining: the moment bound itself and its `r = 2` refinement, Treviño's `log(1.85A)` energy bounds, and §§4.4–4.5.
- **Layer 5 is partial.**
  - Done: Greaves's bound (§5.2). The tree also holds two parts of §5.1: `S(z) > log z` and the coprime comparison, in a [weighted form](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/SquarefreeTotientSum/Weighted.html#TauCeti.sum_moebius_sq_div_totient_mul_le_coprime) losing at most `k/φ(k)`. For §5.5 it has [Montgomery's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LargeSieve/ForbiddenResidues.html#TauCeti.prod_card_div_mul_norm_sum_sq_le_sum_units) with any number of forbidden classes per prime.
  - Not found: the weight mass `H₁`, Büthe's sieves (§§5.3–5.4), the assembled weighted large sieve and §5.6.
- **Layer 6 is untouched.** No `LapkovaBound`, Büthe range hypothesis or table certificate is declared.

## The frontier

- **Burgess's moment bound (§4.1)**: the degenerate-tuple count is in. The remaining step is to expand the `2r`-th power and bound each non-degenerate tuple's sum by `(2r − 1)√p`. That needs Weil's bound from CharacterSumsOverFiniteFields §4.7.
- **Lapkova's constants (§3.5)**: the Fejér-smoothed Frolenkov–Soundararajan argument for `q > 25`. It also needs `LapkovaBound` and `LapkovaSmallModuliVerified` declared as Layer 6 hypotheses. The rounded forms and the one-constant initial-sum bound follow from it.
- **The Frolenkov–Soundararajan bound (§3.6)**: the smoothed Fourier bound for periodic functions, applied to imprimitive characters. Every Layer 0 and §3.1 input is in.
- **Treviño's energy bounds (§4.2)**: `V₂ ≤ 2AN(AN/p + log(1.85A))` and its companion need his explicit `Σ φ(d)/d` estimates. With the moment bound, these give McGown's and Treviño's Burgess inequalities.
- **Büthe's weighted sieves (§§5.1, 5.3–5.4)**: the weight-mass bound `|H₁(z) − (15/π²)z| ≤ 200√z`, the absolutely continuous remainder lemma and the weighted Selberg sieve. The modulus-one prime count also needs the hypotheses of §§6.2–6.3 declared.
