<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIII","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 6","remaining":"6.1 inversion and reduction; Pic(R[1/p]) in 6.27; foundations 6.0-6.0b and 6.34-6.41; étale comparisons 6.2-6.7; all syntomic sections","state":"partial"},{"id":"Layer 7","remaining":"everything, from the graded prismatic square (7.0) and crystals in vector bundles (7.1) onward","state":"untouched"}],"readme_sha":"6b170acbe27f141520d790a76abbb35d8b9b8a71f41f5b78d0c82465b503fd7a","roadmap":"PrismaticCohomologyPartIII","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: PrismaticCohomologyPartIII

This file documents the status of the PrismaticCohomologyPartIII roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6 has two partial footholds. Derived Frobenius fixed points (§6.1) are built, apart from Laurent inversion and reduction mod pⁿ. Unique p-divisibility of the Picard group of a perfectoid ring (§6.27) is proved, but not yet for `R[1/p]`. None of the étale comparisons, syntomic complexes or animated flat foundations has landed, and Layer 7 has not begun.

### Named results

- **Unique p-divisibility of Pic of a perfectoid ring**: for an integral perfectoid ring A in which p is not a unit, L ↦ L^p is a bijection of Pic A (Bhatt–Scholze, Corollary 9.7); [`pic_pow_left_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Picard.html#TauCeti.Perfectoid.IsIntegralPerfectoid.pic_pow_left_bijective). It is also stated for the Witt-vector quotients `W(S)/(ξ)` used in Suggested.lean; [`pow_left_bijective_wittVectorQuotient_span_singleton`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/WittVector.html#CommRing.Pic.pow_left_bijective_wittVectorQuotient_span_singleton). This is the first conjunct of the §6.27 target (TauCeti#60412).
- **The tilting isomorphism of Picard groups**: Pic A♭ ≅ Pic A, built by base changing invertible `W(A♭)`-modules along the zeroth coordinate and along Fontaine's θ, and natural in A; [`picTiltEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Picard.html#TauCeti.Perfectoid.IsIntegralPerfectoid.picTiltEquiv).
- **Unique p-divisibility of Pic of a perfect ring**: Frobenius acts on Pic by the p-th power, so for a perfect semiring of exponential characteristic p the p-th power map on Pic is bijective; [`pow_left_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/Frobenius.html#CommRing.Pic.pow_left_bijective).
- **The fixed-point fibre triangle**: for a complex with an endomorphism φ, the derived fixed points, the complex and φ − 1 form a distinguished triangle, naturally in equivariant maps; [`fixedPointsTriangle_distinguished`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.fixedPointsTriangle_distinguished).
- **The vanishing criterion for derived fixed points**: the fixed points are zero exactly when φ − 1 is a quasi-isomorphism; [`isZero_fixedPoints_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.isZero_fixedPoints_iff). Together with the bound [`isLE_fixedPoints`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.isLE_fixedPoints), which says an upper bound rises by at most one, this is the amplitude behaviour that §6.1 asks for.

### Notable definitions and infrastructure

- **The derived fixed-points functor** [`fixedPointsFunctor`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#TauCeti.fixedPointsFunctor) sends complexes with an endomorphism to the derived category of the fixed scalars, via the shifted mapping cone of φ − 1, and it inverts equivariant quasi-isomorphisms. Every étale comparison in Layer 6 is stated in terms of this object `M^{φ=1}`.
- **Deformation invariance of Pic**: a surjection whose source is adically complete for its kernel induces a bijection on Picard groups; [`mapRingHom_bijective_of_isAdicComplete_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/AdicComplete.html#CommRing.Pic.mapRingHom_bijective_of_isAdicComplete_ker). This is the step from `A_inf(R)` to R and to R♭.
- **The homology sequence of a distinguished triangle** [`homologyShortExactSequence_shortExact`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/HomologyShortExactSequence.html#CategoryTheory.Pretriangulated.Triangle.homologyShortExactSequence_shortExact) has the coker/ker shape that §6.1 asks for when it is applied to the fixed-point triangle.

### Roadmap coverage

Layer 6 is partial, and only two of its sections have work in them. §6.1 is done except for the Laurent-inverted φ-module `M[1/t]`, the reduction `M/p^n` with `(M/p^n)^{φ=1} ≃ M^{φ=1} ⊗ Z/p^n`, and the explicit coker/ker sequence stated for `M^{φ=1}`. §6.27 is done for `Pic(R)`. It still lacks `Pic(R[1/p])` and the comparison of p-completed Picard groupoids. A search of the tree index found nothing for the other sections. That covers the flat-cohomology and specialization foundations (§§6.0–6.0b) and the newly specified animated flat foundations (§§6.34–6.41: flat modules and flat cohomology of animated rings, the Bégueri resolution, square-zero extensions, derived-complete descent). It also covers completed colimits (§6.2), every étale comparison (§§6.3–6.7, 6.21, 6.25–6.26) and all syntomic material (§§6.8–6.24, 6.28–6.33). Layer 7 is untouched, from the graded prismatic square (§7.0) through Kisin's comparison (§7.25).

## The frontier

- **Finish §6.1.** Add the φ-modules `M[1/t]` and `M/p^n` with their transition maps, the identification of fixed points of the reduction, and the coker/ker sequence for `M^{φ=1}`. The general triangle sequence should give the last of these directly.
- **Fixed points commute with completed colimits (§6.2).** This needs only §6.1 and derived t-completion. The key step is `N^{φ=1} ≃ (N/t)^{φ=1}` for derived t-complete `N`.
- **The étale comparison for perfectoid rings (§6.3).** This is the `etale_comparison_perfectoid` target in Suggested.lean. It needs §6.1's inversion and reduction and the Spec/Spa comparison of §6.0a.
- **Finish §6.27.** Unique p-divisibility of `Pic(R[1/p])`, the second conjunct of `picard_unique_p_divisibility`, and the isomorphism of p-completed Picard groupoids remain. Both are blocked behind the syntomic identifications of §6.24 and §6.26.
- **Layer 7 (prismatic F-crystals).** Nothing has landed. Its descent and realisation sections depend on Layer 6's lisse v-descent (§6.0b).
