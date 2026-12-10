<!--tauceti-status:v1 {"roadmap":"CombinatorialHeegaardFloer","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bigraded structure theorem and bigraded cones, in the API the grid complexes use","state":"partial"},{"id":"Layer 2","remaining":"the link in S3 presented by a grid, its invariance under grid moves, Cromwell's theorem, the grid determinant as Alexander polynomial","state":"partial"},{"id":"Layer 3","remaining":"graded invariance of GH-minus and G-hat for links, mirror symmetry and genus bound, 3.9-3.11, existence of sign assignments, filtered invariance","state":"partial"},{"id":"Layer 4","remaining":"lattice homology as the sum of sublevel homologies, blow-up invariance, the four models and their comparisons, the correction-term identity","state":"partial"},{"id":"Layer 5","remaining":"d squared = 0 for the hat differential, the rest of the nice-move calculus, HF-hat_st and its invariance, integer coefficients","state":"partial"}],"readme_sha":"95b2a527bac1e6d00d72c0b706784e6fdaba1e08772f40fa9af24defa1bf7cba","roadmap":"CombinatorialHeegaardFloer","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: CombinatorialHeegaardFloer

This file documents the status of the CombinatorialHeegaardFloer roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For knots in characteristic two, the core of Layer 3 is done. Grid homology in all three flavours is invariant under grid moves with both gradings, and the Milnor conjecture is proved for grid knots. Links now have a bigraded chain complex, but no graded invariance theorem yet. Every layer is partial. The symmetries, genus bound, filtered and integral theories, and the connection with knots in `S³` remain open. Layers 2, 4 and 5 are at an early stage.

### Named results

- **The Milnor conjecture for grid knots.** For coprime `P` and `Q`, the knot of the standard `(P, Q)` torus grid [has unknotting number `(P−1)(Q−1)/2`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/TorusLink/Milnor.html#TauCeti.GridLink.unknottingNumber_toGridLink_torusLink). The lower bound is [`|τ| ≤ u`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/Tau.html#TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber) over any field of characteristic two, with `u` measured among grid links.
- **Bigraded invariance of `GH⁻`.** Knot grids related by grid moves have [isomorphic `GH⁻` as Maslov–Alexander bigraded `K[U]`-modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Bigraded/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedUnblockedHomologyIsomorphic_of_movesTo). This is the knot form of Ozsváth–Stipsicz–Szabó's Theorem 5.3.1.
- **Bigraded invariance of `GĤ`.** Knot grids related by grid moves have [isomorphic `GĤ` as bigraded modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/SimplyBlocked/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyIsomorphic_of_movesTo), for any choice of the blocked columns.
- **The stabilization formula for `GH̃`.** On a knot grid of size `n`, [`GH̃` has the bigraded Poincaré series of `GĤ ⊗ W^(n−1)`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/FullyBlocked.html#TauCeti.GridDiagram.IsKnot.bigradedFullyBlockedHomologyPoincareSeries_eq_mul_W_pow). For grid links with an odd number of components, its [stable class](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/FullyBlocked/Invariance.html#TauCeti.GridLink.stableFullyBlockedHomologySeries) is an invariant.
- **The Euler characteristic of grid homology.** The graded Euler characteristic of fully blocked homology [is the normalized grid determinant](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/EulerCharacteristic.html#TauCeti.OddComponentGridDiagram.gradedHomologyEulerChar_eq_smul_T_mul_det_weightMatrix).

### Notable definitions and infrastructure

- [τ of a grid knot](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Move/Tau.html#TauCeti.GridLink.IsKnot.tau) and the [unknotting number](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/UnknottingNumber.html#TauCeti.GridLink.unknottingNumber) are defined on grid diagrams modulo grid moves, so the Milnor conjecture can be stated before knots in `S³` exist.
- The [collapsed Alexander grading](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Grading/Collapsed.html#TauCeti.GridDiagram.collapsedAlexander) is integer-valued for any number of components, and the component gradings [sum to it](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Grading/Collapsed.html#TauCeti.GridDiagram.sum_componentAlexander_eq_collapsedAlexander). It makes [`GC⁻` of every link bigraded](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Grading/Unblocked/Collapsed.html#TauCeti.GridDiagram.isInternal_collapsedBigradedChainMinusPiece), the setting for graded invariance of links.
- The [splitting of the lattice complex into the cubical chains of its sublevel sets](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Filtration/Cubical.html#TauCeti.PlumbingGraph.characteristicWeightDecomposition) `S_n` over `𝔽₂`, with `U` as the inclusion `S_n ⊆ S_{n+1}`, is the setting for Némethi's blow-up argument.

### Roadmap coverage

**Layer 3** (Lane G) is partial.
- **Done:** §3.7, and §3.5 for knots. That covers bigraded `GH⁻` and `GĤ`, `GH̃ = GĤ ⊗ W^(n−1)`, and stable invariance of `GH̃`.
- **Partial:** §3.2 has the collapsed grading with its rectangle and stabilization behaviour; the full comparison maps of Theorem 8.2.5 are not established here. §3.5 lacks the composition laws and the `W^(n−ℓ)` formula for links. §3.4 has the determinant formula but not `Δ_K`. §3.6 has τ and the ungraded link form. §3.8 has reflection, rotation and the conjugation symmetry of `GĤ`, the last only for Poincaré series. §3.12 has a signed differential, but sign assignments are not shown to exist. In §3.13, filtered invariance is known for cyclic permutations only.
- **Not started:** §§3.9–3.11.

**Layer 1** (Lane ALG) is partial: the singly graded structure theorem and filtered homotopy equivalences are in, the bigraded structure theorem and the cones of §1.2 are not. **Layer 2** (Lane K) has only Gauss codes of knot grids. **Layer 4** (Lane L) has lattice homology over `𝔽₂[U]` and `R[U]` and the chain-level sublevel decomposition, but no blow-up invariance or model comparisons. **Layer 5** (Lane H) has nice diagrams, the hat differential and part of the nice-move calculus. All three are partial.

## The frontier

- **Graded invariance for links.** `GH⁻` with [one variable per component](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/ComponentAction/Invariance.html#TauCeti.GridDiagram.unblockedHomologyComponentIsomorphic_of_movesTo) is invariant without gradings, and the collapsed bigrading exists on chains. What remains is to carry the grading to homology and through the move isomorphisms (Proposition 8.2.9 and Theorem 11.1.2), to prove invariance of `GĤ` of links, and to prove the `W^(n−ℓ)` formula.
- **Blow-up invariance of lattice homology (§4.1).** Next comes the isomorphism of lattice homology with `⊕ₙ H_q(S_n; 𝔽₂)`, then homotopy equivalences of sublevel sets under a vertex blow-up, and the edge case, which the source leaves to the reader.
- **Mirror symmetry and the genus bound (§3.8).** Still to do: `GĤ` of the mirror, `τ(m(K)) = −τ(K)`, the conjugation symmetry as a module isomorphism, and the genus bound. The genus bound needs the link in `S³` from Layer 2.
- **Cromwell's theorem.** Until it is proved, `u` and τ are invariants of grid links, not of knots in `S³`.
- **The hat complex.** Defining `HF̂_st` needs `∂² = 0` for the hat differential and the rest of Theorem 3.8, including opposite-orientation handle slides and type-`g` stabilization.
