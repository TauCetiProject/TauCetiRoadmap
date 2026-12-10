<!--tauceti-status:v1 {"roadmap":"TopologicalDataAnalysis","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of decompositions (finite type, Crawley-Boevey) and uniqueness of barcodes beyond finite decompositions over a local ring","state":"partial"},{"id":"Layer 2","remaining":"Wasserstein distances between diagrams, the isometry theorem, persistence beyond the error scale","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"simplicial filtration modules, correctness of the persistence algorithm, simplicial stability, single linkage","state":"partial"},{"id":"Layer 5","remaining":"offset q-tameness and stability, the isotopy lemma, offsets below the reach, manifold sampling geometry","state":"partial"},{"id":"Layer 6","remaining":"Rips and Cech persistence modules, the nerve lemma, Cech equals offsets, Rips stability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the empirical distance to a measure, persistence landscapes and their limit theorems, sampling rates","state":"partial"}],"readme_sha":"699b39eb0a99c5225533a4debb64cecf1080bedf8686f08f56627ddf4bcbaa42","roadmap":"TopologicalDataAnalysis","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: TopologicalDataAnalysis

This file documents the status of the TopologicalDataAnalysis roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's algebra is in except for the existence of decompositions and uniqueness of the barcode in general. Layers 2, 4, 5, 6 and 8 each have their basic objects and first theorems, but none has reached its main stability or correctness result. Sublevel persistence of spaces (Layer 3) and homology inference (Layer 7) have not begun.

### Named results

- **The diagram of a decomposition** — for a `q`-tame module, the multiplicity of a point `(p, q)` of the rank-defined diagram is the number of intervals in any interval decomposition with those endpoints (Chazal–de Silva–Glisse–Oudot, Cor 3.27). [`rankDiagram_eq_encard_of_decomposition`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Diagram.html#TauCeti.rankDiagram_eq_encard_of_decomposition)
- **The Euler–Poincaré formula** — for a finite simplicial complex, the alternating count of faces equals the alternating sum of the Betti numbers over any division ring. [`eulerChar_eq_sum_betti`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/EulerPoincare.html#AbstractSimplicialComplex.eulerChar_eq_sum_betti)
- **The pairing lemma** — when `R = D V` is reduced with `V` upper triangular, the low of each column of `R` is determined by ranks of corner blocks of `D`, so every reduction of a matrix produces the same pairs. [`low_eq_iff_cornerRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ColumnReduction.html#Matrix.low_eq_iff_cornerRank)
- **Stability of the distance to a measure** — for a finite measure μ, any measure ν and every mass `m`, d_{μ,m}(x) ≤ d_{ν,m}(x) + m^{-1/2} W₂(μ, ν). [`dtm_le_add_wassersteinEDist`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/DistanceToMeasure.html#MeasureTheory.Measure.dtm_le_add_wassersteinEDist)
- **The Vietoris–Rips lemma** — in a real inner product space, Rips(r) ⊆ Čech(√2 r), derived from Jung's theorem. [`ripsComplex_le_cechComplex_sqrt_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/CechRips/Jung.html#TauCeti.ripsComplex_le_cechComplex_sqrt_two)

### Notable definitions and infrastructure

- **Persistence diagrams via rectangle measures** — [`rankDiagram`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Diagram.html#TauCeti.rankDiagram) reads a diagram off the rank invariant, so every module has a diagram, essential classes included, without choosing a decomposition. This is the object the isometry theorem will compare.
- **The two metrics of the isometry theorem** — the [bottleneck distance](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Bottleneck.html#TauCeti.bottleneckDist) between diagrams and the [interleaving distance](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Interleaving.html#TauCeti.interleavingDist) between modules both satisfy the triangle inequality. Interleavings also combine over coproducts and compute the distance of a single bar from zero, which is what the decomposable case of `d_I ≤ d_B` uses.
- **Natural simplicial–singular comparison** — [`homologyIsoSingularHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Naturality.html#TauCeti.OrderedSimplicialComplexCat.homologyIsoSingularHomology) identifies ordered simplicial homology with singular homology of the realization, naturally in simplicial maps. This lets simplicial filtrations be computed combinatorially.

### Roadmap coverage

- **Layer 1 (partial).** §1.1, §1.2 and §1.4 are done, now including `Diagram.Pt`. In §1.3, uniqueness of the barcode holds only for finite decompositions over a local ring, and neither existence theorem (finite type, Crawley-Boevey) has landed.
- **Layer 2 (partial).** §2.1 is done. §2.3 has interleavings and the interleaving distance with its triangle inequality, but not the isometry theorem. §2.2 (Wasserstein distances) and §2.4 are untouched.
- **Layer 4 (partial).** §4.2 is done. §4.1 has only the naturality target. §4.3 has the boundary matrix, the pairing lemma and independence of the reduction, but not the correctness theorem. §4.4 and §4.5 are untouched.
- **Layer 5 (partial).** §5.4 is done. §5.1 has the distance-function identity but not offset stability. §5.2 has nearest points, reach, weak feature size and `reach_le_wfs`, but not the isotopy lemma or offsets below the reach. §5.3 is untouched.
- **Layer 6 (partial).** §6.1 has the complexes and their inclusions but not the persistence modules. §6.2–6.4 are untouched.
- **Layer 8 (partial).** §8.1 has the distance to a measure, its Lipschitz bound and W₂ stability, but not the empirical formula. §8.2–8.4 are untouched.
- **Layers 3 and 7 (untouched).**

## The frontier

- **The isometry theorem** — `interleavingDist_eq_bottleneckDist` for `q`-tame modules. The decomposable case of `d_I ≤ d_B` still needs interleavings between matched interval modules. The `q`-tame case needs Crawley-Boevey's theorem from §1.3, and `d_B ≤ d_I` needs the induced-matching argument.
- **Correctness of the persistence algorithm (§4.3)** — the pairing lemma is proved, but `rankInv_simplicialModule_eq_card` needs the simplicial filtration modules of §4.1 (`fullComplex`, `facePoints`, `simplicialModule`). Those in turn rest on the filtered-space homology of §3.1.
- **Decompositions (§1.3)** — general uniqueness of the barcode by counting subquotients, and existence for modules of finite type and by Crawley-Boevey's theorem. The finite-type route depends on Gabriel's classification from the QuiverRepresentations roadmap.
- **The isotopy lemma and offsets below the reach (§5.2)** — uniqueness of nearest points below the reach is proved ([`existsUnique_mem_nearestPoints_of_lt_reach`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Reach.html#TauCeti.existsUnique_mem_nearestPoints_of_lt_reach)). What remains is continuity of the nearest-point map, the deformation retractions, and the homology statements, which need the offset modules of §3.1.
- **The nerve lemma (§6.2)** — it is needed for Čech persistence to equal offset persistence (§6.3) and for offsets to be `q`-tame (§5.1).
