<!--tauceti-status:v1 {"roadmap":"PlanarMaps","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2–1.7: connectedness/Euler characteristic/planarity, relabelling and rooted classes, dual and mirror, bipartiteness, distance, contour maps","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"95b207fa6d4bd62d706cae314f53ad8aec2910406ec440f2c067c9f239790aba","roadmap":"PlanarMaps","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: PlanarMaps

This file documents the status of the PlanarMaps roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation exists: combinatorial maps, their cells and their comparison with permutation triples (item 1.1). The rest of Layer 1 is open. None of the headline theorems has been started: the labelled-tree bijections, Tutte's and Krikun's formulas, the root-edge decomposition and the Boltzmann-map laws.

### Named results

- **Maps are map triples** — for any numbering of the darts by `Fin n`, combinatorial maps on `D` correspond exactly to permutation triples of degree `n` whose second permutation is a fixed-point-free involution ([`equivMapTriple`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap.equivMapTriple)). This is the cell-level part of the roadmap's first headline theorem. Its compatibility with roots, relabelling and the Euler characteristic is still to come.
- **Cells of a map versus orbits of its triple** — vertices, edges and faces are counted by the orbit counts of the triple's three components ([faces](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap.orbitCount_toPermutationTriple_σinf)). The face of `d` is the cycle of the third component through the image of `α d`, and vertex and face degrees are the corresponding cycle lengths.
- **Handshake identities** — [every edge has two darts](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap.two_mul_edgeCount), and the [face degrees](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap.sum_faceDegree) and vertex degrees each sum to the number of darts.
- **The boundary walk of a face** — along the `φ`-orbit of a dart, each edge links the vertex of one dart to the vertex of the next ([`chain_periodicOrbit_facePerm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap.chain_periodicOrbit_facePerm)).

### Notable definitions and infrastructure

- **[Combinatorial maps](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap)** — two fields, a rotation and a fixed-point-free edge involution, with faces derived from `φ = σα`. Every later layer builds its maps on this carrier, on whatever dart type its construction produces.
- **[The underlying multigraph](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Basic.html#TauCeti.CombinatorialMap.multigraph)** — a Mathlib `Graph` on the vertex and edge orbits, in which a loop is exactly an edge whose two darts start at the same vertex. The cycle-space argument for bipartiteness (1.5) and the bridge criterion (1.6) are planned on this graph.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done, with its triple-comparison clauses proved as separate lemmas rather than bundled into `toPermutationTriple_spec`. Items 1.2–1.7 have nothing in the tree: connectedness, `eulerChar`, `IsPlanar`, relabelling and `RootedClass`, duality and the map mirror, `IsBipartite`, graph distance and the contour map of a plane tree. Layers 2 (labelled trees, the Cori–Vauquelin–Schaeffer, Bouttier–Di Francesco–Guitter and Janson–Stefánsson bijections), 3 (Tutte, Krikun, root-edge deletion, minimal 3-orientations) and 4 (Boltzmann maps, disk equations, geodesic slices) are untouched.

## The frontier

- **Connectedness, Euler characteristic and planarity of maps (1.2)** — define `IsConnected`, `eulerChar`, `genus` and `IsPlanar` through the triple, and prove that the Euler characteristic of the triple is independent of the numbering and equals `V − E + F`. The cell counts of 1.1 and the BelyiMaps results on triples supply both ingredients.
- **Relabelling and rooted classes (1.3)** — `relabel`, `RootedClass` and `PointedRootedClass`, with rigidity of rooted connected maps and the counting identity `#RootedClass · (|D| − 1)! = #maps`. Every enumeration in Layer 3 depends on it.
- **Duality and the mirror image (1.4)** — the map dual and the mirror of a map. A mirror exists for permutation triples, but no map-level version is in the tree yet.
- **Bipartite maps and graph distance (1.5–1.6)** — the 𝔽₂ cycle-space proof that a planar map is bipartite iff its faces have even degree, together with `dist` and the connectivity comparison. Layer 2's distance statements need both.
- **Plane trees as maps (1.7)** — the contour map of a plane tree and the count of rooted trees by Catalan numbers, which opens Layer 2.
