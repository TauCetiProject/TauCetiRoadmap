<!--tauceti-status:v1 {"roadmap":"ExpanderGraphs","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 exists_isExpanderFamily: apply 3.1 to the bipartite Ramanujan graphs of every degree now in the index, on Fin (2d · 2^m)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"c4f4dbb2534aac99b7ec29413e8c4ee541dc1b7b951fd830ac57742248f76809","roadmap":"ExpanderGraphs","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: ExpanderGraphs

This file documents the status of the ExpanderGraphs roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the nine layers are done: expansion and its spectral theory (Layers 1 and 2), the regular tree (4), coverings and switching (5), prime cycles and the Euler product (6), and groups and expanders (8). Layer 3 is partial, missing only the existence of expander families of every degree. Nothing has landed for the Lubotzky–Phillips–Sarnak graphs (7) or for random graphs (9).

### Named results

- **The Cheeger inequality** — a graph with maximum degree `d` and algebraic connectivity `a(G)` has `a(G)/2 ≤ h(G) ≤ √(2d a(G))`. As a consequence, [connected `k`-regular families are expanders exactly when their spectral gaps `k - θ₂` are bounded away from zero](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/SpectralGap.html#SimpleGraph.isExpanderFamily_iff_spectralGap) ([`isoperimetricConstant_bounds`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Cheeger.html#SimpleGraph.isoperimetricConstant_bounds)).
- **The spectrum of the regular tree** — for `k ≥ 2` the adjacency operator of the `k`-regular tree on `ℓ²` has norm `2√(k - 1)` and spectrum `[-2√(k - 1), 2√(k - 1)]` ([`exists_adjacencyOperator_regularTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RegularTree/Spectrum.html#TauCeti.exists_adjacencyOperator_regularTree)).
- **Property (T) gives expanders** — for a group with property (T) and a finite generating set, the Cayley graphs of all its finite quotients have isoperimetric constant bounded below uniformly ([`exists_pos_le_isoperimetricConstant_of_propertyT`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/PropertyT.html#TauCeti.exists_pos_le_isoperimetricConstant_of_propertyT)).
- **Margulis's theorem** — the second eigenvalue of the `8`-regular Margulis multigraph on `ℤ/m × ℤ/m` is at most `8 - ε` for one `ε > 0` and every `m` ([`exists_pos_eigenvalues₀_margulis_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/Margulis.html#TauCeti.exists_pos_eigenvalues₀_margulis_le)).
- **The Euler product of the Ihara zeta function** — `ζ(u)` is the product over prime cycles of `(1 - u^{ℓ(P)})⁻¹`, proved both modulo `u^{M+1}` and as a coefficientwise convergent product in `ℚ⟦u⟧` ([`trunc_iharaZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/EulerProduct.html#SimpleGraph.trunc_iharaZeta), [`hasProd_iharaZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/EulerProduct.html#SimpleGraph.hasProd_iharaZeta)).

### Notable definitions and infrastructure

- **Expander families and the isoperimetric constant** — the infimum of `|∂S|/|S|` over sets holding at most half the vertices, and sequences of connected `k`-regular graphs on which it is uniformly positive. Every expansion statement in the roadmap is phrased through these ([`isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant), [`IsExpanderFamily`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/ExpanderFamily.html#SimpleGraph.IsExpanderFamily)).
- **The regular tree on reduced words** — it is unique among trees in which every vertex has `k` neighbours, and it [covers every connected `k`-regular graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RegularTree.html#SimpleGraph.Connected.exists_isCovering_regularTree). This makes it the universal cover that later work on random regular graphs and Friedman's theorem needs ([`regularTree_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RegularTree.html#TauCeti.regularTree_spec)).
- **The adjacency operator on `ℓ²`** — a self-adjoint bounded operator for any graph of bounded degree, with a weighted Schur test bounding its norm. It is what lets infinite graphs carry spectral statements ([`adjacencyCLM`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjacencyOperator.html#SimpleGraph.adjacencyCLM)).

### Roadmap coverage

- **Done:** Layers 1, 2, 4, 5, 6 and 8.
  - Layer 2 includes the [diameter bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Diameter.html#SimpleGraph.diam_le_of_le_isoperimetricConstant).
  - Layer 4 includes the [closed-walk count at the root](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RegularTree/Walk.html#TauCeti.card_walk_regularTreeRoot).
  - Layer 8 includes the [abelian obstruction](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Abelian.html#TauCeti.exists_forall_isoperimetricConstant_mulCayley_lt).
- **Partial:** Layer 3 has 3.1, that [Ramanujan families are expanders](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Ramanujan.html#SimpleGraph.isExpanderFamily_of_isRamanujan). It is missing 3.2, `exists_isExpanderFamily`.
- **Untouched:** Layers 7 and 9. The index holds no LPS quaternions, splittings or LPS Cayley graphs, and no adjacency-spectrum result for `G(n, p)`.

## The frontier

- **Expander families of every degree (3.2).** The prerequisite the previous report said was missing is now in the index: [bipartite Ramanujan graphs of every degree](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ramanujan/Existence.html#SimpleGraph.exists_connected_isBipartite_isRamanujan), following Marcus–Spielman–Srivastava. What remains is to apply 3.1 with `q = d - 1`. The README asks for a family on the vertex types `Fin (2d · 2^m)`, so the existence statement may first need to be brought to that form.
- **The Lubotzky–Phillips–Sarnak construction (7.1, 7.2).** Nothing has started. The first step is the quaternions of norm `p` and their splitting modulo `q`, with Jacobi's count `2(p + 1)`. After that come the regularity, bipartiteness and girth bounds of `lpsGraph_spec`.
- **Connectedness and expansion of the LPS graphs (7.3).** This is the deepest remaining target. It needs generation of `PSL₂(𝔽_q)` through its subgroup classification, and the bound `(q - 1)/2` on the degree of a nontrivial representation, set against a count of closed walks. The expansion corollary then follows from 2.2.
- **The spectrum of `G(n, p)` (9.1).** Nothing has started. The suggested route goes through the Wigner edge and semicircle limits of RandomMatrices 4.3 and 4.5, transferred by Weyl's inequality and a rank bound.
