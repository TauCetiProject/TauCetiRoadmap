<!--tauceti-status:v1 {"roadmap":"FactorRigidity","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"joint representations, the correspondence of a normal CP map, and weak containment of correspondences","state":"untouched"},{"id":"Layer 2","remaining":"the general tracial basic construction, relative amenability and the localization lemma","state":"untouched"},{"id":"Layer 3","remaining":"tracial relative property (T) (§3.3); Koopman and Bernoulli spectral gap and fullness (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Haagerup approximation of tracial algebras (§4.2) and relative Haagerup approximation (§4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"cost and fundamental groups (§§7.1–7.2); freeness, ergodicity and the crossed-product identification for §7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"solidity of L(F_n) and primeness, which Suggested.lean states","state":"untouched"}],"readme_sha":"d3f9519fd14785258d0a0678fbb5d695fa7fb030aae1abffa2ff68a47f244be7","roadmap":"FactorRigidity","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: FactorRigidity

This file documents the status of the FactorRigidity roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both of the roadmap's group-theoretic end theorems are proved in full. One is relative property (T) of (ℤ²⋊G, ℤ²) for nonamenable G ≤ SL₂(ℤ). The other is Haagerup's theorem for free groups of every rank. §§3.1–3.2 and §4.1 are complete. §3.4 has spectral gap of representations and the P₂ criterion, but nothing for actions or factors. The tracial parts of Layers 3 and 4 have not begun, and neither have Layers 1–2, 5–6 and 8–10. Layer 7 has only the group-theoretic inputs to its final theorem.

### Named results

**Burger's theorem** — for a subgroup G ≤ SL₂(ℤ), the pair (ℤ²⋊G, ℤ²) has relative property (T) exactly when G is not amenable ([`relativePropertyT_inl_iff_not_amenable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#Subgroup.relativePropertyT_inl_iff_not_amenable)). The case G = SL₂(ℤ) is the [Kazhdan–Margulis theorem](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#TauCeti.relativePropertyT_inl_slTwo).

**Haagerup's theorem** — the free group on any set of generators has the Haagerup property ([`hasHaagerupProperty_freeGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/FreeGroup.html#TauCeti.hasHaagerupProperty_freeGroup)). The countable-rank case came first; arbitrary rank now follows.

**Rigidity excludes Haagerup** — in a group with the Haagerup property, every subgroup with relative property (T) is finite ([`HasHaagerupProperty.finite_of_relativePropertyT`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/PropertyT.html#TauCeti.HasHaagerupProperty.finite_of_relativePropertyT)). This is the group-level shadow of the roadmap's intertwining theorem.

**The P₂ criterion** (Hulanicki–Reiter) — a discrete group is amenable exactly when its regular representation on ℓ²(G) has almost invariant vectors ([`amenable_iff_hasAlmostInvariantVectors_count_leftRegular`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LeftRegular/Amenable.html#MeasureTheory.Measure.amenable_iff_hasAlmostInvariantVectors_count_leftRegular)). So the regular representation of a nonamenable group, and in particular of a [free group of rank at least two](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LeftRegular/Amenable.html#MeasureTheory.Measure.hasSpectralGap_count_leftRegular_freeGroup), has spectral gap.

**Sanov's theorem** — [[1,2],[0,1]] and [[1,0],[2,1]] generate a free group ([`injective_freeGroup_lift_T_sq_tPrime_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Sanov.html#TauCeti.ModularGroup.injective_freeGroup_lift_T_sq_tPrime_sq)), which is a congruence subgroup of [index 12](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Sanov.html#TauCeti.ModularGroup.index_sanovSubgroup) in SL₂(ℤ). It is the instance of F_n that §7.3 asks for.

### Notable definitions and infrastructure

- **Spectral gap of a unitary representation** ([`ContRepresentation.HasSpectralGap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/SpectralGap.html#ContRepresentation.HasSpectralGap)) is defined on the complement of the invariant vectors. It is [equivalent to the absence of almost invariant vectors](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/SpectralGap.html#ContRepresentation.hasSpectralGap_iff_not_hasAlmostInvariantVectors) there, which is the representation-level statement of §3.4 that Koopman and Bernoulli spectral gap will build on.
- **The spectral measure of a unitary representation of a discrete abelian group** ([`ContRepresentation.spectralPVM`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/SpectralMeasure.html#ContRepresentation.spectralPVM)) is a projection-valued measure on the dual that is equivariant in semidirect products. It is the engine of Burger's theorem.
- **GNS implementers of completely positive maps** ([`CompletelyPositiveMap.gnsMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/GNS.html#CompletelyPositiveMap.gnsMap)) turn a subunital CP map that decreases a positive functional into a contraction on its GNS space. They are the C*-level form of the L² implementers in which §§3.3 and 4.2 are phrased.

### Roadmap coverage

- **Layer 3** is partial. §§3.1 and 3.2 are done, though the quantitative and positive-definite forms of §3.1 are stated for normal subgroups. §3.3 (tracial inclusions) has nothing. §3.4 has spectral gap of representations, the P₂ criterion and the F₂ sanity check. It has no Koopman spectral gap, no Bernoulli spectral gap and no fullness.
- **Layer 4** is partial. §4.1 is done. §4.2 has only C*-level ingredients, namely the GNS implementers and the [subunital Kadison–Schwarz inequality](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap.html#CompletelyPositiveMapClass.star_map_mul_map_le_of_map_one_le). §4.3 is untouched.
- **Layer 7** is partial in a narrow sense. For §7.3, the Sanov instance, ICC of ℤ²⋊G and factoriality of [L(ℤ²⋊G)](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/Group/SpecialLinear.html#Subgroup.isFactor_groupVonNeumannAlgebra_semidirectProduct_slTwo_of_finiteIndex) are proved. Cost and fundamental groups (§§7.1–7.2) are untouched.
- **Layers 1, 2, 5, 6 and 8–10** have nothing landed. A search of the library finds no correspondences, tracial basic construction, intertwining, Cartan pairs, cost, malleable deformations or solidity. Primeness of L(F_n) is stated in Suggested.lean but not proved.

## The frontier

- **Spectral gap of actions (§3.4)** — what remains is the Koopman representation on L²(M)⊖ℂ1, the finite-cylinder decomposition, and spectral gap of Bernoulli actions of nonamenable groups through quasi-regular representations. With the P₂ criterion in place, the main remaining prerequisite is VonNeumannAlgebras' Bernoulli shift. Fullness also waits on tracial ultrapowers.
- **Haagerup approximation of tracial algebras (§4.2)** — transfer the GNS implementers and Kadison–Schwarz to normal subunital subtracial maps on a tracial von Neumann algebra, require compact implementers, and prove that Γ has the Haagerup property iff L(Γ) does.
- **Correspondences and weak containment (Layer 1)** — this is the entry point for everything tracial, including §§3.3 and 4.3. It is blocked on Subfactors §S1's normal correspondences. The library has weak containment only for group representations and covariant pairs.
- **The rest of §7.3's setup** — what remains is essential freeness and ergodicity of the dual action of F_n on 𝕋², and L(ℤ²⋊F_n) ≅ L∞(𝕋²)⋊F_n by Fourier transform. These need VonNeumannAlgebras §V8's crossed products.
- **Cost (§7.1)** — what remains is treeings, the free-group cost formula C = n and the compression formula. These need Layer 6.2's measured relations and VonNeumannAlgebras §V11's hyperfinite relations.
