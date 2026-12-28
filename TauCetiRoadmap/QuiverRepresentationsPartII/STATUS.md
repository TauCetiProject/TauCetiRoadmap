<!--tauceti-status:v1 {"roadmap":"QuiverRepresentationsPartII","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"finite-window equivalence, interval type of an arbitrary pair, reconstruction up to isomorphism for arbitrary pairs","state":"partial"},{"id":"Layer 2","remaining":"generic type as a multisegment, conormal symmetry, duality and its involutivity","state":"partial"},{"id":"Layer 3","remaining":"admissibility and its genericity, image-admissible simultaneous genericity, ramified multisegments and truncation","state":"partial"},{"id":"Layer 4","remaining":"adjacentDualCount and the Knight-Zelevinsky formula stated with it; both need the dual (the rank form is proved)","state":"partial"},{"id":"Layer 5","remaining":"ramified additivity for the maximal split, representation comparison, newform example","state":"partial"}],"readme_sha":"26c2357d5a0e8408759fba643d4ed761b8cdfa08d50d147e14d7a692a825fcab","roadmap":"QuiverRepresentationsPartII","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: QuiverRepresentationsPartII

This file documents the status of the QuiverRepresentationsPartII roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The interval combinatorics of Layer 0 are done, and so is the rank side of Layer 4. That side covers Dilworth's theorem in its weighted, cut and grid-path forms, and the theorem that the adjacent generic rank of the standard pair is a matching number. The operator layers have centralizer coordinates, generic path ranks with an open dense locus, and surjective restriction to iterated images. There is still no interval type for arbitrary pairs, and so no generic type and no dual. Involutivity, ramification, the dual-count form of the Knight–Zelevinsky formula and the representation comparison all depend on these.

### Named results

- **Dilworth's theorem**: every finite partial order has an antichain and a partition into the same number of nonempty chains ([`TauCeti.finite_dilworth`](https://taucetiproject.org/docs/TauCeti/Order/Dilworth/Basic.html#TauCeti.finite_dilworth)).
- **Weighted Dilworth for multisegments**: under the strict endpoint order on occurrence labels, the matching number plus the antichain width equals the number of occurrences ([`matchingNumber_add_antichainWidth`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.matchingNumber_add_antichainWidth)).
- **Adjacent generic rank** (§4.4): for the standard raising operator of m, the generic rank from degree a+1 to degree a of the commuting lowering operators is the matching number of the cut of m at a ([`genericPathRank_standardPair_up_eq_matchingNumber`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/AdjacentRank.html#TauCeti.Multisegment.genericPathRank_standardPair_up_eq_matchingNumber)). Hence that rank plus Eₐ(m) equals the number of cut intervals ([`genericPathRank_standardPair_up_add_chainWeight`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/AdjacentRank.html#TauCeti.Multisegment.genericPathRank_standardPair_up_add_chainWeight)).
- **Extension from the actual image** (Atobe–Kondo–Yasuda, Lemma 3.2): for a graded pair in either direction, every commuting opposite-degree operator on the range of the pair's operator extends to one on the whole space ([`exists_mem_centralizer_extension`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Restriction.html#TauCeti.GradedPair.exists_mem_centralizer_extension)).
- **Generic path ranks**: the commuting opposite operators that maximise every graded path rank at once form a nonempty set, open and dense in the polynomial Zariski topology ([`dense_rankMaximalLocus`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/GenericLocus.html#TauCeti.GradedPair.dense_rankMaximalLocus)). One operator can have generic path ranks on every iterated image at once ([`exists_forall_pathRank_restrictCentralizerIterated_eq_genericPathRank`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Simultaneous.html#TauCeti.GradedPair.exists_forall_pathRank_restrictCentralizerIterated_eq_genericPathRank)).

### Notable definitions and infrastructure

- **Image models of graded pairs** ([`ImageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Image.html#TauCeti.GradedPair.ImageModel)): a coordinate pair embedded onto the actual range of the operator. With path ranks they give reconstruction for standard pairs ([`eq_iff_degreeDimension_eq_and_isomorphic_imageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Reconstruction.html#TauCeti.Multisegment.eq_iff_degreeDimension_eq_and_isomorphic_imageModel)). For arbitrary pairs they recover only the path ranks.
- **Iterated centralizer restriction** ([`restrictCentralizerIterated`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Centralizer.html#TauCeti.GradedPair.restrictCentralizerIterated)): one ambient opposite operator, restricted to the image of each power. Every restriction is surjective, so open conditions on all the images can be imposed together, as §3.3 needs. The double-image identification for commuting endomorphisms ([`doubleImageEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/DoubleImage.html#Module.End.doubleImageEquiv)) adds the matching linear algebra for images taken in either order.
- **Centralizer block coordinates** ([`centralizerCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/BlockCoordinates.html#TauCeti.Multisegment.centralizerCoeffEquiv)): the commuting lowering operators of a standard raising pair are exactly the functions on allowed ordered occurrence pairs. The adjacent generic-rank theorem reads matchings off these coordinates.

### Roadmap coverage

Layer 0 is done. The other layers are partial.

- **Layer 1** has spaces, pairs, standard pairs, shifts, image models and path-rank tables. It lacks the finite-window equivalence with type-A path representations and the interval type of an arbitrary pair, so §1.6 reconstruction holds only for standard pairs.
- **Layer 2** has §§2.1–2.5, the rank-level part of §2.6 and the trace-pairing step of §2.7. It lacks the generic type as a multisegment, the conormal geometry, duality (§2.8) and involutivity (§2.9).
- **Layer 3** has only the rank-level form of §3.3. Admissibility (§§3.1–3.2), the image-admissible form of §3.3 and ramification (§§3.4–3.5) wait on the dual.
- **Layer 4** has §§4.1–4.6, and §4.7 in rank form. Missing are *adjacentDualCount* and the formula stated with it. Both need the dual of §2.8.
- **Layer 5** has §§5.1–5.2 only.

## The frontier

- **Interval type of an arbitrary pair** (§§1.2, 1.4, 1.6): build the finite-window equivalence and transport the parent roadmap's type-A classification through it. General reconstruction should follow, since grade dimensions and the image already recover the path ranks.
- **Generic type and duality** (§§2.6, 2.8): turn the generic path ranks into an interval multiset using the §1.4 alternating sums, identify the generic locus with the operators of that type, and define the dual. This needs the interval type above.
- **Adjacent Knight–Zelevinsky formula in dual form** (§§4.1, 4.7): once the dual exists, identify *adjacentDualCount* with the generic one-step rank. The proved rank identity then gives the formula. Nothing else in Layer 4 remains.
- **Image-admissibility and ramification** (§§3.1–3.5): with the dual in hand, the iterated restrictions and simultaneous open dense conditions should give the full §3.3. §3.2's openness argument on minor charts is still to be done. Ramified additivity (§5.3) then needs this together with Layer 4.
- **Conormal symmetry and involutivity** (§§2.7–2.9): the heaviest target. It needs orbit geometry, conormal bundles from AlgebraicVectorBundles and the component comparison.
