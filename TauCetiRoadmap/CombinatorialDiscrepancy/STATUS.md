<!--tauceti-status:v1 {"roadmap":"CombinatorialDiscrepancy","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the volume bound |det B|^(1/k) ≤ lindisc B (3.3) and the determinant lower bound for hereditary discrepancy (3.4)","state":"partial"},{"id":"Layer 4","remaining":"define the arithmetic-progression family (4.1) and prove Roth's n^(1/4)/8 lower bound (4.2)","state":"untouched"}],"readme_sha":"09f6140361a7ac9c581b2aa254915be0ef6b7c6fa7ff27d0ae9bbf73534621ff","roadmap":"CombinatorialDiscrepancy","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: CombinatorialDiscrepancy

This file documents the status of the CombinatorialDiscrepancy roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: matrix discrepancy with the random colouring bound, and set-family discrepancy with the Beck–Fiala theorem, now linked through the incidence matrix. Layer 3 is half done: hereditary and linear discrepancy are defined and the rounding theorem is proved, but the volume bound and the determinant lower bound are not. Layer 4, Roth's bound for arithmetic progressions, has not begun.

### Named results

- **The Beck–Fiala theorem** — if every point lies in at most `t ≥ 1` sets of a finite family, the family's discrepancy is at most `2t − 1`, however many points and sets there are ([`TauCeti.setSystemDisc_le_two_mul_sub_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/BeckFiala.html#TauCeti.setSystemDisc_le_two_mul_sub_one)).
- **The rounding theorem of Lovász, Spencer and Vesztergombi** — the linear discrepancy of a real matrix is at most twice its hereditary discrepancy, so every weight vector in `[−1, 1]` rounds to a ±1 colouring at a cost of at most twice the hereditary discrepancy ([`Matrix.linearDiscrepancy_le_two_mul_hereditaryDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Linear.html#Matrix.linearDiscrepancy_le_two_mul_hereditaryDiscrepancy)).
- **The random colouring bound** — a real matrix with `m` rows of squared Euclidean norm at most `s` has discrepancy at most `√(2s log 2m)` ([`Matrix.discrepancy_le_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/RandomColouring.html#Matrix.discrepancy_le_sqrt)).
- **Hoeffding's inequality for sign sums** — for a weight vector `a`, fewer than `2^(n+1) exp(−τ²/2s)` of the `2^n` sign vectors make `|∑ a_j x_j|` exceed `τ`, where `s` bounds `∑ a_j²`. This is the counting form behind the random bound ([`TauCeti.Probability.card_filter_lt_abs_sum_mul_units_lt`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Finite/Hoeffding.html#TauCeti.Probability.card_filter_lt_abs_sum_mul_units_lt)).
- **Families of sets as incidence matrices** — the discrepancy of a family of sets equals the matrix discrepancy of its 0/1 incidence matrix, so every matrix bound applies to set families ([`TauCeti.setSystemDisc_eq_discrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/SetSystem.html#TauCeti.setSystemDisc_eq_discrepancy)).

### Notable definitions and infrastructure

- **Discrepancy of a real matrix** — the least, over ±1 colourings, of the largest absolute row sum. It is attained, and it does not increase when rows are dropped or repeated ([`Matrix.discrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Basic.html#Matrix.discrepancy)). The roadmap calls it `matrixDisc`.
- **Hereditary and linear discrepancy** — the supremum of the discrepancies of the column submatrices, and the worst error in rounding weights in `[−1, 1]` to a colouring. Both come with characterisations of when they lie below a given value, and these drive the rounding theorem ([`Matrix.hereditaryDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Hereditary.html#Matrix.hereditaryDiscrepancy), [`Matrix.linearDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Linear.html#Matrix.linearDiscrepancy)).
- **Monotonicity of hereditary discrepancy under submatrices** — choosing rows and columns, possibly with repetitions, does not increase it. This is step 2 of the determinant lower bound, already in place ([`Matrix.hereditaryDiscrepancy_submatrix_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Hereditary.html#Matrix.hereditaryDiscrepancy_submatrix_le)).

### Roadmap coverage

Layers 1 and 2 are done: both definitions (1.1, 2.1) and both theorems (1.2, 2.2) are proved with the roadmap's constants, and the identification of 2.1 with 1.1 on the incidence matrix is now proved too. Layer 3 is partial: 3.1 and the rounding theorem 3.2 are proved, while the volume bound 3.3 and the determinant lower bound 3.4 are absent from the tree. Layer 4 is untouched: neither the arithmetic-progression family nor Roth's bound is in the tree.

## The frontier

- **The volume bound (3.3)** — prove `|det B|^(1/k) ≤ lindisc B` for a square real matrix of size `k ≥ 1`, by covering `ℝ^k` with `2ℤ^k`-translates of `{u : ‖B u‖∞ ≤ lindisc B}` and comparing Lebesgue volumes. Linear discrepancy and its rounding characterisation are in place, so nothing in the roadmap blocks it.
- **The determinant lower bound (3.4)** — `|det A(f, g)|^(1/k) / 2 ≤ herdisc A`. Once 3.3 lands this is assembly: the rounding theorem and the submatrix monotonicity of hereditary discrepancy are both proved.
- **The arithmetic-progression family (4.1)** — define the family of progressions in `{0, …, n − 1}` indexed by start, difference and length.
- **Roth's lower bound (4.2)** — prove that every two-colouring of `{0, …, n − 1}` unbalances some arithmetic progression by at least `n^(1/4)/8`, by Parseval and Dirichlet approximation. It depends only on 2.1 and 4.1, so it can proceed in parallel with Layer 3.
