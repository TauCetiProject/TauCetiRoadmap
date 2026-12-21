<!--tauceti-status:v1 {"roadmap":"TopologicalDataAnalysis","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of interval decompositions: modules of finite type and Crawley-Boevey's theorem","state":"partial"},{"id":"Layer 2","remaining":"the isometry theorem and persistence beyond the error scale (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"critical values and tame functions, q-tameness on polyhedra, bottleneck sublevel stability, confidence sets, Morse bar count","state":"partial"},{"id":"Layer 4","remaining":"simplicial filtration modules, correctness of the persistence algorithm, simplicial stability, single linkage","state":"partial"},{"id":"Layer 5","remaining":"offset q-tameness and bottleneck stability, the isotopy lemma, offsets below the reach, manifold sampling geometry","state":"partial"},{"id":"Layer 6","remaining":"Rips and Cech persistence modules, the nerve lemma, Cech equals offsets, Rips stability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the empirical distance to a measure, persistence landscapes and their limit theorems, sampling rates","state":"partial"}],"readme_sha":"699b39eb0a99c5225533a4debb64cecf1080bedf8686f08f56627ddf4bcbaa42","roadmap":"TopologicalDataAnalysis","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: TopologicalDataAnalysis

This file documents the status of the TopologicalDataAnalysis roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's algebra is complete except for the existence of interval decompositions. Layers 2 through 6 and Layer 8 each have their basic objects and first stability or comparison theorems. None of them yet has the isometry theorem, a bottleneck stability result, or correctness of the persistence algorithm. Homology inference (Layer 7) has not begun.

### Named results

- **Uniqueness of the barcode** — any two interval decompositions of isomorphic persistence modules, over a ring with invariant basis number, are matched by a bijection that preserves the intervals (Chazal–de Silva–Glisse–Oudot, Thm 2.7). [`IntervalDecomposition.exists_equiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Uniqueness.html#TauCeti.IntervalDecomposition.exists_equiv)
- **Stability of sublevel persistence** — the sublevel modules of `f` and `g` are at interleaving distance at most sup |f − g|, in every degree (Chazal–de Silva–Glisse–Oudot, Example 4.3). [`interleavingDist_sublevelModule_le`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Sublevel.html#TauCeti.interleavingDist_sublevelModule_le)
- **The diagram of a decomposition** — for a `q`-tame module, the multiplicity of a point `(p, q)` of the rank-defined diagram is the number of intervals with those endpoints in any interval decomposition (Cor 3.27). [`rankDiagram_eq_encard_of_decomposition`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Diagram.html#TauCeti.rankDiagram_eq_encard_of_decomposition)
- **The pairing lemma** — the lows of a reduced matrix `R = D V` are determined by ranks of corner blocks of `D`, so every column reduction produces the same pairs. [`low_eq_iff_cornerRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ColumnReduction.html#Matrix.low_eq_iff_cornerRank)
- **Stability of the distance to a measure** — for a finite measure μ, any measure ν and every mass `m`, d_{μ,m}(x) ≤ d_{ν,m}(x) + m^{-1/2} W₂(μ, ν). [`dtm_le_add_wassersteinEDist`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/DistanceToMeasure.html#MeasureTheory.Measure.dtm_le_add_wassersteinEDist)

### Notable definitions and infrastructure

- **Diagrams via rectangle measures** — [`rankDiagram`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Diagram.html#TauCeti.rankDiagram) reads a diagram off the rank invariant. Every module therefore has a diagram, essential classes included, without a decomposition being chosen.
- **The three metrics** — the [bottleneck](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Bottleneck.html#TauCeti.bottleneckDist) and [`q`-Wasserstein](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Wasserstein.html#TauCeti.wassersteinDist) distances between diagrams and the [interleaving distance](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Interleaving.html#TauCeti.interleavingDist) between modules all satisfy the triangle inequality, and `d_B ≤ W_q`.
- **Persistent homology of a filtration** — [`setFiltrationModule`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Sublevel.html#TauCeti.setFiltrationModule) turns a monotone family of subspaces into a module through singular homology, and filtrations that contain each other up to a shift give [interleaved modules](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Sublevel.html#TauCeti.isInterleaved_setFiltrationModule). Sublevel and offset modules are special cases.

### Roadmap coverage

- **Layer 1 (partial).** §1.1, §1.2 and §1.4 are done, and so is the uniqueness half of §1.3. Neither existence theorem has landed, for modules of finite type or by Crawley-Boevey's theorem.
- **Layer 2 (partial).** §2.1 and §2.2 are done. §2.3 has interleavings and the interleaving distance, but not the isometry theorem. §2.4 is untouched.
- **Layer 3 (partial).** §3.1 has the filtration, sublevel and offset modules. It does not yet have homological critical values, tame functions, or `q`-tameness on polyhedra. §3.2 has the sublevel interleaving and its interleaving-distance bound, but not bottleneck stability. §3.3 and §3.4 are untouched.
- **Layer 4 (partial).** §4.2 is done, including the [Euler–Poincaré formula](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/EulerPoincare.html#AbstractSimplicialComplex.eulerChar_eq_sum_betti). §4.1 has only the [naturality of the simplicial–singular comparison](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Naturality.html#TauCeti.OrderedSimplicialComplexCat.homologyIsoSingularHomology). §4.3 has the boundary matrix and the pairing lemma, but not the correctness theorem. §4.4 and §4.5 are untouched.
- **Layer 5 (partial).** §5.4 is done. §5.1 has the distance-function identity and [offset stability in interleaving distance](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Sublevel.html#TauCeti.interleavingDist_offsetModule_le), but neither `q`-tameness nor the bottleneck form. §5.2 has nearest points, reach, weak feature size and `reach_le_wfs`, but not the isotopy lemma. §5.3 is untouched.
- **Layer 6 (partial).** §6.1 has the Čech and Rips complexes, their inclusions and the [Vietoris–Rips lemma](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/CechRips/Jung.html#TauCeti.ripsComplex_le_cechComplex_sqrt_two), but not their persistence modules. §6.2–6.4 are untouched.
- **Layer 8 (partial).** §8.1 has the distance to a measure, its Lipschitz bound and W₂ stability, but not the empirical formula. §8.2–8.4 are untouched.
- **Layer 7 (untouched).**

## The frontier

- **The isometry theorem (§2.3)** — `interleavingDist_eq_bottleneckDist` for `q`-tame modules. The decomposable case of `d_I ≤ d_B` still needs interleavings between matched interval modules, and `d_B ≤ d_I` needs the induced-matching argument. The theorem would turn the sublevel and offset bounds above into the bottleneck stability theorems of §3.2 and §5.1.
- **Existence of decompositions (§1.3)** — modules of finite type, via Gabriel's classification from the QuiverRepresentations roadmap, and Crawley-Boevey's theorem for pointwise finite-dimensional modules.
- **Simplicial filtration modules and correctness of the algorithm (§4.1, §4.3)** — the filtered-space homology of §3.1 now exists. What remains is `fullComplex`, `facePoints` and `simplicialModule`, and then `rankInv_simplicialModule_eq_card`.
- **The isotopy lemma and offsets below the reach (§5.2)** — the offset modules now exist, and uniqueness of nearest points below the reach is proved. What remains is the deformation retractions and the homology isomorphisms that follow from them.
- **The nerve lemma (§6.2)** — needed for Čech persistence to equal offset persistence (§6.3) and for offset `q`-tameness (§5.1).
