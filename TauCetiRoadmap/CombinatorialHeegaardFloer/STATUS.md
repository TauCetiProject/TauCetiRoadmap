<!--tauceti-status:v1 {"roadmap":"CombinatorialHeegaardFloer","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bigraded mapping cones (§1.2) and the module-level shift and tensor API of §1.1","state":"partial"},{"id":"Layer 2","remaining":"the link in S³ presented by a grid, its move invariance, Cromwell's theorem, grid determinant = Alexander polynomial","state":"partial"},{"id":"Layer 3","remaining":"GĤ of links as a module under grid moves (series known for odd ℓ), composition laws, mirror and genus bound, §§3.9–3.11, sign assignments, filtered invariance","state":"partial"},{"id":"Layer 4","remaining":"edge blow-ups of non-bipartite graphs, blow-up invariance of Némethi's T⁺ cohomology, the integral L.3 model and remaining comparisons","state":"partial"},{"id":"Layer 5","remaining":"∂² = 0 for nice diagrams, hat-homology invariance under nice isotopies and handle slides, HF̂_st(Y), integer coefficients","state":"partial"}],"readme_sha":"04e4e033ebdf241c4efc2eae40f7f4e674b26a15bf185d850a5550c752d33f64","roadmap":"CombinatorialHeegaardFloer","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CombinatorialHeegaardFloer

This file documents the status of the CombinatorialHeegaardFloer roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In characteristic two, the core of Layer 3 is done. Grid homology is invariant under grid moves with its gradings, for knots and now, in its unblocked form, for links of any number of components. The Milnor conjecture is proved for grid knots. Lattice homology is invariant under blow-ups at a vertex and along edges of bipartite graphs. Every layer is still partial. Knots in `S³`, `GĤ` of links as a module, mirror symmetry and `HF̂_st` remain open.

### Named results

- **The Milnor conjecture for grid knots** — for coprime `P` and `Q`, the knot of the standard `(P, Q)` torus grid [has unknotting number `(P−1)(Q−1)/2`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/TorusLink/Milnor.html#TauCeti.GridLink.unknottingNumber_toGridLink_torusLink). The lower bound comes from [`|τ| ≤ u`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/Tau.html#TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber).
- **Bigraded invariance of grid homology of knots** — knot grids related by grid moves have [isomorphic `GH⁻` as Maslov–Alexander bigraded `K[U]`-modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Bigraded/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedUnblockedHomologyIsomorphic_of_movesTo) and [isomorphic bigraded `GĤ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/SimplyBlocked/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyIsomorphic_of_movesTo). This is Ozsváth–Stipsicz–Szabó's Theorem 5.3.1.
- **Graded invariance of `GH⁻` of links** — diagrams related by grid moves have unblocked homologies [isomorphic over the component polynomial rings](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/ComponentAction/Bigraded.html#TauCeti.GridDiagram.collapsedBigradedUnblockedHomologyIsomorphic_of_movesTo). The isomorphism is semilinear along a bijection of components and preserves the Maslov and collapsed Alexander gradings, as in Theorem 11.1.2.
- **Blow-up invariance of lattice homology** — for every odd value on the exceptional class, lattice homology is unchanged in every cubical degree by [blowing up a vertex](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/BlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpVertex) and by [blowing up an edge of a bipartite graph](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/EdgeBlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpEdge).
- **The correction-term identity** — on a negative-definite plumbing, the maximum of `(k′² + |V|)/4` over the orbit of `k` [is `(k² + |V|)/4 − 2m_k`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Covector/Square.html#TauCeti.PlumbingGraph.IsNegativeDefinite.isGreatest_latticeCorrectionTerm).

### Notable definitions and infrastructure

- [τ of a grid knot](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Move/Tau.html#TauCeti.GridLink.IsKnot.tau) and the [unknotting number](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/UnknottingNumber.html#TauCeti.GridLink.unknottingNumber) are defined on grid diagrams modulo grid moves. This let the Milnor conjecture be stated without knots in `S³`.
- [Lattice homology is the homology of the sublevel sets](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Filtration/SublevelHomology.html#TauCeti.PlumbingGraph.latticeChainHomologyEquiv): as an `𝔽₂[U]`-module it is `⊕ₙ H_q(S_n; 𝔽₂)`. Both blow-up arguments work in this setting.
- The [stable hat invariant](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/StableInvariant.html#TauCeti.HeegaardRegionSystem.hatStableClass) of a Heegaard diagram is defined whenever its hat differential squares to zero. It is unchanged by adding basepoints and by type-`g` stabilization.

### Roadmap coverage

**Layer 3** (Lane G) is partial.
- **Done:** §3.2, where stabilization maps now preserve the collapsed grading; §3.3, with the simply blocked complex of a link; §3.7; and §3.5 for knots. `GH̃ ≅ GĤ ⊗ W^(n−ℓ)` [holds as Poincaré series](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/FullyBlocked.html#TauCeti.GridDiagram.collapsedBigradedFullyBlockedHomologyPoincareSeries_eq_mul_W_pow) for any `ℓ`.
- **Partial:**
  - §3.4 has the determinant formula but not `Δ_K`.
  - §3.5 lacks the composition laws of the move isomorphisms.
  - §3.6 has graded `GH⁻` of links. For `GĤ` of links it has only [invariance of the Poincaré series for odd `ℓ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/Invariance.html#TauCeti.OddComponentGridDiagram.collapsedBigradedPartiallyBlockedHomologyPoincareSeries_eq_of_movesTo).
  - §3.8 has reflection, rotation and conjugation of the `GĤ` series.
  - §3.12 has a signed differential, but sign assignments are not shown to exist.
  - §3.13 has filtered invariance only for cyclic permutations.
- **Not started:** §§3.9–3.11.

**Layer 1** is partial. It has filtered homotopy equivalences and the graded `k[X]`-module structure theorem. Bigraded mapping cones and the module-level shift and tensor API of §1.1 are missing. **Layer 2** is partial: it has only Gauss codes of knot grids.

**Layer 4** is partial. It has §4.1 except edge blow-ups of non-bipartite graphs, §4.6, and Zemke's model compared with the native complex. For §4.2, Némethi's `T⁺` cochains have `δ_w² = 0` and a [cohomology](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Cohomology/Basic.html#TauCeti.PlumbingCube.latticeCohomology), but its blow-up invariance was not found. L.3 is missing.

**Layer 5** is partial. It has nice diagrams, both admissibilities, handle slides preserving niceness and the stable hat class. It has no unconditional `∂² = 0` and no invariance under nice moves.

## The frontier

- **`GĤ` of links as a module.** Upgrade the odd-`ℓ` series invariance to a bigraded isomorphism under grid moves for every `ℓ`. Then state the composition laws of the move isomorphisms.
- **Edge blow-ups of non-bipartite graphs (§4.1).** Bipartite graphs, including all trees, are done. Graphs with odd cycles remain.
- **Némethi's cohomology (§4.2).** Prove invariance of `H^*` under `(−1)`-blow-ups of valence at most two, and define `m_k` and the Euler characteristics on this model.
- **The hat complex.** Prove `∂² = 0` for nice diagrams and hat-homology isomorphisms under nice isotopies and handle slides. Then `HF̂_st(Y)` and integer coefficients follow.
- **Mirror symmetry and Cromwell's theorem.** `GĤ` of the mirror and `τ(m(K)) = −τ(K)` are missing. The genus bound needs the link in `S³` from Layer 2, and until then `u` and τ are invariants of grid links only.
