<!--tauceti-status:v1 {"roadmap":"QuiverRepresentationsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"finite-window equivalence, interval type of an arbitrary pair, general reconstruction from the image","state":"partial"},{"id":"Layer 2","remaining":"restriction surjectivity, generic type, conormal symmetry, duality and its involutivity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"adjacent dual count, adjacent generic rank from matchings, the adjacent Knight-Zelevinsky formula","state":"partial"},{"id":"Layer 5","remaining":"ramified additivity for the maximal split, representation comparison, newform example","state":"partial"}],"readme_sha":"0fb257d4bfb7c0ef2249a84ace052d98847129ec9ab97cde9c960440186e6035","roadmap":"QuiverRepresentationsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: QuiverRepresentationsPartII

This file documents the status of the QuiverRepresentationsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The interval combinatorics are done: multisegments and the canonical split (Layer 0) are complete, along with the finite-poset, matching and grid-path parts of the adjacent rank formula and the peeling lemmas of Layer 5. The operator side has standard pairs, images, centralizer coordinates and genericity tools, but no interval type for arbitrary pairs and no generic type or duality. Ramification (Layer 3) and the representation comparison have not begun.

### Named results

- **Dilworth's theorem** — every finite partial order has an antichain and a partition into the same number of nonempty chains ([`TauCeti.finite_dilworth`](https://taucetiproject.org/docs/TauCeti/Order/Dilworth/Basic.html#TauCeti.finite_dilworth)).
- **Weighted Dilworth for multisegments** — for the strict endpoint order on occurrence labels, the matching number of the split graph plus the antichain width is the number of occurrences ([`matchingNumber_add_antichainWidth`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.matchingNumber_add_antichainWidth)).
- **Cut width is the chain maximum** — on the cut at a, the endpoint-antichain width equals the multiplicity-weighted inclusion-chain maximum Eₐ, so the matching number is the cut size minus Eₐ ([`antichainWidth_cutPart`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.antichainWidth_cutPart)).
- **Grid paths compute Eₐ** — every monotone grid path weighs at most Eₐ, and inside the window [1, r] some path attains it ([`exists_gridPathWeight_eq_chainWeight`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/GridPath.html#TauCeti.Multisegment.exists_gridPathWeight_eq_chainWeight)).
- **Chain-weight peeling** — on a nonempty cut, removing the maximal part lowers Eₐ by exactly one, while the maximal part itself has weight one ([`chainWeight_eq_chainWeight_remainder_add_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/CutWeight.html#TauCeti.Multisegment.chainWeight_eq_chainWeight_remainder_add_one)).

### Notable definitions and infrastructure

- **Image models of graded pairs** ([`ImageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Image.html#TauCeti.GradedPair.ImageModel)) — a coordinate pair embedded onto the actual range of the operator. The image of a standard pair is identified with the standard pair of the right truncation, and with path ranks this gives reconstruction for standard pairs: grade dimensions together with the image determine the multisegment ([`eq_iff_degreeDimension_eq_and_isomorphic_imageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Reconstruction.html#TauCeti.Multisegment.eq_iff_degreeDimension_eq_and_isomorphic_imageModel)).
- **Centralizer block coordinates** ([`centralizerCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/BlockCoordinates.html#TauCeti.Multisegment.centralizerCoeffEquiv)) — commuting lowering operators of a standard raising pair are exactly the functions on allowed ordered occurrence pairs. This is the matrix model in which generic ranks will be computed.
- **Polynomial Zariski topology and generic ranks** ([`modulePolynomialTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/MvPolynomial/Zariski/Module.html#TauCeti.modulePolynomialTopology)) — an intrinsic topology on modules that is irreducible over infinite domains, together with the theorem that finitely many restricted power ranks of a linear family attain their maxima together on a dense open set ([`dense_modulePolynomialTopology_forall_finrank_map_pow_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/GenericRank.html#LinearMap.dense_modulePolynomialTopology_forall_finrank_map_pow_le)).

### Roadmap coverage

Layer 0 is done: integer intervals, multisegments, right truncation, translation and the one-copy maximal split. Layers 1, 2, 4 and 5 are partial. Layer 1 has spaces, pairs, standard pairs, shifts, image models and path-rank tables. It lacks the finite-window equivalence with type-A path representations, the interval type of an arbitrary pair and the general reconstruction theorem. Layer 2 has the centralizer with its restriction to images, block coordinates (§2.2), the topology (§2.5) and the trace-pairing description of the commuting fibre, a first ingredient of §2.7. It has none of restriction surjectivity, generic type, conormal geometry, duality or involutivity. Layer 4 has §§4.2–4.3 and §§4.5–4.6, plus the cut and chain weight of §4.1, but not the adjacent dual count, the generic-rank theorem (§4.4) or the adjacent Knight–Zelevinsky formula (§4.7). Layer 5 has §§5.1–5.2 only. Layer 3 is untouched.

## The frontier

- **Interval type of an arbitrary pair** — transport the parent's type-A classification through the finite-window equivalence, giving `pairType` and the §1.4 comparison. Equal path ranks for pairs with isomorphic images are already proved, so general reconstruction (§1.6) should follow directly.
- **Surjective centralizer restriction** (§§2.3–2.4) — lift each image block coefficient to its original block using the existing coordinates, then reflect grades for the lowering case.
- **Adjacent generic rank** (§4.4) — show that the generic rank of one arrow equals the matching number of the cut, using the block coordinates and the dense rank-maximum loci. Together with the cut-width theorem, this gives the rank half of the Knight–Zelevinsky formula. Stating it as §4.7 needs the dual.
- **Generic type and duality** (§§2.6, 2.8) — define the generic type from the rank-maximal locus, define `dual`, and prove that it preserves grade dimensions and commutes with translation. Ramification and all of Layer 3 wait on this.
- **Conormal symmetry and involutivity** (§§2.7–2.9) — the heaviest target. It needs orbit geometry, conormal bundles from AlgebraicVectorBundles and the component comparison, and only the trace-pairing step is in place.
