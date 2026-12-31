<!--tauceti-status:v1 {"roadmap":"CombinatorialHeegaardFloer","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bigraded form of §1.2 on Mathlib's homotopyCofiber, with the connecting map of its long exact sequence identified","state":"partial"},{"id":"Layer 2","remaining":"the link in S³ presented by a grid, its move invariance, Cromwell's theorem, grid determinant = Alexander polynomial","state":"partial"},{"id":"Layer 3","remaining":"GĤ of links as a module, composition laws along move sequences, mirror module symmetries and τ(m(K)) = −τ(K), §§3.9–3.11, sign assignments, filtered invariance","state":"partial"},{"id":"Layer 4","remaining":"non-bipartite edge blow-ups, blow-up invariance of Némethi's cohomology, the Némethi–[K,E] comparison, Seifert outputs","state":"partial"},{"id":"Layer 5","remaining":"∂² = 0 for nice diagrams, hat-homology invariance under nice isotopies and handle slides, HF̂_st(Y), integer coefficients","state":"partial"}],"readme_sha":"6473c28ac56be2f57699fbb26ec61de9e039d2f41474c0511212acd705a17346","roadmap":"CombinatorialHeegaardFloer","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: CombinatorialHeegaardFloer

This file documents the status of the CombinatorialHeegaardFloer roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In characteristic two, the core of grid homology is done. It is invariant under grid moves with its gradings, for knots and, in its unblocked form, for links. The Milnor conjecture holds for grid knots, and `GH̃ ≅ GĤ ⊗ W^⊗(n−ℓ)` is an isomorphism. Lattice homology is invariant under vertex blow-ups and bipartite edge blow-ups, and all four of its models have complexes squaring to zero. Every layer is still partial: knots in `S³`, `GĤ` of links as a module, the mirror theorems and `HF̂_st` are open.

### Named results

- **The Milnor conjecture for grid knots** — for coprime `P` and `Q`, the knot of the standard `(P, Q)` torus grid [has unknotting number `(P−1)(Q−1)/2`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/TorusLink/Milnor.html#TauCeti.GridLink.unknottingNumber_toGridLink_torusLink). The lower bound comes from [`|τ| ≤ u`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/Tau.html#TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber).
- **Bigraded invariance of grid homology of knots** — knot grids related by grid moves have [isomorphic `GH⁻` as Maslov–Alexander bigraded `K[U]`-modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Bigraded/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedUnblockedHomologyIsomorphic_of_movesTo). They also have [isomorphic bigraded `GĤ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/SimplyBlocked/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyIsomorphic_of_movesTo) (Theorem 5.3.1).
- **Graded invariance of `GH⁻` of links** — diagrams related by grid moves have unblocked homologies [isomorphic over the component polynomial rings](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/ComponentAction/Bigraded.html#TauCeti.GridDiagram.collapsedBigradedUnblockedHomologyIsomorphic_of_movesTo), preserving Maslov and collapsed Alexander gradings (Theorem 11.1.2).
- **The stabilization formula** — for a grid of size `n` presenting an `ℓ`-component link, [`GH̃` is `GĤ ⊗ W^⊗(n−ℓ)`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/FullyBlocked.html#TauCeti.GridDiagram.exists_linearEquiv_fullyBlockedHomology_tensorProduct) (Propositions 4.6.15 and 8.2.8).
- **Blow-up invariance of lattice homology** — for every odd value on the exceptional class, lattice homology is unchanged in every cubical degree by [blowing up a vertex](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/BlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpVertex). The same holds for [blowing up an edge of a bipartite graph](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/EdgeBlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpEdge).

### Notable definitions and infrastructure

- [Stable equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Bigraded/StableEquiv.html#TauCeti.InternalGrading.IsStablyEquiv) of bigraded modules is an equivalence relation [detected by Poincaré series](https://taucetiproject.org/docs/TauCeti/Algebra/Bigraded/StableEquiv.html#TauCeti.InternalGrading.isStablyEquiv_iff_poincareSeries).
- The [commutation isomorphism of `GH⁻`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Commutation/Invariance.html#TauCeti.GridDiagram.unblockedHomologyCommutationEquiv) is a specified map, as Convention 3 requires. A move followed by its reverse [induces the identity](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Commutation/Invariance.html#TauCeti.GridDiagram.unblockedHomologyCommutationMap_reverse_unblockedHomologyCommutationMap), and the same holds on `GH̃`.
- The [genus-corrected integral lattice complex](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Signed/Genus/Basic.html#TauCeti.PlumbingGraph.genusLatticeDifferential) over `R[U]` [squares to zero](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Signed/Genus/Basic.html#TauCeti.PlumbingGraph.genusLatticeDifferential_comp_self). It sits beside [Némethi's lattice cohomology](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Cohomology/Basic.html#TauCeti.PlumbingGraph.genusLatticeCohomology) with genus decorations.

### Roadmap coverage

- **Layer 1** is partial.
  - Done: §1.1 has shifts, `W`, cancellation and stable equivalence. §1.3 holds through the [structure theorem for modules graded by an abelian group](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/CyclicDecomposition/Group.html#TauCeti.InternalGrading.exists_isInternal_span_singleton_of_not_isOfFinAddOrder). §1.4 is done.
  - Partial: §1.2 lacks the bigraded form on Mathlib's cone, with its connecting map identified.
- **Layer 2** is partial. It has only Gauss codes of knot grids.
- **Layer 3** is partial.
  - Done: §§3.2, 3.3 and 3.7.
  - §3.5 is done except the composition laws along move sequences.
  - Partial:
    - §3.4 lacks `Δ_K`.
    - In §3.6, `GĤ` of links has only [series invariance for odd `ℓ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/Invariance.html#TauCeti.OddComponentGridDiagram.collapsedBigradedPartiallyBlockedHomologyPoincareSeries_eq_of_movesTo).
    - §3.8 has the [mirror](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Move/Symmetry.html#TauCeti.GridLink.mirror) and reverse of grid links, and [mirror duality of the `GĤ` series](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/Mirror.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyPoincareSeries_mirror). It has no module isomorphisms, no `τ(m(K)) = −τ(K)` and no genus bound.
    - In §3.12, sign assignments are not shown to exist.
    - §3.13 has filtered invariance only for cyclic permutations.
  - Not started: §§3.9–3.11.
- **Layer 4** is partial.
  - Done: §4.6 has Némethi's identity and the maximal-square formula. §4.4 has its complex, `∂² = 0` and the orientation isomorphisms.
  - §4.1 lacks edge blow-ups of non-bipartite graphs.
  - §4.2 has the cochain complex and `H⁰`, but no blow-up invariance was found.
  - §4.3 has `d² = 0`, the completed variant and the absolute grading.
  - In §4.5, the native and completed comparisons are done. The Némethi–`[K, E]` comparison was not found.
  - §4.7 has only the definiteness criterion for Seifert plumbings.
- **Layer 5** is partial. It has nice diagrams, both admissibilities, the stable hat class and coherent signs. It has no unconditional `∂² = 0` on nice diagrams and no invariance under nice moves.

## The frontier

- **`GĤ` of links as a module.** For odd `ℓ` there are the move-invariant Poincaré series and the classification of bigraded spaces by their series. Together they look one step from an isomorphism. Even `ℓ` remains.
- **Composition laws and `GĤ` naturality.** The round-trip law holds for commutations on `GH⁻` and `GH̃`. It is still needed on `GĤ`, for stabilizations, and along sequences of moves.
- **Mirror theorems (§3.8).** Grid links have mirrors, and the `GĤ` series is mirror-dual. Still missing are the module symmetries and `τ(m(K)) = −τ(K)`. The genus bound and the identification with mirrors in `S³` need Layer 2.
- **The hat complex.** Prove `∂² = 0` for nice diagrams, and hat-homology isomorphisms under nice isotopies and handle slides.
- **Lattice blow-ups.** Edge blow-ups of graphs with odd cycles (§4.1) remain open. So does invariance of Némethi's cohomology under `(−1)`-blow-ups (§4.2).
