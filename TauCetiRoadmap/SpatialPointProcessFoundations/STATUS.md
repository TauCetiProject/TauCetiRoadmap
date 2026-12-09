<!--tauceti-status:v1 {"roadmap":"SpatialPointProcessFoundations","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the vague topology, Polishness and count generation of the σ-algebra (§1.2); restriction and tuples (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"determination of point-process laws by joint counts on windows (§2.2) and Rényi–Mönch (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the window form IsReducedPalmKernel.lintegral_factorialCountMoment, which needs §4.1","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"point-measure-carrier forms, multivariate Mecke, factorial moments and Janossy measures, binomial form, Rényi and Slivnyak–Mecke","state":"partial"},{"id":"Layer 6","remaining":"point-process images, the IsMarking framework and marking theorem in that form, and thinning of factorial moment measures","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6eacad0ed3f26d3c3fa952072aa0f342499e2d1382a0a587c6cced58661f49a7","roadmap":"SpatialPointProcessFoundations","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: SpatialPointProcessFoundations

This file documents the status of the SpatialPointProcessFoundations roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general Palm theory of Layer 3 is in place apart from its window form, and so are the carriers of §1.1 and the intensity of §2.1. The vague topology, the factorial and Janossy theory of Layer 4, and the stationary theory on `ℝ^d` of Layers 7–8 have not begun. The Poisson results of Layers 5–6 exist only in the Tau Ceti library's own form, as the roadmap's Prior formalization section records, and not yet on the point-measure carrier.

### Named results

- **The Campbell–Little–Mecke formula** — for a Palm kernel `κ` of a random measure with σ-finite intensity, `𝔼 ∫ g(x, N) N(dx) = ∫∫ g(x, μ) κ(x, dμ) intensity(dx)` for every measurable `g ≥ 0` ([`IsPalmKernel.lintegral`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Palm.html#MeasureTheory.Measure.IsPalmKernel.lintegral)).
- **Existence of Palm kernels** — an almost everywhere measurable random measure on a standard Borel space with σ-finite intensity has a Palm kernel ([`exists_isPalmKernel`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Palm.html#MeasureTheory.Measure.exists_isPalmKernel)), and also a reduced one, obtained by removing the point at `x` ([`exists_isReducedPalmKernel`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Palm.html#MeasureTheory.Measure.exists_isReducedPalmKernel)).
- **Uniqueness of Palm kernels** — under the same hypotheses, two Palm kernels agree for intensity-almost every `x` ([`IsPalmKernel.ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Palm.html#MeasureTheory.Measure.IsPalmKernel.ae_eq)), and so do two reduced ones ([`IsReducedPalmKernel.ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Palm.html#MeasureTheory.Measure.IsReducedPalmKernel.ae_eq)).
- **The atomic decomposition of point measures** — every point measure on a nonempty, σ-compact standard Borel space is `∑_{n<κ} δ_{x(n)}` for some `κ : ℕ∞` ([`PointMeasure.exists_eq_sum_dirac`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/PointMeasure.html#TauCeti.PointMeasure.exists_eq_sum_dirac)).
- **Campbell's formula** — `∫ f d(intensity) = 𝔼 ∫ f dN` for `f ≥ 0`, an identity in `ℝ≥0∞` with no integrability hypothesis ([`lintegral_intensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.lintegral_intensity)).

### Notable definitions and infrastructure

- **Point measures and their marked form** ([`PointMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/PointMeasure.html#TauCeti.PointMeasure), [`MarkedPointMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/PointMeasure.html#TauCeti.MarkedPointMeasure)) — the carriers on which every later point-process statement is to live. They have `ℕ∞`-valued counts, superposition and a simplicity predicate, and their counts are measurable for the σ-algebra induced from measure evaluation.
- **The Campbell measure** ([`campbellMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Palm.html#MeasureTheory.Measure.campbellMeasure)) — the measure on `X × Measure X` that Palm kernels disintegrate. For σ-finite intensity, its value on rectangles and its first marginal are proved, so it is not the junk value `0` of `bind`.
- **Coding measures finite on a partition** ([`exists_standardBorelSpace_code`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FiniteOnPartitionCode.html#TauCeti.MeasureTheory.exists_standardBorelSpace_code)) — measures finite on each set of a countable partition are embedded measurably in a standard Borel space. This is what lets disintegration and uniqueness go through without knowing whether `Measure X` itself is standard Borel.

### Roadmap coverage

Layer 3 is done except for the window form of reduced Palm kernels, which waits on the factorial count moments of §4.1. Layer 1 is partial: §1.1 is complete, including the Checks' lattice examples, but the vague topology and the generation of the σ-algebra by counts (§1.2) and restriction and tuples (§1.3) have not landed. Layer 2 is partial: §2.1 is done, and the README credits the library with determination by the Laplace functional and a finite-family form of determination by counts. Determination by counts for point processes and Rényi–Mönch (§2.3) are not established. Layers 5 and 6 are partial only through the library results that Prior formalization lists, among them existence and uniqueness of the Poisson law, the Laplace functional, simplicity, mapping, superposition, marking and thinning. The point-measure-carrier statements, the multivariate Mecke equation, factorial moments, Rényi's theorem and Slivnyak–Mecke are not established. Layers 4, 7 and 8 are untouched.

## The frontier

- **The vague topology (§1.2)** — the topology on locally finite measures, the Polish property, closedness of point measures and generation of the σ-algebra by counts. Count determination of laws (§2.2), Rényi–Mönch and Poisson existence on the point-measure carrier all route through it.
- **Factorial powers (§4.1)** — `factorialMeasure`, its count-moment identity and its measurability along a random measure. These open Layer 4 and supply the missing window form of reduced Palm kernels in §3.2.
- **Restriction and tuples (§1.3)** — `PointMeasure.restrict` and `PointMeasure.ofTuple`, using a local copy of `configurationMeasure` from GeometryOfNumbersAndQuadraticArithmetic §4.2.
- **Slivnyak–Mecke (§5.5)** — reduced Palm kernels now exist, so what remains is the characterisation of Poisson random measures by the constant reduced Palm kernel on a countably generated space, together with the Mecke characterisation of §5.3.
- **Poisson on the point-measure carrier (§5.1)** — `exists_isPoissonPointProcess` for a locally finite intensity, lifting the library's `poissonLaw` once §1.2 identifies the carrier's σ-algebra.
