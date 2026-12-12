<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartIII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 6","remaining":"6.1 inversion and reduction; 6.27 beyond perfect rings; the etale comparisons 6.3-6.7 and all syntomic sections 6.8-6.33","state":"partial"},{"id":"Layer 7","remaining":"everything, starting from crystals in vector bundles (7.1) and their descent (7.2)","state":"untouched"}],"readme_sha":"ce7761512e58f9ba972437b72dcd5c280e4ec28642ab6acf0a89b1164c08cdb9","roadmap":"PrismaticCohomologyPartIII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PrismaticCohomologyPartIII

This file documents the status of the PrismaticCohomologyPartIII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6 has started at its algebraic foundations. Derived Frobenius fixed points of a φ-module (§6.1) are built apart from Laurent inversion and reduction mod pⁿ, and the characteristic-p input to the Picard-group statement (§6.27) is proved. None of the étale comparisons, syntomic complexes or F-crystal results has landed, and Layer 7 has not begun.

### Named results

- **The fixed-point fibre triangle** — for a complex with an endomorphism φ, the derived fixed points, the complex itself and φ − 1 form a distinguished triangle, naturally in equivariant maps; [`fixedPointsTriangle_distinguished`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.fixedPointsTriangle_distinguished).
- **The vanishing criterion for derived fixed points** — the fixed points are zero exactly when φ − 1 is a quasi-isomorphism; [`isZero_fixedPoints_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.isZero_fixedPoints_iff). Together with the amplitude bound [`isLE_fixedPoints`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#CategoryTheory.Endofunctor.Algebra.isLE_fixedPoints) (an upper bound rises by at most one), this is the §6.1 behaviour that the étale comparisons rely on.
- **The homology sequence of a distinguished triangle** — in each degree, the cokernel of the second map one degree down, the homology of the first vertex, and the kernel of the second map form a short exact sequence; [`homologyShortExactSequence_shortExact`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/HomologyShortExactSequence.html#CategoryTheory.Pretriangulated.Triangle.homologyShortExactSequence_shortExact). Applied to the fixed-point triangle, this is the shape of the coker/ker sequence that §6.1 asks for.
- **Frobenius acts on Pic by the p-th power** — in exponential characteristic p, base change of an invertible module along Frobenius is its p-th tensor power; [`mapRingHom_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/Frobenius.html#CommRing.Pic.mapRingHom_frobenius).
- **Unique p-divisibility of Pic of a perfect ring** — for a perfect semiring of exponential characteristic p, the p-th power map on the Picard group is a bijection; [`pow_left_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/Frobenius.html#CommRing.Pic.pow_left_bijective). This is the tilt-side step of §6.27 (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/2688).

### Notable definitions and infrastructure

- **The derived fixed-points functor** [`fixedPointsFunctor`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Endomorphism/FixedPoints.html#TauCeti.fixedPointsFunctor) goes from complexes with an endomorphism to the derived category of the fixed scalars, through the shifted mapping cone of φ − 1, and it inverts equivariant quasi-isomorphisms. This is the object `M^{φ=1}` in which every étale comparison of Layer 6 is stated.
- **Tensor powers of invertible modules** [`Module.Invertible.tensorPower`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/TensorPower.html#Module.Invertible.tensorPower), together with [`mk_tensorPower`](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/TensorPower.html#CommRing.Pic.mk_tensorPower), makes n-th powers in `Pic` concrete as n-th tensor powers. Both Picard arguments in §6.27 run through this.

### Roadmap coverage

Layer 6 is partial. §6.1 is done except for the Laurent-inverted φ-module `M[1/t]` and the reduction `M/p^n` with its compatibility `(M/p^n)^{φ=1} ≃ M^{φ=1} ⊗ Z/p^n`. §6.27 has only its perfect-ring ingredient. The remaining sections are untouched in the reported material: the flat-cohomology and specialization foundations (§§6.0–6.0b), completed colimits (§6.2), the perfectoid and general étale comparisons (§§6.3–6.7, 6.21, 6.25–6.26), and all syntomic material (§§6.8–6.24, 6.28–6.33). Layer 7 is untouched.

## The frontier

- **Finish §6.1.** Add the φ-modules `M[1/t]` and `M/p^n`, with the transition maps and the identification of fixed points of the reduction. Also add the explicit coker/ker sequence for `M^{φ=1}`, which the general triangle sequence should give directly.
- **Fixed points commute with completed colimits (§6.2).** This depends only on §6.1 and derived t-completion. The key step is `N^{φ=1} ≃ (N/t)^{φ=1}` for derived t-complete `N`.
- **The étale comparison for perfectoid rings (§6.3).** This is the `etale_comparison_perfectoid` target in Suggested.lean. It needs §6.1's inversion and reduction, the Spec/Spa comparison of §6.0a, and tilting from PerfectoidSpaces.
- **Unique p-divisibility of Pic for perfectoid rings (§6.27).** What remains is the deformation-theoretic identification `Pic(R) ≅ Pic(A_inf(R)) ≅ Pic(R^♭)`. The `Pic(R[1/p])` half and the comparison of p-completed Picard groupoids also depend on §6.24 and §6.26, so they are blocked behind the syntomic sections.
- **Layer 7 (prismatic F-crystals).** Nothing has landed. Its descent and realisation sections depend on Layer 6's lisse v-descent (§6.0b) and on PadicPeriodRings.
