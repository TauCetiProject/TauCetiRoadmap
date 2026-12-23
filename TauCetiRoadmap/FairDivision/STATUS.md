<!--tauceti-status:v1 {"roadmap":"FairDivision","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"exists_proportional_intervals, by the moving-knife induction; all prerequisites are in place","state":"untouched"},{"id":"Layer 3","remaining":"3.1 envy-free cut-sets (blocked on TopologicalCombinatorics 1.3, Sperner with owners) and 3.2 envy-free intervals","state":"untouched"},{"id":"Layer 4","remaining":"bundles, IsEF1 and IsParetoOptimal; EF1 for monotone valuations; balanced and Pareto-optimal EF1 for additive ones","state":"untouched"},{"id":"Layer 5","remaining":"garment share and Talmud allocation; uniqueness of the garment-consistent division and its identification with the Talmud rule","state":"untouched"}],"readme_sha":"a6007d6a0e07e5a239adcccee9a4e81ece29382ea1236c0ea688b6bb0ac31a22","roadmap":"FairDivision","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: FairDivision

This file documents the status of the FairDivision roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, cut-sets of the cake `[0, 1)` and their pieces, is done, including the continuity of piece values that the cake theorems rely on. None of the four headline theorems has been started: proportional division, envy-free division, envy-freeness up to one good and the Talmud rule are all open.

### Named results

- **Continuity of piece values** — for a measure finite on the cake and without atoms there, the value of each piece is a continuous function of the cut-set ([`continuousOn_measure_piece`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.continuousOn_measure_piece)). It rests on a general lemma: if `μ [a, b)` is finite and no point of `[a, b)` has positive mass, then `t ↦ μ [a, t)` is continuous on `[a, b]` ([`continuousOn_measure_Ico`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Interval.html#MeasureTheory.continuousOn_measure_Ico)).
- **Pieces partition the cake** — for every measure, the values of the pieces of a cut-set add up to the value of `[0, 1)` ([`sum_measure_piece_of_mem_simplex`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.sum_measure_piece_of_mem_simplex)), the pieces being Borel, pairwise disjoint and covering the cake.

### Notable definitions and infrastructure

- **Cut points and pieces** — [`cutPoint`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.cutPoint) gives the partial sums of the piece lengths and [`piece`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.piece) the half-open interval between consecutive cut points, with the successor taken in `ℕ` so the last piece is `[cutPoint x n, 1)` and not an accidentally empty interval. Cut points depend continuously on the cut-set, and pieces are empty exactly when their length is zero. This is the language every cake statement in Layers 2 and 3 is phrased in.
- **The simplex of cut-sets** — the probability simplex [`simplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.simplex) and its compactness [`isCompact_simplex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.html#TauCeti.isCompact_simplex) are in the tree, written for another roadmap. Compactness is what the limit argument of 3.1 needs.

### Roadmap coverage

Layer 1 (1.1) is done: monotone cut points from `0` to `1`, disjoint Borel pieces covering `[0, 1)`, additivity of piece values, empty pieces of length zero, compactness of the simplex, and continuity of piece values under the standing hypotheses. Layers 2 (proportional division), 3 (envy-free cut-sets and envy-free division), 4 (EF1, balanced EF1 and EF1 with Pareto optimality) and 5 (the garment rule, the Talmud allocation and the uniqueness of the garment-consistent division) are untouched: a search of the tree finds no declarations for any of them.

## The frontier

- **Proportional division (2.1)** — `exists_proportional_intervals` has every prerequisite in place: continuity of `t ↦ μ [a, t)` and the intermediate value theorem drive the moving-knife induction on the number of players left.
- **The Talmud rule (5.1–5.3)** — independent of every other layer. It needs the garment share and the Talmud allocation defined, existence of the Talmud allocation by the intermediate value theorem, and then uniqueness of the garment-consistent division.
- **EF1 for monotone valuations (4.1–4.2)** — independent of the cake layers. It needs bundles, `IsEF1` and `IsParetoOptimal`, then the envy-cycle argument. The balanced (4.3) and maximum-Nash-welfare (4.4) forms follow on 4.1.
- **Envy-free cut-sets (3.1)** — blocked on Sperner's lemma with owners, `exists_close_bijective_labels` of TopologicalCombinatorics 1.3. The tree has that roadmap's grid [`simplexGrid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Basic.html#TauCeti.TopologicalCombinatorics.simplexGrid) and its staircase (Kuhn) cells and vertex owners, but no Sperner labellings and not the lemma itself.
- **Envy-free division into intervals (3.2)** — follows from 3.1 together with the Layer 1 continuity, with no positivity or normalisation assumed. Once 3.1 lands, only the closedness and hunger checks remain.
