<!--tauceti-status:v1 {"roadmap":"StronglyRegularAndMooreGraphs","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"optional: state the 2f√Δ and 2g√Δ forms of 1.3 explicitly, and the 1.1 remark on imprimitive graphs","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"optional: state the corollary that diameter-two Moore graphs have degree 2, 3, 7 or 57","state":"done"}],"readme_sha":"6a3fec5dc32c29d7cecb29077ec8c13594921e909f679a5a7691d5fc73e3f3d4","roadmap":"StronglyRegularAndMooreGraphs","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: StronglyRegularAndMooreGraphs

This file documents the status of the StronglyRegularAndMooreGraphs roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All of the roadmap's headline theorems are now proved: the spectrum and rationality conditions, Seidel's absolute bound, the friendship theorem, the Moore bounds and the Hoffman–Singleton theorem. All three layers are done. What remains is the restatement of results in the roadmap's exact forms, the remark on imprimitive graphs, and some of the listed examples.

### Named results

- **The Hoffman–Singleton theorem**: a strongly regular graph with parameters `(n, k, 0, 1)` that is not complete has `(n, k)` among `(5, 2)`, `(10, 3)`, `(50, 7)` and `(3250, 57)` ([`SimpleGraph.IsSRGWith.hoffman_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/HoffmanSingleton.html#SimpleGraph.IsSRGWith.hoffman_singleton)).
- **Conference graphs or integral eigenvalues**: a noncomplete strongly regular graph is either a conference graph, with parameters `(4μ + 1, 2μ, μ − 1, μ)` and both restricted multiplicities equal to `2μ`, or its eigenvalues `r` and `s` are integers ([`SimpleGraph.IsSRGWith.conference_or_integral`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Conference.html#SimpleGraph.IsSRGWith.conference_or_integral)).
- **Seidel's absolute bound**: for a noncomplete strongly regular graph with `0 < μ < k`, the multiplicities `f` and `g` of `r` and `s` satisfy `2n ≤ f(f + 3)` and `2n ≤ g(g + 3)` ([`SimpleGraph.IsSRGWith.two_mul_card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/AbsoluteBound.html#SimpleGraph.IsSRGWith.two_mul_card_le)).
- **The friendship theorem**: if any two distinct vertices of a finite nonempty graph have exactly one common neighbour, the graph is a windmill of triangles through one common vertex ([`SimpleGraph.friendship_iff_windmill`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Friendship.html#SimpleGraph.friendship_iff_windmill)).
- **The graphs attaining the Moore bound**: a graph of diameter `D ≥ 1` with degrees at most `k` has exactly `mooreBound k D` vertices if and only if it is `k`-regular and has no cycle of length at most `2D` ([`SimpleGraph.card_eq_mooreBound_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#SimpleGraph.card_eq_mooreBound_iff)). In diameter two such graphs are [strongly regular with parameters `(k² + 1, k, 0, 1)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Moore/DiamTwo.html#SimpleGraph.isSRGWith_of_diam_eq_two).

### Notable definitions and infrastructure

- **The restricted eigenvalues** [`TauCeti.srgEigenvalueR`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgEigenvalueR) and [`TauCeti.srgEigenvalueS`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgEigenvalueS) are defined from `(k, λ, μ)` alone. Together with the criterion that [they are integers exactly when the discriminant is a perfect square](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.exists_int_eq_srgEigenvalues_iff_isSquare), they let every integrality argument work on the parameters directly.
- **Adjacency eigenvalue multiplicity** [`SimpleGraph.adjEigenMultiplicity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Multiplicity.html#SimpleGraph.adjEigenMultiplicity) is the dimension of an eigenspace. It turns the spectral identities, the Frame quotient and the relation `(f − g)√Δ = −(2k + (n − 1)(λ − μ))` into counting constraints.
- **The absolute bound for two-distance matrices** [`Matrix.two_mul_card_le_rank_mul_rank_add_three`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Hadamard.html#Matrix.two_mul_card_le_rank_mul_rank_add_three) is a rank bound for a matrix with constant diagonal and two off-diagonal values. Seidel's bound is deduced from it, and it is stated with no reference to graphs.

### Roadmap coverage

**Layer 1** is done. The spectrum (1.2), the multiplicities and the Frame quotient (1.3), the conference-or-integral dichotomy (1.4) and the absolute bound (1.5) are all proved. One small gap remains in 1.3: its two displayed formulas for `2f√Δ` and `2g√Δ` are not stated in that form. Their content is the proved relations `f + g = n − 1` and [`(f − g)√Δ = −(2k + (n − 1)(λ − μ))`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Multiplicity.html#SimpleGraph.IsSRGWith.adjEigenMultiplicity_srgEigenvalueR_sub_adjEigenMultiplicity_srgEigenvalueS_mul_sqrt). The roadmap calls 1.1 a remark that no later section uses, and a search of the index finds no structure theorem for it. **Layer 2** (the friendship theorem) is done. **Layer 3** is done: the diameter bound (3.1), the girth bound (3.2), the extremal characterisation (3.3), the diameter-two step (3.4) and the Hoffman–Singleton theorem (3.5) are all in the index.

## The frontier

- **Diameter-two Moore graphs have degree 2, 3, 7 or 57**: this combines 3.4 and 3.5, and both are proved. The roadmap notes that this consequence is not stated separately, and the index does not state it.
- **The explicit multiplicity formulas of 1.3**: stating the `2f√Δ` and `2g√Δ` forms takes only algebra on the two landed relations.
- **Imprimitive strongly regular graphs (1.1)**: neither structure statement is in the index, namely that `μ = 0` gives a disjoint union of complete graphs and `μ = k` a complete multipartite graph. The examples realising both cases [are](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/CompleteEquipartite.html#TauCeti.compl_completeEquipartiteGraph_isSRGWith) [there](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/CompleteEquipartite.html#TauCeti.completeEquipartiteGraph_isSRGWith). The roadmap does not require this section.
- **The remaining examples**: the pentagon, the Petersen graph and the Hoffman–Singleton graph are present, but a search finds no Paley graphs and no Shrikhande graph.
- **A Moore graph of degree 57**: whether a graph with parameters `(3250, 57, 0, 1)` exists is an open problem. The roadmap makes no claim about it, and it is not a reachable target here.
