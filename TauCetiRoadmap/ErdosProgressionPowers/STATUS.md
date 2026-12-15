<!--tauceti-status:v1 {"roadmap":"ErdosProgressionPowers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"equal-sum quadruples (0.6) and the prime-estimate propositions with the divisor bound (0.9)","state":"partial"},{"id":"Layer 1","remaining":"odd-prime minimality and semistability (1.3), second Frey family, level bounds, half-interval theorem, comparison curve (1.1, 1.5-1.13)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"fbdb06d680240dc16ad22df699827a8a0b37e959283fba76d6864301212053b6","roadmap":"ErdosProgressionPowers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ErdosProgressionPowers

This file documents the status of the ErdosProgressionPowers roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly done. The primitive-solution predicate, the signed factorization, progression triples and the residue-class counts are proved, but the equal-sum quadruples and the prime-estimate adapter are still missing. Layer 1 has its first Frey family, with the discriminant, ellipticity and large-prime valuation, and none of the modular comparison. Layers 2 and 4–7 have not begun.

### Named results

- **Unique signed factorization** — for a primitive solution of odd prime exponent ℓ, each term factors uniquely as `n + i d = A_i z_i^ℓ`, with `A_i > 0` holding every prime below the length `k` and every prime of `z_i` at least `k` ([`PrimitiveSolution.existsUnique_isSignedFactorization`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/SignedFactorization.html#TauCeti.ProgressionPowers.PrimitiveSolution.existsUnique_isSignedFactorization)). The coefficient is [exactly the smooth part](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/SignedFactorization.html#TauCeti.ProgressionPowers.IsSignedFactorization.coeff_eq_smoothPart) of the term, as §0.4 requires.
- **Large-prime valuation divisibility** — at every prime `q ≥ k`, ℓ divides the `q`-adic valuation of each term of a primitive solution ([`dvd_padicValInt_progressionTerm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/Basic.html#TauCeti.ProgressionPowers.dvd_padicValInt_progressionTerm)). It rests on the fact that the [gcd of two terms divides the distance between their indices](https://taucetiproject.org/docs/TauCeti/Data/Int/Progression.html#Int.gcd_progressionTerm_dvd_dist).
- **The one-residue-class count** — when `r` is coprime to the difference, the indices below `k` at which `r` divides a term [form one residue class](https://taucetiproject.org/docs/TauCeti/Data/Int/Progression.html#Int.exists_dvd_progressionTerm_iff_modEq), and their number is [within one of `k/r`](https://taucetiproject.org/docs/TauCeti/Data/Int/Progression.html#Int.abs_card_progressionDvdIndices_sub_div_lt).
- **The progression Frey curve is elliptic** — for a primitive solution, each strict three-term triple gives a [nonsingular Frey curve](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/FreyCurve.html#TauCeti.ProgressionPowers.PrimitiveSolution.isElliptic_progressionFreyCurve) with discriminant [`64 t_i² t_j² t_h² / g⁶`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/FreyCurve.html#TauCeti.ProgressionPowers.progressionFreyCurve_Δ_eq_div), and ℓ [divides that discriminant's valuation](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/FreyCurve.html#TauCeti.ProgressionPowers.dvd_padicValRat_progressionFreyCurve_Δ) at each prime `p ≥ k`.
- **The progression generalized Fermat equation** — for a triple in progression, the signed factors satisfy [`A_i z_i^ℓ − 2A_j z_j^ℓ + A_h z_h^ℓ = 0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/SignedFactorization.html#TauCeti.ProgressionPowers.IsSignedFactorization.coeff_mul_pow_sub_two_mul_coeff_mul_pow_add_coeff_mul_pow_eq_zero). There is also an [equal-sum four-term relation](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/SignedFactorization.html#TauCeti.ProgressionPowers.IsSignedFactorization.coeff_mul_pow_add_coeff_mul_pow), which the second Frey family will use.

### Notable definitions and infrastructure

- [`PrimitiveSolution`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/Basic.html#TauCeti.ProgressionPowers.PrimitiveSolution), with its large-exponent strengthenings [`H`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/Basic.html#TauCeti.ProgressionPowers.PrimitiveSolution.H) and [`HPlus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/Basic.html#TauCeti.ProgressionPowers.PrimitiveSolution.HPlus), defined as explicit conjunctions. These are the hypotheses that every later headline theorem is stated under.
- The [smooth part](https://taucetiproject.org/docs/TauCeti/Data/Nat/Factorization/SmoothPart.html#Nat.smoothPart) of a natural number below a cutoff, which is the roadmap's `smallPart`. It is multiplicative, it is an exact divisor, and splitting it off leaves an ℓ-th power when the large valuations are divisible by ℓ. It is the carrier of the coefficients `A_i`, so the level bounds of §1.7 can be stated in terms of it.
- The [progression Frey curve](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/FreyCurve.html#TauCeti.ProgressionPowers.progressionFreyCurve), normalized by `g = gcd(t_i, 2t_j, t_h)` to pairwise coprime `a + b + c = 0`. It is [identified with the base change of the pinned integral Frey curve](https://taucetiproject.org/docs/TauCeti/NumberTheory/ProgressionPowers/FreyCurve.html#TauCeti.ProgressionPowers.progressionFreyCurve_eq_baseChange), so it does not introduce a second carrier.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.5 and 0.7–0.8 are proved. Missing are §0.6, the equal-sum quadruple set and its `κ`, and §0.9, the four finite-range prime-estimate propositions and the divisor bound.
- **Layer 1** is partial. §1.2 and §1.4 are done. Of §1.3, the native discriminant and `c₄` identities and the large-prime discriminant valuation are done, but minimality and semistability at odd primes are not. §§1.1 and 1.5–1.13 have not been started. That includes the second Frey family, the deletion-level bounds, the half-interval divisibility theorem and the comparison curve.
- **Layers 2, 4, 5, 6 and 7** are untouched.

## The frontier

- **Equal-sum quadruples (§0.6)** — define `I(k)` and `κ = j₁j₂ − i₁i₂` and prove `κ < 0` and `|κ| < k²`. The four-term relation for the signed factors is already proved.
- **Odd local properties of the first Frey curve (§1.3)** — prove minimality and semistability at every odd prime. Pairwise coprimality makes `c₄` a unit wherever an odd prime divides `Δ`, which needs the minimal/multiplicative criterion from EllipticCurves Layer 4.
- **Second Frey family (§§1.5–1.6)** — build `Y² = X(X² + 2κdX + κA)` with its discriminant `−64κ³A²B`, and prove its large-prime and half-interval local tests. This needs §0.6 first.
- **Prime-estimate adapter (§0.9)** — state the four finite-range propositions from AnalyticNumberTheoryPartI so that the headline theorems can carry them, and prove the divisor bound `τ(n) ≤ n^ε`.
- **Reduced-level bounds and half-interval primes (§§1.7–1.9)** — these need the residual comparison interfaces of §1.1, which come from SerreWeightAndLevelOptimisation and EllipticCurveModularityPartII. That dependency is the first real blocker past the elementary arithmetic.
