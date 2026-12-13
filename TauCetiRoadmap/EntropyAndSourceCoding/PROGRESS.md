# Progress log: EntropyAndSourceCoding

An append-only record of what landed on the EntropyAndSourceCoding roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d652a4932b04cb631c33d056615f7ddaed6f164c","prs":[52845],"roadmap":"EntropyAndSourceCoding","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## EntropyAndSourceCoding: 2026-12-04 to 2026-12-05 (`d652a49` to `2b41f50`)

The first result of this roadmap has landed: [submodularity of entropy](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_restrict_union_add_inter_le) for finite families of finite-valued labels, the statement `H(X_(S ∪ T)) + H(X_(S ∩ T)) ≤ H(X_S) + H(X_T)` that opens Layer 1 and on which Shearer's lemma will rest (TauCeti#52845). It is proved under any finite measure rather than only a probability measure, with the joint labels formed by restricting the family to a finite set of indices. The route is the one the roadmap proposes: a [three-label form](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_pair_pair_add_le), `H(X, Y, Z) + H(Y) ≤ H(X, Y) + H(Y, Z)` for labels `X` and `Z` with measurable fibres, together with a [relabelling lemma](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_restrict_eq_pair) identifying the entropy of a joint label on `S ∪ T` with that of the pair of its restrictions to `S` and `T`, and two small facts about restricting dependent functions to a pair of covering sets.

Nothing else on the roadmap moved. The rest of the API in 1.1 that Shearer's lemma needs, monotonicity in the index set and the averaging description of conditional entropy, was not added here, and whether it is already available is not established by this report. Shearer's lemma, Fano's inequality, the prefix-code layer and the memoryless-source layer have not started.
