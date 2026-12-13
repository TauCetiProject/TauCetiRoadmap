<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartV","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"Siegel count: order class-number/regulator vs L(1,chi_D) comparison and Abel summation; Davenport-Heilbronn and all later field and class-group counts","state":"partial"}],"readme_sha":"e41b8707469e396a7f9ca14119388990364c6c212ef3956733149fbffebfb287","roadmap":"ArithmeticStatisticsPartV","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ArithmeticStatisticsPartV

This file documents the status of the ArithmeticStatisticsPartV roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, and only its classical quadratic corner has started. Mertens' count of positive definite forms and the quadratic-character interval bound are done. For Siegel's count of indefinite forms, the analytic half is now done: the all-order mean of `L(1, χ_D)`. The algebraic comparison with class numbers and regulators, and the final summation, are still missing. Nothing in the supplied material establishes any of the roadmap's field counts or class-group means, from Davenport–Heilbronn onwards.

### Named results

- **Mertens' count of positive definite forms** — the `SL₂(ℤ)`-classes of positive definite integral binary quadratic forms of discriminant `−D`, primitive or not, summed over `0 < D < X`, number `(π/18)X^{3/2} + O(X log X)`, with the error at most `48 X log X` for `X ≥ 2` ([`abs_finsum_nat_card_orbitRel_quotient_posDef_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/ClassNumberSum.html#TauCeti.BinaryQuadraticForm.abs_finsum_nat_card_orbitRel_quotient_posDef_sub_le)).
- **The mean value of `L(1, χ_D)` over all quadratic orders** — summed over nonsquare discriminants `0 < D ≤ T`, `D ≡ 0, 1 (mod 4)`, the values `L(1, χ_D)` of the possibly imprimitive Kronecker characters equal `(ζ(2)/(2ζ(3)))·T + O(√T log T)`, with the error at most `22√T(1 + log T)` ([`norm_sum_kroneckerLFunction_one_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/MeanValue.html#TauCeti.norm_sum_kroneckerLFunction_one_sub_le)).
- **The Pólya–Vinogradov inequality** — every partial sum of a nonprincipal complex Dirichlet character modulo `N` has norm at most `2√N(1 + log N)`, with companion forms for arbitrary intervals and progressions ([`norm_sum_Icc_le_of_ne_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_sum_Icc_le_of_ne_one)).
- **Pólya–Vinogradov for Kronecker symbols** — for a nonsquare discriminant `D ≡ 0, 1 (mod 4)`, the partial sums of `(D/n)` are at most `√|D|(1 + log|D|)` whether or not the character is primitive. This uniformity in `D` is what the mean value needs ([`abs_sum_Icc_kroneckerSym_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Truncation.html#TauCeti.abs_sum_Icc_kroneckerSym_le), [`norm_sum_Icc_kroneckerChar_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Truncation.html#TauCeti.norm_sum_Icc_kroneckerChar_le)).
- **Quadratic reciprocity for Kronecker symbols at `D ≡ 1 (mod 4)`** — for a positive numerator `D ≡ 1 (mod 4)`, `(D/n) = (n/D)` for every integer `n`. This turns averages over `D` into character sums in `D` ([`kroneckerSym_quadratic_reciprocity_one_mod_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/KroneckerSymbol.html#TauCeti.kroneckerSym_quadratic_reciprocity_one_mod_four)).

### Notable definitions and infrastructure

- **Reduction theory for positive definite forms.** The number of classes of discriminant `−D` equals the number of reduced forms ([`nat_card_orbitRel_quotient_posDef`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Reduction.html#TauCeti.BinaryQuadraticForm.nat_card_orbitRel_quotient_posDef)). This turns class counting into lattice-point counting.
- **The Kronecker `L`-function of a discriminant.** [`kroneckerLFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/KroneckerLFunction.html#TauCeti.kroneckerLFunction) gives `L(s, χ_D)` as a function of the integer `D` and is zero off the discriminants.
- **Conductor decomposition of discriminants.** Every nonzero discriminant is `f²D₀` with `D₀` fundamental ([`exists_isFundamentalDiscr_eq_sq_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FundamentalDiscriminant.html#Int.exists_isFundamentalDiscr_eq_sq_mul)). This is the starting point for comparing order class numbers with field class numbers.

### Roadmap coverage

Layer 3 is the roadmap's only layer, and it is partial. In §3.6, the Mertens count and the quadratic-character interval bound are done. The Siegel count of indefinite forms is partial. Its analytic input, the truncated and averaged `L(1, χ_D)`, is now complete. Still missing are the order-class comparison `h_D^prim log ε_D = √D L(1, χ_D)` for nonfundamental `D`, the Abel summation and the all-form corollary. The quoted classical counts are therefore not yet assembled. Nothing in the supplied material shows any progress on the cubic splitting densities and the Davenport–Heilbronn count (§3.2), the mean of three-torsion and its secondary terms (§§3.3–3.5), the Bhargava and Bhargava–Shankar–Wang counts (§3.7), the four-rank moments (§§3.8, 3.22), Malle's conjecture and Klüners' counterexample (§3.9), or the later sections on torsion bounds, wreath counts, governing fields, Pell bounds and monogenic fields (§§3.19–3.37).

## The frontier

- **Order class numbers against `L`-values** — prove `h_D^prim log ε_D = √D L(1, χ_D)` for every positive nonsquare discriminant `D = D₀f²`. This uses the order-class exact sequence and the index of totally positive units, so that the unit index cancels against the regulator. The roadmap names Mathlib's `NumberField.dedekindZeta_residue` and `NumberField.Units.regulator` as inputs.
- **Siegel count of indefinite forms** — with the comparison above, Abel summation with weight `√D` turns the landed mean into `Σ_{0<D<X} h_D^prim log ε_D = π²X^{3/2}/(18ζ(3)) + O(X log X)`. Summing over contents `g` then gives the all-form constant `π²/18`.
- **Quoted classical counts** — once Siegel's count is in, this needs only Davenport's cubic-form count from ArithmeticStatisticsPartIII and the Delone–Faddeev parametrization from ArithmeticStatisticsPartII.
- **Davenport–Heilbronn count of cubic fields** — the model theorem of the roadmap. The supplied material shows no progress on it. It needs the splitting-type densities of §3.2 and a maximality sieve on top of Part III's orbit counts.
- **Restricted radicands and Pell bounds (§3.31)** — the other listed consumer of the interval bound, whose input is available. It also depends on four-rank and matrix-kernel results from ArithmeticStatisticsPartIV.
