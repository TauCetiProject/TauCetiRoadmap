# Progress log: HigherRecursionTheory

An append-only record of what landed on the HigherRecursionTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"42f825173b4ad4187b7330e0388f4fc2a60ea0d6","prs":[64078],"roadmap":"HigherRecursionTheory","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
## HigherRecursionTheory: 2026-12-25 to 2026-12-25 (`42f8251` to `5d07c80`)

The roadmap's first contribution fixes the rank convention for trees, §0.3 of Layer 0, which everything later in the roadmap computes with (TauCeti#64078). A nonempty tree [is well-founded exactly when its rank is positive](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.isWellFounded_iff_rank_pos), because ill-founded trees get rank `0`. On a well-founded tree the rank is [the successor of the supremum of the ranks of the children present](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.IsWellFounded.rank_eq_succ_biSup). Two clauses bound the rank from the children: a [successor clause](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.isWellFounded_and_rank_le_succ_iff), and a [limit clause](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.isWellFounded_and_rank_le_succ_iSup_iff) for the supremum of a strictly increasing family with no last index. Both carry well-foundedness inside the statement, in the form the bounded tree decision of Layer 3 will need. Along the way it is shown that [a tree's rank is never a limit ordinal](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.not_isSuccLimit_rank) and that a tree is well-founded exactly when all its children are. A few order-theoretic facts support this, among them that the least upper bound of a strictly increasing family with no maximum is a limit.

The work also adds an example, [the tree of sequences of length at most `n`](https://taucetiproject.org/docs/TauCeti/Examples/SetTheory/Descriptive/Tree.html#TauCeti.TreeRankExamples.lengthTree), and proves it is well-founded. The tree codes of §0.2 and everything from Layer 1 on are still to come.
