<!--tauceti-status:v1 {"roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"barycentric cell lemma and its consequences (cell intersections, vertex and edge counts) in 1.1; levelNetwork and its connectivity (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"776c562b38cd97d02f1665c5a6eca92fba411c2ee46e53379a4dd9ab2fa18a66","roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: AnalysisOnTheSierpinskiGasket

This file documents the status of the AnalysisOnTheSierpinskiGasket roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly in place: the Sierpiński system, the vertex and edge sets of the level graphs, and the density of the vertices in the gasket (1.2) are proved. What remains of Layer 1 is the barycentric cell lemma with its consequences and the level networks of 1.3; the energies, harmonic functions, effective resistance and Laplacian of Layers 2 to 5 have not begun, so none of the roadmap's headline theorems is in reach yet.

### Named results

- **Density of the vertices in the gasket** — every attractor of the Sierpiński system is the closure of the set `V_*` of the vertices of all levels; this is the connectedness input of Kigami's framework and what Layer 4 uses to extend finite-energy functions to the gasket ([`closure_vertexSet`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/LevelGraph.html#TauCeti.SierpinskiGasket.closure_vertexSet)).
- **Density of word orbits in an attractor** — for an iterated function system with finitely many maps, the images of any point of an attractor under all words are dense in the attractor, Hutchinson's 3.1(3)(iii), proved in the shared library and used for the gasket's density ([`IsAttractor.closure_range_wordMap`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.html#TauCeti.IFS.IsAttractor.closure_range_wordMap)).

### Notable definitions and infrastructure

- **The Sierpiński system** — the three half-scale maps `Fᵢ x = midpoint(pᵢ, x)` towards the corners, packaged as an iterated function system with ratio `1/2` ([`sierpinskiIFS`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.sierpinskiIFS)); every statement about the gasket is made for an attractor of it, and each corner, as the fixed point of its map, [lies in every attractor](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.corner_mem_of_isAttractor).
- **The level graphs as points of the plane** — the [vertices](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/LevelGraph.html#TauCeti.SierpinskiGasket.vertices) `V_m` are the images of the corners under words of length `m`, and the [edges](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/LevelGraph.html#TauCeti.SierpinskiGasket.edges) are unordered pairs of points, so junction points and shared sides are identified by equality in the plane and every edge counts once in the energy sums of Layer 2. The level-`m + 1` vertices and edges are the images of the level-`m` ones under the three maps, the recursion the self-similar identity of 2.1 will need.
- **The cell-map geometry** — the [junction identity](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.cellMap_corner_comm) `Fᵢ pⱼ = Fⱼ pᵢ`, the midpoint where two first-level cells meet, alongside the halving of distances and injectivity of each map.

### Roadmap coverage

Layer 1 is partial. Of 1.1, the system, the word maps (taken from the shared iterated-function-system library rather than copied), `vertices`, `edges` and `vertexSet` are in place, but the barycentric description of cells and what it yields are not: that two cells of level `m` meet in at most a common corner, the counts `|V_m| = (3^(m+1) + 3)/2` and `|edges m| = 3^(m+1)`, and the neighbour counts. Target 1.2 is done. Target 1.3 has not begun: there is no `levelNetwork` or connectivity statement. Layers 2 (level energies, renormalisation by `5/3`, the `(2/5, 2/5, 1/5)` rule, the limit energy), 3 (harmonic functions), 4 (effective resistance) and 5 (Laplacian, Gauss–Green, Dirichlet problem) are untouched.

## The frontier

- **The barycentric cell lemma (1.1)** — prove `F_w(T) = {λⱼ ≥ kⱼ/2^m}` and derive that distinct cells of level `m` meet in at most a common corner and are otherwise at least `(√3/2) 2^(−m)` apart, the vertex and edge counts, and that new vertices of level `m + 1` are midpoints of level-`m` edges.
- **The level networks (1.3)** — define `levelNetwork m` on the points of `V_m` with conductance `(5/3)^m` on `edges m`, and prove its graph connected by induction on `m` using the edge recursion already proved. The project already has a general [electrical network](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Basic.html#TauCeti.ElectricalNetwork) library with effective resistance and Dirichlet energy, which may serve in place of copying the definitions the README names.
- **Level energies and the self-similar identity (2.1)** — define `E_m` and prove `E_(m+1)(f) = (5/3) ∑ᵢ E_m(f ∘ Fᵢ)`; needs 1.3 and the disjointness of the three images of the level-`m` edges from the cell lemma.
- **Renormalisation and the (2/5, 2/5, 1/5) rule (2.2–2.3)** — the first theorem-level targets of the analysis: the level-1 minimisation and its unique minimiser, then the reduction of each level to it cell by cell.
