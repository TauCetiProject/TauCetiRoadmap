<!--tauceti-status:v1 {"roadmap":"RotationDiscrepancy","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the one-block bound 3.2, the discrepancy digit bound of 3.3, the bounded-quotient estimates 3.4 and the golden rotation 3.5","state":"partial"}],"readme_sha":"f342c61c156361c5111ac3285c21a673b752e0f5fde6915a32fe1d879e898081","roadmap":"RotationDiscrepancy","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: RotationDiscrepancy

This file documents the status of the RotationDiscrepancy roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the three layers are done: Layer 1 is the Ostrowski numeration of `ℕ` by convergent denominators, and Layer 2 is the Denjoy–Koksma inequality. Layer 3 is partial. Its concatenation inequality and the arithmetic digit bound are in, but no bound on the discrepancy of the orbit `{jα}` has been proved yet.

### Named results

- **The Denjoy–Koksma inequality**: if `p/q` is in lowest terms with `|α − p/q| ≤ 1/q²` and `f` has period `1` and bounded variation, then the sum of `f` over `q` consecutive orbit points differs from `q ∫₀¹ f` by at most the variation of `f` over a period, from any starting point ([`TauCeti.denjoyKoksma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/DenjoyKoksma.html#TauCeti.denjoyKoksma)). The case where `q` is a convergent denominator holds for every real `α` ([`TauCeti.denjoyKoksma_convDen`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Discrepancy/DenjoyKoksma.html#TauCeti.denjoyKoksma_convDen)).
- **Ostrowski's numeration theorem**: for an irrational base `ξ`, every natural number is a sum `Σ b_k q_k` of convergent denominators with admissible digits, and in only one way ([`TauCeti.existsUnique_isOstrowskiRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/Representation.html#TauCeti.existsUnique_isOstrowskiRep)).
- **Ostrowski digits of the golden ratio are Zeckendorf digits**: for `φ`, the digit of `q_k = fib (k + 1)` is one exactly when that Fibonacci number occurs in the Zeckendorf representation ([`TauCeti.IsOstrowskiRep.goldenRatio_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Zeckendorf.html#TauCeti.IsOstrowskiRep.goldenRatio_apply)).
- **The digit bound by partial quotients**: for a representation supported below `n + 1`, the sum of `b_k + 1` over the nonzero digits is at most `a₁ + ⋯ + a_{n+1}`. This is the arithmetic second bound of Niederreiter's Theorem 3.3 ([`TauCeti.IsOstrowskiRep.sum_support_le_sum_partQuot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Ostrowski/DigitBound.html#TauCeti.IsOstrowskiRep.sum_support_le_sum_partQuot)).
- **The concatenation inequality**: star discrepancy weighted by sample size does not increase when samples are appended (`TauCeti.add_mul_starDiscrepancy_append_le`). This is the triangle inequality that will add up the blocks in Layer 3.

### Notable definitions and infrastructure

- **Natural partial quotients**: `Real.partQuot` and the recurrence `q_{k+2} = a_{k+2} q_{k+1} + q_k`, which let the numeration be done in `ℕ`. In the golden-ratio case, [all partial quotients are one](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.html#Real.partQuot_goldenRatio), which is the input the golden-rotation bound 3.5 needs.
- **Admissible digit strings**: `TauCeti.IsOstrowskiRep` is defined by the partial-sum condition and shown equivalent to the three digit conditions. The value of a string is called `weight` in the library, where the README has `ostrowskiValue`. The block decomposition of Layer 3 is meant to build on it.
- **Bounded variation on a period**: a function of bounded variation [stays within its variation of its mean on an interval](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/IntervalIntegral.html#BoundedVariationOn.norm_sub_inv_smul_integral_le), and a periodic function [has the same variation over every interval of one period](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/BoundedVariation.html#Function.Periodic.eVariationOn_Icc_add). Together these are the per-arc estimates behind Denjoy–Koksma.

### Roadmap coverage

Layers 1 and 2 are done. Layer 1 covers partial quotients (1.1), admissibility (1.2), existence and uniqueness (1.3) and the golden ratio (1.4). Layer 2 covers the inequality (2.1) and its specialisation to convergent denominators (2.2). Layer 3 is partial: target 3.1 is in, and so is the arithmetic half of 3.3. The one-block bound 3.2, the discrepancy bound of 3.3, the estimates of 3.4 under bounded partial quotients and the golden-rotation bound 3.5 have not been proved. The README notes that Layer 3 does not use Layer 2, so finishing Denjoy–Koksma does not shorten the path to the discrepancy bounds.

## The frontier

- **One block (3.2)**: prove that `q_k` times the star discrepancy of any `q_k` consecutive orbit points is less than `1 + q_k/q_{k+1}`, uniformly in the starting index. The README's proof uses the perturbation lemma `starDiscrepancy_perturb` of ProbabilisticAndMetricNumberTheory §2.7, and none of the supplied material shows that lemma is available.
- **The digit bound for discrepancy (3.3)**: prove `N D*_N(α) < Σ_{b_k ≠ 0} (b_k + 1)`. The concatenation inequality, the Ostrowski representation and the arithmetic bound are all in place, so 3.2 is the only missing input.
- **Bounded partial quotients (3.4)**: the `O(log N)` bound when the averages of the partial quotients are bounded, the explicit constant `G(K)` through `boundedQuotientConst`, and the corollary for badly approximable `α`. All of these follow from 3.3. The corollary also needs `bounded_partial_denominators_iff_badlyApproximable` from ProbabilisticAndMetricNumberTheory §4.10.
- **The golden rotation (3.5)**: `N D*_N(φ) < (2/log 2) log(N + 1)` is the case `K = 1` of 3.4. The golden-ratio partial quotients it needs are already proved.
