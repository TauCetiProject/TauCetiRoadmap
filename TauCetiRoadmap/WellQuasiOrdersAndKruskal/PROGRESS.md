# Progress log: WellQuasiOrdersAndKruskal

An append-only record of what landed on the WellQuasiOrdersAndKruskal roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7b1e8a5b24a38efe82154652494d532afe62b9fc","prs":[54152],"roadmap":"WellQuasiOrdersAndKruskal","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
## WellQuasiOrdersAndKruskal: 2026-12-05 to 2026-12-06 (`7b1e8a5` to `c84fe6f`)

The roadmap toward Kruskal's tree theorem has its first objects: finite rooted [plane trees](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree), each a label with an ordered list of subtrees (TauCeti#54152). Around the type comes the basic API that the roadmap's first step asks for: the root [label](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.label) and [children](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.children), [extensionality](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.ext) (a tree is determined by these two), the [number of nodes](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.size) with the fact that [each child is strictly smaller](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.size_lt_size_of_mem) than its parent, and a [recursion principle](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane.html#TauCeti.PlaneTree.rec') whose step at a node can use the result for every child. Homeomorphic embedding, the relation Kruskal's theorem is about, has not been defined yet, and nothing from the later layers has started.
