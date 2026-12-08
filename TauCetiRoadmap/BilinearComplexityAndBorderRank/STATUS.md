<!--tauceti-status:v1 {"roadmap":"BilinearComplexityAndBorderRank","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 (ofArray3, mmRect and their identities); L ≤ R; restating the 2L decomposition as a tensorRank bound","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"700069925b104203c88d88ec0872d464c19ed1e28d5323d5027614f86e63d462","roadmap":"BilinearComplexityAndBorderRank","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: BilinearComplexityAndBorderRank

This file documents the status of the BilinearComplexityAndBorderRank roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started in Layer 1. One half of the comparison between multiplications and rank (1.2) is proved: a circuit with `L` nonscalar multiplications computing the bilinear forms of an array yields a decomposition of that array with `2L` terms. The rest of Layer 1 has not landed: the rectangular matrix multiplication tensors of 1.1, the inequality `L ≤ R`, and the statement in terms of tensor rank. Nothing has landed for border rank (Layer 2) or for Schönhage's asymptotic sum inequality (Layer 3).

### Named results

- **Rank is at most twice the multiplicative complexity** — an array `T : Fin a → Fin b → Fin c → R` is a sum of `2L` products of a vector in each of the three index sets, where `L` is the multiplicative complexity of its bilinear forms. This is the `R ≤ 2L` half of the roadmap's first headline theorem, stated as the existence of a decomposition rather than as a bound on `tensorRank` ([`exists_eq_sum_two_mul_mulComplexity`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.exists_eq_sum_two_mul_mulComplexity)).
- **Quadratic parts of circuit values** — for any circuit, the degree-two component of every value is a linear combination of products of the linear parts of the arguments of its nonscalar multiplications. This is the induction that drives the bound above ([`exists_homogeneousComponent_two_val_mem_span`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.Circuit.exists_homogeneousComponent_two_val_mem_span)).

### Notable definitions and infrastructure

- **Multiplicative complexity** — the least number of nonscalar multiplications in a division-free circuit that has every member of a family among its values. This is Ostrowski's measure, in which additions and scalar multiplications are free. For finite families it is attained by some circuit, because every finite family of polynomials is computed by one circuit ([`mulComplexity`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.mulComplexity), [`exists_computesAll`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.exists_computesAll)).
- **Nonscalar multiplications** — a multiplication gate counts only when both of its arguments are non-constant polynomials. Without this distinction, multiplying by the constant `1/2` would break `L ≤ R` ([`IsNonscalarMul`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.Circuit.IsNonscalarMul)).
- **Bilinear forms of an array** — the family `l ↦ ∑ i j, T i j l x_i y_j`, homogeneous of degree two, which connects arrays to circuits ([`bilinearForms`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/MulComplexity.html#TauCeti.bilinearForms)).

### Roadmap coverage

Layer 1 is partial. In 1.2, the definitions and the `R ≤ 2L` direction are done, in decomposition form. The converse `L ≤ R` is not done, and 1.1 (`ofArray3`, `mmRect`, the product, rotation and transposition identities) is untouched. Layers 2 and 3 are untouched: there is no border rank, no interpolation bound, no tensor `W`, no Bini bound, and no asymptotic sum inequality.

## The frontier

- **`L ≤ R`** — build a circuit from a rank decomposition that has the linear forms `u_λ`, `v_λ`, the `R` products `u_λ v_λ` and their recombinations, and check that only those `R` products are nonscalar. All the needed definitions are now in place.
- **Rectangular matrix multiplication tensors (1.1)** — define `ofArray3` and `mmRect`, and prove the product rule `⟨a,b,c⟩ ⊗ ⟨a',b',c'⟩ ≈ ⟨aa',bb',cc'⟩`, invariance of rank under the six permutations, and `⟨a,a,a⟩ ≈ mmTensor F a`. This depends on the `CoordTensor` API of AsymptoticSpectra.
- **The tensor-rank form of 1.2** — once `ofArray3` exists, turn the `2L`-term decomposition into `tensorRank (ofArray3 F a b c T) ≤ 2L`. Together with `L ≤ R`, this completes `mulComplexity_le_tensorRank_le_two_mul`.
- **Approximate decompositions and border rank (2.1)** — `IsBorderDecomp`, `borderRank`, and the closure properties under restriction, sum and product. Everything in Layers 2 and 3 waits on this.
