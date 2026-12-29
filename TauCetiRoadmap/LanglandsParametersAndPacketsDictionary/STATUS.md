<!--tauceti-status:v1 {"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ᴸG built from the pinned dual group of a reductive G, transition maps between finite forms, the GLₙ Check; blocked on ReductiveGroupsPartII §RG2.5","state":"partial"},{"id":"Layer 1","remaining":"H²(Γ, u) and W; rigid and extended pure inner twists; J_b, B(F,T) and κ in §1.4; §1.1, duality, central characters","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"L-parameters into ᴸG, the Weil–Deligne comparison, general-coefficient parameters, the Buzzard–Gee involution","state":"untouched"},{"id":"Layer 4","remaining":"the four component groups of §4.1 for L-parameters; §4.2 stated for L-parameters rather than cocycles","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Ψ⁺(G) and Ψ(G) as classes of parameters into ᴸG; the component groups and standard embeddings of §6.2","state":"partial"},{"id":"Layer 7","remaining":"formal parameters Ψ(N), Ψ̃(N) and their Satake classes; §7.2 global parameters of classical groups; §7.3 localization","state":"partial"}],"readme_sha":"57e7aee80e1e83d06d01f4f7da87bfd79b0e477734141cc0e9aa55bf7d9960b5","roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: LanglandsParametersAndPacketsDictionary

This file documents the status of the LanglandsParametersAndPacketsDictionary roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except that the L-group is not yet built from the pinned dual group of a reductive group. Layers 1 and 4 are partial. Layer 1 has pure inner twists, the archimedean Kottwitz set and `H¹(Γ, u) = 0`, but not `H²(Γ, u)` or rigid inner twists. Layers 6 and 7 have first pieces; Layers 2, 3 and 5 have not begun.

### Named results

**Vanishing of `H¹(Γ, u)`** — the first Galois cohomology of Kaletha's group u is zero over [every nonarchimedean local field](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/FirstCohomology/Nonarchimedean.html#TauCeti.KalethaGroup.subsingleton_H1_of_isNonarchimedeanLocalField), in any characteristic, and [at every real or complex place](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/FirstCohomology/Archimedean.html#TauCeti.KalethaGroup.subsingleton_H1_completion): half of the second headline.

**The central-twist criterion** — a crossed cocycle into a connected complex reductive group is essentially tempered exactly when [some central twist makes it tempered](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/Reductive.html#TauCeti.reductiveCommHopfAlgProperty.isEssentiallyTempered_iff_exists_isTempered_centralTwist). This is the third headline, for cocycles.

**The complex Kottwitz set** — the Newton map identifies `B(ℂ, G)` with [the conjugacy classes of cocharacters of G](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/KottwitzSet/Basic.html#TauCeti.ClassFieldTheory.WeilGroupComplex.kottwitzSet_newtonPoint_bijective). In general, Galois cohomology is [exactly the set of classes with trivial Newton point](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/AlgebraicCocycle/Cohomology.html#TauCeti.AlgebraicH1.mem_range_ofNonabelianH1_iff).

**Semisimplicity in the L-group is independent of the finite form** — whether `(g, w)` is semisimple [does not depend on the finite quotient used to test it](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Semisimple.html#TauCeti.Langlands.LGroup.isSemisimplePoint_toFiniteForm_iff). This settles §0.4.

**The norm of an Artin symbol** — for a nonarchimedean local field, [`‖Art(x)‖ = |x|⁻¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Norm.html#TauCeti.ClassFieldTheory.coe_weilAbsNormAbelianization_weilArtinMap). This fixes the sign convention for every Weil–Deligne relation.

### Notable definitions and infrastructure

- **The L-group.** [`LGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Basic.html#TauCeti.Langlands.LGroup) is `G(K) ⋊ W` for any affine group with an action. It is a topological group when an open subgroup acts trivially, with functoriality and comparison maps to finite forms.
- **Algebraic 1-cocycles.** [`AlgebraicCocycle`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/AlgebraicCocycle/Basic.html#TauCeti.AlgebraicCocycle) and their classes [`AlgebraicH1`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/AlgebraicCocycle/Cohomology.html#TauCeti.AlgebraicH1) carry the Newton map and the basic subset. Extended pure inner twists over ℝ and ℂ (§1.5) will be built from them.
- **Pure inner twists.** [`PureInnerTwist`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Basic.html#TauCeti.PureInnerTwist) is a groupoid. Each twist has automorphism group `G'(k)`, and the classes [inject into `H¹`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Cohomology.html#TauCeti.PureInnerTwist.isoClassToH1_injective).

### Roadmap coverage

**Layer 0** is partial. §§0.1, 0.2 and 0.4 are done. In §0.3 the L-group is built for any affine group with an action, but not yet from the pinned dual group of a reductive group, and the transition maps between finite forms and the `GLₙ` Check are missing.

**Layer 1** is partial.
- §1.2 is done except for surjectivity onto `H¹` for noncommutative G.
- §1.4 is done for its definitions, the Newton map, the embedding of `H¹` and the case `F = ℂ`. Still missing are `J_b`, `B(F, T) ≅ X_*(T)_Γ`, Kottwitz's Proposition 10.4 and the map κ.
- §1.6 has u and `H¹(Γ, u) = 0`, but neither `H²(Γ, u)` nor W.
- §1.7 has only a [restricted `H¹(N → W, Z → A)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CentralRestriction.html#TauCeti.NonabelianH1.centralRestriction), with its functoriality and inflation–restriction.
- §1.8 has only the ingredients of the `U(1)` Check.
- §§1.1, 1.3, 1.5 and 1.9 are untouched.

**Layer 4** is partial. §4.2 holds for cocycles. §4.1 has a generic [enhancement group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/EnhancementGroup.html#MonoidHom.EnhancementGroup), the rigid `μₙ` example for `GLₙ` and the centralizers of the real norm-one torus, but not the four component groups.

**Layer 6** is partial. The map `ψ ↦ φ_ψ` of §6.1 exists as [restriction along the norm diagonal](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/ArthurRestriction.html#ContinuousMonoidHom.arthurRestriction), together with its Weyl-element Check, but only for continuous homomorphisms and not for `Ψ⁺(G)`. §6.2 has only a sign-group model of `S̄_ψ`.

**Layer 7** is partial. §7.1 has the proof that blocks are [recovered from their twists](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/IsobaricTwists.html#TauCeti.Langlands.isobaricTwists_injective), but formal parameters are not defined, and §§7.2–7.3 are untouched.

**Layers 2, 3 and 5** are untouched: a search finds no relevance, Whittaker data, packets or L-parameter into `ᴸG`.

## The frontier

- **`H²(Γ, u)` and the extension W (§1.6).** The values `ℤ̂`, `ℤ/2` and `0` remain to be computed. With W, the restricted `H¹` of §1.7 specialises to `u → W` and gives rigid inner twists.
- **`ᴸG` of a reductive group (§0.3).** The general L-group still has to be instantiated at the pinned dual group, and the transition maps between finite forms added. This is blocked on ReductiveGroupsPartII §§RG2.5.1–RG2.5.2.
- **Finishing §1.4, then §1.5.** The inner form `J_b`, the torus formula and its `B(ℝ, G_m) ≅ ℤ` Check remain. Then extended pure inner twists over ℝ, with `ℍˣ` as the twist of `GL₂`, can be defined from [`B(ℝ, G)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/KottwitzSet/Basic.html#TauCeti.ClassFieldTheory.WeilGroupReal.KottwitzSet).
- **L-parameters (§3.1).** Continuous semisimple homomorphisms `L_F → ᴸG` over `W_F`, needing relevance (Layer 2). They would carry the twisting criterion and Arthur restriction over to parameters.
- **Formal parameters of `GL_N` (§7.1).** Define `Ψ(N)` and `Ψ̃(N)`, then connect the twist-string recovery to Satake classes through AutomorphicLFunctionsAndLocalFactors §AL.R.4.
