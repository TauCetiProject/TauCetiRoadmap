# Progress log: FairDivision

An append-only record of what landed on the FairDivision roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1d9671006daa5229a28da730093bc117f5fb1a2a","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16164"],"roadmap":"FairDivision","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
## FairDivision: 2026-12-15 to 2026-12-15 (`1d96710` to `46823f4`)

The fair-division roadmap opens with its foundation layer, cut-sets of the cake `[0, 1)` and their pieces (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16164). A cut-set is a vector of piece lengths in the probability simplex; its [cut points](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.cutPoint) are the partial sums, and the `k`-th [piece](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.piece) is the half-open interval between consecutive cut points, with the successor taken in `ℕ` so the last piece does not wrap around. The basic theory is in place: the pieces of a cut-set are Borel sets, [pairwise disjoint](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.pairwise_disjoint_piece) and cover the cake, a piece is empty exactly when its length is zero, and for every measure the [piece values add up](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.sum_measure_piece_of_mem_simplex) to the value of the whole cake.

The analytic input the later layers need also landed. A general measure-theory lemma, [continuity of `t ↦ μ [a, t)`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Interval.html#MeasureTheory.continuousOn_measure_Ico) on `[a, b]` for a measure finite on `[a, b)` with no atoms there, gives [continuity of each piece's value](https://taucetiproject.org/docs/TauCeti/GameTheory/FairDivision/CutSet.html#TauCeti.FairDivision.continuousOn_measure_piece) as a function of the cut-set, under exactly the roadmap's standing hypotheses. Proportional and envy-free division, indivisible goods and the Talmud rule have not been started.
