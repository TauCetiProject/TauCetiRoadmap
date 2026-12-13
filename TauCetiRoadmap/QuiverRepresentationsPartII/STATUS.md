<!--tauceti-status:v1 {"roadmap":"QuiverRepresentationsPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"finite-window equivalence, interval type of an arbitrary pair, general reconstruction from the image","state":"partial"},{"id":"Layer 2","remaining":"restriction surjectivity, generic type as a multisegment, conormal symmetry, duality and its involutivity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"adjacent generic rank at a cut from block coordinates, adjacent dual count, the adjacent Knight-Zelevinsky formula","state":"partial"},{"id":"Layer 5","remaining":"ramified additivity for the maximal split, representation comparison, newform example","state":"partial"}],"readme_sha":"2713f83a918652f450cddd7254f9312a106b929b73046263539da757013cd2e0","roadmap":"QuiverRepresentationsPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: QuiverRepresentationsPartII

This file documents the status of the QuiverRepresentationsPartII roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The interval combinatorics are done: multisegments and the canonical split (Layer 0), Dilworth and its weighted, cut and grid-path forms, and the peeling lemmas. On the operator side there are standard pairs, images, centralizer coordinates and now generic path ranks with an open dense rank-maximal locus. There is still no interval type for arbitrary pairs, no generic type and no duality. Ramification (Layer 3) and the representation comparison have not begun.

### Named results

- **Dilworth's theorem** — every finite partial order has an antichain and a partition into the same number of nonempty chains ([`TauCeti.finite_dilworth`](https://taucetiproject.org/docs/TauCeti/Order/Dilworth/Basic.html#TauCeti.finite_dilworth)).
- **Weighted Dilworth for multisegments** — for the strict endpoint order on occurrence labels, the matching number of the split graph plus the antichain width is the number of occurrences ([`matchingNumber_add_antichainWidth`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.matchingNumber_add_antichainWidth)). On an adjacent cut, that width is the weighted inclusion-chain maximum Eₐ ([`antichainWidth_cutPart`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.antichainWidth_cutPart)).
- **Generic path ranks** — the opposite operators in a centralizer that maximise every graded path rank at once form a nonempty, polynomial-Zariski open and dense set ([`dense_rankMaximalLocus`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/GenericLocus.html#TauCeti.GradedPair.dense_rankMaximalLocus)). Its members share a single path-rank function, which no other function can match on a nonempty open set ([`eq_genericPathRank_of_isOpen`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/GenericLocus.html#TauCeti.GradedPair.eq_genericPathRank_of_isOpen)).
- **Rank and matchings on the endpoint poset** — a matrix indexed by occurrence labels and supported on strict endpoint edges has rank at most the matching number, and some such matrix attains it ([`exists_rank_eq_matchingNumber`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.exists_rank_eq_matchingNumber)). It specialises the fact that the largest rank on a support pattern is its largest matching ([`exists_le_rank_iff_exists_matching`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Matching.html#Matrix.exists_le_rank_iff_exists_matching)).

### Notable definitions and infrastructure

- **Image models of graded pairs** ([`ImageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Image.html#TauCeti.GradedPair.ImageModel)) — a coordinate pair embedded onto the actual range of the operator. Combined with path ranks, it gives reconstruction for standard pairs: grade dimensions together with the image determine the multisegment ([`eq_iff_degreeDimension_eq_and_isomorphic_imageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Reconstruction.html#TauCeti.Multisegment.eq_iff_degreeDimension_eq_and_isomorphic_imageModel)).
- **Centralizer block coordinates** ([`centralizerCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/BlockCoordinates.html#TauCeti.Multisegment.centralizerCoeffEquiv)) — the commuting lowering operators of a standard raising pair are exactly the functions on allowed ordered occurrence pairs. This is the matrix model in which the adjacent generic rank is to be read off.
- **Polynomial Zariski topology** ([`modulePolynomialTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/MvPolynomial/Zariski/Module.html#TauCeti.modulePolynomialTopology)) — an intrinsic topology on modules that is irreducible over infinite domains.

### Roadmap coverage

Layer 0 is done. Layer 3 is untouched. Layers 1, 2, 4 and 5 are partial:

- **Layer 1** has spaces, pairs, standard pairs, shifts, image models and path-rank tables. It lacks the finite-window equivalence with type-A path representations, the interval type of an arbitrary pair and general reconstruction (§1.6).
- **Layer 2** has the centralizer and its restriction to images, block coordinates (§2.2) and the topology (§2.5). Of §2.6 it has the rank-level part: generic path ranks and their open dense locus. For §2.7 it has the trace-pairing description of the commuting fibre. Still missing are restriction surjectivity (§§2.3–2.4), the generic type as an interval multisegment, conormal geometry, duality (§2.8) and involutivity (§2.9).
- **Layer 4** has §§4.2–4.3, §§4.5–4.6, and the cut and chain weight of §4.1. For §4.4 it has the matrix half, the matching bound on endpoint-supported matrices. Not yet proved are the adjacent dual count, the identification of the generic rank at a cut with the matching number (§4.4), and the adjacent Knight–Zelevinsky formula (§4.7).
- **Layer 5** has §§5.1–5.2 only.

## The frontier

- **Adjacent generic rank** (§4.4) — read the cut block of a centralizer element in block coordinates as an endpoint-supported matrix on the cut occurrences. The new matching bound and its attaining matrix then give a generic rank equal to the matching number. With the cut-width theorem this is the rank half of §4.7, whose statement still needs the dual.
- **Generic type and duality** (§§2.6, 2.8) — turn the generic path ranks into an interval multiset by the §1.4 alternating sums, and identify the generic locus with the operators of that type. Then define `dual`, with grade dimensions and translation. The identification needs the interval type of arbitrary pairs; all of Layer 3 waits on this.
- **Interval type of an arbitrary pair** (§§1.2, 1.4, 1.6) — build the finite-window equivalence and transport the parent's type-A classification through it. General reconstruction should then follow from the existing path-rank results.
- **Surjective centralizer restriction** (§§2.3–2.4) — lift each image block coefficient to its original block using the existing coordinates, then reflect grades for the lowering case.
- **Conormal symmetry and involutivity** (§§2.7–2.9) — the heaviest target. It needs orbit geometry, conormal bundles from AlgebraicVectorBundles and the component comparison. Only the trace-pairing step is in place.
