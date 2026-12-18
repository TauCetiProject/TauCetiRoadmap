<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurityPartII","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the standard datum (0.2), detection (0.5), the rest of 0.4 (one-Frobenius test, scalar extension, duals, tensors, twists), and the conjecture for varieties (0.8-0.10)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything but the complementary-pair lemma of 4.4: the graded split injection, the comparison map, Lemma 9.9 and Theorem 9.6","state":"partial"}],"readme_sha":"2e2183bc2dae995e3545a2dcba7c06352fddde3d38bfaba3a99dfc70aa4841ce","roadmap":"DeligneWeightsAndPurityPartII","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: DeligneWeightsAndPurityPartII

This file documents the status of the DeligneWeightsAndPurityPartII roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the abstract theory in Layer 0 is in place: local monodromy data, restriction, the definition of weight–monodromy purity and its basic properties, and the two results that move purity around, transport along isomorphisms of data (§0.6) and purity of direct summands (§0.7). Layer 4's splitting step has its linear-algebra core. Nothing geometric has begun. There is no standard datum of a local field, no conjecture for varieties, nothing in Layers 1–3, and no comparison map.

### Named results

- **Transport of purity along isomorphisms of data**: for an isomorphism α : D → D′ with constant c, ρ′ is pure of weight w for D′ exactly when ρ′∘α is pure of weight w for D, with monodromy operator cN′ ([`IsIso.isWeightMonodromyPure_comp_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Transport.html#TauCeti.LocalMonodromyDatum.IsIso.isWeightMonodromyPure_comp_iff)).
- **Purity of direct sums**: ρ₁ ⊕ ρ₂ is pure of weight w exactly when both summands are, and the same holds for complementary stable subrepresentations. This is the form in which the final step of Theorem 9.6 uses purity ([`isWeightMonodromyPure_prod_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Summand.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_prod_iff)).
- **Uniqueness of the monodromy operator**: two nilpotent operators that each describe the inertia action through the exponential on some open subgroup of inertia coincide ([`IsMonodromyOperator.unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsMonodromyOperator.unique)).
- **The Frobenius twist of the monodromy operator**: ρ(Φ) N ρ(Φ)⁻¹ = Q⁻¹ N for every Frobenius element Φ, and Frobenius preserves the monodromy filtration ([`IsMonodromyOperator.conj_frobenius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsMonodromyOperator.conj_frobenius)).
- **Equivariant splitting along a perfect pairing**: if q(a x, b y) = φ(p(x, y)) with p perfect and φ an isomorphism, the image of a and the annihilator of the image of b are complementary subrepresentations. This is the complementary-pair core of §4.4 ([`isCompl_range_ker_lcomp_comp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Splitting.html#Representation.IntertwiningMap.isCompl_range_ker_lcomp_comp)).

### Notable definitions and infrastructure

- The [local monodromy datum](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum.html#TauCeti.LocalMonodromyDatum) and its [isomorphisms with a scaling constant](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum.html#TauCeti.LocalMonodromyDatum.IsIso). Purity is stated relative to these marked data, so the tilting comparison of Layer 2 can later be phrased as an isomorphism of data and fed into transport.
- [Restriction along an admissible homomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Restriction.html#TauCeti.LocalMonodromyDatum.comap), with residue index f and Q replaced by Q^f. Restriction is transitive and commutes with isomorphisms and rescaling, which is the setting for detecting purity on the Kummer-tower subgroup.
- [Weight–monodromy purity](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsWeightMonodromyPure), built on [graded purity](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/GradedPure.html#TauCeti.IsGradedPure) of an endomorphism on the pieces of a filtration.

### Roadmap coverage

Layer 0 is partial. The data API (§0.1) and restriction (§0.3) are in place, with restriction stated along admissible continuous homomorphisms rather than closed subgroups. Transport (§0.6) and direct summands (§0.7) are done. Part of §0.4 is done: the definition, uniqueness, the Frobenius relation, filtration preservation, [independence of the tame normalisation](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Transport.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_smul_iff), the N = 0 case and the zero representation. A search of the tree finds none of the rest of §0.4: the one-Frobenius test, scalar extension, comparison with Weil–Deligne purity for the standard datum, duals, tensor products and twists. Sections 0.2, 0.5 and 0.8–0.10 are untouched. Layer 4 is partial only in the narrow sense that the linear-algebra core of §4.4 is proved. Layers 1, 2 and 3 are untouched. The README notes that their geometric statements need supplier carriers not yet available at the pins.

## The frontier

- **The rest of §0.4**: show that purity for one Frobenius element implies purity for all, that it is invariant under scalar extension, and that it obeys the contragredient and tensor-product laws. The tensor law needs convolution of monodromy filtrations from LefschetzPencilsAndVanishingCycles.
- **The graded split injection (§4.4)**: apply the pairing lemma degree by degree to a graded multiplicative map that is an isomorphism in top degree. The README allows a nontrivial character on the top line, and the supplied material does not make clear whether the equivariant lemma covers that case.
- **The standard datum of a local field (§0.2)**: build it from inertia, the ℓ-adic tame character and geometric Frobenius, and prove that its restriction to `G_{k′}` is e·`D_{k′}`. Transport then turns this into an isomorphism with constant e⁻¹. It needs the inertia, tame and Frobenius APIs of LocalFieldsRamification.
- **Detection on highly ramified subgroups (§0.5)**: the bridge to the Kummer tower. It needs §0.2 and Grothendieck's quasi-unipotence from ArithmeticGaloisRepresentations.
- **The conjecture for varieties (§§0.8–0.10)**: define it degree by degree on geometric cohomology and prove invariance under finite extension and the good-reduction case. It waits on §§0.2 and 0.5 and on the étale cohomology suppliers.
