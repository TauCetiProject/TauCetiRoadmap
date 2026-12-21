<!--tauceti-status:v1 {"roadmap":"StronglyRegularAndMooreGraphs","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the conference-or-integral dichotomy (1.4), Seidel's absolute bound (1.5), and the explicit 2f√Δ, 2g√Δ multiplicity formulas of 1.3","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"diameter-two Moore graphs are SRG (1 + k², k, 0, 1) (3.4) and the Hoffman–Singleton theorem (3.5)","state":"partial"}],"readme_sha":"6a3fec5dc32c29d7cecb29077ec8c13594921e909f679a5a7691d5fc73e3f3d4","roadmap":"StronglyRegularAndMooreGraphs","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: StronglyRegularAndMooreGraphs

This file documents the status of the StronglyRegularAndMooreGraphs roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The friendship theorem (Layer 2) is done. Layer 3 is done through the characterisation of the graphs attaining the Moore bound, but the diameter-two step and the Hoffman–Singleton theorem are still to come. In Layer 1 the spectrum, the multiplicity relations and the Frame quotient are proved; the conference-or-integral dichotomy and Seidel's absolute bound have not begun.

### Named results

- **The spectrum of a strongly regular graph**: a strongly regular graph that is neither complete nor edgeless has exactly the eigenvalues `k`, `r` and `s`, where `r > s` are the roots of `x² − (λ − μ)x − (k − μ)`, and `r < k` when `μ > 0` ([`SimpleGraph.IsSRGWith.spectrum_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#SimpleGraph.IsSRGWith.spectrum_adjMatrix)).
- **The Frame quotient**: the multiplicities `f` and `g` of `r` and `s` satisfy `f g (r − s)² = n k (n − 1 − k)`, together with `f + g = n − 1` and `k + fr + gs = 0` ([`SimpleGraph.IsSRGWith.frame_quotient`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Multiplicity.html#SimpleGraph.IsSRGWith.frame_quotient)).
- **The friendship theorem**: if any two distinct vertices of a graph on a nonempty finite set have exactly one common neighbour, the graph is a windmill of triangles through one common vertex ([`SimpleGraph.friendship_iff_windmill`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Friendship.html#SimpleGraph.friendship_iff_windmill)). The proof uses the spectral route: a strongly regular graph with `λ = μ = 1` must be complete ([`SimpleGraph.IsSRGWith.eq_top_of_one_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Multiplicity.html#SimpleGraph.IsSRGWith.eq_top_of_one_one)).
- **The Moore bound for the girth**: a graph whose degrees are all at least `d` and which has no cycle of length at most `2t` has at least `mooreBound d t` vertices, whether or not it is connected ([`SimpleGraph.mooreBound_le_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#SimpleGraph.mooreBound_le_card)).
- **The graphs attaining the Moore bound**: a graph of diameter `D ≥ 1` with degrees at most `k` has exactly `mooreBound k D` vertices if and only if it is `k`-regular and has no cycle of length at most `2D` ([`SimpleGraph.card_eq_mooreBound_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#SimpleGraph.card_eq_mooreBound_iff)).

### Notable definitions and infrastructure

- **The restricted eigenvalues** [`TauCeti.srgEigenvalueR`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgEigenvalueR) and [`TauCeti.srgEigenvalueS`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgEigenvalueS). They are defined from `(k, λ, μ)` alone, so every integrality argument about the parameters can work with them directly.
- **Adjacency eigenvalue multiplicity** [`SimpleGraph.adjEigenMultiplicity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Multiplicity.html#SimpleGraph.adjEigenMultiplicity), the dimension of an eigenspace. It is what turns spectral identities into counting constraints on the parameters.
- **Moore numbers** [`TauCeti.mooreBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#TauCeti.mooreBound), with a layer-by-layer count of the vertices at each distance from a base vertex. The upper bound, the lower bound and the equality case all run through that count.

### Roadmap coverage

**Layer 1** is partial. 1.2 (the spectrum) is done. 1.3 is done in substance: the degree is a simple eigenvalue, the two linear relations on `f` and `g` hold and the Frame quotient is proved, but the explicit `2f√Δ` and `2g√Δ` formulas are not stated in that form. A search of the index finds neither 1.4 (conference graph or integral eigenvalues) nor 1.5 (Seidel's absolute bound). **Layer 2** is done. **Layer 3** is partial. 3.1, 3.2 and 3.3 are done, including [the Moore bound for the diameter](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#SimpleGraph.Connected.card_le_mooreBound). 3.4 is not stated as the roadmap asks, and 3.5 (the Hoffman–Singleton theorem) is absent. The index does contain the [Hoffman–Singleton graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Moore.html#TauCeti.hoffmanSingletonGraph_isSRGWith) with parameters `(50, 7, 0, 1)`.

## The frontier

- **Moore graphs of diameter two (3.4)**: it remains to state that a `k`-regular graph of diameter `2` with `1 + k²` vertices is strongly regular with parameters `(1 + k², k, 0, 1)`. The pieces are in the index: [Moore graphs are distance-regular](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Moore.html#SimpleGraph.isDistanceRegular_of_card_eq_mooreBound), distance-regular graphs of diameter two [are strongly regular](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/StronglyRegular.html#SimpleGraph.isDistanceRegular_and_diam_eq_two_iff), and the girth condition of 3.3 gives `λ = 0`.
- **Conference graph or integral eigenvalues (1.4)**: first state `(f − g)√Δ = −(2k + (n − 1)(λ − μ))`, which is algebra on the two landed multiplicity relations. Then split on whether `f = g` and use the irrationality of square roots of non-squares.
- **The Hoffman–Singleton theorem (3.5)**: this needs 1.4 and 3.4. Once those are in place, the divisibility argument giving `k ∈ {2, 3, 7, 57}` is short.
- **The multiplicity formulas of 1.3**: state the `2f√Δ` and `2g√Δ` forms explicitly. They follow from the proved relations by algebra.
- **Seidel's absolute bound (1.5)**: the longest remaining argument. It projects onto an eigenspace and counts dimensions of a two-distance set, and it depends only on 1.2 and 1.3, which have landed.
