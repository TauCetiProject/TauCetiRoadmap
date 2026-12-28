<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartV","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"maximal-form densities and R(f)/pR(f) dictionary (§3.2); h·log ε vs L(1,χ_D) and Abel summation (§3.6); Davenport-Heilbronn and all later counts","state":"partial"}],"readme_sha":"739dd327469b138d687fc21e207465a8c7869417352bc7c2946fec29779e02ab","roadmap":"ArithmeticStatisticsPartV","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ArithmeticStatisticsPartV

This file documents the status of the ArithmeticStatisticsPartV roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's single layer has two substantially built corners. In §3.6, Mertens' count and the analytic half of Siegel's count are done. In §3.2, the cubic splitting symbol, its local sets and its counts over finite fields are done. No field count or class-group mean has been established, from Davenport–Heilbronn onwards.

### Named results

- **Mertens' count of positive definite forms** — the `SL₂(ℤ)`-classes of positive definite integral binary quadratic forms of discriminant `−D`, summed over `0 < D < X`, number `(π/18)X^{3/2} + O(X log X)`, with the error at most `48 X log X` for `X ≥ 2` ([`abs_finsum_nat_card_orbitRel_quotient_posDef_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/ClassNumberSum.html#TauCeti.BinaryQuadraticForm.abs_finsum_nat_card_orbitRel_quotient_posDef_sub_le)).
- **The mean value of `L(1, χ_D)` over all quadratic orders** — summed over nonsquare discriminants `0 < D ≤ T`, the values at 1 of the possibly imprimitive Kronecker `L`-functions equal `(ζ(2)/(2ζ(3)))·T + O(√T log T)`, with explicit error `22√T(1 + log T)` ([`norm_sum_kroneckerLFunction_one_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/MeanValue.html#TauCeti.norm_sum_kroneckerLFunction_one_sub_le)).
- **The Pólya–Vinogradov inequality** — partial sums of a nonprincipal complex Dirichlet character modulo `N` have norm at most `2√N(1 + log N)` ([`norm_sum_Icc_le_of_ne_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PolyaVinogradov.html#DirichletCharacter.norm_sum_Icc_le_of_ne_one)). It is also proved for Kronecker symbols `(D/n)`, uniformly in `D` and with no primitivity assumption ([`abs_sum_Icc_kroneckerSym_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Truncation.html#TauCeti.abs_sum_Icc_kroneckerSym_le)).
- **Binary cubic forms over `𝔽_q` by splitting type** — the forms with symbols `(111)`, `(12)`, `(3)`, `(1²1)` and `(1³)` number `(q−1)²q(q+1)/6`, `/2` and `/3`, then `(q−1)q(q+1)` and `(q−1)(q+1)`. This is the count behind Davenport–Heilbronn's Lemma 17. An example is [`three_mul_ncard_setOf_splittingSymbol_eq_three`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Cubic/SplittingSymbol/Card.html#Cubic.three_mul_ncard_setOf_splittingSymbol_eq_three), the count of irreducible forms.
- **Quadratic reciprocity for Kronecker symbols at `D ≡ 1 (mod 4)`** — for positive `D ≡ 1 (mod 4)`, `(D/n) = (n/D)` for every integer `n` ([`kroneckerSym_quadratic_reciprocity_one_mod_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/KroneckerSymbol.html#TauCeti.kroneckerSym_quadratic_reciprocity_one_mod_four)).

### Notable definitions and infrastructure

- **The splitting symbol.** [`Cubic.splittingSymbol`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Cubic/SplittingSymbol/Basic.html#Cubic.splittingSymbol) records the degrees and multiplicities of the irreducible factors of a binary cubic form over any field. It is proved to take only the five classical values and to be invariant under the twisted `GL₂` action. Every later density in §3.2 is indexed by it.
- **The local sets `T_p(σ)`, `V_p` and `Y_p`.** [`splittingSymbolSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/DavenportHeilbronn/SplittingSymbol.html#TauCeti.Cubic.splittingSymbolSet) and [`maximalNotTotallyRamifiedSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/DavenportHeilbronn/SplittingSymbol.html#TauCeti.Cubic.maximalNotTotallyRamifiedSet) cut the Davenport–Heilbronn set `U_p` by symbol. They come with `GL₂(ℤ)`-invariance and dependence only on residues modulo `p` or `p²`, which is what the sieve over primes needs.
- **The Kronecker `L`-function of a discriminant.** [`kroneckerLFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/KroneckerLFunction.html#TauCeti.kroneckerLFunction) gives `L(s, χ_D)` as a function of the integer `D`. Siegel's count averages it.

### Roadmap coverage

Layer 3 is partial.

- **§3.6.** The Mertens count and the quadratic-character interval bound are done. Siegel's count of indefinite forms is partial. Its analytic mean is proved, but the identity `h_D^prim log ε_D = √D L(1, χ_D)` for nonfundamental `D` is missing. The tree has the class number formula only for real quadratic fields ([`LFunction_one_eq_two_mul_classNumber_mul_regulator_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/DedekindZeta.html#TauCeti.NumberField.LFunction_one_eq_two_mul_classNumber_mul_regulator_div)). Abel summation, the all-form corollary and the quoted counts are also missing.
- **§3.2.** The splitting-symbol node is done. The splitting-type counts are done over finite fields and are tied to `T_p(σ)` by reduction, but they are not restated as `p`-adic densities. Searches found nothing for the rest of §3.2: the comparison of the symbol with `R(f)/pR(f)`, the densities of maximal forms (Lemmas 18–19), the identification of maximal irreducible rings with rings of integers, and the Davenport–Heilbronn count.
- **Everything else.** Searches found nothing for the three-torsion means and secondary terms (§§3.3–3.5), the Bhargava counts (§3.7), the four-rank moments (§§3.8, 3.22), Malle's conjecture and Klüners' counterexample (§3.9), or the later sections.

## The frontier

- **Densities of maximal forms** — show that a proportion `(p−1)/p` of `T_p(1²1)` and of `T_p(1³)` lies in `U_p`, and that the unramified symbols lie in `U_p` entirely. Summing then gives `μ_p(U_p) = (1−p⁻²)(1−p⁻³)` and `μ_p(V_p) = (1−p⁻²)²`. The symbol counts and the Davenport–Heilbronn criterion ([`isMaximalAt_iff_mem_davenportHeilbronnSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Cubic/Maximality.html#Cubic.CubicAlgebra.isMaximalAt_iff_mem_davenportHeilbronnSet)) are both in place.
- **The symbol as the splitting of `p`** — identify `R(f)/pR(f)` with the algebra of the symbol, then read off the splitting type of `p` in `K` when `f ∈ U_p`.
- **Order class numbers against `L`-values** — prove `h_D^prim log ε_D = √D L(1, χ_D)` for every positive nonsquare `D = D₀f²`. The field case and Gauss's cycle classification already exist. What remains is the order-class exact sequence and the unit index.
- **Siegel count of indefinite forms** — after that identity, Abel summation with weight `√D` turns the proved mean into `π²X^{3/2}/(18ζ(3)) + O(X log X)`.
- **The Davenport–Heilbronn count** — after the densities, sieve for maximality on top of Part III's congruence-condition count and its uniformity estimate for nonmaximal forms.
