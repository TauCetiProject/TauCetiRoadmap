<!--tauceti-status:v1 {"roadmap":"BilinearComplexityAndBorderRank","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the clause ⟨a, a, a⟩ ≈ mmTensor F a of 1.1; mmTensor is not in the library","state":"partial"},{"id":"Layer 2","remaining":"2.4: (abc)^(ω/3) ≤ R̲(⟨a,b,c⟩) and 12^(ω/3) ≤ 10 (needs ω); the 10-term BCLR decomposition of ⟨2,2,3⟩","state":"partial"},{"id":"Layer 3","remaining":"3.1 disjoint copies and 3.3 the asymptotic sum inequality with 16^(ω/3) + 9^(ω/3) ≤ 17; both need ω","state":"partial"}],"readme_sha":"700069925b104203c88d88ec0872d464c19ed1e28d5323d5027614f86e63d462","roadmap":"BilinearComplexityAndBorderRank","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: BilinearComplexityAndBorderRank

This file documents the status of the BilinearComplexityAndBorderRank roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The parts of the roadmap that do not need the exponent `ω` are almost all proved. They cover the comparison `L ≤ R ≤ 2L`, border rank with its algebra, interpolation and the flattening bound, the tensor `W`, and Schönhage's example. The one exception is the 10-term approximate decomposition of `⟨2, 2, 3⟩`. Everything that does need `ω` or the square tensor is still open: the square case of 1.1, Bini's theorem in exponent form with `12^(ω/3) ≤ 10`, Bläser's lemma on disjoint copies, and the asymptotic sum inequality. The library has no square matrix multiplication tensor and no exponent of matrix multiplication for these results to rest on. All three layers are therefore partial.

### Named results

- **Multiplications and rank** — for the bilinear forms of an array, the multiplicative complexity `L` and the tensor rank `R` satisfy `L ≤ R` ([`mulComplexity_bilinearForms_le_tensorRank`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/TensorRank.html#TauCeti.mulComplexity_bilinearForms_le_tensorRank)) and `R ≤ 2L` ([`tensorRank_ofArray3_le_two_mul_mulComplexity`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/TensorRank.html#TauCeti.tensorRank_ofArray3_le_two_mul_mulComplexity)), for circuits without divisions.
- **Schönhage's example** — `⟨k, 1, n⟩ ⊕ ⟨1, m, 1⟩` has rank `kn + m` ([`tensorRank_mmRect_add_mmRect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Schonhage.html#TauCeti.CoordTensor.tensorRank_mmRect_add_mmRect)). For `m = (k − 1)(n − 1)` its border rank is at most `kn + 1` ([`borderRank_mmRect_add_mmRect_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Schonhage.html#TauCeti.CoordTensor.borderRank_mmRect_add_mmRect_le)), with equality when `k, n ≥ 2` ([`borderRank_mmRect_add_mmRect_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Schonhage.html#TauCeti.CoordTensor.borderRank_mmRect_add_mmRect_eq)). So border rank is not additive.
- **The tensor `W`** — multiplication modulo `X²` has rank three ([`tensorRank_wTensor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/WTensor.html#TauCeti.CoordTensor.tensorRank_wTensor)) and border rank two ([`borderRank_wTensor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/WTensor.html#TauCeti.CoordTensor.borderRank_wTensor)), over any nontrivial commutative (semi)ring.
- **The flattening bound** — over a field, with at least one party, the rank of every flattening is at most the border rank ([`flatRank_le_borderRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Flattening/BorderRank.html#TauCeti.CoordTensor.flatRank_le_borderRank)). A version by minors also holds over commutative semirings ([`card_le_borderRank_of_detp_ne`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.card_le_borderRank_of_detp_ne)).
- **Bläser's interpolation lemma** — an approximate decomposition of degree `h` with `r` terms bounds the tensor rank by `C(h + 2, 2) r`, over every field ([`tensorRank_le_choose_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition.tensorRank_le_choose_mul)).

### Notable definitions and infrastructure

- **Approximate decompositions and border rank** — factor matrices over `F[X]` whose products give the tensor at `Xʰ` and vanish below. This polynomial definition works over every field and carries the whole algebra of 2.1 ([`HasBorderDecomposition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition), [`borderRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.borderRank)).
- **Rectangular matrix multiplication tensors** — `⟨a, b, c⟩` in the cyclic convention, built on the three-party tensor of an array. It comes with the product rule and invariance of rank under all six permutations of the sizes ([`mmRect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatrixMultiplication.html#TauCeti.CoordTensor.mmRect)).
- **The finite estimate in Bini's theorem** — powering a symmetrised approximate decomposition of `⟨a, b, c⟩` bounds the rank of square multiplication of side `(abc)ˢ` ([`tensorRank_mmRect_pow_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Bini.html#TauCeti.CoordTensor.HasBorderDecomposition.tensorRank_mmRect_pow_le)). This is the combinatorial half of 2.4. Only the limit in `ω` remains.

### Roadmap coverage

**Layer 1** is done except the clause `⟨a, a, a⟩ ≈ mmTensor F a` of 1.1, since no `mmTensor` appears in the library. 1.2 is complete in tensor-rank form. **Layer 2** is done in 2.1, 2.2 and 2.3. In 2.4, the finite estimate is proved, but the inequality `(abc)^(ω/3) ≤ R̲(⟨a, b, c⟩)` and the bound of Bini, Capovani, Lotti and Romani are not. A search finds neither the exponent nor a 10-term approximate decomposition of `⟨2, 2, 3⟩`. **Layer 3** has Schönhage's example (3.2) in full, with the border-rank bound shown to be attained. The disjoint-copies lemma (3.1) and the asymptotic sum inequality (3.3) are not found.

## The frontier

- **The 10-term decomposition of `⟨2, 2, 3⟩`** — glue two copies of the five approximate products of Bini, Capovani, Lotti and Romani to prove `R̲(⟨2, 2, 3⟩) ≤ 10`. It needs only 2.1 and could be written now.
- **The exponent and the square tensor** — `mmTensor` and `matMulExponent` from AsymptoticSpectra 3.3 are not in the library. They block the square case of 1.1 and every statement about `ω` below.
- **Bini's theorem in exponent form (2.4)** — once `ω` exists, combine the finite estimate with the square lower bound `n^ω ≤ R(⟨n, n, n⟩)` and take the limit in `s`. Then derive `12^(ω/3) ≤ 10`.
- **Disjoint copies (3.1)** — `(kmn)^(ω/3) ≤ ⌈R(f ⊙ ⟨k, m, n⟩) / f⌉`. Besides `ω`, this uses the Strassen preorder laws for restriction and the abstract rank from AsymptoticSpectra 3.1, which a search does not find.
- **The asymptotic sum inequality (3.3)** — this also needs the flattening ranks as points of the asymptotic spectrum (`flatRank_mem_asymptoticSpectrum`, not found). Schönhage's example then gives `16^(ω/3) + 9^(ω/3) ≤ 17` directly.
