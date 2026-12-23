<!--tauceti-status:v1 {"roadmap":"QuiverRepresentationsPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"finite-window equivalence, interval type of an arbitrary pair, reconstruction up to isomorphism for arbitrary pairs","state":"partial"},{"id":"Layer 2","remaining":"generic type as a multisegment, conormal symmetry, duality and its involutivity","state":"partial"},{"id":"Layer 3","remaining":"admissibility and its genericity, image-admissible simultaneous genericity, ramified multisegments and truncation","state":"partial"},{"id":"Layer 4","remaining":"adjacent generic rank at a cut from block coordinates, adjacent dual count, the adjacent Knight-Zelevinsky formula","state":"partial"},{"id":"Layer 5","remaining":"ramified additivity for the maximal split, representation comparison, newform example","state":"partial"}],"readme_sha":"26c2357d5a0e8408759fba643d4ed761b8cdfa08d50d147e14d7a692a825fcab","roadmap":"QuiverRepresentationsPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: QuiverRepresentationsPartII

This file documents the status of the QuiverRepresentationsPartII roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The interval combinatorics are done. These are multisegments and the canonical split (Layer 0), Dilworth's theorem with its weighted, cut and grid-path forms, and the peeling lemmas. On the operator side there are standard pairs, images and centralizer coordinates, generic path ranks with an open dense rank-maximal locus, and now surjective centralizer restriction with simultaneous genericity on iterated images. Still missing are an interval type for arbitrary pairs, a generic type and the dual, together with everything built on them: involutivity, ramification, the adjacent Knight–Zelevinsky formula and the representation comparison.

### Named results

- **Dilworth's theorem**: every finite partial order has an antichain and a partition into the same number of nonempty chains ([`TauCeti.finite_dilworth`](https://taucetiproject.org/docs/TauCeti/Order/Dilworth/Basic.html#TauCeti.finite_dilworth)).
- **Weighted Dilworth for multisegments**: under the strict endpoint order on occurrence labels, the matching number of the split graph plus the antichain width equals the number of occurrences ([`matchingNumber_add_antichainWidth`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.matchingNumber_add_antichainWidth)).
- **Extension from the actual image** (Atobe–Kondo–Yasuda, Lemma 3.2): for a graded pair in either direction, every commuting opposite-degree operator on the range of the operator extends to one on the whole space ([`exists_mem_centralizer_extension`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Restriction.html#TauCeti.GradedPair.exists_mem_centralizer_extension)).
- **Generic path ranks**: the commuting opposite operators that maximise every graded path rank at once form a nonempty set that is open and dense in the polynomial Zariski topology ([`dense_rankMaximalLocus`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/GenericLocus.html#TauCeti.GradedPair.dense_rankMaximalLocus)). A single operator can be chosen to have generic path ranks on every iterated image at once ([`exists_forall_pathRank_restrictCentralizerIterated_eq_genericPathRank`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Simultaneous.html#TauCeti.GradedPair.exists_forall_pathRank_restrictCentralizerIterated_eq_genericPathRank)).
- **Rank and matchings on the endpoint poset**: a matrix on occurrence labels that is supported on strict endpoint edges has rank at most the matching number, and some such matrix attains it ([`exists_rank_eq_matchingNumber`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Multisegment/EndpointPoset.html#TauCeti.Multisegment.exists_rank_eq_matchingNumber)).

### Notable definitions and infrastructure

- **Image models of graded pairs** ([`ImageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Image.html#TauCeti.GradedPair.ImageModel)): a coordinate pair embedded onto the actual range of the operator. Together with path ranks, image models give reconstruction for standard pairs ([`eq_iff_degreeDimension_eq_and_isomorphic_imageModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Reconstruction.html#TauCeti.Multisegment.eq_iff_degreeDimension_eq_and_isomorphic_imageModel)). For arbitrary pairs they recover only the path ranks.
- **Iterated centralizer restriction** ([`restrictCentralizerIterated`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/Centralizer.html#TauCeti.GradedPair.restrictCentralizerIterated)): one ambient opposite operator restricted to the image of each power. Every such restriction is surjective, so open conditions on all the images can be imposed together, as §3.3 needs.
- **Centralizer block coordinates** ([`centralizerCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/GradedPair/BlockCoordinates.html#TauCeti.Multisegment.centralizerCoeffEquiv)): the commuting lowering operators of a standard raising pair are exactly the functions on allowed ordered occurrence pairs.

### Roadmap coverage

Layer 0 is done. The other layers are partial.

- **Layer 1** has spaces, pairs, standard pairs, shifts, image models and path-rank tables. It lacks the finite-window equivalence with type-A path representations and the interval type of an arbitrary pair. As a result, §1.6 reconstruction holds only for standard pairs; for arbitrary pairs it is proved only at the level of path ranks.
- **Layer 2** has §§2.1–2.5. For §2.6 it has the rank-level part, generic path ranks with their open dense locus, and for §2.7 the trace-pairing step. Missing are the generic type as an interval multisegment, conormal geometry, duality (§2.8) and involutivity (§2.9).
- **Layer 3** has only the rank-level form of §3.3: the iterated restrictions, their surjectivity and simultaneous open dense conditions. Admissibility (§§3.1–3.2), the image-admissible form of §3.3 and ramification (§§3.4–3.5) all wait on the dual.
- **Layer 4** has §§4.1–4.3, §§4.5–4.6 and the matrix half of §4.4. Missing are the generic rank at a cut, the adjacent dual count and the Knight–Zelevinsky formula (§4.7).
- **Layer 5** has §§5.1–5.2 only.

## The frontier

- **Adjacent generic rank** (§4.4): read the cut block of a centralizer element in block coordinates as an endpoint-supported matrix on the cut occurrences. The matching bound and its attaining matrix then show that the generic rank equals the matching number.
- **Interval type of an arbitrary pair** (§§1.2, 1.4, 1.6): build the finite-window equivalence and transport the parent's type-A classification through it. General reconstruction should then follow, since path ranks are already recovered from grade dimensions and the image.
- **Generic type and duality** (§§2.6, 2.8): turn the generic path ranks into an interval multiset by the §1.4 alternating sums, identify the generic locus with the operators of that type, and define the dual. This needs the interval type above, and all of Layer 3 beyond the rank level waits on it.
- **Image-admissibility** (§§3.1–3.3): once the dual exists, the existing iterated restrictions and simultaneous open dense conditions should give the full §3.3 statement. §3.2's openness argument on minor charts is still to be done.
- **Conormal symmetry and involutivity** (§§2.7–2.9): the heaviest target. It needs orbit geometry, conormal bundles from AlgebraicVectorBundles and the component comparison.
