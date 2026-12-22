<!--tauceti-status:v1 {"roadmap":"RotationDiscrepancy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the badly approximable corollary of 3.4, which needs bounded partial quotients to be shown equivalent to bad approximability","state":"partial"}],"readme_sha":"f342c61c156361c5111ac3285c21a673b752e0f5fde6915a32fe1d879e898081","roadmap":"RotationDiscrepancy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RotationDiscrepancy

This file documents the status of the RotationDiscrepancy roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is essentially done. Layers 1 and 2 (the Ostrowski numeration and the Denjoy–Koksma inequality) are complete. Layer 3 has its discrepancy bounds for the orbit `{jα}`, up to the golden rotation and the explicit constant `G(K)`. Only the badly approximable corollary of 3.4 is missing.

### Named results

- **The golden rotation is low-discrepancy** — for every `N ≥ 1`, the first `N` points of the rotation by `φ` satisfy `N D*_N < (2/log 2) log(N + 1)` ([`TauCeti.natCast_mul_starDiscrepancy_fract_goldenRatio_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#TauCeti.natCast_mul_starDiscrepancy_fract_goldenRatio_lt)).
- **Niederreiter's bound for bounded partial quotients** — if every partial quotient of an irrational `α` is at most `K`, then `N D*_N(α) < G(K) log(N + 1)`, with `G(K) = 2/log 2` for `K ≤ 3` and `(K + 1)/log(K + 1)` beyond ([`Irrational.natCast_mul_starDiscrepancy_fract_lt_of_partQuot_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#Irrational.natCast_mul_starDiscrepancy_fract_lt_of_partQuot_le)). The weaker `O(log N)` form for bounded averages of the partial quotients is also proved ([`Irrational.exists_natCast_mul_starDiscrepancy_fract_le_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#Irrational.exists_natCast_mul_starDiscrepancy_fract_le_log)).
- **The digit bound for the discrepancy of a rotation** — if `b` is the Ostrowski representation of `N`, then `N D*_N(α)` is less than the sum of `b_k + 1` over the nonzero digits ([`TauCeti.natCast_mul_starDiscrepancy_fract_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#TauCeti.natCast_mul_starDiscrepancy_fract_lt)).
- **The Denjoy–Koksma inequality** — if `p/q` is in lowest terms with `|α − p/q| ≤ 1/q²` and `f` has period `1` and bounded variation, then summing `f` over `q` consecutive orbit points gives `q ∫₀¹ f` to within the variation of `f` over a period ([`TauCeti.denjoyKoksma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/DenjoyKoksma.html#TauCeti.denjoyKoksma)).
- **Ostrowski's numeration theorem** — for an irrational base, every natural number is a sum of convergent denominators with admissible digits in exactly one way ([`TauCeti.existsUnique_isOstrowskiRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/Representation.html#TauCeti.existsUnique_isOstrowskiRep)). For the golden ratio it [coincides with Zeckendorf's representation](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Zeckendorf.html#TauCeti.IsOstrowskiRep.goldenRatio_apply).

### Notable definitions and infrastructure

- **One block at a convergent denominator**: any `q_k` consecutive orbit points have weighted star discrepancy less than `1 + q_k/q_{k+1}`, from every starting point ([`Real.convDen_mul_starDiscrepancy_block_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#Real.convDen_mul_starDiscrepancy_block_lt)). It is derived from a general estimate for samples displaced from a [reduced rational grid](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#TauCeti.mul_starDiscrepancy_fract_le_of_sub_mem_Icc). This is the step that turned the arithmetic of Layer 1 into discrepancy bounds.
- **Concatenation of samples**: weighted star discrepancy is subadditive under appending samples ([`TauCeti.add_mul_starDiscrepancy_append_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Star.html#TauCeti.add_mul_starDiscrepancy_append_le)). Its orbit form [adds up the blocks](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/Rotation.html#Real.weight_mul_starDiscrepancy_fract_le) of an Ostrowski decomposition.
- **The constant `G(K)`** ([`Nat.boundedQuotientConst`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/DigitBound.html#Nat.boundedQuotientConst)): the Ostrowski digit cost of `N` is [at most `G(K) log(N + 1)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/DigitBound.html#TauCeti.IsOstrowskiRep.sum_support_le_boundedQuotientConst_mul_log) when the digits are at most `K`.

### Roadmap coverage

Layers 1 and 2 are done: partial quotients, admissibility, existence and uniqueness, the golden ratio (1.1–1.4), the Denjoy–Koksma inequality and its form at convergent denominators (2.1–2.2). Layer 3 is done except for one item. The concatenation inequality (3.1), the one-block bound (3.2), both halves of the digit bound (3.3), the two bounded-quotient estimates of 3.4 and the golden rotation (3.5) are proved. Still missing is the corollary of 3.4 for badly approximable `α`, `exists_natCast_mul_starDiscrepancy_fract_le_log_of_badlyApproximable`: a search of the index finds no such declaration.

## The frontier

- **The badly approximable corollary (3.4)**: derive `N D*_N(α) ≤ C log N` for badly approximable `α` from the bounded-quotient estimate, applied to `Int.fract α`. The README routes it through `bounded_partial_denominators_iff_badlyApproximable` of ProbabilisticAndMetricNumberTheory §4.10, and the index shows no declaration relating bounded partial quotients to `TauCeti.BadlyApproximable`. That equivalence is the real prerequisite.
- **Quadrature along the orbit**: the README's downstream remark, composing the bounded-quotient bound with Koksma's inequality to bound the error of averaging a function of bounded variation along `{jα}`. It carries no Lean name here, and the index holds no Koksma inequality to compose it with.
