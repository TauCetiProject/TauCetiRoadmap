<!--tauceti-status:v1 {"roadmap":"CombinatorialHeegaardFloer","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bigraded structure theorem and bigraded cones, in the API the grid complexes use","state":"partial"},{"id":"Layer 2","remaining":"the link in S3 presented by a grid, its invariance under grid moves, Cromwell's theorem, the grid determinant as Alexander polynomial","state":"partial"},{"id":"Layer 3","remaining":"graded link form and G-hat of links, mirror symmetry and genus bound, 3.9-3.11, existence of sign assignments, filtered invariance","state":"partial"},{"id":"Layer 4","remaining":"blow-up invariance of lattice homology, the four models and their comparisons, the correction-term identity","state":"partial"},{"id":"Layer 5","remaining":"d squared = 0 for the hat differential, the rest of the nice-move calculus, HF-hat_st and its invariance, integer coefficients","state":"partial"}],"readme_sha":"405dcab49b750d21256f36c4cbf8b8bd602000ed00bab2dcf317afae6e56bd2a","roadmap":"CombinatorialHeegaardFloer","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: CombinatorialHeegaardFloer

This file documents the status of the CombinatorialHeegaardFloer roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For knots in characteristic two, the core of Layer 3 is done. Grid homology in all three flavours is invariant under grid moves with both gradings, and the Milnor conjecture is proved for grid knots. Every layer is still partial. The link theory with gradings, the symmetries and genus bound, the filtered and integral theories, and the connection with knots in `S³` remain open. Layers 2, 4 and 5 are at an early stage.

### Named results

- **The Milnor conjecture for grid knots.** For coprime `P` and `Q`, the knot of the standard `(P, Q)` torus grid [has unknotting number `(P−1)(Q−1)/2`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/TorusLink/Milnor.html#TauCeti.GridLink.unknottingNumber_toGridLink_torusLink). The lower bound is [`|τ| ≤ u`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/Tau.html#TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber) over any field of characteristic two. Here `u` is measured in the crossing-change graph of grid links.
- **Bigraded invariance of `GH⁻`.** Knot grids related by grid moves have [isomorphic `GH⁻` as Maslov–Alexander bigraded `K[U]`-modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Bigraded/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedUnblockedHomologyIsomorphic_of_movesTo). This is the knot form of Ozsváth–Stipsicz–Szabó's Theorem 5.3.1.
- **Bigraded invariance of `GĤ`.** Knot grids related by grid moves have [isomorphic `GĤ` as bigraded modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/SimplyBlocked/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyIsomorphic_of_movesTo), for any choice of the blocked columns.
- **The stabilization formula for `GH̃`.** On a knot grid of size `n`, [`GH̃` has the bigraded Poincaré series of `GĤ ⊗ W^(n−1)`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Series/FullyBlocked.html#TauCeti.GridDiagram.IsKnot.bigradedFullyBlockedHomologyPoincareSeries_eq_mul_W_pow). For grid links with an odd number of components, its [stable class](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/FullyBlocked/Invariance.html#TauCeti.GridLink.stableFullyBlockedHomologySeries) is an invariant.
- **The Euler characteristic of grid homology.** The graded Euler characteristic of fully blocked homology [is the normalized grid determinant](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/EulerCharacteristic.html#TauCeti.OddComponentGridDiagram.gradedHomologyEulerChar_eq_smul_T_mul_det_weightMatrix).

### Notable definitions and infrastructure

- [τ of a grid knot](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Move/Tau.html#TauCeti.GridLink.IsKnot.tau) and the [unknotting number](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/UnknottingNumber.html#TauCeti.GridLink.unknottingNumber) are both defined on the quotient of grid diagrams by grid moves. That is why the Milnor conjecture can be stated before knots in `S³` exist.
- The [action with one polynomial variable per link component](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/ComponentAction/Basic.html#TauCeti.GridDiagram.unblockedHomologyComponentModule) makes `GH⁻` of a link into the link form of §3.6. It is [invariant under grid moves](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/ComponentAction/Invariance.html#TauCeti.GridDiagram.unblockedHomologyComponentIsomorphic_of_movesTo) up to a relabelling of the components, though not yet with gradings.
- [Handle slides](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/HandleSlide.html#TauCeti.HeegaardRegionSystem.handleSlide) of combinatorial Heegaard diagrams are defined. Together with finger moves and basepoint stabilization, they give Lane H the first nice moves needed to define `HF̂_st`.

### Roadmap coverage

**Layer 3** (Lane G) is partial.
- **Done:** §3.7, and §3.5 for knots. That covers bigraded `GH⁻` and `GĤ`, `GH̃ = GĤ ⊗ W^(n−1)`, and stable invariance of `GH̃`.
- **Still missing from §3.5:** the composition laws of the move isomorphisms, and the `W^(n−ℓ)` formula for links with several components.
- **Partial:** §3.4 has the determinant formula but not `Δ_K`. §3.6 has τ and the ungraded link form. §3.8 has reflection, rotation and the conjugation symmetry of `GĤ`, the last only for Poincaré series. §3.12 has a signed differential, but sign assignments are not yet shown to exist. In §3.13, filtered invariance is known for cyclic permutations only.
- **Not started:** §§3.9–3.11.

**Layer 1** (Lane ALG) is partial. It has the singly graded structure theorem, filtered chain homotopy equivalences, and homology lemmas for cones and quotients. The bigraded structure theorem and the bigraded cones of §1.2 are absent.

**Layer 2** (Lane K) has only Gauss codes of knot grids. **Layer 4** (Lane L) has lattice homology over `𝔽₂[U]` and `R[U]`, but no blow-up invariance or model comparisons. **Layer 5** (Lane H) has nice diagrams, the hat differential and part of the nice-move calculus. All three are partial.

## The frontier

- **Gradings and `GĤ` for links.** The component-wise invariance of `GH⁻` needs its Maslov and Alexander gradings. `GĤ` of a multi-component link needs its own invariance theorem, and the stabilization formula needs its `W^(n−ℓ)` form.
- **Mirror symmetry and the genus bound (§3.8).** Still to do: `GĤ` of the mirror, `τ(m(K)) = −τ(K)`, the conjugation symmetry as a module isomorphism, and `g(K) ≥ max{A : GĤ(K, A) ≠ 0}`. The genus bound needs the link in `S³` from Layer 2.
- **Cromwell's theorem.** The diagram a grid presents must change by Reidemeister moves under grid moves, and Cromwell's theorem must be proved. Until then, `u` and τ are invariants of grid links and not of knots in `S³`.
- **Filtered invariance (§3.13).** [Filtered homotopy equivalences](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SquareZero/Filtered.html#LinearMap.FilteredHomotopyEquiv) are needed for commutations and stabilizations, as the unfiltered theory now has them.
- **The hat complex.** Layer 5 needs `∂² = 0` for the hat differential and the rest of Theorem 3.8. Nice handle slides are known only in the same-orientation case, and type-`g` stabilization is missing. Only then can `HF̂_st` be defined.
