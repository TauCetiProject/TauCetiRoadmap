<!--tauceti-status:v1 {"roadmap":"TopologicalDataAnalysis","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of decompositions (finite type, Crawley-Boevey), uniqueness of barcodes beyond finite decompositions, Diagram.Pt","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"simplicial filtration modules, Euler-Poincare, the persistence algorithm, simplicial stability, single linkage","state":"partial"},{"id":"Layer 5","remaining":"offset q-tameness and stability, critical points, weak feature size and reach, manifold sampling geometry","state":"partial"},{"id":"Layer 6","remaining":"Rips and Cech persistence modules, the nerve lemma, Cech equals offsets, Rips stability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"699b39eb0a99c5225533a4debb64cecf1080bedf8686f08f56627ddf4bcbaa42","roadmap":"TopologicalDataAnalysis","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: TopologicalDataAnalysis

This file documents the status of the TopologicalDataAnalysis roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the algebraic foundation (Layer 1) is in: modules, ranks, interval decompositions and diagrams. What it lacks is the existence of decompositions and the general uniqueness of barcodes. The Čech and Rips inclusions, the correspondence description of the Gromov–Hausdorff distance and the naturality of the simplicial–singular comparison give footholds in Layers 4–6. Distances between diagrams, the isometry theorem, sublevel persistence, inference and statistics (Layers 2, 3, 7 and 8) have not begun.

### Named results

- **The diagram of a decomposition** — for a `q`-tame module, the multiplicity of a point `(p, q)` of the rank-defined diagram is the number of intervals in any interval decomposition with lower endpoint `p` and upper endpoint `q` (Chazal–de Silva–Glisse–Oudot, Cor 3.27). [`rankDiagram_eq_encard_of_decomposition`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Diagram.html#TauCeti.rankDiagram_eq_encard_of_decomposition)
- **The rank invariant counts intervals** — for any interval decomposition and `s ≤ t`, the rank of `V_s → V_t` is the number of intervals containing both `s` and `t`. [`rankInv_eq_encard_of_decomposition`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Interval.html#TauCeti.rankInv_eq_encard_of_decomposition)
- **Jung's theorem** — a finite set of diameter δ in a real inner product space lies in a ball of radius δ√(d/(2(d+1))) about a point of its convex hull, where d is the dimension of its affine span. [`exists_mem_convexHull_dist_le_mul_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jung.html#TauCeti.exists_mem_convexHull_dist_le_mul_sqrt)
- **The Vietoris–Rips lemma** — in a real inner product space, Rips(r) ⊆ Čech(√2 r). In every metric space, Čech(r) ⊆ Rips(r) ⊆ Čech(2r). [`ripsComplex_le_cechComplex_sqrt_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/CechRips/Jung.html#TauCeti.ripsComplex_le_cechComplex_sqrt_two)
- **Correspondences compute the Gromov–Hausdorff distance** — for compact nonempty metric spaces, `d_GH` is half the infimum of the distortions of correspondences. [`ghDist_eq_iInf_distortion`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Correspondence.html#TauCeti.ghDist_eq_iInf_distortion)

### Notable definitions and infrastructure

- **Persistence diagrams via rectangle measures** — [`rankDiagram`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Diagram.html#TauCeti.rankDiagram) reads the diagram off the rank invariant, extended by zero at ±∞. Every module therefore has a diagram, essential classes included, without a decomposition having to be chosen. This is the object the isometry theorem of Layer 2 will compare.
- **Interval decompositions** — [`IntervalDecomposition`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Interval.html#TauCeti.IntervalDecomposition) is an isomorphism with a coproduct of interval modules of nonempty order-connected sets. Ranks are known to be additive over such coproducts, and an interval module over a local ring has a local endomorphism ring. These are the inputs for uniqueness of the barcode.
- **Natural simplicial–singular comparison** — [`homologyIsoSingularHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Naturality.html#TauCeti.OrderedSimplicialComplexCat.homologyIsoSingularHomology) identifies ordered simplicial homology with singular homology of the realization, naturally in arbitrary simplicial maps between complexes on ordered vertices. This is the naturality §4.1 asks for, and it lets simplicial filtrations be computed combinatorially.

### Roadmap coverage

- **Layer 1 (partial).** §1.1, §1.2 and §1.4 are done, apart from the point-set view `Diagram.Pt` of a diagram.
  - Several results are stated more generally than the roadmap asks: over rings rather than fields, and finitely generated rather than finite-dimensional.
  - In §1.3, uniqueness of the barcode holds only for finite decompositions over a local ring.
  - Neither existence theorem (finite type, Crawley-Boevey) has landed.
- **Layers 4, 5 and 6 (partial).**
  - *Layer 4:* only the naturality target of §4.1 is in. There are no simplicial filtrations, Euler–Poincaré formula, persistence algorithm, simplicial stability or single linkage yet.
  - *Layer 5:* §5.4 is done. From §5.1 only the distance-function identity and the inclusion of thickenings have landed; offset stability, §5.2 and §5.3 are untouched.
  - *Layer 6:* §6.1 has the complexes, their inclusions and the shared edges, but not the Rips and Čech persistence modules. §6.2–6.4 are untouched.
- **Layers 2, 3, 7 and 8 (untouched).**

## The frontier

- **Uniqueness of the barcode in general** — the finite case over a local ring is proved ([`exists_equiv_of_finite`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Persistence/Interval.html#TauCeti.IntervalDecomposition.exists_equiv_of_finite)). `IntervalDecomposition.exists_equiv` with arbitrary index types still needs the roadmap's subquotient-counting argument, interval by interval.
- **Existence of decompositions** — §1.3 has both the finite-type theorem and Crawley-Boevey's theorem still to prove. The finite-type route goes through Gabriel's classification from the QuiverRepresentations roadmap, so it depends on that result being available.
- **Bottleneck distance and the isometry theorem** — Layer 2 needs matchings, the bottleneck and Wasserstein distances, interleavings, and `interleavingDist_eq_bottleneckDist` for `q`-tame modules. Its `q`-tame case approximates by pointwise finite-dimensional modules, so it needs Crawley-Boevey's theorem from §1.3. Every stability theorem later in the roadmap goes through it.
- **Simplicial filtrations (§4.1)** — the next step is the full simplex, its face points, and the filtration modules `complexFiltrationModule` and `simplicialModule`, with the new naturality connecting them to ordered chains. They also supply the Rips and Čech modules that §6.1 still lacks.
- **The nerve lemma (§6.2)** — this is needed for Čech persistence to equal offset persistence (§6.3) and for offsets to be `q`-tame (§5.1). The roadmap routes it through Tau Ceti's Čech double-complex comparison.
