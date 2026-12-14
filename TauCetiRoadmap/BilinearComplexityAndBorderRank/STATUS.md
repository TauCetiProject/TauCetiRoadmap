<!--tauceti-status:v1 {"roadmap":"BilinearComplexityAndBorderRank","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"⟨a,a,a⟩ ≈ mmTensor (no mmTensor in library); L ≤ R; restating the 2L decomposition as a tensorRank bound","state":"partial"},{"id":"Layer 2","remaining":"flattening bound flatRank ≤ borderRank; the tensor W; Bini's theorem and 12^(ω/3) ≤ 10","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"700069925b104203c88d88ec0872d464c19ed1e28d5323d5027614f86e63d462","roadmap":"BilinearComplexityAndBorderRank","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: BilinearComplexityAndBorderRank

This file documents the status of the BilinearComplexityAndBorderRank roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Border rank is in place, together with its algebra and Bläser's interpolation bound. The roadmap now has rectangular matrix multiplication tensors with their product rule and permutation symmetry. Layers 1 and 2 are both partial: the comparison of multiplications with rank lacks `L ≤ R`, and Layer 2 lacks the flattening bound, the tensor `W` and Bini's theorem. Layer 3, Schönhage's asymptotic sum inequality, has not begun.

### Named results

- **Bläser's interpolation lemma** — a three-party tensor with an approximate decomposition of degree `h` with `r` terms has tensor rank at most `C(h + 2, 2) r`, over every field ([`tensorRank_le_choose_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition.tensorRank_le_choose_mul)). It is the special case of a bound `multichoose n h · r` for any number `n` of parties ([`tensorRank_le_multichoose_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition.tensorRank_le_multichoose_mul)).
- **Border rank is submultiplicative** — approximate decompositions of degrees `h`, `h'` with `r`, `r'` terms multiply to one of the Kronecker product, of degree `h + h'` with `r r'` terms. This is the step that powers Bini's argument ([`borderRank_mul_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.borderRank_mul_le)).
- **The product rule for matrix multiplication tensors** — `⟨a, b, c⟩ ⊗ ⟨a', b', c'⟩` and `⟨aa', bb', cc'⟩` are restrictions of each other ([`antisymmRel_restrictLE_mmRect_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatrixMultiplication.html#TauCeti.CoordTensor.antisymmRel_restrictLE_mmRect_mul)).
- **Permutation invariance of rank** — the rank of `⟨a, b, c⟩` is unchanged under [rotating](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatrixMultiplication.html#TauCeti.CoordTensor.tensorRank_mmRect_rotate) and [reversing](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatrixMultiplication.html#TauCeti.CoordTensor.tensorRank_mmRect_reverse) the sizes, so it is unchanged under all six permutations (Bläser, Lemma 5.5).
- **Rank is at most twice the multiplicative complexity** — an array whose bilinear forms a division-free circuit computes with `L` nonscalar multiplications is a sum of `2L` rank-one triple products ([`exists_eq_sum_two_mul_mulComplexity`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.exists_eq_sum_two_mul_mulComplexity)). This is stated as a decomposition, not as a bound on `tensorRank`.

### Notable definitions and infrastructure

- **Approximate decompositions and border rank** — factor matrices over `F[X]` whose products give the tensor at `Xʰ` and vanish below. This polynomial definition works over every field ([`HasBorderDecomposition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.HasBorderDecomposition), [`borderRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/BorderRank.html#TauCeti.CoordTensor.borderRank)).
- **Rectangular matrix multiplication tensors** — `⟨a, b, c⟩` uses the cyclic convention, so a cyclic permutation of the sizes is a rotation of the parties. It is built on the three-party tensor of an array, whose decompositions are exactly triples of factor matrices ([`mmRect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatrixMultiplication.html#TauCeti.CoordTensor.mmRect), [`ofArray3`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/OfArray3.html#TauCeti.CoordTensor.ofArray3)).
- **Multiplicative complexity** — Ostrowski's count of nonscalar multiplications in division-free circuits, attained for finite families ([`mulComplexity`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.mulComplexity)).

### Roadmap coverage

**Layer 1** is partial. In 1.1, the product rule and the rotation and transposition identities are done. The clause `⟨a, a, a⟩ ≈ mmTensor F a` is not: a search of the library finds no `mmTensor`. In 1.2, the definitions and `R ≤ 2L`, in decomposition form, are done. `L ≤ R` and the restatement as `tensorRank (ofArray3 …) ≤ 2L` are not found. **Layer 2** is partial. 2.1 is done in full. In 2.2, the interpolation half is done, but the flattening bound is not, and no `flatRank` appears in the library. 2.3 (the tensor `W`) and 2.4 (Bini's theorem and `12^(ω/3) ≤ 10`) are not found. **Layer 3** is untouched.

## The frontier

- **`L ≤ R` and the tensor-rank form of 1.2** — build a circuit from a decomposition with `R` products, and convert the `2L`-term decomposition into a tensor-rank bound. The second step should now be short, since [`hasDecomposition_ofArray3_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/OfArray3.html#TauCeti.CoordTensor.hasDecomposition_ofArray3_iff) and [`tensorRank_le_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Basic.html#TauCeti.CoordTensor.tensorRank_le_iff) exist.
- **The tensor `W`, rank half** — show that `R(W) = 3` by the slice argument, and that `R̲(W) ≤ 2` from the explicit degree-one decomposition. The bound `R̲(W) ≥ 2` waits on the flattening bound.
- **The flattening bound (2.2)** — prove `flatRank S t ≤ R̲(t)` over `RatFunc F`. This is blocked on the flattening rank of AsymptoticSpectra, which does not appear in the library.
- **The square case of 1.1 and Bini's theorem (2.4)** — both need `mmTensor` and the exponent `ω` from AsymptoticSpectra 3.3, which are not in the library. Once those exist, interpolation, submultiplicativity and the product rule supply the rest of the route.
- **Schönhage's example (3.2)** — the border-rank bound `kn + 1` uses only an explicit degree-two decomposition and 2.1, so it could start now. The rank formula `kn + m` uses the flattening bound for its lower half. The asymptotic sum inequality itself waits on 2.2 through 3.1.
