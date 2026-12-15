# Progress log: StrongPerfectGraphTheorem

An append-only record of what landed on the StrongPerfectGraphTheorem roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"06f2aae86d3dd6550e5e3866c4e244f8295e765d","prs":[54029],"roadmap":"StrongPerfectGraphTheorem","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## StrongPerfectGraphTheorem: 2026-12-08 to 2026-12-08 (`06f2aae` to `d5573ad`)

The roadmap's first contribution defines [Berge graphs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsBerge): graphs in which neither the graph nor its complement has an induced odd cycle of length at least five (TauCeti#54029). The definition comes with the characterisation the later layers will actually use, [that a graph is Berge exactly when every hole in it and in its complement is even](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.isBerge_iff_forall_isCycle). It also comes with the bridge behind that characterisation: [an induced copy of a cycle graph is the same thing as an induced cycle of that length](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/Chord.html#SimpleGraph.cycleGraph_isIndContained_iff).

Around these sits the expected closure API. The Berge property passes to [complements](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsBerge.compl), induced subgraphs and isomorphic graphs, and it is [determined by finite induced subgraphs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.isBerge_iff_forall_finite_induce), which is what lets the strong perfect graph theorem be stated without finiteness. [Odd cycles on at least five vertices are not Berge](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.not_isBerge_cycleGraph). This covers most of §1.2 but not all of Layer 1. Still missing are the induced-path API of §1.1 with its closing-up lemma, the parity lemma for paths, the fact that bipartite graphs are Berge, the theorem that perfect graphs are Berge, and minimal and minimum imperfect graphs.
