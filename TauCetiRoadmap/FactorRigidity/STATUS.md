<!--tauceti-status:v1 {"roadmap":"FactorRigidity","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"joint representations, the correspondence of a normal CP map, and weak containment of correspondences","state":"untouched"},{"id":"Layer 2","remaining":"the general tracial basic construction, relative amenability and the localization lemma","state":"untouched"},{"id":"Layer 3","remaining":"tracial relative property (T) (§3.3); Koopman and Bernoulli spectral gap and fullness (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Haagerup approximation of tracial algebras (§4.2) and relative Haagerup approximation (§4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"cost and fundamental groups (§§7.1–7.2); freeness, ergodicity and the crossed-product identification for §7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"c3c050ec6b9cce5cc854ccba52fe5f0a17ee50925ab1b8e1f37df1cf3495edad","roadmap":"FactorRigidity","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: FactorRigidity

This file documents the status of the FactorRigidity roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both of the roadmap's group-theoretic end theorems are proved: relative property (T) of (ℤ²⋊G, ℤ²) for nonamenable G ≤ SL₂(ℤ), and Haagerup's theorem for free groups. §§3.1–3.2 and §4.1 are complete, and §3.4 has begun with spectral gap of representations. The tracial parts of Layers 3 and 4 have not begun, and neither have Layers 1–2, 5–6 and 8–10. Layer 7 has only the group-theoretic inputs to its final theorem.

### Named results

**Burger's theorem** — for a subgroup G ≤ SL₂(ℤ), the pair (ℤ²⋊G, ℤ²) has relative property (T) exactly when G is not amenable ([`relativePropertyT_inl_iff_not_amenable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#Subgroup.relativePropertyT_inl_iff_not_amenable)). The case G = SL₂(ℤ) is the [Kazhdan–Margulis theorem](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#TauCeti.relativePropertyT_inl_slTwo). The theorem uses AmenableGroups' `Amenable` rather than the README's `IsAmenableDiscrete`.

**Haagerup's theorem** — the free group on any countable set of generators has the Haagerup property ([`hasHaagerupProperty_freeGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/FreeGroup.html#TauCeti.hasHaagerupProperty_freeGroup)). The proof goes through Haagerup's lemma, that r^|g| is positive definite, and Schoenberg's theorem.

**Rigidity excludes Haagerup** — in a group with the Haagerup property, every subgroup with relative property (T) is finite ([`HasHaagerupProperty.finite_of_relativePropertyT`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/PropertyT.html#TauCeti.HasHaagerupProperty.finite_of_relativePropertyT)). This is the group-level shadow of the roadmap's intertwining theorem.

**Sanov's theorem** — [[1,2],[0,1]] and [[1,0],[2,1]] generate a free group ([`injective_freeGroup_lift_T_sq_tPrime_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Sanov.html#TauCeti.ModularGroup.injective_freeGroup_lift_T_sq_tPrime_sq)), which is a congruence subgroup of [index 12](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Sanov.html#TauCeti.ModularGroup.index_sanovSubgroup) in SL₂(ℤ). It is the instance of F_n that §7.3 asks for.

**Spectral gap without almost invariant vectors** — a unitary representation has spectral gap exactly when it has no almost invariant vectors orthogonal to its invariant vectors ([`hasSpectralGap_iff_not_hasAlmostInvariantVectors`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/SpectralGap.html#ContRepresentation.hasSpectralGap_iff_not_hasAlmostInvariantVectors)). This is the representation-level statement of §3.4.

### Notable definitions and infrastructure

- **The spectral measure of a unitary representation of a discrete abelian group** ([`ContRepresentation.spectralPVM`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/SpectralMeasure.html#ContRepresentation.spectralPVM)) is a projection-valued measure on the dual that is equivariant in semidirect products. It is the engine of Burger's theorem.
- **The GNS construction for positive-definite functions** ([`gnsRepresentation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#Matrix.PosSemidef.gnsRepresentation)) realizes positive-definite functions as unitary coefficients. That is how Haagerup approximations and the positive-definite criterion for relative (T) are tested against each other.
- **GNS implementers of completely positive maps** ([`CompletelyPositiveMap.gnsMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/GNS.html#CompletelyPositiveMap.gnsMap)) turn a subunital CP map that decreases a positive functional into a contraction on its GNS space. Pointwise convergence of the maps is equivalent to strong convergence of their implementers. These are the C*-level form of the L² implementers that §§3.3 and 4.2 are phrased in.

### Roadmap coverage

- **Layer 3** is partial. §3.1 is done, including the quantitative form, the positive-definite criterion and finite-index transfer, though the first two are stated for normal subgroups. §3.2 is done. §3.3 (tracial inclusions) has nothing. §3.4 has spectral gap of unitary representations and its characterization, but nothing for actions or factors.
- **Layer 4** is partial. §4.1 is done. §4.2 has only C*-level ingredients, namely the GNS implementers above and the [subunital Kadison–Schwarz inequality](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap.html#CompletelyPositiveMapClass.star_map_mul_map_le_of_map_one_le), with no Haagerup property for tracial algebras. §4.3 is untouched.
- **Layer 7** is partial in a narrow sense. For §7.3, the Sanov instance, ICC of ℤ²⋊G and factoriality of [L(ℤ²⋊G)](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/Group/SpecialLinear.html#Subgroup.isFactor_groupVonNeumannAlgebra_semidirectProduct_slTwo_of_finiteIndex) are proved. Cost and fundamental groups (§§7.1–7.2) are untouched.
- **Layers 1, 2, 5, 6 and 8–10** have nothing landed. The library has no correspondences, weak containment, tracial basic construction, intertwining, Cartan pairs, malleable deformations or solidity. Most of these layers also wait on the supplier roadmaps Subfactors, VonNeumannAlgebras, CStarAlgebras and FreeProbability.

## The frontier

- **Spectral gap of actions (§3.4)** — the Koopman representation on L²(M)⊖ℂ1, the finite-cylinder decomposition, and spectral gap of Bernoulli actions of nonamenable groups. The check that the regular representation of F₂ has spectral gap is also not here. These need VonNeumannAlgebras' Bernoulli shift and OperatorAlgebraDynamics' P₂ criterion. Fullness also waits on tracial ultrapowers.
- **Haagerup approximation of tracial algebras (§4.2)** — transfer the GNS implementers and Kadison–Schwarz to normal subunital subtracial maps on a tracial von Neumann algebra, require compact implementers, and prove that Γ has the Haagerup property iff L(Γ) does.
- **Correspondences and weak containment (Layer 1)** — this is the entry point for everything tracial, including §§3.3 and 4.3. It is blocked on Subfactors §S1's normal correspondences.
- **The rest of §7.3's setup** — essential freeness and ergodicity of the dual action of F_n on 𝕋², and L(ℤ²⋊F_n) ≅ L∞(𝕋²)⋊F_n by Fourier transform. These need VonNeumannAlgebras §V8's crossed products.
- **Cost (§7.1)** — treeings, the free-group cost formula C = n and the compression formula. These need Layer 6.2's measured relations and VonNeumannAlgebras §V11's hyperfinite relations.
