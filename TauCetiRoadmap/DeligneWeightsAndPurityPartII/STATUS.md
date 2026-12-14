<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurityPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the standard datum (0.2), detection (0.5), transport along data isomorphisms (0.6), rest of 0.4, and the conjecture for varieties (0.8-0.10)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything but the complementary-pair lemma of 4.4: the graded split injection, the comparison map, Lemma 9.9 and Theorem 9.6","state":"partial"}],"readme_sha":"312e98dab21f701987fdca101cc5b543fe146891bec82ff5d942cd0139c79d00","roadmap":"DeligneWeightsAndPurityPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: DeligneWeightsAndPurityPartII

This file documents the status of the DeligneWeightsAndPurityPartII roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract theory of Layer 0 is well under way. Local monodromy data, their isomorphisms and restrictions, the definition of weight–monodromy purity with its basic theory, and purity of direct summands (§0.7) are all in place, and the linear-algebra core of Layer 4's splitting step has landed. Nothing geometric has begun: there is no standard datum of a local field, no conjecture for varieties, nothing in Layers 1–3, and no comparison map.

### Named results

- **Purity of direct sums** — ρ₁ ⊕ ρ₂ is pure of weight w exactly when both summands are, and likewise for a representation split into complementary stable subrepresentations. This is the form in which the final step of Theorem 9.6 consumes purity ([`isWeightMonodromyPure_prod_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Summand.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_prod_iff), [`isWeightMonodromyPure_iff_of_isCompl`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Summand.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_iff_of_isCompl)).
- **Uniqueness of the monodromy operator** — two nilpotent operators that each describe the inertia action through the exponential on some open subgroup of inertia coincide, so the purity definition picks out a genuine operator ([`IsMonodromyOperator.unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsMonodromyOperator.unique)).
- **The Frobenius twist of the monodromy operator** — ρ(Φ) N ρ(Φ)⁻¹ = q⁻¹ N for every Frobenius element Φ, and Frobenius preserves the monodromy filtration ([`IsMonodromyOperator.conj_frobenius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsMonodromyOperator.conj_frobenius)).
- **Independence of the tame normalisation** — purity relative to c·D is purity relative to D, with N replaced by c⁻¹N, which has the same filtration ([`isWeightMonodromyPure_smul_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.isWeightMonodromyPure_smul_iff)).
- **Equivariant splitting along a perfect pairing** — if q(a x, b y) = φ(p(x, y)) with p perfect and φ an isomorphism, then the image of a and the annihilator of the image of b are complementary subrepresentations. This is the complementary-pair core of §4.4 ([`isCompl_range_ker_lcomp_comp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Splitting.html#Representation.IntertwiningMap.isCompl_range_ker_lcomp_comp)).

### Notable definitions and infrastructure

- The [local monodromy datum](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum.html#TauCeti.LocalMonodromyDatum) and its [isomorphisms with a scaling constant](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum.html#TauCeti.LocalMonodromyDatum.IsIso). Purity is stated relative to these marked data, so the tilting comparison of Layer 2 can later be phrased as an isomorphism of data.
- [Restriction along an admissible homomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Restriction.html#TauCeti.LocalMonodromyDatum.comap), with residue index f and q replaced by q^f. It is transitive and commutes with isomorphisms and rescaling, which is the setting needed to detect purity on the Kummer-tower subgroup.
- [Weight–monodromy purity](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/LocalMonodromyDatum/Purity.html#TauCeti.LocalMonodromyDatum.IsWeightMonodromyPure), built on [graded purity](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/GradedPure.html#TauCeti.IsGradedPure) of an endomorphism on the pieces of a filtration. Graded purity is now known to be stable under conjugation and componentwise products.

### Roadmap coverage

Layer 0 is partial. The data API of §0.1 and restriction (§0.3) are in place; restriction is stated along admissible continuous homomorphisms rather than closed subgroups. Section 0.7 is done. Most of §0.4 is in place: the definition, uniqueness, the Frobenius relation, filtration preservation, rescaling, the N = 0 case and the zero representation. Still open in §0.4 are the one-Frobenius test, scalar extension, comparison with Weil–Deligne purity for the standard datum, duals, tensor products and twists. Purity is invariant under an equivalence of representations, but transport along an isomorphism of data (§0.6) is not yet proved. Sections 0.2, 0.5 and 0.8–0.10 are untouched. Layer 4 is partial only in the narrow sense that the linear-algebra core of §4.4 is proved. Layers 1, 2 and 3 are untouched; the README notes that their geometric statements need supplier carriers not yet available at the pins.

## The frontier

- **Transport along isomorphisms of data (§0.6)** — purity of ρ′ for D′ is purity of ρ′∘α for D, where α has constant c and the operator becomes cN′. The rescaling lemma and the new invariance under equivalences of representations are the two halves this should combine.
- **The rest of §0.4** — purity for one Frobenius element implies it for all; invariance under scalar extension; the contragredient and tensor-product laws. The tensor law needs convolution of monodromy filtrations from LefschetzPencilsAndVanishingCycles.
- **The graded split injection (§4.4)** — apply the pairing lemma degree by degree to a graded, multiplicative map that is an isomorphism in top degree. The README allows a nontrivial character on the top line, and the supplied material does not make clear whether the equivariant lemma covers that case.
- **The standard datum of a local field (§0.2)** — build it from inertia, the ℓ-adic tame character and geometric Frobenius, and prove that its restriction to `G_{k′}` is e·`D_{k′}` for a finite extension k′. This needs the inertia, tame and Frobenius APIs of LocalFieldsRamification.
- **Detection on highly ramified subgroups (§0.5)** — the bridge to the Kummer tower. It needs §0.2 and Grothendieck's quasi-unipotence from ArithmeticGaloisRepresentations.
