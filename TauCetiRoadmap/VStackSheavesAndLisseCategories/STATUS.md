<!--tauceti-status:v1 {"roadmap":"VStackSheavesAndLisseCategories","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer VS0","remaining":"Artin v-stack definition and stability, smooth descent, exceptional pullback, partial compact support","state":"untouched"},{"id":"Layer VS1","remaining":"ULA and its calculus, formal smoothness and the Jacobian criterion, hyperbolic localization, divisor descent","state":"untouched"},{"id":"Layer VS2","remaining":"SolidAb abelian, derived reflection, solid tensor, Breen-Deligne, condensed cohomology, closed affine points qc, VS2.2 and VS2.4","state":"partial"},{"id":"Layer VS3","remaining":"lisse coefficient categories, their operations and coefficient comparisons","state":"untouched"},{"id":"Layer VS4","remaining":"Bun_G charts, Newton-stratum equivalences, compact generation","state":"untouched"},{"id":"Layer VS5","remaining":"Bernstein-Zelevinsky duality, Kunneth formulas, ULA via perfect invariants","state":"untouched"}],"readme_sha":"c29efbe42ccd2bfb10db020f5a1ebad3b23549d7f405faf3344dc41ded3cbdee","roadmap":"VStackSheavesAndLisseCategories","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: VStackSheavesAndLisseCategories

This file documents the status of the VStackSheavesAndLisseCategories roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in VS2, the solid-coefficient layer, and VS2 is partial. Free solid modules on profinite sets are described explicitly, solidification exists as a reflection, the qcqs theory of condensed sets is in place, and condensed affine points are defined. The abelian structure of solid groups, everything derived, and all of the geometric layers VS0, VS1 and VS3–VS5 have not begun.

### Named results

- **Solidification as a reflection.** For every ring `R`, the inclusion of solid condensed `R`-modules has a left adjoint whose unit is invertible exactly on solid modules ([`isIso_solidificationAdjunction_unit_app_iff`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Reflection.html#CondensedMod.isIso_solidificationAdjunction_unit_app_iff)). On `R[S]` for profinite `S` it gives the free solid module `R[S]^solid` ([`profiniteFreeSolidificationIso`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Reflection.html#CondensedMod.profiniteFreeSolidificationIso)).
- **Free solid modules are products and measures.** `R[S]^solid` is the condensed module of `R`-valued measures `T ↦ Hom_ℤ(C(S,ℤ), C(T,R))` ([`profiniteSolidIsoLocallyConstantIntDual`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Free.html#TauCeti.profiniteSolidIsoLocallyConstantIntDual)). By Nöbeling's theorem it is a product of copies of the discrete module `R` ([`exists_profiniteSolid_iso_pi`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Free.html#TauCeti.exists_profiniteSolid_iso_pi)).
- **A condensed Specker theorem.** A map from the measures on `S` to a discrete condensed module only sees finitely many locally constant test functions ([`locallyConstantIntDual_exists_finset_hom_app_eq_zero`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Discrete.html#TauCeti.locallyConstantIntDual_exists_finset_hom_app_eq_zero)).
- **Quasicompactness by profinite covers.** A condensed set is quasicompact exactly when a profinite set maps epimorphically onto it ([`isQuasicompact_iff_exists_epi`](https://taucetiproject.org/docs/TauCeti/Condensed/Quasicompact.html#CondensedSet.isQuasicompact_iff_exists_epi)). Filtered colimits of quasiseparated condensed sets along monomorphisms are quasiseparated ([`isQuasiseparated_of_isColimit`](https://taucetiproject.org/docs/TauCeti/Condensed/Quasiseparated.html#CondensedSet.isQuasiseparated_of_isColimit)).
- **Condensed points of affine schemes.** `Spec B ↦ (S ↦ Hom_R(B, A(S)))` turns colimits of algebras into limits of condensed sets ([`preservesLimits_condensedPoints_flip_obj`](https://taucetiproject.org/docs/TauCeti/Condensed/AffinePoints.html#TauCeti.preservesLimits_condensedPoints_flip_obj)). So the equations of a quotient cut out an equalizer, and affine `σ`-space has points `A^σ`.

### Notable definitions and infrastructure

- **Local presentability of condensed modules.** Condensed modules are [locally presentable](https://taucetiproject.org/docs/TauCeti/Condensed/Presentable.html#CondensedMod.isLocallyPresentable), and free modules on compact Hausdorff spaces form a [strong generator](https://taucetiproject.org/docs/TauCeti/Condensed/Presentable.html#CondensedMod.isStrongGenerator_free). Together with the description of solid modules as [local objects](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#CondensedMod.isSolid_eq_isLocal), this is what produces the reflection.
- **The category of solid groups.** [`SolidAb`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#TauCeti.SolidAb) is the full subcategory of solid condensed abelian groups, closed under limits and kernels. It is the home of the abelian-category and tensor theorems still to come.
- **Quasicompact objects of a topos.** [`IsQuasicompact`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Topos/Quasicompact.html#TauCeti.Topos.IsQuasicompact) and its quasiseparated and relative variants are defined through finite effective-epimorphic families. The condensed criteria specialise them.

### Roadmap coverage

VS2 is partial. In VS2.1, the underived structure of profinite free solid groups is done, and so is the underived reflection, including its agreement with the existing solidification maps. Missing in VS2.1:

- closure of solid groups under cokernels, colimits and extensions, and so `SolidAb.abelian`;
- the compact projective generators;
- the derived reflection and the derived form of free solid groups;
- the solid tensor product and internal Hom;
- condensed cohomology, the Breen–Deligne resolution and the derived Hom computations.

The index holds none of these. VS2.3 is done except for two items: compatibility of affine points with filtered colimits of coefficient algebras for finitely presented `B`, and quasicompactness of closed affine points. VS2.2 and VS2.4 are untouched, and so are VS0, VS1, VS3, VS4 and VS5. The index holds no Artin v-stacks, ULA sheaves, lisse categories, Newton strata or Bernstein–Zelevinsky duality.

## The frontier

- **Quasicompactness of closed affine points.** For a quasiseparated `A` and a closed immersion `X → 𝔸^n`, show that `X(A) → A^n` is a quasicompact monomorphism. The equalizer description of quotient points, the [subobject result for epimorphisms](https://taucetiproject.org/docs/TauCeti/Condensed/AffinePoints.html#TauCeti.mono_condensedPoints_map_app_of_epi) and the qcqs criteria are all in place. Filtered-colimit compatibility for finitely presented `B` also remains in VS2.3.
- **The abelian category of solid groups.** This needs closure under cokernels, colimits and extensions, `SolidAb.abelian`, and integer products as compact projective generators. The reflection already gives `SolidAb` colimits by reflecting. What remains is that the inclusion preserves them.
- **Solid tensor and the derived reflection.** This means the closed symmetric monoidal structure for which solidification is monoidal, then its derived form. Light analogues exist in the index, for example the [light closed monoidal reflection](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Monoidal.html#TauCeti.isLightSolid_closed_monoidal_reflection). The roadmap's targets are for `CondensedAb`, and the derived statements depend on EnhancedDerivedSheaves.
- **Condensed cohomology and Breen–Deligne.** These cover the cohomology of compact condensed spaces, the finite-power resolution and the derived Hom computations against reals and tori. Per the roadmap, they depend on EnhancedDerivedSheaves, and the resolution also depends on StableHomotopyKTheory.
- **Artin v-stacks.** VS0.1's definition and stability results open the geometric half. They need the small v-stack and cohomological-smoothness interfaces from DiamondsAndVStacks and DiamondSixOperations.
