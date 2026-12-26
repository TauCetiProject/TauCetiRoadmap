<!--tauceti-status:v1 {"roadmap":"CombinatorialDiscrepancy","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"09f6140361a7ac9c581b2aa254915be0ef6b7c6fa7ff27d0ae9bbf73534621ff","roadmap":"CombinatorialDiscrepancy","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CombinatorialDiscrepancy

This file documents the status of the CombinatorialDiscrepancy roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All four layers are proved with the roadmap's explicit constants: the random colouring bound, the Beck–Fiala theorem, the three theorems of Lovász, Spencer and Vesztergombi on hereditary and linear discrepancy, and Roth's `n^(1/4)/8` lower bound for arithmetic progressions.

### Named results

- **Roth's lower bound for arithmetic progressions** — for every `n`, every two-colouring of `{0, …, n − 1}` unbalances some arithmetic progression in that range by at least `n^(1/4)/8` ([`TauCeti.rpow_div_eight_le_setSystemDisc_arithProg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/ArithmeticProgression.html#TauCeti.rpow_div_eight_le_setSystemDisc_arithProg)).
- **The determinant lower bound of Lovász, Spencer and Vesztergombi** — for every nonempty `k × k` submatrix of a real matrix, `|det|^(1/k)/2` is at most the hereditary discrepancy ([`Matrix.abs_det_submatrix_rpow_div_two_le_hereditaryDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Determinant.html#Matrix.abs_det_submatrix_rpow_div_two_le_hereditaryDiscrepancy)). It is assembled from the volume bound, which says that `|det B|^(1/k)` is at most the linear discrepancy of a nonempty square matrix `B`, with the constant 1 ([`Matrix.abs_det_rpow_le_linearDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Determinant.html#Matrix.abs_det_rpow_le_linearDiscrepancy)).
- **The rounding theorem** — the linear discrepancy of a real matrix is at most twice its hereditary discrepancy, so weights in `[−1, 1]` round to a ±1 colouring at that cost ([`Matrix.linearDiscrepancy_le_two_mul_hereditaryDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Linear.html#Matrix.linearDiscrepancy_le_two_mul_hereditaryDiscrepancy)).
- **The Beck–Fiala theorem** — if every point lies in at most `t ≥ 1` sets of a finite family, its discrepancy is at most `2t − 1`, however many points and sets there are ([`TauCeti.setSystemDisc_le_two_mul_sub_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/BeckFiala.html#TauCeti.setSystemDisc_le_two_mul_sub_one)).
- **The random colouring bound** — a real matrix with `m` rows of squared Euclidean norm at most `s` has discrepancy at most `√(2s log 2m)`. It rests on a counting form of Hoeffding's inequality over sign vectors ([`Matrix.discrepancy_le_sqrt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/RandomColouring.html#Matrix.discrepancy_le_sqrt)).

### Notable definitions and infrastructure

- **Discrepancy of matrices and of set families** — matrix discrepancy, and the discrepancy of a family of sets, which is proved equal to the matrix discrepancy of its 0/1 incidence matrix, so that every matrix bound applies to families ([`Matrix.discrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Basic.html#Matrix.discrepancy), [`TauCeti.setSystemDisc_eq_discrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/SetSystem.html#TauCeti.setSystemDisc_eq_discrepancy)).
- **Hereditary and linear discrepancy** — the worst discrepancy of a column restriction, and the worst error in rounding weights to a colouring. Their characterisations of when each lies below a given value drive all of Layer 3 ([`Matrix.hereditaryDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Hereditary.html#Matrix.hereditaryDiscrepancy), [`Matrix.linearDiscrepancy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/Linear.html#Matrix.linearDiscrepancy)).
- **The arithmetic-progression family** — progressions in `{0, …, n − 1}` indexed by start, difference and length. Its sets are proved to be exactly the arithmetic progressions contained in the interval, so Roth's bound is about the right family ([`TauCeti.arithProg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/ArithmeticProgression.html#TauCeti.arithProg), [`TauCeti.mem_range_arithProg_iff_exists_map_valEmbedding`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Discrepancy/ArithmeticProgression.html#TauCeti.mem_range_arithProg_iff_exists_map_valEmbedding)).

### Roadmap coverage

All four layers are done. Layer 1 (1.1, 1.2) and Layer 2 (2.1, 2.2) were already complete. Layer 3 is now complete: hereditary and linear discrepancy and the rounding theorem (3.1, 3.2) were already in place, and the volume bound (3.3) and the determinant lower bound (3.4) have now joined them. Layer 4 is done too: the progression family with its characterisation (4.1), and Roth's bound (4.2) with the constant `1/8` for every `n`.

## The frontier

Nothing the roadmap asks for remains open. The README lists the following as outside its scope; they are the natural next targets if it is extended.

- **The matching upper bound for arithmetic progressions** — a constant times `n^(1/4)` (Matoušek and Spencer), which would show that Roth's exponent is sharp. The README notes that it needs the partial colouring method, which is also out of scope.
- **Spencer's six-standard-deviations theorem** — for `n` sets on `n` points the discrepancy is `O(√n)`, an improvement on the `√(2n log 2n)` that the random colouring bound gives. Like the previous item, it rests on partial colouring.
