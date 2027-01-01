<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 6","remaining":"6.1 Laurent inversion and coker/ker sequence; Pic(R[1/p]) in 6.27; foundations 6.0-6.0b, 6.34-6.41; étale comparisons 6.2-6.7; all syntomic sections","state":"partial"},{"id":"Layer 7","remaining":"A[1/I] and base change in 7.4; essential image in 7.25; everything else, from 7.0 and crystals (7.1) through the realisations","state":"partial"}],"readme_sha":"6b170acbe27f141520d790a76abbb35d8b9b8a71f41f5b78d0c82465b503fd7a","roadmap":"PrismaticCohomologyPartIII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: PrismaticCohomologyPartIII

This file documents the status of the PrismaticCohomologyPartIII roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both layers are partial, with work in only a few sections. In Layer 6, derived Frobenius fixed points (§6.1) are built except for the Laurent inversion, and the first half of the Picard statement (§6.27) is proved. In Layer 7, F-crystals over a single prism (§7.4) exist, and Kisin modules embed into them. No étale comparison, syntomic complex or prismatic crystal has landed.

### Named results

- **Unique p-divisibility of Pic of a perfectoid ring** — for an integral perfectoid ring A in which p is not a unit, L ↦ L^p is a bijection of Pic A (Bhatt–Scholze, Corollary 9.7); [`pic_pow_left_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Picard.html#TauCeti.Perfectoid.IsIntegralPerfectoid.pic_pow_left_bijective).
- **The tilting isomorphism of Picard groups** — Pic A♭ ≅ Pic A, natural in A. It is obtained by base changing invertible `W(A♭)`-modules along the zeroth Witt coordinate and along Fontaine's θ, and it carries unique p-divisibility over from the perfect ring A♭; [`picTiltEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Picard.html#TauCeti.Perfectoid.IsIntegralPerfectoid.picTiltEquiv).
- **The fixed-point fibre triangle** — for a complex with an endomorphism φ, the derived fixed points, the complex and φ − 1 form a distinguished triangle, naturally in equivariant maps. The fixed points vanish exactly when φ − 1 is a quasi-isomorphism; [`fixedPointsTriangle_distinguished`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.fixedPointsTriangle_distinguished), [`isZero_fixedPoints_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.isZero_fixedPoints_iff).
- **The reduction triangle for derived fixed points** — M^{φ=1} → M^{φ=1} → (M/m)^{φ=1}, with multiplication by m as the first map, is distinguished and compatible with the transition maps M/(km) → M/m. This is the §6.1 identification of (M/pⁿ)^{φ=1} with M^{φ=1} ⊗^L Z/pⁿ, in mapping-cone form; [`reduceFixedPointsTriangle_distinguished`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/Reduction.html#CategoryTheory.Endofunctor.Algebra.reduceFixedPointsTriangle_distinguished).
- **Kisin modules are effective F-crystals** — the functor from Kisin modules of finite E-height to F-crystals with coefficients in an algebra where E is a unit lands in effective objects. It is faithful, and full when S → L is injective; [`toOverPrismFunctor_full`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/KisinModule.html#TauCeti.KisinModule.toOverPrismFunctor_full).

### Notable definitions and infrastructure

- **The derived fixed-points functor** [`fixedPointsFunctor`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#TauCeti.fixedPointsFunctor) sends complexes with an endomorphism to the derived category, via the shifted mapping cone of φ − 1. It inverts equivariant quasi-isomorphisms, and every étale comparison in Layer 6 is stated in terms of it.
- **F-crystals over a prism** [`OverPrism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/OverPrism.html#TauCeti.Prismatic.FCrystal.OverPrism) are finite projective modules with a Frobenius isomorphism L ⊗_{A,φ} M ≅ L ⊗_A M, together with effectivity, the unit and the rank-one objects.
- **Deformation invariance of Pic**: a surjection whose source is adically complete for its kernel induces a bijection on Picard groups; [`mapRingHom_bijective_of_isAdicComplete_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/AdicComplete.html#CommRing.Pic.mapRingHom_bijective_of_isAdicComplete_ker).

### Roadmap coverage

Layer 6 is partial.

- **§6.1** is done except for two pieces: the Laurent-inverted φ-module `M[1/t]` and the coker/ker cohomology sequence stated for `M^{φ=1}`. The tree has a module-level iterate colimit, and the degree-0 kernel and cokernel computations for `M --(φ−1)--> M`, but neither of these targets.
- **§6.27** is done for `Pic(R)`. It lacks `Pic(R[1/p])` and the comparison of p-completed Picard groupoids.
- **The rest of Layer 6:** a search of the tree index found nothing for the other sections. These are the foundations (§§6.0–6.0b, 6.34–6.41), completed colimits (§6.2), the étale comparisons and all the syntomic material.

Layer 7 is partial.

- **§7.4** is done except for the universal property of `A[1/I]` (`IsAwayIdeal`) and base change along maps of prisms. The coefficients are currently an arbitrary A-algebra.
- **§7.25** has the embedding of Kisin modules as effective F-crystals, but not the identification of its essential image or the rest of the dictionary.
- **The rest of Layer 7:** the index has nothing for the other sections, from the graded prismatic square (§7.0) and crystals (§7.1) to the realisations and Kisin's theorems.

## The frontier

- **Finish §6.1.** The φ-module `M[1/t]`, for `t` with `σ(t)` a unit after inverting `t`, is still needed, along with its fixed points. The coker/ker sequence for `M^{φ=1}` should then follow from the general homology sequence of a distinguished triangle.
- **Finish §7.4.** Define `A[1/I]` by its universal property, identify it with `A[1/d]` for an orientation, and add base change of F-crystals along maps of prisms. Base change is what §7.5 needs to assemble prismatic F-crystals.
- **Fixed points commute with completed colimits (§6.2).** This needs only §6.1 and derived t-completion. The key step is `N^{φ=1} ≃ (N/t)^{φ=1}` for derived t-complete `N`.
- **The étale comparison for perfectoid rings (§6.3).** This is the `etale_comparison_perfectoid` target in Suggested.lean. It needs §6.1's inversion and the Spec/Spa comparison of §6.0a.
- **Finish §6.27.** Unique p-divisibility of `Pic(R[1/p])` and the p-completed Picard groupoids remain. Both are blocked behind the syntomic identifications of §6.24 and §6.26.
