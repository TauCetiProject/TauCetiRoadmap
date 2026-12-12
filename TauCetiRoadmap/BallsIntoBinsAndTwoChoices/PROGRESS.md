# Progress log: BallsIntoBinsAndTwoChoices

An append-only record of what landed on the BallsIntoBinsAndTwoChoices roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d0a00f5b9bf46c1248b3a6b1282a3987d8035d8c","prs":[57300],"roadmap":"BallsIntoBinsAndTwoChoices","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
## BallsIntoBinsAndTwoChoices: 2026-12-10 to 2026-12-10 (`d0a00f5` to `fd6b18a`)

The first piece of this roadmap is the majorization step lemma of Azar, Broder, Karlin and Upfal, [`weaklyMajorizes_add_single`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization/AddSingle.html#TauCeti.weaklyMajorizes_add_single) (TauCeti#57300): if two nonincreasing load vectors `u ≺_w v` in `Fin n → ℕ` are compared by weak majorization, adding one ball to the same bin of each keeps `u + eᵢ ≺_w v + eᵢ`. This is item 4.1, the induction step behind the optimality of greedy two-choice rules.

The same work also proves the exchange fact that the greedy-optimality argument of 4.2 uses next: the same step placed at a bin of larger load majorizes the step placed at a bin of smaller load ([`majorizes_add_single_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization/AddSingle.html#TauCeti.majorizes_add_single_of_le)). Around these sit a few comparisons between prefix sums and largest subset sums, such as [`prefixSum_le_maxSubsetSum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Sum/MaxSubsetSum.html#TauCeti.prefixSum_le_maxSubsetSum). The probabilistic layers have not started: nothing yet on Chernoff bounds, Poissonization, the Erdős–Rényi limit, or the load bounds themselves.
