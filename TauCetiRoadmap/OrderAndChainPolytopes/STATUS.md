<!--tauceti-status:v1 {"roadmap":"OrderAndChainPolytopes","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"compactness, convexity, full dimension, facets and filter/antichain vertices (§1.1); continuity and piecewise linearity of transfer; the small checks of §1.3","state":"partial"},{"id":"Layer 2","remaining":"chain-polytope volume via unimodular transfer on cells; lattice counts Ω(P,m+1) and the descent series (§2.1); comparability invariants and fence sec+tan (§2.3)","state":"partial"}],"readme_sha":"7ded7d3a0a814cf678d6f6f48968616da0eec8f4d8aebfe52e8afabef70faf4c","roadmap":"OrderAndChainPolytopes","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: OrderAndChainPolytopes

This file documents the status of the OrderAndChainPolytopes roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Stanley's transfer map is done, including its integrality statement, and so is the volume `e(P)/n!` of the order polytope. Each layer is still partial. The vertex and facet geometry of Layer 1 has not begun, and in Layer 2 there are no lattice-point counts, no chain-polytope volume and no comparability invariants.

### Named results

- **The volume of the order polytope** — the monotone functions `P → ℝ` with values in `[0,1]` have volume `e(P)/n!`, where `e(P)` is the number of linear extensions ([`volume_Icc_inter_setOf_monotone`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Volume.html#TauCeti.volume_Icc_inter_setOf_monotone)). It is stated for that set of functions rather than through the `orderPolytope` constant.
- **The sorting-cell decomposition of the cube** — the `n!` cells `0 ≤ f(w₁) ≤ ⋯ ≤ f(wₙ) ≤ 1` cover the unit cube, overlap only in null sets and each has [volume `1/n!`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Volume.html#TauCeti.volume_sortingCell). The cells of the linear extensions [make up exactly the order polytope](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Volume.html#TauCeti.iUnion_sortingCell_subtype_monotone).
- **Stanley's transfer theorem** — transfer carries the order polytope onto the chain polytope ([`image_transfer_orderPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.image_transfer_orderPolytope)), and inverse transfer carries it back ([`image_inverseTransfer_chainPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.image_inverseTransfer_chainPolytope)). The two inverse identities ([`inverseTransfer_transfer`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.inverseTransfer_transfer)) hold on all of `ℝ^P`.
- **Transfer preserves denominators** — for every real `m`, `m·f` is integral exactly when `m·φ(f)` is ([`transfer_integral`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transfer_integral), with the inverse side [`inverseTransfer_integral`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.inverseTransfer_integral)). This is the input to the equality of the two lattice-point counts.

### Notable definitions and infrastructure

- **The two poset polytopes**: [`orderPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Basic.html#TauCeti.orderPolytope) and [`chainPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Basic.html#TauCeti.chainPolytope), sets of real functions on `P` cut out by their defining inequalities.
- **Transfer as an equivalence**: [`transferEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transferEquiv) packages Stanley's map, with the zero endpoint at minimal elements, as a self-equivalence of `P → ℝ`. The §2.1 lattice-point bijection can be a restriction of it. Transfer is also [injective whenever `<` is well-founded](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transfer_injective).
- **Sorting cells**: [`sortingCell`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Volume.html#TauCeti.sortingCell) is the real unit-cube cell of a listing of the coordinates. It comes with relabelling and measurability lemmas, so it can carry the chain-polytope volume comparison of §2.2.

### Roadmap coverage

Layer 1 is partial. §1.2 is done except for continuity and piecewise linearity of transfer. §1.3 has its integrality theorem but none of the small checks (antichain, two-element chain, empty poset). §1.1 has only the defining inequalities: the tree index shows no compactness, convexity, full-dimension, facet or vertex results for these polytopes. Layer 2 is partial. In §2.2 the order-polytope volume `e(P)/n!` is done, together with the cube cover, the null overlaps and the cell volumes. The equality `vol(C(P)) = vol(O(P))` is missing, and so is the comparison with the TopologicalCombinatorics §1.1 grid cells. §2.1 (lattice counts, order polynomial, descent series) and §2.3 (comparability invariants, fence and sec + tan) have nothing in the tree index.

## The frontier

- **Chain-polytope volume (§2.2)**: prove `vol(C(P)) = e(P)/n!` by showing that transfer is unimodular on each linear-extension sorting cell. The cells, their volumes and the cover of `O(P)` are all in place.
- **Lattice-point equality (§2.1)**: prove `L_O(P)(m) = L_C(P)(m) = Ω(P,m+1)`. Transfer and its integrality are in place, so the chain side should follow by restricting the transfer equivalence. The descent-series identity also needs the P-partition input from SymmetricFunctions §5.2.
- **Regularity of transfer (§1.2)**: prove continuity and piecewise linearity, by restricting to the sorting cells that now exist.
- **Vertices and facets (§1.1)**: identify the order vertices with filter indicators and the chain vertices with antichain indicators, construct the filter/minimal-antichain bijection, and prove full dimension and the irredundant facets. Compactness and convexity of the two sets come first.
- **Small checks (§1.3)**: show transfer is the identity on an antichain and partial differencing on a two-element chain, and that the empty poset has one point in each polytope.
