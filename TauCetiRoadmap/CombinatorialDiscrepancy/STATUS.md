<!--tauceti-status:v1 {"roadmap":"CombinatorialDiscrepancy","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"optional: identify setSystemDisc with the matrix discrepancy of the incidence matrix","state":"done"},{"id":"Layer 3","remaining":"define herdisc and lindisc; prove rounding (3.2), the volume bound (3.3) and the determinant lower bound (3.4)","state":"untouched"},{"id":"Layer 4","remaining":"define the arithmetic-progression family and prove Roth's n^(1/4)/8 lower bound","state":"untouched"}],"readme_sha":"09f6140361a7ac9c581b2aa254915be0ef6b7c6fa7ff27d0ae9bbf73534621ff","roadmap":"CombinatorialDiscrepancy","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: CombinatorialDiscrepancy

This file documents the status of the CombinatorialDiscrepancy roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: matrix discrepancy with the random colouring bound, and set-family discrepancy with the Beck–Fiala theorem. Hereditary and linear discrepancy (Layer 3) and Roth's bound for arithmetic progressions (Layer 4) have not begun.

### Named results

- **The Beck–Fiala theorem** — if every point lies in at most `t ≥ 1` sets of a finite family, the family's discrepancy is at most `2t − 1`, independent of the number of points and sets ([`TauCeti.setSystemDisc_le_two_mul_sub_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/BeckFiala.html#TauCeti.setSystemDisc_le_two_mul_sub_one)).
- **The random colouring bound** — a real matrix with `m` rows of squared Euclidean norm at most `s` has discrepancy at most `√(2s log 2m)` ([`Matrix.discrepancy_le_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/RandomColouring.html#Matrix.discrepancy_le_sqrt)).
- **Hoeffding's inequality for sign sums** — for a weight vector `a`, fewer than `2^(n+1) exp(−τ²/2s)` of the `2^n` sign vectors make `|∑ a_j x_j|` exceed `τ`, where `s` bounds `∑ a_j²`. This is the counting form behind the random bound ([`TauCeti.Probability.card_filter_lt_abs_sum_mul_units_lt`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Finite/Hoeffding.html#TauCeti.Probability.card_filter_lt_abs_sum_mul_units_lt)).
- **Rounding a fractional colouring** — the floating-colour step of Beck–Fiala, stated on its own: it rounds a fractional colouring of a bounded-degree family to a ±1 colouring with controlled error ([`TauCeti.exists_coloring_abs_sum_sub_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/BeckFiala.html#TauCeti.exists_coloring_abs_sum_sub_lt)).

### Notable definitions and infrastructure

- **Discrepancy of a real matrix** — the least, over ±1 colourings, of the largest absolute row sum. It is attained, and it does not increase when rows are dropped or repeated, which is the monotonicity Layer 3's determinant bound will use ([`Matrix.discrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Basic.html#Matrix.discrepancy), [`Matrix.discrepancy_submatrix_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Basic.html#Matrix.discrepancy_submatrix_le)). The roadmap calls it `matrixDisc`.
- **Discrepancy of a family of sets** — the same notion for an indexed family of finsets, with characterisations of when it lies above or below a given value; Roth's bound in Layer 4 is stated in terms of it ([`TauCeti.setSystemDisc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/SetSystem.html#TauCeti.setSystemDisc)).

### Roadmap coverage

Layers 1 and 2 are done: both definitions (1.1, 2.1) and both theorems (1.2, 2.2) are proved with the roadmap's constants. The two discrepancies are defined separately, and no lemma yet identifies the family's discrepancy with that of its incidence matrix. Layers 3 and 4 are untouched: hereditary and linear discrepancy are not defined, and neither are the arithmetic-progression family and Roth's bound.

## The frontier

- **Hereditary and linear discrepancy (3.1)** — define both on top of `Matrix.discrepancy`. This unblocks everything else in Layer 3.
- **The rounding theorem (3.2)** — prove that linear discrepancy is at most twice hereditary discrepancy, by the dyadic induction in the roadmap; it needs only 3.1.
- **The volume bound (3.3) and determinant lower bound (3.4)** — `|det B|^(1/k) ≤ lindisc B` comes from the periodic covering of `ℝ^k` and Lebesgue volume. The `herdisc` bound with constant `1/2` then follows from 3.2, 3.3 and the existing row-dropping lemma.
- **Roth's lower bound (4.1, 4.2)** — define the arithmetic-progression family in `{0, …, n − 1}` and prove the `n^(1/4)/8` bound via Parseval and Dirichlet approximation. It depends only on 2.1, which is done, so it can proceed in parallel with Layer 3.
- **Incidence-matrix bridge** — the roadmap says 2.1 agrees with 1.1 on the incidence matrix. Proving that would let matrix results such as the random bound apply directly to families of sets.
