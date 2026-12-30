<!--tauceti-status:v1 {"roadmap":"CombinatorialHeegaardFloer","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bigraded form of §1.2 on Mathlib's homotopyCofiber, with the connecting map of its long exact sequence identified","state":"partial"},{"id":"Layer 2","remaining":"the link in S³ presented by a grid, its move invariance, Cromwell's theorem, grid determinant = Alexander polynomial","state":"partial"},{"id":"Layer 3","remaining":"GĤ of links as a module under grid moves (series known for odd ℓ), composition laws, mirror and genus bound, §§3.9–3.11, sign assignments, filtered invariance","state":"partial"},{"id":"Layer 4","remaining":"edge blow-ups of non-bipartite graphs, blow-up invariance of Némethi's T⁺ cohomology, the integral L.3 model and remaining comparisons","state":"partial"},{"id":"Layer 5","remaining":"∂² = 0 for nice diagrams, hat-homology invariance under nice isotopies and handle slides, HF̂_st(Y), integer coefficients","state":"partial"}],"readme_sha":"04e4e033ebdf241c4efc2eae40f7f4e674b26a15bf185d850a5550c752d33f64","roadmap":"CombinatorialHeegaardFloer","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: CombinatorialHeegaardFloer

This file documents the status of the CombinatorialHeegaardFloer roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In characteristic two, the core of grid homology is done. It is invariant under grid moves with its gradings, for knots and, in its unblocked form, for links. The Milnor conjecture holds for grid knots, and the stabilization formula `GH̃ ≅ GĤ ⊗ W^⊗(n−ℓ)` is an isomorphism. Lattice homology is invariant under vertex blow-ups and under edge blow-ups of bipartite graphs. Every layer is still partial. Knots in `S³`, `GĤ` of links as a module, mirror symmetry and `HF̂_st` are all open.

### Named results

- **The Milnor conjecture for grid knots** — for coprime `P` and `Q`, the knot of the standard `(P, Q)` torus grid [has unknotting number `(P−1)(Q−1)/2`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/TorusLink/Milnor.html#TauCeti.GridLink.unknottingNumber_toGridLink_torusLink). The lower bound comes from [`|τ| ≤ u`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/Tau.html#TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber).
- **Bigraded invariance of grid homology of knots** — knot grids related by grid moves have [isomorphic `GH⁻` as Maslov–Alexander bigraded `K[U]`-modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Bigraded/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedUnblockedHomologyIsomorphic_of_movesTo) and [isomorphic bigraded `GĤ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/SimplyBlocked/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyIsomorphic_of_movesTo). This is Ozsváth–Stipsicz–Szabó's Theorem 5.3.1.
- **Graded invariance of `GH⁻` of links** — diagrams related by grid moves have unblocked homologies [isomorphic over the component polynomial rings](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/ComponentAction/Bigraded.html#TauCeti.GridDiagram.collapsedBigradedUnblockedHomologyIsomorphic_of_movesTo). The isomorphism preserves the Maslov and collapsed Alexander gradings, as in Theorem 11.1.2.
- **The stabilization formula** — for a grid of size `n` presenting an `ℓ`-component link, [`GH̃` is `GĤ ⊗ W^⊗(n−ℓ)`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/FullyBlocked.html#TauCeti.GridDiagram.exists_linearEquiv_fullyBlockedHomology_tensorProduct) as bigraded vector spaces (Propositions 4.6.15 and 8.2.8).
- **Blow-up invariance of lattice homology** — for every odd value on the exceptional class, lattice homology is unchanged in every cubical degree by [blowing up a vertex](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/BlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpVertex) and by [blowing up an edge of a bipartite graph](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/EdgeBlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpEdge).

### Notable definitions and infrastructure

- [Stable equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Bigraded/StableEquiv.html#TauCeti.InternalGrading.IsStablyEquiv) of bigraded modules is an equivalence relation [detected by Poincaré series](https://taucetiproject.org/docs/TauCeti/Algebra/Bigraded/StableEquiv.html#TauCeti.InternalGrading.isStablyEquiv_iff_poincareSeries). This is the setting in which the stable class of `GH̃` is an invariant.
- [τ of a grid knot](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Move/Tau.html#TauCeti.GridLink.IsKnot.tau) and the [unknotting number](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/UnknottingNumber.html#TauCeti.GridLink.unknottingNumber) are defined on grid diagrams modulo grid moves. This let the Milnor conjecture be stated without knots in `S³`.
- [Coherent sign systems](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/CoherentSigns.html#TauCeti.HeegaardRegionSystem.CoherentSigns) on Heegaard diagrams are unique up to gauge once their characters are fixed. They now [extend through the basepoints](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/CoherentSigns/Unpointed.html#TauCeti.HeegaardRegionSystem.CoherentSigns.extendFamily). This prepares integer coefficients for the hat complex.

### Roadmap coverage

- **Layer 1** is partial.
  - Done: §1.1 has shifts, tensor gradings, `W`, cancellation and stable equivalence. §1.3 holds through the [structure theorem for modules graded by an abelian group](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/CyclicDecomposition/Group.html#TauCeti.InternalGrading.exists_isInternal_span_singleton_of_not_isOfFinAddOrder), which comes with its multiplicities. §1.4 is done.
  - Partial: §1.2 has graded cones of square-zero maps, their exact triangle in characteristic two, and [the cone criterion for a bijection on homology](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SquareZero.html#LinearMap.ker_le_range_mappingCone_iff). Its bigraded form on Mathlib's cone was not found.
- **Layer 2** is partial. It has only Gauss codes of knot grids.
- **Layer 3** is partial.
  - Done: §§3.2, 3.3 and 3.7, and §3.5 except the composition laws.
  - Partial: §3.4 lacks `Δ_K`. In §3.6, `GĤ` of links has only [series invariance for odd `ℓ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/Invariance.html#TauCeti.OddComponentGridDiagram.collapsedBigradedPartiallyBlockedHomologyPoincareSeries_eq_of_movesTo). §3.8 has symmetries of the series but not the mirror. In §3.12, sign assignments are not shown to exist. §3.13 has filtered invariance only for cyclic permutations.
  - Not started: §§3.9–3.11.
- **Layer 4** is partial.
  - It has §4.1 except edge blow-ups of non-bipartite graphs, and it has §4.6.
  - §4.2 has a cohomology, but no blow-up invariance was found.
  - L.3 is missing.
- **Layer 5** is partial. It has nice diagrams, both admissibilities, the stable hat class and coherent signs. It has no unconditional `∂² = 0` on nice diagrams and no invariance under nice moves.

## The frontier

- **`GĤ` of links as a module.** For odd `ℓ` the move-invariant Poincaré series, together with the new classification of bigraded spaces by their series, looks one step from a bigraded isomorphism over a field. Even `ℓ` remains, and so do the composition laws of the move isomorphisms.
- **The hat complex.** Prove `∂² = 0` for nice diagrams, and hat-homology isomorphisms under nice isotopies and handle slides. `HF̂_st(Y)` follows from these, and with the coherent signs so do integer coefficients.
- **Edge blow-ups of non-bipartite graphs (§4.1).** Bipartite graphs, including all trees, are done. Graphs with odd cycles remain.
- **Némethi's cohomology (§4.2).** Prove that `H^*` is invariant under `(−1)`-blow-ups.
- **Mirror symmetry and Cromwell's theorem.** `GĤ` of the mirror and `τ(m(K)) = −τ(K)` were not found. The genus bound needs the link in `S³` from Layer 2.
