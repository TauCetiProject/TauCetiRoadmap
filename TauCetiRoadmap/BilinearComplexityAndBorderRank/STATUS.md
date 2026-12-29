<!--tauceti-status:v1 {"roadmap":"BilinearComplexityAndBorderRank","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"700069925b104203c88d88ec0872d464c19ed1e28d5323d5027614f86e63d462","roadmap":"BilinearComplexityAndBorderRank","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: BilinearComplexityAndBorderRank

This file documents the status of the BilinearComplexityAndBorderRank roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. Every milestone of the three layers is proved, from the comparison `L ≤ R ≤ 2L` of multiplications with rank, through border rank and Bini's theorem, up to the summit, Schönhage's asymptotic sum inequality with its bound `ω < 2.55`. The results hold over commutative rings or semirings, which is more general than the fields the README asks for.

### Named results

- **Schönhage's asymptotic sum inequality** — for every finite family of rectangular matrix multiplication tensors, the sum of the `(kᵢmᵢnᵢ)^(ω/3)` is at most the border rank of their direct sum ([`sum_rpow_matMulExponent_div_three_le_borderRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/AsymptoticSum.html#TauCeti.CoordTensor.sum_rpow_matMulExponent_div_three_le_borderRank)). The family needs no hypothesis. Applied to Schönhage's example `⟨4, 1, 4⟩ ⊕ ⟨1, 9, 1⟩` it gives `16^(ω/3) + 9^(ω/3) ≤ 17`, so [`ω < 2.55`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/AsymptoticSum.html#TauCeti.CoordTensor.matMulExponent_lt_d2).
- **Bini's theorem and the bound of Bini, Capovani, Lotti and Romani** — `(abc)^(ω/3)` is at most the border rank of `⟨a, b, c⟩` ([`rpow_matMulExponent_div_three_le_borderRank_mmRect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Bini.html#TauCeti.CoordTensor.rpow_matMulExponent_div_three_le_borderRank_mmRect)). The ten-term approximate decomposition of `⟨2, 2, 3⟩` then gives `12^(ω/3) ≤ 10`, so [`ω < 2.78`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Bini.html#TauCeti.CoordTensor.matMulExponent_lt_139_div_50).
- **Bläser's lemma on disjoint copies** — if `f` disjoint copies of `⟨k, m, n⟩` have rank `g`, then `(kmn)^(ω/3) ≤ ⌈g / f⌉` ([`rpow_matMulExponent_div_three_le_ceil_tensorRank_div`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/DisjointCopies.html#TauCeti.CoordTensor.rpow_matMulExponent_div_three_le_ceil_tensorRank_div)).
- **Bläser's interpolation lemma** — an approximate decomposition of degree `h` with `r` terms bounds the tensor rank by `C(h + 2, 2) r`, over every field ([`tensorRank_le_choose_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition.tensorRank_le_choose_mul)).
- **Multiplications and rank** — for the bilinear forms of an array, computed by circuits without divisions, the multiplicative complexity `L` and the tensor rank `R` satisfy `L ≤ R` ([`mulComplexity_bilinearForms_le_tensorRank`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/TensorRank.html#TauCeti.mulComplexity_bilinearForms_le_tensorRank)) and `R ≤ 2L` ([`tensorRank_ofArray3_le_two_mul_mulComplexity`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/TensorRank.html#TauCeti.tensorRank_ofArray3_le_two_mul_mulComplexity)).

### Notable definitions and infrastructure

- **Approximate decompositions and border rank** — factor matrices over a polynomial ring whose products give the tensor at `Xʰ` and vanish below it. Because the definition is polynomial, every result about border rank holds without a hypothesis on the field ([`HasBorderDecomposition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition), [`borderRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.borderRank)).
- **Rectangular and square matrix multiplication tensors** — `⟨a, b, c⟩` in the cyclic convention, with the product rule and rank invariance under all six permutations of the sizes ([`mmRect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatrixMultiplication.html#TauCeti.CoordTensor.mmRect)). The square tensor is literally its diagonal case ([`mmTensor_eq_mmRect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatMulExponent.html#TauCeti.CoordTensor.mmTensor_eq_mmRect)), so the rectangular and square results connect without any glue.
- **The exponent of matrix multiplication** — [`matMulExponent`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatMulExponent.html#TauCeti.CoordTensor.matMulExponent), with the square lower bound `n^ω ≤ R(⟨n, n, n⟩)` that turns each finite rank bound in Layers 2 and 3 into a bound on `ω`.

### Roadmap coverage

**Layers 1, 2 and 3 are all done.** Layer 1 has the product rule, the permutation symmetries and the square case of 1.1, and the comparison `L ≤ R ≤ 2L` of 1.2 in tensor-rank form. Layer 2 has the algebra of border rank (2.1), interpolation and the flattening bound (2.2), the tensor `W` with rank three and border rank two (2.3), and Bini's theorem with `12^(ω/3) ≤ 10` (2.4). Layer 3 has the lemma on disjoint copies (3.1), Schönhage's example with its border rank attained for `k, n ≥ 2` (3.2), and the asymptotic sum inequality with `16^(ω/3) + 9^(ω/3) ≤ 17` (3.3). The previous snapshot said the square tensor and `ω` were not in the library. That was wrong: both are there, and they carry the results above.

## The frontier

- **No milestone of this roadmap remains open.** Every numbered result of the README is in the library, in at least the stated generality.
- **Directions the README sets aside** — the README explicitly leaves out the elimination of divisions, border rank defined by Zariski closure, lower bounds such as `R(⟨2, 2, 2⟩) = 7`, and the laser method with the bounds on `ω` that came after it. Taking up any of these would need a new roadmap, not more work on this one.
