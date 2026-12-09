<!--tauceti-status:v1 {"roadmap":"VStackSheavesAndLisseCategories","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer VS0","remaining":"Artin v-stack definition and stability, smooth descent, exceptional pullback, partial compact support","state":"untouched"},{"id":"Layer VS1","remaining":"ULA and its calculus, formal smoothness and the Jacobian criterion, hyperbolic localization, divisor descent","state":"untouched"},{"id":"Layer VS2","remaining":"SolidAb abelian, solidification reflection, Breen-Deligne, derived Hom computations, solid tensor, VS2.2-VS2.4","state":"partial"},{"id":"Layer VS3","remaining":"lisse coefficient categories, their operations and coefficient comparisons","state":"untouched"},{"id":"Layer VS4","remaining":"Bun_G charts, Newton-stratum equivalences, compact generation","state":"untouched"},{"id":"Layer VS5","remaining":"Bernstein-Zelevinsky duality, Kunneth formulas, ULA via perfect invariants","state":"untouched"}],"readme_sha":"385e47f865442e8b2a135c408127c2cf6ae017f798b96355f609bd472394a0d2","roadmap":"VStackSheavesAndLisseCategories","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: VStackSheavesAndLisseCategories

This file documents the status of the VStackSheavesAndLisseCategories roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only at the base of the solid-coefficient layer, VS2. The structure of free solid modules on profinite sets is done for condensed modules but not yet for complexes, and the category of solid groups is defined with its limits and kernels. Nothing has landed yet toward Artin v-stacks, ULA, lisse categories, the Newton-strata results on `Bun_G`, or duality.

### Named results

- **Free solid modules are products** — for a profinite set `S`, the free solid module `R[S]^solid` is a product of copies of the discrete module `R`, using Nöbeling's theorem that `C(S,ℤ)` is free ([`exists_profiniteSolid_iso_pi`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Free.html#TauCeti.exists_profiniteSolid_iso_pi)).
- **Free solid modules are measures** — `R[S]^solid` is the condensed module `T ↦ Hom_ℤ(C(S,ℤ), C(T,R))` of `R`-valued measures on `S`, functorially in `S` ([`profiniteSolidIsoLocallyConstantIntDual`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Free.html#TauCeti.profiniteSolidIsoLocallyConstantIntDual)). An equivalent description uses the `R`-linear dual of `LocallyConstant S R` ([`profiniteSolidIsoLocallyConstantDual`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/LocallyConstantDual.html#TauCeti.profiniteSolidIsoLocallyConstantDual)).
- **Solidity of free solid modules** — `R[S]^solid` satisfies the solidity predicate ([`isSolid_profiniteSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Discrete.html#Condensed.isSolid_profiniteSolid)). This is deduced from the [solidity of discrete modules](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Discrete.html#CondensedMod.isSolid_of_isDiscrete) and closure under products.
- **A condensed Specker theorem** — a map from the measures on `S` to a discrete condensed module kills every measure that vanishes on some fixed finite set of locally constant functions ([`locallyConstantIntDual_exists_finset_hom_app_eq_zero`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/Discrete.html#TauCeti.locallyConstantIntDual_exists_finset_hom_app_eq_zero)).
- **Solidification on finite sets** — for a finite profinite set `S`, the solidification map `R[S] → R[S]^solid` is an isomorphism ([`isIso_profiniteSolidification_app`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#Condensed.isIso_profiniteSolidification_app)).

### Notable definitions and infrastructure

- **The category of solid groups** — [`SolidAb`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#TauCeti.SolidAb) is the full subcategory of condensed abelian groups that satisfy the solidity predicate. It is [closed under limits](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#CondensedMod.isSolid_limit) and [kernels](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#CondensedMod.isSolid_kernel). It is the carrier for the abelian-category and reflection theorems.
- **Solidity as locality** — solid modules are [exactly the objects local with respect to the solidification maps](https://taucetiproject.org/docs/TauCeti/Condensed/Solid.html#CondensedMod.isSolid_eq_isLocal) `R[S] → R[S]^solid`. This puts the construction of solidification into the setting of a localization.
- **The condensed dual of locally constant functions** — [`locallyConstantDual`](https://taucetiproject.org/docs/TauCeti/Condensed/Solid/LocallyConstantDual.html#TauCeti.locallyConstantDual) is the right Kan extension of free modules on finite sets. It sends the presentation of a profinite set as a limit of finite sets to a limit. This makes it the working model for `R[S]^solid`.

### Roadmap coverage

VS2 is partial, and only within VS2.1. In the milestone on profinite free solid groups, the condensed-module statements are done: the product decomposition, solidity, and the finite-set isomorphism. The derived statement "solid as a complex" and the exact augmented complex from a profinite hypercover have not landed. For the abelian category of solid groups, only the definition and closure under limits and kernels are in place. Nothing has landed for condensed cohomology, the Breen–Deligne resolution, the derived Hom computations, solidification, the solid tensor product, VS2.2–VS2.4, or the layers VS0, VS1, VS3, VS4 and VS5.

## The frontier

- **The abelian category of solid groups** — closure under cokernels, colimits and extensions, the headline `SolidAb.abelian`, and integer products as compact projective generators. Per the roadmap, this needs the derived Hom computations against reals and tori, and through them the Breen–Deligne resolution.
- **Solidification as a reflection** — a left adjoint to the inclusion of `SolidAb`, agreeing with the existing solidification maps on profinite free groups. The locality characterization is a natural starting point. The derived reflection and the solid tensor product come after it.
- **Free solid groups as complexes** — solidity of `ℤ[S]^solid` in the derived sense, and exactness of the augmented complex attached to a profinite hypercover. These need the cohomology of compact condensed spaces.
- **Breen–Deligne resolution and condensed cohomology** — the foundations of VS2.1 are untouched. Both depend on the EnhancedDerivedSheaves supplier, and the resolution also depends on StableHomotopyKTheory.
- **Artin v-stacks** — VS0.1's definition and stability results start the geometric half of the roadmap. They need the small v-stack and cohomological-smoothness interfaces from DiamondsAndVStacks and DiamondSixOperations.
