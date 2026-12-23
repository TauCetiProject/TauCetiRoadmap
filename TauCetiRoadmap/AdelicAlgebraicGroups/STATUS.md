<!--tauceti-status:v1 {"roadmap":"AdelicAlgebraicGroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"global integral points, model independence and uniqueness, reductive models, G_a/GL_n comparisons, reductive unimodularity, product levels for G(A_f)","state":"partial"},{"id":"Layer 2","remaining":"free character lattice, split centre A_G, parabolic modulus, rational quotient measures, gauge forms and Tamagawa normalization","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"neat levels and the one-prime criterion, weak and strong approximation, double cosets, Hecke maps","state":"partial"},{"id":"Layer 5","remaining":"GL1 quotient and logarithmic torus, GL2/Q component decomposition, definite quaternion groups","state":"partial"}],"readme_sha":"81e7c9f101cd440eb89c0c19a8e7d72236ef2bc27174294bac486f6fb1480c33","roadmap":"AdelicAlgebraicGroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AdelicAlgebraicGroups

This file documents the status of the AdelicAlgebraicGroups roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: the measure theory of restricted products, adeles and ideles. Adelic points (Layer 1) now have integral models, restriction of scalars and the restricted-product comparison. Their global integral points, model independence and reductive models are still missing. Layers 2, 4 and 5 are partial. Reduction theory (Layer 3), approximation, Hecke maps and the level-quotient decompositions have not begun.

### Named results

**Adelic points as a restricted product** — for an integral model away from `S`, taking local components is an isomorphism of topological groups [`G(𝔸_{F,f}) ≃ Πʳ v, [G(F_v), B_v]`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/RestrictedProduct.html#TauCeti.IntegralModel.SIntegerModel.restrictedProductContinuousMulEquiv). Here `B_v` is the group of integral points outside `S` (Conrad, Theorem 3.6).

**The covolume of a number field in its adeles** — for the normalized Haar measure, every fundamental domain of `K` in `𝔸_K` has [volume `|d_K|^{1/2}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/SelfDualHaar.html#MeasureTheory.IsAddFundamentalDomain.adeleHaar_eq). For the self-dual measure the volume is [one](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/SelfDualHaar.html#MeasureTheory.IsAddFundamentalDomain.adeleSelfDualHaar_eq_one).

**The idele measure through convergence factors** — the normalized idele measure is [the archimedean measure times the restricted product of the local form measures `|dx/x|_v`, each corrected by `(1 − N v⁻¹)⁻¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.html#TauCeti.GlobalNumberFields.ideleHaar_eq_map_prod_restrictedHaar_unitsFormMeasure). These factors are [forced at almost every place](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Units/Haar/FormMeasure.html#TauCeti.FiniteAdeleRing.eventually_smul_unitsFormMeasure_eq_one_iff).

**The kernel of the Harish-Chandra map** — the map `H_G : G(𝔸_K) → a_G`, built from the idele norms of rational characters, [has kernel the norm-one subgroup `G(𝔸)^1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/HarishChandra.html#TauCeti.AdelicPoints.ker_harishChandra).

**Arithmeticity of the `GL₂` component groups** — for compact open `U`, the group `Γ_{g,U} = GL₂(ℚ)^+ ∩ gUg⁻¹` is [commensurable with `SL₂(ℤ)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AdelicComponentGroup/Arithmetic.html#TauCeti.AdelicExamples.GL2.commensurable_componentGroup).

### Notable definitions and infrastructure

- [Integral models over `S`-integers](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/IntegralModel.html#TauCeti.IntegralModel.SIntegerModel). They [exist for every finitely generated Hopf algebra](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/IntegralModel.html#TauCeti.IntegralModel.SIntegerModel.exists_finset_nonempty), and their local points are the restricting subgroups in the comparison above.
- [Restriction of scalars on adelic points](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/WeilRestriction.html#TauCeti.Algebra.WeilRestriction.adelicPointsContinuousMulEquiv), `(Res_{E/F} G)(𝔸_F) ≃ G(𝔸_E)` as topological groups.
- [Adelically neat points](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Neat.html#TauCeti.AdelicPoints.IsAdelicallyNeat), following Boxer–Calegari–Gee–Pilloni, on top of [neat points of an affine group](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/NeatPoint.html#TauCeti.HopfAlgebra.IsNeatPoint). Adelic neatness [can be certified at one place](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Neat.html#TauCeti.AdelicPoints.IsAdelicallyNeat.of_isNeat), and for a rational point it [gives ordinary neatness](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Neat.html#TauCeti.AdelicPoints.IsAdelicallyNeat.isNeat_of_finiteDiagonal).

### Roadmap coverage

**Layer 0** is done. It covers the adelic and idelic measures, Fubini and the convergence factors.

**Layer 1** is partial. Present:
- adelic points and the discreteness of rational points
- the centre `Z(𝔸)`
- integral models and their existence
- the finite adelic restricted-product comparison
- splitting off finitely many places
- restriction of scalars
- triviality of the modular character on compact and central elements

Not found in the tree:
- global integral points `Γ(M,S)`
- independence of the comparison from the model
- uniqueness of models and reductive models
- the `G_a` and `GL_n` adelic comparisons
- reductive unimodularity
- lattice stabilizers
- product levels for `G(𝔸_f)`. The abstract statement for restricted products, [every compact open subgroup contains a product level](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/RestrictedProduct/ProductLevel.html#TauCeti.exists_compactOpen_product_le), is present.

**Layer 2** is partial. It has rational characters with their Galois description, `a_G`, `H_G`, [`G(𝔸)^1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/NormOne.html#TauCeti.AdelicPoints.normOne), unimodularity forced by finite covolume. It lacks the free character lattice, the split centre, the parabolic modulus, rational quotient measures, gauge forms and Tamagawa measures.

**Layer 3** is untouched.

**Layer 4** is partial. It has neat and adelically neat points and the torsion-free congruence ball. It lacks the README's neat levels, the one-prime criterion, approximation, double cosets and Hecke maps.

**Layer 5** is partial. It has:
- the `GL₂` congruence levels and component groups
- `GL₂(ℝ)/ℝ^× SO(2) ≃ ℂ ∖ ℝ`
- the [rank `r₁ + r₂ − 1` unit lattice at an open level](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/LevelUnits.html#TauCeti.finrank_unitLogLattice_levelUnits)

It lacks the `GL₁` and `GL₂` level quotients and the quaternion examples.

## The frontier

- **Product levels and model independence** — move the abstract product-level theorem for restricted products to `G(𝔸_f)` through the new comparison. Also show that the topology on `Πʳ v, [G(F_v), 𝓗(𝒪_v)]` does not depend on the model or on `S`.
- **Global integral points** — define `Γ(M,S)` and characterize it by integrality at every finite place outside `S`. The covolume criterion uses it.
- **Neat levels** — state the README's neat-level predicate on all rational intersections `G(F) ∩ xUx⁻¹`. Then combine one-place certification of adelic neatness with the congruence ball to get the one-prime criterion and the existence of normal neat levels.
- **The character lattice and the split centre** — prove that rational characters form a free group of finite rank, which `a_G` currently takes as a hypothesis. Then build `A_G` and the splitting `G(𝔸) = G(𝔸)^1 × A_G(ℝ)^0`.
- **The `GL₂/ℚ` level quotient** — decompose `GL₂(ℚ)\GL₂(𝔸)/ℝ^× SO(2) U` into the quotients `Γ_{g,U}\ℍ`. The component groups are ready. Indexing by `ℚ_{>0}\𝔸_f^×/det U` needs class-number and approximation input from Layers 3 and 4.
