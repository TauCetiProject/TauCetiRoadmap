<!--tauceti-status:v1 {"roadmap":"FormalConnectionsOpers","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"relative sheaf form of the ! tensor completion; relative Tate modules, lattices, completed base change and descent (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"symbols, Lie–Rinehart PBW, algebraic Bianchi; sheaf and torsor versions; analytification on fixed models (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"module descent over R((t)) and prestack descent (§3.2); Loc_G(D×) and the torsor comparison (§3.4)","state":"partial"},{"id":"Layer 3A","remaining":"surjectivity of the coset comparison; normalizer quotient Y ⋊ W of §3A.3; root bounds and sheaf quotients of §§3A.4–3A.5; §§3A.6–3A.7","state":"partial"},{"id":"Layer 4","remaining":"opers on torsors with sheaf condition; Kostant slice ≅ adjoint quotient, invariant generators, lower dictionary; gerbe and band for central isogenies","state":"partial"},{"id":"Layer 5","remaining":"gluing the coordinate action over curves (§5.1); universal oper and continuous cotangent (§5.2); √ω for PGL_n (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"Frenkel–Zhu for general reductive G (§6.1); §6.3; deformed affine Springer fibres (§6.4); §6.5","state":"partial"},{"id":"Layer 7","remaining":"freeness and Fun Op(D×) identification (§7.2); λ-brackets (§7.3); §7.4 beyond rank one; Miura Poisson property and W_cl (§7.5)","state":"partial"},{"id":"Layer 8","remaining":"ind-formal presentation (§8.1); the Tate algebroid of §8.2; §§8.3–8.4","state":"partial"}],"readme_sha":"d4094462618b99dcdebc19f07aa406104f2542e57aa412336a5ee0f029ce3557","roadmap":"FormalConnectionsOpers","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: FormalConnectionsOpers

This file documents the status of the FormalConnectionsOpers roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core is in place: formal loop groups as ind-affine fpqc sheaves, the gauge groupoid, the flatness criterion, and oper reduction for `GL_n` and `PGL_n` over fields. Adjoint opers on the trivial torsor are classified by their Drinfeld–Sokolov coordinates. Opers on torsors, the Kostant slice, half of Hamiltonian reduction and the general Frenkel–Zhu theorem remain. Every layer is partial.

### Named results

- **The Drinfeld–Sokolov classification of opers**: for an adjoint root datum, each oper on the trivial torsor is carried by exactly one element of `T(B)N(B)` to `f + Σ qⱼ pⱼ`. The oper groupoid is therefore discrete, and over the punctured disc its classes are the continuous characters of `Fun Op(D×)` ([`operOfCoordsEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Oper/Groupoid.html#IsSl2Triple.operOfCoordsEquivalence), [`operCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Oper/FunctionAlgebra.html#IsSl2Triple.operCharacterEquiv)).
- **Kostant's theorem on root heights**: the number of roots of height `j ≥ 1` is the number of exponents `≥ j` ([`natCard_height_eq_countP_exponents`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Exponents.html#IsSl2Triple.natCard_height_eq_countP_exponents)).
- **Oper reduction for `PGL_n`**: over a field of characteristic zero with nonzero derivation, every connection on the trivial `PGL_n`-torsor is gauge equivalent to an oper ([`exists_isOper_pointGauge_pointOfMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ProjectiveGeneralLinear/Oper/Reduction.html#TauCeti.ProjectiveGeneralLinear.exists_isOper_pointGauge_pointOfMatrix)).
- **The Virasoro relations**: in rank one, `{L_m, L_n} = (m − n) L_(m+n) − ½(m³ − m) δ_(m+n,0)` ([`operPoisson_virasoroFunctional_virasoroFunctional`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ProjectiveGeneralLinear/Oper/Poisson.html#TauCeti.ProjectiveGeneralLinear.operPoisson_virasoroFunctional_virasoroFunctional)).
- **The flatness criterion**: with projective Kähler differentials, zero curvature is the same as preserving brackets of derivations ([`isIntegrable_iff_isFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Integrable.html#TauCeti.ModuleConnection.isIntegrable_iff_isFlat)).

### Notable definitions and infrastructure

- **The gauge groupoid and the isomonodromy groupoid of opers** ([`GaugeGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Groupoid.html#Derivation.GaugeGroupoid), [`OperIsomonodromyGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Oper/Isomonodromy.html#Derivation.OperIsomonodromyGroupoid)). Both have base change and change of group. For `PGL_n` over a field the two are equivalent ([`operIsomonodromyGaugeEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ProjectiveGeneralLinear/Oper/Reduction.html#TauCeti.ProjectiveGeneralLinear.operIsomonodromyGaugeEquivalence)).
- **The Drinfeld–Sokolov reduced algebra** ([`DrinfeldSokolovAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/HamiltonianReduction.html#TauCeti.CurrentAlgebra.DrinfeldSokolovAlgebra)): the coisotropic reduction of the affine Poisson bracket along the level set `f + 𝔟((t))`. Identifying it with `Fun Op(D×)` is the open half of §7.2.
- **`LG` as an ind-affine fpqc sheaf** ([`isSheaf_loopGroup_fpqcTopology`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Sheaf.html#TauCeti.HopfAlgebra.isSheaf_loopGroup_fpqcTopology)).

### Roadmap coverage

- **Layers 1, 3 and 3A are partial, unchanged.** Layer 1 lacks the relative sheaf form of `⊗^!` and all of §1.3. Layer 3 lacks module descent over `R((t))`, `Loc_G(D×)` and the torsor comparison. In Layer 3A the coset comparison is only injective, `Y ⋊ W` is missing, and §§3A.4–3A.7 have barely begun.
- **Layer 2 is partial.** §2.1, the flatness criterion, the Atiyah splitting and the regular horizontal trivialization are done, and connections can now be written with the forms on the left. Still missing: symbols, PBW, an algebraic Bianchi identity, the sheaf and torsor versions, and analytification.
- **Layer 4 is partial.** On the trivial torsor, §4.2 and the adjoint half of §4.4 are done: the coefficient comparison is an equivalence, and regular opers are those with regular coordinates. Lifts along `SL_n → PGL_n` are computed. Still missing: opers on torsors with the sheaf condition, the slice-to-adjoint-quotient isomorphism, invariant generators, the lower dictionary, and the gerbe and band for general isogenies.
- **Layer 5 is partial.** §5.4 is done. §5.2 has its stages, the stage kernels and the classification of characters. Still missing: the universal oper and continuous cotangent, gluing over curves (§5.1), and `√ω` for `PGL_n` (§5.3).
- **Layer 6 is partial.** §6.2 is done. §6.1 holds for `GL_n` and `PGL_n` over fields, and §6.4 has its regular-nilpotent step. §6.3, the rest of §6.4 and §6.5 were not found.
- **Layer 7 is partial.** §7.2 has the level set, the coisotropic constraints and the reduced bracket, but not freeness or the identification with opers. §7.3 lacks λ-brackets. §7.4 is done only in rank one. §7.5 has the Miura transformation, screening kernels and the `PGL₂` kernel theorem, but not the Poisson property or the `W_cl` completion.
- **Layer 8 is partial.** §8.1 holds on the trivial torsor. §8.2 has the infinitesimal lifting of opers and their isomorphisms, but not the Tate algebroid. §§8.3–8.4 were not found.

## The frontier

- **Hamiltonian reduction (§7.2)**: freeness of the `N((t))` action on `f + 𝔟((t))` and the identification of the reduced algebra with `Fun Op(D×)`.
- **The Kostant slice (§4.3)**: the isomorphism of `f + ker(ad e)` with the adjoint quotient, generators in degrees `dᵢ + 1`, the regular locus and the `V^G = V^𝔤` adapter.
- **Miura opers (§7.5)**: the Poisson property of the Miura map, the screening-kernel theorem beyond `PGL₂` and the completed `W_cl`.
- **`Loc_G(D×)` and intrinsic opers (§§3.2, 3.4, 4.1, 4.4)**: module descent over `R((t))`, which needs §1.3's Tate descent; then stackification, opers on torsors and the central-isogeny gerbe.
- **The Frenkel–Zhu theorem (§6.1)**: the general reductive case needs deformed affine Springer fibres (§§6.3–6.4) and torsor triviality over `ℂ((t))` (§6.5).
