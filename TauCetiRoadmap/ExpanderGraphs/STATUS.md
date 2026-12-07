<!--tauceti-status:v1 {"roadmap":"ExpanderGraphs","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 secondAdjEigenvalue, nontrivialSpectralRadius, IsExpanderFamily; 1.3 the weighted dictionary","state":"partial"},{"id":"Layer 2","remaining":"the Cheeger inequality (2.1), its regular and spectral forms (2.2), and the diameter corollary for expander families","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"274452bf8649b2c344013d6703fff5c5ed798f45aeac5460ece760368d1ab5de","roadmap":"ExpanderGraphs","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ExpanderGraphs

This file documents the status of the ExpanderGraphs roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The expansion foundations are partly in place. The isoperimetric constant is complete as section 1.1 specifies it, and the logarithmic diameter bound of section 2.3 is proved. Expander families, the weighted dictionary and the Cheeger inequality have not started, and neither has anything from Layer 3 onward: Ramanujan families, the regular tree, coverings, prime cycles, and the LPS, property (T), Margulis and random-graph constructions.

### Named results

- **The diameter bound** — a graph on `n` vertices with maximum degree `D` and `0 < ε ≤ h(G)` has diameter at most `2 log n / log(1 + ε/D)`. This is the roadmap's second headline theorem, proved in full for general graphs rather than only for regular ones ([`diam_le_of_le_isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Diameter.html#SimpleGraph.diam_le_of_le_isoperimetricConstant)).
- **Ball growth under expansion** — while every smaller ball around a vertex holds at most half the vertices, the ball of radius `r` has at least `(1 + ε/D)^r` vertices. This is the engine of the diameter bound ([`pow_le_card_ball`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Diameter.html#SimpleGraph.pow_le_card_ball)).
- **Basic properties of the isoperimetric constant** — on at least two vertices the infimum is attained, a set and its complement have boundaries of the same size, and `h(G) > 0` exactly when `G` is connected ([`isoperimetricConstant_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant_spec)).
- **The isoperimetric constant of a cycle** — `h(Cₙ) = 2/⌊n/2⌋` for `n ≥ 3`, which tends to `0`. This is the standard example of a connected family that does not expand ([`isoperimetricConstant_cycleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant_cycleGraph)).
- **The isoperimetric constant of a complete graph** — `h(Kₙ) = ⌈n/2⌉` for `n ≥ 2`, attained by a set of `⌊n/2⌋` vertices ([`isoperimetricConstant_top`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant_top)).

### Notable definitions and infrastructure

- **The edge boundary** — the ordered adjacent pairs leaving a vertex set, defined on top of Mathlib's `interedges`. Its degree-counting identity, which says the degrees in `S` sum to the pairs inside `S` plus `|∂S|`, is what both the parity arguments and the diameter proof use ([`edgeBoundary`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.edgeBoundary)).
- **The isoperimetric constant** — the real infimum of `|∂S|/|S|` over nonempty `S` with `2|S| ≤ n`, with the junk value `0` on at most one vertex. Every expansion statement in the roadmap is phrased through it ([`isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant)).

### Roadmap coverage

Layer 1 is partial. Section 1.1 is done, including the prose targets: membership in the boundary, `h ≤ δ`, the values for `Kₙ` and `Cₙ`, and monotonicity. Section 1.2 (second eigenvalue, nontrivial spectral radius, `IsExpanderFamily`) and section 1.3 (the weighted dictionary) have not started. Layer 2 is partial: the diameter bound of 2.3 is proved, but its corollary for expander families waits on 1.2, and the Cheeger inequality with its regular and spectral forms (2.1, 2.2) has not started. Layers 3 through 9 are untouched.

## The frontier

- **Expander families (1.2)** — define `secondAdjEigenvalue`, `nontrivialSpectralRadius` and `IsExpanderFamily`, using SpectralGraphBounds 1.1 for the sorted eigenvalues. This also unlocks the logarithmic-diameter corollary of 2.3 for expander families, which needs only the existing bound.
- **The weighted dictionary (1.3)** — identify cut weights of `A + diag(c)` with `|∂S|`, and the Cheeger constant of a constant-degree weight with `h/k`. This rests on KernelsAndSpectralMethods 1.1, 2.2 and 3.1, and the existing complement-symmetry lemma supplies the restriction to `2|S| ≤ n`.
- **The Cheeger inequality (2.1, 2.2)** — `ν_{n-1}/2 ≤ h ≤ √(2dν_{n-1})`, then the `k`-regular form and the spectral characterization of expander families. It needs 1.3, plus the weighted Cheeger inequality of KernelsAndSpectralMethods 3.2 and the spectral gap of LaplacianSpectraAndSpanningTrees 6.4.
- **The regular tree (4.1)** — reduced words, the tree structure and uniqueness up to isomorphism. It uses Layer 1 only for notation and needs only Mathlib's `IsTree`, so it can proceed in parallel.
- **Ramanujan families (3.1)** — immediate from 2.2 once that lands, together with IharaZetaFunction 5.3 and GraphSpectra 3.2.
