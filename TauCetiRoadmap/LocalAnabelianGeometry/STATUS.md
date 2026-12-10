<!--tauceti-status:v1 {"roadmap":"LocalAnabelianGeometry","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 and 0.6 are done; the p-adic model (0.1), reciprocity and the transfer (0.3), unit images (0.4) and the logarithm (0.5) are not established here","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"8bb14ea860c69b2e36c4effc58f466598c4e701a852a4abf8f6b20118d30d2c4","roadmap":"LocalAnabelianGeometry","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: LocalAnabelianGeometry

This file documents the status of the LocalAnabelianGeometry roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the six tools in Layer 0 are done: the continuous transfer between topological abelianizations (0.2) and the spanning lemma for open subgroups of units, with automatic continuity of ring homomorphisms (0.6). The rest of Layer 0 (the `p`-adic model, reciprocity and the transfer, the unit filtration in `G_K^ab`, the logarithm) is not established here. The same goes for the group-theoretic constructions of Layer 1, the comparisons with `K`, the Hodge–Tate criteria and the theorems of Mochizuki and Hyeon. The supplied material does not cover those layers, so they cannot be judged from it; this does not mean they are known to be missing.

### Named results

- **Open subgroups of units span** — for a finite extension `K` of `ℚ_p`, any open subgroup of `𝒪_K^×` spans `K` over `ℚ_p` [Mochizuki 1997, Lem. 4.1; Hyeon 2025, Lem. 6.1]. So two `ℚ_p`-algebra homomorphisms out of `K` that agree on it are [equal](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Units/Span.html#TauCeti.algHom_ext_of_eqOn_units). Layer 5 uses this to make the field isomorphism unique ([`TauCeti.span_units_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Units/Span.html#TauCeti.span_units_eq_top)).
- **Automatic continuity** — every ring homomorphism between finite extensions of `ℚ_p` is continuous ([`RingHom.continuous_of_finitePadicExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FiniteExtension/PadicRingHom.html#RingHom.continuous_of_finitePadicExtension)). It is also `ℚ_p`-linear ([`RingHom.comp_algebraMap_of_finitePadicExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FiniteExtension/PadicRingHom.html#RingHom.comp_algebraMap_of_finitePadicExtension)).
- **Transitivity of the continuous transfer** — for `K ≤ H ≤ G` with `K` open of finite index, transferring from `G` to `H` and then to `K` agrees with transferring directly ([`TopologicalAbelianization.map_transfer_transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.map_transfer_transfer)).
- **Naturality of the continuous transfer** — an isomorphism of topological groups carrying `H` onto `H'` intertwines the transfers to `H` and `H'`. This is the transport-of-structure statement the Layer 1 constructions will need ([`TopologicalAbelianization.transfer_topologicalAbelianizationCongr`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.transfer_topologicalAbelianizationCongr)).
- **The transfer followed by inclusion is a power** — composing the transfer with the map `H^ab → G^ab` raises to the `[G : H]`-th power ([`TopologicalAbelianization.map_subtype_transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.map_subtype_transfer)). For commutative `G` the transfer is itself `x ↦ x^{[G : H]}`, which is the roadmap's `ℤ_p ≅ pℤ_p` check.

### Notable definitions and infrastructure

- **The continuous transfer** `G^ab →ₜ* H^ab`, for `H` open of finite index ([`TopologicalAbelianization.transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.transfer)). It feeds reciprocity (0.3), the Kummer sequences of 1.2 and the additive module of 1.4. For normal `H` its image is [invariant](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.smul_transfer) under conjugation by `G ⧸ H`.
- **Promoting ring maps to `ℚ_p`-algebra maps.** A ring homomorphism or isomorphism between finite extensions of `ℚ_p` becomes a [`ℚ_p`-algebra homomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FiniteExtension/PadicRingHom.html#RingHom.toPadicAlgHom) or [isomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FiniteExtension/PadicRingHom.html#RingEquiv.toPadicAlgEquiv). This lets the roadmap treat `K ≃+* K'` and `K ≃ₐ[ℚ_[p]] K'` as the same, as its conventions require.
- **The discrete transfer on normal subgroups.** On a normal subgroup the transfer is the [norm over coset representatives](https://taucetiproject.org/docs/TauCeti/GroupTheory/Transfer/Basic.html#MonoidHom.transfer_apply_of_mem). The topological statements above are derived from this.

### Roadmap coverage

Layer 0 is partial. Items 0.2 and 0.6 are complete. The supplied material does not establish the `p`-adic model of `G_K` (0.1), reciprocity and the transfer (0.3), the images of the unit filtration in `G_K^ab` (0.4), or the kernel, image and `ℤ_p`-linearity of the logarithm on principal units (0.5). Layers 1 through 6 remain unassessed. Nothing for them appears in this window or in earlier reports, so whether any of their milestones already exist in Tau Ceti cannot be judged.

## The frontier

- **Reciprocity and the transfer (0.3)** — prove `Ver(Art_K(x)) = Art_L(x)` for `x ∈ Kˣ` on full abelianizations by passing ClassFieldTheory's finite-level ground-inclusion square to the limit. With 0.2 in place, what remains needs the ClassFieldTheory input (Layers 4 and 7) and the open subgroup `G_L` from FilteredLocalGaloisGroups §2.0.
- **The logarithm on principal units (0.5)** — its kernel is the group of `p`-power roots of unity, it induces `U(K,1) ⊗ ℚ_p ≃ K`, and it is `ℤ_p`-linear on all of `U(K,1)`. The roadmap records the last of these as available only on deep units. The product law comes from ColemanIntegration L0.13.
- **The `p`-adic model of `G_K` (0.1)** — the isomorphism of `G_K` with a fixing subgroup of `Gal(PadicAlgCl p/ℚ_p)`, which the Hodge–Tate layers need. It depends only on Mathlib, Tau Ceti and PadicPeriodRings §1.1.
- **Kummer sequences and Tate modules (1.2)** — the Tate module along a Kummer sequence, with transition maps `x ↦ Ver⁻¹(x^ℓ)`, and the character by which `G` acts. Naturality of the transfer gives its transport-of-structure statement.
- **The additive module `(k^m)_+(G)` (1.4)** — the colimit along transfers of `U(H) ⊗ ℚ_p`. It also needs `P(G)` (1.3) and the `ℤ_p`-linearity of the logarithm from 0.5.
