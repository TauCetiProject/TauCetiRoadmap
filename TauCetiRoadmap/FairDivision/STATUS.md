<!--tauceti-status:v1 {"roadmap":"FairDivision","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.1 envy-free cut-sets from Sperner with owners (now in the tree) by a compactness limit, then 3.2 envy-free intervals","state":"untouched"},{"id":"Layer 4","remaining":"IsParetoOptimal; balanced EF1 (4.3) and EF1 with Pareto optimality (4.4) for additive valuations","state":"partial"},{"id":"Layer 5","remaining":"the stated iff isDivision_isGarmentConsistent_iff_isTalmudAllocation (5.3), a direct corollary of the existing results","state":"partial"}],"readme_sha":"a6007d6a0e07e5a239adcccee9a4e81ece29382ea1236c0ea688b6bb0ac31a22","roadmap":"FairDivision","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: FairDivision

This file documents the status of the FairDivision roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Cut-sets (Layer 1) and proportional cake division (Layer 2) are done. The Talmud rule is proved in its Aumann–Maschler form, and envy-freeness up to one good is proved for monotone valuations. The additive refinements of EF1 are open, and envy-free cake division (Layer 3) has not begun, although the Sperner lemma it waits on is now in the tree.

### Named results

- **The Aumann–Maschler theorem** — for nonnegative claims and an estate between zero and the total claim, exactly one division of the estate lets every two claimants split their joint award by the contested-garment rule ([`existsUnique_isDivision_isGarmentConsistent`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment.html#TauCeti.FairDivision.existsUnique_isDivision_isGarmentConsistent)). The Talmud allocation [exists](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment.html#TauCeti.FairDivision.exists_isTalmudAllocation), is [unique](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment.html#TauCeti.FairDivision.IsTalmudAllocation.unique), and is [garment-consistent](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment.html#TauCeti.FairDivision.IsTalmudAllocation.isGarmentConsistent).
- **EF1 for monotone valuations (Lipton–Markakis–Mossel–Saberi)** — given at least one player, finitely many goods and valuations monotone under inclusion, some allocation of all the goods is envy-free up to one good ([`exists_isEF1_of_monotone`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/EF1.html#TauCeti.FairDivision.exists_isEF1_of_monotone)).
- **Proportional division into intervals** — `n + 1` measures, finite and without atoms on `[0, 1)`, admit a cut-set and an assignment of its pieces that gives each player at least `1/(n + 1)` of its value of the cake ([`exists_proportional_intervals`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Proportional.html#TauCeti.FairDivision.exists_proportional_intervals)). No normalisation or positivity is assumed.
- **Continuity of piece values** — for a measure finite and atomless on the cake, the value of each piece depends continuously on the cut-set ([`continuousOn_measure_piece`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.continuousOn_measure_piece)). This is the analytic input for both cake layers.

### Notable definitions and infrastructure

- **Cut points and pieces** — [`cutPoint`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.cutPoint) and [`piece`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.piece) give the language of every cake statement. The successor is taken in `ℕ`, so the last piece is `[cutPoint x n, 1)`.
- **The contested-garment share** — [`garmentShare`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment/Basic.html#TauCeti.FairDivision.garmentShare) has its explicit piecewise values and monotonicity in the amount divided, the step that drives uniqueness. For two claimants it [is the Talmud allocation](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment/Basic.html#TauCeti.FairDivision.isTalmudAllocation_garmentShare).
- **Bundles and EF1** — [`bundle`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Allocation.html#TauCeti.FairDivision.bundle) and [`IsEF1`](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Allocation.html#TauCeti.FairDivision.IsEF1) come with the facts the envy-cycle argument uses: bundles are disjoint and cover the goods, and they behave predictably under relabelling and updates. In `IsEF1` the good is removed from the envied bundle, as the roadmap requires.

### Roadmap coverage

Layers 1 and 2 are done. Layer 5 is done except for one statement: 5.1 and 5.2 are proved, and both directions of 5.3 follow at once from what is there (the Talmud allocation is a garment-consistent division, and [two consistent vectors with the same total are equal](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/Garment.html#TauCeti.FairDivision.IsGarmentConsistent.eq_of_sum_eq)), but the iff `isDivision_isGarmentConsistent_iff_isTalmudAllocation` itself is not in the tree. Layer 4 is partial. In 4.1, bundles and `IsEF1` are defined but `IsParetoOptimal` is not, and 4.2 is proved. Neither 4.3 (balanced EF1) nor 4.4 (EF1 with Pareto optimality) has been started. Layer 3 is untouched: a search of the tree finds neither `exists_envyFree_of_closed_hungry` nor `exists_envyFree_intervals`.

## The frontier

- **Envy-free cut-sets (3.1)** — no longer blocked. Sperner's lemma with owners, [`exists_close_bijective_labels`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Sperner.html#TauCeti.TopologicalCombinatorics.exists_close_bijective_labels), is in the tree, together with [`IsSpernerLabelling`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Labelling.html#TauCeti.TopologicalCombinatorics.IsSpernerLabelling). What remains is the pigeonhole over permutations and the compactness limit on the simplex.
- **The Talmud characterisation (5.3)** — state the iff. It is a short corollary of the existing existence, consistency and uniqueness results.
- **Pareto optimality and EF1 for additive valuations (4.1, 4.4)** — define `IsParetoOptimal`, then prove that an allocation of maximum Nash welfare, taken in the two-stage sense, is EF1 and Pareto optimal.
- **Balanced EF1 (4.3)** — the round-robin argument for additive nonnegative valuations. It needs only 4.1's bundles, which exist.
- **Envy-free division into intervals (3.2)** — follows from 3.1 and the continuity of piece values, with only the closedness and hunger checks left.
