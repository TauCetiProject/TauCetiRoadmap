<!--tauceti-status:v1 {"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ᴸG built from the pinned dual group of a reductive G, transition maps between finite forms, the GLₙ Check; blocked on ReductiveGroupsPartII §RG2.5","state":"partial"},{"id":"Layer 1","remaining":"nonarchimedean H²(Γ, u) and W; rigid and extended pure inner twists; J_b, B(F,T) and κ in §1.4; §§1.1, 1.9","state":"partial"},{"id":"Layer 2","remaining":"Levi subgroups of ᴸG (§2.1); relevant parabolics and relevant homomorphisms (§§2.3–2.4)","state":"partial"},{"id":"Layer 3","remaining":"L-parameters into ᴸG (§3.1), the Weil–Deligne bijection (§3.2), the Buzzard–Gee involution (§3.4); §3.3 exists only in cocycle form","state":"partial"},{"id":"Layer 4","remaining":"the four component groups of §4.1 for L-parameters; §4.2 stated for L-parameters rather than cocycles","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Ψ⁺(G) and Ψ(G) as classes; S_ψ and S̄_ψ in general; the unitary restriction bijection of §6.2","state":"partial"},{"id":"Layer 7","remaining":"formal parameters Ψ(N), Ψ̃(N) and their Satake classes; Ψ(G) of §7.2 beyond the parity condition; §7.3 localization","state":"partial"}],"readme_sha":"57e7aee80e1e83d06d01f4f7da87bfd79b0e477734141cc0e9aa55bf7d9960b5","roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: LanglandsParametersAndPacketsDictionary

This file documents the status of the LanglandsParametersAndPacketsDictionary roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except that the L-group has not yet been built from the pinned dual group of a reductive group. Layers 1, 2, 4, 6 and 7 are partial. Kaletha's group u now has its cohomology computed at the archimedean places, and the L-group has parabolic subgroups, but relevance is missing. Layer 3 has only a general-coefficient parameter in cocycle form, and Layer 5 has not begun.

### Named results

**The cohomology of Kaletha's group u** — `H¹(Γ, u)` vanishes over [every nonarchimedean local field](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/FirstCohomology/Nonarchimedean.html#TauCeti.KalethaGroup.subsingleton_H1_of_isNonarchimedeanLocalField) and at the archimedean places. Also, [`H²(ℝ, u) ≅ ℤ/2`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/SecondCohomology/Archimedean.html#TauCeti.KalethaGroup.nonempty_H2_real_addEquiv) and `H²` [vanishes at a complex place](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/SecondCohomology/Archimedean.html#NumberField.InfinitePlace.subsingleton_H2_kalethaGroup_completion_of_isComplex). This is the second headline, except for its nonarchimedean `H²`.

**The central-twist criterion** — a crossed cocycle into a connected complex reductive group is essentially tempered exactly when [some central twist makes it tempered](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/Reductive.html#TauCeti.reductiveCommHopfAlgProperty.isEssentiallyTempered_iff_exists_isTempered_centralTwist). This is the third headline, proved for cocycles.

**Standard representatives of parabolics of the L-group** — given a stable self-normalizing Borel subgroup, every parabolic subgroup of `G(k) ⋊ W` is [conjugate to exactly one standard one](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Parabolic/Basic.html#TauCeti.Langlands.LGroup.IsParabolic.existsUnique_conj_inl_smul_eq). The roadmap's examples for `GL₂` and for the [unitary group in three variables](https://taucetiproject.org/docs/TauCeti/Examples/RepresentationTheory/Langlands/LGroup/Parabolic.html#TauCeti.Langlands.LGroup.ParabolicChecks.eq_top_or_exists_conj_eq_of_unitary) are proved.

**The complex Kottwitz set** — the Newton map identifies `B(ℂ, G)` with [the conjugacy classes of cocharacters of G](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/KottwitzSet/Basic.html#TauCeti.ClassFieldTheory.WeilGroupComplex.kottwitzSet_newtonPoint_bijective).

**The standard embedding of a classical L-group** — composing with the [standard embedding](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Classical/StandardEmbedding.html#MonoidHom.standardEmbedding) into `GL_N` is [injective on conjugacy classes](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Classical/StandardEmbedding.html#MonoidHom.conjugacyClass_standardEmbedding_comp_eq_iff), as §6.2 requires.

### Notable definitions and infrastructure

- **The L-group.** [`LGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Basic.html#TauCeti.Langlands.LGroup) is `G(K) ⋊ W` for any affine group with an action, with comparison maps to finite forms, a semisimplicity test and now [parabolic subgroups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Parabolic/Basic.html#TauCeti.Langlands.LGroup.IsParabolic).
- **Pure inner twists.** [`PureInnerTwist`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Basic.html#TauCeti.PureInnerTwist) is a groupoid whose classes inject into `H¹`. Hilbert 90 for `GLₙ`, `SLₙ` and split tori makes [all pure inner twists of `GLₙ` trivial](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Hilbert90.html#TauCeti.PureInnerTwist.nonempty_iso_trivial_generalLinear), and likewise for `SLₙ` and split tori.
- **Algebraic 1-cocycles.** [`AlgebraicCocycle`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/AlgebraicCocycle/Basic.html#TauCeti.AlgebraicCocycle) carries the Newton map. Over ℝ, a [quaternionic cocycle](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/KottwitzSet/Quaternion.html#TauCeti.ClassFieldTheory.WeilGroupReal.stabilizer_quaternionCocycle) has stabilizer `ℍˣ`, which is the input §1.5 needs.

### Roadmap coverage

**Layer 0** is partial: §§0.1, 0.2 and 0.4 are done. §0.3 lacks the L-group of a reductive group built from its pinned dual group, the transition maps between finite forms and the `GLₙ` example.

**Layer 1** is partial.
- §1.2 is done except for surjectivity onto `H¹` for noncommutative G.
- §1.4 has the Kottwitz set, the Newton map, the embedding of `H¹`, the case `F = ℂ` and the `ℍˣ` cocycle. The inner form `J_b`, the torus formula, Kottwitz's Proposition 10.4 and κ are missing.
- §1.6 lacks only the nonarchimedean `H²` and the extension W.
- §1.7 has a restricted `H¹` with inflation–restriction and criteria for finiteness and surjectivity, not yet specialised to `u → W`.
- §1.8 has only the [`U(1)` duality](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/RealNormOneTorus/Duality.html#TauCeti.Langlands.RealNormOneTorus.dualityEquiv).
- §§1.1, 1.3, 1.5 and 1.9 are untouched.

**Layer 2** is partial: §2.2 is done for parabolics, with its examples, but neither §2.1's Levi subgroups nor §§2.3–2.4 (relevance) exist.

**Layer 3** has, through its supplier, [general-coefficient parameters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Basic.html#TauCeti.LParameter) in cocycle form (§3.3). §§3.1, 3.2 and 3.4 are untouched.

**Layer 4** is partial: §4.2 holds for cocycles, including the diagonal `GLₙ` example. §4.1 has an enhancement group but not the four component groups.

**Layer 5** is untouched.

**Layer 6** is partial: Arthur restriction and [`s_ψ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Arthur/Element.html#MonoidHom.arthurElement), with its centrality, exist for homomorphisms. So does the standard embedding. Missing are the classes `Ψ⁺(G)` and `Ψ(G)`, the unitary restriction bijection and the structure of `S_ψ`.

**Layer 7** is partial: §7.1 has twist-string recovery and an ellipticity test, and §7.2 has the [parity condition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ArthurParameter/Parity.html#TauCeti.ArthurParameter.HasParity). Formal parameters are not defined, and §7.3 is untouched.

## The frontier

- **`H²(Γ, u) ≅ ℤ̂` and the extension W (§1.6).** With W, the restricted `H¹` specialises to rigid inner twists (§1.7).
- **Levi subgroups and relevance (§§2.1, 2.3–2.4).** Parabolics and their standard forms exist. Relevance also needs the identification of simple roots along an inner twist, from §1.1, which is untouched.
- **`ᴸG` of a reductive group (§0.3).** The general L-group still has to be instantiated at the pinned dual group. This is blocked on ReductiveGroupsPartII §§RG2.5.1–RG2.5.2.
- **Finishing §1.4, then §1.5.** The inner form `J_b` and `B(F, T) ≅ X_*(T)_Γ` remain. After that, `ℍˣ` can be made an extended pure inner twist of `GL₂` over ℝ.
- **Arthur parameters as classes (§§6.1, 7.1).** Define `Ψ⁺(G)` and the formal parameters `Ψ(N)`. Then carry Arthur restriction, `s_ψ`, the parity condition and twist recovery over to them.
