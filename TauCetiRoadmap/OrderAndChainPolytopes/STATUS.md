<!--tauceti-status:v1 {"roadmap":"OrderAndChainPolytopes","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"compact convex structure, full dimension, facets and filter/antichain vertices (§1.1); continuity and piecewise linearity of transfer; the small checks of §1.3","state":"partial"},{"id":"Layer 2","remaining":"lattice-point equality with Ω(P,m+1) and the descent series, volume e(P)/n!, comparability invariants and the fence sec+tan","state":"untouched"}],"readme_sha":"7ded7d3a0a814cf678d6f6f48968616da0eec8f4d8aebfe52e8afabef70faf4c","roadmap":"OrderAndChainPolytopes","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: OrderAndChainPolytopes

This file documents the status of the OrderAndChainPolytopes roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Stanley's transfer map is done, including its integrality statement. The vertex and facet geometry of the two polytopes is not. Layer 1 is therefore partial, and Layer 2 (lattice counts, the order polynomial, volume and comparability invariants) is untouched.

### Named results

- **Stanley's transfer theorem** — the transfer map sends the order polytope onto the chain polytope ([`image_transfer_orderPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.image_transfer_orderPolytope)), and the inverse transfer sends it back ([`image_inverseTransfer_chainPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.image_inverseTransfer_chainPolytope)). Membership holds in both directions as an equivalence ([`transfer_mem_chainPolytope_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transfer_mem_chainPolytope_iff)).
- **Transfer is invertible on all of `ℝ^P`** — the two inverse identities ([`inverseTransfer_transfer`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.inverseTransfer_transfer), [`transfer_inverseTransfer`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transfer_inverseTransfer)) hold without the polytope hypotheses that the roadmap's target signatures impose.
- **Transfer preserves denominators** — for every real `m`, `m·f` has integer coordinates exactly when `m·φ(f)` does ([`transfer_integral`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transfer_integral); the inverse side is [`inverseTransfer_integral`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.inverseTransfer_integral)). This is the input to the equality of the two lattice-point counts.

### Notable definitions and infrastructure

- **The two poset polytopes**: [`orderPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Basic.html#TauCeti.orderPolytope) and [`chainPolytope`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Basic.html#TauCeti.chainPolytope). They are sets of real functions on `P`, cut out by their defining inequalities.
- **Transfer as an equivalence**: [`transferEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.transferEquiv) packages Stanley's map, which uses the zero endpoint at minimal elements, as a self-equivalence of `P → ℝ`. The lattice-point bijection of §2.1 can restrict this equivalence directly.
- **The chain-sum recursion** for the inverse transfer ([`inverseTransfer_eq_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PosetPolytope/Transfer.html#TauCeti.inverseTransfer_eq_add)): a chain ending at `x` is `x` alone, or `x` added to a chain ending below it. This recursion drives the induction over the poset.

### Roadmap coverage

Layer 1 is partial. §1.2 is done except for continuity and piecewise linearity of transfer on coordinate-order cells. §1.3 has its integrality theorem but none of the small checks (antichain, two-element chain, empty poset). §1.1 has only the defining inequalities: the tree index shows no compactness, convexity, full-dimension, facet or vertex results for these polytopes. Layer 2 is untouched; the index holds no lattice counts, order polynomial, descent series, volume or comparability-graph results for them.

## The frontier

- **Lattice-point equality (§2.1)** — `L_O(P)(m) = L_C(P)(m) = Ω(P,m+1)`. Transfer and its integrality are in place, so the chain side should follow from restricting the transfer equivalence. The descent-series identity also needs the P-partition input from SymmetricFunctions §5.2.
- **Vertices and facets (§1.1)** — order-polytope vertices as filter indicators and chain-polytope vertices as antichain indicators, the filter/minimal-antichain bijection, full dimension and the irredundant facets. Compactness and convexity of the two sets come first.
- **Regularity of transfer (§1.2)** — continuity and piecewise linearity, proved by restricting to coordinate-order cells. The volume comparison in §2.2 also needs this.
- **Small checks (§1.3)** — transfer is the identity on an antichain and partial differencing on a two-element chain, and the empty poset has one point in each polytope.
- **Volume `e(P)/n!` (§2.2)** — sorting cells covering the cube, null overlaps, and unimodularity of transfer on each cell. This depends on the TopologicalCombinatorics §1.1 cell model and on the regularity item above.
