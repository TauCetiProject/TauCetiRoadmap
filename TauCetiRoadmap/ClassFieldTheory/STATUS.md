<!--tauceti-status:v1 {"roadmap":"ClassFieldTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"§7.2 the norm character of a quadratic étale algebra; cyclotomicCharacter_artinMap, the unit normalization for every finite ℚ_p-algebra structure","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","remaining":"§11.2 unramifiedness of HK/K outside S_K and the Artin-symbol/relative-norm identity; §11.3 the quadratic character of a quadratic extension","state":"partial"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","remaining":"§13.2 unit-kernel exact sequences, their limit and the idelic description; §13.3 the norm Cl(E) → Cl⁺(F) from a CM quadratic extension","state":"partial"},{"id":"Layer 14","state":"done"}],"readme_sha":"d1a88d6611211bc519972972f43a482ae486b2b2445de68ad3feb9bfe73cb6de","roadmap":"ClassFieldTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ClassFieldTheory

This file documents the status of the ClassFieldTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's headline theorems are proved, from Tate's theorem and the abstract Artin map through local existence to global existence, Kronecker–Weber and Hilbert reciprocity. What remains are targets stated for downstream roadmaps. In Layer 7, the local norm character of a quadratic étale algebra (§7.2) is open, and so is the cyclotomic unit normalization without a compatibility hypothesis. In Layer 11, the change of base field of the ideal-theoretic Artin map (§11.2) and the global quadratic character (§11.3) are open. In Layer 13, the unit kernels of the `f·p^∞` ray class tower (§13.2) and CM norms to the narrow class group (§13.3) are open.

### Named results

- **Tate's theorem** — for a class formation, [`tateIso`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Formation/Tate/Theorem.html#TauCeti.ClassFieldTheory.ClassFormation.tateIso) gives `Ĥ^r(U/V, ℤ) ≃ Ĥ^{r+2}(U/V, A^V)` as the cup product with the fundamental class, in every integer degree.
- **Local existence** — over a local field of characteristic zero, every subgroup of finite index in `Kˣ` is the norm subgroup of a finite abelian extension ([`localAbelianExistence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/LocalExistence/Existence.html#TauCeti.ClassFieldTheory.localAbelianExistence)). For index prime to the residue characteristic it also holds in characteristic `p`.
- **The upper-numbering theorem** — local reciprocity carries `U(K, n)` onto the image of the upper ramification group `G(L/K)^n`, in either characteristic ([`normResidue_map_unitFiltration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/UnitFiltration.html#TauCeti.ClassFieldTheory.normResidue_map_unitFiltration)). Its absolute form on `G_K^ab` is [`map_artinMap_unitFiltration_eq_upper`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/UnitFiltration.html#TauCeti.ClassFieldTheory.map_artinMap_unitFiltration_eq_upper).
- **The global class-field correspondence** — the open subgroups of finite index in `C_K` correspond, with order reversed, to the finite abelian extensions of `K` ([`globalClassFieldCorrespondence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/GlobalExistence/Correspondence.html#TauCeti.ClassFieldTheory.globalClassFieldCorrespondence)).
- **The Kronecker–Weber theorem** — every finite abelian extension of `ℚ` embeds in a cyclotomic field ([`kroneckerWeber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.html#TauCeti.ClassFieldTheory.kroneckerWeber)).

### Notable definitions and infrastructure

- **The global invariant**: [`globalInv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/ClassFormation.html#TauCeti.ClassFieldTheory.globalInv) sums the local invariants of an idele lift after refinement, which avoids the `H³` obstruction to lifting idele classes. With it the idele classes form a class formation, so global reciprocity is an instance of the abstract theory.
- **The profinite completion of `Kˣ` as `G_K^ab`**: in characteristic zero the absolute local Artin map extends to [an isomorphism of topological groups `(Kˣ)^ ≃ G_K^ab`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/LocalExistence/ArtinMap.html#TauCeti.ClassFieldTheory.profiniteCompletionArtinEquiv).
- **The relative norm of fractional ideals**: [`FractionalIdeal.relNorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/FractionalIdeal/RelNorm.html#FractionalIdeal.relNorm) extends `Ideal.relNorm` to invertible fractional ideals. This is the norm `N_{K/F}` on which §11.2 and §13.3 are stated.

### Roadmap coverage

Layers 0–6, 8–10, 12 and 14 are done. Layer 0 includes the Tate–Nakayama theorem and Nakayama–Rim, among them [projective dimension at most one for cohomologically trivial modules](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/NakayamaRim.html#Rep.projective_ker_of_isZero_res). Hilbert reciprocity is the [product formula for Hilbert invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Hilbert/Reciprocity.html#TauCeti.ClassFieldTheory.hilbertProductFormula).

Layer 7 is partial. The README still lists both forms of unit-filtration reciprocity as open, but the index proves them, as above. There is no `cyclotomicCharacter_artinMap`. Per the README, the existing [unit normalization](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/ExplicitCyclotomicSymbol/ArtinMap.html#TauCeti.ClassFieldTheory.localCyclotomicCharacter_artinMap_unit) assumes compatible valuations. Nothing realizes the §7.2 norm character.

Layer 11 is partial. Global reciprocity and its idelic functoriality are proved. Of §11.2, only the relative norm's mapping of `idealsAway S_K` into `idealsAway S` is proved, and §11.3 has not begun.

Layer 13 is partial. Its headline targets are proved, among them the principal ideal theorem and the conductor–discriminant formula. Of §13.2, the [limit isomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerArtinEquiv) and the kernel orders along the tower are proved. §13.3 has not begun.

## The frontier

- **Change of base field for the ideal-theoretic Artin map (§11.2)**: two items remain. Every prime of `K` outside `S_K` must be shown unramified in `HK`, and `(artinHomAway S_K (HK/K) 𝔞)|_H = artinHomAway S (H/F) (N_{K/F} 𝔞)` must be proved. §13.3 depends on this.
- **The local norm character of a quadratic étale algebra (§7.2)**: the reciprocity input exists ([`localArtinMap_quadratic_eq_nontrivial_iff_not_norm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/Quadratic.html#TauCeti.ClassFieldTheory.localArtinMap_quadratic_eq_nontrivial_iff_not_norm)). What remains is the character `η_{L/K}` itself, defined on split, archimedean and characteristic-two algebras, together with its conductor and unramified descriptions.
- **The global quadratic character (§11.3)**: the idele class character `∏_v η_v` of a quadratic extension of number fields is not in the index. That covers its reciprocity, its kernel, its values at unramified primes, its identification with `χ_D` over `ℚ`, and the CM case. The product formula [`apply_globalArtinMap_eq_finsum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/Compatibility.html#TauCeti.ClassFieldTheory.apply_globalArtinMap_eq_finsum) is in place. The character needs §7.2.
- **The unit kernel of the `f·p^∞` ray class tower (§13.2)**: three items remain. They are the exact sequences `1 → (𝓞_L/pⁿ)^×/U_f → Cl_{f pⁿ} → Cl_f → 1`, their limit with `(𝓞_L ⊗ ℤ_p)^×/closure(U_f)`, and the idelic description `ι(u) = globalArtinMap(u_p)⁻¹`.
- **Norms from a CM quadratic extension to the narrow class group (§13.3)**: `Nm : Cl(E) → Cl⁺(F)` is not in the index, and neither are its surjectivity, its image `ker χ_{E/F}` or the parity of `[F : ℚ]`. This item is blocked on §11.2.
