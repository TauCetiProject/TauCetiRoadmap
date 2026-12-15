<!--tauceti-status:v1 {"roadmap":"CombinatorialHeegaardFloer","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bigraded mapping cones (§1.2) and the module-level shift and tensor API of §1.1","state":"partial"},{"id":"Layer 2","remaining":"the link in S³ presented by a grid, its move invariance, Cromwell's theorem, grid determinant = Alexander polynomial, multivariable Δ_L","state":"partial"},{"id":"Layer 3","remaining":"grid-move invariance of GĤ and graded GH⁻ for links, W^(n−ℓ), mirror symmetry and genus bound, §§3.9–3.11, sign assignments, filtered invariance","state":"partial"},{"id":"Layer 4","remaining":"edge blow-up invariance, Némethi's T⁺ cohomological model, the integral L.3 model and remaining comparisons","state":"partial"},{"id":"Layer 5","remaining":"∂² = 0 for nice diagrams, hat-homology invariance under nice isotopies and handle slides, HF̂_st(Y), integer coefficients","state":"partial"}],"readme_sha":"94065854f07b377c4c3995c19caa00f2c2a34ec89bc7a3d0f54749d6a83db67f","roadmap":"CombinatorialHeegaardFloer","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: CombinatorialHeegaardFloer

This file documents the status of the CombinatorialHeegaardFloer roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For knots in characteristic two, the core of Layer 3 is done. Grid homology is invariant under grid moves with both gradings, and the Milnor conjecture is proved for grid knots. Lattice homology is invariant under blowing up a vertex, and its correction-term identity is proved. Every layer is partial: graded invariance for links, knots in `S³`, edge blow-ups and `HF̂_st` remain open.

### Named results

- **The Milnor conjecture for grid knots** — for coprime `P` and `Q`, the knot of the standard `(P, Q)` torus grid [has unknotting number `(P−1)(Q−1)/2`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/TorusLink/Milnor.html#TauCeti.GridLink.unknottingNumber_toGridLink_torusLink), with the lower bound coming from [`|τ| ≤ u`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/Tau.html#TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber).
- **Bigraded invariance of grid homology of knots** — knot grids related by grid moves have [isomorphic `GH⁻` as Maslov–Alexander bigraded `K[U]`-modules](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/Bigraded/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedUnblockedHomologyIsomorphic_of_movesTo) and [isomorphic bigraded `GĤ`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/SimplyBlocked/Invariance.html#TauCeti.GridDiagram.IsKnot.bigradedSimplyBlockedHomologyIsomorphic_of_movesTo). (Ozsváth–Stipsicz–Szabó, Theorem 5.3.1).
- **`GĤ` of a link is well defined** — any two choices of one blocked column on each component give homologies that are [isomorphic with both collapsed gradings preserved](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/PartiallyBlocked/Collapsed.html#TauCeti.GridDiagram.exists_isHomogeneous_linearEquiv_partiallyBlockedHomology_of_bijOn), as in Proposition 8.2.9.
- **Blow-up invariance of lattice homology at a vertex** — for every odd value on the exceptional class, [blowing up a vertex of a negative-definite plumbing leaves lattice homology unchanged](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/BlowUp/Invariance.html#TauCeti.PlumbingGraph.nonempty_latticeChainHomology_blowUpVertex) in every cubical degree.
- **The correction-term identity** — on a negative-definite plumbing, the maximum of `(k′² + |V|)/4` over the orbit of `k` [is `(k² + |V|)/4 − 2m_k`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Covector/Square.html#TauCeti.PlumbingGraph.IsNegativeDefinite.isGreatest_latticeCorrectionTerm).

### Notable definitions and infrastructure

- [τ of a grid knot](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Move/Tau.html#TauCeti.GridLink.IsKnot.tau) and the [unknotting number](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/CrossingChange/UnknottingNumber.html#TauCeti.GridLink.unknottingNumber) are defined on grid diagrams modulo grid moves. So the Milnor conjecture could be stated before knots in `S³` existed.
- [Lattice homology is the homology of the sublevel sets](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Filtration/SublevelHomology.html#TauCeti.PlumbingGraph.latticeChainHomologyEquiv): as an `𝔽₂[U]`-module it is `⊕ₙ H_q(S_n; 𝔽₂)`. This is the setting of Némethi's blow-up argument.
- The [stable hat invariant](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/StableInvariant.html#TauCeti.HeegaardRegionSystem.hatStableClass) of a Heegaard diagram is defined whenever its hat differential squares to zero. It is unchanged by adding basepoints and by stabilization of type `g`. [Strong admissibility](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/StrongAdmissibility.html#TauCeti.HeegaardRegionSystem.StronglyAdmissible) is now defined beside weak admissibility, which it implies.

### Roadmap coverage

**Layer 3** (Lane G) is partial.
- **Done:** §3.3, including the simply blocked complex of a link; §3.7; and §3.5 for knots, which covers bigraded `GH⁻` and `GĤ`, `GH̃ = GĤ ⊗ W^(n−1)`, and stable invariance of `GH̃` for an odd number of components.
- **Partial:** §3.2 lacks the full comparison maps of Theorem 8.2.5. §3.4 has the determinant formula but not `Δ_K`. §3.5 lacks the composition laws and the `W^(n−ℓ)` formula for links. §3.6 has τ and the ungraded link form of `GH⁻`. §3.8 has reflection, rotation, and the conjugation symmetry of `GĤ` as Poincaré series. §3.12 has a signed differential, but sign assignments are not shown to exist. §3.13 has filtered invariance only for cyclic permutations.
- **Not started:** §§3.9–3.11.

**Layer 1** is partial. It has filtered homotopy equivalences and the structure theorem for graded `k[X]`-modules, which covers the bigraded case of §1.3. Bigraded mapping cones and the module-level shift and tensor API of §1.1 are missing. **Layer 2** is partial: it has only Gauss codes of knot grids. **Layer 4** is partial. It has §4.1 at a vertex, §4.6, Zemke's spherical model compared with the native complex, genus-decorated homology over `R[U]` and the Seifert definiteness criterion. Edge-blow-up invariance and Némethi's `T⁺` cohomology are missing. **Layer 5** is partial. It has nice diagrams, weak and strong admissibility, handle slides of both orientations preserving niceness, and the stable hat class. There is no unconditional `∂² = 0` and no invariance of `HF̂_st` under nice isotopies or handle slides.

## The frontier

- **Graded invariance for links.** Carry the collapsed bigrading through the move isomorphisms to get invariance of `GĤ` and of graded `GH⁻` for links (Theorem 11.1.2). Then prove the `W^(n−ℓ)` formula, whose rank step is [in place](https://taucetiproject.org/docs/TauCeti/KnotTheory/Grid/Homology/PartiallyBlocked/Collapsed.html#TauCeti.GridDiagram.rank_collapsedBigradedPartiallyBlockedHomologyGrading_piece_insert).
- **Blow-up along an edge (§4.1).** The blown-up graph and its total-transform identifications exist; missing are homotopy equivalences of sublevel sets under the pullback `x ↦ x + (x_i + x_j)E`, which the source leaves to the reader.
- **The hat complex.** Prove `∂² = 0` for nice diagrams and hat-homology isomorphisms under nice isotopies and handle slides; then `HF̂_st(Y)` and integer coefficients.
- **Mirror symmetry and the genus bound (§3.8).** Missing: `GĤ` of the mirror, `τ(m(K)) = −τ(K)`, and conjugation as a module isomorphism. The genus bound needs the link in `S³` from Layer 2.
- **Cromwell's theorem.** Until it is proved, `u` and τ are invariants of grid links, not of knots in `S³`.
