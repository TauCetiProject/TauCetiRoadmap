<!--tauceti-status:v1 {"roadmap":"ColemanIntegrationPartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"analytic residue and finite-map adapters (2.0), analytic coefficient extension (2.1a), orientation reversal and trace laws for the index","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"fa2f8401879ad23daab34f23172b27ef253f6e4adffaffb45350f21debe9f967","roadmap":"ColemanIntegrationPartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ColemanIntegrationPartII

This file documents the status of the ColemanIntegrationPartII roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's finite-graph theory is done. That covers the harmonic–exact decomposition, the Laplacian rank on each component, the bridge to simple-graph first cohomology with its relabelling and coefficient naturality, and subdivision invariance up to common refinement. Layer 2 is done on the formal (Laurent-series) side, but its analytic side has not begun. Layers 3 to 7 have not begun.

### Named results

- **The harmonic–exact decomposition** — on a finite multigraph, loops and parallel edges allowed, with positive rational lengths and coefficients in a characteristic-zero field, every edge cochain is uniquely a harmonic cochain plus an exact one ([`Graph.harmonic_exact_decomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/HarmonicCochain.html#Graph.harmonic_exact_decomposition)).
- **Harmonic representatives of first cohomology** — sending a harmonic edge cochain to the class of its dart cochain is a linear isomorphism onto the first cohomology of the simple graph ([`Graph.Orientation.harmonicCochainsEquivFirstCohomology`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/FirstCohomology.html#Graph.Orientation.harmonicCochainsEquivFirstCohomology)). It is natural under relabelling along graph isomorphisms ([`Graph.Orientation.harmonicCochainsEquivFirstCohomology_symm_firstCohomologyRelabel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/FirstCohomology.html#Graph.Orientation.harmonicCochainsEquivFirstCohomology_symm_firstCohomologyRelabel)).
- **Rank of the weighted Laplacian** — on a connected component with r vertices, the positive-rational-length Laplacian has rank r − 1 over every characteristic-zero field ([`Graph.IsConnectedComponentOf.finrank_range_edgeLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Laplacian.html#Graph.IsConnectedComponentOf.finrank_range_edgeLaplacian)).
- **Subdivision invariance with a fixed metric** — cutting edges into pieces of positive length, with each jump spread in proportion to length, identifies the harmonic cochains of the two graphs ([`Graph.subdivideHarmonicEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subdivision/Basic.html#Graph.subdivideHarmonicEquiv)). Two successive subdivisions agree with their common refinement ([`Graph.subdivideExtend_subdivideExtend`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subdivision/Refinement.html#Graph.subdivideExtend_subdivideExtend)).
- **Uniqueness and transport of the local index** — the only alternating bilinear form on formal germs f + aL satisfying B(f, G) = Res(f dG) is the local index ([`TauCeti.eq_logLaurentIndex_of_isAlt`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.eq_logLaurentIndex_of_isAlt)), and a substitution of order n multiplies it by n ([`TauCeti.logLaurentIndex_logLaurentSubst`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.logLaurentIndex_logLaurentSubst)).

### Notable definitions and infrastructure

- **The harmonic projection** ([`Graph.harmonicProjectionOnto`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Harmonic.html#Graph.harmonicProjectionOnto)) is the linear map whose kernel is the exact cochains. It commutes with reorienting, relabelling, coefficient extension and subdivision. This is the form in which Layer 3 will consume the jump cochains of a semistable model.
- **The weighted Laplacian** ([`Graph.edgeLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Laplacian.html#Graph.edgeLaplacian)) is the multigraph operator f ↦ div_ℓ(d f). It is symmetric, its pairing with a potential is the energy of the differentials, and its kernel consists of the potentials constant on components.
- **The alternating local index** ([`TauCeti.logLaurentIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.logLaurentIndex)) gives B(f + aL, g + bL) on formal germs. It satisfies both residue rules and commutes with coefficient extension, ready for the end-sums of Layer 3 and the triple index of Layer 5.

### Roadmap coverage

Layer 1 is done. All of §§1.1–1.3 is in the tree: the chain comparison and quotient bridge to the pinned first cohomology, compatibility with coefficient maps and relabelling, the per-component rank, and the attached-tree and common-refinement clauses of subdivision. The §1.3 clause on jump–residue sums appears only as the statement that restriction undoes extension. Layer 2 is partial. The formal halves of §§2.1–2.3 are proved: the logarithmic germ calculus, the local index with uniqueness and both residue rules, substitution transport and coefficient extension. No declarations were found for the analytic residue and finite-map adapters of §2.0, the analytic coefficient extension of §2.1a, or the orientation-reversal and coefficient-trace laws of §2.3. Layers 3–7 are untouched.

## The frontier

- **Remaining index laws (§2.3)** — orientation reversal B₋ₑ = −Bₑ and compatibility with finite separable coefficient trace. These are small additions on top of the formal index.
- **Analytic double index (§§2.0, 2.1a)** — carry the logarithmic germ calculus and the index from formal Laurent series to analytic annuli over complete ultrametric fields, with residue transport under finite maps. This needs the analytic logarithm ring of ColemanIntegration and the annuli of RigidAnalyticGeometry.
- **Coleman domains of a nodal model (§3.0a)** — the entry point of Layer 3, waiting on StableReduction and on ColemanIntegration's good-reduction wide opens. The graph side it needs from Layer 1 is now complete.
- **Albanese existence (§4.0b)** — the proper Albanese existence theorem of `Suggested.lean`. The Albanese universal property is defined in the tree ([`TauCeti.AlgebraicGeometry.AbelianVariety.IsAlbanese`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Albanese.html#TauCeti.AlgebraicGeometry.AbelianVariety.IsAlbanese)), but no general existence theorem was found.
