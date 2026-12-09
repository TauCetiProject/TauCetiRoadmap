<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartV","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"Siegel indefinite count via the all-order L(1,chi_D) mean; Davenport-Heilbronn and all later field and class-group counts","state":"partial"}],"readme_sha":"22ec02f20ba44ad76515831e36489a21e3f9a7ba18b92c43c8708b430c4b8adc","roadmap":"ArithmeticStatisticsPartV","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ArithmeticStatisticsPartV

This file documents the status of the ArithmeticStatisticsPartV roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, and only its classical quadratic corner has started. Mertens' count of positive definite binary quadratic forms is proved with an explicit error, and the quadratic-character interval bound is in place. The Siegel count of indefinite forms is partial: its first analytic step has landed. Nothing in the supplied material establishes any of the roadmap's field counts or class-group means, from Davenport–Heilbronn onwards. This is the roadmap's first report, so that judgement rests on this window alone.

### Named results

- **Mertens' count of positive definite forms** — the `SL₂(ℤ)`-classes of positive definite integral binary quadratic forms of discriminant `−D`, primitive or not, summed over `0 < D < X`, number `(π/18)X^{3/2} + O(X log X)`, with the error at most `48 X log X` for `X ≥ 2` ([`abs_finsum_nat_card_orbitRel_quotient_posDef_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/ClassNumberSum.html#TauCeti.BinaryQuadraticForm.abs_finsum_nat_card_orbitRel_quotient_posDef_sub_le)).
- **The Pólya–Vinogradov inequality** — every partial sum of a nonprincipal complex Dirichlet character modulo `N` has norm at most `2√N(1 + log N)`. Companion forms cover arbitrary intervals, intervals with negative endpoints and progressions whose step is a unit modulo the conductor ([`norm_sum_Icc_le_of_ne_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_sum_Icc_le_of_ne_one), [`norm_sum_range_add_mul_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_sum_range_add_mul_le)).
- **Pólya–Vinogradov for Kronecker characters** — for a nonsquare discriminant `D ≡ 0, 1 (mod 4)`, the partial sums of `(D/·)` are at most `√|D|(1 + log|D|)` whether or not the character is primitive. This is the uniformity in `D` that the roadmap's all-order `L`-value mean needs ([`norm_sum_Icc_kroneckerChar_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Truncation.html#TauCeti.norm_sum_Icc_kroneckerChar_le)).
- **Truncation of `L(1, χ_D)`** — the partial sum of the Dirichlet series up to `K` is within `2√|D|(1 + log|D|)/(K + 1)` of `L(1, χ_D)`, which is the first step of the direct proof of Siegel's count ([`norm_LFunction_kroneckerChar_one_sub_sum_Icc_div_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Truncation.html#TauCeti.norm_LFunction_kroneckerChar_one_sub_sum_Icc_div_le)).

### Notable definitions and infrastructure

- **Reduction theory for positive definite forms.** The number of classes of discriminant `−D` equals the number of reduced forms ([`nat_card_orbitRel_quotient_posDef`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Reduction.html#TauCeti.BinaryQuadraticForm.nat_card_orbitRel_quotient_posDef)). This turns class counting into lattice-point counting, and the Siegel and Davenport counts will need the same step.
- **Conductor decomposition of discriminants.** Every nonzero discriminant is `f²D₀` with `D₀` fundamental ([`exists_isFundamentalDiscr_eq_sq_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FundamentalDiscriminant.html#Int.exists_isFundamentalDiscr_eq_sq_mul)). Together with the [identification of fundamental-discriminant characters with Kronecker symbols](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/Realization.html#TauCeti.Multiquadratic.fundamentalDiscriminantCharCast_eq_kroneckerChar), it lets results for imprimitive characters be reduced to primitive ones.

### Roadmap coverage

Layer 3 is the roadmap's only layer, and it is partial. In §3.6, the Mertens count and the quadratic-character interval bound are done. The Siegel count of indefinite forms is partial: Pólya–Vinogradov and the `L(1, χ_D)` truncation are in, but the average of `L(1, χ_D)` over discriminants and the comparison between order class numbers and regulators are not. The quoted classical counts are therefore not yet assembled. Nothing in the supplied material shows any progress on the cubic splitting densities and the Davenport–Heilbronn count (§3.2), the mean of three-torsion (§3.3–3.5), the Bhargava and Bhargava–Shankar–Wang counts (§3.7), the four-rank moments (§3.8, §3.22), Malle's conjecture and Klüners' counterexample (§3.9), or the later sections on torsion bounds, wreath counts, governing fields and monogenic fields (§3.19–3.37).

## The frontier

- **All-order quadratic `L`-value mean** — prove `Σ_{0<D≤T} L(1, χ_D) = (ζ(2)/(2ζ(3)))T + O(√T log 2T)` over nonsquare `D ≡ 0, 1 (mod 4)`. The truncation and the Pólya–Vinogradov bounds are in hand. What remains is averaging `χ_D(n)` over `D`: the square-`n` diagonal giving `ζ(2)/(2ζ(3))`, and the progressions modulo eight and the alternating `b = 2` case.
- **Siegel count of indefinite forms** — after the mean, compare `h_D^prim log ε_D` with `√D L(1, χ_D)` for nonfundamental `D` through the order class-number sequence, then apply Abel summation with weight `√D`. The roadmap lists Mathlib's `NumberField.dedekindZeta_residue` and `NumberField.Units.regulator` as inputs.
- **Quoted classical counts** — with Mertens done, this needs the Siegel count, together with Davenport's cubic-form count from ArithmeticStatisticsPartIII and the Delone–Faddeev parametrization from ArithmeticStatisticsPartII.
- **Davenport–Heilbronn count of cubic fields** — the model theorem of the roadmap. The supplied material shows no progress on it. It needs the splitting-type densities of §3.2 and a maximality sieve on top of Part III's orbit counts.
- **Prime-factor patterns (§3.31)** — the other listed consumer of the interval bound, whose input is now available.
