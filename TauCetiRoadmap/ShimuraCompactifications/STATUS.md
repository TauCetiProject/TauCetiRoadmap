<!--tauceti-status:v1 {"roadmap":"ShimuraCompactifications","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relative torus embeddings over a torsor (0.8, 0.10, 0.11, 0.21), smooth projective refinements (0.15), support criterion (0.17), glued change of lattice (0.20)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"cusp stabilizer sequence (8.56), ideal-level moduli and cusp data (8.13-8.14), and all geometry from 8.9 onward","state":"partial"}],"readme_sha":"9e9741440296a07f57dce23eab3995614e1a2ab5034d71d2b3e52436ad89e999","roadmap":"ShimuraCompactifications","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ShimuraCompactifications

This file documents the status of the ShimuraCompactifications roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two parts are well under way. One is Layer 0's toric geometry for single charts over arbitrary rings: toric schemes of finite fans, the integral boundary and its completion, and arithmetic cone systems. The other is the elementary Hilbert-cusp arithmetic of Layer 8, including the Koecher support theorem. The relative torus embeddings over a base have not started, nor have the Shimura-theoretic Layers 1–7, and no compactification exists yet.

### Named results

- **Koecher support for Hilbert cusps** ([`bounded_cusp_support_is_positive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.html#TauCeti.HilbertCusp.bounded_cusp_support_is_positive)). Take a totally real field of degree greater than one and a coefficient family that is covariant under squares of a finite-index unit group with unit multipliers. If the trace pairing with a positive weight vector is bounded below on the family's support, then that support consists of 0 and totally positive elements. It is the theorem of `Suggested.lean`.
- **Units expanding at one place** ([`exists_mem_one_lt_and_forall_ne_lt_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Dirichlet.html#NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one)). Let a number field have at least two infinite places. Then every finite-index subgroup of its units contains, for each infinite place, a unit that is large at that place and small at all the others.
- **Base change for toric schemes** ([`isPullback_finiteFanSchemeMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.html#TauCeti.Toric.Fan.isPullback_finiteFanSchemeMap)). The toric scheme of a finite fan over an `R`-algebra `S` is the base change of the one over `R`.
- **Completed regular charts** ([`completedChartCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/CompletedChart.html#TauCeti.Toric.completedChartCoeffEquiv)). The completion of a regular chart along `t = x_1⋯x_r` is identified with the coefficient families that are finite outside every diagonal tail. Its multiplication is [convolution](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/CompletedChart.html#TauCeti.Toric.completedChartCoeff_mul).
- **Normalization under a change of lattice** ([`isIntegralClosure_dualSemigroupMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/ChangeLattice.html#TauCeti.Toric.isIntegralClosure_dualSemigroupMap)). Over an integrally closed domain, the chart of a cone for a finer lattice is the integral closure of its chart for the coarser lattice.

### Notable definitions and infrastructure

- **Toric schemes over any commutative ring** ([`finiteFanScheme`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.html#TauCeti.Toric.Fan.finiteFanScheme)). This is the fan's affine charts glued as a colimit along open face immersions. Morphisms out of it can be built [chart by chart](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.html#TauCeti.Toric.Fan.finiteFanSchemeDesc), and it [agrees with the existing complex realization](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Complex.html#TauCeti.Toric.Fan.finiteFanSchemeComplexIso) over ℂ.
- **Arithmetic cone systems** ([`ArithmeticFan`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Arithmetic/Fan.html#TauCeti.Toric.ArithmeticFan)). These are Pink's possibly infinite, group-invariant, locally finite cone decompositions. Their [common refinement](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Arithmetic/CommonRefinement.html#TauCeti.Toric.ArithmeticFan.commonRefinement) is the coarsest one and preserves completeness.
- **The cyclotomic trace phase** ([`tracePhase`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hilbert/Phase.html#TauCeti.CyclotomicPhase.tracePhase)). This is Dimitrov's character `ξ ↦ ζ^{n·Tr(ξx)}`. It does not depend on the lift and satisfies the [cocycle law](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hilbert/Phase.html#TauCeti.CyclotomicPhase.tracePhase_add_mul) needed for cusp stabilizers.

### Roadmap coverage

**Layer 0** is partial.

- **Done:**
  - 0.6–0.7 (face restriction and its ideal commute with coefficient change). They build on a face restriction that was already in place.
  - 0.13.
  - 0.16, except that no torus action on the glued scheme has been seen.
  - 0.18, the integral boundary: its ideal, monomial basis, base change and reduced geometric fibres.
- **Partly done:**
  - 0.9 and 0.12, for absolute charts only and not over a torsor.
  - 0.14, along one equivariant lattice map rather than a finite family.
  - 0.19, without the localization `Â[1/t]` or the comparison with formal completion.
  - 0.20, chart by chart only.
- **Untouched:** 0.8, 0.10–0.11, 0.15, 0.17 and 0.21.

**Layer 8** is partial.

- **Done:** 8.1–8.3, 8.5, 8.7–8.8 and 8.16–8.20. 8.4 has no separate statement in the evidence. 8.6 has the positivity statements but not its divisibility consequence on a chart.
- **Partly done:** 8.56 has the cusp unit group, its finite index and the multiplier `u²ε`. It does not yet have the stabilizer exact sequence.
- **Untouched:** everything from 8.9 onward, apart from 8.56.

**Layers 1–7:** nothing for them appears in the evidence.

## The frontier

- **Character decomposition of torus torsors (0.21), then relative torus embeddings (0.8–0.11).** Everything over a base scheme carrying a torsor is still missing. This needs the relative spectrum and fpqc descent from AlgebraicVectorBundles and SchemeAndStackFoundations.
- **Finish 0.16 and 0.20 globally.** The torus action on `finiteFanScheme` is still missing. Chart finiteness and normalization also have to be glued into a finite morphism `X(i^*Σ)_R → X(Σ)_R` over every ring.
- **Refinements of arithmetic cone systems (0.14–0.15).** 0.14 has to be extended to finite families of lattice maps. 0.15 needs smooth projective refinements at neat level. Both take the finite-overlap property as a hypothesis, and that property is proved for Shimura data only in 1.5.
- **The stabilizer of a Hilbert cusp (8.56).** The exact sequence, translation classes and full pullback rule remain. These need the cusp data of 8.13–8.14.
- **Mixed boundary data (Layer 1).** This gates Layers 2–7. It draws on ShimuraVarieties 2.1 and ReductiveGroups Layer 7.
