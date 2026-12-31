<!--tauceti-status:v1 {"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ᴸG built from the pinned dual group of a reductive G, transition maps between finite forms, the GLₙ Check; blocked on ReductiveGroupsPartII §RG2.5","state":"partial"},{"id":"Layer 1","remaining":"nonarchimedean H²(Γ, u) ≅ ℤ̂ and W; rigid twists for u → W; J_b, B(F,T) and κ in §1.4; §§1.1, 1.3, 1.5, 1.9; the §1.8 pairing","state":"partial"},{"id":"Layer 2","remaining":"Levi subgroups of ᴸG (§2.1); relevant parabolics and relevant homomorphisms (§§2.3–2.4)","state":"partial"},{"id":"Layer 3","remaining":"relevant subsets Φ(G') in §3.1; the Weil–Deligne bijection (§3.2); descent of the Buzzard–Gee involution to parameter classes (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"the four component groups of §4.1 (only a general enhancement group exists); §4.2's criterion stated for parameters rather than cocycles","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.2: the unitary restriction bijection and the structure of S_ψ and S̄_ψ","state":"partial"},{"id":"Layer 7","remaining":"formal parameters Ψ(N), Ψ̃(N) with cuspidal constituents and their Satake classes; Ψ(G) of §7.2 beyond parity; §7.3 localization","state":"partial"}],"readme_sha":"57e7aee80e1e83d06d01f4f7da87bfd79b0e477734141cc0e9aa55bf7d9960b5","roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: LanglandsParametersAndPacketsDictionary

This file documents the status of the LanglandsParametersAndPacketsDictionary roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for the L-group of a reductive group built from its pinned dual group. §6.1, the definition of local Arthur parameters and their Langlands parameters, is now done. Layers 1–4, 6 and 7 are otherwise partial. Rigid inner twists exist but are not yet attached to Kaletha's group u, and relevance is missing. Layer 5 has not begun.

### Named results

**Tempered parameters as Arthur parameters** — up to conjugation, [tempered Langlands parameters are the bounded Arthur parameters trivial on the Arthur `SL₂`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Arthur/Parameter/Class.html#TauCeti.Langlands.AdmissibleParameterClass.temperedEquiv), and the associated Langlands parameter of such a class is the one it came from (TauCeti#74024).

**The cohomology of Kaletha's group u** — `H¹(Γ, u)` vanishes over [every nonarchimedean local field](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/FirstCohomology/Nonarchimedean.html#TauCeti.KalethaGroup.subsingleton_H1_of_isNonarchimedeanLocalField) and at the infinite places, and [`H²(ℝ, u) ≅ ℤ/2`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/SecondCohomology/Archimedean.html#TauCeti.KalethaGroup.nonempty_H2_real_addEquiv). In the nonarchimedean case, only the finite levels have their `H²` computed, as [`ℤ/n`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/KalethaGroup/SecondCohomology/Level.html#TauCeti.KalethaGroup.levelInvariant).

**Rigid inner twists and restricted cohomology** — isomorphism classes of rigid inner twists [embed in `H¹(N → W, Z → G)`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RigidInnerTwist/Cohomology.html#TauCeti.RigidInnerTwist.isoClassToH1_injective), and [fill it](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RigidInnerTwist/Cohomology.html#TauCeti.RigidInnerTwist.isoClassToH1_bijective) for commutative G. This holds for any extension W of the Galois group.

**The central-twist criterion** — a crossed cocycle into a connected complex reductive group is essentially tempered exactly when [some central twist makes it tempered](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Tempered/Reductive.html#TauCeti.reductiveCommHopfAlgProperty.isEssentiallyTempered_iff_exists_isTempered_centralTwist). This is the third headline, in cocycle form.

**Standard representatives of parabolics of the L-group** — given a stable Borel subgroup, every parabolic subgroup of `G(k) ⋊ W` is [conjugate to exactly one standard one](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Parabolic/Basic.html#TauCeti.Langlands.LGroup.IsParabolic.existsUnique_conj_inl_smul_eq).

### Notable definitions and infrastructure

- **The L-group.** [`LGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/Basic.html#TauCeti.Langlands.LGroup) is `G(K) ⋊ W` for any affine group with an action. With its finite forms, semisimple elements and parabolics, later layers can be stated before the reductive dual group arrives.
- **Admissible parameters.** An [`AdmissibleParameter`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/AdmissibleParameter/Basic.html#TauCeti.Langlands.AdmissibleParameter) is a continuous homomorphism from `W × SL₂` over W, semisimple on W, algebraic on `SL₂` and with finite image on inertia. This is §3.1's L-parameter. With [enhanced parameters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/AdmissibleParameter/Enhanced.html#TauCeti.Langlands.EnhancedParameter) `(φ, χ)` and Arthur parameters, it is the parameter side of Layers 4–6.
- **Algebraic 1-cocycles.** [`AlgebraicCocycle`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/AlgebraicCocycle/Basic.html#TauCeti.AlgebraicCocycle) carries the Newton map. It gives the Kottwitz set at both archimedean places, including [`B(ℂ, G)` as cocharacter classes](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/KottwitzSet/Basic.html#TauCeti.ClassFieldTheory.WeilGroupComplex.kottwitzSet_newtonPoint_bijective).

### Roadmap coverage

- **Layer 0** is done except §0.3's reductive L-group, its transition maps and the `GLₙ` example.
- **Layer 1** is partial.
  - §1.2 is done except for surjectivity onto `H¹` for noncommutative G.
  - §1.4 lacks `J_b`, the torus formula and κ.
  - §1.6 lacks the nonarchimedean limit `ℤ̂` and W.
  - §1.7 is done for a general extension, but not for `u → W`.
  - §1.8 has Kaletha's Fact 4.1 and the `U(1)` duality.
  - §§1.1, 1.3, 1.5 and 1.9 are untouched.
- **Layer 2** has §2.2 only.
- **Layer 3** has §3.1, without the relevant subsets `Φ(G')`. It also has §3.3 in cocycle form, and the [Buzzard–Gee element](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/RealInvolution.html#MonoidHom.realInvolution) `A(i, i) r(j)`, which squares to 1 and passes the `GL₁` Check. Not established here are §3.2's bijection and the descent of §3.4 to classes.
- **Layer 4** has §4.2 for cocycles and an enhancement group (centralizer modulo identity component and centre). The four component groups of §4.1 are not defined as such.
- **Layer 5** is untouched: there are no Whittaker data, assignments or packets.
- **Layer 6** has §6.1, `s_ψ` and the standard embedding. The unitary restriction bijection and the structure of `S_ψ` (§6.2) remain.
- **Layer 7** has twist recovery, ellipticity, the parity condition, determinants, and strong multiplicity one for finite-order Hecke blocks. `Ψ(N)` with cuspidal constituents and §7.3 are missing.

## The frontier

- **`H²(Γ, u) ≅ ℤ̂` and the extension W (§1.6).** The finite levels are done; the limit and the extension remain. Then rigid inner twists and the `SL₂` Checks can be specialised to `u → W` (§1.7).
- **Levi subgroups and relevance (§§2.1, 2.3–2.4).** These would give `Φ(G')` in §3.1 and are needed by Layer 5's assignments. They also need §1.1's identification of L-groups along an inner twist, which is untouched.
- **`ᴸG` of a reductive group (§0.3).** Instantiating the general L-group at the pinned dual group is blocked on ReductiveGroupsPartII §§RG2.5.1–RG2.5.2.
- **Finishing §1.4, then §1.5.** The inner form `J_b`, `B(F, T) ≅ X_*(T)_Γ` and κ remain. After that, `ℍˣ` can be made an extended pure inner twist of `GL₂` over ℝ.
- **Formal global parameters (§7.1).** Determinants and Satake spectra exist for abstract labelled blocks. The next step is to define `Ψ(N)` and `Ψ̃(N)` with cuspidal constituents, which needs the automorphic suppliers named in §7.1.
