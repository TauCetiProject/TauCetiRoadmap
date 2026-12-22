# Progress log: PositiveOperatorsAndMuntzTheorems

An append-only record of what landed on the PositiveOperatorsAndMuntzTheorems roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"145a02c8adede31b96add9253262707dc092830b","prs":[60466],"roadmap":"PositiveOperatorsAndMuntzTheorems","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
## PositiveOperatorsAndMuntzTheorems: 2026-12-16 to 2026-12-16 (`145a02c` to `3950d3e`)

The roadmap's first result is [Cauchy's determinant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy) (TauCeti#60466). Over a field, when every `aᵢ + bⱼ` is nonzero, the matrix `1/(aᵢ + bⱼ)` has determinant `∏_{i<j} (aⱼ − aᵢ)(bⱼ − bᵢ) / ∏_{i,j} (aᵢ + bⱼ)`. That is milestone 5.1 exactly as the README states it. The proof runs by induction on the size through a [one-step reduction](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy_succ) to the Cauchy matrix of the remaining entries. That reduction rests on a general [expansion along a column that vanishes below its first entry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Basic.html#Matrix.det_succ_eq_mul_det_submatrix_of_column_zero). As corollaries, the determinant [vanishes](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy_eq_zero_iff) exactly when two of the `aᵢ` or two of the `bⱼ` coincide, so it is [nonzero](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Cauchy.html#Matrix.det_cauchy_ne_zero_iff) exactly when both families are injective.

This is the first input to the `L²` Müntz theorem: the Gram matrix of the powers `x^λ` in `L²[0, 1]` is a Cauchy matrix. The other inputs to that theorem have not landed: the Gram-determinant formula for the distance to a span and the exact `L²` distance from a power to a span of powers.
