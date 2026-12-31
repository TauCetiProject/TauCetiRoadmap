<!--tauceti-status:v1 {"roadmap":"FactorRigidity","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"joint representations, the correspondence of a normal CP map, and weak containment of correspondences","state":"untouched"},{"id":"Layer 2","remaining":"the general tracial basic construction, relative amenability and the localization lemma","state":"untouched"},{"id":"Layer 3","remaining":"§3.3 correspondence criterion, L(Λ) ⊆ L(Γ) comparison and corners; §3.4 Koopman and Bernoulli spectral gap and fullness","state":"partial"},{"id":"Layer 4","remaining":"Γ Haagerup ⇒ L(Γ) Haagerup via Fourier multipliers, §4.2 permanence, and relative Haagerup approximation (§4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"cost and fundamental groups (§§7.1–7.2); L(ℤ²⋊F_n) ≅ L∞(𝕋²)⋊F_n for §7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"solidity of L(F_n) and primeness, which Suggested.lean states","state":"untouched"}],"readme_sha":"d3f9519fd14785258d0a0678fbb5d695fa7fb030aae1abffa2ff68a47f244be7","roadmap":"FactorRigidity","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: FactorRigidity

This file documents the status of the FactorRigidity roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both of the roadmap's group-theoretic end theorems are proved in full: Burger's theorem on (ℤ²⋊G, ℤ²) and Haagerup's theorem for free groups of every rank. §§3.1–3.2 and §4.1 are complete. The tracial halves of Layers 3 and 4 have begun, with relative property (T) and the Haagerup property for algebras and their incompatibility. Spectral gap of actions, fullness and relative Haagerup approximation have not begun. Layers 1–2, 5–6 and 8–10 have nothing, and Layer 7 has only the inputs to §7.3.

### Named results

**Burger's theorem** — for a subgroup G ≤ SL₂(ℤ), the pair (ℤ²⋊G, ℤ²) has relative property (T) exactly when G is not amenable ([`relativePropertyT_inl_iff_not_amenable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#Subgroup.relativePropertyT_inl_iff_not_amenable)). The case G = SL₂(ℤ) is the [Kazhdan–Margulis theorem](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#TauCeti.relativePropertyT_inl_slTwo).

**Haagerup's theorem** — the free group on any set of generators has the Haagerup property ([`hasHaagerupProperty_freeGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/FreeGroup.html#TauCeti.hasHaagerupProperty_freeGroup)).

**Rigidity is compactness under Haagerup approximation** — in a tracial algebra with Haagerup approximation, a subalgebra has relative property (T) exactly when the GNS image of its unit ball is totally bounded ([`relativePropertyT_iff_totallyBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/PropertyT.html#VonNeumannAlgebra.HasHaagerupApproximation.relativePropertyT_iff_totallyBounded)). So an infinite orthonormal family in that image [obstructs Haagerup approximation](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/PropertyT.html#VonNeumannAlgebra.RelativePropertyT.not_hasHaagerupApproximation_of_orthonormal). This is the algebra-level form of the group fact that [rigid subgroups of Haagerup groups are finite](https://taucetiproject.org/docs/TauCeti/GroupTheory/HaagerupProperty/PropertyT.html#TauCeti.HasHaagerupProperty.finite_of_relativePropertyT).

**Ergodicity of the dual action on the torus** — every finite-index or [nonamenable subgroup of SL₂(ℤ)](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ToralEndomorphism/GeneralLinearGroup.html#Subgroup.ergodicSMul_map_toGL_map_inverseTranspose_unitAddTorus_of_not_amenable) acts ergodically on 𝕋² by x ↦ (g⁻¹)ᵀx. This comes from a [Fourier criterion](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ToralEndomorphism/GeneralLinearGroup.html#Subgroup.ergodicSMul_unitAddTorus_iff): a subgroup acts ergodically iff every nonzero frequency has an infinite orbit.

**The P₂ criterion** (Hulanicki–Reiter) — a discrete group is amenable exactly when ℓ²(G) has almost invariant vectors ([`amenable_iff_hasAlmostInvariantVectors_count_leftRegular`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LeftRegular/Amenable.html#MeasureTheory.Measure.amenable_iff_hasAlmostInvariantVectors_count_leftRegular)). So the regular representation of a nonamenable group has spectral gap.

### Notable definitions and infrastructure

- **Tracial relative property (T)** ([`VonNeumannAlgebra.RelativePropertyT`](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/PropertyT.html#VonNeumannAlgebra.RelativePropertyT)) is defined through completely positive maps and their GNS implementers. It has finite-set and net criteria, and it [persists through expected inclusions](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/PropertyT.html#VonNeumannAlgebra.RelativePropertyT.map), as §3.3 asks.
- **Haagerup approximants** ([`IsHaagerupApproximant`](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/HaagerupProperty.html#VonNeumannAlgebra.IsHaagerupApproximant)) are normal subunital CP maps that decrease τ and act compactly on L². Their diagonal coefficients vanish at infinity along orthonormal families. That is what gives [L(Γ) Haagerup ⇒ Γ Haagerup](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/Group/HaagerupProperty.html#TauCeti.hasHaagerupProperty_of_groupVonNeumannAlgebra).
- **Spectral gap of a unitary representation** ([`ContRepresentation.HasSpectralGap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/SpectralGap.html#ContRepresentation.HasSpectralGap)) is defined on the complement of the invariant vectors. Koopman and Bernoulli spectral gap will build on it.

### Roadmap coverage

- **Layer 3** is partial. §§3.1–3.2 are done, though the quantitative and positive-definite forms of §3.1 are stated for normal subgroups. §3.3 has the definition, its finite and net criteria, monotonicity, persistence through expected inclusions and the ℂ1 check. It lacks the correspondence criterion, the comparison of Λ ≤ Γ with L(Λ) ⊆ L(Γ), and corner transfer. §3.4 has spectral gap of representations and the P₂ criterion, but no Koopman or Bernoulli spectral gap and no fullness.
- **Layer 4** is partial. §4.1 is done. §4.2 has the definition, the M_n(ℂ) and identity checks, the compactness obstruction from rigidity, and the direction L(Γ) ⇒ Γ. The converse Γ ⇒ L(Γ) by Fourier multipliers, the L(F₂) example and the permanence properties are missing. §4.3 is untouched.
- **Layer 7** is partial. For §7.3, the Sanov instance, ICC and factoriality of L(ℤ²⋊G), and now ergodicity and essential freeness of the torus action are proved. The crossed-product identification, cost (§7.1) and fundamental groups (§7.2) are untouched.
- **Layers 1, 2, 5, 6 and 8–10** have nothing landed. Searching the index finds no correspondences, tracial basic construction, relative amenability, intertwining, Cartan pairs, cost, malleable deformations or solidity.

## The frontier

- **Γ has Haagerup iff L(Γ) does (§4.2)** — only the direction Γ ⇒ L(Γ) remains. It needs Fourier multipliers u_g ↦ φ(g)u_g on L(Γ) as normal CP maps with compact implementers when φ is c₀. Then L(F₂) follows from Haagerup's theorem.
- **Group rigidity versus algebra rigidity (§3.3)** — prove that Λ has relative (T) in Γ iff L(Λ) ⊆ L(Γ) is rigid, which would make L(ℤ²) rigid in L(ℤ²⋊G) by Burger's theorem.
- **The crossed-product identification (§7.3)** — with ergodicity and freeness in place, what remains is L(ℤ²⋊F_n) ≅ L∞(𝕋²)⋊F_n by Fourier transform. It needs VonNeumannAlgebras §V8's crossed products.
- **Spectral gap of actions (§3.4)** — the Koopman representation on L²(M)⊖ℂ1, the finite-cylinder decomposition, and spectral gap of Bernoulli actions of nonamenable groups. These wait on VonNeumannAlgebras' Bernoulli shift, and fullness waits on tracial ultrapowers.
- **Correspondences and weak containment (Layer 1)** — this is the entry point for §3.3's correspondence criterion, relative amenability and §4.3. It is blocked on Subfactors §S1's normal correspondences.
