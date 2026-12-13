<!--tauceti-status:v1 {"roadmap":"ExpanderGraphs","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 secondAdjEigenvalue, nontrivialSpectralRadius, IsExpanderFamily; 1.3 the weighted dictionary","state":"partial"},{"id":"Layer 2","remaining":"the Cheeger inequality (2.1), its regular and spectral forms (2.2), and the diameter corollary for expander families","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.2 switching: switchSigning and twoLift_switchSigning, with the all-positive and all-negative signings","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"c4f4dbb2534aac99b7ec29413e8c4ee541dc1b7b951fd830ac57742248f76809","roadmap":"ExpanderGraphs","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: ExpanderGraphs

This file documents the status of the ExpanderGraphs roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three pieces are complete: the isoperimetric constant (1.1), the logarithmic diameter bound (2.3) and coverings (5.1). Expander families, the weighted dictionary, the Cheeger inequality and switching have not started. Nothing has landed for the regular tree, prime cycles, or the Ramanujan, LPS, property (T), Margulis and random-graph constructions.

### Named results

- **The diameter bound** — a graph on `n` vertices with maximum degree `D` and `0 < ε ≤ h(G)` has diameter at most `2 log n / log(1 + ε/D)`. It is proved for all graphs, not only regular ones ([`diam_le_of_le_isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Diameter.html#SimpleGraph.diam_le_of_le_isoperimetricConstant)).
- **Spectrum containment for coverings** — the characteristic polynomial of the adjacency matrix of the base of a covering divides that of the cover, over every commutative ring. So the spectrum of the base lies inside that of the cover, with multiplicity ([`IsCovering.charpoly_dvd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Covering.html#SimpleGraph.Hom.IsCovering.charpoly_dvd)).
- **Fibres of a covering** — a covering of a preconnected graph has fibres of constant size ([`IsCovering.exists_card_fiber_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Covering.html#SimpleGraph.Hom.IsCovering.exists_card_fiber_eq)).
- **Basic properties of the isoperimetric constant** — on at least two vertices the infimum is attained, a set and its complement have boundaries of the same size, and `h(G) > 0` exactly when `G` is connected ([`isoperimetricConstant_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant_spec)).
- **The isoperimetric constant of a cycle** — `h(Cₙ) = 2/⌊n/2⌋` for `n ≥ 3`, which tends to `0`. This is the standard example of a connected family that does not expand ([`isoperimetricConstant_cycleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant_cycleGraph)). The value `⌈n/2⌉` for complete graphs is computed too.

### Notable definitions and infrastructure

- **The isoperimetric constant** — the real infimum of `|∂S|/|S|` over nonempty `S` with `2|S| ≤ n`. Every expansion statement in the roadmap is phrased through it ([`isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant)).
- **The edge boundary** — the ordered adjacent pairs leaving a vertex set. Its degree-counting identity drives both the parity arguments and the ball-growth proof of the diameter bound ([`edgeBoundary`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.edgeBoundary)).
- **Coverings** — surjective homomorphisms that are bijective on every neighbourhood. Eigenvectors of the base pull back to eigenvectors of the cover, and the bijection between fibres over adjacent vertices is explicit. This is what the `2`-lifts of 5.2 and the downstream random-regular-graph work will use ([`IsCovering`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Covering.html#SimpleGraph.Hom.IsCovering)).

### Roadmap coverage

Layer 1 is partial. Section 1.1 is done, including all of its prose targets. Section 1.2 (second eigenvalue, nontrivial spectral radius, `IsExpanderFamily`) and section 1.3 (the weighted dictionary) have not started. Layer 2 is partial. The diameter bound of 2.3 is proved, but its corollary for expander families waits on 1.2, and the Cheeger inequality (2.1, 2.2) has not started. Layer 5 is partial. Section 5.1 is done, with eigenvector pullback, spectrum containment, constant fibres and composition. Switching (5.2) has not started. Layers 3, 4 and 6 through 9 are untouched.

## The frontier

- **Expander families (1.2)** — define `secondAdjEigenvalue`, `nontrivialSpectralRadius` and `IsExpanderFamily` using the sorted eigenvalues of SpectralGraphBounds 1.1. This also unlocks the expander-family corollary of the diameter bound, which needs nothing more.
- **Switching (5.2)** — define `switchSigning` and show that switching gives an isomorphic `2`-lift with the same signed characteristic polynomial. The proof is elementary, but it needs `signedAdjMatrix` (MatchingPolynomial 2.1) and `twoLift` (RamanujanGraphs 3.1).
- **The weighted dictionary (1.3)** — identify the cut weights of `A + diag(c)` with `|∂S|`, and the Cheeger constant of a constant-degree weight with `h/k`. It rests on KernelsAndSpectralMethods 1.1, 2.2 and 3.1. The existing complement-symmetry lemma supplies the restriction to `2|S| ≤ n`.
- **The Cheeger inequality (2.1, 2.2)** — prove `ν_{n-1}/2 ≤ h ≤ √(2dν_{n-1})`, then the regular form and the spectral characterization of expander families. It needs 1.3, the weighted Cheeger inequality of KernelsAndSpectralMethods 3.2 and the spectral gap of LaplacianSpectraAndSpanningTrees 6.4.
- **The regular tree (4.1)** — reduced words, the tree structure and uniqueness up to isomorphism. It needs only Mathlib's `IsTree`, so it can proceed in parallel with everything above.
