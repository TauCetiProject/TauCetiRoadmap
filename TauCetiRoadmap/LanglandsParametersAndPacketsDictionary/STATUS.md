<!--tauceti-status:v1 {"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ᴸG built from the pinned dual group of a reductive G, transition maps between finite forms, the GLₙ Check; blocked on ReductiveGroupsPartII §RG2.5","state":"partial"},{"id":"Layer 1","remaining":"H²(Γ, u) and the extension W; pure twists onto H¹ for noncommutative G; §1.1, extended pure and rigid inner twists, duality, central characters","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"L-parameters into ᴸG, the Weil–Deligne comparison, general-coefficient parameters, the Buzzard–Gee involution","state":"untouched"},{"id":"Layer 4","remaining":"centralizers and the four component groups of §4.1; §4.2 stated for L-parameters rather than cocycles","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"57e7aee80e1e83d06d01f4f7da87bfd79b0e477734141cc0e9aa55bf7d9960b5","roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: LanglandsParametersAndPacketsDictionary

This file documents the status of the LanglandsParametersAndPacketsDictionary roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except that the L-group is not yet built from the pinned dual group of a reductive group. Layer 1 has pure inner twists and the vanishing of `H¹(Γ, u)` for Kaletha's group, but not `H²(Γ, u)` or any rigidification beyond pure ones. In Layer 4 the twisting criterion for essential temperedness holds for cocycles. Layers 2, 3 and 5–7 have not begun, so the Weil–Deligne comparison, which needs L-parameters, is still out of reach.

### Named results

**Vanishing of `H¹(Γ, u)`** — the first Galois cohomology of [Kaletha's group u](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/Basic.html#TauCeti.KalethaGroup) is zero over [every nonarchimedean local field](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/FirstCohomology/Nonarchimedean.html#TauCeti.KalethaGroup.subsingleton_H1_of_isNonarchimedeanLocalField), in any characteristic, and [at every real or complex place](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/FirstCohomology/Archimedean.html#TauCeti.KalethaGroup.subsingleton_H1_completion). This is half of the roadmap's second headline.

**The central-twist criterion** — a crossed cocycle into a connected complex reductive group, under any action by automorphisms, is essentially tempered exactly when [some central twist makes it tempered](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/Reductive.html#TauCeti.reductiveCommHopfAlgProperty.isEssentiallyTempered_iff_exists_isTempered_centralTwist). This is the roadmap's third headline in cocycle form.

**Semisimplicity in the L-group is independent of the finite form** — whether `(g, w)` is semisimple [does not depend on the finite quotient used to test it](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Semisimple.html#TauCeti.Langlands.LGroup.isSemisimplePoint_toFiniteForm_iff), and semisimplicity [is invariant under conjugation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Semisimple.html#TauCeti.Langlands.LGroup.isSemisimple_conj_iff). Together these settle §0.4.

**The norm of an Artin symbol** — for a nonarchimedean local field, [`‖Art(x)‖ = |x|⁻¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Norm.html#TauCeti.ClassFieldTheory.coe_weilAbsNormAbelianization_weilArtinMap). This fixes the sign convention that every Weil–Deligne relation depends on.

**The Weil–Deligne group inside `W × SL₂(ℂ)`** — `ℂ ⋊ W` [embeds as a closed subgroup](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/WeilDeligneGroup.html#ContinuousMonoidHom.isClosedEmbedding_weilDeligneEmbedding).

### Notable definitions and infrastructure

- **The L-group.** [`LGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Basic.html#TauCeti.Langlands.LGroup) is `G(K) ⋊ W` for any affine group with an action. It [is a topological group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Basic.html#TauCeti.Langlands.LGroup.isTopologicalGroup) when an open subgroup acts trivially, and it has functoriality and comparison maps to finite forms. For the real norm-one torus it is [not a direct product](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/RealNormOneTorus.html#TauCeti.Langlands.RealNormOneTorus.not_nonempty_mulEquiv_prod), as a Check of §0.3 requires.
- **Pure inner twists.** [`PureInnerTwist`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Basic.html#TauCeti.PureInnerTwist) gives a groupoid of triples `(G', ψ, z)` split by `L/k`. Each twist has [automorphism group `G'(k)`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Automorphism.html#TauCeti.PureInnerTwist.autEquiv), and the classes [inject into `H¹(Gal(L/k), G(L))`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/PureInnerTwist/Cohomology.html#TauCeti.PureInnerTwist.isoClassToH1_injective).
- **Tempered cocycles.** [`IsTempered`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/Basic.html#TauCeti.CrossedCocycle.IsTempered) and [`IsEssentiallyTempered`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/Basic.html#TauCeti.CrossedCocycle.IsEssentiallyTempered) are defined for crossed cocycles. For `GLₙ`, temperedness [agrees with Tau Ceti's bounded parameters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/GeneralLinear.html#TauCeti.CrossedCocycle.isTempered_iff_isBoundedParameter).

### Roadmap coverage

**Layer 0** is done except for the dual-group instance. §§0.1–0.2 were already complete, and §0.4 is now done in general form. In §0.3 the topological group and the comparison with finite forms are proved for an arbitrary affine group with an action. Three things remain: building `Ĝ(ℂ) ⋊ W_F` from the pinned dual group of a reductive G, the compatibility of the transition maps between finite forms, and the `GLₙ` Check.

**Layer 1** is partial. §1.2 is done except surjectivity onto `H¹` for noncommutative G and the forgetful map to inner twists. §1.6 has u, formula (3.3) and `H¹(Γ, u) = 0`, but neither `H²(Γ, u)` nor the extension W. §§1.1, 1.3–1.5 and 1.7–1.9 are untouched: a search finds no extended pure or rigid inner twists and no algebraic cocycles of `W_ℝ`.

**Layer 4** is partial. §4.2 holds for cocycles, together with its `GL₁` and `GLₙ` Checks. §4.1 has only the rigid `μₙ` example for `GLₙ` and a generic enhancement group.

**Layers 2, 3 and 5–7** are untouched. A search found no relevance, Whittaker data or packets. It found no L-parameter valued in the new L-group: the existing [condensed `LParameter`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Basic.html#TauCeti.LParameter) is the LanglandsParameterStacks notion that this roadmap compares with rather than restates. A [sign-group model](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ArthurParameter/UnitarySignQuotient.html#TauCeti.UnitarySignQuotient) of `S̄_ψ` for unitary parameters is only an ingredient of §6.2.

## The frontier

- **`ᴸG` of a reductive group (§0.3).** Instantiate the general L-group at the pinned dual group with its Galois action, and add the transition maps between finite forms. This is blocked on ReductiveGroupsPartII §§RG2.5.1–RG2.5.2.
- **`H²(Γ, u)` and the extension W (§1.6).** Compute `ℤ̂`, `ℤ/2` and `0` through Tate's inverse-limit theorem and local duality. Archimedean local Tate duality in degree one [is now available](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Archimedean/Duality.html#TauCeti.ClassFieldTheory.infiniteTatePairing_bijective).
- **Pure inner twists of noncommutative groups (§1.2).** Prove surjectivity onto `H¹` by constructing the twisted form through Galois descent, and add the forgetful map to `H¹(F, G_ad)`.
- **L-parameters (§3.1).** Define continuous, semisimple homomorphisms `L_F → ᴸG` over `W_F`. Semisimplicity and the topology are in place, but relevance (Layer 2) is still missing. After that, the twisting criterion transfers to parameters and the Weil–Deligne comparison of §3.2 becomes statable.
- **Extended pure inner twists (§§1.3–1.5).** These need the basic part of `B(G)`, which now has [basic classes](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/BasicClass.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet.IsBasic), and archimedean algebraic cocycles.
