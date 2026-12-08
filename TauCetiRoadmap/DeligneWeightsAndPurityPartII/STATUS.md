<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurityPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the standard datum D_k (0.2), detection, transport and summands (0.5-0.7), rest of 0.4, and the conjecture for varieties (0.8-0.10)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything but the complementary-pair lemma of 4.4: the graded split injection, the comparison map, Lemma 9.9 and Theorem 9.6","state":"partial"}],"readme_sha":"3cbe3a3b9a9d85edeb6549ea5b664a2436828ea92d8ac415ec51f5f06d31d68f","roadmap":"DeligneWeightsAndPurityPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: DeligneWeightsAndPurityPartII

This file documents the status of the DeligneWeightsAndPurityPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract part of Layer 0 has started. Local monodromy data, their isomorphisms and restrictions, and the definition of weight–monodromy purity with its basic theory are all in place. The linear-algebra core of Layer 4's splitting step has also landed. Nothing geometric has begun: no standard datum of a local field, no conjecture for varieties, nothing in Layers 1–3, and no comparison map.

### Named results

- **Uniqueness of the monodromy operator** — two nilpotent operators, each describing the inertia action through the exponential on some open subgroup of inertia, coincide; so the purity definition picks out a genuine operator ([`IsMonodromyOperator.unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsMonodromyOperator.unique)).
- **The Frobenius twist of the monodromy operator** — ρ(Φ) N ρ(Φ)⁻¹ = q⁻¹ N for every Frobenius element Φ, with the geometric sign of the conventions ([`IsMonodromyOperator.conj_frobenius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsMonodromyOperator.conj_frobenius)). Frobenius elements also preserve the monodromy filtration.
- **Independence of the tame normalisation** — purity relative to c·D is purity relative to D, with N replaced by c⁻¹N, which has the same filtration ([`isWeightMonodromyPure_smul_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_smul_iff)).
- **Purity with trivial monodromy** — if an open subgroup of inertia acts trivially, purity of weight w just says that every Frobenius eigenvalue is a Weil q-number of weight w ([`isWeightMonodromyPure_iff_of_isMonodromyOperator_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_iff_of_isMonodromyOperator_zero)).
- **Equivariant splitting along a perfect pairing** — if q(a x, b y) = φ(p(x, y)) with p perfect and φ an isomorphism, then the image of a and the annihilator of the image of b are complementary subrepresentations ([`isCompl_range_ker_lcomp_comp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Splitting.html#Representation.IntertwiningMap.isCompl_range_ker_lcomp_comp)). This is the complementary-pair core of §4.4.

### Notable definitions and infrastructure

- The [local monodromy datum](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum.html#TauCeti.LocalMonodromyDatum) and its [isomorphisms with a scaling constant](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum.html#TauCeti.LocalMonodromyDatum.IsIso). Purity is stated relative to these marked data, so the tilting comparison of Layer 2 can later be phrased as an isomorphism of data.
- [Restriction along an admissible homomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Restriction.html#TauCeti.LocalMonodromyDatum.comap), with residue index f and q replaced by q^f. It is transitive and commutes with isomorphisms and rescaling, which is the setting needed for detecting purity on the Kummer-tower subgroup.
- [Weight–monodromy purity](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsWeightMonodromyPure), built on [graded purity](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/GradedPure.html#TauCeti.IsGradedPure) of an endomorphism on the pieces of a filtration.

### Roadmap coverage

Layer 0 is partial. The data API of §0.1 is in place. So is restriction (§0.3), stated along admissible continuous homomorphisms rather than closed subgroups. Most of §0.4 is in place: the definition, uniqueness, the Frobenius relation, filtration preservation, rescaling, the N = 0 case and the zero representation. Still open in §0.4 are the one-Frobenius test, scalar extension, comparison with Weil–Deligne purity for the standard datum, duals, tensor products and twists. Sections §0.2 and §§0.5–0.10 are untouched. Layer 4 is partial only in the narrow sense that the linear-algebra core of §4.4 is proved; the graded multiplicative statement and everything else in that layer are open. Layers 1, 2 and 3 are untouched. The README notes that their geometric statements need supplier carriers not yet available at the pins.

## The frontier

- **Transport and direct summands (§§0.6–0.7)** — purity along an isomorphism of data with constant c, and purity of ρ₁ ⊕ ρ₂ exactly when both summands are pure. Both are abstract and rest on the uniqueness of N and the rescaling lemma, which are now proved.
- **The rest of §0.4** — purity for one Frobenius element implies it for all; invariance under scalar extension; the contragredient and tensor-product laws. The tensor law needs convolution of monodromy filtrations from LefschetzPencilsAndVanishingCycles.
- **The graded split injection (§4.4)** — apply the pairing lemma degree by degree to a graded, multiplicative map that is an isomorphism in top degree. The README allows a nontrivial character on the top line; the docstring of the equivariant lemma does not make clear whether that case is covered.
- **The standard datum of a local field (§0.2)** — build it from inertia, the ℓ-adic tame character and geometric Frobenius, and prove the finite-extension formula restricted to `G_{k′}` = e·`D_{k′}`. This needs the inertia, tame and Frobenius APIs of LocalFieldsRamification.
- **Detection on highly ramified subgroups (§0.5)** — the bridge to the Kummer tower. It needs §0.2 and Grothendieck's quasi-unipotence from ArithmeticGaloisRepresentations.
