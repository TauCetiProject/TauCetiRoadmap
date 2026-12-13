# Progress log: DrinfeldModulesAndTModulesPartII

An append-only record of what landed on the DrinfeldModulesAndTModulesPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"2123b73942a0ab3d5cb40a3f1669015b085fdc2d","prs":[52946],"roadmap":"DrinfeldModulesAndTModulesPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## DrinfeldModulesAndTModulesPartII: 2026-12-04 to 2026-12-05 (`2123b73` to `1b93b9e`)

This window brought one piece of combinatorial groundwork in Layer 0, from TauCeti#52946. It defines [prefix dominance](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/PrefixDominance.html#TauCeti.MultipleZeta.PrefixDominates) on indices: one index is below another when they have the same weight and each of its partial sums is at most the matching partial sum of the other. The pull request shows that this relation [is a preorder](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/PrefixDominance.html#TauCeti.MultipleZeta.instIsPreorderListNatPrefixDominates). It also proves the depth comparison of Im–Kim–Le–Ngo Dac–Pham's Remark 1.1: an index that prefix-dominates a positive index [has at least its depth](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/PrefixDominance.html#TauCeti.MultipleZeta.PrefixDominates.length_le). The rest of §0.1 was not part of this window: the collapse operators, initial segments, k-admissibility and character arrays. Neither were any Carlitz power sums or function-field zeta values.
