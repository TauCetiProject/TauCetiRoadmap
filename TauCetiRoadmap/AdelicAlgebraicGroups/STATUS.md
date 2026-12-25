<!--tauceti-status:v1 {"roadmap":"AdelicAlgebraicGroups","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"isomorphism of models after enlarging S, reductive S-integral models, G_m/GL_n restricted-product forms, reductive unimodularity, lattice stabilizers","state":"partial"},{"id":"Layer 2","remaining":"split centre A_G, parabolic modulus, rational quotient measures, gauge-form Haar measures, Tamagawa measures","state":"partial"},{"id":"Layer 3","remaining":"reduction theory: parabolics, Siegel sets, class-number finiteness, finite volume, general component decomposition","state":"partial"},{"id":"Layer 4","remaining":"weak approximation, strong approximation for simply connected groups, double cosets, Hecke maps","state":"partial"},{"id":"Layer 5","remaining":"GL1 quotient and logarithmic torus, adelic identification of the GL2/Q level space, definite quaternion groups","state":"partial"}],"readme_sha":"81e7c9f101cd440eb89c0c19a8e7d72236ef2bc27174294bac486f6fb1480c33","roadmap":"AdelicAlgebraicGroups","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: AdelicAlgebraicGroups

This file documents the status of the AdelicAlgebraicGroups roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the measure theory of restricted products, adeles and ideles, is done. Layers 1 to 5 are all partial. Adelic points now have integral models, global integral points, product levels, and a restricted-product comparison that does not depend on the model. Arithmetic groups, neat levels, strong approximation for `SLₙ` and the `GL₂/ℚ` decomposition have all landed. Reduction theory, Tamagawa measures, weak approximation and Hecke maps have not begun.

### Named results

**Adelic points as a restricted product.** For an integral model away from `S`, taking local components is an isomorphism of topological groups [`G(𝔸_{F,f}) ≃ Πʳ v, [G(F_v), B_v]`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/RestrictedProduct.html#TauCeti.IntegralModel.SIntegerModel.restrictedProductContinuousMulEquiv) (Conrad, Theorem 3.6). Two models give [the same comparison up to the canonical identification](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/RestrictedProduct/Independence.html#TauCeti.IntegralModel.SIntegerModel.restrictedProductContinuousMulEquiv_trans_restrictedProductCongrContinuousMulEquiv).

**Strong approximation for `SLₙ`.** `SLₙ(K)SLₙ(K_S)` is [dense in the adelic points for every set `S` of finite places](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/StrongApproximation/SpecialLinear.html#TauCeti.AdelicPoints.hasStrongApproximation_specialLinear). Strong approximation with respect to the infinite places makes [every class set `G(K)\G(𝔸_{K,f})/U` a point](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/StrongApproximation/Basic.html#TauCeti.AdelicPoints.HasStrongApproximation.subsingleton_doubleCosetQuotient).

**Neat levels exist.** Every compact open level of a finite-type group [contains a neat normal level of finite index](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/NeatLevel/OnePrime.html#TauCeti.AdelicPoints.exists_isNeatLevel_le). Every arithmetic subgroup [contains a neat congruence subgroup of finite index](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/NeatLevel/OnePrime.html#TauCeti.AdelicPoints.exists_isNeatLevel_le_of_commensurable).

**The `GL₂/ℚ` level space as quotients of the upper half-plane.** `GL₂(ℚ)^+\(ℍ × GL₂(𝔸_f)/U)` is [homeomorphic to a disjoint union of quotients `Γ_{g,U}\ℍ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AdelicComponentGroup/LevelSpace.html#TauCeti.AdelicExamples.GL2.componentHomeomorph), one for each class in [`𝔸_f^×/ℚ_{>0} det U`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AdelicComponentGroup/Components.html#TauCeti.AdelicExamples.GL2.componentsEquiv). At level `K(N)` there are `φ(N)` components, each a quotient by `Γ(N)`.

**The covolume of a number field in its adeles.** For the normalized Haar measure, every fundamental domain of `K` in `𝔸_K` has [volume `|d_K|^{1/2}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/SelfDualHaar.html#MeasureTheory.IsAddFundamentalDomain.adeleHaar_eq).

### Notable definitions and infrastructure

- [Global integral points `Γ(M,S)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/GlobalPoints.html#TauCeti.IntegralModel.SIntegerModel.globalPoints) of an integral model, characterized by local integrality. They make [`S`-arithmetic subgroups](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/SArithmetic.html#TauCeti.AdelicPoints.IsSArithmetic) definable, and [the choice of model does not matter](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/SArithmetic.html#TauCeti.IntegralModel.SIntegerModel.commensurable_globalPoints).
- [The level groups `Γ_{x,U} = G(K) ∩ xUx⁻¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/LevelArithmetic.html#TauCeti.AdelicPoints.levelArithmetic). They are [mutually commensurable](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/LevelArithmetic.html#TauCeti.AdelicPoints.commensurable_levelArithmetic) and arithmetic, and the [neat-level predicate](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/NeatLevel/Basic.html#TauCeti.AdelicPoints.IsNeatLevel) is stated on them.
- [The invariant top-form line `ω_G`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Cotangent/TopForm.html#TauCeti.Bialgebra.TopFormLine). It has rank one and commutes with base change through the canonical map, and right translation acts on it by `det(Ad g)⁻¹`. Gauge forms will live here.

### Roadmap coverage

**Layer 0** is done.

**Layer 1** is partial. Present:
- adelic points and the discreteness of rational points
- integral models, including over the Dedekind base itself
- global integral points
- the restricted-product comparison and its independence of the model
- product levels on both sides of every compact open subgroup
- commensurability of compact open subgroups
- restriction of scalars

Not found:
- the isomorphism of two models after enlarging `S` (only the [eventual equality of their local points](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/RestrictedProduct/Independence.html#TauCeti.IntegralModel.SIntegerModel.eventually_level_eq) is present)
- reductive models over `S`-integers (reductive models over a local ring exist)
- the restricted-product forms of the `𝔾ₘ` and `GLₙ` comparisons
- reductive unimodularity
- lattice stabilizers

**Layer 2** is partial. Present:
- `a_G`, `H_G` and `G(𝔸)^1`
- the [free character lattice](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/CharacterLattice/Finite.html#TauCeti.CommHopfAlgCat.free_additive_groupLike)
- the top-form line

Missing: the split centre `A_G`, the parabolic modulus, rational quotient measures, Haar measures of gauge forms and Tamagawa measures.

**Layer 3** is partial. It has `S`-arithmetic subgroups with model independence, and the level groups. It lacks all of reduction theory: parabolics, Siegel sets, class-number finiteness, finite volume and the general component decomposition.

**Layer 4** is partial. Neat levels, the one-prime criterion and their existence are done. Strong approximation is defined and proved for `SLₙ` and `𝔾ₐ`. Weak approximation, strong approximation for simply connected groups, double cosets and Hecke maps are missing.

**Layer 5** is partial. It has:
- the `GL₂/ℚ` components and principal levels
- the arithmeticity of the `GL₂` component groups
- the unit lattice at an open level

It lacks the `GL₁` quotient, logarithmic tori and definite quaternion groups.

## The frontier

- **The adelic `GL₂/ℚ` quotient.** Identify the level-space model with the double quotient `GL₂(ℚ)\GL₂(𝔸)/ℝ^× SO(2) U`, sending `[(g_∞, g_f)]` to `[(g_∞·i, g_f)]`. The component decomposition on the model side is done.
- **Class numbers and the general component decomposition.** Prove that `G(F)\G(𝔸_f)/U` is finite. Then decompose `G(F)\G(𝔸)/U` into `⊔ Γ_{x_i,U}\G(F_∞)`, using the level groups now present.
- **Weak approximation.** Define the density predicate and prove it for `GLₙ`, `SLₙ` and split tori. Nothing for it is in the tree yet.
- **The split centre.** Build `A_G` from the free character lattice and prove `G(𝔸) = G(𝔸)^1 × A_G(ℝ)^0`.
- **Gauge forms and their local Haar measures.** Attach a Haar measure on `G(F_v)` to a nonzero vector of `ω_G`. This is the next step towards the Tamagawa measure.
