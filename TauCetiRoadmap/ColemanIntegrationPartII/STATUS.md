<!--tauceti-status:v1 {"roadmap":"ColemanIntegrationPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chain and quotient bridge to the pinned simple-graph FirstCohomology; per-component Laplacian rank; common refinement of subdivisions","state":"partial"},{"id":"Layer 2","remaining":"analytic residue and finite-map adapters (2.0), analytic coefficient extension (2.1a), orientation reversal and trace laws for the index","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e38ff6d81afe734fc603e77260ae8eaf243dc2915696e15182eb9dcfbe47e263","roadmap":"ColemanIntegrationPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ColemanIntegrationPartII

This file documents the status of the ColemanIntegrationPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The main theorems of Layer 1's finite-graph theory are proved: the harmonic–exact decomposition on metric multigraphs and its invariance under subdivision. Its bridge to simple-graph cohomology is not visible yet. Layer 2 is partly done: its formal (Laurent-series) part is in, its analytic part is not. Layers 3 to 7 have not begun, so the natural integral, the Albanese existence theorem, harmonic realization and the point-sum formula are all still ahead.

### Named results

- **The harmonic–exact decomposition** — on a finite multigraph, loops and parallel edges allowed, with positive rational lengths and coefficients in a characteristic-zero field, every edge cochain is uniquely a harmonic cochain plus an exact one ([`Graph.harmonic_exact_decomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/HarmonicCochain.html#Graph.harmonic_exact_decomposition)). This is the graph theorem the roadmap's curve theory rests on.
- **Orthogonality of harmonic and exact cochains** — the harmonic cochains are exactly the orthogonal complement of the exact ones for the length-weighted edge pairing ([`Graph.orthogonal_exactCochains`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/HarmonicCochain.html#Graph.orthogonal_exactCochains)), and the pairing is nondegenerate on them ([`Graph.nondegenerate_restrict_harmonicCochains`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/HarmonicCochain.html#Graph.nondegenerate_restrict_harmonicCochains)).
- **Subdivision invariance with a fixed metric** — cutting edges into pieces of positive length and spreading each jump in proportion to length identifies the harmonic cochains of the two graphs ([`Graph.subdivideHarmonicEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subdivision.html#Graph.subdivideHarmonicEquiv)) and their cochains modulo exact ones ([`Graph.subdivideCohomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subdivision.html#Graph.subdivideCohomologyEquiv)).
- **Uniqueness of the local index** — the only alternating bilinear form on formal germs f + aL satisfying B(f, G) = Res(f dG) is the local index ([`TauCeti.eq_logLaurentIndex_of_isAlt`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.eq_logLaurentIndex_of_isAlt)).
- **Transport of the local index** — pulling both germs back along a formal substitution of order n multiplies the index by n, so formal coordinate changes preserve it ([`TauCeti.logLaurentIndex_logLaurentSubst`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.logLaurentIndex_logLaurentSubst)).

### Notable definitions and infrastructure

- **The harmonic projection** ([`Graph.harmonicProjectionOnto`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Harmonic.html#Graph.harmonicProjectionOnto)) is the linear map whose kernel is the exact cochains. It commutes with reorienting edges, extending coefficients and subdivision, which is the form in which Layer 3 will consume the jump cochains of a semistable model.
- **The alternating local index** ([`TauCeti.logLaurentIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.logLaurentIndex)) gives B(f + aL, g + bL) on formal germs. It satisfies the Laurent-first and Laurent-second residue rules and commutes with coefficient extension, ready to feed the end-sums of Layer 3 and the triple index of Layer 5.
- **The normalized logarithmic primitive** ([`TauCeti.logLaurentPrimitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.logLaurentPrimitive)) gives every formal Laurent differential a primitive with one logarithmic term whose coefficient is the residue. The differential has the constants as its kernel and satisfies a chain rule under substitution.

### Roadmap coverage

Layer 1 is partial: its headline decomposition, orthogonality and subdivision theorems are proved, but the supplied record does not show the bridge material. That includes the k-linear chain comparison and quotient identification with the pinned simple-graph first cohomology (§§1.1–1.2), the per-component Laplacian rank statement, and the common-refinement and attached-tree clauses of §1.3. The record for this window was truncated, so some of these may already be present. The unit-length link between divergence and `SimpleGraph.lapMatrix` is proved. Layer 2 is partial: the formal halves of §§2.1–2.3 are proved, namely the logarithmic germ calculus, the local index with uniqueness and both residue rules, substitution transport and coefficient extension. Still missing are the analytic residue and finite-map adapters of §2.0, the analytic coefficient extension of §2.1a, and the orientation-reversal and coefficient-trace laws of §2.3. Layers 3–7 are untouched.

## The frontier

- **The Layer 1 cohomology bridge** — identify the multigraph cochains, with sign, with the pinned simple-graph cochains, and identify harmonic representatives with `SimpleGraph.FirstCohomology` classes through the induced quotient equivalence. All the multigraph-side ingredients are now in place.
- **Analytic double index (§§2.0, 2.1a)** — carry the logarithmic germ calculus and the index from formal Laurent series to analytic annuli over complete ultrametric fields, with residue transport under finite maps. This needs the ColemanIntegration L0 analytic logarithm ring and RigidAnalyticGeometry annuli.
- **Remaining index laws (§2.3)** — orientation reversal B₋ₑ = −Bₑ and compatibility with finite separable coefficient trace, which are small additions on top of the formal index.
- **Coleman domains of a nodal model (§3.0a)** — the entry point of Layer 3, gated on StableReduction (Layers 0–1, 4–5, 7, 9) and ColemanIntegration's good-reduction wide opens.
- **Albanese existence (§4.0b)** — `NaturalIntegration.properAlbanese_exists`, a headline of `Suggested.lean`, gated on JacobianChallenge Layers D–F, an SNC compactification from ResolutionOfSingularitiesCharacteristicZero, and §4.0a.
