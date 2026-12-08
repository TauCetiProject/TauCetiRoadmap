<!--tauceti-status:v1 {"roadmap":"RotationDiscrepancy","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"denjoyKoksma for reduced p/q with |α − p/q| ≤ 1/q², and denjoyKoksma_convDen at convergent denominators","state":"untouched"},{"id":"Layer 3","remaining":"the one-block bound 3.2, the discrepancy digit bound of 3.3, the bounded-quotient estimates 3.4 and the golden rotation 3.5","state":"partial"}],"readme_sha":"e2c996c39037c1d0a0cc9257a31132c2ac4b43611e5d69318863e8dd9132ad03","roadmap":"RotationDiscrepancy","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: RotationDiscrepancy

This file documents the status of the RotationDiscrepancy roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Ostrowski numeration of `ℕ` by convergent denominators, is done, including its identification with Zeckendorf's system for the golden ratio. Layer 3 is partial: the concatenation inequality and the arithmetic digit bound are in, but no discrepancy bound for the orbit `{jα}` has been proved. The Denjoy–Koksma inequality of Layer 2 has not been started.

### Named results

- **Ostrowski's numeration theorem** — for an irrational base `ξ`, every natural number is, in exactly one way, a sum `Σ b_k q_k` of convergent denominators with admissible digits ([`TauCeti.existsUnique_isOstrowskiRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/Representation.html#TauCeti.existsUnique_isOstrowskiRep)). Uniqueness alone holds for every base ([`TauCeti.IsOstrowskiRep.eq_of_weight_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/Representation.html#TauCeti.IsOstrowskiRep.eq_of_weight_eq)).
- **Ostrowski digits of the golden ratio are Zeckendorf digits** — for `φ`, the digit of `q_k = fib (k + 1)` is one exactly when that Fibonacci number occurs in the Zeckendorf representation ([`TauCeti.IsOstrowskiRep.goldenRatio_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Zeckendorf.html#TauCeti.IsOstrowskiRep.goldenRatio_apply)). Equivalently, admissibility means binary digits with no two adjacent ones ([`TauCeti.isOstrowskiRep_goldenRatio_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Zeckendorf.html#TauCeti.isOstrowskiRep_goldenRatio_iff)).
- **The digit bound by partial quotients** — for a representation supported below `n + 1`, the sum of `b_k + 1` over the nonzero digits is at most `a₁ + ⋯ + a_{n+1}`, the second bound of Niederreiter's Theorem 3.3 ([`TauCeti.IsOstrowskiRep.sum_support_le_sum_partQuot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/DigitBound.html#TauCeti.IsOstrowskiRep.sum_support_le_sum_partQuot)).
- **The concatenation inequality** — size-weighted star discrepancy is subadditive under appending samples, the triangle inequality used to add up blocks (`TauCeti.add_mul_starDiscrepancy_append_le`, beside the star discrepancy in `TauCeti/NumberTheory/Discrepancy/Star.lean`).

### Notable definitions and infrastructure

- **Natural partial quotients**: `Real.partQuot`, together with the recurrence `q_{k+2} = a_{k+2} q_{k+1} + q_k`. This lets the rest of the roadmap do its arithmetic in `ℕ`. The golden-ratio case is evaluated: [all partial quotients are one](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#Real.partQuot_goldenRatio) and [the denominators are Fibonacci numbers](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#Real.convDen_goldenRatio).
- **Admissible digit strings**: `TauCeti.IsOstrowskiRep`, defined by the partial-sum condition and shown equivalent to the three digit conditions (`TauCeti.isOstrowskiRep_iff`). The value of a string is called `weight` in the library, where the README has `ostrowskiValue`. The block decomposition of Layer 3 will be built on this definition.

### Roadmap coverage

Layer 1 is done: partial quotients and their recurrence (1.1), admissibility and its digit characterisation (1.2), existence, uniqueness and the leading-index criterion (1.3), and the golden ratio (1.4). Layer 2 is untouched: neither `denjoyKoksma` nor `denjoyKoksma_convDen` appears. Layer 3 is partial. Target 3.1 is in, and so is the arithmetic second half of 3.3. The one-block bound 3.2, the discrepancy bound of 3.3, the bounded-quotient estimates of 3.4 and the golden-rotation bound 3.5 have not been proved.

## The frontier

- **One block (3.2)**: prove `q_k D*` of a block of `q_k` consecutive orbit points is less than `1 + q_k/q_{k+1}`, uniformly in the starting index. The README's proof uses the perturbation lemma `starDiscrepancy_perturb` of ProbabilisticAndMetricNumberTheory §2.7, which does not appear among the published declarations, so it may have to be supplied first.
- **The digit bound for discrepancy (3.3)**: prove `N D*_N(α) < Σ_{b_k ≠ 0} (b_k + 1)`. The concatenation inequality, the Ostrowski representation and the arithmetic bound are all available, so only 3.2 is missing.
- **Bounded partial quotients (3.4)**: the `O(log N)` bound under bounded averages, the explicit constant `G(K)` with `boundedQuotientConst`, and the badly approximable corollary. All of these follow 3.3, and the corollary also needs `bounded_partial_denominators_iff_badlyApproximable` from ProbabilisticAndMetricNumberTheory §4.10.
- **The golden rotation (3.5)**: `N D*_N(φ) < (2/log 2) log(N + 1)` is the case `K = 1` of 3.4, and the needed golden-ratio partial quotients are already in place.
- **Denjoy–Koksma (Layer 2)**: the inequality for reduced `p/q` with `|α − p/q| ≤ 1/q²` and its specialisation to convergent denominators. It is independent of everything else here and can start at any time.
