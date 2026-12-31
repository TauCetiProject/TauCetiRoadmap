<!--tauceti-status:v1 {"roadmap":"GeometricRepresentationCategories","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"R1","state":"done"},{"id":"R2","state":"done"},{"id":"R3","remaining":"Ccrit(p) for general G, which needs the Feigin–Frenkel character beyond sl₂; done for SL₂","state":"partial"},{"id":"R4","remaining":"the critical categorical-lift conjecture for general G; it is stated only for SL₂","state":"partial"},{"id":"R5","remaining":"descent beyond PGLₙ, general-G θ, and the infinitesimal cells and extension-class comparison of the Artinian refinement","state":"partial"}],"readme_sha":"b09dc927c66b9f8070e2a02f8feb3442c728a901b1f0d29cc46c27fe576473f4","roadmap":"GeometricRepresentationCategories","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: GeometricRepresentationCategories

This file documents the status of the GeometricRepresentationCategories roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** R1 and R2 are done. R3 and R4 are done in rank one: the critical fibres of `PGL₂`-opers exist, and the categorical-lift conjecture for `SL₂` is stated together with its consequences. R5 has descent for `PGLₙ`, θ at the critical level on oper differentials, and the rank-one Artinian refinement. What is left is the general group `G`, because the Feigin–Frenkel isomorphism is proved only for sl₂. Beyond sl₂ it is available only under a generation hypothesis.

### Named results

- **The Feigin–Frenkel isomorphism for sl₂**: at the critical level, the completed centre is isomorphic, as a topological algebra, to the functions on `PGL₂`-opers, with `Sₙ ↦ q₋ₙ₋₂` ([`slTwoFeiginFrenkelEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/FeiginFrenkel.html#TauCeti.CurrentAlgebra.slTwoFeiginFrenkelEquiv)). Its key input is the [algebraic independence of the Segal–Sugawara modes](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Independence.html#TauCeti.CurrentAlgebra.algebraicIndependent_sugawaraMode).
- **Consequences of the critical categorical-lift conjecture for `SL₂`**: if the conjecture holds, opers with isomorphic connections have [`SL₂(K⸨t⸩)`-equivariant equivalent critical fibres](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/CompletedModules/CentralCharacter/CriticalLift.html#TauCeti.CurrentAlgebra.SlTwoCategoricalLiftConjecture.exists_equivalence), and the lift [descends to the gauge groupoid of all connections](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/CompletedModules/CentralCharacter/CriticalLift.html#TauCeti.CurrentAlgebra.SlTwoCriticalLift.descent). The conjecture itself is never asserted.
- **Normalization is a biequivalence**: coherent equivariant lifts along a parameter groupoid are [biequivalent](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Functor/EquivariantGroupoidLift/NormalizedTransport/Biequivalence.html#TauCeti.EquivariantGroupoidLift.normalizationBiequivalence) to normalized transport data on the prescribed fibres.
- **θ at the critical level**: on the continuous differentials of opers, θ is a [morphism of Lie–Rinehart algebras](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Anchor/Basic.html#TauCeti.CurrentAlgebra.sugawaraOuterDerivationHom) into outer derivations, sending `dq_j` to a Witt vector field. The motion of a central character along it is [isomonodromic](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Anchor/Basic.html#TauCeti.CurrentAlgebra.exists_pointGauge_operTangent_eq_of_mkQ_eq).
- **Congruence invariance of finitely generated modules**: for every [finitely generated smooth module](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Congruence/Invariance.html#TauCeti.CurrentAlgebra.congruenceInvariant_of_smoothModules_of_finite), some congruence subgroup `K_N` fixes the module up to isomorphism.

### Notable definitions and infrastructure

- **The critical family over opers.** The [critical fibres](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/CompletedModules/CentralCharacter/SlTwo.html#TauCeti.CurrentAlgebra.slTwoCriticalModules) `Ccrit(q)` of sl₂ carry loop actions whose cells are pinned. Together with loops ⋊ coordinates they form [one pseudofunctor over the opers](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/CompletedModules/CentralCharacter/OperFamily.html#TauCeti.CurrentAlgebra.specialLinearTwoOperDiscreteFamily), which is what lets the conjecture be stated.
- **The Artinian refinement.** Families of `PGL₂`-opers over local Artinian algebras have characters that are natural in the coefficients, and fibres `C_R(q)` that are stable under base change. Over these sits the [all-Artinian conjecture](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/CompletedModules/CentralCharacter/Relative/Oper/Lift.html#TauCeti.CurrentAlgebra.ArtinianOperLiftConjecture), which implies the jet conjectures.
- **Continuous differentials and the ordered lift.** The [module of continuous differentials](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/CoordinateAlgebra/Differential/Basic.html#TauCeti.LaurentCoordinateAlgebra.CompletedDifferential) of the Laurent coordinate algebra and the [ordered substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/CoordinateAlgebra/OrderedLift.html#TauCeti.LaurentCoordinateAlgebra.orderedLift) together let θ, `D_ξ` and the corrections `b(g, ξ)` be defined by convergent series.

### Roadmap coverage

**R1** and **R2** are done; the rank-one fibres of §2.3 now exist with their unit and composition cells. **R3** is done for `SL₂`, covering §§3.1–3.5 and the family instantiated on opers. For general `G` it lacks `Ccrit(p)`, because there is no Feigin–Frenkel character χp. **R4** is done except that §4.4 is stated only for `SL₂`. **R5** is partial:
- R5.1 covers `PGLₙ` and the rank-one critical lift, and no other type.
- R5.2 is done in the `PGL₂`-oper chart.
- R5.3 has the rank-one Artinian and jet conjectures with their forgetful maps, the first-order and mixed restriction comparisons, and explicit corrections for `SLₙ` loops. Its refinement types, as documented, are relative lifts without the infinitesimal comparison cells. I did not find the comparison with §5.2's extension classes.

## The frontier

- **Feigin–Frenkel beyond sl₂ (R3.1)**: the isomorphism for a general simple 𝔤 is proved only on the assumption that the Segal–Sugawara modes [generate the centre](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/OperCharacter.html#TauCeti.CurrentAlgebra.sugawaraOperEquiv). Even then it covers only `PGL₂`-opers, not `G∨`-opers. This is AffineLieAlgebras A8.1's input, and it blocks `Ccrit(p)` for general `G`.
- **The general conjecture (R4.4)**: once χp exists for `G∨`-opers, the `SL₂` statement has to be repeated over `IsomOp` for `G∨`.
- **Infinitesimal data in the refinement (R5.3)**: the Artinian and jet types need the first-order cells indexed by `b`, the product law `b(γγ′, ξ) = b(γ, ξ) + a_γ b(γ′, ξ)` for the full correction, and the mixed second-order compositor. The product law is proved for each vector-field correction, but I did not find it for `b(γ, ξ)` itself. They also need the comparison with §5.2's extension classes.
- **Descent beyond type A (R5.1)**: this needs oper reduction for a general adjoint `G∨`. The tree has it for `PGLₙ` only.
