<!--tauceti-status:v1 {"roadmap":"FactorRigidity","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"joint representations, the correspondence of a normal CP map, and weak containment of correspondences","state":"untouched"},{"id":"Layer 2","remaining":"the general tracial basic construction, relative amenability and the localization lemma","state":"untouched"},{"id":"Layer 3","remaining":"tracial relative property (T) (§3.3); spectral gap of actions, Bernoulli spectral gap and fullness (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Haagerup approximation of tracial algebras (§4.2) and relative Haagerup approximation (§4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"cost and fundamental groups (§§7.1–7.2); freeness, ergodicity and the crossed-product identification for §7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"5e04d53c625040bbcf9ab2b44c94e51f134652705ed421ff24113d8313246435","roadmap":"FactorRigidity","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: FactorRigidity

This file documents the status of the FactorRigidity roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both of the roadmap's group-theoretic end theorems are proved: relative property (T) of (ℤ²⋊G, ℤ²) for nonamenable G ≤ SL₂(ℤ), and Haagerup's theorem for free groups. The group-level parts of Layers 3 and 4 (§§3.1–3.2 and §4.1) are now complete. Their tracial halves have not begun, and neither have Layers 1–2, 5–6 and 8–10. Layer 7 has only the group-theoretic inputs of its final theorem.

### Named results

**Burger's theorem** — for a subgroup G ≤ SL₂(ℤ), the pair (ℤ²⋊G, ℤ²) has relative property (T) exactly when G is not amenable ([`relativePropertyT_inl_iff_not_amenable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#Subgroup.relativePropertyT_inl_iff_not_amenable)). It also has a Følner form and [a version for any group embedding in SL₂(ℤ)](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#TauCeti.relativePropertyT_inl_iff_not_amenable_of_injective). The case G = SL₂(ℤ) is the [Kazhdan–Margulis theorem](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#TauCeti.relativePropertyT_inl_slTwo). It is stated with AmenableGroups' `Amenable` rather than the README's `IsAmenableDiscrete`.

**Haagerup's theorem** — the free group on any countable set of generators has the Haagerup property ([`hasHaagerupProperty_freeGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/FreeGroup.html#TauCeti.hasHaagerupProperty_freeGroup)). It is proved through Haagerup's lemma that r^|g| is positive definite, and through Schoenberg's theorem.

**Rigidity excludes Haagerup** — in a group with the Haagerup property, every subgroup with relative property (T) is finite ([`HasHaagerupProperty.finite_of_relativePropertyT`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/PropertyT.html#TauCeti.HasHaagerupProperty.finite_of_relativePropertyT)). This is the group-level shadow of the roadmap's intertwining theorem.

**Sanov's theorem** — [[1,2],[0,1]] and [[1,0],[2,1]] generate a free group ([`injective_freeGroup_lift_T_sq_tPrime_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Sanov.html#TauCeti.ModularGroup.injective_freeGroup_lift_T_sq_tPrime_sq)), and it is a congruence subgroup of [index 12](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Sanov.html#TauCeti.ModularGroup.index_sanovSubgroup) in SL₂(ℤ). This is the instance of F_n that §7.3 asks for.

**Relative (T) by positive-definite functions** — a normal subgroup Λ has relative property (T) exactly when positive-definite functions converging pointwise to 1 converge uniformly on Λ ([`relativePropertyT_iff_forall_tendstoUniformlyOn`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/PositiveDefinite.html#Subgroup.relativePropertyT_iff_forall_tendstoUniformlyOn)). This is Anantharaman–Popa 14.1.2 (d)–(e).

### Notable definitions and infrastructure

- **The spectral measure of a unitary representation of a discrete abelian group** ([`ContRepresentation.spectralPVM`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/SpectralMeasure.html#ContRepresentation.spectralPVM)) is a projection-valued measure on the dual, equivariant in semidirect products. It is the engine of Burger's theorem.
- **The GNS construction for positive-definite functions** ([`gnsRepresentation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#Matrix.PosSemidef.gnsRepresentation)) turns positive-definite functions into unitary coefficients. This is what lets Haagerup approximations and the positive-definite criterion be tested against relative (T).
- **Induction from finite-index subgroups** ([`ContRepresentation.induced`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/Induced.html#ContRepresentation.induced)), built on a coset cocycle. Induction preserves unitarity and almost invariant vectors, which gives finite-index transfer of relative (T).

### Roadmap coverage

Layer 3 is partial. §3.1 is done, including the quantitative ε-close form, the positive-definite criterion and finite-index transfer, though the first two are stated for normal subgroups. §3.2 is done. §3.3 (tracial inclusions) has nothing, and §3.4 has only representation-level spectral gap. Layer 4 is partial. §4.1 is done, including permanence under finite-index overgroups and directed unions, while §§4.2–4.3 are untouched. Layer 7 is partial in a narrow sense. For §7.3 the Sanov instance (free, index 12), ICC of ℤ²⋊G for finite-index and nonamenable G, and factoriality of [L(ℤ²⋊G)](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/Group/SpecialLinear.html#Subgroup.isFactor_groupVonNeumannAlgebra_semidirectProduct_slTwo_of_finiteIndex) are proved, but cost and fundamental groups (§§7.1–7.2) are untouched. Layers 1, 2, 5, 6 and 8–10 have nothing landed. Most also wait on the supplier roadmaps Subfactors, VonNeumannAlgebras, CStarAlgebras and FreeProbability.

## The frontier

- **The rest of §7.3's setup** — essential freeness and ergodicity of the dual action of F_n on 𝕋², and L(ℤ²⋊F_n) ≅ L∞(𝕋²)⋊F_n by Fourier transform. These need VonNeumannAlgebras §V8's crossed products.
- **Spectral gap of actions (§3.4)** — Koopman representations and spectral gap of Bernoulli actions of nonamenable groups. These need VonNeumannAlgebras' Bernoulli shift and OperatorAlgebraDynamics' P₂ criterion. Fullness also waits on tracial ultrapowers.
- **Correspondences and weak containment (Layer 1)** — the entry point for everything tracial, including §§3.3 and 4.2. It is blocked on Subfactors §S1's normal correspondences and on CStarAlgebras' completely positive maps and Stinespring.
- **Tracial relative (T) and relative Haagerup (§§3.3, 4.3)** — these turn the two group theorems into statements about L(ℤ²⋊F_n), and Layers 5–7 need them. They depend on Layer 1 and on Layer 2.1's basic construction.
- **Cost (§7.1)** — treeings, the free-group cost formula C = n and the compression formula. These need Layer 6.2's measured relations and VonNeumannAlgebras §V11's hyperfinite relations.
